--------------------------------------------------------------------------------------------------
-- staging.lua - Holds the window's changes until the window is closed.
-- Part of Treasury2. Nothing here touches the game or the settings file: the window builds up a
-- list of changes, and Treasury2.lua applies them all at once when the window closes.
--
-- Changes are kept as "add these / remove these" on top of the saved lists, so a list change made
-- some other way while the window is open (a typed //tr command, another character's "global" add)
-- is never undone by closing the window.
--------------------------------------------------------------------------------------------------
local Staging = {}
Staging.__index = Staging

Staging.LISTS = {'Lot', 'Pass', 'Drop'}
Staging.OPTS = {'AutoDrop', 'AutoStack', 'Verbose', 'Delay'}

-- committed(list) -> table of saved names {name = true}; opts() -> table with the saved option values
function Staging.new(committed, opts)
	local self = setmetatable({committed_fn = committed, opts_fn = opts, undo_stack = {}}, Staging)
	self:reset()
	return self
end

function Staging:reset()
	self.lists = {}
	for _, L in ipairs(Staging.LISTS) do self.lists[L] = {add = {}, rem = {}} end
	self.opts = {}
	self.flags = {copy_all = false, global = false}
	self.undo_stack = {}
end

local function copy(t)
	if type(t) ~= 'table' then return t end
	local c = {}
	for k, v in pairs(t) do c[k] = copy(v) end
	return c
end

-- Saved names for a list, keyed by lower-case name
function Staging:saved(L)
	local m = {}
	for name, on in pairs(self.committed_fn(L) or {}) do
		if on and type(name) == 'string' then m[name:lower()] = name end
	end
	return m
end

-- Every change is one undo step. fn returns true if it changed anything.
function Staging:step(fn)
	local before = copy({lists = self.lists, opts = self.opts, flags = self.flags})
	if fn() then
		self.undo_stack[#self.undo_stack + 1] = before
		if #self.undo_stack > 200 then table.remove(self.undo_stack, 1) end
		return true
	end
	return false
end

function Staging:undo()
	local s = table.remove(self.undo_stack)
	if not s then return false end
	self.lists, self.opts, self.flags = s.lists, s.opts, s.flags
	return true
end

function Staging:can_undo() return #self.undo_stack > 0 end

--------------------------------------------------------------------------------------------------
-- Lists
--------------------------------------------------------------------------------------------------
-- Will this name be on the list after closing?
function Staging:has(L, name)
	local l = name:lower()
	local s, st = self:saved(L), self.lists[L]
	if s[l] then return not st.rem[l] end
	return st.add[l] ~= nil
end

-- 'kept' (saved, staying), 'added' (new), 'removed' (saved, leaving), or nil (not on the list)
function Staging:state(L, name)
	local l = name:lower()
	local s, st = self:saved(L), self.lists[L]
	if s[l] then return st.rem[l] and 'removed' or 'kept' end
	return st.add[l] and 'added' or nil
end

local function each_name(names, fn)
	if type(names) == 'string' then fn(names) return end
	for _, n in ipairs(names) do fn(n) end
end

-- Add one name or an array of names. Returns how many names changed.
function Staging:add(L, names)
	local n = 0
	self:step(function()
		local s, st = self:saved(L), self.lists[L]
		each_name(names, function(name)
			local l = name:lower()
			if s[l] then
				if st.rem[l] then st.rem[l] = nil; n = n + 1 end
			elseif not st.add[l] then
				st.add[l] = name; n = n + 1
			end
		end)
		return n > 0
	end)
	return n
end

function Staging:remove(L, names)
	local n = 0
	self:step(function()
		local s, st = self:saved(L), self.lists[L]
		each_name(names, function(name)
			local l = name:lower()
			if st.add[l] then
				st.add[l] = nil; n = n + 1
			elseif s[l] and not st.rem[l] then
				st.rem[l] = s[l]; n = n + 1
			end
		end)
		return n > 0
	end)
	return n
end

-- Clicking a row in a list: a saved item is marked for removal, a marked one is kept again,
-- and a new (pending) one is taken back off.
function Staging:toggle(L, name)
	return self:step(function()
		local l = name:lower()
		local s, st = self:saved(L), self.lists[L]
		if st.add[l] then st.add[l] = nil
		elseif st.rem[l] then st.rem[l] = nil
		elseif s[l] then st.rem[l] = s[l]
		else return false end
		return true
	end)
end

function Staging:clear(L)
	return self:step(function()
		local s, st = self:saved(L), self.lists[L]
		local changed = next(st.add) ~= nil
		st.add = {}
		for l, name in pairs(s) do
			if not st.rem[l] then st.rem[l] = name; changed = true end
		end
		return changed
	end)
end

function Staging:clear_all()
	return self:step(function()
		local changed = false
		for _, L in ipairs(Staging.LISTS) do
			local s, st = self:saved(L), self.lists[L]
			if next(st.add) then changed = true end
			st.add = {}
			for l, name in pairs(s) do
				if not st.rem[l] then st.rem[l] = name; changed = true end
			end
		end
		return changed
	end)
end

-- Rows for a list column: changed rows first (so you can see what you did), then A-Z.
-- Each row: {name = ..., state = 'kept'|'added'|'removed'}
function Staging:rows(L)
	local s, st, rows = self:saved(L), self.lists[L], {}
	for l, name in pairs(s) do rows[#rows + 1] = {name = name, l = l, state = st.rem[l] and 'removed' or 'kept'} end
	for l, name in pairs(st.add) do
		if not s[l] then rows[#rows + 1] = {name = name, l = l, state = 'added'} end
	end
	table.sort(rows, function(a, b)
		local pa, pb = a.state ~= 'kept', b.state ~= 'kept'
		if pa ~= pb then return pa end
		return a.l < b.l
	end)
	return rows
end

-- How many names the list will hold after closing
function Staging:count(L)
	local n = 0
	for _, r in ipairs(self:rows(L)) do if r.state ~= 'removed' then n = n + 1 end end
	return n
end

--------------------------------------------------------------------------------------------------
-- Options and flags
--------------------------------------------------------------------------------------------------
function Staging:opt(k)
	if self.opts[k] ~= nil then return self.opts[k] end
	return self.opts_fn()[k]
end

function Staging:opt_changed(k) return self.opts[k] ~= nil end

function Staging:set_opt(k, v)
	return self:step(function()
		local old = self:opt(k)
		if old == v then return false end
		if self.opts_fn()[k] == v then self.opts[k] = nil else self.opts[k] = v end
		return true
	end)
end

function Staging:set_flag(k, v)
	return self:step(function()
		if self.flags[k] == v then return false end
		self.flags[k] = v
		return true
	end)
end

--------------------------------------------------------------------------------------------------
-- What closing will do
--------------------------------------------------------------------------------------------------
local function sorted_values(t)
	local a = {}
	for _, v in pairs(t) do a[#a + 1] = v end
	table.sort(a, function(x, y) return x:lower() < y:lower() end)
	return a
end

-- {lists = {Lot = {add = {...}, rem = {...}}, ...}, opts = {k = v}, copy_all = bool, global = bool}
function Staging:changes()
	local out = {lists = {}, opts = {}, copy_all = self.flags.copy_all, global = self.flags.global}
	for _, L in ipairs(Staging.LISTS) do
		local s, st = self:saved(L), self.lists[L]
		local add, rem = {}, {}
		for l, name in pairs(st.add) do if not s[l] then add[l] = name end end
		for l, name in pairs(st.rem) do if s[l] then rem[l] = s[l] end end
		out.lists[L] = {add = sorted_values(add), rem = sorted_values(rem)}
	end
	local saved = self.opts_fn()
	for k, v in pairs(self.opts) do if saved[k] ~= v then out.opts[k] = v end end
	return out
end

-- Number of pending changes (each list entry, each option, each flag that's on)
function Staging:pending()
	local c, n = self:changes(), 0
	for _, L in ipairs(Staging.LISTS) do n = n + #c.lists[L].add + #c.lists[L].rem end
	for _ in pairs(c.opts) do n = n + 1 end
	if c.copy_all then n = n + 1 end
	-- "global" only matters together with list changes, so it isn't counted on its own
	return n
end

return Staging

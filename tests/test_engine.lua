-- Runs the real Treasury2.lua with Windower's own Lua libraries and a mocked game.
-- python tests/run.py tests/test_engine.lua <path to Windower's addons/libs folder>
-- (the libs folder from https://github.com/Windower/Lua, or your Windower/addons/libs)
local LIBS = ARGS and ARGS[1]
assert(LIBS, 'Give the path to Windower\'s addons/libs folder')
package.path = './?.lua;' .. LIBS .. '/?.lua;' .. package.path
dofile('tests/harness.lua')   -- texts and images

local fails = 0
local function check(c, w) if c then print('ok   ' .. w) else fails = fails + 1; print('FAIL ' .. w) end end

--------------------------------------------------------------------------------------------------
-- Plain-Lua stand-ins for LuaJIT's bit library and Windower's API
--------------------------------------------------------------------------------------------------
package.preload['bit'] = function()
	local bit = {}
	function bit.band(a, b)
		local r, p = 0, 1
		while a > 0 and b > 0 do
			if a % 2 == 1 and b % 2 == 1 then r = r + p end
			a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2
		end
		return r
	end
	function bit.bor(a, b)
		local r, p = 0, 1
		while a > 0 or b > 0 do
			if a % 2 == 1 or b % 2 == 1 then r = r + p end
			a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2
		end
		return r
	end
	function bit.lshift(a, n) return a * 2 ^ n end
	function bit.rshift(a, n) return math.floor(a / 2 ^ n) end
	function bit.bnot(a) return -1 - a end
	function bit.bxor(a, b) return bit.bor(a, b) - bit.band(a, b) end
	return bit
end
bit = require('bit')

local INJECTED = {}
package.preload['packets'] = function() return {
	parse = function(dir, data) return data end,
	new = function(dir, id) return {id = id} end,
	inject = function(p) INJECTED[#INJECTED + 1] = p end,
} end

local ROOT = '/tmp/treasury_test/'
os.execute('rm -rf ' .. ROOT .. ' && mkdir -p ' .. ROOT .. 'addon/data ' .. ROOT .. 'win/res')

local function write(path, s) local f = assert(io.open(path, 'w')); f:write(s); f:close() end
do  -- logger's own settings file
	local f = assert(io.open(LIBS .. '/logger.xml')); local s = f:read('*a'); f:close()
	os.execute('mkdir -p ' .. ROOT .. 'libs')
	write(ROOT .. 'libs/logger.xml', s)
end

-- Items: id, name, log name, flags
local ITEMS = {
	{4096, 'Fire Crystal', 'fire crystal', 0},
	{4097, 'Ice Crystal', 'ice crystal', 0},
	{1126, "Beastmen's Seal", "beastmen's seal", 0},
	{573, 'Pebble', 'pebble', 0},
	{922, 'Bat Wing', 'bat wing', 0},
	{652, 'Beitetsu', 'beitetsu', 0},
	{11811, "Oracle's Cap", "oracle's cap", 0x8000 + 0x6040},   -- Rare Ex
	{9875, 'Swart Astral Detritus', 'swart astral detritus', 0},
}
local res_items = {'return {'}
for _, it in ipairs(ITEMS) do
	res_items[#res_items + 1] = ('[%d] = {id=%d, en=%q, ja=%q, enl=%q, jal=%q, flags=%d},'):format(it[1], it[1], it[2], it[2], it[3], it[3], it[4])
end
res_items[#res_items + 1] = '}, {"id", "en", "ja", "enl", "jal", "flags"}'
write(ROOT .. 'win/res/items.lua', table.concat(res_items, '\n'))
write(ROOT .. 'win/res/bags.lua', 'return {[0] = {id=0, en="Inventory", ja="Inventory"}}, {"id", "en", "ja"}')

write(ROOT .. 'addon/data/settings.xml', [[<?xml version="1.1" ?>
<settings>
    <global>
        <AutoDrop>false</AutoDrop>
        <AutoStack>false</AutoStack>
        <Delay>0</Delay>
        <Drop></Drop>
        <Lot></Lot>
        <Pass></Pass>
        <Verbose>false</Verbose>
    </global>
    <linktri>
        <AutoDrop>true</AutoDrop>
        <Delay>3</Delay>
        <Drop>Pebble,Bat Wing,Beitetsu</Drop>
        <Lot>Beitetsu</Lot>
        <Pass>Bat Wing</Pass>
    </linktri>
</settings>
]])

-- Game state
local game = {
	inventory = {max = 80, count = 3, [1] = {id = 573, count = 12, status = 0}, [2] = {id = 652, count = 3, status = 0},
		[3] = {id = 11811, count = 1, status = 0}},
	treasure = {},
	lots = {},
}
local CALLS, CHAT, IPC = {}, {}, {}
local EVENTS = {}
local SCHEDULED = {}

local function wc_to_pattern(s)
	return '^' .. s:gsub('[%^%$%(%)%%%.%[%]%+%-]', '%%%0'):gsub('%*', '.*'):gsub('%?', '.') .. '$'
end

windower = {
	addon_path = ROOT .. 'addon/',
	windower_path = ROOT .. 'win/',
	file_exists = function(p) local f = io.open(p, 'r'); if f then f:close() return true end return false end,
	dir_exists = function(p) return os.execute('test -d "' .. p .. '"') == 0 or os.execute('test -d "' .. p .. '"') == true end,
	create_dir = function(p) os.execute('mkdir -p "' .. p .. '"') end,
	get_dir = function(p) return {'items.lua', 'bags.lua'} end,
	to_shift_jis = function(s) return s end,
	from_shift_jis = function(s) return s end,
	add_to_chat = function(_, s) CHAT[#CHAT + 1] = s end,
	send_ipc_message = function(s) IPC[#IPC + 1] = s end,
	wc_match = function(s, pat)
		for alt in (pat .. '|'):gmatch('([^|]*)|') do
			if s:match(wc_to_pattern(alt)) then return true end
		end
		return false
	end,
	register_event = function(...)
		local a = {...}
		local fn = a[#a]
		for k = 1, #a - 1 do
			EVENTS[a[k]] = EVENTS[a[k]] or {}
			table.insert(EVENTS[a[k]], fn)
		end
		return 1
	end,
	unregister_event = function() end,
	ffxi = {
		get_info = function() return {logged_in = true, language = 'English'} end,
		get_player = function() return {name = 'Linktri', main_job = 'WAR'} end,
		get_party = function() return {p0 = {lots = game.lots}} end,
		get_items = function(bag, index)
			if bag == nil then return {inventory = game.inventory, treasure = game.treasure} end
			if bag == 'treasure' then return game.treasure end
			if index then return game.inventory[index] end
			return game.inventory
		end,
		drop_item = function(index, count) CALLS[#CALLS + 1] = {'drop', index, count} end,
		pass_item = function(index) CALLS[#CALLS + 1] = {'pass', index} end,
		lot_item = function(index) CALLS[#CALLS + 1] = {'lot', index} end,
	},
}
_addon = {name = 'Treasury', language = 'English'}

-- Windower's scheduler: we run scheduled functions by hand
local real_coroutine = coroutine
coroutine = setmetatable({schedule = function(fn, t) SCHEDULED[#SCHEDULED + 1] = fn end,
	sleep = function() end}, {__index = real_coroutine})
local function run_scheduled()
	local list = SCHEDULED
	SCHEDULED = {}
	for _, fn in ipairs(list) do fn() end
end

local function fire(name, ...)
	local r
	for _, fn in ipairs(EVENTS[name] or {}) do r = fn(...) or r end
	return r
end
local function cmd(...) fire('addon command', ...) end
local function settings_file() local f = io.open(ROOT .. 'addon/data/settings.xml'); local s = f:read('*a'); f:close(); return s end
local function count_calls(kind) local n = 0 for _, c in ipairs(CALLS) do if c[1] == kind then n = n + 1 end end return n end
local function reset() CALLS = {}; CHAT = {}; IPC = {}; SCHEDULED = {} end

--------------------------------------------------------------------------------------------------
-- Load
--------------------------------------------------------------------------------------------------
local ok, err = pcall(dofile, 'Treasury2.lua')
check(ok, 'Treasury2.lua loads with Windower libs: ' .. tostring(err))
if not ok then print(fails .. ' FAILED') return end
fire('load')
run_scheduled()
check(settings.AutoDrop == true and settings.Delay == 3, 'character settings loaded')
check(code.lot:contains(652) and code.drop:contains(573), 'item ids built from names')
-- Beitetsu is on both Lot and Drop: Lot wins, so only the Pebble may be dropped
local dropped = {}
for _, c in ipairs(CALLS) do if c[1] == 'drop' then dropped[c[2]] = true end end
check(dropped[1] and not dropped[2], 'load: drops Pebble, never drops Beitetsu (it is also on Lot)')
reset()

--------------------------------------------------------------------------------------------------
-- Stale actions
--------------------------------------------------------------------------------------------------
fire('incoming chunk', 0x020, {Bag = 0, Item = 573, Index = 4, Count = 5, Status = 0})
game.inventory[4] = {id = 11811, count = 1, status = 0}   -- the slot changed before the delay ran out
run_scheduled()
check(count_calls('drop') == 0, 'delayed drop does not hit a different item that moved into the slot')
reset()

game.inventory[4] = {id = 573, count = 5, status = 0}
fire('incoming chunk', 0x020, {Bag = 0, Item = 573, Index = 4, Count = 5, Status = 0})
fire('incoming chunk', 0x020, {Bag = 0, Item = 573, Index = 4, Count = 5, Status = 0})
run_scheduled()
check(count_calls('drop') == 1 and CALLS[1][2] == 4 and CALLS[1][3] == 5, 'drop runs once for the right slot and count')
game.inventory[4] = nil
reset()

game.treasure[2] = {item_id = 922}
fire('incoming chunk', 0x0D2, {Index = 2, Item = 922})
game.treasure[2] = {item_id = 652}   -- a new item took the slot
run_scheduled()
check(count_calls('pass') == 0, 'delayed pass does not pass a different item in the same pool slot')
game.treasure[2] = {item_id = 922}
fire('incoming chunk', 0x0D2, {Index = 2, Item = 922})
run_scheduled()
check(count_calls('pass') == 1, 'pass runs when the item is still there')
game.treasure = {}
reset()

--------------------------------------------------------------------------------------------------
-- Command fixes
--------------------------------------------------------------------------------------------------
cmd('delay', '2')
check(settings.Delay == 2 and settings_file():find('<Delay>2</Delay>'), 'delay is saved to the file')
cmd('autodrop', 'yes')
check(settings.AutoDrop == true, 'a bad on/off value leaves the setting alone')
cmd('verbose', 'on')
check(settings.Verbose == true, 'verbose on')
cmd('verbose', 'off')
reset()

--------------------------------------------------------------------------------------------------
-- The window: nothing happens until it closes
--------------------------------------------------------------------------------------------------
local UI = require('ui')
cmd('ui')
check(UI.is_open(), '//tr ui opens the window')
local function click(id)
	local r = UI.rect(id)
	assert(r, 'no widget ' .. id)
	fire('mouse', 0, r[1], r[2], 0, false); fire('mouse', 1, r[1], r[2], 0, false); fire('mouse', 2, r[1], r[2], 0, false)
end
-- Inventory tab rows are A-Z: Beitetsu, Oracle's Cap, Pebble
check(UI.widget('s2').label:text():find("Oracle's Cap"), 'inventory shows the cap')
click('s2')
check(UI.state().armed and UI.state().armed.name == "Oracle's Cap", 'click an inventory item picks it')
check(UI.widget('detail').label:text():find('Rare Ex'), 'picked Rare/Ex item is flagged')
click('h_Drop')
check(UI.staging():state('Drop', "Oracle's Cap") == 'added', 'click the Drop column stages the add')
check(UI.widget('detail').label:text():find('Closing will DROP'), 'window warns the cap will be dropped on close')
run_scheduled()
check(count_calls('drop') == 0 and not settings.Drop:contains("Oracle's Cap"), 'nothing dropped or saved while open')
check(not settings_file():find("Oracle's Cap") and not settings_file():find("Oracle&apos;s Cap"), 'settings file untouched while open')

-- Undo it, then stage again and discard
click('undo')
check(UI.staging():state('Drop', "Oracle's Cap") == nil, 'undo takes the add back')
click('s2'); click('Drop5')
check(UI.staging():pending() == 1, 'clicking any row of a column adds there too')
cmd('ui', 'discard')
run_scheduled()
check(not UI.is_open() and not settings.Drop:contains("Oracle's Cap") and count_calls('drop') == 0, '//tr ui discard throws the change away')

-- The Discard button: closes at once with no changes, asks first with changes
cmd('ui'); click('discard')
check(not UI.is_open(), 'Discard with no changes closes right away')
cmd('ui'); click('s2'); click('h_Drop')
click('discard')
check(UI.is_open() and UI.widget('discard').label:text() == 'Sure?', 'Discard with changes asks for a second click')
click('discard')
run_scheduled()
check(not UI.is_open() and not settings.Drop:contains("Oracle's Cap") and count_calls('drop') == 0, 'second click closes without saving')

-- Logging out with the window open throws changes away too
cmd('ui'); click('s2'); click('h_Drop')
fire('logout')
check(not UI.is_open() and not settings.Drop:contains("Oracle's Cap"), 'logout discards staged changes')

-- Remove a saved item by clicking it; then close to apply
cmd('ui')
-- Drop column rows A-Z: Bat Wing, Beitetsu, Pebble
check(UI.widget('Drop1').label:text():find('Bat Wing'), 'drop column lists saved items')
click('Drop1')
check(UI.staging():state('Drop', 'Bat Wing') == 'removed' and UI.widget('Drop1').label:text():find('%- Bat Wing'), 'click a saved item marks it to leave (red -)')
click('s2'); click('h_Drop')
click('o_verbose')
check(UI.staging():opt('Verbose') == true and settings.Verbose == false, 'option toggle is staged too')
click('global')
reset()
cmd('ui')   -- close = save
run_scheduled()
check(not UI.is_open(), 'closing the window')
check(settings.Drop:contains("Oracle's Cap") and not settings.Drop:contains('Bat Wing') and settings.Verbose == true, 'closing applies lists and options')
check(settings_file():find("Oracle") ~= nil, 'closing saves to the file')
check(code.drop:contains(11811) and not code.drop:contains(922), 'item ids rebuilt on close')
local cap_dropped = false
for _, c in ipairs(CALLS) do if c[1] == 'drop' and c[2] == 3 then cap_dropped = true end end
check(cap_dropped, 'closing runs the drop check (AutoDrop is on): cap in slot 3 dropped')
local sent = table.concat(IPC, '\n')
check(sent:find('treasury Drop add 11811') and sent:find('treasury Drop remove 922'), 'Send to alts sends the changes to other characters')
reset()

-- Pool buttons: Pass All needs a second click
game.treasure[0] = {item_id = 4096}; game.treasure[1] = {item_id = 4097}
cmd('ui')
click('passall')
check(count_calls('pass') == 0, 'Pass All: first click only asks')
click('passall')
check(count_calls('pass') == 2, 'Pass All: second click passes')
click('lotall')
check(count_calls('lot') == 2, 'Lot All acts on the first click')

-- Groups and Search tabs
click('tab3')
check(UI.widget('s1').label:text():find('Keyword groups'), 'Groups tab starts with a heading')
click('s1')
check(UI.state().armed == nil, 'a heading row cannot be picked')
check(UI.widget('s2').label:text():find('Crystals'), 'Groups tab lists keyword groups')
local omen
for n = 1, 18 do if UI.widget('s' .. n).label:text():find('Omen') then omen = n end end
check(omen ~= nil, 'instance presets are listed (Omen)')
click('s2'); click('h_Lot')
check(UI.staging():state('Lot', 'Fire Crystal') == 'added' and UI.staging():state('Lot', 'Ice Crystal') == 'added', 'a group adds all its items')
click('tab4')
check(UI.input:active(), 'Search tab starts typing')
fire('keyboard', 42, true, 0, false); fire('keyboard', 9, true, 0, false); fire('keyboard', 42, false, 0, false)   -- Shift+8 = *
for _, k in ipairs({46, 19, 21, 31, 20, 30, 38}) do fire('keyboard', k, true, 0, false) end                      -- c r y s t a l
check(UI.state().search == '*crystal', 'typing fills the search box')
check(UI.widget('s1').label:text():find('All 2 matches'), 'wildcard search offers "All N matches"')
check(UI.widget('s2').label:text():find('Fire Crystal'), 'search results listed')
fire('keyboard', 1, true, 0, false)
check(not UI.input:active() and UI.state().search == '*crystal', 'Esc stops typing and keeps the search')
local blocked = fire('keyboard', 30, true, 0, false)
check(not blocked, 'keys reach the game when not typing')
cmd('ui', 'discard')

-- All characters
cmd('ui'); click('copyall')
check(UI.widget('detail').label:text():find('All characters is ON'), 'All characters shows a warning')
cmd('ui')
local f = settings_file()
check(not f:find('<linktri>') and f:find('<global>'), 'All characters writes one shared section')

print(fails == 0 and 'ALL PASS' or (fails .. ' FAILED'))

--------------------------------------------------------------------------------------------------
-- ui.lua - Treasury's in-game window (//tr ui). Built on LinkUI, in MacroBuilder's style.
-- Part of Treasury2, window by Linktri. MIT License for this file.
--
-- Click an item on the left (Inventory, Pool, Groups or Search), then click the Lot, Pass or Drop
-- column to add it. Click an item in a column to take it off; click it again to keep it.
--
-- NOTHING IS SAVED UNTIL THE WINDOW CLOSES. Every change waits in a "staging" area (staging.lua)
-- and is shown in color: green + for new, red - for leaving. Undo steps back. Closing the window
-- (X, or //tr ui) applies everything at once; //tr ui discard throws it all away. Logging out or
-- unloading with the window open also throws the changes away, so nothing is ever applied behind
-- your back.
--------------------------------------------------------------------------------------------------
local ui = require('linkui')

local UI = {}

local LISTS = {'Lot', 'Pass', 'Drop'}
local TABS = {'Inventory', 'Pool', 'Groups', 'Search'}
local TAB_W = {Inventory = 78, Pool = 50, Groups = 62, Search = 62}

-- Layout (pixels, relative to the window's top-left corner)
local PAD, GAP, SEP = 8, 4, 12
local ROW_H = 22
local SRC_W, COL_W, TH = 264, 176, 6     -- source list, each list column, scroll bar
local X_SRC = PAD
local X_COL = {}
for k = 1, 3 do X_COL[LISTS[k]] = PAD + SRC_W + TH + SEP + (k - 1) * (COL_W + TH + GAP) end
local W = X_COL.Drop + COL_W + TH + PAD
local ROWS, LINE_H, LINE_STEP = 18, 20, 21
local Y_TITLE, Y_OPTS, Y_HEAD = 0, 26, 52
local Y_LIST = Y_HEAD + ROW_H + GAP
local Y_FOOT = Y_LIST + ROWS * LINE_STEP + GAP
local Y_ACT = Y_FOOT + ROW_H + GAP
local Y_DETAIL = Y_ACT + ROW_H + GAP
local DETAIL_H = 50
local Y_HELP = Y_DETAIL + DETAIL_H + GAP
local HELP_H = 52

local C = ui.palette({
	armed   = {255, 150, 118, 36},
	drop    = {255, 70, 110, 60},
	lot     = {255, 44, 84, 56},
	pass    = {255, 44, 64, 104},
	dropcol = {255, 100, 46, 46},
	added   = {255, 36, 66, 44},
	removed = {255, 66, 34, 34},
	warn    = {255, 120, 40, 40},
	confirm = {255, 150, 80, 30},
})
local HEAD_COLOR = {Lot = C.lot, Pass = C.pass, Drop = C.dropcol}
local TAG_COLOR = {Lot = ui.GREEN, Pass = ui.BLUE, Drop = ui.RED}
local WHITE, DIM, GOLD, GREEN, RED = ui.WHITE, ui.DIM, ui.GOLD, ui.GREEN, ui.RED

local ctx   -- set by UI.init: settings, saved_list, saved_opts, inventory, pool, groups, search, item_flags, commit, pool_command, msg, Staging
local stg   -- the staged changes
local state = {open = false, tab = 'Inventory', armed = nil, search = '', confirm = nil, note = nil,
	src = nil, src_dirty = true, inv_count = 0, inv_max = 0, redraw_pending = false}

local function help_visible() return ctx.settings.ui.show_help end
local function window_h() return help_visible() and (Y_HELP + HELP_H + PAD) or (Y_DETAIL + DETAIL_H + PAD) end

local render
local wheel, right_click

local win = ui.window{
	pos = function() return ctx.settings.ui.pos end,
	save = function() ctx.settings:save() end,
	width = W,
	height = function() return window_h() end,
	font = function() return ctx.settings.ui.font, ctx.settings.ui.font_size end,
	title_h = ROW_H,
	render = function() render() end,
	on_right = function(x, y, w) right_click(w) end,
	on_wheel = function(x, y, delta) return wheel(x, y, delta) end,
}
local by_id = win.by_id
local function add(id, x, y, w, h, opts) return win:add(id, x, y, w, h, opts) end

--------------------------------------------------------------------------------------------------
-- Data
--------------------------------------------------------------------------------------------------
local function source_rows()
	if state.src and not state.src_dirty then return state.src end
	local rows
	if state.tab == 'Inventory' then
		rows, state.inv_count, state.inv_max = ctx.inventory()
	elseif state.tab == 'Pool' then
		rows = ctx.pool()
	elseif state.tab == 'Groups' then
		rows = ctx.groups()
	else
		rows = ctx.search(state.search)
		if #rows > 1 then
			local names = {}
			for _, r in ipairs(rows) do names[#names + 1] = r.name end
			table.insert(rows, 1, {name = ('All %d matches'):format(#rows), group = true, names = names,
				about = 'Everything matching "' .. state.search .. '" (same as //tr lot add ' .. state.search .. ')'})
		end
	end
	state.src, state.src_dirty = rows, false
	return rows
end

local src_sc = ui.scroller{count = function() return #source_rows() end, visible = ROWS, step = 3, key = function() return state.tab end}
local col_sc = {}
for _, L in ipairs(LISTS) do col_sc[L] = ui.scroller{count = function() return #stg:rows(L) end, visible = ROWS, step = 3} end

local function names_of(row) return row.group and row.names or {row.name} end
local function same_row(a, b) return a and b and a.name == b.name and (a.group or false) == (b.group or false) end

-- Which lists will each name be on after closing? final[L][lowername] = true
local function final_sets()
	local f = {}
	for _, L in ipairs(LISTS) do
		f[L] = {}
		for _, r in ipairs(stg:rows(L)) do if r.state ~= 'removed' then f[L][r.l] = true end end
	end
	return f
end

local function on_all(final, L, row)
	local names = names_of(row)
	if #names == 0 then return false end
	for _, n in ipairs(names) do if not final[L][n:lower()] then return false end end
	return true
end

-- What closing the window will do that you might not expect. Returns a list of warning strings.
local function warnings(final)
	local out = {}
	local saved = ctx.saved_opts()
	local autodrop = stg:opt('AutoDrop')
	local newly_on = autodrop and not saved.AutoDrop
	if autodrop then
		local was_drop = {}
		for name in pairs(ctx.saved_list('Drop')) do was_drop[name:lower()] = true end
		local was_lot = {}
		for name in pairs(ctx.saved_list('Lot')) do was_lot[name:lower()] = true end
		local hit = {}
		for _, r in ipairs((ctx.inventory())) do
			local l = r.name:lower()
			local will = final.Drop[l] and not final.Lot[l]
			local was = saved.AutoDrop and was_drop[l] and not was_lot[l]
			if will and not was and not (r.equipped and r.count <= 1) then hit[#hit + 1] = r.name end
		end
		if #hit > 0 then out[#out + 1] = 'Closing will DROP from your inventory: ' .. table.concat(hit, ', ') end
	end
	local passing = {}
	for _, r in ipairs(ctx.pool()) do
		local l = r.name:lower()
		local was = false
		for name in pairs(ctx.saved_list('Pass')) do if name:lower() == l then was = true end end
		for name in pairs(ctx.saved_list('Drop')) do if name:lower() == l then was = true end end
		if (final.Pass[l] or final.Drop[l]) and not final.Lot[l] and not was then passing[#passing + 1] = r.name end
	end
	if #passing > 0 then out[#out + 1] = 'Closing will PASS on (in the pool now): ' .. table.concat(passing, ', ') end
	if stg.flags.copy_all then out[#out + 1] = "All characters is ON: every character's lists and settings will be replaced by this one's." end
	if newly_on and #out == 0 then out[#out + 1] = 'AutoDrop turns on when you close.' end
	return out
end

--------------------------------------------------------------------------------------------------
-- Actions
--------------------------------------------------------------------------------------------------
local function note(s) state.note = s end

local function arm(row)
	if same_row(state.armed, row) then state.armed = nil else state.armed = row end
	state.note = nil
	render()
end

local function place(L)
	local row = state.armed
	if not row then return end
	local n = stg:add(L, names_of(row))
	state.armed = nil
	local f = final_sets()
	local also = {}
	if L ~= 'Lot' then
		for _, name in ipairs(names_of(row)) do if f.Lot[name:lower()] then also[#also + 1] = name end end
	end
	if n == 0 then
		note(DIM .. row.name .. ' is already on the ' .. L .. ' list.')
	elseif #also > 0 then
		note(GOLD .. 'Added to ' .. L .. ': ' .. row.name .. '.' .. DIM .. '  It is also on Lot, and Lot wins (it won\'t be passed or dropped).')
	else
		note(GREEN .. 'Added to ' .. L .. ': ' .. row.name .. (row.group and (' (' .. n .. ' items)') or '') .. DIM .. '  - saved when you close.')
	end
	render()
end

local function click_list_row(L, n)
	if state.armed then place(L) return end
	local r = stg:rows(L)[col_sc[L]:get() + n]
	if not r then return end
	stg:toggle(L, r.name)
	local now = stg:state(L, r.name)
	if now == 'removed' then note(RED .. 'Leaving ' .. L .. ': ' .. r.name .. DIM .. '  - click it again to keep it.')
	elseif now == 'kept' then note(DIM .. 'Kept on ' .. L .. ': ' .. r.name)
	else note(DIM .. 'Not adding ' .. r.name .. ' to ' .. L .. '.') end
	render()
end

local function set_tab(tab)
	state.tab, state.src_dirty, state.armed, state.note = tab, true, nil, nil
	if tab == 'Search' then UI.input:start(state.search) else UI.input:stop() end
	render()
end

local function toggle_opt(k)
	stg:set_opt(k, not stg:opt(k))
	state.note = nil
	render()
end

local function change_delay(d)
	local v = math.max(0, math.min(30, (tonumber(stg:opt('Delay')) or 0) + d))
	stg:set_opt('Delay', math.floor(v * 2 + 0.5) / 2)
	render()
end

-- Pool buttons act right away (the pool won't wait). Pass All and Done need a second click.
local function pool_button(kind, needs_confirm)
	local now = os.clock()
	if needs_confirm and not (state.confirm and state.confirm.id == kind and now - state.confirm.t < 4) then
		state.confirm = {id = kind, t = now}
		note(GOLD .. 'Click again within 4 seconds to confirm.')
		render()
		return
	end
	state.confirm = nil
	local n = ctx.pool_command(kind)
	local what = {lotall = 'Lotted on', passall = 'Passed on', done = 'Passed on'}
	note(DIM .. what[kind] .. ' ' .. n .. ' item(s) in the pool.')
	state.src_dirty = true
	render()
end

local function undo()
	if stg:undo() then note(DIM .. 'Undone.') else note(DIM .. 'Nothing to undo.') end
	render()
end

--------------------------------------------------------------------------------------------------
-- Build
--------------------------------------------------------------------------------------------------
local built = false

local function build()
	if built then return end
	built = true
	local fs = ctx.settings.ui.font_size

	add('bg', 0, 0, W, 10, {color = C.window, label = false})
	add('title', 0, Y_TITLE, W, ROW_H, {color = C.bar, text = 'Treasury'})
	add('helpbtn', W - 52, Y_TITLE + 2, 22, ROW_H - 4, {text = '?', text_dy = 1, on_click = function()
		ctx.settings.ui.show_help = not ctx.settings.ui.show_help
		ctx.settings:save(); render() end})
	add('close', W - 26, Y_TITLE + 2, 22, ROW_H - 4, {text = 'X', text_dy = 1, on_click = function() UI.close() end})

	-- Options row
	local x = PAD
	add('o_autodrop', x, Y_OPTS, 128, ROW_H, {on_click = function() toggle_opt('AutoDrop') end}); x = x + 128 + GAP
	add('o_autostack', x, Y_OPTS, 132, ROW_H, {on_click = function() toggle_opt('AutoStack') end}); x = x + 132 + GAP
	add('o_verbose', x, Y_OPTS, 116, ROW_H, {on_click = function() toggle_opt('Verbose') end}); x = x + 116 + GAP + 8
	add('o_delaylbl', x, Y_OPTS, 52, ROW_H, {color = C.window, text = 'Delay'}); x = x + 52
	add('o_delay_m', x, Y_OPTS, 22, ROW_H, {text = '-', on_click = function() change_delay(-0.5) end}); x = x + 22 + 2
	add('o_delay', x, Y_OPTS, 58, ROW_H, {color = C.slot}); x = x + 58 + 2
	add('o_delay_p', x, Y_OPTS, 22, ROW_H, {text = '+', on_click = function() change_delay(0.5) end})
	add('undo', W - PAD - 70, Y_OPTS, 70, ROW_H, {text = 'Undo', on_click = undo})
	add('discard', W - PAD - 70 - GAP - 84, Y_OPTS, 84, ROW_H, {text = 'Discard', on_click = function() UI.discard_button() end})

	-- Source tabs
	x = X_SRC
	for k, tab in ipairs(TABS) do
		add('tab' .. k, x, Y_HEAD, TAB_W[tab], ROW_H, {text = tab, on_click = function() set_tab(tab) end})
		x = x + TAB_W[tab] + GAP
	end

	-- Column headers (click one to add what you picked)
	for _, L in ipairs(LISTS) do
		add('h_' .. L, X_COL[L], Y_HEAD, COL_W, ROW_H, {color = HEAD_COLOR[L], on_click = function() place(L) end})
	end

	-- Rows
	for n = 1, ROWS do
		local y = Y_LIST + (n - 1) * LINE_STEP
		add('s' .. n, X_SRC, y, SRC_W, LINE_H, {color = C.entry, text_dy = 2, on_click = function()
			local r = source_rows()[src_sc:get() + n]
			if r and not r.heading then arm(r) end
		end})
		for _, L in ipairs(LISTS) do
			add(L .. n, X_COL[L], y, COL_W, LINE_H, {color = C.slot, text_dy = 2, on_click = function() click_list_row(L, n) end})
		end
	end

	-- Scroll bars
	local track_h = ROWS * LINE_STEP - 1
	add('trk_src', X_SRC + SRC_W, Y_LIST, TH, track_h, {color = C.track, label = false})
	add('thm_src', X_SRC + SRC_W + 1, Y_LIST, TH - 2, 10, {color = C.thumb, label = false})
	for _, L in ipairs(LISTS) do
		add('trk_' .. L, X_COL[L] + COL_W, Y_LIST, TH, track_h, {color = C.track, label = false})
		add('thm_' .. L, X_COL[L] + COL_W + 1, Y_LIST, TH - 2, 10, {color = C.thumb, label = false})
	end

	-- Footers: source info / search box, and a Clear button per list
	add('srcfoot', X_SRC, Y_FOOT, SRC_W + TH, ROW_H, {color = C.slot, on_click = function()
		if state.tab == 'Search' then UI.input:start(state.search); render() end
	end})
	for _, L in ipairs(LISTS) do
		add('f_' .. L, X_COL[L], Y_FOOT, COL_W - 62 + TH, ROW_H, {color = C.window})
		add('clr_' .. L, X_COL[L] + COL_W + TH - 58, Y_FOOT, 58, ROW_H, {text = 'Clear', on_click = function()
			if stg:clear(L) then note(RED .. 'Everything on ' .. L .. ' is marked to leave.' .. DIM .. '  Undo brings it back.') end
			render()
		end})
	end

	-- Actions row: pool buttons (act now), then staged switches
	x = PAD
	add('pooltxt', x, Y_ACT, 44, ROW_H, {color = C.window, text = 'Pool'}); x = x + 44
	add('lotall', x, Y_ACT, 70, ROW_H, {text = 'Lot All', on_click = function() pool_button('lotall', false) end}); x = x + 70 + GAP
	add('passall', x, Y_ACT, 76, ROW_H, {text = 'Pass All', on_click = function() pool_button('passall', true) end}); x = x + 76 + GAP
	add('done', x, Y_ACT, 52, ROW_H, {text = 'Done', on_click = function() pool_button('done', true) end})
	local rx = W - PAD
	rx = rx - 84
	add('clearall', rx, Y_ACT, 84, ROW_H, {text = 'Clear All', on_click = function()
		if stg:clear_all() then note(RED .. 'Every list is marked to be emptied.' .. DIM .. '  Undo brings it back.') end
		render()
	end})
	rx = rx - GAP - 182
	add('copyall', rx, Y_ACT, 182, ROW_H, {on_click = function()
		stg:set_flag('copy_all', not stg.flags.copy_all); render() end})
	rx = rx - GAP - 160
	add('global', rx, Y_ACT, 160, ROW_H, {on_click = function()
		stg:set_flag('global', not stg.flags.global); render() end})

	add('detail', PAD, Y_DETAIL, W - 2 * PAD, DETAIL_H, {color = C.slot})

	add('help', PAD, Y_HELP, W - 2 * PAD, HELP_H, {color = C.help, size = fs - 1, visible = help_visible, text =
		DIM .. ui.wrap('Click an item on the left, then a Lot, Pass or Drop column to add it. Click an item in a column to take it off.\n' ..
		'Nothing is saved until you close this window (X or //tr ui). Undo steps back. Discard closes without saving.\n' ..
		'Lot beats Pass and Drop. AutoDrop throws away Drop items in your inventory. Search takes text or wildcards * ? |',
		ui.chars(W - 2 * PAD, fs - 1), 3)})
end

--------------------------------------------------------------------------------------------------
-- Render
--------------------------------------------------------------------------------------------------
local function onoff(b) return b and 'On' or 'Off' end

local function opt_label(k, label)
	local v = stg:opt(k)
	return (stg:opt_changed(k) and GOLD or WHITE) .. label .. ': ' .. onoff(v) .. (stg:opt_changed(k) and ' *' or '')
end

local function flag_text(row)
	local t = {}
	if row.rare then t[#t + 1] = 'Rare' end
	if row.ex then t[#t + 1] = 'Ex' end
	return table.concat(t, ' ')
end

local function thumb(id, sc)
	local track_h = ROWS * LINE_STEP - 1
	local off, h = sc:thumb(track_h, 12)
	local wdg = by_id[id]
	win:move(wdg, wdg.x, Y_LIST + off)
	win:resize(wdg, TH - 2, h)
end

render = function()
	if not state.open then return end
	local fs = ctx.settings.ui.font_size
	local final = final_sets()
	local pending = stg:pending()

	by_id.bg.box:size(W, window_h())
	by_id.title.label:text(WHITE .. 'Treasury' .. (pending > 0 and (GOLD .. ('   * %d unsaved change%s - saved when you close this window'):format(pending, pending == 1 and '' or 's')) or '') .. '\\cr')

	-- Options
	by_id.o_autodrop.label:text(opt_label('AutoDrop', 'AutoDrop'))
	by_id.o_autostack.label:text(opt_label('AutoStack', 'AutoStack'))
	by_id.o_verbose.label:text(opt_label('Verbose', 'Verbose'))
	local d = tonumber(stg:opt('Delay')) or 0
	by_id.o_delay.label:text((stg:opt_changed('Delay') and GOLD or WHITE) .. ('%.1fs'):format(d))

	-- Tabs
	for k, tab in ipairs(TABS) do
		local wdg = by_id['tab' .. k]
		win:set_color(wdg, tab == state.tab and C.active or win:hover_color(wdg))
	end

	-- Source rows
	local rows = source_rows()
	local off = src_sc:get()
	local chars = ui.chars(SRC_W, fs)
	for n = 1, ROWS do
		local wdg, r = by_id['s' .. n], rows[off + n]
		wdg.visible = r ~= nil
		if r then
			local tags = ''
			for _, L in ipairs(LISTS) do
				if on_all(final, L, r) then tags = tags .. TAG_COLOR[L] .. L:sub(1, 1) end
			end
			local extra = ''
			if r.group then extra = ' (' .. #r.names .. ')'
			elseif r.count and r.count > 1 then extra = ' x' .. r.count end
			local shown = r.label or r.name
			local room = chars - 4 - #extra
			local color = r.heading and DIM or (r.header and WHITE or (r.group and GOLD or WHITE))
			local text = color .. ui.short(shown, room) .. DIM .. extra
			local pad = string.rep(' ', math.max(1, chars - 3 - #ui.short(shown, room) - #extra))
			wdg.label:text(text .. pad .. tags .. '\\cr')
			local base = (r.heading or r.header) and C.header or C.entry
			local c = same_row(state.armed, r) and C.armed or ((win.hovered == wdg.id and not r.heading) and C.hover or base)
			win:set_color(wdg, c)
		end
	end
	thumb('thm_src', src_sc)

	-- Source footer
	local foot
	if state.tab == 'Search' then
		local typing = UI.input:active()
		local t = typing and UI.input.text or state.search
		foot = (typing and GOLD .. 'Search: ' .. WHITE .. t .. GOLD .. '_' or (t ~= '' and (DIM .. 'Search: ' .. WHITE .. t) or (DIM .. 'Click here and type to search all items')))
			.. DIM .. ((#t >= 2) and ('  ' .. math.max(0, #rows - (#rows > 1 and 1 or 0)) .. ' found') or '')
	elseif state.tab == 'Inventory' then
		foot = DIM .. ('Inventory %d/%d   %d kinds of item'):format(state.inv_count or 0, state.inv_max or 0, #rows)
	elseif state.tab == 'Pool' then
		foot = DIM .. (#rows == 0 and 'The treasure pool is empty' or (#rows .. ' item(s) in the treasure pool'))
	else
		foot = DIM .. 'Keyword groups and instance presets'
	end
	by_id.srcfoot.label:text(foot)
	win:set_color(by_id.srcfoot, (state.tab == 'Search' and win.hovered == 'srcfoot') and C.hover or C.slot)

	-- List columns
	local cchars = ui.chars(COL_W, fs)
	for _, L in ipairs(LISTS) do
		local list_rows = stg:rows(L)
		local coff = col_sc[L]:get()
		local count = 0
		for _, r in ipairs(list_rows) do if r.state ~= 'removed' then count = count + 1 end end
		local hdr = by_id['h_' .. L]
		hdr.label:text(WHITE .. L .. DIM .. ('  (%d)'):format(count) .. (state.armed and (GOLD .. '  < add here') or ''))
		win:set_color(hdr, (state.armed and win.hovered == hdr.id) and C.drop or HEAD_COLOR[L])

		for n = 1, ROWS do
			local wdg, r = by_id[L .. n], list_rows[coff + n]
			local c = C.slot
			if r then
				local conflict = L ~= 'Lot' and r.state ~= 'removed' and final.Lot[r.l]
				local both = L == 'Lot' and r.state ~= 'removed' and (final.Pass[r.l] or final.Drop[r.l])
				local mark = (conflict or both) and (GOLD .. ' !') or ''
				local room = cchars - 2 - ((conflict or both) and 2 or 0)
				if r.state == 'added' then
					wdg.label:text(GREEN .. '+ ' .. ui.short(r.name, room) .. mark .. '\\cr'); c = C.added
				elseif r.state == 'removed' then
					wdg.label:text(RED .. '- ' .. ui.short(r.name, room) .. '\\cr'); c = C.removed
				else
					wdg.label:text(WHITE .. '  ' .. ui.short(r.name, room) .. mark .. '\\cr'); c = C.entry
				end
			else
				wdg.label:text('')
			end
			if win.hovered == wdg.id then c = state.armed and C.drop or (r and C.hover or c) end
			win:set_color(wdg, c)
		end
		thumb('thm_' .. L, col_sc[L])

		local adds, rems = 0, 0
		for _, r in ipairs(list_rows) do
			if r.state == 'added' then adds = adds + 1 elseif r.state == 'removed' then rems = rems + 1 end
		end
		by_id['f_' .. L].label:text((adds + rems > 0) and (GREEN .. '+' .. adds .. '  ' .. RED .. '-' .. rems) or (DIM .. 'no changes'))
	end

	-- Switches
	local g, ca = stg.flags.global, stg.flags.copy_all
	by_id.global.label:text((g and GOLD or WHITE) .. 'Send to alts: ' .. onoff(g))
	by_id.copyall.label:text((ca and RED or WHITE) .. 'All characters: ' .. onoff(ca))
	win:set_color(by_id.copyall, ca and C.warn or win:hover_color(by_id.copyall))
	win:set_color(by_id.global, win:hover_color(by_id.global))

	for _, id in ipairs({'helpbtn', 'close', 'o_autodrop', 'o_autostack', 'o_verbose', 'o_delay_m', 'o_delay_p', 'undo',
		'clr_Lot', 'clr_Pass', 'clr_Drop', 'lotall', 'clearall'}) do
		win:set_color(by_id[id], win:hover_color(by_id[id]))
	end
	local BUTTON_TEXT = {passall = 'Pass All', done = 'Done', discard = 'Discard'}
	for _, id in ipairs({'passall', 'done', 'discard'}) do
		local armed = state.confirm and state.confirm.id == id and os.clock() - state.confirm.t < 4
		win:set_color(by_id[id], armed and C.confirm or win:hover_color(by_id[id]))
		by_id[id].label:text(armed and 'Sure?' or BUTTON_TEXT[id])
	end
	win:set_color(by_id.undo, stg:can_undo() and win:hover_color(by_id.undo) or C.disabled)

	-- Detail: line 1 = what you're doing / pointing at, line 2 = pending, line 3 = warnings
	local line1
	local hs = win.hovered and win.hovered:match('^s(%d+)$')
	local hl, hn
	if win.hovered then hl, hn = win.hovered:match('^(%a+)(%d+)$') end
	if state.armed then
		local r = state.armed
		local fl = flag_text(r)
		line1 = GOLD .. 'Picked: ' .. r.name .. (r.group and (' (' .. #r.names .. ' items)') or '') .. (fl ~= '' and (RED .. '  [' .. fl .. ']') or '')
			.. DIM .. '  - click the Lot, Pass or Drop column. Right-click cancels.'
	elseif state.note then
		line1 = state.note
	elseif hs then
		local r = rows[off + tonumber(hs)]
		if r and r.heading then
			line1 = DIM .. 'Pick a group below, then click the Lot, Pass or Drop column.'
		elseif r then
			local on = {}
			for _, L in ipairs(LISTS) do if on_all(final, L, r) then on[#on + 1] = L end end
			local bits = {}
			if r.count then bits[#bits + 1] = 'x' .. r.count end
			if r.equipped then bits[#bits + 1] = 'equipped' end
			local fl = flag_text(r)
			if fl ~= '' then bits[#bits + 1] = fl end
			if r.about then bits[#bits + 1] = r.about end
			line1 = WHITE .. r.name .. DIM .. '  ' .. table.concat(bits, '  ') .. (#on > 0 and ('  on: ' .. table.concat(on, ', ')) or '  (not on any list)') .. '  - click to pick it.'
		end
	elseif hl and (hl == 'Lot' or hl == 'Pass' or hl == 'Drop') then
		local r = stg:rows(hl)[col_sc[hl]:get() + tonumber(hn)]
		if r then
			local fl = ctx.item_flags(r.name)
			local ft = flag_text(fl)
			local what = ({kept = 'Click to take it off ' .. hl .. '.', added = 'New - added when you close. Click to cancel.',
				removed = 'Leaving ' .. hl .. ' when you close. Click to keep it.'})[r.state]
			line1 = WHITE .. r.name .. (ft ~= '' and (RED .. '  [' .. ft .. ']') or '') .. DIM .. '  ' .. what
			if hl ~= 'Lot' and final.Lot[r.l] and r.state ~= 'removed' then line1 = line1 .. GOLD .. '  Also on Lot: Lot wins.' end
		end
	end
	line1 = line1 or (DIM .. 'Click an item on the left, then click the Lot, Pass or Drop column.')

	local line2 = pending > 0
		and (GOLD .. pending .. ' unsaved change' .. (pending == 1 and '' or 's') .. DIM .. ' - saved when you close this window.  Undo steps back.  Discard throws them away.')
		or (DIM .. 'No changes yet. Changes are only saved when you close this window.')
	local warn = warnings(final)
	local line3 = #warn > 0 and (RED .. table.concat(warn, '  |  ')) or ''
	local dchars = ui.chars(W - 2 * PAD, fs)
	by_id.detail.label:text(ui.short(line1, dchars + 60) .. '\\cr\n' .. line2 .. '\\cr\n' .. ui.short(line3, dchars + 20) .. '\\cr')
	win:set_color(by_id.detail, #warn > 0 and {255, 46, 30, 34} or C.slot)

	win:apply_visibility()
end

--------------------------------------------------------------------------------------------------
-- Open / close
--------------------------------------------------------------------------------------------------
function UI.init(c)
	ctx = c
	stg = c.Staging.new(c.saved_list, c.saved_opts)
	UI.input = ui.text_input{max = 30,
		on_change = function(t)
			if t == nil then render() return end   -- Enter/Esc finished typing; keep the search
			state.search = t; state.src_dirty = true; src_sc:reset(); render()
		end,
		on_enter = function(t) state.search = t; state.src_dirty = true; render() end,
		on_cancel = function() render() end}
end

function UI.open()
	build()
	stg:reset()
	state.open, state.armed, state.note, state.confirm, state.src_dirty = true, nil, nil, nil, true
	win:open()
	if state.tab == 'Search' then UI.input:start(state.search) end
	render()
end

-- Closing applies every staged change at once.
function UI.close()
	if not state.open then return end
	local changes = stg:changes()
	state.open, state.armed = false, nil
	UI.input:stop()
	win:close()
	stg:reset()
	ctx.commit(changes)
end

-- Close without saving
function UI.discard(reason)
	if not state.open then return end
	local n = stg:pending()
	state.open, state.armed = false, nil
	UI.input:stop()
	win:close()
	stg:reset()
	ctx.msg((reason or 'Discarded') .. ': ' .. (n > 0 and (n .. ' unsaved change(s) thrown away.') or 'nothing was changed.'))
end

-- The Discard button: closes without saving. With unsaved changes it needs a second click.
function UI.discard_button()
	if stg:pending() > 0 and not (state.confirm and state.confirm.id == 'discard' and os.clock() - state.confirm.t < 4) then
		state.confirm = {id = 'discard', t = os.clock()}
		note(GOLD .. 'Click Discard again within 4 seconds to close WITHOUT saving your changes.')
		render()
		return
	end
	state.confirm = nil
	UI.discard('Discarded')
end

function UI.toggle() if state.open then UI.close() else UI.open() end end
function UI.is_open() return state.open end

-- Inventory or pool changed: redraw soon (several packets usually arrive together)
function UI.data_changed()
	state.src_dirty = true
	if not state.open or state.redraw_pending then return end
	state.redraw_pending = true
	coroutine.schedule(function() state.redraw_pending = false; render() end, 0.3)
end

-- For tests
function UI.state() return state end
function UI.staging() return stg end
function UI.rect(id) local x, y = win:center(id); return x and {x, y} end
function UI.widget(id) return by_id[id] end
function UI.render() render() end

--------------------------------------------------------------------------------------------------
-- Input
--------------------------------------------------------------------------------------------------
right_click = function(w)
	if state.armed then state.armed = nil; state.note = nil; render() end
end

wheel = function(x, y, delta)
	local ox, oy = win:origin()
	if y < oy + Y_LIST or y >= oy + Y_FOOT then return false end
	local rx = x - ox
	if rx >= X_SRC and rx < X_SRC + SRC_W + TH then src_sc:wheel(delta); render(); return true end
	for _, L in ipairs(LISTS) do
		if rx >= X_COL[L] and rx < X_COL[L] + COL_W + TH then col_sc[L]:wheel(delta); render(); return true end
	end
	return false
end

function UI.mouse(kind, x, y, delta)
	if not state.open then return false end
	return win:mouse(kind, x, y, delta)
end

function UI.keyboard(dik, down)
	if not state.open or not UI.input then return false end
	return UI.input:key(dik, down)
end

return UI

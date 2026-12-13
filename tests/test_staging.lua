-- python tests/run.py tests/test_staging.lua
local Staging = require('staging')

local fails = 0
local function check(c, w) if c then print('ok   ' .. w) else fails = fails + 1; print('FAIL ' .. w) end end

local saved = {Lot = {['Beitetsu'] = true}, Pass = {['Bat Wing'] = true}, Drop = {['Bat Wing'] = true, ['Pebble'] = true}}
local opts = {AutoDrop = false, AutoStack = true, Verbose = false, Delay = 0}
local s = Staging.new(function(L) return saved[L] end, function() return opts end)

check(s:pending() == 0, 'starts with nothing pending')
check(s:add('Drop', 'Oracle\'s Cap') == 1, 'add one')
check(s:state('Drop', 'oracle\'s cap') == 'added', 'state added (any case)')
check(s:add('Drop', 'Pebble') == 0, 'adding a saved name does nothing')
check(not s:toggle('Drop', 'Nope'), 'toggling an unknown name does nothing')
check(s:toggle('Drop', 'Pebble') and s:state('Drop', 'Pebble') == 'removed', 'click saved row marks it to leave')
check(s:toggle('Drop', 'Pebble') and s:state('Drop', 'Pebble') == 'kept', 'click again keeps it')
s:toggle('Drop', 'Pebble')
local rows = s:rows('Drop')
check(rows[1].state ~= 'kept' and rows[2].state ~= 'kept' and rows[3].state == 'kept', 'changed rows come first')
check(s:count('Drop') == 2, 'count after closing')
check(s:pending() == 2, 'two pending')
s:add('Drop', 'Pebble')
check(s:state('Drop', 'Pebble') == 'kept', 'adding a removed name restores it')
check(s:undo() and s:state('Drop', 'Pebble') == 'removed', 'undo')

check(s:set_opt('AutoDrop', true) and s:opt('AutoDrop') == true and s:opt_changed('AutoDrop'), 'option staged')
s:set_opt('AutoDrop', false)
check(not s:opt_changed('AutoDrop'), 'setting back to saved value clears it')
check(opts.AutoDrop == false, 'saved options untouched')

s:clear('Lot')
check(s:state('Lot', 'Beitetsu') == 'removed', 'clear marks saved names to leave')
local c = s:changes()
check(#c.lists.Lot.rem == 1 and c.lists.Lot.rem[1] == 'Beitetsu', 'changes list the removal with its saved spelling')
check(#c.lists.Drop.add == 1 and #c.lists.Drop.rem == 1, 'drop changes')
check(saved.Lot['Beitetsu'] and saved.Drop['Pebble'], 'nothing saved before closing')

-- A list change made elsewhere while the window is open isn't undone by closing
saved.Drop["Oracle's Cap"] = true
c = s:changes()
check(#c.lists.Drop.add == 0, 'name saved elsewhere is no longer an add')
check(s:state('Drop', "Oracle's Cap") == 'kept', 'and shows as saved')

s:clear_all()
check(s:state('Pass', 'Bat Wing') == 'removed' and s:state('Drop', 'Bat Wing') == 'removed', 'clear all')
s:add('Pass', {'A', 'B', 'C'})
check(s:count('Pass') == 3, 'group add')
check(s:set_flag('copy_all', true) and s:changes().copy_all, 'copy_all flag')
s:reset()
check(s:pending() == 0 and not s:can_undo(), 'reset drops everything')

print(fails == 0 and 'ALL PASS' or (fails .. ' FAILED'))

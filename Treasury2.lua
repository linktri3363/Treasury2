_addon.name = 'Treasury2'
_addon.author = 'Ihina; window and fixes by Linktri'
_addon.version = '2.0.0'
_addon.commands = {'treasury', 'tr'}

res = require('resources')
config = require('config')
packets = require('packets')
require('logger')

local GROUPS = require('groups')
local PRESETS = require('presets')
local Staging = require('staging')
local UI = require('ui')

local MIN_TREASURE_SLOT_INDEX = 0
local MAX_TREASURE_SLOT_INDEX = 9
local LISTS = {'Lot', 'Pass', 'Drop'}

defaults = {}
defaults.Pass = S{}
defaults.Lot = S{}
defaults.Drop = S{}
defaults.AutoDrop = false
defaults.AutoStack = true
defaults.Delay = 0
defaults.Verbose = false
defaults.ui = {}
defaults.ui.pos = {x = 220, y = 160}
defaults.ui.font = 'Consolas'
defaults.ui.font_size = 10
defaults.ui.show_help = true

settings = config.load(defaults)

all_ids = T{}
for item in res.items:it() do
    local name = item.name:lower()
    if not all_ids[name] then
        all_ids[name] = S{}
    end
    local name_log = item.name_log:lower()
    if not all_ids[name_log] then
        all_ids[name_log] = S{}
    end
    all_ids[name]:add(item.id)
    all_ids[name_log]:add(item.id)
end

code = {}
code.pass = S{}
code.lot = S{}
code.drop = S{}

local flatten = function(s)
    return s:reduce(function(s1, s2)
        return s1 + s2
    end, S{})
end

local extract_ids = function(settings_table, key)
    local valid = settings_table[key]:filter(function(name)
        local found = all_ids[name:lower()] ~= nil
        if not found then
            print(('Treasury: Item "%s" not found in %s list.'):format(name, key))
        end
        return found
    end)
    return flatten(valid:map(table.get+{all_ids} .. string.lower))
end

local function rebuild_codes()
    code.pass = extract_ids(settings, 'Pass')
    code.lot = extract_ids(settings, 'Lot')
    code.drop = extract_ids(settings, 'Drop')
end

config.register(settings, function(settings_table)
    code.pass = extract_ids(settings_table, 'Pass')
    code.lot = extract_ids(settings_table, 'Lot')
    code.drop = extract_ids(settings_table, 'Drop')
end)

lotpassdrop_commands = T{
    lot = 'Lot',
    l = 'Lot',
    pass = 'Pass',
    p = 'Pass',
    drop = 'Drop',
    d = 'Drop',
}

addremove_commands = T{
    add = 'add',
    a = 'add',
    ['+'] = 'add',
    remove = 'remove',
    r = 'remove',
    ['-'] = 'remove',
}

bool_values = T{
    ['on'] = true,
    ['1'] = true,
    ['true'] = true,
    ['off'] = false,
    ['0'] = false,
    ['false'] = false,
}

inventory_id = res.bags:with('english', 'Inventory').id

function lotpassdrop(command1, command2, ids)
    local action = command1:lower()
    local names = ids:map(table.get-{'name'} .. table.get+{res.items})
    if command2 == 'add' then
        log('Adding to ' .. action .. ' list:', names)
        code[action] = code[action] + ids
        settings[command1] = settings[command1] + names
    else
        log('Removing from ' .. action .. ' list:', names)
        code[action] = code[action] - ids
        settings[command1] = settings[command1] - names
    end

    settings:save()
    force_check()
end

--------------------------------------------------------------------------------------------------
-- Lotting, passing and dropping.
-- Each action is checked again at the moment it runs (after the random delay), so a delayed action
-- never hits the wrong item: a treasure slot can be refilled by a new item, and an inventory slot
-- can hold something else after a sort, while the delay is running.
--------------------------------------------------------------------------------------------------
local queued = {}

local function wanted_drop(id)
    -- An item on the Lot list is never dropped, even if it's also on the Drop list
    return settings.AutoDrop and code.drop:contains(id) and not code.lot:contains(id)
end

local function run_action(kind, id, index)
    queued[kind .. ':' .. index] = nil

    if kind == 'drop' then
        local item = windower.ffxi.get_items(inventory_id, index)
        if not (item and item.id == id and item.status == 0 and wanted_drop(id)) then return end
        if settings.Verbose then log(('Dropping %s'):format(res.items[id].name:color(258))) end
        windower.ffxi.drop_item(index, item.count)
        return
    end

    local treasure = windower.ffxi.get_items('treasure')
    local slot = treasure and treasure[index]
    if not (slot and slot.item_id == id) then return end

    if kind == 'lot' then
        if not code.lot:contains(id) then return end
        local inventory = windower.ffxi.get_items(inventory_id)
        if inventory.max - inventory.count <= 1 then return end
        if settings.Verbose then log(('Lotting %s'):format(res.items[id].name:color(258))) end
        windower.ffxi.lot_item(index)
    else
        if code.lot:contains(id) or not (code.pass:contains(id) or code.drop:contains(id)) then return end
        if settings.Verbose then log(('Passing %s'):format(res.items[id].name:color(258))) end
        windower.ffxi.pass_item(index)
    end
end

local function act(kind, id, index)
    local key = kind .. ':' .. index
    if queued[key] then return end
    queued[key] = true
    coroutine.schedule(function() run_action(kind, id, index) end, (math.random() + 1) / 2 * (tonumber(settings.Delay) or 0))
end

function force_check()
    local items = windower.ffxi.get_items()

    -- Check treasure pool
    for index, item in pairs(items.treasure) do
        check(index, item.item_id)
    end

    -- Check inventory for unwanted items
    if settings.AutoDrop then
        for index, item in pairs(items.inventory) do
            if type(item) == 'table' and wanted_drop(item.id) and item.status == 0 then
                act('drop', item.id, index)
            end
        end
    end
end

function check(slot_index, item_id)
    if (code.drop:contains(item_id) or code.pass:contains(item_id)) and not code.lot:contains(item_id) then
        act('pass', item_id, slot_index)
    elseif code.lot:contains(item_id) then
        local inventory = windower.ffxi.get_items(inventory_id)
        if inventory.max - inventory.count > 1 then
            act('lot', item_id, slot_index)
        end
    end
end

function find_id(name)
    if name == 'pool' then
        return pool_ids()
    elseif GROUPS.by_key[name] then
        return S(GROUPS.by_key[name].ids)
    else
        return flatten(S(all_ids:key_filter(windower.wc_match-{name})))
    end
end

function pool_ids()
    return S(T(windower.ffxi.get_items('treasure')):map(table.get-{'item_id'}))
end

stack = (function()
    local wait_time = 0

    local fn = function()
        if os.clock() - last_stack_time > 2 then
            packets.inject(packets.new('outgoing', 0x03A))
            last_stack_time = os.clock()
            wait_time = 0
        elseif os.clock() - last_stack_time > wait_time then
            wait_time = wait_time + 0.45
            stack:schedule(0.5)
        end
    end
    return fn:cond(function()
        return settings.AutoStack
    end)
end)()

stack_ids = S{0x01F, 0x020}
last_stack_time = 0
windower.register_event('incoming chunk', function(id, data)
    if id == 0x0D2 then
        local treasure = packets.parse('incoming', data)
        check(treasure.Index, treasure.Item)
        UI.data_changed()

    elseif id == 0x0D3 then
        UI.data_changed()

    elseif stack_ids:contains(id) then
        local chunk = packets.parse('incoming', data)

        -- Ignore items in other bags
        if chunk.Bag ~= inventory_id then
            return
        end
        UI.data_changed()

        if id == 0x020 and chunk.Status == 0 and wanted_drop(chunk.Item) then
            act('drop', chunk.Item, chunk.Index)
        else
            -- Don't need to stack in the other case, as a new inventory packet will come in after the drop anyway
            stack()
        end
    end
end)

windower.register_event('ipc message', function(msg)
    local args = msg:split(' ')
    if args:remove(1) ~= 'treasury' then return end
    local list, op = args:remove(1), args:remove(1)
    if not (list and S(LISTS):contains(list) and (op == 'add' or op == 'remove')) then return end
    local ids = S{}
    for _, a in ipairs(args) do
        local id = tonumber(a)
        if id and res.items[id] then ids:add(id) end
    end
    if ids:empty() then return end
    lotpassdrop(list, op, ids)
end)

windower.register_event('load', force_check:cond(table.get-{'logged_in'} .. windower.ffxi.get_info))

--------------------------------------------------------------------------------------------------
-- Pool commands (used by the typed commands and the window's buttons)
--------------------------------------------------------------------------------------------------
local function pool_command(kind)
    local party = windower.ffxi.get_party()
    local lots = party and party.p0 and party.p0.lots or {}
    local treasure = windower.ffxi.get_items('treasure') or {}
    local n = 0
    for idx = MIN_TREASURE_SLOT_INDEX, MAX_TREASURE_SLOT_INDEX do
        if treasure[idx] then
            if kind == 'done' and lots[idx] == nil then
                -- Pass if we haven't lotted or passed.
                windower.ffxi.pass_item(idx); n = n + 1
            elseif kind == 'passall' and (lots[idx] == nil or type(lots[idx]) == 'number') then
                -- Pass if we haven't passed (will pass if lotted).
                windower.ffxi.pass_item(idx); n = n + 1
            elseif kind == 'lotall' and lots[idx] == nil then
                -- Lot if we haven't lotted or passed.
                windower.ffxi.lot_item(idx); n = n + 1
            end
        end
    end
    return n
end

local function set_toggle(key, label, value)
    if value ~= nil then
        local b = bool_values[value:lower()]
        if b == nil then
            error('Use on or off (or leave it blank to toggle).')
            return
        end
        settings[key] = b
    else
        settings[key] = not settings[key]
    end
    settings:save()
    log(('%s %s'):format(label, settings[key] and 'enabled' or 'disabled'))
    if key == 'AutoDrop' and settings.AutoDrop then force_check() end
end

--------------------------------------------------------------------------------------------------
-- The window
--------------------------------------------------------------------------------------------------
local function item_name(id) return res.items[id] and res.items[id].name end

local function flags_of(id)
    local item = res.items[id]
    local f = item and item.flags
    local has = function(n) return f ~= nil and type(f) == 'table' and (f[n] or (f.contains and f:contains(n))) and true or false end
    return {rare = has('Rare'), ex = has('Exclusive')}
end

-- Rows for the Inventory tab: one per item, stacks added together
local function inventory_rows()
    local bag = windower.ffxi.get_items(inventory_id)
    local by_id, rows = {}, {}
    if bag then
        for index = 1, bag.max or 80 do
            local it = bag[index]
            if type(it) == 'table' and it.id and it.id ~= 0 and res.items[it.id] then
                local r = by_id[it.id]
                if not r then
                    local f = flags_of(it.id)
                    r = {name = item_name(it.id), id = it.id, count = 0, rare = f.rare, ex = f.ex, equipped = false}
                    by_id[it.id] = r
                    rows[#rows + 1] = r
                end
                r.count = r.count + (it.count or 1)
                if it.status ~= 0 then r.equipped = true end
            end
        end
    end
    table.sort(rows, function(a, b) return a.name:lower() < b.name:lower() end)
    return rows, bag and bag.count or 0, bag and bag.max or 0
end

local function pool_rows()
    local rows = {}
    local treasure = windower.ffxi.get_items('treasure') or {}
    for idx = MIN_TREASURE_SLOT_INDEX, MAX_TREASURE_SLOT_INDEX do
        local t = treasure[idx]
        if t and t.item_id and res.items[t.item_id] then
            local f = flags_of(t.item_id)
            rows[#rows + 1] = {name = item_name(t.item_id), id = t.item_id, slot = idx, rare = f.rare, ex = f.ex}
        end
    end
    return rows
end

local function names_for(ids)
    local names, seen = {}, {}
    for _, id in ipairs(ids) do
        local n = item_name(id)
        if n and not seen[n:lower()] then seen[n:lower()] = true; names[#names + 1] = n end
    end
    return names
end

-- Groups tab: Treasury's keyword groups, then each instance preset (a header row for the whole
-- instance, then one row per item type)
local group_cache
local function group_rows()
    if group_cache then return group_cache end
    local rows = {}
    rows[#rows + 1] = {name = 'Keyword groups', heading = true}
    for _, g in ipairs(GROUPS.list) do
        rows[#rows + 1] = {name = g.label, label = '  ' .. g.label, group = true, names = names_for(g.ids), about = g.about, key = g.key}
    end
    for _, p in ipairs(PRESETS) do
        local all = {}
        for _, g in ipairs(p.groups) do for _, id in ipairs(g.ids) do all[#all + 1] = id end end
        rows[#rows + 1] = {name = p.name .. ' (everything)', label = p.name, group = true, header = true,
            names = names_for(all), about = 'Every item in the ' .. p.name .. ' preset'}
        for _, g in ipairs(p.groups) do
            rows[#rows + 1] = {name = p.name .. ': ' .. g.label, label = '  ' .. g.label, group = true,
                names = names_for(g.ids), about = p.name .. ' preset'}
        end
    end
    group_cache = rows
    return rows
end

-- Search: plain text matches anywhere in the name; text with * ? or | uses Windower wildcards,
-- exactly like //tr lot add <name>.
local name_index
local function search_rows(text)
    if not name_index then
        name_index = {}
        local seen = {}
        for item in res.items:it() do
            local l = item.name:lower()
            if not seen[l] then
                seen[l] = true
                name_index[#name_index + 1] = {name = item.name, l = l, log = item.name_log:lower(), id = item.id}
            end
        end
        table.sort(name_index, function(a, b) return a.l < b.l end)
    end
    local rows = {}
    text = (text or ''):lower()
    if #text < 2 then return rows end
    local wild = text:find('[%*%?|]') ~= nil
    for _, e in ipairs(name_index) do
        local hit
        if wild then hit = windower.wc_match(e.l, text) or windower.wc_match(e.log, text)
        else hit = e.l:find(text, 1, true) or e.log:find(text, 1, true) end
        if hit then
            local f = flags_of(e.id)
            rows[#rows + 1] = {name = e.name, id = e.id, rare = f.rare, ex = f.ex}
            if #rows >= 1000 then break end
        end
    end
    return rows
end

local function item_flags_by_name(name)
    local ids = all_ids[name:lower()]
    if not ids then return {rare = false, ex = false} end
    local out = {rare = false, ex = false}
    for id in ids:it() do
        local f = flags_of(id)
        out.rare = out.rare or f.rare
        out.ex = out.ex or f.ex
    end
    return out
end

local function saved_list(L)
    local t = {}
    for name in settings[L]:it() do t[name] = true end
    return t
end

local function saved_opts()
    return {AutoDrop = settings.AutoDrop, AutoStack = settings.AutoStack, Verbose = settings.Verbose, Delay = tonumber(settings.Delay) or 0}
end

local function name_ids(name)
    return all_ids[name:lower()] or S{}
end

-- Apply everything the window staged. Called when the window closes.
local function commit(ch)
    local summary, any = {}, false

    for _, L in ipairs(LISTS) do
        local c = ch.lists[L]
        if #c.add > 0 then settings[L] = settings[L] + S(c.add); any = true end
        if #c.rem > 0 then settings[L] = settings[L] - S(c.rem); any = true end
        if #c.add > 0 or #c.rem > 0 then
            summary[#summary + 1] = ('%s +%d -%d'):format(L, #c.add, #c.rem)
        end
    end
    for k, v in pairs(ch.opts) do
        settings[k] = v
        any = true
        summary[#summary + 1] = ('%s %s'):format(k, type(v) == 'boolean' and (v and 'on' or 'off') or tostring(v) .. 's')
    end

    if not any and not ch.copy_all then
        log('Window closed. Nothing changed.')
        return
    end

    rebuild_codes()
    settings:save()
    if #summary > 0 then log('Saved: ' .. table.concat(summary, ', ')) end
    if #ch.lists.Drop.add > 0 then log('Now on the Drop list:', table.concat(ch.lists.Drop.add, ', ')) end

    if ch.copy_all then
        config.save(settings, 'all')
        log('These settings are now used by all your characters.')
    end

    if ch.global then
        for _, L in ipairs(LISTS) do
            for _, op in ipairs({'add', 'rem'}) do
                local ids = S{}
                for _, name in ipairs(ch.lists[L][op]) do ids = ids + name_ids(name) end
                if not ids:empty() then
                    windower.send_ipc_message(('treasury %s %s %s'):format(L, op == 'add' and 'add' or 'remove', ids:concat(' ')))
                end
            end
        end
        log('List changes sent to your other characters that are logged in.')
    end

    force_check()
end

UI.init({
    settings = settings,
    saved_list = saved_list,
    saved_opts = saved_opts,
    inventory = inventory_rows,
    pool = pool_rows,
    groups = group_rows,
    search = search_rows,
    item_flags = item_flags_by_name,
    commit = commit,
    pool_command = pool_command,
    msg = function(s) log(s) end,
    Staging = Staging,
})

windower.register_event('mouse', function(kind, x, y, delta, blocked)
    if blocked then return end
    return UI.mouse(kind, x, y, delta)
end)

windower.register_event('keyboard', function(dik, down, flags, blocked)
    if blocked then return end
    return UI.keyboard(dik, down)
end)

-- Never apply staged changes behind the player's back
windower.register_event('logout', function()
    if UI.is_open() then UI.discard('You logged out') end
end)
windower.register_event('unload', function()
    if UI.is_open() then UI.discard('Treasury was unloaded') end
end)

--------------------------------------------------------------------------------------------------
-- Commands
--------------------------------------------------------------------------------------------------
windower.register_event('addon command', function(command1, command2, ...)
    local args = L{...}
    local global = false

    if args[1] == 'global' then
        global = true
        args:remove(1)
    end

    command1 = command1 and command1:lower() or 'help'
    command2 = command2 and command2:lower() or nil

    local name = args:concat(' ')
    if lotpassdrop_commands:containskey(command1) then
        command1 = lotpassdrop_commands[command1]

        if addremove_commands:containskey(command2) then
            command2 = addremove_commands[command2]

            local ids = find_id(name)
            if ids:empty() then
                error(('No items found that match: %s'):format(name))
                return
            end
            lotpassdrop(command1, command2, ids)

            if global then
                windower.send_ipc_message(('treasury %s %s %s'):format(command1, command2, ids:concat(' ')))
            end

        elseif command2 == 'clear' then
            code[command1:lower()]:clear()
            settings[command1]:clear()
            settings:save()
            log(command1 .. ' list cleared.')

        elseif command2 == 'list' then
            log(command1 .. ':')
            for item in settings[command1]:it() do
                log('    ' .. item)
            end

        end

    elseif command1 == 'ui' or command1 == 'gui' or command1 == 'window' then
        if command2 == 'discard' then
            if UI.is_open() then UI.discard('Discarded') else log('The window is not open.') end
        else
            UI.toggle()
        end

    elseif command1 == 'done' or command1 == 'passall' or command1 == 'lotall' then
        pool_command(command1)

    elseif command1 == 'clearall' then
        code.pass:clear()
        code.lot:clear()
        code.drop:clear()
        settings.Pass:clear()
        settings.Lot:clear()
        settings.Drop:clear()
        settings:save()
        log('Lot, Pass and Drop lists cleared.')

    elseif command1 == 'autodrop' then
        set_toggle('AutoDrop', 'AutoDrop', command2)

    elseif command1 == 'autostack' then
        set_toggle('AutoStack', 'AutoStack', command2)

    elseif command1 == 'verbose' then
        set_toggle('Verbose', 'Verbose output', command2)

    elseif command1 == 'delay' then
        local d = command2 and tonumber(command2)
        if not d or d < 0 then
            error('Please specify a value in seconds for the new delay')
            return
        end

        settings.Delay = d
        settings:save()
        log(('Delay set to %.1f seconds'):format(settings.Delay))

    elseif command1 == 'save' then
        config.save(settings, 'all')
        log('These settings are now used by all your characters.')

    elseif command1 == 'help' then
        print(('%s v%s'):format(_addon.name, _addon.version))
        print('    \\cs(255,255,255)ui\\cr - Opens or closes the Treasury window. Changes are saved when you close it')
        print('    \\cs(255,255,255)ui discard\\cr - Closes the window and throws away its unsaved changes')
        print('    \\cs(255,255,255)lot|pass|drop add|remove [global] <name>\\cr - Adds or removes all items matching <name> to the specified list')
        print('    \\cs(255,255,255)lot|pass|drop clear\\cr - Clears the specified list for the current character')
        print('    \\cs(255,255,255)lot|pass|drop list\\cr - Lists all items on the specified list for the current character')
        print('    \\cs(255,255,255)lotall|passall\\cr - Lots/Passes all items currently in the pool')
        print('    \\cs(255,255,255)done\\cr - Passes all items currently in the pool that have not been lotted on by the current character')
        print('    \\cs(255,255,255)clearall\\cr - Removes lotting/passing/dropping settings for this character')
        print('    \\cs(255,255,255)autodrop [on|off]\\cr - Enables/disables (or toggles) the auto-drop setting')
        print('    \\cs(255,255,255)verbose [on|off]\\cr - Enables/disables (or toggles) the verbose setting')
        print('    \\cs(255,255,255)autostack [on|off]\\cr - Enables/disables (or toggles) the autostack feature')
        print('    \\cs(255,255,255)delay <value>\\cr - Allows you to change the delay of actions (default: 0)')
        print('    \\cs(255,255,255)save\\cr - Makes this character\'s settings the settings for ALL characters')

    end
end)

--[[
Copyright © 2014-2018, Windower
All rights reserved.

Redistribution and use in source and binary forms, with or without modification, are permitted provided that the following conditions are met:

    * Redistributions of source code must retain the above copyright notice, this list of conditions and the following disclaimer.
    * Redistributions in binary form must reproduce the above copyright notice, this list of conditions and the following disclaimer in the documentation and/or other materials provided with the distribution.
    * Neither the name of Windower nor the names of its contributors may be used to endorse or promote products derived from this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL Windower BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
]]

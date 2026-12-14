# Treasury2

Treasury manages the treasure pool for you and keeps your inventory clean. It does three things:
1. It lots or passes on items in the treasure pool, using your Lot, Pass and Drop lists
2. It stacks items in your inventory after it changes (AutoStack)
3. It drops unwanted items from your inventory (AutoDrop)

Treasury2 is Ihina's Treasury with an in-game window and some safety fixes. All the old commands still work.

## The window

Type `//tr ui` to open it.

- **Left side:** the items you can pick from. There are four tabs:
  - **Inventory:** what you are carrying
  - **Pool:** what is in the treasure pool right now
  - **Groups:** Treasury's keyword groups (crystals, seals, geodes and so on), then the instance presets (see below)
  - **Search:** every item in the game. Type part of a name, or use wildcards `*` `?` `|` just like `//tr lot add`. A wildcard search also gives you an "All N matches" row
- **Right side:** your Lot, Pass and Drop lists.

To **add** an item: click it on the left, then click the Lot, Pass or Drop column. Right-click cancels.
To **take an item off** a list: click it in that column. Click it again to keep it.

Item tags on the left show which lists an item is on: **L**ot, **P**ass, **D**rop.
A gold `!` means an item is on Lot and also on Pass or Drop. Lot wins.

### Instance presets

The Groups tab has a preset for each of these, split into item types:

| Preset | Item types |
|---|---|
| Omen | All scales, then one row per boss: Fu, Gin, Kei, Kin, Kyou, Ou, and the three third-floor Glassy NMs |
| Dynamis | Currency, relic armor, relic armor -1, relic capes/belts/stones, Forgotten items, Hydra armor, base relic weapons, misc. items, then one row per zone with its NM drops (bijous, Odious items, Fiendish Tomes, Oneiros/Mujin/Demonry/Archon gear and so on), Beaucedine attestations, Xarcabard goads and fragments |
| Dynamis-Divergence | Cards and medals, shards and voids (moldy weapons and crystals come from Aurix, not the pool, so they aren't here; the `moldy` and `dynad` keyword groups still have them) |
| Einherjar | Einherjar abjurations, HNM abjurations, Odin gear, chamber boss items, crate materials |
| Escha - Zi'Tah | One row per Geas Fete boss (T1, T2, T3) and HELM boss, with that boss's drops |
| Escha - Ru'Aun | One row per Geas Fete boss with its gear and abjurations: T1, T2, T3, the Ark Angels, the five Heavenly Beasts and all eleven Warders |
| Reisenjima | One row per Geas Fete boss (T1, T2, T3) and per HELM boss (Teles, Zerde, Vinipata, Schah, Albumen, Onychophora, Erinys) |
| Escha extras | Eschalixirs, Ethereal Incense, Ayapec's Shell, Beitetsu, Riftcinder, Riftborn Boulder; attestations and pulse cells |
| Vagary | One row per boss: Palloritus, Putraxia, Rancibus, Perfidien, Plouton, plus the gate mobs |
| Delve | Delve I and Delve II armor, weapons and accessories, and boss items; Airlixirs and yggzi |
| Salvage | The level 15/25/35 armor components for each set: Ares', Skadi's, Usukane, Marduk's, Morrigan's, plus Alexandrite (cells are left out; Cellvage handles those) |
| Nyzul Isle | Armor, vigil weapons, ??? items |

Pick an item type (or the instance name for everything in it), then click Lot, Pass or Drop, just like any other item. Presets never put anything on a list by themselves.

Remember that Treasury's lists work everywhere, not only in that instance. If you put Gold Ingot (from the Einherjar crate materials) on Pass, you will pass Gold Ingots everywhere.

Every preset was checked against bg-wiki's own pages. Every item id in the presets was checked against Windower's item list (`python tests/check_presets.py <Windower>/res/items.lua`).

### Nothing is saved until you close the window

Every change waits until you close the window. Pending changes have colors:
- green `+` means the item is new on that list
- red `-` means the item is leaving that list

The bottom box tells you how many changes are waiting. It also warns you in red about anything closing will do right away, like dropping an item from your inventory or passing on something in the pool.

- **Close** (the X button, or `//tr ui` again): saves everything
- **Undo:** steps back one change at a time
- **Discard:** closes the window and throws all the changes away. If you have unsaved changes, click it a second time to confirm
- `//tr ui discard`: the same as the Discard button, typed
- Logging out or unloading Treasury while the window is open also throws the changes away. Nothing is ever saved behind your back.

### Settings in the window

| Button | What it does |
|---|---|
| AutoDrop | Drop items on your Drop list from your inventory |
| AutoStack | Stack items in your inventory after it changes |
| Verbose | Say in chat each time Treasury lots, passes or drops |
| Delay - / + | Wait a random time (half to all of this many seconds) before each lot, pass or drop |
| Clear (under a list) | Take everything off that list |
| Clear All | Take everything off all three lists |
| Send to alts | When you close, also send your list changes to your other characters that are logged in (like `global`) |
| All characters | When you close, make this character's lists and settings the ones **every** character uses (like `//tr save`). This replaces your other characters' own lists |

These are saved when you close the window too.

**Lot All, Pass All and Done** act on the treasure pool right away, because the pool won't wait. Pass All and Done ask you to click a second time first.

## Commands

All commands can start with `//treasury` or `//tr`. `lot`, `pass` and `drop` can be shortened to `l`, `p` and `d`. `add` and `remove` can be shortened to `a` or `+` and `r` or `-`.

`//tr ui` opens or closes the window. Closing saves.

`//tr ui discard` closes the window without saving.

`//tr lot|pass|drop add|remove [global] <name>`

Adds or removes all items matching `name`. `name` can use Windower wildcards (`*`, `?`, `|`). It changes the current character's lists. With `global`, it also sends the change to your other characters that are logged in on this computer.

These keywords work for `name`:
* `crystals`: all crystals (not the HQ synthesis crystals)
* `geodes`: all NQ geodes
* `avatarites`: all HQ geodes
* `currency`: all Dynamis currency (all three tiers of all three kinds)
* `seals`: Beastmen's and Kindred's seals and crests
* `detritus`: Swart Astral Detritus and Murky Astral Detritus
* `heroism`: Heroism Crystal and Heroism Aggregate
* `moldy`: all moldy weapons and neck items from Dynamis Divergence
* `dynad`: all three card types, all three medal types, and the crafting materials from Dynamis Divergence
* `papers`: all shards and all void items from Dynamis Divergence
* `pool`: everything in the treasure pool right now

`//tr lot|pass|drop clear|list`

Clears that list for this character, or shows what is on it.

`//tr lotall|passall`

Lots or passes on everything in the pool.

`//tr done`

Passes on everything in the pool you haven't lotted or passed yet, like the in-game "Done" menu command.

`//tr clearall`

Clears this character's Lot, Pass and Drop lists.

`//tr delay <seconds>`

Waits a random time before each lot, pass or drop: between half the number and the full number. `//tr delay 4` waits 2 to 4 seconds.

`//tr autodrop|autostack|verbose [on|off]`

Turns the setting on or off. Leave off `on|off` to switch it.

`//tr save`

Makes this character's settings the settings for **all** characters. This replaces every other character's own lists.

## Rules Treasury follows

- An item on the Lot list is always lotted, never passed, and never auto-dropped, even if it's also on Pass or Drop.
- Items on the Drop list are passed in the pool. With AutoDrop on, they are also dropped from your inventory.
- Treasury only lots when you have at least 2 free inventory slots.
- With a delay, Treasury checks the item again just before it acts. If the pool slot or inventory slot now holds a different item, it does nothing.

## What changed from Treasury 1.2.1.1

- New in-game window (`//tr ui`) that saves only when you close it
- Delayed lots, passes and drops can no longer hit the wrong item. Before, a pool slot could be refilled, or the inventory could be sorted, while the delay ran, and Treasury would act on whatever was in that slot
- AutoDrop never drops an item that's on your Lot list
- `//tr delay` is now saved (before, it was lost when Treasury reloaded)
- `//tr autodrop yes` (or any value other than on/off) no longer breaks the setting
- `global` is described correctly: it reaches your other characters that are **logged in**, not every character
- Item-flag warnings: the window marks Rare and Ex items in red

## Tests

`pip install lupa`, then from this folder:
```
python tests/run.py tests/test_staging.lua
python tests/run.py tests/test_engine.lua <path to Windower's addons/libs folder>
python tests/check_presets.py <path to Windower's res/items.lua>
```
The engine test runs the real `Treasury2.lua` with Windower's own libraries and a pretend game.

## Credits

Treasury by Ihina (Windower, BSD license; see the end of `Treasury2.lua`). Window, staging and fixes by Linktri @ Asura. The window uses [LinkUI](https://github.com/linktri3363/LinkUI) 1.2.0.

--------------------------------------------------------------------------------------------------
-- groups.lua - Treasury's keyword groups (//tr lot add crystals, etc.), shared by the commands
-- and the window's Groups tab.
--------------------------------------------------------------------------------------------------
local G = {}

local function range(a, b)
	local t = {}
	for id = a, b do t[#t + 1] = id end
	return t
end

-- In the order the Groups tab shows them
G.list = {
	{key = 'crystals',   label = 'Crystals',       about = 'All NQ crystals', ids = range(4096, 4103)},
	{key = 'seals',      label = 'Seals',          about = "Beastmen's/Kindred's seals and crests", ids = {1126, 1127, 2955, 2956, 2957}},
	{key = 'currency',   label = 'Dynamis currency', about = 'All three tiers of all three kinds', ids = range(1449, 1457)},
	{key = 'geodes',     label = 'Geodes',         about = 'NQ geodes', ids = range(3297, 3304)},
	{key = 'avatarites', label = 'Avatarites',     about = 'HQ geodes', ids = range(3520, 3527)},
	{key = 'detritus',   label = 'Astral detritus', about = 'Swart and Murky Astral Detritus', ids = {9875, 9876}},
	{key = 'heroism',    label = 'Heroism',        about = 'Heroism Crystal and Heroism Aggregate', ids = {9877, 9878}},
	{key = 'moldy',      label = 'Moldy items',    about = 'Dynamis Divergence moldy weapons and necks',
		ids = {9773, 9830, 9831, 9832, 9833, 9834, 9835, 9836, 9837, 9838, 9839, 9840, 9841, 9843, 9868, 9869, 9870, 9871, 9872, 9873, 9874}},
	{key = 'dynad',      label = 'Divergence cards/medals', about = 'Cards, medals and crafting materials', ids = {9538, 9539, 9540, 9541, 9542, 9543, 9844, 9845}},
	{key = 'papers',     label = 'Divergence shards/voids', about = 'All shards and void items', ids = range(9544, 9763)},
}

G.by_key = {}
for _, g in ipairs(G.list) do G.by_key[g.key] = g end

return G

--------------------------------------------------------------------------------------------------
-- presets.lua - Instance presets for the window's Groups tab. Generated: every id was checked against
-- Windower's item resources. Sources: bg-wiki (Omen, Dynamis, Divergence, Einherjar, Vagary, Delve,
-- Nyzul, Salvage). Escha/Reisenjima: per-boss Geas Fete tables, spot-checked boss by boss on bg-wiki.
-- Each instance is split into item types; pick one and send it to Lot, Pass or Drop. Nothing is placed
-- on a list automatically.
--------------------------------------------------------------------------------------------------
return {
	{name = "Omen", groups = {
		-- Fu's Scale, Kyou's Scale, Kei's Scale, Gin's Scale, ...
		{label = "Scales", ids = {
			9307, 9306, 9305, 9304, 9303}},
		-- Nisroch Jerkin, Niqmaddu Ring, Shulmanu Collar, Udug Jacket, ...
		{label = "Boss gear", ids = {
			25789, 26185, 26026, 25788, 26083, 26027, 26419, 25787, 26082, 25786, 26187, 22280, 25785, 26186, 22212}},
		-- Regal Cpt. Gloves, Regal Cuffs, Regal Gauntlets, Regal Gloves, ...
		{label = "Ou (Regal) gear", ids = {
			25825, 25827, 25824, 25826, 26342, 26085, 21396, 26038, 26191}},
		-- Adapa Shield, Adad Amulet, Knobkierrie, Nusku Shield, ...
		{label = "Third floor NM gear", ids = {
			26420, 26028, 22281, 26421, 26029, 26084, 22213, 26030, 26188, 26031, 26339}},
		-- Moonbow Steel, Moonbow Cloth, Moonbow Leather, Moonbow Urushi, ...
		{label = "Crafting materials", ids = {
			4077, 4078, 4079, 4080, 4081, 4082, 4074, 4075, 4076}},
	}},
	{name = "Dynamis", groups = {
		-- T. Whiteshell, L. Jadeshell, R. Stripeshell, O. Bronzepiece, ...
		{label = "Currency", ids = {
			1449, 1450, 1451, 1452, 1453, 1454, 1455, 1456, 1457}},
		-- Warrior's Mask, Melee Crown, Cleric's Cap, Sorcerer's Petas., ...
		{label = "Relic armor", ids = {
			15072, 15073, 15074, 15075, 15076, 15077, 15078, 15079, 15080, 15081, 15082, 15083, 15084, 15085, 15086, 15087,
			15088, 15089, 15090, 15091, 15092, 15093, 15094, 15095, 15096, 15097, 15098, 15099, 15100, 15101, 15102, 15103,
			15104, 15105, 15106, 15107, 15108, 15109, 15110, 15111, 15112, 15113, 15114, 15115, 15116, 15117, 15118, 15119,
			15120, 15121, 15122, 15123, 15124, 15125, 15126, 15127, 15128, 15129, 15130, 15131, 15132, 15133, 15134, 15135,
			15136, 15137, 15138, 15139, 15140, 15141, 15142, 15143, 15144, 15145, 15146, 11465, 11292, 15025, 16346, 11382,
			11468, 11295, 15028, 16349, 11385, 11471, 11298, 15031, 16352, 11388, 11478, 11305, 15038, 16360, 11396, 11480,
			11307, 15040, 16362, 11398}},
		-- War. Mask -1, War. Lorica -1, War. Mufflers -1, War. Cuisses -1, ...
		{label = "Relic armor -1", ids = {
			2033, 2034, 2035, 2036, 2037, 2038, 2039, 2040, 2041, 2042, 2043, 2044, 2045, 2046, 2047, 2048,
			2049, 2050, 2051, 2052, 2053, 2054, 2055, 2056, 2057, 2058, 2059, 2060, 2061, 2062, 2063, 2064,
			2065, 2066, 2067, 2068, 2069, 2070, 2071, 2072, 2073, 2074, 2075, 2076, 2077, 2078, 2079, 2080,
			2081, 2082, 2083, 2084, 2085, 2086, 2087, 2088, 2089, 2090, 2091, 2092, 2093, 2094, 2095, 2096,
			2097, 2098, 2099, 2100, 2101, 2102, 2103, 2104, 2105, 2106, 2107, 2662, 2663, 2664, 2665, 2666,
			2667, 2668, 2669, 2670, 2671, 2672, 2673, 2674, 2675, 2676, 2718, 2719, 2720, 2721, 2722, 2723,
			2724, 2725, 2726, 2727}},
		-- Melee Cape, Abyss Cape, Assassin's Cape, Valor Cape, ...
		{label = "Relic capes, belts, stones", ids = {
			15478, 15479, 15480, 15481, 15482, 15484, 15871, 15872, 15873, 15874, 15875, 15876, 15877, 15878, 15879, 16244,
			15920, 16245, 16248, 15925}},
		-- Frgtn. Thought, Forgotten Hope, Forgotten Touch, Frgtn. Journey, ...
		{label = "Forgotten items", ids = {
			3493, 3494, 3495, 3496, 3497}},
		-- Deluder's Fortune, Ornate Goad, Odious Scale, Odious Leather, ...
		{label = "Boss pop items", ids = {
			3362, 3365, 3380, 3381, 3382, 3383, 3384, 3385, 3386, 3387, 3388, 3389, 3390, 3391, 3392, 3393,
			3394, 3395, 3396, 3397, 3398, 3399, 3400, 3401, 3402, 3403, 3404, 3405, 3406, 3407, 3408, 3409,
			3410, 3411, 3412, 3413, 3414, 3415, 3416, 3417, 3418, 3419, 3420, 3421, 3422, 3423, 3424, 3425,
			3426, 3427, 3428, 3429, 3430, 3431, 3432, 3433}},
	}},
	{name = "Dynamis-Divergence", groups = {
		-- Rusted I. Card, Beastmen's Medal, Black. I. Card, Kindred's Medal, ...
		{label = "Cards and medals", ids = {
			9538, 9539, 9540, 9541, 9542, 9543}},
		-- Headshard: WAR, Headshard: MNK, Headshard: WHM, Headshard: BLM, ...
		{label = "Shards and voids", ids = {
			9544, 9545, 9546, 9547, 9548, 9549, 9550, 9551, 9552, 9553, 9554, 9555, 9556, 9557, 9558, 9559,
			9560, 9561, 9562, 9563, 9564, 9565, 9566, 9567, 9568, 9569, 9570, 9571, 9572, 9573, 9574, 9575,
			9576, 9577, 9578, 9579, 9580, 9581, 9582, 9583, 9584, 9585, 9586, 9587, 9588, 9589, 9590, 9591,
			9592, 9593, 9594, 9595, 9596, 9597, 9598, 9599, 9600, 9601, 9602, 9603, 9604, 9605, 9606, 9607,
			9608, 9609, 9610, 9611, 9612, 9613, 9614, 9615, 9616, 9617, 9618, 9619, 9620, 9621, 9622, 9623,
			9624, 9625, 9626, 9627, 9628, 9629, 9630, 9631, 9632, 9633, 9634, 9635, 9636, 9637, 9638, 9639,
			9640, 9641, 9642, 9643, 9644, 9645, 9646, 9647, 9648, 9649, 9650, 9651, 9652, 9653, 9654, 9655,
			9656, 9657, 9658, 9659, 9660, 9661, 9662, 9663, 9664, 9665, 9666, 9667, 9668, 9669, 9670, 9671,
			9672, 9673, 9674, 9675, 9676, 9677, 9678, 9679, 9680, 9681, 9682, 9683, 9684, 9685, 9686, 9687,
			9688, 9689, 9690, 9691, 9692, 9693, 9694, 9695, 9696, 9697, 9698, 9699, 9700, 9701, 9702, 9703,
			9704, 9705, 9706, 9707, 9708, 9709, 9710, 9711, 9712, 9713, 9714, 9715, 9716, 9717, 9718, 9719,
			9720, 9721, 9722, 9723, 9724, 9725, 9726, 9727, 9728, 9729, 9730, 9731, 9732, 9733, 9734, 9735,
			9736, 9737, 9738, 9739, 9740, 9741, 9742, 9743, 9744, 9745, 9746, 9747, 9748, 9749, 9750, 9751,
			9752, 9753, 9754, 9755, 9756, 9757, 9758, 9759, 9760, 9761, 9762, 9763}},
		-- Moldy Bolt, Moldy Weapon, Moldy Dagger, Moldy Sword, ...
		{label = "Moldy weapons and necks", ids = {
			9773, 9830, 9831, 9832, 9833, 9834, 9835, 9836, 9837, 9838, 9839, 9840, 9841, 9843, 9868, 9869,
			9870, 9871, 9872, 9873, 9874}},
		-- Ratnaraj, Relic Adaman
		{label = "Materials", ids = {
			9844, 9845}},
	}},
	{name = "Einherjar", groups = {
		-- P.Abjuration: Hd., P.Abjuration: Bd., P.Abjuration: Hn., P.Abjuration: Lg., ...
		{label = "Einherjar abjurations", ids = {
			2429, 2430, 2431, 2432, 2433, 2434, 2435, 2436, 2437, 2438}},
		-- D.Abjuration: Hd., D.Abjuration: Bd., D.Abjuration: Hn., D.Abjuration: Lg., ...
		{label = "HNM abjurations", ids = {
			1314, 1315, 1316, 1317, 1318, 1319, 1320, 1321, 1322, 1323, 1324, 1325, 1326, 1327, 1328, 1329,
			1330, 1331, 1332, 1333, 1334, 1335, 1336, 1337, 1338, 1339, 1340, 1341, 1342, 1343}},
		-- Hofud, Valkyrie's Fork, Valhalla Helm, Valhalla Brstplate, ...
		{label = "Odin gear", ids = {
			17745, 18121, 16117, 14577, 18916, 19799, 10442, 10280, 10798, 10797, 10839}},
		-- Angelstone, Behemoth Horn, Cerberus Meat, Demon Skull, ...
		{label = "Crate materials", ids = {
			813, 883, 5565, 886, 745, 5564, 686, 685, 746, 2275}},
	}},
	{name = "Escha - Zi'Tah", groups = {
		-- Naga Tekko, Pursuer's Gaiters, Clemency Grip, Eschite Helm
		{label = "T1 Wepwawet", ids = {
			27099, 27461, 21413, 26791}},
		-- Eschite Breast., Naga Hakama, Psycloth Tiara, Seraphic Ampulla
		{label = "T1 Lustful Lydia", ids = {
			26947, 27284, 26796, 22250}},
		-- Eschite Gauntlets, Psycloth Vest, Naga Kyahan, Marked Gorget
		{label = "T1 Aglaophotis", ids = {
			27097, 26952, 27459, 27512}},
		-- Eschite Cuisses, Psycloth Manillas, Mendi. Earring, Rawhide Mask
		{label = "T1 Tangata Manu", ids = {
			27282, 27102, 28474, 26794}},
		-- Overbearing Ring, Psycloth Lappas, Rawhide Vest, Eschite Greaves
		{label = "T1 Vidala", ids = {
			27552, 27287, 26950, 27457}},
		-- Psycloth Boots, Despair Helm, Disperser's Cape, Rawhide Gloves
		{label = "T1 Gestalt", ids = {
			27462, 26792, 27606, 27100}},
		-- Lucidity Sash, Despair Mail, Vanya Hood, Rawhide Trousers
		{label = "T1 Angrboda", ids = {
			28416, 26948, 26797, 27285}},
		-- Vanya Robe, Despair Fin. Gaunt., Rawhide Boots, Willpower Grip
		{label = "T1 Cunnast", ids = {
			26953, 27098, 27460, 21414}},
		-- Pursuer's Beret, Vanya Cuffs, Despair Cuisses, Grenade Core
		{label = "T1 Revetaur", ids = {
			26795, 27103, 27283, 22251}},
		-- Despair Greaves, Subtlety Spec., Pursuer's Doublet, Vanya Slops
		{label = "T1 Ferrodon", ids = {
			27458, 27513, 26951, 27288}},
		-- Pursuer's Cuffs, Naga Somen, Vanya Clogs, Infused Earring
		{label = "T1 Gulltop", ids = {
			27101, 26793, 27463, 28475}},
		-- Resonance Ring, Pursuer's Pants, Naga Samue
		{label = "T1 Vyala", ids = {
			27553, 27286, 26949}},
		-- Nibiru Sainti, Nibiru Bow, Nibiru Sickle, Thauma. Cape
		{label = "T2 Ionos", ids = {
			20524, 21216, 20895, 27607}},
		-- Nibiru Knife, Nibiru Lance, Nibiru Gun, Sinew Belt
		{label = "T2 Sensual Sandy", ids = {
			20600, 20939, 21273, 28417}},
		-- Nibiru Blade, Calamitous Earring, Mijin, Nibiru Shield
		{label = "T2 Nosoi", ids = {
			20710, 28476, 20983, 27642}},
		-- Purity Ring, Nibiru Faussar, Nibiru Harp, Sensui
		{label = "T2 Brittlis", ids = {
			27554, 21699, 21399, 21031}},
		-- Nibiru Tabar, Nibiru Cudgel, Forefathers' Grip
		{label = "T2 Kamohoalii", ids = {
			20801, 21092, 21415}},
		-- Nibiru Chopper, Nibiru Staff, Sapience Orb
		{label = "T2 Umdhlebi", ids = {
			20848, 21156, 22252}},
		-- Penetrating Cape, Sweller's Harness, Router, Shrieker's Cuffs
		{label = "T3 Fleetstalker", ids = {
			27605, 26958, 20847, 27104}},
		-- Inspirited Boots, Doyen Pants, Dampener's Torque, Annealed Lance
		{label = "T3 Shockmaw", ids = {
			27464, 27289, 27511, 20938}},
		-- Onca Suit, Eschan Stone, Skormoth Mask, Chastisers
		{label = "T3 Urmahlullu", ids = {
			26963, 28415, 27783, 20523}},
		-- Hermetic Earring, Annoint. Kalasiris
		{label = "T3 Alpluachra, Bucca, Puca", ids = {
			28477, 26960}},
		-- Falcon Eye, Kubira Meikogai
		{label = "T3 Blazewing", ids = {
			22253, 26959}},
		-- Empath Necklace, Makora Meikogai
		{label = "T3 Pazuzu", ids = {
			27514, 26961}},
		-- Warden's Ring, Enforcer's Harness
		{label = "T3 Wrathare", ids = {
			27555, 26962}},
		-- Wingcutter, Macabre Gaunt., Kunimune, Zoar Subligar, ...
		{label = "Other Zi'Tah NMs", ids = {
			21349, 27993, 21034, 27230, 20806, 27636, 27409, 27560, 26714, 26872, 26942}},
	}},
	{name = "Escha - Ru'Aun", groups = {
		-- Albin Bane, Reti Pendant
		{label = "T1 Bia", ids = {
			21390, 27521}},
		-- Petrov Ring, Diemer Gorget
		{label = "T1 Ruea", ids = {
			10772, 27522}},
		-- Giuoco Grip, Philidor Mantle
		{label = "T1 Ma", ids = {
			21410, 27611}},
		-- Sokolski Mantle, Caro Necklace
		{label = "T1 Khon", ids = {
			27612, 27523}},
		-- Amar Cluster, Evans Earring
		{label = "T1 Met", ids = {
			22262, 27534}},
		-- Grunfeld Rope, Halasz Earring
		{label = "T1 Khun", ids = {
			28408, 27535}},
		-- Porous Rope, Quarrel Mantle
		{label = "T1 Wasserspeier", ids = {
			28409, 27613}},
		-- Fortified Ring, Assuage Earring
		{label = "T1 Emputa", ids = {
			10773, 27536}},
		-- Ishvara Earring, Hydrocera
		{label = "T1 Peirithoos", ids = {
			27537, 22263}},
		-- Balarama Grip, Vertigo Ring
		{label = "T1 Asida", ids = {
			21411, 10774}},
		-- Sulla Belt, Mantoptera Eye
		{label = "T1 Tenodera", ids = {
			28410, 22264}},
		-- Nodens Gorget, Evanescence Ring
		{label = "T1 Sava Savanovic", ids = {
			27524, 26160}},
		-- Nixxer, Aizushintogo, Hammerfists, Instigator
		{label = "T2 Palila", ids = {
			20700, 20979, 20519, 20845}},
		-- Enchufla, Espiritus, Akademos, Rhomphaia
		{label = "T2 Hanbi", ids = {
			20597, 21149, 21150, 20937}},
		-- Iris, Lathi, Emissary, Queller Rod
		{label = "T2 Yilan", ids = {
			20701, 21151, 20702, 21084}},
		-- Compensator, Deathbane, Shijo, Bidenhander
		{label = "T2 Amymone", ids = {
			21482, 20892, 20598, 21698}},
		-- Solstice, Skullrender, Vijaya Bow
		{label = "T2 Naphula", ids = {
			21085, 20797, 21215}},
		-- Kali, Ichigohitofuri, Midnights
		{label = "T2 Kammavaca", ids = {
			20599, 21027, 20520}},
		-- Xucau Mantle, Tutyr Sabots, Uac Jerkin, Kurys Gloves
		{label = "T2 Pakecet", ids = {
			27614, 27490, 25703, 27134}},
		-- Eshus, Obatala Subligar, Shango Robe, Yemaya Belt
		{label = "T2 Duke Vepar", ids = {
			20518, 27319, 25706, 28411}},
		-- Sucellus, Lempo Earring, Abnoba Kaftan, Selvans Subligar
		{label = "T2 Vir'ava", ids = {
			21083, 27538, 25704, 27320}},
		-- Deacon Sword, Elis Tome
		{label = "T3 Ark Angel EV", ids = {
			20704, 22265}},
		-- Deacon Blade, Seki Sh. Pouch
		{label = "T3 Ark Angel GK", ids = {
			21028, 6415}},
		-- Deacon Saber, Kerygma Belt, Lithelimb Cap
		{label = "T3 Ark Angel HM", ids = {
			20703, 26322, 27744}},
		-- Deacon Tabar, Enuma Mantle
		{label = "T3 Ark Angel MR", ids = {
			20798, 27617}},
		-- Deacon Scythe, Rahab Ring, Fravashi Mantle
		{label = "T3 Ark Angel TT", ids = {
			20894, 26162, 28616}},
		-- Jokushunoibuki, Jokushuono, Jokushu Haidate, Jokushu Chain
		{label = "T3 Byakko", ids = {
			22256, 20846, 27318, 27525}},
		-- Genmeinoibuki, Genmei Shield, Genmei Kabuto, Genmei Earring
		{label = "T3 Genbu", ids = {
			22257, 27645, 25629, 27539}},
		-- Kobonoibuki, Koboto, Kobo Kote, Kobo Obi
		{label = "T3 Seiryu", ids = {
			22259, 20699, 27133, 26320}},
		-- Shukuyunoibuki, Shukuyu's Scythe, Shukuyu Sune-Ate, Shukuyu Ring
		{label = "T3 Suzaku", ids = {
			22258, 20893, 27489, 26161}},
		-- Reiki Cloak, Reikiono, Reikikon, Reikiko, ...
		{label = "Kouryu", ids = {
			27615, 20842, 21152, 20690, 26321, 25702}},
		-- Alber Strap, Dacnomania, Habile Mazrak, Molybdosis, ...
		{label = "Warder of Courage", ids = {
			22196, 20887, 20932, 19209, 27545, 25728}},
	}},
	{name = "Reisenjima", groups = {
		-- Channeler's Stone, Merlinic Shalwar, Odyssean Gauntlets
		{label = "T1 Crom Dubh", ids = {
			26326, 25843, 27138}},
		-- Tantalic Cape, Valorous Greaves
		{label = "T1 Golden Kist", ids = {
			26240, 27495}},
		-- Chironic Hat, Valorous Mitts, Begrudging Ring
		{label = "T1 Mauve-wristed Gomberry", ids = {
			25644, 27139, 26172}},
		-- Merlinic Hood, Niobid Strap, Odyssean Greaves
		{label = "T1 Dazzling Dolores", ids = {
			25643, 22197, 27494}},
		-- Clotharius Torque, Herculean Gloves, Valorous Hose
		{label = "T1 Taelmoth the Diremaw", ids = {
			26017, 27140, 25841}},
		-- Asklepian Belt, Odyssean Cuisses, Herculean Boots
		{label = "T1 Belphegor", ids = {
			26327, 25840, 27496}},
		-- Merlinic Dastanas, Scintillating Cape
		{label = "T1 Kabandha", ids = {
			27141, 26241}},
		-- Apate Ring, Herculean Trousers, Merlinic Crackows
		{label = "T1 Selkit", ids = {
			26173, 25842, 27497}},
		-- Chironic Gloves, Thureous Earring, Valorous Mask
		{label = "T1 Sang Buaya", ids = {
			27142, 27546, 25641}},
		-- Chironic Slippers, Deino Collar, Odyssean Helm
		{label = "T1 Sabotender Royal", ids = {
			27498, 26018, 25640}},
		-- Chironic Hose, Expeditious Pinion
		{label = "T1 Zduhac", ids = {
			25844, 22270}},
		-- Potent Grip, Herculean Helm
		{label = "T1 Oryx", ids = {
			22198, 25642}},
		-- Reienkyo, Skinflayer, Digni. Earring
		{label = "T2 Strophadia", ids = {
			21854, 20579, 27547}},
		-- Condemners, Obschine, Persis Ring, Teller
		{label = "T2 Gajasimha", ids = {
			20505, 21804, 26174, 22113}},
		-- Colada, Homeric Gorget, Kanaria
		{label = "T2 Ironside", ids = {
			20677, 26019, 21904}},
		-- Pemphredo Tathlum, Umaru, Zulfiqar
		{label = "T2 Sarsaok", ids = {
			22271, 21021, 21686}},
		-- Digirbalag, Gada, Phalangite Mantle
		{label = "T2 Old Shuck", ids = {
			21746, 21072, 26242}},
		-- Aganoshe, Grioavolr, Sarissapho. Belt
		{label = "T2 Bashmu", ids = {
			21754, 22054, 26328}},
		-- Hetairoi Ring, Merlinic Jubbah, Odyss. Chestplate, Perimede Cape
		{label = "T3 Maju", ids = {
			26175, 25719, 25716, 26243}},
		-- Ainia Collar, Chironic Doublet, Thrace Strap, Valorous Mail
		{label = "T3 Yakshi", ids = {
			26020, 25720, 22199, 25717}},
		-- Agema Cape, Herculean Vest, Luminary Sash
		{label = "T3 Neak", ids = {
			26244, 25718, 26329}},
		-- Composer's Mitts, Composer's Sabots, Misanthropy, Sangoma
		{label = "HELM Teles", ids = {
			27143, 27499, 20889, 20592}},
		-- Arjuna Breeches, Mrigavyadha Gloves, Suwaiyas, Vedic Coat
		{label = "HELM Zerde", ids = {
			25854, 25760, 20506, 25721}},
		-- Shishio, Taka, Izcalli, Ipoca Beret
		{label = "HELM Vinipata", ids = {
			21022, 21905, 21073, 25655}},
		-- Takoba, Oranyan, Nzingha Cuirass, Ahosi Leggings
		{label = "HELM Schah", ids = {
			21687, 22055, 25730, 25920}},
		-- Skaoi Boots, Ynglinga Sallet, Freydis, Steinthor
		{label = "HELM Albumen", ids = {
			25921, 25656, 21747, 22114}},
		-- Firangi, Gozuki Mezuki, Lembing, Navon Crackows
		{label = "HELM Onychophora", ids = {
			20678, 22056, 21855, 25922}},
		-- Hodadenon, Iktomi Dastanas, Wochowsen, Sayadio's Kaftan
		{label = "HELM Erinys", ids = {
			21755, 25761, 22119, 25731}},
	}},
	{name = "Escha extras", groups = {
		-- Eschalixir, Eschalixir +1, Ethereal Incense, Ayapec's Shell, ...
		{label = "Upgrade items and materials", ids = {
			9084, 9085, 9060, 9057, 4060, 3499, 4061}},
		-- Atst. of Might, Atst. of Celerity, Atst. of Glory, Atst. of Right., ...
		{label = "Attestations and pulse cells", ids = {
			1556, 1557, 1558, 1559, 1560, 1561, 1562, 1563, 1564, 1565, 1566, 1567, 1568, 1569, 1570, 1821,
			3840, 3841, 3842, 3843, 3844, 3845, 3846, 3847, 3848, 3849, 3850, 3851, 3852}},
	}},
	{name = "Vagary", groups = {
		-- Codex of Etchings, Etched Memory, Defiant Sweat, Plovid Effluvium, ...
		{label = "Materials", ids = {
			6367, 9009, 9007, 9002, 9003, 9005, 9004, 9064, 9063, 9062, 9061}},
		-- Famine Sash, Feast Hose, Focal Orb, Limbo Trousers, ...
		{label = "Gear", ids = {
			28422, 27223, 21345, 27222, 9006, 20986, 27506, 28323, 20610, 26874, 18826, 27221, 27592, 20715, 27044, 28421,
			20756, 21221, 26721, 27507, 20900, 28483, 20855, 27220, 21161, 27096, 26945, 28479, 28478, 26790, 28418, 20605,
			26944}},
	}},
	{name = "Delve", groups = {
		-- Bokwus Circlet, Bokwus Robe, Bokwus Gloves, Bokwus Slops, ...
		{label = "Delve I armor", ids = {
			27778, 27919, 28059, 28200, 28340, 27777, 27918, 28058, 28199, 28339, 27776, 27917, 28057, 28198, 28338}},
		-- Zoran's Belt, Bladeborn Earring, Lifestorm Earring, Psystorm Earring, ...
		{label = "Delve I weapons and accessories", ids = {
			28463, 28521, 28524, 28525, 21429, 28522, 28403, 28523, 28520, 20549, 20637, 20739, 20778, 20828, 20873, 20918,
			20964, 21005, 21053, 21198, 21199, 21128, 21238, 21288, 28663, 21389, 28643, 21455, 28402, 28642, 28582, 21388,
			21306, 21320, 21336, 17910}},
		-- Oatixur, Izhiikoh, Buramenk'ah, Kerehcatl, ...
		{label = "Delve I boss items", ids = {
			20548, 20636, 20738, 20827, 20963, 21052, 21256, 27775, 28197, 27774, 28337, 27773, 28056, 28401, 28462, 28641,
			28581, 28579, 28580, 21307, 21321, 21337, 3977, 6068, 3978, 3979, 3980, 3981}},
		-- Xaddi Headgear, Xaddi Mail, Xaddi Gauntlets, Xaddi Cuisses, ...
		{label = "Delve II gear", ids = {
			27723, 27869, 28015, 28157, 28294, 27724, 27870, 28016, 28158, 28295, 27725, 27871, 28017, 28159, 28296, 28508,
			21374, 28452, 28507, 28381, 20620, 20906}},
		-- Airlixir, Airlixir +1, Airlixir +2, Celadon Yggzi I, ...
		{label = "Airlixirs and yggzi", ids = {
			3974, 3975, 3976, 6026, 6027, 6028, 6029, 6030, 6031, 6032, 6033, 6034, 6035, 6036, 6037, 6038,
			6039, 6040, 6242, 6243, 6244, 6245, 6246, 6247, 6248, 6249, 6250, 6251, 6252, 6253, 6254, 6255,
			6256}},
	}},
	{name = "Salvage", groups = {
		-- Enyo's Brstplate, Enyo's Gauntlets, Enyo's Cuisses, Enyo's Leggings, ...
		{label = "Ares' (WAR PLD DRK DRG)", ids = {
			14547, 14962, 15626, 15712, 16085, 14548, 14963, 15627, 15713, 16086, 14549, 14964, 15628, 15714, 16087}},
		-- Njord's Jerkin, Njord's Gloves, Njord's Trousers, Njord's Ledelsens, ...
		{label = "Skadi's (THF BST RNG COR)", ids = {
			14551, 14966, 15630, 15716, 16089, 14552, 14967, 15631, 15717, 16090, 14553, 14968, 15632, 15718, 16091}},
		-- Hoshikazu Gi, Hoshikazu Tekko, Hoshikazu Hakama, H.kazu Kyahan, ...
		{label = "Usukane (MNK SAM NIN PUP)", ids = {
			14555, 14970, 15634, 15720, 16093, 14556, 14971, 15635, 15721, 16094, 14557, 14972, 15636, 15722, 16095}},
		-- Anu's Doublet, Anu's Gages, Anu's Brais, Anu's Gaiters, ...
		{label = "Marduk's (WHM BRD SMN)", ids = {
			14559, 14974, 15638, 15724, 16097, 14560, 14975, 15639, 15725, 16098, 14561, 14976, 15640, 15726, 16099}},
		-- Nemain's Robe, Nemain's Cuffs, Nemain's Slops, Nemain's Sabots, ...
		{label = "Morrigan's (BLM RDM BLU)", ids = {
			14563, 14978, 15642, 15728, 16101, 14564, 14979, 15643, 15729, 16102, 14565, 14980, 15644, 15730, 16103}},
		-- Alexandrite
		{label = "Alexandrite", ids = {
			2488}},
	}},
	{name = "Nyzul Isle", groups = {
		-- Askar Zucchetto, Askar Korazin, Askar Manopolas, Askar Dirs, ...
		{label = "Armor", ids = {
			16106, 14568, 14983, 15647, 15733, 16107, 14569, 14984, 15648, 15734, 16108, 14570, 14985, 15649, 15735}},
		-- Sturdy Axe, Burning Fists, Werebuster, Mage's Staff, ...
		{label = "Vigil weapons", ids = {
			18492, 18753, 18851, 18589, 17742, 18003, 17744, 18944, 17956, 18034, 18719, 18443, 18426, 18120, 18590, 17743,
			18720, 18754, 19102, 18592}},
		-- ??? Sword, ??? Dagger, ??? Polearm, ??? Axe, ...
		{label = "??? items (appraise these)", ids = {
			2190, 2191, 2192, 2193, 2194, 2195, 2196, 2276, 2277, 2278, 2279, 2280, 2281, 2282, 2283, 2284,
			2285, 2286}},
	}},
}

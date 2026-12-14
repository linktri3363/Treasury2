--------------------------------------------------------------------------------------------------
-- presets.lua - Instance presets for the window's Groups tab. Generated: every id was checked against
-- Windower's item resources. Every list was checked against bg-wiki (Dec 2026): Omen Rewards, the
-- Dynamis zone pages, Dynamis - Divergence, Escha Rewards, Vagary, Delve I/II Rewards, Einherjar and
-- its wing pages, Salvage Armor, Nyzul Isle Investigation.
-- Each instance is split into bosses or item types; pick one and send it to Lot, Pass or Drop.
-- Nothing is placed on a list automatically.
--------------------------------------------------------------------------------------------------
return {
	{name = "Omen", groups = {
		-- Fu's Scale, Gin's Scale, Kei's Scale, Kin's Scale, ...
		{label = "All scales", ids = {
			9307, 9304, 9305, 9303, 9306}},
		-- Nisroch Jerkin, Niqmaddu Ring, Shulmanu Collar, Fu's Scale, ...
		{label = "Fu", ids = {
			25789, 26185, 26026, 9307, 4081}},
		-- Ashera Harness, Dingir Ring, Yamarang, Gin's Scale, ...
		{label = "Gin", ids = {
			25786, 26187, 22280, 9304, 4079}},
		-- Ammurapi Shield, Shamash Robe, Lugalbanda Earring, Kei's Scale, ...
		{label = "Kei", ids = {
			26419, 25787, 26082, 9305, 4080}},
		-- Dagon Breast., Ilabrat Ring, Utu Grip, Kin's Scale, ...
		{label = "Kin", ids = {
			25785, 26186, 22212, 9303, 4077}},
		-- Udug Jacket, Enmerkar Earring, Iskur Gorget, Kyou's Scale, ...
		{label = "Kyou", ids = {
			25788, 26083, 26027, 9306, 4078}},
		-- Regal Cpt. Gloves, Regal Cuffs, Regal Gauntlets, Regal Gloves, ...
		{label = "Ou", ids = {
			25825, 25827, 25824, 25826, 26342, 26085, 21396, 26038, 26191, 9307, 9304, 9305, 9303, 9306, 4078, 4079,
			4077, 4081, 4080, 4082}},
		-- Adapa Shield, Adad Amulet, Knobkierrie, Thought Crystal
		{label = "Glassy Thinker (floor 3)", ids = {
			26420, 26028, 22281, 4074}},
		-- Nusku Shield, Anu Torque, Sherida Earring, Hope Crystal
		{label = "Glassy Craver (floor 3)", ids = {
			26421, 26029, 26084, 4075}},
		-- Enki Strap, Erra Pendant, Kishar Ring, Fulfillment Crystal
		{label = "Glassy Gorger (floor 3)", ids = {
			22213, 26030, 26188, 4076}},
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
		-- Hydra Salade, Hydra Haubert, Hydra Moufles, Hydra Brayettes, ...
		{label = "Hydra armor (Tavnazia)", ids = {
			15262, 14517, 14926, 15597, 15682, 15261, 14516, 14925, 15596, 15681, 15260, 14515, 14924, 15595, 15680, 15263,
			14518, 14927, 15598, 15683}},
		-- Relic Bhuj, Relic Gun, Relic Lance, Relic Axe, ...
		{label = "Base relic weapons", ids = {
			18290, 18332, 18296, 18284, 18278, 18302, 1466, 18266, 18320, 18272, 18260, 18344, 18338, 15066, 18326, 18308,
			18314}},
		-- Sparkling Stone, Infinity Core, Fresh Orc Liver, Mtl. Beastcoin, ...
		{label = "Misc. items", ids = {
			1470, 1474, 1519, 749, 1516, 748, 1517, 1469, 1521, 1518, 1464, 1520, 1589, 4248, 4249}},
		-- Barbaric Bijou, Fiendish Tome (1), Fiendish Tome (2), Fiendish Tome (3), ...
		{label = "San d'Oria NMs", ids = {
			3353, 3404, 3405, 3406, 3407, 3408, 3380, 3381, 3382, 3383, 11772, 10972, 11773, 10973, 19790, 11774,
			11816}},
		-- Steelwall Bijou, Fiendish Tome (6), Fiendish Tome (7), Fiendish Tome (8), ...
		{label = "Bastok NMs", ids = {
			3354, 3409, 3410, 3411, 3412, 3413, 3384, 3385, 3386, 3387, 11775, 11776, 17358, 19767, 18519, 11670,
			11817}},
		-- Divine Bijou, Fiendish Tome (11), Fiendish Tome (12), Fiendish Tome (13), ...
		{label = "Windurst NMs", ids = {
			3355, 3414, 3415, 3416, 3417, 3418, 3388, 3389, 3390, 3391, 11671, 11030, 11672, 10932, 19295, 10933,
			11818}},
		-- Roving Bijou, Fiendish Tome (16), Fiendish Tome (17), Fiendish Tome (18), ...
		{label = "Jeuno NMs", ids = {
			3356, 3419, 3420, 3421, 3422, 3423, 3392, 3393, 3394, 3395, 10974, 19762, 11031, 11032, 19141, 18811,
			11819}},
		-- Leering Bijou, Fiendish Tome (21), Fiendish Tome (22), Fiendish Tome (23), ...
		{label = "Beaucedine NMs", ids = {
			3357, 3424, 3425, 3426, 3427, 3428, 3396, 3397, 3398, 3399, 3363, 3359, 3361, 3360, 3362, 11456,
			11820, 11918, 11821, 11919, 18623, 19763}},
		-- Atst. of Bravery, Atst. of Fortitude, Atst. of Virtue, Atst. of Force, ...
		{label = "Beaucedine attestations", ids = {
			1560, 1563, 1567, 1561, 1558, 1559, 1821, 1556, 1570, 1564, 1557, 1566, 1569, 1568, 1562, 1565}},
		-- Shrouded Bijou, Fiendish Tome (26), Fiendish Tome (27), Fiendish Tome (28), ...
		{label = "Xarcabard NMs", ids = {
			3358, 3429, 3430, 3431, 3432, 3433, 3400, 3401, 3402, 3403, 14646, 13658, 11777, 19764, 11673, 19765,
			17669, 10975, 11674, 18903}},
		-- Intricate Goad, Intricate Fragment, Ornate Goad, Ornate Fragment, ...
		{label = "Xarcabard goads, fragments", ids = {
			3367, 1574, 3365, 1572, 3369, 1576, 3377, 1585, 3374, 1581, 3378, 1584, 3372, 1579, 3364, 1571,
			3376, 1583, 3366, 1573, 3370, 1577, 3379, 1822, 3371, 1578, 3375, 1582, 3368, 1575, 3373, 1580}},
		-- Odorless Fungus, Absorbent Moss, Redolent Root, Creeper's Juju, ...
		{label = "Valkurm NMs", ids = {
			5895, 5896, 5897, 3456, 3460, 3461, 3462, 3470, 3471, 3472, 3473, 10817, 10943, 17069, 10754, 10755,
			10940}},
		-- Cagebeast Blood, Shadescale Femur, Shadescale Talon, Shadescale Heart, ...
		{label = "Buburimu NMs", ids = {
			5902, 5899, 5900, 5901, 5898, 3457, 3464, 3465, 3466, 3463, 3474, 3475, 3476, 3477, 3478, 10984,
			11923, 18541, 10941, 10818, 10757, 10756}},
		-- Perforated Wing, Sea Monk Venom, Undying Moiety, Undying Juju, ...
		{label = "Qufim NMs", ids = {
			5904, 5903, 5905, 3458, 3468, 3467, 3469, 3479, 3480, 3481, 3482, 10942, 10983, 19738, 10759, 10758,
			11461}},
		-- Herald's Juju, Fnd. Tome II (14), Fnd. Tome II (15), Fnd. Tome II (16), ...
		{label = "Tavnazia NMs", ids = {
			3459, 3483, 3484, 3485, 3486, 10760, 10761, 10944, 11924}},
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
		-- Behemoth Horn, Cerberus Meat, Khimaira Horn, Hydra Meat, ...
		{label = "Chamber boss items", ids = {
			883, 5565, 2371, 5564, 1724, 2336, 2335, 2175}},
		-- Adaman Ingot, Angelstone, Gold Ingot, Im. Wootz Ingot, ...
		{label = "Crate materials", ids = {
			655, 813, 745, 686, 746, 2275, 1133}},
	}},
	{name = "Escha - Zi'Tah", groups = {
		-- Eschite Helm, Naga Tekko, Pursuer's Gaiters, Clemency Grip
		{label = "T1 Wepwawet", ids = {
			26791, 27099, 27461, 21413}},
		-- Eschite Breast., Naga Hakama, Psycloth Tiara, Seraphic Ampulla
		{label = "T1 Lustful Lydia", ids = {
			26947, 27284, 26796, 22250}},
		-- Eschite Gauntlets, Naga Kyahan, Psycloth Vest, Marked Gorget
		{label = "T1 Aglaophotis", ids = {
			27097, 27459, 26952, 27512}},
		-- Eschite Cuisses, Rawhide Mask, Psycloth Manillas, Mendi. Earring
		{label = "T1 Tangata Manu", ids = {
			27282, 26794, 27102, 28474}},
		-- Eschite Greaves, Rawhide Vest, Psycloth Lappas, Overbearing Ring
		{label = "T1 Vidala", ids = {
			27457, 26950, 27287, 27552}},
		-- Despair Helm, Rawhide Gloves, Psycloth Boots, Disperser's Cape
		{label = "T1 Gestalt", ids = {
			26792, 27100, 27462, 27606}},
		-- Despair Mail, Rawhide Trousers, Vanya Hood, Lucidity Sash
		{label = "T1 Angrboda", ids = {
			26948, 27285, 26797, 28416}},
		-- Despair Fin. Gaunt., Rawhide Boots, Vanya Robe, Willpower Grip
		{label = "T1 Cunnast", ids = {
			27098, 27460, 26953, 21414}},
		-- Despair Cuisses, Pursuer's Beret, Vanya Cuffs, Grenade Core
		{label = "T1 Revetaur", ids = {
			27283, 26795, 27103, 22251}},
		-- Despair Greaves, Pursuer's Doublet, Vanya Slops, Subtlety Spec.
		{label = "T1 Ferrodon", ids = {
			27458, 26951, 27288, 27513}},
		-- Naga Somen, Pursuer's Cuffs, Vanya Clogs, Infused Earring
		{label = "T1 Gulltop", ids = {
			26793, 27101, 27463, 28475}},
		-- Naga Samue, Pursuer's Pants, Resonance Ring
		{label = "T1 Vyala", ids = {
			26949, 27286, 27553}},
		-- Mijin, Nibiru Blade, Nibiru Shield, Calamitous Earring
		{label = "T2 Nosoi", ids = {
			20983, 20710, 27642, 28476}},
		-- Nibiru Bow, Nibiru Sainti, Nibiru Sickle, Thauma. Cape
		{label = "T2 Ionos", ids = {
			21216, 20524, 20895, 27607}},
		-- Nibiru Chopper, Nibiru Staff, Sapience Orb
		{label = "T2 Umdhlebi", ids = {
			20848, 21156, 22252}},
		-- Nibiru Cudgel, Nibiru Tabar, Forefathers' Grip
		{label = "T2 Kamohoalii", ids = {
			21092, 20801, 21415}},
		-- Nibiru Faussar, Nibiru Harp, Sensui, Purity Ring
		{label = "T2 Brittlis", ids = {
			21699, 21399, 21031, 27554}},
		-- Nibiru Gun, Nibiru Knife, Nibiru Lance, Sinew Belt
		{label = "T2 Sensual Sandy", ids = {
			21273, 20600, 20939, 28417}},
		-- Annealed Lance, Doyen Pants, Inspirited Boots, Dampener's Torque
		{label = "T3 Shockmaw", ids = {
			20938, 27289, 27464, 27511}},
		-- Chastisers, Onca Suit, Skormoth Mask, Eschan Stone
		{label = "T3 Urmahlullu", ids = {
			20523, 26963, 27783, 28415}},
		-- Router, Shrieker's Cuffs, Sweller's Harness, Penetrating Cape
		{label = "T3 Fleetstalker", ids = {
			20847, 27104, 26958, 27605}},
		-- Annoint. Kalasiris, Hermetic Earring
		{label = "HELM Alpluachra, Bucca, Puca", ids = {
			26960, 28477}},
		-- Kubira Meikogai, Falcon Eye
		{label = "HELM Blazewing", ids = {
			26959, 22253}},
		-- Makora Meikogai, Empath Necklace
		{label = "HELM Pazuzu", ids = {
			26961, 27514}},
		-- Enforcer's Harness, Warden's Ring
		{label = "HELM Wrathare", ids = {
			26962, 27555}},
	}},
	{name = "Escha - Ru'Aun", groups = {
		-- Albin Bane, Reti Pendant, Cr.Abjuration: Hn., Gr.Abjuration: Ft.
		{label = "T1 Bia", ids = {
			21390, 27521, 9107, 8776}},
		-- Amar Cluster, Evans Earring, Va.Abjuration: Ft., Ve.Abjuration: Hn.
		{label = "T1 Met", ids = {
			22262, 27534, 8771, 9122}},
		-- Assuage Earring, Fortified Ring, Cy.Abjuration: Hn.
		{label = "T1 Emputa", ids = {
			27536, 10773, 9127}},
		-- Balarama Grip, Vertigo Ring, Bu.Abjuration: Ft., Gr.Abjuration: Hn.
		{label = "T1 Asida", ids = {
			21411, 10774, 8766, 8774}},
		-- Caro Necklace, Sokolski Mantle, Ab.Abjuration: Hn., Ve.Abjuration: Ft.
		{label = "T1 Khon", ids = {
			27523, 27612, 8789, 9124}},
		-- Diemer Gorget, Petrov Ring, Ab.Abjuration: Ft., Bu.Abjuration: Hn.
		{label = "T1 Ruea", ids = {
			27522, 10772, 8791, 8764}},
		-- Evanescence Ring, Nodens Gorget, Ar.Abjuration: Ft., Jo.Abjuration: Ft.
		{label = "T1 Sava Savanovic", ids = {
			26160, 27524, 9114, 9119}},
		-- Giuoco Grip, Philidor Mantle, Cr.Abjuration: Ft., Tr.Abjuration: Hn.
		{label = "T1 Ma", ids = {
			21410, 27611, 9109, 8779}},
		-- Grunfeld Rope, Halasz Earring, Sh.Abjuration: Ft., Va.Abjuration: Hn.
		{label = "T1 Khun", ids = {
			28408, 27535, 8786, 8769}},
		-- Hydrocera, Ishvara Earring, Cy.Abjuration: Ft., Jo.Abjuration: Hn.
		{label = "T1 Peirithoos", ids = {
			22263, 27537, 9129, 9117}},
		-- Mantoptera Eye, Sulla Belt, Sh.Abjuration: Hn., Tr.Abjuration: Ft.
		{label = "T1 Tenodera", ids = {
			22264, 28410, 8784, 8781}},
		-- Porous Rope, Quarrel Mantle, Ar.Abjuration: Hn.
		{label = "T1 Wasserspeier", ids = {
			28409, 27613, 9112}},
		-- Aizushintogo, Hammerfists, Instigator, Nixxer, ...
		{label = "T2 Palila", ids = {
			20979, 20519, 20845, 20700, 8790, 8762, 9105}},
		-- Akademos, Enchufla, Espiritus, Rhomphaia, ...
		{label = "T2 Hanbi", ids = {
			21150, 20597, 21149, 20937, 9110, 8765, 9108, 8767}},
		-- Bidenhander, Compensator, Deathbane, Shijo, ...
		{label = "T2 Amymone", ids = {
			21698, 21482, 20892, 20598, 8775, 9118, 8777, 9120}},
		-- Emissary, Iris, Lathi, Queller Rod, ...
		{label = "T2 Yilan", ids = {
			20702, 20701, 21151, 21084, 9113, 8772, 9115, 8770}},
		-- Ichigohitofuri, Kali, Midnights, Ab.Abjuration: Hd., ...
		{label = "T2 Kammavaca", ids = {
			21027, 20599, 20520, 8787, 9128, 8785}},
		-- Skullrender, Solstice, Vijaya Bow, Cy.Abjuration: Hd., ...
		{label = "T2 Naphula", ids = {
			20797, 21085, 21215, 9125, 8782, 8780, 9123}},
		-- Eshus, Obatala Subligar, Shango Robe, Yemaya Belt, ...
		{label = "T3 Duke Vepar", ids = {
			20518, 27319, 25706, 28411, 9106, 9126, 8783, 8768}},
		-- Sucellus, Abnoba Kaftan, Selvans Subligar, Lempo Earring, ...
		{label = "T3 Vir'ava", ids = {
			21083, 25704, 27320, 27538, 8788, 9111, 8773}},
		-- Kurys Gloves, Tutyr Sabots, Uac Jerkin, Xucau Mantle, ...
		{label = "T3 Pakecet", ids = {
			27134, 27490, 25703, 27614, 8763, 9116, 8778, 9121}},
		-- Deacon Sword, Elis Tome
		{label = "T3 Ark Angel EV", ids = {
			20704, 22265}},
		-- Deacon Blade, Seki Sh. Pouch
		{label = "T3 Ark Angel GK", ids = {
			21028, 6415}},
		-- Deacon Saber, Kerygma Belt
		{label = "T3 Ark Angel HM", ids = {
			20703, 26322}},
		-- Deacon Tabar, Enuma Mantle
		{label = "T3 Ark Angel MR", ids = {
			20798, 27617}},
		-- Deacon Scythe, Rahab Ring
		{label = "T3 Ark Angel TT", ids = {
			20894, 26162}},
		-- Jokushunoibuki, Jokushuono, Jokushu Haidate, Jokushu Chain
		{label = "T3 Byakko", ids = {
			22256, 20846, 27318, 27525}},
		-- Genmeinoibuki, Genmei Shield, Genmei Kabuto, Genmei Earring
		{label = "T3 Genbu", ids = {
			22257, 27645, 25629, 27539}},
		-- Kobonoibuki, Koboto, Kobo Kote, Kobo Obi
		{label = "T3 Seiryu", ids = {
			22259, 20699, 27133, 26320}},
		-- Shukuyu's Scythe, Shukuyunoibuki, Shukuyu Sune-Ate, Shukuyu Ring
		{label = "T3 Suzaku", ids = {
			20893, 22258, 27489, 26161}},
		-- Reikiko, Reikikon, Reikiono, Reiki Osode, ...
		{label = "T3 Kirin", ids = {
			20690, 21152, 20842, 25702, 27615, 26321}},
		-- Dacnomania, Habile Mazrak, Molybdosis, Zendik Robe, ...
		{label = "Warder of Courage", ids = {
			20887, 20932, 19209, 25728, 22196, 27545}},
		-- Thereoid Greaves, Henic Torque, Impassive Mantle
		{label = "Warder of Dignity", ids = {
			27503, 26013, 27622}},
		-- Maenadic Gambieras, Barathrum, Bilious Torque
		{label = "Warder of Faith", ids = {
			27502, 22269, 26007}},
		-- Bewegt Cuffs, Decimus Torque, Dedition Earring
		{label = "Warder of Fortitude", ids = {
			27146, 26006, 27544}},
		-- Redan Gloves, Refoccilation Stone, Yarak Torque
		{label = "Warder of Hope", ids = {
			27147, 26325, 26009}},
		-- Halitus Helm, Agelast Torque, Flanged Grip
		{label = "Warder of Justice", ids = {
			25653, 26008, 22195}},
		-- Passion Jacket, Baetyl Pendant, Maskirova Torque
		{label = "Warder of Love", ids = {
			25727, 26003, 26011}},
		-- Vatic Byrnie, Deceiver's Torque, Lissome Necklace
		{label = "Warder of Loyalty", ids = {
			25729, 26014, 26004}},
		-- Welkin Crown, Melic Torque, Rufescent Ring
		{label = "Warder of Mercy", ids = {
			25654, 26012, 26171}},
		-- Querkening Brais, Acantha Torque, Relucent Cape
		{label = "Warder of Prudence", ids = {
			25853, 26010, 27621}},
		-- Darraigner's Brais, Carnal Torque, Speaker's Ring
		{label = "Warder of Temperance", ids = {
			25852, 26005, 26170}},
	}},
	{name = "Reisenjima", groups = {
		-- Merlinic Shalwar, Odyssean Gauntlets, Channeler's Stone
		{label = "T1 Crom Dubh", ids = {
			25843, 27138, 26326}},
		-- Valorous Greaves, Tantalic Cape
		{label = "T1 Golden Kist", ids = {
			27495, 26240}},
		-- Chironic Hat, Valorous Mitts, Begrudging Ring
		{label = "T1 Mauve-wristed Gomberry", ids = {
			25644, 27139, 26172}},
		-- Merlinic Hood, Odyssean Greaves, Niobid Strap
		{label = "T1 Dazzling Dolores", ids = {
			25643, 27494, 22197}},
		-- Herculean Gloves, Valorous Hose, Clotharius Torque
		{label = "T1 Taelmoth the Diremaw", ids = {
			27140, 25841, 26017}},
		-- Herculean Boots, Odyssean Cuisses, Asklepian Belt
		{label = "T1 Belphegor", ids = {
			27496, 25840, 26327}},
		-- Merlinic Dastanas, Scintillating Cape
		{label = "T1 Kabandha", ids = {
			27141, 26241}},
		-- Herculean Trousers, Merlinic Crackows, Apate Ring
		{label = "T1 Selkit", ids = {
			25842, 27497, 26173}},
		-- Chironic Gloves, Valorous Mask, Thureous Earring
		{label = "T1 Sang Buaya", ids = {
			27142, 25641, 27546}},
		-- Chironic Slippers, Odyssean Helm, Deino Collar
		{label = "T1 Sabotender Royal", ids = {
			27498, 25640, 26018}},
		-- Chironic Hose, Expeditious Pinion
		{label = "T1 Zduhac", ids = {
			25844, 22270}},
		-- Herculean Helm, Potent Grip
		{label = "T1 Oryx", ids = {
			25642, 22198}},
		-- Holliday, Reienkyo, Skinflayer, Digni. Earring
		{label = "T2 Strophadia", ids = {
			22134, 21854, 20579, 27547}},
		-- Condemners, Obschine, Teller, Persis Ring
		{label = "T2 Gajasimha", ids = {
			20505, 21804, 22113, 26174}},
		-- Colada, Kanaria, Homeric Gorget
		{label = "T2 Ironside", ids = {
			20677, 21904, 26019}},
		-- Umaru, Zulfiqar, Pemphredo Tathlum
		{label = "T2 Sarsaok", ids = {
			21021, 21686, 22271}},
		-- Digirbalag, Gada, Phalangite Mantle
		{label = "T2 Old Shuck", ids = {
			21746, 21072, 26242}},
		-- Aganoshe, Grioavolr, Sarissapho. Belt
		{label = "T2 Bashmu", ids = {
			21754, 22054, 26328}},
		-- Merlinic Jubbah, Odyss. Chestplate, Hetairoi Ring, Perimede Cape
		{label = "T3 Maju", ids = {
			25719, 25716, 26175, 26243}},
		-- Chironic Doublet, Valorous Mail, Ainia Collar, Thrace Strap
		{label = "T3 Yakshi", ids = {
			25720, 25717, 26020, 22199}},
		-- Herculean Vest, Agema Cape, Luminary Sash
		{label = "T3 Neak", ids = {
			25718, 26244, 26329}},
		-- Misanthropy, Sangoma, Composer's Mitts, Composer's Sabots
		{label = "HELM Teles", ids = {
			20889, 20592, 27143, 27499}},
		-- Suwaiyas, Arjuna Breeches, Mrigavyadha Gloves, Vedic Coat
		{label = "HELM Zerde", ids = {
			20506, 25854, 25760, 25721}},
		-- Izcalli, Shishio, Taka, Ipoca Beret
		{label = "HELM Vinipata", ids = {
			21073, 21022, 21905, 25655}},
		-- Oranyan, Takoba, Ahosi Leggings, Nzingha Cuirass
		{label = "HELM Schah", ids = {
			22055, 21687, 25920, 25730}},
		-- Freydis, Steinthor, Skaoi Boots, Ynglinga Sallet
		{label = "HELM Albumen", ids = {
			21747, 22114, 25921, 25656}},
		-- Firangi, Gozuki Mezuki, Lembing, Navon Crackows
		{label = "HELM Onychophora", ids = {
			20678, 22056, 21855, 25922}},
		-- Hodadenon, Wochowsen, Iktomi Dastanas, Sayadio's Kaftan
		{label = "HELM Erinys", ids = {
			21755, 22119, 25761, 25731}},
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
		-- Defiant Sweat, Defiant Scarf, Achiuchikapu, Defiant Collar, ...
		{label = "Palloritus", ids = {
			9007, 9006, 20986, 27506, 28323, 20610}},
		-- Macuil Horn, Macuil Plating, Acclimator, Crusher Gauntlets, ...
		{label = "Putraxia", ids = {
			9005, 9004, 20715, 27044, 28421, 20756}},
		-- Plovid Effluvium, Plovid Flesh, Cryptic Earring, Devivifier, ...
		{label = "Rancibus", ids = {
			9002, 9003, 28483, 20855, 27220, 21161}},
		-- Tartarian Chain, Tartarian Soul, Count's Cuffs, Count's Garb, ...
		{label = "Perfidien", ids = {
			9064, 9063, 27096, 26945, 28479, 28478}},
		-- Dark Matter, Hades' Claw, Befouled Crown, Incarnation Sash, ...
		{label = "Plouton", ids = {
			9062, 9061, 26790, 28418, 20605, 26944}},
		-- Codex of Etchings, Etched Memory, Famine Sash, Feast Hose, ...
		{label = "Gate mobs", ids = {
			6367, 9009, 28422, 27223, 21345, 27222, 26874, 18826, 27221, 27592, 21221, 26721, 27507, 20900}},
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
		-- Artsieq Hat, Artsieq Jubbah, Artsieq Cuffs, Artsieq Hose, ...
		{label = "Delve II armor", ids = {
			27725, 27871, 28017, 28159, 28296, 27724, 27870, 28016, 28158, 28295, 27723, 27869, 28015, 28157, 28294}},
		-- Inlamvuyeso, Zanhi Ring, Samanisi Cape, Kuwunga Earring, ...
		{label = "Delve II weapons, accessories", ids = {
			21376, 28565, 28605, 28508, 21374, 28452, 28566, 28453, 28381, 20536, 20620, 20722, 20763, 20813, 20862, 20906,
			20949, 20995, 21040, 21112, 21177, 21178, 21229, 21276, 28507, 28380, 28604, 21422, 21375, 21377}},
		-- Ukudyoni, Izizoeksi, Qalgwer, Tajabit, ...
		{label = "Delve II boss items", ids = {
			20762, 20812, 20861, 20905, 21111, 21176, 21228, 27721, 28014, 27722, 28156, 27720, 28293, 28603, 21373, 28450,
			28506, 28451, 28564, 4013, 4012, 4014, 4015, 8752, 8753, 8754}},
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

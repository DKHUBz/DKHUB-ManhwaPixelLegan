-- Path : ReplicatedStorage.ManhwaPixel.UD1RiftData
local v1 = {
	["zones"] = {
		"Spore Hollow",
		"Brass Works",
		"Rime Pass",
		"The Crypt",
		"Eclipse Break"
	},
	["boss"] = {
		"Spore Matron",
		"Brass Scorpion",
		"Rime Shogun",
		"Crypt Empress",
		"Veyra"
	},
	["foes"] = {
		{ "Briar Maw", "Bloom Trap", "nature" },
		{ "Thicket Scout", "Piercing Root", "nature" },
		{ "Frost Fox", "Ice Trail", "water" },
		{ "Wick Spirit", "Wandering Flame", "light" },
		{ "Fox Acolyte", "Fan Of Ash", "fire" },
		{ "Rivet Beetle", "Rivet Rush", "fire" },
		{ "Coalsmith", "Anvil Crash", "fire" },
		{ "Coal Newt", "Scorch Bite", "fire" },
		{ "Flint Imp", "Ember Toss", "fire" },
		{ "Cinder Hound", "Rail Charge", "fire" },
		{ "Rime Golem", "Permafrost", "water" },
		{ "Gale Harpy", "Sky Cutter", "light" },
		{ "Reef Crusher", "Tidal Pinch", "water" },
		{ "Ice Bear", "Frost Claw", "water" },
		{ "Drowned Mate", "Anchor Pull", "water" },
		{ "Void Tendril", "Gravity Well", "dark" },
		{ "Glass Gargoyle", "Prism Dive", "dark" },
		{ "Veil Stalker", "Crosscut", "dark" },
		{ "Gate Watcher", "Prism Ray", "dark" },
		{ "Oath Lancer", "Standard Break", "light" }
	},
	["floors"] = {
		[1] = { 21, 2, 3 },
		[2] = { 22, 44, 1 },
		[3] = { 45, 23, 4 },
		[4] = { 24, 5, 2 },
		[6] = { 26, 7, 8 },
		[7] = { 27, 49, 6 },
		[8] = { 50, 28, 9 },
		[9] = { 29, 10, 7 },
		[11] = { 31, 12, 13 },
		[12] = { 32, 54, 11 },
		[13] = { 55, 33, 14 },
		[14] = { 34, 15, 12 },
		[16] = { 36, 17, 18 },
		[17] = { 37, 59, 16 },
		[18] = { 60, 38, 19 },
		[19] = { 39, 20, 17 }
	},
	["seals"] = { "Bastion", "Ember", "Tide" },
	["orders"] = {
		{ 1, 2, 3 },
		{ 2, 1, 3 },
		{ 2, 3, 1 },
		{ 3, 2, 1 },
		{ 1, 3, 2 },
		{ 3, 1, 2 }
	},
	["drops"] = { 6, 9, 12 },
	["boonAttack"] = table.freeze({ 3, 2 }),
	["partyScale"] = {
		{
			["hp"] = 100,
			["atk"] = 100
		},
		{
			["hp"] = 104,
			["atk"] = 101
		},
		{
			["hp"] = 107,
			["atk"] = 102
		},
		{
			["hp"] = 110,
			["atk"] = 103
		}
	},
	["eclipse"] = {
		["hp"] = 5000000,
		["atk"] = 3600
	},
	["scaling"] = {
		{
			{
				1,
				1.15,
				1.1,
				1
			},
			{
				1.05,
				1.4,
				1.3,
				1
			},
			{
				1.1,
				1.68,
				1.43,
				0.99
			},
			{
				1.15,
				1.96,
				1.65,
				1.02
			}
		},
		{
			{
				1.05,
				1.35,
				1.25,
				1
			},
			{
				1.15,
				1.8,
				1.55,
				1
			},
			{
				1.25,
				2.55,
				1.86,
				1.01
			},
			{
				1.35,
				3.15,
				2.25,
				1.05
			}
		},
		{
			{
				1.05,
				1.25,
				1.3,
				1.05
			},
			{
				1.15,
				1.75,
				1.75,
				1.25
			},
			{
				1.35,
				3.15,
				2.45,
				2.1
			},
			{
				1.5,
				4.5,
				3.28,
				2.82
			}
		},
		{
			{
				1.1,
				1.55,
				1.55,
				1.1
			},
			{
				1.35,
				2.25,
				2,
				1.45
			},
			{
				1.55,
				3.05,
				3,
				2.1
			},
			{
				1.75,
				3.8,
				3.88,
				2.56
			}
		}
	}
}
return v1
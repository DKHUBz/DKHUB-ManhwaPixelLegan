-- Path : ReplicatedStorage.ManhwaPixel.UD1Roster
local v_u_1 = {}
local function v18(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) -- name: define
	-- upvalues: (copy) v_u_1
	local v17 = {
		["key"] = nil,
		["name"] = nil,
		["shortName"] = nil,
		["series"] = nil,
		["r"] = nil,
		["role"] = nil,
		["element"] = nil,
		["element2"] = nil,
		["interval"] = nil,
		["hits"] = nil,
		["passive"] = nil,
		["ud1Passive"] = nil,
		["ud1Scale"] = nil,
		["ud1Kit"] = nil,
		["art"] = nil,
		["row"] = 0,
		["awakeArt"] = nil,
		["awakeRow"] = 1,
		["awakenName"] = nil,
		["color"] = nil,
		["normalKind"] = nil,
		["duration"] = 0.72,
		["special"] = nil,
		["specialKind"] = "ud1",
		["specialDuration"] = nil,
		["attackName"] = nil,
		["specialText"] = nil,
		["attackText"] = nil,
		["passiveText"] = nil,
		["key"] = p3,
		["name"] = p4,
		["shortName"] = p4,
		["series"] = p5,
		["r"] = p6,
		["role"] = p7,
		["element"] = p8,
		["element2"] = p9,
		["interval"] = p10,
		["hits"] = p11,
		["passive"] = p12,
		["ud1Passive"] = p2,
		["ud1Scale"] = p16,
		["ud1Kit"] = p14,
		["art"] = "UD1_" .. p2,
		["awakeArt"] = "UD1_" .. p2
	}
	if p15 then
		p4 = p4 .. " (AWK)" or p4
	end
	v17.awakenName = p4
	v17.color = p13
	v17.normalKind = (p7 == "tank" or p7 == "fighter") and "melee" or "ranged"
	v17.special = p14.ult
	v17.specialDuration = p14.duration
	v17.attackName = p14.skill
	v17.specialText = p14.ult
	v17.attackText = p14.skill
	v17.passiveText = p12
	v_u_1[p2] = {
		["base"] = v17,
		["awake"] = p15 and {
			["ud1Kit"] = p15,
			["special"] = p15.ult,
			["specialDuration"] = p15.duration,
			["attackName"] = p15.skill,
			["attackText"] = p15.skill,
			["specialText"] = p15.ult
		} or nil
	}
end
v18(1, "ud1_anima", "LO PO BIA TRAUMEREI", "Tower of God", 6, "ranged", "nature", nil, 1.36, {
	{ 0.4, 1.24 }
}, "ANIMA\'S CHOICE", "#68efb6", {
	["skill"] = "COBALT \226\128\162 TRANSFER",
	["ult"] = "ENRAGED RAPID \226\128\162 SHINSU",
	["wind"] = 0.9,
	["duration"] = 1.8,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = nil,
	["actions"] = {
		{
			0.55,
			"rear",
			0,
			"relocate",
			0.7
		}
	},
	["ultimate"] = {
		{ 0.95, "all", 2.85 },
		{ 1.2, "front", 3.65 }
	}
}, nil, {
	["hp"] = 2.62,
	["atk"] = 2.49,
	["spd"] = 0.19,
	["sp"] = 0.3
})
v18(2, "ud1_tide", "TANG SAN", "Soul Land", 5, "tank", "water", "fire", 1.41, {
	{ 0.4, 1.27 }
}, "TWIN DIVINITY", "#69ccff", {
	["skill"] = "BLUE SILVER PRISON",
	["ult"] = "GREAT SUMERU HAMMER",
	["wind"] = 0.9,
	["duration"] = 1.62,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{
			0.45,
			"party",
			0,
			"guard",
			1.1,
			0.135
		}
	},
	["ultimate"] = {
		{ 0.9, "front", 4.5 }
	}
}, {
	["skill"] = "UNFIXED STORM",
	["ult"] = "ASURA BLOOD SWORD",
	["wind"] = 1.05,
	["duration"] = 1.8,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{
			0.4,
			"party",
			0,
			"guard",
			1.4,
			0.17
		},
		{
			0.75,
			"front",
			0,
			"stun",
			0.45
		}
	},
	["ultimate"] = {
		{ 1.05, "front", 6.35 }
	}
}, {
	["hp"] = 1.12,
	["atk"] = 1.9,
	["spd"] = 0.14,
	["sp"] = 0.13,
	["normal"] = 0.75
})
v18(3, "ud1_greed", "JEGAL TAEK", "The God of High School", 5, "ranged", "dark", nil, 1.46, {
	{ 0.4, 1.05 }
}, "GREED", "#5adadd", {
	["skill"] = "MEGALODON",
	["ult"] = "GREED",
	["wind"] = 0.95,
	["duration"] = 1.65,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = nil,
	["actions"] = {
		{ 0.55, "front", 0.86 }
	},
	["ultimate"] = {
		{ 0.75, "all", 1.06 },
		{ 1.05, "front", 2.12 }
	}
}, {
	["skill"] = "MEGALODON",
	["ult"] = "GREED",
	["wind"] = 1.05,
	["duration"] = 1.85,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = nil,
	["actions"] = {
		{ 0.5, "front", 1.42 }
	},
	["ultimate"] = {
		{ 0.75, "all", 1.55 },
		{ 0.95, "front", 1.82 },
		{ 1.2, "front", 2.12 }
	}
}, {
	["hp"] = 1.2,
	["atk"] = 1.236,
	["spd"] = 0.1,
	["sp"] = 0.12
})
v18(4, "ud1_solar", "QIAN RENXUE", "Soul Land", 4, "ranged", "light", nil, 1.45, {
	{ 0.4, 1.02 }
}, "SOLAR VERDICT", "#ffcf55", {
	["skill"] = "LIGHT SHIELD",
	["ult"] = "SACRED SWORD",
	["wind"] = 3.35,
	["duration"] = 4.15,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{ 1.55, "front", 1.1 }
	},
	["ultimate"] = {
		{ 2.2, "front", 4.1 }
	}
}, {
	["skill"] = "SOLAR SWORD",
	["ult"] = "ANGELIC JUDGMENT",
	["wind"] = 3.85,
	["duration"] = 5.15,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = nil,
	["actions"] = {
		{ 2.05, "front", 1.46 }
	},
	["ultimate"] = {
		{ 2.9, "all", 2.65 }
	}
}, {
	["hp"] = 1.12,
	["atk"] = 0.86,
	["spd"] = 0.08,
	["sp"] = 0.11
})
v18(5, "ud1_jade", "NING RONGRONG", "Soul Land", 4, "support", "water", nil, 1.48, {
	{ 0.4, 0.92 }
}, "NINE-COLOR RELAY", "#64ffe0", {
	["skill"] = "STRENGTH",
	["ult"] = "SPEED",
	["wind"] = 3.85,
	["duration"] = 3.65,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{
			2.55,
			"friends",
			0,
			"might",
			5,
			0.16
		}
	},
	["ultimate"] = {
		{
			1.7,
			"friends",
			0,
			"haste",
			5,
			0.23
		}
	}
}, {
	["skill"] = "SIXFOLD AMPLIFICATION",
	["ult"] = "NINE TREASURE INVINCIBLE LIGHT",
	["wind"] = 5.25,
	["duration"] = 6.05,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{
			3.05,
			"friend",
			0,
			"six",
			5,
			0.14
		}
	},
	["ultimate"] = {
		{
			2.7,
			"pair",
			0,
			"ward",
			1
		},
		{
			3.95,
			"pair",
			0,
			"six",
			5,
			0.14
		}
	}
}, {
	["hp"] = 1.16,
	["atk"] = 0.88,
	["spd"] = 0.1,
	["sp"] = 0.1
})
v18(6, "ud1_oscar", "OSCAR", "Soul Land", 4, "healer", "nature", nil, 1.48, {
	{ 0.4, 0.94 }
}, "POCKET RATIONS", "#ffbf45", {
	["skill"] = "RECOVERY SAUSAGE",
	["ult"] = "CRYSTAL CATERPILLAR SAUSAGE",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 2.25, "friend", 1.35 }
	},
	["ultimate"] = {
		{
			2.65,
			"friend",
			0,
			"focus",
			0,
			32
		}
	}
}, {
	["skill"] = "RECOVERY SAUSAGE",
	["ult"] = "CRYSTAL CATERPILLAR SAUSAGE",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 2.35, "friend", 1.7 }
	},
	["ultimate"] = {
		{
			2.75,
			"friend",
			0,
			"focus",
			0,
			42
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.9,
	["spd"] = 0.1,
	["sp"] = 0.1
})
v18(7, "ud1_zhuo", "ZHUO FAN", "Magic Emperor", 4, "support", "fire", nil, 1.46, {
	{ 0.4, 1 }
}, "DEMONIC REFINEMENT", "#c678ff", {
	["skill"] = "DIVINE EYE I / SHIFT",
	["ult"] = "DIVINE EYE II / VOID BREAK",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{
			1.25,
			"self",
			0,
			"evade",
			0.3
		},
		{
			2.25,
			"self",
			0,
			"evade",
			0.3
		}
	},
	["ultimate"] = {
		{
			2.1,
			"front",
			3.2,
			"crack",
			3,
			0.13
		}
	}
}, {
	["skill"] = "DIVINE EYE I / SHIFT",
	["ult"] = "DIVINE EYE II / VOID BREAK",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{
			1.15,
			"self",
			0,
			"evade",
			0.25
		},
		{
			1.65,
			"self",
			0,
			"evade",
			0.25
		},
		{
			2.1,
			"self",
			0,
			"evade",
			0.25
		},
		{
			2.65,
			"self",
			0,
			"evade",
			0.25
		}
	},
	["ultimate"] = {
		{
			2.35,
			"front",
			3.85,
			"crack",
			3,
			0.17
		}
	}
}, {
	["hp"] = 1.16,
	["atk"] = 0.87,
	["spd"] = 0.1,
	["sp"] = 0.11
})
v18(8, "ud1_frost", "FROST QUEEN", "Return of the Frozen Player", 4, "ranged", "water", nil, 1.46, {
	{ 0.4, 1.02 }
}, "DEEP FREEZE", "#72dcff", {
	["skill"] = "RISING ICE SPEARS",
	["ult"] = "ICE ARROWS / SHIELD AND WALLS",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = nil,
	["actions"] = {
		{ 1.2, "front", 0.39 },
		{ 1.45, "front", 0.39 },
		{
			1.7,
			"front",
			0.39,
			"slow",
			2,
			0.12
		}
	},
	["ultimate"] = {
		{
			2.3,
			"all",
			1.88,
			"slow",
			2,
			0.14
		}
	}
}, {
	["skill"] = "RISING ICE SPEARS",
	["ult"] = "ICE ARROWS / SHIELD AND WALLS",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = nil,
	["actions"] = {
		{ 1.2, "front", 0.29 },
		{ 1.35, "front", 0.29 },
		{ 1.5, "front", 0.29 },
		{ 1.65, "front", 0.29 },
		{
			1.8,
			"front",
			0.29,
			"slow",
			2,
			0.15
		}
	},
	["ultimate"] = {
		{
			2.3,
			"all",
			2.36,
			"slow",
			2,
			0.17
		}
	}
}, {
	["hp"] = 1.12,
	["atk"] = 0.86,
	["spd"] = 0.08,
	["sp"] = 0.11
})
v18(9, "ud1_kartein", "KARTEIN", "Eleceed", 4, "healer", "dark", nil, 1.5, {
	{ 0.4, 0.95 }
}, "CRITICAL CARE", "#ffe786", {
	["skill"] = "SHATTERED CORE / REPAIR",
	["ult"] = "TEMPORARY RESTORATION",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 2.15, "friend", 1.55 }
	},
	["ultimate"] = {
		{
			2.55,
			"friend",
			0,
			"restore",
			1.4,
			0.2
		}
	}
}, {
	["skill"] = "SHATTERED CORE / REPAIR",
	["ult"] = "TEMPORARY RESTORATION",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 2.15, "friend", 1.95 }
	},
	["ultimate"] = {
		{
			2.55,
			"friend",
			0,
			"restore",
			1.4,
			0.26
		}
	}
}, {
	["hp"] = 1.06,
	["atk"] = 0.89,
	["spd"] = 0.1,
	["sp"] = 0.1
})
v18(10, "ud1_roxana", "ROXANA AGRICHE", "Roxana", 4, "ranged", "nature", nil, 1.45, {
	{ 0.4, 1.03 }
}, "POISON BROOD", "#ff3860", {
	["skill"] = "HALLUCINATORY BUTTERFLIES",
	["ult"] = "KILLER BUTTERFLIES",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{
			1.75,
			"front",
			0,
			"slow",
			0.95,
			0.24
		}
	},
	["ultimate"] = {
		{ 2.15, "front", 2.02 },
		{ 2.35, "front", 2.02 }
	}
}, {
	["skill"] = "HALLUCINATORY BUTTERFLIES",
	["ult"] = "KILLER BUTTERFLIES",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = nil,
	["utility"] = nil,
	["actions"] = {
		{
			1.75,
			"front",
			0,
			"slow",
			0.95,
			0.32
		}
	},
	["ultimate"] = {
		{ 2.15, "front", 1.67 },
		{ 2.35, "front", 1.67 },
		{ 2.6, "front", 1.67 }
	}
}, {
	["hp"] = 1.1,
	["atk"] = 0.86,
	["spd"] = 0.1,
	["sp"] = 0.11
})
v18(11, "ud1_miria", "MIRIA", "On the Way to Meet Mom", 4, "healer", "light", nil, 1.48, {
	{ 0.4, 0.93 }
}, "WELCOME HOME", "#d1a7ff", {
	["skill"] = "A GIFT OF FRUIT",
	["ult"] = "A QUIET EMBRACE",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{
			2.1,
			"friend",
			0.65,
			"focus",
			0,
			10
		}
	},
	["ultimate"] = {
		{
			2.5,
			"friend",
			1.45,
			"guard",
			4,
			0.2
		}
	}
}, {
	["skill"] = "A GIFT OF FRUIT",
	["ult"] = "A QUIET EMBRACE",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{
			2.15,
			"friend",
			0.85,
			"focus",
			0,
			13
		}
	},
	["ultimate"] = {
		{
			2.6,
			"friend",
			1.85,
			"guard",
			4,
			0.25
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(12, "ud1_ryder", "RYDER", "On the Way to Meet Mom", 3, "tank", "water", nil, 1.41, {
	{ 0.4, 1.12 }
}, "STAY CLOSE", "#ff6372", {
	["skill"] = "BREAKAWAY RIDE",
	["ult"] = "AIYA / LIMITER OFF",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{
			1.85,
			"friend",
			0,
			"guard",
			3,
			0.15
		}
	},
	["ultimate"] = {
		{
			2.35,
			"front",
			2.93,
			"crack",
			2,
			0.1
		}
	}
}, {
	["skill"] = "BREAKAWAY RIDE",
	["ult"] = "AIYA / LIMITER OFF",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{
			1.95,
			"friend",
			0,
			"guard",
			3,
			0.19
		}
	},
	["ultimate"] = {
		{
			2.5,
			"front",
			3.58,
			"crack",
			2,
			0.1
		}
	}
}, {
	["hp"] = 1.17,
	["atk"] = 0.84,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(13, "ud1_junho", "SEO JUNHO", "The Frozen Player Returns", 3, "ranged", "dark", nil, 1.42, {
	{ 0.4, 1.03 }
}, "BLIND SPOT", "#a797ff", {
	["skill"] = "MOVING TARGET",
	["ult"] = "SHADOW STEP / BLACK DRAGON FANG",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{ 1.75, "front", 1.2 }
	},
	["ultimate"] = {
		{
			2.3,
			"front",
			3.45,
			"crack",
			2,
			0.12
		}
	}
}, {
	["skill"] = "MOVING TARGET",
	["ult"] = "SHADOW STEP / BLACK DRAGON FANG",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{ 1.9, "front", 1.49 }
	},
	["ultimate"] = {
		{
			2.45,
			"front",
			4.2,
			"crack",
			2,
			0.15
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.9,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(14, "ud1_kai", "KAI", "The Healing Solaris Cleric", 3, "healer", "fire", nil, 1.5, {
	{ 0.4, 0.92 }
}, "AFTERGLOW", "#ffb643", {
	["skill"] = "SUNLIGHT - WARMTH",
	["ult"] = "SPRING OF RESTORATION",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 1.85, "friend", 1.46 }
	},
	["ultimate"] = {
		{
			2.35,
			"party",
			1.22,
			"focus",
			0,
			6
		}
	}
}, {
	["skill"] = "SUNLIGHT - WARMTH",
	["ult"] = "SPRING OF RESTORATION",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 2, "friend", 1.84 }
	},
	["ultimate"] = {
		{
			2.55,
			"party",
			1.52,
			"focus",
			0,
			9
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(15, "ud1_jiyoung", "JIYOUNG YOO", "Eleceed", 3, "ranged", "nature", nil, 1.44, {
	{ 0.4, 1.04 }
}, "CROSSWIND", "#72bdff", {
	["skill"] = "WIND PRESSURE",
	["ult"] = "PINPOINT COMPRESSION",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{
			1.7,
			"front",
			1.18,
			"slow",
			1.2,
			0.12
		}
	},
	["ultimate"] = {
		{
			2.25,
			"front",
			3.35,
			"slow",
			2,
			0.17
		}
	}
}, {
	["skill"] = "WIND PRESSURE",
	["ult"] = "PINPOINT COMPRESSION",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{
			1.9,
			"front",
			1.46,
			"slow",
			1.2,
			0.12
		}
	},
	["ultimate"] = {
		{
			2.4,
			"front",
			4.05,
			"slow",
			2,
			0.17
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(16, "ud1_ilpyo", "PARK ILPYO", "The God of High School", 3, "fighter", "fire", nil, 1.34, {
	{ 0.4, 1.07 }
}, "NINE BEATS", "#ff8037", {
	["skill"] = "BLAZING CYCLONE BLADE",
	["ult"] = "NINE-TAILS / RELEASE",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 1.55, "front", 1.25 }
	},
	["ultimate"] = {
		{
			2.3,
			"self",
			0,
			"might",
			6,
			0.31
		}
	}
}, {
	["skill"] = "BLAZING CYCLONE BLADE",
	["ult"] = "NINE-TAILS / RELEASE",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{ 1.8, "front", 1.54 }
	},
	["ultimate"] = {
		{
			2.5,
			"self",
			0,
			"might",
			6,
			0.38
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(17, "ud1_gina", "GINA", "Solo Leveling", 3, "support", "fire", nil, 1.47, {
	{ 0.4, 0.98 }
}, "GRAVITY WELL", "#ff5b87", {
	["skill"] = "TELEKINESIS / THROW",
	["ult"] = "TELEKINETIC PUSH",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{ 1.8, "front", 1.1 }
	},
	["ultimate"] = {
		{
			2.25,
			"front",
			2.8,
			"slow",
			2,
			0.18
		}
	}
}, {
	["skill"] = "TELEKINESIS / THROW",
	["ult"] = "TELEKINETIC PUSH",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{ 1.95, "front", 0.46 },
		{ 2.05, "front", 0.46 },
		{ 2.15, "front", 0.46 }
	},
	["ultimate"] = {
		{
			2.45,
			"front",
			3.38,
			"slow",
			2,
			0.22
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(18, "ud1_yerim", "JUNG YERIM", "Solo Leveling", 2, "healer", "fire", nil, 1.48, {
	{ 0.4, 0.9 }
}, "FIRST AID", "#ffafa6", {
	["skill"] = "HOLY WALL / CAST",
	["ult"] = "HOLY WALL / HOLD",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{
			1.65,
			"friend",
			0,
			"guard",
			2.5,
			0.14
		}
	},
	["ultimate"] = {
		{
			2.05,
			"party",
			0,
			"guard",
			4,
			0.19
		}
	}
}, {
	["skill"] = "HOLY WALL / CAST",
	["ult"] = "HOLY WALL / HOLD",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = true,
	["actions"] = {
		{
			1.8,
			"friend",
			0,
			"guard",
			2.5,
			0.17
		}
	},
	["ultimate"] = {
		{
			2.2,
			"party",
			0,
			"guard",
			4,
			0.23
		}
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(19, "ud1_jihye", "LEE JIHYE", "Omniscient Reader\'s Viewpoint", 2, "ranged", "water", nil, 1.44, {
	{ 0.4, 1.01 }
}, "OPENING SALVO", "#44e2eb", {
	["skill"] = "DEMON SLAYING / CUT",
	["ult"] = "GHOST FLEET",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = false,
	["actions"] = {
		{ 1.7, "front", 1.12 }
	},
	["ultimate"] = {
		{ 2.6, "all", 1.61 }
	}
}, {
	["skill"] = "DEMON SLAYING / CUT",
	["ult"] = "GHOST FLEET",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = true,
	["utility"] = false,
	["actions"] = {
		{ 1.85, "front", 1.38 }
	},
	["ultimate"] = {
		{ 2.75, "all", 1.95 }
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(20, "ud1_gilyoung", "LEE GILYOUNG", "Omniscient Reader\'s Viewpoint", 2, "support", "nature", nil, 1.49, {
	{ 0.4, 0.94 }
}, "INSECT SCOUT", "#a2fa6e", {
	["skill"] = "DIVERSE COMMUNICATION",
	["ult"] = "SWARM / ENGINE BREACH",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{
			2.05,
			"front",
			0,
			"crack",
			3,
			0.12
		}
	},
	["ultimate"] = {
		{ 2.4, "front", 0.89 },
		{ 2.61, "front", 0.89 },
		{ 2.82, "front", 0.89 }
	}
}, {
	["skill"] = "DIVERSE COMMUNICATION",
	["ult"] = "SWARM / ENGINE BREACH",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{
			2.2,
			"front",
			0,
			"crack",
			3,
			0.15
		}
	},
	["ultimate"] = {
		{ 2.55, "front", 1.08 },
		{ 2.76, "front", 1.08 },
		{ 2.97, "front", 1.08 }
	}
}, {
	["hp"] = 1.08,
	["atk"] = 0.87,
	["spd"] = 0.08,
	["sp"] = 0.1
})
v18(21, "ud1_jinchul", "WOO JINCHUL", "Solo Leveling", 2, "tank", "nature", nil, 1.38, {
	{ 0.4, 1.08 }
}, "INTERVENTION", "#d8e6ff", {
	["skill"] = "GAUNTLET STRIKE",
	["ult"] = "STATUE INTERCEPT",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{ 1.55, "front", 1.07 }
	},
	["ultimate"] = {
		{
			2.15,
			"front",
			2.6,
			"slow",
			2,
			0.15
		}
	}
}, {
	["skill"] = "GAUNTLET STRIKE",
	["ult"] = "STATUE INTERCEPT",
	["wind"] = 4,
	["duration"] = 5,
	["actions"] = nil,
	["ultimate"] = nil,
	["group"] = false,
	["utility"] = false,
	["actions"] = {
		{ 1.75, "front", 1.32 }
	},
	["ultimate"] = {
		{
			2.3,
			"front",
			3.19,
			"slow",
			2,
			0.2
		}
	}
}, {
	["hp"] = 1.17,
	["atk"] = 0.84,
	["spd"] = 0.08,
	["sp"] = 0.1
})
return table.freeze(v_u_1)
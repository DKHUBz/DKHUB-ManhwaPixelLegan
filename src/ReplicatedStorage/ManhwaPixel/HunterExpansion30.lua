-- Path : ReplicatedStorage.ManhwaPixel.HunterExpansion30
local v_u_1 = {
	["Order"] = {
		"thomas",
		"gunhee",
		"jongin",
		"dongsoo",
		"yuri",
		"urek",
		"white",
		"karaka"
	}
}
local function v11(p2, p3, p4, p5, p6, p7) -- name: technique
	local v8 = {}
	for _, v9 in ipairs(p7) do
		if v9.at == v8[#v8] then
			continue
		end
		local v10 = v9.at
		table.insert(v8, v10)
	end
	return {
		["special"] = p2,
		["specialTarget"] = p3,
		["specialText"] = p4,
		["specialDuration"] = p5,
		["lungeSpecial"] = p6,
		["specialContacts"] = v8,
		["specialPlan"] = p7
	}
end
local v_u_12 = {
	["thomas"] = {
		["name"] = "THOMAS ANDRE",
		["r"] = 4,
		["role"] = "tank",
		["element"] = "light",
		["art"] = "HunterThomas",
		["color"] = "#ffbb43",
		["interval"] = 1.85,
		["normalKind"] = "melee",
		["attackName"] = "HEAVY HOOK",
		["hits"] = nil,
		["duration"] = 0.84,
		["passive"] = "GOLIATH",
		["passiveText"] = "Takes 10% less damage.",
		["passiveStats"] = nil,
		["awakenName"] = "THOMAS ANDRE / REINFORCEMENT",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.44, 1 }
		},
		["passiveStats"] = {
			["dr"] = 0.1
		},
		["base"] = v11("CAPTURE", "FRONT / SLOW", "Hit the front enemy twice. The first hit slows for 2s. The heavy punch applies Armor Break for 3s.", 1.48, true, {
			{
				["at"] = 0.44,
				["target"] = "front",
				["mult"] = 0.72,
				["status"] = "slow",
				["duration"] = 2,
				["value"] = 0.23
			},
			{
				["at"] = 0.94,
				["target"] = "front",
				["mult"] = 2.35,
				["status"] = "armorbreak",
				["duration"] = 3,
				["value"] = 0.18
			}
		}),
		["awake"] = v11("REINFORCEMENT / COLLAPSE", "SELF GUARD / ALL ENEMIES", "Gain Guard and slow the front enemy. Slam the ground to hit all enemies and stun them for 0.65s.", 1.65, true, {
			{
				["at"] = 0.3,
				["target"] = "self",
				["status"] = "guard",
				["duration"] = 4,
				["value"] = 0.22
			},
			{
				["at"] = 0.53,
				["target"] = "front",
				["mult"] = 0.82,
				["status"] = "slow",
				["duration"] = 2,
				["value"] = 0.28
			},
			{
				["at"] = 1.08,
				["target"] = "enemies",
				["mult"] = 2.08,
				["status"] = "stun",
				["duration"] = 0.65,
				["value"] = nil
			}
		})
	},
	["gunhee"] = {
		["name"] = "GO GUNHEE",
		["r"] = 3,
		["role"] = "support",
		["element"] = "light",
		["art"] = "HunterGunhee",
		["color"] = "#ffe9a9",
		["interval"] = 1.65,
		["normalKind"] = "melee",
		["attackName"] = "BRILLIANT FIST",
		["hits"] = nil,
		["duration"] = 0.72,
		["passive"] = "CHAIRMAN\'S RESOLVE",
		["passiveText"] = "Gains 12% more energy from normal attacks.",
		["passiveStats"] = nil,
		["awakenName"] = "GO GUNHEE / BRILLIANT LIGHT",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.36, 1 }
		},
		["passiveStats"] = {
			["en"] = 0.12
		},
		["base"] = v11("CHAIRMAN\'S FIST", "FRONT / TEAM GUARD", "Strike the front enemy with a radiant fist, then place Guard on all living allies.", 1.4, true, {
			{
				["at"] = 0.58,
				["target"] = "front",
				["mult"] = 2.15,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.82,
				["target"] = "allies",
				["status"] = "guard",
				["duration"] = 3,
				["value"] = 0.14
			}
		}),
		["awake"] = v11("FRAGMENT OF BRILLIANT LIGHT", "TEAM SHIELD / AREA STRIKE", "Shield all allies. A punch applies Armor Break to the front enemy, then a radiating blow hits all enemies.", 1.58, true, {
			{
				["at"] = 0.38,
				["target"] = "allies",
				["status"] = "shield",
				["duration"] = 4,
				["value"] = 0.13
			},
			{
				["at"] = 0.72,
				["target"] = "front",
				["mult"] = 1.32,
				["status"] = "armorbreak",
				["duration"] = 3,
				["value"] = 0.15
			},
			{
				["at"] = 1.04,
				["target"] = "enemies",
				["mult"] = 1.2,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			}
		})
	},
	["jongin"] = {
		["name"] = "CHOI JONG-IN",
		["r"] = 2,
		["role"] = "ranged",
		["element"] = "fire",
		["art"] = "HunterJongin",
		["color"] = "#ff7748",
		["interval"] = 1.54,
		["normalKind"] = "projectile",
		["attackName"] = "FIREBOLT",
		["hits"] = nil,
		["duration"] = 0.77,
		["passive"] = "ULTIMATE SOLDIER",
		["passiveText"] = "Deals 12% more special damage.",
		["passiveStats"] = nil,
		["awakenName"] = "CHOI JONG-IN / FLAME PRISON",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.41, 1 }
		},
		["passiveStats"] = {
			["sp"] = 0.12
		},
		["base"] = v11("FLAME SPEAR", "FRONT / BURN", "Send a single spear of fire through the front target, leaving it burning.", 1.32, false, {
			{
				["at"] = 0.61,
				["target"] = "front",
				["mult"] = 2.55,
				["status"] = "burn",
				["duration"] = 4,
				["value"] = 0.14
			}
		}),
		["awake"] = v11("FLAME PRISON / FLAME SPEAR", "ALL ENEMIES / FRONT FINISH", "Slow all enemies, then burn them for 4s with a second hit. Finish with a spear against the front target.", 1.6, false, {
			{
				["at"] = 0.47,
				["target"] = "enemies",
				["mult"] = 0.55,
				["status"] = "slow",
				["duration"] = 2.4,
				["value"] = 0.22
			},
			{
				["at"] = 0.78,
				["target"] = "enemies",
				["mult"] = 0.95,
				["status"] = "burn",
				["duration"] = 4,
				["value"] = 0.14
			},
			{
				["at"] = 1.1,
				["target"] = "front",
				["mult"] = 1.42,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			}
		})
	},
	["dongsoo"] = {
		["name"] = "HWANG DONGSOO",
		["r"] = 2,
		["role"] = "fighter",
		["element"] = "dark",
		["art"] = "HunterDongsoo",
		["color"] = "#a384e2",
		["interval"] = 1.45,
		["normalKind"] = "melee",
		["attackName"] = "SCAVENGER HOOK",
		["hits"] = nil,
		["duration"] = 0.77,
		["passive"] = "BRUTE STRENGTH",
		["passiveText"] = "Gains 8% critical chance.",
		["passiveStats"] = nil,
		["awakenName"] = "HWANG DONGSOO / GREED",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.32, 0.58 },
			{ 0.51, 0.42 }
		},
		["passiveStats"] = {
			["crit"] = 0.08
		},
		["base"] = v11("SCAVENGER RUSH", "FRONT / ARMOR BREAK", "Land a pair of hooks and a heavy uppercut that breaks the front target\'s armor.", 1.4, true, {
			{
				["at"] = 0.38,
				["target"] = "front",
				["mult"] = 0.72,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.65,
				["target"] = "front",
				["mult"] = 0.78,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.9,
				["target"] = "front",
				["mult"] = 1.32,
				["status"] = "armorbreak",
				["duration"] = 3,
				["value"] = 0.17
			}
		}),
		["awake"] = v11("GREED / SHADOW ASSAULT", "SELF MIGHT / FRONT COMBO", "In the form inspired by his shadow Greed, build Might and drive three heavy punches into the front target. The last blow breaks armor.", 1.6, true, {
			{
				["at"] = 0.34,
				["target"] = "self",
				["status"] = "might",
				["duration"] = 4,
				["value"] = 0.14
			},
			{
				["at"] = 0.58,
				["target"] = "front",
				["mult"] = 0.68,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.82,
				["target"] = "front",
				["mult"] = 0.85,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 1.06,
				["target"] = "front",
				["mult"] = 1.28,
				["status"] = "armorbreak",
				["duration"] = 4,
				["value"] = 0.2
			}
		})
	},
	["yuri"] = {
		["name"] = "HA YURI ZAHARD",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "nature",
		["art"] = "HunterYuri",
		["color"] = "#ed698b",
		["interval"] = 1.43,
		["normalKind"] = "melee",
		["attackName"] = "BLACK MARCH THRUST",
		["hits"] = nil,
		["duration"] = 0.74,
		["passive"] = "HA FAMILY PHYSIQUE",
		["passiveText"] = "Normal attacks recharge 10% faster.",
		["passiveStats"] = nil,
		["awakenName"] = "HA YURI ZAHARD / ROSE SHOWER",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.34, 1 }
		},
		["passiveStats"] = {
			["spd"] = 0.1
		},
		["base"] = v11("BLACK MARCH / NEEDLE THRUST", "FRONT / ARMOR BREAK", "Drive the black needle through the front enemy in two rapid thrusts. The second opens a weakness.", 1.32, true, {
			{
				["at"] = 0.46,
				["target"] = "front",
				["mult"] = 1.12,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.78,
				["target"] = "front",
				["mult"] = 1.68,
				["status"] = "armorbreak",
				["duration"] = 3,
				["value"] = 0.16
			}
		}),
		["awake"] = v11("ROSE SHOWER", "ALL ENEMIES / BARRAGE", "Release waves of rose-colored shinsu over every enemy. The final shower exposes their armor.", 1.62, false, {
			{
				["at"] = 0.45,
				["target"] = "enemies",
				["mult"] = 0.42,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.66,
				["target"] = "enemies",
				["mult"] = 0.42,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.88,
				["target"] = "enemies",
				["mult"] = 0.48,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 1.12,
				["target"] = "enemies",
				["mult"] = 1.02,
				["status"] = "armorbreak",
				["duration"] = 3,
				["value"] = 0.18
			}
		})
	},
	["urek"] = {
		["name"] = "UREK MAZINO",
		["r"] = 4,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "HunterUrek",
		["color"] = "#f4dc68",
		["interval"] = 1.52,
		["normalKind"] = "melee",
		["attackName"] = "INDEX FINGER / 1%",
		["hits"] = nil,
		["duration"] = 0.73,
		["passive"] = "WOLHAIKSONG",
		["passiveText"] = "Deals 14% more special damage.",
		["passiveStats"] = nil,
		["awakenName"] = "UREK MAZINO / RAY BARRACUDA",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.36, 1 }
		},
		["passiveStats"] = {
			["sp"] = 0.14
		},
		["base"] = v11("SUPREME KING\'S SCORCHING FIST OF DEATH", "FRONT / STUN", "Strike at close range with a shinsu-charged fist and stun the front enemy.", 1.36, true, {
			{
				["at"] = 0.6,
				["target"] = "front",
				["mult"] = 2.9,
				["status"] = "stun",
				["duration"] = 0.55,
				["value"] = nil
			}
		}),
		["awake"] = v11("FIST OF GORGONS", "FRONT / AREA SHOCKWAVE", "Gain Guard, then stun the front enemy with a left punch. The shockwave hits all enemies.", 1.6, true, {
			{
				["at"] = 0.38,
				["target"] = "self",
				["status"] = "guard",
				["duration"] = 2,
				["value"] = 0.18
			},
			{
				["at"] = 0.74,
				["target"] = "front",
				["mult"] = 1.6,
				["status"] = "stun",
				["duration"] = 0.55,
				["value"] = nil
			},
			{
				["at"] = 1.06,
				["target"] = "enemies",
				["mult"] = 1.48,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			}
		})
	},
	["white"] = {
		["name"] = "WHITE",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "dark",
		["art"] = "HunterWhite",
		["color"] = "#e9dbf7",
		["interval"] = 1.43,
		["normalKind"] = "melee",
		["attackName"] = "ARIE SWORDSMANSHIP",
		["hits"] = nil,
		["duration"] = 0.72,
		["passive"] = "SOUL FEAST",
		["passiveText"] = "Recovers 7% of damage dealt as health.",
		["passiveStats"] = nil,
		["awakenName"] = "WHITE / RESTORED SLAYER",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.3, 0.55 },
			{ 0.48, 0.45 }
		},
		["passiveStats"] = {
			["ls"] = 0.07
		},
		["base"] = v11("WHITE MAGNOLIA", "FRONT / DECAY", "Fan out ivory sword strikes, then cross the blades on the front enemy to inflict Decay.", 1.3, true, {
			{
				["at"] = 0.42,
				["target"] = "front",
				["mult"] = 1.12,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.7,
				["target"] = "front",
				["mult"] = 1.64,
				["status"] = "bleed",
				["duration"] = 4,
				["value"] = 0.12
			}
		}),
		["awake"] = v11("SWORD OF PURPLE SOULSTORM", "FRONT COMBO / AREA FINISH", "Cut the front enemy twice. The last purple slash hits all enemies and inflicts Decay for 4s.", 1.55, true, {
			{
				["at"] = 0.42,
				["target"] = "front",
				["mult"] = 0.84,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 0.68,
				["target"] = "front",
				["mult"] = 0.93,
				["status"] = nil,
				["duration"] = nil,
				["value"] = nil
			},
			{
				["at"] = 1.04,
				["target"] = "enemies",
				["mult"] = 1.35,
				["status"] = "bleed",
				["duration"] = 4,
				["value"] = 0.15
			}
		})
	},
	["karaka"] = {
		["name"] = "KARAKA",
		["r"] = 3,
		["role"] = "tank",
		["element"] = "dark",
		["art"] = "HunterKaraka",
		["color"] = "#ba9458",
		["interval"] = 1.77,
		["normalKind"] = "projectile",
		["attackName"] = "STEEL TREE / PIERCE",
		["hits"] = nil,
		["duration"] = 0.79,
		["passive"] = "ARMOR INVENTORY",
		["passiveText"] = "Takes 10% less damage.",
		["passiveStats"] = nil,
		["awakenName"] = "KARAKA / WORLD OF DARKNESS",
		["base"] = nil,
		["awake"] = nil,
		["hits"] = {
			{ 0.43, 1 }
		},
		["passiveStats"] = {
			["dr"] = 0.1
		},
		["base"] = v11("STEEL TREE / RESTRAINT", "SELF GUARD / FRONT BIND", "Armor tendrils guard Karaka, then lash the front enemy and slow it.", 1.37, false, {
			{
				["at"] = 0.45,
				["target"] = "self",
				["status"] = "guard",
				["duration"] = 4,
				["value"] = 0.22
			},
			{
				["at"] = 0.78,
				["target"] = "front",
				["mult"] = 2.15,
				["status"] = "slow",
				["duration"] = 3,
				["value"] = 0.26
			}
		}),
		["awake"] = v11("WORLD OF DARKNESS / RAIN OF DARKNESS", "SELF ABSORB / AREA COUNTER", "Gain a shield. Absorbed damage boosts the counter by up to 65%. Hit all enemies and reduce their damage by 16% for 3s.", 1.68, false, {
			{
				["at"] = 0.38,
				["target"] = "self",
				["status"] = "shield",
				["duration"] = 4,
				["value"] = 0.18,
				["store"] = true
			},
			{
				["at"] = 1.12,
				["target"] = "enemies",
				["mult"] = 1.72,
				["status"] = "weaken",
				["duration"] = 3,
				["value"] = 0.16,
				["counter"] = true
			}
		})
	}
}
local v_u_13 = {
	["thomas"] = {
		"A close-range hook lands with the lead fist.",
		"ARMORED HAMMER",
		"A reinforced, two-handed hammer blow lands in front of Thomas.",
		{
			{ 0.48, 1.1 }
		},
		0.9
	},
	["gunhee"] = {
		"A short punch releases a flash of mana from the knuckles.",
		"RADIANT PALM",
		"A single palm strike releases brilliant light at contact.",
		{
			{ 0.4, 1.09 }
		},
		0.75
	},
	["jongin"] = {
		"Send a compact firebolt from the open palm.",
		"TWIN FLAME BOLT",
		"Follow the first bolt with a second mote of fire from the casting hand.",
		{
			{ 0.36, 0.55 },
			{ 0.57, 0.53 }
		},
		0.82
	},
	["dongsoo"] = {
		"A pair of close hooks land in quick succession.",
		"GREED / HEAVY CROSS",
		"Gather shadow strength into a single heavy cross.",
		{
			{ 0.41, 1.12 }
		},
		0.79
	},
	["yuri"] = {
		"Thrust Black March forward in a straight line.",
		"HA FAMILY PALM",
		"A palm strike releases compressed shinsu against the front hunter.",
		{
			{ 0.38, 1.1 }
		},
		0.75
	},
	["urek"] = {
		"Release a shockwave from one finger at a single enemy.",
		"SHINSU REINFORCEMENT / 25%",
		"Rush through one enemy with a shinsu-reinforced strike.",
		{
			{ 0.4, 1.12 }
		},
		0.8
	},
	["white"] = {
		"Two slashes of an ivory spirit blade cross the target.",
		"SPINEL / VANISHING STRIKES",
		"Strike twice with the vanishing red blade of Spinel.",
		{
			{ 0.3, 0.51 },
			{ 0.51, 0.6 }
		},
		0.78
	},
	["karaka"] = {
		"An armored tendril lashes out from the sleeve.",
		"BLACK SHINSU ORB",
		"Launch a compressed black orb from the open hand.",
		{
			{ 0.44, 1.1 }
		},
		0.8
	}
}
function v_u_1.Apply(p14) -- name: Apply
	-- upvalues: (copy) v_u_1, (copy) v_u_12, (copy) v_u_13
	for v15, v16 in ipairs(v_u_1.Order) do
		local v17 = not p14.Heroes[v16]
		local v18 = "Duplicate hunter key " .. v16
		assert(v17, v18)
		local v19 = v_u_12[v16]
		local v20 = {}
		for v21, v22 in pairs(v19) do
			if v21 == "base" or v21 == "awake" then
				continue
			end
			v20[v21] = v22
		end
		for v23, v24 in pairs(v19.base) do
			v20[v23] = v24
		end
		v20.key = v16
		v20.shortName = v20.name
		v20.series = v15 <= 4 and "Solo Leveling" or "Tower of God"
		v20.specialKind = "hunter30"
		v20.hunterExpansion30 = true
		v20.animationAtlas = true
		v20.row = 0
		v20.awakeRow = 1
		v20.awakeArt = v20.art
		v20.awakeFrameOffset = 4
		local v25 = v_u_13[v16]
		v20.attackText = v25[1]
		local v26 = table.clone(v19.awake)
		v26.attackName = v25[2]
		v26.attackText = v25[3]
		v26.hits = v25[4]
		v26.duration = v25[5]
		p14.Heroes[v16] = v20
		p14.AwakenedKits[v16] = v26
		p14.CanonicalNames[v16] = {
			["name"] = v20.name,
			["shortName"] = v20.shortName,
			["series"] = v20.series
		}
		local v27 = p14.HeroOrder
		table.insert(v27, v16)
	end
	local v28 = p14.CollectionGoals
	table.insert(v28, 26)
	local v29 = p14.CollectionGoals
	table.insert(v29, 30)
end
return v_u_1
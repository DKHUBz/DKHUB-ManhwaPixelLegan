-- Path : ReplicatedStorage.ManhwaPixel.RushRules
local v_u_1 = {
	["Defaults"] = {
		["hpScale"] = 1,
		["atkScale"] = 1,
		["beastAt"] = 0.5,
		["beastAtk"] = 0.3,
		["beastSpeed"] = 0.8,
		["furyAfter"] = 50,
		["furyEvery"] = 10,
		["furyPer"] = 0.15,
		["healBetween"] = 0.3,
		["choiceTimeout"] = 15,
		["loseKeep"] = 0.5,
		["cooldown"] = 3600
	}
}
local v2 = require(script.Parent.ModeGemReward)
v_u_1.FirstClearGems = v2(2500, "rush")
v_u_1.Rewards = {}
local v3 = 0
for v4, v5 in ipairs({
	300,
	375,
	450,
	525,
	600,
	750,
	900,
	1050,
	1275,
	1500
}) do
	v_u_1.Rewards[v4] = v2(v3 + v5, "rush") - v2(v3, "rush")
	v3 = v3 + v5
end
v_u_1.Recommended = {
	42000,
	44500,
	48500,
	51500,
	55000,
	60000,
	69000,
	80000,
	95000,
	130000
}
v_u_1.Bosses = {
	{
		["name"] = "GOBLIN / SENTINEL",
		["enemy"] = 1,
		["element"] = "nature",
		["level"] = 72,
		["hp"] = 312633,
		["atk"] = 196.7335,
		["interval"] = 1.7,
		["trait"] = "SANDSTONE AEGIS",
		["traitText"] = "Starts each encounter with a shield equal to 15% max HP.",
		["shield"] = 0.15,
		["special"] = "BURIAL OF STONE",
		["ultimate"] = "SANDSTONE SEAL",
		["desc"] = "Seals and slows the entire team.",
		["busy"] = 2.8,
		["steps"] = nil,
		["attacks"] = nil,
		["steps"] = {
			{
				1.6,
				0.9,
				"seal",
				4
			},
			{ 2.2, 0.5, "slow" }
		},
		["attacks"] = {
			{
				{ 0.62, 1.1 }
			},
			{
				{ 0.48, 0.55 },
				{ 0.62, 0.55 }
			}
		}
	},
	{
		["name"] = "LYCAN / AZURE",
		["enemy"] = 2,
		["element"] = "fire",
		["level"] = 74,
		["hp"] = 293555,
		["atk"] = 227.016,
		["interval"] = 1.3,
		["trait"] = "AZURE EMBERS",
		["traitText"] = "Immune to Burn. When hit: 30% chance to Burn the attacker.",
		["immune"] = nil,
		["burnBack"] = 0.3,
		["special"] = "BLUE PYRE",
		["ultimate"] = "AZURE FANG",
		["desc"] = "Ghost fire burns every hunter.",
		["busy"] = 2.6,
		["steps"] = nil,
		["attacks"] = nil,
		["normalStatus"] = nil,
		["immune"] = {
			["burn"] = true
		},
		["steps"] = {
			{
				1.5,
				1.2,
				"burn",
				6,
				0.08
			}
		},
		["attacks"] = {
			{
				{ 0.35, 0.55 },
				{ 0.5, 0.55 }
			},
			{
				{ 0.55, 1.2 }
			}
		},
		["normalStatus"] = { "burn", 0.4 }
	},
	{
		["name"] = "VULCAN / BASTION",
		["enemy"] = 5,
		["element"] = "water",
		["level"] = 76,
		["hp"] = 289027,
		["atk"] = 191.7118,
		["interval"] = 1.8,
		["trait"] = "CORAL ARMOR",
		["traitText"] = "Takes 30% less damage.",
		["dr"] = 0.3,
		["special"] = "CORAL LOCK",
		["ultimate"] = "CORAL CITADEL",
		["desc"] = "Coral binds and stuns the entire team for 1.3s.",
		["busy"] = 2.6,
		["steps"] = nil,
		["attacks"] = nil,
		["steps"] = {
			{
				1.4,
				0.8,
				"stun",
				1.3
			}
		},
		["attacks"] = {
			{
				{ 0.62, 1.2 }
			},
			{
				{ 0.45, 0.6 },
				{ 0.6, 0.6 }
			}
		}
	},
	{
		["name"] = "KARGALGAN / MAGMA",
		["enemy"] = 8,
		["element"] = "fire",
		["level"] = 78,
		["hp"] = 354217,
		["atk"] = 246.8573,
		["interval"] = 1.5,
		["trait"] = "MOLTEN CORE",
		["traitText"] = "Immune to Burn. Below 40% HP: +30% ATK.",
		["immune"] = nil,
		["lowHp"] = nil,
		["special"] = "CRATER RAIN",
		["ultimate"] = "MAGMA IMPLOSION",
		["desc"] = "Six molten strikes, then an eruption across the team.",
		["busy"] = 2.9,
		["steps"] = nil,
		["attacks"] = nil,
		["normalStatus"] = nil,
		["immune"] = {
			["burn"] = true
		},
		["lowHp"] = { 0.4, 0.3 },
		["steps"] = {
			{
				1.2,
				0.6,
				"burn",
				nil,
				nil,
				6,
				0.13,
				false
			},
			{ 2.5, 0.6 }
		},
		["attacks"] = {
			{
				{ 0.4, 0.6 },
				{ 0.58, 0.7 }
			},
			{
				{ 0.55, 1.15 }
			}
		},
		["normalStatus"] = { "burn", 0.3 }
	},
	{
		["name"] = "WHITE STEEL EEL",
		["enemy"] = 6,
		["element"] = "light",
		["level"] = 80,
		["hp"] = 368728,
		["atk"] = 244.8839,
		["interval"] = 1.4,
		["trait"] = "RISING PRESSURE",
		["traitText"] = "Each hit taken grants +2% ATK, up to +40%.",
		["ramp"] = 0.02,
		["rampMax"] = 0.4,
		["special"] = "SCALDING STORM",
		["ultimate"] = "SCALDING MAW",
		["desc"] = "Weakens the entire team, then inflicts Burn.",
		["busy"] = 2.6,
		["steps"] = nil,
		["attacks"] = nil,
		["normalStatus"] = nil,
		["steps"] = {
			{
				1.3,
				0.6,
				"weaken",
				6
			},
			{ 1.8, 0.6, "burn" }
		},
		["attacks"] = {
			{
				{ 0.5, 1.2 }
			},
			{
				{ 0.4, 0.5 },
				{ 0.55, 0.5 }
			}
		},
		["normalStatus"] = { "stun", 0.25, 0.8 }
	},
	{
		["name"] = "HIGH ORC / VENOM",
		["enemy"] = 3,
		["element"] = "nature",
		["level"] = 82,
		["hp"] = 406523,
		["atk"] = 242.986,
		["interval"] = 1.6,
		["trait"] = "CORROSIVE BODY",
		["traitText"] = "Regenerates 0.2% max HP each second.",
		["regen"] = 0.002,
		["special"] = "VENOM DELUGE",
		["ultimate"] = "VENOM BREAKER",
		["desc"] = "Four poison waves, followed by Armor Break.",
		["busy"] = 2.8,
		["steps"] = nil,
		["attacks"] = nil,
		["normalStatus"] = nil,
		["steps"] = {
			{
				1.2,
				0.35,
				"poison",
				nil,
				nil,
				4,
				0.15
			},
			{ 2, 0.4, "armorbreak" }
		},
		["attacks"] = {
			{
				{ 0.55, 1 }
			},
			{
				{ 0.45, 0.95 }
			}
		},
		["normalStatus"] = { "armorbreak", 0.5 }
	},
	{
		["name"] = "ICE BEAR / GALE",
		["enemy"] = 4,
		["element"] = "water",
		["level"] = 84,
		["hp"] = 380963,
		["atk"] = 327.4237,
		["interval"] = 1.2,
		["trait"] = "WIND WALK",
		["traitText"] = "Dodges 20% of attacks.",
		["dodge"] = 0.2,
		["special"] = "BLINDING GALE",
		["ultimate"] = "WHITEOUT CLAW",
		["desc"] = "Blinds all hunters for 6s, then strikes with a gale.",
		["busy"] = 2.7,
		["steps"] = nil,
		["attacks"] = nil,
		["steps"] = {
			{
				1.2,
				0.5,
				"blind",
				6
			},
			{ 2, 0.8 }
		},
		["attacks"] = {
			{
				{ 0.5, 1 }
			},
			{
				{ 0.4, 0.45 },
				{ 0.5, 0.45 },
				{ 0.6, 0.45 }
			}
		}
	},
	{
		["name"] = "IGRIS / INKBOUND",
		["enemy"] = 7,
		["element"] = "dark",
		["level"] = 86,
		["hp"] = 494131,
		["atk"] = 328.1678,
		["interval"] = 1.4,
		["trait"] = "INK REGENERATION",
		["traitText"] = "Regenerates 0.15% max HP/s. When hit: 20% chance to counter for 80% ATK.",
		["regen"] = 0.0015,
		["counter"] = nil,
		["special"] = "BLACK TIDE",
		["ultimate"] = "INKFALL CLEAVE",
		["desc"] = "Ink blinds the team before a crushing detonation.",
		["busy"] = 3,
		["steps"] = nil,
		["attacks"] = nil,
		["counter"] = { 0.2, 0.8 },
		["steps"] = {
			{ 1, 0.4, "blind" },
			{ 2.2, 1.4 }
		},
		["attacks"] = {
			{
				{ 0.35, 0.4 },
				{ 0.47, 0.4 },
				{ 0.59, 0.4 }
			},
			{
				{ 0.55, 1.2 }
			}
		}
	},
	{
		["name"] = "CINDER MARSHAL",
		["enemy"] = 15,
		["element"] = "fire",
		["level"] = 88,
		["hp"] = 572019,
		["atk"] = 397.9855,
		["interval"] = 1.3,
		["tint"] = "ffb75d",
		["trait"] = "ETERNAL EMBER",
		["traitText"] = "Regenerates 0.1% max HP/s. Below 50% HP: +35% ATK.",
		["regen"] = 0.001,
		["lowHp"] = nil,
		["special"] = "SUNDERED SUN",
		["ultimate"] = "SUNDERED CORONA",
		["desc"] = "A concentrated blast burns the entire team.",
		["busy"] = 3,
		["steps"] = nil,
		["attacks"] = nil,
		["sweep"] = true,
		["lowHp"] = { 0.5, 0.35 },
		["steps"] = {
			{ 2.2, 2, "burn" }
		},
		["attacks"] = {
			{
				{ 0.35, 0.6 },
				{ 0.5, 0.6 }
			},
			{
				{ 0.55, 0.5 }
			}
		}
	},
	{
		["name"] = "RIFT HYDRA",
		["enemy"] = 16,
		["element"] = "dark",
		["level"] = 92,
		["hp"] = 662183,
		["atk"] = 483.7539,
		["interval"] = 1.4,
		["tint"] = "ddd0ff",
		["trait"] = "HOLLOW THRONE",
		["traitText"] = "Takes 15% less damage. Normal strikes drain 12 Energy.",
		["dr"] = 0.15,
		["drain"] = 12,
		["beastAtk"] = 0.5,
		["beastSpeed"] = 0.7,
		["special"] = "DREAM OF THE VOID",
		["ultimate"] = "VOID CONVERGENCE",
		["desc"] = "Stuns every hunter for 1.8s, then releases a devastating blast.",
		["busy"] = 3.2,
		["steps"] = nil,
		["attacks"] = nil,
		["steps"] = {
			{
				1.2,
				0.3,
				"stun",
				1.8
			},
			{ 2.6, 2.2 }
		},
		["attacks"] = {
			{
				{ 0.5, 1.2 }
			},
			{
				{ 0.4, 0.6 },
				{ 0.6, 0.6 }
			}
		}
	}
}
local v6 = {
	1.12,
	1.16,
	1.2,
	1.25,
	1.3,
	1.34,
	1.44,
	1.5,
	1.65,
	1.75
}
local v7 = {
	1.7,
	2,
	2.25,
	2.6,
	3,
	3.4,
	4.05,
	4.35,
	5,
	5.85
}
for v8, v9 in ipairs(v_u_1.Bosses) do
	local v10 = v9.hp * v6[v8] * 1.15
	v9.hp = math.round(v10)
	v9.atk = v9.atk * v7[v8] * 1.12
	local v11 = v_u_1.Recommended
	local v12 = v_u_1.Recommended[v8] * 1.13 / 100
	v11[v8] = math.round(v12) * 100
end
function v_u_1.Validate(p13) -- name: Validate
	-- upvalues: (copy) v_u_1
	local v14 = {}
	for v15, v16 in pairs(v_u_1.Defaults) do
		v14[v15] = v16
	end
	if type(p13) == "table" then
		for v17, v18 in pairs(p13) do
			local v19 = v_u_1.Defaults[v17]
			if not v19 or (type(v18) ~= "number" or (v18 ~= v18 or (v18 <= 0 or v18 > v19 * 5))) then
				continue
			end
			v14[v17] = v18
		end
	end
	local v20 = v14.loseKeep
	v14.loseKeep = math.clamp(v20, 0, 1)
	local v21 = v14.beastAt
	v14.beastAt = math.clamp(v21, 0.1, 0.9)
	local v22 = v14.beastSpeed
	v14.beastSpeed = math.clamp(v22, 0.2, 1)
	local v23 = v14.healBetween
	v14.healBetween = math.clamp(v23, 0, 1)
	return v14
end
function v_u_1.Pile(p24) -- name: Pile
	-- upvalues: (copy) v_u_1
	local v25 = 0
	for v26 = 1, math.clamp(p24 or 0, 0, 10) do
		v25 = v25 + v_u_1.Rewards[v26]
	end
	return v25
end
function v_u_1.Stats(p27, p28) -- name: Stats
	-- upvalues: (copy) v_u_1
	local v29 = v_u_1.Bosses[p27]
	local v30 = p28 or v_u_1.Defaults
	local v31 = v29.hp * v30.hpScale
	return math.floor(v31), v29.atk * v30.atkScale
end
return v_u_1
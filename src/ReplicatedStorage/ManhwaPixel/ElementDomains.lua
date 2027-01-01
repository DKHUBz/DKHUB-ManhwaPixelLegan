-- Path : ReplicatedStorage.ManhwaPixel.ElementDomains
local v1 = {
	["water"] = {
		["name"] = "FROZEN HORIZON",
		["text"] = "TEAM SLOW +60%, HEALING -50%. FREEZE FOR 1.5s EVERY 5s.",
		["every"] = 5,
		["team"] = nil,
		["self"] = nil,
		["pulse"] = nil,
		["team"] = {
			{ "slow", 0.6 }
		},
		["self"] = {
			{ "guard", 0.3 }
		},
		["pulse"] = { "freeze", 1.5 }
	},
	["fire"] = {
		["name"] = "CINDER CROWN",
		["text"] = "BOSS ATK +35%. TEAM ARMOR BREAK +20%, BURN, HEALING -50%.",
		["every"] = 5,
		["team"] = nil,
		["self"] = nil,
		["team"] = {
			{ "armorbreak", 0.2 },
			{ "burn", 0.08 }
		},
		["self"] = {
			{ "might", 0.35 }
		}
	},
	["nature"] = {
		["name"] = "VERDANT PRISON",
		["text"] = "BOSS HASTE +30%, REFLECT +20%. TEAM WEAKEN -40%, HEALING -50%. STUN EVERY 5s.",
		["every"] = 5,
		["team"] = nil,
		["self"] = nil,
		["pulse"] = nil,
		["team"] = {
			{ "weaken", 0.4 }
		},
		["self"] = {
			{ "haste", 0.3 },
			{ "reflect", 0.2 }
		},
		["pulse"] = { "stun", 1.2 }
	},
	["light"] = {
		["name"] = "RADIANT BARRIER",
		["text"] = "BOSS GUARD +20%, REPEATED SHIELDS. TEAM BLIND +45%, HEALING -50%. SEAL EVERY 6s.",
		["every"] = 6,
		["team"] = nil,
		["self"] = nil,
		["pulse"] = nil,
		["shield"] = 0.03,
		["team"] = {
			{ "blind", 0.45 }
		},
		["self"] = {
			{ "guard", 0.2 }
		},
		["pulse"] = { "seal", 4 }
	},
	["dark"] = {
		["name"] = "SEALED CATHEDRAL",
		["text"] = "BOSS ATK +30%. TEAM WEAKEN -35%, BLIND +40%, HEALING -50%. SEAL EVERY 5s.",
		["every"] = 5,
		["team"] = nil,
		["self"] = nil,
		["pulse"] = nil,
		["team"] = {
			{ "weaken", 0.35 },
			{ "blind", 0.4 }
		},
		["self"] = {
			{ "might", 0.3 }
		},
		["pulse"] = { "seal", 4 }
	}
}
return v1
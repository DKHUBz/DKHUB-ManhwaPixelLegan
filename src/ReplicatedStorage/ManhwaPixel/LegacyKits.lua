-- Path : ReplicatedStorage.ManhwaPixel.LegacyKits
local v_u_1 = {
	["Order"] = {
		"reader",
		"squire",
		"healer",
		"blade",
		"strategist",
		"waveborn",
		"regressor",
		"beast",
		"artisan",
		"heiress",
		"bulwark",
		"bloodwing",
		"arbiter"
	}
}
local v2 = {
	["reader"] = {
		["attackName"] = "BROKEN FAITH",
		["hits"] = nil,
		["duration"] = 0.75,
		["special"] = "CHARACTER LIST / FOURTH WALL",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialTarget"] = "DEBUFF / SELF BARRIER",
		["specialText"] = "All enemies take 20% more and deal 25% less damage for 5s. Remove personal Despair and gain a shield. Foresight is always active.",
		["hits"] = {
			{ 0.34, 1 }
		},
		["specialContacts"] = { 0.48 }
	},
	["squire"] = {
		["attackName"] = "SWORD STRIKE",
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "SHIELD GUARD",
		["specialDuration"] = 1.45,
		["specialContacts"] = nil,
		["specialTarget"] = "TEAM SHIELD",
		["specialText"] = "Shield all allies for 20% of max HP. Taunt enemies and reduce your own incoming damage by 25% for 4s.",
		["hits"] = {
			{ 0.38, 1 }
		},
		["specialContacts"] = { 0.55 }
	},
	["healer"] = {
		["attackName"] = "HEALING TOUCH",
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "HEALING MAGIC",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialTarget"] = "TEAM HEAL / CLEANSE",
		["specialText"] = "Cleanse the team, heal everyone and regenerate 3.5% max HP per second for 5s.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["specialContacts"] = { 0.6 }
	},
	["blade"] = {
		["attackName"] = "SWORD COMBO",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "SWORD OF LIGHT",
		["specialDuration"] = 1.35,
		["specialContacts"] = nil,
		["specialTarget"] = "ALL ENEMIES",
		["specialText"] = "Two radiant sword sweeps strike every enemy. The second cut breaks their armor.",
		["hits"] = {
			{ 0.3, 0.5 },
			{ 0.48, 0.5 }
		},
		["specialContacts"] = { 0.48, 0.8 }
	},
	["strategist"] = {
		["attackName"] = "ICE SPEAR",
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "LIGHTHOUSE: ENNA CORE",
		["specialDuration"] = 1.4,
		["specialContacts"] = nil,
		["specialTarget"] = "TEAM HASTE / FRONT FREEZE",
		["specialText"] = "Beta assists the Lighthouse calculation. The relay grants team Haste and 25 energy. Khun then uses ice shinsu to freeze the front enemy.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["specialContacts"] = { 0.5, 0.7 }
	},
	["waveborn"] = {
		["attackName"] = "SHINSU BLAST",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "SHINSU BLACK HOLE SPHERE",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialTarget"] = "ALL ENEMIES",
		["specialText"] = "A compressed Shinsu sphere pulses three times against every enemy, slowing them on impact.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["specialContacts"] = { 0.55, 0.8, 1.05 }
	},
	["regressor"] = {
		["attackName"] = "BLACK HEAVENLY DEMON SWORD",
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "BLACK HEAVENLY DEMON SWORD",
		["specialDuration"] = 1.35,
		["specialContacts"] = nil,
		["specialTarget"] = "SINGLE TARGET / EXECUTE",
		["specialText"] = "A focused sword strike deals double damage if the target is below 30% HP when the slash connects.",
		["hits"] = {
			{ 0.34, 1 }
		},
		["specialContacts"] = { 0.65 }
	},
	["beast"] = {
		["attackName"] = "BEAST CLAW",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "BEAST TRANSFORMATION",
		["specialDuration"] = 1.35,
		["specialContacts"] = nil,
		["specialTarget"] = "SINGLE TARGET / DECAY",
		["specialText"] = "Release beast claws in a powerful physical strike, causing Decay and Armor Break.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["specialContacts"] = { 0.55 }
	},
	["artisan"] = {
		["attackName"] = "GREATSWORD CUT",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "PAGMA\'S SWORD DANCE: LINK",
		["specialDuration"] = 1.3,
		["specialContacts"] = nil,
		["specialTarget"] = "SINGLE TARGET / MULTI HIT",
		["specialText"] = "Three linked sword cuts. The final cut breaks armor and grants the caster Might.",
		["hits"] = {
			{ 0.32, 1 }
		},
		["specialContacts"] = { 0.47, 0.66, 0.85 }
	},
	["heiress"] = {
		["attackName"] = "YEON FIRE BLAST",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "YEON FLAME",
		["specialDuration"] = 1.35,
		["specialContacts"] = nil,
		["specialTarget"] = "ALL ENEMIES / BURN",
		["specialText"] = "The Yeon family flame sweeps through every enemy and applies Burn at the moment of impact.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["specialContacts"] = { 0.6 }
	},
	["bulwark"] = {
		["attackName"] = "SPEAR THRUST",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "ANCIENT SPEAR",
		["specialDuration"] = 1.4,
		["specialContacts"] = nil,
		["specialTarget"] = "FRONT TARGET / STUN",
		["specialText"] = "Drive the Ancient Spear into the front enemy and stun them. Stand guard and draw enemy attacks.",
		["hits"] = {
			{ 0.42, 1 }
		},
		["specialContacts"] = { 0.65 }
	},
	["bloodwing"] = {
		["attackName"] = "PUREBLOOD PUNCH",
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "PUREBLOOD STRIKE",
		["specialDuration"] = 1.3,
		["specialContacts"] = nil,
		["specialTarget"] = "SINGLE TARGET / SELF REGEN",
		["specialText"] = "A pureblood physical punch, followed by powerful regeneration.",
		["hits"] = {
			{ 0.34, 1 }
		},
		["specialContacts"] = { 0.5 }
	},
	["arbiter"] = {
		["attackName"] = "KYOKUSHIN STRIKE",
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "WATER DRAGON\'S STORM",
		["specialDuration"] = 1.4,
		["specialContacts"] = nil,
		["specialTarget"] = "ALL ENEMIES / FRONT STUN",
		["specialText"] = "Combine the Blue Dragon martial technique with Haetae water: strike all enemies, slow them and stun the front target.",
		["hits"] = {
			{ 0.36, 1 }
		},
		["specialContacts"] = { 0.65 }
	}
}
v_u_1.Kits = v2
local v3 = {
	["reader"] = {
		["special"] = "OMNISCIENT READER\'S VIEWPOINT",
		["specialDuration"] = 1.9,
		["specialContacts"] = nil,
		["specialTarget"] = "DEBUFF / TEAM BARRIER",
		["specialText"] = "Enemies take 20% more and deal 25% less damage for 5s. Cleanse personal Despair and shield Dokja. Then shield the team and grant +15% ATK for 5s.",
		["specialContacts"] = { 0.48, 0.72 }
	},
	["squire"] = {
		["special"] = "RESOLUTE DEFENDER",
		["specialDuration"] = 1.6,
		["specialContacts"] = nil,
		["specialText"] = "Shield allies for 31.25% of max HP. Taunt for 4s. Guard reduces damage for 4s by 25% for you and 15% for teammates.",
		["specialContacts"] = { 0.55 }
	},
	["healer"] = {
		["special"] = "HEALING MAGIC / HASTE",
		["specialDuration"] = 1.65,
		["specialContacts"] = nil,
		["specialTarget"] = "TEAM HEAL / ALLY HASTE",
		["specialText"] = "Cleanse, heal and regenerate the team. Grant 20% Haste for 4s to the ally with the lowest HP percentage at cast start.",
		["specialContacts"] = { 0.6, 0.82 }
	},
	["blade"] = {
		["special"] = "SWORD DANCE / SWORD OF LIGHT",
		["specialDuration"] = 1.65,
		["specialContacts"] = nil,
		["specialTarget"] = "FRONT COMBO / AREA FINISH",
		["specialText"] = "Cut the front enemy four times. A final sweep strikes all enemies and applies Armor Break for 5s.",
		["specialContacts"] = {
			0.44,
			0.62,
			0.8,
			0.98,
			1.2
		}
	},
	["strategist"] = {
		["special"] = "ICE SPEAR: LIGHTHOUSE",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialTarget"] = "TEAM HASTE / FREEZE / SPEAR",
		["specialText"] = "Grant the team 37.5% Haste for 5s and 25 energy. Freeze the front enemy for 1s before the spear hits.",
		["specialContacts"] = { 0.5, 0.7, 0.9 }
	},
	["waveborn"] = {
		["special"] = "BLACK ORB: BLACK RAIN",
		["specialDuration"] = 1.75,
		["specialContacts"] = nil,
		["specialText"] = "Six pulses and a final burst hit all enemies. Each hit applies 35% Slow for 4s.",
		["specialContacts"] = {
			0.5,
			0.64,
			0.78,
			0.92,
			1.06,
			1.2,
			1.4
		}
	},
	["regressor"] = {
		["special"] = "BREAKING THE SKY SWORDSMANSHIP",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialText"] = "Three blue-ether sword strikes. Each hit deals double damage to enemies below 30% HP when it connects.",
		["specialContacts"] = { 0.5, 0.8, 1.1 }
	},
	["beast"] = {
		["special"] = "WHITE TIGER REND",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialText"] = "The white tiger form tears through the front target with three claw strikes, causing Decay and Armor Break.",
		["specialContacts"] = { 0.5, 0.75, 1 }
	},
	["artisan"] = {
		["special"] = "LINKED KILL WAVE",
		["specialDuration"] = 1.55,
		["specialContacts"] = nil,
		["specialTarget"] = "FRONT COMBO / AREA FINISH",
		["specialText"] = "Link three cuts into a finisher that breaks armor and grants Might. Then hit all enemies with a sword wave.",
		["specialContacts"] = {
			0.4,
			0.56,
			0.72,
			0.98,
			1.18
		}
	},
	["heiress"] = {
		["special"] = "YEON FLAME: FLARE",
		["specialDuration"] = 1.45,
		["specialContacts"] = nil,
		["specialText"] = "Three controlled flame waves strike every enemy, leaving a stronger Burn.",
		["specialContacts"] = { 0.55, 0.8, 1.05 }
	},
	["bulwark"] = {
		["special"] = "ANCIENT SPEAR: EARTH ECHO",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialTarget"] = "FRONT SPEAR / EARTH ECHO",
		["specialText"] = "Stun the front enemy and gain Guard and Taunt. An earth echo then hits and slows all enemies for 4s.",
		["specialContacts"] = { 0.65, 0.95 }
	},
	["bloodwing"] = {
		["special"] = "PUREBLOOD AWAKENING",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialText"] = "Three forceful pureblood punches, followed by stronger regeneration.",
		["specialContacts"] = { 0.44, 0.67, 0.94 }
	},
	["arbiter"] = {
		["special"] = "WISDOM OF THE SAGE: GRAVITY",
		["specialDuration"] = 1.5,
		["specialContacts"] = nil,
		["specialTarget"] = "FRONT CRUSH / AREA GRAVITY",
		["specialText"] = "Stun the front enemy for 1.2s with a crushing blow. A second hit slows all enemies by 35% for 4s.",
		["specialContacts"] = { 0.65, 0.95 }
	}
}
v_u_1.Awake = v3
v_u_1.Art = {
	["reader"] = {
		["art"] = "LegacyReader",
		["asset"] = "rbxassetid://82250083519353",
		["base"] = 82,
		["awake"] = 87
	},
	["squire"] = {
		["art"] = "LegacySquire",
		["asset"] = "rbxassetid://92703400703983",
		["base"] = 80,
		["awake"] = 80
	},
	["healer"] = {
		["art"] = "LegacyHealer",
		["asset"] = "rbxassetid://132494950303370",
		["base"] = 83,
		["awake"] = 83
	},
	["blade"] = {
		["art"] = "LegacyBlade",
		["asset"] = "rbxassetid://97226378177141",
		["base"] = 76,
		["awake"] = 77
	},
	["strategist"] = {
		["art"] = "LegacyStrategist",
		["asset"] = "rbxassetid://107682417040131",
		["base"] = 112,
		["awake"] = 114
	},
	["waveborn"] = {
		["art"] = "LegacyWaveborn",
		["asset"] = "rbxassetid://86250053447173",
		["base"] = 109,
		["awake"] = 109
	},
	["regressor"] = {
		["art"] = "LegacyRegressor",
		["asset"] = "rbxassetid://129766610485259",
		["base"] = 88,
		["awake"] = 89
	},
	["beast"] = {
		["art"] = "LegacyBeast",
		["asset"] = "rbxassetid://114192871544493",
		["base"] = 87,
		["awake"] = 86
	},
	["artisan"] = {
		["art"] = "LegacyArtisan",
		["asset"] = "rbxassetid://120496419731747",
		["base"] = 72,
		["awake"] = 76
	},
	["heiress"] = {
		["art"] = "LegacyHeiress",
		["asset"] = "rbxassetid://95460456743381",
		["base"] = 107,
		["awake"] = 107
	},
	["bulwark"] = {
		["art"] = "LegacyBulwark",
		["asset"] = "rbxassetid://127569120999446",
		["base"] = 92,
		["awake"] = 92
	},
	["bloodwing"] = {
		["art"] = "LegacyBloodwing",
		["asset"] = "rbxassetid://133992672951286",
		["base"] = 103,
		["awake"] = 103
	},
	["arbiter"] = {
		["art"] = "LegacyArbiter",
		["asset"] = "rbxassetid://87544005331624",
		["base"] = 112,
		["awake"] = 111
	}
}
v_u_1.FX = {
	["E"] = "rbxassetid://83509702750886",
	["F"] = "rbxassetid://103967779886432",
	["G"] = "rbxassetid://99067245983676",
	["H"] = "rbxassetid://81516563676536"
}
function v_u_1.Apply(p4) -- name: Apply
	-- upvalues: (copy) v_u_1
	p4.Assets.RosterFX_I = "rbxassetid://89801291435024"
	for v5, v6 in pairs(v_u_1.FX) do
		p4.Assets["RosterFX_" .. v5] = v6
	end
	for _, v7 in ipairs(v_u_1.Order) do
		local v8 = p4.Heroes[v7]
		for v9, v10 in pairs(v_u_1.Kits[v7]) do
			v8[v9] = v10
		end
		v8.specialKind = "legacy"
		v8.legacyRework = true
		local v11 = v_u_1.Art[v7]
		v8.art = v11.art
		v8.awakeArt = v11.art
		v8.row = 0
		v8.awakeRow = 4
		v8.animationAtlas = true
		v8.awakeFrameOffset = 16
		p4.Assets[v11.art] = v11.asset
		p4.SpriteCellSize[v11.art] = 128
		p4.SpriteBodyHeight = p4.SpriteBodyHeight or {}
		p4.SpriteBodyHeight[v11.art] = {
			["base"] = v11.base,
			["awake"] = v11.awake
		}
		v8.lungeSpecial = ({
			["blade"] = true,
			["regressor"] = true,
			["beast"] = true,
			["artisan"] = true,
			["bloodwing"] = true
		})[v7] == true
		if v7 == "reader" then
			v8.normalKind = "melee"
		end
		v8.attackText = v7 == "healer" and "Heal the ally with the lowest HP percentage on contact." or (v7 == "blade" and "Hit one enemy twice for 50% ATK per strike." or "Hit one enemy for 100% ATK.")
		p4.AwakenedKits[v7] = v_u_1.Awake[v7]
	end
end
return v_u_1
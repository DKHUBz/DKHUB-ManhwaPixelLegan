-- Path : ReplicatedStorage.ManhwaPixel.CircuitRoster
local v1 = {}
local v_u_2 = require(script.Parent.SeasonArt)
local v_u_3 = {
	{
		"gun",
		"GUN PARK",
		4,
		"tank",
		"dark",
		"d8e5ff",
		1.49,
		"ENDURANCE",
		"dr",
		0.1,
		"STRAIGHT PUNCH",
		"KYOKUSHIN COMBO",
		"ULTRA INSTINCT",
		"FRONT / COMBO",
		"Break armor by 18% for 3s on the first hit, then land two heavy punches.",
		"Finish with an uppercut that briefly stuns the target."
	},
	{
		"goo",
		"GOO KIM",
		4,
		"fighter",
		"light",
		"ffce55",
		1.39,
		"SWORD SAVANT",
		"dodge",
		0.1,
		"QUICK DRAW",
		"TWIN SLASH",
		"MOONLIGHT BLADES",
		"ALL ENEMIES",
		"Spin through enemies twice and slow them for 3s.",
		"A third pass hits the weakest enemy, then grant team Haste."
	},
	{
		"johan",
		"JOHAN SEONG",
		3,
		"fighter",
		"dark",
		"b88dff",
		1.48,
		"IMITATION",
		"crit",
		0.11,
		"COPY JAB",
		"MIRROR KICK",
		"INFINITE TECHNIQUE",
		"FRONT / PIERCE",
		"Kick the front target and hit a second enemy.",
		"Strike every remaining enemy with a copied kick."
	},
	{
		"zack",
		"ZACK LEE",
		2,
		"tank",
		"water",
		"379aff",
		1.77,
		"IRON BOXER",
		"dr",
		0.1,
		"COUNTER JAB",
		"IRON FORTRESS",
		"GOLDEN BOXER",
		"SELF / DEFEND",
		"Reduce the next three direct hits by 35% within 6s.",
		"Guard adjacent teammates on your own squad too."
	},
	{
		"vasco",
		"VASCO",
		1,
		"fighter",
		"fire",
		"ff6947",
		1.58,
		"IRON WILL",
		"sp",
		0.13,
		"LOW KICK",
		"CRUSHING KNEE",
		"RUNNERS HIGH",
		"FRONT / SHATTER",
		"Smash the shield before striking. Gain 16% Might for 4s.",
		"If a shield breaks, grant Might to every ally."
	},
	{
		"jooheon",
		"SEO JOO-HEON",
		4,
		"fighter",
		"dark",
		"e5b754",
		1.56,
		"TOMB RAIDER",
		"en",
		0.12,
		"ROPE LASH",
		"RELIC SNARE",
		"RAVEN KING",
		"FRONT / MARK",
		"Hit and mark for 6s. The next teammate hit deals 35% more damage.",
		"Pass an unused mark to another enemy if the marked target falls."
	},
	{
		"chloe",
		"CHLOE LAURENT",
		3,
		"healer",
		"nature",
		"69f0b4",
		1.72,
		"FIELD MEDIC",
		"spd",
		0.08,
		"FIRST AID",
		"PURIFY",
		"PANACEA",
		"LOWEST HP",
		"Restore 24% max HP to the ally with the lowest HP ratio.",
		"Remove Decay first and restore another 6% max HP."
	},
	{
		"julian",
		"JULIAN MILLER",
		2,
		"tank",
		"light",
		"9fc7ff",
		1.75,
		"STRATEGIST",
		"dr",
		0.08,
		"GAMBIT",
		"CHECK",
		"CHECKMATE",
		"HIGHEST ATK",
		"Hit and draw the strongest enemy to you for 3s.",
		"Gain a 20% shield if the enemy resists taunt."
	},
	{
		"seolah",
		"LEE SEOL-AH",
		2,
		"fighter",
		"dark",
		"ff517c",
		1.39,
		"RECON",
		"dodge",
		0.08,
		"QUICK CUT",
		"BACKSTAB",
		"CRIMSON VEIL",
		"BACKLINE",
		"Strike the rear enemy twice and inflict Decay.",
		"Leave a shadow that evades one normal hit for 5s."
	},
	{
		"jaeha",
		"YOO JAE-HA",
		1,
		"support",
		"light",
		"54dcff",
		1.61,
		"STEADY HAND",
		"spd",
		0.08,
		"INK FLICK",
		"RELIC REPAIR",
		"MASTER RESTORER",
		"LOWEST ENERGY",
		"Restore 28 energy to the other ally with the least energy, or yourself when solo.",
		"Bring their next attack forward by 0.55s."
	},
	{
		"enryu",
		"ENRYU",
		5,
		"ranged",
		"fire",
		"ff3648",
		1.51,
		"RED TOWER",
		"sp",
		0.18,
		"SHINSU SPEAR",
		"SCARLET DELUGE",
		"RED RAIN",
		"AREA / EXECUTE",
		"Strike all enemies twice with slowing spears, then impale the weakest.",
		"The first wave breaks armor. Finish with a second spear on the weakest enemy."
	},
	{
		"evan",
		"EVAN EDROK",
		3,
		"healer",
		"nature",
		"80e390",
		1.67,
		"SILVER GUIDE",
		"en",
		0.13,
		"PATHFINDER",
		"FROG FISHER",
		"LIVING COMPASS",
		"WOUNDED ROW",
		"Restore 6% max HP each second for 4s to the weakest ally and their row.",
		"At 35% HP or lower, receive remaining pulses immediately."
	},
	{
		"endorsi",
		"ENDORSI ZAHARD",
		3,
		"fighter",
		"light",
		"ff80bb",
		1.53,
		"PRINCESS",
		"crit",
		0.09,
		"SPIN KICK",
		"BONG BONG",
		"ROYAL IMPACT",
		"MOST ENERGY",
		"Leap to the foe with the most energy and strike.",
		"Drain 25 energy, limited to 5 against bosses."
	},
	{
		"ran",
		"KHUN RAN",
		2,
		"ranged",
		"water",
		"69ceff",
		1.55,
		"LIGHTNING PILL",
		"crit",
		0.08,
		"SPARK",
		"LIGHTNING SPEAR",
		"MASCHENNY STYLE",
		"FASTEST",
		"Hit the fastest enemy with lightning and slow them by 32% for 4s.",
		"Deal 40% more damage to slow-immune enemies."
	},
	{
		"hwaryun",
		"HWA RYUN",
		1,
		"support",
		"fire",
		"ff566f",
		1.69,
		"RED GUIDE",
		"spd",
		0.09,
		"RUBY FLARE",
		"GUIDING PATH",
		"EYE OF FATE",
		"FRONT / MARK",
		"For 5s, direct hits on the marked foe heal the weakest ally for 3% HP, once per 0.5s.",
		"Carry the mark to the next foe on defeat."
	},
	{
		"desir",
		"DESIR ARMAN",
		3,
		"support",
		"light",
		"7fbdff",
		1.79,
		"ANALYSIS",
		"dr",
		0.12,
		"MANA SHOT",
		"SPELL ANALYSIS",
		"INVERSION",
		"TEAM / WARD",
		"Reduce the next special hit on each ally by 35% within 6s.",
		"Each block returns 4 energy to every living ally."
	},
	{
		"minbyung",
		"MIN BYUNG-GYU",
		3,
		"healer",
		"nature",
		"77ed82",
		1.59,
		"SURVIVOR",
		"en",
		0.12,
		"QUICK HEAL",
		"PURIFY",
		"HEALING SANCTUARY",
		"TEAM / CLEANSE",
		"Clear all team debuffs. Grant 8% Might for 4s plus 2% per debuff removed, up to 16%.",
		"Each cleanse also adds 5% to the next team special, up to 20%."
	},
	{
		"romantica",
		"ROMANTICA ERU",
		2,
		"ranged",
		"nature",
		"5bf9be",
		1.52,
		"WINDSIGHT",
		"sp",
		0.13,
		"WIND SHOT",
		"GALE VOLLEY",
		"TEMPEST",
		"FRONT / DEBUFFS",
		"Hit once with wind, plus one hit per debuff, up to three extra hits.",
		"Extend the shortest debuff by 1s once per cast."
	},
	{
		"seolhwa",
		"LEE SEOLHWA",
		2,
		"healer",
		"water",
		"c397ff",
		1.68,
		"MEDICINE",
		"en",
		0.15,
		"LOTUS",
		"HEALING BLOOM",
		"LOTUS OF LIFE",
		"LOWEST HP",
		"Restore 22% max HP plus 65% of HP lost during the cast to the weakest ally.",
		"Overhealing becomes a 5s shield, up to 22% max HP."
	},
	{
		"akari",
		"AKARI SHIMIZU",
		1,
		"healer",
		"light",
		"ffd355",
		1.72,
		"VIGOR",
		"en",
		0.09,
		"MENDING TAP",
		"RADIANT HAMMER",
		"GOLDEN AEGIS",
		"FRONT ROW",
		"Restore 4% max HP each second for 4s to front allies.",
		"Front allies gain a 12% shield for 6s at the start of the next wave."
	},
	{
		"irene",
		"IRENE HOLTON",
		4,
		"support",
		"dark",
		"be83ff",
		1.56,
		"OMEN OF RUIN",
		"en",
		0.14,
		"MISFORTUNE",
		"BANKRUPTCY",
		"HAND OF MIDAS",
		"ALL ENEMIES",
		"Curse all enemies for 5s. Deal 150% ATK to the marked or front enemy and 75% to others. They deal 15% less and take 12% more damage.",
		"If a curse lands, all allies gain 15% ATK for 5s and 8 Energy."
	}
}
v1.Order = {}
local v_u_4 = {
	"Lookism",
	"Tomb Raider King",
	"Tower of God",
	"A Returner\'s Magic Should Be Special",
	"Solo Leveling",
	"Omniscient Reader\226\128\153s Viewpoint"
}
local v_u_5 = {
	1,
	1,
	1,
	1,
	1,
	2,
	2,
	2,
	2,
	2,
	3,
	3,
	3,
	3,
	3,
	4,
	5,
	4,
	6,
	5,
	2
}
local v_u_6 = {
	["ls"] = "lifesteal",
	["sp"] = "special damage",
	["crit"] = "critical chance",
	["spd"] = "attack speed",
	["dodge"] = "dodge",
	["dr"] = "damage reduction",
	["en"] = "energy gain"
}
local v_u_7 = {
	["gun"] = {
		0.36,
		0.65,
		0.92,
		1.18
	},
	["goo"] = { 0.45, 0.78, 1.09 },
	["enryu"] = {
		0.36,
		0.62,
		0.94,
		1.22
	},
	["seolah"] = { 0.4, 0.8 },
	["johan"] = { 0.46, 0.72, 1.02 },
	["seolhwa"] = { 1.12 },
	["romantica"] = {
		0.44,
		0.63,
		0.82,
		1.01
	}
}
for _, v8 in ipairs(v_u_3) do
	local v9 = v1.Order
	local v10 = v8[1]
	table.insert(v9, v10)
end
function v1.Apply(p11) -- name: Apply
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_2
	for v12, v13 in ipairs(v_u_3) do
		local v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29 = table.unpack(v13)
		local v30 = not p11.Heroes[v14]
		assert(v30, v14)
		local v31 = v17 == "fighter" and true or v17 == "tank"
		local v32 = v17 == "healer"
		local v33 = v_u_4[v_u_5[v12]]
		local v34 = "Circuit_" .. v14
		local v35 = {
			["key"] = v14,
			["name"] = v15,
			["shortName"] = v15,
			["r"] = v16,
			["role"] = v17,
			["element"] = v18,
			["color"] = "#" .. v19,
			["interval"] = v20,
			["series"] = v33,
			["passive"] = v21,
			["passiveStats"] = {
				[v22] = v23
			}
		}
		local v36 = string.format
		local v37 = v23 * 100
		v35.passiveText = v36("+%d%% %s.", math.round(v37), v_u_6[v22])
		v35.attackName = v24
		v35.normalKind = v31 and "melee" or (v32 and "heal" or "projectile")
		v35.hits = {
			{ 0.39, 1 }
		}
		v35.duration = 0.76
		v35.attackText = v32 and "Heal the ally with the lowest HP ratio." or "Strike the front enemy."
		v35.specialKind = "circuit"
		v35.special = v25
		v35.specialDuration = 1.53
		v35.specialTarget = v27
		v35.specialText = v28
		v35.specialContacts = v_u_7[v14] or { 0.62 }
		if v31 then
			if v14 == "zack" or v14 == "desir" then
				v31 = false
			else
				v31 = v14 ~= "julian"
			end
		end
		v35.lungeSpecial = v31
		v35.awakenName = v15 .. " / " .. v26
		v35.season05 = true
		v35.limited = v12 <= 2
		v35.art = v34
		v35.awakeArt = v34
		v35.row = 0
		v35.awakeRow = 1
		v35.awakeFrameOffset = 4
		v35.animationAtlas = true
		v35.compactPoseAtlas = true
		local v38 = {
			["gun"] = 3,
			["goo"] = 2,
			["enryu"] = 3,
			["johan"] = 2
		}
		local v39 = v35.specialContacts
		if v38[v14] then
			local v40 = {}
			local v41 = v38[v14]
			__set_list(v40, 1, {table.unpack(v39, 1, v41)})
			v35.specialContacts = v40
		end
		p11.Heroes[v14] = v35
		p11.AwakenedKits[v14] = {
			["attackName"] = nil,
			["attackText"] = nil,
			["hits"] = nil,
			["duration"] = 0.74,
			["special"] = nil,
			["specialContacts"] = nil,
			["specialText"] = nil,
			["attackName"] = "EX " .. v24,
			["attackText"] = v32 and "Empowered heal on the weakest ally." or "Strike the front enemy for 110% ATK.",
			["hits"] = {
				{ 0.37, v32 and 1 or 1.1 }
			},
			["special"] = v26,
			["specialContacts"] = v39,
			["specialText"] = v28 .. " " .. v29
		}
		if v14 == "irene" then
			v35.attackText = "Curse the front enemy. Normal attacks have a 12% miss chance for 2s."
			p11.AwakenedKits[v14].attackText = "Deal 110% ATK. Enemy normal attacks have a 12% miss chance for 2s."
		end
		p11.CanonicalNames[v14] = {
			["name"] = v15,
			["shortName"] = v15,
			["series"] = v33
		}
		local v42 = p11.HeroOrder
		table.insert(v42, v14)
		v_u_2.Register(p11, v34, v12)
	end
	for _, v43 in ipairs({
		35,
		40,
		45,
		50
	}) do
		if v43 > #p11.HeroOrder then
			continue
		end
		local v44 = p11.CollectionGoals
		table.insert(v44, v43)
	end
end
return v1
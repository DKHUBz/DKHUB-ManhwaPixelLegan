-- Path : ReplicatedStorage.ManhwaPixel.ZephyrRoster
local v1 = {}
local v_u_2 = {
	["skill"] = "THUNDER CLAP PALM",
	["ult"] = "DRAGON BREATH",
	["replacesNormal"] = true,
	["wind"] = 6.85,
	["duration"] = 9.85,
	["group"] = false,
	["actions"] = nil,
	["ultimate"] = nil,
	["actions"] = {
		{ 1.8, "front", 1.5 },
		{ 2.05, "front", 1.5 },
		{ 2.3, "front", 1.5 },
		{ 2.5, "front", 1.5 },
		{ 2.65, "front", 1.5 },
		{ 2.8, "front", 1.5 },
		{ 3.75, "front", 5 }
	},
	["ultimate"] = {
		{ 3.85, "front", 4 },
		{ 4.45, "front", 4 },
		{ 5.15, "front", 4 },
		{ 6, "front", 8 }
	}
}
function v1.Install(p3) -- name: Install
	-- upvalues: (copy) v_u_2
	if game:GetService("RunService"):IsStudio() and not p3.Heroes.zephyr then
		p3.Rarity[6] = p3.Rarity[6] or {
			["name"] = "DIVINE",
			["stars"] = 9,
			["color"] = "#ffd4e7",
			["hp"] = 2520,
			["atk"] = 275
		}
		p3.Assets.Zephyr = "rbxassetid://106710779923604"
		local v4 = p3.Heroes
		local v5 = {
			["key"] = "zephyr",
			["name"] = "ZEPHYR",
			["shortName"] = "ZEPHYR",
			["awakenName"] = "ZEPHYR",
			["series"] = "Doom Breaker",
			["r"] = 6,
			["role"] = "fighter",
			["element"] = "dark",
			["color"] = "#ffd66a",
			["art"] = "Zephyr",
			["row"] = 0,
			["awakeArt"] = "Zephyr",
			["awakeRow"] = 0,
			["normalKind"] = "melee",
			["interval"] = 1.3,
			["duration"] = 0.7,
			["hits"] = nil,
			["combatKit"] = nil,
			["specialKind"] = "ud1",
			["specialDuration"] = nil,
			["attackType"] = "SINGLE",
			["attackName"] = nil,
			["attackText"] = nil,
			["passive"] = nil,
			["passiveStats"] = nil,
			["passiveText"] = nil,
			["special"] = nil,
			["ultInfo"] = nil,
			["specialText"] = nil,
			["hits"] = {
				{ 0.35, 1.2 }
			},
			["combatKit"] = v_u_2,
			["specialDuration"] = v_u_2.duration
		}
		local v6 = v_u_2.skill
		p3.EffectDescriptions[v6] = "\224\184\157\224\185\136\224\184\178\224\184\161\224\184\183\224\184\173\224\184\173\224\184\177\224\184\170\224\184\153\224\184\181"
		v5.attackName = v6
		p3.EffectDescriptions["Every third attack becomes six punches and a lightning palm. 7 hits, 1400% ATK total."] = "\224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\185\128\224\184\155\224\185\135\224\184\153\224\184\171\224\184\161\224\184\177\224\184\148 6 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\165\224\184\176\224\184\157\224\185\136\224\184\178\224\184\161\224\184\183\224\184\173\224\184\170\224\184\178\224\184\162\224\184\159\224\185\137\224\184\178 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\163\224\184\167\224\184\161 1400% ATK"
		v5.attackText = "Every third attack becomes six punches and a lightning palm. 7 hits, 1400% ATK total."
		p3.EffectDescriptions["DRAGON HEART"] = "\224\184\171\224\184\177\224\184\167\224\185\131\224\184\136\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163"
		v5.passive = "DRAGON HEART"
		v5.passiveStats = {
			["spd"] = 0.18,
			["sp"] = 0.3,
			["crit"] = 0.15
		}
		p3.EffectDescriptions["+18% attack speed, +30% skill damage and +15% critical chance."] = "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +18% \224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\170\224\184\129\224\184\180\224\184\165 +30% \224\185\129\224\184\165\224\184\176\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +15%"
		v5.passiveText = "+18% attack speed, +30% skill damage and +15% critical chance."
		local v7 = v_u_2.ult
		p3.EffectDescriptions[v7] = "\224\184\165\224\184\161\224\184\171\224\184\178\224\184\162\224\185\131\224\184\136\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163"
		v5.special = v7
		p3.EffectDescriptions["SINGLE x4 / 2000% ATK"] = "\224\185\128\224\184\155\224\185\137\224\184\178\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167 4 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\163\224\184\167\224\184\161 2000% ATK"
		v5.ultInfo = "SINGLE x4 / 2000% ATK"
		p3.EffectDescriptions["Breathe black and gold fire at one enemy. Three pulses and a final blast deal 2000% ATK in total."] = "\224\184\158\224\185\136\224\184\153\224\185\132\224\184\159\224\184\151\224\184\173\224\184\135\224\184\148\224\184\179\224\185\131\224\184\170\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\171\224\184\153\224\184\182\224\185\136\224\184\135\224\184\149\224\184\177\224\184\167 3 \224\184\163\224\184\176\224\184\165\224\184\173\224\184\129 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\163\224\184\176\224\185\128\224\184\154\224\184\180\224\184\148\224\184\155\224\184\180\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162 \224\184\163\224\184\167\224\184\161 2000% ATK"
		v5.specialText = "Breathe black and gold fire at one enemy. Three pulses and a final blast deal 2000% ATK in total."
		v4.zephyr = v5
	end
end
return table.freeze(v1)
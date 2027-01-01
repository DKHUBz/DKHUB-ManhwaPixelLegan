-- Path : ReplicatedStorage.ManhwaPixel.EncounterBalance
local v_u_1 = {
	["RaidHpMultiplier"] = 1.3,
	["DungeonHpMultiplier"] = 1.3,
	["RaidTierHp"] = {
		[1] = 1,
		[3] = 1.15,
		[4] = 1.25
	},
	["DungeonHardHp"] = 1.3,
	["LateInfiniteHp"] = 1.15,
	["LateInfiniteWave"] = 150,
	["InfiniteScale"] = 0.9409
}
local v_u_2 = {
	{
		1,
		11.5,
		2200,
		13800
	},
	{
		11.8,
		23,
		14200,
		22000
	},
	{
		23.5,
		39.5,
		22500,
		32000
	}
}
local v_u_3 = {
	{
		40,
		47,
		32500,
		36500
	},
	{
		48,
		56,
		37000,
		41000
	},
	{
		57,
		72,
		41500,
		47500
	},
	{
		73,
		92,
		48000,
		55000
	}
}
v_u_1.StoryFinal = {
	{ 457000, 4100, 119000 },
	{ 1050000, 6200, 204000 },
	{ 2100000, 8400, 296000 },
	{ 3640000, 11400, 438000 }
}
local v_u_4 = require(script.Parent.World3Encounters)
function v_u_1.Story(p5, p6, p7) -- name: Story
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
	if p5 > 90 then
		return v_u_4.Story(p5, p6 or 1, p7 or 1)
	end
	local v8 = p5 > 45
	local v9 = (v8 and v_u_3 or v_u_2)[p6] or v_u_3[4]
	local v10 = v8 and (p5 - 46) / 19 or (p5 - 1) / 44
	local v11 = math.clamp(v10, 0, 1)
	local v12 = v9[1] + (v9[2] - v9[1]) * v11
	local v13 = (v9[3] + (v9[4] - v9[3]) * v11) / 100 + 0.5
	local v14 = math.floor(v13) * 100
	local v15 = 1 + (v12 - 1) * 0.9554499999999999
	local v16 = (v14 - 2200) * 0.9554499999999999 / 100 + 0.5
	local v17 = math.floor(v16) * 100 + 2200
	local v18 = 1 + 0.15 * ((p7 or 1) - 1)
	if p5 <= 65 then
		return v15 * v18, v17
	end
	local v19 = v_u_1.StoryFinal[p6] or v_u_1.StoryFinal[4]
	local v20 = (p5 - 65) / 25
	local v21 = math.clamp(v20, 0, 1)
	local v22 = v19[1] / 2184.0000000000005
	local v23 = v19[2] / 49.14000000000001
	local v24 = v15 * (v22 / v15) ^ v21
	local v25 = v15 * (v23 / v15) ^ v21
	local v26 = v17 * (v19[3] / v17) ^ v21 / 100
	local v27 = math.round(v26) * 100
	return v24 * v18, v27, v25 * v18
end
v_u_1.DungeonPower = 40000
v_u_1.DungeonHardPower = 65000
function v_u_1.Dungeon(p28) -- name: Dungeon
	local v29 = math.clamp(p28, 1, 20) - 1
	return (v29 * 0.72 + 5.5 + v29 * 0.087 * v29) * 0.975 * ((v29 / 19) ^ 1.4 * 0.58 + 1.08)
end
v_u_1.Elements = {
	["fire"] = {
		["hp"] = 467280,
		["atk"] = 492,
		["power"] = 31700
	},
	["water"] = {
		["hp"] = 311850,
		["atk"] = 527,
		["power"] = 33700
	},
	["nature"] = {
		["hp"] = 195030,
		["atk"] = 308,
		["power"] = 37200
	},
	["light"] = {
		["hp"] = 315810,
		["atk"] = 292,
		["power"] = 38700
	},
	["dark"] = {
		["hp"] = 320760,
		["atk"] = 252,
		["power"] = 40200
	}
}
for _, v30 in pairs(v_u_1.Elements) do
	local v31 = v30.hp * 1.18
	local v32 = math.round(v31) * 1.22
	v30.hp = math.round(v32)
	local v33 = v30.atk * 1.12
	local v34 = math.round(v33) * 1.12
	v30.atk = math.round(v34)
	local v35 = v30.power * 1.15 * 1.17 / 100
	v30.power = math.round(v35) * 100
end
v_u_1.SharedBossDR = 0.12
v_u_1.SharedBossAttack = 1.2
return v_u_1
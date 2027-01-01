-- Path : ReplicatedStorage.ManhwaPixel.ModeGemReward
local v_u_1 = {
	["story"] = true,
	["infinite"] = true,
	["lateInfinite"] = true,
	["dungeon"] = true,
	["dungeonHard"] = true,
	["element"] = true,
	["arena"] = true,
	["rush"] = true,
	["world"] = true,
	["guild"] = true,
	["wave"] = true
}
local v_u_2 = {
	["raidAbyss"] = 150,
	["raidNightmare"] = 110,
	["lateInfinite"] = 125,
	["dungeonHard"] = 115
}
return function(p3, p4)
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if p3 <= 0 then
		return 0
	end
	local v5 = 10000
	local v6 = 100
	if p4 == "guild" then
		v5 = 8550
	elseif p4 == "world" then
		v5 = 9000
	elseif p4 == "infinite" then
		v5 = 7500
	elseif p4 == "lateInfinite" then
		v5 = 7125
		v6 = 70
	elseif p4 == "raidNightmare" then
		v5 = 8000
		v6 = 80
	elseif p4 == "raidAbyss" then
		v5 = 5200
		v6 = 65
	elseif p4 == "dungeonHard" then
		v5 = 8000
		v6 = 75
	end
	local v7 = v_u_2[p4] or 100
	local v8 = (p3 * 85 * v5 * v6 * v7 + 5000000000) / 10000000000
	local v9 = math.floor(v8)
	local v10 = math.max(1, v9)
	if v_u_1[p4] then
		local v11 = v10 * 110 / 100
		v10 = math.round(v11)
	end
	if p4 == "dungeon" then
		local v12 = v10 * 110 / 100
		v10 = math.round(v12)
	end
	return v10
end
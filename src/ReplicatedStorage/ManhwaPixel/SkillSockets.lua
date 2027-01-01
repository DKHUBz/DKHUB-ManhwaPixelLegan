-- Path : ReplicatedStorage.ManhwaPixel.SkillSockets
local v_u_1 = require(script.Parent.HandSocketFrames)
local v_u_2 = require(script.Parent.SeasonArt).hands
local v_u_3 = require(script.Parent.RaidWeaponSockets)
local v4 = {}
local v_u_5 = {
	["MoriPrestige"] = {
		{ 94, 67 },
		{ 95, 45 },
		{ 93, 9 },
		{ 84, 9 },
		{ 8, 51 },
		{ 73, 25 },
		{ 94, 92 },
		{ 94, 90 }
	},
	["MoriAwakePrestige"] = {
		{ 92, 64 },
		{ 93, 52 },
		{ 93, 8 },
		{ 89, 14 },
		{ 30, 60 },
		{ 78, 27 },
		{ 92, 87 },
		{ 92, 90 }
	}
}
local v_u_6 = {
	["MoriPrestige"] = {
		[13] = { 89, 92 },
		[14] = { 94, 39 }
	},
	["MoriAwakePrestige"] = {
		[13] = { 89, 94 },
		[14] = { 92, 42 }
	}
}
local v_u_7 = {
	{ 20, 42 },
	{ 32, 40 },
	{ 49, 39 },
	{ 31, 41 }
}
function v4.Point(p8, p9) -- name: Point
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_7, (copy) v_u_5, (copy) v_u_6
	if not (p8 and p8.x) then
		return nil
	end
	local v10 = p8.data
	if p9 == "body" then
		return p8.x, p8.y - (v10.boss and 110 or 72)
	end
	local v11 = p8.sprite
	local v12
	if v11 then
		v12 = v_u_1[v11.art] or v_u_2[v11.art]
	else
		v12 = v11
	end
	if v12 then
		v12 = v12[v11.index]
	end
	if v11 and v11.meta.hand then
		v12 = v11.meta.hand
	end
	local v13
	if v11 then
		v13 = v_u_3[v11.art]
	else
		v13 = v11
	end
	if v13 and (p9 == "weapon" or p9 == "mouth") then
		v12 = v13[v11.index] or v12
	end
	if p9 == "mouth" and (v11 and (v11.art == "BossesAnimated" and v11.index >= 13)) then
		v12 = v_u_7[v11.index - 12]
	end
	if v11 and v_u_5[v11.art] then
		if p9 == "staffTip" then
			v12 = v_u_5[v11.art][v11.index - 8] or v12
		elseif p9 == "foot" then
			v12 = v_u_6[v11.art][v11.index] or v12
		end
	end
	if not v12 then
		return p8.x + (v10.side == 2 and -20 or 20), p8.y - (v10.boss and 100 or 70), false
	end
	local v14 = v11.meta
	local v15 = (v14.w * v12[1] / 100 - v14.px) * v11.factor
	local v16 = (v14.h * v12[2] / 100 - v14.py) * v11.factor
	if v11.flip then
		v15 = -v15
	end
	return p8.x + v15, p8.y + v16, true
end
return v4
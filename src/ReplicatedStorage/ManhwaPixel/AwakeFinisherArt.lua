-- Path : ReplicatedStorage.ManhwaPixel.AwakeFinisherArt
local v_u_1 = require(script.Parent.AwakePowerArt)
local v_u_2 = require(script.Parent.RosterEightVisuals)
local v_u_3 = require(script.Parent.GameData)
local v4 = {}
local v_u_5 = {
	"rbxassetid://138456034194998",
	"rbxassetid://86305828853241",
	"rbxassetid://114391767694706",
	"rbxassetid://82802529207343",
	"rbxassetid://126748931749442",
	"rbxassetid://74661857403542"
}
local v_u_6 = {
	["gongja"] = 2,
	["lloyd"] = 3
}
function v4.Asset(p7, p8) -- name: Asset
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (copy) v_u_1, (copy) v_u_5
	if v_u_2.Row[p7] then
		return v_u_3.Assets.RosterEightFinish
	end
	if p8 then
		p8 = v_u_6[p7]
	end
	local v9
	if p8 then
		v9 = 6
	else
		local v10 = v_u_1.Index[p7]
		if v10 then
			local v11 = v10 / 4
			v9 = math.ceil(v11)
			local _ = (v10 - 1) % 4
		else
			v9 = nil
		end
	end
	if v9 then
		v9 = v_u_5[v9]
	end
	return v9
end
function v4.Frame(p12, p13, p14, p15, p16) -- name: Frame
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (copy) v_u_1, (copy) v_u_5
	if v_u_2.Row[p13] then
		local v17 = v_u_2.Frame
		local v18 = v_u_3.Assets.RosterEightFinish
		local v19 = math.floor(p14)
		return v17(p12, v18, p13, math.clamp(v19, 0, 3), p15)
	end
	if p16 then
		p16 = v_u_6[p13]
	end
	local v20
	if p16 then
		v20 = 6
	else
		local v21 = v_u_1.Index[p13]
		if v21 then
			local v22 = v21 / 4
			v20 = math.ceil(v22)
			p16 = (v21 - 1) % 4
		else
			v20 = nil
			p16 = nil
		end
	end
	if not v20 then
		return false
	end
	local v23 = math.floor(p14)
	local v24 = math.clamp(v23, 0, 3)
	p12.Image = v_u_5[v20]
	p12.ImageRectOffset = Vector2.new((v24 + (p15 and 1 or 0)) * 256, p16 * 256)
	p12.ImageRectSize = Vector2.new(p15 and -256 or 256, 256)
	return true
end
return v4
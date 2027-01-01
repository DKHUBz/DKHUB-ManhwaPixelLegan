-- Path : ReplicatedStorage.ManhwaPixel.RoseAura
local v_u_1 = {
	["asset"] = "rbxassetid://109790635281279"
}
local v_u_2 = require(script.Parent.SkillSockets)
local function v_u_22(p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14) -- name: plane
	-- upvalues: (copy) v_u_1
	if p3.Image ~= v_u_1.asset then
		p3.Image = v_u_1.asset
	end
	p3.ImageRectOffset = Vector2.new(p4 + (p8 < 0 and p6 and p6 or 0), p5)
	p3.ImageRectSize = Vector2.new(p8 * p6, p7)
	local v15 = p6 * p11
	local v16 = math.round(v15)
	local v17 = p7 * p11
	local v18 = math.round(v17)
	p3.Size = UDim2.fromOffset(v16, v18)
	local v19 = UDim2.fromOffset
	local v20 = math.round(p9)
	local v21 = p10 + v18 * (p3.AnchorPoint.Y - 0.5)
	p3.Position = v19(v20, (math.round(v21)))
	p3.Rotation = 0
	p3.ImageTransparency = p12
	p3.ZIndex = p13
	p3.Visible = p14
end
function v_u_1.Draw(p23, p24, p25, p26, p27, p28) -- name: Draw
	-- upvalues: (copy) v_u_22, (copy) v_u_2
	local v29 = p26.bodyHeight or 132
	local v30 = p26.x
	local v31 = p26.y
	local v32 = p25.side == 2 and -1 or 1
	local v33 = p26.frame.ZIndex
	local v34 = p26.frame.Visible
	local v35 = p25.pose == "special" and true or p26.ascentPose ~= nil
	local v36 = v35 and 0.44 or (p25.pose == "attack" and 0.34 or 0)
	local v37 = p23:Petals(p25)
	local v38 = p27 + ((p25.slot or 1) - 1) * 0.31 + (v32 < 0 and 0.5 or 0)
	local v39 = v38 * 16
	local v40 = math.floor(v39) % 32
	local v41 = v40 % 8 * 128
	local v42 = v40 / 8
	local v43 = math.floor(v42) * 256
	local v44 = v38 * 3.141592653589793 * 2
	local v45 = math.cos(v44)
	v37.far.Visible = false
	if p28 == "yuri" then
		local v46 = v29 / 86
		local v47 = v30 - v32 * v46 * 6
		local v48 = v_u_22
		local v49 = v31 - v46 * 49
		local v50 = v45 * 0.04 + 0.24
		v48(p24, v41, v43, 128, 112, v32, v47, v49, v46, math.max(v36, v50), v33 - 1, v34)
		local v51 = v_u_22
		local v52 = v37.near
		local v53 = v43 + 112
		local v54 = v31 - v46 * 17
		local v55 = v45 * 0.035 + 0.3
		v51(v52, v41, v53, 128, 42, v32, v47, v54, v46, math.max(v36, v55), v33 + 1, v34)
		v37.rear.Visible = false
	else
		local v56 = v29 / 73
		local v57 = v_u_22
		local v58 = v43 + 154
		local v59 = v30 - v32 * v56 * 3
		local v60 = v31 - v56 * 39
		local v61 = v45 * 0.04 + 0.18
		v57(p24, v41, v58, 96, 102, v32, v59, v60, v56, math.max(v36, v61), v33 - 1, v34)
		local v62 = v_u_22
		local v63 = v37.near
		local v64 = v41 + 96
		local v65 = v43 + 194
		local v66 = v30 - v32 * v56 * 26
		local v67 = v31 - v56 * 34
		local v68 = 0.16 - v45 * 0.03
		v62(v63, v64, v65, 32, 62, v32, v66, v67, v56, math.max(v36, v68), v33 + 1, v34)
		if v34 and (p25.pose == "idle" and not v35) then
			local v69, v70, v71 = v_u_2.Point(p26, "hand")
			if v71 and (v69 and v70) then
				local v72 = v38 * 24
				local v73 = math.floor(v72) % 32
				local v74 = v56 * 0.83
				local v75 = v_u_22
				local v76 = v37.rear
				local v77 = v73 % 8 * 128 + 96
				local v78 = v73 / 8
				v75(v76, v77, math.floor(v78) * 256 + 154, 32, 40, v32, v69 + v32 * v74 * 8, v70 - v74 * 10, v74, 0.065, v33 + 1, true)
				return
			end
		end
		v37.rear.Visible = false
	end
end
return v_u_1
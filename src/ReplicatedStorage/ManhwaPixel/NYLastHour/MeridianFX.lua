-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.MeridianFX
local v_u_1 = {}
local v_u_2 = {
	"rbxassetid://101670806317305",
	"rbxassetid://97536387589429",
	"rbxassetid://123857449572092",
	"rbxassetid://136508310055572",
	"rbxassetid://101140975717530"
}
local v_u_3 = {
	["bossNormal"] = { 1, 19 },
	["bossSeal"] = { 2, 21 },
	["bossUlt"] = { 3, 36 },
	["meridianCrown"] = { 1, 1 }
}
function v_u_1.pages(p4) -- name: pages
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v5 = v_u_3[p4]
	if v5 then
		return p4 == "bossUlt" and { v_u_2[3], v_u_2[4], v_u_2[5] } or { v_u_2[v5[1]] }
	else
		return nil
	end
end
function v_u_1.frame(p6, p7, p8) -- name: frame
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v9 = v_u_3[p7]
	if not v9 then
		return false
	end
	local v10 = p8 * 15
	local v11 = math.floor(v10)
	local v12 = v9[2] - 1
	local v13 = math.clamp(v11, 0, v12)
	local v14 = v9[1]
	local v15 = 200
	local v16 = 200
	local v17 = 5
	if p7 == "bossUlt" then
		local v18 = v13 / 12
		v14 = v14 + math.floor(v18)
		v13 = v13 % 12
		v15 = 336
		v16 = 252
		v17 = 3
	elseif p7 == "meridianCrown" then
		v13 = 20
	end
	local v19 = v_u_2[v14]
	if p6.Image ~= v19 then
		p6.Image = v19
	end
	p6.ImageRectSize = Vector2.new(v15, v16)
	local v20 = Vector2.new
	local v21 = v13 % v17 * (v15 + 4) + 2
	local v22 = v13 / v17
	p6.ImageRectOffset = v20(v21, math.floor(v22) * (v16 + 4) + 2)
	p6.ResampleMode = Enum.ResamplerMode.Pixelated
	return true
end
function v_u_1.hide(p23) -- name: hide
	if p23.crown then
		p23.crown.Visible = false
	end
	if p23.trails then
		for _, v24 in pairs(p23.trails) do
			v24.Visible = false
		end
	end
end
function v_u_1.clear(p25) -- name: clear
	if p25.crown then
		p25.crown:Destroy()
		p25.crown = nil
	end
	if p25.trails then
		for _, v26 in pairs(p25.trails) do
			v26:Destroy()
		end
		p25.trails = nil
	end
end
function v_u_1.lock(p27, p28, p29) -- name: lock
	if p28.kind == "chime" or p28.kind == "seal" then
		local v30 = 0
		local v31 = 0
		local v32 = 0
		for _, v33 in ipairs(p27.packet.units) do
			if v33.side ~= 1 or (v33.hp <= 0 or v33.summoned) then
				continue
			end
			local v34, v35 = p29(p27, v33.id)
			v30 = v30 + v34
			v31 = v31 + v35
			v32 = v32 + 1
		end
		if v32 > 0 then
			p28.groupX = v30 / v32
			p28.groupY = v31 / v32
		else
			local v36, v37 = p29(p27, p28.target)
			p28.groupX = v36
			p28.groupY = v37
		end
		if p28.kind == "seal" then
			p28.sealStart = os.clock() - 0.37
		end
	end
end
function v_u_1.elapsed(p38, p39) -- name: elapsed
	if p38.sealStart then
		return os.clock() - p38.sealStart
	else
		return p39 - p38.at
	end
end
function v_u_1.fist(p40, p41, p42, p43, p44, p45) -- name: fist
	if p40.kind == "punch" then
		local v46 = p42 == 1 and 0.17 or 0.51
		local v47 = p42 == 1 and 0.38 or 0.76
		local v48 = v46 + 0.07
		local v49 = v47 + 0.18
		local v50 = (p43 - v46) / (v48 - v46)
		local v51 = math.clamp(v50, 0, 1)
		local v52 = v51 * v51 * (3 - 2 * v51)
		local v53 = (p43 - v47) / (v49 - v47)
		local v54 = math.clamp(v53, 0, 1)
		local v55 = v52 * (1 - v54 * v54 * (3 - 2 * v54))
		for v56 = 1, 4 do
			local v57 = (p42 - 1) * 4 + v56
			local v58 = p40.trails
			if v58 then
				v58 = p40.trails[v57]
			end
			if v55 > 0.01 and v46 + v56 * 0.024 < p43 then
				if not v58 then
					p40.trails = p40.trails or {}
					local v59 = p41.frame
					local v60 = "FistTrail" .. v57
					v58 = Instance.new("ImageLabel")
					v58.Name = v60
					v58.BackgroundTransparency = 1
					v58.AnchorPoint = Vector2.new(0.5, 0.5)
					v58.ResampleMode = Enum.ResamplerMode.Pixelated
					v58.ZIndex = 3
					v58.Visible = false
					v58.Parent = v59
					v58.Image = p44.Image
					v58.ImageRectSize = p44.ImageRectSize
					v58.ImageRectOffset = p44.ImageRectOffset
					v58.ImageColor3 = p42 == 1 and Color3.fromRGB(255, 191, 98) or Color3.fromRGB(255, 98, 83)
					p40.trails[v57] = v58
				end
				local v61, v62, v63, v64, v65 = p45(p43 - v56 * 0.024)
				local v66 = 1 - v56 * 0.046
				local v67 = v64 * v66
				local v68 = v65 * v66
				v58.Position = UDim2.fromOffset(math.round(v61), (math.round(v62)))
				v58.Size = UDim2.fromOffset(math.round(v67), (math.round(v68)))
				v58.Rotation = v63
				v58.ImageTransparency = 1 - v55 * (0.4 - v56 * 0.072)
				v58.Visible = true
			else
				if not v58 then
					continue
				end
				v58.Visible = false
			end
		end
	end
end
function v_u_1.draw(p69, p70, p71, p72, p73) -- name: draw
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	if not v_u_3[p70.key] then
		return false
	end
	if not p70.sprite then
		local v74 = p69.effects
		local v75 = "LastHour_" .. p70.key
		local v76 = Instance.new("ImageLabel")
		v76.Name = v75
		v76.BackgroundTransparency = 1
		v76.AnchorPoint = Vector2.new(0.5, 0.5)
		v76.ResampleMode = Enum.ResamplerMode.Pixelated
		v76.ZIndex = 103
		v76.Visible = false
		v76.Parent = v74
		p70.sprite = v76
	end
	local v77 = p70.kind == "punch" and 406 or 501
	if p70.groupX then
		p72 = p70.groupX
		p73 = p70.groupY
	end
	if p70.kind == "chime" then
		local v78 = p69.views[p70.id]
		if v78 and v78.x then
			if not p70.crown then
				local v79 = p69.ground
				local v80 = Instance.new("ImageLabel")
				v80.Name = "MeridianClockCrown"
				v80.BackgroundTransparency = 1
				v80.AnchorPoint = Vector2.new(0.5, 0.5)
				v80.ResampleMode = Enum.ResamplerMode.Pixelated
				v80.ZIndex = 8
				v80.Visible = false
				v80.Parent = v79
				p70.crown = v80
				v_u_1.frame(p70.crown, "meridianCrown", 0)
			end
			local v81 = (p71 - 0) / 0.34
			local v82 = math.clamp(v81, 0, 1)
			local v83 = v82 * v82 * (3 - 2 * v82)
			local v84 = (p71 - 1.25) / 0.6200000000000001
			local v85 = math.clamp(v84, 0, 1)
			local v86 = v83 * (1 - v85 * v85 * (3 - 2 * v85))
			local v87 = 334 * (0.69 + 0.31 * v86)
			local v88 = p70.crown
			local v89 = v78.x
			local v90 = v78.y - 121
			v88.Position = UDim2.fromOffset(math.round(v89), (math.round(v90)))
			v88.Size = UDim2.fromOffset(math.round(v87), (math.round(v87)))
			local v91 = p70.crown
			local v92 = p71 * 32
			local v93 = (p71 - 0.86) / 0.39
			local v94 = math.clamp(v93, 0, 1)
			local v95 = v92 + v94 * v94 * (3 - 2 * v94) * 36
			v91.Rotation = math.floor(v95)
			p70.crown.ImageTransparency = 1 - 0.91 * v86
			p70.crown.Visible = v86 > 0.001
		end
		local v96 = p70.sprite
		local v97 = p73 - 23
		v96.Position = UDim2.fromOffset(math.round(p72), (math.round(v97)))
		v96.Size = UDim2.fromOffset(742, 557)
	else
		local v98 = p70.sprite
		v98.Position = UDim2.fromOffset(math.round(p72), (math.round(p73)))
		v98.Size = UDim2.fromOffset(math.round(v77), (math.round(v77)))
	end
	p70.sprite.Visible = v_u_1.frame(p70.sprite, p70.key, p71)
	return true
end
return v_u_1
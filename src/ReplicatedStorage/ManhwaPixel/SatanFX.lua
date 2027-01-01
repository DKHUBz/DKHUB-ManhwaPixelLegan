-- Path : ReplicatedStorage.ManhwaPixel.SatanFX
local v_u_1 = require(script.Parent.SatanAtlas)
local v2 = {
	["sound"] = v_u_1.Sound,
	["starts"] = {
		0,
		0,
		1.5,
		6.75,
		14
	},
	["gain"] = {
		0.14,
		0.14,
		0.18,
		0.18,
		0.07
	},
	["pages"] = v_u_1.Pages
}
local v_u_3 = {
	v_u_1.idle,
	v_u_1.A,
	v_u_1.B,
	v_u_1.Skill,
	v_u_1.Ult
}
local v_u_4 = {
	0,
	0,
	532,
	512,
	445,
	0,
	66,
	373,
	342,
	0
}
local v_u_5 = math.round
local function v_u_13(p6, p7, p8, p9, p10, p11) -- name: put
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v12 = v_u_1.Pages[p7[1]] or v_u_1.Art
	if p6.Image ~= v12 then
		p6.Image = v12
	end
	p6.ImageRectOffset = Vector2.new(p10 and p7[2] + p7[4] or p7[2], p7[3])
	p6.ImageRectSize = Vector2.new(p10 and -p7[4] or p7[4], p7[5])
	p6.Position = UDim2.fromOffset(v_u_5(p8 + (p10 and -1 or 1) * (p7[6] + p7[8] * 0.5 - 197) * p11), (v_u_5(p9 + (p7[7] + p7[9] * 0.5 - 341) * p11)))
	p6.Size = UDim2.fromOffset(v_u_5(p7[8] * p11), (v_u_5(p7[9] * p11)))
	p6.Visible = true
end
function v2.Actor(p14, p15) -- name: Actor
	-- upvalues: (copy) v_u_13
	if not p14.kingFrame then
		local v16 = p14.image
		v16.AnchorPoint = Vector2.new(0.5, 0.5)
		v16.ResampleMode = Enum.ResamplerMode.Pixelated
		v16.ScaleType = Enum.ScaleType.Stretch
		v_u_13(v16, {
			0,
			0,
			0,
			512,
			512,
			104,
			166,
			186,
			186
		}, 85, 180, p15.side == 2, 1)
		p14.bodyHeight = 154
		p14.kingFrame = "poster"
	end
end
function v2.Portrait(p_u_17, p18, p19) -- name: Portrait
	-- upvalues: (copy) v_u_1, (copy) v_u_13, (copy) v_u_4
	local v_u_20 = p_u_17:GetAttribute("BoxSize")
	local v21 = p_u_17:GetAttribute("PortraitCrop")
	if v_u_20 then
		p_u_17.Position = UDim2.fromOffset(p_u_17:GetAttribute("BoxX"), p_u_17:GetAttribute("BoxY"))
		p_u_17.Size = UDim2.fromOffset(v_u_20, v_u_20)
	end
	p_u_17:SetAttribute("SpriteFrame", nil)
	p_u_17:SetAttribute("PortraitArt", "Satan")
	p_u_17:SetAttribute("PortraitMode", v21 and "bust" or "full")
	p_u_17.Image = v_u_1.Art
	p_u_17.ImageRectOffset = Vector2.new(v21 and 512 or 0, 0)
	p_u_17.ImageRectSize = Vector2.new(512, 512)
	if p18 and (v_u_20 and not v21) then
		local v_u_22 = p19(p_u_17.Parent, "SatanShowcase", p_u_17.ZIndex)
		p_u_17.ZIndex = p_u_17.ZIndex + 1
		local v_u_23 = p_u_17.Destroying:Once(function()
			-- upvalues: (copy) v_u_22
			v_u_22:Destroy()
		end)
		local v_u_24 = p_u_17.Position.X.Offset + v_u_20 * 0.5
		local v_u_25 = p_u_17.Position.Y.Offset + v_u_20 * 0.94
		local v_u_26 = p19(v_u_22, "NextPage", 1)
		v_u_26.Size = UDim2.fromOffset(1, 1)
		v_u_26.ImageTransparency = 0.99
		v_u_26.Visible = true
		v_u_13(v_u_22, v_u_4, v_u_24, v_u_25, false, v_u_20 / 184)
		task.spawn(function()
			-- upvalues: (copy) p_u_17, (copy) v_u_22, (ref) v_u_1, (copy) v_u_26, (ref) v_u_13, (copy) v_u_24, (copy) v_u_25, (copy) v_u_20, (copy) v_u_23
			local v27 = os.clock()
			while p_u_17.Parent and (v_u_22.Parent and p_u_17:GetAttribute("PortraitArt") == "Satan") do
				local v28 = (os.clock() - v27) % 8 * 12
				local v29 = math.floor(v28) + 1
				local v30 = v_u_1.halo.halo[v29]
				local v31 = v_u_1.Pages[v30[1]]
				if v_u_22.Image == v31 or v_u_26.Image == v31 and v_u_26.IsLoaded then
					v_u_13(v_u_22, v30, v_u_24, v_u_25, false, v_u_20 / 184)
					v_u_26.Image = v_u_1.Pages[v_u_1.halo.halo[(v29 + 4) % 96 + 1][1]]
				elseif v_u_26.Image ~= v31 then
					v_u_26.Image = v31
				end
				v_u_22.Visible = p_u_17.Visible
				task.wait(0.041666666666666664)
			end
			v_u_23:Disconnect()
			v_u_22:Destroy()
		end)
	end
	return p_u_17
end
function v2.warm(p32, p33, p34, p35) -- name: warm
	-- upvalues: (copy) v_u_1
	if p33.streamFx ~= p34 then
		p33.streamFx = p34
		for v36, v37 in ipairs(v_u_1.Pages) do
			if p34 or v36 >= 8 and v36 <= 19 then
				if p33.pins[v37] then
					continue
				end
				local v38 = p35(p32.ground, "SatanPage" .. v36, 1)
				v38.Size = UDim2.fromOffset(1, 1)
				v38.Position = UDim2.fromOffset(2, 2)
				v38.ImageTransparency = 0.99
				v38.ImageRectSize = Vector2.new(64, 64)
				v38.Image = v37
				v38.Visible = true
				p33.pins[v37] = v38
			else
				if not p33.pins[v37] then
					continue
				end
				p33.pins[v37]:Destroy()
				p33.pins[v37] = nil
			end
		end
	end
end
function v2.pose(p39, p40, p41, p42, p43, p44, p45) -- name: pose
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_13, (copy) v_u_4
	local v46 = v_u_3[p42]
	local v47
	if p42 == 0 then
		local v48 = p43 % 4 * 10
		v47 = math.floor(v48) + 1
	else
		local v49 = #v46.body
		local v50 = p43 * 20 + 0.00001
		local v51 = math.floor(v50) + 1
		v47 = math.min(v49, v51)
	end
	local v52 = v46.body[v47]
	if p41.kingFrame ~= v52 and p40.pins[v_u_1.Pages[v52[1]]].IsLoaded then
		v_u_13(p41.image, v52, 85, 180, p45, 1)
		p41.kingFrame = v52
	end
	if p44 then
		local v53 = v_u_1.halo.halo
		local v54 = p39.clock % 8 * 12
		local v55 = v53[math.floor(v54) + 1]
		if p40.pins[v_u_1.Pages[v55[1]]].IsLoaded then
			p40.auraFrame = v55
		end
		local v56 = p41.kingFrame
		local v57 = type(v56) ~= "table" and 0 or p41.kingFrame[10]
		local v58 = v_u_13
		local v59 = p40.halo
		local v60 = p40.auraFrame or v_u_4
		local v61 = p41.x
		if p45 then
			v57 = -v57 or v57
		end
		v58(v59, v60, v61 + v57, p41.y, p45, 1)
	else
		p40.halo.Visible = false
	end
	local v62 = v46.fx
	if v62 then
		v62 = v46.fx[v47]
	end
	return v62
end
local v63 = NumberSequenceKeypoint.new
local v_u_64 = NumberSequence.new({
	v63(0, 1),
	v63(0.07, 0.4),
	v63(0.17, 0),
	v63(1, 0)
})
local v_u_65 = NumberSequence.new({ v63(0, 0), v63(0.91, 0), v63(1, 1) })
local v_u_66 = NumberSequence.new({
	v63(0, 1),
	v63(0.07, 0.4),
	v63(0.17, 0),
	v63(0.91, 0),
	v63(1, 1)
})
local v_u_67 = NumberSequence.new({
	v63(0, 1),
	v63(0.3, 0.56),
	v63(0.68, 0.08),
	v63(1, 0)
})
function v2.stationary(p68, p69, p70, p71, p72, p73) -- name: stationary
	-- upvalues: (copy) v_u_66, (copy) v_u_64, (copy) v_u_65, (copy) v_u_5, (copy) v_u_13, (copy) v_u_67
	local v74 = p73[7] <= 1
	local v75 = p73[7] + p73[9] >= 431
	local v76 = v74 and (v75 and v_u_66 or v_u_64) or (v75 and v_u_65 or nil)
	if p70.j ~= 4 or p71 >= 2.3 and p71 < 3.45 then
		for _, v77 in ipairs(p68.fx) do
			local v78 = v77:FindFirstChild("FieldEdge")
			if v76 then
				if not v78 then
					v78 = Instance.new("UIGradient")
					v78.Name = "FieldEdge"
					v78.Rotation = 90
					v78.Parent = v77
				end
				if v78.Transparency ~= v76 then
					v78.Transparency = v76
				end
				v78.Enabled = true
			else
				if not v78 then
					continue
				end
				v78.Enabled = false
			end
		end
		return false
	end
	local v79 = p69.x
	local v80 = p69.y
	if p71 >= 3.45 then
		v79 = p70.tx - (p72 and -356 or 356)
		v80 = p70.ty + 76
	end
	local v81 = p68.fx[1]
	local v82 = p68.fx[2]
	v81.Rotation = 0
	p68.fx[3].Visible = false
	if p71 >= 4.68 and v74 then
		local v83 = v_u_5(p73[5] * 0.24)
		local v84 = math.max(1, v83)
		local v85 = v_u_5(v84 * p73[9] / p73[5])
		v82.Rotation = 0
		v_u_13(v82, {
			p73[1],
			p73[2],
			p73[3],
			p73[4],
			v84,
			p73[6],
			p73[7] - 205,
			p73[8],
			v85 + 205 + 1
		}, v79, v80, p72, 1)
		v_u_13(v81, {
			p73[1],
			p73[2],
			p73[3] + v84,
			p73[4],
			p73[5] - v84,
			p73[6],
			p73[7] + v85,
			p73[8],
			p73[9] - v85
		}, v79, v80, p72, 1)
		local v86 = v_u_67
		local v87 = v82:FindFirstChild("FieldEdge")
		if v86 then
			if not v87 then
				v87 = Instance.new("UIGradient")
				v87.Name = "FieldEdge"
				v87.Rotation = 90
				v87.Parent = v82
			end
			if v87.Transparency ~= v86 then
				v87.Transparency = v86
			end
			v87.Enabled = true
		elseif v87 then
			v87.Enabled = false
		end
		local v88 = v75 and v_u_65 or nil
		local v89 = v81:FindFirstChild("FieldEdge")
		if v88 then
			if not v89 then
				v89 = Instance.new("UIGradient")
				v89.Name = "FieldEdge"
				v89.Rotation = 90
				v89.Parent = v81
			end
			if v89.Transparency ~= v88 then
				v89.Transparency = v88
			end
			v89.Enabled = true
		elseif v89 then
			v89.Enabled = false
		end
	else
		v_u_13(v81, p73, v79, v80, p72, 1)
		local v90 = v81:FindFirstChild("FieldEdge")
		if v76 then
			if not v90 then
				v90 = Instance.new("UIGradient")
				v90.Name = "FieldEdge"
				v90.Rotation = 90
				v90.Parent = v81
			end
			if v90.Transparency ~= v76 then
				v90.Transparency = v76
			end
			v90.Enabled = true
		elseif v90 then
			v90.Enabled = false
		end
		v82.Visible = false
	end
	return true
end
return table.freeze(v2)
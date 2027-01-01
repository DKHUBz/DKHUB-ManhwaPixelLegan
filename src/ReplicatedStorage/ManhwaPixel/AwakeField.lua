-- Path : ReplicatedStorage.ManhwaPixel.AwakeField
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.AwakePowerArt)
local v_u_3 = require(script.Parent.AwakeFinisherArt)
local v_u_4 = require(script.Parent.AwakeFieldFrames)
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_6 = { "rbxassetid://111410788302863", "rbxassetid://98508688308062" }
function v_u_5.new(p7) -- name: new
	-- upvalues: (copy) v_u_5
	local v8 = v_u_5
	return setmetatable({
		["parent"] = p7,
		["active"] = {},
		["pool"] = {}
	}, v8)
end
function v_u_5.Hide(p9, p10) -- name: Hide
	local v11 = p9.active[p10]
	if v11 then
		v11.rear.Visible = false
		v11.far.Visible = false
		v11.near.Visible = false
		p9.active[p10] = nil
		local v12 = p9.pool
		table.insert(v12, v11)
	end
end
function v_u_5.Petals(p13, p14) -- name: Petals
	local v15 = p13.active[p14.id]
	if not v15 then
		v15 = table.remove(p13.pool)
		if not v15 then
			v15 = {}
			local v16 = p13.parent
			local v17 = Instance.new("ImageLabel")
			v17.Name = "AwakePowerField"
			v17.BackgroundTransparency = 1
			v17.AnchorPoint = Vector2.new(0.5, 1)
			v17.ResampleMode = Enum.ResamplerMode.Pixelated
			v17.Visible = false
			v17.Parent = v16
			v15.rear = v17
			local v18 = p13.parent
			local v19 = Instance.new("ImageLabel")
			v19.Name = "AwakeRearMotes"
			v19.BackgroundTransparency = 1
			v19.AnchorPoint = Vector2.new(0.5, 1)
			v19.ResampleMode = Enum.ResamplerMode.Pixelated
			v19.Visible = false
			v19.Parent = v18
			v15.far = v19
			local v20 = p13.parent
			local v21 = Instance.new("ImageLabel")
			v21.Name = "AwakeFrontMotes"
			v21.BackgroundTransparency = 1
			v21.AnchorPoint = Vector2.new(0.5, 1)
			v21.ResampleMode = Enum.ResamplerMode.Pixelated
			v21.Visible = false
			v21.Parent = v20
			v15.near = v21
		end
		p13.active[p14.id] = v15
		v15.extra = nil
	end
	if v15.extra ~= "petals" then
		v15.far:SetAttribute("Owner", p14.id)
		v15.near:SetAttribute("Owner", p14.id)
		v15.index = nil
		v15.extra = "petals"
		v15.rear.Visible = false
	end
	return v15
end
function v_u_5.DrawEmbers(p22, p23, p24, p25, p26) -- name: DrawEmbers
	-- upvalues: (copy) v_u_1
	local v27 = v_u_1.Assets.RosterEightAuras
	if v27 then
		local v28 = p22.active[p23.id]
		if not v28 then
			v28 = table.remove(p22.pool)
			if not v28 then
				v28 = {}
				local v29 = p22.parent
				local v30 = Instance.new("ImageLabel")
				v30.Name = "AwakePowerField"
				v30.BackgroundTransparency = 1
				v30.AnchorPoint = Vector2.new(0.5, 1)
				v30.ResampleMode = Enum.ResamplerMode.Pixelated
				v30.Visible = false
				v30.Parent = v29
				v28.rear = v30
				local v31 = p22.parent
				local v32 = Instance.new("ImageLabel")
				v32.Name = "AwakeRearMotes"
				v32.BackgroundTransparency = 1
				v32.AnchorPoint = Vector2.new(0.5, 1)
				v32.ResampleMode = Enum.ResamplerMode.Pixelated
				v32.Visible = false
				v32.Parent = v31
				v28.far = v32
				local v33 = p22.parent
				local v34 = Instance.new("ImageLabel")
				v34.Name = "AwakeFrontMotes"
				v34.BackgroundTransparency = 1
				v34.AnchorPoint = Vector2.new(0.5, 1)
				v34.ResampleMode = Enum.ResamplerMode.Pixelated
				v34.Visible = false
				v34.Parent = v33
				v28.near = v34
			end
			v28.extra = nil
			p22.active[p23.id] = v28
		end
		local v35 = p25 - 1
		local v36 = p23.side == 2 and -1 or 1
		local v37 = (p23.key or p23.copiedKey) == "irene"
		if v28.extra ~= p25 or (v28.mirror ~= v36 or v28.dual ~= v37) then
			v28.dual = v37
			v28.index = nil
			v28.extra = p25
			v28.mirror = v36
			v28.rear.Visible = false
			for v38, v39 in ipairs({ v28.far, v28.near }) do
				local v40 = v37 and v38 == 1 and 3 or v35
				local v41 = v38 == 1 and 0 or 128
				v39.Image = v27
				v39:SetAttribute("Owner", p23.id)
				local v42 = Vector2.new
				local v43 = v40 % 4 * 256 + v41 + (v36 == -1 and 128 or 0)
				local v44 = v40 / 4
				v39.ImageRectOffset = v42(v43, math.floor(v44) * 256)
				v39.ImageRectSize = Vector2.new(v36 * 128, 256)
			end
		end
		local v45 = p24.bodyHeight or 132
		for v46 = 1, 2 do
			local v47 = v46 == 1 and v28.far or v28.near
			local v48 = v46 == 1 and -1 or 1
			local v49 = (p26 * (0.57 + p25 % 3 * 0.052) + (p23.slot or 0) * 0.17 + p25 * 0.19 + v46 * 0.48) % 1
			local v50 = v49 * 2 * 3.141592653589793
			local v51 = math.sin(v50)
			local v52 = p23.pose == "special" and 1 or 0
			local v53 = v45 * (v51 * 0.08 + 1.24 + 0.14 * v52)
			v47.Size = UDim2.fromOffset(v53 * (v51 * 0.027 + 0.48), v53)
			local v54 = UDim2.fromOffset
			local v55 = p24.x + v36 * v48 * v45 * (v51 * 0.035 + 0.34)
			local v56 = p24.y
			local v57 = v49 * 2 * 3.141592653589793
			v47.Position = v54(v55, v56 + v45 * (math.cos(v57) * 0.021 + 0.047))
			v47.Rotation = v36 * v48 * (v51 * 3.6 + 2)
			v47.ImageTransparency = v51 * 0.04 + 0.12 - 0.06 * v52
			v47.ZIndex = p24.frame.ZIndex + (v46 == 1 and -2 or 1)
			v47.Visible = p24.frame.Visible
		end
	end
end
function v_u_5.Draw(p58, p59, p60, p61, p62) -- name: Draw
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_2, (copy) v_u_3
	local v63 = p58.active[p59.id]
	if not v63 then
		v63 = table.remove(p58.pool)
		if not v63 then
			v63 = {}
			local v64 = p58.parent
			local v65 = Instance.new("ImageLabel")
			v65.Name = "AwakePowerField"
			v65.BackgroundTransparency = 1
			v65.AnchorPoint = Vector2.new(0.5, 1)
			v65.ResampleMode = Enum.ResamplerMode.Pixelated
			v65.Visible = false
			v65.Parent = v64
			v63.rear = v65
			local v66 = p58.parent
			local v67 = Instance.new("ImageLabel")
			v67.Name = "AwakeRearMotes"
			v67.BackgroundTransparency = 1
			v67.AnchorPoint = Vector2.new(0.5, 1)
			v67.ResampleMode = Enum.ResamplerMode.Pixelated
			v67.Visible = false
			v67.Parent = v66
			v63.far = v67
			local v68 = p58.parent
			local v69 = Instance.new("ImageLabel")
			v69.Name = "AwakeFrontMotes"
			v69.BackgroundTransparency = 1
			v69.AnchorPoint = Vector2.new(0.5, 1)
			v69.ResampleMode = Enum.ResamplerMode.Pixelated
			v69.Visible = false
			v69.Parent = v68
			v63.near = v69
		end
		v63.index = nil
		v63.extra = nil
		v63.phase = (p61 * 0.137 + (p59.slot or 0) * 0.11) % 1
		v63.last = p62
		v63.energy = 0
		for _, v70 in ipairs({ v63.far, v63.near }) do
			v70:SetAttribute("Owner", p59.id)
		end
		p58.active[p59.id] = v63
	end
	if v63.extra then
		v63.extra = nil
		v63.index = nil
		v63.phase = (p61 * 0.137 + (p59.slot or 0) * 0.11) % 1
		v63.last = p62
		v63.energy = 0
	end
	local v71 = p59.side == 2
	if v63.index ~= p61 or v63.flip ~= v71 then
		local v72 = (p61 - 1) / 16
		local v73 = math.floor(v72) + 1
		local v74 = v_u_4["power-field-" .. v73 - 1][(p61 - 1) % 16 + 1]
		v63.rear.Rotation = 0
		v63.far.Rotation = 0
		v63.near.Rotation = 0
		v63.rear.Image = v_u_6[v73]
		v63.rear.ImageRectOffset = Vector2.new(v74[1] + (v71 and (v74[3] or 0) or 0), v74[2])
		v63.rear.ImageRectSize = Vector2.new(v71 and -v74[3] or v74[3], v74[4])
		local v75 = v63.far
		local v76 = v_u_2.Spirits
		local v77 = p61 / 4
		v75.Image = v76[math.ceil(v77)]
		v63.near.Image = v63.far.Image
		if not p59.summoned then
			local v78 = v_u_2.Discharge
			local v79 = p61 / 8
			local v80 = v78[math.ceil(v79)]
			if v80 then
				require(script.Parent.ImageStream).Add(v80, 2)
			end
			local v81 = v_u_3.Asset(v_u_2.Order[p61])
			if v81 then
				require(script.Parent.ImageStream).Add(v81, 2)
			end
			local v82 = v_u_3.Asset(v_u_2.Order[p61], true)
			if v82 then
				require(script.Parent.ImageStream).Add(v82, 2)
			end
		end
		v63.index = p61
		v63.flip = v71
		v63.tile = nil
	end
	local v83 = p62 - v63.last
	local v84 = math.clamp(v83, 0, 0.2)
	v63.last = p62
	local v85 = v63.energy
	local v86 = (p59.pose == "special" and 1 or 0) - v63.energy
	local v87 = v84 * -7
	v63.energy = v85 + v86 * (1 - math.exp(v87))
	local v88 = 0.53 + p61 % 4 * 0.048
	v63.phase = (v63.phase + v84 * v88 * (1 + 0.75 * v63.energy)) % 1
	local v89 = v63.phase * 16
	local v90 = math.floor(v89)
	if v63.tile ~= v90 then
		v_u_2.SpiritTile(v63.far, p61, v90, false, v71)
		v_u_2.SpiritTile(v63.near, p61, v90, true, v71)
		v63.tile = v90
	end
	local v91 = p60.bodyHeight or 132
	local v92 = v63.phase * 3.141592653589793 * 2
	local v93 = math.sin(v92)
	local v94 = v71 and -1 or 1
	local v95 = UDim2.fromOffset(v91 * (1.38 + 0.12 * v63.energy), v91 * (0.98 + 0.07 * v63.energy))
	local v96 = UDim2.fromOffset(p60.x, p60.y + 1)
	v63.far.Position = v96
	v63.near.Position = v96
	v63.far.Size = v95
	v63.near.Size = v95
	v63.far.ImageTransparency = 0.12
	v63.near.ImageTransparency = 0.025
	local v97 = v93 * 0.024 + 1 + 0.055 * v63.energy
	v63.rear.Size = UDim2.fromOffset(v91 * 1.32 * v97, v91 * 1.04 * v97)
	v63.rear.Position = UDim2.fromOffset(p60.x - v94 * 6, p60.y + 2)
	v63.rear.Rotation = v94 * 1.5 * v93
	v63.rear.ImageTransparency = v93 * 0.04 + 0.24
	local v98 = p60.frame.ZIndex
	v63.rear.ZIndex = v98 - 3
	v63.far.ZIndex = v98 - 1
	v63.near.ZIndex = v98 + 1
	v63.rear.Visible = p60.frame.Visible
	v63.far.Visible = p60.frame.Visible
	v63.near.Visible = p60.frame.Visible
end
return v_u_5
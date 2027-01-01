-- Path : ReplicatedStorage.JinwooPrototype.SpriteAnimator
local v_u_1 = {}
v_u_1.__index = v_u_1
function v_u_1.new(p2, p3) -- name: new
	-- upvalues: (copy) v_u_1
	local v4 = v_u_1
	local v5 = setmetatable({
		["image"] = nil,
		["config"] = nil,
		["time"] = 0,
		["name"] = "",
		["completed"] = false,
		["image"] = p2,
		["config"] = p3
	}, v4)
	p2.Image = p3.Atlas
	p2.ResampleMode = Enum.ResamplerMode.Pixelated
	p2.ScaleType = Enum.ScaleType.Stretch
	p2.BackgroundTransparency = 1
	v5:Play("Idle")
	return v5
end
function v_u_1.SetFrame(p6, p7, p8) -- name: SetFrame
	local v9 = p6.config
	local v10 = p8 * v9.AtlasWidth / v9.Columns
	local v11 = math.floor(v10)
	local v12 = (p8 + 1) * v9.AtlasWidth / v9.Columns
	local v13 = math.floor(v12)
	local v14 = p7 * v9.AtlasHeight / v9.Rows
	local v15 = math.floor(v14)
	local v16 = (p7 + 1) * v9.AtlasHeight / v9.Rows
	local v17 = math.floor(v16)
	p6.image.ImageRectOffset = Vector2.new(v11, v15)
	p6.image.ImageRectSize = Vector2.new(v13 - v11, v17 - v15)
end
function v_u_1.Play(p18, p19, p20) -- name: Play
	if p18.name ~= p19 or p20 then
		local v21 = p18.config.Clips[p19]
		local v22 = "Unknown animation " .. tostring(p19)
		assert(v21, v22)
		p18.name = p19
		p18.time = 0
		p18.completed = false
		p18:SetFrame(p18.config.Clips[p19].row, p18.config.Clips[p19].frames[1])
	end
end
function v_u_1.Update(p23, p24) -- name: Update
	local v25 = p23.config.Clips[p23.name]
	local v26 = 0
	for _, v27 in ipairs(v25.durations) do
		v26 = v26 + v27
	end
	local v28 = p23.time
	p23.time = p23.time + math.max(0, p24)
	local v29 = {}
	for _, v30 in ipairs(v25.markers or {}) do
		if v28 >= v30.time or p23.time < v30.time then
			continue
		end
		local v31 = v30.name
		table.insert(v29, v31)
	end
	local v32 = p23.time
	local v33
	if v25.looped then
		v33 = v32 % v26
	else
		if v26 <= v32 and not p23.completed then
			p23.completed = true
			table.insert(v29, "Complete")
		end
		local v34 = v26 - 0.00001
		v33 = math.min(v32, v34)
	end
	local v35 = #v25.frames
	for v36, v37 in ipairs(v25.durations) do
		if v33 < v37 then
			v35 = v36
			break
		end
		v33 = v33 - v37
	end
	p23:SetFrame(v25.row, v25.frames[v35])
	return v29
end
return v_u_1
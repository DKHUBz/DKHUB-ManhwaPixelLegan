-- Path : ReplicatedStorage.JinwooPrototype.SheetFX
local v_u_1 = require(script.Parent.FXCatalog)
local v_u_2 = {}
v_u_2.__index = v_u_2
function v_u_2.new(p3) -- name: new
	-- upvalues: (copy) v_u_2
	local v4 = v_u_2
	return setmetatable({
		["parent"] = nil,
		["active"] = nil,
		["pool"] = nil,
		["created"] = 0,
		["limit"] = 24,
		["parent"] = p3,
		["active"] = {},
		["pool"] = {}
	}, v4)
end
function v_u_2.Spawn(p5, p6, p7, p8, p9, p10) -- name: Spawn
	-- upvalues: (copy) v_u_1
	local v11 = v_u_1[p6]
	if v11 then
		local v12 = p10 or {}
		local v13 = table.remove(p5.pool)
		if not v13 then
			if p5.created >= p5.limit then
				return
			end
			v13 = Instance.new("ImageLabel")
			v13.Name = "PixelFX_" .. p6
			v13.BackgroundTransparency = 1
			v13.ResampleMode = Enum.ResamplerMode.Pixelated
			v13.ZIndex = 31
			v13.Parent = p5.parent
			p5.created = p5.created + 1
		end
		local v14 = p9 or 2
		v13.Image = v11.asset
		v13.Size = UDim2.fromOffset(v11.w * v14, v11.h * v14)
		v13.AnchorPoint = Vector2.new(v11.pivotX / v11.w, (v11.pivotY - (v12.pivotShift or 0)) / v11.h)
		v13.Position = UDim2.fromOffset(p7, p8)
		v13.ImageColor3 = Color3.new(1, 1, 1)
		v13.ImageTransparency = 0
		v13.Rotation = v12.rotation or 0
		v13.ImageRectSize = Vector2.new(v11.w, v11.h)
		v13.ImageRectOffset = Vector2.new(0, 0)
		v13.Visible = true
		local v15 = p5.active
		local v16 = {
			["image"] = nil,
			["spec"] = nil,
			["age"] = 0,
			["rate"] = nil,
			["duration"] = nil,
			["x"] = nil,
			["y"] = nil,
			["follow"] = nil,
			["fade"] = nil,
			["image"] = v13,
			["spec"] = v11,
			["rate"] = v12.rate or 1,
			["duration"] = v12.duration or v11.frames / v11.fps,
			["x"] = p7,
			["y"] = p8,
			["follow"] = v12.follow,
			["fade"] = v12.fade or 0
		}
		table.insert(v15, v16)
	end
end
function v_u_2.Update(p17, p18) -- name: Update
	for v19 = #p17.active, 1, -1 do
		local v20 = p17.active[v19]
		v20.age = v20.age + p18 * v20.rate
		if v20.age >= v20.duration then
			v20.image.Visible = false
			local v21 = p17.pool
			local v22 = v20.image
			table.insert(v21, v22)
			table.remove(p17.active, v19)
		else
			local v23 = v20.spec
			local v24 = v20.age * v23.fps
			local v25 = math.floor(v24)
			local v26
			if v23.looped then
				v26 = v25 % v23.frames
			else
				local v27 = v23.frames - 1
				v26 = math.min(v25, v27)
			end
			local v28 = v20.image
			local v29 = Vector2.new
			local v30 = v26 % v23.columns * v23.w
			local v31 = v26 / v23.columns
			v28.ImageRectOffset = v29(v30, math.floor(v31) * v23.h)
			if v20.follow then
				local v32, v33 = v20.follow()
				v20.image.Position = UDim2.fromOffset(v32, v33)
			end
			if v20.fade <= 0 then
				continue
			end
			local v34 = v20.image
			local v35 = (v20.age - (v20.duration - v20.fade)) / v20.fade
			v34.ImageTransparency = math.clamp(v35, 0, 1)
		end
	end
end
function v_u_2.Clear(p36) -- name: Clear
	for _, v37 in ipairs(p36.active) do
		v37.image.Visible = false
		local v38 = p36.pool
		local v39 = v37.image
		table.insert(v38, v39)
	end
	local v40 = p36.active
	table.clear(v40)
end
return v_u_2
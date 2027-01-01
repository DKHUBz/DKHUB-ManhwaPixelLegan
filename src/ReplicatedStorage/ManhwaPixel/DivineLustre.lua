-- Path : ReplicatedStorage.ManhwaPixel.DivineLustre
local v1 = {}
local v2 = NumberSequenceKeypoint.new
local v_u_3 = NumberSequence.new({
	v2(0, 1),
	v2(0.37, 1),
	v2(0.405, 0.96),
	v2(0.47, 0.79),
	v2(0.488, 0.56),
	v2(0.501, 0.44),
	v2(0.513, 0.62),
	v2(0.538, 0.9),
	v2(0.558, 1),
	v2(0.57, 1),
	v2(0.581, 0.79),
	v2(0.595, 1),
	v2(1, 1)
})
local v_u_4 = ColorSequence.new(Color3.fromHex("FFFDFE"), Color3.fromHex("FFDEEF"))
function v1.mount(p5) -- name: mount
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v6 = Instance.new("Frame")
	v6.Name = "DivineGlint"
	v6.BorderSizePixel = 0
	v6.BackgroundColor3 = Color3.new(1, 1, 1)
	v6.Size = UDim2.fromScale(1, 1)
	v6.Active = false
	v6.Selectable = false
	v6.Interactable = false
	v6.Visible = false
	local v7 = p5.ZIndex + 16
	v6.ZIndex = math.max(32, v7)
	local v8 = Instance.new("UIGradient")
	v8.Name = "Sweep"
	v8.Rotation = 25
	v8.Transparency = v_u_3
	v8.Color = v_u_4
	v8.Parent = v6
	v6.Parent = p5
	return v6
end
function v1.step(p9, p10, p11, p12) -- name: step
	local v13 = p10.gradient.Parent
	local v14 = p11 % 3.35 / 1.14
	local v15 = p9.AbsoluteSize
	local v16 = p12 or ((v14 >= 1 or v15.X < 7) and true or v15.Y < 7)
	local v17
	if v16 or v15.X <= 1.65 * v15.Y then
		if v16 or not p10.focused then
			v17 = p9
		else
			v13.Position = UDim2.fromScale(0, 0)
			v13.Size = UDim2.fromScale(1, 1)
			p10.focused = false
			v17 = p9
		end
	else
		v17 = p10.art
		if v17 and v17:IsDescendantOf(p9) then
			local v18 = v17
			while v17 ~= p9 do
				if not v17.Visible then
					v16 = true
					break
				end
				v17 = v17.Parent
			end
			local v19 = v18.AbsolutePosition - p9.AbsolutePosition
			local v20 = v19:Max(Vector2.zero)
			local v21 = (v19 + v18.AbsoluteSize):Min(v15) - v20
			if v21.X < 7 or v21.Y < 7 then
				v17 = v18
				v16 = true
			elseif v16 then
				v17 = v18
			else
				local v22 = UDim2.fromScale(v20.X / v15.X, v20.Y / v15.Y)
				local v23 = UDim2.fromScale(v21.X / v15.X, v21.Y / v15.Y)
				if v13.Position ~= v22 then
					v13.Position = v22
				end
				if v13.Size ~= v23 then
					v13.Size = v23
				end
				p10.focused = true
				v17 = v18
			end
		else
			v16 = true
		end
	end
	if not v16 and v17:IsA("ImageLabel") then
		v16 = v17.ImageTransparency >= 0.98 and true or not v17.IsLoaded
	end
	if v16 then
		if v13.Visible then
			v13.Visible = false
		end
	else
		local v24 = 1.32 * v14 - 0.66
		p10.gradient.Offset = Vector2.new(v24, v24)
		if not v13.Visible then
			v13.Visible = true
		end
	end
end
return v1
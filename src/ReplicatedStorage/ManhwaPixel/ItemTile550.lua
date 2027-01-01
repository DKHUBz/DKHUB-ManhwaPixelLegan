-- Path : ReplicatedStorage.ManhwaPixel.ItemTile550
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.RarityDepth)
local v_u_3 = UDim2.fromOffset
local v_u_4 = Color3.fromHex
local v_u_68 = {
	["mount"] = function(p5, p6, p7, p8, p_u_9, p_u_10, p11, p12, p13, p_u_14) -- name: mount
		-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_2, (copy) v_u_3
		local v_u_15 = v_u_1.Frame(p5, p6, p7, p8, p_u_9, p_u_10, v_u_1.C.bg)
		v_u_15.BackgroundTransparency = 1
		local v_u_16 = v_u_1.Frame(v_u_15, "Keyline", 0, 0, p_u_9, p_u_10, v_u_4("060C20"))
		local v_u_17 = Instance.new("UIScale")
		v_u_17.Scale = 1
		v_u_17.Parent = v_u_16
		local v_u_18 = v_u_1.Frame(v_u_16, "Rarity", 1, 1, p_u_9 - 2, p_u_10 - 2, p11)
		v_u_18:SetAttribute("PaletteRarity", p12 or 0)
		v_u_2.finish(v_u_18, p11, p12 or 0)
		local v_u_19 = v_u_1.Frame(v_u_18, "Inside", 2, 2, p_u_9 - 6, p_u_10 - 6, v_u_4("080D20"))
		v_u_19.ZIndex = 6
		v_u_19.ClipsDescendants = true
		local v20 = v_u_1.Frame(v_u_19, "Surface", 1, 1, p_u_9 - 8, p_u_10 - 8, v_u_1.ItemTone(p12, p13))
		v20.Size = UDim2.new(1, -2, 1, -2)
		local v21 = Instance.new("UIGradient")
		v21.Color = ColorSequence.new(p11:Lerp(v_u_4("0A1024"), 0.68), v_u_4("111A30"))
		v21.Rotation = 55
		v21.Parent = v20
		v20.BackgroundColor3 = Color3.new(1, 1, 1)
		local v22 = v_u_1.Frame(v_u_19, "Face", 0, 0, p_u_9 - 12, p_u_10 - 12, v_u_1.ItemTone(p12, p13))
		v22.BackgroundTransparency = 1
		v22.ZIndex = 8
		v22.AnchorPoint = Vector2.new(0.5, 0.5)
		v22.Position = UDim2.fromScale(0.5, 0.5)
		local v_u_23 = Instance.new("UIScale")
		v_u_23.Scale = 1
		v_u_23.Parent = v22
		local function v37(p24) -- name: resize
			-- upvalues: (copy) p_u_9, (ref) v_u_2, (copy) v_u_17, (copy) v_u_16, (ref) v_u_3, (copy) v_u_18, (copy) v_u_19, (copy) v_u_23, (copy) p_u_10
			if p24.X >= 2 and p24.Y >= 2 then
				local v25 = p24.X / p_u_9
				local v26 = math.max(0.05, v25)
				local v27 = p24.X
				local v28 = math.round(v27)
				local v29 = p24.Y
				local v30 = math.round(v29)
				local v31 = v26 < 0.79 and 1 or 2
				local v32 = v_u_2.pixels(v26, v28 - 2 * v31, v30 - 2 * v31)
				v_u_17.Scale = 1 / v26
				v_u_16.Size = v_u_3(v28, v30)
				v_u_18.Position = v_u_3(v31, v31)
				v_u_18.Size = v_u_3(v28 - 2 * v31, v30 - 2 * v31)
				v_u_2.apply(v_u_18, v32)
				v_u_19.Position = v_u_3(v32, v32)
				v_u_19.Size = v_u_3(v28 - 2 * (v32 + v31), v30 - 2 * (v32 + v31))
				local v33 = v_u_23
				local v34 = (v_u_19.Size.X.Offset - 2) / (p_u_9 - 12)
				local v35 = (v_u_19.Size.Y.Offset - 2) / (p_u_10 - 12)
				local v36 = math.min(v34, v35)
				v33.Scale = math.max(0.05, v36)
				v_u_18:SetAttribute("Thickness", v32)
			end
		end
		v_u_1.OnPixelSize(v_u_15, v37)
		if p_u_14 then
			local v_u_38 = Instance.new("TextButton")
			v_u_38.Name = p6
			v_u_38.BackgroundTransparency = 1
			v_u_38.AutoButtonColor = false
			v_u_38.Text = ""
			v_u_38.Size = UDim2.fromScale(1, 1)
			v_u_38.ZIndex = 48
			v_u_38.Parent = v_u_15
			local function v39() -- name: activate
				-- upvalues: (copy) v_u_38, (copy) v_u_15, (copy) p_u_14
				if v_u_38.Parent and v_u_15.Parent then
					p_u_14()
				end
			end
			v_u_1.Actions[v_u_38] = v39
			v_u_38.Activated:Connect(v39)
			v_u_38.Destroying:Once(function()
				-- upvalues: (ref) v_u_1, (copy) v_u_38
				v_u_1.Actions[v_u_38] = nil
			end)
		end
		return v22, v_u_15
	end,
	["select"] = function(p40, p41) -- name: select
		-- upvalues: (copy) v_u_1, (copy) v_u_4
		local v42 = p40:FindFirstChild("Marked")
		if not v42 and p41 then
			v42 = v_u_1.Frame(p40, "Marked", 6, 32, 14, 14, v_u_4("03081A"))
			v42.ZIndex = 40
			v42.Rotation = 45
			v_u_1.Frame(v42, "White", 2, 2, 10, 10, v_u_4("F9FEFF"))
		end
		if v42 then
			v42.Visible = p41 == true
		end
	end,
	["gear"] = function(p43, p44, p45, p46, p47, p48) -- name: gear
		-- upvalues: (copy) v_u_1
		local v49, v50 = v_u_1.GearArt(p43, p44, p45, p46, p47, p48, true)
		v49.BackgroundTransparency = 1
		v49.RarityField.BackgroundTransparency = 1
		return v49, v50
	end,
	["profileGear"] = function(p51, p52, p53, p54, p55, p56, p57, p58) -- name: profileGear
		-- upvalues: (copy) v_u_1, (copy) v_u_68, (copy) v_u_3
		local v59 = require(script.Parent.GameData)
		local v60 = v_u_1.C.line:Lerp(v_u_1.C.bg, 0.57)
		if p56 then
			v60 = Color3.fromHex((p58 and v59.GearRarity[p56.r] or v59.GearTier(p56)).color)
		end
		local v61 = v_u_68.mount(p51, p52, p53, p54, p55, p55, v60, p56 and (p56.r or 0) or 0, true)
		local v62 = v61.Size.X.Offset
		if p56 then
			if p58 then
				v_u_1.CrestIcon(v61, p56, 0, 0, v62)
				return v61
			end
			local v63 = v_u_68.gear(v61, p56, -3, -3, v62 + 6, p57).RarityField:FindFirstChild("RaidSeal")
			if v63 then
				v63.Position = v_u_3(v62 - v63.Size.X.Offset - 1, 1)
			end
			return v61
		end
		local v64 = v_u_1.Frame
		local v65 = v62 / 2
		local v66 = math.floor(v65) - 6
		local v67 = v62 / 2
		v64(v61, "Dash", v66, math.floor(v67) - 1, 12, 2, v_u_1.C.line)
		return v61
	end
}
return v_u_68
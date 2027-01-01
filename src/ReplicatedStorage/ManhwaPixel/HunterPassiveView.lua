-- Path : ReplicatedStorage.ManhwaPixel.HunterPassiveView
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = v_u_1.C
local v_u_4 = {}
local function v_u_54(p_u_5, p_u_6, p7, p8, p_u_9, p10, p_u_11) -- name: render
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_4
	local v_u_12 = p_u_5:FindFirstAncestorOfClass("ScreenGui")
	local v13 = p_u_6.passiveText or ""
	local v_u_14 = string.split(v13, "\n")
	local v_u_15 = string.split(v_u_2.EffectDescriptions[v13] or v13, "\n")
	local v16 = p_u_11 and 62 or 39
	v_u_1.FitText(p_u_5, "PASSIVE / " .. p_u_6.passive, p7, p8, p_u_9 - (p_u_11 and 85 or 93), v16 - 2, 18, v_u_3.gold, nil, p_u_11 and 27 or 18, "PassiveTitle", true)
	local v_u_17 = v_u_1.Scroll(p_u_5, p7, p8 + v16, p_u_9, p10 - v16, 0)
	v_u_17.Name = "PassiveEffects"
	v_u_17.AutomaticCanvasSize = Enum.AutomaticSize.Y
	v_u_17.ScrollingDirection = Enum.ScrollingDirection.Y
	v_u_17.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
	v_u_17.ScrollBarThickness = p_u_11 and 7 or 5
	local v18 = Instance.new("UIListLayout")
	v18.SortOrder = Enum.SortOrder.LayoutOrder
	v18.Padding = UDim.new(0, p_u_11 and 8 or 5)
	v18.Parent = v_u_17
	local v_u_19 = {}
	local v_u_20 = {}
	for v21, v22 in ipairs(v_u_14) do
		local v23 = v22:sub(1, 7) == "AWAKE  "
		local v_u_24 = v_u_1.Frame(v_u_17, "Rule" .. v21, 0, 0, p_u_9 - 12, 0, v21 % 2 == 1 and v_u_3.bg or v_u_3.panel)
		v_u_24.LayoutOrder = v21
		v_u_24.BackgroundTransparency = p_u_11 and 0.22 or 1
		local v_u_25 = v_u_1.Frame(v_u_24, "Flow", 0, 0, p_u_9 - 12, 512, v_u_3.bg)
		v_u_25.BackgroundTransparency = 1
		local v26 = p_u_11 and 53 or 30
		v_u_1.FitText(v_u_24, string.format("%02d", v21), 0, p_u_11 and 9 or 0, v26, p_u_11 and 25 or 22, 14, v23 and v_u_3.purple or v_u_3.cyan, Enum.TextXAlignment.Center, p_u_11 and 17 or 13, "Index", false).AutoLocalize = false
		local v_u_27 = v_u_1.FitText(v_u_25, "", v26, 0, p_u_9 - 12 - v26 - (p_u_11 and 12 or 2), 20, 16, v23 and v_u_3.purple or v_u_3.silver, nil, nil, nil, nil, true)
		v_u_27.Name = "RuleText"
		v_u_27.AutoLocalize = false
		v_u_27.TextScaled = false
		v_u_27.TextYAlignment = Enum.TextYAlignment.Top
		v_u_27.AutomaticSize = Enum.AutomaticSize.Y
		if p_u_11 then
			local v28 = Instance.new("UIPadding")
			v28.PaddingTop = UDim.new(0, 9)
			v28.PaddingBottom = UDim.new(0, 9)
			v28.Parent = v_u_27
		end
		v_u_27.Parent = v_u_25
		local function v35() -- name: resize
			-- upvalues: (copy) v_u_25, (copy) v_u_27, (copy) v_u_24, (copy) p_u_9
			if v_u_25.AbsoluteSize.Y > 0 then
				local v29 = v_u_27.AbsoluteSize.Y * 512 / v_u_25.AbsoluteSize.Y
				local v30 = math.ceil(v29)
				local v31 = v_u_24
				local v32 = UDim2.fromOffset
				local v33 = p_u_9 - 12
				local v34 = v30 + 1
				v31.Size = v32(v33, (math.max(23, v34)))
			end
		end
		v_u_27:GetPropertyChangedSignal("AbsoluteSize"):Connect(v35)
		v_u_25:GetPropertyChangedSignal("AbsoluteSize"):Connect(v35)
		if v_u_25.AbsoluteSize.Y > 0 then
			local v36 = v_u_27.AbsoluteSize.Y * 512 / v_u_25.AbsoluteSize.Y
			local v37 = math.ceil(v36)
			local v38 = UDim2.fromOffset
			local v39 = p_u_9 - 12
			local v40 = v37 + 1
			v_u_24.Size = v38(v39, (math.max(23, v40)))
		end
		v_u_20[v21] = v35
		v_u_19[v21] = v_u_27
	end
	local v_u_41
	if p_u_11 then
		v_u_41 = nil
	else
		v_u_41 = v_u_1.Button(p_u_5, "", p7 + p_u_9 - 86, p8, 85, 36, function()
			-- upvalues: (ref) v_u_4, (copy) p_u_5, (copy) p_u_6
			v_u_4.Open(p_u_5, p_u_6)
		end, v_u_3.blue, "ReadPassive")
		v_u_41.AutoLocalize = false
		v_u_41.BackgroundTransparency = 0
		v_u_41.TextScaled = true
		local v42 = Instance.new("UITextSizeConstraint")
		v42.MaxTextSize = 18
		v42.Parent = v_u_41
	end
	local v_u_43 = 0
	local function v52() -- name: refresh
		-- upvalues: (copy) v_u_12, (copy) v_u_19, (copy) p_u_11, (copy) v_u_15, (copy) v_u_14, (ref) v_u_41, (copy) v_u_17, (ref) v_u_43, (copy) v_u_20
		local v44 = v_u_12
		if v44 then
			v44 = v_u_12:GetAttribute("ThaiText") == true
		end
		for v45, v46 in ipairs(v_u_19) do
			local v47
			if p_u_11 then
				v47 = v44 and 25 or 20
			else
				v47 = v44 and 20 or 16
			end
			v46.TextSize = v47
			v46.Text = v44 and v_u_15[v45] or v_u_14[v45]
		end
		if v_u_41 then
			v_u_41.Text = (v44 and "\224\184\148\224\184\185 " or "ALL ") .. #v_u_14 .. (v44 and " \224\184\130\224\185\137\224\184\173" or "")
		end
		v_u_17.CanvasPosition = Vector2.zero
		v_u_43 = v_u_43 + 1
		task.defer(function(p48)
			-- upvalues: (ref) v_u_43, (ref) v_u_17, (ref) v_u_20
			local v49
			if p48 == v_u_43 and v_u_17.Parent then
				for _, v50 in ipairs(v_u_20) do
					v50()
				end
				v49 = true
			else
				v49 = false
			end
			if v49 then
				game:GetService("RunService").Heartbeat:Wait()
				if p48 == v_u_43 then
					if not v_u_17.Parent then
						return
					end
					for _, v51 in ipairs(v_u_20) do
						v51()
					end
				end
			end
		end, v_u_43)
	end
	v52()
	if v_u_12 then
		local v_u_53 = v_u_12:GetAttributeChangedSignal("ThaiText"):Connect(v52)
		v_u_17.Destroying:Once(function()
			-- upvalues: (copy) v_u_53
			v_u_53:Disconnect()
		end)
	end
	return v_u_17
end
function v_u_4.Open(p55, p56) -- name: Open
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_54
	local v57 = p55:FindFirstAncestor("ModalOverlay") or (p55:FindFirstAncestor("NativeModalOverlay") or p55:FindFirstAncestor("Canvas"))
	if v57 then
		local v58 = v57:FindFirstChild("PassiveReader")
		if v58 then
			v58:Destroy()
		end
		v_u_1.HideTooltip()
		local v_u_59 = v_u_1.Frame(v57, "PassiveReader", 0, 0, 0, 0, v_u_3.bg)
		v_u_59.Size = UDim2.fromScale(1, 1)
		v_u_59.BackgroundTransparency = 0.18
		v_u_59.ZIndex = 2200
		v_u_59.Active = true
		local v60, v61 = v_u_1.Panel(v_u_59, "EffectBoard", 0, 0, 980, 570, v_u_3.line)
		v61.AnchorPoint = Vector2.new(0.5, 0.5)
		v61.Position = UDim2.fromScale(0.5, 0.5)
		local v_u_62 = Instance.new("UIScale")
		v_u_62.Parent = v61
		local v_u_63 = v_u_1.Frame(v_u_59, "Measure", 0, 0, 100, 100, v_u_3.bg)
		v_u_63.BackgroundTransparency = 1
		local function v70() -- name: fit
			-- upvalues: (copy) v_u_59, (copy) v_u_63, (copy) v_u_62
			local v64 = v_u_59.AbsoluteSize
			local v65 = v_u_63.AbsoluteSize.X
			local v66 = math.max(1, v65) / 100
			if v64.X > 0 and v64.Y > 0 then
				local v67 = v_u_62
				local v68 = v64.X / 1040 / v66
				local v69 = v64.Y / 622 / v66
				v67.Scale = math.min(1.14, v68, v69)
			end
		end
		v_u_59:GetPropertyChangedSignal("AbsoluteSize"):Connect(v70)
		v_u_63:GetPropertyChangedSignal("AbsoluteSize"):Connect(v70)
		local v71 = v_u_59.AbsoluteSize
		local v72 = v_u_63.AbsoluteSize.X
		local v73 = math.max(1, v72) / 100
		if v71.X > 0 and v71.Y > 0 then
			local v74 = v71.X / 1040 / v73
			local v75 = v71.Y / 622 / v73
			v_u_62.Scale = math.min(1.14, v74, v75)
		end
		local v_u_76 = p55.Destroying:Connect(function()
			-- upvalues: (copy) v_u_59
			v_u_59:Destroy()
		end)
		v_u_59.Destroying:Once(function()
			-- upvalues: (copy) v_u_76
			v_u_76:Disconnect()
		end)
		v_u_1.Button(v60, "X", 896, 6, 62, 53, function()
			-- upvalues: (copy) v_u_59
			v_u_59:Destroy()
		end, v_u_3.red, "ClosePassive")
		v_u_54(v60, p56, 14, 3, 940, 542, true)
		return v_u_59
	end
end
function v_u_4.Mount(p77, p78, p79, p80, p81, p82) -- name: Mount
	-- upvalues: (copy) v_u_54
	return v_u_54(p77, p78, p79, p80, p81, p82, false)
end
return v_u_4
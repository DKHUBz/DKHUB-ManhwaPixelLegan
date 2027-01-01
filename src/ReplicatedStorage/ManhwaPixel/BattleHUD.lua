-- Path : ReplicatedStorage.ManhwaPixel.BattleHUD
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.Widgets)
local v_u_4 = require(v_u_1.LootNotices)
local v_u_5 = require(v_u_1.RarityDepth)
local v_u_6 = {}
local v_u_7 = require(v_u_1.HudLanguage)
local v_u_8 = UDim2.fromOffset
local v_u_9 = Color3.fromHex
local v_u_10 = v_u_9("07091B")
local v_u_11 = v_u_9("08122B")
local v_u_12 = v_u_9("1B2B4A")
local v_u_13 = v_u_9("679CCB")
local v_u_14 = v_u_9("F8FDFF")
local v_u_15 = v_u_9("51DEFF")
local v_u_16 = v_u_9("FFCF4D")
local v_u_17 = v_u_9("33C570")
local v_u_18 = v_u_9("3280D7")
local v_u_19 = Enum.TextXAlignment.Center
local function v_u_25(p20, p21, p22) -- name: shade
	local v23 = Instance.new("UIGradient")
	local v24 = p21:Lerp(p22, 0.54)
	v23.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, p21),
		ColorSequenceKeypoint.new(0.22, p21),
		ColorSequenceKeypoint.new(0.221, v24),
		ColorSequenceKeypoint.new(0.76, v24),
		ColorSequenceKeypoint.new(0.761, p22),
		ColorSequenceKeypoint.new(1, p22)
	})
	v23.Rotation = 90
	p20.BackgroundColor3 = Color3.new(1, 1, 1)
	v23.Parent = p20
end
local function v_u_35(p26, p27, p28, p29, p30, p31) -- name: label
	-- upvalues: (copy) v_u_3, (copy) v_u_14, (copy) v_u_19, (copy) v_u_10
	local v32 = v_u_3.Text(p26, p28, 0, 0, 1, 1, p29, p30 or v_u_14, p31 or v_u_19)
	v32.Name = p27
	v32.TextScaled = true
	if p27 ~= "SaveWarning" then
		v32:RemoveTag("Readable")
		v32.TextStrokeTransparency = 1
		local v33 = Instance.new("UIStroke")
		v33.Name = "LetterEdge"
		v33.Color = v_u_10
		v33.LineJoinMode = Enum.LineJoinMode.Miter
		v33.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
		v33.Parent = v32
	end
	local v34 = Instance.new("UITextSizeConstraint")
	v34.MaxTextSize = p29
	v34.MinTextSize = 1
	v34:SetAttribute("HudBaseSize", p29)
	v34.Parent = v32
	return v32
end
local v_u_36 = {
	["Level"] = { v_u_9("343765"), v_u_9("797DB4"), v_u_9("202047") },
	["Wave"] = { v_u_9("244377"), v_u_9("648DC4"), v_u_9("172952") },
	["Currencies"] = { v_u_9("203F61"), v_u_9("5689A8"), v_u_9("12263D") }
}
local function v_u_67(p37, p38, p39, p40) -- name: plate
	-- upvalues: (copy) v_u_3, (copy) v_u_10, (copy) v_u_13, (copy) v_u_14, (copy) v_u_36
	local v41 = v_u_3.Frame(p37, p38, 0, 0, 1, 1, v_u_10)
	v41.BackgroundTransparency = 1
	v41.Active = false
	local v42 = v_u_10
	local v43 = v_u_3.Frame(v41, "Face", 0, 0, 1, 1, v42 or v_u_10)
	if not v42 then
		v43.BackgroundTransparency = 1
	end
	v43.Active = false
	v43.AnchorPoint = Vector2.new(0.5, 0.5)
	v43.Position = UDim2.fromScale(0.5, 0.5)
	v43.Size = UDim2.fromScale(1, 1)
	v43.ZIndex = v41.ZIndex + 2
	local v44 = v_u_13
	local v45 = v_u_3.Frame(v43, "Line", 0, 0, 1, 1, v44 or v_u_10)
	if not v44 then
		v45.BackgroundTransparency = 1
	end
	v45.Active = false
	local v46 = v_u_3.Frame(v43, "Inlay", 0, 0, 1, 1, p39 or v_u_10)
	if not p39 then
		v46.BackgroundTransparency = 1
	end
	v46.Active = false
	local v47 = v_u_3.Frame(v43, "Content", 0, 0, 1, 1, v_u_10)
	v47.BackgroundTransparency = 1
	v47.Active = false
	v47.Size = UDim2.fromScale(1, 1)
	v45.ZIndex = 1
	v46.ZIndex = 3
	v47.ZIndex = 6
	local v48 = v_u_14
	local v49 = v_u_3.Frame(v46, "Shine", 0, 0, 1, 1, v48 or v_u_10)
	if not v48 then
		v49.BackgroundTransparency = 1
	end
	v49.Active = false
	v49.BackgroundTransparency = p40 == "Button" and 0.6 or 0.88
	if p40 == "Button" then
		local v50 = v_u_14
		local v51 = v_u_3.Frame(v46, "Left", 1, 4, 2, 1, v50 or v_u_10)
		if not v50 then
			v51.BackgroundTransparency = 1
		end
		v51.Active = false
		v51.BackgroundTransparency = 0.85
		local v52 = v_u_10
		local v53 = v_u_3.Frame(v46, "Lip", 3, 1, 1, 2, v52 or v_u_10)
		if not v52 then
			v53.BackgroundTransparency = 1
		end
		v53.Active = false
		v53.BackgroundTransparency = 0.82
		v45.BackgroundColor3 = p39:Lerp(v_u_10, 0.49)
	elseif p40 == "Card" then
		local v54 = v_u_3.Frame(v43, "RarityEdge", 0, 0, 1, 1, v_u_10)
		v54.BackgroundTransparency = 1
		v54.Active = false
		v54.ZIndex = 2
		v54.Visible = false
		local v55 = v_u_3.Frame(v43, "RarityFacet", 0, 0, 1, 1, v_u_10)
		v55.BackgroundTransparency = 1
		v55.Active = false
		v55.ZIndex = 3
		local v56 = v_u_10
		local v57 = v_u_3.Frame(v43, "Keyline", 0, 0, 1, 1, v56 or v_u_10)
		if not v56 then
			v57.BackgroundTransparency = 1
		end
		v57.Active = false
		v57.ZIndex = 3
		v46.ZIndex = 4
		v49.BackgroundTransparency = 0.78
		local v58 = v_u_14
		local v59 = v_u_3.Frame(v46, "InnerLeft", 0, 0, 1, 1, v58 or v_u_10)
		if not v58 then
			v59.BackgroundTransparency = 1
		end
		v59.Active = false
		v59.BackgroundTransparency = 0.85
		local v60 = v_u_10
		local v61 = v_u_3.Frame(v46, "InnerRight", 0, 0, 1, 1, v60 or v_u_10)
		if not v60 then
			v61.BackgroundTransparency = 1
		end
		v61.Active = false
		v61.BackgroundTransparency = 0.47
		local v62 = v_u_10
		local v63 = v_u_3.Frame(v46, "InnerBase", 0, 0, 1, 1, v62 or v_u_10)
		if not v62 then
			v63.BackgroundTransparency = 1
		end
		v63.Active = false
		v63.BackgroundTransparency = 0.37
	else
		local v64 = v_u_36[p38]
		v46.BackgroundColor3 = v64[1]
		v45.BackgroundColor3 = v64[3]
		v49.BackgroundTransparency = 0.91
		local v65 = v64[2]
		local v66 = v_u_3.Frame(v43, "Bevel", 0, 0, 1, 1, v65 or v_u_10)
		if not v65 then
			v66.BackgroundTransparency = 1
		end
		v66.Active = false
		v66.ZIndex = 2
	end
	return v41, v47
end
local function v_u_105(p68, p69, p70, p71) -- name: plateSize
	-- upvalues: (copy) v_u_8, (copy) v_u_5
	p68.Size = v_u_8(p69, p70)
	local v72 = p68.Face
	local v73 = v72.Inlay
	local v74 = 3 * p71
	local v75 = math.round(v74)
	local v76 = math.max(1, v75)
	local v77 = v72.Line
	v77.Position = UDim2.fromScale(v76 / (p69 * p71), v76 / (p70 * p71))
	v77.Size = UDim2.fromScale(1 - (v76 + v76) / (p69 * p71), 1 - (v76 + v76) / (p70 * p71))
	if v72:FindFirstChild("RarityEdge") then
		local v78 = v_u_5.pixels(p71, p69 * p71 - 2 * v76, p70 * p71 - 2 * v76)
		v72.RarityEdge:SetAttribute("Thickness", v78)
		local v79 = v72.RarityEdge
		v79.Position = UDim2.fromScale(v76 / (p69 * p71), v76 / (p70 * p71))
		v79.Size = UDim2.fromScale(1 - (v76 + v76) / (p69 * p71), 1 - (v76 + v76) / (p70 * p71))
		local v80 = v72.RarityFacet
		v80.Position = UDim2.fromScale(v76 / (p69 * p71), v76 / (p70 * p71))
		v80.Size = UDim2.fromScale(1 - (v76 + v76) / (p69 * p71), 1 - (v76 + v76) / (p70 * p71))
		v_u_5.weight(v72.Line, v78, v72.Line.BackgroundColor3)
		v_u_5.apply(v72.RarityFacet, v78, p69 * p71 - 2 * v76, p70 * p71 - 2 * v76)
		local v81 = v72.Keyline
		local v82 = v76 + v78
		v81.Position = UDim2.fromScale(v82 / (p69 * p71), v82 / (p70 * p71))
		v81.Size = UDim2.fromScale(1 - (v82 + v82) / (p69 * p71), 1 - (v82 + v82) / (p70 * p71))
		local v83 = v76 + v78
		local v84 = 2 * p71
		local v85 = math.round(v84)
		local v86 = v83 + math.max(1, v85)
		v73.Position = UDim2.fromScale(v86 / (p69 * p71), v86 / (p70 * p71))
		v73.Size = UDim2.fromScale(1 - (v86 + v86) / (p69 * p71), 1 - (v86 + v86) / (p70 * p71))
		v73.Shine.Size = UDim2.new(1, -3, 0, 3)
		v73.InnerLeft.Position = v_u_8(0, 3)
		v73.InnerLeft.Size = UDim2.new(0, 3, 1, -6)
		v73.InnerRight.Position = UDim2.new(1, -3, 0, 0)
		v73.InnerRight.Size = UDim2.new(0, 3, 1, 0)
		v73.InnerBase.Position = UDim2.new(0, 0, 1, -3)
		v73.InnerBase.Size = UDim2.new(1, -3, 0, 3)
		return
	elseif v73:FindFirstChild("Left") then
		local v87 = p70 >= 64 and 6 or 5
		local v88 = 2 * p71
		local v89 = math.round(v88)
		local v90 = v76 + math.max(1, v89)
		local v91 = v87 * p71
		local v92 = math.round(v91)
		local v93 = v76 + math.max(1, v92)
		v73.Position = UDim2.fromScale(v76 / (p69 * p71), v76 / (p70 * p71))
		v73.Size = UDim2.fromScale(1 - (v76 + v90) / (p69 * p71), 1 - (v76 + v93) / (p70 * p71))
		v73.Shine.Size = UDim2.new(1, 0, 0, v87 - 1)
		v73.Left.Position = v_u_8(0, v87 - 1)
		v73.Left.Size = UDim2.new(0, v87 - 2, 1, 1 - v87)
		v73.Lip.Position = UDim2.new(0, v87, 1, -2)
		v73.Lip.Size = UDim2.new(1, -2 * v87, 0, 2)
	else
		local v94 = 4 * p71
		local v95 = math.round(v94)
		local v96 = math.max(1, v95)
		local v97 = 5 * p71
		local v98 = math.round(v97)
		local v99 = math.max(1, v98)
		local v100 = v72.Line
		v100.Position = UDim2.fromScale(v96 / (p69 * p71), v96 / (p70 * p71))
		v100.Size = UDim2.fromScale(1 - (v96 + v96) / (p69 * p71), 1 - (v96 + v96) / (p70 * p71))
		local v101 = v72.Bevel
		local v102 = v96 + v99
		local v103 = v96 + v99
		v101.Position = UDim2.fromScale(v96 / (p69 * p71), v96 / (p70 * p71))
		v101.Size = UDim2.fromScale(1 - (v96 + v102) / (p69 * p71), 1 - (v96 + v103) / (p70 * p71))
		local v104 = v96 + v99
		v73.Position = UDim2.fromScale(v104 / (p69 * p71), v104 / (p70 * p71))
		v73.Size = UDim2.fromScale(1 - (v104 + v104) / (p69 * p71), 1 - (v104 + v104) / (p70 * p71))
		v73.Shine.Size = UDim2.new(1, 0, 0, 2)
	end
end
local v_u_106 = game:GetService("TweenService")
local v_u_107 = game:GetService("GuiService")
local v_u_108 = game:GetService("UserInputService")
local v_u_109 = TweenInfo.new(0.065, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_110 = TweenInfo.new(0.21, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v_u_111 = TweenInfo.new(0.115, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v_u_112 = TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local function v_u_150(p113, p114, p_u_115, p116) -- name: press
	-- upvalues: (copy) v_u_14, (copy) v_u_3, (copy) v_u_10, (copy) v_u_106, (copy) v_u_107, (copy) v_u_111, (copy) v_u_110, (copy) v_u_109, (copy) v_u_108, (copy) v_u_112
	local v_u_117 = p116 or p114 == "SlotAction"
	local v_u_118 = p113.Parent
	local v119 = v_u_118.Parent
	local v_u_120 = Instance.new("TextButton")
	v_u_120.Name = p114
	v_u_120.Text = ""
	v_u_120.Size = UDim2.fromScale(1, 1)
	v_u_120.BackgroundTransparency = 1
	v_u_120.BorderSizePixel = 0
	v_u_120.AutoButtonColor = false
	v_u_120.Parent = v119
	v_u_120.ZIndex = v_u_118.ZIndex + 1
	local v_u_121 = Instance.new("UIScale")
	v_u_121.Name = "PressScale"
	v_u_121.Parent = v_u_118
	local v122 = v_u_14
	local v_u_123 = v_u_3.Frame(v_u_118, "Highlight", 8, 8, 1, 1, v122 or v_u_10)
	if not v122 then
		v_u_123.BackgroundTransparency = 1
	end
	v_u_123.Active = false
	v_u_123.Size = UDim2.new(1, -16, 1, -16)
	v_u_123.BackgroundTransparency = 1
	v_u_123.ZIndex = p113.ZIndex + 8
	local v124 = v_u_14
	local v_u_125 = v_u_3.Frame(v_u_118, "Glint", 8, 8, 1, 1, v124 or v_u_10)
	if not v124 then
		v_u_125.BackgroundTransparency = 1
	end
	v_u_125.Active = false
	v_u_125.Size = UDim2.new(1, -16, 1, -16)
	v_u_125.ZIndex = v_u_123.ZIndex + 1
	v_u_125.Visible = false
	local v_u_126 = Instance.new("UIGradient")
	v_u_126.Rotation = 22
	v_u_126.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.36, 1),
		NumberSequenceKeypoint.new(0.47, 0.61),
		NumberSequenceKeypoint.new(0.49, 0.99),
		NumberSequenceKeypoint.new(0.51, 0.99),
		NumberSequenceKeypoint.new(0.53, 0.72),
		NumberSequenceKeypoint.new(0.67, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
	v_u_126.Offset = Vector2.new(-1.5, 0)
	v_u_126.Parent = v_u_125
	local v_u_127 = nil
	local v_u_128 = nil
	local v_u_129 = false
	local v_u_130
	if p114 == "Summon" or p114 == "Nav_PLAY" then
		local v131 = v_u_3.Frame(v_u_118, "Spark", 0, 0, 17, 17, v_u_10)
		v131.BackgroundTransparency = 1
		v131.Active = false
		v_u_130 = v131
		v_u_130.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_130.ZIndex = v_u_125.ZIndex + 1
		local v132 = v_u_14
		local v133 = v_u_3.Frame(v_u_130, "Spine", 7, 0, 3, 17, v132 or v_u_10)
		if not v132 then
			v133.BackgroundTransparency = 1
		end
		v133.Active = false
		local v134 = v_u_14
		local v135 = v_u_3.Frame(v_u_130, "Star", 0, 7, 17, 3, v134 or v_u_10)
		if not v134 then
			v135.BackgroundTransparency = 1
		end
		v135.Active = false
		local v136 = v_u_14
		local v137 = v_u_3.Frame(v_u_130, "Core", 5, 5, 7, 7, v136 or v_u_10)
		if not v136 then
			v137.BackgroundTransparency = 1
		end
		v137.Active = false
		local v138 = Instance.new("UIScale")
		v138.Parent = v_u_130
		v138.Scale = 0
	else
		v_u_130 = nil
	end
	local function v_u_143(p139) -- name: draw
		-- upvalues: (ref) v_u_127, (ref) v_u_129, (copy) v_u_117, (ref) v_u_107, (copy) v_u_121, (copy) v_u_118, (copy) v_u_123, (ref) v_u_111, (ref) v_u_106
		local v140 = v_u_127 and 3 or (v_u_129 and -2 or 0)
		local v141 = v_u_127 and (v_u_117 and 0.98 or 0.94) or 1
		local v142 = v_u_127 and 0.72 or (v_u_129 and 0.91 or 1)
		if v_u_107.ReducedMotionEnabled then
			v_u_121.Scale = 1
			v_u_118.Position = UDim2.fromScale(0.5, 0.5)
			v_u_123.BackgroundTransparency = v142
		else
			if p139 ~= v_u_111 then
				v_u_106:Create(v_u_121, p139, {
					["Scale"] = v141
				}):Play()
			end
			v_u_106:Create(v_u_118, p139, {
				["Position"] = UDim2.new(0.5, 0, 0.5, v140)
			}):Play()
			v_u_106:Create(v_u_123, v_u_111, {
				["BackgroundTransparency"] = v142
			}):Play()
		end
	end
	v_u_120.InputBegan:Connect(function(p_u_144)
		-- upvalues: (ref) v_u_127, (ref) v_u_129, (copy) v_u_143, (ref) v_u_109, (ref) v_u_128, (copy) v_u_120, (ref) v_u_110
		local v145 = p_u_144.UserInputType
		if not v_u_127 and (v145 == Enum.UserInputType.MouseButton1 or (v145 == Enum.UserInputType.Touch or p_u_144.KeyCode == Enum.KeyCode.ButtonA)) then
			if v145 == Enum.UserInputType.Touch then
				v_u_129 = false
			end
			v_u_127 = p_u_144
			v_u_143(v_u_109)
			v_u_128 = p_u_144:GetPropertyChangedSignal("UserInputState"):Connect(function()
				-- upvalues: (copy) p_u_144, (ref) v_u_128, (ref) v_u_127, (ref) v_u_120, (ref) v_u_143, (ref) v_u_110
				local v146 = p_u_144.UserInputState
				if v146 == Enum.UserInputState.End or v146 == Enum.UserInputState.Cancel then
					if v_u_128 then
						v_u_128:Disconnect()
						v_u_128 = nil
					end
					v_u_127 = nil
					if v_u_120.Parent then
						v_u_143(v_u_110)
					end
				end
			end)
		end
	end)
	v_u_120.MouseEnter:Connect(function()
		-- upvalues: (ref) v_u_108, (ref) v_u_129, (ref) v_u_127, (copy) v_u_143, (ref) v_u_111
		if v_u_108:GetLastInputType() == Enum.UserInputType.Touch then
			return
		elseif not v_u_129 then
			v_u_129 = true
			if not v_u_127 then
				v_u_143(v_u_111)
			end
		end
	end)
	v_u_120.MouseLeave:Connect(function()
		-- upvalues: (ref) v_u_129, (ref) v_u_127, (copy) v_u_143, (ref) v_u_111
		if v_u_129 then
			v_u_129 = false
			if not v_u_127 then
				v_u_143(v_u_111)
			end
		end
	end)
	local function v149(...) -- name: activate
		-- upvalues: (ref) v_u_127, (ref) v_u_128, (copy) v_u_120, (copy) v_u_143, (ref) v_u_110, (ref) v_u_107, (copy) v_u_126, (ref) v_u_106, (ref) v_u_112, (copy) v_u_125, (ref) v_u_130, (copy) v_u_121, (copy) v_u_117, (copy) p_u_115
		if v_u_127 then
			if v_u_128 then
				v_u_128:Disconnect()
				v_u_128 = nil
			end
			v_u_127 = nil
			if v_u_120.Parent then
				v_u_143(v_u_110)
			end
		end
		if not v_u_107.ReducedMotionEnabled then
			v_u_126.Offset = Vector2.new(-1.35, 0)
			local v147 = v_u_106:Create(v_u_126, v_u_112, {
				["Offset"] = Vector2.new(1.35, 0)
			})
			v_u_125.Visible = true
			v147.Completed:Once(function(p148)
				-- upvalues: (ref) v_u_125
				if p148 == Enum.PlaybackState.Completed and v_u_125.Parent then
					v_u_125.Visible = false
				end
			end)
			v147:Play()
			if v_u_130 then
				v_u_130.Rotation = 0
				v_u_130.Position = UDim2.new(0.74, 0, 0.3, 0)
				v_u_130.UIScale.Scale = 1.45
				v_u_106:Create(v_u_130, v_u_112, {
					["Position"] = nil,
					["Rotation"] = 45,
					["Position"] = UDim2.new(0.91, 0, 0.06, 0)
				}):Play()
				v_u_106:Create(v_u_130.UIScale, v_u_112, {
					["Scale"] = 0
				}):Play()
			end
			if v_u_121.Scale > 0.985 then
				v_u_121.Scale = v_u_117 and 0.98 or 0.955
				v_u_143(v_u_110)
			end
		end
		return p_u_115(...)
	end
	v_u_3.Actions[v_u_120] = v149
	v_u_120.Activated:Connect(v149)
	v_u_120.Destroying:Connect(function()
		-- upvalues: (ref) v_u_128, (ref) v_u_3, (copy) v_u_120
		if v_u_128 then
			v_u_128:Disconnect()
			v_u_128 = nil
		end
		v_u_3.Actions[v_u_120] = nil
	end)
	return v_u_120
end
v_u_6.Press = v_u_150
local v_u_159 = {
	{ "PLAY", "F68A20", function(p151)
			p151:Modes()
		end },
	{ "HUNTERS", "9650D6", function(p152)
			p152.huntersReturn = nil
			p152:Heroes()
		end },
	{ "BAG", "F7CA43", function(p153)
			p153:Inventory()
		end },
	{ "PETS", "327BD1", function(p154)
			p154:Pets()
		end },
	{ "GUILD", "31BD6F", function(p155)
			p155:Guild()
		end },
	{ "MORE", "23C8E0", function(p156)
			p156:More()
		end },
	{ "SHOP", "E9459A", function(p157)
			p157:Shop()
		end },
	{ "SUMMON", "9450D9", function(p158)
			p158:Summon()
		end }
}
local function v_u_170(p_u_160, p161, p_u_162) -- name: nav
	-- upvalues: (copy) v_u_67, (copy) v_u_9, (copy) v_u_2, (copy) v_u_3, (copy) v_u_35, (copy) v_u_150, (copy) v_u_4
	local v163 = p_u_162[1]
	local v164 = v163 == "SUMMON" and "Summon" or "Nav_" .. v163
	local v165, v166 = v_u_67(p_u_160.canvas, v164, v_u_9(p_u_162[2]), "Button")
	local v167 = v_u_2.Assets.Icons
	local v168 = p161 - 1
	local v169 = v_u_3.Icon(v166, v167, v168, 0, 0, 52)
	v169.Name = "Icon"
	if v169:IsA("ImageLabel") then
		v169.ResampleMode = Enum.ResamplerMode.Pixelated
	end
	v_u_35(v166, "Caption", v163, 24)
	v_u_150(v166, v164, function()
		-- upvalues: (copy) p_u_162, (copy) p_u_160
		p_u_162[3](p_u_160)
	end)
	v_u_4.Bind(p_u_160, v165, v163, 19, -8, 7)
end
local function v_u_183(p171, p172, p173, p174, p_u_175) -- name: ctrl
	-- upvalues: (copy) v_u_67, (copy) v_u_150, (copy) v_u_2, (copy) v_u_3, (copy) v_u_35, (copy) v_u_9, (copy) v_u_10
	local v_u_176, v177 = v_u_67(p171.canvas, p172, p_u_175, "Button")
	v_u_150(v177, p172, p174)
	if p172 == "Speed" then
		local v178 = v_u_2.Assets.Glyphs
		local v179 = v_u_3.Icon(v177, v178, 2, 0, 0, 27)
		v179.Name = "SpeedIcon"
		if v179:IsA("ImageLabel") then
			v179.ResampleMode = Enum.ResamplerMode.Pixelated
		end
	end
	local v_u_180 = v_u_35(v177, "Value", p173, p172 == "Speed" and 28 or 24)
	local function v182() -- name: show
		-- upvalues: (copy) v_u_180, (ref) v_u_9, (copy) p_u_175, (copy) v_u_176, (ref) v_u_10
		local v181
		if v_u_180.Text == "MANUAL" or v_u_180.Text == "\224\184\132\224\184\167\224\184\154\224\184\132\224\184\184\224\184\161\224\185\128\224\184\173\224\184\135" then
			v181 = v_u_9("485877")
		elseif v_u_180.Text == "RESUME" or v_u_180.Text == "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\149\224\185\136\224\184\173" then
			v181 = v_u_9("00a984")
		else
			v181 = p_u_175
		end
		v_u_176.Face.Inlay.BackgroundColor3 = v181
		v_u_176.Face.Line.BackgroundColor3 = v181:Lerp(v_u_10, 0.49)
	end
	if p172 ~= "Speed" then
		v_u_180:GetPropertyChangedSignal("Text"):Connect(v182)
	end
	return v_u_180
end
local function v_u_206(p_u_184) -- name: makeSocial
	-- upvalues: (copy) v_u_67, (copy) v_u_9, (copy) v_u_150, (copy) v_u_2, (copy) v_u_3, (copy) v_u_35, (copy) v_u_10, (copy) v_u_15, (copy) v_u_4
	local _, v185 = v_u_67(p_u_184.canvas, "Players", v_u_9("9450D7"), "Button")
	p_u_184.playersButton = v_u_150(v185, "Players", function()
		-- upvalues: (copy) p_u_184
		p_u_184:PlayerList()
	end)
	local v186 = v_u_2.Assets.Glyphs
	local v187 = v_u_3.Icon(v185, v186, 3, 0, 0, 25)
	v187.Name = "PlayersIcon"
	if v187:IsA("ImageLabel") then
		v187.ResampleMode = Enum.ResamplerMode.Pixelated
	end
	v_u_35(v185, "PlayersLabel", "PLAYERS", 22)
	local v188 = v_u_10
	local v189 = v_u_3.Frame(v185, "OnlineCount", 0, 0, 35, 26, v188 or v_u_10)
	if not v188 then
		v189.BackgroundTransparency = 1
	end
	v189.Active = false
	local v190 = v_u_9("5281CA")
	local v191 = v_u_3.Frame(v189, "Core", 2, 2, 1, 1, v190 or v_u_10)
	if not v190 then
		v191.BackgroundTransparency = 1
	end
	v191.Active = false
	v191.Size = UDim2.new(1, -4, 1, -4)
	p_u_184.onlineCount = v_u_35(v189, "Value", "1", 20)
	p_u_184.onlineCount.Size = UDim2.fromScale(1, 1)
	p_u_184.onlineCount.ZIndex = v191.ZIndex + 1
	local _, v192 = v_u_67(p_u_184.canvas, "BattleStats", v_u_9("337AC9"), "Button")
	v_u_150(v192, "BattleStats", function()
		-- upvalues: (copy) p_u_184
		p_u_184:BattleStats()
	end)
	local v193 = v_u_2.Assets.Glyphs
	local v194 = v_u_3.Icon(v192, v193, 6, 0, 0, 25)
	v194.Name = "StatsIcon"
	if v194:IsA("ImageLabel") then
		v194.ResampleMode = Enum.ResamplerMode.Pixelated
	end
	v_u_35(v192, "StatsLabel", "STATS", 22)
	local v195 = v_u_3.Frame(v192, "StatsArrow", 0, 0, 15, 10, v_u_10)
	v195.BackgroundTransparency = 1
	v195.Active = false
	local v196 = v_u_9("BBE8FF")
	local v197 = v_u_3.Frame(v195, "Row", 0, 0, 15, 4, v196 or v_u_10)
	if not v196 then
		v197.BackgroundTransparency = 1
	end
	v197.Active = false
	local v198 = v_u_9("BBE8FF")
	local v199 = v_u_3.Frame(v195, "Row", 3, 3, 9, 4, v198 or v_u_10)
	if not v198 then
		v199.BackgroundTransparency = 1
	end
	v199.Active = false
	local v200 = v_u_9("BBE8FF")
	local v201 = v_u_3.Frame(v195, "Row", 6, 6, 3, 4, v200 or v_u_10)
	if not v200 then
		v201.BackgroundTransparency = 1
	end
	v201.Active = false
	local v202, v203 = v_u_67(p_u_184.canvas, "FriendBoost", v_u_9("496D99"), "Button")
	v_u_150(v203, "FriendBoost", function()
		-- upvalues: (copy) p_u_184
		p_u_184:Friends()
	end)
	local v204 = v_u_2.Assets.Glyphs
	local v205 = v_u_3.Icon(v203, v204, 3, 0, 0, 25)
	v205.Name = "Icon"
	if v205:IsA("ImageLabel") then
		v205.ResampleMode = Enum.ResamplerMode.Pixelated
	end
	p_u_184.friendLabel = v_u_35(v203, "FriendLabel", "FRIENDS", 21)
	p_u_184.friendPct = v_u_35(v203, "GemBoost", "+0%", 19, v_u_15)
	v_u_3.Gem(v203, false, 0, 0, 22)
	v_u_4.Bind(p_u_184, v202, "partyInvite", 19, -8, 5)
end
local function v_u_242(p_u_207) -- name: makeHeader
	-- upvalues: (copy) v_u_67, (copy) v_u_12, (copy) v_u_35, (copy) v_u_16, (copy) v_u_3, (copy) v_u_9, (copy) v_u_10, (copy) v_u_25, (copy) v_u_15, (copy) v_u_17, (copy) v_u_14, (copy) v_u_150, (copy) v_u_183, (copy) v_u_2, (copy) v_u_206
	local _, v208 = v_u_67(p_u_207.canvas, "Level", v_u_12)
	p_u_207.level = v_u_35(v208, "PlayerLevel", "LV 1", 24, v_u_16)
	local v209, v210 = v_u_3.Bar(v208, 0, 0, 190, 29, 0, 1, v_u_9("9651DB"))
	v209.Name = "ExperienceBar"
	v209.BackgroundColor3 = v_u_10
	v_u_25(v210, v_u_9("CB95FF"), v_u_9("743AC5"))
	p_u_207.xpFill = v210
	p_u_207.xp = v_u_35(v209, "Experience", "", 19)
	p_u_207.xp.ZIndex = v210.ZIndex + 1
	local _, v211 = v_u_67(p_u_207.canvas, "Wave", v_u_12)
	local v212 = v_u_3.HunterMarks
	local v213 = v_u_3.Icon(v211, v212, 5, 0, 0, 50)
	v213.Name = "Crest"
	if v213:IsA("ImageLabel") then
		v213.ResampleMode = Enum.ResamplerMode.Pixelated
	end
	local v214 = v_u_9("456087")
	local v215 = v_u_3.Frame(v211, "Divider", 0, 0, 2, 44, v214 or v_u_10)
	if not v214 then
		v215.BackgroundTransparency = 1
	end
	v215.Active = false
	p_u_207.wave = v_u_35(v211, "WaveTitle", "MANHWA PIXEL", 47)
	p_u_207.waveNumber = v_u_35(v211, "WaveNumber", "", 52, v_u_16)
	local v216 = v_u_9("101E38")
	local v217 = v_u_3.Frame(v211, "Strip", 0, 0, 1, 1, v216 or v_u_10)
	if not v216 then
		v217.BackgroundTransparency = 1
	end
	v217.Active = false
	local v218 = v_u_10
	local v219 = v_u_3.Frame(v217, "Line", 0, 0, 1, 3, v218 or v_u_10)
	if not v218 then
		v219.BackgroundTransparency = 1
	end
	v219.Active = false
	v219.Size = UDim2.new(1, 0, 0, 3)
	p_u_207.best = v_u_35(v217, "Best", "BEST 0", 22)
	local v220 = v_u_9("49658A")
	local v221 = v_u_3.Frame(v217, "First", 0, 0, 2, 19, v220 or v_u_10)
	if not v220 then
		v221.BackgroundTransparency = 1
	end
	v221.Active = false
	p_u_207.bossInfo = v_u_35(v217, "BossInfo", "", 22, v_u_9("FF7F80"))
	local v222 = v_u_9("49658A")
	local v223 = v_u_3.Frame(v217, "Second", 0, 0, 2, 19, v222 or v_u_10)
	if not v222 then
		v223.BackgroundTransparency = 1
	end
	v223.Active = false
	p_u_207.power = v_u_35(v217, "Power", "0", 22, v_u_15)
	local _, v224 = v_u_67(p_u_207.canvas, "Currencies", v_u_12)
	v_u_3.Gem(v224, true, 0, 0, 34)
	p_u_207.paid = v_u_35(v224, "Paid", "0", 26, v_u_9("FFADB4"))
	local v225 = v_u_9("50637D")
	local v226 = v_u_3.Frame(v224, "Divider", 0, 0, 2, 32, v225 or v_u_10)
	if not v225 then
		v226.BackgroundTransparency = 1
	end
	v226.Active = false
	v_u_3.Gem(v224, false, 0, 0, 36)
	p_u_207.gems = v_u_35(v224, "Gems", "0", 26, v_u_15)
	local v227 = v_u_10
	local v228 = v_u_3.Frame(v224, "Plus", 0, 0, 49, 44, v227 or v_u_10)
	if not v227 then
		v228.BackgroundTransparency = 1
	end
	v228.Active = false
	local v229 = v_u_17
	local v230 = v_u_3.Frame(v228, "Key", 3, 3, 43, 38, v229 or v_u_10)
	if not v229 then
		v230.BackgroundTransparency = 1
	end
	v230.Active = false
	v230.Size = UDim2.new(1, -6, 1, -7)
	local v231 = v_u_9("7BECAD")
	local v232 = v_u_3.Frame(v230, "Light", 0, 0, 39, 4, v231 or v_u_10)
	if not v231 then
		v232.BackgroundTransparency = 1
	end
	v232.Active = false
	v232.Size = UDim2.new(1, 0, 0, 4)
	local v233 = v_u_9("147555")
	local v234 = v_u_3.Frame(v230, "Base", 0, 0, 39, 4, v233 or v_u_10)
	if not v233 then
		v234.BackgroundTransparency = 1
	end
	v234.Active = false
	v234.Size = UDim2.new(1, 0, 0, 4)
	v230.Base.Position = UDim2.new(0, 0, 1, -4)
	for v235, v236 in ipairs({
		{ 25, 9 },
		{ 9, 25 },
		{ 21, 5 },
		{ 5, 21 }
	}) do
		local v237 = "Plus" .. v235
		local v238 = v236[1]
		local v239 = v236[2]
		local v240 = v235 < 3 and v_u_10 or v_u_14
		local v241 = v_u_3.Frame(v230, v237, 0, 0, v238, v239, v240 or v_u_10)
		if not v240 then
			v241.BackgroundTransparency = 1
		end
		v241.Active = false
		v241.AnchorPoint = Vector2.new(0.5, 0.5)
		v241.Position = UDim2.fromScale(0.5, 0.5)
		v241.ZIndex = v230.ZIndex + v235
	end
	v_u_150(v224, "CurrencyShop", function()
		-- upvalues: (copy) p_u_207
		p_u_207:Shop()
	end)
	p_u_207.pause = v_u_183(p_u_207, "Pause", "PAUSE", function()
		-- upvalues: (copy) p_u_207
		if p_u_207.riftBattle or p_u_207.b then
			p_u_207:Request("Pause")
		else
			p_u_207:Modes()
		end
	end, v_u_9("9850D9"))
	p_u_207.speed = v_u_183(p_u_207, "Speed", "1x", function()
		-- upvalues: (copy) p_u_207, (ref) v_u_2
		if p_u_207.p then
			p_u_207:Request("Setting", {
				["key"] = "speed",
				["value"] = nil,
				["value"] = v_u_2.NextSpeed(p_u_207.p, p_u_207:ControlValue("speed"))
			})
		end
	end, v_u_9("1DCCDF"))
	p_u_207.auto = v_u_183(p_u_207, "Auto", "AUTO", function()
		-- upvalues: (copy) p_u_207
		if p_u_207.p then
			p_u_207:Request("Setting", {
				["key"] = "auto",
				["value"] = nil,
				["value"] = not p_u_207:ControlValue("auto")
			})
		end
	end, v_u_9("32C371"))
	v_u_206(p_u_207)
end
local v_u_243 = {
	["chung"] = { 0.84, -9 },
	["cheon"] = { 0.84, -9 },
	["yuri"] = { 0.85, -8 },
	["johan"] = { 0.86, -9 },
	["ran"] = { 0.76, -6 },
	["hwaryun"] = { 0.79, -6 },
	["minbyung"] = { 0.84, -8 }
}
local function v_u_261(p244, p245, p246, p247) -- name: showPortrait
	-- upvalues: (copy) v_u_243, (copy) v_u_3
	local v248 = v_u_243[p245]
	local v249 = p246 and p245 == "cheon" and { 0.72, -5 } or v248
	local v250 = p246 and p245 == "sage" and { 0.78, -9 } or v249
	if p246 and p245 == "minbyung" then
		v250 = nil
	end
	local v251
	if p246 then
		if p247 == "enryu" then
			v251 = false
		else
			v251 = ({
				["gun"] = { 1.26, 0, 0.045 },
				["sage"] = { 1.18, 0.18, -0.026 },
				["jooheon"] = { 1.19, 0.1, 0.02 },
				["enryu"] = { 1.22, 0.065, 0.035 }
			})[p245]
		end
	else
		v251 = p246
	end
	local v252 = p244.Parent.Size.X.Offset
	local v253
	if v251 then
		local v254 = v252 * v251[1]
		v253 = math.round(v254) or v252
	else
		v253 = v252
	end
	p244:SetAttribute("BoxSize", v253)
	local v255 = "BoxX"
	local v256
	if v251 then
		local v257 = (v252 - v253) * 0.5 - v251[3] * v253
		v256 = math.round(v257) or 0
	else
		v256 = 0
	end
	p244:SetAttribute(v255, v256)
	p244:SetAttribute("PortraitCrop", v251 and 0.59 or (v250 and (v250[1] or 0.63) or 0.63))
	local v258 = "BoxY"
	local v259
	if v251 then
		local v260 = v253 * v251[2]
		v259 = 2 - math.round(v260)
		if v259 then
			p244:SetAttribute(v258, v259)
			v_u_3.UpdatePortrait(p244, p245, p246, nil, p247)
		else
			v259 = v250 and v250[2] or -2
			p244:SetAttribute(v258, v259)
			v_u_3.UpdatePortrait(p244, p245, p246, nil, p247)
		end
	else
		v259 = v250 and v250[2] or -2
		p244:SetAttribute(v258, v259)
		v_u_3.UpdatePortrait(p244, p245, p246, nil, p247)
		return
	end
end
local v_u_262 = {
	v_u_9("30435B"),
	v_u_9("25466C"),
	v_u_9("3B3062"),
	v_u_9("522A48"),
	v_u_9("3B2454"),
	v_u_9("362139")
}
local function v_u_271(p263, p264) -- name: rarity
	-- upvalues: (copy) v_u_2, (copy) v_u_9, (copy) v_u_5, (copy) v_u_262, (copy) v_u_12, (copy) v_u_14, (copy) v_u_10, (copy) v_u_7, (copy) v_u_3, (copy) v_u_107
	local v265 = v_u_2.Heroes[p264].r
	if p263.rank ~= v265 then
		local v266 = v_u_2.Rarity[v265]
		local v267 = p263.shell
		p263.rank = v265
		v267:SetAttribute("RarityRank", v265)
		v267:SetAttribute("RarityName", v266.name)
		v267.Face.Line.BackgroundColor3 = v_u_9(v266.color)
		v_u_5.weight(v267.Face.Line, nil, v_u_9(v266.color))
		local v268 = v_u_262[v265] or v_u_12
		v267.Face.Inlay.BackgroundColor3 = v268
		local v269 = p263.portrait.Parent
		v269.BackgroundColor3 = v_u_14
		v269.UIGradient.Color = ColorSequence.new(v_u_10, v268:Lerp(v_u_9(v266.color), 0.32))
		p263.rarity.Text = v_u_7.text(p263, v266.name)
		p263.rarity.TextColor3 = v265 == 4 and v_u_9("FF849A") or (v265 == 5 and v_u_9("FF96CB") or v_u_9(v266.color):Lerp(v_u_14, 0.32))
		local v270 = (p263.rank == 4 or p263.rank == 5) and true or p263.rank == 6
		p263.band.Visible = v270
		v_u_3.RarityBand(p263.band, p263.rank, v270, not v_u_107.ReducedMotionEnabled)
		v_u_5.gloss(p263.portrait.Parent, p263.rank == 6)
	end
end
local function v_u_293(p_u_272, p_u_273) -- name: makeCard
	-- upvalues: (copy) v_u_67, (copy) v_u_12, (copy) v_u_150, (copy) v_u_11, (copy) v_u_3, (copy) v_u_10, (copy) v_u_9, (copy) v_u_14, (copy) v_u_35, (copy) v_u_19, (copy) v_u_15, (copy) v_u_17, (copy) v_u_18, (copy) v_u_25, (copy) v_u_16
	local v274, v275 = v_u_67(p_u_272.canvas, "HeroSlot" .. p_u_273, v_u_12, "Card")
	local v276 = v_u_150(v275, "SlotAction", function()
		-- upvalues: (copy) p_u_272, (copy) p_u_273
		p_u_272:TapCard(p_u_273)
	end)
	local v277 = v_u_11
	local v278 = v_u_3.Frame(v275, "PortraitSlot", 14, 14, 84, 86, v277 or v_u_10)
	if not v277 then
		v278.BackgroundTransparency = 1
	end
	v278.Active = false
	v278.ClipsDescendants = true
	local v279 = Instance.new("UIGradient")
	v279.Color = ColorSequence.new(v_u_9("081229"), v_u_9("243357"))
	v279.Rotation = 65
	v279.Parent = v278
	v278.BackgroundColor3 = v_u_14
	local v280 = v_u_3.Portrait(v278, "shadow", 0, -2, 84, false, 0.63)
	v280.ResampleMode = Enum.ResamplerMode.Pixelated
	local v281 = v_u_35(v275, "Rarity", "", 16, v_u_14, v_u_19)
	local v282 = v_u_35(v275, "HunterName", "HUNTER", 23, v_u_14, Enum.TextXAlignment.Left)
	local v283 = v_u_35(v275, "HunterLevel", "LV1", 19, v_u_15, Enum.TextXAlignment.Right)
	local v284, v285 = v_u_3.Bar(v275, 0, 0, 183, 23, 1, 1, v_u_17)
	local v286, v287 = v_u_3.Bar(v275, 0, 0, 183, 18, 0, 100, v_u_18)
	v284.Name = "HP"
	v286.Name = "Energy"
	v284.BackgroundColor3 = v_u_10
	v286.BackgroundColor3 = v_u_10
	v_u_25(v285, v_u_9("62D590"), v_u_9("259750"))
	v_u_25(v287, v_u_9("69AEF1"), v_u_9("245FBC"))
	local v288 = v_u_35(v284, "Health", "", 20)
	local v289 = v_u_35(v286, "Ready", "", 17)
	v288.ZIndex = v285.ZIndex + 1
	v289.ZIndex = v287.ZIndex + 1
	local v290 = v_u_35(v275, "AwakeTag", "AWK", 19, v_u_16)
	local v291 = v_u_35(v275, "ActiveGrade", "", 19, v_u_16)
	for _, v292 in ipairs({ v290, v291 }) do
		v292.BackgroundTransparency = 1
		v292.ZIndex = v275.ZIndex + 5
		v292.Visible = false
	end
	v274.Visible = false
	return {
		["shell"] = v274,
		["index"] = p_u_273,
		["band"] = v274.Face.RarityEdge,
		["portrait"] = v280,
		["name"] = v282,
		["level"] = v283,
		["hp"] = v288,
		["hpFill"] = v285,
		["energyFill"] = v287,
		["ready"] = v289,
		["awakeTag"] = v290,
		["gradeTag"] = v291,
		["rarity"] = v281,
		["action"] = v_u_3.Actions[v276]
	}
end
function v_u_6.Mount(p_u_294) -- name: Mount
	-- upvalues: (copy) v_u_242, (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_10, (copy) v_u_4, (copy) v_u_9, (copy) v_u_14, (copy) v_u_19, (copy) v_u_8, (copy) v_u_159, (copy) v_u_170, (copy) v_u_293, (copy) v_u_107, (copy) v_u_5, (copy) v_u_7, (copy) v_u_6
	v_u_242(p_u_294)
	if v_u_2.Winter or v_u_1:FindFirstChild("NYLastHour") then
		local v295 = v_u_3.Frame(p_u_294.canvas, "ChristmasHUD", 0, 0, 194, 57, v_u_10)
		p_u_294.train = v295
		v295.Visible = false
		if v_u_2.Winter then
			v_u_4.Bind(p_u_294, v295, "winterLocker", 19, -10, 9)
		end
		local v296 = require(v_u_1.MenuKit)
		v296.Button(v295, "TrainEvent", "", 2, 2, 190, 53, function()
			-- upvalues: (ref) v_u_1, (copy) p_u_294
			require(v_u_1.NYMenu).Events(p_u_294)
		end, v_u_9("13736f"), 19)
		if v_u_2.Winter then
			p_u_294.trainGift = v_u_2.Winter.art(v295, "Present", 4, 12, 6, 4, 48)
			p_u_294.trainGift.ZIndex = v295.ZIndex + 7
		end
		local v297 = v296.Text(v295, "EventText", "EVENT", 54, 3, 136, 51, 20, v_u_14, Enum.TextXAlignment.Center)
		v297.ZIndex = v295.ZIndex + 8
		p_u_294.trainText = v297
		local v298 = Instance.new("UIScale")
		v298.Parent = v295
		p_u_294.trainScale = v298
		if v_u_2.Winter then
			task.defer(require(v_u_1.WinterMenu).listen, p_u_294)
		end
	end
	local v299, v300 = v_u_3.FoodHUD(p_u_294.canvas, p_u_294, false)
	p_u_294.foodHUD = v299
	p_u_294.foodTimer = v300
	local v301 = p_u_294.canvas
	local v302, v303 = v_u_9("ff8899")
	local v304 = v_u_3.Text(v301, "", 0, 0, 1, 1, 16, v302 or v_u_14, v303 or v_u_19)
	v304.Name = "SaveWarning"
	v304.TextScaled = true
	local v305 = Instance.new("UITextSizeConstraint")
	v305.MaxTextSize = 16
	v305.MinTextSize = 1
	v305:SetAttribute("HudBaseSize", 16)
	v305.Parent = v304
	local v306 = Instance.new("UIStroke")
	v306.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	v306.Color = v_u_10
	v306.Thickness = 1.5
	v306.LineJoinMode = Enum.LineJoinMode.Miter
	v306.Parent = v304
	v304.Position = v_u_8(0, 0)
	v304.Size = v_u_8(185, 23)
	p_u_294.status = v304
	p_u_294.status.Visible = false
	for v307, v308 in ipairs(v_u_159) do
		v_u_170(p_u_294, v307, v308)
	end
	p_u_294.cards = {}
	p_u_294.cards[1] = v_u_293(p_u_294, 1)
	p_u_294.cards[2] = v_u_293(p_u_294, 2)
	p_u_294.cards[3] = v_u_293(p_u_294, 3)
	p_u_294.cards[4] = v_u_293(p_u_294, 4)
	local v_u_311 = v_u_107:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
		-- upvalues: (copy) p_u_294, (ref) v_u_3, (ref) v_u_107, (ref) v_u_5
		for _, v309 in p_u_294.cards do
			if not v309.rank then
				continue
			end
			local v310 = (v309.rank == 4 or v309.rank == 5) and true or v309.rank == 6
			v309.band.Visible = v310
			v_u_3.RarityBand(v309.band, v309.rank, v310, not v_u_107.ReducedMotionEnabled)
			v_u_5.gloss(v309.portrait.Parent, v309.rank == 6)
		end
	end)
	p_u_294.canvas.Destroying:Connect(function()
		-- upvalues: (copy) v_u_311
		v_u_311:Disconnect()
	end)
	p_u_294.canvas:SetAttribute("BattleHudVersion", 530)
	p_u_294.canvas:SetAttribute("HudSurfaceVersion", 547)
	p_u_294.hudCaptionCaps = {}
	for _, v312 in p_u_294.canvas:GetDescendants() do
		if not v312:IsA("UITextSizeConstraint") then
			continue
		end
		local v313 = v312:GetAttribute("HudBaseSize")
		if not v313 then
			continue
		end
		p_u_294.hudCaptionCaps[v312] = v313
	end
	v_u_7.init(p_u_294)
	p_u_294.battleHudMounted = true
	p_u_294.gui:GetAttributeChangedSignal("ThaiText"):Connect(function()
		-- upvalues: (ref) v_u_7, (copy) p_u_294, (ref) v_u_6
		v_u_7.switch(p_u_294)
		if p_u_294.p and p_u_294.battleHint then
			p_u_294:HUD()
		end
		local v314 = p_u_294.canvas:FindFirstChildOfClass("UIScale")
		if v314 and p_u_294.designWidth then
			v_u_6.Layout(p_u_294, v314.Scale)
		end
	end)
end
local function v_u_326(p315) -- name: setWaveBox
	-- upvalues: (copy) v_u_8
	local v316 = p315.waveSize
	if v316 then
		local v317 = p315.waveNumber.Visible
		local v318 = p315.wave
		local v319 = v316.x
		local v320 = (v317 and v316.split or v316.w) - v316.x - 11
		local v321 = v316.h - 5
		v318.Position = v_u_8(v319, 5)
		v318.Size = v_u_8(v320, v321)
		local v322 = p315.waveNumber
		local v323 = v316.split
		local v324 = v316.w - v316.split - 11
		local v325 = v316.h - 5
		v322.Position = v_u_8(v323, 5)
		v322.Size = v_u_8(v324, v325)
	end
end
function v_u_6.Wave(p327, p328) -- name: Wave
	-- upvalues: (copy) v_u_326, (copy) v_u_7
	local v329 = p328 and (p328.mode == "infinite" and p328.secretStage ~= "fight") and true or false
	if p327.waveNumber.Visible ~= v329 then
		p327.waveNumber.Visible = v329
		v_u_326(p327)
	end
	if v329 then
		p327.wave.Text = v_u_7.text(p327, "WAVE")
		local v330 = p327.waveNumber
		local v331 = p328.wave
		v330.Text = tostring(v331)
	end
end
function v_u_6.Experience(p332, p333) -- name: Experience
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v334 = v_u_2.PlayerNeed(p333.level)
	local v335 = p332.hudSmall
	p332.level.Text = (p332.hudThai and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " or "LV ") .. p333.level
	p332.xp.Text = v_u_3.Integer(p333.xp) .. (v335 and "/" or " / ") .. v_u_3.Integer(v334) .. " XP"
	local v336 = p332.xpFill
	local v337 = p333.xp / math.max(1, v334)
	local v338 = math.clamp(v337, 0, 1)
	v336.Size = UDim2.new(v338, v338 * -4, 1, -4)
end
local function v_u_345(p339) -- name: fitGear
	-- upvalues: (copy) v_u_8
	if p339.gearButtons then
		local v340 = p339.shell.Size.X.Offset
		local v341 = p339.index == 1 and v340 - 176
		if not v341 then
			if p339.index == 4 then
				v341 = 5
			else
				local v342 = (v340 - 171) / 2
				v341 = math.floor(v342)
			end
		end
		for v343, v344 in ipairs(p339.gearButtons) do
			v344.frame.Position = v_u_8(v341 + (v343 - 1) * 89, -40)
		end
		p339.gearLayout = p339.gearButtons
	end
end
local function v_u_359(p346) -- name: tags
	-- upvalues: (copy) v_u_8
	local v347
	if p346.gradeTag.Visible then
		local v348 = p346.ps * 0.361
		v347 = math.floor(v348) or 0
	else
		v347 = 0
	end
	local v349 = p346.awakeTag.Visible and (p346.ps - v347 or 0) or 0
	local v350 = p346.awakeTag
	local v351 = p346.pad
	local v352 = p346.tagY
	local v353 = p346.tagH
	v350.Position = v_u_8(v351, v352)
	v350.Size = v_u_8(v349, v353)
	local v354 = p346.gradeTag
	local v355 = p346.pad + v349
	local v356 = p346.tagY
	local v357 = p346.awakeTag.Visible and v347 and v347 or p346.ps
	local v358 = p346.tagH
	v354.Position = v_u_8(v355, v356)
	v354.Size = v_u_8(v357, v358)
end
local function v_u_375(p360) -- name: arrangeBadges
	-- upvalues: (copy) v_u_8, (copy) v_u_3
	local v361 = p360.badges
	if v361 then
		v361.Position = v_u_8(p360.badgeX, p360.badgeY)
		local v362 = v361:GetAttribute("StarRank")
		if v362 and (v362 >= 1 and v362 < 8) then
			local v363 = v361.Size.Y.Offset * 2 + 6
			local v364 = p360.badgeWidth - v363
			local v365 = math.max(v362, v364)
			local v366, v367 = v_u_3.StarFit(v362, v361.Size.Y.Offset + 1, v365)
			for v368 = 1, v362 do
				local v369 = v361["RankStar_" .. v368]
				local v370 = (v368 - 1) * v367
				local v371 = v363 + math.floor(v370)
				local v372 = (v361.Size.Y.Offset - v366) / 2
				v369.Position = v_u_8(v371, (math.floor(v372)))
				v369.Size = v_u_8(v366, v366)
			end
			local v373 = v_u_8
			local v374 = (v362 - 1) * v367
			v361.Size = v373(v363 + math.floor(v374) + v366, v361.Size.Y.Offset)
		end
	else
		return
	end
end
local function v_u_419(p376, p377, p378, p379, p380, p381) -- name: fitCard
	-- upvalues: (copy) v_u_105, (copy) v_u_8, (copy) v_u_359, (copy) v_u_261, (copy) v_u_375, (copy) v_u_3, (copy) v_u_345
	if p376.width ~= p377 or (p376.tall ~= p378 or (p376.thai ~= p380 or (p376.small ~= p379 or p376.density ~= p381))) then
		p376.width = p377
		p376.tall = p378
		p376.small = p379
		p376.thai = p380
		p376.density = p381
		v_u_105(p376.shell, p377, p378, p381)
		local v382 = 3 * p381
		local v383 = math.round(v382)
		local v384 = 4 * p381
		local v385 = v383 + math.round(v384)
		local v386 = 2 * p381
		local v387 = math.round(v386)
		local v388 = (v385 + math.max(1, v387)) / p381
		local v389 = math.ceil(v388) + 2
		local v390 = math.max(12, v389)
		local v391 = p378 - v390 * 2
		local v392 = v391 - 20
		local v393 = p377 * 0.323
		local v394 = math.floor(v393)
		local v395 = math.min(v392, v394)
		local v396 = v390 + v395 + 5
		local v397 = p377 - v396 - v390
		local v398 = v390 + 25 + 25
		local v399 = v397 * 0.37
		local v400 = math.floor(v399)
		local v401 = math.min(p380 and 62 or 50, v400)
		local v402 = v391 - 25 - 25 - 27 - 2
		local v403 = p376.portrait.Parent
		v403.Position = v_u_8(v390, v390)
		v403.Size = v_u_8(v395, v395)
		p376.pad = v390
		p376.ps = v395
		p376.tagH = p380 and 23 or 21
		p376.tagY = v390 + v395 - p376.tagH
		v_u_359(p376)
		if p376.hunterKey then
			v_u_261(p376.portrait, p376.hunterKey, p376.hunterAwake, p376.look)
		end
		if p376.crestIcon then
			p376.crestIcon.Position = v_u_8(v395 - 27, 0)
		end
		local v404 = p376.name
		local v405 = v397 - v401 - 2
		v404.Position = v_u_8(v396, v390)
		v404.Size = v_u_8(v405, 25)
		local v406 = p376.level
		v406.Position = v_u_8(p377 - v390 - v401, v390)
		v406.Size = v_u_8(v401, 25)
		local v407 = p376.rarity
		local v408 = v390 + v395
		local v409 = v391 - v395
		v407.Position = v_u_8(v390, v408)
		v407.Size = v_u_8(v395, v409)
		p376.badgeX = v396
		p376.badgeY = v390 + 25 + 2
		p376.badgeWidth = v397
		v_u_375(p376)
		local v410 = p376.hp.Parent
		v410.Position = v_u_8(v396, v398)
		v410.Size = v_u_8(v397, 27)
		local v411 = p376.hp
		local v412 = v397 - 6
		v411.Position = v_u_8(3, 0)
		v411.Size = v_u_8(v412, 27)
		local v413 = p376.ready.Parent
		v413.Position = v_u_8(v396, v398 + 27 + 2)
		v413.Size = v_u_8(v397, v402)
		local v414 = p376.ready
		local v415 = v397 - 4
		v414.Position = v_u_8(2, 0)
		v414.Size = v_u_8(v415, v402)
		if p376.shownMaxHP then
			local v416 = p376.hp
			local v417 = p376.shownHP
			local v418 = p376.shownMaxHP
			v416.Text = v_u_3.Integer(v417) .. (p376.small and "/" or " / ") .. v_u_3.Integer(v418)
		end
		v_u_345(p376)
	end
end
function v_u_6.Card(p420, p421, p422, p423, p424) -- name: Card
	-- upvalues: (copy) v_u_359, (copy) v_u_345, (copy) v_u_3, (copy) v_u_8, (copy) v_u_271, (copy) v_u_375, (copy) v_u_261
	local v425 = p422.grade or 0
	if p420.hunterAwake ~= p424 or p420.grade ~= v425 then
		p420.grade = v425
		p420.gradeTag.Visible = v425 > 0
		p420.gradeTag.Text = "+" .. v425
		p420.awakeTag.Visible = p424 == true
		v_u_359(p420)
	end
	if p420.gearButtons ~= p420.gearLayout then
		v_u_345(p420)
	end
	if p420.crestId ~= p422.crest then
		v_u_3.HudCrest(p420, p422.crest, false)
		if p420.crestIcon then
			p420.crestIcon.Position = v_u_8(p420.ps - 27, 0)
			p420.crestIcon.ZIndex = p420.portrait.ZIndex + 2
		end
	end
	if p420.hunterKey ~= p423 or (p420.hunterAwake ~= p424 or p420.look ~= p421.look) then
		if p420.badges then
			p420.badges:Destroy()
		end
		v_u_271(p420, p423)
		p420.badges = v_u_3.Badges(p420.name.Parent, p423, p424, p420.badgeX, p420.badgeY, 20, p420.action, p420.badgeWidth)
		v_u_375(p420)
		v_u_261(p420.portrait, p423, p424, p421.look)
		p420.look = p421.look
		p420.hunterKey = p423
		p420.hunterAwake = p424
	end
	local v426 = p421.hp or 0
	local v427 = p421.maxHp or 1
	local v428 = p421.energy or 0
	if p420.shownHP ~= v426 or p420.shownMaxHP ~= v427 then
		p420.hp.Text = v_u_3.Integer(v426) .. (p420.small and "/" or " / ") .. v_u_3.Integer(v427)
		local v429 = p420.hpFill
		local v430 = v426 / math.max(1, v427)
		local v431 = math.clamp(v430, 0, 1)
		v429.Size = UDim2.new(v431, v431 * -4, 1, -4)
		p420.shownHP = v426
		p420.shownMaxHP = v427
	end
	if p420.shownEnergy ~= v428 then
		local v432 = p420.energyFill
		local v433 = v428 / 100
		local v434 = math.clamp(v433, 0, 1)
		v432.Size = UDim2.new(v434, v434 * -4, 1, -4)
		p420.shownEnergy = v428
	end
end
function v_u_6.SetScale(p435, p436) -- name: SetScale
	local v437 = p435:FindFirstChild("HudScale")
	if not v437 then
		v437 = Instance.new("UIScale")
		v437.Name = "HudScale"
		v437.Parent = p435
	end
	v437.Scale = p436
end
function v_u_6.LayoutNotice(p438) -- name: LayoutNotice
	-- upvalues: (copy) v_u_6
	local v439 = p438.toast
	if v439 then
		local v440 = p438.toastOverModal ~= false
		local v441 = p438.overlay ~= nil
		local v442 = p438.designWidth or 1280
		local v443 = v441 and 1 or (p438.hudZoom or 1)
		local v444 = 0
		local v445 = 0
		if not v441 then
			local v446 = (p438.hudDock and (p438.hudDock.x or 110) or 110) + 10
			local v447 = p438.tradeInvite
			if v447 and (v447.Parent and v447.Visible) then
				v445 = v446 + v447.Size.X.Offset
			else
				if p438.gearNotice and p438.gearNotice.holder.Visible then
					v445 = v446 + p438.gearNotice.holder.Size.X.Offset
				end
				if p438.crestNotice and p438.crestNotice.holder.Visible then
					v444 = v446 + p438.crestNotice.holder.Size.X.Offset
				end
			end
			if v444 > 0 or v445 > 0 then
				v444 = math.max(v444, v446)
				v445 = math.max(v445, v446)
			end
		end
		if p438.toastLayoutZoom ~= v443 or (p438.toastLayoutWidth ~= v442 or (p438.toastLayoutOver ~= v440 or (p438.toastLayoutOverlay ~= v441 or (p438.noticeLeft ~= v444 or p438.noticeRight ~= v445)))) then
			p438.noticeLeft = v444
			p438.noticeRight = v445
			p438.toastLayoutZoom = v443
			v_u_6.SetScale(v439, v443)
			p438.toastLayoutWidth = v442
			p438.toastLayoutOver = v440
			p438.toastLayoutOverlay = v441
			local v448 = p438.canvas.AbsoluteSize.X / v442
			local v449 = math.max(0.45, v448)
			local v450 = v439:FindFirstChildOfClass("UITextSizeConstraint")
			local v451, v452, v453, v454
			if v440 then
				if v441 then
					local v455 = v442 - 335
					v451 = math.max(300, v455)
					local v456 = 21 / v449
					local v457 = math.floor(v456)
					v452 = math.clamp(v457, 18, 44)
					local v458 = 15 / v449
					local v459 = math.round(v458)
					local v460 = math.max(20, v459)
					v453 = math.min(v452, v460)
					v454 = 0
				else
					local v461 = v442 - 335
					v451 = math.max(300, v461)
					v452 = 48
					v454 = 215
					v453 = 22
				end
			else
				v452 = 32
				v454 = 182
				v453 = 18
				v451 = 490
			end
			if not v441 then
				local v462 = p438.hudNoticeFloor or 0
				v454 = math.max(v454, v462)
			end
			local v463 = (v442 - v451 * v443) * 0.5
			if v444 > 0 or v445 > 0 then
				local v464 = (v442 - v444 - v445) / v443
				local v465 = math.floor(v464)
				local v466 = math.max(1, v465)
				v451 = math.min(v451, v466)
				local v467 = v442 - v445 - v451 * v443
				local v468 = math.max(v444, v467)
				v463 = math.clamp(v463, v444, v468)
			end
			v439.Size = UDim2.fromOffset(v451, v452)
			v439.Position = UDim2.fromOffset(math.round(v463), v454)
			if v450 then
				v450.MaxTextSize = v453
			end
		end
	else
		return
	end
end
function v_u_6.Dock(p469, p470) -- name: Dock
	-- upvalues: (copy) v_u_8, (copy) v_u_6
	local v471 = p469.hudDock
	if v471 then
		p470.AnchorPoint = Vector2.zero
		local v472 = v471.x
		local v473 = v471.y
		local v474 = v471.k
		local v475 = v471.w / p470.Size.X.Offset
		local v476 = math.min(v474, v475)
		p470.Position = v_u_8(math.round(v472), (math.round(v473)))
		v_u_6.SetScale(p470, v476)
	end
end
local function v_u_513(p477, p478, p479, p480) -- name: fitSocial
	-- upvalues: (copy) v_u_8
	local v481 = (p480 - 4) / 2
	local v482 = math.floor(v481)
	local v483 = p479 < 190 and 18 or 24
	if p478 == 1 then
		local v484 = p477.PlayersIcon
		local v485 = v483 / 2
		v484.Position = v_u_8(6, v482 - math.floor(v485))
		v484.Size = v_u_8(v483, v483)
		local v486 = p477.PlayersLabel
		local v487 = v483 + 7
		local v488 = p479 - v483 - 55
		local v489 = p480 - 7
		v486.Position = v_u_8(v487, 1)
		v486.Size = v_u_8(v488, v489)
		local v490 = p477.OnlineCount
		local v491 = p479 - 44
		local v492 = p480 - 16
		v490.Position = v_u_8(v491, 6)
		v490.Size = v_u_8(35, v492)
		return
	elseif p478 == 2 then
		local v493 = p477.StatsIcon
		local v494 = v483 / 2
		v493.Position = v_u_8(6, v482 - math.floor(v494))
		v493.Size = v_u_8(v483, v483)
		local v495 = p477.StatsLabel
		local v496 = v483 + 7
		local v497 = p479 - v483 - 39
		local v498 = p480 - 7
		v495.Position = v_u_8(v496, 1)
		v495.Size = v_u_8(v497, v498)
		p477.StatsArrow.Position = v_u_8(p479 - 26, v482 - 5)
	else
		local v499 = p477.Icon
		local v500 = v483 / 2
		v499.Position = v_u_8(6, v482 - math.floor(v500))
		v499.Size = v_u_8(v483, v483)
		local v501 = p479 < 190 and 17 or 22
		local v502 = p479 < 174 and 33 or 39
		local v503 = p479 - v501 - 8
		local v504 = p477.GemIcon
		local v505 = v501 / 2
		v504.Position = v_u_8(v503, v482 - math.floor(v505))
		v504.Size = v_u_8(v501, v501)
		local v506 = p477.GemBoost
		local v507 = v503 - v502 - 2
		local v508 = p480 - 7
		v506.Position = v_u_8(v507, 1)
		v506.Size = v_u_8(v502, v508)
		local v509 = p477.FriendLabel
		local v510 = v483 + 7
		local v511 = v503 - v502 - v483 - 10
		local v512 = p480 - 7
		v509.Position = v_u_8(v510, 1)
		v509.Size = v_u_8(v511, v512)
	end
end
function v_u_6.LayoutStorage(p514) -- name: LayoutStorage
	-- upvalues: (copy) v_u_6
	local v515 = p514.storageWarning
	local v516 = p514.hudWarningTop or 150
	local v517 = p514.hudZoom or 1
	if v515 then
		v515.Position = UDim2.new(0.5, 0, 0, v516)
		v_u_6.SetScale(v515, v517)
	end
	if v515 and v515.Visible then
		local v518 = v516 + 48 * v517 + 6
		v516 = math.ceil(v518) or v516
	end
	p514.hudNoticeFloor = v516
	p514.toastLayoutWidth = nil
	if p514.toast then
		v_u_6.LayoutNotice(p514)
	end
end
function v_u_6.Layout(p519, p520) -- name: Layout
	-- upvalues: (copy) v_u_107, (copy) v_u_1, (copy) v_u_8, (copy) v_u_6, (copy) v_u_105, (copy) v_u_326, (copy) v_u_513, (copy) v_u_159, (copy) v_u_419
	if not p519.battleHudMounted or p520 <= 0 then
		return
	end
	local v_u_521 = p519.canvas
	local v522 = p519.designWidth / 1280
	local v523 = p519.designHeight / 720
	local v_u_524 = math.min(v522, v523, 1.35)
	if v_u_524 <= 0 then
		return
	end
	local v_u_525 = p520 * v_u_524
	local v526 = p519.designWidth / v_u_524
	local v527 = math.floor(v526)
	local v528 = p519.designHeight / v_u_524
	local v529 = math.floor(v528)
	local v_u_530 = p519.gui.AbsoluteSize.Y < 550 and true or p519.gui.AbsoluteSize.X < 950
	local v531 = p519.gui:GetAttribute("ThaiText") == true
	local v_u_532 = v_u_530 and 0.85 or 0.82
	local v_u_533 = v_u_524 * v_u_532
	p519.hudZoom = v_u_532
	p519.toastLayoutWidth = nil
	for v534, v535 in pairs(p519.hudCaptionCaps) do
		local v536
		if v531 and not v_u_530 then
			v536 = v535 < 28 and 1.3 or 1.12
		elseif v531 then
			v536 = v535 < 28 and 1.67 or 1.22
		else
			v536 = v_u_530 and (v535 < 28 and 1.28 or 1.12) or 1
		end
		local v537 = v535 * v536 * v_u_525
		local v538 = math.round(v537)
		v534.MaxTextSize = math.max(7, v538)
		local v539 = v534.Parent
		if v539 then
			v539 = v534.Parent:FindFirstChild("LetterEdge")
		end
		if not v539 then
			continue
		end
		local v540 = (v535 >= 40 and 2.8 or (v535 >= 23 and 2.1 or (v535 >= 20 and 1.7 or 1.42))) * v_u_525 * v_u_532 * (v531 and 0.87 or 1)
		v539.Thickness = math.clamp(v540, 1, 3.3)
	end
	local v541 = v_u_107.TopbarInset
	local v542 = (v529 - 3 - 130 + 130 * (1 - v_u_532)) * v_u_524
	local v543 = v542 - 40 * v_u_533
	local v544 = p519.designHeight - v543 + 13 - 130
	local v545 = math.ceil(v544)
	p519.hudFieldLift = math.max(0, v545)
	if p519.background then
		require(v_u_1.SceneTransition).Layout(p519)
	end
	local v_u_546 = 8
	local v547 = v541.Min.X / v_u_525
	local v548 = math.ceil(v547)
	local v549 = v541.Max.Y / v_u_525
	local v550 = math.ceil(v549)
	local v551 = v529 - 10 - 130 - 8
	local v552 = v550 + 8
	local v553 = math.max(v552, 104)
	local v554 = v548 + 9
	local v555 = v527 * 0.126
	local v556 = math.floor(v555)
	local v557 = math.max(v554, v556)
	local v_u_558 = v527 - 10
	if v541.Max.X > 0 then
		local v559 = v541.Max.X / v_u_525
		local v560 = math.floor(v559) - 10
		v_u_558 = math.min(v_u_558, v560)
	end
	if v_u_558 - v557 < 832 then
		local v561 = v550 + 8
		v_u_546 = math.max(v_u_546, v561)
		v_u_558 = v527 - 10
		v557 = 121
	end
	local v562 = v_u_558 - v557 - 16
	local v563, v564, v565
	if v562 < 1070 then
		local v566 = v562 * 0.307
		v563 = math.floor(v566)
		if not v563 then
			v564 = v527 * 0.262
			v565 = math.floor(v564)
			v563 = math.min(396, v565)
		end
	else
		v564 = v527 * 0.262
		v565 = math.floor(v564)
		v563 = math.min(396, v565)
	end
	local v567 = (v527 - v563) / 2
	local v568 = math.floor(v567)
	local v569 = v562 * 0.247
	local v570 = math.floor(v569)
	local v571 = v557 + math.min(270, v570) + 8
	local v572 = math.max(v568, v571)
	local v573 = v572 - v557 - 8
	local v574 = math.min(326, v573)
	local v575 = v_u_558 - v572 - v563 - 8
	local v576 = math.min(375, v575)
	local function v599(p577, p578, p579, p580, p581, p582, p583) -- name: layout
		-- upvalues: (copy) v_u_521, (ref) v_u_558, (ref) v_u_546, (copy) v_u_532, (copy) v_u_524, (copy) v_u_533, (ref) v_u_8, (ref) v_u_6, (ref) v_u_105, (copy) v_u_525, (copy) v_u_530
		local v584 = v_u_521[p577]
		local v585 = p582 or v_u_558
		local v586 = p583 or v_u_546
		local v587 = (v585 + (p578 - v585) * v_u_532) * v_u_524
		local v588 = (v586 + (p579 - v586) * v_u_532) * v_u_524
		local v589 = v_u_533
		v584.Position = v_u_8(math.round(v587), (math.round(v588)))
		v_u_6.SetScale(v584, v589)
		v_u_105(v584, p580, p581, v_u_525 * v_u_532)
		local v590 = v584:FindFirstChildWhichIsA("TextButton")
		if v590 then
			local v591
			if v_u_530 then
				local v592 = p580 == 103 and 5 or 2
				local v593 = p580 * (1 / v_u_532 - 1) * 0.5
				local v594 = math.round(v593)
				v591 = math.min(v592, v594) or 0
			else
				v591 = 0
			end
			local v595
			if v_u_530 then
				local v596 = p580 == 103 and 5 or 1
				local v597 = p581 * (1 / v_u_532 - 1) * 0.5
				local v598 = math.round(v597)
				v595 = math.min(v596, v598) or 0
			else
				v595 = 0
			end
			v590.Position = v_u_8(-v591, -v595)
			v590.Size = UDim2.new(1, 2 * v591, 1, 2 * v595)
		end
		return v584.Face.Content
	end
	v599("Level", v557, v_u_546, v574, 64, v557)
	if p519.train then
		p519.trainScale.Scale = v_u_533
		p519.train.Position = v_u_8(v557 * v_u_524, (v_u_546 + 73 * v_u_532) * v_u_524)
	end
	local v600 = v574 * 0.32
	local v601 = math.floor(v600)
	local v602 = v531 and 38 or 30
	local v603 = p519.level
	local v604 = (64 - v602) / 2
	local v605 = math.floor(v604)
	local v606 = v601 - 5
	v603.Position = v_u_8(7, v605)
	v603.Size = v_u_8(v606, v602)
	local v607 = p519.xp.Parent
	local v608 = v601 + 4
	local v609 = v574 - v601 - 13
	v607.Position = v_u_8(v608, 12)
	v607.Size = v_u_8(v609, 40)
	local v610 = v531 and 31 or 22
	local v611 = p519.xp
	local v612 = (40 - v610) / 2
	local v613 = math.floor(v612)
	local v614 = v574 - v601 - (v_u_530 and 17 or 21)
	v611.Position = v_u_8(v_u_530 and 2 or 4, v613)
	v611.Size = v_u_8(v614, v610)
	p519.hudSmall = v_u_530 or v531
	if p519.p then
		v_u_6.Experience(p519, p519.p)
	end
	local v615 = v_u_546 + 64 + 4
	local v616 = v599("Wave", v572, v_u_546, v563, 122, v572 + v563 / 2)
	local v617 = v616.Crest
	v617.Position = v_u_8(10, 17)
	v617.Size = v_u_8(50, 50)
	local v618 = v616.Divider
	v618.Position = v_u_8(71, 13)
	v618.Size = v_u_8(4, 58)
	local v619 = {
		["x"] = 77,
		["split"] = nil,
		["w"] = nil,
		["h"] = 80
	}
	local v620 = (v563 - 71) * 0.578
	v619.split = math.floor(v620) + 71
	v619.w = v563
	p519.waveSize = v619
	v_u_326(p519)
	local v621 = v616.Strip
	local v622 = v563 - 18
	v621.Position = v_u_8(9, 78)
	v621.Size = v_u_8(v622, 35)
	local v623 = v563 * 0.342
	local v624 = math.floor(v623)
	local v625 = v563 * 0.742
	local v626 = math.floor(v625)
	local v627 = v621.First
	v627.Position = v_u_8(v624 - 9, 8)
	v627.Size = v_u_8(3, 20)
	local v628 = v621.Second
	v628.Position = v_u_8(v626 - 9, 8)
	v628.Size = v_u_8(3, 20)
	local v629 = v531 and 32 or 24
	local v630 = (34 - v629) / 2
	local v631 = math.floor(v630)
	local v632 = p519.best
	local v633 = v624 - 12
	v632.Position = v_u_8(2, v631)
	v632.Size = v_u_8(v633, v629)
	local v634 = p519.bossInfo
	local v635 = v624 - 5
	local v636 = v626 - v624 - 7
	v634.Position = v_u_8(v635, v631)
	v634.Size = v_u_8(v636, v629)
	local v637 = p519.power
	local v638 = v626 - 4
	local v639 = v563 - v626 - 14
	v637.Position = v_u_8(v638, 0)
	v637.Size = v_u_8(v639, 35)
	local v640 = v599("Currencies", v_u_558 - v576, v_u_546, v576, 64)
	local v641 = v576 * 0.29
	local v642 = math.floor(v641)
	local v643 = math.max(93, v642)
	local v644 = v640.MoonGemIcon
	v644.Position = v_u_8(11, 15)
	v644.Size = v_u_8(34, 34)
	local v645 = p519.paid
	local v646 = v643 - 48
	v645.Position = v_u_8(46, 5)
	v645.Size = v_u_8(v646, 54)
	local v647 = v640.Divider
	v647.Position = v_u_8(v643, 14)
	v647.Size = v_u_8(4, 36)
	local v648 = v640.GemIcon
	v648.Position = v_u_8(v643 + 6, 14)
	v648.Size = v_u_8(36, 36)
	local v649 = p519.gems
	local v650 = v643 + 45
	local v651 = v576 - v643 - 107
	v649.Position = v_u_8(v650, 4)
	v649.Size = v_u_8(v651, 56)
	local v652 = v640.Plus
	v652.Position = v_u_8(v576 - 58, 8)
	v652.Size = v_u_8(49, 48)
	local v653 = v575 * 0.405
	local v654 = math.floor(v653)
	local v655 = math.min(201, v654)
	local v656 = v_u_558 - v655
	local v657 = v656 - 6 - (v572 + v563 + 8)
	local v658 = math.min(335, v657)
	local v659 = v656 - v658 - 6
	local v660 = (v658 - 8) / 3
	local v661 = math.floor(v660)
	for v662, v663 in ipairs({ "Pause", "Speed", "Auto" }) do
		local v664
		if v662 == 3 then
			v664 = v658 - (v661 + 4) * 2 or v661
		else
			v664 = v661
		end
		local v665 = v599(v663, v659 + (v662 - 1) * (v661 + 4), v615, v664, 54)
		if v662 == 2 then
			local v666 = v664 * 0.329
			local v667 = math.floor(v666)
			local v668 = math.min(30, v667)
			local v669 = v665.SpeedIcon
			local v670 = (54 - v668 - 4) / 2
			v669.Position = v_u_8(6, (math.floor(v670)))
			v669.Size = v_u_8(v668, v668)
			local v671 = v665.Value
			local v672 = v668 + 6
			local v673 = v664 - v668 - 15
			v671.Position = v_u_8(v672, 2)
			v671.Size = v_u_8(v673, 46)
		else
			local v674 = v665.Value
			local v675 = v664 - 10
			v674.Position = v_u_8(4, 2)
			v674.Size = v_u_8(v675, 46)
		end
	end
	for v676, v677 in ipairs({ "Players", "BattleStats", "FriendBoost" }) do
		v_u_513(v599(v677, v656, v615 + (v676 - 1) * 46, v655, 43), v676, v655, 43)
	end
	local v678 = v615 + 129 + 6 + 8
	for v679, v680 in ipairs(v_u_159) do
		local v681 = v679 <= 4
		local v682 = v681 and v553 and v553 or v678
		local v683 = v681 and 10 or v527 - 10 - 103
		local v684 = (v551 - v682 - 3 * (v681 and 16 or 6)) / 4
		local v685 = math.floor(v684)
		local v686 = math.min(v685, v681 and 106 or 94)
		local v687 = (v679 - 1) % 4 * (v551 - v682 - v686) / 3
		local v688 = v682 + math.floor(v687)
		local v689 = v599(v679 == 8 and "Summon" or "Nav_" .. v680[1], v683, v688, 103, v686, v681 and 10 or v527 - 10, v688 + v686 / 2)
		local v690 = v686 - 24 - 12
		local v691 = math.min(v690, 95)
		local v692 = v689.Icon
		local v693 = (103 - v691) * 0.5
		v692.Position = v_u_8(math.floor(v693) - 1, 4)
		v692.Size = v_u_8(v691, v691)
		local v694 = v531 and 29 or 24
		local v695 = v689.Caption
		v695.Position = v_u_8(4, v686 - v694 - (v531 and 7 or 9))
		v695.Size = v_u_8(93, v694)
	end
	local v696 = (v527 - 20 - 24) / 4
	local v697 = math.floor(v696)
	local v698 = math.min(294, v697) * 4
	local v699 = (v527 - v698 - 24) / 2
	for v700, v701 in ipairs(p519.cards) do
		local v702 = v698 * (v700 - 1) / 4
		local v703 = v699 + math.floor(v702) + (v700 - 1) * 8
		local v704 = v698 * v700 / 4
		local v705 = math.floor(v704)
		local v706 = v698 * (v700 - 1) / 4
		local v707 = v705 - math.floor(v706)
		local v708 = v701.shell
		local v709 = (v527 * 0.5 + (v703 - v527 * 0.5) * v_u_532) * v_u_524
		v708.Position = v_u_8(math.round(v709), (math.round(v542)))
		v_u_6.SetScale(v708, v_u_533)
		v_u_419(v701, v707, 130, v_u_530 or v531, v531, v_u_525 * v_u_532)
	end
	local v710 = 10 + 103 * v_u_532 + 8
	local v711 = v572 + v563 / 2
	local v712 = v_u_546 + 122 * v_u_532
	local v713 = v711 + v563 * v_u_532 / 2 + 8
	local v714 = {
		["x"] = v710 * v_u_524
	}
	local v715 = v550 + 8
	local v716 = UNNAMED_12970367447673722136 + 64 * v_u_532 + 8
	v714.y = math.max(v715, v716) * v_u_524
	v714.w = (v711 - v563 * v_u_532 / 2 - v710 - 8) * v_u_524
	v714.k = v_u_533
	p519.hudDock = v714
	if p519.autoSummonDock then
		v_u_6.Dock(p519, p519.autoSummonDock)
	end
	local v717 = p519.foodTimer
	local v718 = v713 * v_u_524
	local v719 = (v712 + 8) * v_u_524
	local v720 = v658 / 218
	local v721 = v_u_533 * math.min(1, v720)
	v717.Position = v_u_8(math.round(v718), (math.round(v719)))
	v_u_6.SetScale(v717, v721)
	local v722 = p519.status
	local v723 = v713 * v_u_524
	local v724 = (v712 + 8 + 42 * v_u_532) * v_u_524
	local v725 = v658 / 185
	local v726 = v_u_533 * math.min(1, v725)
	v722.Position = v_u_8(math.round(v723), (math.round(v724)))
	v_u_6.SetScale(v722, v726)
	if p519.battleHint then
		local v727 = v563 * v_u_524
		local v728 = math.floor(v727)
		local v729 = math.min(520, v728)
		p519.battleHint.Size = v_u_8(v729, 34)
		local v730 = p519.battleHint
		local v731 = v711 * v_u_524 - v729 * v_u_532 / 2
		local v732 = (v712 + 4) * v_u_524
		v730.Position = v_u_8(math.round(v731), (math.round(v732)))
		v_u_6.SetScale(v730, v_u_532)
	end
	local v733 = (v712 + 4) * v_u_524 + 34 * v_u_532 + 6
	local v734 = (UNNAMED_12970367447673722136 + 64 + 4) * v_u_524
	local v735 = math.max(v733, v734)
	p519.hudWarningTop = math.ceil(v735)
	v_u_6.LayoutStorage(p519)
	if p519.cutin then
		local v736 = p519.designWidth - 100
		local v737 = (p519.designWidth - 2 * v710 * v_u_524) / v_u_532
		local v738 = math.min(v736, v737)
		p519.hudCutinWidth = math.floor(v738)
		p519.hudCutinTop = (v_u_546 + (v615 + 129 + 6 - v_u_546) * v_u_532 + 8) * v_u_524
		v_u_6.SetScale(p519.cutin, v_u_532)
		if p519.tradeInvite and p519.tradeInvite.Parent then
			p519.tradeInvite.Position = UDim2.new(1, -p519.hudDock.x, 0, p519.hudCutinTop)
		end
	end
	if p519.combat then
		v_u_6.SetScale(p519.combat.bossBanner, v_u_532)
		for _, v739 in pairs(p519.combat.views) do
			v_u_6.SetScale(v739.healthFrame, v_u_532)
		end
	end
end
function v_u_6.Health(p740, p741) -- name: Health
	-- upvalues: (copy) v_u_3
	if not p740.wideBoss then
		return v_u_3.Number(p741.hp)
	end
	local v742 = v_u_3.Integer(p741.hp) .. " / " .. v_u_3.Integer(p741.maxHp)
	if #v742 > 23 then
		v742 = v_u_3.Number(p741.hp) .. " / " .. v_u_3.Number(p741.maxHp)
	end
	return v742
end
function v_u_6.Vitals(p743, p744, p745) -- name: Vitals
	-- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_25, (copy) v_u_9, (copy) v_u_17, (copy) v_u_18
	local v746 = p743.data.boss
	if v746 then
		v746 = p743.data.side == 2
	end
	if v746 then
		for _, v747 in ipairs(p745.units) do
			if v747.side ~= 2 or (v747.id == p743.data.id or v747.hp <= 0) then
				continue
			end
			v746 = false
		end
	end
	p743.wideBoss = v746
	local v748 = v746 and 258 or 92
	local v749 = v746 and 25 or 17
	local v750 = 85 - v748 / 2
	local v751 = p743.bar.Position.Y.Offset + (v746 and -8 or -1)
	p743.hpWidth = v748 - 4
	p743.hpHeight = v749 - 4
	p743.bar.Position = v_u_8(v750, v751)
	p743.bar.Size = v_u_8(v748, v749)
	p743.bar.BackgroundColor3 = v_u_10
	p743.hp.Size = v_u_8(v748 - 4, v749)
	p743.hp.Position = v_u_8(2, 0)
	p743.hp.TextScaled = true
	p743.hp.ZIndex = p743.fill.ZIndex + 1
	p743.hp:RemoveTag("Readable")
	p743.hp.TextStrokeTransparency = 0.999
	local v752 = p743.hp
	local v753 = Instance.new("UIStroke")
	v753.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	v753.Color = v_u_10
	v753.Thickness = 1.5
	v753.LineJoinMode = Enum.LineJoinMode.Miter
	v753.Parent = v752
	local v754 = Instance.new("UITextSizeConstraint")
	v754.MaxTextSize = v746 and 19 or 14
	v754.Parent = p743.hp
	local v755 = p743.data.side == 1
	v_u_25(p743.fill, v755 and v_u_9("57faad") or v_u_9("ff5861"), v755 and v_u_17 or v_u_9("d61942"))
	v_u_25(p743.ef, v_u_9("8bf3ff"), v_u_18)
	p743.energy.Position = v_u_8(v750, v751 + v749)
	p743.energy.Size = v_u_8(v748, 8)
	if v746 then
		p744.Position = v_u_8(v750 - 25, v751)
		p744.Size = v_u_8(23, 23)
	end
end
return v_u_6
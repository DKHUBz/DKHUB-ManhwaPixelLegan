-- Path : ReplicatedStorage.ManhwaPixel.Hunters546
local v1 = script.Parent
local v_u_2 = require(v1.GameData)
local v_u_3 = require(v1.Widgets)
local v_u_4 = require(v1.LootNotices)
local v_u_5 = require(v1.HunterDrag)
local v_u_6 = require(v1.PixelWindowFrame)
local v_u_7 = require(v1.RarityDepth)
local v_u_8 = game:GetService("TweenService")
local v9 = {}
local v_u_10 = Color3.fromHex
local v_u_11 = UDim2.fromOffset
local v_u_12 = math.round
local v_u_13 = {
	"all",
	"ranged",
	"tank",
	"fighter",
	"healer",
	"support"
}
local v_u_14 = {
	"all",
	"fire",
	"water",
	"nature",
	"light",
	"dark"
}
local v_u_15 = { "RAREST", "LEVEL", "NAME" }
local v_u_16 = { "\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129", "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165", "\224\184\138\224\184\183\224\185\136\224\184\173" }
local v_u_17 = {
	"FRONT L",
	"FRONT R",
	"BACK R",
	"BACK L"
}
local v_u_18 = {
	"\224\184\171\224\184\153\224\185\137\224\184\178\224\184\139\224\185\137\224\184\178\224\184\162",
	"\224\184\171\224\184\153\224\185\137\224\184\178\224\184\130\224\184\167\224\184\178",
	"\224\184\171\224\184\165\224\184\177\224\184\135\224\184\130\224\184\167\224\184\178",
	"\224\184\171\224\184\165\224\184\177\224\184\135\224\184\139\224\185\137\224\184\178\224\184\162"
}
function v9.open(p_u_19, p_u_20, p_u_21, p_u_22) -- name: open
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_12, (copy) v_u_10, (copy) v_u_11, (copy) v_u_6, (copy) v_u_8, (copy) v_u_7, (copy) v_u_4, (copy) v_u_5, (copy) v_u_17, (copy) v_u_18, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15, (copy) v_u_16
	if p_u_19.p then
		local v_u_23 = p_u_19.gui
		local v24 = p_u_19.canvas
		local v_u_25 = p_u_19.p
		local v_u_26 = v_u_23:GetAttribute("ThaiText")
		local v27 = p_u_19.huntersCache
		if v27 then
			if v27.overlay ~= p_u_19.overlay and v27.show(v_u_26) then
				return
			end
			p_u_19.huntersCache = nil
			v27.overlay:SetAttribute("KeepAlive", nil)
			if v27.overlay ~= p_u_19.overlay then
				v27.overlay:Destroy()
			end
		end
		local v28 = p_u_19.overlay
		if v28 then
			v28 = p_u_19.overlay:GetAttribute("ReferenceTitle") == "HUNTERS"
		end
		local v29
		if v28 then
			v29 = p_u_19.overlay:FindFirstChild("HunterGrid", true)
		else
			v29 = v28
		end
		local v_u_30
		if v29 then
			local v31 = v29.CanvasPosition.Y
			local v32 = v29:GetAttribute("RowPitch") or 1
			v_u_30 = v31 / math.max(1, v32) or 0
		else
			v_u_30 = 0
		end
		if not v_u_2.CanPreset(v_u_25, p_u_19.inspectTeamSlot) then
			p_u_19.inspectTeamSlot = v_u_25.teamSlot
		end
		local v33 = v_u_25.teams[p_u_19.inspectTeamSlot]
		if not (p_u_19.selectedHunter and (v_u_2.IsHeroEnabled(p_u_19.selectedHunter) and v_u_25.heroes[p_u_19.selectedHunter])) then
			p_u_19.selectedHunter = v33[1] or p_u_20(p_u_19, true, "all", "all", "", 1)[1]
		end
		p_u_19.heroRole = p_u_19.heroRole or 1
		p_u_19.heroElement = p_u_19.heroElement or 1
		p_u_19.heroSort = p_u_19.heroSort or 1
		p_u_19:Close(true)
		local v_u_34 = v_u_3.Frame(v24, "ModalOverlay", 0, 0, 0, 0, v_u_3.C.bg)
		v_u_34.Active = true
		v_u_34.ZIndex = 100
		v_u_34.Size = UDim2.fromScale(1, 1)
		v_u_34:SetAttribute("ReferenceTitle", "HUNTERS")
		v_u_34:SetAttribute("NativeCoordinates", true)
		if v_u_26 then
			v_u_34.AutoLocalize = false
		end
		v_u_34:SetAttribute("HuntersLayout", 546)
		p_u_19.overlay = v_u_34
		p_u_19.modalPage = "heroes"
		v_u_3.CoverBattle(p_u_19, v_u_34)
		local v_u_35 = p_u_19.battleCover == v_u_34
		local function v37() -- name: active
			-- upvalues: (copy) p_u_19, (copy) v_u_34
			local v36
			if p_u_19.overlay == v_u_34 then
				v36 = v_u_34.Parent ~= nil
			else
				v36 = false
			end
			return v36
		end
		local v_u_38
		if v_u_26 then
			v_u_38 = game:GetService("LocalizationService").ManhwaPixelTranslations:GetTranslator("th-th")
		else
			v_u_38 = v_u_26
		end
		local v_u_39 = {}
		local function v_u_44(p40, p41) -- name: L
			-- upvalues: (copy) v_u_26, (copy) v_u_39, (copy) v_u_38, (copy) v_u_34
			if not v_u_26 then
				return p40
			end
			if p41 then
				return p41
			end
			if v_u_39[p40] == nil then
				local v42 = require(script.Parent.UD1Locale).th(p40)
				local v43 = v_u_39
				if v42 == p40 or not v42 then
					v42 = v_u_38:Translate(v_u_34, p40)
				end
				v43[p40] = v42
			end
			return v_u_39[p40]
		end
		local v_u_45 = v_u_23.AbsoluteSize
		local v_u_46 = v_u_45.Y < 545 and true or v_u_45.X < 1000
		local v47 = game:GetService("GuiService").TopbarInset
		local v48
		if v_u_46 then
			local v49 = v47.Max.Y
			local v50 = math.ceil(v49) - 6
			v48 = math.max(8, v50) or 16
		else
			v48 = 16
		end
		local v51 = (v_u_45.X - (v_u_46 and 26 or 72)) / 1480
		local v52 = (v_u_45.Y - v48 - (v_u_46 and 5 or 16)) / 718
		local v53 = math.min(v51, v52, 1.6)
		local v_u_54 = math.max(0.15, v53)
		local v55 = (v_u_45.X - (v_u_46 and 26 or 72)) / (v_u_54 * 1480)
		local v_u_56 = math.min(v55, v_u_46 and (v_u_26 and 1.25 or 1.165) or 1.03)
		local v57 = v_u_12(1480 * v_u_54 * v_u_56)
		local v58 = v_u_12(718 * v_u_54)
		local v59 = v_u_12((v_u_45.X - v57) / 2)
		local v60 = v_u_12((v_u_45.Y - v58) / 2)
		local v61 = math.max(v48, v60)
		local v_u_62 = v_u_10("060C20")
		local v_u_63 = v_u_10("182943")
		local v_u_64 = v_u_10("F7FBFF")
		local v_u_65 = v_u_10("CADDF4")
		local v_u_66 = v_u_10("76E4FF")
		local v_u_67 = v_u_10("FFCF65")
		local v_u_68 = v_u_10("5CF1BC")
		local v_u_69 = v_u_10("2667B6")
		local v_u_70 = v_u_10("334C72")
		local v_u_71 = v_u_10("7247BF")
		local function v_u_79(p72, p73, p74) -- name: grad
			local v75 = {}
			for v76, v77 in p73 do
				v75[v76] = ColorSequenceKeypoint.new((v76 - 1) / (#p73 - 1), v77)
			end
			local v78 = Instance.new("UIGradient")
			v78.Color = ColorSequence.new(v75)
			v78.Rotation = p74 or 90
			p72.BackgroundColor3 = Color3.new(1, 1, 1)
			v78.Parent = p72
			return v78
		end
		local function v_u_102(p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91) -- name: rawText
			-- upvalues: (copy) v_u_26, (copy) v_u_64, (ref) v_u_11, (ref) v_u_12, (copy) v_u_46, (copy) v_u_54, (ref) v_u_10
			local v92 = Instance.new("TextLabel")
			v92.Name = p81
			local v93 = v_u_26 and p82 == "" and true or p82:find("[\224][\184-\185]") ~= nil
			v92.Font = v93 and Enum.Font.BuilderSansBold or Enum.Font.Arcade
			if v_u_26 and p82 ~= "" then
				v92:SetAttribute("NativeFixedFont", true)
			end
			v92.Text = p82
			v92.TextStrokeTransparency = 1
			v92.AutoLocalize = not v_u_26
			v92.TextColor3 = p88 or v_u_64
			v92.BackgroundTransparency = 1
			v92.ZIndex = p90 or 8
			v92.TextXAlignment = Enum.TextXAlignment[p89 or "Center"]
			v92.AnchorPoint = Vector2.zero
			v92.Position = v_u_11(v_u_12(p83), (v_u_12(p84)))
			v92.Size = v_u_11(v_u_12(p85), (v_u_12(p86)))
			if p91 then
				v92.TextScaled = false
				v92.TextWrapped = false
				v92.TextSize = p91
				v100 = Instance.new("UIStroke")
				v100.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
				v100.LineJoinMode = Enum.LineJoinMode.Miter
				v100.Color = v_u_10("050818")
				v101 = v_u_54 * (p87 >= 24 and 1.9 or 1.28) * (v93 and 0.78 or 1)
				v100.Thickness = math.max(0.8, v101)
				v100.Parent = v92
				v92.Parent = p80
				return v92
			end
			v92.TextScaled = true
			local v94 = Instance.new("UITextSizeConstraint")
			v94.MinTextSize = 1
			local v95, v96, v97, v98
			if v93 and v_u_46 then
				local v99 = v_u_12(p87 * 1.72 * v_u_54)
				v95 = math.max(13, v99)
				if v95 then
					v94.MaxTextSize = v95
					v94.Parent = v92
				else
					v96 = v_u_46 and 8 or 10
					if v93 then
						v97 = v_u_46 and 1.11 or 1.39
					else
						v97 = v_u_26 and not v_u_46 and 1.13 or 1
					end
					v98 = v_u_12(p87 * v97 * (v_u_46 and 1.19 or 1) * v_u_54)
					v95 = math.max(v96, v98)
					v94.MaxTextSize = v95
					v94.Parent = v92
				end
			else
				v96 = v_u_46 and 8 or 10
				if v93 then
					v97 = v_u_46 and 1.11 or 1.39
				else
					v97 = v_u_26 and not v_u_46 and 1.13 or 1
				end
				v98 = v_u_12(p87 * v97 * (v_u_46 and 1.19 or 1) * v_u_54)
				v95 = math.max(v96, v98)
				v94.MaxTextSize = v95
				v94.Parent = v92
			end
			local v100 = Instance.new("UIStroke")
			v100.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
			v100.LineJoinMode = Enum.LineJoinMode.Miter
			v100.Color = v_u_10("050818")
			local v101 = v_u_54 * (p87 >= 24 and 1.9 or 1.28) * (v93 and 0.78 or 1)
			v100.Thickness = math.max(0.8, v101)
			v100.Parent = v92
			v92.Parent = p80
			return v92
		end
		local function v_u_129(p103, p104, p105, p106, p107, p108, p109, p110) -- name: panelBox
			-- upvalues: (copy) v_u_62, (copy) v_u_54, (copy) v_u_56, (ref) v_u_12, (ref) v_u_11, (ref) v_u_10, (copy) v_u_63
			local v111 = v_u_62
			local v112 = v_u_12(p105 * v_u_54 * v_u_56)
			local v113 = v_u_12(p106 * v_u_54)
			local v114 = v_u_12(p107 * v_u_54 * v_u_56)
			local v115 = v_u_12(p108 * v_u_54)
			local v116 = Instance.new("Frame")
			v116.Name = p104
			v116.BorderSizePixel = 0
			v116.Active = false
			v116.Selectable = false
			v116.AnchorPoint = Vector2.zero
			v116.Position = v_u_11(v_u_12(v112), (v_u_12(v113)))
			v116.Size = v_u_11(v_u_12(v114), (v_u_12(v115)))
			v116.ZIndex = 2
			v116.BackgroundColor3 = v111 or v_u_62
			v116.BackgroundTransparency = v111 and 0 or 1
			v116.Parent = p103
			local v117 = v_u_12(2 * v_u_54)
			local v118 = math.max(1, v117)
			local v119 = p110 or v_u_10("415B82")
			local v120 = v116.Size.X.Offset - 2 * v118
			local v121 = v116.Size.Y.Offset - 2 * v118
			local v122 = Instance.new("Frame")
			v122.Name = "Trim"
			v122.BorderSizePixel = 0
			v122.Active = false
			v122.Selectable = false
			v122.AnchorPoint = Vector2.zero
			v122.Position = v_u_11(v_u_12(v118), (v_u_12(v118)))
			v122.Size = v_u_11(v_u_12(v120), (v_u_12(v121)))
			v122.ZIndex = 0
			v122.BackgroundColor3 = v119 or v_u_62
			v122.BackgroundTransparency = v119 and 0 or 1
			v122.Parent = v116
			local v123 = v_u_12(2 * v_u_54)
			local v124 = v118 + math.max(1, v123)
			local v125 = p109 or v_u_63
			local v126 = v116.Size.X.Offset - 2 * v124
			local v127 = v116.Size.Y.Offset - 2 * v124
			local v128 = Instance.new("Frame")
			v128.Name = "Panel"
			v128.BorderSizePixel = 0
			v128.Active = false
			v128.Selectable = false
			v128.AnchorPoint = Vector2.zero
			v128.Position = v_u_11(v_u_12(v124), (v_u_12(v124)))
			v128.Size = v_u_11(v_u_12(v126), (v_u_12(v127)))
			v128.ZIndex = 1
			v128.BackgroundColor3 = v125 or v_u_62
			v128.BackgroundTransparency = v125 and 0 or 1
			v128.Parent = v116
			return v116
		end
		local v130 = v_u_45.X
		local v131 = v_u_45.Y
		local v132 = Instance.new("Frame")
		v132.Name = "Pixels"
		v132.BorderSizePixel = 0
		v132.Active = false
		v132.Selectable = false
		v132.AnchorPoint = Vector2.zero
		v132.Position = v_u_11(0, 0)
		v132.Size = v_u_11(v_u_12(v130), (v_u_12(v131)))
		v132.ZIndex = 1
		v132.BackgroundColor3 = v_u_62
		v132.BackgroundTransparency = 1
		v132.Parent = v_u_34
		local v133 = Instance.new("UIScale")
		v133.Scale = 1 / v24:FindFirstChildOfClass("UIScale").Scale
		v133.Parent = v132
		local v134 = v_u_23.AbsolutePosition - v_u_34.AbsolutePosition
		local v135 = UDim2.fromScale
		local v136 = v134.X
		local v137 = v_u_34.AbsoluteSize.X
		local v138 = v136 / math.max(1, v137)
		local v139 = v134.Y
		local v140 = v_u_34.AbsoluteSize.Y
		v132.Position = v135(v138, v139 / math.max(1, v140))
		local v141 = Instance.new("ImageLabel")
		v141.Name = "Arena"
		v141.Image = v_u_2.Assets.Infinite
		v141.Size = UDim2.fromScale(1, 1)
		v141.ResampleMode = Enum.ResamplerMode.Pixelated
		v141.ScaleType = Enum.ScaleType.Crop
		v141.BackgroundTransparency = 1
		v141.ImageColor3 = v_u_10("505A77")
		v141.Parent = v132
		local v142 = Instance.new("Frame")
		v142.Name = "Modal"
		v142.BorderSizePixel = 0
		v142.Active = false
		v142.Selectable = false
		v142.AnchorPoint = Vector2.zero
		v142.Position = v_u_11(v_u_12(v59), (v_u_12(v61)))
		v142.Size = v_u_11(v_u_12(v57), (v_u_12(v58)))
		v142.ZIndex = 3
		v142.BackgroundColor3 = v_u_62
		v142.BackgroundTransparency = 1
		v142.Parent = v132
		local v143 = v_u_54 * 0.82
		local v144 = math.max(0.35, v143)
		local v145 = v_u_12(v57 / v144)
		local v146 = v_u_12(v58 / v144)
		local v147 = Instance.new("Frame")
		v147.Name = "Frame546"
		v147.BorderSizePixel = 0
		v147.Active = false
		v147.Selectable = false
		v147.AnchorPoint = Vector2.zero
		v147.Position = v_u_11(0, 0)
		v147.Size = v_u_11(v_u_12(v145), (v_u_12(v146)))
		v147.ZIndex = 2
		v147.BackgroundColor3 = v_u_62
		v147.BackgroundTransparency = 1
		v147.Parent = v142
		local v148 = Instance.new("UIScale")
		v148.Scale = v144
		v148.Parent = v147
		v_u_6.Static(v147, v_u_10("647CC0"), v_u_10("111E38"))
		local v149 = Instance.new("Frame")
		v149.Name = "ReferenceBody"
		v149.BorderSizePixel = 0
		v149.Active = false
		v149.Selectable = false
		v149.AnchorPoint = Vector2.zero
		v149.Position = v_u_11(0, 0)
		v149.Size = v_u_11(v_u_12(v57), (v_u_12(v58)))
		v149.ZIndex = 6
		v149.BackgroundColor3 = v_u_62
		v149.BackgroundTransparency = 1
		v149.Parent = v142
		if not v28 then
			if p_u_19.audio then
				p_u_19.audio:Play("open")
			end
			v141.ImageTransparency = 0.28
			v_u_8:Create(v141, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				["ImageTransparency"] = 0
			}):Play()
		end
		local function v_u_152() -- name: reflow
			-- upvalues: (copy) p_u_19, (copy) v_u_34
			local v150
			if p_u_19.overlay == v_u_34 then
				v150 = v_u_34.Parent ~= nil
			else
				v150 = false
			end
			if v150 and not v_u_34:GetAttribute("Reflow") then
				v_u_34:SetAttribute("Reflow", true)
				task.defer(function()
					-- upvalues: (ref) p_u_19, (ref) v_u_34
					local v151
					if p_u_19.overlay == v_u_34 then
						v151 = v_u_34.Parent ~= nil
					else
						v151 = false
					end
					if v151 then
						p_u_19:Heroes()
					end
				end)
			end
		end
		p_u_19.nativeReflow = v_u_152
		local v_u_153 = v_u_23:GetAttributeChangedSignal("ThaiText"):Connect(v_u_152)
		v_u_34.Destroying:Once(function()
			-- upvalues: (copy) v_u_153
			v_u_153:Disconnect()
		end)
		local function v_u_176(p154, p_u_155, p_u_156) -- name: target
			-- upvalues: (copy) p_u_19, (copy) v_u_34, (ref) v_u_3, (ref) v_u_11, (ref) v_u_8, (copy) v_u_54, (ref) v_u_12
			local v_u_157 = Instance.new("TextButton")
			v_u_157.Name = p154.Name
			v_u_157.Text = ""
			v_u_157.AutoButtonColor = false
			v_u_157.BackgroundTransparency = 1
			v_u_157.Size = UDim2.fromScale(1, 1)
			v_u_157.ZIndex = 45
			v_u_157.Parent = p154
			local function v159() -- name: action
				-- upvalues: (ref) p_u_19, (ref) v_u_34, (copy) v_u_157, (copy) p_u_155
				local v158
				if p_u_19.overlay == v_u_34 then
					v158 = v_u_34.Parent ~= nil
				else
					v158 = false
				end
				if v158 and (v_u_157.Parent and not p_u_19.busy) then
					p_u_155(v_u_157)
				end
			end
			v_u_3.Actions[v_u_157] = v159
			v_u_157.Activated:Connect(v159)
			local v_u_160 = nil
			if p_u_156 then
				local v_u_161 = p_u_156.Position
				local v_u_162 = false
				v_u_157.MouseEnter:Connect(function()
					-- upvalues: (ref) v_u_162, (ref) v_u_160, (copy) p_u_156, (copy) v_u_161, (ref) v_u_11, (ref) v_u_8
					v_u_162 = true
					if not v_u_160 and p_u_156.Parent then
						local v163 = p_u_156
						local v164 = {
							["Position"] = v_u_161 + v_u_11(0, -1)
						}
						v_u_8:Create(v163, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v164):Play()
					end
				end)
				v_u_157.MouseLeave:Connect(function()
					-- upvalues: (ref) v_u_162, (ref) v_u_160, (copy) p_u_156, (copy) v_u_161, (ref) v_u_11, (ref) v_u_8
					v_u_162 = false
					if not v_u_160 and p_u_156.Parent then
						local v165 = p_u_156
						local v166 = {
							["Position"] = v_u_161 + v_u_11(0, 0)
						}
						v_u_8:Create(v165, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v166):Play()
					end
				end)
				v_u_157.InputBegan:Connect(function(p_u_167)
					-- upvalues: (ref) v_u_160, (ref) v_u_54, (ref) v_u_12, (copy) p_u_156, (copy) v_u_161, (ref) v_u_11, (ref) v_u_8, (ref) v_u_162
					local v_u_168 = p_u_167.UserInputType == Enum.UserInputType.Touch
					if not v_u_160 and (v_u_168 or (p_u_167.UserInputType == Enum.UserInputType.MouseButton1 or p_u_167.KeyCode == Enum.KeyCode.ButtonA)) then
						local v169 = v_u_12(3 * v_u_54)
						local v170 = math.max(1, v169)
						if p_u_156.Parent then
							local v171 = p_u_156
							local v172 = {
								["Position"] = v_u_161 + v_u_11(0, v170)
							}
							v_u_8:Create(v171, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v172):Play()
						end
						v_u_160 = p_u_167:GetPropertyChangedSignal("UserInputState"):Connect(function()
							-- upvalues: (copy) p_u_167, (ref) v_u_160, (copy) v_u_168, (ref) v_u_162, (ref) p_u_156, (ref) v_u_161, (ref) v_u_11, (ref) v_u_8
							if p_u_167.UserInputState == Enum.UserInputState.End or p_u_167.UserInputState == Enum.UserInputState.Cancel then
								if v_u_160 then
									v_u_160:Disconnect()
									v_u_160 = nil
								end
								local v173 = (v_u_168 or not v_u_162) and 0 or -1
								if p_u_156.Parent then
									local v174 = p_u_156
									local v175 = {
										["Position"] = v_u_161 + v_u_11(0, v173)
									}
									v_u_8:Create(v174, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v175):Play()
								end
							end
						end)
					end
				end)
			end
			v_u_157.Destroying:Once(function()
				-- upvalues: (ref) v_u_3, (copy) v_u_157, (ref) v_u_160
				v_u_3.Actions[v_u_157] = nil
				if v_u_160 then
					v_u_160:Disconnect()
					v_u_160 = nil
				end
			end)
			return v_u_157
		end
		local function v_u_220(p177, p178, p179, p180, p181, p182, p183, p184, p185, p186) -- name: button
			-- upvalues: (copy) v_u_62, (copy) v_u_54, (copy) v_u_56, (ref) v_u_12, (ref) v_u_11, (copy) v_u_64, (copy) v_u_102, (copy) v_u_176
			local v187 = v_u_62
			local v188 = v_u_12(p180 * v_u_54 * v_u_56)
			local v189 = v_u_12(p181 * v_u_54)
			local v190 = v_u_12(p182 * v_u_54 * v_u_56)
			local v191 = v_u_12(p183 * v_u_54)
			local v192 = Instance.new("Frame")
			v192.Name = p178
			v192.BorderSizePixel = 0
			v192.Active = false
			v192.Selectable = false
			v192.AnchorPoint = Vector2.zero
			v192.Position = v_u_11(v_u_12(v188), (v_u_12(v189)))
			v192.Size = v_u_11(v_u_12(v190), (v_u_12(v191)))
			v192.ZIndex = 6
			v192.BackgroundColor3 = v187 or v_u_62
			v192.BackgroundTransparency = v187 and 0 or 1
			v192.Parent = p177
			local v193 = v192.Size.X.Offset
			local v194 = v192.Size.Y.Offset
			local v195 = Instance.new("Frame")
			v195.Name = "Plate"
			v195.BorderSizePixel = 0
			v195.Active = false
			v195.Selectable = false
			v195.AnchorPoint = Vector2.zero
			v195.Position = v_u_11(0, 0)
			v195.Size = v_u_11(v_u_12(v193), (v_u_12(v194)))
			v195.ZIndex = 2
			v195.BackgroundColor3 = v_u_62
			v195.BackgroundTransparency = 1
			v195.Parent = v192
			local v196 = v_u_12(2 * v_u_54)
			local v197 = math.max(1, v196)
			local v198 = v_u_12(4 * v_u_54)
			local v199 = math.max(1, v198)
			local v200, v201 = p184:Lerp(v_u_62, 0.52)
			local v202 = v195.Size.X.Offset - 2 * v197
			local v203 = v195.Size.Y.Offset - 2 * v197
			local v204 = Instance.new("Frame")
			v204.Name = "Step"
			v204.BorderSizePixel = 0
			v204.Active = false
			v204.Selectable = false
			v204.AnchorPoint = Vector2.zero
			v204.Position = v_u_11(v_u_12(v197), (v_u_12(v197)))
			v204.Size = v_u_11(v_u_12(v202), (v_u_12(v203)))
			v204.ZIndex = v201 or 2 or 2
			v204.BackgroundColor3 = v200 or v_u_62
			v204.BackgroundTransparency = v200 and 0 or 1
			v204.Parent = v195
			local v205 = v204.Size.X.Offset
			local v206 = v204.Size.Y.Offset
			local v207 = v205 - v199
			local v208 = v206 - v199
			local v209, v210 = p184:Lerp(v_u_64, 0.26)
			local v211 = Instance.new("Frame")
			v211.Name = "Rim"
			v211.BorderSizePixel = 0
			v211.Active = false
			v211.Selectable = false
			v211.AnchorPoint = Vector2.zero
			v211.Position = v_u_11(0, 0)
			v211.Size = v_u_11(v_u_12(v207), (v_u_12(v208)))
			v211.ZIndex = v210 or 2
			v211.BackgroundColor3 = v209 or v_u_62
			v211.BackgroundTransparency = v209 and 0 or 1
			v211.Parent = v204
			local v212 = v205 - 2 * v199
			local v213 = v206 - 2 * v199
			local v214 = Instance.new("Frame")
			v214.Name = "Face"
			v214.BorderSizePixel = 0
			v214.Active = false
			v214.Selectable = false
			v214.AnchorPoint = Vector2.zero
			v214.Position = v_u_11(v_u_12(v199), (v_u_12(v199)))
			v214.Size = v_u_11(v_u_12(v212), (v_u_12(v213)))
			v214.ZIndex = 3
			v214.BackgroundColor3 = p184 or v_u_62
			v214.BackgroundTransparency = p184 and 0 or 1
			v214.Parent = v204
			local v215 = p182 < 65 and 4 or 8
			local v216 = p182 - 2 * v215
			local v217 = p183 - 2
			local v218 = v_u_64
			local v219 = v_u_102(v195, "ButtonLabel", p179, v_u_12(v215 * v_u_54 * v_u_56), v_u_12(0 * v_u_54), v_u_12(v216 * v_u_54 * v_u_56), v_u_12(v217 * v_u_54), p185 or 19, v218, nil)
			v_u_176(v192, p186, v195)
			return v192, v219
		end
		local v_u_221 = {
			"3D95FF",
			"B470FF",
			"FFD060",
			"FF6388",
			"F650DD",
			v_u_2.Rarity[6].color:sub(2)
		}
		local function v_u_250(p222, p223, p224, p225, p226, p227, p228) -- name: rarity
			-- upvalues: (copy) v_u_62, (copy) v_u_54, (copy) v_u_56, (ref) v_u_12, (ref) v_u_11, (ref) v_u_10, (copy) v_u_221, (ref) v_u_7, (ref) v_u_3, (copy) v_u_79
			local v229 = v_u_62
			local v230 = v_u_12(p224 * v_u_54 * v_u_56)
			local v231 = v_u_12(p225 * v_u_54)
			local v232 = v_u_12(p226 * v_u_54 * v_u_56)
			local v233 = v_u_12(p227 * v_u_54)
			local v234 = Instance.new("Frame")
			v234.Name = p223
			v234.BorderSizePixel = 0
			v234.Active = false
			v234.Selectable = false
			v234.AnchorPoint = Vector2.zero
			v234.Position = v_u_11(v_u_12(v230), (v_u_12(v231)))
			v234.Size = v_u_11(v_u_12(v232), (v_u_12(v233)))
			v234.ZIndex = 5
			v234.BackgroundColor3 = v229 or v_u_62
			v234.BackgroundTransparency = v229 and 0 or 1
			v234.Parent = p222
			local v235 = v_u_10(v_u_221[p228] or "526786")
			local v236 = v_u_12(2 * v_u_54)
			local v237 = math.max(1, v236)
			local v238 = v_u_7.pixels(v_u_54, v234.Size.X.Offset - v237 * 2, v234.Size.Y.Offset - v237 * 2)
			local v239 = v234.Size.X.Offset - 2 * v237
			local v240 = v234.Size.Y.Offset - 2 * v237
			local v241 = Instance.new("Frame")
			v241.Name = "Rarity"
			v241.BorderSizePixel = 0
			v241.Active = false
			v241.Selectable = false
			v241.AnchorPoint = Vector2.zero
			v241.Position = v_u_11(v_u_12(v237), (v_u_12(v237)))
			v241.Size = v_u_11(v_u_12(v239), (v_u_12(v240)))
			v241.ZIndex = 2
			v241.BackgroundColor3 = v235 or v_u_62
			v241.BackgroundTransparency = v235 and 0 or 1
			v241.Parent = v234
			v_u_7.apply(v241, v238)
			v241:SetAttribute("Thickness", v238)
			if p228 >= 4 and p228 <= 6 then
				v_u_3.RarityBand(v241, p228, true, nil, 1)
			end
			local v242 = v_u_62
			local v243 = v241.Size.X.Offset - 2 * v238
			local v244 = v241.Size.Y.Offset - 2 * v238
			local v245 = Instance.new("Frame")
			v245.Name = "Inside"
			v245.BorderSizePixel = 0
			v245.Active = false
			v245.Selectable = false
			v245.AnchorPoint = Vector2.zero
			v245.Position = v_u_11(v_u_12(v238), (v_u_12(v238)))
			v245.Size = v_u_11(v_u_12(v243), (v_u_12(v244)))
			v245.ZIndex = 5
			v245.BackgroundColor3 = v242 or v_u_62
			v245.BackgroundTransparency = v242 and 0 or 1
			v245.Parent = v241
			v245.ClipsDescendants = true
			local v246 = v_u_62
			local v247 = v245.Size.X.Offset - 2
			local v248 = v245.Size.Y.Offset - 2
			local v249 = Instance.new("Frame")
			v249.Name = "Backdrop"
			v249.BorderSizePixel = 0
			v249.Active = false
			v249.Selectable = false
			v249.AnchorPoint = Vector2.zero
			v249.Position = v_u_11(1, 1)
			v249.Size = v_u_11(v_u_12(v247), (v_u_12(v248)))
			v249.ZIndex = 1
			v249.BackgroundColor3 = v246 or v_u_62
			v249.BackgroundTransparency = v246 and 0 or 1
			v249.Parent = v245
			v_u_79(v249, { v235:Lerp(v_u_62, 0.65), v235:Lerp(v_u_62, 0.82), v_u_10("0D162E") }, 50)
			if not p223:match("^TeamPosition") then
				return v234, v245, v235
			end
			v249.ClipsDescendants = true
			return v234, v249, v235
		end
		local function v_u_277(p251, p252, p253, p254) -- name: tick
			-- upvalues: (ref) v_u_10, (ref) v_u_11, (ref) v_u_12, (copy) v_u_62, (copy) v_u_64
			local v255 = v_u_10("071C28")
			local v256 = Instance.new("Frame")
			v256.Name = "InTeam"
			v256.BorderSizePixel = 0
			v256.Active = false
			v256.Selectable = false
			v256.AnchorPoint = Vector2.zero
			v256.Position = v_u_11(v_u_12(p252), (v_u_12(p253)))
			v256.Size = v_u_11(v_u_12(p254), (v_u_12(p254)))
			v256.ZIndex = 11
			v256.BackgroundColor3 = v255 or v_u_62
			v256.BackgroundTransparency = v255 and 0 or 1
			v256.Parent = p251
			local v257 = v_u_12(p254 / 6)
			local v258 = math.max(1, v257)
			local v259, v260 = v_u_10("10916C")
			local v261 = v256.Size.X.Offset - 2
			local v262 = v256.Size.Y.Offset - 2
			local v263 = Instance.new("Frame")
			v263.Name = "Tile"
			v263.BorderSizePixel = 0
			v263.Active = false
			v263.Selectable = false
			v263.AnchorPoint = Vector2.zero
			v263.Position = v_u_11(1, 1)
			v263.Size = v_u_11(v_u_12(v261), (v_u_12(v262)))
			v263.ZIndex = v260 or 2 or 2
			v263.BackgroundColor3 = v259 or v_u_62
			v263.BackgroundTransparency = v259 and 0 or 1
			v263.Parent = v256
			for v264 = 0, 3 do
				local v265 = v_u_12(p254 * (v264 * 0.115 + 0.33))
				local v266 = v_u_12(p254 * (0.64 - v264 * 0.13))
				local v267 = v_u_64
				local v268 = Instance.new("Frame")
				v268.Name = "Check"
				v268.BorderSizePixel = 0
				v268.Active = false
				v268.Selectable = false
				v268.AnchorPoint = Vector2.zero
				v268.Position = v_u_11(v_u_12(v265), (v_u_12(v266)))
				v268.Size = v_u_11(v_u_12(v258), (v_u_12(v258)))
				v268.ZIndex = 5
				v268.BackgroundColor3 = v267 or v_u_62
				v268.BackgroundTransparency = v267 and 0 or 1
				v268.Parent = v256
			end
			local v269 = v_u_12(p254 * 0.12)
			local v270 = v_u_12(p254 * 0.43)
			local v271 = v_u_64
			local v272 = Instance.new("Frame")
			v272.Name = "Check"
			v272.BorderSizePixel = 0
			v272.Active = false
			v272.Selectable = false
			v272.AnchorPoint = Vector2.zero
			v272.Position = v_u_11(v_u_12(v269), (v_u_12(v270)))
			v272.Size = v_u_11(v_u_12(v258), (v_u_12(v258)))
			v272.ZIndex = 5
			v272.BackgroundColor3 = v271 or v_u_62
			v272.BackgroundTransparency = v271 and 0 or 1
			v272.Parent = v256
			local v273 = v_u_12(p254 * 0.22499999999999998)
			local v274 = v_u_12(p254 * 0.53)
			local v275 = v_u_64
			local v276 = Instance.new("Frame")
			v276.Name = "Check"
			v276.BorderSizePixel = 0
			v276.Active = false
			v276.Selectable = false
			v276.AnchorPoint = Vector2.zero
			v276.Position = v_u_11(v_u_12(v273), (v_u_12(v274)))
			v276.Size = v_u_11(v_u_12(v258), (v_u_12(v258)))
			v276.ZIndex = 5
			v276.BackgroundColor3 = v275 or v_u_62
			v276.BackgroundTransparency = v275 and 0 or 1
			v276.Parent = v256
		end
		local function v_u_303(p278, p279, p280, p281, p282, p283, p284, p285) -- name: stars
			-- upvalues: (ref) v_u_2, (copy) v_u_26, (copy) v_u_46, (ref) v_u_12, (ref) v_u_10, (copy) v_u_66, (ref) v_u_3, (copy) v_u_102, (copy) v_u_39, (copy) v_u_38, (copy) v_u_34
			local v286 = v_u_2.StarRank(p279, p280.awake)
			if v286 >= 8 then
				local v287 = v_u_2.Rarity[v_u_2.Heroes[p279].r].name
				local v288
				if v_u_26 and v_u_46 then
					v288 = math.max(p283, 11) or p283
				else
					v288 = p283
				end
				local v289 = v288 * 6
				local v290 = math.min(p285, v289)
				if p284 then
					p281 = v_u_12(p281 - v290 / 2) or p281
				end
				local v291 = v286 == 8 and v_u_10("FF7CE6") or v_u_66
				v_u_3.Icon(p278, v_u_3.HunterMarks, 4, p281, p282, p283).ZIndex = 10
				local v292 = v_u_102
				local v293 = "RankTitle"
				if v_u_26 then
					if v_u_39[v287] == nil then
						local v294 = require(script.Parent.UD1Locale).th(v287)
						local v295 = v_u_39
						if v294 == v287 or not v294 then
							v294 = v_u_38:Translate(v_u_34, v287)
						end
						v295[v287] = v294
					end
					v287 = v_u_39[v287]
				end
				local v296 = p281 + p283 + 1
				local v297 = (v288 - p283) / 2
				v292(p278, v293, v287, v296, p282 - math.floor(v297), v290 - p283 - 1, v288, 16, v291, "Center", 10)
			else
				local v298, v299, v300 = v_u_3.StarFit(v286, p283, p285)
				if p284 then
					p281 = v_u_12(p281 - v300 / 2) or p281
				end
				for v301 = 1, v286 do
					local v302 = v_u_3.Icon(p278, v_u_3.HunterMarks, v_u_2.StarStyle[v286] or 0, p281 + (v301 - 1) * v299, p282, v298)
					v302.Name = "RankStar_" .. v301
					v302.ZIndex = 10
				end
			end
		end
		local function v_u_323(p304, p305, p306, p307, p308, p309) -- name: grade
			-- upvalues: (ref) v_u_3, (copy) v_u_54, (ref) v_u_12, (copy) v_u_102, (copy) v_u_64
			local v310 = v_u_3.HunterGradePlate(p304, p305.grade, p306, p307, p308, p309, "GradeTag", true)
			if v310 then
				local v311 = p309 - 3
				local v312 = p308 * 0.55
				local v313 = math.floor(v312)
				local v314 = v_u_12(17 * v_u_54)
				local v315 = math.max(1, v314)
				local v316 = math.max(15, v315)
				local v317 = math.min(v311, v313, v316)
				local v318 = math.max(7, v317)
				local v319 = v_u_102(v310, "GradeValue", "+" .. p305.grade, 1, 0, p308 - 2, p309, 16, v_u_64, "Center", v310.ZIndex + 4, v318)
				v319.AutoLocalize = false
				local v320 = v319:FindFirstChildOfClass("UIStroke")
				local v321 = v318 * 0.12
				local v322 = math.round(v321)
				v320.Thickness = math.max(1, v322)
			end
		end
		local function v_u_344(p324, p325, p326, p327, p328, p329, p330) -- name: portrait
			-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_25, (ref) v_u_11, (ref) v_u_12
			local v331 = v_u_3.Portrait(p324, p325, p327, p328, p329, p326.awake, p330 and 0.7 or nil, nil, v_u_2.HunterLook(v_u_25, p325))
			v331.Name = "Portrait"
			v331.ZIndex = 4
			if p330 then
				v331.AnchorPoint = Vector2.zero
				v331.Position = v_u_11(v_u_12(p327), (v_u_12(p328)))
				v331.Size = v_u_11(v_u_12(p329), (v_u_12(p329)))
				return v331
			end
			local v332 = v331.Size.X.Offset * p329
			local v333 = v331.Size.Y.Offset
			local v334 = v_u_12(v332 / math.max(1, v333))
			local v335 = p324.Size.X.Offset * 0.47
			local v336 = math.floor(v335)
			local v337 = math.min(v334, v336)
			local v338 = v331.Size.Y.Offset * v337
			local v339 = v331.Size.X.Offset
			local v340 = v_u_12(v338 / math.max(1, v339))
			local v341 = math.min(p329, v340)
			local v342 = p327 - v_u_12(v337 / 2)
			local v343 = p328 + p329 - v341
			v331.AnchorPoint = Vector2.zero
			v331.Position = v_u_11(v_u_12(v342), (v_u_12(v343)))
			v331.Size = v_u_11(v_u_12(v337), (v_u_12(v341)))
			return v331
		end
		local function v_u_361(p345) -- name: selected
			-- upvalues: (copy) v_u_54, (ref) v_u_12, (copy) v_u_62, (ref) v_u_11, (copy) v_u_64
			local v346 = v_u_12(15 * v_u_54)
			local v347 = math.max(1, v346)
			local v348 = v_u_12(4 * v_u_54)
			local v349 = math.max(1, v348)
			local v350 = math.max(3, v349)
			local v351 = p345.Size.X.Offset - v347 - v350
			local v352 = v_u_62
			local v353 = Instance.new("Frame")
			v353.Name = "SelectedDiamond"
			v353.BorderSizePixel = 0
			v353.Active = false
			v353.Selectable = false
			v353.AnchorPoint = Vector2.zero
			v353.Position = v_u_11(v_u_12(v351), (v_u_12(v350)))
			v353.Size = v_u_11(v_u_12(v347), (v_u_12(v347)))
			v353.ZIndex = 11
			v353.BackgroundColor3 = v352 or v_u_62
			v353.BackgroundTransparency = v352 and 0 or 1
			v353.Parent = p345
			v353.Rotation = 45
			local v354 = v_u_12(2 * v_u_54)
			local v355 = math.max(1, v354)
			local v356 = math.max(1, v355)
			local v357 = v_u_64
			local v358 = v353.Size.X.Offset - 2 * v356
			local v359 = v353.Size.Y.Offset - 2 * v356
			local v360 = Instance.new("Frame")
			v360.Name = "Marker"
			v360.BorderSizePixel = 0
			v360.Active = false
			v360.Selectable = false
			v360.AnchorPoint = Vector2.zero
			v360.Position = v_u_11(v_u_12(v356), (v_u_12(v356)))
			v360.Size = v_u_11(v_u_12(v358), (v_u_12(v359)))
			v360.ZIndex = 12
			v360.BackgroundColor3 = v357 or v_u_62
			v360.BackgroundTransparency = v357 and 0 or 1
			v360.Parent = v353
			return v353
		end
		local v362, v363 = v_u_10("1C3155")
		local v364 = v_u_12(14 * v_u_54 * v_u_56)
		local v365 = v_u_12(14 * v_u_54)
		local v366 = v_u_12(1452 * v_u_54 * v_u_56)
		local v367 = v_u_12(59 * v_u_54)
		local v368 = Instance.new("Frame")
		v368.Name = "TitleBar"
		v368.BorderSizePixel = 0
		v368.Active = false
		v368.Selectable = false
		v368.AnchorPoint = Vector2.zero
		v368.Position = v_u_11(v_u_12(v364), (v_u_12(v365)))
		v368.Size = v_u_11(v_u_12(v366), (v_u_12(v367)))
		v368.ZIndex = v363 or 2
		v368.BackgroundColor3 = v362 or v_u_62
		v368.BackgroundTransparency = v362 and 0 or 1
		v368.Parent = v149
		v_u_79(v368, { v_u_10("463A80"), v_u_10("263961"), v_u_10("1B2B4D") }, 0)
		local v369 = v24.Nav_HUNTERS:FindFirstChild("Icon", true)
		if v369 then
			local v370 = v369:Clone()
			v370.Name = "Hunter"
			local v371 = v_u_12(11 * v_u_54 * v_u_56)
			local v372 = v_u_12(1 * v_u_54)
			local v373 = v_u_12(55 * v_u_54)
			local v374 = v_u_12(55 * v_u_54)
			v370.AnchorPoint = Vector2.zero
			v370.Position = v_u_11(v_u_12(v371), (v_u_12(v372)))
			v370.Size = v_u_11(v_u_12(v373), (v_u_12(v374)))
			v370.ZIndex = 4
			v370.Parent = v368
		end
		local v375 = p_u_19.huntersReturn and 145 or 214
		v_u_102(v368, "Title", v_u_26 and "\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140" or "HUNTERS", v_u_12(79 * v_u_54 * v_u_56), v_u_12(1 * v_u_54), v_u_12(v375 * v_u_54 * v_u_56), v_u_12(55 * v_u_54), 32, v_u_64, "Left")
		local v376 = {
			"\224\184\151\224\184\181\224\184\161",
			"\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140",
			"\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148\224\184\153\224\184\177\224\184\129\224\184\165\224\185\136\224\184\178",
			"\224\184\170\224\184\178\224\184\163\224\184\154\224\184\177\224\184\141",
			"\224\184\151\224\184\181\224\184\161\224\184\132\224\184\173\224\184\161\224\185\130\224\184\154",
			"\224\184\136\224\184\177\224\184\148\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180"
		}
		local v377 = 307
		local v378 = {
			122,
			153,
			238,
			150,
			180,
			190
		}
		local v380 = {
			function()
				-- upvalues: (copy) p_u_19
				p_u_19:Heroes()
			end,
			function()
				-- upvalues: (copy) p_u_19
				p_u_19.gearReturn = "heroes"
				p_u_19:Gear()
			end,
			function()
				-- upvalues: (copy) p_u_19
				local v379 = p_u_19.selectedHunter
				if v379 and p_u_19.p.heroes[v379] then
					p_u_19.heroReturn = "heroes"
					p_u_19:Hero(v379, false)
				else
					p_u_19:Index()
				end
			end,
			function()
				-- upvalues: (copy) p_u_19
				p_u_19.indexReturn = "heroes"
				p_u_19:Index()
			end,
			function()
				-- upvalues: (copy) p_u_19
				p_u_19:TeamUps()
			end,
			function()
				-- upvalues: (copy) p_u_19
				p_u_19:BestLoadout("both")
			end
		}
		for v381, v382 in {
			"TEAM",
			"GEAR",
			"UPGRADE HUNTER",
			"INDEX",
			"TEAM-UPS",
			"AUTO EQUIP"
		} do
			local v383 = "HunterShortcut" .. v381
			local v384 = v_u_44(v382, v376[v381])
			local v385 = 4
			local v386 = v378[v381]
			local v387 = 50
			local v388 = v381 == 1 and v_u_71
			if not v388 then
				if v381 == 6 then
					v388 = v_u_10("197E91") or v_u_70
				else
					v388 = v_u_70
				end
			end
			local v389 = v_u_220(v368, v383, v384, v377, v385, v386, v387, v388, 20, v380[v381])
			local v390 = ({
				[1] = "newHunter",
				[2] = "gear",
				[4] = "hunterIndex"
			})[v381]
			if v390 then
				local v391 = v_u_4.Bind
				local v392 = v_u_12(18 * v_u_54)
				local v393 = math.max(1, v392)
				local v394 = v_u_12(9 * v_u_54)
				local v395 = -math.max(1, v394)
				local v396 = v_u_12(7 * v_u_54)
				v391(p_u_19, v389, v390, v393, v395, (math.max(1, v396)))
			end
			v377 = v377 + (v378[v381] + 8)
		end
		v_u_220(v149, "Close", "X", 1407, 17, 53, 52, v_u_10("D13352"), 25, function()
			-- upvalues: (copy) p_u_19
			p_u_19:Close()
		end)
		if p_u_19.huntersReturn then
			v_u_220(v149, "NavBack", "<", 248, 17, 53, 52, v_u_69, 23, function()
				-- upvalues: (copy) p_u_19
				local v397 = p_u_19.huntersReturn
				p_u_19.huntersReturn = nil
				if v397 == "raid" then
					p_u_19:Raid()
					return
				elseif v397 == "element" then
					p_u_19:Element()
					return
				elseif v397 == "rush" then
					p_u_19:Rush()
				else
					p_u_19:Close()
				end
			end)
		end
		local v398, v399 = v_u_10("1B2C4A")
		local v400 = v_u_12(23 * v_u_54 * v_u_56)
		local v401 = v_u_12(77 * v_u_54)
		local v402 = v_u_12(948 * v_u_54 * v_u_56)
		local v403 = v_u_12(48 * v_u_54)
		local v_u_404 = Instance.new("Frame")
		v_u_404.Name = "EquippedTeam"
		v_u_404.BorderSizePixel = 0
		v_u_404.Active = false
		v_u_404.Selectable = false
		v_u_404.AnchorPoint = Vector2.zero
		v_u_404.Position = v_u_11(v_u_12(v400), (v_u_12(v401)))
		v_u_404.Size = v_u_11(v_u_12(v402), (v_u_12(v403)))
		v_u_404.ZIndex = v399 or 2
		v_u_404.BackgroundColor3 = v398 or v_u_62
		v_u_404.BackgroundTransparency = v398 and 0 or 1
		v_u_404.Parent = v149
		local v405 = v_u_12(23 * v_u_54 * v_u_56)
		local v406 = v_u_12(129 * v_u_54)
		local v407 = v_u_12(948 * v_u_54 * v_u_56)
		local v408 = v_u_12(136 * v_u_54)
		local v_u_409 = Instance.new("Frame")
		v_u_409.Name = "TeamSlotsHost"
		v_u_409.BorderSizePixel = 0
		v_u_409.Active = false
		v_u_409.Selectable = false
		v_u_409.AnchorPoint = Vector2.zero
		v_u_409.Position = v_u_11(v_u_12(v405), (v_u_12(v406)))
		v_u_409.Size = v_u_11(v_u_12(v407), (v_u_12(v408)))
		v_u_409.ZIndex = 2
		v_u_409.BackgroundColor3 = v_u_62
		v_u_409.BackgroundTransparency = 1
		v_u_409.Parent = v149
		local v410 = v_u_12(23 * v_u_54 * v_u_56)
		local v411 = v_u_12(271 * v_u_54)
		local v412 = v_u_12(948 * v_u_54 * v_u_56)
		local v413 = v_u_12(46 * v_u_54)
		local v414 = Instance.new("Frame")
		v414.Name = "Filters"
		v414.BorderSizePixel = 0
		v414.Active = false
		v414.Selectable = false
		v414.AnchorPoint = Vector2.zero
		v414.Position = v_u_11(v_u_12(v410), (v_u_12(v411)))
		v414.Size = v_u_11(v_u_12(v412), (v_u_12(v413)))
		v414.ZIndex = 2
		v414.BackgroundColor3 = v_u_62
		v414.BackgroundTransparency = 1
		v414.Parent = v149
		local v415 = v_u_129(v414, "SearchWell", 0, 0, 225, 46, v_u_10("09142A"), v_u_10("4B6186"))
		local v_u_416 = Instance.new("TextBox")
		v_u_416.Name = "HunterSearch"
		v_u_416.BackgroundTransparency = 1
		v_u_416.ClearTextOnFocus = false
		v_u_416.Text = p_u_19.heroSearch or ""
		v_u_416.PlaceholderText = v_u_26 and "\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178\224\184\153\224\184\177\224\184\129\224\184\165\224\185\136\224\184\178" or "SEARCH..."
		v_u_416.PlaceholderColor3 = v_u_65
		v_u_416.TextColor3 = v_u_64
		v_u_416.TextXAlignment = Enum.TextXAlignment.Left
		local v417 = v_u_12((v_u_46 and 21 or 18) * v_u_54)
		local v418 = math.max(1, v417)
		v_u_416.TextSize = math.max(10, v418)
		v_u_416.Font = v_u_26 and Enum.Font.BuilderSansBold or Enum.Font.Arcade
		v_u_416.TextStrokeTransparency = 1
		v_u_416.AutoLocalize = false
		v_u_416.ZIndex = 6
		local v419 = v_u_12(12 * v_u_54 * v_u_56)
		local v420 = v_u_12(1 * v_u_54)
		local v421 = v_u_12(201 * v_u_54 * v_u_56)
		local v422 = v_u_12(43 * v_u_54)
		v_u_416.AnchorPoint = Vector2.zero
		v_u_416.Position = v_u_11(v_u_12(v419), (v_u_12(v420)))
		v_u_416.Size = v_u_11(v_u_12(v421), (v_u_12(v422)))
		v_u_416.Parent = v415
		local v_u_423 = v_u_102(v149, "Collection", "", v_u_12(26 * v_u_54 * v_u_56), v_u_12(317 * v_u_54), v_u_12(249 * v_u_54 * v_u_56), v_u_12(31 * v_u_54), 19, v_u_66, "Left")
		local v_u_424 = v_u_102(v149, "TeamStatus", "", v_u_12(272 * v_u_54 * v_u_56), v_u_12(317 * v_u_54), v_u_12(342 * v_u_54 * v_u_56), v_u_12(31 * v_u_54), 17, v_u_65, nil)
		local v425 = v_u_102(v149, "Hint", (v_u_46 or game:GetService("UserInputService").TouchEnabled) and (v_u_26 and "\224\185\129\224\184\149\224\184\176\224\184\132\224\185\137\224\184\178\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167\224\184\165\224\184\178\224\184\129\224\185\128\224\184\130\224\185\137\224\184\178\224\184\151\224\184\181\224\184\161" or "HOLD THEN DRAG TO TEAM") or (v_u_26 and "\224\185\129\224\184\149\224\184\176\224\184\148\224\184\185\224\184\130\224\185\137\224\184\173\224\184\161\224\184\185\224\184\165  /  \224\184\165\224\184\178\224\184\129\224\185\128\224\184\130\224\185\137\224\184\178\224\184\151\224\184\181\224\184\161" or "TAP FOR INFO / DRAG TO EQUIP"), v_u_12(615 * v_u_54 * v_u_56), v_u_12(317 * v_u_54), v_u_12(354 * v_u_54 * v_u_56), v_u_12(31 * v_u_54), 16, v_u_65, "Right")
		local v_u_426 = v_u_46 and 151 or 149
		local v_u_427 = v_u_426 + (v_u_46 and 5 or 7)
		if v29 then
			local v428 = v29:GetAttribute("Columns") or 7
			if v428 ~= 6 then
				local v429 = math.floor(v_u_30) * v428 / 6
				v_u_30 = math.floor(v429)
			end
		end
		local v_u_430 = v_u_54 * 119
		local v_u_431 = v_u_12(111 * v_u_54)
		local v_u_432 = v_u_3.Scroll(v149, v_u_12(23 * v_u_54 * v_u_56), v_u_12(348 * v_u_54), v_u_12(948 * v_u_54 * v_u_56), v_u_12(v_u_430 * 2) + v_u_431, 0)
		v_u_432.Name = "HunterGrid"
		v_u_432:SetAttribute("RowPitch", v_u_430)
		v_u_432:SetAttribute("Columns", 6)
		local v433 = v_u_12(7 * v_u_54)
		v_u_432.ScrollBarThickness = math.max(1, v433)
		v_u_432.ScrollBarImageColor3 = v_u_10("6787B8")
		v_u_432.ScrollingDirection = Enum.ScrollingDirection.Y
		v_u_432.ElasticBehavior = Enum.ElasticBehavior.Never
		local v434 = v_u_129(v149, "HunterSide", 986, 84, 471, 613, v_u_10("172642"), v_u_10("496285"))
		local v435 = v_u_12(0 * v_u_54 * v_u_56)
		local v436 = v_u_12(0 * v_u_54)
		local v437 = v_u_12(471 * v_u_54 * v_u_56)
		local v438 = v_u_12(613 * v_u_54)
		local v_u_439 = Instance.new("Frame")
		v_u_439.Name = "HeroSheet"
		v_u_439.BorderSizePixel = 0
		v_u_439.Active = false
		v_u_439.Selectable = false
		v_u_439.AnchorPoint = Vector2.zero
		v_u_439.Position = v_u_11(v_u_12(v435), (v_u_12(v436)))
		v_u_439.Size = v_u_11(v_u_12(v437), (v_u_12(v438)))
		v_u_439.ZIndex = 5
		v_u_439.BackgroundColor3 = v_u_62
		v_u_439.BackgroundTransparency = 1
		v_u_439.Parent = v434
		local v_u_440 = nil
		local function v_u_450(p_u_441, p442) -- name: requestPosition
			-- upvalues: (copy) p_u_19, (copy) v_u_34, (ref) v_u_2, (ref) v_u_440
			if not p_u_19.busy then
				local v443
				if p_u_19.overlay == v_u_34 then
					v443 = v_u_34.Parent ~= nil
				else
					v443 = false
				end
				if v443 then
					local v444 = p_u_19.inspectTeamSlot
					local v445, v446 = v_u_2.Formation(p_u_19.p, v444)
					local v447 = v446[p_u_441] or 0
					if v447 ~= p442 then
						local v_u_448 = p_u_19.selectedHunter
						p_u_19:Request("Team", {
							["position"] = true,
							["key"] = nil,
							["slot"] = nil,
							["preset"] = nil,
							["expected"] = nil,
							["from"] = nil,
							["key"] = p_u_441,
							["slot"] = p442,
							["preset"] = v444,
							["expected"] = v445[p442] or "",
							["from"] = v447
						}, function()
							-- upvalues: (ref) p_u_19, (ref) v_u_34, (copy) p_u_441, (ref) v_u_440, (copy) v_u_448
							local v449
							if p_u_19.overlay == v_u_34 then
								v449 = v_u_34.Parent ~= nil
							else
								v449 = false
							end
							if v449 then
								p_u_19.selectedHunter = p_u_441
								v_u_440(v_u_448)
							end
						end)
					end
				end
			end
		end
		local v453 = {
			["active"] = v37,
			["overlay"] = v_u_34,
			["scale"] = v_u_54,
			["hint"] = function(p451, p452) -- name: hint
				-- upvalues: (copy) v_u_26, (copy) v_u_44, (ref) v_u_2, (ref) v_u_17, (ref) v_u_18
				return not p452 and (v_u_26 and "\224\184\167\224\184\178\224\184\135\224\185\131\224\184\153\224\184\138\224\185\136\224\184\173\224\184\135\224\184\151\224\184\181\224\184\161 / \224\184\155\224\184\165\224\185\136\224\184\173\224\184\162\224\184\153\224\184\173\224\184\129\224\184\138\224\185\136\224\184\173\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129" or "DROP ON A SLOT / RELEASE OUTSIDE TO CANCEL") or v_u_44(string.upper(v_u_2.Heroes[p451].name)) .. " > " .. v_u_44(v_u_17[p452], v_u_18[p452])
			end
		}
		local v_u_454 = v_u_5.attach(v149, v_u_432, v425, v_u_450, v453)
		local v_u_455 = nil
		local v_u_456 = nil
		local v_u_457 = {}
		local v_u_458 = 0
		local function v_u_566(p459) -- name: renderTeam
			-- upvalues: (ref) v_u_458, (copy) v_u_404, (copy) v_u_409, (copy) v_u_457, (copy) p_u_19, (ref) v_u_25, (copy) v_u_26, (copy) v_u_64, (copy) v_u_102, (copy) v_u_54, (copy) v_u_56, (ref) v_u_12, (copy) v_u_220, (ref) v_u_10, (copy) v_u_34, (ref) v_u_440, (ref) v_u_2, (copy) v_u_44, (copy) v_u_69, (copy) v_u_70, (ref) v_u_456, (ref) v_u_3, (copy) v_u_65, (copy) v_u_67, (copy) p_u_22, (copy) v_u_423, (copy) v_u_424, (copy) v_u_250, (ref) v_u_11, (copy) v_u_176, (copy) v_u_454, (ref) v_u_455, (copy) v_u_450, (copy) v_u_46, (copy) v_u_39, (copy) v_u_38, (copy) v_u_303, (copy) v_u_323, (copy) v_u_361, (copy) v_u_66, (copy) v_u_62, (ref) v_u_17, (ref) v_u_18
			v_u_458 = v_u_458 + 1
			local v460 = v_u_458
			v_u_404:ClearAllChildren()
			v_u_409:ClearAllChildren()
			local v461 = v_u_457
			table.clear(v461)
			local v_u_462 = p_u_19.inspectTeamSlot
			local v463 = v_u_25.teams[v_u_462]
			if v_u_462 == v_u_25.teamSlot then
				local v464 = v_u_64
				v_u_102(v_u_404, "Equipped", v_u_26 and "\224\184\151\224\184\181\224\184\161\224\184\155\224\184\177\224\184\136\224\184\136\224\184\184\224\184\154\224\184\177\224\184\153" or "EQUIPPED", v_u_12(11 * v_u_54 * v_u_56), v_u_12(1 * v_u_54), v_u_12(172 * v_u_54 * v_u_56), v_u_12(46 * v_u_54), 22, v464, "Left")
			else
				v_u_220(v_u_404, "SetActiveTeam", v_u_26 and "\224\185\131\224\184\138\224\185\137\224\184\151\224\184\181\224\184\161\224\184\153\224\184\181\224\185\137" or "SET ACTIVE", 0, 2, 174, 44, v_u_10("197E91"), 18, function()
					-- upvalues: (ref) p_u_19, (copy) v_u_462, (ref) v_u_34, (ref) v_u_440
					p_u_19:Request("TeamSlot", {
						["slot"] = v_u_462
					}, function()
						-- upvalues: (ref) p_u_19, (ref) v_u_34, (ref) v_u_440
						local v465
						if p_u_19.overlay == v_u_34 then
							v465 = v_u_34.Parent ~= nil
						else
							v465 = false
						end
						if v465 then
							v_u_440()
						end
					end)
				end)
			end
			for v466, v_u_467 in ipairs(v_u_2.PresetOrder) do
				local v468 = not v_u_2.CanPreset(v_u_25, v_u_467)
				local v469 = v468 and "5+" or v_u_44(v_u_2.PresetLabel(v_u_467))
				local v470 = v468 and v_u_10("714932") or v_u_462 == v_u_467 and v_u_10("C27623") or (v_u_467 == v_u_25.teamSlot and v_u_69 or v_u_70)
				v_u_220(v_u_404, "TeamPreset" .. v_u_467, v469, 181 + (v466 - 1) * 63, 2, v466 == 6 and 89 or 59, 44, v470, 21, function()
					-- upvalues: (ref) v_u_2, (ref) p_u_19, (copy) v_u_467, (ref) v_u_25, (ref) v_u_456
					if v_u_2.CanPreset(p_u_19.p, v_u_467) then
						if v_u_467 ~= p_u_19.inspectTeamSlot then
							p_u_19.inspectTeamSlot = v_u_467
							v_u_25 = p_u_19.p
							v_u_456(false)
						end
					else
						p_u_19:OpenTeamFive()
					end
				end)
			end
			local v471 = v_u_3.Icon
			local v472 = v_u_404
			local v473 = v_u_2.Assets.Glyphs
			local v474 = v_u_12(619 * v_u_54 * v_u_56)
			local v475 = v_u_12(8 * v_u_54)
			local v476 = v_u_12(32 * v_u_54)
			v471(v472, v473, 4, v474, v475, (math.max(1, v476)))
			local v477 = v_u_65
			v_u_102(v_u_404, "PowerName", v_u_26 and "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\151\224\184\181\224\184\161" or "TEAM POWER", v_u_12(659 * v_u_54 * v_u_56), v_u_12(0 * v_u_54), v_u_12(151 * v_u_54 * v_u_56), v_u_12(48 * v_u_54), 20, v477, "Left")
			local v478 = v_u_67
			v_u_102(v_u_404, "Power", v_u_3.Number(v_u_2.TeamPower(v_u_2.PresetView(v_u_25, v_u_462), v463)), v_u_12(811 * v_u_54 * v_u_56), v_u_12(0 * v_u_54), v_u_12(124 * v_u_54 * v_u_56), v_u_12(48 * v_u_54), 26, v478, "Right")
			local _, v479 = v_u_2.ResolvePreset(v_u_25, v463, v_u_462)
			local v480 = p_u_22(v_u_25) .. "/" .. v_u_2.VisibleRosterTotal(v_u_25)
			v_u_423.Text = v_u_44("HUNTERS  " .. v480, "\224\184\153\224\184\177\224\184\129\224\184\165\224\185\136\224\184\178  " .. v480)
			v_u_424.Text = v_u_44("TEAM " .. #v463 .. "/4   /   TEAM-UPS " .. #v479, "\224\184\151\224\184\181\224\184\161 " .. #v463 .. "/4   /   \224\184\132\224\184\173\224\184\161\224\185\130\224\184\154 " .. #v479)
			local v481 = v_u_2.Formation(v_u_25, v_u_462)
			for v482, v_u_483 in ipairs({
				4,
				3,
				2,
				1
			}) do
				if p459 and (v482 == 1 or v482 == 3) then
					task.wait()
					local v484
					if p_u_19.overlay == v_u_34 then
						v484 = v_u_34.Parent ~= nil
					else
						v484 = false
					end
					if not v484 or v_u_458 ~= v460 then
						return
					end
				end
				local v_u_485 = v481[v_u_483]
				local v_u_486 = v_u_25.heroes[v_u_485]
				local v487 = v_u_486 and (v_u_2.Heroes[v_u_485].r or 0) or 0
				local v488, v489 = v_u_250(v_u_409, "TeamPosition" .. v_u_483, 0, 0, 231, 136, v487)
				v488.Position = v_u_11(v_u_12((23 + (v482 - 1) * 239) * v_u_54 * v_u_56) - v_u_409.Position.X.Offset, 0)
				local v491 = v_u_176(v488, function(p490)
					-- upvalues: (ref) v_u_454, (copy) v_u_486, (ref) v_u_455, (copy) v_u_485, (ref) p_u_19, (ref) v_u_450, (copy) v_u_483
					if v_u_454.tap(p490) then
						if v_u_486 then
							v_u_455(v_u_485, false)
						elseif p_u_19.selectedHunter then
							v_u_450(p_u_19.selectedHunter, v_u_483)
						end
					else
						return
					end
				end)
				local v492 = v_u_454.bind
				local v493
				if v_u_486 then
					v493 = v_u_486.awake
				else
					v493 = v_u_486
				end
				v492(v491, v_u_485, v493, v_u_483, v488)
				local v494 = v489.Size.X.Offset
				local v495 = v489.Size.Y.Offset
				if v_u_486 then
					v488:SetAttribute("HunterKey", v_u_485)
					local v496 = -v_u_12(10 * v_u_54)
					local v497 = v495 - v_u_12(111 * v_u_54)
					local v498 = v_u_12(111 * v_u_54)
					local v499 = v_u_3.Portrait(v489, v_u_485, v496, v497, v498, v_u_486.awake, 0.7, nil, v_u_2.HunterLook(v_u_25, v_u_485))
					v499.Name = "Portrait"
					v499.ZIndex = 4
					v499.AnchorPoint = Vector2.zero
					v499.Position = v_u_11(v_u_12(v496), (v_u_12(v497)))
					v499.Size = v_u_11(v_u_12(v498), (v_u_12(v498)))
					local v500 = v_u_12(99 * v_u_54 * v_u_56)
					local v501 = v494 - v500
					local v502 = v_u_12(4 * v_u_54)
					local v503 = v501 - math.max(1, v502)
					local v504 = v_u_102
					local v505 = "HeroName"
					local v506 = v_u_46 and v_u_26 and v_u_2.Heroes[v_u_485].shortName or v_u_2.Heroes[v_u_485].name
					if v_u_26 then
						if v_u_39[v506] == nil then
							local v507 = require(script.Parent.UD1Locale).th(v506)
							local v508 = v_u_39
							if v507 == v506 or not v507 then
								v507 = v_u_38:Translate(v_u_34, v506)
							end
							v508[v506] = v507
						end
						v506 = v_u_39[v506]
					end
					local v509 = v_u_12(3 * v_u_54)
					local v510 = math.max(1, v509)
					local v511 = v_u_12(47 * v_u_54)
					v504(v489, v505, v506, v500, v510, v503, math.max(1, v511), 21, v_u_64, "Left")
					local v512 = v_u_102
					local v513 = "Level"
					local v514 = v_u_44("LV " .. v_u_486.level, "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v_u_486.level)
					local v515 = v_u_12(51 * v_u_54)
					local v516 = math.max(1, v515)
					local v517
					if v_u_2.CrestById[v_u_486.crest] then
						local v518 = v_u_12(29 * v_u_54)
						v517 = math.max(1, v518) or 0
					else
						v517 = 0
					end
					local v519 = v503 - v517
					local v520 = v_u_12(31 * v_u_54)
					v512(v489, v513, v514, v500, v516, v519, math.max(1, v520), 21, v_u_67, "Left")
					local v521 = v_u_303
					local v522 = v_u_12(32 * v_u_54)
					local v523 = v495 - math.max(1, v522)
					local v524 = v_u_12(20 * v_u_54)
					v521(v489, v_u_485, v_u_486, v500, v523, math.max(1, v524), false, v503)
					local v525 = v_u_12(31 * v_u_54)
					local v526 = v494 - math.max(1, v525)
					local v527 = v_u_12(51 * v_u_54)
					local v528 = math.max(1, v527)
					local v529 = v_u_12(28 * v_u_54)
					local v530 = math.max(1, v529)
					local v531 = v_u_2.CrestById[v_u_486.crest]
					if v531 then
						local v532 = v_u_3.CrestIcon(v489, v531, v526, v528, v530)
						v532.ZIndex = 9
						v532.CrestArt.ResampleMode = Enum.ResamplerMode.Pixelated
					end
					local v533, v534
					if v_u_46 then
						local v535 = v_u_12(6 * v_u_54)
						local v536 = v500 - math.max(1, v535)
						local v537 = v_u_12(52 * v_u_54)
						local v538 = math.max(1, v537)
						local v539 = math.max(24, v538)
						v533 = math.min(v536, v539)
						if not v533 then
							v534 = v_u_12(42 * v_u_54)
							v533 = math.max(1, v534)
						end
					else
						v534 = v_u_12(42 * v_u_54)
						v533 = math.max(1, v534)
					end
					local v540 = v_u_12(v533 * 0.65)
					local v541 = math.max(10, v540)
					local v542 = v_u_323
					local v543 = v_u_12(4 * v_u_54)
					local v544 = math.max(1, v543)
					local v545 = v495 - v541
					local v546 = v_u_12(3 * v_u_54)
					v542(v489, v_u_486, v544, v545 - math.max(1, v546), v533, v541)
					v_u_457[v_u_485] = v_u_361(v489)
					v_u_457[v_u_485].Visible = v_u_485 == p_u_19.selectedHunter
				else
					local v547 = v_u_102
					local v548 = v_u_26 and "\224\184\138\224\185\136\224\184\173\224\184\135\224\184\167\224\185\136\224\184\178\224\184\135" or "EMPTY SLOT"
					local v549 = v_u_12(32 * v_u_54)
					local v550 = math.max(1, v549)
					local v551 = v_u_12(38 * v_u_54)
					v547(v489, "Empty", v548, 0, v550, v494, math.max(1, v551), 19, v_u_65)
					local v552 = v_u_102
					local v553 = v_u_26 and "\224\185\129\224\184\149\224\184\176\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\136\224\184\177\224\184\148\224\185\128\224\184\130\224\185\137\224\184\178\224\184\151\224\184\181\224\184\161" or "TAP TO EQUIP"
					local v554 = v_u_12(72 * v_u_54)
					local v555 = math.max(1, v554)
					local v556 = v_u_12(26 * v_u_54)
					v552(v489, "Prompt", v553, 0, v555, v494, math.max(1, v556), 16, v_u_66)
				end
				local v557 = v_u_12(94 * v_u_54 * v_u_56)
				local v558 = v_u_12(25 * v_u_54)
				local v559 = math.max(1, v558)
				local v560 = v482 < 3 and v_u_10("19486A") or v_u_10("58325B")
				local v561 = Instance.new("Frame")
				v561.Name = "Role"
				v561.BorderSizePixel = 0
				v561.Active = false
				v561.Selectable = false
				v561.AnchorPoint = Vector2.zero
				v561.Position = v_u_11(0, 0)
				v561.Size = v_u_11(v_u_12(v557), (v_u_12(v559)))
				v561.ZIndex = 5
				v561.BackgroundColor3 = v560 or v_u_62
				v561.BackgroundTransparency = v560 and 0 or 1
				v561.Parent = v489
				local v562 = v_u_102
				local v563 = v_u_44(v_u_17[v_u_483], v_u_18[v_u_483])
				local v564 = v_u_12(94 * v_u_54 * v_u_56)
				local v565 = v_u_12(25 * v_u_54)
				v562(v489, "RoleName", v563, 0, 0, v564, math.max(1, v565), 17, v482 < 3 and v_u_66 or v_u_10("FFB2C9"))
			end
		end
		local v_u_567 = nil
		local v_u_568 = 0
		local v_u_569 = nil
		local v_u_570 = nil
		local function v_u_705(p571) -- name: renderSide
			-- upvalues: (ref) v_u_569, (ref) v_u_570, (copy) p_u_19, (ref) v_u_568, (copy) v_u_439, (ref) v_u_567, (ref) v_u_2, (ref) v_u_25, (copy) v_u_26, (copy) v_u_65, (copy) v_u_102, (copy) v_u_54, (copy) v_u_56, (ref) v_u_12, (copy) v_u_250, (ref) v_u_10, (copy) v_u_344, (copy) v_u_323, (copy) v_u_39, (copy) v_u_38, (copy) v_u_34, (copy) v_u_64, (ref) v_u_3, (copy) v_u_44, (copy) v_u_67, (copy) v_u_303, (copy) v_u_129, (copy) v_u_68, (copy) v_u_66, (copy) v_u_220, (ref) v_u_440, (copy) v_u_450, (ref) v_u_11, (copy) v_u_62, (copy) v_u_70, (copy) v_u_71, (copy) p_u_21
			local v572 = p_u_19.selectedHunter
			local v573 = p_u_19.inspectTeamSlot
			v_u_569 = v572
			v_u_570 = v573
			v_u_568 = v_u_568 + 1
			local v574 = v_u_568
			v_u_439:ClearAllChildren()
			v_u_567 = nil
			local v_u_575 = p_u_19.selectedHunter
			local v576 = v_u_2.PresetView(v_u_25, p_u_19.inspectTeamSlot)
			local v577 = v576.heroes[v_u_575]
			if not v577 then
				local v578 = v_u_65
				v_u_102(v_u_439, "Empty", v_u_26 and "\224\185\129\224\184\149\224\184\176\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\153\224\184\177\224\184\129\224\184\165\224\185\136\224\184\178" or "TAP A HUNTER", v_u_12(8 * v_u_54 * v_u_56), v_u_12(252 * v_u_54), v_u_12(455 * v_u_54 * v_u_56), v_u_12(64 * v_u_54), 24, v578, nil)
				return
			end
			local v_u_579 = v_u_2.Kit(v_u_575, v577.awake)
			local v580 = v_u_2.HeroStats(v576, v_u_575)
			local v581 = v576.teams[p_u_19.inspectTeamSlot]
			local v582 = table.find(v581, v_u_575)
			local v583 = v_u_579.r
			local _, v584, v585 = v_u_250(v_u_439, "Showcase", 8, 8, 455, 217, v583)
			v584.Backdrop:FindFirstChildOfClass("UIGradient"):Destroy()
			v584.Backdrop.BackgroundColor3 = v_u_10("101B33")
			local v586 = v584.Size.X.Offset
			local v587 = v584.Size.Y.Offset
			local v588 = v_u_344
			local v589 = v_u_12(v586 * 0.76)
			local v590 = v_u_12(5 * v_u_54)
			local v591 = math.max(1, v590)
			local v592 = v_u_12(13 * v_u_54)
			v588(v584, v_u_575, v577, v589, v591, v587 - math.max(1, v592), false)
			local v593 = v_u_12(54 * v_u_54)
			local v594 = math.max(1, v593)
			local v595 = math.max(28, v594)
			local v596 = v_u_12(33 * v_u_54)
			local v597 = math.max(1, v596)
			local v598 = math.max(18, v597)
			local v599 = v_u_323
			local v600 = v586 - v595
			local v601 = v_u_12(8 * v_u_54)
			local v602 = v600 - math.max(1, v601)
			local v603 = v587 - v598
			local v604 = v_u_12(7 * v_u_54)
			v599(v584, v577, v602, v603 - math.max(1, v604), v595, v598)
			local v605 = v_u_2.Rarity[v583].name
			if v_u_26 then
				if v_u_39[v605] == nil then
					local v606 = require(script.Parent.UD1Locale).th(v605)
					local v607 = v_u_39
					if v606 == v605 or not v606 then
						v606 = v_u_38:Translate(v_u_34, v605)
					end
					v607[v605] = v606
				end
				v605 = v_u_39[v605]
			end
			v_u_102(v584, "Rarity", v605, v_u_12(14 * v_u_54 * v_u_56), v_u_12(7 * v_u_54), v_u_12(207 * v_u_54 * v_u_56), v_u_12(28 * v_u_54), 17, v585, "Left")
			local v608 = v577.awake and v_u_579.awakenName or v_u_579.name
			if v_u_26 then
				if v_u_39[v608] == nil then
					local v609 = require(script.Parent.UD1Locale).th(v608)
					local v610 = v_u_39
					if v609 == v608 or not v609 then
						v609 = v_u_38:Translate(v_u_34, v608)
					end
					v610[v608] = v609
				end
				v608 = v_u_39[v608]
			end
			local v611 = v_u_64
			v_u_102(v584, "Name", v608, v_u_12(14 * v_u_54 * v_u_56), v_u_12(34 * v_u_54), v_u_12(222 * v_u_54 * v_u_56), v_u_12(61 * v_u_54), 28, v611, "Left")
			local v612 = v_u_3.Icon
			local v613 = v_u_2.Assets.Badges
			local v614 = v_u_2.RoleIcons[v_u_579.role]
			local v615 = v_u_12(14 * v_u_54 * v_u_56)
			local v616 = v_u_12(101 * v_u_54)
			local v617 = v_u_12(25 * v_u_54)
			v612(v584, v613, v614, v615, v616, (math.max(1, v617)))
			local v618 = v_u_65
			v_u_102(v584, "Role", v_u_44(string.upper(v_u_579.role)), v_u_12(46 * v_u_54 * v_u_56), v_u_12(96 * v_u_54), v_u_12(161 * v_u_54 * v_u_56), v_u_12(36 * v_u_54), 19, v618, "Left")
			local v619 = v_u_2.LevelCap(v_u_575, v577)
			local v620 = v_u_67
			v_u_102(v584, "Lvl", v_u_44("LV " .. v577.level .. " / " .. v619, "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v577.level .. "/" .. v619), v_u_12(14 * v_u_54 * v_u_56), v_u_12(132 * v_u_54), v_u_12(185 * v_u_54 * v_u_56), v_u_12(30 * v_u_54), 19, v620, "Left")
			local v621 = v_u_303
			local v622 = v_u_12(14 * v_u_54 * v_u_56)
			local v623 = v_u_12(168 * v_u_54)
			local v624 = v_u_12(21 * v_u_54)
			v621(v584, v_u_575, v577, v622, v623, math.max(1, v624), false, (v_u_12(200 * v_u_54 * v_u_56)))
			if p571 then
				task.wait()
				local v625
				if p_u_19.overlay == v_u_34 then
					v625 = v_u_34.Parent ~= nil
				else
					v625 = false
				end
				if not v625 or v574 ~= v_u_568 then
					return
				end
			end
			for v626, v627 in ipairs({ "HP", "ATK", "PWR" }) do
				local v628 = v_u_129(v_u_439, "Side" .. v627, 9 + 153 * (v626 - 1), 231, 147, 64, v_u_10("0E1932"), v_u_10("2B4266"))
				if v626 < 3 then
					local v629 = v_u_3.StatIcon
					local v630 = v_u_12(8 * v_u_54 * v_u_56)
					local v631 = v_u_12(15 * v_u_54)
					local v632 = v_u_12(31 * v_u_54)
					v629(v628, v627, v630, v631, (math.max(1, v632)))
				else
					local v633 = v_u_3.Icon
					local v634 = v_u_2.Assets.Glyphs
					local v635 = v_u_12(8 * v_u_54 * v_u_56)
					local v636 = v_u_12(15 * v_u_54)
					local v637 = v_u_12(31 * v_u_54)
					v633(v628, v634, 4, v635, v636, (math.max(1, v637)))
				end
				local v638 = v_u_65
				v_u_102(v628, "Caption", v_u_44(v627, ({ "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181", "\224\184\158\224\184\165\224\184\177\224\184\135" })[v626]), v_u_12(43 * v_u_54 * v_u_56), v_u_12(1 * v_u_54), v_u_12(100 * v_u_54 * v_u_56), v_u_12(28 * v_u_54), 15, v638, "Left")
				local v639 = v_u_3.Number(({ v580.hp, v580.atk, v580.power })[v626])
				local v640 = ({ v_u_68, v_u_10("FF9778"), v_u_66 })[v626]
				v_u_102(v628, "Value", v639, v_u_12(43 * v_u_54 * v_u_56), v_u_12(29 * v_u_54), v_u_12(99 * v_u_54 * v_u_56), v_u_12(31 * v_u_54), 21, v640, "Left")
			end
			v_u_220(v_u_439, "HunterSwap", v582 and (v_u_26 and "\224\184\153\224\184\179\224\184\173\224\184\173\224\184\129" or "REMOVE") or (#v581 >= 4 and (v_u_26 and "\224\184\170\224\184\165\224\184\177\224\184\154\224\185\128\224\184\130\224\185\137\224\184\178" or "SWAP IN") or (v_u_26 and "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\151\224\184\181\224\184\161" or "EQUIP")), 9, 302, 156, 50, v582 and v_u_10("BA3E56") or v_u_10("216CAE"), 18, function()
				-- upvalues: (ref) p_u_19, (copy) v_u_575, (ref) v_u_34, (ref) v_u_440, (ref) v_u_2, (ref) v_u_450
				local v641 = p_u_19.inspectTeamSlot
				local v642 = p_u_19.p.teams[v641]
				if table.find(v642, v_u_575) then
					p_u_19:Request("TeamRemove", {
						["key"] = v_u_575,
						["preset"] = v641
					}, function()
						-- upvalues: (ref) p_u_19, (ref) v_u_34, (ref) v_u_440
						local v643
						if p_u_19.overlay == v_u_34 then
							v643 = v_u_34.Parent ~= nil
						else
							v643 = false
						end
						if v643 then
							v_u_440()
						end
					end)
					return
				elseif #v642 < 4 then
					local v644 = v_u_2.Formation(p_u_19.p, v641)
					for v645 = 1, 4 do
						if v644[v645] then
							continue
						end
						v_u_450(v_u_575, v645)
						return
					end
				else
					p_u_19:TeamSelect(v_u_575, v641)
				end
			end)
			v_u_220(v_u_439, "HunterInfo", v_u_26 and "\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140" or "UPGRADE HUNTER", 171, 302, 290, 50, v_u_10("D97420"), 20, function()
				-- upvalues: (ref) p_u_19, (copy) v_u_575
				p_u_19.heroReturn = "heroes"
				p_u_19:Hero(v_u_575, false)
			end)
			if p571 then
				task.wait()
				local v646
				if p_u_19.overlay == v_u_34 then
					v646 = v_u_34.Parent ~= nil
				else
					v646 = false
				end
				if not v646 or v574 ~= v_u_568 then
					return
				end
			end
			for v647, v648 in ipairs({ v_u_579.passive, v_u_579.special }) do
				local v649 = string.upper(v648)
				if v_u_26 then
					local v650 = (v647 == 1 and "PASSIVE: " or "SPECIAL: ") .. v649
					local v651
					if v_u_26 then
						if v_u_39[v650] == nil then
							local v652 = require(script.Parent.UD1Locale).th(v650)
							local v653 = v_u_39
							if v652 == v650 or not v652 then
								v652 = v_u_38:Translate(v_u_34, v650)
							end
							v653[v650] = v652
						end
						v651 = v_u_39[v650]
					else
						v651 = v650
					end
					local v654 = require(script.Parent.UD1Locale).th(v649)
					local v655 = v654 ~= v649 and v654 and true or false or v651 ~= v650 and v651:gsub("^\224\184\170\224\184\129\224\184\180\224\184\165\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\184\167%s*", ""):gsub("^\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180%s*", "")
					if v655 then
						v649 = v655
					elseif v_u_26 then
						if v_u_39[v649] == nil then
							local v656 = require(script.Parent.UD1Locale).th(v649)
							v_u_39[v649] = v656 ~= v649 and v656 or v_u_38:Translate(v_u_34, v649)
						end
						v649 = v_u_39[v649]
					end
				end
				local v657 = 359 + (v647 - 1) * 34
				local v658 = v_u_439
				local v659 = v647 == 1 and v_u_10("174865") or v_u_10("5A3150")
				local v660 = v_u_12(10 * v_u_54 * v_u_56)
				local v661 = v_u_12(v657 * v_u_54)
				local v662 = v_u_12(127 * v_u_54 * v_u_56)
				local v663 = v_u_12(29 * v_u_54)
				local v664 = Instance.new("Frame")
				v664.Name = "SkillType"
				v664.BorderSizePixel = 0
				v664.Active = false
				v664.Selectable = false
				v664.AnchorPoint = Vector2.zero
				v664.Position = v_u_11(v_u_12(v660), (v_u_12(v661)))
				v664.Size = v_u_11(v_u_12(v662), (v_u_12(v663)))
				v664.ZIndex = 2
				v664.BackgroundColor3 = v659 or v_u_62
				v664.BackgroundTransparency = v659 and 0 or 1
				v664.Parent = v658
				local v665 = v647 == 1 and (v_u_26 and "\224\184\170\224\184\129\224\184\180\224\184\165\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\184\167" or "PASSIVE") or (v_u_26 and "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180" or "SPECIAL")
				local v666 = v647 == 1 and v_u_66 or v_u_10("FFB399")
				v_u_102(v664, "Label", v665, v_u_12(0 * v_u_54 * v_u_56), v_u_12(0 * v_u_54), v_u_12(127 * v_u_54 * v_u_56), v_u_12(29 * v_u_54), 16, v666, nil)
				local v667 = v_u_439
				local v668 = v647 == 1 and 223 or 309
				local v669 = v_u_64
				v_u_102(v667, "SkillName", v649, v_u_12(146 * v_u_54 * v_u_56), v_u_12(v657 * v_u_54), v_u_12(v668 * v_u_54 * v_u_56), v_u_12(29 * v_u_54), 17, v669, "Left")
				if v647 ~= 1 then
					continue
				end
				v_u_220(v_u_439, "PassiveInfo", v_u_26 and "\224\184\148\224\184\185\224\184\156\224\184\165" or "INFO", 375, v657 - 2, 85, 33, v_u_10("295888"), 16, function()
					-- upvalues: (ref) v_u_439, (copy) v_u_579
					require(script.Parent.HunterPassiveView).Open(v_u_439, v_u_579)
				end)
			end
			local v_u_670 = v_u_129(v_u_439, "Awakening", 9, 431, 452, 113, v_u_10("0F1B34"), v_u_10("334D77"))
			local v671
			if v583 == 6 then
				if v_u_26 then
					if v_u_39.DIVINE == nil then
						local v672 = require(script.Parent.UD1Locale).th("DIVINE")
						local v673 = v_u_39
						if v672 == "DIVINE" or not v672 then
							v672 = v_u_38:Translate(v_u_34, "DIVINE")
						end
						v673.DIVINE = v672
					end
					v671 = v_u_39.DIVINE
				else
					v671 = "DIVINE"
				end
				if not v671 then
					v671 = v577.awake and (v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167" or "AWAKENED") or (v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135" or "AWAKENING")
				end
			else
				v671 = v577.awake and (v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167" or "AWAKENED") or (v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135" or "AWAKENING")
			end
			local v674 = v_u_67
			v_u_102(v_u_670, "Awake", v671, v_u_12(12 * v_u_54 * v_u_56), v_u_12(3 * v_u_54), v_u_12(171 * v_u_54 * v_u_56), v_u_12(32 * v_u_54), 18, v674, "Left")
			local v675 = v_u_65
			v_u_102(v_u_670, "Effect", v583 == 6 and (v_u_26 and "\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 80" or "MAX LV 80") or (v_u_26 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148/\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 \195\1511.2 \226\128\162 \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 80" or "HP/ATK x1.2  CAP LV 80"), v_u_12(183 * v_u_54 * v_u_56), v_u_12(4 * v_u_54), v_u_12(258 * v_u_54 * v_u_56), v_u_12(30 * v_u_54), 15, v675, "Right")
			local v676 = v577.copies or 0
			local v677 = v676 > 0 and v_u_44("GRADE UP x" .. v676, "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\128\224\184\129\224\184\163\224\184\148 x" .. v676) or (v_u_26 and "\224\185\128\224\184\129\224\184\163\224\184\148 +" or "GRADE +") .. (v577.grade or 0) .. (v577.grade == 5 and (v_u_26 and " \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" or " MAX" or " / 5") or " / 5")
			v_u_220(v_u_670, "GradeOpen", v583 == 6 and (v_u_26 and "\224\185\128\224\184\129\224\184\163\224\184\148 / \224\184\156\224\184\153\224\184\182\224\184\129" or "GRADE / SEAL") or v677, 266, 43, 174, 56, v_u_70, 16, function()
				-- upvalues: (ref) p_u_19, (copy) v_u_575
				p_u_19:HunterGrade(v_u_575)
			end)
			if v_u_2.HunterLooks[v_u_575] then
				v_u_220(v_u_670, "HunterSkins", v_u_26 and "\224\184\170\224\184\129\224\184\180\224\184\153" or "SKINS", 353, 3, 91, 35, v_u_71, 15, function()
					-- upvalues: (ref) p_u_19, (copy) v_u_575
					p_u_19:DuoLooks(function()
						-- upvalues: (ref) p_u_19
						p_u_19:Heroes()
					end, v_u_575)
				end)
				v_u_670.Effect.Visible = false
			end
			local _, v678, v679, _, v_u_680 = p_u_21(v576, v_u_575, v577)
			local v_u_681 = v583 == 4
			local v_u_682
			if v_u_681 then
				v_u_682 = not v577.awake
				if v_u_682 then
					v_u_682 = not v679
				end
			else
				v_u_682 = v_u_681
			end
			if v583 == 6 then
				local v683 = v_u_68
				v_u_102(v_u_670, "Done", v_u_26 and "\224\184\163\224\185\136\224\184\178\224\184\135\224\184\170\224\184\161\224\184\154\224\184\185\224\184\163\224\184\147\224\185\140" or "FINAL FORM", v_u_12(12 * v_u_54 * v_u_56), v_u_12(42 * v_u_54), v_u_12(242 * v_u_54 * v_u_56), v_u_12(56 * v_u_54), 20, v683, "Left")
			elseif v577.awake then
				local v684 = v_u_68
				v_u_102(v_u_670, "Done", v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167" or "AWAKENED!", v_u_12(12 * v_u_54 * v_u_56), v_u_12(42 * v_u_54), v_u_12(242 * v_u_54 * v_u_56), v_u_12(56 * v_u_54), 21, v684, "Left")
			else
				local v_u_685 = nil
				local function v701(p686, p687, p688) -- name: line
					-- upvalues: (copy) v_u_670, (ref) v_u_68, (ref) v_u_10, (ref) v_u_54, (ref) v_u_56, (ref) v_u_12, (ref) v_u_11, (ref) v_u_62, (ref) v_u_102
					local v689 = v_u_670
					local v690 = 47 + 33 * (p686 - 1)
					local v691 = p687 and v_u_68 or v_u_10("FC9660")
					local v692 = v_u_12(13 * v_u_54 * v_u_56)
					local v693 = v_u_12(v690 * v_u_54)
					local v694 = v_u_12(9 * v_u_54 * v_u_56)
					local v695 = v_u_12(9 * v_u_54)
					local v696 = Instance.new("Frame")
					v696.Name = "Check"
					v696.BorderSizePixel = 0
					v696.Active = false
					v696.Selectable = false
					v696.AnchorPoint = Vector2.zero
					v696.Position = v_u_11(v_u_12(v692), (v_u_12(v693)))
					v696.Size = v_u_11(v_u_12(v694), (v_u_12(v695)))
					v696.ZIndex = 2
					v696.BackgroundColor3 = v691 or v_u_62
					v696.BackgroundTransparency = v691 and 0 or 1
					v696.Parent = v689
					local v697 = v_u_670
					local v698 = "AwakenNeed" .. p686
					local v699 = 36 + 32 * (p686 - 1)
					local v700 = p687 and v_u_68 or v_u_10("FFB085")
					return v_u_102(v697, v698, p688, v_u_12(33 * v_u_54 * v_u_56), v_u_12(v699 * v_u_54), v_u_12(228 * v_u_54 * v_u_56), v_u_12(30 * v_u_54), 16, v700, "Left"), v696
				end
				v701(1, v678, (v_u_26 and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " or "LEVEL ") .. v577.level .. " / 60")
				local v_u_702, v_u_703 = v701(2, v679, "")
				v_u_567 = function()
					-- upvalues: (copy) v_u_681, (ref) v_u_25, (copy) v_u_575, (ref) v_u_685, (copy) v_u_702, (ref) v_u_26, (ref) v_u_3, (copy) v_u_680, (ref) v_u_68, (ref) v_u_10, (copy) v_u_703
					local v704
					if v_u_681 then
						v704 = v_u_25.medals and v_u_25.medals[v_u_575] or 0
					else
						v704 = v_u_25.gems or 0
					end
					if v_u_685 ~= v704 then
						v_u_685 = v704
						v_u_702.Text = (v_u_681 and (v_u_26 and "\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141 " or "MEDAL ") or (v_u_26 and "\224\185\128\224\184\158\224\184\138\224\184\163 " or "GEMS ")) .. v_u_3.Number(v704) .. " / " .. v_u_680
						v_u_702.TextColor3 = v_u_680 <= v704 and v_u_68 or v_u_10("FFB085")
						v_u_703.BackgroundColor3 = v_u_680 <= v704 and v_u_68 or v_u_10("FC9660")
					end
				end
				v_u_567()
			end
			v_u_220(v_u_439, "HunterDetails", v_u_682 and (v_u_26 and "\224\184\171\224\184\178\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141" or "FIND MEDAL") or (v_u_26 and "\224\184\163\224\184\178\224\184\162\224\184\165\224\184\176\224\185\128\224\184\173\224\184\181\224\184\162\224\184\148" or "DETAILS"), 9, 552, 182, 51, v_u_70, 19, function()
				-- upvalues: (copy) v_u_682, (ref) p_u_19, (copy) v_u_575
				if v_u_682 then
					p_u_19.heroReturn = "heroes"
					p_u_19:Smith("mythic", v_u_575, {
						["medalKey"] = v_u_575
					})
				else
					p_u_19.heroReturn = "heroes"
					p_u_19:Hero(v_u_575, false)
				end
			end)
			if v583 ~= 6 then
				v_u_220(v_u_439, "HunterAwake", v577.awake and (v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167" or "AWAKENED") or (v_u_26 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135" or "AWAKEN"), 198, 552, 263, 51, v577.awake and v_u_70 or v_u_71, 22, function()
					-- upvalues: (ref) p_u_19, (copy) v_u_575
					p_u_19.heroReturn = "heroes"
					p_u_19:Hero(v_u_575, true)
				end)
			end
		end
		local v_u_706 = {}
		local function v_u_865(p707, p_u_708) -- name: drawCard
			-- upvalues: (ref) v_u_25, (ref) v_u_2, (copy) v_u_250, (copy) v_u_427, (copy) v_u_426, (ref) v_u_11, (copy) v_u_430, (ref) v_u_12, (copy) v_u_706, (copy) v_u_176, (copy) v_u_454, (ref) v_u_455, (copy) v_u_46, (copy) v_u_26, (copy) v_u_54, (ref) v_u_3, (ref) v_u_10, (copy) v_u_62, (copy) v_u_102, (copy) v_u_44, (copy) v_u_64, (copy) v_u_323, (copy) v_u_303, (copy) p_u_19, (copy) v_u_361, (copy) v_u_277, (copy) p_u_21, (copy) v_u_67, (copy) v_u_432, (ref) v_u_4
			local v709 = v_u_25.heroes[p_u_708]
			if not v709 then
				return
			end
			local v710 = v_u_2.Heroes[p_u_708]
			local v711 = (p707 - 1) % 6
			local v712 = (p707 - 1) / 6
			local v713 = math.floor(v712)
			local v714, v715 = v_u_250(nil, "OwnedHunter_" .. p_u_708, v711 * v_u_427, 0, v_u_426, 111, v710.r)
			v714.Position = v_u_11(v714.Position.X.Offset, (v_u_12(v713 * v_u_430)))
			v714:SetAttribute("HunterKey", p_u_708)
			v714:SetAttribute("RosterIndex", p707)
			v_u_706[p_u_708] = {
				["index"] = p707,
				["shell"] = v714
			}
			local v717 = v_u_176(v714, function(p716)
				-- upvalues: (ref) v_u_454, (ref) v_u_455, (copy) p_u_708
				if v_u_454.tap(p716) then
					v_u_455(p_u_708, true)
				end
			end)
			v_u_454.bind(v717, p_u_708, v709.awake)
			local v718 = v715.Size.X.Offset
			local v719 = v715.Size.Y.Offset
			local v720, v721
			if v_u_46 and v_u_26 then
				local v722 = v_u_12(24 * v_u_54)
				v720 = math.max(12, v722)
				if not v720 then
					v721 = v_u_12(20 * v_u_54)
					v720 = math.max(8, v721)
				end
			else
				v721 = v_u_12(20 * v_u_54)
				v720 = math.max(8, v721)
			end
			local v723 = v719 - v720
			local v724 = v723 + v_u_12(4 * v_u_54) - 1
			if v_u_46 then
				local v725 = v718 - 2
				local v726 = v_u_12(9 * v_u_54)
				local v727 = v723 + math.max(1, v726)
				local v728 = math.min(v725, v727)
				local v729 = (v709.grade or 0) > 0 and 0.33 or 0.56
				local v730 = v_u_12((v718 - v728) * v729)
				local v731 = v_u_3.Portrait(v715, p_u_708, v730, 1, v728, v709.awake, 0.7, nil, v_u_2.HunterLook(v_u_25, p_u_708))
				v731.Name = "Portrait"
				v731.ZIndex = 4
				v731.AnchorPoint = Vector2.zero
				v731.Position = v_u_11(v_u_12(v730), 1)
				v731.Size = v_u_11(v_u_12(v728), (v_u_12(v728)))
			else
				local v732 = v_u_12((v718 - v724) * ((v709.grade or 0) > 0 and 0.46 or 0.58))
				local v733 = v_u_3.Portrait(v715, p_u_708, v732, 1, v724, v709.awake, 0.7, nil, v_u_2.HunterLook(v_u_25, p_u_708))
				v733.Name = "Portrait"
				v733.ZIndex = 4
				v733.AnchorPoint = Vector2.zero
				v733.Position = v_u_11(v_u_12(v732), 1)
				v733.Size = v_u_11(v_u_12(v724), (v_u_12(v724)))
			end
			local v734 = v_u_3.Icon
			local v735 = v_u_2.Assets.Badges
			local v736 = v_u_2.RoleIcons[v710.role]
			local v737 = v_u_12(18 * v_u_54)
			v734(v715, v735, v736, 1, 1, (math.max(1, v737))).ZIndex = 8
			local v738 = v_u_3.Icon
			local v739 = v_u_2.Assets.Badges
			local v740 = v_u_2.ElementIcons[v710.element]
			local v741 = v_u_12(21 * v_u_54)
			local v742 = math.max(1, v741)
			local v743 = v_u_12(18 * v_u_54)
			v738(v715, v739, v740, 1, v742, (math.max(1, v743))).ZIndex = 8
			if v710.element2 then
				local v744 = v_u_3.Icon
				local v745 = v_u_2.Assets.Badges
				local v746 = v_u_2.ElementIcons[v710.element2]
				local v747 = v_u_12(41 * v_u_54)
				local v748 = math.max(1, v747)
				local v749 = v_u_12(18 * v_u_54)
				v744(v715, v745, v746, 1, v748, (math.max(1, v749))).ZIndex = 8
			end
			local v750 = v_u_12(24 * v_u_54)
			local v751 = v723 - math.max(1, v750)
			local v752 = v718 - 2
			local v753 = v_u_12(24 * v_u_54)
			local v754 = math.max(1, v753)
			local v755 = v_u_10("0A1023")
			local v756 = Instance.new("Frame")
			v756.Name = "Shade"
			v756.BorderSizePixel = 0
			v756.Active = false
			v756.Selectable = false
			v756.AnchorPoint = Vector2.zero
			v756.Position = v_u_11(1, (v_u_12(v751)))
			v756.Size = v_u_11(v_u_12(v752), (v_u_12(v754)))
			v756.ZIndex = 5
			v756.BackgroundColor3 = v755 or v_u_62
			v756.BackgroundTransparency = v755 and 0 or 1
			v756.Parent = v715
			local v757 = Instance.new("UIGradient")
			v757.Rotation = 90
			v757.Transparency = NumberSequence.new(1, 0.18)
			v757.Parent = v756
			local v758 = (v709.grade or 0) > 0
			local v759
			if v_u_46 then
				local v760 = v718 * 0.47
				local v761 = math.floor(v760)
				local v762 = v_u_12(61 * v_u_54)
				local v763 = math.max(1, v762)
				local v764 = math.max(28, v763)
				local v765 = math.min(v761, v764)
				local v766 = v723 * 0.61
				local v767 = math.floor(v766)
				local v768 = v_u_12(40 * v_u_54)
				local v769 = math.max(1, v768)
				local v770 = math.max(18, v769)
				local v771 = math.min(v767, v770)
				if v758 then
					v759 = v723 - v771 - 1
				else
					v759 = v723
				end
				local v772 = v718 - v765 - 1
				local v773 = v758 and v772 - 1 or v718 - 1
				local v774 = v_u_12(4 * v_u_54)
				local v775 = v773 - math.max(1, v774)
				local v776, v777, v778, v779, v780, v781
				if v_u_26 then
					local v782 = v_u_12(28 * v_u_54)
					local v783 = math.max(1, v782)
					v776 = math.max(13, v783)
					if v776 then
						v777 = v_u_102
						v778 = v_u_44("LV " .. v709.level, "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v709.level)
						v779 = v_u_12(4 * v_u_54)
						v777(v715, "Level", v778, math.max(1, v779), v723 - v776, v775, v776, 20, v_u_64, "Left")
						v_u_323(v715, v709, v772, v759, v765, v771)
					else
						v780 = v_u_12(22 * v_u_54)
						v781 = math.max(1, v780)
						v776 = math.max(10, v781)
						v777 = v_u_102
						v778 = v_u_44("LV " .. v709.level, "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v709.level)
						v779 = v_u_12(4 * v_u_54)
						v777(v715, "Level", v778, math.max(1, v779), v723 - v776, v775, v776, 20, v_u_64, "Left")
						v_u_323(v715, v709, v772, v759, v765, v771)
					end
				else
					v780 = v_u_12(22 * v_u_54)
					v781 = math.max(1, v780)
					v776 = math.max(10, v781)
					v777 = v_u_102
					v778 = v_u_44("LV " .. v709.level, "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v709.level)
					v779 = v_u_12(4 * v_u_54)
					v777(v715, "Level", v778, math.max(1, v779), v723 - v776, v775, v776, 20, v_u_64, "Left")
					v_u_323(v715, v709, v772, v759, v765, v771)
				end
			else
				local v784 = v_u_102
				local v785 = v_u_44("LV " .. v709.level, "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v709.level)
				local v786 = v_u_12(4 * v_u_54)
				local v787 = math.max(1, v786)
				local v788 = v_u_12(18 * v_u_54)
				local v789 = v723 - math.max(1, v788)
				local v790 = v_u_12((v758 and 50 or 8) * v_u_54)
				local v791 = v718 - math.max(1, v790)
				local v792 = v_u_12(19 * v_u_54)
				v784(v715, "Level", v785, v787, v789, v791, math.max(1, v792), 18, v_u_64, "Left")
				local v793 = v_u_323
				local v794 = v_u_12(44 * v_u_54)
				local v795 = v718 - math.max(1, v794)
				local v796 = v_u_12(28 * v_u_54)
				local v797 = v723 - math.max(1, v796)
				local v798 = v_u_12(42 * v_u_54)
				local v799 = math.max(1, v798)
				local v800 = v_u_12(27 * v_u_54)
				v793(v715, v709, v795, v797, v799, (math.max(1, v800)))
				v759 = v723
			end
			local v801 = v718 - 2
			local v802 = v720 - 1
			local v803 = v_u_10("0A1023")
			local v804 = Instance.new("Frame")
			v804.Name = "StarBed"
			v804.BorderSizePixel = 0
			v804.Active = false
			v804.Selectable = false
			v804.AnchorPoint = Vector2.zero
			v804.Position = v_u_11(1, (v_u_12(v723)))
			v804.Size = v_u_11(v_u_12(v801), (v_u_12(v802)))
			v804.ZIndex = 6
			v804.BackgroundColor3 = v803 or v_u_62
			v804.BackgroundTransparency = v803 and 0 or 1
			v804.Parent = v715
			local v805 = v_u_303
			local v806 = v_u_12(v718 / 2)
			local v807 = v_u_12(16 * v_u_54)
			local v808 = (v720 - math.max(1, v807)) / 2
			local v809 = v723 + math.floor(v808)
			local v810 = v_u_12(16 * v_u_54)
			v805(v715, p_u_708, v709, v806, v809, math.max(1, v810), true, v718 - 2)
			local v811 = p_u_19.selectedHunter == p_u_708
			local v812 = table.find(v_u_25.teams[p_u_19.inspectTeamSlot], p_u_708)
			local v813
			if v811 then
				local v814 = v_u_12(15 * v_u_54)
				local v815 = math.max(1, v814)
				local v816 = v_u_12(4 * v_u_54)
				local v817 = math.max(1, v816)
				v813 = v815 + math.max(3, v817) * 2 or 1
			else
				v813 = 1
			end
			if v811 then
				v_u_361(v715)
			end
			if v812 then
				local v818 = v_u_277
				local v819 = v718 - v813
				local v820 = v_u_12(20 * v_u_54)
				local v821 = v819 - math.max(1, v820)
				local v822 = v_u_12(20 * v_u_54)
				v818(v715, v821, 1, (math.max(1, v822)))
				local v823 = v_u_12(21 * v_u_54)
				v813 = v813 + math.max(1, v823)
			end
			local v824 = v_u_2.CrestById[v709.crest] ~= nil
			local v825 = v_u_12(23 * v_u_54)
			local v826 = math.max(1, v825)
			local v827 = v_u_12(21 * v_u_54)
			local v828 = math.max(1, v827)
			if v_u_46 and (v758 and v824) then
				local v829 = v_u_12(20 * v_u_54)
				local v830 = math.max(1, v829)
				local v831 = v759 - 2
				local v832 = math.min(v830, v831)
				v828 = math.max(1, v832)
				v826 = 1
				local v833 = v718 - v813 - v828
				local v834 = v_u_2.CrestById[v709.crest]
				if v834 then
					local v835 = v_u_3.CrestIcon(v715, v834, v833, v826, v828)
					v835.ZIndex = 9
					v835.CrestArt.ResampleMode = Enum.ResamplerMode.Pixelated
				end
				v813 = v813 + (v828 + 1)
			else
				local v836 = v718 - v828 - 1
				local v837 = v_u_2.CrestById[v709.crest]
				if v837 then
					local v838 = v_u_3.CrestIcon(v715, v837, v836, v826, v828)
					v838.ZIndex = 9
					v838.CrestArt.ResampleMode = Enum.ResamplerMode.Pixelated
				end
			end
			local v839, v840, v841, v842, v843, v844, v845, v846, v847
			if p_u_21(v_u_25, p_u_708, v709) then
				local v848 = v824 and v826 + v828
				if not v848 then
					local v849 = v_u_12(21 * v_u_54)
					v848 = math.max(1, v849)
				end
				local v850 = v_u_12(21 * v_u_54)
				local v851 = v718 - math.max(1, v850)
				if v_u_46 and v758 then
					local v852 = v_u_12(17 * v_u_54)
					if v759 < v848 + math.max(1, v852) or (v811 or v812) then
						local v853 = v718 - v813
						local v854 = v_u_12(18 * v_u_54)
						v851 = v853 - math.max(1, v854)
						local v855 = v_u_12(19 * v_u_54)
						v813 = v813 + math.max(1, v855)
						v848 = 1
					end
				end
				local v856 = v_u_102
				local v857 = "AwakenReady"
				local v858 = "^"
				local v859 = v_u_12(18 * v_u_54)
				local v860 = math.max(1, v859)
				local v861, v862
				if v_u_46 then
					local v863 = v_u_12(17 * v_u_54)
					local v864 = math.max(1, v863)
					v861 = math.max(10, v864)
					if v861 then
						v856(v715, v857, v858, v851, v848, v860, v861, v_u_46 and 21 or 16, v_u_67)
					else
						v862 = v_u_12(17 * v_u_54)
						v861 = math.max(1, v862)
						v856(v715, v857, v858, v851, v848, v860, v861, v_u_46 and 21 or 16, v_u_67)
					end
				else
					v862 = v_u_12(17 * v_u_54)
					v861 = math.max(1, v862)
					v856(v715, v857, v858, v851, v848, v860, v861, v_u_46 and 21 or 16, v_u_67)
				end
				v714.Parent = v_u_432
				v839 = v_u_4.Bind
				v840 = p_u_19
				v841 = "hunter_" .. p_u_708
				v842 = v_u_12(16 * v_u_54)
				v843 = math.max(1, v842)
				v844 = -v813
				v845 = v_u_12(8 * v_u_54)
				v846 = v844 - math.max(1, v845)
				v847 = v_u_12(9 * v_u_54)
				v839(v840, v715, v841, v843, v846, (math.max(1, v847)))
			else
				v714.Parent = v_u_432
				v839 = v_u_4.Bind
				v840 = p_u_19
				v841 = "hunter_" .. p_u_708
				v842 = v_u_12(16 * v_u_54)
				v843 = math.max(1, v842)
				v844 = -v813
				v845 = v_u_12(8 * v_u_54)
				v846 = v844 - math.max(1, v845)
				v847 = v_u_12(9 * v_u_54)
				v839(v840, v715, v841, v843, v846, (math.max(1, v847)))
			end
		end
		v_u_455 = function(p866, p867)
			-- upvalues: (ref) v_u_4, (copy) p_u_19, (copy) v_u_706, (copy) v_u_865, (copy) v_u_457, (copy) v_u_705
			v_u_4.Open(p_u_19, "hunter_" .. p866)
			local v868 = p_u_19.selectedHunter
			if v868 == p866 then
				if p867 then
					p_u_19.heroReturn = "heroes"
					p_u_19:Hero(p866, false)
				end
			else
				p_u_19.selectedHunter = p866
				local v869 = v_u_706[v868]
				if v869 then
					v869.shell:Destroy()
					v_u_706[v868] = nil
					v_u_865(v869.index, v868)
				end
				local v870 = v_u_706[p866]
				if v870 then
					v870.shell:Destroy()
					v_u_706[p866] = nil
					v_u_865(v870.index, p866)
				end
				if v_u_457[v868] then
					v_u_457[v868].Visible = false
				end
				if v_u_457[p866] then
					v_u_457[p866].Visible = true
				end
				v_u_705()
			end
		end
		local v_u_871 = nil
		local v_u_872 = nil
		local function v_u_902(p873)
			-- upvalues: (copy) v_u_432, (copy) v_u_706, (ref) v_u_11, (ref) v_u_12, (copy) v_u_62, (copy) p_u_20, (copy) p_u_19, (ref) v_u_13, (ref) v_u_14, (copy) v_u_416, (ref) v_u_871, (ref) v_u_872, (copy) v_u_430, (copy) v_u_431, (ref) v_u_3, (copy) v_u_865, (copy) v_u_26, (copy) v_u_65, (copy) v_u_102, (copy) v_u_54, (copy) v_u_56
			v_u_432:SetAttribute("RosterMounted", true)
			local v874 = v_u_432.CanvasPosition.Y
			local v875 = p873 and 0 or v874
			local v_u_876 = v_u_432:FindFirstChild("Outgoing")
			if v_u_876 then
				for _, v877 in ipairs(v_u_432:GetChildren()) do
					if v877 == v_u_876 then
						continue
					end
					v877:Destroy()
				end
			elseif next(v_u_706) then
				local v878 = v_u_432.Size.X.Offset
				local v879 = v_u_432.CanvasSize.Y.Offset
				local v880 = Instance.new("Frame")
				v880.Name = "Outgoing"
				v880.BorderSizePixel = 0
				v880.Active = false
				v880.Selectable = false
				v880.AnchorPoint = Vector2.zero
				v880.Position = v_u_11(0, 0)
				v880.Size = v_u_11(v_u_12(v878), (v_u_12(v879)))
				v880.ZIndex = 40
				v880.BackgroundColor3 = v_u_62
				v880.BackgroundTransparency = 1
				v880.Parent = nil
				v_u_876 = v880
				v_u_876.Interactable = false
				for _, v881 in ipairs(v_u_432:GetChildren()) do
					v881.Parent = v_u_876
				end
				v_u_876.Parent = v_u_432
			else
				v_u_432:ClearAllChildren()
			end
			local v882 = v_u_706
			table.clear(v882)
			local v_u_883 = p_u_20(p_u_19, true, v_u_13[p_u_19.heroRole], v_u_14[p_u_19.heroElement], v_u_416.Text:lower(), p_u_19.heroSort)
			local v884 = table.concat({
				p_u_19.heroRole,
				p_u_19.heroElement,
				p_u_19.heroSort,
				v_u_416.Text
			}, "/")
			v_u_871 = v_u_883
			v_u_872 = v884
			local v885 = #v_u_883 / 6
			local v886 = math.ceil(v885)
			local v887 = v_u_432.Size.Y.Offset
			local v888 = v_u_12((v886 - 1) * v_u_430) + v_u_431
			local v889 = math.max(v887, v888)
			v_u_432.CanvasSize = v_u_11(0, v889)
			local v890 = v889 - v_u_432.Size.Y.Offset
			local v891 = math.clamp(v875, 0, v890)
			v_u_432.CanvasPosition = Vector2.new(0, v891)
			if v_u_876 then
				v_u_876.Position = v_u_11(0, v_u_12(v891 - v874) + v_u_876.Position.Y.Offset)
				v_u_876.Size = v_u_11(v_u_432.Size.X.Offset, 1)
				v_u_876:SetAttribute("Pass", (v_u_876:GetAttribute("Pass") or 0) + 1)
				local v_u_892 = v_u_876:GetAttribute("Pass")
				local v893 = #v_u_883
				local v_u_894 = math.min(v893, 18)
				task.spawn(function()
					-- upvalues: (ref) v_u_706, (copy) v_u_894, (ref) v_u_876, (copy) v_u_892
					local v895 = os.clock()
					game:GetService("RunService").RenderStepped:Wait()
					local v896 = 0
					for _ in pairs(v_u_706) do
						v896 = v896 + 1
					end
					if v_u_894 > v896 and (os.clock() - v895 <= 0.4 and (v_u_876.Parent and v_u_876:GetAttribute("Pass") == v_u_892)) then
						break
					end
					if v_u_876.Parent and v_u_876:GetAttribute("Pass") == v_u_892 then
						v_u_876:Destroy()
					end
				end)
			end
			v_u_3.MountRows(v_u_432, #v_u_883, 6, v_u_430, function(p897)
				-- upvalues: (ref) v_u_865, (copy) v_u_883
				v_u_865(p897, v_u_883[p897])
			end, true, function(p898)
				-- upvalues: (copy) v_u_883, (ref) v_u_706
				local v899 = v_u_883[p898]
				local v900 = v_u_706[v899]
				if v900 and v900.index == p898 then
					v_u_706[v899] = nil
					v900.shell:Destroy()
				end
			end, 3)
			if #v_u_883 == 0 then
				local v901 = v_u_65
				v_u_102(v_u_432, "NoMatches", v_u_26 and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\154\224\184\153\224\184\177\224\184\129\224\184\165\224\185\136\224\184\178\224\184\151\224\184\181\224\185\136\224\184\149\224\184\163\224\184\135\224\184\129\224\184\177\224\184\153" or "NO MATCHING HUNTERS", v_u_12(0 * v_u_54 * v_u_56), v_u_12(105 * v_u_54), v_u_12(930 * v_u_54 * v_u_56), v_u_12(76 * v_u_54), 23, v901, nil)
			end
		end
		v_u_456 = function(p903)
			-- upvalues: (copy) v_u_566, (ref) v_u_902, (copy) v_u_705
			v_u_566()
			v_u_902(p903)
			v_u_705()
		end
		local v_u_904 = v_u_13
		local function v_u_906(p905)
			-- upvalues: (copy) v_u_26, (copy) v_u_44, (ref) v_u_13
			return p905 == 1 and (v_u_26 and "\224\184\170\224\184\178\224\184\162\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "CLASS / ALL") or (v_u_26 and "\224\184\170\224\184\178\224\184\162 / " or "CLASS / ") .. v_u_44(string.upper(v_u_13[p905]))
		end
		local v_u_907 = nil
		local v908 = "HunterClass"
		local v909 = p_u_19.heroRole
		local v910
		if v909 == 1 then
			v910 = v_u_26 and "\224\184\170\224\184\178\224\184\162\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "CLASS / ALL"
		else
			v910 = (v_u_26 and "\224\184\170\224\184\178\224\184\162 / " or "CLASS / ") .. v_u_44(string.upper(v_u_13[v909]))
		end
		local v_u_911 = "heroRole"
		local _, v912 = v_u_220(v414, v908, v910, 233, 0, 205, 46, v_u_69, 19, function()
			-- upvalues: (copy) p_u_19, (copy) v_u_911, (copy) v_u_904, (ref) v_u_907, (copy) v_u_906, (ref) v_u_902
			p_u_19[v_u_911] = p_u_19[v_u_911] % #v_u_904 + 1
			v_u_907.Text = v_u_906(p_u_19[v_u_911])
			v_u_902(true)
		end)
		local _ = v912
		local v_u_913 = v_u_14
		local function v_u_915(p914)
			-- upvalues: (copy) v_u_26, (copy) v_u_44, (ref) v_u_14
			return p914 == 1 and (v_u_26 and "\224\184\151\224\184\184\224\184\129\224\184\152\224\184\178\224\184\149\224\184\184" or "TYPE / ALL") or (v_u_26 and "\224\184\152\224\184\178\224\184\149\224\184\184 / " or "TYPE / ") .. v_u_44(string.upper(v_u_14[p914]))
		end
		local v_u_916 = nil
		local v917 = "HunterType"
		local v918 = p_u_19.heroElement
		local v919
		if v918 == 1 then
			v919 = v_u_26 and "\224\184\151\224\184\184\224\184\129\224\184\152\224\184\178\224\184\149\224\184\184" or "TYPE / ALL"
		else
			v919 = (v_u_26 and "\224\184\152\224\184\178\224\184\149\224\184\184 / " or "TYPE / ") .. v_u_44(string.upper(v_u_14[v918]))
		end
		local v_u_920 = "heroElement"
		local _, v921 = v_u_220(v414, v917, v919, 446, 0, 207, 46, v_u_69, 19, function()
			-- upvalues: (copy) p_u_19, (copy) v_u_920, (copy) v_u_913, (ref) v_u_916, (copy) v_u_915, (ref) v_u_902
			p_u_19[v_u_920] = p_u_19[v_u_920] % #v_u_913 + 1
			v_u_916.Text = v_u_915(p_u_19[v_u_920])
			v_u_902(true)
		end)
		local _ = v921
		local v_u_922 = v_u_15
		local function v_u_924(p923)
			-- upvalues: (copy) v_u_44, (ref) v_u_15, (ref) v_u_16
			return v_u_44("SORT / " .. v_u_15[p923], "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\135\224\184\149\224\184\178\224\184\161" .. v_u_16[p923])
		end
		local v_u_925 = nil
		local v926 = p_u_19.heroSort
		local v_u_927 = "heroSort"
		local _, v928 = v_u_220(v414, "HunterSort", v_u_44("SORT / " .. v_u_15[v926], "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\135\224\184\149\224\184\178\224\184\161" .. v_u_16[v926]), 661, 0, 287, 46, v_u_69, 19, function()
			-- upvalues: (copy) p_u_19, (copy) v_u_927, (copy) v_u_922, (ref) v_u_925, (copy) v_u_924, (ref) v_u_902
			p_u_19[v_u_927] = p_u_19[v_u_927] % #v_u_922 + 1
			v_u_925.Text = v_u_924(p_u_19[v_u_927])
			v_u_902(true)
		end)
		v_u_925 = v928
		local v_u_929 = 0
		v_u_416:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (copy) p_u_19, (copy) v_u_416, (ref) v_u_929, (copy) v_u_34, (ref) v_u_902
			p_u_19.heroSearch = v_u_416.Text
			v_u_929 = v_u_929 + 1
			local v_u_930 = v_u_929
			task.delay(0.07, function()
				-- upvalues: (ref) p_u_19, (ref) v_u_34, (copy) v_u_930, (ref) v_u_929, (ref) v_u_902
				local v931
				if p_u_19.overlay == v_u_34 then
					v931 = v_u_34.Parent ~= nil
				else
					v931 = false
				end
				if v931 and v_u_930 == v_u_929 then
					v_u_902(true)
				end
			end)
		end)
		task.spawn(function()
			-- upvalues: (copy) p_u_19, (copy) v_u_34, (copy) v_u_404, (copy) v_u_566, (copy) v_u_439, (copy) v_u_705, (copy) v_u_432, (ref) v_u_902, (ref) v_u_30, (copy) v_u_430, (ref) v_u_12
			game:GetService("RunService").RenderStepped:Wait()
			task.wait()
			local v932
			if p_u_19.overlay == v_u_34 then
				v932 = v_u_34.Parent ~= nil
			else
				v932 = false
			end
			if v932 then
				if #v_u_404:GetChildren() == 0 then
					v_u_566(true)
				end
				task.wait()
				local v933
				if p_u_19.overlay == v_u_34 then
					v933 = v_u_34.Parent ~= nil
				else
					v933 = false
				end
				if v933 then
					if #v_u_439:GetChildren() == 0 then
						v_u_705(true)
					end
					task.wait()
					local v934
					if p_u_19.overlay == v_u_34 then
						v934 = v_u_34.Parent ~= nil
					else
						v934 = false
					end
					if v934 and not v_u_432:GetAttribute("RosterMounted") then
						v_u_902(true)
						if v_u_30 > 0 then
							v_u_432.CanvasPosition = Vector2.new(0, (v_u_12(v_u_30 * v_u_430)))
						end
					end
				else
					return
				end
			else
				return
			end
		end)
		local function v_u_938(p935, p936) -- name: lineup
			-- upvalues: (ref) v_u_2
			local v937 = v_u_2.Formation(p935, p936)
			return table.concat({
				v937[1] or "",
				v937[2] or "",
				v937[3] or "",
				v937[4] or ""
			}, ",")
		end
		local function v_u_962(_, p939, p940, p941) -- name: refreshXP
			-- upvalues: (copy) p_u_19, (copy) v_u_34, (ref) v_u_25, (ref) v_u_2, (copy) v_u_938, (copy) p_u_21, (ref) v_u_871, (copy) p_u_20, (ref) v_u_13, (ref) v_u_14, (copy) v_u_416, (ref) v_u_456, (copy) v_u_706, (copy) v_u_865, (copy) v_u_566, (copy) v_u_705, (ref) v_u_567
			local v942
			if p_u_19.overlay == v_u_34 then
				v942 = v_u_34.Parent ~= nil
			else
				v942 = false
			end
			if not v942 then
				return
			end
			local v943 = v_u_25
			v_u_25 = p939
			if not v_u_2.CanPreset(v_u_25, p_u_19.inspectTeamSlot) or p_u_19.selectedHunter and not v_u_25.heroes[p_u_19.selectedHunter] then
				p_u_19:Heroes()
				return
			end
			local v944 = p_u_19.inspectTeamSlot
			local v945 = {}
			local v946 = false
			local v947 = false
			local v948 = (p940 == true or v943.teamSlot ~= v_u_25.teamSlot) and true or v_u_938(v943, v944) ~= v_u_938(v_u_25, v944)
			if v948 then
				local v949 = {}
				local v950 = {}
				for _, v951 in ipairs(v943.teams[v944] or {}) do
					v949[v951] = true
				end
				for _, v952 in ipairs(v_u_25.teams[v944] or {}) do
					v950[v952] = true
				end
				for v953 in pairs(v949) do
					if v950[v953] then
						continue
					end
					v945[v953] = true
				end
				for v954 in pairs(v950) do
					if v949[v954] then
						continue
					end
					v945[v954] = true
				end
			end
			for v955, v956 in pairs(v_u_25.heroes) do
				local v957 = v943.heroes[v955]
				if not v957 then
					v946 = true
					break
				end
				if v957.level == v956.level and (v957.awake == v956.awake and (v957.grade == v956.grade and (v957.crest == v956.crest and (v957.copies == v956.copies and v_u_2.HunterLook(v943, v955) == v_u_2.HunterLook(v_u_25, v955))))) then
					if v956.awake or (v956.level < 60 or p_u_21(v943, v955, v957) == p_u_21(v_u_25, v955, v956)) then
						continue
					end
					v945[v955] = true
				else
					v945[v955] = true
					v947 = true
				end
			end
			if not v946 then
				for v958 in pairs(v943.heroes) do
					if v_u_25.heroes[v958] then
						continue
					end
					v946 = true
				end
			end
			if p941 and p941 ~= p_u_19.selectedHunter then
				v945[p941] = true
				v945[p_u_19.selectedHunter] = true
			end
			if v947 and (not v946 and (p_u_19.heroSort == 2 and v_u_871)) then
				local v959 = p_u_20(p_u_19, true, v_u_13[p_u_19.heroRole], v_u_14[p_u_19.heroElement], v_u_416.Text:lower(), p_u_19.heroSort)
				v946 = table.concat(v959, ",") ~= table.concat(v_u_871, ",") and true or v946
			end
			if v946 then
				v_u_456(false)
			elseif v948 or next(v945) then
				for v960 in pairs(v945) do
					local v961 = v_u_706[v960]
					if not v961 then
						continue
					end
					v961.shell:Destroy()
					v_u_706[v960] = nil
					v_u_865(v961.index, v960)
				end
				v_u_566()
				if v948 or v945[p_u_19.selectedHunter] then
					v_u_705()
				end
			end
			if v_u_567 then
				v_u_567()
			end
		end
		v_u_440 = function(p963)
			-- upvalues: (copy) v_u_962, (copy) p_u_19
			v_u_962(nil, p_u_19.p, true, p963)
		end
		p_u_19.refreshHunterXP = v_u_962
		v_u_34:SetAttribute("KeepAlive", true)
		local v_u_964 = p_u_19.huntersReturn
		p_u_19.huntersCache = {
			["overlay"] = v_u_34,
			["show"] = function(p965) -- name: show
				-- upvalues: (copy) v_u_34, (copy) v_u_26, (copy) v_u_23, (copy) v_u_45, (copy) p_u_19, (copy) v_u_964, (copy) v_u_432, (ref) v_u_872, (copy) v_u_416, (ref) v_u_2, (ref) v_u_569, (ref) v_u_570, (copy) v_u_152, (copy) v_u_962, (ref) v_u_35, (ref) v_u_3, (ref) v_u_25, (ref) v_u_456
				if v_u_34.Parent == nil or (p965 ~= v_u_26 or (v_u_23.AbsoluteSize ~= v_u_45 or p_u_19.huntersReturn ~= v_u_964)) then
					return false
				end
				if not v_u_432:GetAttribute("RosterMounted") or (v_u_872 ~= table.concat({
					p_u_19.heroRole,
					p_u_19.heroElement,
					p_u_19.heroSort,
					v_u_416.Text
				}, "/") or (p_u_19.heroSearch or "") ~= v_u_416.Text) then
					return false
				end
				if not v_u_2.CanPreset(p_u_19.p, p_u_19.inspectTeamSlot) then
					p_u_19.inspectTeamSlot = p_u_19.p.teamSlot
				end
				if not (p_u_19.selectedHunter and (v_u_2.IsHeroEnabled(p_u_19.selectedHunter) and p_u_19.p.heroes[p_u_19.selectedHunter])) then
					p_u_19.selectedHunter = p_u_19.p.teams[p_u_19.inspectTeamSlot][1] or v_u_569
					if not (p_u_19.selectedHunter and p_u_19.p.heroes[p_u_19.selectedHunter]) then
						return false
					end
				end
				local v966 = v_u_569
				local v967 = v_u_570
				p_u_19:Close(true)
				if p_u_19.closeSlide and p_u_19.closeSlide.Instance == v_u_34 then
					p_u_19.closeSlide:Cancel()
				end
				p_u_19.overlay = v_u_34
				p_u_19.modalPage = "heroes"
				p_u_19.nativeReflow = v_u_152
				p_u_19.refreshHunterXP = v_u_962
				v_u_34.Name = "ModalOverlay"
				v_u_34.Position = UDim2.new()
				v_u_34.Interactable = true
				v_u_34.Active = true
				v_u_34.Visible = true
				if not v_u_35 then
					v_u_3.CoverBattle(p_u_19, v_u_34)
					v_u_35 = p_u_19.battleCover == v_u_34
				end
				if p_u_19.audio then
					p_u_19.audio:Play("open")
				end
				if v967 == p_u_19.inspectTeamSlot then
					v_u_962(nil, p_u_19.p, v966 ~= p_u_19.selectedHunter, v966)
				else
					v_u_25 = p_u_19.p
					v_u_456(false)
				end
				return true
			end
		}
	end
end
return v9
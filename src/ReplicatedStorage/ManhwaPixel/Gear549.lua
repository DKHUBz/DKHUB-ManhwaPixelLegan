-- Path : ReplicatedStorage.ManhwaPixel.Gear549
local v1 = script.Parent
local v_u_2 = require(v1.GameData)
local v_u_3 = require(v1.Widgets)
local v_u_4 = require(v1.LootNotices)
local v_u_5 = require(v1.PixelWindowFrame)
local v_u_6 = require(v1.RarityDepth)
local v_u_7 = require(v1.MarketItems)
local v_u_8 = require(v1.ThaiLocalization)
local v_u_9 = game:GetService("TweenService")
local v_u_10 = game:GetService("RunService")
local v_u_11 = Color3.fromHex
local v_u_12 = UDim2.fromOffset
local v_u_13 = math.round
local v_u_14 = {}
local v_u_15 = {}
local v_u_16 = 0
local v_u_17 = {
	{ "hp", "HP", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148" },
	{ "atk", "ATK", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181" },
	{
		"spd",
		"INTERVAL",
		"\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167",
		"SPEED"
	},
	{ "crit", "CRIT", "\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165" },
	{ "en", "ENERGY", "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153" },
	{ "sp", "SPECIAL", "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169" },
	{ "ls", "LIFESTEAL", "\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148" },
	{ "dr", "DEFENSE", "\224\184\155\224\185\137\224\184\173\224\184\135\224\184\129\224\184\177\224\184\153" },
	{ "dodge", "DODGE", "\224\184\171\224\184\165\224\184\154\224\184\171\224\184\165\224\184\181\224\184\129" }
}
local v_u_18 = {
	["COMMON"] = "\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155",
	["UNCOMMON"] = "\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169",
	["RARE"] = "\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129",
	["EPIC"] = "\224\184\173\224\184\181\224\184\158\224\184\180\224\184\129",
	["LEGENDARY"] = "\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153",
	["MYTHIC"] = "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129",
	["SECRET"] = "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149",
	["DIVINE"] = "\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140"
}
local v_u_19 = v_u_3.GearImage
function v_u_14.open(p_u_20, p_u_21, p_u_22, p23, p24, p_u_25, p_u_26, p_u_27) -- name: open
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_14, (copy) v_u_13, (copy) v_u_11, (copy) v_u_12, (copy) v_u_5, (copy) v_u_9, (copy) v_u_6, (copy) v_u_4, (copy) v_u_18, (copy) v_u_7, (copy) v_u_17, (copy) v_u_15, (ref) v_u_16, (copy) v_u_19, (copy) v_u_10, (copy) v_u_8
	if not p_u_20.p then
		return
	end
	local v_u_28 = p_u_20.gui
	local v29 = p_u_20.canvas
	local v30
	if p_u_21 == nil and (p_u_22 == nil and (p23 == nil and p24 == nil)) then
		v30 = p_u_27 == nil
	else
		v30 = false
	end
	local v31 = p_u_20.gearCache
	if v31 then
		if v30 and (v31.overlay ~= p_u_20.overlay and v31.show()) then
			return
		end
		p_u_20.gearCache = nil
		v31.overlay:SetAttribute("KeepAlive", nil)
		if v31.overlay ~= p_u_20.overlay then
			v31.overlay:Destroy()
		end
	end
	local v_u_32 = v_u_2.PresetView(p_u_20.p, p_u_20.inspectTeamSlot)
	local v_u_33 = v_u_32.teamSlot
	p_u_20.inspectTeamSlot = v_u_33
	local v_u_34 = v_u_28:GetAttribute("ThaiText")
	local v_u_35 = v_u_28.AbsoluteSize
	local v36 = p_u_20.overlay
	if v36 then
		v36 = p_u_20.overlay:GetAttribute("GearLayout") == 549
	end
	local v_u_37 = p23 or (p_u_21 and v_u_32.heroes[p_u_21] and v_u_32.heroes[p_u_21].gear[p_u_22] or p_u_20.selectedGear)
	local v_u_38
	if p_u_27 then
		v_u_38 = p_u_27.selling or false
	else
		v_u_38 = false
	end
	local v_u_39 = p_u_27 and (p_u_27.marked or {}) or {}
	local v40 = p_u_27 and (p_u_27.query or "") or ""
	local v_u_41 = p23 and p23 == p_u_20.ud1GearSearch and "UD1" or v40
	p_u_20.ud1GearSearch = nil
	p_u_20.gearFilter = p_u_21 and not p_u_27 and 1 or (p_u_20.gearFilter or 1)
	p_u_20.gearSort = p_u_20.gearSort or 1
	local v_u_42 = {}
	local v_u_43 = {}
	local v_u_44 = {}
	local v_u_45 = {}
	local v_u_46 = nil
	local v_u_47 = nil
	local v_u_48 = nil
	local v_u_49 = nil
	local v_u_50 = nil
	local v_u_51 = nil
	local function v52() -- name: back
		-- upvalues: (copy) p_u_21, (copy) p_u_20
		if p_u_21 then
			p_u_20:Hero(p_u_21, false)
			return
		elseif p_u_20.gearReturn == "heroes" then
			p_u_20.gearReturn = nil
			p_u_20:Heroes()
		else
			p_u_20.gearReturn = nil
			p_u_20:Inventory()
		end
	end
	p_u_20:Close(true)
	local v_u_53 = v_u_3.Frame(v29, "ModalOverlay", 0, 0, 0, 0, v_u_3.C.bg)
	v_u_53.Active = true
	v_u_53.ZIndex = 100
	v_u_53.Size = UDim2.fromScale(1, 1)
	v_u_53:SetAttribute("ReferenceTitle", "GEAR")
	v_u_53:SetAttribute("NativeCoordinates", true)
	if v_u_34 then
		v_u_53.AutoLocalize = false
	end
	v_u_53:SetAttribute("GearLayout", 549)
	p_u_20.overlay = v_u_53
	p_u_20.modalPage = "gear"
	v_u_3.CoverBattle(p_u_20, v_u_53)
	local v_u_54 = p_u_20.battleCover == v_u_53
	local v_u_55 = nil
	local v_u_56
	if v_u_34 then
		v_u_56 = game:GetService("LocalizationService").ManhwaPixelTranslations:GetTranslator("th-th")
	else
		v_u_56 = v_u_34
	end
	local v_u_57 = {}
	local function v_u_62(p58, p59) -- name: L
		-- upvalues: (copy) v_u_34, (copy) v_u_57, (copy) v_u_56, (copy) v_u_53
		if not v_u_34 then
			return p58
		end
		if p59 then
			return p59
		end
		if v_u_57[p58] == nil then
			local v60 = require(script.Parent.UD1Locale).th(p58)
			local v61 = v_u_57
			if v60 == p58 or not v60 then
				v60 = v_u_56:Translate(v_u_53, p58)
			end
			v61[p58] = v60
		end
		return v_u_57[p58]
	end
	local function v_u_64() -- name: again
		-- upvalues: (copy) p_u_20, (copy) v_u_53, (ref) v_u_50, (ref) v_u_14, (copy) p_u_21, (copy) p_u_22, (ref) v_u_37, (ref) v_u_46, (copy) p_u_25, (copy) p_u_26, (ref) v_u_41
		local v63
		if p_u_20.overlay == v_u_53 then
			v63 = v_u_53.Parent ~= nil
		else
			v63 = false
		end
		if v63 then
			v_u_50()
		else
			v_u_14.open(p_u_20, p_u_21, p_u_22, v_u_37, v_u_46 and v_u_46.CanvasPosition.Y or 0, p_u_25, p_u_26, {
				["query"] = v_u_41
			})
		end
	end
	local function v_u_65() -- name: forge
		-- upvalues: (ref) v_u_38, (copy) p_u_20, (ref) v_u_37, (copy) p_u_21, (copy) p_u_22, (ref) v_u_46
		if v_u_38 then
			p_u_20:Toast("FINISH YOUR SELECTION FIRST")
		else
			p_u_20:Smith("reforge", v_u_37, {
				["key"] = p_u_21,
				["slot"] = p_u_22,
				["uid"] = v_u_37,
				["y"] = v_u_46.CanvasPosition.Y
			})
		end
	end
	local v_u_66 = v_u_35.Y < 545 and true or v_u_35.X < 1000
	local v67
	if v_u_66 then
		local v68 = game:GetService("GuiService").TopbarInset.Max.Y
		local v69 = math.ceil(v68) - 6
		v67 = math.max(8, v69) or 16
	else
		v67 = 16
	end
	local v70 = v_u_35.X - (v_u_66 and 26 or 72)
	local v71 = v70 / 1480
	local v72 = (v_u_35.Y - v67 - (v_u_66 and 5 or 16)) / 718
	local v73 = math.min(v71, v72, 1.6)
	local v_u_74 = math.max(0.15, v73)
	local v75 = v70 / (v_u_74 * 1480)
	local v76 = math.min(v75, v_u_66 and (v_u_34 and 1.25 or 1.165) or 1.03)
	local v_u_77 = v_u_74 * v76 * 1480 / 1580
	local v78 = v_u_13(v_u_74 * 1480 * v76)
	local v79 = v_u_13(718 * v_u_74)
	local v80 = v_u_13((v_u_35.X - v78) / 2)
	local v81 = v_u_13((v_u_35.Y - v79) / 2)
	local v82 = math.max(v67, v81)
	local v_u_83 = v_u_11("060C20")
	local v_u_84 = v_u_11("182943")
	local v_u_85 = v_u_11("F7FBFF")
	local v_u_86 = v_u_11("CADDF4")
	local v_u_87 = v_u_11("76E4FF")
	local v_u_88 = v_u_11("FFCF65")
	local v_u_89 = v_u_11("5CF1BC")
	local v_u_90 = v_u_11("2667B6")
	local v_u_91 = v_u_11("334C72")
	local v_u_92 = v_u_11("7247BF")
	local function v_u_100(p93, p94, p95) -- name: grad
		local v96 = {}
		for v97, v98 in p94 do
			v96[v97] = ColorSequenceKeypoint.new((v97 - 1) / (#p94 - 1), v98)
		end
		local v99 = Instance.new("UIGradient")
		v99.Color = ColorSequence.new(v96)
		v99.Rotation = p95 or 90
		p93.BackgroundColor3 = Color3.new(1, 1, 1)
		v99.Parent = p93
		return v99
	end
	local function v_u_109(p101, p102) -- name: typography
		-- upvalues: (copy) v_u_34, (copy) v_u_66, (copy) v_u_74, (ref) v_u_13, (copy) v_u_35
		local v103 = v_u_34 and p101 == "" and true or p101:find("[\224][\184-\185]") ~= nil
		local v104
		if not (v103 and v_u_66) then
			v107 = 10
			if v103 then
				v104 = v_u_66 and 1.11 or 1.39
			else
				v104 = v_u_34 and not v_u_66 and 1.13 or 1
			end
			v108 = v_u_13(p102 * v104 * (v_u_66 and (v_u_35.Y < 370 and 1.46 or 1.32) or 1) * v_u_74)
			v106 = math.max(v107, v108)
			return v103, v103 and Enum.Font.BuilderSansBold or Enum.Font.Arcade, v106
		end
		local v105 = v_u_13(p102 * 1.78 * v_u_74)
		local v106 = math.max(13, v105)
		if v106 then
			return v103, v103 and Enum.Font.BuilderSansBold or Enum.Font.Arcade, v106
		end
		local v107 = 10
		if v103 then
			v104 = v_u_66 and 1.11 or 1.39
		else
			v104 = v_u_34 and not v_u_66 and 1.13 or 1
		end
		local v108 = v_u_13(p102 * v104 * (v_u_66 and (v_u_35.Y < 370 and 1.46 or 1.32) or 1) * v_u_74)
		v106 = math.max(v107, v108)
		return v103, v103 and Enum.Font.BuilderSansBold or Enum.Font.Arcade, v106
	end
	local function v_u_130(p110, p111, p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122) -- name: rawText
		-- upvalues: (copy) v_u_109, (copy) v_u_34, (copy) v_u_85, (ref) v_u_12, (ref) v_u_13, (ref) v_u_11, (copy) v_u_74
		local v123 = Instance.new("TextLabel")
		v123.Name = p111
		local v124, v125, v126 = v_u_109(p112, p117)
		v123.Font = v125
		if v_u_34 and p112 ~= "" then
			v123:SetAttribute("NativeFixedFont", true)
		end
		v123.Text = p112
		v123.TextStrokeTransparency = 1
		v123.AutoLocalize = false
		v123.TextColor3 = p118 or v_u_85
		v123.BackgroundTransparency = 1
		v123.ZIndex = p120 or 8
		v123.TextXAlignment = Enum.TextXAlignment[p119 or "Center"]
		v123.AnchorPoint = Vector2.zero
		v123.Position = v_u_12(v_u_13(p113), (v_u_13(p114)))
		v123.Size = v_u_12(v_u_13(p115), (v_u_13(p116)))
		if p122 then
			v123.TextScaled = false
			v123.TextSize = p122
		else
			v123.TextScaled = true
			local v127 = Instance.new("UITextSizeConstraint")
			v127.MinTextSize = 1
			v127.MaxTextSize = v126
			v127.Parent = v123
		end
		local v128 = Instance.new("UIStroke")
		v128.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
		v128.LineJoinMode = Enum.LineJoinMode.Miter
		v128.Color = v_u_11("050818")
		local v129 = v_u_74 * (p117 >= 24 and 1.9 or 1.28) * (v124 and 0.78 or 1)
		v128.Thickness = math.max(0.8, v129)
		v128.Parent = v123
		if not p121 then
			v123.Parent = p110
		end
		return v123
	end
	local function v_u_157(p131, p132, p133, p134, p135, p136, p137, p138) -- name: panelBox
		-- upvalues: (copy) v_u_83, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (ref) v_u_12, (ref) v_u_11, (copy) v_u_84
		local v139 = v_u_83
		local v140 = v_u_13(p133 * v_u_77)
		local v141 = v_u_13(p134 * v_u_74)
		local v142 = v_u_13(p135 * v_u_77)
		local v143 = v_u_13(p136 * v_u_74)
		local v144 = Instance.new("Frame")
		v144.Name = p132
		v144.BorderSizePixel = 0
		v144.Active = false
		v144.Selectable = false
		v144.AnchorPoint = Vector2.zero
		v144.Position = v_u_12(v_u_13(v140), (v_u_13(v141)))
		v144.Size = v_u_12(v_u_13(v142), (v_u_13(v143)))
		v144.ZIndex = 2
		v144.BackgroundColor3 = v139 or v_u_83
		v144.BackgroundTransparency = v139 and 0 or 1
		v144.Parent = p131
		local v145 = v_u_13(2 * v_u_74)
		local v146 = math.max(1, v145)
		local v147 = p138 or v_u_11("415B82")
		local v148 = v144.Size.X.Offset - 2 * v146
		local v149 = v144.Size.Y.Offset - 2 * v146
		local v150 = Instance.new("Frame")
		v150.Name = "Trim"
		v150.BorderSizePixel = 0
		v150.Active = false
		v150.Selectable = false
		v150.AnchorPoint = Vector2.zero
		v150.Position = v_u_12(v_u_13(v146), (v_u_13(v146)))
		v150.Size = v_u_12(v_u_13(v148), (v_u_13(v149)))
		v150.ZIndex = 0
		v150.BackgroundColor3 = v147 or v_u_83
		v150.BackgroundTransparency = v147 and 0 or 1
		v150.Parent = v144
		local v151 = v_u_13(2 * v_u_74)
		local v152 = v146 + math.max(1, v151)
		local v153 = p137 or v_u_84
		local v154 = v144.Size.X.Offset - 2 * v152
		local v155 = v144.Size.Y.Offset - 2 * v152
		local v156 = Instance.new("Frame")
		v156.Name = "Panel"
		v156.BorderSizePixel = 0
		v156.Active = false
		v156.Selectable = false
		v156.AnchorPoint = Vector2.zero
		v156.Position = v_u_12(v_u_13(v152), (v_u_13(v152)))
		v156.Size = v_u_12(v_u_13(v154), (v_u_13(v155)))
		v156.ZIndex = 1
		v156.BackgroundColor3 = v153 or v_u_83
		v156.BackgroundTransparency = v153 and 0 or 1
		v156.Parent = v144
		return v144
	end
	local v158 = v_u_35.X
	local v159 = v_u_35.Y
	local v160 = Instance.new("Frame")
	v160.Name = "Pixels"
	v160.BorderSizePixel = 0
	v160.Active = false
	v160.Selectable = false
	v160.AnchorPoint = Vector2.zero
	v160.Position = v_u_12(0, 0)
	v160.Size = v_u_12(v_u_13(v158), (v_u_13(v159)))
	v160.ZIndex = 1
	v160.BackgroundColor3 = v_u_83
	v160.BackgroundTransparency = 1
	v160.Parent = v_u_53
	local v161 = Instance.new("UIScale")
	local v162 = v29:FindFirstChildOfClass("UIScale")
	v161.Scale = v162 and 1 / v162.Scale or 1
	v161.Parent = v160
	local v163 = v_u_28.AbsolutePosition - v_u_53.AbsolutePosition
	local v164 = UDim2.fromScale
	local v165 = v163.X
	local v166 = v_u_53.AbsoluteSize.X
	local v167 = v165 / math.max(1, v166)
	local v168 = v163.Y
	local v169 = v_u_53.AbsoluteSize.Y
	v160.Position = v164(v167, v168 / math.max(1, v169))
	local v170 = Instance.new("ImageLabel")
	v170.Name = "Arena"
	v170.Image = v_u_2.Assets.Infinite
	v170.Size = UDim2.fromScale(1, 1)
	v170.ResampleMode = Enum.ResamplerMode.Pixelated
	v170.ScaleType = Enum.ScaleType.Crop
	v170.BackgroundTransparency = 1
	v170.ImageColor3 = v_u_11("505A77")
	v170.Parent = v160
	local v171 = Instance.new("Frame")
	v171.Name = "Modal"
	v171.BorderSizePixel = 0
	v171.Active = false
	v171.Selectable = false
	v171.AnchorPoint = Vector2.zero
	v171.Position = v_u_12(v_u_13(v80), (v_u_13(v82)))
	v171.Size = v_u_12(v_u_13(v78), (v_u_13(v79)))
	v171.ZIndex = 3
	v171.BackgroundColor3 = v_u_83
	v171.BackgroundTransparency = 1
	v171.Parent = v160
	local v172 = v_u_74 * 0.82
	local v173 = math.max(0.35, v172)
	local v174 = v_u_13(v78 / v173)
	local v175 = v_u_13(v79 / v173)
	local v176 = Instance.new("Frame")
	v176.Name = "Frame546"
	v176.BorderSizePixel = 0
	v176.Active = false
	v176.Selectable = false
	v176.AnchorPoint = Vector2.zero
	v176.Position = v_u_12(0, 0)
	v176.Size = v_u_12(v_u_13(v174), (v_u_13(v175)))
	v176.ZIndex = 2
	v176.BackgroundColor3 = v_u_83
	v176.BackgroundTransparency = 1
	v176.Parent = v171
	local v177 = Instance.new("UIScale")
	v177.Scale = v173
	v177.Parent = v176
	v_u_5.Static(v176, v_u_11("647CC0"), v_u_11("111E38"))
	local v178 = Instance.new("Frame")
	v178.Name = "ReferenceBody"
	v178.BorderSizePixel = 0
	v178.Active = false
	v178.Selectable = false
	v178.AnchorPoint = Vector2.zero
	v178.Position = v_u_12(0, 0)
	v178.Size = v_u_12(v_u_13(v78), (v_u_13(v79)))
	v178.ZIndex = 6
	v178.BackgroundColor3 = v_u_83
	v178.BackgroundTransparency = 1
	v178.Parent = v171
	if not v36 and p_u_20.audio then
		p_u_20.audio:Play("open")
	end
	local function v_u_182() -- name: reflow
		-- upvalues: (copy) p_u_20, (copy) v_u_53, (ref) v_u_41, (ref) v_u_38, (ref) v_u_39, (ref) v_u_46, (copy) v_u_74, (ref) v_u_14, (copy) p_u_21, (copy) p_u_22, (ref) v_u_37, (copy) p_u_25, (copy) p_u_26
		local v179
		if p_u_20.overlay == v_u_53 then
			v179 = v_u_53.Parent ~= nil
		else
			v179 = false
		end
		if v179 and not v_u_53:GetAttribute("Reflow") then
			v_u_53:SetAttribute("Reflow", true)
			task.defer(function()
				-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_41, (ref) v_u_38, (ref) v_u_39, (ref) v_u_46, (ref) v_u_74, (ref) v_u_14, (ref) p_u_21, (ref) p_u_22, (ref) v_u_37, (ref) p_u_25, (ref) p_u_26
				local v180
				if p_u_20.overlay == v_u_53 then
					v180 = v_u_53.Parent ~= nil
				else
					v180 = false
				end
				if v180 then
					local v181 = {
						["query"] = v_u_41,
						["selling"] = v_u_38,
						["marked"] = v_u_39,
						["row"] = v_u_46.CanvasPosition.Y / (v_u_74 * 122),
						["info"] = v_u_53:FindFirstChild("GearInfo", true)
					}
					v181.info = v181.info and (v181.info.CanvasPosition.Y / v_u_74 or 0) or 0
					v_u_14.open(p_u_20, p_u_21, p_u_22, v_u_37, nil, p_u_25, p_u_26, v181)
				end
			end)
		end
	end
	p_u_20.nativeReflow = v_u_182
	local v_u_183 = v_u_28:GetAttributeChangedSignal("ThaiText"):Connect(v_u_182)
	v_u_53.Destroying:Once(function()
		-- upvalues: (copy) v_u_183
		v_u_183:Disconnect()
	end)
	local function v_u_199(p184, p_u_185, p_u_186) -- name: target
		-- upvalues: (copy) p_u_20, (copy) v_u_53, (ref) v_u_3, (ref) v_u_12, (ref) v_u_9, (copy) v_u_74, (ref) v_u_13
		local v_u_187 = Instance.new("TextButton")
		v_u_187.Name = p184.Name
		v_u_187.Text = ""
		v_u_187.AutoButtonColor = false
		v_u_187.BackgroundTransparency = 1
		v_u_187.Size = UDim2.fromScale(1, 1)
		v_u_187.ZIndex = 45
		v_u_187.Parent = p184
		local function v189() -- name: action
			-- upvalues: (ref) p_u_20, (ref) v_u_53, (copy) v_u_187, (copy) p_u_185
			local v188
			if p_u_20.overlay == v_u_53 then
				v188 = v_u_53.Parent ~= nil
			else
				v188 = false
			end
			if v188 and (v_u_187:IsDescendantOf(v_u_53) and not p_u_20.busy) then
				p_u_185(v_u_187)
			end
		end
		v_u_3.Actions[v_u_187] = v189
		v_u_187.Activated:Connect(v189)
		local v_u_190 = nil
		if p_u_186 then
			local v_u_191 = p_u_186.Position
			v_u_187.InputBegan:Connect(function(p_u_192)
				-- upvalues: (ref) v_u_190, (ref) v_u_74, (ref) v_u_13, (copy) p_u_186, (copy) v_u_191, (ref) v_u_12, (ref) v_u_9
				if not v_u_190 and (p_u_192.UserInputType == Enum.UserInputType.Touch or (p_u_192.UserInputType == Enum.UserInputType.MouseButton1 or p_u_192.KeyCode == Enum.KeyCode.ButtonA)) then
					local v193 = v_u_13(3 * v_u_74)
					local v194 = math.max(1, v193)
					if p_u_186.Parent then
						local v195 = p_u_186
						local v196 = {
							["Position"] = v_u_191 + v_u_12(0, v194)
						}
						v_u_9:Create(v195, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v196):Play()
					end
					v_u_190 = p_u_192:GetPropertyChangedSignal("UserInputState"):Connect(function()
						-- upvalues: (copy) p_u_192, (ref) v_u_190, (ref) p_u_186, (ref) v_u_191, (ref) v_u_12, (ref) v_u_9
						if p_u_192.UserInputState == Enum.UserInputState.End or p_u_192.UserInputState == Enum.UserInputState.Cancel then
							if v_u_190 then
								v_u_190:Disconnect()
								v_u_190 = nil
							end
							if p_u_186.Parent then
								local v197 = p_u_186
								local v198 = {
									["Position"] = v_u_191 + v_u_12(0, 0)
								}
								v_u_9:Create(v197, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v198):Play()
							end
						end
					end)
				end
			end)
		end
		v_u_187.Destroying:Once(function()
			-- upvalues: (ref) v_u_3, (copy) v_u_187, (ref) v_u_190
			v_u_3.Actions[v_u_187] = nil
			if v_u_190 then
				v_u_190:Disconnect()
				v_u_190 = nil
			end
		end)
		return v_u_187
	end
	local function v_u_243(p200, p201, p202, p203, p204, p205, p206, p207, p208, p209) -- name: button
		-- upvalues: (copy) v_u_83, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (ref) v_u_12, (copy) v_u_85, (copy) v_u_130, (copy) v_u_199
		local v210 = v_u_83
		local v211 = v_u_13(p203 * v_u_77)
		local v212 = v_u_13(p204 * v_u_74)
		local v213 = v_u_13(p205 * v_u_77)
		local v214 = v_u_13(p206 * v_u_74)
		local v215 = Instance.new("Frame")
		v215.Name = p201
		v215.BorderSizePixel = 0
		v215.Active = false
		v215.Selectable = false
		v215.AnchorPoint = Vector2.zero
		v215.Position = v_u_12(v_u_13(v211), (v_u_13(v212)))
		v215.Size = v_u_12(v_u_13(v213), (v_u_13(v214)))
		v215.ZIndex = 6
		v215.BackgroundColor3 = v210 or v_u_83
		v215.BackgroundTransparency = v210 and 0 or 1
		v215.Parent = p200
		local v216 = v215.Size.X.Offset
		local v217 = v215.Size.Y.Offset
		local v218 = Instance.new("Frame")
		v218.Name = "Plate"
		v218.BorderSizePixel = 0
		v218.Active = false
		v218.Selectable = false
		v218.AnchorPoint = Vector2.zero
		v218.Position = v_u_12(0, 0)
		v218.Size = v_u_12(v_u_13(v216), (v_u_13(v217)))
		v218.ZIndex = 2
		v218.BackgroundColor3 = v_u_83
		v218.BackgroundTransparency = 1
		v218.Parent = v215
		local v219 = v_u_13(2 * v_u_74)
		local v220 = math.max(1, v219)
		local v221 = v_u_13(4 * v_u_74)
		local v222 = math.max(1, v221)
		local v223, v224 = p207:Lerp(v_u_83, 0.52)
		local v225 = v218.Size.X.Offset - 2 * v220
		local v226 = v218.Size.Y.Offset - 2 * v220
		local v227 = Instance.new("Frame")
		v227.Name = "Step"
		v227.BorderSizePixel = 0
		v227.Active = false
		v227.Selectable = false
		v227.AnchorPoint = Vector2.zero
		v227.Position = v_u_12(v_u_13(v220), (v_u_13(v220)))
		v227.Size = v_u_12(v_u_13(v225), (v_u_13(v226)))
		v227.ZIndex = v224 or 2 or 2
		v227.BackgroundColor3 = v223 or v_u_83
		v227.BackgroundTransparency = v223 and 0 or 1
		v227.Parent = v218
		local v228 = v227.Size.X.Offset
		local v229 = v227.Size.Y.Offset
		local v230 = v228 - v222
		local v231 = v229 - v222
		local v232, v233 = p207:Lerp(v_u_85, 0.26)
		local v234 = Instance.new("Frame")
		v234.Name = "Rim"
		v234.BorderSizePixel = 0
		v234.Active = false
		v234.Selectable = false
		v234.AnchorPoint = Vector2.zero
		v234.Position = v_u_12(0, 0)
		v234.Size = v_u_12(v_u_13(v230), (v_u_13(v231)))
		v234.ZIndex = v233 or 2
		v234.BackgroundColor3 = v232 or v_u_83
		v234.BackgroundTransparency = v232 and 0 or 1
		v234.Parent = v227
		local v235 = v228 - 2 * v222
		local v236 = v229 - 2 * v222
		local v237 = Instance.new("Frame")
		v237.Name = "Face"
		v237.BorderSizePixel = 0
		v237.Active = false
		v237.Selectable = false
		v237.AnchorPoint = Vector2.zero
		v237.Position = v_u_12(v_u_13(v222), (v_u_13(v222)))
		v237.Size = v_u_12(v_u_13(v235), (v_u_13(v236)))
		v237.ZIndex = 3
		v237.BackgroundColor3 = p207 or v_u_83
		v237.BackgroundTransparency = p207 and 0 or 1
		v237.Parent = v227
		local v238 = p205 < 65 and 4 or 8
		local v239 = p205 - 2 * v238
		local v240 = p206 - 2
		local v241 = v_u_85
		local v242 = v_u_130(v218, "ButtonLabel", p202, v_u_13(v238 * v_u_77), v_u_13(0 * v_u_74), v_u_13(v239 * v_u_77), v_u_13(v240 * v_u_74), p208 or 19, v241, nil)
		if p209 then
			v_u_199(v215, p209, v218)
		end
		return v215, v242
	end
	local v_u_244 = v_u_6.pixels(v_u_74, v_u_13(129 * v_u_77), (v_u_13(114 * v_u_74)))
	local v245 = v_u_13(2 * v_u_74)
	local v_u_246 = math.max(1, v245)
	local v_u_247 = {
		["COMMON"] = "A3ADC3",
		["UNCOMMON"] = "51DD99",
		["RARE"] = "3D95FF",
		["EPIC"] = "B470FF",
		["LEGENDARY"] = "FFD060",
		["MYTHIC"] = "FF6388",
		["SECRET"] = "F650DD",
		["DIVINE"] = nil,
		["DIVINE"] = v_u_2.GearRarity[6].color:sub(2)
	}
	local v_u_248 = {
		["X"] = "FF7799",
		["S"] = "FFD468",
		["A"] = "DA9DFF",
		["B"] = "68EBB6",
		["C"] = "72DEFF",
		["D"] = "D9E5FA"
	}
	local function v_u_271(p249, p250, p251, p252, p253, p254) -- name: frame
		-- upvalues: (copy) v_u_83, (ref) v_u_12, (ref) v_u_13, (copy) v_u_246, (copy) v_u_244, (ref) v_u_6, (copy) v_u_100
		local v255 = v_u_83
		local v256 = Instance.new("Frame")
		v256.Name = p250
		v256.BorderSizePixel = 0
		v256.Active = false
		v256.Selectable = false
		v256.AnchorPoint = Vector2.zero
		v256.Position = v_u_12(v_u_13(p251), (v_u_13(p252)))
		v256.Size = v_u_12(v_u_13(p253), (v_u_13(p254)))
		v256.ZIndex = 5
		v256.BackgroundColor3 = v255 or v_u_83
		v256.BackgroundTransparency = v255 and 0 or 1
		v256.Parent = p249
		local v257 = v_u_246
		local v258 = v_u_83
		local v259 = v256.Size.X.Offset - 2 * v257
		local v260 = v256.Size.Y.Offset - 2 * v257
		local v261 = Instance.new("Frame")
		v261.Name = "Rarity"
		v261.BorderSizePixel = 0
		v261.Active = false
		v261.Selectable = false
		v261.AnchorPoint = Vector2.zero
		v261.Position = v_u_12(v_u_13(v257), (v_u_13(v257)))
		v261.Size = v_u_12(v_u_13(v259), (v_u_13(v260)))
		v261.ZIndex = 2
		v261.BackgroundColor3 = v258 or v_u_83
		v261.BackgroundTransparency = v258 and 0 or 1
		v261.Parent = v256
		v261:SetAttribute("Thickness", v_u_244)
		v_u_6.apply(v261, v_u_244)
		local v262 = v_u_244
		local v263 = v_u_83
		local v264 = v261.Size.X.Offset - 2 * v262
		local v265 = v261.Size.Y.Offset - 2 * v262
		local v266 = Instance.new("Frame")
		v266.Name = "Inside"
		v266.BorderSizePixel = 0
		v266.Active = false
		v266.Selectable = false
		v266.AnchorPoint = Vector2.zero
		v266.Position = v_u_12(v_u_13(v262), (v_u_13(v262)))
		v266.Size = v_u_12(v_u_13(v264), (v_u_13(v265)))
		v266.ZIndex = 5
		v266.BackgroundColor3 = v263 or v_u_83
		v266.BackgroundTransparency = v263 and 0 or 1
		v266.Parent = v261
		v266.ClipsDescendants = p250 == "Showcase"
		local v267 = v_u_83
		local v268 = v266.Size.X.Offset - 2
		local v269 = v266.Size.Y.Offset - 2
		local v270 = Instance.new("Frame")
		v270.Name = "Backing"
		v270.BorderSizePixel = 0
		v270.Active = false
		v270.Selectable = false
		v270.AnchorPoint = Vector2.zero
		v270.Position = v_u_12(1, 1)
		v270.Size = v_u_12(v_u_13(v268), (v_u_13(v269)))
		v270.ZIndex = 1
		v270.BackgroundColor3 = v267 or v_u_83
		v270.BackgroundTransparency = v267 and 0 or 1
		v270.Parent = v266
		return v256, v261, v266, v_u_100(v270, { v_u_83, v_u_83 }, 52)
	end
	local v_u_272 = v_u_6.finish
	local function v_u_313(p273, p274, p275, p276) -- name: lock
		-- upvalues: (ref) v_u_13, (ref) v_u_12, (copy) v_u_83, (ref) v_u_11
		local v277 = v_u_13(p276 * 0.73)
		local v278 = Instance.new("Frame")
		v278.Name = "Locked"
		v278.BorderSizePixel = 0
		v278.Active = false
		v278.Selectable = false
		v278.AnchorPoint = Vector2.zero
		v278.Position = v_u_12(v_u_13(p274), (v_u_13(p275)))
		v278.Size = v_u_12(v_u_13(p276), (v_u_13(p276)))
		v278.ZIndex = 10
		v278.BackgroundColor3 = v_u_83
		v278.BackgroundTransparency = 1
		v278.Parent = p273
		local v279 = v_u_13(p276 / 10)
		local v280 = math.max(1, v279)
		local v281 = v_u_13(p276 * 0.18)
		local v282 = v_u_13(p276 * 0.64)
		local v283 = v_u_13(p276 * 0.63)
		local v284 = v_u_83
		local v285 = Instance.new("Frame")
		v285.Name = "Shackle"
		v285.BorderSizePixel = 0
		v285.Active = false
		v285.Selectable = false
		v285.AnchorPoint = Vector2.zero
		v285.Position = v_u_12(v_u_13(v281), 0)
		v285.Size = v_u_12(v_u_13(v282), (v_u_13(v283)))
		v285.ZIndex = 2
		v285.BackgroundColor3 = v284 or v_u_83
		v285.BackgroundTransparency = v284 and 0 or 1
		v285.Parent = v278
		local v286 = v_u_13(p276 * 0.18) + v280
		local v287 = v_u_13(p276 * 0.64) - v280 * 2
		local v288 = v_u_13(p276 * 0.56)
		local v289 = v_u_11("FFE493")
		local v290 = Instance.new("Frame")
		v290.Name = "Loop"
		v290.BorderSizePixel = 0
		v290.Active = false
		v290.Selectable = false
		v290.AnchorPoint = Vector2.zero
		v290.Position = v_u_12(v_u_13(v286), (v_u_13(v280)))
		v290.Size = v_u_12(v_u_13(v287), (v_u_13(v288)))
		v290.ZIndex = 3
		v290.BackgroundColor3 = v289 or v_u_83
		v290.BackgroundTransparency = v289 and 0 or 1
		v290.Parent = v278
		local v291 = v_u_13(p276 * 0.18) + v280 * 2
		local v292 = v280 * 2
		local v293 = v_u_13(p276 * 0.64) - v280 * 4
		local v294 = math.max(1, v293)
		local v295 = v_u_13(p276 * 0.45)
		local v296 = v_u_83
		local v297 = Instance.new("Frame")
		v297.Name = "Hole"
		v297.BorderSizePixel = 0
		v297.Active = false
		v297.Selectable = false
		v297.AnchorPoint = Vector2.zero
		v297.Position = v_u_12(v_u_13(v291), (v_u_13(v292)))
		v297.Size = v_u_12(v_u_13(v294), (v_u_13(v295)))
		v297.ZIndex = 4
		v297.BackgroundColor3 = v296 or v_u_83
		v297.BackgroundTransparency = v296 and 0 or 1
		v297.Parent = v278
		local v298 = p276 - v277 + v280
		local v299 = v_u_83
		local v300 = Instance.new("Frame")
		v300.Name = "Base"
		v300.BorderSizePixel = 0
		v300.Active = false
		v300.Selectable = false
		v300.AnchorPoint = Vector2.zero
		v300.Position = v_u_12(0, (v_u_13(v298)))
		v300.Size = v_u_12(v_u_13(p276), (v_u_13(v277)))
		v300.ZIndex = 5
		v300.BackgroundColor3 = v299 or v_u_83
		v300.BackgroundTransparency = v299 and 0 or 1
		v300.Parent = v278
		local v301 = v_u_11("FFBA3A")
		local v302 = v300.Size.X.Offset - 2 * v280
		local v303 = v300.Size.Y.Offset - 2 * v280
		local v304 = Instance.new("Frame")
		v304.Name = "Metal"
		v304.BorderSizePixel = 0
		v304.Active = false
		v304.Selectable = false
		v304.AnchorPoint = Vector2.zero
		v304.Position = v_u_12(v_u_13(v280), (v_u_13(v280)))
		v304.Size = v_u_12(v_u_13(v302), (v_u_13(v303)))
		v304.ZIndex = 5
		v304.BackgroundColor3 = v301 or v_u_83
		v304.BackgroundTransparency = v301 and 0 or 1
		v304.Parent = v300
		local v305 = p276 - v280 * 2
		local v306 = v_u_11("FFF3AC")
		local v307 = Instance.new("Frame")
		v307.Name = "Glint"
		v307.BorderSizePixel = 0
		v307.Active = false
		v307.Selectable = false
		v307.AnchorPoint = Vector2.zero
		v307.Position = v_u_12(0, 0)
		v307.Size = v_u_12(v_u_13(v305), (v_u_13(v280)))
		v307.ZIndex = 6
		v307.BackgroundColor3 = v306 or v_u_83
		v307.BackgroundTransparency = v306 and 0 or 1
		v307.Parent = v304
		local v308 = v_u_13((p276 - v280 * 3) / 2)
		local v309 = v277 - v280 * 4
		local v310 = math.max(1, v309)
		local v311 = v_u_83
		local v312 = Instance.new("Frame")
		v312.Name = "Key"
		v312.BorderSizePixel = 0
		v312.Active = false
		v312.Selectable = false
		v312.AnchorPoint = Vector2.zero
		v312.Position = v_u_12(v_u_13(v308), (v_u_13(v280)))
		v312.Size = v_u_12(v_u_13(v280), (v_u_13(v310)))
		v312.ZIndex = 7
		v312.BackgroundColor3 = v311 or v_u_83
		v312.BackgroundTransparency = v311 and 0 or 1
		v312.Parent = v304
	end
	local v314, v315 = v_u_11("1C3155")
	local v316 = v_u_13(14 * v_u_77)
	local v317 = v_u_13(14 * v_u_74)
	local v318 = v_u_13(1552 * v_u_77)
	local v319 = v_u_13(59 * v_u_74)
	local v320 = Instance.new("Frame")
	v320.Name = "TitleBar"
	v320.BorderSizePixel = 0
	v320.Active = false
	v320.Selectable = false
	v320.AnchorPoint = Vector2.zero
	v320.Position = v_u_12(v_u_13(v316), (v_u_13(v317)))
	v320.Size = v_u_12(v_u_13(v318), (v_u_13(v319)))
	v320.ZIndex = v315 or 2
	v320.BackgroundColor3 = v314 or v_u_83
	v320.BackgroundTransparency = v314 and 0 or 1
	v320.Parent = v178
	v_u_100(v320, { v_u_11("463A80"), v_u_11("263961"), v_u_11("1B2B4D") }, 0)
	v_u_243(v320, "Back", "<", 5, 3, 54, 52, v_u_91, 26, v52)
	local v321 = v_u_2.GearById.moon_guard
	local v322 = v_u_13(73 * v_u_77)
	local v323 = v_u_13(2 * v_u_74)
	local v324 = v_u_13(53 * v_u_74)
	local v325 = math.max(1, v324)
	local v326 = v_u_3.Icon(v320, v_u_2.Assets.Equipment, v321.icon, v322, v323, v325)
	v326.ZIndex = 4
	v326.Name = "Equipment"
	if v321.tint then
		v326.ImageColor3 = v_u_11(v321.tint)
	end
	local v327
	if p_u_21 then
		local v328 = v_u_2.Heroes[p_u_21].shortName
		if v_u_34 then
			if v_u_57[v328] == nil then
				local v329 = require(script.Parent.UD1Locale).th(v328)
				if v329 == v328 or not v329 then
					v329 = v_u_56:Translate(v_u_53, v328)
				end
				v_u_57[v328] = v329
			end
			v328 = v_u_57[v328]
		end
		v327 = v328 .. " / " .. p_u_22
		if not v327 then
			v327 = v_u_34 and "\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "GEAR"
		end
	else
		v327 = v_u_34 and "\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "GEAR"
	end
	v_u_130(v320, "Title", v327, v_u_13(136 * v_u_77), v_u_13(0 * v_u_74), v_u_13(241 * v_u_77), v_u_13(57 * v_u_74), p_u_21 and 21 or 33, v_u_85, "Left")
	local v330 = v_u_157(v320, "Resources", 387, 5, 407, 48, v_u_11("101F3C"), v_u_11("435C8A"))
	local v331 = v_u_3.Gem
	local v332 = v_u_13(15 * v_u_77)
	local v333 = v_u_13(7 * v_u_74)
	local v334 = v_u_13(34 * v_u_74)
	v331(v330, false, v332, v333, (math.max(1, v334)))
	local v_u_335 = v_u_130(v330, "GearGems", "", v_u_13(55 * v_u_77), v_u_13(1 * v_u_74), v_u_13(143 * v_u_77), v_u_13(45 * v_u_74), 21, v_u_87, "Left")
	local v336, v337 = v_u_11("435B7D")
	local v338 = v_u_13(213 * v_u_77)
	local v339 = v_u_13(10 * v_u_74)
	local v340 = v_u_13(2 * v_u_77)
	local v341 = v_u_13(27 * v_u_74)
	local v342 = Instance.new("Frame")
	v342.Name = "Split"
	v342.BorderSizePixel = 0
	v342.Active = false
	v342.Selectable = false
	v342.AnchorPoint = Vector2.zero
	v342.Position = v_u_12(v_u_13(v338), (v_u_13(v339)))
	v342.Size = v_u_12(v_u_13(v340), (v_u_13(v341)))
	v342.ZIndex = v337 or 2
	v342.BackgroundColor3 = v336 or v_u_83
	v342.BackgroundTransparency = v336 and 0 or 1
	v342.Parent = v330
	local v343 = v_u_3.Icon
	local v344 = v_u_2.Assets.ItemsPrestige
	local v345 = v_u_2.ItemArtwork.ore
	local v346 = v_u_13(229 * v_u_77)
	local v347 = v_u_13(7 * v_u_74)
	local v348 = v_u_13(34 * v_u_74)
	v343(v330, v344, v345, v346, v347, (math.max(1, v348)))
	local v_u_349 = v_u_130(v330, "GearOre", "", v_u_13(272 * v_u_77), v_u_13(1 * v_u_74), v_u_13(122 * v_u_77), v_u_13(45 * v_u_74), 21, v_u_86, "Left")
	local function v_u_350()
		-- upvalues: (copy) p_u_20, (copy) v_u_64
		p_u_20:GearIndex(v_u_64)
	end
	v_u_243(v320, "OpenGearIndex", v_u_34 and "\224\184\170\224\184\178\224\184\163\224\184\154\224\184\177\224\184\141\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "GEAR INDEX", 813, 4, 230, 50, v_u_91, 19, function()
		-- upvalues: (ref) v_u_38, (copy) p_u_20, (copy) v_u_350
		if v_u_38 then
			p_u_20:Toast("FINISH YOUR SELECTION FIRST")
		else
			v_u_350()
		end
	end)
	local function v_u_353()
		-- upvalues: (ref) v_u_37, (ref) v_u_32, (copy) p_u_20, (ref) v_u_2, (copy) v_u_64
		local v351 = v_u_37
		if v351 then
			v351 = v_u_32.gear[v_u_37]
		end
		local v352 = p_u_20
		if v351 then
			v351 = v_u_2.GearById[v351.def]
		end
		v352:GearRatesFor(v351, v_u_64)
	end
	v_u_243(v320, "GearDropRates", v_u_34 and "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\148\224\184\163\224\184\173\224\184\155" or "DROP RATES", 1052, 4, 188, 50, v_u_91, 19, function()
		-- upvalues: (ref) v_u_38, (copy) p_u_20, (copy) v_u_353
		if v_u_38 then
			p_u_20:Toast("FINISH YOUR SELECTION FIRST")
		else
			v_u_353()
		end
	end)
	local v354 = v_u_243(v320, "InventoryForge", v_u_34 and "\224\185\130\224\184\163\224\184\135\224\184\149\224\184\181\224\185\128\224\184\171\224\184\165\224\185\135\224\184\129" or "BLACKSMITH", 1249, 4, 230, 50, v_u_11("A35029"), 20, v_u_65)
	local v355 = v_u_4.Bind
	local v356 = v_u_13(17 * v_u_74)
	local v357 = math.max(1, v356)
	local v358 = v_u_13(8 * v_u_74)
	local v359 = -math.max(1, v358)
	local v360 = v_u_13(8 * v_u_74)
	v355(p_u_20, v354, "reforgeChoice", v357, v359, (math.max(1, v360)))
	v_u_243(v320, "Close", "X", 1493, 3, 53, 52, v_u_11("D13352"), 25, function()
		-- upvalues: (copy) p_u_20
		p_u_20:Close(true)
	end)
	local v361 = v_u_13(23 * v_u_77)
	local v362 = v_u_13(85 * v_u_74)
	local v363 = v_u_13(971 * v_u_77)
	local v364 = v_u_13(51 * v_u_74)
	local v365 = Instance.new("Frame")
	v365.Name = "Filters"
	v365.BorderSizePixel = 0
	v365.Active = false
	v365.Selectable = false
	v365.AnchorPoint = Vector2.zero
	v365.Position = v_u_12(v_u_13(v361), (v_u_13(v362)))
	v365.Size = v_u_12(v_u_13(v363), (v_u_13(v364)))
	v365.ZIndex = 2
	v365.BackgroundColor3 = v_u_83
	v365.BackgroundTransparency = 1
	v365.Parent = v178
	local v366 = v_u_157(v365, "Search", 0, 0, 282, 51, v_u_11("09142A"), v_u_11("4B6186"))
	local v_u_367 = Instance.new("TextBox")
	v_u_367.Name = "GearSearch"
	v_u_367.BackgroundTransparency = 1
	v_u_367.ClearTextOnFocus = false
	v_u_367.Text = v_u_41
	v_u_367.PlaceholderText = v_u_34 and "\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "SEARCH GEAR..."
	v_u_367.PlaceholderColor3 = v_u_86
	v_u_367.TextColor3 = v_u_85
	v_u_367.TextXAlignment = Enum.TextXAlignment.Left
	local v368 = v_u_13((v_u_66 and 21 or 18) * v_u_74)
	local v369 = math.max(1, v368)
	v_u_367.TextSize = math.max(10, v369)
	v_u_367.Font = v_u_34 and Enum.Font.BuilderSansBold or Enum.Font.Arcade
	v_u_367.TextStrokeTransparency = 1
	v_u_367.AutoLocalize = false
	v_u_367.ZIndex = 6
	local v370 = v_u_13(12 * v_u_77)
	local v371 = v_u_13(1 * v_u_74)
	local v372 = v_u_13(249 * v_u_77)
	local v373 = v_u_13(49 * v_u_74)
	v_u_367.AnchorPoint = Vector2.zero
	v_u_367.Position = v_u_12(v_u_13(v370), (v_u_13(v371)))
	v_u_367.Size = v_u_12(v_u_13(v372), (v_u_13(v373)))
	v_u_367.TextTruncate = Enum.TextTruncate.AtEnd
	v_u_367.Parent = v366
	local function v391(p374, p375, p376, p377, p378, p379, p_u_380) -- name: dropdown
		-- upvalues: (copy) v_u_243, (ref) v_u_38, (copy) p_u_20, (ref) v_u_12, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (copy) v_u_85, (copy) v_u_83
		local v381, v382 = v_u_243(p374, p375, p376, p377, 0, p378, 51, p379, 19, function()
			-- upvalues: (ref) v_u_38, (ref) p_u_20, (copy) p_u_380
			if v_u_38 then
				p_u_20:Toast("FINISH YOUR SELECTION FIRST")
			else
				p_u_380()
			end
		end)
		v382.Size = v_u_12(v_u_13((p378 - 44) * v_u_77), (v_u_13(49 * v_u_74)))
		local v383 = v_u_13(4 * v_u_74)
		local v384 = math.max(1, v383)
		for v385 = 0, 2 do
			local v386 = v_u_13((p378 - 23) * v_u_77) - (2 - v385) * v384
			local v387 = v_u_13(21 * v_u_74) + v385 * v384
			local v388 = v384 * (5 - v385 * 2)
			local v389 = v_u_85
			local v390 = Instance.new("Frame")
			v390.Name = "Down"
			v390.BorderSizePixel = 0
			v390.Active = false
			v390.Selectable = false
			v390.AnchorPoint = Vector2.zero
			v390.Position = v_u_12(v_u_13(v386), (v_u_13(v387)))
			v390.Size = v_u_12(v_u_13(v388), (v_u_13(v384)))
			v390.ZIndex = 9
			v390.BackgroundColor3 = v389 or v_u_83
			v390.BackgroundTransparency = v389 and 0 or 1
			v390.Parent = v381
		end
		return v382
	end
	local v_u_392 = { v_u_34 and "\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "ALL GEAR", v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136" or "UNWORN", v_u_34 and "\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136\224\184\173\224\184\162\224\184\185\224\185\136" or "EQUIPPED" }
	local v_u_393 = { v_u_34 and "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\135\224\184\149\224\184\178\224\184\161\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129" or "RAREST FIRST", v_u_34 and "\224\184\132\224\184\184\224\184\147\224\184\160\224\184\178\224\184\158\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" or "BEST ROLL", v_u_34 and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" or "HIGHEST LEVEL" }
	v391(v365, "GearPreset", v_u_33 == 5 and "PVP" or (v_u_34 and "\224\184\151\224\184\181\224\184\161 " or "TEAM ") .. v_u_2.PresetLabel(v_u_33), 291, 151, v_u_92, function()
		-- upvalues: (ref) v_u_2, (copy) v_u_33, (copy) p_u_20, (ref) v_u_14, (copy) p_u_21, (copy) p_u_22, (copy) p_u_25, (copy) p_u_26, (ref) v_u_41, (ref) v_u_38, (ref) v_u_39
		local v394 = table.find(v_u_2.PresetOrder, v_u_33) or 1
		repeat
			v394 = v394 % #v_u_2.PresetOrder + 1
		until v_u_2.CanPreset(p_u_20.p, v_u_2.PresetOrder[v394])
		p_u_20.inspectTeamSlot = v_u_2.PresetOrder[v394]
		local v395 = {
			["query"] = v_u_41,
			["selling"] = v_u_38,
			["marked"] = v_u_39
		}
		v_u_14.open(p_u_20, p_u_21, p_u_22, nil, 0, p_u_25, p_u_26, v395)
	end)
	local v_u_396 = nil
	local v_u_397 = nil
	v_u_396 = v391(v365, "GearFilter", v_u_392[p_u_20.gearFilter], 451, 222, v_u_90, function()
		-- upvalues: (copy) p_u_20, (ref) v_u_396, (copy) v_u_392, (ref) v_u_37, (ref) v_u_48
		p_u_20.gearFilter = p_u_20.gearFilter % 3 + 1
		v_u_396.Text = v_u_392[p_u_20.gearFilter]
		v_u_37 = nil
		v_u_48(0)
	end)
	v_u_397 = v391(v365, "GearSort", v_u_393[p_u_20.gearSort], 682, 289, v_u_90, function()
		-- upvalues: (copy) p_u_20, (ref) v_u_397, (copy) v_u_393, (ref) v_u_37, (ref) v_u_48
		p_u_20.gearSort = p_u_20.gearSort % 3 + 1
		v_u_397.Text = v_u_393[p_u_20.gearSort]
		v_u_37 = nil
		v_u_48(0)
	end)
	local v_u_398 = v_u_3.Scroll(v178, v_u_13(23 * v_u_77), v_u_13(148 * v_u_74), v_u_13(971 * v_u_77), v_u_13(366 * v_u_74) + v_u_13(114 * v_u_74), 0)
	v_u_398.Name = "GearGrid"
	local v399 = v_u_13(7 * v_u_74)
	v_u_398.ScrollBarThickness = math.max(1, v399)
	v_u_398.ScrollBarImageColor3 = v_u_11("779BC9")
	v_u_398.ElasticBehavior = Enum.ElasticBehavior.Never
	v_u_398.ScrollingDirection = Enum.ScrollingDirection.Y
	v_u_398:SetAttribute("RowPitch", 122 * v_u_74)
	local v400 = v_u_13(23 * v_u_77)
	local v401 = v_u_13(641 * v_u_74)
	local v402 = v_u_13(971 * v_u_77)
	local v403 = v_u_13(54 * v_u_74)
	local v404 = Instance.new("Frame")
	v404.Name = "Bottom"
	v404.BorderSizePixel = 0
	v404.Active = false
	v404.Selectable = false
	v404.AnchorPoint = Vector2.zero
	v404.Position = v_u_12(v_u_13(v400), (v_u_13(v401)))
	v404.Size = v_u_12(v_u_13(v402), (v_u_13(v403)))
	v404.ZIndex = 2
	v404.BackgroundColor3 = v_u_83
	v404.BackgroundTransparency = 1
	v404.Parent = v178
	local function v_u_405()
		-- upvalues: (copy) p_u_20
		p_u_20:GearStorage()
	end
	local v406, v_u_407 = v_u_243(v404, "OpenGearStorage", "", 0, 0, 365, 54, v_u_91, 20, function()
		-- upvalues: (ref) v_u_38, (copy) p_u_20, (copy) v_u_405
		if v_u_38 then
			p_u_20:Toast("FINISH YOUR SELECTION FIRST")
		else
			v_u_405()
		end
	end)
	local v408 = v_u_4.Bind
	local v409 = v_u_13(16 * v_u_74)
	local v410 = math.max(1, v409)
	local v411 = v_u_13(7 * v_u_74)
	local v412 = -math.max(1, v411)
	local v413 = v_u_13(7 * v_u_74)
	v408(p_u_20, v406, "stored", v410, v412, (math.max(1, v413)))
	v_u_407.Position = v_u_12(v_u_13(52 * v_u_77), 0)
	v_u_407.Size = v_u_12(v_u_13(239 * v_u_77), (v_u_13(52 * v_u_74)))
	local v414 = v29:FindFirstChild("Nav_BAG")
	if v414 then
		v414 = v29.Nav_BAG:FindFirstChild("Icon", true)
	end
	if v414 then
		local v415 = v414:Clone()
		v415.ZIndex = 9
		local v416 = v_u_13(12 * v_u_77)
		local v417 = v_u_13(4 * v_u_74)
		local v418 = v_u_13(44 * v_u_74)
		local v419 = math.max(1, v418)
		local v420 = v_u_13(44 * v_u_74)
		local v421 = math.max(1, v420)
		v415.AnchorPoint = Vector2.zero
		v415.Position = v_u_12(v_u_13(v416), (v_u_13(v417)))
		v415.Size = v_u_12(v_u_13(v419), (v_u_13(v421)))
		v415.Parent = v406
	end
	local v422 = v_u_11("182240")
	local v423 = v_u_13(297 * v_u_77)
	local v424 = v_u_13(9 * v_u_74)
	local v425 = v_u_13(55 * v_u_77)
	local v426 = v_u_13(34 * v_u_74)
	local v_u_427 = Instance.new("Frame")
	v_u_427.Name = "Overflow"
	v_u_427.BorderSizePixel = 0
	v_u_427.Active = false
	v_u_427.Selectable = false
	v_u_427.AnchorPoint = Vector2.zero
	v_u_427.Position = v_u_12(v_u_13(v423), (v_u_13(v424)))
	v_u_427.Size = v_u_12(v_u_13(v425), (v_u_13(v426)))
	v_u_427.ZIndex = 10
	v_u_427.BackgroundColor3 = v422 or v_u_83
	v_u_427.BackgroundTransparency = v422 and 0 or 1
	v_u_427.Parent = v406
	local v_u_428 = v_u_130(v_u_427, "Count", "", v_u_13(0 * v_u_77), v_u_13(0 * v_u_74), v_u_13(55 * v_u_77), v_u_13(34 * v_u_74), 19, v_u_88, nil)
	local function v_u_429()
		-- upvalues: (copy) p_u_20, (copy) v_u_64
		p_u_20:AutoSalvage(v_u_64)
	end
	local v430, v431 = v_u_243(v404, "GearAutoSalvage", v_u_34 and "\224\184\130\224\184\178\224\184\162\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180" or "AUTO SELL", 375, 0, 300, 54, v_u_91, 19, function()
		-- upvalues: (ref) v_u_38, (copy) p_u_20, (copy) v_u_429
		if v_u_38 then
			p_u_20:Toast("FINISH YOUR SELECTION FIRST")
		else
			v_u_429()
		end
	end)
	v431.Size = v_u_12(v_u_13(180 * v_u_77), (v_u_13(52 * v_u_74)))
	local v432 = v_u_11("14253F")
	local v433 = v_u_13(190 * v_u_77)
	local v434 = v_u_13(10 * v_u_74)
	local v435 = v_u_13(94 * v_u_77)
	local v436 = v_u_13(33 * v_u_74)
	local v437 = Instance.new("Frame")
	v437.Name = "AutoState"
	v437.BorderSizePixel = 0
	v437.Active = false
	v437.Selectable = false
	v437.AnchorPoint = Vector2.zero
	v437.Position = v_u_12(v_u_13(v433), (v_u_13(v434)))
	v437.Size = v_u_12(v_u_13(v435), (v_u_13(v436)))
	v437.ZIndex = 10
	v437.BackgroundColor3 = v432 or v_u_83
	v437.BackgroundTransparency = v432 and 0 or 1
	v437.Parent = v430
	local v_u_438 = v_u_130(v437, "Value", v_u_34 and "\224\184\155\224\184\180\224\184\148" or "OFF", v_u_13(0 * v_u_77), v_u_13(0 * v_u_74), v_u_13(94 * v_u_77), v_u_13(33 * v_u_74), 18, v_u_86, nil)
	local v_u_439 = nil
	local _, v441 = v_u_243(v404, "GearSellMode", p_u_21 and (v_u_34 and "\224\184\150\224\184\173\224\184\148\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "CLEAR SLOT") or (v_u_38 and (v_u_34 and "\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129\224\184\129\224\184\178\224\184\163\224\184\130\224\184\178\224\184\162" or "CANCEL SELL") or (v_u_34 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\130\224\184\178\224\184\162" or "SELL ITEMS")), 685, 0, 286, 54, v_u_11("B53B56"), 21, function()
		-- upvalues: (copy) p_u_21, (copy) p_u_20, (copy) p_u_22, (copy) v_u_33, (copy) v_u_53, (ref) v_u_38, (ref) v_u_39, (ref) v_u_439, (copy) v_u_34, (copy) v_u_367, (ref) v_u_51, (ref) v_u_47
		if p_u_21 then
			p_u_20:Request("Equip", {
				["key"] = nil,
				["slot"] = nil,
				["uid"] = "",
				["preset"] = nil,
				["key"] = p_u_21,
				["slot"] = p_u_22,
				["preset"] = v_u_33
			}, function()
				-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) p_u_21
				local v440
				if p_u_20.overlay == v_u_53 then
					v440 = v_u_53.Parent ~= nil
				else
					v440 = false
				end
				if v440 then
					p_u_20:Hero(p_u_21, false)
				end
			end)
		else
			v_u_38 = not v_u_38
			v_u_39 = {}
			v_u_439.Text = p_u_21 and (v_u_34 and "\224\184\150\224\184\173\224\184\148\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "CLEAR SLOT") or (v_u_38 and (v_u_34 and "\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129\224\184\129\224\184\178\224\184\163\224\184\130\224\184\178\224\184\162" or "CANCEL SELL") or (v_u_34 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\130\224\184\178\224\184\162" or "SELL ITEMS"))
			if v_u_38 then
				v_u_367:ReleaseFocus()
			end
			v_u_367.TextEditable = not v_u_38
			v_u_51(true)
			v_u_47()
		end
	end)
	local _ = v441
	v_u_367.TextEditable = not v_u_38
	local function v_u_446()
		-- upvalues: (ref) v_u_2, (copy) p_u_20, (copy) v_u_335, (ref) v_u_3, (copy) v_u_349, (copy) v_u_427, (copy) v_u_428, (copy) v_u_407, (copy) v_u_34, (copy) p_u_26, (copy) v_u_438, (copy) v_u_89, (copy) v_u_86
		local v442, v443 = v_u_2.GearCounts(p_u_20.p)
		v_u_335.Text = v_u_3.Integer(p_u_20.p.gems)
		v_u_349.Text = v_u_3.Integer(p_u_20.p.ore)
		v_u_427.Visible = v443 > 0
		v_u_428.Text = "+" .. v443
		local v444 = p_u_20.p.entitlements
		if v444 then
			if p_u_20.p.entitlements.bag == nil then
				v444 = not v_u_2.HasPass(p_u_20.p, "bag")
			else
				v444 = false
			end
		end
		v_u_407.Text = (v_u_34 and "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178  " or "BAG  ") .. v442 .. "/" .. (v444 and "..." or v_u_2.GearCapacity(p_u_20.p))
		local v445 = p_u_26(p_u_20.p)
		v_u_438.Text = v445 and (v_u_34 and "\224\185\128\224\184\155\224\184\180\224\184\148" or "ON") or (v_u_34 and "\224\184\155\224\184\180\224\184\148" or "OFF")
		v_u_438.TextColor3 = v445 and v_u_89 or v_u_86
	end
	local v_u_447 = {}
	local function v_u_451(p448, p449) -- name: cardColor
		-- upvalues: (copy) v_u_447, (copy) v_u_83, (ref) v_u_11
		local v450 = v_u_447[p449]
		if v450 then
			p448.Color = v450
		else
			p448.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p449:Lerp(v_u_83, 0.62)), ColorSequenceKeypoint.new(0.58, p449:Lerp(v_u_83, 0.83)), ColorSequenceKeypoint.new(1, v_u_11("0D162E")) })
			v_u_447[p449] = p448.Color
		end
	end
	local v452 = v_u_157(v178, "GearSide", 1010, 85, 547, 610, v_u_11("172642"), v_u_11("496285"))
	local v453 = v452.Size.X.Offset - 0
	local v454 = v452.Size.Y.Offset - 0
	local v_u_455 = Instance.new("Frame")
	v_u_455.Name = "Details"
	v_u_455.BorderSizePixel = 0
	v_u_455.Active = false
	v_u_455.Selectable = false
	v_u_455.AnchorPoint = Vector2.zero
	v_u_455.Position = v_u_12(0, 0)
	v_u_455.Size = v_u_12(v_u_13(v453), (v_u_13(v454)))
	v_u_455.ZIndex = 4
	v_u_455.BackgroundColor3 = v_u_83
	v_u_455.BackgroundTransparency = 1
	v_u_455.Parent = v452
	local function v_u_715(p_u_456) -- name: sample
		-- upvalues: (ref) v_u_32, (ref) v_u_2, (copy) v_u_43, (copy) v_u_44, (copy) v_u_271, (copy) v_u_455, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (ref) v_u_11, (copy) v_u_247, (copy) v_u_272, (copy) v_u_83, (ref) v_u_3, (ref) v_u_6, (copy) v_u_62, (ref) v_u_18, (copy) v_u_130, (copy) v_u_34, (copy) v_u_57, (copy) v_u_56, (copy) v_u_53, (copy) v_u_85, (ref) v_u_12, (copy) v_u_248, (copy) p_u_20, (ref) v_u_7, (copy) v_u_89, (copy) v_u_87, (copy) v_u_243, (copy) v_u_91, (ref) v_u_50, (copy) v_u_313, (copy) v_u_157, (ref) v_u_37, (copy) v_u_86, (copy) v_u_88, (ref) v_u_17, (copy) v_u_109, (ref) v_u_15, (ref) v_u_16, (copy) p_u_27, (copy) v_u_66, (copy) v_u_64, (copy) v_u_90, (copy) v_u_92, (copy) v_u_65, (ref) v_u_4, (copy) p_u_21, (copy) p_u_22, (copy) p_u_25, (copy) v_u_33, (ref) v_u_14, (ref) v_u_398, (copy) p_u_26, (ref) v_u_41, (ref) v_u_38, (ref) v_u_39
		-- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
		local v457, v458, v459, v460, v461, v462, v463, v_u_464, v_u_465, v466, v467, v468, v469, v470, v_u_471, v472, v473, v474, v475, v476, v477, v478, v_u_479, v_u_480, v_u_481, v482, v483, v484, v485, v486, v487, v488, v489, v490, v491, v492, v493, v494, v495, v_u_496, v497, v498, v499, v500, v501, v502, v_u_503, v504, v505, v506, v507, v508, v509, v510, v511, v_u_512, v_u_513, v514, v515, v516, v517, v518, v519, v520, v521, v522, v523, v524, v525, v526, v527, v528, v529, v530, v531, v532, v533, v534, v535, v536, v537, v538, v539
		local v540 = 8
		while true do
			if v540 == 1 then
				if v_u_481 then
					v540 = 5
				else
					v540 = 6
				end
			elseif v540 == 2 then
				v472 = v_u_2.Heroes[v_u_480].name
				if v_u_34 then
					if v_u_57[v472] == nil then
						v473 = require(script.Parent.UD1Locale).th(v472)
						v482 = v_u_57
						if v473 == v472 or not v473 then
							v473 = v_u_56:Translate(v_u_53, v472)
						end
						v482[v472] = v473
					end
					v472 = v_u_57[v472]
				end
				v483 = v472 .. (v_u_34 and " / \224\184\138\224\185\136\224\184\173\224\184\135 " or " / SLOT ") .. v_u_513
				if v483 then
					v540 = 4
				else
					v540 = 1
				end
			elseif v540 == 3 then
				if v_u_481 then
					v540 = 5
				else
					v540 = 7
				end
			elseif v540 == 4 then
				v484 = v_u_480 and v_u_89 or v_u_87
				v_u_130(v499, "WornBy", v483, v_u_13(16 * v_u_77), v_u_13(119 * v_u_74), v_u_13(340 * v_u_77), v_u_13(27 * v_u_74), 15, v484, "Left")
				v485, v514 = v_u_243(v499, "GearLock", v_u_479.locked and (v_u_34 and "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129" or "UNLOCK") or (v_u_34 and "\224\184\165\224\185\135\224\184\173\224\184\129" or "LOCK"), 222, 5, 132, 33, v_u_479.locked and v_u_11("815126") or v_u_91, 15, function()
					-- upvalues: (copy) p_u_456, (copy) v_u_479, (ref) p_u_20, (ref) v_u_53, (ref) v_u_50
					p_u_20:Request("GearLock", {
						["uid"] = p_u_456,
						["locked"] = not v_u_479.locked
					}, function()
						-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_50
						local v541
						if p_u_20.overlay == v_u_53 then
							v541 = v_u_53.Parent ~= nil
						else
							v541 = false
						end
						if v541 then
							v_u_50()
						end
					end)
				end)
				v514.Position = v_u_12(v_u_13(30 * v_u_77), 0)
				v514.Size = v_u_12(v_u_13(94 * v_u_77), (v_u_13(32 * v_u_74)))
				v502 = v_u_313
				v460 = v_u_13(10 * v_u_77)
				v495 = v_u_13(5 * v_u_74)
				v461 = v_u_13(20 * v_u_74)
				v502(v485, v460, v495, (math.max(1, v461)))
				v462 = v_u_157(v_u_455, "GearReadout", 9, 188, 529, 277, v_u_11("0E1932"), v_u_11("334D77"))
				v_u_471 = v_u_3.Scroll(v462, v_u_13(4 * v_u_77), v_u_13(5 * v_u_74), v_u_13(520 * v_u_77), v_u_13(266 * v_u_74), 0)
				v_u_471.Name = "GearInfo"
				v501 = v_u_13(7 * v_u_74)
				v_u_471.ScrollBarThickness = math.max(1, v501)
				v_u_471.ScrollBarImageColor3 = v_u_11("688BBA")
				v_u_471.ElasticBehavior = Enum.ElasticBehavior.Never
				v_u_471.ScrollingDirection = Enum.ScrollingDirection.Y
				v_u_503 = v497 <= v_u_479.level
				task.defer(function()
					-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_37, (copy) p_u_456, (copy) v_u_471, (ref) v_u_455, (ref) v_u_2, (copy) v_u_512, (ref) v_u_3, (ref) v_u_77, (ref) v_u_13, (ref) v_u_74, (ref) v_u_34, (ref) v_u_86, (ref) v_u_130, (ref) v_u_57, (ref) v_u_56, (ref) v_u_88, (ref) v_u_11, (ref) v_u_12, (ref) v_u_83, (copy) v_u_503, (copy) v_u_479, (ref) v_u_87, (ref) v_u_17, (ref) v_u_62, (ref) v_u_85, (ref) v_u_89, (ref) v_u_109, (ref) v_u_15, (ref) v_u_16, (copy) v_u_480, (ref) v_u_32, (copy) v_u_513, (ref) p_u_27
					task.wait()
					local v542
					if p_u_20.overlay == v_u_53 then
						v542 = v_u_53.Parent ~= nil
					else
						v542 = false
					end
					if v542 then
						if v_u_37 == p_u_456 then
							v542 = v_u_471:IsDescendantOf(v_u_455)
						else
							v542 = false
						end
					end
					if v542 then
						local v543 = v_u_2.Heroes[v_u_512.designHunter]
						if v543 then
							local v544 = v_u_3.Portrait
							local v545 = v_u_471
							local v546 = v_u_512.designHunter
							local v547 = v_u_13(4 * v_u_77)
							local v548 = v_u_13(40 * v_u_74)
							v544(v545, v546, v547, 0, math.max(1, v548), false, 0.64).ZIndex = 6
							local v549 = v_u_34 and 74 or 147
							local v550 = v_u_86
							v_u_130(v_u_471, "Inspired", v_u_34 and "\224\184\149\224\185\137\224\184\153\224\185\129\224\184\154\224\184\154" or "INSPIRED BY", v_u_13(50 * v_u_77), v_u_13(0 * v_u_74), v_u_13(v549 * v_u_77), v_u_13(38 * v_u_74), 15, v550, "Left")
							local v551 = v_u_471
							local v552 = v543.shortName
							if v_u_34 then
								if v_u_57[v552] == nil then
									local v553 = require(script.Parent.UD1Locale).th(v552)
									local v554 = v_u_57
									if v553 == v552 or not v553 then
										v553 = v_u_56:Translate(v_u_53, v552)
									end
									v554[v552] = v553
								end
								v552 = v_u_57[v552]
							end
							local v555 = v_u_34 and 180 or 123
							local v556 = v_u_88
							v_u_130(v551, "Design", v552, v_u_13((v_u_34 and 133 or 209) * v_u_77), v_u_13(0 * v_u_74), v_u_13(v555 * v_u_77), v_u_13(38 * v_u_74), 18, v556, "Left")
						else
							local v557 = v_u_88
							v_u_130(v_u_471, "StatsTitle", v_u_34 and "\224\184\132\224\185\136\224\184\178\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "GEAR STATS", v_u_13(10 * v_u_77), v_u_13(0 * v_u_74), v_u_13(290 * v_u_77), v_u_13(38 * v_u_74), 18, v557, "Left")
						end
						local v558 = v_u_86
						v_u_130(v_u_471, "Effect", v_u_34 and "+10% \224\184\149\224\185\136\224\184\173\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165" or "+10% PER LV", v_u_13(336 * v_u_77), v_u_13(0 * v_u_74), v_u_13(164 * v_u_77), v_u_13(38 * v_u_74), 16, v558, "Right")
						local v559 = v_u_471
						local v560, v561 = v_u_11("263F65")
						local v562 = v_u_13(4 * v_u_77)
						local v563 = v_u_13(42 * v_u_74)
						local v564 = v_u_13(500 * v_u_77)
						local v565 = v_u_13(33 * v_u_74)
						local v566 = Instance.new("Frame")
						v566.Name = "Stats"
						v566.BorderSizePixel = 0
						v566.Active = false
						v566.Selectable = false
						v566.AnchorPoint = Vector2.zero
						v566.Position = v_u_12(v_u_13(v562), (v_u_13(v563)))
						v566.Size = v_u_12(v_u_13(v564), (v_u_13(v565)))
						v566.ZIndex = v561 or 2
						v566.BackgroundColor3 = v560 or v_u_83
						v566.BackgroundTransparency = v560 and 0 or 1
						v566.Parent = v559
						local v567 = v_u_86
						v_u_130(v566, "Stat", v_u_34 and "\224\184\132\224\185\136\224\184\178\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176" or "STATS", v_u_13(10 * v_u_77), v_u_13(0 * v_u_74), v_u_13(145 * v_u_77), v_u_13(32 * v_u_74), 16, v567, "Left")
						local v568 = v_u_86
						v_u_130(v566, "Current", v_u_34 and "\224\184\155\224\184\177\224\184\136\224\184\136\224\184\184\224\184\154\224\184\177\224\184\153" or "CURRENT", v_u_13(160 * v_u_77), v_u_13(0 * v_u_74), v_u_13(126 * v_u_77), v_u_13(32 * v_u_74), 15, v568, "Right")
						local v569 = v_u_87
						v_u_130(v566, "Next", v_u_503 and (v_u_34 and "\224\184\138\224\185\136\224\184\167\224\184\135\224\184\132\224\185\136\224\184\178" or "RANGE") or (v_u_34 and "\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155 +" or "NEXT +") .. v_u_479.level + 1, v_u_13(310 * v_u_77), v_u_13(0 * v_u_74), v_u_13(174 * v_u_77), v_u_13(32 * v_u_74), 16, v569, "Right")
						local v570 = 0
						local v_u_571 = 75
						for _, v572 in ipairs(v_u_17) do
							local v573 = v572[1]
							local v574 = v_u_479.stats[v573]
							local v575 = (v_u_512.rollStats or v_u_512.stats)[v573]
							if not (v574 and v575) then
								continue
							end
							if v570 % 2 == 0 then
								task.wait()
								local v576
								if p_u_20.overlay == v_u_53 then
									v576 = v_u_53.Parent ~= nil
								else
									v576 = false
								end
								if v576 then
									if v_u_37 == p_u_456 then
										v576 = v_u_471:IsDescendantOf(v_u_455)
									else
										v576 = false
									end
								end
								if not v576 then
									return
								end
							end
							v570 = v570 + 1
							local v577 = v_u_471
							local v578 = "GearStat_" .. v573
							local v579 = (v_u_571 - 75) % 74 == 0 and v_u_11("192B47") or v_u_11("13243B")
							local v580 = v_u_13(4 * v_u_77)
							local v581 = v_u_13(v_u_571 * v_u_74)
							local v582 = v_u_13(500 * v_u_77)
							local v583 = v_u_13(37 * v_u_74)
							local v584 = Instance.new("Frame")
							v584.Name = v578
							v584.BorderSizePixel = 0
							v584.Active = false
							v584.Selectable = false
							v584.AnchorPoint = Vector2.zero
							v584.Position = v_u_12(v_u_13(v580), (v_u_13(v581)))
							v584.Size = v_u_12(v_u_13(v582), (v_u_13(v583)))
							v584.ZIndex = 2
							v584.BackgroundColor3 = v579 or v_u_83
							v584.BackgroundTransparency = v579 and 0 or 1
							v584.Parent = v577
							local v585 = v_u_3.StatIcon
							local v586 = v572[2]
							local v587 = v_u_13(7 * v_u_77)
							local v588 = v_u_13(4 * v_u_74)
							local v589 = math.max(1, v588)
							local v590 = v_u_13(28 * v_u_74)
							v585(v584, v586, v587, v589, (math.max(1, v590)))
							local v591 = v_u_85
							v_u_130(v584, "Label", v_u_62(v572[4] or v572[2], v572[3]), v_u_13(45 * v_u_77), v_u_13(0 * v_u_74), v_u_13(133 * v_u_77), v_u_13(37 * v_u_74), 17, v591, "Left")
							local v592 = "+"
							local v593 = v_u_2.GearStatValue(v_u_479, v573, v574)
							local v594
							if v573 == "hp" or v573 == "atk" then
								local v595 = v_u_13(v593)
								v594 = tostring(v595)
							else
								v594 = string.format("%.1f%%", 100 * v593)
							end
							local v596 = v592 .. v594
							local v597 = v_u_89
							v_u_130(v584, "Now", v596, v_u_13(180 * v_u_77), v_u_13(0 * v_u_74), v_u_13(106 * v_u_77), v_u_13(37 * v_u_74), 19, v597, "Right")
							if v_u_503 then
								local v598 = v_u_2.GearStatValue(v_u_479, v573, v575[1])
								local v599
								if v573 == "hp" or v573 == "atk" then
									local v600 = v_u_13(v598)
									v599 = tostring(v600)
								else
									v599 = string.format("%.1f%%", 100 * v598)
								end
								local v601 = " - "
								local v602 = v_u_2.GearStatValue(v_u_479, v573, v575[2])
								local v603
								if v573 == "hp" or v573 == "atk" then
									local v604 = v_u_13(v602)
									v603 = tostring(v604)
								else
									v603 = string.format("%.1f%%", 100 * v602)
								end
								local v605 = v599 .. v601 .. v603
								local v606 = v_u_86
								v_u_130(v584, "Range", v605, v_u_13(302 * v_u_77), v_u_13(0 * v_u_74), v_u_13(182 * v_u_77), v_u_13(37 * v_u_74), 15, v606, "Right")
							else
								local v607, v608 = v_u_11("83A9D5")
								v_u_130(v584, "Arrow", ">", v_u_13(302 * v_u_77), v_u_13(0 * v_u_74), v_u_13(51 * v_u_77), v_u_13(37 * v_u_74), 17, v607, v608)
								local v609 = "+"
								local v610 = v_u_2.GearStatValue(v_u_479, v573, v574, v_u_479.level + 1)
								local v611
								if v573 == "hp" or v573 == "atk" then
									local v612 = v_u_13(v610)
									v611 = tostring(v612)
								else
									v611 = string.format("%.1f%%", 100 * v610)
								end
								local v613 = v609 .. v611
								local v614 = v_u_87
								v_u_130(v584, "After", v613, v_u_13(359 * v_u_77), v_u_13(0 * v_u_74), v_u_13(125 * v_u_77), v_u_13(37 * v_u_74), 19, v614, "Right")
							end
							v_u_571 = v_u_571 + 37
						end
						task.wait()
						local v615
						if p_u_20.overlay == v_u_53 then
							v615 = v_u_53.Parent ~= nil
						else
							v615 = false
						end
						if v615 then
							if v_u_37 == p_u_456 then
								v615 = v_u_471:IsDescendantOf(v_u_455)
							else
								v615 = false
							end
						end
						if v615 then
							local v_u_616 = {}
							local function v_u_621() -- name: reveal
								-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_37, (ref) p_u_456, (ref) v_u_471, (ref) v_u_455, (ref) v_u_74, (ref) v_u_13, (copy) v_u_616
								local v617
								if p_u_20.overlay == v_u_53 then
									v617 = v_u_53.Parent ~= nil
								else
									v617 = false
								end
								if v617 then
									if v_u_37 == p_u_456 then
										v617 = v_u_471:IsDescendantOf(v_u_455)
									else
										v617 = false
									end
								end
								if v617 then
									local v618 = v_u_471.CanvasPosition.Y + v_u_13(278 * v_u_74)
									for v619, v620 in pairs(v_u_616) do
										if v620 >= v618 then
											continue
										end
										v_u_616[v619] = nil
										v619()
									end
								end
							end
							local function v667(p_u_622, p_u_623, p_u_624, p_u_625, p_u_626) -- name: paragraph
								-- upvalues: (ref) v_u_34, (ref) v_u_571, (ref) v_u_74, (ref) v_u_13, (ref) v_u_471, (ref) v_u_11, (ref) v_u_77, (ref) v_u_12, (ref) v_u_83, (ref) v_u_87, (ref) v_u_130, (ref) v_u_88, (copy) v_u_616, (ref) v_u_85, (ref) v_u_109, (ref) v_u_15, (ref) v_u_16
								if v_u_34 then
									p_u_625 = require(script.Parent.UD1Locale).stats(p_u_625)
								end
								v_u_571 = v_u_571 + 9
								local v_u_627 = v_u_571
								local v628 = v_u_13(v_u_627 * v_u_74)
								local function v642()
									-- upvalues: (ref) v_u_471, (copy) p_u_622, (copy) v_u_627, (ref) v_u_11, (ref) v_u_77, (ref) v_u_13, (ref) v_u_74, (ref) v_u_12, (ref) v_u_83, (copy) p_u_623, (ref) v_u_87, (ref) v_u_130, (copy) p_u_624, (copy) p_u_626, (ref) v_u_88
									local v629 = v_u_471
									local v630 = p_u_622
									local v631 = v_u_627
									local v632, v633 = v_u_11("174865")
									local v634 = v_u_13(4 * v_u_77)
									local v635 = v_u_13(v631 * v_u_74)
									local v636 = v_u_13(128 * v_u_77)
									local v637 = v_u_13(31 * v_u_74)
									local v638 = Instance.new("Frame")
									v638.Name = v630
									v638.BorderSizePixel = 0
									v638.Active = false
									v638.Selectable = false
									v638.AnchorPoint = Vector2.zero
									v638.Position = v_u_12(v_u_13(v634), (v_u_13(v635)))
									v638.Size = v_u_12(v_u_13(v636), (v_u_13(v637)))
									v638.ZIndex = v633 or 2
									v638.BackgroundColor3 = v632 or v_u_83
									v638.BackgroundTransparency = v632 and 0 or 1
									v638.Parent = v629
									local v639 = v_u_87
									v_u_130(v638, "Type", p_u_623, v_u_13(2 * v_u_77), v_u_13(0 * v_u_74), v_u_13(124 * v_u_77), v_u_13(31 * v_u_74), 15, v639, nil)
									local v640 = v_u_627
									local v641 = p_u_626 or v_u_88
									v_u_130(v_u_471, p_u_622 .. "Name", p_u_624, v_u_13(141 * v_u_77), v_u_13(v640 * v_u_74), v_u_13(356 * v_u_77), v_u_13(31 * v_u_74), 18, v641, "Left")
								end
								if v628 < v_u_471.CanvasPosition.Y + v_u_13(278 * v_u_74) then
									v642()
								else
									v_u_616[v642] = v628
								end
								v_u_571 = v_u_571 + 34
								if p_u_625 and p_u_625 ~= "" then
									local v_u_643 = v_u_13(v_u_571 * v_u_74)
									if p_u_622 == "Passive" and v_u_571 == 229 and (utf8.len(p_u_625) or #p_u_625) <= 85 then
										local function v645()
											-- upvalues: (ref) v_u_130, (ref) v_u_471, (copy) p_u_622, (ref) p_u_625, (ref) v_u_77, (ref) v_u_13, (copy) v_u_643, (ref) v_u_74, (ref) v_u_85
											local v644 = v_u_130(v_u_471, p_u_622 .. "Help", p_u_625, v_u_13(10 * v_u_77), v_u_643, v_u_13(488 * v_u_77), v_u_13(32 * v_u_74), 16, v_u_85, "Left", nil, true)
											v644.TextWrapped = true
											v644.Parent = v_u_471
										end
										if v_u_643 < v_u_471.CanvasPosition.Y + v_u_13(278 * v_u_74) then
											local v646 = v_u_130(v_u_471, p_u_622 .. "Help", p_u_625, v_u_13(10 * v_u_77), v_u_643, v_u_13(488 * v_u_77), v_u_13(32 * v_u_74), 16, v_u_85, "Left", nil, true)
											v646.TextWrapped = true
											v646.Parent = v_u_471
										else
											v_u_616[v645] = v_u_643
										end
										v_u_571 = v_u_571 + 37
									else
										local _, v647, v_u_648 = v_u_109(p_u_625, 16)
										local v649 = v_u_13(476 * v_u_77)
										local v650 = v647.Name .. "/" .. v_u_648 .. "/" .. v649 .. "/" .. p_u_625
										local v_u_651 = v_u_15[v650]
										if not v_u_651 then
											local v652 = game:GetService("TextService")
											local v653 = v652:GetTextSize(p_u_625, v_u_648, v647, Vector2.new(16384, 2048))
											local v654 = v649 < v653.X
											if v654 then
												v653 = v652:GetTextSize(p_u_625, v_u_648, v647, Vector2.new(v649, 2048))
											end
											local v655 = {
												["wrap"] = v654
											}
											local v656 = v653.Y
											v655.height = math.ceil(v656)
											v_u_651 = v655
											if v_u_16 >= 96 then
												local v657 = v_u_15
												table.clear(v657)
												v_u_16 = 0
											end
											v_u_15[v650] = v_u_651
											v_u_16 = v_u_16 + 1
										end
										local v658 = v_u_13(32 * v_u_74)
										local v659 = v_u_651.height
										local v660 = v_u_13(6 * v_u_74)
										local v661 = v659 + math.max(1, v660)
										local v_u_662 = math.max(v658, v661)
										local function v664()
											-- upvalues: (ref) v_u_130, (ref) v_u_471, (copy) p_u_622, (ref) p_u_625, (ref) v_u_77, (ref) v_u_13, (copy) v_u_643, (copy) v_u_662, (ref) v_u_85, (copy) v_u_648, (ref) v_u_651
											local v663 = v_u_130(v_u_471, p_u_622 .. "Help", p_u_625, v_u_13(10 * v_u_77), v_u_643, v_u_13(488 * v_u_77), v_u_662, 16, v_u_85, "Left", nil, true, v_u_648)
											v663.TextWrapped = v_u_651.wrap
											v663.TextYAlignment = Enum.TextYAlignment.Top
											v663.Parent = v_u_471
										end
										if v_u_643 < v_u_471.CanvasPosition.Y + v_u_13(278 * v_u_74) then
											v664()
										else
											v_u_616[v664] = v_u_643
										end
										local v665 = v_u_571
										local v666 = v_u_662 / v_u_74
										v_u_571 = v665 + (math.ceil(v666) + 4)
									end
								else
									return
								end
							end
							if v_u_512.passive then
								local v668 = v_u_2.GearPassiveText(v_u_512, v_u_34) or v_u_62(v_u_512.passive, v_u_512.passiveTH)
								local v669, v670 = v668:match("^(.-)%s*\226\128\162%s*(.+)$")
								v667("Passive", v_u_34 and "\224\184\170\224\184\129\224\184\180\224\184\165\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\184\167" or "PASSIVE", v_u_62(v_u_512.passive, v_u_512.passiveTH), v669 or v668)
								if v670 then
									task.wait()
									local v671
									if p_u_20.overlay == v_u_53 then
										v671 = v_u_53.Parent ~= nil
									else
										v671 = false
									end
									if v671 then
										if v_u_37 == p_u_456 then
											v671 = v_u_471:IsDescendantOf(v_u_455)
										else
											v671 = false
										end
									end
									if not v671 then
										return
									end
									local v672 = math.max(v_u_571, 260)
									if v_u_512.r >= 4 and (v_u_512.trait and v_u_512.trait.signature) then
										v667("Trait", v_u_34 and "\224\184\156\224\184\165\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161" or "BONUS", v_u_34 and "\224\184\156\224\184\165\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153" or "BASE EFFECT", v670, v_u_89)
										v_u_571 = v672
									else
										local v673 = "Trait"
										local v674 = v_u_34 and "\224\184\132\224\184\184\224\184\147\224\184\170\224\184\161\224\184\154\224\184\177\224\184\149\224\184\180" or "TRAIT"
										local v675 = v_u_512.name
										if v_u_34 then
											if v_u_57[v675] == nil then
												local v676 = require(script.Parent.UD1Locale).th(v675)
												local v677 = v_u_57
												if v676 == v675 or not v676 then
													v676 = v_u_56:Translate(v_u_53, v675)
												end
												v677[v675] = v676
											end
											v675 = v_u_57[v675]
										end
										v667(v673, v674, v675, v670, v_u_89)
										v_u_571 = v672
									end
								end
							end
							if v_u_512.ability or v_u_512.set then
								task.wait()
								local v678
								if p_u_20.overlay == v_u_53 then
									v678 = v_u_53.Parent ~= nil
								else
									v678 = false
								end
								if v678 then
									if v_u_37 == p_u_456 then
										v678 = v_u_471:IsDescendantOf(v_u_455)
									else
										v678 = false
									end
								end
								if not v678 then
									return
								end
							end
							if v_u_512.ability then
								v667("Active", v_u_34 and "\224\184\170\224\184\129\224\184\180\224\184\165\224\185\131\224\184\138\224\185\137\224\184\135\224\184\178\224\184\153" or "ACTIVE", v_u_62(v_u_512.ability, v_u_512.abilityTH), (v_u_2.GearActiveText(v_u_512, v_u_34) or "") .. v_u_62("  Ready " .. v_u_512.first .. "s, cooldown " .. v_u_512.cd .. "s.", "  \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161 " .. v_u_512.first .. " \224\184\167\224\184\180 \224\184\132\224\184\185\224\184\165\224\184\148\224\184\178\224\184\167\224\184\153\224\185\140 " .. v_u_512.cd .. " \224\184\167\224\184\180") .. ((v_u_512.r == 4 or (v_u_512.r == 5 or v_u_512.r == 6)) and (v_u_34 and "  \224\185\132\224\184\163\224\185\137\224\184\170\224\184\180\224\185\137\224\184\153\224\184\170\224\184\184\224\184\148 \224\185\128\224\184\153\224\184\183\224\185\137\224\184\173\224\185\128\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135 \224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153 \224\184\153\224\184\177\224\184\154\224\185\128\224\184\167\224\184\165\224\184\178\224\185\129\224\184\165\224\184\176\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\149\224\184\181\224\184\130\224\185\137\224\184\178\224\184\161\224\185\128\224\184\167\224\184\159" or "  Infinite, Story, Dungeon carry timers and basic counts." or "") or ""), v_u_87)
							end
							if v_u_512.set then
								local v679 = v_u_480
								if v679 then
									v679 = v_u_32.gear[v_u_32.heroes[v_u_480].gear[3 - v_u_513]]
								end
								if v679 then
									v679 = v_u_2.GearById[v679.def].set == v_u_512.set
								end
								v667("Set", v_u_34 and "\224\184\138\224\184\184\224\184\148" or "SET", v_u_62(string.upper(v_u_512.set)) .. (v679 and "  2/2" or (v_u_34 and " / \224\184\149\224\185\137\224\184\173\224\184\135\224\185\131\224\184\138\224\185\137\224\184\170\224\184\173\224\184\135\224\184\138\224\184\180\224\185\137\224\184\153" or " / NEEDS TWO")), v_u_512.set == "night" and (v_u_34 and "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +15% / \224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 +3%" or "+15% ATK / +3% LIFESTEAL") or (v_u_34 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 +8% / \224\184\158\224\184\165\224\184\177\224\184\135\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 +5%" or "+8% HP / +5% SPECIAL"), v679 and v_u_89 or v_u_88)
							end
							task.wait()
							local v680
							if p_u_20.overlay == v_u_53 then
								v680 = v_u_53.Parent ~= nil
							else
								v680 = false
							end
							if v680 then
								if v_u_37 == p_u_456 then
									v680 = v_u_471:IsDescendantOf(v_u_455)
								else
									v680 = false
								end
							end
							if v680 then
								v667("Source", v_u_34 and "\224\184\171\224\184\178\224\185\132\224\184\148\224\185\137\224\184\136\224\184\178\224\184\129" or "FOUND IN", v_u_512.ud1Gear and (v_u_34 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129" or "RIFT SHOP") or v_u_62(v_u_2.GearSource(v_u_512)), nil, v_u_87)
								if v543 then
									local v681 = v667
									local v682 = "Origin"
									local v683 = v_u_34 and "\224\184\151\224\184\181\224\185\136\224\184\161\224\184\178" or "ORIGIN"
									local v684 = v543.series
									local v685 = v_u_512.designNote or v_u_512.name
									if v_u_34 then
										if v_u_57[v685] == nil then
											local v686 = require(script.Parent.UD1Locale).th(v685)
											local v687 = v_u_57
											if v686 == v685 or not v686 then
												v686 = v_u_56:Translate(v_u_53, v685)
											end
											v687[v685] = v686
										end
										v685 = v_u_57[v685]
									end
									v681(v682, v683, v684, v685)
								end
								v_u_621()
								if next(v_u_616) then
									local v_u_688 = nil
									v_u_688 = v_u_471:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
										-- upvalues: (copy) v_u_621, (copy) v_u_616, (ref) v_u_688
										v_u_621()
										if not next(v_u_616) then
											v_u_688:Disconnect()
										end
									end)
								end
								local v689 = v_u_471
								local v690 = v_u_12
								local v691 = v_u_13(266 * v_u_74)
								local v692 = v_u_13((v_u_571 + 8) * v_u_74)
								v689.CanvasSize = v690(0, (math.max(v691, v692)))
								if p_u_27 and p_u_27.info then
									v_u_471.CanvasPosition = Vector2.new(0, (v_u_13(p_u_27.info * v_u_74)))
									p_u_27.info = nil
								end
							end
						else
							return
						end
					else
						return
					end
				end)
				v504 = function(p693, p694, p695, p696, p697, p698, p699) -- name: action
					-- upvalues: (ref) v_u_243, (ref) v_u_455, (ref) v_u_66, (ref) v_u_34, (ref) v_u_12, (ref) v_u_77, (ref) v_u_13, (ref) v_u_74, (ref) v_u_85, (ref) v_u_130
					local v700, v701 = v_u_243(v_u_455, p693, p696, p694, 472, p695, 62, p698, 17, p699)
					if not p697 then
						return v700
					end
					local v702 = v_u_66
					local v703
					if v702 then
						v703 = v_u_34
					else
						v703 = v702
					end
					v701.Position = v_u_12(v_u_13(5 * v_u_77), (v_u_13((v703 and 2 or (v702 and 4 or 5)) * v_u_74)))
					v701.Size = v_u_12(v_u_13((p695 - 10) * v_u_77), (v_u_13((v703 and 29 or (v702 and 24 or 26)) * v_u_74)))
					local v704 = p695 - 8
					local v705 = v_u_85
					v_u_130(v700, "Cost", p697, v_u_13(4 * v_u_77), v_u_13((v703 and 31 or (v702 and 33 or 29)) * v_u_74), v_u_13(v704 * v_u_77), v_u_13((v703 and 28 or (v702 and 23 or 27)) * v_u_74), 15, v705, nil)
					return v700
				end
				v489 = function() -- name: upgrade
					-- upvalues: (ref) p_u_20, (copy) v_u_464, (ref) v_u_3, (copy) p_u_456, (copy) v_u_479, (ref) v_u_53, (ref) v_u_50
					if p_u_20.p.gems < v_u_464 then
						p_u_20:Toast("NEED " .. v_u_3.Integer(v_u_464 - p_u_20.p.gems) .. " MORE GEMS", true)
					else
						p_u_20:Request("UpgradeGear", {
							["uid"] = p_u_456,
							["level"] = v_u_479.level,
							["gems"] = v_u_464
						}, function()
							-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_50
							local v706
							if p_u_20.overlay == v_u_53 then
								v706 = v_u_53.Parent ~= nil
							else
								v706 = false
							end
							if v706 then
								v_u_50()
							end
						end)
					end
				end
				v533 = v497 < 10 and (function()
					-- upvalues: (ref) p_u_20, (copy) p_u_456, (ref) v_u_64
					p_u_20:LimitBreakGear(p_u_456, v_u_64)
				end or nil) or nil
				if v_u_503 then
					v504("GearUpgrade", 9, 181, v533 and (v_u_34 and "\224\185\128\224\184\158\224\184\148\224\184\178\224\184\153 +" or "CAP +") .. v497 or (v_u_34 and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 +10" or "MAX LEVEL +10"), v533 and (v_u_34 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\138\224\184\180\224\185\137\224\184\153\224\184\139\224\185\137\224\184\179" or "SELECT COPY" or nil) or nil, v533 and v_u_90 or v_u_91, v533)
				else
					v504("GearUpgrade", 9, 181, (v_u_34 and "\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148 +" or "UPGRADE +") .. v_u_479.level + 1, v_u_3.Integer(v_u_464) .. (v_u_34 and " \224\185\128\224\184\158\224\184\138\224\184\163" or " GEMS"), v_u_464 <= v_u_32.gems and v_u_11("198958") or v_u_91, v489)
				end
				v490 = "GearBreak"
				v534 = 197
				v494 = 170
				v457 = v533 and (v_u_34 and "\224\184\130\224\185\137\224\184\178\224\184\161\224\184\130\224\184\181\224\184\148\224\184\136\224\184\179\224\184\129\224\184\177\224\184\148" or "LIMIT BREAK") or (v_u_34 and "\224\184\150\224\184\182\224\184\135\224\185\128\224\184\158\224\184\148\224\184\178\224\184\153\224\185\129\224\184\165\224\185\137\224\184\167" or "MAX CAP")
				if v533 then
					v458 = (v_u_34 and "\224\185\128\224\184\158\224\184\148\224\184\178\224\184\153 +" or "CAP +") .. v497 + 1 or nil
				else
					v458 = nil
				end
				v504(v490, v534, v494, v457, v458, v533 and v_u_11("AD5722") or v_u_91, v533)
				v459 = "GearReforge"
				v532 = 374
				v486 = 164
				v487 = v_u_496 and (v_u_34 and "\224\184\148\224\184\185\224\184\156\224\184\165\224\184\171\224\184\165\224\184\173\224\184\161" or "REVIEW") or (v_u_34 and "\224\184\171\224\184\165\224\184\173\224\184\161\224\185\131\224\184\171\224\184\161\224\185\136" or "REFORGE")
				if v_u_496 then
					v488 = nil
				else
					v488 = v_u_2.ReforgeCost(v_u_512) .. (v_u_34 and " \224\185\129\224\184\163\224\185\136" or " ORE") or nil
				end
				v474 = v504(v459, v532, v486, v487, v488, v_u_92, v_u_65)
				if v_u_496 then
					v510 = v_u_4.Bind
					v475 = p_u_20
					v511 = v_u_13(17 * v_u_74)
					v491 = math.max(1, v511)
					v535 = v_u_13(8 * v_u_74)
					v536 = -math.max(1, v535)
					v537 = v_u_13(8 * v_u_74)
					v510(v475, v474, "reforgeChoice", v491, v536, (math.max(1, v537)))
				end
				if p_u_21 == v_u_480 and p_u_22 == v_u_513 then
					v492 = v_u_480 ~= nil
				else
					v492 = false
				end
				v493 = p_u_21
				if v493 then
					v493 = v_u_2.GearConflict(v_u_32, p_u_21, p_u_22, p_u_456)
				end
				v_u_243(v_u_455, "GearOpenDetails", v493 and (v_u_34 and "\224\184\155\224\184\163\224\184\176\224\185\128\224\184\160\224\184\151\224\184\139\224\185\137\224\184\179" or "DUPLICATE TYPE") or (v492 and (v_u_34 and "\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136\224\184\173\224\184\162\224\184\185\224\185\136" or "EQUIPPED") or (v_u_34 and "\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136" or "EQUIP")), 9, 542, 261, 58, (v493 or v492) and v_u_91 or v_u_90, 23, function()
					-- upvalues: (ref) p_u_21, (ref) p_u_25, (ref) p_u_20, (copy) p_u_456, (ref) p_u_22, (ref) v_u_64
					if p_u_21 then
						p_u_25(p_u_20, p_u_456, p_u_21, p_u_22, function()
							-- upvalues: (ref) p_u_20, (ref) p_u_21
							p_u_20:Hero(p_u_21, false)
						end, v_u_64)
					else
						p_u_20:PickGearHunter(p_u_456, v_u_64)
					end
				end)
				if v_u_480 then
					v_u_243(v_u_455, "GearUnequip", v_u_34 and "\224\184\150\224\184\173\224\184\148\224\184\173\224\184\173\224\184\129" or "UNEQUIP", 278, 542, 260, 58, v_u_92, 22, function()
						-- upvalues: (copy) v_u_480, (copy) v_u_513, (ref) v_u_33, (ref) p_u_20, (ref) v_u_53, (ref) v_u_50
						p_u_20:Request("Equip", {
							["key"] = nil,
							["slot"] = nil,
							["uid"] = "",
							["preset"] = nil,
							["key"] = v_u_480,
							["slot"] = v_u_513,
							["preset"] = v_u_33
						}, function()
							-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_50
							local v707
							if p_u_20.overlay == v_u_53 then
								v707 = v_u_53.Parent ~= nil
							else
								v707 = false
							end
							if v707 then
								v_u_50()
							end
						end)
					end)
					return
				elseif v_u_481 then
					v_u_243(v_u_455, "GearViewPreset", (v_u_481 == 5 and "PVP" or (v_u_34 and "\224\184\151\224\184\181\224\184\161 " or "TEAM ") .. v_u_2.PresetLabel(v_u_481)) .. " >", 278, 542, 260, 58, v_u_92, 22, function()
						-- upvalues: (ref) v_u_2, (ref) p_u_20, (copy) v_u_481, (ref) v_u_14, (ref) p_u_21, (ref) p_u_22, (copy) p_u_456, (ref) v_u_398, (ref) p_u_25, (ref) p_u_26, (ref) v_u_41, (ref) v_u_38, (ref) v_u_39
						if v_u_2.CanPreset(p_u_20.p, v_u_481) then
							p_u_20.inspectTeamSlot = v_u_481
							p_u_20.gearFilter = 1
							local v708 = {
								["query"] = v_u_41,
								["selling"] = v_u_38,
								["marked"] = v_u_39
							}
							v_u_14.open(p_u_20, p_u_21, p_u_22, p_u_456, v_u_398.CanvasPosition.Y, p_u_25, p_u_26, v708)
						else
							p_u_20:OpenTeamFive()
						end
					end)
				else
					v_u_243(v_u_455, "GearSalvageOne", v_u_479.locked and (v_u_34 and "\224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136" or "LOCKED") or (v_u_34 and "\224\184\162\224\185\136\224\184\173\224\184\162\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "SALVAGE"), 278, 542, 260, 58, (v_u_496 or v_u_479.locked) and v_u_91 or v_u_11("BD3E59"), 22, function()
						-- upvalues: (copy) v_u_479, (ref) p_u_20, (copy) v_u_496, (ref) v_u_34, (copy) v_u_512, (ref) v_u_57, (ref) v_u_56, (ref) v_u_53, (copy) v_u_465, (copy) p_u_456, (ref) v_u_64
						if v_u_479.locked then
							p_u_20:Toast("GEAR IS LOCKED", true)
							return
						elseif v_u_496 then
							p_u_20:Toast("FINISH REFORGING FIRST", true)
						else
							local v709 = v_u_34 and "\224\184\162\224\185\136\224\184\173\224\184\162 " or "SALVAGE "
							local v710 = v_u_512.name
							if v_u_34 then
								if v_u_57[v710] == nil then
									local v711 = require(script.Parent.UD1Locale).th(v710)
									local v712 = v_u_57
									if v711 == v710 or not v711 then
										v711 = v_u_56:Translate(v_u_53, v710)
									end
									v712[v710] = v711
								end
								v710 = v_u_57[v710]
							end
							local v713 = v709 .. v710 .. " +" .. v_u_479.level .. " / " .. v_u_465 .. "?\n+" .. v_u_512.r * 50 .. (v_u_34 and " \224\185\128\224\184\158\224\184\138\224\184\163  +" or " GEMS  +") .. v_u_512.r * 5 .. (v_u_34 and " \224\185\129\224\184\163\224\185\136" or " ORE")
							if v_u_512.winter then
								v713 = v713 .. "\n" .. (v_u_34 and "\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140 / \224\184\162\224\185\136\224\184\173\224\184\162\224\185\129\224\184\165\224\185\137\224\184\167\224\185\128\224\184\173\224\184\178\224\184\132\224\184\183\224\184\153\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "EVENT GEAR / THIS CANNOT BE UNDONE")
							end
							p_u_20:Confirm(v713, function()
								-- upvalues: (ref) p_u_20, (ref) p_u_456, (ref) v_u_64
								p_u_20:Request("SellGear", {
									["ids"] = { p_u_456 }
								}, v_u_64, function(p714)
									-- upvalues: (ref) p_u_20, (ref) v_u_64
									p_u_20:Toast(p714, true)
									v_u_64()
								end)
							end, v_u_64, "SALVAGE")
						end
					end)
				end
				break
			elseif v540 == 5 then
				v538 = v_u_481 == 5 and "PVP" or (v_u_34 and "\224\184\151\224\184\181\224\184\161 " or "TEAM ") .. v_u_2.PresetLabel(v_u_481)
				v539 = " / "
				v476 = v_u_2.Heroes[v463].name
				if v_u_34 then
					if v_u_57[v476] == nil then
						v477 = require(script.Parent.UD1Locale).th(v476)
						v478 = v_u_57
						if v477 == v476 or not v477 then
							v477 = v_u_56:Translate(v_u_53, v476)
						end
						v478[v476] = v477
					end
					v476 = v_u_57[v476]
				end
				v483 = v538 .. v539 .. v476
				if not v483 then
					v483 = v469 and (v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136 / \224\185\128\224\184\151\224\184\163\224\184\148\224\185\132\224\184\148\224\185\137" or "UNEQUIPPED / TRADEABLE") or (v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136" or "UNEQUIPPED")
				end
				v540 = 4
			elseif v540 == 6 then
				v483 = v469 and (v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136 / \224\185\128\224\184\151\224\184\163\224\184\148\224\185\132\224\184\148\224\185\137" or "UNEQUIPPED / TRADEABLE") or (v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136" or "UNEQUIPPED")
				v540 = 4
			elseif v540 == 7 then
				v483 = v469 and (v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136 / \224\185\128\224\184\151\224\184\163\224\184\148\224\185\132\224\184\148\224\185\137" or "UNEQUIPPED / TRADEABLE") or (v_u_34 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136" or "UNEQUIPPED")
				v540 = 4
			else
				v_u_479 = v_u_32.gear[p_u_456]
				v_u_512 = v_u_2.GearById[v_u_479.def]
				v_u_480 = v_u_43[p_u_456]
				v_u_513 = v_u_44[p_u_456]
				v_u_481, v463 = v_u_2.SavedWearer(v_u_32, p_u_456)
				v_u_496 = v_u_32.reforgePending
				if v_u_496 then
					v_u_496 = v_u_32.reforgePending.uid == p_u_456
				end
				v497 = v_u_2.GearCap(v_u_479)
				v_u_464 = v_u_2.GearUpgradeCost(v_u_479)
				v470, v498, v499, v500 = v_u_271(v_u_455, "Showcase", v_u_13(9 * v_u_77), v_u_13(9 * v_u_74), v_u_13(529 * v_u_77), (v_u_13(172 * v_u_74)))
				v515 = v_u_2.GearTier(v_u_512).name
				v516 = v_u_11(v_u_247[v515] or "8EABC7")
				v_u_272(v498, v516, v_u_512.r)
				v500.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v_u_11("101A32")), ColorSequenceKeypoint.new(0.52, v_u_11("101A32")), ColorSequenceKeypoint.new(1, v516:Lerp(v_u_83, 0.78)) })
				v500.Rotation = 22
				v505 = v499.Size.Y.Offset
				v506 = v499.Size.X.Offset
				v517 = v_u_13(18 * v_u_74)
				v507 = v505 - math.max(1, v517)
				v508 = v506 - v507 - v_u_13(16 * v_u_77)
				v518 = v_u_13((v505 - v507) * 0.5)
				v519 = v_u_3.Icon(v499, v_u_2.Assets.Equipment, v_u_512.icon, v508, v518, v507)
				v519.ZIndex = 4
				v519.Name = "Equipment"
				if v_u_512.tint then
					v519.ImageColor3 = v_u_11(v_u_512.tint)
				end
				if v_u_512.r == 6 then
					v_u_6.focus(v519)
				end
				v_u_130(v499, "GearTier", v_u_62(v515, "\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154" .. (v_u_18[v515] or v515)), v_u_13(16 * v_u_77), v_u_13(6 * v_u_74), v_u_13(205 * v_u_77), v_u_13(27 * v_u_74), 17, v516, "Left")
				v509 = v_u_512.name
				if v_u_34 then
					if v_u_57[v509] == nil then
						v520 = require(script.Parent.UD1Locale).th(v509)
						v521 = v_u_57
						if v520 == v509 or not v520 then
							v520 = v_u_56:Translate(v_u_53, v509)
						end
						v521[v509] = v520
					end
					v509 = v_u_57[v509]
				end
				v522 = v_u_85
				v_u_130(v499, "GearName", v509, v_u_13(16 * v_u_77), v_u_13(37 * v_u_74), v_u_13(348 * v_u_77), v_u_13(42 * v_u_74), 27, v522, "Left")
				v523 = v_u_11("144340")
				v524 = v_u_13(16 * v_u_77)
				v526 = v_u_13(83 * v_u_74)
				v527 = v_u_13(112 * v_u_77)
				v528 = v_u_13(32 * v_u_74)
				v525 = Instance.new("Frame")
				v525.Name = "Quality"
				v525.BorderSizePixel = 0
				v525.Active = false
				v525.Selectable = false
				v525.AnchorPoint = Vector2.zero
				v525.Position = v_u_12(v_u_13(v524), (v_u_13(v526)))
				v525.Size = v_u_12(v_u_13(v527), (v_u_13(v528)))
				v525.ZIndex = 6
				v525.BackgroundColor3 = v523 or v_u_83
				v525.BackgroundTransparency = v523 and 0 or 1
				v525.Parent = v499
				v_u_465 = v_u_2.Grade(v_u_479.q)
				v466 = v_u_479.q * 100
				v467 = v_u_465 .. "  " .. math.floor(v466) .. "%"
				v529, v530 = v_u_11(v_u_248[v_u_465] or "FFFFFF")
				v_u_130(v525, "Grade", v467, v_u_13(0 * v_u_77), v_u_13(0 * v_u_74), v_u_13(112 * v_u_77), v_u_13(32 * v_u_74), 18, v529, v530)
				v468 = v_u_85
				v_u_130(v499, "GearLevel", (v_u_34 and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " or "LEVEL ") .. v_u_479.level .. " / " .. v497, v_u_13(140 * v_u_77), v_u_13(81 * v_u_74), v_u_13(202 * v_u_77), v_u_13(34 * v_u_74), 18, v468, "Left")
				v531 = p_u_20.social
				if v531 then
					v531 = p_u_20.social.trade
				end
				v469 = not v_u_480 and (not v_u_481 and (v531 and v531.allowed))
				if v469 then
					if v_u_32.level >= v_u_2.TradeLevel then
						v469 = v_u_7.DirectQuote(v_u_32, {
							["kind"] = "gear",
							["id"] = nil,
							["id"] = p_u_456
						})
					else
						v469 = false
					end
				end
				if v_u_480 then
					v540 = 2
				else
					v540 = 3
				end
			end
		end
	end
	local function v_u_741() -- name: sale
		-- upvalues: (ref) v_u_39, (ref) v_u_32, (copy) v_u_43, (ref) v_u_2, (copy) v_u_455, (copy) v_u_34, (copy) v_u_88, (copy) v_u_130, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (copy) v_u_86, (copy) v_u_62, (copy) v_u_85, (ref) v_u_3, (copy) v_u_87, (copy) v_u_89, (copy) p_u_20, (copy) v_u_243, (copy) v_u_90, (copy) v_u_53, (ref) v_u_50, (ref) v_u_14, (copy) p_u_21, (copy) p_u_22, (ref) v_u_37, (ref) v_u_398, (copy) p_u_25, (copy) p_u_26, (ref) v_u_41, (ref) v_u_11, (copy) v_u_91, (copy) v_u_64
		local v_u_716 = 0
		local v_u_717 = 0
		local v_u_718 = 0
		local v_u_719 = {}
		for v720 in pairs(v_u_39) do
			local v721 = v_u_32.gear[v720]
			local v722
			if v721 and not (v721.locked or (v_u_43[v720] or v_u_2.SavedWearer(v_u_32, v720))) then
				v722 = (not v_u_32.reforgePending or v_u_32.reforgePending.uid ~= v720) and true or false
			else
				v722 = false
			end
			if v722 then
				local v723 = v_u_2.GearById[v_u_32.gear[v720].def].r
				v_u_716 = v_u_716 + v723 * 50
				v_u_717 = v_u_717 + v723 * 5
				if v_u_2.GearById[v_u_32.gear[v720].def].winter then
					v_u_718 = v_u_718 + 1
				end
				table.insert(v_u_719, v720)
			else
				v_u_39[v720] = nil
			end
		end
		local v_u_724 = #v_u_719
		local v725 = v_u_88
		v_u_130(v_u_455, "SalvageTitle", v_u_34 and "\224\184\162\224\185\136\224\184\173\224\184\162\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "SALVAGE GEAR", v_u_13(22 * v_u_77), v_u_13(30 * v_u_74), v_u_13(503 * v_u_77), v_u_13(56 * v_u_74), 27, v725, nil)
		local v726 = v_u_86
		v_u_130(v_u_455, "SalvageHelp", v_u_34 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136 \224\184\138\224\184\180\224\185\137\224\184\153\224\184\151\224\184\181\224\185\136\224\184\165\224\185\135\224\184\173\224\184\129\224\184\171\224\184\163\224\184\183\224\184\173\224\184\163\224\184\173\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\165\224\184\171\224\184\165\224\184\173\224\184\161\224\184\136\224\184\176\224\184\130\224\184\178\224\184\162\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "Choose unworn gear. Locked items and pending reforges are protected.", v_u_13(30 * v_u_77), v_u_13(108 * v_u_74), v_u_13(487 * v_u_77), v_u_13(94 * v_u_74), 18, v726, nil).TextWrapped = true
		local v727 = v_u_85
		v_u_130(v_u_455, "SalvageCount", v_u_62(v_u_724 .. " SELECTED", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\129\224\184\165\224\185\137\224\184\167 " .. v_u_724 .. " \224\184\138\224\184\180\224\185\137\224\184\153"), v_u_13(22 * v_u_77), v_u_13(227 * v_u_74), v_u_13(503 * v_u_77), v_u_13(49 * v_u_74), 22, v727, nil)
		local v728 = v_u_87
		v_u_130(v_u_455, "SalvageGems", "+" .. v_u_3.Integer(v_u_716) .. (v_u_34 and " \224\185\128\224\184\158\224\184\138\224\184\163" or " GEMS"), v_u_13(22 * v_u_77), v_u_13(301 * v_u_74), v_u_13(503 * v_u_77), v_u_13(42 * v_u_74), 23, v728, nil)
		local v729 = v_u_89
		v_u_130(v_u_455, "SalvageOre", "+" .. v_u_3.Integer(v_u_717) .. (v_u_34 and " \224\185\129\224\184\163\224\185\136" or " ORE"), v_u_13(22 * v_u_77), v_u_13(350 * v_u_74), v_u_13(503 * v_u_77), v_u_13(42 * v_u_74), 23, v729, nil)
		local v_u_730 = 0
		for _ in pairs(v_u_2.LockedEventGear(p_u_20.p)) do
			v_u_730 = v_u_730 + 1
		end
		if v_u_730 > 0 then
			v_u_243(v_u_455, "UnlockEventGear", v_u_62("UNLOCK " .. v_u_730 .. " EVENT DUPLICATES", "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140\224\184\138\224\184\180\224\185\137\224\184\153\224\184\139\224\185\137\224\184\179 " .. v_u_730 .. " \224\184\138\224\184\180\224\185\137\224\184\153"), 18, 416, 511, 72, v_u_90, 19, function()
				-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_50, (ref) v_u_14, (ref) p_u_21, (ref) p_u_22, (ref) v_u_37, (ref) v_u_398, (ref) p_u_25, (ref) p_u_26, (ref) v_u_41, (ref) v_u_39, (ref) v_u_62, (ref) v_u_730, (ref) v_u_34
				local function v_u_733() -- name: back
					-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_50, (ref) v_u_14, (ref) p_u_21, (ref) p_u_22, (ref) v_u_37, (ref) v_u_398, (ref) p_u_25, (ref) p_u_26, (ref) v_u_41, (ref) v_u_39
					local v731
					if p_u_20.overlay == v_u_53 then
						v731 = v_u_53.Parent ~= nil
					else
						v731 = false
					end
					if v731 then
						v_u_50()
					else
						local v732 = {
							["query"] = nil,
							["selling"] = true,
							["marked"] = nil,
							["query"] = v_u_41,
							["marked"] = v_u_39
						}
						v_u_14.open(p_u_20, p_u_21, p_u_22, v_u_37, v_u_398.CanvasPosition.Y, p_u_25, p_u_26, v732)
					end
				end
				p_u_20:Confirm(v_u_62("UNLOCK " .. v_u_730 .. " EVENT DUPLICATES?\nYOUR BEST ROLL OF EACH PIECE STAYS LOCKED.", "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140\224\184\138\224\184\180\224\185\137\224\184\153\224\184\139\224\185\137\224\184\179 " .. v_u_730 .. " \224\184\138\224\184\180\224\185\137\224\184\153?\n\224\184\138\224\184\180\224\185\137\224\184\153\224\184\151\224\184\181\224\185\136\224\184\132\224\185\136\224\184\178\224\184\148\224\184\181\224\184\151\224\184\181\224\185\136\224\184\170\224\184\184\224\184\148\224\184\130\224\184\173\224\184\135\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\185\129\224\184\154\224\184\154\224\184\162\224\184\177\224\184\135\224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136"), function()
					-- upvalues: (ref) p_u_20, (copy) v_u_733
					p_u_20:Request("GearLock", {
						["event"] = true,
						["confirm"] = true
					}, v_u_733, function(p734)
						-- upvalues: (ref) p_u_20, (ref) v_u_733
						p_u_20:Toast(p734, true)
						v_u_733()
					end)
				end, v_u_733, v_u_34 and "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129" or "UNLOCK")
			end)
		end
		v_u_243(v_u_455, "SalvageSelectedGear", v_u_62("SALVAGE " .. v_u_724 .. " PIECES", "\224\184\162\224\185\136\224\184\173\224\184\162 " .. v_u_724 .. " \224\184\138\224\184\180\224\185\137\224\184\153"), 18, 510, 511, 78, v_u_724 > 0 and v_u_11("BD3E59") or v_u_91, 21, function()
			-- upvalues: (copy) v_u_724, (ref) p_u_20, (copy) v_u_719, (ref) v_u_32, (ref) v_u_43, (ref) v_u_2, (ref) v_u_62, (ref) v_u_716, (ref) v_u_34, (ref) v_u_717, (ref) v_u_718, (ref) v_u_64
			if v_u_724 == 0 then
				p_u_20:Toast("PICK UNWORN GEAR FIRST", true)
			else
				for _, v735 in ipairs(v_u_719) do
					local v736 = v_u_32.gear[v735]
					local v737, v738
					if v736 then
						if v736.locked then
							v737 = false
							v738 = "GEAR IS LOCKED"
						elseif v_u_43[v735] or v_u_2.SavedWearer(v_u_32, v735) then
							v737 = false
							v738 = "UNEQUIP THIS GEAR FIRST"
						elseif v_u_32.reforgePending and v_u_32.reforgePending.uid == v735 then
							v737 = false
							v738 = "FINISH REFORGING FIRST"
						else
							v737 = true
							v738 = nil
						end
					else
						v737 = false
						v738 = "GEAR NOT FOUND"
					end
					if v737 then
						continue
					end
					p_u_20:Toast(v738, true)
					return
				end
				local v739 = v_u_62("SALVAGE " .. v_u_724 .. " SELECTED PIECES?", "\224\184\162\224\185\136\224\184\173\224\184\162\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140 " .. v_u_724 .. " \224\184\138\224\184\180\224\185\137\224\184\153\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129?") .. "\n+" .. v_u_716 .. (v_u_34 and " \224\185\128\224\184\158\224\184\138\224\184\163 / +" or " GEMS / +") .. v_u_717 .. (v_u_34 and " \224\185\129\224\184\163\224\185\136" or " ORE")
				if v_u_718 > 0 then
					v739 = v739 .. "\n" .. v_u_62("INCLUDES " .. v_u_718 .. " EVENT PIECES", "\224\184\163\224\184\167\224\184\161\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140 " .. v_u_718 .. " \224\184\138\224\184\180\224\185\137\224\184\153")
				end
				p_u_20:Confirm(v739, function()
					-- upvalues: (ref) p_u_20, (ref) v_u_719, (ref) v_u_64
					p_u_20:Request("SellGear", {
						["ids"] = v_u_719
					}, v_u_64, function(p740)
						-- upvalues: (ref) p_u_20, (ref) v_u_64
						p_u_20:Toast(p740, true)
						v_u_64()
					end)
				end, v_u_64, "SALVAGE")
			end
		end)
	end
	local function v_u_751()
		-- upvalues: (ref) v_u_3, (copy) v_u_455, (ref) v_u_38, (copy) v_u_741, (copy) p_u_20, (ref) v_u_37, (ref) v_u_32, (copy) v_u_715, (ref) v_u_2, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (copy) v_u_34, (copy) v_u_88, (copy) v_u_130, (copy) v_u_86, (copy) v_u_243, (ref) v_u_11, (copy) v_u_65
		v_u_3.HideTooltip()
		v_u_455:ClearAllChildren()
		if v_u_38 then
			v_u_741()
			return
		else
			p_u_20.selectedGear = v_u_37
			if v_u_37 and v_u_32.gear[v_u_37] then
				v_u_715(v_u_37)
			else
				local v742 = v_u_3.Icon
				local v743 = v_u_455
				local v744 = v_u_2.Assets.ItemsPrestige
				local v745 = v_u_2.ItemArtwork.ore
				local v746 = v_u_13(202 * v_u_77)
				local v747 = v_u_13(65 * v_u_74)
				local v748 = v_u_13(136 * v_u_74)
				v742(v743, v744, v745, v746, v747, (math.max(1, v748)))
				local v749 = v_u_88
				v_u_130(v_u_455, "GearEmpty", v_u_34 and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\154\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "NO MATCHING GEAR", v_u_13(22 * v_u_77), v_u_13(242 * v_u_74), v_u_13(503 * v_u_77), v_u_13(65 * v_u_74), 25, v749, nil)
				local v750 = v_u_86
				v_u_130(v_u_455, "GearGettingStarted", next(v_u_32.gear) and (v_u_34 and "\224\184\165\224\184\173\224\184\135\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\132\224\184\179\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178\224\184\171\224\184\163\224\184\183\224\184\173\224\184\149\224\184\177\224\184\167\224\184\129\224\184\163\224\184\173\224\184\135" or "Try another filter or search.") or (v_u_34 and "\224\184\156\224\185\136\224\184\178\224\184\153\224\184\148\224\185\136\224\184\178\224\184\153\224\185\128\224\184\153\224\184\183\224\185\137\224\184\173\224\185\128\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140\224\184\151\224\184\181\224\185\136\224\185\130\224\184\163\224\184\135\224\184\149\224\184\181\224\185\128\224\184\171\224\184\165\224\185\135\224\184\129" or "Clear Story stages or craft gear at the Blacksmith."), v_u_13(22 * v_u_77), v_u_13(315 * v_u_74), v_u_13(503 * v_u_77), v_u_13(95 * v_u_74), 19, v750, nil).TextWrapped = true
				v_u_243(v_u_455, "OpenGearForge", v_u_34 and "\224\185\128\224\184\155\224\184\180\224\184\148\224\185\130\224\184\163\224\184\135\224\184\149\224\184\181\224\185\128\224\184\171\224\184\165\224\185\135\224\184\129" or "OPEN BLACKSMITH", 18, 510, 511, 78, v_u_11("A35029"), 22, v_u_65)
			end
		end
	end
	local v_u_752 = {}
	local v_u_832 = (function(p753) -- name: makeCard
		-- upvalues: (copy) v_u_271, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (copy) v_u_66, (ref) v_u_2, (ref) v_u_3, (ref) v_u_11, (ref) v_u_12, (copy) v_u_83, (copy) v_u_130, (copy) v_u_88, (copy) v_u_85, (copy) v_u_87
		local v754, v755, v756, v757 = v_u_271(nil, "Cell" .. p753, 0, 0, v_u_13(129 * v_u_77), (v_u_13(114 * v_u_74)))
		local v758 = v756.Size.X.Offset
		local v759 = v756.Size.Y.Offset
		local v760 = v_u_13((v_u_66 and 26 or 24) * v_u_74)
		local v761 = math.max(1, v760)
		local v762 = math.max(12, v761)
		local v763 = v759 - v762
		local v764 = v_u_2.GearById.moon_guard
		local v765 = v758 - v763
		local v766 = v_u_13(5 * v_u_74)
		local v767 = v_u_13((v765 + math.max(1, v766)) / 2)
		local v768 = v_u_13(3 * v_u_74)
		local v769 = math.max(1, v768)
		local v770 = v_u_13(5 * v_u_74)
		local v771 = v763 - math.max(1, v770)
		local v772 = v_u_3.Icon(v756, v_u_2.Assets.Equipment, v764.icon, v767, v769, v771)
		v772.ZIndex = 4
		v772.Name = "Equipment"
		if v764.tint then
			v772.ImageColor3 = v_u_11(v764.tint)
		end
		local v773 = v758 - 2
		local v774 = v762 - 1
		local v775 = v_u_11("0A1023")
		local v776 = Instance.new("Frame")
		v776.Name = "GradeBand"
		v776.BorderSizePixel = 0
		v776.Active = false
		v776.Selectable = false
		v776.AnchorPoint = Vector2.zero
		v776.Position = v_u_12(1, (v_u_13(v763)))
		v776.Size = v_u_12(v_u_13(v773), (v_u_13(v774)))
		v776.ZIndex = 6
		v776.BackgroundColor3 = v775 or v_u_83
		v776.BackgroundTransparency = v775 and 0 or 1
		v776.Parent = v756
		local v777 = v_u_130
		local v778 = v_u_13(6 * v_u_74)
		local v779 = math.max(1, v778)
		local v780 = v_u_13(22 * v_u_74)
		local v781 = v777(v776, "Grade", "S", v779, 0, math.max(1, v780), v762 - 1, 19, v_u_88)
		local v782 = v_u_130
		local v783 = v_u_13(28 * v_u_74)
		local v784 = math.max(1, v783)
		local v785 = v_u_13(36 * v_u_74)
		local v786 = v782(v776, "Quality", "96%", v784, 0, v758 - math.max(1, v785), v762 - 1, 17, v_u_85, "Right")
		local v787 = v_u_13(15 * v_u_74)
		local v788 = v758 - math.max(1, v787)
		local v789 = v_u_13(5 * v_u_74)
		local v790 = math.max(1, v789)
		local v791 = v788 - math.max(3, v790)
		local v792 = v_u_13(5 * v_u_74)
		local v793 = math.max(1, v792)
		local v794 = math.max(3, v793)
		local v795 = v_u_13(15 * v_u_74)
		local v796 = math.max(1, v795)
		local v797 = v_u_13(15 * v_u_74)
		local v798 = math.max(1, v797)
		local v799 = v_u_83
		local v800 = Instance.new("Frame")
		v800.Name = "Marker"
		v800.BorderSizePixel = 0
		v800.Active = false
		v800.Selectable = false
		v800.AnchorPoint = Vector2.zero
		v800.Position = v_u_12(v_u_13(v791), (v_u_13(v794)))
		v800.Size = v_u_12(v_u_13(v796), (v_u_13(v798)))
		v800.ZIndex = 18
		v800.BackgroundColor3 = v799 or v_u_83
		v800.BackgroundTransparency = v799 and 0 or 1
		v800.Parent = v756
		v800.Rotation = 45
		local v801 = v_u_13(2 * v_u_74)
		local v802 = math.max(1, v801)
		local v803 = math.max(1, v802)
		local v804 = v_u_85
		local v805 = v800.Size.X.Offset - 2 * v803
		local v806 = v800.Size.Y.Offset - 2 * v803
		local v807 = Instance.new("Frame")
		v807.Name = "Diamond"
		v807.BorderSizePixel = 0
		v807.Active = false
		v807.Selectable = false
		v807.AnchorPoint = Vector2.zero
		v807.Position = v_u_12(v_u_13(v803), (v_u_13(v803)))
		v807.Size = v_u_12(v_u_13(v805), (v_u_13(v806)))
		v807.ZIndex = 20
		v807.BackgroundColor3 = v804 or v_u_83
		v807.BackgroundTransparency = v804 and 0 or 1
		v807.Parent = v800
		local v808 = v_u_66 and 21 or 23
		local v809 = v_u_13(42 * v_u_74)
		local v810 = math.max(1, v809)
		local v811 = math.max(v808, v810)
		local v812 = v_u_130
		local v813 = v758 - v811
		local v814 = v_u_13(3 * v_u_74)
		local v815 = v813 - math.max(1, v814)
		local v816 = v_u_13(22 * v_u_74)
		local v817 = math.max(1, v816)
		local v818 = v763 - math.max(12, v817)
		local v819 = v_u_13(21 * v_u_74)
		local v820 = math.max(1, v819)
		local v821 = v812(v756, "Level", "+1", v815, v818, v811, math.max(11, v820), 18, v_u_87, "Right", 12)
		for _, v822 in { v781, v786, v821 } do
			local v823 = v822:FindFirstChildOfClass("UITextSizeConstraint")
			local v824 = v822 == v781 and 1 or (v822 == v786 and 4 or 3)
			local v825 = (v822.Size.X.Offset - 1) / (v824 * 0.64)
			local v826 = math.floor(v825)
			local v827 = v823.MaxTextSize
			local v828 = v822.Size.Y.Offset
			local v829 = math.max(1, v826)
			local v830 = math.min(v827, v828, v829)
			v822:SetAttribute("NativeFixedFont", true)
			v822.TextScaled = false
			v822.TextWrapped = false
			v822.TextSize = v830
			v823:Destroy()
			local v831 = v822:FindFirstChildOfClass("UIStroke")
			if not v831 then
				continue
			end
			v822.TextStrokeColor3 = v831.Color
			v822.TextStrokeTransparency = 0
			v831:Destroy()
		end
		return {
			["shell"] = v754,
			["edge"] = v755,
			["base"] = v757,
			["art"] = v772,
			["grade"] = v781,
			["rate"] = v786,
			["marker"] = v800,
			["level"] = v821
		}
	end)(1).shell
	v_u_832.Parent = nil
	v_u_53.Destroying:Once(function()
		-- upvalues: (copy) v_u_832
		v_u_832:Destroy()
	end)
	local function v_u_843(p833) -- name: cloneCard
		-- upvalues: (copy) v_u_832, (copy) v_u_199, (copy) v_u_42, (ref) v_u_398, (copy) v_u_74, (ref) v_u_13, (ref) v_u_49
		local v_u_834 = v_u_832:Clone()
		local v835 = v_u_834.Rarity
		local v836 = v835.Inside
		local v837 = v836.GradeBand
		v_u_834.Name = "Cell" .. p833
		local v_u_838 = {
			["shell"] = v_u_834,
			["inside"] = v836,
			["edge"] = v835,
			["base"] = v836.Backing.UIGradient,
			["art"] = v836.Equipment,
			["grade"] = v837.Grade,
			["rate"] = v837.Quality,
			["marker"] = v836.Marker,
			["level"] = v836.Level
		}
		v_u_838.hit = v_u_199(v_u_834, function()
			-- upvalues: (copy) v_u_838, (copy) v_u_834, (ref) v_u_42, (ref) v_u_398, (ref) v_u_74, (ref) v_u_13, (ref) v_u_49
			if not v_u_838.uid or (not v_u_834.Visible or v_u_42[v_u_838.i] ~= v_u_838.uid) then
				return
			end
			if v_u_838.down then
				if v_u_838.down == v_u_838.uid then
					local v839 = v_u_398.CanvasPosition.Y - v_u_838.y
					local v840 = math.abs(v839)
					local v841 = v_u_13(5 * v_u_74)
					if math.max(1, v841) < v840 then
						v_u_838.down = nil
					else
						v_u_838.down = nil
						v_u_49(v_u_838)
					end
				else
					v_u_838.down = nil
					return
				end
			else
				v_u_838.down = nil
				v_u_49(v_u_838)
				return
			end
		end)
		v_u_838.hit.InputBegan:Connect(function(p842)
			-- upvalues: (copy) v_u_838, (ref) v_u_398
			if p842.UserInputType == Enum.UserInputType.Touch or (p842.UserInputType == Enum.UserInputType.MouseButton1 or p842.KeyCode == Enum.KeyCode.ButtonA) then
				v_u_838.down = v_u_838.uid
				v_u_838.y = v_u_398.CanvasPosition.Y
			end
		end)
		return v_u_838
	end
	local v_u_844 = 0
	local v_u_845 = nil
	local function v_u_856(p846) -- name: highlight
		-- upvalues: (ref) v_u_38, (ref) v_u_39, (ref) v_u_37, (ref) v_u_845, (copy) v_u_74, (ref) v_u_13, (ref) v_u_11, (ref) v_u_12, (copy) v_u_83, (copy) v_u_130, (copy) v_u_34, (copy) v_u_85
		local v847 = ((not v_u_38 or v_u_39[p846.uid] ~= true) and true or false) and not v_u_38
		if v847 then
			v847 = p846.uid == v_u_37
		end
		if p846.marker.Visible ~= v847 then
			p846.marker.Visible = v847
		end
		if v847 and not v_u_38 then
			v_u_845 = p846
		end
		if p846.sale then
			p846.sale.Visible = v_u_38 and v847
		end
		if v_u_38 and (v847 and not p846.sale) then
			local v848 = p846.edge.Inside
			local v849 = v848.Size.X.Offset
			local v850 = v_u_13(25 * v_u_74)
			local v851 = math.max(1, v850)
			local v852 = v_u_13((v848.Size.Y.Offset - v851) * 0.5)
			local v853 = v849 - 2
			local v854 = v_u_11("9C264F")
			local v855 = Instance.new("Frame")
			v855.Name = "SalvageMark"
			v855.BorderSizePixel = 0
			v855.Active = false
			v855.Selectable = false
			v855.AnchorPoint = Vector2.zero
			v855.Position = v_u_12(1, (v_u_13(v852)))
			v855.Size = v_u_12(v_u_13(v853), (v_u_13(v851)))
			v855.ZIndex = 15
			v855.BackgroundColor3 = v854 or v_u_83
			v855.BackgroundTransparency = v854 and 0 or 1
			v855.Parent = v848
			p846.sale = v855
			v_u_130(p846.sale, "Sell", v_u_34 and "\224\184\130\224\184\178\224\184\162" or "SELL", 0, 0, v849 - 2, v851, 17, v_u_85)
		end
	end
	local function _(p857)
		-- upvalues: (ref) v_u_38, (ref) v_u_32, (copy) v_u_43, (ref) v_u_2, (copy) p_u_20, (ref) v_u_39, (ref) v_u_4, (ref) v_u_37, (ref) v_u_845, (copy) v_u_856, (ref) v_u_751
		local v858 = p857.uid
		if v_u_38 then
			local v859 = v_u_32.gear[v858]
			local v860, v861
			if v859 then
				if v859.locked then
					v860 = false
					v861 = "GEAR IS LOCKED"
				elseif v_u_43[v858] or v_u_2.SavedWearer(v_u_32, v858) then
					v860 = false
					v861 = "UNEQUIP THIS GEAR FIRST"
				elseif v_u_32.reforgePending and v_u_32.reforgePending.uid == v858 then
					v860 = false
					v861 = "FINISH REFORGING FIRST"
				else
					v860 = true
					v861 = nil
				end
			else
				v860 = false
				v861 = "GEAR NOT FOUND"
			end
			if not v860 then
				p_u_20:Toast(v861, true)
				return
			end
			v_u_39[v858] = not v_u_39[v858] or nil
		else
			v_u_4.Open(p_u_20, "gear_" .. v858)
			if v_u_37 == v858 then
				return
			end
			if v_u_845 then
				v_u_845.marker.Visible = false
			end
			v_u_37 = v858
		end
		v_u_856(p857)
		v_u_751()
	end
	local v_u_862 = v_u_398
	local v_u_863 = v_u_751
	local v_u_864 = v_u_845
	local v_u_865 = {}
	local v_u_866 = {}
	for v867, v868 in pairs(v_u_248) do
		v_u_865[v867] = v_u_11(v868)
	end
	local function v_u_875(p869) -- name: describe
		-- upvalues: (copy) v_u_866, (ref) v_u_2, (ref) v_u_11, (copy) v_u_247
		local v870 = v_u_866[p869.id]
		if v870 then
			return v870
		end
		local v871 = v_u_2.GearTier(p869).name
		local v872 = v_u_11(v_u_247[v871] or "8EABC7")
		local v873 = p869.raidDifficulty and (p869.raidDifficulty == 1 and 1 or (p869.raidDifficulty == 3 and 2 or 3)) or 0
		local v874 = {
			["tint"] = v872,
			["tier"] = v871,
			["pips"] = v873
		}
		if v873 > 0 then
			v874.rune = v_u_11(({
				["shadow"] = "FF8237",
				["regressor"] = "FF4778",
				["twin"] = "ED78FF"
			})[v_u_2.RaidGearBoss[p869.id]] or "FFA151")
		end
		v_u_866[p869.id] = v874
		return v874
	end
	local v876 = v_u_13(14 * v_u_74)
	local v_u_877 = math.max(1, v876)
	local v878 = v_u_13(33 * v_u_74)
	local v_u_879 = -math.max(1, v878)
	local v880 = v_u_13(10 * v_u_74)
	local v_u_881 = math.max(1, v880)
	local v_u_882 = {}
	local v_u_883 = {}
	local function v_u_963(p884, p885, p886, p887) -- name: bind
		-- upvalues: (copy) v_u_42, (ref) v_u_844, (ref) v_u_864, (copy) p_u_20, (ref) v_u_32, (ref) v_u_2, (copy) v_u_43, (copy) v_u_875, (copy) v_u_882, (ref) v_u_12, (copy) v_u_77, (ref) v_u_13, (copy) v_u_74, (copy) v_u_883, (copy) v_u_272, (copy) v_u_451, (ref) v_u_19, (copy) v_u_832, (copy) v_u_865, (copy) v_u_85, (copy) v_u_856, (ref) v_u_4, (copy) v_u_877, (copy) v_u_879, (copy) v_u_881, (copy) v_u_83, (copy) v_u_313, (ref) v_u_3, (copy) v_u_66, (copy) v_u_88
		local v888 = v_u_42[p885]
		if p884.i == p885 and (p884.uid == v888 and p884.rev == v_u_844) then
			return
		else
			if v_u_864 == p884 then
				v_u_864 = nil
			end
			p884.rev = v_u_844
			p884.i = p885
			p884.uid = v888
			local v889 = p884.inside
			if v888 then
				if not p884.shell.Visible then
					p884.shell.Visible = true
					p884.hit.Selectable = true
				end
				local v890 = v_u_32.gear[v888]
				local v891 = v_u_2.GearById[v890.def]
				local v892 = v_u_43[v888]
				local v893 = v_u_875(v891)
				local v894 = v893.tint
				local v895 = v893.tier
				if not v_u_882[p885] then
					v_u_882[p885] = v_u_12(v_u_13(p886 * 138 * v_u_77), (v_u_13(p887 * 122 * v_u_74)))
				end
				p884.shell.Position = v_u_882[p885]
				local v896 = v_u_883[v888]
				if not v896 then
					v896 = {
						["name"] = "GearItem_" .. v888,
						["loot"] = "gear_" .. v888
					}
					v_u_883[v888] = v896
				end
				p884.shell.Name = v896.name
				p884.hit.Name = v896.name
				p884.shell:SetAttribute("GearIndex", p885)
				if p884.tier ~= v895 then
					v_u_272(p884.edge, v894, v891.r)
					v_u_451(p884.base, v894)
					p884.tier = v895
				end
				if p884.def ~= v891.id then
					p884.def = v891.id
					p884.shell:SetAttribute("GearId", v891.id)
					local v897 = v_u_19(v891, v_u_832)
					local v898 = p884.image
					if not v898 or v898[1] ~= v897[1] then
						p884.art.Image = v897[1]
					end
					if not v898 or v898[2] ~= v897[2] then
						p884.art.ImageRectOffset = v897[2]
					end
					if not v898 or v898[3] ~= v897[3] then
						p884.art.ImageRectSize = v897[3]
					end
					if not v898 or v898[4] ~= v897[4] then
						p884.art.ScaleType = v897[4]
					end
					if not v898 or v898[5] ~= v897[5] then
						p884.art.ImageColor3 = v897[5]
					end
					p884.image = v897
				end
				local v899 = v_u_2.Grade(v890.q)
				if p884.gradeValue ~= v899 then
					p884.gradeValue = v899
					p884.grade.Text = v899
					p884.grade.TextColor3 = v_u_865[v899] or v_u_85
				end
				local v900 = v890.q * 100
				local v901 = math.floor(v900)
				if p884.percent ~= v901 then
					p884.percent = v901
					p884.rate.Text = v901 .. "%"
				end
				if p884.upgrade ~= v890.level then
					p884.upgrade = v890.level
					p884.level.Text = v890.level > 0 and ("+" .. v890.level or "") or ""
				end
				v_u_856(p884)
				v_u_4.BindRecycled(p_u_20, v889, v896.loot, v_u_877, v_u_879, v_u_881)
				if v890.locked == true and not p884.lock then
					local v902 = p884.edge.Inside
					local v903 = v_u_13(3 * v_u_74)
					local v904 = math.max(1, v903)
					local v905 = v_u_13(3 * v_u_74)
					local v906 = math.max(1, v905)
					local v907 = v_u_13(21 * v_u_74)
					local v908 = math.max(1, v907)
					local v909 = v_u_13(21 * v_u_74)
					local v910 = math.max(1, v909)
					local v911 = Instance.new("Frame")
					v911.Name = "Lock"
					v911.BorderSizePixel = 0
					v911.Active = false
					v911.Selectable = false
					v911.AnchorPoint = Vector2.zero
					v911.Position = v_u_12(v_u_13(v904), (v_u_13(v906)))
					v911.Size = v_u_12(v_u_13(v908), (v_u_13(v910)))
					v911.ZIndex = 10
					v911.BackgroundColor3 = v_u_83
					v911.BackgroundTransparency = 1
					v911.Parent = v902
					p884.lock = v911
					local v912 = v_u_313
					local v913 = p884.lock
					local v914 = v_u_13(19 * v_u_74)
					v912(v913, 0, 0, (math.max(1, v914)))
				end
				if p884.lock then
					local v915 = v890.locked == true
					if p884.lock.Visible ~= v915 then
						p884.lock.Visible = v915
					end
					if v915 then
						local v916 = p884.lock
						local v917 = v_u_12
						local v918 = v_u_13(3 * v_u_74)
						local v919 = math.max(1, v918)
						local v920 = v_u_13((v892 and 31 or 3) * v_u_74)
						v916.Position = v917(v919, (math.max(1, v920)))
					end
				end
				if v892 ~= nil and not p884.wear then
					local v921 = p884.edge.Inside
					local v922 = v_u_13(3 * v_u_74)
					local v923 = math.max(1, v922)
					local v924 = v_u_13(3 * v_u_74)
					local v925 = math.max(1, v924)
					local v926 = v_u_13(25 * v_u_74)
					local v927 = math.max(1, v926)
					local v928 = v_u_13(25 * v_u_74)
					local v929 = math.max(1, v928)
					local v930 = v_u_83
					local v931 = Instance.new("Frame")
					v931.Name = "Worn"
					v931.BorderSizePixel = 0
					v931.Active = false
					v931.Selectable = false
					v931.AnchorPoint = Vector2.zero
					v931.Position = v_u_12(v_u_13(v923), (v_u_13(v925)))
					v931.Size = v_u_12(v_u_13(v927), (v_u_13(v929)))
					v931.ZIndex = 10
					v931.BackgroundColor3 = v930 or v_u_83
					v931.BackgroundTransparency = v930 and 0 or 1
					v931.Parent = v921
					p884.wear = v931
					p884.wear.ClipsDescendants = true
					local v932 = v_u_3.Portrait
					local v933 = p884.wear
					local v934 = v_u_13(25 * v_u_74)
					p884.portrait = v932(v933, "artisan", 1, 1, math.max(1, v934) - 2, false, 0.62)
				end
				if p884.wear then
					local v935 = v892 ~= nil
					if p884.wear.Visible ~= v935 then
						p884.wear.Visible = v935
					end
					if v935 and (p884.owner ~= v892 or p884.awake ~= v_u_32.heroes[v892].awake) then
						p884.owner = v892
						p884.awake = v_u_32.heroes[v892].awake
						v_u_3.UpdatePortrait(p884.portrait, v892, p884.awake)
					end
				end
				if p884.raidN == v893.pips and p884.raidTint == v893.rune then
					return
				else
					local v936 = v893.pips
					p884.raidN = v936
					p884.raidTint = v893.rune
					if v936 > 0 and not p884.pips then
						local v937 = p884.edge.Inside
						local v938 = v_u_13(4 * v_u_74)
						local v939 = math.max(1, v938)
						local v940 = p884.edge.Inside.Size.Y.Offset
						local v941 = v_u_13((v_u_66 and 26 or 24) * v_u_74)
						local v942 = math.max(1, v941)
						local v943 = v940 - math.max(12, v942)
						local v944 = v_u_13(7 * v_u_74)
						local v945 = v943 - math.max(1, v944)
						local v946 = v_u_13(22 * v_u_74)
						local v947 = math.max(1, v946)
						local v948 = v_u_13(4 * v_u_74)
						local v949 = math.max(1, v948)
						local v950 = Instance.new("Frame")
						v950.Name = "RaidSeal"
						v950.BorderSizePixel = 0
						v950.Active = false
						v950.Selectable = false
						v950.AnchorPoint = Vector2.zero
						v950.Position = v_u_12(v_u_13(v939), (v_u_13(v945)))
						v950.Size = v_u_12(v_u_13(v947), (v_u_13(v949)))
						v950.ZIndex = 7
						v950.BackgroundColor3 = v_u_83
						v950.BackgroundTransparency = 1
						v950.Parent = v937
						p884.pips = {}
						for v951 = 1, 3 do
							local v952 = p884.pips
							local v953 = v_u_13(7 * v_u_74)
							local v954 = math.max(1, v953) * (v951 - 1)
							local v955 = v_u_13(5 * v_u_74)
							local v956 = math.max(1, v955)
							local v957 = v_u_13(4 * v_u_74)
							local v958 = math.max(1, v957)
							local v959 = v_u_88
							local v960 = Instance.new("Frame")
							v960.Name = "Rune"
							v960.BorderSizePixel = 0
							v960.Active = false
							v960.Selectable = false
							v960.AnchorPoint = Vector2.zero
							v960.Position = v_u_12(v_u_13(v954), 0)
							v960.Size = v_u_12(v_u_13(v956), (v_u_13(v958)))
							v960.ZIndex = 8
							v960.BackgroundColor3 = v959 or v_u_83
							v960.BackgroundTransparency = v959 and 0 or 1
							v960.Parent = v950
							v952[v951] = v960
						end
					end
					if p884.pips then
						for v961, v962 in ipairs(p884.pips) do
							v962.Visible = v961 <= v936
							if v936 <= 0 then
								continue
							end
							v962.BackgroundColor3 = v893.rune
						end
					end
				end
			else
				if p884.shell.Visible then
					p884.shell.Visible = false
					p884.hit.Selectable = false
					p884.shell.Name = "Unused"
					p884.hit.Name = "Inactive"
					if p_u_20.lootTargets then
						p_u_20.lootTargets[v889] = nil
					end
				end
				return
			end
		end
	end
	local v_u_964 = -1
	local v_u_965 = 0
	local v_u_966 = false
	local v_u_967 = nil
	local v_u_968 = v_u_34 and 3 or 4
	local function v_u_994(p969, p970, p971)
		-- upvalues: (copy) p_u_20, (copy) v_u_53, (ref) v_u_862, (copy) v_u_74, (ref) v_u_965, (ref) v_u_966, (ref) v_u_967, (ref) v_u_964, (copy) v_u_968, (copy) v_u_752, (copy) v_u_42, (ref) v_u_844, (copy) v_u_843, (copy) v_u_963, (copy) v_u_856
		local v972
		if p_u_20.overlay == v_u_53 then
			v972 = v_u_53.Parent ~= nil
		else
			v972 = false
		end
		if v972 then
			local v973 = (v_u_862.CanvasPosition.Y + 0.51) / (v_u_74 * 122)
			local v974 = math.floor(v973)
			local v975 = v_u_965 - 4
			local v976 = math.max(0, v975)
			local v977 = math.clamp(v974, 0, v976)
			if v_u_966 and (not p970 and (not p969 and v977 == v_u_967)) then
				return
			elseif v977 ~= v_u_964 or p969 then
				local v978 = v977 + 4
				local v979
				if p970 then
					local v980 = p970 / 7
					v979 = v977 + math.floor(v980)
					local v981 = p970 + v_u_968 - 1
					local v982 = math.min(34, v981) / 7
					v978 = v977 + math.floor(v982)
					if p970 + v_u_968 >= 35 then
						v_u_964 = v977
						v_u_966 = false
					end
				else
					if v_u_964 >= 0 and not p969 then
						if v_u_964 < v977 then
							local v983 = v_u_964 + 5
							v979 = math.max(v977, v983)
						else
							local v984 = v_u_964 - 1
							v978 = math.min(v978, v984)
							v979 = v977
						end
					else
						v979 = v977
					end
					v_u_964 = v977
					v_u_966 = false
				end
				debug.profilebegin("Gear549.Scroll")
				for v985 = v979, v978 do
					local v986
					if p970 then
						local v987 = p970 - (v985 - v977) * 7
						v986 = math.max(0, v987) or 0
					else
						v986 = 0
					end
					local v988
					if p970 then
						local v989 = p970 + v_u_968 - 1 - (v985 - v977) * 7
						v988 = math.min(6, v989) or 6
					else
						v988 = 6
					end
					for v990 = v986, v988 do
						local v991 = v985 % 5 * 7 + v990 + 1
						local v992 = v985 * 7 + v990 + 1
						if p971 then
							local v993 = v_u_752[v991]
							if not v993 and v_u_42[v992] or v993 and (v993.rev ~= v_u_844 or (v993.i ~= v992 or v993.uid ~= v_u_42[v992])) then
								if p971 <= 0 then
									v_u_964 = -1
									debug.profileend()
									return true
								end
								p971 = p971 - (v993 and 1 or 2)
							end
						end
						if v_u_42[v992] and not v_u_752[v991] then
							v_u_752[v991] = v_u_843(v991)
						end
						if not v_u_752[v991] then
							continue
						end
						v_u_963(v_u_752[v991], v992, v990, v985)
						if not v_u_752[v991].shell.Parent then
							v_u_752[v991].shell.Parent = v_u_862
						end
						if not (p969 and v_u_752[v991].uid) then
							continue
						end
						v_u_856(v_u_752[v991])
					end
				end
				debug.profileend()
			end
		else
			return
		end
	end
	local v_u_995 = false
	local v_u_996 = false
	v_u_862:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
		-- upvalues: (ref) v_u_995, (ref) v_u_996, (copy) p_u_20, (copy) v_u_53, (ref) v_u_10, (ref) v_u_994
		if not (v_u_995 or v_u_996) then
			local v997
			if p_u_20.overlay == v_u_53 then
				v997 = v_u_53.Parent ~= nil
			else
				v997 = false
			end
			if v997 then
				v_u_996 = true
				task.spawn(function()
					-- upvalues: (ref) v_u_10, (ref) p_u_20, (ref) v_u_53, (ref) v_u_994, (ref) v_u_996
					v_u_10.Heartbeat:Wait()
					local v998
					if p_u_20.overlay == v_u_53 then
						v998 = v_u_53.Parent ~= nil
					else
						v998 = false
					end
					if v998 then
						if v_u_994(false, nil, 7) then
							continue
						end
						v_u_996 = false
					end
				end)
				return
			end
		end
	end)
	local function v_u_1019(p999, p1000) -- name: repopulate
		-- upvalues: (ref) v_u_995, (ref) v_u_844, (ref) v_u_964, (ref) v_u_864, (ref) v_u_966, (ref) v_u_965, (copy) v_u_42, (copy) v_u_74, (ref) v_u_13, (copy) v_u_45, (ref) v_u_37, (ref) v_u_862, (ref) v_u_12, (ref) v_u_967, (ref) v_u_10, (copy) p_u_20, (copy) v_u_53, (ref) v_u_994, (copy) v_u_455, (ref) v_u_863, (copy) v_u_968
		v_u_995 = true
		v_u_844 = v_u_844 + 1
		v_u_964 = -1
		v_u_864 = nil
		v_u_966 = false
		local v1001 = #v_u_42 / 7
		v_u_965 = math.ceil(v1001)
		local v1002 = v_u_965 == 0 and 0 or v_u_13((v_u_965 - 1) * 122 * v_u_74) + v_u_13(114 * v_u_74)
		if not v_u_45[v_u_37] then
			v_u_37 = v_u_42[1]
		end
		local v1003 = ((v_u_45[v_u_37] or 1) - 1) / 7
		local v1004 = p999 or v_u_13((math.floor(v1003) - 1) * 122 * v_u_74)
		v_u_862.CanvasSize = v_u_12(0, v1002)
		local v1005 = v_u_862
		local v1006 = Vector2.new
		local v1007 = v_u_13(v1004)
		local v1008 = v1002 - v_u_862.Size.Y.Offset
		local v1009 = math.max(0, v1008)
		v1005.CanvasPosition = v1006(0, (math.clamp(v1007, 0, v1009)))
		v_u_995 = false
		if p1000 then
			local v1010 = (v_u_862.CanvasPosition.Y + 0.51) / (v_u_74 * 122)
			local v1011 = math.floor(v1010)
			local v1012 = v_u_965 - 4
			local v1013 = math.max(0, v1012)
			v_u_967 = math.clamp(v1011, 0, v1013)
			v_u_966 = true
			local v_u_1014 = v_u_844
			task.defer(function()
				-- upvalues: (ref) v_u_10, (ref) p_u_20, (ref) v_u_53, (ref) v_u_844, (copy) v_u_1014, (ref) v_u_966, (ref) v_u_994, (ref) v_u_455, (ref) v_u_863, (ref) v_u_968
				v_u_10.RenderStepped:Wait()
				v_u_10.Heartbeat:Wait()
				local v1015
				if p_u_20.overlay == v_u_53 then
					v1015 = v_u_53.Parent ~= nil
				else
					v1015 = false
				end
				if not v1015 or v_u_844 ~= v_u_1014 then
					return
				end
				if v_u_966 then
					v_u_994(false, 0)
				end
				v_u_10.Heartbeat:Wait()
				local v1016
				if p_u_20.overlay == v_u_53 then
					v1016 = v_u_53.Parent ~= nil
				else
					v1016 = false
				end
				if not v1016 or v_u_844 ~= v_u_1014 then
					return
				end
				if #v_u_455:GetChildren() == 0 then
					v_u_863()
				end
				for v1017 = v_u_968, 34, v_u_968 do
					v_u_10.Heartbeat:Wait()
					local v1018
					if p_u_20.overlay == v_u_53 then
						v1018 = v_u_53.Parent ~= nil
					else
						v1018 = false
					end
					if not v1018 or (not v_u_966 or v_u_844 ~= v_u_1014) then
						break
					end
					v_u_994(false, v1017)
				end
			end)
		else
			v_u_994()
			v_u_863()
		end
	end
	local v_u_1020 = {}
	local v_u_1021 = {}
	local function v_u_1028(p1022, p1023) -- name: compare
		-- upvalues: (ref) v_u_32, (copy) p_u_20, (copy) v_u_1020
		local v1024 = v_u_32.gear[p1022]
		local v1025 = v_u_32.gear[p1023]
		if p_u_20.gearSort == 3 and v1024.level ~= v1025.level then
			return v1024.level > v1025.level
		elseif p_u_20.gearSort == 2 and v1024.q ~= v1025.q then
			return v1024.q > v1025.q
		else
			local v1026 = v_u_1020[v1024.def]
			local v1027 = v_u_1020[v1025.def]
			if v1026 == v1027 then
				if v1024.q == v1025.q then
					return p1022 < p1023
				else
					return v1024.q > v1025.q
				end
			else
				return v1027 < v1026
			end
		end
	end
	local function v_u_1048(p1029, p1030)
		-- upvalues: (copy) v_u_42, (copy) v_u_45, (copy) v_u_883, (ref) v_u_55, (copy) p_u_20, (ref) v_u_41, (ref) v_u_32, (ref) v_u_2, (copy) v_u_43, (copy) v_u_1020, (copy) v_u_1021, (copy) v_u_34, (copy) v_u_57, (copy) v_u_56, (copy) v_u_53, (ref) v_u_18, (ref) v_u_8, (copy) v_u_1028, (copy) v_u_1019
		local v1031 = v_u_42
		table.clear(v1031)
		local v1032 = v_u_45
		table.clear(v1032)
		local v1033 = v_u_883
		table.clear(v1033)
		v_u_55 = p_u_20.gearFilter .. "/" .. p_u_20.gearSort
		local v1034 = v_u_41:match("^%s*(.-)%s*$")
		local v1035 = {}
		for v1036, v1037 in pairs(v_u_32.gear) do
			local v1038 = v_u_2.GearById[v1037.def]
			local v1039 = v_u_43[v1036]
			if not v1038 or p_u_20.gearFilter ~= 1 and (p_u_20.gearFilter ~= 2 or v1039) and (p_u_20.gearFilter ~= 3 or not v1039) then
				continue
			end
			if not v_u_1020[v1037.def] then
				v_u_1020[v1037.def] = v_u_2.GearOrder(v1038)
			end
			if v1034 ~= "" and v1035[v1037.def] == nil then
				if not v_u_1021[v1037.def] then
					local v1040 = v_u_1021
					local v1041 = v1037.def
					local v1042 = v1038.name
					if v_u_34 then
						if v_u_57[v1042] == nil then
							local v1043 = require(script.Parent.UD1Locale).th(v1042)
							local v1044 = v_u_57
							if v1043 == v1042 or not v1043 then
								v1043 = v_u_56:Translate(v_u_53, v1042)
							end
							v1044[v1042] = v1043
						end
						v1042 = v_u_57[v1042]
					end
					v1040[v1041] = v1042 .. " " .. v_u_2.GearTier(v1038).name .. " " .. (v_u_18[v_u_2.GearTier(v1038).name] or "") .. " " .. (v1038.passive or "") .. " " .. (v1038.passiveTH or "") .. " " .. (v1038.ability or "") .. " " .. (v1038.abilityTH or "")
				end
				v1035[v1037.def] = v1038.ud1Gear and v1034:upper() == "UD1" and true or v_u_8.Matches(v1038.name, v1034, v_u_1021[v1037.def])
			end
			if v1034 ~= "" and not v1035[v1037.def] then
				continue
			end
			local v1045 = v_u_42
			table.insert(v1045, v1036)
		end
		table.sort(v_u_42, v_u_1028)
		for v1046, v1047 in ipairs(v_u_42) do
			v_u_45[v1047] = v1046
		end
		v_u_1019(p1029, p1030)
	end
	local function v_u_1055() -- name: indexWearers
		-- upvalues: (copy) v_u_43, (copy) v_u_44, (ref) v_u_32
		local v1049 = v_u_43
		table.clear(v1049)
		local v1050 = v_u_44
		table.clear(v1050)
		for v1051, v1052 in pairs(v_u_32.heroes) do
			for v1053, v1054 in pairs(v1052.gear or {}) do
				if not v1054 or v1054 == "" then
					continue
				end
				v_u_43[v1054] = v1051
				v_u_44[v1054] = v1053
			end
		end
	end
	local function v_u_1057()
		-- upvalues: (copy) p_u_20, (copy) v_u_53, (ref) v_u_32, (ref) v_u_2, (copy) v_u_33, (copy) p_u_21, (copy) p_u_22, (copy) v_u_1055, (ref) v_u_446, (ref) v_u_1048, (ref) v_u_862
		local v1056
		if p_u_20.overlay == v_u_53 then
			v1056 = v_u_53.Parent ~= nil
		else
			v1056 = false
		end
		if v1056 then
			v_u_32 = v_u_2.PresetView(p_u_20.p, v_u_33)
			if v_u_32.teamSlot == v_u_33 then
				v_u_1055()
				v_u_446()
				v_u_1048(v_u_862.CanvasPosition.Y)
			else
				p_u_20:Gear(p_u_21, p_u_22)
			end
		else
			return
		end
	end
	local v_u_1058 = 0
	v_u_367:GetPropertyChangedSignal("Text"):Connect(function()
		-- upvalues: (ref) v_u_38, (copy) p_u_20, (copy) v_u_53, (ref) v_u_1058, (ref) v_u_41, (copy) v_u_367, (ref) v_u_1048
		if not v_u_38 then
			local v1059
			if p_u_20.overlay == v_u_53 then
				v1059 = v_u_53.Parent ~= nil
			else
				v1059 = false
			end
			if v1059 then
				v_u_1058 = v_u_1058 + 1
				local v_u_1060 = v_u_1058
				v_u_41 = v_u_367.Text
				task.delay(0.095, function()
					-- upvalues: (ref) p_u_20, (ref) v_u_53, (ref) v_u_1058, (copy) v_u_1060, (ref) v_u_38, (ref) v_u_1048
					local v1061
					if p_u_20.overlay == v_u_53 then
						v1061 = v_u_53.Parent ~= nil
					else
						v1061 = false
					end
					if v1061 and (v_u_1058 == v_u_1060 and not v_u_38) then
						v_u_1048(0)
					end
				end)
				return
			end
		end
	end)
	local v_u_1062, v_u_1063 = v_u_2.GearCounts(v_u_32)
	local function v_u_1067() -- name: refreshLoot
		-- upvalues: (copy) p_u_20, (copy) v_u_53, (ref) v_u_2, (ref) v_u_1062, (ref) v_u_1063, (ref) v_u_1057, (ref) v_u_446
		local v1064
		if p_u_20.overlay == v_u_53 then
			v1064 = v_u_53.Parent ~= nil
		else
			v1064 = false
		end
		if v1064 then
			local v1065, v1066 = v_u_2.GearCounts(p_u_20.p)
			if v1065 == v_u_1062 and v1066 == v_u_1063 then
				v_u_446()
			else
				v_u_1062 = v1065
				v_u_1063 = v1066
				v_u_1057()
			end
		else
			return
		end
	end
	p_u_20.refreshLoot = v_u_1067
	v_u_1055()
	v_u_446()
	local v1068 = v_u_1048
	if p_u_27 and p_u_27.row then
		p24 = p_u_27.row * 122 * v_u_74 or p24
	end
	v1068(p24, true)
	if v30 then
		v_u_53:SetAttribute("KeepAlive", true)
		local v_u_1069 = p_u_20.gearReturn
		p_u_20.gearCache = {
			["overlay"] = v_u_53,
			["show"] = function() -- name: show
				-- upvalues: (copy) v_u_53, (ref) v_u_38, (copy) v_u_28, (copy) v_u_34, (copy) v_u_35, (copy) p_u_20, (copy) v_u_1069, (ref) v_u_55, (ref) v_u_2, (copy) v_u_33, (copy) v_u_182, (copy) v_u_1067, (ref) v_u_54, (ref) v_u_3, (ref) v_u_37, (ref) v_u_1062, (ref) v_u_1063, (ref) v_u_1057
				if v_u_53.Parent == nil or (v_u_38 or (v_u_28:GetAttribute("ThaiText") ~= v_u_34 or (v_u_28.AbsoluteSize ~= v_u_35 or p_u_20.gearReturn ~= v_u_1069))) then
					return false
				end
				if v_u_55 ~= p_u_20.gearFilter .. "/" .. p_u_20.gearSort or v_u_2.PresetView(p_u_20.p, p_u_20.inspectTeamSlot).teamSlot ~= v_u_33 then
					return false
				end
				p_u_20:Close(true)
				if p_u_20.closeSlide and p_u_20.closeSlide.Instance == v_u_53 then
					p_u_20.closeSlide:Cancel()
				end
				p_u_20.overlay = v_u_53
				p_u_20.modalPage = "gear"
				p_u_20.nativeReflow = v_u_182
				p_u_20.refreshLoot = v_u_1067
				v_u_53.Name = "ModalOverlay"
				v_u_53.Position = UDim2.new()
				v_u_53.Interactable = true
				v_u_53.Active = true
				v_u_53.Visible = true
				if not v_u_54 then
					v_u_3.CoverBattle(p_u_20, v_u_53)
					v_u_54 = p_u_20.battleCover == v_u_53
				end
				if p_u_20.audio then
					p_u_20.audio:Play("open")
				end
				if p_u_20.selectedGear and p_u_20.p.gear[p_u_20.selectedGear] then
					v_u_37 = p_u_20.selectedGear
				end
				local v1070, v1071 = v_u_2.GearCounts(p_u_20.p)
				v_u_1062 = v1070
				v_u_1063 = v1071
				v_u_1057()
				return true
			end
		}
	end
end
return v_u_14
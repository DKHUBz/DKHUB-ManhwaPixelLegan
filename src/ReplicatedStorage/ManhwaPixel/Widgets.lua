-- Path : ReplicatedStorage.ManhwaPixel.Widgets
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = game:GetService("TweenService")
local v_u_3 = require(script.Parent.SpriteCrops)
local v_u_4 = require(script.Parent.SpriteAtlas)
local v_u_5 = game:GetService("ContentProvider")
local v_u_6 = {}
local v_u_7 = require(script.Parent.RoseArt)
local v_u_8 = require(script.Parent.HunterDuoArt)
local function v_u_12(p9, p10) -- name: still
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_4, (copy) v_u_1, (copy) v_u_6
	local v11 = v_u_8.stills[p9] or (v_u_7.stills[p9] or v_u_4.frames[p9])
	if v11 then
		v11 = v11[p10]
	end
	if v11 and (v11.source == v_u_1.Assets[p9] and (not v_u_6[v11.id] or v_u_6[v11.id] < os.clock())) then
		return v11
	end
end
local v_u_13 = require(script.Parent.PortraitFrames)
local v_u_14 = require(script.Parent.BadgeCrops)
local v_u_15 = require(script.Parent.StatusCrops)
local v_u_16 = require(script.Parent.StatCrops)
local v_u_17 = require(script.Parent.FoodCrops)
local v_u_18 = require(script.Parent.MenuPalette)
local v_u_19 = require(script.Parent.RarityDepth)
local v_u_20 = {}
local v_u_21 = require(script.Parent.DivineView)
v_u_20.DivineView = v_u_21
v_u_20.Still = v_u_12
v_u_20.Actions = {}
v_u_20.C = {
	["bg"] = Color3.fromHex("081223"),
	["panel"] = Color3.fromHex("1d2b49"),
	["line"] = Color3.fromHex("4d719e"),
	["cyan"] = Color3.fromHex("22d1ef"),
	["silver"] = Color3.fromHex("fff9ec"),
	["purple"] = Color3.fromHex("9753e0"),
	["green"] = Color3.fromHex("35c46d"),
	["red"] = Color3.fromHex("e94765"),
	["muted"] = Color3.fromHex("dae9f5"),
	["gold"] = Color3.fromHex("ffd044"),
	["orange"] = Color3.fromHex("f68a27"),
	["pink"] = Color3.fromHex("ed48b2"),
	["blue"] = Color3.fromHex("327ed7")
}
local v_u_22 = {
	[v_u_1.UncommonTier.color:gsub("^#", ""):lower()] = 1
}
for v23, v24 in ipairs(v_u_1.GearRarity or {}) do
	v_u_22[v24.color:gsub("^#", ""):lower()] = v23
end
for v25, v26 in ipairs(v_u_1.Rarity or {}) do
	v_u_22[v26.color:gsub("^#", ""):lower()] = v25
end
function v_u_20.MenuTheme(p27, p28) -- name: MenuTheme
	-- upvalues: (copy) v_u_18
	local v29, v30 = v_u_18.For(p28)
	p27:SetAttribute("MenuAccentHex", v29)
	p27:SetAttribute("MenuFillHex", v30)
end
function v_u_20.MenuColor(p31, p32) -- name: MenuColor
	-- upvalues: (copy) v_u_20
	if p32 ~= v_u_20.C.purple and p32 ~= v_u_20.C.line then
		return p32
	end
	while p31 do
		local v33 = p31:GetAttribute("MenuAccentHex")
		if v33 then
			local v34 = Color3.fromHex(v33)
			if p32 == v_u_20.C.line then
				v34 = v34:Lerp(v_u_20.C.bg, 0.55) or v34
			end
			return v34
		end
		p31 = p31.Parent
	end
	return p32
end
function v_u_20.Frame(p35, p36, p37, p38, p39, p40, p41) -- name: Frame
	-- upvalues: (copy) v_u_20
	local v42 = Instance.new("Frame")
	v42.Name = p36
	v42.BorderSizePixel = 0
	v42.BackgroundColor3 = p41 or v_u_20.C.panel
	v42.Position = UDim2.fromOffset(p37, p38)
	v42.Size = UDim2.fromOffset(p39, p40)
	v42.ZIndex = p35.ZIndex + 1
	v42.Parent = p35
	return v42
end
local v_u_43 = {
	["Modal"] = true,
	["Wave"] = true,
	["Level"] = true,
	["Currencies"] = true,
	["Pause"] = true,
	["Speed"] = true,
	["Auto"] = true,
	["Summon"] = true,
	["Portrait"] = true,
	["HunterPortrait"] = true
}
local v_u_44 = {
	["TitleRibbon"] = true,
	["DockedPanel"] = true,
	["MobileLevel"] = true,
	["MobileWave"] = true,
	["MobileCash"] = true,
	["SkillCutin"] = true,
	["HunterAbilityDetails"] = true,
	["HunterPassive"] = true,
	["MobilePortrait"] = true
}
local function v_u_51(p45) -- name: physicalPixel
	local v46 = p45.Size.X.Offset
	local v47 = v46 > 0 and p45.AbsoluteSize.X / v46 or 1
	local v48 = v47 <= 0 and 1 or v47
	local v49 = 1 / v48 - 0.01
	local v50 = math.ceil(v49)
	return math.clamp(v50, 1, 6), v48
end
local v_u_52 = require(script.Parent.PixelWindowFrame)
local v_u_53 = {}
local v_u_54 = false
local function v_u_58() -- name: flush
	-- upvalues: (ref) v_u_53, (ref) v_u_54
	local v55 = v_u_53
	v_u_53 = {}
	v_u_54 = false
	for _, v56 in ipairs(v55) do
		if not v56[1].Parent then
			continue
		end
		v56[3] = v56[1].AbsoluteSize
	end
	for _, v57 in ipairs(v55) do
		v57[2](v57[3])
	end
end
function v_u_20.OnPixelSize(p_u_59, p_u_60) -- name: OnPixelSize
	-- upvalues: (ref) v_u_53, (ref) v_u_54, (copy) v_u_58
	local v_u_61 = nil
	local v_u_62 = nil
	local function v_u_64(p63) -- name: apply
		-- upvalues: (ref) v_u_62, (ref) v_u_61, (copy) p_u_59, (copy) p_u_60
		v_u_62 = false
		if p63 and (p63 ~= v_u_61 and p_u_59.Parent) then
			v_u_61 = p63
			p_u_60(p63)
		end
	end
	local function v66() -- name: enqueue
		-- upvalues: (ref) v_u_62, (ref) v_u_53, (copy) p_u_59, (copy) v_u_64, (ref) v_u_54, (ref) v_u_58
		if not v_u_62 then
			v_u_62 = true
			local v65 = { p_u_59, v_u_64 }
			v_u_53[#v_u_53 + 1] = v65
			if not v_u_54 then
				v_u_54 = true
				task.defer(v_u_58)
			end
		end
	end
	p_u_59:GetPropertyChangedSignal("AbsoluteSize"):Connect(v66)
	if not v_u_62 then
		v_u_62 = true
		v_u_53[#v_u_53 + 1] = { p_u_59, v_u_64 }
		if not v_u_54 then
			v_u_54 = true
			task.defer(v_u_58)
		end
	end
end
local function v_u_100(p_u_67, p_u_68, p_u_69, p_u_70, p71, p_u_72, p_u_73, p_u_74) -- name: menuEdges
	-- upvalues: (copy) v_u_20, (copy) v_u_19
	local v75 = v_u_20.Frame(p_u_67, "PixelBacking", 0, -4, 0, 0, Color3.fromHex("060C20"))
	v75.Size = UDim2.fromScale(1, 1)
	v75.ZIndex = p_u_68.ZIndex - 1
	v75.Active = false
	p71.Enabled = false
	local v_u_76 = p_u_73 and not p_u_67.Name:match("^OwnedHunter_")
	if v_u_76 then
		v_u_76 = not p_u_67.Name:match("^TeamPosition")
	end
	local v_u_77 = p_u_68.BackgroundColor3
	if v_u_76 then
		p_u_68.BackgroundColor3 = v_u_77:Lerp(Color3.fromHex("060C20"), 0.52)
		p_u_72.BackgroundColor3 = v_u_77:Lerp(Color3.fromHex("F7FBFF"), 0.26)
		p_u_72.Position = UDim2.fromOffset(0, 0)
		p_u_72.ZIndex = p_u_68.ZIndex
		p_u_72.Active = false
	else
		p_u_72.Visible = false
	end
	local function v99(p78) -- name: resize
		-- upvalues: (copy) p_u_67, (copy) p_u_74, (copy) p_u_68, (ref) v_u_19, (copy) p_u_73, (copy) v_u_77, (copy) p_u_69, (copy) v_u_76, (copy) p_u_72, (copy) p_u_70
		local v79 = p78.X
		local v80 = p78.Y
		if v79 < 2 or v80 < 2 then
			return
		else
			local v81 = p_u_67.Size.X.Offset
			local v82 = v79 / math.max(1, v81)
			local v83 = 2 * v82
			local v84 = math.round(v83)
			local v85 = math.max(1, v84)
			local v86 = (p_u_74 or p_u_68:GetAttribute("PaletteRarity")) and v_u_19.pixels(v82, v79 - v85 * 2, v80 - v85 * 2)
			if not v86 then
				local v87 = (p_u_73 and 4 or 3) * v82
				local v88 = math.round(v87)
				v86 = math.max(1, v88)
			end
			local v89 = (math.min(v79, v80) - v85 * 2 - 1) * 0.5
			local v90 = math.floor(v89)
			local v91 = math.min(v86, v90)
			if v91 >= 1 then
				local v92 = v85 / v79
				local v93 = v85 / v80
				if p_u_74 or p_u_68:GetAttribute("PaletteRarity") then
					v_u_19.weight(p_u_68, v91, p_u_68:GetAttribute("CatalogTint") or v_u_77)
					p_u_68:SetAttribute("Thickness", v91)
				end
				local v94 = v91 / (v79 - v85 * 2)
				local v95 = v91 / (v80 - v85 * 2)
				p_u_68.Position = UDim2.new(v92, 0, v93, -4)
				p_u_68.Size = UDim2.fromScale(1 - 2 * v92, 1 - 2 * v93)
				p_u_69.Position = UDim2.fromScale(v94, v95)
				p_u_69.Size = UDim2.fromScale(1 - 2 * v94, 1 - 2 * v95)
				if v_u_76 then
					p_u_72.Size = UDim2.fromScale(1 - v94, 1 - v95)
				end
				local v96 = 6 - (v85 + v91) / v82
				local v97 = math.round(v96)
				local v98 = math.max(0, v97)
				p_u_70:SetAttribute("RestInset", v98)
				p_u_70.Position = UDim2.fromOffset(v98, v98)
				p_u_70.Size = UDim2.new(1, -2 * v98, 1, -2 * v98)
			end
		end
	end
	v_u_20.OnPixelSize(p_u_67, v99)
end
local function v_u_134(p_u_101, p_u_102, p_u_103, p_u_104, p_u_105, p_u_106, p107) -- name: panelEdges
	-- upvalues: (copy) v_u_20, (copy) v_u_19
	local v_u_108 = false
	while p107 and p107:IsA("GuiObject") do
		if p107:IsA("ScrollingFrame") or p107.ClipsDescendants then
			v_u_108 = true
			break
		end
		p107 = p107.Parent
	end
	local v_u_109 = nil
	local v_u_110 = nil
	local function v133(p111) -- name: resize
		-- upvalues: (copy) p_u_101, (ref) v_u_108, (copy) p_u_105, (ref) v_u_110, (copy) p_u_102, (ref) v_u_109, (ref) v_u_20, (copy) p_u_104, (ref) v_u_19, (copy) p_u_103, (copy) p_u_106
		local v112 = p111.X
		local v113 = p_u_101.Size.X.Offset
		local v114 = v112 / math.max(1, v113)
		if v114 <= 0 then
			return
		else
			local v115 = 1 / v114 - 0.01
			local v116 = math.ceil(v115)
			local v117 = math.clamp(v116, 1, 6)
			local v118 = v_u_108 or v114 < 0.78
			local v119
			if v118 then
				local v120 = p_u_105.Thickness
				v119 = math.max(v117, v120) or 0
			else
				v119 = 0
			end
			if p_u_101.Name == "Modal" and v118 then
				local v121 = 1.5 / v114
				local v122 = math.ceil(v121)
				local v123 = math.min(6, v122)
				v119 = math.max(v119, v123)
			end
			if v_u_110 ~= v119 or p_u_102:GetAttribute("PaletteRarity") then
				v_u_110 = v119
				p_u_105.Enabled = not v118
				if v118 and not v_u_109 then
					v_u_109 = v_u_20.Frame(p_u_101, "PixelBacking", 0, -4, 0, 0, p_u_105.Color)
					v_u_109.Size = UDim2.fromScale(1, 1)
					v_u_109.ZIndex = p_u_102.ZIndex - 1
					v_u_109.Active = false
				end
				if v_u_109 then
					local v124 = v_u_109
					local v125
					if v118 then
						v125 = not p_u_101:FindFirstChild("MenuDepth546")
					else
						v125 = v118
					end
					v124.Visible = v125
				end
				local v126 = math.max(3, v117)
				if p_u_101.Name == "Modal" and v118 then
					v126 = math.max(3, v119)
				end
				local v127 = 6 - v119 - v126
				local v128 = math.max(0, v127)
				p_u_104:SetAttribute("RestInset", v128)
				p_u_102.Position = UDim2.fromOffset(v119, -4 + v119)
				p_u_102.Size = UDim2.new(1, -2 * v119, 1, -2 * v119)
				if p_u_102:GetAttribute("PaletteRarity") then
					local v129 = p111.X - 2 * v119 * v114
					local v130 = p111.Y - 2 * v119 * v114
					if v129 < 3 or v130 < 3 then
						return
					end
					local v131 = v_u_19.pixels(v114, v129, v130)
					v_u_19.weight(p_u_102, v131)
					p_u_102:SetAttribute("Thickness", v131)
					p_u_103.Position = UDim2.fromScale(v131 / v129, v131 / v130)
					p_u_103.Size = UDim2.fromScale(1 - 2 * v131 / v129, 1 - 2 * v131 / v130)
					local v132 = 6 - v119 - v131 / v114
					v128 = math.max(0, v132)
					p_u_104:SetAttribute("RestInset", v128)
				else
					p_u_103.Position = UDim2.fromOffset(v126, v126)
					p_u_103.Size = UDim2.new(1, -2 * v126, 1, -2 * v126)
				end
				p_u_104.Position = UDim2.fromOffset(v128, v128)
				p_u_104.Size = UDim2.new(1, -2 * v128, 1, -2 * v128)
				p_u_106.Visible = not v118
			end
		end
	end
	v_u_20.OnPixelSize(p_u_101, v133)
end
function v_u_20.Panel(p135, p136, p137, p138, p139, p140, p141, p142) -- name: Panel
	-- upvalues: (copy) v_u_20, (copy) v_u_22, (copy) v_u_43, (copy) v_u_44, (copy) v_u_100, (copy) v_u_134, (copy) v_u_52
	local v143 = v_u_20.C.panel
	local v144 = p135
	local v145 = false
	local v146 = false
	while p135 do
		v145 = p135.Name == "ModalOverlay" and true or v145
		local v147 = p135:GetAttribute("MenuAccentHex")
		if v147 then
			v145 = true
			v146 = p135:GetAttribute("ReferenceTitle") == "RAID BOSS"
			if p141 == nil or p141 == v_u_20.C.line then
				p141 = Color3.fromHex(v147)
			end
			v143 = Color3.fromHex(p135:GetAttribute("MenuFillHex"))
			break
		end
		p135 = p135.Parent
	end
	local v148 = Instance.new("Frame")
	v148.Name = p136
	v148.Position = UDim2.fromOffset(p137, p138 + 4)
	v148.Size = UDim2.fromOffset(p139, p140)
	v148.ZIndex = v144.ZIndex + 1
	v148.BorderSizePixel = 0
	v148.BackgroundColor3 = Color3.fromHex("03000a")
	local v149 = v_u_20.Frame(v148, "Edge", 0, -4, p139, p140, p141 or v_u_20.C.line)
	v148.BackgroundTransparency = 1
	local v150
	if p141 then
		v150 = v_u_22[p141:ToHex():lower()]
	else
		v150 = p141
	end
	if v150 then
		v149:SetAttribute("PaletteRarity", v150)
	end
	if p141 == v_u_20.C.gold or p141 == v_u_20.C.green then
		v149:SetAttribute("WasPicked", true)
	end
	local v151 = (v_u_43[p136] or p136:sub(1, 4) == "Nav_") and 3 or ((v_u_44[p136] or (p142 or v150) and (p140 >= 48 and p139 >= 64)) and 2 or 1)
	local v152 = Instance.new("UIStroke")
	v152.Name = "PixelBlackBorder"
	v152.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v152.BorderStrokePosition = Enum.BorderStrokePosition.Outer
	v152.Color = Color3.fromHex("03000a")
	v152.Thickness = v151
	v152.LineJoinMode = Enum.LineJoinMode.Miter
	v152.Parent = v149
	local v153 = v_u_20.Frame(v149, "Rim", 3, 3, p139 - 6, p140 - 6, v143)
	local v154 = v_u_20.Frame(v153, "Face", 3, 3, p139 - 12, p140 - 12, v143)
	local v155 = v_u_20.Frame(v154, "Top", 0, 0, p139 - 12, 1, (p141 or v_u_20.C.line):Lerp(Color3.new(1, 1, 1), 0.22))
	v155.BackgroundTransparency = 1
	local v156 = v_u_20.Frame(v149, "EdgeHighlight", 1, 1, p139 - 2, 1, (p141 or v_u_20.C.line):Lerp(Color3.new(1, 1, 1), 0.22))
	v156.Size = UDim2.new(1, -2, 0, 1)
	v156.ZIndex = v149.ZIndex
	v156.Active = false
	v155.Size = UDim2.new(1, 0, 0, 1)
	local v157 = p136 == "Modal" and true or p136 == "DockedPanel"
	if v145 and (not v146 and (not v157 and (p136 ~= "TitleRibbon" and (p139 >= 28 and p140 >= 22)))) then
		v_u_100(v148, v149, v153, v154, v152, v156, p142, v150)
	else
		v_u_134(v148, v149, v153, v154, v152, v156, v144)
	end
	if v157 and not v146 then
		v_u_52.Window(v148, v149, p141 or v_u_20.C.line, v143)
	end
	v148.Parent = v144
	if v150 and (v150 >= 4 and not v157) then
		v_u_20.RarityBand(v149, v150, true)
	end
	return v154, v148
end
function v_u_20.ResizePanel(p158, p159, p160) -- name: ResizePanel
	p158.Size = UDim2.fromOffset(p159, p160)
end
local v_u_161 = false
function v_u_20.DesktopThai() -- name: DesktopThai
	-- upvalues: (ref) v_u_161
	return v_u_161
end
function v_u_20.MenuCap(p162, p163) -- name: MenuCap
	-- upvalues: (ref) v_u_161
	p162:SetAttribute("MenuBaseSize", p163)
	if v_u_161 and p163 <= 30 then
		local v164 = p163 + 5
		local v165 = p163 * 1.25
		local v166 = math.round(v165)
		p163 = math.min(v164, v166)
	end
	p162.MaxTextSize = p163
end
function v_u_20.Text(p167, p168, p169, p170, p171, p172, p173, p174, p175) -- name: Text
	-- upvalues: (copy) v_u_20
	return v_u_20.FitText(p167, p168, p169, p170, p171, p172, p173, p174, p175)
end
function v_u_20.FitText(p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186, p187, p188) -- name: FitText
	-- upvalues: (copy) v_u_20
	local v189 = Instance.new("TextLabel")
	v189.Name = "Label"
	v189.BackgroundTransparency = 1
	v189.BorderSizePixel = 0
	v189.Position = UDim2.fromOffset(p178, p179)
	v189.Size = UDim2.fromOffset(p180, (math.max(p181, 20)))
	v189.Text = p177
	local v190 = (p182 or 16) * 1.18 + 0.5
	local v191 = math.floor(v190)
	v189.TextSize = math.max(14, v191)
	v189.TextColor3 = p183 == v_u_20.C.purple and Color3.fromHex("dbb8ff") or (p183 or v_u_20.C.silver)
	v189.TextXAlignment = p184 or Enum.TextXAlignment.Left
	v189.TextYAlignment = Enum.TextYAlignment.Center
	v189.TextWrapped = true
	v189.ZIndex = p176.ZIndex + 1
	if p176.Name ~= "DamageNumbers" then
		v189:AddTag("Readable")
	end
	if p185 then
		v189.Name = p186 or "Label"
		v189.TextWrapped = p187 ~= false
		v189.TextScaled = true
		local v192 = Instance.new("UITextSizeConstraint")
		v192.MinTextSize = 1
		v_u_20.MenuCap(v192, p185)
		v192.Parent = v189
	end
	if not p188 then
		v189.Parent = p176
	end
	return v189
end
function v_u_20.PaintButton(p193, p194) -- name: PaintButton
	-- upvalues: (copy) v_u_20
	local v195
	if p193 then
		v195 = p193.Parent
	else
		v195 = p193
	end
	if v195 then
		local v196 = v_u_20.MenuColor(v195, p194 or v_u_20.C.line)
		if p193.BackgroundColor3 ~= v196 then
			p193.BackgroundColor3 = v196
		end
		if v195.Name == "Face" and v195.Parent then
			local v197 = v195.Parent
			local v198 = v197.Parent
			if v198 and (v197.Name == "Rim" and v198.Name == "Edge") then
				if v195.BackgroundColor3 ~= v196 then
					v195.BackgroundColor3 = v196
				end
				if v197.BackgroundColor3 ~= v196 then
					v197.BackgroundColor3 = v196
				end
				local v199 = v198:FindFirstChild("EdgeHighlight")
				local v200 = v198.Parent and v198.Parent:FindFirstChild("PixelBacking")
				if v200 then
					if v199 then
						v200 = v199.Visible
					else
						v200 = v199
					end
				end
				local v201
				if v200 then
					v201 = v196:Lerp(Color3.fromHex("060C20"), 0.52) or v196
				else
					v201 = v196
				end
				if v198.BackgroundColor3 ~= v201 then
					v198.BackgroundColor3 = v201
				end
				local v202 = v196:Lerp(Color3.new(1, 1, 1), 0.22)
				if v199 then
					local v203
					if v200 then
						v203 = v196:Lerp(Color3.fromHex("F7FBFF"), 0.26) or v202
					else
						v203 = v202
					end
					v199.BackgroundColor3 = v203
				end
				local v204 = v195:FindFirstChild("Top")
				if v204 then
					v204.BackgroundColor3 = v202
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_20.Button(p205, p206, p207, p208, p209, p210, p211, p212, p213, p214) -- name: Button
	-- upvalues: (copy) v_u_20, (copy) v_u_2
	local v215 = math.max(36, p210)
	local v216 = v_u_20.MenuColor(p205, p212 or v_u_20.C.line)
	local v_u_217 = p214 or v_u_20.Panel(p205, p213 or "Button", p207, p208, p209, v215, v216 or v_u_20.C.line, true)
	local v_u_218 = Instance.new("TextButton")
	v_u_218.Name = p213 or "Action"
	v_u_218.BackgroundColor3 = v216 or v_u_20.C.line
	v_u_218.BackgroundTransparency = p206 == "" and 1 or 0
	v_u_218.BorderSizePixel = 0
	v_u_218.Text = p206
	v_u_218.TextSize = 19
	v_u_218.TextColor3 = v_u_20.C.silver
	v_u_218.Size = UDim2.fromScale(1, 1)
	v_u_218.TextWrapped = true
	v_u_218.ZIndex = v_u_217.ZIndex + 1
	v_u_218.AutoButtonColor = false
	local v_u_219 = v_u_217.Position
	local v_u_220 = false
	local v_u_221 = nil
	local function v_u_225(p222) -- name: lift
		-- upvalues: (copy) v_u_217, (copy) v_u_219, (ref) v_u_2
		local v223 = v_u_217:GetAttribute("RestInset")
		local v224 = v223 and UDim2.fromOffset(v223, v223) or v_u_219
		v_u_2:Create(v_u_217, TweenInfo.new(0.075, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Position"] = v224 + UDim2.fromOffset(0, p222)
		}):Play()
	end
	v_u_218.MouseEnter:Connect(function()
		-- upvalues: (ref) v_u_220, (ref) v_u_221, (copy) v_u_225
		v_u_220 = true
		if not v_u_221 then
			v_u_225(-1)
		end
	end)
	v_u_218.MouseLeave:Connect(function()
		-- upvalues: (ref) v_u_220, (ref) v_u_221, (copy) v_u_225
		v_u_220 = false
		if not v_u_221 then
			v_u_225(0)
		end
	end)
	v_u_218.InputBegan:Connect(function(p_u_226)
		-- upvalues: (ref) v_u_221, (copy) v_u_225, (copy) v_u_217, (ref) v_u_220
		local v_u_227 = p_u_226.UserInputType == Enum.UserInputType.Touch
		if not v_u_221 and (v_u_227 or (p_u_226.UserInputType == Enum.UserInputType.MouseButton1 or p_u_226.KeyCode == Enum.KeyCode.ButtonA)) then
			v_u_221 = p_u_226
			v_u_225(3)
			local v_u_228 = nil
			v_u_228 = p_u_226:GetPropertyChangedSignal("UserInputState"):Connect(function()
				-- upvalues: (copy) p_u_226, (ref) v_u_228, (ref) v_u_221, (ref) v_u_217, (ref) v_u_225, (copy) v_u_227, (ref) v_u_220
				if p_u_226.UserInputState == Enum.UserInputState.End or p_u_226.UserInputState == Enum.UserInputState.Cancel then
					v_u_228:Disconnect()
					v_u_221 = nil
					if v_u_217.Parent then
						v_u_225((v_u_227 or not v_u_220) and 0 or -1)
					end
				end
			end)
		end
	end)
	if p213 and (p213:sub(1, 4) == "Nav_" or p213 == "Summon") then
		local v229 = v216 or v_u_20.C.purple
		v_u_217.BackgroundColor3 = v229
		v_u_217.Parent.BackgroundColor3 = v229
		v_u_217.Parent.Parent.BackgroundColor3 = v229:Lerp(v_u_20.C.bg, 0.4)
		local v230 = v_u_20.Frame(v_u_217.Parent, "NavDepth", 0, 0, p209 - 6, 3, v229:Lerp(v_u_20.C.bg, 0.25))
		v230.Position = UDim2.new(0, 0, 1, -3)
		v230.Size = UDim2.new(1, 0, 0, 3)
	end
	if p206 ~= "" then
		v_u_217.BackgroundColor3 = v_u_218.BackgroundColor3
		v_u_217.Parent.BackgroundColor3 = v_u_218.BackgroundColor3
	end
	if not p214 then
		v_u_218:AddTag("Readable")
	end
	v_u_218.Parent = v_u_217
	if p211 then
		v_u_20.Actions[v_u_218] = p211
		v_u_218.Activated:Connect(p211)
		v_u_218.Destroying:Connect(function()
			-- upvalues: (ref) v_u_20, (copy) v_u_218
			v_u_20.Actions[v_u_218] = nil
		end)
	end
	return v_u_218, v_u_217
end
function v_u_20.Bar(p231, p232, p233, p234, p235, p236, p237, p238) -- name: Bar
	-- upvalues: (copy) v_u_20
	local v239 = v_u_20.Frame(p231, "Track", p232, p233, p234, p235, v_u_20.C.bg)
	local v240 = v_u_20.Frame
	local v241 = p234 - 4
	local v242 = p237 > 0 and p236 / p237 or 0
	return v239, v240(v239, "Fill", 2, 2, v241 * math.clamp(v242, 0, 1), p235 - 4, p238 or v_u_20.C.green)
end
local v_u_243 = {
	"...0000000000...",
	"..067777766540..",
	".06776666554320.",
	"0677556666543320",
	"0754445555444320",
	"0653334444332210",
	".05334555543210.",
	"..053344443210..",
	"...0433443210...",
	"....04333310....",
	".....043210.....",
	"......0320......",
	".......00......."
}
local function v_u_264(p244) -- name: gemRows
	-- upvalues: (copy) v_u_243
	local v245 = {}
	for v246, v247 in ipairs(p244) do
		local v248 = v246 - 1
		v245[tostring(v248)] = Color3.fromHex(v247)
	end
	local v249 = {}
	for v250, v251 in ipairs(v_u_243) do
		local v252, v253 = v251:find("%d+")
		local v254 = v253 - v252 + 1
		local v255 = v245[v251:sub(v252, v252)]
		local v256 = { ColorSequenceKeypoint.new(0, v255) }
		for v257 = v252 + 1, v253 do
			local v258 = v245[v251:sub(v257, v257)]
			if v258 == v255 then
				continue
			end
			local v259 = (v257 - v252) / v254
			local v260 = ColorSequenceKeypoint.new
			local v261 = v259 - 0.001
			table.insert(v256, v260(v261, v255))
			local v262 = ColorSequenceKeypoint.new
			table.insert(v256, v262(v259, v258))
			v255 = v258
		end
		local v263 = ColorSequenceKeypoint.new
		table.insert(v256, v263(1, v255))
		v249[v250] = {
			["left"] = (v252 - 1) / 16,
			["width"] = v254 / 16,
			["color"] = ColorSequence.new(v256)
		}
	end
	return v249
end
local v_u_265 = nil
local v_u_266 = nil
local v_u_267 = {}
function v_u_20.Gem(p268, p269, p270, p271, p272) -- name: Gem
	-- upvalues: (copy) v_u_267, (ref) v_u_265, (copy) v_u_264, (ref) v_u_266, (copy) v_u_20
	local v273 = p269 and 2 or 1
	if v_u_267[v273] then
		local v274 = v_u_267[v273]:Clone()
		v274.Position = UDim2.fromOffset(p270, p271)
		v274.Size = UDim2.fromOffset(p272, p272)
		v274.ZIndex = p268.ZIndex + 1
		for _, v275 in v274:GetChildren() do
			v275.ZIndex = v274.ZIndex + 1
		end
		v274.Parent = p268
		return v274
	end
	if not v_u_265 then
		v_u_265 = v_u_264({
			"080c26",
			"10248c",
			"114ad8",
			"008dff",
			"02ccff",
			"4defff",
			"abfbff",
			"ffffff"
		})
		v_u_266 = v_u_264({
			"20081e",
			"830e35",
			"bf0030",
			"fd1235",
			"ff4344",
			"ff8267",
			"ffcab0",
			"ffffff"
		})
	end
	local v276 = v_u_20.Frame(p268, p269 and "MoonGemIcon" or "GemIcon", p270, p271, p272, p272)
	v276.BackgroundTransparency = 1
	v276.Active = false
	v276:SetAttribute("Paid", p269)
	for v277, v278 in ipairs(p269 and v_u_266 or v_u_265) do
		local v279 = v_u_20.Frame(v276, "Facet", 0, 0, 0, 0, Color3.new(1, 1, 1))
		v279.Position = UDim2.fromScale(v278.left, (v277 + 0.5) / 16)
		v279.Size = UDim2.fromScale(v278.width, 0.0625)
		local v280 = Instance.new("UIGradient")
		v280.Color = v278.color
		v280.Parent = v279
	end
	v_u_267[v273] = v276:Clone()
	return v276
end
function v_u_20.FoodTime(p281) -- name: FoodTime
	local v282 = math.floor(p281)
	local v283 = math.max(0, v282)
	local v284 = string.format
	local v285 = v283 / 3600
	local v286 = math.floor(v285)
	local v287 = v283 / 60
	return v284("%d:%02d:%02d", v286, math.floor(v287) % 60, v283 % 60)
end
function v_u_20.FoodHUD(p288, p_u_289, p_u_290) -- name: FoodHUD
	-- upvalues: (copy) v_u_20, (copy) v_u_1
	local v291 = p_u_290 and 148 or 218
	local v_u_292 = v_u_20.Frame(p288, "KitchenTimer", 0, 0, v291, p_u_290 and 32 or 40, v_u_20.C.bg)
	v_u_292.Visible = false
	local v293 = Instance.new("TextButton")
	v293.Name = "FoodShortcut"
	v293.BackgroundTransparency = 1
	v293.Size = UDim2.fromScale(1, 1)
	v293.Text = ""
	v293.ZIndex = v_u_292.ZIndex + 5
	v293.Parent = v_u_292
	local v_u_294 = v_u_20.Text(v_u_292, "", p_u_290 and 31 or 44, 1, v291 - (p_u_290 and 34 or 49), p_u_290 and 30 or 38, 16, v_u_20.C.cyan, Enum.TextXAlignment.Center)
	v_u_294.TextScaled = true
	local v295 = Instance.new("UITextSizeConstraint")
	v295.MaxTextSize = p_u_290 and 14 or 18
	v295.Parent = v_u_294
	local v_u_296 = nil
	local v_u_297 = nil
	local v_u_298 = nil
	v293.Activated:Connect(function()
		-- upvalues: (ref) v_u_297, (copy) p_u_289
		if v_u_297 then
			p_u_289:Kitchen("bag", v_u_297.id)
		end
	end)
	return function(p299, p300)
		-- upvalues: (ref) v_u_1, (copy) v_u_292, (ref) v_u_297, (ref) v_u_296, (ref) v_u_20, (copy) p_u_290, (ref) v_u_298, (copy) v_u_294
		local v301 = os.time()
		local v302 = v_u_1.ActiveDish(p299, v301)
		local v303 = v_u_292
		if p300 then
			p300 = v302 ~= nil
		end
		v303.Visible = p300
		if not v_u_292.Visible then
			return false
		end
		if v_u_297 ~= v302 then
			if v_u_296 then
				v_u_296:Destroy()
			end
			v_u_296 = v_u_20.Icon(v_u_292, v_u_1.Assets.Food, table.find(v_u_1.Recipes, v302) - 1, 1, 1, p_u_290 and 29 or 38)
			v_u_297 = v302
			v_u_298 = nil
		end
		local v304 = p299.food.untilAt - v301
		if v_u_298 ~= v304 then
			v_u_294.Text = (v302.gemPct and "+" .. v302.gemPct .. "%  " or "") .. v_u_20.FoodTime(v304)
			v_u_298 = v304
		end
		return true
	end, v_u_292
end
v_u_20.PetForms = require(script.Parent.PetForms)
function v_u_20.Icon(p305, p306, p307, p308, p309, p310) -- name: Icon
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_3, (copy) v_u_14, (copy) v_u_15, (copy) v_u_16, (copy) v_u_17
	if p306 == v_u_1.Assets.Stats and p307 == v_u_1.StatIcons.LIFESTEAL then
		p306 = v_u_1.Assets.Status
		p307 = 15
	end
	if p306 == v_u_1.Assets.Food and (p307 == 3 or p307 == 4) then
		local v311 = v_u_20.Icon(p305, p306, p307 == 3 and 0 or 2, p308, p309, p310)
		local v312 = p310 * 0.46
		local v313 = math.floor(v312)
		v_u_20.Gem(v311, false, p310 - v313, p310 - v313, v313)
		return v311
	end
	if p306 == v_u_1.Assets.Equipment and (p307 == 7901 or p307 == 7902) then
		local v314 = v_u_20.Icon(p305, "", 0, p308, p309, p310)
		require(script.Parent.NYLastHour.Media).frame(v314, p307 == 7901 and "ny_epoch" or "ny_dawn")
		v314.ScaleType = Enum.ScaleType.Fit
		return v314
	end
	if p306 == v_u_1.Assets.Equipment and v_u_1.WorldGearIcons[p307] then
		local v315 = v_u_1.WorldGearIcons[p307]
		local v316 = v_u_20.Icon(p305, v315.id, 0, p308, p309, p310)
		v316.ImageRectOffset = Vector2.new(v315.x, v315.y)
		v316.ImageRectSize = Vector2.new(v315.w, v315.h)
		v316.ScaleType = Enum.ScaleType.Fit
		return v316
	end
	if p306 == v_u_1.Assets.Equipment and (p307 >= 4201 and p307 <= 4204) then
		return v_u_1.Winter.art(p305, "Icon", 4, p307 - 4200, p308, p309, p310)
	end
	if p306 == v_u_1.Assets.Equipment and (p307 >= 4101 and p307 <= 4105) then
		local v317 = ({
			{ 25, 3, 323 },
			{ 350, 2, 322 },
			{ 680, 4, 322 },
			{ 127, 329, 346 },
			{ 543, 332, 346 }
		})[p307 - 4100]
		local v318 = Instance.new("ImageLabel")
		v318.Name = "Icon"
		v318.BackgroundTransparency = 1
		v318.Position = UDim2.fromOffset(p308, p309)
		v318.Size = UDim2.fromOffset(p310, p310)
		v318.ZIndex = p305.ZIndex + 1
		v318.ResampleMode = Enum.ResamplerMode.Pixelated
		v318.Image = "rbxassetid://76226690544311"
		v318.ImageRectOffset = Vector2.new(v317[1], v317[2])
		v318.ImageRectSize = Vector2.new(v317[3], v317[3])
		v318.ScaleType = Enum.ScaleType.Fit
		v318.Parent = p305
		return v318
	end
	if p306 == v_u_1.Assets.Equipment and (v_u_1.UD1Gear and (p307 >= 4000 and p307 <= 4019)) then
		return require(script.Parent.UD1InventoryArt).draw(p305, "Icon", p307 - 3999, p308, p309, p310)
	end
	if p306 == v_u_1.Assets.Equipment and v_u_1.GearTiles[p307] then
		p307 = v_u_1.GearTiles[p307]
	end
	if p306 == "capsule_coin" then
		return v_u_20.CapsuleCoin(p305, p308, p309, p310)
	end
	if p306 == v_u_1.Assets.Equipment and (v_u_1.RaidSecretIconBase <= p307 and p307 < v_u_1.RaidSecretIconBase + 9) then
		local v319 = p307 - v_u_1.RaidSecretIconBase
		local v320 = v_u_20.Icon(p305, v_u_1.Assets.RaidSecretGear, 0, p308, p309, p310)
		local v321 = Vector2.new
		local v322 = 341 * (v319 % 3) + 3
		local v323 = v319 / 3
		v320.ImageRectOffset = v321(v322, math.floor(v323) * 341 + 3)
		v320.ImageRectSize = Vector2.new(335, 335)
		v320.ScaleType = Enum.ScaleType.Fit
		return v320
	end
	if p306 == v_u_1.Assets.Equipment and (p307 >= 360 and p307 <= 368) then
		local v324 = p307 - 360
		local v325 = v_u_20.Icon(p305, v_u_1.Assets.GuildGear, 0, p308, p309, p310)
		local v326 = {
			0,
			338,
			670,
			1024
		}
		local v327 = {
			0,
			341,
			667,
			1024
		}
		local v328 = v324 % 3 + 1
		local v329 = v324 / 3
		local v330 = math.floor(v329) + 1
		v325.ImageRectOffset = Vector2.new(v326[v328] + 1, v327[v330] + 1)
		v325.ImageRectSize = Vector2.new(v326[v328 + 1] - v326[v328] - 2, v327[v330 + 1] - v327[v330] - 2)
		v325.ScaleType = Enum.ScaleType.Fit
		return v325
	end
	if p306 == v_u_1.Assets.Equipment and (p307 >= 300 and p307 < 354) then
		local v331 = (p307 - 300) / 16
		local v332 = math.floor(v331) + 1
		local v333 = (p307 - 300) % 16
		local v334 = v332 == 4 and 3 or 4
		local v335 = v332 == 4 and 341 or 256
		local v336 = v_u_20.Icon(p305, v_u_1.Assets["BossGear" .. v332], 0, p308, p309, p310)
		local v337 = Vector2.new
		local v338 = v333 % v334 * v335 + 1
		local v339 = v333 / v334
		v336.ImageRectOffset = v337(v338, math.floor(v339) * v335 + 1)
		v336.ImageRectSize = Vector2.new(v335 - 2, v335 - 2)
		return v336
	end
	if p306 == v_u_1.Assets.Equipment and (p307 >= 201 and p307 <= 204) then
		local v340 = v_u_20.Icon(p305, v_u_1.Assets.IronEclipse, p307 - 189, p308, p309, p310)
		local v341 = v_u_1.EclipseFrame(p307 - 188)
		v340.ImageRectOffset = Vector2.new(v341.x, v341.y)
		v340.ImageRectSize = Vector2.new(v341.w, v341.h)
		return v340
	end
	if p306 == v_u_1.Assets.Equipment and p307 >= 100 then
		local v342 = (p307 - 100) / 16
		local v343 = "Relics" .. math.floor(v342)
		local v344 = v_u_3[v343][(p307 - 100) % 16 + 1]
		local v345 = Instance.new("ImageLabel")
		v345.Name = "Icon"
		v345.BackgroundTransparency = 1
		v345.Image = v_u_1.Assets[v343]
		v345.ResampleMode = Enum.ResamplerMode.Pixelated
		v345.ScaleType = Enum.ScaleType.Fit
		v345.ImageRectSize = Vector2.new(v344.w, v344.h)
		v345.ImageRectOffset = Vector2.new(v344.x, v344.y)
		v345.Size = UDim2.fromOffset(p310, p310)
		v345.Position = UDim2.fromOffset(p308, p309)
		v345.ZIndex = p305.ZIndex + 1
		v345.Parent = p305
		return v345
	end
	local v346 = Instance.new("ImageLabel")
	v346.Name = "Icon"
	v346.BackgroundTransparency = 1
	v346.Image = p306
	v346.ResampleMode = Enum.ResamplerMode.Pixelated
	v346.ImageRectSize = Vector2.new(256, 256)
	local v347 = Vector2.new
	local v348 = p307 % 4 * 256
	local v349 = p307 / 4
	v346.ImageRectOffset = v347(v348, math.floor(v349) * 256)
	v346.Position = UDim2.fromOffset(p308, p309)
	v346.Size = UDim2.fromOffset(p310, p310)
	v346.ZIndex = p305.ZIndex + 1
	local v350 = p306 == v_u_1.Assets.Badges and v_u_14 or (p306 == v_u_1.Assets.Status and v_u_15 or p306 == v_u_1.Assets.Stats and v_u_16)
	if not v350 then
		if p306 == v_u_1.Assets.Food then
			v350 = v_u_17
		else
			v350 = false
		end
	end
	if v350 then
		v350 = v350[p307 + 1]
	end
	if v350 then
		v346.ImageRectOffset = Vector2.new(v350.x, v350.y)
		v346.ImageRectSize = Vector2.new(v350.s, v350.s)
	end
	if p306 == v_u_1.Assets.Pets then
		local v351 = p307 - 11
		local v352 = (math.clamp(v351, 1, 4) - 1) * 4 + 1
		local v353 = v_u_3.PetsAnimated[v352]
		if v353 then
			v346.ImageRectOffset = Vector2.new(v353.x, v353.y)
			v346.ImageRectSize = Vector2.new(v353.w, v353.h)
			v346.ScaleType = Enum.ScaleType.Fit
			v346:SetAttribute("PetArtFrame", v352)
		end
	elseif v_u_1.Assets.ItemsPrestige and p306 == v_u_1.Assets.ItemsPrestige then
		local v354 = v_u_3.ItemsPrestige[p307 + 1]
		local v355 = v354.w
		local v356 = v354.h
		local v357 = math.max(v355, v356)
		local v358 = Vector2.new
		local v359 = v354.x + (v354.w - v357) / 2
		local v360 = math.floor(v359)
		local v361 = v354.y + (v354.h - v357) / 2
		v346.ImageRectOffset = v358(v360, (math.floor(v361)))
		v346.ImageRectSize = Vector2.new(v357, v357)
	end
	if p306 == v_u_1.Assets.PetEgg or (p306 == v_u_1.Assets.BeastEgg or p306 == v_u_1.Assets.ElementKey) then
		v346.ImageRectOffset = Vector2.zero
		v346.ImageRectSize = Vector2.zero
		v346.ScaleType = Enum.ScaleType.Fit
		v346:SetAttribute("OriginalStandaloneIcon", true)
	end
	v346.Parent = p305
	return v346
end
function v_u_20.EnemyArt(p362, p_u_363, p364, p365, p366, p367) -- name: EnemyArt
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_12, (copy) v_u_20, (copy) v_u_5, (copy) v_u_6
	local v368 = v_u_1.EnemyVisuals
	if v368 then
		v368 = v_u_1.EnemyVisuals[p_u_363]
	end
	local v369 = v368 and (v368.art or "Enemies") or "Enemies"
	local v370
	if v368 then
		v370 = v368.row * 4 + 1 or p_u_363
	else
		v370 = p_u_363
	end
	local v_u_371 = v_u_3[v369][v370]
	local v_u_372 = v_u_12(v369, v370)
	local v_u_373 = v_u_20.Icon(p362, v_u_372 and v_u_372.id or v_u_1.Assets[v369], 0, 0, 0, p366)
	local v374 = p366 / v_u_371.w
	local v375 = p367 / v_u_371.h
	local v376 = math.min(v374, v375)
	local v377 = v_u_372 or v_u_371
	v_u_373.ImageRectOffset = Vector2.new(v377.x, v377.y)
	v_u_373.ImageRectSize = Vector2.new(v377.w, v377.h)
	v_u_373.Size = UDim2.fromOffset(v_u_371.w * v376, v_u_371.h * v376)
	v_u_373.Position = UDim2.fromOffset(p364 + (p366 - v_u_371.w * v376) / 2, p365 + p367 - v_u_371.h * v376)
	v_u_373:SetAttribute("EnemyArtwork", v369)
	v_u_373:SetAttribute("EnemyIndex", p_u_363)
	if v_u_372 then
		local v_u_378 = v_u_372.id
		local function v_u_379()
			-- upvalues: (copy) v_u_373, (copy) p_u_363, (copy) v_u_372, (copy) v_u_371
			if v_u_373:GetAttribute("EnemyIndex") == p_u_363 then
				v_u_373.Image = v_u_372.source
				v_u_373.ImageRectOffset = Vector2.new(v_u_371.x, v_u_371.y)
				v_u_373.ImageRectSize = Vector2.new(v_u_371.w, v_u_371.h)
			end
		end
		if v_u_373.IsLoaded then
			return v_u_373
		end
		local function v_u_382(p380) -- name: check
			-- upvalues: (copy) v_u_373, (copy) v_u_378, (ref) v_u_5, (ref) v_u_6, (copy) v_u_382, (copy) v_u_379
			if v_u_373.Parent and (v_u_373.Image == v_u_378 and not v_u_373.IsLoaded) then
				local v381 = v_u_5:GetAssetFetchStatus(v_u_378)
				if v381 == Enum.AssetFetchStatus.Failure or v381 == Enum.AssetFetchStatus.TimedOut then
					v_u_6[v_u_378] = os.clock() + 12
				elseif not p380 then
					task.delay(2.4, v_u_382, true)
					return
				end
				v_u_379()
			end
		end
		task.delay(0.6, v_u_382, false)
	end
	return v_u_373
end
local function v_u_390(p383, p384, p385, p386, p387, p388) -- name: levelTag
	-- upvalues: (copy) v_u_20
	if p384 and p384 > 0 then
		local v389 = v_u_20.Text(p383, "+" .. p384, p385, p386, p387, p388, 16, p384 > 5 and v_u_20.C.cyan or v_u_20.C.gold, Enum.TextXAlignment.Center)
		v389.Name = "GearPlus"
		v389.ZIndex = p383.ZIndex + 9
		v389.TextWrapped = false
		v389.TextScaled = true
		v389.Size = UDim2.fromOffset(p387, p388)
		v389.BackgroundTransparency = 1
	end
end
local v_u_391 = {
	["COMMON"] = "343342",
	["RARE"] = "123960",
	["EPIC"] = "431952",
	["LEGENDARY"] = "56360c",
	["MYTHIC"] = "58172d",
	["SECRET"] = "491646",
	["DIVINE"] = "362139"
}
function v_u_20.ItemTone(p392, p393) -- name: ItemTone
	-- upvalues: (copy) v_u_1, (copy) v_u_391
	local v394 = (p393 and v_u_1.GearRarity or v_u_1.Rarity)[p392 or 0]
	return Color3.fromHex(v_u_391[v394 and v394.name or "COMMON"] or "343342")
end
function v_u_20.ItemSurface(p395, p396, p397) -- name: ItemSurface
	-- upvalues: (copy) v_u_20
	local v398 = v_u_20.ItemTone(p396, p397)
	p395.BackgroundColor3 = v398
	if p395.Parent and p395.Parent.Name == "Rim" then
		p395.Parent.BackgroundColor3 = v398
	end
	return v398
end
local function v_u_413(p_u_399, p_u_400, p401) -- name: companionEdge
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_19
	local v_u_402 = Color3.fromHex(v_u_1.Rarity[p401].color)
	if p_u_399:GetAttribute("CompanionRank") ~= p401 then
		if p_u_399:FindFirstChild("RarityBand") then
			v_u_20.RarityBand(p_u_399, p401, false)
		end
		if p_u_399:FindFirstChild("EdgeHighlight") then
			p_u_399.EdgeHighlight.Visible = false
		end
		p_u_399:SetAttribute("CompanionRank", p401)
		v_u_19.finish(p_u_399, v_u_402, p401)
		local v_u_403 = nil
		local v_u_404 = true
		v_u_20.OnPixelSize(p_u_399, function(p405)
			-- upvalues: (copy) p_u_399, (copy) v_u_403, (ref) v_u_19, (copy) p_u_400, (copy) v_u_402, (copy) v_u_404
			local v406 = p405.X
			local v407 = p405.Y
			if v406 > 4 and v407 > 4 then
				local v408 = p_u_399.Name == "Edge" and p_u_399.Parent or p_u_399
				local v409 = v_u_403 and v406 / v_u_403
				if not v409 then
					local v410 = v408.AbsoluteSize.X
					local v411 = v408.Size.X.Offset
					v409 = v410 / math.max(1, v411)
				end
				local v412 = v_u_19.pixels(v409, v406, v407)
				p_u_400.Position = UDim2.fromScale(v412 / v406, v412 / v407)
				p_u_400.Size = UDim2.fromScale(1 - 2 * v412 / v406, 1 - 2 * v412 / v407)
				v_u_19.weight(p_u_399, v412, v_u_402)
				if v_u_404 then
					v_u_19.apply(p_u_399, v412, v406, v407)
				end
				p_u_399:SetAttribute("Thickness", v412)
			end
		end)
	end
end
function v_u_20.PetPrize(p414, p415) -- name: PetPrize
	-- upvalues: (copy) v_u_20, (copy) v_u_413
	local v416 = v_u_20.Frame(p414, "PrizeTone", 0, 0, 0, 0, p414.BackgroundColor3)
	v416.ZIndex = p414.ZIndex
	v_u_413(p414, v416, p415)
end
function v_u_20.PetRim(p417, p418) -- name: PetRim
	-- upvalues: (copy) v_u_413
	if p417.Name == "Content" then
		p417 = p417.Parent or p417
	end
	local v419 = p417.Parent
	v_u_413(v419.Parent, v419, p418)
end
function v_u_20.PetTile(p420, p421, p422, p423, p424) -- name: PetTile
	-- upvalues: (copy) v_u_20, (copy) v_u_413
	local v425 = v_u_20.Frame(p420, "ItemRim", p421, p422, p423, p423, v_u_20.C.bg)
	local v426 = v_u_20.Frame(v425, "ItemTone", 0, 0, p423, p423, v_u_20.ItemTone(p424))
	v_u_413(v425, v426, p424)
	local v427 = p423 * 0.085
	local v428 = math.round(v427)
	local v429 = math.min(8, v428)
	local v430 = p423 - math.max(5, v429) * 2
	local v431 = math.max(1, v430)
	local v432 = v_u_20.Frame(v426, "PetContent", 0, 0, v431, v431, v_u_20.C.bg)
	v432.BackgroundTransparency = 1
	v432.AnchorPoint = Vector2.new(0.5, 0.5)
	v432.Position = UDim2.fromScale(0.5, 0.5)
	return v432
end
function v_u_20.EggTile(p433, p434, p435, p436, p437) -- name: EggTile
	-- upvalues: (copy) v_u_20, (copy) v_u_1
	local v438 = v_u_20.PetTile(p433, p435, p436, p437, v_u_1.ItemTier[p434])
	return v_u_20.Icon(v438, p434 == "egg" and v_u_1.Assets.PetEgg or v_u_1.Assets.BeastEgg, 0, 0, 0, v438.Size.X.Offset)
end
function v_u_20.PetSelected(p439, p440) -- name: PetSelected
	-- upvalues: (copy) v_u_20
	local v441 = p439:FindFirstChild("PetSelected")
	if p440 and not v441 then
		local v442 = p439:FindFirstChild("PetChance") ~= nil
		local v443 = v442 and 15 or 13
		local v444 = v442 and 6 or (p439:FindFirstChild("LockedMark") and 29 or 7)
		v441 = v_u_20.Frame(p439, "PetSelected", 0, v444, v443, v443, Color3.fromHex("080E24"))
		v441.Position = UDim2.new(1, -v443 - (v442 and 6 or 25), 0, v444)
		v441.Rotation = 45
		v441.ZIndex = p439.ZIndex + 22
		v_u_20.Frame(v441, "Diamond", 2, 2, v443 - 4, v443 - 4, Color3.fromHex("F4FBFF"))
	end
	if v441 then
		v441.Visible = p440 == true
	end
end
function v_u_20.ItemTile(p445, p446, p447, p_u_448, p449) -- name: ItemTile
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_19, (copy) v_u_51
	local v450 = v_u_1.Rarity[p449 or 0]
	local v_u_451 = v_u_20.Frame(p445, "ItemRim", p446, p447, p_u_448, p_u_448, v450 and Color3.fromHex(v450.color) or Color3.fromHex("9394a7"))
	if p449 == 4 or (p449 == 5 or p449 == 6) then
		v_u_20.RarityBand(v_u_451, p449, true)
	end
	local v452 = p_u_448 >= 54 and 3 or 2
	v_u_19.weight(v_u_451, v452 * select(2, v_u_51(v_u_451)), v_u_451.BackgroundColor3)
	local v_u_453 = v_u_20.Frame(v_u_451, "ItemTone", v452, v452, p_u_448 - 2 * v452, p_u_448 - 2 * v452, v_u_20.ItemTone(p449))
	if p449 then
		local v_u_454 = v_u_451.BackgroundColor3
		local v_u_455 = false
		v_u_20.OnPixelSize(v_u_451, function(p456)
			-- upvalues: (copy) v_u_451, (copy) p_u_448, (ref) v_u_19, (copy) v_u_453, (copy) v_u_454, (copy) v_u_455
			local v457 = p456.X
			local v458 = p456.Y
			if v457 > 4 and v458 > 4 then
				local v459 = v_u_451.Name == "Edge" and v_u_451.Parent or v_u_451
				local v460 = p_u_448 and v457 / p_u_448
				if not v460 then
					local v461 = v459.AbsoluteSize.X
					local v462 = v459.Size.X.Offset
					v460 = v461 / math.max(1, v462)
				end
				local v463 = v_u_19.pixels(v460, v457, v458)
				v_u_453.Position = UDim2.fromScale(v463 / v457, v463 / v458)
				v_u_453.Size = UDim2.fromScale(1 - 2 * v463 / v457, 1 - 2 * v463 / v458)
				v_u_19.weight(v_u_451, v463, v_u_454)
				if v_u_455 then
					v_u_19.apply(v_u_451, v463, v457, v458)
				end
				v_u_451:SetAttribute("Thickness", v463)
			end
		end)
	end
	return v_u_453
end
local v_u_464 = {}
function v_u_20.GearImage(p465, p466) -- name: GearImage
	-- upvalues: (copy) v_u_464, (copy) v_u_20, (copy) v_u_1
	local v467 = v_u_464[p465.id]
	if not v467 then
		local v468 = v_u_20.Icon(p466, v_u_1.Assets.Equipment, p465.icon, 0, 0, 10)
		v467 = {
			v468.Image,
			v468.ImageRectOffset,
			v468.ImageRectSize,
			v468.ScaleType,
			p465.tint and Color3.fromHex(p465.tint) or Color3.new(1, 1, 1)
		}
		v_u_464[p465.id] = v467
		v468:Destroy()
	end
	return v467
end
local function v_u_499(p469, p470, p471, p472, p473, p474) -- name: gearMarks
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_14
	if p471.raidDifficulty and p472 >= 42 then
		local v475 = p471.raidDifficulty == 1 and 1 or (p471.raidDifficulty == 3 and 2 or 3)
		local v476 = Color3.fromHex(({
			["shadow"] = "ff8237",
			["regressor"] = "ff4778",
			["twin"] = "ed78ff"
		})[v_u_1.RaidGearBoss[p471.id]])
		local v477 = p472 * 0.0625
		local v478 = math.floor(v477)
		local v479 = math.max(3, v478)
		local v480
		if p474 then
			v480 = p474.seal
		else
			v480 = p474
		end
		if not v480 then
			v480 = v_u_20.Frame(p469, "RaidSeal", 1, p472 - 2 * p473 - v479 * 2 - 1, 1, v479 * 2, Color3.fromHex("100e20"))
			v480.ZIndex = p470.ZIndex + 2
			if p474 then
				p474.seal = v480
				p474.pips = {}
			end
		end
		v480.Visible = true
		v480.Size = UDim2.fromOffset(v479 * (v475 + 1) + v475 - 1, v479 * 2)
		v480:SetAttribute("Difficulty", p471.raidDifficulty)
		for v481 = 1, p474 and 3 or v475 do
			local v482
			if p474 then
				v482 = p474.pips[v481]
			else
				v482 = p474
			end
			if not v482 then
				local v483 = v_u_20.Frame
				local v484 = v479 * 0.5
				local v485 = math.floor(v484) + (v481 - 1) * (v479 + 1)
				local v486 = v479 * 0.5
				v482 = v483(v480, "Rune", v485, math.floor(v486), v479, v479, v476)
				v_u_20.Frame(v482, "Spark", 0, 0, v479, 1, Color3.new(1, 1, 1))
				if p474 then
					p474.pips[v481] = v482
				end
			end
			v482.Visible = v481 <= v475
			v482.BackgroundColor3 = v476
		end
	elseif p474 and p474.seal then
		p474.seal.Visible = false
		p474.seal:SetAttribute("Difficulty", nil)
	end
	if p471.affinity then
		local v487 = v_u_1.ElementIcons[p471.affinity]
		local v488
		if p474 then
			v488 = p474.badge
		else
			v488 = p474
		end
		if v488 then
			local v489 = v_u_14[v487 + 1]
			local v490 = v489 and Vector2.new(v489.x, v489.y)
			if not v490 then
				local v491 = Vector2.new
				local v492 = v487 % 4 * 256
				local v493 = v487 / 4
				v490 = v491(v492, math.floor(v493) * 256)
			end
			v488.ImageRectOffset = v490
			v488.ImageRectSize = v489 and Vector2.new(v489.s, v489.s) or Vector2.new(256, 256)
			v488.Visible = true
			return
		end
		local v494 = v_u_20.Icon
		local v495 = v_u_1.Assets.Badges
		local v496 = p472 * 0.28
		local v497 = math.floor(v496)
		local v498 = v494(p469, v495, v487, 1, 1, (math.max(9, v497)))
		v498.Name = "OriginElement"
		v498.ZIndex = p470.ZIndex + 1
		if p474 then
			p474.badge = v498
			return
		end
	elseif p474 and p474.badge then
		p474.badge.Visible = false
	end
end
function v_u_20.GearArt(p500, p501, p502, p503, p_u_504, p505, p506, p507) -- name: GearArt
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_19, (copy) v_u_51, (copy) v_u_21, (copy) v_u_499, (copy) v_u_390
	local v_u_508 = Color3.fromHex(v_u_1.GearTier(p501).color)
	local v509
	if p500.Name == "Content" then
		v509 = p500.Parent or p500
	else
		v509 = p500
	end
	local v510 = v509.Name == "Face" and v509.Parent
	if v510 then
		v510 = v509.Parent.Parent
	end
	if v510 then
		if v510.Name == "Edge" then
			v510 = v510:GetAttribute("PaletteRarity") == p501.r
		else
			v510 = false
		end
	end
	if v510 and v509.Size.X.Offset <= p_u_504 * 2.6 then
		v_u_20.ItemSurface(v509, p501.r, true)
	end
	local v511 = v_u_20.Frame
	local v512 = "GearArt"
	local v513
	if v510 then
		v513 = v_u_20.C.bg or v_u_508
	else
		v513 = v_u_508
	end
	local v_u_514 = v511(p500, v512, p502, p503, p_u_504, p_u_504, v513)
	v_u_514:SetAttribute("GearItemId", p501.id)
	v_u_514:SetAttribute("GearRarity", p501.r)
	local v515 = v510 and 1 or 3
	if not (v510 or p506) then
		v_u_19.weight(v_u_514, v515 * select(2, v_u_51(v_u_514)), v_u_508)
	end
	local v_u_516 = v_u_20.Frame(v_u_514, "RarityField", v515, v515, p_u_504 - v515 * 2, p_u_504 - v515 * 2, v_u_20.ItemTone(p501.r, true))
	local v517 = p_u_504 * 0.075
	local v518 = math.floor(v517)
	local v519 = v515 + 1
	local v520 = math.clamp(v518, v519, 9)
	local v521 = v_u_20.Icon(v_u_516, v_u_1.Assets.Equipment, p501.icon, v520 - v515, v520 - v515, p_u_504 - v520 * 2)
	v521.Name = "GearArtwork"
	if p501.green or p501.blue then
		v_u_516.BackgroundColor3 = v_u_20.ItemTone(1, true):Lerp(v_u_508, 0.32)
	end
	if p501.tint then
		v521.ImageColor3 = Color3.fromHex(p501.tint)
	end
	if p501.r == 6 then
		v_u_21.paint(v521, "gear", p501.id)
		if v510 or p506 then
			v_u_19.focus(v_u_514)
		end
	end
	v_u_499(v_u_516, v521, p501, p_u_504, v515, p507)
	if not (v510 or p506) then
		if p501.r >= 4 then
			v_u_20.RarityBand(v_u_514, p501.r, true)
		end
		local v_u_522 = false
		v_u_20.OnPixelSize(v_u_514, function(p523)
			-- upvalues: (copy) v_u_514, (copy) p_u_504, (ref) v_u_19, (copy) v_u_516, (copy) v_u_508, (copy) v_u_522
			local v524 = p523.X
			local v525 = p523.Y
			if v524 > 4 and v525 > 4 then
				local v526 = v_u_514.Name == "Edge" and v_u_514.Parent or v_u_514
				local v527 = p_u_504 and v524 / p_u_504
				if not v527 then
					local v528 = v526.AbsoluteSize.X
					local v529 = v526.Size.X.Offset
					v527 = v528 / math.max(1, v529)
				end
				local v530 = v_u_19.pixels(v527, v524, v525)
				v_u_516.Position = UDim2.fromScale(v530 / v524, v530 / v525)
				v_u_516.Size = UDim2.fromScale(1 - 2 * v530 / v524, 1 - 2 * v530 / v525)
				v_u_19.weight(v_u_514, v530, v_u_508)
				if v_u_522 then
					v_u_19.apply(v_u_514, v530, v524, v525)
				end
				v_u_514:SetAttribute("Thickness", v530)
			end
		end)
	end
	if p505 then
		local v531 = p_u_504 * 0.62
		local v532 = math.ceil(v531)
		local v533 = math.min(45, v532)
		local v534 = p_u_504 * 0.38
		local v535 = math.ceil(v534)
		local v536 = math.min(26, v535)
		if p_u_504 < 56 then
			local v537 = p_u_504 - 6
			local v538 = (p505.level or 0) >= 10 and 37 or 30
			v533 = math.min(v537, v538)
			local v539 = p_u_504 - 6
			v536 = math.min(v539, 19)
		end
		v_u_390(v_u_514, p505.level, p_u_504 - v533 - 3, p_u_504 - v536 - 3, v533, v536)
	end
	return v_u_514, v521
end
function v_u_20.CatalogArt(p540, p541, p542) -- name: CatalogArt
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_21, (copy) v_u_19, (copy) v_u_499
	local v543 = p540.face
	local v544 = v543.Parent.Parent
	local v545 = v_u_1.GearTier(p541).color
	if p540.tint ~= v545 then
		local v546 = Color3.fromHex(v545)
		v544:SetAttribute("CatalogTint", v546)
		v544:SetAttribute("PaletteRarity", p541.r)
		v_u_20.PaintButton(p540.hit, v546)
		v_u_20.ItemSurface(v543, p541.r, true)
		local v547 = v544:FindFirstChild("RarityWeight")
		if v547 then
			v547.Color = v546
		end
		v_u_20.RarityBand(v544, p541.r, p541.r >= 4)
		if p540.title then
			p540.title.TextColor3 = v546
		end
		p540.tint = v545
	end
	if p540.art then
		local v548 = v_u_20.GearImage(p541, p542)
		local v549 = p540.icon
		v_u_21.clear(v549)
		v549.Image = v548[1]
		v549.ImageRectOffset = v548[2]
		v549.ImageRectSize = v548[3]
		v549.ScaleType = v548[4]
		v549.ImageColor3 = v548[5]
		v549.ResampleMode = Enum.ResamplerMode.Pixelated
		if p541.r == 6 then
			v_u_21.paint(v549, "gear", p541.id)
			v_u_19.focus(p540.art)
		end
		p540.art:SetAttribute("GearItemId", p541.id)
		p540.art:SetAttribute("GearRarity", p541.r)
		local v550 = v_u_20.ItemTone(p541.r, true)
		local v551 = p540.field
		if p541.green or p541.blue then
			v550 = v_u_20.ItemTone(1, true):Lerp(Color3.fromHex(v545), 0.32) or v550
		end
		v551.BackgroundColor3 = v550
		v_u_499(p540.field, v549, p541, p540.artSize or 82, 1, p540)
	else
		local v552, v553 = v_u_20.GearArt(v543, p541, p540.artX or 14, p540.artY or 0, p540.artSize or 82, nil, nil, p540)
		p540.art = v552
		p540.icon = v553
		p540.field = p540.art.RarityField
	end
end
function v_u_20.StatIcon(p554, p555, p556, p557, p558) -- name: StatIcon
	-- upvalues: (copy) v_u_20, (copy) v_u_1
	local v559 = v_u_20.Icon(p554, v_u_1.Assets.Stats, v_u_1.StatIcons[p555], p556, p557, p558)
	v559.Name = "StatIcon_" .. p555
	local v_u_560 = Instance.new("TextButton")
	v_u_560.Name = "StatHint_" .. p555
	v_u_560.Text = ""
	v_u_560.BackgroundTransparency = 1
	v_u_560.Size = UDim2.fromScale(1, 1)
	v_u_560.ZIndex = v559.ZIndex + 1
	v_u_560.Parent = v559
	local v561 = v_u_20.Tooltip(v_u_560, v_u_1.StatDescriptions[p555], 430, 100)
	v561.tip.TextSize = 18
	v_u_20.Actions[v_u_560] = v561.Toggle
	v_u_560.Activated:Connect(v561.Toggle)
	v_u_560.Destroying:Connect(function()
		-- upvalues: (ref) v_u_20, (copy) v_u_560
		v_u_20.Actions[v_u_560] = nil
	end)
	return v559
end
local v_u_562 = {
	"HeroSlot",
	"MobileHeroSlot",
	"OwnedHunter_",
	"MobileOwned_",
	"IndexHunter_",
	"MobileIndex",
	"Hunter_",
	"Reveal",
	"MobileReveal",
	"TeamPosition",
	"MobileTeamSlot",
	"MobileOutcome_"
}
local v_u_563 = {
	["MaxGrade"] = {
		["speed"] = 72,
		["colors"] = nil,
		["colors"] = {
			"ff628e",
			"ffa339",
			"ffff9a",
			"78ff8c",
			"56e9ff",
			"f8ffff",
			"9190ff",
			"f367ff",
			"ff628e"
		}
	},
	[4] = {},
	[5] = {},
	[6] = {}
}
function v_u_20.RarityBand(p564, p565, p566, p567, p568) -- name: RarityBand
	-- upvalues: (copy) v_u_563, (copy) v_u_19, (copy) v_u_1, (copy) v_u_51, (copy) v_u_20
	if p566 then
		p566 = v_u_563[p565]
	end
	local v569 = p566 and p567 ~= false and true or false
	local v570 = p564:FindFirstChild("RarityBand")
	if v570 and (p566 and (v570:GetAttribute("Rank") == p565 and p564:GetAttribute("AnimatedRarity") == v569)) then
		return
	else
		if v570 then
			v_u_19.track(v570, nil, nil)
			v570:Destroy()
			v_u_19.gloss(p564, false)
		end
		p564:SetAttribute("AnimatedRarity", v569)
		if p566 then
			if (p565 == 4 or (p565 == 5 or p565 == 6)) and (p564.Name ~= "RarityEdge" and not p564:FindFirstChild("RarityWeight")) then
				local v571 = Color3.fromHex(v_u_1.Rarity[p565].color)
				if p564:GetAttribute("PaletteRarity") or p564.Name == "ItemRim" then
					v_u_19.weight(p564, nil, v571)
				else
					v_u_19.weight(p564, 3 * (p568 or select(2, v_u_51(p564))), v571)
				end
			end
			local v572 = v_u_20.Frame(p564, "RarityBand", 0, 0, 0, 0, Color3.new(1, 1, 1))
			v572.Size = UDim2.fromScale(1, 1)
			v572.ZIndex = p564.ZIndex
			v572:SetAttribute("Rank", p565)
			if p565 == 4 or (p565 == 5 or p565 == 6) then
				v_u_19.finish(v572, Color3.fromHex(v_u_1.Rarity[p565].color), p565, v569)
			else
				if not p566.sequence then
					local v573 = {}
					for v574, v575 in ipairs(p566.colors) do
						v573[v574] = ColorSequenceKeypoint.new((v574 - 1) / (#p566.colors - 1), Color3.fromHex(v575))
					end
					p566.sequence = ColorSequence.new(v573)
				end
				local v576 = Instance.new("UIGradient")
				v576.Color = p566.sequence
				v576.Rotation = 32
				v576.Parent = v572
				if v569 then
					v_u_19.track(v572, v576, p566.speed)
				end
			end
		else
			return
		end
	end
end
local function v_u_581(p577, p578, p579) -- name: gradeFace
	local v580 = ColorSequenceKeypoint.new
	return ColorSequence.new({
		v580(0, Color3.fromHex(p577)),
		v580(0.1, Color3.fromHex(p577)),
		v580(0.11, Color3.fromHex(p578)),
		v580(0.83, Color3.fromHex(p578)),
		v580(0.84, Color3.fromHex(p579)),
		v580(1, Color3.fromHex(p579))
	})
end
local v_u_582 = nil
local v_u_583 = nil
function v_u_20.HunterGradePlate(p584, p585, p586, p587, p588, p589, p590, p591) -- name: HunterGradePlate
	-- upvalues: (ref) v_u_582, (copy) v_u_581, (ref) v_u_583, (copy) v_u_20
	if not p585 or p585 < 1 then
		return nil
	end
	if not v_u_582 then
		v_u_582 = v_u_581("a6f6b5", "5aba78", "307343")
		v_u_583 = v_u_581("dcffab", "65d92e", "27862a")
	end
	local v592 = p585 == 5
	local v593 = Color3.fromHex("10091e")
	local v594 = v_u_20.Frame(p584, p590 or "GradeTag", p586, p587, p588, p589, v593)
	v594.ZIndex = p584.ZIndex + 16
	v594:SetAttribute("Grade", p585)
	if p591 then
		p591 = p589 < 24
	end
	local v595 = p591 and 1 or 2
	local v596 = Color3.fromHex("efe6ff")
	local v597 = v_u_20.Frame(v594, "GradeRim", v595, v595, 0, 0, v596)
	v597.Size = UDim2.new(1, -2 * v595, 1, -2 * v595)
	if v592 then
		v_u_20.RarityBand(v597, "MaxGrade", true)
	end
	local v598 = p591 and (v592 and p589 >= 17 and 2 or 1) or (v592 and 3 or 2)
	local v599 = v_u_20.Frame(v597, "GradeInset", v598, v598, 0, 0, v593)
	v599.Size = UDim2.new(1, -2 * v598, 1, -2 * v598)
	local v600 = Color3.new(1, 1, 1)
	local v601 = v_u_20.Frame(v599, "GradeGreen", 1, 1, 0, 0, v600)
	v601.Size = UDim2.new(1, -2, 1, -2)
	local v602 = Instance.new("UIGradient")
	v602.Rotation = 90
	v602.Color = v592 and v_u_583 or v_u_582
	v602.Parent = v601
	return v594
end
function v_u_20.HunterGradeBadge(p603, p604, p605, p606, p607, p608, p609) -- name: HunterGradeBadge
	-- upvalues: (copy) v_u_20
	local v610 = v_u_20.HunterGradePlate(p603, p604, p605, p606, p607, p608, p609, false)
	if not v610 then
		return nil
	end
	local v611 = v_u_20.Text(v610, "+" .. p604, 3, -1, p607 - 6, p608, 18, Color3.new(1, 1, 1), Enum.TextXAlignment.Center)
	v611.Name = "GradeValue"
	v611.TextWrapped = false
	v611.TextScaled = true
	v611.ZIndex = v610.ZIndex + 4
	local v612 = Instance.new("UITextSizeConstraint")
	local v613 = p607 * 0.46
	local v614 = p608 * 0.68
	local v615 = p608 * 0.51
	local v616 = math.max(20, v615)
	local v617 = math.min(v613, v614, v616)
	v612.MaxTextSize = math.floor(v617)
	v612.MinTextSize = 1
	v612.Parent = v611
	return v610
end
function v_u_20.RollPreview(p618, p619, _, p620, p621, p622) -- name: RollPreview
	-- upvalues: (copy) v_u_20
	return v_u_20.HunterTile(p618, "Portrait", p619, nil, p620, p621, p622, 0.63)
end
function v_u_20.HunterTile(p623, p624, p625, p626, p627, p628, p629, p630, p631, p632) -- name: HunterTile
	-- upvalues: (copy) v_u_1, (copy) v_u_20
	local v633 = v_u_1.Heroes[p625].r
	local v634 = Color3.fromHex(v_u_1.Rarity[v633].color)
	local v635 = require(script.Parent.ItemTile550).mount(p623, p624, p627, p628, p629, p629, v634, v633, false)
	local v636 = v635.Size.X.Offset
	v635:SetAttribute("HunterKey", p625)
	if p632 == nil then
		if p626 then
			p632 = p626.awake or false
		else
			p632 = false
		end
	end
	local v637 = v_u_20.Portrait(v635, p625, 0, 0, v636, p632, p630, nil, p631)
	if p626 then
		p626 = p626.grade
	end
	if p626 and p626 > 0 then
		if v636 < 48 then
			local v638 = v_u_20.Text(v635, "+" .. p626, v636 - 30, v636 - 19, 30, 19, 15, v_u_20.C.silver, Enum.TextXAlignment.Center)
			v638.Size = UDim2.fromOffset(30, 19)
			v638.Name = "GradeValue"
			v638.TextWrapped = false
			v638.TextScaled = true
			v638.ZIndex = v635.ZIndex + 18
			return v637
		end
		local v639 = v636 * 0.52
		local v640 = math.round(v639)
		local v641 = math.clamp(v640, 36, 46)
		local v642 = v641 * 0.67
		local v643 = math.round(v642)
		local v644 = v636 > 100 and 3 or 1
		v_u_20.HunterGradeBadge(v635, p626, v636 - v641 - v644, v636 - v643 - v644, v641, v643)
	end
	return v637
end
function v_u_20.PortraitSlot(p645, p646, p647, p_u_648) -- name: PortraitSlot
	-- upvalues: (copy) v_u_20
	local v649 = v_u_20.Frame(p645, "PortraitSlot", p646, p647, p_u_648, p_u_648, v_u_20.C.line)
	local v_u_650 = v_u_20.Frame(v649, "PortraitWell", 0, 0, p_u_648, p_u_648, v_u_20.C.bg)
	v_u_650.ClipsDescendants = true
	local v651 = v_u_20.Frame(v_u_650, "PortraitContent", 0, 0, p_u_648 - 2, p_u_648 - 2, v_u_20.C.bg)
	v651.BackgroundTransparency = 1
	local v_u_652 = Instance.new("UIScale")
	v_u_652.Parent = v651
	local v_u_653 = nil
	local function v660(p654) -- name: resize
		-- upvalues: (copy) p_u_648, (ref) v_u_653, (copy) v_u_650, (copy) v_u_652
		local v655 = p_u_648
		local v656 = p654.X
		local v657 = v655 / math.max(1, v656) - 0.01
		local v658 = math.ceil(v657)
		local v659 = math.clamp(v658, 1, 6)
		if v_u_653 ~= v659 then
			v_u_650.Position = UDim2.fromOffset(v659, v659)
			v_u_650.Size = UDim2.new(1, -2 * v659, 1, -2 * v659)
			v_u_652.Scale = (p_u_648 - v659 * 2) / (p_u_648 - 2)
			v_u_653 = v659
		end
	end
	v_u_20.OnPixelSize(v649, v660)
	return v651
end
local v_u_661 = {
	["Proposed"] = true,
	["SlotRow"] = true,
	["ScrollTarget"] = true,
	["MobileScrollTarget"] = true,
	["BondHunter"] = true,
	["MythicRecipe"] = true,
	["MythicDetails"] = true,
	["ExpeditionHunter"] = true,
	["RaidFormation"] = true,
	["Pick"] = true,
	["InspectSlot"] = true,
	["ElementHunter"] = true
}
function v_u_20.HunterFrame(p662, p663) -- name: HunterFrame
	-- upvalues: (copy) v_u_562, (copy) v_u_1, (copy) v_u_661, (copy) v_u_20, (copy) v_u_19
	if p662 and p662.Name == "Content" then
		p662 = p662.Parent
	end
	if p662 and p662.Name == "Face" then
		local v664 = p662.Parent
		local v665
		if v664 then
			v665 = v664.Parent
		else
			v665 = v664
		end
		local v666
		if v665 then
			v666 = v665.Parent
		else
			v666 = v665
		end
		if v666 and v665:IsA("GuiObject") then
			local v667 = v666.Name == "HunterSide"
			for _, v668 in ipairs(v_u_562) do
				if v666.Name:sub(1, #v668) ~= v668 then
					continue
				end
				v667 = true
			end
			local v669 = v_u_1.Heroes[p663]
			if v669 then
				if not v667 then
					if not v_u_661[v666.Name:match("^%a+")] or v669.r ~= 4 and (v669.r ~= 5 and v669.r ~= 6) then
						return
					end
					if v665:GetAttribute("WasPicked") and not p662:FindFirstChild("PickedHunter") then
						local v670 = v_u_20.Frame(p662, "PickedHunter", 0, 4, 12, 12, v_u_20.C.bg)
						v670.Position = UDim2.new(1, -17, 0, 5)
						v670.Rotation = 45
						v670.ZIndex = p662.ZIndex + 14
						v_u_20.Frame(v670, "White", 2, 2, 8, 8, v_u_20.C.silver)
					end
				end
				local v671 = Color3.fromHex(v_u_1.Rarity[v669.r].color)
				if p662:GetAttribute("RarityRank") ~= v669.r then
					p662:SetAttribute("RarityRank", v669.r)
					p662:SetAttribute("RarityName", v_u_1.Rarity[v669.r].name)
					v665.BackgroundColor3 = v671
					v664.BackgroundColor3 = v_u_20.C.panel
					v_u_19.weight(v665, nil, v671)
					local v672 = v665:FindFirstChild("EdgeHighlight")
					if v672 then
						v672.BackgroundColor3 = v671:Lerp(Color3.new(1, 1, 1), 0.22)
						v672.ZIndex = v665.ZIndex
					end
					v_u_20.RarityBand(v665, v669.r, v669.r >= 4)
					if p662:FindFirstChild("Top") then
						p662.Top.BackgroundColor3 = v671:Lerp(Color3.new(1, 1, 1), 0.22)
					end
					local v673 = p662:FindFirstChild("RarityAccent")
					if v673 then
						v673:Destroy()
					end
				end
			else
				return
			end
		else
			return
		end
	else
		return
	end
end
function v_u_20.LookHalo(p674, p675, p676, p677, p678) -- name: LookHalo
	-- upvalues: (copy) v_u_20
	if p675.rim then
		local v679 = v_u_20.Icon(p674, p675.effects, 0, p676, p677, p678)
		v679.Name = "LookHalo"
		v679.ImageRectOffset = Vector2.zero
		v679.ImageRectSize = Vector2.new(256, 256)
		v679.AnchorPoint = Vector2.new(0.5, 0.5)
		return v679
	else
		local v680 = v_u_20.Icon(p674, "rbxassetid://127578439478251", 0, p676, p677, p678)
		v680.Name = "LookHalo"
		v680.ImageRectOffset = Vector2.new(p675.halo, 0)
		v680.ImageRectSize = Vector2.new(512, 512)
		v680.AnchorPoint = Vector2.new(0.5, 0.5)
		return v680
	end
end
local function v_u_740(p681, p682, p683) -- name: skinVipBadge
	local v_u_684 = p683 < 100
	local v685 = (p682 == "shadow" or (p682 == "gun" or p682 == "enryu")) and true or p682 == "kangwoo"
	local v_u_686
	if v_u_684 then
		v_u_686 = 12
	else
		local v687 = p683 * 0.124
		local v688 = math.round(v687)
		v_u_686 = math.max(18, v688)
	end
	local v_u_689
	if v_u_684 then
		v_u_689 = 34
	else
		local v690 = p683 * 0.43
		local v691 = math.round(v690)
		v_u_689 = math.max(60, v691)
	end
	local v_u_692
	if v_u_684 then
		v_u_692 = 1
	else
		local v693 = v_u_686 * 0.105
		local v694 = math.round(v693)
		v_u_692 = math.clamp(v694, 1, 3)
	end
	local v695 = p683 - v_u_686 - 1
	local v696 = p683 * 0.855 - v_u_686 * 0.5
	local v697 = math.round(v696)
	local v698 = math.min(v695, v697)
	local v_u_699 = Instance.new("Frame")
	v_u_699.Name = "SkinVIP"
	v_u_699.BackgroundTransparency = 1
	v_u_699.ZIndex = 6
	local v700 = UDim2.fromOffset
	local v701 = (p683 - v_u_689) / 2
	v_u_699.Position = v700(math.round(v701), v698)
	v_u_699.Size = UDim2.fromOffset(v_u_689, v_u_686)
	local function v_u_710(p702, p703, p704, p705, p706, p707, p708) -- name: bar
		-- upvalues: (copy) v_u_699
		local v709 = Instance.new("Frame")
		v709.Name = p702
		v709.Position = UDim2.fromOffset(p703, p704)
		v709.Size = UDim2.fromOffset(p705, p706)
		v709.BorderSizePixel = 0
		v709.BackgroundColor3 = Color3.fromHex(p707)
		v709.ZIndex = p708
		v709.Parent = v_u_699
		return v709
	end
	local v711 = v685 and "FF3157" or "15EFD6"
	local v712 = v685 and "380C22" or "072B37"
	local function v718(p713, p714, p715, p716) -- name: plate
		-- upvalues: (copy) v_u_692, (copy) v_u_710, (copy) v_u_689, (copy) v_u_686, (copy) v_u_684
		local v717 = v_u_692 * 2
		v_u_710(p713, p714 + v717, p714, v_u_689 - 2 * (p714 + v717), v_u_686 - 2 * p714, p715, p716)
		v_u_710(p713, p714, p714 + v717, v_u_689 - 2 * p714, v_u_686 - 2 * (p714 + v717), p715, p716)
		if not v_u_684 then
			v_u_710(p713, p714 + v_u_692, p714 + v_u_692, v_u_689 - 2 * (p714 + v_u_692), v_u_686 - 2 * (p714 + v_u_692), p715, p716)
		end
	end
	local v719 = v_u_684 and 1 or 2
	v718("Outline", 0, "10091C", 6)
	v718("Gilt", v719, "FFCA56", 7)
	v718("Enamel", 2 * v719, v712, 8)
	local v720 = v_u_689 * 0.28
	local v721 = math.floor(v720)
	local v722 = v_u_689 * 0.44
	v_u_710("Highlight", v721, v719, math.floor(v722), v719, "FFF4BD", 8)
	if not v_u_684 then
		local v723 = {}
		local v724 = v_u_689 * 0.15
		local v725 = math.round(v724)
		local v726 = v_u_689 * 0.85
		__set_list(v723, 1, {v725, (math.round(v726))})
		for _, v727 in v723 do
			local v728 = v727 - 4
			local v729 = v_u_686 / 2
			v_u_710("Gem", v728, math.floor(v729) - 4, 8, 8, "FFE29B", 9).Rotation = 45
			local v730 = v727 - 3
			local v731 = v_u_686 / 2
			v_u_710("Core", v730, math.floor(v731) - 3, 6, 6, v711, 10).Rotation = 45
			local v732 = v727 - 1
			local v733 = v_u_686 / 2
			v_u_710("Facet", v732, math.floor(v733) - 2, 2, 2, "FFF5E1", 11)
		end
	end
	local v734 = Instance.new("TextLabel")
	v734.Name = "VIP"
	v734.AutoLocalize = false
	v734.BackgroundTransparency = 1
	v734.Font = Enum.Font.Arcade
	v734.Text = "VIP"
	v734.TextColor3 = Color3.fromHex("FFE188")
	v734.TextStrokeColor3 = Color3.fromHex("10091C")
	v734.TextStrokeTransparency = v_u_684 and 1 or 0
	local v735
	if v_u_684 then
		v735 = 11
	else
		local v736 = v_u_686 * 0.84
		v735 = math.round(v736)
	end
	v734.TextSize = v735
	v734.TextScaled = false
	v734.TextWrapped = false
	v734.ZIndex = 11
	v734.AnchorPoint = Vector2.new(0.5, 0.5)
	v734.Position = UDim2.new(0.5, 0, 0.5, v_u_684 and -1 or -2)
	local v737 = UDim2.fromOffset
	local v738
	if v_u_684 then
		v738 = 30
	else
		local v739 = v_u_689 * 0.6
		v738 = math.round(v739)
	end
	v734.Size = v737(v738, v_u_686)
	v734.Parent = v_u_699
	v_u_699.Parent = p681
end
function v_u_20.OniStrip(p_u_741, p742, p_u_743, p_u_744, p_u_745, p_u_746, p747) -- name: OniStrip
	p_u_741.Image = p742[1]
	p_u_741.ImageRectSize = Vector2.new(p_u_745, p_u_746)
	p_u_741.ImageRectOffset = Vector2.zero
	if p747 and not game:GetService("GuiService").ReducedMotionEnabled then
		local v_u_748 = { p_u_741 }
		for v749 = 2, #p742 do
			local v750 = p_u_741:Clone()
			v750.Name = p_u_741.Name .. v749
			v750.Image = p742[v749]
			v750.ImageTransparency = 0.999
			v750.Parent = p_u_741.Parent
			v_u_748[v749] = v750
		end
		local v_u_751 = p_u_741
		task.defer(function()
			-- upvalues: (copy) p_u_741, (copy) v_u_748, (copy) p_u_743, (copy) p_u_744, (copy) p_u_745, (copy) p_u_746, (ref) v_u_751
			while p_u_741.Parent and p_u_741:IsDescendantOf(game) do
				local v752 = os.clock() * 20
				local v753 = math.floor(v752)
				local v754 = v_u_748
				local v755 = v753 / p_u_743
				local v756 = v754[math.floor(v755) % #v_u_748 + 1]
				if v756.IsLoaded then
					local v757 = v753 % p_u_743
					local v758 = Vector2.new
					local v759 = v757 % p_u_744 * p_u_745
					local v760 = v757 / p_u_744
					v756.ImageRectOffset = v758(v759, math.floor(v760) * p_u_746)
					if v_u_751 ~= v756 then
						v_u_751.ImageTransparency = 0.999
						v756.ImageTransparency = 0
						v_u_751 = v756
					end
				end
				task.wait((1 - (v752 - v753)) / 20)
			end
		end)
	end
end
local function v_u_777(p761, p762, p763, p764, p765) -- name: spearfall
	-- upvalues: (copy) v_u_20, (copy) v_u_1
	local v766 = p763 * 44 / 256
	local v767 = math.floor(v766)
	local v768 = p763 * 42 / 256
	local v769 = math.floor(v768)
	local v770 = p763 * 161 / 256
	local v771 = math.ceil(v770)
	local v772 = v_u_20.Frame(p761, "PortraitMask", v767, v769, v771, v771, Color3.new(1, 1, 1))
	v772.ClipsDescendants = true
	v772.ZIndex = 1
	local v773 = Instance.new("UIGradient")
	v773.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHex("170819")), ColorSequenceKeypoint.new(0.63, Color3.fromHex("a41422")), ColorSequenceKeypoint.new(1, Color3.fromHex("3e0c19")) })
	v773.Rotation = -34
	v773.Parent = v772
	if p765 and not v_u_1.Heroes[p765.key] then
		v_u_20.Icon(v772, v_u_1.Assets.Glyphs, 3, 0, 0, v771)
	elseif p765 then
		v_u_20.Portrait(v772, p765.key, 0, 0, v771, p764, 0.62, nil, p765.look)
	else
		v_u_20.Portrait(v772, "enryu", 0, 0, v771, p764, 0.62, nil, "enryu")
	end
	local v774 = require(script.Parent.OniAssets).BorderBig
	local v775
	if p763 >= 160 then
		if v774 then
			if #v774 == 4 then
				v775 = not require(script.Parent.ImageStream).Economy()
			else
				v775 = false
			end
		else
			v775 = v774
		end
	else
		v775 = false
	end
	local v776 = v_u_20.Icon(p761, v775 and v774[1] or p762.rim, 0, 0, 0, p763)
	v776.Name = "Regalia"
	v776.ZIndex = 5
	if v775 then
		v_u_20.OniStrip(v776, v774, 16, 4, 256, 256, true)
	else
		v_u_20.OniStrip(v776, { p762.rim }, 64, 8, 128, 128, true)
	end
end
function v_u_20.SkinFrame(p778, p779, p780, p781, p782, p783, p784, p785) -- name: SkinFrame
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_2, (copy) v_u_740, (copy) v_u_777
	local v_u_786 = Instance.new("Frame")
	v_u_786.Name = "Regalia_" .. p779
	v_u_786.BackgroundTransparency = 1
	v_u_786.Position = UDim2.fromOffset(p780, p781)
	v_u_786.Size = UDim2.fromOffset(p782, p782)
	v_u_786.ZIndex = 4
	v_u_786.Parent = p778
	local v787 = v_u_1.HunterLooks[p779]
	if v787.profileRim then
		local v788 = p782 * 0.651
		local v789 = math.ceil(v788)
		local v790 = v_u_20.Frame
		local v791 = p782 * 0.1746
		local v792 = math.round(v791)
		local v793 = p782 * 0.201
		local v794 = v790(v_u_786, "PortraitMask", v792, math.round(v793), v789, v789, Color3.fromHex("360b1c"))
		v794.ClipsDescendants = true
		v794.ZIndex = 1
		if p785 and not v_u_1.Heroes[p785.key] then
			v_u_20.Icon(v794, v_u_1.Assets.Glyphs, 3, 0, 0, v789)
		elseif p785 then
			v_u_20.Portrait(v794, p785.key, 0, 0, v789, p783, 0.62, nil, p785.look)
		else
			v_u_20.Portrait(v794, p779, 0, 0, v789, false, 0.62, nil, p779)
		end
		local v795 = v_u_20.Icon(v_u_786, v787.profileRim, 0, 0, 0, p782)
		v795.Name = "Regalia"
		v795.ImageRectOffset = Vector2.zero
		v795.ImageRectSize = Vector2.zero
		v795.ZIndex = 5
		if p782 >= 80 and not require(script.Parent.ImageStream).Economy() then
			local v796 = Instance.new("UIGradient")
			local v797 = Color3.fromRGB(224, 192, 222)
			v796.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, v797),
				ColorSequenceKeypoint.new(0.4, v797),
				ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(0.6, v797),
				ColorSequenceKeypoint.new(1, v797)
			})
			v796.Name = "CrimsonSheen"
			v796.Rotation = 28
			v796.Offset = Vector2.new(-1, 0)
			v796.Parent = v795
			local v_u_798 = v_u_2:Create(v796, TweenInfo.new(1.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 1.4), {
				["Offset"] = Vector2.new(1, 0)
			})
			v795.Destroying:Once(function()
				-- upvalues: (copy) v_u_798
				v_u_798:Cancel()
			end)
			v_u_798:Play()
		end
		if p784 then
			v_u_740(v_u_786, p779, p782)
		end
		return v_u_786
	end
	if v787.id == "oni" then
		v_u_777(v_u_786, v787, p782, p783, p785)
		if p784 then
			v_u_740(v_u_786, p779, p782)
		end
		return v_u_786
	end
	local v799 = p782 * (p779 == "gun" and 0.129 or (p779 == "sage" and 0.158 or 0.178))
	local v800 = math.floor(v799)
	local v801 = p782 - v800 * 2
	local v802 = Instance.new("Frame")
	v802.Name = "PortraitMask"
	v802.ClipsDescendants = true
	v802.Position = UDim2.fromOffset(v800, v800)
	v802.Size = UDim2.fromOffset(v801, v801)
	v802.BorderSizePixel = 0
	v802.BackgroundColor3 = Color3.fromHex((p779 == "shadow" or p779 == "gun") and "290e23" or "082f38")
	v802.Parent = v_u_786
	local v803 = v_u_20.LookHalo(v802, v_u_1.HunterLooks[p779], v801 / 2, v801 / 2, v801 * 1.21)
	v803.ImageTransparency = 0.38
	local v804
	if p785 and not v_u_1.Heroes[p785.key] then
		v804 = v_u_20.Icon(v802, v_u_1.Assets.Glyphs, 3, 0, 0, v801)
	else
		local v805, v806
		if p785 then
			v805 = p785.key
			v806 = p785.look
		else
			v806 = p779
			v805 = v806
			local v807 = v806
			v806 = v805
			v807 = v805
		end
		v804 = v_u_20.Portrait(v802, v805, 0, 0, v801, p783, 0.62, nil, v806)
	end
	v804.ZIndex = v803.ZIndex + 1
	local v_u_808 = v_u_20.Icon(v_u_786, v787.rim or "rbxassetid://139476028176402", 0, 0, 0, p782)
	v_u_808.Name = "Regalia"
	v_u_808.ImageRectOffset = Vector2.new(v787.rimX or (p779 == "shadow" and 0 or 256), v787.rimY or 0)
	v_u_808.ImageRectSize = Vector2.new(256, 256)
	if p779 == "sage" then
		task.spawn(function()
			-- upvalues: (copy) v_u_808, (copy) v_u_786
			while v_u_808.Parent and v_u_786:IsDescendantOf(game) do
				local v809 = os.clock() * 5
				local v810 = math.floor(v809) % 16
				local v811 = v_u_808
				local v812 = Vector2.new
				local v813 = v810 % 4 * 256
				local v814 = v810 / 4
				v811.ImageRectOffset = v812(v813, math.floor(v814) * 256)
				task.wait(0.19)
			end
		end)
	end
	v_u_808.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_808.ZIndex = 5
	if p784 then
		v_u_740(v_u_786, p779, p782)
	end
	return v_u_786
end
function v_u_20.Portrait(p815, p816, p817, p818, p819, p820, p821, p822, p823) -- name: Portrait
	-- upvalues: (copy) v_u_20
	local v824 = v_u_20.Icon(p815, "", 0, p817, p818, p819)
	v824:SetAttribute("BoxX", p817)
	v824:SetAttribute("BoxY", p818)
	v824:SetAttribute("BoxSize", p819)
	v824:SetAttribute("PortraitCrop", p821)
	v_u_20.UpdatePortrait(v824, p816, p820, p822, p823)
	return v824
end
function v_u_20.UpdatePortrait(p_u_825, p_u_826, p_u_827, p828, p_u_829, p830) -- name: UpdatePortrait
	-- upvalues: (copy) v_u_21, (copy) v_u_1, (copy) v_u_20, (copy) v_u_19, (copy) v_u_3, (copy) v_u_8, (copy) v_u_7, (copy) v_u_6, (copy) v_u_5, (copy) v_u_12, (copy) v_u_13
	v_u_21.clear(p_u_825)
	p_u_825.ResampleMode = Enum.ResamplerMode.Pixelated
	local v831 = v_u_1.Heroes[p_u_826]
	if v831 and (v831.ud1Kit and require(script.Parent.UD1Art).Portrait(p_u_825, v831.ud1Passive, p_u_827)) then
		v_u_20.HunterFrame(p_u_825.Parent, p_u_826)
		local v832 = v_u_19.portrait
		if v831 then
			v831 = v831.r == 6
		end
		v832(p_u_825, v831)
		return p_u_825
	else
		if p_u_825:FindFirstChild("UD1Preview") then
			p_u_825.UD1Preview:Destroy()
			if p_u_825:FindFirstChild("UD1Aura") then
				p_u_825.UD1Aura:Destroy()
			end
			p_u_825:SetAttribute("PortraitArt", nil)
			p_u_825:SetAttribute("SpriteFrame", nil)
		end
		v_u_20.HunterFrame(p_u_825.Parent, p_u_826)
		local v833 = v_u_19.portrait
		local v834
		if v831 then
			v834 = v831.r == 6
		else
			v834 = v831
		end
		v833(p_u_825, v834)
		if p_u_826 == "ny_aster" then
			return require(script.Parent.NYLastHour.Media).portrait(p_u_825, p_u_827)
		elseif p_u_826 == "sera" then
			return require(script.Parent.SeraArt).portrait(p_u_825, p_u_827)
		elseif p_u_826 == "jinhyeok" and v831 then
			return require(script.Parent.JinhyeokCombat).Portrait(p_u_825, p_u_827)
		elseif p_u_826 == "hanislat" and v831 then
			return require(script.Parent.HanIslatCombat).Portrait(p_u_825, p_u_827)
		elseif p_u_826 == "yurnet" and v831 then
			return require(script.Parent.YurnetSidCombat).Portrait(p_u_825, p_u_827)
		elseif p_u_826 == "kangwoo" and v831 then
			require(script.Parent.KangWooCombat).Portrait(p_u_825, false, p_u_829)
			if v_u_21.paint(p_u_825, "hero", p_u_826) then
				p_u_825:SetAttribute("PortraitArt", nil)
			end
			return p_u_825
		elseif p_u_826 == "frey" and v831 then
			return require(script.Parent.FreyCombat).Portrait(p_u_825, p_u_827)
		elseif p_u_826 == "zephyr" and v831 then
			return require(script.Parent.ZephyrCombat).Portrait(p_u_825)
		elseif p_u_826 == "night_dispatch" then
			p_u_825:SetAttribute("PortraitArt", "NightShift")
			v_u_1.Winter.paint(p_u_825, 3, p_u_827 and 5 or 1)
			if p_u_825:GetAttribute("PortraitCrop") then
				p_u_825.ImageRectOffset = Vector2.new(p_u_827 and 77 or 79, p_u_827 and 252 or 0)
				p_u_825.ImageRectSize = Vector2.new(120, 120)
			end
			return p_u_825
		else
			local v835
			if p_u_829 == p_u_826 then
				v835 = v_u_1.HunterLooks[p_u_826]
			else
				v835 = false
			end
			if v835 then
				local v836 = p_u_825:GetAttribute("PortraitCrop") and v835.crop or v835.full
				local v837 = p_u_825:GetAttribute("BoxSize")
				p_u_825:SetAttribute("PortraitArt", p_u_829)
				p_u_825:SetAttribute("PortraitMode", p_u_825:GetAttribute("PortraitCrop") and "bust" or "full")
				p_u_825.Image = p_u_825:GetAttribute("PortraitCrop") and v835.portrait or v835.idle
				p_u_825.Size = UDim2.fromOffset(v837, v837)
				p_u_825.Position = UDim2.fromOffset(p_u_825:GetAttribute("BoxX"), p_u_825:GetAttribute("BoxY"))
				p_u_825.ImageRectOffset = v836 and Vector2.new(v836[1], v836[2]) or Vector2.zero
				p_u_825.ImageRectSize = v836 and Vector2.new(v836[3], v836[3]) or Vector2.zero
				return
			else
				local v838 = v_u_1.Heroes[p_u_826]
				local v_u_839
				if p_u_827 then
					v_u_839 = v838.awakeArt or "Awakened"
				else
					v_u_839 = v838.art
				end
				local v_u_840 = v_u_839 == "Awakened" and table.find(v_u_1.HeroOrder, p_u_826) or (p_u_827 and v838.awakeRow or v838.row) * 4 + 1
				local v841 = v_u_3[v_u_839]
				if v841 then
					v841 = v_u_3[v_u_839][v_u_840]
				end
				local v842 = p_u_825:GetAttribute("BoxSize")
				local v843 = p_u_825:GetAttribute("BoxX")
				local v844 = p_u_825:GetAttribute("BoxY")
				local v845 = v838.duoCards or v838.roseCards
				if v845 then
					v845 = v845[p_u_827 and 2 or 1]
				end
				if v845 and not p830 then
					local v_u_846 = v838.strikeSheet or (v838.duoCards and v_u_8.cards or v_u_7.cards)
					if not v_u_6[v_u_846] or v_u_6[v_u_846] < os.clock() then
						local v847 = p_u_825:GetAttribute("PortraitCrop")
						p_u_825.ResampleMode = Enum.ResamplerMode.Pixelated
						local v848 = v847 and type(v847) ~= "number" and 0.7 or v847
						p_u_825:SetAttribute("PortraitArt", v_u_839)
						p_u_825:SetAttribute("PortraitFrame", v_u_840)
						p_u_825:SetAttribute("PortraitMode", v848 and "bust" or "full")
						p_u_825.Image = v_u_846
						local v849 = v845.cx
						local v850 = v845.cy
						local v851 = v845.cw
						local v852 = v845.ch
						if v848 then
							local v853 = v845.s * v848 / 0.7
							local v854 = math.round(v853)
							local v855 = v845.s * 0.84
							local v856 = math.round(v855)
							local v857 = v845.cw
							local v858 = v845.ch
							local v859 = math.min(v857, v858)
							v851 = math.clamp(v854, v856, v859)
							local v860 = v845.cx / 512
							local v861 = math.floor(v860) * 512
							local v862 = v845.cy / 512
							local v863 = math.floor(v862) * 512
							local v864 = v845.x - (v851 - v845.s) / 2
							local v865 = math.round(v864)
							local v866 = v861 + 2
							local v867 = v861 + 510 - v851
							v849 = math.clamp(v865, v866, v867)
							local v868 = v845.y - (v851 - v845.s) * 0.2
							local v869 = math.round(v868)
							local v870 = v863 + 2
							local v871 = v863 + 510 - v851
							v850 = math.clamp(v869, v870, v871)
							v852 = v851
						end
						p_u_825.ImageRectOffset = Vector2.new(v849, v850)
						p_u_825.ImageRectSize = Vector2.new(v851, v852)
						local v872 = v842 / math.max(v851, v852)
						p_u_825.Size = UDim2.fromOffset(v851 * v872, v852 * v872)
						p_u_825.Position = UDim2.fromOffset(v843 + (v842 - v851 * v872) * 0.5, v844 + (v842 - v852 * v872) * 0.5)
						local function v_u_875()
							-- upvalues: (copy) p_u_825, (copy) v_u_839, (copy) v_u_840, (ref) v_u_20, (copy) p_u_826, (copy) p_u_827, (copy) p_u_829
							if p_u_825:GetAttribute("PortraitArt") == v_u_839 and p_u_825:GetAttribute("PortraitFrame") == v_u_840 then
								local v873 = p_u_825.ImageRectSize.X < 0
								v_u_20.UpdatePortrait(p_u_825, p_u_826, p_u_827, true, p_u_829, true)
								if v873 then
									local v874 = p_u_825
									v874.ImageRectOffset = v874.ImageRectOffset + Vector2.new(p_u_825.ImageRectSize.X, 0)
									p_u_825.ImageRectSize = Vector2.new(-p_u_825.ImageRectSize.X, p_u_825.ImageRectSize.Y)
								end
							end
						end
						if not p_u_825.IsLoaded then
							local function v_u_878(p876) -- name: check
								-- upvalues: (copy) p_u_825, (copy) v_u_846, (ref) v_u_5, (ref) v_u_6, (copy) v_u_878, (copy) v_u_875
								if p_u_825.Parent and (p_u_825.Image == v_u_846 and not p_u_825.IsLoaded) then
									local v877 = v_u_5:GetAssetFetchStatus(v_u_846)
									if v877 == Enum.AssetFetchStatus.Failure or v877 == Enum.AssetFetchStatus.TimedOut then
										v_u_6[v_u_846] = os.clock() + 12
									elseif not p876 then
										task.delay(2.4, v_u_878, true)
										return
									end
									v_u_875()
								end
							end
							task.delay(0.6, v_u_878, false)
						end
					end
				end
				local v879 = not p828
				if v879 then
					v879 = v_u_12(v_u_839, v_u_840)
				end
				local v_u_880 = v879 and v879.id or v_u_1.Assets[v_u_839]
				if p_u_825.Image ~= v_u_880 then
					p_u_825.Image = v_u_880
				end
				local v881 = p_u_825:GetAttribute("PortraitCrop")
				local v882 = v881 and v_u_13[v_u_839]
				if v882 then
					v882 = v_u_13[v_u_839][v_u_840]
				end
				if v838.duoCards and (v881 and (v845 and (v841 and not v879))) then
					v881 = type(v881) ~= "number" and 0.7 or v881
					local v883 = v841.h / v845.ch
					local v884 = v841.x + (v845.x + v845.s * 0.5 - v845.cx) * v883
					local v885 = v845.s * v883
					local v886 = math.round(v885)
					v882 = {
						["x"] = v884 - v886 * 0.5,
						["y"] = v841.y + (v845.y - v845.cy) * v883,
						["s"] = v886,
						["cx"] = v841.x,
						["cy"] = v841.y,
						["cw"] = v841.w,
						["ch"] = v841.h
					}
				end
				p_u_825:SetAttribute("PortraitArt", v_u_839)
				p_u_825:SetAttribute("PortraitFrame", v_u_840)
				p_u_825:SetAttribute("PortraitMode", v882 and "bust" or "full")
				if v879 then
					local function v_u_889()
						-- upvalues: (copy) p_u_825, (copy) v_u_839, (copy) v_u_840, (ref) v_u_20, (copy) p_u_826, (copy) p_u_827
						if p_u_825:GetAttribute("PortraitArt") == v_u_839 and p_u_825:GetAttribute("PortraitFrame") == v_u_840 then
							local v887 = p_u_825.ImageRectSize.X < 0
							v_u_20.UpdatePortrait(p_u_825, p_u_826, p_u_827, true)
							if v887 then
								local v888 = p_u_825
								v888.ImageRectOffset = v888.ImageRectOffset + Vector2.new(p_u_825.ImageRectSize.X, 0)
								p_u_825.ImageRectSize = Vector2.new(-p_u_825.ImageRectSize.X, p_u_825.ImageRectSize.Y)
							end
						end
					end
					if not p_u_825.IsLoaded then
						local function v_u_892(p890) -- name: check
							-- upvalues: (copy) p_u_825, (copy) v_u_880, (ref) v_u_5, (ref) v_u_6, (copy) v_u_892, (copy) v_u_889
							if p_u_825.Parent and (p_u_825.Image == v_u_880 and not p_u_825.IsLoaded) then
								local v891 = v_u_5:GetAssetFetchStatus(v_u_880)
								if v891 == Enum.AssetFetchStatus.Failure or v891 == Enum.AssetFetchStatus.TimedOut then
									v_u_6[v_u_880] = os.clock() + 12
								elseif not p890 then
									task.delay(2.4, v_u_892, true)
									return
								end
								v_u_889()
							end
						end
						task.delay(0.6, v_u_892, false)
					end
				end
				local v893 = v841 or {
					["x"] = 0,
					["y"] = nil,
					["w"] = 256,
					["h"] = 256,
					["y"] = v838.art == "Jinwoo" and 0 or v838.row * 256
				}
				local v894 = v879 or v893
				if v882 then
					local v895 = v882.s * v881 / 0.7 + 0.5
					local v896 = math.floor(v895)
					local v897 = v882.x - (v896 - v882.s) / 2 + 0.5
					local v898 = math.floor(v897)
					local v899 = v882.y - (v896 - v882.s) * 0.2 + 0.5
					local v900 = math.floor(v899)
					local v901 = v882.cx
					local v902 = math.max(v898, v901)
					local v903 = v882.cy
					local v904 = math.max(v900, v903)
					local v905 = v898 + v896
					local v906 = v882.cx + v882.cw
					local v907 = math.min(v905, v906)
					local v908 = v900 + v896
					local v909 = v882.cy + v882.ch
					local v910 = math.min(v908, v909)
					if v879 then
						local v911 = v893.x
						v902 = math.max(v902, v911)
						local v912 = v893.y
						v904 = math.max(v904, v912)
						local v913 = v893.x + v893.w
						v907 = math.min(v907, v913)
						local v914 = v893.y + v893.h
						v910 = math.min(v910, v914)
					end
					local v915 = v894.w / v893.w
					local v916 = v894.h / v893.h
					local v917 = (v902 - v893.x) * v915
					local v918 = math.round(v917)
					local v919 = (v904 - v893.y) * v916
					local v920 = math.round(v919)
					p_u_825.ImageRectOffset = Vector2.new(v894.x + v918, v894.y + v920)
					local v921 = Vector2.new
					local v922 = (v907 - v893.x) * v915
					local v923 = math.round(v922) - v918
					local v924 = (v910 - v893.y) * v916
					p_u_825.ImageRectSize = v921(v923, math.round(v924) - v920)
					p_u_825.Size = UDim2.fromOffset((v907 - v902) / v896 * v842, (v910 - v904) / v896 * v842)
					p_u_825.Position = UDim2.fromOffset(v843 + (v902 - v898) / v896 * v842, v844 + (v904 - v900) / v896 * v842)
				else
					local v925 = v893.w
					local v926 = v893.h
					local v927 = v842 / math.max(v925, v926)
					local v928 = v893.w * v927
					local v929 = v893.h * v927
					p_u_825.ImageRectOffset = Vector2.new(v894.x, v894.y)
					p_u_825.ImageRectSize = Vector2.new(v894.w, v894.h)
					p_u_825.Size = UDim2.fromOffset(v928, v929)
					p_u_825.Position = UDim2.fromOffset(v843 + (v842 - v928) / 2, v844 + v842 - v929)
				end
			end
		end
	end
end
function v_u_20.MedalArt(p930, p931, p932, p933, p934) -- name: MedalArt
	-- upvalues: (copy) v_u_20
	local v935 = v_u_20.Frame(p930, "AwakeningMedal", p932, p933, p934, p934, v_u_20.C.bg)
	v935.BackgroundTransparency = 1
	v935:SetAttribute("HunterKey", p931)
	local v936 = v_u_20.C.red
	v_u_20.Frame(v935, "RibbonLeft", p934 * 0.24, p934 * 0.59, p934 * 0.2, p934 * 0.39, v936)
	local v937 = v_u_20.C.red
	v_u_20.Frame(v935, "RibbonRight", p934 * 0.56, p934 * 0.59, p934 * 0.2, p934 * 0.39, v937)
	local v938 = v_u_20.C.orange
	v_u_20.Frame(v935, "CoinEdge", p934 * 0.14, p934 * 0.12, p934 * 0.72, p934 * 0.59, v938)
	local v939 = v_u_20.C.gold
	v_u_20.Frame(v935, "CoinRim", p934 * 0.2, p934 * 0.06, p934 * 0.6, p934 * 0.71, v939)
	local v940 = v_u_20.C.panel
	local v941 = v_u_20.Frame(v935, "Enamel", p934 * 0.22, p934 * 0.14, p934 * 0.56, p934 * 0.55, v940)
	v941.ClipsDescendants = true
	v_u_20.Portrait(v941, p931, 0, 0, p934 * 0.56, false, 0.62)
	local v942 = v_u_20.C.silver
	v_u_20.Frame(v935, "Glint", p934 * 0.24, p934 * 0.07, p934 * 0.26, p934 * 0.035, v942)
	return v935
end
function v_u_20.ItemArt(p943, p944, p945, p946, p947) -- name: ItemArt
	-- upvalues: (copy) v_u_20, (copy) v_u_1
	if p944.gear then
		return v_u_20.GearArt(p943, v_u_1.GearById[p944.gear.def], p945, p946, p947, p944.gear)
	elseif p944.fighter then
		return v_u_20.Portrait(p943, p944.fighter, p945, p946, p947, false, 0.7)
	else
		local v948 = p944.id:match("^medal_(.+)$")
		if v948 and v_u_1.Heroes[v948] then
			return v_u_20.MedalArt(p943, v948, p945, p946, p947)
		else
			return v_u_20.Icon(p943, p944.atlas, p944.icon, p945, p946, p947)
		end
	end
end
function v_u_20.MaskLockedAwake(p949, p950, p951) -- name: MaskLockedAwake
	if not p950 or p951 and p951.awake then
		return false
	end
	p949.ImageColor3 = Color3.new(0, 0, 0)
	local v952 = p949:FindFirstChild("IdleStrip")
	if v952 then
		v952.ImageColor3 = p949.ImageColor3
	end
	return true
end
local function v_u_970(p_u_953, p_u_954, p_u_955, p_u_956, _, p_u_957, p_u_958) -- name: awakeBackdrop
	-- upvalues: (copy) v_u_8
	local v_u_959 = Instance.new("ImageLabel")
	v_u_959.Name = "StrikeVeil"
	v_u_959.BackgroundTransparency = 1
	v_u_959.Image = p_u_955.image
	local v960 = p_u_955.visibleHeight or 256
	v_u_959.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_959.ImageRectSize = Vector2.new(256, v960)
	local v_u_961 = p_u_957 * (p_u_955.centered and 1.26 or p_u_955.span)
	v_u_959.Size = UDim2.fromOffset(v_u_961, v_u_961 * v960 / 256)
	v_u_959.Visible = false
	v_u_959.Parent = p_u_953
	p_u_954.Destroying:Once(function()
		-- upvalues: (copy) v_u_959
		v_u_959:Destroy()
	end)
	task.spawn(function()
		-- upvalues: (copy) p_u_954, (copy) p_u_953, (copy) v_u_959, (copy) p_u_958, (copy) p_u_956, (copy) p_u_957, (copy) p_u_955, (copy) v_u_961, (ref) v_u_8
		while p_u_954.Parent == p_u_953 and (v_u_959.Parent and p_u_954:GetAttribute("PortraitArt") == p_u_958) do
			local v962 = p_u_954.Position.Y.Offset + (1 - p_u_954.AnchorPoint.Y) * p_u_954.Size.Y.Offset
			local v963 = v_u_959
			local v964 = UDim2.fromOffset
			local v965 = p_u_956 + p_u_957 * (((p_u_955.loop or p_u_955.centered) and 0.5 or 0.56) - p_u_955.offset) - v_u_961 * 0.5
			local v966 = math.round(v965)
			local v967 = v962 - v_u_961 * 0.944
			v963.Position = v964(v966, (math.round(v967)))
			v_u_959.ZIndex = p_u_954.ZIndex - 1
			v_u_959.ImageTransparency = 1 - p_u_955.opacity * (1 - p_u_954.ImageTransparency)
			v_u_959.ImageRectOffset = Vector2.new(v_u_8.AwakeTile(p_u_955, os.clock() * (p_u_955.cyclesPerSecond or 1)) * 256, p_u_955.row * 256)
			local v968 = v_u_959
			local v969 = p_u_954.Visible and p_u_954.IsLoaded
			if v969 then
				if p_u_954.ImageColor3 == Color3.new(0, 0, 0) then
					v969 = false
				else
					v969 = p_u_954.ImageTransparency < 0.98
				end
			end
			v968.Visible = v969
			task.wait(0.08)
		end
		v_u_959:Destroy()
	end)
end
function v_u_20.AnimatedPortrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976, p_u_977, p978, p979) -- name: AnimatedPortrait
	-- upvalues: (copy) v_u_20, (copy) v_u_1, (copy) v_u_21, (copy) v_u_8, (copy) v_u_970, (copy) v_u_3, (copy) v_u_12
	if p_u_972 == "sera" or p_u_972 == "ny_aster" then
		return v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976)
	end
	if p_u_972 == "yurnet" and v_u_1.Heroes[p_u_972] then
		local v980 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976)
		if p976 and (p_u_977 and p_u_975 >= 90) then
			require(script.Parent.YurnetSidCombat).Portrait(v980, true, true)
		end
		return v980
	end
	if p_u_972 == "hanislat" and v_u_1.Heroes[p_u_972] then
		local v981 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976)
		if p976 and (p_u_977 and p_u_975 >= 90) then
			require(script.Parent.HanIslatCombat).Portrait(v981, true, true)
		end
		return v981
	end
	if p_u_972 == "jinhyeok" and v_u_1.Heroes[p_u_972] then
		local v982 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976)
		if p976 and (p_u_977 and p_u_975 >= 90) then
			require(script.Parent.JinhyeokCombat).Portrait(v982, true, true)
		end
		return v982
	end
	if p_u_972 == "kangwoo" and v_u_1.Heroes[p_u_972] then
		local v983 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, false, nil, nil, p979)
		if p_u_977 and (p_u_975 >= 90 and not v_u_21.hidden("hero", p_u_972)) then
			require(script.Parent.KangWooCombat).Portrait(v983, true, p979)
		end
		return v983
	end
	if p_u_972 == "frey" and v_u_1.Heroes[p_u_972] then
		local v984 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976)
		if p976 and (p_u_977 and p_u_975 >= 90) then
			require(script.Parent.FreyCombat).Portrait(v984, true, true)
		end
		return v984
	end
	if p_u_972 == "zephyr" and v_u_1.Heroes[p_u_972] then
		return v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, false)
	end
	if v_u_1.Heroes[p_u_972].ud1Kit then
		local v985 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976)
		if p_u_977 and p_u_975 >= 90 then
			require(script.Parent.UD1Art).Showcase(v985, v_u_1.Heroes[p_u_972].ud1Passive, p976)
		end
		return v985
	end
	if p979 == p_u_972 and v_u_1.HunterLooks[p_u_972] then
		return v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976, nil, nil, p_u_972)
	end
	local v_u_986 = v_u_20.Portrait(p971, p_u_972, p_u_973, p_u_974, p_u_975, p976, nil, not p978)
	local v_u_987 = v_u_1.Heroes[p_u_972]
	local v_u_988
	if p976 then
		v_u_988 = v_u_987.awakeArt or "Awakened"
	else
		v_u_988 = v_u_987.art
	end
	local v989 = v_u_8.awakeVeil[p_u_972]
	if v989 and (p976 and p_u_975 >= 90) then
		v_u_970(p971, v_u_986, v989, p_u_973, p_u_974, p_u_975, v_u_988)
	end
	if v_u_987.duoCards or v_u_987.roseCards then
		local v_u_990 = v_u_986.Position
		local v_u_991 = v_u_986.ImageRectOffset
		local v_u_992 = v_u_986.Image
		local v993 = p_u_972 == "ran" and true or p_u_972 == "hwaryun"
		local v994 = p_u_972 == "johan" and true or p_u_972 == "minbyung"
		local v_u_995 = v994 or (v993 or (p_u_972 == "evan" and true or p_u_972 == "endorsi"))
		local v_u_996 = p_u_972 == "artisan" and true or p_u_972 == "lloyd"
		local v_u_997
		if v989 or (not p976 or (not v_u_987.strikeSheet or (v_u_992 ~= v_u_987.strikeSheet or p_u_975 < 90))) then
			v_u_997 = nil
		else
			v_u_997 = Instance.new("ImageLabel")
			v_u_997.Name = "StrikeVeil"
			v_u_997.BackgroundTransparency = 1
			v_u_997.Image = v994 and v_u_8.duo437 or v993 and v_u_8.spireVeil or (v_u_995 and v_u_8.towerVeil or (p_u_972 == "chloe" or p_u_972 == "desir") and v_u_8.supportVeil or ((p_u_972 == "jooheon" or p_u_972 == "irene") and v_u_8.relicVeil or (p_u_972 == "gongja" or p_u_972 == "hansoo") and v_u_8.secondVeil) or (p_u_972 == "chung" and v_u_8.plumVeil or p_u_972 == "cheon" and v_u_8.bladeVeil or (v_u_996 and v_u_8.forgeVeils or v_u_8.veils)))
			v_u_997.ResampleMode = Enum.ResamplerMode.Pixelated
			v_u_997.ImageRectSize = Vector2.new(256, 256)
			v_u_997.Visible = false
			v_u_997.ImageTransparency = 0.07
			v_u_997.Size = UDim2.fromOffset(p_u_975 * 1.18, p_u_975 * 1.18)
			v_u_997.ZIndex = v_u_986.ZIndex - 1
			v_u_997.Parent = p971
			v_u_986.Destroying:Once(function()
				-- upvalues: (ref) v_u_997
				v_u_997:Destroy()
			end)
		end
		task.spawn(function()
			-- upvalues: (copy) v_u_986, (copy) v_u_992, (copy) v_u_991, (copy) p_u_975, (copy) v_u_990, (ref) v_u_997, (copy) p_u_972, (copy) v_u_995, (copy) p_u_973, (copy) p_u_974, (ref) v_u_8, (copy) v_u_996
			while v_u_986.Parent and (v_u_986.Image == v_u_992 and v_u_986.ImageRectOffset == v_u_991) do
				local v998 = p_u_975 * 0.01
				local v999 = math.min(v998, 2)
				local v1000 = os.clock() * 2.6
				local v1001 = v999 * (math.sin(v1000) + 1)
				local v1002 = math.round(v1001)
				v_u_986.Position = v_u_990 - UDim2.fromOffset(0, v1002)
				if v_u_997 and v_u_997.Parent then
					local v1003 = v_u_997
					local v1004 = v_u_986.IsLoaded and v_u_986.Visible
					if v1004 then
						if v_u_986.ImageColor3 == Color3.new(0, 0, 0) then
							v1004 = false
						else
							v1004 = v_u_986.ImageTransparency < 0.98
						end
					end
					v1003.Visible = v1004
					v_u_997.ImageTransparency = 0.07 + 0.93 * v_u_986.ImageTransparency
					v_u_997.ZIndex = v_u_986.ZIndex - 1
					local v1005 = v_u_997
					local v1006 = Vector2.new
					local v1007 = os.clock() * 10
					v1005.ImageRectOffset = v1006(math.floor(v1007) % 4 * 256, p_u_972 == "dongsoo" and 256 or 0)
					if v_u_995 then
						local v1008 = p_u_975 * 169 / 139 * 256 / 252
						local v1009 = os.clock() * 8
						local v1010 = math.floor(v1009) % 6
						v_u_997.Size = UDim2.fromOffset(v1008, v1008)
						v_u_997.ImageTransparency = 1 - 0.88 * (1 - v_u_986.ImageTransparency)
						local v1011 = v_u_997
						local v1012 = Vector2.new
						local v1013 = 6 - v1010
						v1011.ImageRectOffset = v1012(math.min(v1010, v1013) * 256, (p_u_972 == "minbyung" or (p_u_972 == "endorsi" or p_u_972 == "hwaryun")) and 256 or 0)
						v_u_997.Position = UDim2.fromOffset(p_u_973 + p_u_975 * 0.56 - v1008 * 0.5, p_u_974 + p_u_975 - 0.91 * v1008 - v1002)
					elseif v_u_8.relicAura[p_u_972] then
						local v1014 = v_u_8.relicAura[p_u_972]
						local v1015 = p_u_975 * v1014.span
						v_u_997.Size = UDim2.fromOffset(v1015, v1015)
						v_u_997.ImageTransparency = 1 - v1014.opacity * (1 - v_u_986.ImageTransparency)
						local v1016 = v_u_997
						local v1017 = Vector2.new
						local v1018 = os.clock() * 4
						v1016.ImageRectOffset = v1017(math.floor(v1018) % 4 * 256, v1014.row * 256)
						v_u_997.Position = UDim2.fromOffset(p_u_973 + p_u_975 * (0.56 - v1014.offset) - v1015 * 0.5, p_u_974 + p_u_975 - v1015 * 0.911 - v1002)
					elseif p_u_972 == "chloe" or (p_u_972 == "desir" or (p_u_972 == "gongja" or p_u_972 == "hansoo")) then
						local v1019 = p_u_975 * 195 / 139 * 256 / 252
						local v1020 = os.clock() * 9
						local v1021 = math.floor(v1020) % 6
						v_u_997.Size = UDim2.fromOffset(v1019, v1019)
						v_u_997.ImageTransparency = 1 - (p_u_972 == "chloe" and 0.84 or (p_u_972 == "desir" and 0.79 or (p_u_972 == "hansoo" and 0.89 or 0.66))) * (1 - v_u_986.ImageTransparency)
						local v1022 = v_u_997
						local v1023 = Vector2.new
						local v1024 = 6 - v1021
						v1022.ImageRectOffset = v1023(math.min(v1021, v1024) * 256, (p_u_972 == "desir" or p_u_972 == "hansoo") and 256 or 0)
						v_u_997.Position = UDim2.fromOffset(p_u_973 + p_u_975 * 0.56 - v1019 * 0.5, p_u_974 + p_u_975 - v1019 * ((p_u_972 == "chloe" or p_u_972 == "desir") and 0.91 or 0.875) - v1002)
					elseif p_u_972 == "chung" then
						local v1025 = p_u_975 * 192 / 139 * 256 / 252
						local v1026 = os.clock() * 7
						local v1027 = math.floor(v1026) % 6
						v_u_997.Size = UDim2.fromOffset(v1025, v1025)
						v_u_997.ImageTransparency = 1 - 0.69 * (1 - v_u_986.ImageTransparency)
						local v1028 = v_u_997
						local v1029 = Vector2.new
						local v1030 = 6 - v1027
						v1028.ImageRectOffset = v1029(math.min(v1027, v1030) * 256, 0)
						v_u_997.Position = UDim2.fromOffset(p_u_973 + p_u_975 * 0.56 - v1025 * 0.49, p_u_974 + p_u_975 * 1.094 - v1025 * 0.95 - v1002)
					elseif p_u_972 == "cheon" then
						local v1031 = p_u_975 * 179 / 139 * 256 / 252
						v_u_997.Size = UDim2.fromOffset(v1031, v1031)
						v_u_997.ImageTransparency = 1 - 0.83 * (1 - v_u_986.ImageTransparency)
						local v1032 = v_u_997
						local v1033 = Vector2.new
						local v1034 = os.clock() * 7
						v1032.ImageRectOffset = v1033(math.floor(v1034) % 4 * 256, 0)
						v_u_997.Position = UDim2.fromOffset(p_u_973 + p_u_975 * 0.55 - v1031 * 0.48, p_u_974 + p_u_975 * 1.057 - v1031 * 0.943 - v1002)
					elseif v_u_996 then
						local v1035 = p_u_972 == "artisan"
						local v1036 = p_u_975 * (v1035 and 158 or 167) / 132 * 256 / 252
						local v1037 = p_u_973 + p_u_975 * (v1035 and 0.621 or 0.579)
						v_u_997.Size = UDim2.fromOffset(v1036, v1036)
						v_u_997.ImageTransparency = 1 - (v1035 and 0.86 or 0.84) * (1 - v_u_986.ImageTransparency)
						local v1038 = v_u_997
						local v1039 = Vector2.new
						local v1040 = os.clock() * (v1035 and 7 or 6)
						v1038.ImageRectOffset = v1039(math.floor(v1040) % 4 * 256, v1035 and 0 or 256)
						v_u_997.Position = UDim2.fromOffset(v1037 - v1036 * (v1035 and 0.492 or 0.512), p_u_974 + p_u_975 * 1.053 - v1036 * (v1035 and 0.912 or 0.849) - v1002)
					else
						v_u_997.Position = UDim2.fromOffset(p_u_973 - p_u_975 * 0.16, p_u_974 - p_u_975 * 0.14 - v1002)
					end
				end
				task.wait(v_u_997 and 0.1 or 0.13)
			end
			if v_u_997 then
				v_u_997:Destroy()
			end
		end)
		return v_u_986
	end
	if not v_u_987.animationAtlas and (v_u_988 ~= "Jinwoo" and (v_u_988 ~= "AwakeJinwoo" and v_u_988 ~= "AwakeJinwooPrestige")) then
		return v_u_986
	end
	local v_u_1041 = p976 and (v_u_987.awakeFrameOffset or 0) or 0
	local v_u_1042 = v_u_3[v_u_988]
	if v_u_988 == "Jinwoo" then
		v_u_1042 = {}
		for v1043 = 1, 4 do
			v_u_1042[v1043] = {
				["x"] = nil,
				["y"] = 0,
				["w"] = 256,
				["h"] = 256,
				["px"] = 128,
				["py"] = 240,
				["x"] = (v1043 - 1) * 256
			}
		end
	end
	if not (v_u_1042 and v_u_1042[v_u_1041 + 4]) then
		return v_u_986
	end
	local v_u_1044 = p_u_977 and (not v_u_987.compactPoseAtlas and v_u_1042[v_u_1041 + 16]) and 16 or 4
	local v1045 = 1
	for v1046 = 1, v_u_1044 do
		local v1047 = v_u_1042[v_u_1041 + v1046]
		local v1048 = v1047.w
		local v1049 = v1047.h
		v1045 = math.max(v1045, v1048, v1049)
	end
	local v_u_1050 = p_u_975 / v1045
	local v_u_1051
	if p978 then
		v_u_1051 = v_u_12(v_u_988, v_u_1041 + 1)
	end
	if v_u_1051 and v_u_986.Image ~= v_u_1051.id then
		v_u_1051 = nil
	end
	local v_u_1052 = p978 == "featured" and v_u_1051
	if v_u_1052 then
		if v_u_1050 > 2 then
			v_u_1052 = v_u_1051.h > v_u_1042[v_u_1041 + 1].h
		else
			v_u_1052 = false
		end
	end
	local function v_u_1058(p1053, p1054) -- name: display
		-- upvalues: (ref) v_u_1042, (ref) v_u_1051, (copy) v_u_986, (copy) v_u_1050, (copy) p_u_973, (copy) p_u_975, (copy) p_u_974
		local v1055 = v_u_1042[p1053]
		local v1056 = p1054 or 1
		local v1057
		if v_u_1051 and v_u_986.Image == v_u_1051.id then
			v1057 = v_u_1051 or v1055
		else
			v1057 = v1055
		end
		v_u_986.ImageRectOffset = Vector2.new(v1057.x, v1057.y)
		v_u_986.ImageRectSize = Vector2.new(v1057.w, v1057.h)
		v_u_986.Size = UDim2.fromOffset(v1055.w * v_u_1050 / v1056, v1055.h * v_u_1050 * v1056)
		v_u_986.AnchorPoint = Vector2.new((v1055.px or v1055.w * 0.5) / v1055.w, (v1055.py or v1055.h) / v1055.h)
		v_u_986.Position = UDim2.fromOffset(p_u_973 + p_u_975 * 0.5, p_u_974 + p_u_975)
		v_u_986:SetAttribute("IdleFrame", p1053)
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_1058, (copy) v_u_1041, (ref) v_u_1051, (copy) v_u_987, (copy) v_u_1052, (ref) v_u_1042, (ref) v_u_1, (copy) v_u_988, (copy) v_u_986, (copy) p_u_977, (copy) v_u_1044, (copy) p_u_973, (copy) p_u_975, (copy) p_u_974
		v_u_1058(v_u_1041 + 1)
		if v_u_1051 and not (v_u_987.compactPoseAtlas or v_u_1052) then
			local v1059 = v_u_1042[v_u_1041 + 1]
			local v1060 = Instance.new("ImageLabel")
			v1060.Name = "IdleStrip"
			v1060.BackgroundTransparency = 1
			v1060.ImageTransparency = 0.999
			v1060.ResampleMode = Enum.ResamplerMode.Pixelated
			v1060.ImageRectOffset = Vector2.new(v1059.x, v1059.y)
			v1060.ImageRectSize = Vector2.new(v1059.w, v1059.h)
			v1060.Size = UDim2.fromScale(1, 1)
			v1060.Image = v_u_1.Assets[v_u_988]
			v1060.Parent = v_u_986
			local v1061 = os.clock() + 8
			while v_u_986.Parent and (v_u_986.Image == v_u_1051.id and (not v1060.IsLoaded and os.clock() < v1061)) do
				task.wait(0.04)
			end
			if v1060.IsLoaded then
				task.wait(0.06)
			end
			if not v_u_986.Parent or v_u_986:GetAttribute("PortraitArt") ~= v_u_988 then
				v1060:Destroy()
				return
			end
			if v_u_986.Image == v_u_1051.id then
				if not v1060.IsLoaded then
					v1060:Destroy()
					return
				end
				v_u_986.Image = v1060.Image
			end
			v_u_1051 = nil
			v_u_1058(v_u_1041 + 1)
			v1060:Destroy()
		end
		if p_u_977 then
			while v_u_986.Parent and not v_u_986:GetAttribute("ShowcaseStarted") do
				task.wait(0.04)
			end
			local v1062 = (v_u_1044 == 16 and 12 or 0) + v_u_1041
			for v1063, v1064 in ipairs({
				0.11,
				0.19,
				0.23,
				0.2
			}) do
				if not v_u_986.Parent then
					return
				end
				v_u_1058(v1062 + v1063)
				v_u_986:SetAttribute("ShowcasePose", v1063)
				task.wait(v1064)
			end
		end
		while v_u_986.Parent do
			if v_u_1052 and v_u_986.Image == v_u_1051.id then
				local v1065 = os.clock() * 2.6
				local v1066 = math.sin(v1065) * 1.5 + 1.5
				local v1067 = math.round(v1066)
				v_u_986.Position = UDim2.fromOffset(p_u_973 + p_u_975 * 0.5, p_u_974 + p_u_975 - v1067)
			elseif v_u_987.compactPoseAtlas then
				local v1068 = v_u_1058
				local v1069 = v_u_1041 + 1
				local v1070 = os.clock() * 3.2
				v1068(v1069, math.sin(v1070) * 0.016 + 1)
			else
				local v1071 = v_u_1058
				local v1072 = v_u_1041
				local v1073 = os.clock() * 5
				v1071(v1072 + math.floor(v1073) % 4 + 1)
			end
			task.wait(0.13)
		end
	end)
	return v_u_986
end
v_u_20.Tooltips = {}
function v_u_20.HideTooltip() -- name: HideTooltip
	-- upvalues: (copy) v_u_20
	v_u_20.pendingTooltip = nil
	local v1074 = v_u_20.activeTooltip
	if v1074 then
		v1074.tip.Visible = false
	end
	v_u_20.activeTooltip = nil
	if v_u_20.tooltipFollow then
		v_u_20.tooltipFollow:Disconnect()
		v_u_20.tooltipFollow = nil
	end
end
function v_u_20.Tooltip(p_u_1075, p1076, p1077, p1078, p1079) -- name: Tooltip
	-- upvalues: (copy) v_u_20
	local v_u_1080 = p_u_1075:FindFirstAncestorOfClass("ScreenGui")
	local v1081
	if v_u_1080 then
		v1081 = v_u_1080:FindFirstChild("NativeModalOverlay")
	else
		v1081 = v_u_1080
	end
	local v1082 = not (v1081 and p_u_1075:IsDescendantOf(v1081) and v1081) and v_u_1080
	if v1082 then
		v1082 = v_u_1080:FindFirstChild("Canvas")
	end
	local v_u_1083 = p1079 or v1082
	assert(v_u_1083, "Tooltip requires the game canvas")
	local v_u_1084 = v_u_1083:FindFirstChild("TooltipLayer")
	if not v_u_1084 then
		v_u_1084 = v_u_20.Frame(v_u_1083, "TooltipLayer", 0, 0, 1280, 720, v_u_20.C.bg)
		v_u_1084.Size = UDim2.fromScale(1, 1)
		v_u_1084.BackgroundTransparency = 1
		v_u_1084.ZIndex = 5000
	end
	local v_u_1085 = v_u_20.FitText(v_u_1084, p1076 or "", 10, 10, p1077 or 410, p1078 or 70, 12, v_u_20.C.silver, nil, nil, nil, nil, true)
	v_u_1085.Name = "Tooltip"
	v_u_1085.BackgroundColor3 = v_u_20.C.bg
	v_u_1085.BackgroundTransparency = 0
	v_u_1085.BorderSizePixel = 2
	v_u_1085.BorderColor3 = v_u_20.C.cyan
	v_u_1085.Visible = false
	local v1086 = Instance.new("UIPadding")
	v1086.PaddingLeft = UDim.new(0, 10)
	v1086.PaddingRight = UDim.new(0, 10)
	v1086.PaddingTop = UDim.new(0, 5)
	v1086.PaddingBottom = UDim.new(0, 5)
	v1086.Parent = v_u_1085
	local v_u_1087 = {
		["tip"] = v_u_1085,
		["anchor"] = p_u_1075
	}
	v_u_20.Tooltips[p_u_1075] = v_u_1087
	local function v_u_1106() -- name: place
		-- upvalues: (copy) p_u_1075, (ref) v_u_20, (copy) v_u_1080, (ref) v_u_1083, (copy) v_u_1085
		if p_u_1075.Parent then
			local v1088 = p_u_1075
			local v1089 = p_u_1075.AbsolutePosition + p_u_1075.AbsoluteSize / 2
			while v1088 and v1088 ~= v_u_1080 do
				if v1088:IsA("GuiObject") then
					if not v1088.Visible then
						v_u_20.HideTooltip()
						return
					end
					if v1088.ClipsDescendants and (v1089.X < v1088.AbsolutePosition.X or (v1089.Y < v1088.AbsolutePosition.Y or (v1089.X > v1088.AbsolutePosition.X + v1088.AbsoluteSize.X or v1089.Y > v1088.AbsolutePosition.Y + v1088.AbsoluteSize.Y))) then
						v_u_20.HideTooltip()
						return
					end
				end
				v1088 = v1088.Parent
			end
			local v1090
			if v_u_1083:GetAttribute("NativeCoordinates") then
				v1090 = 1
			else
				local v1091 = v_u_1083.AbsoluteSize.X
				local v1092 = v_u_1083.Size.X.Offset
				v1090 = v1091 / math.max(1, v1092)
			end
			local v1093 = (p_u_1075.AbsolutePosition - v_u_1083.AbsolutePosition) / v1090
			local v1094 = v_u_1085.Size.X.Offset
			local v1095 = v_u_1085.Size.Y.Offset
			local v1096 = v_u_1083.AbsoluteSize / v1090
			local v1097 = v1093.X + (p_u_1075.AbsoluteSize.X / v1090 - v1094) / 2
			local v1098 = v1096.X - v1094 - 8
			local v1099 = math.max(8, v1098)
			local v1100 = math.clamp(v1097, 8, v1099)
			local v1101 = v1093.Y - v1095 - 10
			if v1101 < 70 then
				v1101 = v1093.Y + p_u_1075.AbsoluteSize.Y / v1090 + 10
			end
			local v1102 = UDim2.fromOffset
			local v1103 = v1096.Y - v1095 - 8
			local v1104 = math.max(8, v1103)
			local v1105 = v1102(v1100, (math.clamp(v1101, 8, v1104)))
			if v_u_1085.Position ~= v1105 then
				v_u_1085.Position = v1105
			end
		else
			v_u_20.HideTooltip()
		end
	end
	function v_u_1087.Show() -- name: Show
		-- upvalues: (copy) p_u_1075, (ref) v_u_1084, (copy) v_u_1085, (ref) v_u_20, (copy) v_u_1087, (copy) v_u_1106
		if p_u_1075.Parent and v_u_1084.Parent then
			if not v_u_1085.Parent then
				v_u_1085.Parent = v_u_1084
			end
			v_u_20.HideTooltip()
			v_u_20.activeTooltip = v_u_1087
			v_u_1085.Visible = true
			v_u_1106()
			if v_u_20.activeTooltip then
				v_u_20.tooltipFollow = game:GetService("RunService").RenderStepped:Connect(v_u_1106)
			end
		end
	end
	function v_u_1087.Hide() -- name: Hide
		-- upvalues: (ref) v_u_20, (copy) v_u_1087
		if v_u_20.pendingTooltip and v_u_20.pendingTooltip.owner == v_u_1087 then
			v_u_20.pendingTooltip = nil
		end
		if v_u_20.activeTooltip == v_u_1087 then
			v_u_20.HideTooltip()
		end
	end
	function v_u_1087.Toggle() -- name: Toggle
		-- upvalues: (ref) v_u_20, (copy) v_u_1087
		if v_u_20.activeTooltip == v_u_1087 then
			v_u_1087.Hide()
		else
			v_u_1087.Show()
		end
	end
	if p_u_1075.Name == "StatusHelp" then
		p_u_1075.MouseEnter:Connect(function()
			-- upvalues: (ref) v_u_20, (copy) v_u_1087, (copy) p_u_1075, (ref) v_u_1083
			if v_u_20.activeTooltip ~= v_u_1087 then
				local v_u_1107 = {
					["owner"] = v_u_1087
				}
				v_u_20.pendingTooltip = v_u_1107
				task.delay(0.075, function()
					-- upvalues: (ref) v_u_20, (copy) v_u_1107, (ref) p_u_1075, (ref) v_u_1083, (ref) v_u_1087
					if v_u_20.pendingTooltip == v_u_1107 then
						v_u_20.pendingTooltip = nil
						if p_u_1075.Parent and (p_u_1075.Parent.Visible and v_u_1083.Parent) then
							if not (v_u_1083:FindFirstChild("ModalOverlay") or v_u_1083.Parent:FindFirstChild("NativeModalOverlay")) then
								if p_u_1075.GuiState == Enum.GuiState.Hover then
									v_u_1087.Show()
								end
							end
						else
							return
						end
					else
						return
					end
				end)
			end
		end)
	else
		p_u_1075.MouseEnter:Connect(v_u_1087.Show)
	end
	p_u_1075.MouseLeave:Connect(v_u_1087.Hide)
	p_u_1075.Destroying:Connect(function()
		-- upvalues: (copy) v_u_1087, (copy) v_u_1085, (ref) v_u_20, (copy) p_u_1075
		v_u_1087.Hide()
		v_u_1085:Destroy()
		v_u_20.Tooltips[p_u_1075] = nil
	end)
	return v_u_1087
end
v_u_20.HunterMarks = "rbxassetid://71995476105699"
function v_u_20.StarFit(p1108, p1109, p1110) -- name: StarFit
	local v1111 = math.floor(p1109)
	local v1112 = math.max(1, v1111)
	local v1113 = math.floor(p1110)
	local v1114 = math.max(p1108, v1113)
	if p1108 < 2 then
		return math.min(v1112, v1114), v1112, math.min(v1112, v1114)
	end
	local v1115 = v1114 / (1 + 0.72 * (p1108 - 1))
	local v1116 = math.floor(v1115)
	local v1117 = math.min(v1112, v1116)
	while v1117 > 1 do
		local v1118 = v1117 * 0.7
		if v1114 >= v1117 + math.ceil(v1118) * (p1108 - 1) then
			break
		end
		v1117 = v1117 - 1
	end
	local v1119 = v1117 * 0.72
	local v1120 = math.round(v1119)
	local v1121 = (v1114 - v1117) / (p1108 - 1)
	local v1122 = math.floor(v1121)
	local v1123 = math.min(v1120, v1122)
	local v1124 = math.max(1, v1123)
	return v1117, v1124, v1117 + (p1108 - 1) * v1124
end
function v_u_20.FitBadges(p1125, p1126) -- name: FitBadges
	-- upvalues: (copy) v_u_20
	local v1127 = p1125:GetAttribute("StarRank")
	if v1127 < 8 then
		local v1128 = p1125.Size.Y.Offset
		local v1129 = v1128 * 2 + 8
		local v1130, v1131, v1132 = v_u_20.StarFit(v1127, v1128, p1126 - v1129)
		p1125.Size = UDim2.fromOffset(v1129 + v1132, v1128)
		for v1133 = 1, v1127 do
			local v1134 = p1125["RankStar_" .. v1133]
			local v1135 = UDim2.fromOffset
			local v1136 = v1129 + (v1133 - 1) * v1131
			local v1137 = (v1128 - v1130) / 2
			v1134.Position = v1135(v1136, (math.floor(v1137)))
			v1134.Size = UDim2.fromOffset(v1130, v1130)
		end
	end
end
local function v_u_1143(p1138, p1139, p1140) -- name: badgeRoom
	local v1141 = 1
	local v1142 = 0
	while p1138 and p1138:IsA("GuiObject") do
		v1142 = v1142 + p1138.Size.X.Offset * v1141
		v1141 = v1141 * p1138.Size.X.Scale
		if v1141 == 0 then
			return v1142 - p1139 - 5
		end
		p1138 = p1138.Parent
	end
	return p1140
end
function v_u_20.Badges(p1144, p1145, p1146, p1147, p1148, p1149, p1150, p1151) -- name: Badges
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (copy) v_u_1143
	local v1152 = v_u_1.Heroes[p1145]
	local v1153 = v_u_20.Frame(p1144, "RoleElementStars", p1147, p1148, p1149 * 4, p1149, v_u_20.C.bg)
	v1153.BackgroundTransparency = 1
	v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.RoleIcons[v1152.role], 0, 0, p1149)
	if v1152.element2 then
		local v1154, v1155, v1156, v1157
		if v_u_1.StarRank(p1145, p1146) >= 8 then
			local v1158 = (p1149 * 2 - 6) / 2
			v1154 = math.floor(v1158)
			if v1154 then
				v1155 = (p1149 - v1154) / 2
				v1156 = math.floor(v1155)
				v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element], p1149 + 2, v1156, v1154).Name = "PrimaryElement"
				v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element2], p1149 + 3 + v1154, v1156, v1154).Name = "SecondaryElement"
			else
				v1157 = (p1149 + 2) / 2
				v1154 = math.floor(v1157)
				v1155 = (p1149 - v1154) / 2
				v1156 = math.floor(v1155)
				v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element], p1149 + 2, v1156, v1154).Name = "PrimaryElement"
				v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element2], p1149 + 3 + v1154, v1156, v1154).Name = "SecondaryElement"
			end
		else
			v1157 = (p1149 + 2) / 2
			v1154 = math.floor(v1157)
			v1155 = (p1149 - v1154) / 2
			v1156 = math.floor(v1155)
			v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element], p1149 + 2, v1156, v1154).Name = "PrimaryElement"
			v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element2], p1149 + 3 + v1154, v1156, v1154).Name = "SecondaryElement"
		end
	else
		v_u_20.Icon(v1153, v_u_1.Assets.Badges, v_u_1.ElementIcons[v1152.element], p1149 + 3, 0, p1149)
	end
	local v1159 = v_u_1.StarRank(p1145, p1146)
	v1153:SetAttribute("StarRank", v1159)
	v1153:SetAttribute("StarStyle", v_u_1.StarStyleNames[v1159])
	if v1159 == 8 then
		local v1160 = v_u_20.Icon(v1153, v_u_20.HunterMarks, 4, v1152.element2 and p1149 * 3 or p1149 * 2 + 8, 0, p1149)
		v1160.Name = "RankEmblem"
		v1160:SetAttribute("Rank", v1159)
	elseif v1159 > 8 then
		local v1161 = v_u_20.Frame(v1153, "RankEmblem", v1152.element2 and p1149 * 3 or p1149 * 2 + 8, 0, p1149, p1149, v_u_20.C.bg)
		v1161.BackgroundTransparency = 1
		v1161:SetAttribute("Rank", v1159)
		local v1162 = v1159 == 9 and v_u_20.C.cyan or v_u_20.C.pink
		for v1163, v1164 in ipairs({
			{
				0.38,
				0,
				0.24,
				1
			},
			{
				0,
				0.38,
				1,
				0.24
			},
			{
				0.18,
				0.18,
				0.64,
				0.64
			},
			{
				0.3,
				0.3,
				0.4,
				0.4
			},
			{
				0.42,
				0.12,
				0.16,
				0.76
			},
			{
				0.12,
				0.42,
				0.76,
				0.16
			}
		}) do
			local v1165 = v_u_20.Frame(v1161, "Pixel", v1164[1] * p1149, v1164[2] * p1149, v1164[3] * p1149, v1164[4] * p1149, v1162)
			local v1166
			if v1163 == 4 then
				v1166 = v_u_20.C.silver or v1162
			else
				v1166 = v1162
			end
			v1165.BackgroundColor3 = v1166
		end
	else
		for v1167 = 1, v1159 do
			v_u_20.Icon(v1153, v_u_20.HunterMarks, v_u_1.StarStyle[v1159] or 0, 0, 0, p1149).Name = "RankStar_" .. v1167
		end
		local v1168 = p1151 or v_u_1143(p1144, p1147, p1149 * 9 + 14)
		v_u_20.FitBadges(v1153, v1168)
	end
	local v_u_1169 = Instance.new("TextButton")
	v_u_1169.Name = "ExplainBadges"
	v_u_1169.BackgroundTransparency = 1
	v_u_1169.Text = ""
	v_u_1169.Size = UDim2.fromScale(1, 1)
	v_u_1169.ZIndex = v1153.ZIndex + 5
	v_u_1169.Parent = v1153
	local v1170 = p1150 or v_u_20.Tooltip(v_u_1169, string.upper(v1152.role) .. " / " .. v_u_1.ElementName(v1152) .. " / " .. (v1159 >= 8 and v_u_1.Rarity[v1152.r].name or v1159 .. " STARS") .. "\nDUPLICATE GRADE IS SEPARATE (+0 TO +5)", 430, 68).Toggle
	v_u_20.Actions[v_u_1169] = v1170
	v_u_1169.Activated:Connect(v1170)
	v_u_1169.Destroying:Connect(function()
		-- upvalues: (ref) v_u_20, (copy) v_u_1169
		v_u_20.Actions[v_u_1169] = nil
	end)
	return v1153
end
function v_u_20.Input(p1171, p1172, p1173, p1174, p1175, p1176) -- name: Input
	-- upvalues: (copy) v_u_20
	local v1177 = v_u_20.Panel(p1171, "Input", p1173, p1174, p1175, p1176)
	local v1178 = Instance.new("TextBox")
	v1178.Name = "InputText"
	v1178.PlaceholderText = p1172
	v1178.Text = ""
	v1178.ClearTextOnFocus = false
	v1178.TextSize = 16
	v1178.TextColor3 = v_u_20.C.silver
	v1178.BackgroundTransparency = 1
	v1178.Size = UDim2.fromScale(1, 1)
	v1178.ZIndex = v1177.ZIndex + 1
	v1178:AddTag("Readable")
	v1178.Parent = v1177
	return v1178
end
function v_u_20.Scroll(p1179, p1180, p1181, p1182, p1183, p1184) -- name: Scroll
	-- upvalues: (copy) v_u_20
	local v1185 = Instance.new("ScrollingFrame")
	v1185.Name = "Scroll"
	v1185.BackgroundTransparency = 1
	v1185.BorderSizePixel = 0
	v1185.Position = UDim2.fromOffset(p1180, p1181)
	v1185.Size = UDim2.fromOffset(p1182, p1183)
	v1185.CanvasSize = UDim2.fromOffset(0, p1184)
	v1185.ScrollBarThickness = 5
	v1185.ScrollBarImageColor3 = v_u_20.C.cyan
	v1185.ZIndex = p1179.ZIndex + 1
	v1185.Parent = p1179
	return v1185
end
local v_u_1186 = setmetatable({}, {
	["__mode"] = "k"
})
function v_u_20.CancelRows(p1187) -- name: CancelRows
	-- upvalues: (copy) v_u_1186
	local v1188 = v_u_1186[p1187]
	if v1188 then
		if v1188.connection then
			v1188.connection:Disconnect()
		end
		v1188.cleanup:Disconnect()
		v_u_1186[p1187] = nil
	end
end
function v_u_20.CancelRowsUnder(p1189) -- name: CancelRowsUnder
	-- upvalues: (copy) v_u_1186, (copy) v_u_20
	for v1190 in pairs(v_u_1186) do
		if not v1190:IsDescendantOf(p1189) then
			continue
		end
		v_u_20.CancelRows(v1190)
	end
end
function v_u_20.MenuSteps(p_u_1191) -- name: MenuSteps
	local v_u_1192 = p_u_1191.overlay
	local v_u_1193 = {}
	p_u_1191.menuBuild = v_u_1193
	return function()
		-- upvalues: (copy) p_u_1191, (copy) v_u_1193, (copy) v_u_1192
		task.wait()
		local v1194
		if p_u_1191.menuBuild == v_u_1193 and p_u_1191.overlay == v_u_1192 then
			v1194 = v_u_1192.Parent ~= nil
		else
			v1194 = false
		end
		return v1194
	end
end
function v_u_20.MountRows(p_u_1195, p_u_1196, p_u_1197, p_u_1198, p_u_1199, p1200, p_u_1201, p_u_1202, p_u_1203) -- name: MountRows
	-- upvalues: (copy) v_u_20, (copy) v_u_1186
	v_u_20.CancelRows(p_u_1195)
	local v_u_1204 = {}
	v_u_1186[p_u_1195] = v_u_1204
	v_u_1204.cleanup = p_u_1195.Destroying:Once(function()
		-- upvalues: (ref) v_u_1186, (copy) p_u_1195, (copy) v_u_1204
		if v_u_1186[p_u_1195] == v_u_1204 then
			v_u_1186[p_u_1195] = nil
		end
		if v_u_1204.connection then
			v_u_1204.connection:Disconnect()
		end
	end)
	local v_u_1205 = {}
	local function v_u_1243(p1206) -- name: update
		-- upvalues: (copy) p_u_1195, (ref) v_u_1186, (copy) v_u_1204, (copy) p_u_1203, (copy) p_u_1198, (copy) p_u_1201, (copy) p_u_1197, (copy) v_u_1205, (copy) p_u_1196, (copy) p_u_1199, (copy) p_u_1202
		if p_u_1195.Parent and v_u_1186[p_u_1195] == v_u_1204 then
			local v1207, v1208
			if p_u_1203 == nil then
				local v1209 = p_u_1195.AbsoluteCanvasSize.Y
				local v1210 = p_u_1195.CanvasSize.Y.Offset
				local v1211 = v1209 / math.max(1, v1210)
				local v1212 = v1211 <= 0 and 1 or v1211
				local v1213 = p_u_1195.CanvasPosition.Y / v1212 / p_u_1198
				v1207 = math.floor(v1213)
				local v1214 = (p_u_1195.CanvasPosition.Y / v1212 + p_u_1195.Size.Y.Offset) / p_u_1198
				v1208 = math.ceil(v1214) - 1
			else
				local v1215 = p_u_1195.CanvasPosition.X
				if v1215 > 0 then
					local v1216 = p_u_1195.AbsoluteCanvasSize.X
					local v1217 = p_u_1195.CanvasSize.X.Offset
					local v1218 = v1216 / math.max(1, v1217)
					if v1218 > 0 then
						v1215 = v1215 / v1218
					end
				end
				local v1219 = math.max(0, v1215) - p_u_1203
				local v1220 = v1219 / p_u_1198
				local v1221 = math.floor(v1220) - 1
				v1207 = math.max(0, v1221)
				local v1222 = (v1219 + p_u_1195.Size.X.Offset) / p_u_1198
				v1208 = math.ceil(v1222)
			end
			if p_u_1201 then
				local v1223 = v_u_1204
				v_u_1204.first = v1207
				v1223.last = v1208
				v_u_1204.trimAt = os.clock() + 0.065
				if not v_u_1204.trimming then
					v_u_1204.trimming = true
					task.delay(0.065, function()
						-- upvalues: (ref) v_u_1186, (ref) p_u_1195, (ref) v_u_1204, (ref) p_u_1197, (ref) v_u_1205, (ref) p_u_1196, (ref) p_u_1201
						while v_u_1186[p_u_1195] == v_u_1204 and p_u_1195.Parent do
							local v1224 = v_u_1204.trimAt - os.clock()
							if v1224 > 0 then
								task.wait(v1224)
							else
								local v1225 = 3 / p_u_1197
								local v1226 = math.floor(v1225)
								local v1227 = math.max(1, v1226)
								local v1228 = 0
								for v1229 in pairs(v_u_1205) do
									if v1229 >= v_u_1204.first - 3 and v_u_1204.last + 3 >= v1229 then
										continue
									end
									v_u_1205[v1229] = nil
									local v1230 = v1229 * p_u_1197 + 1
									local v1231 = p_u_1196
									local v1232 = (v1229 + 1) * p_u_1197
									for v1233 = v1230, math.min(v1231, v1232) do
										p_u_1201(v1233)
									end
									v1228 = v1228 + 1
									if v1228 ~= v1227 then
										break
									end
								end
								if v1228 < v1227 then
									break
								end
								task.wait()
							end
						end
						v_u_1204.trimming = false
					end)
				end
			end
			local v1234
			if p1206 then
				v1234 = os.clock() + 0.0016
			else
				v1234 = p1206
			end
			local v1235 = math.max(0, v1207)
			local v1236 = p_u_1196 / p_u_1197
			local v1237 = math.ceil(v1236) - 1
			for v1238 = v1235, math.min(v1208, v1237) do
				if v_u_1205[v1238] == true then
					continue
				end
				local v1239 = p_u_1196
				local v1240 = (v1238 + 1) * p_u_1197
				local v1241 = math.min(v1239, v1240)
				for v1242 = (v_u_1205[v1238] or v1238 * p_u_1197) + 1, v1241 do
					p_u_1199(v1242)
					v_u_1205[v1238] = v1242 == v1241 and true or v1242
					if v1234 and v1234 <= os.clock() then
						return true
					end
					if not (p1206 and p_u_1202) then
						continue
					end
					p1206 = p1206 - 1
					if p1206 ~= 0 then
						continue
					end
					return true
				end
				if not p1206 or p_u_1202 then
					continue
				end
				p1206 = p1206 - 1
				if p1206 ~= 0 then
					continue
				end
				return true
			end
		end
	end
	local v_u_1244 = p_u_1202 or (type(p1200) == "number" and p1200 and p1200 or (p1200 and 1 or nil))
	local function v1245() -- name: schedule
		-- upvalues: (copy) v_u_1204, (ref) v_u_1186, (copy) p_u_1195, (copy) v_u_1243, (copy) v_u_1244
		if not v_u_1204.worker and v_u_1186[p_u_1195] == v_u_1204 then
			v_u_1204.worker = true
			task.spawn(function()
				-- upvalues: (ref) v_u_1186, (ref) p_u_1195, (ref) v_u_1204, (ref) v_u_1243, (ref) v_u_1244
				task.wait()
				if v_u_1186[p_u_1195] == v_u_1204 and p_u_1195.Parent then
					if v_u_1243(v_u_1244 or 1) then
						continue
					end
					v_u_1204.worker = false
				end
			end)
		end
	end
	local v1246 = p1200 == "nextFrame" and true or v_u_1243(v_u_1244)
	if p_u_1203 == nil then
		local v1247 = p_u_1195.Size.Y.Offset / p_u_1198
		if p_u_1197 * math.ceil(v1247) < p_u_1196 then
			v_u_1204.connection = p_u_1195:GetPropertyChangedSignal("CanvasPosition"):Connect(v1245)
		end
	else
		v_u_1204.connection = p_u_1195:GetPropertyChangedSignal("CanvasPosition"):Connect(v1245)
	end
	if (v1246 or v_u_1204.connection) and not v_u_1204.worker then
		if v_u_1186[p_u_1195] ~= v_u_1204 then
			return
		end
		v_u_1204.worker = true
		task.spawn(function()
			-- upvalues: (ref) v_u_1186, (copy) p_u_1195, (copy) v_u_1204, (copy) v_u_1243, (copy) v_u_1244
			task.wait()
			if v_u_1186[p_u_1195] == v_u_1204 and p_u_1195.Parent then
				if v_u_1243(v_u_1244 or 1) then
					continue
				end
				v_u_1204.worker = false
			end
		end)
	end
end
function v_u_20.ScrollToItem(p_u_1248, p_u_1249, p_u_1250) -- name: ScrollToItem
	local function v_u_1256() -- name: align
		-- upvalues: (copy) p_u_1248, (copy) p_u_1249, (copy) p_u_1250
		if p_u_1248.Parent then
			local v1251 = p_u_1248.AbsoluteCanvasSize.Y
			local v1252 = p_u_1248.CanvasSize.Y.Offset
			local v1253 = v1251 / math.max(1, v1252)
			local v1254 = (p_u_1249 + 0.5) * p_u_1250 - p_u_1248.Size.Y.Offset * 0.5
			local v1255 = math.max(0, v1254)
			p_u_1248.CanvasPosition = Vector2.new(0, v1255 * v1253)
		end
	end
	v_u_1256()
	local v_u_1257 = p_u_1248.CanvasPosition
	if p_u_1249 > 0 then
		task.delay(0.22, function()
			-- upvalues: (copy) p_u_1248, (copy) v_u_1257, (copy) v_u_1256
			if p_u_1248.Parent and p_u_1248.CanvasPosition == v_u_1257 then
				v_u_1256()
			end
		end)
	end
end
function v_u_20.CoverBattle(p_u_1258, p_u_1259) -- name: CoverBattle
	local v_u_1260 = p_u_1258.field
	if v_u_1260 and (v_u_1260.Visible or p_u_1258.battleCover) then
		local function v1262() -- name: syncCover
			-- upvalues: (copy) p_u_1258, (copy) p_u_1259, (copy) v_u_1260
			local v1261
			if p_u_1258.battleCover == p_u_1259 then
				v1261 = p_u_1259.Name == "ClosingMenu"
			else
				v1261 = false
			end
			if (v1261 or p_u_1258.overlay == p_u_1259 and p_u_1259.Active) and (p_u_1259.Parent and (p_u_1259.Visible and p_u_1259.BackgroundTransparency == 0)) then
				if p_u_1258.battleCover ~= p_u_1259 then
					p_u_1258.battleCover = p_u_1259
					v_u_1260.Visible = false
					p_u_1258:RefreshBattleCards()
					return
				end
			elseif p_u_1258.battleCover == p_u_1259 then
				p_u_1258.battleCover = nil
				if v_u_1260.Parent and p_u_1258.gui.Parent then
					v_u_1260.Visible = true
					p_u_1258:RefreshBattleCards()
				end
			end
		end
		p_u_1259:GetPropertyChangedSignal("Active"):Connect(v1262)
		p_u_1259:GetPropertyChangedSignal("Visible"):Connect(v1262)
		p_u_1259:GetPropertyChangedSignal("BackgroundTransparency"):Connect(v1262)
		p_u_1259.Destroying:Once(function() -- name: uncover
			-- upvalues: (copy) p_u_1258, (copy) p_u_1259, (copy) v_u_1260
			if p_u_1258.battleCover == p_u_1259 then
				p_u_1258.battleCover = nil
				if v_u_1260.Parent and p_u_1258.gui.Parent then
					v_u_1260.Visible = true
					p_u_1258:RefreshBattleCards()
				end
			end
		end)
		v1262()
	end
end
function v_u_20.Theme(p_u_1263) -- name: Theme
	-- upvalues: (ref) v_u_161, (copy) v_u_1
	local v1264 = Instance.new("StyleSheet")
	v1264.Name = "HunterTheme"
	v1264.Parent = p_u_1263
	for _, v1265 in ipairs({ "TextLabel", "TextButton", "TextBox" }) do
		local v1266 = Instance.new("StyleRule")
		v1266.Selector = v1265
		v1266:SetProperties({
			["FontFace"] = nil,
			["TextStrokeColor3"] = nil,
			["TextStrokeTransparency"] = 0,
			["FontFace"] = Font.fromEnum(Enum.Font.Arcade),
			["TextStrokeColor3"] = Color3.fromHex("030817")
		})
		v1266.Parent = v1264
	end
	local v_u_1267 = Instance.new("StyleRule")
	v_u_1267.Selector = ".Readable::UIStroke"
	v_u_1267:SetProperties({
		["Color"] = nil,
		["Thickness"] = 1.8,
		["LineJoinMode"] = nil,
		["ApplyStrokeMode"] = nil,
		["Color"] = Color3.fromHex("100d23"),
		["LineJoinMode"] = Enum.LineJoinMode.Miter,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Contextual
	})
	v_u_1267.Parent = v1264
	local function v1286() -- name: outlineSize
		-- upvalues: (copy) p_u_1263, (ref) v_u_161, (copy) v_u_1267
		local v1268 = p_u_1263.AbsoluteSize
		local v1269 = p_u_1263:GetAttribute("ThaiText")
		if v1269 then
			v1269 = v1268.Y < 550 and true or v1268.X < 950
		end
		local v1270
		if p_u_1263:GetAttribute("ThaiText") == true then
			v1270 = not v1269
		else
			v1270 = false
		end
		if v1270 ~= v_u_161 then
			local v1271 = v_u_161
			v_u_161 = v1270
			for _, v1272 in p_u_1263:GetDescendants() do
				if not v1272:IsA("UITextSizeConstraint") then
					continue
				end
				local v1273 = v1272:GetAttribute("MenuBaseSize")
				if not v1273 then
					continue
				end
				local v1274 = v1272.MaxTextSize
				local v1275
				if v1271 and v1273 <= 30 then
					local v1276 = v1273 + 5
					local v1277 = v1273 * 1.25
					local v1278 = math.round(v1277)
					v1275 = math.min(v1276, v1278)
				else
					v1275 = v1273
				end
				if v1274 ~= v1275 then
					continue
				end
				if v1270 and v1273 <= 30 then
					local v1279 = v1273 + 5
					local v1280 = v1273 * 1.25
					local v1281 = math.round(v1280)
					v1273 = math.min(v1279, v1281)
				end
				v1272.MaxTextSize = v1273
			end
		end
		local v1282 = v_u_1267
		local v1283 = "Thickness"
		local v1284
		if v1269 then
			local v1285 = v1268.Y / 360
			v1284 = math.clamp(v1285, 0.85, 1.35) or 1.8
		else
			v1284 = 1.8
		end
		v1282:SetProperty(v1283, v1284)
	end
	p_u_1263:GetAttributeChangedSignal("ThaiText"):Connect(v1286)
	p_u_1263:GetPropertyChangedSignal("AbsoluteSize"):Connect(v1286)
	v1286()
	local v1287 = Instance.new("StyleRule")
	v1287.Selector = ".Readable"
	v1287:SetProperties({
		["TextStrokeTransparency"] = 1
	})
	v1287.Parent = v1264
	local v1288 = Instance.new("StyleRule")
	v1288.Selector = "TextButton:Hover"
	v1288:SetProperties({
		["BackgroundTransparency"] = 0
	})
	v1288.Parent = v1264
	local v1289 = Instance.new("StyleRule")
	v1289.Selector = "TextButton:Press"
	v1289:SetProperties({
		["BackgroundTransparency"] = 0
	})
	v1289.Parent = v1264
	local v1290 = Instance.new("StyleLink")
	v1290.StyleSheet = v1264
	v1290.Parent = p_u_1263
	local v1291, v1292 = pcall(function()
		-- upvalues: (copy) p_u_1263
		require(script.Parent.ThaiLocalization).Install(p_u_1263)
	end)
	if not v1291 then
		warn("In-game localization unavailable", v1292)
	end
	if v_u_1.UD1Studio then
		require(script.Parent.UD1Locale).install()
	end
	require(script.Parent.HudTypography).bind(p_u_1263)
end
function v_u_20.Pop(p1293) -- name: Pop
	-- upvalues: (copy) v_u_2
	local v1294 = p1293:FindFirstChild("MenuPop") or Instance.new("UIScale")
	v1294.Name = "MenuPop"
	v1294.Parent = p1293
	local v1295 = p1293:GetAttribute("MenuScale") or 1
	v1294.Scale = v1295 * 0.98
	v_u_2:Create(v1294, TweenInfo.new(0.095, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		["Scale"] = v1295
	}):Play()
end
function v_u_20.Number(p1296) -- name: Number
	if p1296 >= 1000000000 then
		return string.format("%.1fB", p1296 / 1000000000)
	end
	if p1296 >= 1000000 then
		return string.format("%.1fM", p1296 / 1000000)
	end
	if p1296 >= 10000 then
		return string.format("%.1fK", p1296 / 1000)
	end
	local v1297 = math.floor(p1296)
	return tostring(v1297)
end
function v_u_20.Integer(p1298) -- name: Integer
	local v1299 = string.format
	local v1300 = math.abs(p1298 or 0)
	local v1301 = v1299("%.0f", (math.floor(v1300)))
	return ((p1298 or 0) < 0 and "-" or "") .. v1301:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
end
function v_u_20.EquippedStats(p1302, p1303) -- name: EquippedStats
	-- upvalues: (copy) v_u_1
	return v_u_1.GearValues(p1302, p1303)
end
local v_u_1304 = {
	{ "hp", "HP" },
	{ "atk", "ATK" },
	{ "spd", "INTERVAL", "SPEED" },
	{ "crit", "CRIT" },
	{ "en", "ENERGY" },
	{ "sp", "SPECIAL" },
	{ "ls", "LIFESTEAL" },
	{ "dr", "DEFENSE" },
	{ "dodge", "DODGE" }
}
function v_u_20.GearRollRows(p1305, p1306, p1307, p1308, p1309, p1310, p1311) -- name: GearRollRows
	-- upvalues: (copy) v_u_20, (copy) v_u_1304, (copy) v_u_1
	local v1312 = p1308 - 8
	local v1313 = v_u_20.C.cyan
	local v1314 = v_u_20.Text(p1305, "STATS", 6, 0, 116, 26, 15, v1313, nil)
	v1314.TextWrapped = false
	v1314.TextScaled = true
	local v1315 = Instance.new("UITextSizeConstraint")
	v1315.MaxTextSize = 15
	v1315.MinTextSize = 1
	v1315.Parent = v1314
	local v1316 = p1310 and "NEXT  +" .. p1307.level + 1 or (p1309 and "NEW ROLL" or "RANGE AT +" .. p1307.level)
	local v1317 = v1312 - 130
	local v1318 = v_u_20.C.muted
	local v1319 = Enum.TextXAlignment.Right
	local v1320 = v_u_20.Text(p1305, v1316, 128, 0, v1317, 26, 14, v1318, v1319)
	v1320.TextWrapped = false
	v1320.TextScaled = true
	local v1321 = Instance.new("UITextSizeConstraint")
	v1321.MaxTextSize = 14
	v1321.MinTextSize = 1
	v1321.Parent = v1320
	local v1322 = 30
	for _, v1323 in ipairs(v_u_1304) do
		local v1324 = v1323[1]
		local v1325 = p1307.stats[v1324]
		local v1326 = (p1306.rollStats or p1306.stats)[v1324]
		if not (v1325 and v1326) then
			continue
		end
		v_u_20.Frame(p1305, "GearStat_" .. v1324, 2, v1322, v1312, 31, v_u_20.C.line).BackgroundTransparency = 0.76
		v_u_20.StatIcon(p1305, v1323[2], 5, v1322 + 2, 26)
		local v1327 = v1323[3] or v1323[2]
		local v1328 = v1322 + 2
		local v1329 = v_u_20.C.silver
		local v1330 = v_u_20.Text(p1305, v1327, 36, v1328, 101, 26, 14, v1329, nil)
		v1330.TextWrapped = false
		v1330.TextScaled = true
		local v1331 = Instance.new("UITextSizeConstraint")
		v1331.MaxTextSize = 14
		v1331.MinTextSize = 1
		v1331.Parent = v1330
		local v1332 = "+"
		local v1333 = v_u_1.GearStatValue(p1307, v1324, v1325)
		local v1334
		if v1324 == "hp" or v1324 == "atk" then
			local v1335 = math.round(v1333)
			v1334 = tostring(v1335)
			if not v1334 then
				v1334 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1333)
			end
		else
			v1334 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1333)
		end
		local v1336 = v1332 .. v1334
		local v1337 = v1322 + 2
		local v1338 = v_u_20.C.green
		local v1339 = Enum.TextXAlignment.Right
		local v1340 = v_u_20.Text(p1305, v1336, 138, v1337, 78, 26, 16, v1338, v1339)
		v1340.TextWrapped = false
		v1340.TextScaled = true
		local v1341 = Instance.new("UITextSizeConstraint")
		v1341.MaxTextSize = 16
		v1341.MinTextSize = 1
		v1341.Parent = v1340
		local v1342
		if p1309 then
			v1342 = p1309.stats[v1324]
		else
			v1342 = p1309
		end
		local v1343, v1344, v1345, v1346, v1347, v1348, v1349, v1350, v1351, v1352, v1353, v1354, v1355
		if not v1342 then
			v1343 = v_u_1.GearStatValue(p1307, v1324, v1326[1])
			if v1324 == "hp" or v1324 == "atk" then
				v1344 = math.round(v1343)
				v1345 = tostring(v1344)
				if not v1345 then
					v1345 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1343)
					v1346 = " - "
					v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
					if v1324 ~= "hp" and v1324 ~= "atk" then
						v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
						v1349 = v1345 .. v1346 .. v1348
						v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
						if p1310 then
							v1351 = ">  +"
							v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
							if v1324 == "hp" or v1324 == "atk" then
								v1354 = math.round(v1352)
								v1355 = tostring(v1354)
								if v1355 then
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								else
									v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								end
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						end
						goto l55
					end
					goto l41
				end
				v1346 = " - "
				v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
				if v1324 == "hp" or v1324 == "atk" then
					goto l41
				end
				v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
				v1349 = v1345 .. v1346 .. v1348
				v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
				if p1310 then
					v1351 = ">  +"
					v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
					if v1324 == "hp" or v1324 == "atk" then
						v1354 = math.round(v1352)
						v1355 = tostring(v1354)
						if v1355 then
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					else
						v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
						v1349 = v1351 .. v1355
						v1350 = v_u_20.C.cyan
					end
				end
			else
				v1345 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1343)
				v1346 = " - "
				v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
				if v1324 == "hp" or v1324 == "atk" then
					goto l41
				end
				v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
				v1349 = v1345 .. v1346 .. v1348
				v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
				if p1310 then
					v1351 = ">  +"
					v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
					if v1324 == "hp" or v1324 == "atk" then
						v1354 = math.round(v1352)
						v1355 = tostring(v1354)
						if v1355 then
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					else
						v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
						v1349 = v1351 .. v1355
						v1350 = v_u_20.C.cyan
					end
				end
			end
			goto l55
		end
		local v1356 = "+"
		local v1357, v1358 = v_u_1.GearStatValue(p1307, v1324, v1342)
		local v1359
		if v1324 == "hp" or v1324 == "atk" then
			local v1360 = math.round(v1357)
			v1359 = tostring(v1360)
			if not v1359 then
				v1359 = string.format(v1358 and "%.2f%%" or "%.1f%%", 100 * v1357)
				v1349 = v1356 .. v1359
				if v1349 then
					v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
					if p1310 then
						v1351 = ">  +"
						v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
						if v1324 == "hp" or v1324 == "atk" then
							v1354 = math.round(v1352)
							v1355 = tostring(v1354)
							if v1355 then
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					end
					goto l55
				end
				v1343 = v_u_1.GearStatValue(p1307, v1324, v1326[1])
				if v1324 == "hp" or v1324 == "atk" then
					v1344 = math.round(v1343)
					v1345 = tostring(v1344)
					if v1345 then
						v1346 = " - "
						v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
						if v1324 == "hp" or v1324 == "atk" then
							goto l41
						end
						v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
						v1349 = v1345 .. v1346 .. v1348
						v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
						if p1310 then
							v1351 = ">  +"
							v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
							if v1324 == "hp" or v1324 == "atk" then
								v1354 = math.round(v1352)
								v1355 = tostring(v1354)
								if v1355 then
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								else
									v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								end
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						end
					else
						v1345 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1343)
						v1346 = " - "
						v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
						if v1324 == "hp" or v1324 == "atk" then
							goto l41
						end
						v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
						v1349 = v1345 .. v1346 .. v1348
						v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
						if p1310 then
							v1351 = ">  +"
							v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
							if v1324 == "hp" or v1324 == "atk" then
								v1354 = math.round(v1352)
								v1355 = tostring(v1354)
								if v1355 then
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								else
									v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								end
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						end
					end
					goto l55
				end
				goto l35
			end
			v1349 = v1356 .. v1359
			if v1349 then
				v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
				if p1310 then
					v1351 = ">  +"
					v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
					if v1324 == "hp" or v1324 == "atk" then
						v1354 = math.round(v1352)
						v1355 = tostring(v1354)
						if v1355 then
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					else
						v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
						v1349 = v1351 .. v1355
						v1350 = v_u_20.C.cyan
					end
				end
			else
				v1343 = v_u_1.GearStatValue(p1307, v1324, v1326[1])
				if v1324 ~= "hp" and v1324 ~= "atk" then
					::l35::
					v1345 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1343)
					v1346 = " - "
					v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
					if v1324 ~= "hp" and v1324 ~= "atk" then
						v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
						v1349 = v1345 .. v1346 .. v1348
						v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
						if p1310 then
							v1351 = ">  +"
							v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
							if v1324 == "hp" or v1324 == "atk" then
								v1354 = math.round(v1352)
								v1355 = tostring(v1354)
								if v1355 then
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								else
									v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								end
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						end
						goto l55
					end
					goto l41
				end
				v1344 = math.round(v1343)
				v1345 = tostring(v1344)
				if v1345 then
					v1346 = " - "
					v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
					if v1324 == "hp" or v1324 == "atk" then
						goto l41
					end
					v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
					v1349 = v1345 .. v1346 .. v1348
					v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
					if p1310 then
						v1351 = ">  +"
						v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
						if v1324 == "hp" or v1324 == "atk" then
							v1354 = math.round(v1352)
							v1355 = tostring(v1354)
							if v1355 then
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					end
				else
					v1345 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1343)
					v1346 = " - "
					v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
					if v1324 == "hp" or v1324 == "atk" then
						::l41::
						local v1361 = math.round(v1347)
						v1348 = tostring(v1361)
						if v1348 then
							v1349 = v1345 .. v1346 .. v1348
						else
							v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
							v1349 = v1345 .. v1346 .. v1348
						end
						v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
						if p1310 then
							v1351 = ">  +"
							v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
							if v1324 == "hp" or v1324 == "atk" then
								v1354 = math.round(v1352)
								v1355 = tostring(v1354)
								if v1355 then
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								else
									v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
									v1349 = v1351 .. v1355
									v1350 = v_u_20.C.cyan
								end
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						end
						goto l55
					end
					v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
					v1349 = v1345 .. v1346 .. v1348
					v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
					if p1310 then
						v1351 = ">  +"
						v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
						if v1324 == "hp" or v1324 == "atk" then
							v1354 = math.round(v1352)
							v1355 = tostring(v1354)
							if v1355 then
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					end
				end
			end
		else
			v1359 = string.format(v1358 and "%.2f%%" or "%.1f%%", 100 * v1357)
			v1349 = v1356 .. v1359
			if v1349 then
				v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
				if p1310 then
					v1351 = ">  +"
					v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
					if v1324 == "hp" or v1324 == "atk" then
						v1354 = math.round(v1352)
						v1355 = tostring(v1354)
						if v1355 then
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					else
						v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
						v1349 = v1351 .. v1355
						v1350 = v_u_20.C.cyan
					end
				end
			else
				v1343 = v_u_1.GearStatValue(p1307, v1324, v1326[1])
				if v1324 ~= "hp" and v1324 ~= "atk" then
					goto l35
				end
				v1344 = math.round(v1343)
				v1345 = tostring(v1344)
				if v1345 then
					v1346 = " - "
					v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
					if v1324 == "hp" or v1324 == "atk" then
						goto l41
					end
					v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
					v1349 = v1345 .. v1346 .. v1348
					v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
					if p1310 then
						v1351 = ">  +"
						v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
						if v1324 == "hp" or v1324 == "atk" then
							v1354 = math.round(v1352)
							v1355 = tostring(v1354)
							if v1355 then
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							else
								v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
								v1349 = v1351 .. v1355
								v1350 = v_u_20.C.cyan
							end
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					end
					goto l55
				end
				v1345 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1343)
				v1346 = " - "
				v1347 = v_u_1.GearStatValue(p1307, v1324, v1326[2])
				if v1324 == "hp" or v1324 == "atk" then
					goto l41
				end
				v1348 = string.format(p1311 and "%.2f%%" or "%.1f%%", 100 * v1347)
				v1349 = v1345 .. v1346 .. v1348
				v1350 = v1342 and (v1325 < v1342 and v_u_20.C.green or (v1342 < v1325 and v_u_20.C.red or v_u_20.C.silver)) or v_u_20.C.muted
				if p1310 then
					v1351 = ">  +"
					v1352, v1353 = v_u_1.GearStatValue(p1307, v1324, v1325, p1307.level + 1)
					if v1324 == "hp" or v1324 == "atk" then
						v1354 = math.round(v1352)
						v1355 = tostring(v1354)
						if v1355 then
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						else
							v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
							v1349 = v1351 .. v1355
							v1350 = v_u_20.C.cyan
						end
					else
						v1355 = string.format(v1353 and "%.2f%%" or "%.1f%%", 100 * v1352)
						v1349 = v1351 .. v1355
						v1350 = v_u_20.C.cyan
					end
				end
			end
		end
		::l55::
		local v1362 = v1322 + 2
		local v1363 = v1312 - 225
		local v1364 = Enum.TextXAlignment.Right
		local v1365 = v_u_20.Text(p1305, v1349, 222, v1362, v1363, 26, 15, v1350, v1364)
		v1365.TextWrapped = false
		v1365.TextScaled = true
		local v1366 = Instance.new("UITextSizeConstraint")
		v1366.MaxTextSize = 15
		v1366.MinTextSize = 1
		v1366.Parent = v1365
		v1322 = v1322 + 35
	end
	return v1322
end
function v_u_20.GearBadge(p_u_1367, p1368, p1369, p1370, p1371, p1372) -- name: GearBadge
	-- upvalues: (copy) v_u_1, (copy) v_u_20, (ref) v_u_161, (copy) v_u_390
	local v1373 = v_u_1.Grade(p1368.q)
	local v1374 = ({
		["X"] = v_u_20.C.red,
		["S"] = v_u_20.C.gold,
		["A"] = v_u_20.C.purple,
		["B"] = v_u_20.C.green,
		["C"] = v_u_20.C.cyan,
		["D"] = v_u_20.C.silver
	})[v1373]
	if p1372 and p1372.grade then
		p1372.grade.Text = v1373
		p1372.grade.TextColor3 = v1374
		local v1375 = p1372.quality
		local v1376 = p1368.q * 100
		v1375.Text = math.floor(v1376) .. "%"
		p1372.quality.TextColor3 = v1374
		p1372.worn.Visible = p1370 == true
		p1372.plus.Visible = (p1368.level or 0) > 0
		p1372.plus.Text = "+" .. (p1368.level or 0)
		p1372.plus.TextColor3 = (p1368.level or 0) > 5 and v_u_20.C.cyan or v_u_20.C.gold
		return
	else
		local function v1386(p1377, p1378, p1379, p1380, p1381, p1382, p1383) -- name: mark
			-- upvalues: (ref) v_u_20, (copy) p_u_1367
			local v1384 = v_u_20.Text(p_u_1367, p1377, p1378, p1379, p1380, 21, p1381, p1382, p1383)
			v1384.Name = "GearBadge"
			v1384.ZIndex = p_u_1367.ZIndex + 7
			v1384.TextSize = p1381
			v1384.TextWrapped = false
			v1384.TextScaled = true
			local v1385 = Instance.new("UITextSizeConstraint")
			v1385.MinTextSize = 1
			v_u_20.MenuCap(v1385, p1381)
			v1385.Parent = v1384
			return v1384
		end
		local v1387 = v1386(v1373, p1369 - 37, v_u_161 and -5 or -4, 24, 17, v1374, Enum.TextXAlignment.Right)
		local v1388 = p1368.q * 100
		local v1389 = v1386(math.floor(v1388) .. "%", p1369 - 57, v_u_161 and 16 or 14, 44, 12, v1374, Enum.TextXAlignment.Right)
		if p1372 then
			p1372.grade = v1387
			p1372.quality = v1389
			p1372.worn = v1386("E", 0, -4, 22, 16, v_u_20.C.green, Enum.TextXAlignment.Center)
			p1372.worn.Visible = p1370 == true
			local v1390 = v_u_390
			local v1391 = p1368.level or 0
			v1390(p_u_1367, math.max(1, v1391), p1369 - 52, p1369 - 35, 40, 23)
			p1372.plus = p_u_1367.GearPlus
			p1372.plus.Visible = (p1368.level or 0) > 0
			return
		else
			v_u_390(p_u_1367, p1368.level, p1369 - 52, p1369 - 35, 40, 23)
			if type(p1370) == "string" and v_u_1.Heroes[p1370] then
				local v1392 = v_u_20.Frame(p_u_1367, "GearWearer", -1, -1, 30, 30, v_u_20.C.bg)
				v1392.ZIndex = p_u_1367.ZIndex + 8
				v1392.ClipsDescendants = true
				v_u_20.Portrait(v1392, p1370, 1, 1, 28, p1371, 0.55)
			elseif p1370 then
				v1386("E", 0, -4, 22, 16, v_u_20.C.green, Enum.TextXAlignment.Center)
			end
		end
	end
end
function v_u_20.GearSelection(p1393, p1394) -- name: GearSelection
	-- upvalues: (copy) v_u_20
	local v1395 = p1393.Parent.Parent
	local v1396 = v1395:FindFirstChild("SelectedGear")
	if not v1396 then
		v1396 = Instance.new("UIStroke")
		v1396.Name = "SelectedGear"
		v1396.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v1396.LineJoinMode = Enum.LineJoinMode.Miter
		v1396.Color = v_u_20.C.silver
		v1396.Thickness = 2
		v1396.BorderOffset = UDim.new(0, 2)
		v1396.Parent = v1395
	end
	v1396.Enabled = p1394 == true
end
local v_u_1397 = {
	["swift"] = 0,
	["keen"] = 1,
	["vital"] = 2,
	["focus"] = 3,
	["frost"] = 4,
	["flow"] = 5,
	["eternal"] = 6,
	["phoenix"] = 7,
	["aegis"] = 8,
	["liberty"] = 9,
	["twin"] = 10,
	["miracle"] = 11,
	["void"] = 12,
	["celestial"] = 13
}
function v_u_20.CapsuleCoin(p1398, p1399, p1400, p1401) -- name: CapsuleCoin
	-- upvalues: (copy) v_u_20
	local v1402 = v_u_20.Frame(p1398, "PetToken", p1399, p1400, p1401, p1401)
	v1402.BackgroundTransparency = 1
	v1402.ZIndex = p1398.ZIndex + 6
	local v1403 = Color3.fromHex("2b1236")
	local v1404 = Color3.fromHex("ffb127")
	local v1405 = Color3.fromHex("ffed91")
	local v1406 = Color3.fromHex("6843b9")
	local v1407 = Color3.fromHex("fffacc")
	for _, v1408 in ipairs({
		{ 0, v1403 },
		{ 1, v1404 },
		{ 3, v1403 },
		{ 4, v1406 }
	}) do
		local v1409 = v1408[1]
		local v1410 = v1408[2]
		local v1411 = 20 - 2 * v1409
		local v1412 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1410)
		v1412.Position = UDim2.fromScale(0.25, v1409 / 20)
		v1412.Size = UDim2.fromScale(0.5, v1411 / 20)
		local v1413 = 20 - 2 * v1409
		local v1414 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1410)
		v1414.Position = UDim2.fromScale(v1409 / 20, 0.25)
		v1414.Size = UDim2.fromScale(v1413 / 20, 0.5)
		local v1415 = v1409 * 0.8
		local v1416 = math.floor(v1415) + 2
		local v1417 = 20 - v1416 * 2
		local v1418 = 20 - v1416 * 2
		local v1419 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1410)
		v1419.Position = UDim2.fromScale(v1416 / 20, v1416 / 20)
		v1419.Size = UDim2.fromScale(v1417 / 20, v1418 / 20)
	end
	local v1420 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1405)
	v1420.Position = UDim2.fromScale(0.25, 0.05)
	v1420.Size = UDim2.fromScale(0.5, 0.05)
	local v1421 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1405)
	v1421.Position = UDim2.fromScale(0.05, 0.25)
	v1421.Size = UDim2.fromScale(0.05, 0.4)
	local v1422 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1405)
	v1422.Position = UDim2.fromScale(0.15, 0.15)
	v1422.Size = UDim2.fromScale(0.1, 0.1)
	local v1423 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1407)
	v1423.Position = UDim2.fromScale(0.4, 0.5)
	v1423.Size = UDim2.fromScale(0.2, 0.2)
	local v1424 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1407)
	v1424.Position = UDim2.fromScale(0.35, 0.55)
	v1424.Size = UDim2.fromScale(0.3, 0.1)
	local v1425 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1407)
	v1425.Position = UDim2.fromScale(0.25, 0.4)
	v1425.Size = UDim2.fromScale(0.1, 0.1)
	local v1426 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1407)
	v1426.Position = UDim2.fromScale(0.4, 0.3)
	v1426.Size = UDim2.fromScale(0.1, 0.15)
	local v1427 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1407)
	v1427.Position = UDim2.fromScale(0.55, 0.3)
	v1427.Size = UDim2.fromScale(0.1, 0.15)
	local v1428 = v_u_20.Frame(v1402, "CoinPixel", 0, 0, 0, 0, v1407)
	v1428.Position = UDim2.fromScale(0.65, 0.4)
	v1428.Size = UDim2.fromScale(0.1, 0.1)
	return v1402
end
function v_u_20.CrestIcon(p1429, p1430, p1431, p1432, p1433) -- name: CrestIcon
	-- upvalues: (copy) v_u_20, (copy) v_u_1397
	return v_u_20.Sigil(p1429, "Crest_" .. p1430.id, v_u_1397[p1430.id], p1431, p1432, p1433)
end
function v_u_20.Sigil(p1434, p1435, p1436, p1437, p1438, p1439) -- name: Sigil
	-- upvalues: (copy) v_u_20, (copy) v_u_1
	local v1440 = v_u_20.Frame(p1434, p1435, p1437, p1438, p1439, p1439, v_u_20.C.bg)
	v1440.BackgroundTransparency = 1
	v1440.ClipsDescendants = true
	v1440.ZIndex = p1434.ZIndex + 5
	local v1441 = Instance.new("ImageLabel")
	v1441.Name = "CrestArt"
	v1441.BackgroundTransparency = 1
	v1441.Size = UDim2.fromScale(4, 4)
	local v1442 = UDim2.fromScale
	local v1443 = -(p1436 % 4)
	local v1444 = p1436 / 4
	v1441.Position = v1442(v1443, -math.floor(v1444))
	v1441.ResampleMode = Enum.ResamplerMode.Pixelated
	v1441.Image = v_u_1.Assets.Sigils
	v1441.ZIndex = v1440.ZIndex + 1
	v1441.Parent = v1440
	return v1440
end
function v_u_20.HudCrest(p1445, p1446, p1447) -- name: HudCrest
	-- upvalues: (copy) v_u_1, (copy) v_u_20
	if p1445.crestId ~= p1446 then
		p1445.crestId = p1446
		if p1445.crestIcon then
			p1445.crestIcon:Destroy()
			p1445.crestIcon = nil
		end
		local v1448 = v_u_1.CrestById[p1446]
		if v1448 then
			p1445.crestIcon = v_u_20.CrestIcon(p1445.portrait.Parent, v1448, p1447 and 28 or 50, 0, p1447 and 18 or 27)
		end
	end
end
function v_u_20.CrestStats(p1449) -- name: CrestStats
	local v1450 = {}
	for _, v1451 in ipairs({
		"hp",
		"atk",
		"spd",
		"crit",
		"en",
		"sp",
		"ls",
		"dr",
		"dodge"
	}) do
		if not p1449[v1451] or p1449[v1451] == 0 then
			continue
		end
		local v1452 = ({
			["spd"] = "SPEED",
			["en"] = "ENERGY",
			["sp"] = "SPECIAL",
			["ls"] = "LIFESTEAL",
			["dr"] = "DEFENSE"
		})[v1451] or v1451:upper()
		local v1453 = string.format
		local v1454 = p1449[v1451] * 1000
		local v1455 = math.round(v1454) / 10
		table.insert(v1450, v1453("+%g%% %s", v1455, v1452))
	end
	return table.concat(v1450, "   ")
end
function v_u_20.Stats(p1456) -- name: Stats
	local v1457 = {}
	for _, v1458 in ipairs({
		"hp",
		"atk",
		"spd",
		"crit",
		"en",
		"sp",
		"ls",
		"dr",
		"dodge"
	}) do
		local v1459 = p1456[v1458]
		if not v1459 or v1459 == 0 then
			continue
		end
		local v1460 = string.upper(v1458) .. " +" .. ((v1458 == "hp" or v1458 == "atk") and math.round(v1459) or string.format("%.1f", v1459 * 100) .. "%")
		table.insert(v1457, v1460)
	end
	return table.concat(v1457, "   ")
end
return v_u_20
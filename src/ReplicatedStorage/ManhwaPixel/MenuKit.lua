-- Path : ReplicatedStorage.ManhwaPixel.MenuKit
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = game:GetService("TweenService")
local v_u_4 = {}
local v_u_5 = v_u_1.C
function v_u_4.EnterArt(p6, p7, p8) -- name: EnterArt
	-- upvalues: (copy) v_u_3
	local v9 = p6.Position
	p6.Position = v9 + UDim2.fromOffset(p7 or 0, p8 or 12)
	v_u_3:Create(p6, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
		["Position"] = v9
	}):Play()
end
function v_u_4.GearTier(p10) -- name: GearTier
	-- upvalues: (copy) v_u_2
	local v11 = v_u_2.GearById[p10.item.def]
	local v12 = v11 and v_u_2.GearTier(v11) or v_u_2.GearRarity[p10.rarity]
	return v12.name, Color3.fromHex(v12.color)
end
function v_u_4.GearTags(p_u_13, p_u_14, p_u_15, p_u_16, p17, p_u_18, p_u_19) -- name: GearTags
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_5, (copy) v_u_2
	local v20, v21 = v_u_4.GearTier(p_u_14)
	local v22 = p_u_14.item
	local v23 = p17 >= 300 and 6 or 4
	local v24 = (p17 - 2 * v23) * 0.4
	local v25 = math.floor(v24)
	local v26 = (p17 - 2 * v23) * 0.32
	local v27 = math.floor(v26)
	local function v35(p28, p29, p30, p31, p32) -- name: chip
		-- upvalues: (ref) v_u_1, (copy) p_u_13, (copy) p_u_15, (copy) p_u_16, (copy) p_u_18, (ref) v_u_5, (copy) p_u_14, (ref) v_u_4, (copy) p_u_19
		local v33 = v_u_1.Frame(p_u_13, p28 .. "Chip", p_u_15 + p30, p_u_16, p31, p_u_18, p32:Lerp(v_u_5.bg, 0.84))
		local v34 = v_u_1.Frame(v33, "Edge", 0, 0, 3, p_u_18, p32)
		if p28 == "GearRarity" and (p_u_14.rarity == 4 or (p_u_14.rarity == 5 or p_u_14.rarity == 6)) then
			v_u_1.RarityBand(v34, p_u_14.rarity, true)
		end
		v_u_4.Text(v33, p28, p29, 4, 0, p31 - 6, p_u_18, p_u_19, p32, Enum.TextXAlignment.Center)
	end
	v35("GearRarity", v20, 0, v25, v21)
	v35("GearGrade", "GRADE " .. v_u_2.Grade(v22.q or 0), v25 + v23, v27, v_u_5.silver)
	v35("GearLevel", "+" .. (v22.level or 0) .. "/+" .. v_u_2.GearCap(v22), v25 + v27 + v23 * 2, p17 - v25 - v27 - v23 * 2, v_u_5.green)
end
function v_u_4.OfferStats(p36) -- name: OfferStats
	-- upvalues: (copy) v_u_2
	if p36.kind ~= "gear" then
		return p36.detail
	end
	local v37 = {}
	local v38 = {}
	for v39 in pairs(p36.item.stats or {}) do
		table.insert(v37, v39)
	end
	table.sort(v37)
	for _, v40 in ipairs(v37) do
		local v41 = v_u_2.GearStatValue(p36.item, v40)
		local v42 = string.upper(v40)
		local v43 = " "
		local v44, v45
		if v40 == "atk" or v40 == "hp" then
			local v46 = math.round(v41)
			v44 = tostring(v46)
			if v44 then
				v45 = v42 .. v43 .. v44
				table.insert(v38, v45)
			else
				v44 = string.format("%.2f%%", v41 * 100)
				v45 = v42 .. v43 .. v44
				table.insert(v38, v45)
			end
		else
			v44 = string.format("%.2f%%", v41 * 100)
			v45 = v42 .. v43 .. v44
			table.insert(v38, v45)
		end
	end
	return #v38 > 0 and table.concat(v38, "  /  ") or p36.detail
end
function v_u_4.FirstEntry(p47, p48) -- name: FirstEntry
	if p47:GetAttribute("PresentedContent") == p48 then
		return false
	end
	p47:SetAttribute("PresentedContent", p48)
	return true
end
function v_u_4.Frame(p49, p50, p51, p52, p53, p54) -- name: Frame
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v55 = v_u_1.Frame(p49, p50, p51, p52, p53, p54, v_u_5.bg)
	v55.BackgroundTransparency = 1
	return v55
end
function v_u_4.Panel(p56, p57, p58, p59, p60, p61, p62) -- name: Panel
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_4
	local v63 = v_u_1.Panel(p56, p57, p58, p59, p60, p61, p62 or v_u_5.line)
	return v_u_4.Frame(v63, "Content", -6, -6, p60, p61)
end
function v_u_4.Text(p64, p65, p66, p67, p68, p69, p70, p71, p72, p73) -- name: Text
	-- upvalues: (copy) v_u_1
	return v_u_1.FitText(p64, p66, p67, p68, p69, p70, p71, p72, p73, p71 or 20, p65, true)
end
local v_u_74 = {
	["fire"] = "ff9c64",
	["water"] = "71daff",
	["nature"] = "7ce490",
	["light"] = "ffe680",
	["dark"] = "dea5ff"
}
function v_u_4.RaidElement(p75, p76, p77, p78, p79, p80, p81) -- name: RaidElement
	-- upvalues: (copy) v_u_2, (copy) v_u_74, (copy) v_u_1, (copy) v_u_5, (copy) v_u_4
	local v82 = v_u_2.Enemies[v_u_2.RaidBosses[p76].enemy].element
	local v83 = nil
	if p81 then
		for _, v84 in ipairs(v_u_2.Elements) do
			local v85 = v_u_2.ElementMult(v84, v82)
			if v85 <= 1 then
				continue
			end
			v82 = v84
			v83 = v85
		end
		if not v83 then
			return
		end
	end
	local v86 = Color3.fromHex(v_u_74[v82])
	local v87 = string.upper(v82) .. (p81 and " DMG x" .. v83 or " ELEMENT")
	local v88 = v_u_1.Frame(p75, p81 and "RaidCounter" or "RaidElement", p77, p78, p79, p80, v_u_5.bg:Lerp(v86, 0.12))
	v88:SetAttribute("Element", v82)
	v88:SetAttribute("BossKey", p76)
	v_u_1.Icon(v88, v_u_2.Assets.Badges, v_u_2.ElementIcons[v82], 5, 3, p80 - 6).Name = "ElementIcon"
	v_u_4.Text(v88, "ElementText", v87, p80 + 2, 0, p79 - p80 - 7, p80, 18, v86, Enum.TextXAlignment.Center)
	return v88
end
function v_u_4.Button(p89, p90, p91, p92, p93, p94, p95, p96, p97, p98) -- name: Button
	-- upvalues: (copy) v_u_1
	local v99, v100 = v_u_1.Button(p89, p91, p92, p93, p94, p95, p96, p97, p90)
	if p95 < 36 then
		v_u_1.ResizePanel(v100.Parent.Parent.Parent, p94, p95)
	end
	v99.TextWrapped = true
	v99.TextScaled = true
	local v101 = Instance.new("UITextSizeConstraint")
	v101.MinTextSize = 1
	v_u_1.MenuCap(v101, p98 or 20)
	v101.Parent = v99
	return v99, v100
end
function v_u_4.WhileVisible(p_u_102, p_u_103, p_u_104) -- name: WhileVisible
	return function(...)
		-- upvalues: (copy) p_u_102, (copy) p_u_103, (copy) p_u_104
		if p_u_102.overlay and p_u_103:IsDescendantOf(p_u_102.overlay) then
			return p_u_104(...)
		end
	end
end
local v_u_105 = require(script.Parent.PageHold)
local v_u_106 = {
	["TitleRibbon"] = true,
	["RibbonFold"] = true,
	["Close"] = true,
	["NavBack"] = true
}
function v_u_4.Page(p107, p108, p109, p110, p111) -- name: Page
	-- upvalues: (copy) v_u_1, (copy) v_u_105, (copy) v_u_106
	p107.menuBuild = nil
	if p108 ~= "BLACKSMITH" and (p108 ~= "KITCHEN" and (p107.overlay and p107.overlay:GetAttribute("ReferenceTitle") == p108)) then
		local v112 = p107.overlay:FindFirstChild("ReferenceBody", true)
		local v113 = p107.overlay:FindFirstChild("Modal")
		if v112 and (v113 and v113:GetAttribute("ReferenceWidth") == p109) then
			if v113:GetAttribute("ReferenceHeight") ~= p110 then
				v_u_1.ResizePanel(v113, p109, p110)
				v112.Size = UDim2.fromOffset(p109, p110)
				v113:SetAttribute("ReferenceHeight", p110)
				local v114, v115 = p107:ComputeModalFit(p109, p110, true, p108)
				v113:SetAttribute("MenuScale", v114)
				v113.MenuPop.Scale = v114
				v113.Position = UDim2.new(0.5, 0, 0.5, v115)
				local v116 = v112:FindFirstChild("NavBack")
				if v116 then
					local v117 = UDim2.fromOffset
					local v118 = p110 / 2
					v116.Position = v117(-42, math.floor(v118) - 26)
				end
			end
			v_u_105.Body(p107, v112, v_u_106)
			v_u_1.HideTooltip()
			return v112
		end
	end
	return p107:ReferenceModal(p108, p109, p110, p111)
end
function v_u_4.Dock(p119, p120, p121, p122, p123, p124) -- name: Dock
	-- upvalues: (copy) v_u_105, (copy) v_u_1, (copy) v_u_4, (copy) v_u_5
	if p119.modalPage == p120 and (p119.overlay and p119.overlay:GetAttribute("DockedPanel")) then
		local v125 = p119.overlay:FindFirstChild("DockedPanel")
		local v126
		if v125 then
			v126 = v125:FindFirstChild("DockBody", true)
		else
			v126 = v125
		end
		if v126 then
			v_u_105.Body(p119, v126)
			v_u_1.ResizePanel(v125, p121, p122)
			v126.Size = UDim2.fromOffset(p121, p122)
			return v126
		end
	end
	p119:Close(true)
	local v127 = v_u_4.Frame(p119.canvas, "ModalOverlay", 0, 0, p119.designWidth, p119.designHeight)
	v127.Size = UDim2.fromScale(1, 1)
	v127.ZIndex = 100
	v127:SetAttribute("DockedPanel", true)
	v_u_1.MenuTheme(v127, p120:find("stats") and "STATS" or p120)
	local v128, v129 = v_u_1.Panel(v127, "DockedPanel", 0, 0, p121, p122, v_u_5.line)
	v129.Position = UDim2.fromOffset((p119.designWidth or 1280) - p121 - p123, p124)
	v129:SetAttribute("DockRight", p123)
	v129:SetAttribute("DockTop", p124)
	v129:SetAttribute("DockWidth", p121)
	p119.overlay = v127
	p119.modalPage = p120
	task.defer(require(script.Parent.BossLanguage).Mount, p119, v127)
	local v130 = v_u_4.Frame(v128, "DockBody", -6, -6, p121, p122)
	if p119.audio then
		p119.audio:Play("open")
	end
	v_u_1.Pop(v129)
	return v130
end
local v_u_131 = Color3.fromHex("070510")
function v_u_4.DimReveal(p132, p133, p134) -- name: DimReveal
	-- upvalues: (copy) v_u_131, (copy) v_u_3
	p132.BackgroundColor3 = v_u_131
	p132.BackgroundTransparency = 0.3
	p132.Active = true
	p132.ClipsDescendants = true
	p132.ZIndex = 8000
	p132.Size = UDim2.fromScale(1, 1)
	if p134 then
		p132.BackgroundTransparency = p133
	else
		v_u_3:Create(p132, TweenInfo.new(0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
			["BackgroundTransparency"] = p133
		}):Play()
	end
end
function v_u_4.Reveal(p_u_135, p_u_136, p137) -- name: Reveal
	-- upvalues: (copy) v_u_1, (copy) v_u_131, (copy) v_u_4
	p_u_135:Close(true)
	local v_u_138 = v_u_1.Frame(p_u_135.canvas, "ModalOverlay", 0, 0, 1280, 720, v_u_131)
	v_u_4.DimReveal(v_u_138, p_u_136 == "egg_hatch" and 0.15 or 0.102)
	p_u_135.overlay = v_u_138
	p_u_135.modalPage = p_u_136
	task.defer(require(script.Parent.BossLanguage).Mount, p_u_135, v_u_138)
	local v_u_139 = v_u_4.Frame(v_u_138, p137, 0, 0, 1080, 720)
	v_u_139.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_139.Position = UDim2.fromScale(0.5, 0.5)
	local v_u_140 = Instance.new("UIScale")
	v_u_140.Name = "RevealScale"
	v_u_140.Parent = v_u_139
	local v141 = p_u_135.designWidth or 1280
	local v142 = p_u_135.designHeight or 720
	local v143 = v141 / 1080
	local v144 = v142 / 720
	v_u_140.Scale = math.min(v143, v144)
	v_u_138:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: size
		-- upvalues: (copy) p_u_135, (copy) v_u_140
		local v145 = p_u_135.designWidth or 1280
		local v146 = p_u_135.designHeight or 720
		local v147 = v_u_140
		local v148 = v145 / 1080
		local v149 = v146 / 720
		v147.Scale = math.min(v148, v149)
	end)
	local v150 = Instance.new("TextButton")
	v150.Name = "RevealTap"
	v150.Size = UDim2.fromScale(1, 1)
	v150.Text = ""
	v150.BackgroundTransparency = 1
	v150.ZIndex = v_u_138.ZIndex + 80
	v150.AutoButtonColor = false
	v150.Parent = v_u_138
	return v_u_139, v150, function() -- name: alive
		-- upvalues: (copy) p_u_135, (copy) v_u_138, (copy) p_u_136, (copy) v_u_139
		local v151
		if p_u_135.overlay == v_u_138 and p_u_135.modalPage == p_u_136 then
			v151 = v_u_139.Parent ~= nil
		else
			v151 = false
		end
		return v151
	end
end
function v_u_4.OnRevealTap(p_u_152, p153) -- name: OnRevealTap
	-- upvalues: (copy) v_u_1
	v_u_1.Actions[p_u_152] = p153
	p_u_152.Activated:Connect(p153)
	p_u_152.Destroying:Connect(function()
		-- upvalues: (ref) v_u_1, (copy) p_u_152
		v_u_1.Actions[p_u_152] = nil
	end)
end
function v_u_4.RevealBurst(p154, p155, p156, p157, p158) -- name: RevealBurst
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5
	local v159 = v_u_4.Frame(p154, "PrismBurst", p155, p156, 0, 0)
	local v160 = TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
	for v161 = 1, p158 and 12 or 0 do
		local v162 = (v161 - 0.25) * 3.141592653589793 / 6
		local v163 = v_u_1.Frame(v159, "Ray", 0, 0, 4, 5, p157)
		v163.AnchorPoint = Vector2.new(0.5, 0.5)
		v163.Rotation = math.deg(v162)
		local v164 = v161 % 2 == 0 and 203 or 132
		local v165 = 98 + v164 * 0.5
		v163.BackgroundTransparency = 0.64
		local v166 = Instance.new("UIGradient")
		v166.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.05), NumberSequenceKeypoint.new(1, 1) })
		v166.Parent = v163
		v_u_3:Create(v163, v160, {
			["Position"] = UDim2.fromOffset(math.cos(v162) * v165, math.sin(v162) * v165),
			["Size"] = UDim2.fromOffset(v164, v161 % 2 == 0 and 21 or 11)
		}):Play()
	end
	if p158 then
		v_u_3:Create(v159, TweenInfo.new(18, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
			["Rotation"] = 360
		}):Play()
	end
	for v167 = 1, 28 do
		local v168 = v167 * 2.4
		local v169 = v167 % 5 * 41 + 192
		local v170 = v167 % 3 * 3 + 5
		local v171 = v_u_1.Frame
		local v172 = "Spark"
		local v173 = math.cos(v168) * 65
		local v174 = math.sin(v168) * 65
		local v175
		if v167 % 4 == 0 then
			v175 = v_u_5.silver or p157
		else
			v175 = p157
		end
		v_u_3:Create(v171(v159, v172, v173, v174, v170, v170, v175), TweenInfo.new(v167 % 5 * 0.11 + 0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["Position"] = nil,
			["BackgroundTransparency"] = 1,
			["Position"] = UDim2.fromOffset(math.cos(v168) * v169, math.sin(v168) * v169 * 0.78)
		}):Play()
	end
	return v159
end
return v_u_4
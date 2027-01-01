-- Path : ReplicatedStorage.ManhwaPixel.RaidSelection
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.Widgets)
local v_u_4 = require(v_u_1.MenuKit)
local v_u_5 = require(v_u_1.BattleHUD)
local v_u_6 = require(v_u_1.PixelWindowFrame)
local v_u_7 = require(v_u_1.SceneTransition)
local v_u_8 = UDim2.fromOffset
local v_u_9 = Color3.fromHex
local v_u_10 = v_u_9("070B1B")
local v_u_11 = v_u_9("F7F8FF")
local v_u_12 = v_u_9("CCDCF8")
local v_u_13 = v_u_9("7DE5FF")
local v_u_14 = v_u_9("FFE189")
local v_u_15 = Enum.TextXAlignment.Center
local v_u_16 = Enum.TextXAlignment.Right
local v_u_17 = {
	["shadow"] = v_u_9("D58848"),
	["regressor"] = v_u_9("C24F69"),
	["twin"] = v_u_9("259C85")
}
local v_u_18 = {
	[1] = v_u_9("29B77C"),
	[3] = v_u_9("DE4860"),
	[4] = v_u_9("9752DF")
}
local v_u_19 = {
	["shadow"] = "\224\184\167\224\184\177\224\184\165\224\185\129\224\184\132\224\184\153",
	["regressor"] = "\224\184\173\224\184\180\224\184\129\224\184\163\224\184\180\224\184\170",
	["twin"] = "\224\184\132\224\184\178\224\184\163\224\185\140\224\184\129\224\184\177\224\184\165\224\185\129\224\184\129\224\184\153"
}
local v_u_20 = {
	["dark"] = "\224\184\161\224\184\183\224\184\148",
	["fire"] = "\224\185\132\224\184\159",
	["nature"] = "\224\184\152\224\184\163\224\184\163\224\184\161\224\184\138\224\184\178\224\184\149\224\184\180",
	["water"] = "\224\184\153\224\185\137\224\184\179",
	["light"] = "\224\185\129\224\184\170\224\184\135"
}
local v_u_21 = {
	[1] = "\224\184\155\224\184\129\224\184\149\224\184\180",
	[3] = "\224\184\157\224\184\177\224\184\153\224\184\163\224\185\137\224\184\178\224\184\162",
	[4] = "\224\184\171\224\185\137\224\184\167\224\184\135\224\184\165\224\184\182\224\184\129"
}
local v22 = {}
local function v_u_32(p23, p24, p25, p26, p27, p28, p29, p30) -- name: frame
	-- upvalues: (copy) v_u_8
	local v31 = Instance.new("Frame")
	v31.BorderSizePixel = 0
	v31.Name = p24
	v31.Size = v_u_8(p27, p28)
	v31.Position = v_u_8(p25, p26)
	v31.BackgroundTransparency = p29 and 0 or 1
	if p29 then
		v31.BackgroundColor3 = p29
	end
	v31.ZIndex = p30 or 1
	v31.Parent = p23
	return v31
end
local function v_u_37(p33, p34, p35) -- name: paint
	-- upvalues: (copy) v_u_11, (copy) v_u_10
	if p33.fill.BackgroundColor3 ~= p34 or p33.edge ~= p35 then
		p33.fill.BackgroundColor3 = p34
		local v36 = p35 or p34
		p33.light.BackgroundColor3 = v36:Lerp(v_u_11, p35 and 0.14 or 0.31)
		p33.shade.BackgroundColor3 = v36:Lerp(v_u_10, 0.46)
		p33.edge = p35
	end
end
local function v_u_67(p38, p39, p40, p41, p42, p43, p44, p45, p46, p47) -- name: plate
	-- upvalues: (copy) v_u_10, (copy) v_u_8, (copy) v_u_37
	local v48 = p46 or 5
	local v49 = p47 or 4
	local v50 = v_u_10
	local v51 = Instance.new("Frame")
	v51.BorderSizePixel = 0
	v51.Name = p39
	v51.Size = v_u_8(p42, p43)
	v51.Position = v_u_8(p40, p41)
	v51.BackgroundTransparency = v50 and 0 or 1
	if v50 then
		v51.BackgroundColor3 = v50
	end
	v51.ZIndex = 3
	v51.Parent = p38
	local v52 = p42 - v49 * 2
	local v53 = p43 - v49 * 2
	local v54 = v_u_10
	local v55 = Instance.new("Frame")
	v55.BorderSizePixel = 0
	v55.Name = "Depth"
	v55.Size = v_u_8(v52, v53)
	v55.Position = v_u_8(v49, v49)
	v55.BackgroundTransparency = v54 and 0 or 1
	if v54 then
		v55.BackgroundColor3 = v54
	end
	v55.ZIndex = 1
	v55.Parent = v51
	local v56 = p42 - v49 * 2 - v48
	local v57 = p43 - v49 * 2 - v48 - 1
	local v58 = v_u_10
	local v59 = Instance.new("Frame")
	v59.BorderSizePixel = 0
	v59.Name = "Light"
	v59.Size = v_u_8(v56, v57)
	v59.Position = v_u_8(v49, v49)
	v59.BackgroundTransparency = v58 and 0 or 1
	if v58 then
		v59.BackgroundColor3 = v58
	end
	v59.ZIndex = 2
	v59.Parent = v51
	local v60 = v49 + v48
	local v61 = v49 + v48
	local v62 = p42 - 2 * v49 - 2 * v48
	local v63 = p43 - 2 * v49 - 2 * v48 - 1
	local v64 = v_u_10
	local v65 = Instance.new("Frame")
	v65.BorderSizePixel = 0
	v65.Name = "Surface"
	v65.Size = v_u_8(v62, v63)
	v65.Position = v_u_8(v60, v61)
	v65.BackgroundTransparency = v64 and 0 or 1
	if v64 then
		v65.BackgroundColor3 = v64
	end
	v65.ZIndex = 3
	v65.Parent = v51
	local v66 = {
		["shell"] = v51,
		["fill"] = v65,
		["shade"] = v55,
		["light"] = v59
	}
	v_u_37(v66, p44, p45)
	return v66
end
local function v_u_90(p68, p69, p70, p71) -- name: trim
	-- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_32, (copy) v_u_8
	local v72 = p68.Edge
	local v73 = v72.Rim.Face
	v72.BackgroundColor3 = p70:Lerp(v_u_10, 0.45)
	v72.Rim.BackgroundColor3 = p69
	v73.BackgroundColor3 = p69
	v72.EdgeHighlight.Visible = false
	local v74 = v72:FindFirstChild("PixelBlackBorder")
	if v74 then
		v74.Thickness = 3
	end
	local v75 = p70:Lerp(v_u_11, 0.29)
	local v76 = v_u_8(0, 0)
	local v77 = UDim2.new(1, -p71, 0, p71)
	local v78 = v72:FindFirstChild("TopStep") or v_u_32(v72, "TopStep", 0, 0, 1, 1, v75, v72.Rim.ZIndex + 1)
	v78.BackgroundColor3 = v75
	v78.Position = v76
	v78.Size = v77
	v78.Active = false
	local v79 = v_u_8(0, p71)
	local v80 = UDim2.new(0, p71, 1, -p71 * 2)
	local v81 = v72:FindFirstChild("LeftStep") or v_u_32(v72, "LeftStep", 0, 0, 1, 1, v75, v72.Rim.ZIndex + 1)
	v81.BackgroundColor3 = v75
	v81.Position = v79
	v81.Size = v80
	v81.Active = false
	local v82 = UDim2.new(1, -p71, 0, 0)
	local v83 = UDim2.new(0, p71, 1, 0)
	local v84 = p70:Lerp(v_u_10, 0.48)
	local v85 = v72:FindFirstChild("RightStep") or v_u_32(v72, "RightStep", 0, 0, 1, 1, v84, v72.Rim.ZIndex + 1)
	v85.BackgroundColor3 = v84
	v85.Position = v82
	v85.Size = v83
	v85.Active = false
	local v86 = UDim2.new(0, 0, 1, -p71)
	local v87 = UDim2.new(1, 0, 0, p71)
	local v88 = p70:Lerp(v_u_10, 0.57)
	local v89 = v72:FindFirstChild("BaseStep") or v_u_32(v72, "BaseStep", 0, 0, 1, 1, v88, v72.Rim.ZIndex + 1)
	v89.BackgroundColor3 = v88
	v89.Position = v86
	v89.Size = v87
	v89.Active = false
end
local function v_u_320(p_u_91, p_u_92, p_u_93) -- name: build
	-- upvalues: (copy) v_u_3, (copy) v_u_10, (copy) v_u_4, (copy) v_u_11, (copy) v_u_15, (copy) v_u_8, (copy) v_u_67, (copy) v_u_5, (copy) v_u_6, (copy) v_u_90, (copy) v_u_9, (copy) v_u_2, (copy) v_u_19, (copy) v_u_17, (copy) v_u_20, (copy) v_u_7, (copy) v_u_14, (copy) v_u_18, (copy) v_u_13, (copy) v_u_16, (copy) v_u_12, (copy) v_u_37, (copy) v_u_21, (copy) v_u_1
	local v_u_94 = p_u_91.overlay
	local v95 = p_u_91.gui
	local v_u_96 = {
		["layer"] = v_u_94
	}
	local v97 = v_u_3.MenuSteps(p_u_91)
	local v_u_98 = v95:GetAttribute("ThaiText") == true
	local v_u_99
	if v_u_98 then
		v_u_99 = v95.AbsoluteSize.Y < 550
	else
		v_u_99 = v_u_98
	end
	local v_u_100 = {}
	local v_u_101 = {}
	local function v_u_105(p102, p103) -- name: style
		-- upvalues: (copy) v_u_98, (ref) v_u_10, (copy) v_u_100
		p102:RemoveTag("Readable")
		p102.TextStrokeTransparency = 1
		p102.AutoLocalize = false
		p102.Font = v_u_98 and Enum.Font.BuilderSansBold or Enum.Font.Arcade
		local v104 = Instance.new("UIStroke")
		v104.Name = "LetterEdge"
		v104.Color = v_u_10
		v104.LineJoinMode = Enum.LineJoinMode.Miter
		v104.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
		v104.Parent = p102
		v_u_100[v104] = (p103 >= 25 and 2.1 or (p103 >= 19 and 1.65 or 1.25)) * (v_u_98 and 0.86 or 1)
	end
	local function v124(p106, p107, p108, p109, p110, p111, p112, p113, p_u_114) -- name: button
		-- upvalues: (copy) p_u_92, (ref) v_u_8, (ref) v_u_67, (ref) v_u_4, (ref) v_u_11, (ref) v_u_15, (copy) v_u_105, (ref) v_u_5, (copy) p_u_91, (copy) v_u_94, (copy) v_u_96, (copy) v_u_101
		local v115 = p_u_92
		local v_u_116 = Instance.new("Frame")
		v_u_116.BorderSizePixel = 0
		v_u_116.Name = p106
		v_u_116.Size = v_u_8(p109, p110)
		v_u_116.Position = v_u_8(p107, p108)
		v_u_116.BackgroundTransparency = 1
		v_u_116.ZIndex = 5
		v_u_116.Parent = v115
		local v117 = Instance.new("Frame")
		v117.BorderSizePixel = 0
		v117.Name = "Face"
		v117.Size = v_u_8(p109, p110)
		v117.Position = v_u_8(0, 0)
		v117.BackgroundTransparency = 1
		v117.ZIndex = 1
		v117.Parent = v_u_116
		v117.AnchorPoint = Vector2.new(0.5, 0.5)
		v117.Position = UDim2.fromScale(0.5, 0.5)
		local v118 = v_u_67(v117, "Content", 0, 0, p109, p110, p111, nil, p110 > 60 and 6 or 4, 3)
		local v119 = v118.shell
		local v120 = p109 - 20
		local v121 = p110 - 11
		local v122 = v_u_4.Text(v119, "Caption", p112, 10, 5, v120, v121, p113, v_u_11, v_u_15)
		v122.ZIndex = 7
		v_u_105(v122, p113)
		v118.caption = v122
		local v123 = v_u_5.Press(v118.shell, p106, function()
			-- upvalues: (ref) p_u_91, (ref) v_u_94, (copy) v_u_116, (ref) v_u_96, (copy) p_u_114
			if p_u_91.overlay == v_u_94 and v_u_116:IsDescendantOf(v_u_94) then
				if v_u_96.render then
					p_u_114()
					return
				end
				v_u_96.pending = p_u_114
			end
		end, true)
		v123.SelectionOrder = math.floor(p108) * 1200 + p107
		if p109 < p110 then
			v117.Glint.UIGradient.Rotation = 0
		end
		v_u_101[p106] = v123
		v118.hit = v123
		return v118
	end
	local v125 = v_u_94.Modal.Edge
	v125.BackgroundTransparency = 1
	v125.Rim.BackgroundTransparency = 1
	v125.Rim.Face.BackgroundTransparency = 1
	v125.EdgeHighlight.BackgroundTransparency = 1
	v125.PixelBlackBorder.Transparency = 1
	local v_u_126 = v_u_6.Mount(p_u_92)
	local v_u_127 = v_u_6.Plaque(p_u_92.TitleRibbon)
	for _, v128 in p_u_92:GetChildren() do
		if v128.Name ~= "RibbonFold" then
			continue
		end
		v128.Visible = false
	end
	local v129 = p_u_92.TitleRibbon:FindFirstChildWhichIsA("TextLabel", true)
	if v129 then
		v129.AutoLocalize = false
		v129.Text = v_u_98 and "\224\184\154\224\184\173\224\184\170\224\185\128\224\184\163\224\184\148" or "RAID BOSS"
		v129.Position = v_u_8(8, 0)
		v129.Size = v_u_8(492, 52)
	end
	v_u_90(p_u_92.Close, v_u_9("DA395B"), v_u_9("EE4961"), 5)
	v_u_90(p_u_92.NavBack, v_u_9("2B70C5"), v_u_9("498ADB"), 5)
	local v_u_130 = p_u_92.Close:FindFirstChildWhichIsA("TextButton", true)
	local v_u_131 = p_u_92.NavBack:FindFirstChildWhichIsA("TextButton", true)
	v_u_130.TextSize = v_u_99 and 32 or 26
	if v97() then
		local v_u_132 = {}
		for v133, v_u_134 in ipairs(v_u_2.Raid.Order) do
			local v135 = "RaidBoss_" .. v_u_134
			local v136 = 20 + (v133 - 1) * 158
			local v137 = 47
			local v138 = 154
			local v139 = 50
			local v140 = v_u_9("37496D")
			local v141 = v_u_2.RaidBosses[v_u_134].name
			local v142 = v_u_19[v_u_134]
			if v_u_98 then
				v141 = v142 or v141
			end
			v_u_132[v_u_134] = v124(v135, v136, v137, v138, v139, v140, v141, 19, function()
				-- upvalues: (copy) v_u_134, (copy) v_u_96, (copy) p_u_91
				if v_u_134 ~= v_u_96.key then
					p_u_91:Raid(v_u_134, v_u_96.index)
				end
			end)
		end
		local v_u_143 = v_u_67(p_u_92, "RaidBossWell", 20, 103, 470, 273, v_u_10, v_u_17.shadow)
		local v144 = v_u_143.shell
		local v145 = v_u_10
		local v_u_146 = Instance.new("Frame")
		v_u_146.BorderSizePixel = 0
		v_u_146.Name = "Arena"
		v_u_146.Size = v_u_8(450, 252)
		v_u_146.Position = v_u_8(10, 10)
		v_u_146.BackgroundTransparency = v145 and 0 or 1
		if v145 then
			v_u_146.BackgroundColor3 = v145
		end
		v_u_146.ZIndex = 4
		v_u_146.Parent = v144
		v_u_146.ClipsDescendants = true
		local v_u_147 = {}
		local v_u_148 = v_u_4.Text(p_u_92, "RaidBossName", "", 20, 380, 249, 44, 26, v_u_11, v_u_15)
		v_u_148.ZIndex = 7
		v_u_105(v_u_148, 26)
		local v_u_149 = v_u_67(p_u_92, "BossElementPlate", 276, 380, 214, 44, v_u_10, v_u_9("546A9D"), 3, 3)
		local v_u_150 = v_u_67(p_u_92, "CounterPlate", 852, 47, 248, 50, v_u_10, v_u_9("546A9D"), 3, 3)
		local v_u_151 = {}
		local function v_u_160(p152, p153, p154, p155, p156) -- name: element
			-- upvalues: (ref) v_u_4, (copy) v_u_98, (ref) v_u_20, (copy) v_u_105
			local v157 = v_u_4.RaidElement(p152.shell, p153, 6, 6, p155 - 12, p156 - 13, p154)
			if v157 then
				v157.ZIndex = 6
				local v158 = v157.ElementText
				if v_u_98 then
					local v159 = v_u_20[v157:GetAttribute("Element")]
					v158.Text = p154 and "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\152\224\184\178\224\184\149\224\184\184" .. v159 .. " x" .. (v158.Text:match("x(.+)$") or "2") or "\224\184\152\224\184\178\224\184\149\224\184\184" .. v159
				end
				v_u_105(v158, 18)
				return v157
			end
		end
		local function v_u_176(p161) -- name: artFor
			-- upvalues: (copy) v_u_147, (copy) v_u_146, (ref) v_u_10, (ref) v_u_8, (ref) v_u_3, (ref) v_u_7, (ref) v_u_2, (copy) v_u_151, (copy) v_u_149, (ref) v_u_4, (copy) v_u_98, (ref) v_u_20, (copy) v_u_105, (copy) v_u_160, (copy) v_u_150
			if not v_u_147[p161] then
				local v162 = v_u_146
				local v163 = "Encounter_" .. p161
				local v164 = v_u_10
				local v165 = Instance.new("Frame")
				v165.BorderSizePixel = 0
				v165.Name = v163
				v165.Size = v_u_8(450, 252)
				v165.Position = v_u_8(0, 0)
				v165.BackgroundTransparency = v164 and 0 or 1
				if v164 then
					v165.BackgroundColor3 = v164
				end
				v165.ZIndex = 1
				v165.Parent = v162
				local v166 = v_u_3.Icon(v165, v_u_7.RaidAsset(p161), 0, 0, 0, 450)
				v166.Name = "RaidArenaArtwork"
				v166.ImageRectOffset = Vector2.zero
				v166.ImageRectSize = Vector2.zero
				v166.Size = v_u_8(450, 252)
				v166.ScaleType = Enum.ScaleType.Crop
				local v167 = v_u_3.EnemyArt(v165, v_u_2.RaidBosses[p161].enemy, 9, 5, 432, 240)
				v167.Name = "RaidBossPortrait"
				v167.ZIndex = v166.ZIndex + 1
				v_u_147[p161] = v165
				local v168 = v_u_151
				local v169 = {}
				local v170 = v_u_149
				local v171 = v_u_4.RaidElement(v170.shell, p161, 6, 6, 202, 31, false)
				if v171 then
					v171.ZIndex = 6
					local v172 = v171.ElementText
					if v_u_98 then
						v172.Text = "\224\184\152\224\184\178\224\184\149\224\184\184" .. v_u_20[v171:GetAttribute("Element")]
					end
					v_u_105(v172, 18)
				else
					v171 = nil
				end
				__set_list(v169, 1, {v171, v_u_160(v_u_150, p161, true, 248, 50)})
				v168[p161] = v169
			end
			for v173, v174 in pairs(v_u_147) do
				v174.Visible = v173 == p161
				for _, v175 in pairs(v_u_151[v173]) do
					v175.Visible = v173 == p161
				end
			end
		end
		v124("RaidBossMore", 20, 430, 470, 54, v_u_9("266DC3"), v_u_98 and "\224\184\130\224\185\137\224\184\173\224\184\161\224\184\185\224\184\165\224\184\154\224\184\173\224\184\170\224\185\129\224\184\165\224\184\176\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "BOSS INFO + DROPS", 21, function()
			-- upvalues: (copy) p_u_91, (copy) v_u_96
			p_u_91:RaidDrops(v_u_96.key, v_u_96.diff.id)
		end)
		local v177 = v_u_67(p_u_92, "DifficultyHeading", 514, 47, 332, 50, v_u_9("253652"), v_u_9("536C91"), 3, 3).shell
		local v178 = v_u_14
		local v179 = v_u_4.Text(v177, "RaidDifficultyHeading", v_u_98 and "\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\132\224\184\167\224\184\178\224\184\161\224\184\162\224\184\178\224\184\129" or "DIFFICULTY", 10, 3, 312, 42, 22, v178 or v_u_11, v_u_15)
		v179.ZIndex = 7
		v_u_105(v179, 22)
		local v_u_180 = v_u_9("394865")
		local v_u_181 = v_u_9("E57F25")
		local v_u_182 = v124("RaidDifficultyPrevious", 514, 103, 55, 308, v_u_180, "<<", 24, function()
			-- upvalues: (copy) v_u_96, (copy) p_u_91
			if v_u_96.index > 1 then
				p_u_91:Raid(v_u_96.key, v_u_96.index - 1)
			end
		end)
		local v_u_183 = v124("RaidDifficultyNext", 1045, 103, 55, 308, v_u_181, ">>", 24, function()
			-- upvalues: (copy) v_u_96, (ref) v_u_2, (copy) p_u_91
			if v_u_96.index < #v_u_2.RaidDifficulties then
				p_u_91:Raid(v_u_96.key, v_u_96.index + 1)
			end
		end)
		if v97() then
			local v_u_184 = v_u_67(p_u_92, "RaidDifficultyCard", 575, 103, 464, 308, v_u_9("17253D"), v_u_18[1])
			local v_u_185 = v_u_184.shell
			local v186 = v_u_9("164639")
			local v_u_187 = Instance.new("Frame")
			v_u_187.BorderSizePixel = 0
			v_u_187.Name = "Difficulty"
			v_u_187.Size = v_u_8(444, 42)
			v_u_187.Position = v_u_8(10, 10)
			v_u_187.BackgroundTransparency = v186 and 0 or 1
			if v186 then
				v_u_187.BackgroundColor3 = v186
			end
			v_u_187.ZIndex = 4
			v_u_187.Parent = v_u_185
			local v188 = v_u_11
			local v189 = Enum.TextXAlignment.Left
			local v_u_190 = v_u_4.Text(v_u_187, "RaidDifficultyName", "", 11, 0, 268, 42, 26, v188 or v_u_11, v189 or v_u_15)
			v_u_190.ZIndex = 7
			v_u_105(v_u_190, 26)
			local v191 = v_u_2.Raid.Clock(v_u_2.Raid.Seconds)
			local v192 = v_u_13
			local v193 = v_u_16
			local v194 = v_u_4.Text(v_u_187, "RaidTimeLimit", v191, 282, 0, 150, 42, 22, v192 or v_u_11, v193 or v_u_15)
			v194.ZIndex = 7
			v_u_105(v194, 22)
			local v_u_195 = {}
			local v_u_196 = nil
			for v197, v198 in ipairs({
				{ "HP", "BOSS HP", "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\138\224\184\181\224\184\167\224\184\180\224\184\149\224\184\154\224\184\173\224\184\170" },
				{ "ATK", "BOSS ATK", "\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\154\224\184\173\224\184\170" },
				{ "GRADE", "RECOMMENDED", "\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\153\224\184\176\224\184\153\224\184\179" },
				{ "SPECIAL", "GEMS BONUS", "\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\185\128\224\184\158\224\184\138\224\184\163" }
			}) do
				local v199 = "Stats" .. v197
				local v200 = 53 + (v197 - 1) * (v_u_99 and 29 or 32)
				local v201 = v_u_9(v197 % 2 == 0 and "1B2941" or "233652")
				local v202 = Instance.new("Frame")
				v202.BorderSizePixel = 0
				v202.Name = v199
				v202.Size = v_u_8(444, v_u_99 and 29 or 32)
				v202.Position = v_u_8(10, v200)
				v202.BackgroundTransparency = v201 and 0 or 1
				if v201 then
					v202.BackgroundColor3 = v201
				end
				v202.ZIndex = 4
				v202.Parent = v_u_185
				local v203 = v_u_3.StatIcon(v202, v198[1], 10, 3, 26):FindFirstChildWhichIsA("TextButton")
				if v203 then
					v203.Size = v_u_8(203, 31)
					v203.Position = v_u_8(0, -3)
				end
				local v204 = "RaidStatName" .. v197
				local v205 = v198[2]
				local v206 = v198[3]
				if v_u_98 then
					v205 = v206 or v205
				end
				local v207 = v_u_12
				local v208 = Enum.TextXAlignment.Left
				local v209 = v_u_4.Text(v202, v204, v205, 48, 1, 202, v_u_99 and 28 or 30, 17, v207 or v_u_11, v208 or v_u_15)
				v209.ZIndex = 7
				v_u_105(v209, 17)
				if v197 ~= 4 then
					v209 = v_u_196
				end
				local v210 = "RaidStatValue" .. v197
				local v211 = v_u_13
				local v212 = v_u_16
				local v213 = v_u_4.Text(v202, v210, "", 252, 1, 177, v_u_99 and 28 or 30, 20, v211 or v_u_11, v212 or v_u_15)
				v213.ZIndex = 7
				v_u_105(v213, 20)
				v_u_195[v197] = v213
				v_u_196 = v209
			end
			if v97() then
				local v214 = v_u_9("0E192D")
				local v_u_215 = Instance.new("Frame")
				v_u_215.BorderSizePixel = 0
				v_u_215.Name = "RaidGearOdds"
				v_u_215.Size = v_u_8(444, v_u_99 and 126 or 112)
				v_u_215.Position = v_u_8(10, v_u_99 and 170 or 184)
				v_u_215.BackgroundTransparency = v214 and 0 or 1
				if v214 then
					v_u_215.BackgroundColor3 = v214
				end
				v_u_215.ZIndex = 4
				v_u_215.Parent = v_u_185
				local v_u_216 = {}
				for v217, v218 in ipairs({
					{ "GEAR/WIN", "\224\184\130\224\184\173\224\184\135\224\184\149\224\185\136\224\184\173\224\184\163\224\184\173\224\184\154", "FFF1C1" },
					{ "RARE", "\224\185\129\224\184\163\224\184\163\224\185\140", "75C6FF" },
					{ "EPIC", "\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129", "CB9CFF" },
					{ "LEG", "\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153", "FFCF67" },
					{ "MYTH", "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129", "FF90AD" },
					{ "SECRET", "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149", "ED95FF" }
				}) do
					local v219 = v217 % 2 == 1 and 12 or 232
					local v220 = v_u_99 and 30 or 26
					local v221 = (v217 - 1) / 2
					local v222 = 3 + math.floor(v221) * v220
					local v223 = v_u_9(v218[3])
					local v224 = "Tier" .. v217
					local v225 = v218[1]
					local v226 = v218[2]
					if v_u_98 then
						v225 = v226 or v225
					end
					local v227 = Enum.TextXAlignment.Left
					local v228 = v_u_4.Text(v_u_215, v224, v225, v219, v222, 100, v220, 16, v223 or v_u_11, v227 or v_u_15)
					v228.ZIndex = 7
					v_u_105(v228, 16)
					local v229 = "Odds" .. v217
					local v230 = v219 + 102
					local v231 = v_u_11
					local v232 = v_u_16
					local v233 = v_u_4.Text(v_u_215, v229, "", v230, v222, 96, v220, 16, v231 or v_u_11, v232 or v_u_15)
					v233.ZIndex = 7
					v_u_105(v233, 16)
					v_u_216[v217] = {
						["hint"] = v228,
						["value"] = v233
					}
				end
				local v234 = v_u_9("324469")
				local v235 = Instance.new("Frame")
				v235.BorderSizePixel = 0
				v235.Name = "Rule"
				v235.Size = v_u_8(3, 69)
				v235.Position = v_u_8(220, 6)
				v235.BackgroundTransparency = v234 and 0 or 1
				if v234 then
					v235.BackgroundColor3 = v234
				end
				v235.ZIndex = 5
				v235.Parent = v_u_215
				local v_u_236 = nil
				if v97() then
					local v237 = v_u_67(p_u_92, "RaidTeamPower", 514, 420, 291, 64, v_u_9("25304D"), v_u_9("516990")).shell
					local v238 = v_u_14
					local v_u_239 = v_u_4.Text(v237, "RaidPower", "", 10, 5, 271, 54, 18, v238 or v_u_11, v_u_15)
					v_u_239.ZIndex = 7
					v_u_105(v_u_239, 18)
					local v_u_242 = v124("ChooseBossTeam", 812, 420, 288, 64, v_u_9("2C70C7"), "", 18, function()
						-- upvalues: (copy) v_u_96, (copy) p_u_91
						local v_u_240 = v_u_96.key
						local v_u_241 = v_u_96.index
						p_u_91:ChooseBossTeam("raid", v_u_240, function()
							-- upvalues: (ref) p_u_91, (copy) v_u_240, (copy) v_u_241
							p_u_91:Raid(v_u_240, v_u_241)
						end)
					end)
					if p_u_91.riftBattle then
						v124("RaidResume", 20, 581, 1080, 77, v_u_9("20A86D"), v_u_98 and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137" or "RETURN TO BATTLE", 23, function()
							-- upvalues: (copy) p_u_91
							p_u_91:Close()
						end)
					else
						v124("RaidPlaySolo", 20, 581, 352, 77, v_u_9("E5A629"), v_u_98 and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\132\224\184\153\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167" or "PLAY SOLO", 23, function()
							-- upvalues: (copy) p_u_91, (copy) v_u_96
							p_u_91:StartBattle({
								["mode"] = "raid",
								["raidHero"] = nil,
								["diff"] = nil,
								["raidHero"] = v_u_96.key,
								["diff"] = v_u_96.diff.id
							})
						end)
						v124("RaidCreateParty", 384, 581, 352, 77, v_u_9("20A86D"), v_u_98 and "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "CREATE PARTY", 23, function()
							-- upvalues: (copy) p_u_91, (copy) v_u_96, (ref) v_u_4, (copy) p_u_92
							p_u_91:Request("RaidCreate", {
								["boss"] = v_u_96.key,
								["diff"] = v_u_96.diff.id
							}, v_u_4.WhileVisible(p_u_91, p_u_92, function()
								-- upvalues: (ref) p_u_91
								p_u_91:RaidParty()
							end))
						end)
						v124("RaidFindParty", 748, 581, 352, 77, v_u_9("2979D0"), v_u_98 and "\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "FIND PARTY", 23, function()
							-- upvalues: (copy) p_u_91, (ref) v_u_4, (copy) p_u_92
							p_u_91:Request("RaidBrowse", {}, v_u_4.WhileVisible(p_u_91, p_u_92, function()
								-- upvalues: (ref) p_u_91
								p_u_91:RaidBrowse()
							end))
						end)
					end
					local v243 = v_u_67(p_u_92, "Notes", 20, 666, 352, 61, v_u_9("192842"), v_u_9("465D83"), 3, 3).shell
					local v244 = v_u_12
					local v245 = v_u_4.Text(v243, "RaidSoloNote", v_u_98 and "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167 \224\185\131\224\184\138\224\185\137\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140 4 \224\184\149\224\184\177\224\184\167\224\184\130\224\184\173\224\184\135\224\184\132\224\184\184\224\184\147\n\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137 \224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153 4 \224\184\132\224\184\153\224\184\163\224\185\136\224\184\167\224\184\161\224\184\151\224\184\181\224\184\161\224\184\129\224\184\177\224\184\153" or "SOLO / YOUR 4 HUNTERS\nCO-OP / 4 PLAYERS, 1 TEAM", 8, 5, 336, 50, 16, v244 or v_u_11, v_u_15)
					v245.ZIndex = 7
					v_u_105(v245, 16)
					local v_u_246 = v124("RaidAuto", 384, 666, 352, 61, v_u_180, "", 20, function()
						-- upvalues: (copy) p_u_91, (ref) v_u_4, (copy) p_u_92
						p_u_91:Request("Setting", {
							["key"] = "raidAuto",
							["value"] = nil,
							["value"] = not p_u_91.p.settings.raidAuto
						}, v_u_4.WhileVisible(p_u_91, p_u_92, function()
							-- upvalues: (ref) p_u_91
							p_u_91:Raid()
						end))
					end)
					local v247 = v_u_67(p_u_92, "Records", 748, 666, 352, 61, v_u_9("192842"), v_u_9("465D83"), 3, 3)
					local v248 = v247.shell
					local v249 = v_u_13
					local v_u_250 = v_u_4.Text(v248, "RaidWins", "", 8, v_u_99 and 2 or 5, 336, v_u_99 and 28 or 25, 16, v249 or v_u_11, v_u_15)
					v_u_250.ZIndex = 7
					v_u_105(v_u_250, 16)
					local v251 = v247.shell
					local v252 = v_u_14
					local v_u_253 = v_u_4.Text(v251, "RaidCredits", "", 8, v_u_99 and 30 or 29, 336, v_u_99 and 28 or 26, 16, v252 or v_u_11, v_u_15)
					v_u_253.ZIndex = 7
					v_u_105(v_u_253, 16)
					local function v268() -- name: refreshScale
						-- upvalues: (copy) p_u_92, (copy) v_u_130, (ref) v_u_8, (copy) v_u_131, (copy) v_u_101, (copy) v_u_100
						local v254 = p_u_92.AbsoluteSize.X / 1120
						local v255 = math.clamp(v254, 0.45, 1.6)
						local v256 = v255 < 0.72
						local v257
						if v256 then
							local v258 = 40 / v255
							local v259 = math.ceil(v258)
							v257 = math.min(98, v259) or 60
						else
							v257 = 60
						end
						v_u_130.Size = v_u_8(v257, v257)
						v_u_131.Size = v_u_8(math.max(64, v257), (math.max(84, v257)))
						for v260, v261 in pairs(v_u_101) do
							local v262 = 0
							local v263 = 0
							local v264 = 0
							if v256 then
								if v260:sub(1, 9) == "RaidBoss_" then
									v263 = 29
									v264 = 2
								elseif v260 == "RaidBossMore" then
									v263 = 12
									v264 = 6
								elseif v260 == "RaidDifficultyPrevious" or v260 == "RaidDifficultyNext" then
									v262 = 22
								elseif v260 == "RaidAuto" then
									v263 = 17
									v264 = 4
								elseif v260 == "ChooseBossTeam" then
									v263 = 13
									v264 = 5
								end
							end
							v261.Size = UDim2.new(1, v262, 1, v263)
							v261.Position = v_u_8(-v262 / 2, -v264)
						end
						for v265, v266 in pairs(v_u_100) do
							local v267 = v255 * v266
							v265.Thickness = math.max(1, v267)
						end
					end
					p_u_92:GetPropertyChangedSignal("AbsoluteSize"):Connect(v268)
					local function v_u_278(p269) -- name: changeBoss
						-- upvalues: (ref) v_u_17, (ref) v_u_9, (copy) p_u_92, (copy) v_u_126, (copy) v_u_127, (copy) v_u_132, (copy) v_u_180, (ref) v_u_11, (ref) v_u_10, (ref) v_u_37, (copy) v_u_143, (copy) v_u_176, (copy) v_u_148, (ref) v_u_2, (ref) v_u_19, (copy) v_u_98
						local v270 = v_u_17[p269] or v_u_9("3880BF")
						local v271 = v_u_9("17243F"):Lerp(v270, 0.19)
						p_u_92:SetAttribute("MenuFillHex", v271:ToHex())
						p_u_92:SetAttribute("MenuAccentHex", v270:ToHex())
						v_u_126(v270, v271)
						v_u_127(v270)
						for v272, v273 in pairs(v_u_132) do
							local v274 = v272 == p269 and v270 and v270 or v_u_180
							if v273.fill.BackgroundColor3 ~= v274 or v273.edge ~= nil then
								v273.fill.BackgroundColor3 = v274
								v273.light.BackgroundColor3 = v274:Lerp(v_u_11, 0.31)
								v273.shade.BackgroundColor3 = v274:Lerp(v_u_10, 0.46)
								v273.edge = nil
							end
							v273.hit:SetAttribute("Selected", v272 == p269)
						end
						v_u_37(v_u_143, v_u_10, v270)
						v_u_176(p269)
						local v275 = v_u_148
						local v276 = v_u_2.RaidBosses[p269].name
						local v277 = v_u_19[p269]
						if v_u_98 then
							v276 = v277 or v276
						end
						v275.Text = v276
						v_u_148.TextColor3 = v270:Lerp(v_u_11, 0.64)
					end
					local function v_u_286(p279, p280) -- name: updateTeam
						-- upvalues: (ref) v_u_2, (copy) v_u_98, (copy) v_u_242, (ref) v_u_9, (ref) v_u_11, (ref) v_u_10, (copy) v_u_239, (ref) v_u_3
						local v281 = v_u_2.BossSlot(p280, "raid", p279)
						local v282 = v281 == 0 and (v_u_98 and "\224\184\171\224\184\165\224\184\177\224\184\129" or "MAIN") or v_u_2.PresetLabel(v281)
						v_u_242.caption.Text = (v_u_98 and "\224\184\151\224\184\181\224\184\161\224\184\154\224\184\173\224\184\170 / " or "BOSS TEAM / ") .. v282
						local v283 = v_u_242
						local v284 = v281 == 0 and v_u_9("2C70C7") or v_u_9("8752C7")
						if v283.fill.BackgroundColor3 ~= v284 or v283.edge ~= nil then
							v283.fill.BackgroundColor3 = v284
							v283.light.BackgroundColor3 = v284:Lerp(v_u_11, 0.31)
							v283.shade.BackgroundColor3 = v284:Lerp(v_u_10, 0.46)
							v283.edge = nil
						end
						local v285 = v_u_2.BossView(p280, "raid", p279)
						v_u_239.Text = (v_u_98 and "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\151\224\184\181\224\184\161 " or "TEAM POWER ") .. v_u_3.Number(v_u_2.TeamPower(v285))
					end
					local function v318(p287, p288, p289) -- name: render
						-- upvalues: (copy) p_u_91, (copy) v_u_94, (copy) v_u_96, (ref) v_u_2, (copy) v_u_278, (copy) v_u_286, (copy) v_u_246, (copy) v_u_98, (ref) v_u_9, (copy) v_u_180, (ref) v_u_11, (ref) v_u_10, (copy) v_u_250, (copy) v_u_253, (copy) v_u_182, (copy) v_u_181, (copy) v_u_183, (ref) v_u_18, (ref) v_u_13, (ref) v_u_37, (copy) v_u_184, (copy) v_u_187, (copy) v_u_185, (copy) v_u_190, (ref) v_u_21, (copy) v_u_195, (ref) v_u_3, (ref) v_u_236, (ref) v_u_1, (copy) v_u_215, (copy) v_u_99, (ref) v_u_8, (ref) v_u_196, (copy) p_u_93, (copy) v_u_216, (copy) p_u_92
						if p_u_91.overlay == v_u_94 and v_u_94.Parent then
							local v290 = p_u_91.p
							local v291 = v_u_96.key ~= p287
							local v292 = v_u_2.RaidDifficulties[p288]
							local v293 = p288 ~= v_u_96.index
							local v294 = v_u_96
							local v295 = v_u_96
							v_u_96.key = p287
							v294.index = p288
							v295.diff = v292
							if v291 then
								v_u_278(p287)
							end
							if v291 or (p289 or v_u_96.profile ~= v290) then
								v_u_286(p287, v290)
								local v296 = v290.settings.raidAuto
								v_u_246.caption.Text = (v_u_98 and "\224\185\128\224\184\163\224\184\148\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180" or "AUTO RAID") .. " / " .. (v296 and (v_u_98 and "\224\185\128\224\184\155\224\184\180\224\184\148" or "ON") or (v_u_98 and "\224\184\155\224\184\180\224\184\148" or "OFF"))
								local v297 = v_u_246
								local v298 = v296 and v_u_9("20996D") or v_u_180
								if v297.fill.BackgroundColor3 ~= v298 or v297.edge ~= nil then
									v297.fill.BackgroundColor3 = v298
									v297.light.BackgroundColor3 = v298:Lerp(v_u_11, 0.31)
									v297.shade.BackgroundColor3 = v298:Lerp(v_u_10, 0.46)
									v297.edge = nil
								end
								v_u_250.Text = (v_u_98 and "\224\184\138\224\184\153\224\184\176\224\185\128\224\184\163\224\184\148 " or "RAIDS WON ") .. (v290.stats.raids or 0)
								v_u_253.Text = (v_u_98 and "\224\185\128\224\184\132\224\184\163\224\184\148\224\184\180\224\184\149\224\185\128\224\184\163\224\184\148 " or "RAID CREDITS ") .. v_u_2.MedalCredits(v290) .. " / " .. v_u_2.AwakenMedalWins
							end
							if v293 then
								local v299 = v_u_182
								local v300 = p288 > 1 and v_u_181 or v_u_180
								if v299.fill.BackgroundColor3 ~= v300 or v299.edge ~= nil then
									v299.fill.BackgroundColor3 = v300
									v299.light.BackgroundColor3 = v300:Lerp(v_u_11, 0.31)
									v299.shade.BackgroundColor3 = v300:Lerp(v_u_10, 0.46)
									v299.edge = nil
								end
								local v301 = v_u_183
								local v302 = p288 < #v_u_2.RaidDifficulties and v_u_181 or v_u_180
								if v301.fill.BackgroundColor3 ~= v302 or v301.edge ~= nil then
									v301.fill.BackgroundColor3 = v302
									v301.light.BackgroundColor3 = v302:Lerp(v_u_11, 0.31)
									v301.shade.BackgroundColor3 = v302:Lerp(v_u_10, 0.46)
									v301.edge = nil
								end
								local v303 = v_u_18[v292.id] or v_u_13
								v_u_37(v_u_184, v_u_9("17253D"), v303)
								v_u_187.BackgroundColor3 = v303:Lerp(v_u_10, 0.55)
								v_u_185:SetAttribute("Difficulty", v292.id)
								local v304 = v_u_190
								local v305 = v292.name
								local v306 = v_u_21[v292.id] or v292.name
								if v_u_98 then
									v305 = v306 or v305
								end
								v304.Text = v305
								v_u_195[3].Text = v_u_3.Number(v292.rec)
								if v_u_236 then
									v_u_236:Destroy()
								end
								v_u_236 = require(v_u_1.BossDropPreview).RaidMaterials(p_u_91, v_u_215, v292)
								if v_u_99 and v_u_236 then
									v_u_236.Position = v_u_8(0, 94)
								end
							end
							if v291 or (v293 or (p289 or v_u_96.profile ~= v290)) then
								local v307, v308 = v_u_2.Raid.Stats(p287, v292.id)
								v_u_195[1].Text = v_u_3.Number(v307)
								v_u_195[2].Text = v_u_3.Number(v308)
								v_u_196.Text = (v_u_98 and "\224\185\128\224\184\158\224\184\138\224\184\163 " or "GEMS ") .. v_u_2.GemBonusLabel(v290)
								v_u_195[4].Text = v_u_3.Integer(v_u_2.RaidGemQuote(v290, p287, v292))
							end
							local v309, v310 = p_u_93(p_u_91, v292.id)
							local v311 = v_u_2.DropMultiplier(v290)
							for v312, v313 in ipairs(v_u_216) do
								local v314 = ((v312 ~= 1 or not v309) and true or false) and v310[v312 - 1]
								if v314 then
									v314 = v309 * v310[v312 - 1]
								end
								v313.hint.Visible = v314 ~= nil
								v313.value.Visible = v314 ~= nil
								if v314 == nil then
									continue
								end
								v313.value.Text = v_u_2.DropPercent(v314) .. (v312 == 1 and (" (\195\151" .. v311 .. ")" or "") or "")
							end
							local v315 = table.concat({
								p287,
								v292.id,
								v311,
								v309,
								table.unpack(v310)
							}, "/")
							if v_u_96.dropSignature ~= v315 then
								local v316 = p_u_92:FindFirstChild("RaidDrops")
								if v316 then
									v316:Destroy()
								end
								local v317 = p_u_92:FindFirstChild("RaidMedalPreview")
								if v317 then
									v317:Destroy()
								end
								require(v_u_1.BossDropPreview).Raid(p_u_91, p_u_92, p287, p288)
								v_u_96.dropSignature = v315
							end
							v_u_96.profile = v290
						end
					end
					if v97() then
						v_u_96.render = v318
						v268()
						local v_u_319 = v95:GetAttributeChangedSignal("ThaiText"):Connect(function()
							-- upvalues: (copy) p_u_91, (copy) v_u_94, (copy) v_u_96
							if p_u_91.overlay == v_u_94 and p_u_91.raidPicker == v_u_96 then
								p_u_91:Close(true)
								p_u_91:Raid(v_u_96.key, v_u_96.index)
							end
						end)
						v_u_94.Destroying:Connect(function()
							-- upvalues: (copy) v_u_319, (copy) p_u_91, (copy) v_u_96
							v_u_319:Disconnect()
							if p_u_91.raidPicker == v_u_96 then
								p_u_91.raidPicker = nil
							end
						end)
						return v_u_96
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
function v22.Open(p_u_321, p322, p323, p324) -- name: Open
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_320, (copy) v_u_2
	local v325 = p_u_321.raidPicker
	if v325 and (p_u_321.overlay == v325.layer and (v325.layer.Parent and p_u_321.modalPage == "raid")) then
		v_u_3.HideTooltip()
		local v326 = v325.render
		local v327
		if p322 == v325.key then
			v327 = p323 == v325.index
		else
			v327 = false
		end
		v326(p322, p323, v327)
		return
	else
		local v328 = v_u_4.Page(p_u_321, "RAID BOSS", 1120, 747, function()
			-- upvalues: (copy) p_u_321
			p_u_321:Modes()
		end)
		p_u_321.modalPage = "raid"
		p_u_321.overlay:SetAttribute("RaidStyleVersion", 539)
		local v_u_329 = v_u_320(p_u_321, v328, p324)
		if v_u_329 then
			p_u_321.raidPicker = v_u_329
			v_u_2.WatchGemPreview(p_u_321, function()
				-- upvalues: (ref) v_u_329
				v_u_329.render(v_u_329.key, v_u_329.index, true)
			end)
			v_u_329.render(p322, p323, true)
			if v_u_329.pending then
				local v330 = v_u_329.pending
				v_u_329.pending = nil
				v330()
			end
		end
	end
end
return v22
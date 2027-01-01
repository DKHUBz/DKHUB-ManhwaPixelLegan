-- Path : ReplicatedStorage.ManhwaPixel.ReferenceMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.LootNotices)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = require(script.Parent.ThaiLocalization)
local v_u_5 = game:GetService("TweenService")
local v_u_6 = v_u_3.C
local v7 = {}
local v_u_8 = require(script.Parent.Hunters546)
local v_u_9 = {
	{ "all", "ALL", 120 },
	{ "eggs", "EGGS & BAGS", 200 },
	{ "fighters", "FIGHTERS", 170 },
	{ "consumables", "CONSUMABLES", 210 },
	{ "materials", "MATERIALS", 180 },
	{ "gear", "GEAR", 150 }
}
local v_u_10 = {
	["ranged"] = v_u_6.gold,
	["tank"] = v_u_6.blue,
	["fighter"] = v_u_6.orange,
	["healer"] = v_u_6.green,
	["support"] = v_u_6.cyan
}
local v_u_11 = {
	["fire"] = v_u_6.red,
	["water"] = v_u_6.blue,
	["nature"] = v_u_6.green,
	["light"] = v_u_6.gold,
	["dark"] = v_u_6.purple
}
local function v_u_25(p12, p13, p14, p15, p16, p17, p18, p19, p20) -- name: button
	-- upvalues: (copy) v_u_3
	local v21, v22 = v_u_3.Button(p12, p13, p14, p15, p16, p17, p18, p19, p20)
	v21.TextSize = 16
	if p17 < 36 then
		v_u_3.ResizePanel(v22.Parent.Parent.Parent, p16, p17)
	end
	if p17 >= 40 and (p16 >= 70 and (p13 ~= "" and (p20 and (not p20:find("InventoryCategory_", 1, true) and (p20 ~= "HunterClass" and (p20 ~= "HunterType" and p20 ~= "HunterSort")))))) then
		local v23 = p12:FindFirstAncestorWhichIsA("ScreenGui")
		if v_u_3.DesktopThai() or v23 and (v23.AbsoluteSize.Y > 0 and v23.AbsoluteSize.Y < 520) then
			v21.TextScaled = true
			local v24 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v24, v_u_3.DesktopThai() and 16 or 21)
			v24.MinTextSize = 1
			v24.Parent = v21
		end
	end
	return v21, v22
end
local v_u_26 = v_u_3.PaintButton
local function v_u_28(p27) -- name: rank
	-- upvalues: (copy) v_u_1
	return Color3.fromHex(v_u_1.Rarity[v_u_1.Heroes[p27].r].color)
end
local function v_u_34(p29) -- name: ownedCount
	-- upvalues: (copy) v_u_1
	local v30 = 0
	local v31 = 0
	for v32, v33 in pairs(p29.heroes) do
		if not v_u_1.IsHeroEnabled(v32) then
			continue
		end
		v30 = v30 + 1
		if not v33.awake then
			continue
		end
		v31 = v31 + 1
	end
	return v30, v31
end
local function v_u_44(p35, p36, p37) -- name: awakenStatus
	-- upvalues: (copy) v_u_1
	local v38 = v_u_1.Heroes[p36]
	if p37 and not (p37.awake or v_u_1.IsDivine(p36)) then
		local v39 = p37.level >= 60
		if p36 == "ny_aster" then
			return v39, v39, true, 0, 0
		elseif v38.r == 4 then
			local v40 = p35.medals and p35.medals[p36] or 0
			local v41
			if v39 then
				v41 = v40 >= 1
			else
				v41 = v39
			end
			return v41, v39, v40 >= 1, v40, 1
		else
			local v42 = ({
				2500,
				5000,
				10000,
				0,
				25000
			})[v38.r] or 0
			local v43
			if v39 then
				v43 = v42 <= (p35.gems or 0)
			else
				v43 = v39
			end
			return v43, v39, v42 <= (p35.gems or 0), p35.gems or 0, v42
		end
	else
		return false, false, false, 0, 0
	end
end
local function v_u_47(p45) -- name: autoSellActive
	for _, v46 in pairs(p45.autoSell or {}) do
		if v46 ~= true then
			continue
		end
		return true
	end
	return false
end
local function v_u_54(p48, p49, p50, p51) -- name: matches
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	local v52 = v_u_1.Heroes[p48]
	local v53 = (p49 == "all" or v52.role == p49) and (p50 == "all" or v_u_1.HasElement(v52, p50))
	if v53 then
		v53 = p51 == "" and true or v_u_4.Matches(v52.name, p51, (v52.awakenName or v52.name) .. " " .. v_u_4.Keywords(v52.awakenName or v52.name))
	end
	return v53
end
local function v_u_68(p55, p56, p57, p58, p59, p_u_60) -- name: hunterKeys
	-- upvalues: (copy) v_u_1, (copy) v_u_54
	local v_u_61 = p55.p
	local v62 = {}
	for _, v63 in ipairs(v_u_1.HeroOrder) do
		if not (p56 and v_u_61.heroes[v63]) and (p56 or v_u_1.IsDivine(v63)) or not v_u_54(v63, p57, p58, p59 or "") then
			continue
		end
		table.insert(v62, v63)
	end
	table.sort(v62, function(p64, p65)
		-- upvalues: (copy) p_u_60, (copy) v_u_61, (ref) v_u_1
		if p_u_60 == 2 then
			local v66 = v_u_61.heroes[p64] and (v_u_61.heroes[p64].level or 0) or 0
			local v67 = v_u_61.heroes[p65] and (v_u_61.heroes[p65].level or 0) or 0
			if v66 ~= v67 then
				return v67 < v66
			end
		elseif p_u_60 ~= 3 and v_u_1.Heroes[p64].r ~= v_u_1.Heroes[p65].r then
			return v_u_1.Heroes[p64].r > v_u_1.Heroes[p65].r
		end
		return v_u_1.Heroes[p64].name < v_u_1.Heroes[p65].name
	end)
	return v62
end
local function v_u_113(p69, p70, p71, p72, p73, p74, p75, p76) -- name: stars
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6
	local v77 = v_u_1.StarRank(p70, p71)
	local v78 = p76 or (p75 and p75 - 8 or p74 * 7 + 6)
	local v79 = v77 >= 8 and p69:FindFirstAncestorWhichIsA("ScreenGui")
	if v79 then
		v79 = v79:GetAttribute("ThaiText") == true
	end
	local v80
	if v77 >= 8 then
		v80 = math.max(v79 and 25 or 16, p74) or p74
	else
		v80 = p74
	end
	local v81, v82, v83 = v_u_3.StarFit(v77, p74, v78)
	if v77 >= 8 then
		local v84 = math.floor(v78)
		local v85 = math.max(40, v84)
		local v86 = v80 * 5.6
		local v87 = math.round(v86)
		v83 = math.min(v85, v87)
	end
	if p75 then
		local v88 = (p75 - v83) / 2
		p72 = math.floor(v88) or p72
	end
	local v89 = v_u_3.Frame(p69, "RankOnly", p72, p73, v83, v80, v_u_6.bg)
	v89.BackgroundTransparency = 1
	v89:SetAttribute("StarRank", v77)
	v89:SetAttribute("StarStyle", v_u_1.StarStyleNames[v77])
	if v77 < 8 then
		for v90 = 1, v77 do
			local v91 = v_u_3.Icon
			local v92 = v_u_3.HunterMarks
			local v93 = v_u_1.StarStyle[v77] or 0
			local v94 = (v90 - 1) * v82
			local v95 = (p74 - v81) / 2
			v91(v89, v92, v93, v94, math.floor(v95), v81).Name = "RankStar_" .. v90
		end
		return v89
	end
	local v96 = v_u_1.Rarity[v_u_1.Heroes[p70].r]
	local v97 = v96.name == "DIVINE"
	local v98 = Color3.fromHex(v97 and v_u_1.Rarity[6].color:sub(2) or "FF62B7")
	local v99 = v_u_3.Frame(v89, "SecretRankPill", 0, 0, v83, v80, Color3.fromHex(v97 and "352137" or "370E35"))
	v99.BorderSizePixel = 1
	v99.BorderMode = Enum.BorderMode.Inset
	v99.BorderColor3 = v98
	local v100 = v83 < (v97 and 76 or 60)
	local v101 = v100 and 0 or v80 - (v97 and 5 or 2)
	local v102 = v100 and 2 or v101 + 7
	if v100 or v77 ~= 8 then
		if not v100 then
			local v103 = v101 / 2
			local v104 = math.floor(v103) + 4
			local v105 = v80 / 2
			local v106 = math.floor(v105)
			local v107 = v101 / 2
			local v108 = math.floor(v107)
			v_u_3.Frame(v99, "Flare", v104 - 1, v106 - v108, 2, v108 * 2, v_u_6.gold)
			v_u_3.Frame(v99, "Beam", v104 - v108, v106 - 1, v108 * 2, 2, v_u_6.gold)
			v_u_3.Frame(v99, "Star", v104 - 3, v106 - 3, 6, 6, Color3.fromHex("FFF1A5")).Rotation = 45
		end
	else
		local v109 = v_u_3.Icon(v99, v_u_3.HunterMarks, 4, 3, 1, v101)
		v109.Name = "RankEmblem"
		v109:SetAttribute("Rank", v77)
	end
	local v110 = Instance.new("TextLabel")
	v110.Name = "RankTitle"
	v110.Text = v96.name
	v110.BackgroundTransparency = 1
	v110.TextWrapped = false
	v110.TextScaled = false
	v110.Position = UDim2.fromOffset(v102 - 1, v79 and 0 or -2)
	v110.Size = UDim2.fromOffset(v83 - v102 - 2, v80)
	if v79 then
		v110.TextScaled = true
	end
	local v111 = (v83 - v102 - 4) / 3.8
	local v112 = math.floor(v111)
	v110.TextSize = math.min(v80, v112)
	v110.TextColor3 = Color3.fromHex(v97 and "FFF1F8" or "FFF3FB")
	v110.TextStrokeColor3 = Color3.fromHex("140823")
	v110.TextStrokeTransparency = 0
	v110.ZIndex = v99.ZIndex + 1
	v110.Parent = v99
	return v89
end
function v7.Attach(p114) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_28, (copy) v_u_6, (copy) v_u_25, (copy) v_u_5, (copy) v_u_8, (copy) v_u_68, (copy) v_u_44, (copy) v_u_34, (copy) v_u_2, (copy) v_u_113, (copy) v_u_10, (copy) v_u_11, (copy) v_u_26, (copy) v_u_9, (copy) v_u_4, (copy) v_u_47
	function p114.HunterGrade(p_u_115, p_u_116) -- name: HunterGrade
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_28, (ref) v_u_6, (ref) v_u_25, (ref) v_u_5
		local v117 = p_u_115.p.heroes[p_u_116]
		if v117 then
			local v_u_118 = v_u_1.Heroes[p_u_116]
			local v_u_119 = v117.copies or 0
			local v_u_120 = v117.grade
			local function v121() -- name: back
				-- upvalues: (copy) p_u_115, (copy) p_u_116
				p_u_115.selectedHunter = p_u_116
				p_u_115:Heroes()
			end
			local v_u_122 = p_u_115:ReferenceModal("HUNTER GRADE", 800, 490, v121)
			p_u_115.modalPage = "hunter_grade"
			local v123 = v_u_3.Panel(v_u_122, "GradeArt", 26, 65, 236, 246, v_u_28(p_u_116))
			v_u_3.Portrait(v123, p_u_116, 4, 5, 214, v117.awake, 0.8, nil, v_u_1.HunterLook(p_u_115.p, p_u_116))
			v_u_3.HunterGradeBadge(v123, v_u_120, 152, 184, 64, 43)
			local v124 = Enum.TextXAlignment.Center
			local v125 = string.upper(v_u_118.name)
			local v126 = v_u_6.silver
			local v127 = v_u_3.Text(v_u_122, v125, 27, 318, 234, 35, 21, v126, v124)
			v127.TextSize = 21
			v127.TextYAlignment = Enum.TextYAlignment.Center
			v127.TextWrapped = false
			v127.TextScaled = true
			local v128 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v128, 21)
			v128.MinTextSize = 1
			v128.Parent = v127
			local v129 = "LV " .. v117.level .. " / " .. v_u_1.LevelCap(p_u_116, v117)
			local v130 = v_u_6.gold
			local v131 = v_u_3.Text(v_u_122, v129, 27, 358, 234, 32, 19, v130, v124)
			v131.TextSize = 19
			v131.TextYAlignment = Enum.TextYAlignment.Center
			v131.TextWrapped = false
			v131.TextScaled = true
			local v132 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v132, 19)
			v132.MinTextSize = 1
			v132.Parent = v131
			local v133 = "GRADE +" .. v_u_120 .. " / +5" .. (v_u_120 == 5 and "  MAX" or "")
			local v134 = v_u_6.gold
			local v135 = v_u_3.Text(v_u_122, v133, 290, 62, 465, 45, 29, v134, v124)
			v135.TextSize = 29
			v135.TextYAlignment = Enum.TextYAlignment.Center
			v135.TextWrapped = false
			v135.TextScaled = true
			local v136 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v136, 29)
			v136.MinTextSize = 1
			v136.Parent = v135
			v135.Name = "GradeProgress"
			for v137 = 1, 5 do
				local v138 = (v137 - 1) * 96 + 289
				if v137 <= v_u_120 then
					v_u_3.HunterGradeBadge(v_u_122, v137, v138, 115, 87, 56, "GradeStep" .. v137)
				else
					local v139 = v137 <= v_u_120 + v_u_119 and v_u_6.green or v_u_6.line
					local v140 = v_u_3.Panel(v_u_122, "GradeStep" .. v137, v138, 119, 87, 56, v139)
					v140.BackgroundColor3 = v139:Lerp(v_u_6.bg, 0.6)
					local v141 = "+" .. v137
					if v139 == v_u_6.line then
						v139 = v_u_6.muted or v139
					end
					local v142 = v_u_3.Text(v140, v141, 0, 0, 75, 43, 21, v139, v124)
					v142.TextSize = 21
					v142.TextYAlignment = Enum.TextYAlignment.Center
				end
			end
			local v143 = "BASE HP & ATK  +" .. v_u_120 * 8 .. "%"
			local v144 = v_u_6.green
			local v145 = v_u_3.Text(v_u_122, v143, 284, 185, 478, 35, 21, v144, v124)
			v145.TextSize = 21
			v145.TextYAlignment = Enum.TextYAlignment.Center
			local v146 = "MATCHING COPIES  x" .. v_u_119
			local v147 = v_u_6.silver
			local v148 = v_u_3.Text(v_u_122, v146, 284, 225, 478, 32, 20, v147, v124)
			v148.TextSize = 20
			v148.TextYAlignment = Enum.TextYAlignment.Center
			local v149 = v_u_120 == 5 and ("MAX GRADE  /  EXTRA PULLS GIVE " .. (v_u_118.r >= 4 and "A MYTHIC TOKEN" or 10 + v_u_118.r * 10 .. " GEMS") or "ONE MATCHING COPY = +1 GRADE") or "ONE MATCHING COPY = +1 GRADE"
			local v150 = (p_u_116 == "ny_aster" or v_u_1.IsDivine(p_u_116)) and v_u_120 == 5 and (p_u_115.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\129\224\184\163\224\184\148\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\128\224\184\129\224\185\135\224\184\154\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179\224\185\132\224\184\167\224\185\137\224\185\129\224\184\154\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129" or "MAX GRADE  /  KEEP EXTRA COPIES SEALED") or v149
			local v151 = v_u_6.cyan
			local v152 = v_u_3.Text(v_u_122, v150, 284, 269, 478, 32, 17, v151, v124)
			v152.TextSize = 17
			v152.TextYAlignment = Enum.TextYAlignment.Center
			v152.TextWrapped = false
			v152.TextScaled = true
			local v153 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v153, 17)
			v153.MinTextSize = 1
			v153.Parent = v152
			if v_u_1.IsDivine(p_u_116) then
				local v_u_154 = p_u_115.gui:GetAttribute("ThaiText")
				local v_u_155, v_u_156 = v_u_1.CanResealDivine(p_u_115.p, p_u_116)
				local v_u_157 = (p_u_115.p.fighterItems or {})[p_u_116] or 0
				local v158 = v_u_119 == 0
				local v_u_159
				if v158 then
					v_u_159 = v_u_154 and "\224\184\156\224\184\153\224\184\182\224\184\129\224\184\149\224\184\177\224\184\167\224\184\171\224\184\165\224\184\177\224\184\129" or "SEAL HUNTER"
				else
					v_u_159 = v_u_154 and "\224\184\156\224\184\153\224\184\182\224\184\129\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179 1 \224\184\149\224\184\177\224\184\167" or "SEAL 1 SPARE"
				end
				local function v_u_160() -- name: restore
					-- upvalues: (copy) p_u_115, (copy) p_u_116
					if p_u_115.p.heroes[p_u_116] then
						p_u_115:HunterGrade(p_u_116)
					else
						p_u_115.selectedHunter = p_u_116
						p_u_115:Heroes()
					end
				end
				local function v163() -- name: seal
					-- upvalues: (copy) v_u_155, (copy) p_u_115, (copy) v_u_156, (copy) v_u_154, (copy) v_u_118, (copy) p_u_116, (copy) v_u_119, (copy) v_u_120, (copy) v_u_157, (copy) v_u_160, (copy) v_u_159
					if v_u_155 then
						local v161
						if v_u_156 == "base" then
							v161 = v_u_154 and "\224\184\156\224\184\153\224\184\182\224\184\129\224\184\149\224\184\177\224\184\167\224\184\171\224\184\165\224\184\177\224\184\129 +0 \224\184\165\224\184\135\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\132\224\184\171\224\184\161? \224\184\136\224\184\176\224\185\131\224\184\138\224\185\137\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\136\224\184\153\224\184\129\224\184\167\224\185\136\224\184\178\224\184\136\224\184\176\224\185\129\224\184\129\224\184\176\224\184\156\224\184\153\224\184\182\224\184\129 \224\184\171\224\184\178\224\184\129\224\185\128\224\184\151\224\184\163\224\184\148\224\184\171\224\184\163\224\184\183\224\184\173\224\184\130\224\184\178\224\184\162 \224\184\149\224\184\177\224\184\167\224\184\136\224\184\176\224\184\162\224\185\137\224\184\178\224\184\162\224\185\132\224\184\155\224\184\171\224\184\178\224\184\156\224\184\185\224\185\137\224\184\163\224\184\177\224\184\154 \224\185\129\224\184\149\224\185\136\224\184\132\224\185\136\224\184\178\224\184\156\224\184\185\224\184\129\224\184\158\224\184\177\224\184\153\224\185\129\224\184\165\224\184\176\224\184\149\224\184\163\224\184\178\224\184\162\224\184\177\224\184\135\224\184\173\224\184\162\224\184\185\224\185\136\224\184\129\224\184\177\224\184\154\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181\224\184\132\224\184\184\224\184\147" or "Seal your +0 hunter? Unseal it to fight again. A trade or sale transfers the hunter. Bond and Crest stay on your account."
						else
							v161 = v_u_154 and "\224\184\162\224\185\137\224\184\178\224\184\162\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179 1 \224\184\149\224\184\177\224\184\167\224\185\132\224\184\155\224\185\128\224\184\155\224\185\135\224\184\153\224\184\156\224\184\153\224\184\182\224\184\129\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\151\224\184\163\224\184\148\224\184\171\224\184\163\224\184\183\224\184\173\224\184\165\224\184\135\224\184\130\224\184\178\224\184\162\224\185\132\224\184\171\224\184\161? \224\184\149\224\184\177\224\184\167\224\184\171\224\184\165\224\184\177\224\184\129\224\185\129\224\184\165\224\184\176\224\185\128\224\184\129\224\184\163\224\184\148\224\185\128\224\184\148\224\184\180\224\184\161\224\184\136\224\184\176\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153" or "Seal one unused copy in the bag for trade or auction? Your active hunter and grade stay the same."
						end
						p_u_115:Confirm(v_u_118.name .. "\n" .. v161, function()
							-- upvalues: (ref) p_u_115, (ref) p_u_116, (ref) v_u_156, (ref) v_u_119, (ref) v_u_120, (ref) v_u_157
							p_u_115:Request("ResealDivine", {
								["key"] = nil,
								["mode"] = nil,
								["confirm"] = true,
								["copies"] = nil,
								["grade"] = nil,
								["expected"] = nil,
								["key"] = p_u_116,
								["mode"] = v_u_156,
								["copies"] = v_u_119,
								["grade"] = v_u_120,
								["expected"] = v_u_157
							}, function()
								-- upvalues: (ref) p_u_115, (ref) p_u_116
								if not p_u_115.p.heroes[p_u_116] and p_u_115.selectedHunter == p_u_116 then
									p_u_115.selectedHunter = nil
								end
								p_u_115.inventoryFilter = "fighters"
								p_u_115.inventorySelected = "fighter_" .. p_u_116
								p_u_115.inventorySearch = ""
								p_u_115.mobileInventoryY = 0
								p_u_115:Inventory(true)
							end, function(p162)
								-- upvalues: (ref) p_u_115, (ref) p_u_116
								if p_u_115.p.heroes[p_u_116] then
									p_u_115:HunterGrade(p_u_116)
								else
									p_u_115.selectedHunter = p_u_116
									p_u_115:Heroes()
								end
								p_u_115:Toast(p162, true)
							end)
						end, v_u_160, v_u_159)
					else
						p_u_115:Toast(v_u_156, true)
					end
				end
				if v158 and v_u_120 > 0 then
					local v164 = v_u_6.muted
					local v165 = v_u_3.Text(v_u_122, v_u_154 and "\224\184\156\224\184\153\224\184\182\224\184\129\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\149\224\184\177\224\184\167\224\184\171\224\184\165\224\184\177\224\184\129 +0 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\131\224\184\138\224\185\137" or "Only a +0 hunter or unused copies can be sealed.", 284, 308, 478, 75, 17, v164, v124)
					v165.TextSize = 17
					v165.TextYAlignment = Enum.TextYAlignment.Center
					v165.TextWrapped = true
					v165.TextScaled = true
					local v166 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v166, 17)
					v166.MinTextSize = 1
					v166.Parent = v165
				else
					v_u_25(v_u_122, v_u_159, 288, 318, 475, 58, v163, v_u_155 and v_u_6.blue or v_u_6.line, "GradeSealDivine")
				end
			else
				local v167 = v_u_6.muted
				local v168 = v_u_3.Text(v_u_122, "+8% per copy from the next battle.\nXP scrolls raise level separately.", 284, 308, 478, 75, 17, v167, v124)
				v168.TextSize = 17
				v168.TextYAlignment = Enum.TextYAlignment.Center
			end
			v_u_25(v_u_122, "BACK", 26, 408, 236, 58, v121, v_u_6.line, "GradeBack")
			local function v_u_172(p169) -- name: apply
				-- upvalues: (copy) p_u_115, (copy) p_u_116, (copy) v_u_120, (copy) v_u_122, (ref) v_u_5
				p_u_115:Request("HunterGrade", {
					["key"] = p_u_116,
					["count"] = p169,
					["grade"] = v_u_120
				}, function()
					-- upvalues: (ref) v_u_122, (ref) p_u_115, (ref) p_u_116, (ref) v_u_5
					if v_u_122.Parent then
						if p_u_115.audio then
							p_u_115.audio:Play("reward")
						end
						p_u_115:HunterGrade(p_u_116)
						local v170 = p_u_115.overlay:FindFirstChild("GradeProgress", true)
						if v170 then
							local v171 = Instance.new("UIScale")
							v171.Scale = 0.84
							v171.Parent = v170
							v_u_5:Create(v171, TweenInfo.new(0.28, Enum.EasingStyle.Back), {
								["Scale"] = 1
							}):Play()
						end
					end
				end)
			end
			if v_u_119 > 0 then
				v_u_25(v_u_122, "GRADE UP +1", 288, 408, v_u_119 > 1 and 220 or 475, 58, function()
					-- upvalues: (copy) v_u_172
					v_u_172(1)
				end, v_u_6.green, "GradeOne")
				if v_u_119 > 1 then
					v_u_25(v_u_122, "USE ALL  +" .. v_u_119, 517, 408, 246, 58, function()
						-- upvalues: (copy) v_u_172, (copy) v_u_119
						v_u_172(v_u_119)
					end, v_u_6.gold, "GradeAll")
					return
				end
			else
				if p_u_116 == "ny_aster" and v_u_120 < 5 then
					v_u_25(v_u_122, p_u_115.gui:GetAttribute("ThaiText") and "\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\185\129\224\184\154\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129" or "SEALED ASTER", 288, 408, 475, 58, function()
						-- upvalues: (copy) p_u_115
						require(script.Parent.NYMenu).Acquire(p_u_115)
					end, v_u_6.blue, "GradeSummon")
					return
				end
				v_u_25(v_u_122, v_u_120 == 5 and "MAX GRADE" or "SUMMON FOR COPIES", 288, 408, 475, 58, v_u_120 < 5 and function()
					-- upvalues: (copy) p_u_115
					p_u_115:Summon()
				end or nil, v_u_120 < 5 and v_u_6.blue or v_u_6.line, "GradeSummon")
			end
		end
	end
	function p114.ComputeModalFit(p173, p174, p175, p176, p177) -- name: ComputeModalFit
		-- upvalues: (ref) v_u_3
		local v178 = p173.designWidth or 1280
		local v179 = p173.designHeight or 720
		local v180 = p173.gui
		if v180 then
			if p173.gui.AbsoluteSize.Y < 520 then
				v180 = v179 < v178
			else
				v180 = false
			end
		end
		local v181
		if v180 then
			v181 = p173.gui:GetAttribute("ThaiText") and 1.29 or 1.16
		else
			v181 = v_u_3.DesktopThai() and 1.18 or 1
		end
		local v182 = (v178 - 28) / (p174 + 24)
		local v183 = (v179 - 18) / (p175 + 42)
		local v184 = math.min(v181, v182, v183)
		if p177 == "SUMMON HUNTERS" then
			local v185 = v178 * 0.728 / p174
			local v186 = v179 * 0.882 / p175
			v184 = math.min(v184, v185, v186)
		end
		if p173.gui and (p173.gui.AbsoluteSize.Y < 520 and (p177 == "HUNTER GRADE" or p177 == "CONFIRM AUCTION")) then
			local v187 = (v178 - 110) / p174
			local v188 = (v179 - 26) / (p175 + 52)
			v184 = math.min(1.3, v187, v188)
		end
		local v189 = 14
		if p176 and (p173.gui and p173.gui.AbsoluteSize.Y > 0) then
			local v190 = p173.gui.AbsoluteSize.Y / v179
			local v191 = game:GetService("GuiService").TopbarInset
			if (v178 - p174 * v184) * v190 * 0.5 < v191.Min.X + 4 and v191.Height > 0 then
				local v192 = (v191.Max.Y + 4) / v190
				local v193 = (v179 - v192 - 5 / v190) / (p175 - 36)
				v184 = math.min(v184, v193)
				local v194 = v192 - (v179 - p175 * v184) * 0.5 - v184 * 36
				v189 = math.max(v189, v194)
			end
		end
		return v184, v189
	end
	function p114.ReferenceModal(p_u_195, p196, p197, p198, p199) -- name: ReferenceModal
		-- upvalues: (ref) v_u_3, (ref) v_u_6, (ref) v_u_5
		local v200 = p_u_195.overlay
		if v200 then
			v200 = p_u_195.overlay:GetAttribute("ReferenceTitle") == p196
		end
		p_u_195:Close(true)
		local v201 = v_u_3.Frame(p_u_195.canvas, "ModalOverlay", 0, 0, 1280, 720, v_u_6.bg)
		v201.Size = UDim2.fromScale(1, 1)
		v201.BackgroundTransparency = 0.3
		v201.ZIndex = 100
		v201.Active = true
		v201:SetAttribute("ReferenceTitle", p196)
		p_u_195.overlay = v201
		task.defer(require(script.Parent.BossLanguage).Mount, p_u_195, v201)
		v_u_3.MenuTheme(v201, p196)
		local v202 = Color3.fromHex(v201:GetAttribute("MenuAccentHex"))
		local v203, v204 = v_u_3.Panel(v201, "Modal", 0, 0, p197, p198, v202)
		local v205, v206 = p_u_195:ComputeModalFit(p197, p198, true, p196)
		v204.AnchorPoint = Vector2.new(0.5, 0.5)
		v204.Position = UDim2.new(0.5, 0, 0.5, v206)
		v204:SetAttribute("MenuScale", v205)
		v204:SetAttribute("ReferenceWidth", p197)
		v204:SetAttribute("ReferenceHeight", p198)
		local v207 = Instance.new("UIScale")
		v207.Name = "MenuPop"
		v207.Scale = v205
		v207.Parent = v204
		local v208 = v_u_3.Frame(v203, "ReferenceBody", -6, -6, p197, p198, v_u_6.bg)
		v208.BackgroundTransparency = 1
		v208:SetAttribute("ReferenceCoordinates", true)
		local v209 = p197 - 120
		local v210 = math.min(v209, 520)
		local v211 = v_u_3.Panel(v208, "TitleRibbon", (p197 - v210) / 2, -30, v210, 66, v202)
		v211.BackgroundColor3 = v202:Lerp(v_u_6.bg, 0.15)
		local v212 = p196 == "INVENTORY" and p_u_195.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" or p196
		local v213 = v210 - 52
		local v214 = v_u_6.silver
		local v215 = Enum.TextXAlignment.Center
		local v216 = v_u_3.Text(v211, v212, 20, 0, v213, 44, 34, v214, v215)
		v216.TextSize = 34
		v216.TextYAlignment = Enum.TextYAlignment.Center
		v216.TextWrapped = false
		v216.TextScaled = true
		local v217 = Instance.new("UITextSizeConstraint")
		v_u_3.MenuCap(v217, 34)
		v217.MinTextSize = 1
		v217.Parent = v216
		for _, v218 in ipairs({ (p197 - v210) / 2 - 10, (p197 + v210) / 2 - 2 }) do
			v_u_3.Frame(v208, "RibbonFold", v218, -16, 13, 55, v202:Lerp(v_u_6.bg, 0.55)).ZIndex = v211.ZIndex - 1
		end
		if p196 ~= "RAID BOSS" then
			local v219 = v208.TitleRibbon
			require(script.Parent.PixelWindowFrame).Plaque(v219)(v202)
			for _, v220 in v208:GetChildren() do
				if v220.Name ~= "RibbonFold" then
					continue
				end
				v220.Visible = false
			end
		end
		local v221 = p197 - 50
		local v222 = v_u_6.red
		local v223, _ = v_u_3.Button(v208, "X", v221, -13, 60, 60, function()
			-- upvalues: (copy) p_u_195
			p_u_195:Close()
		end, v222, "Close")
		v223.TextSize = 16
		v223.BackgroundTransparency = 1
		v223.AnchorPoint = Vector2.new(0.5, 0.5)
		v223.Position = UDim2.fromScale(0.5, 0.5)
		v223.Size = UDim2.fromOffset(60, 60)
		if p_u_195.gui:GetAttribute("ThaiText") then
			v223.TextSize = 28
		end
		if p199 then
			local v224 = p198 / 2
			local v225 = math.floor(v224) - 30
			local v226 = v_u_6.blue
			local v227, _ = v_u_3.Button(v208, "<", -42, v225, 56, 56, p199, v226, "NavBack")
			v227.TextSize = 16
			v227.TextSize = 28
			v227.BackgroundTransparency = 1
			v227.AnchorPoint = Vector2.new(0.5, 0.5)
			v227.Position = UDim2.fromScale(0.5, 0.5)
			v227.Size = UDim2.fromOffset(64, 84)
		end
		if v200 then
			v207.Scale = v205
			v204.Position = UDim2.new(0.5, 0, 0.5, v206)
			return v208
		end
		if p_u_195.audio then
			p_u_195.audio:Play("open")
		end
		v201.BackgroundTransparency = 0.5
		v_u_5:Create(v201, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
			["BackgroundTransparency"] = 0.3
		}):Play()
		return v208
	end
	function p114.BestLoadout(p_u_228, p_u_229) -- name: BestLoadout
		-- upvalues: (ref) v_u_6, (ref) v_u_1, (ref) v_u_3
		local v230 = require(script.Parent.MenuKit)
		local v231 = Enum.TextXAlignment.Center
		local v_u_232 = p_u_228.inspectTeamSlot or p_u_228.p.teamSlot
		local function v233()
			-- upvalues: (copy) p_u_228
			p_u_228:Heroes()
		end
		local v234 = v230.Page(p_u_228, "AUTO EQUIP", 910, 576, v233)
		p_u_228.modalPage = "auto_loadout"
		for v235, v_u_236 in ipairs({
			{ "team", "BEST HUNTERS" },
			{ "gear", "BEST GEAR" },
			{ "both", "HUNTERS + GEAR" }
		}) do
			v230.Button(v234, "AutoMode_" .. v_u_236[1], v_u_236[2], 25 + (v235 - 1) * 290, 56, 280, 61, function()
				-- upvalues: (copy) p_u_228, (copy) v_u_236
				p_u_228:BestLoadout(v_u_236[1])
			end, p_u_229 == v_u_236[1] and v_u_6.gold or v_u_6.blue, 19)
		end
		local v_u_237, v_u_238, v_u_239, v_u_240 = v_u_1.SuggestLoadout(p_u_228.p, v_u_232, p_u_229)
		local v241
		if #v_u_237 > 0 then
			if v_u_240 < v_u_239 then
				v241 = true
			elseif p_u_229 == "gear" then
				v241 = false
			else
				v241 = v_u_1.ComboTeamKey(v_u_237) ~= v_u_1.ComboTeamKey(p_u_228.p.teams[v_u_232])
			end
		else
			v241 = false
		end
		v230.Text(v234, "Preset", "TEAM " .. v_u_1.PresetLabel(v_u_232), 25, 124, 210, 47, 22, v_u_6.gold, v231)
		v230.Text(v234, "ComparePower", v_u_3.Integer(v_u_240) .. "   >   " .. v_u_3.Integer(v_u_239), 245, 124, 640, 47, 24, v_u_6.cyan, v231)
		for v242, v243 in ipairs(v_u_237) do
			local v244 = p_u_228.p.heroes[v243]
			local v245 = v_u_3.Frame(v234, "Proposed_" .. v242, 26 + (v242 - 1) * 216, 177, 205, 223, v_u_6.panel:Lerp(v_u_6.bg, 0.23))
			v_u_3.HunterTile(v245, "Portrait", v243, v244, 54, 2, 96, 0.7, v_u_1.HunterLook(p_u_228.p, v243))
			v230.Text(v245, "Name", v_u_1.Heroes[v243].shortName or v_u_1.Heroes[v243].name, 5, 99, 183, 36, 17, v_u_6.silver, v231)
			for v246 = 1, 2 do
				local v247 = p_u_228.p.gear[v_u_238[v243][v246]]
				if not v247 then
					continue
				end
				v_u_3.GearArt(v245, v_u_1.GearById[v247.def], (v246 - 1) * 78 + 26, 139, 63, v247)
			end
		end
		local v248 = p_u_229 == "team" and "CHANGES HUNTERS ONLY. EQUIPMENT STAYS WITH EACH HUNTER." or "USES FREE GEAR AND SWAPS WITHIN THIS TEAM. OTHER PRESETS STAY THE SAME."
		local v249 = not v241 and #v_u_237 > 0 and "NO HIGHER POWER FOUND. CURRENT LOADOUT KEPT." or v248
		v230.Text(v234, "Scope", v249, 24, 404, 862, 60, 17, v_u_6.muted, v231)
		v230.Button(v234, "CancelBest", "CANCEL", 25, 472, 371, 76, v233, v_u_6.line, 22)
		v230.Button(v234, "ApplyBest", p_u_228.gui:GetAttribute("ThaiText") and "\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153" or "APPLY", 412, 472, 470, 76, v241 and function()
			-- upvalues: (copy) p_u_228, (copy) v_u_237, (copy) v_u_238, (copy) v_u_232, (copy) p_u_229, (copy) v_u_240, (copy) v_u_239
			p_u_228:Request("AutoEquipBest", {
				["team"] = nil,
				["gear"] = nil,
				["confirm"] = true,
				["slot"] = nil,
				["mode"] = nil,
				["before"] = nil,
				["power"] = nil,
				["team"] = v_u_237,
				["gear"] = v_u_238,
				["slot"] = v_u_232,
				["mode"] = p_u_229,
				["before"] = v_u_240,
				["power"] = v_u_239
			}, function()
				-- upvalues: (ref) p_u_228, (ref) v_u_237
				p_u_228.selectedHunter = v_u_237[1]
				p_u_228:Heroes()
			end)
		end or nil, v241 and v_u_6.green or v_u_6.line, 21).Interactable = v241
	end
	function p114.Heroes(p250) -- name: Heroes
		-- upvalues: (ref) v_u_8, (ref) v_u_68, (ref) v_u_44, (ref) v_u_34
		v_u_8.open(p250, v_u_68, v_u_44, v_u_34)
	end
	function p114.IndexEntry(p_u_251, p_u_252, p253) -- name: IndexEntry
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_25, (ref) v_u_6, (ref) v_u_3, (ref) v_u_28, (ref) v_u_113, (ref) v_u_10, (ref) v_u_11
		if v_u_1.IsDivine(p_u_252) then
			return
		elseif v_u_1.IsHeroEnabled(p_u_252) then
			v_u_2.Open(p_u_251, "hunter_" .. p_u_252)
			local v254 = v_u_1.Kit(p_u_252, p253)
			local v255 = {
				["level"] = nil,
				["grade"] = 0,
				["awake"] = nil,
				["gear"] = nil,
				["crest"] = "",
				["bond"] = 1,
				["level"] = v_u_1.IsDivine(p_u_252) and 80 or 1,
				["awake"] = p253,
				["gear"] = {}
			}
			local v256 = v_u_1.HeroStats({
				["heroes"] = nil,
				["gear"] = nil,
				["pets"] = nil,
				["petId"] = "",
				["heroes"] = {
					[p_u_252] = v255
				},
				["gear"] = {},
				["pets"] = {}
			}, p_u_252)
			local v257 = p_u_251:ReferenceModal(string.upper(p253 and v254.awakenName or v254.name), 910, 530, function() -- name: back
				-- upvalues: (copy) p_u_251
				p_u_251:Index(true)
			end)
			p_u_251.modalPage = "index_entry"
			local v258 = Enum.TextXAlignment.Center
			v_u_25(v257, "BASE FORM", 22, 49, 153, 52, function()
				-- upvalues: (copy) p_u_251, (copy) p_u_252
				p_u_251:IndexEntry(p_u_252, false)
			end, p253 and v_u_6.line or v_u_6.gold, "IndexBase")
			if not v_u_1.IsDivine(p_u_252) then
				v_u_25(v257, "AWAKENED", 182, 49, 153, 52, function()
					-- upvalues: (copy) p_u_251, (copy) p_u_252
					p_u_251:IndexEntry(p_u_252, true)
				end, p253 and v_u_6.orange or v_u_6.line, "IndexAwake")
			end
			local v259 = v_u_3.Panel(v257, "IndexPreview", 22, 112, 313, 305, v_u_28(p_u_252))
			local v260 = v_u_3.AnimatedPortrait(v259, p_u_252, 20, 3, 260, p253, nil, true)
			if v_u_3.MaskLockedAwake(v260, p253, p_u_251.p.heroes[p_u_252]) then
				local v261 = v_u_6.gold
				local v262 = v_u_3.Text(v259, "LOCKED", 5, 5, 290, 30, 18, v261, v258)
				v262.TextSize = 18
				v262.TextYAlignment = Enum.TextYAlignment.Center
				v262.ZIndex = v260.ZIndex + 1
			end
			v_u_113(v259, p_u_252, p253, 0, 263, 24, 301)
			v_u_3.Icon(v257, v_u_1.Assets.Badges, v_u_1.RoleIcons[v254.role], 25, 426, 32)
			local v263 = v254.role:upper()
			local v264 = v_u_10[v254.role]
			local v265 = v_u_3.Text(v257, v263, 61, 426, 109, 32, 18, v264, v258)
			v265.TextSize = 18
			v265.TextYAlignment = Enum.TextYAlignment.Center
			v265.TextWrapped = false
			v265.TextScaled = true
			local v266 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v266, 18)
			v266.MinTextSize = 1
			v266.Parent = v265
			v_u_3.Icon(v257, v_u_1.Assets.Badges, v_u_1.ElementIcons[v254.element], 185, 426, 32)
			local v267 = v_u_1.ElementName(v254)
			local v268 = v_u_11[v254.element]
			local v269 = v_u_3.Text(v257, v267, 222, 426, 110, 32, 18, v268, v258)
			v269.TextSize = 18
			v269.TextYAlignment = Enum.TextYAlignment.Center
			v269.TextWrapped = false
			v269.TextScaled = true
			local v270 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v270, 18)
			v270.MinTextSize = 1
			v270.Parent = v269
			local v271 = v_u_1.IsDivine(p_u_252) and "LEVEL 80 / DIVINE" or "LEVEL 1 / NO BONUSES"
			local v272 = v_u_6.muted
			local v273 = v_u_3.Text(v257, v271, 22, 464, 313, 37, 17, v272, v258)
			v273.TextSize = 17
			v273.TextYAlignment = Enum.TextYAlignment.Center
			v273.TextWrapped = false
			v273.TextScaled = true
			local v274 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v274, 17)
			v274.MinTextSize = 1
			v274.Parent = v273
			local v275 = {}
			local v276 = { "HP", v256.hp }
			local v277 = { "ATK", v256.atk }
			local v278 = { "INTERVAL", string.format("%.2fs", v256.interval) }
			local v279 = {}
			local v280 = v256.crit * 100
			__set_list(v279, 1, {"CRIT", math.round(v280) .. "%"})
			__set_list(v275, 1, {v276, v277, v278, v279})
			for v281, v282 in ipairs(v275) do
				local v283 = v_u_3.Panel
				local v284 = "IndexStat_" .. v282[1]
				local v285 = 352 + (v281 - 1) % 2 * 272
				local v286 = (v281 - 1) / 2
				local v287 = v283(v257, v284, v285, math.floor(v286) * 57 + 49, 263, 51, v_u_6.line)
				v_u_3.StatIcon(v287, v282[1], 2, 4, 29)
				local v288 = v282[1]
				local v289 = v_u_6.silver
				local v290 = Enum.TextXAlignment.Left
				local v291 = v_u_3.Text(v287, v288, 40, 0, 117, 37, 17, v289, v290)
				v291.TextSize = 17
				v291.TextYAlignment = Enum.TextYAlignment.Center
				v291.TextWrapped = false
				v291.TextScaled = true
				local v292 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v292, 17)
				v292.MinTextSize = 1
				v292.Parent = v291
				local v293 = v282[2]
				local v294 = tostring(v293)
				local v295 = v_u_6.green
				local v296 = Enum.TextXAlignment.Right
				local v297 = v_u_3.Text(v287, v294, 156, 0, 88, 37, 19, v295, v296)
				v297.TextSize = 19
				v297.TextYAlignment = Enum.TextYAlignment.Center
				v297.TextWrapped = false
				v297.TextScaled = true
				local v298 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v298, 19)
				v298.MinTextSize = 1
				v298.Parent = v297
			end
			local v299 = {
				{ "ATTACK", v254.attackText or "Standard attack based on class, attack power and interval.", v_u_6.cyan },
				{ "SPECIAL / " .. v254.special:upper(), v254.specialText, v_u_6.gold },
				{ "PASSIVE / " .. v254.passive:upper(), v254.passiveText, v_u_6.orange }
			}
			for v300, v301 in ipairs(v299) do
				local v302 = v_u_3.Panel(v257, "IndexSkill" .. v300, 352, 164 + (v300 - 1) * 116, 535, 110, v_u_6.line)
				if v300 == 3 then
					require(script.Parent.HunterPassiveView).Mount(v302, v254, 8, 1, 506, 94)
				else
					local v303 = v300 == 1 and v254.attackType
					if not v303 then
						if v300 == 2 then
							v303 = v254.ultInfo
						else
							v303 = false
						end
					end
					local v304 = v301[1]
					local v305 = v301[3]
					local v306 = Enum.TextXAlignment.Left
					local v307 = v_u_3.Text(v302, v304, 10, 2, 502, 22, 17, v305, v306)
					v307.TextSize = 17
					v307.TextYAlignment = Enum.TextYAlignment.Center
					v307.TextWrapped = false
					v307.TextScaled = true
					local v308 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v308, 17)
					v308.MinTextSize = 1
					v308.Parent = v307
					if v303 then
						local v309 = v_u_6.green
						local v310 = Enum.TextXAlignment.Left
						local v311 = v_u_3.Text(v302, v303, 10, 24, 502, 21, 16, v309, v310)
						v311.TextSize = 16
						v311.TextYAlignment = Enum.TextYAlignment.Center
						v311.TextWrapped = false
						v311.TextScaled = true
						local v312 = Instance.new("UITextSizeConstraint")
						v_u_3.MenuCap(v312, 16)
						v312.MinTextSize = 1
						v312.Parent = v311
					end
					local v313 = v301[2]
					local v314 = v_u_6.silver
					local v315 = Enum.TextXAlignment.Left
					local v316 = v_u_3.Text(v302, v313, 10, v303 and 45 or 26, 502, v303 and 53 or 70, 16, v314, v315)
					v316.TextSize = 16
					v316.TextYAlignment = Enum.TextYAlignment.Center
					v316.TextWrapped = true
					v316.TextScaled = true
					local v317 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v317, 16)
					v317.MinTextSize = 1
					v317.Parent = v316
				end
			end
		end
	end
	function p114.Index(p_u_318, p319) -- name: Index
		-- upvalues: (ref) v_u_34, (ref) v_u_1, (ref) v_u_3, (ref) v_u_6, (ref) v_u_2, (ref) v_u_26, (ref) v_u_68, (ref) v_u_25, (ref) v_u_113, (ref) v_u_10
		local v320 = p_u_318:UseCompactLayout()
		local v_u_321 = p_u_318.p
		local v_u_322, v323 = v_u_34(v_u_321)
		for v324 in pairs(v_u_321.heroes) do
			if not v_u_1.IsDivine(v324) then
				continue
			end
			v_u_322 = v_u_322 - 1
		end
		p_u_318.indexFilter = p_u_318.indexFilter or "all"
		local v325 = p_u_318.indexReturn == "heroes" and function()
			-- upvalues: (copy) p_u_318
			p_u_318.indexReturn = nil
			p_u_318:Heroes()
		end or (p_u_318.indexReturn == "summon" and function()
			-- upvalues: (copy) p_u_318
			p_u_318.indexReturn = nil
			p_u_318:Summon(p_u_318.summonBanner, p_u_318.summonPaid)
		end or nil)
		local v326 = nil
		local v327 = nil
		local v328, v329
		if v320 then
			local v330
			v326, v327, v330 = p_u_318:MobileModal("HUNTER INDEX")
			p_u_318.modalPage = "index_mobile"
			v328 = v330 - 32
			v329 = v327
		else
			v329 = p_u_318:ReferenceModal("HUNTER INDEX", 1010, 660, v325)
			p_u_318.modalPage = "index"
			v328 = 960
		end
		local v331 = v_u_3.Scroll
		local v332
		if v320 then
			v332 = v326 or v329
		else
			v332 = v329
		end
		local v_u_333 = v331(v332, v320 and 12 or 34, v320 and 102 or 42, v320 and (v328 + 8 or 940) or 940, 56, 0)
		v_u_333.Name = "IndexTabs"
		v_u_333.ScrollingDirection = Enum.ScrollingDirection.X
		local v_u_334 = {
			"all",
			"ranged",
			"tank",
			"fighter",
			"healer",
			"support",
			"fire",
			"water",
			"nature",
			"light",
			"dark"
		}
		local v_u_335 = {}
		local v336 = v320 and 0 or 100
		local v_u_337 = p_u_318.gui:GetAttribute("ThaiText")
		local v_u_338
		if v_u_337 then
			v_u_338 = p_u_318.gui.AbsoluteSize.Y < 520
		else
			v_u_338 = v_u_337
		end
		local v339 = "COLLECTED " .. v_u_322 .. " / " .. v_u_1.IndexTotal() .. "    AWAKENED " .. v323 .. " / " .. v_u_1.IndexTotal() .. "    TAP A HUNTER FOR STATS & SKILLS"
		local v340 = v_u_6.muted
		local v341 = Enum.TextXAlignment.Center
		local v342 = v_u_3.Text(v329, v339, v320 and 0 or 35, v336, v328, 27, 16, v340, v341)
		v342.TextSize = 16
		v342.TextYAlignment = Enum.TextYAlignment.Center
		if v_u_337 then
			v342.TextWrapped = false
			v342.TextScaled = true
		end
		local v_u_343 = v_u_3.Scroll(v329, v320 and 0 or 25, v336 + 30, v328, 86, 0)
		v_u_343.Name = "CollectionRewards"
		v_u_343.ScrollingDirection = Enum.ScrollingDirection.X
		v_u_343.CanvasSize = UDim2.fromOffset(#v_u_1.CollectionGoals * 158, 0)
		local v_u_344 = p_u_318.overlay
		local function v_u_397() -- name: buildRewards
			-- upvalues: (copy) p_u_318, (copy) v_u_344, (copy) v_u_343, (ref) v_u_3, (ref) v_u_1, (copy) v_u_321, (ref) v_u_322, (ref) v_u_6, (ref) v_u_2, (copy) v_u_337, (copy) v_u_338
			if p_u_318.overlay == v_u_344 and v_u_343.Parent then
				v_u_3.MountRows(v_u_343, #v_u_1.CollectionGoals, 1, 158, function(p345)
					-- upvalues: (ref) v_u_1, (ref) v_u_321, (ref) v_u_322, (ref) v_u_343, (ref) p_u_318, (ref) v_u_6, (ref) v_u_3, (ref) v_u_2, (ref) v_u_337, (ref) v_u_338
					local v_u_346 = v_u_1.CollectionGoals[p345]
					local v347 = v_u_321.collectionClaims[tostring(v_u_346)]
					local v348 = not v347
					if v348 then
						v348 = v_u_346 <= v_u_322
					end
					local v349 = v_u_343
					local v350 = (p345 - 1) * 158
					local function v351()
						-- upvalues: (ref) p_u_318, (copy) v_u_346
						p_u_318:Request("Collection", {
							["goal"] = v_u_346
						}, function()
							-- upvalues: (ref) p_u_318
							p_u_318:Index()
						end)
					end
					local v352 = v347 and v_u_6.line or (v348 and v_u_6.green or v_u_6.gold)
					local v353 = "IndexReward" .. v_u_346
					local v354, v355 = v_u_3.Button(v349, "", v350, 0, 152, 80, v351, v352, v353)
					v354.TextSize = 16
					v_u_2.Bind(p_u_318, v355, "collect_" .. v_u_346, 18, -5, 5)
					if v348 then
						v355.BackgroundColor3 = v_u_6.green:Lerp(v_u_6.bg, 0.65)
					end
					local v356 = "OWN " .. v_u_346
					local v357 = v_u_337 and -3 or -1
					local v358 = v_u_337 and 24 or 22
					local v359 = v_u_337 and 20 or 17
					local v360 = v_u_6.gold
					local v361 = Enum.TextXAlignment.Left
					local v362 = v_u_3.Text(v355, v356, 4, v357, 130, v358, v359, v360, v361)
					v362.TextSize = v359
					v362.TextYAlignment = Enum.TextYAlignment.Center
					v362.TextWrapped = false
					v362.TextScaled = true
					local v363 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v363, v359)
					v363.MinTextSize = 1
					v363.Parent = v362
					local v364 = v_u_3.Number(v_u_346 * 150) .. " GEMS"
					local v365 = v_u_337 and 21 or 22
					local v366 = v_u_337 and 24 or 22
					local v367 = v_u_337 and 20 or 17
					local v368 = v_u_6.cyan
					local v369 = Enum.TextXAlignment.Left
					local v370 = v_u_3.Text(v355, v364, 4, v365, 130, v366, v367, v368, v369)
					v370.TextSize = v367
					v370.TextYAlignment = Enum.TextYAlignment.Center
					v370.TextWrapped = false
					v370.TextScaled = true
					local v371 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v371, v367)
					v371.MinTextSize = 1
					v371.Parent = v370
					if v347 then
						local v372 = v_u_337 and 45 or 46
						local v373 = v_u_337 and 24 or 22
						local v374 = v_u_337 and 20 or 17
						local v375 = v_u_6.green
						local v376 = Enum.TextXAlignment.Center
						local v377 = v_u_3.Text(v355, "CLAIMED", 4, v372, 130, v373, v374, v375, v376)
						v377.TextSize = v374
						v377.TextYAlignment = Enum.TextYAlignment.Center
						v377.TextWrapped = false
						v377.TextScaled = true
						local v378 = Instance.new("UITextSizeConstraint")
						v_u_3.MenuCap(v378, v374)
						v378.MinTextSize = 1
						v378.Parent = v377
						return
					elseif v348 then
						local v379 = v_u_337 and 45 or 46
						local v380 = v_u_337 and 24 or 22
						local v381 = v_u_337 and 20 or 17
						local v382 = v_u_6.gold
						local v383 = Enum.TextXAlignment.Center
						local v384 = v_u_3.Text(v355, "TAP TO CLAIM!", 4, v379, 130, v380, v381, v382, v383)
						v384.TextSize = v381
						v384.TextYAlignment = Enum.TextYAlignment.Center
						v384.TextWrapped = false
						v384.TextScaled = true
						local v385 = Instance.new("UITextSizeConstraint")
						v_u_3.MenuCap(v385, v381)
						v385.MinTextSize = 1
						v385.Parent = v384
						return
					else
						local v386 = v_u_338 or v_u_3.DesktopThai()
						local v387 = v_u_3.Bar(v355, 4, v386 and 45 or 48, 130, v386 and 24 or 18, v_u_322, v_u_346, v_u_6.blue)
						if v386 then
							local v388 = v_u_322 .. " / " .. v_u_346
							local v389 = v_u_6.silver
							local v390 = Enum.TextXAlignment.Center
							local v391 = v_u_3.Text(v387, v388, 0, 0, 130, 24, 21, v389, v390)
							v391.TextSize = 21
							v391.TextYAlignment = Enum.TextYAlignment.Center
							v391.TextWrapped = false
							v391.TextScaled = true
							local v392 = Instance.new("UITextSizeConstraint")
							v_u_3.MenuCap(v392, 21)
							v392.MinTextSize = 1
							v392.Parent = v391
						else
							local v393 = v_u_322 .. " / " .. v_u_346
							local v394 = v_u_6.silver
							local v395 = Enum.TextXAlignment.Center
							local v396 = v_u_3.Text(v387, v393, 0, -2, 130, 16, 10, v394, v395)
							v396.TextSize = 10
							v396.TextYAlignment = Enum.TextYAlignment.Center
						end
					end
				end, "nextFrame", nil, 2, 0)
			end
		end
		local v_u_398
		if v320 then
			local v399 = (v328 + 12) / 280
			local v400 = math.floor(v399)
			v_u_398 = math.max(2, v400) or 3
		else
			v_u_398 = 3
		end
		local v_u_401 = v320 and ((v328 - (v_u_398 - 1) * 10) / v_u_398 or 304) or 304
		if v_u_338 and not v320 then
			v_u_401 = 460
			v_u_398 = 2
		end
		local v_u_402 = v_u_3.Scroll(v329, v320 and 0 or 25, v336 + 121, v328, v320 and 291 or 423, 400)
		v_u_402.Name = "IndexGrid"
		local function v_u_454(p403) -- name: renderIndex
			-- upvalues: (copy) p_u_318, (copy) v_u_402, (copy) v_u_335, (ref) v_u_26, (ref) v_u_6, (ref) v_u_68, (ref) v_u_1, (ref) v_u_398, (ref) v_u_3, (copy) v_u_321, (ref) v_u_25, (ref) v_u_401, (copy) v_u_333, (ref) v_u_2, (ref) v_u_113, (ref) v_u_10, (copy) v_u_337
			require(script.Parent.PageHold).Body(p_u_318, v_u_402)
			local v404 = p_u_318.indexFilter
			for v405, v406 in pairs(v_u_335) do
				v_u_26(v406, v404 == v405 and v_u_6.gold or v_u_6.line)
			end
			local v_u_407 = v_u_68(p_u_318, false, v_u_1.RoleIcons[v404] and v404 and v404 or "all", v_u_1.ElementIcons[v404] and v404 and v404 or "all", "", 1)
			local v408 = v_u_402
			local v409 = UDim2.fromOffset
			local v410 = #v_u_407 / v_u_398
			local v411 = math.ceil(v410) * 194 + 6
			v408.CanvasSize = v409(0, (math.max(442, v411)))
			v_u_402.CanvasPosition = Vector2.zero
			local v_u_412 = {}
			v_u_3.MountRows(v_u_402, #v_u_407, v_u_398, 194, function(p413)
				-- upvalues: (copy) v_u_407, (ref) v_u_1, (ref) v_u_321, (ref) v_u_25, (ref) v_u_402, (ref) v_u_398, (ref) v_u_401, (ref) p_u_318, (ref) v_u_333, (ref) v_u_6, (copy) v_u_412, (ref) v_u_2, (ref) v_u_3, (ref) v_u_113, (ref) v_u_10, (ref) v_u_337
				local v_u_414 = v_u_407[p413]
				local v415 = v_u_1.Kit(v_u_414, false)
				local v416 = v_u_321.heroes[v_u_414]
				local v417 = v_u_25
				local v418 = v_u_402
				local v419 = 5 + (p413 - 1) % v_u_398 * (v_u_401 + 10)
				local v420 = (p413 - 1) / v_u_398
				local _, v421 = v417(v418, "", v419, math.floor(v420) * 194 + 5, v_u_401, 184, function()
					-- upvalues: (ref) p_u_318, (ref) v_u_402, (ref) v_u_333, (copy) v_u_414
					p_u_318.indexScroll = v_u_402.CanvasPosition
					p_u_318.indexTabs = v_u_333.CanvasPosition
					p_u_318:IndexEntry(v_u_414, false)
				end, v_u_6.panel:Lerp(v_u_6.bg, 0.23), "IndexHunter_" .. v_u_414)
				v_u_412[p413] = v421.Parent.Parent.Parent
				if v416 then
					v_u_2.Bind(p_u_318, v421, "hunter_" .. v_u_414, 18, 0, 2)
				end
				v_u_3.HunterTile(v421, "Portrait", v_u_414, nil, 14, 0, 78, 0.88, nil, false)
				local v422 = string.upper(v415.name)
				local v423 = v_u_401 - 126
				local v424 = v_u_1.Heroes[v_u_414].r >= 5 and v_u_6.gold or v_u_6.silver
				local v425 = Enum.TextXAlignment.Left
				local v426 = v_u_3.Text(v421, v422, 108, 0, v423, 42, 18, v424, v425)
				v426.TextSize = 18
				v426.TextYAlignment = Enum.TextYAlignment.Center
				v426.TextWrapped = true
				v426.TextScaled = true
				local v427 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v427, 18)
				v427.MinTextSize = 1
				v427.Parent = v426
				v_u_113(v421, v_u_414, false, 108, 43, 19, nil, v_u_401 - 128)
				v_u_3.Icon(v421, v_u_1.Assets.Badges, v_u_1.RoleIcons[v415.role], 108, 72, 25)
				local v428 = string.upper(v415.role)
				local v429 = v_u_401 - 191
				local v430 = v_u_10[v415.role] or v_u_6.muted
				local v431 = Enum.TextXAlignment.Left
				local v432 = v_u_3.Text(v421, v428, 138, 71, v429, 27, 16, v430, v431)
				v432.TextSize = 16
				v432.TextYAlignment = Enum.TextYAlignment.Center
				v432.TextWrapped = false
				v432.TextScaled = true
				local v433 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v433, 16)
				v433.MinTextSize = 1
				v433.Parent = v432
				if v415.element2 then
					v_u_3.Icon(v421, v_u_1.Assets.Badges, v_u_1.ElementIcons[v415.element], v_u_401 - 52, 74, 18)
					v_u_3.Icon(v421, v_u_1.Assets.Badges, v_u_1.ElementIcons[v415.element2], v_u_401 - 32, 74, 18)
				else
					v_u_3.Icon(v421, v_u_1.Assets.Badges, v_u_1.ElementIcons[v415.element], v_u_401 - 46, 71, 26)
				end
				local v434 = "SP: " .. string.upper(v415.special)
				local v435 = v_u_401 - 24
				local v436 = v_u_6.gold
				local v437 = Enum.TextXAlignment.Left
				local v438 = v_u_3.Text(v421, v434, 6, 112, v435, 26, 15, v436, v437)
				v438.TextSize = 15
				v438.TextYAlignment = Enum.TextYAlignment.Center
				v438.TextWrapped = true
				v438.TextScaled = true
				local v439 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v439, 15)
				v439.MinTextSize = 1
				v439.Parent = v438
				local v440 = "PASSIVE: " .. string.upper(v415.passive)
				local v441 = v_u_401 - 24
				local v442 = v_u_6.orange
				local v443 = Enum.TextXAlignment.Left
				local v444 = v_u_3.Text(v421, v440, 6, 141, v441, 26, 15, v442, v443)
				v444.TextSize = 15
				v444.TextYAlignment = Enum.TextYAlignment.Center
				v444.TextWrapped = true
				v444.TextScaled = true
				local v445 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v445, 15)
				v445.MinTextSize = 1
				v445.Parent = v444
				v_u_3.Tooltip(v438, v415.special .. "\n" .. v415.specialText, 430, 140)
				local v446 = v_u_3.Tooltip
				local v447 = v415.passive .. "\n" .. v415.passiveText
				local v448 = #string.split(v415.passiveText, "\n") * 53 + 66
				v446(v444, v447, 550, (math.clamp(v448, 140, 500)))
				local v449 = v416 and v_u_6.green or v_u_6.muted
				local v450 = Enum.TextXAlignment.Center
				local v451 = v_u_3.Text(v421, v416 and "OWNED" or "NOT OWNED", 3, 78, 100, 30, 13, v449, v450)
				v451.TextSize = 13
				v451.TextYAlignment = Enum.TextYAlignment.Center
				if v_u_337 then
					v451.TextWrapped = false
					v451.TextScaled = true
				end
			end, p403 and "nextFrame" or true, function(p452)
				-- upvalues: (copy) v_u_412
				local v453 = v_u_412[p452]
				if v453 then
					v_u_412[p452] = nil
					v453:Destroy()
				end
			end, 1)
		end
		v_u_25(v_u_333, "GEAR INDEX", 0, 0, 154, 50, function()
			-- upvalues: (copy) p_u_318, (copy) v_u_402, (copy) v_u_333
			p_u_318.indexScroll = v_u_402.CanvasPosition
			p_u_318.indexTabs = v_u_333.CanvasPosition
			p_u_318:GearIndex(function()
				-- upvalues: (ref) p_u_318
				p_u_318:Index(true)
			end)
		end, v_u_6.purple, "OpenGearIndex")
		v_u_333.CanvasSize = UDim2.fromOffset(#v_u_334 * 156 + 160, 0)
		v_u_3.MountRows(v_u_333, #v_u_334, 1, 156, function(p455)
			-- upvalues: (copy) v_u_334, (ref) v_u_1, (ref) v_u_25, (copy) v_u_333, (copy) p_u_318, (copy) v_u_454, (ref) v_u_6, (copy) v_u_335, (ref) v_u_3, (copy) v_u_337
			local v_u_456 = v_u_334[p455]
			local v457 = 160 + (p455 - 1) * 156
			local v458 = v_u_1.RoleIcons[v_u_456] or v_u_1.ElementIcons[v_u_456]
			local v459, v460 = v_u_25(v_u_333, v458 and "" or string.upper(v_u_456), v457, 0, 150, 50, function()
				-- upvalues: (ref) p_u_318, (copy) v_u_456, (ref) v_u_454
				if p_u_318.indexFilter ~= v_u_456 then
					p_u_318.indexFilter = v_u_456
					v_u_454()
				end
			end, p_u_318.indexFilter == v_u_456 and v_u_6.gold or v_u_6.line, "IndexFilter_" .. v_u_456)
			v_u_335[v_u_456] = v459
			if v458 then
				v_u_3.Icon(v460, v_u_1.Assets.Badges, v458, v_u_337 and 2 or 8, 7, 24)
				local v461 = string.upper(v_u_456)
				local v462 = v_u_337 and 28 or 36
				local v463 = v_u_337 and 110 or 98
				local v464 = v_u_6.silver
				local v465 = Enum.TextXAlignment.Center
				local v466 = v_u_3.Text(v460, v461, v462, 2, v463, 34, 18, v464, v465)
				v466.TextSize = 18
				v466.TextYAlignment = Enum.TextYAlignment.Center
				v466.TextWrapped = false
				v466.TextScaled = true
				local v467 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v467, 18)
				v467.MinTextSize = 1
				v467.Parent = v466
			end
		end, "nextFrame", nil, 2, 160)
		v_u_454(true)
		task.spawn(function()
			-- upvalues: (copy) p_u_318, (copy) v_u_344, (copy) v_u_397
			for _ = 1, 6 do
				task.wait()
				if p_u_318.overlay == v_u_344 then
					continue
				end
				return
			end
			v_u_397()
		end)
		if p319 and p_u_318.indexScroll then
			v_u_402.CanvasPosition = p_u_318.indexScroll
			v_u_333.CanvasPosition = p_u_318.indexTabs or Vector2.zero
		end
		if v320 then
			v327.CanvasSize = UDim2.fromOffset(0, v336 + 420)
			function p_u_318.nativeReflow()
				-- upvalues: (copy) p_u_318
				p_u_318:Index()
			end
		end
	end
	function p114.GearGuide(p_u_468, p_u_469, p_u_470, p_u_471, p_u_472) -- name: GearGuide
		-- upvalues: (ref) v_u_1, (ref) v_u_6, (ref) v_u_3
		local v473, v474 = v_u_1.HunterGearGuide(p_u_469, p_u_472)
		if v473 then
			local v475 = require(script.Parent.MenuKit)
			local function v476() -- name: back
				-- upvalues: (copy) p_u_468, (copy) p_u_469, (copy) p_u_470, (copy) p_u_471
				p_u_468:Hero(p_u_469, p_u_470, p_u_471)
			end
			local v477 = p_u_468:UseCompactLayout()
			local v478, v479
			if v477 then
				local v480, v481
				v480, v478, v481 = p_u_468:MobileModal("GEAR GUIDE")
				local v482 = (v481 - 40) / 3
				v475.Button(v480, "GuideBack", "< HUNTER", 12, 102, v482, 52, v476, v_u_6.blue, 16)
				for v_u_483, v484 in ipairs({ "STARTER SET", "ADVANCED SET" }) do
					v475.Button(v480, "GuideTab" .. v_u_483, v484, 12 + v_u_483 * (v482 + 8), 102, v482, 52, function()
						-- upvalues: (copy) p_u_468, (copy) p_u_469, (copy) p_u_470, (copy) p_u_471, (copy) v_u_483
						p_u_468:GearGuide(p_u_469, p_u_470, p_u_471, v_u_483 == 2)
					end, v_u_483 == 2 == (p_u_472 == true) and v_u_6.gold or v_u_6.line, 16)
				end
				v479 = v481 - 36
			else
				local v485 = p_u_468:ReferenceModal("GEAR GUIDE", 996, 596, v476)
				for v_u_486, v487 in ipairs({ "STARTER SET", "ADVANCED SET" }) do
					v475.Button(v485, "GuideTab" .. v_u_486, v487, 24 + (v_u_486 - 1) * 478, 50, 470, 48, function()
						-- upvalues: (copy) p_u_468, (copy) p_u_469, (copy) p_u_470, (copy) p_u_471, (copy) v_u_486
						p_u_468:GearGuide(p_u_469, p_u_470, p_u_471, v_u_486 == 2)
					end, v_u_486 == 2 == (p_u_472 == true) and v_u_6.gold or v_u_6.line, 19)
				end
				v479 = 948
				v478 = v475.Frame(v485, "GuideBody", 24, 106, v479, 476)
			end
			p_u_468.modalPage = "gear_guide"
			local v488 = Enum.TextXAlignment.Center
			v475.Text(v478, "GuideHunter", v_u_1.Heroes[p_u_469].name, 2, 0, v479 - 4, 32, 23, v_u_6.gold, v488)
			v475.Text(v478, "GuideReason", v474, 6, 34, v479 - 12, v477 and 60 or 44, 19, v_u_6.silver, v488)
			local v489
			if v477 then
				v489 = v479 < 620
			else
				v489 = v477
			end
			if not (v489 and v479) then
				local v490 = (v479 - 14) / 2
				v479 = math.floor(v490)
			end
			local v491 = v477 and 102 or 86
			for v492, v_u_493 in ipairs(v473) do
				local v494 = v489 and 0 or (v492 - 1) * (v479 + 14)
				local v495 = v491 + (v489 and ((v492 - 1) * 388 or 0) or 0)
				local v496 = v475.Panel(v478, "GuideSlot" .. v492, v494, v495, v479, 374, Color3.fromHex(v_u_1.GearTier(v_u_493).color))
				local v497 = v479 * 0.3
				local v498 = math.floor(v497)
				local v499 = math.min(108, v498)
				v_u_3.GearArt(v496, v_u_493, 16, 16, v499)
				local v500 = v499 + 26
				v475.Text(v496, "GearName", v_u_3.DivineView.gear(v_u_493), v500, 11, v479 - v500 - 14, 52, 21, v_u_6.gold)
				v475.Text(v496, "GearTier", v_u_1.GearTier(v_u_493).name, v500, 64, v479 - v500 - 14, 24, 16, v_u_6.silver)
				local v501 = v_u_1.GuideOwned(p_u_468.p, p_u_469, v_u_493.id)
				v475.Text(v496, "GearOwned", v501, v500, 92, v479 - v500 - 14, 27, 16, v501 == "NOT OWNED" and v_u_6.muted or v_u_6.green)
				local v502 = {}
				for _, v503 in ipairs({
					"hp",
					"atk",
					"crit",
					"spd",
					"en",
					"dr",
					"sp",
					"ls"
				}) do
					local v504 = v_u_493.stats[v503]
					if not v504 then
						continue
					end
					local v505 = (({
						["spd"] = "SPEED",
						["dr"] = "DEF",
						["en"] = "ENERGY",
						["sp"] = "SPECIAL",
						["ls"] = "LIFESTEAL"
					})[v503] or string.upper(v503)) .. " +" .. ((v503 == "hp" and true or v503 == "atk") and v504[1] .. "-" .. v504[2] or string.format("%g-%g%%", v504[1] * 100, v504[2] * 100))
					table.insert(v502, v505)
				end
				v475.Text(v496, "GearRange", table.concat(v502, "   "), 14, 124, v479 - 28, 59, 17, v_u_6.cyan, v488)
				local v_u_506 = v_u_1.CraftPrice(v_u_493)
				local v507 = v_u_506 and "CLEAR STORY 1-1 / EARN FRAGMENTS IN INFINITE" or (v_u_493.secretOnly and "INFINITE / DEFEAT THE IRON ECLIPSE SECRET BOSS" or v_u_1.GearSource(v_u_493))
				v475.Text(v496, "GearSource", v507, 16, 189, v479 - 32, 67, 17, v_u_6.silver, v488)
				v475.Text(v496, "GearCost", v_u_506 and (v_u_506 .. " RIFT FRAGMENTS" or "RANDOM DROP") or "RANDOM DROP", 15, 259, v479 - 30, 33, 17, v_u_6.gold, v488)
				v475.Button(v496, "GuideGo" .. v492, v_u_506 and "OPEN BLACKSMITH" or (v_u_493.secretOnly and "SELECT MODE" or "VIEW RAID DROPS"), 14, 303, v479 - 28, 54, function()
					-- upvalues: (copy) p_u_468, (copy) p_u_469, (copy) p_u_470, (copy) p_u_471, (copy) p_u_472, (copy) v_u_506, (copy) v_u_493, (ref) v_u_1
					local function v508() -- name: returnToGuide
						-- upvalues: (ref) p_u_468, (ref) p_u_469, (ref) p_u_470, (ref) p_u_471, (ref) p_u_472
						p_u_468:GearGuide(p_u_469, p_u_470, p_u_471, p_u_472)
					end
					if v_u_506 then
						p_u_468.smithCategory = 0
						p_u_468:Smith("craft", v_u_493.id, {
							["guide"] = v508
						})
						return
					elseif v_u_493.secretOnly then
						p_u_468:Modes(v508)
					else
						p_u_468:RaidDrops(v_u_1.RaidGearBoss[v_u_493.id], v_u_493.raidDifficulty, v508)
					end
				end, v_u_6.blue, 18)
			end
			if v477 then
				v478.CanvasSize = UDim2.fromOffset(0, v491 + (v489 and 776 or 388))
			end
			function p_u_468.nativeReflow()
				-- upvalues: (copy) p_u_468, (copy) p_u_469, (copy) p_u_470, (copy) p_u_471, (copy) p_u_472
				p_u_468:GearGuide(p_u_469, p_u_470, p_u_471, p_u_472)
			end
		end
	end
	local v_u_509 = p114.Hero
	function p114.Hero(p_u_510, p_u_511, p_u_512, p_u_513) -- name: Hero
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (copy) v_u_509, (ref) v_u_25, (ref) v_u_6, (ref) v_u_3, (ref) v_u_28, (ref) v_u_11, (ref) v_u_10, (ref) v_u_113, (ref) v_u_44
		if v_u_1.HiddenDivine(p_u_510.p, p_u_511) then
			return
		elseif v_u_1.IsHeroEnabled(p_u_511) then
			v_u_2.Open(p_u_510, "hunter_" .. p_u_511)
			if p_u_510:UseCompactLayout() then
				return v_u_509(p_u_510, p_u_511, p_u_512, p_u_513)
			end
			if p_u_510.modalPage == "heroes" or (p_u_510.modalPage == "index" or p_u_510.modalPage == "inventory") then
				p_u_510.heroReturn = p_u_510.modalPage
			end
			local v514 = p_u_510.heroReturn == "inventory" and function()
				-- upvalues: (copy) p_u_510
				p_u_510:Inventory()
			end or p_u_510.heroReturn == "index" and function()
				-- upvalues: (copy) p_u_510
				p_u_510:Index()
			end or (p_u_510.heroReturn == "heroes" and function()
				-- upvalues: (copy) p_u_510
				p_u_510:Heroes()
			end or p_u_510.heroReturn == "raid" and function()
				-- upvalues: (copy) p_u_510
				p_u_510:Raid()
			end or (p_u_510.heroReturn == "element" and (function()
				-- upvalues: (copy) p_u_510
				p_u_510:Element()
			end or nil) or nil))
			local v515 = v_u_1.PresetView(p_u_510.p, p_u_510.inspectTeamSlot)
			local v_u_516 = v515.heroes[p_u_511]
			local v517 = not (v_u_1.IsDivine(p_u_511) or p_u_513)
			if v517 then
				if p_u_512 then
					v517 = p_u_512
				elseif v_u_516 then
					v517 = v_u_516.awake
				else
					v517 = v_u_516
				end
			end
			local v518 = v_u_1.Kit(p_u_511, v517)
			local v519 = p_u_510:ReferenceModal(string.upper(v517 and v518.awakenName or v518.name), 1010, 620, v514)
			p_u_510.modalPage = "hero"
			local function v_u_520() -- name: refresh
				-- upvalues: (copy) p_u_510, (copy) p_u_511, (copy) p_u_512, (copy) p_u_513
				p_u_510:Hero(p_u_511, p_u_512, p_u_513)
			end
			v_u_25(v519, "BASE FORM", 26, 44, 181, 44, function()
				-- upvalues: (copy) p_u_510, (copy) p_u_511
				p_u_510:Hero(p_u_511, false, true)
			end, v517 and v_u_6.line or v_u_6.gold, "HeroBase")
			if not v_u_1.IsDivine(p_u_511) then
				v_u_25(v519, "AWAKENED", 215, 44, 181, 44, function()
					-- upvalues: (copy) p_u_510, (copy) p_u_511
					p_u_510:Hero(p_u_511, true)
				end, v517 and v_u_6.orange or v_u_6.line, "HeroAwakeForm")
			end
			v_u_25(v519, "GEAR GUIDE", 26, -4, 184, 42, function()
				-- upvalues: (copy) p_u_510, (copy) p_u_511, (copy) p_u_512, (copy) p_u_513
				p_u_510:GearGuide(p_u_511, p_u_512, p_u_513)
			end, v_u_6.green, "HeroGearGuide")
			v_u_25(v519, "STATS HELP", 772, 0, 178, 44, function()
				-- upvalues: (copy) p_u_510, (copy) p_u_511, (copy) p_u_512, (copy) p_u_513
				p_u_510:StatsHelp(p_u_511, p_u_512, p_u_513)
			end, v_u_6.blue, "HeroStatsHelp").TextSize = 17
			local v521 = v_u_3.Panel(v519, "Portrait", 26, 92, 370, 246, v_u_28(p_u_511))
			local v522
			if v517 then
				local v523
				if v_u_516 then
					v523 = v_u_516.awake
				else
					v523 = v_u_516
				end
				v522 = not v523
			else
				v522 = v517
			end
			local v524 = not v522
			if v524 then
				v524 = v_u_1.HunterLook(p_u_510.p, p_u_511)
			end
			local v525 = v_u_3.AnimatedPortrait(v521, p_u_511, 100, 2, 228, v517, nil, true, v524)
			if v_u_1.HunterLooks[p_u_511] then
				v_u_25(v521, "SKINS", 3, 179, 96, 49, function()
					-- upvalues: (copy) p_u_510, (copy) v_u_520, (copy) p_u_511
					p_u_510:DuoLooks(v_u_520, p_u_511)
				end, v_u_6.pink, "DetailSkins")
			end
			if v_u_516 then
				v_u_3.HunterGradeBadge(v521, v_u_516.grade, 290, 186, 62, 42)
			end
			if v_u_3.MaskLockedAwake(v525, v517, v_u_516) then
				local v526 = v_u_6.orange
				local v527 = Enum.TextXAlignment.Center
				local v528 = v_u_3.Text(v521, "LOCKED", 255, 4, 100, 27, 15, v526, v527)
				v528.TextSize = 15
				v528.TextYAlignment = Enum.TextYAlignment.Center
				v528.ZIndex = v525.ZIndex + 1
			end
			local v529 = false
			for _, v530 in ipairs(v_u_1.TeamUps.List) do
				if not table.find(v530.members, p_u_511) then
					continue
				end
				v529 = true
			end
			if v529 and (not v517 or v_u_516 and v_u_516.awake) then
				local v531 = v_u_6.blue
				local v532, _ = v_u_3.Button(v521, "TEAM UP", 254, 3, 100, 37, function()
					-- upvalues: (copy) p_u_510, (copy) p_u_511
					p_u_510:TeamUps(false, p_u_511)
				end, v531, "HeroTeamUps")
				v532.TextSize = 16
				v532.TextSize = 16
				if p_u_510.gui:GetAttribute("ThaiText") then
					v532.TextScaled = true
				end
			end
			local v533
			if v_u_516 then
				v533 = v_u_1.CrestById[v_u_516.crest]
			else
				v533 = v_u_516
			end
			local v534, v535 = v_u_25(v521, v533 and "" or "+ CREST", 5, 4, 74, 74, function()
				-- upvalues: (copy) v_u_516, (copy) p_u_510, (copy) p_u_511, (copy) v_u_520
				if v_u_516 then
					p_u_510:Crests(p_u_511, nil, v_u_520)
				end
			end, v533 and v_u_6.purple or v_u_6.line, "HeroCrest")
			v_u_2.Bind(p_u_510, v535, "pendingCrest_" .. p_u_511, 18, -6, 5)
			if v533 then
				v534.Text = ""
				v_u_3.CrestIcon(v535, v533, 1, 1, 60)
			end
			v_u_3.Icon(v521, v_u_1.Assets.Badges, v_u_1.ElementIcons[v518.element], 7, 96, 26)
			local v536 = v_u_1.ElementName(v518)
			local v537 = v_u_11[v518.element] or v_u_6.gold
			local v538 = Enum.TextXAlignment.Left
			local v539 = v_u_3.Text(v521, v536, 38, 96, 110, 24, 15, v537, v538)
			v539.TextSize = 15
			v539.TextYAlignment = Enum.TextYAlignment.Center
			v539.TextWrapped = false
			v539.TextScaled = true
			local v540 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v540, 15)
			v540.MinTextSize = 1
			v540.Parent = v539
			v_u_25(v521, v_u_516 and v_u_516.bond >= 10 and "BOND MAX" or "BOND LV " .. (v_u_516 and (v_u_516.bond or 1) or 1), 5, 144, 132, 40, function()
				-- upvalues: (copy) v_u_516, (copy) p_u_510, (copy) p_u_511, (copy) v_u_520
				if v_u_516 then
					p_u_510:Bonds(p_u_511, v_u_520)
				end
			end, v_u_6.purple, "HeroBond").TextSize = 16
			local v541 = v_u_3.Panel(v521, "Role", 5, 192, 154, 36, v_u_6.purple)
			v541.BackgroundColor3 = Color3.fromRGB(52, 40, 98)
			v_u_3.Icon(v541, v_u_1.Assets.Badges, v_u_1.RoleIcons[v518.role], 0, -1, 24)
			local v542 = string.upper(v518.role)
			local v543 = v_u_10[v518.role] or v_u_6.orange
			local v544 = Enum.TextXAlignment.Left
			local v545 = v_u_3.Text(v541, v542, 28, -1, 112, 24, 14, v543, v544)
			v545.TextSize = 14
			v545.TextYAlignment = Enum.TextYAlignment.Center
			v545.TextWrapped = false
			v545.TextScaled = true
			local v546 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v546, 14)
			v546.MinTextSize = 1
			v546.Parent = v545
			v_u_113(v519, p_u_511, v517, 26, 344, 22)
			local v547, v548
			if v_u_516 and not (p_u_513 and v_u_516.awake) then
				v547 = v515
				v548 = v_u_516
			else
				v547 = table.clone(v515)
				v547.heroes = table.clone(v515.heroes)
				if v_u_516 then
					v548 = table.clone(v_u_516)
					v547.heroes[p_u_511] = v548
					v548.awake = false
					local v549 = v548.level
					v548.level = math.min(60, v549)
				else
					v548 = {
						["level"] = nil,
						["xp"] = 0,
						["grade"] = 0,
						["awake"] = false,
						["gear"] = nil,
						["crest"] = "",
						["bond"] = 1,
						["level"] = v_u_1.IsDivine(p_u_511) and 80 or 1,
						["gear"] = { "", "" }
					}
					v547.heroes[p_u_511] = v548
					v547.pets = {}
					v547.petId = ""
					v547.food = nil
				end
			end
			local v550
			if v517 then
				v550 = not v548.awake
			else
				v550 = v517
			end
			if v550 then
				v547 = table.clone(v547)
				v547.heroes = table.clone(v547.heroes)
				v547.heroes[p_u_511] = table.clone(v548)
				v547.heroes[p_u_511].awake = true
			end
			local v551 = v_u_1.HunterDisplayStats(v547, p_u_511, p_u_510.inspectTeamSlot)
			v_u_3.Icon(v519, v_u_1.Assets.Glyphs, 4, 252, 343, 24)
			local v552 = v_u_3.Number(v551.power)
			local v553 = v_u_6.orange
			local v554 = Enum.TextXAlignment.Right
			local v555 = v_u_3.Text(v519, v552, 278, 339, 116, 30, 20, v553, v554)
			v555.TextSize = 20
			v555.TextYAlignment = Enum.TextYAlignment.Center
			v555.TextWrapped = false
			v555.TextScaled = true
			local v556 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v556, 20)
			v556.MinTextSize = 1
			v556.Parent = v555
			local v557 = table.clone(v547)
			v557.heroes = table.clone(v547.heroes)
			v557.heroes[p_u_511] = table.clone(v547.heroes[p_u_511])
			v557.heroes[p_u_511].gear = { "", "" }
			v557.heroes[p_u_511].crest = ""
			v557.heroes[p_u_511].bond = 1
			v557.pets = {}
			v557.petId = ""
			v557.food = nil
			local v558 = v_u_1.HunterDisplayStats(v557, p_u_511, p_u_510.inspectTeamSlot)
			local v559 = v_u_1.ActionEnergy(v518, v551.en)
			local v560 = {}
			local v561 = {}
			local v562 = v551.hp * 1
			local v563 = math.floor(v562)
			local v564 = (v551.hp - v558.hp) * 1
			__set_list(v561, 1, {"HP", v563, (math.floor(v564))})
			local v565 = {}
			local v566 = v551.atk * 1
			local v567 = math.floor(v566)
			local v568 = (v551.atk - v558.atk) * 1
			__set_list(v565, 1, {"ATK", v567, (math.floor(v568))})
			local v569 = { "INTERVAL", string.format("%.2fs", v551.interval) }
			local v570 = {}
			local v571 = v551.crit * 100
			__set_list(v570, 1, {"CRIT", math.floor(v571) .. "% / 60%"})
			local v572 = { "ENERGY", "+" .. string.format("%.1f", v559) .. " / 100" }
			local v573 = {}
			local v574 = (1 + v551.sp) * 100
			__set_list(v573, 1, {"SPECIAL", math.floor(v574) .. "%"})
			local v575 = {}
			local v576 = v551.ls * 100
			__set_list(v575, 1, {"LIFESTEAL", math.floor(v576) .. "% / 15%"})
			local v577 = { "GRADE", "+" .. v548.grade .. (v548.grade == 5 and " MAX" or " / +5") }
			local v578 = {}
			local v579 = v551.dr * 100 + 1e-7
			__set_list(v578, 1, {"DEFENSE", math.floor(v579) .. "% / 75%"})
			local v580 = {}
			local v581 = v551.dodge * 100
			__set_list(v580, 1, {"DODGE", math.floor(v581) .. "% / 40%"})
			__set_list(v560, 1, {v561, v565, v569, v570, v572, v573, v575, v577, v578, v580})
			for v582, v583 in ipairs(v560) do
				local v584 = v_u_3.Panel
				local v585 = "Stat_" .. v583[1]
				local v586 = 420 + (v582 - 1) % 2 * 290
				local v587 = (v582 - 1) / 2
				local v588 = v584(v519, v585, v586, math.floor(v587) * 36 + 48, 280, 32, v_u_6.line)
				v_u_3.StatIcon(v588, v583[1], -1, -3, 26)
				local v589 = v583[1]
				local v590 = v_u_6.silver
				local v591 = Enum.TextXAlignment.Left
				local v592 = v_u_3.Text(v588, v589, 30, -3, 86, 26, 18, v590, v591)
				v592.TextSize = 18
				v592.TextYAlignment = Enum.TextYAlignment.Center
				v592.TextWrapped = false
				v592.TextScaled = true
				local v593 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v593, 18)
				v593.MinTextSize = 1
				v593.Parent = v592
				local v594 = v583[3]
				if v594 then
					v594 = v583[3] > 0
				end
				local v595 = p_u_510.gui:GetAttribute("ThaiText")
				local v596 = v583[2]
				local v597 = tostring(v596)
				local v598 = v595 and 22 or 16
				local v599 = v_u_6.silver
				local v600 = Enum.TextXAlignment.Right
				local v601 = v_u_3.Text(v588, v597, 117, -2, v594 and 82 or 144, 24, v598, v599, v600)
				v601.TextSize = v598
				v601.TextYAlignment = Enum.TextYAlignment.Center
				v601.TextWrapped = false
				v601.TextScaled = true
				local v602 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v602, v598)
				v602.MinTextSize = 1
				v602.Parent = v601
				if not v594 then
					continue
				end
				local v603 = "+" .. v_u_3.Number(v583[3])
				local v604 = v595 and 20 or 14
				local v605 = v_u_6.green
				local v606 = Enum.TextXAlignment.Right
				local v607 = v_u_3.Text(v588, v603, 201, -2, 66, 24, v604, v605, v606)
				v607.TextSize = v604
				v607.TextYAlignment = Enum.TextYAlignment.Center
				v607.TextWrapped = false
				v607.TextScaled = true
				local v608 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v608, v604)
				v608.MinTextSize = 1
				v608.Parent = v607
			end
			local v609 = v_u_3.Panel(v519, "HunterAbilityDetails", 420, 230, 570, 156, v_u_6.line)
			local v610 = v_u_3.Scroll(v609, 5, 2, 548, 140, 260)
			local v611 = v_u_6.cyan
			local v612 = Enum.TextXAlignment.Left
			local v613 = v_u_3.Text(v610, "ATTACK", 2, -1, 101, 22, 16, v611, v612)
			v613.TextSize = 16
			v613.TextYAlignment = Enum.TextYAlignment.Center
			v613.TextWrapped = false
			v613.TextScaled = true
			local v614 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v614, 16)
			v614.MinTextSize = 1
			v614.Parent = v613
			local v615 = v518.attackType
			local v616 = v_u_6.green
			local v617 = Enum.TextXAlignment.Left
			local v618 = v_u_3.Text(v610, v615, 107, -1, 129, 22, 15, v616, v617)
			v618.TextSize = 15
			v618.TextYAlignment = Enum.TextYAlignment.Center
			v618.TextWrapped = false
			v618.TextScaled = true
			local v619 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v619, 15)
			v619.MinTextSize = 1
			v619.Parent = v618
			local v620 = v_u_1.NormalPreview
			local v621 = v551.atk * 1
			local v622, v623 = v620(v518, math.floor(v621), v517)
			local v624 = v622 .. v_u_3.Number(v623)
			local v625 = v_u_6.orange
			local v626 = Enum.TextXAlignment.Right
			local v627 = v_u_3.Text(v610, v624, 235, -1, 285, 22, 18, v625, v626)
			v627.TextSize = 18
			v627.TextYAlignment = Enum.TextYAlignment.Center
			v627.TextWrapped = false
			v627.TextScaled = true
			local v628 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v628, 18)
			v628.MinTextSize = 1
			v628.Parent = v627
			local v629 = v518.attackText or "Standard attack based on class, attack power and interval."
			local v630 = v_u_6.silver
			local v631 = Enum.TextXAlignment.Left
			local v632 = v_u_3.Text(v610, v629, 2, 21, 520, 42, 16, v630, v631)
			v632.TextSize = 16
			v632.TextYAlignment = Enum.TextYAlignment.Center
			v632.TextWrapped = true
			v632.TextScaled = true
			local v633 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v633, 16)
			v633.MinTextSize = 1
			v633.Parent = v632
			v632.TextYAlignment = Enum.TextYAlignment.Top
			v_u_3.StatIcon(v610, "SPECIAL", 2, 65, 25)
			local v634 = "SPECIAL / " .. string.upper(v518.special)
			local v635 = v_u_6.gold
			local v636 = Enum.TextXAlignment.Left
			local v637 = v_u_3.Text(v610, v634, 35, 65, 493, 28, 17, v635, v636)
			v637.TextSize = 17
			v637.TextYAlignment = Enum.TextYAlignment.Center
			v637.TextWrapped = false
			v637.TextScaled = true
			local v638 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v638, 17)
			v638.MinTextSize = 1
			v638.Parent = v637
			local v639 = v518.ultInfo
			local v640 = v_u_6.green
			local v641 = Enum.TextXAlignment.Left
			local v642 = v_u_3.Text(v610, v639, 2, 93, 518, 22, 18, v640, v641)
			v642.TextSize = 18
			v642.TextYAlignment = Enum.TextYAlignment.Center
			v642.TextWrapped = false
			v642.TextScaled = true
			local v643 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v643, 18)
			v643.MinTextSize = 1
			v643.Parent = v642
			local v644 = v518.specialText
			local v645 = v_u_6.silver
			local v646 = Enum.TextXAlignment.Left
			local v647 = v_u_3.Text(v610, v644, 2, 117, 520, 103, 16, v645, v646)
			v647.TextSize = 16
			v647.TextYAlignment = Enum.TextYAlignment.Center
			v647.TextWrapped = true
			v647.TextScaled = true
			local v648 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v648, 16)
			v648.MinTextSize = 1
			v648.Parent = v647
			v647.TextYAlignment = Enum.TextYAlignment.Top
			local v649 = v_u_1.UltNote
			local v650 = v_u_6.muted
			local v651 = Enum.TextXAlignment.Left
			local v652 = v_u_3.Text(v610, v649, 2, 222, 518, 22, 13, v650, v651)
			v652.TextSize = 13
			v652.TextYAlignment = Enum.TextYAlignment.Center
			v652.TextWrapped = false
			v652.TextScaled = true
			local v653 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v653, 13)
			v653.MinTextSize = 1
			v653.Parent = v652
			local v654 = v_u_3.Panel(v519, "HunterPassive", 26, 432, 370, 146, v_u_6.line)
			require(script.Parent.HunterPassiveView).Mount(v654, v518, 6, 2, 346, 129)
			if v517 and (v_u_516 and v_u_516.awake) then
				local v655 = v_u_6.gold
				local v656 = Enum.TextXAlignment.Center
				local v657 = v_u_3.Text(v519, "AWAKENED", 149, 343, 100, 25, 14, v655, v656)
				v657.TextSize = 14
				v657.TextYAlignment = Enum.TextYAlignment.Center
				v657.TextWrapped = false
				v657.TextScaled = true
				local v658 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v658, 14)
				v658.MinTextSize = 1
				v658.Parent = v657
			end
			local v_u_659 = v_u_3.Panel(v519, "HunterLevel", 26, 370, 370, 53, v_u_6.line)
			local v660 = v_u_6.muted
			local v661 = Enum.TextXAlignment.Left
			local v662 = v_u_3.Text(v_u_659, "LEVEL", 3, -6, 110, 22, 17, v660, v661)
			v662.TextSize = 17
			v662.TextYAlignment = Enum.TextYAlignment.Center
			v662.TextWrapped = false
			v662.TextScaled = true
			local v663 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v663, 17)
			v663.MinTextSize = 1
			v663.Parent = v662
			local v664 = v548.level .. " / " .. v_u_1.LevelCap(p_u_511, v548)
			local v665 = v_u_6.gold
			local v666 = Enum.TextXAlignment.Left
			local v667 = v_u_3.Text(v_u_659, v664, 3, 16, 112, 27, 19, v665, v666)
			v667.TextSize = 19
			v667.TextYAlignment = Enum.TextYAlignment.Center
			v667.TextWrapped = false
			v667.TextScaled = true
			local v668 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v668, 19)
			v668.MinTextSize = 1
			v668.Parent = v667
			local v_u_669 = v548.level >= v_u_1.LevelCap(p_u_511, v548)
			local v670, v_u_671 = v_u_3.Bar(v_u_659, 122, 9, 141, 24, v_u_669 and 1 or v548.xp, v_u_669 and 1 or v_u_1.CharacterNeed(v548.level), v_u_6.purple)
			local v672 = v_u_669 and "MAX LEVEL" or v548.xp .. " / " .. v_u_1.CharacterNeed(v548.level) .. " XP"
			local v673 = v_u_6.silver
			local v674 = Enum.TextXAlignment.Center
			local v_u_675 = v_u_3.Text(v670, v672, 3, 0, 134, 22, 13, v673, v674)
			v_u_675.TextSize = 13
			v_u_675.TextYAlignment = Enum.TextYAlignment.Center
			v_u_675.TextWrapped = false
			v_u_675.TextScaled = true
			local v676 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v676, 13)
			v676.MinTextSize = 1
			v676.Parent = v_u_675
			if v_u_516 then
				function p_u_510.refreshHunterXP(_, p677)
					-- upvalues: (copy) p_u_511, (copy) v_u_659, (copy) v_u_516, (copy) p_u_510, (copy) p_u_512, (copy) p_u_513, (copy) v_u_669, (ref) v_u_1, (copy) v_u_675, (copy) v_u_671
					local v678 = p677.heroes[p_u_511]
					if v678 and v_u_659.Parent then
						if v678.level == v_u_516.level and v678.awake == v_u_516.awake then
							if not v_u_669 then
								local v679 = v_u_1.CharacterNeed(v678.level)
								v_u_675.Text = v678.xp .. " / " .. v679 .. " XP"
								local v680 = v_u_671
								local v681 = UDim2.fromOffset
								local v682 = v678.xp / v679
								v680.Size = v681(math.clamp(v682, 0, 1) * 137, 20)
							end
						else
							p_u_510:Hero(p_u_511, p_u_512, p_u_513)
						end
					else
						return
					end
				end
			end
			v_u_25(v_u_659, "LEVEL UP", 267, 0, 90, 41, function()
				-- upvalues: (copy) v_u_516, (copy) v_u_669, (copy) p_u_510, (copy) p_u_511
				if v_u_516 and not v_u_669 then
					p_u_510:ScrollPicker("s", p_u_511)
				end
			end, v_u_669 and v_u_6.line or v_u_6.green, "HeroLevelUp")
			local v683 = v_u_6.cyan
			local v684 = Enum.TextXAlignment.Left
			local v685 = v_u_3.Text(v519, "GEAR", 420, 391, 200, 23, 21, v683, v684)
			v685.TextSize = 21
			v685.TextYAlignment = Enum.TextYAlignment.Center
			v685.TextWrapped = false
			v685.TextScaled = true
			local v686 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v686, 21)
			v686.MinTextSize = 1
			v686.Parent = v685
			for v_u_687 = 1, 2 do
				local v688
				if v_u_516 then
					v688 = v_u_516.gear[v_u_687]
				else
					v688 = v_u_516
				end
				if v688 then
					v688 = v515.gear[v688]
				end
				local v689
				if v688 then
					v689 = v_u_1.GearById[v688.def]
				else
					v689 = v688
				end
				local v690 = (v_u_687 - 1) * 290 + 420
				local _, v691 = v_u_25(v519, v689 and "" or "+", v690, 416, 74, 74, function()
					-- upvalues: (copy) v_u_516, (copy) p_u_510, (copy) p_u_511, (copy) v_u_687
					if v_u_516 then
						p_u_510.gearReturn = "hero"
						p_u_510.gearReturnKey = p_u_511
						p_u_510:Gear(p_u_511, v_u_687)
					end
				end, v689 and Color3.fromHex(v_u_1.GearTier(v689).color) or v_u_6.line, "HeroGear" .. v_u_687)
				if v689 then
					v_u_3.GearArt(v691, v689, 0, 0, 62, v688)
				end
				local v692 = v689 and (v689.name .. " +" .. v688.level .. "\n" .. v_u_3.Stats(v_u_3.EquippedStats(v688)) or "EMPTY SLOT / TAP TO EQUIP") or "EMPTY SLOT / TAP TO EQUIP"
				local v693 = v690 + 84
				local v694 = v689 and v_u_6.purple or v_u_6.muted
				local v695 = Enum.TextXAlignment.Left
				local v696 = v_u_3.Text(v519, v692, v693, 416, 198, 74, 12, v694, v695)
				v696.TextSize = 12
				v696.TextYAlignment = Enum.TextYAlignment.Center
				v696.TextWrapped = true
				v696.TextScaled = true
				local v697 = Instance.new("UITextSizeConstraint")
				v_u_3.MenuCap(v697, 12)
				v697.MinTextSize = 1
				v697.Parent = v696
			end
			local v_u_698 = p_u_510.inspectTeamSlot or v515.teamSlot
			local v_u_699
			if v_u_516 then
				v_u_699 = table.find(v515.teams[v_u_698], p_u_511)
			else
				v_u_699 = v_u_516
			end
			local v700, _, _, v701, v702 = v_u_44(v515, p_u_511, v_u_516)
			v_u_25(v519, v_u_516 and (v_u_699 and "REMOVE FROM TEAM" or "SET TEAM SLOT") or "NOT COLLECTED", 420, 514, 270, 60, function()
				-- upvalues: (copy) v_u_516, (copy) p_u_511, (copy) p_u_510, (ref) v_u_1, (copy) v_u_699, (copy) v_u_698, (copy) v_u_520
				if v_u_516 then
					if v_u_699 then
						p_u_510:Request("TeamRemove", {
							["key"] = p_u_511,
							["preset"] = v_u_698
						}, v_u_520)
						return
					end
					p_u_510:TeamSelect(p_u_511, v_u_698)
				else
					if p_u_511 == "ny_aster" then
						require(script.Parent.NYMenu).Acquire(p_u_510)
						return
					end
					if not v_u_1.IsDivine(p_u_511) then
						p_u_510:Summon()
						return
					end
				end
			end, v_u_699 and v_u_6.red or v_u_6.blue, "HeroTeamAction")
			if v_u_1.IsDivine(p_u_511) then
				if v_u_516 then
					v_u_25(v519, p_u_510.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\129\224\184\163\224\184\148 / \224\184\156\224\184\153\224\184\182\224\184\129" or "GRADE / SEAL", 700, 514, 290, 60, function()
						-- upvalues: (copy) p_u_510, (copy) p_u_511
						p_u_510:HunterGrade(p_u_511)
					end, v_u_6.purple, "DivineStatus")
				else
					v_u_25(v519, p_u_510.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\185\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" or "VIEW IN BAG", 700, 514, 290, 60, function()
						-- upvalues: (copy) p_u_510, (copy) p_u_511
						p_u_510.inventoryFilter = "fighters"
						p_u_510.inventorySelected = "fighter_" .. p_u_511
						p_u_510.inventorySearch = ""
						p_u_510:Inventory(true)
					end, v_u_6.blue, "DivineStatus")
				end
			elseif v_u_516 and v_u_516.awake then
				v_u_25(v519, "AWAKENED", 700, 514, 290, 60, nil, v_u_6.line, "AwakeStatus")
			else
				local v_u_703
				if v_u_516 then
					if v518.r == 4 then
						v_u_703 = v701 < v702
					else
						v_u_703 = false
					end
				else
					v_u_703 = v_u_516
				end
				local v704 = v_u_703 and "GET MEDAL" or (v_u_516 and ("AWAKEN / " .. (v518.r == 4 and "1 MATCHING MEDAL" or v_u_3.Number(({
					2500,
					5000,
					10000,
					0,
					25000
				})[v518.r] or 0) .. " GEMS") or "VIEW SUMMON") or "VIEW SUMMON")
				if p_u_511 == "ny_aster" then
					local v705 = p_u_510.gui:GetAttribute("ThaiText")
					if v_u_516 then
						v704 = v705 and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\184\159\224\184\163\224\184\181" or "AWAKEN / FREE"
					else
						v704 = v705 and "\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\185\129\224\184\154\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129" or "SEALED ASTER"
					end
				end
				v_u_25(v519, v704, 700, 514, 290, 60, function()
					-- upvalues: (copy) v_u_703, (copy) p_u_510, (copy) p_u_511, (copy) v_u_516, (copy) v_u_520, (ref) v_u_1
					if v_u_703 then
						p_u_510:Smith("mythic", p_u_511, {
							["medalKey"] = p_u_511
						})
						return
					elseif v_u_516 then
						p_u_510:Request("Awaken", {
							["key"] = p_u_511
						}, v_u_520)
						return
					elseif p_u_511 == "ny_aster" then
						require(script.Parent.NYMenu).Acquire(p_u_510)
					elseif not v_u_1.IsDivine(p_u_511) then
						p_u_510:Summon()
					end
				end, v_u_703 and v_u_6.blue or v_u_516 and (v700 and v_u_6.orange or v_u_6.line) or v_u_6.orange, "HeroAwaken")
			end
			local v706
			if v_u_516 then
				if v_u_1.IsDivine(p_u_511) then
					v706 = "DIVINE / MAX LEVEL 80"
				elseif v_u_516.awake then
					v706 = "AWAKENED / MAX LEVEL 80"
				elseif p_u_511 == "ny_aster" then
					v706 = (p_u_510.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " or "LV ") .. v_u_516.level .. "/60"
				elseif v518.r == 4 then
					v706 = "LV " .. v_u_516.level .. "/60    MEDALS " .. v701 .. " / " .. v702 .. (#v_u_1.Raid.MedalBosses(p_u_511) > 0 and "    " .. v_u_1.MedalRateLine() or "")
				else
					v706 = "LV " .. v_u_516.level .. "/60    GEMS " .. v_u_3.Number(v515.gems) .. " / " .. v_u_3.Number(({
						2500,
						5000,
						10000,
						0,
						25000
					})[v518.r] or 0)
				end
			else
				v706 = "RECRUIT THIS HUNTER TO EQUIP GEAR AND GAIN LEVELS"
			end
			local v707 = v700 and v_u_6.green or v_u_6.silver
			local v708 = Enum.TextXAlignment.Right
			local v709 = v_u_3.Text(v519, v706, 420, 579, 570, 27, 16, v707, v708)
			v709.TextSize = 16
			v709.TextYAlignment = Enum.TextYAlignment.Center
			v709.TextWrapped = false
			v709.TextScaled = true
			local v710 = Instance.new("UITextSizeConstraint")
			v_u_3.MenuCap(v710, 16)
			v710.MinTextSize = 1
			v710.Parent = v709
		end
	end
	local v_u_711 = require(script.Parent.ItemTile550)
	function p114.ReferenceMobileInventory(p_u_712, p713) -- name: ReferenceMobileInventory
		-- upvalues: (ref) v_u_3, (ref) v_u_9, (ref) v_u_1, (ref) v_u_25, (ref) v_u_6, (ref) v_u_4, (copy) v_u_711
		local v714 = (not p713 and (p_u_712.mobileInventoryList and p_u_712.mobileInventoryList.Parent) and true or false) and p_u_712.mobileInventoryList.CanvasPosition.Y or (p_u_712.mobileInventoryY or 0)
		local v715, v_u_716, v717 = p_u_712:MobileModal("INVENTORY")
		p_u_712.modalPage = "inventory_mobile"
		p_u_712.mobileInventoryList = v_u_716
		local v_u_718 = v717 - 32
		local v_u_719 = p_u_712.inventoryFilter == "gear" and "all" or (p_u_712.inventoryFilter or "all")
		p_u_712.inventoryFilter = v_u_719
		local v_u_720 = p_u_712:InventoryItems(true)
		local v721 = v_u_3.Scroll(v715, 12, 102, v717 - 24, 56, 0)
		v721.Name = "InventoryTabs"
		v721.ScrollingDirection = Enum.ScrollingDirection.X
		local v722 = 0
		for _, v_u_723 in ipairs(v_u_9) do
			local v724 = v_u_723[1] == "gear" and (v_u_1.GearCounts(p_u_712.p) or 0) or 0
			for _, v725 in ipairs(v_u_720) do
				if not v_u_1.InBagTab(v_u_723[1], v725) then
					continue
				end
				v724 = v724 + 1
			end
			v_u_25(v721, v_u_723[2] .. " (" .. v724 .. ")", v722, 0, v_u_723[3], 52, function()
				-- upvalues: (copy) v_u_723, (copy) p_u_712
				if v_u_723[1] == "gear" then
					p_u_712:Gear()
				else
					p_u_712.inventoryFilter = v_u_723[1]
					p_u_712:Inventory(true)
				end
			end, v_u_719 == v_u_723[1] and v_u_6.gold or v_u_6.line, "InventoryCategory_" .. v_u_723[1])
			v722 = v722 + (v_u_723[3] + 8)
		end
		v721.CanvasSize = UDim2.fromOffset(v722, 0)
		local v_u_726 = v_u_3.Input(v_u_716, "SEARCH ITEMS...", 0, 0, v_u_718 - 174, 48)
		v_u_726.TextSize = 18
		v_u_726.Text = p_u_712.inventorySearch or ""
		v_u_25(v_u_716, p_u_712.inventoryCommon and "COMMON FIRST" or "RAREST FIRST", v_u_718 - 166, 0, 166, 48, function()
			-- upvalues: (copy) p_u_712
			p_u_712.inventoryCommon = not p_u_712.inventoryCommon
			p_u_712:Inventory(true)
		end, v_u_6.purple, "InventorySort")
		local v_u_727 = v_u_3.Frame(v_u_716, "InventoryGrid", 0, 60, v_u_718, 100, v_u_6.bg)
		v_u_727.BackgroundTransparency = 1
		local v728 = (v_u_718 + 10) / 150
		local v729 = math.floor(v728)
		local v_u_730 = math.max(2, v729)
		local v_u_731 = (v_u_718 - (v_u_730 - 1) * 10) / v_u_730
		local function v_u_761() -- name: render
			-- upvalues: (copy) p_u_712, (copy) v_u_727, (copy) v_u_720, (ref) v_u_1, (copy) v_u_719, (copy) v_u_726, (ref) v_u_4, (ref) v_u_711, (copy) v_u_730, (copy) v_u_731, (ref) v_u_6, (copy) v_u_716, (ref) v_u_3, (copy) v_u_718
			require(script.Parent.PageHold).Body(p_u_712, v_u_727)
			local v732 = {}
			for _, v733 in ipairs(v_u_720) do
				if not v_u_1.InBagTab(v_u_719, v733) or v_u_726.Text ~= "" and not v_u_4.Matches(v733.name, v_u_726.Text) then
					continue
				end
				table.insert(v732, v733)
			end
			for v734, v_u_735 in ipairs(v732) do
				local v736 = v_u_735.gear and v_u_1.GearTier(v_u_1.GearById[v_u_735.gear.def]) or v_u_1.Rarity[v_u_735.r]
				local v737 = v_u_711.mount
				local v738 = v_u_727
				local v739 = "MobileInventory_" .. v_u_735.id
				local v740 = (v734 - 1) % v_u_730 * (v_u_731 + 10)
				local v741 = (v734 - 1) / v_u_730
				local v742 = v737(v738, v739, v740, math.floor(v741) * 154, v_u_731, 144, v736 and Color3.fromHex(v736.color) or v_u_6.line, v_u_735.r, false, function()
					-- upvalues: (ref) p_u_712, (ref) v_u_716, (copy) v_u_735
					p_u_712.mobileInventoryY = v_u_716.CanvasPosition.Y
					p_u_712:MobileItem(v_u_735.id)
				end)
				v_u_3.ItemArt(v742, v_u_735, (v_u_731 - 96) / 2, 3, 84)
				local v743 = v_u_735.name
				local v744 = v_u_731 - 18
				local v745 = v_u_6.silver
				local v746 = Enum.TextXAlignment.Center
				local v747 = v_u_3.Text(v742, v743, 3, 88, v744, 33, 15, v745, v746)
				v747.TextSize = 15
				v747.TextYAlignment = Enum.TextYAlignment.Center
				local v748 = "x" .. v_u_3.Number(v_u_735.count)
				local v749 = v_u_731 - 61
				local v750 = v_u_6.gold
				local v751 = Enum.TextXAlignment.Right
				local v752 = v_u_3.Text(v742, v748, v749, -2, 45, 22, 15, v750, v751)
				v752.TextSize = 15
				v752.TextYAlignment = Enum.TextYAlignment.Center
			end
			if #v732 == 0 then
				local v753 = v_u_727
				local v754 = v_u_718 - 10
				local v755 = v_u_6.muted
				local v756 = Enum.TextXAlignment.Center
				local v757 = v_u_3.Text(v753, "NO ITEMS IN THIS CATEGORY", 5, 20, v754, 65, 19, v755, v756)
				v757.TextSize = 19
				v757.TextYAlignment = Enum.TextYAlignment.Center
			end
			local v758 = #v732 / v_u_730
			local v759 = math.ceil(v758) * 154
			local v760 = math.max(100, v759)
			v_u_727.Size = UDim2.fromOffset(v_u_718, v760)
			v_u_716.CanvasSize = UDim2.fromOffset(0, v760 + 60 + 8)
		end
		v_u_726:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (copy) p_u_712, (copy) v_u_726, (copy) v_u_761
			p_u_712.inventorySearch = v_u_726.Text
			v_u_761()
		end)
		v_u_761()
		local v762 = Vector2.new
		local v763 = v_u_716.CanvasSize.Y.Offset - v_u_716.AbsoluteSize.Y
		local v764 = math.max(0, v763)
		v_u_716.CanvasPosition = v762(0, (math.clamp(v714, 0, v764)))
		function p_u_712.nativeReflow()
			-- upvalues: (copy) p_u_712
			p_u_712:Inventory()
		end
	end
	function p114.Inventory(p_u_765, p766) -- name: Inventory
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_6, (copy) v_u_711, (ref) v_u_25, (ref) v_u_4, (ref) v_u_2, (ref) v_u_9, (ref) v_u_26
		if p_u_765:UseCompactLayout() then
			return p_u_765:ReferenceMobileInventory(p766)
		else
			local v767 = (p766 or not (p_u_765.inventoryList and p_u_765.inventoryList.Parent)) and 0 or (p_u_765.inventoryList.CanvasPosition.Y or 0)
			local v768 = p_u_765:ReferenceModal("INVENTORY", 1180, 690)
			p_u_765.modalPage = "inventory"
			p_u_765.smithBackGear = nil
			local v769 = p_u_765.inventoryFilter == "gear" and "all" or (p_u_765.inventoryFilter or "all")
			p_u_765.inventoryFilter = v769
			local v770 = v_u_3.Scroll(v768, 24, 50, 1132, 46, 0)
			v770.Name = "InventoryTabs"
			v770.ScrollingDirection = Enum.ScrollingDirection.X
			local v_u_771 = p_u_765.gui:GetAttribute("ThaiText")
			local v_u_772
			if v_u_771 then
				v_u_772 = p_u_765.gui.AbsoluteSize.Y < 520
			else
				v_u_772 = v_u_771
			end
			if v_u_1.UD1Studio and next(p_u_765.p.medals or {}) then
				require(script.Parent.UD1TeamMenu).PrepareRoster()
			end
			local v_u_773 = require(script.Parent.InventoryLanguage).new(p_u_765, v_u_771)
			local v_u_774 = p_u_765.overlay
			local v_u_775 = p_u_765.gui:GetAttributeChangedSignal("ThaiText"):Connect(function()
				-- upvalues: (copy) p_u_765, (copy) v_u_774, (copy) v_u_771
				task.defer(function()
					-- upvalues: (ref) p_u_765, (ref) v_u_774, (ref) v_u_771
					if p_u_765.overlay == v_u_774 and (p_u_765.modalPage == "inventory" and p_u_765.gui:GetAttribute("ThaiText") ~= v_u_771) then
						p_u_765:Inventory(false)
					end
				end)
			end)
			v_u_774.Destroying:Once(function()
				-- upvalues: (copy) v_u_775
				v_u_775:Disconnect()
			end)
			local v_u_776 = v_u_3.Input(v768, v_u_771 and "\224\184\132\224\185\137\224\184\153\224\184\171\224\184\178\224\185\132\224\184\173\224\185\128\224\184\151\224\185\135\224\184\161..." or "SEARCH ITEMS...", 24, 104, 425, 46)
			if v_u_771 then
				v_u_776.TextSize = 23
			end
			v_u_776.Text = p_u_765.inventorySearch or ""
			v_u_776.TextXAlignment = Enum.TextXAlignment.Left
			local v777 = Instance.new("UIPadding")
			v777.PaddingLeft = UDim.new(0, 8)
			v777.Parent = v_u_776
			v_u_776:SetAttribute("InventorySearch", true)
			local v_u_778 = nil
			local v_u_779 = v_u_3.Scroll(v768, 20, 152, 660, 510, 400)
			v_u_779.Name = "InventoryGrid"
			p_u_765.inventoryList = v_u_779
			local v780 = v_u_3.Panel(v768, "ItemDetails", 694, 104, 462, 558, v_u_6.line)
			local v_u_781 = v_u_3.Frame(v780, "SelectedItemContent", 0, 0, 450, 543, v_u_6.bg)
			v_u_781.BackgroundTransparency = 1
			local v_u_782 = nil
			local v_u_783 = {}
			local v_u_784 = {}
			local function v_u_851(p_u_785) -- name: show
				-- upvalues: (ref) v_u_782, (copy) p_u_765, (copy) v_u_781, (ref) v_u_3, (copy) v_u_783, (ref) v_u_711, (copy) v_u_773, (ref) v_u_6, (ref) v_u_1, (copy) v_u_771, (ref) v_u_25
				v_u_782 = p_u_785
				local v786 = p_u_765
				local v787
				if p_u_785 then
					v787 = p_u_785.id
				else
					v787 = p_u_785
				end
				v786.inventorySelected = v787
				local v788 = v_u_781
				for _, v789 in ipairs(v788:GetChildren()) do
					v789:Destroy()
				end
				v_u_3.HideTooltip()
				for v790, v791 in pairs(v_u_783 or {}) do
					local v792 = v_u_711.select
					local v793 = v791.face
					local v794
					if p_u_785 then
						v794 = p_u_785.id == v790
					else
						v794 = p_u_785
					end
					v792(v793, v794)
				end
				if p_u_785 then
					local v795 = p_u_785.gear and v_u_1.GearTier(v_u_1.GearById[p_u_785.gear.def]) or v_u_1.Rarity[p_u_785.r]
					local v796 = v795 and Color3.fromHex(v795.color) or Color3.fromHex("9999ad")
					local v797 = v_u_711.mount(v_u_781, "ItemIconBox", 147, 13, 156, 156, v796, p_u_785.r, p_u_785.category == "gear")
					if p_u_785.category == "gear" then
						v_u_711.gear(v797, v_u_1.GearById[p_u_765.p.gear[p_u_785.id:sub(6)].def], 6, 6, 132, p_u_785.gear)
					else
						v_u_3.ItemArt(v797, p_u_785, 6, 6, 132)
					end
					local v798 = v_u_781
					local v799 = string.upper(v_u_773.name(p_u_785))
					local v800 = v_u_6.gold
					local v801 = Enum.TextXAlignment.Center
					local v802 = v_u_3.Text(v798, v799, 10, 178, 430, 32, 23, v800, v801)
					v802.TextSize = 23
					v802.TextYAlignment = Enum.TextYAlignment.Center
					v802.TextWrapped = false
					v802.TextScaled = true
					local v803 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v803, 23)
					v803.MinTextSize = 1
					v803.Parent = v802
					local v804 = v_u_781
					local v805 = v_u_773.loc(v795 and v795.name or "COMMON")
					local v806 = p_u_785.tradeable and 214 or 430
					local v807 = v_u_771 and 21 or 16
					local v808 = Enum.TextXAlignment.Center
					local v809 = v_u_3.Text(v804, v805, 10, 212, v806, 26, v807, v796, v808)
					v809.TextSize = v807
					v809.TextYAlignment = Enum.TextYAlignment.Center
					v809.TextWrapped = false
					v809.TextScaled = true
					local v810 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v810, v807)
					v810.MinTextSize = 1
					v810.Parent = v809
					if p_u_785.tradeable then
						local v811 = v_u_781
						local v812 = v_u_773.loc("TRADEABLE")
						local v813 = v_u_771 and 21 or 15
						local v814 = v_u_6.cyan
						local v815 = Enum.TextXAlignment.Center
						local v816 = v_u_3.Text(v811, v812, 229, 212, 170, 26, v813, v814, v815)
						v816.TextSize = v813
						v816.TextYAlignment = Enum.TextYAlignment.Center
						v816.TextWrapped = false
						v816.TextScaled = true
						local v817 = Instance.new("UITextSizeConstraint")
						v_u_3.MenuCap(v817, v813)
						v817.MinTextSize = 1
						v817.Parent = v816
					end
					local v818 = v_u_781
					local v819 = (v_u_771 and "\224\184\161\224\184\181\224\184\173\224\184\162\224\184\185\224\185\136 " or "OWNED: ") .. v_u_3.Number(p_u_785.count)
					local v820 = v_u_771 and 22 or 17
					local v821 = v_u_6.silver
					local v822 = Enum.TextXAlignment.Center
					local v823 = v_u_3.Text(v818, v819, 10, 241, 430, 26, v820, v821, v822)
					v823.TextSize = v820
					v823.TextYAlignment = Enum.TextYAlignment.Center
					v823.TextWrapped = false
					v823.TextScaled = true
					local v824 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v824, v820)
					v824.MinTextSize = 1
					v824.Parent = v823
					local v825 = v_u_781
					local v826 = v_u_773.details(p_u_785)
					local v827 = v_u_6.silver
					local v828 = Enum.TextXAlignment.Center
					local v829 = v_u_3.Text(v825, v826, 16, 276, 418, 84, 18, v827, v828)
					v829.TextSize = 18
					v829.TextYAlignment = Enum.TextYAlignment.Center
					v829.TextWrapped = true
					v829.TextScaled = true
					local v830 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v830, 18)
					v830.MinTextSize = 1
					v830.Parent = v829
					local v831 = v_u_3.Panel(v_u_781, "ItemFoundIn", 10, 371, 430, 85, v_u_6.line)
					local v832 = v_u_771 and "\224\184\171\224\184\178\224\185\132\224\184\148\224\185\137\224\184\136\224\184\178\224\184\129" or "FOUND IN"
					local v833 = v_u_771 and 26 or 24
					local v834 = v_u_771 and 20 or 18
					local v835 = v_u_6.gold
					local v836 = Enum.TextXAlignment.Left
					local v837 = v_u_3.Text(v831, v832, 8, 0, 360, v833, v834, v835, v836)
					v837.TextSize = v834
					v837.TextYAlignment = Enum.TextYAlignment.Center
					v837.TextWrapped = false
					v837.TextScaled = true
					local v838 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v838, v834)
					v838.MinTextSize = 1
					v838.Parent = v837
					local v839 = v_u_773.source(p_u_785)
					local v840 = v_u_6.cyan
					local v841 = Enum.TextXAlignment.Left
					local v842 = v_u_3.Text(v831, v839, 10, 24, 398, 48, 16, v840, v841)
					v842.TextSize = 16
					v842.TextYAlignment = Enum.TextYAlignment.Center
					v842.TextWrapped = true
					v842.TextScaled = true
					local v843 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v843, 16)
					v843.MinTextSize = 1
					v843.Parent = v842
					if p_u_785.fighter and (p_u_785.tradeable and p_u_765.p.level >= require(script.Parent.AuctionBook).Level) then
						local v844 = p_u_785.verb == "KEEP SEALED / TRADE"
						if not v844 then
							v_u_25(v_u_781, v_u_773.loc(p_u_785.verb), 10, 469, 156, 62, p_u_785.action, v_u_6.purple, "InventoryUse")
						end
						v_u_25(v_u_781, v_u_773.loc("TRADE SEALED"), v844 and 10 or 174, 469, v844 and 210 or 130, 62, function()
							-- upvalues: (ref) p_u_765, (copy) p_u_785
							p_u_765:TradeSealed(p_u_785.fighter)
						end, v_u_6.blue, "InventoryTradeFighter")
						v_u_25(v_u_781, v_u_773.loc("LIST ITEM"), v844 and 228 or 312, 469, v844 and 212 or 128, 62, function()
							-- upvalues: (ref) p_u_765, (copy) p_u_785, (ref) v_u_771
							if ((p_u_765.p.fighterItems or {})[p_u_785.fighter] or 0) < 1 then
								p_u_765:Toast(v_u_771 and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\184\156\224\184\153\224\184\182\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136" or "SEALED HUNTER REQUIRED", true)
							else
								p_u_765.auctionOffer = "fighter:" .. p_u_785.fighter
								p_u_765.auctionInputs = nil
								p_u_765:Auction("sell", 1)
							end
						end, v_u_6.gold, "InventoryAuctionFighter")
						return
					elseif p_u_785.fighter and p_u_785.tradeable then
						local v845 = p_u_785.verb == "KEEP SEALED / TRADE"
						if not v845 then
							v_u_25(v_u_781, v_u_773.loc(p_u_785.verb), 10, 469, 212, 62, p_u_785.action, v_u_6.purple, "InventoryUse")
						end
						v_u_25(v_u_781, v_u_773.loc("TRADE SEALED"), v845 and 10 or 232, 469, v845 and 430 or 208, 62, function()
							-- upvalues: (ref) p_u_765, (copy) p_u_785
							p_u_765:TradeSealed(p_u_785.fighter)
						end, v_u_6.blue, "InventoryTradeFighter")
					else
						v_u_25(v_u_781, v_u_773.loc(p_u_785.verb), 10, 469, 430, 62, p_u_785.action, v_u_6.purple, "InventoryUse")
					end
				else
					local v846 = v_u_781
					local v847 = v_u_773.loc("TAP AN ITEM FOR DETAILS")
					local v848 = v_u_6.muted
					local v849 = Enum.TextXAlignment.Center
					local v850 = v_u_3.Text(v846, v847, 20, 190, 410, 80, 22, v848, v849)
					v850.TextSize = 22
					v850.TextYAlignment = Enum.TextYAlignment.Center
					return
				end
			end
			local v_u_852 = {}
			local function v_u_928(p853, p854) -- name: render
				-- upvalues: (copy) p_u_765, (copy) v_u_783, (copy) v_u_779, (ref) v_u_852, (ref) v_u_1, (copy) v_u_776, (ref) v_u_4, (copy) v_u_773, (copy) v_u_772, (ref) v_u_3, (ref) v_u_711, (ref) v_u_782, (ref) v_u_2, (copy) v_u_851, (ref) v_u_6, (copy) v_u_781, (copy) v_u_771
				local v855 = p854 or p_u_765:InventoryItems(true)
				local v856 = {}
				for _, v857 in ipairs(v855) do
					v856[v857.id] = v857
				end
				for v858, v859 in pairs(v_u_783) do
					local v860 = v856[v858]
					if v860 and (v859.tradeable == v860.tradeable and (v859.tier == v860.r and (v859.icon == v860.icon and v859.atlas == v860.atlas))) then
						v859.shell.Visible = false
						v859.item = v860
					else
						v859.shell:Destroy()
						v_u_783[v858] = nil
					end
				end
				local v861 = v_u_779:FindFirstChild("InventoryEmpty")
				if v861 then
					v861:Destroy()
				end
				local v_u_862 = {}
				v_u_852 = v_u_862
				for _, v863 in ipairs(v855) do
					if not v_u_1.InBagTab(p_u_765.inventoryFilter, v863) or v_u_776.Text ~= "" and not v_u_4.Matches(v863.name, v_u_776.Text, v_u_773.name(v863)) then
						continue
					end
					table.insert(v_u_862, v863)
				end
				local v_u_864 = nil
				for _, v865 in ipairs(v_u_862) do
					if v865.id ~= p_u_765.inventorySelected then
						continue
					end
					v_u_864 = v865
				end
				local v_u_866 = v_u_772 and 3 or 4
				local v_u_867 = v_u_772 and 214 or 160
				local v_u_868 = v_u_772 and 174 or 154
				local v_u_869 = v_u_772 and 198 or 140
				local v870 = v_u_779
				local v871 = UDim2.fromOffset
				local v872 = #v_u_862 / v_u_866
				local v873 = math.ceil(v872) * v_u_868
				v870.CanvasSize = v871(0, (math.max(510, v873)))
				v_u_3.MountRows(v_u_779, #v_u_862, v_u_866, v_u_868, function(p874)
					-- upvalues: (copy) v_u_862, (ref) v_u_1, (copy) v_u_866, (copy) v_u_867, (copy) v_u_868, (ref) v_u_783, (ref) v_u_3, (ref) v_u_711, (ref) v_u_782, (ref) v_u_779, (copy) v_u_869, (ref) v_u_2, (ref) p_u_765, (ref) v_u_851, (ref) v_u_6, (ref) v_u_773, (ref) v_u_772
					local v_u_875 = v_u_862[p874]
					local v876 = v_u_875.gear and v_u_1.GearTier(v_u_1.GearById[v_u_875.gear.def]) or v_u_1.Rarity[v_u_875.r]
					local v877 = v876 and Color3.fromHex(v876.color) or Color3.fromHex("9999ad")
					local v878 = 7 + (p874 - 1) % v_u_866 * v_u_867
					local v879 = (p874 - 1) / v_u_866
					local v880 = 6 + math.floor(v879) * v_u_868
					local v881 = v_u_783[v_u_875.id]
					if v881 then
						v881.shell.Position = UDim2.fromOffset(v878, v880)
						if v881.count then
							v881.count.Text = "x" .. v_u_3.Number(v_u_875.count)
						end
						v_u_711.select(v881.face, v_u_782 == v_u_875)
						v881.shell.Visible = true
					else
						local v_u_882 = {
							["item"] = v_u_875,
							["edge"] = v877,
							["tradeable"] = v_u_875.tradeable,
							["tier"] = v_u_875.r,
							["icon"] = v_u_875.icon,
							["atlas"] = v_u_875.atlas
						}
						local v883, v884 = v_u_711.mount(v_u_779, "InventoryItem_" .. v_u_875.id, v878, v880, v_u_869, v_u_868 - 14, v877, v_u_875.r, v_u_875.category == "gear", function()
							-- upvalues: (ref) v_u_783, (copy) v_u_875, (ref) v_u_882, (ref) v_u_779, (ref) v_u_2, (ref) p_u_765, (ref) v_u_782, (ref) v_u_851
							if v_u_783[v_u_875.id] == v_u_882 and (v_u_882.shell.Visible and v_u_779.Parent) then
								v_u_2.Open(p_u_765, v_u_875.id)
								if v_u_782 ~= v_u_882.item then
									v_u_851(v_u_882.item)
								end
							end
						end)
						v_u_2.Bind(p_u_765, v883, v_u_875.id, 18, -11, 34)
						v_u_882.face = v883
						v_u_882.shell = v884
						v_u_783[v_u_875.id] = v_u_882
						if v_u_875.category == "gear" then
							local v885 = p_u_765.p.gear[v_u_875.id:sub(6)]
							v_u_711.gear(v883, v_u_1.GearById[v885.def], (v_u_869 - 90) / 2, 9, 78, v885)
							local v886 = v_u_1.Grade(v885.q)
							local v887 = v_u_869 - 44
							local v888 = v_u_6.gold
							local v889 = Enum.TextXAlignment.Center
							local v890 = v_u_3.Text(v883, v886, v887, -2, 28, 24, 16, v888, v889)
							v890.TextSize = 16
							v890.TextYAlignment = Enum.TextYAlignment.Center
						else
							v_u_3.ItemArt(v883, v_u_875, (v_u_869 - 76) / 2, 24, 64)
						end
						local v891 = string.upper(v_u_773.name(v_u_875))
						local v892 = v_u_869 - 14
						local v893 = v_u_772 and 58 or 40
						local v894 = v_u_772 and 22 or 15
						local v895 = v_u_6.silver
						local v896 = Enum.TextXAlignment.Center
						local v897 = v_u_3.Text(v883, v891, 1, 88, v892, v893, v894, v895, v896)
						v897.TextSize = v894
						v897.TextYAlignment = Enum.TextYAlignment.Center
						v897.TextWrapped = true
						v897.TextScaled = true
						local v898 = Instance.new("UITextSizeConstraint")
						v_u_3.MenuCap(v898, v894)
						v898.MinTextSize = 1
						v898.Parent = v897
						if v_u_875.category ~= "gear" then
							local v899 = v_u_3.Frame(v883, "Stack", v_u_772 and 104 or 74, 1, v_u_772 and 80 or 53, v_u_772 and 26 or 23, v_u_6.bg)
							local v900 = v_u_783[v_u_875.id]
							local v901 = "x" .. v_u_3.Number(v_u_875.count)
							local v902 = v_u_772 and 78 or 52
							local v903 = v_u_772 and 26 or 23
							local v904 = v_u_772 and 21 or 14
							local v905 = v_u_6.silver
							local v906 = Enum.TextXAlignment.Center
							local v907 = v_u_3.Text(v899, v901, 1, 0, v902, v903, v904, v905, v906)
							v907.TextSize = v904
							v907.TextYAlignment = Enum.TextYAlignment.Center
							v907.TextWrapped = false
							v907.TextScaled = true
							local v908 = Instance.new("UITextSizeConstraint")
							v_u_3.MenuCap(v908, v904)
							v908.MinTextSize = 1
							v908.Parent = v907
							v900.count = v907
						end
						if v_u_875.tradeable then
							local v909 = v_u_3.Frame(v883, "Tradeable", 1, 1, 70, v_u_772 and 26 or 21, v_u_6.bg)
							local v910 = v_u_773.loc("TRADEABLE")
							local v911 = v_u_772 and 26 or 21
							local v912 = v_u_772 and 20 or 14
							local v913 = v_u_6.cyan
							local v914 = Enum.TextXAlignment.Center
							local v915 = v_u_3.Text(v909, v910, 0, 0, 70, v911, v912, v913, v914)
							v915.TextSize = v912
							v915.TextYAlignment = Enum.TextYAlignment.Center
							v915.TextWrapped = false
							v915.TextScaled = true
							local v916 = Instance.new("UITextSizeConstraint")
							v_u_3.MenuCap(v916, v912)
							v916.MinTextSize = 1
							v916.Parent = v915
						end
						if v_u_875.wearer and p_u_765.p.heroes[v_u_875.wearer] then
							local v917 = v_u_3.Frame(v883, "GearWearer", 1, 1, 31, 31, v_u_6.bg)
							v917.ZIndex = v883.ZIndex + 8
							v917.ClipsDescendants = true
							v_u_3.Portrait(v917, v_u_875.wearer, 1, 1, 29, p_u_765.p.heroes[v_u_875.wearer].awake, 0.55)
						elseif v_u_875.equipped then
							local v918 = v_u_6.green
							local v919 = v_u_3.Text(v883, "E", 2, -2, 24, 23, 13, v918, nil)
							v919.TextSize = 13
							v919.TextYAlignment = Enum.TextYAlignment.Center
						end
						v_u_711.select(v883, v_u_782 == v_u_875)
					end
				end, (p853 or next(v_u_783) ~= nil) and true or "nextFrame", nil, p854 and 1 or 2)
				if p854 then
					local v_u_920 = p_u_765.overlay
					task.spawn(function()
						-- upvalues: (ref) p_u_765, (copy) v_u_920, (ref) v_u_852, (copy) v_u_862, (ref) v_u_782, (ref) v_u_781, (ref) v_u_851, (ref) v_u_864
						game:GetService("RunService").RenderStepped:Wait()
						task.wait()
						task.wait()
						if p_u_765.overlay == v_u_920 and (v_u_852 == v_u_862 and (not v_u_782 and v_u_781.Parent)) then
							v_u_851(v_u_864 or v_u_862[1])
						end
					end)
				else
					v_u_851(v_u_864 or v_u_862[1])
				end
				if #v_u_862 == 0 then
					local v921 = v_u_773.loc("NO ITEMS IN THIS CATEGORY")
					if p_u_765.inventoryFilter == "fighters" and v_u_776.Text == "" then
						local v922 = require(script.Parent.AuctionBook).Level
						v921 = v_u_771 and "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140\224\184\156\224\184\153\224\184\182\224\184\129\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\n\224\184\156\224\184\153\224\184\182\224\184\129\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 +0 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\131\224\184\138\224\185\137\224\185\132\224\184\148\224\185\137\224\185\131\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\185\128\224\184\129\224\184\163\224\184\148\n\224\185\128\224\184\151\224\184\163\224\184\148\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v_u_1.TradeLevel .. " / \224\184\155\224\184\163\224\184\176\224\184\161\224\184\185\224\184\165\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " .. v922 or "NO SEALED HUNTERS IN YOUR BAG\nSEAL A +0 DIVINE OR SPARE COPY IN HUNTER GRADE\nTRADE AT LV " .. v_u_1.TradeLevel .. " / AUCTION AT LV " .. v922
					end
					local v923 = v_u_779
					local v924 = v_u_6.muted
					local v925 = Enum.TextXAlignment.Center
					local v926 = v_u_3.Text(v923, v921, 25, 100, 596, 116, 21, v924, v925)
					v926.TextSize = 21
					v926.TextYAlignment = Enum.TextYAlignment.Center
					v926.TextWrapped = true
					v926.TextScaled = true
					local v927 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v927, 21)
					v927.MinTextSize = 1
					v927.Parent = v926
					v926.Name = "InventoryEmpty"
				end
				if p853 then
					v_u_779.CanvasPosition = Vector2.new(0, 0)
				end
			end
			local v929 = p_u_765.overlay
			task.wait()
			if p_u_765.overlay == v929 and v770.Parent then
				local v930 = p_u_765:InventoryItems(true)
				local v_u_931 = v_u_782
				local v_u_932 = v_u_852
				local v933 = {
					["all"] = 168,
					["eggs"] = 190,
					["fighters"] = 190,
					["consumables"] = 165,
					["materials"] = 183,
					["gear"] = 194
				}
				local v934 = 0
				for _, v_u_935 in ipairs(v_u_9) do
					local v936 = v_u_935[1] == "gear" and (v_u_1.GearCounts(p_u_765.p) or 0) or 0
					for _, v937 in ipairs(v930) do
						if not v_u_1.InBagTab(v_u_935[1], v937) then
							continue
						end
						v936 = v936 + 1
					end
					local v938 = v_u_771 and v933[v_u_935[1]] or v_u_935[3]
					local v940 = v_u_25(v770, v_u_773.title(v_u_935, v936), v934, 0, v938, 44, function()
						-- upvalues: (copy) v_u_935, (copy) p_u_765, (copy) v_u_784, (ref) v_u_26, (ref) v_u_6, (copy) v_u_928
						if v_u_935[1] == "gear" then
							p_u_765.inspectTeamSlot = p_u_765.p.teamSlot
							p_u_765.gearReturn = "inventory"
							p_u_765:Gear()
							return
						elseif p_u_765.inventoryFilter ~= v_u_935[1] then
							local v939 = v_u_784[p_u_765.inventoryFilter]
							p_u_765.inventoryFilter = v_u_935[1]
							p_u_765.inventorySelected = nil
							v_u_26(v939, v_u_6.line)
							v_u_26(v_u_784[v_u_935[1]], v_u_6.gold)
							v_u_928(true)
						end
					end, v769 == v_u_935[1] and v_u_6.gold or v_u_6.line, "InventoryCategory_" .. v_u_935[1])
					v940.TextWrapped = false
					v940.TextScaled = true
					local v941 = Instance.new("UITextSizeConstraint")
					v_u_3.MenuCap(v941, 21)
					v941.MinTextSize = 1
					v941.Parent = v940
					if v_u_771 then
						local v942 = Instance.new("UIPadding")
						v942.PaddingRight = UDim.new(0, 17)
						v942.Parent = v940
					end
					local v943 = v_u_2.Bind
					local v944
					if v_u_771 then
						v944 = v940.Parent or v940
					else
						v944 = v940
					end
					v943(p_u_765, v944, v_u_935[1], 16, -4, 4)
					v_u_784[v_u_935[1]] = v940
					v934 = v934 + (v938 + 6)
				end
				v770.CanvasSize = UDim2.fromOffset(v934, 0)
				local v945 = v_u_25(v768, p_u_765.inventoryCommon and (v_u_771 and "\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155\224\184\129\224\185\136\224\184\173\224\184\153" or "COMMON FIRST") or (v_u_771 and "\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129\224\184\129\224\185\136\224\184\173\224\184\153" or "RAREST FIRST"), 459, 104, 211, 46, function()
					-- upvalues: (copy) p_u_765, (ref) v_u_778, (copy) v_u_771, (copy) v_u_928
					p_u_765.inventoryCommon = not p_u_765.inventoryCommon
					v_u_778.Text = p_u_765.inventoryCommon and (v_u_771 and "\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155\224\184\129\224\185\136\224\184\173\224\184\153" or "COMMON FIRST") or (v_u_771 and "\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129\224\184\129\224\185\136\224\184\173\224\184\153" or "RAREST FIRST")
					v_u_928(true)
				end, v_u_6.purple, "InventorySort")
				v945.TextSize = 19
				local v_u_946 = 0
				v_u_776:GetPropertyChangedSignal("Text"):Connect(function()
					-- upvalues: (copy) p_u_765, (copy) v_u_776, (ref) v_u_946, (copy) v_u_779, (copy) v_u_928
					p_u_765.inventorySearch = v_u_776.Text
					v_u_946 = v_u_946 + 1
					local v_u_947 = v_u_946
					task.delay(0.065, function()
						-- upvalues: (ref) v_u_946, (copy) v_u_947, (ref) v_u_779, (ref) p_u_765, (ref) v_u_928
						if v_u_946 == v_u_947 and (v_u_779.Parent and (p_u_765.overlay and v_u_779:IsDescendantOf(p_u_765.overlay))) then
							v_u_928(true)
						end
					end)
				end)
				function p_u_765.refreshLoot()
					-- upvalues: (copy) v_u_779, (copy) p_u_765, (ref) v_u_9, (ref) v_u_1, (copy) v_u_784, (copy) v_u_773, (copy) v_u_928, (ref) v_u_932, (copy) v_u_783, (ref) v_u_3, (ref) v_u_931, (copy) v_u_851
					if v_u_779.Parent then
						local v948 = p_u_765:InventoryItems(true)
						local v949 = {}
						for _, v950 in ipairs(v948) do
							v949[v950.id] = v950
						end
						local v951 = false
						for _, v952 in ipairs(v_u_9) do
							local v953 = v952[1] == "gear" and (v_u_1.GearCounts(p_u_765.p) or 0) or 0
							for _, v954 in ipairs(v948) do
								if not v_u_1.InBagTab(v952[1], v954) then
									continue
								end
								v953 = v953 + 1
							end
							local v955 = v_u_784[v952[1]]
							local v956 = v_u_773.title(v952, v953)
							if v955.Text == v956 then
								break
							end
							v955.Text = v956
							v951 = true
						end
						if v951 then
							v_u_928(false)
						else
							for _, v957 in ipairs(v_u_932) do
								local v958 = v949[v957.id]
								if not v958 then
									v_u_928(false)
									return
								end
								if v957.tradeable ~= v958.tradeable or (v957.verb ~= v958.verb or v957.info ~= v958.info) then
									v_u_928(false)
									return
								end
								if v957.count == v958.count then
									continue
								end
								v957.count = v958.count
								v957.action = v958.action
								local v959 = v_u_783[v957.id]
								if v959 and v959.count then
									v959.count.Text = "x" .. v_u_3.Number(v958.count)
								end
								if v_u_931 ~= v957 then
									continue
								end
								v_u_851(v957)
							end
						end
					else
						return
					end
				end
				v_u_928(false, v930)
				v_u_779.CanvasPosition = Vector2.new(0, v767)
			end
		end
	end
	function p114.ReferenceMobileGear(p_u_960, p_u_961, p_u_962) -- name: ReferenceMobileGear
		-- upvalues: (ref) v_u_1, (ref) v_u_25, (ref) v_u_6, (ref) v_u_3
		p_u_960.mobileEquipKey = p_u_961
		p_u_960.mobileEquipSlot = p_u_962
		local v_u_963 = p_u_960.p
		local v964, v965, v966 = p_u_960:MobileModal(p_u_961 and ("EQUIP / " .. v_u_1.Heroes[p_u_961].shortName or "GEAR") or "GEAR")
		p_u_960.modalPage = "gear_mobile"
		local v967, v968 = v_u_1.GearCounts(v_u_963)
		local v969 = (v966 - 40) / 3
		v_u_25(v964, "BAG " .. v967 .. " / STORED " .. v968, 12, 102, v969, 56, function()
			-- upvalues: (copy) p_u_960
			p_u_960:GearStorage()
		end, v968 > 0 and v_u_6.gold or v_u_6.line, "MobileOpenGearStorage")
		v_u_25(v964, "AUTO SALVAGE", 20 + v969, 102, v969, 56, function()
			-- upvalues: (copy) p_u_960
			p_u_960:AutoSalvage()
		end, v_u_6.purple, "MobileGearAutoSalvage")
		v_u_25(v964, "BLACKSMITH", 28 + v969 * 2, 102, v969, 56, function()
			-- upvalues: (copy) p_u_960
			p_u_960:Smith()
		end, v_u_6.orange, "MobileGearForge")
		local v970 = v966 - 32
		local v971 = {}
		for v972 in pairs(v_u_963.gear) do
			table.insert(v971, v972)
		end
		table.sort(v971, function(p973, p974)
			-- upvalues: (copy) v_u_963, (ref) v_u_1
			local v975 = v_u_963.gear[p973]
			local v976 = v_u_963.gear[p974]
			local v977 = v_u_1.GearOrder(v_u_1.GearById[v975.def])
			local v978 = v_u_1.GearOrder(v_u_1.GearById[v976.def])
			if v977 == v978 then
				if v975.q == v976.q then
					return p973 < p974
				else
					return v975.q > v976.q
				end
			else
				return v978 < v977
			end
		end)
		local v979 = (v970 + 10) / 104
		local v980 = math.floor(v979)
		local v981 = math.max(3, v980)
		local v982 = (v970 - (v981 - 1) * 10) / v981
		local v983 = p_u_961 and ("CHOOSE GEAR FOR SLOT " .. p_u_962 or "TAP A PIECE FOR STATS, PASSIVE AND SALVAGING") or "TAP A PIECE FOR STATS, PASSIVE AND SALVAGING"
		local v984 = v970 - 8
		local v985 = v_u_6.muted
		local v986 = v_u_3.Text(v965, v983, 4, 0, v984, 28, 16, v985, nil)
		v986.TextSize = 16
		v986.TextYAlignment = Enum.TextYAlignment.Center
		for v987, v_u_988 in ipairs(v971) do
			local v989 = v_u_963.gear[v_u_988]
			local v990 = v_u_1.GearById[v989.def]
			local v991 = v_u_25
			local v992 = (v987 - 1) % v981 * (v982 + 10)
			local v993 = (v987 - 1) / v981
			local _, v994 = v991(v965, "", v992, 38 + math.floor(v993) * (v982 + 18), v982, v982 + 8, function()
				-- upvalues: (copy) p_u_960, (copy) v_u_988
				p_u_960:GearDetail(v_u_988)
			end, Color3.fromHex(v_u_1.GearTier(v990).color), "MobileGearItem_" .. v_u_988)
			v_u_3.GearArt(v994, v990, 1, 2, v982 - 14, v989)
			local v995 = v_u_1.Grade(v989.q)
			local v996 = v982 - 44
			local v997 = v_u_6.gold
			local v998 = Enum.TextXAlignment.Right
			local v999 = v_u_3.Text(v994, v995, v996, -3, 28, 23, 18, v997, v998)
			v999.TextSize = 18
			v999.TextYAlignment = Enum.TextYAlignment.Center
			local v1000 = v989.q * 100
			local v1001 = math.floor(v1000) .. "%"
			local v1002 = v982 - 58
			local v1003 = v_u_6.green
			local v1004 = Enum.TextXAlignment.Right
			local v1005 = v_u_3.Text(v994, v1001, v1002, 21, 44, 22, 14, v1003, v1004)
			v1005.TextSize = 14
			v1005.TextYAlignment = Enum.TextYAlignment.Center
		end
		if #v971 == 0 then
			local v1006 = v970 - 16
			local v1007 = v_u_6.muted
			local v1008 = v_u_3.Text(v965, "CLEAR WAVES TO FIND GEAR / CRAFT AT THE BLACKSMITH", 8, 55, v1006, 75, 20, v1007, nil)
			v1008.TextSize = 20
			v1008.TextYAlignment = Enum.TextYAlignment.Center
		end
		local v1009 = UDim2.fromOffset
		local v1010 = #v971 / v981
		v965.CanvasSize = v1009(0, 38 + math.ceil(v1010) * (v982 + 18) + 12)
		function p_u_960.nativeReflow()
			-- upvalues: (copy) p_u_960, (copy) p_u_961, (copy) p_u_962
			p_u_960:Gear(p_u_961, p_u_962)
		end
	end
	local v_u_1011 = require(script.Parent.MenuKit)
	local v_u_1012 = Enum.TextXAlignment.Center
	local v_u_1013 = Enum.TextXAlignment.Right
	function p114.Confirm(p_u_1014, p1015, p_u_1016, p1017, p1018) -- name: Confirm
		-- upvalues: (copy) v_u_1011, (ref) v_u_6, (copy) v_u_1012
		local v1019 = p1017 or function()
			-- upvalues: (copy) p_u_1014
			p_u_1014:Gear()
		end
		local v1020 = p_u_1014:ReferenceModal("CONFIRM", 710, 322, v1019)
		local v1021 = v_u_1011.Panel(v1020, "Confirmation", 24, 56, 662, 148)
		v_u_1011.Text(v1021, "ReviewText", p1015, 16, 10, 630, 128, 22, v_u_6.silver, v_u_1012)
		v_u_1011.Button(v1020, "ConfirmCancel", "CANCEL", 24, 224, 320, 68, v1019, v_u_6.line, 21)
		local v_u_1022 = false
		v_u_1011.Button(v1020, "ConfirmAccept", p1018 or "CONFIRM", 364, 224, 322, 68, function()
			-- upvalues: (ref) v_u_1022, (copy) p_u_1014, (copy) p_u_1016
			if v_u_1022 then
				return
			elseif p_u_1014.busy then
				p_u_1014:Toast("PLEASE WAIT FOR THE CURRENT REQUEST", true)
			else
				v_u_1022 = true
				p_u_1016()
				task.delay(2, function()
					-- upvalues: (ref) v_u_1022
					v_u_1022 = false
				end)
			end
		end, v_u_6.orange, 21)
	end
	local function v_u_1028(p1023, p1024) -- name: wornBy
		if p1024 and p1024 ~= "" then
			for v1025, v1026 in pairs(p1023.heroes) do
				local v1027 = table.find(v1026.gear, p1024)
				if not v1027 then
					continue
				end
				return v1025, v1027
			end
		end
	end
	local function v_u_1043(p_u_1029, p_u_1030, p_u_1031, p_u_1032, p_u_1033, p_u_1034) -- name: equipAt
		-- upvalues: (ref) v_u_1, (copy) v_u_1028
		local v_u_1035 = v_u_1.PresetView(p_u_1029.p, p_u_1029.inspectTeamSlot)
		local v_u_1036, v1037 = v_u_1028(v_u_1035, p_u_1030)
		local v1038 = v_u_1035.gear[v_u_1035.heroes[p_u_1031].gear[p_u_1032]]
		if v_u_1.GearConflict(v_u_1035, p_u_1031, p_u_1032, p_u_1030) then
			p_u_1029:Toast("THIS HUNTER ALREADY WEARS THIS GEAR TYPE", true)
			return
		elseif v_u_1036 == p_u_1031 and v1037 == p_u_1032 then
			p_u_1029:Toast("ALREADY IN THIS SLOT")
			return
		else
			local function v1040() -- name: send
				-- upvalues: (copy) p_u_1029, (copy) p_u_1030, (copy) p_u_1031, (copy) p_u_1032, (copy) v_u_1035, (copy) v_u_1036, (copy) p_u_1033, (copy) p_u_1034
				p_u_1029:Request("Equip", {
					["uid"] = p_u_1030,
					["key"] = p_u_1031,
					["slot"] = p_u_1032,
					["preset"] = v_u_1035.teamSlot,
					["confirm"] = v_u_1036 ~= nil
				}, p_u_1033, function(p1039)
					-- upvalues: (ref) p_u_1029, (ref) p_u_1034
					p_u_1029:Toast(p1039, true)
					p_u_1034()
				end)
			end
			if v_u_1036 or v1038 then
				local v1041 = v_u_1.GearById[v_u_1035.gear[p_u_1030].def].name
				local v1042 = (v_u_1036 and "MOVE " .. v1041 .. " FROM " .. v_u_1.Heroes[v_u_1036].name or "EQUIP " .. v1041) .. "\nTO " .. v_u_1.Heroes[p_u_1031].name .. " / SLOT " .. p_u_1032
				if v1038 then
					v1042 = v1042 .. "\nRETURN " .. v_u_1.GearById[v1038.def].name .. " +" .. v1038.level .. " TO BAG"
				end
				p_u_1029:Confirm(v1042, v1040, p_u_1034, "EQUIP")
			else
				v1040()
			end
		end
	end
	function p114.PickGearHunter(p_u_1044, p_u_1045, p_u_1046) -- name: PickGearHunter
		-- upvalues: (ref) v_u_1, (copy) v_u_1011, (ref) v_u_3, (ref) v_u_6, (copy) v_u_1013, (copy) v_u_1043, (copy) v_u_1012
		local v_u_1047 = v_u_1.PresetView(p_u_1044.p, p_u_1044.inspectTeamSlot)
		local v_u_1048 = v_u_1047.gear[p_u_1045]
		if v_u_1048 then
			local v1049 = v_u_1.GearById[v_u_1048.def]
			local v1050 = p_u_1044:ReferenceModal("EQUIP GEAR", 1000, 628, p_u_1046)
			local v1051 = v_u_1011.Panel(v1050, "PickGearHeading", 22, 48, 956, 94, Color3.fromHex(v_u_1.GearTier(v1049).color))
			v_u_3.GearArt(v1051, v1049, 10, 9, 76, v_u_1048)
			v_u_1011.Text(v1051, "PickGearName", v1049.name .. " +" .. v_u_1048.level, 102, 10, 400, 32, 21, v_u_6.gold)
			v_u_1011.Text(v1051, "PickGearStats", v_u_3.Stats(v_u_3.EquippedStats(v_u_1048)), 102, 46, 535, 34, 17, v_u_6.green)
			v_u_1011.Text(v1051, "PickGearHint", "CHOOSE A HUNTER\nAND SLOT", 646, 12, 285, 68, 17, v_u_6.cyan, v_u_1013)
			local v_u_1052 = v_u_3.Scroll(v1050, 20, 155, 962, 449, 449)
			v_u_1052.Name = "GearHunters"
			local v_u_1053 = v_u_1047.teams[v_u_1047.teamSlot]
			local v_u_1054 = {}
			for v1055 in pairs(v_u_1047.heroes) do
				if not v_u_1.IsHeroEnabled(v1055) then
					continue
				end
				table.insert(v_u_1054, v1055)
			end
			table.sort(v_u_1054, function(p1056, p1057)
				-- upvalues: (copy) v_u_1053, (ref) v_u_1
				local v1058 = table.find(v_u_1053, p1056) or 100
				local v1059 = table.find(v_u_1053, p1057) or 100
				if v1058 == v1059 then
					return v_u_1.Heroes[p1056].name < v_u_1.Heroes[p1057].name
				else
					return v1058 < v1059
				end
			end)
			v_u_1052.CanvasSize = UDim2.fromOffset(0, #v_u_1054 * 110 + 8)
			v_u_3.MountRows(v_u_1052, #v_u_1054, 1, 110, function(p1060)
				-- upvalues: (copy) v_u_1054, (copy) v_u_1047, (copy) v_u_1053, (ref) v_u_1011, (copy) v_u_1052, (ref) v_u_6, (ref) v_u_3, (ref) v_u_1, (copy) p_u_1044, (copy) p_u_1045, (ref) v_u_1043, (copy) p_u_1046, (ref) v_u_1012, (copy) v_u_1048
				local v_u_1061 = v_u_1054[p1060]
				local v1062 = v_u_1047.heroes[v_u_1061]
				local v1063 = table.find(v_u_1053, v_u_1061)
				local v1064 = v_u_1011.Panel(v_u_1052, "SlotRow_" .. v_u_1061, 4, 4 + (p1060 - 1) * 110, 936, 100, v1063 and v_u_6.cyan or v_u_6.line)
				v_u_3.HunterTile(v1064, "Portrait", v_u_1061, v1062, 7, 7, 86, 0.72, v_u_1.HunterLook(p_u_1044.p, v_u_1061))
				v_u_1011.Text(v1064, "Hunter", v_u_1.Heroes[v_u_1061].name, 99, 12, 216, 44, 18, v_u_6.silver)
				v_u_1011.Text(v1064, "Level", (v1063 and "TEAM  /  " or "") .. "LV " .. v1062.level, 99, 56, 205, 28, 16, v_u_6.gold)
				for v_u_1065 = 1, 2 do
					local v1066 = v_u_1.GearConflict(v_u_1047, v_u_1061, v_u_1065, p_u_1045)
					local v1067 = v_u_1047.gear[v1062.gear[v_u_1065]]
					local v1068
					if v1067 then
						v1068 = v_u_1.GearById[v1067.def]
					else
						v1068 = v1067
					end
					local _, v1069 = v_u_1011.Button(v1064, "Slot_" .. v_u_1061 .. "_" .. v_u_1065, "", (v_u_1065 - 1) * 302 + 319, 9, 294, 82, function()
						-- upvalues: (ref) v_u_1043, (ref) p_u_1044, (ref) p_u_1045, (copy) v_u_1061, (copy) v_u_1065, (ref) p_u_1046
						v_u_1043(p_u_1044, p_u_1045, v_u_1061, v_u_1065, p_u_1046, function()
							-- upvalues: (ref) p_u_1044, (ref) p_u_1045, (ref) p_u_1046
							p_u_1044:PickGearHunter(p_u_1045, p_u_1046)
						end)
					end, v1068 and Color3.fromHex(v_u_1.GearTier(v1068).color) or v_u_6.blue)
					if v1068 then
						v_u_3.GearArt(v1069, v1068, 1, 4, 62, v1067)
					end
					local v1070 = v1067 and 68 or 6
					v_u_1011.Text(v1069, "Name", v1067 and v1068.name .. " +" .. v1067.level or "SLOT " .. v_u_1065 .. " / EMPTY", v1070, 3, 277 - v1070, 30, 16, v_u_6.silver, v_u_1012)
					v_u_1011.Text(v1069, "Value", v1066 and "DUPLICATE TYPE" or (v1067 == v_u_1048 and "EQUIPPED" or (v1067 and (v_u_3.Stats(v_u_3.EquippedStats(v1067)) or "+ EQUIP HERE") or "+ EQUIP HERE")), v1070, 34, 277 - v1070, 32, 14, v1066 and v_u_6.red or (v1067 == v_u_1048 and v_u_6.gold or v_u_6.cyan), v_u_1012)
				end
			end, 2)
		else
			p_u_1046()
		end
	end
	function p114.LimitBreakGear(p_u_1071, p_u_1072, p_u_1073) -- name: LimitBreakGear
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (copy) v_u_1011, (ref) v_u_6, (copy) v_u_1012, (copy) v_u_1028
		local v_u_1074 = p_u_1071.p
		local v1075 = v_u_1074.gear[p_u_1072]
		if v1075 then
			local v_u_1076 = v_u_1.GearCap(v1075)
			if v_u_1076 >= 10 then
				p_u_1071:Toast("MAXIMUM CAP +10")
				return
			elseif v_u_1074.reforgePending and v_u_1074.reforgePending.uid == p_u_1072 then
				p_u_1071:Toast("FINISH REFORGING FIRST", true)
			else
				local v_u_1077 = v_u_1.GearById[v1075.def]
				local v_u_1078 = Color3.fromHex(v_u_1.GearTier(v_u_1077).color)
				local v1079 = p_u_1071:ReferenceModal("LIMIT BREAK", 920, 590, p_u_1073)
				p_u_1071.modalPage = "gear_limit"
				v_u_3.GearArt(v1079, v_u_1077, 28, 57, 108, v1075)
				v_u_1011.Text(v1079, "BreakName", v_u_1077.name .. " +" .. v1075.level, 153, 63, 455, 46, 26, v_u_1078)
				v_u_1011.Text(v1079, "BreakCap", "LEVEL CAP   +" .. v_u_1076 .. "  >  +" .. v_u_1076 + 1, 153, 111, 449, 44, 22, v_u_6.gold)
				v_u_1011.Text(v1079, "BreakChance", "100% SUCCESS\nNO GEMS OR ORE", 608, 67, 278, 78, 18, v_u_6.green, v_u_1012)
				v_u_1011.Text(v1079, "BreakRule", "CHOOSE ONE DUPLICATE TO CONSUME. YOUR LEVEL STAYS AT +" .. v1075.level .. ".", 22, 176, 876, 42, 17, v_u_6.silver, v_u_1012)
				local v_u_1080 = {}
				for v1081 in pairs(v_u_1074.gear) do
					if not v_u_1.BreakCandidate(v_u_1074, p_u_1072, v1081) then
						continue
					end
					table.insert(v_u_1080, v1081)
				end
				table.sort(v_u_1080, function(p1082, p1083)
					-- upvalues: (copy) v_u_1074, (ref) v_u_1
					local v1084 = v_u_1074.gear[p1082]
					local v1085 = v_u_1074.gear[p1083]
					if v_u_1.GearCap(v1084) == v_u_1.GearCap(v1085) then
						if v1084.level == v1085.level then
							if v1084.q == v1085.q then
								return p1082 < p1083
							else
								return v1084.q < v1085.q
							end
						else
							return v1084.level < v1085.level
						end
					else
						return v_u_1.GearCap(v1084) < v_u_1.GearCap(v1085)
					end
				end)
				local v1086 = v_u_3.Scroll
				local v1087 = #v_u_1080 / 2
				local v1088 = math.ceil(v1087) * 117
				local v_u_1089 = v1086(v1079, 24, 227, 874, 279, (math.max(279, v1088)))
				v_u_1089.Name = "LimitBreakCopies"
				if #v_u_1080 == 0 then
					local v1090 = {}
					local v1091 = false
					local v1092 = false
					local v1093 = false
					for v1094, v1095 in pairs(v_u_1074.gear) do
						if v1094 == p_u_1072 or v1095.def ~= v1075.def then
							continue
						end
						v1091 = v1095.locked and true or v1091
						v1092 = v_u_1074.reforgePending and v_u_1074.reforgePending.uid == v1094 and true or v1092
						if v_u_1028(v_u_1074, v1094) then
							v1090[v_u_1074.teamSlot] = true
						end
						for _, v1096 in ipairs(v_u_1.PresetOrder) do
							for _, v1097 in pairs((v_u_1074.presetGear or {})[tostring(v1096)] or {}) do
								if not table.find(v1097, v1094) then
									continue
								end
								v1090[v1096] = true
							end
						end
					end
					for _, v1098 in pairs(v_u_1074.gearStorage or {}) do
						if v1098.def ~= v1075.def then
							continue
						end
						v1093 = true
					end
					local v1099 = {}
					for _, v1100 in ipairs(v_u_1.PresetOrder) do
						if not v1090[v1100] then
							continue
						end
						local v1101 = v_u_1.PresetLabel
						table.insert(v1099, v1101(v1100))
					end
					local v1102 = {}
					if #v1099 > 0 then
						local v1103 = "UNEQUIP THE COPY FROM TEAM(S) " .. table.concat(v1099, ", ")
						table.insert(v1102, v1103)
					end
					if v1091 then
						table.insert(v1102, "UNLOCK THE SPARE COPY IN YOUR BAG")
					end
					if v1092 then
						table.insert(v1102, "FINISH REFORGING THE SPARE COPY")
					end
					if v1093 then
						table.insert(v1102, "MOVE A MATCHING COPY FROM STORAGE TO YOUR BAG")
					end
					if #v1102 == 0 then
						table.insert(v1102, "GET ONE MORE COPY OF THIS EXACT ITEM")
					end
					local v1104 = (225 - #v1102 * 44) / 2
					local v1105 = math.floor(v1104)
					v_u_1011.Text(v_u_1089, "NoCopies", "NO USABLE COPY IN YOUR BAG", 12, v1105, 834, 50, 22, v_u_6.gold, v_u_1012)
					for v1106, v1107 in ipairs(v1102) do
						v_u_1011.Text(v_u_1089, "CopyHint" .. v1106, v1107, 12, v1105 + 54 + (v1106 - 1) * 44, 834, 42, 18, v_u_6.silver, v_u_1012)
					end
				end
				v_u_3.MountRows(v_u_1089, #v_u_1080, 2, 117, function(p1108)
					-- upvalues: (copy) v_u_1080, (copy) v_u_1074, (ref) v_u_1, (ref) v_u_1011, (copy) v_u_1089, (copy) p_u_1071, (copy) p_u_1072, (copy) p_u_1073, (copy) v_u_1077, (copy) v_u_1076, (copy) v_u_1078, (ref) v_u_3, (ref) v_u_6
					local v_u_1109 = v_u_1080[p1108]
					local v_u_1110 = v_u_1074.gear[v_u_1109]
					local v1111 = v_u_1110.level
					local v1112 = v_u_1.GearCap(v_u_1110)
					local v1113 = v_u_1.Grade(v_u_1110.q)
					local v1114 = v_u_1110.q * 100
					local v_u_1115 = "+" .. v1111 .. " / CAP +" .. v1112 .. " / " .. v1113 .. " " .. math.floor(v1114) .. "%"
					local v1116 = v_u_1011.Button
					local v1117 = v_u_1089
					local v1118 = "BreakCopy_" .. v_u_1109
					local v1119 = 6 + (p1108 - 1) % 2 * 425
					local v1120 = (p1108 - 1) / 2
					local _, v1123 = v1116(v1117, v1118, "", v1119, math.floor(v1120) * 117 + 5, 414, 108, function()
						-- upvalues: (ref) p_u_1071, (ref) p_u_1072, (ref) p_u_1073, (ref) v_u_1077, (copy) v_u_1115, (ref) v_u_1076, (copy) v_u_1109, (copy) v_u_1110, (ref) v_u_1
						local function v1121() -- name: cancel
							-- upvalues: (ref) p_u_1071, (ref) p_u_1072, (ref) p_u_1073
							p_u_1071:LimitBreakGear(p_u_1072, p_u_1073)
						end
						p_u_1071:Confirm("DELETE " .. v_u_1077.name .. " " .. v_u_1115 .. "?\nRAISE CAP TO +" .. v_u_1076 + 1 .. ". THIS CANNOT BE UNDONE.", function()
							-- upvalues: (ref) p_u_1071, (ref) p_u_1072, (ref) v_u_1109, (ref) v_u_1076, (ref) v_u_1110, (ref) v_u_1, (ref) p_u_1073
							p_u_1071:Request("LimitBreakGear", {
								["uid"] = nil,
								["copy"] = nil,
								["confirm"] = true,
								["cap"] = nil,
								["copyLevel"] = nil,
								["copyCap"] = nil,
								["quality"] = nil,
								["uid"] = p_u_1072,
								["copy"] = v_u_1109,
								["cap"] = v_u_1076,
								["copyLevel"] = v_u_1110.level,
								["copyCap"] = v_u_1.GearCap(v_u_1110),
								["quality"] = v_u_1110.q
							}, p_u_1073, function(p1122)
								-- upvalues: (ref) p_u_1073, (ref) p_u_1071
								p_u_1073()
								p_u_1071:Toast(p1122, true)
							end)
						end, v1121, "USE ONE COPY")
					end, v_u_1078)
					v_u_3.GearArt(v1123, v_u_1077, 4, 4, 84, v_u_1110)
					v_u_1011.Text(v1123, "CopySummary", v_u_1115, 97, 1, 294, 35, 17, v_u_6.gold)
					v_u_1011.Text(v1123, "CopyStats", v_u_3.Stats(v_u_3.EquippedStats(v_u_1110)), 97, 36, 294, 52, 15, v_u_6.silver)
				end)
				v_u_1011.Text(v1079, "BreakHint", "MAX CAP +10    /    SPEND GEMS TO UPGRADE AFTER BREAKING THE LIMIT", 18, 520, 884, 46, 16, v_u_6.cyan, v_u_1012)
			end
		else
			return p_u_1073()
		end
	end
	function p114.GearIndex(p_u_1124, p1125) -- name: GearIndex
		-- upvalues: (copy) v_u_1011, (ref) v_u_1, (ref) v_u_3, (ref) v_u_6, (copy) v_u_1012, (copy) v_u_1013, (ref) v_u_4
		local v1126 = v_u_1011.Page(p_u_1124, "GEAR INDEX", 1060, 658, p1125 or function()
			-- upvalues: (copy) p_u_1124
			p_u_1124:Gear()
		end)
		p_u_1124.modalPage = "gear_index"
		local v1127 = p_u_1124.p
		local v_u_1128 = {}
		local v_u_1129 = {}
		for _, v1130 in ipairs({ v1127.gear, v1127.gearStorage or {} }) do
			for _, v1131 in pairs(v1130) do
				v_u_1128[v1131.def] = (v_u_1128[v1131.def] or 0) + 1
			end
		end
		local v_u_1132 = 0
		for v1133, v1134 in pairs(v_u_1.GearById) do
			if v_u_1128[v1133] then
				v_u_1132 = v_u_1132 + 1
			end
			table.insert(v_u_1129, v1134)
		end
		table.sort(v_u_1129, function(p1135, p1136)
			-- upvalues: (ref) v_u_1
			if p1135.r == p1136.r then
				if v_u_1.GearOrder(p1135) == v_u_1.GearOrder(p1136) then
					if p1135.name == p1136.name then
						return p1135.id < p1136.id
					else
						return p1135.name < p1136.name
					end
				else
					return v_u_1.GearOrder(p1135) > v_u_1.GearOrder(p1136)
				end
			else
				return p1135.r > p1136.r
			end
		end)
		local v_u_1137 = v_u_3.Input(v1126, "", 22, 52, 368, 54)
		v_u_1137.Name = "GearIndexSearch"
		local v_u_1138 = v_u_1011.Text(v_u_1137, "CatalogHint", "SEARCH ITEMS...", 6, 0, 338, 38, 16, v_u_6.muted, v_u_1012)
		local function v1141() -- name: updateHint
			-- upvalues: (copy) v_u_1138, (copy) v_u_1137
			local v1139 = v_u_1138
			local v1140
			if v_u_1137.Text == "" then
				v1140 = not v_u_1137:IsFocused()
			else
				v1140 = false
			end
			v1139.Visible = v1140
		end
		v_u_1137.Focused:Connect(v1141)
		v_u_1137.FocusLost:Connect(v1141)
		v_u_1137:GetPropertyChangedSignal("Text"):Connect(v1141)
		local v_u_1142 = false
		local v_u_1143 = "ALL"
		local v_u_1144 = {}
		local v_u_1145 = {}
		local v_u_1146 = nil
		local v_u_1147 = 0
		local v_u_1148 = v_u_3.Scroll(v1126, 22, 181, 554, 452, 452)
		v_u_1148.Name = "CatalogGrid"
		local v_u_1149 = v_u_1011.Panel(v1126, "CatalogDetails", 592, 179, 446, 457, v_u_6.line)
		local function v_u_1195(p_u_1150) -- name: selectGear
			-- upvalues: (ref) v_u_1146, (copy) v_u_1145, (ref) v_u_3, (copy) v_u_1149, (ref) v_u_1011, (ref) v_u_6, (ref) v_u_1012, (ref) v_u_1, (copy) v_u_1128, (ref) v_u_1013, (ref) v_u_1147, (copy) v_u_1195, (copy) p_u_1124
			if v_u_1146 and v_u_1145[v_u_1146.id] then
				v_u_3.GearSelection(v_u_1145[v_u_1146.id], false)
			end
			v_u_1146 = p_u_1150
			local v1151 = v_u_1149
			for _, v1152 in ipairs(v1151:GetChildren()) do
				v1152:Destroy()
			end
			if p_u_1150 then
				if v_u_1145[p_u_1150.id] then
					v_u_3.GearSelection(v_u_1145[p_u_1150.id], true)
				end
				v_u_1149:SetAttribute("GearId", p_u_1150.id)
				local v1153 = v_u_1.GearTier(p_u_1150)
				local v1154 = Color3.fromHex(v1153.color)
				v_u_3.GearArt(v_u_1149, p_u_1150, 8, 6, 94)
				v_u_1011.Text(v_u_1149, "GearName", v_u_3.DivineView.gear(p_u_1150), 112, 3, 310, 42, 22, v1154)
				v_u_1011.Text(v_u_1149, "GearTier", v1153.name, 112, 45, 164, 34, 17, v1154)
				v_u_1011.Text(v_u_1149, "OwnedCopies", v_u_1128[p_u_1150.id] and ("OWNED x" .. v_u_1128[p_u_1150.id] or "NOT OWNED") or "NOT OWNED", 269, 45, 148, 34, 16, v_u_1128[p_u_1150.id] and v_u_6.green or v_u_6.muted, v_u_1013)
				v_u_1011.Text(v_u_1149, "Source", v_u_1.GearSource(p_u_1150), 10, 103, 412, 40, 17, v_u_6.cyan, v_u_1012)
				for v1155, v_u_1156 in ipairs({ 0, 5, 10 }) do
					v_u_1011.Button(v_u_1149, "Preview_" .. v_u_1156, "+" .. v_u_1156, 10 + (v1155 - 1) * 139, 149, 131, 44, function()
						-- upvalues: (ref) v_u_1147, (copy) v_u_1156, (ref) v_u_1195, (copy) p_u_1150
						v_u_1147 = v_u_1156
						v_u_1195(p_u_1150)
					end, v_u_1156 == v_u_1147 and v_u_6.gold or v_u_6.line, 19)
				end
				local v1157 = v_u_3.Scroll(v_u_1149, 9, 202, 414, 229, 229)
				v1157.Name = "CatalogStats"
				local v1158 = 0
				local v1159 = {
					["def"] = p_u_1150.id,
					["level"] = v_u_1147
				}
				for _, v1160 in ipairs({
					"hp",
					"atk",
					"spd",
					"crit",
					"en",
					"sp",
					"dr",
					"ls",
					"dodge"
				}) do
					local v1161 = (p_u_1150.rollStats or p_u_1150.stats)[v1160]
					if not v1161 then
						continue
					end
					local v1162 = ({
						["spd"] = "SPEED",
						["dr"] = "DEFENSE",
						["ls"] = "LIFESTEAL",
						["sp"] = "SPECIAL",
						["en"] = "ENERGY"
					})[v1160] or v1160:upper()
					v_u_3.StatIcon(v1157, v1160 == "spd" and "INTERVAL" or v1162, 2, v1158, 26)
					v_u_1011.Text(v1157, "Stat_" .. v1160, v1162, 36, v1158, 148, 29, 16, v_u_6.silver)
					local v1163 = v_u_1011.Text
					local v1164 = "Range_" .. v1160
					local v1165 = v1161[1]
					local v1166 = v_u_1.GearStatValue(v1159, v1160, v1165, v_u_1147)
					local v1167
					if v1160 == "hp" or v1160 == "atk" then
						local v1168 = math.round(v1166)
						v1167 = tostring(v1168)
					else
						v1167 = string.format("%.1f%%", 100 * v1166)
					end
					local v1169 = " - "
					local v1170 = v1161[2]
					local v1171 = v_u_1.GearStatValue(v1159, v1160, v1170, v_u_1147)
					local v1172
					if v1160 == "hp" or v1160 == "atk" then
						local v1173 = math.round(v1171)
						v1172 = tostring(v1173)
					else
						v1172 = string.format("%.1f%%", 100 * v1171)
					end
					v1163(v1157, v1164, v1167 .. v1169 .. v1172, 184, v1158, 218, 29, 18, v_u_6.green, v_u_1013)
					v1158 = v1158 + 33
				end
				local v1174 = p_u_1124.gui:GetAttribute("ThaiText")
				local v1175 = v_u_1.GearPassiveText(p_u_1150, v1174)
				if v1174 then
					v1175 = require(script.Parent.UD1Locale).stats(v1175) or v1175
				end
				local v1176 = v1174 and "\224\184\170\224\184\129\224\184\180\224\184\165\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\184\167" or "PASSIVE"
				local v1177 = p_u_1150.passive and v1176 .. " / " .. (v1174 and p_u_1150.passiveTH or p_u_1150.passive) or (v1175 and v1176 and v1176 or (v1174 and "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\170\224\184\129\224\184\180\224\184\165\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\184\167" or "NO PASSIVE"))
				local v1178 = v_u_6.gold
				v_u_1011.Text(v1157, "Passive", v1177, 4, v1158, 398, 31, 17, v1178)
				v1158 = v1158 + 35
				if v1175 then
					local v1179 = (utf8.len(v1175) or #v1175) / 31
					local v1180 = math.ceil(v1179) * 23
					local v1181 = math.max(58, v1180)
					local v1182 = v_u_6.silver
					v_u_1011.Text(v1157, "Effect", v1175, 4, v1158, 398, v1181, 16, v1182)
					v1158 = v1158 + (v1181 + 4)
				end
				if p_u_1150.ability then
					local v1183 = (v1174 and "\224\184\170\224\184\129\224\184\180\224\184\165\224\185\131\224\184\138\224\185\137\224\184\135\224\184\178\224\184\153 / " or "ACTIVE / ") .. (v1174 and (p_u_1150.abilityTH or require(script.Parent.UD1Locale).th(p_u_1150.ability)) or p_u_1150.ability)
					local v1184 = v_u_6.pink
					v_u_1011.Text(v1157, "Active", v1183, 4, v1158, 398, 31, 17, v1184)
					v1158 = v1158 + 35
					local v1185 = v_u_1.GearActiveText(p_u_1150, v1174)
					if v1174 then
						v1185 = require(script.Parent.UD1Locale).stats(v1185) or v1185
					end
					local v1186 = v1185 .. (v1174 and "  \224\184\158\224\184\163\224\185\137\224\184\173\224\184\161\224\185\131\224\184\138\224\185\137\224\185\131\224\184\153 " .. p_u_1150.first .. " \224\184\167\224\184\180 \224\184\158\224\184\177\224\184\129 " .. p_u_1150.cd .. " \224\184\167\224\184\180" or "  Ready " .. p_u_1150.first .. "s, cooldown " .. p_u_1150.cd .. "s.")
					local v1187 = v_u_6.silver
					v_u_1011.Text(v1157, "Skill", v1186, 4, v1158, 398, 81, 16, v1187)
					v1158 = v1158 + 85
				end
				if p_u_1150.set then
					local v1188 = p_u_1150.set == "night" and "+15% ATK / +3% LIFESTEAL" or "+8% HP / +5% SPECIAL"
					local v1189 = v_u_6.cyan
					v_u_1011.Text(v1157, "Set", v1188, 4, v1158, 398, 38, 17, v1189)
					v1158 = v1158 + 42
				end
				local v1190 = v_u_1.CraftPrice(p_u_1150)
				if v1190 then
					local v1191 = "CRAFT / " .. v1190 .. " RIFT FRAGMENTS"
					local v1192 = v_u_6.gold
					v_u_1011.Text(v1157, "Craft", v1191, 4, v1158, 398, 36, 17, v1192)
					v1158 = v1158 + 40
				end
				local v1193 = UDim2.fromOffset
				local v1194 = v1158 + 6
				v1157.CanvasSize = v1193(0, (math.max(229, v1194)))
			else
				v_u_1011.Text(v_u_1149, "Empty", "NO MATCHING GEAR", 10, 173, 410, 64, 21, v_u_6.muted, v_u_1012)
			end
		end
		local v_u_1196 = v_u_1011.Text(v1126, "CatalogCount", "", 622, 50, 413, 54, 18, v_u_6.cyan, v_u_1013)
		local v1197 = v_u_1148.Size.Y.Offset / 144
		local v_u_1198 = math.ceil(v1197) + 1
		local v_u_1199 = {}
		local v_u_1200 = {}
		local v_u_1201 = Instance.new("Frame")
		v_u_1148.Destroying:Once(function()
			-- upvalues: (copy) v_u_1201
			v_u_1201:Destroy()
		end)
		local v_u_1202 = 0
		local v_u_1203 = nil
		local function v_u_1218(p1204, p1205, p1206) -- name: bind
			-- upvalues: (copy) v_u_1199, (copy) v_u_1145, (ref) v_u_1, (ref) v_u_1011, (copy) v_u_1148, (copy) p_u_1124, (ref) v_u_1146, (copy) v_u_1195, (ref) v_u_1012, (ref) v_u_6, (ref) v_u_1013, (ref) v_u_3, (copy) v_u_1201, (copy) v_u_1128
			local v1207 = v_u_1199[p1204]
			if not v1207 or (v1207.d ~= p1206 or v1207.index ~= p1205) then
				if v1207 then
					if v1207.d and v_u_1145[v1207.d.id] == v1207.face then
						v_u_1145[v1207.d.id] = nil
					end
					v1207.epoch = v1207.epoch + 1
					if not p1206 then
						v1207.d = nil
						v1207.index = nil
						v1207.shell.Visible = false
						v1207.shell.Name = "Unused"
						v1207.hit.Name = "Inactive"
						return
					end
				elseif not p1206 then
					return
				end
				local v1208 = "Catalog_" .. p1206.id
				local v1209 = 5 + (p1205 - 1) % 4 * 136
				local v1210 = (p1205 - 1) / 4
				local v1211 = math.floor(v1210) * 144 + 5
				if not v1207 then
					local v_u_1212 = {
						["epoch"] = 1
					}
					local v1213 = Color3.fromHex(v_u_1.GearTier(p1206).color)
					local v1215, v1216 = v_u_1011.Button(v_u_1148, v1208, "", v1209, v1211, 126, 134, function()
						-- upvalues: (ref) v_u_1212, (ref) p_u_1124, (ref) v_u_1148, (ref) v_u_1146, (ref) v_u_1195
						if not (v_u_1212.d and (v_u_1212.shell.Visible and (p_u_1124.overlay and v_u_1148:IsDescendantOf(p_u_1124.overlay)))) then
							return
						end
						if v_u_1212.down then
							if v_u_1212.down == v_u_1212.d and v_u_1212.downEpoch == v_u_1212.epoch then
								local v1214 = v_u_1148.CanvasPosition.Y - v_u_1212.y
								if math.abs(v1214) > 6 then
									v_u_1212.down = nil
								else
									v_u_1212.down = nil
									if v_u_1146 ~= v_u_1212.d then
										v_u_1195(v_u_1212.d)
									end
								end
							else
								v_u_1212.down = nil
								return
							end
						else
							v_u_1212.down = nil
							if v_u_1146 ~= v_u_1212.d then
								v_u_1195(v_u_1212.d)
							end
							return
						end
					end, v1213)
					v_u_1212.hit = v1215
					v_u_1212.face = v1216
					v_u_1212.shell = v1216.Parent.Parent.Parent
					v1215.InputBegan:Connect(function(p1217)
						-- upvalues: (ref) v_u_1212, (ref) v_u_1148
						if p1217.UserInputType == Enum.UserInputType.Touch or p1217.UserInputType == Enum.UserInputType.MouseButton1 then
							v_u_1212.down = v_u_1212.d
							v_u_1212.downEpoch = v_u_1212.epoch
							v_u_1212.y = v_u_1148.CanvasPosition.Y
						end
					end)
					v_u_1212.title = v_u_1011.Text(v1216, "Name", "", 1, 83, 108, 36, 14, v1213, v_u_1012)
					v_u_1212.count = v_u_1011.Text(v1216, "Copies", "", 59, 0, 50, 24, 16, v_u_6.green, v_u_1013)
					v_u_1212.count.ZIndex = v1216.ZIndex + 7
					v_u_1199[p1204] = v_u_1212
					v1207 = v_u_1212
				end
				v1207.d = p1206
				v1207.index = p1205
				v1207.hit.Name = v1208
				v1207.shell.Name = v1208
				v1207.shell.Position = UDim2.fromOffset(v1209, v1211 + 4)
				v_u_1145[p1206.id] = v1207.face
				v_u_3.CatalogArt(v1207, p1206, v_u_1201)
				v1207.title.Text = v_u_3.DivineView.gear(p1206)
				v1207.count.Text = v_u_1128[p1206.id] and ("x" .. v_u_1128[p1206.id] or "") or ""
				v1207.count.Visible = v_u_1128[p1206.id] ~= nil
				v_u_3.GearSelection(v1207.face, p1206 == v_u_1146)
				v1207.shell.Visible = true
			end
		end
		local function v_u_1232(p1219) -- name: draw
			-- upvalues: (copy) p_u_1124, (copy) v_u_1148, (ref) v_u_1203, (copy) v_u_1198, (copy) v_u_1218, (ref) v_u_1200
			local v1220 = p_u_1124.overlay and v_u_1148.Parent
			if v1220 then
				v1220 = v_u_1148:IsDescendantOf(p_u_1124.overlay)
			end
			if v1220 then
				local v1221 = v_u_1148.AbsoluteCanvasSize.Y
				local v1222 = v_u_1148.CanvasSize.Y.Offset
				local v1223 = v1221 / math.max(1, v1222)
				local v1224 = v1223 <= 0 and 1 or v1223
				local v1225 = v_u_1148.CanvasPosition.Y / v1224 / 144
				local v1226 = math.floor(v1225)
				local v1227 = math.max(0, v1226)
				if v_u_1203 ~= v1227 then
					for v1228 = v1227, v1227 + (p1219 or v_u_1198) - 1 do
						local v1229 = v1228 % v_u_1198 * 4
						for v1230 = 1, 4 do
							local v1231 = v1228 * 4 + v1230
							v_u_1218(v1229 + v1230, v1231, v_u_1200[v1231])
						end
					end
					if not p1219 or v_u_1198 <= p1219 then
						v_u_1203 = v1227
					end
				end
			else
				return
			end
		end
		local function v1233() -- name: viewportChanged
			-- upvalues: (ref) v_u_1203, (copy) v_u_1148, (copy) v_u_1232
			if v_u_1203 ~= nil or v_u_1148.CanvasPosition.Y >= 1 then
				v_u_1232()
			end
		end
		v_u_1148:GetPropertyChangedSignal("CanvasPosition"):Connect(v1233)
		v_u_1148:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(v1233)
		local function v_u_1247() -- name: render
			-- upvalues: (copy) v_u_1129, (ref) v_u_1, (ref) v_u_1143, (ref) v_u_1142, (copy) v_u_1128, (copy) v_u_1137, (ref) v_u_4, (ref) v_u_3, (copy) v_u_1196, (ref) v_u_1132, (copy) v_u_1144, (ref) v_u_6, (ref) v_u_1146, (copy) v_u_1149, (ref) v_u_1202, (ref) v_u_1200, (ref) v_u_1203, (copy) v_u_1148, (copy) v_u_1199, (copy) v_u_1232, (copy) v_u_1198, (copy) p_u_1124, (copy) v_u_1195
			local v1234 = {}
			for _, v1235 in ipairs(v_u_1129) do
				local v1236 = v_u_1.GearTier(v1235).name
				if v_u_1143 ~= "ALL" and v_u_1143 ~= v1236 or (v_u_1142 and not v_u_1128[v1235.id] or v_u_1137.Text ~= "" and not v_u_4.Matches(v_u_3.DivineView.gear(v1235), v_u_1137.Text, v_u_1.GearSource(v1235) .. " " .. v1236 .. " " .. (v1235.passive or "") .. " " .. (v1235.ability or "") .. " " .. (v1235.passiveTH or "") .. " " .. (v1235.abilityTH or "") .. " " .. require(script.Parent.UD1Locale).th(v_u_3.DivineView.gear(v1235)))) then
					continue
				end
				table.insert(v1234, v1235)
			end
			v_u_1196.Text = "FOUND " .. #v1234 .. " / OWNED " .. v_u_1132 .. " OF " .. #v_u_1129
			for v1237, v1238 in pairs(v_u_1144) do
				v_u_3.PaintButton(v1238, v1237 == v_u_1143 and v_u_6.gold or v_u_6.line)
			end
			local v1239 = v_u_1146
			v_u_1149:SetAttribute("GearId", nil)
			v_u_1202 = v_u_1202 + 1
			local v_u_1240 = v_u_1202
			v_u_1200 = v1234
			v_u_1203 = nil
			v_u_1146 = nil
			v_u_1148.CanvasPosition = Vector2.zero
			local v1241 = v_u_1148
			local v1242 = UDim2.fromOffset
			local v1243 = #v1234 / 4
			local v1244 = math.ceil(v1243) * 144 + 6
			v1241.CanvasSize = v1242(0, (math.max(452, v1244)))
			if #v_u_1199 > 0 then
				v_u_1232()
			else
				v_u_1232(1)
				task.spawn(function()
					-- upvalues: (ref) v_u_1198, (copy) v_u_1240, (ref) v_u_1202, (ref) v_u_1203, (ref) p_u_1124, (ref) v_u_1148, (ref) v_u_1232
					for v1245 = 2, v_u_1198 do
						task.wait()
						if v_u_1240 ~= v_u_1202 or v_u_1203 ~= nil then
							return
						end
						local v1246 = p_u_1124.overlay and v_u_1148.Parent
						if v1246 then
							v1246 = v_u_1148:IsDescendantOf(p_u_1124.overlay)
						end
						if not v1246 then
							return
						end
						v_u_1232(v1245)
					end
				end)
			end
			v_u_1195(table.find(v1234, v1239) and v1239 and v1239 or v1234[1])
		end
		local v_u_1249 = p_u_1124.gui:GetAttributeChangedSignal("ThaiText"):Connect(function()
			-- upvalues: (copy) p_u_1124, (copy) v_u_1148, (ref) v_u_1146, (copy) v_u_1195
			task.defer(function()
				-- upvalues: (ref) p_u_1124, (ref) v_u_1148, (ref) v_u_1146, (ref) v_u_1195
				local v1248 = p_u_1124.overlay and v_u_1148.Parent
				if v1248 then
					v1248 = v_u_1148:IsDescendantOf(p_u_1124.overlay)
				end
				if v1248 and v_u_1146 then
					v_u_1195(v_u_1146)
				end
			end)
		end)
		v1126.Destroying:Once(function()
			-- upvalues: (copy) v_u_1249
			v_u_1249:Disconnect()
		end)
		local v_u_1250 = nil
		v_u_1250 = v_u_1011.Button(v1126, "CatalogOwned", "ALL ITEMS", 402, 52, 207, 54, function()
			-- upvalues: (ref) v_u_1142, (ref) v_u_1250, (ref) v_u_3, (ref) v_u_6, (copy) v_u_1247
			v_u_1142 = not v_u_1142
			v_u_1250.Text = v_u_1142 and "OWNED ONLY" or "ALL ITEMS"
			v_u_3.PaintButton(v_u_1250, v_u_1142 and v_u_6.green or v_u_6.blue)
			v_u_1247()
		end, v_u_6.blue, 18)
		local v_u_1251 = v_u_1143
		for v1252, v_u_1253 in ipairs({
			"ALL",
			"COMMON",
			"UNCOMMON",
			"RARE",
			"EPIC",
			"LEGENDARY",
			"MYTHIC",
			"SECRET"
		}) do
			v_u_1144[v_u_1253] = v_u_1011.Button(v1126, "CatalogTab_" .. v_u_1253, v_u_1253, 22 + (v1252 - 1) * 127, 116, 120, 52, function()
				-- upvalues: (ref) v_u_1251, (copy) v_u_1253, (copy) v_u_1247
				if v_u_1251 ~= v_u_1253 then
					v_u_1251 = v_u_1253
					v_u_1247()
				end
			end, v_u_6.line, 16)
		end
		local v_u_1254 = 0
		v_u_1137:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (ref) v_u_1254, (copy) p_u_1124, (copy) v_u_1148, (copy) v_u_1247
			v_u_1254 = v_u_1254 + 1
			local v_u_1255 = v_u_1254
			task.delay(0.065, function()
				-- upvalues: (ref) v_u_1254, (copy) v_u_1255, (ref) p_u_1124, (ref) v_u_1148, (ref) v_u_1247
				if v_u_1254 == v_u_1255 and (p_u_1124.overlay and v_u_1148:IsDescendantOf(p_u_1124.overlay)) then
					v_u_1247()
				end
			end)
		end)
		v_u_1247()
	end
	function p114.GearDetail(p1256, p1257) -- name: GearDetail
		-- upvalues: (ref) v_u_2
		v_u_2.Open(p1256, "gear_" .. p1257)
		p1256.inspectTeamSlot = p1256.p.teamSlot
		p1256.selectedGear = p1257
		p1256.gearReturn = "inventory"
		p1256.gearFilter = 1
		p1256:Gear(nil, nil, p1257)
	end
	local v_u_1258 = require(script.Parent.Gear549)
	function p114.Gear(p1259, p1260, p1261, p1262, p1263) -- name: Gear
		-- upvalues: (copy) v_u_1258, (copy) v_u_1043, (ref) v_u_47
		return v_u_1258.open(p1259, p1260, p1261, p1262, p1263, v_u_1043, v_u_47)
	end
end
return v7
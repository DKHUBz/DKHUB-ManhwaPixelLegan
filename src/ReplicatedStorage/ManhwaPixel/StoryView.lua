-- Path : ReplicatedStorage.ManhwaPixel.StoryView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v5 = {}
local function v_u_10(p6, p7, p8) -- name: touch
	-- upvalues: (copy) v_u_2
	local v_u_9 = Instance.new("TextButton")
	v_u_9.Name = p7
	v_u_9.Text = ""
	v_u_9.BackgroundTransparency = 1
	v_u_9.Size = UDim2.fromScale(1, 1)
	v_u_9.ZIndex = p6.ZIndex + 6
	v_u_9.Parent = p6
	v_u_2.Actions[v_u_9] = p8
	v_u_9.Activated:Connect(p8)
	v_u_9.Destroying:Connect(function()
		-- upvalues: (ref) v_u_2, (copy) v_u_9
		v_u_2.Actions[v_u_9] = nil
	end)
end
local function v_u_23(p11) -- name: stats
	local v12 = {}
	for _, v13 in ipairs({
		"atk",
		"hp",
		"crit",
		"dr",
		"en",
		"spd",
		"sp",
		"ls"
	}) do
		local v14 = p11.stats[v13]
		if not v14 then
			continue
		end
		local v15 = string.upper(v13)
		local v16 = " "
		local v17 = v14[1]
		local v18
		if v13 == "atk" or v13 == "hp" then
			v18 = tostring(v17)
		else
			v18 = string.format("%.2f", v17 * 100):gsub("0+$", ""):gsub("%.$", "") .. "%"
		end
		local v19 = "-"
		local v20 = v14[2]
		local v21
		if v13 == "atk" or v13 == "hp" then
			v21 = tostring(v20)
		else
			v21 = string.format("%.2f", v20 * 100):gsub("0+$", ""):gsub("%.$", "") .. "%"
		end
		local v22 = v15 .. v16 .. v18 .. v19 .. v21
		table.insert(v12, v22)
	end
	return table.concat(v12, "    ")
end
function v5.Choose(p_u_24, p25, p_u_26, p_u_27, p_u_28, p_u_29, p_u_30, p_u_31, p_u_32) -- name: Choose
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4, (copy) v_u_23, (copy) v_u_10
	local v33 = p_u_24.gearDropRules or v_u_1.GearDropDefaults
	local v_u_34 = v_u_1.DropMultiplier(p_u_24.p)
	local v_u_35, _, v_u_36 = v_u_1.StoryAtlas.Preview(p_u_28, p_u_26, v33, v_u_34)
	local function v_u_37() -- name: back
		-- upvalues: (copy) p_u_24, (copy) p_u_26, (copy) p_u_27, (copy) p_u_28, (copy) p_u_32
		p_u_24:Story(p_u_26, p_u_27, p_u_28, p_u_32)
	end
	local function v_u_84(p38) -- name: inspect
		-- upvalues: (ref) v_u_1, (copy) p_u_24, (copy) p_u_28, (copy) v_u_37, (ref) v_u_2, (ref) v_u_4, (ref) v_u_23, (copy) v_u_36, (copy) p_u_26, (copy) v_u_34
		local v39 = v_u_1.GearById[p38.id]
		local v40 = p_u_24:ReferenceModal("MAP LOOT  /  " .. v_u_1.StoryCode(p_u_28), 820, 480, v_u_37)
		local v41 = Color3.fromHex(v_u_1.GearTier(v39).color)
		v_u_2.GearArt(v40, v39, 32, 65, 156)
		local v42 = v39.name
		local v43 = v_u_2.Text(v40, v42, 215, 62, 580, 42, 32, v41 or v_u_4.silver)
		v43.Name = "RelicName"
		v43.TextWrapped = true
		v43.TextScaled = true
		local v44 = Instance.new("UITextSizeConstraint")
		v44.MaxTextSize = 32
		v44.MinTextSize = 1
		v44.Parent = v43
		local v45 = v_u_1.GearTier(v39).name .. "  /  " .. v_u_1.GearSource(v39)
		local v46 = v_u_4.gold
		local v47 = v_u_2.Text(v40, v45, 215, 109, 574, 29, 18, v46 or v_u_4.silver)
		v47.Name = "RelicSource"
		v47.TextWrapped = true
		v47.TextScaled = true
		local v48 = Instance.new("UITextSizeConstraint")
		v48.MaxTextSize = 18
		v48.MinTextSize = 1
		v48.Parent = v47
		local v49 = v_u_23(v39)
		local v50 = v_u_2.Text(v40, v49, 215, 146, 575, 31, 19, v_u_4.silver)
		v50.Name = "RelicStats"
		v50.TextWrapped = true
		v50.TextScaled = true
		local v51 = Instance.new("UITextSizeConstraint")
		v51.MaxTextSize = 19
		v51.MinTextSize = 1
		v51.Parent = v50
		local v52 = v39.passive and ("PASSIVE  /  " .. v39.passive or "BASE STATS") or "BASE STATS"
		local v53 = v_u_4.cyan
		local v54 = v_u_2.Text(v40, v52, 215, 180, 574, 24, 17, v53 or v_u_4.silver)
		v54.Name = "RelicTrait"
		v54.TextWrapped = true
		v54.TextScaled = true
		local v55 = Instance.new("UITextSizeConstraint")
		v55.MaxTextSize = 17
		v55.MinTextSize = 1
		v55.Parent = v54
		if v39.ability then
			local v56 = "ACTIVE  /  " .. v39.ability
			local v57 = v_u_4.gold
			local v58 = v_u_2.Text(v40, v56, 215, 207, 574, 25, 17, v57 or v_u_4.silver)
			v58.Name = "RelicAbility"
			v58.TextWrapped = true
			v58.TextScaled = true
			local v59 = Instance.new("UITextSizeConstraint")
			v59.MaxTextSize = 17
			v59.MinTextSize = 1
			v59.Parent = v58
		end
		local v60 = v_u_1.GearPassiveText(v39) or "Equip this piece in either of the two gear slots."
		local v61 = v_u_2.Text(v40, v60, 30, 237, 760, 46, 18, v_u_4.silver)
		v61.Name = "TraitHelp"
		v61.TextWrapped = true
		v61.TextScaled = true
		local v62 = Instance.new("UITextSizeConstraint")
		v62.MaxTextSize = 18
		v62.MinTextSize = 1
		v62.Parent = v61
		local v63 = p38.chance
		local v64 = "AT LEAST ONE PER FULL CLEAR    " .. v_u_1.DropPercent(v63)
		local v65 = v_u_4.gold
		local v66 = v_u_2.Text(v40, v64, 30, 294, 760, 33, 22, v65 or v_u_4.silver)
		v66.Name = "RelicChance"
		v66.TextWrapped = true
		v66.TextScaled = true
		local v67 = Instance.new("UITextSizeConstraint")
		v67.MaxTextSize = 22
		v67.MinTextSize = 1
		v67.Parent = v66
		for v68, v69 in ipairs({ "normal", "elite", "boss" }) do
			local v70 = 30 + (v68 - 1) * 257
			local v71 = string.upper(v69) .. "  x" .. v_u_36[v69]
			local v72 = v_u_4.muted
			local v73 = v_u_2.Text(v40, v71, v70, 343, 240, 27, 18, v72 or v_u_4.silver)
			v73.Name = "DropRank"
			v73.TextWrapped = true
			v73.TextScaled = true
			local v74 = Instance.new("UITextSizeConstraint")
			v74.MaxTextSize = 18
			v74.MinTextSize = 1
			v74.Parent = v73
			local v75 = p38.rates[v69]
			local v76 = v_u_1.DropPercent(v75) .. " EACH"
			local v77 = p38.rates[v69] > 0 and v_u_4.green or v_u_4.muted
			local v78 = v_u_2.Text(v40, v76, v70, 378, 240, 32, 22, v77 or v_u_4.silver)
			v78.Name = "DropRate"
			v78.TextWrapped = true
			v78.TextScaled = true
			local v79 = Instance.new("UITextSizeConstraint")
			v79.MaxTextSize = 22
			v79.MinTextSize = 1
			v79.Parent = v78
		end
		local v80 = "Before auto sell  /  " .. v_u_1.Difficulties[p_u_26].name .. "  /  " .. v_u_34 .. "x drops included"
		local v81 = v_u_4.muted
		local v82 = v_u_2.Text(v40, v80, 30, 426, 760, 24, 17, v81 or v_u_4.silver)
		v82.Name = "RelicNotice"
		v82.TextWrapped = true
		v82.TextScaled = true
		local v83 = Instance.new("UITextSizeConstraint")
		v83.MaxTextSize = 17
		v83.MinTextSize = 1
		v83.Parent = v82
	end
	local v85 = v_u_1.Difficulties[p_u_26].name .. "  /  TAP LOOT"
	local v86 = v_u_4.gold
	local v87 = v_u_2.Text(p25, v85, 443, 3, 298, 27, 16, v86 or v_u_4.silver)
	v87.Name = "LootHeading"
	v87.TextWrapped = true
	v87.TextScaled = true
	local v88 = Instance.new("UITextSizeConstraint")
	v88.MaxTextSize = 16
	v88.MinTextSize = 1
	v88.Parent = v87
	local v89 = #v_u_35
	local v90 = #v_u_35 / 2
	local v91 = math.ceil(v90)
	local v92 = math.max(4, v91)
	local v93 = math.min(v89, v92)
	local v94 = math.max(1, v93)
	local v95 = #v_u_35 / v94
	local v96 = math.ceil(v95)
	local v97 = 288 / v94
	local v98 = math.floor(v97) - 4
	local v99 = math.min(64, v98)
	local v100 = (140 - v96 * (v99 + 4) + 4) / 2
	local v101 = math.floor(v100) + 30
	for v102, v_u_103 in ipairs(v_u_35) do
		local v104 = v_u_1.GearById[v_u_103.id]
		local v105 = (v102 - 1) / v94
		local v106 = math.floor(v105)
		local v107 = #v_u_35 - v106 * v94
		local v108 = (288 - math.min(v94, v107) * (v99 + 4) + 4) / 2
		local v109 = math.floor(v108) + 443 + (v102 - 1) % v94 * (v99 + 4)
		local v110 = v_u_2.GearArt(p25, v104, v109, v101 + v106 * (v99 + 4), v99)
		if v104.storyDiff then
			local v111 = v99 - 20
			local v112 = v99 - 4
			local v113 = math.min(29, v112)
			local v114 = v_u_4.gold
			local v115 = v_u_2.Text(v110, "EX", 2, v111, v113, 18, 15, v114 or v_u_4.silver)
			v115.Name = "Exclusive"
			v115.TextWrapped = true
			v115.TextScaled = true
			local v116 = Instance.new("UITextSizeConstraint")
			v116.MaxTextSize = 15
			v116.MinTextSize = 1
			v116.Parent = v115
			v115.ZIndex = v110.ZIndex + 5
		end
		v_u_10(v110, "StoryItem_" .. v104.id, function()
			-- upvalues: (copy) v_u_84, (copy) v_u_103
			v_u_84(v_u_103)
		end)
	end
	if #v_u_35 <= 4 then
		local v117 = #v_u_35 == 0 and "NO EQUIPMENT DROPS" or (v_u_36.elite > 0 and "TAP FOR DROP RATES" or (p_u_27 >= 14 and "ELITES AT STAGE 2" or "ELITES AT STAGE 3"))
		local v118 = v_u_4.muted
		local v119 = v_u_2.Text(p25, v117, 444, 131, 290, 23, 14, v118 or v_u_4.silver)
		v119.Name = "LootHint"
		v119.TextWrapped = true
		v119.TextScaled = true
		local v120 = Instance.new("UITextSizeConstraint")
		v120.MaxTextSize = 14
		v120.MinTextSize = 1
		v120.Parent = v119
	end
	local function v225() -- name: info
		-- upvalues: (copy) p_u_24, (ref) v_u_1, (copy) p_u_28, (copy) p_u_27, (copy) v_u_37, (copy) p_u_26, (copy) p_u_29, (copy) p_u_30, (ref) v_u_4, (ref) v_u_2, (copy) v_u_35, (copy) v_u_34, (copy) p_u_31, (ref) v_u_10, (copy) v_u_84
		local v121 = p_u_24:ReferenceModal("STAGE " .. v_u_1.StoryCode(p_u_28) .. " / " .. v_u_1.Chapters[p_u_27], 970, 600, v_u_37)
		local v122 = v_u_1.Difficulties[p_u_26].name .. "   /   3 WAVES   /   " .. (p_u_29 and "READY" or p_u_30)
		local v123 = v_u_4.gold
		local v124 = v_u_2.Text(v121, v122, 23, 47, 922, 30, 20, v123 or v_u_4.silver)
		v124.Name = "StageInformation"
		v124.TextWrapped = true
		v124.TextScaled = true
		local v125 = Instance.new("UITextSizeConstraint")
		v125.MaxTextSize = 20
		v125.MinTextSize = 1
		v125.Parent = v124
		local v126 = p_u_24.gui.AbsoluteSize.Y < 600
		local v127 = v_u_2.Scroll(v121, 20, 88, 932, 481, #v_u_35 * 86 + 435 + 45)
		v127.Name = "StageIntel"
		local v128 = v_u_4.silver
		local v129 = v_u_2.Text(v127, "KEEP ALL HUNTERS ALIVE FOR 3 STARS   /   15 STARS EARNS A PET EGG", 10, 2, 880, 24, 17, v128 or v_u_4.silver)
		v129.Name = "IntelHint"
		v129.TextWrapped = true
		v129.TextScaled = true
		local v130 = Instance.new("UITextSizeConstraint")
		v130.MaxTextSize = 17
		v130.MinTextSize = 1
		v130.Parent = v129
		local v131 = v_u_34
		local v132 = v_u_1.CrestDropChance
		local v133 = "PER ENEMY / " .. v131 .. "x GEAR   /   CREST TOKEN " .. v_u_1.DropPercent(v132) .. " SEPARATE ROLL"
		local v134 = v_u_4.green
		local v135 = v_u_2.Text(v127, v133, 10, 32, 896, 23, 17, v134 or v_u_4.silver)
		v135.Name = "RatesTitle"
		v135.TextWrapped = true
		v135.TextScaled = true
		local v136 = Instance.new("UITextSizeConstraint")
		v136.MaxTextSize = 17
		v136.MinTextSize = 1
		v136.Parent = v135
		local v137 = 67
		local v138 = require(script.Parent.StoryLocations)[p_u_27]
		if v138 and v138.beats then
			local v139 = (p_u_28 - 1) % 5 + 1
			local v140 = v138.beats[v139]
			local v141 = v_u_4.silver
			local v142 = v_u_2.Text(v127, v140, 12, v137, 878, 48, 20, v141 or v_u_4.silver)
			v142.Name = "StageStory"
			v142.TextWrapped = true
			v142.TextScaled = true
			local v143 = Instance.new("UITextSizeConstraint")
			v143.MaxTextSize = 20
			v143.MinTextSize = 1
			v143.Parent = v142
			local v144 = v137 + 50
			local v145 = v138.objectives[v139]
			local v146 = v_u_4.gold
			local v147 = v_u_2.Text(v127, v145, 12, v144, 878, 33, 19, v146 or v_u_4.silver)
			v147.Name = "Objective"
			v147.TextWrapped = true
			v147.TextScaled = true
			local v148 = Instance.new("UITextSizeConstraint")
			v148.MaxTextSize = 19
			v148.MinTextSize = 1
			v148.Parent = v147
			v137 = v144 + 40
			if p_u_31 > 0 and v139 == 5 then
				local v149 = v138.outro
				local v150 = v_u_4.cyan
				local v151 = v_u_2.Text(v127, v149, 12, v137, 878, 51, 19, v150 or v_u_4.silver)
				v151.Name = "Epilogue"
				v151.TextWrapped = true
				v151.TextScaled = true
				local v152 = Instance.new("UITextSizeConstraint")
				v152.MaxTextSize = 19
				v152.MinTextSize = 1
				v152.Parent = v151
				v137 = v137 + 57
			end
		end
		for v153 = 1, 3 do
			local v154, v155, v156 = v_u_1.StoryLineup(p_u_28, v153)
			local v157 = v126 and (#v154 * 90 + 12 or 99) or 99
			local v158 = v_u_2.Frame(v127, "WavePreview_" .. v153, 6, v137, 897, v157, v_u_4.bg)
			local v159 = "WAVE " .. v153
			local v160 = v_u_4.gold
			local v161 = v_u_2.Text(v158, v159, 11, 13, 125, 26, 18, v160 or v_u_4.silver)
			v161.Name = "Wave"
			v161.TextWrapped = true
			v161.TextScaled = true
			local v162 = Instance.new("UITextSizeConstraint")
			v162.MaxTextSize = 18
			v162.MinTextSize = 1
			v162.Parent = v161
			local v163 = v155 and "BOSS" or (table.find(v156, "elite") and "ELITE" or "PATROL")
			local v164 = v_u_4.cyan
			local v165 = v_u_2.Text(v158, v163, 11, 51, 125, 24, 15, v164 or v_u_4.silver)
			v165.Name = "Type"
			v165.TextWrapped = true
			v165.TextScaled = true
			local v166 = Instance.new("UITextSizeConstraint")
			v166.MaxTextSize = 15
			v166.MinTextSize = 1
			v166.Parent = v165
			for v167, v168 in ipairs(v154) do
				local v169 = v126 and 142 or 132 + (v167 - 1) * 255
				local v170 = v_u_1.Enemies[v168]
				local v171 = v156[v167]
				local v172 = v171 == "boss" and v_u_4.red or (v171 == "elite" and v_u_4.gold or v_u_4.silver)
				local v173 = v_u_1.Statuses[v170.effect].name .. (v171 == "elite" and (v168 % 2 == 1 and " / HASTE" or " / GUARD") or "")
				if v126 then
					local v174 = (v167 - 1) * 90 + 6
					v_u_2.EnemyArt(v158, v168, v169, v174, 84, 84)
					local v175 = v170.name
					local v176 = v169 + 95
					local v177 = v174 + 7
					local v178 = v_u_2.Text(v158, v175, v176, v177, 358, 33, 21, v172 or v_u_4.silver)
					v178.Name = "Target"
					v178.TextWrapped = true
					v178.TextScaled = true
					local v179 = Instance.new("UITextSizeConstraint")
					v179.MaxTextSize = 21
					v179.MinTextSize = 1
					v179.Parent = v178
					local v180 = v170.special
					local v181 = v169 + 95
					local v182 = v174 + 43
					local v183 = v_u_4.cyan
					local v184 = v_u_2.Text(v158, v180, v181, v182, 358, 32, 20, v183 or v_u_4.silver)
					v184.Name = "Move"
					v184.TextWrapped = true
					v184.TextScaled = true
					local v185 = Instance.new("UITextSizeConstraint")
					v185.MaxTextSize = 20
					v185.MinTextSize = 1
					v185.Parent = v184
					local v186 = v169 + 473
					local v187 = v174 + 17
					local v188 = v_u_4.orange
					local v189 = v_u_2.Text(v158, v173, v186, v187, 269, 50, 19, v188 or v_u_4.silver)
					v189.Name = "Effect"
					v189.TextWrapped = true
					v189.TextScaled = true
					local v190 = Instance.new("UITextSizeConstraint")
					v190.MaxTextSize = 19
					v190.MinTextSize = 1
					v190.Parent = v189
				else
					v_u_2.EnemyArt(v158, v168, v169, 12, 70, 74)
					local v191 = v170.name
					local v192 = v169 + 74
					local v193 = v_u_2.Text(v158, v191, v192, 10, 173, 22, 14, v172 or v_u_4.silver)
					v193.Name = "Target"
					v193.TextWrapped = true
					v193.TextScaled = true
					local v194 = Instance.new("UITextSizeConstraint")
					v194.MaxTextSize = 14
					v194.MinTextSize = 1
					v194.Parent = v193
					local v195 = v170.special
					local v196 = v169 + 74
					local v197 = v_u_4.cyan
					local v198 = v_u_2.Text(v158, v195, v196, 38, 173, 20, 13, v197 or v_u_4.silver)
					v198.Name = "Move"
					v198.TextWrapped = true
					v198.TextScaled = true
					local v199 = Instance.new("UITextSizeConstraint")
					v199.MaxTextSize = 13
					v199.MinTextSize = 1
					v199.Parent = v198
					local v200 = v169 + 74
					local v201 = v_u_4.orange
					local v202 = v_u_2.Text(v158, v173, v200, 64, 173, 22, 13, v201 or v_u_4.silver)
					v202.Name = "Effect"
					v202.TextWrapped = true
					v202.TextScaled = true
					local v203 = Instance.new("UITextSizeConstraint")
					v203.MaxTextSize = 13
					v203.MinTextSize = 1
					v203.Parent = v202
				end
			end
			v137 = v137 + (v157 + 10)
		end
		local v204 = v_u_4.gold
		local v205 = v_u_2.Text(v127, "CHANCE PER ENEMY     /     NORMAL                 ELITE                  BOSS", 12, v137, 880, 27, 16, v204 or v_u_4.silver)
		v205.Name = "OddsHeading"
		v205.TextWrapped = true
		v205.TextScaled = true
		local v206 = Instance.new("UITextSizeConstraint")
		v206.MaxTextSize = 16
		v206.MinTextSize = 1
		v206.Parent = v205
		local v207 = v137 + 35
		for _, v_u_208 in ipairs(v_u_35) do
			local v209 = v_u_1.GearById[v_u_208.id]
			v_u_10(v_u_2.GearArt(v127, v209, 12, v207, 68), "Intel_" .. v209.id, function()
				-- upvalues: (ref) v_u_84, (copy) v_u_208
				v_u_84(v_u_208)
			end)
			local v210 = v209.name
			local v211 = v207 + 16
			local v212 = Color3.fromHex(v_u_1.GearTier(v209).color)
			local v213 = v_u_2.Text(v127, v210, 95, v211, 213, 33, 18, v212 or v_u_4.silver)
			v213.Name = "DropName"
			v213.TextWrapped = true
			v213.TextScaled = true
			local v214 = Instance.new("UITextSizeConstraint")
			v214.MaxTextSize = 18
			v214.MinTextSize = 1
			v214.Parent = v213
			for v215, v216 in ipairs({ "normal", "elite", "boss" }) do
				local v217 = "Odd_" .. v216
				local v218 = v_u_208.rates[v216]
				local v219 = v_u_1.DropPercent(v218)
				local v220 = 310 + (v215 - 1) * 198
				local v221 = v207 + 16
				local v222 = v_u_208.rates[v216] > 0 and v_u_4.silver or v_u_4.muted
				local v223 = v_u_2.Text(v127, v219, v220, v221, 184, 33, 17, v222 or v_u_4.silver)
				v223.Name = v217
				v223.TextWrapped = true
				v223.TextScaled = true
				local v224 = Instance.new("UITextSizeConstraint")
				v224.MaxTextSize = 17
				v224.MinTextSize = 1
				v224.Parent = v223
			end
			v207 = v207 + 86
		end
		v127.CanvasSize = UDim2.fromOffset(0, v207 + 12)
	end
	local v226 = v_u_2.Button(p25, "MORE INFO", 14, 121, 184, 46, v225, v_u_4.blue, "StoryStageMore")
	v226.TextScaled = true
	local v227 = Instance.new("UITextSizeConstraint")
	v227.MinTextSize = 1
	v227.MaxTextSize = 20
	v227.Parent = v226
	local v228 = v_u_1.StoryBonus(p_u_28, p_u_26, p_u_31 == 0, p_u_24.p)
	v_u_2.Icon(p25, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork["scroll_" .. v228.kind], 207, 122, 42)
	local v229 = v228.count > 0 and v228.label .. " XP x" .. v228.count or "XP SCROLL IN " .. v228.nextIn .. " WINS"
	local v230 = v_u_4.cyan
	local v231 = v_u_2.Text(p25, v229, 250, 121, 183, 45, 17, v230 or v_u_4.silver)
	v231.Name = "ScrollReward"
	v231.TextWrapped = true
	v231.TextScaled = true
	local v232 = Instance.new("UITextSizeConstraint")
	v232.MaxTextSize = 17
	v232.MinTextSize = 1
	v232.Parent = v231
end
function v5.Results(p_u_233, p234, p235, p236) -- name: Results
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4, (copy) v_u_23, (copy) v_u_10, (copy) v_u_3
	local v237 = p235.storyLoot or {}
	local v238 = p235.modeLoot or {}
	local v239 = 0
	local v240 = 0
	local v241 = p236 and 258 or 249
	for _, v242 in ipairs(v237) do
		if not v242.salvage then
			continue
		end
		v239 = v239 + v242.salvage
		local v243 = v_u_1.GearById[v242.gearDef]
		if v242.saleReason ~= "AUTO FILTER" or not v243 then
			continue
		end
		v240 = v240 + v243.r * 5
	end
	local v244 = "+" .. v_u_2.Integer((p235.gems or 0) + (v238.gems or 0) + v239) .. " GEMS   +" .. v_u_2.Integer((p235.ore or 0) + (v238.ore or 0) + v240) .. " ORE"
	local v245 = (p235.egg or 0) + (v238.eggs or 0)
	if p235.scrollIn then
		v244 = v244 .. "   XP SCROLL IN " .. p235.scrollIn .. " WIN" .. (p235.scrollIn == 1 and "" or "S")
	end
	local v246 = v244 .. (p235.scroll and ("   " .. p235.scroll.label .. " XP x" .. p235.scroll.count or "") or "") .. (v245 > 0 and "   PET EGG x" .. v245 or "")
	if (p235.crestDrops or 0) > 0 then
		v246 = v246 .. "   CREST TOKEN x" .. p235.crestDrops
	end
	local v247 = v_u_4.cyan
	local v248 = v_u_2.Text(p234, v246, 30, p236 and 222 or 211, 1010, 30, 20, v247 or v_u_4.silver)
	v248.Name = "StoryResultLoot"
	v248.TextWrapped = true
	v248.TextScaled = true
	local v249 = Instance.new("UITextSizeConstraint")
	v249.MaxTextSize = 20
	v249.MinTextSize = 1
	v249.Parent = v248
	v248.TextXAlignment = Enum.TextXAlignment.Center
	if #v237 == 0 then
		local v250 = v241 + 24
		local v251 = v_u_4.muted
		local v252 = v_u_2.Text(p234, "NO GEAR DROPPED THIS RUN", 20, v250, 1030, 30, 16, v251 or v_u_4.silver)
		v252.Name = "NoDrops"
		v252.TextWrapped = true
		v252.TextScaled = true
		local v253 = Instance.new("UITextSizeConstraint")
		v253.MaxTextSize = 16
		v253.MinTextSize = 1
		v253.Parent = v252
		v252.TextXAlignment = Enum.TextXAlignment.Center
	else
		for v254, v_u_255 in ipairs(v237) do
			local v_u_256 = v_u_1.GearById[v_u_255.gearDef]
			local v257 = 535 - #v237 * 52 + (v254 - 1) * 104
			local v_u_258 = v_u_2.GearArt(p234, v_u_256, v257, v241, 84)
			v_u_258.Name = "StageLoot_" .. v254
			local v259 = v_u_255.gearGrade
			local v260 = v_u_4.gold
			local v261 = v_u_2.Text(v_u_258, v259, 52, 1, 30, 25, 20, v260 or v_u_4.silver)
			v261.Name = "Grade"
			v261.TextWrapped = true
			v261.TextScaled = true
			local v262 = Instance.new("UITextSizeConstraint")
			v262.MaxTextSize = 20
			v262.MinTextSize = 1
			v262.Parent = v261
			v261.ZIndex = v_u_258.ZIndex + 5
			local v_u_263
			if v_u_255.salvage then
				v_u_263 = "SOLD"
			elseif v_u_255.stored then
				v_u_263 = "STORED"
			else
				local v264 = v_u_255.quality or 0
				v_u_263 = tostring(v264) .. "%"
			end
			local v265 = v_u_255.salvage and v_u_4.gold or v_u_4.green
			local v266 = v_u_2.Text(v_u_258, v_u_263, 0, 82, 84, 20, 15, v265 or v_u_4.silver)
			v266.Name = "Quality"
			v266.TextWrapped = true
			v266.TextScaled = true
			local v267 = Instance.new("UITextSizeConstraint")
			v267.MaxTextSize = 15
			v267.MinTextSize = 1
			v267.Parent = v266
			v266.TextXAlignment = Enum.TextXAlignment.Center
			local function v286() -- name: inspect
				-- upvalues: (copy) v_u_255, (copy) p_u_233, (ref) v_u_2, (copy) v_u_256, (ref) v_u_1, (ref) v_u_4, (copy) v_u_263, (ref) v_u_23
				if v_u_255.gear then
					require(script.Parent.LootNotices).Open(p_u_233, "gear_" .. v_u_255.gear)
				end
				local v268 = p_u_233:ReferenceModal("DROP DETAILS", 718, 314, function()
					-- upvalues: (ref) p_u_233
					p_u_233:BattleResult()
				end)
				v_u_2.GearArt(v268, v_u_256, 30, 71, 138)
				local v269 = v_u_256.name
				local v270 = Color3.fromHex(v_u_1.GearTier(v_u_256).color)
				local v271 = v_u_2.Text(v268, v269, 191, 76, 500, 33, 24, v270 or v_u_4.silver)
				v271.Name = "LootName"
				v271.TextWrapped = true
				v271.TextScaled = true
				local v272 = Instance.new("UITextSizeConstraint")
				v272.MaxTextSize = 24
				v272.MinTextSize = 1
				v272.Parent = v271
				local v273 = v_u_1.GearTier(v_u_256).name .. " / " .. v_u_255.gearGrade .. " / " .. v_u_263
				local v274 = v_u_4.gold
				local v275 = v_u_2.Text(v268, v273, 191, 120, 490, 31, 18, v274 or v_u_4.silver)
				v275.Name = "DropGrade"
				v275.TextWrapped = true
				v275.TextScaled = true
				local v276 = Instance.new("UITextSizeConstraint")
				v276.MaxTextSize = 18
				v276.MinTextSize = 1
				v276.Parent = v275
				local v277 = v_u_255.gear
				if v277 then
					v277 = p_u_233.p.gear[v_u_255.gear] or p_u_233.p.gearStorage[v_u_255.gear]
				end
				local v278 = v277 and v_u_2.Stats(v_u_2.EquippedStats(v277)) or v_u_23(v_u_256)
				local v279 = v_u_4.cyan
				local v280 = v_u_2.Text(v268, v278, 191, 167, 500, 35, 18, v279 or v_u_4.silver)
				v280.Name = "Roll"
				v280.TextWrapped = true
				v280.TextScaled = true
				local v281 = Instance.new("UITextSizeConstraint")
				v281.MaxTextSize = 18
				v281.MinTextSize = 1
				v281.Parent = v280
				local v282 = v_u_255.salvage and (v_u_255.saleReason == "BAG FULL" and "BAG FULL / +" .. v_u_255.salvage .. " GEMS" or "AUTO SOLD / +" .. v_u_255.salvage .. " GEMS / +" .. v_u_256.r * 5 .. " ORE") or (v_u_255.stored and "SENT TO GEAR STORAGE" or "SENT TO BAG")
				local v283 = v_u_4.green
				local v284 = v_u_2.Text(v268, v282, 28, 247, 662, 31, 19, v283 or v_u_4.silver)
				v284.Name = "Destination"
				v284.TextWrapped = true
				v284.TextScaled = true
				local v285 = Instance.new("UITextSizeConstraint")
				v285.MaxTextSize = 19
				v285.MinTextSize = 1
				v285.Parent = v284
			end
			v_u_10(v_u_258, "InspectReward_" .. v254, v286)
			v_u_258.Visible = false
			task.delay(0.04 * (v254 - 1), function()
				-- upvalues: (copy) v_u_258, (ref) v_u_3
				if v_u_258.Parent then
					v_u_258.Visible = true
					v_u_3.EnterArt(v_u_258, 0, 14)
				end
			end)
		end
	end
end
return v5
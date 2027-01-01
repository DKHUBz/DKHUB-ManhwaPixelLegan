-- Path : ReplicatedStorage.ManhwaPixel.ModeSelectView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local v_u_5 = {
	v_u_3.green,
	v_u_3.orange,
	v_u_3.purple,
	v_u_3.pink
}
local v_u_6 = {
	"OUTER GATE",
	"LOWER HALL",
	"CROSSROADS",
	"INNER SANCTUM",
	"BOSS CHAMBER"
}
function v4.Attach(p7) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5, (copy) v_u_6
	function p7.Story(p_u_8, p9, p10) -- name: Story
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_5, (ref) v_u_6
		local v11 = tonumber(p9) or 1
		local v12 = math.floor(v11)
		local v_u_13 = math.clamp(v12, 1, 4)
		local v14 = tonumber(p10) or 1
		local v15 = math.floor(v14)
		local v16 = #v_u_1.Chapters
		local v_u_17 = math.clamp(v15, 1, v16)
		local v18 = p_u_8:UseCompactLayout()
		local v19 = v_u_17 > 9 and 2 or 1
		local v20 = "STORY / W" .. v19 .. " / " .. v_u_17 .. " " .. v_u_1.Chapters[v_u_17]
		local v21, v22
		if v18 then
			local v23, v24
			v23, v21, v24 = p_u_8:MobileModal(v20)
			local v25 = (v24 - 40) / 3
			local v26 = v_u_3.blue
			local v30, _ = v_u_2.Button(v23, "< MAP", 12, 102, v25, 56, function()
				-- upvalues: (copy) p_u_8, (ref) v_u_13, (ref) v_u_17
				local v27 = p_u_8
				local v28 = v_u_13
				local v29 = v_u_17 - 1
				v27:Story(v28, (math.max(1, v29)))
			end, v26, "StoryPreviousMap")
			v30.TextSize = 18
			local v31 = v_u_1.Difficulties[v_u_13].name
			local v32 = 20 + v25
			local v33 = v_u_5[v_u_13]
			local v38, _ = v_u_2.Button(v23, v31, v32, 102, v25, 56, function()
				-- upvalues: (ref) v_u_13, (copy) p_u_8, (ref) v_u_17
				local v34 = v_u_13 % 4 + 1
				local v35 = p_u_8
				local v36
				if v34 == 4 then
					local v37 = v_u_17
					v36 = math.max(10, v37)
					if v36 then
						v35:Story(v34, v36)
					else
						v36 = v_u_17
						v35:Story(v34, v36)
					end
				else
					v36 = v_u_17
					v35:Story(v34, v36)
					return
				end
			end, v33, "StoryDifficulty")
			v38.TextSize = 18
			local v39 = 28 + v25 * 2
			local function v44()
				-- upvalues: (copy) p_u_8, (ref) v_u_13, (ref) v_u_1, (ref) v_u_17
				local v40 = p_u_8
				local v41 = v_u_13
				local v42 = #v_u_1.Chapters
				local v43 = v_u_17 + 1
				v40:Story(v41, (math.min(v42, v43)))
			end
			local v45 = v_u_3.blue
			local v46, _ = v_u_2.Button(v23, "MAP >", v39, 102, v25, 56, v44, v45, "StoryNextMap")
			v46.TextSize = 18
			v22 = v24 - 32
		else
			local v47 = p_u_8:Modal(v20)
			for v_u_48, v49 in ipairs(v_u_1.Difficulties) do
				local v50 = v49.name
				local v51 = 20 + (v_u_48 - 1) * 265
				local v52 = v_u_13 == v_u_48 and v_u_5[v_u_48] or v_u_3.line
				local v53 = "StoryDifficulty" .. v_u_48
				local v58, _ = v_u_2.Button(v47, v50, v51, 55, 250, 40, function()
					-- upvalues: (copy) p_u_8, (copy) v_u_48, (ref) v_u_17
					local v54 = p_u_8
					local v55 = v_u_48
					local v56
					if v_u_48 == 4 then
						local v57 = v_u_17
						v56 = math.max(10, v57)
						if v56 then
							v54:Story(v55, v56)
						else
							v56 = v_u_17
							v54:Story(v55, v56)
						end
					else
						v56 = v_u_17
						v54:Story(v55, v56)
						return
					end
				end, v52, v53)
				v58.TextSize = 18
			end
			local v59 = v_u_3.blue
			local v63, _ = v_u_2.Button(v47, "< MAP", 20, 108, 220, 42, function()
				-- upvalues: (copy) p_u_8, (ref) v_u_13, (ref) v_u_17
				local v60 = p_u_8
				local v61 = v_u_13
				local v62 = v_u_17 - 1
				v60:Story(v61, (math.max(1, v62)))
			end, v59, "StoryPreviousMap")
			v63.TextSize = 18
			local v64 = "MAP " .. v_u_17 .. " OF " .. #v_u_1.Chapters .. " / WORLD " .. v19
			local v65 = v_u_3.gold
			local v66 = Enum.TextXAlignment.Center
			v_u_2.Text(v47, v64, 257, 108, 558, 40, 22, v65, v66).TextSize = 22
			local function v71()
				-- upvalues: (copy) p_u_8, (ref) v_u_13, (ref) v_u_1, (ref) v_u_17
				local v67 = p_u_8
				local v68 = v_u_13
				local v69 = #v_u_1.Chapters
				local v70 = v_u_17 + 1
				v67:Story(v68, (math.min(v69, v70)))
			end
			local v72 = v_u_3.blue
			local v73, _ = v_u_2.Button(v47, "MAP >", 840, 108, 220, 42, v71, v72, "StoryNextMap")
			v73.TextSize = 18
			v21 = v_u_2.Scroll(v47, 20, 165, 1060, 365, 430)
			v22 = 1040
		end
		p_u_8.modalPage = "story"
		p_u_8.storySelectedDifficulty = v_u_13
		p_u_8.storySelectedChapter = v_u_17
		local v74 = "MAP STARS " .. v_u_1.StoryStars(p_u_8.p, v_u_13, v_u_17) .. " / 15 / THREE WAVES PER STAGE"
		local v75 = v22 - 10
		local v76 = v18 and 16 or 19
		local v77 = v_u_3.cyan
		v_u_2.Text(v21, v74, 3, 0, v75, 28, v76, v77, nil).TextSize = v76
		local v78 = v18 and (v22 >= 620 and 2 or 1) or 5
		local v79 = (v22 - 10 * (v78 - 1)) / v78
		local v80 = v18 and 116 or 248
		local v81 = v80 + 12
		for v82 = 1, 5 do
			local v_u_83 = (v_u_17 - 1) * 5 + v82
			local v84 = p_u_8.p.story[v_u_13 .. ":" .. v_u_83] or 0
			local v_u_85, v_u_86 = v_u_1.StoryAllowed(p_u_8.p, v_u_13, v_u_83)
			local v87 = v_u_1.StoryBonus(v_u_83, v_u_13, v84 == 0, p_u_8.p)
			local v88 = (v84 > 0 and "REPLAY +" or "FIRST +") .. v_u_1.StoryGemTotal(p_u_8.p, v_u_83, v_u_13, v87) .. " GEMS"
			local v89 = (v82 - 1) % v78 * (v79 + 10)
			local v90 = (v82 - 1) / v78
			local v91 = 36 + math.floor(v90) * v81
			local v92 = v_u_85 and (v82 == 5 and v_u_3.gold or v_u_3.cyan) or v_u_3.line
			local v93 = "StoryStage_" .. v_u_83
			local v94, v95 = v_u_2.Button(v21, "", v89, v91, v79, v80, function() -- name: enter
				-- upvalues: (copy) v_u_85, (copy) p_u_8, (copy) v_u_86, (copy) v_u_83, (ref) v_u_13
				if v_u_85 then
					p_u_8:StartBattle({
						["mode"] = "story",
						["stage"] = nil,
						["diff"] = nil,
						["stage"] = v_u_83,
						["diff"] = v_u_13
					})
				else
					p_u_8:Toast(v_u_86, true)
				end
			end, v92, v93)
			v94.TextSize = 18
			v95:SetAttribute("Stage", v_u_83)
			v95:SetAttribute("Unlocked", v_u_85)
			v95:SetAttribute("LockReason", v_u_86 or "")
			if v18 then
				v_u_2.Icon(v95, v_u_1.Assets.Icons, v82 == 5 and 0 or 7, 3, 10, 58)
				local v96 = v_u_1.StoryCode(v_u_83) .. " / " .. v_u_6[v82]
				local v97 = v79 - 94
				local v98 = v_u_3.silver
				v_u_2.Text(v95, v96, 70, 0, v97, 34, 16, v98, nil).TextSize = 16
				local v99 = v84 .. " / 3 STARS"
				local v100 = v79 - 94
				local v101 = v84 > 0 and v_u_3.gold or v_u_3.muted
				v_u_2.Text(v95, v99, 70, 34, v100, 22, 15, v101, nil).TextSize = 15
				local v102 = v79 - 94
				local v103 = v_u_3.cyan
				v_u_2.Text(v95, v88, 70, 56, v102, 22, 14, v103, nil).TextSize = 14
				local v104 = v_u_85 and (v84 > 0 and "REPLAY" or "PLAY") or "LOCKED"
				local v105 = v79 - 94
				local v106 = v_u_85 and v_u_3.green or v_u_3.muted
				v_u_2.Text(v95, v104, 70, 78, v105, 22, 17, v106, nil).TextSize = 17
			else
				v_u_2.Icon(v95, v_u_1.Assets.Icons, v82 == 5 and 0 or 7, (v79 - 112) / 2, 7, 112)
				local v107 = v_u_1.StoryCode(v_u_83)
				local v108 = v79 - 20
				local v109 = v_u_3.silver
				local v110 = Enum.TextXAlignment.Center
				v_u_2.Text(v95, v107, 4, 122, v108, 30, 24, v109, v110).TextSize = 24
				local v111 = v84 .. " / 3 STARS"
				local v112 = v79 - 20
				local v113 = v_u_3.gold
				local v114 = Enum.TextXAlignment.Center
				v_u_2.Text(v95, v111, 4, 154, v112, 26, 17, v113, v114).TextSize = 17
				local v115 = v79 - 20
				local v116 = v_u_3.cyan
				local v117 = Enum.TextXAlignment.Center
				v_u_2.Text(v95, v88, 4, 182, v115, 24, 15, v116, v117).TextSize = 15
				local v118 = v_u_85 and (v84 > 0 and "REPLAY" or "PLAY") or "LOCKED"
				local v119 = v79 - 20
				local v120 = v_u_85 and v_u_3.green or v_u_3.muted
				local v121 = Enum.TextXAlignment.Center
				v_u_2.Text(v95, v118, 4, 209, v119, 23, 18, v120, v121).TextSize = 18
			end
		end
		local v122 = 5 / v78
		local v123 = 36 + math.ceil(v122) * v81
		local v124 = "Keep every hunter alive for 3 stars. Earn all 15 map stars for a Pet Egg." .. (p_u_8.p.storyRewards[v_u_13 .. ":" .. v_u_17] and " MAP BONUS CLAIMED." or "")
		local v125 = v22 - 16
		local v126 = v_u_3.muted
		v_u_2.Text(v21, v124, 4, v123, v125, 74, 17, v126, nil).TextSize = 17
		v21.CanvasSize = UDim2.fromOffset(0, v123 + 88)
		function p_u_8.nativeReflow()
			-- upvalues: (copy) p_u_8, (ref) v_u_13, (ref) v_u_17
			p_u_8:Story(v_u_13, v_u_17)
		end
		v_u_1.WatchGemPreview(p_u_8, function()
			-- upvalues: (copy) p_u_8, (ref) v_u_13, (ref) v_u_17
			p_u_8:Story(v_u_13, v_u_17)
		end)
	end
	function p7.Raid(p_u_127, p_u_128) -- name: Raid
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_5
		local v129 = p_u_127:UseCompactLayout()
		if p_u_128 and (p_u_128 ~= "shadow" and p_u_128 ~= "regressor") then
			p_u_128 = nil
		end
		local v130 = p_u_128 and ("RAID / " .. v_u_1.Heroes[p_u_128].shortName or "RAIDS / AWAKENING MEDALS") or "RAIDS / AWAKENING MEDALS"
		local v131, v132
		if v129 then
			local v133, v134
			v133, v131, v134 = p_u_127:MobileModal(v130)
			local v135 = v134 - 24
			local v136 = v_u_3.blue
			local v137, _ = v_u_2.Button(v133, p_u_128 and "< RAIDS" or "< MODES", 12, 102, v135, 56, function()
				-- upvalues: (ref) p_u_128, (copy) p_u_127
				if p_u_128 then
					p_u_127:Raid()
				else
					p_u_127:Modes()
				end
			end, v136, "RaidBack")
			v137.TextSize = 18
			v132 = v134 - 32
		else
			local v138 = p_u_127:Modal(v130)
			local v139 = v_u_3.blue
			local v140, _ = v_u_2.Button(v138, p_u_128 and "< RAIDS" or "< MODES", 20, 54, 300, 44, function()
				-- upvalues: (ref) p_u_128, (copy) p_u_127
				if p_u_128 then
					p_u_127:Raid()
				else
					p_u_127:Modes()
				end
			end, v139, "RaidBack")
			v140.TextSize = 18
			v131 = v_u_2.Scroll(v138, 20, 111, 1060, 413, 450)
			v_u_1.WatchGemPreview(p_u_127, function()
				-- upvalues: (copy) p_u_127, (ref) p_u_128
				p_u_127:Raid(p_u_128)
			end)
			v132 = 1040
		end
		p_u_127.modalPage = "raid"
		if p_u_128 then
			local v141 = p_u_127.gearDropRules or v_u_1.GearDropDefaults
			local v142 = v129 and 1 or 3
			local v143 = (v132 - (v142 - 1) * 12) / v142
			local v144 = v_u_1.DropMultiplier(p_u_127.p)
			local v145 = p_u_127.gui:GetAttribute("ThaiText")
			local v146 = v129 and 134 or 279
			for v147, v_u_148 in ipairs(v_u_1.RaidDifficulties) do
				local v149 = (v147 - 1) % v142 * (v143 + 12)
				local v150 = (v147 - 1) / v142
				local v151 = math.floor(v150) * (v146 + 14)
				local v152 = v_u_5[v_u_148.id]
				local v153 = "RaidDifficulty_" .. v_u_148.id
				local v154, v155 = v_u_2.Button(v131, "", v149, v151, v143, v146, function()
					-- upvalues: (copy) p_u_127, (ref) p_u_128, (copy) v_u_148
					p_u_127:StartBattle({
						["mode"] = "raid",
						["raidHero"] = nil,
						["diff"] = nil,
						["raidHero"] = p_u_128,
						["diff"] = v_u_148.id
					})
				end, v152, v153)
				v154.TextSize = 18
				v155:SetAttribute("Difficulty", v_u_148.id)
				local v156 = v_u_1.GearDropOdds({
					["mode"] = "raid",
					["waveBoss"] = true,
					["diff"] = nil,
					["diff"] = v_u_148.id
				}, v141, v144)
				local v157 = (v145 and "\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 " or "GEAR DROP ") .. v_u_1.DropPercent(v156) .. " (\195\151" .. v144 .. ")"
				if v129 then
					local v158 = v_u_148.name
					local v159 = v143 - 30
					local v160 = v_u_3.silver
					v_u_2.Text(v155, v158, 8, 0, v159, 31, 21, v160, nil).TextSize = 21
					local v161 = "VICTORY BONUS / " .. v_u_1.BattleGems(p_u_127.p, v_u_1.Raid.Gems(p_u_128, v_u_148)) .. " GEMS / MEDAL " .. v_u_1.DropPercent(v_u_148.medalRate)
					local v162 = v143 - 30
					local v163 = v_u_3.gold
					v_u_2.Text(v155, v161, 8, 35, v162, 32, 17, v163, nil).TextSize = 17
					local v164 = v157 .. (v145 and " / \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\163\224\184\148\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167" or " / START SOLO RAID")
					local v165 = v143 - 30
					local v166 = v_u_3.cyan
					v_u_2.Text(v155, v164, 8, 78, v165, 35, 18, v166, nil).TextSize = 18
				else
					local v167 = v_u_148.name
					local v168 = v143 - 30
					local v169 = v_u_3.silver
					local v170 = Enum.TextXAlignment.Center
					v_u_2.Text(v155, v167, 8, 18, v168, 42, 25, v169, v170).TextSize = 25
					local v171 = "VICTORY BONUS\n" .. v_u_1.BattleGems(p_u_127.p, v_u_1.Raid.Gems(p_u_128, v_u_148)) .. " GEMS\nMEDAL " .. v_u_1.DropPercent(v_u_148.medalRate)
					local v172 = v143 - 30
					local v173 = v_u_3.gold
					local v174 = Enum.TextXAlignment.Center
					v_u_2.Text(v155, v171, 8, 78, v172, 108, 21, v173, v174).TextSize = 21
					local v175 = v143 - 30
					local v176 = v_u_3.cyan
					local v177 = Enum.TextXAlignment.Center
					v_u_2.Text(v155, v157, 8, 194, v175, 30, 18, v176, v177).TextSize = 18
					local v178 = v143 - 30
					local v179 = v_u_3.green
					local v180 = Enum.TextXAlignment.Center
					v_u_2.Text(v155, "START SOLO RAID", 8, 234, v178, 30, 20, v179, v180).TextSize = 20
				end
			end
			local v181 = UDim2.fromOffset
			local v182 = 3 / v142
			v131.CanvasSize = v181(0, math.ceil(v182) * (v146 + 14) + 10)
		else
			local v183 = v129 and (v132 >= 620 and 2 or 1) or 2
			local v184 = (v132 - (v183 - 1) * 12) / v183
			local v185 = v129 and 140 or 322
			for v186, v_u_187 in ipairs({ "shadow", "regressor" }) do
				local v188 = (v186 - 1) % v183 * (v184 + 12)
				local v189 = (v186 - 1) / v183
				local v190 = math.floor(v189) * (v185 + 14)
				local v191 = v_u_3.purple
				local v192 = "RaidMedalTarget_" .. v_u_187
				local v193, v194 = v_u_2.Button(v131, "", v188, v190, v184, v185, function()
					-- upvalues: (copy) p_u_127, (copy) v_u_187
					p_u_127:Raid(v_u_187)
				end, v191, v192)
				v193.TextSize = 18
				if v129 then
					v_u_2.Portrait(v194, v_u_187, 1, 8, 88, false)
					local v195 = v_u_1.Heroes[v_u_187].name
					local v196 = v184 - 124
					local v197 = v_u_3.silver
					v_u_2.Text(v194, v195, 100, 2, v196, 48, 18, v197, nil).TextSize = 18
					local v198 = v184 - 124
					local v199 = v_u_3.gold
					v_u_2.Text(v194, "AWAKENING MEDAL", 100, 56, v198, 34, 15, v199, nil).TextSize = 15
					local v200 = v184 - 124
					local v201 = v_u_3.cyan
					v_u_2.Text(v194, "SELECT DIFFICULTY", 100, 98, v200, 28, 16, v201, nil).TextSize = 16
				else
					v_u_2.Portrait(v194, v_u_187, (v184 - 180) / 2, 4, 180, false)
					local v202 = v_u_1.Heroes[v_u_187].name
					local v203 = v184 - 28
					local v204 = v_u_3.silver
					local v205 = Enum.TextXAlignment.Center
					v_u_2.Text(v194, v202, 8, 191, v203, 42, 23, v204, v205).TextSize = 23
					local v206 = v184 - 28
					local v207 = v_u_3.gold
					local v208 = Enum.TextXAlignment.Center
					v_u_2.Text(v194, "AWAKENING MEDAL / SOLO RAID", 8, 240, v206, 30, 18, v207, v208).TextSize = 18
					local v209 = v184 - 28
					local v210 = v_u_3.cyan
					local v211 = Enum.TextXAlignment.Center
					v_u_2.Text(v194, "SELECT DIFFICULTY", 8, 279, v209, 26, 20, v210, v211).TextSize = 20
				end
			end
			local v212 = UDim2.fromOffset
			local v213 = 2 / v183
			v131.CanvasSize = v212(0, math.ceil(v213) * (v185 + 14) + 10)
		end
		function p_u_127.nativeReflow()
			-- upvalues: (copy) p_u_127, (ref) p_u_128
			p_u_127:Raid(p_u_128)
		end
	end
end
return v4
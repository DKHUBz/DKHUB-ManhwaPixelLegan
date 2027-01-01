-- Path : ReplicatedStorage.ManhwaPixel.MobileMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local v_u_5 = {
	"all",
	"fighter",
	"tank",
	"ranged",
	"healer",
	"support"
}
local v_u_6 = {
	"all",
	"fire",
	"water",
	"nature",
	"light",
	"dark"
}
function v4.Attach(p7) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5, (copy) v_u_6
	local v_u_8 = p7.Heroes
	function p7.Heroes(p_u_9) -- name: Heroes
		-- upvalues: (copy) v_u_8, (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_5, (ref) v_u_6
		if not p_u_9:UseCompactLayout() then
			return v_u_8(p_u_9)
		end
		local v_u_10 = p_u_9.p
		local v11 = 0
		for v12 in pairs(v_u_10.heroes) do
			if not v_u_1.IsHeroEnabled(v12) then
				continue
			end
			v11 = v11 + 1
		end
		local v13, v_u_14, v_u_15 = p_u_9:MobileModal("HUNTERS / " .. v11 .. " OF " .. v_u_1.VisibleRosterTotal(v_u_10))
		p_u_9.modalPage = "heroes_mobile"
		p_u_9.mobileRole = p_u_9.mobileRole or 1
		p_u_9.mobileElement = p_u_9.mobileElement or 1
		p_u_9.mobileSort = p_u_9.mobileSort or 1
		local v16 = v_u_15 - 204
		local v17 = v_u_3.gold
		local v18, _ = v_u_2.Button(v13, "INDEX", v16, 40, 124, 56, function()
			-- upvalues: (copy) p_u_9
			p_u_9:Index()
		end, v17, "MobileIndex")
		v18.TextSize = 18
		local v19 = (v_u_15 - 40) / 3
		local v20 = "CLASS: " .. string.upper(v_u_5[p_u_9.mobileRole])
		local function v21()
			-- upvalues: (copy) p_u_9, (ref) v_u_5
			p_u_9.mobileRole = p_u_9.mobileRole % #v_u_5 + 1
			p_u_9:Heroes()
		end
		local v22 = v_u_3.blue
		local v23, _ = v_u_2.Button(v13, v20, 12, 102, v19, 56, v21, v22, "MobileHunterClass")
		v23.TextSize = 18
		local v24 = "TYPE: " .. string.upper(v_u_6[p_u_9.mobileElement])
		local v25 = 20 + v19
		local function v26()
			-- upvalues: (copy) p_u_9, (ref) v_u_6
			p_u_9.mobileElement = p_u_9.mobileElement % #v_u_6 + 1
			p_u_9:Heroes()
		end
		local v27 = v_u_3.blue
		local v28, _ = v_u_2.Button(v13, v24, v25, 102, v19, 56, v26, v27, "MobileHunterType")
		v28.TextSize = 18
		local v29 = ({ "RARITY", "LEVEL", "NAME" })[p_u_9.mobileSort]
		local v30 = 28 + v19 * 2
		local v31 = v_u_3.purple
		local v32, _ = v_u_2.Button(v13, v29, v30, 102, v19, 56, function()
			-- upvalues: (copy) p_u_9
			p_u_9.mobileSort = p_u_9.mobileSort % 3 + 1
			p_u_9:Heroes()
		end, v31, "MobileHunterSort")
		v32.TextSize = 18
		local v_u_33 = v_u_2.Input(v_u_14, "SEARCH HUNTER", 0, 0, v_u_15 - 32, 62)
		v_u_33.TextSize = 18
		v_u_33.Text = p_u_9.heroSearch or ""
		local v_u_34 = v_u_2.Frame(v_u_14, "MobileHunterGrid", 0, 74, v_u_15 - 30, 100, v_u_3.bg)
		v_u_34.BackgroundTransparency = 1
		local function v_u_70() -- name: render
			-- upvalues: (copy) v_u_34, (ref) v_u_1, (copy) v_u_10, (ref) v_u_5, (copy) p_u_9, (ref) v_u_6, (copy) v_u_33, (copy) v_u_15, (ref) v_u_2, (ref) v_u_3, (copy) v_u_14
			for _, v35 in ipairs(v_u_34:GetChildren()) do
				v35:Destroy()
			end
			local v36 = {}
			for _, v37 in ipairs(v_u_1.HeroOrder) do
				local v38 = v_u_1.Heroes[v37]
				if not v_u_10.heroes[v37] or v_u_5[p_u_9.mobileRole] ~= "all" and v38.role ~= v_u_5[p_u_9.mobileRole] or (v_u_6[p_u_9.mobileElement] ~= "all" and not v_u_1.HasElement(v38, v_u_6[p_u_9.mobileElement]) or v_u_33.Text ~= "" and not v38.name:lower():find(v_u_33.Text:lower(), 1, true)) then
					continue
				end
				table.insert(v36, v37)
			end
			table.sort(v36, function(p39, p40)
				-- upvalues: (ref) p_u_9, (ref) v_u_1, (ref) v_u_10
				if p_u_9.mobileSort == 1 and v_u_1.Heroes[p39].r ~= v_u_1.Heroes[p40].r then
					return v_u_1.Heroes[p39].r > v_u_1.Heroes[p40].r
				elseif p_u_9.mobileSort == 2 and v_u_10.heroes[p39].level ~= v_u_10.heroes[p40].level then
					return v_u_10.heroes[p39].level > v_u_10.heroes[p40].level
				else
					return v_u_1.Heroes[p39].name < v_u_1.Heroes[p40].name
				end
			end)
			local v41 = (v_u_15 - 34) / 2
			for v42, v_u_43 in ipairs(v36) do
				local v44 = v_u_1.Heroes[v_u_43]
				local v45 = v_u_10.heroes[v_u_43]
				local v46 = v_u_2.Button
				local v47 = v_u_34
				local v48 = (v42 - 1) % 2 * (v41 + 10)
				local v49 = (v42 - 1) / 2
				local _, v50 = v46(v47, "", v48, math.floor(v49) * 164, v41, 154, function()
					-- upvalues: (ref) p_u_9, (copy) v_u_43
					p_u_9.selectedHunter = v_u_43
					p_u_9:Hero(v_u_43, false)
				end, Color3.fromHex(v_u_1.Rarity[v44.r].color), "MobileOwned_" .. v_u_43)
				v_u_2.Portrait(v50, v_u_43, 6, 10, 112, v45.awake)
				local v51 = v44.name
				local v52 = v41 - 156
				local v53 = v_u_3.silver
				v_u_2.Text(v50, v51, 129, 4, v52, 50, 18, v53, nil).TextSize = 18
				local v54 = "LV " .. v45.level .. " / +" .. v45.grade
				local v55 = v41 - 156
				local v56 = v_u_3.muted
				v_u_2.Text(v50, v54, 129, 58, v55, 28, 16, v56, nil).TextSize = 16
				local v57 = v_u_2.Badges(v50, v_u_43, v45.awake, 129, 100, 22, function()
					-- upvalues: (ref) p_u_9, (copy) v_u_43
					p_u_9:Hero(v_u_43, false)
				end).ExplainBadges
				v57.Size = UDim2.new(1, 0, 0, 44)
				v57.Position = UDim2.fromOffset(0, -10)
			end
			local v58 = #v36 / 2
			local v59 = math.ceil(v58) * 164
			if #v36 == 0 then
				local v60 = v_u_34
				local v61 = v_u_15 - 65
				local v62 = v_u_3.muted
				v_u_2.Text(v60, "NO MATCHING HUNTERS", 10, 20, v61, 60, 20, v62, nil).TextSize = 20
				v59 = 100
			end
			local v63 = v_u_34
			local v64 = v59 + 12
			local v65 = v_u_15 - 32
			local function v67()
				-- upvalues: (ref) p_u_9, (ref) v_u_10
				local v66 = p_u_9.selectedHunter or v_u_10.teams[v_u_10.teamSlot][1]
				if v66 then
					p_u_9:TeamSelect(v66, p_u_9.inspectTeamSlot or v_u_10.teamSlot)
				end
			end
			local v68 = v_u_3.green
			local v69, _ = v_u_2.Button(v63, "TEAM FORMATION / PRESETS", 0, v64, v65, 56, v67, v68, "MobileFormation")
			v69.TextSize = 18
			v_u_14.CanvasSize = UDim2.fromOffset(0, v59 + 74 + 82)
		end
		v_u_33:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (copy) p_u_9, (copy) v_u_33, (copy) v_u_70
			p_u_9.heroSearch = v_u_33.Text
			v_u_70()
		end)
		v_u_70()
		function p_u_9.nativeReflow()
			-- upvalues: (copy) p_u_9
			p_u_9:Heroes()
		end
	end
	local v_u_71 = p7.Index
	function p7.Index(p_u_72) -- name: Index
		-- upvalues: (copy) v_u_71, (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_5, (ref) v_u_6
		if not p_u_72:UseCompactLayout() then
			return v_u_71(p_u_72)
		end
		local v73 = p_u_72.p
		local v74 = 0
		for v75 in pairs(v73.heroes) do
			if not v_u_1.IsHeroEnabled(v75) or v_u_1.IsDivine(v75) then
				continue
			end
			v74 = v74 + 1
		end
		local v76, v77, v78 = p_u_72:MobileModal("HUNTER INDEX / " .. v74 .. " OF " .. v_u_1.IndexTotal())
		p_u_72.modalPage = "index_mobile"
		p_u_72.mobileIndexRole = p_u_72.mobileIndexRole or 1
		p_u_72.mobileIndexElement = p_u_72.mobileIndexElement or 1
		local v79 = (v78 - 40) / 3
		local v80 = p_u_72.indexAwake and "AWAKE FORM" or "BASE FORM"
		local v81 = v_u_3.purple
		local v82, _ = v_u_2.Button(v76, v80, 12, 102, v79, 56, function()
			-- upvalues: (copy) p_u_72
			p_u_72.indexAwake = not p_u_72.indexAwake
			p_u_72:Index()
		end, v81, "MobileIndexForm")
		v82.TextSize = 18
		local v83 = "CLASS: " .. string.upper(v_u_5[p_u_72.mobileIndexRole])
		local v84 = 20 + v79
		local function v85()
			-- upvalues: (copy) p_u_72, (ref) v_u_5
			p_u_72.mobileIndexRole = p_u_72.mobileIndexRole % #v_u_5 + 1
			p_u_72:Index()
		end
		local v86 = v_u_3.blue
		local v87, _ = v_u_2.Button(v76, v83, v84, 102, v79, 56, v85, v86, "MobileIndexClass")
		v87.TextSize = 18
		local v88 = "TYPE: " .. string.upper(v_u_6[p_u_72.mobileIndexElement])
		local v89 = 28 + v79 * 2
		local function v90()
			-- upvalues: (copy) p_u_72, (ref) v_u_6
			p_u_72.mobileIndexElement = p_u_72.mobileIndexElement % #v_u_6 + 1
			p_u_72:Index()
		end
		local v91 = v_u_3.blue
		local v92, _ = v_u_2.Button(v76, v88, v89, 102, v79, 56, v90, v91, "MobileIndexType")
		v92.TextSize = 18
		local v93 = (v78 - 34) / 2
		local v94 = 0
		for _, v_u_95 in ipairs(v_u_1.HeroOrder) do
			local v96 = v_u_1.Heroes[v_u_95]
			if v_u_1.IsDivine(v_u_95) or v_u_5[p_u_72.mobileIndexRole] ~= "all" and v_u_5[p_u_72.mobileIndexRole] ~= v96.role or v_u_6[p_u_72.mobileIndexElement] ~= "all" and not v_u_1.HasElement(v96, v_u_6[p_u_72.mobileIndexElement]) then
				continue
			end
			local v97 = v73.heroes[v_u_95]
			local v98 = v_u_2.Button
			local v99 = v94 % 2 * (v93 + 10)
			local v100 = v94 / 2
			local _, v101 = v98(v77, "", v99, math.floor(v100) * 164, v93, 154, function()
				-- upvalues: (copy) p_u_72, (copy) v_u_95
				p_u_72:Hero(v_u_95, p_u_72.indexAwake == true, not p_u_72.indexAwake)
			end, v97 and Color3.fromHex(v_u_1.Rarity[v96.r].color) or v_u_3.line, "MobileIndex_" .. v_u_95)
			v94 = v94 + 1
			local v102 = p_u_72.indexAwake
			if v102 then
				v102 = not v_u_1.IsDivine(v_u_95)
			end
			local v103 = v_u_2.Portrait(v101, v_u_95, 7, 9, 112, v102)
			v_u_2.MaskLockedAwake(v103, v102, v97)
			local v104 = v102 and v96.awakenName or v96.name
			local v105 = v93 - 156
			local v106 = v_u_3.silver
			v_u_2.Text(v101, v104, 129, 3, v105, 50, 17, v106, nil).TextSize = 17
			local v107 = v93 - 156
			local v108 = v97 and v_u_3.green or v_u_3.muted
			v_u_2.Text(v101, v97 and "COLLECTED" or "NOT COLLECTED", 129, 58, v107, 28, 15, v108, nil).TextSize = 15
			local v109 = v_u_2.Badges(v101, v_u_95, p_u_72.indexAwake, 129, 100, 22, function()
				-- upvalues: (copy) p_u_72, (copy) v_u_95
				p_u_72:Hero(v_u_95, p_u_72.indexAwake == true, not p_u_72.indexAwake)
			end)
			v109.ExplainBadges.Size = UDim2.new(1, 0, 0, 44)
			v109.ExplainBadges.Position = UDim2.fromOffset(0, -10)
		end
		local v110 = v94 / 2
		local v111 = math.ceil(v110) * 164 + 12
		local v112 = v78 - 45
		local v113 = v_u_3.gold
		v_u_2.Text(v77, "COLLECTION REWARDS", 5, v111, v112, 30, 19, v113, nil).TextSize = 19
		local v114 = v111 + 40
		for v115, v_u_116 in ipairs(v_u_1.CollectionGoals) do
			local v117 = v73.collectionClaims[tostring(v_u_116)]
			local v118 = not v117 and v_u_116 <= v74 and (function()
				-- upvalues: (copy) p_u_72, (copy) v_u_116
				p_u_72:Request("Collection", {
					["goal"] = v_u_116
				}, function()
					-- upvalues: (ref) p_u_72
					p_u_72:Index()
				end)
			end or nil) or nil
			local v119 = v_u_116 .. " HUNTERS / " .. v_u_116 * 150 .. " GEMS\n" .. (v117 and "CLAIMED" or (v_u_116 <= v74 and "CLAIM" or v74 .. " / " .. v_u_116))
			local v120 = (v115 - 1) % 2 * (v93 + 10)
			local v121 = (v115 - 1) / 2
			local v122 = v114 + math.floor(v121) * 68
			local v123 = v117 and v_u_3.line or v_u_3.gold
			local v124 = "MobileCollection" .. v_u_116
			local v125, _ = v_u_2.Button(v77, v119, v120, v122, v93, 56, v118, v123, v124)
			v125.TextSize = 18
		end
		local v126 = UDim2.fromOffset
		local v127 = #v_u_1.CollectionGoals / 2
		v77.CanvasSize = v126(0, v114 + math.ceil(v127) * 68 + 8)
		function p_u_72.nativeReflow()
			-- upvalues: (copy) p_u_72
			p_u_72:Index()
		end
	end
	local v_u_128 = p7.More
	function p7.More(p_u_129) -- name: More
		-- upvalues: (copy) v_u_128, (ref) v_u_3, (ref) v_u_2
		if not p_u_129:UseCompactLayout() then
			return v_u_128(p_u_129)
		end
		local v130, v131, v132 = p_u_129:MobileModal("MORE")
		local v133 = v132 - 24
		local v134 = v_u_3.blue
		local v135, _ = v_u_2.Button(v130, "BACK TO BATTLE", 12, 102, v133, 56, function()
			-- upvalues: (copy) p_u_129
			p_u_129:Close()
		end, v134, nil)
		v135.TextSize = 18
		local v136 = {
			{ "PLAY / MODES", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Modes()
				end },
			{ "HUNTERS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Heroes()
				end },
			{ "INVENTORY", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Inventory()
				end },
			{ "PETS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Pets()
				end },
			{ "GUILD", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Guild()
				end },
			{ "SHOP", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Shop()
				end },
			{ "PLAYERS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:PlayerList()
				end },
			{ "BATTLE STATS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:BattleStats()
				end },
			{ "ACTIVE GEAR SKILLS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:GearActions()
				end },
			{ "REWARDS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Rewards()
				end },
			{ "CODES", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Codes()
				end },
			{ "SETTINGS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Settings()
				end },
			{ "HELP", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Help()
				end },
			{ "RANKINGS / THIS SERVER", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Rankings()
				end },
			{ "CRESTS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Crests()
				end },
			{ "BONDS", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Bonds()
				end },
			{ "KITCHEN", function()
					-- upvalues: (copy) p_u_129
					p_u_129:Kitchen()
				end }
		}
		for v137, v138 in ipairs(v136) do
			local v139 = v138[1]
			local v140 = (v137 - 1) * 68
			local v141 = v132 - 32
			local v142 = v138[2]
			local v143 = v137 % 2 == 0 and v_u_3.purple or v_u_3.blue
			local v144 = "MobileMore" .. v137
			local v145, _ = v_u_2.Button(v131, v139, 0, v140, v141, 56, v142, v143, v144)
			v145.TextSize = 18
		end
		v131.CanvasSize = UDim2.fromOffset(0, #v136 * 68)
		function p_u_129.nativeReflow()
			-- upvalues: (copy) p_u_129
			p_u_129:More()
		end
	end
	local v_u_146 = p7.Modes
	function p7.Modes(p_u_147) -- name: Modes
		-- upvalues: (copy) v_u_146, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
		if not p_u_147:UseCompactLayout() then
			return v_u_146(p_u_147)
		end
		local v148, v149, v150 = p_u_147:MobileModal("UPDATE 1 / GAME MODES")
		local v151 = v150 - 24
		local v152 = v_u_3.blue
		local v153, _ = v_u_2.Button(v148, "BACK TO BATTLE", 12, 102, v151, 56, function()
			-- upvalues: (copy) p_u_147
			p_u_147:Close()
		end, v152, nil)
		v153.TextSize = 18
		for v154, v_u_155 in ipairs(v_u_1.Modes) do
			local _, v156 = v_u_2.Button(v149, "", 0, (v154 - 1) * 128, v150 - 32, 118, function()
				-- upvalues: (copy) v_u_155, (copy) p_u_147
				if v_u_155.id == "story" then
					p_u_147:Story(1, 1)
					return
				elseif v_u_155.id == "raid" then
					p_u_147:Raid()
					return
				elseif v_u_155.id == "element" then
					p_u_147:Element()
					return
				elseif v_u_155.id == "guild" then
					p_u_147:Guild()
					return
				elseif v_u_155.id == "duel" then
					p_u_147:Duels()
				else
					p_u_147:StartBattle({
						["mode"] = v_u_155.id
					})
				end
			end, v154 % 2 == 0 and v_u_3.purple or v_u_3.cyan, "MobileMode_" .. v_u_155.id)
			local v157 = v_u_155.name
			local v158 = v150 - 72
			local v159 = v_u_3.silver
			v_u_2.Text(v156, v157, 12, 4, v158, 30, 21, v159, nil).TextSize = 21
			local v160 = v_u_155.desc
			local v161 = v150 - 72
			local v162 = v_u_3.muted
			v_u_2.Text(v156, v160, 12, 39, v161, 58, 17, v162, nil).TextSize = 17
		end
		v149.CanvasSize = UDim2.fromOffset(0, #v_u_1.Modes * 128)
		function p_u_147.nativeReflow()
			-- upvalues: (copy) p_u_147
			p_u_147:Modes()
		end
	end
	local v_u_163 = p7.Element
	function p7.Element(p_u_164) -- name: Element
		-- upvalues: (copy) v_u_163, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
		if not p_u_164:UseCompactLayout() then
			return v_u_163(p_u_164)
		end
		local v165, v166, v167 = p_u_164:MobileModal("ELEMENTAL RUSH")
		local v168 = v167 - 24
		local v169 = v_u_3.blue
		local v170, _ = v_u_2.Button(v165, "EDIT TEAM / PRESETS", 12, 102, v168, 56, function()
			-- upvalues: (copy) p_u_164
			p_u_164:Heroes()
		end, v169, "MobileElementTeam")
		v170.TextSize = 18
		local v171 = v167 - 42
		local v172 = v_u_3.silver
		v_u_2.Text(v166, "BRING 1-4 HUNTERS. EVERY HUNTER MUST USE THE COUNTER ELEMENT.", 4, 0, v171, 58, 18, v172, nil).TextSize = 18
		for v173, v_u_174 in ipairs(v_u_1.Elements) do
			local v175 = v_u_1.Counter(v_u_174)
			local v176, v177 = v_u_1.ValidateElementEntry(p_u_164.p, v_u_174)
			local v178 = v_u_2.Panel(v166, "MobileElement_" .. v_u_174, 0, 72 + (v173 - 1) * 192, v167 - 32, 182, v176 and v_u_3.cyan or v_u_3.purple)
			v_u_2.Icon(v178, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_174], 8, 6, 45)
			local v179 = string.upper(v_u_174) .. " / BRING " .. string.upper(v175)
			local v180 = v167 - 118
			local v181 = v_u_3.gold
			v_u_2.Text(v178, v179, 64, 3, v180, 38, 20, v181, nil).TextSize = 20
			if v176 then
				v177 = "TEAM READY / " .. #p_u_164.p.teams[p_u_164.p.teamSlot] .. " HUNTERS" or v177
			end
			local v182 = v167 - 66
			local v183 = v176 and v_u_3.green or v_u_3.muted
			v_u_2.Text(v178, v177, 9, 48, v182, 43, 17, v183, nil).TextSize = 17
			local v_u_184 = require(script.Parent.ElementRepeatUI)
			local v185 = v_u_184.label(p_u_164, v_u_174)
			local v186 = (v167 - 64) / 2
			local v187 = math.floor(v186)
			local v188 = v_u_3.blue
			local v189 = "MobileRepeat_" .. v_u_174
			local v190, _ = v_u_2.Button(v178, v185, 7, 108, v187, 56, function()
				-- upvalues: (copy) v_u_184, (copy) p_u_164, (copy) v_u_174
				v_u_184.configure(p_u_164, v_u_174)
			end, v188, v189)
			v190.TextSize = 18
			local v191 = "ENTER / KEYS " .. (p_u_164.p.elementKeys or 0)
			local v192 = (v167 - 64) / 2
			local v193 = math.floor(v192) + 14
			local v194 = (v167 - 64) / 2
			local v195 = math.floor(v194)
			local v196 = v176 and v_u_3.green or v_u_3.line
			local v197 = "MobileEnterElement_" .. v_u_174
			local v198, _ = v_u_2.Button(v178, v191, v193, 108, v195, 56, function()
				-- upvalues: (copy) v_u_184, (copy) p_u_164, (copy) v_u_174
				v_u_184.start(p_u_164, v_u_174)
			end, v196, v197)
			v198.TextSize = 18
		end
		v166.CanvasSize = UDim2.fromOffset(0, #v_u_1.Elements * 192 + 72)
		function p_u_164.nativeReflow()
			-- upvalues: (copy) p_u_164
			p_u_164:Element()
		end
	end
end
return v4
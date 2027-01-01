-- Path : ReplicatedStorage.ManhwaPixel.PlayMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.StarCrops)
local v_u_5 = require(script.Parent.SceneTransition)
require(script.Parent.SpriteCrops)
local v_u_6 = v_u_2.C
local v7 = {}
local v_u_8 = {
	v_u_6.green,
	v_u_6.orange,
	v_u_6.purple,
	v_u_6.pink
}
local v_u_9 = require(script.Parent.StoryLocations)
local v_u_10 = require(script.Parent.WorldEvent)
local v_u_11 = require(script.Parent.PageHold)
local v_u_12 = {
	["TitleRibbon"] = true,
	["RibbonFold"] = true,
	["Close"] = true,
	["NavBack"] = true
}
local function v_u_25(p13, p14, p15, p16, p17, p18, p19, p20, p21) -- name: button
	-- upvalues: (copy) v_u_2
	local v22, v23 = v_u_2.Button(p13, p15, p16, p17, p18, p19, p20, p21, p14)
	v22.TextScaled = true
	v22.TextWrapped = true
	if p19 < 36 then
		v_u_2.ResizePanel(v23.Parent.Parent.Parent, p18, p19)
	end
	local v24 = Instance.new("UITextSizeConstraint")
	v_u_2.MenuCap(v24, 20)
	v24.MinTextSize = 1
	v24.Parent = v22
	return v22, v23
end
local function v_u_34(p26, p27, p28, p29, p30, p31, p32) -- name: art
	-- upvalues: (copy) v_u_5
	local v33 = Instance.new("ImageLabel")
	v33.Name = "ScenePreview"
	v33.BackgroundTransparency = 1
	v33.Image = v_u_5.Asset(p27, p32)
	v33.ImageColor3 = v_u_5.Tint(p27)
	v33.ScaleType = Enum.ScaleType.Crop
	v33.ResampleMode = Enum.ResamplerMode.Pixelated
	v33.Position = UDim2.fromOffset(p28, p29)
	v33.Size = UDim2.fromOffset(p30, p31)
	v33.ZIndex = p26.ZIndex + 1
	v33.Parent = p26
	return v33
end
local function v_u_43(p35, p36, p37, p38, p39) -- name: stars
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_2
	local v40 = v_u_4[(v_u_1.StarStyle[3] or 0) + 1]
	for v41 = 1, 3 do
		local v42 = v_u_2.Icon(p35, v_u_1.Assets.Stars, 0, p37 + (v41 - 1) * (p39 + 3), p38, p39)
		v42.Name = "ClearStar" .. v41
		v42.ImageRectOffset = Vector2.new(v40.x, v40.y)
		v42.ImageRectSize = Vector2.new(v40.s, v40.s)
		if p36 >= v41 then
			continue
		end
		v42.ImageColor3 = Color3.fromRGB(77, 64, 94)
		v42.ImageTransparency = 0.3
	end
end
local function v_u_51(p44, p45, p46, p47, p48) -- name: page
	-- upvalues: (copy) v_u_11, (copy) v_u_12, (copy) v_u_2
	local v49 = p44.overlay
	local v50 = (p45 ~= "STORY MODE" and (v49 and v49:GetAttribute("ReferenceTitle") == p45) and true or false) and v49:FindFirstChild("ReferenceBody", true)
	if not v50 then
		return p44:ReferenceModal(p45, p46, p47, p48)
	end
	v_u_11.Body(p44, v50, v_u_12)
	v_u_2.HideTooltip()
	return v50
end
local function v_u_55(p52) -- name: storyNext
	-- upvalues: (copy) v_u_1
	for v53 = 1, 4 do
		for v54 = v53 == 4 and 46 or 1, v_u_1.StoryStageCount do
			if not v_u_1.StoryAllowed(p52, v53, v54) or (p52.story[v53 .. ":" .. v54] or 0) ~= 0 then
				continue
			end
			return v53, v54
		end
	end
	return 4, v_u_1.StoryStageCount
end
local function v_u_60(p56, p57, p58) -- name: pickStage
	-- upvalues: (copy) v_u_1
	for v59 = (p58 - 1) * 5 + 1, p58 * 5 do
		if not v_u_1.StoryAllowed(p56, p57, v59) or (p56.story[p57 .. ":" .. v59] or 0) ~= 0 then
			continue
		end
		return v59
	end
	if v_u_1.StoryAllowed(p56, p57, p58 * 5) then
		return p58 * 5
	else
		return (p58 - 1) * 5 + 1
	end
end
function v7.Attach(p61) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_2, (copy) v_u_55, (copy) v_u_9, (copy) v_u_60, (copy) v_u_25, (copy) v_u_34, (copy) v_u_8, (copy) v_u_11, (copy) v_u_43, (copy) v_u_51, (copy) v_u_10
	function p61.BossTeamButton(p_u_62, p63, p_u_64, p_u_65, p66, p67, p68, p69, p_u_70) -- name: BossTeamButton
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_6
		local v71 = v_u_1.BossSlot(p_u_62.p, p_u_64, p_u_65)
		local v72 = v71 == 0 and "BOSS TEAM / MAIN" or "BOSS TEAM / " .. v_u_1.PresetLabel(v71)
		return v_u_3.Button(p63, "ChooseBossTeam", v72, p66, p67, p68, p69, function()
			-- upvalues: (copy) p_u_62, (copy) p_u_64, (copy) p_u_65, (copy) p_u_70
			p_u_62:ChooseBossTeam(p_u_64, p_u_65, p_u_70)
		end, v71 == 0 and v_u_6.blue or v_u_6.purple, 18)
	end
	function p61.ChooseBossTeam(p_u_73, p_u_74, p_u_75, p_u_76) -- name: ChooseBossTeam
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_6, (ref) v_u_2
		local v77 = p_u_73.p
		local v_u_78 = v_u_3.Page(p_u_73, "BOSS TEAM", 1060, 604, p_u_76)
		p_u_73.modalPage = "boss_team"
		local v79 = p_u_74 == "raid" and v_u_1.RaidBosses[p_u_75].name or p_u_74 == "element" and v_u_1.Enemies[v_u_1.ElementBosses[p_u_75]].name or (p_u_74 == "guild" and v_u_1.Enemies[v_u_1.GuildTiers[p_u_75].enemy].name or v_u_1.Enemies[6].name)
		local v80 = v_u_1.BossSlot(v77, p_u_74, p_u_75)
		local v81 = Enum.TextXAlignment.Center
		v_u_3.Text(v_u_78, "TargetBoss", v79, p_u_74 == "raid" and 232 or 22, 46, p_u_74 == "raid" and 596 or 1016, 36, 25, v_u_6.gold, v81)
		if p_u_74 == "raid" then
			v_u_3.RaidElement(v_u_78, p_u_75, 22, 46, 194, 36)
			v_u_3.RaidElement(v_u_78, p_u_75, 834, 46, 204, 36, true)
		end
		v_u_3.Text(v_u_78, "BossTeamHint", "TAP TO SAVE FOR THIS BOSS ONLY. YOUR MAIN TEAM STAYS THE SAME.", 22, 85, 1016, 32, 18, v_u_6.silver, v81)
		local v82 = {
			0,
			1,
			2,
			3,
			4
		}
		if v_u_1.CanPreset(v77, 6) then
			table.insert(v82, 6)
		end
		table.insert(v82, 5)
		local v83 = v_u_2.Scroll
		local v84 = #v82 / 2
		local v85 = v83(v_u_78, 12, 122, 1036, 470, math.ceil(v84) * 150 + 8)
		for v86, v_u_87 in ipairs(v82) do
			local v88
			if v_u_87 == 0 then
				v88 = v77.teamSlot or v_u_87
			else
				v88 = v_u_87
			end
			local v89 = v_u_1.PresetView(v77, v88)
			local v_u_90, v_u_91 = v_u_1.ValidateTeam(v89, p_u_74, p_u_75)
			local v_u_92 = v_u_87 == v80
			local v93 = v_u_92 and v_u_6.gold or ((v_u_90 or v_u_87 == 0) and v_u_6.blue or v_u_6.line)
			local v94 = 6 + (v86 - 1) % 2 * 512
			local v95 = (v86 - 1) / 2
			local v96 = math.floor(v95) * 150 + 6
			local _, v97 = v_u_3.Button(v85, "BossPreset" .. v_u_87, "", v94, v96, 502, 138, function()
				-- upvalues: (copy) v_u_87, (copy) v_u_90, (copy) p_u_73, (copy) v_u_91, (copy) v_u_92, (copy) p_u_76, (copy) p_u_74, (copy) p_u_75, (ref) v_u_3, (copy) v_u_78
				if v_u_87 == 0 or v_u_90 then
					if v_u_92 then
						p_u_76()
					else
						p_u_73:Request("BossTeam", {
							["mode"] = p_u_74,
							["target"] = p_u_75,
							["slot"] = v_u_87
						}, v_u_3.WhileVisible(p_u_73, v_u_78, p_u_76))
					end
				else
					p_u_73:Toast(v_u_91, true)
					return
				end
			end, v93)
			local v98 = v_u_87 == 0 and "FOLLOW MAIN TEAM" or "TEAM " .. v_u_1.PresetLabel(v_u_87)
			v_u_3.Text(v97, "PresetTitle", v98, 10, 6, 272, 31, 19, v_u_6.silver)
			v_u_3.Text(v97, "PresetPower", v_u_90 and v_u_2.Number(v_u_1.TeamPower(v89)) or "UNAVAILABLE", 288, 6, 186, 31, 19, v_u_90 and v_u_6.cyan or v_u_6.red, Enum.TextXAlignment.Right)
			local v99 = v_u_1.Formation(v77, v88)
			for v100 = 1, 4 do
				local v101 = v99[v100]
				local v102 = (v100 - 1) * 82 + 10
				if v101 and (v77.heroes[v101] and v_u_1.IsHeroEnabled(v101)) then
					v_u_2.HunterTile(v97, "Portrait" .. v100, v101, v77.heroes[v101], v102, 41, 76, 0.62, v_u_1.HunterLook(v77, v101))
				else
					local v103 = v_u_2.Frame(v97, "Portrait" .. v100, v102, 41, 76, 76, v_u_6.line:Lerp(v_u_6.bg, 0.55))
					v_u_2.Frame(v103, "Inset", 3, 3, 70, 70, v_u_6.panel:Lerp(v_u_6.bg, 0.48))
					v_u_2.Frame(v103, "Dash", 27, 37, 22, 3, v_u_6.line)
				end
			end
			local v104
			if v_u_90 then
				v104 = v_u_92 and "SELECTED" or "USE"
			else
				v104 = p_u_74 == "element" and v_u_91:find("EVERY HUNTER", 1, true) and "WRONG ELEMENT" or "CHECK TEAM"
			end
			v_u_3.Text(v97, "PresetStatus", v104, 342, 43, 138, 70, 17, not v_u_90 and v_u_6.red or (v_u_92 and v_u_6.gold or v_u_6.green), v81)
		end
	end
	function p61.EditModeTeam(p105, p106) -- name: EditModeTeam
		-- upvalues: (ref) v_u_1
		p105.huntersReturn = p106
		p105.inspectTeamSlot = v_u_1.BossView(p105.p, p106, p105.elementSelected).teamSlot
		p105:Heroes()
	end
	function p61.PrimeModeTiles(p107) -- name: PrimeModeTiles
		-- upvalues: (ref) v_u_55
		if p107.p and (p107.gui and p107.gui.Parent) then
			local _, v108 = v_u_55(p107.p)
			local v109 = p107.imageStream.ModeRow
			local v110 = v108 / 5
			v109((math.ceil(v110)))
		end
	end
	function p61.ArenaShop(p_u_111) -- name: ArenaShop
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_6, (ref) v_u_1
		local v112 = p_u_111.p
		local v_u_113 = os.time()
		local v114 = v_u_3.Page(p_u_111, "ARENA SHOP", 946, 620, function()
			-- upvalues: (copy) p_u_111
			p_u_111:Modes()
		end)
		p_u_111.modalPage = "arena_shop"
		v_u_2.StatIcon(v114, "GRADE", 32, 52, 58)
		local v115 = "ARENA TOKENS  " .. v_u_2.Integer(v112.arenaTokens or 0)
		local v116 = v_u_6.gold
		v_u_2.FitText(v114, v115, 105, 56, 328, 46, 25, v116, nil, 25, "ArenaBalance", false)
		local v117 = v_u_6.green
		local v118, _ = v_u_2.Button(v114, "FIGHT", 628, 53, 286, 57, function()
			-- upvalues: (copy) p_u_111
			p_u_111:StartBattle({
				["mode"] = "arena"
			})
		end, v117, "ArenaPlay")
		v118.TextScaled = true
		v118.TextWrapped = true
		local v119 = Instance.new("UITextSizeConstraint")
		v_u_2.MenuCap(v119, 20)
		v119.MinTextSize = 1
		v119.Parent = v118
		local v120 = v_u_6.silver
		v_u_2.FitText(v114, "WIN +10 / LOSS +2      STOCK RESETS MONDAY 00:00 UTC", 32, 116, 880, 34, 19, v120, nil, 19, "ArenaRules", false)
		local v121 = v_u_6.blue
		local v122, _ = v_u_2.Button(v114, "VIEW LOOT", 445, 53, 167, 57, function()
			-- upvalues: (copy) p_u_111
			require(script.Parent.ModeLoot).Open(p_u_111, "arena", function()
				-- upvalues: (ref) p_u_111
				p_u_111:ArenaShop()
			end)
		end, v121, "Loot_arena")
		v122.TextScaled = true
		v122.TextWrapped = true
		local v123 = Instance.new("UITextSizeConstraint")
		v_u_2.MenuCap(v123, 20)
		v123.MinTextSize = 1
		v123.Parent = v122
		local v124 = v_u_2.Scroll(v114, 24, 166, 904, 420, #v_u_1.ArenaShop * 104)
		v124.Name = "TokenOffers"
		for v125, v_u_126 in ipairs(v_u_1.ArenaShop) do
			local v127 = "ArenaOffer_" .. v_u_126.id
			local v128 = (v125 - 1) * 104 + 5
			local v129 = v_u_6.line
			local v130 = v_u_2.Panel(v124, v127, 8, v128, 872, 92, v129 or v_u_6.line)
			local v131 = v_u_2.Frame(v130, "Content", -6, -6, 872, 92, v_u_6.bg)
			v131.BackgroundTransparency = 1
			if v_u_126.id == "egg" then
				v_u_2.EggTile(v131, "egg", 14, 10, 72)
			elseif v_u_126.id == "gems" then
				v_u_2.Gem(v131, false, 14, 10, 72)
			else
				v_u_2.Icon(v131, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork[v_u_126.id], 14, 10, 72)
			end
			local v_u_132 = v_u_1.TokenRemaining(v112, "ArenaShop", v_u_126, v_u_113)
			local v133 = v_u_126.name
			local v134 = v_u_6.silver
			v_u_2.FitText(v131, v133, 108, 10, 425, 36, 22, v134, nil, 22, "OfferName", false)
			local v135 = v_u_132 .. " / " .. v_u_126.weekly .. " LEFT THIS WEEK"
			local v136 = v_u_6.muted
			v_u_2.FitText(v131, v135, 108, 47, 425, 32, 17, v136, nil, 17, "OfferStock", false)
			local v_u_137
			if (v112.arenaTokens or 0) >= v_u_126.cost then
				v_u_137 = v_u_132 > 0
			else
				v_u_137 = false
			end
			local v138 = "ArenaBuy_" .. v_u_126.id
			local v139 = v_u_132 == 0 and "SOLD OUT" or "BUY / " .. v_u_126.cost .. " TOKENS"
			local function v140()
				-- upvalues: (copy) v_u_137, (copy) p_u_111, (copy) v_u_132, (copy) v_u_126, (ref) v_u_1, (copy) v_u_113
				if v_u_137 then
					p_u_111:Request("ArenaShop", {
						["item"] = v_u_126.id,
						["stockWeek"] = v_u_1.TokenWeek(v_u_113),
						["left"] = v_u_132
					}, function()
						-- upvalues: (ref) p_u_111
						if p_u_111.modalPage == "arena_shop" then
							p_u_111:ArenaShop()
						end
					end)
				else
					p_u_111:Toast(v_u_132 == 0 and "WEEKLY STOCK SOLD OUT" or "NOT ENOUGH ARENA TOKENS", true)
				end
			end
			local v141 = v_u_137 and v_u_6.green or v_u_6.line
			local v142, _ = v_u_2.Button(v131, v139, 548, 14, 308, 64, v140, v141, v138)
			v142.TextScaled = true
			v142.TextWrapped = true
			local v143 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v143, 20)
			v143.MinTextSize = 1
			v143.Parent = v142
		end
	end
	function p61.Modes(p144, p145) -- name: Modes
		-- upvalues: (ref) v_u_55
		if p144.p then
			p144.huntersReturn = nil
			local v146 = require(script.Parent.ImageStream)
			local v147, v148 = v_u_55(p144.p)
			v146.StoryPreview(v148, v147, 1)
			local v149 = v146.MenuHints
			local v150 = v148 / 5
			v149((math.ceil(v150)))
			require(script.Parent.PlaySelection).Open(p144, v147, v148, type(p145) == "function" and p145 and p145 or nil)
		end
	end
	function p61.Story(p_u_151, p152, p153, p154, p_u_155) -- name: Story
		-- upvalues: (ref) v_u_1, (ref) v_u_9, (ref) v_u_60, (ref) v_u_2, (ref) v_u_25, (ref) v_u_6, (ref) v_u_34, (ref) v_u_8, (ref) v_u_11, (ref) v_u_43
		if p_u_151.p then
			local v156 = tonumber(p152) or 1
			local v157 = math.floor(v156)
			local v_u_158 = math.clamp(v157, 1, 4)
			local v159 = tonumber(p153) or 1
			local v160 = math.floor(v159)
			local v161 = #v_u_1.Chapters
			local v_u_162 = math.clamp(v160, 1, v161)
			local v163 = v_u_9[v_u_162]
			local v_u_164 = v163.stages
			local v_u_165 = p_u_151.gui:GetAttribute("ThaiText")
			if v_u_165 then
				v_u_165 = p_u_151.gui.AbsoluteSize.Y < 550
			end
			local v_u_166 = p_u_151.p
			local _ = p_u_151.overlay
			local v_u_167 = p_u_151:ReferenceModal("STORY MODE", 1120, 660, p_u_155 or function()
				-- upvalues: (copy) p_u_151
				p_u_151:Modes()
			end)
			p_u_151.modalPage = "story"
			local v168 = v_u_162 / 9
			local v_u_169 = math.ceil(v168)
			p_u_151.storySelectedDifficulty = v_u_158
			p_u_151.storySelectedChapter = v_u_162
			local v170 = tonumber(p154)
			if not v170 or (v170 < v_u_162 * 5 - 4 or v_u_162 * 5 < v170) then
				v170 = v_u_60(v_u_166, v_u_158, v_u_162)
			end
			p_u_151.storySelectedStage = v170
			v_u_1.WatchGemPreview(p_u_151, function()
				-- upvalues: (copy) p_u_151, (ref) v_u_158, (ref) v_u_162, (copy) p_u_155
				p_u_151:Story(v_u_158, v_u_162, p_u_151.storySelectedStage, p_u_155)
			end)
			local v171 = v_u_2.MenuSteps(p_u_151)
			if v171() then
				local v_u_172 = require(script.Parent.ImageStream)
				v_u_172.StoryPreview(v170, v_u_158, 0)
				local v_u_173 = v_u_162 * 5
				if v_u_173 ~= v170 then
					task.delay(0.32, function()
						-- upvalues: (copy) p_u_151, (copy) v_u_167, (copy) v_u_173, (copy) v_u_172, (ref) v_u_158
						if p_u_151.overlay and (v_u_167:IsDescendantOf(p_u_151.overlay) and p_u_151.storySelectedStage ~= v_u_173) then
							v_u_172.StoryPreview(v_u_173, v_u_158, 2)
						end
					end)
				end
				local v_u_174 = v_u_2.Scroll(v_u_167, 160, 38, 926, 116, 0)
				v_u_174.Name = "StoryChapters"
				v_u_174.ScrollingDirection = Enum.ScrollingDirection.X
				local v175 = #v_u_1.Chapters / 9
				for v_u_176 = 1, math.ceil(v175) do
					v_u_25(v_u_167, "StoryWorld" .. v_u_176, "WORLD " .. v_u_176, 34, (v_u_176 - 1) * 38 + 39, 118, 35, function()
						-- upvalues: (copy) p_u_151, (copy) v_u_176, (ref) v_u_158, (copy) p_u_155
						local v177 = p_u_151
						local v178
						if v_u_176 == 1 then
							local v179 = v_u_158
							v178 = math.min(3, v179)
							if v178 then
								v177:Story(v178, (v_u_176 - 1) * 9 + 1, nil, p_u_155)
							else
								v178 = v_u_158
								v177:Story(v178, (v_u_176 - 1) * 9 + 1, nil, p_u_155)
							end
						else
							v178 = v_u_158
							v177:Story(v178, (v_u_176 - 1) * 9 + 1, nil, p_u_155)
							return
						end
					end, v_u_169 == v_u_176 and v_u_6.gold or v_u_6.line)
				end
				local v_u_180 = (v_u_169 - 1) * 9 + 1
				local v181 = v_u_169 * 9
				local v182 = #v_u_1.Chapters
				local v_u_183 = math.min(v181, v182)
				v_u_174.CanvasSize = UDim2.fromOffset((v_u_183 - v_u_180 + 1) * 212 - 8, 0)
				local function v_u_213(p_u_184) -- name: chapterCard
					-- upvalues: (copy) v_u_180, (copy) v_u_174, (copy) p_u_151, (ref) v_u_158, (copy) p_u_155, (ref) v_u_162, (ref) v_u_6, (ref) v_u_2, (copy) v_u_165, (ref) v_u_34, (ref) v_u_1, (copy) v_u_166
					local v185 = p_u_184 - v_u_180
					local v186 = v_u_174
					local v187 = "StoryChapter" .. p_u_184
					local v188 = v185 * 212
					local function v189()
						-- upvalues: (ref) p_u_151, (ref) v_u_158, (copy) p_u_184, (ref) p_u_155
						p_u_151:Story(v_u_158, p_u_184, nil, p_u_155)
					end
					local v190 = p_u_184 == v_u_162 and v_u_6.gold or v_u_6.line
					local v191, v192 = v_u_2.Button(v186, "", v188, 2, 204, 104, v189, v190, v187)
					v191.TextScaled = true
					v191.TextWrapped = true
					local v193 = Instance.new("UITextSizeConstraint")
					v_u_2.MenuCap(v193, 20)
					v193.MinTextSize = 1
					v193.Parent = v191
					local v194 = v_u_2.Frame(v192, "ChapterContent", -6, -6, 204, 104, v_u_6.bg)
					v194.BackgroundTransparency = 1
					local v195 = v_u_165 and 34 or 49
					v_u_34(v194, "story", 6, 6, 192, v195, p_u_184)
					local v196 = "CHAPTER " .. p_u_184
					local v197 = v195 + 7
					local v198 = v_u_165 and 28 or 20
					local v199 = v_u_6.cyan
					v_u_2.FitText(v194, v196, 9, v197, 110, v198, 16, v199, nil, 16, "ChapterNumber", false)
					local v200 = v_u_1.Chapters[p_u_184]
					local v201 = v_u_165 and 70 or 78
					local v202 = v_u_165 and 30 or 22
					local v203 = v_u_6.silver
					v_u_2.FitText(v194, v200, 9, v201, 186, v202, 17, v203, nil, 17, "ChapterName", false)
					local v204 = v_u_1.StoryStars(v_u_166, v_u_158, p_u_184) .. " / 15"
					local v205 = v195 + 7
					local v206 = v_u_165 and 28 or 20
					local v207 = v_u_6.gold
					v_u_2.FitText(v194, v204, 124, v205, 71, v206, 16, v207, nil, 16, "ChapterStars", false)
					local v208, v209 = v_u_1.StoryAllowed(v_u_166, v_u_158, (p_u_184 - 1) * 5 + 1)
					v194:SetAttribute("Unlocked", v208)
					v194:SetAttribute("LockReason", v209 or "")
					if not v208 then
						local v210 = v_u_2.Frame(v194, "LockedMap", 6, 6, 192, v195, v_u_6.bg)
						v210.BackgroundTransparency = 0.3
						local v211 = v_u_165 and 3 or 15
						local v212 = v_u_6.muted
						v_u_2.FitText(v210, "LOCKED", 8, v211, 176, 27, 20, v212, nil, 20, "Lock", false)
					end
				end
				v_u_213(v_u_162)
				local v_u_214 = p_u_151.overlay
				local function v_u_224() -- name: neighbours
					-- upvalues: (copy) p_u_151, (copy) v_u_214, (copy) v_u_174, (ref) v_u_162, (copy) v_u_180, (copy) v_u_183, (copy) v_u_213
					if p_u_151.overlay == v_u_214 and v_u_174.Parent then
						local v215 = v_u_174.AbsoluteCanvasSize.X
						local v216 = v_u_174.CanvasSize.X.Offset
						local v217 = v215 / math.max(1, v216)
						local v218 = v_u_174
						local v219 = Vector2.new
						local v220 = (v_u_162 - v_u_180 - 1) * 212
						v218.CanvasPosition = v219(math.max(0, v220) * v217, 0)
						local v221 = 0
						for v222 = 1, v_u_183 - v_u_180 do
							for _, v223 in { v_u_162 - v222, v_u_162 + v222 } do
								if v_u_180 > v223 or v223 > v_u_183 then
									continue
								end
								if v221 == 1 then
									task.wait()
									v221 = 0
								end
								if p_u_151.overlay ~= v_u_214 or not v_u_174.Parent then
									return
								end
								v_u_213(v223)
								v221 = v221 + 1
							end
						end
					end
				end
				if v171() then
					local v225 = v_u_6.line
					local v226 = v_u_2.Panel(v_u_167, "StoryBanner", 34, 154, 1052, 178, v225 or v_u_6.line)
					local v227 = v_u_2.Frame(v226, "Content", -6, -6, 1052, 178, v_u_6.bg)
					v227.BackgroundTransparency = 1
					v_u_34(v227, "story", 4, 4, 1044, 170, v_u_162)
					v_u_2.Frame(v227, "StoryContrast", 4, 4, 1044, 102, v_u_6.bg).BackgroundTransparency = 0.39
					local v228 = v_u_162 .. " / " .. v_u_1.Chapters[v_u_162]
					local v229 = v_u_6.silver
					v_u_2.FitText(v227, v228, 18, 12, 642, 40, 34, v229, nil, 34, "StoryMapTitle", false)
					local v230 = v163.intro
					local v231 = v_u_6.silver
					v_u_2.FitText(v227, v230, 18, 53, 642, 50, 20, v231, nil, 20, "StoryMapDescription", true)
					local v_u_232 = v_u_2.Frame(v227, "StoryEnemies", 675, 5, 370, 96, v_u_6.bg)
					v_u_232.BackgroundTransparency = 1
					local function v_u_251(p233) -- name: drawEnemies
						-- upvalues: (ref) v_u_1, (ref) v_u_158, (copy) p_u_151, (copy) v_u_232, (copy) v_u_165, (ref) v_u_6, (ref) v_u_2
						local _, v234, v235 = v_u_1.StoryAtlas.Preview(p233, v_u_158, p_u_151.gearDropRules or v_u_1.GearDropDefaults, v_u_1.DropMultiplier(p_u_151.p))
						local v236 = "SCOUT x" .. v235.normal .. "    ELITE x" .. v235.elite .. "    BOSS x" .. v235.boss
						local v237 = v_u_232
						local v238 = v_u_165 and 25 or 19
						local v239 = v_u_6.gold
						v_u_2.FitText(v237, v236, 5, 0, 360, v238, 16, v239, nil, 16, "StoryEnemyHeading", false)
						local v240 = 368 / #v234
						local v241 = math.floor(v240)
						local v242 = math.min(82, v241)
						for v243, v244 in ipairs(v234) do
							local v245 = v244.role == "boss"
							local v246 = v_u_2.Frame(v_u_232, "Enemy_" .. v244.id, (v243 - 1) * v242, v_u_165 and 26 or 24, v242 - 4, 66, v245 and v_u_6.red or (v244.role == "elite" and v_u_6.gold or v_u_6.line))
							local v247 = v_u_2.Frame(v246, "Inset", 2, 2, v242 - 8, 62, v_u_6.bg)
							local v248 = v244.id
							local v249 = v242 - 10
							local v250 = v_u_2.EnemyArt(v247, v248, 1, 4, v249, 56)
							v250.Name = "EnemyPreview"
							v250:SetAttribute("ChapterBoss", v245)
							v_u_2.Icon(v247, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_1.Enemies[v244.id].element], 0, 0, 16)
						end
					end
					if v171() then
						local v252 = v_u_8[v_u_158]
						local v253 = v_u_2.Panel(v227, "StoryDifficultyPanel", 4, 108, 1044, 66, v252 or v_u_6.line)
						local v254 = v_u_2.Frame(v253, "Content", -6, -6, 1044, 66, v_u_6.bg)
						v254.BackgroundTransparency = 1
						v254.BackgroundTransparency = 0.16
						local v255 = v_u_6.line
						local v258, _ = v_u_2.Button(v254, "<<", 14, 9, 52, 48, function()
							-- upvalues: (ref) v_u_158, (copy) v_u_169, (copy) p_u_151, (ref) v_u_162, (copy) p_u_155
							local v256 = v_u_158 + -1
							local v257 = v_u_169 == 1 and 3 or 4
							p_u_151:Story(math.clamp(v256, 1, v257), v_u_162, p_u_151.storySelectedStage, p_u_155)
						end, v255, "StoryDifficultyPrevious")
						v258.TextScaled = true
						v258.TextWrapped = true
						local v259 = Instance.new("UITextSizeConstraint")
						v_u_2.MenuCap(v259, 20)
						v259.MinTextSize = 1
						v259.Parent = v258
						local v260 = v_u_1.Difficulties[v_u_158].name
						local v261 = v_u_8[v_u_158]
						local v264, _ = v_u_2.Button(v254, v260, 72, 9, 234, 48, function()
							-- upvalues: (ref) v_u_158, (copy) v_u_169, (copy) p_u_151, (ref) v_u_162, (copy) p_u_155
							local v262 = v_u_158 + (v_u_158 == (v_u_169 == 1 and 3 or 4) and 1 - v_u_158 or 1)
							local v263 = v_u_169 == 1 and 3 or 4
							p_u_151:Story(math.clamp(v262, 1, v263), v_u_162, p_u_151.storySelectedStage, p_u_155)
						end, v261, "StoryDifficulty")
						v264.TextScaled = true
						v264.TextWrapped = true
						local v265 = Instance.new("UITextSizeConstraint")
						v_u_2.MenuCap(v265, 20)
						v265.MinTextSize = 1
						v265.Parent = v264
						local v266 = v_u_6.line
						local v269, _ = v_u_2.Button(v254, ">>", 312, 9, 52, 48, function()
							-- upvalues: (copy) v_u_169, (ref) v_u_158, (copy) p_u_151, (ref) v_u_162, (copy) p_u_155
							local v267 = v_u_158 + (v_u_169 == 1 and v_u_158 == 3 and -2 or (v_u_158 == 4 and -3 or 1))
							local v268 = v_u_169 == 1 and 3 or 4
							p_u_151:Story(math.clamp(v267, 1, v268), v_u_162, p_u_151.storySelectedStage, p_u_155)
						end, v266, "StoryDifficultyNext")
						v269.TextScaled = true
						v269.TextWrapped = true
						local v270 = Instance.new("UITextSizeConstraint")
						v_u_2.MenuCap(v270, 20)
						v270.MinTextSize = 1
						v270.Parent = v269
						local v271, v272 = v_u_1.StoryAllowed(v_u_166, v_u_158, (v_u_162 - 1) * 5 + 1)
						local v273 = "WORLD " .. v_u_169 .. " / " .. v_u_1.Difficulties[v_u_158].name .. "\n" .. ({
							"STANDARD DROPS",
							"LEGENDARY FROM SCOUTS",
							"MYTHIC FROM SCOUTS",
							"HIGHEST MYTHIC CHANCE"
						})[v_u_158]
						if v_u_162 >= 14 and p_u_151.gui:GetAttribute("ThaiText") then
							v273 = "\224\185\130\224\184\165\224\184\129 " .. v_u_169 .. " / " .. ({
								"\224\184\155\224\184\129\224\184\149\224\184\180",
								"\224\184\162\224\184\178\224\184\129",
								"\224\184\157\224\184\177\224\184\153\224\184\163\224\185\137\224\184\178\224\184\162",
								"\224\184\171\224\185\137\224\184\167\224\184\135\224\184\165\224\184\182\224\184\129"
							})[v_u_158] .. "\n" .. ({
								"\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\148\224\184\163\224\184\173\224\184\155\224\184\161\224\184\178\224\184\149\224\184\163\224\184\144\224\184\178\224\184\153",
								"\224\184\161\224\184\173\224\184\153\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153\224\185\132\224\184\148\224\185\137",
								"\224\184\161\224\184\173\224\184\153\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\161\224\184\180\224\184\152\224\184\180\224\184\132\224\185\132\224\184\148\224\185\137",
								"\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\161\224\184\180\224\184\152\224\184\180\224\184\132\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148"
							})[v_u_158]
						end
						local v274 = v271 and v_u_6.silver or v_u_6.orange
						v_u_2.FitText(v254, v271 and v273 or v272, 376, 8, 418, 49, 16, v274, nil, 16, "StoryDifficultyNote", true)
						if v_u_169 == 1 then
							local v275 = v_u_6.pink
							local v276, _ = v_u_2.Button(v254, "ABYSS / WORLD 2", 803, 9, 228, 48, function()
								-- upvalues: (copy) p_u_151, (copy) p_u_155
								p_u_151:Story(4, 10, nil, p_u_155)
							end, v275, "AbyssWorld")
							v276.TextScaled = true
							v276.TextWrapped = true
							local v277 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v277, 20)
							v277.MinTextSize = 1
							v277.Parent = v276
						else
							local v278 = v_u_162 >= 14 and "CHAPTER GEAR" or (v_u_158 == 1 and "HARD+ EXCLUSIVES" or "EXCLUSIVE RELIC")
							local v279 = v_u_6.gold
							v_u_2.FitText(v254, v278, 802, 11, 230, 43, 16, v279, nil, 16, "World2Loot", true)
						end
						local v_u_280 = {}
						local v281 = v_u_6.line
						local v282 = v_u_2.Panel(v_u_167, "StoryStageDetails", 34, 452, 752, 182, v281 or v_u_6.line)
						local v_u_283 = v_u_2.Frame(v282, "Content", -6, -6, 752, 182, v_u_6.bg)
						v_u_283.BackgroundTransparency = 1
						local v_u_284 = v170
						local v_u_285 = nil
						local v_u_286 = 0
						local function v_u_321(p_u_287) -- name: selectStage
							-- upvalues: (copy) p_u_151, (copy) v_u_214, (ref) v_u_286, (ref) v_u_284, (copy) v_u_172, (ref) v_u_158, (ref) v_u_11, (copy) v_u_232, (copy) v_u_280, (copy) v_u_283, (copy) v_u_166, (ref) v_u_1, (ref) v_u_285, (copy) v_u_164, (copy) v_u_165, (ref) v_u_6, (ref) v_u_2, (copy) v_u_251, (ref) v_u_162, (copy) p_u_155
							if p_u_151.overlay == v_u_214 then
								v_u_286 = v_u_286 + 1
								local v_u_288 = v_u_286
								if v_u_284 ~= p_u_287 then
									v_u_172.StoryPreview(p_u_287, v_u_158, 0)
								end
								v_u_284 = p_u_287
								p_u_151.storySelectedStage = p_u_287
								v_u_11.Body(p_u_151, v_u_232)
								for v289, v290 in pairs(v_u_280) do
									v290.marker.Visible = v289 == p_u_287
								end
								v_u_11.Body(p_u_151, v_u_283)
								local v_u_291 = v_u_166.story[v_u_158 .. ":" .. p_u_287] or 0
								local v_u_292, v_u_293 = v_u_1.StoryAllowed(v_u_166, v_u_158, p_u_287)
								if v_u_285 then
									v_u_285.Text = v_u_292 and "FIGHT!" or "LOCKED"
								end
								local v294 = v_u_283
								local v295 = v_u_1.StoryCode(p_u_287) .. " / " .. v_u_164[(p_u_287 - 1) % 5 + 1]
								local v296 = v_u_165 and 3 or 10
								local v297 = v_u_6.gold
								v_u_2.FitText(v294, v295, 14, v296, 410, 34, 24, v297, nil, 24, "SelectedStage", false)
								local _, v298 = v_u_1.Encounter.Story(p_u_287, v_u_158, 1)
								local v299 = v_u_1.TeamPower(v_u_166)
								local v300 = v_u_283
								local v301 = "POWER " .. v_u_2.Number(v299) .. "  /  REC " .. v_u_2.Number(v298)
								local v302 = v_u_165 and 37 or 46
								local v303 = v_u_165 and 28 or 24
								local v304 = v298 <= v299 and v_u_6.green or v_u_6.orange
								v_u_2.FitText(v300, v301, 14, v302, 411, v303, 19, v304, nil, 19, "StagePower", false)
								local v305 = v_u_1.StoryBonus(p_u_287, v_u_158, v_u_291 == 0, v_u_166)
								local v306, v307 = v_u_1.StoryGemTotal(v_u_166, p_u_287, v_u_158, v305)
								local v308 = p_u_151.gui:GetAttribute("ThaiText")
								local v309
								if v_u_291 > 0 then
									v309 = v308 and "\224\184\139\224\185\137\224\184\179 " or "REPLAY "
								else
									v309 = v308 and "\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129 " or "FIRST "
								end
								local v310 = v309 .. v_u_2.Integer(v306) .. (v308 and " \224\185\128\224\184\158\224\184\138\224\184\163 " or " GEMS ") .. "(" .. v_u_1.GemBonusLabel(v_u_166) .. ") / " .. v307 .. (v308 and " \224\185\129\224\184\163\224\185\136" or " ORE")
								local v311 = v_u_283
								local v312 = v_u_165 and 65 or 74
								local v313 = v_u_165 and 28 or 20
								local v314 = v_u_6.cyan
								v_u_2.FitText(v311, v310, 14, v312, 410, v313, 16, v314, nil, 16, "StageReward", false)
								local v315 = v_u_283
								local v316 = v_u_291 .. " / 3 STARS / KEEP EVERY HUNTER ALIVE"
								local v317 = v_u_165 and 93 or 96
								local v318 = v_u_165 and 28 or 18
								local v319 = v_u_6.gold
								v_u_2.FitText(v315, v316, 14, v317, 410, v318, 14, v319, nil, 14, "StageStars", false)
								task.spawn(function()
									-- upvalues: (copy) v_u_288, (ref) v_u_286, (ref) p_u_151, (ref) v_u_214, (ref) v_u_283, (ref) v_u_251, (copy) p_u_287, (ref) v_u_158, (ref) v_u_162, (copy) v_u_292, (copy) v_u_293, (copy) v_u_291, (ref) p_u_155
									task.wait()
									if v_u_288 == v_u_286 and (p_u_151.overlay == v_u_214 and v_u_283.Parent) then
										v_u_251(p_u_287)
										task.wait()
										if v_u_288 == v_u_286 and (p_u_151.overlay == v_u_214 and v_u_283.Parent) then
											local v320 = require(script.Parent.StoryView)
											if v_u_288 == v_u_286 and (p_u_151.overlay == v_u_214 and v_u_283.Parent) then
												v320.Choose(p_u_151, v_u_283, v_u_158, v_u_162, p_u_287, v_u_292, v_u_293, v_u_291, p_u_155)
											end
										end
									else
										return
									end
								end)
							end
						end
						local v322 = v_u_286
						local v_u_323 = v_u_284
						for v324 = 1, 5 do
							if v324 % 2 == 1 and not v171() then
								return
							end
							local v_u_325 = (v_u_162 - 1) * 5 + v324
							local v326 = v_u_166.story[v_u_158 .. ":" .. v_u_325] or 0
							local v327, v328 = v_u_1.StoryAllowed(v_u_166, v_u_158, v_u_325)
							local v329 = "StoryStage_" .. v_u_325
							local v330 = (v324 - 1) * 212 + 34
							local v331 = v327 and v_u_6.cyan or v_u_6.line
							local v332, v333 = v_u_2.Button(v_u_167, "", v330, 340, 204, 104, function()
								-- upvalues: (copy) v_u_321, (copy) v_u_325
								v_u_321(v_u_325)
							end, v331, v329)
							v332.TextScaled = true
							v332.TextWrapped = true
							local v334 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v334, 20)
							v334.MinTextSize = 1
							v334.Parent = v332
							v333:SetAttribute("Stage", v_u_325)
							v333:SetAttribute("Unlocked", v327)
							v333:SetAttribute("LockReason", v328 or "")
							local v335 = v_u_2.Frame(v333, "StageContent", -6, -6, 204, 104, v_u_6.bg)
							v335.BackgroundTransparency = 1
							local v336 = v_u_1.StoryCode(v_u_325)
							local v337 = v_u_6.gold
							v_u_2.FitText(v335, v336, 10, 4, 70, 30, 22, v337, nil, 22, "StageCode", false)
							local v338 = v324 == 5 and "BOSS" or ((v_u_162 >= 14 and 2 or 3) <= v324 and "ELITE" or "3 WAVES")
							local v339 = v324 == 5 and v_u_6.red or ((v_u_162 >= 14 and 2 or 3) <= v324 and v_u_6.gold or v_u_6.muted)
							v_u_2.FitText(v335, v338, 90, v_u_165 and 5 or 12, 104, v_u_165 and 30 or 16, 14, v339, nil, 14, "StageTag", false)
							local v340 = v_u_164[v324]
							local v341 = v_u_6.silver
							v_u_2.FitText(v335, v340, 10, 36, 184, 34, 15, v341, nil, 15, "StageName", true)
							v_u_43(v335, v326, 10, 74, 20)
							local v342 = v_u_2.Frame(v335, "SelectedStageMarker", 3, 3, 198, 3, v_u_6.gold)
							v342.Visible = false
							if not v327 then
								local v343 = v_u_6.muted
								v_u_2.FitText(v335, "LOCKED", 103, v_u_165 and 70 or 74, 91, v_u_165 and 29 or 20, 13, v343, nil, 13, "StageLocked", false)
							end
							v_u_280[v_u_325] = {
								["marker"] = v342
							}
						end
						if v171() then
							local v344 = v_u_1.StoryAllowed(v_u_166, v_u_158, v_u_323) and "FIGHT!" or "LOCKED"
							local function v347()
								-- upvalues: (ref) v_u_1, (copy) v_u_166, (ref) v_u_158, (ref) v_u_323, (copy) p_u_151
								local v345, v346 = v_u_1.StoryAllowed(v_u_166, v_u_158, v_u_323)
								if v345 then
									p_u_151:StartBattle({
										["mode"] = "story",
										["stage"] = nil,
										["diff"] = nil,
										["stage"] = v_u_323,
										["diff"] = v_u_158
									})
								else
									p_u_151:Toast(v346, true)
								end
							end
							local v348 = v_u_6.gold
							local v349, _ = v_u_2.Button(v_u_167, v344, 804, 452, 282, 96, v347, v348, "StoryFight")
							v349.TextScaled = true
							v349.TextWrapped = true
							local v350 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v350, 20)
							v350.MinTextSize = 1
							v350.Parent = v349
							v_u_285 = v349
							v_u_285:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize = 44
							local v_u_351 = v_u_1.StoryAutoMode(v_u_166.settings)
							local v352 = v_u_351 == "repeat" and v_u_6.purple or (v_u_351 == "next" and v_u_6.green or v_u_6.line)
							local v353 = "AUTO: " .. string.upper(v_u_351)
							local function v354()
								-- upvalues: (copy) p_u_151, (ref) v_u_1, (copy) v_u_351, (copy) v_u_283, (ref) v_u_158, (ref) v_u_162, (ref) v_u_323, (copy) p_u_155
								p_u_151:Request("Setting", {
									["key"] = "storyAuto",
									["value"] = nil,
									["value"] = v_u_1.StoryAutoCycle[v_u_351]
								}, function()
									-- upvalues: (ref) v_u_283, (ref) p_u_151, (ref) v_u_158, (ref) v_u_162, (ref) v_u_323, (ref) p_u_155
									if v_u_283.Parent and p_u_151.modalPage == "story" then
										p_u_151:Story(v_u_158, v_u_162, v_u_323, p_u_155)
									end
								end)
							end
							local v355, _ = v_u_2.Button(v_u_167, v353, 804, 554, 282, 42, v354, v352, "StoryAuto")
							v355.TextScaled = true
							v355.TextWrapped = true
							local v356 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v356, 20)
							v356.MinTextSize = 1
							v356.Parent = v355
							local v357 = v_u_2.Bar(v_u_167, 804, v_u_165 and 600 or 604, 282, v_u_165 and 27 or 22, v_u_1.StoryStars(v_u_166, v_u_158, v_u_162), 15, v_u_6.gold)
							local v358 = v_u_1.StoryStars(v_u_166, v_u_158, v_u_162) .. " / 15 MAP STARS"
							local v359 = v_u_6.silver
							v_u_2.FitText(v357, v358, 3, 0, 276, v_u_165 and 27 or 22, 13, v359, nil, 13, "MapStarProgress", false)
							local v360 = v_u_6.muted
							v_u_2.FitText(v_u_167, "3 STARS = NOBODY FALLS", 804, v_u_165 and 628 or 630, 282, v_u_165 and 26 or 16, 13, v360, nil, 13, "StoryStarHint", false)
							if v171() then
								if v322 == 0 then
									v_u_321(v_u_323)
								end
								task.spawn(function()
									-- upvalues: (copy) p_u_151, (copy) v_u_214, (copy) v_u_224
									task.wait()
									if p_u_151.overlay == v_u_214 then
										task.wait()
										if p_u_151.overlay == v_u_214 then
											task.wait()
											if p_u_151.overlay == v_u_214 then
												v_u_224()
											end
										else
											return
										end
									else
										return
									end
								end)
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
			else
				return
			end
		else
			return
		end
	end
	function p61.Raid(p_u_361, p362, p363) -- name: Raid
		-- upvalues: (ref) v_u_1, (ref) v_u_51, (ref) v_u_8, (ref) v_u_6, (ref) v_u_2, (ref) v_u_34, (ref) v_u_25
		if p_u_361.p then
			local v364 = v_u_1.RaidBosses[p362] and p362 or (p_u_361.raidSelectedHero or "shadow")
			local v_u_365 = not v_u_1.RaidBosses[v364] and "shadow" or v364
			local v366 = tonumber(p363) or (p_u_361.raidSelectedDifficulty or 1)
			local v367 = math.floor(v366)
			local v368 = #v_u_1.RaidDifficulties
			local v_u_369 = math.clamp(v367, 1, v368)
			p_u_361.raidSelectedHero = v_u_365
			p_u_361.raidSelectedDifficulty = v_u_369
			local v370 = p_u_361.p
			local v371 = v_u_51(p_u_361, "RAID BOSS", 1120, 664, function()
				-- upvalues: (copy) p_u_361
				p_u_361:Modes()
			end)
			p_u_361.modalPage = "raid"
			local v_u_372 = v_u_1.RaidBosses[v_u_365]
			local v_u_373 = v_u_1.RaidDifficulties[v_u_369]
			local v374 = v_u_8[v_u_373.id]
			for v375, v_u_376 in ipairs({ "shadow", "regressor" }) do
				local v377 = "RaidBoss_" .. v_u_376
				local v378 = v_u_1.RaidBosses[v_u_376].name
				local v379 = 20 + (v375 - 1) * 238
				local v380 = v_u_365 == v_u_376 and v_u_6.purple or v_u_6.line
				local v381, _ = v_u_2.Button(v371, v378, v379, 40, 232, 42, function()
					-- upvalues: (copy) p_u_361, (copy) v_u_376, (copy) v_u_369
					p_u_361:Raid(v_u_376, v_u_369)
				end, v380, v377)
				v381.TextScaled = true
				v381.TextWrapped = true
				local v382 = Instance.new("UITextSizeConstraint")
				v_u_2.MenuCap(v382, 20)
				v382.MinTextSize = 1
				v382.Parent = v381
			end
			local v383 = v_u_6.line
			local v384 = v_u_2.Panel(v371, "RaidBossWell", 20, 88, 470, 284, v383 or v_u_6.line)
			local v385 = v_u_2.Frame(v384, "Content", -6, -6, 470, 284, v_u_6.bg)
			v385.BackgroundTransparency = 1
			v_u_34(v385, "raid", 4, 4, 462, 276)
			local v386 = v_u_372.enemy
			v_u_2.EnemyArt(v385, v386, 85, 15, 300, 250).Name = "EnemyPreview"
			v_u_2.Icon(v385, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_1.Enemies[v_u_372.enemy].element], 12, 12, 30)
			local v387 = v_u_372.name
			local v388 = v_u_6.red
			v_u_2.FitText(v371, v387, 20, 378, 470, 34, 28, v388, nil, 28, "RaidBossName", false)
			local function v400()
				-- upvalues: (copy) p_u_361, (ref) v_u_365, (copy) v_u_369, (copy) v_u_372, (ref) v_u_1, (copy) v_u_373, (ref) v_u_6, (ref) v_u_2
				local v389 = p_u_361:ReferenceModal("BOSS INFO + DROPS", 780, 510, function()
					-- upvalues: (ref) p_u_361, (ref) v_u_365, (ref) v_u_369
					p_u_361:Raid(v_u_365, v_u_369)
				end)
				local v390 = v_u_372.name .. "\n\nA single boss uses RIFT ERUPTION against the team.\nMedal chance per win: " .. v_u_1.DropPercent(v_u_373.medalRate) .. " each.\n\n" .. v_u_373.name .. " BONUS\n" .. v_u_1.BattleGems(p_u_361.p, v_u_1.Raid.Gems(v_u_365, v_u_373)) .. " GEMS / " .. v_u_373.ore .. " ORE / " .. v_u_1.RaidScrollText(v_u_373.id)
				local v391 = v_u_6.silver
				v_u_2.FitText(v389, v390, 28, 58, 724, 295, 22, v391, nil, 22, "RaidInformation", true)
				local function v392()
					-- upvalues: (ref) p_u_361
					p_u_361:DropRates()
				end
				local v393 = v_u_6.blue
				local v394, _ = v_u_2.Button(v389, "DROP RATES", 28, 386, 348, 62, v392, v393, "RaidOpenDropRates")
				v394.TextScaled = true
				v394.TextWrapped = true
				local v395 = Instance.new("UITextSizeConstraint")
				v_u_2.MenuCap(v395, 20)
				v395.MinTextSize = 1
				v395.Parent = v394
				local function v396()
					-- upvalues: (ref) p_u_361, (ref) v_u_365
					p_u_361.heroReturn = "raid"
					p_u_361:Hero(v_u_365, false)
				end
				local v397 = v_u_6.purple
				local v398, _ = v_u_2.Button(v389, "VIEW HUNTER", 390, 386, 362, 62, v396, v397, "RaidViewMedalHunter")
				v398.TextScaled = true
				v398.TextWrapped = true
				local v399 = Instance.new("UITextSizeConstraint")
				v_u_2.MenuCap(v399, 20)
				v399.MinTextSize = 1
				v399.Parent = v398
			end
			local v401 = v_u_6.blue
			local v402, _ = v_u_2.Button(v371, "BOSS INFO + DROPS", 105, 420, 300, 46, v400, v401, "RaidBossMore")
			v402.TextScaled = true
			v402.TextWrapped = true
			local v403 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v403, 20)
			v403.MinTextSize = 1
			v403.Parent = v402
			local v404 = v_u_6.gold
			v_u_2.FitText(v371, "DIFFICULTY", 520, 42, 580, 24, 20, v404, nil, 20, "RaidDifficultyHeading", false)
			local v405 = v_u_369 > 1 and v_u_8[v_u_1.RaidDifficulties[v_u_369 - 1].id] or v_u_6.line
			local v409, _ = v_u_2.Button(v371, "<<", 520, 72, 52, 300, function()
				-- upvalues: (copy) p_u_361, (ref) v_u_365, (copy) v_u_369
				local v406 = p_u_361
				local v407 = v_u_365
				local v408 = v_u_369 - 1
				v406:Raid(v407, (math.max(1, v408)))
			end, v405, "RaidDifficultyPrevious")
			v409.TextScaled = true
			v409.TextWrapped = true
			local v410 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v410, 20)
			v410.MinTextSize = 1
			v410.Parent = v409
			local function v415()
				-- upvalues: (copy) p_u_361, (ref) v_u_365, (ref) v_u_1, (copy) v_u_369
				local v411 = p_u_361
				local v412 = v_u_365
				local v413 = #v_u_1.RaidDifficulties
				local v414 = v_u_369 + 1
				v411:Raid(v412, (math.min(v413, v414)))
			end
			local v416 = v_u_369 < #v_u_1.RaidDifficulties and v_u_8[v_u_1.RaidDifficulties[v_u_369 + 1].id] or v_u_6.line
			local v417, _ = v_u_2.Button(v371, ">>", 1048, 72, 52, 300, v415, v416, "RaidDifficultyNext")
			v417.TextScaled = true
			v417.TextWrapped = true
			local v418 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v418, 20)
			v418.MinTextSize = 1
			v418.Parent = v417
			local v419 = v_u_2.Panel(v371, "RaidDifficultyCard", 580, 72, 460, 300, v374 or v_u_6.line)
			local v420 = v_u_2.Frame(v419, "Content", -6, -6, 460, 300, v_u_6.bg)
			v420.BackgroundTransparency = 1
			v420:SetAttribute("Difficulty", v_u_373.id)
			local v421 = v_u_373.name
			local v422 = v_u_6.silver
			v_u_2.FitText(v420, v421, 18, 13, 260, 30, 25, v422, nil, 25, "RaidDifficultyName", false)
			for v_u_423, v424 in ipairs(v_u_1.RaidDifficulties) do
				v_u_25(v420, "RaidDifficulty_" .. v424.id, "", 340 + (v_u_423 - 1) * 33, 16, 26, 26, function()
					-- upvalues: (copy) p_u_361, (ref) v_u_365, (copy) v_u_423
					p_u_361:Raid(v_u_365, v_u_423)
				end, v_u_423 == v_u_369 and v374 and v374 or v_u_6.line):SetAttribute("Difficulty", v424.id)
			end
			local v425 = v_u_1.Difficulties[v_u_373.id].mult
			local v426 = {}
			local v427 = {}
			local v428 = v_u_2.Number
			local v429 = 1500 * v425
			__set_list(v427, 1, {"HP", "BOSS HP", v428((math.floor(v429)))})
			local v430 = {}
			local v431 = v_u_2.Number
			local v432 = 35 * v425
			__set_list(v430, 1, {"ATK", "BOSS ATK", v431((math.floor(v432)))})
			__set_list(v426, 1, {v427, v430, { "SPECIAL", "GEMS BONUS", v_u_2.Integer(v_u_1.BattleGems(p_u_361.p, v_u_1.Raid.Gems(v_u_365, v_u_373))) }, { "ENERGY", "XP SCROLLS", v_u_1.RaidScrollText(v_u_373.id) }})
			for v433, v434 in ipairs(v426) do
				v_u_2.StatIcon(v420, v434[1], 17, 56 + (v433 - 1) * 34, 24)
				local v435 = "RaidStatName" .. v433
				local v436 = v434[2]
				local v437 = 56 + (v433 - 1) * 34
				local v438 = v_u_6.muted
				v_u_2.FitText(v420, v436, 50, v437, 192, 26, 16, v438, nil, 16, v435, false)
				local v439 = "RaidStatValue" .. v433
				local v440 = v434[3]
				local v441 = 56 + (v433 - 1) * 34
				local v442 = v_u_6.cyan
				v_u_2.FitText(v420, v440, 251, v441, 191, 26, 19, v442, nil, 19, v439, false)
			end
			local v443 = p_u_361.gearDropRules or v_u_1.GearDropDefaults
			local v444 = v_u_1.DropMultiplier(v370)
			local v445 = v_u_1.GearDropOdds({
				["mode"] = "raid",
				["waveBoss"] = true,
				["diff"] = nil,
				["diff"] = v_u_373.id
			}, v443, v444)
			local v446 = p_u_361.gui:GetAttribute("ThaiText")
			local v_u_447 = (v446 and "\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 " or "GEAR DROP ") .. v_u_1.DropPercent(v445) .. " (\195\151" .. v444 .. ")"
			local v448 = v_u_447 .. (v446 and " / \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141 " or " / MEDAL ") .. v_u_1.DropPercent(v_u_373.medalRate)
			local v449 = v_u_6.gold
			v_u_2.FitText(v420, v448, 18, 204, 424, 29, 16, v449, nil, 16, "RaidGearChance", true)
			local v450 = v_u_1.Heroes[v_u_365].name .. " MEDAL"
			local v451 = v_u_6.purple
			v_u_2.FitText(v420, v450, 18, 244, 424, 36, 17, v451, nil, 17, "RaidMedalName", true)
			local v452 = v_u_6.line
			local v453 = v_u_2.Panel(v371, "RaidTeamPower", 520, 390, 580, 58, v452 or v_u_6.line)
			local v454 = v_u_2.Frame(v453, "Content", -6, -6, 580, 58, v_u_6.bg)
			v454.BackgroundTransparency = 1
			v_u_2.Icon(v454, v_u_1.Assets.Glyphs, 4, 8, 12, 29)
			local v455 = "YOUR TEAM POWER  " .. v_u_2.Number(v_u_1.TeamPower(v370))
			local v456 = v_u_6.gold
			v_u_2.FitText(v454, v455, 47, 10, 512, 34, 21, v456, nil, 21, "RaidPower", false)
			local v457 = v_u_6.gold
			local v458, _ = v_u_2.Button(v371, "PLAY SOLO", 20, 486, 352, 70, function()
				-- upvalues: (copy) p_u_361, (ref) v_u_365, (copy) v_u_373
				p_u_361:StartBattle({
					["mode"] = "raid",
					["raidHero"] = nil,
					["diff"] = nil,
					["raidHero"] = v_u_365,
					["diff"] = v_u_373.id
				})
			end, v457, "RaidPlaySolo")
			v458.TextScaled = true
			v458.TextWrapped = true
			local v459 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v459, 20)
			v459.MinTextSize = 1
			v459.Parent = v458
			local v460 = v_u_6.green
			local v461, _ = v_u_2.Button(v371, "EDIT TEAM", 384, 486, 352, 70, function()
				-- upvalues: (copy) p_u_361
				p_u_361:EditModeTeam("raid")
			end, v460, "RaidEditTeam")
			v461.TextScaled = true
			v461.TextWrapped = true
			local v462 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v462, 20)
			v462.MinTextSize = 1
			v462.Parent = v461
			local function v466()
				-- upvalues: (copy) p_u_361, (ref) v_u_365, (copy) v_u_369, (ref) v_u_2, (ref) v_u_1, (copy) v_u_373, (copy) v_u_447, (ref) v_u_6
				local v463 = p_u_361:ReferenceModal("RAID REWARDS", 760, 440, function()
					-- upvalues: (ref) p_u_361, (ref) v_u_365, (ref) v_u_369
					p_u_361:Raid(v_u_365, v_u_369)
				end)
				v_u_2.Portrait(v463, v_u_365, 30, 65, 180, false)
				local v464 = "MEDAL " .. v_u_1.DropPercent(v_u_373.medalRate) .. " EACH\n\n" .. v_u_1.BattleGems(p_u_361.p, v_u_1.Raid.Gems(v_u_365, v_u_373)) .. " GEMS\n" .. v_u_373.ore .. " ORE\n" .. v_u_1.RaidScrollText(v_u_373.id) .. "\n" .. v_u_447
				local v465 = v_u_6.gold
				v_u_2.FitText(v463, v464, 250, 65, 474, 285, 23, v465, nil, 23, "RaidRewards", true)
			end
			local v467 = v_u_6.blue
			local v468, _ = v_u_2.Button(v371, "VIEW REWARDS", 748, 486, 352, 70, v466, v467, "RaidViewRewards")
			v468.TextScaled = true
			v468.TextWrapped = true
			local v469 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v469, 20)
			v469.MinTextSize = 1
			v469.Parent = v468
			local v470 = v_u_6.muted
			v_u_2.FitText(v371, "SOLO USES YOUR EQUIPPED TEAM\nCO-OP IS NOT AVAILABLE IN THIS BUILD", 20, 564, 352, 48, 14, v470, nil, 14, "RaidSoloNote", true)
			local v471 = "AUTO / " .. (v370.settings.auto and "ON" or "OFF")
			local v472 = v370.settings.auto and v_u_6.green or v_u_6.line
			local v473, _ = v_u_2.Button(v371, v471, 384, 562, 352, 44, function()
				-- upvalues: (copy) p_u_361, (ref) v_u_365, (copy) v_u_369
				p_u_361:Request("Setting", {
					["key"] = "auto",
					["value"] = nil,
					["value"] = not p_u_361.p.settings.auto
				}, function()
					-- upvalues: (ref) p_u_361, (ref) v_u_365, (ref) v_u_369
					p_u_361:Raid(v_u_365, v_u_369)
				end)
			end, v472, "RaidAuto")
			v473.TextScaled = true
			v473.TextWrapped = true
			local v474 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v474, 20)
			v474.MinTextSize = 1
			v474.Parent = v473
			local v475 = "RAIDS WON: " .. (v370.stats.raids or 0)
			local v476 = v_u_6.cyan
			v_u_2.FitText(v371, v475, 748, 572, 352, 27, 17, v476, nil, 17, "RaidWins", false)
		end
	end
	function p61.Element(p_u_477, p478) -- name: Element
		-- upvalues: (ref) v_u_1, (ref) v_u_51, (ref) v_u_2, (ref) v_u_6, (ref) v_u_34
		if p_u_477.p then
			if p_u_477.modalPage == "inventory" or p_u_477.modalPage == "inventory_mobile" then
				p_u_477.elementFromBag = true
			elseif p_u_477.modalPage == "modes" or not p_u_477.modalPage then
				p_u_477.elementFromBag = false
			end
			local v479 = v_u_1.ElementBosses[p478] and p478 or (p_u_477.elementSelected or "fire")
			local v_u_480 = not v_u_1.ElementBosses[v479] and "fire" or v479
			p_u_477.elementSelected = v_u_480
			local v481 = p_u_477.p
			local v482 = v_u_51(p_u_477, "ELEMENTAL RUSH", 1100, 660, function()
				-- upvalues: (copy) p_u_477
				if p_u_477.elementFromBag then
					p_u_477:Inventory()
				else
					p_u_477:Modes()
				end
			end)
			p_u_477.modalPage = "element"
			v_u_1.WatchGemPreview(p_u_477, function()
				-- upvalues: (copy) p_u_477, (ref) v_u_480
				p_u_477:Element(v_u_480)
			end)
			local v483 = v_u_2.MenuSteps(p_u_477)
			if v483() then
				local v_u_484 = v_u_480
				for v485, v_u_486 in ipairs(v_u_1.Elements) do
					local v487 = "ElementTab_" .. v_u_486
					local v488 = v_u_1.Enemies[v_u_1.ElementBosses[v_u_486]].name
					local v489 = 56 + (v485 - 1) * 50
					local v490 = v_u_486 == v_u_484 and v_u_6.gold or v_u_6.line
					local v491, v492 = v_u_2.Button(v482, v488, 20, v489, 160, 44, function()
						-- upvalues: (copy) p_u_477, (copy) v_u_486
						p_u_477:Element(v_u_486)
					end, v490, v487)
					v491.TextScaled = true
					v491.TextWrapped = true
					local v493 = Instance.new("UITextSizeConstraint")
					v_u_2.MenuCap(v493, 20)
					v493.MinTextSize = 1
					v493.Parent = v491
					v491.Text = ""
					local v494 = v_u_1.Enemies[v_u_1.ElementBosses[v_u_486]].name
					local v495 = v_u_6.silver
					v_u_2.FitText(v492, v494, 24, 0, 122, 32, 15, v495, nil, 15, "ElementTabName", true)
					v_u_2.Icon(v492, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_486], 0, -2, 20)
				end
				for v496, v497 in ipairs(v_u_1.Elements) do
					if v_u_1.ElementRelicProgress(v481, v497) < v_u_1.ElementRelicCost then
						continue
					end
					v_u_2.Frame(v482, "RelicReady_" .. v497, 181, 73 + (v496 - 1) * 50, 9, 9, v_u_6.green)
				end
				if v483() then
					local v_u_498 = v_u_2.Frame(v482, "ElementPage", 194, 56, 890, 570, v_u_6.bg)
					v_u_498.BackgroundTransparency = 1
					local v499 = v_u_6.line
					local v500 = v_u_2.Panel(v_u_498, "ElementBossWell", 0, 0, 330, 300, v499 or v_u_6.line)
					local v501 = v_u_2.Frame(v500, "Content", -6, -6, 330, 300, v_u_6.bg)
					v501.BackgroundTransparency = 1
					v_u_34(v501, "element", 4, 4, 322, 292)
					local v_u_502 = v_u_1.ElementBosses[v_u_484]
					v_u_2.EnemyArt(v501, v_u_502, 24, 17, 282, 268).Name = "EnemyPreview"
					local v_u_503 = v_u_1.Counter(v_u_484)
					local v504, v505 = v_u_1.ValidateElementEntry(v481, v_u_484)
					local v_u_506 = v_u_1.ElementDomains[v_u_484]
					local v507 = v_u_1.Enemies[v_u_502].name
					local v508 = v_u_6.gold
					v_u_2.FitText(v_u_498, v507, 346, 0, 530, 36, 27, v508, nil, 27, "ElementBossName", false)
					v_u_2.Icon(v_u_498, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_484], 346, 42, 28)
					local v509 = string.upper(v_u_484) .. " / BRING " .. string.upper(v_u_503)
					local v510 = v_u_6.cyan
					v_u_2.FitText(v_u_498, v509, 384, 40, 486, 26, 18, v510, nil, 18, "ElementName", false)
					local v511 = "ALL HUNTERS MUST USE " .. string.upper(v_u_503)
					local v512 = v_u_6.silver
					v_u_2.FitText(v_u_498, v511, 346, 71, 526, 26, 18, v512, nil, 18, "ElementRequirement", false)
					local v513 = "DOMAIN AT 70% HP / " .. v_u_506.name
					local v514 = v_u_6.gold
					v_u_2.FitText(v_u_498, v513, 346, 100, 526, 28, 16, v514, nil, 16, "ElementDomainHeading", true)
					local v515 = v_u_506.text
					local v516 = v_u_6.silver
					v_u_2.FitText(v_u_498, v515, 346, 129, 526, 49, 15, v516, nil, 15, "ElementDomainRule", true)
					local v_u_517 = p_u_477.gui:GetAttribute("ThaiText")
					local v_u_518 = require(script.Parent.ElementRepeatUI)
					local v519 = (v_u_517 and "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136 " or "KEYS ") .. (v481.elementKeys or 0) .. (v_u_517 and "  \226\128\162  \224\185\131\224\184\138\224\185\137 1 \224\184\148\224\184\173\224\184\129\224\184\149\224\185\136\224\184\173\224\184\163\224\184\173\224\184\154 \224\185\132\224\184\161\224\185\136\224\184\136\224\184\179\224\184\129\224\184\177\224\184\148\224\184\149\224\185\136\224\184\173\224\184\167\224\184\177\224\184\153" or "  /  1 PER FIGHT  /  NO DAILY LIMIT")
					local v520 = v_u_6.cyan
					v_u_2.FitText(v_u_498, v519, 346, 229, 527, 26, 17, v520, nil, 17, "ElementKeys", true)
					local v_u_521, v_u_522 = v_u_1.ElementRelicProgress(v481, v_u_484)
					local v_u_523 = v_u_1.ElementRelicCost
					local v_u_524 = v_u_523 <= v_u_521
					local v_u_525 = v_u_1.ElementRelic(v_u_484)
					local v526 = v_u_524 and v_u_6.green or v_u_6.line
					local v527 = v_u_2.Panel(v482, "ElementRelicCard", 20, 310, 160, 184, v526 or v_u_6.line)
					local v_u_528 = v_u_2.Frame(v527, "Content", -6, -6, 160, 184, v_u_6.bg)
					v_u_528.BackgroundTransparency = 1
					local v529 = v_u_6.gold
					v_u_2.FitText(v_u_528, v_u_517 and "\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 Secret" or "SECRET GEAR", 6, 7, 148, 22, 17, v529, nil, 17, "ElementRelicTitle", false).TextXAlignment = Enum.TextXAlignment.Center
					v_u_2.GearArt(v_u_528, v_u_525, 42, 33, 76)
					local v530 = v_u_521 .. " / " .. v_u_523
					local v531 = v_u_524 and v_u_6.green or v_u_6.silver
					v_u_2.FitText(v_u_528, v530, 5, 112, 150, 26, 19, v531, nil, 19, "ElementRelicWins", false).TextXAlignment = Enum.TextXAlignment.Center
					v_u_2.Bar(v_u_528, 12, 139, 136, 10, v_u_521, v_u_523, v_u_524 and v_u_6.green or v_u_6.cyan)
					local v532 = v_u_6.cyan
					v_u_2.FitText(v_u_528, v_u_517 and "\224\184\138\224\184\153\224\184\176\224\184\170\224\184\176\224\184\170\224\184\161\224\184\130\224\185\137\224\184\178\224\184\161\224\184\167\224\184\177\224\184\153" or "WINS CARRY OVER", 6, 152, 148, 24, 14, v532, nil, 14, "ElementRelicHint", true).TextXAlignment = Enum.TextXAlignment.Center
					local function v539() -- name: claimRelic
						-- upvalues: (copy) p_u_477, (copy) v_u_528, (ref) v_u_484, (copy) v_u_524, (copy) v_u_523, (copy) v_u_521, (copy) v_u_517, (copy) v_u_522, (copy) v_u_525
						if p_u_477.busy or (not p_u_477.p or (not v_u_528.Parent or p_u_477.elementSelected ~= v_u_484)) then
							return
						elseif v_u_524 then
							local v_u_533 = p_u_477.overlay
							local v_u_534 = p_u_477.menuBuild
							p_u_477:Request("ClaimElementRelic", {
								["element"] = v_u_484,
								["claim"] = v_u_522
							}, function(p535)
								-- upvalues: (ref) v_u_517, (ref) p_u_477, (ref) v_u_525, (copy) v_u_533, (copy) v_u_534, (ref) v_u_484
								local v536
								if p535.stored then
									v536 = v_u_517 and "\224\184\170\224\185\136\224\184\135\224\185\128\224\184\130\224\185\137\224\184\178\224\184\132\224\184\165\224\184\177\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167" or "SENT TO STORAGE"
								else
									v536 = v_u_517 and "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\129\224\184\165\224\185\137\224\184\167" or "SENT TO BAG"
								end
								p_u_477:Toast(v_u_525.name .. " / " .. v536)
								if p_u_477.overlay == v_u_533 and (p_u_477.menuBuild == v_u_534 and (p_u_477.modalPage == "element" and p_u_477.elementSelected == v_u_484)) then
									p_u_477:Element(v_u_484)
								end
							end, function(p537)
								-- upvalues: (ref) v_u_517, (ref) p_u_477, (copy) v_u_533, (copy) v_u_534, (ref) v_u_484
								if v_u_517 then
									p537 = p537 == "GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE" and "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\129\224\184\165\224\184\176\224\184\132\224\184\165\224\184\177\224\184\135\224\185\128\224\184\149\224\185\135\224\184\161 \224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\129\224\184\165\224\184\129\224\184\162\224\184\177\224\184\135\224\184\173\224\184\162\224\184\185\224\185\136" or (p537 == "ELEMENT REWARD ALREADY CLAIMED" and "\224\185\129\224\184\165\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\185\129\224\184\165\224\185\137\224\184\167" or (p537 == "NOT ENOUGH ELEMENT WINS" and "\224\184\138\224\184\153\224\184\176\224\184\170\224\184\176\224\184\170\224\184\161\224\184\152\224\184\178\224\184\149\224\184\184\224\184\153\224\184\181\224\185\137\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\132\224\184\163\224\184\154" or p537))
								end
								p_u_477:Toast(p537, true)
								if p_u_477.overlay == v_u_533 and (p_u_477.menuBuild == v_u_534 and (p_u_477.modalPage == "element" and p_u_477.elementSelected == v_u_484)) then
									p_u_477:Element(v_u_484)
								end
							end)
						else
							local v538 = v_u_523 - v_u_521
							p_u_477:Toast(v_u_517 and "\224\184\138\224\184\153\224\184\176\224\184\152\224\184\178\224\184\149\224\184\184\224\184\153\224\184\181\224\185\137\224\184\173\224\184\181\224\184\129 " .. v538 .. " \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\129\224\184\165\224\184\129\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 Secret" or v538 .. (v538 == 1 and " MORE WIN" or " MORE WINS") .. " HERE FOR SECRET GEAR")
						end
					end
					local v540
					if v_u_524 then
						v540 = v_u_517 and "\224\185\129\224\184\165\224\184\129 1 \224\184\138\224\184\180\224\185\137\224\184\153" or "CLAIM 1"
					else
						v540 = v_u_517 and "\224\184\167\224\184\180\224\184\152\224\184\181\224\185\129\224\184\165\224\184\129" or "HOW TO GET"
					end
					local v541 = v_u_524 and v_u_6.green or v_u_6.blue
					local v542, _ = v_u_2.Button(v482, v540, 20, 498, 160, 50, v539, v541, "ElementRelicClaim")
					v542.TextScaled = true
					v542.TextWrapped = true
					local v543 = Instance.new("UITextSizeConstraint")
					v_u_2.MenuCap(v543, 20)
					v543.MinTextSize = 1
					v543.Parent = v542
					v_u_2.Icon(v482, v_u_1.Assets.ElementKey, 0, 22, 554, 34)
					local v544 = (v_u_517 and "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136 " or "KEYS ") .. (v481.elementKeys or 0)
					local v545 = v_u_6.gold
					v_u_2.FitText(v482, v544, 57, 557, 122, 28, 17, v545, nil, 17, "ElementKeyCount", false)
					local v546 = v_u_6.muted
					v_u_2.FitText(v482, v_u_517 and "\224\185\131\224\184\138\224\185\137\224\184\151\224\184\181\224\184\161\224\184\152\224\184\178\224\184\149\224\184\184\224\184\151\224\184\181\224\185\136\224\184\138\224\184\153\224\184\176\224\184\151\224\184\178\224\184\135" or "USE THE COUNTER ELEMENT", 20, 591, 160, 46, 14, v546, nil, 14, "ElementTeamRule", true).TextXAlignment = Enum.TextXAlignment.Center
					local function v_u_554() -- name: elementMore
						-- upvalues: (copy) p_u_477, (ref) v_u_484, (ref) v_u_2, (ref) v_u_1, (copy) v_u_502, (copy) v_u_503, (copy) v_u_506, (ref) v_u_6, (copy) v_u_554
						local v547 = p_u_477:ReferenceModal("ELEMENTAL RUSH RULES", 760, 558, function()
							-- upvalues: (ref) p_u_477, (ref) v_u_484
							p_u_477:Element(v_u_484)
						end)
						p_u_477.modalPage = "element_info"
						v_u_2.Icon(v547, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_484], 28, 58, 68)
						local v548 = v_u_1.Enemies[v_u_502].name .. " / " .. string.upper(v_u_484) .. "\nBring 1-4 " .. string.upper(v_u_503) .. " hunters. Entry costs 1 key.\nBOSS HP " .. v_u_2.Integer(v_u_1.Encounter.Elements[v_u_484].hp) .. "  /  ATK " .. v_u_1.Encounter.Elements[v_u_484].atk .. "\nAT 70% HP: " .. v_u_506.name .. "\n" .. v_u_506.text .. "\n\nCOLLAPSE: 3.5s charge. Interrupt with stun, freeze or damage equal to 1.5% of boss max HP.\n\nKEYS: Infinite wave drops (0.1%) / Guild Shop (15 tokens, 10 daily).\nVICTORY: " .. v_u_1.SingleWinGems(p_u_477.p, "element") .. " GEMS / " .. v_u_1.SingleWaveWins.element.ore .. " ORE / 10 CREST TOKENS. No daily limit."
						local v549 = v_u_6.silver
						v_u_2.FitText(v547, v548, 120, 58, 608, 286, 17, v549, nil, 17, "ElementInformation", true)
						require(script.Parent.BossDropPreview).ElementInfo(p_u_477, v547, v_u_484, v_u_554)
						local function v550()
							-- upvalues: (ref) p_u_477
							p_u_477:EditModeTeam("element")
						end
						local v551 = v_u_6.blue
						local v552, _ = v_u_2.Button(v547, "EDIT TEAM", 28, 480, 704, 62, v550, v551, "ElementEditTeamInfo")
						v552.TextScaled = true
						v552.TextWrapped = true
						local v553 = Instance.new("UITextSizeConstraint")
						v_u_2.MenuCap(v553, 20)
						v553.MinTextSize = 1
						v553.Parent = v552
					end
					local v555 = v_u_6.blue
					local v556, _ = v_u_2.Button(v_u_498, "MORE INFO", 346, 260, 256, 38, v_u_554, v555, "ElementMore")
					v556.TextScaled = true
					v556.TextWrapped = true
					local v557 = Instance.new("UITextSizeConstraint")
					v_u_2.MenuCap(v557, 20)
					v557.MinTextSize = 1
					v557.Parent = v556
					if v483() then
						local v558 = v_u_1.BossView(v481, "element", v_u_484)
						p_u_477:BossTeamButton(v_u_498, "element", v_u_484, 0, 302, 602, 38, function()
							-- upvalues: (copy) p_u_477, (ref) v_u_484
							p_u_477:Element(v_u_484)
						end)
						local v559 = v_u_6.blue
						local v560, _ = v_u_2.Button(v_u_498, "EDIT TEAM", 612, 302, 268, 38, function()
							-- upvalues: (copy) p_u_477
							p_u_477:EditModeTeam("element")
						end, v559, "ElementEditTeam")
						v560.TextScaled = true
						v560.TextWrapped = true
						local v561 = Instance.new("UITextSizeConstraint")
						v_u_2.MenuCap(v561, 20)
						v561.MinTextSize = 1
						v561.Parent = v560
						local v562 = v558.teams[v558.teamSlot]
						local v563 = v_u_2.Frame(v_u_498, "ElementFighters", 0, 342, 780, 130, v_u_6.bg)
						v563.BackgroundTransparency = 1
						for v564 = 1, 4 do
							local v_u_565 = v562[v564]
							local v566
							if v_u_565 then
								v566 = v481.heroes[v_u_565]
							else
								v566 = v_u_565
							end
							local v567
							if v_u_565 then
								v567 = v_u_1.HasElement(v_u_1.Heroes[v_u_565], v_u_503)
							else
								v567 = v_u_565
							end
							if v564 == 3 and not v483() then
								return
							end
							local v568 = "ElementHunter" .. v564
							local v569 = (v564 - 1) * 128
							local v570 = v_u_6.panel:Lerp(v_u_6.bg, 0.23)
							local v571, v572 = v_u_2.Button(v563, "", v569, 0, 120, 126, function()
								-- upvalues: (copy) v_u_565, (copy) p_u_477
								if v_u_565 then
									p_u_477.heroReturn = "element"
									p_u_477:Hero(v_u_565, false)
								else
									p_u_477:EditModeTeam("element")
								end
							end, v570, v568)
							v571.TextScaled = true
							v571.TextWrapped = true
							local v573 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v573, 20)
							v573.MinTextSize = 1
							v573.Parent = v571
							if v_u_565 then
								v_u_2.HunterTile(v572, "Portrait", v_u_565, v566, 12, 0, 84, 0.62, v_u_1.HunterLook(v481, v_u_565))
								v_u_2.Icon(v572, v_u_1.Assets.Badges, v_u_1.ElementIcons[v567 and v_u_503 and v_u_503 or v_u_1.Heroes[v_u_565].element], -1, -2, 22)
								local v574 = v567 and v_u_6.green or v_u_6.red
								v_u_2.FitText(v572, v567 and "READY" or "WRONG ELEMENT", 0, 91, 108, 23, 13, v574, nil, 13, "ElementHunterFit", true)
							else
								local v575 = v_u_6.muted
								v_u_2.FitText(v572, "EMPTY", 3, 35, 102, 33, 18, v575, nil, 18, "ElementEmptySlot", false)
							end
						end
						if v483() then
							require(script.Parent.BossDropPreview).Element(p_u_477, v_u_498, v_u_484, function()
								-- upvalues: (copy) p_u_477, (ref) v_u_484
								p_u_477:Element(v_u_484)
							end)
							local v576 = v_u_1.TeamPower(v558)
							local v577 = v_u_1.Encounter.Elements[v_u_484].power
							local v578 = "POWER " .. v_u_2.Number(v576) .. "  /  REC " .. v_u_2.Number(v577)
							if v504 then
								v505 = v578 or v505
							end
							local v579 = not v504 and v_u_6.red or (v577 <= v576 and v_u_6.green or v_u_6.orange)
							v_u_2.FitText(v_u_498, v505, 0, 475, 502, 26, 18, v579, nil, 18, "ElementPower", true)
							local v580 = v_u_518.label(p_u_477, v_u_484)
							local v581 = v_u_6.blue
							local v582, _ = v_u_2.Button(v_u_498, v580, 0, 505, 500, 50, function()
								-- upvalues: (copy) p_u_477, (ref) v_u_484, (copy) v_u_518
								if not p_u_477.busy and p_u_477.elementSelected == v_u_484 then
									v_u_518.configure(p_u_477, v_u_484)
								end
							end, v581, "ElementRepeat")
							v582.TextScaled = true
							v582.TextWrapped = true
							local v583 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v583, 20)
							v583.MinTextSize = 1
							v583.Parent = v582
							local v584 = v_u_6.gold
							local v585, _ = v_u_2.Button(v_u_498, "VIEW LOOT", 612, 260, 268, 38, function()
								-- upvalues: (copy) p_u_477, (ref) v_u_484
								p_u_477.rateElement = v_u_484
								require(script.Parent.ModeLoot).Open(p_u_477, "element", function()
									-- upvalues: (ref) p_u_477, (ref) v_u_484
									p_u_477:Element(v_u_484)
								end)
							end, v584, "ElementLoot")
							v585.TextScaled = true
							v585.TextWrapped = true
							local v586 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v586, 20)
							v586.MinTextSize = 1
							v586.Parent = v585
							local v587 = v504 and "FIGHT " .. v_u_1.Enemies[v_u_502].name or (v_u_517 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161" or "NOT READY")
							local v588 = v504 and v_u_6.red or v_u_6.line
							local v589, _ = v_u_2.Button(v_u_498, v587, 515, 484, 365, 71, function()
								-- upvalues: (copy) p_u_477, (ref) v_u_484, (copy) v_u_518
								if not p_u_477.busy and (p_u_477.p and p_u_477.elementSelected == v_u_484) then
									v_u_518.start(p_u_477, v_u_484)
								end
							end, v588, "ElementFight")
							v589.TextScaled = true
							v589.TextWrapped = true
							local v590 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v590, 20)
							v590.MinTextSize = 1
							v590.Parent = v589
							local v_u_591 = p_u_477.menuBuild
							local v_u_592 = p_u_477.overlay
							local v_u_593 = v481.day
							local v_u_594 = v481.elementKeys
							local function v_u_596() -- name: refresh
								-- upvalues: (copy) v_u_592, (copy) p_u_477, (copy) v_u_591, (copy) v_u_498, (copy) v_u_593, (copy) v_u_594, (ref) v_u_1, (ref) v_u_484, (copy) v_u_521, (copy) v_u_596
								if v_u_592.Parent and (p_u_477.overlay == v_u_592 and (p_u_477.menuBuild == v_u_591 and (p_u_477.modalPage == "element" and v_u_498:IsDescendantOf(v_u_592)))) then
									local v595 = p_u_477.p
									if p_u_477.busy or (not v595 or v595.day == v_u_593 and (v595.elementKeys == v_u_594 and v_u_1.ElementRelicProgress(v595, v_u_484) == v_u_521)) then
										task.delay(0.5, v_u_596)
									else
										p_u_477:Element(v_u_484)
									end
								else
									return
								end
							end
							task.delay(0.5, v_u_596)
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
		else
			return
		end
	end
	function p61.Rush(p597, p598) -- name: Rush
		require(script.Parent.RushSelection).Open(p597, p598)
	end
	function p61.Dummy(p_u_599, p600) -- name: Dummy
		-- upvalues: (ref) v_u_51, (ref) v_u_6, (ref) v_u_2, (ref) v_u_34, (ref) v_u_1
		if p_u_599.p then
			local v_u_601 = p_u_599.gui:GetAttribute("ThaiText")
			local v602 = v_u_51(p_u_599, "DPS DUMMY", 944, 550, function()
				-- upvalues: (copy) p_u_599
				p_u_599:Modes()
			end)
			p_u_599.modalPage = "dummy"
			local v603 = v_u_6.line
			local v604 = v_u_2.Panel(v602, "DummyPreview", 24, 68, 274, 392, v603 or v_u_6.line)
			local v605 = v_u_2.Frame(v604, "Content", -6, -6, 274, 392, v_u_6.bg)
			v605.BackgroundTransparency = 1
			v_u_34(v605, "dummy", 4, 4, 266, 320)
			v_u_2.EnemyArt(v605, 6, 12, 15, 250, 290).Name = "EnemyPreview"
			local v606 = Enum.TextXAlignment.Center
			local v_u_607 = v_u_2.FitText(v605, "", 8, 328, 258, 52, 23, v_u_6.gold, v606, 23, "DummySelected", false)
			local v_u_608 = v_u_1.DummyElement(p600) or "neutral"
			local v_u_609 = {}
			local v610 = v_u_6.gold
			v_u_2.FitText(v602, v_u_601 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\152\224\184\178\224\184\149\224\184\184\224\184\130\224\184\173\224\184\135\224\184\171\224\184\184\224\185\136\224\184\153" or "TARGET ELEMENT", 320, 62, 595, 38, 23, v610, nil, 23, "DummyTitle", false)
			local v611 = v_u_6.silver
			local v_u_612 = v_u_2.FitText(v602, "", 320, 102, 596, 54, 18, v611, nil, 18, "DummyHow", true)
			local function v_u_618(p613) -- name: selectElement
				-- upvalues: (ref) v_u_608, (copy) v_u_607, (ref) v_u_1, (copy) v_u_601, (copy) v_u_612, (copy) v_u_609, (ref) v_u_2, (ref) v_u_6
				v_u_608 = p613
				v_u_607.Text = v_u_1.DummyLabel(p613, v_u_601) .. (p613 == "neutral" and "  \195\1511" or "")
				local v614 = v_u_612
				local v615
				if p613 == "neutral" then
					v615 = v_u_601 and "\224\185\128\224\184\151\224\184\181\224\184\162\224\184\154\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\130\224\184\148\224\184\162\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\184\171\224\184\163\224\184\183\224\184\173\224\185\130\224\184\151\224\184\169\224\184\136\224\184\178\224\184\129\224\184\152\224\184\178\224\184\149\224\184\184" or "Compare damage with all element multipliers at \195\1511."
				else
					v615 = v_u_601 and "\224\185\131\224\184\138\224\185\137\224\184\129\224\184\178\224\184\163\224\185\129\224\184\158\224\185\137\224\184\138\224\184\153\224\184\176\224\184\152\224\184\178\224\184\149\224\184\184\224\185\128\224\184\171\224\184\161\224\184\183\224\184\173\224\184\153\224\185\131\224\184\153\224\184\170\224\184\153\224\184\178\224\184\161\224\184\136\224\184\163\224\184\180\224\184\135" or "Element strengths and weaknesses apply."
				end
				v614.Text = v615
				for v616, v617 in pairs(v_u_609) do
					v617:SetAttribute("Selected", v616 == p613)
					v_u_2.PaintButton(v617, v616 == p613 and v_u_6.green or v_u_6.line)
				end
			end
			for v619, v_u_620 in ipairs(v_u_1.DummyElements) do
				local v621 = 320 + (v619 - 1) % 3 * 202
				local v622 = (v619 - 1) / 3
				local v623 = math.floor(v622) * 84 + 166
				local v624 = "DummyElement_" .. v_u_620
				local v625 = v_u_6.line
				local v626, _ = v_u_2.Button(v602, "", v621, v623, 192, 74, function()
					-- upvalues: (copy) v_u_618, (copy) v_u_620
					v_u_618(v_u_620)
				end, v625, v624)
				v626.TextScaled = true
				v626.TextWrapped = true
				local v627 = Instance.new("UITextSizeConstraint")
				v_u_2.MenuCap(v627, 20)
				v627.MinTextSize = 1
				v627.Parent = v626
				v626:SetAttribute("Element", v_u_620)
				v_u_609[v_u_620] = v626
				if v_u_620 == "neutral" then
					v_u_2.FitText(v626, "\195\1511", 7, 0, 43, 60, 19, v_u_6.silver, v606, 19, "NeutralIcon", false)
				else
					v_u_2.Icon(v626, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_620], 9, 13, 35)
				end
				v_u_2.FitText(v626, v_u_1.DummyLabel(v_u_620, v_u_601), 49, 0, 124, 60, 18, v_u_6.silver, v606, 18, "ElementName", false)
			end
			v_u_618(v_u_608)
			local v628 = v_u_6.gold
			v_u_2.FitText(v602, v_u_601 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\128\224\184\167\224\184\165\224\184\178\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\157\224\184\182\224\184\129" or "SELECT TIME TO START", 320, 343, 596, 35, 20, v628, nil, 20, "DummyStart", false)
			for v629, v_u_630 in ipairs(v_u_1.DummyTimes) do
				local v631 = v_u_601 and v629 .. " \224\184\153\224\184\178\224\184\151\224\184\181" or v629 .. " MINUTE" .. (v629 > 1 and "S" or "")
				local v632 = "DummyTime" .. v629
				local v633 = 320 + (v629 - 1) * 202
				local v634 = v_u_6.blue
				local v635, _ = v_u_2.Button(v602, v631, v633, 386, 192, 74, function()
					-- upvalues: (copy) p_u_599, (copy) v_u_630, (ref) v_u_608
					p_u_599:StartBattle({
						["mode"] = "dummy",
						["duration"] = nil,
						["element"] = nil,
						["duration"] = v_u_630,
						["element"] = v_u_608
					})
				end, v634, v632)
				v635.TextScaled = true
				v635.TextWrapped = true
				local v636 = Instance.new("UITextSizeConstraint")
				v_u_2.MenuCap(v636, 20)
				v636.MinTextSize = 1
				v636.Parent = v635
				v635:SetAttribute("Duration", v_u_630)
			end
			local v637 = v_u_6.cyan
			v_u_2.FitText(v602, v_u_601 and "\224\184\171\224\184\184\224\185\136\224\184\153\224\185\132\224\184\161\224\185\136\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\129\224\184\165\224\184\177\224\184\154  /  \224\185\128\224\184\130\224\185\137\224\184\178\224\184\159\224\184\163\224\184\181  /  \224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "NO RETALIATION  /  FREE ENTRY  /  NO REWARDS", 24, 476, 896, 38, 17, v637, nil, 17, "DummyEntry", false)
		end
	end
	function p61.WorldBoss(p_u_638) -- name: WorldBoss
		-- upvalues: (ref) v_u_51, (ref) v_u_1, (ref) v_u_2, (ref) v_u_10, (ref) v_u_6, (ref) v_u_34
		if p_u_638.p then
			local v_u_639 = v_u_51(p_u_638, "WORLD BOSS", 1100, 716, function()
				-- upvalues: (copy) p_u_638
				p_u_638:Modes()
			end)
			p_u_638.modalPage = "world"
			v_u_1.WatchGemPreview(p_u_638, function()
				-- upvalues: (copy) p_u_638
				p_u_638:WorldBoss()
			end, true)
			local v640 = v_u_2.MenuSteps(p_u_638)
			if v640() then
				local v641 = p_u_638.gui:GetAttribute("ThaiText")
				if v641 then
					v641 = p_u_638.gui.AbsoluteSize.Y < 550
				end
				local v_u_642 = v_u_10.Display(os.time())
				local v_u_643 = v_u_10.IsVorakh(v_u_642)
				local v644 = v_u_643 and v_u_10.VorakhIndex or 6
				local v645 = p_u_638.gui:GetAttribute("ThaiText")
				local v646 = v_u_6.line
				local v647 = v_u_2.Panel(v_u_639, "WorldBossPreview", 24, 60, 520, 256, v646 or v_u_6.line)
				local v648 = v_u_2.Frame(v647, "Content", -6, -6, 520, 256, v_u_6.bg)
				v648.BackgroundTransparency = 1
				v_u_34(v648, "world", 4, 4, 512, 248)
				v_u_2.EnemyArt(v648, v644, 125, 8, 270, 240).Name = "EnemyPreview"
				local v649 = v_u_2.Frame(v648, "WorldPhasePanel", 12, 12, v641 and 390 or 268, 36, v_u_6.bg)
				v649.ZIndex = v648.ZIndex + 8
				v649.BackgroundTransparency = 0.1
				local v650 = v641 and 20 or 16
				local v651 = v_u_6.gold
				local v_u_652 = v_u_2.FitText(v649, "ENRAGES AT 50% AND 20% HP", 7, 3, v641 and 376 or 254, 30, v650, v651, nil, v650 or 20, "WorldPhase", false)
				v_u_652.ZIndex = v649.ZIndex + 1
				v_u_652.TextXAlignment = Enum.TextXAlignment.Center
				local v653 = v_u_1.Enemies[v644].name
				local v654 = v_u_6.red
				v_u_2.FitText(v_u_639, v653, 24, 322, 520, 30, 29, v654, nil, 29, "WorldBossName", false).TextXAlignment = Enum.TextXAlignment.Center
				local v655 = v641 and 22 or 18
				local v656 = v_u_6.green
				local v_u_657 = v_u_2.FitText(v_u_639, "CHECKING WORLD EVENT", 24, 356, 520, v641 and 27 or 24, v655, v656, nil, v655 or 20, "WorldBossStatus", false)
				local v658, v_u_659 = v_u_2.Bar(v_u_639, 24, 384, 520, 36, 0, 1, v_u_6.red)
				local v660 = v_u_6.silver
				local v_u_661 = v_u_2.FitText(v658, "SHARED HEALTH", 4, 4, 512, 28, 22, v660, nil, 22, "WorldBossHealth", false)
				if v640() then
					local v662 = v_u_1.BossView(p_u_638.p, "world", "world")
					local v663 = "YOUR TEAM POWER " .. v_u_2.Number(v_u_1.TeamPower(v662))
					local v664 = v641 and 22 or 18
					local v665 = v_u_6.gold
					v_u_2.FitText(v_u_639, v663, 24, v641 and 425 or 428, 520, v641 and 27 or 24, v664, v665, nil, v664 or 20, "WorldBossTeamPower", false)
					local v666
					if p_u_638.b and p_u_638.b.mode == "world" then
						v666 = p_u_638.b or nil
					else
						v666 = nil
					end
					local v667 = v641 and 22 or 18
					local v668 = v_u_6.cyan
					local v_u_669 = v_u_2.FitText(v_u_639, "", 24, 454, 520, v641 and 27 or 24, v667, v668, nil, v667 or 20, "WorldBossYourDamage", false)
					local v670 = p_u_638.p.settings.auto and "AUTO REPEAT / ON" or "AUTO REPEAT / OFF"
					local v671 = p_u_638.p.settings.auto and v_u_6.green or v_u_6.blue
					local v672, _ = v_u_2.Button(v_u_639, v670, 24, 482, 252, 42, function()
						-- upvalues: (copy) p_u_638, (copy) v_u_639
						p_u_638:Request("Setting", {
							["key"] = "auto",
							["value"] = nil,
							["value"] = not p_u_638.p.settings.auto
						}, function()
							-- upvalues: (ref) p_u_638, (ref) v_u_639
							if p_u_638.overlay and v_u_639:IsDescendantOf(p_u_638.overlay) then
								p_u_638:WorldBoss()
							end
						end)
					end, v671, "WorldRepeat")
					v672.TextScaled = true
					v672.TextWrapped = true
					local v673 = Instance.new("UITextSizeConstraint")
					v_u_2.MenuCap(v673, 20)
					v673.MinTextSize = 1
					v673.Parent = v672
					local v674 = v_u_6.muted
					v_u_2.FitText(v_u_639, "60s / USES BATTLE AUTO", 284, 482, 260, 42, 15, v674, nil, 15, "WorldBossHow", true)
					local v675 = v_u_6.red
					local v_u_676, _ = v_u_2.Button(v_u_639, "CHECKING", 24, 532, 520, 76, function()
						-- upvalues: (copy) p_u_638
						p_u_638:StartBattle({
							["mode"] = "world"
						})
					end, v675, "WorldBossFight")
					v_u_676.TextScaled = true
					v_u_676.TextWrapped = true
					local v677 = Instance.new("UITextSizeConstraint")
					v_u_2.MenuCap(v677, 20)
					v677.MinTextSize = 1
					v677.Parent = v_u_676
					v_u_676:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize = 34
					local v_u_678 = p_u_638.overlay
					task.spawn(function()
						-- upvalues: (copy) v_u_676, (copy) p_u_638, (copy) v_u_678, (ref) v_u_10, (copy) v_u_642, (copy) v_u_652, (ref) v_u_6, (copy) v_u_657, (copy) v_u_659, (ref) v_u_2, (copy) v_u_661, (copy) v_u_669
						local v679 = 0
						while v_u_676.Parent and p_u_638.overlay == v_u_678 do
							local v680 = os.time()
							local v681, v682, v683 = v_u_10.Clock(v680)
							if v_u_642 ~= (v682 and v681 and v681 or v683) then
								p_u_638:WorldBoss()
								return
							end
							if v679 <= v680 and not p_u_638.busy then
								v679 = v680 + 15
								p_u_638:Request("WorldInfo", {}, function(p684)
									-- upvalues: (ref) p_u_638
									if p684 and p684.id then
										p_u_638.worldInfo = p684
									end
								end)
								if not v_u_676.Parent or p_u_638.overlay ~= v_u_678 then
									return
								end
							end
							local v685 = p_u_638.worldInfo
							local v686
							if v685 then
								if v685.id == v_u_642 then
									v686 = v685.ready
								else
									v686 = false
								end
							else
								v686 = v685
							end
							local v687
							if v682 then
								if v686 then
									v687 = v685.hp > 0
								else
									v687 = v686
								end
							else
								v687 = v682
							end
							if v687 then
								local v688, v689 = v_u_10.Phase(v685.hp, v_u_642)
								local v690 = v_u_652
								local v691 = 100 * v689.dr
								v690.Text = ("PHASE %d / DR %d%%"):format(v688, (math.round(v691)))
								v_u_652.TextColor3 = v688 == 3 and v_u_6.red or (v688 == 2 and v_u_6.orange or v_u_6.cyan)
							else
								v_u_652.Text = "ENRAGES AT 50% AND 20% HP"
								v_u_652.TextColor3 = v_u_6.gold
							end
							if v682 then
								v683 = v681 + v_u_10.Duration or v683
							end
							local v692 = v683 - v680
							local v693 = math.max(0, v692)
							local v694 = string.format
							local v695 = v693 / 3600
							local v696 = math.floor(v695)
							local v697 = v693 / 60
							v_u_657.Text = (v682 and "EVENT ENDS IN " or "NEXT EVENT IN ") .. v694("%02d:%02d:%02d", v696, math.floor(v697) % 60, v693 % 60)
							v_u_676.Text = v687 and "FIGHT" or (v682 and (v686 and "BOSS DEFEATED" or "SYNCING") or "EVENT CLOSED")
							v_u_676.Interactable = v687 == true
							v_u_659.Size = UDim2.fromOffset(v686 and (516 * v685.hp / v685.maxHp or 0) or 0, 32)
							local v698 = p_u_638.gui:GetAttribute("ThaiText")
							local v699 = v_u_2.Number(v_u_10.Health(v_u_642))
							v_u_661.Text = v686 and (v698 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 " or "") .. v_u_2.Number(v685.hp) .. " / " .. v_u_2.Number(v685.maxHp) .. (v698 and "" or " HP") or (v698 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\163\224\184\167\224\184\161\224\184\151\224\184\184\224\184\129\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140 " .. v699 or v699 .. " HP / SHARED ACROSS SERVERS")
							local v700 = v_u_642
							local v701 = (p_u_638.p.worldEvents or {})[tostring(v700)]
							v_u_669.Text = "YOUR EVENT DAMAGE " .. v_u_2.Number(v701 and v701.damage or 0)
							task.wait(0.5)
						end
					end)
					if v640() then
						p_u_638:BossTeamButton(v_u_639, "world", "world", 566, 41, 510, 48, function()
							-- upvalues: (copy) p_u_638
							p_u_638:WorldBoss()
						end)
						local v702 = {}
						if v666 then
							for _, v703 in ipairs(v666.units) do
								if v703.side ~= 1 or v703.summoned then
									continue
								end
								v702[v703.key] = v703
							end
						end
						local v704 = v662.teams[v662.teamSlot]
						for v705 = 1, 4 do
							if v705 == 3 and not v640() then
								return
							end
							local v706 = v704[v705]
							local v707 = v702[v706]
							local v708 = v_u_2.Frame(v_u_639, "WorldTeamRow" .. v705, 566, (v705 - 1) * 60 + 94, 510, 54, v_u_6.panel:Lerp(v_u_6.bg, 0.23))
							if v706 then
								local v709 = v_u_2.HunterTile
								local v710 = "Portrait"
								local v711 = v707 and v707.loadout or p_u_638.p.heroes[v706]
								local v712 = 5
								local v713 = 2
								local v714 = 50
								local v715 = 0.62
								local v716 = v_u_1.HunterLook(p_u_638.p, v706)
								local v717
								if v707 then
									v717 = v707.awake
								else
									v717 = v707
								end
								v709(v708, v710, v706, v711, v712, v713, v714, v715, v716, v717)
								local v718 = v_u_1.Heroes[v706].name
								local v719 = v641 and 21 or 16
								local v720 = v_u_6.silver
								v_u_2.FitText(v708, v718, 62, v641 and 0 or 3, 300, v641 and 27 or 24, v719, v720, nil, v719 or 20, "WorldTeamName", false)
								local v721 = v707 and ("DAMAGE " .. v_u_2.Number((v707.stats or {}).dealt or 0) or "READY") or "READY"
								local v722 = v641 and 21 or 15
								local v723 = v_u_6.cyan
								v_u_2.FitText(v708, v721, 62, 27, 440, v641 and 27 or 20, v722, v723, nil, v722 or 20, "WorldTeamDamage", false)
							else
								local v724 = v_u_6.muted
								v_u_2.FitText(v708, "EMPTY TEAM SLOT", 16, 10, 478, 34, 18, v724, nil, 18, "WorldEmptySlot", false)
							end
						end
						if v640() then
							require(script.Parent.BossDropPreview).World(p_u_638, v_u_639, v_u_643)
							local v725 = v_u_6.gold
							v_u_2.FitText(v_u_639, "DAMAGE REWARDS", 570, 343, 278, 30, 19, v725, nil, 19, "WorldRewardsHeading", false)
							local v726 = v_u_6.gold
							local v727, _ = v_u_2.Button(v_u_639, v_u_643 and (v645 and "\224\184\148\224\184\185\224\184\130\224\184\173\224\184\135\224\185\131\224\184\153\224\184\171\224\184\181\224\184\154" or "CACHE DROPS") or "BAG DROPS", 860, 331, 213, 44, function()
								-- upvalues: (copy) p_u_638, (copy) v_u_643
								require(script.Parent.BossLootView).World(p_u_638, nil, v_u_643)
							end, v726, "WorldDropDetails")
							v727.TextScaled = true
							v727.TextWrapped = true
							local v728 = Instance.new("UITextSizeConstraint")
							v_u_2.MenuCap(v728, 20)
							v728.MinTextSize = 1
							v728.Parent = v727
							for v729, v730 in ipairs(v_u_643 and v_u_10.VorakhTiers or v_u_10.Tiers) do
								if (v729 - 1) % 3 == 0 and not v640() then
									return
								end
								local v731 = "WorldRewardRow" .. v729
								local v732 = 378 + (v729 - 1) * 46
								local v733 = v_u_6.line
								local v734 = v_u_2.Panel(v_u_639, v731, 566, v732, 510, 43, v733 or v_u_6.line)
								local v735 = v_u_2.Frame(v734, "Content", -6, -6, 510, 43, v_u_6.bg)
								v735.BackgroundTransparency = 1
								local v736 = "+1 BAG  /  +" .. v_u_2.Integer(v_u_1.BlueGems(p_u_638.p, v_u_10.Gems[v729])) .. " GEMS  /  +20 CRESTS  /  +" .. v729 * 5 .. " RIFT FRAGMENTS"
								if v_u_643 then
									v736 = v645 and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132 1  /  \224\185\128\224\184\158\224\184\138\224\184\163 " .. v_u_2.Integer(v_u_1.BlueGems(p_u_638.p, v_u_10.Gems[v729])) .. "  /  \224\184\149\224\184\163\224\184\178 20  /  \224\185\128\224\184\168\224\184\169\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129 " .. v729 * 5 or "+1 CACHE  /  +" .. v_u_2.Integer(v_u_1.BlueGems(p_u_638.p, v_u_10.Gems[v729])) .. " GEMS  /  +20 CRESTS  /  +" .. v729 * 5 .. " RIFT FRAGMENTS"
								end
								if v641 then
									local v737 = v_u_2.Number(v730)
									local v738 = v_u_6.gold
									v_u_2.FitText(v735, v737, 9, 4, 88, 35, 20, v738, nil, 20, "WorldRewardTitle", false)
									local v739 = v_u_6.green
									v_u_2.FitText(v735, v736, 102, 4, 400, 35, 20, v739, nil, 20, "WorldRewardValue", false)
								else
									local v740 = v_u_2.Number(v730) .. " TOTAL DAMAGE"
									local v741 = v_u_6.gold
									v_u_2.FitText(v735, v740, 10, 1, 490, 20, 16, v741, nil, 16, "WorldRewardTitle", false)
									local v742 = v_u_6.green
									v_u_2.FitText(v735, v736, 10, 20, 490, 20, 14, v742, nil, 14, "WorldRewardValue", false)
								end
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
		else
			return
		end
	end
	local v_u_743 = p61.BattleResult
	function p61.BattleResult(p_u_744) -- name: BattleResult
		-- upvalues: (ref) v_u_3, (ref) v_u_6, (ref) v_u_2, (copy) v_u_743, (ref) v_u_1
		local v_u_745 = p_u_744.result
		if v_u_745 and v_u_745.mode == "duel" then
			local v746 = v_u_745.draw and "DUEL DRAW" or (v_u_745.win and "DUEL VICTORY" or "DUEL DEFEAT")
			local v747 = v_u_3.Page(p_u_744, v746, 800, 458, function()
				-- upvalues: (copy) p_u_744
				p_u_744:Duels()
			end)
			p_u_744.modalPage = "duel_result"
			local v748 = game:GetService("Players")
			local v749 = v_u_745.opponentUserId
			local v750 = v748:GetPlayerByUserId(tonumber(v749) or 0)
			local v751
			if v750 then
				v751 = v750.DisplayName
			else
				v751 = v750
			end
			local v752 = v751 and "OPPONENT / " .. v751 or "PLAYER DUEL"
			local v753 = v_u_6.gold
			v_u_2.FitText(v747, v752, 30, 58, 740, 42, 28, v753, nil, 28, "DuelOpponent", false)
			local v754 = v_u_6.line
			local v755 = v_u_2.Panel(v747, "DuelResultStats", 30, 124, 740, 98, v754 or v_u_6.line)
			local v756 = v_u_2.Frame(v755, "Content", -6, -6, 740, 98, v_u_6.bg)
			v756.BackgroundTransparency = 1
			local v757 = "DAMAGE " .. v_u_2.Number(v_u_745.damage or 0)
			local v758 = v_u_6.cyan
			local v759 = v_u_2.FitText(v756, v757, 14, 9, 712, 42, 28, v758, nil, 28, "DuelDamage", false)
			local v760 = "TIME " .. (v_u_745.time or 0) .. "s"
			local v761 = v_u_6.silver
			v_u_2.FitText(v756, v760, 14, 58, 712, 28, 19, v761, nil, 19, "DuelTime", false)
			local v762 = v_u_3.FirstEntry
			local v763 = "duel_"
			local v764 = p_u_744.b
			if v764 then
				v764 = p_u_744.b.id
			end
			if v762(v747, v763 .. tostring(v764)) then
				v_u_3.EnterArt(v759, 0, 12)
				if p_u_744.audio and not v_u_745.draw then
					p_u_744.audio:Play(v_u_745.win and "reward" or "error")
				end
			end
			local v765 = v_u_6.green
			local v768, _ = v_u_2.Button(v747, v750 and "REQUEST REMATCH" or "FIND OPPONENT", 30, 294, 360, 72, function()
				-- upvalues: (copy) v_u_745, (copy) p_u_744
				local v766 = v_u_745.opponentUserId
				local v767 = tonumber(v766)
				if v767 and game:GetService("Players"):GetPlayerByUserId(v767) then
					p_u_744:Request("DuelRequest", {
						["userId"] = v767
					}, function()
						-- upvalues: (ref) p_u_744
						p_u_744:Duels()
					end)
				else
					p_u_744:Duels()
				end
			end, v765, "DuelRematch")
			v768.TextScaled = true
			v768.TextWrapped = true
			local v769 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v769, 20)
			v769.MinTextSize = 1
			v769.Parent = v768
			local v770 = v_u_6.blue
			local v771, _ = v_u_2.Button(v747, "SELECT MODE", 410, 294, 360, 72, function()
				-- upvalues: (copy) p_u_744
				p_u_744:Modes()
			end, v770, "DuelResultModes")
			v771.TextScaled = true
			v771.TextWrapped = true
			local v772 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v772, 20)
			v772.MinTextSize = 1
			v772.Parent = v771
		else
			if not v_u_745 or v_u_745.mode ~= "dummy" and v_u_745.mode ~= "world" then
				return v_u_743(p_u_744)
			end
			local v_u_773 = v_u_745.mode == "dummy"
			local v_u_774
			if v_u_773 then
				local v775 = v_u_1.DummyElement
				local v776 = not v_u_745.element and p_u_744.b
				if v776 then
					v776 = p_u_744.b.element
				end
				v_u_774 = v775(v776) or "neutral"
			else
				v_u_774 = nil
			end
			local v_u_777 = not v_u_773 or v_u_745.duration or (p_u_744.b and (p_u_744.b.timeLimit or 60) or 60)
			local v_u_778 = v_u_3.Page(p_u_744, v_u_773 and "TRAINING COMPLETE" or "WORLD BOSS RESULT", 800, 550, function()
				-- upvalues: (copy) v_u_773, (copy) p_u_744, (copy) v_u_774
				if v_u_773 then
					p_u_744:Dummy(v_u_774)
				else
					p_u_744:WorldBoss()
				end
			end)
			p_u_744.modalPage = "timed_result"
			p_u_744.resultOverlay = p_u_744.overlay
			local v779 = v_u_3.FirstEntry
			local v780 = "result_"
			local v781 = p_u_744.b
			if v781 then
				v781 = p_u_744.b.id
			end
			local v782 = v779(v_u_778, v780 .. tostring(v781))
			if v782 and p_u_744.audio then
				p_u_744.audio:Play("reward")
			end
			local v783 = {}
			local v784 = { "TOTAL DAMAGE", v_u_2.Number(v_u_745.damage or 0) }
			local v785 = {}
			local v786 = v_u_2.Number
			local v787 = v_u_745.damage or 0
			local v788 = v_u_745.time or 0
			__set_list(v785, 1, {"DAMAGE PER SECOND", v786(v787 / math.max(1, v788))})
			local v789 = {}
			local v790 = v_u_745.time or 0
			__set_list(v789, 1, {"TIME", tostring(v790) .. " SECONDS"})
			__set_list(v783, 1, {v784, v785, v789})
			for v791, v792 in ipairs(v783) do
				local v793 = "TimedResultStat" .. v791
				local v794 = 58 + (v791 - 1) * 88
				local v795 = v_u_6.line
				local v796 = v_u_2.Panel(v_u_778, v793, 28, v794, 744, 78, v795 or v_u_6.line)
				local v797 = v_u_2.Frame(v796, "Content", -6, -6, 744, 78, v_u_6.bg)
				v797.BackgroundTransparency = 1
				local v798 = v792[1]
				local v799 = v_u_6.muted
				v_u_2.FitText(v797, v798, 16, 8, 420, 24, 18, v799, nil, 18, "TimedResultLabel", false)
				local v800 = v792[2]
				local v801 = v791 == 2 and v_u_6.gold or v_u_6.cyan
				v_u_2.FitText(v797, v800, 16, 35, 712, 35, 29, v801, nil, 29, "TimedResultValue", false)
			end
			local v802 = v_u_745.reward or {}
			local v803 = p_u_744.gui:GetAttribute("ThaiText")
			local v804 = not v_u_773 and "" or (v803 and "\224\184\152\224\184\178\224\184\149\224\184\184\224\184\171\224\184\184\224\185\136\224\184\153 " or "TARGET ") .. v_u_1.DummyLabel(v_u_774, v803) .. (v803 and "  /  \224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "  /  NO REWARDS")
			local v805 = v_u_6.gold
			local v806 = v_u_2.FitText(v_u_778, v804, 28, 332, 744, 42, 22, v805, nil, 22, "TimedResultReward", false)
			if v_u_745.mode == "world" then
				v_u_2.Icon(v_u_778, v_u_1.Assets.Icons, 2, 26, 331, 60)
				v806.Position = UDim2.fromOffset(104, 331)
				v806.Size = UDim2.fromOffset(655, 60)
				v806.Text = "+" .. (v802.gems or 0) .. " GEMS  /  +" .. (v802.crest or 0) .. " CRESTS  /  +" .. (v802.bags or 0) .. " BAGS  /  +" .. (v802.fragments or 0) .. " RIFT FRAGMENTS"
			end
			if (v802.vorakhCaches or 0) > 0 then
				local v807
				if p_u_744.gui:GetAttribute("ThaiText") then
					v807 = ("\224\185\128\224\184\158\224\184\138\224\184\163 +%d   /   \224\184\149\224\184\163\224\184\178 +%d   /   \224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132 +%d   /   \224\185\128\224\184\168\224\184\169\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129 +%d"):format(v802.gems, v802.crest, v802.vorakhCaches, v802.fragments)
				else
					v807 = ("+%d GEMS   /   +%d CRESTS   /   +%d VORAKH CACHE   /   +%d RIFT FRAGMENTS"):format(v802.gems, v802.crest, v802.vorakhCaches, v802.fragments)
				end
				v806.Text = v807
			end
			if v782 then
				v_u_3.EnterArt(v806, 0, 14)
			end
			local v808
			if v_u_745.mode == "world" then
				v808 = v_u_745.worldReplay
			else
				v808 = false
			end
			local v809 = v_u_6.green
			local v810, _ = v_u_2.Button(v_u_778, "RETRY", 28, 412, v808 and 204 or 362, 76, function()
				-- upvalues: (copy) p_u_744, (copy) v_u_745, (copy) v_u_777, (copy) v_u_774
				p_u_744:StartBattle({
					["mode"] = v_u_745.mode,
					["duration"] = v_u_777,
					["element"] = v_u_774
				})
			end, v809, "TimedResultRetry")
			v810.TextScaled = true
			v810.TextWrapped = true
			local v811 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v811, 20)
			v811.MinTextSize = 1
			v811.Parent = v810
			if v808 then
				local v_u_812 = p_u_744.b.id
				local v813 = p_u_744.b.auto and "STOP AUTO" or "AUTO REPEAT"
				local v814 = p_u_744.b.auto and v_u_6.red or v_u_6.gold
				local v815, _ = v_u_2.Button(v_u_778, v813, 243, 412, 292, 76, function()
					-- upvalues: (copy) p_u_744, (copy) v_u_812, (copy) v_u_778
					if not p_u_744.busy and (p_u_744.b and (p_u_744.b.id == v_u_812 and p_u_744.b.done)) then
						p_u_744:Request("Setting", {
							["key"] = "auto",
							["value"] = nil,
							["value"] = not p_u_744.b.auto
						}, function()
							-- upvalues: (ref) v_u_778, (ref) p_u_744, (ref) v_u_812
							if v_u_778.Parent and (p_u_744.b and p_u_744.b.id == v_u_812) then
								p_u_744:BattleResult()
							end
						end)
					end
				end, v814, "WorldReplayToggle")
				v815.TextScaled = true
				v815.TextWrapped = true
				local v816 = Instance.new("UITextSizeConstraint")
				v_u_2.MenuCap(v816, 20)
				v816.MinTextSize = 1
				v816.Parent = v815
				local v817 = p_u_744.autoAdvance
				if v817 and (v817.id == v_u_812 and not v817.finished) then
					v817.button = v815
				end
			end
			local v818 = v_u_6.blue
			local v819, _ = v_u_2.Button(v_u_778, "SELECT MODE", v808 and 546 or 406, 412, v808 and 226 or 366, 76, function()
				-- upvalues: (copy) p_u_744
				p_u_744:Modes()
			end, v818, "TimedResultModes")
			v819.TextScaled = true
			v819.TextWrapped = true
			local v820 = Instance.new("UITextSizeConstraint")
			v_u_2.MenuCap(v820, 20)
			v820.MinTextSize = 1
			v820.Parent = v819
		end
	end
end
return v7
-- Path : ReplicatedStorage.ManhwaPixel.BossLootView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v_u_5 = {}
local v_u_6 = Enum.TextXAlignment.Center
local v_u_7 = {
	["hp"] = "HP",
	["atk"] = "ATK",
	["dr"] = "DEFENSE",
	["crit"] = "CRIT",
	["en"] = "ENERGY",
	["sp"] = "SPECIAL",
	["spd"] = "SPEED",
	["ls"] = "LIFESTEAL",
	["dodge"] = "DODGE"
}
local function v_u_9(p8) -- name: tint
	-- upvalues: (copy) v_u_1
	return Color3.fromHex(v_u_1.GearTier(p8).color)
end
local function v_u_16(p10) -- name: trimBody
	-- upvalues: (copy) v_u_4
	local v11 = Color3.fromHex("edaf43")
	local v12 = Color3.fromHex("222247")
	local v13 = p10.Parent.Parent.Parent
	v13.BackgroundColor3 = v11
	v13.EdgeHighlight.BackgroundColor3 = Color3.fromHex("ffe893")
	v13.Rim.BackgroundColor3 = v_u_4.bg
	p10.Parent.BackgroundColor3 = v12
	local v14 = p10.TitleRibbon.Edge
	v14.BackgroundColor3 = v11
	v14.EdgeHighlight.BackgroundColor3 = Color3.fromHex("ffe893")
	v14.Rim.BackgroundColor3 = Color3.fromHex("94632c")
	v14.Rim.Face.BackgroundColor3 = Color3.fromHex("be7e30")
	for _, v15 in ipairs(p10:GetChildren()) do
		if v15.Name ~= "RibbonFold" then
			continue
		end
		v15.BackgroundColor3 = Color3.fromHex("986136")
	end
	p10:SetAttribute("MenuAccentHex", "62568d")
	p10:SetAttribute("MenuFillHex", "332d58")
end
local function v_u_42(p17, p18, p19, p20, p21, p22) -- name: piece
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_16, (copy) v_u_3, (copy) v_u_4, (copy) v_u_6, (copy) v_u_7
	local v23 = Color3.fromHex(v_u_1.GearTier(p18).color)
	local v24 = 428 + (p18.ability and 102 or 0) + (p18.set and 38 or 0) + (v_u_1.GearPassiveText(p18) and 46 or 0)
	local v25 = p17:ReferenceModal(v_u_2.DivineView.gear(p18), 716, v24, p21)
	v_u_16(v25)
	p17.modalPage = "boss_item"
	local v26 = v_u_3.Panel(v25, "BossItemWell", 24, 64, 198, 198, v23)
	local v27 = v_u_2.GearArt(v26, p18, 13, 13, 172)
	v_u_3.EnterArt(v27, 0, 12)
	v_u_3.Text(v25, "PieceRank", v_u_1.GearTier(p18).name, 24, 267, 198, 33, 20, v23:Lerp(v_u_4.silver, 0.25), v_u_6)
	v_u_3.Text(v25, "PieceOdds", v_u_1.DropPercent(p19) .. " " .. p20 .. (p22 and " (\195\151" .. p22 .. ")" or ""), 235, 58, 453, 44, 21, v_u_4.gold, v_u_6)
	local v28 = 0
	for _, v29 in ipairs({
		"hp",
		"atk",
		"crit",
		"spd",
		"en",
		"sp",
		"ls",
		"dr",
		"dodge"
	}) do
		local v30 = p18.stats[v29]
		if not v30 then
			continue
		end
		local v31 = v_u_3.Panel(v25, "PieceStat_" .. v29, 240, v28 * 48 + 107, 446, 44, v_u_4.line)
		v_u_2.StatIcon(v31, v29 == "spd" and "INTERVAL" or v_u_7[v29], 9, 7, 30)
		v_u_3.Text(v31, "StatName", v_u_7[v29], 45, 5, 130, 34, 17, v_u_4.silver)
		local v32 = v_u_3.Text
		local v33 = "StatRange"
		local v34
		if v29 == "hp" or v29 == "atk" then
			v34 = "+" .. v30[1] .. " - " .. v30[2]
		else
			v34 = "+" .. v_u_1.DropPercent(v30[1]) .. " - " .. v_u_1.DropPercent(v30[2])
		end
		v32(v31, v33, v34, 174, 5, 256, 34, 19, v_u_4.green, Enum.TextXAlignment.Right)
		v28 = v28 + 1
	end
	local v35 = v_u_1.GearPassiveText(p18)
	local v36 = 306
	local v37
	if v35 then
		local v38 = v_u_3.Panel(v25, "PassivePanel", 24, v36, 666, 88, v_u_4.cyan)
		v_u_3.Text(v38, "PiecePassive", p18.passive and ("PASSIVE / " .. p18.passive or "PASSIVE") or "PASSIVE", 12, 6, 642, 24, 18, v_u_4.cyan)
		v_u_3.Text(v38, "PieceEffects", v35, 12, 30, 642, 51, 18, v_u_4.silver)
		v37 = v36 + 96
	else
		v_u_3.Text(v25, "PieceEffects", "NO PASSIVE", 24, v36, 666, 42, 19, v_u_4.muted, v_u_6)
		v37 = v36 + 50
	end
	if p18.ability then
		local v39 = v_u_3.Panel(v25, "GearSkillPanel", 24, v37, 666, 94, v_u_4.purple)
		v_u_3.Text(v39, "PieceSkill", p18.ability, 12, 6, 642, 24, 18, v_u_4.gold)
		local v40 = v_u_1.GearActiveText(p18) .. "  Ready " .. p18.first .. "s, cooldown " .. p18.cd .. "s."
		v_u_3.Text(v39, "PieceActive", v40, 12, 30, 642, 57, 18, v_u_4.silver)
		v37 = v37 + 102
	end
	if p18.set then
		local v41 = p18.set == "night" and "NIGHT SET (2) / +15% ATK / +3% LIFESTEAL" or "DAWN SET (2) / +8% HP / +5% SPECIAL"
		v_u_3.Text(v25, "PieceSet", v41, 24, v37, 666, 32, 18, v_u_4.green, v_u_6)
	end
	v_u_3.Button(v25, "BackToDrops", "BACK TO DROPS", 120, v24 - 70, 476, 56, p21, v_u_4.blue, 23)
end
v_u_5.Piece = v_u_42
local function v_u_82(p_u_43, p_u_44, p45, p46, p_u_47, p_u_48, p_u_49) -- name: tiles
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_4, (copy) v_u_6, (copy) v_u_42
	local v50 = p_u_44.Name == "RaidDropItemList"
	local v51 = not v50
	if v51 then
		if #p45 > 5 then
			v51 = p_u_43.gui.AbsoluteSize.X < 920
		else
			v51 = false
		end
	end
	local v52 = #p45
	local v53 = math.min(v52, v51 and 5 or 10)
	if v53 == 0 then
		return 0
	end
	local v54, v55, v56
	if v50 then
		local v57 = 780 / v53
		v54 = math.floor(v57)
		if not v54 then
			v55 = 785 / v53
			v56 = math.floor(v55)
			v54 = math.min(v51 and 105 or 108, v56)
		end
	else
		v55 = 785 / v53
		v56 = math.floor(v55)
		v54 = math.min(v51 and 105 or 108, v56)
	end
	local v58 = v50 and 179 or v54
	for v59, v60 in ipairs(p45) do
		local v_u_61 = v60.g
		local v_u_62 = v60.prob
		local v63 = 5 + (v59 - 1) % v53 * v54
		local v64 = (v59 - 1) / v53
		local v65 = p46 + math.floor(v64) * v54
		local v66 = v_u_3.Frame(p_u_44, "RaidDrop_" .. v_u_61.id, v63, v65, v54 - 5, v58 - 5)
		local v67
		if v50 then
			local v68 = v54 - 12
			v67 = math.min(106, v68)
			if not v67 then
				v67 = v54 - 5
			end
		else
			v67 = v54 - 5
		end
		local v69 = v_u_2.GearArt
		local v70 = (v54 - 5 - v67) / 2
		local v71 = v69(v66, v_u_61, math.floor(v70), 0, v67)
		if v50 then
			local v72 = v67 + 4
			v_u_3.Text(v66, "RaidGearName", v_u_2.DivineView.gear(v_u_61), 1, v72, v54 - 7, 143 - v72, 16, Color3.fromHex(v_u_1.GearTier(v_u_61).color):Lerp(v_u_4.silver, 0.32), v_u_6)
			v_u_3.Text(v66, "RaidItemRate", v_u_1.DropPercent(v_u_62), 1, 144, v54 - 7, 26, 18, v_u_4.gold, v_u_6)
		end
		local v_u_73 = Instance.new("TextButton")
		v_u_73.Name = "InspectDrop_" .. v_u_61.id
		v_u_73.Text = ""
		v_u_73.BackgroundTransparency = 1
		v_u_73.Size = UDim2.fromScale(1, 1)
		v_u_73.ZIndex = v71.ZIndex + 5
		v_u_73.Parent = v66
		v_u_73.Selectable = true
		v_u_73:SetAttribute("Chance", v_u_62)
		v_u_73:SetAttribute("GearName", v_u_2.DivineView.gear(v_u_61))
		local function v75() -- name: open
			-- upvalues: (copy) p_u_44, (copy) p_u_43, (ref) v_u_42, (copy) v_u_61, (copy) v_u_62, (copy) p_u_47, (copy) p_u_48, (copy) p_u_49
			local v_u_74 = p_u_44:IsA("ScrollingFrame") and p_u_44.CanvasPosition.Y or 0
			if p_u_43.audio then
				p_u_43.audio:Play("open")
			end
			v_u_42(p_u_43, v_u_61, v_u_62, p_u_47, function()
				-- upvalues: (ref) p_u_48, (copy) v_u_74
				p_u_48(v_u_74)
			end, p_u_49)
		end
		v_u_2.Actions[v_u_73] = v75
		v_u_73.Activated:Connect(v75)
		v_u_73.Destroying:Connect(function()
			-- upvalues: (ref) v_u_2, (copy) v_u_73
			v_u_2.Actions[v_u_73] = nil
		end)
	end
	if v51 then
		local v76 = {}
		for _, v77 in ipairs(p45) do
			v76[v77.g.r] = (v76[v77.g.r] or 0) + 1
		end
		local v78 = 0
		for v79 = 1, 5 do
			if not v76[v79] then
				continue
			end
			local v80 = v79 == 1 and v_u_1.Rarity[1] or v_u_1.GearRarity[v79]
			v_u_3.Text(p_u_44, "PoolTier" .. v79, v80.name .. " x" .. v76[v79], 543, p46 + v78 * 50 + 13, 232, 43, 21, Color3.fromHex(v80.color):Lerp(v_u_4.silver, 0.28))
			v78 = v78 + 1
		end
	end
	local v81 = #p45 / v53
	return math.ceil(v81) * v58
end
function v_u_5.Raid(p_u_83, p_u_84, p_u_85, p86, p_u_87) -- name: Raid
	-- upvalues: (copy) v_u_1, (copy) v_u_16, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_82, (copy) v_u_5, (copy) v_u_6
	local v88 = v_u_1.RaidBosses[p_u_84]
	local v89, v_u_90 = v_u_1.RaidDifficulty(p_u_85)
	local v91 = p_u_83:ReferenceModal(v88.name, 856, 608, p_u_87 or function()
		-- upvalues: (copy) p_u_83, (copy) p_u_84, (copy) v_u_90
		p_u_83:Raid(p_u_84, v_u_90)
	end)
	v_u_16(v91)
	p_u_83.modalPage = "raid_drops"
	local v_u_92 = v_u_2.Scroll(v91, 28, 54, 806, 532, 850)
	v_u_92.Name = "RaidDropItemList"
	local v93 = v_u_1.DropMultiplier(p_u_83.p)
	local v94, v95 = v_u_1.GearDropOdds({
		["mode"] = "raid",
		["waveBoss"] = true,
		["diff"] = nil,
		["diff"] = p_u_85
	}, p_u_83.gearDropRules or v_u_1.GearDropDefaults, v93)
	local v96 = {}
	for _, v97 in ipairs(v_u_1.Gear) do
		local v98 = v_u_1.GearItemChance(v97, v94, v95, p_u_84)
		if v98 <= 0 then
			continue
		end
		table.insert(v96, {
			["g"] = v97,
			["prob"] = v98
		})
	end
	table.sort(v96, function(p99, p100)
		if p99.g.r == p100.g.r then
			return p99.g.id < p100.g.id
		else
			return p99.g.r < p100.g.r
		end
	end)
	v_u_3.RaidElement(v_u_92, p_u_84, 598, 1, 182, 34)
	v_u_3.Text(v_u_92, "RaidGearRoll", v89.name .. "   /   " .. v_u_1.DropPercent(v94) .. " GEAR CHANCE PER WIN (\195\151" .. v93 .. ")", 4, 0, 583, 36, 19, v_u_4.gold)
	local v102 = 42 + v_u_82(p_u_83, v_u_92, v96, 42, "PER WIN", function(p101)
		-- upvalues: (ref) v_u_5, (copy) p_u_83, (copy) p_u_84, (copy) p_u_85, (copy) p_u_87
		v_u_5.Raid(p_u_83, p_u_84, p_u_85, p101, p_u_87)
	end, v93)
	v_u_3.Text(v_u_92, "RaidDropPrompt", "TAP GEAR FOR STATS, EFFECTS AND DROP RATES", 5, v102 + 1, 776, 28, 17, v_u_4.muted)
	local v103 = v102 + 37
	local v104 = {}
	local v105 = {}
	for _, v106 in ipairs(v_u_1.RaidDifficulties) do
		local v107, v108 = v_u_1.GearDropOdds({
			["mode"] = "raid",
			["waveBoss"] = true,
			["diff"] = nil,
			["diff"] = v106.id
		}, p_u_83.gearDropRules or v_u_1.GearDropDefaults, v93)
		local v109 = v106.name .. " " .. v_u_1.DropPercent(v107 * v108[4])
		table.insert(v105, v109)
		local v110 = v_u_1.DropPool(5, p_u_84, v106.id)
		if v110 then
			v110 = v_u_1.GearById[v110[1]]
		end
		local v111 = v110 and (v_u_1.GearItemChance(v110, v107, v108, p_u_84) or 0) or 0
		local v112 = v106.name .. " " .. v_u_1.DropPercent(v111)
		table.insert(v104, v112)
	end
	v_u_3.Text(v_u_92, "MythicOdds", "MYTHIC  " .. table.concat(v105, "  "), 4, v103, 776, 32, 18, v_u_4.pink)
	v_u_3.Text(v_u_92, "SecretOdds", "SECRET  " .. table.concat(v104, "  "), 4, v103 + 33, 776, 32, 18, Color3.fromHex("E4BEFF"))
	local v113 = v103 + 74
	v_u_3.Text(v_u_92, "RaidMedalsLabel", "AWAKENING MEDALS / INDEPENDENT ROLLS PER PLAYER ON VICTORY", 4, v113, 770, 29, 19, v_u_4.gold)
	local v114 = v113 + 34
	for v115, v116 in ipairs(v88.medals) do
		local v117 = (v115 - 1) % 3
		local v118 = (v115 - 1) / 3
		local v119 = math.floor(v118)
		local v120 = v_u_3.Panel(v_u_92, "Medal_" .. v116, 4 + v117 * 260, v114 + v119 * 169, 252, 160, v_u_4.purple)
		v_u_2.MedalArt(v120, v116, 89, 6, 74)
		local v121 = p_u_83.p.medals[v116] or 0
		local v122 = p_u_83.p.heroes[v116]
		v_u_3.Text(v120, "MedalName", "AWAKENS " .. v_u_1.Heroes[v116].name, 9, 80, 234, 30, 17, v_u_4.pink, v_u_6)
		v_u_3.Text(v120, "MedalStatus", v122 and v122.awake and "ALREADY AWAKE" or "OWNED  " .. v121 .. " / 1", 9, 110, 234, 21, 16, v121 > 0 and v_u_4.green or v_u_4.gold, v_u_6)
		v_u_3.Text(v120, "MedalChance", v_u_1.DropPercent(v89.medalRate) .. " PER WIN", 9, 132, 234, 20, 15, v_u_4.silver, v_u_6)
	end
	local v123 = #v88.medals / 3
	local v124 = v114 + math.ceil(v123) * 169
	local v125 = v88.trait .. "   /   " .. v88.description
	local v126 = v_u_4.silver
	local v127 = v_u_3.Panel(v_u_92, "RaidBossTrait", 2, v124, 780, 87, v_u_4.line)
	v_u_3.Text(v127, "RaidBossTraitText", v125, 14, 7, 750, 73, 19, v126)
	local v128 = v124 + 87 + 9
	local v129 = "SPECIAL   /   " .. v88.special .. "    \226\128\162    LAST STAND AT 20% HP GRANTS A 20% SHIELD FOR 10s."
	local v130 = v_u_4.orange
	local v131 = v_u_3.Panel(v_u_92, "RaidBossSkill", 2, v128, 780, 73, v_u_4.line)
	v_u_3.Text(v131, "RaidBossSkillText", v129, 14, 7, 750, 59, 19, v130)
	local v132 = v128 + 73 + 9
	local v133 = v_u_4.red
	local v134 = v_u_3.Panel(v_u_92, "RaidRage", 2, v132, 780, 72, v_u_4.line)
	v_u_3.Text(v134, "RaidRageText", "RAGE   /   +15% ATK EVERY 10s. INTERRUPT ANNIHILATION WITH DAMAGE, STUN OR FREEZE.", 14, 7, 750, 58, 19, v133)
	local v135 = v132 + 72 + 9
	local v136 = "100%   /   " .. v_u_2.Integer(v_u_1.RaidGemQuote(p_u_83.p, p_u_84, v89)) .. " GEMS (" .. v_u_1.GemBonusLabel(p_u_83.p) .. ")   +   " .. v89.ore .. " ORE   +   " .. v_u_1.RaidScrollText(p_u_85)
	local v137 = v_u_4.gold
	local v138 = v_u_3.Panel(v_u_92, "RaidOtherRewards", 2, v135, 780, 68, v_u_4.line)
	v_u_3.Text(v138, "RaidOtherRewardsText", v136, 14, 7, 750, 54, 19, v137)
	local v139 = v135 + 68 + 9
	v_u_92.CanvasSize = UDim2.fromOffset(0, v139 + 5)
	v_u_92.CanvasPosition = Vector2.new(0, p86 or 0)
	v_u_1.WatchGemPreview(p_u_83, function()
		-- upvalues: (ref) v_u_5, (copy) p_u_83, (copy) p_u_84, (copy) p_u_85, (copy) v_u_92, (copy) p_u_87
		v_u_5.Raid(p_u_83, p_u_84, p_u_85, v_u_92.CanvasPosition.Y, p_u_87)
	end)
end
function v_u_5.World(p_u_140, p_u_141, p142) -- name: World
	-- upvalues: (copy) v_u_16, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_1, (copy) v_u_9, (copy) v_u_82, (copy) v_u_2, (copy) v_u_6
	if p142 then
		local v143 = p_u_140.gui:GetAttribute("ThaiText")
		local v144 = p_u_140:ReferenceModal(v143 and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH CACHE", 856, 570, p_u_141 or function()
			-- upvalues: (copy) p_u_140
			p_u_140:WorldBoss()
		end)
		v_u_16(v144)
		p_u_140.modalPage = "world_drops"
		local v145 = v_u_3.Frame(v144, "WorldDropList", 30, 57, 800, 492)
		v_u_3.Text(v145, "WorldRoll", v143 and "\224\184\170\224\184\184\224\185\136\224\184\161 1 \224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\149\224\185\136\224\184\173\224\184\171\224\184\181\224\184\154   /   \224\185\129\224\184\149\224\184\176\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\148\224\184\185\224\184\163\224\184\178\224\184\162\224\184\165\224\184\176\224\185\128\224\184\173\224\184\181\224\184\162\224\184\148" or "ONE REWARD PER CACHE   /   TAP GEAR FOR STATS", 5, 0, 783, 34, 21, v_u_4.gold)
		local function v146() -- name: back
			-- upvalues: (ref) v_u_5, (copy) p_u_140, (copy) p_u_141
			v_u_5.World(p_u_140, p_u_141, true)
		end
		for v147, v148 in ipairs(v_u_1.WorldEvent.VorakhLoot) do
			local v149 = v_u_1.GearById[v148.id]
			local v150 = v_u_1.WorldEvent.BagOdds(v148.id)
			local v151 = v_u_3.Panel
			local v152 = "WorldPiece" .. v147
			local v153 = 5 + (v147 - 1) % 2 * 393
			local v154 = (v147 - 1) / 2
			local v155 = v151(v145, v152, v153, math.floor(v154) * 120 + 46, 382, 110, v_u_9(v149))
			v_u_82(p_u_140, v155, {
				{
					["g"] = v149,
					["prob"] = v150
				}
			}, 2, "PER BAG", v146)
			v_u_3.Text(v155, "BagItem", v_u_2.DivineView.gear(v149), 120, 8, 248, 48, 20, v_u_4.silver)
			v_u_3.Text(v155, "BagChance", v_u_1.GearTier(v149).name .. "  /  " .. v_u_1.DropPercent(v150), 120, 58, 248, 36, 19, Color3.fromHex(v_u_1.GearTier(v149).color):Lerp(v_u_4.silver, 0.4))
		end
		local v156 = require(script.Parent.EclipsePet)
		local v157 = Color3.fromHex(v_u_1.Rarity[v156.def.r].color)
		local v158 = v_u_3.Panel(v145, "CacheCompanion", 5, 286, 382, 110, v157)
		local v159 = v_u_2.PetTile(v158, 5, 2, 103, v156.def.r)
		v_u_2.PetForms.Apply(v_u_2.Icon(v159, v_u_1.Assets.Icons, 2, 0, 0, v159.Size.X.Offset), v156.def, false)
		v_u_3.Text(v158, "PetName", v_u_2.DivineView.title("pet", v156.def.id, v143 and "\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163\224\184\132\224\184\163\224\184\178\224\184\170" or "ECLIPSE WYRM"), 120, 8, 248, 48, 20, v_u_4.silver)
		v_u_3.Text(v158, "PetChance", "DIVINE  /  " .. v_u_1.DropPercent(v_u_1.WorldEvent.BagOdds(v_u_1.WorldEvent.VorakhPet.id)), 120, 58, 248, 36, 19, v157)
		local v160 = v_u_3.Panel(v145, "CacheOre", 398, 286, 382, 110, v_u_4.line)
		v_u_2.Icon(v160, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 9, 6, 96)
		v_u_3.Text(v160, "OreCount", v143 and "\224\185\129\224\184\163\224\185\136 100" or "100 FORGE ORE", 120, 8, 248, 48, 20, v_u_4.silver)
		v_u_3.Text(v160, "OreChance", v_u_1.DropPercent(v_u_1.WorldEvent.VorakhOreOdds), 120, 58, 248, 36, 19, v_u_4.cyan)
		v_u_3.Text(v145, "WorldDropInfo", v143 and "\224\184\163\224\184\177\224\184\154 1 \224\184\171\224\184\181\224\184\154\224\184\149\224\185\136\224\184\173\224\184\130\224\184\177\224\185\137\224\184\153\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\130\224\184\173\224\184\135\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132 \224\185\128\224\184\155\224\184\180\224\184\148\224\184\171\224\184\181\224\184\154\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" or "ONE CACHE AT EACH VORAKH DAMAGE MILESTONE. OPEN IN INVENTORY.", 12, 406, 759, 60, 18, v_u_4.cyan, v_u_6)
	else
		local v161 = p_u_140:ReferenceModal("ABYSSAL LOOT BAG", 856, 570, p_u_141 or function()
			-- upvalues: (copy) p_u_140
			p_u_140:WorldBoss()
		end)
		v_u_16(v161)
		p_u_140.modalPage = "world_drops"
		local v162 = v_u_3.Frame(v161, "WorldDropList", 30, 57, 800, 492)
		v_u_3.Text(v162, "WorldRoll", "ONE PIECE PER BAG   /   TAP GEAR FOR STATS", 5, 0, 783, 34, 21, v_u_4.gold)
		local v163 = {}
		for _, v164 in ipairs(v_u_1.WorldEvent.BagLoot) do
			local v165 = {
				["g"] = v_u_1.GearById[v164.id],
				["prob"] = v_u_1.WorldEvent.BagOdds(v164.id)
			}
			table.insert(v163, v165)
		end
		for v166, v167 in ipairs(v163) do
			local v168 = 46 + (v166 - 1) * 113
			local v169 = v_u_3.Panel(v162, "WorldPiece" .. v166, 5, v168, 772, 108, v_u_9(v167.g))
			v_u_82(p_u_140, v169, { v167 }, 2, "PER BAG", function()
				-- upvalues: (ref) v_u_5, (copy) p_u_140, (copy) p_u_141
				v_u_5.World(p_u_140, p_u_141)
			end)
			v_u_3.Text(v169, "BagItem", v167.g.name, 125, 11, 595, 43, 25, v_u_4.silver)
			local v170 = v_u_3.Text
			local v171 = v_u_1.GearTier(v167.g).name .. "   /   " .. v_u_1.DropPercent(v167.prob)
			local v172 = v167.g
			v170(v169, "BagChance", v171, 125, 56, 599, 36, 21, Color3.fromHex(v_u_1.GearTier(v172).color):Lerp(v_u_4.silver, 0.36))
		end
		v_u_3.Text(v162, "WorldDropInfo", "EACH DAMAGE MILESTONE AWARDS ONE BAG. OPEN YOUR BAGS IN THE INVENTORY.", 12, 402, 759, 65, 18, v_u_4.cyan, v_u_6)
	end
end
return v_u_5
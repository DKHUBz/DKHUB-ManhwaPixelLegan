-- Path : ReplicatedStorage.ManhwaPixel.DropRatesView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v_u_4 = v_u_1.DropPercent
local v_u_5 = {}
local function v11(p6, p7, p8) -- name: index
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	for v9 = 1, 5 do
		for _, v10 in ipairs(v_u_1.DropPool(v9, p6) or {}) do
			v_u_5[v10] = { p7, p8 }
		end
	end
end
local v12 = {}
for _, v13 in ipairs(v_u_1.Raid.Order) do
	v11(v13, 3, v13)
end
for _, v14 in ipairs(v_u_1.Elements) do
	v11("element/" .. v14, 7, v14)
end
for v15 in ipairs(v_u_1.DungeonActs) do
	v11("dungeon/" .. v15, 8, v15)
end
for v16 in ipairs(v_u_1.Rush.Bosses) do
	v11("rush/" .. v16, 9, v16)
end
local function v_u_32(p_u_17, p_u_18) -- name: secret
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_32
	local v19 = require(script.Parent.MenuKit)
	local v20 = v19.Page(p_u_17, "SECRET BOSS", 1000, 505, p_u_18)
	p_u_17.modalPage = "eclipse_rates"
	local v21 = Enum.TextXAlignment.Center
	local v22 = v_u_1.SecretTreasureRate(p_u_17.p)
	local v_u_23 = v_u_1.DropMultiplier(p_u_17.p)
	v_u_2.Icon(v20, v_u_1.Assets.IronEclipse, 0, 28, 48, 99)
	v19.Text(v20, "EclipseSource", "INFINITE / IRON ECLIPSE ONLY", 143, 54, 580, 42, 24, v_u_3.gold)
	v19.Text(v20, "EclipseHint", "ONE TREASURE ROLL PER WIN", 143, 96, 580, 36, 18, v_u_3.silver)
	v19.Text(v20, "EclipseTotal", "GEAR " .. v_u_4(v22) .. " (\195\151" .. v_u_23 .. ")", 722, 62, 254, 65, 25, v_u_3.cyan, v21)
	local v24 = 0
	for _, v25 in ipairs(v_u_1.SecretTrial.loot) do
		v24 = v24 + v25.weight
	end
	for v26, v27 in ipairs(v_u_1.SecretTrial.loot) do
		local v_u_28 = v_u_1.GearById[v27.id]
		local v_u_29 = v22 * v27.weight / v24
		local v30 = Color3.fromHex(v_u_1.GearTier(v_u_28).color)
		local _, v31 = v19.Button(v20, "EclipseGear" .. v26, "", 24 + (v26 - 1) * 240, 152, 230, 242, function()
			-- upvalues: (copy) p_u_17, (copy) v_u_28, (copy) v_u_29, (ref) v_u_32, (copy) p_u_18, (copy) v_u_23
			require(script.Parent.BossLootView).Piece(p_u_17, v_u_28, v_u_29, "PER WIN", function()
				-- upvalues: (ref) v_u_32, (ref) p_u_17, (ref) p_u_18
				v_u_32(p_u_17, p_u_18)
			end, v_u_23)
		end, v30)
		v31.BackgroundColor3 = v_u_3.bg
		v31:SetAttribute("ActualDropChance", v_u_29)
		v_u_2.GearArt(v31, v_u_28, 55, 6, 120)
		v19.Text(v31, "Name", v_u_2.DivineView.gear(v_u_28), 6, 132, 218, 35, 17, v30, v21)
		v19.Text(v31, "Rarity", v_u_1.GearTier(v_u_28).name, 6, 170, 218, 26, 16, v_u_3.silver, v21)
		v19.Text(v31, "Odds", v_u_4(v_u_29), 6, 198, 218, 35, 22, v_u_3.gold, v21)
	end
	v19.Text(v20, "InspectHint", "TAP GEAR FOR STATS", 26, 411, 450, 64, 18, v_u_3.muted, v21)
	v19.Button(v20, "ReturnFromEclipse", "BACK", 504, 411, 470, 64, p_u_18, v_u_3.blue, 22)
end
function v12.Attach(p33) -- name: Attach
	-- upvalues: (copy) v_u_32, (copy) v_u_1, (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4
	function p33.GearRatesFor(p34, p35, p36) -- name: GearRatesFor
		-- upvalues: (ref) v_u_32, (ref) v_u_1, (ref) v_u_5
		if not p35 then
			return p34:DropRates(nil, p36)
		end
		if p35.guildTier then
			return require(script.Parent.ModeLoot).GuardianLoot(p34, p35.guildTier, p36)
		end
		if p35.secretOnly then
			return v_u_32(p34, p36)
		end
		if p35.ny then
			return require(script.Parent.NYMenu).Rates(p34, p36, p35.id)
		end
		if p35.eventOnly then
			p34.vorakhRates = p35.id:sub(1, 7) == "vorakh_"
			return p34:DropRates(6, p36)
		end
		if p35.storyChapter then
			local v37 = p35.storyChapter
			for v38 = p35.storyDiff or 1, 4 do
				for v39 = v37 * 5, v37 * 5 - 4, -1 do
					for _, v40 in ipairs(v_u_1.StoryAtlas.Preview(v39, v38, p34.gearDropRules or v_u_1.GearDropDefaults, v_u_1.DropMultiplier(p34.p))) do
						if v40.id ~= p35.id then
							continue
						end
						return p34:Story(v38, v37, v39, p36)
					end
				end
			end
			return p34:Story(p35.storyDiff or 1, v37, nil, p36)
		end
		if p35.craft then
			return p34:Smith("craft", p35.id, {
				["guide"] = p36
			})
		end
		if p35.raidDifficulty then
			p34.rateBoss = v_u_1.RaidGearBoss[p35.id]
			return p34:DropRates(p35.raidDifficulty == 1 and 3 or (p35.raidDifficulty == 3 and 4 or 5), p36)
		end
		local v41 = v_u_5[p35.id]
		if not v41 then
			return p34:DropRates(2, p36)
		end
		local v42 = v41[1]
		local v43 = v41[2]
		if v42 == 3 then
			p34.rateBoss = v43
			local v44 = p34.raidSelectedDifficulty or 1
			local v45 = #v_u_1.RaidDifficulties
			v42 = v42 + (math.clamp(v44, 1, v45) - 1)
		elseif v42 == 7 then
			p34.rateElement = v43
		elseif v42 == 8 then
			p34.rateFloor = v43
			p34.rateFloorBoss = true
		elseif v42 == 9 then
			p34.rateRush = v43
		end
		return p34:DropRates(v42, p36)
	end
	function p33.DropRates(p_u_46, p47, p_u_48, p_u_49) -- name: DropRates
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_4, (ref) v_u_32
		local v50 = p47 or (p_u_46.dropRateTab or 2)
		p_u_46.dropRateTab = v50
		p_u_46.modalPage = "drop_rates"
		local v51 = require(script.Parent.MenuKit)
		local v52 = v51.Page(p_u_46, "GEAR / DROP RATES", 1120, 664, p_u_48 or function()
			-- upvalues: (copy) p_u_46
			p_u_46:Inventory()
		end)
		p_u_46.modalPage = "drop_rates"
		local v53 = p_u_46.gearDropRules or v_u_1.GearDropDefaults
		local v_u_54 = v_u_1.DropMultiplier(p_u_46.p)
		local v55 = {
			{
				"NORMAL WAVE",
				{
					["mode"] = "infinite"
				}
			},
			{
				"BOSS WAVE",
				{
					["mode"] = "infinite",
					["waveBoss"] = true
				}
			},
			{
				"RAID NORMAL",
				{
					["mode"] = "raid",
					["waveBoss"] = true,
					["diff"] = 1
				}
			},
			{
				"RAID NIGHTMARE",
				{
					["mode"] = "raid",
					["waveBoss"] = true,
					["diff"] = 3
				}
			},
			{
				"RAID ABYSS",
				{
					["mode"] = "raid",
					["waveBoss"] = true,
					["diff"] = 4
				}
			}
		}
		table.insert(v55, {
			"WORLD BOSS BAG",
			{
				["mode"] = "world"
			}
		})
		table.insert(v55, {
			"ELEMENT",
			{
				["mode"] = "element",
				["waveBoss"] = true
			}
		})
		local v56 = {
			"DUNGEON",
			{
				["mode"] = "dungeon",
				["waveBoss"] = nil,
				["waveBoss"] = p_u_46.rateFloorBoss == true
			}
		}
		table.insert(v55, v56)
		local v57 = {}
		local v58 = {
			["mode"] = "rush",
			["waveBoss"] = true,
			["wave"] = nil
		}
		local v59 = p_u_46.rateRush or 1
		local v60 = #v_u_1.Rush.Bosses
		v58.wave = math.clamp(v59, 1, v60)
		__set_list(v57, 1, {"BOSS RUSH", v58})
		table.insert(v55, v57)
		local v61 = #v55
		local v_u_62 = math.clamp(v50, 1, v61)
		local v63 = v55[v_u_62][2]
		local v_u_64 = v63.mode == "world"
		if v_u_64 and p_u_46.vorakhRates == nil then
			p_u_46.vorakhRates = v_u_1.WorldEvent.IsVorakh(v_u_1.WorldEvent.Display(os.time()))
		end
		local v65 = v63.mode == "raid"
		local v66 = not v65 or p_u_46.rateBoss or (p_u_46.raidSelectedHero or "shadow")
		local v67 = v_u_62 == 7 and true or v_u_62 == 8
		if v_u_62 == 9 then
			local v_u_68 = v63.wave
			local v69 = v_u_1.Rush.Bosses[v_u_68]
			v66 = v_u_1.LootKey(v63)
			v51.Button(v52, "PreviousRush", "<", 24, 101, 106, 64, function()
				-- upvalues: (copy) p_u_46, (copy) v_u_68, (ref) v_u_1, (copy) p_u_48
				p_u_46.rateRush = (v_u_68 - 1 + -1) % #v_u_1.Rush.Bosses + 1
				p_u_46:DropRates(9, p_u_48)
			end, v_u_3.blue, 26)
			v51.Button(v52, "NextRush", ">", 987, 101, 106, 64, function()
				-- upvalues: (copy) p_u_46, (copy) v_u_68, (ref) v_u_1, (copy) p_u_48
				p_u_46.rateRush = (v_u_68 - 1 + 1) % #v_u_1.Rush.Bosses + 1
				p_u_46:DropRates(9, p_u_48)
			end, v_u_3.blue, 26)
			local v70 = v51.Frame(v52, "RushIdentity", 143, 98, 832, 70)
			v_u_2.EnemyArt(v70, v69.enemy, 10, 0, 90, 70)
			v51.Text(v70, "RushIndex", v_u_68 .. " / " .. #v_u_1.Rush.Bosses, 109, 0, 125, 70, 23, v_u_3.cyan, Enum.TextXAlignment.Center)
			v51.Text(v70, "RushTitle", v69.name, 250, 0, 493, 70, 23, v_u_3.gold, Enum.TextXAlignment.Center)
			v_u_2.Icon(v70, v_u_1.Assets.Badges, v_u_1.ElementIcons[v69.element], 760, 9, 50)
		elseif v67 then
			local v_u_71 = v_u_62 == 8
			local v72
			if v_u_71 then
				v72 = p_u_46.rateFloor or 1
			else
				v72 = p_u_46.rateElement or "fire"
			end
			if v_u_71 then
				v63.wave = v72 * 5
			else
				v63.element = v72
			end
			v66 = v_u_1.LootKey(v63)
			for v73, v_u_74 in ipairs(v_u_71 and {
				1,
				2,
				3,
				4
			} or v_u_1.Elements) do
				local v75 = v_u_71 and "FLOOR " .. (v73 - 1) * 5 + 1 .. " - " .. v73 * 5 or string.upper(v_u_74)
				v51.Button(v52, "RatePool_" .. v_u_74, v75, 24 + (v73 - 1) * 214, 96, 208, 46, function()
					-- upvalues: (copy) v_u_71, (copy) p_u_46, (copy) v_u_74, (ref) v_u_62, (copy) p_u_48
					if v_u_71 then
						p_u_46.rateFloor = v_u_74
					else
						p_u_46.rateElement = v_u_74
					end
					p_u_46:DropRates(v_u_62, p_u_48)
				end, v72 == v_u_74 and v_u_3.gold or v_u_3.line, 17)
			end
			if v_u_71 then
				v51.Button(v52, "FloorBossToggle", v63.waveBoss and "BOSS WAVE" or "NORMAL WAVE", 880, 96, 208, 46, function()
					-- upvalues: (copy) p_u_46, (ref) v_u_62, (copy) p_u_48
					p_u_46.rateFloorBoss = not p_u_46.rateFloorBoss
					p_u_46:DropRates(v_u_62, p_u_48)
				end, v_u_3.blue, 17)
			end
		end
		if v65 then
			v66 = not v_u_1.RaidBosses[v66] and "shadow" or v66
			p_u_46.rateBoss = v66
			for v76, v_u_77 in ipairs(v_u_1.Raid.Order) do
				local v78 = v51.Button(v52, "RateBoss_" .. v_u_77, "", 24 + (v76 - 1) * 360, 96, 352, 46, function()
					-- upvalues: (copy) p_u_46, (copy) v_u_77, (ref) v_u_62, (copy) p_u_48
					p_u_46.rateBoss = v_u_77
					p_u_46:DropRates(v_u_62, p_u_48)
				end, v66 == v_u_77 and v_u_3.gold or v_u_3.line, 18)
				v51.Text(v78, "BossName", v_u_1.RaidBosses[v_u_77].name, 2, 0, 171, 32, 17, v_u_3.silver, Enum.TextXAlignment.Center)
				v51.RaidElement(v78, v_u_77, 174, 1, 162, 30)
			end
		end
		for v_u_79, v80 in ipairs(v55) do
			v51.Button(v52, "DropContext_" .. v_u_79, v80[1], 24 + (v_u_79 - 1) * 119, 44, 114, 46, function()
				-- upvalues: (copy) p_u_46, (copy) v_u_79, (copy) p_u_48
				p_u_46:DropRates(v_u_79, p_u_48)
			end, v_u_79 == v_u_62 and v_u_3.cyan or v_u_3.line, 16)
		end
		local v81, v82 = v_u_1.GearDropOdds(v55[v_u_62][2], v53, v_u_54)
		local v83 = v_u_64 and "ONE GUARANTEED PIECE PER ABYSSAL BAG / WORLD BOSS DAMAGE MILESTONES" or "ONE GEAR ROLL PER CLEAR / " .. v_u_4(v81) .. " CHANCE (\195\151" .. v_u_54 .. ") / EACH ITEM CHANCE SHOWN BELOW"
		local v84 = v_u_62 == 9 and 82 or ((v65 or v67) and 54 or 0)
		if v_u_64 then
			local v85 = p_u_46.gui:GetAttribute("ThaiText")
			v51.Button(v52, "AbyssalOdds", v85 and "\224\184\150\224\184\184\224\184\135\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181" or "ABYSSAL", 24, 100, 162, 46, function()
				-- upvalues: (copy) p_u_46, (copy) p_u_48
				p_u_46.vorakhRates = false
				p_u_46:DropRates(6, p_u_48)
			end, p_u_46.vorakhRates and v_u_3.line or v_u_3.cyan, 18)
			v51.Button(v52, "VorakhOdds", v85 and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH", 196, 100, 162, 46, function()
				-- upvalues: (copy) p_u_46, (copy) p_u_48
				p_u_46.vorakhRates = true
				p_u_46:DropRates(6, p_u_48)
			end, p_u_46.vorakhRates and v_u_3.cyan or v_u_3.line, 18)
			if p_u_46.vorakhRates then
				v83 = (v85 and "\224\184\170\224\184\184\224\185\136\224\184\161 1 \224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165  /  %s %s  /  \224\185\129\224\184\163\224\185\136 100 %s" or "1 ROLL  /  %s %s  /  100 ORE %s"):format(v_u_2.DivineView.title("pet", v_u_1.WorldEvent.VorakhPet.id, v85 and "\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163\224\184\132\224\184\163\224\184\178\224\184\170" or "ECLIPSE WYRM"), v_u_4(v_u_1.WorldEvent.BagOdds(v_u_1.WorldEvent.VorakhPet.id)), v_u_4(v_u_1.WorldEvent.VorakhOreOdds))
			end
			v51.Text(v52, "DropRateExplanation", v83, 369, 98, 512, 48, 17, v_u_3.gold)
		else
			v51.Text(v52, "DropRateExplanation", v83, 24, 98 + v84, 855, 48, 17, v_u_3.gold)
		end
		v51.Button(v52, "StoryRates", "STORY DROPS", 894, 99 + v84, 198, 48, function()
			-- upvalues: (copy) p_u_46, (ref) v_u_62, (copy) p_u_48, (copy) p_u_49
			p_u_46:Story(nil, nil, nil, function()
				-- upvalues: (ref) p_u_46, (ref) v_u_62, (ref) p_u_48, (ref) p_u_49
				p_u_46:DropRates(v_u_62, p_u_48, p_u_49)
			end)
		end, v_u_3.blue, 18)
		local v_u_86 = v_u_2.Scroll(v52, 24, 162 + v84, 1072, 398 - v84, 900)
		v_u_86.Name = "IllustratedGearRates"
		local v87 = 0
		local v88 = v_u_1.Gear
		if v_u_64 and p_u_46.vorakhRates then
			v88 = {}
			for _, v89 in ipairs(v_u_1.WorldEvent.VorakhLoot) do
				local v90 = v_u_1.GearById[v89.id]
				table.insert(v88, v90)
			end
		end
		for _, v_u_91 in ipairs(v88) do
			if v_u_64 and v_u_91.id:sub(1, 7) == "vorakh_" ~= p_u_46.vorakhRates then
				continue
			end
			local v_u_92 = v_u_64 and v_u_1.WorldEvent.BagOdds(v_u_91.id) or v_u_1.GearItemChance(v_u_91, v81, v82, v66)
			if v_u_92 <= 0 then
				continue
			end
			local v93 = v_u_62 == 9 and v87 * 261 + 27 or v87 % 5 * 212
			local v94 = v87 / 5
			local v95 = math.floor(v94) * 188
			v87 = v87 + 1
			local v96 = Color3.fromHex(v_u_1.GearTier(v_u_91).color)
			local v97 = v51.Panel(v_u_86, "DropRateItem_" .. v_u_91.id, v93 + 4, v95 + 4, v_u_62 == 9 and 230 or 202, v_u_62 == 9 and 224 or 176, v96)
			local v98 = v_u_62 == 9 and 40 or 0
			local v99 = v_u_62 == 9 and 214 or 186
			if v_u_62 == 9 then
				v_u_2.GearArt(v97, v_u_91, 52, 8, 122)
			else
				v_u_2.GearArt(v97, v_u_91, 57, 5, 86)
			end
			v51.Text(v97, "DropItemName", v_u_2.DivineView.gear(v_u_91), 8, 94 + v98, v99, 32, 17, v_u_3.silver, Enum.TextXAlignment.Center)
			v51.Text(v97, "DropItemRarity", v_u_1.GearTier(v_u_91).name, 8, 127 + v98, v99, 22, 15, v96, Enum.TextXAlignment.Center)
			v51.Text(v97, "DropItemChance", v_u_4(v_u_92) .. (v_u_64 and " PER BAG" or " PER CLEAR"), 8, 151 + v98, v99, 22, 16, v_u_3.gold, Enum.TextXAlignment.Center)
			v97:SetAttribute("ActualDropChance", v_u_92)
			local v_u_100 = Instance.new("TextButton")
			v_u_100.Name = "ViewDrop_" .. v_u_91.id
			v_u_100.BackgroundTransparency = 1
			v_u_100.Text = ""
			v_u_100.Size = UDim2.fromScale(1, 1)
			v_u_100.ZIndex = v97.ZIndex + 8
			v_u_100.Parent = v97
			local function v109() -- name: inspect
				-- upvalues: (copy) v_u_86, (copy) p_u_46, (copy) v_u_91, (copy) v_u_92, (copy) v_u_64, (ref) v_u_62, (copy) p_u_48, (copy) v_u_54
				local v_u_101 = v_u_86.CanvasPosition.Y
				local v102 = require(script.Parent.BossLootView).Piece
				local v103 = p_u_46
				local v104 = v_u_91
				local v105 = v_u_92
				local v106 = v_u_64 and "PER BAG" or "PER CLEAR"
				local function v107()
					-- upvalues: (ref) p_u_46, (ref) v_u_62, (ref) p_u_48, (copy) v_u_101
					p_u_46:DropRates(v_u_62, p_u_48, v_u_101)
				end
				local v108
				if v_u_64 then
					v108 = nil
				else
					v108 = v_u_54 or nil
				end
				v102(v103, v104, v105, v106, v107, v108)
			end
			v_u_2.Actions[v_u_100] = v109
			v_u_100.Activated:Connect(v109)
			v_u_100.Destroying:Connect(function()
				-- upvalues: (ref) v_u_2, (copy) v_u_100
				v_u_2.Actions[v_u_100] = nil
			end)
		end
		local v110 = UDim2.fromOffset
		local v111 = 0
		local v112
		if v_u_62 == 9 then
			v112 = 242
		else
			local v113 = v87 / 5
			v112 = math.ceil(v113) * 188 + 8
		end
		v_u_86.CanvasSize = v110(v111, v112)
		v_u_86.CanvasPosition = Vector2.new(0, p_u_49 or 0)
		local function v_u_114() -- name: again
			-- upvalues: (copy) p_u_46, (ref) v_u_62, (copy) p_u_48, (copy) v_u_86
			p_u_46:DropRates(v_u_62, p_u_48, v_u_86.CanvasPosition.Y)
		end
		v51.Text(v52, "DropRulesFootnote", v_u_64 and "OPEN BAGS IN INVENTORY" or "TAP GEAR FOR STATS", 24, 574, 502, 66, 18, v_u_3.muted)
		v51.Button(v52, "GuildGearRates", "GUILD BOSS", 540, 574, 274, 64, function()
			-- upvalues: (copy) p_u_46, (copy) v_u_114
			require(script.Parent.ModeLoot).GuardianLoot(p_u_46, p_u_46.guildTier or 1, v_u_114)
		end, v_u_3.green, 19)
		v51.Button(v52, "SecretGearRates", "SECRET BOSS", 824, 574, 272, 64, function()
			-- upvalues: (ref) v_u_32, (copy) p_u_46, (copy) v_u_114
			v_u_32(p_u_46, v_u_114)
		end, v_u_3.purple, 19)
	end
end
return v12
-- Path : ReplicatedStorage.ManhwaPixel.ModeLoot
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v_u_5 = {}
local v_u_6 = Enum.TextXAlignment.Center
local function v_u_13(p7, p8, p9, p10, p11) -- name: icon
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if p8 == "core" then
		local v12 = v_u_2.Icon(p7, require(script.Parent.GuildVarkuun).asset, 0, p9, p10, p11)
		v12.ImageRectOffset = Vector2.new(82, 840)
		v12.ImageRectSize = Vector2.new(86, 93)
		return v12
	elseif p8 == "egg" or p8 == "beast" then
		return v_u_2.EggTile(p7, p8, p9 - 4, p10 - 4, p11 + 8)
	else
		if v_u_1.ItemTier[p8] then
			p7 = v_u_2.ItemTile(p7, p9 - 4, p10 - 4, p11 + 8, v_u_1.ItemTier[p8])
			p11 = p7.Size.X.Offset - 6
			p9 = 3
			p10 = 3
		end
		if p8 == "capsule" then
			return v_u_2.Icon(p7, "capsule_coin", 0, p9, p10, p11)
		elseif p8 == "arenaTokens" then
			return v_u_2.StatIcon(p7, "GRADE", p9, p10, p11)
		elseif p8 == "gems" then
			return v_u_2.Gem(p7, false, p9, p10, p11)
		elseif p8 == "bag" then
			return v_u_2.Icon(p7, v_u_1.Assets.Icons, 3, p9, p10, p11)
		elseif p8 == "guildToken" then
			return v_u_2.Icon(p7, v_u_1.Assets.Stats, v_u_1.StatIcons.DEFENSE, p9, p10, p11)
		elseif p8 == "key" then
			return v_u_2.Icon(p7, v_u_1.Assets.ElementKey, 0, p9, p10, p11)
		else
			return v_u_2.Icon(p7, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork[p8], p9, p10, p11)
		end
	end
end
local function v_u_22(p14, p15, p16, p17, p18, p19) -- name: row
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_1, (copy) v_u_13, (copy) v_u_3
	local v20 = v_u_2.Frame(p14, "Reward_" .. p15, 2, (p15 - 1) * 88, 548, 82, v_u_4.bg)
	if type(p16) == "table" then
		local v21 = v_u_1.GearById[p16.def]
		v_u_2.GearArt(v20, v21, 8, 5, 72, p16)
		p19 = Color3.fromHex(v_u_1.GearRarity[v21.r].color)
	else
		v_u_13(v20, p16, 13, 10, 62)
	end
	v_u_3.Text(v20, "ItemName", p17, 92, 6, 446, 34, 22, p19 or v_u_4.gold)
	v_u_3.Text(v20, "Condition", p18, 92, 42, 446, 32, 17, v_u_4.silver)
end
function v_u_5.Open(p_u_23, p_u_24, p25) -- name: Open
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_2, (copy) v_u_4, (copy) v_u_3, (copy) v_u_22
	local v_u_26 = p25 or function()
		-- upvalues: (copy) p_u_23
		p_u_23:Modes()
	end
	if p_u_24 == "raid" then
		p_u_23:RaidDrops(p_u_23.raidSelectedHero or "shadow", nil, v_u_26)
		return
	elseif p_u_24 == "world" then
		require(script.Parent.BossLootView).World(p_u_23, v_u_26)
	else
		local function v_u_27() -- name: again
			-- upvalues: (ref) v_u_5, (copy) p_u_23, (copy) p_u_24, (ref) v_u_26
			v_u_5.Open(p_u_23, p_u_24, v_u_26)
		end
		local v28 = p_u_23.dungeonDiff or 1
		local v29 = v_u_1.DungeonTiers[v28]
		local v30 = p_u_23:ReferenceModal(p_u_24 == "dungeon" and "DUNGEON / " .. v29.name .. " / LOOT" or v_u_1.ModeById[p_u_24].name .. " / LOOT", 1080, 634, v_u_26)
		p_u_23.modalPage = "mode_loot"
		v_u_1.WatchGemPreview(p_u_23, function()
			-- upvalues: (ref) v_u_5, (copy) p_u_23, (copy) p_u_24, (ref) v_u_26
			v_u_5.Open(p_u_23, p_u_24, v_u_26)
		end)
		local v31 = p_u_23.gearDropRules or v_u_1.GearDropDefaults
		local v32 = v_u_1.DropMultiplier(p_u_23.p)
		local v33 = {}
		local v_u_34 = {}
		local function v36(...) -- name: add
			-- upvalues: (copy) v_u_34
			local v35 = v_u_34
			table.insert(v35, { ... })
		end
		if p_u_24 == "dungeon" then
			for v37, v38 in ipairs(v_u_1.DungeonActs) do
				local v39 = table.clone(v38.roster)
				local v40 = v38.boss
				table.insert(v39, v40)
				local v41 = { "F" .. v37 * 5 - 4 .. "-" .. v37 * 5 .. " / " .. v38.name, v39, "BOSS / " .. v_u_1.Enemies[v38.boss].name .. " / +" .. v_u_1.ExtraBossGems(p_u_23.p, {
						["mode"] = "dungeon",
						["diff"] = nil,
						["waveBoss"] = true,
						["wave"] = nil,
						["diff"] = v28,
						["wave"] = v37 * 5
					}) .. " GEMS" }
				table.insert(v33, v41)
			end
			v36("gems", v_u_2.Integer(v_u_1.BattleGems(p_u_23.p, v29.gems)) .. " GEMS", "Floor 20 clear bonus")
			v36("ore", v29.ore .. " ORE", "Floor 20 clear bonus")
			v36("egg", v29.egg .. " PET EGGS", "Floor 20 clear bonus")
			v36("crest", v29.crest .. " CREST TOKENS", "Floor 20 clear bonus")
		elseif p_u_24 == "element" then
			for _, v42 in ipairs(v_u_1.Elements) do
				local v43 = v_u_1.ElementBosses[v42]
				local v44 = {
					string.upper(v42) .. " / " .. v_u_1.Enemies[v43].name,
					{ v43 },
					"BRING " .. string.upper(v_u_1.Counter(v42))
				}
				table.insert(v33, v44)
			end
			v36("gems", v_u_2.Integer(v_u_1.SingleWinGems(p_u_23.p, "element")) .. " GEMS", "Per win / 1 key per fight")
			v36("ore", v_u_1.SingleWaveWins.element.ore .. " ORE", "Total per win")
			v36("crest", "10 CREST TOKENS", "Clear bonus")
		elseif p_u_24 == "guild" then
			for _, v45 in ipairs(v_u_1.GuildTiers) do
				local v46 = {
					v45.name .. " / " .. v_u_1.Enemies[v45.enemy].name,
					{ v45.enemy },
					v_u_2.Integer(v_u_1.BlueGems(p_u_23.p, v45.gems)) .. " GEMS / " .. v_u_2.Integer(v45.ore) .. " ORE"
				}
				table.insert(v33, v46)
			end
			v36("egg", "2 PET EGGS", "Claim after the shared victory")
			for v47, v48 in ipairs(v_u_1.GuildTiers) do
				local v49 = v_u_1.GuardianRewards(v47, p_u_23.p)
				v36("bag", v48.name .. " / " .. v49.guildLootBags .. " GUILD LOOT BAG", v49.crestTokens .. " CRESTS  /  " .. v49.guildTokens .. " GUILD TOKENS")
				if v49.elementKeys > 0 then
					v36("key", "ELEMENTAL KEY", v48.name .. "  /  +" .. v49.elementKeys)
				end
				if v49.bastionCores <= 0 then
					continue
				end
				v36("core", "BASTION CORE", "ABYSS / +1 CORE / GUILD SHOP")
			end
		elseif p_u_24 == "rush" then
			for v50, v51 in ipairs(v_u_1.Rush.Bosses) do
				local v52 = {
					"BOSS " .. v50 .. " / " .. v51.name,
					{ v51.enemy },
					"PILE " .. v_u_2.Integer(v_u_1.BattleGems(p_u_23.p, v_u_1.Rush.Pile(v50))) .. " GEMS"
				}
				table.insert(v33, v52)
			end
			v36("gems", "BANK YOUR PILE", "Bank to keep the current pile")
			v36("beast", "1 BEAST EGG", "Defeat all 10 bosses")
			v36("gems", v_u_2.Integer(v_u_1.BattleGems(p_u_23.p, v_u_1.Rush.FirstClearGems)) .. " GEMS", "First full clear only")
			v36("ore", "200 ORE", "First full clear only")
			v36("crest", "10 CREST TOKENS", "First full clear only")
		elseif p_u_24 == "arena" then
			table.insert(v33, {
				"AI RIVALS",
				{},
				"4 DISTINCT HUNTERS"
			})
			v36("arenaTokens", "ARENA TOKENS", "WIN +10 / LOSS +2")
			v36("gems", v_u_2.Integer(v_u_1.SingleWinGems(p_u_23.p, "arena")) .. " GEMS", "Victory / +25 rating")
			v36("ore", v_u_1.SingleWaveWins.arena.ore .. " ORE", "Total per win / defeat costs 15 rating")
		else
			table.insert(v33, {
				"HUNTER SQUADS",
				{},
				"3 HUNTERS / 4 ON BOSS WAVES"
			})
			table.insert(v33, {
				"BOSS EVERY 5 WAVES",
				{},
				"AWAKENED LEADER"
			})
			local v53 = {
				"SECRET / " .. v_u_1.DropPercent(v_u_1.SecretTrial.chance) .. " FROM WAVE " .. v_u_1.SecretTrial.minWave,
				{},
				v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p_u_23.p, v_u_1.SecretTrial.reward) .. " GEMS / " .. v_u_1.SecretTrial.cooldown / 60 .. " MIN COOLDOWN"
			}
			table.insert(v33, v53)
			local v54 = v_u_1.InfiniteGemReductionWave
			local v55 = v_u_1.BattleGems(p_u_23.p, v_u_1.WaveGems({
				["mode"] = "infinite",
				["wave"] = nil,
				["wave"] = v54
			}))
			local v56 = v_u_1.BattleGems(p_u_23.p, v_u_1.WaveGems({
				["mode"] = "infinite",
				["wave"] = nil,
				["waveBoss"] = true,
				["wave"] = v54
			}))
			local v57 = (1 / 0)
			local v58 = 0
			for v59 = 5, v54 - 1, 5 do
				local v60 = v_u_1.ExtraBossGems(p_u_23.p, {
					["mode"] = "infinite",
					["wave"] = nil,
					["waveBoss"] = true,
					["wave"] = v59
				})
				v57 = math.min(v57, v60)
				v58 = math.max(v58, v60)
			end
			if v58 > 0 then
				v36("gems", "WAVE GEMS / 1-" .. v54 - 1, "Scales with wave / +" .. v57 .. "-" .. v58 .. " on a boss wave")
			end
			v36("gems", "WAVE GEMS / " .. v54 .. "+", "NORMAL " .. v55 .. " GEMS / BOSS " .. v56 .. " GEMS")
			local v61 = v31.infiniteOre or v_u_1.GearDropDefaults.infiniteOre
			v36("ore", v61.normal .. " ORE / NORMAL WAVE", "BOSS: " .. v61.bossMin .. "-" .. v61.bossMax .. " ORE / WAVE " .. v61.lateWave .. "+ BOSS: " .. v61.lateMin .. "-" .. v61.lateMax .. " ORE")
			local v62 = v_u_1.SecretTreasureRate(p_u_23.p)
			local v63 = 0
			for _, v64 in ipairs(v_u_1.SecretTrial.loot) do
				v63 = v63 + v64.weight
			end
			for _, v65 in ipairs(v_u_1.SecretTrial.loot) do
				v36({
					["def"] = v65.id
				}, v_u_1.GearById[v65.id].name, "Iron Eclipse / " .. v_u_1.DropPercent(v62 * v65.weight / v63) .. " per win (\195\151" .. v32 .. ")")
			end
			v36("capsule", "PET CAPSULE TOKEN", v_u_1.DropPercent(v_u_1.PetSkins.FreeChance) .. " per Infinite clear", v_u_4.gold)
			v36("key", "ELEMENTAL KEY", v_u_1.DropPercent(v31.elementKey or v_u_1.GearDropDefaults.elementKey) .. " per clear")
		end
		if v_u_1.CrestDropModes[p_u_24] then
			v36("crest", "CREST TOKEN", v_u_1.DropPercent(v_u_1.CrestDropChance) .. " per enemy / separate roll", v_u_4.cyan)
		end
		if p_u_24 ~= "guild" and p_u_24 ~= "rush" then
			v36("egg", "BONUS PET EGG", v_u_1.DropPercent(v_u_1.PetEggDropChance) .. " per wave cleared", v_u_4.cyan)
		end
		v_u_3.Text(v30, "Enemies", p_u_24 == "dungeon" and "ENCOUNTERS  /  GOLD = BOSS" or "ENCOUNTERS", 24, 43, 436, 35, 21, v_u_4.cyan)
		v_u_3.Text(v30, "Rewards", (p_u_23.gui:GetAttribute("ThaiText") and "\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\185\128\224\184\158\224\184\138\224\184\163 " or "GEM BONUS ") .. v_u_1.GemBonusLabel(p_u_23.p, p_u_24 == "guild"), 482, 43, 570, 35, 21, v_u_4.gold)
		local v66 = v_u_2.Scroll
		local v67 = #v33 * 144
		local v68 = v66(v30, 22, 90, 440, 421, (math.max(421, v67)))
		v68.Name = "EncounterList"
		for v_u_69, v70 in ipairs(v33) do
			local v71 = v_u_2.Frame(v68, "Group_" .. v_u_69, 1, (v_u_69 - 1) * 144, 418, 136, v_u_4.bg)
			v_u_3.Text(v71, "Title", v70[1], 10, 3, 398, 30, 18, v_u_4.gold)
			if #v70[2] > 1 then
				for v72, v73 in ipairs(v70[2]) do
					local v74 = 7 + 67 * (v72 - 1)
					if v72 == #v70[2] then
						v_u_2.Frame(v71, "BossEdge", v74 - 2, 32, 66, 67, v_u_4.gold)
						v_u_2.Frame(v71, "BossField", v74, 34, 62, 63, v_u_4.bg)
					end
					v_u_2.EnemyArt(v71, v73, v74, 33, 62, 64)
				end
			elseif #v70[2] == 1 then
				v_u_2.EnemyArt(v71, v70[2][1], 13, 33, 86, 94)
				v_u_3.Text(v71, "Move", p_u_24 == "rush" and v_u_1.Rush.Bosses[v_u_69].special or v_u_1.Enemies[v70[2][1]].special, 108, 38, 302, 48, 17, v_u_4.orange)
			elseif v_u_69 == 3 then
				v_u_2.Portrait(v71, "sage", 165, 25, 80, true)
			else
				for v75 = 1, p_u_24 == "infinite" and v_u_69 == 1 and 3 or 4 do
					local v76 = v_u_2.Portrait
					local v77 = v_u_1.HeroOrder[(v_u_69 - 1) * 4 + v75]
					local v78 = (v75 - 1) * 96 + 10
					local v79 = 34
					local v80 = 68
					local v81
					if v_u_69 == 2 then
						v81 = v75 == 1
					else
						v81 = false
					end
					v76(v71, v77, v78, v79, v80, v81)
				end
			end
			if p_u_24 == "rush" or (p_u_24 == "element" or (p_u_24 == "dungeon" or p_u_24 == "guild")) then
				v_u_3.Button(v71, "PoolPreview" .. v_u_69, "LOOT", 298, 84, 114, 47, function()
					-- upvalues: (copy) p_u_24, (ref) v_u_5, (copy) p_u_23, (copy) v_u_69, (copy) v_u_27, (ref) v_u_1
					if p_u_24 == "guild" then
						v_u_5.GuardianLoot(p_u_23, v_u_69, v_u_27)
					else
						if p_u_24 == "rush" then
							p_u_23.rateRush = v_u_69
						elseif p_u_24 == "element" then
							p_u_23.rateElement = v_u_1.Elements[v_u_69]
						else
							p_u_23.rateFloor = v_u_69
							p_u_23.rateFloorBoss = true
						end
						p_u_23:DropRates(p_u_24 == "rush" and 9 or (p_u_24 == "element" and 7 or 8), v_u_27)
					end
				end, v_u_4.blue, 17)
			end
			local v82 = #v70[2] == 1 and 108 or 10
			v_u_3.Text(v71, "Info", v70[3], v82, 100, ((p_u_24 == "rush" or (p_u_24 == "element" or (p_u_24 == "dungeon" or p_u_24 == "guild"))) and 292 or 410) - v82, 30, 16, v_u_4.silver)
		end
		local v83 = v_u_2.Scroll
		local v84 = #v_u_34 * 88
		local v85 = v83(v30, 480, 90, 578, 421, (math.max(421, v84)))
		v85.Name = "RewardList"
		for v86, v87 in ipairs(v_u_34) do
			v_u_22(v85, v86, table.unpack(v87))
		end
		if p_u_24 == "guild" then
			v_u_3.Button(v30, "OpenGuildBoss", "VIEW GUARDIANS", 26, 533, 1028, 62, function()
				-- upvalues: (copy) p_u_23
				p_u_23.guildPage = "BOSS"
				p_u_23:Guild()
			end, v_u_4.gold, 22)
		else
			local v_u_88 = p_u_24 ~= "arena"
			local v89 = (p_u_24 == "dungeon" and true or p_u_24 == "infinite") and "GEAR / WAVE " .. v_u_1.DropPercent(v_u_1.GearDropOdds({
				["mode"] = nil,
				["waveBoss"] = false,
				["mode"] = p_u_24
			}, v31, v32)) .. "   BOSS " .. v_u_1.DropPercent(v_u_1.GearDropOdds({
				["mode"] = nil,
				["waveBoss"] = true,
				["mode"] = p_u_24
			}, v31, v32)) or "GEAR / " .. v_u_1.DropPercent(v_u_1.GearDropOdds({
				["mode"] = p_u_24,
				["waveBoss"] = v_u_88
			}, v31, v32)) .. " PER CLEAR"
			v_u_3.Text(v30, "GearRates", v89 .. " (\195\151" .. v32 .. ")", 24, 535, 650, 56, 21, v_u_4.cyan)
			v_u_3.Button(v30, "ModeGear", "VIEW GEAR & RATES", 673, 530, 378, 62, function()
				-- upvalues: (copy) p_u_23, (copy) p_u_24, (copy) v_u_88, (copy) v_u_27
				p_u_23:DropRates(p_u_24 == "rush" and 9 or (p_u_24 == "element" and 7 or (p_u_24 == "dungeon" and 8 or (v_u_88 and 2 or 1))), v_u_27)
			end, v_u_4.blue, 21)
		end
	end
end
local function v_u_97(p90, p91, p92, p93, p94, p95) -- name: resultTile
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_4
	local v96 = v_u_2.Frame(p90, "Result_" .. p92, p91, 117, 290, 87, Color3.fromHex("0c142d"))
	v_u_2.Icon(v96, v_u_1.Assets.Stats, v_u_1.StatIcons[p92], 10, 14, 58)
	v_u_3.Text(v96, "Title", p93, 75, 6, 208, 31, 18, v_u_4.silver)
	v_u_3.Text(v96, "Value", p94, 75, 37, 208, 43, 26, p95)
	v_u_3.EnterArt(v96, 0, 7)
end
local v_u_98 = {
	{ "gems", "gems", "GEMS" },
	{ "ore", "ore", "ORE" },
	{ "crestTokens", "crest", "CREST TOKENS" },
	{ "egg", "egg", "PET EGGS" },
	{ "guildTokens", "guildToken", "GUILD TOKENS" },
	{ "guildLootBags", "bag", "GUILD LOOT BAG" },
	{ "elementKeys", "key", "ELEMENTAL KEY" },
	{ "bastionCores", "core", "BASTION CORE" }
}
local v_u_99 = {
	["saving"] = "SAVING DAMAGE",
	["claimed"] = "LOOT CLAIMED",
	["ready"] = "CLAIM BOSS LOOT",
	["active"] = "DEFEAT THE GUARDIAN",
	["none"] = "DAMAGE REQUIRED",
	["stale"] = "REFRESH GUILD"
}
function v_u_5.GuardianLoot(p_u_100, p_u_101, p_u_102) -- name: GuardianLoot
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_5, (copy) v_u_4, (copy) v_u_2, (copy) v_u_6
	local v_u_103 = v_u_1.GuildTiers[p_u_101]
	local v104 = v_u_1.Enemies[v_u_103.enemy]
	local v105 = v_u_3.Page(p_u_100, "GUARDIAN GEAR", 960, 520, p_u_102)
	p_u_100.modalPage = "guardian_gear"
	local function v_u_106() -- name: again
		-- upvalues: (ref) v_u_5, (copy) p_u_100, (copy) p_u_101, (copy) p_u_102
		v_u_5.GuardianLoot(p_u_100, p_u_101, p_u_102)
	end
	for v_u_107, v108 in ipairs(v_u_1.GuildTiers) do
		v_u_3.Button(v105, "GuardianTab" .. v_u_107, v108.name, 24 + (v_u_107 - 1) * 230, 51, 222, 51, function()
			-- upvalues: (ref) v_u_5, (copy) p_u_100, (copy) v_u_107, (copy) p_u_102
			v_u_5.GuardianLoot(p_u_100, v_u_107, p_u_102)
		end, v_u_107 == p_u_101 and v_u_4.gold or v_u_4.line, 18)
	end
	v_u_2.EnemyArt(v105, v_u_103.enemy, 32, 107, 94, 94)
	v_u_3.Text(v105, "GuardianName", v104.name, 142, 112, 500, 40, 24, v_u_4.gold)
	v_u_3.Text(v105, "GuardianBonus", p_u_101 == 4 and "DAILY CLAIM / +1 CORE AND ONE BONUS ROLL" or "ONE BONUS ROLL PER DAILY CLAIM", 142, 154, 535, 34, 17, v_u_4.silver)
	v_u_3.Text(v105, "GearTotal", "GEAR " .. v_u_1.DropPercent(v_u_103.gearChance), 680, 117, 246, 60, 24, v_u_4.cyan, v_u_6)
	for v109, v_u_110 in ipairs(v_u_1.GuardianGear[p_u_101]) do
		local v111 = Color3.fromHex(v_u_1.GearTier(v_u_110).color)
		local _, v112 = v_u_3.Button(v105, "GuardianInspect" .. v109, "", 24 + (v109 - 1) * 306, 207, 298, 232, function()
			-- upvalues: (copy) p_u_100, (copy) v_u_110, (ref) v_u_1, (copy) v_u_103, (copy) v_u_106
			require(script.Parent.BossLootView).Piece(p_u_100, v_u_110, v_u_110.weight / v_u_1.GuardianRollSize, v_u_103.name, v_u_106)
		end, v111)
		v112.BackgroundColor3 = v_u_4.bg
		v_u_2.GearArt(v112, v_u_110, 83, 5, 120)
		v_u_3.Text(v112, "Name", v_u_110.name, 2, 128, 282, 33, 18, v111, v_u_6)
		v_u_3.Text(v112, "Rarity", v_u_1.GearTier(v_u_110).name, 4, 160, 280, 26, 16, v_u_4.silver, v_u_6)
		v_u_3.Text(v112, "Odds", v_u_1.DropPercent(v_u_110.weight / v_u_1.GuardianRollSize), 4, 187, 280, 30, 21, v_u_4.gold, v_u_6)
	end
	v_u_3.Text(v105, "Tip", "TAP GEAR FOR STATS", 24, 446, 424, 54, 18, v_u_4.muted, v_u_6)
	v_u_3.Button(v105, "ReturnGuardian", "BACK", 498, 448, 432, 53, p_u_102, v_u_4.blue, 20)
end
function v_u_5.GuardianCards(p113, p_u_114, p115, p116, p117, p118, p_u_119, p_u_120) -- name: GuardianCards
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_98, (copy) v_u_2, (copy) v_u_4, (copy) v_u_13, (copy) v_u_6, (copy) v_u_5
	local v121 = v_u_1.GuardianRewards
	local v122
	if p_u_119 then
		v122 = p_u_119.p
	else
		v122 = p_u_119
	end
	local v123 = v121(p_u_114, v122)
	local v124 = (p117 + 5) / (v123.bastionCores > 0 and 8 or (v123.elementKeys > 0 and 7 or 6))
	local v125 = math.floor(v124)
	local v126 = v_u_3.Frame(p113, "GuildBossLoot", p115, p116, p117, p118)
	local v127 = (p118 - 5) * 0.46
	local v128 = math.floor(v127)
	for v129, v130 in ipairs(v_u_98) do
		if v123[v130[1]] == 0 then
			continue
		end
		local v131 = v_u_2.Frame(v126, "Reward_" .. v130[1], (v129 - 1) * v125, 0, v125 - 5, v128, v_u_4.bg)
		v_u_13(v131, v130[2], 4, 3, 30)
		v_u_3.Text(v131, "Amount", v_u_2.Integer(v123[v130[1]]), 35, 1, v125 - 5 - 37, 29, 18, v_u_4.gold, v_u_6)
		v_u_3.Text(v131, "Item", v130[3], 2, 31, v125 - 5 - 4, v128 - 32, 14, v_u_4.silver, v_u_6)
	end
	local v132 = (p117 + 5) / 3
	local v133 = math.floor(v132)
	local v134 = p118 - v128 - 5
	for v135, v136 in ipairs(v_u_1.GuardianGear[p_u_114]) do
		local v137 = Color3.fromHex(v_u_1.GearTier(v136).color)
		local _, v138 = v_u_3.Button(v126, "GuardianGear" .. v135, "", (v135 - 1) * v133, v128 + 5, v133 - 5, v134, function()
			-- upvalues: (ref) v_u_5, (copy) p_u_119, (copy) p_u_114, (copy) p_u_120
			v_u_5.GuardianLoot(p_u_119, p_u_114, p_u_120)
		end, v137)
		v138.BackgroundColor3 = v_u_4.bg
		local v139 = v134 - 14
		v_u_2.GearArt(v138, v136, 1, 1, v139)
		local v140 = v_u_3.Text
		local v141 = v136.name
		local v142 = v139 + 4
		local v143 = v133 - 5 - v139 - 18
		local v144 = v139 / 2
		v140(v138, "GearName", v141, v142, 0, v143, math.floor(v144), 16, v137, v_u_6)
		local v145 = v_u_3.Text
		local v146 = v_u_1.DropPercent(v136.weight / v_u_1.GuardianRollSize)
		local v147 = v139 + 4
		local v148 = v139 / 2
		local v149 = math.floor(v148)
		local v150 = v133 - 5 - v139 - 18
		local v151 = v139 / 2
		v145(v138, "Odds", v146, v147, v149, v150, math.ceil(v151), 17, v_u_4.gold, v_u_6)
	end
	return v126
end
function v_u_5.GuardianAction(p_u_152, p153, p_u_154, p_u_155, p_u_156, p157, p158, p159, p160, p_u_161, p_u_162) -- name: GuardianAction
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4, (copy) v_u_99, (copy) v_u_2
	local v_u_169 = v_u_3.Button(p153, "GuildBossClaim", "", p157, p158, p159, p160, function()
		-- upvalues: (copy) p_u_162, (copy) p_u_152, (ref) v_u_1, (copy) p_u_154, (copy) p_u_155, (copy) p_u_156
		local v163 = p_u_162 and (p_u_152.result and p_u_152.result.guardian)
		if v163 then
			v163 = p_u_152.result.guardian.waiting
		end
		local v164 = v_u_1.GuardianState
		local v165 = p_u_152.p
		local v166 = p_u_152.social
		if v166 then
			v166 = p_u_152.social.guild
		end
		local v167 = v164(v165, v166, p_u_154, p_u_155, p_u_156, v163)
		if v167 == "ready" then
			p_u_152:Request("GuildBossClaim", {
				["tier"] = p_u_154,
				["day"] = p_u_155,
				["guildId"] = p_u_156
			})
		elseif v167 ~= "saving" and v167 ~= "claimed" then
			p_u_152.guildTier = p_u_154
			p_u_152.guildPage = "BOSS"
			local v_u_168 = p_u_152.overlay
			p_u_152:Request("GuildRefresh", {}, function()
				-- upvalues: (copy) v_u_168, (ref) p_u_152
				if v_u_168 == p_u_152.overlay then
					p_u_152:Guild()
				end
			end)
		end
	end, v_u_4.gold, 20)
	local function v186() -- name: update
		-- upvalues: (copy) v_u_169, (copy) p_u_162, (copy) p_u_152, (ref) v_u_1, (copy) p_u_154, (copy) p_u_155, (copy) p_u_156, (ref) v_u_99, (ref) v_u_2, (ref) v_u_4, (copy) p_u_161
		if v_u_169.Parent then
			local v170 = p_u_162 and (p_u_152.result and p_u_152.result.guardian)
			if v170 then
				v170 = p_u_152.result.guardian.waiting
			end
			local v171 = v_u_1.GuardianState
			local v172 = p_u_152.p
			local v173 = p_u_152.social
			if v173 then
				v173 = p_u_152.social.guild
			end
			local v174, v175, v176 = v171(v172, v173, p_u_154, p_u_155, p_u_156, v170)
			local v177
			if v174 == "claimed" then
				v177 = (p_u_152.p.guildBossClaims or {})[v_u_1.GuildBossClaimKey(p_u_156, p_u_155, p_u_154)]
			else
				v177 = false
			end
			local v178
			if v177 then
				v178 = v_u_1.GearById[v177]
			else
				v178 = v177
			end
			v_u_169.Text = v178 and "+ " .. v178.name or (v177 == "no_gear" and "CLAIMED / NO BONUS GEAR" or v_u_99[v174])
			v_u_169.BackgroundTransparency = 0
			v_u_2.PaintButton(v_u_169, v174 == "ready" and v_u_4.green or (v174 == "claimed" and v_u_4.line or v_u_4.blue))
			local v179 = v_u_169
			local v180
			if v174 == "claimed" then
				v180 = false
			else
				v180 = v174 ~= "saving"
			end
			v179.Active = v180
			local v181 = require(script.Parent.LootNotices).ClaimDot
			local v182 = v_u_169
			local v183
			if v174 == "ready" then
				local v184 = p_u_155
				local v185 = v_u_1.SummonNow() / 86400
				v183 = v184 == math.floor(v185)
			else
				v183 = false
			end
			v181(v182, v183)
			p_u_161(v174, v175, v176)
		end
	end
	p_u_152.guardianUpdate = v186
	v186()
end
function v_u_5.ResultExit(p_u_187) -- name: ResultExit
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_3, (copy) v_u_6
	local v_u_188 = p_u_187.b
	local v189 = p_u_187.result
	if p_u_187.dungeonRepeatButton then
		p_u_187:RefreshDungeonRepeat()
	end
	local v190 = p_u_187.resultExit
	if p_u_187.riftBattle then
		if v190 then
			v190.Visible = false
		end
		return
	else
		local v_u_191
		if v_u_188 then
			if v_u_188.mode == "infinite" then
				if v189 then
					v_u_191 = not v189.win
				else
					v_u_191 = v189
				end
			else
				v_u_191 = false
			end
		else
			v_u_191 = v_u_188
		end
		if v_u_188 and (v_u_188.done and (v189 and (v189.mode == v_u_188.mode and (not p_u_187.previewState and (not v_u_191 or v189.restartBlocked))))) and (not v190 or v190:GetAttribute("BattleId") == v_u_188.id) then
			if v190 and (v_u_191 and v190:GetAttribute("Blocked") ~= v189.restartBlocked) then
				v190:Destroy()
				p_u_187.resultExit = nil
				v190 = nil
			end
			if p_u_187.overlay or (p_u_187.pendingBattleResult or not v_u_191 and p_u_187.reviewBattleId ~= v_u_188.id) then
				if v190 then
					v190.Visible = false
				end
			else
				local v_u_192 = v_u_188.id
				local v_u_193 = v_u_188.raidShared or v189.cooperative
				if not v190 then
					local v_u_194 = v_u_2.Frame(p_u_187.canvas, "BattleExit", 0, 0, 558, 126, v_u_4.bg)
					v_u_194.ZIndex = 34
					v_u_194.AnchorPoint = Vector2.new(0.5, 0.5)
					v_u_194.Position = UDim2.fromScale(0.5, 0.46)
					v_u_194:SetAttribute("BattleId", v_u_192)
					v_u_194:SetAttribute("Blocked", v189.restartBlocked)
					p_u_187.resultExit = v_u_194
					v_u_3.Text(v_u_194, "BattleEndStatus", "BATTLE ENDED", 10, 4, 538, 38, 20, v_u_4.gold, v_u_6)
					local v_u_195
					if v_u_191 then
						v_u_195 = v189.restartBlocked == "SELECT A VALID TEAM"
					else
						v_u_195 = v_u_191
					end
					v_u_3.Button(v_u_194, "BattleReview", v_u_195 and "HUNTERS" or (v_u_191 and "BAG" or "VIEW RESULT"), 10, 46, 263, 70, function()
						-- upvalues: (copy) p_u_187, (ref) v_u_194, (copy) v_u_192, (copy) v_u_188, (copy) v_u_195, (copy) v_u_191
						local v196 = p_u_187.resultExit == v_u_194 and (not p_u_187.overlay and p_u_187.b and (p_u_187.b.id == v_u_192 and (p_u_187.b.done and p_u_187.result)))
						if v196 then
							v196 = p_u_187.result.mode == v_u_188.mode
						end
						if v196 then
							if v_u_195 then
								p_u_187:Heroes()
							elseif v_u_191 then
								p_u_187:Gear()
							else
								p_u_187:ShowResultWhenReady(v_u_192)
							end
							if p_u_187.overlay then
								v_u_194.Visible = false
							end
						end
					end, v_u_4.blue, 21)
					v_u_3.Button(v_u_194, "BattleModes", v_u_193 and (v_u_188.mode == "dungeon" and "DUNGEON PARTY" or "RAID PARTY") or "SELECT MODE", 285, 46, 263, 70, function()
						-- upvalues: (copy) p_u_187, (ref) v_u_194, (copy) v_u_192, (copy) v_u_188, (copy) v_u_193
						local v197 = p_u_187.resultExit == v_u_194 and (not p_u_187.overlay and p_u_187.b and (p_u_187.b.id == v_u_192 and (p_u_187.b.done and p_u_187.result)))
						if v197 then
							v197 = p_u_187.result.mode == v_u_188.mode
						end
						if v197 then
							if v_u_193 then
								p_u_187:RaidParty()
							else
								p_u_187:Modes()
							end
							if p_u_187.overlay then
								v_u_194.Visible = false
							end
						end
					end, v_u_4.green, 21)
					v190 = v_u_194
				end
				v190.Visible = true
				local v198 = p_u_187.autoAdvance
				local v199 = v189.restartBlocked or v189.raidWait
				if not v199 then
					if v198 then
						if v198.id == v_u_192 then
							v199 = v198.reason
						else
							v199 = false
						end
					else
						v199 = v198
					end
				end
				local v200 = not v199 and (v198 and (v198.id == v_u_192 and not v198.finished)) and (v198.pending and "STARTING BATTLE" or (v198.attempts > 0 and "RETRYING AUTO" or "AUTO CONTINUES")) or v199
				if not v200 and v189.dungeonRetryIn then
					v200 = v189.dungeonWait or "DUNGEON RESTART IN " .. v189.dungeonRetryIn .. "s"
				end
				if not v200 and v189.raidRetryIn then
					v200 = "RAID RESTART IN " .. v189.raidRetryIn .. "s"
				end
				local v201 = v200 or (v_u_188.mode == "guild" and "GUILD BOSS / FIGHT ENDED" or "BATTLE ENDED")
				if v190:GetAttribute("Message") ~= v201 then
					v190:SetAttribute("Message", v201)
					v190.BattleEndStatus.Text = v201
				end
			end
		else
			if v190 then
				v190:Destroy()
				p_u_187.resultExit = nil
			end
			return
		end
	end
end
local function v_u_220(p_u_202, p_u_203) -- name: guardianResult
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4, (copy) v_u_97, (copy) v_u_2, (copy) v_u_6, (copy) v_u_5, (copy) v_u_220
	local v204 = p_u_203.guardian
	if not v204 then
		v204 = {
			["tier"] = p_u_202.b.diff or 1,
			["id"] = p_u_202.p.guildId
		}
		local v205 = p_u_202.social and p_u_202.social.guild
		if v205 then
			v205 = p_u_202.social.guild.day
		end
		v204.day = v205
	end
	local v_u_206 = v204.tier
	local v_u_207 = v_u_1.GuildTiers[v_u_206]
	local v208 = v_u_3.Page(p_u_202, "GUILD BOSS", 948, 554)
	p_u_202.modalPage = "battle_result"
	v_u_3.Text(v208, "GuardianName", v_u_1.Enemies[v_u_207.enemy].name .. " / " .. v_u_207.name, 24, 48, 430, 54, 23, v_u_4.gold)
	local v_u_209 = v_u_3.Text(v208, "GuardianRemaining", "", 462, 48, 456, 54, 20, v_u_4.cyan, Enum.TextXAlignment.Right)
	v_u_97(v208, 26, "ATK", "DAMAGE", v_u_2.Integer(p_u_203.damage or 0), v_u_4.cyan)
	local v210 = v_u_97
	local v211 = v_u_2.Integer
	local v212 = p_u_203.damage or 0
	local v213 = p_u_203.time or 0
	local v214 = v212 / math.max(1, v213)
	v210(v208, 329, "CRIT", "DAMAGE PER SECOND", v211((math.floor(v214))), v_u_4.gold)
	local v215 = v_u_97
	local v216 = p_u_203.time or 0
	v215(v208, 632, "INTERVAL", "TIME", tostring(v216) .. "s", v_u_4.silver)
	local v_u_217 = v_u_3.Text(v208, "ResultItems", "", 24, 210, 900, 43, 20, v_u_4.gold, v_u_6)
	v_u_5.GuardianCards(v208, v_u_206, 24, 257, 900, 134, p_u_202, function()
		-- upvalues: (ref) v_u_220, (copy) p_u_202, (copy) p_u_203
		v_u_220(p_u_202, p_u_203)
	end)
	v_u_3.Text(v208, "ClaimRules", "DAILY CLAIM / BONUS GEAR " .. v_u_1.DropPercent(v_u_207.gearChance) .. " / TAP FOR DETAILS", 24, 398, 900, 48, 17, v_u_4.muted, v_u_6)
	v_u_5.GuardianAction(p_u_202, v208, v_u_206, v204.day, v204.id, 26, 461, 436, 71, function(p218, p219)
		-- upvalues: (copy) v_u_209, (ref) v_u_2, (copy) v_u_207, (copy) v_u_217
		v_u_209.Text = p218 == "saving" and "SAVING DAMAGE" or (p218 == "stale" and "REFRESH GUILD" or "HP " .. v_u_2.Integer(p219) .. " / " .. v_u_2.Integer(v_u_207.hp))
		v_u_217.Text = p218 == "saving" and "SAVING DAMAGE / YOU CAN CHANGE MODES" or (p218 == "claimed" and "LOOT CLAIMED" or (p218 == "ready" and "REWARDS READY" or "REWARD PREVIEW"))
	end, true)
	v_u_3.Button(v208, "ResultGuild", "VIEW GUARDIANS", 474, 461, 218, 71, function()
		-- upvalues: (copy) p_u_202, (copy) v_u_206
		p_u_202.guildTier = v_u_206
		p_u_202.guildPage = "BOSS"
		p_u_202:Guild()
	end, v_u_4.purple, 18)
	v_u_3.Button(v208, "ResultModes", "SELECT MODE", 704, 461, 217, 71, function()
		-- upvalues: (copy) p_u_202
		p_u_202:Modes()
	end, v_u_4.green, 19)
	return v208
end
function v_u_5.Results(p_u_221, p_u_222) -- name: Results
	-- upvalues: (copy) v_u_220, (copy) v_u_3, (copy) v_u_1, (copy) v_u_4, (copy) v_u_2, (copy) v_u_97, (copy) v_u_6, (copy) v_u_13
	if p_u_222.mode == "guild" then
		return v_u_220(p_u_221, p_u_222)
	else
		local v_u_223 = p_u_221.b
		local v224 = v_u_3.Page(p_u_221, p_u_222.win and "VICTORY" or "DEFEATED", 948, 554)
		p_u_221.modalPage = "battle_result"
		local v225 = v_u_1.ModeById[p_u_222.mode]
		v_u_3.Text(v224, "Activity", p_u_222.mode == "dungeon" and "DUNGEON / " .. v_u_1.DungeonTiers[v_u_223.diff or 1].name or (v225 and v225.name or string.upper(p_u_222.mode)), 26, 50, 225, 52, 25, v_u_4.gold)
		local v226 = "WAVE"
		local v227 = p_u_222.wave
		local v228 = tostring(v227)
		local v229 = "GRADE"
		if p_u_222.mode == "dungeon" then
			v228 = p_u_222.wave .. " / " .. v_u_1.BoonRules.floors
			v226 = "FLOOR"
		elseif p_u_222.mode == "arena" then
			v228 = v_u_2.Integer(p_u_221.p.rating or 0)
			v226 = "RATING"
		elseif p_u_222.mode == "element" then
			v228 = string.upper(v_u_223.element or "")
			v229 = "SPECIAL"
			v226 = "ELEMENT"
		end
		v_u_97(v224, 26, v229, v226, v228, v_u_4.gold)
		v_u_97(v224, 329, "ATK", "DAMAGE", v_u_2.Number(p_u_222.damage or 0), v_u_4.cyan)
		local v230 = v_u_97
		local v231 = p_u_222.time or 0
		v230(v224, 632, "INTERVAL", "TIME", tostring(v231) .. "s", v_u_4.silver)
		if v_u_223.boons and p_u_222.mode == "dungeon" then
			local v232 = v_u_3.Frame(v224, "BoonsThisRun", 251, 53, 210, 48)
			for v233, v234 in ipairs({ "attack", "health" }) do
				local v235 = (v233 - 1) * 105
				v_u_2.Icon(v232, v_u_1.Assets.Stats, v233 == 1 and v_u_1.StatIcons.ATK or v_u_1.StatIcons.HP, v235, 3, 42)
				v_u_3.Text(v232, "Total" .. v234, "x" .. v_u_223.boons[v234], v235 + 44, 0, 59, 48, 19, v_u_4.gold)
			end
		end
		local v236 = p_u_222.reward or {}
		local v237 = v236.modeLoot or {}
		local v238 = {}
		local v239 = v236.arenaTokens
		if v239 and v239 > 0 then
			local v240 = { "arenaTokens", "+" .. v_u_2.Integer(v239) .. " ARENA TOKENS", "ARENA SHOP" }
			table.insert(v238, v240)
		end
		local v241 = (v236.gems or 0) + (v237.gems or 0)
		if v241 and v241 > 0 then
			local v242 = { "gems", "+" .. v_u_2.Integer(v241) .. " GEMS", nil }
			table.insert(v238, v242)
		end
		local v243 = (v236.ore or 0) + (v237.ore or 0)
		if v243 and v243 > 0 then
			local v244 = { "ore", "+" .. v_u_2.Integer(v243) .. " ORE", nil }
			table.insert(v238, v244)
		end
		local v245 = (v236.crestDrops or 0) + (v236.crest or 0)
		if v245 and v245 > 0 then
			local v246 = { "crest", "+" .. v_u_2.Integer(v245) .. " CREST TOKENS", nil }
			table.insert(v238, v246)
		end
		local v247 = (v236.egg or 0) + (v237.eggs or 0)
		if v247 and v247 > 0 then
			local v248 = { "egg", "+" .. v_u_2.Integer(v247) .. " PET EGGS", nil }
			table.insert(v238, v248)
		end
		local v249 = v237.skins
		if v249 and v249 > 0 then
			local v250 = { "capsule", "+" .. v_u_2.Integer(v249) .. " CAPSULE TOKEN", "PETS / SKINS" }
			table.insert(v238, v250)
		end
		local v251 = v237.keys
		if v251 and v251 > 0 then
			local v252 = { "key", "+" .. v_u_2.Integer(v251) .. " ELEMENTAL KEYS", nil }
			table.insert(v238, v252)
		end
		for _, v253 in ipairs(v237.gear or {}) do
			local v254 = v_u_1.GearById[v253.def]
			if not v254 then
				continue
			end
			local v255 = { v253, v254.name, "GRADE " .. v253.grade .. (v253.stored and " / STORAGE" or " / BAG") }
			table.insert(v238, v255)
		end
		local v256 = "COLLECTED THIS RUN"
		if (v237.sold or 0) > 0 then
			v256 = v256 .. " / AUTO SALVAGED " .. v237.sold
		end
		v_u_3.Text(v224, "ResultItems", v256, 24, 208, 900, 41, 21, v_u_4.gold, v_u_6)
		local v257 = v_u_2.Scroll
		local v258 = #v238 / 3
		local v259 = math.ceil(v258) * 96
		local v260 = v257(v224, 26, 253, 896, 193, (math.max(193, v259)))
		v260.Name = "CollectedItems"
		for v261, v262 in ipairs(v238) do
			local v263 = (v261 - 1) % 3 * 295
			local v264
			if #v238 < 3 then
				local v265 = (3 - #v238) * 147.5
				v264 = math.floor(v265) or 0
			else
				v264 = 0
			end
			local v266 = v263 + v264
			local v267 = v_u_2.Frame
			local v268 = "Reward_" .. v261
			local v269 = (v261 - 1) / 3
			local v270 = v267(v260, v268, v266, math.floor(v269) * 96 + (#v238 <= 3 and 48 or 0), 286, 89, v_u_4.bg)
			local v271 = v262[1]
			if type(v271) == "table" then
				v_u_2.GearArt(v270, v_u_1.GearById[v262[1].def], 6, 7, 74, v262[1])
			else
				v_u_13(v270, v262[1], 12, 12, 65)
			end
			v_u_3.Text(v270, "Name", v262[2], 88, 8, 192, 41, 19, v_u_4.cyan)
			v_u_3.Text(v270, "Info", v262[3] or "RECEIVED", 88, 51, 192, 31, 16, v_u_4.silver)
			v_u_3.EnterArt(v270, 0, 8)
		end
		if #v238 == 0 then
			v_u_2.Icon(v260, v_u_1.Assets.Icons, 2, 400, 13, 88)
			v_u_3.Text(v260, "NoLoot", "NO ITEM DROPS THIS RUN", 10, 111, 868, 51, 22, v_u_4.muted, v_u_6)
		end
		if p_u_222.cooperative and p_u_222.mode == "dungeon" then
			p_u_221:DungeonRepeatButton(v224, 467, 51, 454, 53)
			v_u_3.Button(v224, "DungeonParty", "DUNGEON PARTY", 26, 461, 437, 71, function()
				-- upvalues: (copy) p_u_221
				p_u_221:RaidParty()
			end, v_u_4.purple, 23)
			v_u_3.Button(v224, "LeaveParty", "LEAVE PARTY", 485, 461, 437, 71, function()
				-- upvalues: (copy) p_u_221
				p_u_221:LeaveRaidParty()
			end, v_u_4.red, 23)
			return v224
		else
			local v272 = ({
				["element"] = "ELEMENTAL RUSH"
			})[p_u_222.mode]
			v_u_3.Button(v224, "ResultRetry", v272 or "RETRY", 26, 461, 437, 71, function()
				-- upvalues: (copy) p_u_222, (copy) p_u_221, (copy) v_u_223
				if p_u_222.mode == "element" then
					p_u_221:Element()
				else
					p_u_221:StartBattle({
						["mode"] = p_u_222.mode,
						["diff"] = v_u_223.diff,
						["stage"] = v_u_223.stage,
						["element"] = v_u_223.element,
						["raidHero"] = v_u_223.raidHero
					})
				end
			end, v_u_4.green, 23)
			v_u_3.Button(v224, "ResultModes", "SELECT MODE", 485, 461, 437, 71, function()
				-- upvalues: (copy) p_u_221
				p_u_221:Modes()
			end, v_u_4.blue, 23)
			return v224
		end
	end
end
return v_u_5
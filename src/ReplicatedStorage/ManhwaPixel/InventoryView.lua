-- Path : ReplicatedStorage.ManhwaPixel.InventoryView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local v_u_5 = require(script.Parent.MarketItems)
function v4.Attach(p6) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_5, (copy) v_u_3
	function p6.InventoryItems(p_u_7, p8) -- name: InventoryItems
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_5
		local v9 = p_u_7.p
		local v_u_10 = {}
		local function v25(p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22) -- name: add
			-- upvalues: (ref) v_u_1, (copy) v_u_10
			if v_u_1.Assets.ItemsPrestige and v_u_1.ItemArtwork[p11] ~= nil then
				p19 = v_u_1.Assets.ItemsPrestige
				p18 = v_u_1.ItemArtwork[p11]
			end
			if p13 > 0 then
				local v23 = v_u_10
				local v24 = {
					["id"] = p11,
					["name"] = p12,
					["count"] = p13,
					["category"] = p14,
					["info"] = p15,
					["action"] = p16,
					["verb"] = p17,
					["icon"] = p18 or 0,
					["atlas"] = p19 or v_u_1.Assets.Status,
					["r"] = p20 or 0,
					["source"] = p21 or "",
					["equipped"] = p22
				}
				table.insert(v23, v24)
			end
		end
		for _, v26 in ipairs({
			{ "s", "SMALL XP SCROLL", 300 },
			{ "m", "MEDIUM XP SCROLL", 1500 },
			{ "l", "LARGE XP SCROLL", 6000 }
		}) do
			local v_u_27 = v26[1]
			v25("scroll_" .. v_u_27, v26[2], v9.scrolls[v_u_27], "consumables", "Grants " .. v26[3] .. " XP to a selected hunter. Does not exceed the hunter level cap.", function()
				-- upvalues: (copy) p_u_7, (copy) v_u_27
				p_u_7:ScrollPicker(v_u_27)
			end, "USE SCROLL", 24)
		end
		v25("egg", "PET EGG", v9.egg, "eggs", "Hatch a companion. Pets provide team bonuses and a battle ability.", function()
			-- upvalues: (copy) p_u_7
			p_u_7.petEggKind = "egg"
			p_u_7:Pets("index")
		end, "HATCH", 0, v_u_1.Assets.PetEgg)
		v25("beast", "BEAST EGG", v9.beastEgg, "eggs", "A rare egg awarded by Boss Rush.", function()
			-- upvalues: (copy) p_u_7
			p_u_7.petEggKind = "beast"
			p_u_7:Pets("index")
		end, "HATCH", 0, v_u_1.Assets.BeastEgg)
		v25("crest", "CREST TOKEN", v9.crestTokens, "consumables", "Used to roll crests. Equip a crest on a hunter to gain its passive stats.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Crests()
		end, "OPEN CRESTS", 5, v_u_1.Assets.Glyphs)
		v25("ore", "FORGE ORE", v9.ore, "materials", "Reforge gear stats or craft an awakening medal.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Smith("reforge")
		end, "BLACKSMITH", 23)
		v25("fragment", "RIFT FRAGMENTS", v9.fragments, "materials", "Equipment crafting material earned in battle.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Smith("craft")
		end, "CRAFT", 0, v_u_1.Assets.Glyphs)
		v25("ingredients", "COOKING INGREDIENTS", v9.ingredients, "materials", "Cook meals for temporary team bonuses.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Kitchen("cook")
		end, "KITCHEN", 4, v_u_1.Assets.Glyphs)
		v25("mythic", "MYTHIC TOKEN", v9.mythicTokens, "materials", "Combine 10 tokens to craft a Mythic hunter. Tokens come from excess high-rarity duplicates.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Smith("mythic")
		end, "CRAFT HUNTER", 6, v_u_1.Assets.Glyphs)
		local v28 = {
			["egg"] = "BATTLE DROPS / DAILY REWARDS",
			["beast"] = "BOSS RUSH CLEAR / DAILY REWARDS",
			["crest"] = nil,
			["ore"] = "WAVES / MODE REWARDS / SALVAGING",
			["fragment"] = "CLEAR BATTLE WAVES",
			["ingredients"] = "CLEAR BATTLE WAVES",
			["mythic"] = "EXCESS HIGH-RARITY DUPLICATES",
			["crest"] = "PVE " .. v_u_1.DropPercent(v_u_1.CrestDropChance) .. " PER FOE / TRIALS / DUNGEON / BOSS RUSH"
		}
		for _, v29 in ipairs(v_u_10) do
			v29.source = v28[v29.id] or (v29.id:find("scroll_") and "STORY / RAID REWARDS" or "")
			v29.r = v_u_1.ItemTier[v29.id] or v29.r
		end
		v25("capsule", "PET CAPSULE TOKEN", (v9.petSkins or {}).tokens or 0, "consumables", "Open a pet skin capsule. Earned tokens are used first. Duplicate skins grant Forge Ore.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Pets("skins")
		end, "OPEN CAPSULES", 0, "capsule_coin", 3, "INFINITE / " .. v_u_1.DropPercent(v_u_1.PetSkins.FreeChance) .. " PER WAVE / PET SKINS / LEGEND BUNDLE")
		v25("elementkey", "ELEMENTAL KEY", v9.elementKeys or 0, "materials", "Spend one key to challenge an Elemental Rush boss. The whole active team must use the counter element.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Element()
		end, "ELEMENTAL RUSH", 0, v_u_1.Assets.ElementKey, 3, "INFINITE WAVES / GUILD SHOP")
		if (v9.vorakhCaches or 0) > 0 then
			local v30 = p_u_7.gui
			if v30 then
				v30 = p_u_7.gui:GetAttribute("ThaiText")
			end
			local v31 = v_u_1.WorldEvent.BagOdds
			local v32 = (v_u_2.DivineView.title("gear", "vorakh_sword", v30 and "\224\184\148\224\184\178\224\184\154" or "Sword") .. (v30 and " %s \226\128\162 \224\184\161\224\184\135\224\184\129\224\184\184\224\184\142 %s \226\128\162 \224\185\128\224\184\149\224\184\178\224\184\171\224\184\165\224\184\173\224\184\161 %s \226\128\162 \224\184\170\224\184\153\224\184\177\224\184\154\224\184\161\224\184\183\224\184\173 %s \226\128\162 " or " %s \226\128\162 Crown %s \226\128\162 Furnace %s \226\128\162 Gauntlet %s \226\128\162 ") .. v_u_2.DivineView.title("pet", v_u_1.WorldEvent.VorakhPet.id, v30 and "\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163\224\184\132\224\184\163\224\184\178\224\184\170" or "Wyrm") .. (v30 and " %s \226\128\162 \224\185\129\224\184\163\224\185\136 100 %s" or " %s \226\128\162 100 ore %s")):format(v_u_1.DropPercent(v31("vorakh_sword")), v_u_1.DropPercent(v31("vorakh_crown")), v_u_1.DropPercent(v31("vorakh_furnace")), v_u_1.DropPercent(v31("vorakh_gauntlet")), v_u_1.DropPercent(v31(v_u_1.WorldEvent.VorakhPet.id)), v_u_1.DropPercent(v_u_1.WorldEvent.VorakhOreOdds))
			v25("vorakhcache", v30 and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH CACHE", v9.vorakhCaches, "eggs", v32, function()
				-- upvalues: (copy) p_u_7
				p_u_7:Request("OpenWorldBag", {
					["cache"] = "vorakh"
				}, function()
					-- upvalues: (ref) p_u_7
					p_u_7:Inventory()
				end)
			end, "OPEN BAG", 2, v_u_1.Assets.Icons, 5, v30 and "\224\184\170\224\184\176\224\184\170\224\184\161\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\131\224\184\170\224\185\136\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH DAMAGE MILESTONES")
		end
		local v33 = {}
		for _, v34 in ipairs(v_u_1.WorldEvent.BagLoot) do
			local v35 = v_u_1.DropPercent(v_u_1.WorldEvent.BagOdds(v34.id)) .. " " .. v_u_1.GearById[v34.id].name
			table.insert(v33, v35)
		end
		v25("worldbag", "ABYSSAL LOOT BAG", v9.worldBags or 0, "eggs", "Contains one item. " .. table.concat(v33, " / "), function()
			-- upvalues: (copy) p_u_7
			p_u_7:Request("OpenWorldBag", {}, function()
				-- upvalues: (ref) p_u_7
				p_u_7:Inventory()
			end)
		end, "OPEN BAG", 2, v_u_1.Assets.Icons, 4, "WORLD BOSS DAMAGE MILESTONES")
		v25("guildbag", "GUILD LOOT BAG", v9.guildLootBags or 0, "eggs", "70% 300 Forge Ore / 25% 3 Crest Tokens / 5% 1 Mythic Token.", function()
			-- upvalues: (copy) p_u_7
			p_u_7:Request("GuildBagOpen", {}, function()
				-- upvalues: (ref) p_u_7
				p_u_7:Inventory()
			end)
		end, "OPEN BAG", 2, v_u_1.Assets.Icons, 3, "GUILD GUARDIANS / COLLECTIVE CHEST")
		for _, v_u_36 in ipairs(v_u_1.HeroOrder) do
			local v37 = (v9.medals or {})[v_u_36] or 0
			if v37 <= 0 then
				continue
			end
			local v38 = { "BLACKSMITH / " .. v_u_1.MedalCostText() }
			for _, v39 in ipairs(v_u_1.Raid.MedalBosses(v_u_36)) do
				local v40 = v_u_1.Raid.Bosses[v39].name
				table.insert(v38, v40)
			end
			v25("medal_" .. v_u_36, v_u_1.Heroes[v_u_36].name .. " MEDAL", v37, "materials", "Awakening material for this hunter. Open their profile to check level and material requirements.", function()
				-- upvalues: (copy) p_u_7, (copy) v_u_36
				p_u_7:Hero(v_u_36, not p_u_7.p.heroes[v_u_36])
			end, "VIEW HUNTER", 6, v_u_1.Assets.Glyphs, 4, table.concat(v38, " / "))
		end
		for v41, v42 in ipairs(v_u_1.Recipes) do
			local v_u_43 = v42.id
			v25("food_" .. v_u_43, v42.name, (v9.foods or {})[v_u_43] or 0, "consumables", v42.text .. " for 1 hour. Matching food extends its duration, up to 5 hours.", function()
				-- upvalues: (copy) p_u_7, (copy) v_u_43
				p_u_7:Kitchen("bag", v_u_43)
			end, "VIEW FOOD", v41 - 1, v_u_1.Assets.Food, 1, "COOK IN THE KITCHEN")
		end
		local v44 = {
			["egg"] = "egg",
			["beast"] = "beastEgg",
			["elementkey"] = "elementKeys",
			["mythic"] = "mythicTokens",
			["worldbag"] = "worldBags",
			["guildbag"] = "guildLootBags"
		}
		local v_u_45 = p_u_7.social
		if v_u_45 then
			v_u_45 = p_u_7.social.trade
		end
		local v46
		if v_u_45 then
			if v_u_45.allowed == true then
				v46 = (v9.level or 1) >= v_u_1.TradeLevel
			else
				v46 = false
			end
		else
			v46 = v_u_45
		end
		for _, v47 in ipairs(v_u_10) do
			local v48 = v44[v47.id]
			if v46 then
				if v48 then
					v48 = v_u_5.DirectQuote(v9, {
						["kind"] = "stack",
						["id"] = nil,
						["id"] = v48
					}) ~= nil
				end
				v47.tradeable = v48
			else
				local v49 = v48 == "worldBags" and (v_u_45 and v_u_45.roomAccess)
				if v49 then
					if (v9.level or 1) >= v_u_1.TradeLevel then
						if v48 then
							v48 = v_u_5.DirectQuote(v9, {
								["kind"] = "stack",
								["id"] = nil,
								["id"] = v48
							}) ~= nil
						end
						v47.tradeable = v48
					else
						v48 = false
						v47.tradeable = v48
					end
				else
					v48 = v49
					v47.tradeable = v48
				end
			end
		end
		for _, v_u_50 in ipairs(v_u_1.HeroOrder) do
			local v_u_51 = (v9.fighterItems or {})[v_u_50] or 0
			if v_u_51 <= 0 or not v_u_1.SealedHunter(v_u_50) then
				continue
			end
			local v_u_52 = v_u_1.Heroes[v_u_50]
			local v_u_53 = v9.heroes[v_u_50]
			local v_u_54
			if v_u_53 then
				v_u_54 = v_u_53.grade + (v_u_53.copies or 0) >= 5
			else
				v_u_54 = v_u_53
			end
			local v55 = v_u_54 and "SEALED HUNTERS APPEAR HERE.\nTRADE AT LV " .. v_u_1.TradeLevel .. " / AUCTION AT LV " .. require(script.Parent.AuctionBook).Level or (v_u_52.r == 6 and "Trade or list this Divine while sealed. To seal it again, open Hunter Grade. Only spare copies or a +0 hunter qualify." or "Only sealed Secrets can be traded or auctioned. Using one permanently binds it to your account.")
			v25("fighter_" .. v_u_50, v_u_52.name, v_u_51, "fighters", v55, function()
				-- upvalues: (copy) v_u_54, (copy) p_u_7, (copy) v_u_45, (copy) v_u_53, (copy) v_u_52, (copy) v_u_50, (copy) v_u_51
				if v_u_54 then
					p_u_7:Trade()
					return
				elseif v_u_45 and (v_u_45.pending or v_u_45.id) then
					p_u_7:Toast("FINISH OR CANCEL THE TRADE FIRST", true)
				else
					local v56 = (v_u_53 and "Bind one copy of " or "Unlock ") .. v_u_52.name .. "? This uses one sealed Secret. You cannot trade it after use."
					if v_u_52.r == 6 then
						local v57 = p_u_7.gui:GetAttribute("ThaiText")
						if v_u_53 then
							v56 = v57 and "\224\185\129\224\184\129\224\184\176\224\184\156\224\184\153\224\184\182\224\184\129\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 1 \224\184\149\224\184\177\224\184\167\224\185\128\224\184\155\224\185\135\224\184\153\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179\224\184\170\224\184\179\224\184\171\224\184\163\224\184\177\224\184\154\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148\224\185\132\224\184\171\224\184\161? \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\131\224\184\138\224\185\137\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\128\224\184\129\224\184\163\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167\224\184\136\224\184\176\224\184\156\224\184\153\224\184\182\224\184\129\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179\224\184\153\224\184\181\224\185\137\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "Unseal one Divine for grade upgrades? You can seal the spare copy again until you spend it on a grade."
						else
							v56 = v57 and "\224\185\129\224\184\129\224\184\176\224\184\156\224\184\153\224\184\182\224\184\129\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 1 \224\184\149\224\184\177\224\184\167\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 80 \224\185\132\224\184\171\224\184\161? \224\184\171\224\184\178\224\184\129\224\184\136\224\184\176\224\185\128\224\184\151\224\184\163\224\184\148\224\184\171\224\184\163\224\184\183\224\184\173\224\184\165\224\184\135\224\184\130\224\184\178\224\184\162 \224\184\149\224\185\137\224\184\173\224\184\135\224\184\156\224\184\153\224\184\182\224\184\129\224\184\129\224\184\165\224\184\177\224\184\154\224\184\149\224\184\173\224\184\153\224\185\128\224\184\129\224\184\163\224\184\148 +0" or "Unseal one Divine to unlock the level 80 hunter? To trade or list this hunter, seal it again at grade +0."
						end
					end
					p_u_7:Confirm(v56, function()
						-- upvalues: (ref) p_u_7, (ref) v_u_50, (ref) v_u_51, (ref) v_u_53
						p_u_7:Request("UseFighter", {
							["key"] = v_u_50,
							["expected"] = v_u_51,
							["duplicate"] = v_u_53 ~= nil
						}, function()
							-- upvalues: (ref) p_u_7, (ref) v_u_53, (ref) v_u_50
							p_u_7.heroReturn = "heroes"
							if v_u_53 then
								p_u_7:HunterGrade(v_u_50)
							else
								p_u_7:Hero(v_u_50, false)
							end
						end, function(p58)
							-- upvalues: (ref) p_u_7
							p_u_7:Inventory()
							p_u_7:Toast(p58, true)
						end)
					end, function()
						-- upvalues: (ref) p_u_7
						p_u_7:Inventory()
					end, v_u_53 and "BIND ONE COPY" or "UNLOCK")
				end
			end, v_u_54 and "KEEP SEALED / TRADE" or (v_u_53 and "USE ONE AS A COPY" or "UNLOCK HUNTER"), 0, v_u_1.Assets[v_u_52.art], v_u_52.r, "SUMMON / PLAYER TRADE AT LV " .. v_u_1.TradeLevel)
			v_u_10[#v_u_10].fighter = v_u_50
			local v59 = v_u_10[#v_u_10]
			local v60
			if v46 then
				v60 = v_u_5.DirectQuote(v9, {
					["kind"] = "fighter",
					["id"] = nil,
					["id"] = v_u_50
				}) ~= nil
			else
				v60 = v46
			end
			v59.tradeable = v60
		end
		if not p8 then
			local v61 = {}
			for v62, v63 in pairs(v9.heroes) do
				for _, v64 in ipairs(v63.gear) do
					if v64 == "" then
						continue
					end
					v61[v64] = v62
				end
			end
			for v_u_65, v66 in pairs(v9.gear) do
				local v67 = v_u_1.GearById[v66.def]
				v25("gear_" .. v_u_65, v67.name .. " +" .. v66.level, 1, "gear", "GRADE " .. v_u_1.Grade(v66.q) .. " / " .. v_u_2.Stats(v_u_2.EquippedStats(v66)) .. (v61[v_u_65] and ("\nEQUIPPED: " .. v_u_1.Heroes[v61[v_u_65]].name or "\nUNEQUIPPED") or "\nUNEQUIPPED"), function()
					-- upvalues: (copy) p_u_7, (copy) v_u_65
					p_u_7:GearDetail(v_u_65)
				end, "GEAR DETAILS", v67.icon, v_u_1.Assets.Equipment, v67.r, v_u_1.GearSource(v67), v61[v_u_65] ~= nil)
				v_u_10[#v_u_10].gear = v66
				v_u_10[#v_u_10].wearer = v61[v_u_65]
			end
		end
		table.sort(v_u_10, function(p68, p69)
			-- upvalues: (copy) p_u_7
			if p68.r == p69.r then
				if p68.name == p69.name then
					return p68.id < p69.id
				else
					return p68.name < p69.name
				end
			else
				local v70 = ((not p_u_7.inventoryCommon or p68.r >= p69.r) and true or false) and not p_u_7.inventoryCommon
				if v70 then
					v70 = p68.r > p69.r
				end
				return v70
			end
		end)
		return v_u_10
	end
	function p6.Inventory(p_u_71, p72) -- name: Inventory
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_3
		local v73 = (p72 or not (p_u_71.inventoryList and p_u_71.inventoryList.Parent)) and 0 or (p_u_71.inventoryList.CanvasPosition.Y or 0)
		local v_u_74 = p_u_71.p
		local v75 = p_u_71:Modal("INVENTORY")
		p_u_71.modalPage = "inventory"
		local v76 = p_u_71.inventoryFilter or "all"
		local v77 = p_u_71:InventoryItems()
		for v78, v_u_79 in ipairs({
			{ "all", "ALL" },
			{ "eggs", "EGGS & BAGS" },
			{ "fighters", "FIGHTERS" },
			{ "consumables", "CONSUMABLES" },
			{ "materials", "MATERIALS" },
			{ "gear", "GEAR" }
		}) do
			local v80 = 0
			for _, v81 in ipairs(v77) do
				if not v_u_1.InBagTab(v_u_79[1], v81) then
					continue
				end
				v80 = v80 + 1
			end
			v_u_2.Button(v75, v_u_79[2] .. " (" .. v80 .. ")", 18, 60 + (v78 - 1) * 60, 230, 49, function()
				-- upvalues: (copy) p_u_71, (copy) v_u_79
				p_u_71.inventoryFilter = v_u_79[1]
				p_u_71.inventorySelected = nil
				p_u_71:Inventory(true)
			end, v76 == v_u_79[1] and v_u_3.cyan or v_u_3.line, "InventoryCategory_" .. v_u_79[1])
		end
		v_u_2.Button(v75, "BLACKSMITH", 18, 449, 230, 58, function()
			-- upvalues: (copy) p_u_71
			p_u_71:Smith()
		end, v_u_3.gold, "InventoryForge")
		local v82 = {}
		for _, v83 in ipairs(v77) do
			if not v_u_1.InBagTab(v76, v83) then
				continue
			end
			table.insert(v82, v83)
		end
		v_u_2.Button(v75, p_u_71.inventoryCommon and "COMMON FIRST" or "RAREST FIRST", 264, 60, 298, 40, function()
			-- upvalues: (copy) p_u_71
			p_u_71.inventoryCommon = not p_u_71.inventoryCommon
			p_u_71:Inventory(true)
		end, v_u_3.blue, "InventorySort")
		local v84 = 0
		for _ in pairs(v_u_74.gear) do
			v84 = v84 + 1
		end
		local _, v85 = v_u_1.GearCounts(v_u_74)
		v_u_2.Button(v75, "GEAR " .. v84 .. " / " .. v_u_1.GearCapacity(v_u_74) .. "\nSTORED " .. v85, 572, 60, 180, 43, function()
			-- upvalues: (copy) p_u_71
			p_u_71:GearStorage()
		end, v85 > 0 and v_u_3.gold or v_u_3.line, "OpenGearStorage")
		local v86 = v_u_2.Scroll
		local v87 = #v82 / 2
		local v88 = math.ceil(v87) * 180
		local v89 = v86(v75, 264, 111, 498, 405, (math.max(400, v88)))
		p_u_71.inventoryList = v89
		local v90 = Vector2.new
		local v91 = v89.CanvasSize.Y.Offset - 405
		local v92 = math.max(0, v91)
		v89.CanvasPosition = v90(0, (math.clamp(v73, 0, v92)))
		local v93 = v_u_2.Panel(v75, "ItemDetails", 779, 60, 305, 456, v_u_3.purple)
		local v_u_94 = nil
		local v_u_95 = {}
		local v_u_96 = v_u_2.Frame(v93, "SelectedItemContent", 0, 0, 293, 444, v_u_3.panel)
		v_u_96.BackgroundTransparency = 1
		local function v_u_103(p97) -- name: show
			-- upvalues: (ref) v_u_94, (copy) p_u_71, (ref) v_u_2, (copy) v_u_96, (copy) v_u_95, (ref) v_u_3, (ref) v_u_1, (copy) v_u_74
			v_u_94 = p97
			local v98 = p_u_71
			local v99
			if p97 then
				v99 = p97.id or nil
			else
				v99 = nil
			end
			v98.inventorySelected = v99
			v_u_2.HideTooltip()
			v_u_96:ClearAllChildren()
			for v100, v101 in pairs(v_u_95) do
				local v102 = v101.color
				v101.shell.Edge.BackgroundColor3 = v102
				v101.face.BackgroundColor3 = v_u_94 and (v100 == v_u_94.id and v_u_3.line) or v_u_3.panel
				v101.face.Top.BackgroundColor3 = v102:Lerp(Color3.new(1, 1, 1), 0.22)
			end
			if p97 then
				if p97.category == "gear" then
					v_u_2.GearArt(v_u_96, v_u_1.GearById[v_u_74.gear[p97.id:sub(6)].def], 90, 8, 112, p97.gear)
				else
					v_u_2.ItemArt(v_u_96, p97, 90, 8, 112)
				end
				v_u_2.Text(v_u_96, p97.name, 13, 130, 268, 45, 20, v_u_3.silver, Enum.TextXAlignment.Center)
				v_u_2.Text(v_u_96, "OWNED: " .. p97.count, 13, 180, 268, 28, 18, v_u_3.gold, Enum.TextXAlignment.Center)
				v_u_2.Text(v_u_96, p97.r > 0 and ((p97.gear and v_u_1.GearTier(v_u_1.GearById[p97.gear.def]) or v_u_1.Rarity[p97.r]).name or "COMMON") or "COMMON", 13, 211, 268, 25, 15, p97.r > 0 and Color3.fromHex((p97.gear and v_u_1.GearTier(v_u_1.GearById[p97.gear.def]) or v_u_1.Rarity[p97.r]).color) or v_u_3.muted, Enum.TextXAlignment.Center)
				v_u_2.Text(v_u_96, p97.info, 13, 244, 268, 77, 15, v_u_3.muted)
				v_u_2.Text(v_u_96, "FROM: " .. p97.source, 13, 324, 268, 57, 13, v_u_3.cyan)
				v_u_2.Button(v_u_96, p97.verb, 13, 388, 268, 53, p97.action, v_u_3.purple, "InventoryUse")
			else
				v_u_2.Text(v_u_96, "Earn items in battle and collect your rewards.", 15, 75, 263, 150, 21, v_u_3.muted)
			end
		end
		local v104 = v_u_94
		for _, v105 in ipairs(v82) do
			if v105.id ~= p_u_71.inventorySelected then
				continue
			end
			v_u_94 = v105
			v104 = v_u_94
		end
		v_u_94 = v104 or v82[1]
		local v_u_106 = v_u_94
		for v107, v_u_108 in ipairs(v82) do
			local v109 = v_u_108.r > 0 and Color3.fromHex((v_u_108.gear and v_u_1.GearTier(v_u_1.GearById[v_u_108.gear.def]) or v_u_1.Rarity[v_u_108.r]).color) or v_u_3.line
			local v110 = v_u_2.Button
			local v111 = 5 + (v107 - 1) % 2 * 242
			local v112 = (v107 - 1) / 2
			local _, v113 = v110(v89, "", v111, math.floor(v112) * 180, 232, 170, function()
				-- upvalues: (ref) v_u_106, (copy) v_u_108, (copy) v_u_103
				if v_u_106 ~= v_u_108 then
					v_u_103(v_u_108)
				end
			end, v109, "InventoryItem_" .. v_u_108.id)
			v_u_95[v_u_108.id] = {
				["shell"] = v113.Parent.Parent.Parent,
				["face"] = v113,
				["color"] = v109
			}
			if v_u_108.category == "gear" then
				v_u_2.GearArt(v113, v_u_1.GearById[v_u_74.gear[v_u_108.id:sub(6)].def], 67, 4, 86, v_u_108.gear)
			else
				v_u_2.ItemArt(v113, v_u_108, 67, 4, 86)
			end
			v_u_2.Text(v113, v_u_108.name, 6, 94, 208, 36, 15, v_u_3.silver, Enum.TextXAlignment.Center)
			v_u_2.Text(v113, "x" .. v_u_2.Number(v_u_108.count), 6, 133, 208, 23, 16, v_u_3.gold, Enum.TextXAlignment.Center)
			if not v_u_108.equipped then
				continue
			end
			v_u_2.Text(v113, "E", 6, 1, 24, 25, 16, v_u_3.green)
		end
		if not v_u_106 then
			v_u_2.Text(v89, v76 == "fighters" and "NO FIGHTER ITEMS YET" or "NO ITEMS IN THIS CATEGORY", 12, 80, 460, 95, 22, v_u_3.muted, Enum.TextXAlignment.Center)
		end
		v_u_103(v_u_106)
	end
end
return v4
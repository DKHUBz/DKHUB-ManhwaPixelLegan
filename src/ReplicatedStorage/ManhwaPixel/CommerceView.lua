-- Path : ReplicatedStorage.ManhwaPixel.CommerceView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.CommerceCatalog)
local v_u_4 = require(script.Parent.LuckySummon)
local v_u_5 = game:GetService("MarketplaceService")
local v_u_6 = v_u_2.C
local v7 = {}
local function v_u_13(p8) -- name: totals
	-- upvalues: (copy) v_u_1
	local v9 = {
		0,
		0,
		0,
		0,
		0,
		0
	}
	for v10, v11 in pairs(p8) do
		local v12 = v_u_1.Heroes[v10].r
		v9[v12] = v9[v12] + v11
	end
	return v9
end
function v7.Attach(p14) -- name: Attach
	-- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_3, (copy) v_u_5, (copy) v_u_1, (copy) v_u_4, (copy) v_u_13
	function p14.ShopTabs(p_u_15, p16, p17) -- name: ShopTabs
		-- upvalues: (ref) v_u_2, (ref) v_u_6
		for v18, v_u_19 in ipairs({
			{ "PAID GEMS", "Shop" },
			{ "GUARANTEED ITEMS", "PaidItems" }
		}) do
			v_u_2.Button(p16, v_u_19[1], 20 + (v18 - 1) * 530, 54, 510, 38, function()
				-- upvalues: (copy) p_u_15, (copy) v_u_19
				p_u_15[v_u_19[2]](p_u_15)
			end, p17 == v_u_19[2] and v_u_6.pink or v_u_6.line)
		end
	end
	function p14.BuyPaidPack(p20, p21) -- name: BuyPaidPack
		-- upvalues: (ref) v_u_3, (ref) v_u_5
		local v_u_22 = v_u_3.packs[p21]
		if v_u_22 then
			if p20.previewState then
				p20.gui:SetAttribute("QA_PurchaseBlocked", true)
				return
			elseif v_u_3.salesEnabled then
				if p20.save == "SAVE RETRY" then
					p20:Toast("WAIT FOR YOUR DATA TO SAVE BEFORE BUYING", true)
				else
					local function v23()
						-- upvalues: (ref) v_u_5, (copy) v_u_22
						v_u_5:PromptProductPurchase(game.Players.LocalPlayer, v_u_22.id)
					end
					if not pcall(v23) then
						p20:Toast("PURCHASE COULD NOT OPEN. PLEASE TRY AGAIN.", true)
					end
				end
			else
				p20:Toast("MOON GEM SHOP OPENS WITH THE GAME RELEASE")
				return
			end
		else
			return
		end
	end
	function p14.Shop(p_u_24) -- name: Shop
		-- upvalues: (ref) v_u_2, (ref) v_u_6, (ref) v_u_3, (ref) v_u_5
		local v25 = p_u_24:Modal("SHOP / MOON GEMS")
		p_u_24:ShopTabs(v25, "Shop")
		v_u_2.Text(v25, "PAID BALANCE  " .. v_u_2.Number(p_u_24.p.paidGems or 0), 22, 107, 1030, 32, 20, v_u_6.pink)
		v_u_2.Text(v25, "Moon Gems come from Robux purchases. First purchase of EACH pack gives 2x gems.", 22, 145, 1030, 42, 14, v_u_6.muted)
		p_u_24.productPrices = p_u_24.productPrices or {}
		for v_u_26, v_u_27 in ipairs(v_u_3.packs) do
			local v28 = not p_u_24.p.paidPackBought[v_u_27.key]
			local v29 = v_u_27.gems * (v28 and v_u_3.firstPurchaseMultiplier or 1)
			local v30 = v_u_2.Panel
			local v31 = "MoonPack_" .. v_u_27.key
			local v32 = 20 + (v_u_26 - 1) % 2 * 530
			local v33 = (v_u_26 - 1) / 2
			local v34 = v30(v25, v31, v32, math.floor(v33) * 161 + 205, 510, 148, v_u_6.pink)
			v_u_2.Gem(v34, true, 6, 8, 91)
			v_u_2.Text(v34, v_u_2.Number(v29) .. " MOON GEMS", 112, 4, 370, 32, 19, v_u_6.silver)
			v_u_2.Text(v34, v28 and ("FIRST PACK x2 / BASE " .. v_u_2.Number(v_u_27.gems) or "PAID CURRENCY") or "PAID CURRENCY", 112, 42, 370, 30, 12, v_u_6.gold)
			local v35 = p_u_24.productPrices[v_u_27.id] and "R$ " .. p_u_24.productPrices[v_u_27.id] or "R$ " .. v_u_27.robux
			local v_u_36 = v_u_2.Button(v34, v35 .. (v_u_3.salesEnabled and "" or " / SOON"), 112, 91, 370, 38, function()
				-- upvalues: (copy) p_u_24, (copy) v_u_26
				p_u_24:BuyPaidPack(v_u_26)
			end, v_u_6.pink, "Buy_" .. v_u_27.key)
			if p_u_24.productPrices[v_u_27.id] then
				continue
			end
			task.spawn(function()
				-- upvalues: (ref) v_u_5, (copy) v_u_27, (copy) p_u_24, (copy) v_u_36, (ref) v_u_3
				local function v37()
					-- upvalues: (ref) v_u_5, (ref) v_u_27
					return v_u_5:GetProductInfoAsync(v_u_27.id, Enum.InfoType.Product)
				end
				local v38, v39 = pcall(v37)
				if v38 and v39.PriceInRobux then
					p_u_24.productPrices[v_u_27.id] = v39.PriceInRobux
					if v_u_36.Parent then
						v_u_36.Text = "R$ " .. v39.PriceInRobux .. (v_u_3.salesEnabled and "" or " / SOON")
					end
				end
			end)
		end
	end
	function p14.PaidItems(p_u_40) -- name: PaidItems
		-- upvalues: (ref) v_u_2, (ref) v_u_6, (ref) v_u_1
		local v41 = p_u_40:Modal("SHOP / GUARANTEED ITEMS")
		p_u_40:ShopTabs(v41, "PaidItems")
		v_u_2.Text(v41, "PAID BALANCE  " .. v_u_2.Number(p_u_40.p.paidGems or 0) .. " / EVERY ITEM BELOW IS GUARANTEED", 22, 110, 1030, 38, 17, v_u_6.pink)
		for v42, v_u_43 in ipairs({ "shadow", "regressor" }) do
			local v44 = v_u_2.Panel(v41, "DirectHunter", 20 + (v42 - 1) * 530, 170, 510, 197, v_u_6.purple)
			v_u_2.Portrait(v44, v_u_43, 0, 0, 150, false)
			v_u_2.Text(v44, v_u_1.Heroes[v_u_43].name, 155, 15, 325, 45, 18, v_u_6.silver)
			v_u_2.Text(v44, "ONE COPY / DUPLICATE +1", 155, 69, 325, 35, 12, v_u_6.muted)
			v_u_2.Button(v44, "BUY / 8,000 PAID GEMS", 15, 137, 468, 40, function()
				-- upvalues: (copy) p_u_40, (copy) v_u_43
				p_u_40:Request("PaidShop", {
					["item"] = "hero",
					["key"] = nil,
					["key"] = v_u_43
				}, function()
					-- upvalues: (ref) p_u_40
					p_u_40:PaidItems()
				end)
			end, v_u_6.purple)
		end
		v_u_2.Button(v41, "10 FORGE ORE / 100 PAID GEMS", 20, 402, 510, 55, function()
			-- upvalues: (copy) p_u_40
			p_u_40:Request("PaidShop", {
				["item"] = "ore",
				["count"] = 10
			}, function()
				-- upvalues: (ref) p_u_40
				p_u_40:PaidItems()
			end)
		end, v_u_6.blue)
		v_u_2.Button(v41, "10 CREST TOKENS / 20 PAID GEMS", 550, 402, 510, 55, function()
			-- upvalues: (copy) p_u_40
			p_u_40:Request("PaidShop", {
				["item"] = "crest",
				["count"] = 10
			}, function()
				-- upvalues: (ref) p_u_40
				p_u_40:PaidItems()
			end)
		end, v_u_6.purple)
		v_u_2.Text(v41, "Earned Gems and crafting materials remain separate from paid currency.", 22, 477, 1030, 35, 14, v_u_6.muted)
	end
	function p14.PaidSummon(p_u_45) -- name: PaidSummon
		-- upvalues: (ref) v_u_1, (ref) v_u_4, (ref) v_u_2, (ref) v_u_6, (ref) v_u_3, (ref) v_u_13
		local v_u_46 = require(script.Parent.SummonMenus)
		local v47 = v_u_1.SummonNow()
		local v_u_48 = v_u_1.SummonBannerInfo("standard", v47)
		local v_u_49 = v_u_4.active(p_u_45.p, v47)
		local v50 = p_u_45.gui:GetAttribute("ThaiText")
		local v51 = p_u_45:Modal("RIFT SUMMON / PAID x10")
		v_u_2.Text(v51, "PAID BALANCE  " .. v_u_2.Number(p_u_45.p.paidGems or 0), 20, 57, 660, 35, 20, v_u_6.pink)
		local v52
		if v_u_46.LuckyAllowed(p_u_45) then
			v52 = v_u_2.Button(v51, v_u_46.LuckyLabel(p_u_45, v47), 715, 53, 345, 43, function()
				-- upvalues: (copy) v_u_46, (copy) p_u_45
				if v_u_46.LuckyAllowed(p_u_45) then
					p_u_45:LuckyShop(function()
						-- upvalues: (ref) p_u_45
						p_u_45:PaidSummon()
					end)
				end
			end, v_u_49 and v_u_6.green or v_u_6.gold, "PaidLucky")
		else
			v52 = nil
		end
		v_u_46.WatchOdds(p_u_45, v51, "standard", v_u_48, true, v47, v52, function()
			-- upvalues: (copy) p_u_45
			p_u_45:PaidSummon()
		end)
		local v53 = v_u_48.featured[1]
		v_u_2.Portrait(v51, v53, 25, 112, 250, false)
		v_u_2.Text(v51, v_u_1.Heroes[v53].name, 300, 109, 740, 43, 24, v_u_6.purple, Enum.TextXAlignment.Center)
		local v_u_54 = v_u_3.paidSummon
		local v55 = v_u_13(v_u_1.SummonOdds(v_u_54, p_u_45.p.pity, v47, "standard", p_u_45.p))
		local v56 = string.format
		local v57 = v_u_54.count
		local v58 = v_u_54.cost
		local v59 = v55[1]
		local v60 = string.format("%.6f", v59):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v61 = v55[2]
		local v62 = string.format("%.6f", v61):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v63 = v55[3]
		local v64 = string.format("%.6f", v63):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v65 = v55[4]
		local v66 = string.format("%.6f", v65):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v67 = v55[5]
		local v68 = string.format("%.6f", v67):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v69 = v55[6]
		local v70 = v56(v50 and "\195\151%d = %d \224\184\161\224\184\185\224\184\153\224\185\128\224\184\136\224\184\161 / \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\n\224\185\129\224\184\163\224\184\163\224\185\140 %s / \224\185\128\224\184\173\224\184\155\224\184\180\224\184\129 %s / \224\184\149\224\184\179\224\184\153\224\184\178\224\184\153 %s\n\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 %s / \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 %s / \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 %s" or "x%d = %d PAID GEMS / NEXT PULL\nRARE %s / EPIC %s / LEGENDARY %s\nMYTHIC %s / SECRET %s / DIVINE %s", v57, v58, v60, v62, v64, v66, v68, string.format("%.6f", v69):gsub("0+$", ""):gsub("%.$", "") .. "%")
		v_u_2.Text(v51, v70, 300, 168, 740, 105, 16, v_u_6.silver, Enum.TextXAlignment.Center)
		v_u_2.Text(v51, "SHARED PITY " .. p_u_45.p.pity .. " / 5,000\n+100 PITY PER PAID PULL. ANY MYTHIC RESETS PITY.", 300, 283, 740, 73, 16, v_u_6.muted, Enum.TextXAlignment.Center)
		if p_u_45.paidRandomAllowed ~= true then
			v_u_2.Text(v51, "PAID RANDOM SUMMONS ARE UNAVAILABLE.\nEARNED SUMMONS AND GUARANTEED SHOP ITEMS ARE AVAILABLE.", 20, 377, 1040, 63, 16, v_u_6.gold, Enum.TextXAlignment.Center)
		end
		v_u_2.Button(v51, "OUTCOME ODDS", 20, 460, 325, 52, function()
			-- upvalues: (copy) p_u_45
			p_u_45:SummonOdds(true)
		end, v_u_6.blue)
		v_u_2.Button(v51, "PAID SUMMON x10", 370, 460, 325, 52, function()
			-- upvalues: (copy) p_u_45, (copy) v_u_49, (ref) v_u_4, (ref) v_u_1, (copy) v_u_46, (copy) v_u_54, (copy) v_u_48
			if p_u_45.paidRandomAllowed == true then
				if v_u_49 == v_u_4.active(p_u_45.p, v_u_1.SummonNow()) then
					local v71 = p_u_45
					local v72 = {
						["count"] = nil,
						["paid"] = true,
						["banner"] = "standard",
						["expectedEndsAt"] = nil,
						["expectedLucky"] = nil,
						["count"] = v_u_54.count
					}
					local v73 = v_u_48.endsAt
					v72.expectedEndsAt = tostring(v73)
					v72.expectedLucky = v_u_49
					v71:Request("Summon", v72)
				else
					p_u_45:PaidSummon()
					v_u_46.RatesChanged(p_u_45, false)
				end
			else
				p_u_45:Toast("USE EARNED SUMMONS OR GUARANTEED ITEMS", true)
				return
			end
		end, v_u_6.pink)
		v_u_2.Button(v51, "EARNED SUMMONS", 720, 460, 340, 52, function()
			-- upvalues: (copy) p_u_45
			p_u_45:Summon()
		end, v_u_6.cyan)
	end
	function p14.SummonOdds(p_u_74, p75) -- name: SummonOdds
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_6, (ref) v_u_13, (ref) v_u_4
		local v76 = p_u_74:Modal("SUMMON / INDIVIDUAL OUTCOME ODDS")
		local v77 = require(script.Parent.SummonMenus)
		local v78 = v_u_1.SummonNow()
		local v_u_79
		if p75 == true then
			v_u_79 = p_u_74.paidRandomAllowed == true
		else
			v_u_79 = false
		end
		local v80 = v_u_79 and v_u_3.paidSummon or v_u_1.SummonTiers[p_u_74.summonTier or 1]
		local v81 = v_u_1.SummonOdds(v80, p_u_74.p.pity, v78, "standard", p_u_74.p)
		local v82 = v_u_2.Scroll(v76, 20, 65, 1040, 338, #v_u_1.HeroOrder * 48)
		for v83, v84 in ipairs(v_u_1.HeroOrder) do
			local v85 = v_u_1.Heroes[v84]
			v_u_2.RollPreview(v82, v84, p_u_74.p, 8, (v83 - 1) * 48, 43)
			v_u_2.Text(v82, v_u_1.HiddenDivine(p_u_74.p, v84) and "DIVINE  /  ???" or v85.name, 65, (v83 - 1) * 48, 670, 42, 15, v_u_6.silver)
			v_u_2.Text(v82, string.format("%.6f%%", v81[v84]), 765, (v83 - 1) * 48, 240, 42, 17, v_u_6.cyan, Enum.TextXAlignment.Right)
		end
		local v86 = v_u_13(v81)
		local v87 = p_u_74.gui:GetAttribute("ThaiText")
		local v88 = v_u_2.Text
		local v89 = string.format
		local v90 = v86[4]
		local v91 = string.format("%.6f", v90):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v92 = v86[5]
		local v93 = string.format("%.6f", v92):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v94 = v86[6]
		v88(v76, v89(v87 and "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 %s / \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 %s / \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 %s" or "MYTHIC %s / SECRET %s / DIVINE %s", v91, v93, string.format("%.6f", v94):gsub("0+$", ""):gsub("%.$", "") .. "%"), 25, 409, 704, 37, 15, v_u_6.gold)
		local v95
		if v_u_4.active(p_u_74.p, v78) then
			v95 = v_u_2.Text(v76, v77.LuckyLabel(p_u_74, v78), 738, 409, 310, 37, 15, v_u_6.green, Enum.TextXAlignment.Right)
		else
			v95 = nil
		end
		v77.WatchOdds(p_u_74, v82, "standard", v_u_1.SummonBannerInfo("standard", v78), v_u_79, v78, v95)
		v_u_2.Text(v76, v87 and "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149\224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140\224\185\128\224\184\129\224\185\135\224\184\154\224\185\129\224\184\149\224\185\137\224\184\161\224\185\132\224\184\167\224\185\137 \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\132\224\184\163\224\184\154 5,000 \224\185\129\224\184\149\224\185\137\224\184\161 \224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\173\224\184\183\224\185\136\224\184\153\224\184\136\224\184\176\224\185\132\224\184\148\224\185\137\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\185\128\224\184\148\224\185\136\224\184\153" or "Secret and Divine keep pity. At 5,000 pity all other outcomes guarantee the featured Mythic.", 25, 452, 1020, 42, 13, v_u_6.muted)
		v_u_2.Button(v76, "BACK", 25, 506, 1020, 36, function()
			-- upvalues: (ref) v_u_79, (copy) p_u_74
			if v_u_79 then
				p_u_74:PaidSummon()
			else
				p_u_74:Summon()
			end
		end, v_u_6.blue)
	end
end
return v7
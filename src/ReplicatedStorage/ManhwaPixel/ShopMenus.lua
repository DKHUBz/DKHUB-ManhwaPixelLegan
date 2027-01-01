-- Path : ReplicatedStorage.ManhwaPixel.ShopMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.CommerceCatalog)
local v_u_5 = game:GetService("MarketplaceService")
local v_u_6 = v_u_2.C
local v7 = {}
local v_u_8 = v_u_3.Text
local v_u_9 = v_u_3.Button
local v_u_10 = v_u_3.Panel
local function v_u_16(p_u_11, p12, p13) -- name: tabs
	-- upvalues: (copy) v_u_9, (copy) v_u_6
	for v14, v_u_15 in ipairs({
		{ "Shop", "PAID GEMS" },
		{ "PaidItems", "GUARANTEED ITEMS" }
	}) do
		v_u_9(p12, "ShopTab_" .. v_u_15[1], v_u_15[2], 30 + (v14 - 1) * 426, 52, 414, 46, function()
			-- upvalues: (copy) p_u_11, (copy) v_u_15
			p_u_11[v_u_15[1]](p_u_11)
		end, v_u_15[1] == p13 and v_u_6.pink or v_u_6.line, 18)
	end
end
local function v_u_20(p17, p18) -- name: wallet
	-- upvalues: (copy) v_u_10, (copy) v_u_2, (copy) v_u_8, (copy) v_u_6
	local v19 = v_u_10(p18, "ShopWallet", 30, 118, 840, 76)
	v_u_2.Gem(v19, true, 12, 12, 52)
	v_u_8(v19, "ShopBalanceCaption", "PAID GEMS", 74, 9, 200, 22, 16, v_u_6.muted)
	v_u_8(v19, "ShopBalance", v_u_2.Integer(p17.p.paidGems or 0), 74, 32, 200, 32, 29, v_u_6.pink)
	v_u_8(v19, "ShopCurrencyRule", "MOON GEMS COME FROM ROBUX. FIRST PURCHASE OF EACH PACK GIVES 2x. EARNED GEMS STAY SEPARATE.", 286, 12, 540, 52, 16, v_u_6.silver)
end
function v7.Attach(p21) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_16, (copy) v_u_20, (copy) v_u_4, (copy) v_u_10, (copy) v_u_6, (copy) v_u_8, (copy) v_u_9, (copy) v_u_5, (copy) v_u_1
	function p21.Shop(p_u_22) -- name: Shop
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_16, (ref) v_u_20, (ref) v_u_4, (ref) v_u_10, (ref) v_u_6, (ref) v_u_8, (ref) v_u_9, (ref) v_u_5
		local v23 = v_u_3.Page(p_u_22, "SHOP", 900, 620)
		p_u_22.modalPage = "shop_gems"
		local v24 = v_u_2.MenuSteps(p_u_22)
		if v24() then
			v_u_16(p_u_22, v23, "Shop")
			v_u_20(p_u_22, v23)
			p_u_22.productPrices = p_u_22.productPrices or {}
			for v_u_25, v_u_26 in ipairs(v_u_4.packs) do
				if v_u_25 % 2 == 1 and not v24() then
					return
				end
				local v27 = not p_u_22.p.paidPackBought[v_u_26.key]
				local v28 = v_u_26.gems * (v27 and v_u_4.firstPurchaseMultiplier or 1)
				local v29 = v_u_10(v23, "MoonPack_" .. v_u_26.key, 30 + (v_u_25 - 1) * 214, 208, 198, 330, v_u_25 == 4 and v_u_6.gold or (v_u_25 == 3 and v_u_6.purple or v_u_6.line))
				if v_u_25 == 2 or v_u_25 == 4 then
					v_u_8(v29, "PackTag", v_u_25 == 2 and "POPULAR" or "BEST VALUE", 18, -6, 162, 26, 15, v_u_6.gold, Enum.TextXAlignment.Center)
				end
				v_u_2.Gem(v29, true, 45, 38, 108)
				v_u_8(v29, "FirstPurchase", v27 and "2x FIRST PURCHASE!" or "STANDARD PACK", 10, 145, 178, 28, 16, v27 and v_u_6.green or v_u_6.muted, Enum.TextXAlignment.Center)
				v_u_8(v29, "PackAmount", "+" .. v_u_2.Integer(v28), 10, 183, 178, 34, 28, v_u_6.pink, Enum.TextXAlignment.Center)
				v_u_8(v29, "PackBase", v27 and ("USUALLY " .. v_u_2.Integer(v_u_26.gems) or "MOON GEMS") or "MOON GEMS", 10, 222, 178, 24, 14, v_u_6.muted, Enum.TextXAlignment.Center)
				v_u_8(v29, "PackCurrency", "PAID GEMS", 10, 246, 178, 20, 13, v_u_6.muted, Enum.TextXAlignment.Center)
				local v_u_30 = v_u_9(v29, "Buy_" .. v_u_26.key, "R$ " .. (p_u_22.productPrices[v_u_26.id] or v_u_26.robux) .. (v_u_4.salesEnabled and "" or " / SOON"), 14, 274, 170, 46, function()
					-- upvalues: (copy) p_u_22, (copy) v_u_25
					p_u_22:BuyPaidPack(v_u_25)
				end, v_u_6.green, 20)
				if p_u_22.productPrices[v_u_26.id] then
					continue
				end
				task.spawn(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_26, (copy) p_u_22, (copy) v_u_30, (ref) v_u_4
					local function v31()
						-- upvalues: (ref) v_u_5, (ref) v_u_26
						return v_u_5:GetProductInfoAsync(v_u_26.id, Enum.InfoType.Product)
					end
					local v32, v33 = pcall(v31)
					if v32 and v33.PriceInRobux then
						p_u_22.productPrices[v_u_26.id] = v33.PriceInRobux
						if v_u_30.Parent then
							v_u_30.Text = "R$ " .. v33.PriceInRobux .. (v_u_4.salesEnabled and "" or " / SOON")
						end
					end
				end)
			end
			v_u_8(v23, "ShopReleaseNote", v_u_4.salesEnabled and "ROBUX PURCHASES USE THE ROBLOX CHECKOUT." or "THE ROBUX SHOP OPENS WITH THE GAME RELEASE.", 30, 560, 840, 30, 18, v_u_6.muted, Enum.TextXAlignment.Center)
		end
	end
	function p21.PaidItems(p_u_34) -- name: PaidItems
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_16, (ref) v_u_20, (ref) v_u_10, (ref) v_u_1, (ref) v_u_8, (ref) v_u_6, (ref) v_u_9
		local v35 = v_u_3.Page(p_u_34, "SHOP", 900, 620)
		p_u_34.modalPage = "shop_items"
		local v36 = v_u_2.MenuSteps(p_u_34)
		if v36() then
			v_u_16(p_u_34, v35, "PaidItems")
			v_u_20(p_u_34, v35)
			if v36() then
				for v37, v_u_38 in ipairs({ "shadow", "regressor" }) do
					local v39 = v_u_10(v35, "Guaranteed_" .. v_u_38, 30 + (v37 - 1) * 214, 208, 198, 330, Color3.fromHex(v_u_1.Rarity[v_u_1.Heroes[v_u_38].r].color))
					v_u_2.Portrait(v39, v_u_38, 24, 20, 150, false, 0.62)
					v_u_8(v39, "GuaranteedName", v_u_1.Heroes[v_u_38].name, 8, 178, 182, 44, 20, v_u_6.silver, Enum.TextXAlignment.Center)
					v_u_8(v39, "GuaranteedInfo", "ONE COPY / DUPLICATE +1", 8, 226, 182, 30, 14, v_u_6.muted, Enum.TextXAlignment.Center)
					v_u_9(v39, "BuyGuaranteed_" .. v_u_38, "8,000 PAID GEMS", 14, 274, 170, 46, function()
						-- upvalues: (copy) p_u_34, (copy) v_u_38
						p_u_34:Request("PaidShop", {
							["item"] = "hero",
							["key"] = nil,
							["key"] = v_u_38
						}, function()
							-- upvalues: (ref) p_u_34
							p_u_34:PaidItems()
						end)
					end, (p_u_34.p.paidGems or 0) >= 8000 and v_u_6.green or v_u_6.line, 16)
				end
				if v36() then
					for v40, v_u_41 in ipairs({
						{
							"ore",
							"10 FORGE ORE",
							100,
							23
						},
						{
							"crest",
							"10 CREST TOKENS",
							20,
							5
						}
					}) do
						local v42 = v_u_10(v35, "Guaranteed_" .. v_u_41[1], 458 + (v40 - 1) * 214, 208, 198, 330, v_u_6.blue)
						v_u_2.Icon(v42, v_u_41[1] == "ore" and v_u_1.Assets.Status or v_u_1.Assets.Glyphs, v_u_41[4], 43, 30, 112)
						v_u_8(v42, "GuaranteedSupply", v_u_41[2], 8, 178, 182, 50, 22, v_u_6.silver, Enum.TextXAlignment.Center)
						v_u_8(v42, "GuaranteedSupplyInfo", "GUARANTEED MATERIALS", 8, 232, 182, 24, 13, v_u_6.muted, Enum.TextXAlignment.Center)
						v_u_9(v42, "BuyGuaranteed_" .. v_u_41[1], v_u_41[3] .. " PAID GEMS", 14, 274, 170, 46, function()
							-- upvalues: (copy) p_u_34, (copy) v_u_41
							p_u_34:Request("PaidShop", {
								["item"] = nil,
								["count"] = 10,
								["item"] = v_u_41[1]
							}, function()
								-- upvalues: (ref) p_u_34
								p_u_34:PaidItems()
							end)
						end, (p_u_34.p.paidGems or 0) >= v_u_41[3] and v_u_6.green or v_u_6.line, 17)
					end
					v_u_8(v35, "GuaranteedNote", "THESE ITEMS HAVE NO RANDOM OUTCOMES.", 30, 560, 840, 30, 18, v_u_6.muted, Enum.TextXAlignment.Center)
				end
			else
				return
			end
		else
			return
		end
	end
end
return v7
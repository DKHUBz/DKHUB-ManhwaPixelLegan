-- Path : ReplicatedStorage.ManhwaPixel.TradeMenus
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.ThaiLocalization)
local v_u_3 = require(script.Parent.GameData)
local v_u_4 = require(script.Parent.MenuKit)
local v_u_5 = require(script.Parent.MarketItems)
local v_u_6 = v_u_1.C
local v7 = {}
local v_u_8 = {
	["fighter"] = "hunter sealed \224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140 \224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163 \224\184\156\224\184\153\224\184\182\224\184\129",
	["gear"] = "equipment \224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140 \224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140",
	["pet"] = "pets \224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135",
	["voucher"] = "pass \224\184\158\224\184\178\224\184\170 \224\184\154\224\184\177\224\184\149\224\184\163",
	["stack"] = "items \224\185\132\224\184\173\224\185\128\224\184\151\224\185\135\224\184\161"
}
local v_u_9 = {
	["egg"] = "\224\185\132\224\184\130\224\185\136\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135",
	["beastEgg"] = "\224\185\132\224\184\130\224\185\136\224\184\173\224\184\170\224\184\185\224\184\163",
	["elementKeys"] = "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\152\224\184\178\224\184\149\224\184\184",
	["mythicTokens"] = "\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 \224\185\130\224\184\151\224\185\128\224\184\132\224\184\153\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129",
	["worldBags"] = "\224\184\150\224\184\184\224\184\135\224\185\128\224\184\167\224\184\180\224\184\165\224\184\148\224\185\140\224\184\154\224\184\173\224\184\170",
	["guildLootBags"] = "\224\184\150\224\184\184\224\184\135\224\184\129\224\184\180\224\184\165\224\184\148\224\185\140"
}
local v_u_10 = {
	"\224\184\152\224\184\163\224\184\163\224\184\161\224\184\148\224\184\178",
	"\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129 \224\185\128\224\184\173\224\184\155\224\184\180\224\184\129",
	"\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153",
	"\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 \224\184\161\224\184\180\224\184\149\224\184\180\224\184\129",
	"\224\184\165\224\184\177\224\184\154 \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149",
	"\224\185\128\224\184\151\224\184\158 \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140"
}
local v_u_11 = {
	"\224\185\129\224\184\163\224\184\163\224\185\140",
	"\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129 \224\185\128\224\184\173\224\184\155\224\184\180\224\184\129",
	"\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153",
	"\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 \224\184\161\224\184\180\224\184\149\224\184\180\224\184\129",
	"\224\184\165\224\184\177\224\184\154 \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 \224\184\149\224\184\177\224\184\167\224\184\165\224\184\177\224\184\154",
	"\224\185\128\224\184\151\224\184\158 \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140"
}
local function v_u_15(p12, p13) -- name: matches
	if string.lower(p13):find("%f[%a]common%f[%A]") and not p12:find("%f[%a]common%f[%A]") then
		return false
	end
	if p12:gsub("[%s%-]", ""):find(string.lower(p13):gsub("[%s%-]", ""), 1, true) then
		return true
	end
	for v14 in string.lower(p13):gmatch("%S+") do
		if string.find(p12, v14, 1, true) then
			continue
		end
		return false
	end
	return true
end
local function v_u_18(p16) -- name: detailText
	-- upvalues: (copy) v_u_3
	if p16.kind ~= "pet" then
		return p16.detail
	end
	local v17 = p16.item
	return (v17.shiny and "SHINY / " or "") .. (v17.stars or 0) .. " STARS / " .. string.upper(v_u_3.PetDef(v17).stat) .. string.format(" +%.2f%%", v_u_3.PetBoost(v17) * 100)
end
local function v_u_22(p19) -- name: searchTerms
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_2, (copy) v_u_8, (copy) v_u_9, (copy) v_u_10, (copy) v_u_11, (copy) v_u_18, (copy) v_u_4
	local v20 = p19.item
	local v21 = not v20 or p19.kind == "gear" and v_u_3.GearById[v20.def] or (v_u_3.PetDef(v20) or {})
	return string.lower(table.concat({
		v_u_1.DivineView.offer(p19),
		v_u_2.Keywords(v_u_1.DivineView.offer(p19)),
		p19.kind,
		v_u_8[p19.kind] or "",
		v_u_9[p19.id] or "",
		(p19.kind == "gear" and v_u_3.GearTier(v21) or v_u_3.Rarity[p19.rarity]).name,
		v21.green and "\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 \224\185\128\224\184\130\224\184\181\224\184\162\224\184\167 \224\184\170\224\184\181\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167" or (v21.blue and "\224\185\129\224\184\163\224\184\163\224\185\140 \224\184\159\224\185\137\224\184\178 \224\184\170\224\184\181\224\184\159\224\185\137\224\184\178" or (p19.kind == "gear" and p19.rarity == 1 and "\224\184\152\224\184\163\224\184\163\224\184\161\224\184\148\224\184\178 \224\184\130\224\184\178\224\184\167 \224\184\170\224\184\181\224\184\130\224\184\178\224\184\167" or ((p19.kind == "gear" and v_u_10 or v_u_11)[p19.rarity] or ""))),
		v_u_18(p19) or "",
		p19.kind == "gear" and (v_u_4.OfferStats(p19) or "") or "",
		v21.passive or "",
		v21.ability or (v21.abilityName or ""),
		v20 and v20.shiny and "\224\185\132\224\184\138\224\184\153\224\184\181 \224\185\132\224\184\138\224\184\153\224\184\181\224\185\136" or ""
	}, " "))
end
v7.SearchTerms = v_u_22
v7.Matches = v_u_15
local function v_u_40(p_u_23, p_u_24, p_u_25, p_u_26) -- name: requestTrade
	if p_u_24 == "TradeInvite" or p_u_24 == "TradeAccept" then
		if p_u_23.tradeEntryPending then
			return
		else
			p_u_23.tradeEntryPending = true
			if p_u_23.busy then
				local v_u_27 = p_u_23.overlay
				local v_u_28 = p_u_23.modalPage
				local v_u_29 = p_u_23.tradeViewRevision
				local function v_u_31()
					-- upvalues: (copy) p_u_23, (copy) v_u_27, (copy) v_u_28, (copy) v_u_29
					local v30
					if p_u_23.overlay == v_u_27 and p_u_23.modalPage == v_u_28 then
						v30 = p_u_23.tradeViewRevision == v_u_29
					else
						v30 = false
					end
					return v30
				end
				local v_u_32 = p_u_23.tradeInvite
				local v_u_33 = p_u_23.playerSelection
				local v_u_34 = os.clock() + 2
				task.spawn(function()
					-- upvalues: (copy) v_u_31, (copy) p_u_23, (copy) v_u_32, (copy) v_u_33, (copy) p_u_24, (copy) p_u_25, (copy) v_u_34, (copy) p_u_26
					game:GetService("RunService").Heartbeat:Wait()
					if v_u_31() and (p_u_23.tradeInvite == v_u_32 and p_u_23.playerSelection == v_u_33) then
						local v35 = p_u_23.social
						if v35 then
							v35 = p_u_23.social.trade
						end
						if p_u_24 == "TradeAccept" then
							if not v35 or (v35.id ~= p_u_25.id or (v35.side ~= 2 or (v35.joined or v35.pending))) then
								p_u_23.tradeEntryPending = nil
								return
							end
						elseif v35 and (v35.id or v35.pending) then
							p_u_23.tradeEntryPending = nil
							return
						end
						if v_u_34 <= os.clock() then
							p_u_23.tradeEntryPending = nil
							p_u_23:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
						else
							if p_u_23.busy then
								continue
							end
							p_u_23:Request(p_u_24, p_u_25, function(p36)
								-- upvalues: (ref) p_u_23, (ref) p_u_26
								p_u_23.tradeEntryPending = nil
								p_u_26(p36)
							end, function(p37)
								-- upvalues: (ref) p_u_23
								p_u_23.tradeEntryPending = nil
								p_u_23:Toast(p37, true)
							end)
						end
					else
						p_u_23.tradeEntryPending = nil
						return
					end
				end)
			else
				p_u_23:Request(p_u_24, p_u_25, function(p38)
					-- upvalues: (copy) p_u_23, (copy) p_u_26
					p_u_23.tradeEntryPending = nil
					p_u_26(p38)
				end, function(p39)
					-- upvalues: (copy) p_u_23
					p_u_23.tradeEntryPending = nil
					p_u_23:Toast(p39, true)
				end)
			end
		end
	else
		p_u_23:Request(p_u_24, p_u_25, p_u_26)
		return
	end
end
local function v_u_52(p_u_41, p_u_42, p_u_43, p44) -- name: send
	-- upvalues: (copy) v_u_40
	local v45 = p44 or {}
	v45.id = p_u_43.id
	v45.version = p_u_43.version
	local v_u_46 = p_u_41.overlay
	local v_u_47 = p_u_41.modalPage
	local v_u_48 = p_u_41.tradeViewRevision
	local function v_u_50()
		-- upvalues: (copy) p_u_41, (copy) v_u_46, (copy) v_u_47, (copy) v_u_48
		local v49
		if p_u_41.overlay == v_u_46 and p_u_41.modalPage == v_u_47 then
			v49 = p_u_41.tradeViewRevision == v_u_48
		else
			v49 = false
		end
		return v49
	end
	v_u_40(p_u_41, p_u_42, v45, function()
		-- upvalues: (copy) v_u_50, (copy) p_u_41, (copy) p_u_42, (copy) p_u_43
		if v_u_50() then
			local v51 = p_u_41.social
			if v51 then
				v51 = p_u_41.social.trade
			end
			if p_u_42 ~= "TradeAccept" or v51 and (v51.id == p_u_43.id and v51.joined) then
				p_u_41:Trade()
			end
		else
			return
		end
	end)
end
local function v_u_68(p53, p54, p55, p56, p57) -- name: art
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_4, (copy) v_u_6
	local v58
	if p54.kind == "pet" then
		v58 = v_u_3.PetDef(p54.item)
	else
		v58 = false
	end
	local v59 = v58 and v58.r
	if not v59 then
		if p54.id == "egg" or p54.id == "beastEgg" then
			v59 = v_u_3.ItemTier[p54.id]
		else
			v59 = false
		end
	end
	if v59 then
		local v60
		if p53.Name == "Content" then
			v60 = p53.Parent or p53
		else
			v60 = p53
		end
		if v60.Name == "Face" and (v60.Parent.Name == "Rim" and not p54.blocked) then
			v_u_1.PetRim(p53, v59)
		else
			p53 = v_u_1.PetTile(p53, p55, p56, p57, v59)
			p57 = p53.Size.X.Offset
			p55 = 0
			p56 = 0
		end
	end
	if p54.kind == "fighter" then
		v_u_1.Portrait(p53, p54.id, p55, p56, p57, false, 0.7)
		return
	elseif p54.kind == "gear" then
		v_u_1.GearArt(p53, v_u_3.GearById[p54.item.def], p55, p56, p57, p54.item)
		return
	elseif p54.kind == "pet" then
		local v61 = v_u_3.PetDef(p54.item)
		local v62 = v_u_1.Icon(p53, v_u_3.Assets.Pets, 11 + v61.r, p55, p56, p57)
		v_u_1.PetForms.Apply(v62, v61, p54.item.shiny)
		return
	elseif p54.kind == "voucher" then
		if p54.id == "gp_speed3" then
			v_u_1.StatIcon(p53, "INTERVAL", p55 + p57 * 0.1, p56, p57 * 0.7)
			local v63 = v_u_4.Text
			local v64 = p56 + p57 * 0.58
			local v65 = p57 * 0.4
			local v66 = p57 * 0.33
			v63(p53, "VoucherSpeed", "3x", p55, v64, p57, v65, math.floor(v66), v_u_6.cyan, Enum.TextXAlignment.Center).ZIndex = p53.ZIndex + 3
		else
			v_u_1.Icon(p53, v_u_3.Assets.Icons, 6, p55, p56, p57)
		end
	else
		if p54.id == "worldBags" or p54.id == "guildLootBags" then
			local v67 = v_u_1.Icon(p53, v_u_3.Assets.Icons, 2, p55, p56, p57)
			if p54.id == "worldBags" then
				v67.ImageColor3 = Color3.fromRGB(205, 179, 255)
				return
			end
		else
			if p54.id == "mythicTokens" then
				v_u_1.Icon(p53, v_u_3.Assets.ItemsPrestige, v_u_3.ItemArtwork.mythic, p55, p56, p57)
				return
			end
			v_u_1.Icon(p53, v_u_3.Assets[({
				["egg"] = "PetEgg",
				["beastEgg"] = "BeastEgg",
				["elementKeys"] = "ElementKey"
			})[p54.id]], 0, p55, p56, p57)
		end
		return
	end
end
local function v_u_72(p69) -- name: warm
	-- upvalues: (copy) v_u_3
	if not p69.tradeArtAt or os.clock() - p69.tradeArtAt >= 60 then
		p69.tradeArtAt = os.clock()
		local v70 = p69.imageStream or require(script.Parent.ImageStream)
		for _, v71 in ipairs({
			"PetEgg",
			"BeastEgg",
			"ElementKey",
			"Equipment",
			"ItemsPrestige",
			"PetsAnimated"
		}) do
			v70.Add(v_u_3.Assets[v71], 1)
		end
	end
end
local function v_u_93(p_u_73, p_u_74) -- name: incoming
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_52, (copy) v_u_3
	if p_u_73.tradeInvite then
		p_u_73.tradeInvite:Destroy()
		p_u_73.tradeInvite = nil
	end
	local v_u_75 = v_u_4.Frame(p_u_73.canvas, "TradeInvitation", 0, 0, 492, 158)
	v_u_75.AnchorPoint = Vector2.new(1, 0)
	v_u_75.Position = UDim2.new(1, -(p_u_73.hudDock and (p_u_73.hudDock.x or 110) or 110), 0, p_u_73.hudCutinTop or 184)
	v_u_75.ZIndex = 180
	p_u_73.tradeInvite = v_u_75
	local v76 = v_u_4.Panel(v_u_75, "TradeInbox", 0, 0, 492, 158, v_u_6.gold)
	local v_u_77 = v_u_4.Text(v76, "TradeRequest", "TRADE REQUEST", 18, 10, 452, 26, 19, v_u_6.gold, Enum.TextXAlignment.Center)
	local v78 = v_u_4.Text
	local v79 = "TradeFrom"
	local v80 = string.upper(p_u_74.other)
	local v81 = "  @"
	local v82 = p_u_74.otherUsername
	if not v82 then
		local v83 = p_u_74.otherUserId
		v82 = tostring(v83)
	end
	v78(v76, v79, v80 .. v81 .. v82, 14, 38, 464, 39, 19, v_u_6.silver, Enum.TextXAlignment.Center)
	local v_u_84 = v_u_4.Button(v76, "AcceptTradeInvite", "ACCEPT", 16, 86, 224, 56, function()
		-- upvalues: (copy) p_u_73, (copy) v_u_75, (ref) v_u_52, (copy) p_u_74
		if p_u_73.tradeInvite == v_u_75 then
			v_u_52(p_u_73, "TradeAccept", p_u_74)
		end
	end, v_u_6.green, 21)
	require(script.Parent.LootNotices).Bind(p_u_73, v76:FindFirstChild("AcceptTradeInvite"), "tradeInvite", 20, -10, 8)
	local v_u_86 = v_u_4.Button(v76, "DeclineTradeInvite", "DECLINE", 251, 86, 224, 56, function()
		-- upvalues: (copy) p_u_73, (copy) v_u_75, (copy) p_u_74
		if p_u_73.tradeInvite == v_u_75 then
			p_u_73:Request("TradeCancel", {
				["id"] = p_u_74.id
			}, function()
				-- upvalues: (ref) p_u_73, (ref) v_u_75
				if p_u_73.tradeInvite == v_u_75 then
					local v85 = p_u_73
					if v85.tradeInvite then
						v85.tradeInvite:Destroy()
						v85.tradeInvite = nil
					end
				end
			end)
		end
	end, v_u_6.red, 21)
	local v87 = p_u_73.gui:GetAttribute("ThaiText")
	v_u_77.Text = v87 and "\224\184\132\224\184\179\224\184\130\224\184\173\224\185\129\224\184\165\224\184\129\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153" or "TRADE REQUEST"
	v_u_84.Text = v87 and "\224\184\162\224\184\173\224\184\161\224\184\163\224\184\177\224\184\154" or "ACCEPT"
	v_u_86.Text = v87 and "\224\184\155\224\184\143\224\184\180\224\185\128\224\184\170\224\184\152" or "DECLINE"
	local v_u_89 = p_u_73.gui:GetAttributeChangedSignal("ThaiText"):Connect(function() -- name: translate
		-- upvalues: (copy) p_u_73, (copy) v_u_77, (copy) v_u_84, (copy) v_u_86
		local v88 = p_u_73.gui:GetAttribute("ThaiText")
		v_u_77.Text = v88 and "\224\184\132\224\184\179\224\184\130\224\184\173\224\185\129\224\184\165\224\184\129\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153" or "TRADE REQUEST"
		v_u_84.Text = v88 and "\224\184\162\224\184\173\224\184\161\224\184\163\224\184\177\224\184\154" or "ACCEPT"
		v_u_86.Text = v88 and "\224\184\155\224\184\143\224\184\180\224\185\128\224\184\170\224\184\152" or "DECLINE"
	end)
	v_u_75.Destroying:Once(function()
		-- upvalues: (copy) v_u_89
		v_u_89:Disconnect()
	end)
	v_u_4.EnterArt(v_u_75, 0, 24)
	local v90 = task.delay
	local v91 = p_u_74.expires - v_u_3.SummonNow()
	v90(math.max(0, v91), function()
		-- upvalues: (copy) p_u_73, (copy) v_u_75
		if p_u_73.tradeInvite == v_u_75 then
			local v92 = p_u_73
			if v92.tradeInvite then
				v92.tradeInvite:Destroy()
				v92.tradeInvite = nil
			end
		end
	end)
end
local v_u_94 = Enum.TextXAlignment.Center
local function v_u_101(p_u_95, p_u_96, p_u_97) -- name: blockedGear
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_94, (copy) v_u_3, (copy) v_u_68, (copy) v_u_1
	local function v98() -- name: back
		-- upvalues: (copy) p_u_95, (copy) p_u_97
		p_u_95:TradePicker(p_u_97)
	end
	local v99 = v_u_4.Page(p_u_95, "TRADE DETAILS", 816, 500, v98)
	p_u_95.modalPage = "trade_details"
	v_u_4.Text(v99, "BlockedTitle", "NOT AVAILABLE FOR TRADE", 30, 55, 756, 43, 23, v_u_6.gold, v_u_94)
	v_u_68(v_u_4.Panel(v99, "HeldItem", 32, 111, 221, 218, Color3.fromHex(v_u_3.GearRarity[p_u_96.rarity].color)), p_u_96, 15, 14, 190)
	v_u_4.Text(v99, "HeldName", v_u_1.DivineView.offer(p_u_96), 274, 105, 510, 52, 24, v_u_6.silver)
	v_u_4.GearTags(v99, p_u_96, 274, 162, 495, 34, 18)
	v_u_4.Text(v99, "BlockedReason", p_u_96.detail, 274, 205, 500, 60, 22, v_u_6.red)
	local v100 = p_u_96.wearer
	if v100 then
		v100 = v_u_3.Heroes[p_u_96.wearer]
	end
	v_u_4.Text(v99, "GearCondition", p_u_96.rarity < 3 and not v_u_3.GearById[p_u_96.item.def].ud1Gear and "GEAR RARITY IS SEPARATE FROM GRADE AND UPGRADE LEVEL" or (v100 and v100.name or "UNEQUIP AND UNLOCK LEGENDARY+ OR EARNED RIFT GEAR"), 274, 270, 502, 68, 17, v_u_6.cyan)
	v_u_4.Button(v99, "BlockedBack", "BACK TO ITEMS", 30, 388, 365, 75, v98, v_u_6.blue, 21)
	v_u_4.Button(v99, "BlockedInspect", "VIEW GEAR", 408, 388, 374, 75, function()
		-- upvalues: (copy) p_u_95, (copy) p_u_96, (copy) p_u_97
		if p_u_95.p.gear[p_u_96.id] then
			p_u_95:GearDetail(p_u_96.id)
			return
		elseif (p_u_95.p.gearStorage or {})[p_u_96.id] then
			p_u_95:StoredGear(p_u_96.id)
		else
			p_u_95:TradePicker(p_u_97)
		end
	end, v_u_6.line, 21)
end
local v_u_102 = require(script.Parent.OfferPreview)
local function v_u_145(p_u_103, p_u_104, p_u_105, p106) -- name: sealedQuantity
	-- upvalues: (copy) v_u_4, (copy) v_u_68, (copy) v_u_1, (copy) v_u_6, (copy) v_u_94, (copy) v_u_52
	local function v_u_109(p107) -- name: offered
		-- upvalues: (copy) p_u_105
		for _, v108 in ipairs(p107.offers[p107.side]) do
			if v108.kind ~= "fighter" or v108.id ~= p_u_105.id then
				continue
			end
			return v108.count
		end
		return 0
	end
	local v_u_110 = v_u_109(p_u_104)
	local function v_u_112() -- name: current
		-- upvalues: (copy) p_u_103, (copy) p_u_104, (copy) v_u_109, (copy) v_u_110
		local v111 = p_u_103.social
		if v111 then
			v111 = p_u_103.social.trade
		end
		if v111 and (v111.id == p_u_104.id and (v111.side == p_u_104.side and (v111.joined and (v_u_109(v111) == v_u_110 and (v111.allowed and not (v111.pending or v111.locked and v111.locked[v111.side])))))) then
			return v111
		end
	end
	if v_u_112() then
		local v113 = (p_u_103.p.fighterItems or {})[p_u_105.id] or 0
		local v_u_114 = math.min(1000000, v113)
		if v_u_114 < 1 then
			p_u_103:Toast("SEALED HUNTER REQUIRED", true)
		else
			local v_u_115 = math.max(1, v_u_110)
			local v_u_116 = v_u_4.Page(p_u_103, "SEALED HUNTER QUANTITY", 748, 466, p106)
			p_u_103.modalPage = "trade_details"
			v_u_68(v_u_116, p_u_105, 56, 64, 114)
			v_u_4.Text(v_u_116, "SecretName", v_u_1.DivineView.offer(p_u_105), 190, 61, 523, 56, 25, v_u_6.gold)
			local v_u_117 = v_u_4.Text(v_u_116, "SecretAvailable", (p_u_105.rarity == 6 and "SEALED DIVINE x" or "SEALED IN BAG x") .. v_u_114, 190, 119, 523, 49, 21, v_u_6.cyan)
			v_u_4.Text(v_u_116, "SecretTotal", "OFFER TOTAL", 24, 188, 213, 75, 19, v_u_6.silver, v_u_94)
			local v_u_118 = v_u_1.Input(v_u_116, "1", 350, 188, 213, 75)
			v_u_118.Name = "SecretQuantity"
			v_u_118.Text = tostring(v_u_115)
			v_u_118.TextSize = 24
			v_u_4.Button(v_u_116, "SecretMinus", "-", 247, 188, 88, 75, function()
				-- upvalues: (copy) v_u_116, (copy) p_u_103, (copy) v_u_118, (copy) v_u_115, (copy) p_u_105
				if v_u_116.Parent and not p_u_103.busy then
					local v119 = v_u_118
					local v120
					if v_u_118.Text:match("^%s*%d+%s*$") then
						local v121 = v_u_118.Text
						v120 = tonumber(v121)
					else
						v120 = nil
					end
					local v122 = (v120 or v_u_115) + -1
					local v123 = (p_u_103.p.fighterItems or {})[p_u_105.id] or 0
					local v124 = math.min(1000000, v123)
					local v125 = math.max(1, v124)
					local v126 = math.clamp(v122, 1, v125)
					v119.Text = tostring(v126)
				end
			end, v_u_6.blue, 30)
			v_u_4.Button(v_u_116, "SecretPlus", "+", 578, 188, 88, 75, function()
				-- upvalues: (copy) v_u_116, (copy) p_u_103, (copy) v_u_118, (copy) v_u_115, (copy) p_u_105
				if v_u_116.Parent and not p_u_103.busy then
					local v127 = v_u_118
					local v128
					if v_u_118.Text:match("^%s*%d+%s*$") then
						local v129 = v_u_118.Text
						v128 = tonumber(v129)
					else
						v128 = nil
					end
					local v130 = (v128 or v_u_115) + 1
					local v131 = (p_u_103.p.fighterItems or {})[p_u_105.id] or 0
					local v132 = math.min(1000000, v131)
					local v133 = math.max(1, v132)
					local v134 = math.clamp(v130, 1, v133)
					v127.Text = tostring(v134)
				end
			end, v_u_6.blue, 30)
			local v_u_135 = v_u_4.Text(v_u_116, "SecretHint", "SET THE TOTAL FOR THIS HUNTER. CHANGES RESET BOTH LOCKS.", 27, 276, 694, 65, 17, v_u_6.muted, v_u_94)
			local function v_u_140() -- name: refresh
				-- upvalues: (copy) p_u_103, (copy) v_u_116, (copy) v_u_112, (copy) p_u_105, (ref) v_u_114, (copy) v_u_117, (copy) p_u_104, (copy) v_u_135, (ref) v_u_6
				if p_u_103.modalPage ~= "trade_details" or not (p_u_103.overlay and v_u_116:IsDescendantOf(p_u_103.overlay)) then
					return false
				end
				local v136 = v_u_112()
				if v136 then
					local v137 = (p_u_103.p.fighterItems or {})[p_u_105.id] or 0
					if math.min(1000000, v137) >= 1 then
						local v138 = (p_u_103.p.fighterItems or {})[p_u_105.id] or 0
						local v139 = math.min(1000000, v138)
						if v139 ~= v_u_114 then
							v_u_114 = v139
							v_u_117.Text = (p_u_105.rarity == 6 and "SEALED DIVINE x" or "SEALED IN BAG x") .. v139
						end
						if v136.version ~= p_u_104.version then
							v_u_135.Text = "OFFER UPDATED / REVIEW BOTH SIDES BEFORE CONFIRMING"
							v_u_135.TextColor3 = v_u_6.gold
						end
						return true
					end
				end
				return false
			end
			p_u_103.refreshSecretQuantity = v_u_140
			v_u_116.Destroying:Connect(function()
				-- upvalues: (copy) p_u_103, (copy) v_u_140
				if p_u_103.refreshSecretQuantity == v_u_140 then
					p_u_103.refreshSecretQuantity = nil
				end
			end)
			v_u_4.Button(v_u_116, "SecretBack", "GO BACK", 33, 360, 313, 74, p106, v_u_6.blue, 21)
			v_u_4.Button(v_u_116, "SecretSet", "SET OFFER", 366, 360, 349, 74, function()
				-- upvalues: (copy) v_u_116, (copy) p_u_103, (copy) v_u_112, (copy) v_u_118, (copy) p_u_105, (ref) v_u_52
				if v_u_116.Parent and p_u_103.modalPage == "trade_details" then
					if p_u_103.busy then
						p_u_103:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
						return
					else
						local v141 = v_u_112()
						if v141 then
							local v142
							if v_u_118.Text:match("^%s*%d+%s*$") then
								local v143 = v_u_118.Text
								v142 = tonumber(v143)
							else
								v142 = nil
							end
							if v142 and v142 >= 1 then
								local v144 = (p_u_103.p.fighterItems or {})[p_u_105.id] or 0
								if math.min(1000000, v144) >= v142 then
									v_u_52(p_u_103, "TradeOffer", v141, {
										["item"] = {
											["kind"] = "fighter",
											["id"] = nil,
											["count"] = nil,
											["id"] = p_u_105.id,
											["count"] = v142
										}
									})
									return
								end
							end
							p_u_103:Toast("ENTER A QUANTITY YOU OWN", true)
						else
							p_u_103:Trade()
						end
					end
				else
					return
				end
			end, v_u_6.green, 21)
		end
	else
		p_u_103:Trade()
		return
	end
end
local function v_u_169(p_u_146, p_u_147, p_u_148, p_u_149, p_u_150) -- name: inspect
	-- upvalues: (copy) v_u_102, (copy) v_u_4, (copy) v_u_6, (copy) v_u_94, (copy) v_u_145, (copy) v_u_52
	local v151 = v_u_102[p_u_149.kind]
	if not p_u_148 and p_u_149.kind == "fighter" then
		p_u_149 = table.clone(p_u_149)
		p_u_149.bagCount = (p_u_146.p.fighterItems or {})[p_u_149.id] or 0
	end
	local function v168(p152) -- name: page
		-- upvalues: (ref) v_u_4, (copy) p_u_146, (copy) p_u_148, (copy) p_u_147, (ref) v_u_6, (ref) v_u_94, (ref) p_u_149, (ref) v_u_145, (copy) p_u_150, (ref) v_u_52
		local v_u_153 = v_u_4.Page(p_u_146, "TRADE DETAILS", 944, 612, p152)
		p_u_146.modalPage = "trade_details"
		local v154 = p_u_148 == p_u_147.side
		local v155 = p_u_148 and (v154 and "YOUR OFFER" or "THEIR OFFER") or "ITEM PREVIEW"
		v_u_4.Text(v_u_153, "OfferOwner", v155, 24, 49, 283, 50, 21, v154 and v_u_6.cyan or v_u_6.gold, v_u_94)
		if p_u_148 and not v154 then
			local v156 = v_u_4.Text
			local v157 = "OfferPartner"
			local v158 = p_u_147
			local v159 = string.upper(v158.other)
			local v160 = "  @"
			local v161 = v158.otherUsername
			if not v161 then
				local v162 = v158.otherUserId
				v161 = tostring(v162)
			end
			v156(v_u_153, v157, v159 .. v160 .. v161, 314, 49, 375, 50, 17, v_u_6.silver, v_u_94).AutoLocalize = false
		end
		if not v154 or p_u_147.locked and p_u_147.locked[p_u_148] then
			if p_u_148 then
				v_u_4.Text(v_u_153, "OfferStatus", p_u_147.confirmed[p_u_148] and "CONFIRMED" or (p_u_147.locked and p_u_147.locked[p_u_148] and "LOCKED" or "EDITING"), 700, 49, 210, 50, 17, v_u_6.muted, v_u_94)
			end
			return v_u_153
		end
		if p_u_149.kind == "fighter" and ((p_u_146.p.fighterItems or {})[p_u_149.id] or 0) > 1 then
			v_u_4.Button(v_u_153, "TradeEditQty", "EDIT QTY", 488, 49, 205, 50, function()
				-- upvalues: (ref) p_u_146, (copy) v_u_153, (ref) v_u_145, (ref) p_u_147, (ref) p_u_149, (ref) p_u_150
				if not p_u_146.busy and v_u_153.Parent then
					v_u_145(p_u_146, p_u_147, p_u_149, p_u_150)
				end
			end, v_u_6.blue, 17)
		end
		v_u_4.Button(v_u_153, "TradeRemove", "REMOVE ITEM", 708, 49, 213, 50, function()
			-- upvalues: (ref) p_u_146, (copy) v_u_153, (ref) p_u_147, (ref) p_u_148, (ref) v_u_52, (ref) p_u_149
			if p_u_146.busy or (not v_u_153.Parent or p_u_146.modalPage ~= "trade_details") then
				return
			else
				local v163 = p_u_146.social
				if v163 then
					v163 = p_u_146.social.trade
				end
				if v163 and (v163.id == p_u_147.id and (v163.version == p_u_147.version and (v163.joined and not (v163.pending or v163.locked and v163.locked[p_u_148])))) then
					local v164 = v_u_52
					local v165 = p_u_146
					local v166 = p_u_147
					local v167 = {
						["remove"] = true,
						["item"] = nil,
						["item"] = {
							["id"] = p_u_149.id,
							["kind"] = p_u_149.kind
						}
					}
					v164(v165, "TradeOffer", v166, v167)
				else
					p_u_146:Trade()
				end
			end
		end, v_u_6.red, 17)
		return v_u_153
	end
	v151.show(p_u_146, p_u_149, v168, p_u_150, p_u_148 and "BACK TO TRADE" or "BACK TO ITEMS")
end
local function v_u_189(p_u_170, p_u_171, p172, p_u_173) -- name: info
	-- upvalues: (copy) v_u_102, (copy) v_u_169, (copy) v_u_4, (copy) v_u_6, (copy) v_u_94, (copy) v_u_3, (copy) v_u_68, (copy) v_u_1, (copy) v_u_18, (copy) v_u_52
	if v_u_102[p_u_173.kind] then
		v_u_169(p_u_170, p_u_171, p172, p_u_173, function()
			-- upvalues: (copy) p_u_170
			p_u_170:Trade()
		end)
	else
		local v174
		if p_u_171.side == p172 then
			local v175 = p_u_171.locked
			if v175 then
				v175 = p_u_171.locked[p172]
			end
			v174 = not v175
		else
			v174 = false
		end
		local v176 = v_u_4.Page(p_u_170, "TRADE DETAILS", 816, 500, function()
			-- upvalues: (copy) p_u_170
			p_u_170:Trade()
		end)
		p_u_170.modalPage = "trade_details"
		local v177 = v_u_4.Text
		local v178 = "OfferOwner"
		local v179
		if p_u_171.side == p172 then
			v179 = "YOUR ITEM"
		else
			local v180 = string.upper(p_u_171.other)
			local v181 = "  @"
			local v182 = p_u_171.otherUsername
			if not v182 then
				local v183 = p_u_171.otherUserId
				v182 = tostring(v183)
			end
			v179 = v180 .. v181 .. v182
		end
		v177(v176, v178, v179, 30, 56, 750, 36, 22, v_u_6.gold, v_u_94)
		v_u_68(v_u_4.Panel(v176, "HeldItem", 32, 111, 221, 218, Color3.fromHex(v_u_3.Rarity[p_u_173.rarity].color)), p_u_173, 15, 14, 190)
		v_u_4.Text(v176, "HeldName", v_u_1.DivineView.offer(p_u_173) .. " x" .. p_u_173.count, 274, 109, 507, 60, 25, v_u_6.silver)
		v_u_4.Text(v176, "HeldDetails", v_u_18(p_u_173), 274, 171, 507, 83, 20, v_u_6.cyan)
		local v184 = p_u_173.kind == "voucher" and "THIS IS AN UNUSED VOUCHER. REDEEM IT IN THE SHOP." or "QUANTITY TO TRANSFER / " .. p_u_173.count
		v_u_4.Text(v176, "HeldAbilities", v184, 274, 258, 507, 94, 18, v_u_6.gold)
		v_u_4.Button(v176, "TradeDetailsBack", "BACK TO TRADE", 30, 388, v174 and 365 or 752, 75, function()
			-- upvalues: (copy) p_u_170
			p_u_170:Trade()
		end, v_u_6.blue, 21)
		if v174 then
			v_u_4.Button(v176, "TradeRemove", "REMOVE ITEM", 408, 388, 374, 75, function()
				-- upvalues: (ref) v_u_52, (copy) p_u_170, (copy) p_u_171, (copy) p_u_173
				local v185 = v_u_52
				local v186 = p_u_170
				local v187 = p_u_171
				local v188 = {
					["remove"] = true,
					["item"] = nil,
					["item"] = {
						["id"] = p_u_173.id,
						["kind"] = p_u_173.kind
					}
				}
				v185(v186, "TradeOffer", v187, v188)
			end, v_u_6.red, 21)
		end
	end
end
local function v_u_210(p_u_190, p191, p_u_192, p_u_193, p194, p195) -- name: section
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_4, (copy) v_u_94, (copy) v_u_189, (copy) v_u_3, (copy) v_u_68
	local v196 = p_u_193 == p_u_192.side
	local v197 = v196 and v_u_6.cyan or v_u_6.gold
	local v198 = v_u_1.Frame(p191, "TradeBand" .. p_u_193, p194, 88, 442, 40, v197:Lerp(v_u_6.bg, 0.78))
	v_u_4.Text(v198, "TradeSide" .. p_u_193, p195, 10, 0, 205, 40, 20, v197)
	v_u_4.Text(v198, "OfferCount", #p_u_192.offers[p_u_193] .. " / 4", 218, 0, 68, 40, 16, v_u_6.silver, v_u_94)
	v_u_4.Text(v198, "TradeReady" .. p_u_193, p_u_192.confirmed[p_u_193] and "CONFIRMED" or (p_u_192.locked and p_u_192.locked[p_u_193] and "LOCKED" or "EDITING"), 286, 0, 146, 40, 17, p_u_192.confirmed[p_u_193] and v_u_6.green or (p_u_192.locked and p_u_192.locked[p_u_193] and v_u_6.gold or v_u_6.muted), Enum.TextXAlignment.Right)
	for v199 = 1, 4 do
		local v_u_200 = p_u_192.offers[p_u_193][v199]
		local v201 = (v199 - 1) / 2
		local v202 = math.floor(v201) * 121 + 135
		local v203 = p194 + (v199 - 1) % 2 * 225
		if v_u_200 then
			local v204, v205 = v_u_4.Button(p191, "Offered_" .. p_u_193 .. "_" .. v199, "", v203, v202, 217, 106, function()
				-- upvalues: (ref) v_u_189, (copy) p_u_190, (copy) p_u_192, (copy) p_u_193, (copy) v_u_200
				v_u_189(p_u_190, p_u_192, p_u_193, v_u_200)
			end, Color3.fromHex(v_u_3.Rarity[v_u_200.rarity].color))
			v204.ZIndex = v205.ZIndex + 18
			v205.BackgroundColor3 = Color3.fromHex(v_u_3.Rarity[v_u_200.rarity].color):Lerp(v_u_6.bg, 0.8)
			v_u_68(v205, v_u_200, 4, 10, 70)
			v_u_4.Text(v205, "TradeItemName", v_u_1.DivineView.offer(v_u_200), 79, 2, 122, v_u_200.kind == "gear" and 38 or 53, 16, v_u_6.silver)
			if v_u_200.kind == "gear" then
				local v206, v207 = v_u_4.GearTier(v_u_200)
				v_u_4.Text(v205, "GearRarity", v206, 79, 41, 122, 22, 15, v207)
				v_u_4.Text(v205, "GearGrade", "GRADE " .. v_u_3.Grade(v_u_200.item.q or 0), 79, 64, 76, 22, 14, v_u_6.silver)
				v_u_4.Text(v205, "GearLevel", "+" .. (v_u_200.item.level or 0), 156, 64, 45, 22, 15, v_u_6.green)
			else
				local v208 = v_u_200.kind == "pet" and (v_u_200.item.shiny and "SHINY " or "") .. (v_u_200.item.stars or 0) .. " STAR" or (v_u_200.kind == "fighter" and v_u_200.rarity == 6 and "DIVINE x" or "x") .. v_u_200.count
				v_u_4.Text(v205, "TradeItemDetails", v208, 79, 57, 122, 30, 16, v_u_6.gold)
			end
		elseif v196 and not (p_u_192.locked and p_u_192.locked[p_u_193]) then
			v_u_4.Button(p191, "TradeEmpty_" .. v199, "+ ADD", v203, v202, 217, 106, function()
				-- upvalues: (copy) p_u_190
				p_u_190.tradeFilter = "all"
				p_u_190.tradeQuery = nil
				p_u_190:TradePicker(1)
			end, v_u_6.line, 21)
		else
			local v209 = v_u_4.Panel(p191, "EmptyOffer_" .. p_u_193 .. "_" .. v199, v203, v202, 217, 106, v_u_6.line)
			v_u_4.Text(v209, "Empty", "EMPTY", 5, 27, 205, 50, 16, v_u_6.muted, v_u_94)
		end
	end
end
local function v_u_222(p_u_211, p_u_212, p213, p_u_214) -- name: tabs
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_1
	local v215 = {
		{ "all", "ALL", v_u_6.blue },
		{ "gear", "GEAR", v_u_6.purple },
		{ "pet", "PETS", v_u_6.green },
		{ "fighter", "FIGHTERS", v_u_6.red },
		{ "stack", "ITEMS", v_u_6.orange },
		{ "voucher", "PASSES", v_u_6.pink or v_u_6.red }
	}
	local v_u_216 = {}
	for v217, v218 in ipairs(v215) do
		local v_u_219 = v218[1]
		v_u_216[v_u_219] = {
			["button"] = v_u_4.Button(p_u_212, "TradeTab_" .. v_u_219, v218[2], 25 + 152 * (v217 - 1), p213, 145, 57, function()
				-- upvalues: (copy) p_u_212, (copy) p_u_211, (copy) v_u_219
				if p_u_212.Parent and p_u_211.modalPage == "trade_picker" then
					if p_u_211.tradeFilter ~= v_u_219 then
						p_u_211.tradeQuery = nil
					end
					p_u_211.tradeFilter = v_u_219
					p_u_211:TradePicker(1)
				end
			end, v_u_219 == p_u_214 and v_u_6.gold or v218[3], 19),
			["tone"] = v218[3]
		}
	end
	return function(p220)
		-- upvalues: (ref) p_u_214, (copy) v_u_216, (ref) v_u_1, (ref) v_u_6
		if p220 ~= p_u_214 then
			local v221 = v_u_216[p_u_214]
			if v221 then
				v_u_1.PaintButton(v221.button, v221.tone)
			end
			p_u_214 = p220
			if v_u_216[p_u_214] then
				v_u_1.PaintButton(v_u_216[p_u_214].button, v_u_6.gold)
			end
		end
	end
end
local function v_u_230(p_u_223, p224, p225, p226) -- name: permissionLine
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_94
	local v227 = p225.permission == "denied" and "ROBLOX LIMITS PAID ITEMS / WORLD BOSS BAGS ONLY" or (p225.permission == "checking" and "CHECKING ROBLOX PERMISSION / WORLD BOSS BAGS ONLY" or (p225.permission == "retry" and "CHECK FAILED / WORLD BOSS BAGS ONLY" or "BOTH NEED PAID ITEM PERMISSION / WORLD BOSS BAGS ONLY"))
	local v228
	if p225.permission == nil then
		v228 = false
	else
		v228 = p225.permission ~= "checking"
	end
	v_u_4.Text(p224, "TradeAccessHint", v227, 23, p226, v228 and 701 or 914, 40, 16, v_u_6.gold, v_u_94)
	if v228 then
		v_u_4.Button(p224, "RetryTradePermission", "CHECK AGAIN", 734, p226, 200, 40, function()
			-- upvalues: (copy) p_u_223
			if p_u_223.busy then
				p_u_223:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
				return
			elseif os.clock() < (p_u_223.tradeCheckAt or 0) then
				p_u_223:Toast("PLEASE WAIT A MOMENT", true)
			else
				p_u_223.tradeCheckAt = os.clock() + 15
				p_u_223:Request("Sync", {
					["tradeCheck"] = true
				}, function()
					-- upvalues: (ref) p_u_223
					local v229 = p_u_223.social
					if v229 then
						v229 = p_u_223.social.trade
					end
					if v229 and v229.permission == "denied" then
						p_u_223:Toast("ROBLOX DOES NOT ALLOW PAID ITEM TRADING FOR THIS ACCOUNT", true)
					end
				end)
			end
		end, v_u_6.blue, 15)
	end
end
function v7.Attach(p231) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_40, (copy) v_u_72, (copy) v_u_93, (copy) v_u_6, (copy) v_u_4, (copy) v_u_1, (copy) v_u_94, (copy) v_u_230, (copy) v_u_15, (copy) v_u_52, (copy) v_u_210, (copy) v_u_68, (copy) v_u_18, (copy) v_u_5, (copy) v_u_222, (copy) v_u_22, (copy) v_u_101, (copy) v_u_145, (copy) v_u_102, (copy) v_u_169
	function p231.TradeSealed(p232, p233) -- name: TradeSealed
		-- upvalues: (ref) v_u_3
		local v234 = p232.social
		if v234 then
			v234 = p232.social.trade
		end
		if v_u_3.SealedHunter(p233) and ((p232.p.fighterItems or {})[p233] or 0) >= 1 then
			p232.tradeFilter = "fighter"
			p232.tradeQuery = nil
			if v234 and (v234.joined and (v234.allowed and not (v234.pending or v234.locked and v234.locked[v234.side]))) then
				p232:TradePicker(1)
			else
				p232:Trade()
			end
		else
			p232:Toast("SEALED HUNTER REQUIRED", true)
			return
		end
	end
	function p231.InviteTrade(p_u_235, p_u_236) -- name: InviteTrade
		-- upvalues: (ref) v_u_3, (ref) v_u_40
		if p_u_235.p.level < v_u_3.TradeLevel or p_u_236.level and p_u_236.level < v_u_3.TradeLevel then
			p_u_235:Toast("BOTH PLAYERS NEED LV " .. v_u_3.TradeLevel, true)
			return
		else
			local v237 = p_u_235.social
			if v237 then
				v237 = p_u_235.social.trade
			end
			if v237 and (v237.id or v237.pending) then
				p_u_235:Trade()
			else
				local v_u_238 = p_u_235.overlay
				local v_u_239 = p_u_235.modalPage
				local v_u_240 = p_u_235.tradeViewRevision
				local function v_u_242()
					-- upvalues: (copy) p_u_235, (copy) v_u_238, (copy) v_u_239, (copy) v_u_240
					local v241
					if p_u_235.overlay == v_u_238 and p_u_235.modalPage == v_u_239 then
						v241 = p_u_235.tradeViewRevision == v_u_240
					else
						v241 = false
					end
					return v241
				end
				v_u_40(p_u_235, "TradeInvite", {
					["userId"] = p_u_236.id
				}, function()
					-- upvalues: (copy) p_u_235, (copy) v_u_242, (copy) p_u_236
					local v243 = p_u_235.social
					if v243 then
						v243 = p_u_235.social.trade
					end
					if v_u_242() and (v243 and (v243.id and v243.otherUserId == p_u_236.id)) then
						p_u_235:Trade()
					end
				end)
			end
		end
	end
	local v_u_244 = p231.Apply
	function p231.Apply(p245, p246) -- name: Apply
		-- upvalues: (copy) v_u_244
		local v247 = p245.previewState
		local v248 = p245.social
		if v248 then
			v248 = p245.social.trade
		end
		local v249 = p246 and p246.social
		if v249 then
			v249 = p246.social.trade
		end
		if v248 and (v248.serial and (p246 and (p246.social and (not v249 or (v249.serial or 0) < v248.serial)))) then
			p246.social.trade = v248
		end
		v_u_244(p245, p246)
		if not v247 then
			if p246 and p246.profile then
				if p245.modalPage == "trade_picker" and p245.refreshTradePicker then
					p245.refreshTradePicker(p246.summonOnly)
				end
				if p245.modalPage == "trade_details" and p245.refreshSecretQuantity then
					p245.refreshSecretQuantity()
				end
			end
			if p246 and (p246.social and p246.social.trade) then
				p245:ObserveTrade(p246.social.trade)
			end
		end
	end
	function p231.ApplyTradePatch(p250, p251) -- name: ApplyTradePatch
		if p250.previewState or not (p250.p and p251) then
			return
		else
			local v252 = p250.social
			if not v252 then
				v252 = {
					["players"] = {},
					["guilds"] = {}
				}
			end
			p250.social = v252
			local v253 = p250.social.trade
			if not v253 or (not v253.serial or (p251.serial or 0) > v253.serial) then
				p250.social.trade = p251
				require(script.Parent.LootNotices).Sync(p250, p250.social)
				p250:ObserveTrade(p251)
			end
		end
	end
	function p231.ObserveTrade(p254, p255) -- name: ObserveTrade
		-- upvalues: (ref) v_u_3, (ref) v_u_72, (ref) v_u_93, (ref) v_u_6
		local v256 = p255.id and (not p255.joined and (p255.side == 2 and not p255.pending) and ((p255.allowed or p255.roomAccess) and p255.expires))
		if v256 then
			v256 = p255.expires > v_u_3.SummonNow()
		end
		if not v256 then
			if p254.tradeInvite then
				p254.tradeInvite:Destroy()
				p254.tradeInvite = nil
			end
			p254.notifiedTrade = nil
		end
		if v256 and p254.notifiedTrade ~= p255.id then
			p254.notifiedTrade = p255.id
			v_u_72(p254)
			if p254.modalPage ~= "trade" then
				v_u_93(p254, p255)
			end
		end
		if p255.notice and p254.tradeNoticeId ~= p255.notice.id then
			p254.tradeNoticeId = p255.notice.id
			p254:Toast(p255.notice.message)
		end
		local v257 = table.concat
		local v258 = {}
		local v259 = p255.id or "-"
		local v260 = p255.version
		local v261 = tostring(v260)
		local v262 = p255.joined
		local v263 = tostring(v262)
		local v264 = p255.locked
		if v264 then
			v264 = p255.locked[1]
		end
		local v265 = tostring(v264)
		local v266 = p255.locked
		if v266 then
			v266 = p255.locked[2]
		end
		local v267 = tostring(v266)
		local v268 = p255.confirmed
		if v268 then
			v268 = p255.confirmed[1]
		end
		local v269 = tostring(v268)
		local v270 = p255.confirmed
		if v270 then
			v270 = p255.confirmed[2]
		end
		local v271 = tostring(v270)
		local v272 = p255.pending
		local v273 = tostring(v272)
		local v274 = p255.allowed
		local v275 = tostring(v274)
		local v276 = p255.roomAccess
		local v277 = tostring(v276)
		local v278 = p255.permission or "-"
		local v279
		if p255.id then
			v279 = ""
		else
			local v280 = p254.p.level
			local v281 = v_u_3.TradeLevel
			local v282 = math.min(v280, v281)
			v279 = tostring(v282)
		end
		__set_list(v258, 1, {v259, v261, v263, v265, v267, v269, v271, v273, v275, v277, v278, v279})
		local v283 = v257(v258, "/")
		if p254.tradeStamp == v283 then
			if not p255.id and (p254.modalPage == "trade" and p254.refreshTradePlayers) then
				p254.refreshTradePlayers(p254.social.players or {})
				return
			end
		else
			p254.tradeStamp = v283
			if p254.modalPage == "trade_details" and (p254.refreshSecretQuantity and p254.refreshSecretQuantity()) then
				return
			end
			if p254.modalPage == "trade_review" and (p254.overlay and p255.id) then
				local v284
				if p255 then
					v284 = p255.roomAccess == true and true or p255.allowed == true
				else
					v284 = p255
				end
				if v284 and (not p255.pending and (p255.joined and (p254.overlay:GetAttribute("TradeReviewRoom") == p255.id and (p254.overlay:GetAttribute("TradeReviewVersion") == p255.version and (p255.locked[1] and (p255.locked[2] and not p255.confirmed[p255.side])))))) then
					return
				end
			end
			if p254.modalPage == "trade_picker" and (p255.id and (p255.joined and (p255.allowed and (not p255.pending and (p255.id == p254.tradePickerId and not (p255.locked and p255.locked[p255.side])))))) then
				local v285 = p254.tradeHeader
				if v285 and (v285.emptyBag and (p254.overlay and (v285.root:IsDescendantOf(p254.overlay) and (#p255.offers[p255.side] == 0 and #p255.offers[3 - p255.side] > 0)))) then
					p254:Trade()
				else
					local v286 = p254.overlay
					if v286 then
						v286 = p254.overlay:FindFirstChild("TradeRules", true)
					end
					if v286 then
						v286.Text = "OFFER UPDATED / REVIEW BOTH SIDES BEFORE CONFIRMING"
						v286.TextColor3 = v_u_6.gold
					end
				end
			end
			if p254.modalPage == "trade" or (p254.modalPage == "trade_picker" or (p254.modalPage == "trade_review" or p254.modalPage == "trade_details")) then
				p254:Trade()
			end
		end
	end
	function p231.Trade(p_u_287) -- name: Trade
		-- upvalues: (ref) v_u_72, (ref) v_u_4, (ref) v_u_1, (ref) v_u_6, (ref) v_u_3, (ref) v_u_94, (ref) v_u_230, (ref) v_u_15, (ref) v_u_52, (ref) v_u_210, (ref) v_u_68, (ref) v_u_18
		p_u_287.tradeViewRevision = (p_u_287.tradeViewRevision or 0) + 1
		v_u_72(p_u_287)
		if p_u_287.tradeInvite then
			p_u_287.tradeInvite:Destroy()
			p_u_287.tradeInvite = nil
		end
		local v_u_289 = v_u_4.Page(p_u_287, "PLAYER TRADE", 960, 610, function()
			-- upvalues: (copy) p_u_287
			local v288 = p_u_287.raid
			if v288 then
				v288 = p_u_287.raid.party
			end
			if v288 and (v288.phase == "lobby" or v288.phase == "result") then
				p_u_287:RaidParty()
			else
				p_u_287:More()
			end
		end)
		p_u_287.modalPage = "trade"
		local v_u_290 = p_u_287.social and (p_u_287.social.trade or {}) or {}
		if p_u_287.tradePickerId ~= v_u_290.id then
			p_u_287.tradeQuery = nil
			p_u_287.tradePickerId = nil
		end
		if v_u_290.pending then
			local v291 = v_u_1.Frame(v_u_289, "Availability", 29, 68, 902, 467, v_u_6.bg)
			v_u_4.EnterArt(v_u_1.Icon(v291, v_u_3.Assets.Icons, 2, 371, 38, 160), 0, 10)
			v_u_4.Text(v291, "TradeSaving", "DELIVERING ITEMS / YOUR SAVED TRADE WILL RESUME IF YOU REJOIN", 40, 210, 822, 105, 24, v_u_6.gold, v_u_94)
			v_u_4.Button(v291, "TradeBack", "BACK TO MORE", 205, 351, 492, 74, function()
				-- upvalues: (copy) p_u_287
				p_u_287:More()
			end, v_u_6.blue, 22)
			return
		elseif v_u_290.id or p_u_287.p.level >= v_u_3.TradeLevel then
			if v_u_290.id then
				if v_u_290.joined then
					local v292 = v_u_4.Text
					local v293 = v_u_289
					local v294 = "TradeHeader"
					local v295 = string.upper(v_u_290.other)
					local v296 = "  @"
					local v297 = v_u_290.otherUsername
					if not v297 then
						local v298 = v_u_290.otherUserId
						v297 = tostring(v298)
					end
					v292(v293, v294, v295 .. v296 .. v297, 25, 47, 910, 36, 20, v_u_6.silver, v_u_94).AutoLocalize = false
					if v_u_290.allowed then
						v_u_4.Text(v_u_289, "TradeHint", "TAP EITHER OFFER FOR DETAILS / EDITS RESET BOTH LOCKS", 24, 559, 912, 33, 17, v_u_6.muted, Enum.TextXAlignment.Center)
					else
						v_u_230(p_u_287, v_u_289, v_u_290, 554)
					end
					v_u_210(p_u_287, v_u_289, v_u_290, v_u_290.side, 25, "YOUR OFFER")
					v_u_210(p_u_287, v_u_289, v_u_290, 3 - v_u_290.side, 492, "THEIR OFFER")
					local v_u_299 = v_u_290.offers[v_u_290.side]
					local v300 = v_u_290.offers[3 - v_u_290.side]
					local v301 = v_u_290.locked or {}
					local v302 = v301[v_u_290.side]
					local v303
					if v302 then
						v303 = v301[3 - v_u_290.side]
					else
						v303 = v302
					end
					local v304
					if v303 then
						v304 = not v_u_290.confirmed[v_u_290.side]
					else
						v304 = v303
					end
					local v305 = (v302 or #v_u_299 ~= 0) and (v303 and "2 / 2   CHECK BOTH OFFERS AND CONFIRM" or (v302 and "WAITING FOR THEIR LOCK" or "1 / 2   REVIEW ITEMS AND LOCK YOUR OFFER")) or (#v300 > 0 and "RECEIVING A GIFT / LOCK WITHOUT ADDING ITEMS" or "YOU CAN RECEIVE A GIFT WITHOUT OFFERING AN ITEM")
					local v306 = v_u_1.Frame(v_u_289, "TradePhase", 25, 384, 910, 58, v303 and Color3.fromHex("113d35") or Color3.fromHex("132941"))
					v_u_4.Text(v306, "TradeInstructions", v305, 10, 0, 890, 58, 20, v303 and v_u_6.green or v_u_6.cyan, v_u_94)
					local v307 = not v302
					if v307 then
						v307 = #v_u_299 < 4
					end
					v_u_4.Button(v_u_289, "TradeAdd", v302 and "UNLOCK TO EDIT" or (v307 and "ADD ITEM" or "OFFER FULL"), 26, 461, 270, 84, v302 and function()
						-- upvalues: (ref) v_u_52, (copy) p_u_287, (copy) v_u_290
						v_u_52(p_u_287, "TradeUnlock", v_u_290)
					end or (v307 and (function()
						-- upvalues: (copy) p_u_287
						p_u_287.tradeFilter = "all"
						p_u_287.tradeQuery = nil
						p_u_287:TradePicker(1)
					end or nil) or nil), v302 and v_u_6.orange or (v307 and v_u_6.blue or v_u_6.line), 21)
					local v_u_308
					if #v_u_299 > 0 then
						v_u_308 = #v300 == 0
					else
						v_u_308 = false
					end
					local v_u_309 = false
					local v_u_310 = false
					for _, v311 in ipairs(v_u_299) do
						if v311.kind == "voucher" then
							v_u_310 = true
						else
							if v311.kind ~= "fighter" then
								continue
							end
							v_u_309 = true
						end
					end
					local v312 = v_u_308 and "REVIEW GIFT" or (#v_u_299 == 0 and "ACCEPT GIFT" or (v_u_309 and "REVIEW HUNTER" or (v_u_310 and "REVIEW VOUCHER" or "CONFIRM TRADE")))
					local function v325() -- name: confirm
						-- upvalues: (copy) v_u_308, (ref) v_u_310, (ref) v_u_309, (ref) v_u_52, (copy) p_u_287, (copy) v_u_290, (ref) v_u_4, (ref) v_u_6, (copy) v_u_299, (ref) v_u_68, (ref) v_u_1, (ref) v_u_18
						if v_u_308 or (v_u_310 or v_u_309) then
							local v_u_313 = v_u_4.Page(p_u_287, v_u_308 and "SEND GIFT?" or (v_u_309 and "TRADE HUNTER?" or "TRADE VOUCHER?"), 920, 572, function()
								-- upvalues: (ref) p_u_287
								p_u_287:Trade()
							end)
							p_u_287.modalPage = "trade_review"
							p_u_287.overlay:SetAttribute("TradeReviewRoom", v_u_290.id)
							p_u_287.overlay:SetAttribute("TradeReviewVersion", v_u_290.version)
							local v314 = v_u_4.Text
							local v315 = "Recipient"
							local v316 = v_u_290
							local v317 = string.upper(v316.other)
							local v318 = "  @"
							local v319 = v316.otherUsername
							if not v319 then
								local v320 = v316.otherUserId
								v319 = tostring(v320)
							end
							v314(v_u_313, v315, v317 .. v318 .. v319, 24, 58, 872, 38, 22, v_u_6.gold, Enum.TextXAlignment.Center)
							v_u_4.Text(v_u_313, "ReviewWarning", v_u_308 and "YOU RECEIVE NOTHING IN RETURN" or (v_u_309 and "YOUR SEALED HUNTER WILL LEAVE YOUR BAG" or "YOUR UNUSED PASS VOUCHER WILL LEAVE YOUR BAG"), 26, 98, 868, 40, 20, v_u_6.red, Enum.TextXAlignment.Center)
							for v321, v322 in ipairs(v_u_299) do
								local v323 = 148 + (v321 - 1) * 75
								v_u_68(v_u_313, v322, 36, v323, 57)
								if v322.kind == "gear" then
									v_u_4.GearTags(v_u_313, v322, 470, v323, 405, 28, 17)
								end
								v_u_4.Text(v_u_313, "ReviewGive" .. v321, "GIVE  " .. v_u_1.DivineView.offer(v322) .. " x" .. v322.count, 114, v323, v322.kind == "gear" and 350 or 770, 28, 19, v_u_6.silver)
								v_u_4.Text(v_u_313, "ReviewInfo" .. v321, v322.kind == "gear" and v_u_4.OfferStats(v322) or v_u_18(v322), 114, v323 + 29, 770, 26, 16, v_u_6.cyan)
							end
							v_u_4.Button(v_u_313, "ReviewBack", "GO BACK", 24, 467, 393, 74, function()
								-- upvalues: (ref) p_u_287
								p_u_287:Trade()
							end, v_u_6.blue, 21)
							v_u_4.Button(v_u_313, "ReviewAccept", v_u_308 and "CONFIRM GIFT" or (v_u_309 and "CONFIRM TRADE" or "CONFIRM VOUCHER"), 431, 467, 465, 74, function()
								-- upvalues: (ref) p_u_287, (copy) v_u_313, (ref) v_u_290, (ref) v_u_52, (ref) v_u_308, (ref) v_u_310, (ref) v_u_309
								local v324 = p_u_287.social
								if v324 then
									v324 = p_u_287.social.trade
								end
								if p_u_287.modalPage == "trade_review" and (p_u_287.overlay and v_u_313:IsDescendantOf(p_u_287.overlay)) then
									if v324 and (v324.id == v_u_290.id and (v324.version == v_u_290.version and (v324.locked[1] and (v324.locked[2] and not v324.confirmed[v324.side])))) then
										v_u_52(p_u_287, "TradeConfirm", v324, {
											["gift"] = v_u_308,
											["approveVoucher"] = v_u_310,
											["approveFighter"] = v_u_309
										})
									else
										p_u_287:Trade()
									end
								else
									return
								end
							end, v_u_6.orange, 20)
						else
							v_u_52(p_u_287, "TradeConfirm", v_u_290)
						end
					end
					if v302 then
						v_u_4.Button(v_u_289, "TradeConfirm", v304 and v312 and v312 or "WAITING", 315, 461, 350, 84, v304 and v325 and v325 or nil, v304 and v_u_6.green or v_u_6.line, 22)
					else
						local v326 = #v_u_299 + #v300 > 0
						local v327 = v326 and (#v_u_299 == 0 and "LOCK TO RECEIVE" or "LOCK OFFER") or "WAITING"
						v_u_4.Button(v_u_289, "TradeLock", v327, 315, 461, 350, 84, v326 and (function()
							-- upvalues: (ref) v_u_52, (copy) p_u_287, (copy) v_u_290
							v_u_52(p_u_287, "TradeLock", v_u_290)
						end or nil) or nil, v326 and v_u_6.gold or v_u_6.line, 22)
					end
					v_u_4.Button(v_u_289, "TradeCancel", "CANCEL", 685, 461, 250, 84, function()
						-- upvalues: (ref) v_u_52, (copy) p_u_287, (copy) v_u_290
						v_u_52(p_u_287, "TradeCancel", v_u_290)
					end, v_u_6.red, 23)
				else
					v_u_1.Icon(v_u_289, v_u_3.Assets.Icons, 1, 430, 49, 100)
					local v328 = v_u_4.Text
					local v329 = "InviteText"
					local v330 = v_u_290.side == 2 and "TRADE INVITATION FROM " or "WAITING FOR "
					local v331 = string.upper(v_u_290.other)
					local v332 = "  @"
					local v333 = v_u_290.otherUsername
					if not v333 then
						local v334 = v_u_290.otherUserId
						v333 = tostring(v334)
					end
					v328(v_u_289, v329, v330 .. v331 .. v332 .. v333, 35, 166, 888, 122, 30, v_u_6.gold, v_u_94)
					if v_u_290.side == 2 then
						v_u_4.Button(v_u_289, "TradeAccept", "ACCEPT INVITE", 34, 345, 425, 80, function()
							-- upvalues: (ref) v_u_52, (copy) p_u_287, (copy) v_u_290
							v_u_52(p_u_287, "TradeAccept", v_u_290)
						end, v_u_6.green, 25)
					end
					require(script.Parent.LootNotices).Bind(p_u_287, v_u_289:FindFirstChild("TradeAccept"), "tradeInvite", 22, -12, 10)
					v_u_4.Button(v_u_289, "TradeCancel", "CANCEL", v_u_290.side == 2 and 500 or 267, 345, 425, 80, function()
						-- upvalues: (ref) v_u_52, (copy) p_u_287, (copy) v_u_290
						v_u_52(p_u_287, "TradeCancel", v_u_290)
					end, v_u_6.red, 25)
				end
			else
				v_u_4.Text(v_u_289, "TradeHeading", "INVITE A PLAYER IN THIS SERVER", 26, 50, 492, 58, 21, v_u_6.gold)
				local v_u_335 = v_u_1.Input(v_u_289, "SEARCH PLAYER OR @USERNAME", 525, 50, 405, 54)
				v_u_335.Name = "TradePlayerSearch"
				v_u_335.Text = p_u_287.tradePlayerQuery or ""
				local v_u_336 = p_u_287.social and (p_u_287.social.players or {}) or {}
				if v_u_290.allowed then
					v_u_4.Text(v_u_289, "TradeSealHint", "LV " .. v_u_3.TradeLevel .. "+ / SEALED SECRET & DIVINE / LEGENDARY+ OR EARNED RIFT GEAR", 28, 113, 906, 36, 16, v_u_6.cyan, v_u_94)
				else
					v_u_230(p_u_287, v_u_289, v_u_290.permission and v_u_290 and v_u_290 or {
						["permission"] = "retry"
					}, 109)
					if not v_u_290.roomAccess and (not p_u_287.busy and os.clock() >= (p_u_287.tradeSyncAt or 0)) then
						p_u_287.tradeSyncAt = os.clock() + 15
						task.defer(function()
							-- upvalues: (copy) p_u_287, (copy) v_u_289
							if p_u_287.modalPage == "trade" and (v_u_289.Parent and not (p_u_287.busy or p_u_287.social and (p_u_287.social.trade and p_u_287.social.trade.id))) then
								p_u_287:Request("Sync", {
									["tradeCheck"] = true
								})
							end
						end)
					end
				end
				local v_u_337 = v_u_1.Scroll(v_u_289, 26, 155, 910, 390, 390)
				v_u_337.Name = "TradePlayerList"
				local function v_u_356(p338) -- name: list
					-- upvalues: (copy) v_u_337, (copy) p_u_287, (copy) v_u_335, (ref) v_u_1, (ref) v_u_336, (ref) v_u_15, (ref) v_u_4, (ref) v_u_6, (ref) v_u_94, (ref) v_u_3
					local v339 = p338 and v_u_337.CanvasPosition.Y or 0
					p_u_287.tradePlayerQuery = v_u_335.Text
					v_u_1.CancelRows(v_u_337)
					require(script.Parent.PageHold).Body(p_u_287, v_u_337)
					local v_u_340 = {}
					for _, v341 in ipairs(v_u_336) do
						if not v_u_15(string.lower(v341.name .. " @" .. v341.username), v_u_335.Text) then
							continue
						end
						table.insert(v_u_340, v341)
					end
					local v342 = #v_u_340
					if v342 == 0 then
						v_u_4.Text(v_u_337, "Empty", #v_u_336 == 0 and "NO OTHER HUNTERS IN THIS SERVER" or "NO PLAYERS FOUND", 20, 84, 850, 66, 23, v_u_6.muted, v_u_94)
						if #v_u_336 == 0 then
							v_u_4.Button(v_u_337, "ViewTradeBag", "INVENTORY", 198, 210, 474, 72, function()
								-- upvalues: (ref) p_u_287
								p_u_287:Inventory()
							end, v_u_6.green, 22)
						else
							v_u_4.Button(v_u_337, "ClearPlayerSearch", "CLEAR SEARCH", 198, 210, 474, 72, function()
								-- upvalues: (ref) v_u_335
								v_u_335.Text = ""
							end, v_u_6.blue, 22)
						end
					end
					local v343 = v_u_337
					local v344 = UDim2.fromOffset
					local v345 = v342 * 80
					v343.CanvasSize = v344(0, (math.max(390, v345)))
					local v346 = v_u_337
					local v347 = Vector2.new
					local v348 = v342 * 80 - 390
					local v349 = math.max(0, v348)
					v346.CanvasPosition = v347(0, (math.clamp(v339, 0, v349)))
					if v342 > 0 then
						local v_u_350 = {}
						v_u_1.MountRows(v_u_337, v342, 1, 80, function(p351)
							-- upvalues: (copy) v_u_340, (ref) v_u_3, (ref) v_u_4, (ref) v_u_337, (ref) p_u_287, (ref) v_u_6, (copy) v_u_350, (ref) v_u_94
							local v_u_352 = v_u_340[p351]
							local v353 = (v_u_352.level or 0) < v_u_3.TradeLevel
							local _, v354 = v_u_4.Button(v_u_337, "TradeInvite_" .. v_u_352.id, "", 5, (p351 - 1) * 80, 884, 72, function()
								-- upvalues: (ref) p_u_287, (copy) v_u_352
								p_u_287:InviteTrade(v_u_352)
							end, v353 and v_u_6.line or v_u_6.blue, 20)
							v_u_350[p351] = v354.Parent.Parent.Parent
							v_u_4.Text(v354, "PlayerName", v_u_352.name .. "  @" .. v_u_352.username, 18, 4, 493, 52, 20, v_u_6.silver).AutoLocalize = false
							v_u_4.Text(v354, "PlayerLevel", "LV " .. (v_u_352.level or "?"), 517, 4, 124, 52, 18, v_u_6.cyan, v_u_94)
							v_u_4.Text(v354, "InviteAction", v353 and "LOCKED" or "INVITE", 655, 4, 202, 52, 20, v353 and v_u_6.muted or v_u_6.green, v_u_94)
						end, false, function(p355)
							-- upvalues: (copy) v_u_350
							if v_u_350[p355] then
								v_u_350[p355]:Destroy()
								v_u_350[p355] = nil
							end
						end)
					end
				end
				local function v_u_362(p357) -- name: refresh
					-- upvalues: (copy) v_u_337, (copy) v_u_335, (ref) v_u_336, (copy) v_u_356
					if v_u_337.Parent and v_u_335.Parent then
						if #p357 == #v_u_336 then
							local v358 = true
							for v359, v360 in ipairs(p357) do
								local v361 = v_u_336[v359]
								if v360.id == v361.id and (v360.level == v361.level and (v360.name == v361.name and v360.username == v361.username)) then
									continue
								end
								v358 = false
							end
							if v358 then
								return
							end
						end
						v_u_336 = p357
						v_u_356(true)
					end
				end
				p_u_287.refreshTradePlayers = v_u_362
				v_u_335.Destroying:Connect(function()
					-- upvalues: (copy) p_u_287, (copy) v_u_362
					if p_u_287.refreshTradePlayers == v_u_362 then
						p_u_287.refreshTradePlayers = nil
					end
				end)
				v_u_335:GetPropertyChangedSignal("Text"):Connect(function()
					-- upvalues: (copy) v_u_356
					v_u_356(false)
				end)
				v_u_356(false)
				return
			end
		else
			v_u_1.Icon(v_u_289, v_u_3.Assets.Icons, 1, 428, 55, 104)
			v_u_4.Text(v_u_289, "TradeLevel", "TRADING UNLOCKS AT PLAYER LV " .. v_u_3.TradeLevel, 24, 160, 912, 68, 28, v_u_6.gold, v_u_94)
			v_u_1.Bar(v_u_289, 180, 296, 600, 22, p_u_287.p.level, v_u_3.TradeLevel, v_u_6.green)
			v_u_4.Button(v_u_289, "TradeModes", "SELECT MODE", 236, 441, 488, 78, function()
				-- upvalues: (copy) p_u_287
				p_u_287:Modes(function()
					-- upvalues: (ref) p_u_287
					p_u_287:Trade()
				end)
			end, v_u_6.green, 23)
			v_u_4.Text(v_u_289, "YourLevel", "YOUR LEVEL  " .. p_u_287.p.level .. " / " .. v_u_3.TradeLevel, 24, 233, 912, 60, 24, v_u_6.cyan, v_u_94)
			v_u_4.Text(v_u_289, "TradeSealHint", "KEEP SECRET AND DIVINE HUNTERS SEALED IN BAG > FIGHTERS TO TRADE THEM LATER", 60, 320, 840, 86, 22, v_u_6.silver, v_u_94)
			return
		end
	end
	function p231.TradePicker(p_u_363, p_u_364, p365) -- name: TradePicker
		-- upvalues: (ref) v_u_1, (ref) v_u_4, (ref) v_u_230, (ref) v_u_5, (ref) v_u_68, (ref) v_u_6, (ref) v_u_94, (ref) v_u_52, (ref) v_u_222, (ref) v_u_22, (ref) v_u_15, (ref) v_u_101, (ref) v_u_145, (ref) v_u_102, (ref) v_u_3, (ref) v_u_18, (ref) v_u_169
		local v_u_366 = p_u_363.social
		if v_u_366 then
			v_u_366 = p_u_363.social.trade
		end
		local v367
		if v_u_366 then
			v367 = v_u_366.roomAccess == true and true or v_u_366.allowed == true
		else
			v367 = v_u_366
		end
		if v367 and (not v_u_366.pending and (v_u_366.joined and not (v_u_366.locked and v_u_366.locked[v_u_366.side]))) then
			local v_u_368 = p_u_363.tradeFilter or "all"
			local v_u_369 = p_u_363.tradeHeader
			local v370 = v_u_366.allowed and (p_u_363.modalPage == "trade_picker" and p_u_363.tradePickerId == v_u_366.id and (v_u_369 and p_u_363.overlay))
			if v370 then
				v370 = v_u_369.root:IsDescendantOf(p_u_363.overlay)
			end
			local v_u_371
			if v370 then
				v_u_371 = v_u_369.root
				v_u_1.HideTooltip()
				if v_u_369.changed then
					v_u_369.changed:Disconnect()
					v_u_369.changed = nil
				end
				v_u_369.content:Destroy()
				v_u_369.paint(v_u_368)
			else
				v_u_371 = v_u_4.Page(p_u_363, "TRADE / ADD ITEM", 960, 620, function()
					-- upvalues: (copy) p_u_363
					p_u_363:Trade()
				end)
				p_u_363.modalPage = "trade_picker"
			end
			p_u_363.tradePickerId = v_u_366.id
			if v_u_366.allowed then
				if not v370 then
					local v372 = v_u_4.Frame(v_u_371, "TradeToolbar", 0, 0, 960, 172)
					local v_u_373 = {
						["root"] = v_u_371,
						["paint"] = v_u_222(p_u_363, v372, 49, v_u_368),
						["search"] = v_u_1.Input(v372, "SEARCH NAME, RARITY OR STAT", 25, 115, 444, 54)
					}
					v_u_373.search.Name = "TradeSearch"
					v_u_373.search.TextSize = 18
					v_u_373.counter = v_u_4.Text(v372, "TradePage", "", 477, 115, 231, 54, 16, v_u_6.gold, v_u_94)
					v_u_373.quantity = v_u_1.Input(v372, "1", 828, 115, 102, 54)
					v_u_373.quantity.Name = "StackQuantity"
					p_u_363.tradeHeader = v_u_373
					v372.Destroying:Once(function()
						-- upvalues: (copy) p_u_363, (ref) v_u_373
						if p_u_363.tradeHeader == v_u_373 then
							p_u_363.tradeHeader = nil
						end
					end)
					v_u_369 = v_u_373
				end
				local v_u_374 = v_u_369.search
				local v_u_375 = v_u_369.counter
				local v_u_376 = v_u_369.quantity
				local v377 = v_u_368 == "stack" and true or v_u_368 == "all"
				v_u_374.Text = p_u_363.tradeQuery or ""
				v_u_376.Text = p365 or "1"
				local v_u_378 = v_u_4.Frame(v_u_371, "TradeCategory", 0, 0, 960, 620)
				v_u_369.content = v_u_378
				v_u_376.Parent.Parent.Parent.Parent.Visible = v377
				if v377 then
					v_u_4.Text(v_u_378, "QuantityLabel", "STACK QTY", 713, 115, 110, 54, 15, v_u_6.cyan, v_u_94)
				elseif v_u_368 == "fighter" then
					v_u_4.Text(v_u_378, "ChooseHunterQty", "SEALED HUNTER QUANTITY", 710, 115, 218, 54, 15, v_u_6.cyan, v_u_94)
				elseif v_u_368 == "gear" then
					v_u_4.Button(v_u_378, "TradeRefreshGear", "REFRESH", 718, 115, 210, 54, function()
						-- upvalues: (copy) p_u_363, (ref) p_u_364
						local v_u_379 = p_u_363.overlay
						p_u_363:Request("Sync", {}, function()
							-- upvalues: (copy) v_u_379, (ref) p_u_363, (ref) p_u_364
							if v_u_379 == p_u_363.overlay then
								p_u_363:TradePicker(p_u_364)
							end
						end)
					end, v_u_6.blue, 18)
				else
					v_u_4.Text(v_u_378, "UniqueItem", "ONE PER ITEM", 710, 115, 218, 54, 15, v_u_6.cyan, v_u_94)
				end
				local v_u_380 = v_u_4.Frame(v_u_378, "TradeMatches", 25, 181, 910, 292)
				local v_u_381 = v_u_4.Frame(v_u_378, "TradePager", 25, 528, 910, 72)
				local v_u_382 = v_u_4.Text(v_u_378, "TradeRules", v_u_368 == "fighter" and "YOUR LEVEL, GRADE, AWAKENING AND GEAR STAY WITH YOU" or "TAP TO OFFER / STACK QTY ONLY APPLIES TO ITEMS", 18, 478, 924, 40, 16, v_u_6.muted, v_u_94)
				if v_u_368 == "gear" then
					v_u_382.Text = "LEGENDARY+ OR EARNED RIFT GEAR / TAP DIMMED ITEMS FOR DETAILS"
				end
				local v_u_383 = {}
				local v_u_384 = {}
				local v385 = v_u_368 == "gear" and true or v_u_368 == "all"
				local v_u_386
				if v385 then
					v_u_386 = v_u_5.WatchTradeGear(p_u_363.p)
				else
					v_u_386 = v385
				end
				local function v_u_394(p387) -- name: collect
					-- upvalues: (copy) v_u_383, (copy) v_u_384, (copy) v_u_368, (ref) v_u_5, (copy) p_u_363
					local v388 = v_u_383
					table.clear(v388)
					local v389 = v_u_384
					table.clear(v389)
					for _, v390 in ipairs(p387) do
						if v_u_368 ~= "all" and v_u_368 ~= v390.kind then
							continue
						end
						local v391 = v_u_383
						table.insert(v391, {
							["q"] = v390
						})
					end
					if v_u_368 == "gear" or v_u_368 == "all" then
						for _, v392 in ipairs(v_u_5.UnavailableGear(p_u_363.p, p387)) do
							local v393 = v_u_384
							table.insert(v393, {
								["q"] = v392
							})
						end
					end
				end
				v_u_394(v_u_5.DirectList(p_u_363.p, v_u_368))
				local v_u_395 = 0
				local function v_u_442(p396) -- name: draw
					-- upvalues: (ref) v_u_378, (ref) v_u_395, (copy) v_u_374, (copy) p_u_363, (copy) v_u_383, (ref) v_u_22, (ref) v_u_15, (copy) v_u_368, (copy) v_u_384, (ref) p_u_364, (copy) v_u_375, (copy) v_u_382, (copy) v_u_380, (copy) v_u_381, (ref) v_u_369, (ref) v_u_6, (ref) v_u_4, (ref) v_u_94, (copy) v_u_366, (ref) v_u_101, (copy) v_u_442, (copy) v_u_376, (ref) v_u_145, (ref) v_u_52, (ref) v_u_102, (ref) v_u_3, (ref) v_u_68, (ref) v_u_1, (ref) v_u_18, (ref) v_u_169
					if v_u_378.Parent then
						v_u_395 = v_u_395 + 1
						local v_u_397 = v_u_395
						local v_u_398 = v_u_374.Text
						p_u_363.tradeQuery = v_u_398
						local v_u_399 = {}
						for _, v400 in ipairs(v_u_383) do
							local v401 = v400.q
							if v401.kind == "fighter" and ((p_u_363.p.fighterItems or {})[v401.id] or 0) < 1 then
								continue
							end
							local v402 = v_u_374.Text
							local v403
							if v402 == "" then
								v403 = true
							else
								v400.words = v400.words or v_u_22(v400.q)
								v403 = v_u_15(v400.words, v402)
							end
							if not v403 then
								continue
							end
							table.insert(v_u_399, v401)
						end
						local v404 = #v_u_399
						if v_u_368 == "gear" or v404 == 0 then
							for _, v405 in ipairs(v_u_384) do
								local v406 = v_u_374.Text
								local v407
								if v406 == "" then
									v407 = true
								else
									v405.words = v405.words or v_u_22(v405.q)
									v407 = v_u_15(v405.words, v406)
								end
								if not v407 then
									continue
								end
								local v408 = v405.q
								table.insert(v_u_399, v408)
							end
						end
						local v409 = #v_u_399 / 6
						local v410 = math.ceil(v409)
						local v411 = math.max(1, v410)
						p_u_364 = math.clamp(p396, 1, v411)
						if v404 < #v_u_399 then
							v_u_375.Text = "TRADEABLE " .. v404 .. " / " .. #v_u_399 .. "   (" .. p_u_364 .. "/" .. v411 .. ")"
							v_u_382.Text = "LEGENDARY+ OR EARNED RIFT GEAR / TAP DIMMED ITEMS FOR DETAILS"
						else
							v_u_375.Text = #v_u_399 .. " ITEMS / " .. p_u_364 .. " OF " .. v411
							if v_u_368 == "all" then
								v_u_382.Text = "TAP A SEALED HUNTER TO SET ITS QUANTITY / STACK QTY IS FOR ITEMS"
							end
						end
						v_u_380:ClearAllChildren()
						v_u_381:ClearAllChildren()
						local v412 = v_u_369
						local v413
						if v_u_368 == "all" and #v_u_383 == 0 then
							v413 = not v_u_374.Text:find("%S")
						else
							v413 = false
						end
						v412.emptyBag = v413
						if v_u_369.emptyBag then
							v_u_382.Text = "YOU CAN RECEIVE A GIFT WITHOUT OFFERING AN ITEM"
							v_u_382.TextColor3 = v_u_6.cyan
						end
						if #v_u_399 == 0 and v_u_374.Text:find("%S") then
							v_u_4.Text(v_u_380, "NoMatch", "NO MATCHES IN THIS CATEGORY", 15, 50, 880, 70, 23, v_u_6.muted, v_u_94)
							v_u_4.Button(v_u_380, "ClearTradeSearch", "CLEAR SEARCH", 255, 143, 400, 68, function()
								-- upvalues: (ref) v_u_374
								v_u_374.Text = ""
							end, v_u_6.blue, 21)
						elseif #v_u_399 == 0 and v_u_368 == "gear" then
							v_u_4.Text(v_u_380, "NoGear", "NO GEAR IN YOUR BAG OR STORAGE", 15, 74, 880, 58, 23, v_u_6.gold, v_u_94)
							v_u_4.Text(v_u_380, "GearRule", "UNEQUIP AND UNLOCK LEGENDARY+ OR EARNED RIFT GEAR", 15, 140, 880, 70, 20, v_u_6.silver, v_u_94)
						elseif #v_u_399 == 0 and v_u_368 == "fighter" then
							v_u_4.Text(v_u_380, "Empty", "NO SEALED HUNTERS IN YOUR BAG", 20, 45, 870, 44, 23, v_u_6.gold, v_u_94)
							v_u_4.Text(v_u_380, "WhereToFind", "SUMMON A SECRET OR DIVINE AND KEEP IT UNOPENED IN BAG > FIGHTERS.", 25, 106, 860, 64, 20, v_u_6.silver, v_u_94)
							v_u_4.Text(v_u_380, "BoundRule", "UNLOCKED HUNTERS AND COPIES IN HUNTERS CANNOT BE TRADED.", 25, 177, 860, 62, 18, v_u_6.cyan, v_u_94)
						elseif v_u_369.emptyBag and #v_u_399 == 0 then
							v_u_4.Text(v_u_380, "Empty", "NO AVAILABLE ITEMS / CHECK YOUR FILTER AND LOCKS", 0, 36, 910, 74, 21, v_u_6.muted, v_u_94)
							v_u_4.Text(v_u_380, "GiftHelp", "YOU CAN RECEIVE A GIFT WITHOUT OFFERING AN ITEM", 10, 124, 890, 85, 22, v_u_6.cyan, v_u_94)
							v_u_382.Text = "VIEW OFFER"
						elseif #v_u_399 == 0 then
							v_u_4.Text(v_u_380, "Empty", "NO AVAILABLE ITEMS / CHECK YOUR FILTER AND LOCKS", 0, 85, 910, 86, 21, v_u_6.muted, v_u_94)
						end
						local v_u_414 = (p_u_364 - 1) * 6 + 1
						local v415 = p_u_364 * 6
						local v416 = #v_u_399
						local v_u_417 = math.min(v415, v416)
						local function v_u_438(p418) -- name: mount
							-- upvalues: (copy) v_u_399, (ref) p_u_363, (ref) v_u_380, (ref) v_u_395, (copy) v_u_397, (ref) v_u_374, (copy) v_u_398, (ref) v_u_366, (ref) v_u_101, (ref) p_u_364, (ref) v_u_442, (ref) v_u_376, (ref) v_u_145, (ref) v_u_52, (ref) v_u_102, (ref) v_u_4, (ref) v_u_6, (ref) v_u_3, (ref) v_u_68, (ref) v_u_1, (ref) v_u_18, (ref) v_u_169
							local v_u_419 = v_u_399[p418]
							local v420 = (p418 - 1) % 6
							local function v426() -- name: add
								-- upvalues: (ref) p_u_363, (ref) v_u_380, (ref) v_u_395, (ref) v_u_397, (ref) v_u_374, (ref) v_u_398, (ref) v_u_366, (copy) v_u_419, (ref) v_u_101, (ref) p_u_364, (ref) v_u_442, (ref) v_u_376, (ref) v_u_145, (ref) v_u_52
								if p_u_363.modalPage == "trade_picker" and (p_u_363.overlay and (v_u_380:IsDescendantOf(p_u_363.overlay) and (v_u_395 == v_u_397 and v_u_374.Text == v_u_398))) then
									if p_u_363.busy then
										p_u_363:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
										return
									else
										local v421 = p_u_363.social.trade
										if v421 and (not v421.pending and (v421.allowed and (v421.joined and (v421.id == v_u_366.id and not (v421.locked and v421.locked[v421.side]))))) then
											if v_u_419.kind == "gear" and (p_u_363.refreshTradePicker and p_u_363.refreshTradePicker()) then
												return
											elseif v_u_419.blocked then
												v_u_101(p_u_363, v_u_419, p_u_364)
												return
											elseif v_u_419.kind == "fighter" and ((p_u_363.p.fighterItems or {})[v_u_419.id] or 0) < 1 then
												p_u_363:Toast("SEALED HUNTER REQUIRED", true)
												v_u_442(p_u_364)
												return
											elseif v_u_419.kind == "fighter" and ((p_u_363.p.fighterItems or {})[v_u_419.id] or 0) > 1 then
												local v_u_422 = p_u_364
												local v_u_423 = v_u_376.Text
												v_u_145(p_u_363, v421, v_u_419, function()
													-- upvalues: (ref) p_u_363, (copy) v_u_422, (copy) v_u_423
													p_u_363:TradePicker(v_u_422, v_u_423)
												end)
											else
												local v424
												if v_u_419.kind == "stack" then
													local v425 = v_u_376.Text
													v424 = tonumber(v425)
													if not v424 or (v424 % 1 ~= 0 or (v424 < 1 or (p_u_363.p[v_u_419.id] or 0) < v424)) then
														p_u_363:Toast("ENTER A QUANTITY YOU OWN", true)
														return
													end
												else
													v424 = 1
												end
												v_u_52(p_u_363, "TradeOffer", v421, {
													["item"] = {
														["kind"] = v_u_419.kind,
														["id"] = v_u_419.id,
														["count"] = v424
													}
												})
											end
										else
											p_u_363:Trade()
											return
										end
									end
								else
									return
								end
							end
							local v427 = v420 % 2 * 461
							local v428 = v420 / 2
							local v429 = math.floor(v428) * 98
							local v430 = v_u_102[v_u_419.kind]
							local v431 = v430 and 315 or 445
							local v432, v_u_433 = v_u_4.Button(v_u_380, (v_u_419.blocked and "TradeBlocked_" or "TradePick_") .. v_u_419.kind .. "_" .. v_u_419.id, "", v427, v429, v431, 90, v426, v_u_419.blocked and v_u_6.line or Color3.fromHex(v_u_3.Rarity[v_u_419.rarity].color), 18)
							v_u_68(v_u_433, v_u_419, 5, 4, 68)
							v432.ZIndex = v_u_433.ZIndex + 20
							if v_u_419.kind == "gear" then
								v_u_4.Text(v_u_433, "TradePickName", v_u_1.DivineView.offer(v_u_419), 82, 0, 218, 24, 17, v_u_419.blocked and v_u_6.muted or v_u_6.silver)
								v_u_4.GearTags(v_u_433, v_u_419, 82, 25, 218, 23, 15)
								v_u_4.Text(v_u_433, "TradePickDetails", v_u_419.blocked and v_u_419.detail or v_u_4.OfferStats(v_u_419), 82, 49, 218, 26, 15, v_u_419.blocked and v_u_6.gold or v_u_6.cyan)
							else
								v_u_4.Text(v_u_433, "TradePickName", v_u_1.DivineView.offer(v_u_419), 82, 1, v431 - 100, 33, 19, v_u_6.silver)
								v_u_4.Text(v_u_433, "TradePickDetails", v_u_419.kind == "stack" and "OWN " .. p_u_363.p[v_u_419.id] or v_u_419.kind == "fighter" and (p_u_363.p.fighterItems[v_u_419.id] > 1 and "SEALED x" .. p_u_363.p.fighterItems[v_u_419.id] .. " / CHOOSE QTY" or v_u_419.detail) or v_u_18(v_u_419), 82, 35, v431 - 100, 40, 16, v_u_6.cyan)
							end
							if v430 then
								v_u_4.Button(v_u_380, "TradeInspect_" .. v_u_419.kind .. "_" .. v_u_419.id, v430.title, v427 + 321, v429, 124, 90, function()
									-- upvalues: (ref) p_u_363, (ref) v_u_380, (copy) v_u_433, (ref) v_u_366, (ref) p_u_364, (ref) v_u_376, (ref) v_u_169, (copy) v_u_419
									if p_u_363.busy or (not v_u_380.Parent or (not v_u_433.Parent or p_u_363.modalPage ~= "trade_picker")) then
										return
									else
										local v434 = p_u_363.social
										if v434 then
											v434 = p_u_363.social.trade
										end
										if v434 and (v434.joined and (v_u_366.id == v434.id and not (v434.pending or v434.locked and v434.locked[v434.side]))) then
											local v_u_435 = p_u_364
											local v_u_436 = v_u_376.Text
											v_u_169(p_u_363, v434, nil, v_u_419, function()
												-- upvalues: (ref) p_u_363, (ref) v_u_366, (copy) v_u_435, (copy) v_u_436
												local v437 = p_u_363.social
												if v437 then
													v437 = p_u_363.social.trade
												end
												if v437 and (v437.id == v_u_366.id and (v437.allowed and not v437.pending)) then
													p_u_363:TradePicker(v_u_435, v_u_436)
												else
													p_u_363:Trade()
												end
											end)
										else
											p_u_363:Trade()
										end
									end
								end, v_u_6.blue, 16)
							end
						end
						local v439 = v_u_414 + 1
						for v440 = v_u_414, math.min(v439, v_u_417) do
							v_u_438(v440)
						end
						if v_u_414 + 2 <= v_u_417 then
							task.spawn(function()
								-- upvalues: (copy) v_u_414, (copy) v_u_417, (ref) v_u_395, (copy) v_u_397, (ref) p_u_363, (ref) v_u_380, (ref) v_u_374, (copy) v_u_398, (copy) v_u_438
								for v441 = v_u_414 + 2, v_u_417, 2 do
									game:GetService("RunService").Heartbeat:Wait()
									if v_u_395 ~= v_u_397 or (p_u_363.modalPage ~= "trade_picker" or (not p_u_363.overlay or (not v_u_380:IsDescendantOf(p_u_363.overlay) or v_u_374.Text ~= v_u_398))) then
										return
									end
									v_u_438(v441)
									if v441 >= v_u_417 then
										continue
									end
									v_u_438(v441 + 1)
								end
							end)
						end
						v_u_4.Button(v_u_381, "TradePrev", "PREVIOUS", 0, 0, 236, 68, p_u_364 > 1 and function()
							-- upvalues: (ref) v_u_442, (ref) p_u_364
							v_u_442(p_u_364 - 1)
						end or nil, p_u_364 > 1 and v_u_6.blue or v_u_6.line)
						v_u_4.Button(v_u_381, "TradeBack", "VIEW OFFER", 254, 0, 402, 68, function()
							-- upvalues: (ref) p_u_363
							p_u_363:Trade()
						end, v_u_6.gold)
						v_u_4.Button(v_u_381, "TradeNext", "NEXT", 674, 0, 236, 68, p_u_364 < v411 and function()
							-- upvalues: (ref) v_u_442, (ref) p_u_364
							v_u_442(p_u_364 + 1)
						end or nil, p_u_364 < v411 and v_u_6.blue or v_u_6.line)
					end
				end
				local v_u_443 = 0
				v_u_369.changed = v_u_374:GetPropertyChangedSignal("Text"):Connect(function()
					-- upvalues: (ref) v_u_443, (ref) v_u_369, (ref) v_u_378, (copy) v_u_380, (copy) p_u_363, (copy) v_u_366, (copy) v_u_442
					v_u_443 = v_u_443 + 1
					local v_u_444 = v_u_443
					task.delay(0.085, function()
						-- upvalues: (copy) v_u_444, (ref) v_u_443, (ref) v_u_369, (ref) v_u_378, (ref) v_u_380, (ref) p_u_363, (ref) v_u_366, (ref) v_u_442
						if v_u_444 == v_u_443 and (v_u_369.content == v_u_378 and (v_u_378.Parent and (v_u_380.Parent and p_u_363.tradePickerId == v_u_366.id))) then
							v_u_442(1)
						end
					end)
				end)
				if v_u_368 == "fighter" or v385 then
					local v_u_445 = table.clone(p_u_363.p.fighterItems or {})
					local function v_u_463(p446) -- name: refresh
						-- upvalues: (copy) p_u_363, (copy) v_u_380, (copy) v_u_386, (ref) v_u_445, (copy) v_u_394, (ref) v_u_5, (copy) v_u_368, (copy) v_u_442, (ref) p_u_364, (copy) v_u_383, (ref) v_u_22
						if p_u_363.modalPage == "trade_picker" and (p_u_363.overlay and v_u_380:IsDescendantOf(p_u_363.overlay)) then
							local v447 = p_u_363.p.fighterItems or {}
							if v_u_386 and (not p446 and v_u_386(p_u_363.p)) then
								v_u_445 = table.clone(v447)
								v_u_394(v_u_5.DirectList(p_u_363.p, v_u_368))
								v_u_442(p_u_364 or 1)
								return true
							elseif v_u_368 == "gear" then
								return
							else
								local v448 = false
								for v449, v450 in pairs(v_u_445) do
									if v447[v449] == v450 then
										continue
									end
									v448 = true
								end
								if not v448 then
									for v451, v452 in pairs(v447) do
										if v_u_445[v451] == v452 then
											continue
										end
										v448 = true
									end
								end
								if v448 then
									v_u_445 = table.clone(v447)
									for v453 = #v_u_383, 1, -1 do
										if v_u_383[v453].q.kind ~= "fighter" then
											continue
										end
										table.remove(v_u_383, v453)
									end
									local v454 = {}
									for v455 in pairs(v447) do
										local v456 = v_u_5.DirectQuote(p_u_363.p, {
											["kind"] = "fighter",
											["id"] = nil,
											["id"] = v455
										})
										if not v456 then
											continue
										end
										local v457 = {
											["q"] = v456,
											["words"] = v_u_22(v456)
										}
										table.insert(v454, v457)
									end
									table.sort(v454, function(p458, p459)
										return p458.q.name < p459.q.name
									end)
									for v460 = #v454, 1, -1 do
										local v461 = v_u_383
										local v462 = v454[v460]
										table.insert(v461, 1, v462)
									end
									v_u_442(p_u_364 or 1)
								end
							end
						else
							return
						end
					end
					p_u_363.refreshTradePicker = v_u_463
					v_u_380.Destroying:Connect(function()
						-- upvalues: (copy) p_u_363, (copy) v_u_463
						if p_u_363.refreshTradePicker == v_u_463 then
							p_u_363.refreshTradePicker = nil
						end
					end)
				end
				v_u_442(p_u_364 or 1)
			else
				v_u_230(p_u_363, v_u_371, v_u_366, 70)
				local v464 = v_u_5.DirectQuote(p_u_363.p, {
					["kind"] = "stack",
					["id"] = "worldBags"
				})
				if v464 then
					v_u_68(v_u_371, v464, 424, 141, 112)
					v_u_4.Text(v_u_371, "EarnedName", v464.name .. "  x" .. p_u_363.p.worldBags, 36, 269, 888, 50, 23, v_u_6.gold, v_u_94)
					local v_u_465 = v_u_1.Input(v_u_371, "1", 175, 348, 180, 66)
					v_u_465.Name = "StackQuantity"
					v_u_465.Text = "1"
					v_u_4.Button(v_u_371, "TradePick_stack_worldBags", "ADD ITEM", 372, 348, 408, 66, function()
						-- upvalues: (copy) p_u_363, (copy) v_u_366, (ref) v_u_371, (copy) v_u_465, (ref) v_u_52
						local v466 = p_u_363.social
						if v466 then
							v466 = p_u_363.social.trade
						end
						if v466 and (v466.id == v_u_366.id and (v466.version == v_u_366.version and (not p_u_363.busy and v_u_371.Parent))) then
							local v467 = v_u_465.Text
							local v468 = tonumber(v467)
							if v468 and (v468 % 1 == 0 and (v468 >= 1 and (p_u_363.p.worldBags or 0) >= v468)) then
								local v469 = {
									["item"] = {
										["kind"] = "stack",
										["id"] = "worldBags",
										["count"] = nil,
										["count"] = v468
									}
								}
								v_u_52(p_u_363, "TradeOffer", v466, v469)
							else
								p_u_363:Toast("ENTER A QUANTITY YOU OWN", true)
							end
						else
							return
						end
					end, v_u_6.green, 20)
				else
					v_u_4.Text(v_u_371, "NoEarnedBag", "NO WORLD BOSS BAGS", 36, 186, 888, 60, 24, v_u_6.gold, v_u_94)
					v_u_4.Text(v_u_371, "GiftHelp", "YOU CAN RECEIVE A GIFT WITHOUT OFFERING AN ITEM", 36, 270, 888, 90, 21, v_u_6.silver, v_u_94)
				end
				v_u_4.Button(v_u_371, "TradeBack", "VIEW OFFER", 234, 486, 492, 72, function()
					-- upvalues: (copy) p_u_363
					p_u_363:Trade()
				end, v_u_6.blue, 20)
			end
		else
			p_u_363:Trade()
			return
		end
	end
end
return v7
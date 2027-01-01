-- Path : ReplicatedStorage.ManhwaPixel.AuctionMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.MarketItems)
local v_u_5 = require(script.Parent.AuctionBook)
local v_u_6 = require(script.Parent.LootNotices)
local v_u_7 = v_u_2.C
local v_u_8 = {}
local v_u_9 = Enum.TextXAlignment.Center
local function v_u_19(p10, p11, p12, p13, p14) -- name: art
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if p11.kind == "pet" or (p11.id == "egg" or p11.id == "beastEgg") then
		local v15 = p11.kind == "pet" and v_u_1.PetDef(p11.item).r or v_u_1.ItemTier[p11.id]
		local v16
		if v15 == 6 then
			v16 = p10:FindFirstAncestor("Edge")
		else
			v16 = false
		end
		if not v16 or v16:GetAttribute("PaletteRarity") ~= 6 then
			p10 = v_u_2.PetTile(p10, p12, p13, p14, v15)
			p14 = p10.Size.X.Offset
			p12 = 0
			p13 = 0
		end
	elseif p11.kind ~= "gear" then
		p10 = v_u_2.ItemTile(p10, p12, p13, p14, p11.rarity)
		p14 = p10.Size.X.Offset - 4
		p12 = 2
		p13 = 2
	end
	if p11.kind == "gear" then
		v_u_2.GearArt(p10, v_u_1.GearById[p11.item.def], p12, p13, p14, p11.item)
		return
	elseif p11.kind == "fighter" then
		v_u_2.Portrait(p10, p11.id, p12, p13, p14, false, 0.7)
		return
	elseif p11.kind == "pet" then
		local v17 = v_u_1.PetDef(p11.item)
		local v18 = v_u_2.Icon(p10, v_u_1.Assets.Pets, 11 + v17.r, p12, p13, p14)
		v_u_2.PetForms.Apply(v18, v17, p11.item.shiny)
		return
	elseif p11.id == "mythicTokens" then
		v_u_2.Icon(p10, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.mythic, p12, p13, p14)
	else
		v_u_2.Icon(p10, v_u_1.Assets[({
			["egg"] = "PetEgg",
			["beastEgg"] = "BeastEgg",
			["elementKeys"] = "ElementKey"
		})[p11.id]], 0, p12, p13, p14)
	end
end
local function v_u_27(p_u_20, p21, p22) -- name: header
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_6
	p_u_20.auctionBack = p22
	local v23 = v_u_3.Page(p_u_20, "AUCTION HOUSE", 944, 612, function()
		-- upvalues: (copy) p_u_20
		if p_u_20.modalPage == "auction" and p_u_20.auctionBack then
			p_u_20.auctionBack()
		end
	end)
	p_u_20.modalPage = "auction"
	for v24, v_u_25 in ipairs({
		{ "browse", "MARKET" },
		{ "mine", "MY AUCTIONS" },
		{ "mail", "MAIL" },
		{ "sell", "LIST ITEM" },
		{ "rules", "RULES" }
	}) do
		local _, v26 = v_u_3.Button(v23, "AuctionTab_" .. v_u_25[1], v_u_25[2], 22 + (v24 - 1) * 181, 52, 175, 40, function()
			-- upvalues: (copy) p_u_20, (copy) v_u_25
			p_u_20:Auction(v_u_25[1], 1)
		end, p21 == v_u_25[1] and v_u_7.gold or v_u_7.line, 17)
		if v_u_25[1] ~= "mail" then
			continue
		end
		v_u_6.Bind(p_u_20, v26, "auctionMail", 22, -6, 5)
	end
	return v23
end
local function v_u_33(p_u_28, p29, p_u_30, p31, p_u_32) -- name: pageNav
	-- upvalues: (copy) v_u_3, (copy) v_u_7
	if p_u_30 > 1 then
		v_u_3.Button(p29, "AuctionPrevious", "PREV", 22, 548, 124, 42, function()
			-- upvalues: (copy) p_u_28, (copy) p_u_32, (copy) p_u_30
			p_u_28:Auction(p_u_32, p_u_30 - 1)
		end, v_u_7.blue, 17)
	end
	if p31 then
		v_u_3.Button(p29, "AuctionNext", "NEXT", 780, 548, 132, 42, function()
			-- upvalues: (copy) p_u_28, (copy) p_u_32, (copy) p_u_30
			p_u_28:Auction(p_u_32, p_u_30 + 1)
		end, v_u_7.blue, 17)
	end
end
local function v_u_55(p_u_34, p_u_35, p36, p37, p38, p39) -- name: sellerLine
	-- upvalues: (copy) v_u_7, (copy) v_u_3
	local v40 = v_u_7.gold
	v_u_3.Text(p_u_34, "SellerCaption", "SELLER", p37, p38, 79, 37, 18, v40 or v_u_7.silver)
	local v41 = p37 + 86
	local v42 = p39 - 86
	local v43 = v_u_7.cyan
	local v_u_44 = v_u_3.Text(p_u_34, "Seller", "", v41, p38, v42, 37, 19, v43 or v_u_7.silver)
	v_u_44.RichText = false
	local function v_u_49(p45, p46) -- name: render
		-- upvalues: (copy) v_u_44, (copy) p_u_34
		if v_u_44.Parent and p_u_34.Parent then
			local v47 = (type(p45) ~= "string" or not (p45:match("%S") and p45)) and "" or p45
			local v48 = (type(p46) ~= "string" or not (p46:match("%S") and p46)) and "" or p46
			if v48 ~= "" then
				v47 = ((v47 == "" or v47 == v48) and "" or (v47 .. "  " or "")) .. "@" .. v48
			end
			v_u_44.AutoLocalize = v47 == ""
			v_u_44.Text = (v47 == "" or not v47) and "NAME UNAVAILABLE" or v47
		end
	end
	v_u_49(p_u_35.name, p_u_35.username)
	local v50 = p_u_35.seller
	local v51 = tonumber(v50)
	if v51 and (v51 > 0 and (not p_u_35.username or p_u_35.username == "")) then
		local v_u_52 = p36[v51]
		p36[v51] = function(p53, p54)
			-- upvalues: (copy) v_u_52, (copy) p_u_35, (copy) v_u_49
			if v_u_52 then
				v_u_52(p53, p54)
			end
			if p53 or p54 then
				p_u_35.name = p53 or p_u_35.name
				p_u_35.username = p54 or p_u_35.username
				v_u_49(p_u_35.name, p_u_35.username)
			end
		end
	end
end
local v_u_56 = require(script.Parent.TradeMenus)
local v_u_57 = {
	"ALL",
	"GEAR",
	"PETS",
	"ITEMS",
	"CHARACTERS"
}
local v_u_58 = {
	"all",
	"gear",
	"pet",
	"stack",
	"fighter"
}
local v_u_59 = {
	"ENDING SOON",
	"LOWEST PRICE",
	"HIGHEST PRICE",
	"BUY NOW"
}
local v_u_60 = {
	"ANY STAT",
	"ATK",
	"HP",
	"CRIT",
	"SPD",
	"SP",
	"EN",
	"DR",
	"LS",
	"DODGE"
}
local v_u_61 = {
	0,
	1,
	8,
	7,
	2,
	3,
	4,
	5,
	6
}
local function v_u_69(p62) -- name: availableRanks
	-- upvalues: (copy) v_u_61, (copy) v_u_1
	if p62 == "fighter" then
		return { 0, 5, 6 }
	end
	if p62 ~= "pet" and p62 ~= "stack" then
		return v_u_61
	end
	local v63 = {}
	if p62 == "pet" then
		if v_u_1.PetById.eclipse_wyrm then
			v63[6] = true
		end
		for _, v64 in { v_u_1.Pets, v_u_1.BeastPets } do
			for _, v65 in v64 do
				v63[v65.r] = true
			end
		end
	else
		for _, v66 in {
			"egg",
			"beastEgg",
			"elementKeys",
			"mythicTokens"
		} do
			v63[v_u_1.ItemTier[v66]] = true
		end
	end
	local v67 = { 0 }
	for _, v68 in {
		7,
		2,
		3,
		4,
		5,
		6
	} do
		if not v63[v68 == 7 and 1 or v68] then
			continue
		end
		table.insert(v67, v68)
	end
	return v67
end
function v_u_8.Filter(p70, p_u_71) -- name: Filter
	-- upvalues: (copy) v_u_58, (copy) v_u_69, (copy) v_u_1, (copy) v_u_60, (copy) v_u_56
	local v72 = v_u_58[p_u_71.category]
	if v72 ~= "all" and v72 ~= "gear" then
		p_u_71.level = 0
		p_u_71.stat = 1
		if not table.find(v_u_69(v72), p_u_71.rarity) then
			p_u_71.rarity = 0
		end
	end
	local v73 = p_u_71.maxPrice
	local v74 = tonumber(v73)
	local v75 = {}
	for _, v76 in ipairs(p70) do
		if v74 and v74 < (p_u_71.price == 4 and v76.buyout or (v76.winner and v76.price or v76.start)) then
			continue
		end
		local v77 = v76.offer
		if p_u_71.category > 1 and v77.kind ~= v_u_58[p_u_71.category] then
			continue
		end
		if p_u_71.rarity > 0 then
			local v78
			if v77.rarity == 1 then
				if v77.kind == "gear" then
					local v79 = v77.item
					if v79 then
						v79 = v_u_1.GearById[v77.item.def]
					end
					v78 = v79 and v79.green and 8 or (v79 and v79.blue and 7 or 1)
				else
					v78 = 7
				end
			else
				v78 = v77.rarity
			end
			if v78 ~= p_u_71.rarity then
				continue
			end
		end
		if p_u_71.price == 4 and not v76.buyout or (p_u_71.level > 0 and (v77.kind ~= "gear" or v77.item.level < p_u_71.level) or (p_u_71.stat > 1 and (v77.kind ~= "gear" or not v77.item.stats[v_u_60[p_u_71.stat]:lower()]) or p_u_71.query ~= "" and not v_u_56.Matches(v_u_56.SearchTerms(v77) .. " " .. string.lower((v76.name or "") .. " @" .. (v76.username or "")), p_u_71.query))) then
			continue
		end
		table.insert(v75, v76)
	end
	table.sort(v75, function(p80, p81)
		-- upvalues: (copy) p_u_71
		if p_u_71.price > 1 and (p_u_71.price == 4 and p80.buyout or (p80.winner and p80.price or p80.start)) ~= (p_u_71.price == 4 and p81.buyout or (p81.winner and p81.price or p81.start)) then
			if p_u_71.price == 3 then
				return (p_u_71.price == 4 and p80.buyout or (p80.winner and p80.price or p80.start)) > (p_u_71.price == 4 and p81.buyout or (p81.winner and p81.price or p81.start))
			else
				return (p_u_71.price == 4 and p80.buyout or (p80.winner and p80.price or p80.start)) < (p_u_71.price == 4 and p81.buyout or (p81.winner and p81.price or p81.start))
			end
		else
			local v82
			if p80.endsAt < p81.endsAt then
				v82 = true
			elseif p80.endsAt == p81.endsAt then
				v82 = p80.id < p81.id
			else
				v82 = false
			end
			return v82
		end
	end)
	return v75
end
local function v_u_126(p_u_83, p_u_84, p_u_85) -- name: filters
	-- upvalues: (copy) v_u_58, (copy) v_u_69, (copy) v_u_3, (copy) v_u_57, (copy) v_u_126, (copy) v_u_7, (copy) v_u_2, (copy) v_u_9, (copy) v_u_1, (copy) v_u_59, (copy) v_u_60
	local v_u_86 = p_u_83.marketQuery
	local v87 = v_u_58[v_u_86.category]
	if v87 ~= "all" and v87 ~= "gear" then
		v_u_86.level = 0
		v_u_86.stat = 1
		if not table.find(v_u_69(v87), v_u_86.rarity) then
			v_u_86.rarity = 0
		end
	end
	local v_u_88 = v_u_3.Frame(p_u_84, "MarketFilters", 22, 101, 900, 152)
	for v_u_89, v90 in ipairs(v_u_57) do
		local v91 = v_u_86.category == v_u_89
		v_u_3.Button(v_u_88, "MarketCategory_" .. v_u_58[v_u_89], v90, (v_u_89 - 1) * 181, 0, 175, 44, function()
			-- upvalues: (copy) v_u_88, (copy) v_u_86, (copy) v_u_89, (ref) v_u_58, (ref) v_u_69, (ref) v_u_126, (copy) p_u_83, (copy) p_u_84, (copy) p_u_85
			if v_u_88.Parent and v_u_86.category ~= v_u_89 then
				v_u_86.category = v_u_89
				local v92 = v_u_86
				local v93 = v_u_58[v92.category]
				if v93 ~= "all" and v93 ~= "gear" then
					v92.level = 0
					v92.stat = 1
					if not table.find(v_u_69(v93), v92.rarity) then
						v92.rarity = 0
					end
				end
				v_u_88:Destroy()
				v_u_126(p_u_83, p_u_84, p_u_85)
				p_u_85(nil)
			end
		end, v91 and v_u_7.green or v_u_7.line, 18):SetAttribute("Selected", v91)
	end
	local function v103(p94, p95, p96, p97) -- name: field
		-- upvalues: (ref) v_u_2, (copy) v_u_88, (ref) v_u_3, (ref) v_u_7, (ref) v_u_9
		local v_u_98 = v_u_2.Input(v_u_88, "", p95, p96, p97, 46)
		local v_u_99 = v_u_3.Text(v_u_98, "FieldHint", p94, 2, 0, p97 - 18, 36, 17, v_u_7.muted, v_u_9)
		v_u_99.Active = false
		local function v102() -- name: showHint
			-- upvalues: (copy) v_u_99, (copy) v_u_98
			local v100 = v_u_99
			local v101
			if v_u_98.Text == "" then
				v101 = not v_u_98:IsFocused()
			else
				v101 = false
			end
			v100.Visible = v101
		end
		v_u_98.Focused:Connect(v102)
		v_u_98.FocusLost:Connect(v102)
		v_u_98:GetPropertyChangedSignal("Text"):Connect(v102)
		return v_u_98
	end
	local v_u_104 = v103("ITEM OR SELLER", 0, 51, 366)
	v_u_104.Name = "MarketSearch"
	v_u_104.TextSize = 18
	v_u_104.Text = v_u_86.query
	local function v112(p_u_105, p_u_106, p107, p108, p109, p_u_110) -- name: cycle
		-- upvalues: (copy) v_u_86, (ref) v_u_3, (copy) v_u_88, (copy) p_u_85, (ref) v_u_7
		local v_u_111 = nil
		local _ = v_u_3.Button(v_u_88, "Market_" .. p_u_105, p_u_106[v_u_86[p_u_105] + (p_u_110 and 1 or 0)], p107, p108, p109, 46, function()
			-- upvalues: (ref) v_u_86, (copy) p_u_105, (copy) p_u_110, (copy) p_u_106, (ref) v_u_111, (ref) v_u_88, (ref) p_u_85
			v_u_86[p_u_105] = (v_u_86[p_u_105] + (p_u_110 and 1 or 0)) % #p_u_106 + (p_u_110 and 0 or 1)
			v_u_111.Text = p_u_106[v_u_86[p_u_105] + (p_u_110 and 1 or 0)]
			if v_u_88.Parent then
				p_u_85(nil)
			end
		end, v_u_7.blue, 17)
	end
	local v_u_113 = v_u_69(v_u_58[v_u_86.category])
	local v_u_114 = table.find(v_u_113, v_u_86.rarity) or 1
	local v_u_115 = nil
	local v116 = v_u_3.Button
	local v117 = "Market_rarity"
	v_u_86.rarity = v_u_113[v_u_114]
	local v118
	if v_u_86.rarity == 0 then
		v118 = "ANY RARITY"
	elseif v_u_86.rarity == 8 then
		v118 = v_u_1.UncommonTier.name
	elseif v_u_86.rarity == 7 then
		v118 = v_u_1.Rarity[1].name
	else
		v118 = v_u_1.GearRarity[v_u_86.rarity].name
	end
	local _ = v116(v_u_88, v117, v118, 376, 51, 208, 46, function()
		-- upvalues: (ref) v_u_114, (copy) v_u_113, (ref) v_u_115, (copy) v_u_86, (ref) v_u_1, (copy) v_u_88, (copy) p_u_85
		v_u_114 = v_u_114 % #v_u_113 + 1
		local v119 = v_u_115
		v_u_86.rarity = v_u_113[v_u_114]
		local v120
		if v_u_86.rarity == 0 then
			v120 = "ANY RARITY"
		elseif v_u_86.rarity == 8 then
			v120 = v_u_1.UncommonTier.name
		elseif v_u_86.rarity == 7 then
			v120 = v_u_1.Rarity[1].name
		else
			v120 = v_u_1.GearRarity[v_u_86.rarity].name
		end
		v119.Text = v120
		if v_u_88.Parent then
			p_u_85(nil)
		end
	end, v_u_7.blue, 17)
	v112("price", v_u_59, 594, 51, 303)
	if v_u_86.category <= 2 then
		v112("level", {
			"ANY LEVEL",
			"+1 MIN",
			"+2 MIN",
			"+3 MIN",
			"+4 MIN",
			"+5 MIN",
			"+6 MIN",
			"+7 MIN",
			"+8 MIN",
			"+9 MIN",
			"+10 MIN"
		}, 0, 106, 178, true)
		v112("stat", v_u_60, 188, 106, 178)
	else
		local v121 = v_u_58[v_u_86.category] == "fighter" and "SEALED SECRET / DIVINE" or "GEAR FILTERS OFF"
		local v122 = v_u_7.muted
		v_u_3.Text(v_u_88, "NoGearFilters", v121, 0, 106, 366, 46, 15, v122 or v_u_7.silver)
	end
	v_u_3.Button(v_u_88, "MarketReset", "RESET", 594, 106, 142, 46, function()
		-- upvalues: (copy) p_u_83, (copy) v_u_88, (ref) v_u_126, (copy) p_u_84, (copy) p_u_85
		p_u_83.marketQuery = {
			["query"] = "",
			["category"] = 1,
			["rarity"] = 0,
			["price"] = 1,
			["level"] = 0,
			["stat"] = 1
		}
		v_u_88:Destroy()
		v_u_126(p_u_83, p_u_84, p_u_85)
		p_u_85(nil)
	end, v_u_7.line, 17)
	local v_u_123 = v103("MAX GEMS", 376, 106, 208)
	v_u_123.Name = "MarketCap"
	v_u_123.TextSize = 18
	v_u_123.Text = v_u_86.maxPrice or ""
	v_u_123:GetPropertyChangedSignal("Text"):Connect(function()
		-- upvalues: (copy) v_u_88, (copy) v_u_123, (copy) v_u_86, (copy) p_u_85
		if v_u_88.Parent then
			local v124 = v_u_123.Text:gsub("%D", ""):sub(1, 12)
			v_u_86.maxPrice = v124
			if v_u_123.Text ~= v124 then
				v_u_123.Text = v124
			end
			if v_u_88.Parent then
				p_u_85(nil)
			end
		else
			return
		end
	end)
	local v125 = v_u_7.gold
	v_u_3.Text(v_u_88, "Matches", "", 746, 106, 151, 46, 16, v125 or v_u_7.silver)
	v_u_104:GetPropertyChangedSignal("Text"):Connect(function()
		-- upvalues: (copy) v_u_88, (copy) v_u_86, (copy) v_u_104, (copy) p_u_85
		if v_u_88.Parent then
			v_u_86.query = v_u_104.Text
			if not v_u_88.Parent then
				return
			end
			p_u_85(nil)
		end
	end)
end
local v_u_127 = require(script.Parent.OfferPreview)
function v_u_8.Attach(p128, p129) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_9, (copy) v_u_4, (copy) v_u_27, (copy) v_u_5, (copy) v_u_2, (copy) v_u_8, (copy) v_u_1, (copy) v_u_6, (copy) v_u_19, (copy) v_u_127, (copy) v_u_55, (copy) v_u_126, (copy) v_u_33
	local v_u_130 = p129 or require(script.Parent.GuildView).Directory(game:GetService("Players"), game:GetService("UserService"), os.clock)
	function p128.AuctionConfirm(p_u_131, p132, p_u_133, p_u_134, p135, p_u_136) -- name: AuctionConfirm
		-- upvalues: (ref) v_u_3, (ref) v_u_7, (ref) v_u_9
		p_u_131.auctionViewSerial = (p_u_131.auctionViewSerial or 0) + 1
		local v_u_137 = v_u_3.Page(p_u_131, "CONFIRM AUCTION", 710, 390, p_u_134)
		p_u_131.modalPage = "auction_confirm"
		local v138
		if p135 then
			v138 = p135.kind == "gear"
		else
			v138 = p135
		end
		if v138 then
			v_u_3.GearTags(v_u_137, p135, 105, 62, 500, 36, 20)
		elseif p135 and p135.kind == "fighter" then
			v_u_3.Text(v_u_137, "SealedWarning", p135.detail, 32, 44, 646, 38, 19, v_u_7.pink, v_u_9)
		end
		v_u_3.Text(v_u_137, "AuctionTerms", p132, 28, v138 and 105 or 89, 650, v138 and 142 or 132, 25, v_u_7.silver, v_u_9)
		v_u_3.Button(v_u_137, "AuctionGoBack", "CANCEL", 28, 267, 304, 69, p_u_134, v_u_7.line, 22)
		local v_u_139 = p_u_131.auctionViewSerial
		v_u_3.Button(v_u_137, "AuctionAccept", "CONFIRM", 356, 267, 316, 69, function()
			-- upvalues: (copy) v_u_137, (copy) v_u_139, (copy) p_u_131, (copy) p_u_136, (copy) p_u_134, (copy) p_u_133
			local v140
			if v_u_137.Parent and (v_u_139 == p_u_131.auctionViewSerial and p_u_131.modalPage == "auction_confirm") then
				if p_u_136 then
					local v141 = p_u_136
					local v142 = v141.closed
					if not v142 then
						local v143 = v141.endsAt
						local v144 = workspace:GetServerTimeNow()
						v142 = v143 <= math.floor(v144)
					end
					if v142 then
						p_u_134()
						v140 = false
					else
						v140 = true
					end
				else
					v140 = true
				end
			else
				v140 = false
			end
			if v140 then
				p_u_133()
			end
		end, v_u_7.gold, 22)
		if p_u_136 then
			task.spawn(function()
				-- upvalues: (copy) v_u_137, (copy) v_u_139, (copy) p_u_131, (copy) p_u_136, (copy) p_u_134
				while true do
					local v145
					if v_u_137.Parent and (v_u_139 == p_u_131.auctionViewSerial and p_u_131.modalPage == "auction_confirm") then
						if p_u_136 then
							local v146 = p_u_136
							local v147 = v146.closed
							if not v147 then
								local v148 = v146.endsAt
								local v149 = workspace:GetServerTimeNow()
								v147 = v148 <= math.floor(v149)
							end
							if v147 then
								p_u_134()
								v145 = false
							else
								v145 = true
							end
						else
							v145 = true
						end
					else
						v145 = false
					end
					if not v145 then
						return
					end
					task.wait(1)
				end
			end)
		end
	end
	function p128.Auction(p_u_150, p151, p152, p_u_153) -- name: Auction
		-- upvalues: (ref) v_u_4, (ref) v_u_27, (ref) v_u_5, (ref) v_u_3, (ref) v_u_7, (ref) v_u_9, (ref) v_u_2, (ref) v_u_8, (ref) v_u_1, (ref) v_u_6, (ref) v_u_19, (ref) v_u_127, (ref) v_u_55, (ref) v_u_130, (ref) v_u_126, (ref) v_u_33
		local v_u_154 = p151 or "browse"
		local v155, v_u_156
		if p_u_150.modalPage == "inventory" and (v_u_154 == "sell" and (p_u_150.auctionOffer and p_u_150.auctionOffer:sub(1, 8) == "fighter:")) then
			v155 = v_u_4.List(p_u_150.p)
			local v157 = nil
			for v158, v159 in ipairs(v155) do
				if v159.kind ~= "fighter" or "fighter:" .. v159.id ~= p_u_150.auctionOffer then
					continue
				end
				v157 = v158
			end
			if not v157 then
				p_u_150:Toast("BAG CHANGED / CHECK YOUR FIGHTERS", true)
				return
			end
			local v160 = v157 / 6
			v_u_156 = math.ceil(v160)
		else
			v_u_156 = p152 or 1
			v155 = nil
		end
		if p_u_150.modalPage == "auction" or p_u_150.modalPage == "auction_confirm" then
			local v161 = p_u_150.modalPage == "auction" and (p_u_150.auctionTab == "browse" and v_u_154 ~= "browse") and p_u_150.overlay:FindFirstChild("AuctionListings", true)
			if v161 then
				p_u_150.auctionMarketY = v161.CanvasPosition.Y
			end
		else
			local v162
			if p_u_150.modalPage == "inventory" then
				v162 = v_u_154 == "sell"
			else
				v162 = false
			end
			p_u_150.auctionFromInventory = v162
			local v_u_163 = p_u_150.modalPage == "more" and p_u_150.overlay
			if v_u_163 then
				v_u_163 = p_u_150.overlay:FindFirstChild("MoreTiles", true)
			end
			if v_u_163 then
				v_u_163 = v_u_163.CanvasPosition.Y
			end
			p_u_150.auctionMarketPage = 1
			p_u_150.auctionMarketY = 0
			p_u_150.marketQuery = {
				["query"] = "",
				["category"] = 1,
				["rarity"] = 0,
				["price"] = 1,
				["level"] = 0,
				["stat"] = 1
			}
			p_u_150.returnMarket = nil
			p_u_150.marketLoaded = nil
			function p_u_150.auctionExit()
				-- upvalues: (copy) v_u_163, (copy) p_u_150
				if v_u_163 then
					p_u_150:More()
					local v164 = p_u_150.overlay
					if v164 then
						v164 = p_u_150.overlay:FindFirstChild("MoreTiles", true)
					end
					if v164 then
						v164.CanvasPosition = Vector2.new(0, v_u_163)
					end
				else
					p_u_150:Close()
				end
			end
		end
		p_u_150.marketQuery = p_u_150.marketQuery or {
			["query"] = "",
			["category"] = 1,
			["rarity"] = 0,
			["price"] = 1,
			["level"] = 0,
			["stat"] = 1
		}
		p_u_150.auctionTab = v_u_154
		if v_u_154 == "browse" then
			p_u_150.auctionMarketPage = v_u_156
			p_u_150.auctionMarketY = p_u_153 or 0
		end
		p_u_150.auctionViewSerial = (p_u_150.auctionViewSerial or 0) + 1
		local v_u_165 = p_u_150.auctionViewSerial
		local v_u_166 = v_u_27(p_u_150, v_u_154, function()
			-- upvalues: (ref) v_u_156, (copy) p_u_150, (ref) v_u_154
			if v_u_156 > 1 then
				p_u_150:Auction(v_u_154, v_u_156 - 1)
				return
			elseif v_u_154 == "sell" and p_u_150.auctionFromInventory then
				p_u_150:Inventory()
				return
			elseif v_u_154 == "browse" then
				if p_u_150.auctionExit then
					p_u_150.auctionExit()
				else
					p_u_150:Close()
				end
			else
				p_u_150:Auction("browse", p_u_150.auctionMarketPage, p_u_150.auctionMarketY)
				return
			end
		end)
		if p_u_150.p.level < v_u_5.Level then
			v_u_3.Text(v_u_166, "AuctionLocked", "UNLOCKS AT ACCOUNT LEVEL " .. v_u_5.Level, 80, 171, 784, 68, 32, v_u_7.gold, v_u_9)
			v_u_3.Text(v_u_166, "AuctionLevel", "YOUR LEVEL " .. p_u_150.p.level, 120, 251, 704, 55, 23, v_u_7.silver, v_u_9)
			return
		elseif v_u_154 == "rules" then
			local v167 = {
				{ "LIST ITEMS", "Level 50 required. Up to 5 listings at once. Choose 15, 30, 60 or 120 minutes." },
				{ "FEES", "Listing fees are nonrefundable. The seller pays " .. v_u_5.TaxPercent .. "% when an item sells." },
				{ "BIDS", "Bid the opening price, then raise by 10%, 20% or 30%. Up to 10 bid tickets." },
				{ "LAST CALL", "Bidding in the final 15 seconds resets the timer to 15 seconds. Buy Now ends the auction." },
				{ "MAIL", "Collect sold or expired listings in Mail to clear their slots. Bids use separate slots." },
				{ "COOLDOWN", "Each slot rests 15 minutes from sale or expiry. Cancel before the first bid to reuse it now." }
			}
			table.insert(v167, { "FIGHTERS", "SEALED SECRET & DIVINE / BAG > FIGHTERS" })
			for v168, v169 in ipairs(v167) do
				local v170 = 106 + (v168 - 1) * 69
				local v171 = "Rule" .. v168
				local v172 = v169[1]
				local v173 = v_u_7.gold
				v_u_3.Text(v_u_166, v171, v172, 30, v170, 880, 25, 18, v173 or v_u_7.silver)
				local v174 = "RuleText" .. v168
				local v175 = v169[2]
				local v176 = v170 + 25
				local v177 = v_u_7.silver
				v_u_3.Text(v_u_166, v174, v175, 30, v176, 875, 42, 16, v177 or v_u_7.silver)
			end
			return
		elseif v_u_154 == "sell" then
			p_u_150:AuctionSell(v_u_166, v_u_156, v155)
		else
			if v_u_154 == "browse" then
				v_u_3.Button(v_u_166, "MarketSell", "LIST ITEM", 486, 548, 234, 44, function()
					-- upvalues: (copy) p_u_150
					p_u_150:Auction("sell", 1)
				end, v_u_7.green, 18)
			end
			v_u_3.Text(v_u_166, "AuctionLoading", "LOADING AUCTIONS...", 26, 115, 890, 44, 18, v_u_7.silver);
			(function(p178, p179) -- name: fetch
				-- upvalues: (ref) v_u_154, (copy) p_u_150, (ref) v_u_156
				if v_u_154 == "browse" and p_u_150.returnMarket then
					local v180 = p_u_150.returnMarket
					p_u_150.returnMarket = nil
					p178(v180)
				else
					p_u_150:Request(v_u_154 == "browse" and "AuctionBrowse" or "AuctionMine", {
						["page"] = v_u_156
					}, p178, p179)
				end
			end)(function(p_u_181)
				-- upvalues: (copy) p_u_150, (copy) v_u_166, (copy) v_u_165, (ref) v_u_154, (ref) v_u_2, (ref) v_u_8, (ref) v_u_5, (ref) v_u_3, (ref) v_u_1, (ref) v_u_156, (ref) v_u_7, (ref) v_u_6, (ref) v_u_19, (ref) v_u_127, (ref) v_u_55, (ref) v_u_9, (ref) v_u_27, (ref) v_u_130, (ref) v_u_126, (ref) v_u_33, (copy) p_u_153
				if p_u_150.modalPage == "auction" and (v_u_166.Parent and p_u_150.auctionViewSerial == v_u_165) then
					if v_u_154 == "browse" then
						p_u_150.marketLoaded = p_u_181
					end
					v_u_166.AuctionLoading:Destroy()
					local v_u_182 = v_u_154 == "browse"
					local v_u_183 = v_u_2.Scroll(v_u_166, 22, v_u_182 and 260 or 105, 900, v_u_182 and 275 or 430, 0)
					v_u_183.Name = "AuctionListings"
					local v_u_184 = {}
					local v_u_185 = nil
					local v_u_186 = nil
					local v_u_187 = 0
					local function v_u_241(p188, p189) -- name: draw
						-- upvalues: (ref) v_u_187, (ref) p_u_150, (copy) v_u_183, (copy) v_u_184, (copy) v_u_182, (ref) v_u_8, (copy) p_u_181, (ref) v_u_166, (ref) v_u_5, (ref) v_u_154, (ref) v_u_2, (ref) v_u_3, (ref) v_u_1, (ref) v_u_156, (ref) v_u_7, (ref) v_u_6, (ref) v_u_19, (ref) v_u_127, (ref) v_u_55, (ref) v_u_9, (ref) v_u_27, (ref) v_u_130, (ref) v_u_165, (ref) v_u_185, (ref) v_u_186
						v_u_187 = v_u_187 + 1
						require(script.Parent.PageHold).Body(p_u_150, v_u_183)
						local v190 = v_u_184
						table.clear(v190)
						local v191 = v_u_182 and v_u_8.Filter(p_u_181.rows, p_u_150.marketQuery) or p_u_181.rows
						if v_u_182 then
							v_u_166.MarketFilters.Matches.Text = #v191 .. " / " .. #p_u_181.rows .. (p_u_181.more and "  +" or "")
						end
						local v_u_192 = v_u_182 and 136 or 142
						local v_u_193 = {}
						for _, v194 in ipairs(v191 or {}) do
							local v195 = v_u_5.IsMail(v194)
							if v_u_154 == "mail" and not v195 or v_u_154 == "mine" and v195 then
								continue
							end
							table.insert(v_u_193, v194)
						end
						local v196 = #v_u_193
						v_u_183.CanvasSize = UDim2.fromOffset(0, v196 * v_u_192)
						v_u_183.CanvasPosition = Vector2.new(0, p188 or 0)
						v_u_2.MountRows(v_u_183, v196, 1, v_u_192, function(p197)
							-- upvalues: (copy) v_u_193, (copy) v_u_192, (ref) v_u_3, (ref) v_u_1, (ref) v_u_183, (ref) p_u_150, (ref) v_u_154, (ref) v_u_156, (ref) v_u_7, (ref) v_u_6, (ref) v_u_19, (ref) v_u_2, (ref) v_u_127, (ref) v_u_55, (ref) v_u_182, (ref) v_u_184, (ref) v_u_9, (ref) v_u_27, (ref) p_u_181, (ref) v_u_130
							local v_u_198 = v_u_193[p197]
							local v199 = {}
							local v200 = (p197 - 1) * v_u_192
							local v_u_201 = v_u_198.offer
							local v202 = v_u_201.kind == "gear" and select(2, v_u_3.GearTier(v_u_201)) or Color3.fromHex(v_u_1.Rarity[v_u_201.rarity].color)
							local v203, v204 = v_u_3.Button(v_u_183, "AuctionItem_" .. v_u_198.id, "", 5, v200 + 3, 875, 128, function()
								-- upvalues: (ref) p_u_150, (copy) v_u_198, (ref) v_u_154, (ref) v_u_156, (ref) v_u_183
								p_u_150:AuctionDetail(v_u_198, v_u_154, v_u_156, v_u_183.CanvasPosition.Y)
							end, v202, 17)
							v204.BackgroundColor3 = v202:Lerp(v_u_7.bg, 0.92)
							if v_u_154 == "mail" then
								v_u_6.ClaimDot(v204, true)
							end
							v_u_19(v204, v_u_201, 10, 10, 92)
							local v205 = v_u_2.DivineView.offer(v_u_201) .. (v_u_201.count > 1 and (" x" .. v_u_201.count or "") or "")
							local v206 = v_u_7.gold
							v_u_3.Text(v204, "Item", v205, 116, 2, 236, 32, 20, v206 or v_u_7.silver)
							if v_u_201.kind == "gear" then
								v_u_3.GearTags(v204, v_u_201, 353, 3, 271, 30, 16)
							end
							local v207 = v_u_3.OfferStats(v_u_201) or ""
							local v208 = v_u_7.silver
							v_u_3.Text(v204, "ItemStats", v207, 116, 36, 505, 36, 17, v208 or v_u_7.silver)
							local v_u_209 = v_u_127[v_u_201.kind]
							v_u_55(v204, v_u_198, v199, 116, 75, v_u_209 and 325 or 504)
							local v210 = v_u_2.Frame(v204, "PriceWell", 633, 3, 225, 107, v_u_7.bg)
							local v211 = v_u_182
							if v211 then
								v211 = p_u_150.marketQuery.price == 4
							end
							local v212 = (v211 and "BUY NOW " or (v_u_198.winner and "BID " or "START ")) .. v_u_2.Integer(v211 and v_u_198.buyout or (v_u_198.winner and v_u_198.price or v_u_198.start)) .. " GEMS"
							local v213 = v_u_7.cyan
							v_u_3.Text(v210, "Bid", v212, 9, 0, 209, 35, 18, v213 or v_u_7.silver)
							local v214
							if v_u_198.closed then
								v214 = "ENDED"
							else
								local v215 = v_u_198.endsAt
								local v216 = workspace:GetServerTimeNow()
								local v217 = v215 - math.floor(v216)
								if v217 <= 0 then
									v214 = "ENDED"
								else
									local v218 = string.format
									local v219 = v217 / 3600
									local v220 = math.floor(v219)
									local v221 = v217 % 3600 / 60
									v214 = v218("%dh %02dm %02ds", v220, math.floor(v221), v217 % 60)
								end
							end
							local v222 = v_u_7.muted
							local v223 = v_u_3.Text(v210, "Time", v214, 9, 37, 209, 29, 17, v222 or v_u_7.silver)
							if not v_u_198.closed then
								v_u_184[v223] = v_u_198.endsAt
							end
							local v224 = v_u_198.credit > 0 and "REFUND " .. v_u_2.Integer(v_u_198.credit) or (v_u_198.closed and "COLLECT" or (v_u_198.leading and "LEADING" or "VIEW LISTING"))
							if v_u_209 then
								v203.Size = UDim2.new(0, 630, 1, 0)
								local v_u_225 = Instance.new("TextButton")
								v_u_225.Name = "OpenPrice_" .. v_u_198.id
								v_u_225.Text = ""
								v_u_225.BackgroundTransparency = 1
								v_u_225.Size = UDim2.fromOffset(225, 63)
								v_u_225.ZIndex = v210.ZIndex + 5
								v_u_225.Parent = v210
								v_u_2.Actions[v_u_225] = v_u_2.Actions[v203]
								v_u_225.Activated:Connect(v_u_2.Actions[v203])
								v_u_225.Destroying:Connect(function()
									-- upvalues: (ref) v_u_2, (copy) v_u_225
									v_u_2.Actions[v_u_225] = nil
								end)
								v_u_3.Text(v204, "Action", v224, 446, 75, 176, 36, 16, v_u_7.gold, v_u_9)
								v_u_3.Button(v210, v_u_209.id .. "_" .. v_u_198.id, v_u_209.title, 2, 65, 221, 42, function()
									-- upvalues: (ref) v_u_183, (ref) v_u_182, (ref) p_u_150, (copy) v_u_209, (copy) v_u_201, (ref) v_u_154, (ref) v_u_27, (ref) p_u_181, (ref) v_u_156
									local v_u_226 = v_u_183.CanvasPosition.Y
									if v_u_182 then
										p_u_150.auctionMarketY = v_u_226
									end
									local v_u_227 = p_u_150
									local v_u_228 = v_u_154
									v_u_209.show(p_u_150, v_u_201, function(p229)
										-- upvalues: (copy) v_u_227, (ref) v_u_27, (copy) v_u_228
										v_u_227.auctionViewSerial = (v_u_227.auctionViewSerial or 0) + 1
										return v_u_27(v_u_227, v_u_228, p229)
									end, function()
										-- upvalues: (ref) v_u_182, (ref) p_u_150, (ref) p_u_181, (ref) v_u_154, (ref) v_u_156, (copy) v_u_226
										if v_u_182 then
											p_u_150.returnMarket = p_u_181
										end
										p_u_150:Auction(v_u_154, v_u_156, v_u_226)
									end, "BACK TO LIST")
								end, v_u_7.blue, 17)
							else
								local v230 = v_u_7.gold
								v_u_3.Text(v210, "Action", v224, 9, 70, 209, 32, 17, v230 or v_u_7.silver)
							end
							v203.ZIndex = v204.ZIndex + 10
							if next(v199) then
								v_u_130(v199)
							end
						end)
						if v_u_154 == "mail" then
							for v_u_231, v232 in pairs(p_u_150.p.auctionVault or {}) do
								local _, v233 = v_u_3.Button(v_u_183, "AuctionDelivery_" .. v_u_231, v232.kind == "gear" and "" or "COLLECT  " .. v_u_2.DivineView.offer(v232) .. " x" .. v232.count, 4, v196 * v_u_192, 872, 66, function()
									-- upvalues: (ref) p_u_150, (copy) v_u_231, (ref) v_u_166, (ref) v_u_165
									p_u_150:Request("AuctionCollect", {
										["id"] = v_u_231
									}, function()
										-- upvalues: (ref) v_u_166, (ref) p_u_150, (ref) v_u_165
										if v_u_166.Parent and p_u_150.auctionViewSerial == v_u_165 then
											p_u_150:Auction("mail", 1)
										end
									end)
								end, v_u_7.green, 20)
								v_u_6.ClaimDot(v233, true)
								if v232.kind == "gear" then
									local v234 = "COLLECT  " .. v_u_2.DivineView.offer(v232)
									local v235 = v_u_7.silver
									v_u_3.Text(v233, "CollectGear", v234, 15, 4, 410, 43, 18, v235 or v_u_7.silver)
									v_u_3.GearTags(v233, v232, 433, 8, 408, 36, 17)
								end
								v196 = v196 + 1
							end
						end
						local v236 = v_u_182 and p_u_181.more
						if v236 then
							v236 = v196 == 0
						end
						if v196 == 0 then
							local v237 = v_u_154 == "mail" and "NO DELIVERIES YET" or (v_u_154 == "mine" and "NO ACTIVE BIDS OR LISTINGS / CHECK MAIL" or (v236 and "NO MATCH ON LOADED PAGES / SEARCH MORE BELOW" or "NO MATCHING LISTINGS"))
							local v238 = v_u_183
							local v239 = v_u_7.muted
							v_u_3.Text(v238, "EmptyAuctions", v237, 75, 92, 730, 70, 22, v239 or v_u_7.silver)
						end
						if v_u_185 and p_u_150.loadingMarketPage ~= v_u_165 then
							v_u_185.Text = v236 and "SEARCH MORE" or "LOAD MORE"
						end
						if v236 and not p189 then
							local v_u_240 = v_u_187
							task.delay(0.45, function()
								-- upvalues: (ref) v_u_187, (copy) v_u_240, (ref) v_u_183, (ref) p_u_150, (ref) v_u_165, (ref) v_u_186
								if v_u_187 == v_u_240 and (v_u_183.Parent and (p_u_150.auctionViewSerial == v_u_165 and v_u_186)) then
									v_u_186()
								end
							end)
						end
						v_u_183.CanvasSize = UDim2.fromOffset(0, v196 * v_u_192)
						v_u_183.CanvasPosition = Vector2.new(0, p188 or 0)
					end
					if v_u_182 then
						v_u_126(p_u_150, v_u_166, v_u_241)
					end
					task.spawn(function()
						-- upvalues: (ref) p_u_150, (copy) v_u_183, (copy) v_u_182, (ref) v_u_165, (ref) v_u_154, (ref) v_u_156, (copy) v_u_184
						local v242 = p_u_150.p.auctionMailCount or 0
						while v_u_183.Parent do
							if not v_u_182 and ((p_u_150.p.auctionMailCount or 0) ~= v242 and (not p_u_150.busy and (p_u_150.modalPage == "auction" and p_u_150.auctionViewSerial == v_u_165))) then
								p_u_150:Auction(v_u_154, v_u_156, v_u_183.CanvasPosition.Y)
								return
							end
							local v243 = workspace:GetServerTimeNow()
							local v244 = math.floor(v243)
							for v245, v246 in pairs(v_u_184) do
								if v245.Parent then
									local v247 = v246 - v244
									local v248
									if v247 <= 0 then
										v248 = "ENDED"
									else
										local v249 = string.format
										local v250 = v247 / 3600
										local v251 = math.floor(v250)
										local v252 = v247 % 3600 / 60
										v248 = v249("%dh %02dm %02ds", v251, math.floor(v252), v247 % 60)
									end
									v245.Text = v248
								else
									v_u_184[v245] = nil
								end
							end
							task.wait(1)
						end
					end)
					v_u_3.Button(v_u_166, "AuctionRefresh", "REFRESH", v_u_154 == "browse" and 224 or 379, 548, v_u_154 == "browse" and 234 or 170, 44, function()
						-- upvalues: (ref) p_u_150, (ref) v_u_154, (ref) v_u_156, (copy) v_u_183
						p_u_150:Auction(v_u_154, v_u_156, v_u_183.CanvasPosition.Y)
					end, v_u_7.purple, 16)
					if v_u_182 then
						v_u_186 = function()
							-- upvalues: (copy) p_u_181, (ref) p_u_150, (copy) v_u_183, (ref) v_u_165, (ref) v_u_185, (ref) v_u_156, (ref) v_u_166, (copy) v_u_241
							if p_u_181.more and (not p_u_150.busy and (v_u_183.Parent and (p_u_150.auctionViewSerial == v_u_165 and p_u_150.loadingMarketPage ~= v_u_165))) then
								p_u_150.loadingMarketPage = v_u_165
								v_u_185.Text = "..."
								p_u_150:Request("AuctionBrowse", {
									["page"] = (p_u_181.page or v_u_156) + 1
								}, function(p253)
									-- upvalues: (ref) p_u_150, (ref) v_u_165, (ref) v_u_183, (ref) p_u_181, (ref) v_u_185, (ref) v_u_166, (ref) v_u_241
									if p_u_150.loadingMarketPage == v_u_165 then
										p_u_150.loadingMarketPage = nil
									end
									if v_u_183.Parent and p_u_150.auctionViewSerial == v_u_165 then
										local v254 = {}
										for _, v255 in ipairs(p_u_181.rows) do
											v254[v255.id] = true
										end
										for _, v256 in ipairs(p253.rows) do
											if v254[v256.id] then
												continue
											end
											local v257 = p_u_181.rows
											table.insert(v257, v256)
										end
										p_u_181.page = p253.page
										p_u_181.more = p253.more
										p_u_181.now = p253.now
										v_u_185.Text = "LOAD MORE"
										local v258 = v_u_185
										while v258 and v258.Parent ~= v_u_166 do
											v258 = v258.Parent
										end
										if v258 then
											v258.Visible = p253.more == true
										end
										v_u_241(v_u_183.CanvasPosition.Y, true)
									end
								end, function()
									-- upvalues: (ref) p_u_150, (ref) v_u_165, (ref) v_u_185
									if p_u_150.loadingMarketPage == v_u_165 then
										p_u_150.loadingMarketPage = nil
									end
									if v_u_185.Parent then
										v_u_185.Text = "RETRY"
									end
								end)
							end
						end
						if p_u_181.more then
							v_u_185 = v_u_3.Button(v_u_166, "MarketMore", "LOAD MORE", 742, 546, 176, 49, v_u_186, v_u_7.blue, 16)
						end
					else
						v_u_33(p_u_150, v_u_166, v_u_156, p_u_181.more, v_u_154)
					end
					v_u_241(p_u_153)
				end
			end, function(p259)
				-- upvalues: (copy) v_u_166, (copy) p_u_150, (copy) v_u_165, (ref) v_u_3, (ref) v_u_154, (ref) v_u_7
				if v_u_166:FindFirstChild("AuctionLoading") and p_u_150.auctionViewSerial == v_u_165 then
					v_u_166.AuctionLoading.Text = p259
					v_u_3.Button(v_u_166, "AuctionRetry", "RETRY", 348, 250, 230, 54, function()
						-- upvalues: (ref) p_u_150, (ref) v_u_154
						p_u_150:Auction(v_u_154, 1)
					end, v_u_7.blue, 20)
				end
			end)
		end
	end
	function p128.AuctionSell(p_u_260, p_u_261, p_u_262, p263) -- name: AuctionSell
		-- upvalues: (ref) v_u_5, (ref) v_u_7, (ref) v_u_3, (ref) v_u_9, (ref) v_u_6, (ref) v_u_4, (ref) v_u_1, (ref) v_u_19, (ref) v_u_2, (ref) v_u_33
		local v264 = os.time()
		local v_u_265, v_u_266, v_u_267, v_u_268 = v_u_5.SellerSlots(p_u_260.p, v264)
		local function v281(p269) -- name: slots
			-- upvalues: (copy) v_u_265, (ref) v_u_7, (ref) v_u_3, (copy) p_u_261, (ref) v_u_9, (ref) v_u_5, (copy) v_u_266, (copy) v_u_267, (copy) v_u_268, (copy) p_u_260
			local v270 = v_u_265 > 0 and v_u_7.green or v_u_7.gold
			v_u_3.Text(p_u_261, "SellerSlotsLabel", "FREE SLOTS", 154, p269, 150, 38, 18, v270, v_u_9)
			local v_u_271 = v_u_3.Text(p_u_261, "SellerSlots", v_u_265 .. " / " .. v_u_5.SellerLimit, 304, p269, 94, 38, 20, v270, v_u_9)
			v_u_3.Text(p_u_261, "SellerUsedLabel", "LISTED / MAIL", 402, p269, 156, 38, 16, v_u_7.silver, v_u_9)
			local v272 = v_u_266
			v_u_3.Text(p_u_261, "SellerUsed", tostring(v272), 558, p269, 40, 38, 19, v_u_7.silver, v_u_9)
			v_u_3.Text(p_u_261, "SellerCoolingLabel", "COOLING", 600, p269, 127, 38, 16, v_u_7.cyan, v_u_9)
			local v273 = v_u_267
			local v_u_274 = v_u_3.Text(p_u_261, "SellerCooling", tostring(v273), 727, p269, 44, 38, 19, v_u_7.cyan, v_u_9)
			if v_u_268 and v_u_265 > 0 then
				task.spawn(function()
					-- upvalues: (ref) v_u_268, (ref) p_u_261, (ref) p_u_260, (ref) v_u_5, (copy) v_u_271, (copy) v_u_274
					local v275 = v_u_268
					while v275 and (p_u_261.Parent and (p_u_260.auctionTab == "sell" and p_u_260.modalPage == "auction")) do
						local v276 = task.wait
						local v277 = v275 - os.time()
						v276((math.clamp(v277, 1, 5)))
						if not p_u_261.Parent then
							return
						end
						local v278, v279, v280
						v278, v279, v280, v275 = v_u_5.SellerSlots(p_u_260.p, os.time())
						v_u_271.Text = v278 .. " / " .. v_u_5.SellerLimit
						v_u_274.Text = tostring(v280)
					end
				end)
			end
		end
		if v_u_265 == 0 then
			v281(130)
			v_u_3.Text(p_u_261, "AuctionFull", v_u_267 > 0 and "NO FREE SLOTS / WAIT FOR COOLDOWN" or "ALL SELLING SLOTS FULL / CHECK MAIL", 40, 195, 864, 54, 24, v_u_7.gold, v_u_9)
			v_u_3.Text(p_u_261, "SlotHelp", "Collect sold or expired listings in Mail to clear their slots. Bids use separate slots.", 52, 255, 840, 60, 18, v_u_7.silver, v_u_9)
			v_u_3.Button(p_u_261, "ReviewListings", "MY AUCTIONS", 71, 371, 390, 64, function()
				-- upvalues: (copy) p_u_260
				p_u_260:Auction("mine", 1)
			end, v_u_7.blue, 20)
			local _, v282 = v_u_3.Button(p_u_261, "ReviewMail", "MAIL", 482, 371, 390, 64, function()
				-- upvalues: (copy) p_u_260
				p_u_260:Auction("mail", 1)
			end, v_u_7.green, 20)
			v_u_6.Bind(p_u_260, v282, "auctionMail", 24, -12, 10)
			if v_u_268 then
				local v283 = v_u_3.Text
				local v284 = "AuctionCooldown"
				local v285 = v_u_268 - v264
				local v286
				if v285 <= 0 then
					v286 = "ENDED"
				else
					local v287 = string.format
					local v288 = v285 / 3600
					local v289 = math.floor(v288)
					local v290 = v285 % 3600 / 60
					v286 = v287("%dh %02dm %02ds", v289, math.floor(v290), v285 % 60)
				end
				local v_u_291 = v283(p_u_261, v284, v286, 140, 311, 664, 48, 24, v_u_7.cyan, v_u_9)
				task.spawn(function()
					-- upvalues: (copy) p_u_261, (copy) p_u_260, (copy) v_u_268, (copy) v_u_291
					while p_u_261.Parent and (p_u_260.auctionTab == "sell" and p_u_260.modalPage == "auction") do
						local v292 = v_u_268 - os.time()
						if v292 <= 0 then
							p_u_260:Auction("sell", 1)
							return
						end
						local v293 = v_u_291
						local v294
						if v292 <= 0 then
							v294 = "ENDED"
						else
							local v295 = string.format
							local v296 = v292 / 3600
							local v297 = math.floor(v296)
							local v298 = v292 % 3600 / 60
							v294 = v295("%dh %02dm %02ds", v297, math.floor(v298), v292 % 60)
						end
						v293.Text = v294
						task.wait(1)
					end
				end)
			end
			return
		else
			v281(550)
			local v299 = p263 or v_u_4.List(p_u_260.p)
			local v300 = p_u_260.auctionOffer
			local v301 = (p_u_262 - 1) * 6 + 1
			if p_u_262 > 1 and not v299[v301] then
				p_u_260:Auction("sell", 1)
				return
			else
				local v_u_302 = v299[v301]
				local v303 = #v299
				local v304 = p_u_262 * 6
				for v305 = v301, math.min(v303, v304) do
					local v306 = v299[v305]
					if v300 ~= v306.kind .. ":" .. v306.id then
						continue
					end
					v_u_302 = v306
				end
				v_u_3.Text(p_u_261, "AuctionGearHelp", "GEAR: UNEQUIP, UNLOCK AND FINISH REFORGING FIRST", 24, 488, 428, 29, 14, v_u_7.cyan, v_u_9)
				local v307 = false
				for _, v308 in ipairs(v299) do
					if v308.kind ~= "fighter" then
						continue
					end
					v307 = true
				end
				v_u_3.Text(p_u_261, "AuctionSecretHelp", v307 and "SEALED SECRET & DIVINE / BAG > FIGHTERS" or "NO SEALED HUNTERS / SEAL DIVINE IN HUNTER GRADE", 24, 518, 428, 27, 15, v_u_7.pink, v_u_9)
				local v309 = (p_u_262 - 1) * 6 + 1
				local v310 = #v299
				local v311 = p_u_262 * 6
				for v312 = v309, math.min(v310, v311) do
					local v_u_313 = v299[v312]
					local v314 = v_u_313.kind == "stack" and " x" .. p_u_260.p[v_u_313.id] or (v_u_313.kind == "fighter" and (" x" .. p_u_260.p.fighterItems[v_u_313.id] or "") or "")
					local v_u_315 = v_u_313.kind .. ":" .. v_u_313.id
					local v316, v317 = v_u_3.Button(p_u_261, "AuctionPick_" .. v312, "", 22, 110 + (v312 - v301) * 62, 432, 57, function()
						-- upvalues: (ref) v_u_302, (copy) v_u_313, (copy) p_u_260, (copy) v_u_315, (copy) p_u_262
						if v_u_302 ~= v_u_313 then
							p_u_260.auctionOffer = v_u_315
							p_u_260:Auction("sell", p_u_262)
						end
					end, (v_u_313.rarity == 4 or (v_u_313.rarity == 5 or v_u_313.rarity == 6)) and Color3.fromHex(v_u_1.Rarity[v_u_313.rarity].color) or (v_u_313 == v_u_302 and v_u_7.purple or v_u_7.line), 17)
					if v_u_313 == v_u_302 and (v_u_313.rarity == 4 or (v_u_313.rarity == 5 or v_u_313.rarity == 6)) then
						v317.BackgroundColor3 = v_u_7.purple:Lerp(v_u_7.bg, 0.56)
					end
					v_u_19(v317, v_u_313, 4, 2, 41)
					if v_u_313.kind == "gear" then
						local v318 = v_u_2.DivineView.offer(v_u_313)
						local v319 = v_u_7.silver
						v_u_3.Text(v317, "SellName", v318, 52, 0, 360, 21, 17, v319 or v_u_7.silver)
						v_u_3.GearTags(v317, v_u_313, 52, 22, 355, 21, 14)
					else
						local v320 = v_u_2.DivineView.offer(v_u_313) .. v314
						local v321 = v_u_7.silver
						v_u_3.Text(v317, "SellName", v320, 52, 2, 362, 40, 17, v321 or v_u_7.silver)
					end
					v316.ZIndex = v317.ZIndex + 20
				end
				local v322 = p_u_260.auctionInputs
				p_u_260.auctionInputs = nil
				if v_u_302 then
					p_u_260.auctionOffer = v_u_302.kind .. ":" .. v_u_302.id
					local v323 = v_u_302.kind == "gear"
					local v324 = v_u_3.Panel(p_u_261, "AuctionSellCard", 475, 105, 438, 147, v323 and select(2, v_u_3.GearTier(v_u_302)) or ((v_u_302.rarity == 4 or (v_u_302.rarity == 5 or v_u_302.rarity == 6)) and Color3.fromHex(v_u_1.Rarity[v_u_302.rarity].color) or v_u_7.purple))
					v_u_19(v324, v_u_302, 6, 7, 68)
					local v325 = v_u_2.DivineView.offer(v_u_302)
					local v326 = v_u_7.gold
					v_u_3.Text(v324, "Name", v325, 83, 10, 343, 35, 21, v326 or v_u_7.silver)
					if v323 then
						v_u_3.GearTags(v324, v_u_302, 83, 48, 333, 30, 17)
					end
					local v327 = v_u_3.OfferStats(v_u_302)
					local v328 = v_u_7.silver
					v_u_3.Text(v324, "Stats", v327, v323 and 17 or 82, v323 and 84 or 49, v323 and 404 or 330, v323 and 48 or 73, 16, v328 or v_u_7.silver)
					v_u_3.Text(p_u_261, "Quantity", "QUANTITY", 475, 260, 124, 34, 18, v_u_7.silver)
					local v_u_329 = v_u_2.Input(p_u_261, "QTY", 610, 256, 123, 40)
					v_u_329.Text = "1"
					v_u_329.TextEditable = v_u_302.kind == "stack"
					local v_u_330 = nil
					local v_u_331 = nil
					local v_u_332 = p_u_260.auctionDurationIndex or 3
					v_u_3.Button(p_u_261, "AuctionDuration", v_u_5.Durations[v_u_332] .. " MIN", 749, 254, 166, 42, function()
						-- upvalues: (ref) v_u_332, (ref) v_u_5, (copy) p_u_260, (copy) v_u_329, (ref) v_u_330, (ref) v_u_331, (copy) p_u_262
						v_u_332 = v_u_332 % #v_u_5.Durations + 1
						p_u_260.auctionDurationIndex = v_u_332
						p_u_260.auctionInputs = {
							v_u_329.Text,
							v_u_330.Text,
							v_u_331.Text,
							["id"] = p_u_260.auctionOffer
						}
						p_u_260:Auction("sell", p_u_262)
					end, v_u_7.blue, 17)
					v_u_3.Text(p_u_261, "Start", "STARTING GEMS", 475, 307, 222, 33, 18, v_u_7.silver)
					v_u_330 = v_u_2.Input(p_u_261, "START BID", 704, 304, 211, 40)
					v_u_3.Text(p_u_261, "Buy", "BUY NOW (OPTIONAL)", 475, 358, 222, 35, 18, v_u_7.silver)
					v_u_331 = v_u_2.Input(p_u_261, "NO BUYOUT", 704, 355, 211, 40)
					v_u_329.Name = "AuctionQuantity"
					v_u_330.Name = "AuctionOpening"
					v_u_331.Name = "AuctionBuyout"
					if v322 and v322.id == p_u_260.auctionOffer then
						local v333, v334, v335 = table.unpack(v322)
						v_u_329.Text = v333
						v_u_330.Text = v334
						v_u_331.Text = v335
					end
					local v_u_336 = v_u_5.Fee(v_u_302.rarity, v_u_302.kind)
					if v_u_302.kind == "fighter" then
						v_u_3.Text(v324, "SealedCount", "SEALED x" .. p_u_260.p.fighterItems[v_u_302.id] .. " / LIST ONE", 83, 119, 333, 24, 15, v_u_7.pink, v_u_9)
					end
					local v337 = "LISTING " .. v_u_2.Integer(v_u_336) .. " GEMS / SALE FEE " .. v_u_5.TaxPercent .. "%"
					local v338 = v_u_7.gold
					v_u_3.Text(p_u_261, "Fee", v337, 475, 408, 432, 35, 15, v338 or v_u_7.silver)
					local v339
					if v_u_302.kind == "fighter" then
						v339 = p_u_260.p.gems < v_u_336
					else
						v339 = false
					end
					v_u_3.Button(p_u_261, "AuctionSubmit", v339 and "INSUFFICIENT GEMS FOR LISTING FEE" or "LIST ITEM", 475, 452, 438, 55, function()
						-- upvalues: (ref) v_u_302, (copy) p_u_260, (copy) v_u_336, (copy) v_u_329, (ref) v_u_330, (ref) v_u_331, (ref) v_u_5, (ref) v_u_2, (ref) v_u_332, (copy) p_u_262
						if v_u_302.kind == "fighter" and p_u_260.p.gems < v_u_336 then
							p_u_260:Toast("INSUFFICIENT GEMS FOR LISTING FEE", true)
							return
						else
							local v340 = v_u_329.Text
							local v_u_341 = tonumber(v340)
							local v342 = v_u_330.Text
							local v_u_343 = tonumber(v342)
							local v_u_344
							if v_u_331.Text == "" then
								v_u_344 = 0
							else
								local v345 = v_u_331.Text
								v_u_344 = tonumber(v345)
							end
							if v_u_341 and (v_u_341 > 0 and (v_u_341 % 1 == 0 and (v_u_343 and (v_u_343 >= 1 and (v_u_343 <= v_u_5.MaxPrice and (v_u_343 % 1 == 0 and (v_u_344 and (v_u_344 <= v_u_5.MaxPrice and (v_u_344 % 1 == 0 and (v_u_344 == 0 or v_u_343 <= v_u_344)))))))))) then
								local v_u_346 = {
									v_u_329.Text,
									v_u_330.Text,
									v_u_331.Text,
									["id"] = p_u_260.auctionOffer
								}
								p_u_260:AuctionConfirm("LIST " .. v_u_2.DivineView.offer(v_u_302) .. " x" .. v_u_341 .. " FOR " .. v_u_5.Durations[v_u_332] .. " MIN? START " .. v_u_2.Integer(v_u_343) .. (v_u_344 > 0 and (" / BUY NOW " .. v_u_2.Integer(v_u_344) or "") or "") .. ". FEE " .. v_u_2.Integer(v_u_336) .. " GEMS. SALE TAX " .. v_u_5.TaxPercent .. "%.", function()
									-- upvalues: (ref) p_u_260, (ref) v_u_302, (copy) v_u_341, (copy) v_u_343, (copy) v_u_344, (ref) v_u_5, (ref) v_u_332
									local v_u_347 = p_u_260.auctionViewSerial
									local v348 = p_u_260
									local v349 = {
										["offer"] = {
											["kind"] = v_u_302.kind,
											["id"] = v_u_302.id,
											["count"] = v_u_341
										},
										["start"] = v_u_343,
										["buyout"] = v_u_344,
										["minutes"] = v_u_5.Durations[v_u_332]
									}
									v348:Request("AuctionList", v349, function()
										-- upvalues: (ref) p_u_260, (copy) v_u_347
										if p_u_260.modalPage == "auction_confirm" and p_u_260.auctionViewSerial == v_u_347 then
											p_u_260:Auction("mine", 1)
										end
									end)
								end, function()
									-- upvalues: (ref) p_u_260, (copy) v_u_346, (ref) p_u_262
									p_u_260.auctionInputs = v_u_346
									p_u_260:Auction("sell", p_u_262)
								end, v_u_302)
							else
								p_u_260:Toast("CHECK QUANTITY, START AND BUYOUT", true)
							end
						end
					end, v_u_7.gold, 20)
					v_u_33(p_u_260, p_u_261, p_u_262, p_u_262 * 6 < #v299, "sell")
				else
					local v350 = v_u_7.muted
					v_u_3.Text(p_u_261, "NothingToSell", "NO ELIGIBLE UNEQUIPPED ITEMS", 32, 138, 825, 68, 24, v350 or v_u_7.silver)
				end
			end
		end
	end
	function p128.AuctionDetail(p_u_351, p_u_352, p_u_353, p_u_354, p_u_355) -- name: AuctionDetail
		-- upvalues: (ref) v_u_27, (ref) v_u_3, (ref) v_u_1, (ref) v_u_7, (ref) v_u_19, (ref) v_u_2, (ref) v_u_127, (ref) v_u_55, (ref) v_u_130, (ref) v_u_6, (ref) v_u_5
		p_u_351.auctionViewSerial = (p_u_351.auctionViewSerial or 0) + 1
		local function v360() -- name: back
			-- upvalues: (copy) p_u_353, (copy) p_u_352, (copy) p_u_351, (copy) p_u_354, (copy) p_u_355
			if p_u_353 == "browse" then
				local v356 = p_u_352
				local v357 = v356.closed
				if not v357 then
					local v358 = v356.endsAt
					local v359 = workspace:GetServerTimeNow()
					v357 = v358 <= math.floor(v359)
				end
				if not v357 then
					p_u_351.returnMarket = p_u_351.marketLoaded
				end
			end
			p_u_351:Auction(p_u_353, p_u_354, p_u_355)
		end
		if p_u_353 == "browse" then
			p_u_351.auctionMarketY = p_u_355 or 0
		end
		local v_u_361 = v_u_27(p_u_351, p_u_353, v360)
		local v_u_362 = p_u_352.offer
		local v363 = v_u_362.kind == "gear"
		local v364 = v_u_3.Panel(v_u_361, "AuctionDetail", 24, 113, 890, 220, v363 and select(2, v_u_3.GearTier(v_u_362)) or ((v_u_362.rarity == 4 or (v_u_362.rarity == 5 or v_u_362.rarity == 6)) and Color3.fromHex(v_u_1.Rarity[v_u_362.rarity].color) or v_u_7.purple))
		v_u_19(v364, v_u_362, 18, 25, 137)
		local v365 = v_u_2.DivineView.offer(v_u_362) .. " x" .. v_u_362.count
		local v366 = v_u_7.gold
		v_u_3.Text(v364, "ItemName", v365, 185, 14, 676, 43, 28, v366 or v_u_7.silver)
		local v_u_367 = v_u_127[v_u_362.kind]
		if v363 then
			v_u_3.GearTags(v364, v_u_362, 185, 63, 460, 37, 21)
		end
		if v_u_367 then
			v_u_3.Button(v364, v_u_367.id, v_u_367.title, 657, v363 and 51 or 65, 207, 57, function()
				-- upvalues: (copy) v_u_367, (copy) p_u_351, (copy) v_u_362, (copy) p_u_353, (ref) v_u_27, (copy) p_u_352, (copy) p_u_354, (copy) p_u_355
				local v_u_368 = p_u_351
				local v_u_369 = p_u_353
				v_u_367.show(p_u_351, v_u_362, function(p370)
					-- upvalues: (copy) v_u_368, (ref) v_u_27, (copy) v_u_369
					v_u_368.auctionViewSerial = (v_u_368.auctionViewSerial or 0) + 1
					return v_u_27(v_u_368, v_u_369, p370)
				end, function()
					-- upvalues: (ref) p_u_351, (ref) p_u_352, (ref) p_u_353, (ref) p_u_354, (ref) p_u_355
					p_u_351:AuctionDetail(p_u_352, p_u_353, p_u_354, p_u_355)
				end, "BACK TO LISTING")
			end, v_u_7.blue, 18)
		end
		local v371 = v_u_362.kind == "fighter" and "SEALED HUNTER / USE IN BAG > FIGHTERS TO BIND IT. NO LEVELS OR GEAR TRANSFER." or v_u_3.OfferStats(v_u_362)
		local v372 = v_u_7.silver
		v_u_3.Text(v364, "Stats", v371, 185, v363 and 106 or 63, v_u_367 and not v363 and 452 or 660, v363 and 51 or 72, 19, v372 or v_u_7.silver)
		local v373 = {}
		local v374 = v363 and 160 or 144
		v_u_55(v364, p_u_352, v373, 185, v374, 476)
		if next(v373) then
			v_u_130(v373)
		end
		local v375 = v_u_7.muted
		local v_u_376 = v_u_3.Text(v364, "Time", "", 670, v374, 175, 37, 19, v375 or v_u_7.silver)
		local v_u_377 = v_u_3.Frame(v_u_361, "AuctionLiveActions", 0, 405, 940, 134)
		local function v_u_384() -- name: live
			-- upvalues: (copy) v_u_376, (copy) p_u_352, (copy) v_u_377, (copy) p_u_353, (copy) v_u_361, (ref) v_u_7, (ref) v_u_3
			if not v_u_376.Parent then
				return false
			end
			local v378 = p_u_352
			local v379 = v378.closed
			if not v379 then
				local v380 = v378.endsAt
				local v381 = workspace:GetServerTimeNow()
				v379 = v380 <= math.floor(v381)
			end
			if not v379 then
				return true
			end
			v_u_376.Text = "ENDED"
			if v_u_377.Parent then
				v_u_377:Destroy()
				if not p_u_352.closed and p_u_353 ~= "mail" then
					local v382 = v_u_361
					local v383 = v_u_7.gold
					v_u_3.Text(v382, "AuctionExpired", "AUCTION ENDED / REFRESH LISTINGS", 28, 481, 875, 52, 19, v383 or v_u_7.silver)
				end
			end
			return false
		end
		local function v_u_389(p_u_385, p386) -- name: request
			-- upvalues: (copy) p_u_351, (copy) p_u_352
			local v_u_387 = p_u_351.auctionViewSerial
			local v_u_388 = p_u_351.overlay
			p_u_351:Request(p_u_385, {
				["id"] = p_u_352.id,
				["amount"] = p386
			}, function()
				-- upvalues: (ref) p_u_351, (copy) v_u_388, (copy) v_u_387, (copy) p_u_385
				if p_u_351.overlay == v_u_388 and p_u_351.auctionViewSerial == v_u_387 then
					p_u_351:Auction((p_u_385 == "AuctionBuy" or p_u_385 == "AuctionClaim") and "mail" or "mine", 1)
				end
			end)
		end
		local function v_u_392(p_u_390, p_u_391) -- name: pay
			-- upvalues: (copy) v_u_384, (copy) p_u_351, (ref) v_u_2, (copy) v_u_362, (copy) v_u_389, (copy) p_u_352, (copy) p_u_353, (copy) p_u_354, (copy) p_u_355
			if v_u_384() then
				p_u_351:AuctionConfirm((p_u_390 == "AuctionBuy" and "BUY " .. v_u_2.DivineView.offer(v_u_362) .. " FOR " or "BID ON " .. v_u_2.DivineView.offer(v_u_362) .. " FOR ") .. v_u_2.Integer(p_u_391) .. " GEMS?", function()
					-- upvalues: (ref) v_u_389, (copy) p_u_390, (copy) p_u_391
					v_u_389(p_u_390, p_u_391)
				end, function()
					-- upvalues: (ref) p_u_351, (ref) p_u_352, (ref) p_u_353, (ref) p_u_354, (ref) p_u_355
					p_u_351:AuctionDetail(p_u_352, p_u_353, p_u_354, p_u_355)
				end, v_u_362, p_u_352)
			end
		end
		local v393 = "CURRENT " .. v_u_2.Integer(p_u_352.winner and p_u_352.price or p_u_352.start) .. " GEMS"
		local v394 = v_u_7.gold
		v_u_3.Text(v_u_361, "Price", v393, 30, 345, 390, 49, 22, v394 or v_u_7.silver)
		local v395 = v_u_7.cyan
		local v_u_396 = v_u_3.Text(v_u_361, "SaleAverage", "RECENT SALES", 426, 343, 486, 54, 17, v395 or v_u_7.silver)
		p_u_351:Request("AuctionPrice", {
			["id"] = p_u_352.id
		}, function(p397)
			-- upvalues: (copy) v_u_396, (ref) v_u_2
			if v_u_396.Parent then
				v_u_396.Text = p397.average and "7D AVG / UNIT  " .. v_u_2.Integer(p397.average) .. " GEMS  (" .. p397.samples .. ")" or (p397.samples == 0 and "NO MATCHING SALES IN 7 DAYS" or "PRICE HISTORY UNAVAILABLE")
			end
		end, function()
			-- upvalues: (copy) v_u_396
			if v_u_396.Parent then
				v_u_396.Text = "PRICE HISTORY UNAVAILABLE"
			end
		end)
		if (p_u_352.closed or p_u_352.credit > 0) and p_u_353 == "mail" then
			local _, v398 = v_u_3.Button(v_u_361, "AuctionClaim", "COLLECT" .. (p_u_352.credit > 0 and (" " .. v_u_2.Integer(p_u_352.credit) .. " GEMS" or "") or ""), 24, 405, 420, 64, function()
				-- upvalues: (copy) v_u_389
				v_u_389("AuctionClaim")
			end, v_u_7.green, 22)
			v_u_6.ClaimDot(v398, true)
		end
		if v_u_384() then
			task.spawn(function()
				-- upvalues: (copy) v_u_384, (copy) v_u_376, (copy) p_u_352
				while v_u_384() do
					local v399 = v_u_376
					local v400 = p_u_352.endsAt
					local v401 = workspace:GetServerTimeNow()
					local v402 = v400 - math.floor(v401)
					local v403
					if v402 <= 0 then
						v403 = "ENDED"
					else
						local v404 = string.format
						local v405 = v402 / 3600
						local v406 = math.floor(v405)
						local v407 = v402 % 3600 / 60
						v403 = v404("%dh %02dm %02ds", v406, math.floor(v407), v402 % 60)
					end
					v399.Text = v403
					task.wait(1)
				end
			end)
			if p_u_352.owner and not p_u_352.winner then
				v_u_3.Button(v_u_377, "AuctionCancel", "CANCEL LISTING", 465, 0, 450, 64, function()
					-- upvalues: (copy) v_u_384, (copy) p_u_351, (copy) v_u_389, (copy) p_u_352, (copy) p_u_353, (copy) p_u_354, (copy) p_u_355, (copy) v_u_362
					if v_u_384() then
						p_u_351:AuctionConfirm("CANCEL AND RETURN ITEM? THE LISTING FEE WAS SPENT.", function()
							-- upvalues: (ref) v_u_389
							v_u_389("AuctionCancel")
						end, function()
							-- upvalues: (ref) p_u_351, (ref) p_u_352, (ref) p_u_353, (ref) p_u_354, (ref) p_u_355
							p_u_351:AuctionDetail(p_u_352, p_u_353, p_u_354, p_u_355)
						end, v_u_362, p_u_352)
					end
				end, v_u_7.red, 19)
			elseif not p_u_352.owner then
				if not p_u_352.leading then
					local v408 = {}
					for v409 = 1, 3 do
						local v410 = v_u_5.BidAt(p_u_352, v409)
						if not v410 or (v410 > v_u_5.MaxPrice or p_u_352.buyout and v410 >= p_u_352.buyout) or v410 == v408[#v408] then
							continue
						end
						table.insert(v408, v410)
					end
					for v411, v_u_412 in ipairs(v408) do
						local v413 = 894 / #v408
						local v414 = math.floor(v413)
						v_u_3.Button(v_u_377, "RaiseBid" .. v411, "BID " .. v_u_2.Integer(v_u_412), 24 + (v411 - 1) * v414, 74, v414 - 16, 60, function()
							-- upvalues: (copy) v_u_392, (copy) v_u_412
							v_u_392("AuctionBid", v_u_412)
						end, v_u_7.blue, 19)
					end
					if #v408 == 0 and not p_u_352.buyout then
						local v415 = v_u_7.gold
						v_u_3.Text(v_u_377, "BidLimit", "BID LIMIT REACHED", 24, 74, 878, 60, 20, v415 or v_u_7.silver)
					end
				end
				if p_u_352.buyout then
					v_u_3.Button(v_u_377, "AuctionBuy", "BUY NOW / " .. v_u_2.Integer(p_u_352.buyout), 465, 0, 450, 64, function()
						-- upvalues: (copy) v_u_392, (copy) p_u_352
						v_u_392("AuctionBuy", p_u_352.buyout)
					end, v_u_7.gold, 20)
				end
			end
		end
		v_u_3.Button(v_u_361, "AuctionBack", "BACK TO LIST", 344, 548, 250, 42, v360, v_u_7.line, 16)
	end
end
return v_u_8
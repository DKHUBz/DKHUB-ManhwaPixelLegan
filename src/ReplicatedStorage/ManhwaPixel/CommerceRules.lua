-- Path : ReplicatedStorage.ManhwaPixel.CommerceRules
local v_u_1 = require(script.Parent.CommerceCatalog)
local v_u_2 = require(script.Parent.LuckySummon)
local v_u_3 = require(script.Parent.DropPass)
local v_u_4 = {
	["DropOffer"] = v_u_3.Offer
}
local function v_u_9(p5) -- name: copy
	-- upvalues: (copy) v_u_9
	if type(p5) ~= "table" then
		return p5
	end
	local v6 = {}
	for v7, v8 in pairs(p5) do
		v6[v7] = v_u_9(v8)
	end
	return v6
end
function v_u_4.Init(p10) -- name: Init
	for _, v11 in ipairs({
		"giftPasses",
		"giftVouchers",
		"giftOutbox",
		"giftReceived",
		"bundles"
	}) do
		p10[v11] = p10[v11] or {}
	end
	p10.vipDay = p10.vipDay or -1
	return p10
end
function v_u_4.Find(p12, p13) -- name: Find
	for _, v14 in ipairs(p12) do
		if v14.key ~= p13 then
			continue
		end
		return v14
	end
end
function v_u_4.Vouchers(p15, p16) -- name: Vouchers
	local v17 = {}
	for v18, v19 in pairs(p15.giftVouchers or {}) do
		if v19.key ~= p16 then
			continue
		end
		table.insert(v17, v18)
	end
	table.sort(v17)
	return v17
end
function v_u_4.GrantBundle(p20, p21) -- name: GrantBundle
	local v22 = p21.capsules
	if v22 then
		p20.petSkins = p20.petSkins or {}
		local v23 = p20.petSkins
		v23.tokens = (v23.tokens or 0) + v22
		v23.paidTokens = (v23.paidTokens or 0) + v22
	end
	p20.paidGems = p20.paidGems + (p21.paid or 0)
	p20.gems = p20.gems + (p21.gems or 0)
	p20.ore = p20.ore + (p21.ore or 0)
	p20.crestTokens = p20.crestTokens + (p21.crest or 0)
	p20.bundles[p21.key] = (p20.bundles[p21.key] or 0) + 1
end
function v_u_4.CreditSkinBonus(p24, p25, p26) -- name: CreditSkinBonus
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	if p26 ~= true or p25 ~= "crownDuo" then
		return false
	end
	local v27 = v_u_4.Find(v_u_1.passes, p25)
	if not (v27 and v27.paidOnce) then
		return false
	end
	local v28 = "skinBonus/" .. v27.id
	p24.receipts = p24.receipts or {}
	if p24.receipts[v28] then
		return false
	end
	p24.paidGems = (p24.paidGems or 0) + v27.paidOnce
	p24.receipts[v28] = {
		["kind"] = "skinBonus",
		["pass"] = nil,
		["gems"] = nil,
		["pass"] = v27.id,
		["gems"] = v27.paidOnce
	}
	return true
end
function v_u_4.LuckyGiftHours(p29) -- name: LuckyGiftHours
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v30 = v_u_4.Vouchers(p29, "gp_lucky")[1]
	local v31 = v_u_2.voucherHours
	if v30 then
		v30 = p29.giftVouchers[v30]
	end
	return v31(v30)
end
function v_u_4.Receipt(p32, p33, p34) -- name: Receipt
	-- upvalues: (copy) v_u_4, (copy) v_u_9, (copy) v_u_1, (copy) v_u_2
	if type(p33) == "table" and p33.PlayerId == p32.userId then
		local v35 = p33.PurchaseId
		if type(v35) == "string" and (p33.PurchaseId ~= "" and #p33.PurchaseId <= 150) then
			local v36 = v_u_4.Init((v_u_9(p32)))
			if v36.receipts[p33.PurchaseId] then
				return v36, 0
			end
			local v37 = nil
			local v38 = nil
			for _, v39 in ipairs({
				{ "capsule", v_u_1.capsules or {} },
				{ "pack", v_u_1.packs },
				{ "bundle", v_u_1.bundles },
				{ "gift", v_u_1.gifts },
				{
					"dropUpgrade",
					{ v_u_1.dropUpgrade }
				},
				{
					"lucky",
					{ v_u_1.lucky }
				}
			}) do
				for _, v40 in ipairs(v39[2]) do
					if v40.id <= 0 or v40.id ~= p33.ProductId then
						continue
					end
					v38 = v39[1]
					v37 = v40
				end
				if not v37 then
					break
				end
			end
			if not v37 then
				return nil, "UNKNOWN PRODUCT"
			end
			local v41 = 0
			if v38 == "capsule" then
				local v42 = v37.tokens
				if v42 then
					v36.petSkins = v36.petSkins or {}
					local v43 = v36.petSkins
					v43.tokens = (v43.tokens or 0) + v42
					v43.paidTokens = (v43.paidTokens or 0) + v42
				end
			elseif v38 == "lucky" then
				v36.luckyUntil = v_u_2.extend(v36, p34, v_u_2.receiptHours(p33))
			elseif v38 == "dropUpgrade" then
				v36.dropUpgrade = true
			elseif v38 == "pack" then
				v41 = v37.gems * (v36.paidPackBought[v37.key] and 1 or v_u_1.firstPurchaseMultiplier)
				v36.paidGems = v36.paidGems + v41
				v36.paidPackBought[v37.key] = true
			elseif v38 == "bundle" then
				v_u_4.GrantBundle(v36, v37)
				v41 = v37.paid or 0
			else
				local v44 = {
					["key"] = v37.key,
					["at"] = p34
				}
				if v37.lucky then
					v44.luckyHours = v_u_2.receiptHours(p33)
				end
				v36.giftVouchers[p33.PurchaseId] = v44
			end
			local v45 = v36.receipts
			local v46 = p33.PurchaseId
			local v47 = {
				["product"] = v37.id
			}
			local v48
			if v38 == "lucky" then
				v48 = v36.luckyUntil or nil
			else
				v48 = nil
			end
			v47.luckyUntil = v48
			v47.tokens = v37.tokens or v37.capsules
			v47.gems = v41
			v47.at = p34
			v47.kind = v38
			v45[v46] = v47
			v36.revision = v36.revision + 1
			return v36, v41, v38, v37
		end
	end
	return nil, "INVALID RECEIPT"
end
function v_u_4.PassUnknown(p49, p50) -- name: PassUnknown
	-- upvalues: (copy) v_u_3
	if v_u_3.IsKey(p50) then
		return v_u_3.Unknown(p49, p50)
	end
	local v51 = p50 ~= nil and not (p49.giftPasses or {})[p50]
	if v51 then
		local v52 = (p49.entitlements or {})[p50]
		v51 = type(v52) ~= "boolean"
	end
	return v51
end
function v_u_4.PassCovered(p53, p54) -- name: PassCovered
	-- upvalues: (copy) v_u_3
	if v_u_3.IsKey(p54) then
		return v_u_3.Covered(p53, p54)
	end
	local v55
	if p54 == nil then
		v55 = false
	else
		v55 = (p53.giftPasses or {})[p54] == true and true or (p53.entitlements or {})[p54] == true
	end
	return v55
end
function v_u_4.CanGiftLucky(p56) -- name: CanGiftLucky
	local v57
	if p56 == nil or p56.paidRandomAllowed ~= true then
		v57 = false
	else
		v57 = p56.paidTradingAllowed == true
	end
	return v57
end
function v_u_4.Redeem(p58, p59, p60) -- name: Redeem
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_2
	local v61 = v_u_4.Find(v_u_1.gifts, p59)
	if not v61 then
		return nil, "UNKNOWN GIFT"
	end
	local v62 = v_u_4.Vouchers(p58, p59)[1]
	if not v62 then
		return nil, "NO UNSENT VOUCHER"
	end
	if v61.lucky then
		local v63 = p58.giftVouchers[v62]
		local v64, v65
		if p58.entitlements and p58.entitlements.dropBlocked then
			v64 = nil
			v65 = "LUCKY IS UNAVAILABLE FOR THIS ACCOUNT"
		elseif type(p60) == "number" and (p60 >= 0 and (p60 == p60 and p60 < (1 / 0))) then
			p58.luckyUntil = v_u_2.extend(p58, p60, v_u_2.voucherHours(v63))
			v64 = true
			v65 = nil
		else
			v64 = nil
			v65 = "INVALID GIFT"
		end
		if not v64 then
			return nil, v65
		end
	elseif v61.pass then
		if v_u_4.PassUnknown(p58, v61.pass) then
			return nil, "CHECKING YOUR PASSES / TRY AGAIN SHORTLY"
		end
		if v_u_4.PassCovered(p58, v61.pass) then
			return nil, "YOU ALREADY HAVE THIS PASS"
		end
		p58.giftPasses[v61.pass] = true
		v_u_4.CreditSkinBonus(p58, v61.pass, true)
	else
		local v66 = v_u_4.Find(v_u_1.bundles, v61.bundle)
		if not v66 then
			return nil, "UNKNOWN BUNDLE"
		end
		if v66.once and (p58.bundles[v66.key] or 0) > 0 then
			return nil, "BUNDLE ALREADY OWNED"
		end
		v_u_4.GrantBundle(p58, v66)
	end
	p58.giftVouchers[v62] = nil
	return true
end
function v_u_4.Prepare(p67, p68, p69, p70, p71) -- name: Prepare
	-- upvalues: (copy) v_u_4, (copy) v_u_9, (copy) v_u_1, (copy) v_u_2
	if type(p69) == "number" and (p69 % 1 == 0 and (p69 >= 1 and p69 ~= p67.userId)) then
		local v72 = v_u_4.Init((v_u_9(p67)))
		local v73 = v72.giftOutbox[p68]
		if v73 then
			if v73.to == p69 then
				return v72, v73
			else
				return nil, "THIS GIFT ALREADY HAS A RECIPIENT"
			end
		else
			local v74 = v72.giftVouchers[p68]
			if not (v74 and v_u_4.Find(v_u_1.gifts, v74.key)) then
				return nil, "NO UNSENT GIFT"
			end
			local v75 = {
				["id"] = p71 or p68,
				["key"] = v74.key,
				["from"] = v72.userId,
				["to"] = p69,
				["at"] = p70
			}
			if v74.key == "gp_lucky" then
				v75.luckyHours = v_u_2.voucherHours(v74)
			end
			v72.giftVouchers[p68] = nil
			v72.giftOutbox[p68] = v75
			v72.revision = v72.revision + 1
			return v72, v75
		end
	else
		return nil, "CHOOSE ANOTHER PLAYER"
	end
end
function v_u_4.Receive(p76, p77, p78) -- name: Receive
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_9, (copy) v_u_2, (copy) v_u_3
	if type(p77) ~= "table" then
		return nil, "INVALID GIFT"
	end
	local v79 = p77.id
	if type(v79) ~= "string" or p77.to ~= p76.userId then
		return nil, "INVALID GIFT"
	end
	local v80 = v_u_4.Find(v_u_1.gifts, p77.key)
	if not v80 then
		return nil, "UNKNOWN GIFT"
	end
	local v81 = v_u_4.Init((v_u_9(p76)))
	if v81.giftReceived[p77.id] then
		return v81, false
	end
	if not v80.lucky then
		if v80.pass then
			if (v_u_3.IsKey(v80.pass) or (v80.pass == "blue2" or (v80.pass == "crownDuo" or (v80.pass == "oni" or v80.pass == "satan")))) and v_u_4.PassUnknown(v81, v80.pass) then
				return nil, "CHECKING YOUR PASSES / TRY AGAIN SHORTLY"
			end
			if v_u_4.PassCovered(v81, v80.pass) then
				v81.giftVouchers[p77.id] = {
					["key"] = p77.key,
					["at"] = p78
				}
			else
				v81.giftPasses[v80.pass] = true
				v_u_4.CreditSkinBonus(v81, v80.pass, true)
			end
		else
			local v82 = v_u_4.Find(v_u_1.bundles, v80.bundle)
			if not v82 then
				return nil, "UNKNOWN BUNDLE"
			end
			if v82.once and (v81.bundles[v82.key] or 0) > 0 then
				v81.giftVouchers[p77.id] = {
					["key"] = p77.key,
					["at"] = p78
				}
			else
				v_u_4.GrantBundle(v81, v82)
			end
		end
		v81.giftReceived[p77.id] = {
			["from"] = p77.from,
			["key"] = p77.key,
			["at"] = p78
		}
		v81.revision = v81.revision + 1
		return v81, true
	end
	if p77.id == "" then
		return nil, "INVALID GIFT"
	end
	local v83 = p77.from
	if type(v83) ~= "number" or (p77.from <= 0 or (p77.from % 1 ~= 0 or p77.from == v81.userId)) then
		return nil, "INVALID GIFT"
	end
	local v84, v85
	if v81.entitlements and v81.entitlements.dropBlocked then
		v84 = nil
		v85 = "LUCKY IS UNAVAILABLE FOR THIS ACCOUNT"
	elseif type(p78) == "number" and (p78 >= 0 and (p78 == p78 and p78 < (1 / 0))) then
		v81.luckyUntil = v_u_2.extend(v81, p78, v_u_2.voucherHours(p77))
		v84 = true
		v85 = nil
	else
		v84 = nil
		v85 = "INVALID GIFT"
	end
	if not v84 then
		return nil, v85
	end
	v81.giftReceived[p77.id] = {
		["from"] = p77.from,
		["key"] = p77.key,
		["at"] = p78
	}
	v81.revision = v81.revision + 1
	return v81, true
end
return v_u_4
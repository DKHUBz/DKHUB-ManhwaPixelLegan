-- Path : ReplicatedStorage.ManhwaPixel.AuctionBook
local v_u_1 = {
	["Level"] = 50,
	["BidLimit"] = 10,
	["SellerLimit"] = 5
}
local function v_u_7(p2, p3) -- name: activeCooldowns
	local v4 = {}
	local v5 = p2.auctionNextAt
	if type(v5) == "number" and p3 < v5 then
		table.insert(v4, v5)
	end
	for _, v6 in ipairs(p2.auctionSlotCooldowns or {}) do
		if type(v6) ~= "number" or p3 >= v6 then
			continue
		end
		table.insert(v4, v6)
	end
	table.sort(v4)
	return v4
end
function v_u_1.SellerSlots(p8, p9) -- name: SellerSlots
	-- upvalues: (copy) v_u_7, (copy) v_u_1
	local v10 = 0
	for _, v11 in pairs(p8.auctionTickets or {}) do
		if v11 ~= "seller" then
			continue
		end
		v10 = v10 + 1
	end
	local v12 = v_u_7(p8, p9)
	local v13 = v_u_1.SellerLimit - v10 - #v12
	return math.max(0, v13), v10, #v12, v12[1]
end
function v_u_1.SettleSlot(p14, p15, p16) -- name: SettleSlot
	-- upvalues: (copy) v_u_7
	local v17 = v_u_7(p14, p16)
	if p16 < p15 then
		table.insert(v17, p15)
	end
	p14.auctionSlotCooldowns = #v17 > 0 and v17 and v17 or nil
	p14.auctionNextAt = nil
end
v_u_1.MaxPrice = 1000000000
v_u_1.Extension = 15
v_u_1.TaxPercent = 10
v_u_1.Cooldown = 900
v_u_1.Durations = {
	15,
	30,
	60,
	120
}
function v_u_1.Fee(p18, p19) -- name: Fee
	return p19 == "stack" and 500 or (p18 >= 6 and p19 == "pet" and 25000 or (p18 >= 5 and 10000 or (p18 == 4 and 2500 or 500)))
end
function v_u_1.Minimum(p20) -- name: Minimum
	if not p20.winner then
		return p20.start
	end
	local v21 = p20.price * 1.1 - 1e-7
	return math.ceil(v21)
end
function v_u_1.BidAt(p22, p23) -- name: BidAt
	if not p22.winner then
		return p23 == 1 and p22.start or nil
	end
	local v24 = p22.price * (10 + p23) / 10
	return math.ceil(v24)
end
function v_u_1.BidAllowed(p25, p26) -- name: BidAllowed
	-- upvalues: (copy) v_u_1
	for v27 = 1, 3 do
		if v_u_1.BidAt(p25, v27) ~= p26 or p26 == nil then
			continue
		end
		return true
	end
	return false
end
function v_u_1.IsMail(p28) -- name: IsMail
	return p28.closed and true or false or (p28.credit or 0) > 0
end
function v_u_1.Snapshot(p29, p30, p31) -- name: Snapshot
	-- upvalues: (copy) v_u_1
	local v32 = p29.stall or (p29.closed or p29.endsAt <= p31)
	return {
		["id"] = p29.id,
		["seller"] = p29.seller,
		["name"] = p29.name,
		["username"] = p29.username,
		["offer"] = p29.offer,
		["start"] = p29.start,
		["buyout"] = p29.buyout,
		["price"] = p29.price,
		["taxPercent"] = p29.taxPercent or 2,
		["minimum"] = v_u_1.Minimum(p29),
		["endsAt"] = p29.endsAt,
		["closed"] = v32,
		["cancelled"] = p29.cancelled,
		["winner"] = p29.winner,
		["credit"] = p29.credits[tostring(p30)] or 0,
		["owner"] = p29.seller == p30,
		["leading"] = p29.winner == p30
	}
end
local function v_u_41(p33, p34, p35) -- name: settle
	-- upvalues: (copy) v_u_1
	local v36 = tostring(p34)
	p35.gems = p33.credits[v36] or 0
	p33.credits[v36] = nil
	if p33.closed and (p34 == p33.seller and not p33.sellerPaid) then
		if p33.winner then
			local v37 = p35.gems
			local v38 = p33.price
			local v39 = p33.price * (p33.taxPercent or 2) / 100
			p35.gems = v37 + (v38 - math.ceil(v39))
		else
			p35.item = p33.offer
		end
		if not (p33.cancelled or p33.stall) then
			p35.nextListAt = (p33.closedAt or p33.endsAt) + v_u_1.Cooldown
		end
		p33.sellerPaid = true
	end
	if p33.closed and (p34 == p33.winner and not p33.itemPaid) then
		p35.item = p33.offer
		p33.itemPaid = true
	end
	local v40
	if p33.closed then
		v40 = nil
	else
		v40 = p34 == p33.seller and "seller" or (p34 == p33.winner and "bidder" or nil)
	end
	p35.ticket = v40
end
function v_u_1.Apply(p42, p43, p44) -- name: Apply
	-- upvalues: (copy) v_u_1, (copy) v_u_41
	local v45 = p43.uid
	local v46 = p43.uid
	local v47 = tostring(v46)
	if not p42 then
		local v48 = p43.kind == "list"
		assert(v48, "MISSING AUCTION")
		p42 = {
			["id"] = nil,
			["stall"] = nil,
			["seller"] = nil,
			["name"] = nil,
			["username"] = nil,
			["offer"] = nil,
			["start"] = nil,
			["buyout"] = nil,
			["taxPercent"] = nil,
			["endsAt"] = nil,
			["price"] = 0,
			["credits"] = nil,
			["actions"] = nil,
			["id"] = p43.id,
			["stall"] = p43.stall,
			["seller"] = v45,
			["name"] = p43.name,
			["username"] = p43.username,
			["offer"] = p43.offer,
			["start"] = p43.start,
			["buyout"] = p43.buyout,
			["taxPercent"] = p43.taxPercent or (p43.hours and 2 or v_u_1.TaxPercent),
			["endsAt"] = p43.created + 60 * (p43.minutes or 60 * p43.hours),
			["credits"] = {},
			["actions"] = {}
		}
	end
	local v49 = p42.actions[v47]
	if v49 and v49.seq >= p43.seq then
		return p42
	end
	if p42.stall or p42.endsAt <= p44 then
		p42.closed = true
	end
	local v50 = {
		["seq"] = nil,
		["ok"] = true,
		["gems"] = 0,
		["seq"] = p43.seq
	}
	if p43.kind == "list" then
		v50.ticket = "seller"
		v50.message = "AUCTION LISTED"
	elseif p43.kind == "bid" or p43.kind == "buy" then
		local v51 = p42.winner == v45 and (p42.price or 0) or 0
		local v52 = p43.amount
		local v53 = nil
		local v54
		if p42.closed then
			v54 = "AUCTION HAS ENDED"
		elseif v45 == p42.seller then
			v54 = "THIS IS YOUR LISTING"
		elseif v51 == p43.prior and v52 - v51 == p43.held then
			if p43.kind == "buy" then
				v54 = (not p42.buyout or v52 ~= p42.buyout) and "BUYOUT UNAVAILABLE" or v53
			else
				v54 = v51 > 0 and "YOU ALREADY HOLD THE TOP BID" or (not v_u_1.BidAllowed(p42, v52) and "A HIGHER BID ARRIVED" or (p42.buyout and p42.buyout <= v52 and "USE BUY NOW AT THE BUYOUT PRICE" or v53))
			end
		else
			v54 = "THE TOP BID CHANGED"
		end
		if v54 then
			v50.ok = false
			v50.message = v54
			v50.gems = p43.held
		else
			if p42.winner and v51 == 0 then
				local v55 = p42.winner
				local v56 = tostring(v55)
				p42.credits[v56] = (p42.credits[v56] or 0) + p42.price
			end
			p42.winner = v45
			p42.price = v52
			if p43.kind == "buy" then
				p42.closed = true
				p42.closedAt = p44
			else
				local v57 = p42.endsAt
				local v58 = p44 + v_u_1.Extension
				p42.endsAt = math.max(v57, v58)
			end
			v50.ticket = "bidder"
			v50.message = p42.closed and "WON / COLLECT IN MAIL" or "BID ACCEPTED"
		end
	elseif p43.kind == "cancel" then
		if v45 == p42.seller and not (p42.winner or p42.closed) then
			p42.closed = true
			p42.cancelled = true
			v_u_41(p42, v45, v50)
			v50.message = "CANCELLED / ITEM RETURNED"
		else
			v50.ok = false
			v50.message = "CANCEL BEFORE THE FIRST BID"
		end
	elseif p43.kind == "claim" then
		v_u_41(p42, v45, v50)
		v50.message = "AUCTION ACCOUNT UPDATED"
	else
		error("UNKNOWN AUCTION OPERATION")
	end
	p42.actions[v47] = v50
	return p42
end
return v_u_1
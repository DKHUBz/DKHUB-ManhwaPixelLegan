-- Path : ReplicatedStorage.ManhwaPixel.AuctionServer
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.MarketItems)
local v_u_3 = require(script.Parent.AuctionBook)
local v_u_4 = {}
v_u_4.__index = v_u_4
function v_u_4.new(p5, p6, p7) -- name: new
	-- upvalues: (copy) v_u_4
	local v8 = v_u_4
	return setmetatable({
		["store"] = p5,
		["sessions"] = p6,
		["backend"] = p7,
		["cache"] = {}
	}, v8)
end
function v_u_4.SyncPolicy(p9) -- name: SyncPolicy
	local v10 = p9.p
	if v10 then
		v10 = p9.p.entitlements
	end
	if not v10 or p9.paidRandomAllowed == nil then
		return false
	end
	local v11 = not p9.paidRandomAllowed
	if v10.dropBlocked == v11 and not v10.dropChecking then
		return false
	end
	v10.dropBlocked = v11
	v10.dropChecking = nil
	p9.dirty = true
	return true
end
function v_u_4.RefreshPolicy(p_u_12, p_u_13, p_u_14, p15) -- name: RefreshPolicy
	-- upvalues: (copy) v_u_4
	local v_u_16
	if p15 == true then
		v_u_16 = p_u_14.paidTradingAllowed ~= true
	else
		v_u_16 = false
	end
	if p_u_12.policy and (p_u_12.sessions[p_u_13] == p_u_14 and (not p_u_14.releasing and (not p_u_14.policyBusy and (not p_u_14.policyResolved or v_u_16)))) then
		if v_u_16 then
			if os.clock() < (p_u_14.tradeRefreshAfter or 0) then
				return
			end
			p_u_14.tradeRefreshAfter = os.clock() + 15
		end
		if (p_u_14.nextPolicyCheck or 0) <= os.clock() then
			p_u_14.policyBusy = true
			if p_u_14.paidTradingAllowed == nil or v_u_16 then
				p_u_14.dirty = true
			end
			local v_u_17 = (v_u_16 or not p_u_14.policyTried) and 3 or 1
			p_u_14.policyTried = true
			task.spawn(function()
				-- upvalues: (copy) v_u_17, (copy) p_u_12, (copy) p_u_13, (copy) p_u_14, (ref) v_u_4, (copy) v_u_16
				for v18 = 1, v_u_17 do
					if p_u_12.sessions[p_u_13] ~= p_u_14 or p_u_14.releasing then
						return
					end
					local function v19()
						-- upvalues: (ref) p_u_12, (ref) p_u_13
						return p_u_12.policy:GetPolicyInfoForPlayerAsync(p_u_13)
					end
					local v20, v21 = pcall(v19)
					if p_u_12.sessions[p_u_13] ~= p_u_14 or p_u_14.releasing then
						return
					end
					if v20 and type(v21) == "table" then
						local v22 = v21.IsPaidItemTradingAllowed
						if type(v22) == "boolean" then
							p_u_14.paidTradingAllowed = v21.IsPaidItemTradingAllowed
						end
						local v23 = v21.ArePaidRandomItemsRestricted
						if type(v23) == "boolean" then
							p_u_14.paidRandomAllowed = not v21.ArePaidRandomItemsRestricted
							v_u_4.SyncPolicy(p_u_14)
						end
						p_u_14.dirty = true
						local v24 = v21.IsPaidItemTradingAllowed
						if type(v24) == "boolean" and p_u_14.paidRandomAllowed ~= nil then
							p_u_14.policyResolved = true
							p_u_14.policyBusy = nil
							p_u_14.nextPolicyCheck = nil
							return
						end
					end
					if v18 >= v_u_17 then
						continue
					end
					task.wait(v18)
				end
				p_u_14.policyBusy = nil
				local v25 = p_u_14.paidRandomAllowed == nil
				p_u_14.nextPolicyCheck = os.clock() + (v25 and 5 or 15)
				if v25 then
					task.delay(5.1 + math.random() * 2, function()
						-- upvalues: (ref) p_u_12, (ref) p_u_13, (ref) p_u_14
						p_u_12:RefreshPolicy(p_u_13, p_u_14)
					end)
				end
				if p_u_14.paidTradingAllowed == nil or v_u_16 then
					p_u_14.dirty = true
				end
			end)
		end
	else
		return
	end
end
function v_u_4.Stores(p26) -- name: Stores
	if not p26.backend then
		local v27 = game:GetService("DataStoreService")
		local v28 = require(script.Parent.StoreScope)
		p26.backend = {
			["records"] = v27:GetDataStore("ManhwaPixel_Auctions_v1", v28),
			["index"] = v27:GetOrderedDataStore("ManhwaPixel_AuctionExpiry_v1", v28)
		}
	end
	return p26.backend
end
local function v_u_33(p29) -- name: group
	-- upvalues: (copy) v_u_1
	if p29.kind == "gear" then
		return "g:" .. p29.item.def .. ":" .. p29.item.level .. ":" .. v_u_1.Grade(p29.item.q or 0)
	end
	if p29.kind ~= "pet" then
		return "i:" .. p29.id
	end
	local v30 = v_u_1.PetVariant(p29.item)
	local v31 = p29.item.stars or 0
	local v32 = p29.item.shiny == true
	return "p:" .. v30 .. ":" .. v31 .. ":" .. tostring(v32)
end
function v_u_4.History(p34) -- name: History
	if not p34.history then
		p34.history = game:GetService("MemoryStoreService"):GetHashMap("MPL_ClosedAuctions_v1_" .. require(script.Parent.StoreScope))
	end
	return p34.history
end
function v_u_4.RecordSale(p35, p_u_36, p_u_37) -- name: RecordSale
	-- upvalues: (copy) v_u_33
	if p_u_36.closed and (p_u_36.winner and not (p_u_36.cancelled or p_u_36.stall)) then
		local v_u_38 = p_u_36.closedAt or p_u_36.endsAt
		if v_u_38 and v_u_38 >= p_u_37 - 604800 then
			local v39 = v_u_33(p_u_36.offer)
			p35:History():UpdateAsync(v39, function(p40)
				-- upvalues: (copy) p_u_37, (copy) p_u_36, (copy) v_u_38
				local v41 = {}
				for _, v42 in ipairs(p40 or {}) do
					if v42.at < p_u_37 - 604800 or v42.id == p_u_36.id then
						continue
					end
					table.insert(v41, v42)
				end
				local v43 = {
					["id"] = p_u_36.id,
					["at"] = v_u_38
				}
				local v44 = p_u_36.price
				local v45 = p_u_36.offer.count or 1
				v43.price = v44 / math.max(1, v45)
				table.insert(v41, v43)
				table.sort(v41, function(p46, p47)
					local v48
					if p46.at > p47.at then
						v48 = true
					elseif p46.at == p47.at then
						v48 = p46.id < p47.id
					else
						v48 = false
					end
					return v48
				end)
				while #v41 > 20 do
					table.remove(v41)
				end
				return v41
			end, 604800)
		end
	else
		return
	end
end
function v_u_4.Average(p49, p50, p51) -- name: Average
	-- upvalues: (copy) v_u_33
	local v52 = 0
	local v53 = 0
	for _, v54 in ipairs(p49:History():GetAsync((v_u_33(p50))) or {}) do
		if v54.at < p51 - 604800 then
			continue
		end
		v52 = v52 + v54.price
		v53 = v53 + 1
	end
	local v55 = {
		["samples"] = v53
	}
	local v56
	if v53 > 0 then
		local v57 = v52 / v53 + 0.5
		v56 = math.floor(v57) or nil
	else
		v56 = nil
	end
	v55.average = v56
	return v55
end
function v_u_4.Browse(p_u_58, p_u_59, p_u_60, p_u_61, p62) -- name: Browse
	-- upvalues: (copy) v_u_3
	local v_u_63 = os.time()
	local v_u_64 = p_u_58:Stores()
	local v_u_65 = {}
	local v66 = false
	local v_u_67 = nil
	if p_u_61 then
		for v68 in pairs(p_u_59.auctionTickets or {}) do
			table.insert(v_u_65, v68)
		end
		table.sort(v_u_65)
	else
		local v69
		if type(p_u_60) == "number" and (p_u_60 % 1 == 0 and p_u_60 >= 1) then
			v69 = p_u_60 <= 500
		else
			v69 = false
		end
		if not v69 then
			return nil, "INVALID AUCTION PAGE"
		end
		v_u_67 = p_u_60 > 1 and p62 or p_u_58.cache
		if not v_u_67 or (not v_u_67.pages or p_u_60 == 1 and v_u_63 - v_u_67.at >= 20) then
			v_u_67 = {
				["pages"] = {},
				["cursor"] = v_u_64.index:GetSortedAsync(true, 12, v_u_63 + 1),
				["at"] = v_u_63
			}
			p_u_58.cache = v_u_67
		end
		if #v_u_67.pages + 1 < p_u_60 then
			return nil, "REFRESH THE AUCTION DIRECTORY"
		end
		if not v_u_67.pages[p_u_60] then
			if v_u_67.busy then
				return nil, "REFRESH IN A MOMENT"
			end
			v_u_67.busy = true
			local v73, v74 = pcall(function()
				-- upvalues: (copy) p_u_60, (ref) v_u_67
				if p_u_60 > 1 then
					if v_u_67.cursor.IsFinished then
						v_u_67.pages[p_u_60] = {
							["ids"] = nil,
							["more"] = false,
							["ids"] = {}
						}
						return
					end
					v_u_67.cursor:AdvanceToNextPageAsync()
				end
				local v70 = {}
				for _, v71 in ipairs(v_u_67.cursor:GetCurrentPage()) do
					local v72 = v71.key
					table.insert(v70, v72)
				end
				v_u_67.pages[p_u_60] = {
					["ids"] = v70,
					["more"] = not v_u_67.cursor.IsFinished
				}
			end)
			v_u_67.busy = false
			if not v73 then
				error(v74)
			end
		end
		v_u_65 = v_u_67.pages[p_u_60].ids
		v66 = v_u_67.pages[p_u_60].more
	end
	local v_u_75 = {}
	p_u_58.pendingReads = p_u_58.pendingReads or {}
	local function v_u_81(p_u_76) -- name: read
		-- upvalues: (copy) p_u_58, (copy) v_u_64
		local v77 = p_u_58.pendingReads[p_u_76]
		if v77 then
			while not v77.finished do
				task.wait()
			end
		else
			v77 = {}
			p_u_58.pendingReads[p_u_76] = v77
			local function v78()
				-- upvalues: (ref) v_u_64, (copy) p_u_76
				return v_u_64.records:GetAsync(p_u_76)
			end
			local v79, v80 = pcall(v78)
			v77.ok = v79
			v77.record = v80
			v77.finished = true
			p_u_58.pendingReads[p_u_76] = nil
		end
		if not v77.ok then
			error(v77.record)
		end
		return v77.record
	end
	local v_u_82 = 0
	local v83 = 0
	local v_u_84 = false
	local function v_u_91() -- name: worker
		-- upvalues: (ref) v_u_84, (ref) v_u_82, (ref) v_u_65, (copy) v_u_81, (copy) p_u_61, (copy) v_u_63, (copy) v_u_75, (ref) v_u_3, (copy) p_u_59
		while not v_u_84 do
			v_u_82 = v_u_82 + 1
			local v85 = v_u_65[v_u_82]
			if not v85 then
				return
			end
			local v86 = v_u_81(v85)
			if not v86 or not p_u_61 and (v86.stall or (v86.closed or v_u_63 >= v86.endsAt)) then
				continue
			end
			local v87 = v_u_75
			local v88 = v_u_3.Snapshot
			local v89 = p_u_59.userId
			local v90 = v_u_63
			table.insert(v87, v88(v86, v89, v90))
		end
	end
	local v92 = #v_u_65
	local v_u_93 = v_u_84
	for _ = 1, math.min(3, v92) do
		local v_u_94 = v83 + 1
		task.spawn(function()
			-- upvalues: (copy) v_u_91, (ref) v_u_93, (ref) v_u_94
			local v95 = v_u_91
			if not pcall(v95) then
				v_u_93 = true
			end
			v_u_94 = v_u_94 - 1
		end)
		v83 = v_u_94
	end
	while v83 > 0 do
		task.wait()
	end
	if v_u_93 then
		return nil, "AUCTION SERVICE UNAVAILABLE / RETRY"
	end
	table.sort(v_u_75, function(p96, p97)
		local v98
		if p96.endsAt < p97.endsAt then
			v98 = true
		elseif p96.endsAt == p97.endsAt then
			v98 = p96.id < p97.id
		else
			v98 = false
		end
		return v98
	end)
	return {
		["rows"] = v_u_75,
		["page"] = p_u_60,
		["more"] = v66,
		["now"] = v_u_63
	}, nil, v_u_67
end
local function v_u_113(p99, p100, p101, p102, p103) -- name: remember
	-- upvalues: (copy) v_u_3
	local v104 = p99.mailChecks or {}
	p99.mailChecks = v104
	local v105 = v104[p100] == true
	local v106, v107
	if (p99.p.auctionTickets or {})[p100] then
		if p101 and v_u_3.IsMail(p101) then
			v104[p100] = true
			if p99.clearingRefund == p100 then
				p99.clearingRefund = nil
			end
			v106 = v104[p100] == true
			if v105 ~= v106 then
				v107 = (p99.mailCount or 0) + (v106 and 1 or -1)
				p99.mailCount = math.max(0, v107)
				p99.dirty = true
			end
			return
		elseif v105 and not p103 then
			v106 = v104[p100] == true
			if v105 ~= v106 then
				v107 = (p99.mailCount or 0) + (v106 and 1 or -1)
				p99.mailCount = math.max(0, v107)
				p99.dirty = true
			end
		else
			local v108
			if p101 then
				local v109 = p102 + 1
				local v110 = p101.endsAt
				local v111 = p102 + 60
				local v112 = math.min(v110, v111)
				v108 = math.max(v109, v112)
				if v108 then
					v104[p100] = v108
				else
					v108 = p102 + 60
					v104[p100] = v108
				end
			else
				v108 = p102 + 60
				v104[p100] = v108
			end
			v106 = v104[p100] == true
			if v105 ~= v106 then
				v107 = (p99.mailCount or 0) + (v106 and 1 or -1)
				p99.mailCount = math.max(0, v107)
				p99.dirty = true
			end
		end
	else
		v104[p100] = nil
		v106 = v104[p100] == true
		if v105 ~= v106 then
			v107 = (p99.mailCount or 0) + (v106 and 1 or -1)
			p99.mailCount = math.max(0, v107)
			p99.dirty = true
		end
		return
	end
end
function v_u_4.PollMail(p114, p115, p116) -- name: PollMail
	-- upvalues: (copy) v_u_3, (copy) v_u_113
	if p116.mailReading or (p116.releasing or (p116.tx or (p116.p.auctionPending or (p116.p.level < v_u_3.Level or p114.sessions[p115] ~= p116)))) then
		return
	else
		local v117 = p116.p.auctionTickets
		if v117 and next(v117) then
			local v118 = os.time()
			local v_u_119 = p116.mailChecks or {}
			local v120 = {}
			for v121 in pairs(v117) do
				local v122 = v_u_119[v121]
				if v122 == true or v122 and v122 > v118 then
					continue
				end
				table.insert(v120, v121)
			end
			if #v120 == 0 then
				return
			else
				table.sort(v120, function(p123, p124)
					-- upvalues: (copy) v_u_119
					return (v_u_119[p123] or 0) < (v_u_119[p124] or 0)
				end)
				local v125 = #v120
				local v126 = {}
				for v127 = 1, math.min(3, v125) do
					v126[v120[v127]] = v117[v120[v127]]
				end
				p116.mailReading = true
				local v128 = p116.mailEpoch
				local v129 = p114.Browse
				local v130 = {
					["userId"] = p116.p.userId,
					["auctionTickets"] = v126
				}
				local v131, v132 = pcall(v129, p114, v130, 1, true)
				p116.mailReading = nil
				if p114.sessions[p115] == p116 and (not p116.releasing and p116.mailEpoch == v128) then
					if v131 and v132 then
						for _, v133 in ipairs(v132.rows) do
							v_u_113(p116, v133.id, v133, v118)
							v126[v133.id] = nil
						end
					end
					for v134 in pairs(v126) do
						v_u_113(p116, v134, nil, v118)
					end
				end
			end
		else
			return
		end
	end
end
local function v_u_167(p135, p136, p137, p138, p139, p140) -- name: reserve
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v141 = {
		["uid"] = p135.userId,
		["seq"] = (p135.auctionSeq or 0) + 1,
		["request"] = p140,
		["created"] = os.time()
	}
	local v142 = (p135.auctionTickets or {})[p136]
	if p137 == "AuctionList" then
		local v143, _, v144 = v_u_3.SellerSlots(p135, v141.created)
		if v143 == 0 then
			local v145 = nil
			if v144 > 0 then
				return v145, "NO FREE SLOTS / WAIT FOR COOLDOWN"
			else
				return v145, "ALL SELLING SLOTS FULL / CHECK MAIL"
			end
		else
			local v146, v147 = v_u_2.Quote(p135, p138.offer)
			if not v146 then
				return nil, v147
			end
			local v148 = p138.start
			local v149 = p138.buyout or 0
			local v150 = v_u_3.MaxPrice
			local v151
			if type(v148) == "number" and (v148 % 1 == 0 and v148 >= 1) then
				v151 = v148 <= v150
			else
				v151 = false
			end
			if v151 then
				local v152 = v_u_3.MaxPrice
				local v153
				if type(v149) == "number" and (v149 % 1 == 0 and v149 >= 0) then
					v153 = v149 <= v152
				else
					v153 = false
				end
				if v153 and (v149 == 0 or v149 >= v148) then
					local v154 = p138.minutes
					if not v154 then
						local v155 = p138.hours
						if type(v155) == "number" and (v155 % 1 == 0 and v155 >= 1) then
							v154 = v155 <= 2
						else
							v154 = false
						end
						if v154 then
							v154 = p138.hours * 60
						end
					end
					if not table.find(v_u_3.Durations, v154) then
						return nil, "CHOOSE 15, 30, 60 OR 120 MINUTES"
					end
					local v156 = v_u_3.Fee(v146.rarity, v146.kind)
					if p135.gems < v156 then
						return nil, "INSUFFICIENT GEMS FOR LISTING FEE"
					end
					v141.id = game:GetService("HttpService"):GenerateGUID(false)
					v141.kind = "list"
					v141.offer = v146
					v141.start = v148
					v141.buyout = v149 > 0 and v149 and v149 or nil
					v141.minutes = v154
					v141.taxPercent = v_u_3.TaxPercent
					local v157, v158 = v_u_2.Take(p135, v146)
					if not v157 then
						return nil, v158
					end
					p135.gems = p135.gems - v156
					return v141
				end
			end
			return nil, "INVALID STARTING BID OR BUYOUT"
		end
	else
		if type(p136) ~= "string" or (#p136 ~= 36 or not p136:match("^[%da-fA-F%-]+$")) then
			return nil, "INVALID LISTING"
		end
		if p137 == "AuctionClaim" or p137 == "AuctionCancel" then
			if not v142 or p137 == "AuctionCancel" and v142 ~= "seller" then
				return nil, "NO AUCTION TICKET"
			end
			v141.kind = p137 == "AuctionClaim" and "claim" or "cancel"
			v141.id = p136
			return v141
		end
		if p137 ~= "AuctionBid" and p137 ~= "AuctionBuy" then
			return nil, "UNKNOWN AUCTION REQUEST"
		end
		if not v142 then
			local v159 = p135.auctionTickets
			local v160 = 0
			for _, v161 in pairs(v159 or {}) do
				if v161 ~= "bidder" then
					continue
				end
				v160 = v160 + 1
			end
			if v_u_3.BidLimit <= v160 then
				return nil, "COLLECT A REFUND OR FINISH AN ACTIVE BID"
			end
		end
		local v162 = p139.records:GetAsync(p136)
		if not v162 or (v162.closed or v162.endsAt <= os.time()) then
			return nil, "AUCTION HAS ENDED"
		end
		if v162.seller == p135.userId then
			return nil, "THIS IS YOUR LISTING"
		end
		local v163 = p137 == "AuctionBuy"
		if v162.stall then
			return nil, "LISTING RETIRED"
		end
		local v164 = v163 and v162.buyout or p138.amount
		if v163 and (not v162.buyout or p138.amount ~= v162.buyout) then
			return nil, "BUYOUT PRICE CHANGED"
		end
		local v165 = v_u_3.MaxPrice
		local v166
		if type(v164) == "number" and (v164 % 1 == 0 and v164 >= 1) then
			v166 = v164 <= v165
		else
			v166 = false
		end
		if not v166 then
			return nil, "INVALID BID"
		end
		if not v163 and (not v_u_3.BidAllowed(v162, v164) or v162.buyout and v162.buyout <= v164) then
			return nil, "BID CHANGED / REFRESH OR USE BUY NOW"
		end
		v141.prior = v162.winner == p135.userId and v162.price or 0
		if v141.prior > 0 and not v163 then
			return nil, "YOU ALREADY HOLD THE TOP BID"
		end
		v141.held = v164 - v141.prior
		if v141.held < 0 or p135.gems < v141.held then
			return nil, "INSUFFICIENT GEMS"
		end
		v141.amount = v164
		v141.kind = v163 and "buy" or "bid"
		v141.id = p136
		p135.gems = p135.gems - v141.held
		return v141
	end
end
function v_u_4.Complete(p_u_168, p169, p170) -- name: Complete
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_2, (copy) v_u_113
	local v171 = p170.p
	local v_u_172 = v171.auctionPending
	local v173 = p_u_168:Stores()
	if not p_u_168.store:Save(p169.UserId, v171, false) or p_u_168.sessions[p169] ~= p170 then
		return nil, "AUCTION RESERVATION WILL RETRY"
	end
	local v_u_174 = os.time()
	local v_u_176 = v173.records:UpdateAsync(v_u_172.id, function(p175)
		-- upvalues: (ref) v_u_3, (copy) v_u_172, (copy) v_u_174
		return v_u_3.Apply(p175, v_u_172, v_u_174)
	end)
	local v177
	if v_u_176 then
		local v178 = v_u_176.actions
		local v179 = p169.UserId
		v177 = v178[tostring(v179)]
	else
		v177 = v_u_176
	end
	if not v177 or v177.seq ~= v_u_172.seq then
		return nil, "AUCTION SERVICE WILL RETRY"
	end
	if v177.ok and (v_u_176.closed and v_u_176.winner) then
		task.defer(function()
			-- upvalues: (copy) p_u_168, (copy) v_u_176, (copy) v_u_174
			local v180 = p_u_168.RecordSale
			local v181 = p_u_168
			local v182 = v_u_176
			local v183 = v_u_174
			pcall(v180, v181, v182, v183)
		end)
	end
	local v_u_184 = v173.index
	if v177.ok and (not v_u_176.closed and (v_u_172.kind == "list" or v_u_172.kind == "bid")) then
		v_u_184:UpdateAsync(v_u_176.id, function(p185)
			-- upvalues: (copy) v_u_176
			local v186 = v_u_176.endsAt
			return math.max(p185 or 0, v186)
		end)
	elseif v_u_176.closed then
		pcall(function()
			-- upvalues: (copy) v_u_184, (copy) v_u_172
			v_u_184:RemoveAsync(v_u_172.id)
		end)
	end
	p_u_168.cache = {}
	if p_u_168.sessions[p169] ~= p170 then
		return nil, "AUCTION WILL RESUME ON REJOIN"
	end
	local v187 = v_u_1.DeepCopy(p170.p)
	v187.auctionTickets = v187.auctionTickets or {}
	if v177.ok then
		v187.auctionTickets[v_u_172.id] = v177.ticket
	end
	if v177.ok and v177.nextListAt then
		v_u_3.SettleSlot(v187, v177.nextListAt, v_u_174)
	end
	v187.gems = v187.gems + (v177.gems or 0)
	if v177.item and not v_u_2.Give(v187, v177.item) then
		v187.auctionVault = v187.auctionVault or {}
		v187.auctionVault[v_u_172.id] = v177.item
		v177.message = "BAG FULL / COLLECT FROM MAIL"
	end
	v187.auctionPending = nil
	v187.revision = v187.revision + 1
	v187.auctionLast = {
		["request"] = v_u_172.request,
		["ok"] = v177.ok,
		["message"] = v177.message
	}
	local v188
	if v_u_172.kind == "claim" and (v177.ok and v177.ticket == "bidder") then
		v188 = v_u_172.id or nil
	else
		v188 = nil
	end
	p170.clearingRefund = v188
	local v189 = p_u_168.store:Save(p169.UserId, v187, false)
	local v190 = p170.clearingRefund == v_u_172.id
	p170.clearingRefund = nil
	if not v189 then
		return nil, "AUCTION SETTLEMENT WILL RETRY"
	end
	p170.p = v187
	p170.dirty = true
	for _, v191 in pairs(p_u_168.sessions) do
		if v191 ~= p170 and not (v191.p.auctionTickets or {})[v_u_172.id] then
			continue
		end
		v191.mailEpoch = (v191.mailEpoch or 0) + 1
		local v192 = v_u_113
		local v193 = v_u_172.id
		local v194 = v_u_3.Snapshot(v_u_176, v191.p.userId, v_u_174)
		local v195
		if v191 == p170 then
			v195 = v190
		else
			v195 = false
		end
		v192(v191, v193, v194, v_u_174, v195)
	end
	return {
		["message"] = v177.message,
		["ok"] = v177.ok
	}
end
function v_u_4.Resume(p196, p197, p198) -- name: Resume
	if p198.p.auctionPending and (not p198.tx and (not p198.receiptBusy and (not p198.p.tradePending and p196.sessions[p197] == p198))) then
		p198.tx = true
		local v199 = p196.Complete
		local v200, v201 = pcall(v199, p196, p197, p198)
		p198.tx = false
		if not v200 then
			warn("Auction settlement is pending", v201)
		end
	end
end
function v_u_4.Handle(p_u_202, p_u_203, p_u_204, p_u_205, p_u_206, p_u_207) -- name: Handle
	-- upvalues: (copy) v_u_3, (copy) v_u_113, (copy) v_u_1, (copy) v_u_2, (copy) v_u_167
	if p_u_205 == "AuctionBrowse" or p_u_205 == "AuctionMine" then
		p_u_202:RefreshPolicy(p_u_203, p_u_204)
	end
	if p_u_205 == "AuctionPrice" then
		local v208 = p_u_204.marketSeen
		if v208 then
			v208 = p_u_204.marketSeen[p_u_206.id]
		end
		if not v208 or (p_u_204.p.level < v_u_3.Level or (p_u_204.quoteAt or 0) > os.clock()) then
			return {
				["samples"] = -1
			}
		end
		p_u_204.quoteAt = os.clock() + 0.6
		local v209 = p_u_202.Average
		local v210 = os.time
		local v211, v212 = pcall(v209, p_u_202, v208, v210())
		return v211 and v212 and v212 or {
			["samples"] = -1
		}
	end
	if p_u_205 == "AuctionBrowse" or p_u_205 == "AuctionMine" then
		if p_u_204.p.level < v_u_3.Level then
			return nil, "AUCTION HOUSE UNLOCKS AT LEVEL " .. v_u_3.Level
		end
		local v213, v214, v215 = p_u_202:Browse(p_u_204.p, p_u_206.page or 1, p_u_205 == "AuctionMine", p_u_204.marketCursor)
		if v213 and p_u_205 == "AuctionMine" then
			p_u_204.mailEpoch = (p_u_204.mailEpoch or 0) + 1
			for _, v216 in ipairs(v213.rows) do
				v_u_113(p_u_204, v216.id, v216, v213.now)
			end
		end
		if v213 and p_u_205 == "AuctionBrowse" then
			p_u_204.marketCursor = v213.more and v215 and v215 or nil
		end
		if v213 then
			if not p_u_204.marketSeen or (p_u_206.page or 1) == 1 then
				p_u_204.marketSeen = {}
			end
			for _, v217 in ipairs(v213.rows) do
				p_u_204.marketSeen[v217.id] = v217.offer
			end
		end
		return v213, v214
	end
	if p_u_204.p.auctionPending then
		return nil, "PREVIOUS AUCTION IS SETTLING / PLEASE RETRY"
	end
	if p_u_204.p.tradePending or (p_u_204.tx or p_u_204.receiptBusy) then
		return nil, "WAIT FOR THE CURRENT TRANSFER"
	end
	if p_u_204.p.auctionLast and p_u_204.p.auctionLast.request == p_u_207 then
		return p_u_204.p.auctionLast
	end
	if p_u_205 ~= "AuctionClaim" and (p_u_205 ~= "AuctionCollect" and p_u_205 ~= "AuctionCancel") then
		if p_u_204.p.level < v_u_3.Level then
			return nil, "AUCTION HOUSE UNLOCKS AT LEVEL " .. v_u_3.Level
		end
		if p_u_204.paidTradingAllowed == nil and p_u_202.policy then
			p_u_202:RefreshPolicy(p_u_203, p_u_204)
			if p_u_204.paidTradingAllowed == nil then
				return nil, "CHECKING TRADING PERMISSION / TRY AGAIN SHORTLY"
			end
		end
		if p_u_204.paidTradingAllowed ~= true then
			return nil, "TRADING IS UNAVAILABLE FOR THIS ACCOUNT"
		end
	end
	p_u_204.tx = true
	local function v224()
		-- upvalues: (ref) v_u_1, (copy) p_u_204, (copy) p_u_205, (copy) p_u_206, (ref) v_u_2, (copy) p_u_202, (copy) p_u_203, (ref) v_u_167, (copy) p_u_207
		local v218 = v_u_1.DeepCopy(p_u_204.p)
		if p_u_205 ~= "AuctionCollect" then
			local v219, v220 = v_u_167(v218, p_u_206.id, p_u_205, p_u_206, p_u_202:Stores(), p_u_207)
			if not v219 then
				return nil, v220
			end
			v219.name = p_u_203.DisplayName
			v219.username = p_u_203.Name
			v218.auctionSeq = v219.seq
			v218.auctionPending = v219
			v218.revision = v218.revision + 1
			p_u_204.p = v218
			p_u_204.dirty = true
			return p_u_202:Complete(p_u_203, p_u_204)
		end
		local v221 = v218.auctionVault
		if v221 then
			v221 = v218.auctionVault[p_u_206.id]
		end
		if not v221 then
			return nil, "NO ITEM TO COLLECT"
		end
		local v222, v223 = v_u_2.Give(v218, v221)
		if not v222 then
			return nil, v223
		end
		v218.auctionVault[p_u_206.id] = nil
		v218.revision = v218.revision + 1
		if not p_u_202.store:Save(p_u_203.UserId, v218, false) then
			return nil, "COULD NOT SAVE / RETRY"
		end
		p_u_204.p = v218
		p_u_204.dirty = true
		return {
			["message"] = "ITEM COLLECTED"
		}
	end
	local v225, v226, v227 = pcall(v224)
	p_u_204.tx = false
	if v225 then
		return v226, v227
	end
	warn("Auction service request", v226)
	return nil, "AUCTION SERVICE UNAVAILABLE / RETRY"
end
return v_u_4
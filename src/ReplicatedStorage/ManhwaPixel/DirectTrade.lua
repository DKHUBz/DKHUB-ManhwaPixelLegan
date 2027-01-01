-- Path : ReplicatedStorage.ManhwaPixel.DirectTrade
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.MarketItems)
local v_u_3 = {}
v_u_3.__index = v_u_3
function v_u_3.new(p4, p5, p6, p7, p8, p9) -- name: new
	-- upvalues: (copy) v_u_3
	local v10 = {
		["store"] = p4,
		["sessions"] = p5,
		["emit"] = p6,
		["journal"] = p7 or game:GetService("DataStoreService"):GetDataStore("ManhwaPixel_DirectTrades_v1", require(script.Parent.StoreScope)),
		["now"] = p8 or os.time,
		["guid"] = p9 or function()
			return game:GetService("HttpService"):GenerateGUID(false)
		end
	}
	local v11 = v_u_3
	return setmetatable(v10, v11)
end
local function v_u_18(p12, p13) -- name: partyOpen
	if p13.raidRoom then
		local v14 = p12.parties
		local v15
		if v14 then
			v15 = v14.rooms[p13.raidRoom]
		else
			v15 = v14
		end
		if v15 and (table.find(v15.ids, p13.p.userId) and not (v14.afkSeats and v14.afkSeats[v15])) then
			if v15.phase == "lobby" then
				local v16 = not p13.raidShared
				if v16 then
					v16 = not p13.b
				end
				return v16
			else
				local v17 = v15.phase == "result" and (v15.battle and v15.battle.done)
				if v17 then
					v17 = v15.battle.rewarded
				end
				return v17
			end
		else
			return false
		end
	else
		return not p13.raidShared
	end
end
local function v_u_23(p19, p20) -- name: available
	-- upvalues: (copy) v_u_1, (copy) v_u_18
	local v21 = p20 and not p20.resumeTicket and (p20.p.onboarding.done and ((p20.p.level or 1) >= v_u_1.TradeLevel and not p20.tx)) and (not (p20.receiptBusy or p20.p.tradePending or (p20.p.auctionPending or p20.p.guildWalletPending)) and (not (p20.releasing or p20.rejoining) and (not p20.afkSaving and v_u_18(p19, p20))))
	if v21 then
		local v22 = p20.b
		if v22 then
			if p20.b.mode == "duel" then
				v22 = not p20.b.done
			else
				v22 = false
			end
		end
		v21 = not v22
	end
	return v21
end
local function v_u_28(p24, p25) -- name: paidOK
	for _, v26 in ipairs(p25.players) do
		local v27 = p24.sessions[v26]
		if v27 and v27.paidTradingAllowed == true then
			continue
		end
		return false
	end
	return true
end
local function v_u_33(p29, p30) -- name: checkOffers
	-- upvalues: (copy) v_u_28, (copy) v_u_2
	if v_u_28(p29, p30) then
		return true
	end
	for _, v31 in ipairs(p30.offers) do
		for _, v32 in ipairs(v31) do
			if v_u_2.EarnedTradeItem(v32) then
				continue
			end
			return false
		end
	end
	return true
end
function v_u_3.Touch(p34, p35) -- name: Touch
	for _, v36 in ipairs(p35.players) do
		local v37 = p34.sessions[v36]
		if not v37 then
			continue
		end
		if p34.pushRoom and not v37.p.tradePending then
			p34.pushRoom(v36, v37)
		else
			v37.dirty = true
			p34.emit(v36, v37, true)
		end
	end
end
function v_u_3.Close(p38, p39, p40) -- name: Close
	for _, v41 in ipairs(p39.players) do
		local v42 = p38.sessions[v41]
		if not v42 or v42.tradeRoom ~= p39 then
			continue
		end
		v42.tradeRoom = nil
		v42.tradeNotice = {
			["id"] = p38.guid(),
			["message"] = p40
		}
	end
	p38:Touch(p39)
end
function v_u_3.State(p43, p44, p45) -- name: State
	-- upvalues: (copy) v_u_28
	local v46 = p45.tradeRoom
	p45.tradeSerial = (p45.tradeSerial or 0) + 1
	local v47 = {
		["serial"] = nil,
		["roomAccess"] = true,
		["pending"] = nil,
		["notice"] = nil,
		["allowed"] = nil,
		["serial"] = p45.tradeSerial,
		["pending"] = p45.p.tradePending ~= nil,
		["notice"] = p45.tradeNotice
	}
	local v48
	if p45.paidTradingAllowed == true then
		v48 = not v46 or v_u_28(p43, v46)
	else
		v48 = false
	end
	v47.allowed = v48
	if p45.paidTradingAllowed ~= true then
		v47.permission = p45.policyBusy and "checking" or (p45.paidTradingAllowed == false and "denied" or "retry")
		local v49 = (p45.nextPolicyCheck or 0) - os.clock()
		local v50 = math.ceil(v49)
		v47.retryIn = math.max(0, v50)
	end
	if not v46 then
		return v47
	end
	local v51 = v46.players[1] == p44 and 1 or 2
	local v52 = v46.players[3 - v51]
	v47.id = v46.id
	v47.version = v46.version
	v47.side = v51
	v47.joined = v46.joined
	v47.other = v52.DisplayName
	v47.otherUsername = v52.Name
	v47.otherUserId = v52.UserId
	v47.offers = v46.offers
	v47.locked = v46.locked
	v47.confirmed = v46.confirmed
	v47.expires = v46.expires
	return v47
end
local function v_u_57(p53) -- name: recoveryItems
	local v54 = {}
	for _, v55 in ipairs(p53) do
		if v55.kind == "fighter" and (v55.count > 1 and v55.count <= 256) then
			for _ = 1, v55.count do
				local v56 = {
					["kind"] = "fighter",
					["id"] = nil,
					["count"] = 1,
					["id"] = v55.id
				}
				table.insert(v54, v56)
			end
		else
			table.insert(v54, v55)
		end
	end
	return v54
end
local function v_u_73(p58, p59, p60, p61, p62, p63, p64) -- name: reservation
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_57
	local v65 = v_u_1.DeepCopy(p58)
	for _, v66 in ipairs(p63) do
		local v67, v68 = v_u_2.DirectTake(v65, v66)
		if v67 then
			continue
		end
		return nil, v68
	end
	local v69 = v_u_1.DeepCopy(v65)
	for _, v70 in ipairs(p64) do
		local v71, v72 = v_u_2.DirectGive(v69, v70, false, false, p59)
		if v71 then
			continue
		end
		return nil, v72
	end
	v65.tradePending = {
		["id"] = p59,
		["side"] = p60,
		["users"] = p61,
		["expires"] = p62,
		["out"] = v_u_57(p63),
		["incoming"] = v_u_57(p64)
	}
	v65.revision = v65.revision + 1
	return v65
end
function v_u_3.Reserve(p74, p75) -- name: Reserve
	-- upvalues: (copy) v_u_33, (copy) v_u_23, (copy) v_u_73
	if not v_u_33(p74, p75) then
		return false, "BOTH PLAYERS NEED ROBLOX PERMISSION FOR THIS ITEM"
	end
	local v76 = { p75.players[1].UserId, p75.players[2].UserId }
	local v77 = {}
	for v78, v79 in ipairs(p75.players) do
		local v80 = p74.sessions[v79]
		if not v_u_23(p74, v80) then
			return false, "PLAYER BUSY OR TRADE UNAVAILABLE"
		end
		local v81, v82 = v_u_73(v80.p, p75.id, v78, v76, p74.now() + 60, p75.offers[v78], p75.offers[3 - v78])
		if not v81 then
			return false, v82
		end
		v77[v78] = v81
	end
	for v83, v84 in ipairs(p75.players) do
		local v85 = p74.sessions[v84]
		v85.p = v77[v83]
		v85.tradeRoom = nil
		v85.tradeNotice = nil
		v85.dirty = true
	end
	p74:Touch(p75)
	return true
end
function v_u_3.Handle(p_u_86, p87, p88, p89, p90) -- name: Handle
	-- upvalues: (copy) v_u_1, (copy) v_u_18, (copy) v_u_23, (copy) v_u_28, (copy) v_u_33, (copy) v_u_2
	local v_u_91 = p88.tradeRoom
	if v_u_91 and v_u_91.expires <= p_u_86.now() then
		p_u_86:Close(v_u_91, "TRADE EXPIRED")
		v_u_91 = nil
	end
	if p89 == "TradeInvite" then
		if (p88.p.level or 1) < v_u_1.TradeLevel then
			return false, "TRADING UNLOCKS AT PLAYER LV " .. v_u_1.TradeLevel
		end
		if not v_u_18(p_u_86, p88) then
			return false, "TRADE IN PARTY LOBBY OR AFTER BATTLE"
		end
		if not v_u_23(p_u_86, p88) or v_u_91 then
			return false, "TRADE UNAVAILABLE OR ALREADY OPEN"
		end
		local v92 = nil
		local v93 = nil
		for v94, v95 in pairs(p_u_86.sessions) do
			if v94.UserId ~= p90.userId then
				continue
			end
			v93 = v94
			v92 = v95
		end
		if v92 and (v92.tradeRoom and v92.tradeRoom.expires <= p_u_86.now()) then
			p_u_86:Close(v92.tradeRoom, "TRADE EXPIRED")
		end
		if v92 and (v92.p.level or 1) < v_u_1.TradeLevel then
			return false, "BOTH PLAYERS NEED LV " .. v_u_1.TradeLevel
		end
		if not v93 or (v93 == p87 or (not v_u_23(p_u_86, v92) or v92.tradeRoom)) then
			return false, "PLAYER UNAVAILABLE"
		end
		local v96 = {
			["id"] = nil,
			["players"] = nil,
			["version"] = 1,
			["offers"] = nil,
			["locked"] = nil,
			["confirmed"] = nil,
			["joined"] = false,
			["expires"] = nil,
			["id"] = p_u_86.guid(),
			["players"] = { p87, v93 },
			["offers"] = {
				{},
				{}
			},
			["locked"] = { false, false },
			["confirmed"] = { false, false },
			["expires"] = p_u_86.now() + 40
		}
		p88.tradeRoom = v96
		v92.tradeRoom = v96
		v96.paidAccess = v_u_28(p_u_86, v96)
		p_u_86:Touch(v96)
		return true, "TRADE INVITATION SENT"
	end
	if not v_u_91 or p90.id ~= v_u_91.id then
		return false, "TRADE CLOSED"
	end
	if p89 == "TradeCancel" then
		p_u_86:Close(v_u_91, "TRADE CANCELLED")
		return true
	end
	if not v_u_23(p_u_86, p88) then
		return false, "TRADE UNAVAILABLE"
	end
	local v97 = v_u_91.players[1] == p87 and 1 or 2
	if p89 == "TradeAccept" then
		if not v_u_23(p_u_86, p_u_86.sessions[v_u_91.players[1]]) then
			return false, "PLAYER UNAVAILABLE"
		end
		if v97 ~= 2 or v_u_91.joined then
			return false, "NO PENDING INVITATION"
		end
		v_u_91.joined = true
		v_u_91.version = v_u_91.version + 1
		v_u_91.expires = p_u_86.now() + 180
		p_u_86:Touch(v_u_91)
		return true
	end
	if not v_u_91.joined or p90.version ~= v_u_91.version then
		return false, "OFFER CHANGED / REVIEW AGAIN"
	end
	local function v99() -- name: reset
		-- upvalues: (ref) v_u_91, (copy) p_u_86
		local v98 = v_u_91
		v98.version = v98.version + 1
		v_u_91.locked = { false, false }
		v_u_91.confirmed = { false, false }
		v_u_91.expires = p_u_86.now() + 180
		p_u_86:Touch(v_u_91)
	end
	if p89 == "TradeUnlock" then
		if not v_u_91.locked[v97] then
			return false, "OFFER CHANGED / REVIEW AGAIN"
		end
		v99()
		return true
	end
	if (p89 == "TradeLock" or p89 == "TradeConfirm") and not v_u_33(p_u_86, v_u_91) then
		v_u_91.offers = {
			{},
			{}
		}
		v99()
		return false, "BOTH PLAYERS NEED ROBLOX PERMISSION FOR THIS ITEM"
	end
	if p89 == "TradeLock" then
		if v_u_91.locked[v97] or #v_u_91.offers[1] + #v_u_91.offers[2] == 0 then
			return false, "ADD AN ITEM FIRST"
		end
		for v100, v101 in ipairs(v_u_91.players) do
			local v102 = p_u_86.sessions[v101]
			if not v_u_23(p_u_86, v102) then
				return false, "PLAYER UNAVAILABLE"
			end
			local v103 = v_u_1.DeepCopy(v102.p)
			for _, v104 in ipairs(v_u_91.offers[v100]) do
				local v105, v106 = v_u_2.DirectTake(v103, v104)
				if v105 then
					continue
				end
				v99()
				return false, v106
			end
		end
		v_u_91.locked[v97] = true
		if v_u_91.locked[3 - v97] then
			v_u_91.version = v_u_91.version + 1
		end
		v_u_91.expires = p_u_86.now() + 180
		p_u_86:Touch(v_u_91)
		return true
	end
	if p89 == "TradeOffer" then
		if v_u_91.locked[v97] then
			return false, "UNLOCK TO EDIT"
		end
		local v107 = p90.item
		if type(v107) ~= "table" then
			return false, "SELECT AN ITEM"
		end
		local v108 = v_u_91.offers[v97]
		local v109 = nil
		for v110, v111 in ipairs(v108) do
			if v111.kind ~= p90.item.kind or v111.id ~= p90.item.id then
				continue
			end
			v109 = v110
		end
		if p90.remove == true then
			if not v109 then
				return false, "OFFER CHANGED / REVIEW AGAIN"
			end
			table.remove(v108, v109)
		else
			local v112, v113 = v_u_2.DirectQuote(p88.p, p90.item)
			if not v112 then
				return false, v113
			end
			if not (v_u_2.EarnedTradeItem(v112) or v_u_28(p_u_86, v_u_91)) then
				return false, "BOTH PLAYERS NEED ROBLOX PERMISSION FOR THIS ITEM"
			end
			if not v109 and #v108 >= 4 then
				return false, "FOUR OFFERED ITEMS MAXIMUM"
			end
			v108[v109 or #v108 + 1] = v112
		end
		v99()
		return true
	end
	if p89 ~= "TradeConfirm" then
		return false, "UNKNOWN TRADE ACTION"
	end
	if not v_u_91.locked[1] or (not v_u_91.locked[2] or v_u_91.confirmed[v97]) then
		return false, "BOTH PLAYERS MUST LOCK FIRST"
	end
	if #v_u_91.offers[1] == 0 and #v_u_91.offers[2] == 0 then
		return false, "ADD AN ITEM FIRST"
	end
	if #v_u_91.offers[3 - v97] == 0 and p90.gift ~= true then
		return false, "REVIEW YOUR ONE-WAY GIFT"
	end
	for _, v114 in ipairs(v_u_91.offers[v97]) do
		if v114.kind == "fighter" and p90.approveFighter ~= true then
			return false, v114.rarity == 6 and "REVIEW THE SEALED DIVINE" or "REVIEW THE SEALED SECRET"
		end
		if v114.kind ~= "voucher" or p90.approveVoucher == true then
			continue
		end
		return false, "CONFIRM THE PASS VOUCHER"
	end
	v_u_91.confirmed[v97] = true
	if not v_u_91.confirmed[3 - v97] then
		p_u_86:Touch(v_u_91)
		return true, "WAITING FOR OTHER PLAYER"
	end
	local v115, v116 = p_u_86:Reserve(v_u_91)
	if not v115 then
		v99()
	end
	return v115, v116
end
function v_u_3.Recover(p_u_117, p_u_118, p_u_119) -- name: Recover
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v_u_120 = p_u_119.p.tradePending
	if v_u_120 and not (p_u_119.tx or p_u_119.receiptBusy) then
		p_u_119.tx = true
		local function v131()
			-- upvalues: (copy) p_u_117, (copy) p_u_118, (copy) p_u_119, (copy) v_u_120, (ref) v_u_1, (ref) v_u_2
			if p_u_117.store:Save(p_u_118.UserId, p_u_119.p, false) then
				local v_u_121 = p_u_117.now()
				local v125 = p_u_117.journal:UpdateAsync("Trade_" .. v_u_120.id, function(p122, p123)
					-- upvalues: (ref) v_u_120, (copy) v_u_121
					local v124 = p122 or {
						["users"] = nil,
						["ready"] = nil,
						["phase"] = "prepare",
						["expires"] = nil,
						["users"] = v_u_120.users,
						["ready"] = { false, false },
						["expires"] = v_u_120.expires
					}
					if v124.users[1] ~= v_u_120.users[1] or v124.users[2] ~= v_u_120.users[2] then
						return nil
					end
					if v124.phase == "prepare" then
						if v_u_121 >= v124.expires then
							v124.phase = "aborted"
						else
							v124.ready[v_u_120.side] = true
							if v124.ready[1] and v124.ready[2] then
								v124.phase = "committed"
							end
						end
					end
					return v124, v124.users, p123 and p123:GetMetadata() or {}
				end)
				if v125 and (v125.phase ~= "prepare" and p_u_117.sessions[p_u_118] == p_u_119) then
					local v126 = v_u_1.DeepCopy(p_u_119.p)
					local v127 = v125.phase == "aborted"
					for _, v128 in ipairs(v127 and v_u_120.out or v_u_120.incoming) do
						local v129, v130 = v_u_2.DirectGive(v126, v128, v127, true, v_u_120.id)
						if v129 then
							continue
						end
						error(v130)
					end
					v126.tradePending = nil
					v126.revision = v126.revision + 1
					if p_u_117.store:Save(p_u_118.UserId, v126, false) and p_u_117.sessions[p_u_118] == p_u_119 then
						p_u_119.p = v126
						p_u_119.dirty = true
						p_u_119.tradeNotice = {
							["id"] = v_u_120.id,
							["message"] = v127 and "TRADE EXPIRED / ITEMS RETURNED" or "TRADE COMPLETE / ITEMS DELIVERED"
						}
					end
				end
			else
				return
			end
		end
		local v132, v133 = pcall(v131)
		p_u_119.tx = false
		if not v132 then
			warn("Direct trade settlement will retry", v133)
		end
		if p_u_117.sessions[p_u_118] == p_u_119 then
			p_u_117.emit(p_u_118, p_u_119, true)
		end
	end
end
function v_u_3.Poll(p_u_134, p_u_135, p_u_136) -- name: Poll
	-- upvalues: (copy) v_u_28, (copy) v_u_33
	local v137 = p_u_136.tradeRoom
	if v137 and v137.players[1] == p_u_135 then
		local v138 = v_u_28(p_u_134, v137)
		if v137.paidAccess == nil or v138 == v137.paidAccess then
			v137.paidAccess = v138
		else
			if not v_u_33(p_u_134, v137) then
				v137.offers = {
					{},
					{}
				}
				v137.version = v137.version + 1
				v137.confirmed = { false, false }
				v137.locked = { false, false }
			end
			v137.paidAccess = v138
			p_u_134:Touch(v137)
		end
	end
	if p_u_136.tradeRoom and p_u_136.tradeRoom.expires <= p_u_134.now() then
		p_u_134:Close(p_u_136.tradeRoom, "TRADE EXPIRED")
	end
	if p_u_136.p.tradePending and not (p_u_136.tx or p_u_136.receiptBusy) then
		task.spawn(function()
			-- upvalues: (copy) p_u_134, (copy) p_u_135, (copy) p_u_136
			p_u_134:Recover(p_u_135, p_u_136)
		end)
	end
end
function v_u_3.Leave(p139, p140) -- name: Leave
	if p140.tradeRoom then
		p139:Close(p140.tradeRoom, "TRADE CLOSED / PLAYER LEFT")
	end
end
return v_u_3
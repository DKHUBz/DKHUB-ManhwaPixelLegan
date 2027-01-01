-- Path : ReplicatedStorage.ManhwaPixel.FriendPlay
local v_u_1 = require(script.Parent.GemCredit).earn
local v_u_69 = {
	["PerFriend"] = 5,
	["Cap"] = 20,
	["Daily"] = 500,
	["InviteTTL"] = 45,
	["Count"] = function(p2) -- name: Count
		local v3 = 0
		for _ in pairs(p2.friends or {}) do
			v3 = v3 + 1
		end
		return v3
	end,
	["Percent"] = function(p4) -- name: Percent
		-- upvalues: (copy) v_u_69
		local v5 = v_u_69.Cap
		local v6 = v_u_69.Count(p4) * v_u_69.PerFriend
		return math.min(v5, v6)
	end,
	["Boost"] = function(p7, p8) -- name: Boost
		-- upvalues: (copy) v_u_69
		local v9 = v_u_69.Cap
		local v10 = p7 * math.clamp(p8 or 0, 0, v9) / 100
		return p7 + math.floor(v10)
	end,
	["Pair"] = function(p11, p_u_12, p_u_13) -- name: Pair
		local v14 = p11[p_u_12]
		local v15 = p11[p_u_13]
		if v14 and (v15 and p_u_12.UserId ~= p_u_13.UserId) then
			local v16, v17 = pcall(function()
				-- upvalues: (copy) p_u_12, (copy) p_u_13
				return p_u_12:IsFriendsWithAsync(p_u_13.UserId)
			end)
			if v16 and (p11[p_u_12] == v14 and p11[p_u_13] == v15) then
				local v18 = p_u_13.UserId
				v14.friends = v14.friends or {}
				if v14.friends[v18] == true ~= v17 then
					v14.friends[v18] = v17 or nil
					v14.dirty = true
				end
				local v19 = p_u_12.UserId
				v15.friends = v15.friends or {}
				if v15.friends[v19] == true ~= v17 then
					v15.friends[v19] = v17 or nil
					v15.dirty = true
				end
			end
		else
			return
		end
	end,
	["Attach"] = function(p_u_20) -- name: Attach
		-- upvalues: (copy) v_u_69
		local v_u_21 = {}
		local v_u_22 = {}
		local function v_u_32(p23, p24) -- name: enqueue
			-- upvalues: (copy) v_u_22, (copy) v_u_21
			local v25 = p23.UserId
			local v26 = p24.UserId
			local v27 = math.min(v25, v26)
			local v28 = p23.UserId
			local v29 = p24.UserId
			local v30 = v27 .. "/" .. math.max(v28, v29)
			if not v_u_22[v30] then
				v_u_22[v30] = true
				local v31 = v_u_21
				table.insert(v31, { p23, p24, v30 })
			end
		end
		task.spawn(function()
			-- upvalues: (copy) v_u_21, (ref) v_u_69, (copy) p_u_20, (copy) v_u_22
			while true do
				local v33 = table.remove(v_u_21, 1)
				if v33 then
					v_u_69.Pair(p_u_20, v33[1], v33[2])
					v_u_22[v33[3]] = nil
				end
				task.wait(v33 and 0.09 or 0.5)
			end
		end)
		task.spawn(function()
			-- upvalues: (copy) p_u_20, (copy) v_u_32
			while task.wait(120) do
				for v34 in pairs(p_u_20) do
					for v35 in pairs(p_u_20) do
						if v34.UserId >= v35.UserId then
							continue
						end
						v_u_32(v34, v35)
					end
				end
			end
		end)
		return function(p36)
			-- upvalues: (copy) p_u_20, (copy) v_u_32
			for v37, v38 in pairs(p_u_20) do
				if p_u_20[p36] and p36 ~= v37 then
					v_u_32(p36, v37)
				else
					if not (v38.friends and v38.friends[p36.UserId]) then
						continue
					end
					v38.friends[p36.UserId] = nil
					v38.dirty = true
				end
			end
		end
	end,
	["Victory"] = function(p39, p40, p41, p42) -- name: Victory
		-- upvalues: (copy) v_u_1, (copy) v_u_69
		local v43 = p41 / 86400
		local v44 = math.floor(v43)
		if p39.p.friendWinDay ~= v44 then
			for _, v45 in ipairs(p40) do
				if not p39.friends or (not p39.friends[v45] or v45 == p39.p.userId) then
					continue
				end
				local v46 = v_u_1(p39.p, v_u_69.Daily)
				p39.p.friendWinDay = v44
				local v47 = p39.p
				v47.gems = v47.gems + v46
				local v48 = p39.p
				v48.revision = v48.revision + 1
				p42.friendGift = v46
				p42.gems = p42.gems + v46
				return
			end
		end
	end,
	["Invite"] = function(p49, p50) -- name: Invite
		local v51 = p50.partyInvite
		if v51 then
			local v52 = p49.rooms[v51.room]
			if not p50.raidRoom and (v52 and (v51.expires > os.time() and (v52.phase == "lobby" and (#v52.ids < 4 and table.find(v52.ids, v51.sender))))) then
				return v51
			end
			p50.partyInvite = nil
		end
	end,
	["Offer"] = function(p53, p54, p55, p56) -- name: Offer
		-- upvalues: (copy) v_u_69
		if not p56 or (not table.find(p56.ids, p54.UserId) or (p56.phase ~= "lobby" or #p56.ids >= 4)) then
			return false, "PARTY IS FULL OR HAS STARTED"
		end
		if not p55 or (p55.raidRoom or (p55.p.userId == p54.UserId or p55.tradeRoom)) then
			return false, "PLAYER UNAVAILABLE"
		end
		if v_u_69.Invite(p53, p55) then
			return false, "INVITATION ALREADY PENDING"
		end
		p55.partyInvite = {
			["room"] = p56.id,
			["sender"] = p54.UserId,
			["name"] = p54.DisplayName or p54.Name,
			["mode"] = p56.mode or "raid",
			["expires"] = os.time() + v_u_69.InviteTTL
		}
		p55.dirty = true
		return true
	end,
	["Arrival"] = function(p57, p58, p_u_59, p60) -- name: Arrival
		-- upvalues: (copy) v_u_69
		local v61, v62 = pcall(function()
			-- upvalues: (copy) p_u_59
			return p_u_59:GetJoinData()
		end)
		if v61 then
			local v63 = v62.LaunchData
			if type(v63) == "string" and p60 ~= "" then
				local v64, v65, v66 = v62.LaunchData:match("^MPL05/([^/]+)/(%d+)/(%d+)$")
				if v64 == p60 then
					local v67 = v62.ReferredByPlayerId
					if tonumber(v67) == tonumber(v66) then
						local _, v68 = p57:User((tonumber(v66)))
						if v68 then
							v_u_69.Offer(p57, v68, p58, p57.rooms[v65])
						end
						return
					end
				end
				return
			end
		end
	end
}
return v_u_69
-- Path : ReplicatedStorage.ManhwaPixel.GlobalRanks
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = {
	["best"] = true,
	["power"] = true,
	["level"] = true,
	["raids"] = true,
	["summons"] = true,
	["rushMs"] = true,
	["guild"] = true
}
function v_u_2.new(p4) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	if not p4 then
		local v5 = game:GetService("DataStoreService")
		local v6 = require(script.Parent.StoreScope)
		p4 = {
			["profiles"] = v5:GetDataStore("MPL_Public_v1", v6),
			["users"] = game:GetService("UserService"),
			["boards"] = {}
		}
		for v7 in pairs(v_u_3) do
			p4.boards[v7] = v5:GetOrderedDataStore("MPL_Global_" .. v7 .. "_v1", v6)
		end
	end
	local v8 = v_u_2
	return setmetatable({
		["db"] = p4,
		["cache"] = {},
		["written"] = {},
		["queue"] = {},
		["names"] = {},
		["busy"] = {},
		["expires"] = {}
	}, v8)
end
function v_u_2.Snapshot(p9, p10) -- name: Snapshot
	-- upvalues: (copy) v_u_1
	local v11 = p10.stats or {}
	local v12 = p10.duels or {}
	local v13 = p10.pets[p10.petId]
	local v14 = {
		["id"] = p9.UserId,
		["name"] = p9.DisplayName,
		["username"] = p9.Name
	}
	local v15 = p10.level
	local v16 = tonumber(v15) or 0
	local v17 = math.floor(v16)
	v14.level = math.clamp(v17, 0, 9007199254740991)
	local v18 = p10.best
	local v19 = tonumber(v18) or 0
	local v20 = math.floor(v19)
	v14.best = math.clamp(v20, 0, 9007199254740991)
	local v21 = v_u_1.TeamPower(p10)
	local v22 = tonumber(v21) or 0
	local v23 = math.floor(v22)
	v14.power = math.clamp(v23, 0, 9007199254740991)
	local v24 = v11.raids
	local v25 = tonumber(v24) or 0
	local v26 = math.floor(v25)
	v14.raids = math.clamp(v26, 0, 9007199254740991)
	local v27 = v11.summons
	local v28 = tonumber(v27) or 0
	local v29 = math.floor(v28)
	v14.summons = math.clamp(v29, 0, 9007199254740991)
	local v30 = v11.rushMs
	local v31 = tonumber(v30) or 0
	local v32 = math.floor(v31)
	v14.rushMs = math.clamp(v32, 0, 9007199254740991)
	v14.duels = {
		["w"] = v12.w,
		["l"] = v12.l,
		["d"] = v12.d
	}
	v14.vip = v_u_1.HasPass(p10, "vip")
	v14.profileFrame = v_u_1.ProfileFrame(p10)
	v14.picture = v_u_1.ProfilePicture(p10)
	v14.title = p10.title
	v14.team = {}
	v14.heroes = {}
	v14.gear = {}
	if v_u_1.Winter then
		v14.trainStyle = require(script.Parent.WinterStyle).public(p10.winter26)
	end
	if v13 then
		v14.pet = {
			["def"] = v13.def,
			["beast"] = v13.beast,
			["stars"] = v13.stars,
			["shiny"] = v13.shiny,
			["value"] = v13.value
		}
	end
	for v33, v34 in ipairs(p10.teams[p10.teamSlot]) do
		local v35 = p10.heroes[v34]
		if v33 > 4 or not (v35 and v_u_1.IsHeroEnabled(v34)) then
			continue
		end
		local v36 = v14.team
		table.insert(v36, v34)
		local v37 = {
			["level"] = v35.level,
			["grade"] = v35.grade,
			["awake"] = v35.awake,
			["look"] = v_u_1.HunterLook(p10, v34),
			["crest"] = v35.crest,
			["gear"] = {}
		}
		v14.heroes[v34] = v37
		for v38, v39 in ipairs(v35.gear or {}) do
			local v40 = p10.gear[v39]
			local v41 = v33 .. "_" .. v38
			if not v40 or v38 > 2 then
				continue
			end
			v37.gear[v38] = v41
			v14.gear[v41] = {
				["def"] = v40.def,
				["level"] = v40.level
			}
		end
	end
	return v14
end
local function v_u_47(p42, p43) -- name: equal
	-- upvalues: (copy) v_u_47
	if type(p42) ~= "table" or type(p43) ~= "table" then
		return p42 == p43
	end
	for v44, v45 in pairs(p42) do
		if v_u_47(v45, p43[v44]) then
			continue
		end
		return false
	end
	for v46 in pairs(p43) do
		if p42[v46] ~= nil then
			continue
		end
		return false
	end
	return true
end
function v_u_2.Write(p_u_48, p_u_49, p_u_50) -- name: Write
	-- upvalues: (copy) v_u_47, (copy) v_u_3
	local v51 = p_u_49.id
	local v_u_52 = tostring(v51)
	local v_u_53 = (p_u_50 and "g" or "u") .. v_u_52
	local v_u_54 = p_u_48.written[v_u_53] or {}
	if v_u_47(p_u_49, v_u_54) then
		return true
	end
	local function v61()
		-- upvalues: (copy) p_u_48, (copy) v_u_53, (copy) p_u_49, (ref) v_u_3, (copy) v_u_54, (copy) p_u_50, (copy) v_u_52
		p_u_48.db.profiles:SetAsync(v_u_53, p_u_49)
		p_u_48.names[v_u_53] = p_u_49.name
		for v_u_55 in pairs(v_u_3) do
			local v_u_56 = p_u_49[v_u_55]
			if not v_u_56 or (v_u_56 == v_u_54[v_u_55] or v_u_56 <= 0 and not (p_u_50 or v_u_54[v_u_55])) then
				continue
			end
			local v57 = p_u_48.db.boards[v_u_55]
			if v_u_55 == "power" or p_u_50 then
				v57:SetAsync(v_u_52, v_u_56)
			else
				v57:UpdateAsync(v_u_52, function(p58)
					-- upvalues: (copy) v_u_55, (copy) v_u_56
					if v_u_55 == "rushMs" and (p58 and p58 > 0) then
						local v59 = v_u_56
						return math.min(p58, v59)
					else
						local v60 = v_u_56
						return math.max(p58 or 0, v60)
					end
				end)
			end
		end
		p_u_48.written[v_u_53] = p_u_49
	end
	local v62, v63 = pcall(v61)
	return v62, v63
end
function v_u_2.Enqueue(p_u_64, p65, p_u_66, p67) -- name: Enqueue
	local v_u_68 = (p_u_66 and "g" or "u") .. p65.id
	if p_u_64.queue[v_u_68] then
		p_u_64.queue[v_u_68] = { p65, p67 }
	else
		p_u_64.queue[v_u_68] = { p65, p67 }
		task.spawn(function()
			-- upvalues: (copy) p_u_64, (copy) v_u_68, (copy) p_u_66
			local v69 = p_u_64.queue[v_u_68]
			local v70, _ = p_u_64:Write(v69[1], p_u_66)
			if not v70 then
				task.wait(2)
				if p_u_64.queue[v_u_68] == v69 then
					local v71, v72 = p_u_64:Write(v69[1], p_u_66)
					if not v71 then
						warn("Leaderboard update deferred", v72)
					end
				end
			end
			if p_u_64.queue[v_u_68] == v69 then
				p_u_64.queue[v_u_68] = nil
				if v69[2] then
					p_u_64.written[v_u_68] = nil
					p_u_64.names[v_u_68] = nil
				end
			end
			if p_u_64.queue[v_u_68] then
				continue
			end
		end)
	end
end
function v_u_2.Player(p73, p74, p75, p76) -- name: Player
	-- upvalues: (copy) v_u_2
	if p74.UserId > 0 then
		p73:Enqueue(v_u_2.Snapshot(p74, p75), false, p76)
	end
end
function v_u_2.Guild(p77, p78, p79) -- name: Guild
	local v80 = {
		["id"] = p78,
		["name"] = p79.name
	}
	local v81
	if p79.closed then
		v81 = 0
	else
		local v82 = p79.level
		local v83 = tonumber(v82) or 0
		local v84 = math.floor(v83)
		v81 = math.clamp(v84, 0, 9007199254740991)
	end
	v80.guild = v81
	p77:Enqueue(v80, true)
end
function v_u_2.Read(p_u_85, p_u_86) -- name: Read
	-- upvalues: (copy) v_u_3
	if v_u_3[p_u_86] then
		local v_u_87 = os.time()
		local v88 = p_u_85.cache[p_u_86]
		if v88 and v_u_87 - v88.at < 60 then
			return v88
		elseif p_u_85.busy[p_u_86] or v_u_87 < (p_u_85.expires[p_u_86] or 0) then
			return v88, "BOARD REFRESHING / TRY AGAIN"
		else
			p_u_85.busy[p_u_86] = true
			p_u_85.expires[p_u_86] = v_u_87 + 5
			local v105, v106 = pcall(function()
				-- upvalues: (copy) p_u_85, (copy) p_u_86, (copy) v_u_87
				local v89 = p_u_85.db.boards[p_u_86]:GetSortedAsync(p_u_86 == "rushMs", 30, 1)
				local v90 = p_u_86 == "guild"
				local v91 = {}
				local v_u_92 = {}
				for _, v93 in ipairs(v89:GetCurrentPage()) do
					local v94, v95, v96, v97, v98
					if v90 then
						local v99 = v93.key
						v94 = tostring(v99)
						if v94 then
							if not v94 or (v93.value <= 0 or #v91 >= 30) then
								continue
							end
							v95 = (v90 and "g" or "u") .. v94
							if v90 and not p_u_85.names[v95] then
								v96 = p_u_85.db.profiles:GetAsync(v95)
								if v96 then
									p_u_85.names[v95] = v96.name
								end
							elseif not (v90 or p_u_85.names[v95]) then
								table.insert(v_u_92, v94)
							end
							v97 = {
								["id"] = v94,
								["score"] = v93.value,
								["name"] = p_u_85.names[v95]
							}
							table.insert(v91, v97)
						else
							v98 = v93.key
							v94 = tonumber(v98)
							if not v94 or (v93.value <= 0 or #v91 >= 30) then
								continue
							end
							v95 = (v90 and "g" or "u") .. v94
							if v90 and not p_u_85.names[v95] then
								v96 = p_u_85.db.profiles:GetAsync(v95)
								if v96 then
									p_u_85.names[v95] = v96.name
								end
							elseif not (v90 or p_u_85.names[v95]) then
								table.insert(v_u_92, v94)
							end
							v97 = {
								["id"] = v94,
								["score"] = v93.value,
								["name"] = p_u_85.names[v95]
							}
							table.insert(v91, v97)
						end
					else
						v98 = v93.key
						v94 = tonumber(v98)
						if not v94 or (v93.value <= 0 or #v91 >= 30) then
							continue
						end
						v95 = (v90 and "g" or "u") .. v94
						if v90 and not p_u_85.names[v95] then
							v96 = p_u_85.db.profiles:GetAsync(v95)
							if v96 then
								p_u_85.names[v95] = v96.name
							end
						elseif not (v90 or p_u_85.names[v95]) then
							table.insert(v_u_92, v94)
						end
						v97 = {
							["id"] = v94,
							["score"] = v93.value,
							["name"] = p_u_85.names[v95]
						}
						table.insert(v91, v97)
					end
				end
				if #v_u_92 > 0 then
					local function v100()
						-- upvalues: (ref) p_u_85, (copy) v_u_92
						return p_u_85.db.users:GetUserInfosByUserIdsAsync(v_u_92)
					end
					local v101, v102 = pcall(v100)
					if v101 then
						for _, v103 in ipairs(v102) do
							p_u_85.names["u" .. v103.Id] = v103.DisplayName
						end
					end
				end
				for _, v104 in ipairs(v91) do
					v104.name = v104.name or (p_u_85.names["u" .. v104.id] or (v90 and "GUILD " or "PLAYER ") .. v104.id)
				end
				return {
					["rows"] = v91,
					["at"] = v_u_87
				}
			end)
			p_u_85.busy[p_u_86] = nil
			if v105 then
				p_u_85.cache[p_u_86] = v106
				return v106
			else
				warn("Global leaderboard unavailable", v106)
				if v88 then
					return {
						["rows"] = nil,
						["at"] = nil,
						["stale"] = true,
						["rows"] = v88.rows,
						["at"] = v88.at
					}
				else
					return nil, "GLOBAL BOARD TEMPORARILY UNAVAILABLE"
				end
			end
		end
	else
		return nil, "UNKNOWN BOARD"
	end
end
function v_u_2.Inspect(p_u_107, p108, p_u_109) -- name: Inspect
	local v110 = p_u_107.cache[p108]
	if v110 and (p108 ~= "guild" and type(p_u_109) == "number") then
		for _, v111 in ipairs(v110.rows) do
			if v111.id ~= p_u_109 then
				continue
			end
			local v112, v113 = pcall(function()
				-- upvalues: (copy) p_u_107, (copy) p_u_109
				return p_u_107.db.profiles:GetAsync("u" .. p_u_109)
			end)
			if v112 and v113 then
				return v113
			else
				return nil, "PROFILE TEMPORARILY UNAVAILABLE"
			end
		end
	end
	return nil, "REFRESH THE BOARD FIRST"
end
return v_u_2
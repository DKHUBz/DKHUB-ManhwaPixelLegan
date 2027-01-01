-- Path : ReplicatedStorage.ManhwaPixel.WorldEventServer
local v_u_1 = require(script.Parent.WorldEvent)
local v_u_2 = {}
v_u_2.__index = v_u_2
function v_u_2.new(p3, p4) -- name: new
	-- upvalues: (copy) v_u_2
	local v5 = {
		["store"] = nil,
		["profileStore"] = nil,
		["cache"] = nil,
		["pending"] = nil,
		["confirmed"] = nil,
		["lastRead"] = 0,
		["store"] = p3 or game:GetService("DataStoreService"):GetDataStore("MPL_WorldEvent_v1", require(script.Parent.StoreScope)),
		["profileStore"] = p4,
		["cache"] = {},
		["pending"] = {},
		["confirmed"] = {}
	}
	local v6 = v_u_2
	return setmetatable(v5, v6)
end
function v_u_2.LocalTotal(p7, p8, p9, p10) -- name: LocalTotal
	-- upvalues: (copy) v_u_1
	local v11 = p7.pending[p8]
	if not v11 then
		v11 = {
			["sum"] = 0,
			["byShard"] = nil,
			["byShard"] = {}
		}
		p7.pending[p8] = v11
	end
	local v12 = p9 % v_u_1.Shards
	local v13 = tostring(p9)
	local v14 = v11.byShard[v12] or {}
	v11.byShard[v12] = v14
	local v15 = p7.confirmed[p8]
	if v15 then
		v15 = p7.confirmed[p8][v12]
	end
	local v16 = p10.sent or 0
	local v17 = v15 and (v15[v13] or 0) or 0
	local v18 = math.max(v16, v17)
	local v19 = v14[v13] or {
		["confirmed"] = v18,
		["total"] = v18
	}
	local v20 = v19.total - v19.confirmed
	local v21 = v19.total
	local v22 = p10.damage
	v19.total = math.max(v21, v22)
	local v23 = v19.total
	local v24 = v19.confirmed
	local v25 = p10.sent or 0
	local v26 = math.max(v24, v25)
	v19.confirmed = math.min(v23, v26)
	v11.sum = v11.sum + (v19.total - v19.confirmed - v20)
	v14[v13] = v19
end
function v_u_2.Notice(p27, p28, p29, p30, p31) -- name: Notice
	p27.cache[p28] = p27.cache[p28] or {}
	local v32 = p27.cache[p28]
	if p30 >= (v32[p29] or 0) then
		v32[p29] = p30
		if p31 then
			p27.confirmed[p28] = p27.confirmed[p28] or {}
			p27.confirmed[p28][p29] = p31
		end
		local v33 = p27.pending[p28]
		local v34
		if v33 then
			v34 = v33.byShard[p29]
		else
			v34 = v33
		end
		if v34 and p31 then
			for v35, v36 in pairs(v34) do
				local v37 = v36.total
				local v38 = p31[v35] or 0
				local v39 = math.min(v37, v38)
				if v36.confirmed < v39 then
					v33.sum = v33.sum - (v39 - v36.confirmed)
					v36.confirmed = v39
				end
				if v36.total ~= v36.confirmed then
					continue
				end
				v34[v35] = nil
			end
		end
	end
end
function v_u_2.Read(p_u_40, p41) -- name: Read
	-- upvalues: (copy) v_u_1
	local v_u_42, v43, _ = v_u_1.Clock(p41)
	if v43 and (p_u_40.loaded ~= v_u_42 or p41 - p_u_40.lastRead >= 20) and (not p_u_40.reading and (p_u_40.retry or 0) <= p41) then
		p_u_40.reading = true
		local function v49()
			-- upvalues: (ref) v_u_1, (copy) p_u_40, (copy) v_u_42
			for v44 = 0, v_u_1.Shards - 1 do
				local v45 = p_u_40.store:GetAsync("Event_" .. v_u_42 .. "_" .. v44)
				local v46 = p_u_40
				local v47 = v_u_42
				local v48 = v45 and (v45.total or 0) or 0
				if v45 then
					v45 = v45.players
				end
				v46:Notice(v47, v44, v48, v45)
			end
		end
		local v50 = pcall(v49)
		p_u_40.reading = false
		if v50 then
			p_u_40.loaded = v_u_42
			p_u_40.lastRead = p41
			for v51 in pairs(p_u_40.cache) do
				if v51 >= v_u_42 - v_u_1.Period then
					continue
				end
				p_u_40.cache[v51] = nil
			end
			for v52 in pairs(p_u_40.pending) do
				if v52 >= v_u_42 then
					continue
				end
				p_u_40.pending[v52] = nil
			end
			for v53 in pairs(p_u_40.confirmed) do
				if v53 >= v_u_42 then
					continue
				end
				p_u_40.confirmed[v53] = nil
			end
		else
			p_u_40.retry = p41 + 5
		end
	end
	return p_u_40:Snapshot(p41)
end
function v_u_2.Snapshot(p54, p55) -- name: Snapshot
	-- upvalues: (copy) v_u_1
	local v56, v57, v58 = v_u_1.Clock(p55)
	local v59 = p54.pending[v56] and (p54.pending[v56].sum or 0) or 0
	for _, v60 in pairs(p54.cache[v56] or {}) do
		v59 = v59 + v60
	end
	local v61 = {
		["id"] = v56,
		["active"] = v57,
		["ready"] = p54.loaded == v56,
		["untilAt"] = v56 + v_u_1.Duration,
		["nextAt"] = v58
	}
	local v62 = v_u_1.Health(v56) - v59
	v61.hp = math.max(0, v62)
	v61.maxHp = v_u_1.Health(v56)
	return v61
end
function v_u_2.Track(p63, p64) -- name: Track
	-- upvalues: (copy) v_u_1
	local v65 = p64.b
	if v65 and (v65.mode == "world" and v65.worldEvent) then
		local v66 = v65.totalDamage
		local v67 = math.floor(v66)
		local v68 = v67 - (v65.worldTracked or 0)
		if v68 > 0 then
			local v69 = v_u_1.Credit(p64.p, v65.worldEvent, v68)
			v65.worldTracked = v67
			p64.dirty = true
			local v70 = v65.worldEvent
			local v71 = p64.p.userId
			local v72 = p64.p.worldEvents
			local v73 = v65.worldEvent
			p63:LocalTotal(v70, v71, v72[tostring(v73)])
			v65.worldEarned = v65.worldEarned or {
				["gems"] = 0,
				["crest"] = 0,
				["bags"] = 0,
				["ore"] = 0
			}
			for v74, v75 in pairs(v69) do
				v65.worldEarned[v74] = (v65.worldEarned[v74] or 0) + v75
			end
		end
	end
end
function v_u_2.Flush(p_u_76, p_u_77, p78, p79) -- name: Flush
	-- upvalues: (copy) v_u_1
	if p_u_77.worldWriting or p78 < (p_u_77.worldRetry or 0) then
		return
	else
		local v80 = {}
		for v81, v82 in pairs(p_u_77.p.worldEvents or {}) do
			if v82.damage > (v82.sent or 0) then
				v80[v81] = v82.damage
			else
				if tonumber(v81) >= p78 - v_u_1.Period * 2 then
					continue
				end
				p_u_77.p.worldEvents[v81] = nil
				local v83 = p_u_77.p
				v83.revision = v83.revision + 1
				p_u_77.dirty = true
			end
		end
		if next(v80) then
			p_u_77.worldWriting = true
			if p_u_76.profileStore and not p79 then
				local v84, v85 = pcall(function()
					-- upvalues: (copy) p_u_76, (copy) p_u_77
					return p_u_76.profileStore:Save(p_u_77.p.userId, p_u_77.p, false)
				end)
				if not (v84 and v85) then
					p_u_77.worldWriting = false
					p_u_77.worldRetry = p78 + 8
					return
				end
			end
			local v86 = p_u_77.p.userId
			local v_u_87 = tostring(v86)
			local v_u_88 = p_u_77.p.userId % v_u_1.Shards
			for v_u_89, v_u_90 in pairs(v80) do
				local function v94()
					-- upvalues: (copy) p_u_76, (copy) v_u_89, (copy) v_u_88, (ref) v_u_1, (copy) v_u_87, (copy) v_u_90
					local v91 = v_u_89
					return p_u_76.store:UpdateAsync("Event_" .. tonumber(v91) .. "_" .. v_u_88, function(p92)
						-- upvalues: (ref) v_u_1, (ref) v_u_87, (ref) v_u_90
						local v93 = {
							[v_u_87] = v_u_90
						}
						return v_u_1.Merge(p92, v93)
					end)
				end
				local v95, v96 = pcall(v94)
				if v95 and v96 then
					p_u_76:Notice(tonumber(v_u_89), v_u_88, v96.total, v96.players)
					local v97 = p_u_77.p.worldEvents
					if v97 then
						v97 = p_u_77.p.worldEvents[v_u_89]
					end
					if not v97 then
						continue
					end
					local v98 = v97.sent or 0
					v97.sent = math.max(v98, v_u_90)
					local v99 = p_u_77.p
					v99.revision = v99.revision + 1
					p_u_77.dirty = true
				else
					p_u_77.worldRetry = p78 + 8
				end
			end
			p_u_77.worldWriting = false
		end
	end
end
return v_u_2
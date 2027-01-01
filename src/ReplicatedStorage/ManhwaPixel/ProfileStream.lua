-- Path : ReplicatedStorage.ManhwaPixel.ProfileStream
local v_u_1 = {
	["Refresh"] = 180
}
local v_u_2 = {
	["gear"] = true,
	["gearStorage"] = true,
	["heroes"] = true,
	["pets"] = true,
	["unseenLoot"] = true,
	["rosterReserve"] = true
}
local v_u_3 = {
	"guilds",
	"incoming",
	"guild",
	"trade"
}
local function v_u_9(p4, p5) -- name: equal
	-- upvalues: (copy) v_u_9
	if p4 == p5 then
		return true
	end
	if type(p4) ~= "table" or type(p5) ~= "table" then
		return false
	end
	for v6, v7 in pairs(p4) do
		if v_u_9(v7, p5[v6]) then
			continue
		end
		return false
	end
	for v8 in pairs(p5) do
		if p4[v8] ~= nil then
			continue
		end
		return false
	end
	return true
end
local function v_u_14(p10) -- name: copy
	-- upvalues: (copy) v_u_14
	if type(p10) ~= "table" then
		return p10
	end
	local v11 = table.clone(p10)
	for v12, v13 in pairs(p10) do
		if type(v13) ~= "table" then
			continue
		end
		v11[v12] = v_u_14(v13)
	end
	return v11
end
v_u_1.Equal = v_u_9
v_u_1.Copy = v_u_14
function v_u_1.Profile(p15, p16, p17) -- name: Profile
	-- upvalues: (copy) v_u_1, (copy) v_u_14, (copy) v_u_9, (copy) v_u_2
	p15.n = (p15.n or 0) + 1
	local v18 = p15.profile
	if not v18 or p17 - p15.at >= v_u_1.Refresh then
		p15.profile = v_u_14(p16)
		p15.at = p17
		p15.social = nil
		return {
			["n"] = p15.n,
			["full"] = p15.profile
		}
	end
	local v19 = {
		["n"] = p15.n
	}
	for v20, v21 in pairs(p16) do
		local v22 = v18[v20]
		if v_u_9(v21, v22) then
			continue
		end
		local v23
		if v_u_2[v20] then
			local v24
			if type(v21) == "table" then
				local v25 = next
				v24 = type(v25(v21)) == "string"
			else
				v24 = false
			end
			if v24 then
				local v26
				if type(v22) == "table" then
					local v27 = next
					v26 = type(v27(v22)) == "string"
				else
					v26 = false
				end
				if v26 then
					local v28 = {}
					for v29, v30 in pairs(v21) do
						if v_u_9(v30, v22[v29]) then
							continue
						end
						v28.set = v28.set or {}
						local v31 = v_u_14(v30)
						v28.set[v29] = v31
						v22[v29] = v31
					end
					for v32 in pairs(v22) do
						if v21[v32] ~= nil then
							continue
						end
						v28.drop = v28.drop or {}
						local v33 = v28.drop
						table.insert(v33, v32)
						v22[v32] = nil
					end
					v19.records = v19.records or {}
					v19.records[v20] = v28
				else
					v23 = v_u_14(v21)
					v19.set = v19.set or {}
					v19.set[v20] = v23
					v18[v20] = v23
				end
			else
				v23 = v_u_14(v21)
				v19.set = v19.set or {}
				v19.set[v20] = v23
				v18[v20] = v23
			end
		else
			v23 = v_u_14(v21)
			v19.set = v19.set or {}
			v19.set[v20] = v23
			v18[v20] = v23
		end
	end
	for v34 in pairs(v18) do
		if p16[v34] ~= nil then
			continue
		end
		v19.drop = v19.drop or {}
		local v35 = v19.drop
		table.insert(v35, v34)
		v18[v34] = nil
	end
	return v19
end
function v_u_1.Roster() -- name: Roster
	return {
		["rows"] = nil,
		["version"] = 0,
		["at"] = (-1 / 0),
		["rows"] = {}
	}
end
function v_u_1.Publish(p36, p37, p38) -- name: Publish
	-- upvalues: (copy) v_u_9, (copy) v_u_14
	local v39 = p36.rows[p37]
	if not (v39 and v_u_9(v39.row, p38)) then
		p36.version = p36.version + 1
		p36.rows[p37] = {
			["v"] = p36.version,
			["row"] = v_u_14(p38)
		}
	end
end
function v_u_1.Social(p40, p41, p42, p43) -- name: Social
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_14
	p40.sn = (p40.sn or 0) + 1
	local v44 = {
		["n"] = p40.sn
	}
	if not p40.social then
		p40.social = {}
		p40.seen = {}
		v44.fresh = true
	end
	local v45 = p40.social
	local v46 = p40.seen
	for _, v47 in ipairs(v_u_3) do
		local v48 = p41[v47]
		if v_u_9(v48, v45[v47]) then
			continue
		end
		if v48 == nil then
			v44.drop = v44.drop or {}
			local v49 = v44.drop
			table.insert(v49, v47)
			v45[v47] = nil
		else
			local v50 = v_u_14(v48)
			v44.set = v44.set or {}
			v44.set[v47] = v50
			v45[v47] = v50
		end
	end
	for v51, v52 in pairs(p42.rows) do
		if v51 == p43 or v46[v51] == v52.v then
			continue
		end
		v44.rows = v44.rows or {}
		local v53 = v44.rows
		local v54 = v52.row
		table.insert(v53, v54)
		v46[v51] = v52.v
	end
	for v55 in pairs(v46) do
		if p42.rows[v55] then
			continue
		end
		v44.gone = v44.gone or {}
		local v56 = v44.gone
		table.insert(v56, v55)
		v46[v55] = nil
	end
	return v44
end
function v_u_1.Reset(p57) -- name: Reset
	p57.profile = nil
	p57.social = nil
end
function v_u_1.ReadProfile(p58, p59) -- name: ReadProfile
	-- upvalues: (copy) v_u_14
	if p59.full then
		p58.profile = p59.full
		p58.n = p59.n
		return v_u_14(p58.profile)
	end
	local v60 = p58.profile
	if not v60 or p58.n + 1 ~= p59.n then
		p58.profile = nil
		p58.n = p59.n
		return nil
	end
	p58.n = p59.n
	for v61, v62 in pairs(p59.set or {}) do
		v60[v61] = v62
	end
	for _, v63 in ipairs(p59.drop or {}) do
		v60[v63] = nil
	end
	for v64, v65 in pairs(p59.records or {}) do
		local v66 = v60[v64]
		for v67, v68 in pairs(v65.set or {}) do
			v66[v67] = v68
		end
		for _, v69 in ipairs(v65.drop or {}) do
			v66[v69] = nil
		end
	end
	return v_u_14(v60)
end
function v_u_1.ReadSocial(p70, p71) -- name: ReadSocial
	-- upvalues: (copy) v_u_14
	if p71.fresh then
		p70.social = {}
		p70.order = {}
		p70.rows = {}
	elseif not p70.social or p70.sn + 1 ~= p71.n then
		p70.social = nil
		p70.sn = p71.n
		return nil
	end
	p70.sn = p71.n
	local v72 = p70.social
	for v73, v74 in pairs(p71.set or {}) do
		v72[v73] = v74
	end
	for _, v75 in ipairs(p71.drop or {}) do
		v72[v75] = nil
	end
	for _, v76 in ipairs(p71.rows or {}) do
		if not p70.rows[v76.id] then
			local v77 = p70.order
			local v78 = v76.id
			table.insert(v77, v78)
		end
		p70.rows[v76.id] = v76
	end
	for _, v79 in ipairs(p71.gone or {}) do
		local v80 = table.find(p70.order, v79)
		if v80 then
			table.remove(p70.order, v80)
		end
		p70.rows[v79] = nil
	end
	local v81 = v_u_14(v72)
	v81.guilds = v81.guilds or {}
	v81.players = {}
	for v82, v83 in ipairs(p70.order) do
		v81.players[v82] = p70.rows[v83]
	end
	return v81
end
return v_u_1
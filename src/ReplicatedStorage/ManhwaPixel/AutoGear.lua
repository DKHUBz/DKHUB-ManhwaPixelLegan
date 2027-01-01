-- Path : ReplicatedStorage.ManhwaPixel.AutoGear
local function v_u_3(p1, p2) -- name: better
	if p1.power == p2.power then
		if p1.changes == p2.changes then
			if p1[1] == p2[1] then
				return p1[2] < p2[2]
			else
				return p1[1] < p2[1]
			end
		else
			return p1.changes < p2.changes
		end
	else
		return p1.power > p2.power
	end
end
local function v_u_28(p4, p5, p6, p7, p8, p9) -- name: candidates
	local v10 = table.clone(p4)
	for _, v11 in ipairs(p5) do
		table.insert(v10, v11)
	end
	table.sort(v10)
	if #v10 <= 20 then
		return v10
	end
	local v12 = {}
	for v13 = 1, #p7 do
		if p9[v13][1] and p9[v13][2] then
			continue
		end
		local v14 = {}
		for _, v15 in ipairs(v10) do
			local v16 = {
				["uid"] = v15,
				["power"] = p8[v13](v15, "")
			}
			table.insert(v14, v16)
		end
		table.sort(v14, function(p17, p18)
			local v19
			if p17.power > p18.power then
				v19 = true
			elseif p17.power == p18.power then
				v19 = p17.uid < p18.uid
			else
				v19 = false
			end
			return v19
		end)
		table.insert(v12, v14)
	end
	local v20 = {}
	local v21 = {}
	local v22 = {}
	for v23 = 1, #v10 do
		for _, v24 in ipairs(v12) do
			local v25 = v24[v23].uid
			local v26 = p6[v25]
			if v20[v25] or (v21[v26] or 0) >= 4 then
				continue
			end
			v21[v26] = (v21[v26] or 0) + 1
			v20[v25] = true
			table.insert(v22, v25)
		end
		if #v22 < 12 then
			break
		end
	end
	for _, v27 in ipairs(p4) do
		if v20[v27] then
			continue
		end
		table.insert(v22, v27)
	end
	table.sort(v22)
	return v22
end
local function v_u_47(p_u_29, p_u_30, p31, p_u_32, p_u_33) -- name: choices
	-- upvalues: (copy) v_u_3
	local v_u_34 = {}
	local function v40(p35, p36) -- name: add
		-- upvalues: (copy) p_u_32, (copy) p_u_29, (copy) p_u_30, (copy) v_u_34, (copy) p_u_33
		if p35 == "" or (p36 == "" or p_u_32[p35] ~= p_u_32[p36]) then
			if p35 == "" and p_u_29[1] ~= "" or p36 == "" and p_u_29[2] ~= "" then
				return
			elseif (not p_u_30[1] or p35 == p_u_29[1]) and (not p_u_30[2] or p36 == p_u_29[2]) then
				local v37 = (p35 == p_u_29[1] and 0 or 1) + (p36 == p_u_29[2] and 0 or 1)
				local v38 = v_u_34
				local v39 = {
					p35,
					p36,
					["power"] = p_u_33(p35, p36),
					["changes"] = v37
				}
				table.insert(v38, v39)
			end
		else
			return
		end
	end
	if p_u_30[1] or p_u_30[2] then
		v40(p_u_29[1], p_u_29[2])
		if not (p_u_30[1] and p_u_30[2]) then
			local v41 = p_u_30[1] and 2 or 1
			for _, v42 in ipairs(p31) do
				if v42 == p_u_29[v41] then
					continue
				end
				if v41 == 1 then
					v40(v42, p_u_29[2])
				else
					v40(p_u_29[1], v42)
				end
			end
		end
	else
		if p_u_29[1] == "" and p_u_29[2] == "" then
			v40("", "")
		end
		for v43, v44 in ipairs(p31) do
			if p_u_29[2] == "" then
				v40(v44, "")
			elseif p_u_29[1] == "" then
				v40("", v44)
			end
			for v45 = v43 + 1, #p31 do
				local v46 = p31[v45]
				if v44 == p_u_29[2] or v46 == p_u_29[1] then
					v40(v46, v44)
				else
					v40(v44, v46)
				end
			end
		end
	end
	table.sort(v_u_34, v_u_3)
	return v_u_34
end
local function v_u_69(p_u_48, p_u_49, p50, p51) -- name: assign
	local v_u_52 = {
		[#p_u_48 + 1] = 0
	}
	for v53 = #p_u_48, 1, -1 do
		v_u_52[v53] = v_u_52[v53 + 1] + p_u_49[v53][1].power
	end
	local v_u_54 = p50
	local v_u_55 = p51
	local v_u_56 = 0
	local v_u_57 = {}
	local v_u_58 = {}
	local function v_u_68(p59, p60, p61) -- name: search
		-- upvalues: (copy) p_u_48, (ref) v_u_55, (ref) v_u_56, (ref) v_u_54, (copy) v_u_58, (copy) p_u_49, (copy) v_u_52, (copy) v_u_57, (copy) v_u_68
		if #p_u_48 < p59 then
			if v_u_55 < p60 or p60 == v_u_55 and p61 < v_u_56 then
				v_u_54 = {}
				v_u_55 = p60
				v_u_56 = p61
				for v62, v63 in ipairs(p_u_48) do
					v_u_54[v63] = { v_u_58[v62][1], v_u_58[v62][2] }
				end
			end
			return
		end
		for _, v64 in ipairs(p_u_49[p59]) do
			local v65 = p60 + v64.power + v_u_52[p59 + 1]
			if v65 < v_u_55 or v65 == v_u_55 and v_u_56 <= p61 then
				break
			end
			local v66 = v64[1]
			local v67 = v64[2]
			if v_u_57[v66] or v_u_57[v67] then
				continue
			end
			v_u_58[p59] = v64
			if v66 ~= "" then
				v_u_57[v66] = true
			end
			if v67 ~= "" then
				v_u_57[v67] = true
			end
			v_u_68(p59 + 1, p60 + v64.power, p61 + v64.changes)
			v_u_57[v66] = nil
			v_u_57[v67] = nil
		end
	end
	v_u_68(1, 0, 0)
	return v_u_54, v_u_55
end
return function(p_u_70, p71, p72, p73)
	-- upvalues: (copy) v_u_28, (copy) v_u_47, (copy) v_u_69
	local v74 = {}
	for _, v75 in ipairs(p72) do
		v74[v75] = table.clone(p71.heroes[v75].gear)
	end
	local v76 = p_u_70.TeamPower(p71, p72)
	if p73 == "team" or #p72 == 0 then
		return v74, v76
	else
		local v77 = {}
		local v78 = {}
		local v79 = {}
		for _, v80 in pairs(p71.heroes) do
			for _, v81 in pairs(v80.gear) do
				v77[v81] = true
			end
		end
		for _, v82 in pairs(p71.suspendedLoadouts or {}) do
			for _, v83 in pairs(v82) do
				v78[v83] = true
			end
		end
		if p71.reforgePending and p71.reforgePending.uid then
			v78[p71.reforgePending.uid] = true
		end
		local v84 = {}
		local v85 = {}
		local v86 = {}
		for v87, v88 in pairs(p71.gear) do
			v79[v87] = p_u_70.GearFamily(v88.def)
			if v77[v87] or v78[v87] then
				continue
			end
			table.insert(v84, v87)
		end
		for v89, v90 in ipairs(p72) do
			local v91 = p_u_70.Expeditions.Away(p71, v90)
			v85[v89] = {}
			local v92 = v74[v90][1]
			if v91 or v78[v92] then
				v85[v89][1] = true
			elseif v92 ~= "" then
				table.insert(v86, v92)
			end
			local v93 = v74[v90][2]
			if v91 or v78[v93] then
				v85[v89][2] = true
			else
				if v93 == "" then
					continue
				end
				table.insert(v86, v93)
			end
		end
		local v_u_94 = p_u_70.ResolvePreset(p71, p72, p71.teamSlot)
		local v_u_95 = table.clone(p71)
		v_u_95.heroes = table.clone(p71.heroes)
		local v96 = {}
		local v97 = {}
		for v98, v_u_99 in ipairs(p72) do
			local v_u_100 = table.clone(p71.heroes[v_u_99])
			v_u_100.gear = { "", "" }
			v_u_95.heroes[v_u_99] = v_u_100
			v96[v98] = function(p101, p102)
				-- upvalues: (copy) v_u_100, (copy) p_u_70, (copy) v_u_95, (copy) v_u_99, (copy) v_u_94
				local v103 = v_u_100.gear
				local v104 = v_u_100.gear
				v103[1] = p101
				v104[2] = p102
				return p_u_70.HeroStats(v_u_95, v_u_99, v_u_94[v_u_99] or false).power
			end
		end
		local v105 = v_u_28(v86, v84, v79, p72, v96, v85)
		for v106, v107 in ipairs(p72) do
			v97[v106] = v_u_47(v74[v107], v85[v106], v105, v79, v96[v106])
			if #v97[v106] ~= 0 then
				continue
			end
			return v74, v76
		end
		local v108, v109 = v_u_69(p72, v97, v74, v76)
		if v109 <= v76 then
			return v74, v76
		else
			for _, v110 in ipairs(p72) do
				v_u_95.heroes[v110].gear = v108[v110]
			end
			local v111 = p_u_70.TeamPower(v_u_95, p72)
			if v111 <= v76 then
				return v74, v76
			else
				return v108, v111
			end
		end
	end
end
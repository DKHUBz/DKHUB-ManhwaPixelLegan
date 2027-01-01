-- Path : ReplicatedStorage.ManhwaPixel.BattleStream
local v1 = {}
local function v_u_7(p2, p3) -- name: equal
	-- upvalues: (copy) v_u_7
	if p2 == p3 then
		return true
	end
	if type(p2) ~= "table" or type(p3) ~= "table" then
		return false
	end
	for v4, v5 in pairs(p2) do
		if v_u_7(v5, p3[v4]) then
			continue
		end
		return false
	end
	for v6 in pairs(p3) do
		if p2[v6] ~= nil then
			continue
		end
		return false
	end
	return true
end
local function v_u_12(p8) -- name: copy
	-- upvalues: (copy) v_u_12
	if type(p8) ~= "table" then
		return p8
	end
	local v9 = table.clone(p8)
	for v10, v11 in pairs(p8) do
		if type(v11) ~= "table" then
			continue
		end
		v9[v10] = v_u_12(v11)
	end
	return v9
end
local function v_u_24(p13, p14) -- name: changes
	-- upvalues: (copy) v_u_7
	if #p13 ~= #p14 then
		return nil
	end
	local v15 = {}
	for v16, v17 in ipairs(p13) do
		local v18 = p14[v16]
		if v17.id ~= v18.id or v17.key ~= v18.key then
			return nil
		end
		local v19 = nil
		local v20 = nil
		for v21, v22 in pairs(v17) do
			if v_u_7(v22, v18[v21]) then
				continue
			end
			v19 = v19 or {}
			v19[v21] = v22
		end
		for v23 in pairs(v18) do
			if v17[v23] ~= nil then
				continue
			end
			v20 = v20 or {}
			table.insert(v20, v23)
		end
		if not (v19 or v20) then
			break
		end
		table.insert(v15, {
			["slot"] = v16,
			["set"] = v19,
			["drop"] = v20
		})
	end
	return v15
end
function v1.ShouldSend(p25, p26, p27) -- name: ShouldSend
	-- upvalues: (copy) v_u_7
	if p26 or not (p25.p and p25.p.settings) then
		return true
	else
		local v28 = p25.b
		local v29 = p25.unitStream
		if v28 then
			if v29 and (v29.id == v28.id and (p25.sentBattle == v28.id and (v29.wave == v28.wave and v29.done == v28.done))) and (v29.paused == (v28.paused or v28.lootBlocked) and v29.speed == v28.speed) then
				if v28.done then
					return v28.seq ~= p25.sentSeq or not v_u_7(v29.finalResult, p25.result) or p27 % 20 == 0
				else
					return not p25.p.settings.dataSaver and true or (v28.seq - (p25.sentSeq or 0) >= 24 and true or p27 % 4 == 0)
				end
			else
				return true
			end
		else
			return v29 and v29.id ~= nil and true or p27 % 20 == 0
		end
	end
end
function v1.Encode(p30, p31) -- name: Encode
	-- upvalues: (copy) v_u_24, (copy) v_u_7, (copy) v_u_12
	local v32 = p31.battle
	if not v32 then
		table.clear(p30)
		return p31
	end
	local v33 = (p30.n or 0) + 1
	local v34
	if p30.units and (p30.id == v32.id and (p30.wave == v32.wave and (p30.done == v32.done and (p30.age < 29 and not p31.profile)))) then
		v34 = v_u_24(v32.units, p30.units)
	else
		v34 = nil
	end
	p30.units = v32.units
	p30.n = v33
	p30.id = v32.id
	p30.wave = v32.wave
	p30.done = v32.done
	p30.age = v34 and (p30.age + 1 or 0) or 0
	p30.paused = v32.paused
	p30.speed = v32.speed
	if v32.done then
		if not v_u_7(p30.finalResult, p31.result) then
			p30.finalResult = v_u_12(p31.result)
		end
	else
		p30.finalResult = nil
	end
	local v35 = table.clone(p31)
	v35.unitFrame = v33
	if v34 then
		v35.battle = table.clone(v32)
		v35.battle.units = nil
		v35.unitPatch = v34
	end
	return v35
end
function v1.Decode(p36, p37) -- name: Decode
	-- upvalues: (copy) v_u_12
	local v38 = p37.battle
	if not (v38 and p37.unitFrame) then
		table.clear(p36)
		return true
	end
	local v39 = p37.unitPatch
	if v39 then
		if not p36.units or (v38.id ~= p36.id or p36.n + 1 ~= p37.unitFrame) then
			return false
		end
		for _, v40 in ipairs(v39) do
			local v41 = p36.units[v40.slot]
			if not v41 then
				return false
			end
			if v40.drop then
				for _, v42 in ipairs(v40.drop) do
					v41[v42] = nil
				end
			end
			if not v40.set then
				continue
			end
			for v43, v44 in pairs(v40.set) do
				v41[v43] = v44
			end
		end
		v38.units = v_u_12(p36.units)
	else
		p36.units = v_u_12(v38.units)
	end
	p36.n = p37.unitFrame
	p36.id = v38.id
	p37.unitFrame = nil
	p37.unitPatch = nil
	return true
end
return v1
-- Path : ReplicatedStorage.ManhwaPixel.UPD2Passives
local v1 = {}
local function v_u_6(p2, p3) -- name: ledger
	local v4 = p2.raidShared and (p3.ownerId or p3.id) or p3.side
	local v5 = p2.upd2State
	if not v5 then
		v5 = {}
		p2.upd2State = v5
	end
	if not v5[v4] then
		v5[v4] = {}
	end
	return v5[v4]
end
function v1.shieldSpent(p7, p8, p9) -- name: shieldSpent
	-- upvalues: (copy) v_u_6
	if p9 > 0 and (p8.shield <= 0 and p8.key == "hanislat") then
		local v10 = p8.upd2Passive and (p8.ud1Kit and p8.loadout and not (p8.summoned or p8.arenaNPC))
		if v10 then
			v10 = p8.hp > 0
		end
		if v10 then
			local v11 = v_u_6(p7, p8)
			local v12 = p8.upd2Passive
			if p7.time + 1e-7 >= (v11.hanReady or 0) then
				local v13 = v12.energy
				local v14
				if p8.hp <= 0 or (p8.status.seal or (p8.status.despair or p8.energy >= 100)) then
					v14 = false
				else
					local v15 = p8.energy + v13
					p8.energy = math.min(100, v15)
					v14 = true
				end
				if v14 then
					v11.hanReady = p7.time + v12.cooldown
				end
			end
			return
		end
	end
end
function v1.outgoing(p16, p17, p18, p19, p20, p21, p22) -- name: outgoing
	local v23
	if p19 or p20 ~= nil and p20 ~= "skill" or p17.side == p18.side then
		v23 = nil
	else
		local v24 = p17.upd2Passive and (p17.ud1Kit and p17.loadout and not (p17.summoned or p17.arenaNPC))
		if v24 then
			v24 = p17.hp > 0
		end
		if v24 then
			v23 = p17.upd2Passive
		else
			v23 = nil
		end
	end
	if v23 then
		if p17.key == "sera" and (p18.status.slow or p18.hp > p18.maxHp * 0.8) then
			p21 = p21 * (1 + v23.bonus)
		elseif p17.key == "hanislat" and p17.shield > 0 then
			p22(p17, p16.time)
			if p17.shield > 0 then
				p21 = p21 * (1 + v23.bonus)
			end
		elseif p17.key == "jinhyeok" and p17.patternTarget == p18.id then
			local v25 = p17.patternHits or 0
			p21 = p21 * (1 + v23.perHit * v25)
			if v23.limit <= v25 then
				return p21, v23.penetration
			end
		end
	end
	return p21, 0
end
function v1.connected(p26, p27, p28, p29, p30, p31) -- name: connected
	local v32
	if p29 or p30 ~= nil and p30 ~= "skill" or p27.side == p28.side then
		v32 = nil
	else
		local v33 = p27.upd2Passive and (p27.ud1Kit and p27.loadout and not (p27.summoned or p27.arenaNPC))
		if v33 then
			v33 = p27.hp > 0
		end
		if v33 then
			v32 = p27.upd2Passive
		else
			v32 = nil
		end
	end
	if v32 then
		if p27.key == "hanislat" and p30 == "skill" then
			p26:Status(p27, "shield", p27, v32.duration, v32.shield, true, "han_guard")
			return
		elseif p27.key == "jinhyeok" then
			local v34 = v32.limit
			local v35 = (p27.patternTarget == p28.id and (p27.patternHits or 0) or 0) + 1
			p27.patternHits = math.min(v34, v35)
			p27.patternTarget = p28.id
		elseif p27.key == "kangwoo" and p31 > 0 then
			local v36 = v32.limit
			local v37 = (p27.demonStacks or 0) + 1
			p27.demonStacks = math.min(v36, v37)
			local v38 = p31 * v32.drain
			local v39 = p27.maxHp * v32.cap
			p26:Heal(p27, math.min(v38, v39), p27, nil, nil, true)
		end
	else
		return
	end
end
function v1.incoming(p40, p41) -- name: incoming
	if p40.demonStacks and p40.key == "kangwoo" then
		local v42 = p40.upd2Passive and (p40.ud1Kit and p40.loadout and not (p40.summoned or p40.arenaNPC))
		if v42 then
			v42 = p40.hp > 0
		end
		if v42 then
			return p41 * (1 - p40.demonStacks * p40.upd2Passive.reduction)
		end
	end
	return p41
end
function v1.survived(p43, p44) -- name: survived
	-- upvalues: (copy) v_u_6
	if p44.key == "kangwoo" then
		local v45 = p44.upd2Passive and (p44.ud1Kit and p44.loadout and not (p44.summoned or p44.arenaNPC))
		if v45 then
			v45 = p44.hp > 0
		end
		if v45 then
			local v46 = p44.upd2Passive
			if p44.hp > p44.maxHp * v46.threshold then
				return
			else
				local v47 = v_u_6(p43, p44)
				if not v47.emergencyUsed then
					local v48 = p44.shield
					p43:Status(p44, "shield", p44, v46.duration, v46.shield, true, "predation_ward")
					if v48 < p44.shield then
						v47.emergencyUsed = true
					end
				end
			end
		end
	end
end
function v1.skill(p49, p50, p51) -- name: skill
	-- upvalues: (copy) v_u_6
	local v52 = p50.upd2Passive and (p50.ud1Kit and p50.loadout and not (p50.summoned or p50.arenaNPC))
	if v52 then
		v52 = p50.hp > 0
	end
	if v52 then
		local v53 = p50.upd2Passive
		if p50.key == "frey" then
			local v54 = v_u_6(p49, p50)
			local v55 = v53.charges
			local v56 = (v54.charges or 0) + 1
			v54.charges = math.min(v55, v56)
		elseif p50.key == "yurnet" then
			local v57 = p51(p49, p50, "friend")[1]
			if not v57 or v57.hp <= 0 then
				return
			end
			p49:Status(v57, "shield", p50, v53.duration, v53.shield, true, "grimoire_ward")
			p49:Heal(v57, v57.maxHp * v53.heal, p50, true, nil, true)
			local v58 = v53.energy
			if v57.hp > 0 and not (v57.status.seal or v57.status.despair) then
				if v57.energy >= 100 then
					return
				end
				local v59 = v57.energy + v58
				v57.energy = math.min(100, v59)
			end
		end
	else
		return
	end
end
function v1.ultimate(p60, p61) -- name: ultimate
	-- upvalues: (copy) v_u_6
	if p61.key == "frey" then
		local v62 = p61.upd2Passive and (p61.ud1Kit and p61.loadout and not (p61.summoned or p61.arenaNPC))
		if v62 then
			v62 = p61.hp > 0
		end
		if v62 then
			local v63 = v_u_6(p60, p61)
			local v64 = p61.upd2Passive
			if (v63.charges or 0) < v64.charges then
				return 1
			end
			v63.charges = 0
			local v65 = v64.energy
			if p61.hp > 0 and (not p61.status.seal and (not p61.status.despair and p61.energy < 100)) then
				local v66 = p61.energy + v65
				p61.energy = math.min(100, v66)
			end
			return 1 + v64.bonus
		end
	end
	return 1
end
return table.freeze(v1)
-- Path : ReplicatedStorage.ManhwaPixel.RushCombat
require(script.Parent.GameData)
local v_u_1 = require(script.Parent.RushRules)
local v8 = {
	["Spawn"] = function(p2) -- name: Spawn
		-- upvalues: (copy) v_u_1
		local v3 = v_u_1.Bosses[p2.wave]
		local v4, v5 = v_u_1.Stats(p2.wave, p2.rushRules)
		local v6 = {
			["id"] = "E" .. p2.wave .. "_1",
			["side"] = 2,
			["slot"] = 1,
			["rushBoss"] = p2.wave,
			["name"] = v3.name,
			["art"] = "Enemies",
			["row"] = v3.enemy - 1,
			["element"] = v3.element,
			["hp"] = v4,
			["maxHp"] = v4,
			["atk"] = v5,
			["crit"] = 0.05,
			["critMult"] = 1.5,
			["dr"] = v3.dr or 0,
			["dodge"] = v3.dodge or 0,
			["ls"] = 0,
			["sp"] = 0,
			["en"] = 0,
			["baseEnergy"] = 17,
			["interval"] = v3.interval,
			["energy"] = 0,
			["shield"] = 0,
			["status"] = {},
			["immune"] = v3.immune,
			["gear"] = {},
			["pose"] = "idle",
			["poseAt"] = p2.time,
			["busy"] = 0,
			["nextAt"] = p2.time + 1.1,
			["boss"] = true,
			["special"] = v3.special,
			["specialKind"] = "rush",
			["specialScale"] = 0.75,
			["tint"] = v3.tint
		}
		p2.rushBeast = false
		p2.rushFury = 0
		p2.rushRamp = 0
		p2.rushRegenAt = p2.time + 1
		local v7 = p2.units
		table.insert(v7, v6)
		if v3.shield then
			p2:Status(v6, "shield", v6, 120, v3.shield)
		end
		p2:Event("wave", nil, nil, p2.wave, {
			["boss"] = true
		})
	end
}
local function v_u_22(p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19) -- name: hit
	local v20 = p9.queue
	local v21 = {
		["at"] = nil,
		["a"] = nil,
		["t"] = nil,
		["m"] = nil,
		["special"] = nil,
		["kind"] = "rush_hit",
		["retarget"] = nil,
		["status"] = nil,
		["dur"] = nil,
		["value"] = nil,
		["energy"] = nil,
		["counter"] = nil,
		["at"] = p9.time + p12,
		["a"] = p10.id
	}
	if p11 then
		p11 = p11.id
	end
	v21.t = p11
	v21.m = p13
	v21.special = p14
	v21.retarget = not p14
	v21.status = p15
	v21.dur = p16
	v21.value = p17
	v21.energy = p18
	v21.counter = p19
	table.insert(v20, v21)
end
function v8.Normal(p23, p24, p25) -- name: Normal
	-- upvalues: (copy) v_u_1, (copy) v_u_22
	local v26 = v_u_1.Bosses[p24.rushBoss]
	p24.attackCount = (p24.attackCount or 0) + 1
	local v27 = (p24.attackCount - 1) % #v26.attacks + 1
	local v28 = v26.attacks[v27]
	p24.pose = "attack"
	p24.poseAt = p23.time
	p24.busy = p23.time + 0.9
	p24.target = p25.id
	p23:Event("attack", p24, p25)
	local v29 = v26.sweep and v27 == 2 and (p23:Living(1) or { p25 }) or { p25 }
	local v30 = true
	for _, v31 in ipairs(v29) do
		for _, v32 in ipairs(v28) do
			v_u_22(p23, p24, v31, v32[1], v32[2], false, nil, nil, nil, v30)
			v30 = false
		end
	end
end
function v8.Special(p33, p34) -- name: Special
	-- upvalues: (copy) v_u_1, (copy) v_u_22
	local v35 = v_u_1.Bosses[p34.rushBoss]
	p34.busy = p33.time + v35.busy
	p34.nextAt = p34.busy + 0.1
	for _, v36 in ipairs(v35.steps) do
		for v37 = 1, v36[6] or 1 do
			local v38 = v36[8] == false and { p33:Target(p34) } or p33:Living(1)
			for _, v39 in ipairs(v38) do
				if not v39 then
					continue
				end
				v_u_22(p33, p34, v39, v36[1] + (v37 - 1) * (v36[7] or 0), v36[2] * 0.75, true, v36[3], v36[4], v36[5])
			end
		end
	end
end
function v8.Impact(p40, p41, p42, p43) -- name: Impact
	-- upvalues: (copy) v_u_1
	if p41.kind ~= "rush_hit" then
		return false
	end
	if p41.energy and not (p42.status.seal or p42.status.despair) then
		local v44 = p42.energy + 17
		p42.energy = math.min(100, v44)
	end
	if not p43 then
		return true
	end
	local v45 = p40:Damage(p42, p43, p41.m, p41.special)
	if v45 and v45 > 0 then
		local v46 = v_u_1.Bosses[p42.rushBoss]
		if p41.status then
			p40:Status(p43, p41.status, p42, p41.dur, p41.value)
		end
		if not (p41.special or p41.counter) then
			if v46.drain then
				local v47 = p43.energy - v46.drain
				p43.energy = math.max(0, v47)
			end
			if p41.energy and (v46.normalStatus and p40.rng:NextNumber() < v46.normalStatus[2]) then
				p40:Status(p43, v46.normalStatus[1], p42, v46.normalStatus[3])
			end
		end
	end
	return true
end
function v8.Damaged(p48, p49, p50, p51, p52) -- name: Damaged
	-- upvalues: (copy) v_u_1, (copy) v_u_22
	if p50.rushBoss and (p51 > 0 and p50.hp > 0) then
		local v53 = v_u_1.Bosses[p50.rushBoss]
		if v53.ramp then
			local v54 = v53.rampMax
			local v55 = (p48.rushRamp or 0) + v53.ramp
			p48.rushRamp = math.min(v54, v55)
		end
		if not p52 and p49.side ~= p50.side then
			if v53.burnBack and p48.rng:NextNumber() < v53.burnBack then
				p48:Status(p49, "burn", p50, 5, 0.05)
			end
			if v53.counter and p48.rng:NextNumber() < v53.counter[1] then
				v_u_22(p48, p50, p49, 0.12, v53.counter[2], false, nil, nil, nil, false, true)
			end
		end
	end
end
function v8.Tick(p56) -- name: Tick
	-- upvalues: (copy) v_u_1
	local v57 = p56:Living(2)[1]
	if v57 and v57.rushBoss then
		local v58 = v_u_1.Bosses[v57.rushBoss]
		local v59 = p56.rushRules
		if not p56.rushBeast and v57.hp <= v57.maxHp * v59.beastAt then
			p56.rushBeast = true
			v57.interval = v57.interval * (v58.beastSpeed or v59.beastSpeed)
			local v60 = v57.nextAt
			local v61 = p56.time + 0.5
			v57.nextAt = math.min(v60, v61)
			if not p56.bossNuke then
				local v62 = p56.nextBossNuke or (1 / 0)
				local v63 = p56.time + 1.5
				p56.nextBossNuke = math.min(v62, v63)
			end
			local v64 = {}
			local v65 = 100 * (v58.beastAtk or v59.beastAtk)
			v64.atk = math.floor(v65)
			p56:Event("beastmode", v57, nil, 0, v64)
		end
		local v66 = p56.time - p56.waveStartedAt
		local v67
		if v59.furyAfter <= v66 then
			local v68 = (v66 - v59.furyAfter) / v59.furyEvery
			v67 = math.floor(v68) + 1 or 0
		else
			v67 = 0
		end
		if (p56.rushFury or 0) < v67 then
			p56.rushFury = v67
			local v69 = {}
			local v70 = v67 * v59.furyPer * 100 + 0.5
			v69.pct = math.floor(v70)
			p56:Event("fury", v57, nil, v67, v69)
		end
		v57.rushBonus = (not p56.rushBeast or v58.beastAtk or (v59.beastAtk or 0)) + v67 * v59.furyPer + (p56.rushRamp or 0) + (v58.lowHp and v57.hp < v57.maxHp * v58.lowHp[1] and (v58.lowHp[2] or 0) or 0)
		if v58.regen and p56.time >= (p56.rushRegenAt or 0) then
			p56.rushRegenAt = p56.time + 1
			p56:Heal(v57, v57.maxHp * v58.regen, v57)
		end
	end
end
return v8
-- Path : ReplicatedStorage.ManhwaPixel.WinterCombat
local v_u_1 = require(script.Parent.WinterCatalog)
local v_u_2 = require(script.Parent.WinterState)
local v_u_3 = require(script.Parent.WinterSignal)
local v4 = {}
local function v_u_9(p5, p6) -- name: live
	local v7 = p5:Living(p6)
	for v8 = #v7, 1, -1 do
		if not v7[v8].summoned then
			continue
		end
		table.remove(v7, v8)
	end
	return v7
end
local function v_u_15(p10, p11) -- name: weak
	local v12 = p10.hp * p11.maxHp
	local v13 = p11.hp * p10.maxHp
	local v14
	if v12 < v13 then
		v14 = true
	elseif v12 == v13 then
		v14 = p10.slot < p11.slot
	else
		v14 = false
	end
	return v14
end
function v4.pet(p16, p17, p18) -- name: pet
	-- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_15
	local v19 = v_u_9(p16, p17.side)
	local v20 = p16:Living(3 - p17.side)
	if v19[1] and v20[1] then
		p17.atk = v19[1].atk
		local v21 = v20[1]
		if p18 == 1 then
			v21 = v20[#v20]
		elseif p18 == 5 then
			for _, v22 in ipairs(v20) do
				if v22.hp <= v21.hp then
					continue
				end
				v21 = v22
			end
		end
		p16:Event("pet_cast", p17, v21, p18, {
			["name"] = v_u_1.specs[p18][2]
		})
		if p18 == 1 or p18 == 5 then
			p16:Damage(p17, v21, 0, true, p17.atk * (p18 == 1 and 1.6 or 2.4), "ud1pet")
			if p18 == 1 then
				p16:Status(v21, "armorbreak", p17, 4, 0.06)
			end
		elseif p18 == 4 then
			p16:Status(v21, "weaken", p17, 4, 0.08)
		elseif p18 == 6 then
			for _, v23 in ipairs(v20) do
				p16:Damage(p17, v23, 0, true, p17.atk * 1.4, "ud1pet")
			end
			table.sort(v19, v_u_15)
			p16:Status(v19[1], "shield", p17, 4, 0.08)
		end
		for _, v24 in ipairs(v19) do
			if p18 == 2 or p18 == 6 then
				p16:Heal(v24, v24.maxHp * (p18 == 2 and 0.07 or 0.06), p17)
				v24.status.slow = nil
			elseif p18 == 3 then
				p16:Status(v24, "haste", p17, 4, 0.12)
				if v24.status.seal or v24.status.despair then
					continue
				end
				local v25 = v24.energy + 4
				v24.energy = math.min(100, v25)
			elseif p18 == 4 then
				p16:Status(v24, "shield", p17, 5, 0.08)
			else
				if p18 ~= 5 then
					continue
				end
				p16:Status(v24, "might", p17, 4, 0.1)
				if v24.status.seal or v24.status.despair then
					continue
				end
				local v26 = v24.energy + 5
				v24.energy = math.min(100, v26)
			end
		end
	end
end
function v4.basic(p27, p28, p29) -- name: basic
	-- upvalues: (copy) v_u_1
	if p28.key == v_u_1.actor and p28.attackCount % 4 == 0 then
		p27:Schedule(p28, p29, 0.36, 0, false, "train_stamp", false)
	end
	if p28.wGear == 1 and p28.attackCount % 4 == 0 then
		p27:Schedule(p28, p29, 0.34, 0, false, "train_glove", false)
	end
	if p28.wSecret == 3 and ((p28.wCharge or 0) > 0 and p27.time <= p28.wUntil) then
		p28.wCharge = p28.wCharge - 1
		p27:Schedule(p28, p29, 0.35, 0.35, false, "train_star", false)
	end
end
function v4.impact(p30, p31, p32, p33) -- name: impact
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_9, (copy) v_u_15
	if p33 and p33.hp > 0 then
		local v34 = p33.shield > 0
		if p31.kind == "train_stamp" then
			local v35
			if v34 then
				v35 = p32.awake and 1.1 or 0.9
			else
				v35 = p32.awake and 0.6 or 0.45
			end
			if p30:Damage(p32, p33, v35, false, nil, "ticket") ~= nil and p32.key == v_u_1.actor then
				v_u_3.stamp(p30, p32, v34)
				return
			end
		else
			if p31.kind == "train_glove" then
				p30:Damage(p32, p33, v34 and 0.85 or 0.55, false, nil, "gear")
				return
			end
			if p31.kind == "train_star" then
				if p30:Damage(p32, p33, 0.35, false, nil, "gear") ~= nil and not (p32.status.seal or p32.status.despair) then
					local v36 = p32.energy + 2
					p32.energy = math.min(100, v36)
					return
				end
			elseif p31.kind == "train_express" then
				local v37 = p30:Living(3 - p32.side)
				local v38 = nil
				for v39 = #v37, 1, -1 do
					if v37[v39] == p33 then
						continue
					end
					v38 = v37[v39]
				end
				local v40 = p30:Damage(p32, p33, p32.awake and not v38 and 3.2 or 2.6, true, nil, "express") ~= nil
				if v38 then
					v40 = p30:Damage(p32, v38, 1.2, true, nil, "express") ~= nil and true or v40
				end
				if v40 and p32.key == v_u_1.actor then
					v_u_3.refund(p32)
				end
				if p32.awake then
					local v41 = v_u_9(p30, p32.side)
					table.sort(v41, v_u_15)
					local v42 = #v41
					for v43 = 1, math.min(v42, v34 and 2 or 1) do
						p30:Status(v41[v43], "shield", p32, 4, 0.1)
					end
				end
			end
		end
	end
end
function v4.injured(p44, p45) -- name: injured
	-- upvalues: (copy) v_u_9, (copy) v_u_15
	if p45.hp > 0 and (not p45.summoned and p45.key) then
		if p45.wGear == 2 and (p45.hp <= p45.maxHp * 0.4 and p45.wHeated ~= p44.wave) then
			p45.wHeated = p44.wave
			p44:Heal(p45, p45.maxHp * 0.08, p45)
			local v46 = v_u_9(p44, p45.side)
			table.sort(v46, v_u_15)
			for _, v47 in ipairs(v46) do
				if v47 == p45 then
					continue
				end
				p44:Status(v47, "shield", p45, 5, 0.08)
			end
		end
		local v48 = p45.side == 1 and "wBell1" or "wBell2"
		if p45.hp <= p45.maxHp * 0.35 and p44[v48] ~= p44.wave then
			for _, v49 in ipairs((v_u_9(p44, p45.side))) do
				if v49.wSecret ~= 4 or v49 == p45 then
					continue
				end
				p44[v48] = p44.wave
				p44:Heal(p45, p45.maxHp * 0.1, v49)
				local v50 = p44:Living(3 - p45.side)[1]
				if v50 then
					p44:Status(v50, "weaken", v49, 4, 0.1)
					return
				end
				return
			end
		end
	end
end
function v4.activate(p51, p52, p53, p54) -- name: activate
	-- upvalues: (copy) v_u_9
	if p54 == 1 or p54 == 3 then
		if p53 then
			p51:Damage(p52, p53, p54 == 1 and 2.4 or (p53.shield > 0 and 4.2 or 3.2), true, nil, "gear")
			if p54 == 1 then
				p51:Status(p53, "armorbreak", p52, 4, 0.08)
				return
			end
		end
	else
		for _, v55 in ipairs((v_u_9(p51, p52.side))) do
			p51:Status(v55, "shield", p52, 6, p54 == 4 and 0.16 or 0.14)
			if p54 ~= 4 then
				continue
			end
			for _, v56 in ipairs({
				"freeze",
				"stun",
				"burn",
				"poison",
				"bleed",
				"slow",
				"armorbreak",
				"weaken",
				"blind"
			}) do
				local v57 = v55.status[v56]
				if not v57 or (v57.locked or v57.uncleansable) then
					continue
				end
				v55.status[v56] = nil
			end
		end
	end
end
function v4.attach(p58, p59) -- name: attach
	-- upvalues: (copy) v_u_2
	local v60 = v_u_2.levels[p59]
	local v61 = p58:Living(2)[1]
	p58.winter = p59
	p58.maxWaves = 1
	p58.waveBoss = true
	p58.zone = 1
	p58.level = 1
	p58.phase = 1
	p58.chief = v61
	p58.auto = true
	p58.speed = 1
	p58.fxQueue = {}
	p58.cracks = 0
	p58.plus = 0
	v61.raidBoss = nil
	v61.modeUltimate = 33
	v61.wTrain = true
	v61.special = "MIDNIGHT CROSSING"
	v61.name = "JONG"
	v61.art = "TrainStag"
	v61.row = 0
	v61.sprite = 1
	v61.sheet = "big"
	v61.element = "water"
	v61.hp = v60[3]
	v61.maxHp = v60[3]
	v61.atk = v60[4]
	v61.interval = 1.65
	v61.immune = {
		["stun"] = true,
		["freeze"] = true,
		["timestop"] = true,
		["taunt"] = true
	}
	v61.nextAt = 1.1
	v61.attackCount = 0
	return p58
end
function v4.sweep(p62, p63, p64) -- name: sweep
	p63.attackCount = p63.attackCount + 1
	p63.pose = "attack"
	p63.target = p64.id
	p63.poseAt = p62.time
	p63.busy = p62.time + 0.93
	p63.nextAt = p62.time + 1.65
	p62:Event("attack", p63, p64)
	p62:Schedule(p63, p64, 0.33999999999999997, 0.3333333333333333, false, "normal")
	p62:Schedule(p63, p64, 0.45999999999999996, 0.3333333333333333, false, "normal")
	p62:Schedule(p63, p64, 0.58, 0.3333333333333333, false, "normal")
end
function v4.special(p65, p66) -- name: special
	p66.busy = p65.time + 1.3
	p66.nextAt = p66.busy + 0.2
	for _, v67 in ipairs(p65:Living(1)) do
		p65:Schedule(p66, v67, 0.87, 1.12, true, "crossing", false)
	end
end
function v4.tick(p68) -- name: tick
	-- upvalues: (copy) v_u_2
	local v69 = p68.chief
	if v69 and v69.hp > 0 then
		local v70 = v69.hp / v69.maxHp
		local v71 = (p68.time + 0.00001) / 10
		local v72 = math.floor(v71)
		v69.rushBonus = math.min(6, v72) * 0.15
		if v70 <= 0.65 and not p68.rang then
			p68.phase = 2
			p68.rang = true
			p68.bellUntil = p68.time + 9
			p68:Status(v69, "shield", v69, 9.5, 0.08)
			p68:Event("beast", v69, nil, 0, {
				["name"] = "BREAK THE BELL"
			})
		end
		if p68.bellUntil then
			if v69.shield <= 0 then
				p68.ringResult = 1
				p68.bellUntil = nil
				p68.signalEnd = p68.time + 5
				p68:Status(v69, "weaken", v69, 5, 0.15)
			elseif p68.time + 1e-6 >= p68.bellUntil then
				p68.ringResult = 2
				p68.bellUntil = nil
				p68.signalEnd = p68.time + 2
				for _, v73 in ipairs(p68:Living(1)) do
					p68:Damage(v69, v73, 1.4, true, nil, "bell")
				end
			end
		end
		if v70 <= 0.25 and p68.phase < 3 then
			p68.phase = 3
			local v74 = v_u_2.levels[p68.winter][4] * 1.2
			v69.atk = math.round(v74)
			p68:Event("beast", v69, nil, 0, {
				["name"] = "RED SIGNAL"
			})
		end
	end
end
return v4
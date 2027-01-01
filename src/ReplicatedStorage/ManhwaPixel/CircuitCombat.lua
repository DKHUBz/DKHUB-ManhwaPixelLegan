-- Path : ReplicatedStorage.ManhwaPixel.CircuitCombat
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = {}
local function v_u_10(p3, p4, p5) -- name: best
	local v6 = (-1 / 0)
	local v7 = nil
	for _, v8 in ipairs(p3) do
		local v9 = p4(v8)
		if v8 == p5 or v6 >= v9 then
			continue
		end
		v7 = v8
		v6 = v9
	end
	return v7
end
local function v_u_12(p11) -- name: low
	return -p11.hp / p11.maxHp
end
local function v_u_16(p13) -- name: cleanup
	-- upvalues: (copy) v_u_1
	local v14 = {}
	for v15 in pairs(p13.status) do
		if not (v_u_1.Statuses[v15] and v_u_1.Statuses[v15].bad) then
			continue
		end
		table.insert(v14, v15)
	end
	return v14
end
function v_u_2.Reset(p17, p18) -- name: Reset
	local v19 = p18.circuit
	if v19 then
		v19 = p18.circuit.seed
	end
	p18.circuit = nil
	if v19 and p18.hp > 0 then
		p17:Status(p18, "shield", p18, 6, 0.12 * v19)
	end
end
function v_u_2.Forced(p20, p21) -- name: Forced
	local v22 = p21.circuit
	if v22 and (v22.challenge and v22.challenge > p20.time) then
		local v23 = p20:Find(v22.forced)
		if v23 and (v23.hp > 0 and v23.side ~= p21.side) then
			return v23
		end
	end
end
function v_u_2.Target(p24, p25, p26) -- name: Target
	-- upvalues: (copy) v_u_10, (copy) v_u_12
	if p25.specialKind == "circuit" then
		local v27 = p25.key or p25.copiedKey
		local v28 = p24:Living(3 - p25.side)
		if v27 == "irene" then
			for _, v29 in ipairs(v28) do
				local v30 = v29.circuit
				if v30 then
					v30 = v29.circuit.tag
				end
				if not v30 or (v30.untilAt <= p24.time or v30.id == p25.id) then
					continue
				end
				return v29
			end
			return p26 or v28[1]
		elseif v27 == "endorsi" then
			return v_u_10(v28, function(p31)
				return p31.energy or 0
			end)
		elseif v27 == "ran" then
			return v_u_10(v28, function(p32)
				return -p32.interval
			end)
		elseif v27 == "seolah" then
			return v_u_10(v28, function(p33)
				return p33.slot
			end)
		elseif v27 == "julian" then
			return v_u_10(v28, function(p34)
				return p34.atk
			end)
		elseif v27 == "chloe" or (v27 == "seolhwa" or v27 == "evan") then
			return v_u_10(p24:Living(p25.side), v_u_12)
		elseif v27 == "jaeha" then
			return v_u_10(p24:Living(p25.side), function(p35)
				return -p35.energy
			end, p25) or p25
		elseif v27 == "minbyung" or (v27 == "akari" or (v27 == "desir" or v27 == "zack")) then
			return p25
		else
			return p26
		end
	else
		return p26
	end
end
function v_u_2.Special(p36, p37, p38) -- name: Special
	-- upvalues: (copy) v_u_16, (copy) v_u_1
	local v39 = p37.key or p37.copiedKey
	local v40 = ({
		["gun"] = 3,
		["goo"] = 2,
		["enryu"] = 3,
		["johan"] = 2,
		["seolah"] = 2
	})[v39] or 1
	if p37.awake and (v39 == "gun" or (v39 == "goo" or (v39 == "enryu" or v39 == "johan"))) then
		v40 = v40 + 1
	end
	if v39 == "romantica" then
		local v41 = #v_u_16(p38)
		v40 = math.min(3, v41) + 1
	end
	local v42 = v_u_1.Kit(v39, p37.awake)
	p37.busy = p36.time + v42.specialDuration
	local v43 = p37.nextAt
	local v44 = p37.busy + 0.1
	p37.nextAt = math.max(v43, v44)
	for v45 = 1, v40 do
		p36:Schedule(p37, p38, v42.specialContacts[v45], p38.hp, true, "circuit" .. v45, false)
	end
end
function v_u_2.Impact(p_u_46, p47, p_u_48, p_u_49) -- name: Impact
	-- upvalues: (copy) v_u_2, (copy) v_u_10, (copy) v_u_12, (copy) v_u_16
	local v50 = p47.kind
	local v51 = tonumber(v50:sub(8))
	local v52 = p_u_48.key or p_u_48.copiedKey
	local v_u_53 = p_u_48.awake
	local v54 = p_u_48.skillRate or 1
	local v55 = p_u_46:Living(p_u_48.side)
	local v56 = p_u_46:Living(3 - p_u_48.side)
	if not p_u_49 then
		local v57 = v52 ~= "seolhwa" and (v52 ~= "chloe" and (v52 ~= "jaeha" and v52 ~= "evan")) or v_u_2.Target(p_u_46, p_u_48, nil)
		if not v57 then
			return
		end
		p_u_49 = v57 or (p_u_46:Target(p_u_48) or p_u_48)
	end
	local function v63(p58, p59, p60, p61, p62) -- name: hit
		-- upvalues: (copy) p_u_48, (copy) p_u_46, (copy) v_u_53
		if not p58 or p58.side == p_u_48.side then
			return false
		end
		if p_u_46:Damage(p_u_48, p58, p59 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) == nil then
			return false
		end
		if p60 then
			p_u_46:SkillStatus(p58, p60, p_u_48, p61, p62, true)
		end
		return p58.hp > 0
	end
	if v52 == "gun" then
		if v51 == 1 then
			v63(p_u_49, 0.64, "armorbreak", 3, 0.18)
		elseif v51 <= 3 then
			if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 1.16 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				local _ = p_u_49.hp > 0
			end
		else
			v63(p_u_49, 1.02, "stun", 0.55)
		end
	elseif v52 == "goo" then
		if v51 <= 2 then
			for _, v64 in ipairs(v56) do
				v63(v64, 1.04, "slow", 3, 0.23)
			end
		else
			local v65 = v_u_10(v56, v_u_12)
			if v65 and v65.side ~= p_u_48.side and p_u_46:Damage(p_u_48, v65, 1.18 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				local _ = v65.hp > 0
			end
			for _, v66 in ipairs(v55) do
				p_u_46:Status(v66, "haste", p_u_48, 3, 0.16)
			end
		end
	elseif v52 == "endorsi" then
		if p_u_48.loadout then
			local v67
			if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 2.72 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				v67 = p_u_49.hp > 0
			else
				v67 = false
			end
			if v67 then
				local v68 = p_u_49.energy - (p_u_49.boss and 2 or 10) * (v_u_53 and 2 or 1)
				p_u_49.energy = math.max(0, v68)
			end
			if v_u_53 then
				for _, v69 in ipairs(v55) do
					p_u_46:Status(v69, "haste", p_u_48, 4, 0.1)
				end
			end
		else
			local v70
			if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 2.72 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				v70 = p_u_49.hp > 0
			else
				v70 = false
			end
			if v70 and v_u_53 then
				local v71 = p_u_49.energy - (p_u_49.boss and 5 or 25) * v54
				p_u_49.energy = math.max(0, v71)
			end
		end
	elseif v52 == "irene" then
		local v72 = v_u_2.Target(p_u_46, p_u_48, p_u_49)
		local v73 = false
		for _, v74 in ipairs(v56) do
			local v75 = v74 == v72 and 1.5 or 0.75
			local v76
			if v74 and v74.side ~= p_u_48.side and p_u_46:Damage(p_u_48, v74, v75 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				v76 = v74.hp > 0
			else
				v76 = false
			end
			if not v76 then
				continue
			end
			p_u_46:Status(v74, "weaken", p_u_48, 5, 0.15, true)
			p_u_46:Status(v74, "armorbreak", p_u_48, 5, 0.12, true)
			if (not v74.status.weaken or v74.status.weaken.source ~= p_u_48.id) and (not v74.status.armorbreak or v74.status.armorbreak.source ~= p_u_48.id) then
				continue
			end
			v73 = true
		end
		if v_u_53 and v73 then
			for _, v77 in ipairs(v55) do
				if v77.hp <= 0 then
					continue
				end
				p_u_46:Status(v77, "might", p_u_48, 5, 0.15)
				if v77.status.seal or v77.status.despair then
					continue
				end
				local v78 = v77.energy + 8
				v77.energy = math.min(100, v78)
			end
		end
	elseif v52 == "jooheon" then
		local v79
		if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 1.91 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
			v79 = p_u_49.hp > 0
		else
			v79 = false
		end
		if v79 then
			p_u_49.circuit = p_u_49.circuit or {}
			p_u_49.circuit.tag = {
				["id"] = p_u_48.id,
				["untilAt"] = p_u_46.time + 6,
				["carry"] = v_u_53
			}
		end
	elseif v52 == "chloe" then
		if v_u_53 then
			p_u_49.status.bleed = nil
		end
		p_u_46:Heal(p_u_49, p_u_49.maxHp * (v_u_53 and 0.3 or 0.24) * v54, p_u_48, true)
		p_u_46:Event("skill_contact", p_u_48, p_u_49, 0, {
			["support"] = true,
			["visualKind"] = "regen"
		})
	elseif v52 == "seolhwa" then
		local v80 = p_u_49.maxHp * 0.22
		local v81 = p47.m - p_u_49.hp
		local v82 = (v80 + math.max(0, v81) * 0.65) * v54
		local v83 = v82 - (p_u_49.maxHp - p_u_49.hp)
		p_u_46:Heal(p_u_49, v82, p_u_48, true)
		if v_u_53 and (v83 > 0 and not p_u_49.status.moonless) then
			local v84 = 0.22 * v54
			local v85 = v83 / p_u_49.maxHp
			p_u_46:Status(p_u_49, "shield", p_u_48, 5, math.min(v84, v85), true)
		end
		p_u_46:Event("skill_contact", p_u_48, p_u_49, 0, {
			["support"] = true,
			["visualKind"] = "regen"
		})
	elseif v52 == "johan" then
		if v51 == 1 then
			p_u_48.circuit = p_u_48.circuit or {}
			p_u_48.circuit.pierced = p_u_49.id
			if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 2.2 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				local _ = p_u_49.hp > 0
			end
		else
			for _, v86 in ipairs(v56) do
				local v87 = v86.id
				p_u_48.circuit = p_u_48.circuit or {}
				if v87 == p_u_48.circuit.pierced then
					continue
				end
				local v88 = v51 == 2 and 1.32 or 1.04
				if v86 and v86.side ~= p_u_48.side and p_u_46:Damage(p_u_48, v86, v88 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
					local _ = v86.hp > 0
				end
				if v51 ~= 2 then
					continue
				end
				return
			end
		end
	elseif v52 == "vasco" then
		local v89 = p_u_49.shield > 0
		p_u_49.shield = 0
		p_u_49.shieldUntil = nil
		p_u_49.shieldLayers = nil
		if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 2.65 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
			local _ = p_u_49.hp > 0
		end
		for _, v90 in ipairs(v55) do
			if v90 ~= p_u_48 and not (v89 and v_u_53) then
				continue
			end
			p_u_46:SkillStatus(v90, "might", p_u_48, 4, 0.16)
		end
	elseif v52 == "zack" then
		for _, v91 in ipairs(v55) do
			if v91 ~= p_u_48 then
				if not v_u_53 then
					continue
				end
				local v92 = p_u_48.slot - v91.slot
				if math.abs(v92) ~= 1 or v91.ownerId ~= p_u_48.ownerId then
					continue
				end
			end
			v91.circuit = v91.circuit or {}
			local v93 = v91.circuit
			v93.stoneRate = v54
			v93.layers = 3
			v93.stone = p_u_46.time + 6
			p_u_46:Event("skill_contact", p_u_48, v91, 0, {
				["support"] = true,
				["visualKind"] = "guard"
			})
		end
	elseif v52 == "jaeha" then
		local v94 = 28 * v54
		if not (p_u_49.status.seal or p_u_49.status.despair) then
			local v95 = p_u_49.energy + v94
			p_u_49.energy = math.min(100, v95)
		end
		if v_u_53 then
			local v96 = p_u_46.time
			local v97 = p_u_49.nextAt - 0.55 * v54
			p_u_49.nextAt = math.max(v96, v97)
		end
		p_u_46:Event("skill_contact", p_u_48, p_u_49, 0, {
			["support"] = true,
			["visualKind"] = "haste"
		})
	elseif v52 == "enryu" then
		if v51 <= 2 then
			for _, v98 in ipairs(v56) do
				if not v63(v98, 0.86, "slow", 3, 0.23) or (not v_u_53 or v51 ~= 1) then
					continue
				end
				p_u_46:Status(v98, "armorbreak", p_u_48, 3, 0.16)
			end
		else
			local v99 = v_u_10(v56, v_u_12)
			local v100 = v51 == 3 and 1.92 or 1.12
			if v99 and v99.side ~= p_u_48.side and p_u_46:Damage(p_u_48, v99, v100 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				local _ = v99.hp > 0
			end
		end
	elseif v52 == "evan" then
		for _, v101 in ipairs(v55) do
			if (v101.slot - 1) % 4 >= 2 ~= ((p_u_49.slot - 1) % 4 >= 2) then
				continue
			end
			v101.circuit = v101.circuit or {}
			v101.circuit.sun = {
				["rate"] = nil,
				["left"] = 4,
				["at"] = nil,
				["source"] = nil,
				["burst"] = nil,
				["rate"] = v54,
				["at"] = p_u_46.time + 1,
				["source"] = p_u_48.id,
				["burst"] = v_u_53
			}
			p_u_46:Event("skill_contact", p_u_48, v101, 0, {
				["support"] = true,
				["visualKind"] = "regen"
			})
		end
	elseif v52 == "seolah" then
		if v51 == 1 then
			if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 1.28 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
				local _ = p_u_49.hp > 0
			end
		else
			v63(p_u_49, 1.34, "bleed", 4, 0.12)
			if v_u_53 then
				p_u_48.circuit = p_u_48.circuit or {}
				p_u_48.circuit.shadow = p_u_46.time + 5 * v54
			end
		end
	elseif v52 == "ran" then
		v63(p_u_49, v_u_53 and (p_u_49.immune and p_u_49.immune.slow) and 3.64 or 2.6, "slow", 4, 0.32)
		if v_u_53 and p_u_48.loadout then
			p_u_46:Status(p_u_48, "shield", p_u_48, 3, 0.1)
		end
	elseif v52 == "julian" then
		local v102
		if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, 1.95 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
			v102 = p_u_49.hp > 0
		else
			v102 = false
		end
		if v102 then
			if p_u_49.boss or p_u_49.immune and p_u_49.immune.taunt then
				if v_u_53 then
					p_u_46:SkillStatus(p_u_48, "shield", p_u_48, 5, 0.2, true)
				end
			else
				p_u_49.circuit = p_u_49.circuit or {}
				local v103 = p_u_49.circuit
				v103.challenge = p_u_46.time + 3 * v54
				v103.forced = p_u_48.id
			end
		end
	elseif v52 == "desir" then
		for _, v104 in ipairs(v55) do
			v104.circuit = v104.circuit or {}
			local v105 = v104.circuit
			v105.wardRate = v54
			v105.ward = p_u_46.time + 6
			v105.refund = v_u_53
			p_u_46:Event("skill_contact", p_u_48, v104, 0, {
				["support"] = true,
				["visualKind"] = "guard"
			})
		end
	elseif v52 == "minbyung" then
		local v106 = 0
		for _, v107 in ipairs(v55) do
			for _, v108 in ipairs((v_u_16(v107))) do
				v107.status[v108] = nil
				v106 = v106 + 1
			end
		end
		for _, v109 in ipairs(v55) do
			p_u_46:SkillStatus(v109, "might", p_u_48, 4, math.min(4, v106) * 0.02 + 0.08, true)
			p_u_46:Event("skill_contact", p_u_48, v109, 0, {
				["support"] = true,
				["visualKind"] = "might"
			})
		end
		if v_u_53 and v106 > 0 then
			p_u_46.circuitBonus = p_u_46.circuitBonus or {}
			p_u_46.circuitBonus[p_u_48.side] = 0.05 * v54 * math.min(4, v106)
			p_u_46.boostToken = p_u_46.boostToken or {}
			p_u_46.boostToken[p_u_48.side] = {}
		end
	elseif v52 == "romantica" then
		local v111 = v_u_53 and v51 == 1 and v_u_10(v_u_16(p_u_49), function(p110)
			-- upvalues: (ref) p_u_49
			return -p_u_49.status[p110].left
		end)
		if v111 then
			local v112 = p_u_49.status[v111]
			v112.left = v112.left + v54
		end
		local v113 = v51 == 1 and 2.06 or 0.54
		if p_u_49 and p_u_49.side ~= p_u_48.side and p_u_46:Damage(p_u_48, p_u_49, v113 * (p_u_48.specialScale or 1) * (v_u_53 and 1.25 or 1), true) ~= nil then
			local _ = p_u_49.hp > 0
		end
	elseif v52 == "hwaryun" then
		p_u_49.circuit = p_u_49.circuit or {}
		p_u_49.circuit.song = {
			["rate"] = v54,
			["id"] = p_u_48.id,
			["untilAt"] = p_u_46.time + 5,
			["nextAt"] = p_u_46.time,
			["carry"] = v_u_53
		}
		p_u_46:Event("skill_contact", p_u_48, p_u_49, 0, {
			["support"] = true,
			["visualKind"] = "regen"
		})
	elseif v52 == "akari" then
		local v114 = false
		for _, v115 in ipairs(v55) do
			if (v115.slot - 1) % 4 < 2 then
				continue
			end
			v114 = true
		end
		for _, v116 in ipairs(v55) do
			if (v116.slot - 1) % 4 < 2 and v114 then
				continue
			end
			p_u_46:SkillStatus(v116, "regen", p_u_48, 4.05, 0.04, true)
			if v_u_53 then
				v116.circuit = v116.circuit or {}
				v116.circuit.seed = v54
			end
			p_u_46:Event("skill_contact", p_u_48, v116, 0, {
				["support"] = true,
				["visualKind"] = "regen"
			})
		end
	end
end
function v_u_2.Tick(p117, p118) -- name: Tick
	local v119 = p118.circuit.sun
	if v119 and p118.hp > 0 then
		local v120 = v119.burst
		if v120 then
			v120 = p118.hp <= 0.35 * p118.maxHp
		end
		if v120 or p117.time >= v119.at then
			local v121 = v120 and (v119.left or 1) or 1
			p117:Heal(p118, p118.maxHp * 0.06 * v121 * (v119.rate or 1), p117:Find(v119.source), true)
			v119.left = v119.left - v121
			v119.at = v119.at + 1
			if v119.left <= 0 then
				p118.circuit.sun = nil
			end
		end
	end
end
function v_u_2.Modify(p122, p123, p124, p125) -- name: Modify
	-- upvalues: (copy) v_u_10, (copy) v_u_12
	local v126 = p124.circuit
	local v127 = 1
	if p125 and (p123.circuit and (p123.circuit.boostEnd or 0) > p122.time) then
		v127 = v127 + p123.circuit.boost
	end
	if not v126 then
		return v127
	end
	if v126.tag and (v126.tag.id ~= p123.id and v126.tag.untilAt > p122.time) then
		v127 = v127 * (1 + (v126.tag.bonus or 0.35))
		v126.tag = nil
	end
	if v126.layers and (v126.layers > 0 and v126.stone > p122.time) then
		v127 = v127 * (1 - 0.35 * (v126.stoneRate or 1))
		v126.layers = v126.layers - 1
	end
	if p125 and (v126.ward and v126.ward > p122.time) then
		v126.ward = nil
		v127 = v127 * (1 - 0.35 * (v126.wardRate or 1))
		if v126.refund then
			for _, v128 in ipairs(p122:Living(p124.side)) do
				local v129 = 4 * (v126.wardRate or 1)
				if v128.status.seal or v128.status.despair then
					continue
				end
				local v130 = v128.energy + v129
				v128.energy = math.min(100, v130)
			end
		end
	end
	if v126.song and (v126.song.untilAt > p122.time and p122.time >= v126.song.nextAt) then
		local v131 = v_u_10(p122:Living(p123.side), v_u_12)
		if v131 then
			p122:Heal(v131, v131.maxHp * 0.03 * (v126.song.rate or 1), p122:Find(v126.song.id), true)
		end
		v126.song.nextAt = p122.time + 0.5
	end
	return v127
end
function v_u_2.Transfer(p132, p133) -- name: Transfer
	for _, v134 in ipairs({ "song", "tag" }) do
		local v135 = p133.circuit[v134]
		if not v135 or (not v135.carry or v135.untilAt <= p132.time) then
			continue
		end
		local v136 = p132:Living(p133.side)[1]
		if not v136 then
			continue
		end
		v136.circuit = v136.circuit or {}
		v136.circuit[v134] = v135
	end
end
function v_u_2.Bonus(p137, p138) -- name: Bonus
	local v139 = p137.boostToken
	if v139 then
		v139 = p137.boostToken[p138.side]
	end
	p138.bonusToken = v139
	if p138.circuit then
		p138.circuit.boostEnd = nil
	end
end
function v_u_2.Consume(p140, p141) -- name: Consume
	local v142 = p141.side
	if p141.bonusToken and (p140.circuitBonus and (p140.circuitBonus[v142] and p140.boostToken[v142] == p141.bonusToken)) then
		p141.circuit = p141.circuit or {}
		local v143 = p141.circuit
		v143.boost = p140.circuitBonus[v142]
		v143.boostEnd = p140.time + (p141.specialDuration or 1.5) + 0.15
		p140.circuitBonus[v142] = nil
		p140.boostToken[v142] = nil
	end
end
return v_u_2
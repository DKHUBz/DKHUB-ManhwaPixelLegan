-- Path : ReplicatedStorage.ManhwaPixel.ExpansionCombat
local v1 = {}
local v_u_2 = require(script.Parent.LegendArts).blossomBeats
local function v_u_9(p3, p4, p5, p6) -- name: counter
	local v7
	if p4 then
		v7 = p4.hp > 0
	else
		v7 = p4
	end
	if v7 then
		local v8
		if p5 then
			v8 = p5.hp > 0
		else
			v8 = p5
		end
		if v8 and p3.time >= (p4.counterAt or -1) then
			p4.counterAt = p3.time + 2
			p3:Schedule(p4, p5, 0.12, p6, false, "exp_counter", false)
		end
	end
end
function v1.Dodge(p10, p11, p12) -- name: Dodge
	-- upvalues: (copy) v_u_9
	if p12.key == "adam" then
		v_u_9(p10, p12, p11, 0.6)
	elseif p12.key == "buddha" then
		local v13
		if p12 then
			v13 = p12.hp > 0
		else
			v13 = p12
		end
		if v13 and not (p12.status.seal or p12.status.despair) then
			local v14 = p12.energy + 8
			p12.energy = math.clamp(v14, 0, 100)
		end
		p10:Status(p12, "guard", p12, 2, 0.15)
	end
end
function v1.AfterDamage(p15, p16, p17, p18, p19) -- name: AfterDamage
	-- upvalues: (copy) v_u_9
	if not p19 then
		local v20
		if p17 then
			v20 = p17.hp > 0
		else
			v20 = p17
		end
		if v20 and p18 > 0 then
			if p17.key == "zeus" and (not p17.adamasUsed and p17.hp / p17.maxHp < 0.4) then
				p17.adamasUsed = true
				p15:Status(p17, "guard", p17, 6, 0.25)
				p15:Status(p17, "might", p17, 6, 0.2)
				return
			elseif p17.key == "cheon" and (not p17.nanoUsed and p17.hp / p17.maxHp < 0.35) then
				p17.nanoUsed = true
				p15:Heal(p17, p17.maxHp * 0.2, p17)
				p15:Status(p17, "guard", p17, 3, 0.15)
			elseif p17.key == "qin" then
				p17.directHits = (p17.directHits or 0) + 1
				if p17.directHits % 3 == 0 then
					p15:Status(p17, "guard", p17, 3, 0.2)
					v_u_9(p15, p17, p16, 0.7)
					return
				end
			elseif p17.key == "sooyoung" and not p17.avatarUsed then
				p17.avatarUsed = true
				p15:Status(p17, "shield", p17, 5, 0.12 * (p17.skillRate or 1))
			end
		end
	end
end
function v1.Kill(_, p21) -- name: Kill
	local v22
	if p21 then
		v22 = p21.hp > 0
	else
		v22 = p21
	end
	if v22 and p21.key == "hansoo" then
		local v23 = p21.skillRate or 1
		local v24 = 0.3 * v23
		local v25 = (p21.stacks or 0) + 0.1 * v23
		p21.stacks = math.min(v24, v25)
	end
end
function v1.WaveReset(p26) -- name: WaveReset
	if p26.sasakiCrit then
		local v27 = p26.crit - p26.sasakiCrit
		p26.crit = math.max(0, v27)
		p26.sasakiCrit = 0
	end
	p26.nanoUsed = false
	p26.avatarUsed = false
	p26.directHits = 0
	p26.normalContactAt = nil
end
function v1.NormalContact(p28, p29, p30) -- name: NormalContact
	local v31
	if p29 then
		v31 = p29.hp > 0
	else
		v31 = p29
	end
	if not v31 or p29.normalContactAt == p29.poseAt then
		return
	end
	p29.normalContactAt = p29.poseAt
	local v32 = p29.attackCount or 1
	if p29.key == "thor" and v32 % 3 == 0 then
		for _, v33 in ipairs(p28:Living(3 - p29.side)) do
			p28:Schedule(p29, v33, 0.08, 0.5, false, "exp_echo", false)
		end
		return
	end
	if p29.key == "sasaki" then
		local v34 = 0.2 - (p29.sasakiCrit or 0)
		local v35 = 0.6 - p29.crit
		local v36 = math.min(0.02, v34, v35)
		if v36 > 0 then
			p29.sasakiCrit = (p29.sasakiCrit or 0) + v36
			p29.crit = p29.crit + v36
			return
		end
	else
		if p29.key == "jack" and v32 % 4 == 0 then
			local v37
			if p30 then
				v37 = p30.hp > 0
			else
				v37 = p30
			end
			if v37 then
				p28:Status(p30, "bleed", p29, 4, 0.1)
				return
			end
		end
		if p29.key == "tesla" then
			local v38 = (p29.stacks or 0) + 0.025
			p29.stacks = math.min(0.15, v38)
			return
		end
		if p29.key == "chung" and v32 % 3 == 0 then
			for _, v39 in ipairs(p28:Living(3 - p29.side)) do
				p28:Schedule(p29, v39, p29.awake and 0.22 or 0.1, 0.35 * (p29.skillRate or 1), false, "exp_echo", false)
			end
			return
		end
		local v40, v41, v42
		if p29.key == "lloyd" then
			local v43
			if p30 then
				v43 = p30.hp > 0
			else
				v43 = p30
			end
			if v43 and not (p29.status.seal or p29.status.despair) then
				local v44 = 5 * (p29.skillRate or 1)
				local v45 = p30.energy or 0
				local v46 = 100 - p29.energy
				local v47 = math.min(v44, v45, v46)
				p30.energy = p30.energy - v47
				local v48
				if p29 then
					v48 = p29.hp > 0
				else
					v48 = p29
				end
				if v48 and not (p29.status.seal or p29.status.despair) then
					local v49 = p29.energy + v47
					p29.energy = math.clamp(v49, 0, 100)
					return
				end
				return
			end
			if p29.key == "sangah" and v32 % 3 == 0 then
				for v52, v53 in ipairs(p28:Living(p29.side)) do
					v40 = 5 * (p29.skillRate or 1)
					if v53 then
						v41 = v53.hp > 0
					else
						v41 = v53
					end
					if v41 and not (v53.status.seal or v53.status.despair) then
						v42 = v53.energy + v40
						v53.energy = math.clamp(v42, 0, 100)
					end
					p28:SkillStatus(v53, "haste", p29, 2, 0.1)
				end
			end
		elseif p29.key == "sangah" and v32 % 3 == 0 then
			for v52, v53 in ipairs(p28:Living(p29.side)) do
				v40 = 5 * (p29.skillRate or 1)
				if v53 then
					v41 = v53.hp > 0
				else
					v41 = v53
				end
				if v41 and not (v53.status.seal or v53.status.despair) then
					v42 = v53.energy + v40
					v53.energy = math.clamp(v42, 0, 100)
				end
				p28:SkillStatus(v53, "haste", p29, 2, 0.1)
			end
		end
	end
end
function v1.Special(p_u_54, p_u_55, p56, p_u_57) -- name: Special
	-- upvalues: (copy) v_u_2
	local v58 = p_u_55.key or p_u_55.copiedKey
	local v59 = p_u_55.specialDuration or 1.8
	p_u_55.busy = p_u_54.time + v59
	local v60 = p_u_55.nextAt
	local v61 = p_u_55.busy + 0.1
	p_u_55.nextAt = math.max(v60, v61)
	local function v66(p62, p63, p64) -- name: area
		-- upvalues: (copy) p_u_54, (copy) p_u_55, (copy) p_u_57
		for _, v65 in ipairs(p_u_54:Living(3 - p_u_55.side)) do
			p_u_54:Schedule(p_u_55, v65, p62, p63 * p_u_57, true, p64 or "exp_hit", false)
		end
	end
	local function v70(p67, p68) -- name: buff
		-- upvalues: (copy) p_u_54, (copy) p_u_55, (copy) p_u_57
		for _, v69 in ipairs(p_u_54:Living(p_u_55.side)) do
			p_u_54:Schedule(p_u_55, v69, p67, 0 * p_u_57, true, p68 or "exp_hit", false)
		end
	end
	if v58 == "adam" then
		for _, v71 in ipairs({ 0.36, 0.58, 0.86 }) do
			p_u_54:Schedule(p_u_55, p56, v71, 1.05 * p_u_57, true, "exp_hit", true)
		end
		return
	elseif v58 == "zeus" then
		p_u_54:Schedule(p_u_55, p56, 0.65, 3.4 * p_u_57, true, "exp_time", true)
		return
	elseif v58 == "thor" then
		v66(0.78, 2.6, "exp_stun")
		return
	elseif v58 == "buddha" then
		v66(0.55, 1.25)
		p_u_54:Schedule(p_u_55, p56, 0.94, 1.9 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p_u_55, 0.94, 0 * p_u_57, true, "exp_buddha_guard", false)
		return
	elseif v58 == "sasaki" then
		for v72, v73 in ipairs({
			0.36,
			0.53,
			0.7,
			0.92
		}) do
			local v74 = v72 == 4 and "exp_armor" or nil
			p_u_54:Schedule(p_u_55, p56, v73, 0.8 * p_u_57, true, v74 or "exp_hit", true)
		end
		return
	elseif v58 == "jack" then
		p_u_54:Schedule(p_u_55, p56, 0.58, 1.6 * p_u_57, true, "exp_bleed", true)
		p_u_54:Schedule(p_u_55, p56, 0.85, 1.65 * p_u_57, true, "exp_armor", true)
		return
	elseif v58 == "qin" then
		p_u_54:Schedule(p_u_55, p56, 0.7, 2.8 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p_u_55, 0.7, 0 * p_u_57, true, "exp_qin_guard", false)
		return
	elseif v58 == "tesla" then
		v66(0.45, 0.65)
		v66(0.85, 0.65)
		p_u_54:Schedule(p_u_55, p56, 1.22, 2.5 * p_u_57, true, "exp_hit", true)
		return
	elseif v58 == "chung" then
		if p_u_55.awake then
			for v75 = 1, 6 do
				p_u_54:Schedule(p_u_55, p56, v_u_2[v75], 0.38 * p_u_57, true, "exp_hit", true)
			end
			v66(v_u_2[7], 0.8)
		else
			p_u_54:Schedule(p_u_55, p56, 0.36, 0.38 * p_u_57, true, "exp_hit", true)
			p_u_54:Schedule(p_u_55, p56, 0.48, 0.38 * p_u_57, true, "exp_hit", true)
			p_u_54:Schedule(p_u_55, p56, 0.6, 0.38 * p_u_57, true, "exp_hit", true)
			p_u_54:Schedule(p_u_55, p56, 0.72, 0.38 * p_u_57, true, "exp_hit", true)
			p_u_54:Schedule(p_u_55, p56, 0.84, 0.38 * p_u_57, true, "exp_hit", true)
			p_u_54:Schedule(p_u_55, p56, 0.96, 0.38 * p_u_57, true, "exp_hit", true)
			v66(1.22, 0.8)
		end
	elseif v58 == "cheon" then
		p_u_54:Schedule(p_u_55, p56, 0.38, 0.45 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p56, 0.52, 0.45 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p56, 0.66, 0.45 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p56, 0.8, 0.45 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p56, 0.9400000000000001, 0.45 * p_u_57, true, "exp_hit", true)
		v66(1.25, 0.9, "exp_bleed")
		return
	elseif v58 == "gongja" then
		p_u_54:Schedule(p_u_55, p56, 0.62, 2.3 * p_u_57, true, "exp_hit", true)
		v70(0.62, "exp_team_shield")
		return
	elseif v58 == "lloyd" then
		v70(0.64, "exp_engineering")
		v66(0.92, 0.85, "exp_slow")
		return
	elseif v58 == "hansoo" then
		p_u_54:Schedule(p_u_55, p56, 0.42, 0.95 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p56, 0.72, 0.95 * p_u_57, true, "exp_hit", true)
		p_u_54:Schedule(p_u_55, p56, 1.08, 1.4 * p_u_57, true, "exp_weaken", true)
		return
	elseif v58 == "sooyoung" then
		v66(0.65, 1.9, "exp_burn")
		p_u_54:Schedule(p_u_55, p56, 1.25, 1.1 * p_u_57, true, "exp_hit", true)
		return
	elseif v58 == "sangah" then
		v66(0.6, 0.85, "exp_bind")
		v70(0.6, "exp_team_haste")
	else
		error("Missing expansion special: " .. tostring(v58))
	end
end
function v1.Impact(p76, p77, p78, p79) -- name: Impact
	local v80 = p77.kind
	if not v80 or v80:sub(1, 4) ~= "exp_" then
		return false
	end
	local v81 = p78.awake and 1.15 or 1
	if v80 == "exp_buddha_guard" then
		p76:SkillStatus(p79, "guard", p78, 4, 0.25 * v81)
	elseif v80 == "exp_qin_guard" then
		p76:SkillStatus(p79, "shield", p78, 5, 0.18 * v81)
		p76:SkillStatus(p79, "reflect", p78, 4, 0.2 * v81)
	elseif v80 == "exp_team_shield" then
		p76:SkillStatus(p79, "shield", p78, 5, 0.15 * v81, true)
	elseif v80 == "exp_engineering" then
		p76:SkillStatus(p79, "shield", p78, 5, 0.12 * v81, true)
		local v82 = 10 * v81 * (p78.skillRate or 1)
		local v83
		if p79 then
			v83 = p79.hp > 0
		else
			v83 = p79
		end
		if v83 and not (p79.status.seal or p79.status.despair) then
			local v84 = p79.energy + v82
			p79.energy = math.clamp(v84, 0, 100)
		end
	elseif v80 == "exp_team_haste" then
		p76:SkillStatus(p79, "haste", p78, 4, 0.2 * v81)
		local v85 = 15 * v81 * (p78.skillRate or 1)
		local v86
		if p79 then
			v86 = p79.hp > 0
		else
			v86 = p79
		end
		if v86 and not (p79.status.seal or p79.status.despair) then
			local v87 = p79.energy + v85
			p79.energy = math.clamp(v87, 0, 100)
		end
	elseif p76:Damage(p78, p79, p77.m, p77.special) ~= nil then
		local v88
		if p79 then
			v88 = p79.hp > 0
		else
			v88 = p79
		end
		if v88 then
			if v80 == "exp_time" then
				p76:SkillStatus(p79, "timestop", p78, 1.2 * v81, 0.1)
			elseif v80 == "exp_stun" then
				p76:SkillStatus(p79, "stun", p78, 0.8 * v81)
			elseif v80 == "exp_armor" then
				p76:SkillStatus(p79, "armorbreak", p78, 4 * v81, 0.2)
			elseif v80 == "exp_bleed" then
				p76:SkillStatus(p79, "bleed", p78, 4 * v81, 0.15)
			elseif v80 == "exp_slow" then
				p76:SkillStatus(p79, "slow", p78, 3 * v81, 0.25)
			elseif v80 == "exp_weaken" then
				p76:SkillStatus(p79, "weaken", p78, 4 * v81, 0.25)
			elseif v80 == "exp_burn" then
				p76:SkillStatus(p79, "burn", p78, 4 * v81, 0.12)
			elseif v80 == "exp_bind" then
				p76:SkillStatus(p79, "slow", p78, 3 * v81, 0.3)
				p76:SkillStatus(p79, "weaken", p78, 3 * v81, 0.15)
			end
		end
	end
	if v80 == "exp_team_shield" or (v80 == "exp_engineering" or v80 == "exp_team_haste") then
		p76:Event("skill_contact", p78, p79, 0, {
			["support"] = true,
			["visualKind"] = nil,
			["visualKind"] = v80
		})
	end
	return true
end
return v1
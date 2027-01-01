-- Path : ReplicatedStorage.ManhwaPixel.UD1Actions
local v1 = {}
local v_u_2 = require(script.Parent.UPD2Passives)
local function v_u_11(p3, p4) -- name: allies
	local v5 = {}
	for _, v6 in ipairs(p3:Living(p4.side)) do
		if v6.summoned then
			continue
		end
		table.insert(v5, v6)
	end
	table.sort(v5, function(p7, p8)
		local v9 = p7.hp / p7.maxHp
		local v10 = p8.hp / p8.maxHp
		if v9 == v10 then
			return p7.slot < p8.slot
		else
			return v9 < v10
		end
	end)
	return v5
end
local function v_u_18(p12, p13, p14) -- name: recipients
	-- upvalues: (copy) v_u_11
	local v15 = v_u_11(p12, p13)
	local v16 = #v15 > 1 and table.find(v15, p13)
	if v16 then
		table.remove(v15, v16)
	end
	local v17
	if p14 == "friend" then
		v17 = 1
	elseif p14 == "pair" then
		v17 = 2
	else
		v17 = 3
	end
	while v17 < #v15 do
		table.remove(v15)
	end
	return v15
end
local function v_u_38(p19, p20, p21, p22, p23, p24) -- name: emit
	-- upvalues: (copy) v_u_18, (copy) v_u_11
	local v25
	if p20.ud1Passive == 5 or (p20.ud1Passive == 6 or (p20.ud1Passive == 9 or p22[1][2] == "friend")) then
		v25 = v_u_18(p19, p20, p22[1][2])
		local v26 = {}
		for _, v27 in ipairs(v25) do
			local v28 = v27.id
			table.insert(v26, v28)
		end
		p19:Event("ud1_relay", p20, p21, 0, {
			["castAt"] = p20.poseAt,
			["receivers"] = v26,
			["ultimate"] = p23 == "ud1ult"
		})
	else
		v25 = nil
	end
	for v29, v30 in ipairs(p22) do
		local v31 = v30[2]
		local v32
		if v25 then
			v32 = v25
		elseif v31 == "rear" then
			local v33 = p21
			p21 = v33
			for _, v34 in ipairs(p19:Living(3 - p20.side)) do
				if v34.slot > p21.slot and not (v34.loadout or (v34.summoned or (v34.elite or (v34.boss or v34.immune and v34.immune.move)))) then
					v33 = p21
					p21 = v34
				else
					v33 = p21
				end
				p21 = v33
			end
			v32 = { p21 }
		elseif v31 == "party" then
			v32 = v_u_11(p19, p20)
		elseif v31 == "all" then
			v32 = p19:Living(3 - p20.side)
		elseif v31 == "weak" then
			v32 = { v_u_11(p19, p20)[1] }
		elseif v31 == "self" then
			v32 = { p20 }
		elseif v31 == "other" then
			local v35 = v_u_11(p19, p20)
			v32 = { v35[1] == p20 and v35[2] or v35[1] }
		else
			v32 = { p21 }
		end
		for _, v36 in ipairs(v32) do
			p19:Schedule(p20, v36, v30[1], (v30[3] or 0) * (p24 or 1), true, p23, v31 == "front" == true)
			local v37 = p19.queue[#p19.queue]
			v37.at = v37.at - 1e-7
			v37.ud1Beat = v29
			v37.issuedAt = p20.poseAt
			v37.original = p21.id
		end
	end
end
function v1.Skill(p39, p40, p41) -- name: Skill
	-- upvalues: (copy) v_u_38, (copy) v_u_2, (copy) v_u_18
	if p40.ud1Kit and p40.attackCount % 3 == 0 then
		local v42 = p40.ud1Kit
		if p41.side == p40.side then
			p41 = p39:Target(p40) or p41
		end
		if p40.ud1Passive == 1 then
			for _, v43 in ipairs(p39:Living(3 - p40.side)) do
				if not p41 or (v43.slot <= p41.slot or (v43.boss or (v43.summoned or (v43.loadout or (v43.elite or v43.immune and v43.immune.move))))) then
					continue
				end
				p41 = v43
			end
		end
		if p41 then
			p39:Event("ud1_skill", p40, p41, 0, {
				["name"] = v42.skill,
				["castAt"] = p40.poseAt
			})
			v_u_38(p39, p40, p41, v42.actions, "ud1skill")
			if p40.upd2Passive then
				v_u_2.skill(p39, p40, v_u_18)
			end
			local v44 = p40.busy
			local v45 = p39.time + v42.wind
			p40.busy = math.max(v44, v45)
		end
	else
		return
	end
end
local v_u_46 = {
	["ud1_tide"] = true,
	["ud1_greed"] = true,
	["frey"] = true,
	["ny_aster"] = true
}
function v1.Ult(p47, p48, p49) -- name: Ult
	-- upvalues: (copy) v_u_2, (copy) v_u_46, (copy) v_u_38
	local v50 = p48.ud1Kit
	p48.busy = p47.time + v50.duration
	local v51 = p48.nextAt
	local v52 = p48.busy + 0.1
	p48.nextAt = math.max(v51, v52)
	local v53 = v_u_2.ultimate(p47, p48)
	if v_u_46[p48.key] and (p48.side == 1 and p47.mode == "raid") then
		v53 = v53 * (p48.specialScale or 1)
	end
	v_u_38(p47, p48, p49, v50.ultimate, "ud1ult", v53)
end
function v1.Impact(p54, p55, p56, p57) -- name: Impact
	if p57 and (p56.ud1Kit and not p56.summoned) then
		local v58 = p56.ud1Kit
		local v59 = p55.kind == "ud1ult"
		local v60 = (v59 and v58.ultimate or v58.actions)[p55.ud1Beat]
		local v61 = v60[4]
		local v62 = v60[5]
		local v63 = v60[6]
		local v64 = p56.side == p57.side
		local v65 = p56.skillRate or 1
		if ((v60[2] == "front" or v60[2] == "rear") and true or v60[2] == "all") ~= v64 then
			local v66 = p55.m
			local v67 = nil
			if v66 > 0 and not v64 then
				v67 = p54:Damage(p56, p57, v66, true, nil, not v59 and "skill" or nil)
				if v67 == nil then
					return
				end
			elseif v66 > 0 and v64 then
				p54:Heal(p57, p56.atk * v66 * v65, p56, true)
			end
			if v61 and p57.hp > 0 then
				if v61 == "restore" and p56.ud1Passive == 9 then
					p54:SkillStatus(p57, "might", p56, v62, v63, true)
					p54:SkillStatus(p57, "guard", p56, v62, v63 * 0.75, true)
				elseif v61 == "ward" then
					local v68 = p57.ud1NineUntil or 0
					local v69 = p54.time + v62
					p57.ud1NineUntil = math.max(v68, v69)
					if p54.raidShared and (p56.ownerId and (p57.ownerId and p57.ownerId ~= p56.ownerId)) then
						p56.raidAssist = true
					end
				elseif v61 == "six" then
					p54:SkillStatus(p57, "might", p56, v62, v63, true)
					p54:SkillStatus(p57, "haste", p56, v62, v63, true)
					p54:SkillStatus(p57, "guard", p56, v62, v63 * 0.75, true)
					if not (p57.status.seal or p57.status.despair) then
						local v70 = p57.energy + 8 * v65
						p57.energy = math.min(100, v70)
					end
					p57.ud1SixUntil = p54.time + v62
					p57.ud1SixPower = v63 * 0.5 * v65
				elseif v61 == "relocate" then
					if not (p57.loadout or (p57.boss or (p57.elite or (p57.summoned or p57.immune and p57.immune.move)))) then
						local v71 = p57
						for _, v72 in ipairs(p54:Living(p57.side)) do
							if v72.boss or (v72.elite or (v72.loadout or (v72.summoned or v72.immune and v72.immune.move))) or v72.slot >= p57.slot then
								continue
							end
							p57 = v72
						end
						local v73 = p57.slot
						local v74 = v71.slot
						v71.slot = v73
						p57.slot = v74
						p54:SkillStatus(v71, "stun", p56, v62, nil, true)
						p57 = v71
					end
				elseif v61 == "strip" then
					local v75 = p57.status.might
					if v75 and (not v75.phase and (not v75.passive and (not v75.locked and v75.removable ~= false))) then
						p57.status.might = nil
					end
				elseif v61 == "clean" then
					for _, v76 in ipairs({
						"freeze",
						"stun",
						"burn",
						"poison",
						"slow",
						"bleed"
					}) do
						p57.status[v76] = nil
					end
					if p54.ud1 then
						p54.ud1:cleanse(p57)
					end
				elseif v61 == "crack" then
					p54:SkillStatus(p57, "armorbreak", p56, v62, v63, true)
				elseif v61 == "focus" then
					if not (p57.status.seal or p57.status.despair) then
						local v77 = p57.energy + v63
						p57.energy = math.min(100, v77)
					end
				elseif v61 == "evade" then
					p56.ud1EvadeUntil = p54.time + v62
				else
					p54:SkillStatus(p57, v61, p56, v62, v63, true)
				end
			end
			p54:Event("ud1_contact", p56, p57, v67 or 0, {
				["beat"] = p55.ud1Beat,
				["ultimate"] = v59,
				["castAt"] = p55.issuedAt,
				["payload"] = v61
			})
		end
	else
		return
	end
end
return table.freeze(v1)
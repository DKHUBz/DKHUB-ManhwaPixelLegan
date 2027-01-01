-- Path : ReplicatedStorage.ManhwaPixel.LegacyPassives
local v1 = {}
local v_u_2 = {
	["infinite"] = true,
	["story"] = true,
	["dungeon"] = true
}
local v_u_3 = {
	["third"] = 3,
	["fourth"] = 4
}
function v1.open(p4, p5, p6, p7) -- name: open
	-- upvalues: (copy) v_u_2
	p6.ready = p4.time + (p7.first or 12)
	if v_u_2[p4.mode] and p5.side == 1 then
		local v8 = p5.loadout and not p5.summoned
		if v8 then
			v8 = not p5.arenaNPC
		end
		if v8 and (p7.r == 4 or (p7.r == 5 or p7.r == 6)) and (p6.uid and (p6.uid ~= "" and (p7.ability and not p4.tutorialDrill))) then
			p4.gearTimers = p4.gearTimers or {}
			local v9 = p4.gearTimers[p6.uid]
			if not v9 or v9.def ~= p6.def then
				v9 = {
					["def"] = nil,
					["ready"] = nil,
					["count"] = 0,
					["def"] = p6.def,
					["ready"] = p6.ready
				}
				p4.gearTimers[p6.uid] = v9
			end
			p6.ready = v9.ready
			return
		end
	end
end
function v1.used(p10, p11) -- name: used
	local v12 = p10.gearTimers
	if v12 then
		v12 = p10.gearTimers[p11.uid]
	end
	if v12 and v12.def == p11.def then
		v12.ready = p11.ready
	end
end
function v1.basic(p13, p14, p15, p16, p17) -- name: basic
	-- upvalues: (copy) v_u_3
	if p14.gear and (#p14.gear ~= 0 and (not p14.summoned and p14.hp > 0)) then
		local v18 = nil
		local v19 = nil
		for _, v20 in ipairs(p14.gear) do
			local v21 = p16.GearById[v20.def]
			if v21 then
				v21 = v21.trait
			end
			local v22
			if v21 then
				v22 = v_u_3[v21.when]
			else
				v22 = v21
			end
			if not v22 then
				continue
			end
			local v23 = p13.gearTimers
			if v23 then
				v23 = p13.gearTimers[v20.uid]
			end
			local v24
			if v23 and v23.def == v20.def then
				v23.count = (v23.count + 1) % v22
				v24 = v23.count
			else
				v24 = p14.attackCount % v22
			end
			if v24 ~= 0 then
				continue
			end
			if v22 == 3 then
				p17.Trigger(p13, p14, v21, p15)
			elseif v18 then
				v19 = v21
			else
				v18 = v21
			end
		end
		if v18 and p14.hp > 0 then
			p17.Trigger(p13, p14, v18, p15)
			if v19 then
				p17.Trigger(p13, p14, v19, p15)
			end
		end
	end
end
function v1.checkpoint(p25, p26) -- name: checkpoint
	local v27 = {}
	for v28, v29 in pairs(p25.gearTimers or {}) do
		local v30 = p26.gear[v28]
		if not v30 or v30.def ~= v29.def then
			continue
		end
		local v31 = {
			["def"] = v30.def
		}
		local v32 = v29.ready - p25.time
		v31.wait = math.max(0, v32)
		v31.count = v29.count
		v27[v28] = v31
	end
	return v27
end
function v1.resume(p33, p34, p35, p36) -- name: resume
	-- upvalues: (copy) v_u_3
	local v37 = p35.gearTimers
	if type(v37) == "table" then
		p33.gearTimers = {}
		for v38, v39 in pairs(p35.gearTimers) do
			local v40 = p34.gear[v38]
			local v41
			if v40 then
				v41 = p36.GearById[v40.def]
			else
				v41 = v40
			end
			if not v41 or v41.r ~= 4 and (v41.r ~= 5 and v41.r ~= 6) or (not v41.cd or (type(v39) ~= "table" or v39.def ~= v40.def)) then
				continue
			end
			local v42 = v39.wait
			if type(v42) ~= "number" or v39.wait < 0 then
				continue
			end
			local v43 = v39.wait
			local v44 = v41.first or 12
			local v45 = v41.cd
			if v43 > math.max(v44, v45) + 1e-6 then
				continue
			end
			local v46 = v41.trait
			if v46 then
				v46 = v_u_3[v41.trait.when]
			end
			local v47 = v39.count
			p33.gearTimers[v38] = {
				["def"] = v40.def,
				["ready"] = p33.time + v39.wait,
				["count"] = v46 and (type(v47) == "number" and (v47 >= 0 and v47 < v46)) and (math.floor(v47) or 0) or 0
			}
		end
	end
end
local function v_u_54(p48, p49, p50) -- name: ready
	local v51 = p49.loadout and not p49.summoned
	if v51 then
		v51 = not p49.arenaNPC
	end
	if v51 and p49.hp > 0 then
		local v52 = p49.ownerId or p49.side
		p48.energyNext = p48.energyNext or {}
		local v53 = p48.energyNext[v52]
		if not v53 then
			v53 = {}
			p48.energyNext[v52] = v53
		end
		if p48.time + 1e-7 >= (v53[p49.key] or 0) then
			v53[p49.key] = p48.time + p50
			return true
		end
	end
end
function v1.evade(p55, p56, p57) -- name: evade
	-- upvalues: (copy) v_u_54
	if v_u_54(p55, p56, 2.5) then
		local v58 = p56.awake and 5 or 3
		local v59 = p56.energy < 100 and not p56.status.seal
		if v59 then
			v59 = not p56.status.despair
		end
		if v59 then
			local v60 = p56.energy + v58
			p56.energy = math.min(100, v60)
		end
		local v61 = p56.status.haste
		if not v61 or v61.v <= 0.06 then
			p55:Status(p56, "haste", p56, 2, 0.06)
		end
		if p56.awake and (p57.hp > 0 and p57.side ~= p56.side) then
			local v62 = p57.status.armorbreak
			if not v62 or v62.v <= 0.05 then
				p55:Status(p57, "armorbreak", p56, 2, 0.05)
			end
		end
	end
end
function v1.crit(p63, p64) -- name: crit
	-- upvalues: (copy) v_u_54
	local v65 = p64.energy < 100 and not p64.status.seal
	if v65 then
		v65 = not p64.status.despair
	end
	if v65 then
		local v66 = 0
		for _, v67 in ipairs(p63.units) do
			if v67.side == p64.side or v67.hp <= 0 then
				continue
			end
			v66 = v66 + 1
			if v66 < 2 then
				continue
			end
			if v_u_54(p63, p64, 2) then
				local v68 = p64.awake and 3 or 2
				local v69 = p64.energy < 100 and not p64.status.seal
				if v69 then
					v69 = not p64.status.despair
				end
				if v69 then
					local v70 = p64.energy + v68
					p64.energy = math.min(100, v70)
				end
			end
			return
		end
	end
end
function v1.share(p71, p72) -- name: share
	local v73 = p72.loadout and not p72.summoned
	if v73 then
		v73 = not p72.arenaNPC
	end
	if v73 then
		local v74 = nil
		for _, v75 in ipairs(p71.units) do
			if v75 == p72 or (v75.side ~= p72.side or (v75.hp <= 0 or v75.summoned)) then
				continue
			end
			local v76 = v75.energy < 100 and not v75.status.seal
			if v76 then
				v76 = not v75.status.despair
			end
			if not v76 or v74 and v75.energy >= v74.energy then
				continue
			end
			v74 = v75
		end
		if v74 then
			local v77 = p72.awake and 6 or 4
			local v78 = v74.energy < 100 and not v74.status.seal
			if v78 then
				v78 = not v74.status.despair
			end
			if v78 then
				local v79 = v74.energy + v77
				v74.energy = math.min(100, v79)
			end
			local v80 = v74.status.haste
			if not v80 or v80.v <= 0.06 then
				p71:Status(v74, "haste", p72, 3, 0.06)
			end
			if p72.awake then
				p71:Status(v74, "shield", p72, 4, 0.04, nil, "tombRelay")
			end
		end
	end
end
function v1.shield(p81, p82) -- name: shield
	local v83 = p82.loadout and not p82.summoned
	if v83 then
		v83 = not p82.arenaNPC
	end
	if v83 and p82.hp > 0 then
		local v84 = nil
		for _, v85 in ipairs(p81.units) do
			if v85 == p82 or (v85.side ~= p82.side or (v85.hp <= 0 or (v85.summoned or v84 and v85.hp / v85.maxHp >= v84.hp / v84.maxHp))) then
				continue
			end
			v84 = v85
		end
		local v86
		if v84 then
			local v87 = v84.shield or 0
			p81:Status(v84, "shield", p82, 8, (p82.awake and 0.12 or 0.1) * p82.maxHp / v84.maxHp)
			local v88 = (v84.shield or 0) - v87
			v86 = math.max(0, v88) / p82.maxHp
			if p82.awake then
				local v89 = v84.status.guard
				if not v89 or v89.v <= 0.05 then
					p81:Status(v84, "guard", p82, 3, 0.05)
				end
			end
		else
			v86 = 0
		end
		local v90 = 0.45 - v86
		p81:Status(p82, "shield", p82, 8, (math.max(0, v90)))
		local v91 = p82.status.reflect
		if not v91 or v91.v <= 0.06 then
			p81:Status(p82, "reflect", p82, 4, 0.06)
		end
	end
end
function v1.bonus(p92, p93) -- name: bonus
	local v94 = p92.loadout and not p92.summoned
	if v94 then
		v94 = not p92.arenaNPC
	end
	if v94 then
		if p92.key == "goo" then
			return p93.boss and 1.28 or 1.1
		end
		if p92.key == "enryu" and p93.boss then
			return p92.awake and 1.12 or 1.08
		end
		if p92.key == "urek" then
			if p93.boss or p93.elite then
				return p92.awake and 1.05 or 1.03
			end
			if p93.hp >= 0.8 * p93.maxHp then
				return 1.04
			end
		end
	end
	return 1
end
function v1.extract(p95, p96) -- name: extract
	local v97 = p96.loadout and not p96.summoned
	if v97 then
		v97 = not p96.arenaNPC
	end
	if v97 then
		local v98 = p96.energy < 100 and not p96.status.seal
		if v98 then
			v98 = not p96.status.despair
		end
		if v98 then
			local v99 = p96.energy + 4
			p96.energy = math.min(100, v99)
		end
		local v100 = p96.status.haste
		if not v100 or v100.v <= 0.06 then
			p95:Status(p96, "haste", p96, 3, 0.06)
		end
		if p96.awake then
			p95:Status(p96, "shield", p96, 5, 0.05, nil, "shadowStep")
		end
	end
end
function v1.returned(p101, p102) -- name: returned
	local v103 = p102.loadout and not p102.summoned
	if v103 then
		v103 = not p102.arenaNPC
	end
	if v103 then
		local v104 = p102.energy < 100 and not p102.status.seal
		if v104 then
			v104 = not p102.status.despair
		end
		if v104 then
			local v105 = p102.energy + 12
			p102.energy = math.min(100, v105)
		end
		local v106 = p102.status.might
		if not v106 or v106.v <= 0.08 then
			p101:Status(p102, "might", p102, 5, 0.08)
		end
		if p102.awake then
			local v107 = p102.status.haste
			if not v107 or v107.v <= 0.1 then
				p101:Status(p102, "haste", p102, 5, 0.1)
			end
		end
	end
end
function v1.contact(p108, p109, p110, p111, p112, p113, p114) -- name: contact
	-- upvalues: (copy) v_u_54
	if p111 > 0 and (p110.hp > 0 and p110.key == "gun") then
		local v115 = p110.loadout and not p110.summoned
		if v115 then
			v115 = not p110.arenaNPC
		end
		if v115 then
			p110.enduranceHits = ((p110.enduranceHits or 0) + 1) % 3
			if p110.enduranceHits == 0 and v_u_54(p108, p110, 4) then
				local v116 = p110.status.guard
				if not v116 or v116.v <= 0.06 then
					p108:Status(p110, "guard", p110, 3, 0.06)
				end
				local v117 = p110.status.might
				if not v117 or v117.v <= 0.06 then
					p108:Status(p110, "might", p110, 3, 0.06)
				end
				if p110.awake then
					p108:Status(p110, "shield", p110, 3, 0.04, nil, "endurance")
				end
			end
		end
	end
	if p113 ~= "gear" then
		local v118 = p109.loadout and not p109.summoned
		if v118 then
			v118 = not p109.arenaNPC
		end
		if v118 and p109.hp > 0 then
			if p109.key == "urek" and (p109.awake and (p112 > 0 and (p110.shield <= 0 and p110.hp > 0))) then
				local v119 = p110.status.armorbreak
				if not v119 or v119.v <= 0.05 then
					p108:Status(p110, "armorbreak", p109, 3, 0.05)
					return
				end
			elseif p109.key == "enryu" and (p111 > 0 and (p114 and (p110.side ~= p109.side and not (p110.summoned or p109.redClaimed)))) then
				p109.redClaimed = true
				local v120 = p109.energy < 100 and not p109.status.seal
				if v120 then
					v120 = not p109.status.despair
				end
				if v120 then
					local v121 = p109.energy + 5
					p109.energy = math.min(100, v121)
				end
				local v122 = p109.status.haste
				if not v122 or v122.v <= 0.06 then
					p108:Status(p109, "haste", p109, 3, 0.06)
				end
				if p109.awake then
					p108:Status(p109, "shield", p109, 4, 0.04, nil, "redTower")
					local v123 = p109.status.might
					if not v123 or v123.v <= 0.05 then
						p108:Status(p109, "might", p109, 3, 0.05)
					end
				end
			end
			return
		end
	end
end
function v1.kick(p124, p125, p126) -- name: kick
	local v127 = p125.loadout and not p125.summoned
	if v127 then
		v127 = not p125.arenaNPC
	end
	if v127 then
		if p126.shield > 0 then
			local v128 = p125.status.might
			if not v128 or v128.v <= 0.06 then
				p124:Status(p125, "might", p125, 2, 0.06)
			end
		end
		if p125.hp <= p125.maxHp * 0.5 then
			local v129 = p125.energy < 100 and not p125.status.seal
			if v129 then
				v129 = not p125.status.despair
			end
			if v129 then
				local v130 = p125.energy + 2
				p125.energy = math.min(100, v130)
			end
			local v131 = p125.status.guard
			if not v131 or v131.v <= 0.05 then
				p124:Status(p125, "guard", p125, 2, 0.05)
			end
			if p125.awake then
				p124:Heal(p125, 0.015 * p125.maxHp, p125)
				local v132 = p125.status.haste
				if not v132 or v132.v <= 0.04 then
					p124:Status(p125, "haste", p125, 2, 0.04)
				end
			end
		end
	end
end
function v1.omen(p133, p134, p135) -- name: omen
	if p135.hp > 0 then
		if p135.status.blind then
			local v136 = p134.loadout and not p134.summoned
			if v136 then
				v136 = not p134.arenaNPC
			end
			if v136 and not p135.boss then
				local v137 = p135.status.slow
				if not v137 or v137.v <= 0.07 then
					p133:Status(p135, "slow", p134, 2, 0.07)
				end
			end
		else
			p133:Status(p135, "blind", p134, 2, 0.12)
			if p134.awake then
				local v138 = p134.loadout and not p134.summoned
				if v138 then
					v138 = not p134.arenaNPC
				end
				if v138 and p135.status.blind then
					local v139 = p135.status.weaken
					if not v139 or v139.v <= 0.05 then
						p133:Status(p135, "weaken", p134, 2, 0.05)
						return
					end
				end
			end
		end
	end
end
function v1.nano(p140, p141) -- name: nano
	local v142 = p141.loadout and not p141.summoned
	if v142 then
		v142 = not p141.arenaNPC
	end
	if v142 then
		if p141.awake then
			local v143 = p141.energy < 100 and not p141.status.seal
			if v143 then
				v143 = not p141.status.despair
			end
			if v143 then
				local v144 = p141.energy + 8
				p141.energy = math.min(100, v144)
			end
		end
		p140:Event("nano_recovery", p141, p141)
	end
end
function v1.Install(p145) -- name: Install
	for _, v146 in ipairs({ false, true }) do
		local v147 = v146 and p145.AwakenedKits.urek or p145.Heroes.urek
		v147.passiveStats = table.clone(v147.passiveStats or p145.Heroes.urek.passiveStats)
		v147.passiveStats.sp = v146 and 0.13 or 0.15
	end
	require(script.Parent.HunterPassiveGuide).Legacy(p145)
end
return v1
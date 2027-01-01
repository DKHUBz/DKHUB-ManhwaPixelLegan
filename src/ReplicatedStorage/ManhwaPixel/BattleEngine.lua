-- Path : ReplicatedStorage.ManhwaPixel.BattleEngine
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.ExpansionCombat)
local v_u_3 = require(script.Parent.CircuitCombat)
local v_u_4 = require(script.Parent.HunterExpansionCombat)
local v_u_5 = require(script.Parent.LegacyCombat)
local v_u_6 = require(script.Parent.BossMechanics)
local v_u_7 = require(script.Parent.ModeUltimateRules)
local v_u_8 = require(script.Parent.RushCombat)
local v_u_9 = require(script.Parent.WinterCombat)
local v_u_10 = require(script.Parent.RaidCombat)
local v_u_11 = require(script.Parent.UD1Passives)
local v_u_12 = require(script.Parent.UD1GearEffects)
local v_u_13 = require(script.Parent.UD1Actions)
local v_u_14 = require(script.Parent.UPD2Passives)
local v_u_15 = {}
v_u_15.__index = v_u_15
function v_u_15.Event(p16, p17, p18, p19, p20, p21) -- name: Event
	p16.seq = p16.seq + 1
	local v22 = {
		["seq"] = p16.seq,
		["kind"] = p17
	}
	if p18 then
		p18 = p18.id
	end
	v22.a = p18
	if p19 then
		p19 = p19.id
	end
	v22.t = p19
	v22.n = p20
	v22.time = p16.time
	if p21 then
		for v23, v24 in pairs(p21) do
			v22[v23] = v24
		end
	end
	local v25 = p16.events
	table.insert(v25, v22)
	if #p16.events > 80 then
		table.remove(p16.events, 1)
	end
end
function v_u_15.Living(p26, p27) -- name: Living
	local v28 = {}
	for _, v29 in ipairs(p26.units) do
		if v29.side ~= p27 or v29.hp <= 0 then
			continue
		end
		table.insert(v28, v29)
	end
	return v28
end
function v_u_15.Target(p30, p31) -- name: Target
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	local v32 = v_u_3.Forced(p30, p31)
	if v32 then
		return v32
	end
	local v33 = p30:Living(3 - p31.side)
	for _, v34 in ipairs(v33) do
		if p31.immune and p31.immune.taunt or v34.status.taunt == nil then
			continue
		end
		return v34
	end
	table.sort(v33, function(p35, p36)
		-- upvalues: (ref) v_u_1
		local v37 = p35.key
		if v37 then
			v37 = v_u_1.Heroes[p35.key].role == "healer"
		end
		local v38 = v37 and true or false
		local v39 = p36.key
		if v39 then
			v39 = v_u_1.Heroes[p36.key].role == "healer"
		end
		if v38 == (v39 and true or false) then
			return p35.slot < p36.slot
		else
			return not v38
		end
	end)
	return v33[1]
end
function v_u_15.SkillStatus(p40, p41, p42, p43, p44, p45, p46) -- name: SkillStatus
	-- upvalues: (copy) v_u_1
	local v47 = p43.skillRate
	if v47 then
		if p42 == "stun" or (p42 == "freeze" or (p42 == "taunt" or (p42 == "seal" or p42 == "timestop"))) then
			p44 = (p44 or v_u_1.Statuses[p42].dur) * v47
		else
			p45 = (p45 or v_u_1.Statuses[p42].v) * v47
		end
	end
	return p40:Status(p41, p42, p43, p44, p45, p46)
end
local function v_u_55(p48, p49, p50) -- name: trimShields
	if p48.shieldLayers then
		if p48.shield <= 0 then
			p48.shield = 0
			p48.shieldUntil = nil
			p48.shieldLayers = nil
			return
		else
			local v51 = p48.shieldLayers
			local v52 = 0
			for v53 = #v51, 1, -1 do
				local v54 = v51[v53]
				if v54.expires <= p49 + 1e-7 or p50 and v54.opening then
					table.remove(v51, v53)
				else
					v52 = v52 + v54.amount
				end
			end
			if v52 <= 0 then
				p48.shield = 0
				p48.shieldUntil = nil
				p48.shieldLayers = nil
			else
				p48.shield = v52
				p48.shieldUntil = v51[1].expires
			end
		end
	else
		if p48.shieldUntil and p48.shieldUntil <= p49 + 1e-7 then
			p48.shield = 0
			p48.shieldUntil = nil
			p48.shieldLayers = nil
		end
		return
	end
end
local function v_u_71(p56, p57, p58, p59, p60) -- name: grantShield
	-- upvalues: (copy) v_u_55
	v_u_55(p57, p56.time)
	if p60 and p57.shieldLayers then
		for v61, v62 in ipairs(p57.shieldLayers) do
			if v62.tag ~= p60 then
				continue
			end
			local v63 = v62.amount
			p58 = math.max(p58, v63)
			local v64 = v62.expires - p56.time
			p59 = math.max(p59, v64)
			p57.shield = p57.shield - v62.amount
			table.remove(p57.shieldLayers, v61)
		end
	end
	local v65 = p57.maxHp * 0.5 - p57.shield
	local v66 = math.min(p58, v65)
	if v66 > 0 then
		local v67 = p57.shieldLayers or {}
		local v68 = p56.time + p59
		local v69 = #v67 + 1
		while v69 > 1 and v68 < v67[v69 - 1].expires do
			v69 = v69 - 1
		end
		local v70 = {
			["expires"] = v68,
			["amount"] = v66,
			["tag"] = p60,
			["opening"] = p56.openingShields
		}
		table.insert(v67, v69, v70)
		p57.shieldLayers = v67
		p57.shield = p57.shield + v66
		p57.shieldUntil = v67[1].expires
		return v66
	end
end
local function v_u_82(p72, p73, p74) -- name: absorb
	-- upvalues: (copy) v_u_55
	if not p72.shield or p72.shield <= 0 then
		return 0
	end
	v_u_55(p72, p74)
	local v75 = p72.shield
	local v76 = math.min(p73, v75)
	local v77 = p72.shieldLayers
	if p72.shield > v76 then
		p72.shield = p72.shield - v76
		if v77 then
			local v78 = v76
			while v76 > 0 and v77[1] do
				local v79 = v77[1].amount
				local v80 = math.min(v76, v79)
				local v81 = v77[1]
				v81.amount = v81.amount - v80
				v76 = v76 - v80
				if v77[1].amount > 0 then
					continue
				end
				table.remove(v77, 1)
			end
			if v77[1] then
				p72.shieldUntil = v77[1].expires
				return v78
			end
			p72.shield = 0
			p72.shieldUntil = nil
			p72.shieldLayers = nil
			v76 = v78
		end
		return v76
	end
	p72.shield = 0
	p72.shieldUntil = nil
	p72.shieldLayers = nil
	return v76
end
function v_u_15.BreakComboShield(p83, p84, p85) -- name: BreakComboShield
	-- upvalues: (copy) v_u_82, (copy) v_u_14
	local v86 = nil
	if p83.ud1 and p84.shieldLayers then
		for _, v87 in ipairs(p84.shieldLayers) do
			if v87.tag ~= 18 then
				continue
			end
			v86 = v87
		end
	end
	local v88 = v_u_82(p84, p85, p83.time)
	if v88 > 0 and p84.upd2Passive then
		v_u_14.shieldSpent(p83, p84, v88)
	end
	if v86 and not (p84.shieldLayers and table.find(p84.shieldLayers, v86)) then
		p83.ud1:broken(p84)
	end
	return v88
end
function v_u_15.Status(p89, p90, p91, p92, p93, p94, p95, p96) -- name: Status
	-- upvalues: (copy) v_u_1, (copy) v_u_71
	if p90.hp > 0 then
		local v97 = v_u_1.Statuses[p91]
		if v97 then
			if p90.immune and p90.immune[p91] then
				return
			else
				local v98 = p89.raidShared and (p89.mode == "raid" and (p92 and (p92.ownerId and (p92.side == 1 and p90.side == 1 and p90.ownerId))))
				if v98 then
					v98 = p92.ownerId ~= p90.ownerId
				end
				if p91 == "shield" then
					local v99 = v_u_71(p89, p90, p90.maxHp * (p94 or v97.v), p93 or v97.dur, p96)
					if v98 and v99 then
						p92.raidAid = (p92.raidAid or 0) + v99
					end
					p89:Event("shield", p92, p90, p90.shield, p95 and {
						["skillContact"] = true
					} or p95)
				else
					local v100 = p93 or v97.dur
					if p89.ud1 then
						v100 = p89.ud1:duration(p90, p91, v100)
						if v100 <= 0 then
							return
						end
					end
					if p90.boss and (p91 == "stun" or (p91 == "freeze" or p91 == "timestop")) then
						if p89.time < (p90.controlImmuneUntil or 0) then
							return
						end
						v100 = v100 * 0.5
						p90.controlImmuneUntil = p89.time + v100 + 2.5
					end
					if v98 and (not v97.bad and (p91 == "haste" or (p91 == "might" or (p91 == "guard" or (p91 == "regen" or p91 == "reflect"))))) then
						p92.raidAssist = true
					end
					local v101 = p90.status[p91]
					local v102 = p90.status
					local v103 = {}
					local v104 = v101 and (v101.left or 0) or 0
					v103.left = math.max(v100, v104)
					local v105 = p94 or v97.v
					local v106 = v101 and (v101.v or 0) or 0
					v103.v = math.max(v105, v106)
					local v107
					if p92 then
						v107 = p92.id
					else
						v107 = p92
					end
					v103.source = v107
					local v108 = p92 and (p92.atk or 0) or 0
					local v109 = v101 and (v101.atk or 0) or 0
					v103.atk = math.max(v108, v109)
					v103.tick = v101 and v101.tick or 0
					v102[p91] = v103
					p89:Event("status", p92, p90, 0, {
						["status"] = p91
					})
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_15.Heal(p110, p111, p112, p113, p114, p115, p116) -- name: Heal
	local v117 = p110.ud1Gear
	local v118 = v117 and (not p116 and (p113 and p111.hp > 0)) and (not p114 and (not p115 and (p110.ud1 and p110.ud1.current)))
	if v118 then
		v118 = p110.ud1.current.a == p113
	end
	if v118 then
		p112 = v117:direct(p113, p111, p112)
	end
	if p110.ud1 then
		p112 = p110.ud1:healing(p111, p112, p113, p115) + 1e-7
	end
	if p110.mode == "element" and (p110.elementDomain and p111.side == 1) then
		p112 = p112 * 0.5
	end
	if p111.hp > 0 and p111.status.moonless == nil then
		local v119 = p111.maxHp - p111.hp
		local v120 = math.floor(p112)
		local v121 = math.max(0, v120)
		local v122 = math.min(v119, v121)
		if v122 > 0 and (p110.raidShared and (p110.mode == "raid" and (p113 and (p113.ownerId and (p113.side == 1 and (p111.side == 1 and (p111.ownerId and p113.ownerId ~= p111.ownerId))))))) then
			p113.raidAid = (p113.raidAid or 0) + v122
		end
		local v123
		if v118 then
			v123 = p111.hp / p111.maxHp
		else
			v123 = v118
		end
		p111.hp = p111.hp + v122
		if v118 then
			v117:direct(p113, p111, math.floor(p112), v123, v122)
		end
		if v122 > 0 then
			if p113 then
				p113.healed = (p113.healed or 0) + v122
			end
			p110:Event("heal", p113, p111, v122, p114 and {
				["skillContact"] = true
			} or p114)
		end
	end
end
local v_u_124 = require(script.Parent.LegacyPassives)
local v_u_125 = require(script.Parent.GearTraits)
local v_u_126 = require(script.Parent.GearSignatures)
local function v_u_133(p127, p128, p129, p130) -- name: gearEvent
	-- upvalues: (copy) v_u_1, (copy) v_u_125
	if p128.gear and (not p128.summoned and p128.hp > 0) then
		for _, v131 in ipairs(p128.gear) do
			local v132 = v_u_1.GearById[v131.def]
			if v132 then
				v132 = v132.trait
			end
			if not v132 or v132.when ~= p129 then
				continue
			end
			v_u_125.Trigger(p127, p128, v132, p130)
		end
	end
end
local function v_u_145(p134, p135) -- name: takeRevive
	-- upvalues: (copy) v_u_1
	if p135.revived then
		return false
	end
	local v136 = p135.key == "regressor" and true or p135.key == "gongja"
	if p134.mode ~= "infinite" or (p135.side ~= 1 or not p135.undyingGear) then
		return v136 or p135.undyingGear
	end
	local v137 = p134.spentRevives or {}
	local v138 = nil
	local v139 = nil
	for _, v140 in ipairs(p135.gear) do
		local v141 = v_u_1.GearById[v140.def]
		if not v141 or (v141.pv ~= "undying" or (not v140.uid or (v140.uid == "" or v137[v140.uid]))) then
			continue
		end
		local v142 = v_u_1.GearEffects[v141.r]
		if v138 and v142.revive <= v138.revive then
			continue
		end
		v139 = v140.uid
		v138 = v142
	end
	if v138 then
		v137[v139] = true
		p134.spentRevives = v137
	end
	local v143
	if v138 then
		v143 = v138.revive / 100 or nil
	else
		v143 = nil
	end
	p135.gearRevive = v143
	local v144
	if v138 then
		v144 = v138.immune or nil
	else
		v144 = nil
	end
	p135.gearImmunity = v144
	return v136 or v138 ~= nil
end
function v_u_15.Damage(p_u_146, p_u_147, p_u_148, p_u_149, p_u_150, p_u_151, p_u_152, p_u_153) -- name: Damage
	-- upvalues: (copy) v_u_2, (copy) v_u_124, (copy) v_u_1, (copy) v_u_14, (copy) v_u_55, (copy) v_u_3, (copy) v_u_82
	if p_u_148 and (p_u_148.ud1NineUntil and p_u_146.time + 1e-7 < p_u_148.ud1NineUntil) and p_u_148.hp > 0 then
		return 0
	end
	if not (p_u_147 and p_u_148) or (p_u_148.hp <= 0 or p_u_147.hp <= 0 and not p_u_151) then
		return
	end
	if not p_u_151 and (not p_u_150 and (p_u_148.circuit and (p_u_148.circuit.shadow or 0) > p_u_146.time)) then
		p_u_148.circuit.shadow = nil
		p_u_146:Event("dodge", p_u_147, p_u_148)
		return
	end
	local v154 = p_u_146.ud1
	local v_u_155
	if v154 then
		v_u_155 = v154:context(p_u_147, p_u_148, p_u_151, p_u_152)
	else
		v_u_155 = v154
	end
	if not p_u_151 and p_u_146.rng:NextNumber() < (v154 and v154:dodge(p_u_148) or (p_u_148.dodge or 0)) then
		if v154 then
			v154:dodged(p_u_148)
		end
		p_u_146:Event("dodge", p_u_147, p_u_148)
		v_u_2.Dodge(p_u_146, p_u_147, p_u_148)
		if p_u_148.key == "goo" then
			v_u_124.evade(p_u_146, p_u_148, p_u_147)
		end
		return
	end
	if not (p_u_151 or p_u_150) and (p_u_147.status.blind ~= nil and p_u_146.rng:NextNumber() < p_u_147.status.blind.v) then
		p_u_146:Event("miss", p_u_147, p_u_148)
		return
	end
	local v156
	if p_u_147.worldHitCap then
		local v157 = p_u_147.atk
		local v158 = p_u_148.maxHp * p_u_147.worldHitCap
		v156 = math.min(v157, v158)
		if not v156 then
			v156 = p_u_147.atk
		end
	else
		v156 = p_u_147.atk
	end
	local v159 = p_u_151 or v156 * p_u_149
	local v_u_160 = false
	if not p_u_151 and (p_u_147.ud1SixUntil and (p_u_146.time + 1e-7 < p_u_147.ud1SixUntil and p_u_152 ~= "gear")) then
		v159 = v159 * (1 + (p_u_147.ud1SixPower or 0) * (p_u_150 and 1 or 0.8))
	end
	if not p_u_151 then
		v159 = v159 * (1 + (p_u_147.status.might ~= nil and (p_u_147.status.might.v or 0) or 0) + (p_u_147.stacks or 0) + (p_u_147.rushBonus or 0))
		if p_u_147.status.weaken ~= nil then
			v159 = v159 * (1 - p_u_147.status.weaken.v)
		end
		if p_u_147.status.despair ~= nil then
			v159 = v159 * (1 - p_u_147.status.despair.v)
		end
		if p_u_150 then
			v159 = v159 * (1 + (p_u_147.sp or 0) + (v_u_155 and (v_u_155.sp or 0) or 0))
			if p_u_152 ~= "gear" then
				v159 = v159 * (p_u_147.skillRate or 1)
			end
		end
		if p_u_147.key == "beast" and p_u_148.status.bleed ~= nil then
			v159 = v159 * (1 + 0.2 * (p_u_147.skillRate or 1))
		end
		if p_u_146.mode ~= "infinite" then
			local v161 = v_u_1.ElementMult
			local v162 = p_u_147.element
			local v163 = p_u_148.element
			local v164
			if p_u_147.ud1WaterBase then
				v164 = nil
			else
				v164 = p_u_147.element2 or nil
			end
			v159 = v159 * v161(v162, v163, v164, p_u_148.element2)
		end
		v_u_160 = p_u_146.rng:NextNumber() < (p_u_147.crit or 0)
		if v_u_160 then
			v159 = v159 * (p_u_147.critMult or 1.5)
		end
	end
	local v165
	if p_u_147.upd2Passive then
		v159, v165 = v_u_14.outgoing(p_u_146, p_u_147, p_u_148, p_u_151, p_u_152, v159, v_u_55)
	else
		v165 = 0
	end
	if not p_u_151 and (p_u_152 ~= "gear" and (p_u_147.key == "enryu" or (p_u_147.key == "urek" or p_u_147.key == "goo"))) then
		v159 = v159 * v_u_124.bonus(p_u_147, p_u_148)
	end
	if not p_u_151 and (p_u_147.key == "sage" and (p_u_147.renewalBoss and p_u_148.boss)) then
		v159 = v159 * (1 + p_u_147.renewalBoss)
	end
	if not p_u_151 and (p_u_147.loadout and p_u_147.key == "ran") and (p_u_148.status.slow ~= nil and p_u_152 ~= "gear") then
		v159 = v159 * 1.12
	end
	if not p_u_151 and (p_u_150 and p_u_152 ~= "gear") then
		v_u_3.Consume(p_u_146, p_u_147)
	end
	if not p_u_151 and (p_u_148.circuit or p_u_147.circuit) then
		local v166 = v_u_3.Modify
		local v167
		if p_u_150 then
			v167 = p_u_152 ~= "gear"
		else
			v167 = p_u_150
		end
		v159 = v159 * v166(p_u_146, p_u_147, p_u_148, v167)
	end
	if v154 and not p_u_151 then
		v159 = v154:outgoing(v_u_155, p_u_147, p_u_148, v159)
	end
	local v168 = p_u_148.dr or 0
	local v169 = math.clamp(v168, 0, 0.9) - v165
	local v170 = math.max(0, v169)
	if p_u_148.demonStacks and (not p_u_151 and p_u_147.side ~= p_u_148.side) then
		v159 = v_u_14.incoming(p_u_148, v159)
	end
	if p_u_148.status.guard ~= nil then
		v159 = v159 * (1 - p_u_148.status.guard.v)
	end
	for _, v171 in ipairs({
		"armorbreak",
		"moonless",
		"flat",
		"timestop"
	}) do
		if p_u_148.status[v171] == nil then
			continue
		end
		v159 = v159 * (1 + p_u_148.status[v171].v)
	end
	if v154 then
		v159 = v154:incoming(v_u_155, p_u_148, v159)
		v_u_55(p_u_148, p_u_146.time)
	end
	local v172 = v159 * (1 - v170) + (v154 and 1e-7 or 0)
	local v173 = math.floor(v172)
	local v174 = math.max(1, v173)
	if p_u_146.ud1Gear and v_u_155 then
		local v175 = p_u_146.ud1Gear
		local v176 = v174
		local v177 = not p_u_151
		if v177 then
			if p_u_152 == "gear" then
				v177 = false
			else
				v177 = p_u_152 ~= "ud1"
			end
		end
		local v178 = v175:modify(v_u_155, p_u_147, p_u_148, v176, v177) + 1e-7
		v174 = math.floor(v178)
	end
	local v179 = v154 and (v154:pierce(v_u_155, p_u_148, v174) or 0) or 0
	local v180 = nil
	if v154 and p_u_148.shieldLayers then
		for _, v181 in ipairs(p_u_148.shieldLayers) do
			if v181.tag ~= 18 then
				continue
			end
			v180 = v181
		end
	end
	local v_u_182 = v_u_82(p_u_148, v174 + v179, p_u_146.time)
	local v183 = v174 - v_u_182
	local v_u_184 = math.max(0, v183)
	if v180 and not (p_u_148.shieldLayers and table.find(p_u_148.shieldLayers, v180)) then
		v154:broken(p_u_148)
	end
	if not (v154 and (v_u_155.aoe and v154:batch(v_u_155, p_u_148, v_u_184, function()
		-- upvalues: (copy) p_u_148, (copy) p_u_146, (copy) p_u_147, (copy) p_u_149, (copy) p_u_150, (copy) p_u_151, (copy) p_u_152, (ref) v_u_184, (ref) v_u_160, (copy) v_u_182, (copy) v_u_155, (copy) p_u_153
		if p_u_148.hp > 0 then
			p_u_146:_CommitDamage(p_u_147, p_u_148, p_u_149, p_u_150, p_u_151, p_u_152, v_u_184, v_u_160, v_u_182, v_u_155, p_u_153)
		end
	end))) then
		return p_u_146:_CommitDamage(p_u_147, p_u_148, p_u_149, p_u_150, p_u_151, p_u_152, v_u_184, v_u_160, v_u_182, v_u_155, p_u_153)
	end
	local v185 = p_u_148.hp
	return math.min(v_u_184, v185)
end
function v_u_15._CommitDamage(p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197) -- name: _CommitDamage
	-- upvalues: (copy) v_u_6, (copy) v_u_14, (copy) v_u_4, (copy) v_u_8, (copy) v_u_133, (copy) v_u_124, (copy) v_u_145, (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_9
	local v198 = p186.ud1
	local v199 = p188.hp
	if v198 then
		p193 = v198:defend(p196, p188, p193)
	end
	if p195 > 0 and (p186.raidShared and (p186.mode == "raid" and (p187.side == 2 and (p188.side == 1 and p188.ownerId)))) then
		p188.raidBlocked = (p188.raidBlocked or 0) + p195
	end
	local v200 = p188.hp
	local v201 = math.min(v200, p193)
	local v202 = p188.hp - p193
	p188.hp = math.max(0, v202)
	if p187.side == 1 then
		p186.totalDamage = p186.totalDamage + v201
	end
	v_u_6.Damaged(p186, p188, v201)
	if p187.upd2Passive and (v201 > 0 or p195 > 0) then
		v_u_14.connected(p186, p187, p188, p191, p192, v201)
	end
	if p188.upd2Passive and p187.side ~= p188.side then
		if p195 > 0 then
			v_u_14.shieldSpent(p186, p188, p195)
		end
		if v201 > 0 and not p191 then
			v_u_14.survived(p186, p188)
		end
	end
	if p188.key == "ud1_tide" and (p187.side ~= p188.side and (not p191 and (v201 > 0 or p195 > 0))) then
		p188.ud1Counter = p187.id
	end
	if p188.hunterAbsorbUntil then
		v_u_4.Absorb(p186, p188, p195)
	end
	v_u_8.Damaged(p186, p187, p188, v201, p191)
	if v201 > 0 and (p188.hp > 0 and (p188.hp <= 0.4 * p188.maxHp and (not p188.gearLowUsed and (p188.gear and #p188.gear > 0)))) then
		p188.gearLowUsed = true
		v_u_133(p186, p188, "low", p187)
	end
	p187.dealt = (p187.dealt or 0) + v201
	p188.taken = (p188.taken or 0) + v201
	p187.window = p187.window or {}
	local v203 = p187.window
	local v204 = {
		["at"] = p186.time,
		["n"] = v201
	}
	table.insert(v203, v204)
	while #p187.window > 0 and p187.window[1].at < p186.time - 1 do
		table.remove(p187.window, 1)
	end
	local v205 = 0
	for _, v206 in ipairs(p187.window) do
		v205 = v205 + v206.n
	end
	local v207 = p187.peak or 0
	p187.peak = math.max(v207, v205)
	if p187.side == 1 or p186.mode == "duel" then
		local v208 = p187.side == 1 and "partyWindow" or "rivalWindow"
		local v209 = p187.side == 1 and "peakDps" or "rivalPeak"
		local v210 = p186[v208] or {}
		p186[v208] = v210
		local v211 = {
			["at"] = p186.time,
			["n"] = v201
		}
		table.insert(v210, v211)
		while #v210 > 0 and v210[1].at < p186.time - 1 do
			table.remove(v210, 1)
		end
		local v212 = 0
		for _, v213 in ipairs(v210) do
			v212 = v212 + v213.n
		end
		local v214 = p186[v209] or 0
		p186[v209] = math.max(v214, v212)
		if p187.side == 2 then
			p186.rivalDamage = (p186.rivalDamage or 0) + v201
		end
	end
	p186:Event("hit", p187, p188, p193, {
		["crit"] = p194,
		["absorbed"] = p195,
		["special"] = p190,
		["sourceKind"] = p192,
		["zephyrBeat"] = p197,
		["finisher"] = p190 and (p187.key == "shadow" and p189 > 0.5) and true or false
	})
	if not p191 and p187.hp > 0 then
		if p194 and (p187.key == "enryu" and (v201 > 0 and p192 ~= "gear")) then
			v_u_124.crit(p186, p187)
		end
		local v215 = v198 and v198:steal(p187, p187.ls or 0, p196) or (p187.ls or 0)
		if v215 > 0 then
			p186:Heal(p187, v201 * v215, p187, nil, nil, true)
		end
		if p194 and p187.key == "blade" then
			p186:Heal(p187, p187.maxHp * 0.02 * (p187.skillRate or 1), p187, nil, nil, true)
		end
		if p188.status.reflect ~= nil then
			local v216 = p187.hp - p193 * p188.status.reflect.v
			p187.hp = math.max(1, v216)
		end
	end
	if p188.hp <= 0 then
		if v_u_145(p186, p188) then
			p188.revived = true
			local v217 = p188.key == "gongja" and (p188.skillRate or 1) or 1
			p188.hp = p188.maxHp * (p188.gearRevive or 0.3 * v217)
			if p188.key == "gongja" and (p188.status.seal == nil and p188.status.despair == nil) then
				local v218 = p188.energy + 50 * v217
				p188.energy = math.min(100, v218)
			end
			p186:Status(p188, "undying", p188, p188.gearImmunity or 3 * v217)
			p186:Event("revive", p188, p188, p188.hp)
			if p188.key == "regressor" then
				v_u_124.returned(p186, p188)
			end
		elseif p188.status.undying ~= nil then
			p188.hp = 1
		else
			if p188.circuit then
				v_u_3.Transfer(p186, p188)
			end
			p186:Event("death", p187, p188)
			v_u_2.Kill(p186, p187)
			if not p188.summoned then
				if p188.side == 2 then
					local v219 = p186.counts
					v219.kills = v219.kills + 1
					if v_u_1.CrestDropModes[p186.mode] and not (p186.tutorialDrill or p188.crestChecked) then
						p188.crestChecked = true
						p186.crestRolls = (p186.crestRolls or 0) + 1
					end
					if p186.mode == "story" and (p188.storyRole and not p188.storyLootChecked) then
						p188.storyLootChecked = true
						p186.pendingStoryKills = p186.pendingStoryKills or {}
						local v220 = p186.pendingStoryKills
						local v221 = {
							["id"] = p188.id,
							["role"] = p188.storyRole
						}
						table.insert(v220, v221)
					end
				end
				for _, v222 in ipairs(p186:Living(3 - p188.side)) do
					if v222.key ~= "shadow" or v222.extracted then
						continue
					end
					v222.extracted = true
					local v223 = v_u_1.DeepCopy(p188)
					v223.dealt = 0
					v223.taken = 0
					v223.healed = 0
					v223.peak = 0
					v223.window = {}
					v223.rushBoss = nil
					v223.modeUltimate = nil
					v223.storyRole = nil
					v223.elite = nil
					v223.storyEffect = nil
					if v223.worldChapter then
						v223.hits = nil
						v223.duration = 0.65
						v223.specialDuration = nil
						v223.chapterBeat = nil
						v223.chapterStarted = nil
					end
					v223.immune = nil
					v223.rushBonus = nil
					v223.controlImmuneUntil = nil
					v223.id = "S" .. p186.seq
					v223.side = v222.side
					v223.slot = 5
					v223.hp = v222.maxHp * 0.35
					v223.maxHp = v223.hp
					v223.atk = v222.atk * (v222.awake and 1.5 or 1)
					v223.shield = 0
					v223.shieldUntil = nil
					v223.shieldLayers = nil
					v223.status = {}
					v223.summoned = true
					v223.ud1Passive = nil
					v223.ud1Kit = nil
					v223.ud1WaterBase = nil
					v223.skillRate = nil
					v223.normalRate = nil
					v223.expire = p186.time + 5
					v223.nextAt = p186.time + 0.3
					v223.busy = 0
					v223.energy = 0
					v223.copiedKey = p188.key or p188.copiedKey
					v223.key = nil
					v223.pose = "idle"
					v223.gear = {}
					local v224 = p186.units
					table.insert(v224, v223)
					p186:Event("extract", v222, v223)
					v_u_124.extract(p186, v222)
				end
			end
		end
	end
	if not p191 and (p188.key == "gun" or (p187.key == "urek" or p187.key == "enryu")) then
		v_u_124.contact(p186, p187, p188, v201, p195, p192, p188.hp <= 0)
	end
	local v225 = p188.nanoUsed
	v_u_2.AfterDamage(p186, p187, p188, v201, p191)
	if p188.key == "cheon" and (not v225 and p188.nanoUsed) then
		v_u_124.nano(p186, p188)
	end
	if v198 then
		v198:contact(p196, p188, v201, v199, p195)
	end
	if p186.ud1Gear and p196 then
		p186.ud1Gear:impact(p196, p187, p188, v201, p195)
	end
	if p186.spirit and not p186.trialProfile then
		require(script.Parent.UD1TrialPet).contact(p186, p187, p188, v201, p195, p190, p191, p192, 1)
	end
	if p188.hp > 0 and (v201 and (v201 > 0 and (p188.wGear == 2 or p186.wBellCheck and (p188.hp <= p188.maxHp * 0.35 and p188.key)))) then
		v_u_9.injured(p186, p188)
	end
	if p186.rivalSpirit then
		require(script.Parent.UD1TrialPet).contact(p186, p187, p188, v201, p195, p190, p191, p192, 2)
	end
	return v201
end
function v_u_15.Schedule(p226, p227, p228, p229, p230, p231, p232, p233) -- name: Schedule
	local v234 = p226.queue
	local v235 = {
		["at"] = p226.time + p229,
		["a"] = p227.id
	}
	if p228 then
		p228 = p228.id
	end
	v235.t = p228
	v235.m = p230
	v235.special = p231
	v235.kind = p232
	v235.retarget = p233 ~= false
	local v236
	if p232 == "normal" and p227.key == "zephyr" then
		v236 = (p227.attackCount or 0) % 3 + 1 or nil
	else
		v236 = nil
	end
	v235.zephyrBeat = v236
	table.insert(v234, v235)
end
function v_u_15.Normal(p237, p238) -- name: Normal
	-- upvalues: (copy) v_u_3
	local v239 = p237:Target(p238)
	if v239 then
		if p237.ud1 then
			local v240 = p237.ud1:target(p238, v239, v_u_3.Forced(p237, p238) or v239.status.taunt ~= nil)
			local v241 = p237.ud1:start(p238, v240, false)
			p237:_Normal(p238, v240)
			p237.ud1:attach(v241)
		else
			p237:_Normal(p238, v239)
		end
	else
		return
	end
end
function v_u_15._Normal(p242, p243, p244) -- name: _Normal
	-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_10, (copy) v_u_1, (copy) v_u_13, (copy) v_u_124, (copy) v_u_125
	if p243.rushBoss then
		v_u_8.Normal(p242, p243, p244)
		return
	elseif p243.wTrain then
		v_u_9.sweep(p242, p243, p244)
		return
	elseif p243.raidBoss then
		v_u_10.Normal(p242, p243, p244)
	else
		if p243.role == "healer" and p243.key ~= "bloodwing" then
			local v245 = p242:Living(p243.side)
			table.sort(v245, function(p246, p247)
				return p246.hp / p246.maxHp < p247.hp / p247.maxHp
			end)
			p244 = v245[1] or p244
		end
		p243.pose = "attack"
		p243.poseAt = p242.time
		p243.busy = p242.time + (p243.duration or 0.65)
		p243.nextAt = p242.time + p243.interval
		p243.target = p244.id
		local v248
		if p243.key == "sage" then
			local v249
			if p243.renewalKick then
				v249 = p243.renewalCount or 0
			else
				v249 = p243.attackCount or 0
			end
			v248 = (v249 + 1) % 3 == 0
		else
			v248 = false
		end
		if not p243.ud1Kit or (not p243.ud1Kit.replacesNormal or ((p243.attackCount or 0) + 1) % 3 ~= 0) then
			p242:Event("attack", p243, p244, nil, p243.key == "zephyr" and {
				["zephyrBeat"] = (p243.attackCount or 0) % 3 + 1
			} or p243.worldChapter and not (p243.boss or p243.summoned) and {
				["name"] = v_u_1.Enemies[p243.row + 1].special
			} or (v248 and {
				["moriKick"] = true
			} or nil))
			for _, v250 in ipairs(p243.hits or {
				{ 0.32, 1 }
			}) do
				local v251 = v250[1]
				local v252 = v250[2] * (p243.normalRate or 1)
				local v253 = false
				local v254 = "normal"
				local v255
				if p243.modeUltimate == 55 then
					v255 = false
				else
					v255 = not p243.worldChapter or p243.summoned == true
				end
				p242:Schedule(p243, p244, v251, v252, v253, v254, v255)
			end
		end
		local v256 = p243.skillRate or 1
		p243.attackCount = (p243.attackCount or 0) + 1
		if p243.ud1Kit then
			v_u_13.Skill(p242, p243, p244)
		end
		if p243.key == "night_dispatch" or (p243.wGear or p243.wSecret) then
			v_u_9.basic(p242, p243, p244)
		end
		v_u_124.basic(p242, p243, p244, v_u_1, v_u_125)
		if p243.key == "sage" then
			if p243.renewalKick then
				p243.renewalCount = ((p243.renewalCount or 0) + 1) % 3
			end
			if (p243.renewalCount or p243.attackCount) % 3 == 0 then
				v_u_124.kick(p242, p243, p244)
				p242:Schedule(p243, p244, 0.55, p243.renewalKick or 0.6, false)
			end
		end
		if p243.key == "heiress" and p242.rng:NextNumber() < 0.2 * v256 then
			p242:Status(p244, "burn", p243)
		end
		if p243.key == "arbiter" and p242.rng:NextNumber() < 0.1 * v256 then
			p242:Status(p244, "slow", p243, 2, 0.2)
		end
		if p243.key == "bulwark" and p243.attackCount % 4 == 0 then
			p242:Status(p243, "shield", p243, 6, 0.1 * v256)
		end
		if p243.key == "waveborn" then
			local v257 = 0.2 * v256
			local v258 = (p243.stacks or 0) + 0.02 * v256
			p243.stacks = math.min(v257, v258)
		end
		for _, v259 in ipairs(p243.gear) do
			local v260 = v_u_1.GearById[v259.def]
			if not v260 or (not v260.pv or (v260.pv == "journey" or p242.rng:NextNumber() >= v_u_1.GearEffects[v260.r].chance / 100)) then
				continue
			end
			local v261 = v_u_1.GearEffects[v260.r]
			if v260.pv == "burn" or (v260.pv == "bleed" or v260.pv == "slow") then
				local v262
				if p244.side == p243.side or not p244 then
					v262 = p242:Target(p243)
				else
					v262 = p244
				end
				if not v262 or v262.side == p243.side then
					continue
				end
				p242:Status(v262, v260.pv, p243, nil, v261[v260.pv] / 100)
			else
				if v260.pv ~= "energy" or v260.trait and v260.trait.signature and (p243.status.seal ~= nil or p243.status.despair ~= nil) then
					continue
				end
				local v263 = p243.energy + v261.energy
				p243.energy = math.min(100, v263)
			end
		end
	end
end
function v_u_15.Special(p264, p265) -- name: Special
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	if p265.hp <= 0 or (p265.energy < 100 or p264.time < p265.busy) or (p265.status.seal ~= nil or p265.status.despair ~= nil and (p265.key or p265.copiedKey) ~= "reader") or p264.time < ((p264.specialAt or {})[p265.side] or 0) then
		return false
	end
	local v266 = p264:Target(p265)
	if not v266 then
		return false
	end
	local v267 = v_u_3.Target(p264, p265, v266) or v266
	v_u_3.Bonus(p264, p265)
	p264.specialAt = p264.specialAt or {}
	p264.specialAt[p265.side] = p264.time + 0.86
	p265.energy = 0
	p265.manual = false
	p265.pose = "special"
	p265.poseAt = p264.time
	p265.busy = p264.time + 1.1
	local v268 = p265.nextAt
	local v269 = p265.busy + 0.1
	p265.nextAt = math.max(v268, v269)
	if p264.tutorialDrill then
		v_u_1.Tutorial.RecordCast(p264, p265)
	end
	p265.target = v267.id
	local v270 = p264.counts
	v270.specials = v270.specials + (p265.side == 1 and 1 or 0)
	if p265.ownerId and p265.side == 1 then
		p264.ownerSpecials = p264.ownerSpecials or {}
		p264.ownerSpecials[p265.ownerId] = (p264.ownerSpecials[p265.ownerId] or 0) + 1
	end
	p264:Event("special", p265, v267, 0, {
		["name"] = p265.special or "RIFT BURST"
	})
	if not p264.ud1 then
		return p264:_Special(p265, v267)
	end
	local v271 = p265.specialKind or "aoe"
	local v272 = not (p265.aoe or (p265.storyRole and p265.boss or p265.storyRole))
	if v272 then
		v272 = (v271 == "aoe" or (v271 == "caldera" or (v271 == "flame" or (v271 == "gravity" or (v271 == "wave" or v271 == "cloudstaff"))))) and true or v271 == "staff"
	end
	local v273 = p264.ud1:start(p265, v267, true, v272)
	local v274
	if p265.side == 1 then
		v274 = p264.spirit
	else
		v274 = p264.rivalSpirit
	end
	if not p264.trialProfile and (v274 and (v274.prism[p265] and (v274.prism[p265] > p264.time and not v273.cancelled))) then
		v273.sp = (v273.sp or 0) + 0.1
		v274.prism[p265] = nil
	end
	if not v273.cancelled then
		p264:_Special(p265, v267)
		p264.ud1:attach(v273)
	end
	return true
end
local function v_u_282(p275, p276) -- name: wyrmBlessing
	-- upvalues: (copy) v_u_1
	if p276.key and not p276.summoned then
		local v277
		if p276.side == 1 then
			v277 = p275.petSource
		else
			v277 = p275.rivalPetSource
		end
		if v277 and (v277.def == "eclipse_wyrm" and v277.side == p276.side) then
			local v278 = v_u_1.EclipseWyrm
			v277.wyrmCasts = (v277.wyrmCasts or 0) + 1
			if v277.wyrmCasts < v278.ultimates then
				return
			else
				v277.wyrmCasts = 0
				local v279 = nil
				for _, v280 in ipairs(p275:Living(p276.side)) do
					if not v280.key or (v280.summoned or v279 and v280.hp * v279.maxHp >= v279.hp * v280.maxHp) then
						continue
					end
					v279 = v280
				end
				if v279 then
					if v279.status.seal == nil and v279.status.despair == nil then
						local v281 = v279.energy + v278.energy
						v279.energy = math.min(100, v281)
					end
					p275:Status(v279, "shield", v277, v278.seconds, v278.shield, false, "wyrm_blessing")
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_15._Special(p283, p284, p285) -- name: _Special
	-- upvalues: (copy) v_u_282, (copy) v_u_133, (copy) v_u_9, (copy) v_u_124, (copy) v_u_1, (copy) v_u_13, (copy) v_u_8, (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5
	v_u_282(p283, p284)
	v_u_133(p283, p284, "ult", p285)
	if p283.mode == "guild" and (p283.diff == 4 and (p284.side == 2 and p284.boss)) then
		require(script.Parent.GuildVarkuun).special(p283, p284)
		return true
	end
	if p284.modeUltimate == 55 and p283.mode == "world" then
		p284.busy = p283.time + p284.specialDuration
		local v286 = p284.nextAt
		local v287 = p284.busy + 0.12
		p284.nextAt = math.max(v286, v287)
		for _, v288 in ipairs(p283:Living(1)) do
			p283:Schedule(p284, v288, 0.92, 0.65, true, "vorakh_gate", false)
			p283:Schedule(p284, v288, 1.37, 0.95, true, "vorakh_gate", false)
		end
		return true
	end
	if p284.wTrain then
		v_u_9.special(p283, p284)
		return true
	end
	if p284.wSecret == 3 then
		p284.wCharge = 3
		p284.wUntil = p283.time + 6
	end
	if p284.key == "night_dispatch" then
		p283:Schedule(p284, p285, 0.55, 0, true, "train_express")
		return true
	end
	if p284.key == "jooheon" then
		v_u_124.share(p283, p284)
	end
	if p284.key == "beast" and p284.loadout then
		p283:Status(p284, "taunt", p284, p284.awake and 3 or 2)
		if p284.awake then
			p283:Status(p284, "shield", p284, 5, 0.15)
		end
	end
	v_u_1.HighArts.Link(p283, p284)
	v_u_1.LegendArts.Cast(p283, p284, p285)
	if p284.ud1Kit then
		v_u_13.Ult(p283, p284, p285)
		return true
	end
	if not p284.storyRole or p284.summoned then
		if p284.rushBoss then
			v_u_8.Special(p283, p284)
			return true
		end
		local v289 = p284.specialKind or "aoe"
		local v290 = (p284.awake and 1.25 or 1) * (p284.specialScale or 1)
		if v_u_1.HighArts.Cast(p283, p284, p285, v290) then
			return true
		end
		if v289 == "caldera" then
			p284.busy = p283.time + 1.5
			p284.nextAt = p284.busy + 0.2
			for _, v291 in ipairs(p283:Living(1)) do
				p283:Schedule(p284, v291, 0.83, 1.45, true, "caldera", false)
			end
		elseif v289 == "circuit" then
			v_u_3.Special(p283, p284, p285)
		elseif v289 == "hunter30" then
			v_u_4.Special(p283, p284, p285, v290)
		elseif v289 == "expansion" then
			v_u_2.Special(p283, p284, p285, v290)
		elseif v289 == "legacy" then
			v_u_5.Special(p283, p284, p285, v290)
		elseif v289 == "flurry" then
			p284.busy = p283.time + 2.8
			p284.nextAt = p284.busy + 0.1
			for v292 = 0, 9 do
				p283:Schedule(p284, p285, v292 * 0.09 + 1, 0.0931333333 * v290, true)
			end
			p283:Schedule(p284, p285, 2.15, 0.9313333333 * v290, true)
		elseif v289 == "shadowhunt" then
			p284.busy = p283.time + 3.4
			p284.nextAt = p284.busy + 0.1
			for v293 = 0, 13 do
				p283:Schedule(p284, p285, v293 * 0.09 + 1.2, 0.085 * v290, true, "monarch_bleed")
			end
			p283:Schedule(p284, p285, 2.75, 1.09 * v290, true)
		elseif v289 == "cloudstaff" then
			p284.busy = p283.time + 2.4
			p284.nextAt = p284.busy + 0.15
			p283:Schedule(p284, p285, 0.36, 1.2 * v290, true)
			p283:Schedule(p284, p285, 0.82, 2.8 * v290, true)
			for _, v294 in ipairs(p283:Living(3 - p284.side)) do
				p283:Schedule(p284, v294, 1.12, 1.2 * v290, true, "mori_thunder", false)
			end
		elseif v289 == "staff" then
			p284.busy = p283.time + 1.9
			p284.nextAt = p284.busy + 0.15
			p283:Schedule(p284, p285, 0.36, 1.2 * v290, true)
			p283:Schedule(p284, p285, 0.82, 2.8 * v290, true)
			for _, v295 in ipairs(p283:Living(3 - p284.side)) do
				if v295 == p285 then
					continue
				end
				p283:Schedule(p284, v295, 0.92, 1.1 * v290, true, nil, false)
			end
		elseif v289 == "forge" then
			p283:Schedule(p284, p285, 0.47000000000000003, 0.95 * v290, true)
			p283:Schedule(p284, p285, 0.66, 0.95 * v290, true)
			p283:Schedule(p284, p285, 0.8500000000000001, 0.95 * v290, true)
			p283:Status(p285, "armorbreak", p284)
			p283:Status(p284, "might", p284, 5, 0.2)
		elseif v289 == "flame" then
			for _, v296 in ipairs(p283:Living(3 - p284.side)) do
				p283:Schedule(p284, v296, 0.5, 1.8 * v290, true)
				p283:Status(v296, "burn", p284, 5, 0.12 * v290)
			end
		elseif v289 == "stone" then
			p283:Schedule(p284, p285, 0.5, 2.2 * v290, true)
			p283:Status(p285, "stun", p284, 1.2)
			p283:Status(p284, "taunt", p284, 4)
			p283:Status(p284, "guard", p284, 5, 0.25)
		elseif v289 == "bloodheal" then
			p283:Schedule(p284, p285, 0.5, 2.8 * v290, true)
			p283:Status(p284, "regen", p284, 5, 0.04)
		elseif v289 == "gravity" then
			for _, v297 in ipairs(p283:Living(3 - p284.side)) do
				p283:Schedule(p284, v297, 0.52, 1.9 * v290, true)
				p283:Status(v297, "slow", p284, 3, 0.25)
			end
			p283:Status(p285, "stun", p284, 1)
		elseif v289 == "reader" then
			for _, v298 in ipairs(p283:Living(3 - p284.side)) do
				p283:Status(v298, "armorbreak", p284)
				p283:Status(v298, "weaken", p284)
			end
			p283:Status(p284, "shield", p284, 10, 0.2 * v290)
		elseif v289 == "heal" then
			for _, v299 in ipairs(p283:Living(p284.side)) do
				for v300 in pairs(v299.status) do
					if not v_u_1.Statuses[v300].bad then
						continue
					end
					v299.status[v300] = nil
				end
				if p283.ud1 then
					p283.ud1:cleanse(v299)
				end
				p283:Heal(v299, p284.atk * 4 * v290 * 1.15, p284)
				p283:Status(v299, "regen", p284, 5, 0.035 * v290)
			end
		elseif v289 == "guard" then
			for _, v301 in ipairs(p283:Living(p284.side)) do
				p283:Status(v301, "shield", p284, 10, 0.2 * v290)
			end
			p283:Status(p284, "taunt", p284)
			p283:Status(p284, "guard", p284, 4, 0.25)
		elseif v289 == "haste" then
			for _, v302 in ipairs(p283:Living(p284.side)) do
				p283:Status(v302, "haste", p284, 5, 0.3 * v290)
				local v303 = v302.energy + 25
				v302.energy = math.min(100, v303)
			end
			p283:Status(p285, "freeze", p284)
		elseif v289 == "execute" then
			p283:Schedule(p284, p285, 0.65, (p285.hp / p285.maxHp < 0.3 and 7 or 3.5) * v290, true)
		elseif v289 == "bleed" then
			p283:Schedule(p284, p285, 0.45, 3 * v290, true)
			p283:Status(p285, "bleed", p284, 6, 0.3)
			p283:Status(p285, "armorbreak", p284)
		else
			for _, v304 in ipairs(p283:Living(3 - p284.side)) do
				p283:Schedule(p284, v304, 0.5, (v289 == "reader" and 1.5 or 2.2) * v290, true)
				p283:Status(v304, v289 == "wave" and "slow" or "armorbreak", p284)
				if v289 ~= "reader" then
					continue
				end
				p283:Status(v304, "weaken", p284)
			end
		end
		return true
	end
	if not p284.worldChapter then
		if p284.boss then
			for _, v305 in ipairs(p283:Living(1)) do
				p283:Schedule(p284, v305, 0.52, 2.1, true, "story_skill", false)
			end
		else
			p283:Schedule(p284, p285, 0.42, p284.elite and 2.4 or 1.8, true, "story_skill")
		end
		return true
	end
	p284.busy = p283.time + p284.specialDuration
	local v306 = p284.nextAt
	local v307 = p284.busy + 0.12
	p284.nextAt = math.max(v306, v307)
	local v308 = p284.worldChapter >= 19
	if p284.boss then
		for _, v309 in ipairs(p283:Living(1)) do
			if v308 then
				p283:Schedule(p284, v309, 0.97, 0.54, true, "chapter_open", false)
				p283:Schedule(p284, v309, 1.28, 0.66, true, "story_skill", false)
			else
				p283:Schedule(p284, v309, 1.208, 1.2, true, "story_skill", false)
			end
		end
	else
		local v310 = p284.elite and 1.75 or 1.45
		p283:Schedule(p284, p285, v308 and 0.96 or 0.978, v310 * 0.45, true, "chapter_open", false)
		p283:Schedule(p284, p285, v308 and 1.32 or 1.178, v310 * 0.55, true, "story_skill", false)
	end
	return true
end
function v_u_15.GearSkill(p311, p312, p313) -- name: GearSkill
	-- upvalues: (copy) v_u_1, (copy) v_u_124, (copy) v_u_9, (copy) v_u_125, (copy) v_u_126
	if p311.done or p311.paused or (p311.lootBlocked or p311.choice or (p311.rescueLeft or p311.transition)) then
		return false
	else
		local v314 = v_u_1.CombatGear(p312, p313)
		local v315
		if v314 then
			v315 = v_u_1.GearById[v314.def]
		else
			v315 = v314
		end
		if p312.hp > 0 and (v315 and (v315.ability and p311.time + 1e-7 >= (v314.ready or 0))) then
			if v315.ud1Gear and not (p311.ud1Gear and (p311.ud1Gear.slots[p312] and p311.ud1Gear.slots[p312][v315.ud1Gear])) then
				return false
			else
				local v316 = p311:Target(p312)
				v314.ready = p311.time + v315.cd
				v_u_124.used(p311, v314)
				p311:Event("gear", p312, v316, 0, {
					["name"] = v315.ability,
					["abilityKind"] = v315.abilityKind
				})
				if v315.winter then
					v_u_9.activate(p311, p312, v316, v315.winter)
					return true
				elseif v315.ud1Gear then
					p311.ud1Gear:activate(p312, v315.ud1Gear, v316)
					return true
				else
					if v315.trait and v315.trait.when == "gear" then
						v_u_125.Trigger(p311, p312, v315.trait, p311:Target(p312))
					end
					if v315.actionText then
						v_u_126.Run(p311, p312, v315.id, true)
						return true
					else
						if v315.abilityKind == "shield" then
							for _, v317 in ipairs(p311:Living(p312.side)) do
								p311:Status(v317, "shield", p312, 10, v_u_1.GearEffects[v315.r].barrier / 100)
							end
						else
							for _, v318 in ipairs(p311:Living(3 - p312.side)) do
								if v315.abilityKind == "stun" then
									p311:Status(v318, "stun", p312, 2)
								else
									p311:Damage(p312, v318, v_u_1.GearEffects[v315.r].blast / 100, true, nil, "gear")
								end
							end
						end
						return true
					end
				end
			end
		else
			return false
		end
	end
end
local function v_u_332(p319, p320) -- name: infiniteRoster
	-- upvalues: (copy) v_u_1
	local v321 = table.clone(v_u_1.ReleasedOrder or v_u_1.HeroOrder)
	local v322 = p320 % 5 == 0
	local v323 = {}
	local v324 = {}
	for v325 = 1, v322 and 4 or 3 do
		local v326 = p319:NextInteger(1, #v321 * 2)
		local v327 = v326 / 2
		local v328 = v321[math.ceil(v327)]
		local v329 = v326 % 2 == 0
		if v322 and v325 == 1 then
			v328 = p320 == 5 and "shadow" or (p320 == 10 and "regressor" or (v_u_1.ReleasedOrder or v_u_1.HeroOrder)[(p320 / 5 - 1) % #(v_u_1.ReleasedOrder or v_u_1.HeroOrder) + 1])
			v329 = true
		end
		table.remove(v321, table.find(v321, v328))
		if v_u_1.IsDivine(v328) then
			v329 = false
		end
		v323[v325] = { v328, v329 }
		local v330 = v_u_1.Heroes[v328]
		local v331
		if v329 then
			v331 = v330.awakeArt or "Awakened"
		else
			v331 = v330.art
		end
		v324[v325] = v331
	end
	return {
		["wave"] = p320,
		["lineup"] = v323,
		["art"] = v324
	}
end
local v_u_333 = {
	0.2,
	0.35,
	0.65,
	0.5
}
function v_u_15.DeployWave(p334) -- name: DeployWave
	-- upvalues: (copy) v_u_1, (copy) v_u_55, (copy) v_u_2, (copy) v_u_3, (copy) v_u_333, (copy) v_u_124, (copy) v_u_133, (copy) v_u_8, (copy) v_u_10, (copy) v_u_15, (copy) v_u_332, (copy) v_u_7
	p334.waveStartedAt = p334.time
	p334.elementDomain = false
	p334.domainPulsed = false
	p334.domainAt = nil
	p334.bossNuke = nil
	p334.nextBossNuke = nil
	for v335 = #p334.units, 1, -1 do
		if p334.units[v335].side ~= 2 and not p334.units[v335].summoned then
			continue
		end
		table.remove(p334.units, v335)
	end
	p334.circuitBonus = nil
	p334.boostToken = nil
	p334.queue = {}
	p334.waveAt = p334.time
	p334.transition = nil
	local v336 = 0
	local v337 = 0
	for _, v338 in ipairs(p334.units) do
		if v338.side ~= 1 or (not v338.loadout or v338.key ~= "endorsi") or v338.hp <= 0 then
			continue
		end
		local v339, v340 = v_u_1.EndorsiAura(v338.awake)
		v336 = math.max(v336, v339)
		v337 = math.max(v337, v340)
	end
	for _, v341 in ipairs(p334.units) do
		v341.ranHits = nil
		v341.ranUntil = nil
		v341.bonusToken = nil
		if v341.side ~= 1 or not v341.loadout then
			continue
		end
		v341.princessSpeed = v336
		v341.princessEnergy = v337
	end
	p334.openingShields = true
	local v342 = nil
	for _, v343 in ipairs(p334.units) do
		v_u_55(v343, p334.time, true)
	end
	for _, v344 in ipairs(p334.units) do
		v_u_2.WaveReset(v344)
		v344.redClaimed = nil
		v344.ud1Counter = nil
		v344.teamEnergyUntil = nil
		v344.teamEnergy = nil
		v_u_3.Reset(p334, v344)
		v344.extracted = false
		v344.firstSpecial = false
		v344.stacks = 0
		v344.attackCount = 0
		v344.gearLowUsed = nil
		v344.status = {}
		v344.busy = 0
		v344.ud1EvadeUntil = nil
		v344.ud1NineUntil = nil
		v344.ud1SixUntil = nil
		v344.ud1SixPower = nil
		v344.patternTarget = nil
		v344.patternHits = nil
		v344.demonStacks = nil
		v344.nextAt = p334.time + (v_u_333[v344.slot] or 0.5) - 1e-7
		v344.pose = "idle"
		for _, v345 in ipairs(v344.gear) do
			local v346 = v_u_1.GearById[v345.def]
			v_u_124.open(p334, v344, v345, v346)
		end
		if v344.key == "squire" then
			p334:Status(v344, "shield", v344, 10, 0.15 * (v344.skillRate or 1))
		end
		if v344.key == "thomas" then
			v342 = v342 or {}
			table.insert(v342, v344)
		end
		for _, v347 in ipairs(v344.gear) do
			local v348 = v_u_1.GearById[v347.def]
			local v349 = v_u_1.GearEffects[v348.r]
			if v348.pv == "shield" then
				p334:Status(v344, "shield", v344, 10, v349.shield / 100)
			elseif v348.pv == "regen" then
				p334:Status(v344, "regen", v344, 4, v349.regen / 100)
			else
				if v348.pv ~= "might" then
					continue
				end
				p334:Status(v344, "might", v344, v349.mightTime, v349.might / 100)
			end
		end
		v_u_133(p334, v344, "wave")
	end
	if v342 then
		for _, v350 in ipairs(v342) do
			v_u_124.shield(p334, v350)
		end
	end
	p334.openingShields = nil
	for v351 = 1, 2 do
		local v352 = false
		for _, v353 in ipairs(p334.units) do
			if v353.side ~= v351 or v353.key ~= "arbiter" then
				continue
			end
			v352 = 0.05 * (v353.skillRate or 1)
		end
		if not v352 then
			break
		end
		for _, v354 in ipairs(p334.units) do
			if v354.side ~= v351 or v354.arbiterBuff then
				continue
			end
			local v355 = (v354.dr or 0) + v352
			v354.dr = math.min(0.75, v355)
			v354.arbiterBuff = true
		end
	end
	local v356 = (1 + 0.16 * (p334.wave - 1)) * v_u_1.Difficulties[p334.diff].mult
	local v357 = nil
	if p334.mode == "story" then
		local v358
		v356, v358, v357 = v_u_1.Encounter.Story(p334.stage, p334.diff, p334.wave)
	elseif p334.mode == "dungeon" then
		v356 = v_u_1.Encounter.Dungeon(p334.wave)
	end
	local v359 = (p334.wave % 5 == 0 or (p334.mode == "raid" or (p334.mode == "rush" or (p334.mode == "element" or (p334.mode == "world" or p334.mode == "dummy"))))) and true or p334.mode == "guild"
	local v360, v361
	if p334.mode == "story" then
		v360, v359, v361 = v_u_1.StoryLineup(p334.stage, p334.wave)
	else
		v360 = nil
		v361 = nil
	end
	p334.waveBoss = v359
	for v362, v363 in pairs(p334.artChains or {}) do
		if v363.ready and v363.ready > p334.time then
			continue
		end
		p334.artChains[v362] = nil
	end
	if p334.mode == "rush" then
		v_u_8.Spawn(p334)
		return
	else
		if v_u_1.Winter then
			for _, v364 in ipairs(p334.units) do
				if v364.wSecret ~= 4 then
					continue
				end
				p334.wBellCheck = true
			end
		end
		if p334.mode == "raid" then
			v_u_10.Spawn(p334)
			return
		elseif p334.mode == "duel" then
			p334:Event("wave", nil, nil, p334.wave)
			return
		elseif p334.mode == "arena" then
			local v365 = table.clone(v_u_1.ReleasedOrder or v_u_1.HeroOrder)
			local v366 = #v365
			for v367 = 1, math.min(4, v366) do
				local v368 = table.remove(v365, p334.rng:NextInteger(1, #v365))
				local v369 = v_u_15.MakeHunter({
					["heroes"] = nil,
					["gear"] = nil,
					["pets"] = nil,
					["petId"] = "",
					["heroes"] = {
						[v368] = {
							["level"] = 1,
							["grade"] = 0,
							["awake"] = false,
							["gear"] = nil,
							["crest"] = "",
							["bond"] = 1,
							["gear"] = {}
						}
					},
					["gear"] = {},
					["pets"] = {}
				}, v368, v367, nil, true)
				v369.arenaNPC = true
				v369.id = "A" .. v367
				v369.side = 2
				local v370 = p334.startPower * 0.22
				local v371 = math.floor(v370)
				v369.hp = math.max(1, v371)
				v369.maxHp = v369.hp
				v369.atk = p334.startPower * 0.015
				v369.pose = "idle"
				v369.busy = 0
				v369.nextAt = p334.time + 0.8 + v367 * 0.3
				local v372 = p334.units
				table.insert(v372, v369)
			end
			p334:Event("wave", nil, nil, p334.wave)
			return
		elseif p334.mode == "infinite" then
			if p334.secretStage == "fight" then
				local v373 = {
					["id"] = nil,
					["name"] = nil,
					["side"] = 2,
					["slot"] = 1,
					["boss"] = true,
					["art"] = "IronEclipse",
					["row"] = 0,
					["role"] = "fighter",
					["element"] = "fire",
					["crit"] = 0.06,
					["critMult"] = 1.5,
					["dr"] = 0.06,
					["dodge"] = 0,
					["ls"] = 0,
					["sp"] = 0,
					["en"] = 0,
					["interval"] = 1.65,
					["baseEnergy"] = 25,
					["shield"] = 0,
					["status"] = nil,
					["gear"] = nil,
					["duration"] = 0.9,
					["hits"] = nil,
					["special"] = "CALDERA BREAKER",
					["specialKind"] = "caldera",
					["specialDuration"] = 1.5,
					["id"] = "SECRET_" .. p334.wave,
					["name"] = v_u_1.SecretTrial.name,
					["status"] = {},
					["gear"] = {},
					["hits"] = {
						{ 0.42, 1.15 }
					}
				}
				local v374, v375 = v_u_1.SecretStats(p334.wave)
				v373.hp = v374
				v373.atk = v375
				v373.maxHp = v373.hp
				v373.energy = 25
				v373.pose = "idle"
				v373.poseAt = p334.time
				v373.busy = 0
				v373.nextAt = p334.time + 0.9
				local v376 = p334.units
				table.insert(v376, v373)
				p334:Event("secret_fight", v373, nil, p334.wave)
			else
				local v377 = v356 * v_u_1.Encounter.InfiniteScale
				local v378 = p334.upcoming
				if not v378 or v378.wave ~= p334.wave then
					v378 = v_u_332(p334.rng, p334.wave)
				end
				p334.upcoming = v_u_332(p334.rng, v_u_1.NextInfiniteWave({
					["waveReset"] = p334.resetAt
				}, p334.wave))
				for v379, v380 in ipairs(v378.lineup) do
					local v381 = v380[1]
					local v382 = v380[2]
					if v382 then
						v382 = not v_u_1.IsDivine(v380[1])
					end
					local v383
					if v359 then
						v383 = v379 == 1
					else
						v383 = v359
					end
					local v384 = v_u_1.Kit(v381, v382)
					local v385 = v_u_1.HeroStats({
						["heroes"] = nil,
						["gear"] = nil,
						["pets"] = nil,
						["petId"] = "",
						["heroes"] = {
							[v381] = {
								["level"] = 1,
								["grade"] = 0,
								["awake"] = nil,
								["gear"] = nil,
								["crest"] = "",
								["bond"] = 1,
								["awake"] = v382,
								["gear"] = {}
							}
						},
						["gear"] = {},
						["pets"] = {}
					}, v381, false, v_u_1.Rarity[v384.r].infiniteBase, true)
					local v386 = v_u_1.DeepCopy(v385)
					v386.id = "E" .. p334.wave .. "_" .. v379
					v386.side = 2
					v386.slot = v379
					v386.key = v381
					v386.awake = v382
					v386.name = (v383 and "BOSS / " or "") .. (v382 and v384.awakenName or v384.name)
					v386.art = v384.art
					v386.row = v384.row
					v386.role = v384.role
					v386.element = v384.element
					v386.element2 = v384.element2
					local v387 = v385.hp * 0.6 * v377 * (v383 and 5.635 or 1)
					v386.hp = math.floor(v387)
					if p334.wave >= v_u_1.Encounter.LateInfiniteWave then
						local v388 = v386.hp * v_u_1.Encounter.LateInfiniteHp
						v386.hp = math.round(v388)
					end
					v386.maxHp = v386.hp
					v386.atk = v385.atk * 0.32 * v377 * (v383 and 1.4300000000000002 or 1)
					v386.hits = v384.hits
					v386.lungeSpecial = v384.lungeSpecial
					v386.normalKind = v384.normalKind
					v386.specialDuration = v384.specialDuration
					v386.duration = v384.duration or 0.65
					v386.interval = v384.interval
					v386.energy = 0
					v386.shield = 0
					v386.status = {}
					v386.gear = {}
					v386.pose = "idle"
					v386.poseAt = p334.time
					v386.busy = 0
					v386.nextAt = p334.time + 0.8 + v379 * 0.3
					v386.boss = v383
					v386.special = v384.special
					v386.specialKind = v384.specialKind
					v386.specialScale = v383 and 0.67 or 1
					v386.baseEnergy = v383 and 16 or nil
					local v389 = p334.units
					table.insert(v389, v386)
					if v381 ~= "squire" then
						continue
					end
					p334:Status(v386, "shield", v386, 10, 0.15)
				end
				local v390 = false
				local v391 = false
				for _, v392 in ipairs(p334.units) do
					if v392.side ~= 2 then
						continue
					end
					v390 = v390 or v392.key == "reader"
					v391 = v391 or v392.key == "strategist"
				end
				for _, v393 in ipairs(p334.units) do
					if v393.side ~= 2 then
						continue
					end
					if v390 then
						local v394 = v393.dr + 0.08
						v393.dr = math.min(0.75, v394)
					end
					if not v391 then
						continue
					end
					v393.interval = v393.interval / 1.1
					v393.en = v393.en + 0.1
				end
				p334:Event("wave", nil, nil, p334.wave, {
					["boss"] = v359
				})
			end
		else
			if p334.mode == "dungeon" then
				v360 = v_u_1.DungeonLineup(p334.wave)
			end
			for v395 = 1, v360 and #v360 or (v359 and 1 or 3) do
				local v396 = v360 and v360[v395] - 1 or (v359 and p334.wave % 4 + 4 or (p334.wave + v395 - 2) % 4)
				if p334.mode == "raid" then
					v396 = (v_u_1.RaidBosses[p334.raidHero] or v_u_1.RaidBosses.shadow).enemy - 1
				elseif p334.mode == "world" then
					v396 = v_u_1.WorldEvent.IsVorakh(p334.worldEvent) and v_u_1.WorldEvent.VorakhIndex - 1 or 5
				elseif p334.mode == "guild" then
					v396 = (v_u_1.GuildTiers[p334.diff] or v_u_1.GuildTiers[1]).enemy - 1
				elseif p334.mode == "element" and v_u_1.ElementBosses[p334.element] then
					v396 = v_u_1.ElementBosses[p334.element] - 1
				end
				local v397 = v_u_1.Enemies[v396 + 1]
				local v398 = (v359 and 1500 or 330) * v356
				local v399 = (v359 and 35 or 18) * (v357 or v356)
				if p334.mode == "element" then
					local v400 = v_u_1.Encounter.Elements[p334.element]
					v398 = v400.hp
					v399 = v400.atk
				end
				if p334.mode == "world" then
					v398 = p334.worldHp or v_u_1.WorldEvent.Health(p334.worldEvent)
				elseif p334.mode == "dummy" then
					v398 = 10000000000
				elseif p334.mode == "guild" then
					v398 = p334.guildBossHp or (v_u_1.GuildTiers[p334.diff] or v_u_1.GuildTiers[1]).hp
				end
				local v401 = 0
				if p334.mode == "guild" then
					v399 = v399 * v_u_1.Encounter.SharedBossAttack
					v401 = v_u_1.Encounter.SharedBossDR
				elseif v359 and p334.mode == "story" then
					v398 = v398 * 1.12
					v399 = v399 * 1.08
				elseif p334.mode == "dungeon" then
					if v359 then
						v398 = v398 * 1.18
						v399 = v399 * 1.12
					end
					if p334.diff == 2 then
						local v402 = (p334.wave - 1) / 19
						local v403 = v398 * (2.05 + 0.5 * v402)
						v398 = math.round(v403)
						local v404 = v399 * (1.45 + 0.35 * v402)
						v399 = math.round(v404)
					end
					local v405 = v398 * v_u_1.Encounter.DungeonHpMultiplier
					v398 = math.round(v405)
					if p334.diff == 2 then
						local v406 = v398 * v_u_1.Encounter.DungeonHardHp
						v398 = math.round(v406)
					end
				end
				local v407 = {
					["id"] = nil,
					["side"] = 2,
					["slot"] = nil,
					["name"] = nil,
					["art"] = "Enemies",
					["row"] = nil,
					["element"] = nil,
					["hp"] = nil,
					["maxHp"] = nil,
					["atk"] = nil,
					["crit"] = 0.05,
					["critMult"] = 1.5,
					["dr"] = nil,
					["dodge"] = 0,
					["ls"] = 0,
					["sp"] = 0,
					["en"] = 0,
					["interval"] = nil,
					["energy"] = 0,
					["shield"] = 0,
					["status"] = nil,
					["gear"] = nil,
					["pose"] = "idle",
					["poseAt"] = nil,
					["busy"] = 0,
					["nextAt"] = nil,
					["boss"] = nil,
					["special"] = nil,
					["specialKind"] = "aoe",
					["id"] = "E" .. p334.wave .. "_" .. v395,
					["slot"] = v395,
					["name"] = v397.name,
					["row"] = v396,
					["element"] = p334.element or v397.element,
					["hp"] = v398,
					["maxHp"] = v398,
					["atk"] = v399,
					["dr"] = v401,
					["interval"] = v359 and 2.6 or 2.1,
					["status"] = {},
					["gear"] = {},
					["poseAt"] = p334.time,
					["nextAt"] = p334.time + 0.8 + v395 * 0.3,
					["boss"] = v359,
					["special"] = v397.special
				}
				if p334.mode == "world" and v359 then
					v407.worldStart = p334.worldEvent
					v407.maxHp = v_u_1.WorldEvent.Health(p334.worldEvent)
					if v_u_1.WorldEvent.IsVorakh(p334.worldEvent) then
						v407.modeUltimate = 55
						v407.hits = {
							{ 0.48, 1 }
						}
						v407.duration = 0.94
						v407.specialDuration = 2.04
						v407.energy = 50
						v407.baseEnergy = 25
					end
					local v408 = v407.maxHp
					v407.hp = math.clamp(v398, 0, v408)
					v_u_1.WorldEvent.UpdateBoss(v407)
				end
				if v359 and (p334.mode == "guild" or (p334.mode == "dungeon" or p334.mode == "element")) then
					v407.storyEffect = v397.effect
				end
				if v359 and (p334.mode == "guild" and p334.diff == 4) then
					require(script.Parent.GuildVarkuun).setup(v407, v_u_1.GuildTiers[4])
				end
				if v361 then
					v407.storyRole = v361[v395]
					v407.elite = v407.storyRole == "elite"
					v407.storyEffect = v397.effect
					if v407.elite then
						v407.energy = 55
						v407.baseEnergy = 25
						if v396 % 2 == 0 then
							p334:Status(v407, "haste", v407, 5, 0.2)
						else
							p334:Status(v407, "guard", v407, 5, 0.2)
						end
					elseif v359 then
						v407.energy = 50
						v407.baseEnergy = 25
					end
					if v397.worldChapter then
						v407.worldChapter = v397.worldChapter
						v407.worldSlot = v397.worldSlot
						if v407.worldChapter >= 19 then
							if v407.worldSlot == 2 or v407.worldSlot == 6 then
								v407.tint = "b7e4ff"
							elseif v407.worldSlot == 3 or v407.worldSlot == 7 then
								v407.tint = "b68ce8"
							end
						end
						local v409 = v398 * (v407.elite and 1.12 or 1)
						v407.maxHp = math.round(v409)
						v407.hp = v407.maxHp
						v407.atk = math.round(v399)
						if v359 then
							v407.energy = 75
							v407.specialDuration = v397.worldChapter >= 19 and 2.17 or 1.96
						else
							local v410 = v397.worldChapter >= 19
							v407.duration = v410 and 1.49 or 1.25
							v407.hits = {
								{ v410 and 0.85 or 0.868, 1 }
							}
							v407.nextAt = p334.time + 0.42 + v395 * 0.47
							v407.specialDuration = v410 and 2.06 or 1.68
							v407.energy = v407.elite and 75 or 50
							v407.special = v397.ultimate or v_u_7.PatrolUlt[v407.worldChapter]
						end
					end
				end
				local v411 = p334.units
				table.insert(v411, v407)
			end
			p334:Event("wave", nil, nil, p334.wave, {
				["boss"] = v359
			})
			return
		end
	end
end
function v_u_15.ApplyTeamOpenings(p412) -- name: ApplyTeamOpenings
	-- upvalues: (copy) v_u_1, (copy) v_u_12, (copy) v_u_11
	local v413 = {
		{},
		{}
	}
	for _, v414 in ipairs(p412.units) do
		local v415 = v414.teamUp
		local v416
		if v415 then
			v416 = v_u_1.TeamUps.ById[v415]
		else
			v416 = v415
		end
		if not v416 or (not v416.opening or (v414.summoned or (v414.hp <= 0 or v413[v414.side][v415]))) then
			continue
		end
		v413[v414.side][v415] = true
		local v417 = v416.opening
		for _, v418 in ipairs(p412:Living(3 - v414.side)) do
			p412:Status(v418, v417.status, v414, v417.duration, v417.value)
		end
	end
	v_u_12.Bind(p412, v_u_1)
	v_u_11.Bind(p412)
	require(script.Parent.NYLastHour.Catalog).bind(p412, v_u_1)
end
function v_u_15.SetCrest(p_u_419, p_u_420, p_u_421) -- name: SetCrest
	-- upvalues: (copy) v_u_1
	if p_u_419.done or (not p_u_419.crestBase or (p_u_419.raidShared or not v_u_1.CrestById[p_u_421])) then
		return false
	end
	if not table.find(p_u_419.team, p_u_420) then
		return false
	end
	local v_u_422 = v_u_1.TeamUps.Resolve(p_u_419.team, p_u_419.comboIds)
	local function v431(p423) -- name: apply
		-- upvalues: (copy) p_u_421, (copy) p_u_419, (copy) p_u_420, (ref) v_u_1, (copy) v_u_422
		if p423 and (p423.loadout and p423.loadout.crest ~= p_u_421) then
			local v424 = p_u_419.crestBase
			v424.heroes[p_u_420] = table.clone(p423.loadout)
			local v425 = v_u_1.HeroStats(v424, p_u_420, v_u_422[p_u_420] or false)
			v424.heroes[p_u_420].crest = p_u_421
			local v426 = v_u_1.HeroStats(v424, p_u_420, v_u_422[p_u_420] or false)
			v424.heroes[p_u_420] = nil
			local v427 = p423.hp / p423.maxHp
			local v428 = math.clamp(v427, 0, 1)
			p423.maxHp = p423.maxHp * v426.hp / v425.hp
			p423.hp = v428 * p423.maxHp
			p423.atk = p423.atk * v426.atk / v425.atk
			p423.interval = p423.interval * v426.interval / v425.interval
			for _, v429 in ipairs({
				"crit",
				"spd",
				"sp",
				"ls",
				"dodge",
				"power"
			}) do
				p423[v429] = v426[v429]
			end
			p423.en = v426.en + (table.find(p_u_419.team, "strategist") and v_u_1.Aura("strategist") or 0)
			local v430 = v426.dr + (table.find(p_u_419.team, "reader") and v_u_1.Aura("reader") or 0) + (p423.arbiterBuff and v_u_1.Aura("arbiter") or 0)
			p423.dr = math.min(0.75, v430)
			p423.loadout.crest = p_u_421
		end
	end
	for _, v432 in ipairs(p_u_419.units) do
		if v432.side ~= 1 or (v432.summoned or v432.key ~= p_u_420) then
			continue
		end
		v431(v432)
	end
	local v433 = p_u_419.awakeForms
	if v433 then
		v433 = p_u_419.awakeForms[p_u_420]
	end
	v431(v433)
	return true
end
function v_u_15.QueueAwakening(p434, p435) -- name: QueueAwakening
	if p434.mode == "infinite" and (not p434.done and (p434.awakeForms and p434.awakeForms[p435])) then
		p434.pendingAwake = p434.pendingAwake or {}
		p434.pendingAwake[p435] = true
	end
end
function v_u_15.SpawnWave(p436, p437) -- name: SpawnWave
	-- upvalues: (copy) v_u_7
	if p436.mode == "guild" then
		p436.guildVolley = nil
	end
	if p437 then
		p436:RefreshFormation(p437)
	end
	if p436.pendingAwake then
		for v438, v439 in ipairs(p436.units) do
			local v440 = v439.side == 1 and (not v439.summoned and p436.pendingAwake[v439.key])
			if v440 then
				v440 = p436.awakeForms[v439.key]
			end
			if not v440 then
				continue
			end
			local v441 = v439.hp / v439.maxHp
			v440.hp = math.clamp(v441, 0, 1) * v440.maxHp
			for _, v442 in ipairs({
				"energy",
				"dealt",
				"taken",
				"healed",
				"peak",
				"undyingUsed",
				"revived",
				"usedRevive",
				"manual",
				"renewalCount"
			}) do
				v440[v442] = v439[v442]
			end
			p436.units[v438] = v440
			p436.awakeForms[v439.key] = nil
		end
		p436.pendingAwake = nil
	end
	p436:DeployWave()
	for _, v443 in ipairs(p436.units) do
		v_u_7.Bind(p436, v443)
	end
	if p436.mode ~= "duel" then
		p436:ApplyTeamOpenings()
	end
end
function v_u_15.MakeHunter(p444, p445, p446, p447, p448) -- name: MakeHunter
	-- upvalues: (copy) v_u_1
	local v449 = p444.heroes[p445]
	if v_u_1.IsDivine(p445) then
		v449 = table.clone(v449)
		v449.awake = false
		v449.level = 80
		v449.xp = 0
	end
	local v450 = v_u_1.Kit(p445, v449.awake)
	local v451 = v_u_1.HeroStats(p444, p445, p447 or false, nil, p448)
	local v452 = v_u_1.DeepCopy(v451)
	if not p448 then
		v452.ud1Passive = v_u_1.Heroes[p445].ud1Passive
		local v453 = v450.ud1Kit or v450.combatKit
		if v453 then
			v452.ud1Kit = v453
			v452.aoe = v453.group
			v452.upd2Passive = v450.upd2Passive
			v452.ud1WaterBase = v452.ud1Passive == 2
		end
	end
	v452.look = v_u_1.HunterLook(p444, p445)
	if p445 == "sage" and not p448 then
		v452.renewalKick = v450.renewalKick
		v452.renewalBoss = v450.renewalBoss
	end
	v452.teamUp = p447 and p447.id or nil
	v452.id = "H" .. p446
	v452.side = 1
	v452.slot = p446
	v452.key = p445
	v452.role = v450.role
	v452.name = v449.awake and v450.awakenName or v450.name
	v452.awake = v449.awake
	v452.maxHp = v451.hp
	v452.energy = 0
	v452.element = v450.element
	v452.element2 = v450.element2
	v452.art = v450.art
	v452.row = v450.row
	v452.hits = v450.hits
	v452.lungeSpecial = v450.lungeSpecial
	v452.normalKind = v450.normalKind
	v452.specialDuration = v450.specialDuration
	v452.duration = v450.duration
	v452.special = v450.special
	v452.specialKind = v450.specialKind
	v452.shield = 0
	v452.status = {}
	v452.gear = {}
	v452.poseAt = 0
	for _, v454 in ipairs(v449.gear) do
		local v455 = p444.gear[v454]
		if not v455 then
			continue
		end
		local v456 = v_u_1.DeepCopy(v455)
		v456.uid = v454
		local v457 = v452.gear
		table.insert(v457, v456)
		local v458 = v_u_1.GearById[v455.def]
		if v458.winter then
			if v458.winter > 2 then
				v452.wSecret = v458.winter
			else
				v452.wGear = v458.winter
			end
		end
		if v458.pv ~= "undying" then
			continue
		end
		local v459 = v_u_1.GearEffects[v458.r]
		v452.undyingGear = true
		local v460 = v452.gearRevive or 0
		local v461 = v459.revive / 100
		v452.gearRevive = math.max(v460, v461)
		local v462 = v452.gearImmunity or 0
		local v463 = v459.immune
		v452.gearImmunity = math.max(v462, v463)
	end
	v452.loadout = {
		["level"] = v449.level,
		["grade"] = v449.grade,
		["awake"] = v449.awake,
		["crest"] = v449.crest,
		["bond"] = v449.bond,
		["gear"] = v_u_1.DeepCopy(v449.gear)
	}
	return v452
end
local function v_u_487(p464, p465) -- name: buildAllies
	-- upvalues: (copy) v_u_1, (copy) v_u_15
	p464.activePreset = p465.teamSlot
	local v466 = v_u_1.ComboPick(p465, p465.teamSlot, p464.team)
	if v466 then
		v466 = table.clone(v466)
	end
	p464.comboIds = v466
	local v467 = v_u_1.TeamUps.Resolve(p464.team, p464.comboIds)
	if p464.mode == "infinite" or p464.mode == "dummy" then
		local v468 = {
			["heroes"] = {},
			["gear"] = {},
			["petId"] = p465.petId,
			["pets"] = {},
			["petSkins"] = v_u_1.DeepCopy(p465.petSkins or {})
		}
		local v469 = p465.food
		if v469 then
			v469 = v_u_1.DeepCopy(p465.food)
		end
		v468.food = v469
		v468.now = p465.now
		local v470 = p465.pets[p465.petId]
		if v470 then
			v468.pets[p465.petId] = v_u_1.DeepCopy(v470)
		end
		for _, v471 in ipairs(p464.team) do
			for _, v472 in ipairs(p465.heroes[v471].gear) do
				if not p465.gear[v472] then
					continue
				end
				v468.gear[v472] = v_u_1.DeepCopy(p465.gear[v472])
			end
		end
		p464.crestBase = v468
	end
	local _, v473 = v_u_1.Formation(p465, p465.teamSlot)
	for v474, v475 in ipairs(p464.team) do
		local v476 = v_u_15.MakeHunter(p465, v475, v474, v467[v475])
		v476.slot = v473[v475] or v474
		local v477 = p464.units
		table.insert(v477, v476)
	end
	local v478 = table.find(p464.team, "reader")
	local v479 = table.find(p464.team, "strategist")
	if p464.mode == "infinite" then
		p464.awakeForms = {}
		for v480, v481 in ipairs(p464.team) do
			if p465.heroes[v481].awake or v_u_1.IsDivine(v481) then
				continue
			end
			local v482 = table.clone(p465)
			v482.heroes = table.clone(p465.heroes)
			v482.heroes[v481] = table.clone(v482.heroes[v481])
			v482.heroes[v481].awake = true
			local v483 = v_u_15.MakeHunter(v482, v481, v480, v467[v481])
			v483.slot = v473[v481] or v480
			if v478 then
				local v484 = v483.dr + v_u_1.Aura("reader")
				v483.dr = math.min(0.75, v484)
			end
			if v479 then
				v483.interval = v483.interval / (1 + v_u_1.Aura("strategist"))
				v483.en = v483.en + v_u_1.Aura("strategist")
			end
			p464.awakeForms[v481] = v483
		end
	end
	for _, v485 in ipairs(p464.units) do
		if v478 then
			local v486 = v485.dr + v_u_1.Aura("reader")
			v485.dr = math.min(0.75, v486)
		end
		if not v479 then
			continue
		end
		v485.interval = v485.interval / (1 + v_u_1.Aura("strategist"))
		v485.en = v485.en + v_u_1.Aura("strategist")
	end
end
function v_u_15.FormationChanged(p488, p489) -- name: FormationChanged
	-- upvalues: (copy) v_u_1
	if p488.mode ~= "infinite" or (p488.done or (p488.raidShared or not p489)) then
		return false
	end
	local v490 = p489.teams[p489.teamSlot]
	if p488.activePreset ~= p489.teamSlot or #v490 ~= #p488.team then
		return true
	end
	local v491 = v_u_1.ComboPick(p489, p489.teamSlot, v490)
	local v492 = p488.comboIds
	local v493
	if v491 then
		v493 = v491[1]
	else
		v493 = v491
	end
	local v494
	if v492 then
		v494 = v492[1]
	else
		v494 = v492
	end
	if v493 == v494 then
		if v491 then
			v491 = v491[2]
		end
		if v492 then
			v492 = v492[2]
		end
		if v491 == v492 then
			local _, v495 = v_u_1.Formation(p489, p489.teamSlot)
			for v496, v497 in ipairs(v490) do
				if v497 == p488.team[v496] and p488.units[v496].slot == v495[v497] then
					continue
				end
				return true
			end
			return false
		end
	end
	return true
end
local function v_u_508(p498, p499) -- name: gearChanged
	-- upvalues: (copy) v_u_1
	for v500, v501 in ipairs(p498.team) do
		local v502 = p499.heroes[v501]
		local v503 = p498.units[v500].loadout
		if not (v502 and v503) then
			return true
		end
		for v504 = 1, 2 do
			local v505 = v502.gear[v504] or ""
			if v505 ~= (v503.gear[v504] or "") then
				return true
			end
			if v505 == "" then
				continue
			end
			local v506 = p499.gear[v505]
			local v507 = v_u_1.CombatGear(p498.units[v500], v504)
			if v506 and (v507 and (v506.def == v507.def and (v506.level == v507.level and v506.q == v507.q))) then
				continue
			end
			return true
		end
	end
	return false
end
local function v_u_517(p509, p510) -- name: petChanged
	-- upvalues: (copy) v_u_1
	if p509.petId ~= p510.petId then
		return true
	end
	local v511 = p509.pets[p509.petId]
	local v512 = p510.pets[p510.petId]
	if not (v511 and v512) then
		return v511 ~= v512
	end
	if v511.def ~= v512.def or (v511.beast ~= v512.beast or (v511.value ~= v512.value or (v511.stars ~= v512.stars or (v511.shiny ~= v512.shiny or v511.hideShine ~= v512.hideShine)))) then
		return true
	end
	local v513, v514 = v_u_1.PetSkins.Equipped(p510, v512.def)
	local v515, v516 = v_u_1.PetSkins.Equipped(p509, v511.def)
	return v513 ~= v515 and true or v514 ~= v516
end
local function v_u_529(p518, p519) -- name: bindPet
	-- upvalues: (copy) v_u_1
	local v520 = p519.pets[p519.petId]
	local v521 = v_u_1.PetDef(v520)
	local v522
	if v521 then
		v522 = v520.def or nil
	else
		v522 = nil
	end
	p518.pet = v522
	p518.petSkin = nil
	p518.petShine = nil
	if v521 then
		local v523, v524 = v_u_1.PetSkins.Equipped(p519, v520.def)
		local v525
		if v523 and not v524 then
			v525 = v523.id or nil
		else
			v525 = nil
		end
		p518.petSkin = v525
		local v526
		if v520.shiny then
			v526 = not v520.hideShine or nil
		else
			v526 = nil
		end
		p518.petShine = v526
	end
	if v521 and v521.rift then
		if not p518.spirit or p518.spirit.i ~= v521.rift then
			p518.spirit = {
				["i"] = nil,
				["casts"] = 0,
				["marks"] = nil,
				["wards"] = nil,
				["prism"] = nil,
				["nextAt"] = nil,
				["i"] = v521.rift,
				["marks"] = {},
				["wards"] = {},
				["prism"] = {},
				["nextAt"] = p518.petAt
			}
		end
	else
		p518.spirit = nil
	end
	local v527 = p518.petSource
	if v527 and (v521 and v527.name == v521.name) then
		v527.shiny = v520.shiny or nil
		return
	else
		if v527 and v527.def == "eclipse_wyrm" then
			p518.wyrmCarry = v527.wyrmCasts
		end
		if v527 and (v527.dealt > 0 or v527.healed > 0) then
			p518.petHistory = p518.petHistory or {}
			p518.petHistory[v527.name] = v527
		end
		p518.petSource = nil
		if v521 then
			local v528 = p518.petHistory
			if v528 then
				v528 = p518.petHistory[v521.name]
			end
			if v528 then
				p518.petHistory[v521.name] = nil
			end
			p518.petSource = v528 or {
				["id"] = "PET",
				["def"] = nil,
				["beast"] = nil,
				["name"] = nil,
				["side"] = 1,
				["hp"] = 1,
				["maxHp"] = 1,
				["atk"] = 0,
				["status"] = nil,
				["dealt"] = 0,
				["taken"] = 0,
				["healed"] = 0,
				["peak"] = 0,
				["def"] = v520.def,
				["beast"] = v520.beast,
				["name"] = v521.name,
				["status"] = {}
			}
			p518.petSource.shiny = v520.shiny or nil
			if v520.def == "eclipse_wyrm" then
				p518.petSource.wyrmCasts = p518.wyrmCarry or 0
				p518.wyrmCarry = nil
			end
		end
	end
end
local function v_u_539(p530, p531, p532) -- name: formationLock
	local v533 = false
	for _, v534 in ipairs(p530.units) do
		if v534.side ~= 1 or (v534.summoned or p531[v534.slot] == v534.key) then
			continue
		end
		if p532 and p532[v534.slot] == p531[v534.slot] then
			local v535 = v534.key
			local v536 = p531[1] == v535 and 1 or (p531[2] == v535 and 2 or (p531[3] == v535 and 3 or (p531[4] == v535 and 4 or nil)))
			local v537 = v534.key
			if v536 == (p532[1] == v537 and 1 or (p532[2] == v537 and 2 or (p532[3] == v537 and 3 or (p532[4] == v537 and 4 or nil)))) then
				continue
			end
			local v538 = v534.key
			if p531[1] ~= v538 and (p531[2] ~= v538 and (p531[3] ~= v538 and p531[4] ~= v538)) then
				continue
			end
		end
		if v534.hp <= 0 then
			return 2
		end
		if v534.hp * 4 > v534.maxHp then
			continue
		end
		v533 = true
	end
	if v533 then
		return 1
	end
end
function v_u_15.FormationEditError(p540, p541, p542) -- name: FormationEditError
	-- upvalues: (copy) v_u_1, (copy) v_u_539
	if p540.mode == "infinite" and not (p540.done or p540.raidShared) then
		local v543 = v_u_539(p540, v_u_1.Formation(p542, p542.teamSlot), p541.teamSlot == p542.teamSlot and v_u_1.Formation(p541, p541.teamSlot) or nil)
		if v543 == 2 then
			return "INFINITE / FALLEN HUNTER LOCKED UNTIL RUN ENDS"
		end
		if v543 then
			return "INFINITE / HEAL ABOVE 25% HP TO CHANGE THIS SLOT"
		end
	end
end
local function v_u_553(p544, p545) -- name: heldView
	-- upvalues: (copy) v_u_1
	local v546 = v_u_1.Formation(p545, p545.teamSlot)
	local v547 = {}
	for _, v548 in ipairs(p544.units) do
		if v548.side ~= 1 or v548.summoned then
			continue
		end
		v547[v548.slot] = v548.key
		if v548.hp * 4 > v548.maxHp then
			continue
		end
		v546[v548.slot] = v548.key
	end
	for _ = 1, 4 do
		local v549 = false
		for v550 = 1, 4 do
			if not v547[v550] or v546[v550] ~= v547[v550] then
				continue
			end
			for v551 = 1, 4 do
				if v551 == v550 or v546[v551] ~= v547[v550] then
					continue
				end
				v546[v551] = v547[v551]
				v549 = true
			end
		end
		if v549 then
			break
		end
	end
	local v552 = table.clone(p545)
	v552.teams = table.clone(p545.teams)
	v552.teamPositions = table.clone(p545.teamPositions or {})
	v_u_1.SetFormation(v552, p545.teamSlot, v546)
	return v552
end
function v_u_15.RefreshFormation(p554, p555) -- name: RefreshFormation
	-- upvalues: (copy) v_u_1, (copy) v_u_539, (copy) v_u_553, (copy) v_u_517, (copy) v_u_508, (copy) v_u_487, (copy) v_u_529
	if p554.mode ~= "infinite" or (p554.done or (p554.raidShared or not p555)) then
		return false
	end
	local v556 = p554:FormationChanged(p555)
	local v557
	if v556 then
		v557 = v_u_1.Formation(p555, p555.teamSlot)
	else
		v557 = v556
	end
	local v558
	if v557 then
		v558 = v_u_539(p554, v557) or nil
	else
		v558 = nil
	end
	p554.swapHeld = v558
	if p554.swapHeld then
		p555 = v_u_553(p554, p555)
		v556 = p554:FormationChanged(p555)
	end
	local v559 = v_u_517(p554.crestBase, p555)
	if not (v556 or (v559 or v_u_508(p554, p555))) then
		return false
	end
	if not v_u_1.ValidateTeam(p555, "infinite") then
		return false
	end
	local v560 = p554.vacated or {}
	local v561 = p554.reserve or {}
	local v562 = {}
	local v563 = {}
	for _, v564 in ipairs(p554.units) do
		if v564.side ~= 1 or v564.summoned then
			continue
		end
		v562[v564.key] = v564
		local v565 = v564.key
		local v566 = {
			["renewalCount"] = v564.renewalCount
		}
		local v567 = v564.hp / v564.maxHp
		v566.fraction = math.clamp(v567, 0, 1)
		v566.revived = v564.revived
		v566.usedRevive = v564.usedRevive
		v566.undyingUsed = v564.undyingUsed
		v566.dealt = v564.dealt
		v566.taken = v564.taken
		v566.healed = v564.healed
		v566.peak = v564.peak
		v561[v565] = v566
	end
	local v568 = {
		["team"] = nil,
		["units"] = nil,
		["mode"] = "infinite",
		["team"] = table.clone(p555.teams[p555.teamSlot]),
		["units"] = {}
	}
	local v569 = table.clone(p555)
	if not v556 then
		v569.heroes = table.clone(p555.heroes)
		for v570, v571 in pairs(v562) do
			if not (v571.loadout and p555.heroes[v570]) then
				continue
			end
			local v572 = table.clone(v571.loadout)
			v572.gear = p555.heroes[v570].gear
			if p554.pendingAwake and p554.pendingAwake[v570] then
				v572.awake = true
			end
			v569.heroes[v570] = v572
		end
		v569.now = p554.crestBase.now
	end
	v569.food = p554.crestBase.food
	v_u_487(v568, v569)
	for _, v573 in ipairs(v568.units) do
		if not v562[v573.key] then
			continue
		end
		v563[v573.key] = true
	end
	for _, v574 in ipairs(p554.units) do
		if v574.side ~= 1 or (v574.summoned or v563[v574.key]) then
			continue
		end
		local v575 = {
			["slot"] = v574.slot,
			["fraction"] = v561[v574.key].fraction
		}
		table.insert(v560, v575)
	end
	local v576 = {}
	for _, v577 in ipairs(v568.units) do
		if v562[v577.key] then
			continue
		end
		for v578 = #v560, 1, -1 do
			if v560[v578].slot ~= v577.slot then
				continue
			end
			v576[v577.slot] = table.remove(v560, v578).fraction
		end
	end
	for _, v579 in ipairs(v568.units) do
		local v580 = v562[v579.key]
		local v581 = v561[v579.key]
		local v582 = v580 and v581.fraction
		if not v582 then
			local v583 = v579.slot
			local v584
			if v576[v583] == nil then
				local v585 = table.remove(v560)
				v584 = v585 and v585.fraction or 1
			else
				v584 = v576[v583]
			end
			local v586 = v581 and (v581.fraction or 1) or 1
			v582 = math.min(v584, v586)
		end
		local v587
		if v582 == 0 then
			v587 = 0
		else
			local v588 = v579.maxHp * v582
			v587 = math.max(1, v588)
		end
		v579.hp = v587
		if v580 then
			v579.energy = v580.energy
			v579.manual = v580.manual
		end
		if not v581 then
			continue
		end
		for _, v589 in ipairs({
			"revived",
			"usedRevive",
			"undyingUsed",
			"dealt",
			"taken",
			"healed",
			"peak",
			"renewalCount"
		}) do
			v579[v589] = v581[v589]
		end
	end
	p554.reserve = v561
	p554.vacated = v560
	p554.comboIds = v568.comboIds
	p554.activePreset = v568.activePreset
	p554.units = v568.units
	p554.team = v568.team
	p554.crestBase = v568.crestBase
	p554.awakeForms = v568.awakeForms
	p554.pendingAwake = nil
	if v559 then
		v_u_529(p554, v569)
	end
	p554.startPower = v_u_1.TeamPower(v569)
	return true
end
function v_u_15.RememberInfinite(p590, p591) -- name: RememberInfinite
	-- upvalues: (copy) v_u_124, (copy) v_u_1
	if p591 and (p591.mode == "infinite" and not (p591.raidShared or p591.tutorialDrill)) then
		if p591.done then
			if p591.rewarded then
				p590.infiniteRun = nil
			end
		else
			local v592 = {}
			for _, v593 in ipairs(p591.units) do
				if v593.side ~= 1 or v593.summoned then
					continue
				end
				local v594 = {
					["key"] = v593.key,
					["slot"] = v593.slot
				}
				local v595 = v593.hp / v593.maxHp
				v594.fraction = math.clamp(v595, 0, 1)
				v594.revived = v593.revived
				v594.usedRevive = v593.usedRevive
				v594.undyingUsed = v593.undyingUsed
				v594.renewalCount = v593.renewalCount
				table.insert(v592, v594)
			end
			p590.infiniteRun = {
				["wave"] = p590.wave,
				["rows"] = v592,
				["gearTimers"] = v_u_124.checkpoint(p591, p590),
				["spent"] = table.clone(p591.spentRevives or {}),
				["reserve"] = v_u_1.DeepCopy(p591.reserve or {}),
				["vacated"] = v_u_1.DeepCopy(p591.vacated or {})
			}
		end
	else
		return
	end
end
local function v_u_606(p596, p597, p598) -- name: resumeInfinite
	-- upvalues: (copy) v_u_1, (copy) v_u_124
	if type(p598) == "table" and p598.wave == p596.wave then
		local v599 = p598.rows
		if type(v599) == "table" then
			local v600 = v_u_1.DeepCopy(p598.vacated or {})
			local v601 = {}
			for _, v602 in ipairs(p598.rows) do
				if p597.heroes[v602.key] and (v_u_1.IsHeroEnabled(v602.key) and not v_u_1.Expeditions.Away(p597, v602.key)) then
					local v603 = table.clone(v602)
					v603.side = 1
					v603.hp = v602.fraction
					v603.maxHp = 1
					v603.energy = 0
					table.insert(v601, v603)
				else
					local v604 = {
						["slot"] = v602.slot,
						["fraction"] = v602.fraction
					}
					table.insert(v600, v604)
				end
			end
			p596.spentRevives = table.clone(p598.spent or {})
			v_u_124.resume(p596, p597, p598, v_u_1)
			p596.reserve = v_u_1.DeepCopy(p598.reserve or {})
			p596.vacated = v600
			local v605 = p596.units
			p596.units = v601
			p596.activePreset = 0
			if not p596:RefreshFormation(p597) then
				p596.units = v605
				p596.activePreset = p597.teamSlot
			end
			return
		end
	end
end
function v_u_15.new(p607, p608, p609, p610) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_15, (copy) v_u_487, (copy) v_u_606, (copy) v_u_529
	if p608.mode == "dungeon" then
		local v611 = v_u_1.DungeonTiers[p608.diff or 1]
		assert(v611, "INVALID DUNGEON DIFFICULTY")
	end
	if not p610 then
		p607 = v_u_1.BossView(p607, p608.mode, v_u_1.BossTarget(p608))
	end
	local v612 = {
		["id"] = nil,
		["mode"] = nil,
		["wave"] = 1,
		["diff"] = nil,
		["stage"] = nil,
		["element"] = nil,
		["raidHero"] = nil,
		["guildBossHp"] = nil,
		["guildDay"] = nil,
		["team"] = nil,
		["units"] = nil,
		["events"] = nil,
		["seq"] = 0,
		["time"] = 0,
		["queue"] = nil,
		["totalDamage"] = 0,
		["counts"] = nil,
		["rng"] = nil,
		["auto"] = nil,
		["speed"] = nil,
		["paused"] = false,
		["done"] = false,
		["startPower"] = nil,
		["id"] = p609:NextInteger(1, 1073741823),
		["mode"] = p608.mode or "infinite",
		["diff"] = p608.diff or 1,
		["stage"] = p608.stage or 1,
		["element"] = p608.element,
		["raidHero"] = p608.raidHero or "shadow",
		["guildBossHp"] = p608.guildBossHp,
		["guildDay"] = p608.guildDay,
		["team"] = v_u_1.DeepCopy(p607.teams[p607.teamSlot]),
		["units"] = {},
		["events"] = {},
		["queue"] = {},
		["counts"] = {
			["kills"] = 0,
			["specials"] = 0
		},
		["rng"] = p609,
		["auto"] = p607.settings.auto
	}
	local v613 = p607.settings.speed
	local v614 = v_u_1.MaxSpeed
	v612.speed = math.min(v613, v614(p607))
	v612.startPower = v_u_1.TeamPower(p607)
	local v615 = v_u_15
	local v616 = setmetatable(v612, v615)
	local v617 = {}
	for _, v618 in ipairs(v616.team) do
		if not (v_u_1.IsHeroEnabled(v618) and p607.heroes[v618]) then
			continue
		end
		table.insert(v617, v618)
	end
	v616.team = v617
	v616.maxWaves = (v_u_1.ModeById[v616.mode] or v_u_1.Modes[1]).waves
	v616.secretReadyAt = p607.secretReadyAt or 0
	v616.secretAuto = p607.settings.secretAuto
	v616.secretSkip = p607.settings.secretSkip
	v616.rushRules = v_u_1.Rush.Validate(p608.rushRules)
	v616.rushAuto = p607.settings.rushAuto ~= false
	v616.rushPile = 0
	v616.resetAt = p607.settings.waveReset or 0
	if v616.mode == "dummy" then
		v616.element = v_u_1.DummyElement(p608.element) or "neutral"
		v616.timeLimit = table.find(v_u_1.DummyTimes, p608.duration) and (p608.duration or 60) or 60
	elseif v616.mode == "world" or v616.mode == "guild" then
		v616.timeLimit = 60
	end
	if v616.mode == "infinite" then
		local v619 = p607.wave
		v616.wave = math.max(1, v619)
	end
	if v616.mode == "world" then
		v616.worldEvent = p608.worldEvent
		v616.worldHp = p608.worldHp
	end
	v_u_487(v616, p607)
	if v616.mode == "infinite" and not p610 then
		v_u_606(v616, p607, p607.infiniteRun)
	end
	v616.petAt = 8
	v_u_529(v616, p607)
	if v616.mode == "raid" then
		for _, v620 in ipairs(v616.units) do
			v620.baseEnergy = v620.raidEnergy or 15
			v620.specialScale = 0.75
		end
	end
	v616:SpawnWave()
	return v616
end
function v_u_15.Cooperative(p621, p622, p623, p624, p625, p626, p627) -- name: Cooperative
	-- upvalues: (copy) v_u_1, (copy) v_u_15
	local v628 = v_u_1.DeepCopy(p623[p621[1].id])
	v628.teams[v628.teamSlot] = {}
	v628.pets = p626 and ({
		["raidpet"] = p626
	} or {}) or {}
	v628.petId = p626 and "raidpet" or ""
	v628.petSkins = p627
	local v629 = v_u_15.new(v628, p624, p625, true)
	v629.units = {}
	v629.team = {}
	v629.events = {}
	v629.seq = 0
	v629.raidShared = true
	v629.auto = true
	local v630 = p623[p621[1].id].settings.speed
	local v631 = v_u_1.Raid.MaxSpeed
	v629.speed = math.min(v630, v631(p621))
	v629.startPower = 0
	for _, v632 in ipairs(p622) do
		local v633 = v629.team
		local v634 = v632.key
		table.insert(v633, v634)
	end
	local v635 = v_u_1.TeamUps.Resolve(v629.team)
	for v636, v637 in ipairs(p622) do
		local v638 = v_u_1.DeepCopy(p623[v637.ownerId])
		v638.pets = p626 and ({
			["raidpet"] = p626
		} or {}) or {}
		v638.petId = p626 and "raidpet" or ""
		v638.petSkins = p627
		local v639 = v_u_15.MakeHunter(v638, v637.key, v636, v635[v637.key])
		v639.ownerId = v637.ownerId
		v639.ownerName = v637.ownerName
		v639.ownerAuto = v638.settings.auto
		if v629.mode == "raid" then
			v639.baseEnergy = v639.raidEnergy or 15
			v639.specialScale = 0.75
		end
		v629.startPower = v629.startPower + v639.power
		local v640 = v629.units
		table.insert(v640, v639)
	end
	local v641 = table.find(v629.team, "reader")
	local v642 = table.find(v629.team, "strategist")
	for _, v643 in ipairs(v629.units) do
		if v641 then
			local v644 = v643.dr + v_u_1.Aura("reader")
			v643.dr = math.min(0.75, v644)
		end
		if not v642 then
			continue
		end
		v643.interval = v643.interval / (1 + v_u_1.Aura("strategist"))
		v643.en = v643.en + v_u_1.Aura("strategist")
	end
	v629:SpawnWave()
	return v629
end
function v_u_15.Find(p645, p646) -- name: Find
	if p646 == "PET" then
		return p645.petSource
	end
	if p646 == "RIVALPET" then
		return p645.rivalPetSource
	end
	for _, v647 in ipairs(p645.units) do
		if v647.id ~= p646 then
			continue
		end
		return v647
	end
end
function v_u_15.Finish(p648, p649) -- name: Finish
	if not p648.done then
		p648.bossNuke = nil
		p648.guildVolley = nil
		p648.done = true
		p648.win = p649
		p648:Event("result", nil, nil, p649 and 1 or 0)
	end
end
function v_u_15.OfferSecret(p650, p651) -- name: OfferSecret
	-- upvalues: (copy) v_u_1
	if p650.mode ~= "infinite" or (p650.done or p650.secretStage) then
		return false
	end
	p650.transition = nil
	p650.secretStage = "offer"
	p650.choice = "secret"
	p650.choiceLeft = v_u_1.SecretTrial.decisionTime
	if p650.secretSkip or p650.secretAuto then
		return p650:Choose(p650.secretSkip and "ignore" or "fight", p651)
	end
	p650:Event("choice", nil, nil, p650.wave)
	return true
end
function v_u_15.ResolveSecret(p652, p653, p654) -- name: ResolveSecret
	if p652.mode ~= "infinite" or (p652.choice ~= "secret" or (p652.secretStage ~= "offer" or (p652.id ~= p654.battleId or (p652.wave ~= p654.wave or p652.done)))) then
		return false
	end
	if not p652:Choose(p654.choice, p653) then
		return false
	end
	if p654.remember == true then
		p652.secretAuto = p654.choice == "fight"
		p652.secretSkip = not p652.secretAuto
		p653.settings.secretAuto = p652.secretAuto
		p653.settings.secretSkip = p652.secretSkip
		p653.revision = p653.revision + 1
	end
	return true
end
function v_u_15.ChooseBoon(p655, p656) -- name: ChooseBoon
	if p655.mode == "dungeon" and (p655.id == p656.battleId and p655.wave == p656.floor) then
		return p655:Choose(p656.choice)
	else
		return false
	end
end
function v_u_15.Choose(p657, p658, p659) -- name: Choose
	-- upvalues: (copy) v_u_1
	if not p657.choice then
		return false
	end
	if p657.choice == "secret" then
		if p658 ~= "fight" and p658 ~= "ignore" then
			return false
		end
		p657.choice = nil
		p657.choiceLeft = nil
		p657.secretStage = p658 == "fight" and "fight" or nil
		p657:SpawnWave(p659)
		return true
	end
	if p657.mode == "rush" and (p658 ~= "bank" and p658 ~= "continue") then
		return false
	end
	if p658 == "bank" and p657.mode == "rush" then
		p657.choice = nil
		p657:Finish(true)
		p657.banked = true
		return true
	end
	if p657.mode == "dungeon" then
		if p658 ~= "attack" and p658 ~= "health" then
			return false
		end
		local v660 = v_u_1.BoonRules
		p657.boons = p657.boons or {
			["attack"] = 0,
			["health"] = 0
		}
		local v661 = p657.boons
		v661[p658] = v661[p658] + 1
		for _, v662 in ipairs(p657:Living(1)) do
			if p658 == "attack" then
				v662.atk = v662.atk * (1 + v660.attack / 100)
			else
				v662.maxHp = v662.maxHp * (1 + v660.health / 100)
				p657:Heal(v662, v662.maxHp * v660.heal / 100, v662)
			end
		end
	elseif p657.mode ~= "rush" then
		return false
	end
	if p657.mode == "rush" then
		for _, v663 in ipairs(p657:Living(1)) do
			p657:Heal(v663, v663.maxHp * p657.rushRules.healBetween, v663)
		end
	end
	p657.choice = nil
	p657.choiceLeft = nil
	p657.boonLeft = nil
	p657.wave = p657.wave + 1
	p657:SpawnWave()
	return true
end
local function v_u_683(p664, p665, p666, p667) -- name: petSkill
	-- upvalues: (copy) v_u_1, (copy) v_u_9
	local v668 = p664:Living(p667)
	if p666 and v668[1] then
		p666.atk = v668[1].atk
		local v669 = p666.beast and v_u_1.BeastById[p665] or v_u_1.PetById[p665]
		if v669.winter then
			v_u_9.pet(p664, p666, v669.winter)
			return
		elseif v669.rift then
			if p667 == 2 and not p664.rivalSpirit then
				p664.rivalSpirit = {
					["i"] = nil,
					["casts"] = 0,
					["marks"] = nil,
					["wards"] = nil,
					["prism"] = nil,
					["i"] = v669.rift,
					["marks"] = {},
					["wards"] = {},
					["prism"] = {}
				}
			end
			require(script.Parent.UD1TrialPet).cast(p664, p667)
			return
		elseif v669.ability == "starfall" then
			local v670 = p664:Living(3 - p667)
			local v671 = 0
			for _, v672 in ipairs(v668) do
				if not v672.key or v672.summoned then
					continue
				end
				local v673 = v672.atk
				v671 = math.max(v671, v673)
			end
			if v671 > 0 and #v670 ~= 0 then
				p666.atk = v671
				local v674 = {}
				for _, v675 in ipairs(v670) do
					local v676 = { "starfall", v675.id, p666.id }
					table.insert(v674, v676)
				end
				p664:Event("pet_cast", p666, v670[1], 1, {
					["name"] = v669.abilityName,
					["pixels"] = v674,
					["windup"] = v_u_1.EclipseWyrm.windup
				})
				for _, v677 in ipairs(v670) do
					if v677.hp <= 0 or p664.done then
						continue
					end
					local v678 = v677.boss and v_u_1.EclipseWyrm.boss or v_u_1.EclipseWyrm.area
					p664:Schedule(p666, v677, v_u_1.EclipseWyrm.windup, v671 * v678, true, "wyrm_starfall", false)
				end
			end
		elseif v669.ability == "ward" then
			for _, v679 in ipairs(v668) do
				p664:Status(v679, "shield", p666, 5, 0.12)
			end
			return
		elseif v669.ability == "storm" then
			for _, v680 in ipairs(v668) do
				p664:Status(v680, "might", p666, 6, 0.18)
			end
			return
		elseif v669.ability == "burn" then
			for _, v681 in ipairs(p664:Living(3 - p667)) do
				p664:Status(v681, "burn", p666, 5, 0.12)
			end
		else
			for _, v682 in ipairs(v668) do
				if v669.ability == "heal" then
					p664:Heal(v682, v682.maxHp * 0.05, p666)
				elseif v669.ability == "haste" then
					p664:Status(v682, "haste", p666, 4, 0.2)
				else
					p664:Status(v682, "regen", p666, 5, 0.04)
				end
			end
		end
	else
		return
	end
end
function v_u_15.ResolveRescue(p684, p685, p686, p687) -- name: ResolveRescue
	-- upvalues: (copy) v_u_1, (copy) v_u_6
	if p684.done or (p684.rescueUsed or (not p684.rescueLeft or (p684.rescueLeft <= 0 or (p684.id ~= p686.battleId or (p684.wave ~= p686.wave or (os.clock() >= p684.rescueDeadline or p684.mode ~= "story" and p684.mode ~= "raid")))))) then
		return false
	end
	if p686.pass == true then
		if p684.raidShared then
			return false
		end
		p684.rescueLeft = nil
		p684.rescueDeadline = nil
		p684:Finish(false)
		return true
	end
	if p686.pass ~= false or not v_u_1.CanRescue(p685, p687) then
		return false
	end
	local v688 = {}
	for _, v689 in ipairs(p684.units) do
		if v689.side ~= 1 or (v689.summoned or not v689.key) then
			continue
		end
		table.insert(v688, v689)
	end
	if #v688 == 0 then
		return false
	end
	p684.rescueLeft = nil
	p684.rescueDeadline = nil
	p684.rescueUsed = true
	p684.queue = {}
	p684.paused = false
	if p684.mode == "story" and p684.stage > 65 then
		local v690 = p684:Find("E3_1")
		if v690 and (v690.worldChapter and v690.boss) then
			if p684.bossNuke then
				v_u_6.CancelNuke(p684, "REVIVE")
			elseif v690.chapterBeat then
				v690.pose = "idle"
				v690.poseAt = p684.time
				p684:Event("nuke_break", v690, nil, 0, {
					["reason"] = "REVIVE"
				})
			end
			v690.chapterBeat = nil
			v690.chapterStarted = nil
		end
	end
	local v691 = p687 / 86400
	p685.reviveDay = math.floor(v691)
	p685.revision = p685.revision + 1
	for _, v692 in ipairs(v688) do
		v692.hp = v692.maxHp
		v692.energy = 100
		v692.status = {}
		v692.shield = 0
		v692.shieldUntil = nil
		v692.shieldLayers = nil
		v692.patternTarget = nil
		v692.patternHits = nil
		v692.demonStacks = nil
		v692.ud1EvadeUntil = nil
		v692.ud1NineUntil = nil
		v692.ud1SixUntil = nil
		v692.ud1SixPower = nil
		v692.pose = "idle"
		v692.poseAt = p684.time
		v692.busy = p684.time
		v692.nextAt = p684.time + 0.3
		p684:Event("revive", v692, v692, v692.hp)
	end
	return true
end
local function v_u_700(p693, p694, p695) -- name: grantHitEnergy
	-- upvalues: (copy) v_u_1
	if p693.status.seal == nil and p693.status.despair == nil then
		local v696 = (p693.en or 0) + (p693.princessEnergy or 0)
		if p695 < (p693.teamEnergyUntil or 0) then
			v696 = v696 + p693.teamEnergy
		end
		local v697 = p693.energy
		local v698 = v_u_1.HitEnergy
		if p694 then
			v696 = p694:hitEnergy(p693, v696) or v696
		end
		local v699 = v697 + v698(p693, v696)
		p693.energy = v699 >= 99.99999999 and 100 or v699
	end
end
local function v_u_708(p701, p702, p703) -- name: roleHit
	if p702.loadout then
		if p702.key == "endorsi" then
			local v704 = nil
			for _, v705 in ipairs(p701.units) do
				if v705.side ~= p702.side or v705 == p702 or (v705.hp <= 0 or (v705.summoned or v705.energy >= 100) or (v705.status.seal ~= nil or (v705.status.despair ~= nil or v704 and v705.energy >= v704.energy))) then
					continue
				end
				v704 = v705
			end
			if v704 then
				local v706 = v704.energy + (p702.awake and 5 or 3)
				v704.energy = math.min(100, v706)
				return
			end
		else
			if p702.key == "beast" then
				p701:Status(p703, "weaken", p702, 3, p702.awake and 0.08 or 0.05)
				return
			end
			if p702.key == "ran" then
				local v707 = ((p702.ranUntil or 0) > p701.time and (p702.ranHits or 0) or 0) + 1
				p702.ranHits = math.min(5, v707)
				p702.ranUntil = p701.time + 4
			end
		end
	end
end
function v_u_15.Step(p709, p710, p711) -- name: Step
	-- upvalues: (copy) v_u_1
	if p709.done then
		return
	elseif p709.rescueLeft then
		local v712 = p709.rescueLeft - p710
		local v713 = p709.rescueDeadline - os.clock()
		p709.rescueLeft = math.min(v712, v713)
		if p709.rescueLeft <= 0 then
			p709.rescueLeft = nil
			p709.rescueDeadline = nil
			p709:Finish(false)
		end
		return
	elseif p709.choice == "secret" then
		if not p709.secretHold then
			local v714 = p709.choiceLeft - math.min(p710, 0.1)
			p709.choiceLeft = math.max(0, v714)
			if p709.choiceLeft <= 0 then
				p709:Choose("ignore", p711)
			end
		end
	elseif p709.choice and p709.mode == "dungeon" then
		if p709.auto and not (p709.paused or p709.lootBlocked) then
			p709.boonLeft = (p709.boonLeft or (p709.boonSeconds or v_u_1.BoonRules.seconds)) - math.min(p710, 0.1)
			if p709.boonLeft <= 0 then
				p709:Choose(v_u_1.DungeonBoon(p709.units))
				return
			end
		else
			p709.boonLeft = nil
		end
		return
	elseif p709.choice then
		if p709.mode == "rush" then
			local v715 = (p709.choiceLeft or p709.rushRules.choiceTimeout) - math.min(p710, 0.1)
			p709.choiceLeft = math.max(0, v715)
			if p709.choiceLeft <= 0 then
				p709:Choose(p709.rushAuto and "continue" or "bank")
			end
		end
		return
	elseif not (p709.paused or p709.lootBlocked) then
		local v716 = math.min(p710, 0.1)
		for _ = 1, p709.speed do
			local v717 = p709.counts.kills
			p709:_CombatTick(v716, p711)
			if not p709.done and (not p709.choice and (not p709.rescueLeft and (not p709.paused and (not p709.lootBlocked and (p709.counts.kills == v717 or not p709.pendingStoryKills and (not p709.pendingWaveReward and (not p709.pendingSecretReward and (p709.crestRolls or 0) <= 0))))))) then
				continue
			end
			return
		end
	end
end
function v_u_15._CombatTick(p718, p719, p720) -- name: _CombatTick
	-- upvalues: (copy) v_u_1, (copy) v_u_9, (copy) v_u_6, (copy) v_u_10, (copy) v_u_683, (copy) v_u_3, (copy) v_u_55, (copy) v_u_700, (copy) v_u_13, (copy) v_u_708, (copy) v_u_2, (copy) v_u_124, (copy) v_u_8, (copy) v_u_5, (copy) v_u_4
	local v721 = p718.mode == "raid" and v_u_1.Raid.Seconds or p718.timeLimit
	if v721 then
		local v722 = v721 - p718.time
		local v723 = math.max(0, v722)
		p719 = math.min(p719, v723)
	end
	p718.time = p718.time + p719
	if v721 and p718.time > v721 - 0.00001 then
		p718.time = v721
	end
	if p718.mode == "world" then
		local v724 = p718:Find("E1_1")
		if v724 and v724.boss then
			v_u_1.WorldEvent.UpdateBoss(v724)
		end
	end
	if p718.winter then
		v_u_9.tick(p718)
		v_u_6.Step(p718)
	else
		v_u_6.Step(p718)
		v_u_10.Tick(p718)
	end
	if (p718.pet or p718.rivalPet) and (p718.time >= p718.petAt and (p718.mode ~= "infinite" and (not p718.spirit and (not p718.rivalSpirit and (p718.pet ~= "eclipse_wyrm" and p718.rivalPet ~= "eclipse_wyrm"))) or not p718.transition)) and (not p718.spirit or #p718:Living(1) > 0 and #p718:Living(2) > 0) then
		p718.petAt = p718.time + 15
		if p718.pet then
			v_u_683(p718, p718.pet, p718.petSource, 1)
		end
		if p718.rivalPet then
			v_u_683(p718, p718.rivalPet, p718.rivalPetSource, 2)
		end
	end
	if p718.transition then
		if p718.time >= p718.transition then
			if p718.mode == "dungeon" then
				p718.choice = true
				p718:Event("choice", nil, nil, p718.wave)
				return
			end
			if p718.mode == "rush" and p718.wave < p718.maxWaves then
				p718.choice = true
				p718.choiceLeft = p718.rushRules.choiceTimeout
				p718:Event("choice", nil, nil, p718.wave)
				return
			end
			if p718.mode == "infinite" then
				p718.wave = p718.committedWave or v_u_1.NextInfiniteWave({
					["waveReset"] = p718.resetAt
				}, p718.wave)
				p718.committedWave = nil
			else
				p718.wave = p718.wave + 1
			end
			if p718.mode == "infinite" and (not p718.secretHold and v_u_1.SecretRoll(p718.wave, p718.secretReadyAt, os.time(), p718.rng)) then
				p718.secretReadyAt = os.time() + v_u_1.SecretTrial.cooldown
				p718:OfferSecret(p720)
				return
			end
			p718:SpawnWave(p720)
		end
		return
	else
		if p718.ud1 then
			p718.ud1:tick()
		end
		if p718.ud1Gear then
			p718.ud1Gear:tick()
		end
		for _, v725 in ipairs(p718.units) do
			if v725.summoned and p718.time >= v725.expire then
				v725.hp = 0
			end
			if v725.hp <= 0 then
				continue
			end
			if v725.circuit then
				v_u_3.Tick(p718, v725)
			end
			if v725.shieldUntil and p718.time + 1e-7 >= v725.shieldUntil then
				v_u_55(v725, p718.time)
			end
			local v726 = nil
			local v727 = nil
			local v728 = nil
			local v729 = nil
			local v730 = nil
			for v731, v732 in pairs(v725.status) do
				local v733 = v732.tick
				local v734 = v732.left
				local v735 = math.max(0, v734)
				v732.tick = v733 + math.min(p719, v735)
				v732.left = v732.left - p719
				if v732.tick >= 0.9999999 then
					local v736 = v732.tick - 1
					v732.tick = math.max(0, v736)
					if v731 == "regen" then
						v726 = v732
					elseif v731 == "burn" then
						v727 = v732
					elseif v731 == "bleed" then
						v728 = v732
					elseif v731 == "poison" then
						v729 = v732
					end
				end
				if v732.left > 1e-7 then
					continue
				end
				v730 = true
			end
			if v726 then
				p718:Heal(v725, v725.maxHp * v726.v, p718:Find(v726.source))
			end
			if v727 then
				p718:Damage(p718:Find(v727.source), v725, 0, false, v727.atk * v727.v)
			end
			if v728 then
				p718:Damage(p718:Find(v728.source), v725, 0, false, v728.atk * v728.v, "decay")
			end
			if v729 then
				local v737 = p718:Find(v729.source)
				local v738 = v725.maxHp * v729.v
				local v739 = v729.atk * 0.6
				p718:Damage(v737, v725, 0, false, math.min(v738, v739), p718.ud1 and "poison" or nil)
			end
			if v730 then
				for v740, v741 in pairs(v725.status) do
					if v741.left > 1e-7 then
						continue
					end
					if p718.ud1 and v740 == "freeze" then
						p718.ud1:expires(v725, v740, v741)
					end
					v725.status[v740] = nil
				end
			end
			if v725.hp <= 0 or p718.time < v725.busy or (v725.status.freeze ~= nil or (v725.status.stun ~= nil or v725.status.timestop ~= nil)) then
				break
			end
			if v725.pose ~= "idle" then
				v725.pose = "idle"
				v725.poseAt = p718.time
			end
			if (p718.raidShared and (v725.side == 1 and v725.ownerAuto) or (not p718.raidShared and p718.auto or (v725.manual or v725.side == 2))) and v725.energy >= 100 then
				p718:Special(v725)
			end
			if (p718.raidShared and v725.ownerAuto or not p718.raidShared and p718.auto) and #v725.gear > 0 then
				p718:GearSkill(v725, 1)
				p718:GearSkill(v725, 2)
			end
			if p718.time < v725.nextAt or (p718.time < v725.busy or p718.mode == "dummy" and v725.side == 2) then
				break
			end
			p718:Normal(v725)
			local v742 = (1 + (v725.status.slow ~= nil and (v725.status.slow.v or 0) or 0) + (v725.status.flat ~= nil and (v725.status.flat.v or 0) or 0)) / (1 + (v725.status.haste ~= nil and (v725.status.haste.v or 0) or 0))
			local v743 = (v725.ranUntil or 0) > p718.time and (v725.ranHits * (v725.awake and 0.04 or 0.03) or 0) or 0
			v725.nextAt = p718.time + v725.interval * v742 / ((1 + v743) * (1 + (v725.princessSpeed or 0)))
			if not p718.ud1 then
				break
			end
			v725.nextAt = p718.time + (v725.nextAt - p718.time) / p718.ud1:speed(v725)
		end
		local v744 = {}
		for v745 = #p718.queue, 1, -1 do
			if p718.queue[v745].at > p718.time then
				continue
			end
			local v746 = table.remove
			local v747 = p718.queue
			table.insert(v744, v746(v747, v745))
		end
		table.sort(v744, function(p748, p749)
			return p748.at < p749.at
		end)
		for _, v750 in ipairs(v744) do
			if p718.ud1 then
				p718.ud1:enter(v750)
			end
			local v751 = p718:Find(v750.a)
			local v752 = p718:Find(v750.t)
			if v751 and v751.hp > 0 then
				if not v752 or v752.hp <= 0 then
					if v750.retarget == false then
						v752 = nil
					else
						v752 = p718:Target(v751) or nil
					end
				end
				local v753 = v750.kind
				if type(v753) == "string" and v750.kind:sub(1, 6) == "train_" then
					v_u_9.impact(p718, v750, v751, v752)
				elseif v750.kind == "ud1ult" or v750.kind == "ud1skill" then
					if v750.kind == "ud1skill" and (v750.ud1Beat == 1 and (v751.ud1Kit and (v751.ud1Kit.replacesNormal and (not v751.ud1Kit.energyOnce or v751.ud1EnergyAt ~= v750.issuedAt)))) then
						v_u_700(v751, p718.ud1, p718.time)
						if v751.ud1Kit.energyOnce then
							v751.ud1EnergyAt = v750.issuedAt
						end
					end
					if p718.ud1Gear then
						p718.ud1Gear.cast = v750.issuedAt
					end
					v_u_13.Impact(p718, v750, v751, v752)
					if p718.ud1Gear then
						p718.ud1Gear.cast = nil
					end
				elseif v750.kind == "wyrm_starfall" then
					if v752 and v751.def == "eclipse_wyrm" then
						p718:Damage(v751, v752, 0, true, v750.m, "ud1pet")
					end
				elseif v750.kind == "arts_link" then
					v_u_1.HighArts.Pair(p718, v751, v752, v750)
				elseif v750.kind == "legend_finish" then
					v_u_1.LegendArts.Apply(p718, v751, v752, true)
				elseif v750.kind == "arts_hit" then
					v_u_1.HighArts.Impact(p718, v751, v752, v750)
				else
					local v754 = v750.kind
					if type(v754) == "string" and v750.kind:sub(1, 7) == "circuit" then
						v_u_3.Impact(p718, v750, v751, v752)
					elseif v750.kind == "raid_charge" then
						v_u_700(v751, p718.ud1, p718.time)
					elseif v750.kind == "normal" then
						v_u_700(v751, p718.ud1, p718.time)
						if v751.role == "healer" and v751.key ~= "bloodwing" then
							local v755 = p718:Living(v751.side)
							table.sort(v755, function(p756, p757)
								return p756.hp / p756.maxHp < p757.hp / p757.maxHp
							end)
							if v755[1] then
								local v758 = v_u_1.NormalHealing(v751.atk, v751.awake, v751.normalRate, v751.key == "healer" and (v751.skillRate or 1) or 1)
								if p718.ud1 then
									local v759
									v759, v758 = p718.ud1:regular(v751, v755[1], v758)
									v755[1] = v759
								end
								p718:Heal(v755[1], v758, v751, nil, true)
								p718:Event("skill_contact", v751, v755[1], 0, {
									["normal"] = true,
									["support"] = true
								})
								v_u_1.HighArts.Normal(p718, v751, v755[1])
							end
						elseif v752 and p718:Damage(v751, v752, v750.m, false, nil, nil, v750.zephyrBeat) ~= nil then
							v_u_708(p718, v751, v752)
							v_u_2.NormalContact(p718, v751, v752)
							v_u_1.HighArts.Normal(p718, v751, v752)
							if v751.key == "irene" then
								v_u_124.omen(p718, v751, v752)
							end
						end
					elseif v750.kind == "caldera" then
						if v752 and p718:Damage(v751, v752, v750.m, true) then
							p718:Status(v752, "burn", v751, 3, 0.1)
						end
					elseif v750.kind == "chapter_open" then
						if v752 then
							p718:Damage(v751, v752, v750.m, true)
						end
					elseif v750.kind == "story_skill" then
						if v752 and (p718:Damage(v751, v752, v750.m, true) and (v751.storyEffect and (not v751.boss or v752.id == v751.target))) then
							p718:Status(v752, v751.storyEffect, v751, (v751.storyEffect == "stun" or v751.storyEffect == "freeze") and 0.75 or 2)
						end
					elseif not v_u_8.Impact(p718, v750, v751, v752) and (v752 and not (v_u_5.Impact(p718, v750, v751, v752) or (v_u_2.Impact(p718, v750, v751, v752) or v_u_4.Impact(p718, v750, v751, v752)))) then
						local v760 = p718:Damage(v751, v752, v750.m, v750.special)
						if v750.kind == "monarch_bleed" and v760 ~= nil then
							p718:Status(v752, "bleed", v751, 4, 0.12)
						elseif v750.kind == "mori_thunder" and v760 ~= nil then
							p718:Status(v752, "stun", v751, 0.6)
						elseif v750.kind == "raid_stun" and v760 ~= nil then
							p718:Status(v752, "stun", v751, 1)
						elseif v750.kind == "raid_burn" and v760 ~= nil then
							p718:Status(v752, "burn", v751, 4, 0.1)
						end
					end
				end
			end
			if not p718.ud1 then
				continue
			end
			p718.ud1:leave(v750)
		end
		if #p718:Living(1) == 0 then
			if p718.mode == "raid" and p718.time >= v_u_1.Raid.Seconds then
				p718.timedOut = true
				p718:Finish(false)
				return
			elseif p718.allowRescue and (not p718.rescueUsed and (p718.mode == "story" or p718.mode == "raid")) and #p718:Living(2) > 0 then
				p718.rescueLeft = 8
				p718.rescueDeadline = os.clock() + 8
			else
				p718.draw = p718.mode == "duel" and #p718:Living(2) == 0 and true or nil
				p718:Finish(false)
			end
		else
			if p718.timeLimit and p718.time >= p718.timeLimit then
				if not p718.eclipse then
					p718:Finish(true)
					return
				end
				if #p718:Living(2) > 0 then
					p718.timedOut = true
					p718:Finish(false)
					return
				end
			end
			if p718.mode == "raid" and (p718.time >= v_u_1.Raid.Seconds and #p718:Living(2) > 0) then
				p718.timedOut = true
				p718:Finish(false)
			else
				if p718.mode ~= "raid" and (not p718.timeLimit and p718.time - p718.waveAt >= 120) then
					if p718.mode == "duel" and #p718:Living(2) > 0 then
						p718.draw = true
						p718:Finish(false)
						return
					end
					if p718.mode ~= "duel" then
						p718:Finish(false)
						return
					end
				end
				if #p718:Living(2) == 0 then
					p718.bossNuke = nil
					if p718.ud1 then
						p718.ud1:clear()
					end
					if p718.mode == "world" then
						p718:Finish(true)
						return
					end
					if p718.secretStage == "fight" then
						p718.pendingSecretReward = true
						p718.secretStage = nil
						p718:Event("secret_clear", nil, nil, v_u_1.SecretTrial.reward)
						p718:SpawnWave(p720)
						return
					end
					p718.cleared = (p718.cleared or 0) + 1
					p718.pendingWaveReward = p718.mode ~= "dummy"
					p718:Event("clear", nil, nil, p718.wave)
					if p718.mode == "rush" then
						p718.rushPile = v_u_1.Rush.Pile(p718.cleared)
					end
					if p718.maxWaves > 0 and p718.wave >= p718.maxWaves then
						p718:Finish(true)
						return
					end
					p718.transition = p718.time + (p718.mode == "infinite" and 2.2 or 1.4)
				end
			end
		end
	end
end
local function v_u_768(p761, p762) -- name: petStats
	local v763 = {
		["id"] = p762,
		["name"] = p761.name,
		["pet"] = p761.def,
		["beast"] = p761.beast,
		["shiny"] = p761.shiny
	}
	local v764 = {
		["dealt"] = nil,
		["taken"] = 0,
		["healed"] = nil,
		["peak"] = nil
	}
	local v765 = p761.dealt
	v764.dealt = math.floor(v765)
	local v766 = p761.healed
	v764.healed = math.floor(v766)
	local v767 = p761.peak
	v764.peak = math.floor(v767)
	v763.stats = v764
	return v763
end
function v_u_15.Snapshot(p769, p770) -- name: Snapshot
	-- upvalues: (copy) v_u_1, (copy) v_u_768
	local v771 = {}
	for _, v772 in ipairs(p769.events) do
		if (p770 or 0) >= v772.seq then
			continue
		end
		local v773 = v_u_1.DeepCopy
		table.insert(v771, v773(v772))
	end
	local v774 = {
		["id"] = p769.id,
		["pet"] = p769.pet
	}
	local v775 = p769.petSource
	if v775 then
		v775 = p769.petSource.beast
	end
	v774.petBeast = v775
	v774.petSkin = p769.petSkin
	v774.petShine = p769.petShine
	v774.element = p769.element
	v774.raidHero = p769.raidHero
	v774.mode = p769.mode
	v774.wave = p769.wave
	v774.diff = p769.diff
	v774.stage = p769.stage
	v774.time = p769.time
	v774.timeLimit = p769.timeLimit
	local v776
	if p769.mode == "raid" then
		local v777 = v_u_1.Raid.Seconds - p769.time - 0.00001
		v776 = math.ceil(v777) or nil
	else
		v776 = nil
	end
	v774.raidLeft = v776
	v774.timedOut = p769.timedOut
	v774.auto = p769.auto
	v774.speed = p769.speed
	v774.paused = p769.paused or p769.lootBlocked
	v774.lootBlocked = p769.lootBlocked == true
	v774.done = p769.done
	v774.win = p769.win
	v774.choice = p769.choice
	local v778 = p769.totalDamage
	v774.totalDamage = math.floor(v778)
	local v779 = p769.peakDps or 0
	v774.peakDps = math.floor(v779)
	v774.seq = p769.seq
	v774.events = v771
	v774.units = {}
	if p769.done or p769.paused or (p769.lootBlocked or p769.choice or (p769.rescueLeft or p769.transition)) then
		v774.gearBlocked = true
	end
	local v780
	if p769.rescueLeft then
		local v781 = p769.rescueLeft
		v780 = math.ceil(v781) or nil
	else
		v780 = nil
	end
	v774.rescueLeft = v780
	if p769.raidShared or v_u_1.BossKey(p769.mode, v_u_1.BossTarget(p769)) then
		v774.squadPower = p769.startPower
	end
	v774.raidShared = p769.raidShared == true
	v774.raidRage = p769.raidRage
	v774.banked = p769.banked == true
	v774.elementDomain = p769.elementDomain == true
	local v782
	if p769.bossNuke then
		v782 = v_u_1.DeepCopy(p769.bossNuke) or nil
	else
		v782 = nil
	end
	v774.bossNuke = v782
	if p769.upcoming and (p770 == nil or (p770 == 0 or #v771 > 0)) then
		for _, v783 in ipairs(v771) do
			if v783.kind ~= "wave" and v783.kind ~= "secret_fight" then
				continue
			end
			v774.nextArt = p769.upcoming.art
		end
		if not p770 or p770 == 0 then
			v774.nextArt = p769.upcoming.art
		end
	end
	if p769.mode == "dungeon" then
		local v784 = p769.boons
		v774.boons = {
			["attack"] = v784 and (v784.attack or 0) or 0,
			["health"] = v784 and v784.health or 0
		}
		if p769.choice then
			v774.boonPick = v_u_1.DungeonBoon(p769.units)
		end
	end
	v774.boonLeft = p769.boonLeft
	v774.secretStage = p769.secretStage
	local v785
	if p769.choice == "secret" then
		v785 = p769.choiceLeft or nil
	else
		v785 = nil
	end
	v774.secretChoiceLeft = v785
	if p769.mode == "duel" then
		v774.draw = p769.draw == true
	end
	if p769.mode == "rush" then
		v774.rush = {
			["pile"] = p769.rushPile or 0,
			["cleared"] = p769.cleared or 0,
			["beast"] = p769.rushBeast == true,
			["fury"] = p769.rushFury or 0,
			["choiceLeft"] = p769.choiceLeft,
			["auto"] = p769.rushAuto,
			["rules"] = v_u_1.DeepCopy(p769.rushRules)
		}
	end
	if p769.swapHeld then
		v774.swapHeld = p769.swapHeld
	end
	if p769.tutorialDrill then
		v774.tutorialDrill = true
	end
	if p769.petSource then
		v774.petStats = v_u_768(p769.petSource, "PET")
	end
	if p769.petHistory and next(p769.petHistory) then
		v774.previousPets = {}
		for _, v786 in pairs(p769.petHistory) do
			local v787 = v774.previousPets
			local v788 = v_u_768(v786, "PET_" .. v786.def .. (v786.beast and "_beast" or ""))
			table.insert(v787, v788)
		end
		table.sort(v774.previousPets, function(p789, p790)
			return p789.id < p790.id
		end)
	end
	for _, v791 in ipairs(p769.units) do
		local v792 = v774.units
		local v793 = {
			["id"] = v791.id,
			["key"] = v791.key,
			["teamUp"] = v791.teamUp,
			["look"] = v791.look,
			["ownerId"] = v791.ownerId,
			["ownerName"] = v791.ownerName,
			["ownerAuto"] = v791.ownerAuto
		}
		local v794 = v791.loadout
		if v794 then
			v794 = v_u_1.DeepCopy(v791.loadout)
		end
		v793.loadout = v794
		v793.elite = v791.elite
		v793.storyRole = v791.storyRole
		v793.worldChapter = v791.worldChapter
		v793.worldSlot = v791.worldSlot
		v793.raidBoss = v791.raidBoss
		v793.attackCount = v791.attackCount
		v793.renewalCount = v791.renewalCount
		v793.copiedKey = v791.copiedKey
		v793.name = v791.name
		v793.side = v791.side
		v793.slot = v791.slot
		v793.rushBoss = v791.rushBoss
		v793.modeUltimate = v791.modeUltimate
		v793.tint = v791.tint
		v793.art = v791.art
		v793.row = v791.row
		local v795 = v791.hp
		v793.hp = math.floor(v795)
		local v796 = v791.maxHp
		v793.maxHp = math.floor(v796)
		local v797 = v791.energy
		v793.energy = math.floor(v797)
		local v798 = v791.shield
		v793.shield = math.floor(v798)
		local v799 = (v791.shieldUntil or p769.time) - p769.time
		v793.shieldLeft = math.max(0, v799)
		v793.pose = v791.pose
		v793.poseAt = v791.poseAt
		v793.role = v791.role
		v793.lungeSpecial = v791.lungeSpecial
		v793.normalKind = v791.normalKind
		v793.specialDuration = v791.specialDuration
		v793.target = v791.target
		v793.duration = v791.duration or 0.65
		v793.element = v791.element
		v793.element2 = v791.element2
		v793.status = v_u_1.DeepCopy(v791.status)
		v793.boss = v791.boss
		v793.awake = v791.awake
		v793.summoned = v791.summoned
		v793.gear = v_u_1.DeepCopy(v791.gear)
		local v800 = {}
		local v801 = v791.dealt or 0
		v800.dealt = math.floor(v801)
		local v802 = v791.taken or 0
		v800.taken = math.floor(v802)
		local v803 = v791.healed or 0
		v800.healed = math.floor(v803)
		local v804 = v791.peak or 0
		v800.peak = math.floor(v804)
		v793.stats = v800
		table.insert(v792, v793)
	end
	return v774
end
return v_u_15
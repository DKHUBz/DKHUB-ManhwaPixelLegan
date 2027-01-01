-- Path : ReplicatedStorage.ManhwaPixel.UD1Passives
local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = {
	[2] = {
		"dr",
		0.1,
		0.13,
		0.75
	},
	[3] = {
		"crit",
		0.04,
		0.06,
		0.6
	},
	[4] = {
		"crit",
		0.05,
		0.07,
		0.6
	},
	[13] = {
		"dodge",
		0.04,
		0.06,
		0.4
	},
	[15] = {
		"spd",
		0.05,
		0.07,
		0.6
	},
	[17] = {
		"en",
		0.06,
		0.08,
		0.6
	},
	[21] = {
		"dr",
		0.05,
		0.07,
		0.75
	}
}
function v_u_1.Rarity(p3) -- name: Rarity
	return type(p3) == "number" and (p3 % 1 == 0 and (p3 >= 1 and p3 <= 21)) and (p3 == 1 and 6 or (p3 <= 3 and 5 or (p3 <= 11 and 4 or (p3 <= 17 and 3 or 2)))) or nil
end
function v_u_1.Stats(p4, p5, p6) -- name: Stats
	-- upvalues: (copy) v_u_2
	local v7 = v_u_2[p5]
	if v7 then
		local v8 = v7[1]
		local v9 = v7[4]
		local v10 = (p4[v7[1]] or 0) + v7[p6 and 3 or 2]
		p4[v8] = math.min(v9, v10)
	end
end
local function v_u_12(p11) -- name: ratio
	return p11.hp / p11.maxHp
end
local function v_u_14(p13) -- name: rear
	return p13.slot == 3 and true or p13.slot == 4
end
local function v_u_22(p15, p16) -- name: list
	local v17 = {}
	for _, v18 in ipairs(p15.units) do
		local v19
		if v18 then
			if v18.hp > 0 then
				v19 = not v18.summoned
			else
				v19 = false
			end
		else
			v19 = v18
		end
		if not v19 or v18.side ~= p16 then
			continue
		end
		table.insert(v17, v18)
	end
	table.sort(v17, function(p20, p21)
		return p20.slot < p21.slot
	end)
	return v17
end
local function v_u_31(p23, p24, p25, p26) -- name: pick
	-- upvalues: (copy) v_u_22, (copy) v_u_12
	local v27 = (1 / 0)
	local v28 = nil
	for _, v29 in ipairs((v_u_22(p23, p24))) do
		if p25 and not p25(v29) then
			continue
		end
		local v30 = (p26 or v_u_12)(v29)
		if v30 >= v27 then
			continue
		end
		v28 = v29
		v27 = v30
	end
	return v28
end
function v_u_1.get(p32, p33, p34) -- name: get
	local v35 = p32.side[p33][p34]
	if v35 then
		local v36 = v35.u
		if v36 then
			if v36.hp > 0 then
				v36 = not v36.summoned
			else
				v36 = false
			end
		end
		if v36 then
			return v35
		end
	end
end
function v_u_1.owner(p37, p38) -- name: owner
	if p38 then
		p38 = p37.states[p38]
	end
	return p38
end
function v_u_1.duration(p39, p40, p41, p42) -- name: duration
	local v43 = p39:owner(p40)
	if not v43 then
		return p42
	end
	if p41 == "stun" then
		if v43.id == 1 then
			return p42 * 0.7
		end
		if v43.id == 2 then
			return p42 * (v43.aw and 0.7 or 0.8)
		end
		if v43.id == 12 then
			return p42 * (v43.aw and 0.75 or 0.85)
		end
	else
		if p41 == "freeze" and v43.id == 8 then
			return p42 * (v43.aw and 0 or 0.5)
		end
		if p41 == "slow" and v43.id == 5 or p41 == "seal" and v43.id == 9 then
			return p42 * (v43.aw and 0.7 or 0.8)
		end
	end
	return p42
end
function v_u_1.speed(p44, p45) -- name: speed
	local v46 = p44:owner(p45)
	local v47 = p44:get(p45.side, 1)
	if v47 then
		v47 = (v47.haste or 0) > v47.b.time + 1e-7
	end
	local v48 = v47 and 0.06 or 0
	if p45.role == "fighter" or p45.role == "ranged" then
		local v49 = p44:get(p45.side, 5)
		if v49 then
			v49 = v49.buffs[p45]
		end
		v48 = v48 + ((not v49 or v49.expires <= p44.b.time) and 0 or v49.value)
	end
	local v50
	if v46 then
		v50 = (v46.fast or 0) > v46.b.time + 1e-7
	else
		v50 = v46
	end
	if v50 then
		v48 = v48 + (v46.aw and 0.28 or 0.22)
	end
	local v51 = (p45.spd or 0) + (p45.princessSpeed or 0) + (p45.status.haste and p45.status.haste.v or 0)
	local v52 = 0.6 - v51
	local v53 = math.max(0, v52)
	return 1 + math.min(v48, v53) / (1 + v51)
end
function v_u_1.hitEnergy(p54, p55, p56) -- name: hitEnergy
	if p55.role == "support" then
		local v57 = 0.6
		local v58 = p54:get(p55.side, 5)
		if v58 then
			v58 = v58.buffs[p55]
		end
		local v59 = p56 + ((not v58 or v58.expires <= p54.b.time) and 0 or v58.value)
		p56 = math.min(v57, v59) or p56
	end
	return p56
end
function v_u_1.dodge(p60, p61) -- name: dodge
	if p61.ud1Passive == 7 and (p61.ud1EvadeUntil and p60.b.time + 1e-7 < p61.ud1EvadeUntil) then
		return 1
	end
	local v62 = p61.dodge or 0
	if p61.slot == 3 and true or p61.slot == 4 then
		local v63 = p60:get(p61.side, 15)
		if v63 then
			v63 = (v63.evade or 0) > v63.b.time + 1e-7
		end
		if v63 then
			local v64 = v62 + 0.06
			return math.min(0.4, v64)
		end
	end
	return v62
end
function v_u_1.dodged(p65, p66) -- name: dodged
	local v67 = p65:owner(p66)
	if v67 and (v67.id == 13 and v67.aw) then
		local v68
		if v67 then
			v68 = (v67.dodgeCD or 0) > v67.b.time + 1e-7
		else
			v68 = v67
		end
		local v69
		if v68 then
			v69 = false
		else
			v67.dodgeCD = v67.b.time + 6
			v69 = true
		end
		if v69 then
			local v70
			if p66 then
				if p66.hp > 0 then
					v70 = not p66.summoned
				else
					v70 = false
				end
			else
				v70 = p66
			end
			if v70 and not (p66.status.seal or p66.status.despair) then
				local v71 = p66.energy + 5
				p66.energy = math.min(100, v71)
			end
		end
	end
end
function v_u_1.steal(p72, p73, p74, p75) -- name: steal
	local v76 = p72:owner(p73)
	if v76 and (p75 and (p75.normal and p75.a == p73)) then
		if v76.id == 7 then
			local v77 = p74 + (v76.aw and 0.04 or 0.03)
			return math.min(0.15, v77)
		else
			if v76.id == 16 then
				local v78
				if v76 then
					v78 = (v76.fast or 0) > v76.b.time + 1e-7
				else
					v78 = v76
				end
				if v78 then
					local v79 = p74 + (v76.aw and 0.1 or 0.08)
					return math.min(0.15, v79)
				end
			end
			return p74
		end
	else
		return p74
	end
end
local function v_u_89(p80) -- name: mark
	-- upvalues: (copy) v_u_22, (copy) v_u_12
	local v81 = p80.b
	local v82 = 3 - p80.u.side
	local function v84(p83)
		return -p83.atk
	end
	local v85 = (1 / 0)
	local v86 = nil
	for _, v87 in ipairs((v_u_22(v81, v82))) do
		local v88 = (v84 or v_u_12)(v87)
		if v88 >= v85 then
			continue
		end
		v86 = v87
		v85 = v88
	end
	p80.mark = v86
	p80.untilMark = p80.b.time + 4
	p80.users = {}
	p80.count = 0
	p80.nextMark = p80.b.time + 7
end
local function v_u_113(p90) -- name: choose
	-- upvalues: (copy) v_u_22, (copy) v_u_12, (copy) v_u_31
	local v91 = p90.b
	local v92 = p90.u
	local v93 = v92.side
	local v94 = (1 / 0)
	local v95 = nil
	for _, v96 in ipairs((v_u_22(v91, v93))) do
		local v97 = v_u_12(v96)
		if v97 >= v94 then
			continue
		end
		v95 = v96
		v94 = v97
	end
	local v98 = v_u_22(v91, 3 - v92.side)
	if v95 and #v98 ~= 0 then
		local v99
		if v95.hp / v95.maxHp < 0.4 then
			v99 = 1
			local v100 = 0.12 * v95.maxHp
			local v101
			if v95 then
				if v95.hp > 0 then
					v101 = not v95.summoned
				else
					v101 = false
				end
			else
				v101 = v95
			end
			if v101 then
				p90.b:Status(v95, "shield", p90.u, 4, v100 / v95.maxHp, nil, p90.id)
			end
		elseif #v98 >= 3 and v_u_31(v91, 3 - v92.side, function(p102)
			local v103 = p102.immune
			if v103 then
				v103 = p102.immune.slow
			end
			return not v103
		end) then
			v99 = 2
			for _, v104 in ipairs(v98) do
				v91:Status(v104, "slow", v92, 2, 0.25)
			end
		else
			v99 = 3
			local v105 = v91:Target(v92)
			local v106
			if v92 then
				if v92.hp > 0 then
					v106 = not v92.summoned
				else
					v106 = false
				end
			else
				v106 = v92
			end
			if v106 then
				local v107
				if v105 then
					if v105.hp > 0 then
						v107 = not v105.summoned
					else
						v107 = false
					end
				else
					v107 = v105
				end
				if v107 and v92.side ~= v105.side then
					v91:Damage(v92, v105, 0, false, v92.atk * 1.45, "ud1")
					local _ = v105.hp <= 0
				end
			end
		end
		if p90.animal and (p90.animal ~= v99 and v95.hp / v95.maxHp < 1) then
			local v108
			if p90 then
				v108 = (p90.switchCD or 0) > p90.b.time + 1e-7
			else
				v108 = p90
			end
			local v109
			if v108 then
				v109 = false
			else
				p90.switchCD = p90.b.time + 12
				v109 = true
			end
			if v109 then
				local v110 = v92.atk * 0.65
				local v111
				if v95 then
					if v95.hp > 0 then
						v111 = not v95.summoned
					else
						v111 = false
					end
				else
					v111 = v95
				end
				if v111 then
					local v112 = v95.hp
					p90.b:Heal(v95, v110, p90.u)
					local _ = v112 < v95.hp
				end
			end
		end
		if v92.ud1Kit then
			v91:Event("ud1_animal", v92, v99 == 1 and v95 and v95 or v98[1], v99)
		end
		p90.animal = v99
		p90.nextAnimal = v91.time + 8
		p90.accelerated = false
	end
end
local function v_u_117(p_u_114) -- name: partner
	-- upvalues: (copy) v_u_31
	p_u_114.ward = v_u_31(p_u_114.b, p_u_114.u.side, function(p115)
		-- upvalues: (copy) p_u_114
		return p115 ~= p_u_114.u
	end, function(p116)
		return p116.maxHp
	end)
	return p_u_114.ward
end
local function v_u_130(p118, p119) -- name: zone
	-- upvalues: (copy) v_u_22, (copy) v_u_31, (copy) v_u_14
	local v120
	if p119 then
		if p119.hp > 0 then
			v120 = not p119.summoned
		else
			v120 = false
		end
	else
		v120 = p119
	end
	if v120 then
		local v121
		if p118 then
			v121 = (p118.zoneCD or 0) > p118.b.time + 1e-7
		else
			v121 = p118
		end
		local v122
		if v121 then
			v122 = false
		else
			p118.zoneCD = p118.b.time + 8
			v122 = true
		end
		if v122 then
			local v123 = p118.b
			local v124 = p118.u
			for _, v125 in ipairs((v_u_22(v123, p119.side))) do
				local v126 = v125.slot - p119.slot
				if math.abs(v126) > 1 then
					continue
				end
				v123:Status(v125, "slow", v124, 3, p118.aw and 0.22 or 0.17)
			end
			p118.zoneEnd = v123.time + 3
			local v127 = p118.aw
			if v127 then
				v127 = v_u_31(v123, v124.side, v_u_14)
			end
			if v127 then
				local v128 = v127.maxHp * 0.06
				local v129
				if v127 then
					if v127.hp > 0 then
						v129 = not v127.summoned
					else
						v129 = false
					end
				else
					v129 = v127
				end
				if not v129 then
					return
				end
				p118.b:Status(v127, "shield", p118.u, 3, v128 / v127.maxHp, nil, p118.id)
			end
			return
		end
	end
end
local function v_u_165(p131, p132) -- name: open
	-- upvalues: (copy) v_u_22, (copy) v_u_12, (copy) v_u_113, (copy) v_u_31, (copy) v_u_117, (copy) v_u_89
	local v133 = p131.b
	local v_u_134 = p131.u
	local v135 = p131.id
	local v136 = v_u_134.side
	local v137 = (1 / 0)
	local v138 = nil
	for _, v139 in ipairs((v_u_22(v133, v136))) do
		local v140 = v_u_12(v139)
		if v140 >= v137 then
			continue
		end
		v138 = v139
		v137 = v140
	end
	if v138 then
		local v141
		if v_u_134 then
			if v_u_134.hp > 0 then
				v141 = not v_u_134.summoned
			else
				v141 = false
			end
		else
			v141 = v_u_134
		end
		if v141 then
			if v135 == 1 then
				local v142
				if p131 then
					v142 = (p131.hasteCD or 0) > p131.b.time + 1e-7
				else
					v142 = p131
				end
				local v143
				if v142 then
					v143 = false
				else
					p131.hasteCD = p131.b.time + 12
					v143 = true
				end
				if v143 then
					p131.haste = v133.time + 4
				end
				local v144
				if p131 then
					v144 = (p131.nextAnimal or 0) > p131.b.time + 1e-7
				else
					v144 = p131
				end
				if not v144 then
					v_u_113(p131)
					return
				end
			else
				if v135 == 2 then
					local v145
					if p131 then
						v145 = (p131.shieldCD or 0) > p131.b.time + 1e-7
					else
						v145 = p131
					end
					local v146
					if v145 then
						v146 = false
					else
						p131.shieldCD = p131.b.time + 12
						v146 = true
					end
					if v146 then
						local v147 = v_u_134.maxHp * (p131.aw and 0.07 or 0.05)
						local v148
						if v_u_134 then
							if v_u_134.hp > 0 then
								v148 = not v_u_134.summoned
							else
								v148 = false
							end
						else
							v148 = v_u_134
						end
						if v148 then
							p131.b:Status(v_u_134, "shield", p131.u, 4, v147 / v_u_134.maxHp, nil, p131.id)
						end
					end
				end
				if v135 == 4 then
					p131.opening = true
					return
				end
				if v135 == 5 and p132 then
					local v151 = v_u_31(v133, v_u_134.side, function(p149)
						-- upvalues: (copy) v_u_134
						return p149 ~= v_u_134
					end, function(p150)
						return p150.energy
					end)
					local v152 = p131.aw and 8 or 6
					local v153
					if v151 then
						if v151.hp > 0 then
							v153 = not v151.summoned
						else
							v153 = false
						end
					else
						v153 = v151
					end
					if v153 and not (v151.status.seal or v151.status.despair) then
						local v154 = v151.energy + v152
						v151.energy = math.min(100, v154)
						return
					end
				else
					if v135 == 11 then
						local v155
						if p131 then
							v155 = (p131.shieldCD or 0) > p131.b.time + 1e-7
						else
							v155 = p131
						end
						local v156
						if v155 then
							v156 = false
						else
							p131.shieldCD = p131.b.time + 12
							v156 = true
						end
						if v156 then
							local v157 = v138.maxHp * (p131.aw and 0.05 or 0.04)
							local v158
							if v138 then
								if v138.hp > 0 then
									v158 = not v138.summoned
								else
									v158 = false
								end
							else
								v158 = v138
							end
							if v158 then
								p131.b:Status(v138, "shield", p131.u, 3, v157 / v138.maxHp, nil, p131.id)
							end
						end
					end
					if v135 == 12 then
						v_u_117(p131)
						return
					end
					if v135 == 14 and p132 then
						local v159 = p131.aw and 12 or 8
						local v160
						if v_u_134 then
							if v_u_134.hp > 0 then
								v160 = not v_u_134.summoned
							else
								v160 = false
							end
						else
							v160 = v_u_134
						end
						if v160 and not (v_u_134.status.seal or v_u_134.status.despair) then
							local v161 = v_u_134.energy + v159
							v_u_134.energy = math.min(100, v161)
							return
						end
					else
						if v135 == 19 then
							p131.awaitOpening = true
							local v162 = v133.time
							local v163 = (p131.lastSalvo or -5) + 5
							p131.salvo = math.max(v162, v163)
							return
						end
						if v135 == 20 then
							local v164
							if p131 then
								v164 = (p131.nextMark or 0) > p131.b.time + 1e-7
							else
								v164 = p131
							end
							if not v164 then
								v_u_89(p131)
							end
						end
					end
				end
			end
			return
		end
	end
end
function v_u_1.Bind(p166) -- name: Bind
	-- upvalues: (copy) v_u_1, (copy) v_u_165
	local v167 = p166.ud1
	local v168 = nil
	for _, v169 in ipairs(p166.units) do
		local v170 = v169.ud1Passive
		if not v170 or (not v169.loadout or (v169.summoned or not v_u_1.Rarity(v170))) then
			continue
		end
		if not v168 then
			local v171 = {
				["b"] = p166,
				["states"] = {},
				["side"] = {
					{},
					{}
				},
				["ordered"] = {},
				["dead"] = {},
				["lost"] = {},
				["since"] = v167 and v167.since or p166.time
			}
			local v172 = v_u_1
			v168 = setmetatable(v171, v172)
		end
		if v168.side[v169.side][v170] then
			continue
		end
		local v173
		if v167 then
			v173 = v167.side[v169.side][v170]
		else
			v173 = v167
		end
		local v174 = v173 or {
			["id"] = nil,
			["b"] = nil,
			["food"] = 1,
			["produce"] = nil,
			["beats"] = 3,
			["greed"] = 0,
			["poison"] = nil,
			["chill"] = nil,
			["eaten"] = nil,
			["buffs"] = nil,
			["relay"] = nil,
			["recent"] = nil,
			["fallback"] = nil,
			["zoneCD"] = nil,
			["id"] = v170,
			["b"] = p166,
			["produce"] = p166.time + (v169.awake and 5 or 6),
			["poison"] = {},
			["chill"] = {},
			["eaten"] = {},
			["buffs"] = {},
			["relay"] = {},
			["recent"] = {},
			["fallback"] = p166.time + 6,
			["zoneCD"] = p166.time
		}
		v174.u = v169
		local v175
		if v170 == 1 then
			v175 = false
		else
			v175 = v169.awake or false
		end
		v174.aw = v175
		v174.recent = {}
		v174.chill = {}
		v174.poison = {}
		v174.lastEnemy = nil
		v174.enemyHits = 0
		v174.foe = nil
		v174.mark = nil
		v174.reserve = nil
		v174.patient = nil
		v174.aim = nil
		if v167 then
			v168.lost[v169] = v167.lost[v169]
		end
		v168.states[v169] = v174
		v168.side[v169.side][v170] = v174
		local v176 = v168.ordered
		table.insert(v176, v174)
	end
	if not v168 and p166.ud1Gear then
		local v177 = {
			["b"] = p166,
			["states"] = {},
			["side"] = {
				{},
				{}
			},
			["ordered"] = {},
			["dead"] = {},
			["lost"] = {},
			["since"] = p166.time
		}
		local v178 = v_u_1
		v168 = setmetatable(v177, v178)
	end
	p166.ud1 = v168
	if v168 then
		for _, v179 in ipairs(p166.units) do
			if not (v167 and v179.loadout) then
				continue
			end
			v168.lost[v179] = v167.lost[v179]
		end
		for _, v180 in ipairs(v168.ordered) do
			if v180.id == 1 then
				continue
			end
			v_u_165(v180, not v167)
		end
		for _, v181 in ipairs(v168.ordered) do
			if v181.id ~= 1 then
				continue
			end
			v_u_165(v181, not v167)
		end
	end
end
function v_u_1.clear(p182) -- name: clear
	-- upvalues: (copy) v_u_22
	for _, v183 in ipairs(p182.ordered) do
		if v183.id ~= 6 then
			continue
		end
		local v184 = v183.u
		if v184 then
			if v184.hp > 0 then
				v184 = not v184.summoned
			else
				v184 = false
			end
		end
		if not v184 then
			continue
		end
		local v185
		if v183 then
			v185 = (v183.clearCD or 0) > v183.b.time + 1e-7
		else
			v185 = v183
		end
		if v185 then
			continue
		end
		for _, v186 in ipairs((v_u_22(p182.b, v183.u.side))) do
			if v186.hp / v186.maxHp >= 0.5 then
				continue
			end
			v183.clearCD = p182.b.time + 12
			local v187 = v183.u.atk * (v183.aw and 0.55 or 0.4)
			local v188
			if v186 then
				if v186.hp > 0 then
					v188 = not v186.summoned
				else
					v188 = false
				end
			else
				v188 = v186
			end
			if not v188 then
				continue
			end
			local v189 = v186.hp
			v183.b:Heal(v186, v187, v183.u)
			local _ = v189 < v186.hp
		end
	end
end
function v_u_1.poison(p190, p191, p192, p193) -- name: poison
	local v194 = p190:owner(p191)
	if v194 and v194.id == 10 then
		if p191 then
			if p191.hp > 0 then
				p191 = not p191.summoned
			else
				p191 = false
			end
		end
		if p191 then
			local v195
			if p192 then
				if p192.hp > 0 then
					v195 = not p192.summoned
				else
					v195 = false
				end
			else
				v195 = p192
			end
			if v195 then
				local v196 = p192.immune
				if v196 then
					v196 = p192.immune.poison
				end
				if not v196 then
					local v197 = v194.poison[p192] or {
						["layers"] = {},
						["tick"] = p190.b.time + 1
					}
					v194.poison[p192] = v197
					if #v197.layers < 3 then
						local v198 = v197.layers
						table.insert(v198, p193 and "link" or "native")
					end
					v197.nativeEnd = p190.b.time + 5
					v197.ends = v197.nativeEnd
					return
				end
			end
		end
	end
end
local function v_u_203(p199, p200, p201) -- name: poisonHit
	local v202
	if p200 then
		if p200.hp > 0 then
			v202 = not p200.summoned
		else
			v202 = false
		end
	else
		v202 = p200
	end
	if v202 then
		p199.b:Damage(p199.u, p200, 0, false, p199.u.atk * (p199.aw and 0.2 or 0.15) * (p201 and #p201.layers or 0), "poison")
	end
end
local function v_u_216(p204, p205) -- name: spread
	-- upvalues: (copy) v_u_31
	local v206 = p204.poison[p205]
	p204.poison[p205] = nil
	if v206 and (v206.nativeEnd or v206.ends) > p204.b.time then
		local v210 = v_u_31(p204.b, p205.side, function(p207)
			local v208 = p207.immune
			if v208 then
				v208 = p207.immune.poison
			end
			return not v208
		end, function(p209)
			return -p209.hp
		end)
		if v210 then
			local v211 = p204.poison[v210] or {
				["layers"] = {},
				["tick"] = v206.tick
			}
			for _, v212 in ipairs(v206.layers) do
				if v212 ~= "native" or #v211.layers >= 3 then
					continue
				end
				local v213 = v211.layers
				table.insert(v213, "moved")
			end
			if #v211.layers > 0 then
				v211.movedEnd = v206.nativeEnd or v206.ends
				local v214 = v211.ends or 0
				local v215 = v211.movedEnd
				v211.ends = math.max(v214, v215)
				p204.poison[v210] = v211
			end
		end
	else
		return
	end
end
function v_u_1.cleanse(p217, p218) -- name: cleanse
	local v219 = p217:get(3 - p218.side, 10)
	if v219 then
		v219.poison[p218] = nil
	end
	local v220 = p217:get(3 - p218.side, 8)
	if v220 then
		v220 = v220.chill[p218]
	end
	if v220 then
		v220.count = 0
		v220.frozen = nil
	end
	local v221 = p217:get(3 - p218.side, 7)
	if v221 and v221.victim == p218 then
		v221.cut = nil
	end
end
function v_u_1.healing(p222, p223, p224, p225, p226) -- name: healing
	local v227 = p223.side
	local v228 = p222:get(3 - v227, 10)
	local v229 = p222:get(3 - v227, 7)
	local v230
	if v228 then
		local v231 = v228.poison[p223]
		v230 = (v231 and #v231.layers or 0) == 3 and (v228.aw and 0.25 or 0.2 or 0) or 0
	else
		v230 = 0
	end
	if v229 and v229.victim == p223 then
		local v232
		if v229 then
			v232 = (v229.cut or 0) > v229.b.time + 1e-7
		else
			v232 = v229
		end
		if v232 then
			local v233 = v229.aw and 0.25 or 0.18
			v230 = math.max(v230, v233)
		end
	end
	if p225 and p225.role == "healer" then
		local v234 = 1
		local v235 = p222:get(p225.side, 5)
		if v235 then
			v235 = v235.buffs[p225]
		end
		p224 = p224 * (v234 + ((not v235 or v235.expires <= p222.b.time) and 0 or v235.value))
	end
	local v236 = p222:get(v227, 11)
	if p226 and (v236 and p223.hp / p223.maxHp < 0.4) then
		p224 = p224 * (1 + (v236.aw and 0.11 or 0.08))
	end
	return p224 * (1 - v230)
end
function v_u_1.regular(p237, p238, p239, p240) -- name: regular
	local v241 = p237:owner(p238)
	local v242
	if v241 and (v241.id == 9 and v241.reserve) then
		v242 = v241.reserve
		v241.reserve = nil
		local v243
		if v241 then
			v243 = (v241.held or 0) > v241.b.time + 1e-7
		else
			v243 = v241
		end
		if v243 then
			local v244
			if v242 then
				if v242.hp > 0 then
					v244 = not v242.summoned
				else
					v244 = false
				end
			else
				v244 = v242
			end
			if v244 and (v242.hp / v242.maxHp < 1 and not v242.status.moonless) then
				local v245
				if v241 then
					v245 = (v241.careCD or 0) > v241.b.time + 1e-7
				else
					v245 = v241
				end
				local v246
				if v245 then
					v246 = false
				else
					v241.careCD = v241.b.time + 6
					v246 = true
				end
				if v246 then
					local v247 = v241.loss * (v241.aw and 0.4 or 0.3)
					local v248 = p238.atk * (v241.aw and 1.7 or 1.35)
					p240 = p240 + math.min(v247, v248)
					v241.guard = v242
					v241.guarded = p237.b.time + 2
				else
					v242 = p239
				end
			else
				v242 = p239
			end
		else
			v242 = p239
		end
	else
		v242 = p239
	end
	return v242, p240
end
local function v_u_269(p249, p_u_250) -- name: rest
	-- upvalues: (copy) v_u_31
	local v_u_251 = p249.b
	local v252 = p249.u
	if not p249.patient then
		local v253
		if p249 then
			v253 = (p249.restCD or 0) > p249.b.time + 1e-7
		else
			v253 = p249
		end
		local v256 = not v253 and v_u_31(v_u_251, v252.side, function(p254)
			-- upvalues: (copy) v_u_251, (copy) p_u_250
			local v255
			if p254.hp / p254.maxHp < 0.7 then
				v255 = v_u_251.time - (p_u_250.lost[p254] or p_u_250.since) >= 1.9999999
			else
				v255 = false
			end
			return v255
		end)
		if v256 then
			p249.patient = v256
			p249.pulse = v_u_251.time + 1
			p249.steps = 0
			p249.success = 0
			p249.restCD = v_u_251.time + 6
		end
	end
	local v257 = p249.patient
	if v257 then
		local v258
		if v257 then
			if v257.hp > 0 then
				v258 = not v257.summoned
			else
				v258 = false
			end
		else
			v258 = v257
		end
		if not v258 then
			p249.patient = nil
			return
		end
	end
	if v257 then
		local v259
		if p249 then
			v259 = (p249.pulse or 0) > p249.b.time + 1e-7
		else
			v259 = p249
		end
		if not v259 then
			local v260 = v257.maxHp * (p249.aw and 0.07 or 0.05)
			local v261 = v252.atk * (p249.aw and 0.95 or 0.75)
			local v262 = math.min(v260, v261)
			local v263
			if v257 then
				if v257.hp > 0 then
					v263 = not v257.summoned
				else
					v263 = false
				end
			else
				v263 = v257
			end
			local v264
			if v263 then
				local v265 = v257.hp
				p249.b:Heal(v257, v262, p249.u)
				v264 = v265 < v257.hp
			else
				v264 = nil
			end
			if v264 then
				p249.success = p249.success + 1
			end
			p249.steps = p249.steps + 1
			p249.pulse = p249.pulse + 1
			if p249.steps == 3 then
				if p249.success == 3 then
					local v266 = p249.aw and 7 or 5
					local v267
					if v257 then
						if v257.hp > 0 then
							v267 = not v257.summoned
						else
							v267 = false
						end
					else
						v267 = v257
					end
					if v267 and not (v257.status.seal or v257.status.despair) then
						local v268 = v257.energy + v266
						v257.energy = math.min(100, v268)
					end
				end
				p249.patient = nil
			end
		end
	end
end
function v_u_1.tick(p270) -- name: tick
	-- upvalues: (copy) v_u_113, (copy) v_u_22, (copy) v_u_12, (copy) v_u_203, (copy) v_u_269, (copy) v_u_130, (copy) v_u_89
	local v271 = p270.b
	for _, v272 in ipairs(p270.ordered) do
		local v273 = v272.u
		local v274 = v272.id
		local v275
		if v273 then
			if v273.hp > 0 then
				v275 = not v273.summoned
			else
				v275 = false
			end
		else
			v275 = v273
		end
		if not v275 then
			continue
		end
		local v276, v277, v278, v279, v280, v281, v282, v283, v284, v285, v286, v287, v288, v366, v290, v291, v292, v293, v294, v295, v296, v297
		if v274 == 1 then
			local v298
			if v272 then
				v298 = (v272.nextAnimal or 0) > v272.b.time + 1e-7
			else
				v298 = v272
			end
			if v298 then
				if v274 == 6 then
					if v272 then
						v276 = (v272.produce or 0) > v272.b.time + 1e-7
					else
						v276 = v272
					end
					if v276 then
						if v274 == 8 then
							for v336, v337 in ipairs((v_u_22(v271, 3 - v273.side))) do
								v277 = v272.chill[v337]
								if not v277 or (not v277.frozen or v337.status.freeze == v277.frozen) then
									continue
								end
								v277.frozen = nil
							end
						else
							if v274 == 9 then
								goto l46
							end
							if v274 == 10 then
								for v358, v359 in ipairs((v_u_22(v271, 3 - v273.side))) do
									v278 = v272.poison[v359]
									if not v278 then
										continue
									end
									if v278.tick <= v271.time + 1e-7 and v278.tick <= v278.ends + 1e-7 then
										v278.tick = v278.tick + 1
										v_u_203(v272, v359, v278)
									end
									for v360 = #v278.layers, 1, -1 do
										v279 = v278.layers[v360] == "moved" and v278.movedEnd or v278.nativeEnd
										if not v279 or v279 > v271.time + 1e-7 then
											continue
										end
										table.remove(v278.layers, v360)
									end
									if #v278.layers ~= 0 then
										break
									end
									v272.poison[v359] = nil
								end
							elseif v274 == 11 then
								v_u_269(v272, p270)
							elseif v274 == 16 and v272.fast then
								if v272 then
									v280 = (v272.fast or 0) > v272.b.time + 1e-7
								else
									v280 = v272
								end
								if v280 then
									if v274 ~= 17 then
										goto l84
									end
									if v272.zoneEnd then
										if v272 then
											v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
										else
											v281 = v272
										end
										if not v281 then
											v272.zoneEnd = nil
											v282 = v273.side
											v283 = (1 / 0)
											v284 = nil
											for v364, v365 in ipairs((v_u_22(v271, v282))) do
												v285 = v_u_12(v365)
												if v285 >= v283 then
													continue
												end
												v284 = v365
												v283 = v285
											end
											v286 = v273.atk * (v272.aw and 1.05 or 0.8)
											if v284 then
												if v284.hp > 0 then
													v287 = not v284.summoned
												else
													v287 = false
												end
											else
												v287 = v284
											end
											if v287 then
												v288 = v284.hp
												v272.b:Heal(v284, v286, v272.u)
												local v366 = v288 < v284.hp
											end
										end
									end
									if v271.time < v272.zoneCD + 8 - 1e-7 then
										continue
									end
									v_u_130(v272, v271:Target(v273))
								else
									v272.fast = nil
									v272.extra = true
								end
							elseif v274 == 17 then
								if v272.zoneEnd then
									if v272 then
										v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
									else
										v281 = v272
									end
									if not v281 then
										v272.zoneEnd = nil
										v282 = v273.side
										v283 = (1 / 0)
										v284 = nil
										for v364, v365 in ipairs((v_u_22(v271, v282))) do
											v285 = v_u_12(v365)
											if v285 >= v283 then
												continue
											end
											v284 = v365
											v283 = v285
										end
										v286 = v273.atk * (v272.aw and 1.05 or 0.8)
										if v284 then
											if v284.hp > 0 then
												v287 = not v284.summoned
											else
												v287 = false
											end
										else
											v287 = v284
										end
										if v287 then
											v288 = v284.hp
											v272.b:Heal(v284, v286, v272.u)
											local v366 = v288 < v284.hp
										end
									end
								end
								if v271.time < v272.zoneCD + 8 - 1e-7 then
									continue
								end
								v_u_130(v272, v271:Target(v273))
							else
								::l84::
								if v274 == 19 and not v272.awaitOpening then
									if v272 then
										v290 = (v272.salvo or 0) > v272.b.time + 1e-7
									else
										v290 = v272
									end
									if v290 then
										if v274 ~= 20 then
											continue
										end
										if v272 then
											v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
										else
											v291 = v272
										end
										if v291 then
											continue
										end
										v_u_89(v272)
									else
										p270:salvo(v272)
									end
								else
									if v274 ~= 20 then
										continue
									end
									if v272 then
										v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
									else
										v291 = v272
									end
									if v291 then
										continue
									end
									v_u_89(v272)
								end
							end
						end
					else
						v272.produce = v272.produce + (v272.aw and 5 or 6)
						if v272.food < 2 then
							v272.food = v272.food + 1
						else
							v292 = v273.side
							v293 = (1 / 0)
							v294 = nil
							for v334, v335 in ipairs((v_u_22(v271, v292))) do
								v295 = v_u_12(v335)
								if v295 >= v293 then
									continue
								end
								v294 = v335
								v293 = v295
							end
							v296 = v294.maxHp * (v272.aw and 0.05 or 0.04)
							if v294 then
								if v294.hp > 0 then
									v297 = not v294.summoned
								else
									v297 = false
								end
							else
								v297 = v294
							end
							if not v297 then
								break
							end
							v272.b:Status(v294, "shield", v272.u, 3, v296 / v294.maxHp, nil, v272.id)
						end
					end
				elseif v274 == 8 then
					for v336, v337 in ipairs((v_u_22(v271, 3 - v273.side))) do
						v277 = v272.chill[v337]
						if not v277 or (not v277.frozen or v337.status.freeze == v277.frozen) then
							continue
						end
						v277.frozen = nil
					end
				else
					if v274 == 9 then
						goto l46
					end
					if v274 == 10 then
						for v358, v359 in ipairs((v_u_22(v271, 3 - v273.side))) do
							v278 = v272.poison[v359]
							if not v278 then
								continue
							end
							if v278.tick <= v271.time + 1e-7 and v278.tick <= v278.ends + 1e-7 then
								v278.tick = v278.tick + 1
								v_u_203(v272, v359, v278)
							end
							for v360 = #v278.layers, 1, -1 do
								v279 = v278.layers[v360] == "moved" and v278.movedEnd or v278.nativeEnd
								if not v279 or v279 > v271.time + 1e-7 then
									continue
								end
								table.remove(v278.layers, v360)
							end
							if #v278.layers ~= 0 then
								break
							end
							v272.poison[v359] = nil
						end
					elseif v274 == 11 then
						v_u_269(v272, p270)
					elseif v274 == 16 and v272.fast then
						if v272 then
							v280 = (v272.fast or 0) > v272.b.time + 1e-7
						else
							v280 = v272
						end
						if v280 then
							if v274 ~= 17 then
								goto l84
							end
							if v272.zoneEnd then
								if v272 then
									v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
								else
									v281 = v272
								end
								if not v281 then
									v272.zoneEnd = nil
									v282 = v273.side
									v283 = (1 / 0)
									v284 = nil
									for v364, v365 in ipairs((v_u_22(v271, v282))) do
										v285 = v_u_12(v365)
										if v285 >= v283 then
											continue
										end
										v284 = v365
										v283 = v285
									end
									v286 = v273.atk * (v272.aw and 1.05 or 0.8)
									if v284 then
										if v284.hp > 0 then
											v287 = not v284.summoned
										else
											v287 = false
										end
									else
										v287 = v284
									end
									if v287 then
										v288 = v284.hp
										v272.b:Heal(v284, v286, v272.u)
										local v366 = v288 < v284.hp
									end
								end
							end
							if v271.time < v272.zoneCD + 8 - 1e-7 then
								continue
							end
							v_u_130(v272, v271:Target(v273))
						else
							v272.fast = nil
							v272.extra = true
						end
					elseif v274 == 17 then
						if v272.zoneEnd then
							if v272 then
								v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
							else
								v281 = v272
							end
							if not v281 then
								v272.zoneEnd = nil
								v282 = v273.side
								v283 = (1 / 0)
								v284 = nil
								for v364, v365 in ipairs((v_u_22(v271, v282))) do
									v285 = v_u_12(v365)
									if v285 >= v283 then
										continue
									end
									v284 = v365
									v283 = v285
								end
								v286 = v273.atk * (v272.aw and 1.05 or 0.8)
								if v284 then
									if v284.hp > 0 then
										v287 = not v284.summoned
									else
										v287 = false
									end
								else
									v287 = v284
								end
								if v287 then
									v288 = v284.hp
									v272.b:Heal(v284, v286, v272.u)
									local v366 = v288 < v284.hp
								end
							end
						end
						if v271.time < v272.zoneCD + 8 - 1e-7 then
							continue
						end
						v_u_130(v272, v271:Target(v273))
					else
						::l84::
						if v274 == 19 and not v272.awaitOpening then
							if v272 then
								v290 = (v272.salvo or 0) > v272.b.time + 1e-7
							else
								v290 = v272
							end
							if v290 then
								if v274 ~= 20 then
									continue
								end
								if v272 then
									v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
								else
									v291 = v272
								end
								if v291 then
									continue
								end
								v_u_89(v272)
							else
								p270:salvo(v272)
							end
						else
							if v274 ~= 20 then
								continue
							end
							if v272 then
								v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
							else
								v291 = v272
							end
							if v291 then
								continue
							end
							v_u_89(v272)
						end
					end
				end
			else
				v_u_113(v272)
			end
		elseif v274 == 6 then
			if v272 then
				v276 = (v272.produce or 0) > v272.b.time + 1e-7
			else
				v276 = v272
			end
			if v276 then
				if v274 == 8 then
					for v336, v337 in ipairs((v_u_22(v271, 3 - v273.side))) do
						v277 = v272.chill[v337]
						if not v277 or (not v277.frozen or v337.status.freeze == v277.frozen) then
							continue
						end
						v277.frozen = nil
					end
				else
					if v274 == 9 then
						goto l46
					end
					if v274 == 10 then
						for v358, v359 in ipairs((v_u_22(v271, 3 - v273.side))) do
							v278 = v272.poison[v359]
							if not v278 then
								continue
							end
							if v278.tick <= v271.time + 1e-7 and v278.tick <= v278.ends + 1e-7 then
								v278.tick = v278.tick + 1
								v_u_203(v272, v359, v278)
							end
							for v360 = #v278.layers, 1, -1 do
								v279 = v278.layers[v360] == "moved" and v278.movedEnd or v278.nativeEnd
								if not v279 or v279 > v271.time + 1e-7 then
									continue
								end
								table.remove(v278.layers, v360)
							end
							if #v278.layers ~= 0 then
								break
							end
							v272.poison[v359] = nil
						end
					elseif v274 == 11 then
						v_u_269(v272, p270)
					elseif v274 == 16 and v272.fast then
						if v272 then
							v280 = (v272.fast or 0) > v272.b.time + 1e-7
						else
							v280 = v272
						end
						if v280 then
							if v274 ~= 17 then
								goto l84
							end
							if v272.zoneEnd then
								if v272 then
									v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
								else
									v281 = v272
								end
								if not v281 then
									v272.zoneEnd = nil
									v282 = v273.side
									v283 = (1 / 0)
									v284 = nil
									for v364, v365 in ipairs((v_u_22(v271, v282))) do
										v285 = v_u_12(v365)
										if v285 >= v283 then
											continue
										end
										v284 = v365
										v283 = v285
									end
									v286 = v273.atk * (v272.aw and 1.05 or 0.8)
									if v284 then
										if v284.hp > 0 then
											v287 = not v284.summoned
										else
											v287 = false
										end
									else
										v287 = v284
									end
									if v287 then
										v288 = v284.hp
										v272.b:Heal(v284, v286, v272.u)
										local v366 = v288 < v284.hp
									end
								end
							end
							if v271.time < v272.zoneCD + 8 - 1e-7 then
								continue
							end
							v_u_130(v272, v271:Target(v273))
						else
							v272.fast = nil
							v272.extra = true
						end
					elseif v274 == 17 then
						if v272.zoneEnd then
							if v272 then
								v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
							else
								v281 = v272
							end
							if not v281 then
								v272.zoneEnd = nil
								v282 = v273.side
								v283 = (1 / 0)
								v284 = nil
								for v364, v365 in ipairs((v_u_22(v271, v282))) do
									v285 = v_u_12(v365)
									if v285 >= v283 then
										continue
									end
									v284 = v365
									v283 = v285
								end
								v286 = v273.atk * (v272.aw and 1.05 or 0.8)
								if v284 then
									if v284.hp > 0 then
										v287 = not v284.summoned
									else
										v287 = false
									end
								else
									v287 = v284
								end
								if v287 then
									v288 = v284.hp
									v272.b:Heal(v284, v286, v272.u)
									local v366 = v288 < v284.hp
								end
							end
						end
						if v271.time < v272.zoneCD + 8 - 1e-7 then
							continue
						end
						v_u_130(v272, v271:Target(v273))
					else
						::l84::
						if v274 == 19 and not v272.awaitOpening then
							if v272 then
								v290 = (v272.salvo or 0) > v272.b.time + 1e-7
							else
								v290 = v272
							end
							if v290 then
								if v274 ~= 20 then
									continue
								end
								if v272 then
									v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
								else
									v291 = v272
								end
								if v291 then
									continue
								end
								v_u_89(v272)
							else
								p270:salvo(v272)
							end
						else
							if v274 ~= 20 then
								continue
							end
							if v272 then
								v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
							else
								v291 = v272
							end
							if v291 then
								continue
							end
							v_u_89(v272)
						end
					end
				end
			else
				v272.produce = v272.produce + (v272.aw and 5 or 6)
				if v272.food < 2 then
					v272.food = v272.food + 1
				else
					v292 = v273.side
					v293 = (1 / 0)
					v294 = nil
					for v334, v335 in ipairs((v_u_22(v271, v292))) do
						v295 = v_u_12(v335)
						if v295 >= v293 then
							continue
						end
						v294 = v335
						v293 = v295
					end
					v296 = v294.maxHp * (v272.aw and 0.05 or 0.04)
					if v294 then
						if v294.hp > 0 then
							v297 = not v294.summoned
						else
							v297 = false
						end
					else
						v297 = v294
					end
					if not v297 then
						break
					end
					v272.b:Status(v294, "shield", v272.u, 3, v296 / v294.maxHp, nil, v272.id)
				end
			end
		elseif v274 == 8 then
			for v336, v337 in ipairs((v_u_22(v271, 3 - v273.side))) do
				v277 = v272.chill[v337]
				if not v277 or (not v277.frozen or v337.status.freeze == v277.frozen) then
					continue
				end
				v277.frozen = nil
			end
		elseif v274 == 9 then
			::l46::
			local v338
			if v272 then
				v338 = (v272.held or 0) > v272.b.time + 1e-7
			else
				v338 = v272
			end
			if v338 then
				if v272.reserve then
					local v339 = v272.reserve
					if v339.hp / v339.maxHp >= 1 then
						v272.reserve = nil
					elseif v274 == 10 then
						for v358, v359 in ipairs((v_u_22(v271, 3 - v273.side))) do
							v278 = v272.poison[v359]
							if not v278 then
								continue
							end
							if v278.tick <= v271.time + 1e-7 and v278.tick <= v278.ends + 1e-7 then
								v278.tick = v278.tick + 1
								v_u_203(v272, v359, v278)
							end
							for v360 = #v278.layers, 1, -1 do
								v279 = v278.layers[v360] == "moved" and v278.movedEnd or v278.nativeEnd
								if not v279 or v279 > v271.time + 1e-7 then
									continue
								end
								table.remove(v278.layers, v360)
							end
							if #v278.layers ~= 0 then
								break
							end
							v272.poison[v359] = nil
						end
					elseif v274 == 11 then
						v_u_269(v272, p270)
					elseif v274 == 16 and v272.fast then
						if v272 then
							v280 = (v272.fast or 0) > v272.b.time + 1e-7
						else
							v280 = v272
						end
						if v280 then
							if v274 ~= 17 then
								goto l84
							end
							if v272.zoneEnd then
								if v272 then
									v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
								else
									v281 = v272
								end
								if not v281 then
									v272.zoneEnd = nil
									v282 = v273.side
									v283 = (1 / 0)
									v284 = nil
									for v364, v365 in ipairs((v_u_22(v271, v282))) do
										v285 = v_u_12(v365)
										if v285 >= v283 then
											continue
										end
										v284 = v365
										v283 = v285
									end
									v286 = v273.atk * (v272.aw and 1.05 or 0.8)
									if v284 then
										if v284.hp > 0 then
											v287 = not v284.summoned
										else
											v287 = false
										end
									else
										v287 = v284
									end
									if v287 then
										v288 = v284.hp
										v272.b:Heal(v284, v286, v272.u)
										local v366 = v288 < v284.hp
									end
								end
							end
							if v271.time < v272.zoneCD + 8 - 1e-7 then
								continue
							end
							v_u_130(v272, v271:Target(v273))
						else
							v272.fast = nil
							v272.extra = true
						end
					elseif v274 == 17 then
						if v272.zoneEnd then
							if v272 then
								v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
							else
								v281 = v272
							end
							if not v281 then
								v272.zoneEnd = nil
								v282 = v273.side
								v283 = (1 / 0)
								v284 = nil
								for v364, v365 in ipairs((v_u_22(v271, v282))) do
									v285 = v_u_12(v365)
									if v285 >= v283 then
										continue
									end
									v284 = v365
									v283 = v285
								end
								v286 = v273.atk * (v272.aw and 1.05 or 0.8)
								if v284 then
									if v284.hp > 0 then
										v287 = not v284.summoned
									else
										v287 = false
									end
								else
									v287 = v284
								end
								if v287 then
									v288 = v284.hp
									v272.b:Heal(v284, v286, v272.u)
									local v366 = v288 < v284.hp
								end
							end
						end
						if v271.time < v272.zoneCD + 8 - 1e-7 then
							continue
						end
						v_u_130(v272, v271:Target(v273))
					else
						::l84::
						if v274 == 19 and not v272.awaitOpening then
							if v272 then
								v290 = (v272.salvo or 0) > v272.b.time + 1e-7
							else
								v290 = v272
							end
							if v290 then
								if v274 ~= 20 then
									continue
								end
								if v272 then
									v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
								else
									v291 = v272
								end
								if v291 then
									continue
								end
								v_u_89(v272)
							else
								p270:salvo(v272)
							end
						else
							if v274 ~= 20 then
								continue
							end
							if v272 then
								v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
							else
								v291 = v272
							end
							if v291 then
								continue
							end
							v_u_89(v272)
						end
					end
				elseif v274 == 10 then
					for v358, v359 in ipairs((v_u_22(v271, 3 - v273.side))) do
						v278 = v272.poison[v359]
						if not v278 then
							continue
						end
						if v278.tick <= v271.time + 1e-7 and v278.tick <= v278.ends + 1e-7 then
							v278.tick = v278.tick + 1
							v_u_203(v272, v359, v278)
						end
						for v360 = #v278.layers, 1, -1 do
							v279 = v278.layers[v360] == "moved" and v278.movedEnd or v278.nativeEnd
							if not v279 or v279 > v271.time + 1e-7 then
								continue
							end
							table.remove(v278.layers, v360)
						end
						if #v278.layers ~= 0 then
							break
						end
						v272.poison[v359] = nil
					end
				elseif v274 == 11 then
					v_u_269(v272, p270)
				elseif v274 == 16 and v272.fast then
					if v272 then
						v280 = (v272.fast or 0) > v272.b.time + 1e-7
					else
						v280 = v272
					end
					if v280 then
						if v274 ~= 17 then
							goto l84
						end
						if v272.zoneEnd then
							if v272 then
								v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
							else
								v281 = v272
							end
							if not v281 then
								v272.zoneEnd = nil
								v282 = v273.side
								v283 = (1 / 0)
								v284 = nil
								for v364, v365 in ipairs((v_u_22(v271, v282))) do
									v285 = v_u_12(v365)
									if v285 >= v283 then
										continue
									end
									v284 = v365
									v283 = v285
								end
								v286 = v273.atk * (v272.aw and 1.05 or 0.8)
								if v284 then
									if v284.hp > 0 then
										v287 = not v284.summoned
									else
										v287 = false
									end
								else
									v287 = v284
								end
								if v287 then
									v288 = v284.hp
									v272.b:Heal(v284, v286, v272.u)
									local v366 = v288 < v284.hp
								end
							end
						end
						if v271.time < v272.zoneCD + 8 - 1e-7 then
							continue
						end
						v_u_130(v272, v271:Target(v273))
					else
						v272.fast = nil
						v272.extra = true
					end
				elseif v274 == 17 then
					if v272.zoneEnd then
						if v272 then
							v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
						else
							v281 = v272
						end
						if not v281 then
							v272.zoneEnd = nil
							v282 = v273.side
							v283 = (1 / 0)
							v284 = nil
							for v364, v365 in ipairs((v_u_22(v271, v282))) do
								v285 = v_u_12(v365)
								if v285 >= v283 then
									continue
								end
								v284 = v365
								v283 = v285
							end
							v286 = v273.atk * (v272.aw and 1.05 or 0.8)
							if v284 then
								if v284.hp > 0 then
									v287 = not v284.summoned
								else
									v287 = false
								end
							else
								v287 = v284
							end
							if v287 then
								v288 = v284.hp
								v272.b:Heal(v284, v286, v272.u)
								local v366 = v288 < v284.hp
							end
						end
					end
					if v271.time < v272.zoneCD + 8 - 1e-7 then
						continue
					end
					v_u_130(v272, v271:Target(v273))
				else
					::l84::
					if v274 == 19 and not v272.awaitOpening then
						if v272 then
							v290 = (v272.salvo or 0) > v272.b.time + 1e-7
						else
							v290 = v272
						end
						if v290 then
							if v274 ~= 20 then
								continue
							end
							if v272 then
								v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
							else
								v291 = v272
							end
							if v291 then
								continue
							end
							v_u_89(v272)
						else
							p270:salvo(v272)
						end
					else
						if v274 ~= 20 then
							continue
						end
						if v272 then
							v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
						else
							v291 = v272
						end
						if v291 then
							continue
						end
						v_u_89(v272)
					end
				end
			else
				v272.reserve = nil
			end
		elseif v274 == 10 then
			for v358, v359 in ipairs((v_u_22(v271, 3 - v273.side))) do
				v278 = v272.poison[v359]
				if not v278 then
					continue
				end
				if v278.tick <= v271.time + 1e-7 and v278.tick <= v278.ends + 1e-7 then
					v278.tick = v278.tick + 1
					v_u_203(v272, v359, v278)
				end
				for v360 = #v278.layers, 1, -1 do
					v279 = v278.layers[v360] == "moved" and v278.movedEnd or v278.nativeEnd
					if not v279 or v279 > v271.time + 1e-7 then
						continue
					end
					table.remove(v278.layers, v360)
				end
				if #v278.layers ~= 0 then
					break
				end
				v272.poison[v359] = nil
			end
		elseif v274 == 11 then
			v_u_269(v272, p270)
		elseif v274 == 16 and v272.fast then
			if v272 then
				v280 = (v272.fast or 0) > v272.b.time + 1e-7
			else
				v280 = v272
			end
			if v280 then
				if v274 ~= 17 then
					goto l84
				end
				if v272.zoneEnd then
					if v272 then
						v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
					else
						v281 = v272
					end
					if not v281 then
						v272.zoneEnd = nil
						v282 = v273.side
						v283 = (1 / 0)
						v284 = nil
						for v364, v365 in ipairs((v_u_22(v271, v282))) do
							v285 = v_u_12(v365)
							if v285 >= v283 then
								continue
							end
							v284 = v365
							v283 = v285
						end
						v286 = v273.atk * (v272.aw and 1.05 or 0.8)
						if v284 then
							if v284.hp > 0 then
								v287 = not v284.summoned
							else
								v287 = false
							end
						else
							v287 = v284
						end
						if v287 then
							v288 = v284.hp
							v272.b:Heal(v284, v286, v272.u)
							local v366 = v288 < v284.hp
						end
					end
				end
				if v271.time < v272.zoneCD + 8 - 1e-7 then
					continue
				end
				v_u_130(v272, v271:Target(v273))
			else
				v272.fast = nil
				v272.extra = true
			end
		elseif v274 == 17 then
			if v272.zoneEnd then
				if v272 then
					v281 = (v272.zoneEnd or 0) > v272.b.time + 1e-7
				else
					v281 = v272
				end
				if not v281 then
					v272.zoneEnd = nil
					v282 = v273.side
					v283 = (1 / 0)
					v284 = nil
					for v364, v365 in ipairs((v_u_22(v271, v282))) do
						v285 = v_u_12(v365)
						if v285 >= v283 then
							continue
						end
						v284 = v365
						v283 = v285
					end
					v286 = v273.atk * (v272.aw and 1.05 or 0.8)
					if v284 then
						if v284.hp > 0 then
							v287 = not v284.summoned
						else
							v287 = false
						end
					else
						v287 = v284
					end
					if v287 then
						v288 = v284.hp
						v272.b:Heal(v284, v286, v272.u)
						local v366 = v288 < v284.hp
					end
				end
			end
			if v271.time < v272.zoneCD + 8 - 1e-7 then
				continue
			end
			v_u_130(v272, v271:Target(v273))
		else
			::l84::
			if v274 == 19 and not v272.awaitOpening then
				if v272 then
					v290 = (v272.salvo or 0) > v272.b.time + 1e-7
				else
					v290 = v272
				end
				if v290 then
					if v274 ~= 20 then
						continue
					end
					if v272 then
						v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
					else
						v291 = v272
					end
					if v291 then
						continue
					end
					v_u_89(v272)
				else
					p270:salvo(v272)
				end
			else
				if v274 ~= 20 then
					continue
				end
				if v272 then
					v291 = (v272.nextMark or 0) > v272.b.time + 1e-7
				else
					v291 = v272
				end
				if v291 then
					continue
				end
				v_u_89(v272)
			end
		end
	end
end
function v_u_1.expires(p367, p368, p369, p370) -- name: expires
	if p369 == "freeze" then
		if p367.b.ud1Gear then
			p367.b.ud1Gear:thawTarget(p368)
		end
		local v371 = p367:get(3 - p368.side, 8)
		local v372
		if v371 then
			v372 = v371.chill[p368]
		else
			v372 = v371
		end
		if v372 and (v372.frozen == p370 and v371.aw) then
			v372.frozen = nil
			v372.thaw = p367.b.time + 3
		end
	end
end
local function v_u_383(p373, p374) -- name: freeze
	local v375
	if p374 then
		if p374.hp > 0 then
			v375 = not p374.summoned
		else
			v375 = false
		end
	else
		v375 = p374
	end
	if v375 then
		local v376 = p373.b
		local v377 = p373.u
		local v378 = p373.chill[p374] or {
			["count"] = 0
		}
		p373.chill[p374] = v378
		if (v378.cd or 0) > v376.time then
			return
		else
			v378.count = (v378.ends or 0) > v376.time and (v378.count + 1 or 1) or 1
			v378.ends = v376.time + 5
			if v378.count < 3 then
				local v379 = (p373.aw and 0.06 or 0.05) * v378.count
				if not p374.status.slow or p374.status.slow.v <= v379 then
					v376:Status(p374, "slow", v377, 5, v379)
				end
			else
				v378.count = 0
				v378.cd = v376.time + 6
				if p374.status.slow and p374.status.slow.source == v377.id then
					p374.status.slow = nil
				end
				if not (p374.status.freeze or (p374.status.timestop or p374.status.stun)) then
					v376:Status(p374, "freeze", v377, p373.aw and 1.2 or 1)
					if p374.status.freeze then
						v378.frozen = p374.status.freeze
						return
					end
				end
				local v380 = p373.aw and 1.05 or 0.8
				local v381
				if v377 then
					if v377.hp > 0 then
						v381 = not v377.summoned
					else
						v381 = false
					end
				else
					v381 = v377
				end
				if v381 then
					local v382
					if p374 then
						if p374.hp > 0 then
							v382 = not p374.summoned
						else
							v382 = false
						end
					else
						v382 = p374
					end
					if v382 and v377.side ~= p374.side then
						v376:Damage(v377, p374, 0, false, v377.atk * v380, "ud1")
						local _ = p374.hp <= 0
						return
					end
				end
			end
		end
	else
		return
	end
end
local function v_u_407(p_u_384) -- name: relay
	-- upvalues: (copy) v_u_22, (copy) v_u_31, (copy) v_u_12
	local v385 = p_u_384.b
	local v_u_386 = p_u_384.u
	local v387 = v_u_22(v385, v_u_386.side)
	local v_u_388 = #v387 == 1
	local function v391(p389) -- name: valid
		-- upvalues: (copy) v_u_388, (copy) v_u_386, (copy) p_u_384
		local v390
		if v_u_388 or p389 ~= v_u_386 then
			v390 = not p_u_384.relay[p389]
		else
			v390 = false
		end
		return v390
	end
	local function v393(p392) -- name: score
		return -p392.energy
	end
	local v394 = v_u_31(v385, v_u_386.side, v391, v393)
	if not v394 then
		p_u_384.relay = {}
		v394 = v_u_31(v385, v_u_386.side, v391, v393)
	end
	if v394 then
		p_u_384.relay[v394] = true
		local v395 = p_u_384.aw and 0.15 or 0.12
		local v396
		if v394.role == "tank" then
			v396 = p_u_384.aw and 0.13 or 0.1
		elseif v394.role == "healer" then
			v396 = p_u_384.aw and 0.18 or 0.15
		else
			v396 = v394.role == "support" and (p_u_384.aw and 0.2 or 0.15) or v395
		end
		p_u_384.buffs[v394] = {
			["value"] = v396,
			["expires"] = v385.time + 5
		}
		if not v_u_31(v385, v_u_386.side, v391) then
			local v397 = 0
			for _, v398 in ipairs(v387) do
				if not p_u_384.relay[v398] then
					continue
				end
				v397 = v397 + 1
			end
			if v397 >= 2 then
				local v399 = v_u_386.side
				local v400 = (1 / 0)
				local v401 = nil
				for _, v402 in ipairs((v_u_22(v385, v399))) do
					local v403 = v_u_12(v402)
					if v403 >= v400 then
						continue
					end
					v401 = v402
					v400 = v403
				end
				local v404 = v_u_386.atk * (p_u_384.aw and 1.05 or 0.8)
				local v405
				if v401 then
					if v401.hp > 0 then
						v405 = not v401.summoned
					else
						v405 = false
					end
				else
					v405 = v401
				end
				if v405 then
					local v406 = v401.hp
					p_u_384.b:Heal(v401, v404, p_u_384.u)
					local _ = v406 < v401.hp
				end
			end
			p_u_384.relay = {}
		end
	end
end
local function v_u_414(p408, p409) -- name: refine
	local v410
	if p408 then
		v410 = (p408.stealCD or 0) > p408.b.time + 1e-7
	else
		v410 = p408
	end
	if not v410 then
		local v411 = p409.status.might
		if v411 and (not v411.phase and (not v411.passive and (not v411.locked and v411.removable ~= false))) then
			p409.status.might = nil
			local v412 = v411.v
			local v413 = p408.aw and 0.19 or 0.15
			p408.atk = math.min(v412, v413)
			p408.victim = p409
			p408.cut = p408.b.time + 3
		else
			p408.misses = (p408.misses or 0) + 1
			if p408.misses < 4 then
				return
			end
			p408.atk = p408.aw and 0.09 or 0.07
		end
		p408.misses = 0
		p408.stealCD = p408.b.time + 6
		p408.powered = p408.b.time + 5
		p408.extended = false
	end
end
function v_u_1.salvo(_, p415) -- name: salvo
	-- upvalues: (copy) v_u_22
	local v416
	if p415 then
		v416 = (p415.salvo or 0) > p415.b.time + 1e-7
	else
		v416 = p415
	end
	if not v416 then
		p415.awaitOpening = false
		local v417 = p415.u
		local v418 = p415.b
		p415.lastSalvo = v418.time
		p415.salvo = v418.time + 12
		p415.accelerated = false
		local v419 = v_u_22(v418, 3 - v417.side)
		local v420 = #v419 == 1 and (p415.aw and 1.3 or 1) or (p415.aw and 0.8 or 0.6)
		local v421 = #v419
		local v422 = false
		for v423 = 1, math.min(v421, 4) do
			local v424 = v419[v423]
			local v425
			if v417 then
				if v417.hp > 0 then
					v425 = not v417.summoned
				else
					v425 = false
				end
			else
				v425 = v417
			end
			local v426
			if v425 then
				local v427
				if v424 then
					if v424.hp > 0 then
						v427 = not v424.summoned
					else
						v427 = false
					end
				else
					v427 = v424
				end
				if v427 and v417.side ~= v424.side then
					v418:Damage(v417, v424, 0, false, v417.atk * v420, "ud1")
					v426 = v424.hp <= 0
				else
					v426 = nil
				end
			else
				v426 = nil
			end
			if not v426 then
				continue
			end
			v422 = true
		end
		if v422 then
			local v428 = p415.aw and 7 or 5
			local v429
			if v417 then
				if v417.hp > 0 then
					v429 = not v417.summoned
				else
					v429 = false
				end
			else
				v429 = v417
			end
			if v429 and not (v417.status.seal or v417.status.despair) then
				local v430 = v417.energy + v428
				v417.energy = math.min(100, v430)
			end
		end
	end
end
local function v_u_446(p431, p432) -- name: wind
	-- upvalues: (copy) v_u_22
	local v433 = p431.u
	local v434 = p431.b
	local v435 = 0
	for _, v436 in ipairs((v_u_22(v434, p432.side))) do
		if v436.slot <= p432.slot then
			continue
		end
		v435 = v435 + 1
		local v437 = v435 == 1 and (p431.aw and 0.6 or 0.45) or (p431.aw and 0.35 or 0.25)
		local v438
		if v433 then
			if v433.hp > 0 then
				v438 = not v433.summoned
			else
				v438 = false
			end
		else
			v438 = v433
		end
		if v438 then
			local v439
			if v436 then
				if v436.hp > 0 then
					v439 = not v436.summoned
				else
					v439 = false
				end
			else
				v439 = v436
			end
			if v439 and v433.side ~= v436.side then
				v434:Damage(v433, v436, 0, false, v433.atk * v437, "ud1")
				local _ = v436.hp <= 0
			end
		end
		if v435 ~= 2 then
			continue
		end
		local v440
		if v436 then
			if v436.hp > 0 then
				v440 = not v436.summoned
			else
				v440 = false
			end
		else
			v440 = v436
		end
		if v440 then
			local v441
			if p431 then
				v441 = (p431.slowCD or 0) > p431.b.time + 1e-7
			else
				v441 = p431
			end
			local v442
			if v441 then
				v442 = false
			else
				p431.slowCD = p431.b.time + 6
				v442 = true
			end
			if v442 then
				v434:Status(v436, "slow", v433, 2, p431.aw and 0.2 or 0.15)
			end
		end
	end
	if v435 == 0 then
		local v443 = p431.aw and 0.25 or 0.18
		local v444
		if v433 then
			if v433.hp > 0 then
				v444 = not v433.summoned
			else
				v444 = false
			end
		else
			v444 = v433
		end
		if v444 then
			local v445
			if p432 then
				if p432.hp > 0 then
					v445 = not p432.summoned
				else
					v445 = false
				end
			else
				v445 = p432
			end
			if v445 and v433.side ~= p432.side then
				v434:Damage(v433, p432, 0, false, v433.atk * v443, "ud1")
				local _ = p432.hp <= 0
				return
			end
		end
	end
end
function v_u_1.target(p447, p448, p449, p450) -- name: target
	-- upvalues: (copy) v_u_22, (copy) v_u_12
	local v451 = p447:owner(p448)
	if v451 and v451.id == 13 then
		local v452
		if v451 then
			v452 = (v451.aimCD or 0) > v451.b.time + 1e-7
		else
			v452 = v451
		end
		if not v452 then
			v451.aim = nil
			if not v451.foe then
				local v453
				if v451 then
					v453 = (v451.fallback or 0) > v451.b.time + 1e-7
				else
					v453 = v451
				end
				if v453 then
					return p449
				end
			end
			local v454 = v451.foe
			if v454 then
				if v454.hp > 0 then
					v454 = not v454.summoned
				else
					v454 = false
				end
			end
			local v455 = v454 and v451.foe
			if not v455 then
				local v456 = p447.b
				local v457 = 3 - p448.side
				local function v459(p458)
					return -p458.slot
				end
				local v460 = (1 / 0)
				v455 = nil
				for _, v461 in ipairs((v_u_22(v456, v457))) do
					local v462 = (v459 or v_u_12)(v461)
					if v462 >= v460 then
						continue
					end
					v455 = v461
					v460 = v462
				end
			end
			if not v455 or p450 and p449 ~= v455 then
				return p449
			end
			v451.aim = v455
			return v455
		end
	end
	return p449
end
function v_u_1.normal(p463, p464, p_u_465, p466) -- name: normal
	-- upvalues: (copy) v_u_31, (copy) v_u_407, (copy) v_u_414, (copy) v_u_383, (copy) v_u_446
	local v467 = p463.b
	local v468 = p464.a
	local v469
	if v468 then
		if v468.hp > 0 then
			v469 = not v468.summoned
		else
			v469 = false
		end
	else
		v469 = v468
	end
	if v469 then
		local v470 = p463:owner(v468)
		if v470 and v470.id == 16 then
			local v471
			if v470 then
				v471 = (v470.fast or 0) > v470.b.time + 1e-7
			else
				v471 = v470
			end
			if not v471 and (p464.beats or 0) < 3 then
				p464.beats = (p464.beats or 0) + 1
				v470.beats = v470.beats + 1
				if v470.beats >= 9 then
					v470.beats = 0
					v470.fast = v467.time + 4
					if v470.aw then
						v468.status.slow = nil
					end
				end
			end
		end
		if not p464.landed then
			p464.landed = true
			if v470 then
				local v472 = v470.id
				v470.rounds = (v470.rounds or 0) + 1
				if v472 == 1 then
					v470.enemyHits = v470.lastEnemy == p_u_465 and (v470.enemyHits + 1 or 1) or 1
					v470.lastEnemy = p_u_465
					if v470.enemyHits == 4 then
						v470.enemyHits = 0
						v470.mark = p_u_465
						v470.untilMark = v467.time + 4
					end
				elseif v472 == 2 then
					if v470.counter then
						v470.counter = false
						v470.rounds = 0
						local v473 = v470.aw and 1.75 or 1.3
						if v468.ud1WaterBase and v467.mode ~= "infinite" then
							v473 = v473 * require(script.Parent.HunterRules).ElementMult("fire", p_u_465.element, nil, p_u_465.element2)
						end
						local v474
						if v468 then
							if v468.hp > 0 then
								v474 = not v468.summoned
							else
								v474 = false
							end
						else
							v474 = v468
						end
						if v474 then
							local v475
							if p_u_465 then
								if p_u_465.hp > 0 then
									v475 = not p_u_465.summoned
								else
									v475 = false
								end
							else
								v475 = p_u_465
							end
							if v475 and v468.side ~= p_u_465.side then
								v467:Damage(v468, p_u_465, 0, false, v468.atk * v473, "ud1")
								local _ = p_u_465.hp <= 0
							end
						end
						if v470.aw then
							local v476
							if p_u_465 then
								if p_u_465.hp > 0 then
									v476 = not p_u_465.summoned
								else
									v476 = false
								end
							else
								v476 = p_u_465
							end
							if v476 and (p_u_465.boss or p_u_465.elite) then
								local v477
								if v470 then
									v477 = (v470.weakenCD or 0) > v470.b.time + 1e-7
								else
									v477 = v470
								end
								local v478
								if v477 then
									v478 = false
								else
									v470.weakenCD = v470.b.time + 8
									v478 = true
								end
								if v478 then
									v467:Status(p_u_465, "weaken", v468, 2, 0.06)
								end
							end
						end
					elseif v470.rounds >= 5 then
						v470.counter = true
						v470.rounds = 0
					end
				elseif v472 == 3 then
					local v479 = v470.greed + (p466 and 2 or 1)
					if v470.aw and v479 > 5 then
						local v480
						if v470 then
							v480 = (v470.overflow or 0) > v470.b.time + 1e-7
						else
							v480 = v470
						end
						local v481
						if v480 then
							v481 = false
						else
							v470.overflow = v470.b.time + 6
							v481 = true
						end
						if v481 then
							local v482
							if v468 then
								if v468.hp > 0 then
									v482 = not v468.summoned
								else
									v482 = false
								end
							else
								v482 = v468
							end
							if v482 and not (v468.status.seal or v468.status.despair) then
								local v483 = v468.energy + 4
								v468.energy = math.min(100, v483)
							end
						end
					end
					v470.greed = math.min(5, v479)
					local v484
					if v470 then
						v484 = (v470.empower or 0) > v470.b.time + 1e-7
					else
						v484 = v470
					end
					if v484 then
						v470.empower = nil
						local v485 = v470.aw and 0.45 or 0.3
						local v486
						if v468 then
							if v468.hp > 0 then
								v486 = not v468.summoned
							else
								v486 = false
							end
						else
							v486 = v468
						end
						if v486 then
							local v487
							if p_u_465 then
								if p_u_465.hp > 0 then
									v487 = not p_u_465.summoned
								else
									v487 = false
								end
							else
								v487 = p_u_465
							end
							if v487 and v468.side ~= p_u_465.side then
								v467:Damage(v468, p_u_465, 0, false, v468.atk * v485, "ud1")
								local _ = p_u_465.hp <= 0
							end
						end
					end
					if v470.splash then
						v470.splash = false
						local v490 = v_u_31(v467, p_u_465.side, function(p488)
							-- upvalues: (copy) p_u_465
							return p488 ~= p_u_465
						end, function(p489)
							return p489.slot
						end)
						local v491
						if v468 then
							if v468.hp > 0 then
								v491 = not v468.summoned
							else
								v491 = false
							end
						else
							v491 = v468
						end
						if v491 then
							local v492
							if v490 then
								if v490.hp > 0 then
									v492 = not v490.summoned
								else
									v492 = false
								end
							else
								v492 = v490
							end
							if v492 and v468.side ~= v490.side then
								v467:Damage(v468, v490, 0, false, v468.atk * 0.55, "ud1")
								local _ = v490.hp <= 0
							end
						end
					end
				elseif v472 == 5 and v470.rounds % 3 == 0 then
					v_u_407(v470)
				elseif v472 == 7 then
					v_u_414(v470, p_u_465)
				elseif v472 == 8 then
					v_u_383(v470, p_u_465)
				elseif v472 == 10 then
					p463:poison(v468, p_u_465, false)
				elseif v472 == 13 and v470.aim == p_u_465 then
					local v493 = v470.foe == p_u_465 and (v470.aw and 1.2 or 0.9) or (v470.aw and 0.7 or 0.5)
					local v494
					if v468 then
						if v468.hp > 0 then
							v494 = not v468.summoned
						else
							v494 = false
						end
					else
						v494 = v468
					end
					if v494 then
						local v495
						if p_u_465 then
							if p_u_465.hp > 0 then
								v495 = not p_u_465.summoned
							else
								v495 = false
							end
						else
							v495 = p_u_465
						end
						if v495 and v468.side ~= p_u_465.side then
							v467:Damage(v468, p_u_465, 0, false, v468.atk * v493, "ud1")
							local _ = p_u_465.hp <= 0
						end
					end
					v470.aim = nil
					v470.foe = nil
					v470.aimCD = v467.time + 6
					v470.fallback = v467.time + 6
				elseif v472 == 15 then
					v_u_446(v470, p_u_465)
				elseif v472 == 16 and v470.extra then
					v470.extra = nil
					local v496 = p464.target
					local v497 = v470.aw and 0.75 or 0.55
					local v498
					if v468 then
						if v468.hp > 0 then
							v498 = not v468.summoned
						else
							v498 = false
						end
					else
						v498 = v468
					end
					if v498 then
						local v499
						if v496 then
							if v496.hp > 0 then
								v499 = not v496.summoned
							else
								v499 = false
							end
						else
							v499 = v496
						end
						if v499 and v468.side ~= v496.side then
							v467:Damage(v468, v496, 0, false, v468.atk * v497, "ud1")
							local _ = v496.hp <= 0
						end
					end
				elseif v472 == 19 and v470.awaitOpening then
					p463:salvo(v470)
				end
			end
			local v500 = p463:get(v468.side, 20)
			if v468.loadout then
				local v501
				if v500 then
					if v500.mark == p_u_465 then
						if v500 then
							v501 = (v500.untilMark or 0) > v500.b.time + 1e-7
						else
							v501 = v500
						end
					else
						v501 = false
					end
				else
					v501 = v500
				end
				if v501 and (not v500.users[v468] and v500.count < 4) then
					local v502
					if p_u_465 then
						if p_u_465.hp > 0 then
							v502 = not p_u_465.summoned
						else
							v502 = false
						end
					else
						v502 = p_u_465
					end
					if v502 then
						v500.users[v468] = true
						v500.count = v500.count + 1
						local v503 = v500.aw and 0.4 or 0.3
						local v504
						if v468 then
							if v468.hp > 0 then
								v504 = not v468.summoned
							else
								v504 = false
							end
						else
							v504 = v468
						end
						if v504 then
							local v505
							if p_u_465 then
								if p_u_465.hp > 0 then
									v505 = not p_u_465.summoned
								else
									v505 = false
								end
							else
								v505 = p_u_465
							end
							if v505 and v468.side ~= p_u_465.side then
								v467:Damage(v468, p_u_465, 0, false, v468.atk * v503, "ud1")
								local _ = p_u_465.hp <= 0
								return
							end
						end
					end
				end
			end
		end
	else
		return
	end
end
local function v_u_519(p506, p_u_507) -- name: cleanse
	-- upvalues: (copy) v_u_31
	local v508 = p506.b
	local v509 = p506.u
	local v_u_510 = v508.ud1:get(3 - v509.side, 10)
	local v513 = v_u_31(v508, v509.side, function(p511)
		-- upvalues: (copy) p_u_507, (copy) v_u_510
		local v512 = not p511.status[p_u_507] and (p_u_507 == "poison" and v_u_510)
		if v512 then
			v512 = v_u_510.poison[p511]
		end
		return v512
	end)
	if v513 then
		local v514
		if p506 then
			v514 = (p506.cleanCD or 0) > p506.b.time + 1e-7
		else
			v514 = p506
		end
		local v515
		if v514 then
			v515 = false
		else
			p506.cleanCD = p506.b.time + 8
			v515 = true
		end
		if v515 then
			for _ = 1, p506.aw and 2 or 1 do
				if not v513 then
					break
				end
				local v516
				if p_u_507 == "poison" then
					if v_u_510 then
						v516 = v_u_510.poison[v513]
					else
						v516 = v_u_510
					end
				else
					v516 = false
				end
				if v516 then
					table.remove(v516.layers)
					if #v516.layers == 0 then
						v_u_510.poison[v513] = nil
					end
				elseif v513.status[p_u_507] then
					local v517 = v513.status[p_u_507]
					if (v517.stacks or 1) > 1 then
						v517.stacks = v517.stacks - 1
					else
						v513.status[p_u_507] = nil
					end
				end
				if p_u_507 ~= "burn" then
					continue
				end
				v513 = v_u_31(v508, v509.side, function(p518)
					return p518.status.burn
				end)
			end
			return
		end
	end
end
local function v_u_559(p520, p521) -- name: ultimate
	-- upvalues: (copy) v_u_519, (copy) v_u_203, (copy) v_u_22
	local v522 = p520.u
	local v523 = p520.b
	local v524 = p520.id
	if v524 == 1 and not p520.accelerated then
		p520.accelerated = true
		local v525 = p520.nextAnimal
		local v526 = v523.time + 1
		local v527 = p520.nextAnimal - 2
		local v528 = math.max(v526, v527)
		p520.nextAnimal = math.min(v525, v528)
		return
	end
	local v529, v530, v531, v532, v533, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545
	if (v524 == 2 or v524 == 12) and v522.hp / v522.maxHp < 1 then
		local v546
		if p520 then
			v546 = (p520.restoreCD or 0) > p520.b.time + 1e-7
		else
			v546 = p520
		end
		local v547
		if v546 then
			v547 = false
		else
			p520.restoreCD = p520.b.time + 8
			v547 = true
		end
		if v547 then
			local v548 = v524 == 2 and (p520.aw and 0.07 or 0.05) or (p520.aw and 0.08 or 0.06)
			local v549 = v524 == 2 and (p520.aw and 0.95 or 0.75) or (p520.aw and 1 or 0.8)
			local v550 = (v522.maxHp - v522.hp) * v548
			local v551 = v522.atk * v549
			local v552 = math.min(v550, v551)
			local v553
			if v522 then
				if v522.hp > 0 then
					v553 = not v522.summoned
				else
					v553 = false
				end
			else
				v553 = v522
			end
			if v553 then
				local v554 = v522.hp
				p520.b:Heal(v522, v552, p520.u)
				local _ = v554 < v522.hp
				return
			end
		else
			if v524 == 4 and (p520.aw and v522.status.slow) then
				if p520 then
					v529 = (p520.cleanCD or 0) > p520.b.time + 1e-7
				else
					v529 = p520
				end
				if v529 then
					v530 = false
				else
					p520.cleanCD = p520.b.time + 10
					v530 = true
				end
				if v530 then
					v522.status.slow = nil
					return
				end
			end
			if v524 == 5 and p520.aw then
				for v557, v558 in pairs(p520.buffs) do
					if v558.expires <= v523.time or v558.extended then
						continue
					end
					v558.expires = v558.expires + 2
					v558.extended = true
				end
				return
			end
			if v524 == 7 then
				if p520 then
					v531 = (p520.powered or 0) > p520.b.time + 1e-7
				else
					v531 = p520
				end
				if v531 then
					if p520 then
						v532 = (p520.shieldCD or 0) > p520.b.time + 1e-7
					else
						v532 = p520
					end
					if v532 then
						v533 = false
					else
						p520.shieldCD = p520.b.time + 8
						v533 = true
					end
					if v533 then
						v534 = v522.atk * (p520.aw and 0.9 or 0.7)
						if v522 then
							if v522.hp > 0 then
								v535 = not v522.summoned
							else
								v535 = false
							end
						else
							v535 = v522
						end
						if v535 then
							p520.b:Status(v522, "shield", p520.u, 3, v534 / v522.maxHp, nil, p520.id)
						end
					end
				end
			end
			if v524 == 8 then
				if p520 then
					v536 = (p520.shieldCD or 0) > p520.b.time + 1e-7
				else
					v536 = p520
				end
				if v536 then
					v537 = false
				else
					p520.shieldCD = p520.b.time + 8
					v537 = true
				end
				if v537 then
					v538 = v522.maxHp * (p520.aw and 0.08 or 0.06)
					if v522 then
						if v522.hp > 0 then
							v539 = not v522.summoned
						else
							v539 = false
						end
					else
						v539 = v522
					end
					if v539 then
						p520.b:Status(v522, "shield", p520.u, 3, v538 / v522.maxHp, nil, p520.id)
					end
				end
			end
			if v524 == 9 then
				v_u_519(p520, "poison")
				return
			end
			if v524 == 10 and (p520.aw and p520.poison[p521]) then
				if p520 then
					v540 = (p520.toxicCD or 0) > p520.b.time + 1e-7
				else
					v540 = p520
				end
				if v540 then
					v541 = false
				else
					p520.toxicCD = p520.b.time + 8
					v541 = true
				end
				if v541 then
					v_u_203(p520, p521, p520.poison[p521])
					return
				end
			end
			if v524 == 14 then
				v_u_519(p520, "burn")
				return
			end
			if v524 == 15 and p520.aw then
				if p520 then
					v542 = (p520.dodgeCD or 0) > p520.b.time + 1e-7
				else
					v542 = p520
				end
				if v542 then
					v543 = false
				else
					p520.dodgeCD = p520.b.time + 10
					v543 = true
				end
				if v543 then
					p520.evade = v523.time + 3
					return
				end
			end
			if v524 == 19 and (p520.aw and (not p520.accelerated and #v_u_22(v523, 3 - v522.side) >= 3)) then
				p520.accelerated = true
				v544 = (p520.lastSalvo or -5) + 5
				v545 = p520.salvo - 2
				p520.salvo = math.max(v544, v545)
			end
		end
	else
		if v524 == 4 and (p520.aw and v522.status.slow) then
			if p520 then
				v529 = (p520.cleanCD or 0) > p520.b.time + 1e-7
			else
				v529 = p520
			end
			if v529 then
				v530 = false
			else
				p520.cleanCD = p520.b.time + 10
				v530 = true
			end
			if v530 then
				v522.status.slow = nil
				return
			end
		end
		if v524 == 5 and p520.aw then
			for v557, v558 in pairs(p520.buffs) do
				if v558.expires <= v523.time or v558.extended then
					continue
				end
				v558.expires = v558.expires + 2
				v558.extended = true
			end
			return
		end
		if v524 == 7 then
			if p520 then
				v531 = (p520.powered or 0) > p520.b.time + 1e-7
			else
				v531 = p520
			end
			if v531 then
				if p520 then
					v532 = (p520.shieldCD or 0) > p520.b.time + 1e-7
				else
					v532 = p520
				end
				if v532 then
					v533 = false
				else
					p520.shieldCD = p520.b.time + 8
					v533 = true
				end
				if v533 then
					v534 = v522.atk * (p520.aw and 0.9 or 0.7)
					if v522 then
						if v522.hp > 0 then
							v535 = not v522.summoned
						else
							v535 = false
						end
					else
						v535 = v522
					end
					if v535 then
						p520.b:Status(v522, "shield", p520.u, 3, v534 / v522.maxHp, nil, p520.id)
					end
				end
			end
		end
		if v524 == 8 then
			if p520 then
				v536 = (p520.shieldCD or 0) > p520.b.time + 1e-7
			else
				v536 = p520
			end
			if v536 then
				v537 = false
			else
				p520.shieldCD = p520.b.time + 8
				v537 = true
			end
			if v537 then
				v538 = v522.maxHp * (p520.aw and 0.08 or 0.06)
				if v522 then
					if v522.hp > 0 then
						v539 = not v522.summoned
					else
						v539 = false
					end
				else
					v539 = v522
				end
				if v539 then
					p520.b:Status(v522, "shield", p520.u, 3, v538 / v522.maxHp, nil, p520.id)
				end
			end
		end
		if v524 == 9 then
			v_u_519(p520, "poison")
			return
		end
		if v524 == 10 and (p520.aw and p520.poison[p521]) then
			if p520 then
				v540 = (p520.toxicCD or 0) > p520.b.time + 1e-7
			else
				v540 = p520
			end
			if v540 then
				v541 = false
			else
				p520.toxicCD = p520.b.time + 8
				v541 = true
			end
			if v541 then
				v_u_203(p520, p521, p520.poison[p521])
				return
			end
		end
		if v524 == 14 then
			v_u_519(p520, "burn")
			return
		end
		if v524 == 15 and p520.aw then
			if p520 then
				v542 = (p520.dodgeCD or 0) > p520.b.time + 1e-7
			else
				v542 = p520
			end
			if v542 then
				v543 = false
			else
				p520.dodgeCD = p520.b.time + 10
				v543 = true
			end
			if v543 then
				p520.evade = v523.time + 3
				return
			end
		end
		if v524 == 19 and (p520.aw and (not p520.accelerated and #v_u_22(v523, 3 - v522.side) >= 3)) then
			p520.accelerated = true
			v544 = (p520.lastSalvo or -5) + 5
			v545 = p520.salvo - 2
			p520.salvo = math.max(v544, v545)
		end
		return
	end
end
local function v_u_578(p560, p_u_561) -- name: follow
	-- upvalues: (copy) v_u_31, (copy) v_u_22
	local v562 = p560.b
	local v563 = p_u_561.a
	if p560.u ~= v563 then
		local v564
		if p560 then
			v564 = (p560.shotCD or 0) > p560.b.time + 1e-7
		else
			v564 = p560
		end
		if not v564 then
			local v566 = v_u_31(v562, 3 - v563.side, function(p565)
				-- upvalues: (copy) p_u_561
				return p_u_561.touched[p565]
			end)
			if v566 then
				local v567 = nil
				local v568
				if v566.hp / v566.maxHp <= (p560.aw and 0.4 or 0.35) then
					v568 = p560.aw and 1.45 or 1.15
				else
					v568 = v566.boss and #v_u_22(v562, v566.side) == 1 and (p560.aw and 0.7 or 0.55) or v567
				end
				if v568 then
					p560.shotCD = v562.time + 5
					local v569 = p560.u
					local v570
					if v569 then
						if v569.hp > 0 then
							v570 = not v569.summoned
						else
							v570 = false
						end
					else
						v570 = v569
					end
					local v571
					if v570 then
						local v572
						if v566 then
							if v566.hp > 0 then
								v572 = not v566.summoned
							else
								v572 = false
							end
						else
							v572 = v566
						end
						if v572 and v569.side ~= v566.side then
							v562:Damage(v569, v566, 0, false, v569.atk * v568, "ud1")
							v571 = v566.hp <= 0
						else
							v571 = nil
						end
					else
						v571 = nil
					end
					if v571 then
						local v573
						if p560 then
							v573 = (p560.refundCD or 0) > p560.b.time + 1e-7
						else
							v573 = p560
						end
						local v574
						if v573 then
							v574 = false
						else
							p560.refundCD = p560.b.time + 8
							v574 = true
						end
						if v574 then
							local v575 = p560.aw and 6 or 4
							local v576
							if v563 then
								if v563.hp > 0 then
									v576 = not v563.summoned
								else
									v576 = false
								end
							else
								v576 = v563
							end
							if v576 and not (v563.status.seal or v563.status.despair) then
								local v577 = v563.energy + v575
								v563.energy = math.min(100, v577)
							end
						end
					end
				end
			else
				return
			end
		end
	end
end
local function v_u_624(p579, p_u_580) -- name: emergency
	-- upvalues: (copy) v_u_31, (copy) v_u_22
	local v581 = p_u_580.a
	local v_u_582 = p579.b
	local v583 = 3 - v581.side
	local v584 = p579:get(v583, 2)
	if v584 and (p_u_580.loss[v584.u] and (v584.aw and not v584.cleaned)) then
		local v585 = v584.u
		if v585.hp / v585.maxHp <= 0.3 then
			v584.cleaned = true
			v584.u.status.freeze = nil
			v584.u.status.slow = nil
		end
	end
	local v586 = p579:get(v583, 9)
	if v586 then
		local v587
		if v586 then
			v587 = (v586.careCD or 0) > v586.b.time + 1e-7
		else
			v587 = v586
		end
		local v591 = not v587 and v_u_31(v_u_582, v583, function(p588)
			-- upvalues: (copy) p_u_580
			local v589 = p_u_580.loss[p588]
			if v589 then
				v589 = p588.hp / p588.maxHp < 1
			end
			if v589 then
				v589 = p_u_580.loss[p588] >= 0.25 * p588.maxHp
			end
			return v589
		end, function(p590)
			-- upvalues: (copy) p_u_580
			return -p_u_580.loss[p590] / p590.maxHp
		end)
		if v591 then
			v586.reserve = v591
			v586.loss = p_u_580.loss[v591]
			v586.held = v_u_582.time + 4
		end
	end
	local v592 = p579:get(v583, 18)
	if v592 then
		local v593
		if v592 then
			v593 = (v592.aidCD or 0) > v592.b.time + 1e-7
		else
			v593 = v592
		end
		local v596 = not v593 and v_u_31(v_u_582, v583, function(p594)
			-- upvalues: (copy) p_u_580
			local v595 = p_u_580.cross[p594]
			if v595 then
				v595 = p594.hp / p594.maxHp <= 0.3
			end
			return v595
		end)
		if v596 then
			v592.aidCD = v_u_582.time + 9
			local v597 = v596.maxHp * (v592.aw and 0.14 or 0.11)
			local v598
			if v596 then
				if v596.hp > 0 then
					v598 = not v596.summoned
				else
					v598 = false
				end
			else
				v598 = v596
			end
			if v598 then
				v592.b:Status(v596, "shield", v592.u, 3, v597 / v596.maxHp, nil, v592.id)
			end
			local v599 = v592.u.atk * (v592.aw and 0.8 or 0.6)
			local v600
			if v596 then
				if v596.hp > 0 then
					v600 = not v596.summoned
				else
					v600 = false
				end
			else
				v600 = v596
			end
			if v600 then
				local v601 = v596.hp
				v592.b:Heal(v596, v599, v592.u)
				local _ = v601 < v596.hp
			end
		end
	end
	local v_u_602 = p579:get(v583, 6)
	if v_u_602 then
		while v_u_602.food > 0 do
			local v605 = v_u_31(v_u_582, v583, function(p603)
				-- upvalues: (copy) p_u_580, (copy) v_u_602, (copy) v_u_582
				local v604 = p_u_580.loss[p603]
				if v604 then
					v604 = p603.hp / p603.maxHp < 1
				end
				if v604 then
					if p603.hp / p603.maxHp <= 0.55 then
						v604 = (v_u_602.eaten[p603] or 0) <= v_u_582.time
					else
						v604 = false
					end
				end
				return v604
			end)
			if not v605 then
				break
			end
			v_u_602.food = v_u_602.food - 1
			v_u_602.eaten[v605] = v_u_582.time + 6
			local v606 = v_u_602.u.atk * (v_u_602.aw and 1.25 or 1)
			local v607
			if v605 then
				if v605.hp > 0 then
					v607 = not v605.summoned
				else
					v607 = false
				end
			else
				v607 = v605
			end
			if v607 then
				local v608 = v605.hp
				v_u_602.b:Heal(v605, v606, v_u_602.u)
				local _ = v608 < v605.hp
			end
			local v609 = v_u_602.aw and 4 or 3
			local v610
			if v605 then
				if v605.hp > 0 then
					v610 = not v605.summoned
				else
					v610 = false
				end
			else
				v610 = v605
			end
			if v610 and not (v605.status.seal or v605.status.despair) then
				local v611 = v605.energy + v609
				v605.energy = math.min(100, v611)
			end
			if not v_u_602.aw then
				continue
			end
			local v612
			if v_u_602 then
				v612 = (v_u_602.cleanCD or 0) > v_u_602.b.time + 1e-7
			else
				v612 = v_u_602
			end
			local v613
			if v612 then
				v613 = false
			else
				v_u_602.cleanCD = v_u_602.b.time + 10
				v613 = true
			end
			if not v613 then
				continue
			end
			v605.status.slow = nil
		end
	end
	local v614 = p579:get(v583, 14)
	if v614 and p_u_580.hurt >= 2 then
		local v615
		if v614 then
			v615 = (v614.massCD or 0) > v614.b.time + 1e-7
		else
			v615 = v614
		end
		if not v615 then
			local v616 = v614.u.atk * (p_u_580.hurt >= 4 and (v614.aw and 1.25 or 0.95) or (v614.aw and 1 or 0.75))
			local v617 = 0
			local v618 = {}
			for _, v619 in ipairs((v_u_22(v_u_582, v583))) do
				local v620 = p_u_580.loss[v619]
				if v620 then
					v620 = v619.hp / v619.maxHp < 1
				end
				if not v620 then
					continue
				end
				local v621
				if v619 then
					if v619.hp > 0 then
						v621 = not v619.summoned
					else
						v621 = false
					end
				else
					v621 = v619
				end
				local v622
				if v621 then
					local v623 = v619.hp
					v614.b:Heal(v619, v616, v614.u)
					v622 = v623 < v619.hp
				else
					v622 = nil
				end
				if not v622 then
					continue
				end
				v618[v619] = true
				v617 = v617 + 1
			end
			if v617 > 0 then
				v614.massCD = v_u_582.time + 6
			end
			if v614.aw and v617 >= 3 then
				v614.helped = v618
				v614.protect = v_u_582.time + 4
			end
		end
	end
end
function v_u_1.finish(p625, p626) -- name: finish
	-- upvalues: (copy) v_u_624, (copy) v_u_559, (copy) v_u_578
	if not p626.done then
		p626.done = true
		if p625.b.ud1Gear and not (p626.single or p626.cancelled) then
			p625.b.ud1Gear:finish(p626)
		end
		if p626.hurt > 0 then
			v_u_624(p625, p626)
		end
		if p626.special then
			local v627 = p626.a
			if v627 then
				if v627.hp > 0 then
					v627 = not v627.summoned
				else
					v627 = false
				end
			end
			if v627 and not p626.cancelled then
				local v628 = p625:owner(p626.a)
				if v628 then
					v_u_559(v628, p626.target)
				end
				local v629 = p625:get(p626.a.side, 4)
				if v629 and p626.a.loadout then
					v_u_578(v629, p626)
				end
			end
		end
	end
end
local function v_u_632(p630, p631) -- name: move
	return {
		["a"] = nil,
		["target"] = nil,
		["loss"] = nil,
		["cross"] = nil,
		["hurt"] = 0,
		["touched"] = nil,
		["saved"] = nil,
		["pending"] = nil,
		["left"] = 0,
		["a"] = p630,
		["target"] = p631,
		["loss"] = {},
		["cross"] = {},
		["touched"] = {},
		["saved"] = {},
		["pending"] = {}
	}
end
function v_u_1.start(p633, p634, p635, p636, p637, p638) -- name: start
	-- upvalues: (copy) v_u_632, (copy) v_u_130, (copy) v_u_31
	local v639 = v_u_632(p634, p635)
	local v640 = p633.b
	v639.normal = not p636
	v639.special = p636
	v639.aoe = p637
	v639.from = #v640.queue + 1
	local v641 = 3 - p634.side
	local v642 = p633:get(v641, 17)
	local v643 = not p636
	if v643 then
		if p634.role == "healer" then
			v643 = p634.key ~= "bloodwing"
		else
			v643 = false
		end
	end
	local v644
	if p636 then
		v644 = p634.ud1Kit and p634.ud1Kit.utility or (p634.specialKind == "heal" and true or p634.specialKind == "guard")
	else
		v644 = p636
	end
	if v642 and (not v643 and (not v644 and p635.side == v641)) and (p635.slot == 3 or p635.slot == 4) then
		local v645
		if p634 then
			if p634.hp > 0 then
				v645 = not p634.summoned
			else
				v645 = false
			end
		else
			v645 = p634
		end
		if v645 then
			v_u_130(v642, p634)
		end
	end
	if not p636 then
		if v640.ud1Gear then
			v640.ud1Gear:begin(v639)
		end
		p633.current = v639
		return v639
	end
	local v646
	if p634 then
		if p634.hp > 0 then
			v646 = not p634.summoned
		else
			v646 = false
		end
	else
		v646 = p634
	end
	if not v646 then
		if v640.ud1Gear then
			v640.ud1Gear:begin(v639)
		end
		p633.current = v639
		return v639
	end
	local v_u_647 = not v644
	if v_u_647 then
		v_u_647 = p633:get(v641, 21)
	end
	local v648, v649
	if v_u_647 then
		local v650
		if v_u_647 then
			v650 = (v_u_647.stopCD or 0) > v_u_647.b.time + 1e-7
		else
			v650 = v_u_647
		end
		if v650 then
			if v639.cancelled then
				return v639
			end
			v648 = p633:get(v641, 13)
			if v648 then
				v648.foe = p634
			end
			v649 = p633:owner(p634)
			if v649 and v649.id == 3 then
				v639.sp = v649.greed * (v649.aw and 0.07 or 0.06)
				if v649.aw and v649.greed == 5 then
					v649.splash = true
				end
				v649.greed = 0
			end
		else
			if p637 then
				p635 = v_u_31(v640, v641, function(p651)
					-- upvalues: (copy) v_u_647
					return p651 ~= v_u_647.u
				end)
			end
			local v652
			if p635 then
				if p635.hp > 0 then
					v652 = not p635.summoned
				else
					v652 = false
				end
			else
				v652 = p635
			end
			if v652 and (p635.side == v641 and p635 ~= v_u_647.u) then
				v_u_647.stopCD = v640.time + (v_u_647.aw and 9 or 10)
				local v653, v654, v655
				if p634.boss or (p638 or p634.uninterruptible) then
					v639.block = p635
					v639.reduction = v_u_647.aw and 0.3 or 0.25
					if v_u_647.aw then
						v653 = v_u_647.u
						v654 = 0.06 * v_u_647.u.maxHp
						if v653 then
							if v653.hp > 0 then
								v655 = not v653.summoned
							else
								v655 = false
							end
						else
							v655 = v653
						end
						if v655 then
							v_u_647.b:Status(v653, "shield", v_u_647.u, 3, v654 / v653.maxHp, nil, v_u_647.id)
						end
					end
				else
					local v656 = p634.immune
					if v656 then
						v656 = p634.immune.interrupt
					end
					if v656 or (v640.mode == "duel" or v640.mode == "pvp") then
						v639.block = p635
						v639.reduction = v_u_647.aw and 0.3 or 0.25
						if v_u_647.aw then
							v653 = v_u_647.u
							v654 = 0.06 * v_u_647.u.maxHp
							if v653 then
								if v653.hp > 0 then
									v655 = not v653.summoned
								else
									v655 = false
								end
							else
								v655 = v653
							end
							if v655 then
								v_u_647.b:Status(v653, "shield", v_u_647.u, 3, v654 / v653.maxHp, nil, v_u_647.id)
							end
						end
					else
						v639.cancelled = true
						v640:Event("interrupt", v_u_647.u, p634)
						if v_u_647.aw then
							v653 = v_u_647.u
							v654 = 0.06 * v_u_647.u.maxHp
							if v653 then
								if v653.hp > 0 then
									v655 = not v653.summoned
								else
									v655 = false
								end
							else
								v655 = v653
							end
							if v655 then
								v_u_647.b:Status(v653, "shield", v_u_647.u, 3, v654 / v653.maxHp, nil, v_u_647.id)
							end
						end
					end
				end
				if v639.cancelled then
					return v639
				end
				v648 = p633:get(v641, 13)
				if v648 then
					v648.foe = p634
				end
				v649 = p633:owner(p634)
				if v649 and v649.id == 3 then
					v639.sp = v649.greed * (v649.aw and 0.07 or 0.06)
					if v649.aw and v649.greed == 5 then
						v649.splash = true
					end
					v649.greed = 0
				end
			else
				if v639.cancelled then
					return v639
				end
				v648 = p633:get(v641, 13)
				if v648 then
					v648.foe = p634
				end
				v649 = p633:owner(p634)
				if v649 and v649.id == 3 then
					v639.sp = v649.greed * (v649.aw and 0.07 or 0.06)
					if v649.aw and v649.greed == 5 then
						v649.splash = true
					end
					v649.greed = 0
				end
			end
		end
	else
		if v639.cancelled then
			return v639
		end
		v648 = p633:get(v641, 13)
		if v648 then
			v648.foe = p634
		end
		v649 = p633:owner(p634)
		if v649 and v649.id == 3 then
			v639.sp = v649.greed * (v649.aw and 0.07 or 0.06)
			if v649.aw and v649.greed == 5 then
				v649.splash = true
			end
			v649.greed = 0
		end
	end
	if v640.ud1Gear then
		v640.ud1Gear:begin(v639)
	end
	p633.current = v639
	return v639
end
function v_u_1.attach(p657, p658) -- name: attach
	local v659 = p657.b
	p657.current = nil
	local v660 = nil
	for v661 = p658.from, #v659.queue do
		local v662 = v659.queue[v661]
		if v662.a ~= p658.a.id or (v662.kind == "arts_link" or (v662.kind == "legend_finish" or (v662.kind == "raid_charge" or p658.normal and (v662.kind ~= "normal" and (v662.kind ~= "rush_hit" and (v662.kind ~= "raid_stun" and v662.kind ~= "raid_burn")))))) then
			continue
		end
		v662.passiveMove = p658
		p658.left = p658.left + 1
		p658.pending[v662.at] = (p658.pending[v662.at] or 0) + 1
		if not v662.t or v662.t == p658.a.id then
			continue
		end
		if v660 and v660 ~= v662.t then
			p658.aoe = true
		end
		v660 = v662.t
	end
	if p658.left == 0 then
		p657:flush(p658)
		p657:finish(p658)
	end
end
function v_u_1.enter(p663, p664) -- name: enter
	local v665 = p664.passiveMove
	p663.current = v665
	if v665 and v665.at ~= p664.at then
		p663:flush(v665)
		v665.at = p664.at
	end
end
function v_u_1.leave(p666, p667) -- name: leave
	local v668 = p667.passiveMove
	p666.current = nil
	if v668 then
		v668.left = v668.left - 1
		if v668.left == 0 or v668.batch and (v668.pending[v668.at] or 0) <= 1 then
			p666:flush(v668)
		end
		local v669 = v668.pending
		local v670 = v668.at
		v669[v670] = v669[v670] - 1
		if v668.left == 0 then
			p666:finish(v668)
		end
	end
end
function v_u_1.context(p671, p672, p673, p674, p675) -- name: context
	-- upvalues: (copy) v_u_632
	local v676 = p671.current
	if not p674 and (not p675 and (v676 and (v676.a == p672 and p672.side ~= p673.side))) then
		return v676
	end
	local v677 = v_u_632(p672, p673)
	v677.single = true
	local v678 = not p674
	if v678 then
		v678 = p675 ~= "ud1"
	end
	v677.direct = v678
	v677.kind = p675
	return v677
end
function v_u_1.outgoing(p679, p680, p681, p682, p683) -- name: outgoing
	local v684 = p679:owner(p681)
	local v685
	if v684 then
		v685 = (v684.powered or 0) > v684.b.time + 1e-7
	else
		v685 = v684
	end
	if v685 then
		p683 = p683 * (1 + v684.atk)
	end
	local v686 = p679:get(p682.side, 20)
	local v687
	if v686 then
		if v686.mark == p681 then
			if v686 then
				v687 = (v686.untilMark or 0) > v686.b.time + 1e-7
			else
				v687 = v686
			end
		else
			v687 = false
		end
	else
		v687 = v686
	end
	if v687 then
		p683 = p683 * (1 - (v686.aw and 0.08 or 0.06))
	end
	if p680.normal then
		local v688 = p679:get(p681.side, 1)
		if p681.loadout then
			local v689
			if p681 then
				if p681.hp > 0 then
					v689 = not p681.summoned
				else
					v689 = false
				end
			else
				v689 = p681
			end
			if v689 then
				local v690
				if v688 then
					if v688.mark == p682 then
						if v688 then
							v690 = (v688.untilMark or 0) > v688.b.time + 1e-7
						else
							v690 = v688
						end
					else
						v690 = false
					end
				else
					v690 = v688
				end
				if v690 and v688.u ~= p681 then
					p683 = p683 * 1.18
					v688.mark = nil
				end
			end
		end
		local v691 = p679:get(p681.side, 8)
		local v692
		if v691 then
			v692 = v691.chill[p682]
		else
			v692 = v691
		end
		if p681.loadout then
			local v693
			if p681 then
				if p681.hp > 0 then
					v693 = not p681.summoned
				else
					v693 = false
				end
			else
				v693 = p681
			end
			if v693 and (v692 and (v691.u ~= p681 and (v692.thaw or 0) > p679.b.time)) then
				p683 = p683 * 1.15
				v692.thaw = nil
			end
		end
		if v684 and v684.id == 3 and ((p682.boss or p682.elite) and p682.shield <= 0) then
			p683 = p683 * (1 + (v684.aw and 0.08 or 0.06))
		end
		if v684 and (v684.id == 13 and (p682.status.slow or p682.status.freeze)) then
			p683 = p683 * (1 + (v684.aw and 0.11 or 0.08))
		end
	end
	return p683
end
function v_u_1.incoming(p694, p695, p696, p697) -- name: incoming
	local v698 = p695.a
	local v699 = p694:owner(p696)
	if p696.role == "tank" then
		local v700 = p694:get(p696.side, 5)
		if v700 then
			v700 = v700.buffs[p696]
		end
		p697 = p697 * (1 - ((not v700 or v700.expires <= p694.b.time) and 0 or v700.value))
	end
	if v699 and (v699.id == 10 and p695.kind == "poison") then
		p697 = p697 * (v699.aw and 0.25 or 0.5)
	end
	local v701 = p694:get(p696.side, 1)
	if v701 and p696 ~= v701.u and not (v698.boss or v698.elite or v698.loadout) then
		if v698 then
			if v698.hp > 0 then
				v698 = not v698.summoned
			else
				v698 = false
			end
		end
		if v698 then
			p697 = p697 * 0.95
		end
	end
	local v702 = p694:get(p696.side, 9)
	local v703
	if v702 then
		v703 = (v702.guarded or 0) > v702.b.time + 1e-7
	else
		v703 = v702
	end
	if v703 and v702.guard == p696 then
		p697 = p697 * (1 - (v702.aw and 0.1 or 0.08))
	end
	local v704 = p694:get(p696.side, 11)
	local v705
	if v704 then
		v705 = (v704.nextGuard or 0) > v704.b.time + 1e-7
	else
		v705 = v704
	end
	if v705 and v704.guarded == p696 then
		p697 = p697 * 0.85
		v704.nextGuard = nil
	end
	if p695.aoe then
		local v706 = p694:get(p696.side, 14)
		local v707
		if v706 then
			v707 = (v706.protect or 0) > v706.b.time + 1e-7
		else
			v707 = v706
		end
		if v707 then
			p695.helped = v706.helped
			v706.protect = nil
		end
		if p695.helped and p695.helped[p696] then
			p697 = p697 * 0.9
		end
	end
	return p697
end
function v_u_1.pierce(p708, p709, p710, p711) -- name: pierce
	local v712 = p708:owner(p709.a)
	if not (v712 and p709.normal) then
		return 0
	end
	local v713 = 0
	if v712.id == 3 then
		v713 = v712.aw and 0.4 or 0.3
	elseif v712.id == 4 and v712.opening then
		v712.opening = false
		local v714
		if v712 then
			v714 = (v712.pierceCD or 0) > v712.b.time + 1e-7
		else
			v714 = v712
		end
		local v715
		if v714 then
			v715 = false
		else
			v712.pierceCD = v712.b.time + 8
			v715 = true
		end
		v713 = v715 and (v712.aw and 0.35 or 0.25) or v713
	end
	local v716 = p710.shield - p711
	local v717 = math.max(0, v716)
	local v718 = p711 * v713
	local v719 = math.floor(v718)
	return math.min(v717, v719)
end
function v_u_1.broken(p720, p721) -- name: broken
	local v722 = p720:get(p721.side, 18)
	if v722 and v722.aw then
		local v723
		if p721 then
			if p721.hp > 0 then
				v723 = not p721.summoned
			else
				v723 = false
			end
		else
			v723 = p721
		end
		if v723 and not (p721.status.seal or p721.status.despair) then
			local v724 = p721.energy + 5
			p721.energy = math.min(100, v724)
		end
	end
end
local function v_u_733(p725, p726, p727, p728) -- name: heavy
	if not p726.guard and p728 >= p727.maxHp * 0.1 then
		local v729
		if p727 then
			if p727.hp > 0 then
				v729 = not p727.summoned
			else
				v729 = false
			end
		else
			v729 = p727
		end
		if v729 then
			local v730 = p725:get(p727.side, 2)
			if v730 then
				local v731
				if v730 then
					v731 = (v730.heavyCD or 0) > v730.b.time + 1e-7
				else
					v731 = v730
				end
				local v732
				if v731 then
					v732 = false
				else
					v730.heavyCD = v730.b.time + 5
					v732 = true
				end
				if v732 then
					p726.guard = v730
					v730.counter = true
					v730.rounds = 0
				end
			end
			return
		end
	end
end
function v_u_1.defend(p734, p735, p736, p737) -- name: defend
	-- upvalues: (copy) v_u_733, (copy) v_u_117
	if p737 > 0 then
		local v738
		if p736 then
			if p736.hp > 0 then
				v738 = not p736.summoned
			else
				v738 = false
			end
		else
			v738 = p736
		end
		if v738 and (not p735.single or p735.direct) and p735.a.side ~= p736.side then
			v_u_733(p734, p735, p736, p737)
			local v739 = p735.block == p736 and (p737 * p735.reduction or 0) or 0
			local v740 = p735.guard
			local v741
			if v740 then
				local v742 = p735.saved[p736] or 0
				local v743 = p737 * (v740.aw and 0.27 or 0.22)
				local v744 = p736.maxHp * (v740.aw and 0.15 or 0.12) - v742
				local v745 = math.max(0, v744)
				v741 = math.min(v743, v745)
				if v739 < v741 then
					p735.saved[p736] = v742 + v741
				else
					v741 = v739
				end
			else
				v741 = v739
			end
			local v746 = p737 - v741
			local v747 = p734:get(p736.side, 12)
			if v747 then
				local v748 = v747.ward
				if v748 then
					if v748.hp > 0 then
						v748 = not v748.summoned
					else
						v748 = false
					end
				end
				if (v748 and v747.ward or v_u_117(v747)) == p736 then
					local v749 = v747.u
					local v750 = v749.hp - 0.3 * v749.maxHp
					local v751 = math.max(0, v750)
					local v752 = v747.aw and 0.65 or 0.7
					local v753 = v751 / v752
					local v754 = v746 * (v747.aw and 0.3 or 0.25)
					local v755 = math.min(v753, v754)
					if v755 > 0 then
						v746 = v746 - v755
						local v756 = 0.3 * v749.maxHp
						local v757 = v749.hp - v755 * v752
						v749.hp = math.max(v756, v757)
						v749.taken = (v749.taken or 0) + v755 * v752
						p734.b:Event("intercept", v749, p736, v755)
						if v747.aw and (not v747.floor and v749.hp <= 0.3 * v749.maxHp + 1e-7) then
							v747.floor = true
							local v758 = 0.07 * p736.maxHp
							local v759
							if p736 then
								if p736.hp > 0 then
									v759 = not p736.summoned
								else
									v759 = false
								end
							else
								v759 = p736
							end
							if not v759 then
								return v746
							end
							v747.b:Status(p736, "shield", v747.u, 3, v758 / p736.maxHp, nil, v747.id)
						end
					end
				end
			end
			return v746
		end
	end
	return p737
end
function v_u_1.batch(p760, p761, p762, p763, p764) -- name: batch
	-- upvalues: (copy) v_u_733
	if not p761.aoe or (not p760:get(p762.side, 2) or p761.a.side == p762.side) then
		return false
	end
	v_u_733(p760, p761, p762, p763)
	p761.batch = p761.batch or {}
	local v765 = p761.batch
	table.insert(v765, p764)
	return true
end
function v_u_1.flush(_, p766) -- name: flush
	local v767 = p766.batch
	p766.batch = nil
	if v767 then
		for _, v768 in ipairs(v767) do
			v768()
		end
	end
end
function v_u_1.contact(p769, p770, p771, p772, p773, p774) -- name: contact
	-- upvalues: (copy) v_u_216, (copy) v_u_22, (copy) v_u_12
	local v775 = p769.b
	local v776 = p770.a
	local v777 = p769:owner(v776)
	if v776.side ~= p771.side and not p771.summoned then
		p770.touched[p771] = true
		if p772 > 0 then
			if not p770.loss[p771] then
				p770.hurt = p770.hurt + 1
				p770.loss[p771] = 0
			end
			local v778 = p770.loss
			v778[p771] = v778[p771] + p772
			if p771.maxHp * 0.3 < p773 and p771.hp <= p771.maxHp * 0.3 then
				p770.cross[p771] = true
			end
			p769.lost[p771] = v775.time
			local v779 = p769:get(p771.side, 11)
			if v779 and v779.patient == p771 then
				v779.patient = nil
				if v779.aw then
					local v780
					if p771 then
						if p771.hp > 0 then
							v780 = not p771.summoned
						else
							v780 = false
						end
					else
						v780 = p771
					end
					if v780 then
						local v781
						if v779 then
							v781 = (v779.interruptCD or 0) > v779.b.time + 1e-7
						else
							v781 = v779
						end
						local v782
						if v781 then
							v782 = false
						else
							v779.interruptCD = v779.b.time + 9
							v782 = true
						end
						if v782 then
							v779.guarded = p771
							v779.nextGuard = v775.time + 3
						end
					end
				end
			end
		end
		if v777 and v777.id == 3 then
			local v783
			if v776 then
				if v776.hp > 0 then
					v783 = not v776.summoned
				else
					v783 = false
				end
			else
				v783 = v776
			end
			if v783 then
				if p770.normal or p770.special then
					v777.recent[p771] = v775.time
				end
				if p774 > 0 and p771.shield <= 0 then
					local v784
					if v777 then
						v784 = (v777.shatterCD or 0) > v777.b.time + 1e-7
					else
						v784 = v777
					end
					local v785
					if v784 then
						v785 = false
					else
						v777.shatterCD = v777.b.time + 6
						v785 = true
					end
					if v785 then
						local v786 = v776.atk * (v777.aw and 0.75 or 0.55)
						local v787
						if v776 then
							if v776.hp > 0 then
								v787 = not v776.summoned
							else
								v787 = false
							end
						else
							v787 = v776
						end
						if v787 then
							local v788 = v776.hp
							v777.b:Heal(v776, v786, v777.u)
							local _ = v788 < v776.hp
						end
					end
				end
			end
		end
		if p770.normal then
			p769:normal(p770, p771, p774 > 0)
		end
	end
	if p771.hp <= 0 and not (p771.summoned or p769.dead[p771]) then
		p769.dead[p771] = true
		local v789 = p769:get(3 - p771.side, 3)
		if v789 then
			if v789.recent[p771] and v775.time - v789.recent[p771] <= 3 then
				local v790
				if v789 then
					v790 = (v789.killCD or 0) > v789.b.time + 1e-7
				else
					v790 = v789
				end
				local v791
				if v790 then
					v791 = false
				else
					v789.killCD = v789.b.time + 1
					v791 = true
				end
				if v791 then
					local v792 = v789.greed + 1
					v789.greed = math.min(5, v792)
				end
			end
			if v789.u == v776 then
				local v793
				if v789 then
					v793 = (v789.powerCD or 0) > v789.b.time + 1e-7
				else
					v793 = v789
				end
				local v794
				if v793 then
					v794 = false
				else
					v789.powerCD = v789.b.time + 4
					v794 = true
				end
				if v794 then
					v789.empower = v775.time + 4
				end
			end
		end
		if v777 and (v777.id == 7 and v777.aw) then
			local v795
			if v777 then
				v795 = (v777.powered or 0) > v777.b.time + 1e-7
			else
				v795 = v777
			end
			if v795 and not v777.extended then
				v777.powered = v777.powered + 2
				v777.extended = true
			end
		end
		local v796 = p769:get(3 - p771.side, 10)
		if v796 then
			v_u_216(v796, p771)
		end
		local v797 = p769:get(p771.side, 9)
		if v797 and v797.reserve == p771 then
			v797.reserve = nil
			if v797.aw then
				local v798
				if v797 then
					v798 = (v797.held or 0) > v797.b.time + 1e-7
				else
					v798 = v797
				end
				if v798 then
					local v799
					if v797 then
						v799 = (v797.rescueCD or 0) > v797.b.time + 1e-7
					else
						v799 = v797
					end
					local v800
					if v799 then
						v800 = false
					else
						v797.rescueCD = v797.b.time + 12
						v800 = true
					end
					if v800 then
						local v801 = p771.side
						local v802 = (1 / 0)
						local v803 = nil
						for _, v804 in ipairs((v_u_22(v775, v801))) do
							local v805 = v_u_12(v804)
							if v805 >= v802 then
								continue
							end
							v803 = v804
							v802 = v805
						end
						local v806 = v797.u.atk * 0.9
						local v807
						if v803 then
							if v803.hp > 0 then
								v807 = not v803.summoned
							else
								v807 = false
							end
						else
							v807 = v803
						end
						if v807 then
							v797.b:Status(v803, "shield", v797.u, 3, v806 / v803.maxHp, nil, v797.id)
						end
					end
				end
			end
		end
		local v808 = p769:get(3 - p771.side, 20)
		local v809
		if v808 then
			if v808.mark == p771 then
				if v808 then
					v809 = (v808.untilMark or 0) > v808.b.time + 1e-7
				else
					v809 = v808
				end
			else
				v809 = false
			end
		else
			v809 = v808
		end
		if v809 and v808.aw then
			for _, v810 in ipairs((v_u_22(v775, v808.u.side))) do
				if not v808.users[v810] then
					continue
				end
				local v811
				if v810 then
					if v810.hp > 0 then
						v811 = not v810.summoned
					else
						v811 = false
					end
				else
					v811 = v810
				end
				if not v811 or (v810.status.seal or v810.status.despair) then
					continue
				end
				local v812 = v810.energy + 3
				v810.energy = math.min(100, v812)
			end
			v808.mark = nil
		end
	end
	if p770.single then
		p769:finish(p770)
	end
end
return table.freeze(v_u_1)
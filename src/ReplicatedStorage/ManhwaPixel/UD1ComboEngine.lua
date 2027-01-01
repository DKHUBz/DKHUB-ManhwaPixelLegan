-- Path : ReplicatedStorage.ManhwaPixel.UD1ComboEngine
local v1 = {}
local function v_u_6(p2, p3) -- name: filter
	local v4 = {}
	for _, v5 in ipairs(p2) do
		if not p3(v5) then
			continue
		end
		table.insert(v4, v5)
	end
	return v4
end
local function v_u_8(p7) -- name: ratio
	return p7.hp / p7.maxHp
end
local function v_u_13(p9) -- name: hurtLane
	local v10 = 0
	local v11 = 0
	for _, v12 in ipairs(p9) do
		if ((v12.slot or 1) <= 2 and 1 or 2) == 1 then
			v11 = v11 + (1 - v12.hp / v12.maxHp)
		else
			v10 = v10 + (1 - v12.hp / v12.maxHp)
		end
	end
	return v11 < v10 and 2 or 1
end
local function v_u_18(p14, p15) -- name: best
	local v16 = nil
	for _, v17 in ipairs(p14) do
		if v16 and p15(v17) >= p15(v16) then
			continue
		end
		v16 = v17
	end
	return v16
end
local function v_u_20(p19) -- name: danger
	return -p19.atk
end
local function v_u_22(p21) -- name: lead
	return p21.slot or 1
end
local function v_u_99(p23, p_u_24, p25, p26, p_u_27) -- name: pick
	-- upvalues: (copy) v_u_6, (copy) v_u_18, (copy) v_u_8, (copy) v_u_13, (copy) v_u_20, (copy) v_u_22
	local v_u_28 = p26.aim
	local v30 = v_u_6(p23:Living(p25.side), function(p29)
		return not p29.summoned
	end)
	local v31 = p23:Living(3 - p25.side)
	local v32 = p23:Target(p25) or v31[1]
	if v32 then
		local v_u_33 = p_u_24.lock
		if v_u_33 then
			v_u_33 = p23:Find(p_u_24.lock)
		end
		if not (v_u_33 and (table.find(v31, v_u_33) and v_u_33)) then
			v_u_33 = v32
		end
		local v34 = v_u_18(v30, v_u_8)
		if v_u_28 == "self" then
			return { p25 }
		elseif v_u_28 == "one" then
			return { p_u_27[1] }
		elseif v_u_28 == "crew" then
			return v_u_6(v30, function(p35)
				-- upvalues: (copy) p_u_24
				local v36 = p_u_24
				local v37 = p35 and (p35.hp > 0 and not (p35.summoned or p35.arenaNPC))
				if v37 then
					v37 = p35.loadout
				end
				if v37 then
					if p35.teamUp == v36.g.id and v36.side == p35.side then
						v37 = v36.ids[table.find(v36.g.members, p35.key)] == p35.id
					else
						v37 = false
					end
				end
				return v37
			end)
		elseif v_u_28 == "team" then
			return v30
		elseif v_u_28 == "vanguard" then
			local v_u_38 = 1
			local v40 = v_u_6(v30, function(p39)
				-- upvalues: (copy) v_u_38
				return ((p39.slot or 1) <= 2 and 1 or 2) == v_u_38
			end)
			if #v40 > 0 then
				return v40
			else
				return v30
			end
		elseif v_u_28 == "rearguard" then
			local v_u_41 = 2
			local v43 = v_u_6(v30, function(p42)
				-- upvalues: (copy) v_u_41
				return ((p42.slot or 1) <= 2 and 1 or 2) == v_u_41
			end)
			if #v43 > 0 then
				return v43
			else
				return v30
			end
		elseif v_u_28 == "weak" then
			return { v34 }
		elseif v_u_28 == "gun" then
			local v44 = {}
			if p_u_27[2] then
				local v45 = p_u_27[2]
				if v45.hp / v45.maxHp < 1 then
					v34 = p_u_27[2] or v34
				end
			end
			__set_list(v44, 1, {v34})
			return v44
		elseif v_u_28 == "tanks" then
			local v47 = v_u_18(v_u_6(v30, function(p46)
				-- upvalues: (copy) p_u_27
				return p46 == p_u_27[2] and true or p46 == p_u_27[3]
			end), v_u_8)
			local v48 = {}
			if v47 and v47.hp / v47.maxHp < 1 then
				v34 = v47 or v34
			end
			__set_list(v48, 1, {v34})
			return v48
		elseif v_u_28 == "hurt" then
			local v50 = v_u_6(v30, function(p49)
				return p49.hp / p49.maxHp < 1
			end)
			return #v50 == 0 and { v34 } or v50
		elseif v_u_28 == "twoLow" or v_u_28 == "open" then
			table.sort(v30, function(p51, p52)
				-- upvalues: (copy) v_u_28
				return p51.hp / p51.maxHp + (v_u_28 == "open" and p51.shield > 0 and 2 or 0) < p52.hp / p52.maxHp + (v_u_28 == "open" and p52.shield > 0 and 2 or 0)
			end)
			return { v30[1], v30[2] }
		elseif v_u_28 == "backHurt" then
			local v53 = v_u_18
			local v_u_54 = 2
			local v56 = v_u_6(v30, function(p55)
				-- upvalues: (copy) v_u_54
				return ((p55.slot or 1) <= 2 and 1 or 2) == v_u_54
			end)
			if #v56 > 0 then
				v30 = v56
			end
			local v57 = v53(v30, v_u_8)
			local v58 = {}
			if v57 and v57.hp / v57.maxHp < 1 then
				v34 = v57 or v34
			end
			__set_list(v58, 1, {v34})
			return v58
		elseif v_u_28 == "hurtRow" or v_u_28 == "chosenRow" then
			local v_u_59 = v_u_28 == "chosenRow" and p_u_24.hurt or v_u_13(v30)
			local v61 = v_u_6(v30, function(p60)
				-- upvalues: (copy) v_u_59
				return ((p60.slot or 1) <= 2 and 1 or 2) == v_u_59
			end)
			if #v61 > 0 then
				return v61
			else
				return v30
			end
		elseif v_u_28 == "threat" then
			return { (v_u_18(v31, v_u_20)) }
		elseif v_u_28 == "boss" then
			return { (v_u_18(v31, function(p62)
					return p62.boss and 0 or 1
				end)) }
		elseif v_u_28 == "counter" then
			local v63 = p_u_27[2] and p_u_27[2].ud1Counter
			if v63 then
				v63 = p23:Find(p_u_27[2].ud1Counter)
			end
			local v64 = {}
			if v63 and table.find(v31, v63) then
				v32 = v63 or v32
			end
			__set_list(v64, 1, {v32})
			return v64
		elseif v_u_28 == "other" then
			for _, v65 in ipairs(v31) do
				if v65 == v_u_33 then
					continue
				end
				return { v65 }
			end
			return { v_u_33 }
		elseif v_u_28 == "others" then
			return #v31 == 1 and v31 and v31 or v_u_6(v31, function(p66)
				-- upvalues: (copy) p_u_24
				return p66.id ~= p_u_24.lock
			end)
		elseif v_u_28 == "front" then
			return { (v_u_18(v31, v_u_22)) }
		elseif v_u_28 == "far" then
			return { (v_u_18(v31, function(p67)
					return -(p67.slot or 1)
				end)) }
		elseif v_u_28 == "low" then
			return { (v_u_18(v31, v_u_8)) }
		elseif v_u_28 == "rearLow" then
			return { v_u_18(v_u_6(v31, function(p68)
					return ((p68.slot or 1) <= 2 and 1 or 2) == 2
				end), v_u_8) or v_u_33 }
		elseif v_u_28 == "rearPower" then
			local v69 = {}
			local v70 = v_u_18
			local v_u_71 = 2
			local v73 = v_u_6(v31, function(p72)
				-- upvalues: (copy) v_u_71
				return ((p72.slot or 1) <= 2 and 1 or 2) == v_u_71
			end)
			if #v73 > 0 then
				v31 = v73
			end
			__set_list(v69, 1, {(v70(v31, v_u_20))})
			return v69
		elseif v_u_28 == "near" then
			return { v_u_33, (v_u_18(v_u_6(v31, function(p74)
					-- upvalues: (copy) v_u_33
					return p74 ~= v_u_33
				end), function(p75)
					-- upvalues: (copy) v_u_33
					local v76 = (p75.slot or 1) - (v_u_33.slot or 1)
					return math.abs(v76)
				end)) }
		elseif v_u_28 == "dense" then
			local v77 = {}
			local v_u_79 = #v_u_6(v31, function(p78)
				return ((p78.slot or 1) <= 2 and 1 or 2) == 1
			end) * 2 >= #v31 and 1 or 2
			local v81 = v_u_6(v31, function(p80)
				-- upvalues: (copy) v_u_79
				return ((p80.slot or 1) <= 2 and 1 or 2) == v_u_79
			end)
			if #v81 <= 0 then
				v81 = v31
			end
			__set_list(v77, 1, {v81[1]})
			return v77
		elseif v_u_28 == "packed" or v_u_28 == "markedRow" then
			local v_u_82 = p_u_24.row or ((v_u_33.slot or 1) <= 2 and 1 or 2)
			local v84 = v_u_6(v31, function(p83)
				-- upvalues: (copy) v_u_82
				return ((p83.slot or 1) <= 2 and 1 or 2) == v_u_82
			end)
			if #v84 > 0 then
				return v84
			else
				return v31
			end
		elseif v_u_28 == "spare" then
			local v_u_85 = 3 - (p_u_24.row or ((v_u_33.slot or 1) <= 2 and 1 or 2))
			local v87 = v_u_6(v31, function(p86)
				-- upvalues: (copy) v_u_85
				return ((p86.slot or 1) <= 2 and 1 or 2) == v_u_85
			end)
			if #v87 > 0 then
				return v87
			else
				return v31
			end
		elseif v_u_28 == "fronts" then
			local v_u_88 = 1
			local v90 = v_u_6(v31, function(p89)
				-- upvalues: (copy) v_u_88
				return ((p89.slot or 1) <= 2 and 1 or 2) == v_u_88
			end)
			if #v90 > 0 then
				return v90
			else
				return v31
			end
		elseif v_u_28 == "backs" then
			local v_u_91 = 2
			local v93 = v_u_6(v31, function(p92)
				-- upvalues: (copy) v_u_91
				return ((p92.slot or 1) <= 2 and 1 or 2) == v_u_91
			end)
			if #v93 > 0 then
				return v93
			else
				return v31
			end
		elseif v_u_28 == "ranks" then
			local v_u_94 = (v32.slot or 1) <= 2 and 1 or 2
			local v96 = v_u_6(v31, function(p95)
				-- upvalues: (copy) v_u_94
				return ((p95.slot or 1) <= 2 and 1 or 2) == v_u_94
			end)
			if #v96 > 0 then
				return v96
			else
				return v31
			end
		else
			if v_u_28 == "all" then
				return v31
			end
			if v_u_28 == "corridor" then
				return p_u_24.pulled and v31 and v31 or { v_u_33 }
			end
			if v_u_28 ~= "lock" or p26.op ~= "rain" then
				return v_u_28 == "lock" and { v_u_33 } or { v32 }
			end
			local v97 = { v_u_33 }
			for _, v98 in ipairs(v31) do
				if v98 == v_u_33 or v98.boss then
					continue
				end
				table.insert(v97, v98)
			end
			return v97
		end
	else
		return {}
	end
end
local function v_u_108(p100, p101, p102, p103) -- name: displace
	if p102.key or (p102.boss or (p102.side ~= 2 or (p102.summoned or p102.immune and (p102.immune.stun or p102.immune.slow)))) then
		return false
	end
	local v104 = {}
	local v105 = p103 and 1 or 2
	for _, v106 in ipairs(p100:Living(p102.side)) do
		v104[v106.slot or 1] = true
	end
	if ((p102.slot or 1) <= 2 and 1 or 2) ~= v105 then
		for v107 = v105 * 2 - 1, v105 * 2 do
			if v104[v107] then
				continue
			end
			p102.slot = v107
		end
	end
	p100:Status(p102, "slow", p101, 1.5, 0.15, true)
	return p102.status.slow ~= nil
end
local function v_u_132(p109, p110, p111, p112, p113, p114, p115) -- name: help
	local v116 = p113.v * p114
	local v117 = p113.op
	local v118 = p112.maxHp - p112.hp
	if v117 == "guard" then
		p109:Status(p112, "guard", p111, 4, v116, true)
	elseif v117 == "ward" then
		local v119 = v116 + (p110.bossWard and 0.04 or 0)
		if p112.hp > 0 then
			p109:Status(p112, "shield", p111, 4, v119, true)
			return
		end
	elseif v117 == "bulwark" then
		local v120 = #p109:Living(3 - p111.side)
		local v121 = v116 * math.min(3, v120)
		if p112.hp > 0 then
			p109:Status(p112, "shield", p111, 4, v121, true)
			return
		end
	else
		if v117 == "regen" then
			p109:Status(p112, "regen", p111, 3, v116, true)
			return
		end
		if v117 == "speed" then
			p109:Status(p112, "haste", p111, 4, v116, true)
			return
		end
		if v117 == "energy" then
			local v122 = (p112.teamEnergyUntil or 0) > p109.time and (p112.teamEnergy or 0) or 0
			p112.teamEnergy = math.max(v122, v116)
			p112.teamEnergyUntil = p109.time + 4
			return
		end
		if v117 == "read" then
			p110.hurt = (p112.slot or 1) <= 2 and 1 or 2
			return
		end
		if v117 == "share" then
			local v123 = p110.pool
			local v124 = math.ceil(v123)
			local v125 = math.min(v118, v124)
			local v126 = p110.pool
			local v127 = p110.pool
			p110.pool = v126 - math.min(v127, v125)
			if v125 > 0 then
				p109:Heal(p112, v125, p111, true)
				return
			end
		else
			local v128 = p112.maxHp * v116
			p109:Heal(p112, v128, p111, true)
			if v117 == "overflow" and (not p112.status.moonless and (p115 or #p110.g.members == 2)) and (p112.hp >= p112.maxHp and v118 < v128) then
				local v129 = (v128 - v118) / p112.maxHp
				local v130 = math.min(0.035, v129)
				if p112.hp > 0 then
					p109:Status(p112, "shield", p111, 4, v130, true)
					return
				end
			elseif v117 == "shelter" and p115 then
				for _, v131 in ipairs(p109:Living(p111.side)) do
					if v131.summoned or (v131.shield > 0 or v131.hp <= 0) then
						continue
					end
					p109:Status(v131, "shield", p111, 4, 0.04, true)
				end
			end
		end
	end
end
local function v_u_160(p133, p134, p135, p136, p137, p138, p139, p140, p141) -- name: strike
	-- upvalues: (copy) v_u_108, (copy) v_u_6
	local v142 = p137.op
	if v142 == "mark" then
		p134.mark = p136.id
		p134.row = (p136.slot or 1) <= 2 and 1 or 2
		return
	elseif v142 == "slow" then
		p133:Status(p136, "slow", p135, 3, p137.v, true)
		return
	elseif v142 == "weak" then
		p133:Status(p136, "weaken", p135, 3, p137.v, true)
		return
	elseif v142 == "stop" and p136.boss then
		p134.bossWard = true
		return
	else
		local v143 = p137.v * p138 / p141
		if v142 == "rain" and p141 > 1 then
			v143 = p137.v * p138 * (p140 == 1 and 0.72 or 0.28 / (p141 - 1))
		end
		if v142 == "bite" then
			local v144 = 0.15 * p138 * p135.atk
			local v145 = v144 - p133:BreakComboShield(p136, v144)
			local v146 = p135.atk
			local v147 = v145 / math.max(1, v146)
			if p134.g.id == "T02" then
				p134.carry = v147
			else
				v143 = v143 + v147
			end
		elseif v142 == "hammer" and p139 then
			v143 = v143 + (p134.carry or 0)
		elseif v142 == "shatter" and p136.id == p134.resist then
			v143 = v143 + 0.17 * p138
		elseif v142 == "pierce" or v142 == "salvo" then
			if p134.mark == p136.id then
				v143 = v143 + 0.12 * p138
				p134.mark = nil
			end
		elseif v142 == "corridor" and not p134.pulled then
			v143 = v143 + 0.14 * p138
		end
		if p133:Damage(p135, p136, v143 * (p135.specialScale or 1), true, nil, "combo") ~= nil and p136.hp > 0 then
			if v142 == "stop" or v142 == "bind" then
				if not p136.boss then
					p133:Status(p136, "stun", p135, p136.key and 0.22 or 0.4, 1, true)
					return
				end
			else
				if v142 == "bash" then
					p133:Status(p136, "weaken", p135, 2.4, 0.1, true)
					return
				end
				if v142 == "crack" then
					p133:Status(p136, "armorbreak", p135, 3, 0.12, true)
					return
				end
				if v142 == "venom" or v142 == "refresh" then
					local v148 = p136.status.poison
					if v142 == "refresh" and v148 then
						local v149 = v148.left
						local v150 = v148.left + 2
						local v151 = math.min(6, v150)
						v148.left = math.max(v149, v151)
					else
						p133:Status(p136, "poison", p135, 2, 0.003, true)
					end
				end
				if v142 == "push" or v142 == "pull" then
					if v_u_108(p133, p135, p136, v142 == "pull") and v142 == "pull" then
						p134.pulled = true
						return
					end
				elseif v142 == "freeze" then
					p133:Status(p136, "freeze", p135, p136.key and 0.35 or 0.85, 1, true)
					if not p136.status.freeze then
						p134.resist = p136.id
						return
					end
					if p140 == 1 then
						local v152 = p133.time
						local v153 = p136.status.freeze.left
						p134.thaw = v152 + math.min(0.85, v153)
						return
					end
				elseif v142 == "cover" and p139 then
					local v154 = ipairs
					local v155 = p133:Living(p135.side)
					local v_u_156 = 1
					local v158 = v_u_6(v155, function(p157)
						-- upvalues: (copy) v_u_156
						return ((p157.slot or 1) <= 2 and 1 or 2) == v_u_156
					end)
					if #v158 > 0 then
						v155 = v158
					end
					for _, v159 in v154(v155) do
						if v159.summoned then
							continue
						end
						p133:Status(v159, "guard", p135, 3, 0.09, true)
					end
				end
			end
		end
	end
end
function v1.Link(p161, p162, p163) -- name: Link
	local v164 = p162 and (p162.hp > 0 and not (p162.summoned or p162.arenaNPC))
	if v164 then
		v164 = p162.loadout
	end
	if v164 and table.find(p163.members, p162.key) then
		local v165 = p162.side .. "/" .. p163.id
		p161.artChains = p161.artChains or {}
		local v166 = p161.artChains[v165]
		if v166 and (v166.ready and v166.ready > p161.time + 1e-7) then
			return
		else
			local v167 = v166 and v166.actor
			if v167 then
				v167 = p161:Find(v166.actor)
			end
			local v168 = v167 and (v167.hp > 0 and not (v167.summoned or v167.arenaNPC))
			if v168 then
				v168 = v167.loadout
			end
			if v168 and (v167.side == p162.side and (v167.key ~= p162.key and (v167.teamUp == p163.id and p161.time - v166.at <= 12.0000001))) then
				local v169 = p161:Target(p162)
				if v169 then
					local v170 = {
						["g"] = p163,
						["ids"] = {},
						["side"] = p162.side,
						["first"] = v167.id,
						["last"] = p162.id,
						["start"] = p161.time
					}
					for _, v171 in ipairs(p161.units) do
						local v172 = v171 and (v171.hp > 0 and not (v171.summoned or v171.arenaNPC))
						if v172 then
							v172 = v171.loadout
						end
						if not v172 or (v171.side ~= p162.side or v171.teamUp ~= p163.id) then
							continue
						end
						local v173 = table.find(p163.members, v171.key)
						if not v173 then
							continue
						end
						v170.ids[v173] = v171.id
					end
					local v174 = v167 and (v167.hp > 0 and not (v167.summoned or v167.arenaNPC))
					if v174 then
						v174 = v167.loadout
					end
					if v174 then
						if v167.teamUp == v170.g.id and v170.side == v167.side then
							v174 = v170.ids[table.find(v170.g.members, v167.key)] == v167.id
						else
							v174 = false
						end
					end
					if v174 then
						local v175 = p162 and (p162.hp > 0 and not (p162.summoned or p162.arenaNPC))
						if v175 then
							v175 = p162.loadout
						end
						if v175 then
							if p162.teamUp == v170.g.id and v170.side == p162.side then
								v175 = v170.ids[table.find(v170.g.members, p162.key)] == p162.id
							else
								v175 = false
							end
						end
						if v175 then
							p161.artChains[v165] = {
								["ready"] = p161.time + 10
							}
							p161:Event("team_start", p162, v169, 0, {
								["partner"] = v167.id,
								["link"] = p163.id
							})
							p161:Schedule(p162, v169, 0.24, 0, false, "arts_link")
							local v176 = p161.queue[#p161.queue]
							v176.teamCast = v170
							v176.beat = 1
							v176.contact = false
							return
						end
					end
				end
			else
				p161.artChains[v165] = {
					["actor"] = p162.id,
					["at"] = p161.time
				}
				return
			end
		end
	else
		return
	end
end
function v1.Step(p177, p178, p179, p180) -- name: Step
	-- upvalues: (copy) v_u_99, (copy) v_u_6, (copy) v_u_132, (copy) v_u_160
	local v181 = p180.teamCast
	local v182 = p177:Find(v181.first)
	local v183 = p178 and (p178.hp > 0 and not (p178.summoned or p178.arenaNPC))
	if v183 then
		v183 = p178.loadout
	end
	if v183 then
		if p178.teamUp == v181.g.id and v181.side == p178.side then
			v183 = v181.ids[table.find(v181.g.members, p178.key)] == p178.id
		else
			v183 = false
		end
	end
	if v183 then
		local v184 = v182 and (v182.hp > 0 and not (v182.summoned or v182.arenaNPC))
		if v184 then
			v184 = v182.loadout
		end
		if v184 then
			if v182.teamUp == v181.g.id and v181.side == v182.side then
				v184 = v181.ids[table.find(v181.g.members, v182.key)] == v182.id
			else
				v184 = false
			end
		end
		if v184 and (p178.id == v181.last and (p179 and p179.side ~= v181.side)) then
			local v185 = {}
			local v186 = 0
			local v187 = 0
			for v188, v189 in pairs(v181.ids) do
				local v190 = p177:Find(v189)
				local v191 = v190 and (v190.hp > 0 and not (v190.summoned or v190.arenaNPC))
				if v191 then
					v191 = v190.loadout
				end
				if v191 then
					if v190.teamUp == v181.g.id and v181.side == v190.side then
						v191 = v181.ids[table.find(v181.g.members, v190.key)] == v190.id
					else
						v191 = false
					end
				end
				if v191 then
					v185[v188] = v190
					v186 = v186 + 1
					if not v190.awake then
						continue
					end
					v187 = v187 + 1
				else
					v181.ids[v188] = nil
				end
			end
			local v192 = v186 == 3
			local v193 = v187 * 0.2 / v186 + 1
			local v194 = p180.beat
			local v195 = v181.g
			local v196 = v195.steps[v194]
			if not v196 then
				return
			end
			local v197 = v185[v196.who]
			if v197 then
				local v198 = v_u_99(p177, v181, v197, v196, v185)
				local v199 = v198[1]
				if v196.op == "share" and v199 then
					table.sort(v198, function(p200, p201)
						return p200.hp / p200.maxHp < p201.hp / p201.maxHp
					end)
					v199 = v198[1]
				end
				if v199 then
					local v202 = {
						["link"] = v195.id,
						["beat"] = v194,
						["op"] = v196.op,
						["finish"] = v194 == #v195.steps,
						["awake"] = v197.awake == true
					}
					if not p180.contact then
						local v203 = v196.op == "hit" and (v195.steps[v194 + 1] and v195.steps[v194 + 1].who == v196.who) and 0.16 or 0.24
						if v195.id == "T27" and v194 == 3 then
							if v181.thaw then
								local v204 = v181.thaw - p177.time
								v203 = math.clamp(v204, 0.1, 0.65) or 0.1
							else
								v203 = 0.1
							end
						end
						if v196.at then
							local v205 = v181.start + v196.at - p177.time - 1e-6
							v203 = math.max(0.01, v205)
						end
						v202.span = v203
						p177:Event("team_wind", v197, v199, 0, v202)
						p177:Schedule(p178, p179, v203, 0, false, "arts_link")
						local v206 = p177.queue[#p177.queue]
						v206.teamCast = v181
						v206.beat = v194
						v206.contact = true
						return
					end
					local v207 = v199.side == v197.side
					v202.targets = {}
					if v196.op == "share" then
						v181.pool = 0
						for _, v208 in ipairs(p177:Living(v197.side)) do
							if v208.summoned then
								continue
							end
							v181.pool = v181.pool + v208.maxHp
						end
						local v210 = v181.pool * v196.v * v193 / #v_u_6(p177:Living(v197.side), function(p209)
							return not p209.summoned
						end)
						v181.pool = math.floor(v210)
						local v211 = v181.pool
						v198 = {}
						for _, v212 in ipairs(v198) do
							if v211 <= 0 then
								break
							end
							table.insert(v198, v212)
							v211 = v211 - (v212.maxHp - v212.hp)
						end
					end
					if not v207 then
						v181.lock = v199.id
					end
					for v213, v214 in ipairs(v198) do
						if v214.hp <= 0 or (p178.hp <= 0 or (v182.hp <= 0 or v197.hp <= 0)) then
							continue
						end
						local v215 = v202.targets
						local v216 = v214.id
						table.insert(v215, v216)
						if v207 then
							v_u_132(p177, v181, v197, v214, v196, v193, v192)
						else
							v_u_160(p177, v181, v197, v214, v196, v193, v192, v213, #v198)
						end
					end
					p177:Event("team_contact", v197, v199, 0, v202)
				end
			end
			if v194 < #v195.steps then
				local v217 = v196.op == "heal" and 0.25 or 0.07
				local v218 = v195.id == "T27" and v194 == 2 and 0.01 or v217
				local v219 = v194 + 1
				p177:Schedule(p178, p179, v218, 0, false, "arts_link")
				local v220 = p177.queue[#p177.queue]
				v220.teamCast = v181
				v220.beat = v219
				v220.contact = false
			end
			return
		end
	end
end
return v1
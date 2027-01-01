-- Path : ReplicatedStorage.ManhwaPixel.UD1GearEffects
local v_u_1 = {}
v_u_1.__index = v_u_1
local function v_u_7(p2, p3) -- name: allies
	local v4 = {}
	for _, v5 in ipairs(p2.units) do
		local v6
		if v5 then
			v6 = v5.hp > 0
		else
			v6 = v5
		end
		if not v6 or (v5.side ~= p3 or v5.summoned) then
			continue
		end
		table.insert(v4, v5)
	end
	return v4
end
local function v_u_14(p8, p9, p10) -- name: weakest
	local v11 = nil
	for _, v12 in ipairs(p8.units) do
		if v12.side ~= p9 or (v12 == p10 or v12.summoned) then
			continue
		end
		local v13
		if v12 then
			v13 = v12.hp > 0
		else
			v13 = v12
		end
		if not v13 or v11 and v12.hp / v12.maxHp >= v11.hp / v11.maxHp then
			continue
		end
		v11 = v12
	end
	return v11
end
local function v_u_18(p15, p16) -- name: tagged
	for _, v17 in ipairs(p15.shieldLayers or {}) do
		if v17.tag ~= p16 or v17.amount <= 0 then
			continue
		end
		return v17
	end
end
function v_u_1.Bind(p19, p20) -- name: Bind
	-- upvalues: (copy) v_u_1, (copy) v_u_7
	local v21 = p19.ud1Gear
	p19.ud1Gear = nil
	if p20.UD1Gear then
		local v22 = nil
		for _, v23 in ipairs(p19.units) do
			if not v23.loadout or (v23.summoned or v23.arenaNPC) then
				continue
			end
			for _, v24 in ipairs(v23.gear or {}) do
				local v25 = p20.GearById[v24.def]
				if v25 then
					v25 = v25.ud1Gear
				end
				if not v25 then
					continue
				end
				if not v22 then
					local v26 = {
						["b"] = p19,
						["rows"] = {},
						["slots"] = {},
						["byKey"] = {},
						["lastLoss"] = {},
						["wards"] = {},
						["guard"] = {},
						["treatment"] = {},
						["prism"] = {},
						["venom"] = {},
						["thaw"] = v21 and (v21.thaw or { 0, 0 }) or { 0, 0 },
						["nextTick"] = p19.time
					}
					local v27 = v_u_1
					v22 = setmetatable(v26, v27)
				end
				local v28 = v24.uid or v24.def
				local v29 = v23.side
				local v30 = tostring(v29)
				local v31 = v23.ownerId or ""
				local v32 = v30 .. "/" .. tostring(v31) .. "/" .. v23.key .. "/" .. v28
				local v33
				if v21 then
					v33 = v21.byKey[v32]
				else
					v33 = v21
				end
				local v34 = {
					["u"] = nil,
					["id"] = nil,
					["k"] = nil,
					["count"] = nil,
					["cd"] = nil,
					["cd2"] = nil,
					["seen"] = nil,
					["buff"] = nil,
					["first"] = true,
					["since"] = nil,
					["extra"] = 0,
					["u"] = v23,
					["id"] = v25,
					["k"] = v32,
					["count"] = v33 and (v33.count or 0) or 0
				}
				local v35
				if v33 then
					v35 = v33.cd
				else
					v35 = v33
				end
				v34.cd = v35
				if v33 then
					v33 = v33.cd2
				end
				v34.cd2 = v33
				v34.seen = {}
				v34.buff = {}
				v34.since = p19.time
				if v25 == 12 then
					for _, v36 in ipairs((v_u_7(p19, v23.side))) do
						if v36 == v23 or v34.partner and v36.maxHp >= v34.partner.maxHp then
							continue
						end
						v34.partner = v36
					end
				end
				local v37 = v22.rows
				table.insert(v37, v34)
				v22.byKey[v32] = v34
				v22.slots[v23] = v22.slots[v23] or {}
				v22.slots[v23][v25] = v34
			end
		end
		p19.ud1Gear = v22
	end
end
function v_u_1.begin(p38, p39) -- name: begin
	local v40 = p39.a
	local v41 = p39.target
	local v42 = p38.b
	if p39.special then
		local v43 = p38.prism[v40]
		if v43 and v42.time < v43 then
			p39.sp = (p39.sp or 0) + 0.12
		end
		p38.prism[v40] = nil
		local v44 = p38.slots[v40]
		if v44 then
			local v45 = v44[8]
			if v45 and v45.primed then
				p39.sp = (p39.sp or 0) + 0.08
				v45.primed = nil
			end
			local v46 = v44[3]
			if v46 and v46.count > 0 then
				p39.maw = v46.count
				v46.count = 0
			end
		end
	end
	for _, v47 in ipairs(p38.rows) do
		local v48 = v47.u
		local v49
		if v48 then
			v49 = v48.hp > 0
		else
			v49 = v48
		end
		if not v49 then
			continue
		end
		if v47.id == 5 and (p39.special and (v40.side == v48.side and (v48 ~= v40 and not v40.summoned))) then
			if v47.last == v40 then
				continue
			end
			local v50
			if (v47.cd or 0) > v42.time + 1e-7 then
				v50 = false
			else
				v47.cd = v42.time + 4
				v50 = true
			end
			if v50 then
				local v51
				if v48 then
					v51 = v48.hp > 0
				else
					v51 = v48
				end
				if v51 and not (v48.status.seal or v48.status.despair) then
					local v52 = v48.energy + 3
					v48.energy = math.min(100, v52)
				end
			end
			local v53 = v47.last
			if v53 then
				v53 = v53.hp > 0
			end
			if v53 then
				local v54
				if (v47.cd2 or 0) > v42.time + 1e-7 then
					v54 = false
				else
					v47.cd2 = v42.time + 10
					v54 = true
				end
				if v54 then
					local v55 = v47.last
					local v56 = v47.k
					local v57
					if v55 then
						v57 = v55.hp > 0
					else
						v57 = v55
					end
					if v57 then
						v42:Status(v55, "shield", v48, 4, 0.05, false, v56)
					end
					local v58 = v47.k
					local v59
					if v40 then
						v59 = v40.hp > 0
					else
						v59 = v40
					end
					if v59 then
						v42:Status(v40, "shield", v48, 4, 0.05, false, v58)
					end
					v47.last = nil
				else
					v47.last = v40
				end
			else
				v47.last = v40
			end
		else
			local v60
			if v47.id == 17 and (v41 and (v40.side ~= v48.side and (v41.side == v48.side and (v41.slot == 3 or v41.slot == 4)))) then
				local v61
				if (v47.cd or 0) > v42.time + 1e-7 then
					v61 = false
				else
					v47.cd = v42.time + 8
					v61 = true
				end
				if v61 then
					local v62 = v40.immune
					if v62 then
						v62 = v40.immune.weaken
					end
					if v62 then
						local v63 = v47.k
						local v64
						if v41 then
							v64 = v41.hp > 0
						else
							v64 = v41
						end
						if not v64 then
							continue
						end
						v42:Status(v41, "shield", v48, 3, 0.05, false, v63)
					else
						local v65
						if v40 then
							v65 = v40.hp > 0
						else
							v65 = v40
						end
						if not v65 or v40.status.weaken and v40.status.weaken.v > 0.09 then
							continue
						end
						v42:Status(v40, "weaken", v48, 3, 0.09)
					end
				else
					if v47.id ~= 21 or (v41 ~= v48 or (not p39.special or v40.side == v48.side)) then
						continue
					end
					if (v47.cd or 0) > v42.time + 1e-7 then
						v60 = false
					else
						v47.cd = v42.time + 8
						v60 = true
					end
					if not v60 then
						continue
					end
					p39.stand = v48
				end
			else
				if v47.id ~= 21 or (v41 ~= v48 or (not p39.special or v40.side == v48.side)) then
					continue
				end
				if (v47.cd or 0) > v42.time + 1e-7 then
					v60 = false
				else
					v47.cd = v42.time + 8
					v60 = true
				end
				if not v60 then
					continue
				end
				p39.stand = v48
			end
		end
	end
end
function v_u_1.modify(p66, p67, p68, p69, p70, p71) -- name: modify
	local v72 = p66.b
	local v73 = p66.slots[p68]
	if v73 and p71 then
		local v74 = v73[4]
		if v74 then
			if not v74.seen[p69] and p69.hp >= p69.maxHp then
				p70 = p70 * 1.15
			end
			v74.seen[p69] = v72.time
		end
		if p67.normal and (v73[7] and p69.status.might) then
			p70 = p70 * 1.12
			v73[7].buff[p69] = true
		end
	end
	if p67.stand == p69 then
		p70 = p70 * 0.88
	end
	if p71 and p70 > 0 then
		if (p66.guard[p69] or 0) > v72.time then
			p66.guard[p69] = nil
			p70 = p70 * 0.88
		end
		local v75 = p66.wards[p69]
		if v75 and (v75.due > v72.time and (not v75.move or v75.move == p67)) then
			v75.move = p67
			local v76 = p70 * 0.28
			local v77 = v75.left
			local v78 = math.min(v76, v77)
			v75.left = v75.left - v78
			p70 = p70 - v78
		end
	end
	return p70
end
local function v_u_83(p79, p80) -- name: other
	for _, v81 in ipairs(p79.units) do
		local v82
		if v81 then
			v82 = v81.hp > 0
		else
			v82 = v81
		end
		if not v82 or (v81 == p80 or v81.side ~= p80.side) then
			continue
		end
		return v81
	end
end
local function v_u_90(p84, p85, p86) -- name: markPoison
	local v87
	if p86 then
		v87 = p86.hp > 0
	else
		v87 = p86
	end
	if v87 then
		local v88 = p86.immune
		if v88 then
			v88 = p86.immune.poison
		end
		if not v88 then
			local v89 = p84.b
			p84.venom[p86] = {
				["s"] = nil,
				["nextAt"] = nil,
				["left"] = 4,
				["s"] = p85,
				["nextAt"] = v89.time + 1
			}
			v89:Event("status", p85.u, p86, 0, {
				["status"] = "poison"
			})
		end
	end
end
function v_u_1.impact(p91, p92, p93, p94, p95, p96) -- name: impact
	-- upvalues: (copy) v_u_14, (copy) v_u_83
	if p93.side == p94.side then
		return
	end
	local v97 = p91.b
	if p95 > 0 then
		p91.lastLoss[p94] = v97.time
		p91.treatment[p94] = nil
	end
	if p92.normal then
		p92.gearTouches = (p92.gearTouches or 0) + 1
		if not p92.gearFirst then
			p92.gearFirst = p94
		end
		if p96 > 0 then
			p92.gearBlocked = true
		end
	end
	for _, v98 in ipairs(p91.rows) do
		local v99 = v98.u
		local v100 = v98.id
		local v101
		if v99 then
			v101 = v99.hp > 0
		else
			v101 = v99
		end
		if not v101 then
			continue
		end
		if v100 == 2 and (v99 == p94 and v98.count < 3) then
			p92.tideGuard = p92.tideGuard or {}
			if p92.tideGuard[p94] then
				continue
			end
			if p96 <= 0 then
				if p95 <= 0 or p94.shield > 0 then
					continue
				end
				local v102
				if (v98.cd or 0) > v97.time + 1e-7 then
					v102 = false
				else
					v98.cd = v97.time + 4
					v102 = true
				end
				if not v102 then
					continue
				end
			end
			p92.tideGuard[p94] = true
			v98.count = v98.count + 1
		else
			local v103, v104, v105, v106, v107, v108, v109, v110, v111, v112
			if v100 == 4 and (p93.side == v99.side and p93 ~= v99) then
				local v113
				if p94 then
					v113 = p94.hp > 0
				else
					v113 = p94
				end
				if v113 or (not v98.seen[p94] or v97.time - v98.seen[p94] > 3) then
					if v100 == 12 and (v98.partner == p94 and p95 > 0) then
						if p94 then
							v103 = p94.hp > 0
						else
							v103 = p94
						end
						if v103 and p94.hp / p94.maxHp < 0.5 then
							if (v98.cd or 0) > v97.time + 1e-7 then
								v104 = false
							else
								v98.cd = v97.time + 10
								v104 = true
							end
							if v104 then
								v105 = v98.k
								if v99 then
									v106 = v99.hp > 0
								else
									v106 = v99
								end
								if v106 then
									v97:Status(v99, "shield", v99, 5, 0.07, false, v105)
								end
								p91.guard[p94] = v97.time + 3
							else
								if v100 == 18 and (p94.side == v99.side and p95 > 0) then
									goto l125
								end
								if p92.normal and v99 == p93 then
									goto l258
								end
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						elseif v100 == 18 and (p94.side == v99.side and p95 > 0) then
							::l131::
							if p94 then
								v109 = p94.hp > 0
							else
								v109 = p94
							end
							if v109 and p94.hp / p94.maxHp < 0.25 then
								if (v98.cd or 0) > v97.time + 1e-7 then
									v110 = false
								else
									v98.cd = v97.time + 15
									v110 = true
								end
								if v110 then
									v111 = v98.k
									if p94 then
										v112 = p94.hp > 0
									else
										v112 = p94
									end
									if not v112 then
										continue
									end
									v97:Status(p94, "shield", v99, 4, 0.08, false, v111)
								elseif p92.normal and v99 == p93 then
									if v100 == 2 and v98.count >= 3 then
										goto l97
									end
									if v100 ~= 8 or not p94.status.slow then
										goto l122
									end
									v98.primed = true
								else
									if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
										continue
									end
									v98.mark = nil
									if v99 then
										v107 = v99.hp > 0
									else
										v107 = v99
									end
									if not v107 then
										continue
									end
									if p94 then
										v108 = p94.hp > 0
									else
										v108 = p94
									end
									if not v108 or v99.side == p94.side then
										continue
									end
									v97:Damage(v99, p94, 0.55, true, nil, "gear")
								end
							elseif p92.normal and v99 == p93 then
								if v100 == 2 and v98.count >= 3 then
									goto l97
								end
								if v100 ~= 8 or not p94.status.slow then
									goto l122
								end
								v98.primed = true
							else
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						elseif p92.normal and v99 == p93 then
							if v100 == 2 and v98.count >= 3 then
								goto l97
							end
							if v100 ~= 8 or not p94.status.slow then
								goto l122
							end
							v98.primed = true
						else
							if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
								continue
							end
							v98.mark = nil
							if v99 then
								v107 = v99.hp > 0
							else
								v107 = v99
							end
							if not v107 then
								continue
							end
							if p94 then
								v108 = p94.hp > 0
							else
								v108 = p94
							end
							if not v108 or v99.side == p94.side then
								continue
							end
							v97:Damage(v99, p94, 0.55, true, nil, "gear")
						end
					elseif v100 == 18 and (p94.side == v99.side and p95 > 0) then
						if p94 then
							v109 = p94.hp > 0
						else
							v109 = p94
						end
						if v109 and p94.hp / p94.maxHp < 0.25 then
							if (v98.cd or 0) > v97.time + 1e-7 then
								v110 = false
							else
								v98.cd = v97.time + 15
								v110 = true
							end
							if v110 then
								v111 = v98.k
								if p94 then
									v112 = p94.hp > 0
								else
									v112 = p94
								end
								if not v112 then
									continue
								end
								v97:Status(p94, "shield", v99, 4, 0.08, false, v111)
							elseif p92.normal and v99 == p93 then
								if v100 == 2 and v98.count >= 3 then
									goto l97
								end
								if v100 ~= 8 or not p94.status.slow then
									goto l122
								end
								v98.primed = true
							else
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						elseif p92.normal and v99 == p93 then
							if v100 == 2 and v98.count >= 3 then
								goto l97
							end
							if v100 ~= 8 or not p94.status.slow then
								goto l122
							end
							v98.primed = true
						else
							if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
								continue
							end
							v98.mark = nil
							if v99 then
								v107 = v99.hp > 0
							else
								v107 = v99
							end
							if not v107 then
								continue
							end
							if p94 then
								v108 = p94.hp > 0
							else
								v108 = p94
							end
							if not v108 or v99.side == p94.side then
								continue
							end
							v97:Damage(v99, p94, 0.55, true, nil, "gear")
						end
					elseif p92.normal and v99 == p93 then
						if v100 == 2 and v98.count >= 3 then
							goto l97
						end
						if v100 ~= 8 or not p94.status.slow then
							goto l122
						end
						v98.primed = true
					else
						if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
							continue
						end
						v98.mark = nil
						if v99 then
							v107 = v99.hp > 0
						else
							v107 = v99
						end
						if not v107 then
							continue
						end
						if p94 then
							v108 = p94.hp > 0
						else
							v108 = p94
						end
						if not v108 or v99.side == p94.side then
							continue
						end
						v97:Damage(v99, p94, 0.55, true, nil, "gear")
					end
				else
					local v114
					if (v98.cd or 0) > v97.time + 1e-7 then
						v114 = false
					else
						v98.cd = v97.time + 5
						v114 = true
					end
					if v114 then
						local v115
						if v99 then
							v115 = v99.hp > 0
						else
							v115 = v99
						end
						if not v115 or (v99.status.seal or v99.status.despair) then
							continue
						end
						local v116 = v99.energy + 4
						v99.energy = math.min(100, v116)
					elseif v100 == 12 and (v98.partner == p94 and p95 > 0) then
						if p94 then
							v103 = p94.hp > 0
						else
							v103 = p94
						end
						if v103 and p94.hp / p94.maxHp < 0.5 then
							if (v98.cd or 0) > v97.time + 1e-7 then
								v104 = false
							else
								v98.cd = v97.time + 10
								v104 = true
							end
							if v104 then
								v105 = v98.k
								if v99 then
									v106 = v99.hp > 0
								else
									v106 = v99
								end
								if v106 then
									v97:Status(v99, "shield", v99, 5, 0.07, false, v105)
								end
								p91.guard[p94] = v97.time + 3
							else
								if v100 == 18 and (p94.side == v99.side and p95 > 0) then
									goto l125
								end
								if p92.normal and v99 == p93 then
									goto l258
								end
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						else
							if v100 == 18 and (p94.side == v99.side and p95 > 0) then
								goto l131
							end
							if p92.normal and v99 == p93 then
								if v100 == 2 and v98.count >= 3 then
									::l97::
									local v117
									if p94 then
										v117 = p94.hp > 0
									else
										v117 = p94
									end
									if v117 then
										v98.count = 0
										local v118
										if v99 then
											v118 = v99.hp > 0
										else
											v118 = v99
										end
										if v118 then
											local v119
											if p94 then
												v119 = p94.hp > 0
											else
												v119 = p94
											end
											if v119 and v99.side ~= p94.side then
												v97:Damage(v99, p94, 1.35, true, nil, "gear")
											end
										end
										if not p94.boss then
											continue
										end
										local v120 = v_u_14(v97, v99.side)
										local v121 = v98.k
										local v122
										if v120 then
											v122 = v120.hp > 0
										else
											v122 = v120
										end
										if not v122 then
											continue
										end
										v97:Status(v120, "shield", v99, 3, 0.06, false, v121)
									elseif v100 == 8 and p94.status.slow then
										v98.primed = true
									else
										::l122::
										local v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134
										if v100 == 13 and (v98.seen[p94] and v98.seen[p94] > v97.time) then
											local v135
											if (v98.cd or 0) > v97.time + 1e-7 then
												v135 = false
											else
												v98.cd = v97.time + 7
												v135 = true
											end
											if v135 then
												v98.seen[p94] = nil
												local v136
												if v99 then
													v136 = v99.hp > 0
												else
													v136 = v99
												end
												if v136 and not (v99.status.seal or v99.status.despair) then
													local v137 = v99.energy + 3
													v99.energy = math.min(100, v137)
												end
												local v138
												if v99 then
													v138 = v99.hp > 0
												else
													v138 = v99
												end
												if not v138 then
													continue
												end
												local v139
												if p94 then
													v139 = p94.hp > 0
												else
													v139 = p94
												end
												if not v139 or v99.side == p94.side then
													continue
												end
												v97:Damage(v99, p94, 0.85, true, nil, "gear")
											elseif v100 == 16 then
												if v98.count >= 6 then
													if (v98.cd or 0) > v97.time + 1e-7 then
														v123 = false
													else
														v98.cd = v97.time + 5
														v123 = true
													end
													if v123 then
														v98.count = 0
														if v99 then
															v124 = v99.hp > 0
														else
															v124 = v99
														end
														if v124 then
															if p94 then
																v125 = p94.hp > 0
															else
																v125 = p94
															end
															if v125 and v99.side ~= p94.side then
																v97:Damage(v99, p94, 0.8, true, nil, "gear")
															end
														end
														if v99.hp / v99.maxHp < 0.5 then
															if v99 then
																v126 = v99.hp > 0
															else
																v126 = v99
															end
															if v126 then
																v97:Heal(v99, v99.maxHp * 0.03, v99, nil, nil, true)
															end
														end
													end
												end
												if p92.gearTouches > 2 then
													continue
												end
												v127 = v98.count + 1
												v98.count = math.min(6, v127)
											else
												if v100 ~= 19 or not v98.first then
													continue
												end
												v98.first = nil
												if (v98.cd or 0) > v97.time + 1e-7 then
													v128 = false
												else
													v98.cd = v97.time + 8
													v128 = true
												end
												if not v128 then
													continue
												end
												v129 = 0
												for v142, v143 in ipairs(v97.units) do
													if v143 then
														v130 = v143.hp > 0
													else
														v130 = v143
													end
													if not v130 or (v143.side ~= p94.side or (v143 == p94 or v129 >= 2)) then
														continue
													end
													v129 = v129 + 1
													if p93 then
														v131 = p93.hp > 0
													else
														v131 = p93
													end
													if not v131 then
														continue
													end
													if v143 then
														v132 = v143.hp > 0
													else
														v132 = v143
													end
													if not v132 or p93.side == v143.side then
														continue
													end
													v97:Damage(p93, v143, 0.45, true, nil, "gear")
												end
												if v129 ~= 0 then
													break
												end
												if p93 then
													v133 = p93.hp > 0
												else
													v133 = p93
												end
												if not v133 then
													break
												end
												if p94 then
													v134 = p94.hp > 0
												else
													v134 = p94
												end
												if not v134 or p93.side == p94.side then
													break
												end
												v97:Damage(p93, p94, 0.55, true, nil, "gear")
											end
										elseif v100 == 16 then
											if v98.count >= 6 then
												if (v98.cd or 0) > v97.time + 1e-7 then
													v123 = false
												else
													v98.cd = v97.time + 5
													v123 = true
												end
												if v123 then
													v98.count = 0
													if v99 then
														v124 = v99.hp > 0
													else
														v124 = v99
													end
													if v124 then
														if p94 then
															v125 = p94.hp > 0
														else
															v125 = p94
														end
														if v125 and v99.side ~= p94.side then
															v97:Damage(v99, p94, 0.8, true, nil, "gear")
														end
													end
													if v99.hp / v99.maxHp < 0.5 then
														if v99 then
															v126 = v99.hp > 0
														else
															v126 = v99
														end
														if v126 then
															v97:Heal(v99, v99.maxHp * 0.03, v99, nil, nil, true)
														end
													end
												end
											end
											if p92.gearTouches > 2 then
												continue
											end
											v127 = v98.count + 1
											v98.count = math.min(6, v127)
										else
											if v100 ~= 19 or not v98.first then
												continue
											end
											v98.first = nil
											if (v98.cd or 0) > v97.time + 1e-7 then
												v128 = false
											else
												v98.cd = v97.time + 8
												v128 = true
											end
											if not v128 then
												continue
											end
											v129 = 0
											for v142, v143 in ipairs(v97.units) do
												if v143 then
													v130 = v143.hp > 0
												else
													v130 = v143
												end
												if not v130 or (v143.side ~= p94.side or (v143 == p94 or v129 >= 2)) then
													continue
												end
												v129 = v129 + 1
												if p93 then
													v131 = p93.hp > 0
												else
													v131 = p93
												end
												if not v131 then
													continue
												end
												if v143 then
													v132 = v143.hp > 0
												else
													v132 = v143
												end
												if not v132 or p93.side == v143.side then
													continue
												end
												v97:Damage(p93, v143, 0.45, true, nil, "gear")
											end
											if v129 ~= 0 then
												break
											end
											if p93 then
												v133 = p93.hp > 0
											else
												v133 = p93
											end
											if not v133 then
												break
											end
											if p94 then
												v134 = p94.hp > 0
											else
												v134 = p94
											end
											if not v134 or p93.side == p94.side then
												break
											end
											v97:Damage(p93, p94, 0.55, true, nil, "gear")
										end
									end
								else
									if v100 ~= 8 or not p94.status.slow then
										goto l122
									end
									v98.primed = true
								end
							else
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						end
					elseif v100 == 18 and (p94.side == v99.side and p95 > 0) then
						if p94 then
							v109 = p94.hp > 0
						else
							v109 = p94
						end
						if v109 and p94.hp / p94.maxHp < 0.25 then
							if (v98.cd or 0) > v97.time + 1e-7 then
								v110 = false
							else
								v98.cd = v97.time + 15
								v110 = true
							end
							if v110 then
								v111 = v98.k
								if p94 then
									v112 = p94.hp > 0
								else
									v112 = p94
								end
								if not v112 then
									continue
								end
								v97:Status(p94, "shield", v99, 4, 0.08, false, v111)
							elseif p92.normal and v99 == p93 then
								if v100 == 2 and v98.count >= 3 then
									goto l97
								end
								if v100 ~= 8 or not p94.status.slow then
									goto l122
								end
								v98.primed = true
							else
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						elseif p92.normal and v99 == p93 then
							if v100 == 2 and v98.count >= 3 then
								goto l97
							end
							if v100 ~= 8 or not p94.status.slow then
								goto l122
							end
							v98.primed = true
						else
							if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
								continue
							end
							v98.mark = nil
							if v99 then
								v107 = v99.hp > 0
							else
								v107 = v99
							end
							if not v107 then
								continue
							end
							if p94 then
								v108 = p94.hp > 0
							else
								v108 = p94
							end
							if not v108 or v99.side == p94.side then
								continue
							end
							v97:Damage(v99, p94, 0.55, true, nil, "gear")
						end
					elseif p92.normal and v99 == p93 then
						if v100 == 2 and v98.count >= 3 then
							goto l97
						end
						if v100 ~= 8 or not p94.status.slow then
							goto l122
						end
						v98.primed = true
					else
						if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
							continue
						end
						v98.mark = nil
						if v99 then
							v107 = v99.hp > 0
						else
							v107 = v99
						end
						if not v107 then
							continue
						end
						if p94 then
							v108 = p94.hp > 0
						else
							v108 = p94
						end
						if not v108 or v99.side == p94.side then
							continue
						end
						v97:Damage(v99, p94, 0.55, true, nil, "gear")
					end
				end
			elseif v100 == 12 and (v98.partner == p94 and p95 > 0) then
				if p94 then
					v103 = p94.hp > 0
				else
					v103 = p94
				end
				if v103 and p94.hp / p94.maxHp < 0.5 then
					if (v98.cd or 0) > v97.time + 1e-7 then
						v104 = false
					else
						v98.cd = v97.time + 10
						v104 = true
					end
					if v104 then
						v105 = v98.k
						if v99 then
							v106 = v99.hp > 0
						else
							v106 = v99
						end
						if v106 then
							v97:Status(v99, "shield", v99, 5, 0.07, false, v105)
						end
						p91.guard[p94] = v97.time + 3
					elseif v100 == 18 and (p94.side == v99.side and p95 > 0) then
						::l125::
						if p94 then
							v109 = p94.hp > 0
						else
							v109 = p94
						end
						if v109 and p94.hp / p94.maxHp < 0.25 then
							if (v98.cd or 0) > v97.time + 1e-7 then
								v110 = false
							else
								v98.cd = v97.time + 15
								v110 = true
							end
							if v110 then
								v111 = v98.k
								if p94 then
									v112 = p94.hp > 0
								else
									v112 = p94
								end
								if not v112 then
									continue
								end
								v97:Status(p94, "shield", v99, 4, 0.08, false, v111)
							elseif p92.normal and v99 == p93 then
								if v100 == 2 and v98.count >= 3 then
									goto l97
								end
								if v100 ~= 8 or not p94.status.slow then
									goto l122
								end
								v98.primed = true
							else
								if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
									continue
								end
								v98.mark = nil
								if v99 then
									v107 = v99.hp > 0
								else
									v107 = v99
								end
								if not v107 then
									continue
								end
								if p94 then
									v108 = p94.hp > 0
								else
									v108 = p94
								end
								if not v108 or v99.side == p94.side then
									continue
								end
								v97:Damage(v99, p94, 0.55, true, nil, "gear")
							end
						elseif p92.normal and v99 == p93 then
							if v100 == 2 and v98.count >= 3 then
								goto l97
							end
							if v100 ~= 8 or not p94.status.slow then
								goto l122
							end
							v98.primed = true
						else
							if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
								continue
							end
							v98.mark = nil
							if v99 then
								v107 = v99.hp > 0
							else
								v107 = v99
							end
							if not v107 then
								continue
							end
							if p94 then
								v108 = p94.hp > 0
							else
								v108 = p94
							end
							if not v108 or v99.side == p94.side then
								continue
							end
							v97:Damage(v99, p94, 0.55, true, nil, "gear")
						end
					elseif p92.normal and v99 == p93 then
						::l258::
						if v100 == 2 and v98.count >= 3 then
							goto l97
						end
						if v100 ~= 8 or not p94.status.slow then
							goto l122
						end
						v98.primed = true
					else
						if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
							continue
						end
						v98.mark = nil
						if v99 then
							v107 = v99.hp > 0
						else
							v107 = v99
						end
						if not v107 then
							continue
						end
						if p94 then
							v108 = p94.hp > 0
						else
							v108 = p94
						end
						if not v108 or v99.side == p94.side then
							continue
						end
						v97:Damage(v99, p94, 0.55, true, nil, "gear")
					end
				else
					if v100 == 18 and (p94.side == v99.side and p95 > 0) then
						goto l131
					end
					if p92.normal and v99 == p93 then
						if v100 == 2 and v98.count >= 3 then
							goto l97
						end
						if v100 ~= 8 or not p94.status.slow then
							goto l122
						end
						v98.primed = true
					else
						if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
							continue
						end
						v98.mark = nil
						if v99 then
							v107 = v99.hp > 0
						else
							v107 = v99
						end
						if not v107 then
							continue
						end
						if p94 then
							v108 = p94.hp > 0
						else
							v108 = p94
						end
						if not v108 or v99.side == p94.side then
							continue
						end
						v97:Damage(v99, p94, 0.55, true, nil, "gear")
					end
				end
			elseif v100 == 18 and (p94.side == v99.side and p95 > 0) then
				if p94 then
					v109 = p94.hp > 0
				else
					v109 = p94
				end
				if v109 and p94.hp / p94.maxHp < 0.25 then
					if (v98.cd or 0) > v97.time + 1e-7 then
						v110 = false
					else
						v98.cd = v97.time + 15
						v110 = true
					end
					if v110 then
						v111 = v98.k
						if p94 then
							v112 = p94.hp > 0
						else
							v112 = p94
						end
						if not v112 then
							continue
						end
						v97:Status(p94, "shield", v99, 4, 0.08, false, v111)
					elseif p92.normal and v99 == p93 then
						if v100 == 2 and v98.count >= 3 then
							goto l97
						end
						if v100 ~= 8 or not p94.status.slow then
							goto l122
						end
						v98.primed = true
					else
						if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
							continue
						end
						v98.mark = nil
						if v99 then
							v107 = v99.hp > 0
						else
							v107 = v99
						end
						if not v107 then
							continue
						end
						if p94 then
							v108 = p94.hp > 0
						else
							v108 = p94
						end
						if not v108 or v99.side == p94.side then
							continue
						end
						v97:Damage(v99, p94, 0.55, true, nil, "gear")
					end
				elseif p92.normal and v99 == p93 then
					if v100 == 2 and v98.count >= 3 then
						goto l97
					end
					if v100 ~= 8 or not p94.status.slow then
						goto l122
					end
					v98.primed = true
				else
					if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
						continue
					end
					v98.mark = nil
					if v99 then
						v107 = v99.hp > 0
					else
						v107 = v99
					end
					if not v107 then
						continue
					end
					if p94 then
						v108 = p94.hp > 0
					else
						v108 = p94
					end
					if not v108 or v99.side == p94.side then
						continue
					end
					v97:Damage(v99, p94, 0.55, true, nil, "gear")
				end
			elseif p92.normal and v99 == p93 then
				if v100 == 2 and v98.count >= 3 then
					goto l97
				end
				if v100 ~= 8 or not p94.status.slow then
					goto l122
				end
				v98.primed = true
			else
				if v100 ~= 20 or (not p92.normal or (v99.side ~= p93.side or (p93 == v99 or (v98.mark ~= p94 or v97.time >= v98.untilAt)))) then
					continue
				end
				v98.mark = nil
				if v99 then
					v107 = v99.hp > 0
				else
					v107 = v99
				end
				if not v107 then
					continue
				end
				if p94 then
					v108 = p94.hp > 0
				else
					v108 = p94
				end
				if not v108 or v99.side == p94.side then
					continue
				end
				v97:Damage(v99, p94, 0.55, true, nil, "gear")
			end
		end
	end
	local v144
	if p94 then
		v144 = p94.hp > 0
	else
		v144 = p94
	end
	if not v144 and p91.venom[p94] then
		local v145 = p91.venom[p94].s
		p91.venom[p94] = nil
		local v146 = v145.u
		if v146 then
			v146 = v146.hp > 0
		end
		if v146 then
			local v147
			if (v145.cd or 0) > v97.time + 1e-7 then
				v147 = false
			else
				v145.cd = v97.time + 6
				v147 = true
			end
			if v147 then
				local v148 = v145.u
				local v149 = v_u_83(v97, p94)
				local v150
				if v148 then
					v150 = v148.hp > 0
				else
					v150 = v148
				end
				if v150 then
					local v151
					if v149 then
						v151 = v149.hp > 0
					else
						v151 = v149
					end
					if v151 and v148.side ~= v149.side then
						v97:Damage(v148, v149, 0.75, true, nil, "gear")
					end
				end
			end
		end
	end
end
function v_u_1.finish(p152, p153) -- name: finish
	-- upvalues: (copy) v_u_90
	local v154 = p153.a
	local v155 = p152.b
	if p153.special then
		for _, v156 in ipairs(p152.rows) do
			if v156.id ~= 13 or v156.u.side == v154.side then
				continue
			end
			v156.seen[v154] = v155.time + 4
		end
		if p153.maw then
			local v157
			if v154 then
				v157 = v154.hp > 0
			else
				v157 = v154
			end
			if v157 then
				local v158 = p153.target
				local v159 = p153.maw * 0.55
				local v160
				if v154 then
					v160 = v154.hp > 0
				else
					v160 = v154
				end
				if v160 then
					local v161
					if v158 then
						v161 = v158.hp > 0
					else
						v161 = v158
					end
					if v161 and v154.side ~= v158.side then
						v155:Damage(v154, v158, v159, true, nil, "gear")
					end
				end
				if p153.maw == 3 then
					local v162
					if v154 then
						v162 = v154.hp > 0
					else
						v162 = v154
					end
					if v162 then
						v155:Heal(v154, v154.maxHp * 0.06, v154, nil, nil, true)
					end
				end
			end
		end
	end
	local v163 = p152.slots[v154]
	if v163 and (p153.normal and p153.gearFirst) then
		local v164
		if v154 then
			v164 = v154.hp > 0
		else
			v164 = v154
		end
		if v164 then
			local v165 = p153.gearFirst
			if v163[3] then
				local v166 = v163[3]
				if not p153.gearBlocked then
					v166.extra = v166.extra + 1
				end
				if p153.gearBlocked or v166.extra >= 3 then
					if not p153.gearBlocked then
						v166.extra = 0
					end
					local v167 = v166.count + 1
					v166.count = math.min(3, v167)
				end
			end
			if v163[10] then
				local v168 = v163[10]
				v168.count = v168.count + 1
				if v168.count >= 4 then
					v168.count = 0
					v_u_90(p152, v168, v165)
				end
			end
			if v163[15] then
				local v169 = v163[15]
				local v170 = false
				for v171 in pairs(p153.touched) do
					if v171 == v165 then
						continue
					end
					v170 = true
				end
				if not v170 then
					v169.count = v169.count + 1
				end
				if v170 or v169.count >= 4 then
					local v172
					if (v169.cd or 0) > v155.time + 1e-7 then
						v172 = false
					else
						v169.cd = v155.time + 7
						v172 = true
					end
					if v172 then
						v169.count = 0
						local v173
						if v154 then
							v173 = v154.hp > 0
						else
							v173 = v154
						end
						if v173 and (not v154.status.haste or v154.status.haste.v <= 0.09) then
							v155:Status(v154, "haste", v154, 4, 0.09)
						end
					end
				end
			end
			if v163[20] then
				local v174 = v163[20]
				v174.count = v174.count + 1
				if v174.count >= 4 then
					v174.count = 0
					v174.mark = nil
					v174.untilAt = v155.time + 4
					for _, v175 in ipairs(v155.units) do
						local v176
						if v175 then
							v176 = v175.hp > 0
						else
							v176 = v175
						end
						if not v176 or (v175.side == v154.side or v174.mark and v175.atk <= v174.mark.atk) then
							continue
						end
						v174.mark = v175
					end
				end
			end
			return
		end
	end
end
function v_u_1.direct(p177, p178, p179, p180, p181, p182) -- name: direct
	-- upvalues: (copy) v_u_14
	local v183 = p177.slots[p178]
	if v183 and p178.side == p179.side then
		if p181 then
			local v184 = p177.b
			if v183[6] and p182 < p180 then
				local v185 = v183[6]
				local v186 = 0.08 * p178.maxHp
				local v187 = (v185.bank or 0) + p180 - p182
				v185.bank = math.min(v186, v187)
			end
			if p182 > 0 then
				if v183[9] and (p181 < 0.35 and p179.hp / p179.maxHp > 0.5) then
					local v188 = v183[9]
					local v189
					if (v188.cd or 0) > v184.time + 1e-7 then
						v189 = false
					else
						v188.cd = v184.time + 8
						v189 = true
					end
					if v189 then
						p177.guard[p179] = v184.time + 3
					end
				end
				local v190 = v183[14]
				if v190 then
					local v191 = p177.cast or (v184.ud1.current or p178.poseAt)
					if v191 ~= v190.cast then
						v190.cast = v191
						v190.patient = nil
					end
					if not v190.patient then
						v190.patient = p179
						return
					end
					if v190.patient ~= p179 then
						local v192
						if (v190.cd or 0) > v184.time + 1e-7 then
							v192 = false
						else
							v190.cd = v184.time + 8
							v192 = true
						end
						if v192 then
							local v193 = v_u_14(v184, p178.side)
							local v194 = v190.k
							local v195
							if v193 then
								v195 = v193.hp > 0
							else
								v195 = v193
							end
							if v195 then
								v184:Status(v193, "shield", p178, 4, 0.07, false, v194)
							end
							local v196
							if p178 then
								v196 = p178.hp > 0
							else
								v196 = p178
							end
							if v196 and not (p178.status.seal or p178.status.despair) then
								local v197 = p178.energy + 4
								p178.energy = math.min(100, v197)
							end
						end
					end
				end
			end
		elseif v183[9] and p179.hp / p179.maxHp < 0.35 then
			return p180 * 1.16
		else
			return p180
		end
	else
		return p180
	end
end
function v_u_1.thawTarget(p198, p199) -- name: thawTarget
	local v200 = 3 - p199.side
	for _, v201 in ipairs(p198.rows) do
		if v201.id ~= 8 or v201.u.side ~= v200 then
			continue
		end
		local v202 = v201.u
		if v202 then
			v202 = v202.hp > 0
		end
		if not v202 then
			continue
		end
		local v203 = p198.b
		local v204 = p198.thaw
		local v205
		if (v204[v200] or 0) > v203.time + 1e-7 then
			v205 = false
		else
			v204[v200] = v203.time + 6
			v205 = true
		end
		if not v205 then
			continue
		end
		local v206 = p198.b
		local v207 = v201.u
		local v208
		if v207 then
			v208 = v207.hp > 0
		else
			v208 = v207
		end
		if v208 then
			local v209
			if p199 then
				v209 = p199.hp > 0
			else
				v209 = p199
			end
			if v209 and v207.side ~= p199.side then
				v206:Damage(v207, p199, 0.6, true, nil, "gear")
				return
			end
		end
		return
	end
end
function v_u_1.tick(p210) -- name: tick
	-- upvalues: (copy) v_u_7, (copy) v_u_14, (copy) v_u_18
	local v211 = p210.b
	if v211.time + 1e-7 < p210.nextTick then
		return
	end
	p210.nextTick = v211.time + 0.05
	for _, v212 in ipairs(v211.units) do
		local v213 = p210.wards[v212]
		if v213 and v211.time + 1e-7 >= v213.due then
			p210.wards[v212] = nil
			if not v213.move then
				local v214 = v213.owner
				local v215
				if v212 then
					v215 = v212.hp > 0
				else
					v215 = v212
				end
				if v215 then
					v211:Heal(v212, v212.maxHp * 0.04, v214, nil, nil, true)
				end
			end
		end
		local v216 = p210.treatment[v212]
		if v216 and v211.time + 1e-7 >= v216.nextAt then
			v216.left = v216.left - 1
			v216.nextAt = v216.nextAt + 1
			if v216.left == 0 then
				p210.treatment[v212] = nil
			end
			local v217 = v216.owner
			local v218
			if v212 then
				v218 = v212.hp > 0
			else
				v218 = v212
			end
			if v218 then
				v211:Heal(v212, v212.maxHp * 0.03, v217, nil, nil, true)
			end
		end
		local v219 = p210.venom[v212]
		if not v219 or v211.time + 1e-7 < v219.nextAt then
			continue
		end
		local v220 = v219.s.u
		v219.nextAt = v219.nextAt + 1
		v219.left = v219.left - 1
		local v221
		if v212 then
			v221 = v212.hp > 0
		else
			v221 = v212
		end
		if v221 then
			v211:Damage(v220, v212, 0, false, v220.atk * 0.12, "poison")
		end
		if v219.left > 0 then
			continue
		end
		p210.venom[v212] = nil
	end
	for _, v222 in ipairs(p210.rows) do
		local v223 = v222.u
		local v224
		if v223 then
			v224 = v223.hp > 0
		else
			v224 = v223
		end
		if not v224 then
			continue
		end
		if v222.id == 6 then
			if v222.second and v211.time >= v222.second then
				v222.second = nil
				for _, v225 in ipairs((v_u_7(v211, v223.side))) do
					if v225.hp / v225.maxHp >= 0.6 then
						continue
					end
					local v226
					if v225 then
						v226 = v225.hp > 0
					else
						v226 = v225
					end
					if not v226 then
						continue
					end
					v211:Heal(v225, v225.maxHp * 0.08, v223, nil, nil, true)
				end
			end
			if (v222.bank or 0) <= 0 or v211.time < (v222.cd or 0) then
				continue
			end
			local v227 = v_u_14(v211, v223.side, v223)
			if not v227 or v227.hp / v227.maxHp >= 0.45 then
				continue
			end
			local v228 = v222.bank
			v222.bank = 0
			v222.cd = v211.time + 8
			v211:Heal(v227, v228, v223, nil, nil, true)
		elseif v222.id == 7 then
			for _, v229 in ipairs(v211.units) do
				if v229.side == v223.side then
					continue
				end
				local v230
				if v229 then
					v230 = v229.hp > 0
				else
					v230 = v229
				end
				if not v230 then
					continue
				end
				if v229.status.might then
					v222.buff[v229] = true
				else
					if not v222.buff[v229] then
						continue
					end
					v222.buff[v229] = nil
					local v231
					if (v222.cd or 0) > v211.time + 1e-7 then
						v231 = false
					else
						v222.cd = v211.time + 8
						v231 = true
					end
					if not v231 then
						continue
					end
					local v232
					if v223 then
						v232 = v223.hp > 0
					else
						v232 = v223
					end
					if not v232 or (v223.status.seal or v223.status.despair) then
						continue
					end
					local v233 = v223.energy + 6
					v223.energy = math.min(100, v233)
				end
			end
		else
			if v222.id ~= 11 then
				continue
			end
			if v222.layer then
				if v222.layer.amount <= 0 then
					v222.layer = nil
				else
					local v234 = v222.patient
					if v234 then
						v234 = v234.hp > 0
					end
					if v234 then
						if v211.time + 1e-7 >= v222.layer.expires then
							v222.layer = nil
							local v235 = v222.patient
							local v236
							if v235 then
								v236 = v235.hp > 0
							else
								v236 = v235
							end
							if v236 then
								v211:Heal(v235, v235.maxHp * 0.05, v223, nil, nil, true)
							end
						elseif not v_u_18(v222.patient, v222.k) then
							v222.layer = nil
						end
					else
						v222.layer = nil
					end
				end
			end
			if v211.time < (v222.cd or v222.since + 4) then
				continue
			end
			local v237 = nil
			for _, v238 in ipairs(v211.units) do
				if v238.side ~= v223.side or v238.summoned then
					continue
				end
				local v239
				if v238 then
					v239 = v238.hp > 0
				else
					v239 = v238
				end
				if not v239 or v238.hp >= v238.maxHp or (v211.time - (p210.lastLoss[v238] or v222.since) < 4 or v237 and v238.hp / v238.maxHp >= v237.hp / v237.maxHp) then
					continue
				end
				v237 = v238
			end
			if not v237 then
				break
			end
			local v240 = v222.k
			local v241
			if v237 then
				v241 = v237.hp > 0
			else
				v241 = v237
			end
			if v241 then
				v211:Status(v237, "shield", v223, 4, 0.05, false, v240)
			end
			v222.patient = v237
			v222.layer = v_u_18(v237, v222.k)
			v222.cd = v211.time + 9
		end
	end
end
local function v_u_247(p242, p243, p244) -- name: toxin
	if p243.status.poison then
		if p244 then
			p243.status.poison = nil
		end
		return true
	end
	if p242.venom[p243] then
		if p244 then
			p242.venom[p243] = nil
		end
		return true
	end
	local v245 = p242.b.ud1:get(3 - p243.side, 10)
	local v246
	if v245 then
		v246 = v245.poison[p243]
	else
		v246 = v245
	end
	if not v246 or #v246.layers <= 0 then
		return false
	end
	if p244 then
		table.remove(v246.layers)
		if #v246.layers == 0 then
			v245.poison[p243] = nil
		end
	end
	return true
end
function v_u_1.activate(p248, p249, p250, p251) -- name: activate
	-- upvalues: (copy) v_u_7, (copy) v_u_83, (copy) v_u_14, (copy) v_u_247
	local v252 = p248.b
	local v253
	if p251 then
		v253 = p251.hp > 0
	else
		v253 = p251
	end
	if not v253 or p251.side == p249.side then
		p251 = v252:Living(3 - p249.side)[1]
	end
	local v254 = v_u_7(v252, p249.side)
	if p250 == 2 then
		for _, v255 in ipairs(v254) do
			p248.wards[v255] = {
				["owner"] = p249,
				["due"] = v252.time + 5,
				["left"] = 0.14 * v255.maxHp
			}
		end
		return
	end
	if p250 == 3 and p251 then
		local v256 = p251.shield > 0
		if v256 then
			v252:BreakComboShield(p251, 1.8 * p249.atk)
		end
		local v257
		if p249 then
			v257 = p249.hp > 0
		else
			v257 = p249
		end
		if v257 then
			local v258
			if p251 then
				v258 = p251.hp > 0
			else
				v258 = p251
			end
			if v258 and p249.side ~= p251.side then
				v252:Damage(p249, p251, 3.9, true, nil, "gear")
			end
		end
		if not v256 then
			local v259 = v_u_83(v252, p251)
			local v260
			if p249 then
				v260 = p249.hp > 0
			else
				v260 = p249
			end
			if v260 then
				local v261
				if v259 then
					v261 = v259.hp > 0
				else
					v261 = v259
				end
				if v261 and p249.side ~= v259.side then
					v252:Damage(p249, v259, 1.5, true, nil, "gear")
					return
				end
			end
		end
		return
	else
		if p250 == 4 and p251 then
			local v262 = {}
			for _, v263 in ipairs(v252:Living(p251.side)) do
				if v263.slot <= p251.slot then
					continue
				end
				table.insert(v262, v263)
			end
			table.sort(v262, function(p264, p265)
				return p264.slot < p265.slot
			end)
			local v266 = #v262 > 0 and 2.8 or 3.4
			local v267
			if p249 then
				v267 = p249.hp > 0
			else
				v267 = p249
			end
			if v267 then
				local v268
				if p251 then
					v268 = p251.hp > 0
				else
					v268 = p251
				end
				if v268 and p249.side ~= p251.side then
					v252:Damage(p249, p251, v266, true, nil, "gear")
				end
			end
			local v269 = #v262
			for v270 = 1, math.min(2, v269) do
				local v271 = v262[v270]
				local v272
				if p249 then
					v272 = p249.hp > 0
				else
					v272 = p249
				end
				if not v272 then
					continue
				end
				local v273
				if v271 then
					v273 = v271.hp > 0
				else
					v273 = v271
				end
				if not v273 or p249.side == v271.side then
					continue
				end
				v252:Damage(p249, v271, 1.45, true, nil, "gear")
			end
			return
		end
		if p250 == 5 then
			table.sort(v254, function(p274, p275)
				if p274.energy == p275.energy then
					return p274.slot < p275.slot
				else
					return p274.energy < p275.energy
				end
			end)
			for v276, v277 in ipairs(v254) do
				if v276 <= 2 then
					local v278
					if v277 then
						v278 = v277.hp > 0
					else
						v278 = v277
					end
					if not v278 or (v277.status.seal or v277.status.despair) then
						continue
					end
					local v279 = v277.energy + 12
					v277.energy = math.min(100, v279)
				else
					p248.prism[v277] = v252.time + 8
				end
			end
			return
		end
		if p250 == 6 then
			for _, v280 in ipairs(v254) do
				local v281
				if v280 then
					v281 = v280.hp > 0
				else
					v281 = v280
				end
				if not v281 then
					continue
				end
				v252:Heal(v280, v280.maxHp * 0.06, p249, nil, nil, true)
			end
			p248.slots[p249][6].second = v252.time + 3
			return
		end
		if p250 == 7 and p251 then
			local v282
			if p249 then
				v282 = p249.hp > 0
			else
				v282 = p249
			end
			if v282 then
				local v283
				if p251 then
					v283 = p251.hp > 0
				else
					v283 = p251
				end
				if v283 and p249.side ~= p251.side then
					v252:Damage(p249, p251, 3.2, true, nil, "gear")
				end
			end
			local v284
			if p251 then
				v284 = p251.hp > 0
			else
				v284 = p251
			end
			if v284 then
				local v285 = p251.status.might
				local v286 = v285 and not v285.locked and not (v285.phase or v285.passive)
				if v286 then
					v286 = v285.removable ~= false
				end
				if v286 then
					p248.slots[p249][7].buff[p251] = true
					p251.status.might = nil
					return
				end
			end
			local v287
			if p251 then
				v287 = p251.hp > 0
			else
				v287 = p251
			end
			if v287 and (not p251.status.weaken or p251.status.weaken.v <= 0.1) then
				v252:Status(p251, "weaken", p249, 4, 0.1)
				return
			end
			return
		elseif p250 == 8 or p250 == 10 then
			for v288, v289 in ipairs(v252:Living(3 - p249.side)) do
				if v288 > 4 then
					return
				end
				if p250 == 8 then
					local v290 = v289.immune
					if v290 then
						v290 = v289.immune.slow
					end
					if v290 then
						local v291
						if p249 then
							v291 = p249.hp > 0
						else
							v291 = p249
						end
						if not v291 then
							continue
						end
						local v292
						if v289 then
							v292 = v289.hp > 0
						else
							v292 = v289
						end
						if not v292 or p249.side == v289.side then
							continue
						end
						v252:Damage(p249, v289, 2.25, true, nil, "gear")
					else
						local v293
						if p249 then
							v293 = p249.hp > 0
						else
							v293 = p249
						end
						if v293 then
							local v294
							if v289 then
								v294 = v289.hp > 0
							else
								v294 = v289
							end
							if v294 and p249.side ~= v289.side then
								v252:Damage(p249, v289, 1.65, true, nil, "gear")
							end
						end
						local v295
						if v289 then
							v295 = v289.hp > 0
						else
							v295 = v289
						end
						if not v295 or v289.status.slow and v289.status.slow.v > 0.2 then
							continue
						end
						v252:Status(v289, "slow", p249, 4, 0.2)
					end
				else
					local v296
					if v289.status.poison or p248.venom[v289] then
						v296 = true
					else
						local v297 = p248.b.ud1:get(3 - v289.side, 10)
						if v297 then
							v297 = v297.poison[v289]
						end
						v296 = v297 and #v297.layers > 0 and true or false
					end
					local v298 = v296 and 2.35 or 1.75
					local v299
					if p249 then
						v299 = p249.hp > 0
					else
						v299 = p249
					end
					if not v299 then
						continue
					end
					local v300
					if v289 then
						v300 = v289.hp > 0
					else
						v300 = v289
					end
					if not v300 or p249.side == v289.side then
						continue
					end
					v252:Damage(p249, v289, v298, true, nil, "gear")
				end
			end
		elseif p250 == 9 then
			local v301 = v_u_14(v252, p249.side)
			if v301 then
				local v302 = v_u_247(p248, v301, true) or v301.status.burn
				v301.status.burn = nil
				local v303
				if v301 then
					v303 = v301.hp > 0
				else
					v303 = v301
				end
				if v303 then
					v252:Heal(v301, v301.maxHp * 0.18, p249, nil, nil, true)
				end
				if not v302 then
					local v304
					if v301 then
						v304 = v301.hp > 0
					else
						v304 = v301
					end
					if v304 then
						v252:Status(v301, "shield", p249, 4, 0.06, false, "ud1Ward")
						return
					end
				end
			end
		elseif p250 == 11 then
			for _, v305 in ipairs(v254) do
				v305.status.slow = nil
				p248.treatment[v305] = {
					["owner"] = nil,
					["nextAt"] = nil,
					["left"] = 4,
					["owner"] = p249,
					["nextAt"] = v252.time + 1
				}
			end
		end
	end
end
return v_u_1
-- Path : ReplicatedStorage.ManhwaPixel.UD1TrialPet
local v_u_1 = {}
local v_u_2 = {
	{
		"Que\'er",
		"Violet Arc",
		{
			["atk"] = { 4, 6 },
			["spd"] = { 3, 5 },
			["crit"] = { 2, 4 },
			["sp"] = { 4, 6 }
		}
	},
	{
		"Tidejaw Pup",
		"Crack the Shell",
		{
			["hp"] = { 5, 8 },
			["atk"] = { 4, 6 },
			["en"] = { 3, 5 },
			["dr"] = { 1.5, 2.5 }
		}
	},
	{
		"Blood Infant",
		"Crimson Return",
		{
			["atk"] = { 4, 7 },
			["ls"] = { 1, 2 },
			["en"] = { 2, 4 }
		}
	},
	{
		"Prism Fawn",
		"Split Spectrum",
		{
			["hp"] = { 5, 8 },
			["en"] = { 4, 6 },
			["spd"] = { 2, 3 }
		}
	},
	{
		"Lantern Cub",
		"Quiet Shelter",
		{
			["hp"] = { 5, 8 },
			["dr"] = { 1.5, 2.5 }
		}
	},
	{
		"Glacier Finch",
		"Snow Screen",
		{
			["sp"] = { 5, 8 },
			["crit"] = { 2, 3 }
		}
	},
	{
		"Signal Beetle",
		"Find the Threat",
		{
			["spd"] = { 2, 4 },
			["atk"] = { 2, 3 }
		}
	}
}
v_u_1.specs = v_u_2
function v_u_1.stats(p3, p4, p5, p6) -- name: stats
	-- upvalues: (copy) v_u_2
	local v7 = {}
	for v8, v9 in pairs(v_u_2[p3][3]) do
		v7[v8] = (v9[1] + (v9[2] - v9[1]) * math.clamp(p6 or 0.5, 0, 1)) * (math.clamp(p4 or 0, 0, 5) * 0.1 + 1) * (p5 and 1.1 or 1) * 0.01
	end
	return v7
end
function v_u_1.bind(p10, p11, p12, p13, p14) -- name: bind
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v15 = game:GetService("RunService"):IsStudio() and (v_u_2[p11] and not p10.pet)
	if v15 then
		v15 = not p10.spirit
	end
	assert(v15)
	local v16 = v_u_1.stats(p11, p12, p13, p14)
	for _, v17 in ipairs(p10:Living(1)) do
		for v18, v19 in pairs(v16) do
			if v18 == "hp" then
				local v20 = v17.maxHp * (1 + v19)
				v17.maxHp = math.round(v20)
				v17.hp = v17.maxHp
			elseif v18 == "atk" then
				local v21 = v17.atk * (1 + v19)
				v17.atk = math.round(v21)
			elseif v18 == "spd" then
				v17.interval = v17.interval / (1 + v19)
			else
				v17[v18] = (v17[v18] or 0) + v19
			end
		end
	end
	p10.petSource = {
		["id"] = "PET",
		["side"] = 1,
		["name"] = nil,
		["element"] = "light",
		["hp"] = 1,
		["maxHp"] = 1,
		["status"] = nil,
		["energy"] = 0,
		["gear"] = nil,
		["dealt"] = 0,
		["healed"] = 0,
		["taken"] = 0,
		["peak"] = 0,
		["atk"] = 0,
		["name"] = v_u_2[p11][1],
		["status"] = {},
		["gear"] = {}
	}
	p10.spirit = {
		["i"] = nil,
		["nextAt"] = 8,
		["casts"] = 0,
		["wards"] = nil,
		["marks"] = nil,
		["prism"] = nil,
		["i"] = p11,
		["wards"] = {},
		["marks"] = {},
		["prism"] = {}
	}
end
local function v_u_24(p22, p23) -- name: low
	if p22.hp / p22.maxHp == p23.hp / p23.maxHp then
		return p22.slot < p23.slot
	else
		return p22.hp / p22.maxHp < p23.hp / p23.maxHp
	end
end
local function v_u_32(p25, p26, p27, p28) -- name: cue
	local v29 = p25.fxQueue
	if v29 then
		v29[#v29 + 1] = {
			"spirit",
			p28 or p25.petSource,
			p26,
			p27,
			p25.time
		}
	elseif p25.petCues then
		local v30 = p25.petCues
		local v31 = { p27, p26.id, p28 and p28.id or "PET" }
		table.insert(v30, v31)
	end
end
function v_u_1.cast(p33, p34) -- name: cast
	-- upvalues: (copy) v_u_24, (copy) v_u_2, (copy) v_u_32
	local v35 = p34 or 1
	local v36 = v35 == 1 and p33.spirit or p33.rivalSpirit
	local v37 = v36.i
	local v38 = v35 == 1 and p33.petSource or p33.rivalPetSource
	local v39 = p33:Living(3 - v35)
	local v40 = {}
	for _, v41 in ipairs(p33:Living(v35)) do
		if v41.summoned then
			continue
		end
		table.insert(v40, v41)
	end
	if #v40 == 0 or #v39 == 0 then
		return
	end
	v38.atk = v40[1].atk
	table.sort(v40, v_u_24)
	v36.casts = v36.casts + 1
	v36.nextAt = p33.time + 15
	v36.shown = p33.time + 1.6
	if v35 == 1 and not p33.fxQueue then
		p33.petCues = {}
	end
	p33:Event("pet_cast", v38, v39[1], v37, {
		["name"] = v_u_2[v37][2],
		["pixels"] = p33.petCues
	})
	if v37 == 1 then
		local v42 = #v39
		for v43 = 1, math.min(4, v42) do
			local v44 = v39[v43]
			v_u_32(p33, v44, "arc", v39[v43 - 1])
			local v45 = #v39 == 1 and 2.55 or (v43 == 1 and 1.6 or 0.9)
			if v44 and v44.hp > 0 then
				local _ = p33:Damage(v38, v44, 0, true, v38.atk * v45, "ud1pet") or 0
			end
			if v43 <= 1 then
				continue
			end
			p33:Status(v44, "slow", v38, 3, 0.15)
		end
		p33.petCues = nil
		return
	elseif v37 == 2 then
		local v46 = v39[1]
		for _, v47 in ipairs(v39) do
			if v47.shield <= v46.shield and (v46.shield ~= 0 or not v47.boss) then
				continue
			end
			v46 = v47
		end
		v_u_32(p33, v46, v46.shield > 0 and "crack" or "fang")
		if v46.shield > 0 then
			local v48 = v38.atk * 3
			p33:BreakComboShield(v46, (math.floor(v48)))
			if v46.shield <= 0 then
				for _, v49 in ipairs(v40) do
					v_u_32(p33, v49, "surge", v46)
					p33:Status(v49, "shield", v38, 4, 0.08, false, "tidejaw")
				end
			end
		else
			if v46 and v46.hp > 0 then
				local _ = p33:Damage(v38, v46, 0, true, v38.atk * 1.8, "ud1pet") or 0
			end
			p33:Status(v46, "weaken", v38, 4, 0.08)
		end
		p33.petCues = nil
		return
	elseif v37 == 3 then
		local v50 = v39[1]
		for _, v51 in ipairs(v39) do
			if v51.hp <= v50.hp then
				continue
			end
			v50 = v51
		end
		v_u_32(p33, v50, "siphon")
		local v52 = v50 and v50.hp > 0 and (p33:Damage(v38, v50, 0, true, v38.atk * 1.65, "ud1pet") or 0) or 0
		v_u_32(p33, v40[1], v52 > 0 and "return" or "restore", v50)
		if v52 > 0 then
			local v53 = v40[1]
			local v54 = v52 * 0.35
			local v55 = v40[1].maxHp * 0.1
			p33:Heal(v53, math.min(v54, v55), v38, nil, nil, true)
		else
			local v56 = v40[1]
			if v56.hp > 0 and not (v56.status.despair or v56.status.seal) then
				local v57 = v56.energy + 6
				v56.energy = math.min(100, v57)
			end
		end
		p33.petCues = nil
		return
	elseif v37 == 4 then
		local v58 = v40[1]
		for _, v59 in ipairs(v40) do
			if v59.energy >= v58.energy and (v59.energy ~= v58.energy or v59.slot >= v58.slot) then
				continue
			end
			v58 = v59
		end
		local v60 = v58.energy >= 100
		for _, v61 in ipairs(v40) do
			v_u_32(p33, v61, v60 and "prism" or (v61 == v58 and "energy" or "haste"))
			if v60 then
				v36.prism[v61] = p33.time + 6
			elseif v61 == v58 then
				if v58.hp <= 0 or (v58.status.despair or v58.status.seal) then
					continue
				end
				local v62 = v58.energy + 14
				v58.energy = math.min(100, v62)
			else
				p33:Status(v61, "haste", v38, 5, 0.1)
			end
		end
		p33.petCues = nil
		return
	elseif v37 == 5 then
		local v63 = #v40
		for v64 = 1, math.min(2, v63) do
			local v65 = v40[v64]
			local v66 = "lantern" .. v36.casts
			p33:Status(v65, "shield", v38, 5, 0.08, false, v66)
			v_u_32(p33, v65, "shelter")
			for _, v67 in ipairs(v65.shieldLayers or {}) do
				if v67.tag ~= v66 then
					continue
				end
				v36.wards[v65] = { v66, p33.time + 5 }
			end
		end
		p33.petCues = nil
		return
	elseif v37 == 6 then
		local v68 = #v39
		for v69 = 1, math.min(4, v68) do
			local v70 = v39[v69]
			local v71
			if v70.status.slow then
				v_u_32(p33, v70, "ice")
				if not v70 or v70.hp <= 0 then
					continue
				end
				v71 = p33:Damage(v38, v70, 0, true, v38.atk * 1, "ud1pet") or 0
			else
				p33:Status(v70, "slow", v38, 4, 0.18)
				if v70.status.slow then
					v_u_32(p33, v70, "snow")
				else
					v_u_32(p33, v70, "ice")
					if not v70 or v70.hp <= 0 then
						continue
					end
					v71 = p33:Damage(v38, v70, 0, true, v38.atk * 1, "ud1pet") or 0
				end
			end
		end
		p33.petCues = nil
	else
		local v72 = v39[1]
		for _, v73 in ipairs(v39) do
			if v73.atk <= v72.atk then
				continue
			end
			v72 = v73
		end
		v_u_32(p33, v72, "scan")
		v36.target = v72
		v36.untilAt = p33.time + 5
		v36.marks = {}
		p33.petCues = nil
	end
end
function v_u_1.contact(p74, p75, p76, p77, p78, p79, p80, p81, p82) -- name: contact
	-- upvalues: (copy) v_u_32
	local v83 = p82 or 1
	local v84 = v83 == 1 and p74.spirit or p74.rivalSpirit
	if v84.i == 7 and (p76 == v84.target and (p75.side == v83 and (p75.loadout and (not p75.summoned and (not v84.marks[p75] and (not p79 and (not p80 and (not p81 and (p74.time < v84.untilAt and p77 + p78 > 0))))))))) then
		v84.marks[p75] = true
		if p76.hp > 0 then
			v_u_32(p74, p76, "proc", p75)
			p74:Damage(p75, p76, 0, true, p75.atk * 0.25, "ud1pet")
			return
		end
	elseif v84.i == 5 and (v84.wards[p76] and p78 > 0) then
		local v85 = v84.wards[p76]
		for _, v86 in ipairs(p76.shieldLayers or {}) do
			if v86.tag ~= v85[1] or v86.amount <= 0 then
				continue
			end
			return
		end
		v84.wards[p76] = nil
		if p76.hp > 0 and p74.time < v85[2] then
			v_u_32(p74, p76, "mend", p76)
			p74:Heal(p76, 0.04 * p76.maxHp, v83 == 1 and p74.petSource or p74.rivalPetSource, nil, nil, true)
		end
	end
end
return v_u_1
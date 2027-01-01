-- Path : ReplicatedStorage.ManhwaPixel.UD1TrialStore
local v_u_1 = {
	["prices"] = {
		[2] = 12,
		[3] = 36,
		[4] = 90,
		[5] = 270
	},
	["hatchBatch"] = 20,
	["weights"] = {
		1,
		1,
		6,
		6,
		18,
		18,
		50
	},
	["petKeys"] = {
		"rift_queer",
		"rift_tidejaw",
		"rift_blood",
		"rift_prism",
		"rift_lantern",
		"rift_glacier",
		"rift_beetle"
	}
}
local v_u_2 = {
	5,
	5,
	4,
	4,
	3,
	3,
	2
}
local v_u_3 = {
	"ud1_zhuo",
	"ud1_greed",
	"ud1_zhuo",
	"ud1_jade",
	"ud1_oscar",
	"ud1_frost",
	"ud1_gilyoung"
}
local v_u_4 = {
	"atk",
	"hp",
	"atk",
	"hp",
	"hp",
	"sp",
	"spd"
}
local v_u_5 = {
	"Chain lightning hits up to 4 enemies and slows secondary targets.",
	"Break a shield for a team barrier, or weaken an unshielded enemy.",
	"Drain the healthiest enemy to heal the ally with the lowest HP ratio.",
	"Restore energy and haste. A fully charged team gains special damage.",
	"Shield the two weakest allies. A broken barrier restores HP.",
	"Slow enemies or strike those who resist the chill.",
	"Mark the top attacker. Each ally can trigger one bonus hit."
}
function v_u_1.install(p6) -- name: install
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3
	local v7 = require(script.Parent.UD1TrialPet)
	for v8, v9 in ipairs(v_u_1.petKeys) do
		local v10 = v7.specs[v8]
		local v11 = v_u_4[v8]
		local v12 = v10[3][v11]
		local v13 = {}
		for _, v14 in ipairs({
			"hp",
			"atk",
			"spd",
			"crit",
			"sp",
			"en",
			"dr",
			"ls"
		}) do
			local v15 = v10[3][v14]
			if not v15 then
				continue
			end
			local v16 = v14:upper() .. " +" .. v15[1] .. "-" .. v15[2] .. "%"
			table.insert(v13, v16)
		end
		p6.PetById[v9] = {
			["id"] = nil,
			["rift"] = nil,
			["name"] = nil,
			["abilityName"] = nil,
			["description"] = nil,
			["ability"] = "rift",
			["r"] = nil,
			["weight"] = nil,
			["stat"] = nil,
			["lo"] = nil,
			["hi"] = nil,
			["designHunter"] = nil,
			["designNote"] = nil,
			["id"] = v9,
			["rift"] = v8,
			["name"] = v10[1],
			["abilityName"] = v10[2],
			["description"] = v_u_5[v8],
			["r"] = v_u_2[v8],
			["weight"] = v_u_1.weights[v8],
			["stat"] = v11,
			["lo"] = v12[1] * 0.01,
			["hi"] = v12[2] * 0.01,
			["designHunter"] = v_u_3[v8],
			["designNote"] = table.concat(v13, "  /  ")
		}
	end
end
function v_u_1.new() -- name: new
	return {
		["gearOrigins"] = true,
		["tokens"] = 0,
		["eggs"] = 0,
		["epoch"] = 0,
		["clears"] = nil,
		["victories"] = nil,
		["tickets"] = nil,
		["seen"] = nil,
		["hatched"] = 0,
		["choices"] = 0,
		["hard"] = false,
		["daily"] = 0,
		["egg"] = false,
		["titles"] = nil,
		["clears"] = { false, false, false },
		["victories"] = { 0, 0, 0 },
		["tickets"] = {
			0,
			0,
			0,
			0
		},
		["seen"] = { false, false, false },
		["titles"] = {}
	}
end
function v_u_1.restoreOrigins(p17, p18) -- name: restoreOrigins
	-- upvalues: (copy) v_u_1
	local v19 = p18.rift
	if p17.UD1Gear and (v19 and not v19.gearOrigins) then
		local v20 = v19.victories or {}
		local v21 = v19.clears or {}
		local v22 = v20[1]
		local v23 = tonumber(v22) or 0
		local v24 = v20[2]
		local v25 = tonumber(v24) or 0
		local v26 = v20[3]
		local v27 = tonumber(v26) or 0
		local v28 = v19.hatched
		local v29 = tonumber(v28) or 0
		local v30 = v29 / 40
		local v31 = math.floor(v30)
		local v32 = v19.choices
		local v33 = v31 - (tonumber(v32) or 0)
		local v34 = math.max(0, v33)
		local v35 = v19.epoch
		local v36 = (tonumber(v35) or 0) - v23 - v25 - v27 - v29 - v34
		local v37 = v23 * 6 + v25 * 9 + v27 * 12
		local v38 = v19.tokens
		local v39 = v37 - (tonumber(v38) or 0)
		local v40 = v19.tickets or {}
		local v41 = {}
		local v42 = v21[1]
		if v42 then
			v42 = v40[2] == 0
		end
		v41[2] = v42
		local v43 = v21[2]
		if v43 then
			v43 = v40[4] == 0
		end
		v41[4] = v43
		local v44 = not p18.ud1GearClaimed
		if v44 then
			if p18.ud1QA == 1 then
				v44 = false
			else
				v44 = v23 + v25 + v27 > 0
			end
		end
		local v45 = {}
		for _, v46 in ipairs({ p18.gear or {}, p18.gearStorage or {} }) do
			for _, v47 in pairs(v46) do
				local v48 = p17.GearById[v47.def]
				if not v48 or (not v48.ud1Gear or v47.riftOrigin ~= nil) then
					continue
				end
				local v49
				if v48.r < 4 then
					v49 = v21[1]
				else
					v49 = v21[2] or v21[3]
				end
				if not v49 then
					v44 = false
				end
				if v41[v48.r] then
					v41[v48.r] = false
				else
					v39 = v39 - v_u_1.prices[v48.r]
				end
				table.insert(v45, v47)
			end
		end
		local v50 = v44 and (#v45 <= v36 and v39 >= 0) and "play" or "unknown"
		for _, v51 in ipairs(v45) do
			v51.riftOrigin = v50
		end
		v19.gearOrigins = true
	end
end
function v_u_1.state(p52, p53) -- name: state
	-- upvalues: (copy) v_u_1
	local v54 = p52.rift or v_u_1.new()
	p52.rift = v54
	if v54.day ~= p53 then
		v54.day = p53
		v54.daily = 0
		v54.egg = false
	end
	return v54
end
function v_u_1.access(p55, p56) -- name: access
	local v57
	if p56 == 3 or p56 == 1 and p55.hard == true then
		v57 = true
	elseif p56 == 2 then
		v57 = p55.clears[1] == true
	else
		v57 = false
	end
	return v57
end
function v_u_1.credit(p58, p59, p60, p61, p62, p63) -- name: credit
	-- upvalues: (copy) v_u_1
	if not p63 or (not p59 or (p58.lastRun == p59 or not v_u_1.access(p58, p60))) then
		return false
	end
	if p60 == 3 and (p62 ~= 1 and (p62 ~= 2 and p62 ~= 3)) then
		return false
	end
	if p61 ~= p58.day then
		p58.day = p61
		p58.daily = 0
		p58.egg = false
	end
	p58.lastRun = p59
	p58.epoch = p58.epoch + 1
	if p60 == 3 then
		if p58.daily < 3 then
			p58.daily = p58.daily + 1
			p58.tokens = p58.tokens + 12
		end
		p58.seen[p62] = true
		if p58.seen[1] and (p58.seen[2] and p58.seen[3]) then
			p58.titles.orbits = true
		end
	else
		p58.tokens = p58.tokens + (p60 == 1 and 6 or 9)
		if not p58.egg then
			p58.eggs = p58.eggs + 1
			p58.egg = true
		end
	end
	if not p58.clears[p60] then
		if p60 < 3 then
			p58.tickets[p60 == 1 and 2 or 4] = 1
		end
		p58.titles[({ "spore", "crypt", "eclipse" })[p60]] = true
	end
	p58.clears[p60] = true
	local v64 = p58.victories
	v64[p60] = v64[p60] + 1
	return true
end
function v_u_1.price(p65, p66, p67) -- name: price
	-- upvalues: (copy) v_u_1
	if type(p66) == "number" and (p66 >= 1 and (p66 <= 21 and p66 % 1 == 0)) then
		if p66 == 1 then
			return p65.clears[1] and 18 or nil
		else
			local v68 = p67.GearById[p67.UD1Gear[p66 - 1]].r
			local v69 = v68 < 4 and p65.clears[1]
			if not v69 then
				if v68 >= 4 then
					v69 = p65.clears[2] or p65.clears[3]
				else
					v69 = false
				end
			end
			if v69 then
				if (p65.tickets[v68] or 0) > 0 then
					return 0, v68
				else
					return v_u_1.prices[v68]
				end
			else
				return nil
			end
		end
	else
		return nil
	end
end
function v_u_1.apply(p70, p71, p72, p73, p74, p75, p76, p77) -- name: apply
	-- upvalues: (copy) v_u_1
	local v78 = p72.rift
	local v79 = p70.UD1Studio
	if v79 then
		if v78 then
			v79 = p74.epoch == v78.epoch
		else
			v79 = v78
		end
	end
	p77(v79, "REFRESH RIFT SHOP")
	local v80 = p74.index
	if p73 == "RiftBuy" then
		local v81, v82 = v_u_1.price(v78, v80, p70)
		local v83
		if v81 then
			v83 = p74.price == v81
		else
			v83 = v81
		end
		p77(v83, "CHECK RIFT UNLOCK AND PRICE")
		p77(v81 <= v78.tokens, "NOT ENOUGH RIFT TOKENS")
		local v84
		if v80 == 1 then
			v78.eggs = v78.eggs + 1
			v84 = {
				["message"] = "RIFT EGG +1"
			}
		else
			local v85, _, _, v86 = p71.AddGear(p72, p70.UD1Gear[v80 - 1], p75, {
				["keep"] = true
			})
			p77(v85, "GEAR STORAGE FULL")
			v85.riftOrigin = "play"
			v85.locked = true
			v84 = {
				["uid"] = v85.uid,
				["stored"] = v86 == true,
				["message"] = p70.GearById[v85.def].name .. (v86 and " / STORAGE" or " / GEAR")
			}
		end
		v78.tokens = v78.tokens - v81
		v78.epoch = v78.epoch + 1
		if v82 then
			local v87 = v78.tickets
			v87[v82] = v87[v82] - 1
		end
		return v84
	end
	p77(p73 == "RiftHatch" and true or p73 == "RiftPick", "INVALID ACTION")
	local v88 = p73 == "RiftPick"
	local v89 = p74.count == nil and 1 or p74.count
	local v90 = v89 ~= 1 and not v88
	if v90 then
		v90 = v89 == v_u_1.hatchBatch
	end
	p77(v90, "INVALID HATCH COUNT")
	local v91 = 0
	for _ in pairs(p72.pets) do
		v91 = v91 + 1
	end
	p77(v91 + v89 <= p70.PetCapacity(p72), "PET STORAGE FULL")
	if v88 then
		local v92
		if v78.choices > 0 then
			v92 = v80 == 1 and true or v80 == 2
		else
			v92 = false
		end
		p77(v92, "CHOOSE A SECRET PET AFTER 40 HATCHES")
		v78.choices = v78.choices - 1
	else
		p77(v89 <= v78.eggs, "NO RIFT EGGS")
		local v93 = v78.hatched / 40
		local v94 = math.floor(v93)
		v78.eggs = v78.eggs - v89
		v78.hatched = v78.hatched + v89
		local v95 = v78.choices
		local v96 = v78.hatched / 40
		v78.choices = v95 + (math.floor(v96) - v94)
	end
	local v97 = table.create(v89)
	for v98 = 1, v89 do
		if not v88 then
			local v99 = p75:NextInteger(1, 100)
			for v100, v101 in ipairs(v_u_1.weights) do
				v99 = v99 - v101
				if v99 > 0 then
					continue
				end
				v80 = v100
			end
		end
		local v102 = p70.PetById[v_u_1.petKeys[v80]]
		local v103 = p75:NextNumber()
		local v104 = {
			["uid"] = nil,
			["def"] = nil,
			["value"] = nil,
			["q"] = nil,
			["stars"] = 0,
			["shiny"] = nil,
			["locked"] = nil,
			["uid"] = p76(p72, "p"),
			["def"] = v102.id,
			["value"] = v102.lo + (v102.hi - v102.lo) * v103,
			["q"] = v103,
			["shiny"] = p75:NextNumber() < p70.PetShinyChance,
			["locked"] = p72.settings.petAutoLock ~= false and true or nil
		}
		p72.pets[v104.uid] = v104
		v97[v98] = v104.uid
		if p72.petId ~= "" then
			continue
		end
		p72.petId = v104.uid
	end
	v78.epoch = v78.epoch + v89
	if v89 > 1 then
		return {
			["uids"] = v97
		}
	end
	local v105 = p72.pets[v97[1]]
	return {
		["uid"] = v105.uid,
		["pet"] = v105.def,
		["message"] = (v105.shiny and "SHINY " or "") .. p70.PetById[v105.def].name .. " / PETS"
	}
end
return v_u_1
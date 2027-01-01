-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Encounter
local v_u_1 = require(script.Parent.DialRules)
local v_u_2 = {
	["tiers"] = {
		{
			["hp"] = 3600000,
			["atk"] = 1900,
			["window"] = 16,
			["limit"] = 115,
			["grace"] = (1 / 0)
		},
		{
			["hp"] = 13300000,
			["atk"] = 3000,
			["window"] = 11,
			["limit"] = 100,
			["grace"] = 2
		},
		{
			["hp"] = 19900000,
			["atk"] = 4450,
			["window"] = 8,
			["limit"] = 90,
			["grace"] = 1
		}
	}
}
local v_u_3 = { 0.75, 0.45, 0.15 }
local function v_u_4() -- name: serverTime
	return workspace:GetServerTimeNow()
end
local function v_u_9(p5, p6, p7) -- name: startSeal
	-- upvalues: (copy) v_u_1
	local v8 = p5.ny
	v8.open = true
	v8.serial = v8.serial + 1
	v_u_1.prepare(v8, p6, p7)
	if not p7 then
		p5:Event("beast", p5.chief, nil, v8.index, {
			["name"] = "BREAK THE SEAL"
		})
	end
end
local function v_u_28(p10, p11, p12) -- name: resolve
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	local v13 = p10.ny
	local v14 = p10.chief
	v13.lastResult = p12
	v13.feedbackSerial = v13.serial
	v13.idle = p12 == "late" and (v13.idle + 1 or 0) or 0
	if p12 == "miss" or p12 == "late" then
		v13.errors = v13.errors + 1
		v13.lastMiss = p12
		p10:Event("beast", v14, nil, 0, {
			["name"] = "CLOCK FRACTURE"
		})
		if v13.errors > v13.cfg.grace or v13.idle >= 3 then
			v13.reason = p12
			p10:Finish(false)
		else
			if v13.tier ~= 1 then
				for _, v15 in ipairs(p10:Living(1)) do
					if v15.summoned then
						continue
					end
					p10:Damage(v14, v15, 1.6, true, false, "ny_recoil")
				end
				local v16 = v13.index
				local v17
				if v_u_3[v16] then
					local v18 = v14.maxHp * v_u_3[v16]
					v17 = math.ceil(v18) or 0
				else
					v17 = 0
				end
				v14.hp = v17
				if #p10:Living(1) == 0 then
					v13.reason = p12
					p10:Finish(false)
					return
				end
			end
			local v19 = p10.ny
			v19.open = true
			v19.serial = v19.serial + 1
			v_u_1.prepare(v19, p11, true)
		end
	else
		v13.hits = v13.hits + 1
		v13.open = false
		v13.index = v13.index + 1
		p10.phase = v13.index
		if p12 == "perfect" then
			local v20 = v14.maxHp * 0.05
			local v21 = math.floor(v20)
			local v22 = v14.hp
			local v23 = v13.index
			local v24
			if v_u_3[v23] then
				local v25 = v14.maxHp * v_u_3[v23]
				v24 = math.ceil(v25) or 0
			else
				v24 = 0
			end
			local v26 = v22 - v24
			local v27 = math.min(v21, v26)
			v14.hp = v14.hp - v27
			p10.totalDamage = p10.totalDamage + v27
		end
		p10:Event("beast", v14, nil, v13.index - 1, {
			["name"] = "SHATTER"
		})
		return
	end
end
function v_u_2.snapshot(p29) -- name: snapshot
	-- upvalues: (copy) v_u_3
	local v30 = p29.ny
	local v31 = v30.open
	if v31 then
		v31 = not p29.done
	end
	local v32 = v31 and (v30.clock() or 0) or 0
	local v33 = {
		["tier"] = v30.tier,
		["limit"] = v30.cfg.limit,
		["mark"] = v_u_3[v30.index] or 0,
		["completed"] = v30.index - 1,
		["errors"] = v30.errors,
		["open"] = v31,
		["serial"] = v30.serial,
		["feedbackSerial"] = v30.feedbackSerial,
		["lastResult"] = v30.lastResult,
		["lastMiss"] = v30.lastMiss
	}
	local v34 = v30.cfg.limit - p29.time
	v33.left = math.max(0, v34)
	local v35
	if v31 then
		local v36 = v30.endsAt - v32
		v35 = math.max(0, v36) or 0
	else
		v35 = 0
	end
	v33.remaining = v35
	v33.startsAt = v30.startsAt
	v33.endsAt = v30.endsAt
	v33.period = v30.period
	v33.target = v30.target
	v33.green = v30.green
	v33.gold = v30.gold
	return v33
end
function v_u_2.request(p37, p38) -- name: request
	-- upvalues: (copy) v_u_1, (copy) v_u_28
	local v39 = p37.ny
	if p37.done or (p37.paused or (p37.lootBlocked or (not v39.open or v39.serial ~= p38))) then
		return false, "closed"
	end
	local v40 = v39.clock()
	local v41, v42 = v_u_1.received(v39, v40)
	if not v41 then
		return false, v42
	end
	v_u_28(p37, v40, v41)
	return true, v41
end
function v_u_2.new(p43, p44, p45, p46, p47) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_3, (copy) v_u_1, (copy) v_u_28, (copy) v_u_9
	local v48 = v_u_2.tiers[p45]
	local v_u_49 = assert(v48)
	local v50 = Random.new(p46)
	local v51 = p43.new(p44, {
		["mode"] = "raid",
		["raidHero"] = "shadow",
		["diff"] = 1
	}, Random.new(p46), true)
	local v52
	if #v51:Living(2) == 1 then
		v52 = #v51:Living(1) == 4
	else
		v52 = false
	end
	assert(v52, "four heroes needed")
	local v_u_53 = v51:Living(2)[1]
	v51.mode = "ny_last_hour"
	v51.chief = v_u_53
	v51.maxWaves = 1
	v51.waveBoss = true
	v51.phase = 1
	v51.pace = v51.speed
	v51.allowRescue = false
	v51.timeLimit = nil
	v_u_53.raidBoss = nil
	v_u_53.modeUltimate = nil
	v_u_53.name = "MERIDIAN"
	v_u_53.special = "FINAL CHIME"
	v_u_53.element = "dark"
	v_u_53.hp = v_u_49.hp
	v_u_53.maxHp = v_u_49.hp
	v_u_53.atk = v_u_49.atk
	v_u_53.interval = 1.8
	v_u_53.nextAt = 1.1
	v_u_53.immune = {
		["stun"] = true,
		["freeze"] = true,
		["timestop"] = true,
		["taunt"] = true
	}
	local v_u_54 = {
		["cfg"] = nil,
		["tier"] = nil,
		["index"] = 1,
		["hits"] = 0,
		["errors"] = 0,
		["open"] = false,
		["serial"] = 0,
		["feedbackSerial"] = 0,
		["idle"] = 0,
		["clock"] = nil,
		["rng"] = nil,
		["cfg"] = v_u_49,
		["tier"] = p45,
		["clock"] = p47 or v_u_4,
		["rng"] = v50
	}
	v51.ny = v_u_54
	local v_u_55 = v51.Finish
	function v51.Finish(p56, p57) -- name: Finish
		-- upvalues: (copy) v_u_54, (copy) v_u_53, (ref) v_u_3, (copy) v_u_55
		if not p56.done then
			if not p57 or (v_u_54.index > 3 or v_u_53.hp > 0) then
				if p57 and (v_u_54.index ~= 4 or (v_u_54.hits ~= 3 or v_u_53.hp > 0)) then
					v_u_54.reason = "defeat"
					p57 = false
				end
				v_u_54.open = false
				return v_u_55(p56, p57)
			end
			local v58 = v_u_53
			local v59 = v_u_53
			local v60 = v_u_54.index
			local v61
			if v_u_3[v60] then
				local v62 = v59.maxHp * v_u_3[v60]
				v61 = math.ceil(v62) or 0
			else
				v61 = 0
			end
			v58.hp = v61
		end
	end
	local v_u_63 = v51._CommitDamage
	function v51._CommitDamage(p64, p65, p66, p67, p68, p69, p70, p71, ...) -- name: _CommitDamage
		-- upvalues: (copy) v_u_53, (copy) v_u_54, (ref) v_u_3, (copy) v_u_63
		if p66 == v_u_53 then
			local v72 = v_u_53
			local v73 = v_u_54.index
			local v74
			if v_u_3[v73] then
				local v75 = v72.maxHp * v_u_3[v73]
				v74 = math.ceil(v75) or 0
			else
				v74 = 0
			end
			if v_u_54.open or p66.hp <= v74 then
				return
			end
			local v76 = p66.hp - v74
			p71 = math.min(p71, v76)
		end
		return v_u_63(p64, p65, p66, p67, p68, p69, p70, p71, ...)
	end
	local v_u_77 = v51._Special
	local v_u_78 = v51._Normal
	local v_u_79 = v51.Step
	function v51._Normal(p80, p81, p82) -- name: _Normal
		-- upvalues: (copy) v_u_53, (copy) v_u_78
		if p81 ~= v_u_53 then
			return v_u_78(p80, p81, p82)
		end
		p81.attackCount = (p81.attackCount or 0) + 1
		p81.pose = "attack"
		p81.target = p82.id
		p81.poseAt = p80.time
		p81.busy = p80.time + 0.84
		p80:Event("attack", p81, p82)
		p80:Schedule(p81, p82, 0.38, 0.6, false, "normal")
		p80:Schedule(p81, p82, 0.76, 0.55, false, "ny_echo")
	end
	function v51._Special(p83, p84, p85) -- name: _Special
		-- upvalues: (copy) v_u_53, (copy) v_u_77, (copy) v_u_54
		if p84 ~= v_u_53 then
			return v_u_77(p83, p84, p85)
		end
		p84.busy = p83.time + 1.8
		p84.nextAt = p84.busy + 0.15
		for _, v86 in ipairs(p83:Living(1)) do
			p83:Schedule(p84, v86, 1.25, 1.05 + 0.12 * (v_u_54.index - 1), true, "ny_bell", false)
		end
		return true
	end
	function v51.Step(p87, p88, p89) -- name: Step
		-- upvalues: (copy) v_u_54, (ref) v_u_1, (ref) v_u_28, (copy) v_u_53, (copy) v_u_79, (copy) v_u_49, (ref) v_u_3, (ref) v_u_9
		if p87.done or (p87.paused or p87.lootBlocked) then
			return
		elseif v_u_54.open then
			local v90 = v_u_54.clock()
			if v_u_54.endsAt + v_u_1.grace <= v90 then
				v_u_28(p87, v90, "late")
			end
		else
			p87.speed = 1
			for _ = 1, p87.pace do
				local v91 = v_u_53
				local v92 = p87.time / 15
				local v93 = math.floor(v92)
				v91.rushBonus = math.min(5, v93) * 0.12
				local v94 = v_u_79
				local v95 = v_u_49.limit - p87.time
				v94(p87, math.min(p88, v95), p89)
				p87.pendingWaveReward = nil
				if not p87.done then
					if p87.time + 1e-6 >= v_u_49.limit then
						p87.timedOut = true
						v_u_54.reason = "time"
						p87:Finish(false)
					else
						local v96 = v_u_53
						local v97 = v_u_54.index
						local v98
						if v_u_3[v97] then
							local v99 = v96.maxHp * v_u_3[v97]
							v98 = math.ceil(v99) or 0
						else
							v98 = 0
						end
						if v98 > 0 and v_u_53.hp <= v98 then
							v_u_53.hp = v98
							v_u_9(p87, v_u_54.clock(), false)
						elseif not (p87.paused or p87.lootBlocked) then
							continue
						end
					end
				end
			end
			p87.speed = p87.pace
		end
	end
	return v51
end
return v_u_2
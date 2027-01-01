-- Path : ReplicatedStorage.ManhwaPixel.RaidRules
local v_u_8 = {
	["MaxParty"] = 4,
	["SquadSize"] = 4,
	["VoteTime"] = 20,
	["ResultTimeout"] = 40,
	["AutoDelay"] = 5,
	["StartGap"] = 8,
	["Seconds"] = 300,
	["Clock"] = function(p1) -- name: Clock
		-- upvalues: (copy) v_u_8
		local v2 = (p1 or 0) + 0.00001
		local v3 = math.floor(v2)
		local v4 = v_u_8.Seconds
		local v5 = math.clamp(v3, 0, v4)
		local v6 = string.format
		local v7 = v5 / 60
		return v6("%02d:%02d", math.floor(v7), v5 % 60)
	end,
	["Order"] = { "shadow", "regressor", "twin" }
}
local v9 = {
	["shadow"] = {
		["enemy"] = 5,
		["name"] = "VULCAN",
		["special"] = "DEMON CLUB",
		["medals"] = nil,
		["hp"] = nil,
		["atk"] = nil,
		["interval"] = 1.15,
		["trait"] = "CLUB BARRAGE",
		["description"] = "A three-hit club barrage alternates with heavy blows. Gains 15% ATK every 10 seconds.",
		["medals"] = { "shadow", "jinhyeok", "sera" },
		["hp"] = { 125340, 645629, 1474963 },
		["atk"] = { 155, 395, 700 }
	},
	["regressor"] = {
		["enemy"] = 7,
		["name"] = "IGRIS",
		["special"] = "CRIMSON SWORD",
		["medals"] = nil,
		["hp"] = nil,
		["atk"] = nil,
		["interval"] = 1.8,
		["trait"] = "IRON SIEGE",
		["description"] = "Heavy sword blows alternate with a ground slam. The slam briefly stuns the front hunter. Gains 15% ATK every 10 seconds.",
		["medals"] = { "regressor", "shadow", "hanislat" },
		["hp"] = { 137874, 710192, 1622460 },
		["atk"] = { 228, 550, 965 }
	},
	["twin"] = {
		["enemy"] = 8,
		["name"] = "KARGALGAN",
		["special"] = "HYMN OF THE FIRE DRAGON",
		["medals"] = nil,
		["hp"] = nil,
		["atk"] = nil,
		["interval"] = 1.5,
		["trait"] = "SHAMAN CHANT",
		["description"] = "The high orc shaman casts from his palm. Every third attack burns the team. Gains 15% ATK every 10 seconds.",
		["medals"] = { "cheon", "regressor", "yurnet" },
		["hp"] = { 157928, 813492, 1858454 },
		["atk"] = { 180, 440, 790 }
	}
}
v_u_8.Bosses = v9
v_u_8.SecretWeight = {
	[1] = 0.0002,
	[3] = 0.0004,
	[4] = 0.0008
}
v_u_8.Loot = {
	["shadow"] = {
		"slag_fist_1",
		"slag_fist_2",
		"slag_fist_3",
		"vulcan_link",
		"vulcan_maul",
		"vulcan_coat",
		"night_blade"
	},
	["regressor"] = {
		"chill_knife_1",
		"chill_knife_2",
		"chill_knife_3",
		"igris_badge",
		"igris_visor",
		"night_mantle"
	},
	["twin"] = {
		"oracle_rod_1",
		"oracle_rod_2",
		"oracle_rod_3",
		"kargalgan_bell",
		"kargalgan_scale",
		"sovereign_core"
	}
}
local v10 = require(script.Parent.ModeGemReward)
v_u_8.Difficulties = {
	{
		["id"] = 1,
		["name"] = "NORMAL",
		["level"] = 60,
		["rec"] = 20000,
		["gems"] = nil,
		["ore"] = 21,
		["medalRate"] = 0.02,
		["odds"] = nil,
		["gems"] = v10(400),
		["odds"] = { 0.86, 0.1395, 0.0005 }
	},
	{
		["id"] = 3,
		["name"] = "NIGHTMARE",
		["level"] = 93,
		["rec"] = 69000,
		["gems"] = nil,
		["ore"] = 90,
		["medalRate"] = 0.05,
		["odds"] = nil,
		["gems"] = v10(1200, "raidNightmare"),
		["odds"] = { 0.48, 0.5188, 0.0012 }
	},
	{
		["id"] = 4,
		["name"] = "ABYSS",
		["level"] = 107,
		["rec"] = 135000,
		["gems"] = nil,
		["ore"] = 120,
		["medalRate"] = 0.1,
		["odds"] = nil,
		["gems"] = v10(3000, "raidAbyss"),
		["odds"] = { 0.22, 0.778, 0.002 }
	}
}
function v_u_8.Gems(p11, p12) -- name: Gems
	local v13 = ({
		["regressor"] = 10,
		["twin"] = 20
	})[p11] or 0
	local v14 = p12.gems * (100 + v13) / 100
	local v15 = math.round(v14) * 110 / 100
	return math.round(v15)
end
local v16 = require(script.Parent.EncounterBalance)
local v17 = v16.RaidHpMultiplier
local v18 = {
	[1] = 0.02,
	[3] = 0.04,
	[4] = 0.04
}
local v19 = {
	[1] = 32000,
	[3] = 85000,
	[4] = 165000
}
for v20, v21 in ipairs(v_u_8.Difficulties) do
	local v22 = v18[v21.id]
	v21.rec = v19[v21.id]
	for _, v23 in pairs(v_u_8.Bosses) do
		local v24 = v23.hp[v20] * 1.2 * (1 + v22)
		local v25 = math.round(v24)
		local v26 = v23.hp
		local v27 = v25 * v17
		local v28 = math.round(v27) * v16.RaidTierHp[v21.id]
		v26[v20] = math.round(v28)
		local v29 = v23.atk
		local v30 = v23.atk[v20] * 1.15
		v29[v20] = math.round(v30)
	end
end
function v_u_8.MedalBosses(p31) -- name: MedalBosses
	-- upvalues: (copy) v_u_8
	local v32 = {}
	for _, v33 in ipairs(v_u_8.Order) do
		if not table.find(v_u_8.Bosses[v33].medals, p31) then
			continue
		end
		table.insert(v32, v33)
	end
	return v32
end
function v_u_8.Difficulty(p34) -- name: Difficulty
	-- upvalues: (copy) v_u_8
	for v35, v36 in ipairs(v_u_8.Difficulties) do
		if v36.id ~= p34 then
			continue
		end
		return v36, v35
	end
end
function v_u_8.Stats(p37, p38) -- name: Stats
	-- upvalues: (copy) v_u_8
	local v39, v40 = v_u_8.Difficulty(p38)
	local v41 = v_u_8.Bosses[p37]
	if v41 and v39 then
		return v41.hp[v40], v41.atk[v40]
	end
end
function v_u_8.Odds(p42, p43) -- name: Odds
	-- upvalues: (copy) v_u_8
	local v44 = v_u_8.Difficulty(p42) or v_u_8.Difficulties[1]
	return v44.id == 1 and p43 and p43 or {
		0,
		v44.odds[1],
		v44.odds[2],
		v44.odds[3]
	}
end
function v_u_8.MaxSpeed(p45) -- name: MaxSpeed
	local v46 = 3
	for _, v47 in ipairs(p45) do
		if v47.speed3 then
			continue
		end
		v46 = 2
	end
	return v46
end
function v_u_8.Squad(p48, p49, p50) -- name: Squad
	local v_u_51 = {}
	local v_u_52 = {}
	local function v59(p53, p54) -- name: add
		-- upvalues: (copy) v_u_51, (copy) v_u_52
		if #v_u_51 < 4 and (p54 and table.find(p53.team, p54)) then
			local v55 = p53.id
			local v56 = tostring(v55) .. ":" .. p54
			if not v_u_52[v56] then
				v_u_52[v56] = true
				local v57 = v_u_51
				local v58 = {
					["id"] = v56,
					["ownerId"] = p53.id,
					["key"] = p54,
					["ownerName"] = p53.name
				}
				table.insert(v57, v58)
			end
		end
	end
	for _, v60 in ipairs(p48) do
		v59(v60, table.find(v60.team, v60.pick) and v60.pick or v60.team[1])
	end
	if p50 and #v_u_51 < 4 then
		local v61 = {}
		for _, v62 in ipairs(v_u_51) do
			v61[v62.key] = true
		end
		for _, v63 in ipairs(p48) do
			for _, v64 in ipairs(v63.team) do
				if v61[v64] then
					continue
				end
				v59(v63, v64)
				v61[v64] = true
			end
		end
	end
	for _, v65 in ipairs(p48) do
		for _, v66 in ipairs(v65.team) do
			v59(v65, v66)
		end
	end
	local v67 = p48[1]
	local v68 = {}
	local v69 = {}
	local v70 = {}
	for _, v71 in ipairs(v_u_51) do
		if v71.ownerId == v67.id then
			v68[v71.key] = v71
		else
			table.insert(v69, v71)
		end
	end
	local v72 = 1
	for _, v73 in ipairs(v67.team) do
		local v74 = v68[v73] or v69[v72]
		if not v74 then
			continue
		end
		table.insert(v70, v74)
		if v68[v73] then
			v68[v73] = nil
		else
			v72 = v72 + 1
		end
	end
	for _, v75 in ipairs(v_u_51) do
		if v75.ownerId ~= v67.id or not v68[v75.key] then
			continue
		end
		table.insert(v70, v75)
		v68[v75.key] = nil
	end
	for v76 = v72, #v69 do
		local v77 = v69[v76]
		table.insert(v70, v77)
	end
	local v78
	if type(p49) == "table" then
		local v79 = {}
		v78 = {}
		for _, v80 in ipairs(p49) do
			for _, v81 in ipairs(v70) do
				if v81.id ~= v80 or v79[v80] then
					continue
				end
				v79[v80] = true
				table.insert(v78, v81)
			end
		end
		for _, v82 in ipairs(v70) do
			if v79[v82.id] then
				continue
			end
			table.insert(v78, v82)
		end
	else
		v78 = v70
	end
	return v78
end
function v_u_8.PetWinner(p83, p84, p85) -- name: PetWinner
	local v86 = {}
	local v87 = {}
	for _, v88 in ipairs(p83) do
		if not v88.pet then
			continue
		end
		table.insert(v86, v88)
		v87[v88.id] = 0
	end
	for _, v89 in pairs(p84) do
		if not v87[v89] then
			continue
		end
		v87[v89] = v87[v89] + 1
	end
	local v90 = -1
	local v91 = nil
	for _, v92 in ipairs(v86) do
		if v90 >= v87[v92.id] then
			continue
		end
		v90 = v87[v92.id]
		v91 = v92
	end
	local v93 = p84[tostring(p85)]
	if v93 and v87[v93] == v90 then
		for _, v94 in ipairs(v86) do
			if v94.id ~= v93 then
				continue
			end
			v91 = v94
		end
	end
	return v91, v87
end
function v_u_8.Finish(p95, p96) -- name: Finish
	-- upvalues: (copy) v_u_8
	p95.raidReadyAt = p96 + v_u_8.AutoDelay
end
function v_u_8.Wait(p97, p98) -- name: Wait
	local v99 = (p97.raidReadyAt or 0) - p98
	local v100 = math.ceil(v99)
	return math.max(0, v100)
end
function v_u_8.PartyGemPercent(p101, p102) -- name: PartyGemPercent
	-- upvalues: (copy) v_u_8
	if p101.mode ~= "raid" or not p101.raidShared then
		return 100
	end
	local v103 = v_u_8.Difficulty(p101.diff)
	if not v103 then
		return 100
	end
	local v104 = (p101.ownerSpecials and (p101.ownerSpecials[p102] or 0) or 0) > 0
	local v105 = 0
	local v106 = 0
	local v107 = 0
	local v108 = 0
	local v109 = 0
	local v110 = 0
	local v111 = false
	local v112 = false
	for _, v113 in ipairs(p101.units) do
		if v113.side ~= 1 or (not v113.ownerId or v113.summoned) then
			continue
		end
		v105 = v105 + (v113.dealt or 0)
		v106 = v106 + (v113.maxHp or 0)
		if v113.ownerId ~= p102 then
			continue
		end
		v112 = true
		v104 = not v104 and ((v113.attackCount or 0) <= 0 and (v113.key ~= "reader" and (v113.key ~= "strategist" and v113.key ~= "arbiter")) and (p101.time and v113.nextAt))
		if v104 then
			v104 = p101.time < v113.nextAt
		end
		v107 = v107 + (v113.power or 0)
		v108 = v108 + (v113.dealt or 0)
		v109 = v109 + (v113.raidAid or 0)
		v110 = v110 + ((v113.taken or 0) + (v113.raidBlocked or 0))
		v111 = v111 or (v113.raidAssist or false)
	end
	if not v112 then
		return 0
	end
	if p101.time and (not v104 and (not v111 and v108 + v109 + v110 <= 0)) then
		return 25
	end
	local v114 = v107 / (v103.rec / v_u_8.SquadSize)
	local v115 = v105 * 0.05
	local v116 = v108 / math.max(1, v115)
	local v117 = v106 * 0.05
	local v118 = v110 / math.max(1, v117)
	local v119 = v114 * 2
	local v120 = math.min(v118, v119)
	local v121 = v106 * 0.02
	local v122 = v109 / math.max(1, v121)
	local v123 = v114 * (v111 and 2 or 1)
	local v124 = v116 + v122 + v120
	local v125 = math.max(v123, v124) * 100
	local v126 = math.floor(v125)
	return math.clamp(v126, 25, 100)
end
function v_u_8.CanRetry(p127, p128) -- name: CanRetry
	local v129 = p127 ~= nil and (p127.mode == "raid" and p127.done) and (p127.rewarded and not p127.raidShared)
	if v129 then
		if p127.id == p128.raidRetryFrom and (p128.mode == "raid" and p127.raidHero == p128.raidHero) then
			v129 = p127.diff == p128.diff
		else
			v129 = false
		end
	end
	return v129
end
return v_u_8
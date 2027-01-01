-- Path : ReplicatedStorage.ManhwaPixel.Progression
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.CommerceCatalog)
local v_u_3 = require(script.Parent.CommerceRules)
local v_u_4 = require(script.Parent.LuckySummon)
require(script.Parent.FriendPlay)
local v_u_5 = require(script.Parent.PetStarSwap)
local v_u_27 = {
	["LootNotices"] = require(script.Parent.LootNotices),
	["New"] = function(p6, p7) -- name: New
		-- upvalues: (copy) v_u_1, (copy) v_u_3
		local v8 = {
			["version"] = 2,
			["onboarding"] = {
				["rolled"] = false,
				["done"] = false
			},
			["userId"] = p6,
			["revision"] = 0,
			["gems"] = 3000,
			["paidGems"] = 0,
			["receipts"] = {},
			["paidPackBought"] = {},
			["ore"] = 0,
			["ingredients"] = 0,
			["fragments"] = 0,
			["mythicTokens"] = 0,
			["crestTokens"] = 10,
			["crestPity"] = 0,
			["egg"] = 1,
			["beastEgg"] = 0,
			["level"] = 1,
			["xp"] = 0,
			["best"] = 0,
			["wave"] = 1,
			["heroes"] = {},
			["teams"] = {},
			["teamSlot"] = 1,
			["gear"] = {},
			["gearStorage"] = {},
			["autoSell"] = {},
			["petSellMasks"] = {
				["egg"] = 0,
				["beast"] = 0
			},
			["pets"] = {},
			["petId"] = "",
			["scrolls"] = {
				["s"] = 3,
				["m"] = 0,
				["l"] = 0
			},
			["medals"] = {},
			["pity"] = 0,
			["rolls"] = 0,
			["nextId"] = 1,
			["story"] = {},
			["storyRepeats"] = {},
			["storyRewards"] = {},
			["collectionClaims"] = {},
			["mission"] = {},
			["missionClaims"] = {},
			["achievements"] = {},
			["codes"] = {},
			["stats"] = {
				["waves"] = 0,
				["kills"] = 0,
				["specials"] = 0,
				["bosses"] = 0,
				["summons"] = 0,
				["raids"] = 0
			},
			["dailyDay"] = -1,
			["dailyStreak"] = 0,
			["freeAt"] = 0,
			["lastSeen"] = p7,
			["now"] = p7,
			["settings"] = v_u_1.DeepCopy(v_u_1.Settings),
			["bondFocus"] = "shadow",
			["foods"] = {},
			["food"] = nil,
			["elementWins"] = {},
			["elementTotals"] = {},
			["elementClaims"] = {},
			["guildAttempts"] = 0,
			["rating"] = 1000,
			["duels"] = {
				["w"] = 0,
				["l"] = 0,
				["d"] = 0
			},
			["title"] = "",
			["border"] = "",
			["profileFrame"] = "auto",
			["guildId"] = "",
			["guildTokens"] = 0,
			["guildClaims"] = {},
			["guildQuestClaims"] = {},
			["guildBossClaims"] = {},
			["bossTeams"] = {},
			["presetGear"] = {}
		}
		for v9 = 1, 6 do
			v8.teams[v9] = {}
		end
		if v_u_1.UD1Studio then
			local v10 = require(script.Parent.UD1TrialStore).state
			local v11 = p7 / 86400
			v10(v8, (math.floor(v11)))
		end
		v8.arenaTokens = 0
		v8.fighterItems = {}
		v8.elementKeys = 0
		v8.guildShopBuys = {}
		v8.bastionCores = 0
		v8.rushCleared = false
		v_u_1.PetSkins.Init(v8)
		return v_u_3.Init(v8)
	end,
	["ResetDay"] = function(p12, p13) -- name: ResetDay
		-- upvalues: (copy) v_u_1
		p12.now = p13
		local v14 = p13 / 86400
		local v15 = math.floor(v14)
		if v_u_1.UD1Studio then
			require(script.Parent.UD1TrialStore).state(p12, v15)
			require(script.Parent.WinterState).state(p12, p13)
		end
		if p12.questDay ~= v15 or not p12.questPeriods then
			p12.questPeriods = p12.questPeriods or {}
			for _, v16 in ipairs({ "weekly", "monthly" }) do
				local v17 = v_u_1.QuestWindow(v16, p13)
				local v18 = p12.questPeriods[v16]
				if v18 and v18.id == v17 then
					continue
				end
				p12.questPeriods[v16] = {
					["id"] = v17,
					["count"] = {},
					["claimed"] = {}
				}
			end
			p12.questDay = v15
		end
		if p12.day ~= v15 then
			p12.day = v15
			p12.mission = {
				["waves"] = 0,
				["kills"] = 0,
				["specials"] = 0,
				["bosses"] = 0,
				["summons"] = 0
			}
			p12.missionClaims = {}
			p12.elementWins = {}
			p12.guildShopBuys = {}
			p12.guildAttempts = 0
		end
	end,
	["RefreshDay"] = function(p19, p20) -- name: RefreshDay
		-- upvalues: (copy) v_u_27
		local v21 = p19.day
		local v22 = p20 / 86400
		if v21 == math.floor(v22) and (p19.questDay == p19.day and p19.questPeriods) then
			return false
		end
		v_u_27.ResetDay(p19, p20)
		p19.revision = (p19.revision or 0) + 1
		return true
	end,
	["ConsumeElementKey"] = function(p23, p24) -- name: ConsumeElementKey
		-- upvalues: (copy) v_u_1
		local v25, v26 = v_u_1.ValidateElementEntry(p23, p24)
		if not v25 then
			return false, v26
		end
		p23.elementKeys = p23.elementKeys - 1
		p23.revision = p23.revision + 1
		return true
	end
}
local v_u_28 = string.split("shadow reader squire healer blade strategist waveborn regressor beast artisan heiress bulwark bloodwing arbiter sage chung cheon gongja lloyd hansoo sooyoung sangah thomas gunhee jongin dongsoo yuri urek white karaka gun goo johan zack vasco jooheon chloe julian seolah jaeha enryu evan endorsi ran hwaryun desir minbyung romantica seolhwa akari", " ")
local v_u_29 = {}
local function v_u_37(p30, p31, p32) -- name: choose
	local v33 = 0
	for _, v34 in ipairs(p30) do
		v33 = v33 + v34[p32 or "weight"]
	end
	local v35 = p31:NextNumber() * v33
	for _, v36 in ipairs(p30) do
		v35 = v35 - v36[p32 or "weight"]
		if v35 > 0 then
			continue
		end
		return v36
	end
	return p30[#p30]
end
local function v_u_40(p38, p39) -- name: need
	if not p38 then
		error(p39, 0)
	end
end
for _, v41 in ipairs(v_u_28) do
	v_u_29[v41] = true
end
function v_u_27.PrepareRosterSave(p42) -- name: PrepareRosterSave
	-- upvalues: (copy) v_u_1, (copy) v_u_29
	local v43 = {}
	for v44, v45 in pairs(p42.rosterReserve or {}) do
		if v_u_1.Heroes[v44] then
			continue
		end
		v43[v44] = v45
	end
	for v46, v47 in pairs(p42.heroes) do
		if v_u_29[v46] then
			continue
		end
		v43[v46] = v_u_1.DeepCopy(v47)
	end
	p42.rosterReserve = next(v43) and v43 and v43 or nil
end
local function v_u_71(p48) -- name: restoreRoster
	-- upvalues: (copy) v_u_1, (copy) v_u_28
	local v49 = p48.rosterReserve
	local v50 = type(v49) == "table" and (p48.rosterReserve or {}) or {}
	local v51 = {}
	local v52 = {}
	for v53, v54 in pairs(p48.heroes) do
		if v_u_1.Heroes[v53] then
			for _, v55 in ipairs(v54.gear or {}) do
				if v55 == "" then
					continue
				end
				v51[v55] = true
			end
		else
			v50[v53] = v54
			p48.heroes[v53] = nil
		end
	end
	for v56, v57 in pairs(v50) do
		if not v_u_1.Heroes[v56] or (p48.heroes[v56] or type(v57) ~= "table") then
			continue
		end
		local v58 = v_u_1.DeepCopy(v57)
		v58.gear = v58.gear or { "", "" }
		for v59 = 1, 2 do
			local v60 = v58.gear[v59]
			if v60 and (v60 ~= "" and (p48.gear[v60] and not v51[v60])) then
				v51[v60] = true
			else
				v58.gear[v59] = ""
			end
		end
		p48.heroes[v56] = v58
		v52[v56] = true
	end
	p48.rosterReserve = v50
	for v61, v62 in pairs(p48.suspendedTeams or {}) do
		local v63 = tonumber(v61)
		local v64
		if v63 then
			v64 = p48.teams[v63]
		else
			v64 = v63
		end
		if not v64 or type(v62) ~= "table" then
			continue
		end
		local v65 = {}
		local v66 = {}
		local v67 = false
		local v68 = true
		for _, v69 in ipairs(v62) do
			if not p48.heroes[v69] or (not v_u_1.IsHeroEnabled(v69) or v65[v69]) then
				v68 = false
				break
			end
			if v52[v69] then
				v67 = true
			else
				table.insert(v66, v69)
			end
			v65[v69] = true
		end
		if not v67 or (not v68 or #v62 > 4) then
			break
		end
		for _, v70 in ipairs(v_u_28) do
			if #v66 >= 4 or (v65[v70] or not p48.heroes[v70]) then
				continue
			end
			table.insert(v66, v70)
		end
		if table.concat(v64, ":") == table.concat(v66, ":") then
			p48.teams[v63] = table.clone(v62)
		end
		p48.suspendedTeams[v61] = nil
	end
end
local function v_u_93(p72) -- name: normalizeElementRewards
	-- upvalues: (copy) v_u_1
	local v73 = {}
	local v74 = {}
	local v75 = {}
	local v76
	if p72.elementTotals == nil then
		v76 = p72.elementClaims == nil
	else
		v76 = false
	end
	for _, v77 in ipairs(v_u_1.Elements) do
		local v78 = p72.elementWins
		local v79 = v76 and 3 or 1000000000
		local v80
		if type(v78) == "table" then
			v80 = v78[v77]
		else
			v80 = false
		end
		local v81
		if type(v80) == "number" and (v80 == v80 and (v80 ~= (1 / 0) and v80 >= 0)) then
			local v82 = math.floor(v80)
			v81 = math.min(v82, v79)
		else
			v81 = 0
		end
		v73[v77] = v81
		local v83 = v76 and v73[v77]
		if not v83 then
			local v84 = p72.elementTotals
			local v85
			if type(v84) == "table" then
				v85 = v84[v77]
			else
				v85 = false
			end
			if type(v85) == "number" and (v85 == v85 and (v85 ~= (1 / 0) and v85 >= 0)) then
				local v86 = math.floor(v85)
				v83 = math.min(v86, 1000000000)
			else
				v83 = 0
			end
		end
		v74[v77] = v83
		local v87 = p72.elementClaims
		local v88 = v74[v77] / v_u_1.ElementRelicCost
		local v89 = math.floor(v88)
		local v90
		if type(v87) == "table" then
			v90 = v87[v77]
		else
			v90 = false
		end
		local v91
		if type(v90) == "number" and (v90 == v90 and (v90 ~= (1 / 0) and v90 >= 0)) then
			local v92 = math.floor(v90)
			v91 = math.min(v92, v89)
		else
			v91 = 0
		end
		v75[v77] = v91
	end
	p72.elementWins = v73
	p72.elementTotals = v74
	p72.elementClaims = v75
end
function v_u_27.Normalize(p94, p95, p96) -- name: Normalize
	-- upvalues: (copy) v_u_27, (copy) v_u_93, (copy) v_u_1, (copy) v_u_71
	if type(p94) ~= "table" then
		return v_u_27.New(p95, p96)
	end
	local v97 = p94.heroes
	if type(v97) ~= "table" then
		return v_u_27.New(p95, p96)
	end
	if p94.onboarding == nil then
		p94.onboarding = {
			["rolled"] = true,
			["done"] = true,
			["legacy"] = true
		}
	end
	v_u_93(p94)
	p94.entitlements = nil
	v_u_1.PetSkins.Init(p94)
	local v98 = p94.hunterLooks
	local v99 = type(v98) == "table" and (p94.hunterLooks or {}) or {}
	p94.hunterLooks = {}
	for v100 in pairs(v_u_1.HunterLooks) do
		if v99[v100] ~= true then
			continue
		end
		p94.hunterLooks[v100] = true
	end
	if not v_u_1.RecipeById[p94.autoKitchen] then
		p94.autoKitchen = nil
	end
	local v101 = p94.foods
	if type(v101) ~= "table" then
		p94.foods = {}
	end
	local v102 = p94.food
	if type(v102) == "table" and v_u_1.RecipeById[p94.food.id] then
		local v103 = p94.food.untilAt
		if type(v103) ~= "number" then
			p94.food = nil
		end
	else
		p94.food = nil
	end
	if p94.rushCleared == nil then
		local v104 = p94.stats
		p94.rushCleared = type(v104) == "table" and (p94.stats.rushBest or 0) >= 10
	end
	local v105 = p94.presetGear
	local v106 = type(v105) ~= "table"
	if v_u_1.UD1Studio then
		require(script.Parent.UD1TrialStore).restoreOrigins(v_u_1, p94)
	end
	local v107 = v_u_27.New(p95, p96)
	for v108, v109 in pairs(v107) do
		if p94[v108] ~= nil then
			continue
		end
		p94[v108] = v_u_1.DeepCopy(v109)
	end
	local v110 = p94.bossTeams
	if type(v110) ~= "table" then
		p94.bossTeams = {}
	end
	local v111 = p94.fighterItems
	if type(v111) ~= "table" then
		p94.fighterItems = {}
	end
	for v112, v113 in pairs(p94.fighterItems) do
		if type(v112) == "string" and (type(v113) == "number" and (v113 % 1 == 0 and v113 > 0)) then
			continue
		end
		p94.fighterItems[v112] = nil
	end
	for v114, v115 in pairs(v_u_1.Settings) do
		if p94.settings[v114] ~= nil then
			continue
		end
		p94.settings[v114] = v115
	end
	if not v_u_1.StoryAutoCycle[p94.settings.storyAuto] then
		p94.settings.storyAuto = v_u_1.Settings.storyAuto
	end
	v_u_71(p94)
	for v116, v117 in pairs(p94.heroes) do
		if v_u_1.IsDivine(v116) then
			v117.level = 80
			v117.xp = 0
			v117.awake = false
		end
		local v118 = v117.level
		local v119 = tonumber(v118) or 1
		local v120 = math.floor(v119)
		v117.level = math.max(1, v120)
		local v121 = v117.xp
		local v122 = tonumber(v121) or 0
		local v123 = math.floor(v122)
		v117.xp = math.max(0, v123)
		local v124 = v117.grade
		local v125 = tonumber(v124) or 0
		local v126 = math.floor(v125)
		v117.grade = math.clamp(v126, 0, 5)
		local v127 = v117.copies
		local v128 = tonumber(v127) or 0
		local v129 = math.floor(v128)
		local v130 = 5 - v117.grade
		v117.copies = math.clamp(v129, 0, v130)
		v117.gear = v117.gear or { "", "" }
		v117.bond = v117.bond or 1
		v117.bondXp = v117.bondXp or 0
		v117.crest = v117.crest or ""
	end
	for _, v131 in pairs(p94.heroes) do
		local v132 = p94.gear[v131.gear[1]]
		local v133 = p94.gear[v131.gear[2]]
		if not v132 or (not v133 or v_u_1.GearFamily(v132.def) ~= v_u_1.GearFamily(v133.def)) then
			continue
		end
		v131.gear[2] = ""
	end
	p94.suspendedTeams = p94.suspendedTeams or {}
	p94.suspendedLoadouts = p94.suspendedLoadouts or {}
	for v134, v135 in pairs(p94.heroes) do
		if v_u_1.IsHeroEnabled(v134) or (not v135.gear or v135.gear[1] == "" and v135.gear[2] == "") then
			continue
		end
		p94.suspendedLoadouts[v134] = v_u_1.DeepCopy(v135.gear)
		v135.gear = { "", "" }
	end
	for v136 = 1, 6 do
		local v137 = p94.teams[v136] or {}
		local v138 = {}
		local v139 = {}
		local v140 = false
		for _, v141 in ipairs(v137) do
			if v_u_1.IsHeroEnabled(v141) and (p94.heroes[v141] and (not v138[v141] and #v139 < 4)) then
				table.insert(v139, v141)
				v138[v141] = true
			else
				if v_u_1.IsHeroEnabled(v141) then
					continue
				end
				v140 = true
			end
		end
		if v140 and not p94.suspendedTeams[tostring(v136)] then
			p94.suspendedTeams[tostring(v136)] = v_u_1.DeepCopy(v137)
		end
		if v140 then
			for _, v142 in ipairs(v_u_1.HeroOrder) do
				if #v139 >= 4 or (not p94.heroes[v142] or v138[v142]) then
					continue
				end
				table.insert(v139, v142)
				v138[v142] = true
			end
		end
		p94.teams[v136] = v139
	end
	if v106 then
		p94.presetGear = nil
	end
	v_u_1.NormalizeLoadouts(p94)
	if not v_u_1.IsHeroEnabled(p94.bondFocus) then
		p94.bondFocus = p94.teams[p94.teamSlot][1] or "shadow"
	end
	local v143 = p94.gearStorage
	if type(v143) ~= "table" then
		p94.gearStorage = {}
	end
	local v144 = p94.autoSell
	if type(v144) ~= "table" then
		p94.autoSell = {}
	end
	p94.petSellMasks = {
		["egg"] = v_u_1.PetSaleMask(p94, "egg"),
		["beast"] = v_u_1.PetSaleMask(p94, "beast")
	}
	for v145, v146 in pairs(p94.autoSell) do
		if type(v145) == "string" and (v145:match("^[1-4RG]:[DCBAS]$") and v146 == true) then
			continue
		end
		p94.autoSell[v145] = nil
	end
	local v147 = p94.elementKeys
	local v148
	if type(v147) == "number" then
		local v149 = p94.elementKeys
		local v150 = math.floor(v149)
		v148 = math.clamp(v150, 0, 1000000) or 0
	else
		v148 = 0
	end
	p94.elementKeys = v148
	local v151 = p94.guildShopBuys
	if type(v151) ~= "table" then
		p94.guildShopBuys = {}
	end
	local v152 = p94.bastionCores
	local v153
	if type(v152) == "number" and (p94.bastionCores >= 0 and p94.bastionCores < (1 / 0)) then
		local v154 = p94.bastionCores
		v153 = math.floor(v154) or 0
	else
		v153 = 0
	end
	p94.bastionCores = v153
	local v155 = p94.bastionClaimDay
	if type(v155) ~= "number" then
		p94.bastionClaimDay = nil
	end
	p94.userId = p95
	p94.version = 2
	p94.revision = p94.revision or 0
	local v156 = p96 - (p94.lastSeen or p96)
	local v157 = math.clamp(v156, 0, 172800)
	if v157 >= 120 and p94.best > 0 then
		local v158 = p94.offline or {
			["seconds"] = 0,
			["gems"] = 0,
			["ore"] = 0,
			["eggs"] = 0
		}
		local v159 = v158.seconds or 0
		local v160 = math.clamp(v159, 0, 172800)
		local v161 = 172800 - v160
		local v162 = math.min(v157, v161)
		v158.seconds = v160 + v162
		local v163 = v158.gems or 0
		local v164 = v_u_1.ModeGems
		local v165 = v162 / 3600
		local v166 = p94.best * 35
		local v167 = v165 * math.max(100, v166) * v_u_1.OfflineRewardFactor
		v158.gems = v163 + v164((math.floor(v167)))
		local v168 = v158.ore or 0
		local v169 = v162 / 3600
		local v170 = p94.best
		local v171 = v169 * math.max(2, v170) * v_u_1.OfflineRewardFactor
		v158.ore = v168 + math.floor(v171)
		local v172 = v158.eggs or 0
		local v173 = v158.seconds / 43200
		local v174 = v172 + math.floor(v173)
		local v175 = v160 / 43200
		v158.eggs = v174 - math.floor(v175)
		p94.offline = v158
		p94.lastSeen = p96
	end
	p94.settings.autoBond = p94.settings.autoBond == true
	if p94.settings.autoBond then
		p94.bondFocus = v_u_1.BondTarget(p94) or p94.bondFocus
	end
	v_u_27.PrepareRosterSave(p94)
	v_u_1.CleanPicks(p94)
	v_u_27.ResetDay(p94, p96)
	return p94
end
local function v_u_179(p176, p177) -- name: id
	local v178 = p177 .. p176.nextId
	p176.nextId = p176.nextId + 1
	return v178
end
local function v_u_184(p180, p181, p182) -- name: addXP
	-- upvalues: (copy) v_u_1
	local v183 = v_u_1.LevelCap(p182, p180)
	if v183 <= p180.level then
		p180.xp = 0
	else
		p180.xp = p180.xp + p181
		while p180.level < v183 and p180.xp >= v_u_1.CharacterNeed(p180.level) do
			p180.xp = p180.xp - v_u_1.CharacterNeed(p180.level)
			p180.level = p180.level + 1
		end
		if v183 <= p180.level then
			p180.xp = 0
		end
	end
end
function v_u_27.Count(p185, p186, p187) -- name: Count
	p185.stats[p186] = (p185.stats[p186] or 0) + p187
	if p185.mission[p186] ~= nil then
		local v188 = p185.mission
		v188[p186] = v188[p186] + p187
		for _, v189 in pairs(p185.questPeriods or {}) do
			v189.count[p186] = (v189.count[p186] or 0) + p187
		end
	end
end
function v_u_27.AwardXP(p190, p191, p192, p193, p194) -- name: AwardXP
	-- upvalues: (copy) v_u_1, (copy) v_u_184
	local v195
	if p193 == "infinite" then
		v195 = v_u_1.InfiniteAccountXP(p194 or (p192 - 20) / 2, p192)
	else
		v195 = p192
	end
	p190.xp = p190.xp + v195
	while p190.xp >= v_u_1.PlayerNeed(p190.level) do
		p190.xp = p190.xp - v_u_1.PlayerNeed(p190.level)
		p190.level = p190.level + 1
	end
	for _, v196 in ipairs(p191) do
		if not p190.heroes[v196] then
			continue
		end
		v_u_184(p190.heroes[v196], p192, v196)
	end
end
function v_u_27.GearRoll(p197, p198, p199) -- name: GearRoll
	-- upvalues: (copy) v_u_1
	local v200 = v_u_1.GearById[p198]
	if not v200 then
		error("UNKNOWN EQUIPMENT", 0)
	end
	local v201 = p199:NextNumber() < 0.00001
	local v202 = {}
	local v203 = 0
	local v204 = 0
	for v205, v206 in pairs(v200.rollStats or v200.stats) do
		local v207 = v201 and 1 or math.min(0.999, p199:NextNumber())
		local v208 = v206[1] + (v206[2] - v206[1]) * v207
		local v209, v210
		if v205 == "hp" or v205 == "atk" then
			local v211 = v208 + 0.5
			v209 = math.floor(v211)
			if v209 then
				v202[v205] = v209
				v203 = v203 + v207
				v204 = v204 + 1
			else
				v210 = v208 * 1000 + 0.5
				v209 = math.floor(v210) / 1000
				v202[v205] = v209
				v203 = v203 + v207
				v204 = v204 + 1
			end
		else
			v210 = v208 * 1000 + 0.5
			v209 = math.floor(v210) / 1000
			v202[v205] = v209
			v203 = v203 + v207
			v204 = v204 + 1
		end
	end
	local v212 = {
		["uid"] = nil,
		["def"] = nil,
		["stats"] = nil,
		["q"] = nil,
		["level"] = 0
	}
	local v213 = "g" .. p197.nextId
	p197.nextId = p197.nextId + 1
	v212.uid = v213
	v212.def = p198
	v212.stats = v202
	v212.q = v201 and 1 or v203 / math.max(1, v204)
	return v212
end
function v_u_27.AddGear(p214, p215, p216, p217) -- name: AddGear
	-- upvalues: (copy) v_u_1, (copy) v_u_27
	if p217 then
		p217 = p217.keep
	end
	if p217 and not v_u_1.HasGearRoom(p214) then
		error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
	end
	local v218 = v_u_27.GearRoll(p214, p215, p216)
	local v219 = v_u_1.GearById[v218.def]
	local v220 = v_u_1.GearCounts(p214)
	local v221 = p217 or (v219.secretOnly or v219.eventOnly or (v219.limited or (v219.r >= 5 and true or v218.q >= 1)))
	local v222 = v_u_1.Grade(v218.q)
	local v223 = not v221 and p214.autoSell
	if v223 then
		v223 = p214.autoSell[(v219.green and "G" or (v219.blue and "R" or v219.r)) .. ":" .. v222] == true
	end
	local v224 = p214.entitlements
	if v224 then
		if p214.entitlements.bag == nil then
			v224 = not v_u_1.HasPass(p214, "bag")
		else
			v224 = false
		end
	end
	local v225 = not (v221 or v224)
	if v225 then
		if v219.r < 4 then
			v225 = v_u_1.GearCapacity(p214) <= v220
		else
			v225 = false
		end
	end
	if not (v223 or v225) then
		if v_u_1.GearCapacity(p214) > v220 then
			p214.gear[v218.uid] = v218
			return v218
		end
		p214.gearStorage = p214.gearStorage or {}
		p214.gearStorage[v218.uid] = v218
		return v218, "SENT TO GEAR STORAGE", nil, true
	end
	local v226 = v219.r * 50
	local v227 = v223 and (v219.r * 5 or 0) or 0
	p214.gems = p214.gems + v226
	p214.ore = p214.ore + v227
	local v228 = v223 and "AUTO FILTER" or "BAG FULL"
	return nil, v228 .. " / " .. v219.name, {
		["gems"] = v226,
		["ore"] = v227,
		["reason"] = v228,
		["def"] = p215,
		["grade"] = v222
	}
end
local function v_u_235(p229, p230) -- name: wearer
	for v231, v232 in pairs(p229.heroes) do
		for v233, v234 in ipairs(v232.gear) do
			if v234 ~= p230 then
				continue
			end
			return v231, v233
		end
	end
end
function v_u_27.ValidateGearDrops(p236) -- name: ValidateGearDrops
	-- upvalues: (copy) v_u_1
	local v237 = v_u_1.GearDropDefaults
	local v238 = v_u_1.DeepCopy(v237)
	if type(p236) ~= "table" then
		return v238
	end
	local v239 = p236.infiniteOre
	if type(v239) == "table" then
		local v240 = true
		for v241 in pairs(v237.infiniteOre) do
			local v242 = v239[v241]
			if type(v242) == "number" and (v242 % 1 == 0 and v242 >= 1) and (v241 == "lateWave" and 10000 or 100) >= v242 then
				continue
			end
			v240 = false
		end
		if v240 and (v239.lateWave % 5 == 0 and (v239.normal <= v239.bossMin and (v239.bossMin <= v239.bossMax and (v239.bossMax <= v239.lateMin and v239.lateMin <= v239.lateMax)))) then
			for v243 in pairs(v237.infiniteOre) do
				v238.infiniteOre[v243] = v239[v243]
			end
		end
	end
	for _, v244 in ipairs({
		"normal",
		"boss",
		"raidBoss",
		"elementKey"
	}) do
		local v245 = p236[v244]
		local v246 = v244 == "elementKey" and 1 or 0.5
		if type(v245) ~= "number" or (v245 < 0 or v245 > v246) then
			continue
		end
		v238[v244] = v245
	end
	for _, v247 in ipairs({ "standard", "raid" }) do
		local v248 = p236[v247]
		local v249 = 0
		local v250
		if type(v248) == "table" then
			v250 = #v248 == 4
		else
			v250 = false
		end
		if v250 then
			for v251 = 1, 4 do
				local v252 = v248[v251]
				if type(v252) ~= "number" or (v252 ~= v252 or (v252 < 0 or v252 > 1)) then
					v250 = false
					break
				end
				v249 = v249 + v252
			end
		end
		if not v250 then
			continue
		end
		local v253 = v249 - 1
		if math.abs(v253) >= 1e-6 then
			continue
		end
		v238[v247] = v_u_1.DeepCopy(v248)
	end
	return v238
end
function v_u_27.CrestDrops(p254, p255, p256) -- name: CrestDrops
	-- upvalues: (copy) v_u_1
	local v257 = p255.crestRolls or 0
	if v257 <= 0 then
		return 0
	end
	p255.crestRolls = nil
	if not v_u_1.CrestDropModes[p255.mode] or p255.tutorialDrill then
		return 0
	end
	local v258 = 0
	for _ = 1, v257 do
		if p256:NextNumber() >= v_u_1.CrestDropChance then
			continue
		end
		v258 = v258 + 1
	end
	if v258 > 0 then
		p254.crestTokens = p254.crestTokens + v258
		p254.revision = p254.revision + 1
		p255.crestLoot = (p255.crestLoot or 0) + v258
		if p255.Event then
			p255:Event("crest_drop", nil, nil, v258)
		end
	end
	return v258
end
function v_u_27.StoryDrops(p259, p260, p261, p262) -- name: StoryDrops
	-- upvalues: (copy) v_u_1, (copy) v_u_27
	if p260.mode ~= "story" or not p260.pendingStoryKills then
		return false
	end
	local v263 = p260.pendingStoryKills
	p260.pendingStoryKills = nil
	local v264 = false
	for _, v265 in ipairs(v263) do
		if not v265.rolled then
			v265.rolled = true
			v265.item = v_u_1.StoryAtlas.Roll(p260.stage, v265.role, p260.diff, p262 or v_u_1.GearDropDefaults, v_u_1.DropMultiplier(p259), p261)
		end
		if not v265.item then
			continue
		end
		local v266, _, v267, v268 = v_u_27.AddGear(p259, v265.item, p261)
		local v269 = {}
		local v270
		if v266 then
			v270 = v266.uid
		else
			v270 = v266
		end
		v269.gear = v270
		v269.gearDef = v265.item
		v269.gearGrade = v266 and v_u_1.Grade(v266.q) or v267.grade
		if v266 then
			local v271 = v266.q * 100
			v266 = math.floor(v271)
		end
		v269.quality = v266
		v269.stored = v268 or false
		local v272
		if v267 then
			v272 = v267.gems
		else
			v272 = v267
		end
		v269.salvage = v272
		if v267 then
			v267 = v267.reason
		end
		v269.saleReason = v267
		v269.enemy = v265.id
		p260.storyLoot = p260.storyLoot or {}
		local v273 = p260.storyLoot
		table.insert(v273, v269)
		p260:Event("story_drop", nil, nil, 0, v269)
		v264 = true
	end
	if v264 then
		p259.revision = p259.revision + 1
	end
	return v264
end
function v_u_27.GearDropDefinition(p274, p275, p276, p277) -- name: GearDropDefinition
	-- upvalues: (copy) v_u_1
	if p274.mode == "story" then
		return nil
	end
	local v278, v279 = v_u_1.GearDropOdds(p274, p276, p277)
	if v278 <= p275:NextNumber() then
		return nil
	end
	local v280 = p275:NextNumber()
	local v281 = #v279
	local v282 = 0
	for v283 = 1, #v279 do
		v282 = v282 + v279[v283]
		if v280 >= v282 then
			continue
		end
		v281 = v283
	end
	local v284 = v_u_1.LootKey(p274)
	local v285 = v_u_1.DropPool(v281, v284, p274.diff)
	if not v284 and v281 == 1 then
		return v_u_1.StoryAtlas.PickStarter(v285, p275)
	end
	if v285 and #v285 > 0 then
		return v285[p275:NextInteger(1, #v285)]
	end
end
function v_u_27.ClaimSecretTrial(p286, p287, p288) -- name: ClaimSecretTrial
	-- upvalues: (copy) v_u_1, (copy) v_u_27, (copy) v_u_37
	if p287.mode ~= "infinite" or p287.pendingSecretReward ~= true then
		return false
	end
	p287.pendingSecretReward = nil
	p286.gems = p286.gems + v_u_1.EarnBlue(p286, v_u_1.SecretTrial.reward)
	v_u_27.Count(p286, "secretBosses", 1)
	p286.revision = p286.revision + 1
	if p288 and p288:NextNumber() < v_u_1.SecretTreasureRate(p286) then
		local v289 = v_u_37(v_u_1.SecretTrial.loot, p288).id
		local v290, _, v291, v292 = v_u_27.AddGear(p286, v289, p288)
		if p287.Event then
			local v293 = "secret_loot"
			local v294 = nil
			local v295 = nil
			local v296 = 0
			local v297 = {}
			local v298
			if v290 then
				v298 = v290.uid
			else
				v298 = v290
			end
			v297.gear = v298
			v297.gearDef = v289
			v297.stored = v292
			v297.gearGrade = v290 and v_u_1.Grade(v290.q) or v291.grade
			if v291 then
				v291 = v291.gems
			end
			v297.salvage = v291
			p287:Event(v293, v294, v295, v296, v297)
		end
	end
	return true
end
local function v_u_310(p299, p300, p301) -- name: awardBond
	-- upvalues: (copy) v_u_1
	local v302 = v_u_1.BondTarget(p299, p300)
	if v302 and p301 > 0 then
		local v303 = p299.heroes[v302]
		local v304 = v303.bond * 30
		local v305 = v303.bondXp or 0
		local v306 = v304 - 1
		local v307 = math.clamp(v305, 0, v306)
		local v308 = v304 - v307
		local v309 = math.min(p301, v308)
		v303.bondXp = v307 + v309
		p301 = p301 - v309
		if v304 <= v303.bondXp then
			v303.bondXp = 0
			v303.bond = v303.bond + 1
			p299.gems = p299.gems + v_u_1.EarnBlue(p299, v303.bond * 100)
			if v303.bond == 6 or v303.bond == 9 then
				p299.egg = p299.egg + 3
			end
		end
		if p299.settings.autoBond then
			p299.bondFocus = v302
		end
		v302 = v303.bond == 10 and p299.settings.autoBond and v_u_1.BondTarget(p299, p300)
		if v302 then
			p299.bondFocus = v302
		end
		if p299.settings.autoBond or v303.bond ~= 10 then
			continue
		end
	end
end
function v_u_27.KitchenTick(p311, p312) -- name: KitchenTick
	-- upvalues: (copy) v_u_1
	if v_u_1.ActiveDish(p311, p312) then
		return false
	end
	local v313 = p311.food ~= nil
	p311.food = nil
	local v314 = v_u_1.RecipeById[p311.autoKitchen]
	if v314 and v_u_1.HasPass(p311, "autokitchen") then
		if (p311.foods[v314.id] or 0) > 0 then
			local v315 = p311.foods
			local v316 = v314.id
			v315[v316] = v315[v316] - 1
		elseif p311.ingredients >= v314.cost then
			p311.ingredients = p311.ingredients - v314.cost
		else
			v314 = nil
		end
		if v314 then
			p311.food = {
				["id"] = v314.id,
				["untilAt"] = p312 + 3600
			}
			v313 = true
		end
	end
	if v313 then
		p311.now = p312
	end
	return v313
end
local v_u_317 = 1
function v_u_27.SetRewardScale(p318) -- name: SetRewardScale
	-- upvalues: (ref) v_u_317
	v_u_317 = (type(p318) ~= "number" or (p318 <= 0 or (p318 >= 10 or not p318))) and 1 or p318
end
function v_u_27.CountTrialCombat(p319, p320, p321, p322) -- name: CountTrialCombat
	-- upvalues: (copy) v_u_27
	if p320 > 0 then
		v_u_27.Count(p319, "kills", p320)
	end
	if p321 > 0 then
		v_u_27.Count(p319, "specials", p321)
	end
	if p322 then
		v_u_27.Count(p319, "waves", 1)
		v_u_27.Count(p319, "bosses", 1)
	end
end
function v_u_27.RiftReward(p323, p324, p325, p326, p327) -- name: RiftReward
	-- upvalues: (copy) v_u_1, (ref) v_u_317, (copy) v_u_27, (copy) v_u_310
	local v328 = v_u_1.DungeonTiers[2]
	p323.now = p326
	local v329 = p327 and v_u_1.RiftGems(p324.level) or v_u_1.RiftGems(p324.level, p324.wave)
	local v330 = v_u_1.BattleGems(p323, v329, p325 or 0, v_u_317, p323.now or os.time(), true)
	p323.gems = p323.gems + v330
	if p327 then
		p323.ore = p323.ore + v328.ore
		p323.crestTokens = p323.crestTokens + v328.crest
	else
		p323.ore = p323.ore + (p324.waveBoss and v_u_1.WaveOre.boss or v_u_1.WaveOre.regular)
		v_u_27.Count(p323, "waves", 1)
		if p324.waveBoss then
			v_u_27.Count(p323, "bosses", 1)
		end
		v_u_27.AwardXP(p323, p324.team, 20 + p324.wave * 2, "dungeon", p324.wave)
		v_u_310(p323, p324.team, p324.waveBoss and 2 or 1)
	end
	p323.revision = p323.revision + 1
	return v330
end
function v_u_27.RewardWave(p331, p332, p333, p334, p335) -- name: RewardWave
	-- upvalues: (copy) v_u_1, (copy) v_u_27, (ref) v_u_317, (copy) v_u_310
	if v_u_1.Winter and (p332.mode == "infinite" or p332.mode == "story") then
		require(script.Parent.WinterState).count(p331, os.time(), 1, 0, 0, 0)
	end
	if p332.mode == "guild" or p332.mode == "world" then
		return {
			["gems"] = 0,
			["ore"] = 0
		}
	end
	if p332.mode == "raid" then
		v_u_27.Count(p331, "waves", 1)
		v_u_27.Count(p331, "bosses", 1)
		v_u_27.AwardXP(p331, p332.team, 50)
		return {
			["gems"] = 0,
			["ore"] = 0,
			["elementKey"] = false
		}
	end
	if p332.mode == "rush" then
		v_u_27.Count(p331, "waves", 1)
		v_u_27.Count(p331, "bosses", 1)
		v_u_27.AwardXP(p331, p332.team, 20 + p332.wave * 2)
		local v336 = v_u_27.GearDropDefinition(p332, p333, p334, v_u_1.DropMultiplier(p331))
		local v337, v338, v339
		if v336 then
			local v340
			v337, v340, v338, v339 = v_u_27.AddGear(p331, v336, p333)
		else
			v337 = nil
			v338 = nil
			v339 = nil
		end
		if v337 then
			p332.rushLoot = p332.rushLoot or {}
			local v341 = p332.rushLoot
			local v342 = v_u_1.DeepCopy
			table.insert(v341, v342(v337))
		end
		local v343 = {
			["gems"] = 0,
			["ore"] = 0,
			["rushPile"] = nil,
			["gear"] = nil,
			["gearDef"] = nil,
			["gearGrade"] = nil,
			["stored"] = nil,
			["salvage"] = nil,
			["saleGems"] = nil,
			["rushPile"] = p332.rushPile or v_u_1.Rush.Pile(p332.cleared)
		}
		local v344
		if v337 then
			v344 = v337.uid
		else
			v344 = v337
		end
		v343.gear = v344
		v343.gearDef = v336
		local v345 = v337 and v_u_1.Grade(v337.q)
		if not v345 then
			if v338 then
				v345 = v338.grade
			else
				v345 = v338
			end
		end
		v343.gearGrade = v345
		v343.stored = v339
		local v346
		if v338 then
			v346 = v338.reason
		else
			v346 = v338
		end
		v343.salvage = v346
		if v338 then
			v338 = v338.gems
		end
		v343.saleGems = v338
		return v343
	end
	local v347 = p332.wave
	local v348 = p332.waveBoss == true
	local v349
	if p332.mode == "infinite" then
		v349 = v_u_1.PetSkins.EarnWave(p331, p333)
	else
		v349 = false
	end
	local v350 = v_u_1.WaveGems(p332)
	local v351 = v_u_1.BattleGems(p331, v350, p335 or 0, v_u_317, p331.now or os.time(), true)
	p331.gems = p331.gems + v351
	p331.ingredients = p331.ingredients + p333:NextInteger(1, 3)
	p331.fragments = p331.fragments + p333:NextInteger(1, 3)
	v_u_27.Count(p331, "waves", 1)
	if v348 then
		v_u_27.Count(p331, "bosses", 1)
	end
	local v352 = 20 + v347 * 2
	if p332.mode == "story" and (p331.story[p332.diff .. ":" .. p332.stage] or 0) > 0 then
		v352 = v_u_1.StoryReplayXP(p332.stage, p332.diff, v352)
	end
	v_u_27.AwardXP(p331, p332.team, v352, p332.mode, v347)
	if p332.mode == "infinite" then
		local v353 = p331.best
		p331.best = math.max(v353, v347)
		p331.wave = v_u_1.NextInfiniteWave(p331.settings, v347)
		p332.committedWave = p331.wave
	end
	local v354 = p333:NextNumber() < v_u_1.PetEggDropChance
	if v354 then
		p331.egg = p331.egg + 1
	end
	v_u_310(p331, p332.team, v348 and 2 or 1)
	local v355 = v_u_27.GearDropDefinition(p332, p333, p334, v_u_1.DropMultiplier(p331))
	local v356, v357, v358
	if v355 then
		local v359
		v356, v359, v357, v358 = v_u_27.AddGear(p331, v355, p333)
	else
		v357 = nil
		v358 = nil
		v356 = nil
	end
	local v360
	if p332.mode == "infinite" then
		v360 = p333:NextNumber() < ((p334 or v_u_1.GearDropDefaults).elementKey or v_u_1.GearDropDefaults.elementKey)
	else
		v360 = false
	end
	if v360 then
		p331.elementKeys = (p331.elementKeys or 0) + 1
	end
	local v361 = v348 and v_u_1.WaveOre.boss or v_u_1.WaveOre.regular
	if p332.mode == "story" then
		local v362 = p332.diff .. ":" .. p332.stage
		v361 = v_u_1.StoryWaveOre((p331.story[v362] or 0) == 0, v348)
	elseif p332.mode == "infinite" then
		local v363 = p334 and p334.infiniteOre or v_u_1.GearDropDefaults.infiniteOre
		if v348 then
			if v363.lateWave <= v347 then
				v361 = p333:NextInteger(v363.lateMin, v363.lateMax)
			else
				v361 = p333:NextInteger(v363.bossMin, v363.bossMax)
			end
		else
			v361 = v363.normal
		end
	end
	p331.ore = p331.ore + v361
	local v364 = v361 + (v357 and (v357.ore or 0) or 0)
	if p332.mode == "dungeon" or (p332.mode == "arena" or (p332.mode == "element" or (p332.mode == "story" or p332.mode == "infinite"))) then
		local v365 = p332.modeLoot or {
			["gems"] = 0,
			["ore"] = 0,
			["eggs"] = 0,
			["keys"] = 0,
			["skins"] = 0,
			["sold"] = 0,
			["gear"] = nil,
			["gear"] = {}
		}
		p332.modeLoot = v365
		v365.gems = v365.gems + (v351 + (v357 and (v357.gems or 0) or 0))
		v365.ore = v365.ore + v364
		if v354 then
			v365.eggs = v365.eggs + 1
		end
		if v360 then
			v365.keys = v365.keys + 1
		end
		if v349 then
			v365.skins = v365.skins + 1
		end
		if v357 then
			v365.sold = v365.sold + 1
		end
		if v356 then
			local v366 = v365.gear
			local v367 = {
				["def"] = v356.def,
				["grade"] = v_u_1.Grade(v356.q),
				["stored"] = v358,
				["uid"] = v356.uid
			}
			table.insert(v366, v367)
			if #v365.gear > 40 then
				table.remove(v365.gear, 1)
			end
		end
	end
	local v368 = {
		["egg"] = v354,
		["gems"] = v351 + (v357 and (v357.gems or 0) or 0),
		["ore"] = v364,
		["elementKey"] = v360 == true,
		["skinToken"] = v349 == true,
		["stored"] = v358 == true
	}
	local v369
	if v357 then
		v369 = v357.reason or nil
	else
		v369 = nil
	end
	v368.salvage = v369
	local v370
	if v357 then
		v370 = v357.gems
	else
		v370 = v357
	end
	v368.saleGems = v370
	local v371
	if v356 then
		v371 = v356.uid or nil
	else
		v371 = nil
	end
	v368.gear = v371
	v368.gearDef = v355
	local v372 = v356 and v_u_1.Grade(v356.q)
	if v372 then
		v357 = v372
	elseif v357 then
		v357 = v357.grade
	end
	v368.gearGrade = v357
	return v368
end
function v_u_27.RewardResult(p373, p374, p375, p376) -- name: RewardResult
	-- upvalues: (copy) v_u_1, (ref) v_u_317, (copy) v_u_27
	if v_u_1.Winter and (p374.mode == "story" and p374.win) then
		require(script.Parent.WinterState).count(p373, os.time(), 0, 0, 0, 1)
	end
	local v377 = {
		["gems"] = 0,
		["ore"] = 0,
		["crestDrops"] = nil,
		["modeLoot"] = nil,
		["crestDrops"] = p374.crestLoot or 0
	}
	local v378 = p374.modeLoot
	if v378 then
		v378 = v_u_1.DeepCopy(p374.modeLoot)
	end
	v377.modeLoot = v378
	if p374.mode == "arena" then
		if p374.arenaSettled then
			return v377
		end
		p374.arenaSettled = true
		local v379 = p373.arenaTokens or 0
		local v380 = p374.win and 10 or 2
		local v381 = 99999 - v379
		local v382 = math.max(0, v381)
		v377.arenaTokens = math.min(v380, v382)
		p373.arenaTokens = v379 + v377.arenaTokens
	end
	if p374.mode == "story" then
		v377.storyLoot = v_u_1.DeepCopy(p374.storyLoot or {})
	end
	if p374.mode ~= "rush" then
		if p374.win then
			if p374.mode == "story" then
				local v383 = p374.diff .. ":" .. p374.stage
				local v384 = 0
				for _, v385 in ipairs(p374.units) do
					if v385.side ~= 1 or (v385.summoned or v385.hp <= 0) then
						continue
					end
					v384 = v384 + 1
				end
				local v386 = #p374.team <= v384 and 3 or (v384 >= 2 and 2 or 1)
				local v387 = p373.story[v383] or 0
				p373.story[v383] = math.max(v387, v386)
				v377.firstClear = v387 == 0
				local v388 = v_u_1.StoryBonus(p374.stage, p374.diff, v377.firstClear, p373)
				if not v377.firstClear then
					p373.storyRepeats = p373.storyRepeats or {}
					p373.storyRepeats[v383] = v388.step
				end
				if v388.count > 0 then
					v377.scroll = v388
				else
					v377.scrollIn = v388.nextIn - 1
				end
				v377.smallScrolls = v388.kind == "s" and (v388.count or 0) or 0
				local v389 = v388.gems
				local v390 = v388.ore
				local v391 = v_u_1.BattleGems(p373, v389, p376 or 0, v_u_317, p373.now or os.time(), true)
				v377.gems = v377.gems + v391
				v377.ore = v377.ore + v390
				p373.gems = p373.gems + v391
				p373.ore = p373.ore + v390
				local v392 = p373.scrolls
				local v393 = v388.kind
				v392[v393] = v392[v393] + v388.count
				local v394 = p374.stage / 5
				local v395 = math.ceil(v394)
				local v396 = true
				for v397 = (v395 - 1) * 5 + 1, v395 * 5 do
					if (p373.story[p374.diff .. ":" .. v397] or 0) >= 3 then
						continue
					end
					v396 = false
				end
				local v398 = p374.diff .. ":" .. v395
				if v396 and not p373.storyRewards[v398] then
					p373.storyRewards[v398] = true
					p373.egg = p373.egg + 1
					v377.egg = 1
				end
				v377.stars = v386
				local v399, v400 = v_u_1.NextStoryStage(p373, p374.diff, p374.stage)
				if v400 then
					v377.nextStory = {
						["diff"] = v399,
						["stage"] = v400
					}
				end
			elseif p374.mode == "raid" then
				local v401 = v_u_1.RaidDifficulty(p374.diff) or v_u_1.RaidDifficulties[1]
				local v402 = v_u_1.Raid.Gems(p374.raidHero, v401)
				if p374.raidGemPercent then
					v377.raidGemPercent = p374.raidGemPercent
					local v403 = v402 * p374.raidGemPercent / 100
					v402 = math.round(v403)
				end
				local v404 = v401.ore
				local v405 = v_u_1.BattleGems(p373, v402, p376 or 0, v_u_317, p373.now or os.time(), true)
				v377.gems = v377.gems + v405
				v377.ore = v377.ore + v404
				p373.gems = p373.gems + v405
				p373.ore = p373.ore + v404
				local v406 = v_u_1.RaidScroll(p374.diff)
				local v407 = p373.scrolls
				local v408 = v406.kind
				v407[v408] = v407[v408] + v406.count
				v377.scroll = v406
				v_u_27.Count(p373, "raids", 1)
				v377.medals = {}
				v377.medalRate = v401.medalRate
				for _, v409 in ipairs((v_u_1.RaidBosses[p374.raidHero] or v_u_1.RaidBosses.shadow).medals) do
					if p375:NextNumber() >= v401.medalRate then
						continue
					end
					p373.medals[v409] = (p373.medals[v409] or 0) + 1
					local v410 = v377.medals
					table.insert(v410, v409)
				end
				local v411 = v_u_27.GearDropDefinition(p374, p375, p374.dropRules, v_u_1.DropMultiplier(p373))
				if v411 then
					local v412, _, v413, v414 = v_u_27.AddGear(p373, v411, p375)
					v377.gear = v412 and { v_u_1.DeepCopy(v412) } or {}
					v377.stored = v414
					v377.salvage = v413
				end
			elseif p374.mode == "element" then
				local v415 = p374.element
				if p374.elementSettled or not v_u_1.ElementBosses[v415] then
					return v377
				end
				p374.elementSettled = true
				local v416 = v_u_1.BossGems.element
				local v417 = v_u_1.WinOre.element
				local v418 = v_u_1.BattleGems(p373, v416, p376 or 0, v_u_317, p373.now or os.time(), true)
				v377.gems = v377.gems + v418
				v377.ore = v377.ore + v417
				p373.gems = p373.gems + v418
				p373.ore = p373.ore + v417
				v377.crest = 10
				p373.crestTokens = p373.crestTokens + 10
				p373.elementWins[v415] = (p373.elementWins[v415] or 0) + 1
				p373.elementTotals[v415] = (p373.elementTotals[v415] or 0) + 1
				v377.elementProgress = v_u_1.ElementRelicProgress(p373, v415)
			elseif p374.mode == "dungeon" then
				if v_u_1.UD1Studio and p374.diff == 2 and (p374.cleared or (p374.wave or 0)) >= 20 then
					local v419 = require(script.Parent.UD1TrialStore).state
					local v420 = (p373.now or os.time()) / 86400
					v419(p373, (math.floor(v420))).hard = true
				end
				local v421 = v_u_1.DungeonTiers[p374.diff or 1] or v_u_1.DungeonTiers[1]
				local v422 = v421.gems
				local v423 = v421.ore
				local v424 = v_u_1.BattleGems(p373, v422, p376 or 0, v_u_317, p373.now or os.time(), true)
				v377.gems = v377.gems + v424
				v377.ore = v377.ore + v423
				p373.gems = p373.gems + v424
				p373.ore = p373.ore + v423
				v377.egg = v421.egg
				v377.crest = v421.crest
				p373.egg = p373.egg + v421.egg
				p373.crestTokens = p373.crestTokens + v421.crest
			elseif p374.mode ~= "guild" and p374.mode == "arena" then
				p373.rating = p373.rating + 25
				local v425 = v_u_1.ArenaWinGems
				local v426 = v_u_1.WinOre.arena
				local v427 = v_u_1.BattleGems(p373, v425, p376 or 0, v_u_317, p373.now or os.time(), true)
				v377.gems = v377.gems + v427
				v377.ore = v377.ore + v426
				p373.gems = p373.gems + v427
				p373.ore = p373.ore + v426
			end
		elseif p374.mode == "arena" then
			local v428 = p373.rating - 15
			p373.rating = math.max(0, v428)
		elseif p374.mode == "infinite" then
			p373.wave = 1
		end
		if p374.mode == "world" then
			return p374.worldEarned or {
				["gems"] = 0,
				["ore"] = 0,
				["bags"] = 0,
				["crest"] = 0
			}
		end
		p373.revision = p373.revision + 1
		return v377
	end
	if p374.rushSettled then
		return v377
	end
	local v429 = p374.cleared or 0
	local v430 = math.clamp(v429, 0, 10)
	local v431 = p374.rushRules or v_u_1.Rush.Defaults
	local v432 = v_u_1.Rush.Pile(v430)
	local v433
	if p374.win and v432 then
		v433 = v432
	else
		local v434 = v432 * v431.loseKeep
		v433 = math.floor(v434)
	end
	local v435 = v_u_1.BattleGems(p373, v433, p376 or 0, v_u_317, p373.now or os.time(), true)
	v377.gems = v377.gems + v435
	v377.ore = v377.ore + 0
	p373.gems = p373.gems + v435
	p373.ore = p373.ore + 0
	v377.rushPile = v432
	v377.gear = v_u_1.DeepCopy(p374.rushLoot or {})
	v377.kept = p374.win and 1 or v431.loseKeep
	local v436 = p373.stats
	local v437 = p373.stats.rushBest or 0
	v436.rushBest = math.max(v437, v430)
	if p374.win and (v430 == 10 and not p374.banked) then
		if p374.time and (p374.time > 0 and p374.time < 1800) then
			local v438 = p374.time * 1000 + 0.5
			local v439 = math.floor(v438)
			v377.runMs = v439
			if not p373.stats.rushMs or v439 < p373.stats.rushMs then
				p373.stats.rushMs = v439
				v377.personalBest = true
			end
		end
		if not p373.rushCleared then
			local v440 = v_u_1.Rush.FirstClearGems
			local v441 = v_u_1.BattleGems(p373, v440, p376 or 0, v_u_317, p373.now or os.time(), true)
			v377.gems = v377.gems + v441
			v377.ore = v377.ore + 200
			p373.gems = p373.gems + v441
			p373.ore = p373.ore + 200
			p373.crestTokens = p373.crestTokens + 10
			p373.rushCleared = true
			v377.firstClear = true
			v377.crest = 10
		end
		p373.beastEgg = p373.beastEgg + 1
		v377.beastEgg = 1
	end
	local v442 = p373.rushReady or 0
	local v443 = (p374.rushStartedAt or p373.now) + v431.cooldown
	p373.rushReady = math.max(v442, v443)
	p374.rushSettled = true
	p373.revision = p373.revision + 1
	return v377
end
function v_u_27.GrantReceipt(p444, p445, p446) -- name: GrantReceipt
	-- upvalues: (copy) v_u_3
	return v_u_3.Receipt(p444, p445, p446)
end
local v_u_447 = {}
local function v_u_462(p448, p449, p450, p451) -- name: grantHunter
	-- upvalues: (copy) v_u_1, (copy) v_u_447
	local v452 = v_u_1.IsDivine(p449)
	local v453 = not v452
	if v453 then
		p451 = v453
	elseif p451 then
		p451 = p449 == "kangwoo"
	end
	if not p451 then
		error("SEALED DIVINE REQUIRED", 0)
	end
	local v454 = v_u_1.Heroes[p449].r
	local v455 = p448.heroes[p449]
	local v456 = v455 == nil
	local v457 = nil
	if v456 then
		local v458
		if v452 then
			v458 = p448.kangwooProgress
		else
			v458 = v452
		end
		p448.heroes[p449] = {
			["level"] = nil,
			["xp"] = 0,
			["grade"] = 0,
			["awake"] = false,
			["gear"] = nil,
			["crest"] = nil,
			["bond"] = nil,
			["bondXp"] = nil,
			["level"] = v452 and 80 or 1,
			["gear"] = { "", "" },
			["crest"] = v458 and (v458.crest or "") or "",
			["bond"] = v458 and (v458.bond or 1) or 1,
			["bondXp"] = v458 and (v458.bondXp or 0) or 0
		}
		if v458 then
			p448.kangwooProgress = nil
		end
	elseif v455.grade + (v455.copies or 0) < 5 then
		if p450 and v455 == p450.heroes[p449] then
			v455 = table.clone(v455)
			p448.heroes[p449] = v455
		end
		v455.copies = (v455.copies or 0) + 1
	else
		local v459
		if p450 then
			v459 = v_u_447[p449]
		else
			v459 = p450
		end
		if v454 >= 4 then
			p448.mythicTokens = p448.mythicTokens + 1
		else
			p448.gems = p448.gems + (10 + v454 * 10)
		end
		if v459 and (v459.grade == v455.grade and (v459.copies == (v455.copies or 0) and v459.r == v454)) then
			return v459
		end
		if v454 >= 4 then
			v457 = "+1 MYTHIC TOKEN"
		else
			v457 = "+" .. 10 + v454 * 10 .. " GEMS"
		end
	end
	if not (p450 and v457) then
		return {
			["key"] = p449,
			["new"] = v456,
			["r"] = v454,
			["grade"] = p448.heroes[p449].grade,
			["copies"] = p448.heroes[p449].copies or 0,
			["refund"] = v457
		}
	end
	local v460 = v455.copies or 0
	local v461 = table.freeze({
		["key"] = nil,
		["new"] = false,
		["r"] = nil,
		["grade"] = nil,
		["copies"] = nil,
		["refund"] = nil,
		["key"] = p449,
		["r"] = v454,
		["grade"] = v455.grade,
		["copies"] = v460,
		["refund"] = v457
	})
	v_u_447[p449] = v461
	return v461
end
local function v_u_466(p463, p464, p465) -- name: summonHunter
	-- upvalues: (copy) v_u_1, (copy) v_u_462
	if not v_u_1.SealedHunter(p464) then
		return v_u_462(p463, p464, p465)
	end
	p463.fighterItems = p463.fighterItems or {}
	p463.fighterItems[p464] = (p463.fighterItems[p464] or 0) + 1
	return {
		["key"] = nil,
		["r"] = nil,
		["sealed"] = true,
		["new"] = false,
		["grade"] = 0,
		["copies"] = 0,
		["key"] = p464,
		["r"] = v_u_1.Heroes[p464].r
	}
end
function v_u_27.ResealSessionError(p467, p468) -- name: ResealSessionError
	if p467.tradeRoom then
		return "FINISH OR CANCEL THE TRADE FIRST"
	elseif p468 == "base" then
		if p467.raidRoom or (p467.raidShared or (p467.raidPriorBattle or (p467.rift or p467.isDuelGuest))) then
			return "FINISH BATTLE OR LEAVE PARTY FIRST"
		end
		local v469 = p467.b
		if v469 and not v469.done then
			if v469.mode ~= "infinite" or table.find(v469.team or {}, "kangwoo") then
				return "FINISH BATTLE OR LEAVE PARTY FIRST"
			end
			for _, v470 in ipairs(v469.units or {}) do
				if v470.side ~= 1 or v470.key ~= "kangwoo" then
					continue
				end
				return "FINISH BATTLE OR LEAVE PARTY FIRST"
			end
		end
	end
end
v_u_27.LegacyCodes = table.freeze({
	["FIRSTGATE"] = true,
	["RELEASE"] = true,
	["UPD05"] = true,
	["THANKFOR20PLAYER"] = true,
	["THANKYOU100PLAYERS"] = true,
	["FIXBUG"] = true,
	["FIXBUG2"] = true,
	["SORRYFORRESTARTS"] = true,
	["CRESTBOOST"] = true,
	["UPDATE1"] = true,
	["UPDATE2"] = true,
	["SORRYFORBUG"] = true
})
local function v_u_921(p_u_471, p472, p473, p474, p475, p476, p477) -- name: execute
	-- upvalues: (copy) v_u_1, (copy) v_u_27, (copy) v_u_179, (copy) v_u_40, (copy) v_u_462, (copy) v_u_466, (copy) v_u_2, (copy) v_u_4, (copy) v_u_184, (copy) v_u_235, (copy) v_u_37, (copy) v_u_5, (copy) v_u_3
	if p472 == "Winter" and v_u_1.Winter then
		return require(script.Parent.WinterState).apply(v_u_1, v_u_27, p_u_471, p473, p474, v_u_179, v_u_40, p475)
	end
	if p472 == "RiftTitle" then
		local v478 = ({
			["spore"] = "Sporebreaker",
			["eclipse"] = "Eclipse Breaker"
		})[p473.frame]
		local v479 = v_u_1.UD1Studio
		if v479 then
			if v478 then
				v479 = p_u_471.rift.titles[p473.frame]
			else
				v479 = v478
			end
		end
		if not v479 then
			error("TITLE LOCKED", 0)
		end
		p_u_471.title = v478
		return {
			["message"] = v478
		}
	end
	if p472 == "RiftBuy" or (p472 == "RiftHatch" or p472 == "RiftPick") then
		return require(script.Parent.UD1TrialStore).apply(v_u_1, v_u_27, p_u_471, p472, p473, p474, v_u_179, v_u_40)
	end
	if p472 == "UD1GearCollect" then
		if not v_u_1.CanTestUD1(p_u_471) then
			error("TEST PROFILE ONLY", 0)
		end
		local v480, v481 = require(script.Parent.UD1Equipment).Collect(v_u_1, v_u_27, p_u_471, p474)
		local v482 = v480 and "UD1 GEAR" or v481
		if not v480 then
			error(v482, 0)
		end
		return v481
	end
	if p472 == "UD1Collect" then
		if not v_u_1.CanTestUD1(p_u_471) then
			error("TEST PROFILE ONLY", 0)
		end
		if not v_u_1.CollectStudioRoster(p_u_471) then
			error("UD1 COLLECTION UNAVAILABLE", 0)
		end
		return {
			["ud1Collected"] = true
		}
	end
	if p472 == "ComboPick" then
		local v483, v484 = v_u_1.SetComboPick(p_u_471, p473)
		local v485 = v484 or "INVALID COMBO"
		if not v483 then
			error(v485, 0)
		end
		return {
			["preset"] = nil,
			["combo"] = true,
			["preset"] = p473.preset
		}
	end
	if p472 == "ResealDivine" then
		local v486 = p473.key
		local v487, v488 = v_u_1.CanResealDivine(p_u_471, v486)
		if not v487 then
			error(v488, 0)
		end
		local v489
		if p473.confirm == true then
			v489 = p473.mode == v488
		else
			v489 = false
		end
		if not v489 then
			error("CONFIRM SEALING THIS DIVINE", 0)
		end
		local v490 = p_u_471.heroes[v486]
		local v491 = p_u_471.fighterItems[v486] or 0
		local v492
		if p473.expected == v491 and p473.grade == v490.grade then
			v492 = p473.copies == (v490.copies or 0)
		else
			v492 = false
		end
		if not v492 then
			error("BAG CHANGED / CHECK YOUR FIGHTERS", 0)
		end
		if v488 == "copy" then
			v490.copies = v490.copies - 1
		else
			if p_u_471.kangwooProgress then
				error("HUNTER CHANGED / CHECK YOUR FIGHTERS", 0)
			end
			p_u_471.kangwooProgress = {
				["bond"] = v490.bond or 1,
				["bondXp"] = v490.bondXp or 0,
				["crest"] = v490.crest or ""
			}
			p_u_471.heroes[v486] = nil
			if p_u_471.bondFocus == v486 then
				p_u_471.bondFocus = v_u_1.BondTarget(p_u_471) or (p_u_471.teams[p_u_471.teamSlot][1] or "shadow")
			end
			for _, v493 in pairs(p_u_471.teamPositions or {}) do
				v493[v486] = nil
			end
			v_u_1.CleanPicks(p_u_471)
		end
		if p_u_471.rosterReserve then
			p_u_471.rosterReserve[v486] = nil
		end
		v_u_27.PrepareRosterSave(p_u_471)
		p_u_471.fighterItems[v486] = v491 + 1
		return {
			["sealed"] = v486,
			["message"] = v488 == "base" and "DIVINE SEALED / CHECK BAG" or "DIVINE COPY SEALED / CHECK BAG"
		}
	end
	if p472 == "DivineSealRead" then
		p_u_471.divineSealNotice = nil
		if p473.wait ~= nil then
			if p473.wait ~= "crest" and (p473.wait ~= "expedition" and p473.wait ~= "infinite") and p473.wait ~= "team" then
				error("INVALID REQUEST", 0)
			end
			p_u_471.divineSealTold = p473.wait
		end
		return {}
	end
	if p472 == "UseFighter" then
		local v494 = not p_u_471.tradePending
		if v494 then
			v494 = not p_u_471.auctionPending
		end
		if not v494 then
			error("COMPLETE YOUR TRANSFER FIRST", 0)
		end
		if not v_u_1.SealedHunter(p473.key) then
			error("SELECT A SEALED HUNTER", 0)
		end
		local v495 = (p_u_471.fighterItems or {})[p473.key] or 0
		local v496
		if v495 > 0 then
			v496 = v495 == p473.expected
		else
			v496 = false
		end
		if not v496 then
			error("BAG CHANGED / CHECK YOUR FIGHTERS", 0)
		end
		local v497 = p_u_471.heroes[p473.key]
		if v497 ~= nil ~= p473.duplicate then
			error("HUNTER CHANGED / CHECK YOUR FIGHTERS", 0)
		end
		if v497 and v497.grade + (v497.copies or 0) >= 5 then
			error("ENOUGH COPIES FOR +5 / KEEP THIS ONE SEALED", 0)
		end
		p_u_471.fighterItems[p473.key] = v495 > 1 and v495 - 1 or nil
		local v498 = v_u_462(p_u_471, p473.key, nil, true)
		if p473.key == "kangwoo" then
			p_u_471.divineSealNotice = nil
		end
		return {
			["bound"] = p473.key,
			["message"] = v498.new and "HUNTER UNLOCKED" or "COPY READY / HUNTERS > GRADE UP"
		}
	end
	if p472 == "ProfilePicture" then
		if not v_u_1.CanProfilePicture(p_u_471, p473.key, p473.skin) then
			error("PORTRAIT NOT UNLOCKED", 0)
		end
		if p473.key == "auto" then
			p_u_471.profileHunter = nil
			p_u_471.profileSkin = nil
		else
			p_u_471.profileHunter = p473.key
			p_u_471.profileSkin = p473.skin
		end
		return {}
	end
	if p472 == "ProfileFrame" then
		if not v_u_1.CanProfileFrame(p_u_471, p473.frame) then
			error("FRAME NOT UNLOCKED", 0)
		end
		p_u_471.profileFrame = p473.frame
		return {}
	end
	if p472 == "HunterLook" then
		local v499 = p473.key
		local v500 = type(v499) == "string" and v_u_1.HunterLooks[p473.key]
		if v500 then
			local v501 = p473.equip
			v500 = type(v501) == "boolean"
		end
		if not v500 then
			error("INVALID SKIN", 0)
		end
		if not p_u_471.heroes[p473.key] then
			error("HUNTER REQUIRED", 0)
		end
		if p473.equip and not v_u_1.CanUseLook(p_u_471, p473.key) then
			error("SKIN PASS REQUIRED", 0)
		end
		p_u_471.hunterLooks = p_u_471.hunterLooks or {}
		p_u_471.hunterLooks[p473.key] = p473.equip or nil
		return {
			["look"] = p473.key
		}
	end
	if p472 == "PetCapsule" then
		return v_u_1.PetSkins.Open(p_u_471, p473, p474)
	end
	if p472 == "PetSkinEquip" then
		return v_u_1.PetSkins.Equip(p_u_471, p473)
	end
	if p472 == "PetSkinHide" then
		return v_u_1.PetSkins.Hide(p_u_471, p473)
	end
	if p472 == "ClaimElementRelic" then
		local v502 = p473.element
		local v503
		if type(v502) == "string" then
			v503 = v_u_1.ElementRelic(v502)
		else
			v503 = false
		end
		if not v503 then
			error("SELECT AN ELEMENT", 0)
		end
		local v504, v505 = v_u_1.ElementRelicProgress(p_u_471, v502)
		if p473.claim ~= v505 then
			error("ELEMENT REWARD ALREADY CLAIMED", 0)
		end
		if v_u_1.ElementRelicCost > v504 then
			error("NOT ENOUGH ELEMENT WINS", 0)
		end
		local v506, _, _, v507 = v_u_27.AddGear(p_u_471, v503.id, p474, {
			["keep"] = true
		})
		if not v506 then
			error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
		end
		p_u_471.elementClaims[v502] = v505
		return {
			["element"] = v502,
			["claim"] = v505,
			["uid"] = v506.uid,
			["def"] = v503.id,
			["stored"] = v507 == true
		}
	end
	if p472 == "OpenWorldBag" and p473.cache == "vorakh" then
		if (p_u_471.vorakhCaches or 0) <= 0 then
			error("NO VORAKH CACHE", 0)
		end
		if not v_u_1.HasGearRoom(p_u_471) then
			error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
		end
		local v508 = v_u_1.WorldEvent.CacheRoll(p474:NextNumber())
		local v509 = {
			["cache"] = "vorakh",
			["drop"] = nil,
			["drop"] = v508
		}
		if v508 == "ore" then
			v509.ore = v_u_1.WorldEvent.VorakhOre
			p_u_471.ore = p_u_471.ore + v509.ore
			v509.message = "VORAKH CACHE / +" .. v509.ore .. " ORE"
		elseif v508 == v_u_1.WorldEvent.VorakhPet.id then
			local v510 = require(script.Parent.EclipsePet).Grant(p_u_471, p474)
			if not v510 then
				error("PET STORAGE FULL", 0)
			end
			v509.pet = v510.uid
			v509.message = "VORAKH CACHE / ECLIPSE WYRM"
		else
			local v511, _, _, v512 = v_u_27.AddGear(p_u_471, v508, p474, {
				["keep"] = true
			})
			if not v511 then
				error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
			end
			v509.gear = v511.uid
			v509.stored = v512 == true
			v509.message = "VORAKH CACHE / " .. v_u_1.GearById[v508].name
		end
		p_u_471.vorakhCaches = p_u_471.vorakhCaches - 1
		return v509
	end
	if p472 == "OpenWorldBag" then
		if (p_u_471.worldBags or 0) <= 0 then
			error("NO WORLD BOSS BAGS", 0)
		end
		local v513 = v_u_1.WorldEvent.BagGear(p474:NextNumber())
		local v514 = v_u_27.AddGear(p_u_471, v513, p474, {
			["keep"] = true
		})
		p_u_471.worldBags = p_u_471.worldBags - 1
		return {
			["gear"] = v514.uid,
			["message"] = "WORLD BOSS BAG / " .. v_u_1.GearById[v513].name
		}
	end
	if p472 == "AutoSell" then
		local v515
		if p473.rarity == "G" or p473.rarity == "R" then
			v517 = p473.grade
			v518 = type(v517) == "string" and p473.grade:match("^[DCBAS]$")
			if v518 then
				v515 = p473.value
				v518 = type(v515) == "boolean"
			end
			if not v518 then
				error("SELECT COMMON THROUGH MYTHIC AND A D-S GRADE", 0)
			end
			p_u_471.autoSell = p_u_471.autoSell or {}
			p_u_471.autoSell[p473.rarity .. ":" .. p473.grade] = p473.value and true or nil
			return {
				["message"] = "NEW DROP AUTO SALVAGE " .. (p473.value and "ON" or "OFF")
			}
		end
		local v516 = p473.rarity
		if type(v516) == "number" and (v516 == v516 and (v516 % 1 == 0 and v516 >= 1)) then
			v518 = v516 <= 4
		else
			v518 = false
		end
		if not v518 then
			if not v518 then
				error("SELECT COMMON THROUGH MYTHIC AND A D-S GRADE", 0)
			end
			p_u_471.autoSell = p_u_471.autoSell or {}
			p_u_471.autoSell[p473.rarity .. ":" .. p473.grade] = p473.value and true or nil
			return {
				["message"] = "NEW DROP AUTO SALVAGE " .. (p473.value and "ON" or "OFF")
			}
		end
		local v517 = p473.grade
		local v518 = type(v517) == "string" and p473.grade:match("^[DCBAS]$")
		if v518 then
			v515 = p473.value
			v518 = type(v515) == "boolean"
		end
		if not v518 then
			error("SELECT COMMON THROUGH MYTHIC AND A D-S GRADE", 0)
		end
		p_u_471.autoSell = p_u_471.autoSell or {}
		p_u_471.autoSell[p473.rarity .. ":" .. p473.grade] = p473.value and true or nil
		return {
			["message"] = "NEW DROP AUTO SALVAGE " .. (p473.value and "ON" or "OFF")
		}
	else
		if p472 == "StarterSummon" then
			local v519 = p_u_471.onboarding and not p_u_471.onboarding.rolled
			if v519 then
				v519 = not p_u_471.onboarding.done
			end
			if not v519 then
				error("STARTER SUMMON ALREADY CLAIMED", 0)
			end
			local v520 = {}
			local v521 = 0
			local v522 = false
			local v523 = {}
			for v524 = 1, 10 do
				local v525 = p474:NextNumber() * 100
				local v526 = 1
				for v527, v528 in ipairs(v_u_1.SummonTiers[1].weights) do
					v525 = v525 - v528
					if v525 > 0 then
						continue
					end
					v526 = v527
				end
				local v529 = p474:NextNumber() * 100 < v_u_1.SummonTiers[1].secret and 5 or v526
				if v524 == 10 and not v522 then
					v529 = math.max(2, v529)
				end
				local v530 = {}
				for _, v531 in ipairs(v_u_1.HeroOrder) do
					if v_u_1.Heroes[v531].r ~= v529 or v_u_1.Heroes[v531].limited then
						continue
					end
					table.insert(v530, v531)
				end
				local v532 = v530[p474:NextInteger(1, #v530)]
				if v524 <= 4 and v520[v532] then
					local v533 = {}
					for _, v534 in ipairs(v_u_1.HeroOrder) do
						if v520[v534] or (v_u_1.Heroes[v534].r ~= v529 or v_u_1.Heroes[v534].limited) then
							continue
						end
						table.insert(v533, v534)
					end
					if #v533 == 0 then
						for _, v535 in ipairs(v_u_1.HeroOrder) do
							if v520[v535] or v_u_1.Heroes[v535].r > 3 then
								continue
							end
							table.insert(v533, v535)
						end
					end
					v532 = v533[p474:NextInteger(1, #v533)]
					v529 = v_u_1.Heroes[v532].r
				end
				v522 = v522 or v529 >= 2
				if not v520[v532] then
					v520[v532] = true
					v521 = v521 + 1
				end
				table.insert(v523, v532)
				p_u_471.pity = p_u_471.pity + 1
				if v529 ~= 4 then
					break
				end
				p_u_471.pity = 0
			end
			local v536 = {
				["units"] = nil,
				["cost"] = 0,
				["starter"] = true,
				["units"] = {}
			}
			for _, v537 in ipairs(v523) do
				local v538 = v536.units
				local v539 = v_u_466(p_u_471, v537)
				table.insert(v538, v539)
				p_u_471.rolls = p_u_471.rolls + 1
				v_u_27.Count(p_u_471, "summons", 1)
			end
			local v540 = {}
			for v541 in pairs(p_u_471.heroes) do
				if not v_u_1.IsHeroEnabled(v541) then
					continue
				end
				table.insert(v540, v541)
			end
			for v542 = 1, 2 do
				for _, v543 in ipairs(v_u_1.HeroOrder) do
					if #v540 >= 4 then
						break
					end
					if v_u_1.Heroes[v543].r ~= v542 or p_u_471.heroes[v543] then
						continue
					end
					v_u_462(p_u_471, v543)
					table.insert(v540, v543)
				end
			end
			table.sort(v540, function(p544, p545)
				-- upvalues: (ref) v_u_1, (copy) p_u_471
				local v546 = v_u_1.HeroStats(p_u_471, p544).power
				local v547 = v_u_1.HeroStats(p_u_471, p545).power
				if v546 == v547 then
					return p544 < p545
				else
					return v547 < v546
				end
			end)
			for v548 = 1, 6 do
				p_u_471.teams[v548] = {
					v540[1],
					v540[2],
					v540[3],
					v540[4]
				}
			end
			p_u_471.bondFocus = v540[1]
			p_u_471.onboarding.rolled = true
			return v536
		end
		if p472 == "StarterComplete" then
			local v549 = p_u_471.onboarding and p_u_471.onboarding.rolled
			if v549 then
				v549 = not p_u_471.onboarding.done
			end
			if not v549 then
				error("COMPLETE YOUR STARTER SUMMON FIRST", 0)
			end
			if #p_u_471.teams[1] ~= 4 then
				error("A FOUR HUNTER TEAM IS REQUIRED", 0)
			end
			p_u_471.onboarding.done = true
			p_u_471.onboarding.guide = "inspect"
			p_u_471.gems = p_u_471.gems + 500
			return {
				["message"] = "WELCOME / +500 GEMS / YOUR BEST FOUR HUNTERS ARE EQUIPPED"
			}
		end
		if p472 == "TutorialInspect" then
			local v550 = p473.key
			local v551 = v_u_1.IsHeroEnabled(v550)
			if v551 then
				v551 = p_u_471.heroes[v550]
			end
			if not v551 then
				error("SELECT AN OWNED HERO", 0)
			end
			local _ = p_u_471.heroes[v550]
			if not v_u_1.Tutorial.Advance(p_u_471, "inspect") then
				error("OPEN THE CURRENT GUIDE STEP", 0)
			end
			return {
				["message"] = "HUNTER INSPECTED / CLOSE DETAILS TO SET YOUR FORMATION"
			}
		end
		if p472 == "TutorialSkip" then
			if not v_u_1.Tutorial.Active(p_u_471) then
				error("NO ACTIVE GUIDE", 0)
			end
			p_u_471.onboarding.guide = "skipped"
			return {
				["message"] = "GUIDE CLOSED / REPLAY IN MORE > HELP"
			}
		end
		if p472 == "TutorialReplay" then
			local v552 = p_u_471.onboarding
			if v552 then
				v552 = p_u_471.onboarding.done
			end
			if not v552 then
				error("COMPLETE YOUR STARTER SUMMON FIRST", 0)
			end
			if not v_u_1.Tutorial.Active(p_u_471) then
				p_u_471.onboarding.guide = "inspect"
			end
			return {}
		end
		if p472 == "Summon" then
			local v553 = p473.count
			local v554
			if type(v553) == "number" and (v553 == v553 and (v553 % 1 == 0 and v553 >= 1)) then
				v554 = v553 <= 50
			else
				v554 = false
			end
			if v554 then
				v554 = (p473.count == 1 or p473.count == 10) and true or p473.count == 50
			end
			if not v554 then
				error("CHOOSE x1, x10 OR x50", 0)
			end
			local v555 = p473.banner or "standard"
			local v556 = v555 ~= "standard" and v_u_1.LimitedOpen(p475)
			if v556 then
				if v555 == "limited" then
					v556 = p473.expectedEndsAt ~= nil
				else
					v556 = false
				end
			end
			if not v556 then
				error("SUMMON BANNER NOT AVAILABLE", 0)
			end
			local v557 = v_u_1.SummonBannerInfo(v555, p475)
			local v558 = p473.expectedEndsAt
			local v559
			if v558 == nil or v558 == v557.endsAt then
				v559 = true
			else
				local v560 = v557.endsAt
				v559 = v558 == tostring(v560)
			end
			if not v559 then
				error("BANNER ROTATED / CHECK THE NEW FEATURED HUNTERS", 0)
			end
			local v561 = p473.paid == true
			local v562 = p473.free == true
			local v563 = v561 and v_u_2.paidSummon or v_u_1.SummonTiers[v562 and 1 or (p473.tier or 1)]
			if not v563 then
				error("INVALID LUCK TIER", 0)
			end
			local v564 = not v_u_4.checking(p_u_471, p475)
			local v565 = v_u_4.waiting
			if not v564 then
				error(v565, 0)
			end
			local v566 = v_u_4.active(p_u_471, p475)
			if p473.expectedLucky ~= nil and p473.expectedLucky ~= v566 then
				error("LUCKY STATUS CHANGED / REVIEW ODDS", 0)
			end
			if v566 then
				v563 = v_u_4.boost(v563)
			end
			local v567 = v_u_1.SummonPools(v555, p475, v557)
			for v568 = 1, 6 do
				if #v567[v568] > 0 then
					continue
				end
				error("SUMMON BANNER NOT AVAILABLE", 0)
			end
			local v569 = v562 and v_u_1.FreeSummonCount or p473.count
			if v561 then
				local v570
				if p473.count == 10 then
					v570 = not v562
				else
					v570 = false
				end
				if not v570 then
					error("PAID SUMMON IS x10 ONLY", 0)
				end
				if p_u_471.paidGems < v563.cost then
					error("NOT ENOUGH PAID GEMS", 0)
				end
				p_u_471.paidGems = p_u_471.paidGems - v563.cost
			end
			if v562 then
				local v571
				if p473.count == 1 or p473.count == v_u_1.FreeSummonCount then
					v571 = p_u_471.freeAt <= p475
				else
					v571 = false
				end
				if not v571 then
					error("FREE SUMMON IS NOT READY", 0)
				end
				p_u_471.freeAt = p475 + 86400
			elseif not v561 then
				if p_u_471.gems < v563.cost * v569 then
					error("NOT ENOUGH GEMS", 0)
				end
				p_u_471.gems = p_u_471.gems - v563.cost * v569
			end
			local v572 = {
				["units"] = table.create(v569),
				["lucky"] = v566,
				["cost"] = v561 and v563.cost or (v562 and 0 or v563.cost * v569),
				["banner"] = v555
			}
			local v573 = require(script.Parent.NiflheimRates)
			local v574 = false
			for v575 = 1, v569 do
				p_u_471.pity = p_u_471.pity + v563.pity
				local v576 = p474:NextNumber() * 100
				local v577 = v573.rank(v563, p_u_471.pity, v576, p474:NextNumber() * 100)
				if v577 == 4 then
					p_u_471.pity = 0
				else
					v574 = v577 == 6 and true or v574
				end
				local v578 = v567[v577]
				local v579 = v578[p474:NextInteger(1, #v578)]
				v572.units[v575] = v_u_466(p_u_471, v579, p476)
			end
			p_u_471.rolls = p_u_471.rolls + v569
			v_u_27.Count(p_u_471, "summons", v569)
			if v574 then
				p_u_471.lastDivineRoll = p_u_471.rolls
			end
			return v572
		end
		if p472 == "HunterGrade" then
			local v580 = p473.key
			local v581 = v_u_1.IsHeroEnabled(v580)
			if v581 then
				v581 = p_u_471.heroes[v580]
			end
			if not v581 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v582 = p_u_471.heroes[v580]
			local v583
			if v582.grade < 5 then
				v583 = (v582.copies or 0) > 0
			else
				v583 = false
			end
			if not v583 then
				error("NO MATCHING DUPLICATE AVAILABLE", 0)
			end
			local v584
			if p473.grade == v582.grade then
				local v585 = p473.count
				if type(v585) == "number" and (v585 == v585 and (v585 % 1 == 0 and v585 >= 1)) then
					v584 = v585 <= 5
				else
					v584 = false
				end
				if v584 then
					if p473.count <= v582.copies then
						v584 = v582.grade + p473.count <= 5
					else
						v584 = false
					end
				end
			else
				v584 = false
			end
			if not v584 then
				error("GRADE CHANGED / REVIEW HUNTER", 0)
			end
			v582.grade = v582.grade + p473.count
			v582.copies = v582.copies - p473.count
			return {
				["key"] = p473.key,
				["grade"] = v582.grade,
				["message"] = "GRADE +" .. v582.grade .. "  /  BASE HP & ATK +" .. v582.grade * 8 .. "%"
			}
		end
		if p472 == "PaidShop" then
			local v586 = p473.item
			if v586 == "ore" or v586 == "crest" then
				local v587 = p473.count
				local v588
				if type(v587) == "number" and (v587 == v587 and (v587 % 1 == 0 and v587 >= 1)) then
					v588 = v587 <= 100
				else
					v588 = false
				end
				if not v588 then
					error("CHOOSE 1 TO 100 ITEMS", 0)
				end
				local v589 = (v586 == "ore" and 10 or 2) * p473.count
				if v589 > p_u_471.paidGems then
					error("NOT ENOUGH PAID GEMS", 0)
				end
				p_u_471.paidGems = p_u_471.paidGems - v589
				if v586 == "ore" then
					p_u_471.ore = p_u_471.ore + p473.count
				else
					p_u_471.crestTokens = p_u_471.crestTokens + p473.count
				end
			elseif v586 == "hero" then
				local v590 = v_u_1.IsHeroEnabled(p473.key) and not v_u_1.Heroes[p473.key].limited
				if v590 then
					v590 = v_u_1.Heroes[p473.key].r == 4
				end
				if not v590 then
					error("SELECT A MYTHIC HUNTER", 0)
				end
				local v591 = p_u_471.heroes[p473.key]
				if v591 and v591.grade + (v591.copies or 0) >= 5 then
					error("MAX GRADE OR ENOUGH COPIES", 0)
				end
				if p_u_471.paidGems < 8000 then
					error("NEED 8,000 PAID GEMS", 0)
				end
				p_u_471.paidGems = p_u_471.paidGems - 8000
				if v591 then
					v591.grade = v591.grade + 1
				else
					p_u_471.heroes[p473.key] = {
						["level"] = 1,
						["xp"] = 0,
						["grade"] = 0,
						["awake"] = false,
						["gear"] = nil,
						["crest"] = "",
						["bond"] = 1,
						["bondXp"] = 0,
						["gear"] = { "", "" }
					}
				end
			else
				error("SELECT A SHOP ITEM", 0)
			end
			return {
				["message"] = "PURCHASED WITH PAID GEMS"
			}
		end
		if p472 == "Team" then
			local v592 = p473.slot
			local v593
			if type(v592) == "number" and (v592 == v592 and (v592 % 1 == 0 and v592 >= 1)) then
				v593 = v592 <= 4
			else
				v593 = false
			end
			if not v593 then
				error("INVALID TEAM POSITION", 0)
			end
			local v594 = p473.key
			local v595 = v_u_1.IsHeroEnabled(v594)
			if v595 then
				v595 = p_u_471.heroes[v594]
			end
			if not v595 then
				error("SELECT AN OWNED HERO", 0)
			end
			local _ = p_u_471.heroes[v594]
			if v_u_1.Expeditions.Away(p_u_471, p473.key) then
				error("THIS HUNTER IS AWAY ON EXPEDITION", 0)
			end
			local v596 = p473.preset or p_u_471.teamSlot
			if not v_u_1.CanPreset(p_u_471, v596) then
				error("INVALID TEAM PRESET", 0)
			end
			local v597, v598 = v_u_1.Formation(p_u_471, v596)
			local v599 = p473.slot
			local v600 = v598[p473.key]
			if not p473.position and p473.expected == nil then
				local v601 = p_u_471.teams[v596]
				if v601[v599] then
					v599 = v598[v601[v599]]
				elseif v600 then
					v599 = v598[v601[#v601]]
				else
					v599 = 1
					while v597[v599] do
						v599 = v599 + 1
					end
				end
			end
			if p473.expected ~= nil then
				local v602
				if p473.expected == (v597[v599] or "") then
					v602 = p473.from == (v600 or 0)
				else
					v602 = false
				end
				if not v602 then
					error("TEAM CHANGED / SELECT AGAIN", 0)
				end
			end
			if v600 then
				v597[v600] = v597[v599]
			end
			v597[v599] = p473.key
			v_u_1.SetFormation(p_u_471, v596, v597)
			return v596 == p_u_471.teamSlot and (v600 ~= v599 or #v597 == 1) and v_u_1.Tutorial.Advance(p_u_471, "team") and {
				["message"] = "FORMATION SAVED / PRACTICE A SPECIAL NEXT"
			} or {
				["message"] = "TEAM UPDATED FOR THE NEXT BATTLE"
			}
		end
		if p472 == "TeamRemove" then
			local v603 = p473.key
			local v604 = v_u_1.IsHeroEnabled(v603)
			if v604 then
				v604 = p_u_471.heroes[v603]
			end
			if not v604 then
				error("SELECT AN OWNED HERO", 0)
			end
			local _ = p_u_471.heroes[v603]
			local v605 = p473.preset or p_u_471.teamSlot
			if not v_u_1.CanPreset(p_u_471, v605) then
				error("INVALID TEAM PRESET", 0)
			end
			local v606, v607 = v_u_1.Formation(p_u_471, v605)
			local v608 = v607[p473.key]
			if not v608 then
				error("HUNTER IS NOT IN THIS TEAM", 0)
			end
			v606[v608] = nil
			v_u_1.SetFormation(p_u_471, v605, v606)
			return {
				["message"] = "REMOVED FROM TEAM / APPLIES NEXT BATTLE"
			}
		end
		if p472 == "BossTeam" then
			local v609 = v_u_1.BossKey(p473.mode, p473.target)
			local v610
			if v609 then
				v610 = p473.slot == 0 and true or v_u_1.CanPreset(p_u_471, p473.slot)
			else
				v610 = v609
			end
			if not v610 then
				error("INVALID BOSS TEAM", 0)
			end
			p_u_471.bossTeams = p_u_471.bossTeams or {}
			if p473.slot == 0 then
				p_u_471.bossTeams[v609] = nil
			else
				p_u_471.bossTeams[v609] = p473.slot
				local v611, v612 = v_u_1.ValidateTeam(v_u_1.BossView(p_u_471, p473.mode, p473.target), p473.mode, p473.target)
				if not v611 then
					error(v612, 0)
				end
			end
			return {
				["slot"] = p473.slot
			}
		end
		if p472 == "TeamSlot" then
			if not v_u_1.CanPreset(p_u_471, p473.slot) then
				error("INVALID TEAM PRESET", 0)
			end
			for _, v613 in ipairs(p_u_471.teams[p473.slot]) do
				if not v_u_1.Expeditions.Away(p_u_471, v613) then
					continue
				end
				error("A HUNTER ON THIS PRESET IS AWAY ON EXPEDITION", 0)
			end
			v_u_1.SwapPreset(p_u_471, p473.slot)
			return {
				["message"] = "TEAM " .. v_u_1.PresetLabel(p473.slot) .. " SELECTED"
			}
		end
		if p472 == "Scroll" then
			local v614 = p473.key
			local v615 = v_u_1.IsHeroEnabled(v614)
			if v615 then
				v615 = p_u_471.heroes[v614]
			end
			if not v615 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v616 = p_u_471.heroes[v614]
			local v617 = v_u_1.ScrollXP[p473.kind]
			local v618
			if v617 then
				local v619 = p473.count
				if type(v619) == "number" and (v619 == v619 and (v619 % 1 == 0 and v619 >= 1)) then
					v618 = v619 <= 10
				else
					v618 = false
				end
			else
				v618 = v617
			end
			if not v618 then
				error("INVALID SCROLL", 0)
			end
			if v616.level >= v_u_1.LevelCap(p473.key, v616) then
				error("LEVEL CAP REACHED", 0)
			end
			if (p_u_471.scrolls[p473.kind] or 0) <= 0 then
				error("NO SCROLLS", 0)
			end
			local v620 = p473.count
			local v621 = p_u_471.scrolls[p473.kind]
			local v622 = 0
			for _ = 1, math.min(v620, v621) do
				if v616.level >= v_u_1.LevelCap(p473.key, v616) then
					break
				end
				v_u_184(v616, v617, p473.key)
				v622 = v622 + 1
			end
			local v623 = p_u_471.scrolls
			local v624 = p473.kind
			v623[v624] = v623[v624] - v622
			return {
				["message"] = "USED " .. v622 .. " SCROLLS"
			}
		end
		if p472 == "CraftMedal" then
			local v625 = p473.key
			local v626 = v_u_1.IsHeroEnabled(v625)
			if v626 then
				v626 = p_u_471.heroes[v625]
			end
			if not v626 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v627 = p_u_471.heroes[v625]
			if v_u_1.IsDivine(p473.key) then
				error("DIVINE / FINAL FORM", 0)
			end
			if v_u_1.Heroes[p473.key].r ~= 4 then
				error("THIS HERO USES GEMS TO AWAKEN", 0)
			end
			if v627.awake then
				error("ALREADY AWAKENED", 0)
			end
			if (p_u_471.medals[p473.key] or 0) ~= 0 then
				error("YOU ALREADY HAVE THIS MEDAL", 0)
			end
			local v628 = p_u_471.ore >= v_u_1.AwakenMedalOre
			local v629 = "NEED " .. v_u_1.AwakenMedalOre .. " ORE"
			if not v628 then
				error(v629, 0)
			end
			local v630 = v_u_1.MedalCredits(p_u_471) >= v_u_1.AwakenMedalWins
			local v631 = "NEED " .. v_u_1.AwakenMedalWins .. " RAID CREDITS"
			if not v630 then
				error(v631, 0)
			end
			p_u_471.ore = p_u_471.ore - v_u_1.AwakenMedalOre
			p_u_471.medalCreditsSpent = (p_u_471.medalCreditsSpent or 0) + v_u_1.AwakenMedalWins
			p_u_471.medals[p473.key] = 1
			return {
				["message"] = "AWAKENING MEDAL CRAFTED",
				["spentOre"] = nil,
				["spentCredits"] = nil,
				["spentOre"] = v_u_1.AwakenMedalOre,
				["spentCredits"] = v_u_1.AwakenMedalWins
			}
		end
		if p472 == "Awaken" then
			local v632 = p473.key
			local v633 = v_u_1.IsHeroEnabled(v632)
			if v633 then
				v633 = p_u_471.heroes[v632]
			end
			if not v633 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v634 = p_u_471.heroes[v632]
			if v_u_1.IsDivine(p473.key) then
				error("DIVINE / FINAL FORM", 0)
			end
			if v634.awake then
				error("ALREADY AWAKENED", 0)
			end
			if v634.level < 60 then
				error("REACH LEVEL 60 FIRST", 0)
			end
			local v635 = v_u_1.Heroes[p473.key].r
			if v635 == 4 then
				if (p_u_471.medals[p473.key] or 0) <= 0 then
					error("NEED THIS HERO\'S AWAKENING MEDAL", 0)
				end
				local v636 = p_u_471.medals
				local v637 = p473.key
				v636[v637] = v636[v637] - 1
			elseif p473.key ~= "ny_aster" then
				local v638 = ({
					2500,
					5000,
					10000,
					0,
					25000
				})[v635]
				if v638 > p_u_471.gems then
					error("NOT ENOUGH GEMS", 0)
				end
				p_u_471.gems = p_u_471.gems - v638
			end
			v634.awake = true
			return {
				["awakened"] = p473.key,
				["message"] = "AWAKENED: " .. v_u_1.Heroes[p473.key].awakenName
			}
		end
		if p472 == "CraftHero" then
			local v639 = v_u_1.IsHeroEnabled(p473.key) and not v_u_1.Heroes[p473.key].limited
			if v639 then
				v639 = v_u_1.Heroes[p473.key].r == 4
			end
			if not v639 then
				error("SELECT A MYTHIC HERO", 0)
			end
			local v640 = p_u_471.heroes[p473.key]
			if v640 and v640.grade + (v640.copies or 0) >= 5 then
				error("MAX GRADE OR ENOUGH COPIES", 0)
			end
			if p_u_471.mythicTokens < 10 then
				error("NEED 10 MYTHIC TOKENS", 0)
			end
			p_u_471.mythicTokens = p_u_471.mythicTokens - 10
			if p_u_471.heroes[p473.key] then
				local v641 = p_u_471.heroes[p473.key]
				local v642 = p_u_471.heroes[p473.key].grade + 1
				v641.grade = math.min(5, v642)
			else
				p_u_471.heroes[p473.key] = {
					["level"] = 1,
					["xp"] = 0,
					["grade"] = 0,
					["awake"] = false,
					["gear"] = nil,
					["crest"] = "",
					["bond"] = 1,
					["bondXp"] = 0,
					["gear"] = { "", "" }
				}
			end
			return {
				["message"] = "MYTHIC HERO CRAFTED"
			}
		end
		if p472 == "GearLock" then
			if p473.event == true then
				if p473.confirm ~= true then
					error("REVIEW THE GEAR FIRST", 0)
				end
				local v643 = 0
				for v644 in pairs(v_u_1.LockedEventGear(p_u_471)) do
					(p_u_471.gear[v644] or p_u_471.gearStorage[v644]).locked = nil
					v643 = v643 + 1
				end
				if v643 <= 0 then
					error("NO LOCKED EVENT DUPLICATES", 0)
				end
				return {
					["count"] = v643,
					["message"] = "UNLOCKED " .. v643 .. " EVENT GEAR"
				}
			else
				local v645 = p_u_471.gear[p473.uid]
				local v646
				if v645 then
					local v647 = p473.locked
					v646 = type(v647) == "boolean"
				else
					v646 = v645
				end
				if not v646 then
					error("SELECT OWNED GEAR", 0)
				end
				v645.locked = p473.locked or nil
				return {}
			end
		end
		if p472 == "AutoEquipBest" then
			local v648 = v_u_1.CanPreset(p_u_471, p473.slot)
			if v648 then
				if p473.mode == "team" or (p473.mode == "gear" or p473.mode == "both") then
					v648 = p473.confirm == true
				else
					v648 = false
				end
			end
			if not v648 then
				error("INVALID TEAM PRESET", 0)
			end
			local v649 = not p_u_471.tradePending
			if v649 then
				v649 = not p_u_471.auctionPending
			end
			if not v649 then
				error("WAIT FOR THE CURRENT TRANSFER", 0)
			end
			local v650, v651, v652, v653 = v_u_1.SuggestLoadout(p_u_471, p473.slot, p473.mode)
			local v654
			if p473.before == nil or p473.before == v653 then
				v654 = p473.power == nil and true or p473.power == v652
			else
				v654 = false
			end
			if not v654 then
				error("LOADOUT CHANGED / REVIEW AGAIN", 0)
			end
			local v655
			if #v650 > 0 then
				local v656 = p473.team
				if type(v656) == "table" then
					local v657 = p473.gear
					v655 = type(v657) == "table"
				else
					v655 = false
				end
			else
				v655 = false
			end
			if not v655 then
				error("SELECT AN OWNED AVAILABLE HUNTER", 0)
			end
			if #p473.team ~= #v650 then
				error("LOADOUT CHANGED / REVIEW AGAIN", 0)
			end
			local v658 = #v650 ~= #p_u_471.teams[p473.slot]
			for v659, v660 in ipairs(v650) do
				local v661
				if p473.team[v659] == v660 then
					local v662 = p473.gear[v660]
					if type(v662) == "table" and p473.gear[v660][1] == v651[v660][1] then
						v661 = p473.gear[v660][2] == v651[v660][2]
					else
						v661 = false
					end
				else
					v661 = false
				end
				if not v661 then
					error("LOADOUT CHANGED / REVIEW AGAIN", 0)
				end
				if p_u_471.teams[p473.slot][v659] == v660 then
					continue
				end
				v658 = true
			end
			for _, v663 in ipairs(v650) do
				p_u_471.heroes[v663].gear = v651[v663]
			end
			if v658 and p473.mode ~= "gear" then
				v_u_1.SetFormation(p_u_471, p473.slot, v650)
			end
			return {
				["power"] = nil,
				["message"] = "TEAM UPDATED FOR THE NEXT BATTLE",
				["power"] = v652
			}
		end
		if p472 == "Equip" then
			local v664 = p473.key
			local v665 = v_u_1.IsHeroEnabled(v664)
			if v665 then
				v665 = p_u_471.heroes[v664]
			end
			if not v665 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v666 = p_u_471.heroes[v664]
			local v667 = p473.slot
			local v668
			if type(v667) == "number" and (v667 == v667 and (v667 % 1 == 0 and v667 >= 1)) then
				v668 = v667 <= 2
			else
				v668 = false
			end
			if v668 then
				local v669 = p473.uid
				v668 = type(v669) == "string"
			end
			if not v668 then
				error("INVALID GEAR SLOT", 0)
			end
			if p473.uid == "" then
				v666.gear[p473.slot] = ""
				return {
					["message"] = "GEAR UNEQUIPPED"
				}
			end
			if not p_u_471.gear[p473.uid] then
				error("GEAR NOT OWNED", 0)
			end
			if v_u_1.GearConflict(p_u_471, p473.key, p473.slot, p473.uid) then
				error("THIS HUNTER ALREADY WEARS THIS GEAR TYPE", 0)
			end
			local v670, v671 = v_u_235(p_u_471, p473.uid)
			local v672 = not v670 or (v670 == p473.key and true or p473.confirm == true)
			local v673 = "EQUIPPED BY " .. (v670 and (v_u_1.Heroes[v670].name or "ANOTHER HERO") or "ANOTHER HERO") .. ". CONFIRM TO MOVE IT."
			if not v672 then
				error(v673, 0)
			end
			if v670 then
				p_u_471.heroes[v670].gear[v671] = ""
			end
			v666.gear[p473.slot] = p473.uid
			return {
				["message"] = "GEAR EQUIPPED"
			}
		end
		if p472 == "UpgradeGear" then
			local v674 = p_u_471.gear[p473.uid]
			if not v674 then
				error("SELECT OWNED GEAR", 0)
			end
			if v674.level >= v_u_1.GearCap(v674) then
				error("GEAR IS AT ITS LEVEL CAP", 0)
			end
			local v675 = v_u_1.GearUpgradeCost(v674)
			local v676
			if p473.level == v674.level then
				v676 = p473.gems == v675
			else
				v676 = false
			end
			if not v676 then
				error("GEAR CHANGED / CHECK THE UPGRADE PRICE", 0)
			end
			if v675 > p_u_471.gems then
				error("NOT ENOUGH GEMS", 0)
			end
			p_u_471.gems = p_u_471.gems - v675
			v674.level = v674.level + 1
			return {
				["message"] = "GEAR UPGRADED TO +" .. v674.level .. " / -" .. v675 .. " GEMS",
				["spentGems"] = v675
			}
		end
		if p472 == "LimitBreakGear" then
			local v677
			if p473.confirm == true then
				local v678 = p473.uid
				if type(v678) == "string" then
					local v679 = p473.copy
					v677 = type(v679) == "string"
				else
					v677 = false
				end
			else
				v677 = false
			end
			if not v677 then
				error("REVIEW THE SACRIFICE FIRST", 0)
			end
			local v680 = not p_u_471.tradePending
			if v680 then
				v680 = not p_u_471.auctionPending
			end
			if not v680 then
				error("WAIT FOR THE CURRENT TRANSFER", 0)
			end
			local v681 = p_u_471.gear[p473.uid]
			local v682 = p_u_471.gear[p473.copy]
			if not v_u_1.BreakCandidate(p_u_471, p473.uid, p473.copy) then
				error("SELECT AN UNEQUIPPED MATCHING COPY", 0)
			end
			local v683 = v_u_1.GearCap(v681)
			local v684
			if v683 == p473.cap and (v682.level == p473.copyLevel and v_u_1.GearCap(v682) == p473.copyCap) then
				v684 = v682.q == p473.quality
			else
				v684 = false
			end
			if not v684 then
				error("GEAR CHANGED / SELECT THE COPY AGAIN", 0)
			end
			p_u_471.gear[p473.copy] = nil
			v681.cap = v683 + 1
			return {
				["cap"] = v681.cap,
				["message"] = "LIMIT BREAK / CAP +" .. v681.cap .. " UNLOCKED"
			}
		end
		if p472 == "Reforge" then
			if p_u_471.reforgePending then
				error("CHOOSE KEEP OR TAKE FIRST", 0)
			end
			local v685 = p_u_471.gear[p473.uid]
			if not v685 then
				error("SELECT OWNED GEAR", 0)
			end
			local v686 = v_u_1.ReforgeCost(v_u_1.GearById[v685.def])
			local v687 = p473.autoTarget
			if v687 ~= nil then
				local v688 = #v_u_1.ReforgeGrades
				local v689
				if type(v687) == "number" and (v687 == v687 and (v687 % 1 == 0 and v687 >= 1)) then
					v689 = v687 <= v688
				else
					v689 = false
				end
				if not v689 then
					error("INVALID REFORGE TARGET", 0)
				end
				if v685.q >= 1 then
					error("PERFECT GRADE ALREADY", 0)
				end
				if v_u_1.ReforgeRank(v685.q) > v687 then
					error("PICK THIS GRADE OR HIGHER", 0)
				end
				local v690
				if v685.def == p473.def then
					v690 = v685.q == p473.quality
				else
					v690 = false
				end
				if not v690 then
					error("GEAR CHANGED / SELECT AGAIN", 0)
				end
			end
			local v691 = p473.batchSize
			local v692
			if v691 == nil then
				v692 = true
			elseif v687 == nil then
				v692 = false
			else
				v692 = v691 == 1 and true or v691 == 3
			end
			if not v692 then
				error("INVALID REQUEST", 0)
			end
			if v686 > p_u_471.ore then
				error("NOT ENOUGH ORE", 0)
			end
			if v687 == nil then
				p_u_471.ore = p_u_471.ore - v686
				local v693 = v_u_27.GearRoll(p_u_471, v685.def, p474)
				p_u_471.reforgePending = {
					["uid"] = v685.uid,
					["stats"] = v693.stats,
					["q"] = v693.q
				}
				return {
					["message"] = "CHOOSE KEEP OLD OR TAKE NEW"
				}
			end
			local v694 = v685.q
			local v695 = v685.q
			local v696 = 0
			local v697 = false
			for _ = 1, v691 or 1 do
				if p_u_471.ore >= v686 then
					local v698 = v_u_27.GearRoll(p_u_471, v685.def, p474)
					p_u_471.ore = p_u_471.ore - v686
					v696 = v696 + 1
					v695 = v698.q
					if v685.q >= v695 then
						continue
					end
					v685.stats = v698.stats
					v685.q = v695
					if v687 > v_u_1.ReforgeRank(v685.q) then
						continue
					end
					v697 = true
				end
			end
			return {
				["improved"] = v694 < v685.q,
				["rolledQuality"] = v695,
				["bestQuality"] = v685.q,
				["reached"] = v697,
				["cost"] = v696 * v686,
				["rolls"] = v696
			}
		end
		if p472 == "ReforgeChoice" then
			local v699 = p_u_471.reforgePending
			local v700
			if v699 then
				v700 = p_u_471.gear[v699.uid]
			else
				v700 = v699
			end
			if not v700 then
				error("NO REFORGE PENDING", 0)
			end
			if p473.take == true then
				p_u_471.gear[v699.uid].stats = v699.stats
				p_u_471.gear[v699.uid].q = v699.q
			end
			p_u_471.reforgePending = nil
			return {
				["message"] = p473.take and "NEW ROLL KEPT" or "OLD ROLL KEPT"
			}
		end
		if p472 == "CraftGear" then
			local v701 = v_u_1.GearById[p473.def]
			local v702 = v_u_1.CraftPrice(v701)
			if not v702 then
				error("SELECT COMMON, EPIC OR LEGENDARY GEAR", 0)
			end
			if (p_u_471.story["1:1"] or 0) <= 0 then
				error("CLEAR STORY 1-1 FIRST", 0)
			end
			if v702 > p_u_471.fragments then
				error("NOT ENOUGH RIFT FRAGMENTS", 0)
			end
			if v_u_1.GearCounts(p_u_471) >= v_u_1.GearCapacity(p_u_471) then
				error("GEAR BAG FULL", 0)
			end
			p_u_471.fragments = p_u_471.fragments - v702
			return {
				["gear"] = nil,
				["message"] = "EQUIPMENT CRAFTED",
				["gear"] = v_u_27.AddGear(p_u_471, v701.id, p474, {
					["keep"] = true
				}).uid
			}
		end
		if p472 == "ClaimStoredGear" then
			local v703 = v_u_1.GearCounts(p_u_471)
			if v703 >= v_u_1.GearCapacity(p_u_471) then
				error("GEAR BAG FULL / SALVAGE UNWORN GEAR FIRST", 0)
			end
			local v704 = {}
			if p473.all == true then
				for v705 in pairs(p_u_471.gearStorage or {}) do
					table.insert(v704, v705)
				end
				table.sort(v704, function(p706, p707)
					return (tonumber(p706:match("%d+")) or 0) < (tonumber(p707:match("%d+")) or 0)
				end)
			else
				local v708 = p473.uid
				local v709
				if type(v708) == "string" then
					v709 = (p_u_471.gearStorage or {})[p473.uid]
				else
					v709 = false
				end
				if not v709 then
					error("STORED GEAR NOT FOUND", 0)
				end
				v704 = { p473.uid }
			end
			local v710 = {}
			for _, v711 in ipairs(v704) do
				if v_u_1.GearCapacity(p_u_471) <= v703 then
					break
				end
				if p_u_471.gear[v711] then
					error("GEAR ALREADY CLAIMED", 0)
				end
				p_u_471.gear[v711] = p_u_471.gearStorage[v711]
				p_u_471.gearStorage[v711] = nil
				table.insert(v710, v711)
				v703 = v703 + 1
			end
			if #v710 <= 0 then
				error("NO STORED GEAR TO CLAIM", 0)
			end
			return {
				["claimed"] = v710,
				["message"] = "CLAIMED " .. #v710 .. " GEAR / NO REROLL"
			}
		end
		if p472 == "SellGear" then
			local v712 = p473.ids
			local v713
			if type(v712) == "table" and #p473.ids > 0 then
				v713 = #p473.ids <= 100
			else
				v713 = false
			end
			if not v713 then
				error("SELECT GEAR TO SELL", 0)
			end
			local v714 = {}
			local v715 = 0
			local v716 = 0
			for _, v717 in ipairs(p473.ids) do
				local v718 = type(v717) == "string" and not v714[v717]
				if v718 then
					v718 = p_u_471.gear[v717]
				end
				if not v718 then
					error("INVALID GEAR SELECTION", 0)
				end
				if p_u_471.gear[v717].locked then
					error("GEAR IS LOCKED", 0)
				end
				local v719 = not v_u_235(p_u_471, v717)
				if v719 then
					v719 = not v_u_1.SavedWearer(p_u_471, v717)
				end
				if not v719 then
					error("UNEQUIP GEAR BEFORE SELLING", 0)
				end
				if p_u_471.reforgePending and p_u_471.reforgePending.uid == v717 then
					error("RESOLVE THIS GEAR REFORGE FIRST", 0)
				end
				v714[v717] = true
				local v720 = v_u_1.GearById[p_u_471.gear[v717].def].r
				v715 = v715 + v720 * 50
				v716 = v716 + v720 * 5
			end
			for v721 in pairs(v714) do
				p_u_471.gear[v721] = nil
			end
			p_u_471.gems = p_u_471.gems + v715
			p_u_471.ore = p_u_471.ore + v716
			return {
				["message"] = "SALVAGED: +" .. v715 .. " GEMS / +" .. v716 .. " ORE"
			}
		end
		if p472 == "CrestRoll" then
			local v722 = p473.key
			local v723 = v_u_1.IsHeroEnabled(v722)
			if v723 then
				v723 = p_u_471.heroes[v722]
			end
			if not v723 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v724 = p_u_471.heroes[v722]
			if p_u_471.crestPending then
				error("CHOOSE A CREST FIRST", 0)
			end
			local v725 = p473.autoBudget ~= nil
			local v726 = p473.count == nil and 1 or p473.count
			if v725 then
				if not v_u_1.HasPass(p_u_471, "instantcrest") then
					error("INSTANT CREST ROLL PASS REQUIRED", 0)
				end
				local v727
				if p473.count == nil then
					local v728 = p473.autoBudget
					local v729 = v_u_1.CrestAutoLimit
					if type(v728) == "number" and (v728 == v728 and (v728 % 1 == 0 and v728 >= 1)) then
						v727 = v728 <= v729
					else
						v727 = false
					end
				else
					v727 = false
				end
				if not v727 then
					error("INVALID AUTO LIMIT", 0)
				end
				if p473.skip ~= "1000" and (p473.skip ~= "1100" and p473.skip ~= "1110") and p473.skip ~= "1111" then
					error("INVALID AUTO SKIP", 0)
				end
				local v730 = p473.autoBudget
				local v731 = v_u_1.CrestAutoStep
				local v732 = p_u_471.crestTokens
				v726 = math.min(v730, v731, v732)
			else
				local v733 = v_u_1.MaxInstantCrests
				local v734
				if type(v726) == "number" and (v726 == v726 and (v726 % 1 == 0 and v726 >= 1)) then
					v734 = v726 <= v733
				else
					v734 = false
				end
				if not v734 then
					error("CHOOSE 1 TO 500 ROLLS", 0)
				end
				if v726 ~= 1 and not v_u_1.HasPass(p_u_471, "instantcrest") then
					error("INSTANT CREST ROLL PASS REQUIRED", 0)
				end
				if p473.skip ~= nil then
					local v735
					if v726 == 1 then
						local v736 = p473.skip
						if type(v736) == "string" then
							v735 = p473.skip:match("^[01][01][01][01]$")
						else
							v735 = false
						end
					else
						v735 = false
					end
					if not v735 then
						error("INVALID AUTO SKIP", 0)
					end
				end
			end
			local v737
			if v726 > 0 then
				v737 = v726 <= p_u_471.crestTokens
			else
				v737 = false
			end
			if not v737 then
				error("NO CREST TOKENS", 0)
			end
			local v738 = nil
			for v739 = 1, v726 do
				p_u_471.crestTokens = p_u_471.crestTokens - 1
				p_u_471.crestPity = p_u_471.crestPity + 1
				local v740 = v_u_37(v_u_1.Crests, p474)
				if p_u_471.crestPity >= 10000 then
					v740 = v_u_1.Crests[p474:NextInteger(13, 14)]
				end
				if v740.r == 5 then
					p_u_471.crestPity = 0
				end
				if p473.skip then
					if v740.r ~= 5 and p473.skip:sub(v740.r, v740.r) == "1" then
						if v739 ~= v726 then
							continue
						end
						return {
							["crest"] = nil,
							["count"] = nil,
							["skipped"] = true,
							["crest"] = v740.id,
							["count"] = v739
						}
					end
					v726 = v739
					v738 = v740
					break
				end
				if v738 then
					local v741 = 0
					for _, v742 in pairs(v740.stats) do
						v741 = v741 + v742
					end
					local v743 = v740.r * 100 + v741
					local v744 = 0
					for _, v745 in pairs(v738.stats) do
						v744 = v744 + v745
					end
					if v738.r * 100 + v744 >= v743 then
						break
					end
				end
				v738 = v740
			end
			local v746 = v724.crest == ""
			if v746 then
				v724.crest = v738.id
			else
				p_u_471.crestPending = {
					["key"] = p473.key,
					["id"] = v738.id
				}
			end
			return {
				["crest"] = v738.id,
				["equippedKey"] = v746 and p473.key or nil,
				["count"] = v726,
				["message"] = "ROLLED " .. v726 .. " / " .. v738.name
			}
		end
		if p472 == "CrestChoice" then
			if not p_u_471.crestPending then
				error("NO CREST PENDING", 0)
			end
			local v747 = p_u_471.crestPending
			if p473.take == true then
				p_u_471.heroes[v747.key].crest = v747.id
			end
			p_u_471.crestPending = nil
			local v748 = {
				["message"] = p473.take == true and "CREST EQUIPPED" or "KEPT OLD CREST"
			}
			local v749
			if p473.take == true then
				v749 = v747.key or nil
			else
				v749 = nil
			end
			v748.equippedKey = v749
			return v748
		end
		if p472 == "PetAutoSell" then
			if not v_u_1.ValidPetSale(p473.kind, p473.mask) then
				error("INVALID PET FILTER", 0)
			end
			p_u_471.petSellMasks = p_u_471.petSellMasks or {}
			p_u_471.petSellMasks[p473.kind] = p473.mask
			return {}
		end
		if p472 == "Hatch" then
			local v750 = p473.count
			local v751
			if type(v750) == "number" and (v750 == v750 and (v750 % 1 == 0 and v750 >= 1)) then
				v751 = v750 <= 10
			else
				v751 = false
			end
			if not v751 then
				error("INVALID HATCH COUNT", 0)
			end
			local v752 = p473.kind or "egg"
			if v752 ~= "egg" and v752 ~= "beast" then
				error("INVALID EGG TYPE", 0)
			end
			local v753 = v752 == "beast" and "beastEgg" or "egg"
			local v754 = v_u_1.PetSaleMask(p_u_471, v752)
			if (p473.mask or 0) ~= v754 then
				error("PET FILTER CHANGED / REOPEN EGGS", 0)
			end
			if v754 ~= 0 then
				local v755 = not p_u_471.tradePending
				if v755 then
					v755 = not p_u_471.auctionPending
				end
				if not v755 then
					error("COMPLETE YOUR TRANSFER FIRST", 0)
				end
			end
			if p_u_471[v753] < p473.count then
				error("NOT ENOUGH EGGS", 0)
			end
			local v756 = 0
			for _ in pairs(p_u_471.pets) do
				v756 = v756 + 1
			end
			if v756 + p473.count > v_u_1.PetCapacity(p_u_471) then
				error("PET STORAGE FULL", 0)
			end
			p_u_471[v753] = p_u_471[v753] - p473.count
			local v757 = {
				["pets"] = nil,
				["sold"] = 0,
				["gems"] = 0,
				["pets"] = {}
			}
			for _ = 1, p473.count do
				local v758 = v_u_37(v752 == "beast" and v_u_1.BeastPets or v_u_1.Pets, p474)
				local v759 = p474:NextNumber()
				local v760 = {
					["uid"] = nil,
					["def"] = nil,
					["beast"] = nil,
					["value"] = nil,
					["q"] = nil,
					["stars"] = 0,
					["shiny"] = nil
				}
				local v761 = "p" .. p_u_471.nextId
				p_u_471.nextId = p_u_471.nextId + 1
				v760.uid = v761
				v760.def = v758.id
				v760.beast = v758.beast
				v760.value = v758.lo + (v758.hi - v758.lo) * v759
				v760.q = v759
				v760.shiny = p474:NextNumber() < v_u_1.PetShinyChance
				local v762 = v_u_1.PetSalePrice(v760)
				if v760.shiny or (v762 <= 0 or not v_u_1.SellHatchedTier(v754, v758.r)) then
					p_u_471.pets[v760.uid] = v760
					if p_u_471.petId == "" then
						p_u_471.petId = v760.uid
					end
				else
					v760.soldFor = v762
					v757.sold = v757.sold + 1
					v757.gems = v757.gems + v762
				end
				local v763 = v757.pets
				table.insert(v763, v760)
			end
			p_u_471.gems = p_u_471.gems + v757.gems
			return v757
		end
		if p472 == "PetEquip" then
			if p473.uid ~= "" and not p_u_471.pets[p473.uid] then
				error("PET NOT OWNED", 0)
			end
			p_u_471.petId = p473.uid
			return {
				["message"] = p473.uid == "" and "PET UNEQUIPPED" or "PET EQUIPPED"
			}
		end
		if p472 == "PetLock" then
			local v764 = p_u_471.pets[p473.uid]
			local v765
			if v764 then
				local v766 = p473.value
				v765 = type(v766) == "boolean"
			else
				v765 = v764
			end
			if not v765 then
				error("INVALID PET LOCK", 0)
			end
			v764.locked = p473.value
			return {
				["message"] = p473.value and "PET LOCKED" or "PET UNLOCKED"
			}
		end
		if p472 == "PetUnlockEggs" then
			if p473.confirm ~= true then
				error("REVIEW THE PETS FIRST", 0)
			end
			local v767 = 0
			for v768 in pairs(v_u_1.LockedEggPets(p_u_471)) do
				p_u_471.pets[v768].locked = nil
				v767 = v767 + 1
			end
			if v767 <= 0 then
				error("NO LOCKED EGG PETS", 0)
			end
			return {
				["count"] = v767,
				["message"] = "UNLOCKED " .. v767 .. " EGG PETS"
			}
		end
		if p472 == "PetShine" then
			local v769 = p_u_471.pets[p473.uid]
			local v770 = v769 and v769.shiny
			if v770 then
				local v771 = p473.show
				v770 = type(v771) == "boolean"
			end
			if not v770 then
				error("SELECT A SHINY PET", 0)
			end
			v769.hideShine = not p473.show or nil
			return {}
		end
		if p472 == "PetSell" then
			local v772 = not p_u_471.tradePending
			if v772 then
				v772 = not p_u_471.auctionPending
			end
			if not v772 then
				error("COMPLETE YOUR TRANSFER FIRST", 0)
			end
			local v773 = p473.ids
			local v774
			if type(v773) == "table" and #p473.ids > 0 then
				v774 = #p473.ids <= v_u_1.PetCapacity(p_u_471)
			else
				v774 = false
			end
			if not v774 then
				error("SELECT PETS TO SELL", 0)
			end
			local v775 = p473.extras
			if v775 then
				v775 = v_u_1.PetExtras(p_u_471)
			end
			local v776 = 0
			local v777 = {}
			local v778 = 0
			for v779, v780 in pairs(p473.ids) do
				local v781 = #p473.ids
				local v782
				if type(v779) == "number" and (v779 == v779 and (v779 % 1 == 0 and v779 >= 1)) then
					v782 = v779 <= v781
				else
					v782 = false
				end
				local v783 = v782 and (type(v780) == "string" and not v777[v780])
				if v783 then
					v783 = v_u_1.PetCanSell(p_u_471, v780)
				end
				if not v783 then
					error("PET SELECTION CHANGED", 0)
				end
				if v775 and not v775[v780] then
					error("REVIEW DUPLICATES AGAIN", 0)
				end
				v777[v780] = true
				v776 = v776 + 1
				v778 = v778 + v_u_1.PetSalePrice(p_u_471.pets[v780])
			end
			local v784
			if v776 == #p473.ids and v778 > 0 then
				v784 = p473.quote == v778
			else
				v784 = false
			end
			if not v784 then
				error("PET SALE PRICE CHANGED", 0)
			end
			for v785 in pairs(v777) do
				p_u_471.pets[v785] = nil
			end
			p_u_471.gems = p_u_471.gems + v778
			return {
				["sold"] = v776,
				["gems"] = v778,
				["message"] = "SOLD " .. v776 .. " / +" .. v778 .. " GEMS"
			}
		end
		if p472 == "PetStarSwap" then
			local v786, v787 = v_u_5.Apply(p_u_471, p473)
			if not v786 then
				error(v787, 0)
			end
			return v786
		end
		if p472 == "PetFuse" then
			local v788 = p_u_471.pets[p473.uid]
			local v789
			if v788 then
				v789 = v788.stars < 5
			else
				v789 = v788
			end
			if not v789 then
				error("SELECT A PET BELOW 5 STARS", 0)
			end
			local v790 = v_u_1.PetFusionCopies(p_u_471, v788)
			local v791 = v788.stars + 1
			local v792 = v791 <= #v790
			local v793 = "NEED " .. v791 .. " UNLOCKED SPARE COPIES"
			if not v792 then
				error(v793, 0)
			end
			local v794 = not p_u_471.tradePending
			if v794 then
				v794 = not p_u_471.auctionPending
			end
			if not v794 then
				error("COMPLETE YOUR TRANSFER FIRST", 0)
			end
			local v795 = p473.copies
			local v796
			if type(v795) == "table" then
				v796 = #p473.copies == v791
			else
				v796 = false
			end
			if not v796 then
				error("FUSION SELECTION CHANGED", 0)
			end
			local v797 = {}
			for v798 = 1, v791 do
				local v799 = p473.copies[v798]
				local v800 = type(v799) == "string" and not v797[v799]
				if v800 then
					v800 = table.find(v790, v799)
				end
				if not v800 then
					error("FUSION SELECTION CHANGED - REVIEW AGAIN", 0)
				end
				v797[v799] = true
			end
			for v801 in pairs(v797) do
				p_u_471.pets[v801] = nil
			end
			v788.stars = v788.stars + 1
			return {
				["message"] = "PET FUSED TO " .. v788.stars .. " STARS"
			}
		end
		if p472 == "BondFocus" then
			local v802 = p473.key
			local v803 = v_u_1.IsHeroEnabled(v802)
			if v803 then
				v803 = p_u_471.heroes[v802]
			end
			if not v803 then
				error("SELECT AN OWNED HERO", 0)
			end
			local v804 = p_u_471.heroes[v802]
			if p_u_471.settings.autoBond then
				if v804.bond >= 10 then
					error("MAX BOND LEVEL", 0)
				end
				if not table.find(p_u_471.teams[p_u_471.teamSlot], p473.key) then
					error("EQUIP THIS HUNTER OR TURN OFF AUTO BOND", 0)
				end
			end
			p_u_471.bondFocus = p473.key
			return {
				["message"] = "BONDING WITH " .. v_u_1.Heroes[p473.key].name
			}
		end
		if p472 == "BondTitle" then
			local v805 = p473.key
			local v806 = v_u_1.IsHeroEnabled(v805)
			if v806 then
				v806 = p_u_471.heroes[v805]
			end
			if not v806 then
				error("SELECT AN OWNED HERO", 0)
			end
			if p_u_471.heroes[v805].bond < 5 then
				error("REACH BOND LEVEL 5", 0)
			end
			p_u_471.title = v_u_1.Heroes[p473.key].awakenName
			return {
				["message"] = "TITLE EQUIPPED"
			}
		end
		if p472 == "GuildCheckIn" then
			if p_u_471.guildId == "" then
				error("JOIN A GUILD FIRST", 0)
			end
			local v807 = p475 / 86400
			local v808 = math.floor(v807)
			local v809 = "daily:" .. v808
			local v810 = p_u_471.guildClaims[v809]
			for v811 in pairs(p_u_471.guildClaims) do
				if not v811:match(":" .. v808 .. "$") then
					continue
				end
				v810 = true
			end
			if v810 then
				error("ALREADY CHECKED IN TODAY", 0)
			end
			p_u_471.guildClaims[v809] = true
			local v812 = v_u_1.EarnBlue(p_u_471, 50)
			p_u_471.gems = p_u_471.gems + v812
			p_u_471.guildTokens = p_u_471.guildTokens + 10
			return {
				["message"] = "+" .. v812 .. " GEMS / +10 GUILD TOKENS"
			}
		end
		if p472 == "GuildQuestClaim" then
			local v813
			if p_u_471.guildId == "" then
				v813 = false
			else
				v813 = p473.ready == true
			end
			if not v813 then
				error("GUILD QUEST IS NOT READY", 0)
			end
			local v814 = nil
			for _, v815 in ipairs(v_u_1.GuildQuests) do
				if v815.stat ~= p473.quest then
					continue
				end
				v814 = v815
			end
			if not v814 then
				error("INVALID QUEST", 0)
			end
			local v816 = p_u_471.guildId .. ":" .. p473.week .. ":" .. v814.stat
			if p_u_471.guildQuestClaims[v816] then
				error("QUEST ALREADY CLAIMED", 0)
			end
			p_u_471.guildQuestClaims[v816] = true
			local v817 = v_u_1.EarnBlue(p_u_471, 300)
			p_u_471.gems = p_u_471.gems + v817
			p_u_471.guildTokens = p_u_471.guildTokens + 2
			return {
				["message"] = "GUILD QUEST CLAIMED / +" .. v817 .. " GEMS / +2 TOKENS"
			}
		end
		if p472 ~= "GuildBossClaim" then
			if p472 == "GuildDispatch" then
				return {
					["message"] = "EXPEDITION DEPARTED / " .. v_u_1.Expeditions.Start(p_u_471, p473, p475, v_u_1.HasPass(p_u_471, "vip") and 4 or 3, v_u_1.IsHeroEnabled, v_u_1.Heroes).title
				}
			end
			if p472 == "GuildExpeditionClaim" then
				local v818 = v_u_1.Expeditions.Claim(p_u_471, p473, p475, v_u_184)
				return {
					["message"] = v818.title .. " / +" .. v818.reward.gems .. " GEMS / +" .. v818.reward.tokens .. " TOKENS"
				}
			end
			if p472 == "GuildNewBoard" then
				v_u_1.Expeditions.NewBoard(p_u_471, p473, p475)
				return {
					["message"] = "NEW EXPEDITIONS AVAILABLE"
				}
			end
			if p472 == "GuildChestClaim" then
				local v819
				if p_u_471.guildId == "" then
					v819 = false
				else
					local v820 = p473.entitlement
					v819 = type(v820) == "number"
				end
				if not v819 then
					error("JOIN A GUILD FIRST", 0)
				end
				p_u_471.guildChestClaims = p_u_471.guildChestClaims or {}
				local v821 = p473.entitlement - (p_u_471.guildChestClaims[p_u_471.guildId] or 0)
				if v821 <= 0 then
					error("NO UNCLAIMED GUILD CHESTS", 0)
				end
				p_u_471.guildChestClaims[p_u_471.guildId] = p473.entitlement
				local v822 = v_u_1.EarnBlue(p_u_471, v821 * 20000)
				p_u_471.gems = p_u_471.gems + v822
				p_u_471.crestTokens = p_u_471.crestTokens + v821 * 200
				p_u_471.guildLootBags = (p_u_471.guildLootBags or 0) + v821
				return {
					["message"] = "GUILD CHEST CLAIMED / " .. v822 .. " GEMS / " .. v821 * 200 .. " CRESTS / " .. v821 .. " BAG"
				}
			end
			if p472 == "GuildBagOpen" then
				if (p_u_471.guildLootBags or 0) <= 0 then
					error("NO GUILD LOOT BAG", 0)
				end
				p_u_471.guildLootBags = p_u_471.guildLootBags - 1
				local v823 = p474:NextInteger(1, 100)
				local v824
				if v823 <= 70 then
					p_u_471.ore = p_u_471.ore + 300
					v824 = "300 FORGE ORE"
				elseif v823 <= 95 then
					p_u_471.crestTokens = p_u_471.crestTokens + 3
					v824 = "3 CREST TOKENS"
				else
					p_u_471.mythicTokens = p_u_471.mythicTokens + 1
					v824 = "1 MYTHIC TOKEN"
				end
				return {
					["message"] = "GUILD LOOT BAG / " .. v824
				}
			end
			if p472 == "GuildShop" or p472 == "ArenaShop" then
				local v825 = p472 == "GuildShop"
				if v825 and p_u_471.guildId == "" then
					error("JOIN A GUILD FIRST", 0)
				end
				if v825 and p473.item == "spirebreaker" then
					local v826 = p_u_471.bastionCores or 0
					if v_u_1.GuildCoreCost > v826 then
						error("NOT ENOUGH BASTION CORES", 0)
					end
					if p473.cores ~= v826 then
						error("CLAIM EXPIRED / REFRESH GUILD", 0)
					end
					local v827, _, _, v828 = v_u_27.AddGear(p_u_471, "spirebreaker", p474, {
						["keep"] = true
					})
					p_u_471.bastionCores = v826 - v_u_1.GuildCoreCost
					return {
						["gear"] = v827.uid,
						["gearDef"] = v827.def,
						["stored"] = v828 == true,
						["message"] = v828 and "SPIREBREAKER IN STORAGE" or "SPIREBREAKER CLAIMED"
					}
				end
				local v829 = nil
				for _, v830 in ipairs(v825 and v_u_1.GuildShop or v_u_1.ArenaShop) do
					if p473.item ~= v830.id then
						continue
					end
					v829 = v830
				end
				if not v829 then
					error("UNKNOWN OFFER", 0)
				end
				local v831 = v825 and "guildTokens" or "arenaTokens"
				local v832 = v825 and "NOT ENOUGH GUILD TOKENS" or "NOT ENOUGH ARENA TOKENS"
				if (p_u_471[v831] or 0) < v829.cost then
					error(v832, 0)
				end
				if v829.weekly then
					local v833 = v_u_1.TokenWeek(p475)
					local v834 = v_u_1.TokenRemaining(p_u_471, p472, v829, p475)
					if v834 <= 0 then
						error("WEEKLY STOCK SOLD OUT", 0)
					end
					local v835
					if p473.stockWeek == v833 then
						v835 = p473.left == v834
					else
						v835 = false
					end
					if not v835 then
						error("STOCK CHANGED / REOPEN SHOP", 0)
					end
					if not p_u_471.tokenStock or p_u_471.tokenStock.week ~= v833 then
						p_u_471.tokenStock = {
							["week"] = v833
						}
					end
					p_u_471.tokenStock[p472 .. "/" .. v829.id] = v829.weekly - v834 + 1
				elseif v829.daily then
					p_u_471.guildShopBuys = p_u_471.guildShopBuys or {}
					if (p_u_471.guildShopBuys[v829.id] or 0) >= v829.daily then
						error("DAILY STOCK SOLD OUT", 0)
					end
					p_u_471.guildShopBuys[v829.id] = (p_u_471.guildShopBuys[v829.id] or 0) + 1
				end
				p_u_471[v831] = p_u_471[v831] - v829.cost
				if v829.field == "scrolls" then
					local v836 = p_u_471.scrolls
					v836.l = v836.l + v829.amount
				else
					p_u_471[v829.field] = (p_u_471[v829.field] or 0) + v829.amount
				end
				return {
					["message"] = v829.name .. " PURCHASED"
				}
			end
			if p472 == "Daily" then
				local v837 = p475 / 86400
				local v838 = math.floor(v837)
				if p_u_471.dailyDay == v838 then
					error("DAILY REWARD ALREADY CLAIMED", 0)
				end
				p_u_471.dailyStreak = p_u_471.dailyDay == v838 - 1 and (p_u_471.dailyStreak % 5 + 1 or 1) or 1
				p_u_471.dailyDay = v838
				local v839 = p_u_471.dailyStreak
				if v839 == 1 then
					p_u_471.gems = p_u_471.gems + v_u_1.EarnBlue(p_u_471, 500)
				elseif v839 == 2 then
					p_u_471.egg = p_u_471.egg + 1
				elseif v839 == 3 then
					p_u_471.gems = p_u_471.gems + v_u_1.EarnBlue(p_u_471, 2000)
				elseif v839 == 4 then
					p_u_471.egg = p_u_471.egg + 5
				else
					p_u_471.beastEgg = p_u_471.beastEgg + 1
				end
				return {
					["message"] = "DAY " .. v839 .. " REWARD CLAIMED"
				}
			end
			if p472 == "Mission" then
				local v840 = p473.period or "daily"
				local v841 = v_u_1.PersonalQuests[v840]
				local v842
				if v841 then
					local v843 = p473.id
					v842 = type(v843) == "string"
				else
					v842 = v841
				end
				if not v842 then
					error("MISSION NOT CLAIMABLE", 0)
				end
				local v844, v845, v846 = v_u_1.QuestState(p_u_471, v840)
				if (v840 ~= "daily" or (p473.period ~= nil or (p473.periodId ~= nil or p473.id == "all"))) and p473.periodId ~= v846 then
					error("QUEST PERIOD CHANGED", 0)
				end
				local v847 = 0
				local v848 = 0
				local v849 = true
				for _, v850 in ipairs(v841.rows) do
					if not v845[v850.id] and (p473.id == "all" or p473.id == v850.id) and (v844[v850.id] or 0) >= v850.need then
						v845[v850.id] = true
						v847 = v847 + v850.reward
						v848 = v848 + 1
					end
					if v845[v850.id] then
						continue
					end
					v849 = false
				end
				if v848 <= 0 then
					error("NO QUEST REWARDS READY", 0)
				end
				if v849 then
					v849 = not v845.bonus
				end
				if v849 then
					v845.bonus = true
					v847 = v847 + v841.bonus
					p_u_471[v841.egg] = (p_u_471[v841.egg] or 0) + 1
				end
				local v851 = v_u_1.EarnBlue(p_u_471, v847)
				p_u_471.gems = p_u_471.gems + v851
				return {
					["message"] = "QUESTS / +" .. v851 .. " GEMS" .. (v849 and (v841.egg == "egg" and " + 1 PET EGG" or " + 1 BEAST EGG") or ""),
					["gems"] = v851,
					["completed"] = v848,
					["egg"] = v849 and v841.egg or nil
				}
			end
			if p472 == "Collection" then
				local v852 = 0
				for v853 in pairs(p_u_471.heroes) do
					if not v_u_1.IsHeroEnabled(v853) or v_u_1.IsDivine(v853) then
						continue
					end
					v852 = v852 + 1
				end
				local v854 = p473.goal
				local v855 = v_u_1.IndexTotal()
				local v856
				if type(v854) == "number" and (v854 == v854 and (v854 % 1 == 0 and v854 >= 1)) then
					v856 = v854 <= v855
				else
					v856 = false
				end
				local v857 = v856 and table.find(v_u_1.CollectionGoals, p473.goal)
				if v857 then
					if p473.goal <= v852 then
						local v858 = p_u_471.collectionClaims
						local v859 = p473.goal
						v857 = not v858[tostring(v859)]
					else
						v857 = false
					end
				end
				if not v857 then
					error("COLLECTION REWARD NOT READY", 0)
				end
				local v860 = p_u_471.collectionClaims
				local v861 = p473.goal
				v860[tostring(v861)] = true
				p_u_471.gems = p_u_471.gems + v_u_1.EarnBlue(p_u_471, p473.goal * 150)
				return {
					["message"] = "COLLECTION REWARD CLAIMED"
				}
			end
			if p472 == "Offline" then
				if not p_u_471.offline then
					error("NO OFFLINE REWARD", 0)
				end
				local v862 = p_u_471.offline
				p_u_471.gems = p_u_471.gems + v_u_1.EarnBlue(p_u_471, v862.gems)
				p_u_471.ore = p_u_471.ore + v862.ore
				p_u_471.egg = p_u_471.egg + v862.eggs
				p_u_471.offline = nil
				return {
					["message"] = "OFFLINE LOOT CLAIMED"
				}
			end
			if p472 == "Code" then
				local v863 = p473.code
				local v864
				if type(v863) == "string" then
					v864 = #p473.code <= 32
				else
					v864 = false
				end
				if not v864 then
					error("INVALID CODE", 0)
				end
				local v865 = p473.code:upper():gsub("%s", "")
				if not v_u_27.LegacyCodes[v865] then
					if p477 == nil then
						error("INVALID OR EXPIRED CODE", 0)
					end
					return p477:Redeem(p_u_471, v865, p475)
				end
				if p_u_471.codes[v865] then
					error("CODE ALREADY USED", 0)
				end
				if v865 == "THANKYOU100PLAYERS" and p_u_471.level < 5 then
					error("PLAYER LEVEL 5 REQUIRED", 0)
				end
				if v865 == "THANKFOR20PLAYER" and p_u_471.level < 50 then
					error("PLAYER LEVEL 50 REQUIRED", 0)
				end
				p_u_471.codes[v865] = true
				if v865 == "UPDATE2" then
					p_u_471.gems = p_u_471.gems + 70000
					p_u_471.scrolls.l = (p_u_471.scrolls.l or 0) + 30
					return {
						["message"] = "+70,000 GEMS / LARGE XP SCROLL x30 / UPDATE2",
						["gems"] = 70000,
						["scroll"] = nil,
						["scroll"] = {
							["kind"] = "l",
							["count"] = 30
						}
					}
				end
				if v865 == "UPDATE1" then
					p_u_471.gems = p_u_471.gems + 50000
					return {
						["message"] = "+50,000 GEMS / UPDATE1",
						["gems"] = 50000
					}
				end
				if v865 == "CRESTBOOST" then
					p_u_471.gems = p_u_471.gems + 5000
					local v866 = p_u_471.scrolls
					v866.m = v866.m + 5
					p_u_471.crestTokens = p_u_471.crestTokens + 50
					return {
						["message"] = "+5,000 GEMS / MEDIUM XP SCROLL x5 / +50 CREST TOKENS",
						["gems"] = 5000,
						["scroll"] = nil,
						["crest"] = 50,
						["scroll"] = {
							["kind"] = "m",
							["count"] = 5
						}
					}
				end
				if v865 == "FIXBUG" or (v865 == "FIXBUG2" or v865 == "SORRYFORRESTARTS") then
					p_u_471.gems = p_u_471.gems + 5000
					return {
						["message"] = nil,
						["gems"] = 5000,
						["message"] = "+5,000 GEMS / " .. v865
					}
				end
				if v865 == "THANKYOU100PLAYERS" then
					p_u_471.gems = p_u_471.gems + 50000
					return {
						["message"] = "+50,000 GEMS / THANKYOU100PLAYERS",
						["gems"] = 50000
					}
				end
				if v865 == "THANKFOR20PLAYER" then
					p_u_471.gems = p_u_471.gems + 20000
					return {
						["message"] = "+20,000 GEMS / THANKFOR20PLAYER",
						["gems"] = 20000
					}
				end
				if v865 == "UPD05" or v865 == "SORRYFORBUG" then
					p_u_471.gems = p_u_471.gems + 20000
					return {
						["message"] = nil,
						["gems"] = 20000,
						["message"] = "+20,000 GEMS / " .. v865
					}
				end
				if v865 == "RELEASE" then
					p_u_471.gems = p_u_471.gems + 500
					return {
						["message"] = "+500 GEMS / RELEASE",
						["gems"] = 500
					}
				end
				p_u_471.gems = p_u_471.gems + 1500
				p_u_471.ore = p_u_471.ore + 100
				p_u_471.egg = p_u_471.egg + 3
				return {
					["message"] = "+1500 GEMS / +100 ORE / +3 EGGS"
				}
			end
			if p472 == "AutoKitchen" then
				if p473.id == false then
					p_u_471.autoKitchen = nil
					return {
						["message"] = "AUTO KITCHEN OFF"
					}
				end
				if not v_u_1.HasPass(p_u_471, "autokitchen") then
					error("AUTO KITCHEN PASS REQUIRED", 0)
				end
				local v867 = p473.id
				local v868
				if type(v867) == "string" then
					v868 = v_u_1.RecipeById[p473.id]
				else
					v868 = false
				end
				if not v868 then
					error("INVALID RECIPE", 0)
				end
				p_u_471.autoKitchen = p473.id
				v_u_27.KitchenTick(p_u_471, p475)
				return {
					["message"] = "AUTO KITCHEN ON"
				}
			end
			if p472 == "Cook" then
				local v869 = nil
				for _, v870 in ipairs(v_u_1.Recipes) do
					if v870.id ~= p473.id then
						continue
					end
					v869 = v870
				end
				local v871
				if v869 then
					local v872 = p473.count
					if type(v872) == "number" and (v872 == v872 and (v872 % 1 == 0 and v872 >= 1)) then
						v871 = v872 <= 99
					else
						v871 = false
					end
				else
					v871 = v869
				end
				if not v871 then
					error("INVALID RECIPE QUANTITY", 0)
				end
				if p_u_471.ingredients < v869.cost * p473.count then
					error("NOT ENOUGH INGREDIENTS", 0)
				end
				p_u_471.ingredients = p_u_471.ingredients - v869.cost * p473.count
				p_u_471.foods[v869.id] = (p_u_471.foods[v869.id] or 0) + p473.count
				return {
					["message"] = "FOOD COOKED"
				}
			end
			if p472 == "Food" then
				local v873 = v_u_1.RecipeById[p473.id]
				if v873 then
					v873 = (p_u_471.foods[p473.id] or 0) > 0
				end
				if not v873 then
					error("NO FOOD", 0)
				end
				local v874 = p475 + 3600
				if p_u_471.food and p_u_471.food.id == p473.id then
					local v875 = p475 + 18000
					local v876 = p_u_471.food.untilAt
					local v877 = math.max(p475, v876) + 3600
					v874 = math.min(v875, v877)
					if p_u_471.food.untilAt >= p475 + 18000 then
						error("FOOD DURATION IS FULL", 0)
					end
				end
				local v878 = p_u_471.foods
				local v879 = p473.id
				v878[v879] = v878[v879] - 1
				p_u_471.food = {
					["id"] = p473.id,
					["untilAt"] = v874
				}
				return {
					["message"] = "FOOD ACTIVE FOR 1 HOUR"
				}
			end
			if p472 == "GiftRedeem" then
				local v880, v881 = v_u_3.Redeem(p_u_471, p473.key, p475)
				if not v880 then
					error(v881, 0)
				end
				return {
					["message"] = "VOUCHER REDEEMED"
				}
			end
			if p472 == "VipDaily" then
				if not v_u_1.HasPass(p_u_471, "vip") then
					error("VIP REQUIRED", 0)
				end
				local v882 = p_u_471.vipDay
				local v883 = p475 / 86400
				if v882 == math.floor(v883) then
					error("VIP GIFT ALREADY CLAIMED", 0)
				end
				local v884 = p475 / 86400
				p_u_471.vipDay = math.floor(v884)
				p_u_471.gems = p_u_471.gems + 1000
				return {
					["message"] = "VIP DAILY GIFT / +1,000 GEMS"
				}
			end
			if p472 == "Setting" then
				local v885 = p473.key
				local v886
				if type(v885) == "string" then
					v886 = v_u_1.Settings[v885] ~= nil
				else
					v886 = false
				end
				if not v886 then
					error("UNKNOWN SETTING", 0)
				end
				if v885 == "afkRejoin" and (p473.value == true and not p_u_471.settings.afkResume) then
					error("ENABLE AFK RESUME FIRST", 0)
				end
				if v885 == "afkResume" and p473.value == false then
					p_u_471.settings.afkRejoin = false
				end
				if v885 == "storyAuto" then
					if v_u_1.StoryAutoCycle[p473.value] == nil then
						error("INVALID STORY AUTO MODE", 0)
					end
					p_u_471.settings.storyAuto = p473.value
					return {}
				end
				if v885 == "hideAutoGrid" or (v885 == "autoRareReveal" or (v885 == "stopAutoMythic" or v885 == "stopAutoSecret")) then
					if not v_u_1.HasPass(p_u_471, "autoskip") then
						error("SKIP SUMMON ANIMATION PASS REQUIRED", 0)
					end
					local v887 = p473.value
					if type(v887) ~= "boolean" then
						error("INVALID SETTING VALUE", 0)
					end
				end
				if v885 == "showMythicPulls" and not v_u_1.SkipSummons(p_u_471) then
					error("ENABLE SKIP ANIMATION FIRST", 0)
				end
				if v885 == "skipSummon" then
					if not v_u_1.HasPass(p_u_471, "autoskip") then
						error("SKIP SUMMON ANIMATION PASS REQUIRED", 0)
					end
					local v888 = p473.value
					if type(v888) ~= "boolean" then
						error("INVALID SETTING VALUE", 0)
					end
					p_u_471.skipSummonOptOut = not p473.value
				end
				if v885 == "speed" then
					if p473.value ~= 1 and p473.value ~= 2 and p473.value ~= 3 then
						error("INVALID BATTLE SPEED", 0)
					end
					if p473.value == 3 and not v_u_1.HasPass(p_u_471, "speed3") then
						error("3x BATTLE SPEED PASS REQUIRED", 0)
					end
				elseif v885 == "waveReset" then
					local v889 = p473.value
					local v890
					if type(v889) == "number" and (v889 == v889 and (v889 % 1 == 0 and v889 >= 0)) then
						v890 = v889 <= 99999
					else
						v890 = false
					end
					if not v890 then
						error("INVALID RESET WAVE", 0)
					end
				elseif v885 == "musicVolume" or (v885 == "sfxVolume" or v885 == "ambienceVolume") then
					local v891 = p473.value
					local v892
					if type(v891) == "number" and (v891 == v891 and (v891 % 1 == 0 and v891 >= 0)) then
						v892 = v891 <= 10
					else
						v892 = false
					end
					if not v892 then
						error("INVALID VOLUME", 0)
					end
				else
					local v893 = p473.value
					if type(v893) ~= "boolean" then
						error("INVALID SETTING VALUE", 0)
					end
				end
				p_u_471.settings[v885] = p473.value
				if p473.value == true then
					if v885 == "secretAuto" then
						p_u_471.settings.secretSkip = false
					end
					if v885 == "secretSkip" then
						p_u_471.settings.secretAuto = false
					end
				end
				return {}
			end
			error("UNKNOWN ACTION", 0)
			return
		end
		local v894
		if p_u_471.guildId == "" then
			v894 = false
		else
			v894 = p473.ready == true
		end
		if not v894 then
			error("THE GUARDIAN MUST FALL AND YOU MUST CONTRIBUTE", 0)
		end
		local v895 = p473.tier or 1
		if not v_u_1.GuildTiers[v895] then
			error("INVALID GUARDIAN", 0)
		end
		local v896
		if v895 == 4 then
			local v897 = p_u_471.bastionClaimDay
			local v898 = p475 / 86400
			v896 = v897 ~= math.floor(v898)
		else
			v896 = true
		end
		if not v896 then
			error("BOSS LOOT ALREADY CLAIMED", 0)
		end
		local v899 = v_u_1.GuildBossClaimKey
		local v900 = p_u_471.guildId
		local v901 = p473.day
		if not v901 then
			local v902 = p475 / 86400
			v901 = math.floor(v902)
		end
		local v903 = v899(v900, v901, v895)
		if p_u_471.guildBossClaims[v903] then
			error("BOSS LOOT ALREADY CLAIMED", 0)
		end
		local v904, v905, v906, v907, v908, v909, v910, v911, v912
		if p473.day == nil then
			v904 = not p473.guildId or p473.guildId == p_u_471.guildId
			if not v904 then
				error("REFRESH GUILD AND TRY AGAIN", 0)
			end
			if not v_u_1.HasGearRoom(p_u_471) then
				error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
			end
			v905 = v_u_1.GuardianRoll(v895, p474:NextInteger(1, v_u_1.GuardianRollSize))
			if v905 then
				v906, v907, v908, v909 = v_u_27.AddGear(p_u_471, v905.id, p474, {
					["keep"] = true
				})
				if v909 == true then
					v910 = true
				else
					v910 = false
				end
			else
				v910 = nil
				v906 = nil
			end
			p_u_471.guildBossClaims[v903] = v905 and (v905.id or "no_gear") or "no_gear"
			if v895 == 4 then
				v911 = p475 / 86400
				p_u_471.bastionClaimDay = math.floor(v911)
			end
			for v919, v920 in pairs(v_u_1.GuardianRewards(v895, p_u_471, true)) do
				p_u_471[v919] = (p_u_471[v919] or 0) + v920
			end
			v912 = {
				["message"] = v905 and ((v910 and "GEAR STORAGE / " or "GUILD BOSS / ") .. v905.name or "GUILD REWARDS CLAIMED / NO BONUS GEAR") or "GUILD REWARDS CLAIMED / NO BONUS GEAR"
			}
			if v906 then
				v906 = v906.uid
			end
			v912.gear = v906
			if v905 then
				v905 = v905.id
			end
			v912.gearDef = v905
			v912.stored = v910
			return v912
		else
			local v915 = p473.day
			local v916 = p475 / 86400
			if v915 == math.floor(v916) then
				v904 = not p473.guildId or p473.guildId == p_u_471.guildId
				if not v904 then
					error("REFRESH GUILD AND TRY AGAIN", 0)
				end
				if not v_u_1.HasGearRoom(p_u_471) then
					error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
				end
				v905 = v_u_1.GuardianRoll(v895, p474:NextInteger(1, v_u_1.GuardianRollSize))
				if v905 then
					v906, v907, v908, v909 = v_u_27.AddGear(p_u_471, v905.id, p474, {
						["keep"] = true
					})
					if v909 == true then
						v910 = true
					else
						v910 = false
					end
				else
					v910 = nil
					v906 = nil
				end
				p_u_471.guildBossClaims[v903] = v905 and (v905.id or "no_gear") or "no_gear"
				if v895 == 4 then
					v911 = p475 / 86400
					p_u_471.bastionClaimDay = math.floor(v911)
				end
				for v919, v920 in pairs(v_u_1.GuardianRewards(v895, p_u_471, true)) do
					p_u_471[v919] = (p_u_471[v919] or 0) + v920
				end
				v912 = {
					["message"] = v905 and ((v910 and "GEAR STORAGE / " or "GUILD BOSS / ") .. v905.name or "GUILD REWARDS CLAIMED / NO BONUS GEAR") or "GUILD REWARDS CLAIMED / NO BONUS GEAR"
				}
				if v906 then
					v906 = v906.uid
				end
				v912.gear = v906
				if v905 then
					v905 = v905.id
				end
				v912.gearDef = v905
				v912.stored = v910
				return v912
			else
				v904 = false
				if not v904 then
					error("REFRESH GUILD AND TRY AGAIN", 0)
				end
				if not v_u_1.HasGearRoom(p_u_471) then
					error("GEAR STORAGE FULL / FREE SPACE BEFORE COLLECTING MORE", 0)
				end
				v905 = v_u_1.GuardianRoll(v895, p474:NextInteger(1, v_u_1.GuardianRollSize))
				if v905 then
					v906, v907, v908, v909 = v_u_27.AddGear(p_u_471, v905.id, p474, {
						["keep"] = true
					})
					if v909 == true then
						v910 = true
					else
						v910 = false
					end
				else
					v910 = nil
					v906 = nil
				end
				p_u_471.guildBossClaims[v903] = v905 and (v905.id or "no_gear") or "no_gear"
				if v895 == 4 then
					v911 = p475 / 86400
					p_u_471.bastionClaimDay = math.floor(v911)
				end
				for v919, v920 in pairs(v_u_1.GuardianRewards(v895, p_u_471, true)) do
					p_u_471[v919] = (p_u_471[v919] or 0) + v920
				end
				v912 = {
					["message"] = v905 and ((v910 and "GEAR STORAGE / " or "GUILD BOSS / ") .. v905.name or "GUILD REWARDS CLAIMED / NO BONUS GEAR") or "GUILD REWARDS CLAIMED / NO BONUS GEAR"
				}
				if v906 then
					v906 = v906.uid
				end
				v912.gear = v906
				if v905 then
					v905 = v905.id
				end
				v912.gearDef = v905
				v912.stored = v910
				return v912
			end
		end
	end
end
local function v_u_934(p922, p923) -- name: copyForSummon
	-- upvalues: (copy) v_u_1
	if not v_u_1.UD1Studio then
		v931 = table.clone(p922)
		v931.heroes = table.clone(p922.heroes)
		for v932, v933 in ipairs({
			"stats",
			"mission",
			"questPeriods",
			"fighterItems",
			"unseenLoot"
		}) do
			v931[v933] = v_u_1.DeepCopy(p922[v933])
		end
		return v931
	end
	local v926 = p922.winter26
	local v927 = require(script.Parent.WinterState)
	local v928 = v927.day(p923)
	if not p922.rift then
		return v_u_1.DeepCopy(p922)
	end
	local v929 = p922.rift.day
	local v930 = p923 / 86400
	if v929 ~= math.floor(v930) or (not v926 or v928 and not v926.days[tostring(v928)]) or v927.shopEnd <= p923 and v926.converted == nil then
		return v_u_1.DeepCopy(p922)
	end
	local v931 = table.clone(p922)
	v931.heroes = table.clone(p922.heroes)
	for v932, v933 in ipairs({
		"stats",
		"mission",
		"questPeriods",
		"fighterItems",
		"unseenLoot"
	}) do
		v931[v933] = v_u_1.DeepCopy(p922[v933])
	end
	return v931
end
function v_u_27.Apply(p935, p936, p937, p938, p939, p940, p941) -- name: Apply
	-- upvalues: (copy) v_u_934, (copy) v_u_1, (copy) v_u_27, (copy) v_u_921
	if type(p936) ~= "string" or type(p937) ~= "table" then
		return nil, "INVALID REQUEST"
	end
	local v942
	if p940 and p936 == "Summon" then
		v942 = v_u_934(p935, p939)
	else
		v942 = v_u_1.DeepCopy(p935)
	end
	v_u_27.ResetDay(v942, p939)
	local v943 = v942.teamSlot
	local v944 = nil
	if p936 == "Equip" then
		v944 = p937.preset
	elseif p936 == "AutoEquipBest" then
		v944 = p937.slot
	end
	if v944 ~= nil then
		if not v_u_1.CanPreset(v942, v944) then
			return nil, "INVALID TEAM PRESET"
		end
		v_u_1.SwapPreset(v942, v944)
	end
	local v945 = v_u_921
	if not p940 or (p936 ~= "Summon" or not p935) then
		p935 = nil
	end
	local v946, v947 = pcall(v945, v942, p936, p937, p938, p939, p935, p941)
	if v944 and v946 then
		v_u_1.SwapPreset(v942, v943)
	end
	if not v946 then
		return nil, tostring(v947)
	end
	if p936 == "Team" or (p936 == "TeamRemove" or (p936 == "AutoEquipBest" or p936 == "ComboPick")) then
		v_u_1.CleanPicks(v942)
	end
	if v942.settings.autoBond and (p936 == "Team" or (p936 == "TeamRemove" or (p936 == "TeamSlot" or (p936 == "AutoEquipBest" or p936 == "Setting" and p937.key == "autoBond")))) then
		v942.bondFocus = v_u_1.BondTarget(v942) or v942.bondFocus
	end
	v942.revision = v942.revision + 1
	return v942, v947
end
return v_u_27
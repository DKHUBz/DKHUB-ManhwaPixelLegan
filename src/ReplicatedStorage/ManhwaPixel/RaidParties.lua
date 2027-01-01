-- Path : ReplicatedStorage.ManhwaPixel.RaidParties
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.RaidRules)
local v_u_3 = require(script.Parent.BattleEngine)
local v_u_4 = require(script.Parent.Progression)
local v_u_5 = require(script.Parent.FriendPlay)
local v_u_6 = {}
v_u_6.__index = v_u_6
local function v_u_8(p7) -- name: fail
	return false, p7
end
function v_u_6.new(p9, p10, p11, p12) -- name: new
	-- upvalues: (copy) v_u_6
	local v13 = {
		["sessions"] = nil,
		["notify"] = nil,
		["clock"] = nil,
		["rooms"] = nil,
		["nextId"] = 1,
		["version"] = 0,
		["rngFactory"] = nil,
		["sessions"] = p9,
		["notify"] = p10,
		["clock"] = p11 or os.clock,
		["rooms"] = {},
		["rngFactory"] = p12 or function()
			return Random.new()
		end
	}
	local v14 = v_u_6
	return setmetatable(v13, v14)
end
function v_u_6.User(p15, p16) -- name: User
	for v17, v18 in pairs(p15.sessions) do
		if v17.UserId ~= p16 then
			continue
		end
		return v18, v17
	end
end
function v_u_6.Touch(p19, p20) -- name: Touch
	p19.version = p19.version + 1
	if p20 then
		p20.revision = (p20.revision or 0) + 1
		for _, v21 in ipairs(p20.ids) do
			local v22 = p19:User(v21)
			if not v22 then
				continue
			end
			v22.dirty = true
		end
	end
end
local function v_u_25(p23, p24) -- name: roster
	-- upvalues: (copy) v_u_1
	return v_u_1.BossView(p23.p, p24.mode or "raid", p24.boss)
end
function v_u_6.Members(p26, p27) -- name: Members
	-- upvalues: (copy) v_u_1
	local v28 = {}
	for _, v29 in ipairs(p27.ids) do
		local v30, v31 = p26:User(v29)
		local v32 = p26.afkSeats
		if v32 then
			v32 = p26.afkSeats[p27]
		end
		if not v30 and (v32 and v32.uid == v29) then
			v30 = v32.old
			v31 = v30.player
		end
		if not v30 then
			continue
		end
		local v33 = v_u_1.BossView(v30.p, p27.mode or "raid", p27.boss)
		local v34 = {}
		for _, v35 in ipairs(v33.teams[v33.teamSlot]) do
			if not (v_u_1.IsHeroEnabled(v35) and v33.heroes[v35]) then
				continue
			end
			table.insert(v34, v35)
		end
		local v36 = {}
		local v37 = {}
		local v38 = {}
		for _, v39 in ipairs(v34) do
			v36[v39] = v_u_1.DeepCopy(v33.heroes[v39])
			v37[v39] = v_u_1.HeroStats(v33, v39)
			for _, v40 in ipairs(v33.heroes[v39].gear) do
				if not v33.gear[v40] then
					continue
				end
				v38[v40] = v_u_1.DeepCopy(v33.gear[v40])
			end
		end
		local v41 = table.find(v34, p27.picks[v29]) and p27.picks[v29] or v34[1]
		local v42 = {
			["id"] = v29,
			["name"] = v31.DisplayName or v31.Name,
			["team"] = v34,
			["pick"] = v41,
			["heroes"] = v36,
			["stats"] = v37,
			["gear"] = v38,
			["power"] = (v37[v41] or {}).power or 0,
			["speed3"] = v_u_1.HasPass(v33, "speed3"),
			["vip"] = v_u_1.HasPass(v33, "vip"),
			["pet"] = v_u_1.DeepCopy(v33.pets[v33.petId]),
			["ready"] = p27.phase == "result" and p27.auto == true and true or p27.ready[v29] == true
		}
		table.insert(v28, v42)
	end
	return v28
end
function v_u_6.State(p43, p44, p45) -- name: State
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_1
	local v46 = p44.raidRoom
	if v46 then
		v46 = p43.rooms[p44.raidRoom]
	end
	local v47 = {
		["friendIds"] = {},
		["version"] = p43.version,
		["rooms"] = {},
		["dungeons"] = {},
		["friendCount"] = v_u_5.Count(p44),
		["percent"] = v_u_5.Percent(p44),
		["invite"] = v_u_5.Invite(p43, p44)
	}
	for v48 in pairs(p44.friends or {}) do
		local v49 = v47.friendIds
		table.insert(v49, v48)
	end
	for _, v50 in pairs(p43.rooms) do
		if v50.phase ~= "lobby" or (v50.trialRetry or #v50.ids >= 4) then
			continue
		end
		local v51, v52 = p43:User(v50.leader)
		if not v51 then
			continue
		end
		local v53 = v50.mode == "dungeon" and v47.dungeons or v47.rooms
		local v54 = {
			["mode"] = v50.mode,
			["id"] = v50.id,
			["name"] = v52.DisplayName or v52.Name,
			["boss"] = v50.boss,
			["diff"] = v50.diff,
			["core"] = v50.core,
			["reserve"] = v50.reserve,
			["count"] = #v50.ids
		}
		table.insert(v53, v54)
	end
	table.sort(v47.rooms, function(p55, p56)
		return p55.id < p56.id
	end)
	if v46 then
		if p45 then
			p45.roomMembers = p45.roomMembers or {}
		end
		local v57
		if p45 then
			v57 = p45.roomMembers[v46]
		else
			v57 = p45
		end
		if not v57 then
			v57 = p43:Members(v46)
			if p45 then
				p45.roomMembers[v46] = v57
			end
		end
		local v58 = {
			["mode"] = v46.mode,
			["id"] = v46.id,
			["revision"] = v46.revision,
			["leader"] = v46.leader,
			["boss"] = v46.boss,
			["diff"] = v46.diff,
			["core"] = v46.core,
			["reserve"] = v46.reserve,
			["phase"] = v46.phase,
			["members"] = v57
		}
		local v59 = v_u_2.Squad
		local v60 = v46.order
		local v61
		if v46 then
			if v46.mode == "dungeon" then
				v61 = v46.diff == 3 and true or v46.diff == 4
			else
				v61 = false
			end
		else
			v61 = v46
		end
		v58.squad = v59(v57, v60, v61)
		v58.votes = v_u_1.DeepCopy(v46.votes)
		local v62 = (v46.deadline or p43.clock()) - p43.clock()
		v58.left = math.max(0, v62)
		v58.maxSpeed = v_u_2.MaxSpeed(v57)
		v58.petOwner = v46.petOwner
		v58.auto = v46.auto == true
		local v63 = v46.trialRetry
		if v63 then
			v63 = v46.trialRetry.id
		end
		v58.retryId = v63
		v47.party = v58
	end
	return v47
end
function v_u_6.ClearRetryCountdown(p64, p65) -- name: ClearRetryCountdown
	if p65.phase == "result" then
		for _, v66 in ipairs(p65.ids) do
			local v67 = p64:User(v66)
			if v67 then
				v67 = v67.result
			end
			if not v67 or v67.mode ~= p65.mode then
				continue
			end
			if p65.mode == "dungeon" then
				v67.dungeonRetryIn = nil
				v67.dungeonWait = nil
			else
				if p65.mode ~= "raid" then
					continue
				end
				v67.raidRetryIn = nil
				v67.raidWait = nil
			end
		end
	end
end
function v_u_6.SetAuto(p68, p69, p70) -- name: SetAuto
	-- upvalues: (copy) v_u_2
	local v71 = p70 == true
	if not v71 then
		p69.trialRetry = nil
	end
	if p69.mode ~= "dungeon" or p69.auto ~= v71 then
		if p69.auto ~= v71 and p69.phase == "result" then
			if p69.mode == "dungeon" then
				p69.deadline = p68.clock() + v_u_2.ResultTimeout
			end
			p68:ClearRetryCountdown(p69)
			p69.ready = {}
			if v71 then
				local v72 = p69.autoAt or 0
				local v73 = p68.clock() + v_u_2.AutoDelay
				p69.autoAt = math.max(v72, v73)
				local v74 = p69.deadline or 0
				local v75 = p69.autoAt + v_u_2.AutoDelay
				p69.deadline = math.max(v74, v75)
			end
		end
		p69.auto = v71
		p68:Touch(p69)
	end
end
function v_u_6.Available(_, p76, p77, p78) -- name: Available
	-- upvalues: (copy) v_u_8, (copy) v_u_1
	if p76.tradeRoom or p76.p.tradePending then
		return v_u_8("FINISH OR CANCEL THE TRADE FIRST")
	elseif p76.raidRoom then
		return v_u_8("LEAVE YOUR CURRENT PARTY FIRST")
	elseif p76.p.onboarding and not p76.p.onboarding.done then
		return v_u_8("FINISH THE STARTER SUMMON FIRST")
	elseif p76.b and (not p76.b.done and (p76.b.mode == "duel" or (p76.b.mode == "rush" or p76.b.mode == "guild"))) then
		return v_u_8("FINISH YOUR CURRENT BATTLE FIRST")
	elseif v_u_1.CanFarmGear(p76.p) then
		if v_u_1.RaidTeamPending(p76.p, p77, p78) then
			return v_u_8("CHECKING TEAM 5 PASS")
		else
			return v_u_1.ValidateTeam(v_u_1.BossView(p76.p, p77, p78))
		end
	else
		return v_u_8("FREE GEAR STORAGE BEFORE JOINING")
	end
end
function v_u_6.Leave(p79, p80, p81, p82) -- name: Leave
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if not p80.raidRoom then
		return true
	end
	local v83 = p79.rooms[p80.raidRoom]
	local v84
	if v83 then
		if v83.mode == "dungeon" then
			v84 = v83.diff == 3 and true or v83.diff == 4
		else
			v84 = false
		end
	else
		v84 = v83
	end
	if v84 and v83.auto then
		p79:SetAuto(v83, false)
	end
	if v83 and (v83.trial and p80.rift == v83.trial) then
		require(script.Parent.UD1DungeonParty).depart(p80)
	end
	if v83 and (p79.afkSeats and p79.afkSeats[v83]) then
		p81:SetAttribute("AfkPartyWait", nil)
	end
	p80.raidRoom = nil
	p80.raidShared = nil
	p80.b = p80.raidPriorBattle
	p80.result = p80.raidPriorResult
	p80.raidPriorBattle = nil
	p80.raidPriorResult = nil
	p80.sentBattle = nil
	p80.dirty = true
	if not p80.b and (not p80.result and (p80.p.onboarding and p80.p.onboarding.done)) then
		p80.joinPending = true
	end
	if p80.b then
		local v85 = p80.b
		local v86 = p80.p.settings.speed
		local v87 = v_u_1.MaxSpeed
		local v88 = p80.p
		v85.speed = math.min(v86, v87(v88))
		p80.b.auto = p80.p.settings.auto
		p80.b.secretSkip = p80.p.settings.secretSkip
		p80.b.secretAuto = p80.p.settings.secretAuto
		p80.b.rushAuto = p80.p.settings.rushAuto ~= false
		p80.b.resetAt = p80.p.settings.waveReset or 0
	end
	if not v83 then
		return true
	end
	for v89, v90 in ipairs(v83.ids) do
		if v90 ~= p81.UserId then
			continue
		end
		table.remove(v83.ids, v89)
	end
	v83.picks[p81.UserId] = nil
	local v91 = v83.votes
	local v92 = p81.UserId
	v91[tostring(v92)] = nil
	v83.ready[p81.UserId] = nil
	for v93, v94 in pairs(v83.votes) do
		if v94 ~= p81.UserId then
			continue
		end
		v83.votes[v93] = nil
	end
	if #v83.ids == 0 then
		p79.rooms[v83.id] = nil
		p79:Touch()
		return true
	end
	if v83.leader == p81.UserId then
		v83.leader = v83.ids[1]
		if p82 ~= "afkTimeout" then
			local v95 = p79:User(v83.leader)
			if v83.mode == "dungeon" then
				if v83.auto then
					p79:SetAuto(v83, false)
				end
			else
				v83.auto = v95 and v95.p.settings.raidAuto == true and true or false
			end
		end
		if v83.battle then
			v83.battle.paused = false
		end
		if v83.phase == "result" then
			p79:ClearRetryCountdown(v83)
			v83.ready = {}
			local v96 = v83.autoAt or 0
			local v97 = p79.clock() + v_u_2.AutoDelay
			v83.autoAt = math.max(v96, v97)
			if v83.auto then
				local v98 = v83.deadline or 0
				local v99 = v83.autoAt + v_u_2.AutoDelay
				v83.deadline = math.max(v98, v99)
			end
		end
	end
	if v83.phase == "vote" then
		v83.phase = "lobby"
		v83.votes = {}
		v83.deadline = nil
	end
	if v83.battle then
		for _, v100 in ipairs(v83.battle.units) do
			if v100.ownerId ~= p81.UserId then
				continue
			end
			v100.ownerAuto = true
		end
	end
	p79:Touch(v83)
	p80.dirty = true
	return true
end
function v_u_6.Lobby(p101, p102) -- name: Lobby
	p102.phase = "lobby"
	p102.battle = nil
	p102.deadline = nil
	p102.autoAt = nil
	p102.votes = {}
	p102.ready = {}
	p102.petOwner = nil
	for _, v103 in ipairs(p102.ids) do
		local v104 = p101:User(v103)
		if not v104 then
			continue
		end
		v104.b = nil
		v104.result = nil
		v104.raidShared = nil
		v104.sentBattle = nil
		v104.dirty = true
	end
	p101:Touch(p102)
end
function v_u_6.PrepareForBattle(p105, p106) -- name: PrepareForBattle
	-- upvalues: (copy) v_u_8
	for _, v107 in ipairs(p106.ids) do
		local v108 = p105:User(v107)
		local v109 = v108 and (not v108.p.tradePending and v108.tradeRoom)
		if v109 then
			v109 = v108.tradeRoom.joined
		end
		if not v109 then
			continue
		end
		return v_u_8("FINISH OR CANCEL THE TRADE FIRST")
	end
	for _, v110 in ipairs(p106.ids) do
		local v111 = p105:User(v110)
		if not (v111 and v111.tradeRoom) then
			continue
		end
		if not p105.trades then
			return v_u_8("FINISH OR CANCEL THE TRADE FIRST")
		end
		p105.trades:Close(v111.tradeRoom, "TRADE CANCELLED")
	end
	return true
end
function v_u_6.RaidWait(p112, p113) -- name: RaidWait
	-- upvalues: (copy) v_u_2
	if p113.mode == "dungeon" then
		return 0
	end
	local v114 = p112.clock()
	local v115 = 0
	for _, v116 in ipairs(p113.ids) do
		local v117 = p112:User(v116)
		if not v117 then
			continue
		end
		local v118 = v_u_2.Wait
		v115 = math.max(v115, v118(v117, v114))
	end
	return v115
end
function v_u_6.Begin(p119, p120) -- name: Begin
	-- upvalues: (copy) v_u_8, (copy) v_u_2, (copy) v_u_1, (copy) v_u_25, (copy) v_u_3
	local v121
	if p120 then
		if p120.mode == "dungeon" then
			v121 = p120.diff == 3 and true or p120.diff == 4
		else
			v121 = false
		end
	else
		v121 = p120
	end
	if v121 and #p120.ids < 2 then
		return v_u_8("NEED 2 TO 4 PLAYERS")
	end
	local v122 = p119:RaidWait(p120)
	if v122 > 0 then
		return v_u_8("RAID READY IN " .. v122 .. "s")
	end
	local v123, v124 = p119:PrepareForBattle(p120)
	if not v123 then
		return v_u_8(v124)
	end
	if p119.clock() - (p120.lastStart or -100) < v_u_2.StartGap then
		return v_u_8("WAIT A MOMENT BEFORE THE NEXT RAID")
	end
	for _, v125 in ipairs(p120.ids) do
		local v126 = p119:User(v125)
		local v127
		if v126 then
			v127 = v_u_1.RaidTeamPending(v126.p, p120.mode or "raid", p120.boss)
		else
			v127 = v126
		end
		if not (v126 and (v127 or (v126.tx or (v126.receiptBusy or v126.p.tradePending)))) then
			continue
		end
		if p120.deadline and p119.clock() >= p120.deadline + (p120.phase == "vote" and (v_u_2.ResultTimeout or 0) or 0) then
			p119:Lobby(p120)
		end
		return v_u_8(v127 and "CHECKING TEAM 5 PASS" or "PLEASE WAIT FOR YOUR CURRENT REQUEST")
	end
	local v128 = p119:Members(p120)
	local v129 = {}
	for _, v130 in ipairs(v128) do
		local v131 = p119:User(v130.id)
		if not (v131 and (v_u_1.ValidateTeam(v_u_25(v131, p120)) and v_u_1.CanFarmGear(v131.p))) then
			p119:Lobby(p120)
			return v_u_8("A MEMBER IS NOT READY / CHECK TEAM AND GEAR STORAGE")
		end
		v129[v130.id] = v_u_1.BossView(v131.p, p120.mode or "raid", p120.boss)
	end
	local v132 = v_u_2.PetWinner(v128, p120.votes, p120.leader)
	local v133
	if v132 then
		v133 = v132.id
	else
		v133 = v132
	end
	p120.petOwner = v133
	local v134
	if p120 then
		if p120.mode == "dungeon" then
			v134 = p120.diff == 3 and true or p120.diff == 4
		else
			v134 = false
		end
	else
		v134 = p120
	end
	if v134 then
		return require(script.Parent.UD1DungeonParty).begin(p119, p120, v128, v129, v132)
	end
	p120.ledger = {}
	local v135 = v_u_3.Cooperative
	local v136 = v_u_2.Squad(v128, p120.order)
	local v137 = {
		["mode"] = p120.mode or "raid",
		["raidHero"] = p120.boss,
		["diff"] = p120.diff
	}
	local v138 = p119.rngFactory()
	local v139
	if v132 then
		v139 = v132.pet
	else
		v139 = v132
	end
	if v132 then
		v132 = v129[v132.id].petSkins
	end
	local v140 = v135(v128, v136, v129, v137, v138, v139, v132)
	p120.battle = v140
	p120.phase = "battle"
	p120.deadline = nil
	p120.ready = {}
	p120.settled = {}
	p120.lastStart = p119.clock()
	for _, v141 in ipairs(p120.ids) do
		local v142, v143 = p119:User(v141)
		v142.b = v140
		v142.raidShared = true
		v142.isDuelGuest = false
		v142.result = nil
		v142.sentBattle = nil
		v142.dirty = true
		p119.notify(v143, v142, true)
	end
	p119:Touch(p120)
	return true
end
function v_u_6.Handle(p144, p145, p146, p147, p148) -- name: Handle
	-- upvalues: (copy) v_u_8, (copy) v_u_5, (copy) v_u_2, (copy) v_u_1
	local v149 = p145.raidRoom
	if v149 then
		v149 = p144.rooms[p145.raidRoom]
	end
	local v150 = p146.UserId
	if p147 == "RaidBrowse" then
		return true
	end
	if p147 == "RaidInvite" then
		if not v149 or (p148.room ~= v149.id or not (p145.friends and p145.friends[p148.user])) then
			return v_u_8("SELECT A FRIEND IN THIS SERVER")
		end
		if (p145.nextPartyInvite or 0) > p144.clock() then
			return v_u_8("PLEASE WAIT A MOMENT")
		end
		local v151, v152 = v_u_5.Offer(p144, p146, p144:User(p148.user), v149)
		if v151 then
			p145.nextPartyInvite = p144.clock() + 3
		end
		return v151, v152
	end
	if p147 == "RaidDismiss" then
		p145.partyInvite = nil
		return true
	end
	if p147 == "RaidCreate" then
		local v153, v154 = p144:Available(p145, p148.mode or "raid", p148.boss)
		if not v153 then
			return v_u_8(v154)
		end
		local v155 = p148.mode == "dungeon"
		if p148.mode ~= nil and (not v155 and p148.mode ~= "raid") then
			return v_u_8("INVALID PARTY MODE")
		end
		if v155 then
			local v156 = p148.diff
			if v156 == 3 or v156 == 4 then
				local v157, v158 = require(script.Parent.UD1DungeonParty).allowed(p145, v156)
				if not v157 then
					return v_u_8(v158)
				end
				p148 = {
					["boss"] = "shadow",
					["diff"] = nil,
					["core"] = nil,
					["reserve"] = nil,
					["diff"] = v156,
					["core"] = p148.challenge == true,
					["reserve"] = p148.reserve ~= false
				}
			else
				if v156 ~= nil and (v156 ~= 1 and v156 ~= 2) then
					return v_u_8("INVALID DIFFICULTY")
				end
				p148 = {
					["boss"] = "shadow",
					["diff"] = nil,
					["diff"] = v156 or 1
				}
			end
		end
		if not (v155 or v_u_2.Bosses[p148.boss] and v_u_2.Difficulty(p148.diff)) then
			return v_u_8("SELECT A RAID AND DIFFICULTY")
		end
		local v159 = {
			["mode"] = nil,
			["id"] = nil,
			["leader"] = nil,
			["boss"] = nil,
			["diff"] = nil,
			["core"] = nil,
			["reserve"] = nil,
			["ids"] = nil,
			["picks"] = nil,
			["votes"] = nil,
			["ready"] = nil,
			["phase"] = "lobby",
			["auto"] = nil,
			["mode"] = v155 and "dungeon" or "raid"
		}
		local v160 = p144.nextId
		v159.id = tostring(v160)
		v159.leader = v150
		v159.boss = p148.boss
		v159.diff = p148.diff
		local v161
		if v155 then
			v161 = p148.core
		else
			v161 = v155
		end
		v159.core = v161
		local v162
		if v155 then
			v162 = p148.reserve
		else
			v162 = v155
		end
		v159.reserve = v162
		v159.ids = { v150 }
		v159.picks = {}
		v159.votes = {}
		v159.ready = {}
		local v163 = not v155
		if v163 then
			v163 = p145.p.settings.raidAuto == true
		end
		v159.auto = v163
		p144.nextId = p144.nextId + 1
		p144.rooms[v159.id] = v159
		p145.raidRoom = v159.id
		p145.raidPriorBattle = p145.b
		p145.raidPriorResult = p145.result
		p145.b = nil
		p145.result = nil
		p144:Touch(v159)
		return true
	end
	if p147 == "RaidJoin" then
		local v164 = p148.room
		local v165
		if type(v164) == "string" then
			v165 = p144.rooms[p148.room]
		else
			v165 = false
		end
		if not v165 or (v165.phase ~= "lobby" or (v165.trialRetry or #v165.ids >= 4)) then
			return v_u_8("PARTY IS FULL OR HAS STARTED")
		end
		local v166, v167 = p144:Available(p145, v165.mode or "raid", v165.boss)
		if not v166 then
			return v_u_8(v167)
		end
		local v168
		if v165 then
			if v165.mode == "dungeon" then
				v168 = v165.diff == 3 and true or v165.diff == 4
			else
				v168 = false
			end
		else
			v168 = v165
		end
		if v168 then
			local v169, v170 = require(script.Parent.UD1DungeonParty).allowed(p145, v165.diff)
			if not v169 then
				return v_u_8(v170)
			end
		end
		local v171 = v165.ids
		table.insert(v171, v150)
		p145.raidRoom = v165.id
		p145.raidPriorBattle = p145.b
		p145.raidPriorResult = p145.result
		p145.b = nil
		p145.result = nil
		p144:Touch(v165)
		return true
	end
	if p147 == "RaidLeave" then
		if v149 and (p148.room and p148.room ~= v149.id) then
			return v_u_8("RAID PARTY CHANGED")
		elseif p148.after and (not v149 or (not v149.trialRetry or v149.trialRetry.id ~= p148.after)) then
			return v_u_8("DUNGEON PARTY CHANGED")
		else
			return p144:Leave(p145, p146)
		end
	end
	if p147 == "RaidClose" then
		if not v149 or (v149.leader ~= v150 or v149.phase == "battle") then
			return v_u_8("ONLY THE LEADER MAY CLOSE AN INACTIVE PARTY")
		end
		local v172 = table.clone(v149.ids)
		for _, v173 in ipairs(v172) do
			local v174, v175 = p144:User(v173)
			if not v174 then
				continue
			end
			p144:Leave(v174, v175)
		end
		return true
	end
	if not v149 then
		return v_u_8("JOIN A RAID PARTY FIRST")
	end
	if v149.mode == "dungeon" and p147 == "RaidConfigure" then
		return v_u_8("DUNGEON HAS FIXED FLOORS")
	end
	if p147 == "RaidDungeonAuto" then
		if p148.after and (not v149.trialRetry or v149.trialRetry.id ~= p148.after) then
			return v_u_8("DUNGEON PARTY CHANGED")
		end
		local v176
		if v149 then
			if v149.mode == "dungeon" then
				v176 = v149.diff == 3 and true or v149.diff == 4
			else
				v176 = false
			end
		else
			v176 = v149
		end
		if v176 and v149.phase ~= "lobby" then
			return v_u_8("DUNGEON PARTY CHANGED")
		end
		if v149.mode ~= "dungeon" or v149.id ~= p148.room then
			return v_u_8("DUNGEON PARTY CHANGED")
		end
		if v150 ~= v149.leader then
			return v_u_8("ONLY THE LEADER CAN SET DUNGEON REPEAT")
		end
		local v177 = p148.value
		if type(v177) ~= "boolean" then
			return v_u_8("INVALID SETTING VALUE")
		end
		if p148.phase ~= v149.phase or v149.phase ~= "lobby" and (not v149.battle or p148.battle ~= v149.battle.id) then
			return v_u_8("DUNGEON PARTY CHANGED")
		end
		p144:SetAuto(v149, p148.value)
		return true
	end
	if v149.trialRetry and (p147 == "RaidStart" or (p147 == "RaidMove" or p147 == "RaidPick")) then
		return v_u_8("DUNGEON REPEAT ON")
	end
	if p147 == "RaidPick" then
		if v149.phase ~= "lobby" then
			return v_u_8("THE SQUAD IS LOCKED DURING A RAID")
		end
		local v178 = v_u_1.BossView(p145.p, v149.mode or "raid", v149.boss)
		if not (table.find(v178.teams[v178.teamSlot], p148.key) and (v_u_1.IsHeroEnabled(p148.key) and p145.p.heroes[p148.key])) then
			return v_u_8("SELECT ONE OF YOUR EQUIPPED HUNTERS")
		end
		v149.picks[v150] = p148.key
		v149.order = nil
		p144:Touch(v149)
		return true
	end
	if p147 == "RaidConfigure" then
		if v150 ~= v149.leader or v149.phase ~= "lobby" then
			return v_u_8("ONLY THE LEADER MAY EDIT A LOBBY")
		end
		if p148.boss and not v_u_2.Bosses[p148.boss] or p148.diff and not v_u_2.Difficulty(p148.diff) then
			return v_u_8("INVALID RAID CONFIGURATION")
		end
		if p148.boss and p148.boss ~= v149.boss then
			for _, v179 in ipairs(v149.ids) do
				local v180 = p144:User(v179)
				if v180 and v_u_1.RaidTeamPending(v180.p, v149.mode or "raid", p148.boss) then
					return v_u_8("CHECKING TEAM 5 PASS")
				end
				if v180 and v_u_1.ValidateTeam(v_u_1.BossView(v180.p, v149.mode or "raid", p148.boss)) then
					continue
				end
				return v_u_8("A MEMBER IS NOT READY / CHECK TEAM AND GEAR STORAGE")
			end
			v149.boss = p148.boss
			v149.picks = {}
			v149.order = nil
		end
		v149.diff = p148.diff or v149.diff
		p144:Touch(v149)
		return true
	end
	if p147 ~= "RaidMove" then
		if p147 == "RaidStart" then
			if v150 ~= v149.leader or v149.phase ~= "lobby" then
				return v_u_8("ONLY THE LEADER MAY START THE LOBBY")
			end
			if p144.clock() - (v149.lastStart or -100) < v_u_2.StartGap then
				return v_u_8("WAIT A MOMENT BEFORE STARTING AGAIN")
			end
			local v181 = p144:RaidWait(v149)
			if v181 > 0 then
				return v_u_8("RAID READY IN " .. v181 .. "s")
			end
			local v182 = p144:Members(v149)
			if #v_u_2.Squad(v182, v149.order) < 1 then
				return v_u_8("EQUIP A HUNTER FIRST")
			end
			v149.votes = {}
			local v183 = 0
			for _, v184 in ipairs(v182) do
				if not v184.pet then
					continue
				end
				v183 = v183 + 1
			end
			if v183 <= 1 or v149.mode == "dungeon" then
				return p144:Begin(v149)
			end
			local v185, v186 = p144:PrepareForBattle(v149)
			if not v185 then
				return v_u_8(v186)
			end
			v149.phase = "vote"
			v149.deadline = p144.clock() + v_u_2.VoteTime
		elseif p147 == "RaidVote" then
			if v149.phase ~= "vote" then
				return v_u_8("PET VOTING IS CLOSED")
			end
			local v187 = p144:User(p148.owner)
			if not (table.find(v149.ids, p148.owner) and (v187 and v187.p.pets[v187.p.petId])) then
				return v_u_8("SELECT A PET IN THIS PARTY")
			end
			v149.votes[tostring(v150)] = p148.owner
		else
			if p147 ~= "RaidReady" then
				if p147 ~= "RaidLobby" then
					return v_u_8("UNKNOWN RAID REQUEST")
				end
				if v150 ~= v149.leader or v149.phase ~= "result" then
					return v_u_8("ONLY THE LEADER MAY RETURN THE PARTY TO THE LOBBY")
				end
				p144:Lobby(v149)
				return true
			end
			if v149.phase ~= "result" then
				return v_u_8("WAIT FOR THE RAID RESULT")
			end
			if v149.auto then
				return v_u_8(v149.mode == "dungeon" and "DUNGEON REPEAT ON" or "AUTO RAID IS ON")
			end
			v149.ready[v150] = p148.value == true
			if not v149.ready[v150] then
				p144:ClearRetryCountdown(v149)
			end
		end
		p144:Touch(v149)
		return true
	end
	if v150 ~= v149.leader or v149.phase ~= "lobby" then
		return v_u_8("ONLY THE LEADER MAY MOVE SQUAD POSITIONS")
	end
	local v188 = v_u_2.Squad
	local v189 = p144:Members(v149)
	local v190 = v149.order
	local v191
	if v149 then
		if v149.mode == "dungeon" then
			v191 = v149.diff == 3 and true or v149.diff == 4
		else
			v191 = false
		end
	else
		v191 = v149
	end
	local v192 = v188(v189, v190, v191)
	local v193 = p148.from
	if type(v193) ~= "number" then
		return v_u_8("SELECT TWO SQUAD POSITIONS")
	end
	local v194 = p148.to
	if type(v194) ~= "number" or (p148.from % 1 ~= 0 or (p148.to % 1 ~= 0 or not (v192[p148.from] and v192[p148.to]))) then
		return v_u_8("SELECT TWO SQUAD POSITIONS")
	end
	local v195 = p148.from
	local v196 = p148.to
	local v197 = v192[p148.to]
	local v198 = v192[p148.from]
	v192[v195] = v197
	v192[v196] = v198
	v149.order = {}
	for _, v199 in ipairs(v192) do
		local v200 = v149.order
		local v201 = v199.id
		table.insert(v200, v201)
	end
	p144:Touch(v149)
	return true
end
function v_u_6.Control(p202, p203, p204, p205, p206) -- name: Control
	-- upvalues: (copy) v_u_8, (copy) v_u_2
	local v207 = p203.raidRoom
	if v207 then
		v207 = p202.rooms[p203.raidRoom]
	end
	if not v207 then
		return true
	end
	if p205 == "RaidBrowse" then
		return true
	end
	if p202.afkSeats and (p202.afkSeats[v207] and (p205 ~= "RaidLeave" and (p205:sub(1, 4) == "Raid" or (p205 == "Pause" or (p205 == "Rescue" or p205 == "Setting" and p206.key == "raidAuto"))))) then
		return v_u_8("WAITING FOR PARTY MEMBER TO REJOIN")
	end
	if p205 == "BossTeam" or p205 == "AutoEquipBest" then
		return v_u_8("LEAVE THE PARTY TO CHANGE YOUR EQUIPPED LOADOUT")
	end
	if v207.mode == "dungeon" and (p205 == "Setting" and p206.key == "raidAuto") then
		return v_u_8("AUTO RAID IS FOR RAIDS ONLY")
	end
	if p205 == "Setting" and (p206.key == "raidAuto" and p204.UserId ~= v207.leader) then
		return v_u_8("ONLY THE RAID LEADER MAY CHANGE AUTO RAID")
	end
	if p205 == "Start" or (p205 == "DuelRequest" or p205 == "DuelAccept") then
		return v_u_8(v207.mode == "dungeon" and "LEAVE THE DUNGEON PARTY FIRST" or "LEAVE THE RAID PARTY BEFORE CHANGING MODES")
	end
	if p205 == "Awaken" then
		return true
	end
	if v207.phase ~= "battle" then
		return p205 ~= "Team" and (p205 ~= "TeamSlot" and (p205 ~= "TeamRemove" and p205 ~= "PetEquip")) and true or v_u_8("LEAVE THE PARTY TO CHANGE YOUR EQUIPPED LOADOUT")
	end
	local v208 = v207.battle
	if p205 == "Pause" and p204.UserId ~= v207.leader then
		return v_u_8("ONLY THE RAID LEADER MAY PAUSE")
	end
	if p205 == "Ult" or p205 == "GearSkill" then
		local v209 = p206.slot
		local v210 = v208:Find("H" .. tostring(v209))
		if not v210 or v210.ownerId ~= p204.UserId then
			return v_u_8("YOU MAY ONLY CONTROL YOUR OWN HUNTER")
		end
	end
	if p205 == "Setting" and p206.key == "speed" then
		if p204.UserId ~= v207.leader then
			return v_u_8("ONLY THE RAID LEADER MAY CHANGE SPEED")
		end
		if p206.value == 3 and v_u_2.MaxSpeed(p202:Members(v207)) < 3 then
			return v_u_8("ALL RAID MEMBERS NEED THE 3x SPEED PASS")
		end
	end
	return p205 ~= "Team" and (p205 ~= "TeamSlot" and (p205 ~= "TeamRemove" and p205 ~= "PetEquip")) and true or v_u_8("LOADOUTS ARE LOCKED UNTIL THE RAID ENDS")
end
function v_u_6.Step(p211, p212, p213) -- name: Step
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_25
	for _, v214 in pairs(p211.rooms) do
		if p211.afkSeats and p211.afkSeats[v214] then
			continue
		end
		if v214.trial then
			require(script.Parent.UD1DungeonParty).step(v214.trial, p212, os.time())
		elseif v214.trialRetry then
			require(script.Parent.UD1DungeonParty).retry(p211, v214)
		elseif v214.phase == "vote" then
			local v215 = 0
			for _ in pairs(v214.votes) do
				v215 = v215 + 1
			end
			if p211.clock() < (v214.deadline or 0) and #v214.ids > v215 then
				break
			end
			p211:Begin(v214)
		elseif v214.phase == "battle" then
			local v216 = v214.battle
			local v217 = v216.speed
			local v218 = 3
			local v219 = false
			for _, v220 in ipairs(v214.ids) do
				local v221 = p211:User(v220)
				v217 = v221 and v220 == v214.leader and (v221.p.settings.speed or 1) or v217
				v218 = not (v221 and v_u_1.HasPass(v221.p, "speed3")) and 2 or v218
				if v221 and (not v221.tx and (not v221.receiptBusy and v_u_1.CanFarmGear(v221.p))) then
					continue
				end
				v219 = true
			end
			v216.speed = math.min(v217, v218)
			v216.lootBlocked = v219
			if not v219 then
				v216.allowRescue = false
				if v216.mode == "raid" and not v216.rescueUsed then
					for _, v222 in ipairs(v214.ids) do
						local v223 = p211:User(v222)
						if not (v223 and v_u_1.CanRescue(v223.p, os.time())) then
							continue
						end
						v216.allowRescue = true
					end
				end
				v216:Step(p212)
			end
			if not v219 and (v216.mode == "dungeon" and (v216.pendingWaveReward or (v216.crestRolls or 0) > 0)) then
				for _, v224 in ipairs(v214.ids) do
					local v225 = p211:User(v224)
					local v226 = tostring(v224)
					local v227 = v214.ledger[v226]
					if not v227 then
						v227 = {
							["mode"] = "dungeon",
							["diff"] = nil,
							["team"] = nil,
							["diff"] = v216.diff,
							["team"] = {}
						}
						for _, v228 in ipairs(v216.units) do
							if v228.ownerId ~= v224 or (not v228.key or v228.summoned) then
								continue
							end
							local v229 = v227.team
							local v230 = v228.key
							table.insert(v229, v230)
						end
						v214.ledger[v226] = v227
					end
					v225.p.now = os.time()
					v227.crestRolls = v216.crestRolls
					if v_u_4.CrestDrops(v225.p, v227, v225.rng) > 0 then
						v225.dirty = true
					end
					if not v216.pendingWaveReward or v227.wave == v216.wave then
						continue
					end
					v227.wave = v216.wave
					v227.waveBoss = v216.waveBoss
					v_u_4.RewardWave(v225.p, v227, v225.rng, p213, v_u_5.Percent(v225))
					local v231 = v225.p
					v231.revision = v231.revision + 1
					v225.dirty = true
				end
				v216.pendingWaveReward = false
				v216.crestRolls = nil
			end
			if not v216.done or v219 then
				break
			end
			for _, v232 in ipairs(v214.ids) do
				local v233 = p211:User(v232)
				if not v233 or v214.settled[v232] then
					continue
				end
				local v234 = {}
				local v235 = {}
				for _, v236 in ipairs(v216.units) do
					if v236.ownerId ~= v232 or (not v236.key or (v236.summoned or v234[v236.key])) then
						continue
					end
					local v237 = v236.key
					table.insert(v235, v237)
					v234[v236.key] = true
				end
				local v238 = {
					["id"] = nil,
					["mode"] = "raid",
					["wave"] = 1,
					["waveBoss"] = true,
					["diff"] = nil,
					["raidHero"] = nil,
					["team"] = nil,
					["win"] = nil,
					["units"] = nil,
					["dropRules"] = nil,
					["id"] = v216.id,
					["diff"] = v216.diff,
					["raidHero"] = v216.raidHero,
					["team"] = v235,
					["win"] = v216.win,
					["units"] = v216.units,
					["dropRules"] = p213
				}
				v233.p.now = os.time()
				if v216.mode == "dungeon" then
					local v239 = v214.ledger[tostring(v232)] or {}
					v238.mode = "dungeon"
					v238.wave = v216.wave
					v238.crestLoot = v239.crestLoot
					v238.modeLoot = v239.modeLoot
				elseif v216.win then
					v238.raidGemPercent = v_u_2.PartyGemPercent(v216, v232)
					v238.crestRolls = v216.crestRolls
					v_u_4.CrestDrops(v233.p, v238, v233.rng)
					v_u_4.RewardWave(v233.p, v238, v233.rng, p213, v_u_5.Percent(v233))
				end
				local v240 = v_u_4.RewardResult(v233.p, v238, v233.rng, v_u_5.Percent(v233))
				if v216.mode == "raid" then
					v_u_2.Finish(v233, p211.clock())
				end
				if v216.win then
					v_u_5.Victory(v233, v214.ids, v233.p.now, v240)
				end
				for v241, v242 in pairs(v216.counts) do
					local v243 = v241 == "specials" and ((v216.ownerSpecials or {})[v232] or 0) or v242
					if v243 <= 0 then
						continue
					end
					v_u_4.Count(v233.p, v241, v243)
				end
				local v244 = {
					["win"] = nil,
					["mode"] = nil,
					["wave"] = nil,
					["damage"] = nil,
					["reward"] = nil,
					["time"] = nil,
					["cooperative"] = true,
					["win"] = v216.win,
					["mode"] = v216.mode,
					["wave"] = v216.wave
				}
				local v245 = v216.totalDamage
				v244.damage = math.floor(v245)
				v244.reward = v240
				local v246 = v216.time
				v244.time = math.floor(v246)
				v233.result = v244
				v214.settled[v232] = true
				v233.dirty = true
			end
			v216.rewarded = true
			v214.phase = "result"
			v214.deadline = p211.clock() + v_u_2.ResultTimeout
			local v247 = p211.clock() + v_u_2.AutoDelay
			local v248 = (v214.lastStart or -100) + v_u_2.StartGap
			v214.autoAt = math.max(v247, v248)
			v214.ready = {}
			p211:Touch(v214)
		else
			if v214.phase ~= "result" then
				continue
			end
			local v249 = v214.auto == true
			if not v249 then
				v249 = true
				for _, v250 in ipairs(v214.ids) do
					if v214.ready[v250] then
						continue
					end
					v249 = false
				end
			end
			local v251 = nil
			if v249 and (v214.mode == "raid" or v214.mode == "dungeon") then
				local v252 = v214.autoAt - p211.clock()
				local v253 = math.ceil(v252)
				local v254 = math.max(0, v253)
				if v254 == 0 then
					for _, v255 in ipairs(v214.ids) do
						local v256 = p211:User(v255)
						if v256 and v_u_1.RaidTeamPending(v256.p, v214.mode, v214.boss) then
							v251 = "CHECKING TEAM 5 PASS"
						elseif v256 and (v_u_1.CanFarmGear(v256.p) and v_u_1.ValidateTeam(v_u_25(v256, v214))) then
							local v257 = v256 and (not v256.p.tradePending and v256.tradeRoom)
							if v257 then
								v257 = v256.tradeRoom.joined
							end
							if v257 then
								v251 = "WAITING FOR TRADE"
							else
								if not (v256.tx or v256.receiptBusy) then
									continue
								end
								v251 = "WAITING FOR PARTY DATA"
							end
						else
							v251 = "CHECK PARTY TEAMS AND GEAR SPACE"
						end
					end
				end
				for _, v258 in ipairs(v214.ids) do
					local v259 = p211:User(v258)
					if not (v259 and v259.result) then
						continue
					end
					if v214.mode == "dungeon" then
						v259.result.dungeonRetryIn = v254
						v259.result.dungeonWait = v251
					else
						v259.result.raidRetryIn = v254
						v259.result.raidWait = v251
					end
				end
			end
			if v249 and (not v251 and p211.clock() >= v214.autoAt) then
				v214.votes = v214.votes or {}
				p211:Begin(v214)
			else
				if v251 == "WAITING FOR TRADE" or p211.clock() < (v214.deadline or 0) then
					continue
				end
				p211:Lobby(v214)
			end
		end
	end
end
return v_u_6
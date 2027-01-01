-- Path : ReplicatedStorage.ManhwaPixel.RestartBridge
local v_u_1 = require(script.Parent.BattleEngine)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.UD1Passives)
local v_u_4 = require(script.Parent.UD1GearEffects)
local v_u_5 = require(script.Parent.NYLastHour.Catalog)
local v_u_6 = {}
v_u_6.__index = v_u_6
local function v_u_23(p7, p_u_8) -- name: encode
	local v_u_9 = {}
	local v_u_10 = {}
	local function v_u_22(p11) -- name: put
		-- upvalues: (copy) p_u_8, (copy) v_u_10, (copy) v_u_9, (copy) v_u_22
		if type(p11) == "table" then
			if p_u_8 then
				p11 = p_u_8[p11] or p11
			end
			if v_u_10[p11] then
				return { v_u_10[p11] }
			end
			local v12 = {}
			local v13 = #v_u_9 + 1
			v_u_9[v13] = v12
			v_u_10[p11] = v13
			local v14 = v13 <= 6000
			assert(v14, "Checkpoint exceeds table budget")
			for v17, v16 in pairs(p11) do
				if v17 == "batch" then
					continue
				end
				if type(v17) == "table" then
					local v17 = v_u_22(v17)
				else
					local v18 = type(v17) == "number" and true or type(v17) == "string"
					assert(v18, "Unexpected combat key")
				end
				v12[#v12 + 1] = v17
				v12[#v12 + 1] = v_u_22(v16)
			end
			return { v13 }
		elseif typeof(p11) == "Color3" then
			return {
				0,
				p11.R,
				p11.G,
				p11.B
			}
		elseif type(p11) == "number" then
			if math.abs(p11) == (1 / 0) then
				return { -1, (math.sign(p11)) }
			end
			local v19 = p11 == p11
			assert(v19, "Invalid combat value")
			return p11
		else
			local v20 = type(p11) == "boolean" and true or type(p11) == "string"
			local v21 = "Unexpected combat type " .. typeof(p11)
			assert(v20, v21)
			return p11
		end
	end
	v_u_22(p7)
	return v_u_9
end
local function v_u_36(p24) -- name: decode
	local v25
	if type(p24) == "table" and #p24 > 0 then
		v25 = #p24 <= 6000
	else
		v25 = false
	end
	assert(v25)
	local v26 = {}
	for v27 = 1, #p24 do
		v26[v27] = {}
	end
	for v28, v29 in ipairs(p24) do
		local v30 = #v29 % 2 == 0
		assert(v30)
		for v31 = 1, #v29, 2 do
			local v32 = v29[v31 + 1]
			if type(v32) == "table" then
				if v32[1] == 0 then
					v32 = Color3.new(v32[2], v32[3], v32[4])
				elseif v32[1] == -1 then
					v32 = (1 / 0) * v32[2]
				else
					local v33 = v26[v32[1]]
					v32 = assert(v33)
				end
			end
			local v34 = v29[v31]
			if type(v34) == "table" then
				local v35 = v26[v34[1]]
				v34 = assert(v35)
			end
			v26[v28][v34] = v32
		end
	end
	return v26[1]
end
local v_u_37 = {
	"retryAt",
	"raidReplayAt",
	"rescueDeadline",
	"soloReplayAt"
}
local v_u_38 = { "deadline", "autoAt", "lastStart" }
local function v_u_53(p39, p40, p41) -- name: resume
	-- upvalues: (copy) v_u_2, (copy) v_u_37, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1, (copy) v_u_5
	if p39 then
		local v42 = v_u_2.ModeById[p39.mode] and (p39.id and p39.units)
		if v42 then
			v42 = p39.team
		end
		assert(v42)
		for _, v43 in ipairs(p39.team) do
			local v44 = v_u_2.IsHeroEnabled
			assert(v44(v43))
		end
		p39.rng = p40
		p39.events = {}
		if p39.soloReplayAt then
			local v45 = p39.soloReplayAt
			p39.soloReplayAt = math.clamp(v45, 0, 7)
		end
		local v46 = v_u_37
		for _, v47 in ipairs(v46) do
			if not p39[v47] then
				continue
			end
			p39[v47] = p39[v47] + p41
		end
		if p39.ud1 then
			local v48 = p39.ud1
			local v49 = v_u_3
			setmetatable(v48, v49)
		end
		if p39.ud1Gear then
			local v50 = p39.ud1Gear
			local v51 = v_u_4
			setmetatable(v50, v51)
		end
		local v52 = v_u_1
		setmetatable(p39, v52)
		v_u_5.bind(p39, v_u_2)
		return p39
	end
end
function v_u_6.new(p54, p55, p56, p57) -- name: new
	-- upvalues: (copy) v_u_6
	local v58 = {
		["raid"] = p54,
		["sessions"] = p55,
		["job"] = p56,
		["clock"] = p57 or os.clock,
		["groups"] = {},
		["finished"] = {}
	}
	local v59 = v_u_6
	return setmetatable(v58, v59)
end
function v_u_6.Capture(p60, p61, p62) -- name: Capture
	-- upvalues: (copy) v_u_5, (copy) v_u_37, (copy) v_u_38, (copy) v_u_23
	if p61.resumeTicket then
		return p61.resumeTicket
	end
	local v63 = p61.raidRoom
	if v63 then
		v63 = p60.raid.rooms[p61.raidRoom]
	end
	if p61.b or v63 then
		local v64 = p60.clock()
		local v65 = {}
		local v66 = {
			["result"] = p61.result
		}
		if v63 then
			v66.room = table.clone(v63)
			local v67 = v66.room
			local v68 = v63.battle
			local v69
			if v68 then
				v69 = table.clone(v68)
				v65[v68] = v69
				v69.rng = nil
				v69.duelPlayers = nil
				v69.events = nil
				v_u_5.strip(v69)
				local v70 = v_u_37
				local v71 = -v64
				for _, v72 in ipairs(v70) do
					if not v69[v72] then
						continue
					end
					v69[v72] = v69[v72] + v71
				end
			else
				v69 = nil
			end
			v67.battle = v69
			local v73 = v66.room
			local v74 = v_u_38
			local v75 = -v64
			for _, v76 in ipairs(v74) do
				if not v73[v76] then
					continue
				end
				v73[v76] = v73[v76] + v75
			end
			local v77 = p61.raidPriorBattle
			local v78
			if v77 then
				v78 = table.clone(v77)
				v65[v77] = v78
				v78.rng = nil
				v78.duelPlayers = nil
				v78.events = nil
				v_u_5.strip(v78)
				local v79 = v_u_37
				local v80 = -v64
				for _, v81 in ipairs(v79) do
					if not v78[v81] then
						continue
					end
					v78[v81] = v78[v81] + v80
				end
			else
				v78 = nil
			end
			v66.prior = v78
			v66.priorResult = p61.raidPriorResult
			v66.group = p60.job .. "/raid/" .. v63.id
		elseif p61.b and (p61.b.duelPlayers and not p61.b.rewarded) then
			v66.ids = { p61.b.duelPlayers[1].UserId, p61.b.duelPlayers[2].UserId }
			local v82 = p61.b
			local v83
			if v82 then
				v83 = table.clone(v82)
				v65[v82] = v83
				v83.rng = nil
				v83.duelPlayers = nil
				v83.events = nil
				v_u_5.strip(v83)
				local v84 = v_u_37
				local v85 = -v64
				for _, v86 in ipairs(v84) do
					if not v83[v86] then
						continue
					end
					v83[v86] = v83[v86] + v85
				end
			else
				v83 = nil
			end
			v66.b = v83
			v66.group = p60.job .. "/duel/" .. p61.b.id
		else
			local v87 = p61.b
			local v88
			if v87 then
				v88 = table.clone(v87)
				v65[v87] = v88
				v88.rng = nil
				v88.duelPlayers = nil
				v88.events = nil
				v_u_5.strip(v88)
				local v89 = v_u_37
				local v90 = -v64
				for _, v91 in ipairs(v89) do
					if not v88[v91] then
						continue
					end
					v88[v91] = v88[v91] + v90
				end
			else
				v88 = nil
			end
			v66.b = v88
			v66.guest = p61.isDuelGuest
		end
		return {
			["version"] = 1,
			["uid"] = nil,
			["at"] = nil,
			["rows"] = nil,
			["uid"] = p61.p.userId,
			["at"] = p62,
			["rows"] = v_u_23(v66, v65)
		}
	end
end
function v_u_6.Reserve(p92, p93, p94, p95, p96) -- name: Reserve
	-- upvalues: (copy) v_u_2
	local v97 = p93.b
	local v98 = p93.p
	if v97 and (not v97.tutorialDrill and (not p93.resumeTicket and (not p93.tx and (not p93.receiptBusy and (not p93.tradeRoom and (not v98.tradePending and (not v98.guildWalletPending and (not v98.auctionPending and v98.onboarding.done)))))))) then
		if v97.mode == "dungeon" or (v97.mode == "arena" or (v97.mode == "story" or v97.mode == "raid")) then
			if not v97.done or v97.rewarded then
				local v99 = p92:Capture(p93, p94)
				if v99 then
					v99.reserveVersion = p95
					if p93.raidRoom then
						v99.reserveBattle = v97.id
					end
					if p96 and (not p93.raidRoom and (not v97.raidShared and (not v97.paused and v98.settings.afkResume))) and ((v97.mode == "dungeon" or v97.mode == "arena") and v98.settings.auto or (v97.mode == "raid" and v98.settings.raidAuto or v97.mode == "story" and v_u_2.StoryAutoMode(v98.settings) ~= "off")) then
						v99.quickAuto = true
					end
					return v99
				end
			end
		else
			return
		end
	else
		return
	end
end
local function v_u_102(p100, p101) -- name: fallback
	-- upvalues: (copy) v_u_53, (copy) v_u_2, (copy) v_u_1
	p100.b = v_u_53(p101.prior, p100.rng, os.clock())
	p100.result = p101.priorResult
	if not p100.b and p100.p.onboarding.done then
		if v_u_2.ValidateTeam(p100.p, "infinite") then
			p100.b = v_u_1.new(p100.p, {
				["mode"] = "infinite"
			}, p100.rng)
		elseif not p100.result then
			p100.joinPending = true
		end
	end
	p100.resumeTicket = nil
	p100.sentBattle = nil
	p100.dirty = true
	p100.player:SetAttribute("RestartStatus", "partial")
end
function v_u_6.Restore(p103, p104, p105, p106, p107) -- name: Restore
	-- upvalues: (copy) v_u_36, (copy) v_u_53, (copy) v_u_102
	if type(p105) == "table" and (p105.version == 1 and p105.uid == p104.p.userId) then
		local v108 = p105.at
		if type(v108) == "number" and (p105.at <= p106 + 10 and p106 - p105.at <= 600) then
			if p105.reserveVersion ~= nil and (p105.reserveVersion == (p107 or game.PlaceVersion) and (not p105.quickAuto or (p106 - p105.at > 120 or not p104.p.settings.afkResume))) then
				return false
			end
			local v109 = v_u_36(p105.rows)
			if not v109.group then
				local v110 = v_u_53
				local v111 = v109.b
				local v112 = p104.rng
				local v113 = p103.clock
				p104.b = assert(v110(v111, v112, v113()))
				p104.isDuelGuest = v109.guest
				p104.result = v109.result
				if p104.result and (p104.result.guardian and not p104.p.pendingGuildFight) then
					p104.result.guardian.waiting = false
				end
				p104.resumeTicket = nil
				p104.sentBattle = nil
				p104.dirty = true
				p104.player:SetAttribute("RestartStatus", "resumed")
				return true
			end
			if p105.afkSingle then
				local v114 = p105.afk and v109.room
				if v114 then
					if #v109.room.ids == 1 then
						v114 = v109.room.ids[1] == p104.p.userId
					else
						v114 = false
					end
				end
				assert(v114)
				v109.group = v109.group .. "/afk/" .. p105.afkSingle
			end
			if p105.reserveBattle and v109.room then
				local v115 = v109.group
				local v116 = p105.reserveBattle
				v109.group = v115 .. "/reserve/" .. tostring(v116)
			end
			local v117 = v109.room and v109.room.ids or v109.ids
			local v118
			if #v117 > 0 and #v117 <= 4 then
				v118 = table.find(v117, p104.p.userId)
			else
				v118 = false
			end
			assert(v118)
			if p103.finished[v109.group] then
				if v109.room and (v109.room.mode == "dungeon" or v109.room.mode == "raid") and v109.room.battle then
					local v119 = p104.p.userId
					p103:Attach({
						["ids"] = v117,
						["entries"] = {
							[v119] = {
								["s"] = p104,
								["x"] = v109
							}
						}
					}, { v119 })
				else
					v_u_102(p104, v109)
				end
				return true
			end
			local v120 = p103.groups[v109.group]
			if not v120 then
				v120 = {
					["ids"] = v117,
					["deadline"] = p103.clock() + 45,
					["entries"] = {}
				}
				p103.groups[v109.group] = v120
			end
			if p105.reserveBattle and #v117 > #v120.ids then
				local v121 = true
				for _, v122 in ipairs(v120.ids) do
					if table.find(v117, v122) then
						continue
					end
					v121 = false
				end
				if v121 then
					v120.ids = v117
				end
			end
			v120.entries[p104.p.userId] = {
				["s"] = p104,
				["x"] = v109
			}
			p104.resumeTicket = p105
			local v123 = v109.room and "party" or "duel"
			p104.player:SetAttribute("RestartStatus", v123)
			return true
		end
	end
	return false
end
function v_u_6.Attach(p124, p125, p126) -- name: Attach
	-- upvalues: (copy) v_u_102, (copy) v_u_53, (copy) v_u_38, (copy) v_u_2
	local v127 = p124.clock()
	local v128 = p125.entries[p126[1]]
	local v129 = v128.x.room
	if v129 then
		local v130 = #p126 ~= #p125.ids
		local v131 = p124.raid.nextId
		v129.id = tostring(v131)
		local v132 = p124.raid
		v132.nextId = v132.nextId + 1
		v129.ids = p126
		local v133 = not table.find(p126, v129.leader)
		if v133 then
			v129.leader = p126[1]
			local v134
			if v129.mode == "dungeon" then
				v134 = false
			else
				v134 = v128.s.p.settings.raidAuto == true
			end
			v129.auto = v134
			v129.ready = {}
			if v129.battle then
				v129.battle.paused = false
			end
		end
		local v135 = v_u_38
		for _, v136 in ipairs(v135) do
			if not v129[v136] then
				continue
			end
			v129[v136] = v129[v136] + v127
		end
		if v130 then
			for _, v137 in ipairs(p125.ids) do
				if table.find(p126, v137) then
					continue
				end
				v129.picks[v137] = nil
				v129.ready[v137] = nil
				v129.votes[tostring(v137)] = nil
			end
			for v138, v139 in pairs(v129.votes) do
				if table.find(p126, v139) then
					continue
				end
				v129.votes[v138] = nil
			end
			if v129.petOwner and not table.find(p126, v129.petOwner) then
				v129.petOwner = nil
			end
			if v129.phase == "vote" then
				v129.phase = "lobby"
				v129.votes = {}
				v129.deadline = nil
			end
		end
		if v129.battle then
			v_u_53(v129.battle, v128.s.rng, v127)
			for _, v140 in ipairs(v129.battle.units) do
				if not v140.ownerId or table.find(p126, v140.ownerId) then
					continue
				end
				v140.ownerAuto = true
			end
		end
		for _, v141 in ipairs(p126) do
			local v142 = p125.entries[v141]
			v142.prior = v_u_53(v142.x.prior, v142.s.rng, v127)
		end
		p124.raid.rooms[v129.id] = v129
		for _, v143 in ipairs(p126) do
			local v144 = p125.entries[v143]
			local v145 = v144.s
			v145.raidRoom = v129.id
			v145.raidShared = v129.battle ~= nil
			v145.b = v129.battle
			v145.result = v144.x.result
			v145.raidPriorBattle = v144.prior
			v145.raidPriorResult = v144.x.priorResult
			v145.resumeTicket = nil
			v145.sentBattle = nil
			v145.dirty = true
			v145.player:SetAttribute("RestartStatus", v130 and "partial" or "resumed")
		end
		if v133 and v129.phase == "result" then
			p124.raid:ClearRetryCountdown(v129)
			if v129.mode == "raid" and v129.auto then
				local v146 = v129.autoAt or 0
				local v147 = v127 + v_u_2.Raid.AutoDelay
				v129.autoAt = math.max(v146, v147)
				local v148 = v129.deadline or 0
				local v149 = v129.autoAt + v_u_2.Raid.AutoDelay
				v129.deadline = math.max(v148, v149)
			end
		end
		p124.raid:Touch(v129)
		return
	elseif #p126 == 2 then
		local v150 = v_u_53(v128.x.b, v128.s.rng, v127)
		v150.speed = 1
		v150.duelPlayers = { v128.s.player, p125.entries[p126[2]].s.player }
		for v151, v152 in ipairs(p126) do
			local v153 = p125.entries[v152].s
			v153.b = v150
			v153.isDuelGuest = v151 == 2
			v153.resumeTicket = nil
			v153.sentBattle = nil
			v153.dirty = true
			v153.player:SetAttribute("RestartStatus", "resumed")
		end
	else
		v_u_102(v128.s, v128.x)
	end
end
function v_u_6.Step(p154) -- name: Step
	-- upvalues: (copy) v_u_102
	if next(p154.groups) or next(p154.finished) then
		local v155 = p154.clock()
		for v156, v157 in pairs(p154.finished) do
			if v157 > v155 then
				continue
			end
			p154.finished[v156] = nil
		end
		for v158, v159 in pairs(p154.groups) do
			local v160 = {}
			for _, v161 in ipairs(v159.ids) do
				local v162 = v159.entries[v161]
				if not v162 or (p154.sessions[v162.s.player] ~= v162.s or not v162.s.resumeTicket) then
					continue
				end
				table.insert(v160, v161)
			end
			if #v160 == 0 then
				p154.groups[v158] = nil
			else
				if #v160 ~= #v159.ids and v159.deadline > v155 then
					break
				end
				p154.groups[v158] = nil
				p154.finished[v158] = v155 + 600
				local v163 = p154.Attach
				local v164, v165 = pcall(v163, p154, v159, v160)
				if v164 then
					break
				end
				warn("Could not restore group", v165)
				for _, v166 in ipairs(v160) do
					v_u_102(v159.entries[v166].s, {})
				end
			end
		end
	end
end
return v_u_6
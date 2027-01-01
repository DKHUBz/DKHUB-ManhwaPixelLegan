-- Path : ReplicatedStorage.ManhwaPixel.UD1DungeonParty
local v1 = script.Parent
local v_u_2 = require(v1.GameData)
local v_u_3 = require(v1.Progression)
local v_u_4 = require(v1.UD1TrialStore)
local v_u_5 = require(v1.UD1Trial)
local v_u_6 = require(v1.UD1RiftLink)
local v_u_7 = require(v1.FriendPlay)
local v_u_8 = require(v1.WinterState)
local v_u_9 = require(v1.RaidRules)
local v_u_17 = {
	["allowed"] = function(p10, p11) -- name: allowed
		-- upvalues: (copy) v_u_2, (copy) v_u_4
		if v_u_2.UD1Studio and (game:GetService("RunService"):IsServer() and (p11 == 3 or p11 == 4)) then
			if p10 and (p10.p and not (p10.releasing or (p10.rift or (p10.joinPending or (p10.isDuelGuest or p10.afkSaving))))) then
				if p10.b and (not p10.b.done and p10.b.mode ~= "infinite") then
					return false, "FINISH THE CURRENT BATTLE OR PARTY FIRST"
				else
					local v12 = v_u_4.access
					local v13 = v_u_4.state
					local v14 = p10.p
					local v15 = os.time() / 86400
					if v12(v13(v14, (math.floor(v15))), p11 - 2) then
						return true
					else
						local v16 = false
						if p11 == 3 then
							return v16, "CLEAR DUNGEON HARD 20 FIRST"
						else
							return v16, "CLEAR NIGHTMARE 20 FIRST"
						end
					end
				end
			else
				return false, "A MEMBER IS NOT READY"
			end
		else
			return false, "INVALID DIFFICULTY"
		end
	end
}
local function v_u_35(p18, p19) -- name: finish
	local v20 = p18.room
	local v21 = p18.service
	if v20.trial ~= p18 then
		return
	end
	v20.trial = nil
	for _, v22 in pairs(p18.seats) do
		if v22.s.rift ~= p18 then
			continue
		end
		v22.s.rift = nil
		if not p19 then
			continue
		end
		local v23 = v22.s
		local v24 = {
			["id"] = nil,
			["expired"] = true,
			["id"] = p18.b.id
		}
		if p18.service.sessions[v23.player] ~= v23 then
			continue
		end
		if v23.releasing then
			continue
		end
		p18.service.riftStream:FireClient(v23.player, v24)
	end
	if v21.rooms[v20.id] ~= v20 then
		return
	end
	local v25 = v20.auto and not p19
	local v26
	if v25 then
		if p18.b.win and p18.b.cleared == 20 then
			v25 = #v20.ids >= 2
		else
			v25 = not p18.b.win
			if not v25 then
				for v33, v34 in ipairs(v20.ids) do
					v26 = p18.seats[v34]
					if v26 and (v26.reward and v26.reward.repeatAt) then
						continue
					end
					v25 = false
				end
				if v25 then
					v20.trialRetry = {
						["id"] = p18.b.id,
						["at"] = v21.clock() + 8,
						["leader"] = v20.leader,
						["ids"] = table.clone(v20.ids)
					}
				else
					v21:SetAuto(v20, false)
				end
				v21:Lobby(v20)
				return
			end
			if p18.retry ~= true then
				v25 = false
				for v33, v34 in ipairs(v20.ids) do
					v26 = p18.seats[v34]
					if v26 and (v26.reward and v26.reward.repeatAt) then
						continue
					end
					v25 = false
				end
				if v25 then
					v20.trialRetry = {
						["id"] = p18.b.id,
						["at"] = v21.clock() + 8,
						["leader"] = v20.leader,
						["ids"] = table.clone(v20.ids)
					}
				else
					v21:SetAuto(v20, false)
				end
				v21:Lobby(v20)
				return
			end
			v25 = #v20.ids >= 2
		end
		for v33, v34 in ipairs(v20.ids) do
			v26 = p18.seats[v34]
			if v26 and (v26.reward and v26.reward.repeatAt) then
				continue
			end
			v25 = false
		end
		if v25 then
			v20.trialRetry = {
				["id"] = p18.b.id,
				["at"] = v21.clock() + 8,
				["leader"] = v20.leader,
				["ids"] = table.clone(v20.ids)
			}
		else
			v21:SetAuto(v20, false)
		end
		v21:Lobby(v20)
	else
		for v33, v34 in ipairs(v20.ids) do
			v26 = p18.seats[v34]
			if v26 and (v26.reward and v26.reward.repeatAt) then
				continue
			end
			v25 = false
		end
		if v25 then
			v20.trialRetry = {
				["id"] = p18.b.id,
				["at"] = v21.clock() + 8,
				["leader"] = v20.leader,
				["ids"] = table.clone(v20.ids)
			}
		else
			v21:SetAuto(v20, false)
		end
		v21:Lobby(v20)
	end
end
function v_u_17.retry(p_u_36, p_u_37) -- name: retry
	local v38 = p_u_37.trialRetry
	if v38 and p_u_36.rooms[p_u_37.id] == p_u_37 then
		local function v39() -- name: stop
			-- upvalues: (copy) p_u_36, (copy) p_u_37
			p_u_36:SetAuto(p_u_37, false)
		end
		if p_u_37.auto and (p_u_37.leader == v38.leader and (p_u_37.phase == "lobby" and #p_u_37.ids == #v38.ids)) then
			local v40 = p_u_36.clock()
			if v40 >= v38.at then
				for v41, v42 in ipairs(v38.ids) do
					local v43 = p_u_36:User(v42)
					if p_u_37.ids[v41] == v42 and (v43 and (v43.raidRoom == p_u_37.id and not (v43.rift or (v43.releasing or (v43.tradeRoom or v43.p.tradePending))))) then
						if not (v43.afkSaving or v43.rejoining) then
							if not (v43.tx or v43.receiptBusy) then
								continue
							end
							if v38.at + 10 < v40 then
								p_u_36:SetAuto(p_u_37, false)
							end
						end
					else
						return v39()
					end
				end
				p_u_37.trialRetry = nil
				if not p_u_36:Begin(p_u_37) then
					p_u_36:SetAuto(p_u_37, false)
				end
			end
		else
			return v39()
		end
	else
		return
	end
end
function v_u_17.depart(p44) -- name: depart
	-- upvalues: (copy) v_u_17
	local v45 = p44.rift
	if v45 and v45.party == v_u_17 then
		local v46 = p44.player.UserId
		v45.seats[v46] = nil
		p44.rift = nil
		for _, v47 in ipairs(v45.b.units) do
			if v47.ownerId ~= v46 then
				continue
			end
			v47.ownerAuto = true
		end
	end
end
function v_u_17.control(p48, p49, p50, p51) -- name: control
	local v52 = p48.room
	local v53 = p48.b
	local v54 = p49.player.UserId
	local v55 = p48.seats[v54]
	if v55 and (v55.s == p49 and (v52.trial == p48 and p49.raidRoom == v52.id)) then
		if p50 == "exit" then
			p48.service:Leave(p49, p49.player)
			return
		elseif p50 == "ready" then
			v55.ready = true
			return
		elseif p48.started and not v53.done then
			if p50 == "speed" and (v52.leader == v54 and (p51 == 1 or (p51 == 2 or p51 == 3))) then
				local v56 = p48.cap
				v53.speed = math.min(p51, v56)
				p48.push = true
				return
			elseif p50 == "auto" and type(p51) == "boolean" then
				v55.auto = p51
				p48.push = true
				for _, v57 in ipairs(v53.units) do
					if v57.side ~= 1 or v57.ownerId ~= v54 then
						continue
					end
					v57.ownerAuto = p51
				end
				return
			elseif p50 == "choose" and (v53.choice and (p51 == "attack" or p51 == "health")) then
				v53:Choose(p51)
				p48.push = true
			elseif (p50 == "gear1" or (p50 == "gear2" or p50 == "ult")) and not (v53.choice or v53.transition) then
				for _, v58 in ipairs(v53:Living(1)) do
					if v58.summoned or (v58.slot ~= p51 or v58.ownerId ~= v54) then
						continue
					end
					if p50 ~= "ult" then
						v53:GearSkill(v58, p50 == "gear1" and 1 or 2)
						return
					end
					if v58.energy >= 100 then
						v58.manual = true
						return
					end
					return
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_17.begin(p59, p60, p61, p62, p63) -- name: begin
	-- upvalues: (copy) v_u_17, (copy) v_u_9, (copy) v_u_5, (copy) v_u_6
	if #p61 < 2 or (#p61 > 4 or #p61 ~= #p60.ids) then
		return false, "NEED 2 TO 4 PLAYERS"
	end
	if not p59.riftStream or (p60.phase ~= "lobby" or p60.trial) then
		return false, "DUNGEON PARTY CHANGED"
	end
	local v64 = {}
	for _, v65 in ipairs(p61) do
		local v66 = p59:User(v65.id)
		local v67, v68 = v_u_17.allowed(v66, p60.diff)
		if not v67 then
			return false, v68
		end
		if v66.raidRoom ~= p60.id or not v66.player then
			return false, "DUNGEON PARTY CHANGED"
		end
		v64[v65.id] = {
			["s"] = nil,
			["auto"] = nil,
			["gems"] = 0,
			["ore"] = 0,
			["log"] = nil,
			["s"] = v66,
			["auto"] = v66.p.settings.auto == true,
			["log"] = {
				["mode"] = "dungeon",
				["diff"] = 2,
				["level"] = nil,
				["team"] = nil,
				["level"] = p60.diff - 2,
				["team"] = {}
			}
		}
	end
	local v69 = v_u_9.Squad(p61, p60.order, true)
	for _, v70 in ipairs(v69) do
		local v71 = v64[v70.ownerId].log.team
		local v72 = v70.key
		table.insert(v71, v72)
	end
	for _, v73 in pairs(v64) do
		if #v73.log.team ~= 0 then
			continue
		end
		return false, "EQUIP A HUNTER FIRST"
	end
	local v74 = {
		["host"] = p60.leader,
		["members"] = p61,
		["squad"] = v69,
		["profiles"] = p62
	}
	local v75
	if p63 then
		v75 = p63.pet
	else
		v75 = p63
	end
	v74.pet = v75
	local v76
	if p63 then
		v76 = p63.id
	else
		v76 = p63
	end
	v74.petOwner = v76
	if p63 then
		p63 = p62[p63.id].petSkins
	end
	v74.skins = p63
	local v77 = {
		["level"] = nil,
		["order"] = 1,
		["challenge"] = nil,
		["reserve"] = nil,
		["equipped"] = true,
		["level"] = p60.diff - 2,
		["challenge"] = p60.core == true,
		["reserve"] = p60.reserve ~= false
	}
	local v78 = v_u_5.new(p62[p60.leader], v77, p59.rngFactory(), v74)
	local v79 = v_u_9.MaxSpeed(p61)
	v78.id = game.HttpService:GenerateGUID(false)
	v78.fxQueue = {}
	local v80 = p62[p60.leader].settings.speed or 1
	v78.speed = math.clamp(v80, 1, v79)
	local v81 = {
		["party"] = nil,
		["service"] = nil,
		["room"] = nil,
		["seats"] = nil,
		["b"] = nil,
		["cap"] = nil,
		["seq"] = nil,
		["known"] = nil,
		["ticks"] = 0,
		["opened"] = nil,
		["party"] = v_u_17,
		["service"] = p59,
		["room"] = p60,
		["seats"] = v64,
		["b"] = v78,
		["cap"] = v79,
		["seq"] = v78.seq,
		["known"] = {},
		["opened"] = p59.clock()
	}
	local v82 = v_u_6.pack(v81, true)
	p60.trial = v81
	p60.battle = v78
	p60.phase = "battle"
	p60.lastStart = v81.opened
	p60.trialRetry = nil
	p60.deadline = nil
	p60.ready = {}
	for _, v83 in pairs(v64) do
		local v84 = v83.s
		v84.rift = v81
		v84.b = nil
		v84.result = nil
		v84.dirty = true
	end
	p59:Touch(p60)
	for _, v85 in pairs(v64) do
		local v86 = v85.s
		local v87 = {}
		local v88 = table.clone(v82)
		v88.auto = v85.auto
		v88.reward = v85.reward
		v87.joinDungeon = v88
		if v81.service.sessions[v86.player] ~= v86 then
			continue
		end
		if v86.releasing then
			continue
		end
		v81.service.riftStream:FireClient(v86.player, v87)
	end
	return true
end
local function v_u_108(p89, p90, p91, p92) -- name: credit
	-- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4
	local v93 = p89.b
	local v94 = p90.s.p
	local v95 = v_u_7.Percent(p90.s)
	if p92 and p90.lastWave ~= v93.wave then
		p90.lastWave = v93.wave
		local v96 = p90.log
		v96.wave = v93.wave
		v96.waveBoss = v93.waveBoss
		p90.gems = p90.gems + v_u_3.RiftReward(v94, v96, v95, p91, false)
		p90.ore = p90.ore + (v93.waveBoss and v_u_2.WaveOre.boss or v_u_2.WaveOre.regular)
	end
	if v93.done and not p90.reward then
		local v97 = v_u_4.state
		local v98 = p91 / 86400
		local v99 = v97(v94, (math.floor(v98)))
		local v100 = v99.tokens
		local v101 = v99.eggs
		local v102 = not v99.clears[v93.level]
		local v103 = v93.win
		if v103 then
			if v93.cleared == 20 then
				v103 = v_u_4.credit(v99, v93.id, v93.level, v99.day, v93.order[3], true)
			else
				v103 = false
			end
		end
		if v103 then
			p90.gems = p90.gems + v_u_3.RiftReward(v94, p90.log, v95, p91, true)
			v94.revision = v94.revision + 1
		end
		local v104
		if v103 then
			v104 = v_u_2.DungeonTiers[2]
		else
			v104 = v103
		end
		p90.reward = {
			["ore"] = p90.ore + (v104 and (v104.ore or 0) or 0),
			["crest"] = v104 and v104.crest or 0,
			["gems"] = p90.gems,
			["tokens"] = v99.tokens - v100,
			["eggs"] = v99.eggs - v101,
			["first"] = v102 and v103 and v103 or false,
			["epoch"] = v99.epoch
		}
		if (v103 or not v93.win and p89.retry) and (p89.room.auto and #p89.room.ids >= 2) then
			p90.reward.repeatAt = workspace:GetServerTimeNow() + 8
			p90.reward.partyRoom = p89.room.id
		end
		if v103 then
			v_u_7.Victory(p90.s, p89.room.ids, p91, p90.reward)
		end
		for v105, v106 in pairs(v93.counts) do
			local v107 = v105 == "specials" and ((v93.ownerSpecials or {})[p90.s.player.UserId] or 0) or v106
			if v107 <= 0 then
				continue
			end
			v_u_3.Count(v94, v105, v107)
		end
		p90.s.dirty = true
	end
end
v_u_17.LoadLimit = 55
local function v_u_140(p109, p110, p111) -- name: advance
	-- upvalues: (copy) v_u_17, (copy) v_u_35, (copy) v_u_2, (copy) v_u_8, (copy) v_u_108, (copy) v_u_6
	local v112 = p109.b
	local v113 = p109.room
	local v114 = p109.service
	if v113.trial == p109 then
		if p109.started or #v113.ids >= 2 and v114.clock() - p109.opened <= v_u_17.LoadLimit then
			if p109.started and (p109.blockedAt and v114.clock() - p109.blockedAt > 24) then
				v_u_35(p109, true)
			else
				local v115 = 3
				for _, v116 in ipairs(v113.ids) do
					local v117 = p109.seats[v116]
					local v118
					if v117 then
						v118 = v117.s
					else
						v118 = v117
					end
					if not v118 or (v118.rift ~= p109 or (v118.raidRoom ~= v113.id or (v114.sessions[v118.player] ~= v118 or v118.releasing))) then
						if v118 and v118.raidRoom == v113.id then
							v114:Leave(v118, v118.player)
						else
							v_u_35(p109, true)
						end
					end
					if not v117.ready or (v118.tx or (v118.receiptBusy or v118.p.tradePending)) then
						p109.blockedAt = p109.blockedAt or v114.clock()
						if v114.clock() >= (p109.holdAt or 0) then
							p109.holdAt = v114.clock() + 4
							for _, v119 in pairs(p109.seats) do
								if not v119.ready then
									continue
								end
								local v120 = v119.s
								local v121 = {
									["id"] = p109.b.id,
									["hold"] = p109.started and true or "party"
								}
								if p109.service.sessions[v120.player] ~= v120 then
									continue
								end
								if v120.releasing then
									continue
								end
								p109.service.riftStream:FireClient(v120.player, v121)
							end
						end
						return
					end
					if v_u_2.HasPass(v118.p, "speed3") then
						continue
					end
					v115 = 2
				end
				p109.blockedAt = nil
				p109.started = true
				p109.cap = v115
				local v122 = v112.speed
				v112.speed = math.min(v122, v115)
				v112.partyHost = v113.leader
				local v123 = v112.wave
				local v124 = v112.counts.kills
				local v125 = v112.choice
				v112:Step(p110, v112.trialProfile)
				if v112.choice and not v125 then
					p109.push = true
				end
				p109.ticks = p109.ticks + 1
				local v126 = v112.pendingWaveReward
				v112.pendingWaveReward = false
				if v112.done then
					local v127 = (v112.win or not v113.auto) and 0 or (v113.losses or 0) + 1
					p109.retry = v127 < 3
					v113.losses = p109.retry and v127 and v127 or 0
				end
				for v128, v129 in pairs(p109.seats) do
					local v130 = v112.ownerSpecials and (v112.ownerSpecials[v128] or 0) or 0
					if v124 < v112.counts.kills or (v129.specials or 0) < v130 then
						local v131 = v_u_8.count
						local v132 = v129.s.p
						local v133 = v112.counts.kills - v124
						local v134 = math.max(0, v133)
						local v135 = v130 - (v129.specials or 0)
						v131(v132, p111, 0, v134, math.max(0, v135), 0)
						v129.specials = v130
					end
					if not (v126 or v112.done) then
						continue
					end
					v_u_108(p109, v129, p111, v126)
				end
				if v112.done or (v112.wave ~= v123 or (p109.ticks % 2 == 0 or p109.push)) then
					p109.push = nil
					local v136 = v_u_6.pack(p109)
					for _, v137 in pairs(p109.seats) do
						local v138 = v137.s
						local v139 = table.clone(v136)
						v139.auto = v137.auto
						v139.reward = v137.reward
						if p109.service.sessions[v138.player] ~= v138 then
							continue
						end
						if v138.releasing then
							continue
						end
						p109.service.riftStream:FireClient(v138.player, v139)
					end
				end
				if v112.done then
					v_u_35(p109, false)
				end
			end
		else
			v_u_35(p109, true)
			return
		end
	else
		return
	end
end
function v_u_17.reconnect(p141, p142) -- name: reconnect
	-- upvalues: (copy) v_u_6
	local v143 = p141.seats[p142.p.userId]
	if v143 and (v143.s == p142 and (not v143.ready and p142.rift == p141)) then
		local v144 = v_u_6.pack({
			["b"] = p141.b,
			["seq"] = p141.b.seq,
			["known"] = {}
		}, true)
		local v145 = table.clone(v144)
		v145.auto = v143.auto
		v145.reward = v143.reward
		return v145
	end
end
function v_u_17.step(p146, p147, p148) -- name: step
	-- upvalues: (copy) v_u_140, (copy) v_u_35
	local v149 = v_u_140
	local v150, v151 = pcall(v149, p146, p147, p148)
	if v150 then
		return true
	end
	v_u_35(p146, true)
	warn("Dungeon party stopped", v151)
	return false, v151
end
return v_u_17
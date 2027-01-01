-- Path : ReplicatedStorage.ManhwaPixel.WinterService
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.BattleEngine)
local v_u_4 = require(v_u_1.Progression)
local v_u_5 = require(v_u_1.WinterState)
local v_u_6 = require(v_u_1.WinterCombat)
local v_u_7 = require(v_u_1.UD1RiftLink)
local v_u_8 = {}
v_u_8.__index = v_u_8
function v_u_8.new(p9, p10) -- name: new
	-- upvalues: (copy) v_u_8
	local v11 = v_u_8
	return setmetatable({
		["sessions"] = p9,
		["wire"] = p10,
		["rooms"] = {},
		["waiting"] = {},
		["runs"] = {},
		["playing"] = {}
	}, v11)
end
local function v_u_15(p12) -- name: free
	local v13 = p12 and (p12.p and p12.player)
	if v13 then
		local v14 = not (p12.tx or p12.receiptBusy or (p12.releasing or p12.afkSaving)) and (not (p12.p.tradePending or p12.p.auctionPending or (p12.raidRoom or p12.tradeRoom)) and (not (p12.joinPending or p12.isDuelGuest) and (not p12.rift and p12.b)))
		if v14 then
			if p12.b.mode == "infinite" then
				v14 = false
			else
				v14 = not p12.b.done
			end
		end
		v13 = not v14
	end
	return v13
end
function v_u_8.push(p16, p17, p18, p19) -- name: push
	for _, v20 in ipairs(p17.ids) do
		if v20 == p18 or (p16.sessions[v20.player] ~= v20 or v20.releasing) then
			continue
		end
		p16.wire:FireClient(v20.player, {
			["trainRoom"] = p19 and {
				["closed"] = p19
			} or p16:view(v20)
		})
	end
end
function v_u_8.leave(p21, p22, p23) -- name: leave
	local v24 = p21.waiting[p22]
	if v24 then
		local v25 = table.find(v24.ids, p22)
		if v25 == 1 then
			p21.rooms[v24.host] = nil
			for _, v26 in ipairs(v24.ids) do
				p21.waiting[v26] = nil
			end
			p21:push(v24, p23 == nil and p22 and p22 or nil, p23 or "host")
		elseif v25 then
			table.remove(v24.ids, v25)
			p21.waiting[p22] = nil
			v24.ready[p22] = nil
			v24.seen[p22] = nil
			p21:push(v24)
			if p23 and p21.sessions[p22.player] == p22 then
				p21.wire:FireClient(p22.player, {
					["trainRoom"] = {
						["closed"] = p23
					}
				})
			end
		end
	else
		return
	end
end
v_u_8.Quiet = 75
function v_u_8.Alive(p27, p28) -- name: Alive
	local v29 = p27.waiting[p28]
	if v29 then
		v29.seen[p28] = os.clock()
	end
end
function v_u_8.view(p30, p31) -- name: view
	-- upvalues: (copy) v_u_5
	local v32 = {}
	local v33 = p30.waiting[p31]
	if v33 then
		for _, v34 in ipairs(v33.ids) do
			local v35 = v34.p.teams[v34.p.teamSlot]
			local _, v36 = v_u_5.state(v34.p, os.time())
			local v37 = {
				["name"] = v34.player.DisplayName,
				["id"] = v34.player.UserId,
				["key"] = v35[1],
				["ready"] = v33.ready[v34] and true or false,
				["left"] = v36 and 30 - v36.seals or 0
			}
			table.insert(v32, v37)
		end
		return {
			["group"] = v32,
			["lead"] = v33.ids[1] == p31,
			["tier"] = v33.tier,
			["ready"] = v33.ready[p31] == true
		}
	end
	for v38, v39 in pairs(p30.rooms) do
		if #v39.ids >= 4 then
			continue
		end
		local v40 = {
			["id"] = v38,
			["name"] = v39.ids[1].player.DisplayName,
			["tier"] = v39.tier,
			["n"] = #v39.ids
		}
		table.insert(v32, v40)
	end
	table.sort(v32, function(p41, p42)
		return p41.id < p42.id
	end)
	return {
		["list"] = v32
	}
end
function v_u_8.handle(p43, p44, p45) -- name: handle
	-- upvalues: (copy) v_u_5, (copy) v_u_15, (copy) v_u_7, (copy) v_u_2, (copy) v_u_3, (copy) v_u_6
	local v46 = os.time()
	local v47 = v_u_5.day(v46)
	local v48 = p44.player.UserId
	if p45.op == "leave" then
		p43:leave(p44)
		return p43:view(p44)
	end
	local v49 = p43.playing[v48]
	local v50 = p43.waiting[p44]
	if v49 and p43.runs[v49.b.id] then
		if not p44.rift and v_u_15(p44) then
			local v51 = v49.players[v48]
			if v51 and not v51.abandoned then
				v51.s = p44
				v51.ready = false
				v51.resume = true
				p44.rift = v49
				local v52 = v_u_7.pack({
					["b"] = v49.b,
					["seq"] = v49.b.seq,
					["known"] = {}
				}, true)
				v52.auto = v51.auto
				return {
					["packet"] = v52
				}
			end
		end
		return nil, "BATTLE IN PROGRESS"
	end
	if p45.op == "list" then
		return p43:view(p44)
	end
	if not v47 then
		return nil, "LAST TRAIN CLOSED"
	end
	local v53 = v_u_15(p44)
	if v53 then
		v53 = v_u_2.ValidateTeam(p44.p, "raid")
	end
	if not v53 then
		return nil, "CHECK YOUR TEAM AND FINISH OTHER MODES FIRST"
	end
	if p45.op == "host" or p45.op == "solo" then
		if v50 or not v_u_5.levels[p45.tier] then
			return nil, "CHECK PARTY AND TIER"
		end
		v50 = {
			["host"] = v48,
			["ids"] = { p44 },
			["ready"] = {},
			["tier"] = p45.tier,
			["seen"] = {
				[p44] = os.clock()
			}
		}
		if p45.op == "host" then
			p43.waiting[p44] = v50
			p43.rooms[v48] = v50
			return p43:view(p44)
		end
	else
		if p45.op == "join" then
			local v54 = p43.rooms[p45.host]
			if v50 or (not v54 or #v54.ids >= 4) then
				return nil, "PARTY CHANGED"
			end
			p43.waiting[p44] = v54
			local v55 = v54.ids
			table.insert(v55, p44)
			v54.seen[p44] = os.clock()
			p43:push(v54, p44)
			return p43:view(p44)
		end
		if p45.op == "ready" and v50 then
			v50.ready[p44] = not v50.ready[p44] or nil
			p43:push(v50, p44)
			return p43:view(p44)
		end
		if p45.op ~= "depart" or (not v50 or (v50.ids[1] ~= p44 or #v50.ids < 2)) then
			return nil, "NEED 2\226\128\1474 PLAYERS"
		end
	end
	local v56 = {}
	local v57 = {}
	local v58 = {}
	for v59, v60 in ipairs(v50.ids) do
		local v61 = v_u_15(v60)
		if v61 then
			v61 = v_u_2.ValidateTeam(v60.p, "raid")
		end
		if not v61 or (p43.sessions[v60.player] ~= v60 or v59 > 1 and not v50.ready[v60]) then
			return nil, "WAIT FOR EVERY PLAYER TO BE READY"
		end
		local v62 = v60.player.UserId
		local v63 = v60.p
		if v56[v62] or p43.playing[v62] then
			return nil, "PARTY BUSY"
		end
		v56[v62] = {
			["s"] = nil,
			["auto"] = true,
			["s"] = v60
		}
		v57[v62] = v63
		local v64 = {
			["id"] = v62,
			["name"] = v60.player.DisplayName,
			["team"] = table.clone(v63.teams[v63.teamSlot]),
			["speed3"] = v_u_2.MaxSpeed(v63) >= 3
		}
		table.insert(v58, v64)
	end
	local v65 = {
		["mode"] = "raid",
		["raidHero"] = "shadow",
		["diff"] = 1
	}
	local v66
	if #v58 == 1 then
		v66 = v_u_3.new(p44.p, v65, Random.new(), true)
	else
		local v67 = v_u_2.Raid.Squad(v58)
		if #v67 ~= #v58 and #v67 < 4 then
			return nil, "INVALID LINEUP"
		end
		local v68 = {}
		for _, v69 in ipairs(v67) do
			v68[v69.ownerId] = true
		end
		for v70 in pairs(v56) do
			if v68[v70] then
				continue
			end
			return nil, "EVERY PLAYER NEEDS A SLOT"
		end
		v66 = v_u_3.Cooperative(v58, v67, v57, v65, Random.new(), p44.p.pets[p44.p.petId], p44.p.petSkins)
		for _, v71 in ipairs(v66:Living(1)) do
			v71.ownerAuto = true
		end
	end
	v_u_6.attach(v66, v50.tier)
	v66.id = game.HttpService:GenerateGUID(false)
	v66.wHost = v48
	v66.wTeam = #v58
	local v72 = v_u_2.MaxSpeed(p44.p)
	local v73 = v_u_2.Raid.MaxSpeed(v58)
	local v74 = p44.p.settings.speed or 1
	v66.speed = math.min(v72, v73, v74)
	local v75 = {
		["id"] = nil,
		["day"] = nil,
		["tier"] = nil,
		["b"] = nil,
		["seq"] = nil,
		["known"] = nil,
		["at"] = nil,
		["ticks"] = 0,
		["players"] = nil,
		["maxSpeed"] = nil,
		["winter"] = nil,
		["id"] = v66.id,
		["day"] = v47,
		["tier"] = v50.tier,
		["b"] = v66,
		["seq"] = v66.seq,
		["known"] = {},
		["at"] = os.clock(),
		["players"] = v56,
		["maxSpeed"] = v_u_2.Raid.MaxSpeed(v58),
		["winter"] = p43
	}
	local v76 = v_u_7.pack(v75, true)
	if p43.waiting[p44] == v50 then
		p43.rooms[v50.host] = nil
		for _, v77 in ipairs(v50.ids) do
			p43.waiting[v77] = nil
		end
	end
	p43.runs[v66.id] = v75
	for v78, v79 in pairs(v56) do
		p43.playing[v78] = v75
		v79.s.rift = v75
		if p43.settle then
			p43.settle(v79.s)
		end
		if v78 == v48 then
			continue
		end
		p43.wire:FireClient(v79.s.player, {
			["joinTrain"] = v76
		})
	end
	return {
		["packet"] = v76
	}
end
function v_u_8.control(p80, p81, p82, p83, p84) -- name: control
	local v85 = p81.b
	local v86 = p82.player.UserId
	local v87 = p81.players[v86]
	if v87 and (not v87.abandoned and v87.s == p82) then
		if p83 == "exit" then
			v87.abandoned = true
			p82.rift = nil
			p80.playing[v86] = nil
			if v86 == v85.wHost then
				v85.paused = false
				for v88, v89 in pairs(p81.players) do
					if v89.abandoned then
						continue
					end
					v85.wHost = v88
					return
				end
			end
			return
		elseif p83 == "ready" then
			v87.ready = true
			return
		elseif p81.ready and not v85.done then
			if p83 == "pause" and (v86 == v85.wHost and (type(p84) == "boolean" and v85.wTeam == 1)) then
				v85.paused = p84
				p81.at = os.clock()
				p81.push = true
				return
			elseif p83 == "speed" and (v86 == v85.wHost and (p84 == 1 or (p84 == 2 or p84 == 3))) then
				local v90 = p81.maxSpeed
				v85.speed = math.min(p84, v90)
				return
			elseif p83 == "auto" and type(p84) == "boolean" then
				v87.auto = p84
				if not v85.raidShared then
					v85.auto = p84
				end
				for _, v91 in ipairs(v85:Living(1)) do
					if v91.ownerId ~= v86 then
						continue
					end
					v91.ownerAuto = p84
				end
			elseif not v85.paused and (p83 == "ult" or (p83 == "gear1" or p83 == "gear2")) then
				for _, v92 in ipairs(v85:Living(1)) do
					if v92.slot ~= p84 or (v92.summoned or v92.ownerId and v92.ownerId ~= v86) then
						continue
					end
					if p83 ~= "ult" then
						v85:GearSkill(v92, p83 == "gear1" and 1 or 2)
						return
					end
					if v92.energy >= 100 then
						v92.manual = true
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
function v_u_8.close(p93, p94, p95) -- name: close
	p93.runs[p94.id] = nil
	for v96, v97 in pairs(p94.players) do
		if p93.playing[v96] == p94 then
			p93.playing[v96] = nil
		end
		if v97.s.rift ~= p94 then
			continue
		end
		v97.s.rift = nil
		if not p95 or p93.sessions[v97.s.player] ~= v97.s then
			continue
		end
		p93.wire:FireClient(v97.s.player, {
			["id"] = nil,
			["expired"] = true,
			["id"] = p94.id
		})
	end
end
function v_u_8.hold(p98, p99, p100) -- name: hold
	local v101 = os.clock()
	if v101 >= (p99.holdAt or 0) then
		p99.holdAt = v101 + 4
		for _, v102 in pairs(p99.players) do
			local v103 = v102.s
			if v102.abandoned or (not v102.ready or (v103.rift ~= p99 or (p98.sessions[v103.player] ~= v103 or v103.releasing))) then
				continue
			end
			p98.wire:FireClient(v103.player, {
				["id"] = p99.id,
				["hold"] = p100
			})
		end
	end
end
v_u_8.LoadLimit = 55
function v_u_8.tick(p104, p105, p106) -- name: tick
	-- upvalues: (copy) v_u_5, (copy) v_u_8, (copy) v_u_7, (copy) v_u_2, (copy) v_u_4, (copy) v_u_1
	if p104.runs[p105.id] == p105 then
		local v107 = p105.b
		local v108 = 0
		local v109 = 0
		local v110 = nil
		local v111 = false
		for _, v112 in pairs(p105.players) do
			local v113 = v112.s
			if v112.abandoned then
				continue
			end
			if p104.sessions[v113.player] == v113 and (v113.rift == p105 and not v113.releasing) then
				if v113.tx or (v113.receiptBusy or v113.p.tradePending) then
					p104:hold(p105, true)
					return
				end
				if v112.ready then
					v109 = v109 + 1
					v110 = v110 or v113.player.UserId
					if v107.wHost ~= v113.player.UserId then
						continue
					end
					v111 = true
				else
					v108 = v108 + 1
				end
			else
				if p105.ready then
					continue
				end
				v108 = v108 + 1
			end
		end
		if v_u_5.closes + 300 <= p106 or not p105.ready and os.clock() - p105.at > v_u_8.LoadLimit or v107.paused and os.clock() - p105.at > v_u_7.PauseLimit then
			p104:close(p105, true)
			return
		elseif v109 == 0 and v108 == 0 then
			p104:close(p105, true)
			return
		elseif p105.ready or v108 <= 0 then
			if v109 == 0 then
				p105.aloneAt = p105.aloneAt or os.clock()
				if os.clock() - p105.aloneAt > 24 then
					p104:close(p105, true)
				end
				return
			else
				p105.aloneAt = nil
				if not v111 then
					v107.wHost = v110
				end
				p105.ready = true
				if not v107.paused or p105.push then
					p105.ticks = p105.ticks + 1
					if not v107.paused then
						v107:Step(0.05)
					end
					if v107.done or (p105.ticks % 2 == 0 or p105.push) then
						p105.push = nil
						local v114 = v_u_7.pack(p105)
						for v115, v116 in pairs(p105.players) do
							local v117 = v116.s
							if v116.abandoned or (not v116.ready or (p104.sessions[v117.player] ~= v117 or (v117.rift ~= p105 or v117.releasing))) then
								continue
							end
							local v118 = table.clone(v114)
							v118.auto = v116.auto
							if v107.done then
								local v119 = v_u_2.DeepCopy(v117.p)
								local v120 = v_u_5.state(v119, p106).earned
								local v121
								if v107.raidShared then
									v121 = (v107.ownerSpecials or {})[v115] or 0
								else
									v121 = v107.counts.specials
								end
								if v_u_5.day(p106) == p105.day then
									v_u_5.count(v119, p106, 0, v107.win and 1 or 0, v121, 0)
								end
								v118.reward = v_u_5.grantWin(v119, v_u_2, v_u_4, v117.rng, p105, p106, v107.win)
								local v122 = v118.reward
								if v122.tokens > 0 then
									v_u_4.CountTrialCombat(v119, v107.counts.kills, v121, true)
								end
								local v123 = v119.winter26.earned - v120 - (v122.base or 0)
								v122.bonus = math.max(0, v123)
								v122.snow = v122.bonus + (v122.base or 0)
								v122.day = p105.day
								require(v_u_1.AwayResume).Finished(v117, p105)
								v119.revision = v119.revision + 1
								v117.p = v119
								v117.dirty = true
							end
							p104.wire:FireClient(v117.player, v118)
						end
						if v107.done then
							p104:close(p105, false)
						end
					end
				end
			end
		else
			p104:hold(p105, "party")
			return
		end
	else
		return
	end
end
function v_u_8.step(p124, p125) -- name: step
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	if next(p124.waiting) then
		local v126 = {}
		for v127, v128 in pairs(p124.waiting) do
			local v129 = not v_u_5.day(p125) and "event" or (p124.sessions[v127.player] ~= v127 and "left" or (os.clock() - (v128.seen[v127] or 0) > v_u_8.Quiet and "quiet" or false))
			if not v129 then
				continue
			end
			table.insert(v126, { v127, v129 })
		end
		for _, v130 in ipairs(v126) do
			p124:leave(v130[1], v130[2])
		end
	end
	for _, v131 in pairs(p124.runs) do
		local v132 = p124.tick
		local v133, v134 = pcall(v132, p124, v131, p125)
		if v133 then
			continue
		end
		warn("Last Train", v134)
		p124:close(v131, true)
	end
end
return v_u_8
-- Path : ReplicatedStorage.ManhwaPixel.UD1RiftLink
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.UD1TrialStore)
local v_u_4 = require(v_u_1.UD1Trial)
local v_u_5 = {
	["PauseLimit"] = 600
}
local v_u_6 = table.freeze({
	["Sync"] = true,
	["Setting"] = true,
	["Summon"] = true,
	["GuildPresence"] = true,
	["RankRead"] = true,
	["RankInspect"] = true,
	["WorldInfo"] = true,
	["RaidBrowse"] = true,
	["GuildBrowse"] = true,
	["GuildFind"] = true,
	["GuildRefresh"] = true,
	["AuctionBrowse"] = true,
	["AuctionMine"] = true,
	["AuctionPrice"] = true,
	["AuctionClaim"] = true,
	["AuctionCollect"] = true,
	["Cook"] = true,
	["Food"] = true,
	["AutoKitchen"] = true,
	["Hatch"] = true,
	["PetAutoSell"] = true,
	["PetLock"] = true,
	["PetSell"] = true,
	["PetCapsule"] = true,
	["RiftHatch"] = true,
	["RiftPick"] = true,
	["RiftBuy"] = true,
	["Scroll"] = true,
	["HunterGrade"] = true,
	["UseFighter"] = true,
	["CraftMedal"] = true,
	["Awaken"] = true,
	["CrestRoll"] = true,
	["CrestChoice"] = true,
	["SellGear"] = true,
	["AutoSell"] = true,
	["UpgradeGear"] = true,
	["LimitBreakGear"] = true,
	["Reforge"] = true,
	["ReforgeChoice"] = true,
	["CraftGear"] = true,
	["GearLock"] = true,
	["ClaimStoredGear"] = true,
	["PetFuse"] = true,
	["PetStarSwap"] = true,
	["PetUnlockEggs"] = true,
	["GuildCheckIn"] = true,
	["GuildQuestClaim"] = true,
	["GuildBossClaim"] = true,
	["GuildChestClaim"] = true,
	["GuildExpeditionClaim"] = true,
	["GuildDispatch"] = true,
	["GuildNewBoard"] = true,
	["GuildBagOpen"] = true,
	["GuildChestOpen"] = true,
	["GuildDonate"] = true,
	["OpenWorldBag"] = true,
	["ClaimElementRelic"] = true,
	["GuildShop"] = true,
	["ArenaShop"] = true,
	["PaidShop"] = true,
	["CraftHero"] = true,
	["HunterLook"] = true,
	["PetSkinEquip"] = true,
	["PetSkinHide"] = true,
	["PetShine"] = true,
	["ProfileFrame"] = true,
	["ProfilePicture"] = true,
	["BondFocus"] = true,
	["BondTitle"] = true,
	["DuelDecline"] = true,
	["Code"] = true,
	["Daily"] = true,
	["Mission"] = true,
	["Collection"] = true,
	["Offline"] = true,
	["VipDaily"] = true,
	["LuckyPurchase"] = true,
	["LuckyCancel"] = true,
	["DropUpgrade"] = true,
	["DropUpgradeCancel"] = true,
	["GiftPick"] = true,
	["GiftCancel"] = true,
	["GiftSend"] = true,
	["GiftRedeem"] = true,
	["RefreshPasses"] = true
})
local v_u_7 = table.freeze({
	["refresh"] = true,
	["hatch"] = true,
	["gift"] = true,
	["buy"] = true,
	["gear"] = true,
	["pending"] = true,
	["decor"] = true,
	["color"] = true,
	["title"] = true,
	["frame"] = true,
	["look"] = true,
	["scarf"] = true
})
function v_u_5.allowsCommand(p8, p9) -- name: allowsCommand
	-- upvalues: (copy) v_u_7, (copy) v_u_6
	if p8 ~= "Winter" then
		return v_u_6[p8] == true
	end
	local v10
	if type(p9) == "table" then
		v10 = v_u_7[p9.op] == true
	else
		v10 = false
	end
	return v10
end
local v_u_11 = string.split("id key name look side slot ownerId ownerName awake teamUp role boss summoned gear loadout art row element element2 elite lungeSpecial normalKind specialDuration duration maxHp tint sprite sheet special modeUltimate", " ")
local v_u_12 = string.split("id partySize partyHost partyPet time seq wave auto done win choice boonLeft paused waveAt phase zone plus cracks challenge cracked eclipse level abyss timedOut seal speed winter wTeam wHost petAt bellUntil ringResult signalEnd bossNuke", " ")
local function v_u_16(p13) -- name: mark
	local v14 = {}
	for v15 in pairs(p13.marks) do
		v14[#v14 + 1] = v15.id
	end
	return {
		["k"] = p13.k,
		["marked"] = v14
	}
end
function v_u_5.pack(p17, p18) -- name: pack
	-- upvalues: (copy) v_u_12, (copy) v_u_11, (copy) v_u_16, (copy) v_u_2
	local v19 = p17.b
	local v20 = {
		["actors"] = {},
		["events"] = {},
		["effects"] = {}
	}
	for _, v21 in ipairs(v_u_12) do
		v20[v21] = v19[v21]
	end
	for _, v22 in ipairs(v19.events) do
		if v22.seq <= p17.seq then
			continue
		end
		v20.events[#v20.events + 1] = v22
	end
	p17.seq = v19.seq
	local v23 = {}
	for v24, v25 in ipairs(v19.units) do
		local v26 = {
			["id"] = v25.id
		}
		local v27
		if v19.eclipse and v25.side == 2 then
			v27 = v25.sprite or nil
		else
			v27 = nil
		end
		v26.sprite = v27
		v26.hp = v25.hp
		v26.energy = v25.energy
		v26.shield = v25.shield
		local v28 = (v25.shieldUntil or 0) - v19.time
		v26.shieldLeft = math.max(0, v28)
		v26.pose = v25.pose
		v26.poseAt = v25.poseAt
		v26.target = v25.target
		v26.attackCount = v25.attackCount
		v26.renewalCount = v25.renewalCount
		v26.copiedKey = v25.copiedKey
		v26.status = v25.status
		v26.moveNo = v25.moveNo
		v26.castAt = v25.castAt
		v26.nextAt = v25.nextAt
		v26.busy = v25.busy
		if v25.side == 1 then
			v26.stats = {
				["dealt"] = v25.dealt or 0,
				["healed"] = v25.healed or 0,
				["taken"] = v25.taken or 0,
				["peak"] = v25.peak or 0
			}
			if v25.gear and #v25.gear > 0 then
				v26.ready = {}
				for v29, v30 in ipairs(v25.gear) do
					v26.ready[v29] = v30.ready or 0
				end
			end
		end
		if p18 or not p17.known[v25] then
			local v31 = {}
			for _, v32 in ipairs(v_u_11) do
				v31[v32] = v25[v32]
			end
			v26.base = v31
		elseif p17.known[v25] ~= v25.maxHp then
			v26.maxHp = v25.maxHp
		end
		v23[v25] = v25.maxHp
		v20.actors[v24] = v26
	end
	p17.known = v23
	for _, v33 in ipairs(v19.fxQueue) do
		local v34 = v33[3]
		local v35 = v20.effects
		local v36 = #v20.effects + 1
		local v37 = {
			["kind"] = v33[1]
		}
		local v38 = v33[2]
		if v38 then
			v38 = v33[2].id
		end
		v37.a = v38
		local v39
		if v34 then
			v39 = v34.id
		else
			v39 = v34
		end
		v37.t = v39
		local v40
		if v33[1] == "seal" then
			v40 = v_u_16(v34) or nil
		else
			v40 = nil
		end
		v37.seal = v40
		v37.d = v33[4]
		v37.at = v33[5]
		v35[v36] = v37
	end
	local v41 = v19.fxQueue
	table.clear(v41)
	if v19.chief then
		v20.chief = v19.chief.id
	end
	if v19.goal then
		local v42 = v19.goal
		v20.goal = {
			["slot"] = v42.slot,
			["serial"] = v42.serial,
			["k"] = v42.k,
			["name"] = v42.name,
			["owner"] = v42.owner.id,
			["final"] = v42.final,
			["hp"] = v42.hp,
			["maxHp"] = v42.maxHp,
			["untilAt"] = v42.untilAt
		}
	end
	if v19.far then
		v20.far = {
			["at"] = v19.far.at,
			["target"] = v19.far.v.slot
		}
	end
	if v19.spirit then
		v20.spirit = {
			["i"] = v19.spirit.i,
			["nextAt"] = v19.spirit.nextAt,
			["shown"] = v19.spirit.shown
		}
	end
	local v43 = v19.petSource
	if v43 then
		v20.petStats = {
			["id"] = "PET",
			["pet"] = nil,
			["name"] = nil,
			["beast"] = nil,
			["shiny"] = nil,
			["stats"] = nil,
			["pet"] = v43.def,
			["name"] = v43.name,
			["beast"] = v43.beast,
			["shiny"] = v43.shiny,
			["stats"] = {
				["dealt"] = nil,
				["taken"] = 0,
				["healed"] = nil,
				["peak"] = nil,
				["dealt"] = v43.dealt,
				["healed"] = v43.healed,
				["peak"] = v43.peak
			}
		}
	end
	local v44 = v19.done or v19.paused
	if not v44 then
		if v19.choice == nil or v19.choice == false then
			if v19.transition == nil then
				v44 = false
			else
				v44 = v19.transition ~= false
			end
		else
			v44 = true
		end
	end
	v20.gearBlocked = v44
	if v19.choice == true and not (v19.eclipse or v19.winter) then
		v20.boons = v19.boons and ({
			["attack"] = v19.boons.attack,
			["health"] = v19.boons.health
		} or {
			["attack"] = 0,
			["health"] = 0
		}) or {
			["attack"] = 0,
			["health"] = 0
		}
		v20.boonPick = v_u_2.DungeonBoon(v19.units)
	end
	v20.reward = p17.reward
	return v20
end
function v_u_5.view(p45) -- name: view
	local v50 = {
		["units"] = {},
		["map"] = {},
		["trialProfile"] = {
			["heroes"] = p45.heroes
		},
		["petSource"] = {
			["id"] = "PET"
		},
		["events"] = {},
		["Living"] = function(p46, p47) -- name: Living
			local v48 = {}
			for _, v49 in ipairs(p46.units) do
				if v49.side ~= p47 or v49.hp <= 0 then
					continue
				end
				v48[#v48 + 1] = v49
			end
			return v48
		end
	}
	return v50
end
function v_u_5.read(p51, p52, p53) -- name: read
	-- upvalues: (copy) v_u_12
	for _, v54 in ipairs(v_u_12) do
		p51[v54] = p52[v54]
	end
	local v55 = p51.map
	local v56 = {
		["PET"] = p51.petSource
	}
	local v57 = p51.units
	for v58, v59 in ipairs(p52.actors) do
		local v60 = v59.base or v55[v59.id]
		if not v60 then
			continue
		end
		v60.castAt = nil
		v60.moveNo = nil
		v60.poseAt = nil
		v60.pose = nil
		v60.target = nil
		v60.copiedKey = nil
		for v61, v62 in pairs(v59) do
			if v61 == "base" then
				continue
			end
			v60[v61] = v62
		end
		if v59.ready then
			for v63, v64 in ipairs(v59.ready) do
				if not v60.gear[v63] then
					continue
				end
				v60.gear[v63].ready = v64
			end
		end
		v57[v58] = v60
		v56[v60.id] = v60
	end
	for v65 = #v57, #p52.actors + 1, -1 do
		v57[v65] = nil
	end
	p51.map = v56
	p51.chief = v56[p52.chief]
	p51.far = p52.far and ({
		["at"] = p52.far.at,
		["v"] = {
			["slot"] = p52.far.target
		}
	} or nil) or nil
	local v66 = p52.goal
	if v66 then
		v66.owner = v56[v66.owner]
		if p51.goal and p51.goal.serial == v66.serial then
			p51.goal.hp = v66.hp
		else
			p51.goal = v66
		end
	else
		p51.goal = nil
	end
	p51.boons = p52.boons
	p51.boonPick = p52.boonPick
	p51.spirit = p52.spirit
	p51.reward = p52.reward
	p51.petStats = p52.petStats
	p51.gearBlocked = p52.gearBlocked
	p51.mode = "rift"
	if p53 then
		local v67 = p53.party.buffer
		for _, v68 in ipairs(p52.events) do
			if v68.kind == "pet_cast" and (v68.a == "PET" and p53.spirit) then
				p53.spirit:winterCast(v68, v56)
			else
				v67[#v67 + 1] = v68
			end
		end
		for _, v69 in ipairs(p52.effects) do
			local v70 = v56[v69.a]
			local v71 = v56[v69.t]
			if v69.seal then
				v71 = v69.seal
				v71.marks = {}
				for _, v72 in ipairs(v71.marked) do
					if not v56[v72] then
						continue
					end
					v71.marks[v56[v72]] = true
				end
			end
			if not v70 or v69.t and not v71 then
				continue
			end
			local v73 = p53.q
			v73[#v73 + 1] = {
				v69.kind,
				v70,
				v71,
				v69.d,
				v69.at
			}
		end
	end
end
function v_u_5.start(p74, p75) -- name: start
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5
	if not (v_u_2.UD1Studio and game:GetService("RunService"):IsServer()) then
		return nil, "RIFT UNAVAILABLE"
	end
	local v76 = p74.p
	if p74.rift or (p74.raidRoom or (p74.tradeRoom or (p74.joinPending or (p74.isDuelGuest or p74.b and (p74.b.mode ~= "infinite" and not p74.b.done))))) then
		return nil, "FINISH THE CURRENT BATTLE OR PARTY FIRST"
	end
	local v77 = v_u_3.access
	local v78 = v_u_3.state
	local v79 = os.time() / 86400
	if not v77(v78(v76, (math.floor(v79))), p75.level) then
		return nil, "CLEAR HARD 20 / NIGHTMARE 20 FIRST"
	end
	local v80, v81 = v_u_2.ValidateTeam(v76, "dungeon")
	if not v80 then
		return nil, v81
	end
	local v82 = p75.order
	if type(v82) ~= "number" or (v82 % 1 ~= 0 or (v82 < 1 or v82 > 6)) then
		return nil, "INVALID SEAL ORDER"
	end
	local v83 = {
		["level"] = nil,
		["challenge"] = nil,
		["reserve"] = nil,
		["order"] = nil,
		["equipped"] = true,
		["level"] = p75.level,
		["challenge"] = p75.challenge == true,
		["reserve"] = p75.reserve == true,
		["order"] = v82
	}
	local v84 = v_u_4.new(v76, v83, Random.new())
	v84.id = game.HttpService:GenerateGUID(false)
	v84.fxQueue = {}
	local v85 = v_u_2.MaxSpeed
	v84.speed = math.min(3, v85(v76))
	local v86 = {
		["b"] = nil,
		["seq"] = nil,
		["known"] = nil,
		["at"] = nil,
		["ticks"] = 0,
		["credit"] = 0,
		["b"] = v84,
		["seq"] = v84.seq,
		["known"] = {},
		["at"] = os.clock()
	}
	local v87 = v_u_5.pack(v86, true)
	p74.rift = v86
	return v87
end
function v_u_5.control(p88, p89, p90, p91) -- name: control
	-- upvalues: (copy) v_u_2
	local v92
	if p88 then
		v92 = p88.rift
	else
		v92 = p88
	end
	if v92 and v92.b.id == p89 then
		local v93 = v92.b
		if p90 == "choose" and not v92.winter then
			if type(p91) ~= "table" or (p91.floor ~= v93.wave or (not v93.choice or v93.done)) then
				return
			end
			p91 = p91.pick
		end
		if v92.winter then
			v92.winter:control(v92, p88, p90, p91)
			return
		elseif v92.party then
			v92.party.control(v92, p88, p90, p91)
			return
		elseif p90 == "exit" then
			p88.rift = nil
			p88.dirty = true
			return
		elseif p90 == "ready" then
			v92.ready = true
			v92.at = os.clock()
			return
		elseif v92.ready and not v93.done then
			if p90 == "pause" and type(p91) == "boolean" then
				v93.paused = p91
				v92.at = os.clock()
				v92.push = true
				return
			elseif v93.paused then
				return
			elseif p90 == "speed" and (p91 == 1 or (p91 == 2 or p91 == 3)) then
				local v94 = v_u_2.MaxSpeed
				local v95 = p88.p
				v93.speed = math.min(p91, v94(v95))
				return
			elseif p90 == "auto" and type(p91) == "boolean" then
				v93.auto = p91
				return
			elseif p90 == "choose" and (v93.choice and (p91 == "attack" or p91 == "health")) then
				v93:Choose(p91)
				v92.push = true
				return
			elseif p90 == "gear1" or p90 == "gear2" then
				for _, v96 in ipairs(v93:Living(1)) do
					if v96.slot ~= p91 or v96.summoned then
						continue
					end
					v93:GearSkill(v96, p90 == "gear1" and 1 or 2)
					return
				end
			elseif p90 == "ult" and not v93.choice then
				for _, v97 in ipairs(v93:Living(1)) do
					if v97.slot ~= p91 or (v97.summoned or v97.energy < 100) then
						continue
					end
					v97.manual = true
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
function v_u_5.tick(p98, p99, p100, p101) -- name: tick
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
	local v102 = p98.rift
	local v103 = v102.b
	if v102.ready and not v103.paused then
		v102.ticks = v102.ticks + 1
		local v104 = v103.wave
		local v105 = v103.counts.kills
		local v106 = v103.counts.specials
		local v107 = v103.choice
		v103:Step(0.05, v103.trialProfile)
		if v103.choice and not v107 then
			v102.push = true
		end
		if v105 < v103.counts.kills or v106 < v103.counts.specials then
			local v108 = v103.counts.kills - v105
			local v109 = math.max(0, v108)
			local v110 = v103.counts.specials - v106
			local v111 = math.max(0, v110)
			require(v_u_1.WinterState).count(p98.p, p101, 0, v109, v111, 0)
			if not v103.eclipse then
				p99.CountTrialCombat(p98.p, v109, v111, false)
				p98.countsDirty = true
			end
		end
		if v103.pendingWaveReward then
			v103.pendingWaveReward = false
			if not v103.eclipse then
				local v112 = p99.RiftReward(p98.p, v103, p100, p101, false)
				v102.ore = (v102.ore or 0) + (v103.waveBoss and v_u_2.WaveOre.boss or v_u_2.WaveOre.regular)
				v102.credit = v102.credit + v112
			end
		end
		if v103.done then
			local v113 = v_u_3.state
			local v114 = p98.p
			local v115 = p101 / 86400
			local v116 = v113(v114, (math.floor(v115)))
			local v117 = v116.tokens
			local v118 = v116.eggs
			local v119 = not v116.clears[v103.level]
			if v103.win and ((v103.cleared or 0) == v103.maxWaves and v_u_3.credit(v116, v103.id, v103.level, v116.day, v103.order[3], true)) then
				if v103.eclipse then
					if v117 < v116.tokens then
						p99.CountTrialCombat(p98.p, v103.counts.kills, v103.counts.specials, true)
					end
				else
					v102.credit = v102.credit + p99.RiftReward(p98.p, v103, p100, p101, true)
				end
				local v120 = p98.p
				v120.revision = v120.revision + 1
			else
				v103.win = false
			end
			local v121 = not v103.eclipse and v103.win
			if v121 then
				v121 = v_u_2.DungeonTiers[2]
			end
			local v122 = {
				["ore"] = (v102.ore or 0) + (v121 and (v121.ore or 0) or 0),
				["crest"] = v121 and v121.crest or 0,
				["gems"] = v102.credit,
				["tokens"] = v116.tokens - v117,
				["eggs"] = v116.eggs - v118
			}
			if v119 then
				v119 = v103.win
			end
			v122.first = v119
			v122.epoch = v116.epoch
			v102.reward = v122
			require(v_u_1.AwayResume).Finished(p98, v102)
			p98.dirty = true
			p98.rift = nil
		end
		if v103.done or (v103.wave ~= v104 or (v102.ticks % 2 == 0 or v102.push)) then
			v102.push = nil
			return v_u_5.pack(v102)
		end
	else
		if os.clock() - v102.at > (v102.ready and v_u_5.PauseLimit or 180) then
			p98.rift = nil
			p98.dirty = true
			return {
				["id"] = nil,
				["expired"] = true,
				["id"] = v103.id
			}
		end
		if v102.push then
			v102.push = nil
			return v_u_5.pack(v102)
		end
	end
end
function v_u_5.mount(p_u_123) -- name: mount
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v124 = Instance.new("RemoteEvent")
	v124.Name = "RiftStream"
	v124.OnServerEvent:Connect(function(p125, p126, p127, p128)
		-- upvalues: (copy) p_u_123, (ref) v_u_5
		local v129 = p_u_123[p125]
		local v130
		if v129 then
			v130 = v129.rift
		else
			v130 = v129
		end
		if v130 and p126 == v130.b.id then
			local v131 = os.clock()
			local v132 = math.floor(v131)
			if v129.riftSec ~= v132 then
				v129.riftSec = v132
				v129.riftCount = 0
			end
			v129.riftCount = v129.riftCount + 1
			if v129.riftCount <= 18 or (p127 == "exit" or p127 == "ready" and not v130.party) then
				v_u_5.control(v129, p126, p127, p128)
			end
		end
	end)
	v124.Parent = v_u_1
	return v124
end
return v_u_5
-- Path : ReplicatedStorage.ManhwaPixel.BossMechanics
local v_u_1 = require(script.Parent.ElementDomains)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.RushCombat)
local v_u_4 = require(script.Parent.RushRules).Bosses
local v_u_5 = require(script.Parent.ModeUltimateRules)
local v_u_16 = {
	["CancelNuke"] = function(p6, p7) -- name: CancelNuke
		local v8 = p6.bossNuke
		if v8 then
			p6.bossNuke = nil
			local v9 = p6:Find(v8.id)
			if v9 then
				if v9.art == "IronEclipse" or (p6.mode == "guild" or v9.modeUltimate) then
					v9.pose = "idle"
					v9.poseAt = p6.time
				end
				local v10 = v9.busy
				local v11 = p6.time + 0.25
				v9.busy = math.min(v10, v11)
				p6:Event("nuke_break", v9, nil, 0, {
					["reason"] = p7
				})
			end
		end
	end,
	["Damaged"] = function(p12, p13, p14) -- name: Damaged
		-- upvalues: (copy) v_u_16
		local v15 = p12.bossNuke
		if v15 and v15.id == p13.id then
			v15.damage = v15.damage + p14
			if v15.damage >= v15.need then
				v_u_16.CancelNuke(p12, "DAMAGE BREAK")
			end
		end
	end
}
local v_u_17 = {
	{
		["name"] = "CITADEL CRUSH",
		["beats"] = nil,
		["power"] = nil,
		["beats"] = { 0 },
		["power"] = { 1.5 }
	},
	{
		["name"] = "TWIN FAULT RUPTURE",
		["beats"] = nil,
		["power"] = nil,
		["beats"] = { 0, 0.4 },
		["power"] = { 0.65, 1 }
	},
	{
		["name"] = "EMERALD REQUIEM",
		["beats"] = nil,
		["power"] = nil,
		["beats"] = { 0, 0.25, 0.5 },
		["power"] = { 0.45, 0.45, 0.9 }
	},
	[4] = require(script.Parent.GuildVarkuun).move
}
v_u_16.GuildMoves = v_u_17
local function v_u_34(p18) -- name: guildStep
	-- upvalues: (copy) v_u_2, (copy) v_u_17, (copy) v_u_16
	local v19 = p18:Living(2)[1]
	local v20 = v_u_2.GuildTiers[p18.diff]
	local v21 = v_u_17[p18.diff]
	if p18.done or (not v19 or (not v19.boss or (not v20 or (not v21 or (v19.row ~= v20.enemy - 1 or p18.transition))))) then
		p18.bossNuke = nil
		p18.guildVolley = nil
		return
	end
	local v22 = p18.time
	local v23 = p18.bossNuke
	local v24 = p18.guildVolley
	if v23 then
		if v23.id ~= v19.id then
			p18.bossNuke = nil
			return
		end
		if v19.status.stun ~= nil or v19.status.freeze ~= nil then
			v_u_16.CancelNuke(p18, "CONTROL BREAK")
			return
		end
		if v22 + 1e-7 < v23.untilAt then
			return
		end
		p18.bossNuke = nil
		v24 = {
			["id"] = nil,
			["at"] = nil,
			["index"] = 1,
			["id"] = v19.id,
			["at"] = v22
		}
		p18.guildVolley = v24
		v19.pose = "special"
		v19.poseAt = v22
		v19.busy = v22 + v21.beats[#v21.beats] + 0.96
		local v25 = v19.nextAt or 0
		local v26 = v19.busy + 0.12
		v19.nextAt = math.max(v25, v26)
		p18:Event("nuke", v19, nil, 0, {
			["element"] = v19.element,
			["name"] = v21.name
		})
	end
	if not v24 then
		if v22 + 1e-7 < (p18.nextBossNuke or (p18.waveStartedAt or 0) + (v21.first or 15)) or v22 < (v19.busy or 0) or (v19.status.stun ~= nil or (v19.status.freeze ~= nil or v19.status.timestop ~= nil)) then
			return
		elseif not p18.timeLimit or v22 + 3.5 + v21.beats[#v21.beats] <= p18.timeLimit + 1e-7 then
			p18.nextBossNuke = v22 + (v21.rest or 24)
			local v27 = {
				["id"] = nil,
				["untilAt"] = nil,
				["damage"] = 0,
				["need"] = nil,
				["name"] = nil,
				["id"] = v19.id,
				["untilAt"] = v22 + 3.5
			}
			local v28 = 1
			local v29 = v21.breakDamage
			if not v29 then
				local v30 = v20.hp * 0.015
				v29 = math.floor(v30)
			end
			v27.need = math.max(v28, v29)
			v27.name = v21.name
			p18.bossNuke = v27
			v19.busy = v22 + 3.5
			v19.pose = "charge"
			v19.poseAt = v22
			p18:Event("nuke_charge", v19, nil, 3.5, {
				["element"] = v19.element,
				["name"] = v21.name
			})
		end
	end
	if v24.id ~= v19.id then
		p18.guildVolley = nil
		return
	end
	while true do
		if not v21.beats[v24.index] or v22 + 1e-7 < v24.at + v21.beats[v24.index] then
			if not v21.beats[v24.index] or v19.hp <= 0 then
				p18.guildVolley = nil
			end
			return
		end
		local v31 = p18:Target(v19)
		if not v31 or v19.hp <= 0 then
			p18.guildVolley = nil
			return
		end
		local v32 = p18.ud1
		if v32 then
			v32 = p18.ud1:start(v19, v31, true, true, true)
		end
		for _, v33 in ipairs(p18:Living(1)) do
			if v19.hp <= 0 or p18.done then
				break
			end
			p18:Damage(v19, v33, v21.power[v24.index], true)
		end
		if v32 then
			p18.ud1:attach(v32)
		end
		v24.index = v24.index + 1
	end
end
local function v_u_52(p35) -- name: modeStep
	-- upvalues: (copy) v_u_5, (copy) v_u_16, (copy) v_u_2
	local v36 = p35.bossNuke
	local v37 = p35.time
	if not v36 and v37 + 1e-7 < (p35.nextBossNuke or (p35.waveStartedAt or 0) + 15) then
		return
	end
	if p35.done or p35.transition then
		p35.bossNuke = nil
		return
	end
	local v38 = p35.chief or p35:Living(2)[1]
	local v39 = v_u_5.Id(v38)
	if not v39 or (v38.hp <= 0 or v36 and v36.id ~= v38.id) then
		p35.bossNuke = nil
		return
	end
	if p35.bellUntil or (p35.goal or p35.far) then
		if v36 then
			v_u_16.CancelNuke(p35, "PHASE BREAK")
		end
		return
	end
	local v40 = v38.status.stun ~= nil or (v38.status.freeze ~= nil or v38.status.timestop ~= nil)
	if not v36 then
		if v40 or (v37 < (v38.busy or 0) or (v37 < (v38.ultimateRest or 0) or v37 < (p35.signalEnd or 0))) then
			return
		else
			local v41 = p35.winter and v_u_2.Raid.Seconds or (p35.timeLimit or (p35.waveAt or 0) + 120)
			if v37 + 3.5 <= v41 + 1e-7 and v_u_5.Power(v39) then
				local v42 = v38.maxHp * 0.035
				local v43 = math.max(1, v42)
				if p35.mode == "world" then
					local v44 = v39 == 55 and 2500000 or 150000
					v43 = math.min(v43, v44)
				end
				local v45 = v_u_5.Names[v39]
				p35.nextBossNuke = v37 + 24
				p35.bossNuke = {
					["id"] = nil,
					["name"] = nil,
					["untilAt"] = nil,
					["need"] = nil,
					["damage"] = 0,
					["id"] = v38.id,
					["name"] = v45,
					["untilAt"] = v37 + 3.5,
					["need"] = v43
				}
				v38.pose = "charge"
				v38.poseAt = v37
				v38.busy = v37 + 3.5
				p35:Event("nuke_charge", v38, nil, 3.5, {
					["name"] = v45,
					["element"] = v38.element
				})
			end
		end
	end
	if v40 then
		v_u_16.CancelNuke(p35, "CONTROL BREAK")
		return
	end
	if v37 + 1e-7 < v36.untilAt then
		return
	end
	p35.bossNuke = nil
	local v46 = p35:Target(v38)
	if not v46 then
		return
	end
	v38.pose = "special"
	v38.poseAt = v37
	v38.busy = v37 + 0.96
	local v47 = v38.nextAt or 0
	local v48 = v38.busy + 0.12
	v38.nextAt = math.max(v47, v48)
	v38.ultimateRest = v38.busy
	p35:Event("nuke", v38, nil, 0, {
		["name"] = v36.name,
		["element"] = v38.element
	})
	local v49 = v_u_5.Power(v39)
	local v50 = p35.ud1
	if v50 then
		v50 = p35.ud1:start(v38, v46, true, true, true)
	end
	for _, v51 in ipairs(p35:Living(1)) do
		if v38.hp <= 0 or p35.done then
			break
		end
		p35:Damage(v38, v51, v49, true)
	end
	if v50 then
		p35.ud1:attach(v50)
	end
end
local v_u_53 = { 1.718, 2.048, 2.698 }
local v_u_54 = { 1.92, 2.44, 3.4 }
local v_u_55 = { 0.23, 0.27, 0.5 }
local function v_u_75(p56) -- name: chapterStep
	-- upvalues: (copy) v_u_54, (copy) v_u_53, (copy) v_u_16, (copy) v_u_5, (copy) v_u_55
	local v57 = p56:Find("E3_1")
	if p56.done or (p56.transition or (not v57 or (not v57.worldChapter or (not v57.boss or v57.hp <= 0)))) then
		p56.bossNuke = nil
		return
	end
	local v58 = v57.worldChapter >= 19
	local v59 = v58 and v_u_54 or v_u_53
	local v60 = v58 and 1.72 or v59[1]
	local v61 = p56.time
	local v62 = p56.bossNuke
	local v63 = v57.status.stun ~= nil or (v57.status.freeze ~= nil or v57.status.timestop ~= nil)
	if v62 then
		if v62.id ~= v57.id then
			p56.bossNuke = nil
			return
		end
		if v63 then
			v_u_16.CancelNuke(p56, "CONTROL BREAK")
			return
		end
		if v61 + 1e-7 < v62.untilAt then
			return
		end
		p56.bossNuke = nil
		v57.chapterBeat = 1
		v57.pose = "special"
		v57.poseAt = v61
		v57.busy = v62.started + (v58 and 4.92 or 4.05)
		local v64 = v57.nextAt or 0
		local v65 = v57.busy + 0.12
		v57.nextAt = math.max(v64, v65)
		p56:Event("nuke", v57, p56:Find(v57.target), 0, {
			["element"] = v57.element,
			["name"] = v62.name
		})
	end
	if not v57.chapterBeat then
		if v61 + 1e-7 < (p56.nextBossNuke or (1 / 0)) or (v63 or v61 < v57.busy) then
			return
		elseif v61 + v59[3] > (p56.waveAt or 0) + 120 then
			return
		else
			local v66 = p56:Target(v57)
			if v66 then
				local v67 = v_u_5.Names[v57.modeUltimate]
				p56.nextBossNuke = v61 + 20
				local v68 = {
					["id"] = nil,
					["name"] = nil,
					["started"] = nil,
					["untilAt"] = nil,
					["need"] = nil,
					["damage"] = 0,
					["id"] = v57.id,
					["name"] = v67,
					["started"] = v61,
					["untilAt"] = v61 + v60
				}
				local v69 = v57.maxHp * 0.12
				v68.need = math.max(1, v69)
				p56.bossNuke = v68
				v57.target = v66.id
				v57.pose = "charge"
				v57.poseAt = v61
				v57.busy = v61 + v60
				v57.chapterStarted = v61
				p56:Event("nuke_charge", v57, v66, v60, {
					["name"] = v67,
					["element"] = v57.element
				})
			end
		end
	end
	while true do
		if not v57.chapterBeat or v61 + 1e-7 < v57.chapterStarted + v59[v57.chapterBeat] then
			return
		end
		local v70 = p56:Target(v57)
		if not v70 or (v57.hp <= 0 or p56.done) then
			v57.chapterBeat = nil
			return
		end
		local v71 = p56.ud1
		if v71 then
			v71 = p56.ud1:start(v57, v70, true, true, true)
		end
		local v72 = v_u_5.Power(v57.modeUltimate) * v_u_55[v57.chapterBeat]
		for _, v73 in ipairs(p56:Living(1)) do
			if v57.hp <= 0 or p56.done then
				break
			end
			p56:Damage(v57, v73, v72, true)
		end
		if v71 then
			p56.ud1:attach(v71)
		end
		local v74
		if v57.chapterBeat < #v59 then
			v74 = v57.chapterBeat + 1 or nil
		else
			v74 = nil
		end
		v57.chapterBeat = v74
	end
end
function v_u_16.Step(p76) -- name: Step
	-- upvalues: (copy) v_u_75, (copy) v_u_52, (copy) v_u_34, (copy) v_u_3, (copy) v_u_1, (copy) v_u_2, (copy) v_u_16, (copy) v_u_4, (copy) v_u_5
	if p76.mode == "story" and p76.stage > 65 then
		if p76.waveBoss then
			v_u_75(p76)
		end
		return
	elseif p76.winter or (p76.mode == "story" or (p76.mode == "dungeon" or p76.mode == "world")) then
		v_u_52(p76)
		return
	elseif p76.mode == "guild" then
		v_u_34(p76)
		return
	else
		local v77 = p76.secretStage == "fight"
		if p76.mode == "element" or (p76.mode == "rush" or (p76.mode == "raid" or v77)) then
			if p76.mode == "rush" then
				v_u_3.Tick(p76)
			end
			local v78 = p76:Living(2)[1]
			if v78 then
				local v79 = v_u_1[p76.element]
				if v79 and p76.mode == "element" then
					if not p76.elementDomain and v78.hp <= v78.maxHp * 0.7 then
						p76.elementDomain = true
						p76.domainAt = p76.time
						p76:Event("domain", v78, nil, 0, {
							["name"] = v79.name,
							["element"] = p76.element,
							["description"] = v79.text
						})
					end
					if p76.elementDomain and p76.time >= (p76.domainAt or 0) then
						local v80 = not p76.domainPulsed
						p76.domainPulsed = true
						p76.domainAt = p76.time + v79.every
						for _, v81 in ipairs(v79.self) do
							p76:Status(v78, v81[1], v78, v79.every + 0.1, v81[2])
						end
						if v79.shield then
							p76:Status(v78, "shield", v78, v79.every, v79.shield)
						end
						for _, v82 in ipairs(p76:Living(1)) do
							for _, v83 in ipairs(v79.team) do
								p76:Status(v82, v83[1], v78, v79.every + 0.1, v83[2])
							end
							if not v79.pulse or v80 then
								break
							end
							p76:Status(v82, v79.pulse[1], v78, v79.pulse[2])
						end
						p76:Event("domain_pulse", v78, nil, 0, {
							["element"] = p76.element,
							["name"] = v79.name
						})
					end
				end
				local v84 = p76.mode == "raid" and 18 or (p76.mode == "rush" and 15 or 20)
				local v85 = p76.mode == "raid" and 26 or 24
				local v86 = p76.mode == "raid" and 0.025 or (p76.mode == "rush" and 0.035 or 0.015)
				if v77 then
					v86 = v_u_2.SecretTrial.breakFraction
					v85 = 15
					v84 = 7
				end
				local v87 = p76.bossNuke
				if v87 then
					if v78.status.stun ~= nil or v78.status.freeze ~= nil then
						v_u_16.CancelNuke(p76, "CONTROL BREAK")
						return
					end
					if p76.time >= v87.untilAt then
						p76.bossNuke = nil
						if v77 then
							v78.pose = "special"
							v78.poseAt = p76.time - 0.83
							v78.busy = p76.time + 0.52
							v78.nextAt = p76.time + 0.84
						end
						p76:Event("nuke", v78, nil, 0, {
							["element"] = v78.element,
							["name"] = v87.name
						})
						local v88 = p76.ud1
						if v88 then
							v88 = p76.ud1:start(v78, p76:Target(v78), true, true, true)
						end
						for _, v89 in ipairs(p76:Living(1)) do
							local v90 = p76.mode == "raid" and ({
								[1] = 0.9,
								[3] = 1.4,
								[4] = 1.6
							})[p76.diff]
							if not v90 then
								if p76.mode == "rush" then
									local v91 = (p76.wave - 1) / 9
									v90 = math.clamp(v91, 0, 1) * 0.5 + 0.85 or 1.5
								else
									v90 = 1.5
								end
							end
							p76:Damage(v78, v89, v90, true)
						end
						if v88 then
							p76.ud1:attach(v88)
							return
						end
					end
				elseif p76.time >= (v78.busy or 0) and (v78.status.stun == nil and (v78.status.freeze == nil and p76.time >= (p76.nextBossNuke or (p76.waveStartedAt or 0) + v84))) then
					local v92
					if p76.mode == "rush" then
						v92 = v_u_4[v78.rushBoss or p76.wave]
					else
						v92 = false
					end
					local v93 = v77 and v_u_2.SecretTrial.nuke or (v92 and v92.ultimate or v_u_5.Names[v_u_5.Id(v78)])
					p76.nextBossNuke = p76.time + v85
					p76.bossNuke = {
						["id"] = nil,
						["untilAt"] = nil,
						["damage"] = 0,
						["need"] = nil,
						["name"] = nil,
						["id"] = v78.id,
						["untilAt"] = p76.time + 3.5,
						["need"] = v78.maxHp * v86,
						["name"] = v93
					}
					v78.busy = p76.time + 3.5
					if v77 then
						v78.pose = "charge"
						v78.poseAt = p76.time
					end
					p76:Event("nuke_charge", v78, nil, 3.5, {
						["element"] = v78.element,
						["name"] = v93 or (p76.mode == "raid" and "RIFT ANNIHILATION" or (p76.mode == "rush" and "RIFT COLLAPSE" or "ELEMENTAL COLLAPSE"))
					})
				end
			end
		else
			return
		end
	end
end
return v_u_16
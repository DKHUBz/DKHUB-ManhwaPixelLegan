-- Path : ReplicatedStorage.ManhwaPixel.StudioRaidPreview
local v_u_1 = require(script.Parent.GameData)
require(script.Parent.Progression)
local v_u_2 = require(script.Parent.RaidParties)
local v_u_3 = {}
v_u_3.__index = v_u_3
function v_u_3.new(p4, p5) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
	p4.userId = 99999971
	local v6 = p5.members or 4
	local v7 = {}
	local v8 = {}
	for v9 = 1, math.clamp(v6, 1, 4) do
		local v10 = {
			["UserId"] = v9 + 99999970,
			["DisplayName"] = "TEST HUNTER " .. v9
		}
		local v11 = v_u_1.DeepCopy(p4)
		v11.userId = v10.UserId
		v11.entitlements = {}
		v11.petId = "previewpet"
		v11.pets = {
			["previewpet"] = {
				["uid"] = "previewpet",
				["def"] = nil,
				["value"] = 0.1,
				["q"] = 0.8,
				["stars"] = nil,
				["shiny"] = nil,
				["def"] = v_u_1.Pets[(v9 - 1) % #v_u_1.Pets + 1].id,
				["stars"] = v9 - 1,
				["shiny"] = v9 == 4
			}
		}
		v11.giftPasses.speed3 = p5.speed3 == true
		for _, v12 in pairs(v11.heroes) do
			local v13 = v9 * 4 + 20
			v12.level = math.min(60, v13)
		end
		v7[v10] = {
			["p"] = nil,
			["rng"] = nil,
			["dirty"] = true,
			["p"] = v11,
			["rng"] = Random.new(v9 + 811)
		}
		v8[v9] = v10
	end
	local v14 = v_u_2.new(v7, function() end)
	local v15 = v_u_3
	local v16 = setmetatable({
		["sessions"] = v7,
		["players"] = v8,
		["manager"] = v14
	}, v15)
	local v17 = {
		["boss"] = p5.boss or "shadow",
		["diff"] = p5.diff or 1
	}
	assert(v16:Handle("RaidCreate", v17))
	for v18 = 2, #v8 do
		local v19 = v7[v8[v18]]
		local v20 = v8[v18]
		assert(v14:Handle(v19, v20, "RaidJoin", {
			["room"] = "1"
		}))
		local v21 = v7[v8[v18]].p.teams[p4.teamSlot][v18]
		local v22 = v7[v8[v18]]
		local v23 = v8[v18]
		assert(v14:Handle(v22, v23, "RaidPick", {
			["key"] = v21
		}))
	end
	if p5.phase == "vote" or (p5.phase == "battle" or p5.phase == "result") then
		v16:Handle("RaidStart", {})
	end
	if p5.phase == "battle" or p5.phase == "result" then
		for _, v24 in ipairs(v8) do
			if v14.rooms["1"].phase ~= "vote" then
				continue
			end
			local v25 = v7[v24]
			local v26 = {
				["owner"] = v8[1].UserId
			}
			assert(v14:Handle(v25, v24, "RaidVote", v26))
		end
		v14:Step(0.05, v_u_1.GearDropDefaults)
	end
	if p5.phase == "battle" and (p5.move == "special" or (p5.move == "nuke" or p5.move == "interrupt")) then
		local v27 = v14.rooms["1"].battle
		local v28 = v27:Living(2)[1]
		for _, v29 in ipairs(v27.units) do
			v29.nextAt = v27.time + 12
			v29.energy = 0
		end
		v27.petAt = v27.time + 15
		if p5.move == "special" then
			v28.busy = v27.time + 0.7
			v28.energy = 100
		else
			v27.nextBossNuke = v27.time + 0.7
			v16.interrupt = p5.move == "interrupt"
		end
	end
	if p5.phase == "result" then
		v14.rooms["1"].battle:Finish(true)
		v14:Step(0.05, v_u_1.GearDropDefaults)
	end
	return v16
end
function v_u_3.Handle(p30, p31, p32) -- name: Handle
	local v33 = p30.sessions[p30.players[1]]
	return p30.manager:Handle(v33, p30.players[1], p31, p32)
end
function v_u_3.State(p34) -- name: State
	local v35 = p34.sessions[p34.players[1]]
	return p34.manager:State(v35), v35.p, v35.b, v35.result
end
function v_u_3.Step(p36, p37) -- name: Step
	-- upvalues: (copy) v_u_1
	local v38 = p36.manager.rooms["1"]
	if v38 then
		v38 = v38.battle
	end
	if p36.interrupt and (v38 and (v38.bossNuke and v38.time >= v38.bossNuke.untilAt - 1.8)) then
		p36.interrupt = false
		v38:Status(v38:Living(2)[1], "stun", v38:Living(1)[1], 1)
	end
	p36.manager:Step(p37, v_u_1.GearDropDefaults)
end
return v_u_3
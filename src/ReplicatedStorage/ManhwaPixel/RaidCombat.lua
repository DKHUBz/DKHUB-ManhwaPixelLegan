-- Path : ReplicatedStorage.ManhwaPixel.RaidCombat
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = v_u_1.Raid
return {
	["Spawn"] = function(p3) -- name: Spawn
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		local v4 = v_u_2.Bosses[p3.raidHero] or v_u_2.Bosses.shadow
		local v5, v6 = v_u_2.Stats(p3.raidHero, p3.diff)
		p3.raidRage = 0
		p3.raidRageAt = p3.time + 10
		p3.raidLastStand = false
		local v7 = {
			["id"] = "E1_1",
			["side"] = 2,
			["slot"] = 1,
			["name"] = nil,
			["art"] = "Enemies",
			["row"] = nil,
			["element"] = nil,
			["hp"] = nil,
			["maxHp"] = nil,
			["atk"] = nil,
			["crit"] = 0.05,
			["critMult"] = 1.5,
			["dr"] = 0,
			["dodge"] = 0,
			["ls"] = 0,
			["sp"] = 0,
			["en"] = 0,
			["interval"] = nil,
			["energy"] = 0,
			["shield"] = 0,
			["status"] = nil,
			["gear"] = nil,
			["pose"] = "idle",
			["poseAt"] = nil,
			["busy"] = 0,
			["nextAt"] = nil,
			["boss"] = true,
			["raidBoss"] = nil,
			["special"] = nil,
			["specialKind"] = "aoe",
			["baseEnergy"] = 15,
			["specialScale"] = 0.75,
			["name"] = v4.name,
			["row"] = v4.enemy - 1,
			["element"] = v_u_1.Enemies[v4.enemy].element,
			["hp"] = v5,
			["maxHp"] = v5,
			["atk"] = v6,
			["interval"] = v4.interval,
			["status"] = {},
			["gear"] = {},
			["poseAt"] = p3.time,
			["nextAt"] = p3.time + 1.1,
			["raidBoss"] = p3.raidHero,
			["special"] = v4.special
		}
		local v8 = p3.units
		table.insert(v8, v7)
		p3:Event("wave", nil, nil, 1, {
			["boss"] = true
		})
	end,
	["Normal"] = function(p9, p10, p11) -- name: Normal
		p10.attackCount = (p10.attackCount or 0) + 1
		p10.pose = "attack"
		p10.poseAt = p9.time
		p10.target = p11.id
		p10.busy = p9.time + 0.95
		p10.nextAt = p9.time + p10.interval
		p9:Event("attack", p10, p11)
		local v12 = p10.attackCount % 3
		if v12 == 0 and (p10.raidBoss == "regressor" or p10.raidBoss == "twin") then
			p9:Schedule(p10, p10, 0.52, 0, false, "raid_charge", false)
		end
		if p10.raidBoss == "shadow" and v12 == 1 then
			p9:Schedule(p10, p11, 0.3, 0.3333333333333333, false, "normal")
			p9:Schedule(p10, p11, 0.42, 0.3333333333333333, false, "normal")
			p9:Schedule(p10, p11, 0.54, 0.3333333333333333, false, "normal")
			return
		elseif p10.raidBoss == "twin" and v12 == 0 then
			for _, v13 in ipairs(p9:Living(1)) do
				p9:Schedule(p10, v13, 0.52, 0.5, false, "raid_burn", false)
			end
		else
			p9:Schedule(p10, p11, 0.52, 1, false, p10.raidBoss == "regressor" and v12 == 0 and "raid_stun" or "normal")
		end
	end,
	["Tick"] = function(p14) -- name: Tick
		if p14.mode == "raid" then
			local v15 = p14:Living(2)[1]
			if v15 then
				if p14.time >= (p14.raidRageAt or 10) then
					p14.raidRageAt = p14.time + 10
					p14.raidRage = (p14.raidRage or 0) + 0.15
					v15.rushBonus = p14.raidRage
					p14:Event("beast", v15, nil, p14.raidRage, {
						["name"] = "RAGE",
						["element"] = nil,
						["element"] = v15.element
					})
				end
				if not p14.raidLastStand and v15.hp <= v15.maxHp * 0.2 then
					p14.raidLastStand = true
					p14:Status(v15, "shield", v15, 10, 0.2)
					p14:Event("beast", v15, nil, 0, {
						["name"] = "LAST STAND",
						["element"] = nil,
						["element"] = v15.element
					})
				end
			end
		else
			return
		end
	end
}
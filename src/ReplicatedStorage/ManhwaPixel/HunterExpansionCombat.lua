-- Path : ReplicatedStorage.ManhwaPixel.HunterExpansionCombat
local v_u_1 = require(script.Parent.GameData)
return {
	["Special"] = function(p2, p3, p4, p5) -- name: Special
		-- upvalues: (copy) v_u_1
		local v6 = v_u_1.Kit(p3.key or p3.copiedKey, p3.awake)
		p3.busy = p2.time + v6.specialDuration
		local v7 = p3.nextAt
		local v8 = p3.busy + 0.1
		p3.nextAt = math.max(v7, v8)
		for v9, v10 in ipairs(v6.specialPlan) do
			local v11
			if v10.target == "enemies" then
				v11 = p2:Living(3 - p3.side)
			elseif v10.target == "allies" then
				v11 = p2:Living(p3.side)
			else
				v11 = { v10.target == "self" and p3 and p3 or p4 }
			end
			for _, v12 in ipairs(v11) do
				p2:Schedule(p3, v12, v10.at, (v10.mult or 0) * p5, true, "hunter30:" .. v9, v10.target == "front")
			end
		end
	end,
	["Absorb"] = function(p13, p14, p15) -- name: Absorb
		if p15 > 0 and (p14.hunterAbsorbUntil and p13.time < p14.hunterAbsorbUntil) then
			p14.hunterAbsorbed = (p14.hunterAbsorbed or 0) + p15
		end
	end,
	["Impact"] = function(p16, p17, p18, p19) -- name: Impact
		-- upvalues: (copy) v_u_1
		local v20 = p17.kind
		if type(v20) ~= "string" or p17.kind:sub(1, 9) ~= "hunter30:" then
			return false
		end
		local v21 = v_u_1.Kit(p18.key or p18.copiedKey, p18.awake)
		local v22 = p17.kind
		local v23 = tonumber(v22:sub(10))
		local v24 = v21.specialPlan[v23]
		if v24.store then
			p18.hunterAbsorbed = 0
			p18.hunterAbsorbUntil = p16.time + (v21.specialPlan[v23 + 1].at - v24.at)
		end
		if v24.mult then
			local v25 = p17.m
			if v24.counter then
				local v26 = p18.hunterAbsorbed or 0
				local v27 = p18.maxHp * 0.18
				local v28 = v26 / math.max(v27, 1)
				v25 = v25 * (math.clamp(v28, 0, 1) * 0.65 + 1)
			end
			if p16:Damage(p18, p19, v25, true) == nil then
				return true
			end
		end
		if v24.status then
			p16:SkillStatus(p19, v24.status, p18, v24.duration, v24.value, true)
		end
		if not v24.mult then
			p16:Event("skill_contact", p18, p19, 0, {
				["support"] = true,
				["visualKind"] = nil,
				["visualKind"] = v24.status
			})
		end
		return true
	end
}
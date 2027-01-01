-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.DialRules
local v_u_1 = {}
local v_u_2 = {
	{
		["period"] = 4.8,
		["green"] = 50,
		["gold"] = 95
	},
	{
		["period"] = 4.2,
		["green"] = 39,
		["gold"] = 78
	},
	{
		["period"] = 3.6,
		["green"] = 32,
		["gold"] = 67
	}
}
v_u_1.grace = 0.12
function v_u_1.prepare(p3, p4, p5) -- name: prepare
	-- upvalues: (copy) v_u_2
	local v6 = v_u_2[p3.tier]
	local v7 = p3.index - 1
	p3.period = v6.period - 0.4 * v7
	p3.green = v6.green - 4 * v7
	p3.gold = v6.gold - 6 * v7
	p3.target = p3.rng:NextInteger(105, 255)
	p3.startsAt = p4 + (p5 and 1.1 or 0.65)
	p3.endsAt = p3.startsAt + p3.cfg.window
end
function v_u_1.angle(p8, p9) -- name: angle
	local v10 = p9 - p8.startsAt
	return math.max(0, v10) * 360 / p8.period % 360
end
function v_u_1.zone(p11, p12) -- name: zone
	-- upvalues: (copy) v_u_1
	local v13 = (v_u_1.angle(p11, p12) - p11.target + 180) % 360 - 180
	local v14 = math.abs(v13)
	return v14 <= p11.green and "perfect" or (v14 <= p11.gold and "good" or "miss")
end
function v_u_1.received(p15, p16) -- name: received
	-- upvalues: (copy) v_u_1
	if p16 < p15.startsAt then
		return nil, "ready"
	end
	if p15.endsAt + v_u_1.grace <= p16 then
		return "late"
	end
	local v17 = v_u_1.zone
	local v18 = p15.startsAt
	local v19 = p16 - v_u_1.grace
	local v20 = v17(p15, (math.max(v18, v19)))
	local v21 = v_u_1.zone
	local v22 = p15.endsAt
	local v23 = v21(p15, (math.min(p16, v22)))
	return (v20 == "perfect" or v23 == "perfect") and "perfect" or ((v20 == "good" or v23 == "good") and "good" or "miss")
end
return table.freeze(v_u_1)
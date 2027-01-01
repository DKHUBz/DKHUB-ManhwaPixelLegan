-- Path : ReplicatedStorage.ManhwaPixel.GemCredit
local v_u_1 = require(script.Parent.BlueGemReward)
local v2 = {}
local function v_u_5(p3, p4) -- name: owns
	return (p3.giftPasses or {})[p4] == true and true or (p3.entitlements or {})[p4] == true
end
local function v_u_12(p6, p7, p8) -- name: defer
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v9 = p6.entitlements
	if v9 then
		if v9.gemChecking == true and v9.blue2 == nil then
			v9 = not v_u_5(p6, "blue2")
		else
			v9 = false
		end
	end
	local v10 = p8 > 0 and p6.entitlements
	if v10 then
		if v10.gemChecking == true and v10.vip == nil then
			v10 = not v_u_5(p6, "vip")
		else
			v10 = false
		end
	end
	if v9 or v10 then
		local v11 = p6.pendingGemBonus or {
			["blue"] = 0,
			["vip"] = 0,
			["both"] = 0
		}
		if v9 then
			v11.blue = v11.blue + p7
		end
		if v10 then
			v11.vip = v11.vip + v_u_1(p6, p8)
		end
		if v9 and v10 then
			v11.both = v11.both + p8
		end
		p6.pendingGemBonus = v11
	end
end
function v2.earn(p13, p14) -- name: earn
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	if p14 > 0 then
		local v15 = p13.entitlements
		if v15 then
			if v15.gemChecking == true and v15.blue2 == nil then
				v15 = not v_u_5(p13, "blue2")
			else
				v15 = false
			end
		end
		if v15 then
			local v16 = p13.entitlements
			if v16 then
				if v16.gemChecking == true and v16.blue2 == nil then
					v16 = not v_u_5(p13, "blue2")
				else
					v16 = false
				end
			end
			if v16 then
				local v17 = p13.pendingGemBonus or {
					["blue"] = 0,
					["vip"] = 0,
					["both"] = 0
				}
				if v16 then
					v17.blue = v17.blue + p14
				end
				p13.pendingGemBonus = v17
			end
		end
	end
	return v_u_1(p13, p14)
end
function v2.resolve(p18) -- name: resolve
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v19 = p18.entitlements
	if not v19 then
		return 0
	end
	local v20 = v_u_5(p18, "blue2")
	local v21 = v_u_5(p18, "vip")
	local v22 = not v20
	if v22 then
		v22 = v19.blue2 == nil
	end
	local v23 = not v21
	if v23 then
		v23 = v19.vip == nil
	end
	v19.gemChecking = v22 or (v23 or nil)
	if not v22 then
		for _, v24 in pairs(p18.guildExpeditions or {}) do
			if not v24.gemWaiting then
				continue
			end
			v24.reward.gems = v_u_1(p18, v24.reward.gems)
			v24.gemWaiting = nil
		end
	end
	local v25 = p18.pendingGemBonus
	if not v25 then
		return 0
	end
	local v26 = 0
	if not v22 then
		if v20 then
			v26 = v26 + v25.blue
			v25.vip = v25.vip + v25.both
		end
		v25.blue = 0
		v25.both = 0
	end
	if not v23 then
		if v21 then
			v26 = v26 + v25.vip
			v25.blue = v25.blue + v25.both
		end
		v25.vip = 0
		v25.both = 0
	end
	if v25.blue + v25.vip + v25.both == 0 then
		p18.pendingGemBonus = nil
	end
	p18.gems = p18.gems + v26
	return v26
end
function v2.combat(p27, p28, p29, p30, p31, p32, p33) -- name: combat
	-- upvalues: (copy) v_u_5, (copy) v_u_12, (copy) v_u_1
	local v34 = v_u_5(p27, "vip") and 1.25 or 1
	local v35 = p28 * p29 * v34
	local v36 = p32(math.floor(v35), p30)
	local v37 = v36 * p31 / 100
	local v38 = v36 + math.floor(v37)
	if p33 and (p28 > 0 and (p27.entitlements and p27.entitlements.gemChecking)) then
		local v39 = v_u_12
		local v40 = p27.entitlements
		if v40 then
			if v40.gemChecking == true and v40.vip == nil then
				v40 = not v_u_5(p27, "vip")
			else
				v40 = false
			end
		end
		local v41
		if v40 then
			local v42 = p28 * p29 * 1.25
			local v43 = p32(math.floor(v42), p30)
			local v44 = v43 * p31 / 100
			v41 = v43 + math.floor(v44) - v38 or 0
		else
			v41 = 0
		end
		v39(p27, v38, v41)
	end
	return v_u_1(p27, v38)
end
function v2.pending(p45, p46) -- name: pending
	-- upvalues: (copy) v_u_5
	local v47 = p45.entitlements
	if v47 then
		if v47.gemChecking == true and v47[p46] == nil then
			v47 = not v_u_5(p45, p46)
		else
			v47 = false
		end
	end
	return v47 == true
end
return v2
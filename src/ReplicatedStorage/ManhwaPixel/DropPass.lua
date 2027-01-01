-- Path : ReplicatedStorage.ManhwaPixel.DropPass
local v_u_1 = {}
local function v_u_4(p2, p3) -- name: owns
	return (p2.giftPasses or {})[p3] == true and true or (p2.entitlements or {})[p3] == true
end
function v_u_1.IsKey(p5) -- name: IsKey
	return p5 == "drops" and true or p5 == "drops3"
end
function v_u_1.Tier(p6) -- name: Tier
	-- upvalues: (copy) v_u_4
	return v_u_4(p6, "drops3") and 3 or (v_u_4(p6, "drops") and (p6.dropUpgrade == true and 3 or 2) or 1)
end
function v_u_1.Multiplier(p7) -- name: Multiplier
	-- upvalues: (copy) v_u_1
	return (p7.entitlements or {}).dropBlocked == true and 1 or v_u_1.Tier(p7)
end
function v_u_1.Unknown(p8, p9) -- name: Unknown
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	if v_u_1.Tier(p8) == 3 then
		return false
	end
	local v10 = not v_u_4(p8, "drops3")
	if v10 then
		local v11 = (p8.entitlements or {}).drops3
		v10 = type(v11) ~= "boolean"
	end
	local v12 = not v10 and ((p9 == "drops" or p8.dropUpgrade == true) and not v_u_4(p8, "drops"))
	if v12 then
		local v13 = (p8.entitlements or {}).drops
		v12 = type(v13) ~= "boolean"
	end
	return v12
end
function v_u_1.Offer(p14) -- name: Offer
	-- upvalues: (copy) v_u_1
	if v_u_1.Unknown(p14, "drops") then
		return "checking"
	end
	local v15 = v_u_1.Tier(p14)
	return v15 == 3 and "owned" or (v15 == 2 and "upgrade" or "full")
end
function v_u_1.Covered(p16, p17) -- name: Covered
	-- upvalues: (copy) v_u_1
	return v_u_1.Tier(p16) >= (p17 == "drops3" and 3 or 2)
end
function v_u_1.CanUpgrade(p18, p19) -- name: CanUpgrade
	-- upvalues: (copy) v_u_1
	if p19 == true then
		local v20 = v_u_1.Offer(p18)
		if v20 == "checking" then
			return false, "CHECKING YOUR PASSES / TRY AGAIN SHORTLY"
		elseif v20 == "owned" then
			return false, "3x DROPS ALREADY ACTIVE"
		elseif v20 == "upgrade" then
			return true
		else
			return false, "2x DROPS REQUIRED TO UPGRADE"
		end
	else
		return false, "THIS PASS IS UNAVAILABLE FOR THIS ACCOUNT"
	end
end
return table.freeze(v_u_1)
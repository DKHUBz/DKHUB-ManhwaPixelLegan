-- Path : ReplicatedStorage.ManhwaPixel.LuckySummon
local v_u_1 = require(script.Parent.CommerceCatalog).lucky
local v_u_45 = {
	["seconds"] = v_u_1.hours * 3600,
	["receiptHours"] = function(p2) -- name: receiptHours
		-- upvalues: (copy) v_u_1
		local v3 = p2.CurrencySpent
		local v4 = tonumber(v3)
		return v4 and (v4 > 189 and v4 <= 259) and 12 or v_u_1.hours
	end,
	["voucherHours"] = function(p5) -- name: voucherHours
		-- upvalues: (copy) v_u_1
		if p5 then
			return (p5.luckyHours == nil or p5.luckyHours == 12) and 12 or v_u_1.hours
		else
			return v_u_1.hours
		end
	end,
	["remaining"] = function(p6, p7) -- name: remaining
		local v8 = 0
		if p6 then
			p6 = p6.luckyUntil
		end
		local v9 = ((type(p6) ~= "number" or (p6 ~= p6 or (p6 < 0 or p6 >= (1 / 0)))) and 0 or math.floor(p6)) - math.floor(p7)
		return math.max(v8, v9)
	end,
	["active"] = function(p10, p11) -- name: active
		-- upvalues: (copy) v_u_45
		local v12
		if v_u_45.remaining(p10, p11) > 0 then
			local v13 = p10.entitlements
			if v13 then
				v13 = p10.entitlements.dropBlocked == true
			end
			v12 = not v13
		else
			v12 = false
		end
		return v12
	end,
	["waiting"] = "CHECKING LUCKY / NO GEMS SPENT",
	["checking"] = function(p14, p15) -- name: checking
		-- upvalues: (copy) v_u_45
		local v16
		if p14 then
			v16 = p14.entitlements
		else
			v16 = p14
		end
		local v17
		if v16 == nil or v16.dropChecking ~= true then
			v17 = false
		else
			v17 = v_u_45.remaining(p14, p15) > 0
		end
		return v17
	end,
	["extend"] = function(p18, p19, p20) -- name: extend
		-- upvalues: (copy) v_u_45
		local v21 = p20 == 12 and 43200 or v_u_45.seconds
		if p18 then
			p18 = p18.luckyUntil
		end
		local v22 = (type(p18) ~= "number" or (p18 ~= p18 or (p18 < 0 or p18 >= (1 / 0)))) and 0 or math.floor(p18)
		local v23 = math.floor(p19)
		return math.max(v22, v23) + v21
	end,
	["format"] = function(p24) -- name: format
		local v25 = math.floor(p24)
		local v26 = math.max(0, v25)
		local v27 = string.format
		local v28 = v26 / 3600
		local v29 = math.floor(v28) % 24
		local v30 = v26 / 60
		local v31 = v27("%02d:%02d:%02d", v29, math.floor(v30) % 60, v26 % 60)
		if v26 >= 86400 then
			local v32 = v26 / 86400
			v31 = math.floor(v32) .. "d " .. v31 or v31
		end
		return v31
	end,
	["boost"] = function(p33) -- name: boost
		if p33.luckyBoost then
			return p33
		end
		local v34 = table.clone(p33)
		local v35 = (100 - p33.secret - p33.divine) / 100
		v34.secret = p33.secret * 2
		v34.divine = p33.divine * 2
		local v36 = v35 * 100 / (100 - v34.secret - v34.divine)
		local v37 = p33.weights[2] * v36
		local v38 = p33.weights[3] * v36
		local v39 = p33.weights[4] * 2 * v36
		local v40 = 100 - v37 - v38 - v39
		local v41 = v40 >= 0
		assert(v41, "Not enough Rare probability for Lucky")
		v34.weights = {
			v40,
			v37,
			v38,
			v39
		}
		v34.luckyBoost = true
		return v34
	end,
	["effective"] = function(p42, p43, p44) -- name: effective
		-- upvalues: (copy) v_u_45
		if v_u_45.active(p43, p44) then
			p42 = v_u_45.boost(p42) or p42
		end
		return p42
	end
}
return table.freeze(v_u_45)
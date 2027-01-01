-- Path : ReplicatedStorage.ManhwaPixel.NiflheimRates
local v_u_1 = require(script.Parent.ReleaseClock)
local v_u_23 = {
	["pair"] = table.freeze({ "hanislat", "yurnet" }),
	["window"] = function() -- name: window
		-- upvalues: (copy) v_u_1
		local v2 = v_u_1.get()
		if v2 then
			return v2, v2 + v_u_1.limitedSeconds
		else
			return nil, 0
		end
	end,
	["tier"] = function(p3, p4, p5, p6, p7, p8, p9) -- name: tier
		local v10 = p6 / 50
		local v11 = 100 - p6 - v10
		local v12 = 100 / v11
		local v13 = (v11 - p7 - p8 - p9) * v12
		local v14 = p7 * v12
		local v15 = p8 * v12
		return {
			["name"] = p3,
			["cost"] = p4,
			["pity"] = p5,
			["secret"] = p6,
			["divine"] = v10,
			["weights"] = {
				v13,
				v14,
				v15,
				100 - v13 - v14 - v15
			}
		}
	end,
	["paid"] = function() -- name: paid
		-- upvalues: (copy) v_u_23
		local v16 = v_u_23.tier("MOON", 800, 100, 0.18, 34.979, 19.988, 0.9994)
		v16.count = 10
		return v16
	end,
	["rank"] = function(p17, p18, p19, p20) -- name: rank
		if p19 < p17.divine then
			return 6
		end
		if p19 < p17.divine + p17.secret then
			return 5
		end
		if p18 >= 5000 then
			return 4
		end
		if p20 < p17.weights[1] then
			return 1
		end
		local v21 = p20 - p17.weights[1]
		if v21 < p17.weights[2] then
			return 2
		end
		local v22 = v21 - p17.weights[2]
		if v22 < p17.weights[3] then
			return 3
		end
		local _ = v22 - p17.weights[3]
		return 4
	end
}
return table.freeze(v_u_23)
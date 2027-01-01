-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Rewards
local v_u_1 = {
	["practice"] = { 0, 0, 0 },
	["night"] = { 10, 20, 20 },
	["midnight"] = { 40, 70, 70 },
	["perfect"] = { 60, 100, 100 }
}
local v_u_2 = {
	["ids"] = table.freeze({
		"ore",
		"scroll_m",
		"scroll_l",
		"crest",
		"elementkey"
	}),
	["practice"] = {
		["weights"] = {
			5000,
			4000,
			0,
			1000,
			0
		},
		["counts"] = {
			20,
			1,
			1,
			1,
			1
		}
	},
	["night"] = {
		["weights"] = {
			3500,
			4000,
			1000,
			1400,
			100
		},
		["counts"] = {
			40,
			1,
			1,
			2,
			1
		}
	},
	["midnight"] = {
		["weights"] = {
			2500,
			3500,
			2000,
			1800,
			200
		},
		["counts"] = {
			60,
			1,
			1,
			3,
			1
		}
	},
	["perfect"] = {
		["weights"] = {
			1500,
			3500,
			2500,
			2200,
			300
		},
		["counts"] = {
			80,
			1,
			1,
			4,
			1
		}
	}
}
local v_u_3 = {}
local function v_u_13(p4) -- name: checked
	-- upvalues: (copy) v_u_1
	local v5 = {}
	for v6, _ in pairs(v_u_1) do
		local v7 = p4[v6]
		local v8
		if type(v7) == "table" then
			v8 = #v7 == 3
		else
			v8 = false
		end
		assert(v8, "invalid rate row")
		local v9 = {}
		for v10 = 1, 3 do
			local v11 = v7[v10]
			local v12
			if type(v11) == "number" and (v11 >= 0 and v11 < 9007199254740992) then
				v12 = v11 % 1 == 0
			else
				v12 = false
			end
			if v12 then
				if v11 <= 10000 then
					v12 = v6 ~= "practice" and true or v11 == 0
				else
					v12 = false
				end
			end
			assert(v12, "invalid basis points")
			v9[v10] = v11
		end
		v5[v6] = table.freeze(v9)
	end
	return table.freeze(v5)
end
for _, v14 in ipairs({
	"practice",
	"night",
	"midnight",
	"perfect"
}) do
	local v15 = v_u_2[v14]
	local v16 = 0
	local v17
	if #v15.weights == #v_u_2.ids then
		v17 = #v15.counts == #v_u_2.ids
	else
		v17 = false
	end
	assert(v17)
	for v18, v19 in ipairs(v15.weights) do
		local v20
		if type(v19) == "number" and (v19 >= 0 and v19 < 9007199254740992) then
			v20 = v19 % 1 == 0
		else
			v20 = false
		end
		if v20 then
			local v21 = v15.counts[v18]
			if type(v21) == "number" and (v21 >= 0 and v21 < 9007199254740992) then
				v20 = v21 % 1 == 0
			else
				v20 = false
			end
			if v20 then
				v20 = v15.counts[v18] > 0
			end
		end
		assert(v20)
		v16 = v16 + v19
	end
	local v22 = v16 == 10000
	assert(v22, "invalid bonus weights")
	table.freeze(v15.weights)
	table.freeze(v15.counts)
	table.freeze(v15)
end
v_u_3.bonus = table.freeze(v_u_2)
function v_u_3.pickBonus(p23, p24) -- name: pickBonus
	-- upvalues: (copy) v_u_2
	local v25 = v_u_2[p23]
	if not (v25 and v25.weights) then
		return nil
	end
	local v26 = p24:NextInteger(1, 10000)
	local v27
	if type(v26) == "number" and (v26 >= 0 and v26 < 9007199254740992) then
		v27 = v26 % 1 == 0
	else
		v27 = false
	end
	if v27 then
		if v26 >= 1 then
			v27 = v26 <= 10000
		else
			v27 = false
		end
	end
	assert(v27, "invalid bonus draw")
	for v28, v29 in ipairs(v25.weights) do
		if v26 <= v29 then
			return {
				["def"] = nil,
				["quantity"] = nil,
				["bonus"] = true,
				["where"] = "materials",
				["def"] = v_u_2.ids[v28],
				["quantity"] = v25.counts[v28]
			}
		end
		v26 = v26 - v29
	end
end
function v_u_3.rateSheet(p30) -- name: rateSheet
	-- upvalues: (copy) v_u_13, (copy) v_u_1
	return v_u_13(p30 or v_u_1)
end
function v_u_3.new(p_u_31, p32) -- name: new
	-- upvalues: (copy) v_u_3
	local v33
	if type(p_u_31) == "number" and (p_u_31 >= 0 and p_u_31 < 9007199254740992) then
		v33 = p_u_31 % 1 == 0
	else
		v33 = false
	end
	if v33 then
		if p_u_31 > 0 then
			v33 = p_u_31 < 100000000000
		else
			v33 = false
		end
	end
	assert(v33, "missing global event start")
	local v_u_34 = v_u_3.rateSheet(p32)
	local v_u_35 = p_u_31 + 864000
	local v_u_65 = {
		["opens"] = p_u_31,
		["closes"] = v_u_35,
		["rates"] = v_u_34,
		["active"] = function(p36) -- name: active
			-- upvalues: (copy) p_u_31, (copy) v_u_35
			local v37
			if type(p36) == "number" and (p36 >= 0 and p36 < 9007199254740992) then
				v37 = p36 % 1 == 0
			else
				v37 = false
			end
			if v37 then
				if p_u_31 <= p36 then
					v37 = p36 < v_u_35
				else
					v37 = false
				end
			end
			return v37
		end,
		["tradable"] = function(p38) -- name: tradable
			-- upvalues: (copy) v_u_35
			local v39
			if type(p38) == "number" and (p38 >= 0 and p38 < 9007199254740992) then
				v39 = p38 % 1 == 0
			else
				v39 = false
			end
			if v39 then
				v39 = v_u_35 <= p38
			end
			return v39
		end,
		["rateKey"] = function(p40, p41) -- name: rateKey
			local v42
			if type(p41) == "number" and (p41 >= 0 and p41 < 9007199254740992) then
				v42 = p41 % 1 == 0
			else
				v42 = false
			end
			if v42 then
				return p40 == 1 and "practice" or (p40 == 2 and p41 <= 2 and "night" or (p40 == 3 and p41 <= 1 and (p41 == 0 and "perfect" or "midnight") or nil))
			else
				return nil
			end
		end,
		["roll"] = function(p43, p44, p45, p46, p47, p48, p49, p50) -- name: roll
			-- upvalues: (copy) v_u_65, (copy) v_u_34
			if not v_u_65.active(p43) then
				return nil, "closed"
			end
			local v51
			if type(p44) == "number" and (p44 >= 0 and p44 < 9007199254740992) then
				v51 = p44 % 1 == 0
			else
				v51 = false
			end
			if v51 then
				local v52
				if type(p45) == "number" and (p45 >= 0 and p45 < 9007199254740992) then
					v52 = p45 % 1 == 0
				else
					v52 = false
				end
				if v52 and p45 == p44 + 1 then
					local v53
					if type(p46) == "number" and (p46 >= 0 and p46 < 9007199254740992) then
						v53 = p46 % 1 == 0
					else
						v53 = false
					end
					if v53 and (p46 >= 1 and (p46 <= 3 and type(p47) == "boolean")) then
						local v54
						if type(p48) == "number" and (p48 >= 0 and p48 < 9007199254740992) then
							v54 = p48 % 1 == 0
						else
							v54 = false
						end
						if v54 and p48 <= 3 then
							local v55
							if type(p49) == "number" and (p49 >= 0 and p49 < 9007199254740992) then
								v55 = p49 % 1 == 0
							else
								v55 = false
							end
							if v55 then
								local v56 = v_u_65.rateKey(p46, p49)
								if p47 and (not v56 or p48 ~= 3) then
									return nil, "invalid victory"
								end
								local v57 = {
									["run"] = p45,
									["tier"] = p46,
									["won"] = p47
								}
								local v58
								if p47 then
									v58 = p49 == 0
								else
									v58 = p47
								end
								v57.perfect = v58
								v57.row = p47 and v56 and v56 or "loss"
								v57.items = {}
								if p47 and p46 ~= 1 then
									local v59 = v_u_34[v56]
									for v60, v61 in ipairs({ "hero", "weapon", "relic" }) do
										local v62 = p50:NextInteger(1, 10000)
										local v63
										if type(v62) == "number" and (v62 >= 0 and v62 < 9007199254740992) then
											v63 = v62 % 1 == 0
										else
											v63 = false
										end
										if v63 then
											if v62 >= 1 then
												v63 = v62 <= 10000
											else
												v63 = false
											end
										end
										assert(v63, "invalid server draw")
										if v62 > v59[v60] then
											continue
										end
										local v64 = v57.items
										table.insert(v64, v61)
									end
								end
								return v57
							end
						end
					end
					return nil, "invalid result"
				end
			end
			return nil, "stale result"
		end
	}
	return table.freeze(v_u_65)
end
function v_u_3.scheduled(p66) -- name: scheduled
	-- upvalues: (copy) v_u_3
	local v67 = not p66.openAt and p66.resolve
	if v67 then
		v67 = p66.resolve()
	end
	if v67 then
		return v_u_3.new(v67, p66.rates)
	else
		return nil
	end
end
return table.freeze(v_u_3)
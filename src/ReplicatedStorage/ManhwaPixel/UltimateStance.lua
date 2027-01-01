-- Path : ReplicatedStorage.ManhwaPixel.UltimateStance
local v1 = {}
local v_u_2 = {
	["dagger"] = {
		16,
		5,
		20,
		-4
	},
	["staff"] = {
		14,
		7,
		19,
		-15
	},
	["sword"] = {
		13,
		4,
		17,
		-3
	},
	["fist"] = {
		17,
		5,
		22,
		-4
	},
	["claw"] = {
		17,
		6,
		17,
		-12
	},
	["spear"] = {
		11,
		4,
		17,
		-2
	},
	["ward"] = {
		8,
		4,
		5,
		1
	},
	["spell"] = {
		6,
		-4,
		9,
		-5
	},
	["pages"] = {
		7,
		0,
		5,
		-4
	},
	["ground"] = {
		11,
		-5,
		10,
		5
	},
	["threads"] = {
		6,
		-3,
		8,
		-3
	}
}
local v_u_3 = {
	["gun"] = "fist",
	["goo"] = "sword",
	["endorsi"] = "fist",
	["irene"] = "spell",
	["jooheon"] = "threads",
	["chloe"] = "ward",
	["seolhwa"] = "spell",
	["johan"] = "fist",
	["vasco"] = "ground",
	["zack"] = "ward",
	["jaeha"] = "threads",
	["enryu"] = "spell",
	["evan"] = "ward",
	["seolah"] = "dagger",
	["ran"] = "staff",
	["julian"] = "fist",
	["desir"] = "ward",
	["minbyung"] = "staff",
	["romantica"] = "threads",
	["hwaryun"] = "spell",
	["akari"] = "ward",
	["shadow"] = "dagger",
	["sage"] = "staff",
	["reader"] = "pages",
	["squire"] = "ward",
	["healer"] = "spell",
	["blade"] = "sword",
	["strategist"] = "threads",
	["waveborn"] = "spell",
	["regressor"] = "sword",
	["beast"] = "claw",
	["artisan"] = "sword",
	["heiress"] = "spell",
	["bulwark"] = "spear",
	["bloodwing"] = "fist",
	["arbiter"] = "ground",
	["chung"] = "sword",
	["cheon"] = "sword",
	["gongja"] = "sword",
	["lloyd"] = "ground",
	["hansoo"] = "sword",
	["sooyoung"] = "spell",
	["sangah"] = "threads",
	["thomas"] = "ground",
	["gunhee"] = "fist",
	["jongin"] = "spell",
	["dongsoo"] = "fist",
	["yuri"] = "spear",
	["urek"] = "fist",
	["white"] = "sword",
	["karaka"] = "threads"
}
local v_u_4 = {
	{},
	{}
}
local v5 = v_u_4[1]
table.insert(v5, 1)
table.insert(v5, 1.09)
table.insert(v5, 1.18)
table.insert(v5, 1.27)
table.insert(v5, 1.3599999999999999)
table.insert(v5, 1.45)
table.insert(v5, 1.54)
table.insert(v5, 1.63)
table.insert(v5, 1.72)
table.insert(v5, 1.81)
table.insert(v5, 2.15)
local v6 = v_u_4[2]
table.insert(v6, 1.2)
table.insert(v6, 1.29)
table.insert(v6, 1.38)
table.insert(v6, 1.47)
table.insert(v6, 1.56)
table.insert(v6, 1.65)
table.insert(v6, 1.74)
table.insert(v6, 1.83)
table.insert(v6, 1.92)
table.insert(v6, 2.01)
table.insert(v6, 2.0999999999999996)
table.insert(v6, 2.19)
table.insert(v6, 2.2800000000000002)
table.insert(v6, 2.37)
table.insert(v6, 2.75)
local v_u_7 = {
	{ 0.36, 0.82, 0.92 },
	{ 0.36, 0.82, 1.12 }
}
local v_u_8 = {
	["thomas"] = true,
	["gunhee"] = true,
	["dongsoo"] = true,
	["urek"] = true,
	["karaka"] = true
}
local v_u_9 = {
	{},
	{}
}
function v1.Profile(p10, p11, p12) -- name: Profile
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_4, (copy) v_u_7, (copy) v_u_8, (copy) v_u_2
	if v_u_3[p10] and p12 then
		local v13 = p11 and 2 or 1
		local v14 = v_u_9[v13][p10]
		if v14 then
			return v14
		end
		local v15 = p12.specialContacts
		local v16 = p10 == "regressor" and not p11 and { 0.43, 0.65 } or v15
		local v17 = p12.specialDuration
		if p10 == "shadow" then
			v16 = v_u_4[v13]
			v17 = p11 and 3.4 or 2.8
		elseif p10 == "sage" then
			v16 = v_u_7[v13]
			v17 = p11 and 2.4 or 1.9
		end
		local v18 = v16[(p11 and v_u_8[p10] or p10 == "karaka") and 2 or 1]
		local v19 = v16[#v16]
		local v20 = {
			["key"] = p10,
			["awake"] = p11,
			["contacts"] = v16,
			["first"] = v18,
			["last"] = v19
		}
		local v21 = v18 * 0.36
		v20.release = v18 - math.min(0.23, v21)
		v20.duration = v17 or v19 + 0.45
		v20.motion = v_u_2[v_u_3[p10]]
		v_u_9[v13][p10] = v20
		return v20
	end
end
function v1.Pose(p22, p23, p24) -- name: Pose
	local v25 = math.max(0, p23)
	local v26 = p24 == 2 and -1 or 1
	local v27 = p22.motion
	local v28 = p22.awake and 1.22 or 1
	local v29 = p22.release
	local v30 = v25 / math.max(0.01, v29)
	local v31 = math.clamp(v30, 0, 1)
	local v32 = v31 * v31 * (3 - 2 * v31)
	local v33 = v25 - p22.release
	local v34 = p22.first - p22.release
	local v35 = v33 / math.max(0.01, v34)
	local v36 = math.clamp(v35, 0, 1)
	local v37 = v36 * v36 * (3 - 2 * v36)
	local v38 = v25 - p22.last
	local v39 = p22.duration - p22.last
	local v40 = v38 / math.max(0.01, v39)
	local v41 = math.clamp(v40, 0, 1)
	local v42 = v41 * v41 * (3 - 2 * v41)
	local v43 = 0
	local v44 = nil
	for _, v45 in ipairs(p22.contacts) do
		if v25 < v45 then
			v44 = v45
			break
		end
		v43 = v45
	end
	local v46
	if v43 > 0 then
		local v47 = (v25 - v43) / 0.18
		local v48 = math.clamp(v47, 0, 1)
		v46 = 1 - v48 * v48 * (3 - 2 * v48) or 0
	else
		v46 = 0
	end
	local v49 = v32 * (1 - v37)
	local v50 = v37 * (1 - v42)
	return v28 * v26 * (-v27[1] * v49 + v27[3] * v50 * (0.43 + 0.57 * v46)), v28 * (v27[2] * v49 + v27[4] * v50 * (0.34 + 0.66 * v46)), v25 < p22.release * 0.48 and 0 or ((v25 < p22.release or v44 and (v43 > 0 and (v44 - v25 < 0.11 and v25 - v43 > 0.08))) and 1 or (v25 <= p22.last + 0.13 and 2 or 3)), v50
end
return v1
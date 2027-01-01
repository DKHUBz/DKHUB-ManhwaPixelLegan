-- Path : ReplicatedStorage.ManhwaPixel.PetSkins
local v_u_1 = {
	["Tiers"] = {
		{
			["name"] = "RARE",
			["chance"] = 50,
			["bonus"] = 0.02,
			["ore"] = 20
		},
		{
			["name"] = "EPIC",
			["chance"] = 30,
			["bonus"] = 0.04,
			["ore"] = 40
		},
		{
			["name"] = "LEGENDARY",
			["chance"] = 15,
			["bonus"] = 0.06,
			["ore"] = 75
		},
		{
			["name"] = "MYTHIC",
			["chance"] = 5,
			["bonus"] = 0.08,
			["ore"] = 150
		}
	},
	["BySpecies"] = {},
	["ById"] = {}
}
for v2, v3 in pairs({
	["wisp"] = {
		{
			"INK RUNNER",
			"9bbbd6",
			"58c8db",
			"e2f9ff"
		},
		{
			"STAR SCRIBE",
			"c8a4ed",
			"aa6aeb",
			"fff0af"
		},
		{
			"GILDED CHAPTER",
			"d7b1a4",
			"e9902c",
			"fff69d"
		},
		{
			"FINAL SCENARIO",
			"ffb4ca",
			"cd4f88",
			"fff2db"
		}
	},
	["drake"] = {
		{
			"COPPER APPRENTICE",
			"e6ba99",
			"c87345",
			"ffe4a2"
		},
		{
			"BLUE STEEL",
			"92bfe8",
			"517ac8",
			"bcf3ff"
		},
		{
			"SUNFIRE SMITH",
			"f8b77f",
			"dd5e21",
			"fff59e"
		},
		{
			"STAR ANVIL",
			"c5a0f0",
			"9d60d1",
			"e8fdff"
		}
	},
	["fox"] = {
		{
			"SIGNAL SCOUT",
			"a7c5ed",
			"71a4dc",
			"ddffff"
		},
		{
			"NIGHT NAVIGATOR",
			"b0b3eb",
			"6964cc",
			"a6e4ff"
		},
		{
			"GOLD LIGHTHOUSE",
			"f2cc9a",
			"df9a35",
			"fff7a1"
		},
		{
			"POLAR BEACON",
			"8debd9",
			"45bdb8",
			"edffff"
		}
	},
	["phoenix"] = {
		{
			"CLOUD PILGRIM",
			"ded6b1",
			"94b4b5",
			"fff6cf"
		},
		{
			"JADE WIND",
			"9edcba",
			"4aa87c",
			"cbffd9"
		},
		{
			"HEAVENLY MANTLE",
			"f6c68f",
			"e48a3e",
			"fff0a2"
		},
		{
			"NIMBUS REGENT",
			"e6b8e2",
			"c75b87",
			"fff798"
		}
	}
}) do
	local v4 = {}
	v_u_1.BySpecies[v2] = v4
	for v5, v6 in ipairs(v3) do
		local v7 = v2 .. "_" .. v5
		local v8 = {
			["id"] = v7,
			["species"] = v2,
			["tier"] = v5,
			["name"] = v6[1],
			["tint"] = v6[2],
			["cloth"] = v6[3],
			["trim"] = v6[4]
		}
		v4[v5] = v8
		v_u_1.ById[v7] = v8
	end
end
function v_u_1.Init(p9) -- name: Init
	local v10 = p9.petSkins
	local v11 = type(v10) == "table" and (p9.petSkins or {}) or {}
	for _, v12 in { "owned", "equipped", "hidden" } do
		local v13 = v11[v12]
		if type(v13) == "table" then
			continue
		end
		v11[v12] = {}
	end
	local v14 = v11.tokens
	local v15 = tonumber(v14) or 0
	local v16 = math.floor(v15)
	v11.tokens = math.max(0, v16)
	local v17 = v11.paidTokens
	local v18 = tonumber(v17) or 0
	local v19 = math.floor(v18)
	local v20 = v11.tokens
	v11.paidTokens = math.clamp(v19, 0, v20)
	p9.petSkins = v11
	return v11
end
function v_u_1.Equipped(p21, p22) -- name: Equipped
	-- upvalues: (copy) v_u_1
	local v23 = p21.petSkins
	if not (p22 and (v23 and (v23.equipped and v23.owned))) then
		return nil
	end
	local v24 = v_u_1.ById[v23.equipped[p22]]
	if not v24 or (v24.species ~= p22 or not v23.owned[v24.id]) then
		return nil
	end
	local v25 = v23.hidden
	if v25 then
		v25 = v23.hidden[p22] == true
	end
	return v24, v25
end
v_u_1.FreeChance = 0.00001
function v_u_1.EarnWave(p26, p27) -- name: EarnWave
	-- upvalues: (copy) v_u_1
	if p27:NextNumber() >= v_u_1.FreeChance then
		return false
	end
	local v28 = v_u_1.Init(p26)
	v28.tokens = v28.tokens + 1
	return true
end
function v_u_1.PaidCost(p29, p30) -- name: PaidCost
	local v31 = p30 - (p29.tokens - (p29.paidTokens or 0))
	return math.max(0, v31)
end
function v_u_1.Open(p32, p33, p34) -- name: Open
	-- upvalues: (copy) v_u_1
	local v35 = v_u_1.BySpecies[p33.species]
	if not v35 then
		error("SELECT A PET CAPSULE", 0)
	end
	local v36 = p33.count
	if v36 ~= 1 and v36 ~= 10 then
		error("OPEN ONE OR TEN CAPSULES", 0)
	end
	local v37 = v_u_1.Init(p32)
	if v36 > v37.tokens then
		error("NOT ENOUGH CAPSULE TOKENS", 0)
	end
	local v38 = v_u_1.PaidCost(v37, v36)
	if v38 > 0 then
		if p33.paidAllowed ~= true then
			error("PAID CAPSULES UNAVAILABLE FOR THIS ACCOUNT", 0)
		end
		if p33.confirmPaid ~= v38 then
			error("CHECK THE TOKEN COST AGAIN", 0)
		end
	end
	v37.tokens = v37.tokens - v36
	v37.paidTokens = v37.paidTokens - v38
	local v39 = 0
	local v40 = {}
	for _ = 1, v36 do
		local v41 = p34:NextNumber() * 100
		local v42 = 1
		while v42 < #v35 and v_u_1.Tiers[v42].chance <= v41 do
			v41 = v41 - v_u_1.Tiers[v42].chance
			v42 = v42 + 1
		end
		local v43 = v35[v42]
		local v44 = v37.owned[v43.id] == true
		v37.owned[v43.id] = true
		local v45 = v44 and v_u_1.Tiers[v42].ore or 0
		v39 = v39 + v45
		local v46 = {
			["id"] = v43.id,
			["duplicate"] = v44,
			["ore"] = v45
		}
		table.insert(v40, v46)
	end
	p32.ore = p32.ore + v39
	return {
		["skins"] = v40,
		["ore"] = v39,
		["paid"] = v38
	}
end
function v_u_1.Equip(p47, p48) -- name: Equip
	-- upvalues: (copy) v_u_1
	local v49 = v_u_1.Init(p47)
	if not v_u_1.BySpecies[p48.species] then
		error("SELECT A PET SPECIES", 0)
	end
	if p48.skin == "" then
		v49.equipped[p48.species] = nil
		v49.hidden[p48.species] = nil
		return {
			["message"] = "DEFAULT APPEARANCE EQUIPPED"
		}
	end
	local v50 = v_u_1.ById[p48.skin]
	local v51
	if v50 then
		if v50.species == p48.species then
			v51 = v49.owned[v50.id]
		else
			v51 = false
		end
	else
		v51 = v50
	end
	if not v51 then
		error("SELECT AN OWNED SKIN FOR THIS PET", 0)
	end
	v49.equipped[p48.species] = v50.id
	return {
		["message"] = v50.name .. " EQUIPPED"
	}
end
function v_u_1.Hide(p52, p53) -- name: Hide
	-- upvalues: (copy) v_u_1
	local v54 = v_u_1.Init(p52)
	local v55 = v_u_1.Equipped(p52, p53.species)
	if v55 then
		local v56 = p53.hidden
		v55 = type(v56) == "boolean"
	end
	if not v55 then
		error("EQUIP A SKIN FIRST", 0)
	end
	v54.hidden[p53.species] = p53.hidden or nil
	return {
		["message"] = p53.hidden and "BASE APPEARANCE / SKIN BOOST ACTIVE" or "SKIN APPEARANCE SHOWN"
	}
end
return v_u_1
-- Path : ReplicatedStorage.ManhwaPixel.WorldEvent
local v_u_1 = require(script.Parent.GemCredit).earn
local v_u_9 = {
	["MaxHealth"] = 5000000000,
	["Period"] = 21600,
	["Duration"] = 3600,
	["Shards"] = 8,
	["VorakhMax"] = 10000000000,
	["VorakhIndex"] = 147,
	["VorakhTiers"] = {
		1000000,
		10000000,
		50000000,
		200000000,
		500000000
	},
	["IsVorakh"] = function(p2) -- name: IsVorakh
		-- upvalues: (copy) v_u_9
		local v3
		if type(p2) == "number" then
			v3 = p2 % v_u_9.Period == v_u_9.Period / 2
		else
			v3 = false
		end
		return v3
	end,
	["Health"] = function(p4) -- name: Health
		-- upvalues: (copy) v_u_9
		return v_u_9.IsVorakh(p4) and v_u_9.VorakhMax or v_u_9.MaxHealth
	end,
	["Display"] = function(p5) -- name: Display
		-- upvalues: (copy) v_u_9
		local v6, v7, v8 = v_u_9.Clock(p5)
		if v7 then
			v8 = v6 or v8
		end
		return v8
	end,
	["Tiers"] = {
		500000,
		5000000,
		25000000,
		100000000,
		250000000
	}
}
local v10 = require(script.Parent.ModeGemReward)
v_u_9.Gems = {
	v10(5500, "world"),
	v10(6000, "world"),
	v10(6500, "world"),
	v10(7500, "world"),
	v10(9500, "world")
}
v_u_9.BagLoot = {
	{
		["id"] = "eel_lens",
		["weight"] = 2
	},
	{
		["id"] = "abyss_crown",
		["weight"] = 40
	},
	{
		["id"] = "abyss_locket",
		["weight"] = 19958
	}
}
v_u_9.VorakhLoot = {
	{
		["id"] = "vorakh_sword",
		["weight"] = 0.5
	},
	{
		["id"] = "vorakh_crown",
		["weight"] = 25
	},
	{
		["id"] = "vorakh_furnace",
		["weight"] = 25
	},
	{
		["id"] = "vorakh_gauntlet",
		["weight"] = 400
	}
}
v_u_9.VorakhPet = {
	["id"] = "eclipse_wyrm",
	["weight"] = 10
}
v_u_9.VorakhOre = 100
local v_u_11 = v_u_9.VorakhPet.weight
for _, v12 in ipairs(v_u_9.VorakhLoot) do
	v_u_11 = v_u_11 + v12.weight
end
v_u_9.VorakhOreOdds = (10000 - v_u_11) / 10000
local v13 = v_u_11 <= 10000
assert(v13)
function v_u_9.CacheRoll(p14) -- name: CacheRoll
	-- upvalues: (copy) v_u_9, (ref) v_u_11
	local v15 = 0
	for _, v16 in ipairs(v_u_9.VorakhLoot) do
		v15 = v15 + v16.weight
		if p14 >= v15 / 10000 then
			continue
		end
		return v16.id
	end
	return p14 >= v_u_11 / 10000 and "ore" or v_u_9.VorakhPet.id
end
local v_u_17 = 0
for _, v18 in ipairs(v_u_9.BagLoot) do
	v_u_17 = v_u_17 + v18.weight
end
function v_u_9.BagGear(p19) -- name: BagGear
	-- upvalues: (copy) v_u_9, (ref) v_u_17
	local v20 = 0
	for _, v21 in ipairs(v_u_9.BagLoot) do
		v20 = v20 + v21.weight
		if p19 >= v20 / v_u_17 then
			continue
		end
		return v21.id
	end
	return v_u_9.BagLoot[#v_u_9.BagLoot].id
end
function v_u_9.BagOdds(p22) -- name: BagOdds
	-- upvalues: (copy) v_u_9, (ref) v_u_17
	if p22 == v_u_9.VorakhPet.id then
		return v_u_9.VorakhPet.weight / 10000
	end
	for _, v23 in ipairs(v_u_9.VorakhLoot) do
		if v23.id ~= p22 then
			continue
		end
		return v23.weight / 10000
	end
	for _, v24 in ipairs(v_u_9.BagLoot) do
		if v24.id ~= p22 then
			continue
		end
		return v24.weight / v_u_17
	end
	return 0
end
local v_u_25 = {
	{
		["threshold"] = 1,
		["attack"] = 900,
		["interval"] = 2.6,
		["dr"] = 0.16,
		["hitBase"] = 0.042
	},
	{
		["threshold"] = 0.5,
		["attack"] = 1500,
		["interval"] = 2.35,
		["dr"] = 0.24,
		["hitBase"] = 0.054
	},
	{
		["threshold"] = 0.2,
		["attack"] = 2200,
		["interval"] = 2.15,
		["dr"] = 0.32,
		["hitBase"] = 0.066
	}
}
local v_u_26 = {
	{
		["threshold"] = 1,
		["attack"] = 1750,
		["interval"] = 2.5,
		["dr"] = 0.19,
		["hitBase"] = 0.048
	},
	{
		["threshold"] = 0.5,
		["attack"] = 2500,
		["interval"] = 2.3,
		["dr"] = 0.27,
		["hitBase"] = 0.061
	},
	{
		["threshold"] = 0.2,
		["attack"] = 3500,
		["interval"] = 2.1,
		["dr"] = 0.35,
		["hitBase"] = 0.074
	}
}
function v_u_9.Phase(p27, p28) -- name: Phase
	-- upvalues: (copy) v_u_9, (copy) v_u_26, (copy) v_u_25
	local v29 = v_u_9.IsVorakh(p28) and v_u_26 or v_u_25
	for v30 = #v29, 2, -1 do
		if p27 > v_u_9.Health(p28) * v29[v30].threshold then
			continue
		end
		return v30, v29[v30]
	end
	return 1, v29[1]
end
function v_u_9.UpdateBoss(p31) -- name: UpdateBoss
	-- upvalues: (copy) v_u_9
	local v32, v33 = v_u_9.Phase(p31.hp, p31.worldStart)
	if p31.worldStage ~= v32 then
		p31.worldStage = v32
		p31.atk = v33.attack
		p31.dr = v33.dr
		p31.interval = v33.interval
		p31.worldHitCap = v33.hitBase
	end
end
function v_u_9.Clock(p34) -- name: Clock
	-- upvalues: (copy) v_u_9
	local v35 = v_u_9.Period / 2
	local v36 = p34 - p34 % v35
	return v36, p34 < v36 + v_u_9.Duration, v36 + v35
end
function v_u_9.Credit(p37, p38, p39) -- name: Credit
	-- upvalues: (copy) v_u_9, (copy) v_u_1
	local v40 = math.floor(p39)
	local v41 = math.max(0, v40)
	p37.worldEvents = p37.worldEvents or {}
	local v42 = tostring(p38)
	local v43 = p37.worldEvents[v42] or {
		["damage"] = 0,
		["sent"] = 0,
		["tier"] = 0
	}
	p37.worldEvents[v42] = v43
	v43.damage = v43.damage + v41
	local v44 = v_u_9.IsVorakh(p38)
	local v45 = 0
	local v46 = 0
	local v47 = 0
	local v48 = 0
	for v49, v50 in ipairs(v44 and v_u_9.VorakhTiers or v_u_9.Tiers) do
		if v43.tier >= v49 or v50 > v43.damage then
			continue
		end
		v43.tier = v49
		v45 = v45 + v_u_9.Gems[v49]
		v46 = v46 + 20
		v47 = v47 + 1
		v48 = v48 + v49 * 5
	end
	p37.fragments = (p37.fragments or 0) + v48
	local v51 = v_u_1(p37, v45)
	p37.gems = p37.gems + v51
	p37.crestTokens = p37.crestTokens + v46
	local v52 = 0
	local v53
	if v44 then
		p37.vorakhCaches = (p37.vorakhCaches or 0) + v47
		v53 = 0
	else
		p37.worldBags = (p37.worldBags or 0) + v47
		v53 = v47
		v47 = v52
	end
	if v41 > 0 then
		p37.revision = p37.revision + 1
	end
	return {
		["gems"] = v51,
		["crest"] = v46,
		["bags"] = v53,
		["fragments"] = v48,
		["vorakhCaches"] = v47
	}
end
function v_u_9.Merge(p54, p55) -- name: Merge
	if not p54 then
		p54 = {
			["total"] = 0,
			["players"] = nil,
			["players"] = {}
		}
	end
	for v56, v57 in pairs(p55) do
		local v58 = p54.players[v56] or 0
		if v58 >= v57 then
			continue
		end
		p54.players[v56] = v57
		p54.total = p54.total + (v57 - v58)
	end
	return p54
end
return v_u_9
-- Path : ReplicatedStorage.ManhwaPixel.GuildExpeditions
local v_u_1 = require(script.Parent.BlueGemReward)
local v_u_2 = {}
local v3 = require(script.Parent.ModeGemReward)
v_u_2.Quests = {
	{
		["hours"] = 1,
		["names"] = nil,
		["gems"] = nil,
		["ore"] = 40,
		["tokens"] = 2,
		["xp"] = 180,
		["rank"] = 15,
		["names"] = { "SCOUT THE SEALED GATE", "TRACE THE MISSING PORTER", "MAP THE LOWER FLOOR" },
		["gems"] = v3(600)
	},
	{
		["hours"] = 4,
		["names"] = nil,
		["gems"] = nil,
		["ore"] = 180,
		["tokens"] = 6,
		["xp"] = 800,
		["rank"] = 60,
		["names"] = { "RECOVER THE LIGHTHOUSE", "CHART THE SHINSU CURRENT", "SECURE THE IRON BRIDGE" },
		["gems"] = v3(3000)
	},
	{
		["hours"] = 8,
		["names"] = nil,
		["gems"] = nil,
		["ore"] = 450,
		["tokens"] = 12,
		["xp"] = 2400,
		["rank"] = 120,
		["egg"] = 1,
		["names"] = { "TRACK THE ICE DRAGON", "ESCORT THE GATE SURVEYORS", "FOLLOW THE ANCIENT SIGNAL" },
		["gems"] = v3(8500)
	},
	{
		["hours"] = 24,
		["names"] = nil,
		["gems"] = nil,
		["ore"] = 1200,
		["tokens"] = 30,
		["xp"] = 6000,
		["rank"] = 300,
		["beastEgg"] = 1,
		["names"] = { "CROSS THE RED GATE", "RECOVER THE KING\226\128\153S STANDARD", "REACH THE HIDDEN FLOOR" },
		["gems"] = v3(24000)
	}
}
v_u_2.Ranks = {
	{ "E", 0, 0 },
	{ "D", 60, 0 },
	{ "C", 240, 5 },
	{ "B", 600, 8 },
	{ "A", 1200, 10 },
	{ "S", 2400, 12 }
}
function v_u_2.Rank(p4) -- name: Rank
	-- upvalues: (copy) v_u_2
	for v5 = #v_u_2.Ranks, 1, -1 do
		local v6 = v_u_2.Ranks[v5]
		if (p4.guildRankXP or 0) < v6[2] then
			continue
		end
		return v6
	end
	return v_u_2.Ranks[1]
end
function v_u_2.Board(p7, p8) -- name: Board
	local v9 = p8 / 604800
	local v10 = math.floor(v9)
	local v11 = p7.guildQuestBoard
	return (not v11 or v11.week ~= v10) and {
		["week"] = nil,
		["round"] = 0,
		["used"] = nil,
		["week"] = v10,
		["used"] = {}
	} or v11
end
function v_u_2.Title(p12, p13) -- name: Title
	-- upvalues: (copy) v_u_2
	local v14 = v_u_2.Quests[p13].names
	return v14[(p12.week + p12.round + p13 - 1) % #v14 + 1]
end
local v_u_15 = {
	"fire",
	"water",
	"nature",
	"light",
	"dark"
}
function v_u_2.Target(p16, p17) -- name: Target
	-- upvalues: (copy) v_u_15
	return v_u_15[(p16.week + p17 - 1) % #v_u_15 + 1]
end
function v_u_2.Match(p18, p19, p20, p21) -- name: Match
	-- upvalues: (copy) v_u_2
	local v22 = v_u_2.Target(p18, p19)
	local v23 = 0
	for _, v24 in ipairs(p20 or {}) do
		if not p21 or (not p21[v24] or p21[v24].element ~= v22 and (v22 == nil or p21[v24].element2 ~= v22)) then
			continue
		end
		v23 = v23 + 10
	end
	return math.min(v23, 30)
end
function v_u_2.Quote(p25, p26, p27, p28, p29) -- name: Quote
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v30 = v_u_2.Quests[p26]
	local v31 = v_u_2.Rank(p25)[3] + (p27 and v_u_2.Match(p27, p26, p28, p29) or 0)
	local v32 = {}
	local v33 = v_u_1
	local v34 = v30.gems * (100 + v31) / 100
	v32.gems = v33(p25, (math.floor(v34)))
	local v35 = v30.ore * (100 + v31) / 100
	v32.ore = math.floor(v35)
	v32.tokens = v30.tokens
	v32.xp = v30.xp
	v32.rank = v30.rank
	v32.egg = v30.egg or 0
	v32.beastEgg = v30.beastEgg or 0
	return v32
end
function v_u_2.Away(p36, p37) -- name: Away
	for _, v38 in pairs(p36.guildExpeditions or {}) do
		if not table.find(v38.crew, p37) then
			continue
		end
		return true
	end
	return false
end
function v_u_2.InfiniteLocks(p39, p40) -- name: InfiniteLocks
	local v41 = {}
	if p40 and p40.mode == "infinite" then
		if not (p40.done or p40.tutorialDrill) then
			for _, v42 in ipairs(p40.units) do
				if v42.side ~= 1 or (not v42.key or (v42.summoned or v42.hp * 4 > v42.maxHp)) then
					continue
				end
				v41[v42.key] = v42.hp <= 0 and 2 or 1
			end
		end
	else
		local v43 = p39.infiniteRun
		if v43 and v43.wave == p39.wave then
			for _, v44 in ipairs(v43.rows or {}) do
				if not v44.key then
					continue
				end
				local v45 = v44.fraction
				if type(v45) ~= "number" or v44.fraction > 0.25 then
					continue
				end
				v41[v44.key] = v44.fraction <= 0 and 2 or 1
			end
		end
	end
	return next(v41) and v41 and v41 or nil
end
function v_u_2.LockMessage(p46) -- name: LockMessage
	return p46 == 2 and "INFINITE / FALLEN HUNTER LOCKED UNTIL RUN ENDS" or "INFINITE / HEAL ABOVE 25% HP TO CHANGE THIS SLOT"
end
function v_u_2.Start(p47, p48, p49, p50, p51, p52) -- name: Start
	-- upvalues: (copy) v_u_2
	if p47.guildId == "" then
		error("JOIN A GUILD FIRST", 0)
	end
	local v53 = p48.quest
	local v54 = v_u_2.Quests[v53]
	if not v54 then
		error("SELECT A QUEST", 0)
	end
	local v55 = v_u_2.Board(p47, p49)
	local v56
	if p48.week == v55.week then
		v56 = p48.round == v55.round
	else
		v56 = false
	end
	if not v56 then
		error("BOARD CHANGED / REFRESH", 0)
	end
	if v55.used[tostring(v53)] then
		error("QUEST ALREADY DISPATCHED ON THIS BOARD", 0)
	end
	local v57 = p47.guildExpeditions or {}
	local v58 = nil
	for v59 = 1, p50 do
		if v57[tostring(v59)] then
			continue
		end
		v58 = tostring(v59)
	end
	if not v58 then
		error("ALL EXPEDITION SLOTS ARE BUSY", 0)
	end
	local v60 = p48.crew
	local v61
	if type(v60) == "table" and #p48.crew >= 1 then
		v61 = #p48.crew <= 3
	else
		v61 = false
	end
	if not v61 then
		error("SELECT 1 TO 3 RESERVE HUNTERS", 0)
	end
	local v62 = v_u_2.InfiniteLocks(p47)
	local v63 = p47.teams[p47.teamSlot] or {}
	local v64 = {}
	for v65 = 1, #p48.crew do
		local v66 = p48.crew[v65]
		local v67 = type(v66) == "string" and p51(v66)
		if v67 then
			v67 = p47.heroes[v66]
		end
		if not v67 then
			error("SELECT AN OWNED AVAILABLE HUNTER", 0)
		end
		if v62 and v62[v66] then
			error(v_u_2.LockMessage(v62[v66]), 0)
		end
		local v68 = not (table.find(v64, v66) or table.find(v63, v66))
		if v68 then
			v68 = not v_u_2.Away(p47, v66)
		end
		if not v68 then
			error("HUNTER IS DEPLOYED OR ALREADY AWAY", 0)
		end
		table.insert(v64, v66)
	end
	p47.guildDispatchSeq = (p47.guildDispatchSeq or 0) + 1
	local v69 = {
		["id"] = p47.guildDispatchSeq,
		["title"] = v_u_2.Title(v55, v53),
		["guild"] = p47.guildId,
		["quest"] = v53,
		["crew"] = v64,
		["start"] = p49,
		["finish"] = p49 + v54.hours * 3600,
		["element"] = v_u_2.Target(v55, v53),
		["bonus"] = v_u_2.Match(v55, v53, v64, p52),
		["reward"] = v_u_2.Quote(p47, v53, v55, v64, p52)
	}
	if require(script.Parent.GemCredit).pending(p47, "blue2") then
		v69.gemWaiting = true
	end
	v57[v58] = v69
	v55.used[tostring(v53)] = true
	p47.guildQuestBoard = v55
	p47.guildExpeditions = v57
	return v69
end
function v_u_2.Claim(p70, p71, p72, p73) -- name: Claim
	local v74 = p71.slot
	local v75 = tostring(v74)
	local v76 = (p70.guildExpeditions or {})[v75]
	local v77
	if v76 then
		v77 = v76.id == p71.job
	else
		v77 = v76
	end
	if not v77 then
		error("EXPEDITION ALREADY CLAIMED OR SLOT CHANGED", 0)
	end
	if v76.finish > p72 then
		error("EXPEDITION IS STILL UNDERWAY", 0)
	end
	local v78 = v76.reward
	if v76.gemWaiting then
		v78.gems = require(script.Parent.GemCredit).earn(p70, v78.gems)
		v76.gemWaiting = nil
	end
	p70.gems = p70.gems + v78.gems
	p70.ore = p70.ore + v78.ore
	p70.guildTokens = p70.guildTokens + v78.tokens
	p70.guildRankXP = (p70.guildRankXP or 0) + v78.rank
	p70.egg = p70.egg + v78.egg
	p70.beastEgg = p70.beastEgg + v78.beastEgg
	for _, v79 in ipairs(v76.crew) do
		if not p70.heroes[v79] then
			continue
		end
		p73(p70.heroes[v79], v78.xp)
	end
	p70.guildExpeditions[v75] = nil
	return v76
end
function v_u_2.NewBoard(p80, p81, p82) -- name: NewBoard
	-- upvalues: (copy) v_u_2
	local v83 = v_u_2.Board(p80, p82)
	local v84
	if p80.guildId == "" or p81.week ~= v83.week then
		v84 = false
	else
		v84 = p81.round == v83.round
	end
	if not v84 then
		error("BOARD CHANGED / REFRESH", 0)
	end
	if next(p80.guildExpeditions or {}) then
		error("COLLECT YOUR EXPEDITIONS FIRST", 0)
	end
	for v85 = 1, #v_u_2.Quests do
		if v83.used[tostring(v85)] then
			continue
		end
		error("COMPLETE ALL FOUR QUESTS FIRST", 0)
	end
	p80.guildQuestBoard = {
		["week"] = v83.week,
		["round"] = v83.round + 1,
		["used"] = {}
	}
end
return v_u_2
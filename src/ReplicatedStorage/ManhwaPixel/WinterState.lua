-- Path : ReplicatedStorage.ManhwaPixel.WinterState
local v_u_1 = require(script.Parent.WinterCatalog)
local v_u_6 = {
	["opens"] = 1798023600,
	["closes"] = 1799319600,
	["shopEnd"] = 1799578800,
	["resetAt"] = function(p2) -- name: resetAt
		return 1798110000 + p2 * 86400
	end,
	["levels"] = {
		{
			"NORMAL",
			12000,
			105000,
			87,
			1,
			"\224\184\155\224\184\129\224\184\149\224\184\180"
		},
		{
			"NIGHTMARE",
			85000,
			1380000,
			570,
			3,
			"\224\184\157\224\184\177\224\184\153\224\184\163\224\185\137\224\184\178\224\184\162"
		},
		{
			"ABYSS",
			165000,
			3620000,
			1200,
			6,
			"\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181"
		},
		{
			"HARD",
			40000,
			500000,
			370,
			2,
			"\224\184\162\224\184\178\224\184\129"
		}
	},
	["tierOrder"] = table.freeze({
		1,
		4,
		2,
		3
	}),
	["tierName"] = function(p3, p4) -- name: tierName
		-- upvalues: (copy) v_u_6
		local v5 = v_u_6.levels[p3]
		return not v5 and (p4 and "\224\184\136\224\184\135" or "JONG") or (p4 and v5[6] or v5[1])
	end,
	["goals"] = {
		1200,
		2400,
		3600,
		5400,
		6000,
		7200,
		8400,
		9000
	},
	["gearMilestones"] = { 60, 210 }
}
local v_u_7 = {
	["total"] = 10000,
	["secret"] = 4,
	["mythic"] = 35,
	["crest"] = 3000,
	["scroll"] = 2000
}
local v_u_8 = 2 * v_u_7.secret
local v_u_9 = v_u_8 + 2 * v_u_7.mythic
local v_u_10 = v_u_7.total - v_u_7.scroll
local v_u_11 = v_u_10 - v_u_7.crest
v_u_7.ore = v_u_11 - v_u_9
local v12 = v_u_7.ore >= 0
assert(v12, "Last Train stamp weights exceed the roll range")
v_u_6.stampOdds = table.freeze(v_u_7)
v_u_6.need = {
	1,
	20,
	80,
	25,
	1,
	5
}
v_u_6.award = {
	60,
	80,
	80,
	80,
	100,
	80
}
v_u_6.stock = {
	{
		1500,
		2,
		"Yun-seo copy",
		"\224\184\170\224\184\179\224\185\128\224\184\153\224\184\178\224\184\162\224\184\184\224\184\153\224\184\139\224\184\173"
	},
	{
		480,
		16,
		"Winter egg",
		"\224\185\132\224\184\130\224\185\136\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140"
	},
	{
		900,
		2,
		"Mythic choice",
		"\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129"
	},
	{
		600,
		1,
		"Holiday scarf",
		"\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173\224\184\132\224\184\163\224\184\180\224\184\170\224\184\149\224\185\140\224\184\161\224\184\178\224\184\170"
	},
	{
		200,
		5,
		"Ore x500",
		"\224\185\129\224\184\163\224\185\136 x500"
	},
	{
		150,
		5,
		"Crest x100",
		"\224\184\149\224\184\163\224\184\178 x100"
	},
	{
		120,
		5,
		"Element key",
		"\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\152\224\184\178\224\184\149\224\184\184"
	},
	{
		180,
		1,
		"Snow badge",
		"\224\184\149\224\184\163\224\184\178\224\184\171\224\184\180\224\184\161\224\184\176"
	},
	{
		10,
		1176,
		"Ore x1",
		"\224\185\129\224\184\163\224\185\136 x1"
	}
}
v_u_6.decor = {
	{ 50000, "Parcel stickers", "\224\184\170\224\184\149\224\184\180\224\184\129\224\185\128\224\184\129\224\184\173\224\184\163\224\185\140\224\184\158\224\184\177\224\184\170\224\184\148\224\184\184" },
	{ 200000, "Train window", "\224\184\171\224\184\153\224\185\137\224\184\178\224\184\149\224\185\136\224\184\178\224\184\135\224\184\163\224\184\150\224\185\132\224\184\159" },
	{ 500000, "Aurora station", "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181\224\185\129\224\184\170\224\184\135\224\185\128\224\184\171\224\184\153\224\184\183\224\184\173" },
	{ 750000, "New Year tint", "\224\184\170\224\184\181\224\184\138\224\184\184\224\184\148\224\184\132\224\184\183\224\184\153\224\184\130\224\185\137\224\184\178\224\184\161\224\184\155\224\184\181" },
	{ 1000000, "Meteor ticket", "\224\184\149\224\184\177\224\185\139\224\184\167\224\184\148\224\184\178\224\184\167\224\184\149\224\184\129" }
}
function v_u_6.clock(p13) -- name: clock
	-- upvalues: (copy) v_u_6
	if p13 < v_u_6.opens and (v_u_6.opens - 259200 <= p13 and game:GetService("RunService"):IsStudio()) then
		return v_u_6.opens + (p13 - v_u_6.opens) % 86400, true
	else
		return p13, false
	end
end
function v_u_6.day(p14) -- name: day
	-- upvalues: (copy) v_u_6
	local v15 = v_u_6.clock(p14)
	if v_u_6.opens <= v15 and v15 < v_u_6.closes then
		local v16 = (v15 - 1798110000) / 86400
		local v17 = math.floor(v16) + 1
		return math.max(1, v17)
	end
end
local v_u_18 = table.freeze({ table.freeze({
		["day"] = 7,
		["stamps"] = 30
	}), table.freeze({
		["day"] = 12,
		["stamps"] = 60
	}) })
local v19 = #v_u_18 == v_u_6.stock[3][2]
assert(v19, "Mythic stock does not match unlock schedule")
function v_u_6.mythicOffer(p20, p21) -- name: mythicOffer
	-- upvalues: (copy) v_u_6, (copy) v_u_18
	local v22 = v_u_6.clock(p21)
	if v22 < v_u_6.opens or v_u_6.shopEnd <= v22 then
		return false, "SHOP CLOSED"
	else
		local v23 = v_u_18[(p20.spent["3"] or 0) + 1]
		if v23 then
			if v22 < v_u_6.resetAt(v23.day - 1) or p20.total < v23.stamps then
				return false, "MYTHIC PICK LOCKED", v23
			else
				return true, nil, v23
			end
		else
			return false, "CHECK BALANCE AND LIMIT"
		end
	end
end
function v_u_6.visible(p24, p25) -- name: visible
	-- upvalues: (copy) v_u_6
	local v26 = v_u_6.clock(p25)
	local v27 = (v_u_6.opens > v26 or v26 >= v_u_6.shopEnd) and p24.winter26
	if v27 then
		v27 = p24.winter26.earned > 0 and true or p24.winter26.decor ~= nil
	end
	return v27
end
local function v_u_30(p28) -- name: grant
	-- upvalues: (copy) v_u_1
	local v29 = p28.heroes[v_u_1.actor]
	if v29 then
		if (v29.grade or 0) + (v29.copies or 0) < 5 then
			v29.copies = (v29.copies or 0) + 1
		else
			p28.ore = p28.ore + 500
		end
	else
		p28.heroes[v_u_1.actor] = {
			["level"] = 1,
			["xp"] = 0,
			["grade"] = 0,
			["awake"] = false,
			["gear"] = nil,
			["crest"] = "",
			["bond"] = 1,
			["bondXp"] = 0,
			["copies"] = 0,
			["gear"] = { "", "" }
		}
		return
	end
end
local function v_u_37(p31, p32, p33) -- name: add
	-- upvalues: (copy) v_u_6, (copy) v_u_30, (copy) v_u_1
	local v34 = p32.earned
	p32.earned = p32.earned + p33
	p32.balance = p32.balance + p33
	for v35, v36 in ipairs(v_u_6.goals) do
		if v34 >= v36 or v36 > p32.earned then
			continue
		end
		if v35 == 1 or (v35 == 3 or (v35 == 5 or v35 == 7)) then
			p32.eggs = p32.eggs + 1
		end
		if v35 == 2 then
			p32.frame = true
		end
		if v35 == 3 or (v35 == 4 or (v35 == 6 or v35 == 8)) then
			v_u_30(p31)
		end
		if v35 == 4 then
			if p31.heroes[v_u_1.actor].awake or (p31.medals[v_u_1.actor] or 0) > 0 then
				p31.ore = p31.ore + 500
			else
				p31.medals[v_u_1.actor] = 1
			end
		elseif v35 == 7 then
			p32.uniform = true
		else
			if v35 ~= 8 then
				continue
			end
			p32.title = true
		end
	end
end
local function v_u_46(p38, p39, p40, p41, p42) -- name: progress
	-- upvalues: (copy) v_u_6, (copy) v_u_37, (copy) v_u_46
	if p42 > 0 and p40.q[p41] < v_u_6.need[p41] then
		local v43 = p40.q
		local v44 = v_u_6.need[p41]
		local v45 = p40.q[p41] + p42
		v43[p41] = math.min(v44, v45)
		if p40.q[p41] == v_u_6.need[p41] then
			v_u_37(p38, p39, v_u_6.award[p41])
			if p41 < 6 then
				v_u_46(p38, p39, p40, 6, 1)
			end
		end
	end
end
local function v_u_52(p47, p48, p49) -- name: sheet
	-- upvalues: (copy) v_u_46
	local v50 = tostring(p49)
	local v51 = p48.days[v50]
	if not v51 then
		v51 = {
			["q"] = nil,
			["seals"] = 0,
			["story"] = 0,
			["q"] = {
				0,
				0,
				0,
				0,
				0,
				0
			}
		}
		p48.days[v50] = v51
		v_u_46(p47, p48, v51, 1, 1)
	end
	return v51
end
function v_u_6.state(p53, p54) -- name: state
	-- upvalues: (copy) v_u_6, (copy) v_u_52
	local v55 = p53.winter26
	if not v55 then
		v55 = {
			["balance"] = 0,
			["earned"] = 0,
			["total"] = 0,
			["gifts"] = 0,
			["eggs"] = 0,
			["hatches"] = 0,
			["rare"] = false,
			["boxes"] = nil,
			["spent"] = nil,
			["days"] = nil,
			["pending"] = nil,
			["settled"] = nil,
			["lanterns"] = 0,
			["boxes"] = { 0, 0 },
			["spent"] = {},
			["days"] = {},
			["pending"] = {
				0,
				0,
				0,
				0
			},
			["settled"] = {}
		}
		p53.winter26 = v55
	end
	local v56 = v_u_6.day(p54)
	if v56 then
		return v55, v_u_52(p53, v55, v56)
	end
	if v_u_6.shopEnd <= p54 and not v55.converted then
		local v57 = v55.balance / 10
		v55.converted = math.floor(v57)
		p53.ore = p53.ore + v55.converted
		v55.balance = 0
	end
	return v55
end
function v_u_6.count(p58, p59, p60, p61, p62, p63) -- name: count
	-- upvalues: (copy) v_u_6, (copy) v_u_46
	if not v_u_6.day(p59) then
		return false
	end
	local v64, v65 = v_u_6.state(p58, p59)
	local v66 = v65.q[2] + v65.q[3] + v65.q[4] + v65.q[5] + v65.story
	v_u_46(p58, v64, v65, 2, p60)
	v_u_46(p58, v64, v65, 3, p61)
	v_u_46(p58, v64, v65, 4, p62)
	if p63 > 0 then
		local v67 = v65.story + p63
		v65.story = math.min(3, v67)
		if v65.story == 3 then
			v_u_46(p58, v64, v65, 5, 1)
		end
	end
	return v65.q[2] + v65.q[3] + v65.q[4] + v65.q[5] + v65.story ~= v66
end
function v_u_6.credit(p68, p69) -- name: credit
	local v70 = 30 - p68.seals
	local v71 = math.clamp(p69, 0, v70)
	local v72 = v71 * 6
	local v73 = 10 - p68.seals
	local v74 = math.max(0, v73)
	return v71, v72 + math.min(v71, v74) * 18
end
function v_u_6.raidRewards(p75, p76) -- name: raidRewards
	-- upvalues: (copy) v_u_6
	local v77 = v_u_6.levels[p76][5]
	local v78, v79 = v_u_6.credit(p75, v77)
	return v78, v79, v77
end
function v_u_6.dailyOre(p80, p81) -- name: dailyOre
	-- upvalues: (copy) v_u_6
	return (p81 == 1 or (not v_u_6.levels[p81] or (p80.challengePaid or p80.seals >= 30))) and 0 or 30
end
local function v_u_91(p82, p83, p84, p85, p86, p87) -- name: equipment
	-- upvalues: (copy) v_u_1
	if p85.HasGearRoom(p82) then
		local v88, _, _, v89 = p86.AddGear(p82, v_u_1.gear[p84], p87, {
			["keep"] = true
		})
		v88.locked = not p85.HasBetterCopy(p82, v88) or nil
		return v89 and "STORED" or "BAG"
	else
		local v90 = p83.pending
		v90[p84] = v90[p84] + 1
		return "HELD"
	end
end
function v_u_6.grantWin(p92, p93, p94, p95, p96, p97, p98) -- name: grantWin
	-- upvalues: (copy) v_u_6, (copy) v_u_52, (copy) v_u_46, (copy) v_u_37, (copy) v_u_7, (copy) v_u_9, (copy) v_u_8, (copy) v_u_91, (copy) v_u_11, (copy) v_u_10
	local v99 = v_u_6.state(p92, p97)
	local v100 = {
		["tokens"] = 0,
		["gems"] = 0,
		["eggs"] = 0,
		["ore"] = 0,
		["crest"] = 0,
		["scrolls"] = 0,
		["gear"] = nil,
		["snow"] = 0,
		["first"] = false,
		["gear"] = {}
	}
	if not p98 or (not p96.day or (p96.day < 1 or (p96.day > 14 or (v_u_6.closes + 300 <= p97 or v99.settled[p96.id])))) then
		return v100
	end
	local v101 = v_u_52(p92, v99, p96.day)
	local v102, v103, v104 = v_u_6.raidRewards(v101, p96.tier)
	if v102 == 0 then
		p96.gearPaid = p96.gearPaid or {}
		if p96.gearPaid[p92.userId] or v99.lastGearRun == p96.id then
			return v100
		end
		p96.gearPaid[p92.userId] = true
		v99.lastGearRun = p96.id
	else
		v99.settled[p96.id] = true
	end
	v100.gearRolls = v104
	v100.dailyOre = v_u_6.dailyOre(v101, p96.tier)
	if v100.dailyOre > 0 then
		v101.challengePaid = true
	end
	local v105 = v99.earned
	local v106 = v99.eggs
	local v107 = v99.total
	if v102 > 0 then
		v_u_46(p92, v99, v101, 5, 1)
		v_u_37(p92, v99, v103)
	end
	if v101.seals < 10 and v101.seals + v102 >= 10 then
		v99.gifts = v99.gifts + 1
		v100.gift = true
	end
	v101.seals = v101.seals + v102
	v99.total = v99.total + v102
	for v108, v109 in ipairs(v_u_6.gearMilestones) do
		if v107 >= v109 or v109 > v99.total then
			continue
		end
		local v110 = v99.boxes
		v110[v108] = v110[v108] + 1
	end
	if v99.total == 420 then
		v99.aurora = true
	end
	for v111 = 1, v104 do
		local v112 = p95:NextInteger(1, v_u_7.total)
		if v112 <= v_u_9 then
			local v113 = v112 <= v_u_7.secret and 3 or (v112 <= v_u_8 and 4 or (v112 <= v_u_8 + v_u_7.mythic and 1 or 2))
			local v114 = v_u_91(p92, v99, v113, p93, p94, p95)
			local v115 = v100.gear
			table.insert(v115, { v113, v114 })
		else
			if v111 > v102 then
				continue
			end
			if v112 <= v_u_11 then
				v100.ore = v100.ore + 10
			elseif v112 <= v_u_10 then
				v100.crest = v100.crest + 2
			else
				v100.scrolls = v100.scrolls + 1
			end
		end
	end
	p92.ore = p92.ore + (v100.ore + v100.dailyOre)
	p92.crestTokens = p92.crestTokens + v100.crest
	local v116 = p92.scrolls
	v116.s = v116.s + v100.scrolls
	v100.eggs = v99.eggs - v106
	v100.tokens = v102
	v100.base = v103
	v100.snow = v99.earned - v105
	v100.left = 30 - v101.seals
	return v100
end
function v_u_6.apply(p117, p118, p119, p120, p121, p122, p123, p124) -- name: apply
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_30, (copy) v_u_91
	local v125, _ = v_u_6.state(p119, p124)
	local v126 = p120.op
	local v127 = p120.index
	local v128
	if type(v127) == "number" and (v127 % 1 == 0 and v127 > 0) then
		v128 = v127 < 100
	else
		v128 = false
	end
	if v126 == "refresh" then
		return {}
	else
		p123(p120.serial == (v125.serial or 0), "REFRESH THE STATION")
		v125.serial = (v125.serial or 0) + 1
		if v126 == "decor" then
			local v129 = v128 and v_u_6.decor[v127]
			if v129 then
				v129 = v_u_6.decor[v127][1]
			end
			local v130
			if v129 then
				if v_u_6.clock(p124) >= v_u_6.opens then
					v130 = v_u_6.clock(p124) < v_u_6.shopEnd
				else
					v130 = false
				end
			else
				v130 = v129
			end
			p123(v130, "SHOP CLOSED")
			local v131 = tostring(v127)
			v125.decor = v125.decor or {}
			local v132 = not v125.decor[v131]
			if v132 then
				v132 = v129 <= p119.gems
			end
			p123(v132, "CHECK OWNERSHIP AND GEMS")
			if v127 == 4 then
				p123(p119.heroes[v_u_1.actor], "UNLOCK YUN-SEO FIRST")
			end
			p119.gems = p119.gems - v129
			v125.decor[v131] = true
			v125.hide = false
			return {
				["message"] = "STYLE EQUIPPED",
				["th"] = "\224\185\131\224\184\138\224\185\137\224\184\130\224\184\173\224\184\135\224\184\149\224\184\129\224\185\129\224\184\149\224\185\136\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167"
			}
		elseif v126 == "buy" then
			if v128 then
				v128 = v_u_6.stock[v127]
			end
			local v133
			if v128 then
				if v_u_6.clock(p124) >= v_u_6.opens then
					v133 = v_u_6.clock(p124) < v_u_6.shopEnd
				else
					v133 = false
				end
			else
				v133 = v128
			end
			p123(v133, "SHOP CLOSED")
			local v134 = tostring(v127)
			local v135 = v125.spent[v134] or 0
			if v127 == 3 then
				local v136, v137 = v_u_6.mythicOffer(v125, p124)
				p123(v136, v137)
			end
			local v138
			if v127 == 9 and p120.all == true then
				local v139 = v128[2] - v135
				local v140 = v125.balance / v128[1]
				local v141 = math.floor(v140)
				v138 = math.min(v139, v141) or 1
			else
				v138 = 1
			end
			local v142
			if v135 + v138 <= v128[2] and v138 > 0 then
				v142 = v125.balance >= v128[1] * v138
			else
				v142 = false
			end
			p123(v142, "CHECK BALANCE AND LIMIT")
			if v127 == 1 then
				local v143 = p119.heroes[v_u_1.actor]
				if v143 then
					v143 = v125.earned >= 3600
				end
				p123(v143, "EARN 3600 SNOW FIRST")
				v_u_30(p119)
			elseif v127 == 2 then
				v125.eggs = v125.eggs + 1
			elseif v127 == 3 then
				local v144 = v125.boxes
				v144[1] = v144[1] + 1
			elseif v127 == 4 then
				v125.scarf = true
				v125.scarfVisible = true
			elseif v127 == 5 then
				p119.ore = p119.ore + 500
			elseif v127 == 6 then
				p119.crestTokens = p119.crestTokens + 100
			elseif v127 == 7 then
				p119.elementKeys = p119.elementKeys + 1
			elseif v127 == 8 then
				v125.badge = true
			elseif v127 == 9 then
				p119.ore = p119.ore + v138
			end
			v125.spent[v134] = v135 + v138
			v125.balance = v125.balance - v128[1] * v138
			return v127 == 4 and (p119.pets and p119.pets[p119.petId] and {
				["message"] = "SCARF EQUIPPED ON YOUR PET",
				["th"] = "\224\184\170\224\184\167\224\184\161\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173\224\185\131\224\184\171\224\185\137\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167"
			} or {
				["message"] = "SCARF UNLOCKED \226\128\162 EQUIP A PET TO SEE IT",
				["th"] = "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173\224\185\129\224\184\165\224\185\137\224\184\167 \226\128\162 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\131\224\184\138\224\185\137\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\148\224\184\185"
			}) or {
				["message"] = v128[3] .. " +" .. v138,
				["th"] = v128[4] .. " +" .. v138
			}
		elseif v126 == "gear" or v126 == "pending" then
			if v128 then
				if v127 <= 4 then
					v128 = p117.HasGearRoom(p119)
				else
					v128 = false
				end
			end
			p123(v128, "MAKE ROOM FOR GEAR")
			if v126 == "gear" then
				local v145 = v127 > 2 and 2 or 1
				p123(v125.boxes[v145] > 0, "NO CHOICE LEFT")
				local v146 = v125.boxes
				v146[v145] = v146[v145] - 1
			else
				p123(v125.pending[v127] > 0, "NO GEAR HELD")
				local v147 = v125.pending
				v147[v127] = v147[v127] - 1
			end
			local v148 = v_u_91(p119, v125, v127, p117, p118, p121)
			local v149 = p117.GearById[v_u_1.gear[v127]]
			return {
				["message"] = v149.name .. " / " .. v148,
				["th"] = v149.nameTH .. (v148 == "STORED" and " / \224\184\132\224\184\165\224\184\177\224\184\135" or " / \224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178")
			}
		elseif v126 == "hatch" then
			local v150
			if p120.ten == true then
				local v151 = v125.eggs
				v150 = math.min(10, v151) or 1
			else
				v150 = 1
			end
			local v152
			if v150 <= v125.eggs then
				v152 = v150 >= 1
			else
				v152 = false
			end
			p123(v152, "NO WINTER EGG")
			local v153 = 0
			for _ in pairs(p119.pets) do
				v153 = v153 + 1
			end
			p123(v153 + v150 <= p117.PetCapacity(p119), "PET STORAGE FULL")
			local v154 = {}
			local v155 = {}
			for _ = 1, v150 do
				local v156 = p121:NextInteger(1, 100000)
				local v157 = nil
				if v125.hatches == 11 and not v125.rare then
					v157 = v156 > 99900 and 6 or 5
				else
					for v158, v159 in ipairs(v_u_1.weights) do
						v156 = v156 - v159
						if v156 > 0 then
							continue
						end
						v157 = v158
					end
				end
				local v160 = p117.PetById[v_u_1.petKeys[v157]]
				local v161 = p121:NextNumber()
				local v162 = p122(p119, "p")
				local v163 = p121:NextNumber() < p117.PetShinyChance
				p119.pets[v162] = {
					["uid"] = nil,
					["def"] = nil,
					["value"] = nil,
					["q"] = nil,
					["stars"] = 0,
					["shiny"] = nil,
					["locked"] = nil,
					["uid"] = v162,
					["def"] = v160.id,
					["value"] = v160.lo + (v160.hi - v160.lo) * v161,
					["q"] = v161,
					["shiny"] = v163,
					["locked"] = p119.settings.petAutoLock ~= false and true or nil
				}
				table.insert(v155, v162)
				v125.hatches = v125.hatches + 1
				v125.eggs = v125.eggs - 1
				v125.rare = v125.rare or v157 >= 5
				local v164 = v160.name .. (v163 and "*" or "")
				table.insert(v154, v164)
			end
			return {
				["message"] = table.concat(v154, " / "),
				["got"] = v154,
				["uids"] = v155
			}
		elseif v126 == "gift" then
			p123(v125.gifts > 0, "NO GIFT")
			v125.gifts = v125.gifts - 1
			local v165 = p121:NextInteger(1, 100)
			if v165 <= 50 or v165 > 95 and (v125.colors or 0) + v125.lanterns >= 3 then
				p119.ore = p119.ore + 200
				return {
					["message"] = "ORE +200",
					["th"] = "\224\185\129\224\184\163\224\185\136 +200"
				}
			elseif v165 <= 80 then
				p119.crestTokens = p119.crestTokens + 50
				return {
					["message"] = "CREST +50",
					["th"] = "\224\184\149\224\184\163\224\184\178 +50"
				}
			elseif v165 <= 95 then
				p119.elementKeys = p119.elementKeys + 1
				return {
					["message"] = "ELEMENT KEY +1",
					["th"] = "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\152\224\184\178\224\184\149\224\184\184 +1"
				}
			else
				v125.lanterns = v125.lanterns + 1
				return {
					["message"] = "LANTERN +1",
					["th"] = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\130\224\184\132\224\184\161 +1"
				}
			end
		else
			if v126 == "color" then
				v125.lamps = v125.lamps or {}
				if v128 then
					v128 = v127 <= 3
				end
				p123(v128, "INVALID COLOR")
				if not v125.lamps[tostring(v127)] then
					p123(v125.lanterns > 0, "NO LANTERN")
					v125.lanterns = v125.lanterns - 1
					v125.lamps[tostring(v127)] = true
					v125.colors = (v125.colors or 0) + 1
				end
				v125.color = v127
				return {
					["message"] = "LAMP EQUIPPED",
					["th"] = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\170\224\184\181\224\185\130\224\184\132\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167"
				}
			end
			if v126 == "title" and v125.title then
				p119.title = "Star Courier"
				return {
					["message"] = nil,
					["th"] = "\224\184\156\224\184\185\224\185\137\224\184\170\224\185\136\224\184\135\224\184\148\224\184\178\224\184\167",
					["message"] = p119.title
				}
			end
			if v126 == "frame" and v125.frame then
				p119.profileFrame = "train"
				return {
					["message"] = "TRAIN FRAME",
					["th"] = "\224\184\129\224\184\163\224\184\173\224\184\154\224\184\163\224\184\150\224\185\132\224\184\159"
				}
			end
			if v126 == "scarf" and v125.scarf then
				v125.scarfVisible = not v_u_1.scarfVisible(v125)
				return v125.scarfVisible and {
					["message"] = "PET SCARF ON",
					["th"] = "\224\185\128\224\184\155\224\184\180\224\184\148\224\185\129\224\184\170\224\184\148\224\184\135\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167"
				} or {
					["message"] = "PET SCARF HIDDEN",
					["th"] = "\224\184\139\224\185\136\224\184\173\224\184\153\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167"
				}
			end
			if v126 == "look" and (v125.uniform or (v125.scarf or (v125.badge or (v125.aurora or (v125.color or v125.decor))))) then
				v125.hide = not v125.hide
				v125.scarfVisible = nil
				return {
					["message"] = "STYLE UPDATED",
					["th"] = "\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\130\224\184\173\224\184\135\224\184\149\224\184\129\224\185\129\224\184\149\224\185\136\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167"
				}
			end
			p123(false, "INVALID STATION ACTION")
			return
		end
	end
end
return v_u_6
-- Path : ReplicatedStorage.ManhwaPixel.UD1ComboPixels
local v_u_1 = require(script.Parent.UD1ComboSignature)
local v_u_2 = {
	["sera"] = {
		"arrow",
		"gust",
		11534315,
		572561
	},
	["jinhyeok"] = {
		"cut",
		"steel",
		16752890,
		9648350
	},
	["frey"] = {
		"bolt",
		"glass",
		11400703,
		3506687
	},
	["kangwoo"] = {
		"jaw",
		"fang",
		15902463,
		7943350
	},
	["hanislat"] = {
		"cut",
		"steel",
		16767608,
		12675619
	},
	["yurnet"] = {
		"seal",
		"glass",
		16771506,
		13063795
	},
	["sage"] = {
		"kick",
		"impact",
		16762425,
		16744485
	},
	["ud1_tide"] = {
		"tide",
		"tide",
		4385535,
		2653439
	},
	["ud1_greed"] = {
		"jaw",
		"fang",
		12028671,
		7813359
	},
	["enryu"] = {
		"lance",
		"lance",
		16729172,
		13246276
	},
	["ud1_ilpyo"] = {
		"kick",
		"fire",
		16755236,
		16729125
	},
	["ud1_jade"] = {
		"gem",
		"glass",
		5373922,
		1415890
	},
	["ud1_kartein"] = {
		"heal",
		"spirit",
		16775095,
		11175916
	},
	["ud1_junho"] = {
		"arrow",
		"void",
		11372799,
		6109639
	},
	["ud1_frost"] = {
		"ice",
		"frost",
		8452095,
		5273596
	},
	["ud1_solar"] = {
		"blade",
		"sun",
		16770118,
		16093739
	},
	["ud1_oscar"] = {
		"heal",
		"bloom",
		16756286,
		13062689
	},
	["ud1_jihye"] = {
		"shell",
		"steel",
		4519149,
		1401250
	},
	["ud1_zhuo"] = {
		"bolt",
		"storm",
		13661183,
		7876814
	},
	["regressor"] = {
		"cut",
		"steel",
		12253183,
		2443425
	},
	["shadow"] = {
		"cut",
		"steel",
		9927423,
		4862651
	},
	["ud1_roxana"] = {
		"wing",
		"fang",
		16737163,
		12784458
	},
	["irene"] = {
		"seal",
		"void",
		16763737,
		10438842
	},
	["ud1_miria"] = {
		"heal",
		"bloom",
		16766207,
		10774481
	},
	["squire"] = {
		"wall",
		"iron",
		9166079,
		3304635
	},
	["ud1_ryder"] = {
		"wall",
		"iron",
		16734289,
		9514080
	},
	["urek"] = {
		"fist",
		"impact",
		16757082,
		16075043
	},
	["ud1_jiyoung"] = {
		"wind",
		"gust",
		8911103,
		2586860
	},
	["romantica"] = {
		"arrow",
		"gust",
		10092481,
		1426345
	},
	["ud1_gina"] = {
		"gravity",
		"stone",
		16736917,
		9841764
	},
	["jongin"] = {
		"flame",
		"fire",
		16766026,
		16730406
	},
	["ud1_yerim"] = {
		"wall",
		"glass",
		16769176,
		15961207
	},
	["gunhee"] = {
		"fist",
		"iron",
		16763234,
		14111528
	},
	["ud1_gilyoung"] = {
		"mark",
		"root",
		12058481,
		2860919
	},
	["reader"] = {
		"mark",
		"clock",
		7006207,
		6389447
	},
	["ud1_jinchul"] = {
		"fist",
		"impact",
		14609919,
		5601721
	},
	["thomas"] = {
		"wall",
		"iron",
		16765550,
		12280856
	},
	["ud1_kai"] = {
		"heal",
		"bloom",
		16775077,
		15308597
	},
	["evan"] = {
		"heal",
		"spirit",
		9568189,
		1480066
	},
	["jooheon"] = {
		"mark",
		"glass",
		16767596,
		14188580
	},
	["gun"] = {
		"wall",
		"iron",
		16185855,
		8221627
	},
	["arbiter"] = {
		"fist",
		"impact",
		8503295,
		4677595
	},
	["desir"] = {
		"mark",
		"clock",
		10020095,
		5139146
	},
	["blade"] = {
		"cut",
		"steel",
		16775056,
		16756017
	},
	["strategist"] = {
		"mark",
		"glass",
		9762303,
		4487902
	},
	["zack"] = {
		"wall",
		"iron",
		11188991,
		5526973
	},
	["bloodwing"] = {
		"fist",
		"impact",
		16729974,
		11543361
	},
	["sangah"] = {
		"thread",
		"spirit",
		16768959,
		14119808
	},
	["heiress"] = {
		"flame",
		"fire",
		16749892,
		16331600
	},
	["ran"] = {
		"bolt",
		"storm",
		6809343,
		3558883
	}
}
local v3 = {}
for _, v4 in pairs(v_u_2) do
	local v5 = v4[3]
	v4[3] = Color3.fromHex(string.format("%06x", v5))
	local v6 = v4[4]
	v4[4] = Color3.fromHex(string.format("%06x", v6))
end
local v_u_7 = Color3.fromHex(string.format("%06x", 16776167))
local v8 = Color3.fromHex(string.format("%06x", 2301766))
local v_u_9 = Color3.fromHex(string.format("%06x", 16763744))
local v_u_10 = math.round
local v_u_11 = math.abs
local v_u_12 = math.sin
local v_u_13 = math.cos
local function v_u_16(p14) -- name: scene
	if p14.teamPixels then
		return p14.teamPixels
	end
	local v15 = {
		["list"] = nil,
		["motions"] = nil,
		["pool"] = nil,
		["last"] = 0,
		["used"] = 0,
		["plays"] = 0,
		["contacts"] = 0,
		["peak"] = 0,
		["over"] = 0,
		["maxBits"] = 0,
		["list"] = {},
		["motions"] = {},
		["pool"] = {},
		["parent"] = p14.effects
	}
	p14.teamPixels = v15
	return v15
end
function v3.Prime(p17) -- name: Prime
	-- upvalues: (copy) v_u_1, (copy) v_u_16
	v_u_1.Prime(p17, (v_u_16(p17)))
end
v3.Loaded = v_u_1.Loaded
function v3.Clear(p18) -- name: Clear
	-- upvalues: (copy) v_u_1
	v_u_1.Release(p18)
	local v19 = p18.teamPixels
	if v19 then
		for _, v20 in ipairs(v19.pool) do
			v20:Destroy()
		end
		v_u_1.Clear(v19)
		p18.teamPixels = nil
	end
end
local v_u_21 = math.min
local v_u_22 = math.max
local v_u_23 = math.floor
local v_u_24 = math.ceil
local v_u_25 = math.clamp
local function v_u_42(p26, p27, p28, p29, p30, p31) -- name: dot
	-- upvalues: (copy) v_u_10, (copy) v_u_22
	local v32 = v_u_10(p27)
	local v33 = v_u_10(p28)
	local v34 = v_u_22(1, (v_u_10(p29)))
	local v35 = v_u_22(1, (v_u_10(p30)))
	if p26.used >= 520 then
		p26.over = p26.over + 1
	else
		local v36 = v_u_10(v32 * 3.125)
		local v37 = v_u_10(v33 * 3.125)
		local v38 = v_u_10((v32 + v34) * 3.125) - v36
		local v39 = v_u_10((v33 + v35) * 3.125) - v37
		local v40 = p26.used + 1
		p26.used = v40
		local v41 = p26.pool[v40]
		if not v41 then
			v41 = Instance.new("Frame")
			v41.ZIndex = 22
			v41.Name = "TeamBit"
			v41.BorderSizePixel = 0
			v41.Interactable = false
			v41.Active = false
			v41.Parent = p26.parent
			p26.pool[v40] = v41
		end
		if not v41.Visible then
			v41.Visible = true
		end
		if v41.BackgroundColor3 ~= p31 then
			v41.BackgroundColor3 = p31
		end
		if v41.Size.X.Offset ~= v38 or v41.Size.Y.Offset ~= v39 then
			v41.Size = UDim2.fromOffset(v38, v39)
		end
		if v41.Position.X.Offset ~= v36 or v41.Position.Y.Offset ~= v37 then
			v41.Position = UDim2.fromOffset(v36, v37)
		end
	end
end
local function v_u_65(p43, p44, p45, p46, p47, p48, p49) -- name: line
	-- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_42, (copy) v_u_21, (copy) v_u_22, (copy) v_u_24
	local v50 = v_u_10(p44)
	local v51 = v_u_10(p45)
	local v52 = v_u_10(p46)
	local v53 = v_u_10(p47)
	local v54 = v_u_11(v52 - v50)
	local v55 = v_u_11(v53 - v51)
	local v56 = 2 * p48 + 1
	if v55 == 0 or v54 == 0 then
		v_u_42(p43, v_u_21(v50, v52) - p48, v_u_21(v51, v53) - p48, v54 + v56, v55 + v56, p49)
	else
		local v57 = v55 <= v54
		if (not v57 or v52 >= v50) and (v57 or v53 >= v51) then
			local v58 = v53
			v53 = v51
			v51 = v58
			v58 = v50
			v50 = v52
			v52 = v58
		end
		local v59 = v_u_22(v54, v55)
		local v60 = v_u_21(v54, v55)
		local v61 = (v57 and v51 < v53 or not v57 and v50 < v52) and -1 or 1
		local v62 = 0
		for v63 = 0, v60 do
			local v64 = v63 == v60 and v59 + 1 or v_u_24((v63 + 0.5) * v59 / v60)
			if v57 then
				v_u_42(p43, v52 + v62 - p48, v53 + v63 * v61 - p48, v64 - v62 + 2 * p48, v56, p49)
			else
				v_u_42(p43, v52 + v63 * v61 - p48, v53 + v62 - p48, v56, v64 - v62 + 2 * p48, p49)
			end
			v62 = v64
		end
	end
end
local function v77(p66) -- name: sprite
	local v67 = {}
	local v68 = {}
	for v69, v70 in ipairs(p66) do
		local v71 = 1
		local v72 = {}
		while v71 <= #v70 do
			local v73 = string.sub(v70, v71, v71)
			local v74 = v71 + 1
			while v74 <= #v70 and string.sub(v70, v74, v74) == v73 do
				v74 = v74 + 1
			end
			if v73 == "." then
				v71 = v74
			else
				local v75 = v67[v71]
				local v76 = v74 - v71
				if v75 and (v75[3] == v76 and v75[5] == tonumber(v73)) then
					v75[4] = v75[4] + 1
				else
					v75 = {
						v71 - 1,
						v69 - 1,
						v76,
						1,
						(tonumber(v73))
					}
					table.insert(v68, v75)
				end
				v72[v71] = v75
				v71 = v74
			end
		end
		v67 = v72
	end
	return v68
end
local v_u_78 = v77({
	"11..............",
	".4311...........",
	"..544311........",
	"...34544311.....",
	"..222345544311..",
	"5555555555555555",
	"..333333333321..",
	"...233333211....",
	"..3222211.......",
	".3211...........",
	"11.............."
})
local v_u_79 = v77({
	"........44........",
	".....44455444.....",
	"..44455333455444..",
	"144553333332245541",
	"142333333222222431",
	"142332223222122331",
	"142322222221112331",
	"132222222221112331",
	"132222222221112331",
	"132222222221112331",
	"132222222221112331",
	".1322222221112331.",
	".1322222221112331.",
	"..13222221112331..",
	"...132222112331...",
	"....1322212331....",
	".....13222331.....",
	"......132331......",
	".......1331.......",
	"........11........"
})
local v_u_80 = v77({
	".....11111",
	"...1134431",
	"..13333331",
	".133233231",
	"133223221.",
	"13225231..",
	"1223331...",
	"122211....",
	".123331...",
	"..133331..",
	"..123421..",
	"...12231..",
	"....121...",
	".....1...."
})
local v_u_81 = v77({
	"....5....",
	"....53...",
	"...453...",
	"...5432..",
	"..45432..",
	"..543321.",
	".4543321.",
	".54332221",
	"544332221",
	"43352221.",
	".335421..",
	".235421..",
	"..2351...",
	"...31...."
})
local v_u_82 = v77({
	".......3....",
	"......43....",
	".....443....",
	"..2..4332...",
	"..3.43332.2.",
	".33.3433323.",
	".3334533333.",
	"233455433332",
	"234455543332",
	".3445555432.",
	".2344544322.",
	"..23333321..",
	"....1111...."
})
local v_u_83 = v77({
	"....111....",
	"..1144411..",
	".144545431.",
	".145443321.",
	"14544332221",
	"14443332221",
	"14333322211",
	".133322211.",
	".122221111.",
	"..1111111..",
	"....111...."
})
local v_u_84 = {}
local v_u_85 = {
	["ward"] = true,
	["bulwark"] = true,
	["guard"] = true,
	["speed"] = true,
	["heal"] = true,
	["share"] = true,
	["shelter"] = true,
	["overflow"] = true,
	["energy"] = true,
	["regen"] = true,
	["read"] = true
}
local v_u_86 = {
	["kick"] = true,
	["fist"] = true,
	["cut"] = true,
	["blade"] = true,
	["hammer"] = true
}
local function v_u_93(p87, p88, p89, p90, p91, p92) -- name: shard
	-- upvalues: (copy) v_u_42, (copy) v_u_7
	v_u_42(p87, p88, p89 - p90, 1, 2 * p90 + 1, p92)
	v_u_42(p87, p88 - 1, p89 - p90 + 2, 3, 2 * p90 - 3, p92)
	v_u_42(p87, p88, p89 - p90 + 1, 1, p90 + 1, p91)
	v_u_42(p87, p88 - 1, p89, 1, p90 - 1, p91)
	v_u_42(p87, p88, p89 - 1, 1, 2, v_u_7)
end
local function v_u_103(p94, p95, p96, p97, p98, p99, p100) -- name: stamp
	-- upvalues: (copy) v_u_42
	local v101 = p100 and -1 or 1
	for _, v102 in ipairs(p95) do
		v_u_42(p94, p96 + p98 * v102[1] - (p98 < 0 and (v102[3] - 1 or 0) or 0), p97 + v101 * v102[2] - (p100 and (v102[4] - 1 or 0) or 0), v102[3], v102[4], p99[v102[5]])
	end
end
local function v_u_111(p104, p105, p106, p107, p108) -- name: star
	-- upvalues: (copy) v_u_10, (copy) v_u_22, (copy) v_u_42, (copy) v_u_7
	local v109 = v_u_22(2, (v_u_10(p107)))
	local v110 = v_u_22(1, (v_u_10(v109 * 0.43)))
	v_u_42(p104, p105 - v109, p106, 2 * v109 + 1, 1, p108)
	v_u_42(p104, p105, p106 - v109, 1, 2 * v109 + 1, p108)
	if v109 >= 5 then
		v_u_42(p104, p105 - v110, p106 - 1, v110 * 2 + 1, 3, p108)
		v_u_42(p104, p105 - 1, p106 - v110, 3, v110 * 2 + 1, p108)
		v_u_42(p104, p105 - v110 - 1, p106, v110 * 2 + 3, 1, v_u_7)
		v_u_42(p104, p105, p106 - v110 - 1, 1, v110 * 2 + 3, v_u_7)
	end
	v_u_42(p104, p105 - 1, p106 - 1, 3, 3, v_u_7)
end
local function v_u_135(p112, p113, p114, p115, p116, p117, p118, p119, p120, p121, p122) -- name: sweep
	-- upvalues: (copy) v_u_11, (copy) v_u_13, (copy) v_u_10, (copy) v_u_12, (copy) v_u_65, (copy) v_u_42, (copy) v_u_21, (copy) v_u_7
	if v_u_11(p118) >= 0.035 then
		for v123 = 1, p122 and 2 or 1 do
			local v124 = nil
			local v125 = nil
			for v126 = 0, p119 do
				local v127 = v126 / p119
				local v128 = p117 + p118 * v127
				local v129 = v_u_10(p113 + p115 * v_u_13(v128))
				local v130 = v_u_10(p114 + p116 * v_u_12(v128))
				if v125 and (v125 ~= v129 or v124 ~= v130) then
					if v123 == 1 then
						local v131 = v_u_10(p120 * v_u_12(3.141592653589793 * v127))
						if p120 == 0 then
							v_u_65(p112, v125, v124, v129, v130, 0, p121)
						else
							v_u_42(p112, v_u_21(v125, v129) - v131, v_u_21(v124, v130) - v131, v_u_11(v129 - v125) + 1 + v131 * 2, v_u_11(v130 - v124) + 1 + v131 * 2, p121)
						end
					elseif v127 >= 0.21 and v127 <= 0.9 then
						local v132 = v_u_65
						local v133 = 0
						local v134
						if v127 > 0.5 and v127 < 0.62 then
							v134 = v_u_7 or p122
						else
							v134 = p122
						end
						v132(p112, v125, v124, v129, v130, v133, v134)
					end
				end
				v125 = v129
				v124 = v130
			end
		end
	end
end
for v136, v137 in pairs(v_u_2) do
	v_u_84[v136] = {
		v8:Lerp(v137[4], 0.18),
		v137[4],
		v137[3],
		v137[3]:Lerp(v_u_7, 0.48),
		v_u_7
	}
end
local function v_u_171(p138, p139, p140, p141, p142) -- name: guard
	-- upvalues: (copy) v_u_103, (copy) v_u_79, (copy) v_u_42, (copy) v_u_7, (copy) v_u_111, (copy) v_u_10, (copy) v_u_135, (copy) v_u_9, (copy) v_u_11, (copy) v_u_81, (copy) v_u_93, (copy) v_u_13, (copy) v_u_12
	local v143 = p139.d
	local v144 = p139.m
	local v145 = p139.l
	local v146 = p139.pal
	if v143 == "wall" then
		v_u_103(p138, v_u_79, p140 - 9, p141 - 10, 1, v146)
		v_u_42(p138, p140 - 1, p141 - 6, 2, 13, v146[4])
		v_u_42(p138, p140 - 5, p141 - 3, 10, 2, v144)
		v_u_42(p138, p140 - 1, p141 - 5, 1, 11, v_u_7)
		v_u_42(p138, p140 - 4, p141 - 3, 8, 1, v_u_7)
		v_u_111(p138, p140 - 8 + v_u_10(p142 * 12), p141 - 8, 3, v146[4])
		return
	elseif v143 == "heal" then
		local v147 = p141 - v_u_10(p142 * 3)
		for v148 = 1, 4 do
			local v149 = 4 - v148
			local v150 = v149 + 5
			local v151 = v146[v148]
			v_u_42(p138, p140 - v149, v147 - v150, v149 * 2 + 1, v150 * 2 + 1, v151)
			v_u_42(p138, p140 - v150, v147 - v149, v150 * 2 + 1, v149 * 2 + 1, v151)
		end
		v_u_42(p138, p140 - 5, v147 - 2, 4, 1, v_u_7)
		v_u_42(p138, p140 - 2, v147 - 6, 1, 4, v_u_7)
		for v152 = -1, 1, 2 do
			local v153 = (p142 * 13 + v152 * 2) % 9
			v_u_111(p138, p140 + v152 * 10, v147 + 3 - v153, 3, v144)
			v_u_42(p138, p140 + v152 * 7, v147 + 9 - v153, 1, 3, v145)
		end
		return
	elseif v143 == "tide" then
		for v154 = 1, 2 do
			v_u_135(p138, p140, p141, 14, 7, p142 * 2 + v154 * 3.141592653589793, 2.94, 17, 1, v154 == 1 and v145 and v145 or v_u_9, v154 == 1 and v144 and v144 or v_u_7)
		end
		for v155 = -1, 1 do
			local v156 = p140 + v155 * 4
			local v157 = p141 - 10 + v_u_11(v155) * 3
			v_u_42(p138, v156 - 1, v157, 3, 4, v_u_9)
			v_u_42(p138, v156, v157 - 2, 1, 11 - v_u_11(v155) * 2, v_u_9)
			v_u_42(p138, v156, v157 - 1, 1, 5, v_u_7)
		end
		v_u_42(p138, p140 - 4, p141, 9, 2, v_u_9)
		v_u_42(p138, p140, p141 + 1, 1, 9, v_u_9)
		v_u_111(p138, p140, p141, 4, v144)
		return
	elseif v143 == "gem" then
		for v158 = 1, 2 do
			v_u_135(p138, p140, p141, 14, 6, v158 * 3.141592653589793 + p142 * 5, 2.6, 13, 1, v145, v144)
		end
		v_u_103(p138, v_u_81, p140 - 4, p141 - 9, 1, v146)
		v_u_111(p138, p140 + 4, p141 - 5, 4, v146[4])
		return
	elseif v143 == "thread" then
		for v159 = -1, 1 do
			local v160 = v_u_135
			local v161 = p141 + v159 * 4
			local v162 = 12
			local v163 = 6
			local v164 = v159 + p142 * 4
			local v165 = 4.45
			local v166 = 17
			local v167 = 1
			local v168
			if v159 == 0 then
				v168 = v_u_7 or v144
			else
				v168 = v144
			end
			v160(p138, p140, v161, v162, v163, v164, v165, v166, v167, v145, v168)
		end
		v_u_93(p138, p140, p141, 6, v144, v145)
	else
		for v169 = 0, 3 do
			local v170 = v169 * 3.141592653589793 * 0.5 + p142 * 0.62
			v_u_135(p138, p140, p141, 11, 11, v170 + 0.1, 1.1, 8, 1, v145, v169 % 2 == 0 and v144 and v144 or v_u_7)
			v_u_42(p138, p140 + v_u_13(v170) * 12 - 1, p141 + v_u_12(v170) * 12 - 1, 3, 3, v144)
		end
		v_u_93(p138, p140, p141, 6, v144, v145)
		if v143 == "seal" then
			v_u_42(p138, p140 - 6, p141 - 1, 13, 2, v144)
			v_u_42(p138, p140 - 3, p141, 7, 1, v_u_7)
		end
	end
end
local function v_u_188(p172, p173, p174, p175, p176, p177) -- name: frost
	-- upvalues: (copy) v_u_13, (copy) v_u_12, (copy) v_u_65, (copy) v_u_42, (copy) v_u_7, (copy) v_u_111, (copy) v_u_93, (copy) v_u_10
	local v178 = p173.m
	local v179 = p173.l
	for v180 = 0, 5 do
		local v181 = 3.141592653589793 * v180 / 3
		local v182 = v_u_13(v181)
		local v183 = v_u_12(v181)
		local v184 = p174 + p176 * v182
		local v185 = p175 + p176 * v183
		v_u_65(p172, p174, p175, v184, v185, 1, v179)
		v_u_65(p172, p174, p175, v184, v185, 0, v178)
		for v186 = -1, 1, 2 do
			v_u_65(p172, p174 + p176 * 0.51 * v182, p175 + p176 * 0.51 * v183, p174 + p176 * 0.77 * v182 + v183 * 3 * v186, p175 + p176 * 0.77 * v183 - v182 * 3 * v186, 0, p173.pal[4])
		end
		v_u_42(p172, v184 - 1, v185 - 1, 3, 3, v178)
		v_u_42(p172, v184, v185, 1, 1, v_u_7)
	end
	v_u_111(p172, p174, p175, 5, v178)
	if p177 > 0.04 and p177 < 0.7 then
		for v187 = -1, 1, 2 do
			v_u_93(p172, p174 + v_u_10((p176 + 5) * v187), p175 + v_u_10(v187 * 4 + 2 - 5 * p177), 4, v178, v179)
		end
	end
end
local function v_u_208(p189, p190, p191, p192, p193, p194) -- name: jaws
	-- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_24, (copy) v_u_23, (copy) v_u_42, (copy) v_u_7, (copy) v_u_111
	local v195 = p190.m
	local v196 = p190.l
	local v197 = p190.pal
	for v198 = -1, 1, 2 do
		local v199 = p192 + v198 * p193
		for v200 = -5, 5 do
			local v201 = v_u_11(v200)
			local v202 = v199 + v198 * (7 - v_u_10(v200 * v200 * 0.27))
			local v203 = v_u_24(p194 / 5)
			local v204 = p191 + v200 * v203 - v_u_23(v203 * 0.5)
			local v205 = v201 >= 4 and 3 or 5
			v_u_42(p189, v204, v202 - (v198 == 1 and 1 or v205), v203, v205 + 2, v197[1])
			v_u_42(p189, v204, v202 - (v198 == 1 and 0 or v205 - 1), v203, v205, v196)
			v_u_42(p189, v204, v202, v203, 1, v195)
			if v201 < 4 then
				v_u_42(p189, v204, v202 + v198 * (v205 - 1), v203, 1, v195)
			end
			if v201 >= 5 then
				continue
			end
			local v206 = v201 == 3 and 7 or (v201 % 2 == 0 and 4 or 5)
			local v207 = v204 + (v200 < 0 and 1 or 0)
			v_u_42(p189, v207, v202 - (v198 == 1 and 1 or 0), 3, 2, v197[4])
			v_u_42(p189, v207 + (v200 < 0 and 1 or 0), v202 - (v198 == 1 and (v206 - 2 or 1) or 1), 2, v206 - 2, v_u_7)
			v_u_42(p189, v207 + (v200 < 0 and 2 or 0), v202 - (v198 == 1 and v206 - 1 or -v206 + 2), 1, 2, v197[4])
		end
	end
	v_u_111(p189, p191 + -1 * (p194 + 2), p192 + p193 * -1, 3, v195)
	v_u_111(p189, p191 + 1 * (p194 + 2), p192 + p193 * 1, 3, v195)
end
local function v_u_216(p209, p210, p211, p212, p213) -- name: wings
	-- upvalues: (copy) v_u_13, (copy) v_u_10, (copy) v_u_103, (copy) v_u_80, (copy) v_u_42, (copy) v_u_7
	local v214 = v_u_10(v_u_13(p213 * 11) * 2 + 2)
	for v215 = -1, 1, 2 do
		v_u_103(p209, v_u_80, p211 + v215, p212 - 7 - v214, v215, p210.pal)
		v_u_42(p209, p211 + v215 * 4, p212 + 5 - v214, 1, 3, p210.m)
		v_u_42(p209, p211 + v215 * 7, p212 - 10 - v214, 1, 1, v_u_7)
	end
	v_u_42(p209, p211 - 1, p212 - 3 - v214, 3, 8, p210.pal[1])
	v_u_42(p209, p211, p212 - 3 - v214, 1, 6, p210.pal[4])
end
local function v_u_239(p217, p218, p219, p220, p221, p222, p223) -- name: bolt
	-- upvalues: (copy) v_u_11, (copy) v_u_111, (copy) v_u_23, (copy) v_u_25, (copy) v_u_10, (copy) v_u_12, (copy) v_u_65, (copy) v_u_42, (copy) v_u_7
	local v224 = p221 - p219
	local v225 = p222 - p220
	local v226 = p218.dir
	if v_u_11(v224) + v_u_11(v225) < 8 then
		v_u_111(p217, p221, p222, 4, p218.m)
	else
		local v227 = v_u_23(p223 * 8)
		local v228 = v_u_25(v_u_11(v224) * 0.1, 3, 9)
		local v229 = v_u_25(v_u_10(v_u_11(v224) / 10), 5, 10)
		local v230 = p220
		local v231 = p219
		for v232 = 1, v229 do
			local v233 = (v232 + (v232 == v229 and 0 or (v232 % 3 == 1 and 0.36 or (v232 % 3 == 2 and -0.32 or -0.05)))) / v229
			local v234 = v232 == v229 and 0 or v_u_10(v228 * (v232 % 2 == 0 and 1 or -1) * (v_u_12(v232 * 3.43 + v227) * 0.27 + 0.64))
			local v235 = p219 + v224 * v233
			local v236 = p220 + v225 * v233 + v234
			if v232 % 3 == 0 and p217.used < 332 then
				local v237 = v226 * 5
				local v238 = v234 < 0 and 7 or -7
				v_u_65(p217, v231, v230, v231 + v237, v230 + v238, 0, p218.m)
				v_u_65(p217, v231 + v237, v230 + v238, v231 + v237 * 2, v230 + v238 + 1, 0, p218.m)
				v_u_65(p217, v231 + v237 * 2, v230 + v238 + 1, v231 + v237 * 3, v230 + v238 * 1.6, 0, p218.l)
				v_u_42(p217, v231 + v237 * 3 + v226 * 3, v230 + v238 * 1.6, 2, 1, p218.m)
			end
			if p217.used < 310 then
				v_u_65(p217, v231, v230 + 1, v235, v236 + 1, 1, p218.l)
			end
			v_u_65(p217, v231, v230, v235, v236, 1, p218.m)
			v_u_65(p217, v231, v230, v235, v236, 0, v_u_7)
			if v232 > 1 and (v232 % 3 == 1 and p217.used < 320) then
				v_u_111(p217, v231, v230, 3, p218.pal[4])
			end
			v230 = v236
			v231 = v235
		end
		v_u_111(p217, p221, p222, 6, p218.m)
	end
end
local function v_u_269(p240, p241, p242, p243, p244) -- name: arrow
	-- upvalues: (copy) v_u_42, (copy) v_u_10, (copy) v_u_7, (copy) v_u_103, (copy) v_u_78
	local v245 = p241.dir
	local v246 = v_u_10(20 + 13 * p244)
	for v247 = -1, 1, 2 do
		local v248 = v246 - 4
		local v249 = v247 * 3
		local v250 = p241.l
		v_u_42(p240, p242 - (v245 == 1 and v248 and v248 or -10), p243 + v249, v248 - 10 + 1, 1, v250)
		local v251 = v246 - 3
		local v252 = v246 + 8
		local v253 = v247 * 4
		local v254 = p241.m
		v_u_42(p240, p242 - (v245 == 1 and v252 and v252 or -v251), p243 + v253, v252 - v251 + 1, 1, v254)
		local v255 = v246 + 12
		local v256 = v246 + 14
		local v257 = v247 * 5
		local v258 = p241.pal[4]
		v_u_42(p240, p242 - (v245 == 1 and v256 and v256 or -v255), p243 + v257, v256 - v255 + 1, 1, v258)
		for v259 = 0, 3 do
			local v260 = v246 - 5 + v259
			local v261 = v246 + v259
			local v262 = v247 * (v259 + 1)
			local v263 = v259 < 3 and p241.m or p241.l
			v_u_42(p240, p242 - (v245 == 1 and v261 and v261 or -v260), p243 + v262, v261 - v260 + 1, 1, v263)
		end
	end
	local v264 = p241.pal[1]
	v_u_42(p240, p242 - (v245 == 1 and v246 and v246 or -6), p243 + 0, v246 - 6 + 1, 3, v264)
	local v265 = v246 + 3
	local v266 = p241.l
	v_u_42(p240, p242 - (v245 == 1 and v265 and v265 or -7), p243 + -1, v265 - 7 + 1, 3, v266)
	local v267 = v_u_7
	v_u_42(p240, p242 - (v245 == 1 and v246 and v246 or -7), p243 + 0, v246 - 7 + 1, 1, v267)
	local v268 = p241.m
	v_u_42(p240, p242 - (v245 == 1 and 19 or -12), p243 + -1, 8, 1, v268)
	v_u_103(p240, v_u_78, p242 - 15 * v245, p243 - 5, v245, p241.pal)
	v_u_42(p240, p242 + v245 * 2, p243, 2, 1, v_u_7)
end
local function v_u_279(p270, p271, p272, p273, p274, p275) -- name: swirl
	-- upvalues: (copy) v_u_135, (copy) v_u_7, (copy) v_u_42, (copy) v_u_13, (copy) v_u_12
	for v276 = -1, 1 do
		local v277 = v276 * 1.91 + p274 * 5.7
		local v278 = (v276 + 4) * 4 * p275
		v_u_135(p270, p272, p273 - v276 * 8, v278, 5 * p275, v277, 4.05, 16, 1, p271.l, v276 == 0 and v_u_7 or p271.m)
		v_u_42(p270, p272 + v_u_13(v277) * v278, p273 - v276 * 8 + v_u_12(v277) * 5 * p275, 2, 2, p271.pal[4])
	end
end
local function v_u_299(p280, p281, p282, p283, p284, p285, p286) -- name: lance
	-- upvalues: (copy) v_u_42, (copy) v_u_7
	local v287 = p281 + p283 * 3
	local v288 = p282 + 7
	for v289 = p286, 0, -1 do
		local v290 = p286 * 0.68 < v289 and 1 or 2
		v_u_42(p280, p281 - p283 * v289 - v290, p282 - v289 * 2, v290 * 2 + 1, 3, p285)
	end
	for v291 = p286, 0, -1 do
		v_u_42(p280, p281 - p283 * v291 - (p283 > 0 and 1 or 0), p282 - v291 * 2, 2, 2, p286 * 0.68 < v291 and p284 and p284 or v_u_7)
	end
	for v292 = 0, 3 do
		local v293 = p281 + p283 * v292
		local v294 = p282 + v292 * 2
		local v295 = 4 - v292
		v_u_42(p280, v293 - v295, v294, v295 * 2 + 1, 2, p285)
		local v296 = v295 + 1
		local v297 = v_u_42
		local v298
		if p283 > 0 then
			v298 = v293 - v296 + 1 or v293
		else
			v298 = v293
		end
		v297(p280, v298, v294, v296, 2, p284)
		v_u_42(p280, v293, v294, 1, 2, v_u_7)
	end
	v_u_42(p280, p281 + 4 * p283, p282 - 2, 1, 3, p284)
	v_u_42(p280, p281 - 4 * p283, p282 - 2, 1, 3, v_u_7)
	v_u_42(p280, v287, v288, 1, 2, v_u_7)
end
local function v_u_323(p300, p301, p302, p303, p304) -- name: rising
	-- upvalues: (copy) v_u_135, (copy) v_u_7, (copy) v_u_111, (copy) v_u_13, (copy) v_u_12, (copy) v_u_42, (copy) v_u_11
	local v305 = p301.m
	local v306 = p301.l
	local v307 = p301.dir
	if p301.d == "kick" or (p301.d == "blade" or p301.d == "cut") then
		local v308 = (p301.d == "kick" and -2.65 or -1.86) + p304 * 1.5
		if v307 < 0 then
			v308 = 3.141592653589793 - v308
		end
		local v309 = p301.d == "cut" and 0.8 or 1
		v_u_135(p300, p302, p303, 22 * v309, 25 * v309, v308, 2.95 * v307, 24, 2, v306, v305)
		v_u_135(p300, p302, p303, 20 * v309, 24 * v309, v308 + v307 * 0.75, 1.95 * v307, 15, 1, v305, v_u_7)
		v_u_135(p300, p302, p303 - 1, 26 * v309, 28 * v309, v308 + 0.17 * v307, 1.3 * v307, 11, 0, v306)
		local v310 = v308 + 2.67 * v307
		v_u_111(p300, p302 + 20 * v309 * v_u_13(v310), p303 + 24 * v309 * v_u_12(v310), 5, v305)
		return
	elseif p301.d == "hammer" then
		local v311 = p303 - (1 - p304) * 33
		v_u_42(p300, p302 + -4, v311 - 16 - 2, 1, 14, v306)
		v_u_42(p300, p302 + 0, v311 - 16 - 4, 1, 14, v305 or v306)
		v_u_42(p300, p302 + 4, v311 - 16 - 6, 1, 14, v306)
		v_u_42(p300, p302 - 9, v311 - 2, 19, 5, p301.pal[1])
		v_u_42(p300, p302 - 8, v311 - 2, 17, 4, v306)
		v_u_42(p300, p302 - 8, v311 - 2, 17, 1, v305)
		v_u_42(p300, p302 - 6, v311 - 1, 13, 1, v_u_7)
	else
		for v312 = -2, 2 do
			local v313 = v_u_11(v312) * 6
			local v314 = p302 - v313 * v307
			local v315 = p303 + v312 * 3
			local v316 = 23 - v313
			local v317 = v_u_42
			if v307 > 0 then
				v314 = v314 - v316 + 1 or v314
			end
			v317(p300, v314, v315, v316, 3, v306)
			local v318 = p302 - v313 * v307
			local v319 = p303 + v312 * 3
			local v320 = 19 - v313
			local v321
			if v312 == 0 then
				v321 = v_u_7 or v305
			else
				v321 = v305
			end
			local v322 = v_u_42
			if v307 > 0 then
				v318 = v318 - v320 + 1 or v318
			end
			v322(p300, v318, v319, v320, 1, v321)
		end
		v_u_135(p300, p302, p303, 6, 14, v307 == 1 and -1.8 or 4.941592653589793, 3.6 * v307, 15, 2, v306, v305)
		v_u_111(p300, p302, p303, 6, v305)
	end
end
local function v_u_367(p324, p325, p326, p327, p328, p329, p330) -- name: launch
	-- upvalues: (copy) v_u_25, (copy) v_u_10, (copy) v_u_13, (copy) v_u_12, (copy) v_u_42, (copy) v_u_111, (copy) v_u_208, (copy) v_u_86, (copy) v_u_323, (copy) v_u_239, (copy) v_u_269, (copy) v_u_299, (copy) v_u_279, (copy) v_u_103, (copy) v_u_81, (copy) v_u_135, (copy) v_u_7, (copy) v_u_93, (copy) v_u_216, (copy) v_u_11, (copy) v_u_82, (copy) v_u_83, (copy) v_u_171
	local v331 = p325.d
	local v332 = p325.m
	local v333 = p325.l
	local v334 = p325.dir
	local v335 = v_u_25((p330 - 0.22) / 0.78, 0, 1)
	local v336 = p326 + (p328 - p326) * v335
	local v337 = p327 + (p329 - p327) * v335 - (v331 == "shell" and 34 or (p325.aid and 13 or 4)) * 4 * v335 * (1 - v335)
	if p330 < 0.47 then
		local v338 = v_u_10((1 - p330 / 0.5) * 13) + 3
		for v339 = 1, 4 do
			local v340 = v339 * 3.141592653589793 * 0.5 + p330 * 3
			local v341 = p326 + v_u_13(v340) * v338
			local v342 = p327 + v_u_12(v340) * v338
			v_u_42(p324, v341 - 1, v342 - 1, 3, 3, v333)
			v_u_42(p324, v341, v342, 2, 2, v332)
		end
		v_u_111(p324, p326, p327, v_u_10(11 * p330) + 3, v332)
	end
	if v331 == "jaw" then
		v_u_208(p324, p325, p328, p329, v_u_10((1 - v335) * 18) + 2, 18)
		return
	elseif v_u_86[v331] and not p325.aid then
		v_u_323(p324, p325, p326 + (p328 - p326) * v335, p327 + (p329 - p327) * v335, v335)
		return
	elseif v331 == "bolt" then
		v_u_239(p324, p325, p326, p327, v336, v337, p330)
	elseif v331 == "arrow" then
		if v335 > 0.04 then
			v_u_269(p324, p325, v336, v337, v335)
			return
		end
	else
		if v331 == "lance" then
			for v343 = -1, 1 do
				local v344 = p329 - (1 - v335) * (v343 == 0 and 70 or 52)
				local v345 = p328 + v343 * 10 - v334 * (1 - v335) * 35
				v_u_299(p324, v345, v344, v334, v332, v333, v343 == 0 and 15 or 10)
				v_u_42(p324, v345 - 7 * v334, v344 - 27, 1, 7, v332)
			end
			return
		end
		if v331 == "wind" then
			v_u_279(p324, p325, v336, v337, v335, v335 * 0.22 + 0.7)
			return
		end
		if v331 == "ice" or (v331 == "gravity" or (v331 == "mark" or v331 == "seal")) then
			local v346 = v_u_10((1 - v335) * 18) + 10
			if v331 == "ice" then
				for v347 = -1, 1, 2 do
					v_u_103(p324, v_u_81, p328 + v347 * (v346 - 4), p329 - 7 - v_u_10(v_u_12(p330 * 6 + v347) * 3), v347, p325.pal)
				end
				if p330 > 0.58 then
					v_u_111(p324, p328, p329, 6, v332)
					return
				end
			else
				for v348 = 0, 3 do
					local v349 = v348 * 3.141592653589793 * 0.5 + v335 * 1.7
					local v350 = v_u_135
					local v351 = v346 * 0.8
					local v352 = 0.95
					local v353 = 8
					local v354 = 1
					local v355
					if v348 % 2 == 0 then
						v355 = v_u_7 or v332
					else
						v355 = v332
					end
					v350(p324, p328, p329, v346, v351, v349, v352, v353, v354, v333, v355)
					v_u_42(p324, p328 + v_u_13(v349) * v346 - 1, p329 + v_u_12(v349) * v346 * 0.8 - 1, 3, 3, v332)
				end
				if p330 > 0.5 then
					v_u_93(p324, p328, p329, 6, v332, v333)
					return
				end
			end
		else
			if v331 == "wing" then
				v_u_216(p324, p325, v336, v337, p330)
				for v356 = 1, 5 do
					v_u_42(p324, v336 - v334 * v356 * 4, v337 + v_u_12(v356 * 2 + p330 * 7) * 4, 2, 2, v356 % 2 == 0 and v332 and v332 or v333)
				end
				return
			end
			if v331 == "shell" or v331 == "flame" then
				for v357 = -2, 2 do
					local v358 = v_u_10(v_u_13(v357 + p330 * 10) * 6 + 12)
					local v359 = v336 - v334 * (v_u_11(v357) + 4)
					local v360 = v337 + v357 * 2
					local v361 = v_u_42
					if v334 > 0 then
						v359 = v359 - v358 + 1 or v359
					end
					v361(p324, v359, v360, v358, 2, v333)
					local v362 = v336 - v334 * 4
					local v363 = v337 + v357 * 2
					local v364 = v358 * 0.72
					local v365 = v_u_42
					if v334 > 0 then
						v362 = v362 - v364 + 1 or v362
					end
					v365(p324, v362, v363, v364, 1, v332)
					v_u_42(p324, v336 - v334 * (v358 + 11), v337 + v357 * 2, 3, 1, v332)
				end
				if v331 == "flame" then
					v_u_103(p324, v_u_82, v336 - 6 * v334, v337 - 7, v334, p325.pal)
				else
					v_u_103(p324, v_u_83, v336 - 5 * v334, v337 - 5, v334, p325.pal)
				end
			end
			if v335 > 0.02 then
				if v331 == "heal" then
					for v366 = 1, 4 do
						v_u_42(p324, v336 - v334 * v366 * 4, v337 + v_u_12(v366 + p330 * 5) * 4, 2, 2, v366 % 2 == 0 and v332 and v332 or v333)
					end
					v_u_111(p324, v336, v337, 6, v332)
					return
				end
				v_u_171(p324, p325, v336, v337, v335)
			end
		end
	end
end
local function v_u_389(p368, p369, p370, p371, p372, p373) -- name: debris
	-- upvalues: (copy) v_u_13, (copy) v_u_12, (copy) v_u_7, (copy) v_u_42, (copy) v_u_11
	local _ = p369.dir
	for v374 = 1, p369.aw and 10 or 7 do
		local v375 = v374 * 2.4 + p369.index
		local v376 = v_u_13(v375)
		local v377 = v_u_12(v375)
		local v378 = v376 * (v374 % 4 * 4 + 13) * p373
		local v379 = v377 * 19 * p373
		local v380
		if p369.aid then
			v380 = v379 - 12 * p372
		else
			v380 = v379 + (11 * p372 * p372 - 2)
		end
		local v381 = v374 % 3 == 0 and v_u_7 or (v374 % 2 == 0 and p369.l or p369.m)
		local v382 = p370 + v378
		local v383 = p371 + v380
		if p372 < 0.58 and v374 % 2 == 0 then
			if p369.aid then
				v_u_42(p368, v382, v383, 1, 4, p369.l)
				v_u_42(p368, v382, v383, 2, 2, p369.m)
			elseif v_u_11(v376) > 0.65 then
				local v384 = v376 > 0 and 1 or -1
				local v385 = v374 % 3 + 3
				local v386 = p369.l
				local v387 = v_u_42
				local v388
				if v384 > 0 then
					v388 = v382 - v385 + 1 or v382
				else
					v388 = v382
				end
				v387(p368, v388, v383, v385, 2, v386)
				v_u_42(p368, v382, v383, 2, 1, v381)
			else
				v_u_42(p368, v382, v383, 2, 3, p369.l)
				v_u_42(p368, v382, v383, 1, 2, v381)
			end
		else
			if p372 >= 0.79 and v374 % 2 ~= 1 then
				continue
			end
			v_u_42(p368, v382, v383, p372 > 0.55 and 1 or 2, p372 > 0.55 and 1 or 2, v381)
		end
	end
end
local function v_u_418(p390, p391, p392, p393, p394) -- name: hit
	-- upvalues: (copy) v_u_10, (copy) v_u_188, (copy) v_u_216, (copy) v_u_208, (copy) v_u_279, (copy) v_u_171, (copy) v_u_135, (copy) v_u_93, (copy) v_u_12, (copy) v_u_13, (copy) v_u_323, (copy) v_u_65, (copy) v_u_7, (copy) v_u_299, (copy) v_u_111, (copy) v_u_103, (copy) v_u_82, (copy) v_u_11, (copy) v_u_42, (copy) v_u_269, (copy) v_u_389
	local v395 = p391.d
	local v396 = p391.m
	local v397 = p391.l
	local v398 = p391.dir
	local v399 = 1 - (1 - p394) ^ 3
	local v400 = v_u_10((p391.aw and 13 or 10) * (p391.finish and 1.22 or 1) * (0.7 + 0.43 * v399))
	if p391.aid or (v395 == "ice" or (v395 == "jaw" or (v395 == "wing" or (v395 == "mark" or v395 == "seal")))) then
		if p394 < 0.72 then
			if v395 == "ice" then
				v_u_188(p390, p391, p392, p393, v400, p394)
			elseif v395 == "wing" then
				v_u_216(p390, p391, p392, p393 - 4 * v399, p394)
			elseif v395 == "jaw" then
				v_u_208(p390, p391, p392, p393, v_u_10(p394 * 4) + 1, 18)
			elseif v395 == "wind" then
				v_u_279(p390, p391, p392, p393, p394, 1)
			else
				v_u_171(p390, p391, p392, p393 - 5 * v399, p394)
			end
		end
		if p394 < 0.75 and (p390.used < 300 and p391.aid) then
			v_u_135(p390, p392, p393 + 17, 9 + v399 * 9, 4 + v399 * 2, 3.141592653589793 * p394, 4.85, 25, 0, v397, v396)
		end
	elseif v395 == "wind" or v395 == "gravity" then
		v_u_279(p390, p391, p392, p393, p394, 0.69 + 0.53 * v399)
		if v395 == "gravity" then
			for v401 = 1, 5 do
				v_u_93(p390, p392 + v_u_12(v401 * 4 + p394 * 2) * (1 - v399) * 21, p393 + v_u_13(v401 * 4 + p394 * 2) * 14, 3, v396, v397)
			end
		end
	elseif v395 == "kick" or (v395 == "blade" or v395 == "cut") then
		if p394 < 0.66 then
			v_u_323(p390, p391, p392 + v398 * (8 * v399 - 3), p393, p394)
		end
		if p394 < 0.42 then
			v_u_65(p390, p392 - v398 * v400, p393 + v400, p392 + v398 * v400, p393 - v400, 0, v_u_7)
		end
	elseif v395 == "lance" or (v395 == "hammer" or v395 == "shell") then
		for v402 = -1, 1 do
			local v403 = p392 + v402 * 11
			if p394 < 0.72 then
				v_u_299(p390, v403, p393 + 8, v398, v396, v397, (v_u_10((v402 == 0 and 20 or 13) * (1 - p394))))
			end
			if p394 >= 0.68 then
				continue
			end
			v_u_111(p390, v403, p393 + 10, 4, v396)
		end
		if p394 < 0.71 then
			v_u_135(p390, p392, p393 + 15, 24 * v399, 5 * v399, 0, 6.283185307179586, 28, 0, v397, v396)
		end
	elseif v395 == "bolt" then
		if p394 < 0.68 then
			for v404 = 0, 4 do
				local v405 = v404 * 1.257 + p394 * 0.72
				local v406 = v_u_13(v405)
				local v407 = v_u_12(v405)
				local v408 = p392 + v406 * v400 + v407 * 4
				local v409 = p393 + v407 * v400 - v406 * 4
				v_u_65(p390, p392, p393, v408, v409, 1, v397)
				v_u_65(p390, p392, p393, v408, v409, 0, v396)
				v_u_65(p390, v408, v409, p392 + v406 * (v400 + 6), p393 + v407 * (v400 + 6), 0, p391.pal[4])
			end
		end
	elseif v395 == "flame" then
		if p394 < 0.68 then
			for v410 = -1, 1 do
				v_u_103(p390, v_u_82, p392 + v410 * (6 + 7 * v399) - 6, p393 - 6 + (v_u_11(v410) * 7 - 11) * v399, 1, p391.pal)
			end
		end
	elseif p394 < 0.57 then
		for v411 = -1, 1 do
			local v412 = 9 + v399 * 10
			v_u_135(p390, p392, p393, v412 * 0.69, v412, p394 * 2 + v411 * 1.57, 2.55, 16, 2, v397, v396)
			local v413 = p392 + v398 * (9 * v399 - 2)
			local v414 = p393 + v411 * 4
			local v415 = 17 * v399
			local v416 = v_u_42
			if v398 > 0 then
				v413 = v413 - v415 + 1 or v413
			end
			v416(p390, v413, v414, v415, 1, v396)
		end
		if v395 == "arrow" then
			v_u_269(p390, p391, p392 + v398 * 7 * v399, p393, 0)
		end
	end
	if not p391.aid and (p391.op ~= "mark" and p394 < 0.38) then
		v_u_111(p390, p392, p393, v_u_10((p391.finish and 13 or 10) * (1 - p394 * 1.8)), v396)
	end
	v_u_389(p390, p391, p392, p393, p394, v399)
	if p391.aw and p394 < 0.76 then
		for v417 = 1, 2 do
			v_u_111(p390, p392 + v_u_12(v417 * 4 + p394) * 19, p393 + v_u_13(v417 * 4 + p394) * 19, 3, v396)
		end
	end
end
local function v_u_428(p419, p420, p421, p422, p423, p424, p425) -- name: draw
	-- upvalues: (copy) v_u_42, (copy) v_u_7, (copy) v_u_93, (copy) v_u_111, (copy) v_u_10, (copy) v_u_13, (copy) v_u_12, (copy) v_u_367, (copy) v_u_418
	if p420.secondary or (p419.used > 230 or p419.used > 132 and (p425 > 0.42 and not p420.wind)) then
		if p420.aid then
			if p420.d == "heal" then
				v_u_42(p419, p423 - 2, p424 - 5, 5, 11, p420.l)
				v_u_42(p419, p423 - 5, p424 - 2, 11, 5, p420.l)
				v_u_42(p419, p423 - 1, p424 - 4, 3, 9, p420.m)
				v_u_42(p419, p423 - 4, p424 - 1, 9, 3, p420.m)
				v_u_42(p419, p423, p424 - 3, 1, 7, v_u_7)
				v_u_42(p419, p423 - 3, p424, 7, 1, v_u_7)
			else
				v_u_93(p419, p423, p424, 6, p420.m, p420.l)
			end
		else
			v_u_111(p419, p423, p424, 4, p420.m)
		end
		local v426 = v_u_10(6 + 8 * p425)
		for v427 = 1, 5 do
			v_u_42(p419, p423 + v426 * v_u_13(v427 * 1.257), p424 + v426 * v_u_12(v427 * 1.257), 2, 1, v427 % 2 == 0 and p420.m or p420.l)
		end
		return
	elseif p420.wind then
		v_u_367(p419, p420, p421, p422, p423, p424, p425)
	else
		v_u_418(p419, p420, p423, p424, p425)
	end
end
local function v_u_459(p429, p430, p431, p432, p433) -- name: rain
	-- upvalues: (copy) v_u_25, (copy) v_u_11, (copy) v_u_10, (copy) v_u_22, (copy) v_u_42, (copy) v_u_7, (copy) v_u_111, (copy) v_u_135
	local v434 = p430.dir
	local v435 = p430.wind and p433 and p433 or 1 + p433
	local v436 = (p430.finish or p430.aw) and 7 or 5
	local v437 = p430.l
	local v438 = p430.m
	local v439 = {
		0,
		-17,
		16,
		-31,
		33,
		-8,
		9
	}
	for v440 = v436, 1, -1 do
		local v441 = v439[v440]
		local v442 = v_u_25((v435 - 0.14 - v440 % 3 * 0.065) / (v440 % 2 * 0.05 + 0.83), 0, 1)
		local v443 = 1 - v442 * v442
		if v435 >= v440 % 3 * 0.07 + 1.19 or v442 <= 0.04 then
			continue
		end
		local v444 = (v440 == 1 and 80 or v440 % 3 * 11 + 54) * v443
		local v445 = p432 + 9 - v444 - v_u_11(v441) * 0.13
		local v446 = p431 + v441 - v434 * v444 * 0.4
		local v447 = v_u_22(1, (v_u_10((v440 == 1 and 16 or v440 % 3 * 2 + 7) * (1 - v_u_25((v435 - 1) * 3.45, 0, 1)))))
		for v448 = 0, v447 do
			local v449 = v446 - v434 * v448
			local v450 = v445 - v448 * 2
			local v451 = v448 < 3 and v448 and v448 or (v440 == 1 and 2 or 1)
			local v452 = v447 * 0.75 < v448 and 1 or v451
			v_u_42(p429, v449 - v452, v450, v452 * 2 + 1, 3, v437)
		end
		for v453 = 0, v447 do
			v_u_42(p429, v446 - v434 * v453, v445 - v453 * 2, v440 == 1 and v453 > 1 and 2 or 1, 2, v447 * 0.58 < v453 and v438 and v438 or v_u_7)
		end
		if v447 > 4 then
			v_u_42(p429, v446 - v434 * 4, v445 - 7, 1, 3, v438)
			v_u_42(p429, v446 + v434, v445 - 9, 1, 4, v438)
			v_u_42(p429, v446, v445 + 2, 1, 1, v_u_7)
		end
		if v444 >= 9 then
			break
		end
		v_u_111(p429, p431 + v441, p432 + 11, 3, v438)
	end
	if not p430.wind and p433 < 0.76 then
		local v454 = 1 - (1 - p433) ^ 3
		for v455 = -4, 4 do
			local v456 = p431 + v455 * 7
			local v457 = v_u_10(((1 - v_u_11(v455) / 5) * 15 + 7) * (1 - p433))
			local v458 = p432 + 11 - v_u_11(v455)
			v_u_42(p429, v456 - 1, v458 - v457, 3, v457, v437)
			v_u_42(p429, v456, v458 - v457 - 2, 1, v457, v438)
			v_u_42(p429, v456, v458 - v457 * 0.45, 1, v457 * 0.5, v_u_7)
			v_u_42(p429, v456 - 1, v458 - v457 - 6, 1, 2, v438)
		end
		v_u_135(p429, p431, p432 + 13, 38 * v454, 5 * v454, 0, 6.283185307179586, 28, 0, v437, v438)
	end
end
local function v_u_475(p460, p461, p462, p463, p464) -- name: braces
	-- upvalues: (copy) v_u_10, (copy) v_u_42, (copy) v_u_65, (copy) v_u_11
	local v465 = p461.key == "thomas" and 1 or -1
	local v466 = p461.wind and p464 and p464 or 1 - p464 * 0.36
	local v467 = p461.l
	local v468 = p461.m
	for v469 = -1, 1, 2 do
		for v470 = 0, 2 do
			local v471 = p462 + v469 * (v470 * 4 + 13 + v_u_10((1 - v466) * 10))
			local v472 = p463 - 11 + v470 * 4
			local _ = 2 - v470 * 0.5
			local v473 = v_u_10((21 - v470 * 4) * v466)
			v_u_42(p460, v471 - 1, v472, 3, v473, v467)
			v_u_42(p460, v471, v472, 1, v473, v468)
			v_u_65(p460, v471, v472, v471 - v469 * 5, v472 - 4, 0, v468)
			if v473 < 4 then
				continue
			end
			v_u_65(p460, v471, v472 + v473, v471 - v469 * 4, v472 + v473 + 4, 0, p461.pal[4])
		end
	end
	if v465 == 1 then
		for v474 = -2, 2 do
			v_u_42(p460, p462 + v474 * 5, p463 + 15 - v_u_11(v474) * 2, 4, 2, v467)
			v_u_42(p460, p462 + v474 * 5, p463 + 14 - v_u_11(v474) * 2, 4, 1, v468)
		end
	end
end
local function v_u_498(p476, p477, p478, p479, p480, p481) -- name: flare
	-- upvalues: (copy) v_u_13, (copy) v_u_12, (copy) v_u_11, (copy) v_u_10, (copy) v_u_22, (copy) v_u_42, (copy) v_u_7
	local _ = p477.dir
	local v482 = p477.l
	local v483 = p477.m
	for v484 = 1, p477.finish and 13 or 8 do
		local v485 = v484 * 2.4 + p477.index * 0.74
		local v486 = (v484 % 5 * 6 + 13) * p481
		local v487 = v_u_13(v485)
		local v488 = v_u_12(v485)
		local v489 = p478 + v487 * v486
		local v490 = p479 + v488 * v486 * 0.78 + 7 * p480 * p480
		if v_u_11(v487) > 0.48 then
			local v491 = v487 > 0 and 1 or -1
			local v492 = v_u_22(1, (v_u_10((1 - p480) * (v484 % 4 + 3))))
			local v493 = v_u_42
			local v494
			if v491 > 0 then
				v494 = v489 - v492 + 1 or v489
			else
				v494 = v489
			end
			v493(p476, v494, v490, v492, 2, v482)
			local v495 = v492 * 0.72
			local v496 = v_u_42
			local v497
			if v491 > 0 then
				v497 = v489 - v495 + 1 or v489
			else
				v497 = v489
			end
			v496(p476, v497, v490, v495, 1, v483)
			v_u_42(p476, v489, v490, 1, 1, v_u_7)
		else
			v_u_42(p476, v489, v490 - 2, 2, 4, v482)
			v_u_42(p476, v489, v490 - 2, 1, 3, v483)
			v_u_42(p476, v489, v490, 1, 1, v_u_7)
		end
	end
end
local function v_u_539(p499, p500, p501, p502, p503, p504, p505, p506) -- name: featured
	-- upvalues: (copy) v_u_459, (copy) v_u_498, (copy) v_u_475, (copy) v_u_171, (copy) v_u_25, (copy) v_u_111, (copy) v_u_239, (copy) v_u_23, (copy) v_u_12, (copy) v_u_65, (copy) v_u_428, (copy) v_u_135, (copy) v_u_13, (copy) v_u_11, (copy) v_u_7, (copy) v_u_42
	local v507 = p500.m
	local v508 = p500.l
	local v509 = p500.d
	local v510 = p500.dir
	local v511 = 1 - (1 - p505) ^ 3
	if p500.key == "enryu" then
		if not p506 then
			v_u_459(p499, p500, p503, p504, p505)
		end
		if not p500.wind and (p505 < 0.54 and p499.used < 345) then
			v_u_498(p499, p500, p503, p504, p505, v511)
		end
		return
	elseif p500.key == "thomas" or p500.key == "gun" then
		v_u_475(p499, p500, p503, p504, p505)
		if not p506 then
			v_u_171(p499, p500, p503, p504, p505)
		end
		return
	elseif p500.key == "ud1_zhuo" and p500.wind then
		local v512 = v_u_25((p505 - 0.15) / 0.85, 0, 1)
		local v513 = v512 * v512 * (3 - v512 * 2)
		if v513 <= 0.02 then
			v_u_111(p499, p501, p502, 3 + p505 * 12, v507)
		else
			local v514 = p501 + (p503 - p501) * v513
			local v515 = p502 + (p504 - p502) * v513
			v_u_239(p499, p500, p501, p502, v514, v515, p505)
			if p499.used < 255 and v513 > 0.24 then
				for v516 = -1, 1, 2 do
					local v517 = p502
					local v518 = p501
					p502 = v517
					p501 = v518
					for v519 = 1, 7 do
						local v520 = v519 / 7
						local v521 = p501 + (v514 - p501) * v520
						local v522 = p502 + (v515 - p502) * v520 + v516 * (v_u_12(v519 * 5 + v_u_23(p505 * 11)) * 6 + 8) * v_u_12(v520 * 3.141592653589793)
						v_u_65(p499, p501, p502, v521, v522, 0, v519 % 2 == 0 and v507 and v507 or p500.pal[4])
						v517 = p502
						p502 = v522
						v518 = p501
						p501 = v521
						p502 = v517
						p501 = v518
					end
				end
			end
		end
	else
		if not p506 then
			return v_u_428(p499, p500, p501, p502, p503, p504, p505)
		end
		if p500.wind then
			local v523 = v_u_25((p505 - 0.22) / 0.78, 0, 1)
			if p505 < 0.43 then
				v_u_111(p499, p501, p502, 3 + 10 * p505, v507)
			end
			if p500.key == "sage" and p500.op ~= "hammer" then
				local v524 = v523 * 2.6 + -2.9
				if v510 < 0 then
					v524 = 3.141592653589793 - v524
				end
				v_u_135(p499, p501 + (p503 - p501) * v523, p502, 19, 19, v524, 1.74 * v510, 18, 0, v508, v507)
				return
			end
			if p500.key == "ud1_tide" and p500.aid then
				for v525 = 1, 4 do
					local v526 = v525 * 3.141592653589793 * 0.5 + p505 * 2
					v_u_111(p499, p503 - 13 * v510 + v_u_13(v526) * 27, p504 - 4 + v_u_12(v526) * 14, 3, v507)
				end
				return
			end
			if v509 == "mark" or v509 == "seal" then
				v_u_171(p499, p500, p503, p504, p505)
				return
			end
			if v509 == "fist" or v509 == "cut" then
				for v527 = -3, 3 do
					local v528 = p501 + (p503 - p501) * v523 * v527 * v527 * 0.09
					local v529 = p502 + v527 * 4
					local v530 = 22 - v_u_11(v527) * 5
					local v531
					if v527 == 0 then
						v531 = v_u_7 or v507
					else
						v531 = v507
					end
					local v532 = v_u_42
					if v510 > 0 then
						v528 = v528 - v530 + 1 or v528
					end
					v532(p499, v528, v529, v530, 1, v531)
				end
				return
			end
			if v509 == "wing" then
				for v533 = 1, 6 do
					local v534 = v_u_25(v523 + v_u_12(p505 * 5 + v533) * 0.08, 0, 1)
					v_u_42(p499, p501 + (p503 - p501) * v534, p502 + (p504 - p502) * v534 - v_u_12(3.141592653589793 * v534) * 28 + v533 * 3, 2, 1, v533 % 2 == 0 and v507 and v507 or v_u_7)
				end
				return
			end
		else
			if p500.aid then
				for v535 = 1, 4 do
					local v536 = v535 * 1.571 + p505 * 2.2
					v_u_111(p499, p503 + v_u_13(v536) * 18, p504 + v_u_12(v536) * 7 - 15 * v511, 3, v507)
				end
				return
			end
			if p505 < 0.28 then
				v_u_111(p499, p503, p504, 10 - 18 * p505, v507)
			end
			if p505 < 0.67 then
				v_u_498(p499, p500, p503, p504, p505, v511)
			end
			if v509 == "bolt" and p505 < 0.61 then
				for v537 = -1, 1, 2 do
					local v538 = p503 + v537 * (13 + v511 * 13)
					v_u_65(p499, p503, p504, v538, p504 + v537 * 11, 0, v507)
					v_u_65(p499, v538, p504 + v537 * 11, v538 - v537 * 5, p504 + v537 * 17, 0, v_u_7)
					v_u_65(p499, v538 - v537 * 5, p504 + v537 * 17, v538 + v537 * 9, p504 + v537 * 29, 0, v508)
				end
			end
		end
		return
	end
end
local function v_u_553(p540, p541, p542, p543, p544, p545) -- name: accent
	local v546 = p540.c
	local v547 = v546.p.settings
	local v548 = v546.b.speed or 1
	if v547.sfx and (not v546.b.paused and (not p544 or v548 < 3)) then
		local v549 = p543[2]
		local v550 = v549 .. (p544 and "cast" or (p542.finish and "end" or "hit"))
		local v551
		if v549 == "lance" then
			v551 = p544 and "lance0" or (p542.finish and "lance2" or "lance1")
		else
			v551 = v549 == "clock" and (p544 and "glasspass" or "clock") or (p545 and (not p544 and (p542.op == "ward" or p542.op == "guard")) and "glasshit" or v550)
		end
		local v552 = (p542.awake and 0.95 or 1.04) + 0.045 * (v548 - 1)
		if v546.audio:Accent(v551, (p544 and 0.31 or (p542.finish and 0.78 or 0.55)) / math.sqrt(v548), v552, p544 and 1 or 3) then
			p541.plays = p541.plays + 1
		end
	end
end
function v3.Event(p554, p555, p556) -- name: Event
	-- upvalues: (copy) v_u_16, (copy) v_u_1, (copy) v_u_2, (copy) v_u_85, (copy) v_u_553, (copy) v_u_86, (copy) v_u_84
	if p555.kind == "team_start" then
		if p554.c.p.settings.fx then
			v_u_16(p554)
			if v_u_1.Rank(p555.link) then
				v_u_1.Prime(p554)
			end
		end
		return
	else
		local v557 = p554.unitMap[p555.a]
		if v557 and v_u_2[v557.key] then
			local v558 = v_u_2[v557.key]
			local v559 = v_u_16(p554)
			local v560 = p555.kind == "team_wind"
			local v561 = v_u_85[p555.op]
			local v562 = v558[1]
			local v563 = p555.op == "hammer" and "hammer" or (v561 and v562 == "fist" and "wall" or v562)
			if not v560 then
				v559.contacts = v559.contacts + 1
			end
			if not p556 then
				v_u_553(p554, v559, p555, v558, v560, v561)
			end
			if p554.c.p.settings.fx then
				local v564 = v560 and p555.span or (p555.finish and 0.5 or 0.34)
				local v565 = p555.time
				local v566 = not v560 and (v_u_1.Rank(p555.link) and (not p555.finish and (v563 == "ice" or v563 == "jaw"))) and (v563 == "ice" and 0.57 or 0.44) or v564
				if v560 then
					local v567 = v559.motions
					local v568 = p555.a
					local v569 = {
						["at"] = v565,
						["target"] = p555.t,
						["span"] = v566,
						["op"] = p555.op
					}
					local v570 = v_u_86[v563]
					if v570 then
						v570 = not v561
					end
					v569.close = v570
					v567[v568] = v569
				end
				if not p556 then
					local v571 = p555.targets or { p555.t }
					local v572 = #v571
					for v573 = math.min(v572, 6), 1, -1 do
						local v574 = v571[v573]
						if #v559.list >= 14 then
							table.remove(v559.list, 1)
						end
						local v575 = v559.list
						local v576 = {
							["a"] = p555.a,
							["t"] = v574,
							["op"] = p555.op,
							["d"] = v563,
							["key"] = v557.key,
							["rank"] = v_u_1.Rank(p555.link),
							["pal"] = v_u_84[v557.key],
							["m"] = v558[3],
							["l"] = v558[4],
							["aid"] = v561,
							["dir"] = v557.side == 1 and 1 or -1,
							["wind"] = v560,
							["secondary"] = v573 > 1,
							["index"] = p555.beat,
							["aw"] = p555.awake,
							["at"] = v565,
							["span"] = v566
						}
						local v577 = p555.finish
						if v577 then
							v577 = v573 == 1
						end
						v576.finish = v577
						table.insert(v575, v576)
					end
				end
			else
				return
			end
		else
			return
		end
	end
end
function v3.Pose(p578, p579, p580, p581, p582) -- name: Pose
	-- upvalues: (copy) v_u_10
	local v583 = p578.teamPixels
	local v584
	if v583 then
		v584 = v583.motions[p579.id]
	else
		v584 = v583
	end
	if not v584 or (p579.hp <= 0 or not p578.c.p.settings.fx) then
		return p579, p580, p581, p582
	end
	local v585 = p578.clock - v584.at
	if v585 < 0 or v584.span + 0.24 < v585 then
		v583.motions[p579.id] = nil
		return p579, p580, p581, p582
	end
	if p579.pose == "special" and (p579.key == "hanislat" or (p579.key == "yurnet" or (p579.key == "jinhyeok" or (p579.key == "frey" or p579.key == "kangwoo")))) then
		return p579, p580, p581, p582
	end
	if p579.pose == "special" and p582 < 1.15 then
		return p579, p580, p581, p582
	end
	local v586 = table.clone(p579)
	v586.pose = "attack"
	v586.target = v584.target
	v586.poseAt = v584.at
	local v587 = v585 / v584.span
	local v588 = math.min(1, v587)
	local v589, v590, v591, v592, v593, v594, v595
	if v585 > v584.span then
		v599 = 1 - ((v585 - v584.span) / 0.24) ^ 1.2
		v600 = p579.side == 1 and 1 or -1
		if v584.close then
			v589, v590 = p578:Point(v584.target, true)
			v591 = p580 + v_u_10((v589 - v600 * 82 - p580) * v599)
			v592 = (v590 - p581) * v599
			v593 = v599 * 3.141592653589793
			p581 = p581 + v_u_10(v592 - math.sin(v593) * 15)
		else
			v591 = p580 + v600 * v_u_10(9 * v599)
		end
		v601 = v588 * 0.31
		v602 = v585 - v584.span
		v603 = v601 + math.max(0, v602)
		if p579.key == "sage" and (v584.close and v584.op ~= "hammer") then
			v586.renewalCount = 3
			v594 = v588 * 0.56
			v595 = v585 - v584.span
			v603 = v594 + math.max(0, v595)
		end
		return v586, v591, p581, v603
	end
	local v596 = v588 * 1.15
	local v597 = math.min(1, v596) ^ 2
	local v598 = v588 * 1.15
	local v599 = v597 * (3 - math.min(1, v598) * 2)
	if v599 then
		v600 = p579.side == 1 and 1 or -1
		if v584.close then
			v589, v590 = p578:Point(v584.target, true)
			v591 = p580 + v_u_10((v589 - v600 * 82 - p580) * v599)
			v592 = (v590 - p581) * v599
			v593 = v599 * 3.141592653589793
			p581 = p581 + v_u_10(v592 - math.sin(v593) * 15)
		else
			v591 = p580 + v600 * v_u_10(9 * v599)
		end
		v601 = v588 * 0.31
		v602 = v585 - v584.span
		v603 = v601 + math.max(0, v602)
		if p579.key == "sage" and (v584.close and v584.op ~= "hammer") then
			v586.renewalCount = 3
			v594 = v588 * 0.56
			v595 = v585 - v584.span
			v603 = v594 + math.max(0, v595)
		end
		return v586, v591, p581, v603
	end
	v599 = 1 - ((v585 - v584.span) / 0.24) ^ 1.2
	local v600 = p579.side == 1 and 1 or -1
	if v584.close then
		v589, v590 = p578:Point(v584.target, true)
		v591 = p580 + v_u_10((v589 - v600 * 82 - p580) * v599)
		v592 = (v590 - p581) * v599
		v593 = v599 * 3.141592653589793
		p581 = p581 + v_u_10(v592 - math.sin(v593) * 15)
	else
		v591 = p580 + v600 * v_u_10(9 * v599)
	end
	local v601 = v588 * 0.31
	local v602 = v585 - v584.span
	local v603 = v601 + math.max(0, v602)
	if p579.key == "sage" and (v584.close and v584.op ~= "hammer") then
		v586.renewalCount = 3
		v594 = v588 * 0.56
		v595 = v585 - v584.span
		v603 = v594 + math.max(0, v595)
	end
	return v586, v591, p581, v603
end
function v3.Draw(p604, p605) -- name: Draw
	-- upvalues: (copy) v_u_1, (copy) v_u_539, (copy) v_u_428
	local v606 = p604.teamPixels
	if v606 then
		if not p605 then
			local v607 = v606.list
			table.clear(v607)
			local v608 = v606.motions
			table.clear(v608)
		end
		if #v606.list ~= 0 or v606.last ~= 0 then
			local v609 = v606.used
			v606.used = 0
			for v610 = #v606.list, 1, -1 do
				local v611 = v606.list[v610]
				local v612 = (p604.clock - v611.at) / v611.span
				local v613 = p604.unitMap[v611.a]
				if v612 >= 1 or (not v613 or v611.wind and v613.hp <= 0) or not p604.unitMap[v611.t] then
					table.remove(v606.list, v610)
				else
					if v612 < 0 then
						continue
					end
					local v614, v615 = p604:Point(v611.a)
					local v616, v617 = p604:Point(v611.t)
					local v618 = v611.rank
					if v618 then
						v618 = not v611.secondary
					end
					local v619
					if v618 then
						v619 = v_u_1.Draw(p604, v606, v611, v612)
					else
						v619 = v618
					end
					if v611.aid and (not v619 or v611.key == "ud1_tide") then
						v617 = v617 + 22
						v616 = v616 + v611.dir * 41
					end
					if v619 and v606.used > 140 then
						continue
					end
					if v618 and v606.used < 138 then
						v_u_539(v606, v611, (v614 + v611.dir * 28) / 3.125, (v615 - 8) / 3.125, v616 / 3.125, v617 / 3.125, v612, v619)
					else
						v_u_428(v606, v611, (v614 + v611.dir * 28) / 3.125, (v615 - 8) / 3.125, v616 / 3.125, v617 / 3.125, v612)
					end
				end
			end
			v_u_1.Finish(v606)
			for v620 = v606.used + 1, v609 do
				v606.pool[v620].Visible = false
			end
			local v621 = v606.maxBits
			local v622 = v606.used
			v606.maxBits = math.max(v621, v622)
			v606.last = #v606.list
			local v623 = v606.peak
			local v624 = v606.last
			v606.peak = math.max(v623, v624)
		end
	else
		return
	end
end
return v3
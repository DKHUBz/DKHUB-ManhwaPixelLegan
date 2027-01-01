-- Path : ReplicatedStorage.ManhwaPixel.BossFX
local v_u_1 = require(script.Parent.SkillSockets)
local v_u_2 = require(script.Parent.BossAct)
local v_u_3 = require(script.Parent.BossV02)
local v_u_4 = {}
v_u_4.__index = v_u_4
local v_u_5 = math.sin
local v_u_6 = math.cos
local v_u_7 = math.rad
local v_u_8 = math.round
local v_u_9 = math.abs
local v_u_10 = math.clamp
local v_u_11 = Color3.fromHex("fffde9")
local v_u_12 = Color3.fromHex("110e22")
local function v16(p13, p14, p15) -- name: palette
	return { Color3.fromHex(p13), Color3.fromHex(p14), Color3.fromHex(p15) }
end
local v_u_17 = {
	["amethyst"] = v16("3d1b7a", "ab6dfa", "e6e3ff"),
	["lantern"] = v16("104067", "21c6cd", "cefff6"),
	["rose"] = v16("651058", "ef36bf", "ffd1fd"),
	["fire"] = v16("8e1948", "ff7221", "ffed71"),
	["water"] = v16("272295", "2cafff", "93fffc"),
	["nature"] = v16("094760", "1ae398", "d2ff65"),
	["dark"] = v16("451778", "ae49f5", "ffabfa"),
	["light"] = v16("a7460f", "ffbc23", "fffdbb"),
	["frost"] = v16("27419f", "8bd5ff", "e8ffff"),
	["brass"] = v16("663035", "f29937", "ffdf84"),
	["poison"] = v16("393457", "7bbf3e", "d8ff76"),
	["steel"] = v16("54165d", "de427e", "ffc477"),
	["night"] = v16("202a81", "6a64ff", "75efff")
}
local v_u_18 = {
	{
		"cut",
		"steel",
		3,
		-34,
		10
	},
	{
		"claw",
		"frost",
		3,
		24,
		26
	},
	{
		"cut",
		"brass",
		2,
		54,
		3
	},
	{
		"claw",
		"frost",
		3,
		-19,
		26
	},
	{
		"crush",
		"fire",
		5,
		20,
		16
	},
	{
		"tide",
		"water",
		3,
		12,
		20
	},
	{
		"cut",
		"steel",
		2,
		-35,
		3
	},
	{
		"beam",
		"fire",
		4,
		-6,
		27
	},
	{
		"root",
		"nature",
		5,
		46,
		21
	},
	{
		"crush",
		"brass",
		4,
		0,
		16
	},
	{
		"rain",
		"night",
		5,
		-24,
		11
	},
	{
		"sun",
		"light",
		7,
		0,
		29
	},
	{
		"bolt",
		"night",
		3,
		17,
		9
	},
	{
		"bell",
		"brass",
		3,
		0,
		30
	},
	{
		"rain",
		"fire",
		5,
		-25,
		40
	},
	{
		"void",
		"dark",
		3,
		-30,
		19
	},
	{
		"cut",
		"steel",
		2,
		29,
		3
	},
	{
		"beam",
		"night",
		3,
		0,
		11
	},
	{
		"claw",
		"fire",
		2,
		-30,
		27
	},
	{
		"rain",
		"fire",
		3,
		24,
		40
	},
	{
		"cut",
		"frost",
		2,
		-16,
		19
	},
	{
		"crush",
		"frost",
		5,
		0,
		17
	},
	{
		"void",
		"night",
		4,
		35,
		1
	},
	{
		"wing",
		"fire",
		3,
		-8,
		14
	},
	{
		"root",
		"nature",
		5,
		90,
		12
	},
	{
		"root",
		"poison",
		3,
		-20,
		21
	},
	{
		"beam",
		"brass",
		3,
		0,
		11
	},
	{
		"crush",
		"brass",
		3,
		15,
		17
	},
	{
		"tide",
		"water",
		2,
		-22,
		15
	},
	{
		"tide",
		"night",
		3,
		16,
		20
	},
	{
		"rain",
		"frost",
		4,
		-36,
		11
	},
	{
		"sun",
		"light",
		4,
		-12,
		10
	},
	{
		"tide",
		"nature",
		3,
		6,
		14
	},
	{
		"claw",
		"fire",
		3,
		-25,
		27
	},
	{
		"wing",
		"fire",
		3,
		23,
		14
	},
	{
		"void",
		"dark",
		4,
		0,
		32
	},
	{
		"wing",
		"fire",
		5,
		0,
		40
	},
	{
		"tide",
		"water",
		4,
		-11,
		20
	},
	{
		"root",
		"nature",
		6,
		0,
		21
	},
	{
		"sun",
		"light",
		6,
		0,
		29
	},
	{
		"claw",
		"dark",
		3,
		28,
		26
	},
	{
		"rain",
		"brass",
		4,
		0,
		17
	},
	{
		"crush",
		"light",
		2,
		19,
		16
	},
	{
		"root",
		"poison",
		4,
		42,
		21
	},
	{
		"root",
		"nature",
		5,
		36,
		12
	},
	{
		"sting",
		"brass",
		3,
		-16,
		10
	},
	{
		"cut",
		"frost",
		3,
		-41,
		3
	},
	{
		"void",
		"dark",
		6,
		19,
		19
	}
}
local v_u_19 = {
	{
		"crush",
		"brass",
		5,
		42,
		16
	},
	{
		"claw",
		"night",
		3,
		31,
		26
	},
	{
		"tide",
		"water",
		3,
		-12,
		20
	},
	{
		"rain",
		"fire",
		4,
		32,
		40
	},
	{
		"bolt",
		"water",
		4,
		19,
		9
	},
	{
		"root",
		"poison",
		5,
		-31,
		21
	},
	{
		"claw",
		"frost",
		4,
		24,
		26
	},
	{
		"cut",
		"dark",
		3,
		-22,
		3
	},
	{
		"sun",
		"light",
		6,
		12,
		24
	},
	{
		"void",
		"night",
		3,
		0,
		32
	}
}
local v_u_20 = {
	"tide",
	"night",
	5,
	9,
	20
}
local v_u_21 = {
	"sun",
	"fire",
	8,
	32,
	28
}
function v_u_4.new(p22, p23, p24) -- name: new
	-- upvalues: (copy) v_u_4
	local v25 = v_u_4
	return setmetatable({
		["parent"] = nil,
		["point"] = nil,
		["view"] = nil,
		["pool"] = nil,
		["used"] = 0,
		["casts"] = nil,
		["hits"] = nil,
		["parent"] = p22,
		["point"] = p23,
		["view"] = p24,
		["pool"] = {},
		["casts"] = {},
		["hits"] = {}
	}, v25)
end
local function v_u_47(p26, p27, p28, p29, p30, p31, p32, p33, p34, p35) -- name: cel
	-- upvalues: (copy) v_u_8, (copy) v_u_10
	if p34 > 0.025 and (p30 >= 1 and (p31 >= 1 and p26.used < p26.limit)) then
		if p26.scale then
			local v36 = p26.scale
			p30 = p30 * v36
			p31 = p31 * v36
		end
		local v37 = p26.used + 1
		p26.used = v37
		local v38 = p26.pool[v37]
		if not v38 then
			v38 = Instance.new("ImageLabel")
			v38.Name = "BossPixel" .. v37
			v38.AnchorPoint = Vector2.new(0.5, 0.5)
			v38.ResampleMode = Enum.ResamplerMode.Pixelated
			v38.Image = "rbxassetid://140006267397867"
			v38.ImageRectSize = Vector2.new(126, 126)
			v38.BorderSizePixel = 0
			v38.BackgroundTransparency = 1
			v38.Visible = false
			v38.Parent = p26.parent
			p26.pool[v37] = v38
		end
		if p27 >= 32 then
			local v39 = p26.clock * 21
			p27 = p27 + math.floor(v39) % 8
		end
		local v40 = Vector2.new
		local v41 = p27 % 8 * 128 + 1
		local v42 = p27 / 8
		v38.ImageRectOffset = v40(v41, math.floor(v42) * 128 + 1)
		v38.Position = UDim2.fromOffset(v_u_8(p28 * 0.5) * 2, v_u_8(p29 * 0.5) * 2)
		local v43 = UDim2.fromOffset
		local v44 = v_u_8(p30 * 0.5) * 2
		local v45 = math.max(2, v44)
		local v46 = v_u_8(p31 * 0.5) * 2
		v38.Size = v43(v45, (math.max(2, v46)))
		v38.Rotation = v_u_8(p32)
		v38.ImageColor3 = p33
		v38.ImageTransparency = 1 - v_u_10(p34, 0, 1)
		v38.ZIndex = (p26.depth or 144) + p35
		v38.Visible = true
	end
end
local function v_u_65(p48, p49, p50, p51, p52, p53, p54, p55, p56) -- name: ray
	-- upvalues: (copy) v_u_47, (copy) v_u_12
	local v57 = p52 - p50
	local v58 = p53 - p51
	local v59 = v57 * v57 + v58 * v58
	local v60 = math.sqrt(v59)
	if v60 >= 5 then
		local v61 = math.atan2(v58, v57)
		local v62 = math.deg(v61)
		local v63 = (p50 + p52) * 0.5
		local v64 = (p51 + p53) * 0.5
		v_u_47(p48, p49, v63, v64, v60 * 1.08, p54 * 1.5, v62, v_u_12, p56 * 0.87, 1)
		v_u_47(p48, p49, v63, v64, v60 * 1.05, p54, v62, p55[2], p56, 2)
		v_u_47(p48, p49, v63, v64, v60, p54 * 0.48, v62, p55[3], p56, 3)
	end
end
local function v_u_75(p66, p67, p68, p69, p70, p71, p72, p73, p74) -- name: crest
	-- upvalues: (copy) v_u_47, (copy) v_u_12
	v_u_47(p66, p67, p68, p69, p70 * 1.12, p71 * 1.12, p72, v_u_12, p74 * 0.86, 1)
	v_u_47(p66, p67, p68, p69, p70, p71, p72, p73[2], p74, 2)
	v_u_47(p66, p67, p68, p69 - 2, p70 * 0.79, p71 * 0.76, p72, p73[3], p74, 3)
end
local function v_u_83(p76, p77, p78, p79, p80, p81, p82) -- name: flare
	-- upvalues: (copy) v_u_47, (copy) v_u_11
	v_u_47(p76, 0, p77, p78, p79 * 1.54, p79 * 1.3, 0, p80[2], p81 * 0.75, 2)
	v_u_47(p76, 1, p77, p78, p79, p79 * 0.45, p82, p80[3], p81, 5)
	v_u_47(p76, 1, p77, p78, p79 * 0.6, p79 * 0.29, p82 + 90, v_u_11, p81, 6)
end
local function v_u_94(p84, p85, p86) -- name: source
	-- upvalues: (copy) v_u_1
	local v87 = p84.view(p85)
	if v87 and (v87.x and (v87.data.hp or 0) > 0) then
		local v88, v89, v90 = v_u_1.Point(v87, p86[1] == "beam" and "mouth" or "weapon")
		if not v90 then
			local v91 = v87.bodyHeight or 175
			local v92 = v87.x
			local v93 = v91 * 0.52
			v88 = v92 - math.max(71, v93)
			v89 = v87.y - v91 * 0.45
		end
		return v88, v89
	end
end
local function v_u_114(p95, p96, p97, p98, p99, p100, p101) -- name: focus
	-- upvalues: (copy) v_u_17, (copy) v_u_5, (copy) v_u_47, (copy) v_u_12, (copy) v_u_6, (copy) v_u_7, (copy) v_u_75, (copy) v_u_83
	local v102 = v_u_17[p96[2]]
	local v103 = (p101 and 92 or 65) * (1 - 0.47 * p100) + v_u_5(11 * p99) * 6
	local v104 = p99 * 110 + p96[4]
	local v105 = p95.small and 3 or p96[3]
	v_u_47(p95, 0, p97, p98, v103 * 2.8, v103 * 2.8, 0, v102[2], 0.52, 0)
	v_u_47(p95, 5, p97, p98, v103 * 1.83, v103 * 1.83, 0, v_u_12, 0.9, 1)
	v_u_47(p95, 5, p97, p98, v103 * 1.76, v103 * 1.76, 0, v102[3], 0.85, 2)
	if p101 then
		if not p95.small then
			for v106 = 1, 3 do
				local v107 = 1 - (p99 * 0.93 + v106 / 3) % 1
				v_u_47(p95, 5, p97 - 14 - v107 * 90, p98, 63 + 238 * v107, 43 + 222 * v107, v104, v102[2], v_u_5(v107 * 3.141592653589793) * 0.72, 1)
			end
		end
		v_u_47(p95, 30, p97, p98, v103 * 2.38, v103 * 2.38, -v104, v102[2], 0.86, 2)
		v_u_47(p95, 4, p97, p98, v103 * 1.57, v103 * 1.57, v104, v102[3], 0.73, 3)
	end
	for v108 = 1, v105 do
		local v109 = v104 + v108 * 360 / v105
		local v110 = v103 * (v_u_5(5 * p99 + v108 * 2) * 0.29 + 1.1)
		local v111 = (p101 and 64 or 41) * (v_u_6(p99 * 6 + v108) * 0.28 + 1)
		local v112 = p97 + v_u_6((v_u_7(v109))) * v110
		local v113 = p98 + v_u_5((v_u_7(v109))) * v110
		v_u_47(p95, 11, v112, v113, v111 * 1.15, 26, v109, v_u_12, 0.94, 2)
		v_u_47(p95, 11, v112, v113, v111, 16, v109, v108 % 2 == 0 and v102[2] or v102[3], 1, 3)
	end
	v_u_75(p95, p96[5], p97, p98, v103 * 1.28, v103 * 1.28, p96[4] + v_u_5(p99 * 5) * 18, v102, 0.92)
	v_u_83(p95, p97, p98, 36 + 74 * p100 ^ 3, v102, 0.94, v104)
end
local function v_u_159(p115, p116, p117, p118, p119, p120, p121, p122) -- name: deliver
	-- upvalues: (copy) v_u_10, (copy) v_u_7, (copy) v_u_5, (copy) v_u_9, (copy) v_u_65, (copy) v_u_6, (copy) v_u_75, (copy) v_u_47, (copy) v_u_83
	local v123 = p116.meta
	local v124 = v123[1]
	local v125 = p119 < p117 and -1 or 1
	local v126 = p121 * p121
	local v127 = p117 + (p119 - p117) * v126
	local v128 = p118 + (p120 - p118) * v126
	local v129 = 4 * p121 * (1 - p121)
	local v130 = v_u_10(v129 * 2.4, 0, 1)
	local v131 = v123[4]
	local v132 = v123[3]
	if v124 == "rain" or (v124 == "bolt" or v124 == "sun") then
		local v133 = p115.small and 3 or math.min(v132, 5)
		for v134 = 1, v133 do
			local v135 = v134 - (v133 + 1) * 0.5
			local v136 = p119 + v135 * 46 + v_u_5((v_u_7(v131))) * 102
			local v137 = p120 - 198 - v_u_9(v135) * 19
			local v138 = v_u_10(v126 * 1.15 - v_u_9(v135) * 0.07, 0, 1)
			local v139 = p119 + v135 * 26
			local v140 = p120 + v_u_9(v135) * 7
			local v141 = v136 + (v139 - v136) * v138
			local v142 = v137 + (v140 - v137) * v138
			if v124 == "bolt" then
				v_u_65(p115, 9, v136, v137, v141, v142, 60, p122, v130)
			else
				local v143 = 47 + 83 * v126
				local v144 = v140 - v137
				local v145 = v139 - v136
				local v146 = math.atan2(v144, v145)
				v_u_65(p115, v124 == "rain" and (v123[5] or 17) or 17, v141 - v_u_6(v146) * v143, v142 - v_u_5(v146) * v143, v141, v142, v124 == "sun" and 28 or 61, p122, v130)
			end
		end
	elseif v124 == "root" then
		for v147 = -1, 1 do
			v_u_75(p115, 21, p119 + v147 * 53, p120 + 72 - 49 * v126, 116, 34 + 136 * v126, v147 * 21, p122, v130)
		end
	elseif v124 == "cut" or (v124 == "claw" or v124 == "sting") then
		local v148 = v125 == -1 and 1 or -1
		local v149 = v_u_6((v_u_7(v131))) * v148
		local v150 = v_u_5((v_u_7(v131)))
		for v151 = -1, 1 do
			local v152 = (v124 == "sting" and 176 or 119) * (1 - v_u_9(v151) * 0.22)
			local v153 = v127 + v151 * v150 * 26
			local v154 = v128 - v151 * v149 * 26
			v_u_65(p115, v124 == "sting" and 10 or 3, v153 + v149 * v152, v154 + v150 * v152, v153 - v149 * v152, v154 - v150 * v152, 83, p122, v130)
		end
	elseif v124 == "crush" or v124 == "bell" then
		local v155 = p120 - 180 * (1 - v126)
		v_u_75(p115, v123[5], p119, v155, 138 + 68 * v126, 130 + 64 * v126, v131 + 104 * p121, p122, v130)
		v_u_47(p115, 5, p119, p120 + 61, 100 + 150 * p121, 26 + 40 * p121, 0, p122[3], v130, 4)
	elseif v124 == "beam" or v124 == "tide" then
		v_u_65(p115, v124 == "beam" and 48 or 19, p117, p118, v127, v128, v_u_5(3.141592653589793 * p121) * 57 + 72, p122, v130)
		v_u_75(p115, v123[5], v127, v128, 120, 110, v125 * (112 + 70 * v126), p122, v130)
	else
		for v156 = -1, 1 do
			local v157 = v156 * (44 + 104 * v129)
			local v158 = v125 * (v156 * 46 + (v124 == "void" and (290 * v126 or 0) or 0))
			v_u_75(p115, v124 == "wing" and 14 or 19, v127, v128 + v157, 148, 92, v158, p122, v130)
		end
	end
	if v124 ~= "rain" and (v124 ~= "sun" and (v124 ~= "root" and (v124 ~= "bolt" and (v124 ~= "crush" and v124 ~= "bell")))) then
		v_u_83(p115, v127, v128, 82, p122, v130, 0)
	end
end
local function v_u_207(p160, p161, p162) -- name: impact
	-- upvalues: (copy) v_u_17, (copy) v_u_83, (copy) v_u_47, (copy) v_u_10, (copy) v_u_7, (copy) v_u_6, (copy) v_u_5, (copy) v_u_65, (copy) v_u_75, (copy) v_u_12, (copy) v_u_9, (copy) v_u_11
	if p161.guard then
		local v163 = 1 - p162 / p161.duration
		local v164 = v_u_17[p161.guard[6]]
		v_u_83(p160, p161.x, p161.y, (p161.big and 166 or 91) * v163, v164, v163, 17)
		v_u_47(p160, 1, p161.x, p161.y, (p161.big and 172 or 73) * v163, 35, 58, v164[3], v163, 5)
		return
	end
	local v165 = p161.meta
	local v166 = v165[1]
	local v167 = v_u_17[v165[2]]
	local v168 = p161.big
	local v169 = v_u_10(p162 / p161.duration, 0, 1)
	local v170 = 1 - (1 - v_u_10(v169, 0, 1)) ^ 3
	local v171 = 1 - v169 * v169
	local v172 = (v168 and (p161.ult and 216 or 178) or 77) * (p161.primary and 1 or 0.66)
	local v173 = v172 * (0.35 + 0.65 * v170)
	local v174 = p161.x
	local v175 = p161.y
	local v176 = v165[4]
	v_u_83(p160, v174, v175, v172 * (1 - v169) * 1.24, v167, v171, v176)
	if not (v168 and p161.primary) then
		v_u_47(p160, 16, v174, v175, v173 * 1.82, v173 * 1.55, v176, v167[2], v171 * 0.84, 2)
		v_u_47(p160, v165[5], v174, v175, v173 * 1.36, v173 * 1.24, v176 + 62 * v170, v167[3], v171, 3)
		return
	end
	local v177, v178, v179, v180, v181
	if v166 == "cut" or (v166 == "claw" or v166 == "sting") then
		for v182 = -1, 1 do
			local v183, v184, v185, v186, v187
			if v166 == "cut" then
				v183 = v182 == 0 and -v176
				if v183 then
					v184 = v_u_6((v_u_7(v183))) * v173
					v185 = v_u_5((v_u_7(v183))) * v173
					v186 = v174 - v182 * v185 * 0.23
					v187 = v175 + v182 * v184 * 0.23
					v_u_65(p160, v182 == 0 and 2 or 10, v186 - v184, v187 - v185, v186 + v184, v187 + v185, (v182 == 0 and 71 or 45) * (1 - v169 * 0.7), v167, v171)
				elseif v176 then
					v183 = v176
					v184 = v_u_6((v_u_7(v183))) * v173
					v185 = v_u_5((v_u_7(v183))) * v173
					v186 = v174 - v182 * v185 * 0.23
					v187 = v175 + v182 * v184 * 0.23
					v_u_65(p160, v182 == 0 and 2 or 10, v186 - v184, v187 - v185, v186 + v184, v187 + v185, (v182 == 0 and 71 or 45) * (1 - v169 * 0.7), v167, v171)
				else
					v183 = v176 - 28
					v184 = v_u_6((v_u_7(v183))) * v173
					v185 = v_u_5((v_u_7(v183))) * v173
					v186 = v174 - v182 * v185 * 0.23
					v187 = v175 + v182 * v184 * 0.23
					v_u_65(p160, v182 == 0 and 2 or 10, v186 - v184, v187 - v185, v186 + v184, v187 + v185, (v182 == 0 and 71 or 45) * (1 - v169 * 0.7), v167, v171)
				end
			else
				v183 = v176 - 28
				v184 = v_u_6((v_u_7(v183))) * v173
				v185 = v_u_5((v_u_7(v183))) * v173
				v186 = v174 - v182 * v185 * 0.23
				v187 = v175 + v182 * v184 * 0.23
				v_u_65(p160, v182 == 0 and 2 or 10, v186 - v184, v187 - v185, v186 + v184, v187 + v185, (v182 == 0 and 71 or 45) * (1 - v169 * 0.7), v167, v171)
			end
		end
		v_u_47(p160, 56, v174, v175, v173 * 1.67, v173 * 1.46, v176 + v170 * 110, v167[3], v171, 4)
		if not p160.small then
			for v206 = 1, p161.ult and 12 or 7 do
				v177 = v206 * 2.4 + v_u_7(v176)
				v178 = v173 * (v206 * 71 % 17 / 24 + 0.65)
				v179 = v174 + v_u_6(v177) * v178
				v180 = v175 + v_u_5(v177) * v178 * 0.73 + v169 * 57 * v169
				v181 = v206 * 21 % 31 * (1 - v169) + 10
				v_u_47(p160, 11, v179, v180, v181 * 1.18, 17, math.deg(v177) + v169 * 21, v_u_12, v171, 4)
				v_u_47(p160, 11, v179, v180, v181, 11, math.deg(v177) + v169 * 21, v206 % 3 == 0 and v_u_11 or v167[3], v171, 5)
			end
		end
	else
		if v166 == "tide" or v166 == "void" then
			for v189 = 1, v165[3] do
				local v190 = v189 * 360 / v165[3] + 123 * v170
				local v191 = v173 * (v166 == "void" and ((1 - v169) * 0.54 or 0.49) or 0.49)
				v_u_75(p160, v166 == "void" and 19 or 20, v174 + v191 * v_u_6((v_u_7(v190))), v175 + 0.74 * v191 * v_u_5((v_u_7(v190))), v173, v173, v190 + 41, v167, v171)
			end
			if v166 == "void" then
				v_u_47(p160, 32, v174, v175, v173, v173, -100 * v170, v_u_12, v171, 3)
			end
		elseif v166 == "crush" or (v166 == "root" or v166 == "bell") then
			local v192 = v175 + 56
			v_u_47(p160, 5, v174, v192, v173 * 2.57, v173 * 0.61, 0, v167[3], v171, 4)
			for v193 = -2, 2 do
				local v194 = v193 * v173 * 0.37
				if v166 == "bell" then
					v_u_47(p160, 5, v174, v175, v173 * (v193 * 0.26 + 1.5), v173 * (v193 * 0.26 + 1.5), 0, v193 % 2 == 0 and v167[3] or v167[2], v171, 3)
				else
					local v195 = (1 - v_u_9(v193) * 0.18) * v173 * 1.39
					v_u_65(p160, v166 == "crush" and 11 or 21, v174 + v194 * 0.72, v192, v174 + v194 * 1.31, v192 - v195, 64, v167, v171)
				end
			end
		elseif v166 == "wing" or v166 == "beam" then
			for v196 = -1, 1, 2 do
				for v197 = 1, 3 do
					local v198 = -(1 - v197 * 0.25) * v173
					local v199 = v196 * v173 * (1.27 - v197 * 0.21)
					v_u_65(p160, v166 == "wing" and 14 or 17, v174, v175 + v173 * 0.32, v174 + v199, v175 + v198, v173 * 0.42, v167, v171)
				end
			end
			v_u_47(p160, 40, v174, v175 - 38 * v170, v173, v173 * 1.6, 0, v167[2], v171, 3)
		else
			local v200 = v165[3]
			local v201 = math.min(6, v200)
			for v202 = 1, v201 do
				local v203 = v_u_7(v202 * 360 / v201 + v176 + 31 * v170)
				local v204 = v_u_6(v203) * v173
				local v205 = v_u_5(v203) * v173
				v_u_65(p160, v166 == "bolt" and 9 or 11, v174 + v204 * 0.24, v175 + v205 * 0.24, v174 + v204, v175 + v205, 48, v167, v171)
			end
			if v166 == "sun" then
				v_u_75(p160, v165[5], v174, v175 - v173 * 0.47, v173, v173 * 0.62, 0, v167, v171)
			end
		end
		if not p160.small then
			for v206 = 1, p161.ult and 12 or 7 do
				v177 = v206 * 2.4 + v_u_7(v176)
				v178 = v173 * (v206 * 71 % 17 / 24 + 0.65)
				v179 = v174 + v_u_6(v177) * v178
				v180 = v175 + v_u_5(v177) * v178 * 0.73 + v169 * 57 * v169
				v181 = v206 * 21 % 31 * (1 - v169) + 10
				v_u_47(p160, 11, v179, v180, v181 * 1.18, 17, math.deg(v177) + v169 * 21, v_u_12, v171, 4)
				v_u_47(p160, 11, v179, v180, v181, 11, math.deg(v177) + v169 * 21, v206 % 3 == 0 and v_u_11 or v167[3], v171, 5)
			end
		end
	end
end
local function v_u_212(p208) -- name: clear
	-- upvalues: (copy) v_u_3
	v_u_3.hide(p208)
	for v209 = 1, p208.used do
		p208.pool[v209].Visible = false
	end
	p208.used = 0
	p208.guard = nil
	p208.guardCue = nil
	p208.guardHard = nil
	p208.release = nil
	p208.echo = nil
	p208.lastHit = nil
	p208.lastBoss = nil
	local v210 = p208.casts
	table.clear(v210)
	local v211 = p208.hits
	table.clear(v211)
end
function v_u_4.Clear(p213) -- name: Clear
	-- upvalues: (copy) v_u_212
	v_u_212(p213)
end
local function v_u_229(p214, p215, p216, p217, p218, p219, p220) -- name: buildGuard
	-- upvalues: (copy) v_u_2
	local v221 = p214.view(p215.id)
	if v221 and v221.x then
		local v222 = p214.guard
		if v222 and (v222.at == p218 and v222.id == p215.id) then
			local v223 = v222.min
			v222.min = math.min(v223, p219)
			local v224 = v222.max
			v222.max = math.max(v224, p219)
			local v225 = v222.yMin
			v222.yMin = math.min(v225, p220)
			local v226 = v222.yMax
			v222.yMax = math.max(v226, p220)
		else
			local v227, v228 = v_u_2.point(v221, p216)
			p214.guard = {
				["id"] = p215.id,
				["x"] = v227,
				["y"] = v228,
				["at"] = p218,
				["min"] = p219,
				["max"] = p219,
				["yMin"] = p220,
				["yMax"] = p220,
				["m"] = p216,
				["big"] = p217,
				["hard"] = p214.guardHard,
				["span"] = p217 and 0.62 or 0.29
			}
		end
	else
		return
	end
end
local function v_u_258(p230, p231, p232) -- name: prepare
	-- upvalues: (copy) v_u_17, (copy) v_u_2, (copy) v_u_3, (copy) v_u_10, (copy) v_u_47, (copy) v_u_75, (copy) v_u_7, (copy) v_u_5, (copy) v_u_6, (copy) v_u_83, (copy) v_u_65
	local v233 = p230.view(p231.id)
	if v233 and (v233.x and v233.data.hp > 0) then
		local v234 = p231.guard
		local v235 = v234[1]
		local v236 = v_u_17[v234[6]]
		local v237, v238 = v_u_2.point(v233, v234)
		v_u_3.charge(p230, p231, v237, v238, p232)
		local v239 = p231.big
		local v240 = v239 and 1 or 0.55
		local v241 = v239 and (p230.small and 4 or 7) or 3
		local v242 = v_u_10((1 - p232) * 6, 0, 1)
		local v243 = (v239 and 91 or 44) * (1 - 0.45 * p232)
		local v244 = p232 * (v239 and 125 or 60)
		if v239 then
			local v245 = (120 + 215 * p232) * (p231.hard and 1.17 or 1)
			v_u_47(p230, 5, v233.x, v233.y, v245, v245 * 0.24, 0, v236[2], v242 * 0.9, 1)
			v_u_47(p230, 5, v233.x, v233.y, v245 - 12, v245 * 0.21, 0, v236[3], v242 * 0.77, 2)
			v_u_47(p230, 0, v237, v238, 240, 202, 0, v236[2], v242 * 0.48, 1)
			if v234[2] == 0 or v235 == "dive" then
				v_u_75(p230, v235 == "moon" and 32 or (v235 == "bell" and 30 or 4), v237, v238, 178 - 64 * p232, 178 - 64 * p232, -v244, v236, v242 * 0.83)
			else
				v_u_75(p230, 3, v237, v238, 141 + 64 * p232, 59 + 80 * p232, 145 - v244, v236, v242 * 0.8)
			end
		end
		for v246 = 1, v241 do
			local v247 = v_u_7(v244 + v246 * 360 / v241)
			local v248 = v243 * (v_u_5(7 * p232 + v246 * 3) * 0.32 + 1.16) + 13
			v_u_47(p230, 11, v237 + v_u_6(v247) * v248, v238 + v_u_5(v247) * v248 * 0.81, 49 * v240, 16 * v240, math.deg(v247), v236[3], v242, 4)
		end
		v_u_83(p230, v237, v238, v240 * (46 + 78 * p232 * p232), v236, v242, -12)
		if v234[2] == 0 and p232 > 0.66 then
			local v249 = p231.target
			local v250
			if v249 then
				v250 = p230.view(v249)
			else
				v250 = v249
			end
			local v251, v252
			if v250 and (v250.x and v250.y) then
				v251 = v250.x
				v252 = v250.y - (v250.bodyHeight or 130) * 0.51
			elseif v249 then
				local v253
				v251, v253 = p230.point(v249)
				if v251 and v253 then
					v252 = v253 - 68
				else
					v251 = nil
					v252 = nil
				end
			else
				v251 = nil
				v252 = nil
			end
			if not v251 then
				return
			end
			local v254 = ((p232 - 0.66) / 0.34) ^ 1.7
			if v235 == "hydra" or (v235 == "prism" or (v235 == "spore" or v235 == "moon")) then
				for v255 = -1, 1 do
					local v256 = v237 + (v251 - v237) * v254
					local v257 = v238 + (v252 - v238) * v254 + v_u_5(3.141592653589793 * v254) * 111 * v255 * v240
					v_u_75(p230, v234[7], v256, v257, 91 * v240, 75 * v240, 170 + v255 * 68 * v254, v236, v242)
				end
				return
			end
			if v235 ~= "root" then
				v_u_65(p230, v235 == "chant" and 48 or v234[7], v237, v238, v237 + (v251 - v237) * v254, v238 + (v252 - v238) * v254, 86 * v240, v236, v242)
			end
		end
	end
end
local function v_u_396(p259, p260, p261) -- name: finale
	-- upvalues: (copy) v_u_3, (copy) v_u_10, (copy) v_u_17, (copy) v_u_65, (copy) v_u_75, (copy) v_u_47, (copy) v_u_2, (copy) v_u_5, (copy) v_u_83, (copy) v_u_11, (copy) v_u_9, (copy) v_u_6
	v_u_3.strike(p259, p260, p261)
	local v262 = v_u_10((p261 - p260.at) / p260.span, 0, 1)
	local v263 = p260.m
	local v264 = v263[1]
	local v265 = v_u_17[v263[6]]
	local v266 = p260.big
	local v267 = v266 and (p259.small and 2 or 4) or 1
	local v268 = p260.x
	local v269 = p260.y
	local v270 = (p260.min + p260.max) * 0.5
	local v271 = (p260.yMin + p260.yMax) * 0.5
	local v272 = (v266 and 1 or 0.52) * (v266 and p260.hard and 1.08 or 1)
	local v273 = (p260.max - p260.min) * 0.5 + 125 * v272
	local v274 = 1 - (1 - v_u_10(v262 * 1.52, 0, 1)) ^ 3
	local v275 = (1 - v262 * v262) * (v266 and 1 or 0.84)
	local v276 = v272 * (1.16 - v262 * 0.51)
	local v277 = v271 + 61
	v_u_47(p259, 0, v270, v271, v273 * 2.8, 274 * v276, 0, v265[2], 0.62 * v275, 0)
	if v266 and p260.hard then
		for v278 = -1, 1, 2 do
			local v279 = v270 + v278 * v273 * v274 * 1.12
			v_u_65(p259, 9, v270, v277, v279, v277 - 15, 64 * v276, v265, v275)
			v_u_47(p259, 16, v279, v277 - 7, 97 * v276, 74 * v276, 0, v265[3], v275 * 0.91, 4)
		end
	end
	if v264 == "chant" then
		local v280 = p259.view(p260.id)
		if v280 and v280.guardPhase == 2 then
			v268, v269 = v_u_2.point(v280, v263)
		end
		local v281 = v270 - v273
		v_u_65(p259, 48, v268, v269, v281, v271, 152 * v276, v265, v275)
		v_u_65(p259, 27, v268, v269, v281, v271 + -74 * v272, 132 * v276, v265, v275)
		v_u_65(p259, 27, v268, v269, v281, v271 + 74 * v272, 132 * v276, v265, v275)
		local v282 = p259.small and 4 or (v266 and 10 or 6)
		for v283 = 1, v282 do
			local v284 = (v283 - 0.76 + v274 * 0.52) / v282
			local v285 = 74 + 268 * v284
			local v286 = 96 + 244 * v284
			local v287 = v272 * v284 * (v283 % 2 == 0 and -47 or 36) * (v_u_5(v283 * 4 + v262 * 22) * 0.31 + 0.82)
			local v288 = v268 + (v281 - v268) * v284
			local v289 = v269 + (v271 - v269) * v284 + v287
			v_u_47(p259, 40, v288, v289, v285 * v276 * 1.37, v286 * v276 * 1.22, -110, v265[1], v275, 1)
			v_u_47(p259, 40, v288, v289, v285 * v276, v286 * v276, v_u_5(v283 + v262 * 11) * 21 + -96, v265[2], v275, 2)
			v_u_47(p259, 40, v288, v289, v285 * v276 * 0.74, v286 * v276 * 0.68, -90, v265[3], v275, 3)
		end
		v_u_65(p259, 2, v268, v269, v281, v271 + 7, 92 * v276, v265, v275)
		v_u_83(p259, v268, v269, 98 * v272, v265, v275, -8)
	elseif v264 == "draw" or (v264 == "frost" or v264 == "sickle") then
		local v290 = v264 == "draw" and -1 or 1
		local v291 = v270 - v273 * (0.87 + 0.31 * v274)
		local v292 = v270 + v273 * 0.65
		local v293 = v268 + 90 * v272
		local v294 = math.max(v292, v293)
		local v295 = (v264 == "draw" and -19 or (v264 == "sickle" and 43 or 24)) * (1 - v274 * 0.6)
		if v264 == "sickle" then
			local v296 = (v294 - v291) * 1.11
			local v297 = v295 + v290 * 29 * v274
			v_u_75(p259, 56, v270, v271, v296 * v276, 241 * v276, v297, v265, v275)
		elseif v264 == "frost" then
			v_u_65(p259, 10, v294, v271 + 58 * v272, v291, v271 - 42 * v272, 106 * v276, v265, v275)
			local v298 = (v294 - v291) * 1.37
			local v299 = -12 - 7 * v274
			v_u_75(p259, 26, v270, v271, v298 * v276, 91 * v276, v299, v265, v275)
		end
		v_u_65(p259, 2, v294, v271 - 63 * v272 * v290, v291, v271 + 75 * v272 * v290, 54 * v276, v265, v275)
		if v264 == "draw" then
			local v300 = v268 + 54 * v272
			local v301 = v269 + 20 * v272
			local v302 = v291 - 56 * v272
			local v303 = v271 - (111 + 80 * v274) * v272
			for v304 = -1, 1 do
				local v305 = v303 + v304 * 69 * v272
				v_u_65(p259, 11, v300, v301, v302, v305, (v304 == 0 and 86 or 28) * (1 - v274 * 0.37) * v276, v265, v275)
				local v306 = v_u_47
				local v307 = (v300 + v302) * 0.5
				local v308 = (v301 + v305) * 0.5
				local v309 = (v300 - v302) ^ 2 + (v301 - v305) ^ 2
				local v310 = math.sqrt(v309) * 1.22
				local v311 = 36 * v272
				local v312 = v305 - v301
				local v313 = v302 - v300
				local v314 = math.atan2(v312, v313)
				v306(p259, 2, v307, v308, v310, v311, math.deg(v314), v_u_11, v275, 5)
			end
			v_u_65(p259, 10, v270 + 206 * v272, v271 - 140 * v272, v270 - 223 * v272, v271 + 143 * v272, 84 * v276, v265, v275)
			if v266 then
				v_u_75(p259, 7, v270, v271, 252 * v276, 240 * v276, 26, v265, v275)
			end
		elseif v264 == "frost" then
			for v315 = -v267, v267 do
				local v316 = v273 * v315 / v267
				v_u_65(p259, 17, v270 + v316, v277, v270 + v316 * 1.23 - 58, v277 - v272 * (v_u_9((v_u_5(v315 * 31 + 1.7))) * 94 + 124), 62 * v276, v265, v275)
			end
		else
			for v317 = -v267, v267 do
				local v318 = v270 + v273 * v317 / v267
				local v319 = v271 - (1 - v_u_9(v317 / v267)) * 94 * v274
				local v320 = v317 * 17
				v_u_75(p259, 40, v318, v319, 164 * v276, 206 * v276, v320, v265, v275)
			end
		end
	elseif v264 == "bell" then
		for v321 = 1, v267 + 1 do
			local v322 = (v321 - 0.95 + 0.8 * v274) / (v267 + 1)
			local v323 = v268 + (v270 - v273 - v268) * v322
			local v324 = v269 + (v271 - v269) * v322
			local v325 = 84 + 93 * v322
			local v326 = 122 + 244 * v322
			local v327 = v_u_5(v321 + v262 * 6) * 10
			v_u_75(p259, 30, v323, v324, v325 * v276, v326 * v276, v327, v265, v275)
		end
		v_u_65(p259, 2, v268, v269, v270 - v273, v271, 41 * v276, v265, v275)
		local v328 = 2 * v273 * v274
		local v329 = 102 * v272 * v274
		v_u_47(p259, 5, v270, v277, v328, v329, 0, v265[2], v275, 1)
		v_u_47(p259, 5, v270, v277, v328 * 0.92, v329 * 0.85, 0, v265[3], v275, 3)
	elseif v264 == "hydra" then
		for v330 = -1, 1 do
			local v331 = v271 + v330 * 87 * v272
			v_u_65(p259, 19, v268 + v_u_9(v330) * 43, v269 + v330 * 57 * v272, v270 - v273 * 0.45, v331, 95 * v276, v265, v275)
			local v332 = v270 + v_u_6(v330 * 2.094 + 3 * v274) * 116 * v272
			local v333 = v271 + v_u_5(v330 * 2.094 + 3 * v274) * 98 * v272
			local v334 = v330 * 120 + 168 * v274
			v_u_75(p259, 19, v332, v333, 307 * v276, 247 * v276, v334, v265, v275)
		end
		local v335 = -218 * v274
		v_u_75(p259, 32, v270, v271, 238 * v276, 227 * v276, v335, v265, v275)
	elseif v264 == "moon" then
		local v336 = v271 - 103 * v272 * (1 - v274)
		for v337 = 1, v267 + 1 do
			local v338 = v337 * 3.141592653589793 * 2 / (v267 + 1) + v262 * 4
			local v339 = v270 + v_u_6(v338) * v273 * 0.87
			local v340 = v336 + v_u_5(v338) * 96 * v272
			local v341 = math.deg(v338) + 82
			v_u_75(p259, 19, v339, v340, 203 * v276, 127 * v276, v341, v265, v275)
		end
		local v342 = -170 * v274
		v_u_75(p259, 32, v270, v336, 240 * v276, 240 * v276, v342, v265, v275)
		local v343 = 202 * v274
		v_u_75(p259, 4, v270, v336, 315 * v276, 315 * v276, v343, v265, v275)
		v_u_65(p259, 48, v268, v269, v270, v336, 70 * v276, v265, v275)
	elseif v264 == "prism" or v264 == "spore" then
		local v344 = v264 == "prism"
		for v345 = -v267, v267 do
			local v346 = v345 / v267
			local v347 = v270 + v273 * v346
			local v348 = v271 + v_u_5(6 * v346 + 1) * 74 * v272
			if v344 then
				v_u_65(p259, 11, v347 + v346 * 90 * v272 + 68 * v272, v348 - 238 * v272, v347, v348 + 36 * v272, 89 * v276, v265, v275)
				local v349 = v345 * 5 + 114
				v_u_75(p259, 11, v347, v348, 113 * v276, 63 * v276, v349, v265, v275)
			else
				local v350 = v348 + 71 * v272 - 124 * v272 * v274
				v_u_47(p259, 0, v347, v350, 205 * v276, 205 * v276, 0, v265[2], v275 * 0.7, 1)
				v_u_47(p259, 5, v347, v350, 133 * v272 * v274, 133 * v272 * v274, 0, v265[2], v275 * 0.72, 3)
				local v351 = 115 * v274 + v345 * 38
				v_u_75(p259, 31, v347, v350, 160 * v276, 181 * v276, v351, v265, v275)
				v_u_47(p259, 12, v347, v350, 54 * v276, 55 * v276, 115 * v274 + v345 * 38, v265[3], v275, 4)
			end
		end
		if v344 then
			local v352 = v271 - 37 * v272
			local v353 = 127 * v274
			v_u_75(p259, 22, v270, v352, 275 * v276, 269 * v276, v353, v265, v275)
		else
			local v354 = 2.3 * v273 * v274
			local v355 = 90 * v272 * v274
			v_u_47(p259, 5, v270, v277, v354, v355, 0, v265[2], v275, 1)
			v_u_47(p259, 5, v270, v277, v354 * 0.92, v355 * 0.85, 0, v265[3], v275, 3)
		end
	elseif v264 == "dive" then
		for v356 = -v267, v267 do
			local v357 = v270 + v273 * v356 / v267
			v_u_65(p259, 9, v357 + 122 * v272, v271 - (v_u_5(v356) * 69 + 313) * v272, v357, v277, 112 * v276, v265, v275)
		end
		local v358 = v270 + -147 * v272
		local v359 = v271 - 68 * v272
		local v360 = 90 + -1 * (56 + 64 * v274)
		v_u_75(p259, 14, v358, v359, 295 * v276, 135 * v276, v360, v265, v275)
		local v361 = v270 + 147 * v272
		local v362 = v271 - 68 * v272
		local v363 = 90 + 1 * (56 + 64 * v274)
		v_u_75(p259, 14, v361, v362, 295 * v276, 135 * v276, v363, v265, v275)
		local v364 = 2.2 * v273 * v274
		local v365 = 120 * v272 * v274
		v_u_47(p259, 5, v270, v277, v364, v365, 0, v265[2], v275, 1)
		v_u_47(p259, 5, v270, v277, v364 * 0.92, v365 * 0.85, 0, v265[3], v275, 3)
	elseif v264 == "root" or (v264 == "slam" or v264 == "ram") then
		local v366 = v264 == "root"
		local v367 = v264 == "slam"
		local v368 = v273 * 2.61 * v274
		local v369 = 158 * v274 * v272
		v_u_47(p259, 5, v270, v277, v368, v369, 0, v265[2], v275, 1)
		v_u_47(p259, 5, v270, v277, v368 * 0.92, v369 * 0.85, 0, v265[3], v275, 3)
		for v370 = -v267, v267 do
			local v371 = v370 / v267
			local v372 = v270 + v371 * v273
			local v373 = (v366 and 224 or (v367 and 168 or 116)) * v272 * (v_u_9((v_u_5(v370 + 1))) * 0.49 + 0.72)
			v_u_65(p259, v366 and 21 or (v367 and 27 or 17), v372, v277, v372 + v371 * (v366 and 92 or 61) * v272, v277 - v373 * (0.52 + 0.54 * v274), (v366 and 104 or 91) * v276, v265, v275)
			if not v367 then
				continue
			end
			v_u_47(p259, 40, v372, v277 - v373 * 0.47, 102 * v276, v373, v370 * 15, v265[2], v275, 3)
		end
		if v366 then
			local v374 = v271 - 85 * v272
			local v375 = 105 + 38 * v274
			v_u_75(p259, 21, v270, v374, 217 * v276, 214 * v276, v375, v265, v275)
		elseif v367 then
			v_u_75(p259, 16, v268, v269, 249 * v276, 144 * v276, 6, v265, v275)
		else
			v_u_75(p259, 16, v270, v277 - 9, 327 * v276, 162 * v276, 0, v265, v275)
			local v376 = v273 * 2 * v274
			local v377 = 215 * v272 * v274
			v_u_47(p259, 5, v270, v271, v376, v377, 0, v265[2], v275, 1)
			v_u_47(p259, 5, v270, v271, v376 * 0.92, v377 * 0.85, 0, v265[3], v275, 3)
		end
	elseif v264 == "bite" or v264 == "pincer" then
		for v378 = -1, 1, 2 do
			local v379 = (121 - 73 * v274) * v272 * v378
			local v380 = v264 == "pincer" and 95 or 65
			v_u_65(p259, v264 == "pincer" and 10 or 26, v268 + 50 * v272, v269 + v379, v270 - v273, v271 - v379 * 0.45, v380 * v276, v265, v275)
			if v264 == "pincer" then
				v_u_65(p259, 13, v268 + 82 * v272, v269 + 101 * v272 * v378, v270 - v273 * 0.76, v271 - v379 * 0.84, 120 * v276, v265, v275)
				local v381 = v271 + v379 * 0.7
				local v382 = v273 * 1.94
				local v383 = v378 * 12 + (v378 + 1) * 180 * 0.5
				v_u_75(p259, 26, v270, v381, v382 * v276, 115 * v276, v383, v265, v275)
			else
				local v384 = v271 + v379
				local v385 = v273 * 1.5
				local v386 = 90 - v378 * 90 + v378 * (24 + 42 * v274)
				v_u_75(p259, 20, v270, v384, v385 * v276, 136 * v276, v386, v265, v275)
			end
		end
		if v264 == "bite" then
			for v387 = 1, v267 do
				v_u_75(p259, 26, v270 - v273 + (v387 - 0.5) * 2 * v273 / v267, v271, 131 * v276, 128 * v276, 175, v265, v275)
			end
		else
			v_u_65(p259, 2, v268, v269, v270 - v273, v271, 54 * v276, v265, v275)
			v_u_75(p259, 16, v270, v271, 233 * v276, 225 * v276, -15, v265, v275)
			if v266 then
				local v388 = 530 * v274
				local v389 = 142 * v274
				v_u_47(p259, 5, v270, v277, v388, v389, 0, v265[2], v275, 1)
				v_u_47(p259, 5, v270, v277, v388 * 0.92, v389 * 0.85, 0, v265[3], v275, 3)
			end
		end
	else
		local v390 = v264 == "regent"
		for v391 = -1, 1 do
			local v392 = v270 + v391 * 77 * v272
			v_u_65(p259, 3, v392 + v273 * 0.57, v271 - 137 * v272, v392 - v273 * 0.66, v271 + 95 * v272, 95 * v276, v265, v275)
			v_u_65(p259, 2, v392 + v273 * 0.57, v271 - 137 * v272, v392 - v273 * 0.66, v271 + 95 * v272, 29 * v276, v265, v275)
		end
		local v393 = -29 - 23 * v274
		v_u_75(p259, 26, v270, v271, 381 * v276, 262 * v276, v393, v265, v275)
		if v390 then
			v_u_75(p259, 29, v270, v271 - 122 * v272, 227 * v276, 172 * v276, -9, v265, v275)
		end
	end
	if v266 and not p259.small then
		for v394 = 1, 11 do
			local v395 = v394 * 2.399
			v_u_47(p259, 11, v270 + v_u_6(v395) * v273 * (0.8 + 0.54 * v274), v271 + v_u_5(v395) * 138 * v274 + v262 * 57 * v262, (1 - v262) * 74, 18, math.deg(v395), v265[3], v275, 4)
		end
	end
end
function v_u_4.Event(p397, p398, p399, p400, p401, p402, p403) -- name: Event
	-- upvalues: (copy) v_u_212, (copy) v_u_21, (copy) v_u_20, (copy) v_u_19, (copy) v_u_18, (copy) v_u_2
	p397.small = p402
	local v404 = p399.kind
	if v404 == "wave" then
		v_u_212(p397)
		return
	elseif p398 and (p398.side == 2 and (not p398.raidBoss and (not p398.key and (p398.boss or p398.rushBoss)))) then
		if v404 == "nuke_break" or v404 == "death" and p399.t == p398.id then
			p397.casts[p398.id] = nil
			if p397.release and p397.release.id == p398.id then
				p397.release = nil
				p397.casts.nuke = nil
			end
			return
		elseif v404 == "attack" or (v404 == "special" or (v404 == "nuke" or v404 == "domain")) then
			local v405
			if p398.art == "IronEclipse" then
				v405 = v_u_21
			elseif p401 == "world" then
				v405 = v_u_20
			else
				v405 = v_u_19[p398.rushBoss] or (v_u_18[p398.row] or v_u_18[4])
			end
			local v406 = v_u_2.get(p398, p401, p403)
			if v406 then
				local v407
				if p401 == "dungeon" then
					v407 = p403 == 2
				else
					v407 = false
				end
				p397.guardHard = v407
				p397.guardCue = {
					["at"] = p399.time + (p400 or 0.32),
					["big"] = v404 == "special",
					["id"] = p398.id
				}
			end
			local v408 = v404 == "nuke" and true or v404 == "domain"
			if v404 == "nuke" then
				p397.release = {
					["id"] = p398.id,
					["at"] = p399.time
				}
			end
			p397.casts[v404 == "nuke" and "nuke" or p398.id] = {
				["id"] = p398.id,
				["target"] = p399.t or p398.target,
				["at"] = p399.time,
				["span"] = v408 and 0.56 or math.max(0.12, p400 or 0.32),
				["guard"] = v406,
				["hard"] = p397.guardHard,
				["pulse"] = v408,
				["meta"] = v405,
				["big"] = v404 ~= "attack"
			}
		end
	else
		return
	end
end
function v_u_4.Impact(p409, p410, _, p411, p412, p413, p414, p415, p416) -- name: Impact
	-- upvalues: (copy) v_u_21, (copy) v_u_20, (copy) v_u_19, (copy) v_u_18, (copy) v_u_2, (copy) v_u_229
	local v417
	if p410 then
		v417 = p409.view(p410)
	else
		v417 = p410
	end
	local v418, v419
	if v417 and (v417.x and v417.y) then
		v418 = v417.x
		v419 = v417.y - (v417.bodyHeight or 130) * 0.51
	elseif p410 then
		local v420
		v418, v420 = p409.point(p410)
		if v418 and v420 then
			v419 = v420 - 68
		else
			v418 = nil
			v419 = nil
		end
	else
		v418 = nil
		v419 = nil
	end
	if not v418 then
		return
	end
	p409.small = p415
	local v421, v422, v423, v424, v425, v426, v427, v428, v429, v430, v431, v432
	if p413 then
		if p413.art == "IronEclipse" then
			v421 = v_u_21
		elseif p414 == "world" then
			v421 = v_u_20
		else
			v421 = v_u_19[p413.rushBoss] or (v_u_18[p413.row] or v_u_18[4])
		end
		if v421 then
			v422 = v_u_2.get(p413, p414, p416)
			if v422 then
				if p414 == "dungeon" then
					v423 = p416 == 2
				else
					v423 = false
				end
				p409.guardHard = v423
				v424 = p409.guardCue
				if v424 and v424.id == p413.id and v424.big == (p412 == true) then
					v425 = p411 - v424.at
					if math.abs(v425) < 0.095 then
						v_u_229(p409, p413, v422, p412, p411, v418, v419)
					end
				end
			end
			v426 = p413 and p413.id or "boss"
			v427 = p409.release
			if v427 then
				if p409.release.id == v426 then
					v428 = p409.release.at - p411
					v427 = math.abs(v428) < 0.12
				else
					v427 = false
				end
			end
			v429 = p409.lastBoss ~= v426 and true or (not p409.lastHit or p411 - p409.lastHit > 0.095)
			if v427 and not p409.release.x then
				v430 = p409.release
				v431 = p409.release
				v430.x = v418
				v431.y = v419
			end
			if v429 then
				p409.lastBoss = v426
				p409.lastHit = p411
			end
			if #p409.hits >= 8 then
				table.remove(p409.hits, 1)
			end
			v432 = p409.hits
			table.insert(v432, {
				["at"] = p411,
				["x"] = v418,
				["y"] = v419,
				["meta"] = v421,
				["guard"] = v422,
				["primary"] = v429,
				["big"] = p412 or v427,
				["ult"] = v427,
				["duration"] = v427 and 0.62 or (p412 and 0.48 or 0.23)
			})
		else
			v421 = v_u_18[4]
			v422 = v_u_2.get(p413, p414, p416)
			if v422 then
				if p414 == "dungeon" then
					v423 = p416 == 2
				else
					v423 = false
				end
				p409.guardHard = v423
				v424 = p409.guardCue
				if v424 and v424.id == p413.id and v424.big == (p412 == true) then
					v425 = p411 - v424.at
					if math.abs(v425) < 0.095 then
						v_u_229(p409, p413, v422, p412, p411, v418, v419)
					end
				end
			end
			v426 = p413 and p413.id or "boss"
			v427 = p409.release
			if v427 then
				if p409.release.id == v426 then
					v428 = p409.release.at - p411
					v427 = math.abs(v428) < 0.12
				else
					v427 = false
				end
			end
			v429 = p409.lastBoss ~= v426 and true or (not p409.lastHit or p411 - p409.lastHit > 0.095)
			if v427 and not p409.release.x then
				v430 = p409.release
				v431 = p409.release
				v430.x = v418
				v431.y = v419
			end
			if v429 then
				p409.lastBoss = v426
				p409.lastHit = p411
			end
			if #p409.hits >= 8 then
				table.remove(p409.hits, 1)
			end
			v432 = p409.hits
			table.insert(v432, {
				["at"] = p411,
				["x"] = v418,
				["y"] = v419,
				["meta"] = v421,
				["guard"] = v422,
				["primary"] = v429,
				["big"] = p412 or v427,
				["ult"] = v427,
				["duration"] = v427 and 0.62 or (p412 and 0.48 or 0.23)
			})
		end
	else
		v421 = v_u_18[4]
		v422 = v_u_2.get(p413, p414, p416)
		if v422 then
			if p414 == "dungeon" then
				v423 = p416 == 2
			else
				v423 = false
			end
			p409.guardHard = v423
			v424 = p409.guardCue
			if v424 and v424.id == p413.id and v424.big == (p412 == true) then
				v425 = p411 - v424.at
				if math.abs(v425) < 0.095 then
					v_u_229(p409, p413, v422, p412, p411, v418, v419)
				end
			end
		end
		v426 = p413 and p413.id or "boss"
		v427 = p409.release
		if v427 then
			if p409.release.id == v426 then
				v428 = p409.release.at - p411
				v427 = math.abs(v428) < 0.12
			else
				v427 = false
			end
		end
		v429 = p409.lastBoss ~= v426 and true or (not p409.lastHit or p411 - p409.lastHit > 0.095)
		if v427 and not p409.release.x then
			v430 = p409.release
			v431 = p409.release
			v430.x = v418
			v431.y = v419
		end
		if v429 then
			p409.lastBoss = v426
			p409.lastHit = p411
		end
		if #p409.hits >= 8 then
			table.remove(p409.hits, 1)
		end
		v432 = p409.hits
		table.insert(v432, {
			["at"] = p411,
			["x"] = v418,
			["y"] = v419,
			["meta"] = v421,
			["guard"] = v422,
			["primary"] = v429,
			["big"] = p412 or v427,
			["ult"] = v427,
			["duration"] = v427 and 0.62 or (p412 and 0.48 or 0.23)
		})
		return
	end
end
local function v_u_484(p433, p434, p435, p436, p437, p438, p439, p440) -- name: climax
	-- upvalues: (copy) v_u_10, (copy) v_u_47, (copy) v_u_7, (copy) v_u_6, (copy) v_u_5, (copy) v_u_65, (copy) v_u_75, (copy) v_u_9, (copy) v_u_12
	local v441 = p434.meta[1]
	local v442 = p437 - p435
	local v443 = p438 - p436
	local v444 = v442 * v442 + v443 * v443
	local v445 = math.sqrt(v444)
	if v445 >= 30 then
		local v446 = v442 / v445
		local v447 = v443 / v445
		local v448 = 1 - (1 - v_u_10(p439 * 1.62, 0, 1)) ^ 3
		local v449 = 1 - p439 * p439
		local v450 = math.atan2(v443, v442)
		local v451 = math.deg(v450)
		local v452 = 1.24 - 0.53 * p439
		local v453 = (p435 + p437) * 0.5
		local v454 = (p436 + p438) * 0.5
		local v455 = p433.small and 2 or 4
		v_u_47(p433, 0, v453, v454, v445 * 1.54, 330, v451, p440[1], v449 * 0.54, 0)
		if v441 == "wing" then
			for v456 = -1, 1, 2 do
				for v457 = 1, v455 do
					local v458 = v457 / v455
					local v459 = 140 + 330 * v448 * (1 - 0.47 * v458)
					local v460 = v_u_7(v451 + v456 * (10 + 41 * v458 - 11 * p439))
					v_u_65(p433, 14, p435, p436, p435 + v_u_6(v460) * v459, p436 + v_u_5(v460) * v459 * 0.8, 101 * v452, p440, v449)
				end
			end
			v_u_65(p433, 48, p435, p436, p437, p438, 138 * v452, p440, v449)
			v_u_47(p433, 40, p437, p438 - 88 * v448, 248 * v452, 310 * v452, 0, p440[2], v449, 3)
		elseif v441 == "tide" then
			for v461 = 1, v455 + 1 do
				local v462 = (v461 - 0.92 + v448 * 0.95) / (v455 + 1)
				local v463 = p435 + v462 * v442
				local v464 = p436 + v462 * v443
				local v465 = v_u_5(v462 * 3.141592653589793) * 110
				local v466 = (v465 + 144) * v452
				v_u_75(p433, 20, v463, v464 + 14 - v465 * 0.5, v466, v466, 140 + 155 * v448 + v461 * 19, p440, v449)
				v_u_47(p433, 48, v463, v464 + 38, v466 * 1.41, 105 * v452, v451, p440[3], v449 * 0.8, 4)
			end
		elseif v441 == "sun" or (v441 == "rain" or v441 == "bolt") then
			for v467 = -v455, v455 do
				local v468 = v467 / v455
				local v469 = v468 * (176 + 109 * v448)
				local v470 = p437 + v469
				local v471 = p438 + v_u_9(v468) * 67
				v_u_65(p433, v441 == "bolt" and 9 or 17, v470 + v469 * 0.43 + 65, v471 - 450 * v452, v470, v471, 85 * v452, p440, v449)
			end
			v_u_47(p433, 5, p437, p438 + 53, 480 * v448, 113 * v448, 0, p440[3], v449, 4)
		elseif v441 == "root" or v441 == "crush" then
			for v472 = -v455, v455 do
				local v473 = v472 / v455
				local v474 = p437 + v473 * (136 + 166 * v448)
				local v475 = p438 + 68
				local v476 = (1 - v_u_9(v473) * 0.46) * 200 * v452
				v_u_65(p433, v441 == "root" and 21 or 11, v474, v475, v474 + v473 * 139, v475 - v476, 96 * v452, p440, v449)
				v_u_47(p433, 5, v474, v475, 106 * v448, 21 * v448, 0, p440[3], v449, 4)
			end
		elseif v441 == "void" then
			for v477 = 1, v455 + 1 do
				local v478 = v477 * 2 * 3.141592653589793 / (v455 + 1) + v448 * 2.81
				v_u_75(p433, 19, p437 + v_u_6(v478) * 123, p438 + v_u_5(v478) * 97, 288 * v452, 236 * v452, math.deg(v478) + 75, p440, v449)
			end
			v_u_47(p433, 32, p437, p438, 242 * v452, 242 * v452, 290 * v448, v_u_12, v449, 3)
			v_u_65(p433, 48, p435, p436, p437, p438, 118 * v452, p440, v449)
		else
			for v479 = -1, 1 do
				local v480 = v479 * (58 + 85 * v448)
				v_u_65(p433, 3, p435 - v447 * v480 * 0.25, p436 + v446 * v480 * 0.25, p437 + v446 * 166 - v447 * v480, p438 + v447 * 166 + v446 * v480, 141 * v452, p440, v449)
				v_u_65(p433, 2, p435 - v447 * v480 * 0.18, p436 + v446 * v480 * 0.18, p437 + v446 * 233 - v447 * v480, p438 + v447 * 233 + v446 * v480, 35 * v452, p440, v449)
			end
		end
		if not p433.small then
			for v481 = 1, 9 do
				local v482 = (v481 * 31 % 11 + 0.8) / 12
				local v483 = (v481 % 2 == 1 and -1 or 1) * (v481 * 29 % 77 + 54) * v448
				v_u_47(p433, 11, p435 + v482 * v442 - v447 * v483, p436 + v482 * v443 + v446 * v483, 152 * (1 - p439), 15, v451, p440[3], v449 * 0.8, 4)
			end
		end
	end
end
local function v_u_501(p485, p486, p487) -- name: motion
	-- upvalues: (copy) v_u_258, (copy) v_u_10, (copy) v_u_94, (copy) v_u_17, (copy) v_u_484, (copy) v_u_47, (copy) v_u_83, (copy) v_u_114, (copy) v_u_159
	if p486.guard then
		v_u_258(p485, p486, (v_u_10(p487 / p486.span, 0, 1)))
		return
	else
		local v488, v489 = v_u_94(p485, p486.id, p486.meta)
		if v488 then
			local v490 = p486.meta
			local v491 = v_u_17[v490[2]]
			local v492 = v_u_10(p487 / p486.span, 0, 1)
			if p486.pulse then
				if p485.release and (p485.release.id == p486.id and (p485.release.at == p486.at and p485.release.x)) then
					if not p486.x then
						p486.x = v488
						p486.y = v489
					end
					v_u_484(p485, p486, p486.x, p486.y, p485.release.x, p485.release.y, v492, v491)
				end
				local v493 = 145 + 320 * (1 - (1 - v_u_10(v492, 0, 1)) ^ 3)
				v_u_47(p485, 5, v488, v489 + 72, v493, v493 * 0.39, 0, v491[2], 1 - v492, 2)
				v_u_47(p485, 30, v488, v489, v493 * 0.65, v493 * 0.65, v492 * 174, v491[3], (1 - v492) * 0.79, 2)
				v_u_47(p485, v490[5], v488, v489, v493 * 0.45, v493 * 0.45, v490[4] + v492 * 40, v491[2], 1 - v492, 3)
				return
			elseif p486.big then
				if v492 < 0.63 then
					v_u_114(p485, v490, v488, v489, p487, v492 / 0.63, false)
				end
				local v494 = v_u_10((v492 - 0.28) / 0.72, 0, 1)
				if v494 > 0 then
					if not p486.x then
						p486.x = v488
						p486.y = v489
					end
					local v495 = p486.target
					local v496
					if v495 then
						v496 = p485.view(v495)
					else
						v496 = v495
					end
					local v497, v498
					if v496 and (v496.x and v496.y) then
						v497 = v496.x
						v498 = v496.y - (v496.bodyHeight or 130) * 0.51
					elseif v495 then
						local v499
						v497, v499 = p485.point(v495)
						if v497 and v499 then
							v498 = v499 - 68
						else
							v497 = nil
							v498 = nil
						end
					else
						v497 = nil
						v498 = nil
					end
					if v497 then
						v_u_159(p485, p486, p486.x, p486.y, v497, v498, v494, v491)
					end
				end
			else
				local v500 = v_u_10(v492 * 2.2, 0, 1)
				v_u_47(p485, v490[5], v488, v489, v500 * 47 + 41, v500 * 42 + 33, v490[4] + v492 * 26, v491[2], 1 - v492 * v492, 2)
				v_u_83(p485, v488, v489, v500 * 38 + 38, v491, 1 - v492, 10)
			end
		else
			return
		end
	end
end
function v_u_4.Release(p502, p503, p504, p505, p506, p507, p508, p509) -- name: Release
	-- upvalues: (copy) v_u_18
	if v_u_18[p503] and (p504 and (p505 and (p506 and (p507 and p508)))) then
		if not p502.echo or (p502.echo.at > p508 or p508 - p502.echo.at >= 0.19) then
			p502.echo = {
				["meta"] = v_u_18[p503],
				["x"] = p504,
				["y"] = p505,
				["X"] = p506,
				["Y"] = p507,
				["at"] = p508,
				["scale"] = p509 or 1
			}
		end
	else
		return
	end
end
function v_u_4.Paint(p510, p511, p512, p513) -- name: Paint
	-- upvalues: (copy) v_u_212, (copy) v_u_17, (copy) v_u_10, (copy) v_u_47, (copy) v_u_7, (copy) v_u_75, (copy) v_u_6, (copy) v_u_5, (copy) v_u_484
	local v514 = p510.echo
	if p512 and (v514 and (p511 - v514.at <= 0.57 and p511 >= v514.at)) then
		local v515 = p510.used
		p510.used = 0
		p510.limit = p513 and 44 or 60
		p510.clock = p511
		p510.small = p513
		p510.scale = v514.scale
		local v516 = v_u_17[v514.meta[2]]
		local v517 = (p511 - v514.at) / 0.57
		if v514.X == v514.x and v514.Y == v514.y then
			local v518 = 94 + (1 - (1 - v_u_10(v517, 0, 1)) ^ 3) * 118
			local v519 = 1 - v517 * v517
			v_u_47(p510, 30, v514.x, v514.y, v518, v518, 142 * v517, v516[3], v519, 2)
			v_u_47(p510, 22, v514.x, v514.y, v518 * 0.92, v518 * 0.94, -71 * v517, v516[2], v519 * 0.77, 2)
			for v520 = 1, 6 do
				local v521 = v_u_7(v520 * 60 + 121 * v517)
				v_u_75(p510, 11, v514.x + v518 * v_u_6(v521) * 0.42, v514.y + v518 * v_u_5(v521) * 0.46, 48, 23, math.deg(v521), v516, v519)
			end
		else
			v_u_484(p510, v514, v514.x, v514.y, v514.X, v514.Y, v517, v516)
		end
		for v522 = p510.used + 1, v515 do
			p510.pool[v522].Visible = false
		end
	elseif p510.used > 0 or p510.echo then
		v_u_212(p510)
	end
end
function v_u_4.Destroy(p523) -- name: Destroy
	-- upvalues: (copy) v_u_212, (copy) v_u_3
	v_u_212(p523)
	v_u_3.destroy(p523)
	for _, v524 in ipairs(p523.pool) do
		v524:Destroy()
	end
	local v525 = p523.pool
	table.clear(v525)
end
function v_u_4.Update(p526, p527, p528, p529) -- name: Update
	-- upvalues: (copy) v_u_212, (copy) v_u_3, (copy) v_u_21, (copy) v_u_20, (copy) v_u_19, (copy) v_u_18, (copy) v_u_94, (copy) v_u_114, (copy) v_u_10, (copy) v_u_501, (copy) v_u_396, (copy) v_u_207
	if p529 then
		v_u_3.hide(p526)
		local v530 = p526.used
		p526.clock = p528
		p526.used = 0
		p526.limit = p526.small and 52 or 108
		local v531 = p527.bossNuke
		local v532
		if v531 then
			v532 = p526.view(v531.id)
		else
			v532 = v531
		end
		if v532 and not (v532.data.raidBoss or v532.data.key) then
			local v533 = v532.data
			local v534 = p527.mode
			local v535
			if v533.art == "IronEclipse" then
				v535 = v_u_21
			elseif v534 == "world" then
				v535 = v_u_20
			else
				v535 = v_u_19[v533.rushBoss] or (v_u_18[v533.row] or v_u_18[4])
			end
			local v536, v537 = v_u_94(p526, v531.id, v535)
			if v536 then
				v_u_114(p526, v535, v536, v537, p528, v_u_10(1 - (v531.untilAt - p528) / 3.5, 0, 1), true)
			end
		end
		local v538 = p526.limit
		if #p526.hits > 0 then
			p526.limit = v538 - (p526.small and 20 or 36)
		end
		for v539, v540 in pairs(p526.casts) do
			local v541 = p528 - v540.at
			if v540.span <= v541 then
				p526.casts[v539] = nil
			else
				if v541 < 0 or v531 and v531.id == v539 then
					continue
				end
				v_u_501(p526, v540, v541)
			end
		end
		if p526.guard then
			if p526.guard.at + p526.guard.span <= p528 then
				p526.guard = nil
			elseif p526.guard.at <= p528 then
				v_u_396(p526, p526.guard, p528)
			end
		end
		p526.limit = v538
		for v542 = #p526.hits, 1, -1 do
			local v543 = p526.hits[v542]
			local v544 = p528 - v543.at
			if v543.duration <= v544 then
				table.remove(p526.hits, v542)
			else
				if v544 < 0 then
					continue
				end
				v_u_207(p526, v543, v544)
			end
		end
		for v545 = p526.used + 1, v530 do
			p526.pool[v545].Visible = false
		end
	else
		v_u_212(p526)
	end
end
return v_u_4
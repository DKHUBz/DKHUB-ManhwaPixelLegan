-- Path : ReplicatedStorage.ManhwaPixel.ZephyrPunchArt
local v_u_1 = require(script.Parent.ZephyrAtlas)
local v_u_2 = {
	["Solar"] = "rbxassetid://74346171043864"
}
local v_u_3 = math.round
local v_u_4 = math.min
local v_u_5 = math.max
local v_u_6 = math.sin
local v_u_7 = math.cos
local v_u_8 = Color3.fromRGB(24, 9, 35)
local v_u_9 = Color3.fromRGB(199, 74, 14)
local v_u_10 = Color3.fromRGB(255, 177, 19)
local v_u_11 = Color3.fromRGB(255, 235, 85)
local v_u_12 = Color3.fromRGB(255, 255, 238)
local v_u_13 = Color3.new(1, 1, 1)
local v_u_14 = {
	v_u_1.FX[15],
	3,
	114,
	188,
	40
}
local v_u_15 = {
	v_u_1.FX[15],
	194,
	98,
	144,
	82
}
local v_u_16 = {
	v_u_1.FX[12],
	565,
	176,
	166,
	106
}
local v_u_17 = {
	v_u_1.FX[12],
	732,
	258,
	42,
	33
}
local v_u_18 = {
	v_u_2.Solar,
	1,
	897,
	126,
	126
}
local v_u_19 = {
	v_u_2.Solar,
	257,
	897,
	126,
	126
}
local v_u_20 = {
	v_u_2.Solar,
	513,
	897,
	126,
	126
}
local v_u_21 = {}
for v22 = 0, 7 do
	v_u_21[v22] = {
		v_u_2.Solar,
		1 + v22 * 128,
		513,
		126,
		126
	}
end
local function v_u_26(p23, p24) -- name: allocate
	local v25 = Instance.new("ImageLabel")
	v25.Name = "Cel"
	v25.AnchorPoint = Vector2.new(0.5, 0.5)
	v25.BackgroundTransparency = 1
	v25.BorderSizePixel = 0
	v25.ScaleType = Enum.ScaleType.Stretch
	v25.ResampleMode = Enum.ResamplerMode.Pixelated
	v25.Image = p24
	v25.Visible = false
	v25.Parent = p23.root
	return v25
end
function v_u_2.Pool(p27) -- name: Pool
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	p27.Size = UDim2.fromOffset(0, 0)
	p27.BorderSizePixel = 0
	local v28 = {
		["root"] = p27,
		["pages"] = {}
	}
	for _, v29 in { v_u_2.Solar, v_u_1.FX[15], v_u_1.FX[12] } do
		v28.pages[v29] = {
			["n"] = 0,
			["cels"] = nil,
			["cels"] = {}
		}
	end
	return v28
end
local function v_u_43(p30, p31, p32, p33, p34, p35, p36, p37, p38, p39) -- name: put
	-- upvalues: (copy) v_u_26, (copy) v_u_3, (copy) v_u_5
	local v40 = p30.pages[p31[1]]
	v40.n = v40.n + 1
	local v41 = v40.cels[v40.n]
	if not v41 then
		v41 = v_u_26(p30, p31[1])
		v40.cels[v40.n] = v41
	end
	v41.ZIndex = p30.root.ZIndex + p39
	v41.Size = UDim2.fromOffset(v_u_5(2, v_u_3(p34 * 0.5) * 2), (v_u_5(2, v_u_3(p35 * 0.5) * 2)))
	v41.Position = UDim2.fromOffset(p30.x + v_u_3(p32 * 0.5) * 2 * p30.dir, p30.y + v_u_3(p33 * 0.5) * 2)
	v41.Rotation = p36 * p30.dir
	local v42 = p30.dir < 0
	v41.ImageRectOffset = Vector2.new(p31[2] + (v42 and (p31[4] or 0) or 0), p31[3])
	v41.ImageRectSize = Vector2.new(v42 and -p31[4] or p31[4], p31[5])
	v41.ImageColor3 = p37
	v41.ImageTransparency = p38
	v41.Visible = true
end
local function v_u_50(p44, p45, p46, p47, p48, p49) -- name: star
	-- upvalues: (copy) v_u_43, (copy) v_u_18, (copy) v_u_10, (copy) v_u_19, (copy) v_u_12, (copy) v_u_13
	v_u_43(p44, v_u_18, p45, p46, p47 * 3, p47 * 3, 0, v_u_10, p48, 5)
	v_u_43(p44, v_u_19, p45, p46, p47 * 2.7, p47 * 1.1, p49, v_u_12, p48, 6)
	v_u_43(p44, v_u_19, p45, p46, p47 * 3.3, p47 * 1.3, 90 + p49, v_u_13, p48, 6)
end
local function v_u_55(p51, p52, p53) -- name: charge
	-- upvalues: (copy) v_u_43, (copy) v_u_18, (copy) v_u_9, (copy) v_u_21, (copy) v_u_3, (copy) v_u_13, (copy) v_u_14, (copy) v_u_11, (copy) v_u_20, (copy) v_u_17, (copy) v_u_50
	local v54 = (p53 and 1.34 or 1) * (102 - 58 * p52)
	v_u_43(p51, v_u_18, 0, 0, v54 * 1.8, v54 * 1.8, 0, v_u_9, 0.36, 0)
	v_u_43(p51, v_u_21[v_u_3(7 * p52)], 0, 0, v54, v54, 130 * p52, v_u_13, 0, 2)
	v_u_43(p51, v_u_14, 0, 0, v54 * 0.93, v54 * 0.21, p52 * 102 - 76, v_u_11, 0.06, 2)
	v_u_43(p51, v_u_20, 0, 2, v54 * 1.6, v54 * 1.4, p52 * 60, v_u_13, 0.16, 2)
	v_u_43(p51, v_u_17, 0, 0, 21 + 24 * p52, 19 + 18 * p52, 0, v_u_13, 0.11, 3)
	v_u_50(p51, 0, 0, 10 + 14 * p52, 0.02, -16 + 32 * p52)
end
local function v_u_81(p56, p57, p58, p59, p60) -- name: dash
	-- upvalues: (copy) v_u_43, (copy) v_u_19, (copy) v_u_15, (copy) v_u_13, (copy) v_u_18, (copy) v_u_10, (copy) v_u_3, (copy) v_u_12, (copy) v_u_8, (copy) v_u_6, (copy) v_u_11, (copy) v_u_14
	local v61 = p59 * (p58 and 136 or 127)
	local v62 = p58 and (28 - 23 * p57 or 3) or 3
	v_u_43(p56, v_u_15, -v61 * 0.51, v62 * 0.7, v61 * 0.91, p58 and 172 or 117, -v62 * 0.15, v_u_13, p60 + 0.1 * (1 - p60), 1)
	v_u_43(p56, v_u_18, -v61 * 0.46, 10, v61 * 1.4, 116, -v62 * 0.2, v_u_10, p60 + 0.35 * (1 - p60), 1)
	for v63 = 1, 8 do
		local v64 = (v63 % 2 == 0 and -1 or 1) * (22 + v63 * 59 % 97 / 97 * 60) * (p58 and 1.24 or 0.91)
		local v65 = -0.42 - (v63 * 7 + v_u_3(p57 * 4) * 3) * 59 % 97 / 97 * 0.43
		local v66 = 0.18 + (v63 + 6) * 59 % 97 / 97 * 0.42
		local v67 = v63 % 4 == 0 and 65 or 34
		local v68 = -v64 * 0.066
		local v69 = v63 % 3 == 0 and v_u_12 or (v63 % 3 == 1 and v_u_10 or v_u_8)
		v_u_43(p56, v_u_19, v65 * v61, v64 + v62 * -v65, v66 * v61, v67, v68 - v62 * 0.2, v69, p60 + (1 - p60) * 0.08, 2)
	end
	for v70 = -1, 1 do
		local v71 = v70 * (p58 and 49 or 35) + v_u_6(p57 * 5 + v70) * 5
		local v72 = -v71 * 0.19
		local v73 = v70 == 0 and 1.13 or 0.94
		local v74 = v_u_8
		v_u_43(p56, v_u_19, -0.48 * v61, v71 + v62 * 0.48, v73 * v61, 138, v72 - v62 * 0.2, v74, p60 + (1 - p60) * 0.02, 2)
		local v75 = v71 - 4
		local v76 = v73 * 0.96
		local v77 = v_u_11
		v_u_43(p56, v_u_19, -0.46 * v61, v75 + v62 * 0.46, v76 * v61, 100, v72 - v62 * 0.2, v77, p60 + (1 - p60) * 0.02, 3)
		local v78 = v71 - 4
		local v79 = v73 * 0.89
		local v80 = v_u_12
		v_u_43(p56, v_u_19, -0.44 * v61, v78 + v62 * 0.44, v79 * v61, 54, v72 - v62 * 0.2, v80, p60 + (1 - p60) * 0.04, 4)
	end
	v_u_43(p56, v_u_14, -v61 * (0.27 + 0.28 * p57), 6, p58 and 199 or 161, 39, -80 + 15 * p57, v_u_13, p60, 4)
end
local function v_u_136(p82, p83, p84) -- name: blast
	-- upvalues: (copy) v_u_3, (copy) v_u_43, (copy) v_u_18, (copy) v_u_9, (copy) v_u_20, (copy) v_u_13, (copy) v_u_7, (copy) v_u_6, (copy) v_u_8, (copy) v_u_19, (copy) v_u_12, (copy) v_u_10, (copy) v_u_11, (copy) v_u_14, (copy) v_u_21, (copy) v_u_15, (copy) v_u_16, (copy) v_u_17, (copy) v_u_50
	local v85 = 1 - (1 - p83) ^ 3
	local v86 = p83 * p83
	local v87 = 1 - p83
	local v88 = (p84 and 158 or 126) * (0.28 + 0.72 * v85)
	local v89 = p84 and -31 or -5
	local v90 = p84 and 1.36 or 1
	local v91 = v_u_3(p83 * 7)
	v_u_43(p82, v_u_18, 20, 3, 392 * v90, 258 * v90, v89, v_u_9, 0.27 + 0.73 * v86, 0)
	v_u_43(p82, v_u_20, 18, 8, v88 * 2.5, v88 * 2.32, v89 + 44 * p83, v_u_13, v86, 2)
	for v92 = 1, 13 do
		local v93 = (v92 - 1) * 220 / 12 + -103 + 10 * (v92 * 59 % 97 / 97) + 12 * p83
		local v94 = v_u_7((math.rad(v93)))
		local v95 = v_u_6((math.rad(v93)))
		local v96 = v88 * (0.57 + 0.68 * ((v92 * 5 + 2) * 59 % 97 / 97))
		local v97 = v96 * v94 + 9 * p83
		local v98 = v96 * v95 + 27 * p83 * p83
		local v99 = 11 + v87 * (14 + 61 * (v92 * 6 * 59 % 97 / 97))
		local v100 = 20 + v92 * 3 * 59 % 97 / 97 * 68 * v87
		local v101 = v93 + 8 * p83 * (v92 % 3 - 1)
		local v102 = v99 + 7
		local v103 = v100 * 1.68
		local v104 = v_u_8
		local v105 = math.rad(v101)
		v_u_43(p82, v_u_19, v97 + v102 * 0.43 * v_u_7(v105), v98 + v102 * 0.43 * v_u_6(v105), v102 * 1.22, v103, v101 + 180, v104, v86, 1)
		local v106 = v98 - 1
		local v107 = v92 % 3 == 1 and v_u_12 or (v92 % 3 == 0 and v_u_10 or v_u_11)
		local v108 = math.rad(v101)
		v_u_43(p82, v_u_19, v97 + v99 * 0.43 * v_u_7(v108), v106 + v99 * 0.43 * v_u_6(v108), v99 * 1.22, v100, v101 + 180, v107, v86, 2)
	end
	local v109 = v88 * 2.03
	v_u_43(p82, v_u_14, v88 * 0.19, 0, v109, v109 * 0.34, -72 - 20 * v85, v_u_13, v86, 2)
	v_u_43(p82, v_u_21[v91], v88 * 0.16, 1, v109 * 0.8, v109 * 1.17, v89 + p83 * 105, v_u_13, v86, 3)
	if p84 then
		v_u_43(p82, v_u_14, v88 * 0.15, 4, v109 * 1.13, v109 * 0.23, 7 + 22 * p83, v_u_13, v86, 3)
		v_u_43(p82, v_u_15, 22, 1, v88 * 1.65, v88 * 1.66, v89 + 26 * p83, v_u_13, v86, 3)
		v_u_43(p82, v_u_21[7 - v91], 7, -2, v109 * 1.21, v109 * 1.22, 21 - 97 * p83, v_u_11, v86, 4)
	end
	v_u_43(p82, v_u_16, v88 * 0.59, -v88 * 0.24, v88 * 1.26, v88, 165 + v89, v_u_13, v86, 3)
	if p83 < 0.64 then
		local v110 = (p83 / 0.64) ^ 2
		local v111 = (p84 and 177 or 202) * (v_u_6(p83 * 8) * 0.23 + 1)
		for v112 = -1, 1 do
			local v113 = v89 + v112 * (p84 and 36 or 17)
			local v114 = p83 - 0.13
			local v115 = math.max(0, v114) * v111
			local v116 = v_u_7((math.rad(v113))) * v115
			local v117 = v_u_6((math.rad(v113))) * v115
			local v118 = (v111 - v115) * (v112 == 0 and 1 or 0.62)
			local v119 = v87 * (v112 == 0 and 206 or 114)
			local v120 = v119 * 1.6
			local v121 = v_u_8
			local v122 = math.rad(v113)
			v_u_43(p82, v_u_19, v116 + v118 * 0.43 * v_u_7(v122), v117 + v118 * 0.43 * v_u_6(v122), v118 * 1.22, v120, v113 + 180, v121, v110, 3)
			local v123 = v117 - 2
			local v124 = v118 * 1.05
			local v125 = v_u_10
			local v126 = math.rad(v113)
			v_u_43(p82, v_u_19, v116 + v124 * 0.43 * v_u_7(v126), v123 + v124 * 0.43 * v_u_6(v126), v124 * 1.22, v119, v113 + 180, v125, v110, 4)
			local v127 = v117 - 3
			local v128 = v118 * 1.08
			local v129 = v119 * 0.56
			local v130 = v_u_13
			local v131 = math.rad(v113)
			v_u_43(p82, v_u_19, v116 + v128 * 0.43 * v_u_7(v131), v127 + v128 * 0.43 * v_u_6(v131), v128 * 1.22, v129, v113 + 180, v130, v110, 5)
		end
		local v132 = (p84 and 135 or 101) * (1 - p83)
		v_u_43(p82, v_u_18, 1, 0, v132 * 2.23, v132 * 2.1, 0, v_u_11, v110, 4)
		v_u_43(p82, v_u_17, 0, 0, v132 * 0.64, v132 * 0.53, 0, v_u_13, v110, 5)
		v_u_50(p82, 0, 0, v132 * 0.71, v110, v89)
		v_u_50(p82, 0, 0, v132 * 0.42, v110, v89 + 45)
	end
	for v133 = 1, 3 do
		local v134 = v133 * 1.73 - 3.18
		local v135 = v88 * (0.48 + (v133 + 2) * 59 % 97 / 97 * 0.61)
		v_u_50(p82, v135 * v_u_7(v134), v135 * v_u_6(v134), v87 * 15 + 4, v86, 0)
	end
end
function v_u_2.Draw(p137, p138, p139, p140, p141, p142, p143) -- name: Draw
	-- upvalues: (copy) v_u_3, (copy) v_u_55, (copy) v_u_81, (copy) v_u_136
	local v144 = v_u_3(p139)
	local v145 = v_u_3(p140)
	p137.x = v144
	p137.y = v145
	p137.dir = p142
	for _, v146 in pairs(p137.pages) do
		v146.old = v146.n
		v146.n = 0
	end
	local v147 = p138 % 24
	local v148 = p138 >= 24
	if v147 < 5 then
		v_u_55(p137, v147 / 4, v148)
	elseif v147 < 10 then
		v_u_81(p137, (v147 - 5) / 4, v148, p141, p143)
	else
		v_u_136(p137, (v147 - 10) / 13, v148)
	end
	for _, v149 in pairs(p137.pages) do
		for v150 = v149.n + 1, v149.old do
			v149.cels[v150].Visible = false
		end
	end
	p137.root.Visible = true
end
local v_u_151 = {
	12,
	-33,
	-4,
	-52,
	21,
	-19
}
local function v_u_155(p152) -- name: emit
	for _, v153 in pairs(p152.pages) do
		for v154 = v153.n + 1, v153.old do
			v153.cels[v154].Visible = false
		end
	end
	p152.root.Visible = true
end
local function v_u_167(p156, p157, p158, p159, p160, p161, p162, p163, p164) -- name: chip
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	local v165 = p156.pages["@gilt"]
	if not v165 then
		v165 = {
			["n"] = 0,
			["old"] = 0,
			["cels"] = nil,
			["cels"] = {}
		}
		p156.pages["@gilt"] = v165
	end
	v165.n = v165.n + 1
	local v166 = v165.cels[v165.n]
	if not v166 then
		v166 = Instance.new("Frame")
		v166.AnchorPoint = Vector2.new(0.5, 0.5)
		v166.Name = "Gilt"
		v166.BorderSizePixel = 0
		v166.Visible = false
		v166.Parent = p156.root
		v165.cels[v165.n] = v166
	end
	v166.ZIndex = p156.root.ZIndex + p164
	v166.Position = UDim2.fromOffset(p156.x + v_u_3(p157 * 0.5) * 2 * p156.dir, p156.y + v_u_3(p158 * 0.5) * 2)
	v166.Size = UDim2.fromOffset(v_u_5(2, v_u_3(p159 * 0.5) * 2), (v_u_5(2, v_u_3(p160 * 0.5) * 2)))
	v166.Rotation = p161 * p156.dir
	v166.BackgroundColor3 = p162
	v166.BackgroundTransparency = p163
	v166.Visible = true
end
local function v_u_188(p168, p169, p170, p171, p172, p173, p174, p175) -- name: rod
	-- upvalues: (copy) v_u_167, (copy) v_u_8, (copy) v_u_10, (copy) v_u_12, (copy) v_u_43, (copy) v_u_19, (copy) v_u_7, (copy) v_u_6, (copy) v_u_18
	local v176 = p171 - p169
	local v177 = p172 - p170
	local v178 = v176 * v176 + v177 * v177
	local v179 = math.sqrt(v178)
	local v180 = math.atan2(v177, v176)
	local v181 = math.deg(v180)
	local v182 = (p169 + p171) * 0.5
	local v183 = (p170 + p172) * 0.5
	v_u_167(p168, v182, v183, v179 + p173 * 0.55, p173 * 1.15 + 2, v181, v_u_8, 0.22 + 0.78 * p174, 1)
	v_u_167(p168, v182, v183 - 1, v179 + p173 * 0.39, p173 * 0.7, v181, v_u_10, p174, 2)
	if p175 then
		local v184 = v179 * 1.4
		local v185 = 9 * p173
		local v186 = v_u_12
		local v187 = math.rad(v181)
		v_u_43(p168, v_u_19, p169 + v184 * 0.43 * v_u_7(v187), p170 + v184 * 0.43 * v_u_6(v187), v184 * 1.22, v185, v181 + 180, v186, p174, 3)
		v_u_43(p168, v_u_18, p169, p170, p173 * 6, p173 * 5, 0, v_u_10, 0.55 + 0.45 * p174, 2)
	end
end
local function v_u_208(p189, p190, p191, p192, p193, p194, p195) -- name: point
	-- upvalues: (copy) v_u_8, (copy) v_u_43, (copy) v_u_19, (copy) v_u_7, (copy) v_u_6, (copy) v_u_11
	local v196 = p193 - p191
	local v197 = p192 - p190
	local v198 = math.atan2(v196, v197)
	local v199 = math.deg(v198)
	local v200 = p194 * 7
	local v201 = p194 * 10
	local v202 = v_u_8
	local v203 = math.rad(v199)
	v_u_43(p189, v_u_19, p190 + v200 * 0.43 * v_u_7(v203), p191 + v200 * 0.43 * v_u_6(v203), v200 * 1.22, v201, v199 + 180, v202, p195, 1)
	local v204 = p194 * 7.5
	local v205 = p194 * 8
	local v206 = v_u_11
	local v207 = math.rad(v199)
	v_u_43(p189, v_u_19, p190 + v204 * 0.43 * v_u_7(v207), p191 + v204 * 0.43 * v_u_6(v207), v204 * 1.22, v205, v199 + 180, v206, p195, 2)
end
local function v_u_232(p209, p210, p211, p212, p213) -- name: scatter
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_8, (copy) v_u_43, (copy) v_u_19, (copy) v_u_13, (copy) v_u_11
	local v214 = p210 * p210
	for v215 = 1, p212 do
		local v216 = v215 * 71 + p213
		local v217 = -1.56 + (v215 - 1) * 3.36 / p212 + 0.26 * ((v216 + 2) * 59 % 97 / 97)
		local v218 = p211 * (0.63 + 0.68 * ((v216 + 3) * 59 % 97 / 97))
		local v219 = v_u_7(v217) * v218
		local v220 = v_u_6(v217) * v218 + p210 * p210 * 28
		local v221 = (8 + v216 * 59 % 97 / 97 * 21) * (1 - p210 * 0.72)
		local v222 = math.deg(v217) + 38 * p210
		local v223 = v221 * 1.74
		local v224 = 4.7 * v221
		local v225 = v_u_8
		local v226 = math.rad(v222)
		v_u_43(p209, v_u_19, v219 + v223 * 0.43 * v_u_7(v226), v220 + v223 * 0.43 * v_u_6(v226), v223 * 1.22, v224, v222 + 180, v225, v214, 3)
		local v227 = v220 - 1
		local v228 = v221 * 1.78
		local v229 = 3.9 * v221
		local v230 = v215 % 3 == 0 and v_u_13 or v_u_11
		local v231 = math.rad(v222)
		v_u_43(p209, v_u_19, v219 + v228 * 0.43 * v_u_7(v231), v227 + v228 * 0.43 * v_u_6(v231), v228 * 1.22, v229, v222 + 180, v230, v214, 4)
	end
end
function v_u_2.Wind(p233, p234, p235, p236, p237) -- name: Wind
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_4, (copy) v_u_5, (copy) v_u_43, (copy) v_u_18, (copy) v_u_10, (copy) v_u_14, (copy) v_u_13, (copy) v_u_21, (copy) v_u_11, (copy) v_u_7, (copy) v_u_188, (copy) v_u_50, (copy) v_u_208, (copy) v_u_155
	local v238 = p234 >= 172
	if p234 < 20 or p234 >= 113 and p234 < 172 or p234 >= 228 then
		p233.root.Visible = false
	else
		local v239 = v_u_3(p235)
		local v240 = v_u_3(p236)
		p233.x = v239
		p233.y = v240
		p233.dir = p237
		for _, v241 in pairs(p233.pages) do
			v241.old = v241.n
			v241.n = 0
		end
		local v242 = v238 and (p234 - 172) / 51 or (p234 - 20) / 61
		local v243 = math.clamp(v242, 0, 1)
		local v244 = v238 and (p234 - 222) / 6 or (p234 - 99) / 14
		local v245 = math.clamp(v244, 0, 1)
		local v246 = v_u_6(v243 * 3.141592653589793)
		local v247 = (v238 and 137 or 89) * (1.05 - v243 * 0.86) + 9
		local v248 = v_u_5(v245, 1 - v_u_4(v243 * 6, 1))
		local v249 = p234 * 0.116
		local v250 = v238 and 1.25 or 0.85
		v_u_43(p233, v_u_18, 0, 0, 226 * v250, 213 * v250, 0, v_u_10, v248 * 0.81 + 0.19, 1)
		v_u_43(p233, v_u_14, 0, 0, (81 + v247) * v250, 42 * v250, 32 + p234 * 2, v_u_13, v248, 3)
		v_u_43(p233, v_u_21[v_u_3(v243 * 7)], 0, 0, 132 * v250, 132 * v250, -p234 * 5, v_u_11, v248, 3)
		for v251 = 0, 1 do
			local v252 = v249 + 3.141592653589793 * v251
			local v253 = nil
			local v254 = nil
			for v255 = 0, 6 do
				local v256 = v252 - v255 * 0.42
				local v257 = v247 * (v255 * 0.094 + 1)
				local v258 = v_u_7(v256) * v257
				local v259 = v_u_6(v256) * v257 * 0.67 - v258 * 0.32
				if v254 then
					v_u_188(p233, v254, v253, v258, v259, (v246 + 0.7) * (7 - v255) + 3, v248, v255 < 5)
				end
				v254 = v258
				v253 = v259
			end
			v_u_50(p233, v_u_7(v252) * v247, v_u_6(v252) * v247 * 0.67 - v_u_7(v252) * v247 * 0.32, 18 * v250, v248, -16)
		end
		if not v238 and p234 >= 76 then
			local v260 = (p234 - 76) / 22
			local v261 = math.clamp(v260, 0, 1)
			for v262 = -1, 1, 2 do
				local v263 = v262 * 25 + 9
				local v264 = -46
				for v265 = 1, 7 do
					local v266 = v265 / 7
					local v267 = -46 - v266 * (v261 * 269 + 99) * (1 - v262 * 0.19) + v_u_6(v265 * 1.24 + v262) * 10
					local v268 = v262 * (v266 * 48 + 29) + 9 + v266 * v266 * 46
					local v269 = v265 + 8
					local v270 = v265 * 3 + v262
					local v271 = p234 * 0.33
					local v272 = v268 + v269 * v_u_6(v270 + math.floor(v271))
					local v273 = 12 - v265 * 1.32
					v_u_188(p233, v264, v263, v267, v272, v273, v245, v265 < 6)
					if v265 == 3 or v265 == 7 then
						v_u_208(p233, v267, v272, v267 - 43, v272 + v262 * 14, v273 * 1.28, v245)
					end
					v263 = v272
					v264 = v267
				end
			end
		end
		v_u_155(p233)
	end
end
function v_u_2.Palm(p274, p275, p276, p277, p278, p279) -- name: Palm
	-- upvalues: (copy) v_u_3, (copy) v_u_151, (copy) v_u_43, (copy) v_u_18, (copy) v_u_10, (copy) v_u_14, (copy) v_u_13, (copy) v_u_20, (copy) v_u_21, (copy) v_u_15, (copy) v_u_12, (copy) v_u_7, (copy) v_u_6, (copy) v_u_11, (copy) v_u_19, (copy) v_u_188, (copy) v_u_208, (copy) v_u_232, (copy) v_u_8, (copy) v_u_50, (copy) v_u_155
	local v280 = p275 == 7
	local v281 = p276 / (v280 and 0.61 or (p275 < 4 and 0.179 or 0.137))
	if v281 >= 1 or v281 < 0 then
		p274.root.Visible = false
		return 0
	end
	local v282 = v_u_3(p277)
	local v283 = v_u_3(p278)
	p274.x = v282
	p274.y = v283
	p274.dir = p279
	for _, v284 in pairs(p274.pages) do
		v284.old = v284.n
		v284.n = 0
	end
	local v285 = 1 - (1 - v281) ^ 3
	local v286 = 1 - v281
	local v287 = v281 * v281
	local v288 = v280 and 1.88 or 0.77 + 0.043 * p275
	local v289 = (41 + 78 * v285) * v288
	local v290 = v_u_151[p275] or -9
	local v291 = (v280 and 263 or 116 + p275 * 5) * (0.8 + 0.2 * v285)
	v_u_43(p274, v_u_18, 14, 0, 243 * v288, 165 * v288, 0, v_u_10, 0.16 + v287 * 0.84, 1)
	v_u_43(p274, v_u_14, 11 + 29 * v285, 0, 1.91 * v289, v289 * 0.51, v290 + 85, v_u_13, v287, 2)
	if v280 then
		v_u_43(p274, v_u_14, 30, 0, v289 * 1.88, v289 * 0.33, v290 * 3 + 24 * v281, v_u_13, v287, 2)
		v_u_43(p274, v_u_20, 0, 0, v289 * 2.4, v289 * 2.3, 14 + v281 * 45, v_u_13, v287, 2)
		v_u_43(p274, v_u_21[v_u_3(v281 * 7)], 20, 0, v289 * 1.79, v289 * 1.7, 70 * v285, v_u_13, 0.1 + 0.9 * v287, 2)
		v_u_43(p274, v_u_15, 6, 0, v289 * 1.45, v289 * 1.55, -30 * v285, v_u_12, 0.11 + 0.89 * v287, 2)
		for v292 = 1, 7 do
			local v293 = v292 * 25 + -105
			local v294 = math.rad(v293)
			local v295 = v289 * (0.5 + 0.33 * (v292 * 47 * 59 % 97 / 97))
			local v296 = v295 * v_u_7(v294)
			local v297 = v295 * v_u_6(v294)
			local v298 = 24 + 71 * v286
			local v299 = 62 * v286 + 15
			local v300 = v_u_11
			local v301 = math.rad(v293)
			v_u_43(p274, v_u_19, v296 + v298 * 0.43 * v_u_7(v301), v297 + v298 * 0.43 * v_u_6(v301), v298 * 1.22, v299, v293 + 180, v300, v287, 4)
		end
		for v302 = 1, 4 do
			local v303 = v302 * 39 + -103
			local v304 = math.rad(v303)
			local v305 = v281 * 3
			local v306 = math.floor(v305)
			local v307 = 0
			local v308 = 0
			for v309 = 1, 5 do
				local v310 = v304 + (v309 % 2 == 0 and -0.76 or 0.46) + v_u_6(v302 + v306 * 3.3) * 0.27
				local v311 = v289 * (0.16 + 0.16 * ((v309 + v302) * 59 % 97 / 97))
				local v312 = v307 + v_u_7(v310) * v311
				local v313 = v308 + v_u_6(v310) * v311
				local v314 = (18 - v309 * 2.5) * v286 + 3
				v_u_188(p274, v307, v308, v312, v313, v314, v287, true)
				if v309 == 3 then
					local v315 = v312 + v_u_7(v304 + 0.95) * v289 * 0.34
					local v316 = v313 + v_u_6(v304 + 0.95) * v289 * 0.34
					v_u_188(p274, v312, v313, v315, v316, v314 * 0.6, v287, false)
					v_u_208(p274, v315, v316, v315 + v_u_7(v304 + 0.2), v316 + v_u_6(v304 + 0.2), v314 * 0.98, v287)
				elseif v309 == 5 then
					v_u_208(p274, v312, v313, v307 + 1.5 * (v312 - v307), v308 + 1.5 * (v313 - v308), v314 * 1.73, v287)
				end
				v308 = v313
				v307 = v312
			end
		end
	else
		local v317 = p275 % 2 == 1 and -1 or 1
		local v318 = nil
		local v319 = nil
		for v320 = -3, 3 do
			local v321 = v320 * 0.44
			local v322 = (v_u_7(v321) * 0.58 - 0.32) * v289 + v317 * 32 * v_u_6(v321)
			local v323 = v_u_6(v321) * v289 * 0.86
			if v318 then
				v_u_188(p274, v318, v319, v322, v323, 3 + (3 - math.abs(v320)) * 3 * v286, v287, math.abs(v320) < 3)
				if v320 == 3 then
					v_u_208(p274, v322, v323, 2 * v322 - v318, 2 * v323 - v319, 6 * v286 + 3, v287)
				end
			end
			v319 = v323
			v318 = v322
		end
	end
	v_u_232(p274, v281, v289, v280 and 12 or 5, p275 * 7)
	if not v280 or v281 < 0.55 then
		if v280 then
			v287 = (v281 / 0.55) ^ 2 or v287
		end
		for v324 = -1, 1 do
			local v325 = v290 + v324 * (v280 and 37 or 24)
			local v326 = v291 * (v324 == 0 and 1 or 0.52)
			local v327 = (v324 == 0 and 136 or 71) * v286 * v288
			local v328 = v327 * 1.68
			local v329 = v_u_8
			local v330 = math.rad(v325)
			v_u_43(p274, v_u_19, 0 + v326 * 0.43 * v_u_7(v330), 0 + v326 * 0.43 * v_u_6(v330), v326 * 1.22, v328, v325 + 180, v329, v287, 3)
			local v331 = v326 * 1.07
			local v332 = v327 * 1.18
			local v333 = v324 == 0 and v_u_11 or v_u_10
			local v334 = math.rad(v325)
			v_u_43(p274, v_u_19, 0 + v331 * 0.43 * v_u_7(v334), 0 + v331 * 0.43 * v_u_6(v334), v331 * 1.22, v332, v325 + 180, v333, v287, 4)
			local v335 = v326 * 1.09
			local v336 = v327 * 0.49
			local v337 = v_u_13
			local v338 = math.rad(v325)
			v_u_43(p274, v_u_19, 0 + v335 * 0.43 * v_u_7(v338), 0 + v335 * 0.43 * v_u_6(v338), v335 * 1.22, v336, v325 + 180, v337, v287, 5)
		end
		local v339 = (v280 and 120 or 68) * v286
		local v340 = math.rad(v290)
		v_u_188(p274, 0, 0, v339 * 0.54 * v_u_7(v340), v339 * 0.54 * v_u_6(v340), 25 * v288 * v286, v287, true)
		v_u_188(p274, v339 * 0.54 * v_u_7(v340), v339 * 0.54 * v_u_6(v340), v339 * 1.21 * v_u_7(v340), v339 * 1.21 * v_u_6(v340), 10 * v288 * v286, v287, true)
		v_u_43(p274, v_u_21[v_u_3(7 * v281)], 0, 0, 123 * v288, 139 * v288, 160 * v281, v_u_11, v287, 4)
		v_u_50(p274, 0, 0, (v280 and 127 or 57) * v286, v287, v290)
		v_u_50(p274, 0, 0, (v280 and 68 or 22) * v286, v287, v290 + 45)
	end
	v_u_155(p274)
	return (p275 % 2 == 1 and 1 or -1) * v286
end
function v_u_2.Prime(p341, p342) -- name: Prime
	-- upvalues: (copy) v_u_2
	if not p341.primed then
		p341.primed = true
		v_u_2.Draw(p341, 34, 0, 0, 1, 1, 0)
		v_u_2.Draw(p342, 29, 0, 0, 1, 1, 0)
		for _, v343 in { p341, p342 } do
			for _, v344 in pairs(v343.pages) do
				for _, v345 in v344.cels do
					v345.Position = UDim2.fromOffset(2, 2)
					v345.Size = UDim2.fromOffset(2, 2)
					if v345:IsA("Frame") then
						v345.Visible = false
					else
						v345.ImageTransparency = 0.999
					end
				end
			end
			v343.root.Visible = true
		end
	end
end
return table.freeze(v_u_2)
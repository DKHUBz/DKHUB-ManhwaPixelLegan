-- Path : ReplicatedStorage.ManhwaPixel.DuetImpact
local v1 = {}
local v_u_2 = math.clamp
local _ = math.floor
local v_u_3 = math.sin
local v_u_4 = math.cos
local v_u_5 = math.round
local v_u_6 = math.abs
local function v11(p7, p8, p9, p10) -- name: palette
	return {
		Color3.fromHex(p7),
		Color3.fromHex(p8),
		Color3.fromHex(p9),
		Color3.fromHex(p10),
		Color3.fromHex("fffef3")
	}
end
local v_u_12 = v11("1a0e20", "8a3825", "f49f37", "ffea89")
v11("210c22", "831841", "e33760", "ffbb83")
local v_u_13 = v11("100d3d", "243fc3", "339afd", "98f6ff")
local v_u_14 = v11("141839", "4a459e", "918afa", "b8faff")
local v_u_15 = v11("130b27", "481381", "ab46fa", "f7baff")
local v_u_16 = v11("0e162d", "215991", "4db5ec", "dbffff")
local v_u_17 = v11("100520", "451f96", "7b65ff", "d5d5ff")
local function v_u_21(p18, p19, p20) -- name: paint
	-- upvalues: (copy) v_u_12, (copy) v_u_16, (copy) v_u_14, (copy) v_u_13, (copy) v_u_15, (copy) v_u_17
	if (p18 == "HY" or p18 == "YR") and p19 == 1 then
		return p20 and v_u_12 or v_u_16
	elseif p18 == "HY" then
		return p20 and v_u_12 or v_u_14
	elseif p18 == "YR" then
		return p20 and v_u_13 or v_u_16
	elseif (p18 == "FO" or p18 == "JF") and p19 == 1 then
		return p20 and v_u_13 or v_u_14
	elseif p18 == "FO" or p18 == "JO" and p19 == 1 then
		return v_u_15
	elseif p18 == "JS" and p19 == 2 then
		return p20 and v_u_17 or v_u_16
	else
		return p20 and v_u_15 or v_u_14
	end
end
function v1.Setup(p22, p23) -- name: Setup
	p22.ink = {
		["back"] = nil,
		["front"] = nil,
		["used"] = 0,
		["pool"] = nil,
		["back"] = p23.ground,
		["front"] = p23.effects,
		["pool"] = {}
	}
end
function v1.Reset(p24) -- name: Reset
	local v25 = p24.ink
	for v26 = 1, v25.used do
		v25.pool[v26].Visible = false
	end
	v25.used = 0
end
function v1.Free(p27) -- name: Free
	for _, v28 in ipairs(p27.ink.pool) do
		v28:Destroy()
	end
end
local function v_u_43(p29, p30, p31, p32, p33, p34, p35, p36) -- name: tile
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	if p35 >= 0.045 and (p29.used < p29.limit and (p32 >= 0.65 and p33 >= 0.65)) then
		p29.used = p29.used + 1
		local v37 = p29.pool[p29.used]
		local v38 = p36 < 50 and p29.back or p29.front
		if v37 then
			if v37.Parent ~= v38 then
				v37.Parent = v38
			end
		else
			v37 = Instance.new("Frame")
			v37.Name = "DuetPixel"
			v37.BorderSizePixel = 0
			v37.AnchorPoint = Vector2.new(0.5, 0.5)
			v37.Visible = false
			v37.ZIndex = p36
			v37.Parent = v38
			p29.pool[p29.used] = v37
		end
		v37.ZIndex = p36
		v37.Position = UDim2.fromOffset(v_u_5(p30 * 0.5) * 2, v_u_5(p31 * 0.5) * 2)
		local v39 = UDim2.fromOffset
		local v40 = v_u_5(p32 * 0.5) * 2
		local v41 = math.max(2, v40)
		local v42 = v_u_5(p33 * 0.5) * 2
		v37.Size = v39(v41, (math.max(2, v42)))
		v37.BackgroundColor3 = p34
		v37.BackgroundTransparency = 1 - v_u_2(p35, 0, 1)
		v37.Visible = true
	end
end
local function v_u_52(p44, p45, p46, p47, p48, p49, p50, p51) -- name: gem
	-- upvalues: (copy) v_u_43
	v_u_43(p44, p45, p46, p47 * 0.26, p48, p49[3], p50 * 0.88, p51)
	v_u_43(p44, p45, p46, p47, p48 * 0.23, p49[4], p50, p51)
	v_u_43(p44, p45, p46, p47 * 0.45, p48 * 0.48, p49[5], p50, p51 + 1)
end
local function v_u_74(p53, p54, p55, p56, p57, p58, p59, p60, p61, p62) -- name: edge
	-- upvalues: (copy) v_u_6, (copy) v_u_43
	local v63 = p53.low and 7 or 14
	local v64 = p58 / v63
	local v65 = p56 * v64
	local v66 = p57 * v64
	for v67 = 1, v63 do
		local v68 = (v67 - 0.5) / v63
		local v69 = (v68 - 0.49) * v63
		local v70 = (1 - v_u_6(v68 * 2 - 1) ^ 0.66) * p59 + 1
		local v71 = p54 + v65 * v69
		local v72 = p55 + v66 * v69
		local v73 = v70 * (p62 and -1 or 1)
		if not p53.low then
			v_u_43(p53, v71, v72 + v73 * 0.64, v_u_6(v65) + v70 * 2.4, v_u_6(v66) + v70 * 2.2, p60[1], p61 * 0.91, 109)
			v_u_43(p53, v71, v72 + v73 * 0.25, v_u_6(v65) + v70, v_u_6(v66) + v70 * 1.68, p60[3], p61, 113)
		end
		v_u_43(p53, v71, v72, v_u_6(v65) + v70 * 0.45 + 1, v_u_6(v66) + v70 * 0.6 + 1, p60[5], p61, 114)
	end
end
local function v_u_81(p75, p76, p77, p78, p79, p80) -- name: star
	-- upvalues: (copy) v_u_43
	v_u_43(p75, p76, p77, p78 * 1.9, 6, p79[3], p80 * 0.88, 115)
	v_u_43(p75, p76, p77, p78 * 0.2, p78 * 1.37, p79[3], p80 * 0.95, 115)
	v_u_43(p75, p76, p77, p78 * 0.68, p78 * 0.28, p79[4], p80 * 0.93, 116)
	v_u_43(p75, p76, p77, p78 * 0.32, p78 * 0.62, p79[4], p80 * 0.93, 116)
	v_u_43(p75, p76, p77, p78 * 0.23, p78 * 0.39, p79[5], p80, 117)
	v_u_43(p75, p76, p77, p78 * 1.5, 3, p79[5], p80, 117)
	v_u_43(p75, p76, p77, 4, p78 * 1.05, p79[5], p80, 117)
end
local function v_u_104(p82, p83, p84, p85, p86, p87, p88, p89) -- name: sparks
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_3, (copy) v_u_43, (copy) v_u_6, (copy) v_u_52
	if p86 >= 0 and p86 <= 0.7 then
		local v90 = 1 - (1 - v_u_2(p86 / 0.65, 0, 1)) ^ 3
		local v91 = v_u_2((p86 - 0.13) / 0.52, 0, 1)
		local v92 = 1 - v91 * v91 * (3 - 2 * v91)
		for v93 = 1, p82.low and 5 or 15 do
			local v94 = v93 * 2.39996 + p89
			local v95 = (v93 * 19 % 37 * 0.016 + 0.52) * p88
			local v96 = (v_u_4(v94) + 0.28) * p85
			local v97 = v_u_3(v94) * 0.73 - 0.18
			local v98 = v95 * v96 * v90
			local v99 = v95 * v97 * v90 + 240 * p86 * p86
			local v100 = p83 + v98
			local v101 = p84 + v99
			local v102 = (v93 % 4 + 1) * 2 * (1 - v90 * 0.66)
			local v103 = (1 - v90) * 18 + 1
			v_u_43(p82, v100, v101, v102 + v_u_6(v96) * v103, v102 + v_u_6(v97) * v103 * 0.72, p87[v93 % 3 + 3], v92, 115)
			if v93 % 3 ~= 0 or p82.low then
				continue
			end
			v_u_43(p82, v100 - v98 * 0.09, v101 - v99 * 0.09, v102 + 2, 3, p87[3], v92 * 0.54, 113)
			if v93 % 2 ~= 0 then
				continue
			end
			v_u_52(p82, v100, v101, v102 * 3, v102 * 4, p87, v92, 116)
		end
	end
end
local function v_u_117(p105, p106, p107, p108, p109, p110) -- name: landing
	-- upvalues: (copy) v_u_2, (copy) v_u_43, (copy) v_u_3
	if p108 >= 0 and p108 <= 0.48 then
		local v111 = (1 - (1 - p108 / 0.48) ^ 3) * p110
		local v112 = v_u_2(p108 / 0.48, 0, 1)
		local v113 = 1 - v112 * v112 * (3 - 2 * v112)
		for v114 = -1, 1, 2 do
			v_u_43(p105, p106 + v114 * v111 * 0.6, p107 + 3, v111 * 0.82, 8 * v113, p109[2], v113 * 0.63, 29)
			v_u_43(p105, p106 + v114 * v111 * 0.8, p107, 4 + v111 * 0.51, 4, p109[4], v113 * 0.94, 30)
			v_u_43(p105, p106 + v114 * v111 * 0.94, p107 - 5, 8 + v111 * 0.22, 3, p109[5], v113 * 0.85, 30)
			if p105.low then
				continue
			end
			for v115 = 1, 4 do
				local v116 = (v115 % 3 * 8 + 13) * p110 / 180 * v_u_3(3.141592653589793 * p108 / 0.48)
				v_u_43(p105, p106 + v114 * v111 * (v115 * 0.13 + 0.42), p107 - v116, v115 * 2 + 6, 4, p109[v115 % 2 + 3], v113 * 0.87, 31)
			end
		end
	end
end
local function v_u_130(p118, p119, p120, p121, p122, p123) -- name: lens
	-- upvalues: (copy) v_u_2, (copy) v_u_52, (copy) v_u_4, (copy) v_u_3
	local v124 = v_u_2((p121 + 0.13) / 0.48, 0, 1)
	if v124 > 0 and v124 < 1 then
		local v125 = 3.141592653589793 * v124
		local v126 = math.sin(v125) ^ 0.56
		for v127 = 1, p118.low and 4 or 9 do
			local v128 = 6.283185307179586 * v127 / (p118.low and 4 or 9) + v124 * 0.51
			local v129 = v124 * 48 + 66
			v_u_52(p118, p119 + v_u_4(v128) * v129 * p123, p120 + v_u_3(v128) * v129, v126 * 9 + 5, v126 * 20 + 6, p122, v126, 109)
		end
	end
end
local function v_u_153(p131, p132, p133, p134, p135, p136, p137, p138, p139) -- name: impact
	-- upvalues: (copy) v_u_2, (copy) v_u_74, (copy) v_u_43, (copy) v_u_52, (copy) v_u_4, (copy) v_u_3, (copy) v_u_81, (copy) v_u_104
	if p137 >= 0 and p137 <= 0.72 then
		local v140 = p139 and 1.14 or 0.95
		local v141 = 1 - (1 - v_u_2(p137 / 0.23, 0, 1)) ^ 3
		local v142 = v_u_2((p137 - 0.048) / 0.22, 0, 1)
		local v143 = 1 - v142 * v142 * (3 - 2 * v142)
		local v144 = (v141 * 0.5 + 0.75) * v140
		local v145 = p133.finish
		if p132 == "HY" and v145 then
			v_u_74(p131, p134 - 39 * p136, p135, p136, -0.075, (v141 * 275 + 332) * v140, 38 * v144, p138, v143, false)
			if not p131.low then
				v_u_43(p131, p134 + p136 * 55, p135 - 24, (v141 * 275 + 110) * v140, 5, p138[4], v143 * 0.7, 114)
				v_u_43(p131, p134 - p136 * 72, p135 + 22, 395 * v140, 4, p138[3], v143, 114)
			end
		elseif p132 == "YR" and v145 then
			v_u_74(p131, p134, p135, p136, 0.62, (v141 * 270 + 180) * v140, 34 * v144, p138, v143, false)
		elseif p132 == "JS" and v145 then
			v_u_74(p131, p134, p135, p136, -0.6, (v141 * 211 + 156) * v140, 27 * v144, p138, v143, true)
			v_u_74(p131, p134, p135, -p136, -0.87, (v141 * 147 + 157) * v140, 23 * v144, p138, v143, false)
		elseif p132 == "JS" then
			v_u_74(p131, p134 - 44 * p136, p135 + 28, p136, -0.09, (v141 * 217 + 141) * v140, 22 * v144, p138, v143, true)
		elseif p132 == "JF" and v145 then
			v_u_74(p131, p134 - 18 * p136, p135, p136, -0.82, (v141 * 160 + 202) * v140, 27 * v144, p138, v143, true)
		elseif p132 == "JO" and v145 then
			v_u_74(p131, p134 - p136 * 22, p135, p136, -0.44, (v141 * 215 + 225) * v140, 34 * v144, p138, v143, true)
		elseif p132 == "JO" or p132 == "FO" and v145 then
			for v146 = -1, 1, 2 do
				local v147 = (1 - v141) * 74 + 16
				v_u_43(p131, p134, p135 + v146 * v147, 200 * v140 * (1 - v141), 10, p138[3], v143 * 0.9, 114)
				v_u_43(p131, p134, p135 + v146 * v147 * 0.87, 245 * v140 * (1 - v141), 4, p138[5], v143 * 0.95, 115)
			end
		else
			for v148 = 1, p131.low and 4 or 8 do
				local v149 = v148 * 3.141592653589793 * 0.25 + p137 * 0.83
				v_u_52(p131, p134 + p136 * v_u_4(v149) * v141 * 114, p135 + v_u_3(v149) * v141 * 106, (1 - v141) * 28 + 9, (1 - v141) * 61 + 12, p138, v143, 113)
			end
		end
		if p137 < 0.23 then
			local v150 = v_u_81
			local v151 = (v145 and 124 or 80) * v140
			local v152 = v_u_2(p137 / 0.23, 0, 1)
			v150(p131, p134, p135, v151 * (1 - v152 * v152 * (3 - 2 * v152)), p138, v143)
		end
		v_u_104(p131, p134, p135, p136, p137, p138, (v145 and 261 or 158) * v140, p133.j == 1 and 0.05 or 0.89)
	end
end
function v1.Draw(p154, p155, p156, p157, p158, _) -- name: Draw
	-- upvalues: (copy) v_u_130, (copy) v_u_21, (copy) v_u_117, (copy) v_u_153, (copy) v_u_43
	local v159 = p154.ink
	local v160 = v159.used
	v159.used = 0
	v159.low = p155.reducedLayers or p155.c.p.settings.dataSaver
	v159.limit = v159.low and 58 or 164
	local v161 = p156.k
	local v162 = p154.layers[2]
	if (v161 == "HY" or v161 == "YR") and v162.px then
		v_u_130(v159, v162.px, v162.py - 76, p157 - 1.5, v_u_21(v161, 1, p156.keys[1]:sub(-1) == "A"), p158)
	end
	for v163 = #p156.contacts, 1, -1 do
		local v164 = p156.contacts[v163]
		local v165 = p155.clock - v164.at
		local v166
		if p156.keys[v164.j]:sub(-1) == "A" or v161 == "FO" and v164.j == 2 then
			v166 = true
		elseif v161 == "JO" then
			v166 = v164.j == 1
		else
			v166 = false
		end
		local v167 = v_u_21(v161, v164.j, v166)
		local v168 = p156.land[v164.j] or p156.home
		if not v164.x then
			local v169 = p155.views[v164.target]
			local v170 = v168[1]
			local v171 = v168[2]
			v164.x = v170
			v164.y = v171
			if v169 and v169.x then
				local v172 = v169.x
				local v173 = v169.y
				v164.x = v172
				v164.y = v173
			end
		end
		if v164.guard then
			if not v162.px then
				continue
			end
			v_u_117(v159, v162.px, v162.ground, v165, v167, 125)
		else
			v_u_153(v159, v161, v164, v164.x, v164.y - 89, p158, v165, v167, v166)
			if not v164.finish then
				continue
			end
			v_u_117(v159, v164.x, v164.y + 4, v165, v167, 232)
		end
	end
	for v174 = 1, 2 do
		local v175 = p154.layers[v174]
		if not v175.px then
			continue
		end
		local v176 = v_u_21(v161, v174, p156.keys[v174]:sub(-1) == "A")
		local v177 = v175.px
		local v178 = v175.py
		local v179 = p157 - (v174 == 1 and 1.5 or (v161 == "JF" and 2.15 or 1.85))
		if (v174 ~= 2 or v161 == "FO") and (v174 ~= 1 or v161 ~= "JS") then
			continue
		end
		if v179 > -0.24 and v179 < 0.05 then
			local v180 = 3.141592653589793 * (v179 + 0.24) / 0.29
			local v181 = math.sin(v180)
			for v182 = 1, v159.low and 3 or 9 do
				local v183 = (v182 * 59 % 137 + 58) * v181
				v_u_43(v159, v177 - p158 * (v183 * 0.5 + 30), v178 - 14 - v182 * 15, v183, v182 % 3 + 2, v176[v182 % 3 + 3], v181 * 0.78, 103)
			end
		end
		v_u_117(v159, v177, v175.ground, v179 - (v174 == 1 and 0.63 or 0.73), v176, 154)
	end
	for v184 = v159.used + 1, v160 do
		v159.pool[v184].Visible = false
	end
end
return table.freeze(v1)
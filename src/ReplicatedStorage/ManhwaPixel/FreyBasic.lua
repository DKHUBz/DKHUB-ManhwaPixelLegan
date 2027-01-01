-- Path : ReplicatedStorage.ManhwaPixel.FreyBasic
local v_u_1 = require(script.Parent.FreyAssets)
local v_u_2 = require(script.Parent.FreySpells)
local v_u_3 = {}
local v_u_4 = math.clamp
local v_u_5 = math.round
local v_u_6 = {
	173,
	223,
	217,
	179,
	159,
	234,
	192,
	0,
	184,
	229,
	220,
	184,
	163,
	234,
	204
}
local v_u_7 = {
	90,
	136,
	103,
	21,
	142,
	111,
	44,
	0,
	114,
	128,
	96,
	18,
	131,
	102,
	43
}
local v_u_8 = {
	{ 0.815, 1.9, 1.6 },
	{ 1.865, 2.93, 1.35 },
	{ 11.093, 12.085, 1.28 },
	{ 11.245, 12.01, 0.9 }
}
function v_u_3.Prime(p9, p10, p11) -- name: Prime
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_5, (copy) v_u_4
	if not p9.basicLayers then
		p9.basicLayers = {}
		for v12 = 1, 6 do
			local v13 = p11(p9.image.Parent, "FreyBolt_" .. p10.id .. "_" .. v12, v12 + 93)
			v13.AnchorPoint = Vector2.new(0.5, 0.5)
			p9.basicLayers[v12] = v13
		end
	end
	local v14 = p9.basicLayers
	if p10.awake then
		local v15 = v14[1]
		local v16 = v_u_1.FX
		local v17 = v_u_2[3]
		v15.Image = v16[v17.frames[v_u_4(v_u_5((1.13 - v17.start) * v17.fps) + 1, 1, #v17.frames)][1]]
		local v18 = v14[3]
		local v19 = v_u_1.FX
		local v20 = v_u_2[3]
		v18.Image = v19[v20.frames[v_u_4(v_u_5((1.1 - v20.start) * v20.fps) + 1, 1, #v20.frames)][1]]
	else
		local v21 = v14[1]
		local v22 = v_u_1.FX
		local v23 = v_u_2[1]
		v21.Image = v22[v23.frames[v_u_4(v_u_5((0.55 - v23.start) * v23.fps) + 1, 1, #v23.frames)][1]]
		local v24 = v14[2]
		local v25 = v_u_1.FX
		local v26 = v_u_2[3]
		v24.Image = v25[v26.frames[v_u_4(v_u_5((1.1 - v26.start) * v26.fps) + 1, 1, #v26.frames)][1]]
	end
end
function v_u_3.Begin(p27, p28, p29, p30) -- name: Begin
	-- upvalues: (copy) v_u_3, (copy) v_u_8
	if not p27.basicLayers then
		v_u_3.Prime(p27, p29, p30)
	end
	local v31 = (p29.attackCount or 1) % 3 == 2
	local v32 = v_u_8[(p29.awake and 3 or 1) + (v31 and 1 or 0)]
	p27.basic = {
		["at"] = p28.time,
		["target"] = p28.t,
		["awake"] = p29.awake,
		["second"] = v31,
		["clip"] = v32
	}
	p27.voice.PlaybackRegion = NumberRange.new(v32[1], v32[2])
end
function v_u_3.Stop(p33, p34) -- name: Stop
	p33.basic = nil
	if p33.basicLayers then
		for _, v35 in ipairs(p33.basicLayers) do
			if p34 then
				v35:Destroy()
			else
				v35.Visible = false
			end
		end
		if p34 then
			p33.basicLayers = nil
		end
	end
end
function v_u_3.Contact(p36, p37, p38) -- name: Contact
	local v39
	if p36 then
		v39 = p36.basic
	else
		v39 = p36
	end
	if not v39 or (p37.special or (p37.sourceKind or (p37.time - v39.at < 0.32 or p37.time - v39.at > 0.56))) then
		return false, false
	end
	v39.target = p37.t
	v39.impact = p37.time
	v39.connected = p38
	return true, p36.voice.IsReady
end
local function v_u_58(p40, p41, p42, p43) -- name: sound
	-- upvalues: (copy) v_u_4
	local v44 = p41.voice
	if not v44.IsReady then
		return
	end
	local v45 = p40.c.audio
	local v46 = p40.c.b
	local v47 = p42.clip
	local v48, v49, v50 = table.unpack(v47)
	local v51 = v48 + v50 * p43
	if v46.paused or (v46.choice or (v46.done or (v46.rescueLeft or (v45.muted or (v45.volume <= 0 or (not p40.c.p.settings.sfx or (p42.connected == false or not p42.connected and p43 >= 0.385))))))) or v49 - 0.015 <= v51 then
		if v44.IsPlaying then
			v44:Stop()
		end
		return
	end
	v44.PlaybackSpeed = v_u_4(v50 * (v46.speed or 1), 0.5, 6)
	local v52 = v_u_4(v45.volume * 0.075, 0, 0.8)
	local v53 = v_u_4((p43 - 0) / 0.018, 0, 1)
	local v54 = v52 * (v53 * v53 * (3 - v53 * 2))
	local v55 = v49 - 0.1
	local v56 = v_u_4((v51 - v55) / (v49 - v55), 0, 1)
	v44.Volume = v54 * (1 - v56 * v56 * (3 - v56 * 2))
	if v44.IsPlaying then
		local v57 = v44.TimePosition - v51
		if math.abs(v57) > 0.12 then
			v44.TimePosition = v51
			if not v44.IsPlaying then
				v44:Play()
			end
		end
	else
		v44.TimePosition = v51
		if not v44.IsPlaying then
			v44:Play()
		end
		return
	end
end
local function v_u_99(p59, p60, p61, p62, p63, p64, p65, p66, p67, p68, p69, p70, p71, p72, p73) -- name: patch
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_4
	if p73 <= 0.015 then
		return
	else
		local v74 = p60[6]
		local v75 = math.max(p61, v74)
		local v76 = p60[7]
		local v77 = math.max(p62, v76)
		local v78 = p60[6] + p60[8]
		local v79 = math.min(p63, v78)
		local v80 = p60[7] + p60[9]
		local v81 = math.min(p64, v80)
		if v79 <= v75 or v81 <= v77 then
			return
		else
			local v82 = p60[4] / p60[8]
			local v83 = p60[5] / p60[9]
			local v84 = v_u_5((v75 - p60[6]) * v82)
			local v85 = v_u_5((v79 - p60[6]) * v82)
			local v86 = v_u_5((v77 - p60[7]) * v83)
			local v87 = v_u_5((v81 - p60[7]) * v83)
			if v85 > v84 and v87 > v86 then
				local v88 = ((v75 + v79) * 0.5 - p65) * p69
				local v89 = ((v77 + v81) * 0.5 - p66) * p70
				local v90 = math.cos(p71)
				local v91 = math.sin(p71)
				local v92 = v_u_1.FX[p60[1]]
				if p59.Image ~= v92 then
					p59.Image = v92
				end
				p59.ImageRectOffset = Vector2.new(p60[2] + (p72 == 1 and v84 and v84 or v85), p60[3] + v86)
				p59.ImageRectSize = Vector2.new((v85 - v84) * p72, v87 - v86)
				p59.Position = UDim2.fromOffset(v_u_5(p67 + p72 * (v88 * v90 - v89 * v91)), (v_u_5(p68 + v88 * v91 + v89 * v90)))
				local v93 = UDim2.fromOffset
				local v94 = (v79 - v75) * p69
				local v95 = math.ceil(v94)
				local v96 = math.max(1, v95)
				local v97 = (v81 - v77) * p70
				local v98 = math.ceil(v97)
				p59.Size = v93(v96, (math.max(1, v98)))
				p59.Rotation = math.deg(p71) * p72
				p59.ImageTransparency = 1 - v_u_4(p73, 0, 1)
				p59.Visible = true
			end
		end
	end
end
local function v_u_114(p100, p101) -- name: motion
	-- upvalues: (copy) v_u_4
	local v102 = p100.second
	local v103
	if p100.awake then
		v103 = v102 and 0.3 or 0.24
	else
		v103 = v102 and 0.17 or 0.13
	end
	local v104
	if p101 < 0.075 then
		v104 = 4
	elseif p101 < v103 then
		v104 = v102 and 3 or 2
	elseif p101 < 0.47 then
		v104 = v102 and 5 or 2
	else
		v104 = p101 < 0.6 and 2 or (p101 < 0.7 and 4 or 0)
	end
	local v105 = -(v102 and 9 or 6)
	local v106 = v103 * 0.8
	local v107 = v_u_4((p101 - 0) / (v106 - 0), 0, 1)
	local v108 = v105 * (v107 * v107 * (3 - v107 * 2))
	local v109 = v103 - 0.045
	local v110 = v103 + 0.055
	local v111 = v_u_4((p101 - v109) / (v110 - v109), 0, 1)
	local v112 = v108 + (v102 and 21 or 14) * (v111 * v111 * (3 - v111 * 2))
	local v113 = v_u_4((p101 - 0.37) / 0.32999999999999996, 0, 1)
	return v112 * (1 - v113 * v113 * (3 - v113 * 2)), v104
end
local function v_u_181(p115, p116, p117, p118, p119, p120, p121, p122, p123, p124, p125) -- name: missile
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_5, (copy) v_u_99
	local v126 = p115.second
	local v127 = v126 and 0.225 or 0.19
	local v128 = v126 and 1.09 or 0.92
	local v129 = v_u_4((p117 - 0) / (v127 - 0), 0, 1)
	local v130 = v129 * v129 * (3 - v129 * 2)
	local v131 = v_u_4((p117 - 0.31) / 0.22000000000000003, 0, 1)
	local v132 = 1 - v131 * v131 * (3 - v131 * 2)
	local v133 = p125 * 0.22
	local v134 = math.min(v133, v126 and 53 or 43)
	local v135 = p119 + p123 * math.cos(p124) * v134
	local v136 = p120 + math.sin(p124) * v134
	local v137 = v126 and 1.65 + 0.30000000000000004 * v130 or 0.55 + 0.29999999999999993 * v130
	local v138 = v_u_2[1]
	local v139 = v138.frames[v_u_4(v_u_5((v137 - v138.start) * v138.fps) + 1, 1, #v138.frames)]
	if v126 then
		v_u_99(p116[1], v139, 211, 135, 306, 295, 250, 216, v135, v136, v128, v128, p124, p123, v132)
	else
		v_u_99(p116[1], v139, 209, 113, 303, 248, 239, 184, v135, v136, v128, v128, p124, p123, v132)
	end
	if p117 < v127 + 0.07 then
		local v140 = v_u_2[3]
		local v141 = v140.frames[v_u_4(v_u_5((1.1 - v140.start) * v140.fps) + 1, 1, #v140.frames)]
		local v142 = v127 - 0.075
		local v143 = v127 + 0.012
		local v144 = v_u_4((p117 - v142) / (v143 - v142), 0, 1)
		local v145 = v144 * v144 * (3 - v144 * 2)
		local v146 = v_u_99
		local v147 = p116[2]
		local v148 = p119 + (v135 - p119) * v145
		local v149 = p120 + (v136 - p120) * v145
		local v150 = 0.6 + v130 * 0.45
		local v151 = 0.6 + v130 * 0.45
		local v152 = v127 + 0.07
		local v153 = v_u_4((p117 - v127) / (v152 - v127), 0, 1)
		v146(v147, v141, 102, 43, 215, 190, 181, 145, v148, v149, v150, v151, 0, p123, 1 - v153 * v153 * (3 - v153 * 2))
	end
	if v127 <= p117 and not p115.impact then
		local v154 = v_u_4((p117 - v127) / (0.4 - v127), 0, 1)
		local v155 = v134 + (p125 - v134) * v154
		local v156 = p119 + p123 * v155 * math.cos(p124)
		local v157 = p120 + v155 * math.sin(p124)
		local v158 = v128 * 1.18
		local v159 = v155 / 145
		local v160 = math.max(0.25, v159)
		local v161 = math.min(v158, v160)
		if v126 then
			local v162 = v_u_99
			local v163 = p116[3]
			local v164 = v_u_2[1]
			v162(v163, v164.frames[v_u_4(v_u_5((2.35 - v164.start) * v164.fps) + 1, 1, #v164.frames)], 270, 156, 515, 282, 425, 225, v156, v157, v161, v128, p124, p123, 1)
		else
			local v165 = v_u_99
			local v166 = p116[3]
			local v167 = v_u_2[1]
			v165(v166, v167.frames[v_u_4(v_u_5((1.3 - v167.start) * v167.fps) + 1, 1, #v167.frames)], 230, 123, 447, 240, 389, 178, v156, v157, v161, v128, p124, p123, 1)
		end
	end
	if p115.connected and (p118 >= 0 and p118 < 0.36) then
		local v168 = (v126 and 2.4 or 1.45) + p118 * 1.17
		local v169 = v_u_2[1]
		local v170 = v169.frames[v_u_4(v_u_5((v168 - v169.start) * v169.fps) + 1, 1, #v169.frames)]
		local v171 = v126 and 1.03 or 0.93
		local v172 = v_u_99
		local v173 = p116[4]
		local v174 = v_u_4((p118 - 0.17) / 0.18999999999999997, 0, 1)
		v172(v173, v170, 291, 50, 640, 350, 447, v126 and 225 or 178, p121, p122, v171, v171, p124, p123, 1 - v174 * v174 * (3 - v174 * 2))
		if p118 < 0.135 then
			local v175 = 1 + p118 * 3
			local v176 = v_u_99
			local v177 = p116[5]
			local v178 = v_u_2[1]
			local v179 = v178.frames[v_u_4(v_u_5((2.4 - v178.start) * v178.fps) + 1, 1, #v178.frames)]
			local v180 = v_u_4((p118 - 0.03) / 0.10500000000000001, 0, 1)
			v176(v177, v179, 366, 133, 575, 315, 447, 225, p121, p122, v175, v175, v126 and -0.93 or 0.78, p123, 0.83 * (1 - v180 * v180 * (3 - v180 * 2)))
		end
	end
end
local function v_u_222(p182, p183, p184, p185, p186, p187, p188, p189, p190, p191, p192) -- name: beam
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_5, (copy) v_u_99
	local v193 = p182.second
	local v194 = v193 and 0.91 or 0.72
	local v195 = v_u_4((p184 - 0.005) / 0.225, 0, 1)
	local v196 = v195 * v195 * (3 - v195 * 2)
	local v197 = v_u_4((p184 - 0.41) / 0.15999999999999998, 0, 1)
	local v198 = v196 * (1 - v197 * v197 * (3 - v197 * 2))
	local v199 = v_u_4((p184 - 0.13) / 0.26, 0, 1)
	local v200 = 1.13 + 0.42000000000000015 * (v199 * v199 * (3 - v199 * 2))
	local v201 = v_u_2[3]
	local v202 = v201.frames[v_u_4(v_u_5((v200 - v201.start) * v201.fps) + 1, 1, #v201.frames)]
	local v203 = p192 * 0.25
	local v204 = math.min(v203, v193 and 65 or 49)
	if p184 < 0.56 then
		v_u_99(p183[1], v202, 214, 101, 284, 288, 245, 196, p186 + p190 * math.cos(p191) * v204, p187 + math.sin(p191) * v204, v194, v194, p191, p190, v198)
		if v193 then
			v_u_99(p183[2], v202, 284, 118, 355, 275, 319, 196, p186 + p190 * math.cos(p191) * v204 * 1.94, p187 + math.sin(p191) * v204 * 1.94, v194, v194, p191, p190, v198)
		end
	end
	if p184 < 0.43 then
		local v205 = v_u_2[3]
		local v206 = v205.frames[v_u_4(v_u_5((1.1 - v205.start) * v205.fps) + 1, 1, #v205.frames)]
		local v207 = v_u_4((p184 - 0.08) / 0.27999999999999997, 0, 1)
		local v208 = 0.68 + 0.84 * (v207 * v207 * (3 - v207 * 2))
		local v209 = v_u_99
		local v210 = p183[3]
		local v211 = v_u_4((p184 - 0) / 0.09, 0, 1)
		v209(v210, v206, 106, 72, 214, 204, 181, 145, p186, p187, v208, v208, 0, p190, v211 * v211 * (3 - v211 * 2))
	end
	if p182.connected and (p185 >= 0 and p185 < 0.36) then
		local v212 = 1.6 + p185 * (v193 and 1.89 or 2.2)
		local v213 = v_u_2[3]
		local v214 = v213.frames[v_u_4(v_u_5((v212 - v213.start) * v213.fps) + 1, 1, #v213.frames)]
		local v215 = v_u_4((p185 - 0.19) / 0.16999999999999998, 0, 1)
		local v216 = 1 - v215 * v215 * (3 - v215 * 2)
		local v217 = p192 / 242
		local v218 = math.min(v194, v217)
		local v219 = (p192 - v218 * 110) / 135
		local v220 = v_u_4((p185 - 0.125) / 0.20500000000000002, 0, 1)
		local v221 = v194 * (1 - v220 * v220 * (3 - v220 * 2) * 0.55)
		v_u_99(p183[4], v214, 90, 49, 275, 348, 206, 196, p186, p187, v218, v221, p191, p190, v216)
		v_u_99(p183[5], v214, 275, 49, 410, 348, 275, 196, p186 + p190 * 69 * v218 * math.cos(p191), p187 + v218 * 69 * math.sin(p191), v219, v221, p191, p190, v216)
		v_u_99(p183[6], v214, 410, 49, 640, 348, 451, 196, p188, p189, v218, v221, p191, p190, v216)
	end
end
function v_u_3.Step(p223, p224, p225, p226, p227, p228) -- name: Step
	-- upvalues: (copy) v_u_3, (copy) v_u_114, (copy) v_u_58, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4, (copy) v_u_222, (copy) v_u_181
	local v229 = p224.basic
	local v230 = p223.clock - v229.at
	if p223.c.b.choice or (v230 >= 0.79 or v230 < -0.2) then
		v_u_3.Stop(p224)
		if p224.voice.IsPlaying then
			p224.voice:Stop()
		end
		return 0
	else
		local v231 = p225.data
		local v232 = v231.side == 2 and -1 or 1
		local v233, v234 = v_u_114(v229, v230)
		p227(p225, v231, v234, v233)
		v_u_58(p223, p224, v229, v230)
		local v235 = p224.basicLayers
		for _, v236 in ipairs(v235) do
			v236.Visible = false
		end
		if p226 and v229.connected ~= false then
			local v237 = v234 + 1 + (v229.awake and 8 or 0)
			local v238 = p225.x + v232 * (v233 * p228 / 142 + (v_u_6[v237] - 128) * p228 / 228)
			local v239 = p225.y + (v_u_7[v237] - 238) * p228 / 228
			local v240 = p223.views[v229.target]
			if v240 and (v240.x and not (v229.locked and v229.tx)) then
				v229.tx = v240.x
				v229.ty = v240.y - v_u_4((v240.bodyHeight or 154) * 0.5, 46, 110) + (v229.second and 13 or -13)
				if v229.impact then
					v229.locked = true
				end
			end
			if v229.tx then
				if v230 >= 0.36 then
					v229.x = v229.x or v238
					v229.y = v229.y or v239
					v238 = v229.x
					v239 = v229.y
				end
				local v241 = v232 * (v229.tx - v238)
				local v242 = math.max(12, v241)
				local v243 = v229.ty - v239
				local v244 = math.atan2(v243, v242)
				local v245 = v242 * v242 + v243 * v243
				local v246 = math.sqrt(v245)
				local v247 = v229.impact and (p223.clock - v229.impact or -1) or -1
				if v229.awake then
					v_u_222(v229, v235, v230, v247, v238, v239, v229.tx, v229.ty, v232, v244, v246)
					return v233
				else
					v_u_181(v229, v235, v230, v247, v238, v239, v229.tx, v229.ty, v232, v244, v246)
					return v233
				end
			else
				return v233
			end
		else
			return v233
		end
	end
end
return table.freeze(v_u_3)
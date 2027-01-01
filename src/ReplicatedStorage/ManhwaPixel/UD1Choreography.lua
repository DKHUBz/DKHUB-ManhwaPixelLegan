-- Path : ReplicatedStorage.ManhwaPixel.UD1Choreography
local v1 = {}
local v_u_2 = math.sin
local v_u_3 = math.cos
function v1.Frame(p4, p5, p6, p7) -- name: Frame
	if p4 == 1 then
		return p6 == "special" and (p7 < 0.17 and 4 or (p7 < 0.57 and 5 or (p7 < 0.94 and 3 or (p7 < 1.32 and 6 or (p7 < 1.6 and 7 or 0))))) or (p6 == "attack" and (p7 < 0.18 and 2 or (p7 < 0.58 and 3 or (p7 < 0.73 and 7 or 0))) or (p6 == "run" and 1 or 0))
	elseif p4 == 2 then
		local v8 = p5 and 4 or 0
		if p6 == "special" then
			return p5 and (p7 < 0.17 and 5 or (p7 < 0.42 and 7 or (p7 < 0.78 and 4 or (p7 < 1.27 and 7 or 4)))) or (p7 < 0.14 and 1 or (p7 < 0.57 and 2 or (p7 < 0.7 and 3 or 0)))
		elseif p6 == "attack" then
			return v8 + (p7 < 0.13 and 1 or (p7 < 0.36 and 2 or (p7 < 0.61 and (p5 and 2 or 3) or 0)))
		else
			return v8 + (p6 == "run" and 1 or 0)
		end
	else
		local v9 = p5 and p4 ~= 1 and 4 or 0
		if p6 == "run" then
			return v9 + 1
		elseif p6 == "special" then
			local v10 = p4 == 1 and 0.66 or (p5 and 0.88 or 0.73)
			return v9 + (p7 < 0.2 and 1 or (p7 < v10 and 2 or (p7 < v10 + 0.52 and 3 or 0)))
		elseif p6 == "attack" then
			return v9 + (p7 < 0.14 and 1 or (p7 < 0.38 and 2 or (p7 < 0.72 and (p4 == 2 and 2 or 3) or 0)))
		else
			return v9
		end
	end
end
function v1.Draw(p11, p12, p13, p14, p15, p16, p17, p18, p_u_19, p_u_20, p21, p_u_22) -- name: Draw
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v_u_23 = p_u_22 and 16 or 32
	local function v64(p24, p25, p26, p27, p28, p29) -- name: burst
		-- upvalues: (copy) p_u_22, (ref) v_u_3, (ref) v_u_2, (copy) p_u_20
		if p26 >= 0 and p26 < 1 then
			local v30 = 1 - p26
			for v31 = 1, p_u_22 and 13 or 32 do
				local v32 = v31 * 2.4
				local v33 = (v31 % 6 * 17 + 60) * math.sqrt(p26)
				local v34 = v_u_3(v32) * v33
				local v35 = v_u_2(v32) * v33 * 0.82
				local v36 = 0.2 + 0.78 * p26
				local v37 = p24 + v34 * v36
				local v38 = p25 + v35 * v36
				local v39 = p24 + v34
				local v40 = p25 + v35
				local v41 = 9 * v30
				local v42 = p_u_20
				local v43 = (v37 + v39) / 2
				local v44 = (v38 + v40) / 2
				local v45 = (v39 - v37) ^ 2 + (v40 - v38) ^ 2
				local v46 = math.sqrt(v45) + 1
				local v47 = v40 - v38
				local v48 = v39 - v37
				local v49 = math.atan2(v47, v48)
				v42(v43, v44, v46, v41, p27, (math.deg(v49)))
				local v50 = p24 + v34 * v36
				local v51 = p25 + v35 * v36
				local v52 = p24 + v34
				local v53 = p25 + v35
				local v54 = 5 * v30
				local v55 = v31 % 3 == 0 and p28 and p28 or p29
				local v56 = p_u_20
				local v57 = (v50 + v52) / 2
				local v58 = (v51 + v53) / 2
				local v59 = (v52 - v50) ^ 2 + (v53 - v51) ^ 2
				local v60 = math.sqrt(v59) + 1
				local v61 = v53 - v51
				local v62 = v52 - v50
				local v63 = math.atan2(v61, v62)
				v56(v57, v58, v60, v54, v55, (math.deg(v63)))
				p_u_20(p24 + v34, p25 + v35 + 49 * p26 * p26, 4 * v30, 7 * v30, p29)
			end
			p_u_20(p24, p25, 18 * v30, 231 * v30, p28)
			p_u_20(p24, p25, 5 * v30, 203 * v30, 16777215)
			p_u_20(p24, p25, 186 * v30, 8 * v30, p29)
			p_u_20(p24, p25, 160 * v30, 3 * v30, 16777195)
		end
	end
	local function v104(p65, p66, p67, p68, p69, p70, p71, p72) -- name: ring
		-- upvalues: (copy) v_u_23, (ref) v_u_3, (ref) v_u_2, (copy) p_u_20
		for v73 = 0, v_u_23 - 1 do
			local v74 = 6.283185307179586 * v73 / v_u_23 + p69
			local v75 = v_u_3(v74) * p67
			local v76 = v_u_2(v74) * p68
			local v77 = v_u_3(v74 + 6.283185307179586 / v_u_23) * p67
			local v78 = v_u_2(v74 + 6.283185307179586 / v_u_23) * p68
			local v79 = p65 + v75
			local v80 = p66 + v76 + p72 * v75
			local v81 = p65 + v77
			local v82 = p66 + v78 + p72 * v77
			local v83 = p_u_20
			local v84 = (v79 + v81) / 2
			local v85 = (v80 + v82) / 2
			local v86 = (v81 - v79) ^ 2 + (v82 - v80) ^ 2
			local v87 = math.sqrt(v86) + 1
			local v88 = v82 - v80
			local v89 = v81 - v79
			local v90 = math.atan2(v88, v89)
			v83(v84, v85, v87, 6, p71, (math.deg(v90)))
			local v91 = p65 + v75
			local v92 = p66 + v76 + p72 * v75
			local v93 = p65 + v77
			local v94 = p66 + v78 + p72 * v77
			local v95 = v73 % 4 == 0 and 16776683 or p70
			local v96 = p_u_20
			local v97 = (v91 + v93) / 2
			local v98 = (v92 + v94) / 2
			local v99 = (v93 - v91) ^ 2 + (v94 - v92) ^ 2
			local v100 = math.sqrt(v99) + 1
			local v101 = v94 - v92
			local v102 = v93 - v91
			local v103 = math.atan2(v101, v102)
			v96(v97, v98, v100, 3, v95, (math.deg(v103)))
			if v73 % 4 ~= 0 then
				continue
			end
			p_u_20(p65 + v75, p66 + v76 + p72 * v75, 3, 12, 16777183)
		end
	end
	local function v114(p105, p106, p107, p108, p109) -- name: impact
		-- upvalues: (ref) v_u_2, (copy) p_u_22, (copy) p_u_20, (ref) v_u_3
		if p107 >= 0 and p107 < 1 then
			local v110 = v_u_2(3.141592653589793 * p107)
			for v111 = 1, p_u_22 and 7 or 14 do
				local v112 = v111 * 2.4
				local v113 = (v111 % 6 * 7 + 14) * (1 + p107)
				p_u_20(p105 + v113 * v_u_3(v112), p106 + v113 * v_u_2(v112) * 0.8 + 22 * p107 * p107, v111 % 4 + 3, v111 % 4 + 3, v111 % 2 == 0 and p108 and p108 or p109)
			end
			p_u_20(p105, p106, 8, v110 * 78, p108)
			p_u_20(p105, p106, v110 * 98, 7, p108)
			p_u_20(p105, p106, 4, v110 * 54, 16775661)
			p_u_20(p105, p106, v110 * 78, 3, 16777215)
		end
	end
	local function v137(p115, p116, p117, p118, p119, p120, p121, p122) -- name: beam
		-- upvalues: (copy) v_u_23, (ref) v_u_2, (copy) p_u_20
		local v123 = (p119 - 0) / 0.65
		local v124 = math.clamp(v123, 0, 1)
		local v125 = v124 * v124 * (3 - 2 * v124)
		local v126 = (p119 - 0.72) / 0.28
		local v127 = p120 * (1 - math.clamp(v126, 0, 1))
		local v128 = math.max(1, v127)
		for v129 = 0, v_u_23 do
			local v130 = v129 / v_u_23 * v125
			local v131 = p115 + (p117 - p115) * v130
			local v132 = p116 + (p118 - p116) * v130 + v_u_2(v130 * 19 - p119 * 21) * v128 * 0.22
			local v133 = v128 * (v_u_2(v129 * 2 + p119 * 23) * 0.24 + 1)
			local v134 = p117 - p115
			local v135 = math.abs(v134) / v_u_23 + 3
			local v136 = math.max(5, v135)
			p_u_20(v131, v132, v136, v133 + 6, p121)
			p_u_20(v131, v132, v136, v133, p122)
			p_u_20(v131, v132, v136, v133 * 0.32, 16449535)
		end
	end
	if p11 == 1 then
		local v138 = p15 + p_u_19 * 105
		local v139 = p16 - 41
		if p13 == "skill" or p13 == "pet1" then
			if p14 < 0.83 then
				p21(4, v138, v139 + v_u_3(p14 * 9) * 8, 118, p_u_19)
			end
			if p14 > 0.12 and p14 < 0.62 then
				local v140 = v138 + p_u_19 * 45
				local v141 = v139 - 6 + v_u_3(p14 * 9) * 8
				local v142 = (p14 - 0.12) / 0.55
				v137(v140, v141, p17, p18, math.clamp(v142, 0, 1), 10, 1080939, 5439407)
			end
			if p14 > 0.28 and p14 < 0.87 then
				local v143 = (p14 - 0.28) / 0.59
				local v144 = v_u_2(math.clamp(v143, 0, 1) * 3.141592653589793) * 49 + 12
				v104(p17, p18, v144, v144 * 0.32, p14 * 6, 7864255, 1415042, 0.35)
				v104(p17, p18, v144 * 0.65, v144, p14 * 8, 12189653, 2595717, -0.16)
			end
			if p14 > 0.47 and p14 < 0.7 then
				local v145 = v_u_2((p14 - 0.47) * 3.141592653589793 / 0.23)
				for v146 = 1, 15 do
					p_u_20(p17 + v_u_3(v146 * 2.4) * v145 * 32, p18 + v_u_2(v146 * 2.4) * 50, 3, v145 * 38, 11534302)
				end
				return
			end
		else
			if p13 == "pet2" then
				p21(5, v138, v139 + v_u_3(p14 * 6) * 18, 138, p_u_19)
				v104(p17, p18, 57, 29, p14 * 6, 16755792, 12728609, -0.48)
				return
			end
			if p13 == "ult" or p13 == "pet3" then
				if p13 == "pet3" then
					p14 = p14 * 1.8 or p14
				end
				local v147 = (p14 - 0) / 0.54
				local v148 = math.clamp(v147, 0, 1)
				local v149 = v138 + p_u_19 * (32 * (v148 * v148 * (3 - 2 * v148)))
				local v150 = v139 + v_u_2(p14 * 6) * 5
				if p14 < 1.55 then
					p21(p14 < 0.55 and 6 or 7, v149, v150, p14 < 0.55 and 193 or 218, p_u_19)
				end
				local v151 = v149 + p_u_19 * 48
				local v152 = v150 - 6
				if p14 > 0.22 and p14 < 0.93 then
					for v153 = 1, 18 do
						local v154 = (v153 * 0.157 - p14 * 1.8) % 1 * 78
						p_u_20(v151 + v_u_3(v153 * 2 + p14) * v154, v152 + v_u_2(v153 * 2 + p14) * v154, 4, 4, v153 % 2 == 0 and 5039359 or 16646143)
					end
					v104(v151, v152, 22, 27, p14 * 6, 16777215, 3771615, -0.18)
				end
				if p14 > 0.72 and p14 < 1.36 then
					local v155 = (p14 - 0.72) / 0.3500000000000001
					v137(v151, v152, p17, p18, math.clamp(v155, 0, 1), 34, 3167967, 5106431)
					if p14 > 1.04 then
						local v156 = (p14 - 1.04) / 0.32000000000000006
						v137(v151, v152, p17, p18, math.clamp(v156, 0, 1), 19, 3701757, 12909055)
					end
				end
				v64(p17, p18, (p14 - 0.95) / 0.32, 2379484, 5957375, 15794175)
				v64(p17, p18, (p14 - 1.2) / 0.45, 883919, 9694463, 12976127)
				return
			end
			if p14 > 0.17 and p14 < 0.58 then
				local v157 = (p14 - 0.17) / 0.23
				local v158 = math.clamp(v157, 0, 1)
				p21(6, v138 - 29 * p_u_19, v139 + 17, 74, p_u_19)
				p_u_20(v138 + p_u_19 * 2 + (p17 - v138) * v158, v139 + 23 + (p18 - v139 - 23) * v158, 18, 7, 4377599)
				v114(p17, p18, (p14 - 0.4) / 0.19, 8052479, 15073279)
				return
			end
		end
	elseif p11 == 2 then
		local function v175(p159, p160, p161, p162, p163, p164) -- name: spray
			-- upvalues: (copy) p_u_22, (copy) p_u_19, (ref) v_u_3, (ref) v_u_2, (copy) p_u_20
			if p161 > 0 and p161 < 1 then
				local v165 = 1
				if p_u_22 then
					local v166 = p162 * 0.5
					p162 = math.ceil(v166) or p162
				end
				for v167 = v165, p162 do
					local v168 = v167 * 2.4 + 0.4
					local v169 = p163 * (v167 * 0.618 % 1 + 0.33) * (1 - (1 - p161) ^ 3)
					local v170 = p_u_19 * v169 * v_u_3(v168)
					local v171 = v169 * v_u_2(v168) * 0.78
					local v172 = v167 % 4 == 0 and 16776148 or (v167 % 3 == 0 and 16759856 or (p164 and 2672383 or 16263487))
					local v173 = (1 - p161) * (v167 % 4 + 2)
					local v174 = math.floor(v173) + 1
					p_u_20(p159 + v170, p160 + v171 + 39 * p161 * p161, v174, v174, v172)
					if v167 % 3 ~= 0 then
						continue
					end
					p_u_20(p159 + v170 * 0.85, p160 + v171 * 0.85 + 39 * p161 * p161, 3, 3, v172)
				end
			end
		end
		if p13 == "skill" then
			local v176 = p12 and 0.4 or 0.45
			if p14 > 0.07 and p14 < 0.84 then
				local v177 = (p14 - 0.07) / (v176 - 0.07)
				local v178 = math.clamp(v177, 0, 1)
				local v179 = v178 < 0.4 and 20 or (v178 < 0.88 and 21 or (p14 < 0.68 and 22 or 23))
				local v180 = p15 + p_u_19 * (16 - 11 * v178)
				local v181 = p16 - 86 - 19 * v178
				local v182 = 104 + 64 * v178 + 0.5
				p21(v179, v180, v181, math.floor(v182), p_u_19)
			end
			if v176 - 0.09 <= p14 and p14 < 1.04 then
				local v183 = v176 - 0.09
				local v184 = (p14 - v183) / (0.7 - v183)
				local v185 = math.clamp(v184, 0, 1)
				local v186 = p14 < v176 and 20 or (p14 < v176 + 0.1 and 21 or (p14 < 0.84 and 22 or 23))
				local v187 = p16 + 17 + 43 * v185
				local v188 = 132 + 34 * v185 + 0.5
				p21(v186, p15, v187, math.floor(v188), p_u_19)
			end
			v175(p15, p16 + 42, (p14 - v176) / 0.6, 28, 93, true)
			if p12 and (p14 > 0.5 and p14 < 1.04) then
				local v189 = (p14 - 0.5) / 0.25
				local v190 = math.clamp(v189, 0, 1)
				local v191 = v190 * v190 * (3 - 2 * v190)
				p21(p14 < 0.6 and 20 or (p14 < 0.75 and 21 or (p14 < 0.93 and 22 or 23)), p15 + p_u_19 * 80 + (p17 - p15 - p_u_19 * 80) * v191, p16 + 14 + (p18 - p16 - 14) * v191 - v_u_2(3.141592653589793 * v191) * 30, 139, p_u_19)
				v175(p17, p18, (p14 - 0.75) / 0.3, 16, 64, true)
				return
			end
		elseif p13 == "ult" and not p12 then
			local v192 = p15 + p_u_19 * 66
			if p14 > 0.14 and p14 < 0.56 then
				local v193 = (p14 - 0.14) / 0.42000000000000004
				local v194 = math.clamp(v193, 0, 1)
				local v195 = p15 + p_u_19 * (51 + 22 * v194)
				local v196 = p16 - 6 - v194 * 29
				local v197 = 73 + 45 * v194 + 0.5
				p21(24, v195, v196, math.floor(v197), p_u_19)
				for v198 = 1, 22 do
					local v199 = v198 * 2.4 + p14 * 6
					local v200 = (1 - (v198 * 0.734 + v194) % 1) * 74
					p_u_20(v192 + v_u_3(v199) * v200, p16 - 39 + v_u_2(v199) * v200, 3, 3, v198 % 2 == 0 and 16766528 or 3727359)
				end
				return
			end
			if p14 >= 0.56 and p14 < 0.9 then
				local v201 = (p14 - 0.56) / 0.33999999999999997
				local v202 = math.clamp(v201, 0, 1)
				local v203 = v202 * v202 * (2 - v202)
				local v204 = 102 + 103 * v203
				local v205 = v192 + (p17 - v192 - p_u_19 * v204 * 0.425) * v203
				local v206 = p16 - 13 + (p18 - p16 + 13) * v203
				local v207 = v202 < 0.59 and 25 or 26
				local v208 = v204 + 0.5
				p21(v207, v205, v206, math.floor(v208), p_u_19)
				for v209 = 1, 8 do
					local v210 = v205 - p_u_19 * v204 * 0.37
					local v211 = (v209 - 4.5) * 6
					local v212 = v205 - v192
					local v213 = math.abs(v212)
					local v214 = math.min(90, v213) * (v209 * 0.37 % 1)
					if v214 <= 5 then
						continue
					end
					p_u_20(v210 - p_u_19 * v214 * 0.5, v206 + v211, v214, 2, v209 % 3 == 0 and 6094847 or 16763944)
				end
				return
			end
			if p14 >= 0.9 then
				local v215 = (p14 - 0.9) / 0.58
				local v216 = math.clamp(v215, 0, 1)
				if v216 < 0.41 then
					local v217 = p18 - 7
					local v218 = v216 / 0.41
					local v219 = 171 + 69 * (v218 * v218 * (3 - 2 * v218)) + 0.5
					p21(27, p17, v217, math.floor(v219), p_u_19)
				elseif v216 < 0.72 then
					p21(23, p17, p18 + 19 * v216, 216, p_u_19)
				end
				v175(p17, p18, v216, 63, 136, true)
				return
			end
		else
			if p13 ~= "ult" then
				if p14 > 0.2 and p14 < 0.43 then
					p21(20, p15 + p_u_19 * 53, p16 + 10, 86, p_u_19)
				end
				v175(p17, p18, (p14 - 0.4) / 0.29, 13, 54, true)
				return
			end
			if p14 > 0.11 and p14 < 0.74 then
				local v220 = (p14 - 0.11) / 0.63
				local v221 = math.clamp(v220, 0, 1)
				local v222 = p15 + p_u_19 * (51 + 49 * v221)
				local v223 = p16 + 9 - 41 * v221
				local v224 = v221 < 0.44 and 30 or 31
				local v225 = 113 + 96 * v221 + 0.5
				p21(v224, v222, v223, math.floor(v225), p_u_19)
				v175(v222, v223 + 46, v221, 21, 67, false)
			end
			if p14 >= 0.72 and p14 < 1.16 then
				local v226 = (p14 - 0.72) / 0.33000000000000007
				local v227 = math.clamp(v226, 0, 1)
				local v228 = v227 * v227
				local v229 = p15 + p_u_19 * 95 + (p17 - p15 - p_u_19 * 124) * v228
				local v230 = p16 - 49 + (p18 - p16 + 21) * v228
				if p14 < 1.05 then
					local v231 = 190 + 46 * v228 + 0.5
					p21(32, v229, v230, math.floor(v231), p_u_19)
					if v227 > 0.28 then
						for v232 = 1, 18 do
							local v233 = v232 / 19
							local v234 = v233 * v228
							p_u_20(p15 + p_u_19 * 79 + (p17 - p15 - p_u_19 * 95) * v234, p16 - 14 - v_u_2(3.141592653589793 * v233) * 38 + v232 % 2 * 18, v232 % 6 + 3, 3, v232 % 3 == 0 and 16757058 or 14818620)
						end
					end
				else
					p21(33, p17 - p_u_19 * 32, p18 - 22, 224, p_u_19)
				end
			end
			if p14 >= 1.05 and p14 < 1.76 then
				local v235 = (p14 - 1.05) / 0.71
				local v236 = math.clamp(v235, 0, 1)
				local v237 = v236 < 0.13 and 34 or (v236 < 0.3 and 35 or (v236 < 0.66 and 36 or 37))
				local v238 = 146 + 115 * (1 - (1 - v236) ^ 4) + 0.5
				p21(v237, p17, p18, math.floor(v238), p_u_19)
				v175(p17, p18, v236, 64, 137, false)
				if v236 < 0.76 then
					for v239 = 0, 5 do
						local v240 = v239 * 3.141592653589793 / 3 - 0.44 + v236 * 0.63
						local v241 = p17 + v_u_3(v240) * 40
						local v242 = p18 + v_u_2(v240) * 40
						for v243 = 1, 6 do
							local v244 = v240 + v_u_2(p14 * 49 + v243 * 9 + v239) * 0.14
							local v245 = 40 + v243 * 14 * (1 - (1 - v236) ^ 4)
							local v246 = p17 + v_u_3(v244) * v245
							local v247 = p18 + v_u_2(v244) * v245
							local v248 = (v241 + v246) / 2
							local v249 = (v242 + v247) / 2
							local v250 = (v246 - v241) ^ 2 + (v247 - v242) ^ 2
							local v251 = math.sqrt(v250) + 1
							local v252 = v247 - v242
							local v253 = v246 - v241
							local v254 = math.atan2(v252, v253)
							p_u_20(v248, v249, v251, 3, 13832232, (math.deg(v254)))
							local v255 = (v241 + v246) / 2
							local v256 = (v242 + v247) / 2
							local v257 = (v246 - v241) ^ 2 + (v247 - v242) ^ 2
							local v258 = math.sqrt(v257) + 1
							local v259 = v247 - v242
							local v260 = v246 - v241
							local v261 = math.atan2(v259, v260)
							p_u_20(v255, v256, v258, 1, 16760254, (math.deg(v261)))
							v242 = v247
							v241 = v246
						end
					end
					return
				end
			end
		end
	elseif p11 == 3 then
		local v262 = p13 == "ult" and 0.75 or (p13 == "skill" and (p12 and 0.5 or 0.55) or 0.4)
		if p13 == "ult" then
			local v263 = (p14 - 0) / 0.72
			local v264 = math.clamp(v263, 0, 1)
			for v265 = 1, p_u_22 and 14 or 32 do
				local v266 = v265 * 2.4 + 4 * v264
				local v267 = (1 - v264) * 100 + 9
				p_u_20(p15 + p_u_19 * 52 + v_u_3(v266) * v267, p16 - 10 + v_u_2(v266) * v267, 6, 6, v265 % 2 == 0 and 16760170 or 14821705)
			end
			if p14 > 0.48 and p14 < 1.28 then
				local v268 = p15 + p_u_19 * 58
				local v269 = p16 - 10
				local v270 = (p14 - 0.48) / 0.42000000000000004
				v137(v268, v269, p17, p18, math.clamp(v270, 0, 1), p12 and 27 or 20, 8722738, 16728615)
				v114(p17, p18, (p14 - (p12 and 0.95 or 1.05)) / 0.32, 16742203, 16770759)
			end
			if p12 then
				v114(p17, p18, (p14 - 1.2) / 0.31, 16756516, 15022369)
			end
		else
			local v271 = v262 - 0.34
			local v272 = (p14 - v271) / (v262 - v271)
			local v273 = math.clamp(v272, 0, 1)
			local v274 = (p13 == "skill" and 1 or 0.55) * (p12 and 1.1 or 1)
			if v262 - 0.34 < p14 and p14 < v262 + 0.16 then
				for v275 = -1, 1, 2 do
					for v276 = -9, 9 do
						local v277 = 1 - (v276 / 10) ^ 2
						local v278 = math.sqrt(v277)
						local v279 = v275 * (10 + 70 * (1 - v273) * v278) * v274
						local v280 = v276 * 7 * v274
						p_u_20(p17 + v280, p18 + v279, 10, 18, 1388626)
						p_u_20(p17 + v280, p18 + v279 + v275 * 8, 8, 6, 4835287)
						if v276 % 2 ~= 0 then
							continue
						end
						p_u_20(p17 + v280, p18 + v279 - v275 * 9, 8, 9, 13690876)
						p_u_20(p17 + v280, p18 + v279 - v275 * 16, 4, 7, 16777215)
					end
				end
			end
		end
		v114(p17, p18, (p14 - v262) / 0.28, 6940415, 14740223)
	end
end
return table.freeze(v1)
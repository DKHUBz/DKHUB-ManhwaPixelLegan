-- Path : ReplicatedStorage.ManhwaPixel.UD1ComboSignature
local v_u_1 = script.Parent
local v_u_2 = math.abs
local v_u_3 = math.min
local v_u_4 = math.max
local v_u_5 = math.clamp
local v_u_6 = math.round
local v_u_7 = math.floor
local v_u_8 = math.ceil
local v_u_9 = math.sin
local v_u_10 = math.cos
local v_u_11 = {
	["sage"] = 5,
	["enryu"] = 5,
	["ud1_greed"] = 5,
	["ud1_tide"] = 5,
	["ud1_solar"] = 4,
	["ud1_jade"] = 4,
	["ud1_oscar"] = 4,
	["ud1_zhuo"] = 4,
	["ud1_frost"] = 4,
	["ud1_kartein"] = 4,
	["ud1_roxana"] = 4,
	["ud1_miria"] = 4,
	["shadow"] = 4,
	["irene"] = 4,
	["urek"] = 4,
	["thomas"] = 4,
	["jooheon"] = 4,
	["gun"] = 4
}
local v_u_12 = {}
local v13 = {}
for _, v14 in ipairs(require(v_u_1.UD1ComboBook)) do
	local v15 = 0
	for _, v16 in ipairs(v14.members) do
		v15 = v_u_4(v15, v_u_11[v16] or 0)
	end
	if v15 <= 0 then
		break
	end
	v_u_12[v14.id] = v15
end
function v13.Rank(p17) -- name: Rank
	-- upvalues: (copy) v_u_12
	return v_u_12[p17]
end
local v_u_18 = {
	["ud1_greed"] = "UD1GreedAtlas",
	["ud1_tide"] = "UD1TideV08",
	["ud1_solar"] = "UD1SolarAtlas",
	["ud1_jade"] = "UD1JadeAtlas",
	["ud1_oscar"] = "UD1Mythic6",
	["ud1_zhuo"] = "UD1Mythic7",
	["ud1_frost"] = "UD1Mythic8",
	["ud1_kartein"] = "UD1Mythic9",
	["ud1_roxana"] = "UD1Mythic10",
	["ud1_miria"] = "UD1V01_11"
}
local v_u_23 = setmetatable({}, {
	["__index"] = function(p19, p20) -- name: __index
		-- upvalues: (copy) v_u_18, (copy) v_u_1
		local v21 = v_u_18[p20]
		if v21 then
			local v22 = require(v_u_1[v21])
			rawset(p19, p20, v22)
			return v22
		end
	end
})
local v_u_24 = {
	["urek"] = "rbxassetid://81516563676536",
	["sage"] = "rbxassetid://84522570381099",
	["shadow"] = "rbxassetid://80613519954458",
	["irene"] = "rbxassetid://81516563676536",
	["jooheon"] = "rbxassetid://105375306630557"
}
local function v_u_28(p25, p26) -- name: bank
	local v27 = p26.ink
	if not v27 then
		v27 = {
			["front"] = nil,
			["rear"] = nil,
			["prevF"] = 0,
			["prevR"] = 0,
			["f"] = 0,
			["r"] = 0,
			["v"] = nil,
			["used"] = 0,
			["peak"] = 0,
			["swaps"] = 0,
			["front"] = {},
			["rear"] = {},
			["v"] = p25
		}
		p26.ink = v27
	end
	return v27
end
local function v_u_32(p29, p30) -- name: newQuad
	local v31 = Instance.new("ImageLabel")
	v31.Name = p30 and "DuoGround" or "DuoStrike"
	v31.BorderSizePixel = 0
	v31.BackgroundTransparency = 1
	v31.Active = false
	v31.Interactable = false
	v31.ResampleMode = Enum.ResamplerMode.Pixelated
	v31.AnchorPoint = Vector2.new(0.5, 0.5)
	v31.ZIndex = p30 and 7 or 21
	v31.Visible = false
	v31.Parent = p30 and p29.ground or p29.effects
	return v31
end
local function v_u_43(p_u_33, p34, p_u_35) -- name: primeQuads
	-- upvalues: (copy) v_u_28, (copy) v_u_32
	local v36 = v_u_28(p_u_33, p34)
	if not (v36.primed or v36.warming) then
		v36.warming = true
		local function v42(p37, p38, p39) -- name: reserve
			-- upvalues: (ref) v_u_32, (copy) p_u_33, (copy) p_u_35
			for v40 = #p37 + 1, p38 do
				local v41 = v_u_32(p_u_33, p39)
				p37[v40] = v41
				v41.ImageRectSize = Vector2.one
				v41.Size = UDim2.fromOffset(1, 1)
				v41.ImageTransparency = 0.999
				v41.Image = p_u_35
				v41.Visible = true
			end
		end
		v42(v36.front, 10, false)
		v42(v36.rear, 6, true)
	end
end
function v13.Prime(p_u_44, p45) -- name: Prime
	-- upvalues: (copy) v_u_11, (copy) v_u_23, (copy) v_u_24, (copy) v_u_43
	if p_u_44.views and (p_u_44.effects and game:GetService("RunService"):IsClient()) then
		local v_u_46 = p_u_44.teamSheets or {}
		p_u_44.teamSheets = v_u_46
		local v47 = nil
		local function v50(p48) -- name: pin
			-- upvalues: (copy) v_u_46, (copy) p_u_44
			if p48 and not v_u_46[p48] then
				local v49 = Instance.new("ImageLabel")
				v49.Name = "TeamSheetPin"
				v49.BackgroundTransparency = 1
				v49.BorderSizePixel = 0
				v49.Interactable = false
				v49.Size = UDim2.fromOffset(1, 1)
				v49.ImageRectSize = Vector2.one
				v49.ImageTransparency = 0.999
				v49.Image = p48
				v49.Parent = p_u_44.effects
				v_u_46[p48] = v49
			end
		end
		for _, v51 in pairs(p_u_44.unitMap) do
			if not v_u_11[v51.key] then
				continue
			end
			if p45 and not (v47 or p45.ink and p45.ink.primed) then
				local v52 = v_u_23[v51.key]
				v47 = v_u_24[v51.key] or (v51.key == "enryu" and "rbxassetid://122010906828353" or (v52 and v52.Sheets[1] or "rbxassetid://140006267397867"))
			end
			v50(v_u_24[v51.key])
			if v51.key == "enryu" then
				v50("rbxassetid://122010906828353")
			else
				if v51.key ~= "sage" and (v51.key ~= "gun" and (v51.key ~= "thomas" and (v51.key ~= "ud1_tide" and (v51.key ~= "urek" and (v51.key ~= "ud1_zhuo" and v51.key ~= "ud1_miria"))))) then
					continue
				end
				v50("rbxassetid://140006267397867")
			end
		end
		if v47 then
			v_u_43(p_u_44, p45, v47)
		end
	end
end
function v13.Loaded(p53) -- name: Loaded
	for _, v54 in pairs(p53.teamSheets or {}) do
		if v54.IsLoaded then
			continue
		end
		return false
	end
	local v55 = p53.teamPixels
	if v55 then
		v55 = p53.teamPixels.ink
	end
	if v55 and v55.warming then
		for _, v56 in ipairs({ v55.front, v55.rear }) do
			for _, v57 in ipairs(v56) do
				if v57.IsLoaded then
					continue
				end
				return false
			end
		end
		for _, v58 in ipairs({ v55.front, v55.rear }) do
			for _, v59 in ipairs(v58) do
				v59.Visible = false
			end
		end
		v55.primed = true
		v55.warming = false
	end
	return true
end
function v13.Release(p60) -- name: Release
	if p60.teamSheets then
		for _, v61 in pairs(p60.teamSheets) do
			v61:Destroy()
		end
		p60.teamSheets = nil
	end
end
local v_u_62 = {
	["urek"] = "RosterFXFrames",
	["sage"] = "MoriFXFrames",
	["shadow"] = "OriginalFXFrames",
	["irene"] = "RosterFXFrames",
	["jooheon"] = "RosterFXFrames"
}
local v_u_63 = {}
function v13.Clear(p64) -- name: Clear
	local v65 = p64.ink
	if v65 then
		for _, v66 in ipairs({ v65.front, v65.rear }) do
			for _, v67 in ipairs(v66) do
				v67:Destroy()
			end
		end
		p64.ink = nil
	end
end
function v13.Finish(p68) -- name: Finish
	-- upvalues: (copy) v_u_4
	local v69 = p68.ink
	if v69 then
		for v70 = v69.f + 1, v69.prevF do
			v69.front[v70].Visible = false
		end
		for v71 = v69.r + 1, v69.prevR do
			v69.rear[v71].Visible = false
		end
		local v72 = v69.f
		local v73 = v69.r
		v69.prevF = v72
		v69.prevR = v73
		v69.f = 0
		v69.r = 0
		v69.peak = v_u_4(v69.peak, v69.used)
		v69.used = 0
	end
end
local v_u_74 = Color3.new(1, 1, 1)
local function v_u_104(p75, p76, p77, p78, p79, p80, p81, p82, p83, p84, p85, p86, p87, p88, p89, p90, p91, p92, p93) -- name: show
	-- upvalues: (copy) v_u_32, (copy) v_u_10, (copy) v_u_9, (copy) v_u_6, (copy) v_u_4, (copy) v_u_5, (copy) v_u_74
	if p92 < 0.034 or not p76 then
		return false
	end
	local v94 = 1 + (p91 and p75.r or p75.f)
	if (p91 and 6 or 10) < v94 then
		return false
	end
	if p91 then
		p75.r = v94
	else
		p75.f = v94
	end
	local v95 = p91 and p75.rear or p75.front
	local v96 = v95[v94]
	if not v96 then
		v96 = v_u_32(p75.v, p91)
		v95[v94] = v96
	end
	if v96.Image ~= p76 then
		v96.Image = p76
		p75.swaps = p75.swaps + 1
	end
	local v97 = (p81 * 0.5 - p83) * p88 * p87
	local v98 = (p82 * 0.5 - p84) * p89
	local v99
	if p90 == 0 then
		v99 = v97
	else
		local v100 = v_u_10(p90)
		local v101 = v_u_9(p90)
		v99 = v97 * v100 - v98 * v101
		v98 = v97 * v101 + v98 * v100
	end
	local v102 = Vector2.new(p77 + (p87 < 0 and p79 and p79 or 0), p78)
	local v103 = Vector2.new(p79 * p87, p80)
	if v96.ImageRectOffset ~= v102 then
		v96.ImageRectOffset = v102
	end
	if v96.ImageRectSize ~= v103 then
		v96.ImageRectSize = v103
	end
	v96.Position = UDim2.fromOffset(v_u_6(p85 + v99), (v_u_6(p86 + v98)))
	v96.Size = UDim2.fromOffset(v_u_4(1, (v_u_6(p81 * p88))), (v_u_4(1, (v_u_6(p82 * p89)))))
	v96.Rotation = math.deg(p90)
	v96.ImageTransparency = v_u_5(1 - p92, 0, 1)
	if v96.ImageColor3 ~= (p93 or v_u_74) then
		v96.ImageColor3 = p93 or v_u_74
	end
	if not v96.Visible then
		v96.Visible = true
	end
	if not v96.IsLoaded then
		return false
	end
	p75.used = p75.used + 1
	return true
end
local function v_u_115(p105, p106, p107, p108, p109, p110, p111, p112, p113, p114) -- name: tile
	-- upvalues: (copy) v_u_104, (copy) v_u_7
	return v_u_104(p105, "rbxassetid://140006267397867", 128 * (p106 % 8) + 1, v_u_7(p106 / 8) * 128 + 1, 126, 126, p109, p110, p109 / 2, p110 / 2, p107, p108, 1, 1, 1, math.rad(p111), p114, p113, p112)
end
local function v_u_129(p116, p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127) -- name: cell
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_104
	local v128 = p117[p118]
	if v128 then
		v128 = v128[v_u_5(v_u_6(p119), 1, #v128)]
	end
	if v128 then
		return v_u_104(p116, p117.Sheets[v128[9]], v128[1], v128[2], v128[3], v128[4], v128[5], v128[6], v128[7], v128[8], p120, p121, p122, p123, p126 or p123, p127 or 0, p124, p125)
	else
		return false
	end
end
local function v_u_146(p130, p131, p132, p133, p134, p135, p136, p137, p138, p139) -- name: cast
	-- upvalues: (copy) v_u_2, (copy) v_u_129
	local v140 = (p136 - p134) ^ 2 + (p137 - p135) ^ 2
	local v141 = math.sqrt(v140)
	if v141 < 46 then
		return false
	end
	local v142 = p136 < p134 and -1 or 1
	local v143 = (p137 - p135) * v142
	local v144 = v_u_2(p136 - p134)
	local v145 = math.atan2(v143, v144)
	return v_u_129(p130, p131, p132, p133, p134, p135, v142, v141 / (p131.Range or 300), false, p138, p139 or 1, v145)
end
local function v_u_159(p147, p148, p149, p150, p151, p152, p153, p154) -- name: old
	-- upvalues: (copy) v_u_63, (copy) v_u_1, (copy) v_u_62, (copy) v_u_104, (copy) v_u_24
	local v155 = v_u_63[p148]
	if not v155 then
		v155 = require(v_u_1[v_u_62[p148]])
		if p148 == "irene" or p148 == "urek" then
			v155 = v155.H
		elseif p148 == "jooheon" then
			v155 = v155.D
		end
		v_u_63[p148] = v155
	end
	local v156 = v155[p149]
	if not v156 or v156.empty then
		return false
	end
	local v157 = v156.w or 256
	local v158 = v156.h or 256
	return v_u_104(p147, v_u_24[p148], v156.x, v156.y, v157, v158, v157, v158, v156.px, v156.py, p150, p151, p152, p153, p153, 0, false, p154)
end
function v13.Draw(p160, p161, p162, p163) -- name: Draw
	-- upvalues: (copy) v_u_11, (copy) v_u_28, (copy) v_u_23, (copy) v_u_5, (copy) v_u_9, (copy) v_u_129, (copy) v_u_7, (copy) v_u_104, (copy) v_u_146, (copy) v_u_3, (copy) v_u_4, (copy) v_u_115, (copy) v_u_8, (copy) v_u_10, (copy) v_u_2, (copy) v_u_159, (copy) v_u_74
	if not p162.rank or (p162.secondary or not (p160.views and p160.ground)) then
		return
	end
	local v164 = p162.key
	if not v_u_11[v164] then
		return
	end
	local v165 = v_u_28(p160, p161)
	local v166 = v_u_23[v164]
	local v167, v168 = p160:Point(p162.a, true)
	local v169, v170 = p160:Point(p162.t, true)
	local v171 = p162.dir
	local v172 = p162.aw
	local v173 = p162.wind
	local v174, v175, v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230, v231, v232, v233, v234, v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246, v247, v248, v249, v250, v251, v252, v253, v254, v255, v256, v257, v258, v259, v260, v261, v262, v263, v264, v265, v266, v267, v268, v269, v270, v271, v272, v273, v274, v275, v276, v277, v278, v279, v280, v281, v282, v283, v284, v285, v286, v287, v288, v289, v290, v291, v292, v293, v294, v295, v296, v297, v298, v299, v300, v301, v302, v303, v304, v305
	if not v173 then
		v310 = v_u_5((p163 - 0.53) / 0.46, 0, 1)
		v308 = 1 - v310 * v310 * (3 - 2 * v310)
		v311 = v173 and p163 and p163 or 1 + p163
		v312 = (v172 and 1.04 or 0.94) * (p162.finish and 1.035 or 1)
		if v173 then
			v174 = v_u_5((p163 - 0.1) / 0.9, 0, 1)
			v175 = v174 * v174 * (3 - 2 * v174) or 1
		else
			v175 = 1
		end
		v313 = v165.used
		if v164 ~= "ud1_greed" then
			if v164 == "ud1_tide" then
				if p162.op == "bind" then
					v176 = v167 + (v169 - v167) * v175
					v177 = v168 + (v170 - v168) * v175
					if v173 then
						v_u_129(v165, v166, "Wave", 4 + v175 * 22, v176, v177, v171, 0.77 * v312, true, v308)
						v_u_129(v165, v166, "Toss", 1 + v175 * 15, v176, v177 - 69 - v_u_9(3.141592653589793 * v175) * 38, v171, 0.72 * v312, false, v308)
					end
					v_u_129(v165, v166, "Bind", v173 and 2 + v175 * 6 or 8 + p163 * 18, v169, v170, v171, 0.94 * v312, false, v308 * (v173 and v175 and v175 or 1))
				else
					v178 = 1 - (1 - v175) ^ 2
					v179 = v167 + (v169 - v167) * v178
					v180 = v168 + (v170 - v168) * v178
					v_u_129(v165, v166, "Bind", v173 and 2 + v175 * 10 or 12 + p163 * 14, v179, v180 + 4, v171, 0.81 * v312, true, v308)
					v181 = v180 - 6
					v182 = 176 + 50 * v178
					v183 = 35 + 12 * v178
					v184 = p162.m
					v185 = 0.82 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v182, v183, v182 / 2, v183 / 2, v179, v181, 1, 1, 1, 0, false, v185, v184)
					v186 = v180 - 60
					v187 = 157 + 41 * v178
					v188 = 153 + 41 * v178
					v189 = v171 * (-24 + v311 * 27)
					v190 = p162.pal[4]
					v191 = 0.64 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v187, v188, v187 / 2, v188 / 2, v179, v186, 1, 1, 1, math.rad(v189), true, v191, v190)
				end
			elseif v164 == "ud1_solar" then
				if v173 then
					if v172 then
						v_u_129(v165, v166, "Gate", 3 + v175 * 24, v169, v170, v171, 0.86, true, v308)
						v_u_129(v165, v166, "Blade", 5 + v175 * 22, v169, v170, v171, 1.02, false, v308)
					else
						v_u_129(v165, v166, "SacredEdge", 22 + v175 * 31, v167, v168, v171, 0.95, false, v308)
						v_u_129(v165, v166, "Slash", 1 + v175 * 9, v169, v170, v171, v312, false, v308 * v175)
					end
				else
					v_u_129(v165, v166, "Landing", 1 + p163 * 22, v169, v170, v171, v312, true, v308)
					v_u_129(v165, v166, v172 and "SolarHit" or "SacredHit", 1 + p163 * 24, v169, v170, v171, 0.92 * v312, false, v308)
					if v172 then
						v_u_129(v165, v166, "Blade", 27 + 22 * p163, v169, v170, v171, 1.02, false, v308)
					end
				end
			elseif v164 == "ud1_jade" then
				v192 = p162.op == "speed" and "Haste" or (p162.op == "guard" and "Guard" or "Six")
				if v173 then
					if v192 == "Haste" then
						v_u_129(v165, v166, "HasteSoul", 16 + v175 * 32, v167, v168, v171, 1.04, true, v308)
						v_u_129(v165, v166, "HasteRing", 16 + v175 * 32, v167, v168, v171, 1.04, false, v308)
					else
						v_u_129(v165, v166, v192 .. "Tower", 12 + v175 * 34, v167, v168, v171, 0.9, true, v308)
					end
					v_u_146(v165, v166, v192 .. "Ray", 1 + v175 * (#v166[v192 .. "Ray"] - 1), v167, v168 - 52, v169, v170 - 58, v308, 0.82)
				else
					v_u_129(v165, v166, v192 .. "Back", 2 + 22 * p163, v169, v170, v171, v312, true, v308)
					v_u_129(v165, v166, v192 .. "Front", 2 + 22 * p163, v169, v170, v171, v312, false, v308)
				end
			elseif v164 == "ud1_frost" then
				v193 = v172 and "3" or "1"
				v194 = v173 and 4 + v175 * 22 or v_u_3(p163, 0.58) * 33 + 26 + v_u_4(0, p163 - 0.58) * 77
				if v173 then
					v_u_129(v165, v166, "Cast" .. v193, 13 + v175 * 26, v167, v168, v171, v312, false, v308)
				end
				v_u_129(v165, v166, "Field" .. v193, v194, v169, v170, v171, 0.87 * v312, false, v308)
			elseif v164 == "ud1_zhuo" then
				if v173 then
					v195 = v167 + 34 * v171
					v196 = v168 - 76
					v197 = p162.l
					v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 153, 128, 76.5, 64, v195, v196, 1, 1, 1, 0, true, 0.76 * v308, v197)
					v198 = p162.pal[4]
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, 118, 58, 59, 29, v195, v196, 1, 1, 1, 0, false, 0.97 * v308, v198)
					v199 = v195 + (v169 - v195) * v175
					v200 = v196 + (v170 - 65 - v196) * v175
					v201 = p162.m
					v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 163, 121, 81.5, 60.5, v199, v200, 1, 1, 1, 0, true, 0.77 * v308, v201)
				else
					v_u_129(v165, v166, "Aura", v_u_7(28 * p163) + 1, v169, v170 + 9, v171, 1.34, true, 0.85 * v308)
					v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v169, v170 - 68, 253 * v312, 264 * v312, -38 + p163 * 49, p162.m, 0.92 * v308, false)
					v202 = v170 - 67
					v203 = 386 * (1 - p163)
					v204 = -14 * v171
					v205 = p162.pal[4]
					v206 = 0.81 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v203, 98, v203 / 2, 49, v169, v202, 1, 1, 1, math.rad(v204), false, v206, v205)
				end
			elseif v164 == "ud1_kartein" or (v164 == "ud1_oscar" or v164 == "ud1_roxana") then
				v207 = v172 and 3 or 1
				if v164 == "ud1_roxana" and p162.op == "venom" then
					v207 = v207 + 1
				end
				if v164 == "ud1_oscar" and p162.op == "regen" then
					v207 = v207 + 1
				end
				v208 = tostring(v207)
				v209 = v164 == "ud1_oscar" and (({
					28,
					35,
					30,
					37
				})[v207] or 25) or 25
				if v173 then
					v210 = v166["Cast" .. v208]
					v_u_129(v165, v166, "Cast" .. v208, 11 + v175 * (#v210 - 12), v167, v168, v171, v312, false, v308)
					v_u_146(v165, v166, "Link" .. v208, v209 + v175 * (#v166["Link" .. v208] - v209), v167, v168, v169, v170, v308, 0.95)
				else
					if v164 == "ud1_oscar" then
						v211 = ({
							46,
							54,
							48,
							56
						})[v207]
						v212 = ({
							47,
							54,
							49,
							56
						})[v207]
					elseif v164 == "ud1_kartein" then
						v212 = 34
						v211 = 26
					else
						v211 = v207 % 2 == 0 and 28 or 31
						v212 = 33
					end
					v_u_129(v165, v166, "Back" .. v208, v211 + (#v166["Back" .. v208] - v211) * p163, v169, v170, v171, 0.93 * v312, true, v308)
					v_u_129(v165, v166, "Hit" .. v208, v212 + (#v166["Hit" .. v208] - v212) * p163, v169, v170, v171, 0.96 * v312, false, v308)
				end
			elseif v164 == "ud1_miria" then
				if v173 then
					v213 = v167 + (v169 - v167) * v175
					v214 = v168 - 77 + (v170 - v168) * v175 - v_u_9(3.141592653589793 * v175) * 36
					v215 = p163 * 107
					v216 = p162.m
					v_u_104(v165, "rbxassetid://140006267397867", 1, 385, 126, 126, 88, 88, 44, 44, v213, v214, 1, 1, 1, math.rad(v215), false, v308, v216)
					v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 142, 143, 71, 71.5, v213, v214, 1, 1, 1, 0, true, v308, p162.l)
				else
					v217 = v_u_5(p163, 0, 1)
					v218 = 1 + v217 * v217 * (3 - 2 * v217) * 0.28
					v219 = v170 - 67
					v220 = 167 * v218
					v221 = 171 * v218
					v222 = 30 - 53 * p163
					v223 = p162.pal[4]
					v224 = 0.93 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v220, v221, v220 / 2, v221 / 2, v169, v219, 1, 1, 1, math.rad(v222), true, v224, v223)
					v225 = v170 - 5
					v226 = 212 * v218
					v227 = 53 * v218
					v228 = p162.m
					v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v226, v227, v226 / 2, v227 / 2, v169, v225, 1, 1, 1, 0, false, v308, v228)
					v229 = v170 - 58
					v230 = 164 * v218
					v231 = -8 * v171
					v232 = p162.pal[4]
					v233 = 0.77 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v230, 39, v230 / 2, 19.5, v169, v229, 1, 1, 1, math.rad(v231), false, v233, v232)
				end
			elseif v164 == "enryu" then
				if v173 then
					v234 = v172 and 7 or 5
					v235 = v172 and 1 or 0.82
					for v314 = 1, v234 do
						v236 = v314 - v_u_8(v234 / 2)
						v237 = v314 % 3 * 0.068
						v238 = v_u_5((p163 - 0.08 - v237) / (0.95 - v237), 0, 1)
						v239 = (v236 == 0 and 221 or v314 % 3 * 17 + 134) * v235
						v240 = v172 and v236 * 5 + 73 or v236 * 7 + 55
						v241 = (1 - v238 ^ 1.85) * (v172 and 185 or 155) + v239 * 0.34
						v242 = v169 + v171 * (v236 * 35 - v_u_10((math.rad(v240))) * v241)
						v243 = v170 - 26 - v_u_9((math.rad(v240))) * v241 - v_u_2(v236) * 6
						v244 = v_u_5(v238 / 0.29, 0, 1)
						v245 = v244 * v244 * (3 - 2 * v244)
						v246 = v238 * 0.88
						v247 = v239 * 0.86
						v248 = v171 * v240
						v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(v246, 0, 0.999) * 8) * 128 + 1, 1, 126, 126, v239, v247, v239 / 2, v247 / 2, v242, v243, 1, 1, 1, math.rad(v248), false, v245)
						if v236 ~= 0 then
							continue
						end
						v249 = v239 * 1.42
						v250 = v239 * 0.29
						v251 = v171 * v240
						v252 = 0.84 * v245
						v_u_104(v165, "rbxassetid://122010906828353", 385, 897, 126, 126, v249, v250, v249 / 2, v250 / 2, v242, v243, 1, 1, 1, math.rad(v251), true, v252)
					end
					v253 = v169 - 65 * v171
					v254 = v170 - 191
					v255 = 2 * v171
					v256 = v308 * 0.88
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 641, 126, 126, 234, 76, 117, 38, v253, v254, 1, 1, 1, math.rad(v255), true, v256)
				else
					v257 = v_u_5(2 * p163, 0, 1)
					v258 = 1 + 0.35 * (v257 * v257 * (3 - 2 * v257))
					v259 = v170 - 57
					v260 = 259 * v258
					v261 = 292 * v258
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 257, 126, 126, v260, v261, v260 / 2, v261 / 2, v169, v259, 1, 1, 1, 0, false, v308)
					v262 = v170 - 5
					v263 = 307 * v258
					v264 = 97 * v258
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 385, 126, 126, v263, v264, v263 / 2, v264 / 2, v169, v262, 1, 1, 1, 0, true, v308)
					v265 = v170 - 52
					v266 = 303 * v258
					v267 = 260 * v258
					v268 = -8 * v171
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 513, 126, 126, v266, v267, v266 / 2, v267 / 2, v169, v265, 1, 1, 1, math.rad(v268), false, v308)
					if p162.finish then
						v269 = 0.43 + 0.56 * p163
						v270 = v169 - 24 * v171
						v271 = v170 - 131 + 115 * p163
						v272 = 74 * v171
						v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(v269, 0, 0.999) * 8) * 128 + 1, 1, 126, 126, 333, 300, 166.5, 150, v270, v271, 1, 1, 1, math.rad(v272), false, v308)
					end
				end
			elseif v164 == "gun" or v164 == "thomas" then
				v273 = v173 and v175 and v175 or 1 - p163 * 0.16
				v274 = v170 - 63
				v275 = 151 + v273 * 66
				v276 = 151 + v273 * 66
				v277 = (-38 + v311 * 39) * v171
				v278 = p162.m
				v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v275, v276, v275 / 2, v276 / 2, v169, v274, 1, 1, 1, math.rad(v277), true, v308, v278)
				v279 = v170 - 3
				v280 = 130 + 80 * v273
				v281 = p162.pal[4]
				v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v280, 45, v280 / 2, 22.5, v169, v279, 1, 1, 1, 0, false, v308, v281)
				if not v173 then
					v_u_104(v165, "rbxassetid://140006267397867", 1, 257, 126, 126, 218, 77, 109, 38.5, v169, v170 - 5, 1, 1, 1, 0, false, v308, p162.m)
				end
			elseif v164 == "sage" then
				if v173 then
					v282 = p162.op == "hammer"
					v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v167 + 39 * v171, v168 - 60, 203 * v312, 190 * v312, v171 * (135 * v175 - 34), p162.m, v308 * 0.93, true)
					v_u_159(v165, v164, (v282 and 5 or 1) + v_u_3(3, (v_u_7(v175 * 4))), v167 + v171 * (v282 and 48 or 34) + (v169 - v167 - 52 * v171) * v175, v168 - 62 + (v170 - v168) * v175 - v_u_9(v175 * 3.141592653589793) * 19, v171, v312 * (v282 and 1.39 or 1.13), v308)
				else
					v_u_159(v165, v164, v_u_3(6, (v_u_7(p163 * 7))) + 9, v169, v170 - 48, v171, v312 * (p162.finish and 1.53 or 1.27), v308)
					v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v169, v170 - 54, 281 * v312, 246 * v312, v171 * (p163 * 95 - 49), p162.m, v308, true)
					v283 = v170 - 51
					v284 = 392 * (1 - p163)
					v285 = 12 * v171
					v286 = v_u_74
					v287 = 0.93 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v284, 120, v284 / 2, 60, v169, v283, 1, 1, 1, math.rad(v285), false, v287, v286)
				end
			elseif v164 == "shadow" then
				v_u_159(v165, v164, v173 and v_u_7(v175 * 7) + 1 or v_u_7(p163 * 7) + 10, v169 - v171 * (v173 and 37 * (1 - v175) or 0), v170 - 58, v171, v312 * 0.89, v308)
			elseif v164 == "urek" then
				v288 = v_u_7(p163 * 8) + 40
				if v173 then
					v289 = v167 + v171 * 27 or v169
				else
					v289 = v169
				end
				v290 = v173 and v168 - 62 or v170 - 60
				v291 = v172 and 227 or 186
				v292 = p162.m
				v293 = 0.94 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 128 * (v288 % 8) + 1, v_u_7(v288 / 8) * 128 + 1, 126, 126, v291, 187, v291 / 2, 93.5, v289, v290, 1, 1, 1, 0, true, v293, v292)
				if not v173 then
					v294 = v170 - 60
					v295 = 418 * (1 - p163)
					v296 = v_u_74
					v297 = 0.89 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v295, 122, v295 / 2, 61, v169, v294, 1, 1, 1, 0, false, v297, v296)
				end
				v_u_159(v165, v164, v173 and v_u_7(v175 * 2) + 1 or v_u_7(p163 * 2) + 3, v169 - v171 * (v173 and (65 * (1 - v175) or 0) or 0), v170 - 59, v171, v312 * (1.1 + 0.4 * v175), v308)
			elseif v164 == "jooheon" or v164 == "irene" then
				v_u_159(v165, v164, v173 and v_u_7(v175 * 2) + 13 or v_u_7(p163 * 2) + 15, v169, v170 - 69, v171, v312 * (0.88 + 0.34 * v175), v308)
			end
			return v313 < v165.used
		end
		v315 = v172 and "Greed" or "Bite"
		v316 = v173 and 3 + v175 * 16 or 19 + p163 * 17
		if not v173 and p163 >= 0.5 then
			if v173 then
				v298 = v_u_5((p163 - 0.42) / 0.42, 0, 1)
				v299 = v298 * v298 * (3 - 2 * v298) or 1
			else
				v299 = 1
			end
			v317 = v308 * v299
			v_u_129(v165, v166, v315 .. "B", v316, v169, v170, v171, 0.84 * v312, true, v317)
			v_u_129(v165, v166, v315 .. "F", v316, v169, v170, v171, 0.84 * v312, false, v317)
			if not v173 then
				v_u_129(v165, v166, v172 and "Crimson" or "Ice", 1 + p163 * 16, v169, v170, v171, 0.64 * v312, false, 0.89 * v308)
			end
			return v313 < v165.used
		end
		if v173 then
			v300 = v_u_5((p163 - 0.2) / 0.81, 0, 1)
			v301 = v300 * v300 * (3 - 2 * v300)
			if v301 then
				v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
				v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
				if v173 and v308 then
					v304 = v308
				else
					v305 = v_u_5(p163 / 0.5, 0, 1)
					v304 = 1 - v305 * v305 * (3 - 2 * v305)
				end
				v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
				v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
			else
				v301 = 1 + p163 * 0.38
				v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
				v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
				if v173 and v308 then
					v304 = v308
				else
					v305 = v_u_5(p163 / 0.5, 0, 1)
					v304 = 1 - v305 * v305 * (3 - 2 * v305)
				end
				v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
				v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
			end
		else
			v301 = 1 + p163 * 0.38
			v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
			v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
			if v173 and v308 then
				v304 = v308
			else
				v305 = v_u_5(p163 / 0.5, 0, 1)
				v304 = 1 - v305 * v305 * (3 - 2 * v305)
			end
			v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
			v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
		end
		if v173 then
			v298 = v_u_5((p163 - 0.42) / 0.42, 0, 1)
			v299 = v298 * v298 * (3 - 2 * v298) or 1
		else
			v299 = 1
		end
		v317 = v308 * v299
		v_u_129(v165, v166, v315 .. "B", v316, v169, v170, v171, 0.84 * v312, true, v317)
		v_u_129(v165, v166, v315 .. "F", v316, v169, v170, v171, 0.84 * v312, false, v317)
		if not v173 then
			v_u_129(v165, v166, v172 and "Crimson" or "Ice", 1 + p163 * 16, v169, v170, v171, 0.64 * v312, false, 0.89 * v308)
		end
		return v313 < v165.used
	end
	local v307 = v_u_5(p163 / 0.27, 0, 1)
	local v308 = v307 * v307 * (3 - 2 * v307)
	if v308 then
		v311 = v173 and p163 and p163 or 1 + p163
		v312 = (v172 and 1.04 or 0.94) * (p162.finish and 1.035 or 1)
		if v173 then
			v174 = v_u_5((p163 - 0.1) / 0.9, 0, 1)
			v175 = v174 * v174 * (3 - 2 * v174) or 1
		else
			v175 = 1
		end
		v313 = v165.used
		if v164 ~= "ud1_greed" then
			if v164 == "ud1_tide" then
				if p162.op == "bind" then
					v176 = v167 + (v169 - v167) * v175
					v177 = v168 + (v170 - v168) * v175
					if v173 then
						v_u_129(v165, v166, "Wave", 4 + v175 * 22, v176, v177, v171, 0.77 * v312, true, v308)
						v_u_129(v165, v166, "Toss", 1 + v175 * 15, v176, v177 - 69 - v_u_9(3.141592653589793 * v175) * 38, v171, 0.72 * v312, false, v308)
					end
					v_u_129(v165, v166, "Bind", v173 and 2 + v175 * 6 or 8 + p163 * 18, v169, v170, v171, 0.94 * v312, false, v308 * (v173 and v175 and v175 or 1))
				else
					v178 = 1 - (1 - v175) ^ 2
					v179 = v167 + (v169 - v167) * v178
					v180 = v168 + (v170 - v168) * v178
					v_u_129(v165, v166, "Bind", v173 and 2 + v175 * 10 or 12 + p163 * 14, v179, v180 + 4, v171, 0.81 * v312, true, v308)
					v181 = v180 - 6
					v182 = 176 + 50 * v178
					v183 = 35 + 12 * v178
					v184 = p162.m
					v185 = 0.82 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v182, v183, v182 / 2, v183 / 2, v179, v181, 1, 1, 1, 0, false, v185, v184)
					v186 = v180 - 60
					v187 = 157 + 41 * v178
					v188 = 153 + 41 * v178
					v189 = v171 * (-24 + v311 * 27)
					v190 = p162.pal[4]
					v191 = 0.64 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v187, v188, v187 / 2, v188 / 2, v179, v186, 1, 1, 1, math.rad(v189), true, v191, v190)
				end
			elseif v164 == "ud1_solar" then
				if v173 then
					if v172 then
						v_u_129(v165, v166, "Gate", 3 + v175 * 24, v169, v170, v171, 0.86, true, v308)
						v_u_129(v165, v166, "Blade", 5 + v175 * 22, v169, v170, v171, 1.02, false, v308)
					else
						v_u_129(v165, v166, "SacredEdge", 22 + v175 * 31, v167, v168, v171, 0.95, false, v308)
						v_u_129(v165, v166, "Slash", 1 + v175 * 9, v169, v170, v171, v312, false, v308 * v175)
					end
				else
					v_u_129(v165, v166, "Landing", 1 + p163 * 22, v169, v170, v171, v312, true, v308)
					v_u_129(v165, v166, v172 and "SolarHit" or "SacredHit", 1 + p163 * 24, v169, v170, v171, 0.92 * v312, false, v308)
					if v172 then
						v_u_129(v165, v166, "Blade", 27 + 22 * p163, v169, v170, v171, 1.02, false, v308)
					end
				end
			elseif v164 == "ud1_jade" then
				v192 = p162.op == "speed" and "Haste" or (p162.op == "guard" and "Guard" or "Six")
				if v173 then
					if v192 == "Haste" then
						v_u_129(v165, v166, "HasteSoul", 16 + v175 * 32, v167, v168, v171, 1.04, true, v308)
						v_u_129(v165, v166, "HasteRing", 16 + v175 * 32, v167, v168, v171, 1.04, false, v308)
					else
						v_u_129(v165, v166, v192 .. "Tower", 12 + v175 * 34, v167, v168, v171, 0.9, true, v308)
					end
					v_u_146(v165, v166, v192 .. "Ray", 1 + v175 * (#v166[v192 .. "Ray"] - 1), v167, v168 - 52, v169, v170 - 58, v308, 0.82)
				else
					v_u_129(v165, v166, v192 .. "Back", 2 + 22 * p163, v169, v170, v171, v312, true, v308)
					v_u_129(v165, v166, v192 .. "Front", 2 + 22 * p163, v169, v170, v171, v312, false, v308)
				end
			elseif v164 == "ud1_frost" then
				v193 = v172 and "3" or "1"
				v194 = v173 and 4 + v175 * 22 or v_u_3(p163, 0.58) * 33 + 26 + v_u_4(0, p163 - 0.58) * 77
				if v173 then
					v_u_129(v165, v166, "Cast" .. v193, 13 + v175 * 26, v167, v168, v171, v312, false, v308)
				end
				v_u_129(v165, v166, "Field" .. v193, v194, v169, v170, v171, 0.87 * v312, false, v308)
			elseif v164 == "ud1_zhuo" then
				if v173 then
					v195 = v167 + 34 * v171
					v196 = v168 - 76
					v197 = p162.l
					v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 153, 128, 76.5, 64, v195, v196, 1, 1, 1, 0, true, 0.76 * v308, v197)
					v198 = p162.pal[4]
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, 118, 58, 59, 29, v195, v196, 1, 1, 1, 0, false, 0.97 * v308, v198)
					v199 = v195 + (v169 - v195) * v175
					v200 = v196 + (v170 - 65 - v196) * v175
					v201 = p162.m
					v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 163, 121, 81.5, 60.5, v199, v200, 1, 1, 1, 0, true, 0.77 * v308, v201)
				else
					v_u_129(v165, v166, "Aura", v_u_7(28 * p163) + 1, v169, v170 + 9, v171, 1.34, true, 0.85 * v308)
					v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v169, v170 - 68, 253 * v312, 264 * v312, -38 + p163 * 49, p162.m, 0.92 * v308, false)
					v202 = v170 - 67
					v203 = 386 * (1 - p163)
					v204 = -14 * v171
					v205 = p162.pal[4]
					v206 = 0.81 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v203, 98, v203 / 2, 49, v169, v202, 1, 1, 1, math.rad(v204), false, v206, v205)
				end
			elseif v164 == "ud1_kartein" or (v164 == "ud1_oscar" or v164 == "ud1_roxana") then
				v207 = v172 and 3 or 1
				if v164 == "ud1_roxana" and p162.op == "venom" then
					v207 = v207 + 1
				end
				if v164 == "ud1_oscar" and p162.op == "regen" then
					v207 = v207 + 1
				end
				v208 = tostring(v207)
				v209 = v164 == "ud1_oscar" and (({
					28,
					35,
					30,
					37
				})[v207] or 25) or 25
				if v173 then
					v210 = v166["Cast" .. v208]
					v_u_129(v165, v166, "Cast" .. v208, 11 + v175 * (#v210 - 12), v167, v168, v171, v312, false, v308)
					v_u_146(v165, v166, "Link" .. v208, v209 + v175 * (#v166["Link" .. v208] - v209), v167, v168, v169, v170, v308, 0.95)
				else
					if v164 == "ud1_oscar" then
						v211 = ({
							46,
							54,
							48,
							56
						})[v207]
						v212 = ({
							47,
							54,
							49,
							56
						})[v207]
					elseif v164 == "ud1_kartein" then
						v212 = 34
						v211 = 26
					else
						v211 = v207 % 2 == 0 and 28 or 31
						v212 = 33
					end
					v_u_129(v165, v166, "Back" .. v208, v211 + (#v166["Back" .. v208] - v211) * p163, v169, v170, v171, 0.93 * v312, true, v308)
					v_u_129(v165, v166, "Hit" .. v208, v212 + (#v166["Hit" .. v208] - v212) * p163, v169, v170, v171, 0.96 * v312, false, v308)
				end
			elseif v164 == "ud1_miria" then
				if v173 then
					v213 = v167 + (v169 - v167) * v175
					v214 = v168 - 77 + (v170 - v168) * v175 - v_u_9(3.141592653589793 * v175) * 36
					v215 = p163 * 107
					v216 = p162.m
					v_u_104(v165, "rbxassetid://140006267397867", 1, 385, 126, 126, 88, 88, 44, 44, v213, v214, 1, 1, 1, math.rad(v215), false, v308, v216)
					v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 142, 143, 71, 71.5, v213, v214, 1, 1, 1, 0, true, v308, p162.l)
				else
					v217 = v_u_5(p163, 0, 1)
					v218 = 1 + v217 * v217 * (3 - 2 * v217) * 0.28
					v219 = v170 - 67
					v220 = 167 * v218
					v221 = 171 * v218
					v222 = 30 - 53 * p163
					v223 = p162.pal[4]
					v224 = 0.93 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v220, v221, v220 / 2, v221 / 2, v169, v219, 1, 1, 1, math.rad(v222), true, v224, v223)
					v225 = v170 - 5
					v226 = 212 * v218
					v227 = 53 * v218
					v228 = p162.m
					v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v226, v227, v226 / 2, v227 / 2, v169, v225, 1, 1, 1, 0, false, v308, v228)
					v229 = v170 - 58
					v230 = 164 * v218
					v231 = -8 * v171
					v232 = p162.pal[4]
					v233 = 0.77 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v230, 39, v230 / 2, 19.5, v169, v229, 1, 1, 1, math.rad(v231), false, v233, v232)
				end
			elseif v164 == "enryu" then
				if v173 then
					v234 = v172 and 7 or 5
					v235 = v172 and 1 or 0.82
					for v314 = 1, v234 do
						v236 = v314 - v_u_8(v234 / 2)
						v237 = v314 % 3 * 0.068
						v238 = v_u_5((p163 - 0.08 - v237) / (0.95 - v237), 0, 1)
						v239 = (v236 == 0 and 221 or v314 % 3 * 17 + 134) * v235
						v240 = v172 and v236 * 5 + 73 or v236 * 7 + 55
						v241 = (1 - v238 ^ 1.85) * (v172 and 185 or 155) + v239 * 0.34
						v242 = v169 + v171 * (v236 * 35 - v_u_10((math.rad(v240))) * v241)
						v243 = v170 - 26 - v_u_9((math.rad(v240))) * v241 - v_u_2(v236) * 6
						v244 = v_u_5(v238 / 0.29, 0, 1)
						v245 = v244 * v244 * (3 - 2 * v244)
						v246 = v238 * 0.88
						v247 = v239 * 0.86
						v248 = v171 * v240
						v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(v246, 0, 0.999) * 8) * 128 + 1, 1, 126, 126, v239, v247, v239 / 2, v247 / 2, v242, v243, 1, 1, 1, math.rad(v248), false, v245)
						if v236 ~= 0 then
							continue
						end
						v249 = v239 * 1.42
						v250 = v239 * 0.29
						v251 = v171 * v240
						v252 = 0.84 * v245
						v_u_104(v165, "rbxassetid://122010906828353", 385, 897, 126, 126, v249, v250, v249 / 2, v250 / 2, v242, v243, 1, 1, 1, math.rad(v251), true, v252)
					end
					v253 = v169 - 65 * v171
					v254 = v170 - 191
					v255 = 2 * v171
					v256 = v308 * 0.88
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 641, 126, 126, 234, 76, 117, 38, v253, v254, 1, 1, 1, math.rad(v255), true, v256)
				else
					v257 = v_u_5(2 * p163, 0, 1)
					v258 = 1 + 0.35 * (v257 * v257 * (3 - 2 * v257))
					v259 = v170 - 57
					v260 = 259 * v258
					v261 = 292 * v258
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 257, 126, 126, v260, v261, v260 / 2, v261 / 2, v169, v259, 1, 1, 1, 0, false, v308)
					v262 = v170 - 5
					v263 = 307 * v258
					v264 = 97 * v258
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 385, 126, 126, v263, v264, v263 / 2, v264 / 2, v169, v262, 1, 1, 1, 0, true, v308)
					v265 = v170 - 52
					v266 = 303 * v258
					v267 = 260 * v258
					v268 = -8 * v171
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 513, 126, 126, v266, v267, v266 / 2, v267 / 2, v169, v265, 1, 1, 1, math.rad(v268), false, v308)
					if p162.finish then
						v269 = 0.43 + 0.56 * p163
						v270 = v169 - 24 * v171
						v271 = v170 - 131 + 115 * p163
						v272 = 74 * v171
						v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(v269, 0, 0.999) * 8) * 128 + 1, 1, 126, 126, 333, 300, 166.5, 150, v270, v271, 1, 1, 1, math.rad(v272), false, v308)
					end
				end
			elseif v164 == "gun" or v164 == "thomas" then
				v273 = v173 and v175 and v175 or 1 - p163 * 0.16
				v274 = v170 - 63
				v275 = 151 + v273 * 66
				v276 = 151 + v273 * 66
				v277 = (-38 + v311 * 39) * v171
				v278 = p162.m
				v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v275, v276, v275 / 2, v276 / 2, v169, v274, 1, 1, 1, math.rad(v277), true, v308, v278)
				v279 = v170 - 3
				v280 = 130 + 80 * v273
				v281 = p162.pal[4]
				v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v280, 45, v280 / 2, 22.5, v169, v279, 1, 1, 1, 0, false, v308, v281)
				if not v173 then
					v_u_104(v165, "rbxassetid://140006267397867", 1, 257, 126, 126, 218, 77, 109, 38.5, v169, v170 - 5, 1, 1, 1, 0, false, v308, p162.m)
				end
			elseif v164 == "sage" then
				if v173 then
					v282 = p162.op == "hammer"
					v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v167 + 39 * v171, v168 - 60, 203 * v312, 190 * v312, v171 * (135 * v175 - 34), p162.m, v308 * 0.93, true)
					v_u_159(v165, v164, (v282 and 5 or 1) + v_u_3(3, (v_u_7(v175 * 4))), v167 + v171 * (v282 and 48 or 34) + (v169 - v167 - 52 * v171) * v175, v168 - 62 + (v170 - v168) * v175 - v_u_9(v175 * 3.141592653589793) * 19, v171, v312 * (v282 and 1.39 or 1.13), v308)
				else
					v_u_159(v165, v164, v_u_3(6, (v_u_7(p163 * 7))) + 9, v169, v170 - 48, v171, v312 * (p162.finish and 1.53 or 1.27), v308)
					v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v169, v170 - 54, 281 * v312, 246 * v312, v171 * (p163 * 95 - 49), p162.m, v308, true)
					v283 = v170 - 51
					v284 = 392 * (1 - p163)
					v285 = 12 * v171
					v286 = v_u_74
					v287 = 0.93 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v284, 120, v284 / 2, 60, v169, v283, 1, 1, 1, math.rad(v285), false, v287, v286)
				end
			elseif v164 == "shadow" then
				v_u_159(v165, v164, v173 and v_u_7(v175 * 7) + 1 or v_u_7(p163 * 7) + 10, v169 - v171 * (v173 and 37 * (1 - v175) or 0), v170 - 58, v171, v312 * 0.89, v308)
			elseif v164 == "urek" then
				v288 = v_u_7(p163 * 8) + 40
				if v173 then
					v289 = v167 + v171 * 27 or v169
				else
					v289 = v169
				end
				v290 = v173 and v168 - 62 or v170 - 60
				v291 = v172 and 227 or 186
				v292 = p162.m
				v293 = 0.94 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 128 * (v288 % 8) + 1, v_u_7(v288 / 8) * 128 + 1, 126, 126, v291, 187, v291 / 2, 93.5, v289, v290, 1, 1, 1, 0, true, v293, v292)
				if not v173 then
					v294 = v170 - 60
					v295 = 418 * (1 - p163)
					v296 = v_u_74
					v297 = 0.89 * v308
					v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v295, 122, v295 / 2, 61, v169, v294, 1, 1, 1, 0, false, v297, v296)
				end
				v_u_159(v165, v164, v173 and v_u_7(v175 * 2) + 1 or v_u_7(p163 * 2) + 3, v169 - v171 * (v173 and (65 * (1 - v175) or 0) or 0), v170 - 59, v171, v312 * (1.1 + 0.4 * v175), v308)
			elseif v164 == "jooheon" or v164 == "irene" then
				v_u_159(v165, v164, v173 and v_u_7(v175 * 2) + 13 or v_u_7(p163 * 2) + 15, v169, v170 - 69, v171, v312 * (0.88 + 0.34 * v175), v308)
			end
			return v313 < v165.used
		end
		v315 = v172 and "Greed" or "Bite"
		v316 = v173 and 3 + v175 * 16 or 19 + p163 * 17
		if not v173 and p163 >= 0.5 then
			if v173 then
				v298 = v_u_5((p163 - 0.42) / 0.42, 0, 1)
				v299 = v298 * v298 * (3 - 2 * v298) or 1
			else
				v299 = 1
			end
			v317 = v308 * v299
			v_u_129(v165, v166, v315 .. "B", v316, v169, v170, v171, 0.84 * v312, true, v317)
			v_u_129(v165, v166, v315 .. "F", v316, v169, v170, v171, 0.84 * v312, false, v317)
			if not v173 then
				v_u_129(v165, v166, v172 and "Crimson" or "Ice", 1 + p163 * 16, v169, v170, v171, 0.64 * v312, false, 0.89 * v308)
			end
			return v313 < v165.used
		end
		if v173 then
			v300 = v_u_5((p163 - 0.2) / 0.81, 0, 1)
			v301 = v300 * v300 * (3 - 2 * v300)
			if v301 then
				v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
				v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
				if v173 and v308 then
					v304 = v308
				else
					v305 = v_u_5(p163 / 0.5, 0, 1)
					v304 = 1 - v305 * v305 * (3 - 2 * v305)
				end
				v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
				v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
			else
				v301 = 1 + p163 * 0.38
				v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
				v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
				if v173 and v308 then
					v304 = v308
				else
					v305 = v_u_5(p163 / 0.5, 0, 1)
					v304 = 1 - v305 * v305 * (3 - 2 * v305)
				end
				v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
				v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
			end
		else
			v301 = 1 + p163 * 0.38
			v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
			v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
			if v173 and v308 then
				v304 = v308
			else
				v305 = v_u_5(p163 / 0.5, 0, 1)
				v304 = 1 - v305 * v305 * (3 - 2 * v305)
			end
			v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
			v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
		end
		if v173 then
			v298 = v_u_5((p163 - 0.42) / 0.42, 0, 1)
			v299 = v298 * v298 * (3 - 2 * v298) or 1
		else
			v299 = 1
		end
		v317 = v308 * v299
		v_u_129(v165, v166, v315 .. "B", v316, v169, v170, v171, 0.84 * v312, true, v317)
		v_u_129(v165, v166, v315 .. "F", v316, v169, v170, v171, 0.84 * v312, false, v317)
		if not v173 then
			v_u_129(v165, v166, v172 and "Crimson" or "Ice", 1 + p163 * 16, v169, v170, v171, 0.64 * v312, false, 0.89 * v308)
		end
		return v313 < v165.used
	end
	local v310 = v_u_5((p163 - 0.53) / 0.46, 0, 1)
	v308 = 1 - v310 * v310 * (3 - 2 * v310)
	local v311 = v173 and p163 and p163 or 1 + p163
	local v312 = (v172 and 1.04 or 0.94) * (p162.finish and 1.035 or 1)
	if v173 then
		v174 = v_u_5((p163 - 0.1) / 0.9, 0, 1)
		v175 = v174 * v174 * (3 - 2 * v174) or 1
	else
		v175 = 1
	end
	local v313 = v165.used
	if v164 ~= "ud1_greed" then
		if v164 == "ud1_tide" then
			if p162.op == "bind" then
				v176 = v167 + (v169 - v167) * v175
				v177 = v168 + (v170 - v168) * v175
				if v173 then
					v_u_129(v165, v166, "Wave", 4 + v175 * 22, v176, v177, v171, 0.77 * v312, true, v308)
					v_u_129(v165, v166, "Toss", 1 + v175 * 15, v176, v177 - 69 - v_u_9(3.141592653589793 * v175) * 38, v171, 0.72 * v312, false, v308)
				end
				v_u_129(v165, v166, "Bind", v173 and 2 + v175 * 6 or 8 + p163 * 18, v169, v170, v171, 0.94 * v312, false, v308 * (v173 and v175 and v175 or 1))
			else
				v178 = 1 - (1 - v175) ^ 2
				v179 = v167 + (v169 - v167) * v178
				v180 = v168 + (v170 - v168) * v178
				v_u_129(v165, v166, "Bind", v173 and 2 + v175 * 10 or 12 + p163 * 14, v179, v180 + 4, v171, 0.81 * v312, true, v308)
				v181 = v180 - 6
				v182 = 176 + 50 * v178
				v183 = 35 + 12 * v178
				v184 = p162.m
				v185 = 0.82 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v182, v183, v182 / 2, v183 / 2, v179, v181, 1, 1, 1, 0, false, v185, v184)
				v186 = v180 - 60
				v187 = 157 + 41 * v178
				v188 = 153 + 41 * v178
				v189 = v171 * (-24 + v311 * 27)
				v190 = p162.pal[4]
				v191 = 0.64 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v187, v188, v187 / 2, v188 / 2, v179, v186, 1, 1, 1, math.rad(v189), true, v191, v190)
			end
		elseif v164 == "ud1_solar" then
			if v173 then
				if v172 then
					v_u_129(v165, v166, "Gate", 3 + v175 * 24, v169, v170, v171, 0.86, true, v308)
					v_u_129(v165, v166, "Blade", 5 + v175 * 22, v169, v170, v171, 1.02, false, v308)
				else
					v_u_129(v165, v166, "SacredEdge", 22 + v175 * 31, v167, v168, v171, 0.95, false, v308)
					v_u_129(v165, v166, "Slash", 1 + v175 * 9, v169, v170, v171, v312, false, v308 * v175)
				end
			else
				v_u_129(v165, v166, "Landing", 1 + p163 * 22, v169, v170, v171, v312, true, v308)
				v_u_129(v165, v166, v172 and "SolarHit" or "SacredHit", 1 + p163 * 24, v169, v170, v171, 0.92 * v312, false, v308)
				if v172 then
					v_u_129(v165, v166, "Blade", 27 + 22 * p163, v169, v170, v171, 1.02, false, v308)
				end
			end
		elseif v164 == "ud1_jade" then
			v192 = p162.op == "speed" and "Haste" or (p162.op == "guard" and "Guard" or "Six")
			if v173 then
				if v192 == "Haste" then
					v_u_129(v165, v166, "HasteSoul", 16 + v175 * 32, v167, v168, v171, 1.04, true, v308)
					v_u_129(v165, v166, "HasteRing", 16 + v175 * 32, v167, v168, v171, 1.04, false, v308)
				else
					v_u_129(v165, v166, v192 .. "Tower", 12 + v175 * 34, v167, v168, v171, 0.9, true, v308)
				end
				v_u_146(v165, v166, v192 .. "Ray", 1 + v175 * (#v166[v192 .. "Ray"] - 1), v167, v168 - 52, v169, v170 - 58, v308, 0.82)
			else
				v_u_129(v165, v166, v192 .. "Back", 2 + 22 * p163, v169, v170, v171, v312, true, v308)
				v_u_129(v165, v166, v192 .. "Front", 2 + 22 * p163, v169, v170, v171, v312, false, v308)
			end
		elseif v164 == "ud1_frost" then
			v193 = v172 and "3" or "1"
			v194 = v173 and 4 + v175 * 22 or v_u_3(p163, 0.58) * 33 + 26 + v_u_4(0, p163 - 0.58) * 77
			if v173 then
				v_u_129(v165, v166, "Cast" .. v193, 13 + v175 * 26, v167, v168, v171, v312, false, v308)
			end
			v_u_129(v165, v166, "Field" .. v193, v194, v169, v170, v171, 0.87 * v312, false, v308)
		elseif v164 == "ud1_zhuo" then
			if v173 then
				v195 = v167 + 34 * v171
				v196 = v168 - 76
				v197 = p162.l
				v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 153, 128, 76.5, 64, v195, v196, 1, 1, 1, 0, true, 0.76 * v308, v197)
				v198 = p162.pal[4]
				v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, 118, 58, 59, 29, v195, v196, 1, 1, 1, 0, false, 0.97 * v308, v198)
				v199 = v195 + (v169 - v195) * v175
				v200 = v196 + (v170 - 65 - v196) * v175
				v201 = p162.m
				v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 163, 121, 81.5, 60.5, v199, v200, 1, 1, 1, 0, true, 0.77 * v308, v201)
			else
				v_u_129(v165, v166, "Aura", v_u_7(28 * p163) + 1, v169, v170 + 9, v171, 1.34, true, 0.85 * v308)
				v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v169, v170 - 68, 253 * v312, 264 * v312, -38 + p163 * 49, p162.m, 0.92 * v308, false)
				v202 = v170 - 67
				v203 = 386 * (1 - p163)
				v204 = -14 * v171
				v205 = p162.pal[4]
				v206 = 0.81 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v203, 98, v203 / 2, 49, v169, v202, 1, 1, 1, math.rad(v204), false, v206, v205)
			end
		elseif v164 == "ud1_kartein" or (v164 == "ud1_oscar" or v164 == "ud1_roxana") then
			v207 = v172 and 3 or 1
			if v164 == "ud1_roxana" and p162.op == "venom" then
				v207 = v207 + 1
			end
			if v164 == "ud1_oscar" and p162.op == "regen" then
				v207 = v207 + 1
			end
			v208 = tostring(v207)
			v209 = v164 == "ud1_oscar" and (({
				28,
				35,
				30,
				37
			})[v207] or 25) or 25
			if v173 then
				v210 = v166["Cast" .. v208]
				v_u_129(v165, v166, "Cast" .. v208, 11 + v175 * (#v210 - 12), v167, v168, v171, v312, false, v308)
				v_u_146(v165, v166, "Link" .. v208, v209 + v175 * (#v166["Link" .. v208] - v209), v167, v168, v169, v170, v308, 0.95)
			else
				if v164 == "ud1_oscar" then
					v211 = ({
						46,
						54,
						48,
						56
					})[v207]
					v212 = ({
						47,
						54,
						49,
						56
					})[v207]
				elseif v164 == "ud1_kartein" then
					v212 = 34
					v211 = 26
				else
					v211 = v207 % 2 == 0 and 28 or 31
					v212 = 33
				end
				v_u_129(v165, v166, "Back" .. v208, v211 + (#v166["Back" .. v208] - v211) * p163, v169, v170, v171, 0.93 * v312, true, v308)
				v_u_129(v165, v166, "Hit" .. v208, v212 + (#v166["Hit" .. v208] - v212) * p163, v169, v170, v171, 0.96 * v312, false, v308)
			end
		elseif v164 == "ud1_miria" then
			if v173 then
				v213 = v167 + (v169 - v167) * v175
				v214 = v168 - 77 + (v170 - v168) * v175 - v_u_9(3.141592653589793 * v175) * 36
				v215 = p163 * 107
				v216 = p162.m
				v_u_104(v165, "rbxassetid://140006267397867", 1, 385, 126, 126, 88, 88, 44, 44, v213, v214, 1, 1, 1, math.rad(v215), false, v308, v216)
				v_u_104(v165, "rbxassetid://140006267397867", 1, 1, 126, 126, 142, 143, 71, 71.5, v213, v214, 1, 1, 1, 0, true, v308, p162.l)
			else
				v217 = v_u_5(p163, 0, 1)
				v218 = 1 + v217 * v217 * (3 - 2 * v217) * 0.28
				v219 = v170 - 67
				v220 = 167 * v218
				v221 = 171 * v218
				v222 = 30 - 53 * p163
				v223 = p162.pal[4]
				v224 = 0.93 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v220, v221, v220 / 2, v221 / 2, v169, v219, 1, 1, 1, math.rad(v222), true, v224, v223)
				v225 = v170 - 5
				v226 = 212 * v218
				v227 = 53 * v218
				v228 = p162.m
				v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v226, v227, v226 / 2, v227 / 2, v169, v225, 1, 1, 1, 0, false, v308, v228)
				v229 = v170 - 58
				v230 = 164 * v218
				v231 = -8 * v171
				v232 = p162.pal[4]
				v233 = 0.77 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v230, 39, v230 / 2, 19.5, v169, v229, 1, 1, 1, math.rad(v231), false, v233, v232)
			end
		elseif v164 == "enryu" then
			if v173 then
				v234 = v172 and 7 or 5
				v235 = v172 and 1 or 0.82
				for v314 = 1, v234 do
					v236 = v314 - v_u_8(v234 / 2)
					v237 = v314 % 3 * 0.068
					v238 = v_u_5((p163 - 0.08 - v237) / (0.95 - v237), 0, 1)
					v239 = (v236 == 0 and 221 or v314 % 3 * 17 + 134) * v235
					v240 = v172 and v236 * 5 + 73 or v236 * 7 + 55
					v241 = (1 - v238 ^ 1.85) * (v172 and 185 or 155) + v239 * 0.34
					v242 = v169 + v171 * (v236 * 35 - v_u_10((math.rad(v240))) * v241)
					v243 = v170 - 26 - v_u_9((math.rad(v240))) * v241 - v_u_2(v236) * 6
					v244 = v_u_5(v238 / 0.29, 0, 1)
					v245 = v244 * v244 * (3 - 2 * v244)
					v246 = v238 * 0.88
					v247 = v239 * 0.86
					v248 = v171 * v240
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(v246, 0, 0.999) * 8) * 128 + 1, 1, 126, 126, v239, v247, v239 / 2, v247 / 2, v242, v243, 1, 1, 1, math.rad(v248), false, v245)
					if v236 ~= 0 then
						continue
					end
					v249 = v239 * 1.42
					v250 = v239 * 0.29
					v251 = v171 * v240
					v252 = 0.84 * v245
					v_u_104(v165, "rbxassetid://122010906828353", 385, 897, 126, 126, v249, v250, v249 / 2, v250 / 2, v242, v243, 1, 1, 1, math.rad(v251), true, v252)
				end
				v253 = v169 - 65 * v171
				v254 = v170 - 191
				v255 = 2 * v171
				v256 = v308 * 0.88
				v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 641, 126, 126, 234, 76, 117, 38, v253, v254, 1, 1, 1, math.rad(v255), true, v256)
			else
				v257 = v_u_5(2 * p163, 0, 1)
				v258 = 1 + 0.35 * (v257 * v257 * (3 - 2 * v257))
				v259 = v170 - 57
				v260 = 259 * v258
				v261 = 292 * v258
				v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 257, 126, 126, v260, v261, v260 / 2, v261 / 2, v169, v259, 1, 1, 1, 0, false, v308)
				v262 = v170 - 5
				v263 = 307 * v258
				v264 = 97 * v258
				v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 385, 126, 126, v263, v264, v263 / 2, v264 / 2, v169, v262, 1, 1, 1, 0, true, v308)
				v265 = v170 - 52
				v266 = 303 * v258
				v267 = 260 * v258
				v268 = -8 * v171
				v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(p163, 0, 0.999) * 8) * 128 + 1, 513, 126, 126, v266, v267, v266 / 2, v267 / 2, v169, v265, 1, 1, 1, math.rad(v268), false, v308)
				if p162.finish then
					v269 = 0.43 + 0.56 * p163
					v270 = v169 - 24 * v171
					v271 = v170 - 131 + 115 * p163
					v272 = 74 * v171
					v_u_104(v165, "rbxassetid://122010906828353", v_u_7(v_u_5(v269, 0, 0.999) * 8) * 128 + 1, 1, 126, 126, 333, 300, 166.5, 150, v270, v271, 1, 1, 1, math.rad(v272), false, v308)
				end
			end
		elseif v164 == "gun" or v164 == "thomas" then
			v273 = v173 and v175 and v175 or 1 - p163 * 0.16
			v274 = v170 - 63
			v275 = 151 + v273 * 66
			v276 = 151 + v273 * 66
			v277 = (-38 + v311 * 39) * v171
			v278 = p162.m
			v_u_104(v165, "rbxassetid://140006267397867", 769, 257, 126, 126, v275, v276, v275 / 2, v276 / 2, v169, v274, 1, 1, 1, math.rad(v277), true, v308, v278)
			v279 = v170 - 3
			v280 = 130 + 80 * v273
			v281 = p162.pal[4]
			v_u_104(v165, "rbxassetid://140006267397867", 641, 1, 126, 126, v280, 45, v280 / 2, 22.5, v169, v279, 1, 1, 1, 0, false, v308, v281)
			if not v173 then
				v_u_104(v165, "rbxassetid://140006267397867", 1, 257, 126, 126, 218, 77, 109, 38.5, v169, v170 - 5, 1, 1, 1, 0, false, v308, p162.m)
			end
		elseif v164 == "sage" then
			if v173 then
				v282 = p162.op == "hammer"
				v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v167 + 39 * v171, v168 - 60, 203 * v312, 190 * v312, v171 * (135 * v175 - 34), p162.m, v308 * 0.93, true)
				v_u_159(v165, v164, (v282 and 5 or 1) + v_u_3(3, (v_u_7(v175 * 4))), v167 + v171 * (v282 and 48 or 34) + (v169 - v167 - 52 * v171) * v175, v168 - 62 + (v170 - v168) * v175 - v_u_9(v175 * 3.141592653589793) * 19, v171, v312 * (v282 and 1.39 or 1.13), v308)
			else
				v_u_159(v165, v164, v_u_3(6, (v_u_7(p163 * 7))) + 9, v169, v170 - 48, v171, v312 * (p162.finish and 1.53 or 1.27), v308)
				v_u_115(v165, v_u_3(7, (v_u_7(p163 * 8))) + 56, v169, v170 - 54, 281 * v312, 246 * v312, v171 * (p163 * 95 - 49), p162.m, v308, true)
				v283 = v170 - 51
				v284 = 392 * (1 - p163)
				v285 = 12 * v171
				v286 = v_u_74
				v287 = 0.93 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v284, 120, v284 / 2, 60, v169, v283, 1, 1, 1, math.rad(v285), false, v287, v286)
			end
		elseif v164 == "shadow" then
			v_u_159(v165, v164, v173 and v_u_7(v175 * 7) + 1 or v_u_7(p163 * 7) + 10, v169 - v171 * (v173 and 37 * (1 - v175) or 0), v170 - 58, v171, v312 * 0.89, v308)
		elseif v164 == "urek" then
			v288 = v_u_7(p163 * 8) + 40
			if v173 then
				v289 = v167 + v171 * 27 or v169
			else
				v289 = v169
			end
			v290 = v173 and v168 - 62 or v170 - 60
			v291 = v172 and 227 or 186
			v292 = p162.m
			v293 = 0.94 * v308
			v_u_104(v165, "rbxassetid://140006267397867", 128 * (v288 % 8) + 1, v_u_7(v288 / 8) * 128 + 1, 126, 126, v291, 187, v291 / 2, 93.5, v289, v290, 1, 1, 1, 0, true, v293, v292)
			if not v173 then
				v294 = v170 - 60
				v295 = 418 * (1 - p163)
				v296 = v_u_74
				v297 = 0.89 * v308
				v_u_104(v165, "rbxassetid://140006267397867", 129, 1, 126, 126, v295, 122, v295 / 2, 61, v169, v294, 1, 1, 1, 0, false, v297, v296)
			end
			v_u_159(v165, v164, v173 and v_u_7(v175 * 2) + 1 or v_u_7(p163 * 2) + 3, v169 - v171 * (v173 and (65 * (1 - v175) or 0) or 0), v170 - 59, v171, v312 * (1.1 + 0.4 * v175), v308)
		elseif v164 == "jooheon" or v164 == "irene" then
			v_u_159(v165, v164, v173 and v_u_7(v175 * 2) + 13 or v_u_7(p163 * 2) + 15, v169, v170 - 69, v171, v312 * (0.88 + 0.34 * v175), v308)
		end
		return v313 < v165.used
	end
	local v315 = v172 and "Greed" or "Bite"
	local v316 = v173 and 3 + v175 * 16 or 19 + p163 * 17
	if not v173 and p163 >= 0.5 then
		if v173 then
			v298 = v_u_5((p163 - 0.42) / 0.42, 0, 1)
			v299 = v298 * v298 * (3 - 2 * v298) or 1
		else
			v299 = 1
		end
		v317 = v308 * v299
		v_u_129(v165, v166, v315 .. "B", v316, v169, v170, v171, 0.84 * v312, true, v317)
		v_u_129(v165, v166, v315 .. "F", v316, v169, v170, v171, 0.84 * v312, false, v317)
		if not v173 then
			v_u_129(v165, v166, v172 and "Crimson" or "Ice", 1 + p163 * 16, v169, v170, v171, 0.64 * v312, false, 0.89 * v308)
		end
		return v313 < v165.used
	end
	if v173 then
		v300 = v_u_5((p163 - 0.2) / 0.81, 0, 1)
		v301 = v300 * v300 * (3 - 2 * v300)
		if v301 then
			v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
			v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
			if v173 and v308 then
				v304 = v308
			else
				v305 = v_u_5(p163 / 0.5, 0, 1)
				v304 = 1 - v305 * v305 * (3 - 2 * v305)
			end
			v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
			v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
		else
			v301 = 1 + p163 * 0.38
			v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
			v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
			if v173 and v308 then
				v304 = v308
			else
				v305 = v_u_5(p163 / 0.5, 0, 1)
				v304 = 1 - v305 * v305 * (3 - 2 * v305)
			end
			v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
			v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
		end
	else
		v301 = 1 + p163 * 0.38
		v302 = v167 + 24 * v171 + (v169 - v167 - 24 * v171) * v301
		v303 = v168 - 69 + (v170 - v168) * v301 - v_u_9(v301 * 3.141592653589793) * 33
		if v173 and v308 then
			v304 = v308
		else
			v305 = v_u_5(p163 / 0.5, 0, 1)
			v304 = 1 - v305 * v305 * (3 - 2 * v305)
		end
		v_u_129(v165, v166, "Trail", v_u_7(v311 * 17) % 8 + 1, v302, v303, v171, 0.76 * v312, true, v304)
		v_u_129(v165, v166, "Shark", v301 < 0.35 and 1 or (v301 < 0.85 and 2 or 3), v302, v303, v171, 0.69 * v312, true, v304)
	end
	if v173 then
		v298 = v_u_5((p163 - 0.42) / 0.42, 0, 1)
		v299 = v298 * v298 * (3 - 2 * v298) or 1
	else
		v299 = 1
	end
	local v317 = v308 * v299
	v_u_129(v165, v166, v315 .. "B", v316, v169, v170, v171, 0.84 * v312, true, v317)
	v_u_129(v165, v166, v315 .. "F", v316, v169, v170, v171, 0.84 * v312, false, v317)
	if not v173 then
		v_u_129(v165, v166, v172 and "Crimson" or "Ice", 1 + p163 * 16, v169, v170, v171, 0.64 * v312, false, 0.89 * v308)
	end
	return v313 < v165.used
end
return table.freeze(v13)
-- Path : ReplicatedStorage.ManhwaPixel.WinterTicket
local v1 = {}
local v_u_2 = math.round
local v_u_3 = math.clamp
local v_u_4 = math.abs
local v_u_5 = math.sin
local v_u_6 = Vector2.new
local v_u_7 = UDim2.fromOffset
local v_u_8 = {
	["Express"] = {
		0,
		0,
		160,
		96,
		6,
		12
	},
	["Contact"] = {
		0,
		192,
		128,
		128,
		8,
		16
	},
	["Signal"] = {
		0,
		448,
		128,
		128,
		8,
		8
	},
	["Ward"] = {
		0,
		576,
		128,
		128,
		8,
		8
	},
	["Ticket"] = {
		0,
		704,
		96,
		48,
		10,
		10
	},
	["Stamp"] = {
		0,
		752,
		96,
		96,
		10,
		10
	},
	["Rails"] = {
		0,
		848,
		192,
		64,
		5,
		5
	},
	["Spark"] = {
		0,
		912,
		128,
		112,
		8,
		8
	}
}
local function v_u_13(p9, p10, p11) -- name: part
	-- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_8
	local v12 = Instance.new("ImageLabel")
	v12.Name = p10
	v12.BackgroundTransparency = 1
	v12.BorderSizePixel = 0
	v12.Image = "rbxassetid://90410221197942"
	v12.ResampleMode = Enum.ResamplerMode.Pixelated
	v12.AnchorPoint = v_u_6(0.5, 0.5)
	v12.Size = v_u_7(2, 2)
	v12.ImageRectSize = v_u_6(2, 2)
	v12.Position = v_u_7(8, 8)
	v12.ImageTransparency = 0.99
	v12.ZIndex = p11
	v12.Parent = p9
	return {
		["im"] = v12,
		["strip"] = v_u_8[p10]
	}
end
local function v_u_39(p14, p15, p16, p17, p18, p19, p20, p21, p22) -- name: show
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_7, (copy) v_u_2
	local v23 = p14.im
	local v24 = p14.strip
	local v25 = v_u_3(math.floor(p15), 0, v24[6] - 1)
	local v26 = p21 and -1 or 1
	if v25 ~= p14.cell or v26 ~= p14.sign then
		local v27 = v_u_6
		local v28 = v24[1] + (v25 % v24[5] + (p21 and 1 or 0)) * v24[3]
		local v29 = v24[2]
		local v30 = v25 / v24[5]
		v23.ImageRectOffset = v27(v28, v29 + math.floor(v30) * v24[4])
		v23.ImageRectSize = v_u_6(v24[3] * v26, v24[4])
		p14.cell = v25
		p14.sign = v26
	end
	local v31 = v_u_7
	local v32 = v_u_2(p18)
	local v33 = math.max(1, v32)
	local v34 = v_u_2(p19)
	local v35 = v31(v33, (math.max(1, v34)))
	local v36 = v_u_7(v_u_2(p16), (v_u_2(p17)))
	if v23.Size ~= v35 then
		v23.Size = v35
	end
	if v23.Position ~= v36 then
		v23.Position = v36
	end
	local v37 = p20 or 0
	if v23.Rotation ~= v37 then
		v23.Rotation = v37
	end
	local v38 = v_u_3(p22 or 0, 0, 1)
	if v23.ImageTransparency ~= v38 then
		v23.ImageTransparency = v38
	end
	if not v23.Visible then
		v23.Visible = true
	end
end
local function v_u_44(p40) -- name: warm
	local v41 = true
	for _, v42 in ipairs({ p40.cast, p40.hits }) do
		for _, v43 in pairs(v42) do
			if v43.im.IsLoaded then
				if v43.cell ~= nil then
					continue
				end
				v43.im.Visible = false
			else
				v41 = false
			end
		end
	end
	if v41 then
		p40.primed = true
	end
end
local function v_u_52(p45, p46) -- name: pool
	-- upvalues: (copy) v_u_13
	if not p45.trainLights then
		p45.trainLights = {}
	end
	local v47 = p45.trainLights[p46]
	if v47 then
		return v47
	end
	local v48 = Instance.new("Frame")
	v48.Name = "SignalFX"
	v48.BackgroundTransparency = 1
	v48.Size = UDim2.fromOffset(0, 0)
	v48.ZIndex = 93
	v48.Parent = p45.effects
	local v49 = {
		["base"] = v48,
		["cast"] = {},
		["hits"] = {}
	}
	for _, v50 in ipairs({
		"Rails",
		"Signal",
		"Ticket",
		"Express",
		"Spark"
	}) do
		v49.cast[v50] = v_u_13(v48, v50, 92 + (v50 == "Rails" and 0 or 2))
	end
	v49.cast.Gate = v_u_13(v48, "Signal", 92)
	v49.cast.Trail = v_u_13(v48, "Spark", 93)
	for v51 = 1, 2 do
		v49.cast[v51] = v_u_13(v48, "Ticket", 93)
		v49.hits[v51] = v_u_13(v48, "Contact", 95)
		v49.hits[v51 + 2] = v_u_13(v48, "Ward", 96)
	end
	v49.hits[5] = v_u_13(v48, "Spark", 95)
	v49.hits[6] = v_u_13(v48, "Stamp", 96)
	p45.trainLights[p46] = v49
	return v49
end
function v1.prepare(p53, p54) -- name: prepare
	-- upvalues: (copy) v_u_52
	if p53.c.p.settings.fx then
		v_u_52(p53, p54.id)
	end
	if p53.c.p.settings.sfx ~= false then
		p53.c.audio:WarmSignal()
	end
end
local function v_u_59(p55, p56, p57) -- name: cue
	local v58 = p55.c.audio
	if not v58.muted and (not v58.paused and p55.c.p.settings.sfx ~= false) then
		v58:WarmSignal()
		if not v58:Play(p56, true) and p57 then
			v58:Play(p57, true)
		end
	end
end
local function v_u_70(p60, p61, p62, p63) -- name: socket
	local v64, v65 = p60:Point(p61, true)
	local v66 = p60.views[p61]
	local v67 = p60.unitMap[p61]
	local v68 = v67 and v67.side == 2 and -1 or 1
	local v69 = v66 and (v66.sprite and v66.sprite.factor) or 0.544
	return v64 + (p63 and 94 or (p62 and 108 or 99)) * v69 * v68, v65 - (p63 and (p62 and 181 or 179) or 148) * v69
end
function v1.cast(p71, p72, p73, p74) -- name: cast
	-- upvalues: (copy) v_u_59, (copy) v_u_52
	local v75 = p74.kind == "special"
	if v75 then
		local v76 = p74.name or "ALL ABOARD"
		local v77 = p71.c.rift and p71.c.rift.c.gui or p71.c.gui
		if v77 and v77:GetAttribute("ThaiText") then
			v76 = require(script.Parent.GameData).EffectDescriptions[v76] or v76
		end
		p71:AbilityName(p72, v76)
	end
	v_u_59(p71, v75 and (p72.awake and "signal_aurora" or "signal_train") or "signal_punch", v75 and "special" or "swing")
	if p71.c.p.settings.fx then
		local v78 = v_u_52(p71, p72.id)
		v78.from = nil
		for _, v79 in pairs(v78.cast) do
			if not v79.im.Visible or v79.cell == nil and not v79.im.IsLoaded then
				continue
			end
			v79.im.Visible = false
		end
		v78.from = p74.time
		v78.target = p73.id
		v78.ult = v75
		v78.awake = p72.awake
		v78.ax = nil
		v78.ay = nil
		if v75 then
			p71:FocusStage(p74.time, 0.55)
		end
	end
end
function v1.contact(p80, p81, p82) -- name: contact
	-- upvalues: (copy) v_u_52, (copy) v_u_59
	local v83 = p82.sourceKind == "express"
	local v84 = p82.sourceKind == "ticket"
	local v85
	if p82.kind == "shield" then
		v85 = p81.awake
	else
		v85 = false
	end
	local v86 = p82.kind == "hit" and not p82.special
	if v86 then
		v86 = not p82.sourceKind
	end
	if not (v83 or (v84 or (v86 or v85))) then
		return false
	end
	if not v85 and (p82.n or 0) + (p82.absorbed or 0) <= 0 then
		return false
	end
	local v87 = p80.trainLights
	if v87 then
		v87 = p80.trainLights[p81.id]
	end
	local v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107
	if not v85 then
		if not v87 and p80.c.p.settings.fx then
			v87 = v_u_52(p80, p81.id)
		end
		v109 = p80.c.audio
		if v85 then
			v88 = "signal_guard"
		elseif v83 then
			v88 = p81.awake and "signal_arrival" or "signal_brake"
		else
			v88 = v84 and "signal_stamp" or "signal_tick"
		end
		if not v87 or v87[v88] ~= p82.time then
			if not v109.last[v88] or os.clock() - v109.last[v88] > 0.04 then
				v_u_59(p80, v88, v85 and "shield" or (v83 and "explosion" or "hit"))
			end
			if v87 then
				v87[v88] = p82.time
			end
		end
		if not (p80.c.p.settings.fx and v87) then
			return true
		end
		if v85 then
			v89 = v87.guardAt == p82.time and 4 or 3
			v87.guardAt = p82.time
			v90 = v87.hits[v89]
			v90.at = p82.time
			v90.id = p82.t
			v90.dur = 0.63
			v90.span = 151
			v91, v92 = p80:Point(p82.t)
			v90.x = v91
			v90.y = v92
		elseif v83 then
			v93 = v87.strikeAt == p82.time
			v87.strikeAt = p82.time
			v94 = v87.hits[v93 and 2 or 1]
			v95 = (v93 and 165 or 204) * (p81.awake and 1.13 or 1)
			v94.at = p82.time
			v94.id = p82.t
			v94.dur = 0.46
			v94.span = v95
			v96, v97 = p80:Point(p82.t)
			v94.x = v96
			v94.y = v97
			if not v93 then
				v98, v99 = p80:Point(p82.t)
				p80:Burst(v98, v99, Color3.fromHex("FFE992"), p80.reducedLayers and 4 or 10, 205)
				if p80.c.p.settings.shake then
					p80.shakeAt = p80.clock
					p80.shakePower = 2.4
				end
			end
		elseif v84 then
			v100 = v87.hits[6]
			v101 = p81.awake and 136 or 113
			v100.at = p82.time
			v100.id = p82.t
			v100.dur = 0.39
			v100.span = v101
			v102, v103 = p80:Point(p82.t)
			v100.x = v102
			v100.y = v103
		else
			v104 = v87.hits[5]
			v105 = p81.awake and 117 or 99
			v104.at = p82.time
			v104.id = p82.t
			v104.dur = 0.215
			v104.span = v105
			v106, v107 = p80:Point(p82.t)
			v104.x = v106
			v104.y = v107
		end
		return true
	end
	if not (v87 and (v87.ult and v87.from)) then
		return false
	end
	local v108 = p82.time - v87.from - 0.55
	if math.abs(v108) > 0.12 then
		return false
	end
	if not v87 and p80.c.p.settings.fx then
		v87 = v_u_52(p80, p81.id)
	end
	local v109 = p80.c.audio
	if v85 then
		v88 = "signal_guard"
	elseif v83 then
		v88 = p81.awake and "signal_arrival" or "signal_brake"
	else
		v88 = v84 and "signal_stamp" or "signal_tick"
	end
	if not v87 or v87[v88] ~= p82.time then
		if not v109.last[v88] or os.clock() - v109.last[v88] > 0.04 then
			v_u_59(p80, v88, v85 and "shield" or (v83 and "explosion" or "hit"))
		end
		if v87 then
			v87[v88] = p82.time
		end
	end
	if not (p80.c.p.settings.fx and v87) then
		return true
	end
	if v85 then
		v89 = v87.guardAt == p82.time and 4 or 3
		v87.guardAt = p82.time
		v90 = v87.hits[v89]
		v90.at = p82.time
		v90.id = p82.t
		v90.dur = 0.63
		v90.span = 151
		v91, v92 = p80:Point(p82.t)
		v90.x = v91
		v90.y = v92
	elseif v83 then
		v93 = v87.strikeAt == p82.time
		v87.strikeAt = p82.time
		v94 = v87.hits[v93 and 2 or 1]
		v95 = (v93 and 165 or 204) * (p81.awake and 1.13 or 1)
		v94.at = p82.time
		v94.id = p82.t
		v94.dur = 0.46
		v94.span = v95
		v96, v97 = p80:Point(p82.t)
		v94.x = v96
		v94.y = v97
		if not v93 then
			v98, v99 = p80:Point(p82.t)
			p80:Burst(v98, v99, Color3.fromHex("FFE992"), p80.reducedLayers and 4 or 10, 205)
			if p80.c.p.settings.shake then
				p80.shakeAt = p80.clock
				p80.shakePower = 2.4
			end
		end
	elseif v84 then
		v100 = v87.hits[6]
		v101 = p81.awake and 136 or 113
		v100.at = p82.time
		v100.id = p82.t
		v100.dur = 0.39
		v100.span = v101
		v102, v103 = p80:Point(p82.t)
		v100.x = v102
		v100.y = v103
	else
		v104 = v87.hits[5]
		v105 = p81.awake and 117 or 99
		v104.at = p82.time
		v104.id = p82.t
		v104.dur = 0.215
		v104.span = v105
		v106, v107 = p80:Point(p82.t)
		v104.x = v106
		v104.y = v107
	end
	return true
end
local function v_u_208(p110, p111, p112) -- name: project
	-- upvalues: (copy) v_u_70, (copy) v_u_4, (copy) v_u_3, (copy) v_u_39, (copy) v_u_5, (copy) v_u_2
	local v113 = p110.clock - p112.from
	local v114 = p112.ult
	local v115 = v114 and 0.17 or 0.12
	local v116 = v114 and 0.55 or 0.31
	if v113 < 0 then
		return
	elseif (v114 and 0.83 or 0.35) < v113 or not p110.unitMap[p111] then
		p112.from = nil
		for _, v117 in pairs(p112.cast) do
			if not v117.im.Visible or v117.cell == nil and not v117.im.IsLoaded then
				continue
			end
			v117.im.Visible = false
		end
		return
	else
		local v118 = p112.cast
		local v119, v120 = v_u_70(p110, p111, p112.awake, v114)
		if v115 <= v113 then
			if not p112.ax then
				p112.ax = v119
				p112.ay = v120
			end
			v119 = p112.ax
			v120 = p112.ay
		end
		local v121, v122 = p110:Point(p112.target)
		local v123 = v121 - v119
		local v124 = v122 - v120
		local v125 = v123 < 0 and -1 or 1
		local v126 = v123 * v123 + v124 * v124
		local v127 = math.sqrt(v126)
		local v128 = v124 * v125
		local v129 = v_u_4(v123)
		local v130 = math.max(v129, 1)
		local v131 = math.atan2(v128, v130)
		local v132 = math.deg(v131)
		local v133 = v_u_3((v113 - v115) / (v116 - v115), 0, 1)
		local v134 = p112.awake
		if v114 then
			if v134 and not p110.reducedLayers then
				if v113 < 0.66 then
					local v135 = v_u_3(v113 / 0.24, 0, 1)
					local v136 = v_u_39
					local v137 = v118.Gate
					local v138 = v135 * 7
					local v139 = v119 + v125 * 35
					local v140 = v135 * 24 + 71
					local v141 = v135 * 103 + 80
					local v142 = (v113 - 0.5) * 6
					v136(v137, v138, v139, v120, v140, v141, 0, false, (math.max(0.05, v142)))
				else
					local v143 = v118.Gate
					if v143.im.Visible and (v143.cell ~= nil or v143.im.IsLoaded) then
						v143.im.Visible = false
					end
				end
				if v113 > 0.22 and v113 < 0.69 then
					local v144 = v_u_3((v113 - 0.22) / 0.3, 0, 1)
					local v145 = v_u_39
					local v146 = v118.Trail
					local v147 = v144 * 4
					local v148 = math.floor(v147)
					local v149 = v119 + v125 * 5
					local v150 = v144 * 31 + 100
					local v151 = v144 * 31 + 101
					local v152 = v144 * 15 * v125
					local v153 = v113 - 0.53
					v145(v146, v148, v149, v120, v150, v151, v152, false, math.max(0, v153) * 6 + 0.03)
				else
					local v154 = v118.Trail
					if v154.im.Visible and (v154.cell ~= nil or v154.im.IsLoaded) then
						v154.im.Visible = false
					end
				end
			end
			local v155 = v113 / 0.28
			if v155 < 1 then
				local v156 = v155 * 1.7
				local v157 = (v134 and 159 or 129) * (math.min(v156, 1) * 0.46 + 0.54)
				v_u_39(v118.Signal, v155 * 9, v119, v120, v157, v157, v_u_2(v155 * 40) * v125, false, (v155 - 0.61) * 2.55)
			else
				local v158 = v118.Signal
				if v158.im.Visible and (v158.cell ~= nil or v158.im.IsLoaded) then
					v158.im.Visible = false
				end
			end
			local v159 = v_u_3((v113 - v116) / 0.27, 0, 1)
			local v160 = v_u_3((v113 - 0.08) / 0.32, 0, 1)
			local v161 = v160 - v159
			if v161 > 0 then
				local v162 = (v159 + v160) * 0.5
				local v163 = (v134 and 42 or 34) * v_u_3((v113 - 0.08) / 0.15, 0, 1)
				local v164 = v_u_39
				local v165 = v118.Rails
				local v166 = v113 * 32
				v164(v165, math.floor(v166) % 5, v119 + v123 * v162, v120 + v124 * v162 + v163, v127 * v161, v134 and 67 or 54, v132, v125 < 0, v159 * 0.66)
			else
				local v167 = v118.Rails
				if v167.im.Visible and (v167.cell ~= nil or v167.im.IsLoaded) then
					v167.im.Visible = false
				end
			end
			if v115 < v113 and v113 < v116 + 0.1 then
				local v168 = v133 * (v133 * 0.57 + 0.43)
				local v169 = v127 * 0.54
				local v170 = math.max(145, v169)
				local v171 = math.min(v134 and 254 or 218, v170)
				local v172 = v168 * 4
				local v173 = v171 * (math.min(1, v172) * 0.55 + 0.45)
				local v174 = v173 * 0.31
				local v175 = v168 * 4
				local v176 = v174 * math.min(1, v175)
				local v177 = v119 + v123 * v168 - v125 * v176
				local v178 = v120 + v124 * v168 - v_u_5((math.rad(v132))) * v176 - v_u_5(3.141592653589793 * v168) * 4
				local v179 = v_u_39
				local v180 = v118.Express
				local v181 = (v113 - v115) * 31
				v179(v180, math.floor(v181) % 12, v177, v178, v173, v173 * 0.6, v_u_3(v132, -18, 18), v125 < 0, v159 * 3)
			else
				local v182 = v118.Express
				if v182.im.Visible and (v182.cell ~= nil or v182.im.IsLoaded) then
					v182.im.Visible = false
				end
			end
			local v183 = (v113 - 0.13) / 0.16
			if v183 > 0 and v183 < 1 then
				v_u_39(v118.Spark, v183 * 8, v119, v120, 137, 120)
			else
				local v184 = v118.Spark
				if v184.im.Visible and (v184.cell ~= nil or v184.im.IsLoaded) then
					v184.im.Visible = false
				end
			end
		else
			if v134 and not p110.reducedLayers then
				local v185 = v_u_3(v113 / 0.16, 0, 1)
				if v113 > 0.075 and v113 < 0.3 then
					local v186 = v185 * 32 + 68
					local v187 = v_u_39
					local v188 = v118.Gate
					local v189 = v185 * 6
					local v190 = v186 * 0.56
					local v191 = (v113 - 0.17) * 7
					v187(v188, v189, v119, v120, v190, v186, 0, false, math.max(0, v191) + 0.11)
				else
					local v192 = v118.Gate
					if v192.im.Visible and (v192.cell ~= nil or v192.im.IsLoaded) then
						v192.im.Visible = false
					end
				end
			end
			if v113 >= v115 then
				local v193 = (v113 - v115) / 0.16
				if v193 < 1 then
					v_u_39(v118.Spark, 8 * v193, v119, v120, 82, 72)
				else
					local v194 = v118.Spark
					if v194.im.Visible and (v194.cell ~= nil or v194.im.IsLoaded) then
						v194.im.Visible = false
					end
				end
				for v195 = 0, 2 do
					local v196 = v195 == 0 and v118.Ticket or v118[v195]
					local v197 = v133 - v195 * 0.115
					if v197 <= 0 or (v133 >= 1 or v195 > 0 and (p110.reducedLayers or not v134 and v195 == 2)) then
						if not v196.im.Visible or v196.cell == nil and not v196.im.IsLoaded then
							continue
						end
						v196.im.Visible = false
					else
						local v198 = v127 * 0.085
						local v199 = math.min(39, v198)
						local v200 = (v134 and 100 or 86) - v195 * 15
						local v201 = v199 * 3.141592653589793
						local v202 = v197 * 3.141592653589793
						local v203 = (v124 - v201 * math.cos(v202)) * v125
						local v204 = v_u_4(v123)
						local v205 = math.max(v204, 1)
						local v206 = math.atan2(v203, v205)
						local v207 = math.deg(v206)
						v_u_39(v196, v197 * 10, v119 + v123 * v197, v120 + v124 * v197 - v199 * v_u_5(v197 * 3.141592653589793), v200, v200 * 0.5, v207, v125 < 0, v195 * 0.31)
					end
				end
			end
		end
	end
end
function v1.draw(p209) -- name: draw
	-- upvalues: (copy) v_u_44, (copy) v_u_208, (copy) v_u_39
	local v210 = p209.c.p.settings.fx
	for v211, v212 in pairs(p209.trainLights) do
		if not v212.primed then
			v_u_44(v212)
		end
		if v212.from then
			if v210 then
				v_u_208(p209, v211, v212)
			else
				v212.from = nil
				for _, v213 in pairs(v212.cast) do
					if not v213.im.Visible or v213.cell == nil and not v213.im.IsLoaded then
						continue
					end
					v213.im.Visible = false
				end
			end
		end
		for v214, v215 in ipairs(v212.hits) do
			if not v215.at then
				continue
			end
			local v216 = (p209.clock - v215.at) / v215.dur
			if v210 and v216 < 1 then
				if v216 < 0 then
					continue
				end
				local v217 = v215.x
				local v218 = v215.y
				if (v214 == 3 or v214 == 4) and p209.unitMap[v215.id] then
					v217, v218 = p209:Point(v215.id)
				end
				v_u_39(v215, v215.strip[6] * v216, v217, v218, v215.span, v215.span * (v214 == 5 and 0.875 or 1), 0, false, (v216 - 0.82) * 5)
			else
				v215.at = nil
				if not v215.im.Visible or v215.cell == nil and not v215.im.IsLoaded then
					continue
				end
				v215.im.Visible = false
			end
		end
	end
end
function v1.reset(p219) -- name: reset
	for _, v220 in pairs(p219.trainLights) do
		v220.from = nil
		for _, v221 in pairs(v220.cast) do
			if not v221.im.Visible or v221.cell == nil and not v221.im.IsLoaded then
				continue
			end
			v221.im.Visible = false
		end
		for _, v222 in ipairs(v220.hits) do
			v222.at = nil
			if not v222.im.Visible or v222.cell == nil and not v222.im.IsLoaded then
				continue
			end
			v222.im.Visible = false
		end
	end
end
function v1.clear(p223) -- name: clear
	for _, v224 in pairs(p223.trainLights) do
		v224.base:Destroy()
	end
	p223.trainLights = nil
end
return v1
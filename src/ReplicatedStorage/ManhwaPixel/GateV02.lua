-- Path : ReplicatedStorage.ManhwaPixel.GateV02
local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = require(script.Parent.GateV02Frames)
local v_u_3 = require(script.Parent.GateV02Audio)
local v_u_4 = {
	"rbxassetid://137505521861561",
	"rbxassetid://118534527129527",
	"rbxassetid://111424019593403",
	"rbxassetid://82389854675028",
	"rbxassetid://86819653112714",
	"rbxassetid://122558535154428",
	"rbxassetid://100724927856125"
}
local v_u_5 = math.clamp
local v_u_6 = {
	["fire"] = 1,
	["water"] = 2,
	["nature"] = 3,
	["light"] = 4,
	["dark"] = 5
}
local v_u_7 = {
	{
		{ 0.11, 0.52 },
		{ 0.1, 0.26 },
		{ 0.083, 0.66 },
		{ 0.04, 0.64 }
	},
	{
		{ 0.08, 0.55 },
		{ 0.31, 0.07 },
		{ 0.054, 0.73 },
		{ 0.09, 0.42 }
	},
	{
		{ 0.14, 0.59 },
		{ 0.06, 0.42 },
		{ 0.084, 0.75 },
		{ 0.15, 0.53 }
	},
	{
		{ 0.16, 0.72 },
		{ 0.25, 0.06 },
		{ 0.1, 0.58 },
		{ 0.19, 0.73 }
	},
	{
		{ 0.12, 0.62 },
		{ 0.12, 0.54 },
		{ 0.11, 0.8 },
		{ 0.12, 0.57 }
	},
	{},
	{
		{ 0.08, 0.42 },
		{ 0.07, 0.31 },
		{ 0.06, 0.32 },
		{ 0.11, 0.38 }
	}
}
function v_u_1.new(p8, p9, p10, p11, p12) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
	local v13 = v_u_1
	local v14 = setmetatable({
		["c"] = nil,
		["row"] = nil,
		["id"] = nil,
		["field"] = nil,
		["z"] = nil,
		["images"] = nil,
		["pool"] = nil,
		["actors"] = nil,
		["sounds"] = nil,
		["pins"] = nil,
		["stats"] = nil,
		["count"] = 0,
		["speed"] = 1,
		["c"] = p8,
		["row"] = p10,
		["id"] = p12,
		["field"] = p9,
		["z"] = p11,
		["images"] = {},
		["pool"] = {},
		["actors"] = {},
		["sounds"] = {},
		["pins"] = {},
		["stats"] = {}
	}, v13)
	local v_u_15 = {}
	for _, v16 in pairs(v_u_2[p10]) do
		for _, v17 in ipairs(v16) do
			local v18 = v17[1]
			if v14.pool[v18] then
				continue
			end
			v14.pool[v18] = {
				["used"] = 0
			}
			local v19 = Instance.new("ImageLabel")
			v19.Name = "GateV02"
			v19.BackgroundTransparency = 1
			v19.Visible = false
			v19.ZIndex = p11
			v19.ResampleMode = Enum.ResamplerMode.Pixelated
			v19.ScaleType = Enum.ScaleType.Stretch
			v19.Parent = p9
			v19.Image = v_u_4[v18]
			v19.Size = UDim2.fromOffset(2, 2)
			v19.Visible = true
			v19.ImageTransparency = 0.995
			v19.Name = "GatePin"
			local v20 = v14.pins
			table.insert(v20, v19)
			table.insert(v_u_15, v19)
		end
	end
	local v21 = p8.audio
	if v21 and v21.master then
		for v22, v23 in ipairs({
			"GateDrawV02",
			"GateImpactV02",
			"GateWarningV02",
			"GateFieldV02"
		}) do
			local v24 = Instance.new("AudioPlayer")
			v24.Name = v23
			v24.Asset = "rbxassetid://97766629060767"
			v24.Volume = 0
			v24.Parent = v21.root
			local v25 = Instance.new("Wire")
			v25.SourceInstance = v24
			v25.TargetInstance = v21.master
			v25.Parent = v24
			v14.sounds[v22] = v24
			table.insert(v_u_15, v24)
		end
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_15
		local function v26()
			-- upvalues: (ref) v_u_15
			game:GetService("ContentProvider"):PreloadAsync(v_u_15)
		end
		pcall(v26)
	end)
	return v14
end
function v_u_1.battle(p27, p28, p29) -- name: battle
	-- upvalues: (copy) v_u_1, (copy) v_u_6
	if not p27.rift and (p29.mode == "element" or p29.mode == "world") then
		for _, v30 in ipairs(p29.units) do
			if v30.side ~= 2 or (not v30.boss or v30.art ~= "Enemies") then
				continue
			end
			if p29.mode == "world" and v30.modeUltimate == 55 then
				return require(script.Parent.VorakhFX).new(p27, p28, v30.id, v_u_1)
			end
			local v31 = p29.mode == "world" and 7 or v_u_6[p29.element or v30.element]
			if not v31 then
				continue
			end
			return v_u_1.new(p27, p28, v31, 156, v30.id)
		end
	end
end
function v_u_1.ready(p32) -- name: ready
	local v33 = p32.sounds[1] and p32.sounds[1].IsReady
	if v33 then
		v33 = p32.sounds[2].IsReady
	end
	return v33
end
function v_u_1.stop(p34, p35) -- name: stop
	local v36 = p34.sounds[p35]
	if v36 then
		v36:Stop()
		v36:SetAttribute("Resume", nil)
	end
end
function v_u_1.close(p37) -- name: close
	if p37.silhouettes then
		for _, v38 in pairs(p37.silhouettes) do
			v38:Destroy()
		end
	end
	for v39, v40 in ipairs(p37.sounds) do
		p37:stop(v39)
		v40:Destroy()
	end
	for _, v41 in pairs(p37.pool) do
		for _, v42 in ipairs(v41) do
			v42:Destroy()
		end
	end
	for _, v43 in ipairs(p37.pins) do
		v43:Destroy()
	end
	local v44 = p37.sounds
	table.clear(v44)
	local v45 = p37.actors
	table.clear(v45)
end
function v_u_1.loaded(p46) -- name: loaded
	for _, v47 in ipairs(p46.pins) do
		if v47.IsLoaded then
			continue
		end
		return false
	end
	return true
end
function v_u_1.volume(p48) -- name: volume
	local v49 = p48.c.audio
	local v50 = p48.c.p.settings
	if not v49 or (v49.muted or v50.sfx == false) then
		return 0
	end
	local v51 = (v50.sfxVolume or v49.volume or 8) * 0.1
	return math.clamp(v51, 0, 1)
end
function v_u_1.sound(p52, p53, p54, p55) -- name: sound
	-- upvalues: (copy) v_u_3
	local v56 = p52.sounds[p53]
	local v57 = v_u_3[p52.row][p54]
	if not v56 or (not v56.IsReady or (not v57 or p52:volume() == 0)) then
		return
	end
	p52:stop(p53)
	local v58 = v57[2]
	local v59 = ({
		0.55,
		0.8,
		0.52,
		0.48
	})[p53] * (v57[3] or 1)
	v56.PlaybackRegion = NumberRange.new(v57[1], v57[1] + v58)
	local v60 = v57[1]
	local v61 = v58 - (p55 or v58)
	local v62 = v58 - 0.015
	v56.TimePosition = v60 + math.clamp(v61, 0, v62)
	local v63, v64
	if p53 == 2 then
		local v65 = p52.speed - 1
		v63 = math.min(2, v65) * 0.08 + 1
		if v63 then
			v56.PlaybackSpeed = v63
			v56:SetAttribute("Gain", v59)
			v56.Volume = p52:volume() * v59
			v56:Play()
		else
			v64 = p52.speed
			v63 = math.clamp(v64, 1, 3)
			v56.PlaybackSpeed = v63
			v56:SetAttribute("Gain", v59)
			v56.Volume = p52:volume() * v59
			v56:Play()
		end
	else
		v64 = p52.speed
		v63 = math.clamp(v64, 1, 3)
		v56.PlaybackSpeed = v63
		v56:SetAttribute("Gain", v59)
		v56.Volume = p52:volume() * v59
		v56:Play()
		return
	end
end
function v_u_1.sync(p66, p67, p68) -- name: sync
	p66.speed = math.max(1, p67 or 1)
	local v69 = p66:volume()
	for v70, v71 in ipairs(p66.sounds) do
		local v72 = v71:GetAttribute("Resume")
		if v69 <= 0 then
			if not (v71.IsPlaying or v72) then
				continue
			end
			p66:stop(v70)
		else
			if p68 or p66.c.audio.paused then
				if v71.IsPlaying then
					v71:SetAttribute("Resume", v71.TimePosition)
					v71:Stop()
				end
			elseif v72 then
				v71.TimePosition = v72
				v71:SetAttribute("Resume", nil)
				v71:Play()
			end
			if not v71.IsPlaying then
				continue
			end
			v71.Volume = v69 * (v71:GetAttribute("Gain") or 0)
			if v70 == 2 then
				continue
			end
			local v73 = p66.speed
			v71.PlaybackSpeed = math.min(v73, 3)
		end
	end
end
function v_u_1.draw(p74, p75, p76, p77, p78, p79, p80, p81, p82) -- name: draw
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5
	local v83 = v_u_2[p74.row][p75]
	if not (v83 and p77) then
		return
	end
	local v84 = v83[1]
	for v85 = 2, #v83 do
		if p76 < v83[v85][10] then
			break
		end
		v84 = v83[v85]
	end
	if v84 then
		local v86 = p74.pool[v84[1]]
		v86.used = v86.used + 1
		local v87 = v86[v86.used]
		if not v87 then
			local v88 = p74.field
			local v89 = p74.z
			v87 = Instance.new("ImageLabel")
			v87.Name = "GateV02"
			v87.BackgroundTransparency = 1
			v87.Visible = false
			v87.ZIndex = v89
			v87.ResampleMode = Enum.ResamplerMode.Pixelated
			v87.ScaleType = Enum.ScaleType.Stretch
			v87.Parent = v88
			v87.Image = v_u_4[v84[1]]
			v86[v86.used] = v87
		end
		p74.count = p74.count + 1
		v87.ZIndex = p74.z + ((p75 == 5 or p75 == 13) and 0 or ((p75 == 1 or (p75 == 6 or p75 == 12)) and 1 or 2))
		v87.ImageRectOffset = Vector2.new(v84[2], v84[3])
		v87.ImageRectSize = Vector2.new(v84[4], v84[5])
		local v90 = v84[8] * p79
		local v91 = math.round(v90)
		local v92 = math.max(1, v91)
		local v93 = v84[9] * p80
		local v94 = math.round(v93)
		local v95 = math.max(1, v94)
		local v96 = (v84[6] + v84[8] * 0.5) * p79
		local v97 = (v84[7] + v84[9] * 0.5) * p80
		local v98
		if p82 then
			local v99 = math.cos(p82)
			local v100 = math.sin(p82)
			v98 = v96 * v99 - v97 * v100
			v97 = v96 * v100 + v97 * v99
		else
			v98 = v96
		end
		v87.Rotation = p82 and math.deg(p82) or 0
		local v101 = UDim2.fromOffset
		local v102 = p77 + v98 - v92 * 0.5
		local v103 = math.round(v102)
		local v104 = p78 + v97 - v95 * 0.5
		v87.Position = v101(v103, (math.round(v104)))
		v87.Size = UDim2.fromOffset(v92, v95)
		v87.ImageTransparency = v_u_5(p81 or 0, 0, 1)
		v87.Visible = true
	end
end
function v_u_1.launch(p105, p106, p107, p108, p109) -- name: launch
	-- upvalues: (copy) v_u_5
	local v110 = p107 - p105.ox
	local v111 = p108 - p105.oy
	local v112 = v110 * v110 + v111 * v111
	local v113 = math.sqrt(v112)
	if v113 >= 35 then
		local v114 = v_u_5(p106, 0, 1)
		local v115 = p105.ox
		local v116 = p105.oy
		local v117 = v113 / 200
		local v118 = -v111
		local v119 = -v110
		p105:draw(12, v114, v115, v116, v117, p109, 0, (math.atan2(v118, v119)))
	end
end
function v_u_1.cancel(p120) -- name: cancel
	p120.wind = nil
	p120.charge = nil
	p120.seal = nil
	p120.cast = nil
	p120:stop(1)
	p120:stop(3)
	p120:stop(4)
end
local v_u_121 = {
	"",
	"hit",
	"special",
	"ult"
}
local v_u_122 = {
	"",
	"hit",
	"rear",
	"split",
	"",
	"",
	"sweep",
	"rend",
	"tide",
	"bastion",
	"ember"
}
function v_u_1.impact(p123, p124, p125, p126, p127, p128) -- name: impact
	-- upvalues: (copy) v_u_122, (copy) v_u_121
	local v129 = p123.row
	local v130 = tostring(p124)
	local v131
	if p123.lastHit == p127 then
		v131 = p123.lastKind == p124
	else
		v131 = false
	end
	if not v131 then
		p123.lastHit = p127
		p123.lastKind = p124
		p123.stats[v130] = (p123.stats[v130] or 0) + 1
		local v132 = v129 == 6 and v_u_122[p124] or v_u_121[p124]
		if v129 == 7 then
			v132 = p124 == 4 and "special2" or (p124 == 2 and (p123.phase or 1) >= 2 and "hit2" or v132)
		end
		if v129 == 6 and p124 >= 9 then
			p123:stop(4)
			p123.seal = nil
		elseif v129 == 6 and (p124 == 3 or p124 == 4) or v129 < 6 and p124 == 4 then
			p123:stop(3)
			p123.charge = nil
		else
			p123:stop(1)
			p123.wind = nil
		end
		p123:sound(2, v132)
	end
	if v131 and (v129 ~= 6 or p124 ~= 4) then
		for _, v133 in ipairs(p123.actors) do
			if v133.k ~= p124 or v133.at ~= p127 then
				continue
			end
			local v134 = v133.lo
			v133.lo = math.min(v134, p125)
			local v135 = v133.hi
			v133.hi = math.max(v135, p125)
			local v136 = v133.top
			v133.top = math.min(v136, p126)
			local v137 = v133.bottom
			v133.bottom = math.max(v137, p126)
			return
		end
	end
	if #p123.actors >= 10 then
		table.remove(p123.actors, 1)
	end
	local v138 = p123.actors
	table.insert(v138, {
		["k"] = p124,
		["at"] = p127,
		["lo"] = p125,
		["hi"] = p125,
		["top"] = p126,
		["bottom"] = p126,
		["start"] = p128
	})
end
function v_u_1.readable(p139, p140) -- name: readable
	if p139.silhouettes then
		for _, v141 in pairs(p139.silhouettes) do
			v141.Visible = false
		end
	end
	if p140 >= 0.01 and p139.view then
		p139.silhouettes = p139.silhouettes or {}
		for v142, v143 in pairs(p139.view.unitMap) do
			local v144 = p139.view.views[v142]
			if v143.side ~= 1 or (v143.summoned or (v143.hp <= 0 or (not v144 or (not v144.frame.Visible or (not v144.image.Visible or (v144.image.ImageTransparency >= 0.98 or (v144.image.Parent ~= v144.frame or not v144.image.IsLoaded))))))) then
				continue
			end
			local v145 = v144.image
			local v146 = v143.slot or v142
			local v147 = p139.silhouettes[v146]
			if not v147 then
				v147 = Instance.new("Frame")
				v147.Name = "GateReadThrough"
				v147.BackgroundTransparency = 1
				v147.Parent = p139.field
				local v148 = Instance.new("ImageLabel")
				v148.Name = "GateV02"
				v148.BackgroundTransparency = 1
				v148.Visible = false
				v148.ZIndex = 1
				v148.ResampleMode = Enum.ResamplerMode.Pixelated
				v148.ScaleType = Enum.ScaleType.Stretch
				v148.Parent = v147
				p139.silhouettes[v146] = v147
			end
			local v149 = v147.GateV02
			v147.Visible = true
			v147.Position = v144.frame.Position
			v147.Size = v144.frame.Size
			v147.AnchorPoint = v144.frame.AnchorPoint
			v147.Rotation = v144.frame.Rotation
			local v150 = p139.z + 3
			local v151 = v144.frame.ZIndex
			v147.ZIndex = v150 + math.clamp(v151, 1, 16)
			v149.Image = v145.Image
			v149.ImageRectSize = v145.ImageRectSize
			v149.ImageRectOffset = v145.ImageRectOffset
			v149.AnchorPoint = v145.AnchorPoint
			v149.Size = v145.Size
			v149.Position = v145.Position
			v149.Rotation = v145.Rotation
			v149.ImageColor3 = v145.ImageColor3
			v149.ScaleType = v145.ScaleType
			v149.ResampleMode = v145.ResampleMode
			v149.ImageTransparency = 1 - p140 * (1 - v145.ImageTransparency)
			v149.Visible = true
		end
	end
end
function v_u_1.paint(p152, p153, p154, p155) -- name: paint
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	p152.count = 0
	local v156 = 0
	for _, v157 in pairs(p152.pool) do
		v157.used = 0
	end
	if p155 and p152.cx then
		if p152.row == 6 then
			p152:seer(p153)
		else
			p152:guardian(p153)
		end
	end
	for v158 = #p152.actors, 1, -1 do
		local v159 = p152.actors[v158]
		local v160 = v_u_2[p152.row][v159.k]
		local v161 = p154 - v159.start
		local v162 = math.max(0, v161)
		local v163 = v160[#v160][10] + 0.055
		if v163 <= v162 then
			table.remove(p152.actors, v158)
		else
			if not p155 then
				continue
			end
			local v164
			if v159.k >= 3 then
				v164 = p152.row ~= 6 and true or v159.k >= 7
			else
				v164 = false
			end
			local v165 = p152.row == 6 and 1.25 or (p152.row == 7 and 1.95 or 1.68)
			local v166
			if v164 then
				local v167 = p152.row == 6 and 65 or 116
				v166 = v_u_5((v159.hi - v159.lo + v167) / (v159.k == 8 and 99 or 174), v165 * 0.81, p152.row == 6 and 3.1 or 4.1)
				v165 = v_u_5((v159.bottom - v159.top + v167) / 90, v165 * 0.92, v165 * 1.25)
			else
				v166 = v165
			end
			if v164 and p152.row ~= 6 then
				local v168 = 0.47 * v_u_5((v162 - 0.085) * 9, 0, 1) * v_u_5((v163 - v162) * 5, 0, 1)
				v156 = math.max(v156, v168)
			end
			p152:draw(v159.k, v162, (v159.lo + v159.hi) * 0.5, (v159.top + v159.bottom) * 0.5, v166, v165, 0.04 + 0.94 * v_u_5((v162 - v163 + 0.11) / 0.11, 0, 1))
		end
	end
	if p152.row ~= 6 then
		p152:readable(v156)
	end
	for _, v169 in pairs(p152.pool) do
		for v170 = v169.used + 1, #v169 do
			v169[v170].Visible = false
		end
	end
end
function v_u_1.event(p171, p172, p173, p174, p175, p176, p177) -- name: event
	if p174 and p174.id == p171.id then
		local v178 = p173.time
		if p173.kind == "attack" or p173.kind == "special" then
			local v179 = p173.kind == "special"
			local v180
			if p171.row == 7 then
				v180 = (v179 and 3 or 2) <= (p171.phase or 1)
			else
				v180 = false
			end
			local v181
			if v179 then
				v181 = v180 and "pre2" or "pre"
			else
				v181 = v180 and "wind2" or "wind"
			end
			p171.cast = {
				["due"] = v178 + p177,
				["d"] = p177,
				["k"] = v179 and (v180 and 4 or 3) or 2,
				["target"] = p173.t
			}
			p171.wind = p171.cast
			p171:sound(1, v181, v178 + p177 - p172.clock)
			return
		elseif p173.kind == "domain" then
			p171.domain = v178
			p171:sound(4, "domain")
			return
		elseif p173.kind == "nuke_charge" then
			local v182 = p173.n and (p173.n > 0 and p173.n) or 3.5
			p171.charge = {
				["due"] = nil,
				["d"] = nil,
				["k"] = 4,
				["due"] = v178 + v182,
				["d"] = v182
			}
			p171:sound(3, "charge", v178 + v182 - p172.clock)
			return
		elseif p173.kind == "nuke_break" then
			p171.charge = nil
			p171:stop(3)
			p171.nukeAt = nil
			return
		elseif p173.kind == "nuke" then
			p171.charge = nil
			p171:stop(3)
			p171.nukeAt = v178
			p171.released = v178
		elseif p173.kind == "hit" and ((p173.n or 0) + (p173.absorbed or 0) > 0 and (p173.sourceKind ~= "gear" and (p173.sourceKind ~= "decay" and p173.sourceKind ~= "status"))) then
			if v178 == p171.nukeAt and p173.special then
				p171:impact(4, p175, p176, v178, p172.clock)
				return
			end
			local v183 = p171.cast
			if not v183 or (v183.k > 2 ~= (p173.special == true) or (v178 < v183.due - 0.04 or v183.due + 0.104 < v178)) then
				return
			end
			if v183.k == 2 and (v183.target and p173.t ~= v183.target) then
				return
			end
			p171:impact(v183.k, p175, p176, v178, p172.clock)
		end
	else
		return
	end
end
function v_u_1.pose(p184, p185, p186, p187, p188, p189, p190) -- name: pose
	-- upvalues: (copy) v_u_5
	local v191 = p185.clock
	local v192 = p184.row
	if p187.hp <= 0 then
		p186.guardPhase = nil
		return p188, p189, p190
	end
	local v193 = v192 == 1 and true or v192 == 4
	local v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217
	if not v193 then
		v220 = v191 * 5
		v219 = (math.sin(v220) + 1) * 1.7
		p186.guardAngle = nil
		p186.guardPhase = nil
		v221 = p184.cast
		if p184.charge then
			v194 = p184.charge
		else
			v194 = p184.released and (v191 - p184.released < 0.53 and (not v221 or v221.due <= p184.released)) and {
				["due"] = nil,
				["k"] = 4,
				["due"] = p184.released
			} or v221
		end
		if v194 and v191 - v194.due < 0.54 then
			v195 = v191 - v194.due
			v196 = v194.k >= 3
			if v195 < -0.68 then
				v219 = v219 + 12 * v_u_5((-v195 - 0.68) / 0.5, 0, 1)
				p186.guardPhase = 1
			else
				v197 = v196 and 0.22 or 0.135
				v198 = v_u_5((v195 + v197) / v197, 0, 1)
				v199 = v198 * v198 * (3 - 2 * v198)
				v200 = v_u_5((v195 - (v196 and 0.14 or 0.1)) / 0.4, 0, 1)
				v201 = v199 * (1 - v200 * v200 * (3 - 2 * v200))
				v202 = v194.d or 0.58
				v203 = v195 + math.min(0.58, v202)
				v204 = v194.d or 0.58
				v205 = v_u_5(v203 / (math.min(0.58, v204) - v197), 0, 1)
				v206 = v205 * v205 * (3 - 2 * v205) * (1 - v201)
				v207 = v_u_5((v195 - 0.1) / 0.37, 0, 1)
				v208 = v206 * (1 - v207 * v207 * (3 - 2 * v207))
				v209 = v194.target or p187.target
				v210 = p188 - (v209 and p185:Point(v209) or p188 - 450)
				v211 = math.max(0, v210)
				v212 = v211 - (v192 == 7 and 122 or 132)
				v213 = math.max(0, v212)
				if v196 and (v192 ~= 7 and v192 ~= 5) then
					v214 = ({
						95,
						104,
						57,
						81
					})[v192]
					v213 = math.min(v213, v214)
				end
				if v192 == 7 and v196 then
					v215 = v211 - 97
					v216 = math.max(0, v215)
					v213 = math.min(v216, 320)
				end
				if v192 == 5 and v196 then
					v213 = math.min(v213, 254)
				end
				p188 = p188 + (v208 * 16 - v213 * v201)
				v217 = 3.141592653589793 * v_u_5((v195 + v197) / (0.48 + v197), 0, 1)
				v219 = v219 + (math.sin(v217) * ({
					22,
					10,
					3,
					12,
					35,
					0,
					12
				})[v192] + v208 * (v193 and 14 or (v192 == 5 and 9 or 0)))
				p186.guardPhase = v195 < -v197 and 1 or (v195 < 0.19 and 2 or (v195 < 0.43 and 3 or 0))
			end
		end
		return p188, p189 - v219, p190 - v219
	end
	local v218 = v191 * 5
	local v219 = math.sin(v218) * 4 + 6
	if v219 then
		p186.guardAngle = nil
		p186.guardPhase = nil
		v221 = p184.cast
		if p184.charge then
			v194 = p184.charge
		else
			v194 = p184.released and (v191 - p184.released < 0.53 and (not v221 or v221.due <= p184.released)) and {
				["due"] = nil,
				["k"] = 4,
				["due"] = p184.released
			} or v221
		end
		if v194 and v191 - v194.due < 0.54 then
			v195 = v191 - v194.due
			v196 = v194.k >= 3
			if v195 < -0.68 then
				v219 = v219 + 12 * v_u_5((-v195 - 0.68) / 0.5, 0, 1)
				p186.guardPhase = 1
			else
				v197 = v196 and 0.22 or 0.135
				v198 = v_u_5((v195 + v197) / v197, 0, 1)
				v199 = v198 * v198 * (3 - 2 * v198)
				v200 = v_u_5((v195 - (v196 and 0.14 or 0.1)) / 0.4, 0, 1)
				v201 = v199 * (1 - v200 * v200 * (3 - 2 * v200))
				v202 = v194.d or 0.58
				v203 = v195 + math.min(0.58, v202)
				v204 = v194.d or 0.58
				v205 = v_u_5(v203 / (math.min(0.58, v204) - v197), 0, 1)
				v206 = v205 * v205 * (3 - 2 * v205) * (1 - v201)
				v207 = v_u_5((v195 - 0.1) / 0.37, 0, 1)
				v208 = v206 * (1 - v207 * v207 * (3 - 2 * v207))
				v209 = v194.target or p187.target
				v210 = p188 - (v209 and p185:Point(v209) or p188 - 450)
				v211 = math.max(0, v210)
				v212 = v211 - (v192 == 7 and 122 or 132)
				v213 = math.max(0, v212)
				if v196 and (v192 ~= 7 and v192 ~= 5) then
					v214 = ({
						95,
						104,
						57,
						81
					})[v192]
					v213 = math.min(v213, v214)
				end
				if v192 == 7 and v196 then
					v215 = v211 - 97
					v216 = math.max(0, v215)
					v213 = math.min(v216, 320)
				end
				if v192 == 5 and v196 then
					v213 = math.min(v213, 254)
				end
				p188 = p188 + (v208 * 16 - v213 * v201)
				v217 = 3.141592653589793 * v_u_5((v195 + v197) / (0.48 + v197), 0, 1)
				v219 = v219 + (math.sin(v217) * ({
					22,
					10,
					3,
					12,
					35,
					0,
					12
				})[v192] + v208 * (v193 and 14 or (v192 == 5 and 9 or 0)))
				p186.guardPhase = v195 < -v197 and 1 or (v195 < 0.19 and 2 or (v195 < 0.43 and 3 or 0))
			end
		end
		return p188, p189 - v219, p190 - v219
	end
	local v220 = v191 * 5
	v219 = (math.sin(v220) + 1) * 1.7
	p186.guardAngle = nil
	p186.guardPhase = nil
	local v221 = p184.cast
	if p184.charge then
		v194 = p184.charge
	else
		v194 = p184.released and (v191 - p184.released < 0.53 and (not v221 or v221.due <= p184.released)) and {
			["due"] = nil,
			["k"] = 4,
			["due"] = p184.released
		} or v221
	end
	if v194 and v191 - v194.due < 0.54 then
		v195 = v191 - v194.due
		v196 = v194.k >= 3
		if v195 < -0.68 then
			v219 = v219 + 12 * v_u_5((-v195 - 0.68) / 0.5, 0, 1)
			p186.guardPhase = 1
		else
			v197 = v196 and 0.22 or 0.135
			v198 = v_u_5((v195 + v197) / v197, 0, 1)
			v199 = v198 * v198 * (3 - 2 * v198)
			v200 = v_u_5((v195 - (v196 and 0.14 or 0.1)) / 0.4, 0, 1)
			v201 = v199 * (1 - v200 * v200 * (3 - 2 * v200))
			v202 = v194.d or 0.58
			v203 = v195 + math.min(0.58, v202)
			v204 = v194.d or 0.58
			v205 = v_u_5(v203 / (math.min(0.58, v204) - v197), 0, 1)
			v206 = v205 * v205 * (3 - 2 * v205) * (1 - v201)
			v207 = v_u_5((v195 - 0.1) / 0.37, 0, 1)
			v208 = v206 * (1 - v207 * v207 * (3 - 2 * v207))
			v209 = v194.target or p187.target
			v210 = p188 - (v209 and p185:Point(v209) or p188 - 450)
			v211 = math.max(0, v210)
			v212 = v211 - (v192 == 7 and 122 or 132)
			v213 = math.max(0, v212)
			if v196 and (v192 ~= 7 and v192 ~= 5) then
				v214 = ({
					95,
					104,
					57,
					81
				})[v192]
				v213 = math.min(v213, v214)
			end
			if v192 == 7 and v196 then
				v215 = v211 - 97
				v216 = math.max(0, v215)
				v213 = math.min(v216, 320)
			end
			if v192 == 5 and v196 then
				v213 = math.min(v213, 254)
			end
			p188 = p188 + (v208 * 16 - v213 * v201)
			v217 = 3.141592653589793 * v_u_5((v195 + v197) / (0.48 + v197), 0, 1)
			v219 = v219 + (math.sin(v217) * ({
				22,
				10,
				3,
				12,
				35,
				0,
				12
			})[v192] + v208 * (v193 and 14 or (v192 == 5 and 9 or 0)))
			p186.guardPhase = v195 < -v197 and 1 or (v195 < 0.19 and 2 or (v195 < 0.43 and 3 or 0))
		end
	end
	return p188, p189 - v219, p190 - v219
end
function v_u_1.guardian(p222, p223) -- name: guardian
	-- upvalues: (copy) v_u_5
	local v224 = p222.view
	local v225 = p222.charge or p222.wind
	local v226 = p222.row == 7 and 1.9 or 1.57
	if p222.domain then
		local v227 = p223 - p222.domain
		p222:draw(5, v227 * 0.82 % 1, p222.cx, p222.cy, v226, v226, v227 < 0.75 and 0.05 or 0.42)
	elseif p222.changed and p223 - p222.changed < 0.52 then
		p222:draw(5, v_u_5((p223 - p222.changed) / 0.52, 0, 1), p222.cx, p222.cy, v226, v226, 0.08)
	end
	if v225 and v225.due >= p223 then
		local v228 = v225.due - p223
		local v229 = v_u_5(1 - v228 / v225.d, 0, 1)
		local v230 = v225.k > 2
		local v231 = v230 and v226 and v226 or v226 * 0.65
		local v232 = 0
		local v233 = 0
		local v234 = 0
		if p222.charge then
			p222:draw(6, v229, p222.cx, p222.cy, v226, v226, 0.08)
		end
		for v235, v236 in pairs(v224.unitMap) do
			if v236.side ~= 1 or (v236.hp <= 0 or not v230 and v235 ~= v225.target) then
				continue
			end
			local v237, v238 = v224:Point(v235)
			if p222.charge then
				p222:draw(13, v229, v237, v238 + 64, v226, v226, 0.04)
			end
			v232 = v232 + v237
			v233 = v233 + v238
			v234 = v234 + 1
		end
		if not p222.charge or v228 < 0.51 then
			local v239 = v225.d
			p222:draw(1, v_u_5(1 - v228 / math.min(v239, 0.51), 0, 1), p222.ox, p222.oy, v231, v231, 0.02)
			if v234 > 0 and (v228 < 0.22 and p222.row ~= 7) then
				p222:launch(1 - v228 / 0.22, v232 / v234, v233 / v234, v231)
			end
		end
	end
end
function v_u_1.update(p240, p241, p242, p243) -- name: update
	-- upvalues: (copy) v_u_7
	local v244 = p241.views[p240.id]
	local v245 = p241.unitMap[p240.id]
	p240.view = p241
	p240:sync(p242.speed, p242.paused)
	if v245 and (v245.hp > 0 and not p242.done) then
		if v244 and v244.x then
			local v246 = v244.sprite
			local v247
			if v246 then
				v247 = v246.meta
			else
				v247 = v246
			end
			local v248 = v244.x
			local v249 = v244.y - (v244.bodyHeight or 165) * 0.52
			p240.cx = v248
			p240.cy = v249
			local v250 = p240.cx - 62
			local v251 = p240.cy
			p240.ox = v250
			p240.oy = v251
			if v247 then
				local v252 = v_u_7[p240.row][(v244.contactPose or 0) + 1]
				p240.ox = v244.x + ((v246.flip and 1 - v252[1] or v252[1]) * v247.w - (v246.flip and v247.w - v247.px or v247.px)) * v246.factor
				p240.oy = v244.y + (v252[2] * v247.h - v247.py) * v246.factor
			end
			if p240.row == 7 then
				local v253 = v245.hp <= v245.maxHp * 0.2 and 3 or (v245.hp <= v245.maxHp * 0.5 and 2 or 1)
				if p240.phase and p240.phase ~= v253 then
					p240.changed = p241.clock
					p240:sound(4, "phase" .. v253)
				end
				p240.phase = v253
			elseif p242.elementDomain and not p240.domain then
				p240.domain = p241.clock
			end
			if p240.wind and p241.clock > p240.wind.due + 0.12 then
				p240.wind = nil
			end
			if p240.charge and p241.clock > p240.charge.due + 0.15 then
				p240.charge = nil
				p240:stop(3)
			end
		end
	else
		p240:cancel()
		p240.cx = nil
	end
	local v254 = p241.clock
	local v255 = p241.clock
	if p243 then
		p243 = p240:loaded()
	end
	p240:paint(v254, v255, p243)
end
local v_u_256 = { 10, 11, 9 }
local v_u_257 = { "bastionPre", "emberPre", "tidePre" }
function v_u_1.trialHit(p258, p259, p260, _, p261, p262, p263, p264) -- name: trialHit
	local v265 = p259.b
	local v266
	if p261 then
		v266 = v265.phase == 3 and 8 or (v265.phase == 2 and 4 or 3)
	else
		v266 = (p260.moveNo or 1) % (v265.phase == 3 and 3 or 2) == (v265.phase == 3 and 2 or 0) and 7 or 2
	end
	p258:impact(v266, p263, p264, p262, p259.time)
end
function v_u_1.resolve(p267, p268, p269, p270, p271, p272) -- name: resolve
	-- upvalues: (copy) v_u_256
	p267:stop(4)
	p267.seal = nil
	if not p270 then
		for _, v273 in pairs(p268.allies) do
			if v273.u.summoned or v273.u.hp <= 0 and not (p267.alive and p267.alive[v273.u]) then
				continue
			end
			local v274, v275 = p272(p268, v273.u)
			p267:impact(v_u_256[p269.k], v274, v275, p271, p268.time)
		end
	end
end
function v_u_1.trial(p276, p277, p278, p279, p280, p281, p282, p283, p284, p285) -- name: trial
	-- upvalues: (copy) v_u_257, (copy) v_u_3
	local v286 = p277.b
	p276.ox = p280
	p276.oy = p281
	local v287 = p279.x + p279.size * 0.5
	local v288 = p279.y + p279.size * 0.54
	p276.cx = v287
	p276.cy = v288
	p276.motion = p277
	p276.point = p285
	if not p276.alive then
		p276.alive = {}
	end
	local v289 = nil
	local v290 = nil
	for v291, v292 in pairs(p277.allies) do
		local v293 = v292.u
		p276.alive[v293] = v293.hp > 0
		if v293.hp <= 0 or v293.summoned then
			continue
		end
		if not v289 or v291 < v289.slot then
			v289 = v293
		end
		if v290 and v290.slot >= v291 then
			continue
		end
		v290 = v293
	end
	p276.front = v289
	p276.rear = v290
	local v294 = v286.goal
	if v286.done or p278.hp <= 0 then
		p276:cancel()
		p276.cx = nil
		return
	end
	if not v294 or (not p276.seal or v294.serial ~= p276.seal.serial) then
		if p276.seal then
			p276:stop(4)
		end
		p276.seal = v294
		p276.sealPlayed = nil
	end
	if v294 and not p276.sealPlayed then
		local v295 = v_u_257[v294.k]
		local v296 = v294.untilAt - p283
		if v296 > 0 and v296 <= v_u_3[6][v295][2] then
			p276:sound(4, v295, v296)
			p276.sealPlayed = true
		end
	end
	if p284 or v294 and not v294.final then
		if p276.wind then
			p276.wind = nil
			p276:stop(1)
		end
		if p276.charge then
			p276.charge = nil
			p276:stop(3)
		end
		return
	end
	local v297 = v286.far
	if v297 and p283 < v297.at then
		if not p276.charge or p276.charge.due ~= v297.at then
			p276.charge = {
				["due"] = nil,
				["k"] = nil,
				["d"] = 3,
				["due"] = v297.at,
				["k"] = v286.phase == 2 and 4 or 3
			}
			p276:sound(3, v286.phase == 2 and "splitPre" or "rearPre", v297.at - p283)
		end
	elseif p276.charge then
		p276.charge = nil
		p276:stop(3)
	end
	local v298 = (p278.moveNo or 0) % (v286.phase == 3 and 3 or 2)
	local v299 = v298 == 1 and "sweepPre" or (v298 == 2 and "rendPre" or "wind")
	local v300 = v_u_3[6][v299][2]
	if p282 > 0 and p282 <= v300 then
		if p276.wind then
			local v301 = p276.wind.due - p283 - p282
			if math.abs(v301) > 0.04 then
				p276.wind = {
					["due"] = p283 + p282,
					["k"] = v298 == 1 and 7 or (v298 == 2 and 8 or 2),
					["d"] = v300
				}
				p276:sound(1, v299, p282)
			end
		else
			p276.wind = {
				["due"] = p283 + p282,
				["k"] = v298 == 1 and 7 or (v298 == 2 and 8 or 2),
				["d"] = v300
			}
			p276:sound(1, v299, p282)
			return
		end
	else
		if p276.wind then
			p276.wind = nil
			p276:stop(1)
		end
		return
	end
end
function v_u_1.seer(p302, p303) -- name: seer
	-- upvalues: (copy) v_u_5, (copy) v_u_256
	local v304 = p302.motion
	local v305 = p302.point
	p302:draw(5, p303 * 0.67 % 1, p302.cx, p302.cy, 1.27, 1.27, 0.38)
	local v306 = p302.seal
	if v306 then
		local v307 = v_u_5(1 - (v306.untilAt - p303) / (v306.final and 6 or 12), 0, 1)
		p302:draw(v_u_256[v306.k] + 5, v307, v304.goalX or 552, v304.goalY or 100, 1.3, 1.3, 0.02)
		if v306.untilAt - p303 < 1.55 then
			for _, v308 in pairs(v304.allies) do
				if v308.u.hp <= 0 then
					continue
				end
				local v309, v310 = v305(v304, v308.u)
				p302:draw(13, v307, v309, v310 + 36, 1.27, 1.27, 0.05)
			end
		end
	end
	local v311 = p302.charge
	if v311 and p303 <= v311.due then
		local v312 = v311.due - p303
		local v313 = v_u_5(1 - v312 / 3, 0, 1)
		p302:draw(6, v313, p302.cx, p302.cy, 1.27, 1.27, 0.07)
		for _, v314 in pairs(v304.allies) do
			local v315 = v314.u
			if v315 ~= p302.rear and (v311.k ~= 4 or v315 ~= p302.front) then
				continue
			end
			local v316, v317 = v305(v304, v315)
			p302:draw(13, v313, v316, v317 + 37, 1.27, 1.27, 0.04)
			if v312 >= 0.27 then
				continue
			end
			p302:launch(1 - v312 / 0.27, v316, v317, 1.27)
		end
	end
	if p302.wind and p303 <= p302.wind.due then
		local v318 = v_u_5(1 - (p302.wind.due - p303) / p302.wind.d, 0, 1)
		p302:draw(1, v318, p302.ox, p302.oy, 1.27, 1.27, 0.04)
		if p302.wind.k == 8 then
			for v319 = 2, 3 do
				local v320 = v304.allies[v319]
				if not v320 or v320.u.hp <= 0 then
					continue
				end
				local v321, v322 = v305(v304, v320.u)
				p302:draw(13, v318, v321, v322 + 37, 1.27, 1.27, 0.12)
			end
			return
		end
		if p302.wind.k == 2 and (p302.front and v318 > 0.55) then
			local v323, v324 = v305(v304, p302.front)
			p302:launch((v318 - 0.55) / 0.45, v323, v324, 1.27)
		end
	end
end
return v_u_1
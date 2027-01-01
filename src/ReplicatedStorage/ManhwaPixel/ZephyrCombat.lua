-- Path : ReplicatedStorage.ManhwaPixel.ZephyrCombat
local v1 = {}
local v_u_2 = require(script.Parent.ZephyrFlight)
local v_u_3 = require(script.Parent.ZephyrPunchArt)
local v_u_4 = require(script.Parent.ZephyrPunch)
local v_u_5 = require(script.Parent.ZephyrAtlas)
local v_u_6 = require(script.Parent.GameData)
local v_u_7 = math.clamp
local v_u_8 = math.round
local v_u_9 = v_u_5.Palm
local v_u_10 = v_u_5.Gold
local v_u_11 = Color3.fromRGB(58, 24, 23)
local v_u_12 = Color3.new(1, 1, 1)
local function v_u_17(p13, p14, p15) -- name: label
	local v16 = Instance.new("ImageLabel")
	v16.Name = p14
	v16.BackgroundTransparency = 1
	v16.ResampleMode = Enum.ResamplerMode.Pixelated
	v16.ScaleType = Enum.ScaleType.Stretch
	v16.Visible = false
	v16.ZIndex = p15
	v16.Parent = p13
	return v16
end
local function v_u_26(p18, p19, p20) -- name: cell
	-- upvalues: (copy) v_u_5
	local v21 = v_u_5.Hero
	local v22 = 2 + p19 % 4 * 256
	local v23 = p19 / 4
	local v24 = math.floor(v23) * 256 + 2
	if p18.Image ~= v21 then
		p18.Image = v21
	end
	local v25 = Vector2.new
	if p20 then
		v22 = v22 + 252 or v22
	end
	p18.ImageRectOffset = v25(v22, v24)
	p18.ImageRectSize = Vector2.new(p20 and -252 or 252, 252)
end
function v1.Portrait(p27) -- name: Portrait
	-- upvalues: (copy) v_u_5
	local v28 = p27:GetAttribute("BoxSize")
	if v28 then
		p27.Size = UDim2.fromOffset(v28, v28)
		p27.Position = UDim2.fromOffset(p27:GetAttribute("BoxX"), p27:GetAttribute("BoxY"))
	end
	local v29 = p27:GetAttribute("PortraitCrop")
	p27:SetAttribute("PortraitArt", "Zephyr")
	p27:SetAttribute("PortraitMode", v29 and "bust" or "full")
	p27:SetAttribute("SpriteFrame", nil)
	local v30 = v29 and 13 or 12
	local v31 = v_u_5.Hero
	local v32 = 2 + v30 % 4 * 256
	local v33 = v30 / 4
	local v34 = math.floor(v33) * 256 + 2
	if p27.Image ~= v31 then
		p27.Image = v31
	end
	p27.ImageRectOffset = Vector2.new(v32, v34)
	p27.ImageRectSize = Vector2.new(252, 252)
	return p27
end
local function v_u_48(p35, p36, p37, p38, p39, p40, p41) -- name: sprite
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v42 = p35.image
	v42.AnchorPoint = Vector2.zero
	v42.ResampleMode = Enum.ResamplerMode.Pixelated
	v42.ScaleType = Enum.ScaleType.Stretch
	local v43 = v_u_5.Hero
	local v44 = 2 + p36 % 4 * 256
	local v45 = p36 / 4
	local v46 = math.floor(v45) * 256 + 2
	if v42.Image ~= v43 then
		v42.Image = v43
	end
	local v47 = Vector2.new
	if p41 then
		v44 = v44 + 252 or v44
	end
	v42.ImageRectOffset = v47(v44, v46)
	v42.ImageRectSize = Vector2.new(p41 and -252 or 252, 252)
	v42.Position = UDim2.fromOffset(v_u_8(85 + p37), (v_u_8(180 + p38)))
	v42.Size = UDim2.fromOffset(v_u_8(p39), (v_u_8(p40)))
	v42.Visible = true
end
function v1.Actor(p49, p50, p51) -- name: Actor
	-- upvalues: (copy) v_u_48
	local v52 = p50.pose == "attack" and ((p50.attackCount or 0) % 3 ~= 0 and p51 < 0.7) and (p51 < 0.15 and 1 or (p51 < 0.29 and 2 or (p51 < 0.46 and 3 or (p51 < 0.57 and 0 or 12)))) or 12
	local v53 = v52 == 12 and 167 or 180
	local v54 = v52 == 3 and -84 or -v53 * 0.5
	if p50.side == 2 then
		v54 = -v54 - v53
	end
	v_u_48(p49, v52, v54, 3 - v53, v53, v53, p50.side == 2)
	p49.bodyHeight = 165
end
local function v_u_61(p55, p56, p57, p58) -- name: makeVoice
	local v59 = Instance.new("AudioPlayer")
	v59.Name = p58
	v59.Asset = p57.sound
	v59.Volume = 0
	v59.Parent = p55
	local v60 = Instance.new("Wire")
	v60.SourceInstance = v59
	v60.TargetInstance = p56
	v60.Parent = v59
	return v59
end
local function v_u_84(p62, p63, p64, p65) -- name: buffer
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_5, (copy) v_u_9, (copy) v_u_4, (copy) v_u_2
	local v66, v67
	if p65 and p63 then
		v66 = p63.dragon[v_u_7(v_u_8(p64 / 3) + 1, 1, #p63.dragon)][1]
		local v68 = p63.frames
		local v69 = p62.index or 1
		if #v68 < v69 or p64 < v68[v69][1] then
			v69 = 1
		end
		while v69 < #v68 and v68[v69 + 1][1] <= p64 do
			v69 = v69 + 1
		end
		p62.index = v69
		v67 = v68[v69][2]
	else
		v66 = 0
		v67 = 0
	end
	local v70 = p62.punch.move and p62.punch.move.beat or p62.flight.nextBeat
	local v71 = not p65 or p63 and v66 * 100 + v67 or (-10 - v70 or -1)
	if p62.window ~= v71 then
		p62.window = v71
		local v72 = {}
		if p65 then
			v72[v_u_5.Dragon[1]] = true
			v72[v_u_5.Dragon[7]] = true
			if p63 then
				if p63 == v_u_9 then
					v72[v_u_4.Solar] = true
					v72[v_u_5.FX[15]] = true
				end
				local v73 = v66 + 2
				local v74 = p63 == v_u_9 and 7 or 17
				for v75 = v66, math.min(v73, v74) do
					v72[v_u_5.Dragon[v75]] = true
				end
				local v76 = v67 + 2
				local v77 = p63 == v_u_9 and 6 or 15
				for v78 = v67, math.min(v76, v77) do
					v72[v_u_5.FX[v78]] = true
				end
				if p63 == v_u_9 and v66 >= 6 then
					v72[v_u_5.Dragon[8]] = true
					v72[v_u_5.Dragon[9]] = true
					v72[v_u_5.FX[7]] = true
				end
			else
				v_u_2.Pins(v72, v70)
				v72[v_u_5.FX[1]] = true
				v72[v_u_5.FX[7]] = true
				v72[v_u_5.FX[12]] = true
				v72[v_u_5.FX[15]] = true
				v72[v_u_4.Solar] = true
			end
		end
		for v79, v80 in pairs(p62.pins) do
			if v72[v79] then
				continue
			end
			v80:Destroy()
			p62.pins[v79] = nil
		end
		for v81 in pairs(v72) do
			if p62.pins[v81] then
				continue
			end
			local v82 = p62.bin
			local v83 = Instance.new("ImageLabel")
			v83.Name = "AtlasPage"
			v83.BackgroundTransparency = 1
			v83.ResampleMode = Enum.ResamplerMode.Pixelated
			v83.ScaleType = Enum.ScaleType.Stretch
			v83.Visible = false
			v83.ZIndex = 1
			v83.Parent = v82
			v83.ImageRectSize = Vector2.new(128, 128)
			v83.Size = UDim2.fromOffset(144, 144)
			v83.ImageTransparency = 0.999
			v83.Image = v81
			v83.Visible = true
			p62.pins[v81] = v83
		end
	end
end
local function v_u_107(p85, p86) -- name: setup
	-- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_4, (copy) v_u_17, (copy) v_u_61, (copy) v_u_2, (copy) v_u_84
	local v87 = p85.zephyr
	if not v87 then
		v87 = {}
		p85.zephyr = v87
	end
	local v88 = v87[p86.id]
	if v88 then
		return v88
	end
	local v89 = p85.c.audio
	local v90 = Instance.new("Folder")
	v90.Name = "ZephyrV04_" .. p86.id
	v90.Parent = p85.ground
	local v91 = Instance.new("Folder")
	v91.Name = v90.Name
	v91.Parent = v89.root
	local v92 = {
		["dragon"] = nil,
		["fx"] = nil,
		["bin"] = nil,
		["voices"] = nil,
		["pins"] = nil,
		["phase"] = 14,
		["last"] = nil,
		["palm"] = nil,
		["gold"] = nil
	}
	local v93 = p85.ground
	local v94 = "ZephyrDragon_" .. p86.id
	local v95 = Instance.new("ImageLabel")
	v95.Name = v94
	v95.BackgroundTransparency = 1
	v95.ResampleMode = Enum.ResamplerMode.Pixelated
	v95.ScaleType = Enum.ScaleType.Stretch
	v95.Visible = false
	v95.ZIndex = 25
	v95.Parent = v93
	v92.dragon = v95
	local v96 = p85.effects
	local v97 = "ZephyrImpact_" .. p86.id
	local v98 = Instance.new("ImageLabel")
	v98.Name = v97
	v98.BackgroundTransparency = 1
	v98.ResampleMode = Enum.ResamplerMode.Pixelated
	v98.ScaleType = Enum.ScaleType.Stretch
	v98.Visible = false
	v98.ZIndex = 95
	v98.Parent = v96
	v92.fx = v98
	v92.bin = v90
	v92.voices = v91
	v92.pins = {}
	v92.last = p85.clock or 0
	local v99 = v89.master
	local v100 = v_u_9
	local v101 = Instance.new("AudioPlayer")
	v101.Name = "ThunderPalm"
	v101.Asset = v100.sound
	v101.Volume = 0
	v101.Parent = v91
	local v102 = Instance.new("Wire")
	v102.SourceInstance = v101
	v102.TargetInstance = v99
	v102.Parent = v101
	v92.palm = v101
	local v103 = v89.master
	local v104 = v_u_10
	local v105 = Instance.new("AudioPlayer")
	v105.Name = "DragonBreath"
	v105.Asset = v104.sound
	v105.Volume = 0
	v105.Parent = v91
	local v106 = Instance.new("Wire")
	v106.SourceInstance = v105
	v106.TargetInstance = v103
	v106.Parent = v105
	v92.gold = v105
	v87[p86.id] = v92
	v_u_4.Setup(p85, v92, p86, v_u_17, v_u_61)
	v_u_2.Setup(v92, v_u_17)
	v_u_84(v92, nil, 0, p85.c.p.settings.fx)
	return v92
end
function v1.Prime(p108, p109) -- name: Prime
	-- upvalues: (copy) v_u_107
	for _, v110 in ipairs(p109) do
		if v110.key ~= "zephyr" then
			continue
		end
		v_u_107(p108, v110)
	end
end
function v1.Clear(p111) -- name: Clear
	-- upvalues: (copy) v_u_4
	if p111.zephyr then
		for _, v112 in pairs(p111.zephyr) do
			v_u_4.Clear(v112)
			v112.dragon:Destroy()
			v112.fx:Destroy()
			v112.bin:Destroy()
			v112.voices:Destroy()
		end
		p111.zephyr = nil
	end
end
local function v_u_120(p113, p114, p115) -- name: sound
	-- upvalues: (copy) v_u_7
	local v116 = p114.voice
	if not (v116 and v116.IsReady) then
		return
	end
	local v117 = p113.c.b
	local v118 = p113.c.audio
	if v117.paused or (v117.choice or (v117.rescueLeft or (v117.done or (v118.muted or (v118.volume <= 0 or v116.TimeLength - 0.025 <= p115))))) then
		if v116.IsPlaying then
			v116:Stop()
		end
		return
	end
	v116.PlaybackSpeed = v_u_7(v117.speed or 1, 0.1, 3)
	v116.Volume = v_u_7(v118.volume * 0.11, 0, 1.1)
	if v116.IsPlaying then
		local v119 = v116.TimePosition - p115
		if math.abs(v119) > 0.17 then
			v116.TimePosition = math.max(0, p115)
			if not v116.IsPlaying then
				v116:Play()
			end
		end
	else
		v116.TimePosition = math.max(0, p115)
		if not v116.IsPlaying then
			v116:Play()
		end
		return
	end
end
function v1.Contact(p121, p122, p123) -- name: Contact
	-- upvalues: (copy) v_u_4
	local v124 = v_u_4.Hit
	local v125 = p121.zephyr
	if v125 then
		v125 = p121.zephyr[p122.a]
	end
	v124(p121, v125, p122, p123)
	return true, true
end
function v1.Event(p126, p127, p128) -- name: Event
	-- upvalues: (copy) v_u_107, (copy) v_u_2, (copy) v_u_4, (copy) v_u_12, (copy) v_u_6, (copy) v_u_10, (copy) v_u_9, (copy) v_u_11
	if p127.kind == "attack" then
		local v129 = v_u_107(p126, p128)
		v_u_2.Reset(v129)
		v_u_4.Stop(v129)
		if v129.voice then
			v129.voice:Stop()
			v129.voice = nil
		end
		v129.fx.Visible = false
		v129.fx.ImageTransparency = 0
		v129.fx.ImageColor3 = v_u_12
		v129.cast = nil
		v_u_4.Start(p126, v129, p127)
		return true
	end
	if p127.kind == "ud1_contact" then
		local v130 = p126.zephyr
		if v130 then
			v130 = p126.zephyr[p128.id]
		end
		if v130 and v130.cast then
			local v131 = v130.cast.at - p127.castAt
			if math.abs(v131) < 0.01 then
				v130.cast.target = p127.t
				if not p127.ultimate and (p127.beat and (p127.n or 0) > 0) then
					v130.cast.contact = p127.time
					v130.cast.beat = p127.beat
					local v132 = v130.cast
					local v133 = v130.cast
					v132.hx = nil
					v133.hy = nil
				end
				if p126.c.p.settings.shake and p126.c.p.settings.fx then
					p126.shakeAt = p126.clock
					p126.shakePower = p127.ultimate and p127.beat == 4 and 6 or (p127.beat == 7 and 6 or 2.4)
				end
			end
		end
		return true
	end
	local v134 = p127.kind == "special"
	if not v134 and p127.kind ~= "ud1_skill" then
		return false
	end
	local v135 = v_u_6.Heroes.zephyr.combatKit
	local v136 = v_u_107(p126, p128)
	v_u_2.Reset(v136)
	v_u_4.Stop(v136)
	if v136.voice then
		v136.voice:Stop()
		v136.voice = nil
	end
	v136.fx.Visible = false
	v136.fx.ImageTransparency = 0
	v136.fx.ImageColor3 = v_u_12
	v136.cast = nil
	v136.flight.nextBeat = 1
	local v137 = v136.flight
	local v138 = v136.flight
	v137.idleX = nil
	v138.idleY = nil
	v136.flight.rest = 16
	v136.cast = {
		["at"] = p127.castAt or p127.time,
		["track"] = v134 and v_u_10 or v_u_9,
		["target"] = p127.t,
		["stop"] = v134 and v135.duration or v135.wind
	}
	v136.fx.ImageColor3 = v134 and v_u_12 or v_u_11
	v136.voice = v134 and v136.gold or v136.palm
	if p126.c.p.settings.fx then
		p126:AbilityName(p128, v134 and v135.ult or v135.skill)
		if v134 then
			p126:FocusStage(p127.time, 6)
		end
	end
	return true
end
local function v_u_145(p139, p140) -- name: nearest
	local v141 = #p139
	local v142 = 1
	while v142 < v141 do
		local v143 = (v142 + v141) / 2
		local v144 = math.floor(v143)
		if p139[v144][1] < p140 then
			v142 = v144 + 1
		else
			v141 = v144
		end
	end
	if v142 > 1 and p140 - p139[v142 - 1][1] < p139[v142][1] - p140 then
		v142 = v142 - 1
	end
	return p139[v142]
end
local function v_u_165(p146, p147, p148, p149, p150, p151, p152, p153, p154) -- name: draw
	-- upvalues: (copy) v_u_8
	local v155 = p148[p149[p150]]
	local v156 = p146.pins[v155]
	if not p147.Visible or (p147.Image == v155 or (not p147.IsLoaded or (not v156 or v156.IsLoaded))) then
		local v157 = p149[p150 + 1]
		local v158 = p149[p150 + 2]
		local v159 = p149[p150 + 3]
		local v160 = p149[p150 + 4]
		local v161 = p153 < 0
		if p147.Image ~= v155 then
			p147.Image = v155
		end
		local v162 = Vector2.new
		if v161 then
			v157 = v157 + v159 or v157
		end
		p147.ImageRectOffset = v162(v157, v158)
		local v163 = Vector2.new
		if v161 then
			v159 = -v159 or v159
		end
		p147.ImageRectSize = v163(v159, v160)
		local v164 = p149[p150 + 5] + (p153 < 0 and (p149[p150 + 7] or 0) or 0)
		p147.Position = UDim2.fromOffset(v_u_8(p151 + (v164 - 261) * p153), (v_u_8(p152 + (p149[p150 + 6] - 410) * p154)))
		p147.Size = UDim2.fromOffset(v_u_8(p149[p150 + 7] * math.abs(p153)), (v_u_8(p149[p150 + 8] * p154)))
		p147.Visible = true
	end
end
local function v_u_241(p166, p167, p168, p169) -- name: animate
	-- upvalues: (copy) v_u_84, (copy) v_u_2, (copy) v_u_4, (copy) v_u_12, (copy) v_u_165, (copy) v_u_48, (copy) v_u_26, (copy) v_u_120, (copy) v_u_10, (copy) v_u_145, (copy) v_u_8, (copy) v_u_7, (copy) v_u_5, (copy) v_u_3
	local v170 = p166.clock
	local v171 = p168.data
	local v172 = v171.side == 2 and -1 or 1
	local v173 = v170 - p167.last
	local v174 = math.max(0, v173)
	p167.last = v170
	p167.flight.floor = (p166.c.designHeight or 720) - 15
	local v175 = p166.c.b
	if v175.done and (v175.time and v175.time + 0.74 <= v170) or (p168.retire or (v171.hp <= 0 or not p168.frame.Visible)) then
		v_u_84(p167, nil, 0, false)
		v_u_2.Reset(p167)
		v_u_4.Stop(p167)
		if p167.voice then
			p167.voice:Stop()
			p167.voice = nil
		end
		p167.fx.Visible = false
		p167.fx.ImageTransparency = 0
		p167.fx.ImageColor3 = v_u_12
		p167.cast = nil
		p167.dragon.Visible = false
		return
	end
	local v176 = p167.cast
	if v176 and (p166.c.b.choice or (v176.at + v176.stop <= v170 or v170 < v176.at - 0.2)) then
		v_u_2.Reset(p167)
		v_u_4.Stop(p167)
		if p167.voice then
			p167.voice:Stop()
			p167.voice = nil
		end
		p167.fx.Visible = false
		p167.fx.ImageTransparency = 0
		p167.fx.ImageColor3 = v_u_12
		p167.cast = nil
		p167.phase = 14
		v176 = nil
	end
	if not v176 then
		v_u_84(p167, nil, 0, p169)
		p167.fx.Visible = false
		if v_u_4.Update(p166, p167, p168, p169, v_u_165, v_u_48, v_u_26) then
			return
		elseif p169 then
			v_u_2.Idle(p167, p168.x, p168.y, v172, v174, v170)
		else
			v_u_2.Reset(p167)
			p167.dragon.Visible = false
		end
	end
	local v177 = v170 - v176.at
	local v178 = math.max(0, v177)
	v_u_120(p166, p167, v178)
	local v179 = v178 * 60
	local v180 = v176.track
	v_u_84(p167, v180, v179, p169)
	local v181 = v180 == v_u_10
	local v182 = v180.frames
	local v183
	if v182[1][1] <= v179 then
		v183 = v179 <= v182[#v182][1]
	else
		v183 = false
	end
	local v184
	if v183 then
		v184 = v_u_145(v182, v179)
	else
		v184 = v183
	end
	local v185 = v_u_7(v_u_8(v179 / 3) + 1, 1, #v180.dragon)
	local v186, v187 = p166.c:Position(v171)
	local v188 = p166.views[v176.target]
	if v188 and (v188.x and v188.data.hp > 0) then
		local v189 = v_u_7((v188.bodyHeight or 150) * 0.5, 55, 111)
		local v190 = v188.x
		local v191 = v188.y - v189
		v176.x = v190
		v176.y = v191
		if v181 and not v176.lane then
			local v192, v193 = p166.c:Position(v188.data)
			local v194 = v193 - v189
			v176.lane = v192
			v176.height = v194
		end
	elseif not v176.x then
		local v195, v196 = p166:Point(v176.target)
		v176.x = v195
		v176.y = v196
	end
	local v197 = 0.92
	local v198 = 0.92
	local v199, v200, v201, v202, v203, v204, v205, v206, v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218, v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230, v231, v232, v233, v234, v235, v236, v237
	if v181 then
		local v238 = v_u_7((v179 - 60) / 141, 0, 1)
		local v239 = v238 * v238 * (3 - v238 * 2)
		local v240 = v_u_7((v179 - 401) / 93, 0, 1)
		v199 = v239 * (1 - v240 * v240 * (3 - v240 * 2))
		if v199 then
			v200 = v176.lane or v176.x
			v201 = v176.height or v176.y
			if v181 then
				v202 = v200 - v186
				v198 = v197 + (v_u_7(math.abs(v202) / 460, 0.84, 1.14) - v197) * v199
				v197 = v198
			end
			if v181 then
				v203 = v_u_7((v179 - 231) / 110, 0, 1)
				v204 = 721 + 48 * (v203 * v203 * (3 - v203 * 2))
				v205 = v_u_7((v179 - 340) / 10, 0, 1)
				v206 = v204 + 7 * (v205 * v205 * (3 - v205 * 2))
				v207 = v_u_7((v179 - 334) / 26, 0, 1)
				v208 = v206 + 7 * (v207 * v207 * (3 - v207 * 2)) or 715
			else
				v208 = 715
			end
			v209 = v197 * v172
			v210 = v186 + (v200 - v186 - (v208 - 261) * v209) * v199
			v211 = v187 + (v201 - v187 + v198 * 84) * v199
			if v181 and v179 > 359 then
				v212 = v_u_7((v179 - 359) / 4, 0, 1)
				v213 = v212 * v212 * (3 - v212 * 2)
				v214 = v_u_7((v179 - 425) / 47, 0, 1)
				v215 = v213 * (1 - v214 * v214 * (3 - v214 * 2))
				v216 = v_u_7((v179 - 361) / 17, 0, 1)
				v217 = v208 + 45 * (v216 * v216 * (3 - v216 * 2))
				v218 = v_u_7((v179 - 423) / 59, 0, 1)
				v219 = v217 - 107 * (v218 * v218 * (3 - v218 * 2))
				v220 = v210 + (v176.x - (v219 - 261) * v209 - v210) * v215
				v221 = v211 + (v176.y + v198 * 82 - v211) * v215
			else
				v221 = v211
				v220 = v210
			end
			if p169 then
				if v181 then
					v_u_165(p167, p167.dragon, v_u_5.Dragon, v180.dragon[v185], 1, v210, v211, v209, v198)
				else
					v222 = 0
					if v184 then
						v_u_3.Wind(p167.punch.rear, v179, v210 + (v184[16] - 261) * v209, v211 + (v184[17] - 410) * v198, v172)
					else
						p167.punch.trail.Visible = false
					end
					if v176.contact and v184 then
						v223 = v170 - v176.contact
						if not v176.hx then
							if v223 >= 0 and v223 < 0.15 then
								v223 = math.min(v223, 0.043)
							end
							v224 = v_u_145(v182, (v176.contact - v176.at) * 60)
							v176.hx = v210 + (v224[16] - 261) * v209
							v176.hy = v211 + (v224[17] - 410) * v198
						end
						v222 = v_u_3.Palm(p167.punch.fore, v176.beat, v223, v176.hx, v176.hy, v172)
					else
						p167.punch.spark.Visible = false
					end
					v_u_2.Palm(p167, v170, v172, v185, v186, v187, v176.x, v176.y, v179, v222)
					v225 = v_u_7((v179 - 92) / 14, 0, 1)
					v226 = v225 * v225 * (3 - v225 * 2)
					v227 = v_u_7((v179 - 170) / 16, 0, 1)
					v228 = v226 * (1 - v227 * v227 * (3 - v227 * 2))
					v229 = p167.fx
					v230 = 0.41 + v228 * (0.17 - math.abs(v222) * 0.12)
					v231 = v_u_7((v179 - 218) / 8, 0, 1)
					v232 = 0.02 * (v231 * v231 * (3 - v231 * 2))
					v233 = v_u_7((v179 - 249) / 24, 0, 1)
					v229.ImageTransparency = v230 + v232 * (1 - v233 * v233 * (3 - v233 * 2))
				end
				if v183 then
					v_u_165(p167, p167.fx, v_u_5.FX, v184, 2, v220, v221, v209, v198)
				else
					p167.fx.Visible = false
				end
			else
				v_u_2.Reset(p167)
				p167.punch.trail.Visible = false
				p167.punch.spark.Visible = false
				p167.dragon.Visible = false
				p167.fx.Visible = false
			end
			if v184 then
				v234 = v184[12] + (v172 < 0 and (v184[14] or 0) or 0)
				v_u_48(p168, v184[11] < 0 and 12 or v184[11], v210 - p168.x + (v234 - 261) * v209, v211 - p168.y + (v184[13] - 410) * v198, v184[14] * v197, v184[15] * v198, v172 < 0)
				if v181 and (v188 and (v188.data.boss and (v188.vitalsY and (v176.lane and (v179 >= 58 and v179 < 480))))) then
					v188.healthFrame.Position = UDim2.fromOffset(v176.lane, v188.vitalsY)
					v188.vitalsX = nil
				end
				p168.frame.ZIndex = v181 and 132 or 116
				p168.healthFrame.Visible = false
				p168.shadow.Visible = false
			end
		else
			v235 = v_u_7((v179 - 76) / 30, 0, 1)
			v236 = v235 * v235 * (3 - v235 * 2)
			v237 = v_u_7((v179 - 296) / 36, 0, 1)
			v199 = v236 * (1 - v237 * v237 * (3 - v237 * 2))
			v200 = v176.lane or v176.x
			v201 = v176.height or v176.y
			if v181 then
				v202 = v200 - v186
				v198 = v197 + (v_u_7(math.abs(v202) / 460, 0.84, 1.14) - v197) * v199
				v197 = v198
			end
			if v181 then
				v203 = v_u_7((v179 - 231) / 110, 0, 1)
				v204 = 721 + 48 * (v203 * v203 * (3 - v203 * 2))
				v205 = v_u_7((v179 - 340) / 10, 0, 1)
				v206 = v204 + 7 * (v205 * v205 * (3 - v205 * 2))
				v207 = v_u_7((v179 - 334) / 26, 0, 1)
				v208 = v206 + 7 * (v207 * v207 * (3 - v207 * 2)) or 715
			else
				v208 = 715
			end
			v209 = v197 * v172
			v210 = v186 + (v200 - v186 - (v208 - 261) * v209) * v199
			v211 = v187 + (v201 - v187 + v198 * 84) * v199
			if v181 and v179 > 359 then
				v212 = v_u_7((v179 - 359) / 4, 0, 1)
				v213 = v212 * v212 * (3 - v212 * 2)
				v214 = v_u_7((v179 - 425) / 47, 0, 1)
				v215 = v213 * (1 - v214 * v214 * (3 - v214 * 2))
				v216 = v_u_7((v179 - 361) / 17, 0, 1)
				v217 = v208 + 45 * (v216 * v216 * (3 - v216 * 2))
				v218 = v_u_7((v179 - 423) / 59, 0, 1)
				v219 = v217 - 107 * (v218 * v218 * (3 - v218 * 2))
				v220 = v210 + (v176.x - (v219 - 261) * v209 - v210) * v215
				v221 = v211 + (v176.y + v198 * 82 - v211) * v215
			else
				v221 = v211
				v220 = v210
			end
			if p169 then
				if v181 then
					v_u_165(p167, p167.dragon, v_u_5.Dragon, v180.dragon[v185], 1, v210, v211, v209, v198)
				else
					v222 = 0
					if v184 then
						v_u_3.Wind(p167.punch.rear, v179, v210 + (v184[16] - 261) * v209, v211 + (v184[17] - 410) * v198, v172)
					else
						p167.punch.trail.Visible = false
					end
					if v176.contact and v184 then
						v223 = v170 - v176.contact
						if not v176.hx then
							if v223 >= 0 and v223 < 0.15 then
								v223 = math.min(v223, 0.043)
							end
							v224 = v_u_145(v182, (v176.contact - v176.at) * 60)
							v176.hx = v210 + (v224[16] - 261) * v209
							v176.hy = v211 + (v224[17] - 410) * v198
						end
						v222 = v_u_3.Palm(p167.punch.fore, v176.beat, v223, v176.hx, v176.hy, v172)
					else
						p167.punch.spark.Visible = false
					end
					v_u_2.Palm(p167, v170, v172, v185, v186, v187, v176.x, v176.y, v179, v222)
					v225 = v_u_7((v179 - 92) / 14, 0, 1)
					v226 = v225 * v225 * (3 - v225 * 2)
					v227 = v_u_7((v179 - 170) / 16, 0, 1)
					v228 = v226 * (1 - v227 * v227 * (3 - v227 * 2))
					v229 = p167.fx
					v230 = 0.41 + v228 * (0.17 - math.abs(v222) * 0.12)
					v231 = v_u_7((v179 - 218) / 8, 0, 1)
					v232 = 0.02 * (v231 * v231 * (3 - v231 * 2))
					v233 = v_u_7((v179 - 249) / 24, 0, 1)
					v229.ImageTransparency = v230 + v232 * (1 - v233 * v233 * (3 - v233 * 2))
				end
				if v183 then
					v_u_165(p167, p167.fx, v_u_5.FX, v184, 2, v220, v221, v209, v198)
				else
					p167.fx.Visible = false
				end
			else
				v_u_2.Reset(p167)
				p167.punch.trail.Visible = false
				p167.punch.spark.Visible = false
				p167.dragon.Visible = false
				p167.fx.Visible = false
			end
			if v184 then
				v234 = v184[12] + (v172 < 0 and (v184[14] or 0) or 0)
				v_u_48(p168, v184[11] < 0 and 12 or v184[11], v210 - p168.x + (v234 - 261) * v209, v211 - p168.y + (v184[13] - 410) * v198, v184[14] * v197, v184[15] * v198, v172 < 0)
				if v181 and (v188 and (v188.data.boss and (v188.vitalsY and (v176.lane and (v179 >= 58 and v179 < 480))))) then
					v188.healthFrame.Position = UDim2.fromOffset(v176.lane, v188.vitalsY)
					v188.vitalsX = nil
				end
				p168.frame.ZIndex = v181 and 132 or 116
				p168.healthFrame.Visible = false
				p168.shadow.Visible = false
			end
		end
	else
		v235 = v_u_7((v179 - 76) / 30, 0, 1)
		v236 = v235 * v235 * (3 - v235 * 2)
		v237 = v_u_7((v179 - 296) / 36, 0, 1)
		v199 = v236 * (1 - v237 * v237 * (3 - v237 * 2))
		v200 = v176.lane or v176.x
		v201 = v176.height or v176.y
		if v181 then
			v202 = v200 - v186
			v198 = v197 + (v_u_7(math.abs(v202) / 460, 0.84, 1.14) - v197) * v199
			v197 = v198
		end
		if v181 then
			v203 = v_u_7((v179 - 231) / 110, 0, 1)
			v204 = 721 + 48 * (v203 * v203 * (3 - v203 * 2))
			v205 = v_u_7((v179 - 340) / 10, 0, 1)
			v206 = v204 + 7 * (v205 * v205 * (3 - v205 * 2))
			v207 = v_u_7((v179 - 334) / 26, 0, 1)
			v208 = v206 + 7 * (v207 * v207 * (3 - v207 * 2)) or 715
		else
			v208 = 715
		end
		v209 = v197 * v172
		v210 = v186 + (v200 - v186 - (v208 - 261) * v209) * v199
		v211 = v187 + (v201 - v187 + v198 * 84) * v199
		if v181 and v179 > 359 then
			v212 = v_u_7((v179 - 359) / 4, 0, 1)
			v213 = v212 * v212 * (3 - v212 * 2)
			v214 = v_u_7((v179 - 425) / 47, 0, 1)
			v215 = v213 * (1 - v214 * v214 * (3 - v214 * 2))
			v216 = v_u_7((v179 - 361) / 17, 0, 1)
			v217 = v208 + 45 * (v216 * v216 * (3 - v216 * 2))
			v218 = v_u_7((v179 - 423) / 59, 0, 1)
			v219 = v217 - 107 * (v218 * v218 * (3 - v218 * 2))
			v220 = v210 + (v176.x - (v219 - 261) * v209 - v210) * v215
			v221 = v211 + (v176.y + v198 * 82 - v211) * v215
		else
			v221 = v211
			v220 = v210
		end
		if p169 then
			if v181 then
				v_u_165(p167, p167.dragon, v_u_5.Dragon, v180.dragon[v185], 1, v210, v211, v209, v198)
			else
				v222 = 0
				if v184 then
					v_u_3.Wind(p167.punch.rear, v179, v210 + (v184[16] - 261) * v209, v211 + (v184[17] - 410) * v198, v172)
				else
					p167.punch.trail.Visible = false
				end
				if v176.contact and v184 then
					v223 = v170 - v176.contact
					if not v176.hx then
						if v223 >= 0 and v223 < 0.15 then
							v223 = math.min(v223, 0.043)
						end
						v224 = v_u_145(v182, (v176.contact - v176.at) * 60)
						v176.hx = v210 + (v224[16] - 261) * v209
						v176.hy = v211 + (v224[17] - 410) * v198
					end
					v222 = v_u_3.Palm(p167.punch.fore, v176.beat, v223, v176.hx, v176.hy, v172)
				else
					p167.punch.spark.Visible = false
				end
				v_u_2.Palm(p167, v170, v172, v185, v186, v187, v176.x, v176.y, v179, v222)
				v225 = v_u_7((v179 - 92) / 14, 0, 1)
				v226 = v225 * v225 * (3 - v225 * 2)
				v227 = v_u_7((v179 - 170) / 16, 0, 1)
				v228 = v226 * (1 - v227 * v227 * (3 - v227 * 2))
				v229 = p167.fx
				v230 = 0.41 + v228 * (0.17 - math.abs(v222) * 0.12)
				v231 = v_u_7((v179 - 218) / 8, 0, 1)
				v232 = 0.02 * (v231 * v231 * (3 - v231 * 2))
				v233 = v_u_7((v179 - 249) / 24, 0, 1)
				v229.ImageTransparency = v230 + v232 * (1 - v233 * v233 * (3 - v233 * 2))
			end
			if v183 then
				v_u_165(p167, p167.fx, v_u_5.FX, v184, 2, v220, v221, v209, v198)
			else
				p167.fx.Visible = false
			end
		else
			v_u_2.Reset(p167)
			p167.punch.trail.Visible = false
			p167.punch.spark.Visible = false
			p167.dragon.Visible = false
			p167.fx.Visible = false
		end
		if v184 then
			v234 = v184[12] + (v172 < 0 and (v184[14] or 0) or 0)
			v_u_48(p168, v184[11] < 0 and 12 or v184[11], v210 - p168.x + (v234 - 261) * v209, v211 - p168.y + (v184[13] - 410) * v198, v184[14] * v197, v184[15] * v198, v172 < 0)
			if v181 and (v188 and (v188.data.boss and (v188.vitalsY and (v176.lane and (v179 >= 58 and v179 < 480))))) then
				v188.healthFrame.Position = UDim2.fromOffset(v176.lane, v188.vitalsY)
				v188.vitalsX = nil
			end
			p168.frame.ZIndex = v181 and 132 or 116
			p168.healthFrame.Visible = false
			p168.shadow.Visible = false
		end
		return
	end
end
function v1.Update(p242, p243) -- name: Update
	-- upvalues: (copy) v_u_241, (copy) v_u_4
	if p242.zephyr then
		for v244, v245 in pairs(p242.zephyr) do
			local v246 = p242.views[v244]
			if v246 and v246.data.key == "zephyr" then
				v_u_241(p242, v245, v246, p243)
			else
				v_u_4.Clear(v245)
				v245.dragon:Destroy()
				v245.fx:Destroy()
				v245.bin:Destroy()
				v245.voices:Destroy()
				p242.zephyr[v244] = nil
			end
		end
	end
end
return table.freeze(v1)
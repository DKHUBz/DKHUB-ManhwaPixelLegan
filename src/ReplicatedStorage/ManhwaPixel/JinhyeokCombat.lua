-- Path : ReplicatedStorage.ManhwaPixel.JinhyeokCombat
local v_u_1 = require(script.Parent.JinhyeokAssets)
local v_u_2 = require(script.Parent.JinhyeokActor)
local v_u_3 = require(script.Parent.JinhyeokMotion)
local v_u_4 = require(script.Parent.JinhyeokSpells)
local v_u_5 = require(script.Parent.JinhyeokAudio)
local v6 = {}
local v_u_7 = math.round
local v_u_8 = math.clamp
local v_u_9 = math.floor
local v_u_10 = Vector2.new(0.5, 0.5)
local function v_u_24(p11, p12, p13, p14, p15, p16) -- name: place
	-- upvalues: (copy) v_u_1, (copy) v_u_7
	local v17 = v_u_1.Actor[p12[1]]
	local v18 = p12[2]
	local v19 = p12[3]
	local v20 = p12[4]
	local v21 = p12[5]
	if p11.Image ~= v17 then
		p11.Image = v17
	end
	local v22 = Vector2.new
	if p16 then
		v18 = v18 + v20 or v18
	end
	p11.ImageRectOffset = v22(v18, v19)
	local v23 = Vector2.new
	if p16 then
		v20 = -v20 or v20
	end
	p11.ImageRectSize = v23(v20, v21)
	p11.Position = UDim2.fromOffset(v_u_7(p13 + (p12[6] + p12[4] * 0.5) * p15 * (p16 and -1 or 1)), (v_u_7(p14 + (p12[7] + p12[5] * 0.5) * p15)))
	p11.Size = UDim2.fromOffset(v_u_7(p12[4] * p15), (v_u_7(p12[5] * p15)))
	p11.Visible = true
end
function v6.Portrait(p_u_25, p26, p27) -- name: Portrait
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_10, (copy) v_u_9, (copy) v_u_24
	local v_u_28 = p_u_25:GetAttribute("BoxSize")
	local v29 = p_u_25:GetAttribute("PortraitCrop")
	if v_u_28 then
		p_u_25.Size = UDim2.fromOffset(v_u_28, v_u_28)
		p_u_25.Position = UDim2.fromOffset(p_u_25:GetAttribute("BoxX"), p_u_25:GetAttribute("BoxY"))
	end
	local v30 = (p26 and v_u_2.showcase.awake or v_u_2.showcase.normal)[v29 and "bust" or "full"]
	local v_u_31 = p26 and "JinhyeokAwake" or "JinhyeokNormal"
	p_u_25:SetAttribute("PortraitArt", v_u_31)
	p_u_25:SetAttribute("PortraitMode", v29 and "bust" or "full")
	p_u_25:SetAttribute("SpriteFrame", nil)
	local v32 = v_u_1.Actor[v30[1]]
	local v33 = v30[2]
	local v34 = v30[3]
	local v35 = v30[4]
	local v36 = v30[5]
	if p_u_25.Image ~= v32 then
		p_u_25.Image = v32
	end
	p_u_25.ImageRectOffset = Vector2.new(v33, v34)
	p_u_25.ImageRectSize = Vector2.new(v35, v36)
	if not p27 or (not p26 or (not v_u_28 or (v29 or not p_u_25.Parent))) then
		return p_u_25
	end
	local v37 = p_u_25.Parent
	local v38 = p_u_25.ZIndex
	local v_u_39 = Instance.new("ImageLabel")
	v_u_39.Name = "JinhyeokPortraitAura"
	v_u_39.Visible = false
	v_u_39.AnchorPoint = v_u_10
	v_u_39.BackgroundTransparency = 1
	v_u_39.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_39.ScaleType = Enum.ScaleType.Stretch
	v_u_39.ZIndex = v38
	v_u_39.Parent = v37
	local v_u_40 = p_u_25.ZIndex
	p_u_25.ZIndex = v_u_40 + 1
	local v_u_41 = p_u_25.Destroying:Once(function()
		-- upvalues: (copy) v_u_39
		v_u_39:Destroy()
	end)
	task.spawn(function()
		-- upvalues: (copy) p_u_25, (copy) v_u_39, (copy) v_u_31, (ref) v_u_2, (ref) v_u_9, (ref) v_u_24, (copy) v_u_28, (copy) v_u_40, (copy) v_u_41
		local v42 = os.clock()
		while p_u_25.Parent and (p_u_25.Parent == v_u_39.Parent and p_u_25:GetAttribute("PortraitArt") == v_u_31) do
			local v43 = v_u_9((os.clock() - v42) % 4 * v_u_2.aura.fps) + 1
			v_u_24(v_u_39, v_u_2.aura.frames[v43], p_u_25.Position.X.Offset + v_u_28 * 0.5, p_u_25.Position.Y.Offset + v_u_28 * 478 / 508, v_u_28 * 466 / 508 / 140, false)
			local v44 = v_u_39
			local v45 = p_u_25.Visible and p_u_25.IsLoaded
			if v45 then
				if p_u_25.ImageColor3 == Color3.new(0, 0, 0) then
					v45 = false
				else
					v45 = p_u_25.ImageTransparency < 0.98
				end
			end
			v44.Visible = v45
			v_u_39.ImageTransparency = p_u_25.ImageTransparency
			task.wait(1 / v_u_2.aura.fps)
		end
		if p_u_25.Parent and p_u_25.ZIndex == v_u_40 + 1 then
			p_u_25.ZIndex = v_u_40
		end
		v_u_41:Disconnect()
		v_u_39:Destroy()
	end)
	return p_u_25
end
local function v_u_67(p46, p47) -- name: ensure
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_10
	p46.jinhyeok = p46.jinhyeok or {}
	local v48 = p46.jinhyeok[p47.id]
	if v48 then
		return v48
	end
	local v49 = {}
	for v50 = 1, 4 do
		local v51 = v50 + (p47.awake and 4 or 0)
		local v52 = v_u_5[v51]
		local v53 = Instance.new("AudioPlayer")
		v53.Name = "JinhyeokV02_" .. p47.id .. "_" .. v51
		v53.Volume = 0
		v53.Asset = v_u_1.Sound
		v53.PlaybackRegion = NumberRange.new(v52.start, v52.start + v52.duration)
		v53.TimePosition = v52.start
		v53.Parent = p46.c.audio.root
		local v54 = Instance.new("Wire")
		v54.SourceInstance = v53
		v54.TargetInstance = p46.c.audio.master
		v54.Parent = v53
		v49[v51] = v53
	end
	local v55 = {
		["voices"] = v49
	}
	local v56 = p46.ground
	local v57 = "Aura_" .. p47.id
	local v58 = Instance.new("ImageLabel")
	v58.Name = "Jinhyeok" .. v57
	v58.Visible = false
	v58.AnchorPoint = v_u_10
	v58.BackgroundTransparency = 1
	v58.ResampleMode = Enum.ResamplerMode.Pixelated
	v58.ScaleType = Enum.ScaleType.Stretch
	v58.ZIndex = 26
	v58.Parent = v56
	v55.back = v58
	local v59 = p46.effects
	local v60 = "Rim_" .. p47.id
	local v61 = Instance.new("ImageLabel")
	v61.Name = "Jinhyeok" .. v60
	v61.Visible = false
	v61.AnchorPoint = v_u_10
	v61.BackgroundTransparency = 1
	v61.ResampleMode = Enum.ResamplerMode.Pixelated
	v61.ScaleType = Enum.ScaleType.Stretch
	v61.ZIndex = 90
	v61.Parent = v59
	v55.front = v61
	v55.pins = {}
	v55.fx = {}
	for v62 = 1, 3 do
		local v63 = v55.fx
		local v64 = p46.effects
		local v65 = "Fx" .. v62 .. "_" .. p47.id
		local v66 = Instance.new("ImageLabel")
		v66.Name = "Jinhyeok" .. v65
		v66.Visible = false
		v66.AnchorPoint = v_u_10
		v66.BackgroundTransparency = 1
		v66.ResampleMode = Enum.ResamplerMode.Pixelated
		v66.ScaleType = Enum.ScaleType.Stretch
		v66.ZIndex = 95
		v66.Parent = v64
		v63[v62] = v66
	end
	p46.jinhyeok[p47.id] = v55
	return v55
end
local function v_u_96(p68, p69, p70, p71, p72, p73) -- name: warm
	-- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_4, (copy) v_u_10
	local v74 = p71 and (p72 * 1000 + v_u_9(p73 / 6) + (p70 and 10000 or 0) or -1) or -1
	if p69.key ~= v74 then
		p69.key = v74
		local v75 = {
			[v_u_1.Actor[1]] = true
		}
		if p71 then
			if p70 then
				for v76 = 3, #v_u_1.Actor do
					v75[v_u_1.Actor[v76]] = true
				end
			end
			local v77 = p70 and 2 or 0
			v75[v_u_1.Dagger[v77 + 1]] = true
			v75[v_u_1.Dagger[v77 + 2]] = true
			if p72 > 0 then
				local v78 = p73 + 42
				local v79 = v_u_4[p72].frames
				local v80 = #v79
				for v81 = p73, math.min(v78, v80) do
					local v82 = v79[v81]
					if not v82 then
						continue
					end
					v75[v_u_1.Spell[v82[1]]] = true
				end
			end
			if p72 == 0 or #v_u_4[p72].frames - 36 <= p73 then
				local v83 = v_u_4[v77 + 1].frames
				local v84 = #v83
				for v85 = 1, math.min(52, v84) do
					local v86 = v83[v85]
					if not v86 then
						continue
					end
					v75[v_u_1.Spell[v86[1]]] = true
				end
				local v87 = v_u_4[v77 + 2].frames
				local v88 = #v87
				for v89 = 1, math.min(52, v88) do
					local v90 = v87[v89]
					if not v90 then
						continue
					end
					v75[v_u_1.Spell[v90[1]]] = true
				end
			end
		end
		for v91, v92 in p69.pins do
			if v75[v91] then
				continue
			end
			v92:Destroy()
			p69.pins[v91] = nil
		end
		for v93 in v75 do
			if p69.pins[v93] then
				continue
			end
			local v94 = p68.ground
			local v95 = Instance.new("ImageLabel")
			v95.Name = "JinhyeokPage"
			v95.Visible = false
			v95.AnchorPoint = v_u_10
			v95.BackgroundTransparency = 1
			v95.ResampleMode = Enum.ResamplerMode.Pixelated
			v95.ScaleType = Enum.ScaleType.Stretch
			v95.ZIndex = 1
			v95.Parent = v94
			v95.ImageRectSize = Vector2.new(64, 64)
			v95.Size = UDim2.fromOffset(1, 1)
			v95.Position = UDim2.fromOffset(2, 2)
			v95.ImageTransparency = 0.99
			v95.Image = v93
			v95.Visible = true
			p69.pins[v93] = v95
		end
	end
end
function v6.Prime(p97, p98) -- name: Prime
	-- upvalues: (copy) v_u_96, (copy) v_u_67
	for _, v99 in p98 do
		if v99.key ~= "jinhyeok" then
			continue
		end
		v_u_96(p97, v_u_67(p97, v99), v99.awake, p97.c.p.settings.fx, 0, 1)
	end
end
function v6.Clear(p100) -- name: Clear
	-- upvalues: (copy) v_u_5
	if p100.jinhyeok then
		for _, v101 in p100.jinhyeok do
			if v101.current then
				local v102 = v101.voices[v101.current]
				v102:Stop()
				v102.TimePosition = v_u_5[v101.current].start
				v101.current = nil
			end
			for _, v103 in v101.voices do
				v103:Destroy()
			end
			for _, v104 in v101.pins do
				v104:Destroy()
			end
			for _, v105 in v101.fx do
				v105:Destroy()
			end
			v101.back:Destroy()
			v101.front:Destroy()
		end
		p100.jinhyeok = nil
	end
end
local function v_u_118(p106, p107, p108, p109) -- name: play
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v110 = p107.voices[p108]
	local v111 = p106.c.b
	local v112 = p106.c.audio
	local v113 = v_u_5[p108]
	if v110 and (v110.IsReady and (not v112.muted and (v112.volume > 0 and (p106.c.p.settings.sfx and (not v111.paused and (not v111.choice and (not v111.rescueLeft and (not v111.done and (p109 >= 0 and v113.duration - 0.04 > p109))))))))) then
		if p107.current ~= p108 then
			if p107.current then
				local v114 = p107.voices[p107.current]
				v114:Stop()
				v114.TimePosition = v_u_5[p107.current].start
				p107.current = nil
			end
			p107.current = p108
		end
		v110.PlaybackSpeed = v_u_8(v111.speed or 1, 0.1, 3)
		v110.Volume = v_u_8(v112.volume * ((p108 - 1) % 4 < 2 and 0.085 or 0.1), 0, 1)
		if v110.IsPlaying then
			local v115 = v110.TimePosition - v113.start - p109
			if math.abs(v115) > 0.145 and p109 - p107.seek > 0.3 then
				v110.TimePosition = v113.start + p109
				p107.seek = p109
			end
		else
			local v116 = v110.TimePosition - v113.start - p109
			if math.abs(v116) > 0.035 then
				v110.TimePosition = v113.start + p109
			end
			v110:Play()
			p107.seek = p109
		end
	else
		if p107.current then
			local v117 = p107.voices[p107.current]
			v117:Stop()
			v117.TimePosition = v_u_5[p107.current].start
			p107.current = nil
		end
		return
	end
end
function v6.Event(p119, p120, p121) -- name: Event
	-- upvalues: (copy) v_u_67, (copy) v_u_5
	local v122 = p120.kind
	if v122 == "ud1_contact" then
		local v123 = p119.jinhyeok
		if v123 then
			v123 = p119.jinhyeok[p121.id]
		end
		if v123 then
			v123 = v123.cast
		end
		if v123 then
			local v124 = v123.at - p120.castAt
			if math.abs(v124) < 0.02 then
				v123.target = p120.t
				if p119.c.p.settings.fx and p119.c.p.settings.shake then
					p119.shakeAt = p119.clock
					p119.shakePower = p120.ultimate and 6 or 3
				end
			end
		end
		return true
	end
	if v122 ~= "attack" and (v122 ~= "ud1_skill" and v122 ~= "special") then
		return false
	end
	local v125 = v_u_67(p119, p121)
	local v126 = v122 == "special" and 4 or (v122 == "ud1_skill" and 3 or ((p121.attackCount or 1) % 3 == 2 and 2 or 1))
	if v125.current then
		local v127 = v125.voices[v125.current]
		v127:Stop()
		v127.TimePosition = v_u_5[v125.current].start
		v125.current = nil
	end
	for _, v128 in v125.fx do
		v128.Visible = false
	end
	v125.cast = {
		["j"] = v126,
		["idx"] = v126 + (p121.awake and 4 or 0),
		["at"] = p120.castAt or p120.time,
		["target"] = p120.t
	}
	if p119.c.p.settings.fx and v126 > 2 then
		p119:AbilityName(p121, p120.name)
		if v126 == 4 then
			p119:FocusStage(p120.time, 3.35)
		end
	end
	return true
end
local function v_u_143(p129, p130, p131) -- name: pose
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_9, (copy) v_u_4
	local v132 = p129.clock
	local v133 = p130.cast
	if v133 and (p129.c.b.choice or (v133.at + v_u_5[v133.idx].duration <= v132 or (v132 < v133.at - 0.2 or p131.hp <= 0))) then
		p130.cast = nil
		v133 = nil
	end
	if not v133 then
		if not p131.awake then
			return "idle"
		end
		local v134 = v132 * 2 * 3.141592653589793
		return math.sin(v134) > 0.12 and "wind" or "aura"
	end
	local v135 = v132 - v133.at
	local v136 = math.max(0, v135)
	if v133.j <= 2 then
		local v137 = v133.j + (p131.awake and 2 or 0)
		v133.basic = v137
		local v138 = v_u_3.basics[v137]
		local v139 = v_u_9(v136 * 20 + 0.00001) + 1
		v133.cell = v138[math.min(24, v139)]
		return v133.cell[1]
	end
	local v140 = v133.j - 2 + (p131.awake and 2 or 0)
	v133.track = v140
	local v141 = #v_u_3.casts[v140]
	local v142 = v_u_9(v136 * v_u_4[v140].fps + 0.00001) + 1
	v133.frame = math.min(v141, v142)
	v133.move = v_u_3.casts[v140][v133.frame]
	return v133.move[1]
end
function v6.Position(p144, p145, p146, p147, p148) -- name: Position
	-- upvalues: (copy) v_u_67, (copy) v_u_143, (copy) v_u_8
	local v149 = v_u_67(p144, p146)
	p145.jinPose = v_u_143(p144, v149, p146)
	local v150 = v149.cast
	if not v150 then
		return p147, p148, 0
	end
	v150.x = p147
	v150.y = p148
	local v151 = p146.side == 2 and -1 or 1
	local v152 = p144.views[v150.target]
	if v152 and (v152.x and not v152.retire) then
		local v153 = v152.x
		local v154 = v152.y
		v150.tx = v153
		v150.ty = v154
	elseif not v150.tx then
		local v155, v156 = p144:Point(v150.target, true)
		v150.tx = v155
		v150.ty = v156
	end
	local v157 = v151 * (v150.tx - p147)
	local v158 = math.max(75, v157)
	local v159 = v150.ty - p148
	if v150.j <= 2 then
		local v160 = p144.clock - v150.at
		local v161 = v_u_8((v160 - 0.2) / 0.32, 0, 1)
		local v162 = v161 * v161 * (3 - v161 * 2)
		local v163 = v_u_8((v160 - 0.68) / 0.38, 0, 1)
		local v164 = v162 * (1 - v163 * v163 * (3 - v163 * 2))
		local v165 = v150.j == 2 and (p146.awake and 13 or 46) or 4
		local v166 = 3.141592653589793 * v_u_8((v160 - 0.23) / 0.52, 0, 1)
		local v167 = v165 * math.sin(v166)
		local v168 = (v158 - (p146.awake and 88 or 92) * 1.1) * v164
		local v169 = v_u_8((v160 - 0.04) / 0.13, 0, 1)
		local v170 = 13 * (v169 * v169 * (3 - v169 * 2))
		local v171 = v_u_8((v160 - 0.2) / 0.14999999999999997, 0, 1)
		return p147 + v151 * (v168 - v170 * (1 - v171 * v171 * (3 - v171 * 2))), p148 + v159 * v164 - v167, -v167
	end
	local v172 = v158 * v158 + v159 * v159
	local v173 = math.sqrt(v172)
	v150.distance = v173
	local v174 = v173 / 280
	v150.scale = math.min(1.1, v174)
	local v175 = v158 / v173
	local v176 = v159 / v173
	v150.cos = v175
	v150.sin = v176
	v150.left = 260
	v150.right = 371
	if v150.track == 1 then
		v150.left = 205
		v150.right = 285
	elseif v150.track == 2 then
		v150.left = 236
		v150.right = 402
	elseif v150.track == 3 then
		v150.left = 215
		v150.right = 329
	end
	local v177 = 148 + v150.move[2]
	local v178 = v150.left
	local v179 = v150.right
	local v180 = v150.scale
	local v181
	if v177 <= v178 then
		v181 = (v177 - 148) * v180
	elseif v179 <= v177 then
		v181 = v150.distance + (v177 - 470) * v180
	else
		local v182 = (v178 - 148) * v180
		v181 = v182 + (v177 - v178) / (v179 - v178) * (v150.distance + (v179 - 470) * v180 - v182)
	end
	local v183 = v150.move[3] * 1.1
	return p147 + v151 * v181 * v150.cos, p148 + v181 * v150.sin + v183, v183
end
function v6.Actor(p184, p185) -- name: Actor
	-- upvalues: (copy) v_u_2, (copy) v_u_10, (copy) v_u_24
	local v186 = v_u_2.poses[p184.jinPose or (p185.awake and "aura" or "idle")]
	local v187 = p184.image
	v187.AnchorPoint = v_u_10
	v187.ScaleType = Enum.ScaleType.Stretch
	v187.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_24(v187, v186, 85, 180, 1.1, p185.side == 2)
	p184.bodyHeight = 154
end
local function v_u_233(p188, p_u_189, p_u_190) -- name: drawSpell
	-- upvalues: (copy) v_u_4, (copy) v_u_7, (copy) v_u_8, (copy) v_u_1
	local v_u_191 = v_u_4[p_u_189.track].frames[p_u_189.frame]
	if v_u_191 then
		local v192 = v_u_8(v_u_7((p_u_189.left - v_u_191[6]) * v_u_191[4] / v_u_191[8]), 0, v_u_191[4])
		local v193 = v_u_8(v_u_7((p_u_189.right - v_u_191[6]) * v_u_191[4] / v_u_191[8]), 0, v_u_191[4])
		local v_u_194 = p_u_190 and -1 or 1
		local v_u_195 = (v_u_191[7] + v_u_191[9] * 0.5 - 281) * p_u_189.scale
		local v196 = p_u_189.sin
		local v197 = p_u_189.cos
		local v198 = math.atan2(v196, v197)
		local v_u_199 = math.deg(v198) * v_u_194
		local function v231(p200, p201, p202) -- name: segment
			-- upvalues: (copy) p_u_189, (copy) v_u_191, (ref) v_u_1, (copy) p_u_190, (copy) v_u_194, (copy) v_u_195, (ref) v_u_7, (copy) v_u_199
			if p202 <= p201 then
				p200.Visible = false
			else
				local v203 = p_u_189
				local v204 = v_u_191[6] + v_u_191[8] * p201 / v_u_191[4]
				local v205 = v203.left
				local v206 = v203.right
				local v207 = v203.scale
				local v208
				if v204 <= v205 then
					v208 = (v204 - 148) * v207
				elseif v206 <= v204 then
					v208 = v203.distance + (v204 - 470) * v207
				else
					local v209 = (v205 - 148) * v207
					v208 = v209 + (v204 - v205) / (v206 - v205) * (v203.distance + (v206 - 470) * v207 - v209)
				end
				local v210 = p_u_189
				local v211 = v_u_191[6] + v_u_191[8] * p202 / v_u_191[4]
				local v212 = v210.left
				local v213 = v210.right
				local v214 = v210.scale
				local v215
				if v211 <= v212 then
					v215 = (v211 - 148) * v214
				elseif v213 <= v211 then
					v215 = v210.distance + (v211 - 470) * v214
				else
					local v216 = (v212 - 148) * v214
					v215 = v216 + (v211 - v212) / (v213 - v212) * (v210.distance + (v213 - 470) * v214 - v216)
				end
				local v217 = (v208 + v215) * 0.5
				local v218 = v_u_1.Spell[v_u_191[1]]
				local v219 = v_u_191[2] + p201
				local v220 = v_u_191[3]
				local v221 = p202 - p201
				local v222 = v_u_191[5]
				local v223 = p_u_190
				if p200.Image ~= v218 then
					p200.Image = v218
				end
				local v224 = Vector2.new
				if v223 then
					v219 = v219 + v221 or v219
				end
				p200.ImageRectOffset = v224(v219, v220)
				local v225 = Vector2.new
				if v223 then
					v221 = -v221 or v221
				end
				p200.ImageRectSize = v225(v221, v222)
				p200.Position = UDim2.fromOffset(v_u_7(p_u_189.x + v_u_194 * (v217 * p_u_189.cos - v_u_195 * p_u_189.sin)), (v_u_7(p_u_189.y + v217 * p_u_189.sin + v_u_195 * p_u_189.cos)))
				local v226 = UDim2.fromOffset
				local v227 = v215 - v208
				local v228 = math.ceil(v227) + 1
				local v229 = math.max(1, v228)
				local v230 = v_u_7(v_u_191[9] * p_u_189.scale)
				p200.Size = v226(v229, (math.max(1, v230)))
				p200.Rotation = v_u_199
				p200.Visible = true
			end
		end
		v231(p188.fx[1], 0, v192)
		v231(p188.fx[2], v192, v193)
		v231(p188.fx[3], v193, v_u_191[4])
	else
		for _, v232 in p188.fx do
			v232.Visible = false
		end
	end
end
local function v_u_257(p234, p235, p236, p237) -- name: draw
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_9, (copy) v_u_1, (copy) v_u_24, (copy) v_u_96, (copy) v_u_118, (copy) v_u_7, (copy) v_u_233
	local v238 = p234.clock
	local v239 = p234.c.b
	if p236 and (p236.x and (p236.data.key == "jinhyeok" and (not p236.retire and (p236.frame.Visible and (p236.data.hp > 0 and (not v239.done or v239.time + 0.74 > v238)))))) then
		local v240 = p236.data.side == 2
		local v241 = p236.data.awake
		local v242 = p235.cast
		if p237 and v241 then
			local v243 = v_u_9(v238 % 4 * v_u_2.aura.fps) + 1
			local v244 = p235.pins[v_u_1.Actor[v_u_2.aura.frames[v243][1]]]
			local v245 = p235.pins[v_u_1.Actor[v_u_2.aura.front[v243][1]]]
			if p235.auraFrame and (p235.back.IsLoaded and p235.front.IsLoaded) and (v244 and not v244.IsLoaded or v245 and not v245.IsLoaded) then
				v243 = p235.auraFrame
			end
			p235.auraFrame = v243
			v_u_24(p235.back, v_u_2.aura.frames[v243], p236.x, p236.y, 1.1, v240)
			v_u_24(p235.front, v_u_2.aura.front[v243], p236.x, p236.y, 1.1, v240)
			p235.back.ImageTransparency = 0
			p235.front.ImageTransparency = 0
		else
			p235.back.Visible = false
			p235.front.Visible = false
			p235.auraFrame = nil
		end
		v_u_96(p234, p235, v241, p237, v242 and (v242.track or 0) or 0, v242 and (v242.frame or 1) or 1)
		if v242 and v242.x then
			v_u_118(p234, p235, v242.idx, v238 - v242.at)
			if p237 then
				if v242.j <= 2 then
					local v246 = v242.cell
					local v247 = p235.fx[1]
					local v248 = v_u_1.Dagger[v242.basic]
					local v249 = v246[2]
					local v250 = v246[3]
					if v247.Image ~= v248 then
						v247.Image = v248
					end
					local v251 = Vector2.new
					if v240 then
						v249 = v249 + 164 or v249
					end
					v247.ImageRectOffset = v251(v249, v250)
					v247.ImageRectSize = Vector2.new(v240 and -164 or 164, 164)
					v247.Size = UDim2.fromOffset(361, 361)
					v247.Position = UDim2.fromOffset(v_u_7(p236.x), (v_u_7(p236.y - 37.400000000000006)))
					v247.Rotation = 0
					v247.Visible = true
					p235.fx[2].Visible = false
					p235.fx[3].Visible = false
				else
					v_u_233(p235, v242, v240)
				end
			else
				for _, v252 in p235.fx do
					v252.Visible = false
				end
				return
			end
		else
			if p235.current then
				local v253 = p235.voices[p235.current]
				v253:Stop()
				v253.TimePosition = v_u_5[p235.current].start
				p235.current = nil
			end
			for _, v254 in p235.fx do
				v254.Visible = false
			end
			return
		end
	else
		p235.cast = nil
		p235.back.Visible = false
		p235.front.Visible = false
		for _, v255 in p235.fx do
			v255.Visible = false
		end
		if p235.current then
			local v256 = p235.voices[p235.current]
			v256:Stop()
			v256.TimePosition = v_u_5[p235.current].start
			p235.current = nil
		end
		return
	end
end
function v6.Update(p258, p259) -- name: Update
	-- upvalues: (copy) v_u_257
	for v260, v261 in p258.jinhyeok do
		v_u_257(p258, v261, p258.views[v260], p259)
	end
end
return table.freeze(v6)
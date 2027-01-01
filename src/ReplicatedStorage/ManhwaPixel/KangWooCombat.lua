-- Path : ReplicatedStorage.ManhwaPixel.KangWooCombat
local v_u_1 = require(script.Parent.SatanFX)
local v_u_2 = require(script.Parent.KangWooAssets)
local v_u_3 = require(script.Parent.KangWooFrames)
local v_u_4 = require(script.Parent.KangWooSpells)
local v5 = {}
local v_u_6 = v_u_3.clips
local v_u_7 = {
	v_u_6.A,
	v_u_6.B,
	v_u_6.Skill,
	v_u_6.Ult
}
local v_u_8 = {
	0,
	1.5,
	3,
	8.25,
	15.5
}
local v_u_9 = {
	0.085,
	0.085,
	0.1,
	0.1,
	0.038
}
local v_u_10 = math.clamp
local v_u_11 = math.round
local v_u_12 = Vector2.new(0.5, 0.5)
local function v_u_17(p13, p14, p15) -- name: layer
	-- upvalues: (copy) v_u_12
	local v16 = Instance.new("ImageLabel")
	v16.Name = p14
	v16.Visible = false
	v16.BackgroundTransparency = 1
	v16.ResampleMode = Enum.ResamplerMode.Pixelated
	v16.ZIndex = p15
	v16.AnchorPoint = v_u_12
	v16.Parent = p13
	return v16
end
local function v_u_35(p18, p19, p20, p21) -- name: cell
	-- upvalues: (copy) v_u_2
	local v22 = p19.grid[1]
	local v23 = p19.grid[2]
	local v24 = p19.sheets[1]
	local v25 = (p20 - 1) / (v22 * v23)
	local v26 = v24 + math.floor(v25)
	local v27 = (p20 - 1) % v22 * p19.stride[1] + p19.inset[1]
	local v28 = (p20 - 1) / v22
	local v29 = math.floor(v28) % v23 * p19.stride[2] + p19.inset[2]
	local v30 = v_u_2.King[v26]
	local v31 = p19.size[1]
	local v32 = p19.size[2]
	if p18.Image ~= v30 then
		p18.Image = v30
	end
	local v33 = Vector2.new
	if p21 then
		v27 = v27 + v31 or v27
	end
	p18.ImageRectOffset = v33(v27, v29)
	local v34 = Vector2.new
	if p21 then
		v31 = -v31 or v31
	end
	p18.ImageRectSize = v34(v31, v32)
end
local function v_u_42(p36, p37, p38) -- name: drawBody
	-- upvalues: (copy) v_u_3, (copy) v_u_35
	local v39 = p36.image
	local v40 = p37.side == 2
	local v41 = v_u_3.body.rect
	v39.AnchorPoint = Vector2.new(v40 and 1 - (180 - v41[1]) / v41[3] or (180 - v41[1]) / v41[3], (341 - v41[2]) / v41[4])
	v39.Position = UDim2.fromOffset(85, 180)
	v39.ResampleMode = Enum.ResamplerMode.Pixelated
	v39.ScaleType = Enum.ScaleType.Stretch
	v39.Size = UDim2.fromOffset(v41[3], v41[4])
	v_u_35(v39, v_u_3.body, p38, v40)
	v39.Visible = true
	p36.bodyHeight = v_u_3.height
end
function v5.Actor(p43, p44) -- name: Actor
	-- upvalues: (copy) v_u_1, (copy) v_u_42
	if p44.look == "kangwoo" then
		return v_u_1.Actor(p43, p44)
	end
	if not p43.kingFrame then
		v_u_42(p43, p44, 1)
	end
end
local function v_u_55(p45, p46, p47, p48, p49, p50, p51) -- name: aura
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_35, (copy) v_u_11
	local v52 = v_u_3.sync[p46]
	if p51 then
		local v53 = v_u_2.King
		local v54 = v52[1] / 9
		p51 = p51[v53[math.ceil(v54) + 12]]
	end
	if not p51 or (p51.IsLoaded or (not p45.IsLoaded or p45.Image == p51.Image)) then
		v_u_35(p45, v_u_3.aura, v52[1], p50)
	end
	p45.Position = UDim2.fromOffset(v_u_11(p47 + (v52[2] + v52[4] * 0.5 - 180) * p49 * (p50 and -1 or 1)), (v_u_11(p48 + (v52[3] + v52[5] * 0.5 - 341) * p49)))
	p45.Size = UDim2.fromOffset(v_u_11(v52[4] * p49), (v_u_11(v52[5] * p49)))
end
function v5.Portrait(p_u_56, p57, p58) -- name: Portrait
	-- upvalues: (copy) v_u_1, (copy) v_u_17, (copy) v_u_3, (copy) v_u_2, (copy) v_u_12, (copy) v_u_55
	if p58 == "kangwoo" then
		return v_u_1.Portrait(p_u_56, p57, v_u_17)
	end
	local v_u_59 = p_u_56:GetAttribute("BoxSize")
	local v60 = p_u_56:GetAttribute("PortraitCrop")
	if v_u_59 then
		p_u_56.Position = UDim2.fromOffset(p_u_56:GetAttribute("BoxX"), p_u_56:GetAttribute("BoxY"))
		p_u_56.Size = UDim2.fromOffset(v_u_59, v_u_59)
	end
	p_u_56:SetAttribute("SpriteFrame", nil)
	p_u_56:SetAttribute("PortraitArt", "KangWoo")
	p_u_56:SetAttribute("PortraitMode", v60 and "bust" or "full")
	local v61 = v60 and v_u_3.showcase.bust or v_u_3.showcase.full
	local v62 = v_u_2.King[v_u_3.showcase.sheet]
	local v63 = v61[1]
	local v64 = v61[2]
	local v65 = v61[3]
	local v66 = v61[4]
	if p_u_56.Image ~= v62 then
		p_u_56.Image = v62
	end
	p_u_56.ImageRectOffset = Vector2.new(v63, v64)
	p_u_56.ImageRectSize = Vector2.new(v65, v66)
	if p57 and (v_u_59 and not v60) then
		local v67 = p_u_56.Parent
		local v68 = p_u_56.ZIndex
		local v_u_69 = Instance.new("ImageLabel")
		v_u_69.Name = "KangWooShowcase"
		v_u_69.Visible = false
		v_u_69.BackgroundTransparency = 1
		v_u_69.ResampleMode = Enum.ResamplerMode.Pixelated
		v_u_69.ZIndex = v68
		v_u_69.AnchorPoint = v_u_12
		v_u_69.Parent = v67
		p_u_56.ZIndex = p_u_56.ZIndex + 1
		local v_u_70 = p_u_56.Destroying:Once(function()
			-- upvalues: (copy) v_u_69
			v_u_69:Destroy()
		end)
		task.spawn(function()
			-- upvalues: (copy) p_u_56, (copy) v_u_69, (ref) v_u_55, (copy) v_u_59, (copy) v_u_70
			local v71 = os.clock()
			while p_u_56.Parent and (v_u_69.Parent and p_u_56:GetAttribute("PortraitArt") == "KangWoo") do
				local v72 = (os.clock() - v71) % 8 * 12
				v_u_55(v_u_69, math.floor(v72) + 1, p_u_56.Position.X.Offset + v_u_59 * 0.5, p_u_56.Position.Y.Offset + v_u_59 * 0.94, v_u_59 / 174, false)
				v_u_69.Visible = p_u_56.Visible
				v_u_69.ImageTransparency = p_u_56.ImageTransparency
				task.wait(0.041666666666666664)
			end
			v_u_70:Disconnect()
			v_u_69:Destroy()
		end)
	end
	return p_u_56
end
local function v_u_77(p73) -- name: release
	for _, v74 in ipairs(p73.voices) do
		v74:Destroy()
	end
	for _, v75 in pairs(p73.pins) do
		v75:Destroy()
	end
	for _, v76 in ipairs(p73.fx) do
		v76:Destroy()
	end
	p73.halo:Destroy()
end
local function v_u_97(p78, p79) -- name: ensure
	-- upvalues: (copy) v_u_77, (copy) v_u_1, (copy) v_u_8, (copy) v_u_2, (copy) v_u_7, (copy) v_u_12
	p78.kangwoo = p78.kangwoo or {}
	local v80 = p79.look == "kangwoo"
	local v81 = p78.kangwoo[p79.id]
	if v81 then
		if v81.satan == v80 then
			return v81
		end
		v_u_77(v81)
		if p78.views[p79.id] then
			p78.views[p79.id].kingFrame = nil
		end
	end
	local v82 = v80 and v_u_1.starts or v_u_8
	local v83 = {}
	for v84, v85 in ipairs(v82) do
		local v86 = Instance.new("AudioPlayer")
		v86.Name = (v80 and "SatanV02_" or "KangWooV07_") .. p79.id .. "_" .. v84
		v86.Volume = 0
		v86.Asset = v80 and v_u_1.sound or v_u_2.Sound
		v86.PlaybackRegion = NumberRange.new(v85, v85 + (v84 == 5 and 1.5 or v_u_7[v84].duration))
		v86.TimePosition = v85
		v86.Parent = p78.c.audio.root
		local v87 = Instance.new("Wire")
		v87.SourceInstance = v86
		v87.TargetInstance = p78.c.audio.master
		v87.Parent = v86
		v83[v84] = v86
	end
	local v88 = {
		["satan"] = v80,
		["offsets"] = v82,
		["voices"] = v83
	}
	local v89 = p78.ground
	local v90 = "KangWooAura_" .. p79.id
	local v91 = Instance.new("ImageLabel")
	v91.Name = v90
	v91.Visible = false
	v91.BackgroundTransparency = 1
	v91.ResampleMode = Enum.ResamplerMode.Pixelated
	v91.ZIndex = 26
	v91.AnchorPoint = v_u_12
	v91.Parent = v89
	v88.halo = v91
	v88.fx = {}
	v88.pins = {}
	v88.entered = p78.clock or 0
	if v80 then
		v88.halo.Name = "SatanAura_" .. p79.id
	end
	for v92 = 1, 3 do
		local v93 = v88.fx
		local v94 = p78.effects
		local v95 = "KangWooFx" .. v92 .. "_" .. p79.id
		local v96 = Instance.new("ImageLabel")
		v96.Name = v95
		v96.Visible = false
		v96.BackgroundTransparency = 1
		v96.ResampleMode = Enum.ResamplerMode.Pixelated
		v96.ZIndex = 95
		v96.AnchorPoint = v_u_12
		v96.Parent = v94
		v93[v92] = v96
	end
	p78.kangwoo[p79.id] = v88
	return v88
end
local function v_u_128(p98, p99, p100, p101, p_u_102) -- name: warm
	-- upvalues: (copy) v_u_1, (copy) v_u_17, (copy) v_u_2, (copy) v_u_3, (copy) v_u_12
	if p99.satan then
		return v_u_1.warm(p98, p99, p_u_102, v_u_17)
	else
		local v103 = p_u_102 and p100 * 1000 + p101 or -1 - p101
		if v103 ~= p99.key then
			p99.key = v103
			local v_u_104 = {}
			local function v114(p105, p106) -- name: prime
				-- upvalues: (copy) v_u_104, (ref) v_u_2, (copy) p_u_102, (ref) v_u_3
				for v107 = p105, p106 do
					local v108 = v_u_104
					local v109 = v_u_2.King
					local v110 = v107 / 25
					v108[v109[math.ceil(v110)]] = true
					if not p_u_102 then
						continue
					end
					local v111 = v_u_104
					local v112 = v_u_2.King
					local v113 = v_u_3.sync[v107][1] / 9
					v111[v112[math.ceil(v113) + 12]] = true
				end
			end
			local v115 = p101 + 30
			v114(p101, (math.min(300, v115)))
			for v116 = 1, 2 do
				local v117 = v_u_2.King
				local v118 = v116 / 25
				v_u_104[v117[math.ceil(v118)]] = true
				if not p_u_102 then
					continue
				end
				local v119 = v_u_2.King
				local v120 = v_u_3.sync[v116][1] / 9
				v_u_104[v119[math.ceil(v120) + 12]] = true
			end
			if p100 == 0 or p100 == 1 then
				v114(97, 136)
			end
			if p100 == 2 or p100 == 0 then
				v114(137, 150)
			end
			if p100 ~= 4 then
				v114(205, 222)
			end
			if p_u_102 then
				for v121, v122 in ipairs(v_u_2.Magic) do
					if v121 ~= 1 and (v121 > 3 or p100 == 4) and (v121 < 4 or p100 ~= 0 and (p100 < 3 and v121 ~= 4)) then
						continue
					end
					v_u_104[v122] = true
				end
			end
			for v123, v124 in pairs(p99.pins) do
				if v_u_104[v123] then
					continue
				end
				v124:Destroy()
				p99.pins[v123] = nil
			end
			for v125 in pairs(v_u_104) do
				if p99.pins[v125] then
					continue
				end
				local v126 = p98.ground
				local v127 = Instance.new("ImageLabel")
				v127.Name = "KangWooPage"
				v127.Visible = false
				v127.BackgroundTransparency = 1
				v127.ResampleMode = Enum.ResamplerMode.Pixelated
				v127.ZIndex = 1
				v127.AnchorPoint = v_u_12
				v127.Parent = v126
				v127.ImageTransparency = 0.99
				v127.ImageRectSize = Vector2.new(64, 64)
				v127.Size = UDim2.fromOffset(1, 1)
				v127.Position = UDim2.fromOffset(2, 2)
				v127.Image = v125
				v127.Visible = true
				p99.pins[v125] = v127
			end
		end
	end
end
function v5.Prime(p129, p130) -- name: Prime
	-- upvalues: (copy) v_u_128, (copy) v_u_97
	for _, v131 in ipairs(p130) do
		if v131.key ~= "kangwoo" then
			continue
		end
		v_u_128(p129, v_u_97(p129, v131), 0, 1, p129.c.p.settings.fx)
	end
end
function v5.Clear(p132) -- name: Clear
	-- upvalues: (copy) v_u_77
	if p132.kangwoo then
		for v133, v134 in pairs(p132.kangwoo) do
			if v134.sounding then
				local v135 = v134.voices[v134.sounding]
				v135:Stop()
				v135.TimePosition = v134.offsets[v134.sounding]
				v134.sounding = nil
			end
			v_u_77(v134)
			if not p132.views[v133] then
				continue
			end
			p132.views[v133].kingFrame = nil
		end
		p132.kangwoo = nil
	end
end
local function v_u_149(p136, p137, p138, p139) -- name: sound
	-- upvalues: (copy) v_u_7, (copy) v_u_10, (copy) v_u_1, (copy) v_u_9
	local v140 = p137.voices[p138]
	local v141 = p136.c.b
	local v142 = p136.c.audio
	local v143 = p138 == 5 and 1.5 or v_u_7[p138].duration
	if v140.IsReady and (not v141.paused and (not v141.choice and (not v141.rescueLeft and (not v141.done and (not v142.muted and (v142.volume > 0 and (p136.c.p.settings.sfx and (p139 >= 0 and v143 - 0.035 > p139)))))))) then
		if p137.sounding ~= p138 then
			if p137.sounding then
				local v144 = p137.voices[p137.sounding]
				v144:Stop()
				v144.TimePosition = p137.offsets[p137.sounding]
				p137.sounding = nil
			end
			p137.sounding = p138
		end
		local v145 = p137.offsets[p138] + p139
		v140.PlaybackSpeed = v_u_10(v141.speed or 1, 0.1, 3)
		v140.Volume = v_u_10(v142.volume * (p137.satan and v_u_1.gain[p138] or v_u_9[p138]), 0, 1)
		if v140.IsPlaying then
			local v146 = v140.TimePosition - v145
			if math.abs(v146) > 0.145 and p139 - p137.seekTime > 0.3 then
				v140.TimePosition = v145
				p137.seekTime = p139
			end
		else
			local v147 = v140.TimePosition - v145
			if math.abs(v147) > 0.034 then
				v140.TimePosition = v145
			end
			v140:Play()
			p137.seekTime = p139
		end
	else
		if p137.sounding then
			local v148 = p137.voices[p137.sounding]
			v148:Stop()
			v148.TimePosition = p137.offsets[p137.sounding]
			p137.sounding = nil
		end
		return
	end
end
function v5.Event(p150, p151, p152) -- name: Event
	-- upvalues: (copy) v_u_97
	local v153 = p151.kind
	if v153 == "ud1_contact" then
		local v154 = p150.kangwoo
		if v154 then
			v154 = p150.kangwoo[p152.id]
		end
		if v154 then
			v154 = v154.cast
		end
		if v154 then
			local v155 = v154.at - p151.castAt
			if math.abs(v155) < 0.02 then
				v154.target = p151.t
				if p150.c.p.settings.shake and p150.c.p.settings.fx then
					p150.shakeAt = p150.clock
					p150.shakePower = p151.beat == 3 and (p151.ultimate and 6 or 4) or 2
				end
			end
		end
		return true
	end
	if v153 ~= "attack" and (v153 ~= "ud1_skill" and v153 ~= "special") then
		return false
	end
	local v156 = v_u_97(p150, p152)
	local v157 = v153 == "special" and 4 or (v153 == "ud1_skill" and 3 or ((p152.attackCount or 1) % 3 == 2 and 2 or 1))
	if v156.sounding then
		local v158 = v156.voices[v156.sounding]
		v158:Stop()
		v158.TimePosition = v156.offsets[v156.sounding]
		v156.sounding = nil
	end
	for _, v159 in ipairs(v156.fx) do
		v159.Visible = false
	end
	v156.entered = nil
	v156.cast = {
		["j"] = v157,
		["at"] = p151.castAt or p151.time,
		["target"] = p151.t
	}
	if p150.c.p.settings.fx and v157 >= 3 then
		local v160
		if v156.satan then
			v160 = v157 == 4 and "GAE BULG" or "BLACK BLADES"
		else
			v160 = p151.name
		end
		p150:AbilityName(p152, v160)
		if v157 == 4 then
			p150:FocusStage(p151.time, 3.2)
		end
	end
	return true
end
local function v_u_224(p161, p162, p_u_163, p164, p165, p_u_166, p_u_167) -- name: draw
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_1, (copy) v_u_11, (copy) v_u_2
	local v168 = p164.j
	if not p_u_163.satan then
		local v169 = v_u_4[v168]
		local v170 = v169.frames
		local v171 = (p165 - v169.start) * v169.fps + 0.00001
		p_u_167 = v170[math.floor(v171) + 1]
	end
	if p_u_167 then
		local v172 = p161.views[p164.target]
		if v172 and (v172.x and not v172.retire) then
			p164.tx = v172.x
			p164.ty = v172.y + (v172.kingLift or 0) - v_u_10((v172.bodyHeight or 152) * 0.49, 54, 106)
		elseif not p164.tx then
			local v173, v174 = p161:Point(p164.target)
			p164.tx = v173
			p164.ty = v174
		end
		local v_u_175 = p_u_166 and -1 or 1
		if not (p_u_163.satan and v_u_1.stationary(p_u_163, p162, p164, p165, p_u_166, p_u_167)) then
			local v_u_176 = p_u_163.satan and 197 or 180
			local v177 = p_u_163.satan and 265 or 266
			local v_u_178 = p162.x
			local v_u_179 = p162.y - (341 - v177)
			local v180 = v_u_175 * (p164.tx - v_u_178)
			local v181 = math.max(136, v180)
			local v182 = p164.ty - v_u_179
			local v183 = v181 * v181 + v182 * v182
			local v_u_184 = math.sqrt(v183)
			local v_u_185 = v181 / v_u_184
			local v_u_186 = v182 / v_u_184
			local v187 = math.atan2(v182, v181)
			local v_u_188 = math.deg(v187) * v_u_175
			local v_u_189 = 254
			local v_u_190 = 468
			if p_u_163.satan then
				v_u_190 = 444
				v_u_189 = 284
			elseif v168 == 3 then
				v_u_190 = 359
				v_u_189 = 248
			elseif v168 == 4 then
				local v191 = v_u_10((p165 - 1.58) / 0.56, 0, 1) * (1 - v_u_10((p165 - 4.98) / 0.55, 0, 1))
				v_u_189 = 255 - v191 * 30
				v_u_190 = 413 - v191 * 116
			end
			local v192 = v_u_184 / 339
			local v_u_193 = math.min(1, v192)
			local v194 = v_u_184 / 300
			local v_u_195 = math.min(1, v194)
			local v196 = v_u_184 / 355
			local v_u_197 = math.min(1, v196)
			local v_u_198 = (p_u_167[7] + p_u_167[9] * 0.5 - v177) * v_u_193
			local function v220(p199, p200, p201) -- name: slice
				-- upvalues: (ref) p_u_167, (ref) v_u_189, (copy) v_u_176, (copy) v_u_195, (ref) v_u_190, (copy) v_u_184, (copy) v_u_197, (copy) p_u_163, (ref) v_u_1, (ref) v_u_2, (copy) p_u_166, (copy) v_u_178, (copy) v_u_175, (copy) v_u_185, (copy) v_u_198, (copy) v_u_186, (ref) v_u_11, (copy) v_u_179, (copy) v_u_193, (copy) v_u_188
				if p201 <= p200 then
					p199.Visible = false
				else
					local v202 = p_u_167[6] + p_u_167[8] * p200 / p_u_167[4]
					local v203
					if v202 <= v_u_189 then
						v203 = (v202 - v_u_176) * v_u_195
					elseif v_u_190 <= v202 then
						v203 = v_u_184 + (v202 - 556) * v_u_197
					else
						local v204 = (v_u_189 - v_u_176) * v_u_195
						v203 = v204 + (v_u_184 + (v_u_190 - 556) * v_u_197 - v204) * (v202 - v_u_189) / (v_u_190 - v_u_189)
					end
					local v205 = p_u_167[6] + p_u_167[8] * p201 / p_u_167[4]
					local v206
					if v205 <= v_u_189 then
						v206 = (v205 - v_u_176) * v_u_195
					elseif v_u_190 <= v205 then
						v206 = v_u_184 + (v205 - 556) * v_u_197
					else
						local v207 = (v_u_189 - v_u_176) * v_u_195
						v206 = v207 + (v_u_184 + (v_u_190 - 556) * v_u_197 - v207) * (v205 - v_u_189) / (v_u_190 - v_u_189)
					end
					local v208 = (v203 + v206) * 0.5
					local v209 = (p_u_163.satan and v_u_1.pages or v_u_2.Magic)[p_u_167[1]]
					local v210 = p_u_167[2] + p200
					local v211 = p_u_167[3]
					local v212 = p201 - p200
					local v213 = p_u_167[5]
					local v214 = p_u_166
					if p199.Image ~= v209 then
						p199.Image = v209
					end
					local v215 = Vector2.new
					if v214 then
						v210 = v210 + v212 or v210
					end
					p199.ImageRectOffset = v215(v210, v211)
					local v216 = Vector2.new
					if v214 then
						v212 = -v212 or v212
					end
					p199.ImageRectSize = v216(v212, v213)
					p199.Position = UDim2.fromOffset(v_u_11(v_u_178 + v_u_175 * (v208 * v_u_185 - v_u_198 * v_u_186)), (v_u_11(v_u_179 + v208 * v_u_186 + v_u_198 * v_u_185)))
					local v217 = UDim2.fromOffset
					local v218 = v206 - v203
					local v219 = math.ceil(v218) + 1
					p199.Size = v217(math.max(1, v219), (v_u_11(p_u_167[9] * v_u_193)))
					p199.Rotation = v_u_188
					p199.Visible = true
				end
			end
			local v221 = v_u_10(v_u_11((v_u_189 - p_u_167[6]) * p_u_167[4] / p_u_167[8]), 0, p_u_167[4])
			local v222 = v_u_10(v_u_11((v_u_190 - p_u_167[6]) * p_u_167[4] / p_u_167[8]), 0, p_u_167[4])
			v220(p_u_163.fx[1], 0, v221)
			v220(p_u_163.fx[2], v221, v222)
			v220(p_u_163.fx[3], v222, p_u_167[4])
		end
	else
		for _, v223 in ipairs(p_u_163.fx) do
			v223.Visible = false
		end
		return
	end
end
local function v_u_259(p225, p226, p227, p228) -- name: step
	-- upvalues: (copy) v_u_7, (copy) v_u_128, (copy) v_u_1, (copy) v_u_224, (copy) v_u_6, (copy) v_u_42, (copy) v_u_55, (copy) v_u_149
	local v229 = p225.clock
	local v230 = p225.c.b
	if not p227 or (not p227.x or (p227.data.key ~= "kangwoo" or (p227.retire or (not p227.frame.Visible or (p227.data.hp <= 0 or v230.done and v230.time + 0.74 <= v229))))) then
		p226.cast = nil
		p226.halo.Visible = false
		for _, v231 in ipairs(p226.fx) do
			v231.Visible = false
		end
		if p226.sounding then
			local v232 = p226.voices[p226.sounding]
			v232:Stop()
			v232.TimePosition = p226.offsets[p226.sounding]
			p226.sounding = nil
		end
		return
	end
	local v233 = p227.data
	local v234 = v233.side == 2
	local v235 = p226.cast
	if v235 and (v230.choice or (v235.at + v_u_7[v235.j].duration <= v229 or v229 < v235.at - 0.2)) then
		p226.idleAt = v235.at + v_u_7[v235.j].duration
		p226.cast = nil
		v235 = nil
	end
	local v236 = v235 and (v235.j or 0) or 0
	local v237, v238, v239, v240, v241, v242, v243, v244, v245
	if v235 then
		local v246 = v229 - v235.at
		v237 = math.max(0, v246)
		if v237 then
			if p226.satan then
				v_u_128(p225, p226, v236, 0, p228)
				v238 = v_u_1.pose(p225, p226, p227, v236, v237, p228, v234)
				if p228 and v235 then
					v_u_224(p225, p227, p226, v235, v237, v234, v238)
				else
					for v255, v256 in ipairs(p226.fx) do
						v256.Visible = false
					end
				end
			else
				v239 = v_u_7[v236] or v_u_6.Idle
				v240 = v239.first
				v241 = v239.count - 1
				v242 = v237 * v239.count / v239.duration + 0.5
				v243 = math.floor(v242)
				v244 = v240 + math.min(v241, v243)
				v_u_128(p225, p226, v236, v244, p228)
				if v244 ~= p227.kingFrame then
					v_u_42(p227, v233, v244)
					p227.kingFrame = v244
				end
				p226.halo.Visible = p228
				if p228 then
					v_u_55(p226.halo, v244, p227.x, p227.y, 1, v234, p226.pins)
				end
				if p228 and v235 then
					v_u_224(p225, p227, p226, v235, v237, v234)
				else
					for v257, v258 in ipairs(p226.fx) do
						v258.Visible = false
					end
				end
			end
			if v235 then
				v_u_149(p225, p226, v236, v237)
				return
			elseif p226.entered and v229 - p226.entered < 1.5 then
				v_u_149(p225, p226, 5, v229 - p226.entered)
			elseif p226.sounding then
				v245 = p226.voices[p226.sounding]
				v245:Stop()
				v245.TimePosition = p226.offsets[p226.sounding]
				p226.sounding = nil
			end
		else
			v237 = (v229 - (p226.idleAt or 0)) % 8
			if p226.satan then
				v_u_128(p225, p226, v236, 0, p228)
				v238 = v_u_1.pose(p225, p226, p227, v236, v237, p228, v234)
				if p228 and v235 then
					v_u_224(p225, p227, p226, v235, v237, v234, v238)
				else
					for v255, v256 in ipairs(p226.fx) do
						v256.Visible = false
					end
				end
			else
				v239 = v_u_7[v236] or v_u_6.Idle
				v240 = v239.first
				v241 = v239.count - 1
				v242 = v237 * v239.count / v239.duration + 0.5
				v243 = math.floor(v242)
				v244 = v240 + math.min(v241, v243)
				v_u_128(p225, p226, v236, v244, p228)
				if v244 ~= p227.kingFrame then
					v_u_42(p227, v233, v244)
					p227.kingFrame = v244
				end
				p226.halo.Visible = p228
				if p228 then
					v_u_55(p226.halo, v244, p227.x, p227.y, 1, v234, p226.pins)
				end
				if p228 and v235 then
					v_u_224(p225, p227, p226, v235, v237, v234)
				else
					for v257, v258 in ipairs(p226.fx) do
						v258.Visible = false
					end
				end
			end
			if v235 then
				v_u_149(p225, p226, v236, v237)
				return
			elseif p226.entered and v229 - p226.entered < 1.5 then
				v_u_149(p225, p226, 5, v229 - p226.entered)
			elseif p226.sounding then
				v245 = p226.voices[p226.sounding]
				v245:Stop()
				v245.TimePosition = p226.offsets[p226.sounding]
				p226.sounding = nil
			end
		end
	else
		v237 = (v229 - (p226.idleAt or 0)) % 8
		if p226.satan then
			v_u_128(p225, p226, v236, 0, p228)
			v238 = v_u_1.pose(p225, p226, p227, v236, v237, p228, v234)
			if p228 and v235 then
				v_u_224(p225, p227, p226, v235, v237, v234, v238)
			else
				for v255, v256 in ipairs(p226.fx) do
					v256.Visible = false
				end
			end
		else
			v239 = v_u_7[v236] or v_u_6.Idle
			v240 = v239.first
			v241 = v239.count - 1
			v242 = v237 * v239.count / v239.duration + 0.5
			v243 = math.floor(v242)
			v244 = v240 + math.min(v241, v243)
			v_u_128(p225, p226, v236, v244, p228)
			if v244 ~= p227.kingFrame then
				v_u_42(p227, v233, v244)
				p227.kingFrame = v244
			end
			p226.halo.Visible = p228
			if p228 then
				v_u_55(p226.halo, v244, p227.x, p227.y, 1, v234, p226.pins)
			end
			if p228 and v235 then
				v_u_224(p225, p227, p226, v235, v237, v234)
			else
				for v257, v258 in ipairs(p226.fx) do
					v258.Visible = false
				end
			end
		end
		if v235 then
			v_u_149(p225, p226, v236, v237)
			return
		elseif p226.entered and v229 - p226.entered < 1.5 then
			v_u_149(p225, p226, 5, v229 - p226.entered)
		elseif p226.sounding then
			v245 = p226.voices[p226.sounding]
			v245:Stop()
			v245.TimePosition = p226.offsets[p226.sounding]
			p226.sounding = nil
		end
	end
end
function v5.Clearance(p260, p261) -- name: Clearance
	-- upvalues: (copy) v_u_10, (copy) v_u_11
	local v262 = 0
	local v263 = 0
	for v264, v265 in pairs(p260.kangwoo) do
		local v266 = v265.cast
		if v265.satan and (v264 == p261 and (v266 and v266.j == 3)) then
			local v267 = p260.clock - v266.at
			local v268 = v267 - 0.22
			local v269 = 3.2 - v267
			local v270 = math.min(v268, v269) / 0.51
			local v271 = math.clamp(v270, 0, 1) * 96
			v262 = math.max(v262, v271)
		end
		if not v266 or (v266.j < 3 or v266.target ~= p261) then
			continue
		end
		local v272 = p260.clock - v266.at
		local v273 = v266.j == 4 and 1.38 or 1.08
		local v274 = v266.j == 4 and (v265.satan and 6.53 or 5.42) or 3.42
		local v275 = v272 - v273
		local v276 = v274 - v272
		local v277 = v_u_10(math.min(v275, v276) / 0.38, 0, 1)
		local v278 = v277 * v277 * (3 - v277 * 2) * (v266.j == 4 and 137 or 149)
		v262 = math.max(v262, v278)
		local v279, v280, v281, v282
		if v266.j == 4 then
			v279 = 4.72
			v280 = 1.75
			v281 = 2.74
			v282 = 5.37
		else
			v279 = 2.66
			v280 = 1.43
			v281 = 1.87
			v282 = 2.81
		end
		if v265.satan and v266.j == 4 then
			local v283 = v277 * v277 * (3 - v277 * 2) * 165
			v262 = math.max(v262, v283)
		end
		local v284 = (v272 - v280) / (v281 - v280)
		local v285 = (v282 - v272) / (v282 - v279)
		local v286 = v_u_10(math.min(v284, v285), 0, 1)
		local v287 = v286 * v286 * (3 - v286 * 2) * 41
		v263 = math.max(v263, v287)
	end
	return v_u_11(v262), v_u_11(v263)
end
function v5.Update(p288, p289) -- name: Update
	-- upvalues: (copy) v_u_259
	for v290, v291 in pairs(p288.kangwoo) do
		v_u_259(p288, v291, p288.views[v290], p289)
	end
end
return table.freeze(v5)
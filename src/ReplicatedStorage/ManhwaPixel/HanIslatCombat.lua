-- Path : ReplicatedStorage.ManhwaPixel.HanIslatCombat
local v_u_1 = require(script.Parent.HanIslatAssets)
local v_u_2 = require(script.Parent.HanIslatActor)
local v_u_3 = require(script.Parent.HanIslatMotion)
local v_u_4 = require(script.Parent.HanIslatSpells)
local v_u_5 = require(script.Parent.HanIslatAudio)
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
	local v_u_31 = p26 and "HanIslatAwake" or "HanIslatNormal"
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
	v_u_39.Name = "HanIslatPortraitAura"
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
			v_u_24(v_u_39, v_u_2.aura.frames[v43], p_u_25.Position.X.Offset + v_u_28 * 0.5, p_u_25.Position.Y.Offset + v_u_28 * 478 / 508, v_u_28 * 466 / 508 / v_u_2.height.awake, false)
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
local function v_u_74(p46, p47) -- name: ensure
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_10
	p46.hanislat = p46.hanislat or {}
	local v48 = p46.hanislat[p47.id]
	if v48 then
		return v48
	end
	local v49 = {}
	for v50 = 1, 4 do
		local v51 = v50 + (p47.awake and 4 or 0)
		local v52 = v_u_5[v51]
		local v53 = Instance.new("AudioPlayer")
		v53.Name = "HanIslatV02_" .. p47.id .. "_" .. v51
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
	v58.Name = "HanIslat" .. v57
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
	v61.Name = "HanIslat" .. v60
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
	local v62 = v55.fx
	local v63 = p46.effects
	local v64 = "Fx_" .. p47.id
	local v65 = Instance.new("ImageLabel")
	v65.Name = "HanIslat" .. v64
	v65.Visible = false
	v65.AnchorPoint = v_u_10
	v65.BackgroundTransparency = 1
	v65.ResampleMode = Enum.ResamplerMode.Pixelated
	v65.ScaleType = Enum.ScaleType.Stretch
	v65.ZIndex = 95
	v65.Parent = v63
	v62[1] = v65
	local v66 = v55.fx
	local v67 = p46.effects
	local v68 = "Arc_" .. p47.id
	local v69 = Instance.new("ImageLabel")
	v69.Name = "HanIslat" .. v68
	v69.Visible = false
	v69.AnchorPoint = v_u_10
	v69.BackgroundTransparency = 1
	v69.ResampleMode = Enum.ResamplerMode.Pixelated
	v69.ScaleType = Enum.ScaleType.Stretch
	v69.ZIndex = 95
	v69.Parent = v67
	v66[2] = v69
	local v70 = v55.fx
	local v71 = p46.effects
	local v72 = "Tip_" .. p47.id
	local v73 = Instance.new("ImageLabel")
	v73.Name = "HanIslat" .. v72
	v73.Visible = false
	v73.AnchorPoint = v_u_10
	v73.BackgroundTransparency = 1
	v73.ResampleMode = Enum.ResamplerMode.Pixelated
	v73.ScaleType = Enum.ScaleType.Stretch
	v73.ZIndex = 95
	v73.Parent = v71
	v70[3] = v73
	p46.hanislat[p47.id] = v55
	return v55
end
local function v_u_103(p75, p76, p77, p78, p79, p80) -- name: warm
	-- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_4, (copy) v_u_10
	local v81 = p78 and (p79 * 1000 + v_u_9(p80 / 6) + (p77 and 10000 or 0) or -1) or -1
	if p76.key ~= v81 then
		p76.key = v81
		local v82 = {
			[v_u_1.Actor[1]] = true
		}
		if p78 then
			if p77 then
				for v83 = 3, #v_u_1.Actor do
					v82[v_u_1.Actor[v83]] = true
				end
			end
			local v84 = p77 and 2 or 0
			v82[v_u_1.Basic[v84 + 1]] = true
			v82[v_u_1.Basic[v84 + 2]] = true
			if p79 > 0 then
				local v85 = p80 + 42
				local v86 = v_u_4[p79].frames
				local v87 = #v86
				for v88 = p80, math.min(v85, v87) do
					local v89 = v86[v88]
					if not v89 then
						continue
					end
					v82[v_u_1.Spell[v89[1]]] = true
				end
			end
			if p79 == 0 or #v_u_4[p79].frames - 36 <= p80 then
				local v90 = v_u_4[v84 + 1].frames
				local v91 = #v90
				for v92 = 1, math.min(52, v91) do
					local v93 = v90[v92]
					if not v93 then
						continue
					end
					v82[v_u_1.Spell[v93[1]]] = true
				end
				local v94 = v_u_4[v84 + 2].frames
				local v95 = #v94
				for v96 = 1, math.min(52, v95) do
					local v97 = v94[v96]
					if not v97 then
						continue
					end
					v82[v_u_1.Spell[v97[1]]] = true
				end
			end
		end
		for v98, v99 in p76.pins do
			if v82[v98] then
				continue
			end
			v99:Destroy()
			p76.pins[v98] = nil
		end
		for v100 in v82 do
			if p76.pins[v100] then
				continue
			end
			local v101 = p75.ground
			local v102 = Instance.new("ImageLabel")
			v102.Name = "HanIslatPage"
			v102.Visible = false
			v102.AnchorPoint = v_u_10
			v102.BackgroundTransparency = 1
			v102.ResampleMode = Enum.ResamplerMode.Pixelated
			v102.ScaleType = Enum.ScaleType.Stretch
			v102.ZIndex = 1
			v102.Parent = v101
			v102.ImageRectSize = Vector2.new(64, 64)
			v102.Size = UDim2.fromOffset(1, 1)
			v102.Position = UDim2.fromOffset(2, 2)
			v102.ImageTransparency = 0.99
			v102.Image = v100
			v102.Visible = true
			p76.pins[v100] = v102
		end
	end
end
function v6.Prime(p104, p105) -- name: Prime
	-- upvalues: (copy) v_u_103, (copy) v_u_74
	for _, v106 in p105 do
		if v106.key ~= "hanislat" then
			continue
		end
		v_u_103(p104, v_u_74(p104, v106), v106.awake, p104.c.p.settings.fx, 0, 1)
	end
end
function v6.Clear(p107) -- name: Clear
	-- upvalues: (copy) v_u_5
	if p107.hanislat then
		for _, v108 in p107.hanislat do
			if v108.current then
				local v109 = v108.voices[v108.current]
				v109:Stop()
				v109.TimePosition = v_u_5[v108.current].start
				v108.current = nil
			end
			for _, v110 in v108.voices do
				v110:Destroy()
			end
			for _, v111 in v108.pins do
				v111:Destroy()
			end
			for _, v112 in v108.fx do
				v112:Destroy()
			end
			v108.back:Destroy()
			v108.front:Destroy()
		end
		p107.hanislat = nil
	end
end
local function v_u_129(p113, p114, p115, p116) -- name: play
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v117 = p114.voices[p115]
	local v118 = p113.c.b
	local v119 = p113.c.audio
	local v120 = v_u_5[p115]
	if v117 and (v117.IsReady and (not v119.muted and (v119.volume > 0 and (p113.c.p.settings.sfx and (not v118.paused and (not v118.choice and (not v118.rescueLeft and (not v118.done and (p116 >= 0 and v120.duration - 0.04 > p116))))))))) then
		if p114.current ~= p115 then
			if p114.current then
				local v121 = p114.voices[p114.current]
				v121:Stop()
				v121.TimePosition = v_u_5[p114.current].start
				p114.current = nil
			end
			p114.current = p115
		end
		v117.PlaybackSpeed = v_u_8(v118.speed or 1, 0.1, 3)
		local v122
		if p115 == 8 then
			local v123 = v120.duration - 0.24
			local v124 = v120.duration - 0.04
			local v125 = v_u_8((p116 - v123) / (v124 - v123), 0, 1)
			v122 = 1 - v125 * v125 * (3 - v125 * 2) or 1
		else
			v122 = 1
		end
		v117.Volume = v_u_8(v119.volume * ((p115 - 1) % 4 < 2 and 0.092 or 0.11) * v122, 0, 1)
		if v117.IsPlaying then
			local v126 = v117.TimePosition - v120.start - p116
			if math.abs(v126) > 0.145 and p116 - p114.seek > 0.3 then
				v117.TimePosition = v120.start + p116
				p114.seek = p116
			end
		else
			local v127 = v117.TimePosition - v120.start - p116
			if math.abs(v127) > 0.035 then
				v117.TimePosition = v120.start + p116
			end
			v117:Play()
			p114.seek = p116
		end
	else
		if p114.current then
			local v128 = p114.voices[p114.current]
			v128:Stop()
			v128.TimePosition = v_u_5[p114.current].start
			p114.current = nil
		end
		return
	end
end
function v6.Event(p130, p131, p132) -- name: Event
	-- upvalues: (copy) v_u_74, (copy) v_u_5
	local v133 = p131.kind
	if (v133 == "hit" or (v133 == "miss" or v133 == "dodge")) and (not p131.special and (not p131.sourceKind and p131.t)) then
		local v134 = p130.hanislat
		if v134 then
			v134 = p130.hanislat[p132.id]
		end
		if v134 then
			v134 = v134.cast
		end
		if v134 and (v134.j <= 2 and v134.target ~= p131.t) then
			local v135 = p131.time - v134.at - 0.55
			if math.abs(v135) < 0.11 then
				v134.target = p131.t
				v134.tx = nil
				v134.ty = nil
			end
		end
		return false
	end
	if v133 == "ud1_contact" then
		local v136 = p130.hanislat
		if v136 then
			v136 = p130.hanislat[p132.id]
		end
		if v136 then
			v136 = v136.cast
		end
		if v136 then
			local v137 = v136.at - p131.castAt
			if math.abs(v137) < 0.02 then
				if v136.target ~= p131.t then
					v136.target = p131.t
					v136.tx = nil
					v136.ty = nil
				end
				if p130.c.p.settings.fx and p130.c.p.settings.shake then
					p130.shakeAt = p130.clock
					p130.shakePower = p131.ultimate and 6 or 3
				end
			end
		end
		return true
	end
	if v133 ~= "attack" and (v133 ~= "ud1_skill" and v133 ~= "special") then
		return false
	end
	local v138 = v_u_74(p130, p132)
	local v139 = v133 == "special" and 4 or (v133 == "ud1_skill" and 3 or ((p132.attackCount or 1) % 3 == 2 and 2 or 1))
	if v138.current then
		local v140 = v138.voices[v138.current]
		v140:Stop()
		v140.TimePosition = v_u_5[v138.current].start
		v138.current = nil
	end
	for _, v141 in v138.fx do
		v141.Visible = false
	end
	v138.cast = {
		["j"] = v139,
		["idx"] = v139 + (p132.awake and 4 or 0),
		["at"] = p131.castAt or p131.time,
		["target"] = p131.t,
		["wave"] = p130.c.b.wave
	}
	if p130.c.p.settings.fx and v139 > 2 then
		p130:AbilityName(p132, p131.name)
		if v139 == 4 then
			p130:FocusStage(p131.time, 3.2)
			if p132.awake then
				local v142 = p130.focusUntil or 0
				local v143 = p131.time + 5.15
				p130.focusUntil = math.max(v142, v143)
			end
		elseif p132.awake then
			p130:FocusStage(p131.time, 2.67)
		end
	end
	return true
end
local v_u_144 = #v_u_3.casts[4] / v_u_4[4].fps
local function v_u_159(p145, p146, p147) -- name: pose
	-- upvalues: (copy) v_u_5, (copy) v_u_144, (copy) v_u_3, (copy) v_u_9, (copy) v_u_4
	local v148 = p145.clock
	local v149 = p146.cast
	if v149 and (v149.wave ~= p145.c.b.wave or (p145.c.b.choice or (v149.at + v_u_5[v149.idx].duration <= v148 or (v148 < v149.at - 0.2 or p147.hp <= 0)))) then
		p146.cast = nil
		v149 = nil
	end
	if not v149 then
		return p147.awake and "a0" or "n0"
	end
	local v150 = v149.idx
	local v151 = v148 - v149.at
	local v152 = math.max(0, v151)
	if v150 == 8 and v152 > 4.8 then
		v152 = 4.8 + (v152 - 4.8) * (v_u_144 - 4.8) / (v_u_5[8].duration - 4.8)
	end
	if v149.j <= 2 then
		local v153 = v149.j + (p147.awake and 2 or 0)
		v149.basic = v153
		local v154 = v_u_3.basics[v153]
		local v155 = v_u_9(v152 * 20 + 0.00001) + 1
		v149.cell = v154[math.min(24, v155)]
		return v149.cell[1]
	end
	local v156 = v149.j - 2 + (p147.awake and 2 or 0)
	v149.track = v156
	local v157 = #v_u_3.casts[v156]
	local v158 = v_u_9(v152 * v_u_4[v156].fps + 0.00001) + 1
	v149.frame = math.min(v157, v158)
	v149.move = v_u_3.casts[v156][v149.frame]
	return v149.move[1]
end
local function v_u_178(p160, p161) -- name: site
	-- upvalues: (copy) v_u_8
	if p160 == 1 then
		local v162 = v_u_8((p161 - 0.52) / 0.56, 0, 1)
		local v163 = v162 * v162 * (3 - v162 * 2)
		local v164 = v_u_8((p161 - 2.82) / 0.6100000000000003, 0, 1)
		return 144, 409, v163 * (1 - v164 * v164 * (3 - v164 * 2)), 268
	end
	if p160 == 2 then
		local v165 = v_u_8((p161 - 2.1) / 0.6000000000000001, 0, 1)
		local v166 = 437 + 96 * (v165 * v165 * (3 - v165 * 2))
		local v167 = v_u_8((p161 - 0.73) / 0.6200000000000001, 0, 1)
		local v168 = v167 * v167 * (3 - v167 * 2)
		local v169 = v_u_8((p161 - 3.8) / 0.6900000000000004, 0, 1)
		return 119, v166, v168 * (1 - v169 * v169 * (3 - v169 * 2)), 268
	end
	if p160 == 3 then
		local v170 = v_u_8((p161 - 0.63) / 0.59, 0, 1)
		local v171 = v170 * v170 * (3 - v170 * 2)
		local v172 = v_u_8((p161 - 3.87) / 0.7699999999999996, 0, 1)
		return 133, 397, v171 * (1 - v172 * v172 * (3 - v172 * 2)), 282
	end
	local v173 = v_u_8((p161 - 3.8) / 0.7000000000000002, 0, 1)
	local v174 = 487 + 20 * (v173 * v173 * (3 - v173 * 2))
	local v175 = v_u_8((p161 - 0.5) / 1.83, 0, 1)
	local v176 = v175 * v175 * (3 - v175 * 2)
	local v177 = v_u_8((p161 - 5.52) / 1.6300000000000008, 0, 1)
	return 188, v174, v176 * (1 - v177 * v177 * (3 - v177 * 2)), 282
end
function v6.Position(p179, p180, p181, p182, p183) -- name: Position
	-- upvalues: (copy) v_u_74, (copy) v_u_159, (copy) v_u_2, (copy) v_u_8, (copy) v_u_144, (copy) v_u_5, (copy) v_u_178
	local v184 = v_u_74(p179, p181)
	p180.hanPose = v_u_159(p179, v184, p181)
	local v185 = v184.cast
	if not v185 then
		return p182, p183, 0
	end
	local v186 = 154 / (p181.awake and v_u_2.height.awake or v_u_2.height.normal)
	local v187 = p181.side == 2 and -1 or 1
	local v188 = p179.views[v185.target]
	if v188 and (v188.x and not v188.retire) then
		local v189 = v188.x
		local v190 = v188.y
		v185.tx = v189
		v185.ty = v190
	elseif not v185.tx then
		local v191, v192 = p179:Point(v185.target, true)
		v185.tx = v191
		v185.ty = v192
	end
	local v193 = v187 * (v185.tx - p182)
	local v194 = math.max(75, v193)
	local v195 = v185.ty - p183
	local v196 = p179.clock - v185.at
	local v197 = math.max(0, v196)
	if v185.j <= 2 then
		local v198 = v_u_8((v197 - 0.2) / 0.32, 0, 1)
		local v199 = v198 * v198 * (3 - v198 * 2)
		local v200 = v_u_8((v197 - 0.68) / 0.38, 0, 1)
		local v201 = v199 * (1 - v200 * v200 * (3 - v200 * 2))
		local v202 = 3.141592653589793 * v_u_8((v197 - 0.23) / 0.52, 0, 1)
		local v203 = math.sin(v202) * -4
		local v204 = (v194 - 111 * v186) * v201
		local v205 = v_u_8((v197 - 0.04) / 0.13, 0, 1)
		local v206 = 13 * (v205 * v205 * (3 - v205 * 2))
		local v207 = v_u_8((v197 - 0.2) / 0.14999999999999997, 0, 1)
		return p182 + v187 * (v204 - v206 * (1 - v207 * v207 * (3 - v207 * 2))), p183 + v195 * v201 + v203, v203
	end
	if v185.idx == 8 and v197 > 4.8 then
		v197 = 4.8 + (v197 - 4.8) * (v_u_144 - 4.8) / (v_u_5[8].duration - 4.8)
	end
	local v208, v209, v210, v211 = v_u_178(v185.track, v197)
	local v212 = v185.idx == 8 and v_u_144 or v_u_5[v185.idx].duration
	local v213 = v185.move[2] - v208
	if v212 - 0.8 < v197 then
		local v214 = v212 - 0.8
		local v215 = v212 - 0.06
		local v216 = v_u_8((v197 - v214) / (v215 - v214), 0, 1)
		v213 = v213 * (1 - v216 * v216 * (3 - v216 * 2))
	end
	local v217 = v185.track == 3 and 32 or 20
	local v218 = v213 * v186 + (v194 - (v209 - v208 + v217) * v186) * v210
	local v219 = v185.move[3] * v186
	local v220 = p179.c.designWidth or 1280
	v185.s = v186
	v185.row = v211
	v185.width = v220
	local v221
	if v185.track == 3 then
		local v222 = v_u_8((v197 - 1.22) / 0.8400000000000001, 0, 1)
		local v223 = 36 * (v222 * v222 * (3 - v222 * 2))
		local v224 = v_u_8((v197 - 3.4) / 0.52, 0, 1)
		v221 = v223 * (1 - v224 * v224 * (3 - v224 * 2)) or 0
	else
		v221 = 0
	end
	local v225 = p182 + v187 * v218
	local v226 = p183 + v195 * v210 + v221
	v185.px = v225
	v185.py = v226
	return v185.px, v185.py + v219, v219
end
function v6.Actor(p227, p228) -- name: Actor
	-- upvalues: (copy) v_u_2, (copy) v_u_10, (copy) v_u_24
	local v229 = p227.hanPose or (p228.awake and "a0" or "n0")
	local v230 = p228.side == 2
	local v231 = 154 / (p228.awake and v_u_2.height.awake or v_u_2.height.normal)
	local v232 = p227.image
	v232.AnchorPoint = v_u_10
	v232.ScaleType = Enum.ScaleType.Stretch
	v232.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_24(v232, v_u_2.poses[v229], 85, 180, v231, v230)
	p227.bodyHeight = 154
end
local function v_u_280(p233, p_u_234, p_u_235) -- name: drawSpell
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_7, (copy) v_u_8
	local v_u_236 = v_u_4[p_u_234.track].frames[p_u_234.frame]
	if v_u_236 then
		local v237 = p233.fx[1]
		local v238 = v_u_1.Spell[v_u_236[1]]
		local v239 = v_u_236[2]
		local v240 = v_u_236[3]
		local v241 = v_u_236[4]
		local v242 = v_u_236[5]
		if v237.Image ~= v238 then
			v237.Image = v238
		end
		local v243 = Vector2.new
		if p_u_235 then
			v239 = v239 + v241 or v239
		end
		v237.ImageRectOffset = v243(v239, v240)
		local v244 = Vector2.new
		if p_u_235 then
			v241 = -v241 or v241
		end
		v237.ImageRectSize = v244(v241, v242)
		local v245 = p_u_234.px + (p_u_235 and -1 or 1) * (v_u_236[6] + v_u_236[8] * 0.5 - p_u_234.move[2]) * p_u_234.s
		local v_u_246 = p_u_234.py + (v_u_236[7] + v_u_236[9] * 0.5 - p_u_234.row) * p_u_234.s
		local v247 = p233.fx[2]
		local v248 = p233.fx[3]
		v247.Visible = false
		v248.Visible = false
		v237.Position = UDim2.fromOffset(v_u_7(v245), (v_u_7(v_u_246)))
		v237.Size = UDim2.fromOffset(v_u_7(v_u_236[8] * p_u_234.s), (v_u_7(v_u_236[9] * p_u_234.s)))
		v237.Visible = true
		if p_u_234.track == 4 and (p_u_234.frame >= 94 and (p_u_234.frame <= 112 and (v_u_236[6] < 55 and v_u_236[6] + v_u_236[8] > 610))) then
			local v249 = v_u_7((116 - v_u_236[6]) / 2)
			local v250 = v_u_7((574 - v_u_236[6]) / 2)
			if v249 < 1 or v_u_236[4] <= v250 then
				return
			end
			local v251 = p_u_235 and -1 or 1
			local v252 = v_u_7(v245 + v251 * (v249 * 2 - v_u_236[8] * 0.5) * p_u_234.s)
			local v253 = v_u_7(v245 + v251 * (v250 * 2 - v_u_236[8] * 0.5) * p_u_234.s)
			local v254 = v_u_8((p_u_234.frame - 104) / 8, 0, 1)
			local v255 = 1 - v254 * v254 * (3 - v254 * 2)
			local function v270(p256, p257, p258, p259, p260) -- name: segment
				-- upvalues: (ref) v_u_1, (copy) v_u_236, (copy) p_u_235, (copy) v_u_246, (ref) v_u_7, (copy) p_u_234
				local v261 = v_u_1.Spell[v_u_236[1]]
				local v262 = v_u_236[2] + p257
				local v263 = v_u_236[3]
				local v264 = v_u_236[5]
				local v265 = p_u_235
				if p256.Image ~= v261 then
					p256.Image = v261
				end
				local v266 = Vector2.new
				if v265 then
					v262 = v262 + p258 or v262
				end
				p256.ImageRectOffset = v266(v262, v263)
				local v267 = Vector2.new
				if v265 then
					p258 = -p258 or p258
				end
				p256.ImageRectSize = v267(p258, v264)
				p256.Position = UDim2.fromOffset((p259 + p260) * 0.5, (v_u_7(v_u_246)))
				local v268 = UDim2.fromOffset
				local v269 = p260 - p259
				p256.Size = v268(math.abs(v269) + 1, (v_u_7(v_u_236[9] * p_u_234.s)))
				p256.Visible = true
			end
			local v271 = v249 * 2 * p_u_234.s
			local v272 = 2 * (v_u_236[4] - v250) * p_u_234.s
			local v273 = 0
			local v274
			if p_u_235 then
				v274 = p_u_234.width - v252 or v252
			else
				v274 = v252
			end
			local v275 = v274 + 22 - v271
			local v276 = v271 + math.max(v273, v275) * v255
			local v277 = (p_u_235 and v253 and v253 or p_u_234.width - v253) + 22 - v272
			local v278 = v272 + math.max(0, v277) * v255
			v270(v247, 0, v249, v252 - v251 * v_u_7(v276), v252)
			v270(v237, v249, v250 - v249, v252, v253)
			v270(v248, v250, v_u_236[4] - v250, v253, v253 + v251 * v_u_7(v278))
		end
	else
		for _, v279 in p233.fx do
			v279.Visible = false
		end
	end
end
local function v_u_309(p281, p282, p283, p284) -- name: draw
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_9, (copy) v_u_1, (copy) v_u_24, (copy) v_u_103, (copy) v_u_129, (copy) v_u_10, (copy) v_u_7, (copy) v_u_280
	local v285 = p281.clock
	local v286 = p281.c.b
	if p283 and (p283.x and (p283.data.key == "hanislat" and (not p283.retire and (p283.frame.Visible and (p283.data.hp > 0 and (not v286.done or v286.time + 0.74 > v285)))))) then
		local v287 = p283.data.side == 2
		local v288 = p283.data.awake
		local v289 = p282.cast
		local v290 = 154 / (v288 and v_u_2.height.awake or v_u_2.height.normal)
		if p284 and v288 then
			local v291 = v_u_9(v285 % 4 * v_u_2.aura.fps) + 1
			local v292 = p282.pins[v_u_1.Actor[v_u_2.aura.frames[v291][1]]]
			local v293 = p282.pins[v_u_1.Actor[v_u_2.aura.front[v291][1]]]
			if p282.auraFrame and (p282.back.IsLoaded and p282.front.IsLoaded) and (v292 and not v292.IsLoaded or v293 and not v293.IsLoaded) then
				v291 = p282.auraFrame
			end
			p282.auraFrame = v291
			v_u_24(p282.back, v_u_2.aura.frames[v291], p283.x, p283.y, v290, v287)
			v_u_24(p282.front, v_u_2.aura.front[v291], p283.x, p283.y, v290, v287)
			p282.back.ImageTransparency = 0
			p282.front.ImageTransparency = 0
		else
			p282.back.Visible = false
			p282.front.Visible = false
			p282.auraFrame = nil
		end
		v_u_103(p281, p282, v288, p284, v289 and (v289.track or 0) or 0, v289 and (v289.frame or 1) or 1)
		if v289 and (v289.cell or v289.move) then
			v_u_129(p281, p282, v289.idx, v285 - v289.at)
			if p284 then
				if v289.j <= 2 then
					local v294 = v289.cell
					p282.fx[2].Visible = false
					p282.fx[3].Visible = false
					local v295 = p282.fx[1]
					local v296 = v_u_1.Basic[v289.basic]
					local v297 = v294[2]
					local v298 = v294[3]
					if v295.Image ~= v296 then
						v295.Image = v296
					end
					local v299 = Vector2.new
					if v287 then
						v297 = v297 + 164 or v297
					end
					v295.ImageRectOffset = v299(v297, v298)
					v295.ImageRectSize = Vector2.new(v287 and -164 or 164, 164)
					v295.Size = UDim2.fromOffset(v_u_7(328 * v290), (v_u_7(328 * v290)))
					v295.Position = UDim2.fromOffset(v_u_7(p283.x), (v_u_7(p283.y - 70 * v290)))
					v295.Rotation = 0
					v295.Visible = true
				else
					v_u_280(p282, v289, v287)
					if p283.hanPose and (p283.hanPose:sub(1, 1) == "r" and not (p282.fx[1].Visible and p282.fx[1].IsLoaded)) then
						local v300 = "a" .. p283.hanPose:sub(2)
						local v301 = p283.image
						v301.AnchorPoint = v_u_10
						v301.ScaleType = Enum.ScaleType.Stretch
						v301.ResampleMode = Enum.ResamplerMode.Pixelated
						v_u_24(v301, v_u_2.poses[v300], 85, 180, v290, v287)
						p283.bodyHeight = 154
					end
				end
			else
				for _, v302 in p282.fx do
					v302.Visible = false
				end
				if p283.hanPose and p283.hanPose:sub(1, 1) == "r" then
					local v303 = "a" .. p283.hanPose:sub(2)
					local v304 = p283.image
					v304.AnchorPoint = v_u_10
					v304.ScaleType = Enum.ScaleType.Stretch
					v304.ResampleMode = Enum.ResamplerMode.Pixelated
					v_u_24(v304, v_u_2.poses[v303], 85, 180, v290, v287)
					p283.bodyHeight = 154
				end
				return
			end
		else
			if p282.current then
				local v305 = p282.voices[p282.current]
				v305:Stop()
				v305.TimePosition = v_u_5[p282.current].start
				p282.current = nil
			end
			for _, v306 in p282.fx do
				v306.Visible = false
			end
			return
		end
	else
		p282.cast = nil
		p282.back.Visible = false
		p282.front.Visible = false
		for _, v307 in p282.fx do
			v307.Visible = false
		end
		if p282.current then
			local v308 = p282.voices[p282.current]
			v308:Stop()
			v308.TimePosition = v_u_5[p282.current].start
			p282.current = nil
		end
		return
	end
end
function v6.Update(p310, p311) -- name: Update
	-- upvalues: (copy) v_u_309
	for v312, v313 in p310.hanislat do
		v_u_309(p310, v313, p310.views[v312], p311)
	end
end
return table.freeze(v6)
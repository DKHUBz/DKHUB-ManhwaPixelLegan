-- Path : ReplicatedStorage.ManhwaPixel.YurnetSidCombat
local v_u_1 = require(script.Parent.YurnetSidAssets)
local v_u_2 = require(script.Parent.YurnetSidActor)
local v_u_3 = require(script.Parent.YurnetSidMotion)
local v_u_4 = require(script.Parent.YurnetSidSpells)
local v_u_5 = require(script.Parent.YurnetSidAudio)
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
	local v_u_31 = p26 and "YurnetSidAwake" or "YurnetSidNormal"
	p_u_25:SetAttribute("PortraitArt", v_u_31)
	local v_u_32 = (p_u_25:GetAttribute("YurnetRevision") or 0) + 1
	p_u_25:SetAttribute("YurnetRevision", v_u_32)
	p_u_25:SetAttribute("PortraitMode", v29 and "bust" or "full")
	p_u_25:SetAttribute("SpriteFrame", nil)
	local v33 = v_u_1.Actor[v30[1]]
	local v34 = v30[2]
	local v35 = v30[3]
	local v36 = v30[4]
	local v37 = v30[5]
	if p_u_25.Image ~= v33 then
		p_u_25.Image = v33
	end
	p_u_25.ImageRectOffset = Vector2.new(v34, v35)
	p_u_25.ImageRectSize = Vector2.new(v36, v37)
	if not p27 or (not p26 or (not v_u_28 or (v29 or not p_u_25.Parent))) then
		return p_u_25
	end
	local v38 = p_u_25.Parent
	local v39 = p_u_25.ZIndex
	local v_u_40 = Instance.new("ImageLabel")
	v_u_40.Name = "YurnetSidPortraitAura"
	v_u_40.Visible = false
	v_u_40.AnchorPoint = v_u_10
	v_u_40.BackgroundTransparency = 1
	v_u_40.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_40.ScaleType = Enum.ScaleType.Stretch
	v_u_40.ZIndex = v39
	v_u_40.Parent = v38
	local v_u_41 = p_u_25.ZIndex
	p_u_25.ZIndex = v_u_41 + 1
	local v_u_42 = p_u_25.Destroying:Once(function()
		-- upvalues: (copy) v_u_40
		v_u_40:Destroy()
	end)
	task.spawn(function()
		-- upvalues: (copy) p_u_25, (copy) v_u_40, (copy) v_u_31, (copy) v_u_32, (ref) v_u_2, (ref) v_u_9, (ref) v_u_24, (copy) v_u_28, (copy) v_u_41, (copy) v_u_42
		local v43 = os.clock()
		while p_u_25.Parent and (p_u_25.Parent == v_u_40.Parent and (p_u_25:GetAttribute("PortraitArt") == v_u_31 and p_u_25:GetAttribute("YurnetRevision") == v_u_32)) do
			local v44 = v_u_9((os.clock() - v43) * v_u_2.aura.fps) % #v_u_2.aura.frames + 1
			v_u_24(v_u_40, v_u_2.aura.frames[v44], p_u_25.Position.X.Offset + v_u_28 * 0.5, p_u_25.Position.Y.Offset + v_u_28 * 484 / 508, v_u_28 * 452 / 508 / v_u_2.aura.height, false)
			local v45 = v_u_40
			local v46 = p_u_25.Visible and p_u_25.IsLoaded
			if v46 then
				if p_u_25.ImageColor3 == Color3.new(0, 0, 0) then
					v46 = false
				else
					v46 = p_u_25.ImageTransparency < 0.98
				end
			end
			v45.Visible = v46
			v_u_40.ImageTransparency = p_u_25.ImageTransparency
			task.wait(1 / v_u_2.aura.fps)
		end
		if p_u_25.Parent and p_u_25.ZIndex == v_u_41 + 1 then
			p_u_25.ZIndex = v_u_41
		end
		v_u_42:Disconnect()
		v_u_40:Destroy()
	end)
	return p_u_25
end
local function v_u_52(p47) -- name: dispose
	-- upvalues: (copy) v_u_5
	if p47.current then
		local v48 = p47.voices[p47.current]
		v48:Stop()
		v48.TimePosition = v_u_5[p47.current].start
		p47.current = nil
	end
	for _, v49 in p47.voices do
		v49:Destroy()
	end
	for _, v50 in p47.pins do
		v50:Destroy()
	end
	for _, v51 in p47.fx do
		v51:Destroy()
	end
	p47.back:Destroy()
	p47.front:Destroy()
end
local function v_u_81(p53, p54) -- name: ensure
	-- upvalues: (copy) v_u_52, (copy) v_u_5, (copy) v_u_1, (copy) v_u_10
	p53.yurnet = p53.yurnet or {}
	local v55 = p53.yurnet[p54.id]
	if v55 and v55.awake == p54.awake then
		return v55
	end
	if v55 then
		v_u_52(v55)
	end
	local v56 = {}
	for v57 = 1, 4 do
		local v58 = v57 + (p54.awake and 4 or 0)
		local v59 = v_u_5[v58]
		local v60 = Instance.new("AudioPlayer")
		v60.Name = "YurnetSidV01_" .. p54.id .. "_" .. v58
		v60.Volume = 0
		v60.Asset = v_u_1.Sound
		v60.PlaybackRegion = NumberRange.new(v59.start, v59.start + v59.duration)
		v60.TimePosition = v59.start
		v60.Parent = p53.c.audio.root
		local v61 = Instance.new("Wire")
		v61.SourceInstance = v60
		v61.TargetInstance = p53.c.audio.master
		v61.Parent = v60
		v56[v58] = v60
	end
	local v62 = {
		["awake"] = p54.awake,
		["voices"] = v56
	}
	local v63 = p53.ground
	local v64 = "Aura_" .. p54.id
	local v65 = Instance.new("ImageLabel")
	v65.Name = "YurnetSid" .. v64
	v65.Visible = false
	v65.AnchorPoint = v_u_10
	v65.BackgroundTransparency = 1
	v65.ResampleMode = Enum.ResamplerMode.Pixelated
	v65.ScaleType = Enum.ScaleType.Stretch
	v65.ZIndex = 26
	v65.Parent = v63
	v62.back = v65
	local v66 = p53.effects
	local v67 = "Rim_" .. p54.id
	local v68 = Instance.new("ImageLabel")
	v68.Name = "YurnetSid" .. v67
	v68.Visible = false
	v68.AnchorPoint = v_u_10
	v68.BackgroundTransparency = 1
	v68.ResampleMode = Enum.ResamplerMode.Pixelated
	v68.ScaleType = Enum.ScaleType.Stretch
	v68.ZIndex = 90
	v68.Parent = v66
	v62.front = v68
	v62.pins = {}
	v62.fx = {}
	local v69 = v62.fx
	local v70 = p53.effects
	local v71 = "Fx_" .. p54.id
	local v72 = Instance.new("ImageLabel")
	v72.Name = "YurnetSid" .. v71
	v72.Visible = false
	v72.AnchorPoint = v_u_10
	v72.BackgroundTransparency = 1
	v72.ResampleMode = Enum.ResamplerMode.Pixelated
	v72.ScaleType = Enum.ScaleType.Stretch
	v72.ZIndex = 95
	v72.Parent = v70
	v69[1] = v72
	local v73 = v62.fx
	local v74 = p53.effects
	local v75 = "Arc_" .. p54.id
	local v76 = Instance.new("ImageLabel")
	v76.Name = "YurnetSid" .. v75
	v76.Visible = false
	v76.AnchorPoint = v_u_10
	v76.BackgroundTransparency = 1
	v76.ResampleMode = Enum.ResamplerMode.Pixelated
	v76.ScaleType = Enum.ScaleType.Stretch
	v76.ZIndex = 95
	v76.Parent = v74
	v73[2] = v76
	local v77 = v62.fx
	local v78 = p53.effects
	local v79 = "Tip_" .. p54.id
	local v80 = Instance.new("ImageLabel")
	v80.Name = "YurnetSid" .. v79
	v80.Visible = false
	v80.AnchorPoint = v_u_10
	v80.BackgroundTransparency = 1
	v80.ResampleMode = Enum.ResamplerMode.Pixelated
	v80.ScaleType = Enum.ScaleType.Stretch
	v80.ZIndex = 95
	v80.Parent = v78
	v77[3] = v80
	p53.yurnet[p54.id] = v62
	return v62
end
local function v_u_105(p82, p83, p84, p85, p86, p87) -- name: warm
	-- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_4, (copy) v_u_10
	local v88 = p85 and (p86 * 1000 + v_u_9(p87 / 6) + (p84 and 10000 or 0) or -1) or -1
	if p83.key ~= v88 then
		p83.key = v88
		local v_u_89 = {}
		for _, v90 in v_u_1.Actor do
			v_u_89[v90] = true
		end
		if p85 then
			local v91 = p84 and 2 or 0
			v_u_89[v_u_1.Basic[v91 + 1]] = true
			v_u_89[v_u_1.Basic[v91 + 2]] = true
			local function v99(p92, p93, p94) -- name: add
				-- upvalues: (ref) v_u_4, (copy) v_u_89, (ref) v_u_1
				for _, v95 in { v_u_4[p92].frames, v_u_4[p92].front } do
					local v96 = #v95
					for v97 = p93, math.min(p94, v96) do
						local v98 = v95[v97]
						if not v98 then
							continue
						end
						v_u_89[v_u_1.Spell[v98[1]]] = true
					end
				end
			end
			if p86 > 0 then
				v99(p86, p87, p87 + 52)
			end
			if p86 == 0 or #v_u_4[p86].frames - 36 <= p87 then
				v99(v91 + 1, 1, 52)
				v99(v91 + 2, 1, 52)
			end
		end
		for v100, v101 in p83.pins do
			if v_u_89[v100] then
				continue
			end
			v101:Destroy()
			p83.pins[v100] = nil
		end
		for v102 in v_u_89 do
			if p83.pins[v102] then
				continue
			end
			local v103 = p82.ground
			local v104 = Instance.new("ImageLabel")
			v104.Name = "YurnetSidPage"
			v104.Visible = false
			v104.AnchorPoint = v_u_10
			v104.BackgroundTransparency = 1
			v104.ResampleMode = Enum.ResamplerMode.Pixelated
			v104.ScaleType = Enum.ScaleType.Stretch
			v104.ZIndex = 1
			v104.Parent = v103
			v104.ImageRectSize = Vector2.new(64, 64)
			v104.Size = UDim2.fromOffset(1, 1)
			v104.Position = UDim2.fromOffset(2, 2)
			v104.ImageTransparency = 0.99
			v104.Image = v102
			v104.Visible = true
			p83.pins[v102] = v104
		end
	end
end
function v6.Prime(p106, p107) -- name: Prime
	-- upvalues: (copy) v_u_105, (copy) v_u_81
	for _, v108 in p107 do
		if v108.key ~= "yurnet" then
			continue
		end
		v_u_105(p106, v_u_81(p106, v108), v108.awake, p106.c.p.settings.fx, 0, 1)
	end
end
function v6.Clear(p109) -- name: Clear
	-- upvalues: (copy) v_u_52
	if p109.yurnet then
		for _, v110 in p109.yurnet do
			v_u_52(v110)
		end
		p109.yurnet = nil
	end
end
local function v_u_123(p111, p112, p113, p114) -- name: play
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v115 = p112.voices[p113]
	local v116 = p111.c.b
	local v117 = p111.c.audio
	local v118 = v_u_5[p113]
	if v115 and (v115.IsReady and (not v117.muted and (v117.volume > 0 and (p111.c.p.settings.sfx and (not v116.paused and (not v116.choice and (not v116.rescueLeft and (not v116.done and (p114 >= 0 and v118.duration - 0.04 > p114))))))))) then
		if p112.current ~= p113 then
			if p112.current then
				local v119 = p112.voices[p112.current]
				v119:Stop()
				v119.TimePosition = v_u_5[p112.current].start
				p112.current = nil
			end
			p112.current = p113
		end
		v115.PlaybackSpeed = v_u_8(v116.speed or 1, 0.1, 3)
		v115.Volume = v_u_8(v117.volume * ((p113 - 1) % 4 < 2 and 0.092 or 0.11), 0, 1)
		if v115.IsPlaying then
			local v120 = v115.TimePosition - v118.start - p114
			if math.abs(v120) > 0.145 and p114 - p112.seek > 0.3 then
				v115.TimePosition = v118.start + p114
				p112.seek = p114
			end
		else
			local v121 = v115.TimePosition - v118.start - p114
			if math.abs(v121) > 0.035 then
				v115.TimePosition = v118.start + p114
			end
			v115:Play()
			p112.seek = p114
		end
	else
		if p112.current then
			local v122 = p112.voices[p112.current]
			v122:Stop()
			v122.TimePosition = v_u_5[p112.current].start
			p112.current = nil
		end
		return
	end
end
function v6.Event(p124, p125, p126) -- name: Event
	-- upvalues: (copy) v_u_81, (copy) v_u_5
	local v127 = p125.kind
	if (v127 == "hit" or (v127 == "miss" or v127 == "dodge")) and (not p125.special and (not p125.sourceKind and p125.t)) then
		local v128 = p124.yurnet
		if v128 then
			v128 = p124.yurnet[p126.id]
		end
		if v128 then
			v128 = v128.cast
		end
		if v128 and (v128.j <= 2 and v128.target ~= p125.t) then
			local v129 = p125.time - v128.at - 0.55
			if math.abs(v129) < 0.11 then
				v128.target = p125.t
				v128.tx = nil
				v128.ty = nil
			end
		end
		return false
	end
	if v127 == "ud1_contact" then
		local v130 = p124.yurnet
		if v130 then
			v130 = p124.yurnet[p126.id]
		end
		if v130 then
			v130 = v130.cast
		end
		if v130 then
			local v131 = v130.at - p125.castAt
			if math.abs(v131) < 0.02 then
				if p126.awake and (p124.c.p.settings.fx and (p125.t and (p125.n or 0) > 0)) then
					local v132, v133 = p124:Point(p125.t)
					p124:Burst(v132, v133, Color3.fromHex("ffca78"), p125.ultimate and 9 or 5, 126)
				end
				if p124.c.p.settings.fx and p124.c.p.settings.shake then
					p124.shakeAt = p124.clock
					p124.shakePower = p125.ultimate and 6 or 3
				end
			end
		end
		return true
	end
	if v127 ~= "attack" and (v127 ~= "ud1_skill" and v127 ~= "special") then
		return false
	end
	local v134 = v_u_81(p124, p126)
	local v135 = v127 == "special" and 4 or (v127 == "ud1_skill" and 3 or ((p126.attackCount or 1) % 3 == 2 and 2 or 1))
	if v134.current then
		local v136 = v134.voices[v134.current]
		v136:Stop()
		v136.TimePosition = v_u_5[v134.current].start
		v134.current = nil
	end
	for _, v137 in v134.fx do
		v137.Visible = false
	end
	v134.cast = {
		["j"] = v135,
		["idx"] = v135 + (p126.awake and 4 or 0),
		["at"] = p125.castAt or p125.time,
		["target"] = p125.t,
		["wave"] = p124.c.b.wave
	}
	if p124.c.p.settings.fx and v135 > 2 then
		p124:AbilityName(p126, p125.name)
		if v135 == 4 then
			p124:FocusStage(p125.time, 3.3)
			if p126.awake then
				local v138 = p124.focusUntil or 0
				local v139 = p125.time + 6.85
				p124.focusUntil = math.max(v138, v139)
			end
		elseif p126.awake then
			p124:FocusStage(p125.time, 2.67)
		end
	end
	return true
end
local function v_u_153(p140, p141, p142) -- name: pose
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_9, (copy) v_u_4
	local v143 = p140.clock
	local v144 = p141.cast
	if v144 and (v144.wave ~= p140.c.b.wave or (p140.c.b.choice or (v144.at + v_u_5[v144.idx].duration <= v143 or (v143 < v144.at - 0.2 or p142.hp <= 0)))) then
		p141.cast = nil
		v144 = nil
	end
	if not v144 then
		return p142.awake and "a0" or "n0"
	end
	local v145 = v143 - v144.at
	local v146 = math.max(0, v145)
	if v144.j <= 2 then
		local v147 = v144.j + (p142.awake and 2 or 0)
		v144.basic = v147
		local v148 = v_u_3.basics[v147]
		local v149 = v_u_9(v146 * 20 + 0.00001) + 1
		v144.cell = v148[math.min(24, v149)]
		return v144.cell[1]
	end
	local v150 = v144.j - 2 + (p142.awake and 2 or 0)
	v144.track = v150
	local v151 = #v_u_3.casts[v150]
	local v152 = v_u_9(v146 * v_u_4[v150].fps + 0.00001) + 1
	v144.frame = math.min(v151, v152)
	v144.move = v_u_3.casts[v150][v144.frame]
	return v144.move[1]
end
function v6.Position(p154, p155, p156, p157, p158) -- name: Position
	-- upvalues: (copy) v_u_81, (copy) v_u_153, (copy) v_u_2, (copy) v_u_4
	local v159 = v_u_81(p154, p156)
	p155.yurnetPose = v_u_153(p154, v159, p156)
	local v160 = v159.cast
	local v161
	if v160 then
		v161 = v160.track or nil
	else
		v161 = nil
	end
	p155.yurnetCast = v161
	if not v160 then
		return p157, p158, 0
	end
	local v162 = 154 / (p156.awake and v_u_2.height.awake or v_u_2.height.normal)
	local v163 = p156.side == 2 and -1 or 1
	if v160.basic or v160.track == 3 then
		local v164 = p154.views[v160.target]
		if v164 and (v164.x and not v164.retire) then
			local v165 = v164.x
			local v166 = v164.y
			v160.tx = v165
			v160.ty = v166
		elseif not v160.tx then
			local v167, v168 = p154:Point(v160.target, true)
			v160.tx = v167
			v160.ty = v168
		end
		if v160.basic then
			return p157, p158, 0
		end
	end
	local v169 = v_u_4[v160.track]
	return p157 + v163 * ((v160.move[2] - v169.baseX) * v162), p158 + v160.move[3] * v162, v160.move[3] * v162
end
function v6.Actor(p170, p171) -- name: Actor
	-- upvalues: (copy) v_u_2, (copy) v_u_10, (copy) v_u_24
	local v172 = p170.yurnetPose or (p171.awake and "a0" or "n0")
	local v173 = p171.side == 2
	local v174 = 154 / (p171.awake and v_u_2.height.awake or v_u_2.height.normal)
	local v175 = p170.image
	v175.AnchorPoint = v_u_10
	v175.ScaleType = Enum.ScaleType.Stretch
	v175.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_24(v175, v_u_2.poses[v172], 85, 180, v174, v173)
	p170.bodyHeight = 154
end
local function v_u_192(p176, p177, p178, p179, p180, p181, p182, p183, p184, p185, p186) -- name: panel
	-- upvalues: (copy) v_u_7
	p176.Rotation = 0
	if p176.Image ~= p177 then
		p176.Image = p177
	end
	local v187 = Vector2.new
	if p186 then
		p178 = p178 + p180 or p178
	end
	p176.ImageRectOffset = v187(p178, p179)
	local v188 = Vector2.new
	if p186 then
		p180 = -p180 or p180
	end
	p176.ImageRectSize = v188(p180, p181)
	p176.Position = UDim2.fromOffset((p182 + p183) * 0.5, (v_u_7(p184)))
	local v189 = UDim2.fromOffset
	local v190 = p183 - p182
	local v191 = math.abs(v190)
	p176.Size = v189(math.max(1, v191), (v_u_7(p185)))
	p176.Visible = true
end
local function v_u_229(p_u_193, p194, p195, p_u_196, p_u_197) -- name: basic
	-- upvalues: (copy) v_u_1
	local v_u_198 = p_u_197 and -1 or 1
	local v_u_199 = p195.cell
	local v_u_200 = v_u_1.Basic[p195.basic]
	local v_u_201 = p194.x + v_u_198 * 58 * p_u_196
	local v_u_202 = p194.y - 70 * p_u_196
	local v203 = (p195.tx - v_u_201) * v_u_198
	local v_u_204 = math.max(40, v203)
	local v_u_205 = p195.ty - p194.y
	local v206 = v_u_204 * v_u_204 + v_u_205 * v_u_205
	local v207 = math.sqrt(v206)
	local v_u_208 = v_u_204 / v207
	local v_u_209 = v_u_205 / v207
	local function v227(p210, p211, p212, p213, p214) -- name: piece
		-- upvalues: (copy) p_u_193, (copy) v_u_200, (copy) v_u_199, (copy) p_u_197, (copy) v_u_198, (copy) v_u_205, (copy) v_u_204, (copy) v_u_201, (copy) v_u_208, (copy) p_u_196, (copy) v_u_209, (copy) v_u_202
		local v215 = p_u_193.fx[p210]
		if v215.Parent ~= p_u_193.front.Parent then
			v215.Parent = p_u_193.front.Parent
			v215.ZIndex = 95
		end
		local v216 = v_u_200
		local v217 = v_u_199[2] + p211
		local v218 = v_u_199[3]
		local v219 = p_u_197
		if v215.Image ~= v216 then
			v215.Image = v216
		end
		local v220 = Vector2.new
		if v219 then
			v217 = v217 + p212 or v217
		end
		v215.ImageRectOffset = v220(v217, v218)
		local v221 = Vector2.new
		if v219 then
			p212 = -p212 or p212
		end
		v215.ImageRectSize = v221(p212, 160)
		local v222 = (p213 + p214) * 0.5
		local v223 = v_u_198
		local v224 = v_u_205
		local v225 = v_u_204
		local v226 = math.atan2(v224, v225)
		v215.Rotation = v223 * math.deg(v226)
		v215.Position = UDim2.fromOffset(v_u_201 + v_u_198 * (v222 * v_u_208 - p_u_196 * v_u_209), v_u_202 + v222 * v_u_209 + p_u_196 * v_u_208)
		v215.Size = UDim2.fromOffset(p214 - p213 + 1, 320 * p_u_196)
		v215.Visible = true
	end
	if 126 * p_u_196 < v207 then
		v227(1, 0, 88, -153 * p_u_196, 23 * p_u_196)
		v227(2, 88, 64, 23 * p_u_196, v207 - 91 * p_u_196)
		v227(3, 152, 96, v207 - 91 * p_u_196, v207 + 101 * p_u_196)
	else
		for _, v228 in p_u_193.fx do
			v228.Visible = false
		end
		v227(1, 0, 248, v207 * -153 / 242, v207 * 343 / 242)
	end
end
local function v_u_277(p230, p_u_231, p232, p_u_233, p_u_234, p_u_235) -- name: drawSpell
	-- upvalues: (copy) v_u_4, (copy) v_u_192, (copy) v_u_1, (copy) v_u_7, (copy) v_u_8
	local v_u_236 = v_u_4[p_u_233.track]
	local v_u_237 = p_u_234 and -1 or 1
	local v238 = v_u_236.front[p_u_233.frame]
	local v239 = v_u_236.frames[p_u_233.frame]
	local v240 = p230.c.designWidth or 1280
	local v241 = p_u_234 and v240 - p_u_231.x or p_u_231.x
	local v_u_242 = p_u_231.y
	local function v252(p243, p244, p245, p246, p247, p248) -- name: layer
		-- upvalues: (copy) p_u_231, (copy) p_u_233, (copy) p_u_235, (copy) v_u_237, (copy) v_u_242, (copy) v_u_236, (ref) v_u_192, (ref) v_u_1, (ref) v_u_7, (copy) p_u_234
		if p244 then
			if p243.Parent ~= p245 then
				p243.Parent = p245
			end
			p243.ZIndex = p246
			local v249 = p_u_231.x + ((p244[6] - p_u_233.move[2] - 58) * p247 + 58 * p_u_235) * v_u_237
			local v250 = v249 + p244[8] * p247 * v_u_237
			local v251 = v_u_242 + (p244[7] + p244[9] * 0.5 - v_u_236.baseY) * p248
			v_u_192(p243, v_u_1.Spell[p244[1]], p244[2], p244[3], p244[4], p244[5], v_u_7(v249), v_u_7(v250), v251, p244[9] * p248, p_u_234)
		else
			p243.Visible = false
		end
	end
	if p_u_233.track == 1 then
		local v253 = p232.fx[1]
		if v239 then
			if v253.Parent ~= p230.ground then
				v253.Parent = p230.ground
			end
			v253.ZIndex = 20
			local v254 = p230.c.designHeight or 720
			local v255 = p230.clock - p_u_233.at
			local v256 = math.max(0, v255)
			local v257 = v_u_8((v256 - 0.84) / 0.9400000000000001, 0, 1)
			local v258 = v257 * v257 * (3 - v257 * 2)
			local v259 = v_u_8((v256 - 3.63) / 0.8100000000000005, 0, 1)
			local v260 = v258 * (1 - v259 * v259 * (3 - v259 * 2))
			local v261 = v_u_192
			local v262 = v_u_1.Spell[v239[1]]
			local v263 = v239[2]
			local v264 = v239[3]
			local v265 = v239[4]
			local v266 = v239[5]
			local v267 = v239[6]
			local v268 = p_u_231.x + (v267 - p_u_233.move[2]) * p_u_235 * v_u_237
			local v269 = v_u_7(v268 + ((p_u_234 and v240 and v240 or 0) + v_u_237 * v267 * (v240 + 10) / 640 - 5 * v_u_237 - v268) * v260)
			local v270 = v239[6] + v239[8]
			local v271 = p_u_231.x + (v270 - p_u_233.move[2]) * p_u_235 * v_u_237
			v261(v253, v262, v263, v264, v265, v266, v269, v_u_7(v271 + ((p_u_234 and v240 and v240 or 0) + v_u_237 * v270 * (v240 + 10) / 640 - 5 * v_u_237 - v271) * v260), v254 * (v239[7] + v239[9] * 0.5 - 25) / 310, v254 * v239[9] / 310, p_u_234)
		else
			v253.Visible = false
		end
	else
		local v272 = p_u_233.tx
		if v272 then
			local v273 = v_u_237 * (p_u_233.tx - p_u_231.x)
			v272 = math.max(150, v273)
		end
		local v274
		if p_u_233.track == 2 then
			local v275 = (v240 - v241 + 12) / (640 - p_u_233.move[2])
			v274 = math.max(p_u_235, v275)
		elseif p_u_233.track == 3 and v272 then
			v274 = v_u_8(v272 / 312, p_u_235 * 0.86, p_u_235 * 1.37)
		elseif p_u_233.track == 4 then
			v274 = v_u_8((v240 - v241 - 22) / (640 - p_u_233.move[2]), p_u_235 * 0.82, p_u_235 * 1.25)
		else
			v274 = p_u_235
		end
		v252(p232.fx[1], v239, p230.actors, 91, v274, p_u_235)
	end
	v252(p232.fx[2], v238, p230.effects, 96, p_u_235, p_u_235)
	for v276 = 3, #p232.fx do
		p232.fx[v276].Visible = false
	end
end
local function v_u_298(p278, p279, p280, p281) -- name: draw
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_9, (copy) v_u_1, (copy) v_u_24, (copy) v_u_105, (copy) v_u_123, (copy) v_u_229, (copy) v_u_277
	local v282 = p278.clock
	local v283 = p278.c.b
	if p280 and (p280.x and (p280.data.key == "yurnet" and (not p280.retire and (p280.frame.Visible and (p280.data.hp > 0 and (not v283.done or v283.time + 0.74 > v282)))))) then
		local v284 = p280.data.side == 2
		local v285 = p280.data.awake
		local v286 = p279.cast
		local v287 = 154 / (v285 and v_u_2.height.awake or v_u_2.height.normal)
		if p281 and v285 then
			local v288 = v_u_9(v282 * v_u_2.aura.fps) % #v_u_2.aura.frames + 1
			local v289 = p279.pins[v_u_1.Actor[v_u_2.aura.frames[v288][1]]]
			local v290 = p279.pins[v_u_1.Actor[v_u_2.aura.front[v288][1]]]
			if p279.auraFrame and (p279.back.IsLoaded and p279.front.IsLoaded) and (v289 and not v289.IsLoaded or v290 and not v290.IsLoaded) then
				v288 = p279.auraFrame
			end
			p279.auraFrame = v288
			v_u_24(p279.back, v_u_2.aura.frames[v288], p280.x, p280.y, 154 / v_u_2.aura.height, v284)
			v_u_24(p279.front, v_u_2.aura.front[v288], p280.x, p280.y, 154 / v_u_2.aura.height, v284)
			p279.back.ImageTransparency = 0.08
			p279.front.ImageTransparency = 0
		else
			p279.back.Visible = false
			p279.front.Visible = false
			p279.auraFrame = nil
		end
		v_u_105(p278, p279, v285, p281, v286 and (v286.track or 0) or 0, v286 and (v286.frame or 1) or 1)
		if v286 and (v286.cell or v286.move) then
			v_u_123(p278, p279, v286.idx, v282 - v286.at)
			if p281 then
				if (v286.j <= 2 or v286.track == 3) and not (v286.tx and v286.ty) then
					local v291, v292 = p278:Point(v286.target, true)
					v286.tx = v291
					v286.ty = v292
				end
				if v286.j <= 2 then
					v_u_229(p279, p280, v286, v287, v284)
				else
					v_u_277(p278, p280, p279, v286, v284, v287)
				end
			else
				for _, v293 in p279.fx do
					v293.Visible = false
				end
				return
			end
		else
			if p279.current then
				local v294 = p279.voices[p279.current]
				v294:Stop()
				v294.TimePosition = v_u_5[p279.current].start
				p279.current = nil
			end
			for _, v295 in p279.fx do
				v295.Visible = false
			end
			return
		end
	else
		p279.cast = nil
		p279.back.Visible = false
		p279.front.Visible = false
		for _, v296 in p279.fx do
			v296.Visible = false
		end
		if p279.current then
			local v297 = p279.voices[p279.current]
			v297:Stop()
			v297.TimePosition = v_u_5[p279.current].start
			p279.current = nil
		end
		return
	end
end
function v6.Update(p299, p300) -- name: Update
	-- upvalues: (copy) v_u_298
	for v301, v302 in p299.yurnet do
		v_u_298(p299, v302, p299.views[v301], p300)
	end
end
return table.freeze(v6)
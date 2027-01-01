-- Path : ReplicatedStorage.ManhwaPixel.FreyCombat
local v_u_1 = require(script.Parent.FreyAssets)
local v_u_2 = require(script.Parent.FreySpells)
local v_u_3 = require(script.Parent.FreyUltimateV02)
local v_u_4 = {}
local v_u_5 = require(script.Parent.FreyBasic)
local v_u_6 = math.round
local v_u_7 = math.clamp
local v_u_8 = {
	{
		{
			-6,
			0.3,
			0.6,
			0.76,
			0.87
		},
		{
			12,
			0.78,
			0.91,
			1.11,
			1.57
		},
		{
			-7,
			1.5,
			1.72,
			1.8,
			1.93
		},
		{
			15,
			1.81,
			1.94,
			2.49,
			2.95
		}
	},
	{
		{
			-10,
			0.33,
			1.23,
			1.41,
			1.65
		},
		{
			19,
			1.45,
			1.62,
			1.66,
			2.02
		},
		{
			-8,
			1.65,
			2,
			2.82,
			3.67
		}
	},
	{
		{
			8,
			1.25,
			1.54,
			1.64,
			1.86
		},
		{
			-4,
			1.7,
			1.91,
			2.31,
			2.73
		}
	},
	{
		{
			-7,
			0.26,
			0.74,
			0.8,
			1.26
		},
		{
			7,
			1.9,
			2.13,
			2.85,
			3.23
		},
		{
			12,
			3.82,
			3.95,
			4.26,
			4.85
		}
	}
}
local v_u_9 = {
	{
		0.3,
		0,
		0.61,
		4,
		0.83,
		3,
		1.28,
		2,
		1.55,
		0,
		1.86,
		4,
		2.56,
		5,
		2.77,
		2,
		2.95,
		4
	},
	{
		0.25,
		0,
		0.43,
		3,
		1.25,
		4,
		1.49,
		3,
		1.6,
		2,
		2.8,
		5,
		3.33,
		2,
		3.82,
		4
	},
	{
		0.4,
		0,
		0.81,
		4,
		1.24,
		3,
		1.45,
		5,
		2.4,
		2,
		2.72,
		4
	},
	{
		0.28,
		0,
		0.78,
		4,
		1.24,
		3,
		2.02,
		6,
		2.51,
		2,
		3.11,
		5,
		3.42,
		3,
		3.91,
		6,
		4.52,
		2,
		4.87,
		4
	}
}
local v_u_10 = {
	0,
	0,
	10,
	6
}
local function v_u_25(p11, p12) -- name: motion
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_9
	local v13 = 0
	for _, v14 in ipairs(v_u_8[p11]) do
		local v15 = v14[1]
		local v16 = v14[2]
		local v17 = v14[3]
		local v18 = v_u_7((p12 - v16) / (v17 - v16), 0, 1)
		local v19 = v15 * (v18 * v18 * (3 - v18 * 2))
		local v20 = v14[4]
		local v21 = v14[5]
		local v22 = v_u_7((p12 - v20) / (v21 - v20), 0, 1)
		v13 = v13 + v19 * (1 - v22 * v22 * (3 - v22 * 2))
	end
	local v23 = v_u_9[p11]
	for v24 = 1, #v23, 2 do
		if p12 >= v23[v24] then
			continue
		end
		return v13, v23[v24 + 1]
	end
	return v13, 0
end
local function v_u_30(p26, p27, p28) -- name: layer
	local v29 = Instance.new("ImageLabel")
	v29.Name = p27
	v29.BackgroundTransparency = 1
	v29.Visible = false
	v29.ResampleMode = Enum.ResamplerMode.Pixelated
	v29.ScaleType = Enum.ScaleType.Stretch
	v29.ZIndex = p28
	v29.Parent = p26
	return v29
end
local function v_u_45(p31, p32, p33, p34) -- name: aura
	-- upvalues: (copy) v_u_1
	local v35 = p32 * 16
	local v36 = math.floor(v35) % 96
	local v37 = v_u_1.Aura
	local v38 = v36 / 16
	local v39 = v37[math.floor(v38) + 1]
	if p34 then
		p34 = p34[v39]
	end
	if not p34 or (p34.IsLoaded or (not p31.IsLoaded or p31.Image == v39)) then
		local v40 = v36 % 16
		local v41 = v40 % 4 * 256
		local v42 = v40 / 4
		local v43 = math.floor(v42) * 256
		if p31.Image ~= v39 then
			p31.Image = v39
		end
		local v44 = Vector2.new
		if p33 then
			v41 = v41 + 256 or v41
		end
		p31.ImageRectOffset = v44(v41, v43)
		p31.ImageRectSize = Vector2.new(p33 and -256 or 256, 256)
	end
end
function v_u_4.Portrait(p_u_46, p47, p48) -- name: Portrait
	-- upvalues: (copy) v_u_1
	local v49 = p_u_46:GetAttribute("BoxSize")
	if v49 then
		p_u_46.Position = UDim2.fromOffset(p_u_46:GetAttribute("BoxX"), p_u_46:GetAttribute("BoxY"))
		p_u_46.Size = UDim2.fromOffset(v49, v49)
	end
	local v50 = p_u_46:GetAttribute("PortraitCrop")
	p_u_46:SetAttribute("PortraitArt", "Frey")
	p_u_46:SetAttribute("PortraitMode", v50 and "bust" or "full")
	p_u_46:SetAttribute("SpriteFrame", nil)
	local v51 = v_u_1.Actor
	local v52 = (p47 and 8 or 0) + (v50 and 7 or 0)
	local v53 = v52 % 4 * 256
	local v54 = v52 / 4
	local v55 = math.floor(v54) * 256
	if p_u_46.Image ~= v51 then
		p_u_46.Image = v51
	end
	p_u_46.ImageRectOffset = Vector2.new(v53, v55)
	p_u_46.ImageRectSize = Vector2.new(256, 256)
	if p47 and (p48 and not v50) then
		local v56 = p_u_46.Parent
		local v57 = p_u_46.ZIndex
		local v_u_58 = Instance.new("ImageLabel")
		v_u_58.Name = "FreyShowcase"
		v_u_58.BackgroundTransparency = 1
		v_u_58.Visible = false
		v_u_58.ResampleMode = Enum.ResamplerMode.Pixelated
		v_u_58.ScaleType = Enum.ScaleType.Stretch
		v_u_58.ZIndex = v57
		v_u_58.Parent = v56
		p_u_46.ZIndex = p_u_46.ZIndex + 1
		v_u_58.AnchorPoint = Vector2.new(0.5, 0.78547)
		v_u_58.Size = UDim2.fromOffset(v49 * 228 / 129.78, v49 * 228 / 129.78)
		v_u_58.Position = p_u_46.Position + UDim2.fromOffset(v49 * 0.5, v49 * 238 / 256)
		p_u_46.Destroying:Once(function()
			-- upvalues: (copy) v_u_58
			v_u_58:Destroy()
		end)
		task.spawn(function()
			-- upvalues: (copy) p_u_46, (copy) v_u_58, (ref) v_u_1
			local v59 = os.clock()
			while p_u_46.Parent and (v_u_58.Parent and p_u_46:GetAttribute("PortraitArt") == "Frey") do
				local v60 = v_u_58
				local v61 = (os.clock() - v59) * 16
				local v62 = math.floor(v61) % 96
				local v63 = v_u_1.Aura
				local v64 = v62 / 16
				local v65 = v63[math.floor(v64) + 1]
				local v66 = v62 % 16
				local v67 = v66 % 4 * 256
				local v68 = v66 / 4
				local v69 = math.floor(v68) * 256
				if v60.Image ~= v65 then
					v60.Image = v65
				end
				v60.ImageRectOffset = Vector2.new(v67, v69)
				v60.ImageRectSize = Vector2.new(256, 256)
				v_u_58.Visible = p_u_46.Visible
				task.wait(0.0625)
			end
			v_u_58:Destroy()
		end)
	end
	return p_u_46
end
local function v_u_82(p70, p71, p72, p73) -- name: body
	-- upvalues: (copy) v_u_6, (copy) v_u_1
	local v74 = p70.image
	local v75 = p71.side == 2
	v74.AnchorPoint = Vector2.new(0.5, 0.9296875)
	v74.ResampleMode = Enum.ResamplerMode.Pixelated
	v74.ScaleType = Enum.ScaleType.Stretch
	v74.Size = UDim2.fromOffset(173, 173)
	v74.Position = UDim2.fromOffset(85 + v_u_6(p73 * 154 / 142) * (v75 and -1 or 1), 180)
	local v76 = v_u_1.Actor
	local v77 = p72 + (p71.awake and 8 or 0)
	local v78 = v77 % 4 * 256
	local v79 = v77 / 4
	local v80 = math.floor(v79) * 256
	if v74.Image ~= v76 then
		v74.Image = v76
	end
	local v81 = Vector2.new
	if v75 then
		v78 = v78 + 256 or v78
	end
	v74.ImageRectOffset = v81(v78, v80)
	v74.ImageRectSize = Vector2.new(v75 and -256 or 256, 256)
	v74.Visible = true
	p70.bodyHeight = 154
end
function v_u_4.Actor(p83, p84, p85) -- name: Actor
	-- upvalues: (copy) v_u_82
	local v86 = 0
	local v87
	if p84.pose == "attack" and p85 < 0.72 then
		v87 = p85 < 0.11 and 4 or (p85 < 0.25 and 2 or (p85 < 0.52 and 5 or 2))
	else
		v87 = p84.pose == "run" and 1 or v86
	end
	v_u_82(p83, p84, v87, 0)
end
local v_u_88 = game:GetService("RunService")
local v_u_89
if v_u_88:IsStudio() and v_u_88:IsClient() then
	local v90 = Instance.new("AudioPlayer")
	v90.Name = "FreyV01Preload"
	v90.Volume = 0
	v90.Asset = v_u_1.Sound
	v90.Parent = script
	v_u_89 = v90 or nil
else
	v_u_89 = nil
end
local function v_u_92(p91) -- name: releaseVoice
	-- upvalues: (ref) v_u_89, (copy) v_u_88
	if v_u_89 or not (v_u_88:IsStudio() and v_u_88:IsClient()) then
		p91:Destroy()
	else
		p91:Stop()
		p91.Volume = 0
		p91.PlaybackSpeed = 1
		p91:ClearAllChildren()
		p91.Name = "FreyV01Preload"
		p91.Parent = script
		v_u_89 = p91
	end
end
local function v_u_112(p93, p94) -- name: ensure
	-- upvalues: (ref) v_u_89, (copy) v_u_1, (copy) v_u_3, (copy) v_u_30, (copy) v_u_5
	p93.frey = p93.frey or {}
	local v95 = p93.frey[p94.id]
	if v95 then
		return v95
	end
	local v96 = Instance.new("Folder")
	v96.Name = "FreyPages_" .. p94.id
	v96.Parent = p93.ground
	local v97 = v_u_89
	if not v97 then
		v97 = Instance.new("AudioPlayer")
		v97.Name = "FreyV01Preload"
		v97.Volume = 0
		v97.Asset = v_u_1.Sound
		v97.Parent = script
	end
	v_u_89 = nil
	v97.Name = "FreyVoice_" .. p94.id
	v97.Parent = p93.c.audio.root
	local v98 = Instance.new("Wire")
	v98.SourceInstance = v97
	v98.TargetInstance = p93.c.audio.master
	v98.Parent = v97
	local v99 = p93.ground
	local v100 = "FreyAura_" .. p94.id
	local v101 = Instance.new("ImageLabel")
	v101.Name = v100
	v101.BackgroundTransparency = 1
	v101.Visible = false
	v101.ResampleMode = Enum.ResamplerMode.Pixelated
	v101.ScaleType = Enum.ScaleType.Stretch
	v101.ZIndex = 26
	v101.Parent = v99
	v101.AnchorPoint = Vector2.new(0.5, 0.78546875)
	v101.Size = UDim2.fromOffset(304, 304)
	local v102 = p93.effects
	local v103 = "FreySpell_" .. p94.id
	local v104 = Instance.new("ImageLabel")
	v104.Name = v103
	v104.BackgroundTransparency = 1
	v104.Visible = false
	v104.ResampleMode = Enum.ResamplerMode.Pixelated
	v104.ScaleType = Enum.ScaleType.Stretch
	v104.ZIndex = 95
	v104.Parent = v102
	v104.AnchorPoint = Vector2.new(0.5, 0.5)
	local v105 = p93.effects
	local v106 = "FreyCast_" .. p94.id
	local v107 = Instance.new("ImageLabel")
	v107.Name = v106
	v107.BackgroundTransparency = 1
	v107.Visible = false
	v107.ResampleMode = Enum.ResamplerMode.Pixelated
	v107.ScaleType = Enum.ScaleType.Stretch
	v107.ZIndex = 95
	v107.Parent = v105
	local v108 = p93.effects
	local v109 = "FreyArc_" .. p94.id
	local v110 = Instance.new("ImageLabel")
	v110.Name = v109
	v110.BackgroundTransparency = 1
	v110.Visible = false
	v110.ResampleMode = Enum.ResamplerMode.Pixelated
	v110.ScaleType = Enum.ScaleType.Stretch
	v110.ZIndex = 95
	v110.Parent = v108
	v107.AnchorPoint = v104.AnchorPoint
	v110.AnchorPoint = v104.AnchorPoint
	local v111 = {
		["voice"] = v97,
		["halo"] = v101,
		["image"] = v104,
		["hand"] = v107,
		["line"] = v110,
		["bucket"] = v96,
		["pins"] = {}
	}
	v_u_3.Init(v111, p93, p94, v_u_30)
	if p93.c.p.settings.fx then
		v_u_5.Prime(v111, p94, v_u_30)
	end
	p93.frey[p94.id] = v111
	return v111
end
local function v_u_135(p113, p114, p115, p116, p117) -- name: warm
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2
	local v118 = p117 and (p114 * 1000 + p115 + (p116 and 10000 or 0) or -1) or -1
	if p113.key ~= v118 then
		p113.key = v118
		local v_u_119 = {}
		if p117 then
			if p116 then
				for _, v120 in ipairs(v_u_1.Aura) do
					v_u_119[v120] = true
				end
			end
			local function v127(p121, p122, p123) -- name: add
				-- upvalues: (ref) v_u_3, (copy) v_u_119, (ref) v_u_2, (ref) v_u_1
				if p121 == 2 or p121 == 4 then
					v_u_3.Prime(v_u_119, p121, p122, p123)
				else
					local v124 = v_u_2[p121].frames
					local v125 = #v124
					for v126 = p122, math.min(p123, v125) do
						v_u_119[v_u_1.FX[v124[v126][1]]] = true
					end
				end
			end
			local v128 = p114 == 2 and true or p114 == 4
			if p114 > 0 then
				v127(p114, p115, p115 + (v128 and 30 or 17))
			end
			if p114 == 0 or (v128 and 120 or #v_u_2[p114].frames) - 16 <= p115 then
				local v129 = p116 and 3 or 1
				v127(v129, 1, #v_u_2[v129].frames)
				v127(v129 + 1, 1, 32)
			end
		end
		for v130, v131 in pairs(p113.pins) do
			if v_u_119[v130] then
				continue
			end
			v131:Destroy()
			p113.pins[v130] = nil
		end
		for v132 in pairs(v_u_119) do
			if p113.pins[v132] then
				continue
			end
			local v133 = p113.bucket
			local v134 = Instance.new("ImageLabel")
			v134.Name = "AtlasPage"
			v134.BackgroundTransparency = 1
			v134.Visible = false
			v134.ResampleMode = Enum.ResamplerMode.Pixelated
			v134.ScaleType = Enum.ScaleType.Stretch
			v134.ZIndex = 1
			v134.Parent = v133
			v134.ImageRectSize = Vector2.new(128, 128)
			v134.Size = UDim2.fromOffset(1, 1)
			v134.Position = UDim2.fromOffset(2, 2)
			v134.ImageTransparency = 0.99
			v134.Image = v132
			v134.Visible = true
			p113.pins[v132] = v134
		end
	end
end
function v_u_4.Prime(p136, p137) -- name: Prime
	-- upvalues: (copy) v_u_135, (copy) v_u_112
	for _, v138 in ipairs(p137) do
		if v138.key ~= "frey" then
			continue
		end
		v_u_135(v_u_112(p136, v138), 0, 1, v138.awake, p136.c.p.settings.fx)
	end
end
function v_u_4.Clear(p139) -- name: Clear
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_92
	if p139.frey then
		for _, v140 in pairs(p139.frey) do
			v140.cast = nil
			v_u_3.Hide(v140)
			v140.image.Visible = false
			v140.hand.Visible = false
			v140.line.Visible = false
			v_u_5.Stop(v140)
			if v140.voice.IsPlaying then
				v140.voice:Stop()
			end
			if v140.ultVoice.IsPlaying then
				v140.ultVoice:Stop()
			end
			v_u_3.Clear(v140)
			v_u_5.Stop(v140, true)
			v140.halo:Destroy()
			v140.image:Destroy()
			v140.hand:Destroy()
			v140.line:Destroy()
			v_u_92(v140.voice)
			v140.bucket:Destroy()
		end
		p139.frey = nil
	end
end
function v_u_4.BasicContact(p141, p142, p143) -- name: BasicContact
	-- upvalues: (copy) v_u_5
	local v144 = v_u_5.Contact
	local v145 = p141.frey
	if v145 then
		v145 = p141.frey[p142.a]
	end
	return v144(v145, p142, p143)
end
function v_u_4.Event(p146, p147, p148) -- name: Event
	-- upvalues: (copy) v_u_112, (copy) v_u_3, (copy) v_u_5, (copy) v_u_30, (copy) v_u_4, (copy) v_u_2, (copy) v_u_10
	if p147.kind == "attack" then
		local v149 = v_u_112(p146, p148)
		v149.cast = nil
		v_u_3.Hide(v149)
		v149.image.Visible = false
		v149.hand.Visible = false
		v149.line.Visible = false
		v_u_5.Stop(v149)
		if v149.voice.IsPlaying then
			v149.voice:Stop()
		end
		if v149.ultVoice.IsPlaying then
			v149.ultVoice:Stop()
		end
		v_u_5.Begin(v149, p147, p148, v_u_30)
		return true
	end
	if p147.kind == "miss" or p147.kind == "dodge" then
		v_u_4.BasicContact(p146, p147, false)
		return false
	end
	if p147.kind == "ud1_contact" then
		local v150 = p146.frey
		if v150 then
			v150 = p146.frey[p148.id]
		end
		if v150 then
			v150 = v150.cast
		end
		if v150 then
			local v151 = v150.at - p147.castAt
			if math.abs(v151) < 0.01 then
				v150.target = p147.t
				if p146.c.p.settings.shake and p146.c.p.settings.fx then
					p146.shakeAt = p146.clock
					p146.shakePower = p147.ultimate and p147.beat == #v_u_2[v150.j].hits and 5 or 2
				end
			end
		end
		return true
	end
	local v152 = p147.kind == "special"
	if not v152 and p147.kind ~= "ud1_skill" then
		return false
	end
	local v153 = v_u_112(p146, p148)
	v153.cast = nil
	v_u_3.Hide(v153)
	v153.image.Visible = false
	v153.hand.Visible = false
	v153.line.Visible = false
	v_u_5.Stop(v153)
	if v153.voice.IsPlaying then
		v153.voice:Stop()
	end
	if v153.ultVoice.IsPlaying then
		v153.ultVoice:Stop()
	end
	local v154 = (p148.awake and 3 or 1) + (v152 and 1 or 0)
	v153.cast = {
		["j"] = v154,
		["at"] = p147.castAt or p147.time,
		["target"] = p147.t
	}
	(v152 and v153.ultVoice or v153.voice).PlaybackRegion = NumberRange.new(v_u_10[v154], v_u_10[v154] + v_u_2[v154].duration)
	if p146.c.p.settings.fx then
		p146:AbilityName(p148, p147.name)
		if v152 then
			p146:FocusStage(p147.time, v_u_2[v154].duration - 0.7)
		end
	end
	return true
end
local function v_u_164(p155, p156, p157, p158) -- name: sound
	-- upvalues: (copy) v_u_10, (copy) v_u_2, (copy) v_u_7
	local v159 = (p157 == 2 or p157 == 4) and p156.ultVoice or p156.voice
	local v160 = p155.c.b
	local v161 = p155.c.audio
	if not v159.IsReady then
		return
	end
	local v162 = v_u_10[p157] + p158
	if v160.paused or (v160.choice or (v160.rescueLeft or (v160.done or (v161.muted or (v161.volume <= 0 or (not p155.c.p.settings.sfx or (v_u_2[p157].duration - 0.04 <= p158 or v159.TimeLength - 0.025 <= v162))))))) then
		if v159.IsPlaying then
			v159:Stop()
		end
		return
	end
	v159.PlaybackSpeed = v_u_7(v160.speed or 1, 0.1, 3)
	v159.Volume = v_u_7(v161.volume * (p157 == 2 and 0.084 or (p157 == 4 and 0.089 or 0.1)), 0, 1)
	if v159.IsPlaying then
		local v163 = v159.TimePosition - v162
		if math.abs(v163) > 0.18 then
			v159.TimePosition = v162
			if not v159.IsPlaying then
				v159:Play()
			end
		end
	else
		v159.TimePosition = v162
		if not v159.IsPlaying then
			v159:Play()
		end
		return
	end
end
local v_u_165 = {
	[1] = { 258, 382 },
	[3] = { 247, 370 }
}
local function v_u_231(p166, p167, p168, p169, p170, p_u_171) -- name: draw
	-- upvalues: (copy) v_u_2, (copy) v_u_135, (copy) v_u_3, (copy) v_u_7, (copy) v_u_165, (copy) v_u_6, (copy) v_u_1
	local v172 = v_u_2[p169.j]
	local v173 = (p170 - v172.start) * v172.fps + 0.00001
	local v174 = math.floor(v173) + 1
	v_u_135(p168, p169.j, math.max(1, v174), p167.data.awake, true)
	local v_u_175 = v172.frames[v174]
	if v_u_175 then
		local v_u_176 = p_u_171 and -1 or 1
		local v177 = p166.views[p169.target]
		local v178 = p169.j
		if v177 and (v177.x and v177.data.hp > 0) then
			local v179 = v177.x
			local v180 = v177.y
			p169.tx = v179
			p169.ty = v180 - v_u_7((v177.bodyHeight or 150) * 0.5, 55, 111)
		elseif not p169.tx then
			local v181, v182 = p166:Point(p169.target)
			p169.tx = v181
			p169.ty = v182
		end
		local v_u_183 = p167.x
		local v_u_184 = p167.y - 77
		local v185 = p169.ty - v_u_184
		local v186 = (p169.tx - v_u_183) * v_u_176
		local v187 = math.max(128, v186)
		local v188 = v185 * v185 + v187 * v187
		local v_u_189 = math.sqrt(v188)
		local v_u_190 = v187 / v_u_189
		local v_u_191 = v185 / v_u_189
		local v192 = math.atan2(v185, v187)
		local v_u_193 = math.deg(v192) * v_u_176
		local v_u_194 = v_u_165[v178][1]
		local v_u_195 = v_u_165[v178][2]
		local v196 = v_u_189 / 286
		local v197 = math.min(1.0845070422535212, v196)
		local v198 = v197 * 1.07
		local v199 = v_u_189 / 325
		local v_u_200 = math.min(v198, v199)
		local v201 = v197 * 1.15
		local v202 = v_u_189 / 325
		local v_u_203 = math.min(v201, v202)
		local v204 = v_u_6(v_u_175[9] * v197)
		local v_u_205 = math.max(1, v204)
		local v_u_206 = (v_u_175[7] + v_u_175[9] * 0.5 - 210) * v197
		local function v228(p207, p208, p209) -- name: part
			-- upvalues: (copy) v_u_175, (copy) v_u_194, (copy) v_u_200, (copy) v_u_195, (copy) v_u_189, (copy) v_u_203, (ref) v_u_1, (copy) p_u_171, (copy) v_u_183, (copy) v_u_176, (copy) v_u_190, (copy) v_u_206, (copy) v_u_191, (ref) v_u_6, (copy) v_u_184, (copy) v_u_193, (copy) v_u_205
			if p209 <= p208 then
				p207.Visible = false
			else
				local v210 = v_u_175[6] + p208 * v_u_175[8] / v_u_175[4]
				local v211
				if v210 <= v_u_194 then
					v211 = (v210 - 145) * v_u_200
				elseif v_u_195 <= v210 then
					v211 = v_u_189 + (v210 - 470) * v_u_203
				else
					local v212 = (v_u_194 - 145) * v_u_200
					v211 = v212 + (v_u_189 + (v_u_195 - 470) * v_u_203 - v212) * (v210 - v_u_194) / (v_u_195 - v_u_194)
				end
				local v213 = v_u_175[6] + p209 * v_u_175[8] / v_u_175[4]
				local v214
				if v213 <= v_u_194 then
					v214 = (v213 - 145) * v_u_200
				elseif v_u_195 <= v213 then
					v214 = v_u_189 + (v213 - 470) * v_u_203
				else
					local v215 = (v_u_194 - 145) * v_u_200
					v214 = v215 + (v_u_189 + (v_u_195 - 470) * v_u_203 - v215) * (v213 - v_u_194) / (v_u_195 - v_u_194)
				end
				local v216 = (v211 + v214) * 0.5
				local v217 = v_u_1.FX[v_u_175[1]]
				local v218 = v_u_175[2] + p208
				local v219 = v_u_175[3]
				local v220 = p209 - p208
				local v221 = v_u_175[5]
				local v222 = p_u_171
				if p207.Image ~= v217 then
					p207.Image = v217
				end
				local v223 = Vector2.new
				if v222 then
					v218 = v218 + v220 or v218
				end
				p207.ImageRectOffset = v223(v218, v219)
				local v224 = Vector2.new
				if v222 then
					v220 = -v220 or v220
				end
				p207.ImageRectSize = v224(v220, v221)
				p207.Position = UDim2.fromOffset(v_u_6(v_u_183 + v_u_176 * (v216 * v_u_190 - v_u_206 * v_u_191)), (v_u_6(v_u_184 + v216 * v_u_191 + v_u_206 * v_u_190)))
				p207.Rotation = v_u_193
				local v225 = UDim2.fromOffset
				local v226 = v214 - v211
				local v227 = math.ceil(v226)
				p207.Size = v225(math.max(1, v227), v_u_205)
				p207.Visible = true
			end
		end
		local v229 = v_u_7(v_u_6((v_u_194 - v_u_175[6]) * v_u_175[4] / v_u_175[8]), 0, v_u_175[4])
		local v230 = v_u_7(v_u_6((v_u_195 - v_u_175[6]) * v_u_175[4] / v_u_175[8]), 0, v_u_175[4])
		v228(p168.hand, 0, v229)
		v228(p168.line, v229, v230)
		v228(p168.image, v230, v_u_175[4])
	else
		v_u_3.Hide(p168)
		p168.image.Visible = false
		p168.hand.Visible = false
		p168.line.Visible = false
	end
end
local function v_u_248(p232, p233, p234, p235) -- name: step
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_135, (copy) v_u_2, (copy) v_u_25, (copy) v_u_82, (copy) v_u_164, (copy) v_u_231, (copy) v_u_45, (copy) v_u_6
	local v236 = p232.clock
	local v237 = p232.c.b
	if p234 and (p234.x and (not p234.retire and (p234.frame.Visible and (p234.data.hp > 0 and (not v237.done or v237.time + 0.74 > v236))))) then
		local v238 = p234.data
		local v239 = v238.side == 2
		local v240 = p233.cast
		if v240 and (v237.choice or (v240.at + v_u_2[v240.j].duration <= v236 or v236 < v240.at - 0.2)) then
			p233.cast = nil
			v_u_3.Hide(p233)
			p233.image.Visible = false
			p233.hand.Visible = false
			p233.line.Visible = false
			v_u_5.Stop(p233)
			if p233.voice.IsPlaying then
				p233.voice:Stop()
			end
			if p233.ultVoice.IsPlaying then
				p233.ultVoice:Stop()
				v240 = nil
			else
				v240 = nil
			end
		end
		if v240 then
			local v241 = v236 - v240.at
			local v242 = math.max(0, v241)
			local v243, v244 = v_u_25(v240.j, v242)
			v_u_82(p234, v238, v244, v243)
			v_u_164(p232, p233, v240.j, v242)
			if p235 then
				if v240.j == 2 or v240.j == 4 then
					local v245 = v242 * 20 + 0.00001
					local v246 = math.floor(v245) + 1
					v_u_135(p233, v240.j, v246, v238.awake, true)
					v_u_3.Draw(p232, p234, p233, v240, v246, v239, 154, v243)
				else
					v_u_231(p232, p234, p233, v240, v242, v239)
				end
			end
		end
		if not (v240 and p235) then
			v_u_3.Hide(p233)
			p233.image.Visible = false
			p233.hand.Visible = false
			p233.line.Visible = false
			v_u_135(p233, 0, 1, v238.awake, p235)
		end
		if p233.basic then
			v_u_5.Step(p232, p233, p234, p235, v_u_82, 154)
		end
		local v247 = p233.halo
		if p235 then
			p235 = v238.awake == true
		end
		v247.Visible = p235
		if p233.halo.Visible then
			v_u_45(p233.halo, v236, v239, p233.pins)
			p233.halo.Position = UDim2.fromOffset(v_u_6(p234.x) + p234.image.Position.X.Offset - 85, (v_u_6(p234.y)))
		end
	else
		p233.cast = nil
		v_u_3.Hide(p233)
		p233.image.Visible = false
		p233.hand.Visible = false
		p233.line.Visible = false
		v_u_5.Stop(p233)
		if p233.voice.IsPlaying then
			p233.voice:Stop()
		end
		if p233.ultVoice.IsPlaying then
			p233.ultVoice:Stop()
		end
		p233.halo.Visible = false
		v_u_135(p233, 0, 1, false, false)
	end
end
function v_u_4.Update(p249, p250) -- name: Update
	-- upvalues: (copy) v_u_248
	for v251, v252 in pairs(p249.frey) do
		v_u_248(p249, v252, p249.views[v251], p250)
	end
end
return table.freeze(v_u_4)
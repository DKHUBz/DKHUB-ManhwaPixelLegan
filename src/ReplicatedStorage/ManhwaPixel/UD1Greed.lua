-- Path : ReplicatedStorage.ManhwaPixel.UD1Greed
local v_u_1 = require(script.Parent.UD1GreedAtlas)
local v2 = {}
local v_u_3 = math.clamp
local v_u_4 = math.round
local v_u_5 = math.sin
local function v_u_22(p6, p7, p8, p9, p10, p11, p12, p13, p14, p15) -- name: paint
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v16 = p6.paint[p7]
	if not v16 then
		v16 = {}
		p6.paint[p7] = v16
	end
	if v16.rect ~= p9 or v16.dir ~= p10 then
		if p7.Image ~= p8 then
			p7.Image = p8
		end
		p7.ImageRectOffset = Vector2.new(p9[1] + (p10 < 0 and (p9[3] or 0) or 0), p9[2])
		p7.ImageRectSize = Vector2.new(p10 * p9[3], p9[4])
		v16.rect = p9
		v16.dir = p10
	end
	local v17 = v_u_4(p11 + p10 * (p9[5] * 0.5 - p9[7]) * p13)
	local v18 = v_u_4(p12 + (p9[6] * 0.5 - p9[8]) * p13)
	if v17 ~= v16.x or v18 ~= v16.y then
		p7.Position = UDim2.fromOffset(v17, v18)
		v16.x = v17
		v16.y = v18
	end
	local v19 = v_u_4(p9[5] * p13)
	local v20 = v_u_4(p9[6] * p13)
	if v16.w ~= v19 or v16.h ~= v20 then
		p7.Size = UDim2.fromOffset(v19, v20)
		v16.w = v19
		v16.h = v20
	end
	local v21 = 1 - v_u_3(p14 or 1, 0, 1)
	if v16.tr ~= v21 then
		p7.ImageTransparency = v21
		v16.tr = v21
	end
	if p15 ~= nil and p7.Visible ~= p15 then
		p7.Visible = p15
	end
end
local v_u_23 = {
	0,
	0.26,
	0.54,
	0.63,
	0.7,
	0.78,
	1.18,
	1.38,
	1.46,
	1.53,
	2.01,
	2.14,
	2.22,
	2.3,
	2.54,
	2.76,
	2.88,
	2.94,
	3.04,
	3.13,
	3.19,
	3.27,
	3.39,
	3.44,
	3.53,
	3.62,
	3.74,
	3.86,
	4.02
}
local v_u_24 = {
	1,
	2,
	3,
	4,
	5,
	6,
	7,
	8,
	9,
	10,
	11,
	12,
	13,
	14,
	15,
	16,
	3,
	4,
	6,
	7,
	8,
	10,
	11,
	12,
	14,
	18,
	19,
	18,
	1
}
local function v_u_43(p25, p26, p27, p28, p29, p30, p31, p32, p33) -- name: aura
	-- upvalues: (copy) v_u_23, (copy) v_u_24, (copy) v_u_1, (copy) v_u_4
	local v34 = p25:FindFirstChild("UD1Aura")
	if v34 and not v34:IsA("ImageLabel") then
		v34:Destroy()
		v34 = nil
	end
	if not v34 then
		local v35 = p25.ZIndex
		v34 = Instance.new("ImageLabel")
		v34.Name = "UD1Aura"
		v34.BackgroundTransparency = 1
		v34.BorderSizePixel = 0
		v34.ResampleMode = Enum.ResamplerMode.Pixelated
		v34.AnchorPoint = Vector2.new(0.5, 0.5)
		v34.ZIndex = v35
		v34.Parent = p25
	end
	local v36 = p27 % 4.2
	local v37 = 1
	for v38 = 2, #v_u_23 do
		if v36 < v_u_23[v38] then
			break
		end
		v37 = v_u_24[v38]
	end
	local v39 = p28 > 0 and (p32 and 20 or (p28 > 0.52 and 19 or (p28 > 0.16 and 18 or 17))) or v37
	local v40 = v_u_1.Aura[v39]
	if v34:GetAttribute("EyeCell") ~= v39 * p26 then
		local v41 = v_u_1.Sheets[v40[9]]
		if v34.Image ~= v41 then
			v34.Image = v41
		end
		v34.ImageRectOffset = Vector2.new(v40[1] + (p26 < 0 and (v40[3] or 0) or 0), v40[2])
		v34.ImageRectSize = Vector2.new(p26 * v40[3], v40[4])
		v34:SetAttribute("EyeCell", v39 * p26)
	end
	local v42 = p31 / 136
	v34.ZIndex = p25.ZIndex
	v34.Size = UDim2.fromOffset(v_u_4(v40[5] * v42), (v_u_4(v40[6] * v42)))
	v34.Position = UDim2.fromOffset(v_u_4(p29 + p26 * (v40[5] * 0.5 - v40[7]) * v42), (v_u_4(p30 + (v40[6] * 0.5 - v40[8]) * v42)))
	v34.ImageTransparency = p33 or 0
	v34.Visible = true
end
function v2.Portrait(p_u_44, p45) -- name: Portrait
	-- upvalues: (copy) v_u_1
	local v46 = p_u_44:FindFirstChild("UD1Preview")
	if v46 and not v46:IsA("ImageLabel") then
		v46:Destroy()
	end
	local v47 = p_u_44:FindFirstChild("UD1Aura")
	if v47 then
		v47:Destroy()
	end
	local v_u_48 = p_u_44:FindFirstChild("UD1Preview")
	if not v_u_48 then
		local v49 = p_u_44.ZIndex + 1
		v_u_48 = Instance.new("ImageLabel")
		v_u_48.Name = "UD1Preview"
		v_u_48.BackgroundTransparency = 1
		v_u_48.BorderSizePixel = 0
		v_u_48.ResampleMode = Enum.ResamplerMode.Pixelated
		v_u_48.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_48.ZIndex = v49
		v_u_48.Parent = p_u_44
	end
	local v50 = p_u_44:GetAttribute("BoxSize") or p_u_44.Size.X.Offset
	p_u_44.Image = ""
	p_u_44.Position = UDim2.fromOffset(p_u_44:GetAttribute("BoxX") or 0, p_u_44:GetAttribute("BoxY") or 0)
	p_u_44.Size = UDim2.fromOffset(v50, v50)
	local v51 = (p45 and v_u_1.Awake or v_u_1.Base)[1]
	local v52 = v_u_1.Sheets[v51[9]]
	if v_u_48.Image ~= v52 then
		v_u_48.Image = v52
	end
	v_u_48.ImageRectOffset = Vector2.new(v51[1] + 0, v51[2])
	v_u_48.ImageRectSize = Vector2.new(1 * v51[3], v51[4])
	local v53 = v51[5]
	local v54 = v51[6]
	local v55 = 0.97 / math.max(v53, v54)
	v_u_48.Position = UDim2.fromScale(0.5, 0.99 - v51[6] * v55 * 0.5)
	v_u_48.Size = UDim2.fromScale(v51[5] * v55, v51[6] * v55)
	v_u_48.ImageColor3 = p_u_44.ImageColor3
	v_u_48.ImageTransparency = p_u_44.ImageTransparency
	v_u_48.Visible = true
	p_u_44:SetAttribute("PortraitArt", "UD1_3")
	p_u_44:SetAttribute("SpriteFrame", p45 and 4 or 0)
	if not v_u_48:GetAttribute("FollowsParent") then
		v_u_48:SetAttribute("FollowsParent", true)
		local v_u_57 = p_u_44.Changed:Connect(function(p56)
			-- upvalues: (copy) v_u_48, (copy) p_u_44
			if p56 == "ImageColor3" or p56 == "ImageTransparency" then
				v_u_48[p56] = p_u_44[p56]
			end
		end)
		v_u_48.Destroying:Once(function()
			-- upvalues: (copy) v_u_57
			v_u_57:Disconnect()
		end)
	end
	return true
end
function v2.Showcase(p_u_58, p59) -- name: Showcase
	-- upvalues: (copy) v_u_43
	if p59 then
		local v_u_60 = (p_u_58:GetAttribute("GreedShow") or 0) + 1
		p_u_58:SetAttribute("GreedShow", v_u_60)
		task.spawn(function()
			-- upvalues: (copy) p_u_58, (copy) v_u_60, (ref) v_u_43
			while p_u_58.Parent and (p_u_58:GetAttribute("GreedShow") == v_u_60 and (p_u_58:GetAttribute("PortraitArt") == "UD1_3" and p_u_58:GetAttribute("SpriteFrame") == 4)) do
				local v61 = p_u_58:GetAttribute("BoxSize") or p_u_58.Size.X.Offset
				if p_u_58.Visible and (p_u_58.ImageTransparency < 0.98 and p_u_58.ImageColor3 ~= Color3.new()) then
					v_u_43(p_u_58, 1, os.clock(), 0, v61 * 0.5, v61 * 0.99, v61 * 0.68, false, p_u_58.ImageTransparency)
				else
					local v62 = p_u_58:FindFirstChild("UD1Aura")
					if v62 then
						v62.Visible = false
					end
				end
				task.wait(0.065)
			end
		end)
	end
end
local function v_u_67(p63, p64) -- name: voice
	-- upvalues: (copy) v_u_1
	if not (p63 and (p63.root and p63.master)) then
		return nil
	end
	local v65 = Instance.new("AudioPlayer")
	v65.Name = p64
	v65.Volume = 0
	v65.Asset = v_u_1.Sound
	v65.Parent = p63.root
	local v66 = Instance.new("Wire")
	v66.SourceInstance = v65
	v66.TargetInstance = p63.master
	v66.Parent = v65
	return v65
end
local v_u_68 = false
local v_u_69 = false
local v_u_70 = 0
local function v_u_81() -- name: warm
	-- upvalues: (copy) v_u_1, (ref) v_u_69, (ref) v_u_68, (ref) v_u_70
	if v_u_1.Sound == "" then
		return
	elseif not v_u_69 and (not v_u_68 and os.clock() >= v_u_70) then
		v_u_69 = true
		task.defer(function()
			-- upvalues: (ref) v_u_1, (ref) v_u_68, (ref) v_u_69, (ref) v_u_70
			local v_u_71 = {}
			for _, v72 in ipairs(v_u_1.Sheets) do
				local v73 = Instance.new("ImageLabel")
				v73.Image = v72
				table.insert(v_u_71, v73)
			end
			local v_u_74 = {}
			local v77, v78 = pcall(function()
				-- upvalues: (copy) v_u_71, (copy) v_u_74
				game:GetService("ContentProvider"):PreloadAsync(v_u_71, function(p75, p76)
					-- upvalues: (ref) v_u_74
					if p76 == Enum.AssetFetchStatus.Success then
						v_u_74[p75] = true
					end
				end)
			end)
			local v79 = v77
			for _, v80 in v_u_71 do
				if not (v_u_74[v80.Image] or v80.IsLoaded) then
					v77 = false
				end
				v80:Destroy()
			end
			v_u_68 = v77
			v_u_69 = false
			v_u_70 = os.clock() + 5
			if not v79 then
				warn("Greed A preload", v78)
			end
		end)
	end
end
function v2.Ready() -- name: Ready
	-- upvalues: (copy) v_u_81, (ref) v_u_68
	v_u_81()
	return v_u_68
end
local v_u_82 = {
	3,
	3,
	3,
	5,
	3,
	3,
	3,
	3,
	2,
	2,
	2,
	3,
	2,
	2,
	2,
	2
}
local function v_u_86(p83, p84) -- name: park
	if p84 and (p84.resident and not p84.hold[p83]) then
		p83.Visible = false
	else
		if p84 and p84.paint[p83] then
			local v85 = p84.paint[p83]
			table.clear(v85)
		end
		p83.ImageRectOffset = Vector2.zero
		p83.ImageRectSize = Vector2.one
		p83.Size = UDim2.fromOffset(1, 1)
		p83.Position = UDim2.fromOffset(1, 1)
		p83.ImageTransparency = 0.99
	end
end
local function v_u_97(p87) -- name: state
	-- upvalues: (copy) v_u_82, (copy) v_u_1, (copy) v_u_81
	if p87.greedA then
		return p87.greedA
	end
	local v88 = {
		["pool"] = nil,
		["used"] = 0,
		["casts"] = nil,
		["voices"] = nil,
		["awake"] = nil,
		["tracks"] = nil,
		["pool"] = {},
		["casts"] = {},
		["voices"] = {},
		["awake"] = {},
		["tracks"] = {}
	}
	p87.greedA = v88
	v88.paint = setmetatable({}, {
		["__mode"] = "k"
	})
	v88.pins = {}
	v88.layers = {}
	v88.counts = {}
	v88.prev = {}
	v88.hold = {}
	for v89, v90 in v_u_82 do
		v88.layers[v89] = {}
		for _ = 1, v90 do
			local v91 = v88.pins
			local v92 = v88.layers[v89]
			local v93 = v89 > 8
			local v94 = v93 and p87.ground or p87.effects
			local v95 = Instance.new("ImageLabel")
			v95.Name = "GreedAFX"
			v95.BackgroundTransparency = 1
			v95.BorderSizePixel = 0
			v95.ResampleMode = Enum.ResamplerMode.Pixelated
			v95.AnchorPoint = Vector2.new(0.5, 0.5)
			v95.ZIndex = v93 and 6 or 23
			v95.Parent = v94
			v95.Image = v_u_1.Sheets[(v89 - 1) % 8 + 1]
			v95.ImageRectOffset = Vector2.zero
			v95.ImageRectSize = Vector2.one
			v95.Size = UDim2.fromOffset(1, 1)
			v95.Position = UDim2.fromOffset(1, 1)
			v95.ImageTransparency = 0.99
			table.insert(v92, v95)
			table.insert(v91, v95)
		end
		if v89 > 8 then
			break
		end
		v88.hold[v88.layers[v89][1]] = true
	end
	local v96 = Instance.new("Frame")
	v96.Name = "GreedALight"
	v96.Active = false
	v96.Interactable = false
	v96.Size = UDim2.fromScale(1, 1)
	v96.BorderSizePixel = 0
	v96.ZIndex = 1
	v96.Visible = false
	v96.Parent = p87.ground
	v88.light = v96
	v_u_81()
	return v88
end
function v2.Prime(p98, p99) -- name: Prime
	-- upvalues: (copy) v_u_97, (copy) v_u_67
	for _, v100 in p99 do
		if v100.key ~= "ud1_greed" then
			continue
		end
		local v101 = v_u_97(p98)
		if v100.awake and (p98.c.p.settings.sfx and not v101.bed) then
			v101.bed = v_u_67(p98.c.audio, "GreedAura")
		end
		if not p98.c.audio or (not p98.c.p.settings.sfx or v101.voices[v100.id]) then
			continue
		end
		v101.voices[v100.id] = v_u_67(p98.c.audio, "GreedCast")
	end
end
local function v_u_106(p102) -- name: textures
	-- upvalues: (ref) v_u_68
	if not v_u_68 then
		return false
	end
	if p102.resident then
		return true
	end
	for _, v103 in p102.pins do
		if v103.IsLoaded then
			continue
		end
		return false
	end
	for _, v104 in p102.layers do
		for _, v105 in v104 do
			if p102.hold[v105] then
				continue
			end
			v105.Visible = false
		end
	end
	p102.resident = true
	return true
end
local function v_u_113(p107) -- name: resetCasts
	local v108 = p107.greedA
	if v108 then
		for _, v109 in pairs(v108.voices) do
			v109:Stop()
		end
		if v108.bed then
			v108.bed:Stop()
		end
		local v110 = v108.casts
		table.clear(v110)
		local v111 = v108.tracks
		table.clear(v111)
		local v112 = v108.awake
		table.clear(v112)
	end
end
v2.ResetPreview = v_u_113
function v2.Loaded(p114) -- name: Loaded
	-- upvalues: (copy) v_u_106
	local v115 = p114.greedA
	if not (v115 and v_u_106(v115)) then
		return false
	end
	if v115.bed and not v115.bed.IsReady then
		return false
	end
	for _, v116 in v115.voices do
		if v116.IsReady then
			continue
		end
		return false
	end
	return true
end
local function v_u_136(p117, p118, p119, p120) -- name: audioTick
	-- upvalues: (copy) v_u_3, (copy) v_u_67
	local v121 = p118.c
	local v122 = v121.audio
	local v123 = v121.b or {}
	local v124 = v121.p.settings
	local v125 = (not v124.sfx or (not v122 or v122.muted)) and 0 or (v124.sfxVolume or (v122.volume or 8)) / 10
	local v126 = v_u_3(v123.speed or 1, 0.1, 3)
	local v127 = v123.paused
	if v127 then
		v127 = not v123.done
	end
	local v128 = v123.done and 0 or v125
	if p119 and (not p117.bed and v128 > 0) then
		p117.bed = v_u_67(v122, "GreedAura")
	end
	if p117.bed then
		local v129 = p117.bed
		if p119 and (v128 ~= 0 and not p120) then
			if v129.IsReady then
				v129.Volume = v128 * 0.43
				v129.PlaybackSpeed = v127 and 0 or 1
				if not (v127 or v129.IsPlaying) then
					v129.PlaybackRegion = NumberRange.new(13.6, 17.8)
					v129.LoopRegion = v129.PlaybackRegion
					v129.Looping = true
					v129.TimePosition = 13.6
					v129:Play()
				end
			end
		elseif v129.IsPlaying then
			v129:Stop()
		end
	end
	for v130, v131 in pairs(p117.tracks) do
		local v132 = p117.voices[v130]
		local v133 = p118.clock - v131.start
		local v134 = p118.unitMap[v130]
		if v128 <= 0 or (v133 >= 2.74 or (not v134 or (v134.hp <= 0 or v134.key ~= "ud1_greed"))) or v134.awake == true ~= v131.form then
			if v132 then
				v132:Stop()
			end
			p117.tracks[v130] = nil
		else
			if not (v132 and v132.IsReady) then
				continue
			end
			v132.Volume = v128 * 0.84
			v132.PlaybackSpeed = v127 and 0 or v126
			if v131.started or (v127 or v133 < 0) then
				if not v131.started or (v127 or not v132.IsPlaying) then
					continue
				end
				local v135 = v132.TimePosition - (v131.clip + 0.65 + v133)
				if math.abs(v135) <= 0.13 then
					continue
				end
				v132.TimePosition = v131.clip + 0.65 + v133
			else
				v131.started = true
				v132:Stop()
				v132.PlaybackRegion = NumberRange.new(v131.clip, v131.clip + 3.395)
				v132.TimePosition = v131.clip + 0.65 + v133
				v132:Play()
			end
		end
	end
end
function v2.Clear(p137, p138) -- name: Clear
	-- upvalues: (copy) v_u_113, (copy) v_u_86
	local v139 = p137.greedA
	if v139 then
		if p138 then
			local v140 = {}
			for _, v141 in p138 do
				if v141.key ~= "ud1_greed" then
					continue
				end
				v140[v141.id] = true
			end
			if next(v140) then
				v_u_113(p137)
				for v142, v143 in v139.voices do
					if v140[v142] then
						continue
					end
					v143:Destroy()
					v139.voices[v142] = nil
				end
				for v144, v145 in v139.prev do
					for v146 = 1, v145 do
						v_u_86(v139.layers[v144][v146], v139)
					end
				end
				local v147 = v139.prev
				table.clear(v147)
				local v148 = v139.counts
				table.clear(v148)
				local v149 = v139.pool
				table.clear(v149)
				v139.used = 0
				v139.basic = nil
				v139.light.Visible = false
				v139.power = 0
				return
			end
		end
		v139.light:Destroy()
		for _, v150 in v139.layers do
			for _, v151 in v150 do
				v151:Destroy()
			end
		end
		for _, v152 in v139.pins do
			if not v152.Parent then
				continue
			end
			v152:Destroy()
		end
		for _, v153 in pairs(v139.voices) do
			v153:Destroy()
		end
		if v139.bed then
			v139.bed:Destroy()
		end
		p137.greedA = nil
	end
end
function v2.Event(p154, p155, p156) -- name: Event
	-- upvalues: (copy) v_u_97, (copy) v_u_81, (copy) v_u_67
	if p155.kind == "ud1_contact" then
		local v157 = p154.greedA
		if v157 then
			v157 = v157.casts[p155.a]
		end
		if v157 then
			local v158 = v157.at - (p155.castAt or v157.at)
			if math.abs(v158) < 0.06 then
				if p155.ultimate and p155.beat == 1 then
					if p155.t ~= v157.target then
						v157.others[p155.t] = true
					end
				else
					v157.target = p155.t
				end
			end
		end
		return true
	end
	if p155.kind ~= "special" and (p155.kind ~= "ud1_skill" and p155.kind ~= "attack") then
		return false
	end
	local v159 = v_u_97(p154)
	if p155.kind == "attack" then
		v159.basic = v159.basic or {}
		v159.basic[p155.a] = p155.time
		return true
	end
	local v160 = p155.castAt or p155.time
	local v161 = v159.casts[p155.a]
	if v161 and v160 <= v161.at then
		return true
	end
	local v162 = p155.kind == "special"
	local v163 = {
		["others"] = {},
		["id"] = p155.a,
		["at"] = v160,
		["ult"] = v162,
		["aw"] = p156.awake == true,
		["target"] = p155.t,
		["dir"] = p156.side == 2 and -1 or 1,
		["fx"] = p154.c.p.settings.fx
	}
	v_u_81()
	v159.casts[p155.a] = v163
	if v159.basic then
		v159.basic[p155.a] = nil
	end
	if p154.c.p.settings.sfx then
		v159.voices[p155.a] = v159.voices[p155.a] or v_u_67(p154.c.audio, "GreedCast")
		v159.tracks[p155.a] = {
			["form"] = v163.aw,
			["start"] = v160,
			["clip"] = (v163.aw and 6.8 or 0) + (v162 and 3.4 or 0)
		}
	end
	return true
end
local v_u_164 = {
	{
		0.06,
		0,
		0.15,
		1,
		0.25,
		2,
		0.36,
		3,
		0.42,
		4,
		0.49,
		5,
		0.63,
		6,
		0.81,
		5,
		0.94,
		4,
		1.08,
		7,
		1.2,
		1
	},
	{
		0.09,
		0,
		0.17,
		1,
		0.3,
		8,
		0.39,
		2,
		0.52,
		3,
		0.65,
		9,
		0.71,
		3,
		0.84,
		6,
		0.95,
		5,
		1.01,
		10,
		1.21,
		11,
		1.35,
		8,
		1.48,
		2,
		1.63,
		1
	},
	{
		0.07,
		0,
		0.15,
		1,
		0.24,
		2,
		0.32,
		4,
		0.41,
		5,
		0.54,
		6,
		0.63,
		5,
		0.74,
		7,
		0.825,
		3,
		0.9,
		5,
		1.04,
		6,
		1.16,
		5,
		1.28,
		4,
		1.43,
		7
	},
	{
		0.08,
		0,
		0.19,
		1,
		0.3,
		8,
		0.38,
		2,
		0.49,
		3,
		0.675,
		9,
		0.79,
		3,
		0.93,
		4,
		1.02,
		5,
		1.1,
		6,
		1.18,
		10,
		1.37,
		11,
		1.54,
		8,
		1.72,
		2,
		1.84,
		1
	}
}
local v_u_165 = {
	{ 0.55 },
	{ 0.75, 1.05 },
	{ 0.5, 0.95 },
	{ 0.75, 0.95, 1.2 }
}
local function v_u_193(p166, p167, p168, p169) -- name: pivot
	-- upvalues: (copy) v_u_165, (copy) v_u_3, (copy) v_u_5
	local v170 = v_u_165[p167]
	local v171 = v170[#v170]
	local v172 = v171 + 0.09
	local v173 = v171 + 0.61
	local v174 = v_u_3((p168 - 0.185) / 0.20500000000000002, 0, 1)
	local v175 = v174 * v174 * (3 - v174 * 2)
	local v176 = v_u_3((p168 - v172) / (v173 - v172), 0, 1)
	local v177 = 8 * (v175 * (1 - v176 * v176 * (3 - v176 * 2)))
	local v178 = v170[1] - 0.145
	local v179 = v170[1]
	local v180 = v171 + 0.05
	local v181 = v171 + 0.34
	local v182 = v_u_3((p168 - v178) / (v179 - v178), 0, 1)
	local v183 = v182 * v182 * (3 - v182 * 2)
	local v184 = v_u_3((p168 - v180) / (v181 - v180), 0, 1)
	local v185 = v177 + 10 * (v183 * (1 - v184 * v184 * (3 - v184 * 2)))
	local v186
	if p166.aw then
		local v187 = v_u_5(p169 * 4) * 3 + 8
		local v188 = v171 + 0.07
		local v189 = v171 + 0.61
		local v190 = v_u_3((p168 - 0.23) / 0.29000000000000004, 0, 1)
		local v191 = v190 * v190 * (3 - v190 * 2)
		local v192 = v_u_3((p168 - v188) / (v189 - v188), 0, 1)
		v186 = v187 + v191 * (1 - v192 * v192 * (3 - v192 * 2)) * (p166.ult and 30 or 13) or 0
	else
		v186 = 0
	end
	return p166.dir * v185, -v186
end
function v2.Actor(p194, p195, p196, p197, p198, p199) -- name: Actor
	-- upvalues: (copy) v_u_97, (ref) v_u_68, (copy) v_u_81, (copy) v_u_67, (copy) v_u_193, (copy) v_u_164, (copy) v_u_3, (copy) v_u_165, (copy) v_u_5, (copy) v_u_1, (copy) v_u_22, (copy) v_u_43
	local v200 = v_u_97(p194)
	if not v_u_68 then
		v_u_81()
	end
	local v201 = p195.image
	if p194.c.audio and (p194.c.p.settings.sfx and not v200.voices[p196.id]) then
		v200.voices[p196.id] = v_u_67(p194.c.audio, "GreedCast")
	end
	local v202 = p196.awake == true
	local v203 = p196.side == 2 and -1 or 1
	local v204
	if p196.hp > 0 then
		v204 = not p196.summoned
	else
		v204 = false
	end
	local v205 = v200.casts[p196.id]
	local v206 = v205 and (p198 - v205.at or 0) or 0
	local v207
	if v205 then
		if v204 then
			if v206 >= 0 then
				v207 = false
				local v208
				if v205.ult then
					v208 = v205.aw and 1.89 or 1.68
				else
					v208 = v205.aw and 1.43 or 1.21
				end
				if v206 < v208 then
					v207 = v202 == v205.aw
				end
			else
				v207 = false
			end
		else
			v207 = v204
		end
	else
		v207 = v205
	end
	local v209 = 85
	local v210 = 180
	local v211
	if p196.pose == "attack" and p197 < 0.63 then
		v211 = p197 < 0.13 and 1 or (p197 < 0.27 and 2 or (p197 < 0.36 and 4 or (p197 < 0.49 and 6 or 7)))
	elseif p196.pose == "run" then
		local v212 = p197 * 8
		v211 = math.floor(v212) % 2 == 0 and 7 or 2
	else
		v211 = 0
	end
	local v213 = 0
	local v214 = false
	if v207 then
		local v215 = (v205.aw and 3 or 1) + (v205.ult and 1 or 0)
		local v216, v217 = v_u_193(v205, v215, v206, p198)
		v209 = v209 + v216
		v210 = v210 + v217
		local v218
		if v215 == 4 and (v206 > 0.75 and v206 < 1.2) then
			if v206 <= 0.95 then
				v218 = 0.75 + (v206 - 0.75) * 1.5
			else
				v218 = 1.05 + (v206 - 0.95) * 0.6
			end
		else
			v218 = v206
		end
		local v219 = v_u_164[v215]
		for v220 = 1, #v219, 2 do
			if v218 >= v219[v220] then
				continue
			end
			v211 = v219[v220 + 1]
		end
		v211 = 0
		if v202 and (v205.ult and v205.fx) then
			local v221 = v_u_3((v206 - 0.02) / 0.57, 0, 1)
			local v222 = v221 * v221 * (3 - v221 * 2)
			local v223 = v_u_3((v206 - 1.29) / 0.5700000000000001, 0, 1)
			v213 = v222 * (1 - v223 * v223 * (3 - v223 * 2))
			for _, v224 in v_u_165[4] do
				if v224 > v206 or v206 >= v224 + 0.082 then
					continue
				end
				v214 = true
			end
		end
	elseif v202 and v204 then
		v210 = v210 - (v_u_5(4 * p198) * 3 + 8)
	end
	local v225 = (v202 and v_u_1.Awake or v_u_1.Base)[v211 + 1]
	local v226 = v_u_1.Sheets[v225[9]]
	v201.AnchorPoint = Vector2.zero
	v201.Position = UDim2.fromOffset(0, 0)
	v201.Size = UDim2.fromOffset(170, 180)
	local v227 = v201:FindFirstChild("UD1Preview")
	if v227 and not v227:IsA("ImageLabel") then
		v227:Destroy()
		v227 = nil
	end
	if not v227 then
		local v228 = v201.ZIndex + 1
		v227 = Instance.new("ImageLabel")
		v227.Name = "UD1Preview"
		v227.BackgroundTransparency = 1
		v227.BorderSizePixel = 0
		v227.ResampleMode = Enum.ResamplerMode.Pixelated
		v227.AnchorPoint = Vector2.new(0.5, 0.5)
		v227.ZIndex = v228
		v227.Parent = v201
	end
	v_u_22(v200, v227, v226, v225, v203, v209, v210, 1, 1 - v201.ImageTransparency, true)
	if v227.ImageColor3 ~= v201.ImageColor3 then
		v227.ImageColor3 = v201.ImageColor3
	end
	p195.bodyHeight = v202 and (p199 and v204) and 232 or (v202 and 146 or 134)
	if v202 and (v204 and p199) then
		if v200.bed and (v200.bed.IsPlaying and not v207) then
			local v229 = v200.bed.TimePosition - 13.6
			p198 = math.max(0, v229)
		end
		v_u_43(v201, v203, p198, v213, v209, math.max(166, v210), 130, v214, v201.ImageTransparency)
	else
		local v230 = v201:FindFirstChild("UD1Aura")
		if v230 then
			v230.Visible = false
		end
	end
	v200.awake[p196.id] = v202 and v204 and v204 or nil
	return true
end
local v_u_231 = Color3.new(1, 1, 1)
local v_u_232 = Color3.fromRGB(255, 87, 113)
local function v_u_255(p233, p234, p235, p236, p237, p238, p239, p240, p241, p242, p243, p244) -- name: draw
	-- upvalues: (copy) v_u_1, (copy) v_u_231, (copy) v_u_22
	if p236 < 0 or p242 and p242 < 0.01 then
		return
	else
		local v245 = p236 * p237 + 0.00001
		local v246 = p235[math.floor(v245) + 1]
		if v246 and p233.used < 48 then
			local v247 = p233.used + 1
			p233.used = v247
			local v248 = v246[9] + (p241 and 8 or 0)
			local v249 = (p233.counts[v248] or 0) + 1
			p233.counts[v248] = v249
			local v250 = p233.layers[v248][v249]
			if not v250 then
				local v251 = p233.layers[v248]
				local v252 = v248 > 8
				local v253 = v252 and p234.ground or p234.effects
				v250 = Instance.new("ImageLabel")
				v250.Name = "GreedAFX"
				v250.BackgroundTransparency = 1
				v250.BorderSizePixel = 0
				v250.ResampleMode = Enum.ResamplerMode.Pixelated
				v250.AnchorPoint = Vector2.new(0.5, 0.5)
				v250.ZIndex = v252 and 6 or 23
				v250.Parent = v253
				v250.Image = v_u_1.Sheets[(v248 - 1) % 8 + 1]
				v250.ImageRectOffset = Vector2.zero
				v250.ImageRectSize = Vector2.one
				v250.Size = UDim2.fromOffset(1, 1)
				v250.Position = UDim2.fromOffset(1, 1)
				v250.ImageTransparency = 0.99
				table.insert(v251, v250)
			end
			p233.pool[v247] = v250
			local v254 = p244 or v_u_231
			if v250.ImageColor3 ~= v254 then
				v250.ImageColor3 = v254
			end
			v_u_22(p233, v250, v_u_1.Sheets[v246[9]], v246, p240, p238, p239, p243 or 1, p242, true)
		end
	end
end
local v_u_256 = {
	{
		0,
		0,
		25,
		39,
		43,
		53,
		63,
		0,
		0,
		19,
		50,
		0
	},
	{
		0,
		0,
		28,
		43,
		40,
		51,
		63,
		0,
		0,
		34,
		53,
		0
	}
}
local v_u_257 = {
	{
		0,
		0,
		-65,
		-88,
		-74,
		-81,
		-79,
		0,
		0,
		-120,
		-47,
		0
	},
	{
		0,
		0,
		-65,
		-87,
		-78,
		-82,
		-80,
		0,
		0,
		-123,
		-55,
		0
	}
}
local v_u_258 = Color3.fromRGB(5, 23, 65)
local v_u_259 = Color3.fromRGB(40, 0, 30)
local function v_u_326(p260, p261, p262, p263, p264, p265, p266, p267) -- name: cue
	-- upvalues: (copy) v_u_165, (copy) v_u_3, (copy) v_u_259, (copy) v_u_258, (copy) v_u_164, (copy) v_u_256, (copy) v_u_193, (copy) v_u_255, (copy) v_u_1, (copy) v_u_257, (copy) v_u_232, (copy) v_u_231
	local v268 = p262.dir
	local v269 = (p262.aw and 3 or 1) + (p262.ult and 1 or 0)
	local v270 = v_u_165[v269]
	local v271 = v270[#v270]
	local v272
	if v269 == 4 and (p263 > 0.75 and p263 < 1.2) then
		if p263 <= 0.95 then
			v272 = 0.75 + (p263 - 0.75) * 1.5
		else
			v272 = 1.05 + (p263 - 0.95) * 0.6
		end
	else
		v272 = p263
	end
	local v273 = p262.ult and 0.53 or 0.3
	local v274 = v271 + 0.08
	local v275
	if p262.ult then
		v275 = p262.aw and 1.89 or 1.68
	else
		v275 = p262.aw and 1.43 or 1.21
	end
	local v276 = v_u_3((p263 - 0) / 0.32, 0, 1)
	local v277 = v276 * v276 * (3 - v276 * 2)
	local v278 = v_u_3((p263 - v274) / (v275 - v274), 0, 1)
	local v279 = v273 * (v277 * (1 - v278 * v278 * (3 - v278 * 2)))
	if p260.power < v279 then
		p260.power = v279
		p260.color = p262.ult and v_u_259 or v_u_258
	end
	local v280 = v_u_164[v269]
	for v281 = 1, #v280, 2 do
		if v272 >= v280[v281] then
			continue
		end
		v282 = v280[v281 + 1]
	end
	local v282 = 0
	local v283 = v282 + 1
	local v284 = p262.aw and 2 or 1
	local v285 = v271 - 0.12
	local v286 = v271 + 0.19
	local v287 = v_u_3((p263 - 0.08) / 0.27999999999999997, 0, 1)
	local v288 = v287 * v287 * (3 - v287 * 2)
	local v289 = v_u_3((p263 - v285) / (v286 - v285), 0, 1)
	local v290 = v288 * (1 - v289 * v289 * (3 - v289 * 2))
	if v_u_256[v284][v283] ~= 0 and v290 > 0.01 then
		local v291, v292 = v_u_193(p262, v269, p263, p261.clock)
		v_u_255(p260, p261, v_u_1.Star, p263 % 0.32, 25, p264 + v291 + v268 * v_u_256[v284][v283], p265 + v292 + v_u_257[v284][v283], v268, false, v290, 1, p262.ult and v_u_232 or v_u_231)
	end
	if p262.ult then
		v_u_255(p260, p261, p262.aw and v_u_1.GreedB or v_u_1.BiteB, v272, 25, p266, p267, v268, true)
		v_u_255(p260, p261, p262.aw and v_u_1.GreedF or v_u_1.BiteF, v272, 25, p266, p267, v268, false)
		if p263 >= 0.75 and p263 < 1.18 then
			for v293 in p262.others do
				if not (p261.unitMap[v293] and p261.views[v293]) then
					continue
				end
				local v294, v295 = p261:Point(v293, true)
				v_u_255(p260, p261, v_u_1.Crimson, p263 - 0.75, 30, v294, v295, v268, false, 0.6, 0.52)
			end
		end
	elseif p262.aw then
		for v296, v297 in v270 do
			local v298 = p263 - v297
			local v299 = v_u_3((v298 - -0.27) / 0.14600000000000002, 0, 1)
			local v300 = v299 * v299 * (3 - v299 * 2)
			local v301 = v_u_3((v298 - 0.052) / 0.198, 0, 1)
			local v302 = v300 * (1 - v301 * v301 * (3 - v301 * 2))
			if v302 <= 0.01 then
				continue
			end
			local v303 = v_u_3((v298 - -0.26) / 0.269, 0, 1)
			local v304 = v303 * v303 * (3 - v303 * 2)
			local v305 = p264 + 20 * v268 + (p266 - p264 - 20 * v268) * v304
			local v306 = 108 * v268
			local v307 = v_u_3((v298 - 0.024) / 0.256, 0, 1)
			local v308 = v305 + v306 * (v307 * v307 * (3 - v307 * 2))
			local v309 = p265 - 63 + (p267 - p265) * v304
			local v310 = v296 == 1 and 1 or -1
			local v311 = v_u_3((v298 - -0.24) / 0.235, 0, 1)
			local v312 = 45 * (1 - v311 * v311 * (3 - v311 * 2)) + 6
			local v313 = v_u_3((v298 - 0) / 0.18, 0, 1)
			local v314 = v309 + v310 * (v312 - 44 * (v313 * v313 * (3 - v313 * 2)))
			local v315 = v296 == 1 and 0.815 or 1
			v_u_255(p260, p261, v_u_1.Trail, (v298 + 0.27) % 0.32, 25, v308, v314, v268, true, v302, v315)
			v_u_255(p260, p261, v_u_1.Shark, v298 < -0.16 and 0 or (v298 < -0.005 and 1 or 2), 1, v308, v314, v268, false, v302, v315)
		end
	else
		v_u_255(p260, p261, v_u_1.Ridge, p263 - 0.16, 24, p266, p267, v268, true)
		v_u_255(p260, p261, v_u_1.Spikes, p263 - 0.16, 24, p266, p267, v268, false)
		for v316 = 0, 3 do
			local v317 = p263 - 0.2 - v316 * 0.031
			if v317 < 0 or v317 >= 0.25 then
				continue
			end
			local v318 = v_u_3((v317 - 0) / 0.25, 0, 1)
			local v319 = v318 * v318 * (3 - v318 * 2)
			v_u_255(p260, p261, v_u_1.Star, v317, 25, p264 + (p266 - p264) * v319, p265 + (p267 - p265) * v319 - 4 - v316 * 2, v268, false, 0.9, 0.75)
		end
	end
	for v320, v321 in v270 do
		local v322 = p263 - v321
		if v322 < 0 or v322 >= 0.56 then
			continue
		end
		local v323 = v_u_255
		local v324 = p262.ult and v_u_1.Crimson or v_u_1.Ice
		local v325 = v_u_3((v322 - 0.36) / 0.20000000000000007, 0, 1)
		v323(p260, p261, v324, v322, 30, p266, p267, v268, false, 1 - v325 * v325 * (3 - v325 * 2), v320 == #v270 and 1 or 0.72)
	end
end
function v2.Draw(p327, p328) -- name: Draw
	-- upvalues: (copy) v_u_106, (copy) v_u_326, (copy) v_u_4, (copy) v_u_86, (copy) v_u_136
	local v329 = p327.greedA
	if not v329 then
		return
	end
	for v330, v331 in pairs(v329.voices) do
		if p327.unitMap[v330] and p327.unitMap[v330].key == "ud1_greed" then
			continue
		end
		v331:Destroy()
		v329.voices[v330] = nil
		v329.tracks[v330] = nil
	end
	local v332 = v329.counts
	table.clear(v332)
	v329.used = 0
	v329.power = 0
	if v329.basic then
		for v333, v334 in pairs(v329.basic) do
			if p327.c.p.settings.sfx and (p327.c.audio and p327.clock - v334 < 0.2) then
				p327.c.audio:Play("swing")
			end
			v329.basic[v333] = nil
		end
	end
	for v335 in pairs(v329.awake) do
		local v336 = p327.unitMap[v335]
		if v336 and (v336.hp > 0 and (v336.awake and v336.key == "ud1_greed")) then
			continue
		end
		v329.awake[v335] = nil
	end
	for v337, v338 in pairs(v329.casts) do
		local v339 = p327.unitMap[v337]
		local v340 = p327.clock - v338.at
		if v339 and (v339.hp > 0 and v339.key == "ud1_greed") and v339.awake == true == v338.aw then
			local v341
			if v338.ult then
				v341 = v338.aw and 1.89 or 1.68
			else
				v341 = v338.aw and 1.43 or 1.21
			end
			if v341 <= v340 then
				v329.casts[v337] = nil
			elseif v340 >= 0 and (v338.fx and (p328 and v_u_106(v329))) then
				local v342, v343 = p327:Point(v337, true)
				if v338.target and (v338.target ~= v338.id and p327.unitMap[v338.target]) then
					local v344, v345 = p327:Point(v338.target, true)
					v338.tx = v344
					v338.ty = v345
				end
				v_u_326(v329, p327, v338, v340, v342, v343, v338.tx or v342 + 300 * v338.dir, v338.ty or v343)
			else
				if p328 then
					continue
				end
				v338.fx = false
			end
		else
			v329.casts[v337] = nil
		end
	end
	if v329.power > 0.015 then
		local v346 = v_u_4(v329.power * 255)
		if v346 ~= v329.alpha or v329.lit ~= v329.color then
			v329.alpha = v346
			v329.lit = v329.color
			v329.light.BackgroundColor3 = v329.color
			v329.light.BackgroundTransparency = 1 - v346 / 255
		end
		if not v329.light.Visible then
			v329.light.Visible = true
		end
	elseif v329.light.Visible then
		v329.light.Visible = false
	end
	for v347, v348 in v329.prev do
		for v349 = (v329.counts[v347] or 0) + 1, v348 do
			v_u_86(v329.layers[v347][v349], v329)
		end
	end
	local v350 = v329.counts
	local v351 = v329.prev
	v329.prev = v350
	v329.counts = v351
	v_u_136(v329, p327, next(v329.awake) ~= nil, next(v329.casts) ~= nil)
end
return table.freeze(v2)
-- Path : ReplicatedStorage.ManhwaPixel.UD1Tide
local v_u_1 = require(script.Parent.UD1TideAtlas)
local v_u_2 = require(script.Parent.UD1TideV08)
local v3 = {}
local v_u_4 = math.clamp
local v_u_5 = math.round
local v_u_6 = math.sin
local function v_u_23(p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) -- name: paint
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v17 = p7.paint[p8]
	if not v17 then
		v17 = {}
		p7.paint[p8] = v17
	end
	if v17.rect ~= p10 or v17.dir ~= p11 then
		if p8.Image ~= p9 then
			p8.Image = p9
		end
		p8.ImageRectOffset = Vector2.new(p10[1] + (p11 < 0 and (p10[3] or 0) or 0), p10[2])
		p8.ImageRectSize = Vector2.new(p11 * p10[3], p10[4])
		v17.rect = p10
		v17.dir = p11
	end
	local v18 = v_u_5(p12 + p11 * (p10[5] * 0.5 - p10[7]) * p14)
	local v19 = v_u_5(p13 + (p10[6] * 0.5 - p10[8]) * p14)
	if v18 ~= v17.x or v19 ~= v17.y then
		p8.Position = UDim2.fromOffset(v18, v19)
		v17.x = v18
		v17.y = v19
	end
	local v20 = v_u_5(p10[5] * p14)
	local v21 = v_u_5(p10[6] * p14)
	if v17.w ~= v20 or v17.h ~= v21 then
		p8.Size = UDim2.fromOffset(v20, v21)
		v17.w = v20
		v17.h = v21
	end
	local v22 = 1 - v_u_4(p15 or 1, 0, 1)
	if v17.tr ~= v22 then
		p8.ImageTransparency = v22
		v17.tr = v22
	end
	if p16 ~= nil and p8.Visible ~= p16 then
		p8.Visible = p16
	end
end
local function v_u_38(p24, p25, p26, p27, p28, p29, p30) -- name: aura
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_5
	local v31 = p24:FindFirstChild("UD1Aura")
	if not v31 then
		local v32 = p24.ZIndex
		v31 = Instance.new("ImageLabel")
		v31.Name = "UD1Aura"
		v31.BackgroundTransparency = 1
		v31.BorderSizePixel = 0
		v31.ResampleMode = Enum.ResamplerMode.Pixelated
		v31.AnchorPoint = Vector2.new(0.5, 0.5)
		v31.ZIndex = v32
		v31.Parent = p24
	end
	v31.ZIndex = p24.ZIndex
	local v33 = v_u_1.TideAura
	local v34 = v_u_1.TideAuraCells
	local v35 = p26 * 4
	local v36 = v34[math.floor(v35) % 4 + 1]
	if v31.Image ~= v33 then
		v31.Image = v33
	end
	v31.ImageRectOffset = Vector2.new(v36[1] + (p25 < 0 and (v36[3] or 0) or 0), v36[2])
	v31.ImageRectSize = Vector2.new(p25 * v36[3], v36[4])
	local v37 = v_u_5(p30 * (v_u_6(p26 * 3.4) * 0.044 + 1.29 + 0.16 * p27))
	v31.Size = UDim2.fromOffset(v37, v37)
	v31.Position = UDim2.fromOffset(v_u_5(p28), (v_u_5(p29 - (120 + p27 * 9 + v_u_6(2.8 * p26) * 2) * p30 / 136 + v37 * 0.217)))
	v31.ImageTransparency = 0.12
	v31.Visible = true
end
function v3.Portrait(p_u_39, p40) -- name: Portrait
	-- upvalues: (copy) v_u_1
	local v41 = p_u_39:FindFirstChild("UD1Preview")
	if v41 and not v41:IsA("ImageLabel") then
		v41:Destroy()
	end
	local v42 = p_u_39:FindFirstChild("UD1Aura")
	if v42 then
		v42:Destroy()
	end
	local v_u_43 = p_u_39:FindFirstChild("UD1Preview")
	if not v_u_43 then
		local v44 = p_u_39.ZIndex + 1
		v_u_43 = Instance.new("ImageLabel")
		v_u_43.Name = "UD1Preview"
		v_u_43.BackgroundTransparency = 1
		v_u_43.BorderSizePixel = 0
		v_u_43.ResampleMode = Enum.ResamplerMode.Pixelated
		v_u_43.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_43.ZIndex = v44
		v_u_43.Parent = p_u_39
	end
	local v45 = p_u_39:GetAttribute("BoxSize") or p_u_39.Size.X.Offset
	p_u_39.Image = ""
	p_u_39.Position = UDim2.fromOffset(p_u_39:GetAttribute("BoxX") or 0, p_u_39:GetAttribute("BoxY") or 0)
	p_u_39.Size = UDim2.fromOffset(v45, v45)
	local v46, v47
	if p40 then
		v46 = v_u_1.TideAwake
		v47 = v_u_1.TideAwakeCells[1]
	else
		v46 = v_u_1.TideBase
		v47 = v_u_1.TideBaseCells[1]
	end
	if v_u_43.Image ~= v46 then
		v_u_43.Image = v46
	end
	v_u_43.ImageRectOffset = Vector2.new(v47[1] + 0, v47[2])
	v_u_43.ImageRectSize = Vector2.new(1 * v47[3], v47[4])
	local v48 = v47[5]
	local v49 = v47[6]
	local v50 = 0.97 / math.max(v48, v49)
	v_u_43.Position = UDim2.fromScale(0.5, 0.99 - v47[6] * v50 * 0.5)
	v_u_43.Size = UDim2.fromScale(v47[5] * v50, v47[6] * v50)
	v_u_43.ImageColor3 = p_u_39.ImageColor3
	v_u_43.ImageTransparency = p_u_39.ImageTransparency
	v_u_43.Visible = true
	p_u_39:SetAttribute("PortraitArt", "UD1_2")
	p_u_39:SetAttribute("SpriteFrame", p40 and 4 or 0)
	if not v_u_43:GetAttribute("FollowsParent") then
		v_u_43:SetAttribute("FollowsParent", true)
		local v_u_52 = p_u_39.Changed:Connect(function(p51)
			-- upvalues: (copy) v_u_43, (copy) p_u_39
			if p51 == "ImageColor3" or p51 == "ImageTransparency" then
				v_u_43[p51] = p_u_39[p51]
			end
		end)
		v_u_43.Destroying:Once(function()
			-- upvalues: (copy) v_u_52
			v_u_52:Disconnect()
		end)
	end
	return true
end
function v3.Showcase(p_u_53, p54) -- name: Showcase
	-- upvalues: (copy) v_u_38
	if p54 then
		local v_u_55 = (p_u_53:GetAttribute("TideShow") or 0) + 1
		p_u_53:SetAttribute("TideShow", v_u_55)
		task.spawn(function()
			-- upvalues: (copy) p_u_53, (copy) v_u_55, (ref) v_u_38
			while p_u_53.Parent and (p_u_53:GetAttribute("TideShow") == v_u_55 and (p_u_53:GetAttribute("PortraitArt") == "UD1_2" and p_u_53:GetAttribute("SpriteFrame") == 4)) do
				local v56 = p_u_53:GetAttribute("BoxSize") or p_u_53.Size.X.Offset
				if p_u_53.Visible and (p_u_53.ImageTransparency < 0.98 and p_u_53.ImageColor3 ~= Color3.new()) then
					v_u_38(p_u_53, 1, os.clock(), 0, v56 * 0.5, v56 * 0.99, v56 * 0.84)
				else
					local v57 = p_u_53:FindFirstChild("UD1Aura")
					if v57 then
						v57.Visible = false
					end
				end
				task.wait(0.065)
			end
		end)
	end
end
local function v_u_62(p58, p59) -- name: voice
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if not (p58 and (p58.root and p58.master)) then
		return nil
	end
	local v60 = Instance.new("AudioPlayer")
	v60.Name = p59
	v60.Volume = 0
	v60.Asset = p59 == "TideCast" and v_u_2.Sound or v_u_1.TideSound
	v60.Parent = p58.root
	local v61 = Instance.new("Wire")
	v61.SourceInstance = v60
	v61.TargetInstance = p58.master
	v61.Parent = v60
	return v60
end
local v_u_63 = false
local v_u_64 = false
local v_u_65 = 0
function v3.Ready() -- name: Ready
	-- upvalues: (ref) v_u_64, (ref) v_u_63, (ref) v_u_65, (copy) v_u_2
	if not v_u_64 and (not v_u_63 and os.clock() >= v_u_65) then
		v_u_64 = true
		task.defer(function()
			-- upvalues: (ref) v_u_2, (ref) v_u_63, (ref) v_u_64, (ref) v_u_65
			local v_u_66 = {}
			for _, v67 in ipairs(v_u_2.Sheets) do
				local v68 = Instance.new("ImageLabel")
				v68.Image = v67
				table.insert(v_u_66, v68)
			end
			local v_u_69 = {}
			local v72, v73 = pcall(function()
				-- upvalues: (copy) v_u_66, (copy) v_u_69
				game:GetService("ContentProvider"):PreloadAsync(v_u_66, function(p70, p71)
					-- upvalues: (ref) v_u_69
					if p71 == Enum.AssetFetchStatus.Success then
						v_u_69[p70] = true
					end
				end)
			end)
			local v74 = v72
			for _, v75 in v_u_66 do
				if not (v_u_69[v75.Image] or v75.IsLoaded) then
					v72 = false
				end
				v75:Destroy()
			end
			v_u_63 = v72
			v_u_64 = false
			v_u_65 = os.clock() + 5
			if not v74 then
				warn("Tide V08 preload", v73)
			end
		end)
	end
	return v_u_63
end
local v_u_76 = {
	1,
	2,
	2,
	2,
	3,
	2,
	2,
	1,
	2,
	2,
	2,
	2,
	2,
	3,
	3,
	5
}
local function v_u_80(p77, p78) -- name: park
	if p78 and (p78.resident and not p78.hold[p77]) then
		p77.Visible = false
	else
		if p78 and p78.paint[p77] then
			local v79 = p78.paint[p77]
			table.clear(v79)
		end
		p77.ImageRectOffset = Vector2.zero
		p77.ImageRectSize = Vector2.one
		p77.Size = UDim2.fromOffset(1, 1)
		p77.Position = UDim2.fromOffset(1, 1)
		p77.ImageTransparency = 0.99
	end
end
local function v_u_105(p81) -- name: state
	-- upvalues: (copy) v_u_76, (copy) v_u_2, (copy) v_u_1, (ref) v_u_64, (ref) v_u_63, (ref) v_u_65
	if p81.tideV05 then
		return p81.tideV05
	end
	local v82 = {
		["pool"] = nil,
		["used"] = 0,
		["casts"] = nil,
		["voices"] = nil,
		["awake"] = nil,
		["guard"] = nil,
		["tracks"] = nil,
		["pool"] = {},
		["casts"] = {},
		["voices"] = {},
		["awake"] = {},
		["guard"] = {},
		["tracks"] = {}
	}
	p81.tideV05 = v82
	v82.paint = setmetatable({}, {
		["__mode"] = "k"
	})
	v82.pins = {}
	v82.layers = {}
	v82.counts = {}
	v82.prev = {}
	v82.hold = {}
	for v83, v84 in v_u_76 do
		v82.layers[v83] = {}
		for _ = 1, v84 do
			local v85 = v82.pins
			local v86 = v82.layers[v83]
			local v87 = v83 > 8
			local v88 = v87 and p81.ground or p81.effects
			local v89 = Instance.new("ImageLabel")
			v89.Name = "Tide08FX"
			v89.BackgroundTransparency = 1
			v89.BorderSizePixel = 0
			v89.ResampleMode = Enum.ResamplerMode.Pixelated
			v89.AnchorPoint = Vector2.new(0.5, 0.5)
			v89.ZIndex = v87 and 6 or 23
			v89.Parent = v88
			v89.Image = v_u_2.Sheets[(v83 - 1) % 8 + 1]
			v89.ImageRectOffset = Vector2.zero
			v89.ImageRectSize = Vector2.one
			v89.Size = UDim2.fromOffset(1, 1)
			v89.Position = UDim2.fromOffset(1, 1)
			v89.ImageTransparency = 0.99
			table.insert(v86, v89)
			table.insert(v85, v89)
		end
		if v83 > 8 then
			break
		end
		v82.hold[v82.layers[v83][1]] = true
	end
	for _, v90 in { v_u_1.TideBase, v_u_1.TideAwake, v_u_1.TideAura } do
		local v91 = p81.ground
		local v92 = Instance.new("ImageLabel")
		v92.Name = "Tide08Cache"
		v92.BackgroundTransparency = 1
		v92.BorderSizePixel = 0
		v92.ResampleMode = Enum.ResamplerMode.Pixelated
		v92.AnchorPoint = Vector2.new(0.5, 0.5)
		v92.ZIndex = 1
		v92.Parent = v91
		v92.Image = v90
		v92.ImageRectOffset = Vector2.zero
		v92.ImageRectSize = Vector2.one
		v92.Size = UDim2.fromOffset(1, 1)
		v92.Position = UDim2.fromOffset(1, 1)
		v92.ImageTransparency = 0.99
		local v93 = v82.pins
		table.insert(v93, v92)
	end
	local v94 = Instance.new("Frame")
	v94.Name = "Tide08Light"
	v94.Active = false
	v94.Interactable = false
	v94.Size = UDim2.fromScale(1, 1)
	v94.BorderSizePixel = 0
	v94.ZIndex = 1
	v94.Visible = false
	v94.Parent = p81.ground
	v82.light = v94
	if not (v_u_64 or v_u_63) then
		if os.clock() < v_u_65 then
			return v82
		end
		v_u_64 = true
		task.defer(function()
			-- upvalues: (ref) v_u_2, (ref) v_u_63, (ref) v_u_64, (ref) v_u_65
			local v_u_95 = {}
			for _, v96 in ipairs(v_u_2.Sheets) do
				local v97 = Instance.new("ImageLabel")
				v97.Image = v96
				table.insert(v_u_95, v97)
			end
			local v_u_98 = {}
			local v101, v102 = pcall(function()
				-- upvalues: (copy) v_u_95, (copy) v_u_98
				game:GetService("ContentProvider"):PreloadAsync(v_u_95, function(p99, p100)
					-- upvalues: (ref) v_u_98
					if p100 == Enum.AssetFetchStatus.Success then
						v_u_98[p99] = true
					end
				end)
			end)
			local v103 = v101
			for _, v104 in v_u_95 do
				if not (v_u_98[v104.Image] or v104.IsLoaded) then
					v101 = false
				end
				v104:Destroy()
			end
			v_u_63 = v101
			v_u_64 = false
			v_u_65 = os.clock() + 5
			if not v103 then
				warn("Tide V08 preload", v102)
			end
		end)
	end
	return v82
end
function v3.Prime(p106, p107) -- name: Prime
	-- upvalues: (copy) v_u_105, (copy) v_u_62
	for _, v108 in p107 do
		if v108.key ~= "ud1_tide" then
			continue
		end
		local v109 = v_u_105(p106)
		if not p106.c.audio or (not p106.c.p.settings.sfx or v109.voices[v108.id]) then
			continue
		end
		v109.voices[v108.id] = v_u_62(p106.c.audio, "TideCast")
	end
end
local function v_u_114(p110) -- name: textures
	-- upvalues: (ref) v_u_63
	if not v_u_63 then
		return false
	end
	if p110.resident then
		return true
	end
	for _, v111 in p110.pins do
		if v111.IsLoaded then
			continue
		end
		return false
	end
	for _, v112 in p110.layers do
		for _, v113 in v112 do
			if p110.hold[v113] then
				continue
			end
			v113.Visible = false
		end
	end
	p110.resident = true
	return true
end
local function v_u_122(p115) -- name: resetCasts
	local v116 = p115.tideV05
	if v116 then
		for _, v117 in pairs(v116.voices) do
			v117:Stop()
		end
		local v118 = v116.casts
		table.clear(v118)
		local v119 = v116.tracks
		table.clear(v119)
		local v120 = v116.guard
		table.clear(v120)
		local v121 = v116.awake
		table.clear(v121)
	end
end
v3.ResetPreview = v_u_122
function v3.Loaded(p123) -- name: Loaded
	-- upvalues: (copy) v_u_114
	local v124 = p123.tideV05
	if not (v124 and v_u_114(v124)) then
		return false
	end
	for _, v125 in v124.voices do
		if v125.IsReady then
			continue
		end
		return false
	end
	return true
end
local function v_u_145(p126, p127, p128, p129) -- name: audioTick
	-- upvalues: (copy) v_u_4, (copy) v_u_62
	local v130 = p127.c
	local v131 = v130.audio
	local v132 = v130.b or {}
	local v133 = v130.p.settings
	local v134 = (not v133.sfx or (not v131 or v131.muted)) and 0 or (v133.sfxVolume or (v131.volume or 8)) / 10
	local v135 = v_u_4(v132.speed or 1, 0.1, 3)
	local v136 = v132.paused
	if v136 then
		v136 = not v132.done
	end
	local v137 = v132.done and 0 or v134
	if p128 and (not p126.bed and v137 > 0) then
		p126.bed = v_u_62(v131, "TideAura")
	end
	if p126.bed then
		local v138 = p126.bed
		if p128 and v137 ~= 0 then
			if v138.IsReady then
				v138.Volume = v137 * (p129 and 0.1 or 0.32)
				v138.PlaybackSpeed = v136 and 0 or 1
				if not (v136 or v138.IsPlaying) then
					v138.PlaybackRegion = NumberRange.new(12.18, 16.18)
					v138.LoopRegion = v138.PlaybackRegion
					v138.Looping = true
					v138.TimePosition = 12.18
					v138:Play()
				end
			end
		elseif v138.IsPlaying then
			v138:Stop()
		end
	end
	for v139, v140 in pairs(p126.tracks) do
		local v141 = p126.voices[v139]
		local v142 = p127.clock - v140.start
		local v143 = p127.unitMap[v139]
		if v137 <= 0 or (v142 >= 2.63 or (not v143 or (v143.hp <= 0 or v143.key ~= "ud1_tide"))) or v143.awake == true ~= v140.form then
			if v141 then
				v141:Stop()
			end
			p126.tracks[v139] = nil
		else
			if not (v141 and v141.IsReady) then
				continue
			end
			v141.Volume = v137 * 0.84
			v141.PlaybackSpeed = v136 and 0 or v135
			if v140.started or (v136 or v142 < 0) then
				if not v140.started or (v136 or not v141.IsPlaying) then
					continue
				end
				local v144 = v141.TimePosition - (v140.clip + 0.55 + v142)
				if math.abs(v144) <= 0.13 then
					continue
				end
				v141.TimePosition = v140.clip + 0.55 + v142
			else
				v140.started = true
				v141:Stop()
				v141.PlaybackRegion = NumberRange.new(v140.clip, v140.clip + 3.19)
				v141.TimePosition = v140.clip + 0.55 + v142
				v141:Play()
			end
		end
	end
end
function v3.Clear(p146, p147) -- name: Clear
	-- upvalues: (copy) v_u_122, (copy) v_u_80
	local v148 = p146.tideV05
	if v148 then
		if p147 then
			local v149 = {}
			for _, v150 in p147 do
				if v150.key ~= "ud1_tide" then
					continue
				end
				v149[v150.id] = true
			end
			if next(v149) then
				v_u_122(p146)
				if v148.bed then
					v148.bed:Stop()
				end
				for v151, v152 in v148.voices do
					if v149[v151] then
						continue
					end
					v152:Destroy()
					v148.voices[v151] = nil
				end
				for v153, v154 in v148.prev do
					for v155 = 1, v154 do
						v_u_80(v148.layers[v153][v155], v148)
					end
				end
				local v156 = v148.prev
				table.clear(v156)
				local v157 = v148.counts
				table.clear(v157)
				local v158 = v148.pool
				table.clear(v158)
				v148.used = 0
				v148.basic = nil
				v148.light.Visible = false
				v148.power = 0
				return
			end
		end
		v148.light:Destroy()
		for _, v159 in v148.layers do
			for _, v160 in v159 do
				v160:Destroy()
			end
		end
		for _, v161 in v148.pins do
			if not v161.Parent then
				continue
			end
			v161:Destroy()
		end
		for _, v162 in pairs(v148.voices) do
			v162:Destroy()
		end
		if v148.bed then
			v148.bed:Destroy()
		end
		p146.tideV05 = nil
	end
end
function v3.Event(p163, p164, p165) -- name: Event
	-- upvalues: (copy) v_u_105, (ref) v_u_64, (ref) v_u_63, (ref) v_u_65, (copy) v_u_2, (copy) v_u_62
	if p164.kind == "ud1_contact" then
		local v166 = p163.tideV05
		local v167
		if v166 then
			v167 = v166.casts[p164.a]
		else
			v167 = v166
		end
		if v167 then
			local v168 = v167.at - (p164.castAt or v167.at)
			if math.abs(v168) < 0.06 then
				if p164.payload == "guard" and (p164.t ~= p164.a and p163.c.p.settings.fx) then
					v166.guard[p164.t] = p164.time
				end
				if p164.ultimate or p164.payload == "stun" then
					v167.target = p164.t
				end
			end
		end
		return true
	end
	if p164.kind ~= "special" and (p164.kind ~= "ud1_skill" and p164.kind ~= "attack") then
		return false
	end
	local v169 = v_u_105(p163)
	if p164.kind == "attack" then
		v169.basic = v169.basic or {}
		v169.basic[p164.a] = p164.time
		return true
	end
	local v170 = p164.castAt or p164.time
	local v171 = v169.casts[p164.a]
	if v171 and v170 <= v171.at then
		return true
	end
	local v172 = p164.kind == "special"
	local v173 = {
		["id"] = p164.a,
		["at"] = v170,
		["ult"] = v172,
		["aw"] = p165.awake == true,
		["target"] = p164.t,
		["dir"] = p165.side == 2 and -1 or 1,
		["fx"] = p163.c.p.settings.fx
	}
	if not v_u_64 and (not v_u_63 and os.clock() >= v_u_65) then
		v_u_64 = true
		task.defer(function()
			-- upvalues: (ref) v_u_2, (ref) v_u_63, (ref) v_u_64, (ref) v_u_65
			local v_u_174 = {}
			for _, v175 in ipairs(v_u_2.Sheets) do
				local v176 = Instance.new("ImageLabel")
				v176.Image = v175
				table.insert(v_u_174, v176)
			end
			local v_u_177 = {}
			local v180, v181 = pcall(function()
				-- upvalues: (copy) v_u_174, (copy) v_u_177
				game:GetService("ContentProvider"):PreloadAsync(v_u_174, function(p178, p179)
					-- upvalues: (ref) v_u_177
					if p179 == Enum.AssetFetchStatus.Success then
						v_u_177[p178] = true
					end
				end)
			end)
			local v182 = v180
			for _, v183 in v_u_174 do
				if not (v_u_177[v183.Image] or v183.IsLoaded) then
					v180 = false
				end
				v183:Destroy()
			end
			v_u_63 = v180
			v_u_64 = false
			v_u_65 = os.clock() + 5
			if not v182 then
				warn("Tide V08 preload", v181)
			end
		end)
	end
	v169.casts[p164.a] = v173
	if v169.basic then
		v169.basic[p164.a] = nil
	end
	if p163.c.p.settings.sfx then
		v169.voices[p164.a] = v169.voices[p164.a] or v_u_62(p163.c.audio, "TideCast")
		v169.tracks[p164.a] = {
			["form"] = v173.aw,
			["start"] = v170,
			["clip"] = (v173.aw and 6.4 or 0) + (v172 and 3.2 or 0)
		}
	end
	return true
end
local v_u_184 = {
	0.015,
	0,
	0.11,
	1,
	0.23,
	2,
	0.3,
	3,
	0.51,
	4,
	0.61,
	5,
	0.91,
	6,
	1.12,
	7,
	1.27,
	1
}
local v_u_185 = {
	0.015,
	0,
	0.094,
	1,
	0.225,
	2,
	0.295,
	3,
	0.425,
	4,
	0.515,
	5,
	0.91,
	6,
	1.13,
	7,
	1.31,
	5
}
local v_u_186 = {
	0.012,
	0,
	0.122,
	1,
	0.29,
	2,
	0.414,
	3,
	0.494,
	4,
	0.585,
	5,
	0.7,
	6,
	0.765,
	12,
	0.81,
	7,
	0.843,
	8,
	0.87,
	13,
	0.897,
	14,
	1.105,
	9,
	1.23,
	10,
	1.31,
	11,
	1.562,
	15,
	1.661,
	10,
	1.7,
	11
}
local v_u_187 = {
	0.02,
	0,
	0.101,
	1,
	0.201,
	2,
	0.36,
	3,
	0.425,
	4,
	0.49,
	5,
	0.57,
	6,
	0.66,
	13,
	0.708,
	7,
	1.278,
	7,
	1.345,
	14,
	1.398,
	8,
	1.511,
	9,
	1.6,
	10,
	1.67,
	11,
	1.912,
	15,
	1.995,
	1,
	2.07,
	12
}
local function v_u_236(p188, p189, p190, p191, p192, p193) -- name: pivot
	-- upvalues: (copy) v_u_4
	local v194 = p188.dir
	if p188.ult then
		if not p188.aw then
			local v195 = v_u_4((p189 - 0.29) / 0.61, 0, 1)
			local v196 = v_u_4((p189 - 1.29) / 0.295, 0, 1)
			local v197 = v_u_4((p189 - 0.27) / 0.635, 0, 1)
			local v198 = v197 * v197 * (3 - v197 * 2)
			local v199 = v_u_4((p189 - 1.29) / 0.29499999999999993, 0, 1)
			local v200 = v198 - v199 * v199 * (3 - v199 * 2)
			local v201 = 13 * v194
			local v202 = v_u_4((p189 - 0.04) / 0.222, 0, 1)
			local v203 = v202 * v202 * (3 - v202 * 2)
			local v204 = v_u_4((p189 - 0.29) / 0.17000000000000004, 0, 1)
			local v205 = p190 - v201 * (v203 * (1 - v204 * v204 * (3 - v204 * 2))) + (p192 - p190 - 85 * v194) * v200
			local v206 = p191 + (p193 - p191) * v200 - v195 * 252 * (1 - v195) - v196 * 168 * (1 - v196)
			local v207 = v_u_4((p189 - 1.574) / 0.026000000000000023, 0, 1)
			local v208 = v207 * v207 * (3 - v207 * 2)
			local v209 = v_u_4((p189 - 1.62) / 0.08999999999999986, 0, 1)
			return v205, v206 + 4 * (v208 * (1 - v209 * v209 * (3 - v209 * 2)))
		end
		local v210 = v_u_4((p189 - 0.374) / 0.367, 0, 1)
		local v211 = v210 * v210 * (3 - v210 * 2)
		local v212 = v_u_4((p189 - 1.648) / 0.31700000000000017, 0, 1)
		local v213 = v211 - v212 * v212 * (3 - v212 * 2)
		local v214 = v_u_4((p189 - 1.648) / 0.317, 0, 1)
		local v215 = p190 + (p192 - p190 - 32 * v194) * v213
		local v216 = 10 * v194
		local v217 = v_u_4((p189 - 0.061) / 0.149, 0, 1)
		local v218 = v217 * v217 * (3 - v217 * 2)
		local v219 = v_u_4((p189 - 0.35) / 0.125, 0, 1)
		local v220 = v215 - v216 * (v218 * (1 - v219 * v219 * (3 - v219 * 2)))
		local v221 = p191 + (p193 - p191) * v213
		local v222 = v_u_4((p189 - 0.35) / 0.245, 0, 1)
		local v223 = v222 * v222 * (3 - v222 * 2)
		local v224 = v_u_4((p189 - 0.61) / 0.138, 0, 1)
		local v225 = v221 - 55 * (v223 * (1 - v224 * v224 * (3 - v224 * 2))) - v214 * 176 * (1 - v214)
		local v226 = v_u_4((p189 - 1.25) / 0.030000000000000027, 0, 1)
		local v227 = v226 * v226 * (3 - v226 * 2)
		local v228 = v_u_4((p189 - 1.34) / 0.04999999999999982, 0, 1)
		return v220, v225 - 18 * (v227 * (1 - v228 * v228 * (3 - v228 * 2)))
	end
	if not p188.aw then
		v233 = v_u_4((p189 - 0.13) / 0.19, 0, 1)
		v234 = v233 * v233 * (3 - v233 * 2)
		v235 = v_u_4((p189 - 0.84) / 0.39, 0, 1)
		v232 = 5 * (v234 * (1 - v235 * v235 * (3 - v235 * 2)))
		return p190 + v194 * v232, p191
	end
	local v229 = v_u_4((p189 - 0.31) / 0.25000000000000006, 0, 1)
	local v230 = v229 * v229 * (3 - v229 * 2)
	local v231 = v_u_4((p189 - 0.9) / 0.43000000000000005, 0, 1)
	local v232 = 12 * (v230 * (1 - v231 * v231 * (3 - v231 * 2)))
	if v232 then
		return p190 + v194 * v232, p191
	end
	local v233 = v_u_4((p189 - 0.13) / 0.19, 0, 1)
	local v234 = v233 * v233 * (3 - v233 * 2)
	local v235 = v_u_4((p189 - 0.84) / 0.39, 0, 1)
	v232 = 5 * (v234 * (1 - v235 * v235 * (3 - v235 * 2)))
	return p190 + v194 * v232, p191
end
local function v_u_239(p237, p238) -- name: basic
	return p237.pose == "attack" and p238 < 0.66 and (p237.awake and (p238 < 0.25 and 9 or (p238 < 0.52 and 2 or 9)) or (p238 < 0.22 and 4 or (p238 < 0.35 and 6 or (p238 < 0.47 and 7 or 8)))) or (p237.pose == "run" and (p237.awake and 4 or 5) or 0)
end
function v3.Actor(p240, p241, p242, p243, p244, p245) -- name: Actor
	-- upvalues: (copy) v_u_105, (ref) v_u_63, (ref) v_u_64, (ref) v_u_65, (copy) v_u_2, (copy) v_u_62, (copy) v_u_239, (copy) v_u_1, (copy) v_u_236, (copy) v_u_187, (copy) v_u_186, (copy) v_u_185, (copy) v_u_184, (copy) v_u_114, (copy) v_u_23, (copy) v_u_4, (copy) v_u_38
	local v246 = v_u_105(p240)
	if not v_u_63 and (not v_u_64 and (not v_u_63 and os.clock() >= v_u_65)) then
		v_u_64 = true
		task.defer(function()
			-- upvalues: (ref) v_u_2, (ref) v_u_63, (ref) v_u_64, (ref) v_u_65
			local v_u_247 = {}
			for _, v248 in ipairs(v_u_2.Sheets) do
				local v249 = Instance.new("ImageLabel")
				v249.Image = v248
				table.insert(v_u_247, v249)
			end
			local v_u_250 = {}
			local v253, v254 = pcall(function()
				-- upvalues: (copy) v_u_247, (copy) v_u_250
				game:GetService("ContentProvider"):PreloadAsync(v_u_247, function(p251, p252)
					-- upvalues: (ref) v_u_250
					if p252 == Enum.AssetFetchStatus.Success then
						v_u_250[p251] = true
					end
				end)
			end)
			local v255 = v253
			for _, v256 in v_u_247 do
				if not (v_u_250[v256.Image] or v256.IsLoaded) then
					v253 = false
				end
				v256:Destroy()
			end
			v_u_63 = v253
			v_u_64 = false
			v_u_65 = os.clock() + 5
			if not v255 then
				warn("Tide V08 preload", v254)
			end
		end)
	end
	local v257 = p241.image
	if p240.c.audio and (p240.c.p.settings.sfx and not v246.voices[p242.id]) then
		v246.voices[p242.id] = v_u_62(p240.c.audio, "TideCast")
	end
	local v258 = p242.awake == true
	local v259 = p242.side == 2 and -1 or 1
	local v260
	if p242.hp > 0 then
		v260 = not p242.summoned
	else
		v260 = false
	end
	local v261 = v246.casts[p242.id]
	local v262 = v261 and (p244 - v261.at or 0) or 0
	local v263
	if v261 then
		if v260 then
			if v262 >= 0 then
				v263 = false
				local v264
				if v261.ult then
					v264 = v261.aw and 2.08 or 1.86
				else
					v264 = v261.aw and 1.63 or 1.64
				end
				if v262 < v264 then
					v263 = v258 == v261.aw
				end
			else
				v263 = false
			end
		else
			v263 = v260
		end
	else
		v263 = v261
	end
	local v265 = 85
	local v266 = 180
	local v267 = false
	local v268 = v_u_239(p242, p243)
	local v269, v270
	if v258 then
		v269 = v_u_1.TideAwake
		v270 = v_u_1.TideAwakeCells[v268 + 1]
	else
		v269 = v_u_1.TideBase
		v270 = v_u_1.TideBaseCells[v268 + 1]
	end
	if v263 then
		local v271 = p241.x
		local v272 = p241.y
		if v261.target and (v261.target ~= v261.id and p240.unitMap[v261.target]) then
			local v273, v274 = p240:Point(v261.target, true)
			v261.tx = v273
			v261.ty = v274
		end
		local v275 = v261.tx or v271 + 300 * v261.dir
		local v276 = v261.ty or v272
		local v277, v278 = v_u_236(v261, v262, p241.x, p241.y, v275, v276)
		v265 = v265 + (v277 - p241.x)
		v266 = v266 + (v278 - p241.y)
		local v279 = v261.ult and (v258 and v_u_187 or v_u_186) or (v258 and v_u_185 or v_u_184)
		local v280 = v261.ult and (v258 and v_u_2.Asura or v_u_2.Hammer) or (v258 and v_u_2.Awake or v_u_2.Base)
		if v_u_114(v246) then
			for v281 = 1, #v279, 2 do
				if v262 >= v279[v281] then
					continue
				end
				v282 = v279[v281 + 1]
			end
			local v282 = 0
			v270 = v280[v282 + 1]
			v269 = v_u_2.Sheets[v270[9]]
			v267 = v258 and (v261.ult and (p245 and v261.fx))
			if v267 then
				if v262 >= 0.708 then
					v267 = v262 < 1.278
				else
					v267 = false
				end
			end
		end
	end
	v257.AnchorPoint = Vector2.zero
	v257.Position = UDim2.fromOffset(0, 0)
	v257.Size = UDim2.fromOffset(170, 180)
	local v283 = v257:FindFirstChild("UD1Preview")
	if not v283 then
		local v284 = v257.ZIndex + 1
		v283 = Instance.new("ImageLabel")
		v283.Name = "UD1Preview"
		v283.BackgroundTransparency = 1
		v283.BorderSizePixel = 0
		v283.ResampleMode = Enum.ResamplerMode.Pixelated
		v283.AnchorPoint = Vector2.new(0.5, 0.5)
		v283.ZIndex = v284
		v283.Parent = v257
	end
	v_u_23(v246, v283, v269, v270, v259, v265, v266, 1, 1 - v257.ImageTransparency, not v267)
	if v283.ImageColor3 ~= v257.ImageColor3 then
		v283.ImageColor3 = v257.ImageColor3
	end
	p241.bodyHeight = v258 and p245 and 162 or 136
	if v258 and (v260 and (p245 and not v267)) then
		local v285
		if v263 then
			local v286 = v261.ult and 1.58 or 1.11
			local v287 = v261.ult and 1.8 or 1.37
			local v288 = v_u_4((v262 - -0.03) / 0.11, 0, 1)
			local v289 = v288 * v288 * (3 - v288 * 2)
			local v290 = v_u_4((v262 - v286) / (v287 - v286), 0, 1)
			v285 = v289 * (1 - v290 * v290 * (3 - v290 * 2)) or 0
		else
			v285 = 0
		end
		v_u_38(v257, v259, p244, v285, v265, v266, 136)
	else
		local v291 = v257:FindFirstChild("UD1Aura")
		if v291 then
			v291.Visible = false
		end
	end
	if v258 and v260 then
		v246.awake[p242.id] = true
	else
		v246.awake[p242.id] = nil
	end
	return true
end
local function v_u_312(p292, p293, p294, p295, p296, p297, p298, p299, p300, p301, p302) -- name: draw
	-- upvalues: (copy) v_u_2, (copy) v_u_23
	if p295 < 0 or p301 and p301 < 0.01 then
		return
	else
		local v303 = p295 * p296 + 0.00001
		local v304 = p294[math.floor(v303) + 1]
		if v304 and p292.used < 48 then
			local v305 = p292.used + 1
			p292.used = v305
			local v306 = v304[9] + (p300 and 8 or 0)
			local v307 = (p292.counts[v306] or 0) + 1
			p292.counts[v306] = v307
			local v308 = p292.layers[v306][v307]
			if not v308 then
				local v309 = p292.layers[v306]
				local v310 = v306 > 8
				local v311 = v310 and p293.ground or p293.effects
				v308 = Instance.new("ImageLabel")
				v308.Name = "Tide08FX"
				v308.BackgroundTransparency = 1
				v308.BorderSizePixel = 0
				v308.ResampleMode = Enum.ResamplerMode.Pixelated
				v308.AnchorPoint = Vector2.new(0.5, 0.5)
				v308.ZIndex = v310 and 6 or 23
				v308.Parent = v311
				v308.Image = v_u_2.Sheets[(v306 - 1) % 8 + 1]
				v308.ImageRectOffset = Vector2.zero
				v308.ImageRectSize = Vector2.one
				v308.Size = UDim2.fromOffset(1, 1)
				v308.Position = UDim2.fromOffset(1, 1)
				v308.ImageTransparency = 0.99
				table.insert(v309, v308)
			end
			p292.pool[v305] = v308
			v_u_23(p292, v308, v_u_2.Sheets[v304[9]], v304, p299, p297, p298, p302 or 1, p301, true)
		end
	end
end
local v_u_313 = {
	Color3.fromRGB(5, 22, 78),
	Color3.fromRGB(44, 9, 10),
	Color3.fromRGB(0, 39, 82),
	Color3.fromRGB(70, 0, 18)
}
local function v_u_354(p314, p315, p316, p317, p318, p319, p320, p321) -- name: cue
	-- upvalues: (copy) v_u_4, (copy) v_u_313, (copy) v_u_312, (copy) v_u_2, (copy) v_u_6, (copy) v_u_236
	local v322 = p316.ult and 0.57 or 0.36
	local v323 = p316.ult and 1.1 or 0.84
	local v324
	if p316.ult then
		v324 = p316.aw and 2.08 or 1.86
	else
		v324 = p316.aw and 1.63 or 1.64
	end
	local v325 = v_u_4((p317 - 0) / 0.34, 0, 1)
	local v326 = v325 * v325 * (3 - v325 * 2)
	local v327 = v_u_4((p317 - v323) / (v324 - v323), 0, 1)
	local v328 = v322 * (v326 * (1 - v327 * v327 * (3 - v327 * 2)))
	if p314.power < v328 then
		p314.power = v328
		p314.color = v_u_313[(p316.aw and 3 or 1) + (p316.ult and 1 or 0)]
	end
	local v329 = p316.dir
	if p316.ult then
		if p316.aw then
			local v330 = v_u_4((p317 - 0.224) / 0.527, 0, 1)
			local v331 = v330 * v330 * (3 - v330 * 2)
			local v332 = v_u_312
			local v333 = v_u_2.Sky
			local v334 = p318 + (p320 - p318) * v331
			local v335 = p319 + (p321 - p319) * v331
			local v336 = v_u_4((p317 - 1.16) / 0.41000000000000014, 0, 1)
			v332(p314, p315, v333, p317, 12, v334, v335, v329, true, 0.84 * (1 - v336 * v336 * (3 - v336 * 2)))
			local v337 = v_u_4((p317 - 0.374) / 0.367, 0, 1)
			local v338 = v337 * v337 * (3 - v337 * 2)
			v_u_312(p314, p315, v_u_2.Ascend, p317, 30, p318 + (p320 - p318 - 32 * v329) * v338, p319 + (p321 - p319) * v338, v329, true)
			v_u_312(p314, p315, v_u_2.Blade, p317 - 0.55, 48, p320, p321, v329, false)
			local v339 = v_u_312
			local v340 = v_u_2.Rift
			local v341 = p317 - 1.05
			local v342 = v_u_4((p317 - 1.65) / 0.33000000000000007, 0, 1)
			v339(p314, p315, v340, v341, 30, p320, p321, v329, false, 1 - v342 * v342 * (3 - v342 * 2))
		else
			local v343, v344 = v_u_236(p316, p317, p318, p319, p320, p321)
			v_u_312(p314, p315, v_u_2.Swing, p317, 40, v343, v344, v329, true)
			v_u_312(p314, p315, v_u_2.Head, p317 - 0.2833333333333333, 60, v343, v344, v329, p317 < 0.785)
			local v345 = v_u_312
			local v346 = v_u_2.Impact
			local v347 = p317 - 0.9
			local v348 = v_u_4((p317 - 1.48) / 0.3400000000000001, 0, 1)
			v345(p314, p315, v346, v347, 30, p320, p321, v329, false, 1 - v348 * v348 * (3 - v348 * 2))
		end
	elseif p316.aw then
		local v349 = (p320 - p318) * v329 - 309
		local v350 = v_u_4((p317 - 0.41) / 0.6200000000000001, 0, 1)
		local v351 = v350 * v350 * (3 - v350 * 2)
		v_u_312(p314, p315, v_u_2.Wave, p317, 24, p318 + v329 * v349 * v351, p319 + (p321 - p319) * v351, v329, true)
		v_u_312(p314, p315, v_u_2.Surf, p317, 24, p318 - 157 * v329 + v329 * v349 * v351, p319 + (p321 - p319) * v351, v329, true)
		local v352 = v_u_4((p317 - 0.511) / 0.239, 0, 1)
		local v353 = p318 + v329 * 124
		v_u_312(p314, p315, v_u_2.Toss, p317 - 0.4, 40, v353 + (p320 - v353) * v352, p319 - 77 + (p321 - p319) * v352 - v_u_6(3.141592653589793 * v352) * 23, v329, false)
		v_u_312(p314, p315, v_u_2.Bind, p317 - 0.75 + 0.06666666666666667, 30, p320, p321, v329, false, 0.93)
	else
		v_u_312(p314, p315, v_u_2.Grass, p317, 30, p318, p319, v329, true)
	end
end
function v3.Draw(p355, p356) -- name: Draw
	-- upvalues: (copy) v_u_114, (copy) v_u_354, (copy) v_u_312, (copy) v_u_2, (copy) v_u_4, (copy) v_u_5, (copy) v_u_80, (copy) v_u_145
	local v357 = p355.tideV05
	if not v357 then
		return
	end
	for v358, v359 in pairs(v357.voices) do
		if p355.unitMap[v358] and p355.unitMap[v358].key == "ud1_tide" then
			continue
		end
		v359:Destroy()
		v357.voices[v358] = nil
		v357.tracks[v358] = nil
	end
	local v360 = v357.counts
	table.clear(v360)
	v357.used = 0
	v357.power = 0
	if v357.basic then
		for v361, v362 in pairs(v357.basic) do
			if p355.c.p.settings.sfx and (p355.c.audio and p355.clock - v362 < 0.2) then
				p355.c.audio:Play("staff")
			end
			v357.basic[v361] = nil
		end
	end
	for v363 in pairs(v357.awake) do
		local v364 = p355.unitMap[v363]
		if v364 and (v364.hp > 0 and (v364.awake and v364.key == "ud1_tide")) then
			continue
		end
		v357.awake[v363] = nil
	end
	for v365, v366 in pairs(v357.casts) do
		local v367 = p355.unitMap[v365]
		local v368 = p355.clock - v366.at
		if v367 and (v367.hp > 0 and v367.key == "ud1_tide") and v367.awake == true == v366.aw then
			local v369
			if v366.ult then
				v369 = v366.aw and 2.08 or 1.86
			else
				v369 = v366.aw and 1.63 or 1.64
			end
			if v369 <= v368 then
				v357.casts[v365] = nil
			elseif v368 >= 0 and (v366.fx and (p356 and v_u_114(v357))) then
				local v370, v371 = p355:Point(v365, true)
				if v366.target and (v366.target ~= v366.id and p355.unitMap[v366.target]) then
					local v372, v373 = p355:Point(v366.target, true)
					v366.tx = v372
					v366.ty = v373
				end
				v_u_354(v357, p355, v366, v368, v370, v371, v366.tx or v370 + 300 * v366.dir, v366.ty or v371)
			else
				if p356 then
					continue
				end
				v366.fx = false
			end
		else
			v357.casts[v365] = nil
		end
	end
	for v374, v375 in pairs(v357.guard) do
		local v376 = p355.clock - v375
		if p356 and (v376 <= 0.45 and (p355.unitMap[v374] and p355.unitMap[v374].hp > 0)) then
			local v377, v378 = p355:Point(v374, true)
			if v376 < 0 or not v_u_114(v357) then
				continue
			end
			local v379 = v_u_312
			local v380 = v_u_2.Grass
			local v381 = v376 + 0.19
			local v382 = v_u_4((v376 - 0.15) / 0.30000000000000004, 0, 1)
			v379(v357, p355, v380, v381, 30, v377, v378, 1, true, 0.65 * (1 - v382 * v382 * (3 - v382 * 2)), 0.54)
		else
			v357.guard[v374] = nil
		end
	end
	if v357.power > 0.015 then
		local v383 = v_u_5(v357.power * 255)
		if v383 ~= v357.alpha or v357.lit ~= v357.color then
			v357.alpha = v383
			v357.lit = v357.color
			v357.light.BackgroundColor3 = v357.color
			v357.light.BackgroundTransparency = 1 - v383 / 255
		end
		if not v357.light.Visible then
			v357.light.Visible = true
		end
	elseif v357.light.Visible then
		v357.light.Visible = false
	end
	for v384, v385 in v357.prev do
		for v386 = (v357.counts[v384] or 0) + 1, v385 do
			v_u_80(v357.layers[v384][v386], v357)
		end
	end
	local v387 = v357.counts
	local v388 = v357.prev
	v357.prev = v387
	v357.counts = v388
	v_u_145(v357, p355, next(v357.awake) ~= nil, next(v357.casts) ~= nil)
end
return table.freeze(v3)
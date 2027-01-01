-- Path : ReplicatedStorage.ManhwaPixel.UD1Soul
local v_u_1 = {}
local v_u_2 = {
	[4] = require(script.Parent.UD1SolarAtlas),
	[5] = require(script.Parent.UD1JadeAtlas)
}
local v_u_3 = {
	["ud1_solar"] = 4,
	["ud1_jade"] = 5
}
local v_u_4 = math.clamp
local v_u_5 = math.round
local v_u_6 = math.sin
local v_u_7 = math.cos
local v_u_8 = math.floor
local function v_u_13(p9) -- name: resetPortrait
	local v10 = p9:FindFirstChild("UD1Aura")
	if v10 then
		v10:Destroy()
	end
	local v11 = p9:FindFirstChild("UD1Preview")
	if v11 and not v11:IsA("ImageLabel") then
		v11:Destroy()
		v11 = nil
	end
	if not v11 then
		local v12 = p9.ZIndex + 1
		v11 = Instance.new("ImageLabel")
		v11.BackgroundTransparency = 1
		v11.Name = "UD1Preview"
		v11.BorderSizePixel = 0
		v11.ResampleMode = Enum.ResamplerMode.Pixelated
		v11.Active = false
		v11.Interactable = false
		v11.AnchorPoint = Vector2.new(0.5, 0.5)
		v11.ZIndex = v12
		v11.Parent = p9
	end
	return v11
end
function v_u_1.Portrait(p_u_14, p15, p16) -- name: Portrait
	-- upvalues: (copy) v_u_2, (copy) v_u_13
	local v17 = v_u_2[p15]
	local v18 = v17.Showcase[p16 and 2 or 1]
	local v_u_19 = v_u_13(p_u_14)
	local v20 = p_u_14:GetAttribute("BoxSize") or p_u_14.Size.X.Offset
	p_u_14.Image = ""
	p_u_14.Size = UDim2.fromOffset(v20, v20)
	p_u_14.Position = UDim2.fromOffset(p_u_14:GetAttribute("BoxX") or 0, p_u_14:GetAttribute("BoxY") or 0)
	p_u_14:SetAttribute("PortraitArt", "UD1_" .. p15)
	p_u_14:SetAttribute("SpriteFrame", p16 and 4 or 0)
	v_u_19.Image = v17.Sheets[v18[9]]
	v_u_19.ImageRectOffset = Vector2.new(v18[1] + 0, v18[2])
	v_u_19.ImageRectSize = Vector2.new(1 * v18[3], v18[4])
	local v21 = v18[5]
	local v22 = v18[6]
	local v23 = 0.97 / math.max(v21, v22)
	v_u_19.Position = UDim2.fromScale(0.5, 0.99 - v18[6] * v23 * 0.5)
	v_u_19.Size = UDim2.fromScale(v18[5] * v23, v18[6] * v23)
	v_u_19.ImageTransparency = p_u_14.ImageTransparency
	v_u_19.ImageColor3 = p_u_14.ImageColor3
	v_u_19.Visible = true
	if not v_u_19:GetAttribute("FollowsParent") then
		v_u_19:SetAttribute("FollowsParent", true)
		local v_u_25 = p_u_14.Changed:Connect(function(p24)
			-- upvalues: (copy) v_u_19, (copy) p_u_14
			if p24 == "ImageColor3" or p24 == "ImageTransparency" then
				v_u_19[p24] = p_u_14[p24]
			end
		end)
		v_u_19.Destroying:Once(function()
			-- upvalues: (copy) v_u_25
			v_u_25:Disconnect()
		end)
	end
	return true
end
function v_u_1.Showcase(p_u_26, p_u_27, p28) -- name: Showcase
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_8
	v_u_1.Portrait(p_u_26, p_u_27, p28)
	if not p28 then
		return true
	end
	local v_u_29 = v_u_2[p_u_27]
	local v_u_30 = p_u_26.UD1Preview
	local v31 = v_u_29.Showcase[2][5]
	local v32 = v_u_29.Showcase[2][6]
	local v_u_33 = 0.97 / math.max(v31, v32)
	local v34 = v_u_30.ZIndex - 1
	local v_u_35 = Instance.new("ImageLabel")
	v_u_35.BackgroundTransparency = 1
	v_u_35.Name = "UD1Aura"
	v_u_35.BorderSizePixel = 0
	v_u_35.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_35.Active = false
	v_u_35.Interactable = false
	v_u_35.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_35.ZIndex = v34
	v_u_35.Parent = p_u_26
	local v_u_36 = v_u_29.Showcase[2]
	task.spawn(function()
		-- upvalues: (copy) v_u_35, (copy) v_u_30, (copy) p_u_26, (copy) p_u_27, (copy) v_u_29, (ref) v_u_8, (copy) v_u_33, (copy) v_u_36
		while v_u_35.Parent and (v_u_30.Parent and (p_u_26.Parent and (p_u_26:GetAttribute("PortraitArt") == "UD1_" .. p_u_27 and p_u_26:GetAttribute("SpriteFrame") == 4))) do
			local v37 = v_u_29
			local v38 = os.clock()
			local v39 = v37.Clips.Aura
			local v40
			if v39 then
				local v41 = v_u_8((v38 - v39.start) * v39.fps + 0.00001) % v39.count
				v40 = v37.Aura[v41 + 1]
			else
				v40 = nil
			end
			local v42 = v_u_35
			local v43 = p_u_26.Visible
			if v43 then
				if p_u_26.ImageTransparency < 0.98 then
					v43 = p_u_26.ImageColor3 ~= Color3.new()
				else
					v43 = false
				end
			end
			v42.Visible = v43
			if v_u_35.Visible then
				v_u_35.Image = v_u_29.Sheets[v40[9]]
				local v44 = v_u_35
				v44.ImageRectOffset = Vector2.new(v40[1] + 0, v40[2])
				v44.ImageRectSize = Vector2.new(1 * v40[3], v40[4])
				v_u_35.Position = UDim2.fromScale(0.5 + v_u_33 * (v40[5] / 2 - v40[7] + v_u_36[7] - v_u_36[5] / 2), 0.99 + v_u_33 * (v40[6] / 2 - v40[8] + v_u_36[8] - v_u_36[6]))
				v_u_35.Size = UDim2.fromScale(v40[5] * v_u_33, v40[6] * v_u_33)
				v_u_35.ImageTransparency = p_u_26.ImageTransparency
			end
			task.wait(0.066)
		end
		if v_u_35.Parent then
			v_u_35:Destroy()
		end
	end)
	return true
end
local function v_u_47(p45) -- name: scene
	local v46 = p45.ud1Soul
	if not v46 then
		v46 = {
			["casts"] = nil,
			["voices"] = nil,
			["batches"] = nil,
			["bodies"] = nil,
			["used"] = 0,
			["missing"] = 0,
			["casts"] = {},
			["voices"] = {},
			["batches"] = {},
			["bodies"] = {}
		}
		p45.ud1Soul = v46
	end
	return v46
end
local function v_u_56(p48, p49, p50) -- name: reserve
	-- upvalues: (copy) v_u_2
	local v51 = v_u_2[p49]
	local v52 = p50 > 8
	local v53 = v52 and p48.ground or p48.effects
	local v54 = "SoulFX" .. p49
	local v55 = Instance.new("ImageLabel")
	v55.BackgroundTransparency = 1
	v55.Name = v54
	v55.BorderSizePixel = 0
	v55.ResampleMode = Enum.ResamplerMode.Pixelated
	v55.Active = false
	v55.Interactable = false
	v55.AnchorPoint = Vector2.new(0.5, 0.5)
	v55.ZIndex = v52 and 6 or 23
	v55.Parent = v53
	v55.Image = v51.Sheets[(p50 - 1) % 8 + 1]
	v55.ImageRectOffset = Vector2.zero
	v55.ImageRectSize = Vector2.one
	v55.Size = UDim2.fromOffset(1, 1)
	v55.Position = UDim2.fromOffset(1, 1)
	v55.ImageTransparency = 0.99
	v55.Visible = true
	return {
		["o"] = v55
	}
end
local v_u_57 = {
	[4] = {
		3,
		3,
		3,
		6,
		3,
		6,
		6,
		3,
		3,
		3,
		3,
		3,
		4,
		3,
		3,
		3
	},
	[5] = {
		3,
		3,
		4,
		4,
		4,
		8,
		4,
		9,
		3,
		3,
		3,
		4,
		3,
		4,
		4,
		4
	}
}
local function v_u_70(p58, p59) -- name: batch
	-- upvalues: (copy) v_u_47, (copy) v_u_2, (copy) v_u_57, (copy) v_u_56
	local v60 = v_u_47(p58)
	local v61 = v60.batches[p59]
	if v61 then
		return v61
	end
	local v_u_62 = {
		["atlas"] = nil,
		["id"] = nil,
		["groups"] = nil,
		["pins"] = nil,
		["ready"] = false,
		["atlas"] = v_u_2[p59],
		["id"] = p59,
		["groups"] = {},
		["pins"] = {}
	}
	v60.batches[p59] = v_u_62
	for v63 = 1, 16 do
		local v64 = {
			["used"] = 0,
			["prev"] = 0
		}
		v_u_62.groups[v63] = v64
		for v65 = 1, v_u_57[p59][v63] do
			local v66 = v_u_56(p58, p59, v63)
			v64[v65] = v66
			if v65 ~= 1 then
				continue
			end
			local v67 = v_u_62.pins
			local v68 = v66.o
			table.insert(v67, v68)
		end
	end
	task.defer(function()
		-- upvalues: (ref) v_u_62
		if not v_u_62.dropped then
			local function v69()
				-- upvalues: (ref) v_u_62
				game:GetService("ContentProvider"):PreloadAsync(v_u_62.pins)
			end
			pcall(v69)
		end
	end)
	return v_u_62
end
local function v_u_76(p71) -- name: resident
	if p71.ready then
		return true
	end
	for _, v72 in p71.groups do
		for v73 = 1, #v72 do
			if v72[v73].o.IsLoaded then
				continue
			end
			return false
		end
	end
	for _, v74 in p71.groups do
		for v75 = 2, #v74 do
			v74[v75].o.Visible = false
		end
	end
	p71.ready = true
	return true
end
local function v_u_85(p77, p78, p79) -- name: voice
	-- upvalues: (copy) v_u_47, (copy) v_u_2
	local v80 = p77.c.audio
	local v81 = v_u_47(p77)
	local v82 = v81.voices[p78.id]
	if v82 and v82.Asset ~= v_u_2[p79].Sound then
		v82:Destroy()
		v81.voices[p78.id] = nil
		v82 = nil
	end
	if v82 or not (v80 and (v80.root and (v80.master and p77.c.p.settings.sfx))) then
		return v82
	end
	local v83 = Instance.new("AudioPlayer")
	v83.Name = "SoulCast" .. p79
	v83.Volume = 0
	v83.Asset = v_u_2[p79].Sound
	v83.Parent = v80.root
	local v84 = Instance.new("Wire")
	v84.SourceInstance = v83
	v84.TargetInstance = v80.master
	v84.Parent = v83
	v81.voices[p78.id] = v83
	return v83
end
local function v_u_95(p86, p87, p88) -- name: poseBank
	-- upvalues: (copy) v_u_2
	local v89 = p87.image
	local v90 = p86.bodies[p87]
	if not v90 or (v90.id ~= p88 or v90.im ~= v89) then
		v89.Image = ""
		v89.AnchorPoint = Vector2.zero
		v89.Position = UDim2.fromOffset(0, 0)
		v89.Size = UDim2.fromOffset(170, 180)
		v90 = {
			["id"] = p88,
			["im"] = v89
		}
		p86.bodies[p87] = v90
		for v91, v92 in v_u_2[p88].Sheets do
			local v93 = v89.ZIndex + 1
			local v94 = Instance.new("ImageLabel")
			v94.BackgroundTransparency = 1
			v94.Name = "SoulPose"
			v94.BorderSizePixel = 0
			v94.ResampleMode = Enum.ResamplerMode.Pixelated
			v94.Active = false
			v94.Interactable = false
			v94.AnchorPoint = Vector2.new(0.5, 0.5)
			v94.ZIndex = v93
			v94.Parent = v89
			v94.Image = v92
			v94.ImageRectOffset = Vector2.zero
			v94.ImageRectSize = Vector2.one
			v94.Size = UDim2.fromOffset(1, 1)
			v94.Position = UDim2.fromOffset(1, 1)
			v94.ImageTransparency = 0.99
			v94.Visible = true
			v90[v91] = {
				["o"] = v94
			}
		end
	end
	return v90
end
function v_u_1.Prime(p96, p97) -- name: Prime
	-- upvalues: (copy) v_u_3, (copy) v_u_70, (copy) v_u_85, (copy) v_u_95
	for _, v98 in p97 do
		local v99 = v_u_3[v98.key]
		if not v99 then
			continue
		end
		v_u_70(p96, v99)
		v_u_85(p96, v98, v99)
		local v100 = p96.views[v98.id]
		if not v100 then
			continue
		end
		v_u_95(p96.ud1Soul, v100, v99)
	end
end
function v_u_1.Loaded(p101) -- name: Loaded
	-- upvalues: (copy) v_u_76
	local v102 = p101.ud1Soul
	if not v102 then
		return false
	end
	for _, v103 in v102.batches do
		if v_u_76(v103) then
			continue
		end
		return false
	end
	for _, v104 in v102.bodies do
		if v104.ready then
			continue
		end
		for v105 = 1, 8 do
			if v104[v105].o.IsLoaded then
				continue
			end
			return false
		end
		v104.ready = true
	end
	for _, v106 in v102.voices do
		if v106.IsReady then
			continue
		end
		return false
	end
	return true
end
local function v_u_111(p107) -- name: clearLayer
	for v108 = p107.used + 1, p107.prev do
		local v109 = p107[v108]
		if v108 == 1 then
			local v110 = v109.o
			v110.ImageRectOffset = Vector2.zero
			v110.ImageRectSize = Vector2.one
			v110.Size = UDim2.fromOffset(1, 1)
			v110.Position = UDim2.fromOffset(1, 1)
			v110.ImageTransparency = 0.99
			v110.Visible = true
			v109.rect = nil
			v109.x = nil
			v109.w = nil
			v109.alpha = nil
		else
			v109.o.Visible = false
		end
	end
	p107.prev = p107.used
	p107.used = 0
end
function v_u_1.ResetPreview(p112) -- name: ResetPreview
	-- upvalues: (copy) v_u_111
	local v113 = p112.ud1Soul
	if v113 then
		local v114 = v113.casts
		table.clear(v114)
		for _, v115 in v113.voices do
			v115:Stop()
		end
		for _, v116 in v113.batches do
			for _, v117 in v116.groups do
				v_u_111(v117)
			end
		end
		v113.used = 0
	end
end
function v_u_1.Clear(p118, p119) -- name: Clear
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2
	local v120 = p118.ud1Soul
	if v120 then
		v_u_1.ResetPreview(p118)
		local v121 = {}
		local v122 = {}
		for _, v123 in p119 or {} do
			local v124 = v_u_3[v123.key]
			if not v124 then
				continue
			end
			v121[v124] = true
			v122[v123.id] = v124
		end
		for v125, v126 in v120.batches do
			if v121[v125] then
				continue
			end
			v126.dropped = true
			for _, v127 in v126.groups do
				for v128 = 1, #v127 do
					v127[v128].o:Destroy()
				end
			end
			v120.batches[v125] = nil
		end
		for v129, v130 in v120.voices do
			if v122[v129] and v130.Asset == v_u_2[v122[v129]].Sound then
				continue
			end
			v130:Destroy()
			v120.voices[v129] = nil
		end
		for _, v131 in v120.bodies do
			for v132 = 1, 8 do
				if not v131[v132].o.Parent then
					continue
				end
				v131[v132].o:Destroy()
			end
		end
		local v133 = v120.bodies
		table.clear(v133)
		if not next(v121) then
			p118.ud1Soul = nil
		end
	end
end
local function v_u_156(p134, p135, p136, p137, p138, p139, p140, p141, p142, p143) -- name: paint
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4
	local v144 = p134.o
	if p134.rect ~= p135 or p134.d ~= p136 then
		v144.ImageRectOffset = Vector2.new(p135[1] + (p136 < 0 and (p135[3] or 0) or 0), p135[2])
		v144.ImageRectSize = Vector2.new(p136 * p135[3], p135[4])
		p134.rect = p135
		p134.d = p136
	end
	local v145 = (p135[5] * 0.5 - p135[7]) * p139 * p136
	local v146 = (p135[6] * 0.5 - p135[8]) * p140
	local v147
	if p142 then
		local v148 = v_u_7(p142)
		local v149 = v_u_6(p142)
		v147 = v145 * v148 - v146 * v149
		v146 = v145 * v149 + v146 * v148
	else
		v147 = v145
	end
	local v150 = v_u_5(p137 + v147)
	local v151 = v_u_5(p138 + v146)
	local v152 = v_u_5(p135[5] * p139)
	local v153 = math.max(1, v152)
	local v154 = v_u_5(p135[6] * p140)
	local v155 = math.max(1, v154)
	if p134.x ~= v150 or p134.y ~= v151 then
		v144.Position = UDim2.fromOffset(v150, v151)
		p134.x = v150
		p134.y = v151
	end
	if p134.w ~= v153 or p134.h ~= v155 then
		v144.Size = UDim2.fromOffset(v153, v155)
		p134.w = v153
		p134.h = v155
	end
	if p134.alpha ~= p141 then
		v144.ImageTransparency = v_u_4(1 - p141, 0, 1)
		p134.alpha = p141
	end
	if p134.angle ~= p142 then
		v144.Rotation = p142 and (math.deg(p142) or 0) or 0
		p134.angle = p142
	end
	if v144.ZIndex ~= p143 then
		v144.ZIndex = p143
	end
	if not v144.Visible then
		v144.Visible = true
	end
end
local function v_u_179(p157, p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168, p169) -- name: draw
	-- upvalues: (copy) v_u_8, (copy) v_u_56, (copy) v_u_156
	if p166 and p166 < 0.01 then
		return
	else
		local v170 = p158.atlas
		local v171 = v170.Clips[p159]
		local v172
		if v171 then
			local v173 = v_u_8((p160 - v171.start) * v171.fps + 0.00001)
			if p167 then
				v173 = v173 % v171.count
			end
			v172 = v170[p159][v173 + 1]
		else
			v172 = nil
		end
		if v172 then
			local v174 = p157.ud1Soul
			local v175 = v172[9] + (p165 < 10 and 8 or 0)
			local v176 = p158.groups[v175]
			local v177 = v176.used + 1
			v176.used = v177
			if not v176[v177] then
				v176[v177] = v_u_56(p157, p158.id, v175)
				v174.growth = (v174.growth or 0) + 1
			end
			local v178 = v176[v177]
			v_u_156(v178, v172, p164, p161, p162, p163, p169 or p163, p166 or 1, p168, p165)
			v174.used = v174.used + 1
			if not v178.o.IsLoaded then
				v174.missing = v174.missing + 1
			end
		end
	end
end
function v_u_1.Event(p_u_180, p181, p182, p183) -- name: Event
	-- upvalues: (copy) v_u_47, (copy) v_u_70, (copy) v_u_85
	local v184 = v_u_47(p_u_180)
	local v185 = p181.a
	local v186 = v184.casts[v185]
	if p181.kind == "ud1_relay" or p181.kind == "ud1_contact" then
		if v186 then
			local v187 = (p181.castAt or v186.at) - v186.at
			if math.abs(v187) < 0.06 then
				if p181.kind == "ud1_relay" then
					v186.receivers = p181.receivers
				elseif p183 == 4 and (p181.t and p181.t ~= v186.target) then
					if v186.index == 4 then
						v186.extra[p181.t] = true
					else
						v186.target = p181.t
					end
				end
			end
		end
		return true
	end
	if p181.kind == "attack" then
		if v186 and p181.time >= v186.at + v186.move.impact then
			local v188 = v184.voices[v185]
			if v188 then
				v188:Stop()
			end
			v184.casts[v185] = nil
		end
		return true
	end
	if p181.kind ~= "special" and p181.kind ~= "ud1_skill" then
		return false
	end
	local v189 = p181.castAt or p181.time
	if v186 and v189 <= v186.at then
		return true
	end
	local v190 = v_u_70(p_u_180, p183)
	local v191 = (p182.awake and 3 or 1) + (p181.kind == "special" and 1 or 0)
	local v192 = {}
	if p183 == 5 then
		for v193, v194 in p_u_180.unitMap do
			if v194.side ~= p182.side or (v194.hp <= 0 or (v194.summoned or v193 == v185)) then
				continue
			end
			table.insert(v192, v193)
		end
		table.sort(v192, function(p195, p196)
			-- upvalues: (copy) p_u_180
			local v197 = p_u_180.unitMap[p195]
			local v198 = p_u_180.unitMap[p196]
			local v199 = v197.hp / v197.maxHp
			local v200 = v198.hp / v198.maxHp
			if v199 == v200 then
				return v197.slot < v198.slot
			else
				return v199 < v200
			end
		end)
		if #v192 == 0 then
			v192[1] = v185
		end
		local v201
		if v191 == 4 then
			v201 = 2
		elseif v191 == 3 then
			v201 = 1
		else
			v201 = 3
		end
		while v201 < #v192 do
			table.remove(v192)
		end
	end
	local v202 = v184.voices[v185]
	if v202 then
		v202:Stop()
	end
	v184.casts[v185] = nil
	v_u_85(p_u_180, p182, p183)
	local v203 = v184.casts
	local v204 = {
		["id"] = p183
	}
	local v205 = p_u_180.packet
	if v205 then
		v205 = p_u_180.packet.wave
	end
	v204.wave = v205
	v204.at = v189
	v204.aw = p182.awake == true
	v204.index = v191
	v204.target = p181.t
	v204.receivers = v192
	v204.extra = {}
	v204.move = v190.atlas.Motion[v191]
	v203[v185] = v204
	return true
end
local function v_u_218(p206, p207, p208, p209, p210, p211) -- name: movement
	-- upvalues: (copy) v_u_4
	if p207.id == 5 then
		return p211 * p208[2] * 1.17, p208[3] * 1.17
	end
	if p207.target and (p206.unitMap[p207.target] and p206.views[p207.target]) then
		local v212, v213 = p206:Point(p207.target, true)
		p207.tx = v212
		p207.ty = v213
	end
	local v214 = p207.tx or p209 + 327 * p211
	local v215 = p207.ty or p210
	local v216 = p207.index <= 2 and (v_u_4((v214 - p209) * p211 / 327, 0.15, 2.6) or 1) or 1
	local v217 = p207.index < 3 and (v_u_4(p208[2] / (p207.index == 1 and 146 or 236), 0, 1) or 0) or 0
	return p208[2] * v216 * p211, p208[3] + (v215 - p210) * v217
end
local function v_u_232(p219, p220, p221, p222, p223, p224, p225, p226, p227) -- name: body
	-- upvalues: (copy) v_u_95, (copy) v_u_156
	local v228 = p219.ud1Soul
	local v229 = p220.image
	local v230 = v_u_95(v228, p220, p221)
	local v231 = v230[p222[9]]
	if v231.o.IsLoaded or not (v230.last and v230.last.o.IsLoaded) then
		if v231 ~= v230.last then
			if v230.last then
				v230.last.o.Visible = false
				v230.last.o.Name = "SoulPose"
			end
			v231.o.Name = "UD1Preview"
			v230.last = v231
		end
		if v231.o.ImageColor3 ~= v229.ImageColor3 then
			v231.o.ImageColor3 = v229.ImageColor3
		end
		v_u_156(v231, p222, p223, 85 + p224, 180 + p225, p226, p226, p227 * (1 - v229.ImageTransparency), nil, v229.ZIndex + 1)
		if not v231.o.IsLoaded and p227 > 0 then
			v228.missing = v228.missing + 1
		end
	else
		v228.missing = v228.missing + 1
	end
end
local function v_u_237(p233, p234, p235, p236) -- name: basic
	return p235.pose == "attack" and p236 < 0.68 and (p233 == 5 and (p234 and (p236 < 0.15 and 15 or (p236 < 0.39 and 16 or (p236 < 0.52 and 7 or 15))) or (p236 < 0.15 and 11 or (p236 < 0.33 and 4 or (p236 < 0.52 and 5 or 4)))) or (p236 < 0.12 and 2 or (p236 < 0.26 and 3 or (p236 < 0.42 and 5 or (p236 < 0.54 and 6 or 3))))) or (p233 == 5 and p234 and 2 or 1)
end
function v_u_1.Actor(p238, p239, p240, p241, p242, p243, p244) -- name: Actor
	-- upvalues: (copy) v_u_70, (copy) v_u_8, (copy) v_u_4, (copy) v_u_218, (copy) v_u_6, (copy) v_u_237, (copy) v_u_76, (copy) v_u_179, (copy) v_u_232
	local v245 = v_u_70(p238, p244)
	local v246 = p238.ud1Soul
	local v247 = v245.atlas
	local v248 = p240.awake == true
	local v249 = p240.side == 2 and -1 or 1
	local v250 = v246.casts[p240.id]
	local v251 = v250 and (p242 - v250.at or 0) or 0
	if v250 and (p238.packet and v250.wave ~= p238.packet.wave or (v250.aw ~= v248 or (v250.id ~= p244 or (p240.hp <= 0 or v250.move.duration <= v251)))) then
		local v252 = p240.id
		local v253 = v246.voices[v252]
		if v253 then
			v253:Stop()
		end
		v246.casts[v252] = nil
		v250 = nil
	end
	local v254
	if p240.hp > 0 then
		v254 = not p240.summoned
	else
		v254 = false
	end
	local v255
	if v250 and v251 >= 0 then
		v255 = v250.move.motion[v_u_4(v_u_8(v251 * 60 + 0.5) + 1, 1, #v250.move.motion)] or nil
	else
		v255 = nil
	end
	local v256, v257 = p238:Point(p240.id, true)
	local v258 = 0
	local v259 = 0
	local v260 = p244 == 5 and 1.17 or 1
	if v255 then
		v258, v259 = v_u_218(p238, v250, v255, v256, v257, v249)
	elseif v254 then
		v259 = v248 and v_u_6(p242 * 3) * 2 + -3 or v_u_6(p242 * 3) + -1
	end
	local v261 = v255 and v255[1] or v_u_237(p244, v248, p240, p241)
	if p243 then
		if v254 then
			p243 = v_u_76(v245)
		else
			p243 = v254
		end
	end
	local v262 = v256 + v258
	local v263 = v257 + v259
	if p244 == 4 then
		local v264 = (v248 and v247.Awake or v247.Base)[v261]
		if v248 and (v254 and v_u_76(v245)) then
			local v265 = v262 + v249 * (v247.WingX[v261] or 4)
			local v266 = v263 + (v247.WingY[v261] or -88)
			if p243 then
				v_u_179(p238, v245, "Aura", p242, v262, v263, 1, v249, 4, 0.94, true)
				v_u_179(p238, v245, "Floor", p242, v256, v257, 1, v249, 5, 0.9, true)
			end
			v_u_179(p238, v245, v255 and v255[4] > 45 and "WingLift" or "WingIdle", p242, v265, v266, 1, v249, 7, 1 - p239.image.ImageTransparency, true)
		end
		v_u_232(p238, p239, p244, v264, v249, v258, v259, 1, 1)
		p239.bodyHeight = (v248 and 185 or 140) - v259
	else
		local v267 = v247.Poses[v261]
		local v268 = v_u_4(((v255 and (v255[7] / 100 or 0) or 0) - 0.26) / 0.55, 0, 1)
		local v269 = 0.98 * (1 - v268 * v268 * (3 - v268 * 2))
		if v248 and p243 then
			v_u_179(p238, v245, "Aura", p242, v256, v257, v260, v249, 4, v269, true)
			v_u_179(p238, v245, "Crown", p242, v256, v257, v260, v249, 21, v269, true)
		end
		v_u_232(p238, p239, p244, v267, v249, v258, v259, v260, p243 and v255 and (v255[8] / 100 or 1) or 1)
		if v254 and v_u_76(v245) then
			local v270 = v255 and v255[4] or (v248 and -37 or -32)
			local v271 = v255 and v255[5] or v_u_6(p242 * 4) + -69
			if not v255 and v261 > 2 then
				local v272 = v247.Motion[v248 and 3 or 2]
				local v273 = v272.palmByPose
				if v273 then
					v273 = v272.palmByPose[v261]
				end
				if v273 then
					v270 = v273[4]
					v271 = v273[5]
				end
			end
			local v274 = v255 and v255[6] / 100 or 1
			v_u_179(p238, v245, v248 and "Palm1" or "Palm0", p242, v256 + v249 * v270 * v260, v257 + v271 * v260, v260, v249, 22, v274 * (1 - p239.image.ImageTransparency), true)
		end
		p239.bodyHeight = (v248 and p243 and 190 or 154) - v259
	end
	return true
end
local function v_u_290(p275, p276, p277, p278) -- name: sound
	-- upvalues: (copy) v_u_4
	if p276 then
		local v279 = p275.c
		local v280 = v279.b or {}
		local v281 = v279.p.settings
		if v280.done or (not v281.sfx or v279.audio and v279.audio.muted) then
			if p276.IsPlaying then
				p276:Stop()
			end
			p277.started = false
			return
		elseif p276.IsReady and p278 >= 0 then
			local v282 = (v281.sfxVolume or (v279.audio.volume or 8)) * 0.084
			local v283 = v_u_4(v280.speed or 1, 0.1, 3)
			local v284 = p277.move
			local v285 = v284.start + p278
			local v286 = p276.TimeLength
			local v287 = v284.start + v284.duration
			local v288 = math.min(v286, v287)
			if v288 - 0.002 <= v285 then
				if p276.IsPlaying then
					p276:Stop()
				end
				return
			elseif v280.paused then
				if p276.IsPlaying then
					p276:Stop()
				end
				p277.started = false
				return
			else
				if p276.Volume ~= v282 then
					p276.Volume = v282
				end
				if p276.PlaybackSpeed ~= v283 then
					p276.PlaybackSpeed = v283
				end
				if p277.started then
					if p276.IsPlaying then
						local v289 = p276.TimePosition - v285
						if math.abs(v289) > 0.14 then
							p276.TimePosition = v285
						end
					end
				else
					p276:Stop()
					p276.Looping = false
					p276.PlaybackRegion = NumberRange.new(v284.start, v288)
					p276.TimePosition = v285
					p276:Play()
					p277.started = true
				end
			end
		else
			return
		end
	else
		return
	end
end
for _, v291 in v_u_2[5].Motion do
	v291.palmByPose = {}
	for _, v292 in v291.motion do
		if v291.palmByPose[v292[1]] then
			continue
		end
		v291.palmByPose[v292[1]] = v292
	end
end
local function v_u_325(p293, p294, p295, p296, p297, p298, p299) -- name: solar
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_218, (copy) v_u_179
	local v300 = p295.move.motion[v_u_4(v_u_8(p296 * 60 + 0.5) + 1, 1, #p295.move.motion)]
	if p295.target and (p293.unitMap[p295.target] and p293.views[p295.target]) then
		local v301, v302 = p293:Point(p295.target, true)
		p295.tx = v301
		p295.ty = v302
	end
	local v303 = p295.tx or p297 + 327 * p299
	local v304 = p295.ty or p298
	local v305, v306 = v_u_218(p293, p295, v300, p297, p298, p299)
	local v307 = p295.index
	local v308 = p295.move.name
	local v309 = p296 - p295.move.impact
	if v307 == 1 then
		local v310 = p297 + v305 + p299 * (v300[5] or 10)
		local v311 = p298 + v306 + (v300[6] or -51)
		local v312 = v300[7] and v300[7] / 1000
		if not v312 then
			local v313 = v_u_4((p296 - 1.32) / 0.22999999999999998, 0, 1)
			v312 = v313 * v313 * (3 - v313 * 2)
		end
		v_u_179(p293, p294, "Disc", p296, v310 + (v303 - 19 * p299 - v310) * v312, v311 + (v304 - 65 - v311) * v312, 1, p299, 24)
	else
		v_u_179(p293, p294, v308 .. "Edge", p296, p297 + v305, p298 + v306, 1, p299, 24)
		if v307 == 2 then
			v_u_179(p293, p294, "Dash", p296 - 1.32, p297, p298, 1, p299, 5)
			v_u_179(p293, p294, "Slash", p296, v303, v304, 1, p299, 25)
		elseif v307 == 3 then
			v_u_179(p293, p294, "Gate", p296, v303, v304, 1, p299, 6)
			v_u_179(p293, p294, "Blade", p296, v303, v304, 1, p299, 24)
		else
			local v314 = v_u_4((p296 - 1.03) / 1.4799999999999998, 0, 1)
			local v315 = v314 * v314 * (3 - v314 * 2)
			local v316 = v_u_4((p296 - 3.44) / 1.1400000000000001, 0, 1)
			local v317 = v315 * (1 - v316 * v316 * (3 - v316 * 2))
			v_u_179(p293, p294, "Sun", p296, p297, p298, 1, p299, 2, v317, true)
			v_u_179(p293, p294, "Echo", p296, p297, p298, 1, p299, 3, v317, true)
			local v318 = v_u_179
			local v319 = v_u_4((p296 - 1.5) / 1.23, 0, 1)
			local v320 = v319 * v319 * (3 - v319 * 2)
			local v321 = v_u_4((p296 - 3.7) / 0.5099999999999998, 0, 1)
			v318(p293, p294, "SunTop", p296, v303, v304, 1, p299, 5, v320 * (1 - v321 * v321 * (3 - v321 * 2)), true)
			v_u_179(p293, p294, "Pillar", p296, v303, v304, 1, p299, 24)
			for v322 in p295.extra do
				if not p293.views[v322] then
					continue
				end
				local v323, v324 = p293:Point(v322, true)
				v_u_179(p293, p294, "JudgmentHit", v309, v323, v324, 0.58, p299, 25, 0.72)
			end
		end
	end
	v_u_179(p293, p294, v308 .. "Hit", v309, v303, v304, 1, p299, 26)
	v_u_179(p293, p294, "Landing", v309, v303, v304, 1, p299, 6)
end
local function v_u_342(p326, p327, p328, p329, p330, p331, p332, p333) -- name: beam
	-- upvalues: (copy) v_u_179, (copy) v_u_4
	local v334 = p332 - p330
	local v335 = p333 - p331
	local v336 = v334 * v334 + v335 * v335
	local v337 = math.sqrt(v336)
	if v337 >= 10 then
		local v338 = v334 < 0 and -1 or 1
		local v339 = v338 * v335
		local v340 = v338 * v334
		local v341 = math.atan2(v339, v340)
		v_u_179(p326, p327, p328, p329, p330, p331, v337 / 300, v338, 25, 1, false, v341, (v_u_4(v337 / 340, 0.4, 1.05)))
	end
end
local function v_u_364(p343, p344, p345, p346, p347, p348, p349) -- name: jade
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_179, (copy) v_u_342
	local v350 = p345.move
	local v351 = v350.name
	local v352 = p345.move.motion[v_u_4(v_u_8(p346 * 60 + 0.5) + 1, 1, #p345.move.motion)]
	local v353 = p345.index
	local v354 = p346 - v350.impact
	if v353 < 3 then
		v_u_179(p343, p344, v351 .. "Soul", p346, p347, p348, 1.17, p349, 6)
		v_u_179(p343, p344, v351 .. "Ring", p346, p347, p348, 1.17, p349, 23)
		v_u_179(p343, p344, v353 == 1 and "Spin" or "Speed", p346, p347, p348, 1.17, p349, 7)
	else
		if v353 == 3 then
			v_u_179(p343, p344, "Dawn", p346, p347, p348, 1.17, p349, 6)
		end
		v_u_179(p343, p344, v351 .. "Tower", p346, p347, p348, 1.17, p349, 23)
	end
	if v353 ~= 3 then
		v_u_179(p343, p344, v351 .. "Cast", p346, p347, p348, 1.17, p349, 24)
	end
	local v355 = p347 + p349 * v352[4] * 1.17
	local v356 = p348 + (v352[5] - 48) * 1.17
	if v353 >= 3 then
		v355 = p347 + 7 * p349
		v356 = p348 - (v353 == 3 and 65 or 176) * 1.17
	end
	for _, v357 in p345.receivers do
		local v358 = p343.unitMap[v357]
		if not v358 or (v358.hp <= 0 or not p343.views[v357]) then
			continue
		end
		local v359, v360 = p343:Point(v357, true)
		v_u_342(p343, p344, v351 .. "Ray", p346 - v350.release, v355, v356, v359, v360 - 61)
		if v353 == 4 then
			v_u_342(p343, p344, "RepeatRay", p346 - 3.73, p347 + 7 * p349, p348 - 76.05, v359, v360 - 61)
		end
		local v361
		if v353 == 4 then
			v361 = p346 >= 3.72
		else
			v361 = false
		end
		local v362 = v361 and "Six" or v351
		local v363
		if v361 then
			v363 = p346 - 3.96 or v354
		else
			v363 = v354
		end
		v_u_179(p343, p344, v362 .. "Back", v363, v359, v360, 1.17, p349, 7)
		v_u_179(p343, p344, v362 .. "Front", v363, v359, v360, 1.17, p349, 26)
	end
end
function v_u_1.Draw(p365, p366) -- name: Draw
	-- upvalues: (copy) v_u_3, (copy) v_u_290, (copy) v_u_76, (copy) v_u_325, (copy) v_u_364, (copy) v_u_111
	local v367 = p365.ud1Soul
	if v367 then
		for v368, v369 in v367.casts do
			local v370 = p365.unitMap[v368]
			local v371 = p365.clock - v369.at
			if v370 and (not p365.packet or p365.packet.wave == v369.wave) and (v370.hp > 0 and v_u_3[v370.key] == v369.id) and (v369.aw == (v370.awake == true) and v369.move.duration > v371) then
				if v371 < 0 then
					continue
				end
				local v372 = v367.batches[v369.id]
				v_u_290(p365, v367.voices[v368], v369, v371)
				if not (p366 and (v372 and v_u_76(v372))) then
					continue
				end
				local v373 = v370.side == 2 and -1 or 1
				local v374, v375 = p365:Point(v368, true)
				if v369.id == 4 then
					v_u_325(p365, v372, v369, v371, v374, v375, v373)
				else
					v_u_364(p365, v372, v369, v371, v374, v375, v373)
				end
			else
				local v376 = v367.voices[v368]
				if v376 then
					v376:Stop()
				end
				v367.casts[v368] = nil
			end
		end
		v367.active = v367.used
		v367.used = 0
		for _, v377 in v367.batches do
			for _, v378 in v377.groups do
				v_u_111(v378)
			end
		end
	end
end
return table.freeze(v_u_1)
-- Path : ReplicatedStorage.ManhwaPixel.UD1Mythic
local v_u_1 = {}
local v_u_2 = {
	["ud1_oscar"] = 6,
	["ud1_zhuo"] = 7,
	["ud1_frost"] = 8,
	["ud1_kartein"] = 9,
	["ud1_roxana"] = 10,
	["ud1_miria"] = 11,
	["ud1_ryder"] = 12,
	["ud1_junho"] = 13,
	["ud1_kai"] = 14,
	["ud1_jiyoung"] = 15,
	["ud1_ilpyo"] = 16,
	["ud1_gina"] = 17,
	["ud1_yerim"] = 18,
	["ud1_jihye"] = 19,
	["ud1_gilyoung"] = 20,
	["ud1_jinchul"] = 21
}
local v_u_6 = setmetatable({}, {
	["__index"] = function(p3, p4) -- name: __index
		local v5 = require(script.Parent[(p4 >= 11 and "UD1V01_" or "UD1Mythic") .. tostring(p4)])
		rawset(p3, p4, v5)
		return v5
	end
})
local v_u_7 = math.clamp
local v_u_8 = math.round
local v_u_9 = math.sin
local v_u_10 = math.cos
local v_u_11 = math.floor
local function v_u_16(p12) -- name: resetPortrait
	local v13 = p12:FindFirstChild("UD1Aura")
	if v13 then
		v13:Destroy()
	end
	local v14 = p12:FindFirstChild("UD1Preview")
	if v14 and not v14:IsA("ImageLabel") then
		v14:Destroy()
		v14 = nil
	end
	if not v14 then
		local v15 = p12.ZIndex + 1
		v14 = Instance.new("ImageLabel")
		v14.BackgroundTransparency = 1
		v14.Name = "UD1Preview"
		v14.BorderSizePixel = 0
		v14.ResampleMode = Enum.ResamplerMode.Pixelated
		v14.Active = false
		v14.Interactable = false
		v14.AnchorPoint = Vector2.new(0.5, 0.5)
		v14.ZIndex = v15
		v14.Parent = p12
	end
	return v14
end
function v_u_1.Portrait(p_u_17, p18, p19) -- name: Portrait
	-- upvalues: (copy) v_u_6, (copy) v_u_16
	local v20 = v_u_6[p18]
	local v21 = v20.Showcase[p19 and 2 or 1]
	local v_u_22 = v_u_16(p_u_17)
	local v23 = p_u_17:GetAttribute("BoxSize") or p_u_17.Size.X.Offset
	p_u_17.Image = ""
	p_u_17.Size = UDim2.fromOffset(v23, v23)
	p_u_17.Position = UDim2.fromOffset(p_u_17:GetAttribute("BoxX") or 0, p_u_17:GetAttribute("BoxY") or 0)
	p_u_17:SetAttribute("PortraitArt", "UD1_" .. p18)
	p_u_17:SetAttribute("SpriteFrame", p19 and 4 or 0)
	v_u_22.Image = v20.Sheets[v21[9]]
	v_u_22.ImageRectOffset = Vector2.new(v21[1] + 0, v21[2])
	v_u_22.ImageRectSize = Vector2.new(1 * v21[3], v21[4])
	local v24 = v21[5]
	local v25 = v21[6]
	local v26 = 0.97 / math.max(v24, v25)
	v_u_22.Position = UDim2.fromScale(0.5, 0.99 - v21[6] * v26 * 0.5)
	v_u_22.Size = UDim2.fromScale(v21[5] * v26, v21[6] * v26)
	v_u_22.ImageTransparency = p_u_17.ImageTransparency
	v_u_22.ImageColor3 = p_u_17.ImageColor3
	v_u_22.Visible = true
	if not v_u_22:GetAttribute("FollowsParent") then
		v_u_22:SetAttribute("FollowsParent", true)
		local v_u_28 = p_u_17.Changed:Connect(function(p27)
			-- upvalues: (copy) v_u_22, (copy) p_u_17
			if p27 == "ImageColor3" or p27 == "ImageTransparency" then
				v_u_22[p27] = p_u_17[p27]
			end
		end)
		v_u_22.Destroying:Once(function()
			-- upvalues: (copy) v_u_28
			v_u_28:Disconnect()
		end)
	end
	return true
end
function v_u_1.Showcase(p_u_29, p_u_30, p31) -- name: Showcase
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_11
	v_u_1.Portrait(p_u_29, p_u_30, p31)
	if not p31 then
		return true
	end
	local v_u_32 = v_u_6[p_u_30]
	local v_u_33 = p_u_29.UD1Preview
	local v34 = v_u_32.Showcase[2][5]
	local v35 = v_u_32.Showcase[2][6]
	local v_u_36 = 0.97 / math.max(v34, v35)
	local v37 = v_u_33.ZIndex - 1
	local v_u_38 = Instance.new("ImageLabel")
	v_u_38.BackgroundTransparency = 1
	v_u_38.Name = "UD1Aura"
	v_u_38.BorderSizePixel = 0
	v_u_38.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_38.Active = false
	v_u_38.Interactable = false
	v_u_38.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_38.ZIndex = v37
	v_u_38.Parent = p_u_29
	local v_u_39 = v_u_32.Showcase[2]
	task.spawn(function()
		-- upvalues: (copy) v_u_38, (copy) v_u_33, (copy) p_u_29, (copy) p_u_30, (copy) v_u_32, (ref) v_u_11, (copy) v_u_36, (copy) v_u_39
		while v_u_38.Parent and (v_u_33.Parent and (p_u_29.Parent and (p_u_29:GetAttribute("PortraitArt") == "UD1_" .. p_u_30 and p_u_29:GetAttribute("SpriteFrame") == 4))) do
			local v40 = v_u_32
			local v41 = os.clock()
			local v42 = v40.Clips.Aura
			local v43
			if v42 then
				local v44 = v_u_11((v41 - v42.start) * v42.fps + 0.00001) % v42.count
				v43 = v40.Aura[v44 + 1]
			else
				v43 = nil
			end
			local v45 = v_u_38
			local v46 = p_u_29.Visible
			if v46 then
				if p_u_29.ImageTransparency < 0.98 then
					v46 = p_u_29.ImageColor3 ~= Color3.new()
				else
					v46 = false
				end
			end
			v45.Visible = v46
			if v_u_38.Visible then
				v_u_38.Image = v_u_32.Sheets[v43[9]]
				local v47 = v_u_38
				v47.ImageRectOffset = Vector2.new(v43[1] + 0, v43[2])
				v47.ImageRectSize = Vector2.new(1 * v43[3], v43[4])
				v_u_38.Position = UDim2.fromScale(0.5 + v_u_36 * (v43[5] / 2 - v43[7] + v_u_39[7] - v_u_39[5] / 2), 0.99 + v_u_36 * (v43[6] / 2 - v43[8] + v_u_39[8] - v_u_39[6]))
				v_u_38.Size = UDim2.fromScale(v43[5] * v_u_36, v43[6] * v_u_36)
				v_u_38.ImageTransparency = p_u_29.ImageTransparency
			end
			task.wait(0.066)
		end
		if v_u_38.Parent then
			v_u_38:Destroy()
		end
	end)
	return true
end
local function v_u_50(p48) -- name: scene
	local v49 = p48.ud1Mythic
	if not v49 then
		v49 = {
			["casts"] = nil,
			["ghosts"] = nil,
			["voices"] = nil,
			["batches"] = nil,
			["bodies"] = nil,
			["used"] = 0,
			["missing"] = 0,
			["casts"] = {},
			["ghosts"] = {},
			["voices"] = {},
			["batches"] = {},
			["bodies"] = {}
		}
		p48.ud1Mythic = v49
	end
	return v49
end
local function v_u_59(p51, p52, p53) -- name: reserve
	-- upvalues: (copy) v_u_6
	local v54 = v_u_6[p52]
	local v55 = p53 > 8
	local v56 = v55 and p51.ground or p51.effects
	local v57 = "MythicFX" .. p52
	local v58 = Instance.new("ImageLabel")
	v58.BackgroundTransparency = 1
	v58.Name = v57
	v58.BorderSizePixel = 0
	v58.ResampleMode = Enum.ResamplerMode.Pixelated
	v58.Active = false
	v58.Interactable = false
	v58.AnchorPoint = Vector2.new(0.5, 0.5)
	v58.ZIndex = v55 and 6 or 23
	v58.Parent = v56
	v58.Image = v54.Sheets[(p53 - 1) % 8 + 1]
	v58.ImageRectOffset = Vector2.zero
	v58.ImageRectSize = Vector2.one
	v58.Size = UDim2.fromOffset(1, 1)
	v58.Position = UDim2.fromOffset(1, 1)
	v58.ImageTransparency = 0.99
	v58.Visible = true
	return {
		["o"] = v58
	}
end
local v_u_80 = setmetatable({}, {
	["__index"] = function(p60, p61) -- name: __index
		-- upvalues: (copy) v_u_6, (copy) v_u_11
		local v62 = v_u_6[p61]
		if v62.Capacity then
			local v63 = v62.Capacity
			rawset(p60, p61, v63)
			return v62.Capacity
		end
		local v64 = table.create(16, 1)
		for _, v65 in v62.Motion do
			for v66 = 0, v65.duration * 20 do
				local v67 = table.create(16, 0)
				for _, v68 in v65.layers do
					local v69 = v68 .. (v65.start == 0 and 1 or (v65.start == 4 and 2 or (v65.start == 9 and 3 or 4)))
					local v70 = v68 == "Ward" and true or v68 == "Back"
					local v71 = v66 / 20
					local v72 = v62.Clips[v69]
					local v73
					if v72 then
						local v74 = v_u_11((v71 - v72.start) * v72.fps + 0.00001)
						v73 = v62[v69][v74 + 1]
					else
						v73 = nil
					end
					if not v73 then
						continue
					end
					local v75 = v73[9] + (v70 and 8 or 0)
					v67[v75] = v67[v75] + 1
				end
				for v76, v77 in v67 do
					local v78 = v64[v76]
					local v79 = v77 + 1
					v64[v76] = math.max(v78, v79)
				end
			end
		end
		rawset(p60, p61, v64)
		return v64
	end
})
local function v_u_93(p81, p82) -- name: batch
	-- upvalues: (copy) v_u_50, (copy) v_u_6, (copy) v_u_80, (copy) v_u_59
	local v83 = v_u_50(p81)
	local v84 = v83.batches[p82]
	if v84 then
		return v84
	end
	local v_u_85 = {
		["atlas"] = nil,
		["id"] = nil,
		["groups"] = nil,
		["pins"] = nil,
		["ready"] = false,
		["atlas"] = v_u_6[p82],
		["id"] = p82,
		["groups"] = {},
		["pins"] = {}
	}
	v83.batches[p82] = v_u_85
	for v86 = 1, 16 do
		local v87 = {
			["used"] = 0,
			["prev"] = 0
		}
		v_u_85.groups[v86] = v87
		for v88 = 1, (v86 - 1) % 8 < #v_u_85.atlas.Sheets and (v_u_80[p82][v86] or 0) or 0 do
			local v89 = v_u_59(p81, p82, v86)
			v87[v88] = v89
			if v88 ~= 1 then
				continue
			end
			local v90 = v_u_85.pins
			local v91 = v89.o
			table.insert(v90, v91)
		end
	end
	task.defer(function()
		-- upvalues: (ref) v_u_85
		if not v_u_85.dropped then
			local function v92()
				-- upvalues: (ref) v_u_85
				game:GetService("ContentProvider"):PreloadAsync(v_u_85.pins)
			end
			pcall(v92)
		end
	end)
	return v_u_85
end
local function v_u_99(p94) -- name: resident
	if p94.ready then
		return true
	end
	for _, v95 in p94.groups do
		for v96 = 1, #v95 do
			if v95[v96].o.IsLoaded then
				continue
			end
			return false
		end
	end
	for _, v97 in p94.groups do
		for v98 = 2, #v97 do
			v97[v98].o.Visible = false
		end
	end
	p94.ready = true
	return true
end
local function v_u_108(p100, p101, p102) -- name: voice
	-- upvalues: (copy) v_u_50, (copy) v_u_6
	local v103 = p100.c.audio
	local v104 = v_u_50(p100)
	local v105 = v104.voices[p101.id]
	if v105 and v105.Asset ~= v_u_6[p102].Sound then
		v105:Destroy()
		v104.voices[p101.id] = nil
		v105 = nil
	end
	if v105 or not (v103 and (v103.root and (v103.master and p100.c.p.settings.sfx))) then
		return v105
	end
	local v106 = Instance.new("AudioPlayer")
	v106.Name = "MythicCast" .. p102
	v106.Volume = 0
	v106.Asset = v_u_6[p102].Sound
	v106.Parent = v103.root
	local v107 = Instance.new("Wire")
	v107.SourceInstance = v106
	v107.TargetInstance = v103.master
	v107.Parent = v106
	v104.voices[p101.id] = v106
	return v106
end
local function v_u_118(p109, p110, p111) -- name: poseBank
	-- upvalues: (copy) v_u_6
	local v112 = p110.image
	local v113 = p109.bodies[p110]
	if not v113 or (v113.id ~= p111 or v113.im ~= v112) then
		v112.Image = ""
		v112.AnchorPoint = Vector2.zero
		v112.Position = UDim2.fromOffset(0, 0)
		v112.Size = UDim2.fromOffset(170, 180)
		v113 = {
			["id"] = p111,
			["im"] = v112
		}
		p109.bodies[p110] = v113
		for v114 = 1, 1 do
			local v115 = v_u_6[p111].Sheets[1]
			local v116 = v112.ZIndex + 1
			local v117 = Instance.new("ImageLabel")
			v117.BackgroundTransparency = 1
			v117.Name = "MythicPose"
			v117.BorderSizePixel = 0
			v117.ResampleMode = Enum.ResamplerMode.Pixelated
			v117.Active = false
			v117.Interactable = false
			v117.AnchorPoint = Vector2.new(0.5, 0.5)
			v117.ZIndex = v116
			v117.Parent = v112
			v117.Image = v115
			v117.ImageRectOffset = Vector2.zero
			v117.ImageRectSize = Vector2.one
			v117.Size = UDim2.fromOffset(1, 1)
			v117.Position = UDim2.fromOffset(1, 1)
			v117.ImageTransparency = 0.99
			v117.Visible = true
			v113[v114] = {
				["o"] = v117
			}
		end
	end
	return v113
end
function v_u_1.Prime(p119, p120) -- name: Prime
	-- upvalues: (copy) v_u_2, (copy) v_u_93, (copy) v_u_108, (copy) v_u_118
	for _, v121 in p120 do
		local v122 = v_u_2[v121.key]
		if not v122 then
			continue
		end
		v_u_93(p119, v122)
		v_u_108(p119, v121, v122)
		local v123 = p119.views[v121.id]
		if not v123 then
			continue
		end
		if v122 >= 11 and (not v123.x and p119.c.Position) then
			local v124, v125 = p119.c:Position(v121)
			v123.frame.Position = UDim2.fromOffset(v124, v125)
		end
		v_u_118(p119.ud1Mythic, v123, v122)
	end
end
function v_u_1.Loaded(p126) -- name: Loaded
	-- upvalues: (copy) v_u_99
	local v127 = p126.ud1Mythic
	if not v127 then
		return false
	end
	for _, v128 in v127.batches do
		if v_u_99(v128) then
			continue
		end
		return false
	end
	for _, v129 in v127.bodies do
		if v129.ready then
			continue
		end
		if not v129[1].o.IsLoaded then
			return false
		end
		v129.ready = true
	end
	for _, v130 in v127.voices do
		if v130.IsReady then
			continue
		end
		return false
	end
	return true
end
local function v_u_135(p131) -- name: clearLayer
	for v132 = p131.used + 1, p131.prev do
		local v133 = p131[v132]
		if v132 == 1 then
			local v134 = v133.o
			v134.ImageRectOffset = Vector2.zero
			v134.ImageRectSize = Vector2.one
			v134.Size = UDim2.fromOffset(1, 1)
			v134.Position = UDim2.fromOffset(1, 1)
			v134.ImageTransparency = 0.99
			v134.Visible = true
			v133.rect = nil
			v133.x = nil
			v133.w = nil
			v133.alpha = nil
		else
			v133.o.Visible = false
		end
	end
	p131.prev = p131.used
	p131.used = 0
end
function v_u_1.ResetPreview(p136) -- name: ResetPreview
	-- upvalues: (copy) v_u_135
	local v137 = p136.ud1Mythic
	if v137 then
		local v138 = v137.casts
		table.clear(v138)
		for _, v139 in v137.voices do
			v139:Stop()
		end
		for _, v140 in v137.batches do
			for _, v141 in v140.groups do
				v_u_135(v141)
			end
		end
		v137.used = 0
		for _, v142 in v137.ghosts do
			for _, v143 in v142 do
				v143.Visible = false
			end
		end
	end
end
function v_u_1.Clear(p144, p145) -- name: Clear
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_6
	local v146 = p144.ud1Mythic
	if v146 then
		v_u_1.ResetPreview(p144)
		local v147 = {}
		local v148 = {}
		for _, v149 in p145 or {} do
			local v150 = v_u_2[v149.key]
			if not v150 then
				continue
			end
			v147[v150] = true
			v148[v149.id] = v150
		end
		for v151, v152 in v146.batches do
			if v147[v151] then
				continue
			end
			v152.dropped = true
			for _, v153 in v152.groups do
				for v154 = 1, #v153 do
					v153[v154].o:Destroy()
				end
			end
			v146.batches[v151] = nil
		end
		for v155, v156 in v146.voices do
			if v148[v155] and v156.Asset == v_u_6[v148[v155]].Sound then
				continue
			end
			v156:Destroy()
			v146.voices[v155] = nil
		end
		for _, v157 in v146.bodies do
			if not v157[1].o.Parent then
				continue
			end
			v157[1].o:Destroy()
		end
		for _, v158 in v146.ghosts do
			for _, v159 in v158 do
				v159:Destroy()
			end
		end
		local v160 = v146.ghosts
		table.clear(v160)
		local v161 = v146.bodies
		table.clear(v161)
		if not next(v147) then
			p144.ud1Mythic = nil
		end
	end
end
local function v_u_184(p162, p163, p164, p165, p166, p167, p168, p169, p170, p171) -- name: paint
	-- upvalues: (copy) v_u_10, (copy) v_u_9, (copy) v_u_8, (copy) v_u_7
	local v172 = p162.o
	if p162.rect ~= p163 or p162.d ~= p164 then
		v172.ImageRectOffset = Vector2.new(p163[1] + (p164 < 0 and (p163[3] or 0) or 0), p163[2])
		v172.ImageRectSize = Vector2.new(p164 * p163[3], p163[4])
		p162.rect = p163
		p162.d = p164
	end
	local v173 = (p163[5] * 0.5 - p163[7]) * p167 * p164
	local v174 = (p163[6] * 0.5 - p163[8]) * p168
	local v175
	if p170 then
		local v176 = v_u_10(p170)
		local v177 = v_u_9(p170)
		v175 = v173 * v176 - v174 * v177
		v174 = v173 * v177 + v174 * v176
	else
		v175 = v173
	end
	local v178 = v_u_8(p165 + v175)
	local v179 = v_u_8(p166 + v174)
	local v180 = v_u_8(p163[5] * p167)
	local v181 = math.max(1, v180)
	local v182 = v_u_8(p163[6] * p168)
	local v183 = math.max(1, v182)
	if p162.x ~= v178 or p162.y ~= v179 then
		v172.Position = UDim2.fromOffset(v178, v179)
		p162.x = v178
		p162.y = v179
	end
	if p162.w ~= v181 or p162.h ~= v183 then
		v172.Size = UDim2.fromOffset(v181, v183)
		p162.w = v181
		p162.h = v183
	end
	if p162.alpha ~= p169 then
		v172.ImageTransparency = v_u_7(1 - p169, 0, 1)
		p162.alpha = p169
	end
	if p162.angle ~= p170 then
		v172.Rotation = p170 and (math.deg(p170) or 0) or 0
		p162.angle = p170
	end
	if v172.ZIndex ~= p171 then
		v172.ZIndex = p171
	end
	if not v172.Visible then
		v172.Visible = true
	end
end
local function v_u_207(p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197) -- name: draw
	-- upvalues: (copy) v_u_11, (copy) v_u_59, (copy) v_u_184
	if p194 and p194 < 0.01 then
		return
	else
		local v198 = p186.atlas
		local v199 = v198.Clips[p187]
		local v200
		if v199 then
			local v201 = v_u_11((p188 - v199.start) * v199.fps + 0.00001)
			if p195 then
				v201 = v201 % v199.count
			end
			v200 = v198[p187][v201 + 1]
		else
			v200 = nil
		end
		if v200 then
			local v202 = p185.ud1Mythic
			local v203 = v200[9] + (p193 < 10 and 8 or 0)
			local v204 = p186.groups[v203]
			local v205 = v204.used + 1
			v204.used = v205
			if not v204[v205] then
				v204[v205] = v_u_59(p185, p186.id, v203)
				v202.growth = (v202.growth or 0) + 1
			end
			local v206 = v204[v205]
			v_u_184(v206, v200, p192, p189, p190, p191, p197 or p191, p194 or 1, p196, p193)
			v202.used = v202.used + 1
			if not v206.o.IsLoaded then
				v202.missing = v202.missing + 1
			end
		end
	end
end
function v_u_1.Event(p208, p209, p210, p211) -- name: Event
	-- upvalues: (copy) v_u_50, (copy) v_u_93, (copy) v_u_108
	local v212 = v_u_50(p208)
	local v213 = p209.a
	local v214 = v212.casts[v213]
	if p209.kind == "ud1_relay" or p209.kind == "ud1_contact" then
		if v214 then
			local v215 = (p209.castAt or v214.at) - v214.at
			if math.abs(v215) < 0.06 then
				if p209.kind == "ud1_relay" then
					v214.target = p209.receivers[1]
				elseif p209.t and (p211 ~= 7 or v214.ult) and (p211 ~= 8 and (p211 ~= 14 and p211 ~= 19 or not v214.ult)) then
					v214.target = p209.t
				end
				if p209.kind == "ud1_contact" then
					v214.beat = p209.beat
				end
			end
		end
		return true
	end
	if p209.kind == "attack" then
		if v214 and p209.time >= v214.at + v214.move.impact then
			local v216 = v212.voices[v213]
			if v216 then
				v216:Stop()
			end
			if v212.ghosts[v213] then
				for _, v217 in v212.ghosts[v213] do
					v217.Visible = false
				end
			end
			v212.casts[v213] = nil
		end
		return true
	end
	if p209.kind ~= "special" and p209.kind ~= "ud1_skill" then
		return false
	end
	if p210.summoned or p210.hp <= 0 then
		return true
	end
	local v218 = p209.castAt or p209.time
	if v214 and v218 <= v214.at then
		return true
	end
	local v219 = v_u_93(p208, p211)
	local v220 = p209.kind == "special"
	local v221 = (p210.awake and 3 or 1) + (v220 and 1 or 0)
	local v222 = v212.voices[v213]
	if v222 then
		v222:Stop()
	end
	if v212.ghosts[v213] then
		for _, v223 in v212.ghosts[v213] do
			v223.Visible = false
		end
	end
	v212.casts[v213] = nil
	v_u_108(p208, p210, p211)
	local v224 = v212.casts
	local v225 = {
		["id"] = p211
	}
	local v226 = p208.packet
	if v226 then
		v226 = p208.packet.wave
	end
	v225.wave = v226
	v225.at = v218
	v225.aw = p210.awake == true
	v225.index = v221
	v225.ult = v220
	local v227
	if p211 == 6 or p211 == 9 then
		v227 = nil
	else
		v227 = p209.t or nil
	end
	v225.target = v227
	v225.move = v219.atlas.Motion[v221]
	v224[v213] = v225
	return true
end
local function v_u_243(p228, p229, p230, p231) -- name: sound
	-- upvalues: (copy) v_u_7
	if p229 then
		local v232 = p228.c
		local v233 = v232.b or {}
		local v234 = v232.p.settings
		if v233.done or (not v234.sfx or v232.audio and v232.audio.muted) then
			if p229.IsPlaying then
				p229:Stop()
			end
			p230.started = false
			return
		elseif p229.IsReady and p231 >= 0 then
			local v235 = (v234.sfxVolume or (v232.audio.volume or 8)) * 0.084
			local v236 = v_u_7(v233.speed or 1, 0.1, 3)
			local v237 = p230.move
			local v238 = v237.start + p231
			local v239 = p229.TimeLength
			local v240 = v237.start + v237.duration
			local v241 = math.min(v239, v240)
			if v241 - 0.002 <= v238 then
				if p229.IsPlaying then
					p229:Stop()
				end
				return
			elseif v233.paused then
				if p229.IsPlaying then
					p229:Stop()
				end
				p230.started = false
				return
			else
				if p229.Volume ~= v235 then
					p229.Volume = v235
				end
				if p229.PlaybackSpeed ~= v236 then
					p229.PlaybackSpeed = v236
				end
				if p230.started then
					if p229.IsPlaying then
						local v242 = p229.TimePosition - v238
						if math.abs(v242) > 0.14 then
							p229.TimePosition = v238
						end
					end
				else
					p229:Stop()
					p229.Looping = false
					p229.PlaybackRegion = NumberRange.new(v237.start, v241)
					p229.TimePosition = v238
					p229:Play()
					p230.started = true
				end
			end
		else
			return
		end
	else
		return
	end
end
local function v_u_257(p244, p245, p246, p247, p248, p249, p250, p251, p252) -- name: body
	-- upvalues: (copy) v_u_118, (copy) v_u_184
	local v253 = p244.ud1Mythic
	local v254 = p245.image
	local v255 = v_u_118(v253, p245, p246)
	local v256 = v255[p247[9]]
	if v256.o.IsLoaded or not (v255.last and v255.last.o.IsLoaded) then
		if v256 ~= v255.last then
			if v255.last then
				v255.last.o.Visible = false
				v255.last.o.Name = "MythicPose"
			end
			v256.o.Name = "UD1Preview"
			v255.last = v256
		end
		if v256.o.ImageColor3 ~= v254.ImageColor3 then
			v256.o.ImageColor3 = v254.ImageColor3
		end
		v_u_184(v256, p247, p248, 85 + p249, 180 + p250, p251, p251, p252 * (1 - v254.ImageTransparency), nil, v254.ZIndex + 1)
		if not v256.o.IsLoaded and p252 > 0 then
			v253.missing = v253.missing + 1
		end
	else
		v253.missing = v253.missing + 1
	end
end
local function v_u_278(p258, p259, p260, p261, p262) -- name: axis
	-- upvalues: (copy) v_u_6
	local v263 = v_u_6[p259.id]
	if p259.target and (p258.unitMap[p259.target] and p258.views[p259.target]) then
		local v264, v265 = p258:Point(p259.target, true)
		p259.tx = v264
		p259.ty = v265
	end
	local v266 = p259.tx or p260 + 327 * p262
	local v267 = p259.ty or p261
	if p259.id == 14 then
		local v268 = v266 - p260
		if math.abs(v268) < 36 then
			local v269 = v267 - p261
			if math.abs(v269) < 46 then
				v266 = p260 + p259.move.range * p262
				v267 = p261
			end
		end
	end
	local v270 = v266 - p260
	local v271 = math.abs(v270) < 1 and p262 and p262 or (v270 < 0 and -1 or 1)
	local v272 = v270 * v270 + (v267 - p261) * (v267 - p261)
	local v273 = math.sqrt(v272)
	local v274 = (v267 - p261) * v271
	local v275 = math.abs(v270)
	local v276 = math.max(1, v275)
	local v277 = math.atan2(v274, v276)
	return v266, v267, v271, v273 / (p259.move.range or v263.Range), v277
end
local function v_u_295(p279, p280, p281, p282, p283, p284) -- name: shift
	-- upvalues: (copy) v_u_7
	local v285
	if p280.id >= 11 then
		local v286 = p280.move.duration
		local v287 = p279.clock - p280.at
		local v288 = v286 - 0.48
		local v289 = v_u_7((v287 - v288) / (v286 - v288), 0, 1)
		v285 = 1 - v289 * v289 * (3 - v289 * 2)
	else
		v285 = 1
	end
	if (p280.id ~= 7 or p280.ult) and not p280.move.melee then
		return p281[2] * p284 * v285, p281[3] * v285
	end
	if p280.target and (p279.unitMap[p280.target] and p279.views[p280.target]) then
		local v290, v291 = p279:Point(p280.target, true)
		p280.tx = v290
		p280.ty = v291
	end
	local v292 = p280.tx or p282 + 327 * p284
	local v293 = p280.ty or p283
	local v294 = v285 * p281[2] / (p280.move.range or 336)
	return (v292 - p282) * v294, v285 * p281[3] + (v293 - p283) * v294
end
function v_u_1.Actor(p296, p297, p298, p299, p300, p301, p302) -- name: Actor
	-- upvalues: (copy) v_u_93, (copy) v_u_11, (copy) v_u_7, (copy) v_u_295, (copy) v_u_9, (copy) v_u_99, (copy) v_u_207, (copy) v_u_257
	local v303 = v_u_93(p296, p302)
	local v304 = p296.ud1Mythic
	local v305 = v303.atlas
	local v306 = p298.awake == true
	local v307 = p298.side == 2 and -1 or 1
	local v308 = v304.casts[p298.id]
	local v309 = v308 and (p300 - v308.at or 0) or 0
	if v308 and (p296.packet and v308.wave ~= p296.packet.wave or (v308.aw ~= v306 or (v308.id ~= p302 or (p298.hp <= 0 or v308.move.duration <= v309)))) then
		local v310 = p298.id
		local v311 = v304.voices[v310]
		if v311 then
			v311:Stop()
		end
		if v304.ghosts[v310] then
			for _, v312 in v304.ghosts[v310] do
				v312.Visible = false
			end
		end
		v304.casts[v310] = nil
		v308 = nil
	end
	local v313
	if p298.hp > 0 then
		v313 = not p298.summoned
	else
		v313 = false
	end
	local v314
	if v308 and v309 >= 0 then
		v314 = v308.move.motion[v_u_7(v_u_11(v309 * 60 + 0.5) + 1, 1, #v308.move.motion)] or nil
	else
		v314 = nil
	end
	local v315, v316 = p296:Point(p298.id, true)
	local v317 = 0
	local v318 = 0
	if v314 then
		v317, v318 = v_u_295(p296, v308, v314, v315, v316, v307)
	elseif v313 then
		v318 = v306 and v_u_9(p300 * 3) * 2 + -3 or v_u_9(p300 * 3) + -1
	end
	if p302 >= 11 and p297.shadow then
		local v319 = v315 + v317
		local v320 = v316 + 2
		if v314 and v308.move.melee then
			if v308.target and (p296.unitMap[v308.target] and p296.views[v308.target]) then
				local v321, v322 = p296:Point(v308.target, true)
				v308.tx = v321
				v308.ty = v322
			end
			if not v308.tx then
				local _ = v315 + 327 * v307
			end
			local v323 = ((v308.ty or v316) - v316) * v314[2] / v308.move.range
			local v324 = v308.move.duration - 0.48
			local v325 = v308.move.duration
			local v326 = v_u_7((v309 - v324) / (v325 - v324), 0, 1)
			v320 = v320 + v323 * (1 - v326 * v326 * (3 - v326 * 2))
		end
		p297.ud1OffsetX = v317
		if v319 ~= p297.shadowX or v320 ~= p297.shadowY then
			p297.shadow.Position = UDim2.fromOffset(v319, v320)
			p297.shadowX = v319
			p297.shadowY = v320
		end
		local v327 = (v314 and (p302 == 12 and v309 > 0.92) or v314 and v314[4] < 25) and 1 or 0.45
		if p297.shadow.BackgroundTransparency ~= v327 then
			p297.shadow.BackgroundTransparency = v327
		end
	end
	if p301 then
		if v313 then
			v313 = v_u_99(v303)
		end
	else
		v313 = p301
	end
	local v328 = v314 and v305.Poses[v314[1]]
	if not v328 then
		local v329 = v306 and 8 or 0
		if p298.pose == "attack" and p299 < 0.66 then
			v328 = v305.Poses[v329 + (p299 < 0.13 and 5 or (p299 < 0.29 and 2 or (p299 < 0.48 and 3 or 6)))]
		elseif v306 then
			v328 = v305.Poses[9]
		else
			v328 = v305.Showcase[1]
		end
	end
	if v314 and (p302 >= 11 and v308.move.duration - 0.095 <= v309) then
		v328 = v305.Poses[v306 and 9 or 1]
	end
	local v330 = v313 and v314 and (v314[4] * 0.01 or 1) or 1
	if v306 and v313 then
		local v331 = v330 * (1 - p297.image.ImageTransparency) * (v314 and 0.83 or 0.98)
		v_u_207(p296, v303, "Aura", p300, v315 + v317, v316 + v318, 1, v307, 5, v331, true)
		v_u_207(p296, v303, "Halo", p300, v315 + v317, v316 + v318, 1, v307, 21, v331, true)
	end
	v_u_257(p296, p297, p302, v328, v307, v317, v318, 1, v330)
	p297.bodyHeight = (v306 and v313 and 174 or 134) - v318
	return true
end
local function v_u_351(p332, p333, p334, p335, p336, p337, p338, p339) -- name: ghosts
	-- upvalues: (copy) v_u_7
	local v340 = p333.ghosts[p334]
	local v341
	if p339 then
		local v342 = v_u_7((p336 - 1.7) / 0.22999999999999998, 0, 1)
		local v343 = v342 * v342 * (3 - v342 * 2)
		local v344 = v_u_7((p336 - 2.46) / 0.31999999999999984, 0, 1)
		v341 = v343 * (1 - v344 * v344 * (3 - v344 * 2)) or 0
	else
		v341 = 0
	end
	local v345 = p335.target
	if v345 then
		v345 = p332.views[p335.target]
	end
	if v345 then
		v345 = v345.image
	end
	if v345 then
		v345 = v345:FindFirstChild("UD1Preview") or v345
	end
	if v341 < 0.01 or (not v345 or v345.Image == "") then
		if v340 then
			for _, v346 in v340 do
				v346.Visible = false
			end
		end
	else
		if not v340 then
			v340 = {}
			p333.ghosts[p334] = v340
		end
		for v347 = 1, 4 do
			local v348 = v340[v347]
			if not v348 then
				local v349 = p332.ground
				v348 = Instance.new("ImageLabel")
				v348.BackgroundTransparency = 1
				v348.Name = "Hallucination"
				v348.BorderSizePixel = 0
				v348.ResampleMode = Enum.ResamplerMode.Pixelated
				v348.Active = false
				v348.Interactable = false
				v348.AnchorPoint = Vector2.new(0.5, 0.5)
				v348.ZIndex = 7
				v348.Parent = v349
				v340[v347] = v348
			end
			local v350 = v347 % 2 == 1 and -1 or 1
			v348.Image = v345.Image
			v348.ImageRectOffset = v345.ImageRectOffset
			v348.ImageRectSize = v345.ImageRectSize
			v348.Size = v345.Size
			v348.ImageTransparency = 1 - 0.43 * v341
			v348.ImageColor3 = Color3.fromRGB(255, 105, 155)
			v348.Position = UDim2.fromOffset(p337 + v350 * (v347 < 3 and 52 or 91) * v341, p338 - v345.Size.Y.Offset * 0.5 - (v347 < 3 and 5 or 25) * v341)
			v348.Visible = p335.aw or v347 < 3
		end
	end
end
local function v_u_384(p352, p353, p354, p355, p356, p357, p358, p359) -- name: effects
	-- upvalues: (copy) v_u_278, (copy) v_u_11, (copy) v_u_7, (copy) v_u_295, (copy) v_u_351, (copy) v_u_207
	local v360, v361, v362, v363, v364 = v_u_278(p352, p355, p357, p358, p359)
	local v365, v366 = v_u_295(p352, p355, p355.move.motion[v_u_7(v_u_11(p356 * 60 + 0.5) + 1, 1, #p355.move.motion)], p357, p358, p359)
	local v367 = p355.target
	if v367 then
		v367 = p352.unitMap[p355.target]
	end
	if v367 then
		v367 = v367.hp > 0
	end
	if p355.id == 10 and not p355.ult then
		v_u_351(p352, p352.ud1Mythic, p354, p355, p356, v360, v361, v367)
	end
	for _, v368 in p355.move.layers do
		local v369 = v368 .. p355.index
		if v368 == "Cast" or p355.id == 11 and v368 == "Link" then
			v_u_207(p352, p353, v369, p356, p357, p358, 1, p359, 24)
		elseif v368 == "Eye" then
			local v370 = v_u_207
			local v371 = p357 + v365
			local v372 = p358 + v366
			local v373 = 1
			local v374 = 24
			local v375
			if p355.id == 12 then
				local v376 = p355.move.duration - 0.26
				local v377 = p355.move.duration - 0.06
				local v378 = v_u_7((p356 - v376) / (v377 - v376), 0, 1)
				v375 = 1 - v378 * v378 * (3 - v378 * 2) or 1
			else
				v375 = 1
			end
			v370(p352, p353, v369, p356, v371, v372, v373, p359, v374, v375)
		elseif v368 == "Link" or v368 == "Ward" then
			if not v367 and p355.id ~= 14 or v363 <= 0.045 then
				continue
			end
			local v379
			if v368 == "Ward" then
				local v380 = v_u_7((p356 - 0.2) / 0.22999999999999998, 0, 1)
				local v381 = v380 * v380 * (3 - v380 * 2)
				local v382 = v_u_7((p356 - 2.92) / 0.3500000000000001, 0, 1)
				v379 = v381 * (1 - v382 * v382 * (3 - v382 * 2)) or 1
			else
				v379 = 1
			end
			v_u_207(p352, p353, v369, p356, p357, p358, v363, v362, v368 == "Ward" and 5 or 23, v379, false, v364, 1)
		else
			if not v367 and p355.id ~= 14 then
				continue
			end
			local v383 = v368 == "Back"
			v_u_207(p352, p353, v369, p356, v360, v361, 1, p359, v383 and 7 or 25, v383 and 0.965 or 1)
		end
	end
end
function v_u_1.Draw(p385, p386) -- name: Draw
	-- upvalues: (copy) v_u_2, (copy) v_u_243, (copy) v_u_99, (copy) v_u_384, (copy) v_u_135
	local v387 = p385.ud1Mythic
	if v387 then
		for v388, v389 in v387.casts do
			local v390 = p385.unitMap[v388]
			local v391 = p385.clock - v389.at
			if v390 and (not p385.packet or p385.packet.wave == v389.wave) and (v390.hp > 0 and (not v390.summoned and v_u_2[v390.key] == v389.id)) and (v389.aw == (v390.awake == true) and v389.move.duration > v391) then
				if v391 < 0 then
					continue
				end
				local v392 = v387.batches[v389.id]
				v_u_243(p385, v387.voices[v388], v389, v391)
				if p386 and (v392 and v_u_99(v392)) then
					local v393, v394 = p385:Point(v388, true)
					v_u_384(p385, v392, v388, v389, v391, v393, v394, v390.side == 2 and -1 or 1)
				else
					if not v387.ghosts[v388] then
						continue
					end
					for _, v395 in v387.ghosts[v388] do
						v395.Visible = false
					end
				end
			else
				local v396 = v387.voices[v388]
				if v396 then
					v396:Stop()
				end
				if v387.ghosts[v388] then
					for _, v397 in v387.ghosts[v388] do
						v397.Visible = false
					end
				end
				v387.casts[v388] = nil
			end
		end
		v387.active = v387.used
		v387.used = 0
		for _, v398 in v387.batches do
			for _, v399 in v398.groups do
				v_u_135(v399)
			end
		end
	end
end
return table.freeze(v_u_1)
-- Path : ReplicatedStorage.ManhwaPixel.OniField
local v_u_1 = require(script.Parent.OniAssets)
local v_u_2 = require(script.Parent.OniPoses)
local v_u_3 = require(script.Parent.OniAllies)
local v_u_4 = {}
local v_u_5 = {
	["redriver"] = {
		23.7,
		0.48,
		["waveborn"] = { 0, 0.48, "hit" }
	},
	["redlight"] = {
		30.9,
		0.48,
		["urek"] = { 0, 0.48, "hit" }
	},
	["P07"] = {
		38.1,
		0.79,
		["ud1_greed"] = { 0, 0.48, "bite" }
	},
	["P08"] = {
		45.3,
		0.79,
		["ud1_frost"] = { 0, 0.48, "slow" }
	},
	["P10"] = {
		52.5,
		0.48,
		["ud1_solar"] = { 0, 0.79, "hit" }
	},
	["P11"] = {
		59.7,
		0.48,
		["ud1_oscar"] = { 0, 0.79, "regen" }
	},
	["P12"] = {
		66.9,
		0.79,
		["ud1_jihye"] = { 0, 0.48, "hit" }
	},
	["T01"] = {
		74.1,
		1.1,
		["sage"] = { 0, 0.79, "hit" },
		["ud1_tide"] = { 32, 0.48, "guard" }
	},
	["T08"] = {
		81.3,
		1.1,
		["ud1_greed"] = { 0, 0.48, "bite" },
		["ud1_zhuo"] = { 32, 0.79, "crack" }
	},
	["T09"] = {
		88.5,
		1.1,
		["ud1_solar"] = { 0, 0.79, "pierce" },
		["jooheon"] = { 32, 0.48, "mark" }
	},
	["T10"] = {
		95.7,
		1.1,
		["ud1_jihye"] = { 0, 0.79, "hit" },
		["ud1_gilyoung"] = { 32, 0.48, "mark" }
	},
	["T11"] = {
		102.9,
		0.79,
		["ud1_gina"] = { 0, 0.48, "slow" },
		["ud1_yerim"] = { 32, 1.1, "ward" }
	}
}
function v_u_4.owns(p6) -- name: owns
	if p6 then
		if p6.key == "enryu" then
			p6 = p6.look == "enryu"
		else
			p6 = false
		end
	end
	return p6
end
local function v_u_17(p7, p8, p9, p10, p11, p12, p13) -- name: tile
	if p7.Image ~= p8 then
		p7.Image = p8
	end
	p7.ImageRectSize = Vector2.new(p11 * p13, p12)
	local v14 = Vector2.new
	local v15 = (p9 % p10 + (p13 < 0 and 1 or 0)) * p11
	local v16 = p9 / p10
	p7.ImageRectOffset = v14(v15, math.floor(v16) * p12)
end
local function v_u_24(p18) -- name: soundPool
	-- upvalues: (copy) v_u_1
	if p18.spearfall then
		return p18.spearfall
	end
	if p18.root and p18.master then
		local v19 = {}
		for v20 = 1, 4 do
			local v21 = Instance.new("AudioPlayer")
			v21.Name = "Spearfall" .. v20
			v21.Asset = v_u_1.Audio
			v21.Volume = 0
			v21.Parent = p18.root
			local v22 = Instance.new("Wire")
			v22.SourceInstance = v21
			v22.TargetInstance = p18.master
			v22.Parent = v21
			v21:SetAttribute("CombatCue", true)
			local v23 = p18.voices
			table.insert(v23, v21)
			v19[v20] = v21
		end
		p18.spearfall = v19
		return v19
	end
end
local function v_u_39(p25, p26, p27, p28, p29) -- name: play
	-- upvalues: (copy) v_u_24
	local v30 = p25.c.audio
	local v31 = p25.c.p.settings
	if not v30 or (v30.paused or (v30.muted or (v31.sfx == false or (v31.sfxVolume or 8) <= 0))) then
		return
	end
	local v32 = p25.c.b and (p25.c.b.speed or 1) or 1
	local v33 = math.clamp(v32, 1, 3)
	local v34 = p25.clock - p26
	local v35 = math.max(0, v34)
	if p28 - 0.025 <= v35 then
		return
	end
	local v36 = nil
	for _, v37 in ipairs(v_u_24(v30) or {}) do
		if not v37.IsReady then
			continue
		end
		if not v37.IsPlaying then
			v36 = v37
			break
		end
		if v36 and (v37:GetAttribute("StartedAt") or 0) >= (v36:GetAttribute("StartedAt") or 0) then
			continue
		end
		v36 = v37
	end
	if v36 then
		v36:Stop()
		v36.PlaybackRegion = NumberRange.new(p27, p27 + p28)
		v36.TimePosition = p27 + v35
		local v38 = p29 / math.sqrt(v33)
		v36.Volume = v38 * (v31.sfxVolume or 8) / 10
		v36.PlaybackSpeed = v33
		v36:SetAttribute("Gain", v38)
		v36:SetAttribute("StartedAt", os.clock())
		v36:SetAttribute("CueRate", v33)
		v36:Play()
	else
		v30:Play("special")
	end
end
local function v_u_52(p40, p41) -- name: warm
	-- upvalues: (copy) v_u_24, (copy) v_u_1, (copy) v_u_5
	local v42 = p40.c.p.settings
	if v42.sfx ~= false and (v42.sfxVolume or 8) > 0 then
		v_u_24(p40.c.audio)
	end
	local v43 = p41.teamUp or ""
	local v_u_44 = { v_u_1.Body, v_u_1.Poses }
	if v42.fx then
		for _, v45 in ipairs(v_u_1.Aura) do
			table.insert(v_u_44, v45)
		end
		local v46 = p41.awake and "1" or "0"
		local v47 = v_u_1["Skill" .. v46]
		table.insert(v_u_44, v47)
		local v48 = v_u_1["Ult" .. v46]
		table.insert(v_u_44, v48)
		if v_u_5[v43] then
			local v49 = v_u_1["Link_" .. v43]
			table.insert(v_u_44, v49)
			local v50 = v_u_1["Aid_" .. v43]
			table.insert(v_u_44, v50)
		end
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_44
		local function v51()
			-- upvalues: (ref) v_u_44
			game:GetService("ContentProvider"):PreloadAsync(v_u_44)
		end
		pcall(v51)
	end)
end
function v_u_4.attach(p53, p54, p55) -- name: attach
	-- upvalues: (copy) v_u_52, (copy) v_u_1
	local v56
	if p55 then
		if p55.key == "enryu" then
			v56 = p55.look == "enryu"
		else
			v56 = false
		end
	else
		v56 = p55
	end
	if v56 then
		v_u_52(p53, p55)
		p54.look = p55.look
		p54.bodyHeight = 128
		p54.image.ResampleMode = Enum.ResamplerMode.Pixelated
		p54.image.ZIndex = 3
		p54.image.Image = v_u_1.Body
		p54.image.ImageRectOffset = Vector2.zero
		p54.image.ImageRectSize = Vector2.zero
		p54.image.AnchorPoint = Vector2.new(0.5, 0.97)
		p54.image.Position = UDim2.fromOffset(85, 180)
		p54.image.Size = UDim2.fromOffset(150, 150)
		p54.oni = {
			["aura"] = {},
			["clockStart"] = p53.clock or 0
		}
		p53.spearfall = p53.spearfall or {}
		p53.spearfall[p55.id] = p54
	end
end
function v_u_4.detach(p57, p58) -- name: detach
	if p58 and p58.oni then
		local v59 = p58.oni
		p58.look = nil
		for _, v60 in pairs(v59.layers or {}) do
			v60:Destroy()
		end
		if p57.spearfall then
			p57.spearfall[p58.data.id] = nil
		end
		p58.oni = nil
	end
end
function v_u_4.clear(p61) -- name: clear
	-- upvalues: (copy) v_u_4
	if p61.spearfall then
		for _, v62 in pairs(p61.spearfall) do
			v_u_4.detach(p61, v62)
		end
		p61.spearfall = nil
		for _, v63 in ipairs(p61.c.audio.spearfall or {}) do
			v63:Stop()
		end
	end
end
local function v_u_75(p64, p65, p66, p67, p68, p69, p70, p71, p72) -- name: cast
	local v73 = p64.oni
	v73.layers = v73.layers or {}
	local v74 = v73.layers[p65]
	if p65 == "solo" and v73.layers.lift then
		v73.layers.lift.Visible = false
	end
	if v74 then
		v74.Visible = false
	end
	v73[p65] = {
		["key"] = p66,
		["at"] = p67,
		["actor"] = p68,
		["id"] = p69,
		["offset"] = p70,
		["span"] = p71,
		["fps"] = p72
	}
	return v73[p65]
end
local function v_u_83(p76, p77, p78, p79, p80) -- name: solo
	-- upvalues: (copy) v_u_75, (copy) v_u_39
	local v81 = p80 or (p78.attackCount or 0) % 3 == 0
	v_u_75(p77, "solo", (p80 and "Ult" or "Skill") .. (p78.awake and "1" or "0"), p79.time, p78.id, p79.t, 0, p80 and 45 or 28, 20).small = not v81
	local v82
	if p80 then
		v82 = p78.awake and 11.8 or 3.5
	else
		v82 = p78.awake and 8.13 or 0.81
	end
	v_u_39(p76, p79.time, v82, p80 and 2.25 or (v81 and 1.32 or 0.74), p80 and 0.57 or (v81 and 0.43 or 0.25))
	if p80 then
		p76:AbilityName(p78, p79.name or "SPECIAL")
		if p76.c.p.settings.fx then
			p76:FocusStage(p79.time, p78.awake and 1.22 or 0.94)
		end
	end
end
local function v_u_90(p84, p85, p86) -- name: owner
	if p85 then
		for _, v87 in pairs(p84.spearfall) do
			local v88 = v87.data
			if v88.side ~= p85.side or v88.teamUp ~= p86 then
				continue
			end
			local v89
			if v88 then
				if v88.key == "enryu" then
					v89 = v88.look == "enryu"
				else
					v89 = false
				end
			else
				v89 = v88
			end
			if not v89 or (v87.retire or v88.hp <= 0) then
				continue
			end
			return v87
		end
	end
end
local function v_u_100(_, p91, p92, p93, p94, p95, p96) -- name: partner
	-- upvalues: (copy) v_u_75
	local v97 = p93:sub(1, 1) == "T"
	local v98 = v97 and 16 or 22
	local v99 = v_u_75(p91, p96[1] == 0 and "first" or "second", "Aid_" .. p93, p95 - 0.4, p92.id, p94, p96[1] + (p92.awake and v98 and v98 or 0), v98, v97 and 15 or 20)
	v99.guard = p96[3] == "guard"
	v99.ally = true
end
local function v_u_110(p101, p102, p103) -- name: pair
	-- upvalues: (copy) v_u_5, (copy) v_u_75, (copy) v_u_39, (copy) v_u_100
	local v104 = p102.oni
	local v105 = p102.data
	local v106 = p103.link
	local v107 = v_u_5[v106]
	v104.linkId = v106
	v104.linkAt = p103.time
	v_u_75(p102, "link", "Link_" .. v106, p103.time + v107[2] - 0.48, v105.id, p103.t, v105.awake and 22 or 0, 22, 16.666666666666668).link = true
	v_u_39(p101, p103.time, v107[1] + (v105.awake and 3.6 or 0), 2.46, 0.48)
	if p103.kind == "art_pair" then
		local v108 = p101.unitMap[p103.a == v105.id and p103.partner or p103.a]
		if v108 and v107[v108.key] then
			v_u_100(p101, p102, v108, v106, p103.t, p103.time + 0.48, v107[v108.key])
			local v109 = p101.views[v108.id]
			if v109 then
				v109.spearAssist = {
					["at"] = p103.time,
					["to"] = p103.t,
					["untilAt"] = p103.time + 0.83,
					["advance"] = v108.key == "urek"
				}
			end
		end
	end
end
function v_u_4.event(p111, p112, p113, p114) -- name: event
	-- upvalues: (copy) v_u_83, (copy) v_u_5, (copy) v_u_90, (copy) v_u_110, (copy) v_u_100
	if not p111.spearfall then
		return false
	end
	local v115 = p112.kind
	if v115 == "attack" or v115 == "special" then
		local v116
		if p113 then
			if p113.key == "enryu" then
				v116 = p113.look == "enryu"
			else
				v116 = false
			end
		else
			v116 = p113
		end
		if v116 and p114 then
			local v117 = p111.spearfall[p113.id]
			if v117 and v117.oni then
				v_u_83(p111, v117, p113, p112, v115 == "special")
				return true
			end
		end
	end
	if not v_u_5[p112.link] then
		return false
	end
	local v118 = v_u_90(p111, p113, p112.link)
	if not v118 then
		return false
	end
	if v115 == "art_pair" or v115 == "team_start" then
		v_u_110(p111, v118, p112)
		return v115 == "art_pair"
	end
	if v115 == "art_finish" then
		p111:AbilityName(v118.data, require(script.Parent.HighArts).ComboName(p112.link))
		return true
	end
	if v115 ~= "team_wind" and v115 ~= "team_contact" then
		return false
	end
	local v119 = v115 == "team_wind"
	local v120 = v_u_5[p112.link][p113.key]
	local v121 = p112.time + (v119 and (p112.span or 0.24) or 0)
	local v122
	if p113 then
		if p113.key == "enryu" then
			v122 = p113.look == "enryu"
		else
			v122 = false
		end
	else
		v122 = p113
	end
	local v123
	if v122 then
		v123 = v118.oni.link
		if v123 then
			v123.id = p112.t
			v123.at = v121 - 0.48
		end
	else
		if not v120 then
			return false
		end
		if v119 then
			v_u_100(p111, v118, p113, p112.link, p112.t, v121, v120)
		end
		v123 = v118.oni[v120[1] == 0 and "first" or "second"]
		if v123 then
			v123.id = p112.t
			v123.at = v121 - 0.4
		end
	end
	if not v123 then
		return false
	end
	if not v119 and (p112.targets and #p112.targets > 1) then
		v123.targets = p112.targets
	end
	if v119 then
		if p113 then
			if p113.key == "enryu" then
				p113 = p113.look == "enryu"
			else
				p113 = false
			end
		end
		if not p113 then
			require(script.Parent.UD1ComboPixels).Event(p111, p112, true)
		end
	end
	return true
end
function v_u_4.hit(p124, p125, p126) -- name: hit
	local v127
	if p126 then
		if p126.key == "enryu" then
			v127 = p126.look == "enryu"
		else
			v127 = false
		end
	else
		v127 = p126
	end
	if not v127 or p125.sourceKind == "gear" then
		return false
	end
	local v128 = p124.spearfall
	if v128 then
		v128 = p124.spearfall[p126.id]
	end
	local v129 = v128 and v128.oni
	if v129 then
		v129 = v128.oni.solo
	end
	if v129 and (p125.sourceKind == "ultimate" and p125.time - v129.at > 0.8) then
		v129.id = p125.t
	end
	if v129 and not (p125.special or p125.sourceKind) then
		v129.id = p125.t
	end
	if p124.c.p.settings.fx and (p125.sourceKind == "art" or (p125.sourceKind == "combo" or p125.sourceKind == "ultimate")) then
		local v130 = p125.t
		if v129 then
			v129 = v129.id
		end
		if v130 ~= v129 then
			local v131, v132 = p124:Point(p125.t)
			p124:Burst(v131, v132, Color3.fromRGB(255, 188, 61), 5, 70)
		end
	end
	return true
end
function v_u_4.assist(p133, p134, p135, p136, p137, p138) -- name: assist
	local v139 = p134.spearAssist
	if not v139 or p135.hp <= 0 then
		return p135, p136, p137, p138
	end
	if p133.clock > v139.untilAt then
		p134.spearAssist = nil
		return p135, p136, p137, p138
	end
	local v140 = p133.clock - v139.at
	if v140 < 0 or not p133.c.p.settings.fx then
		return p135, p136, p137, p138
	end
	local v141 = table.clone(p135)
	v141.pose = "attack"
	v141.target = v139.to
	v141.poseAt = v139.at
	local v142 = v140 / 0.45
	local v143 = (0.83 - v140) / 0.27
	local v144 = math.min(1, v142, v143)
	if v139.advance then
		p136 = p136 + (p133:Point(v139.to) - p136) * 0.4 * v144 * v144
	end
	local v145 = v140 * 0.72
	return v141, p136, p137, math.min(0.66, v145)
end
local function v_u_171(p146, p147, p148, p149) -- name: body
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_17
	local v150 = p147.data
	local v151 = p147.oni
	local v152 = v150.side == 1 and 1 or -1
	if p149 then
		p149 = v_u_2[p148.key][p149 + 1]
	end
	local v153 = p149 and (p149[1] or 0) or 0
	local v154 = p149 and (p149[2] or 0) or 0
	local v155 = p149 and p149[3] or 0
	local v156 = p147.image
	local v157 = 3.4 * p146.clock + v150.slot
	local v158 = math.sin(v157) * 2
	if v153 == 0 then
		local v159 = v_u_1.Body
		if v156.Image ~= v159 then
			v156.Image = v159
		end
		v156.ImageRectSize = Vector2.new(1024 * v152, 1024)
		v156.ImageRectOffset = Vector2.new((0 + (v152 < 0 and 1 or 0)) * 1024, 0)
		v156.AnchorPoint = Vector2.new(0.5, 0.972)
		v156.Size = UDim2.fromOffset(153.12, v158 + 153.12)
	else
		v_u_17(v156, v_u_1.Poses, v153 - 1, 3, 341, 341, v152)
		v156.AnchorPoint = Vector2.new(0.5, ({
			480,
			489,
			457,
			475,
			470,
			469
		})[v153] / 512)
		v156.Size = UDim2.fromOffset(161.04000000000002, 161.04000000000002)
	end
	v156.Position = UDim2.fromOffset(85 + v152 * v154 * 1.32, 180 + v155 * 1.32)
	local v160 = -v155 * 1.32
	p147.bodyHeight = math.max(0, v160) + 128
	p147.oniPose = v153
	local v161 = p146.c.p.settings.fx and not p147.retire
	if v161 then
		v161 = v150.hp > 0
	end
	if v161 then
		local v162 = p146.clock - v151.clockStart
		local v163 = math.max(0, v162) * 20
		local v164 = math.floor(v163) % 160
		local v165 = v164 / 40
		local v166 = math.floor(v165) + 1
		local v167 = v151.aura[v166]
		if not v167 then
			local v168 = p147.frame
			local v169 = "SpearfallAura" .. v166
			v167 = Instance.new("ImageLabel")
			v167.Name = v169
			v167.BackgroundTransparency = 1
			v167.AnchorPoint = Vector2.new(0.5, 0.5)
			v167.ZIndex = 1
			v167.ResampleMode = Enum.ResamplerMode.Pixelated
			v167.Visible = false
			v167.Parent = v168
			v167.AnchorPoint = Vector2.new(0.5, 0.8)
			v167.Size = UDim2.fromOffset(350.3808, 197.0892)
			v167.Visible = true
			v167.ImageTransparency = 0.999
			v151.aura[v166] = v167
		end
		v167.Visible = true
		v_u_17(v167, v_u_1.Aura[v166], v164 % 40, 5, 200, 112, v152)
		if v167.IsLoaded or not v151.page then
			if v151.page and v151.page ~= v167 then
				v151.page.ImageTransparency = 0.999
			end
			v151.page = v167
		end
		v151.page.Visible = true
		v151.page.ImageTransparency = 0
		v151.page.Position = UDim2.fromOffset(85 + v152 * v154 * 1.32, 180 + 0.69 * v155 * 1.32)
		p147.oniAura = v164
	else
		for _, v170 in pairs(v151.aura) do
			v170.Visible = false
		end
		p147.oniAura = nil
	end
end
local function v_u_265(p172, p173, p174, p175) -- name: draw
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_17, (copy) v_u_1
	local v176 = p173.oni
	local v177 = v176[p174]
	if v177 then
		local v178 = v176.layers[p174]
		local v179 = p172.clock
		local v180, v181
		if v177 then
			v180 = v179 - v177.at
			if v180 < 0 or v177.span / v177.fps <= v180 then
				v180 = nil
				v181 = nil
			else
				local v182 = v177.span - 1
				local v183 = v180 * v177.fps + 0.0001
				local v184 = math.floor(v183)
				v181 = math.min(v182, v184) + v177.offset
			end
		else
			v180 = nil
			v181 = nil
		end
		local v185 = p172.views[v177.actor]
		if p174 == "solo" and v176.layers.lift then
			v176.layers.lift.Visible = false
		end
		if p174 == "link" and v176.layers.arc then
			v176.layers.arc.Visible = false
		end
		if v181 and (p175 and (v185 and (not v185.retire and v185.data.hp > 0))) then
			if not v178 then
				local v186 = p172.effects
				local v187 = "Spearfall_" .. p174
				local v188 = v177.ally and 87 or (v177.link and 96 or 90)
				v178 = Instance.new("ImageLabel")
				v178.Name = v187
				v178.BackgroundTransparency = 1
				v178.AnchorPoint = Vector2.new(0.5, 0.5)
				v178.ZIndex = v188
				v178.ResampleMode = Enum.ResamplerMode.Pixelated
				v178.Visible = false
				v178.Parent = v186
				v176.layers[p174] = v178
			end
			local v189 = v185.data.side == 1 and 1 or -1
			local v190 = v177.link
			local v191 = 117
			local v192 = 209
			local v193 = 354
			local v194 = 153
			local v195 = 5
			local v196 = 200
			local v197 = 112
			if v190 then
				v191 = 84
				v194 = 149
				v192 = 209
				v193 = 342
			elseif v177.ally then
				v191 = 193
				v192 = 211
				v193 = 342
				v194 = 149
				if v177.span == 16 then
					v197 = 90
					v195 = 6
					v196 = 160
				end
			elseif v177.span == 28 then
				v197 = 144
				v195 = 4
				v196 = 256
			end
			local v198, v199 = p172:Point(v177.actor, true)
			local v200, v201 = p172:Point(v177.id)
			local v202 = (v177.ally and v_u_3 or v_u_2)[v177.key][v181 + 1]
			local v203 = v177.small and 1.2 or (v177.ally and 1.42 or 1.65)
			if v177.ally then
				if v177.guard or v177.actor == v177.id then
					v200 = v198 + v189 * (v193 - v191) * v203
					v201 = v199 + (v194 - v192) * v203
				elseif v202 and v185.data.key == "urek" then
					v191 = v191 + v202[2]
					v192 = v192 + v202[3]
				end
			elseif v202 and v177.span ~= 45 then
				v198 = v198 + v189 * v202[4] * 1.32
				v199 = v199 + v202[5] * 1.32
				v191 = v191 + v202[4]
				v192 = v192 + v202[5]
			end
			local v204 = v200 ~= v198 and (v198 < v200 and 1 or -1) or v189
			local v205 = v200 - v198
			local v206 = math.abs(v205)
			local v207 = v201 - v199
			local v208 = v193 - v191
			local v209 = (v194 - v192) * v203
			local v210 = v206 * v206 + v207 * v207 - v209 * v209
			local v211 = math.max(1, v210)
			local v212 = math.sqrt(v211) / math.max(20, v208)
			local v213 = v190 and 5 or (v177.ally and 3.1 or 3.45)
			local v214 = math.clamp(v212, 0.62, v213)
			local v215 = math.atan2(v207, v206)
			local v216 = v208 * v214
			local v217 = v204 * (v215 - math.atan2(v209, v216))
			local v218 = (v177.guard or v177.actor == v177.id) and 0 or v217
			local v219 = (v180 - (v190 and 0.73 or (v177.ally and 0.26 or 0.21))) / 0.18
			local v220 = math.clamp(v219, 0, 1)
			if v190 then
				v190 = (v193 - v191) * v203 < v206
			end
			local v221 = (v190 or (v177.span == 45 or (v177.guard or v177.actor == v177.id))) and 1 or v220
			local v222 = v221 * v221 * (3 - v221 * 2)
			local v223 = v218 * (1 - v222)
			local v224 = v214 + (v203 - v214) * v222
			local v225 = v204 * (240 - v193) * v224
			local v226 = (135 - v194) * v203
			local v227 = math.cos(v223)
			local v228 = math.sin(v223)
			v_u_17(v178, v_u_1[v177.key], v181, v195, v196, v197, v204)
			v178.Position = UDim2.fromOffset(v200 + v225 * v227 - v226 * v228, v201 + v225 * v228 + v226 * v227)
			v178.Size = UDim2.fromOffset(v224 * 480, v203 * 270)
			v178.Rotation = math.deg(v223)
			local v229 = (v180 - v177.span / v177.fps + 0.14) / 0.14
			local v230 = math.clamp(v229, 0, 1)
			if v190 and v181 % 22 <= 12 then
				local v231 = v176.layers.arc
				if not v231 then
					local v232 = p172.effects
					v231 = Instance.new("ImageLabel")
					v231.Name = "SpearfallArc"
					v231.BackgroundTransparency = 1
					v231.AnchorPoint = Vector2.new(0.5, 0.5)
					v231.ZIndex = 96
					v231.ResampleMode = Enum.ResamplerMode.Pixelated
					v231.Visible = false
					v231.Parent = v232
					v176.layers.arc = v231
				end
				local v233 = 41280 / v196
				local v234 = (v233 - v191) / (v193 - v191)
				local v235 = v192 + ((v177.offset > 0 and 69 or 77) - v192) * v234
				local v236 = v234 * 3.141592653589793
				local v237 = v235 - math.sin(v236) * 48
				local v238 = v200 + v204 * (v233 - v193) * v203
				local v239 = v201 + (v237 - v194) * v203
				local v240 = v238 - v198
				local v241 = math.abs(v240)
				local v242 = v239 - v199
				local v243 = (v237 - v192) * v203
				local v244 = v241 * v241 + v242 * v242 - v243 * v243
				local v245 = math.max(1, v244)
				local v246 = math.sqrt(v245)
				local v247 = v233 - v191
				local v248 = v246 / math.max(1, v247)
				local v249 = math.atan2(v242, v241)
				local v250 = (v233 - v191) * v248
				local v251 = v204 * (v249 - math.atan2(v243, v250))
				local v252 = math.cos(v251)
				local v253 = math.sin(v251)
				local v254 = -v204 * v233 * 0.5 * v248
				local v255 = (135 - v237) * v203
				local v256 = v181 % v195 * v196
				local v257 = v181 / v195
				local v258 = math.floor(v257) * v197
				v231.Image = v_u_1[v177.key]
				v231.ImageRectOffset = Vector2.new(v256 + (v204 < 0 and 86 or 0), v258)
				v231.ImageRectSize = Vector2.new(v204 * 86, v197)
				v231.Size = UDim2.fromOffset(v233 * v248 + 1, 270 * v203)
				v231.Position = UDim2.fromOffset(v238 + v254 * v252 - v255 * v253, v239 + v254 * v253 + v255 * v252)
				v231.Rotation = math.deg(v251)
				v231.Visible = true
				v178.ImageRectOffset = Vector2.new(v256 + (v204 < 0 and v196 and v196 or 86), v258)
				v178.ImageRectSize = Vector2.new(v204 * (v196 - 86), v197)
				v178.Position = UDim2.fromOffset(v200 + v225 + v204 * v233 * 0.5 * v203, v201 + v226)
				v178.Size = UDim2.fromOffset((480 - v233) * v203, v203 * 270)
			end
			if v177.key == "Ult1" and v181 <= 25 then
				local v259 = v176.layers.lift
				if not v259 then
					local v260 = p172.effects
					v259 = Instance.new("ImageLabel")
					v259.Name = "SpearfallLift"
					v259.BackgroundTransparency = 1
					v259.AnchorPoint = Vector2.new(0.5, 0.5)
					v259.ZIndex = 84
					v259.ResampleMode = Enum.ResamplerMode.Pixelated
					v259.Visible = false
					v259.Parent = v260
					v176.layers.lift = v259
				end
				local v261 = 39360 / v196
				local v262 = v181 % v195 * v196
				local v263 = v181 / v195
				local v264 = math.floor(v263) * v197
				v259.Image = v_u_1.Ult1
				v259.ImageRectOffset = Vector2.new(v262 + (v204 < 0 and 82 or 0), v264)
				v259.ImageRectSize = Vector2.new(v204 * 82, v197)
				v259.Position = UDim2.fromOffset(v198 + v204 * (v261 * 0.5 - 117) * 1.32, v199 + -97.68)
				v259.Size = UDim2.fromOffset(v261 * 1.32, 356.40000000000003)
				v259.Visible = true
				v178.ImageRectOffset = Vector2.new(v262 + (v204 < 0 and v196 and v196 or 82), v264)
				v178.ImageRectSize = Vector2.new(v204 * (v196 - 82), v197)
				v178.Position = UDim2.fromOffset(v200 + v225 + v204 * v261 * 0.5 * v224, v201 + v226)
				v178.Size = UDim2.fromOffset((480 - v261) * v224, v203 * 270)
			end
			if v177.small then
				v230 = v230 * 0.78 + 0.22 or v230
			end
			v178.ImageTransparency = v230
			v178.Visible = true
		else
			if v178 then
				v178.Visible = false
			end
			if p172.clock - v177.at >= v177.span / v177.fps then
				v176[p174] = nil
			end
		end
	else
		return
	end
end
function v_u_4.render(p266, p267) -- name: render
	-- upvalues: (copy) v_u_4, (copy) v_u_171, (copy) v_u_265
	if p266.spearfall then
		for v268, v269 in pairs(p266.spearfall) do
			if v269.oni and p266.views[v268] == v269 then
				local v270 = v269.oni
				local v271 = v270.link
				local v272 = p266.clock
				local v273
				if v271 then
					local v274 = v272 - v271.at
					if v274 < 0 or v271.span / v271.fps <= v274 then
						v273 = nil
					else
						local v275 = v271.span - 1
						local v276 = v274 * v271.fps + 0.0001
						local v277 = math.floor(v276)
						v273 = math.min(v275, v277) + v271.offset
					end
				else
					v273 = nil
				end
				if not v273 or v270.solo and (v270.solo.span == 45 and (v273 and v273 % 22 >= 15)) then
					v271 = v270.solo
					local v278 = p266.clock
					if v271 then
						local v279 = v278 - v271.at
						if v279 < 0 or v271.span / v271.fps <= v279 then
							v273 = nil
						else
							local v280 = v271.span - 1
							local v281 = v279 * v271.fps + 0.0001
							local v282 = math.floor(v281)
							v273 = math.min(v280, v282) + v271.offset
						end
					else
						v273 = nil
					end
				end
				v_u_171(p266, v269, v271, v273)
				v269.oniArt = v271 and (v273 and v271.key) or "rest"
				local v283
				if p267 then
					if v269.data.hp > 0 then
						v283 = not v269.retire
					else
						v283 = false
					end
				else
					v283 = p267
				end
				v_u_265(p266, v269, "solo", v283)
				v_u_265(p266, v269, "link", v283)
				v_u_265(p266, v269, "first", v283)
				v_u_265(p266, v269, "second", v283)
			else
				v_u_4.detach(p266, v269)
			end
		end
	end
end
return v_u_4
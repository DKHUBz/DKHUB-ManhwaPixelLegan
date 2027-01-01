-- Path : ReplicatedStorage.ManhwaPixel.ShinsuKarateFX
local v_u_1 = require(script.Parent.SlayerTeamFX)
local v_u_2 = require(script.Parent.AscentFX)
local v_u_3 = require(script.Parent.RoseFX)
local v_u_4 = require(script.Parent.ValorFX)
local v5 = {}
local v_u_6 = game:GetService("ContentProvider")
game:GetService("RunService"):IsClient()
local v_u_7 = {
	{
		"rbxassetid://104633821820663",
		"rbxassetid://128507211556733",
		0.85,
		462,
		0.4,
		{
			{ 0, 0 },
			{ 12, 0.262 },
			{ 18, 0.4 },
			{ 36, 0.85 }
		}
	},
	{
		"rbxassetid://139675093281534",
		"rbxassetid://78841551163037",
		1.5,
		468,
		0.55,
		{
			{ 0, 0 },
			{ 8, 0.402 },
			{ 12, 0.55 },
			{ 17, 0.8 },
			{ 22, 1.05 },
			{ 36, 1.5 }
		}
	},
	{
		"rbxassetid://124699498861239",
		"rbxassetid://89619859279260",
		0.85,
		469,
		0.4,
		{
			{ 0, 0 },
			{ 11, 0.24 },
			{ 18, 0.4 },
			{ 25, 0.57 },
			{ 36, 0.85 }
		}
	},
	{
		"rbxassetid://118082294694239",
		"rbxassetid://85952104570960",
		1.75,
		471,
		0.5,
		{
			{ 0, 0 },
			{ 10, 0.5 },
			{ 13, 0.64 },
			{ 16, 0.78 },
			{ 19, 0.92 },
			{ 22, 1.06 },
			{ 25, 1.2 },
			{ 29, 1.4 },
			{ 36, 1.75 }
		}
	},
	{
		"rbxassetid://83979368682957",
		"rbxassetid://91024181831542",
		0.8,
		443,
		0.36,
		{
			{ 0, 0 },
			{ 13, 0.255 },
			{ 17, 0.36 },
			{ 25, 0.56 },
			{ 36, 0.8 }
		}
	},
	{
		"rbxassetid://134076065904034",
		"rbxassetid://106901573257314",
		1.4,
		461,
		0.65,
		{
			{ 0, 0 },
			{ 9, 0.454 },
			{ 15, 0.65 },
			{ 36, 1.4 }
		}
	},
	{
		"rbxassetid://84580977337640",
		"rbxassetid://94150117349563",
		0.8,
		445,
		0.36,
		{
			{ 0, 0 },
			{ 10, 0.208 },
			{ 17, 0.36 },
			{ 24, 0.542 },
			{ 36, 0.8 }
		}
	},
	{
		"rbxassetid://134459933236907",
		"rbxassetid://139538567132008",
		1.5,
		452,
		0.65,
		{
			{ 0, 0 },
			{ 14, 0.65 },
			{ 21, 0.95 },
			{ 36, 1.5 }
		}
	},
	{
		"rbxassetid://76145675913149",
		"rbxassetid://126296508473936",
		0.76,
		435,
		0.39,
		{
			{ 0, 0 },
			{ 7, 0.17 },
			{ 12, 0.277 },
			{ 17, 0.39 },
			{ 24, 0.54 },
			{ 30, 0.631 },
			{ 36, 0.76 }
		}
	},
	{
		"rbxassetid://90984196742881",
		"rbxassetid://89845941300867",
		1.53,
		435,
		0.45,
		{
			{ 0, 0 },
			{ 6, 0.22 },
			{ 12, 0.45 },
			{ 20, 0.78 },
			{ 27, 1.09 },
			{ 36, 1.53 }
		}
	},
	{
		"rbxassetid://106332842107356",
		"rbxassetid://111027213543011",
		0.74,
		435,
		0.37,
		{
			{ 0, 0 },
			{ 7, 0.15 },
			{ 12, 0.257 },
			{ 17, 0.37 },
			{ 24, 0.54 },
			{ 30, 0.625 },
			{ 36, 0.74 }
		}
	},
	{
		"rbxassetid://112235647853156",
		"rbxassetid://84042133559559",
		1.53,
		435,
		0.45,
		{
			{ 0, 0 },
			{ 5, 0.2 },
			{ 11, 0.45 },
			{ 18, 0.78 },
			{ 25, 1.09 },
			{ 30, 1.29 },
			{ 36, 1.53 }
		}
	},
	{
		"rbxassetid://95093260917334",
		"rbxassetid://101696520425344",
		0.76,
		435,
		0.39,
		{
			{ 0, 0 },
			{ 7, 0.17 },
			{ 12, 0.277 },
			{ 17, 0.39 },
			{ 24, 0.54 },
			{ 30, 0.631 },
			{ 36, 0.76 }
		}
	},
	{
		"rbxassetid://85538409581810",
		"rbxassetid://75338077983960",
		1.53,
		435,
		0.36,
		{
			{ 0, 0 },
			{ 5, 0.155 },
			{ 10, 0.36 },
			{ 16, 0.65 },
			{ 22, 0.92 },
			{ 28, 1.21 },
			{ 33, 1.4 },
			{ 36, 1.53 }
		}
	},
	{
		"rbxassetid://116906107414147",
		"rbxassetid://80734844385667",
		0.74,
		435,
		0.37,
		{
			{ 0, 0 },
			{ 8, 0.19 },
			{ 12, 0.257 },
			{ 17, 0.37 },
			{ 24, 0.54 },
			{ 30, 0.625 },
			{ 36, 0.74 }
		}
	},
	{
		"rbxassetid://114149650562929",
		"rbxassetid://73258517094872",
		1.53,
		435,
		0.36,
		{
			{ 0, 0 },
			{ 4, 0.166 },
			{ 9, 0.36 },
			{ 15, 0.65 },
			{ 21, 0.92 },
			{ 27, 1.18 },
			{ 30, 1.304 },
			{ 33, 1.411 },
			{ 36, 1.53 }
		}
	},
	{
		"rbxassetid://98213045464142",
		"rbxassetid://137214402065089",
		0.8,
		423,
		0.34,
		{
			{ 0, 0 },
			{ 15, 0.34 },
			{ 22, 0.5 },
			{ 36, 0.8 }
		},
		["second"] = 0.5
	},
	{
		"rbxassetid://138838923445015",
		"rbxassetid://86295212073007",
		2.8,
		423,
		1,
		{
			{ 0, 0 },
			{ 12, 0.48 },
			{ 25, 1 },
			{ 27, 1.09 },
			{ 29, 1.18 },
			{ 31, 1.27 },
			{ 33, 1.36 },
			{ 35, 1.45 },
			{ 37, 1.54 },
			{ 39, 1.63 },
			{ 41, 1.72 },
			{ 43, 1.81 },
			{ 52, 2.15 },
			{ 72, 2.8 }
		},
		["extra"] = { "rbxassetid://124273822279436", "rbxassetid://92470648255079" }
	},
	{
		"rbxassetid://98458246974745",
		"rbxassetid://77988501150405",
		0.85,
		423,
		0.42,
		{
			{ 0, 0 },
			{ 18, 0.42 },
			{ 36, 0.85 }
		}
	},
	{
		"rbxassetid://101423034246365",
		"rbxassetid://120066347958822",
		3.4,
		423,
		1.2,
		{
			{ 0, 0 },
			{ 13, 0.63 },
			{ 25, 1.2 },
			{ 27, 1.29 },
			{ 29, 1.38 },
			{ 31, 1.47 },
			{ 33, 1.56 },
			{ 35, 1.65 },
			{ 37, 1.74 },
			{ 39, 1.83 },
			{ 41, 1.92 },
			{ 43, 2.01 },
			{ 45, 2.1 },
			{ 47, 2.19 },
			{ 49, 2.28 },
			{ 51, 2.37 },
			{ 59, 2.75 },
			{ 72, 3.4 }
		},
		["extra"] = { "rbxassetid://71633578028187", "rbxassetid://128970277830320" }
	},
	{
		"rbxassetid://136213423668332",
		"rbxassetid://119516805694342",
		0.72,
		472,
		0.3,
		{
			{ 0, 0 },
			{ 13, 0.3 },
			{ 21, 0.48 },
			{ 36, 0.72 }
		},
		["second"] = 0.48
	},
	{
		"rbxassetid://112557357778214",
		"rbxassetid://74684005050781",
		1.3,
		472,
		0.42,
		{
			{ 0, 0 },
			{ 10, 0.42 },
			{ 19, 0.7 },
			{ 36, 1.3 }
		}
	},
	{
		"rbxassetid://93709433158842",
		"rbxassetid://78713973746188",
		0.78,
		472,
		0.3,
		{
			{ 0, 0 },
			{ 13, 0.3 },
			{ 22, 0.51 },
			{ 36, 0.78 }
		},
		["second"] = 0.51
	},
	{
		"rbxassetid://80295746354507",
		"rbxassetid://122171212534563",
		1.55,
		472,
		0.42,
		{
			{ 0, 0 },
			{ 10, 0.42 },
			{ 16, 0.68 },
			{ 25, 1.04 },
			{ 36, 1.55 }
		}
	},
	{
		"rbxassetid://107474460178718",
		"rbxassetid://118925288474502",
		0.79,
		468,
		0.43,
		{
			{ 0, 0 },
			{ 18, 0.43 },
			{ 36, 0.79 }
		}
	},
	{
		"rbxassetid://127861652909413",
		"rbxassetid://123038180360735",
		1.37,
		468,
		0.78,
		{
			{ 0, 0 },
			{ 11, 0.45 },
			{ 20, 0.78 },
			{ 36, 1.37 }
		}
	},
	{
		"rbxassetid://128351586113514",
		"rbxassetid://92463180407082",
		0.8,
		468,
		0.44,
		{
			{ 0, 0 },
			{ 18, 0.44 },
			{ 36, 0.8 }
		}
	},
	{
		"rbxassetid://138656939399154",
		"rbxassetid://83634495056659",
		1.68,
		468,
		1.12,
		{
			{ 0, 0 },
			{ 8, 0.38 },
			{ 23, 1.12 },
			{ 36, 1.68 }
		}
	}
}
local v_u_8 = {
	["waveborn"] = 1,
	["arbiter"] = 5,
	["goo"] = 9,
	["gun"] = 13,
	["shadow"] = 17,
	["white"] = 21,
	["karaka"] = 25
}
local v_u_9 = {
	["shadow"] = { 736, 672 },
	["waveborn"] = { 634, 672 },
	["arbiter"] = { 606, 644 },
	["goo"] = { 592, 680 },
	["gun"] = { 592, 680 },
	["white"] = { 672, 680 },
	["karaka"] = { 688, 704 }
}
local v_u_10 = {
	[1] = "rbxassetid://102335610410104",
	[9] = "rbxassetid://76342224951048",
	[13] = "rbxassetid://94661691305709",
	[17] = "rbxassetid://100045938119243",
	[21] = "rbxassetid://109124588698100"
}
function v5.Supports(p11) -- name: Supports
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_8
	return v_u_4.Supports(p11) or v_u_3.Supports(p11) or ((v_u_8[p11] ~= nil or p11 == "strategist") and true or p11 == "bulwark")
end
local function v_u_20(p12, p13) -- name: frameAt
	local v14 = p12[#p12][1] - 1
	for v15 = 2, #p12 do
		local v16 = p12[v15]
		if p13 >= v16[2] then
			continue
		end
		local v17 = p12[v15 - 1]
		local v18 = v17[1] + (v16[1] - v17[1]) * (p13 - v17[2]) / (v16[2] - v17[2]) + 0.00001
		local v19 = math.floor(v18)
		return math.clamp(v19, 0, v14)
	end
	return v14
end
local function v_u_25(p21) -- name: discard
	if p21.active then
		local v22 = p21.active
		v22.Position = UDim2.fromOffset(1, 1)
		v22.Size = UDim2.fromOffset(1, 1)
		v22.ImageTransparency = 0.999
		p21.active = nil
	end
	if p21.playing then
		p21.voice:Stop()
		p21.playing = nil
	end
	p21.at = nil
	for _, v23 in pairs(p21.pages) do
		for _, v24 in ipairs(v23) do
			v24:Destroy()
		end
	end
	if p21.voice then
		p21.voice:Destroy()
	end
end
local function v_u_45(p26, p27) -- name: load
	-- upvalues: (copy) v_u_25, (copy) v_u_8, (copy) v_u_7, (copy) v_u_10
	p26.shinsuTracks = p26.shinsuTracks or {}
	local v28 = p26.shinsuTracks[p27.id]
	local v29 = p26.c.p.settings
	local v30 = v29.fx == true
	local v31
	if v29.sfx == false then
		v31 = false
	else
		v31 = (v29.sfxVolume or 8) > 0
	end
	if v28 and (v28.key == p27.key and (v28.awake == p27.awake and (v28.fxEnabled == v30 and v28.soundEnabled == v31))) then
		return v28
	end
	if v28 and (v28.key ~= p27.key or v28.awake ~= p27.awake) then
		v_u_25(v28)
		v28 = nil
	end
	if not v28 then
		local v32 = v_u_8[p27.key]
		v28 = {
			["pages"] = {},
			["key"] = p27.key,
			["awake"] = p27.awake,
			["firstCue"] = v32 == 5 and 1 or (v32 == 25 and 21 or v32),
			["stride"] = v32 == 17 and 4 or 2
		}
		p26.shinsuTracks[p27.id] = v28
	end
	if v28.fxEnabled and not v30 then
		v28.visual = false
		v28.active = nil
		for _, v33 in pairs(v28.pages) do
			for _, v34 in ipairs(v33) do
				v34:Destroy()
			end
		end
		local v35 = v28.pages
		table.clear(v35)
	end
	if v28.voice and not v31 then
		v28.voice:Stop()
		v28.voice:Destroy()
		v28.voice = nil
		v28.playing = nil
	end
	v28.fxEnabled = v30
	v28.soundEnabled = v31
	if v30 and not next(v28.pages) then
		local v36 = v_u_8[p27.key] + (p27.awake and 2 or 0)
		for v37 = v36, v36 + 1 do
			local v38 = v_u_7[v37].extra
			local v39 = {}
			for v40 = 1, 2 + (v38 and (#v38 or 0) or 0) do
				local v41 = Instance.new("ImageLabel")
				v41.Name = "ShinsuKarate_" .. p27.id .. "_" .. v37 .. "_" .. v40
				v41.BackgroundTransparency = 1
				v41.AnchorPoint = Vector2.new(0.5, 0.5)
				v41.ResampleMode = Enum.ResamplerMode.Pixelated
				v41.ImageRectSize = Vector2.new(320, 166)
				v41.ImageRectOffset = Vector2.new(2, 2)
				v41.ZIndex = 61
				v41.Position = UDim2.fromOffset(1, 1)
				v41.Size = UDim2.fromOffset(1, 1)
				v41.ImageTransparency = 0.999
				v41.Parent = p26.effects
				v39[v40] = v41
				require(script.Parent.SheetQueue).Add(v41, v40 <= 2 and v_u_7[v37][v40] or v38[v40 - 2], v37 == v36)
			end
			v28.pages[v37] = v39
		end
	end
	local v42 = p26.c.audio
	if v31 and (not v28.voice and (v42 and (v42.root and v42.master))) then
		local v43 = Instance.new("AudioPlayer")
		v43.Name = "ShinsuKarateVoice_" .. p27.id
		v43.Volume = 0
		v43.Asset = v_u_10[v28.firstCue]
		v43.Parent = v42.root
		local v44 = Instance.new("Wire")
		v44.SourceInstance = v43
		v44.TargetInstance = v42.master
		v44.Parent = v43
		v28.voice = v43
	end
	return v28
end
function v5.Warm(p46) -- name: Warm
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_8, (copy) v_u_25, (copy) v_u_45
	v_u_2.Warm(p46)
	v_u_3.Warm(p46)
	v_u_4.Warm(p46)
	if p46.shinsuTracks then
		for v47, v48 in pairs(p46.shinsuTracks) do
			local v49 = p46.unitMap[v47]
			local v50 = v49 and (v_u_8[v49.key] ~= nil and not (v49.copiedKey or v49.look))
			if v50 then
				v50 = not v49.summoned
			end
			if v50 then
				continue
			end
			v_u_25(v48)
			p46.shinsuTracks[v47] = nil
		end
	end
	for _, v51 in pairs(p46.unitMap) do
		local v52 = v51 and (v_u_8[v51.key] ~= nil and not (v51.copiedKey or v51.look))
		if v52 then
			v52 = not v51.summoned
		end
		if not v52 then
			continue
		end
		v_u_45(p46, v51)
	end
end
local function v_u_65(p53, p54) -- name: linked
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
	if p53.valor then
		local v55, v56 = v_u_4.Claim(p53, p54, p53.clock)
		if v55 or v56 then
			return true
		end
	end
	local v57, v58 = v_u_3.Claim(p53, p54, p53.clock)
	if v57 or v58 then
		return true
	end
	local v59, v60 = v_u_2.Claim(p53, p54, p53.clock)
	if v59 or v60 then
		return true
	end
	local v61, v62 = v_u_1.Claim(p53, p54, p53.clock)
	if v61 or v62 then
		return true
	end
	if p53.eclipseTracks then
		for _, v63 in pairs(p53.eclipseTracks) do
			if not (v63.at and (v63.visual or v63.playing)) or v63.gun ~= p54 and v63.goo ~= p54 then
				continue
			end
			return true
		end
	end
	if not p53.towerTracks then
		return false
	end
	for _, v64 in pairs(p53.towerTracks) do
		if not v64.active or v64.partner ~= p54 and v64.lead ~= p54 then
			continue
		end
		return true
	end
	return false
end
local function v_u_84(p66, p67, p68) -- name: tune
	local v69 = p66.c.p.settings
	local v70 = p66.packet
	local v71 = p67.voice
	v71.Volume = p66.c.audio.muted and 0 or (v69.sfxVolume or 8) * 0.038
	local v72
	if v70 and v70.paused then
		v72 = 0
	else
		local v73 = v70 and v70.speed or 1
		v72 = math.clamp(v73, 0.5, 3)
	end
	local v74 = os.clock()
	if p67.playing and v72 == p67.rate then
		if v72 > 0 and p67.checkAt <= v74 then
			p67.checkAt = v74 + 0.09
			local v75 = (p68 - p67.startAge) / ((v74 - p67.started) * v72)
			local v76 = (v71.TimePosition - (p67.index - p67.firstCue) * p67.stride - p68) / v72
			local v77 = v75 - 1
			if math.abs(v77) > 0.1 and math.abs(v76) > 0.024 then
				p67.adapt = true
			end
			if p67.adapt then
				local v78 = math.clamp(v75, 0.7, 1.1)
				local v79 = 3 * (v76 - 0.012)
				local v80 = v72 * (v78 - math.clamp(v79, -0.08, 0.08))
				local v81 = v72 * 0.66
				local v82 = v72 * 1.12
				local v83 = math.min(3, v82)
				v71.PlaybackSpeed = math.clamp(v80, v81, v83)
			end
		end
	else
		p67.rate = v72
		p67.started = v74
		p67.startAge = p68
		p67.checkAt = v74 + 0.12
		p67.adapt = false
		v71.PlaybackSpeed = v72
	end
end
function v5.Begin(p85, p86, p87, p88, p89) -- name: Begin
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_8, (copy) v_u_45, (copy) v_u_7, (copy) v_u_65, (copy) v_u_6, (copy) v_u_84
	if p86 and v_u_4.Supports(p86.key) then
		return v_u_4.Begin(p85, p86, p87, p88, p89)
	end
	if p86 and v_u_3.Supports(p86.key) then
		return v_u_3.Begin(p85, p86, p87, p88, p89)
	end
	if p86 and (p86.key == "strategist" or p86.key == "bulwark") then
		return v_u_2.Begin(p85, p86, p87, p88, p89)
	end
	local v90 = p86 and (v_u_8[p86.key] ~= nil and not (p86.copiedKey or p86.look))
	if v90 then
		v90 = not p86.summoned
	end
	if not (v90 and (p87 and p85.unitMap[p87])) then
		return false, false
	end
	local v91 = v_u_45(p85, p86)
	local v92 = v_u_8[p86.key] + (p86.awake and 2 or 0) + (p89 and 1 or 0)
	local v93 = p85.c.p.settings
	local v94 = v91.pages[v92]
	local v95 = p85.clock - p88
	local v96 = math.max(0, v95)
	local v97 = v_u_7[v92][3]
	if v97 <= v96 or v91.at and p88 < v91.at then
		return false, false
	end
	if v_u_65(p85, p86.id) then
		if v91.active then
			local v98 = v91.active
			v98.Position = UDim2.fromOffset(1, 1)
			v98.Size = UDim2.fromOffset(1, 1)
			v98.ImageTransparency = 0.999
			v91.active = nil
		end
		if v91.playing then
			v91.voice:Stop()
			v91.playing = nil
		end
		v91.at = nil
		return true, true
	end
	if v91.active then
		local v99 = v91.active
		v99.Position = UDim2.fromOffset(1, 1)
		v99.Size = UDim2.fromOffset(1, 1)
		v99.ImageTransparency = 0.999
		v91.active = nil
	end
	if v91.playing then
		v91.voice:Stop()
		v91.playing = nil
	end
	v91.at = nil
	if v93.fx then
		if not v94 then
			return false, false
		end
		for _, v100 in ipairs(v94) do
			local v101
			if v100.Image == "" then
				v101 = false
			else
				v101 = v100.IsLoaded or v_u_6:GetAssetFetchStatus(v100.Image) == Enum.AssetFetchStatus.Success
			end
			if v101 then
				continue
			end
			return false, false
		end
	end
	v91.at = p88
	v91.index = v92
	v91.duration = v97
	v91.target = p87
	local v102, v103 = p85:Point(p87, true)
	v91.x = v102
	v91.y = v103
	v91.flip = p86.side == 2
	v91.visual = v93.fx == true
	local v104 = v91.voice
	if v104 and (v104.IsReady and (v93.sfx ~= false and v96 < v97 - 0.05)) then
		local v105 = (v92 - v91.firstCue) * v91.stride
		v104:Stop()
		v104.PlaybackRegion = NumberRange.new(v105, v105 + v97)
		v104.TimePosition = v105 + v96
		v_u_84(p85, v91, v96)
		v104:Play()
		v91.playing = true
	end
	return v91.visual == true, v91.playing == true
end
function v5.Contact(p106, p107, p108) -- name: Contact
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_8, (copy) v_u_7
	if v_u_4.Supports(p107.key) then
		return v_u_4.Contact(p106, p107, p108)
	end
	if p106.valor then
		local v109, v110 = v_u_4.Claim(p106, p107.id, p108)
		if v109 or v110 then
			return v109, v110
		end
	end
	if v_u_3.Supports(p107.key) then
		return v_u_3.Contact(p106, p107, p108)
	end
	local v111, v112 = v_u_3.Claim(p106, p107.id, p108)
	if v111 or v112 then
		return v111, v112
	end
	local v113, v114 = v_u_2.Claim(p106, p107.id, p108)
	if v113 or v114 then
		return v113, v114
	end
	if p107.key == "strategist" or p107.key == "bulwark" then
		return v_u_2.Contact(p106, p107, p108)
	end
	local v115, v116 = v_u_1.Claim(p106, p107.id, p108)
	if v115 or v116 then
		return v115, v116
	end
	local v117 = p106.eclipseTracks
	if v117 then
		v117 = p106.eclipseTracks[p107.side]
	end
	if v117 and (v117.at and (v117.at <= p108 and (p108 < v117.at + v117.duration and (v117.gun == p107.id or v117.goo == p107.id)))) then
		return v117.visual == true, v117.playing == true
	end
	local v118 = p106.shinsuTracks
	if v118 then
		v118 = p106.shinsuTracks[p107.id]
	end
	if v118 and (v118.at and v118.index % 2 == 1) then
		local v119 = p107 and (v_u_8[p107.key] ~= nil and not (p107.copiedKey or p107.look))
		if v119 then
			v119 = not p107.summoned
		end
		if v119 then
			local v120 = v_u_7[v118.index]
			local v121 = p108 - v118.at
			local v122 = v121 - v120[5]
			if math.abs(v122) > 0.14 then
				if v120.second then
					local v123 = v121 - v120.second
					if math.abs(v123) <= 0.1 then
						return v118.visual == true, v118.playing == true
					else
						return false, false
					end
				else
					return false, false
				end
			else
				return v118.visual == true, v118.playing == true
			end
		else
			return false, false
		end
	else
		return false, false
	end
end
function v5.Update(p124, p125, p126) -- name: Update
	-- upvalues: (copy) v_u_65, (copy) v_u_8, (copy) v_u_84, (copy) v_u_7, (copy) v_u_20, (copy) v_u_9
	if not p124.shinsuTracks then
		return
	end
	for v127, v128 in pairs(p124.shinsuTracks) do
		if not v128.at then
			continue
		end
		local v129 = p124.unitMap[v127]
		local v130 = p125 - v128.at
		local v131 = v130 / v128.duration
		local v132 = math.max(0, v131)
		local v133
		if v_u_65(p124, v127) then
			if v128.active then
				v133 = v128.active
				v133.Position = UDim2.fromOffset(1, 1)
				v133.Size = UDim2.fromOffset(1, 1)
				v133.ImageTransparency = 0.999
				v128.active = nil
			end
			if v128.playing then
				v128.voice:Stop()
				v128.playing = nil
			end
			v128.at = nil
		else
			local v134 = v129 and (v_u_8[v129.key] ~= nil and not (v129.copiedKey or v129.look))
			if v134 then
				v134 = not v129.summoned
			end
			if v134 and (v128.key == v129.key and (v128.awake == v129.awake and (v129.hp > 0 and (v132 < 1 and (v130 >= -0.05 and (not p124.packet or (not p124.packet.done or p124.packet.time + 1.199 > p125))))))) then
				if v128.playing then
					if p124.c.p.settings.sfx == false then
						v128.voice:Stop()
						v128.playing = nil
					else
						v_u_84(p124, v128, v130)
					end
				end
				if not p126 then
					v128.visual = false
					if v128.active then
						local v135 = v128.active
						v135.Position = UDim2.fromOffset(1, 1)
						v135.Size = UDim2.fromOffset(1, 1)
						v135.ImageTransparency = 0.999
						v128.active = nil
					end
				end
				if not v128.visual then
					continue
				end
				local v136 = v_u_7[v128.index]
				local v137 = v_u_20(v136[6], v130)
				local v138 = v128.pages[v128.index]
				local v139 = v137 / 18
				local v140 = v138[math.floor(v139) + 1]
				if v128.active ~= v140 then
					if v128.active then
						local v141 = v128.active
						v141.Position = UDim2.fromOffset(1, 1)
						v141.Size = UDim2.fromOffset(1, 1)
						v141.ImageTransparency = 0.999
					end
					v128.active = v140
				end
				if v140.Image == "" or not v140.IsLoaded then
					v140.Position = UDim2.fromOffset(1, 1)
					v140.Size = UDim2.fromOffset(1, 1)
					v140.ImageTransparency = 0.999
				else
					local v142 = v128.flip and -1 or 1
					local v143 = p124.unitMap[v128.target]
					if v143 and v143.hp > 0 then
						local v144, v145 = p124:Point(v128.target, true)
						v128.x = v144
						v128.y = v145
					end
					local v146, v147 = p124:Point(v127, true)
					local v148 = (p124.c.designWidth or 1280) * 0.75
					local v149 = v128.key == "white" and 148 or ((v128.key == "shadow" or v128.key == "karaka") and 151 or 145)
					local v150 = v_u_9[v128.key][v128.awake and 2 or 1]
					local v151 = math.min(v148, v150)
					local v152 = v151 * 166 / 320
					local v153 = v130 / (v136[5] * 0.84)
					local v154 = (v128.duration - v130) / 0.19
					local v155 = math.min(v153, v154)
					local v156 = math.clamp(v155, 0, 1)
					local v157 = v156 * v156 * (3 - v156 * 2)
					local v158 = v146 + v142 * v151 * (320 - v149) / 640
					local v159 = v158 + (v128.x - v142 * v151 * (v136[4] - 320) / 640 - v158) * v157
					local v160 = (v128.key == "white" or v128.key == "karaka") and 88 or 91
					local v161 = v147 + (v128.y - v147) * v157 - v152 * v160 / 332
					v140.Position = UDim2.fromOffset(math.round(v159), (math.round(v161)))
					v140.Size = UDim2.fromOffset(v151, v152)
					v140.ImageRectSize = Vector2.new(v142 * 320, 166)
					local v162 = Vector2.new
					local v163 = v137 % 3 * 324 + 2 + (v128.flip and 320 or 0)
					local v164 = v137 % 18 / 3
					v140.ImageRectOffset = v162(v163, math.floor(v164) * 170 + 2)
					local v165 = (1 - v132) * 10
					local v166 = math.min(1, v165)
					v140.ImageTransparency = 1 - v166 * (p124.reducedLayers and 0.9 or 1)
					local v167 = p124.views[v127]
					if not v167 or (v167.deadAt or v166 <= 0.38) then
						continue
					end
					v167.frame.Visible = false
					v167.shadow.Visible = false
					local v168 = p124.prestige and p124.prestige.idles
					if v168 then
						v168 = p124.prestige.idles[v127]
					end
					if v168 then
						v168.Visible = false
					end
					local v169 = p124.prestige
					if v169 then
						v169 = p124.prestige.field
					end
					if not (v169 and v169.active[v127]) then
						continue
					end
					v169:Hide(v127)
				end
			else
				if v128.active then
					v133 = v128.active
					v133.Position = UDim2.fromOffset(1, 1)
					v133.Size = UDim2.fromOffset(1, 1)
					v133.ImageTransparency = 0.999
					v128.active = nil
				end
				if v128.playing then
					v128.voice:Stop()
					v128.playing = nil
				end
				v128.at = nil
			end
		end
	end
end
function v5.Clear(p170) -- name: Clear
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_25
	v_u_2.Clear(p170)
	v_u_3.Clear(p170)
	v_u_4.Clear(p170)
	if p170.shinsuTracks then
		for _, v171 in pairs(p170.shinsuTracks) do
			v_u_25(v171)
		end
		p170.shinsuTracks = nil
	end
end
return v5
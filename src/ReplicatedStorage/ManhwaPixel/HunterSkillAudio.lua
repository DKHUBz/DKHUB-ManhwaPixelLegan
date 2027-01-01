-- Path : ReplicatedStorage.ManhwaPixel.HunterSkillAudio
local v_u_1 = require(script.Parent.HunterSkillBank)
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = {
	["shadow"] = { "swing", "crit" },
	["reader"] = { "tab", "shield" },
	["squire"] = { "shield", "staff" },
	["healer"] = { "water", "heal" },
	["blade"] = { "swing", "star" },
	["strategist"] = { "notify", "shield" },
	["waveborn"] = { "water", "water" },
	["regressor"] = { "swing", "crit" },
	["beast"] = { "swing", "kick" },
	["artisan"] = { "staff", "swing" },
	["heiress"] = { "fire", "fire" },
	["bulwark"] = { "staff", "kick" },
	["bloodwing"] = { "blood", "kick" },
	["arbiter"] = { "water", "kick" },
	["sage"] = { "staff", "crit" },
	["chung"] = { "swing", "star" },
	["cheon"] = { "swing", "blood" },
	["gongja"] = { "swing", "shield" },
	["lloyd"] = { "staff", "shield" },
	["hansoo"] = { "blood", "kick" },
	["sooyoung"] = { "fire", "fire" },
	["sangah"] = { "star", "shield" },
	["thomas"] = { "kick", "explosion", "shield" },
	["gunhee"] = { "kick", "star", "star" },
	["jongin"] = { "fire", "explosion", "fire" },
	["dongsoo"] = { "swing", "kick", "blood" },
	["yuri"] = { "swing", "star", "shield" },
	["urek"] = { "swing", "kick", "water" },
	["white"] = { "swing", "crit", "star" },
	["karaka"] = { "blood", "explosion", "shield" }
}
function v_u_2.new(p4, p5) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v6 = v_u_2
	local v7 = setmetatable({
		["voices"] = nil,
		["casts"] = nil,
		["foregroundUntil"] = 0,
		["voices"] = {},
		["casts"] = {}
	}, v6)
	for v8 = 1, 6 do
		local v9 = Instance.new("AudioPlayer")
		v9.Name = "HunterSkillVoice" .. v8
		v9.Asset = v_u_1.asset
		v9.Volume = 0
		v9.Parent = p4
		local v10 = Instance.new("Wire")
		v10.SourceInstance = v9
		v10.TargetInstance = p5
		v10.Parent = p4
		local v11 = v7.voices
		table.insert(v11, v9)
	end
	return v7
end
function v_u_2.Balance(p12, p13, p14) -- name: Balance
	local v15 = 0
	for _, v16 in ipairs(p12.voices) do
		if v16 ~= p14 and not v16.IsPlaying then
			continue
		end
		v15 = v15 + (v16:GetAttribute("Gain") or 0)
	end
	local v17 = 0.8 / math.max(v15, 0.01)
	local v18 = math.min(1, v17) * p13.volume / 10
	for _, v19 in ipairs(p12.voices) do
		v19.Volume = p13.muted and 0 or (v19:GetAttribute("Gain") or 0) * v18
	end
end
function v_u_2.Update(p20, p21) -- name: Update
	for _, v22 in ipairs(p20.voices) do
		v22.PlaybackSpeed = p21.paused and 0 or (v22:GetAttribute("ArtRate") or 1)
	end
	p20:Balance(p21)
	p21.gui:SetAttribute("HunterSkillAudioReady", p20.voices[1].IsReady)
end
function v_u_2.Clear(p23) -- name: Clear
	local v24 = p23.casts
	table.clear(v24)
	p23.foregroundUntil = 0
	for _, v25 in ipairs(p23.voices) do
		v25:Stop()
		v25.Volume = 0
		v25:SetAttribute("Gain", 0)
	end
end
function v_u_2.Pick(p26, p27, p28) -- name: Pick
	local v29 = 0
	local v30 = nil
	local v31 = nil
	local v32 = nil
	local v33 = nil
	for _, v34 in ipairs(p26.voices) do
		if not v34.IsReady then
			continue
		end
		if v34.IsPlaying then
			local v35 = v34:GetAttribute("StartedAt") or 0
			if v34:GetAttribute("Caster") == p27 then
				v29 = v29 + 1
				if not v30 or v35 < (v30:GetAttribute("StartedAt") or 0) then
					v30 = v34
				end
			end
			if not v31 or v35 < (v31:GetAttribute("StartedAt") or 0) then
				v31 = v34
			end
			if v34:GetAttribute("Finisher") or v32 and v35 >= (v32:GetAttribute("StartedAt") or 0) then
				continue
			end
			v32 = v34
		else
			v33 = v33 or v34
		end
	end
	if v29 >= 2 then
		return v30
	end
	if v33 then
		v30 = v33
	elseif not v30 then
		if p28 then
			v30 = v32 or (v31 or nil)
		else
			v30 = nil
		end
	end
	return v30
end
local v_u_36 = {
	["gun"] = {
		"karaka",
		"urek",
		"thomas",
		0.92
	},
	["goo"] = {
		"waveborn",
		"yuri",
		"blade",
		1.08
	},
	["endorsi"] = {
		"gunhee",
		"strategist",
		"urek",
		1.15
	},
	["irene"] = {
		"waveborn",
		"sangah",
		"gunhee",
		1.08
	},
	["jooheon"] = {
		"karaka",
		"reader",
		"sooyoung",
		0.94
	},
	["chloe"] = {
		"sangah",
		"healer",
		"gunhee",
		1.13
	},
	["seolhwa"] = {
		"reader",
		"waveborn",
		"healer",
		0.91
	},
	["johan"] = {
		"heiress",
		"jongin",
		"arbiter",
		1.07
	},
	["vasco"] = {
		"artisan",
		"thomas",
		"lloyd",
		0.85
	},
	["zack"] = {
		"lloyd",
		"squire",
		"bulwark",
		0.88
	},
	["jaeha"] = {
		"strategist",
		"gunhee",
		"waveborn",
		1.19
	},
	["enryu"] = {
		"karaka",
		"arbiter",
		"waveborn",
		0.82
	},
	["evan"] = {
		"gunhee",
		"healer",
		"sangah",
		0.98
	},
	["seolah"] = {
		"white",
		"blade",
		"dongsoo",
		1.1
	},
	["ran"] = {
		"strategist",
		"waveborn",
		"reader",
		1.04
	},
	["julian"] = {
		"bulwark",
		"squire",
		"karaka",
		0.96
	},
	["desir"] = {
		"lloyd",
		"bulwark",
		"thomas",
		0.84
	},
	["minbyung"] = {
		"sangah",
		"strategist",
		"healer",
		1.07
	},
	["romantica"] = {
		"yuri",
		"sooyoung",
		"karaka",
		1.03
	},
	["hwaryun"] = {
		"reader",
		"sangah",
		"gunhee",
		1.12
	},
	["akari"] = {
		"healer",
		"sangah",
		"strategist",
		1.17
	}
}
function v_u_2.Play(p37, p38, p39, p40, p41, p42) -- name: Play
	-- upvalues: (copy) v_u_36, (copy) v_u_3, (copy) v_u_1
	if not p39 or (type(p41) ~= "number" or type(p40) ~= "string") then
		return false
	end
	local v43 = p39.key or p39.copiedKey
	local v44 = v_u_36[v43]
	local v45 = v_u_3
	local v46
	if v44 then
		v46 = v44[2] or v43
	else
		v46 = v43
	end
	local v47 = v45[v46]
	if not v47 then
		return false
	end
	local v48 = p39.id
	local v49 = tostring(v48)
	local v50 = p39.awake and "awake" or "base"
	local v51 = v43 .. "_" .. v50 .. "_" .. p40
	local v52
	if v44 then
		v52 = v44[p40 == "charge" and 1 or (p40 == "release" and 2 or 3)] or v43
	else
		v52 = v43
	end
	local v53 = v_u_1.cues[v52 .. "_" .. v50 .. "_" .. p40]
	if not v53 then
		return false
	end
	local v54 = os.clock()
	local v55 = p37.casts[v49]
	if p40 == "charge" then
		if v55 and (v55.start == p41 and (v55.key == v43 and v55.form == v50)) then
			return false
		end
		for v56, v57 in pairs(p37.casts) do
			if v54 - v57.wall <= 12 then
				continue
			end
			p37.casts[v56] = nil
		end
		v55 = {
			["key"] = nil,
			["form"] = nil,
			["start"] = nil,
			["wall"] = nil,
			["impacts"] = 0,
			["key"] = v43,
			["form"] = v50,
			["start"] = p41,
			["wall"] = v54
		}
		p37.casts[v49] = v55
	else
		if not v55 or (v43 ~= v55.key or (v50 ~= v55.form or (p41 < v55.start or p41 - v55.start > 5))) then
			return false
		end
		if p40 == "release" then
			if v55.released then
				return false
			end
			v55.released = true
		elseif p40 == "impact" then
			if v55.lastImpact then
				local v58 = p41 - v55.lastImpact
				if math.abs(v58) < 0.002 then
					return false
				end
				if not p42 and (p41 - v55.lastImpact < 0.2 or (v54 - v55.lastImpactWall < 0.065 or v55.impacts >= 4)) then
					return false
				end
			end
			v55.lastImpact = p41
			v55.lastImpactWall = v54
			v55.impacts = v55.impacts + 1
		end
	end
	if p38.muted or (p38.paused or p38.volume <= 0) then
		return false
	end
	local v59 = p37:Pick(v49, p42 or (p40 ~= "impact" and true or v55.impacts == 1))
	if not v59 then
		for _, v60 in ipairs(p37.voices) do
			if not v60.IsReady then
				continue
			end
			return false
		end
		local v61 = p38:Play(p40 == "charge" and (v47[3] or "ult_" .. v52 .. (p39.awake and "_awake" or "")) or v47[p40 == "release" and 1 or 2], true)
		if v61 then
			p38.gui:SetAttribute("HeroSkillAudioSource", "fallback")
		end
		return v61
	end
	local v62 = p40 == "charge" and 0.24 or (p40 == "release" and 0.31 or (p42 and 0.34 or (v55.impacts == 1 and 0.3 or 0.22)))
	if p39.side == 2 then
		v62 = v62 * 0.84
	end
	if p40 ~= "charge" then
		p37.foregroundUntil = v54 + 0.17
		for _, v63 in ipairs(p38.voices) do
			if not (v63.IsPlaying and v63:GetAttribute("OrdinaryHit")) then
				continue
			end
			v63.Volume = (v63:GetAttribute("Gain") or 0.2) * p38.volume * 0.05
		end
	end
	v59:Stop()
	v59:SetAttribute("Gain", v62)
	v59:SetAttribute("Caster", v49)
	v59:SetAttribute("Finisher", p42 == true)
	v59:SetAttribute("StartedAt", v54)
	v59:SetAttribute("Cue", v51)
	v59.PlaybackRegion = NumberRange.new(v53[1], v53[1] + v53[2])
	v59.TimePosition = v53[1]
	local v64 = v44 and v44[4] or 1
	v59:SetAttribute("ArtRate", v64)
	v59.PlaybackSpeed = v64
	p37:Balance(p38, v59)
	v59:Play()
	p38.gui:SetAttribute("HunterSkillAudioReady", true)
	p38.gui:SetAttribute("HeroSkillAudioSource", "sampler")
	p38.gui:SetAttribute("HeroSkillAudioCue", v51)
	p38.gui:SetAttribute("HeroSkillAudioPhase", p40)
	p38.gui:SetAttribute("Played_" .. v51, (p38.gui:GetAttribute("Played_" .. v51) or 0) + 1)
	p38.played = p38.played + 1
	p38.gui:SetAttribute("AudioPlayed", p38.played)
	return true
end
return v_u_2
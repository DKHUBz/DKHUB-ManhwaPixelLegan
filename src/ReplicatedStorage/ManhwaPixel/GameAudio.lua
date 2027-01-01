-- Path : ReplicatedStorage.ManhwaPixel.GameAudio
local v_u_1 = game:GetService("SoundService")
local v_u_2 = require(script.Parent.SoundCues)
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = require(script.Parent.UltimateSoundCatalog)
local v_u_5 = require(script.Parent.PrestigeSoundCatalog)
local v_u_6 = require(script.Parent.AwakeSoundBank)
local v_u_7 = require(script.Parent.MidnightSoundBank)
local v_u_8 = require(script.Parent.HunterSkillAudio)
local v_u_9 = {}
local v10 = v_u_2.swing
v_u_9.swing = {
	v10[1],
	v10[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.22,
	["rate"] = 1
}
local v11 = v_u_2.swing
v_u_9.flurry = {
	v11[1],
	v11[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.28,
	["rate"] = 0.8
}
local v12 = v_u_2.special
v_u_9.ult_shadow = {
	v12[1],
	v12[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.35,
	["rate"] = 1
}
local v13 = v_u_2.notify
v_u_9.ult_reader = {
	v13[1],
	v13[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.25,
	["rate"] = 0.8
}
local v14 = v_u_2.shield
v_u_9.ult_squire = {
	v14[1],
	v14[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.35,
	["rate"] = 1
}
local v15 = v_u_2.heal
v_u_9.ult_healer = {
	v15[1],
	v15[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.25,
	["rate"] = 1
}
local v16 = v_u_2.star
v_u_9.ult_blade = {
	v16[1],
	v16[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.3,
	["rate"] = 0.85
}
local v17 = v_u_2.shield
v_u_9.ult_strategist = {
	v17[1],
	v17[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.25,
	["rate"] = 1.2
}
local v18 = v_u_2.water
v_u_9.ult_waveborn = {
	v18[1],
	v18[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.35,
	["rate"] = 1
}
local v19 = v_u_2.swing
v_u_9.ult_regressor = {
	v19[1],
	v19[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.35,
	["rate"] = 0.7
}
local v20 = v_u_2.swing
v_u_9.ult_beast = {
	v20[1],
	v20[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.35,
	["rate"] = 0.75
}
local v21 = v_u_2.special
v_u_9.ult_sage = {
	v21[1],
	v21[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.3,
	["rate"] = 0.85
}
local v22 = v_u_2.swing
v_u_9.ult_artisan = {
	v22[1],
	v22[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.3,
	["rate"] = 0.7
}
local v23 = v_u_2.fire
v_u_9.ult_heiress = {
	v23[1],
	v23[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.25,
	["rate"] = 1
}
local v24 = v_u_2.shield
v_u_9.ult_bulwark = {
	v24[1],
	v24[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.3,
	["rate"] = 0.75
}
local v25 = v_u_2.blood
v_u_9.ult_bloodwing = {
	v25[1],
	v25[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.25,
	["rate"] = 1
}
local v26 = v_u_2.water
v_u_9.ult_arbiter = {
	v26[1],
	v26[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.3,
	["rate"] = 1
}
local v27 = v_u_2.kick
v_u_9.kick = {
	v27[1],
	v27[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.4,
	["rate"] = 1
}
local v28 = v_u_2.staff
v_u_9.staff = {
	v28[1],
	v28[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.5,
	["rate"] = 1
}
local v_u_29 = {
	["swing"] = true,
	["flurry"] = true,
	["hit"] = true,
	["hit2"] = true,
	["hit3"] = true,
	["crit"] = true,
	["special"] = true,
	["explosion"] = true,
	["heal"] = true,
	["shield"] = true,
	["poof"] = true,
	["ko"] = true
}
local v_u_30 = {
	["hit"] = true,
	["hit2"] = true,
	["hit3"] = true,
	["crit"] = true,
	["swing"] = true,
	["flurry"] = true,
	["staff"] = true,
	["kick"] = true,
	["heal"] = true
}
local v_u_31 = nil
for v32, v33 in pairs({
	["adam"] = "kick",
	["zeus"] = "crit",
	["thor"] = "explosion",
	["buddha"] = "staff",
	["sasaki"] = "swing",
	["jack"] = "swing",
	["qin"] = "shield",
	["tesla"] = "special",
	["chung"] = "swing",
	["cheon"] = "swing",
	["gongja"] = "shield",
	["lloyd"] = "staff",
	["hansoo"] = "swing",
	["sooyoung"] = "fire",
	["sangah"] = "shield"
}) do
	local v34 = "ult_" .. v32
	local v35 = v32 == "zeus" and 0.72 or 1
	local v36 = v_u_2[v33]
	v_u_9[v34] = {
		v36[1],
		v36[2],
		["asset"] = "rbxassetid://70869379679947",
		["gain"] = 0.3,
		["rate"] = v35 or 1
	}
end
local v_u_37 = {
	["hit"] = { v_u_2.hit, v_u_2.hit2, v_u_2.hit3 },
	["crit"] = { v_u_2.crit },
	["heal"] = { v_u_2.heal }
}
for v38, v39 in pairs(v_u_5.cues) do
	v_u_9[v38] = {
		v39[1],
		v39[2],
		["asset"] = v_u_5.asset,
		["gain"] = v38 == "contact_shadow_awake" and 0.25 or 0.28
	}
end
for v40, v41 in pairs({
	["reader"] = "special",
	["squire"] = "shield",
	["healer"] = "heal",
	["blade"] = "swing",
	["strategist"] = "shield",
	["waveborn"] = "water",
	["regressor"] = "swing",
	["beast"] = "kick",
	["artisan"] = "swing",
	["heiress"] = "fire",
	["bulwark"] = "staff",
	["bloodwing"] = "kick",
	["arbiter"] = "water"
}) do
	local v42 = "contact_" .. v40
	local v43 = v40 == "healer" and 0.2 or 0.3
	local v44 = v40 == "regressor" and 0.8 or 1
	local v45 = v_u_2[v41]
	v_u_9[v42] = {
		v45[1],
		v45[2],
		["asset"] = "rbxassetid://70869379679947",
		["gain"] = v43 or 0.35,
		["rate"] = v44 or 1
	}
end
for v46, v47 in pairs(v_u_6.cues) do
	v_u_9[v46] = {
		v47[1],
		v47[2],
		["asset"] = v_u_6.asset,
		["gain"] = 0.29
	}
end
local v48 = pairs
local v49 = {}
local v50 = v_u_2.staff
v49.raid_shadow_charge = {
	v50[1],
	v50[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.16,
	["rate"] = 0.72
}
local v51 = v_u_2.explosion
v49.raid_shadow_impact = {
	v51[1],
	v51[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.23,
	["rate"] = 0.88
}
local v52 = v_u_2.shield
v49.raid_regressor_charge = {
	v52[1],
	v52[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.16,
	["rate"] = 0.9
}
local v53 = v_u_2.swing
v49.raid_regressor_impact = {
	v53[1],
	v53[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.3,
	["rate"] = 0.76
}
local v54 = v_u_2.blood
v49.raid_twin_charge = {
	v54[1],
	v54[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.15,
	["rate"] = 0.8
}
local v55 = v_u_2.fire
v49.raid_twin_impact = {
	v55[1],
	v55[2],
	["asset"] = "rbxassetid://70869379679947",
	["gain"] = 0.21,
	["rate"] = 0.89
}
for v56, v57 in v48(v49) do
	v_u_9[v56] = v57
	v_u_29[v56] = true
end
local v_u_58 = {
	["shadow_swing"] = { 0.1, 0.39, 0.21 },
	["shadow_hit"] = { 0.69, 0.37, 0.235 },
	["shadow_charge"] = { 1.26, 0.98, 0.345 },
	["shadow_release"] = { 2.44, 0.65, 0.33 },
	["shadow_impact"] = { 3.29, 0.255, 0.205 },
	["shadow_finish"] = { 3.745, 1.26, 0.425 },
	["regressor_swing"] = { 5.205, 0.392, 0.21 },
	["regressor_hit"] = { 5.797, 0.46, 0.235 },
	["regressor_charge"] = { 6.457, 0.37, 0.345 },
	["regressor_release"] = { 7.027, 0.564, 0.33 },
	["regressor_impact"] = { 7.791, 0.363, 0.205 },
	["regressor_finish"] = { 8.354, 1.42, 0.425 }
}
for v59, v60 in pairs(v_u_58) do
	local v61 = "skin_" .. v59
	v_u_9[v61] = {
		v60[1],
		v60[2],
		["asset"] = "rbxassetid://89978001180914",
		["gain"] = v60[3]
	}
	v_u_29[v61] = true
	if not (v59:find("_hit") or v59:find("_swing")) then
		continue
	end
	v_u_30[v61] = true
end
for v62, v63 in pairs({
	["signal_punch"] = { 0.098, 0.383, 0.24 },
	["signal_tick"] = { 0.588, 0.409, 0.2 },
	["signal_train"] = { 1.188, 0.68, 0.31 },
	["signal_brake"] = { 2.018, 0.845, 0.35 },
	["signal_aurora"] = { 3.028, 0.736, 0.35 },
	["signal_guard"] = { 3.978, 0.789, 0.27 },
	["signal_stamp"] = { 4.858, 0.54, 0.31 },
	["signal_arrival"] = { 5.528, 0.894, 0.37 }
}) do
	v_u_9[v62] = {
		v63[1],
		v63[2],
		["asset"] = "rbxassetid://109369482238087",
		["gain"] = v63[3]
	}
	v_u_29[v62] = true
end
function v_u_3.WarmSignal(p64) -- name: WarmSignal
	if not p64.signalVoices then
		p64.signalVoices = {}
		for v65 = 1, 3 do
			local v66 = Instance.new("AudioPlayer")
			v66.Name = "SignalVoice" .. v65
			v66.Asset = "rbxassetid://109369482238087"
			v66.Volume = 0
			v66.Parent = p64.root
			local v67 = Instance.new("Wire")
			v67.SourceInstance = v66
			v67.TargetInstance = p64.master
			v67.Parent = p64.root
			p64.signalVoices[v65] = v66
			local v68 = p64.voices
			table.insert(v68, v66)
		end
	end
end
local v_u_69 = {
	["gun"] = "rbxassetid://106175162556815",
	["sage"] = "rbxassetid://96647563408399"
}
for v70, v71 in pairs({
	["gun"] = {
		{ 0, 1.34 },
		{ 1.88, 2.23 },
		{ 4.65, 1.34 },
		{ 6.45, 2.08 }
	},
	["sage"] = {
		{ 2.8, 1.55 },
		{ 4.7, 2.22 },
		{ 7.25, 1.55 },
		{ 9.15, 2.67 }
	}
}) do
	for v72, v73 in ipairs(v71) do
		local v74 = "duo_" .. v70 .. v72
		v_u_9[v74] = {
			v73[1],
			v73[2],
			["asset"] = v_u_69[v70],
			["gain"] = v70 == "gun" and 0.41 or 0.55
		}
		v_u_29[v74] = true
	end
end
function v_u_3.WarmSkins(p75, p76) -- name: WarmSkins
	-- upvalues: (copy) v_u_69
	if p76 and v_u_69[p76] then
		p75.duoVoices = p75.duoVoices or {}
		if not p75.duoVoices[p76] then
			for v77 = 1, 2 do
				local v78 = Instance.new("AudioPlayer")
				v78.Name = "DuoVoice_" .. p76 .. v77
				v78.Volume = 0
				v78.Asset = v_u_69[p76]
				v78.Parent = p75.root
				local v79 = Instance.new("Wire")
				v79.SourceInstance = v78
				v79.TargetInstance = p75.master
				v79.Parent = p75.root
				p75.duoVoices[p76] = v78
				local v80 = p75.voices
				table.insert(v80, v78)
			end
		end
	elseif not p75.firstSkin then
		p75.firstSkin = #p75.voices + 1
		for v81 = 1, 6 do
			local v82 = Instance.new("AudioPlayer")
			v82.Name = "CostumeVoice" .. v81
			v82.Volume = 0
			v82.Asset = "rbxassetid://89978001180914"
			v82.Parent = p75.root
			local v83 = Instance.new("Wire")
			v83.SourceInstance = v82
			v83.TargetInstance = p75.master
			v83.Parent = p75.root
			local v84 = p75.voices
			table.insert(v84, v82)
		end
	end
end
function v_u_3.SkinCue(p85, p86, p87, p88) -- name: SkinCue
	-- upvalues: (copy) v_u_69, (copy) v_u_58
	local v89 = p86.look
	if v_u_69[v89] then
		if p87 ~= "swing" and p87 ~= "charge" then
			return false
		end
		p85:WarmSkins(v89)
		if p85.muted or (p85.paused or p85.volume <= 0) then
			return false
		end
		local v90 = "duo_" .. v89 .. (p86.awake and 2 or 0) + (p87 == "charge" and 2 or 1)
		if not p85.duoVoices[v89].IsReady then
			return nil
		end
		local v91 = p85:Play(v90, true, 1)
		if v91 then
			p85.gui:SetAttribute("LastSkinSound", v90)
		end
		return v91
	end
	if not (v89 and v_u_58[v89 .. "_" .. p87]) then
		return nil
	end
	p85:WarmSkins()
	if p85.muted or (p85.paused or p85.volume <= 0) then
		return false
	end
	local v92 = "skin_" .. v89 .. "_" .. p87
	local v93 = os.clock()
	if p87 == "impact" and v93 - (p85.last[v92] or -1) < 0.137 then
		return false
	end
	local v94
	if p87 == "hit" then
		v94 = false
	else
		v94 = p87 ~= "swing"
	end
	if v94 then
		p85.hunterMix.foregroundUntil = v93 + 0.24
	end
	if not p85.voices[p85.firstSkin].IsReady then
		return nil
	end
	local v95 = p87 == "charge" and (p86.awake and 1 or (v89 == "shadow" and 1.23 or 0.86)) or 1
	if p87 == "impact" then
		local v96 = p88 * 10
		v95 = math.floor(v96) % 4 * 0.055 + 0.94 or v95
	end
	local v97 = p85:Play(v92, v94, v95)
	if v97 then
		p85.gui:SetAttribute("LastSkinSound", v92)
		p85.gui:SetAttribute("Played_" .. v92, (p85.gui:GetAttribute("Played_" .. v92) or 0) + 1)
	end
	return v97
end
local v_u_98 = require(script.Parent.ResonanceBank)
local v_u_99 = require(script.Parent.BossV02)
function v_u_3.InitBattleBank(p100) -- name: InitBattleBank
	-- upvalues: (copy) v_u_98
	p100.trackVoices = {}
	p100.trackLast = {}
	for v101 = 1, 10 do
		local v102 = Instance.new("AudioPlayer")
		v102.Asset = v_u_98.asset
		v102.Name = "CombatAccent" .. v101
		v102.Volume = 0
		v102.Parent = p100.root
		local v103 = Instance.new("Wire")
		v103.SourceInstance = v102
		v103.TargetInstance = p100.master
		v103.Parent = p100.root
		local v104 = p100.trackVoices
		table.insert(v104, v102)
	end
end
function v_u_3.Accent(p105, p106, p107, p108, p109) -- name: Accent
	-- upvalues: (copy) v_u_98
	if p105.muted or (p105.paused or p105.volume <= 0) then
		return false
	end
	local v110 = v_u_98.cues[p106]
	if not v110 then
		return false
	end
	local v111 = os.clock()
	local v112 = p109 or 1
	if v111 - (p105.trackLast[p106] or -10) < (v112 >= 3 and 0.036 or 0.074) then
		return false
	end
	local v113 = nil
	local v114 = nil
	for _, v115 in ipairs(p105.trackVoices) do
		if not v115.IsReady then
			continue
		end
		if not v115.IsPlaying then
			v114 = v115
			break
		end
		if (v115:GetAttribute("Rank") or 0) > v112 or v113 and v115:GetAttribute("When") >= v113:GetAttribute("When") then
			continue
		end
		v113 = v115
	end
	local v116 = v114 or v113
	if v116 then
		p105.trackLast[p106] = v111
		v116:Stop()
		v116.PlaybackRegion = NumberRange.new(v110[1], v110[1] + v110[2])
		v116.TimePosition = v110[1]
		v116:SetAttribute("Rank", v112)
		v116:SetAttribute("When", v111)
		v116:SetAttribute("Gain", p107)
		v116:SetAttribute("ArtRate", p108)
		if v112 >= 3 then
			p105.hunterMix.foregroundUntil = v111 + 0.32
		end
		v116.PlaybackSpeed = p108
		v116.Volume = p107 * p105.volume * 0.1
		v116:Play()
		p105.gui:SetAttribute("LastAccent", p106)
		p105.gui:SetAttribute("AccentCount", (p105.gui:GetAttribute("AccentCount") or 0) + 1)
		return true
	elseif p105.trackVoices[1].IsReady or v112 < 2 then
		return false
	else
		return p105:Play(v112 >= 3 and "crit" or "swing", true)
	end
end
function v_u_3.UpdateBattleBank(p117, p118, p119) -- name: UpdateBattleBank
	local v120 = p117.trackVoices[1].IsReady
	if v120 ~= p117.bankReady then
		p117.bankReady = v120
		p117.gui:SetAttribute("CombatBankReady", v120)
	end
	if p119 or p117.ducked ~= (p118 < p117.hunterMix.foregroundUntil) then
		p117.ducked = p118 < p117.hunterMix.foregroundUntil
		for _, v121 in ipairs(p117.trackVoices) do
			if not (v121.IsPlaying or p119) then
				continue
			end
			v121.PlaybackSpeed = p117.paused and 0 or (v121:GetAttribute("ArtRate") or 1)
			v121.Volume = p117.muted and 0 or (v121:GetAttribute("Gain") or 0) * p117.volume * 0.1 * (p117.ducked and (v121:GetAttribute("Rank") or 1) == 1 and 0.42 or 1)
		end
	end
end
function v_u_3.new(p122, p123) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_7, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6, (copy) v_u_8, (ref) v_u_31
	local v124 = v_u_3
	local v_u_125 = setmetatable({
		["voices"] = nil,
		["muted"] = false,
		["last"] = nil,
		["volume"] = 8,
		["rate"] = 1,
		["played"] = 0,
		["missed"] = 0,
		["gui"] = nil,
		["voices"] = {},
		["last"] = {},
		["gui"] = p122
	}, v124)
	local v126 = Instance.new("Folder")
	v126.Name = p123 and "RiftHunters" or "ManhwaPixelAudio"
	v126.Parent = p123 and p123.root or v_u_1
	v_u_125.root = v126
	local v127
	if p123 then
		v127 = p123.master
		v_u_125.master = v127
	else
		local v128 = Instance.new("AudioDeviceOutput")
		v128.Name = "GameOutput"
		v128.Parent = v126
		v127 = Instance.new("AudioLimiter")
		v127.Name = "MasterLimiter"
		v127.MaxLevel = -2
		v127.Release = 0.105
		v127.Parent = v126
		v_u_125.master = v127
		local v129 = Instance.new("Wire")
		v129.SourceInstance = v127
		v129.TargetInstance = v128
		v129.Parent = v126
	end
	for v130 = 1, 24 do
		local v131 = Instance.new("AudioPlayer")
		v131.Name = "SfxVoice" .. v130
		v131.Asset = v130 <= 8 and "rbxassetid://70869379679947" or (v130 <= 12 and v_u_7.asset or v130 <= 16 and v_u_4.asset or (v130 <= 20 and v_u_5.asset or v_u_6.asset))
		v131.Volume = 0
		v131.Parent = v126
		local v132 = Instance.new("Wire")
		v132.SourceInstance = v131
		v132.TargetInstance = v127
		v132.Parent = v126
		local v133 = v_u_125.voices
		table.insert(v133, v131)
	end
	v_u_125.hunterMix = v_u_8.new(v126, v127)
	v_u_125:InitBattleBank()
	if p123 then
		return v_u_125
	end
	local function v135(p134) -- name: hook
		-- upvalues: (copy) v_u_125
		if p134:IsA("GuiButton") then
			p134.Activated:Connect(function()
				-- upvalues: (ref) v_u_125
				v_u_125:Play("click")
			end)
		end
	end
	for _, v136 in ipairs(p122:GetDescendants()) do
		if not v136:IsA("GuiButton") then
			continue
		end
		v136.Activated:Connect(function()
			-- upvalues: (copy) v_u_125
			v_u_125:Play("click")
		end)
	end
	v_u_125.connection = p122.DescendantAdded:Connect(v135)
	v_u_31 = v_u_125
	return v_u_125
end
function v_u_3.HeroSkill(p137, p138, p139, p140, p141) -- name: HeroSkill
	if p138 and p138.look then
		local v142 = p137:SkinCue(p138, p141 and "finish" or p139, p140)
		if v142 ~= nil then
			return v142
		end
	end
	return p137.hunterMix:Play(p137, p138, p139, p140, p141)
end
function v_u_3.ClearHeroSkills(p143) -- name: ClearHeroSkills
	-- upvalues: (copy) v_u_58
	p143.hunterMix:Clear()
	if p143.signalVoices then
		for _, v144 in ipairs(p143.signalVoices) do
			v144:Stop()
		end
	end
	for _, v145 in ipairs(p143.trackVoices) do
		v145:Stop()
	end
	local v146 = p143.trackLast
	table.clear(v146)
	if p143.duoVoices then
		for _, v147 in ipairs(p143.voices) do
			if v147.Asset ~= "rbxassetid://106175162556815" and v147.Asset ~= "rbxassetid://96647563408399" then
				continue
			end
			v147:Stop()
		end
	end
	if p143.firstSkin then
		for v148 = p143.firstSkin, #p143.voices do
			p143.voices[v148]:Stop()
		end
		for v149 in pairs(v_u_58) do
			p143.last["skin_" .. v149] = nil
		end
	end
end
local function v_u_156(p150, p151) -- name: signatureVoice
	-- upvalues: (copy) v_u_7
	local v152 = nil
	local v153 = nil
	local v154 = nil
	for _, v155 in ipairs(p150) do
		if v155.Asset ~= v_u_7.asset or not v155.IsReady then
			continue
		end
		if v155.IsPlaying then
			if v155:GetAttribute("OrdinaryHit") then
				if v152 and v155:GetAttribute("StartedAt") >= v152:GetAttribute("StartedAt") then
					continue
				end
				v152 = v155
			else
				if v153 and v155:GetAttribute("StartedAt") >= v153:GetAttribute("StartedAt") then
					continue
				end
				v153 = v155
			end
		else
			v154 = v154 or v155
		end
	end
	if v154 then
		v153 = v154
	elseif v152 then
		v153 = v152
	elseif p151 or not v153 then
		v153 = nil
	end
	return v153
end
function v_u_3.Play(p157, p158, p159, p160) -- name: Play
	-- upvalues: (copy) v_u_7, (copy) v_u_9, (copy) v_u_2, (copy) v_u_4, (copy) v_u_37, (copy) v_u_156, (copy) v_u_30, (copy) v_u_5, (copy) v_u_6, (copy) v_u_29
	local v161 = v_u_7.cues
	local v162
	if p158 == "hit" then
		v162 = "hit" .. (p157.hitIndex or 0) % 3 + 1 or p158
	else
		v162 = p158
	end
	local v163 = v161[v162]
	local v164 = v_u_9[p158] or v_u_2[p158]
	if not v164 then
		if v163 then
			v164 = v_u_2[v163[4]]
		else
			v164 = v163
		end
	end
	local v165 = not v_u_9[p158]
	if v165 then
		v165 = v_u_4.cues[p158]
	end
	if p157.muted or p157.volume <= 0 then
		return false
	end
	if v165 then
		p157.ultTake = (p157.ultTake or 0) + 1
		local v166 = v165[(p157.ultTake - 1) % #v165 + 1]
		v164 = {
			v166[1],
			v166[2],
			["asset"] = v_u_4.asset,
			["gain"] = 0.25,
			["rate"] = p158 == "ult_blade" and 1.18 or 1
		}
	end
	if not v164 then
		return false
	end
	if v_u_37[p158] then
		p157.take = (p157.take or 0) + 1
		local v167 = v_u_37[p158]
		local v168 = v167[(p157.take - 1) % #v167 + 1]
		v164 = {
			v168[1],
			v168[2],
			["asset"] = "rbxassetid://70869379679947",
			["gain"] = p158 == "heal" and 0.16 or (p158 == "crit" and 0.36 or 0.24)
		}
	end
	local v169 = os.clock()
	if v169 - (p157.last[p158] or -1) < (p158 == "heal" and 0.22 or (p158 == "hit" and 0.055 or 0.035)) then
		return false
	end
	p157.last[p158] = v169
	local v170 = v164.asset or "rbxassetid://70869379679947"
	local v171
	if v163 then
		local v172 = v_u_156
		local v173 = p157.voices
		local v174 = v_u_30[p158]
		if v174 then
			v174 = not p159
		end
		v171 = v172(v173, v174)
		if v171 then
			if p158 == "hit" then
				p157.hitIndex = (p157.hitIndex or 0) + 1
			end
			v164 = {
				v163[1],
				v163[2],
				["asset"] = v_u_7.asset,
				["gain"] = v163[3]
			}
			v170 = v_u_7.asset
		elseif p157.voices[9].IsReady and v_u_30[p158] then
			return false
		end
	else
		v171 = nil
	end
	if not v171 then
		for _, v175 in ipairs(p157.voices) do
			if v175.Asset ~= v170 or not v175.IsReady then
				continue
			end
			if not v175.IsPlaying then
				v171 = v175
				break
			end
			if v171 and v175:GetAttribute("StartedAt") >= v171:GetAttribute("StartedAt") then
				continue
			end
			v171 = v175
		end
	end
	if not v171 and v_u_37[p158] then
		v164 = v_u_2[p158]
		for _, v176 in ipairs(p157.voices) do
			if v176.Asset ~= "rbxassetid://70869379679947" or not v176.IsReady then
				continue
			end
			if not v176.IsPlaying then
				v171 = v176
				break
			end
			v171 = v176
		end
	end
	if not v171 and v165 then
		v164 = v_u_2[p158 == "ult_healer" and "heal" or (p158 == "ult_squire" and "shield" or "special")]
		for _, v177 in ipairs(p157.voices) do
			if v177.Asset ~= "rbxassetid://70869379679947" or not v177.IsReady then
				continue
			end
			v171 = v177
		end
	end
	if not v171 and (v_u_5.cues[p158] or v_u_6.cues[p158]) then
		v164 = v_u_2[p158:find("contact") and "hit" or "special"]
		for _, v178 in ipairs(p157.voices) do
			if v178.Asset ~= "rbxassetid://70869379679947" or not v178.IsReady then
				continue
			end
			if not v178.IsPlaying then
				v171 = v178
				break
			end
			v171 = v178
		end
	end
	if not v171 then
		p157.missed = p157.missed + 1
		p157.gui:SetAttribute("AudioMissed", p157.missed)
		return false
	end
	local v179 = p158:sub(1, 5) == "raid_"
	if v179 then
		if p157.raidVoice and (p157.raidVoice ~= v171 and p157.raidVoice:GetAttribute("RaidCue")) then
			p157.raidVoice:Stop()
		end
		p157.raidVoice = v171
	end
	v171:SetAttribute("RaidCue", v179)
	local v180 = "OrdinaryHit"
	local v181
	if v_u_30[p158] == true then
		v181 = not p159
	else
		v181 = false
	end
	v171:SetAttribute(v180, v181)
	v171:Stop()
	v171.PlaybackRegion = NumberRange.new(v164[1], v164[1] + v164[2])
	v171.TimePosition = v164[1]
	local v182 = v164.gain or (p158 == "click" and 0.16 or (p158 == "hit" and 0.16 or (p158 == "heal" and 0.13 or 0.29)))
	v171:SetAttribute("Gain", v182)
	v171:SetAttribute("CombatCue", (v_u_29[p158] == true or (p158:sub(1, 7) == "finish_" or (p158 == "trial_thunder" or (p158:sub(1, 8) == "contact_" or p158:sub(1, 4) == "ult_")))) and true or p158 == "revive_regressor")
	v171:SetAttribute("CueRate", p160 or (v164.rate or 1))
	v171:SetAttribute("StartedAt", v169)
	local v183 = v171:GetAttribute("OrdinaryHit") and v169 < p157.hunterMix.foregroundUntil and 0.5 or 1
	v171.Volume = v182 * p157.volume / 10 * v183
	v171.PlaybackSpeed = v171:GetAttribute("CombatCue") and (p157.paused and 0 or (p157.rate * (p160 or (v164.rate or 1)) or 1)) or 1
	v171:Play()
	if p158:sub(1, 4) == "ult_" or (p158:sub(1, 8) == "contact_" or p158 == "revive_regressor") then
		p157.gui:SetAttribute("Played_" .. p158, (p157.gui:GetAttribute("Played_" .. p158) or 0) + 1)
	end
	p157.played = p157.played + 1
	p157.gui:SetAttribute("AudioPlayed", p157.played)
	return true
end
function v_u_3.Ready(p184) -- name: Ready
	for _, v185 in ipairs(p184.voices) do
		if not v185.IsReady then
			continue
		end
		return true
	end
	return false
end
function v_u_3.Update(p186, _, p187, p188) -- name: Update
	-- upvalues: (copy) v_u_99
	p186.rate = 1
	p186.paused = p187
	p186.volume = p188 or 8
	local v189 = p186.gui
	local v190 = "PrestigeAudioReady"
	local v191
	if p186.voices[17] then
		v191 = p186.voices[17].IsReady or false
	else
		v191 = false
	end
	v189:SetAttribute(v190, v191)
	local v192 = os.clock()
	local v193 = (p186.wasPaused ~= p187 or p186.wasMuted ~= p186.muted) and true or p186.prevVolume ~= p186.volume
	p186.wasPaused = p187
	p186.wasMuted = p186.muted
	p186.prevVolume = p186.volume
	for _, v194 in ipairs(p186.voices) do
		if not (v193 or v194.IsPlaying) then
			continue
		end
		v194.PlaybackSpeed = v194:GetAttribute("CombatCue") and (p187 and 0 or (p186.rate * (v194:GetAttribute("CueRate") or 1) or 1)) or 1
		local v195 = v194:GetAttribute("OrdinaryHit") and v192 < p186.hunterMix.foregroundUntil and 0.5 or 1
		v194.Volume = p186.muted and 0 or (v194:GetAttribute("Gain") or 0.2) * p186.volume / 10 * v195
	end
	p186.hunterMix:Update(p186)
	p186:UpdateBattleBank(v192, v193)
	v_u_99.updateAudio(p186)
end
function v_u_3.Destroy(p196) -- name: Destroy
	-- upvalues: (ref) v_u_31
	if p196.connection then
		p196.connection:Disconnect()
	end
	if p196.root then
		p196.root:Destroy()
	end
	if v_u_31 == p196 then
		v_u_31 = nil
	end
end
function v_u_3.Ui(p197) -- name: Ui
	-- upvalues: (ref) v_u_31
	if v_u_31 then
		v_u_31:Play(p197 or "click")
	end
end
return v_u_3
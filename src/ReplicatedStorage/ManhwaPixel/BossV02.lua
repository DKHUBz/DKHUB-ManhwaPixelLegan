-- Path : ReplicatedStorage.ManhwaPixel.BossV02
local v_u_1 = require(script.Parent.BossAct)
local v_u_2 = require(script.Parent.BossV02Frames)
local v_u_3 = require(script.Parent.BossV02Audio)
local v_u_4 = {}
local v_u_5 = { "rbxassetid://79762577188810", "rbxassetid://72035896905558" }
local v_u_6 = {
	["draw"] = 1,
	["slam"] = 2,
	["paw"] = 3,
	["chant"] = 4,
	["root"] = 5,
	["ram"] = 6,
	["bite"] = 7,
	["prism"] = 8,
	["regent"] = 9,
	["dive"] = 10,
	["bell"] = 11,
	["sickle"] = 12,
	["hydra"] = 13,
	["spore"] = 14,
	["pincer"] = 15,
	["frost"] = 16,
	["moon"] = 17
}
local v_u_7 = {
	["slam"] = true,
	["ram"] = true,
	["root"] = true
}
local v_u_8 = {
	["chant"] = { 91, 129 },
	["hydra"] = { 91, 120 },
	["moon"] = { 91, 120 },
	["bell"] = { 91, 120 }
}
local function v_u_13(p9, p10, p11) -- name: create
	-- upvalues: (copy) v_u_5
	local v12 = Instance.new("ImageLabel")
	v12.Name = p11 == 1 and "GuardianChargeV02" or "GuardianStrikeV02"
	v12.BackgroundTransparency = 1
	v12.BorderSizePixel = 0
	v12.Visible = false
	v12.Size = UDim2.fromOffset(1, 1)
	v12.ResampleMode = Enum.ResamplerMode.Pixelated
	v12.Image = v_u_5[p10]
	v12.ZIndex = p11 == 1 and 153 or 156
	v12.Parent = p9
	return v12
end
function v_u_4.warm(p14) -- name: warm
	-- upvalues: (copy) v_u_13
	if not p14.pixelSheets then
		local v_u_15 = {}
		for v16 = 1, 2 do
			local v17 = v_u_13(p14.parent, 1, v16)
			table.insert(v_u_15, v17)
			local v18 = v_u_13(p14.parent, 2, v16)
			table.insert(v_u_15, v18)
		end
		p14.pixelSheets = v_u_15
		task.spawn(function()
			-- upvalues: (copy) v_u_15
			local function v19()
				-- upvalues: (ref) v_u_15
				game:GetService("ContentProvider"):PreloadAsync(v_u_15)
			end
			pcall(v19)
		end)
	end
end
function v_u_4.hide(p20) -- name: hide
	if p20.pixelSheets then
		for _, v21 in ipairs(p20.pixelSheets) do
			if not v21.Visible then
				continue
			end
			v21.Visible = false
		end
	end
end
function v_u_4.destroy(p22) -- name: destroy
	if p22.pixelSheets then
		for _, v23 in ipairs(p22.pixelSheets) do
			v23:Destroy()
		end
	end
	p22.pixelSheets = nil
end
local function v_u_46(p24, p25, p26, p27, p28, p29, p30, p31, p32) -- name: draw
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_2
	local v33 = v_u_6[p25]
	if not v33 or p32 <= 0.025 then
		return
	end
	v_u_4.warm(p24)
	local v34 = v_u_2[v33][p26]
	local v35 = v34[1]
	for v36 = 2, #v34 do
		if p27 < v34[v36][10] then
			break
		end
		v35 = v34[v36]
	end
	local v37 = p24.pixelSheets[(p26 == 1 and 0 or 2) + v35[1]]
	v37.ImageRectOffset = Vector2.new(v35[2], v35[3])
	v37.ImageRectSize = Vector2.new(v35[4], v35[5])
	local v38 = UDim2.fromOffset
	local v39 = v35[8] * p30
	local v40 = math.round(v39)
	local v41 = v35[9] * p31
	v37.Size = v38(v40, (math.round(v41)))
	local v42 = UDim2.fromOffset
	local v43 = p28 + v35[6] * p30
	local v44 = math.round(v43)
	local v45 = p29 + v35[7] * p31
	v37.Position = v42(v44, (math.round(v45)))
	v37.ImageTransparency = 1 - math.clamp(p32, 0, 1)
	v37.Visible = true
end
function v_u_4.charge(p47, p48, p49, p50, p51) -- name: charge
	-- upvalues: (copy) v_u_46
	local v52 = p48.guard[1]
	local v53 = (p48.big and 3.75 or 1.74) * (p47.small and 0.9 or 1)
	local v54 = p51 * 4
	local v55 = (1 - p51) * 5
	local v56 = math.min(1, v54, v55) * (p48.big and 1 or 0.74)
	local v57 = v_u_46
	local v58 = (p51 - 0.14) / 0.58
	v57(p47, v52, 1, math.clamp(v58, 0, 1) * 8 + -12, p49, p50, v53, v53, v56)
end
function v_u_4.strike(p59, p60, p61) -- name: strike
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_46
	local v62 = p60.m[1]
	local v63 = p60.big
	local v64 = (v62 == "draw" or (v62 == "paw" or (v62 == "bite" or (v62 == "regent" or v62 == "pincer")))) and true or v62 == "frost"
	local v65 = (p61 - p60.at) / p60.span
	local v66 = math.clamp(v65, 0, 1)
	local v67 = v66 * (v63 and (v64 and 17 or 20) or 12)
	local v68 = (p60.min + p60.max) * 0.5
	local v69 = (p60.yMin + p60.yMax) * 0.5
	local v70 = 3.75 * (p60.hard and v63 and 1.035 or 1)
	if v_u_7[v62] then
		v69 = v69 + (v63 and 64 or 57)
	end
	local v71 = v_u_8[v62]
	local v72
	if v71 then
		local v73 = (p60.x - v68) / (v71[v63 and 2 or 1] * 1.5)
		v72 = math.clamp(v73, 0.95, 6.2)
		local v74 = (p60.y - v69) * 0.5
		v69 = v69 + math.clamp(v74, -25, 25)
	elseif v63 and p60.max > p60.min then
		local v75 = (p60.max - p60.min) / 333
		v72 = v70 * math.clamp(v75, 0.8, 1.15)
	else
		v72 = v70
	end
	local v76 = v_u_46
	local v77 = (1 - v66) * 5
	v76(p59, v62, v63 and 3 or 2, v67, v68, v69, v72, v70, math.min(1, v77) * (p59.small and 0.88 or 1))
end
function v_u_4.audioWarm(p78) -- name: audioWarm
	if p78 and (p78.master and not p78.guardVoices) then
		p78.guardVoices = {}
		for v79 = 1, 2 do
			local v80 = Instance.new("AudioPlayer")
			v80.Name = v79 == 1 and "GuardianDrawV02" or "GuardianImpactV02"
			v80.Asset = "rbxassetid://109835323907511"
			v80.Volume = 0
			v80.Parent = p78.root
			local v81 = Instance.new("Wire")
			v81.SourceInstance = v80
			v81.TargetInstance = p78.master
			v81.Parent = p78.root
			p78.guardVoices[v79] = v80
		end
	end
end
function v_u_4.updateAudio(p82) -- name: updateAudio
	if p82.guardVoices then
		for _, v83 in ipairs(p82.guardVoices) do
			if not (v83.IsPlaying or v83:GetAttribute("Held")) then
				continue
			end
			if p82.muted or p82.volume <= 0 then
				v83:Stop()
				v83:SetAttribute("Held", nil)
			else
				if p82.paused and v83.IsPlaying then
					v83:SetAttribute("Held", v83.TimePosition)
					v83:Stop()
				elseif not p82.paused and v83:GetAttribute("Held") then
					v83.TimePosition = v83:GetAttribute("Held")
					v83:SetAttribute("Held", nil)
					v83:Play()
				end
				v83.Volume = (v83:GetAttribute("Gain") or 0) * p82.volume * 0.1
			end
		end
	end
end
function v_u_4.stopAudio(p84) -- name: stopAudio
	if p84 and p84.guardVoices then
		for _, v85 in ipairs(p84.guardVoices) do
			v85:Stop()
			v85:SetAttribute("Held", nil)
		end
	end
end
function v_u_4.audio(p86, p87, p88, p89, p90, p91) -- name: audio
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_6, (copy) v_u_3
	local v92 = p86.c
	local v93
	if v92 then
		v93 = v92.b
	else
		v93 = v92
	end
	if not v93 then
		return false
	end
	local v94 = v_u_1.get(p87, v93.mode, v93.diff)
	if not v94 then
		return false
	end
	local v95 = v92.audio
	if not v95 or (v92.p.settings.sfx == false or (v95.muted or (v95.paused or v95.volume <= 0))) then
		return true
	end
	v_u_4.audioWarm(v95)
	if not v95.guardVoices then
		return false
	end
	local v96 = v_u_6[v94[1]]
	if v93.mode == "dungeon" and v93.diff == 2 then
		v96 = v96 + 4
	end
	local v97, v98, v99, v100
	if not p90 then
		p86.guardAudioCue = {
			["id"] = p87.id,
			["big"] = p89 == true,
			["at"] = p88 + (p91 or 0.32)
		}
		v103 = (p89 and 3 or 1) + (p90 and 1 or 0)
		v104 = v_u_3[v96][v103]
		v105 = v95.guardVoices[p90 and 2 or 1]
		if not v105.IsReady then
			return false
		end
		if p90 then
			v97 = v95.guardVoices[1]
			v97:Stop()
			v97:SetAttribute("Held", nil)
		end
		v106 = v93.speed or 1
		v107 = math.clamp(v106, 1, 3)
		v108 = p90 and (v107 - 1) * 0.085 + 1
		if not v108 then
			v98 = v104[2] * v107
			v99 = p91 or v104[2]
			v100 = v98 / math.max(0.1, v99)
			v108 = math.clamp(v100, 1, 2.3)
		end
		v109 = (p89 and 0.68 or 0.49) * v104[3]
		if not p90 then
			v109 = v109 * 0.85
		end
		v105:Stop()
		v105:SetAttribute("Held", nil)
		v105:SetAttribute("Gain", v109)
		v105.PlaybackRegion = NumberRange.new(v104[1], v104[1] + v104[2])
		v105.TimePosition = v104[1]
		v105.PlaybackSpeed = v108
		v105.Volume = v109 * v95.volume * 0.1
		v105:Play()
		return true
	end
	local v101 = p86.guardAudioCue
	if not v101 or v101.id ~= p87.id or v101.big ~= (p89 == true) then
		return true
	end
	local v102 = v101.at - p88
	if math.abs(v102) >= 0.095 then
		return true
	end
	p86.guardAudioCue = nil
	local v103 = (p89 and 3 or 1) + (p90 and 1 or 0)
	local v104 = v_u_3[v96][v103]
	local v105 = v95.guardVoices[p90 and 2 or 1]
	if not v105.IsReady then
		return false
	end
	if p90 then
		v97 = v95.guardVoices[1]
		v97:Stop()
		v97:SetAttribute("Held", nil)
	end
	local v106 = v93.speed or 1
	local v107 = math.clamp(v106, 1, 3)
	local v108 = p90 and (v107 - 1) * 0.085 + 1
	if not v108 then
		v98 = v104[2] * v107
		v99 = p91 or v104[2]
		v100 = v98 / math.max(0.1, v99)
		v108 = math.clamp(v100, 1, 2.3)
	end
	local v109 = (p89 and 0.68 or 0.49) * v104[3]
	if not p90 then
		v109 = v109 * 0.85
	end
	v105:Stop()
	v105:SetAttribute("Held", nil)
	v105:SetAttribute("Gain", v109)
	v105.PlaybackRegion = NumberRange.new(v104[1], v104[1] + v104[2])
	v105.TimePosition = v104[1]
	v105.PlaybackSpeed = v108
	v105.Volume = v109 * v95.volume * 0.1
	v105:Play()
	return true
end
return v_u_4
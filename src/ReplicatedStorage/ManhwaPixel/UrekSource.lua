-- Path : ReplicatedStorage.ManhwaPixel.UrekSource
local v_u_1 = require(script.Parent.RoseFX)
local v2 = {}
local v_u_3 = game:GetService("ContentProvider")
local v_u_4 = require(script.Parent.SheetQueue)
local v_u_5 = {
	{
		"rbxassetid://87291210778271",
		"rbxassetid://98147804551384",
		0.73,
		445,
		0.36,
		18
	},
	{
		"rbxassetid://118569466914628",
		"rbxassetid://80673129646272",
		1.36,
		451,
		0.6,
		16
	},
	{
		"rbxassetid://124663375064883",
		"rbxassetid://111820191778099",
		0.8,
		433,
		0.4,
		18
	},
	{
		"rbxassetid://82099460534042",
		"rbxassetid://128124365620008",
		1.6,
		449,
		0.74,
		17
	}
}
local function v_u_10(p6) -- name: discard
	if p6.active then
		local v7 = p6.active
		v7.Position = UDim2.fromOffset(1, 1)
		v7.Size = UDim2.fromOffset(1, 1)
		v7.ImageTransparency = 0.999
		p6.active = nil
	end
	if p6.playing then
		p6.voice:Stop()
		p6.playing = nil
	end
	p6.at = nil
	for _, v8 in pairs(p6.pages) do
		for _, v9 in ipairs(v8) do
			v9:Destroy()
		end
	end
	if p6.voice then
		p6.voice:Destroy()
	end
end
local function v_u_23(p11, p12) -- name: load
	-- upvalues: (copy) v_u_10, (copy) v_u_4, (copy) v_u_5
	p11.urekTracks = p11.urekTracks or {}
	local v13 = p11.urekTracks[p12.id]
	if v13 and v13.awake == p12.awake then
		return v13
	end
	if v13 then
		v_u_10(v13)
	end
	local v14 = {
		["pages"] = {},
		["awake"] = p12.awake
	}
	p11.urekTracks[p12.id] = v14
	local v15 = p12.awake and 3 or 1
	for v16 = v15, v15 + 1 do
		local v17 = {}
		for v18 = 1, 2 do
			local v19 = Instance.new("ImageLabel")
			v19.Name = "Urek_" .. p12.id .. "_" .. v16 .. "_" .. v18
			v19.BackgroundTransparency = 1
			v19.AnchorPoint = Vector2.new(0.5, 0.5)
			v19.ResampleMode = Enum.ResamplerMode.Pixelated
			v19.ImageRectSize = Vector2.new(320, 166)
			v19.ImageRectOffset = Vector2.new(2, 2)
			v19.ZIndex = 61
			v19.Position = UDim2.fromOffset(1, 1)
			v19.Size = UDim2.fromOffset(1, 1)
			v19.ImageTransparency = 0.999
			v19.Parent = p11.effects
			v17[v18] = v19
			v_u_4.Add(v19, v_u_5[v16][v18], v16 == v15)
		end
		v14.pages[v16] = v17
	end
	local v20 = p11.c.audio
	if v20 and (v20.root and v20.master) then
		local v21 = Instance.new("AudioPlayer")
		v21.Name = "UrekVoice_" .. p12.id
		v21.Volume = 0
		v21.Asset = "rbxassetid://85879759293267"
		v21.Parent = v20.root
		local v22 = Instance.new("Wire")
		v22.SourceInstance = v21
		v22.TargetInstance = v20.master
		v22.Parent = v21
		v14.voice = v21
	end
	return v14
end
function v2.Warm(p24) -- name: Warm
	-- upvalues: (copy) v_u_10, (copy) v_u_23
	if p24.urekTracks then
		for v25, v26 in pairs(p24.urekTracks) do
			local v27 = p24.unitMap[v25]
			local v28 = v27 and (v27.key == "urek" and not (v27.copiedKey or v27.look))
			if v28 then
				v28 = not v27.summoned
			end
			if v28 then
				continue
			end
			v_u_10(v26)
			p24.urekTracks[v25] = nil
		end
	end
	for _, v29 in pairs(p24.unitMap) do
		local v30 = v29 and (v29.key == "urek" and not (v29.copiedKey or v29.look))
		if v30 then
			v30 = not v29.summoned
		end
		if not v30 then
			continue
		end
		v_u_23(p24, v29)
	end
end
local function v_u_36(p31, p32) -- name: linked
	-- upvalues: (copy) v_u_1
	local v33, v34 = v_u_1.Claim(p31, p32, p31.clock)
	if v33 or v34 then
		return true
	end
	if not p31.towerTracks then
		return false
	end
	for _, v35 in pairs(p31.towerTracks) do
		if not v35.active or v35.partner ~= p32 and v35.lead ~= p32 then
			continue
		end
		return true
	end
	return false
end
function v2.Begin(p37, p38, p39, p40, p41) -- name: Begin
	-- upvalues: (copy) v_u_23, (copy) v_u_5, (copy) v_u_36, (copy) v_u_3
	local v42 = p38 and (p38.key == "urek" and not (p38.copiedKey or p38.look))
	if v42 then
		v42 = not p38.summoned
	end
	if not (v42 and (p39 and p37.unitMap[p39])) then
		return false, false
	end
	local v43 = v_u_23(p37, p38)
	local v44 = (p38.awake and 3 or 1) + (p41 and 1 or 0)
	local v45 = p37.c.p.settings
	local v46 = v43.pages[v44]
	local v47 = p37.clock - p40
	local v48 = math.max(0, v47)
	local v49 = v_u_5[v44][3]
	if v49 <= v48 or v43.at and p40 < v43.at then
		return false, false
	end
	if v_u_36(p37, p38.id) then
		if v43.active then
			local v50 = v43.active
			v50.Position = UDim2.fromOffset(1, 1)
			v50.Size = UDim2.fromOffset(1, 1)
			v50.ImageTransparency = 0.999
			v43.active = nil
		end
		if v43.playing then
			v43.voice:Stop()
			v43.playing = nil
		end
		v43.at = nil
		return true, true
	end
	if v43.active then
		local v51 = v43.active
		v51.Position = UDim2.fromOffset(1, 1)
		v51.Size = UDim2.fromOffset(1, 1)
		v51.ImageTransparency = 0.999
		v43.active = nil
	end
	if v43.playing then
		v43.voice:Stop()
		v43.playing = nil
	end
	v43.at = nil
	v43.at = p40
	v43.index = v44
	v43.duration = v49
	v43.target = p39
	local v52, v53 = p37:Point(p39, true)
	v43.x = v52
	v43.y = v53
	v43.flip = p38.side == 2
	local v54 = v45.fx
	if v54 then
		local v55 = v46[1]
		if v55.Image == "" then
			v54 = false
		else
			v54 = v55.IsLoaded or v_u_3:GetAssetFetchStatus(v55.Image) == Enum.AssetFetchStatus.Success
		end
		if v54 then
			local v56 = v46[2]
			if v56.Image == "" then
				v54 = false
			else
				v54 = v56.IsLoaded or v_u_3:GetAssetFetchStatus(v56.Image) == Enum.AssetFetchStatus.Success
			end
		end
	end
	v43.visual = v54
	local v57 = v43.voice
	if v57 and (v57.IsReady and (v45.sfx ~= false and v48 < v49 - 0.05)) then
		local v58 = (v44 - 1) * 2
		v57:Stop()
		v57.PlaybackRegion = NumberRange.new(v58, v58 + v49)
		v57.TimePosition = v58 + v48
		local v59 = p37.c.p.settings
		local v60 = p37.packet
		local v61 = v43.voice
		v61.Volume = (v59.sfxVolume or 8) * 0.038
		local v62
		if v60 and v60.paused then
			v62 = 0
		else
			local v63 = v60 and v60.speed or 1
			v62 = math.clamp(v63, 0.5, 3)
		end
		v61.PlaybackSpeed = v62
		v57:Play()
		v43.playing = true
	end
	return v43.visual == true, v43.playing == true
end
function v2.Contact(p64, p65, p66) -- name: Contact
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v67, v68 = v_u_1.Claim(p64, p65.id, p66)
	if v67 or v68 then
		return v67, v68
	end
	local v69 = p64.urekTracks
	if v69 then
		v69 = p64.urekTracks[p65.id]
	end
	if v69 and (v69.at and v69.index % 2 == 1) then
		local v70 = p66 - v69.at - v_u_5[v69.index][5]
		if math.abs(v70) <= 0.14 then
			return v69.visual == true, v69.playing == true
		end
	end
	return false, false
end
function v2.Update(p71, p72, p73) -- name: Update
	-- upvalues: (copy) v_u_36, (copy) v_u_5
	if not p71.urekTracks then
		return
	end
	for v74, v75 in pairs(p71.urekTracks) do
		if not v75.at then
			continue
		end
		local v76 = p71.unitMap[v74]
		local v77 = p72 - v75.at
		local v78 = v77 / v75.duration
		local v79 = math.max(0, v78)
		local v80
		if v_u_36(p71, v74) then
			if v75.active then
				v80 = v75.active
				v80.Position = UDim2.fromOffset(1, 1)
				v80.Size = UDim2.fromOffset(1, 1)
				v80.ImageTransparency = 0.999
				v75.active = nil
			end
			if v75.playing then
				v75.voice:Stop()
				v75.playing = nil
			end
			v75.at = nil
		else
			local v81 = v76 and (v76.key == "urek" and not (v76.copiedKey or v76.look))
			if v81 then
				v81 = not v76.summoned
			end
			if v81 and (v75.awake == v76.awake and (v76.hp > 0 and (v79 < 1 and (v77 >= -0.05 and (not p71.packet or (not p71.packet.done or p71.packet.time + 1.199 > p72)))))) then
				if v75.playing then
					if p71.c.p.settings.sfx == false then
						v75.voice:Stop()
						v75.playing = nil
					else
						local v82 = p71.c.p.settings
						local v83 = p71.packet
						local v84 = v75.voice
						v84.Volume = (v82.sfxVolume or 8) * 0.038
						local v85
						if v83 and v83.paused then
							v85 = 0
						else
							local v86 = v83 and v83.speed or 1
							v85 = math.clamp(v86, 0.5, 3)
						end
						v84.PlaybackSpeed = v85
					end
				end
				if not p73 then
					v75.visual = false
					if v75.active then
						local v87 = v75.active
						v87.Position = UDim2.fromOffset(1, 1)
						v87.Size = UDim2.fromOffset(1, 1)
						v87.ImageTransparency = 0.999
						v75.active = nil
					end
				end
				if not v75.visual then
					continue
				end
				local v88 = v_u_5[v75.index]
				local v89 = v88[5]
				local v90 = v88[6]
				local v91
				if v77 < v89 then
					local v92 = v77 / v89 * v90
					local v93 = math.floor(v92)
					local v94 = v90 - 1
					v91 = math.clamp(v93, 0, v94)
				else
					local v95 = (v77 - v89) / (v75.duration - v89) * (36 - v90)
					local v96 = v90 + math.floor(v95)
					v91 = math.min(35, v96)
				end
				local v97 = v75.pages[v75.index][v91 < 18 and 1 or 2]
				if v75.active ~= v97 then
					if v75.active then
						local v98 = v75.active
						v98.Position = UDim2.fromOffset(1, 1)
						v98.Size = UDim2.fromOffset(1, 1)
						v98.ImageTransparency = 0.999
					end
					v75.active = v97
				end
				local v99 = v75.flip and -1 or 1
				local v100 = (p71.c.designWidth or 1280) * 0.68
				local v101 = p71.reducedLayers and 692 or 814
				local v102 = math.min(v100, v101)
				local v103 = v102 * 166 / 320
				local v104 = p71.unitMap[v75.target]
				if v104 and v104.hp > 0 then
					local v105, v106 = p71:Point(v75.target, true)
					v75.x = v105
					v75.y = v106
				end
				local v107 = v75.x - v99 * v102 * (v_u_5[v75.index][4] - 320) / 640
				local v108 = v75.y - v103 * 91 / 332
				v97.Position = UDim2.fromOffset(v107, v108)
				v97.Size = UDim2.fromOffset(v102, v103)
				v97.ImageRectSize = Vector2.new(v99 * 320, 166)
				local v109 = Vector2.new
				local v110 = v91 % 3 * 324 + 2 + (v75.flip and 320 or 0)
				local v111 = v91 % 18 / 3
				v97.ImageRectOffset = v109(v110, math.floor(v111) * 170 + 2)
				local v112 = (1 - v79) * 10
				local v113 = math.min(1, v112)
				v97.ImageTransparency = 1 - v113 * (p71.reducedLayers and 0.9 or 1)
				local v114 = p71.views[v74]
				if not v114 or (v114.deadAt or v113 <= 0.38) then
					continue
				end
				v114.frame.Visible = false
				v114.shadow.Visible = false
				local v115 = p71.prestige and p71.prestige.idles
				if v115 then
					v115 = p71.prestige.idles[v74]
				end
				if not v115 then
					continue
				end
				v115.Visible = false
			else
				if v75.active then
					v80 = v75.active
					v80.Position = UDim2.fromOffset(1, 1)
					v80.Size = UDim2.fromOffset(1, 1)
					v80.ImageTransparency = 0.999
					v75.active = nil
				end
				if v75.playing then
					v75.voice:Stop()
					v75.playing = nil
				end
				v75.at = nil
			end
		end
	end
end
function v2.Clear(p116) -- name: Clear
	-- upvalues: (copy) v_u_10
	if p116.urekTracks then
		for _, v117 in pairs(p116.urekTracks) do
			v_u_10(v117)
		end
		p116.urekTracks = nil
	end
end
return v2
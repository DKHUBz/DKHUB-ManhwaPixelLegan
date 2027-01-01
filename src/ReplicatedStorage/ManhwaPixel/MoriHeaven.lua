-- Path : ReplicatedStorage.ManhwaPixel.MoriHeaven
local v1 = {}
local v_u_2 = game:GetService("ContentProvider")
local v_u_3 = require(script.Parent.SheetQueue)
local v_u_4 = {
	{
		"rbxassetid://139314134802263",
		"rbxassetid://109716550995922",
		0.79,
		396
	},
	{
		"rbxassetid://73734371239990",
		"rbxassetid://81817701597207",
		1.48,
		409
	},
	{
		"rbxassetid://84799392405887",
		"rbxassetid://96666742641436",
		0.79,
		391
	},
	{
		"rbxassetid://75945952426656",
		"rbxassetid://101319971860963",
		1.78,
		427
	}
}
local function v_u_9(p5) -- name: discard
	if p5.active then
		local v6 = p5.active
		v6.Position = UDim2.fromOffset(1, 1)
		v6.Size = UDim2.fromOffset(1, 1)
		v6.ImageTransparency = 0.999
		p5.active = nil
	end
	if p5.playing then
		p5.voice:Stop()
		p5.playing = nil
	end
	p5.at = nil
	for _, v7 in pairs(p5.pages) do
		for _, v8 in ipairs(v7) do
			v8:Destroy()
		end
	end
	if p5.voice then
		p5.voice:Destroy()
	end
end
local function v_u_22(p10, p11) -- name: load
	-- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_4
	p10.moriTracks = p10.moriTracks or {}
	local v12 = p10.moriTracks[p11.id]
	if v12 and v12.awake == p11.awake then
		return v12
	end
	if v12 then
		v_u_9(v12)
	end
	local v13 = {
		["pages"] = {},
		["awake"] = p11.awake
	}
	p10.moriTracks[p11.id] = v13
	local v14 = p11.awake and 3 or 1
	for v15 = v14, v14 + 1 do
		local v16 = {}
		for v17 = 1, 2 do
			local v18 = Instance.new("ImageLabel")
			v18.Name = "Mori_" .. p11.id .. "_" .. v15 .. "_" .. v17
			v18.BackgroundTransparency = 1
			v18.AnchorPoint = Vector2.new(0.5, 0.5)
			v18.ResampleMode = Enum.ResamplerMode.Pixelated
			v18.ImageRectSize = Vector2.new(336, 166)
			v18.ImageRectOffset = Vector2.new(2, 2)
			v18.ZIndex = 61
			v18.Position = UDim2.fromOffset(1, 1)
			v18.Size = UDim2.fromOffset(1, 1)
			v18.ImageTransparency = 0.999
			v18.Parent = p10.effects
			v16[v17] = v18
			v_u_3.Add(v18, v_u_4[v15][v17], v15 == v14)
		end
		v13.pages[v15] = v16
	end
	local v19 = p10.c.audio
	if v19 and (v19.root and v19.master) then
		local v20 = Instance.new("AudioPlayer")
		v20.Name = "MoriVoice_" .. p11.id
		v20.Volume = 0
		v20.Asset = "rbxassetid://138325344712199"
		v20.Parent = v19.root
		local v21 = Instance.new("Wire")
		v21.SourceInstance = v20
		v21.TargetInstance = v19.master
		v21.Parent = v20
		v13.voice = v20
	end
	return v13
end
function v1.Warm(p23) -- name: Warm
	-- upvalues: (copy) v_u_9, (copy) v_u_22
	if p23.moriTracks then
		for v24, v25 in pairs(p23.moriTracks) do
			local v26 = p23.unitMap[v24]
			local v27 = v26 and (v26.key == "sage" and not v26.look)
			if v27 then
				v27 = not v26.summoned
			end
			if v27 then
				continue
			end
			v_u_9(v25)
			p23.moriTracks[v24] = nil
		end
	end
	for _, v28 in pairs(p23.unitMap) do
		local v29 = v28 and (v28.key == "sage" and not v28.look)
		if v29 then
			v29 = not v28.summoned
		end
		if not v29 then
			continue
		end
		v_u_22(p23, v28)
	end
end
local function v_u_33(p30, p31) -- name: inSkyfall
	if not p30.towerTracks then
		return false
	end
	for _, v32 in pairs(p30.towerTracks) do
		if not v32.active or v32.idx ~= 7 and v32.idx ~= 8 or v32.lead ~= p31 and v32.partner ~= p31 then
			continue
		end
		return true
	end
	return false
end
function v1.Begin(p34, p35, p36, p37, p38) -- name: Begin
	-- upvalues: (copy) v_u_22, (copy) v_u_33, (copy) v_u_4, (copy) v_u_2
	local v39 = p35 and (p35.key == "sage" and not p35.look)
	if v39 then
		v39 = not p35.summoned
	end
	if not (v39 and (p36 and p34.unitMap[p36])) then
		return false, false
	end
	local v40 = v_u_22(p34, p35)
	if v_u_33(p34, p35.id) then
		if v40.active then
			local v41 = v40.active
			v41.Position = UDim2.fromOffset(1, 1)
			v41.Size = UDim2.fromOffset(1, 1)
			v41.ImageTransparency = 0.999
			v40.active = nil
		end
		if v40.playing then
			v40.voice:Stop()
			v40.playing = nil
		end
		v40.at = nil
		return true, true
	end
	local v42 = (p35.awake and 3 or 1) + (p38 and 1 or 0)
	local v43 = p34.c.p.settings
	local v44 = v40.pages[v42]
	local v45 = p34.clock - p37
	local v46 = math.max(0, v45)
	local v47 = v_u_4[v42][3]
	if v47 <= v46 or v40.at and p37 < v40.at then
		return false, false
	end
	if v40.active then
		local v48 = v40.active
		v48.Position = UDim2.fromOffset(1, 1)
		v48.Size = UDim2.fromOffset(1, 1)
		v48.ImageTransparency = 0.999
		v40.active = nil
	end
	if v40.playing then
		v40.voice:Stop()
		v40.playing = nil
	end
	v40.at = nil
	v40.at = p37
	v40.index = v42
	v40.duration = v47
	v40.target = p36
	local v49, v50 = p34:Point(p36, true)
	v40.x = v49
	v40.y = v50
	v40.flip = p35.side == 2
	local v51 = v43.fx
	if v51 then
		local v52 = v44[1]
		if v52.Image == "" then
			v51 = false
		else
			v51 = v52.IsLoaded or v_u_2:GetAssetFetchStatus(v52.Image) == Enum.AssetFetchStatus.Success
		end
		if v51 then
			local v53 = v44[2]
			if v53.Image == "" then
				v51 = false
			else
				v51 = v53.IsLoaded or v_u_2:GetAssetFetchStatus(v53.Image) == Enum.AssetFetchStatus.Success
			end
		end
	end
	v40.visual = v51
	local v54 = v40.voice
	if v54 and (v54.IsReady and (v43.sfx ~= false and v46 < v47 - 0.05)) then
		local v55 = (v42 - 1) * 2
		v54:Stop()
		v54.PlaybackRegion = NumberRange.new(v55, v55 + v47)
		v54.TimePosition = v55 + v46
		local v56 = p34.c.p.settings
		local v57 = p34.packet
		local v58 = v40.voice
		v58.Volume = (v56.sfxVolume or 8) * 0.038
		local v59
		if v57 and v57.paused then
			v59 = 0
		else
			local v60 = v57 and v57.speed or 1
			v59 = math.clamp(v60, 0.5, 3)
		end
		v58.PlaybackSpeed = v59
		v54:Play()
		v40.playing = true
	end
	return v40.visual == true, v40.playing == true
end
function v1.Update(p61, p62, p63) -- name: Update
	-- upvalues: (copy) v_u_33, (copy) v_u_4
	if not p61.moriTracks then
		return
	end
	for v64, v65 in pairs(p61.moriTracks) do
		if not v65.at then
			continue
		end
		local v66 = p61.unitMap[v64]
		local v67 = p62 - v65.at
		local v68 = v67 / v65.duration
		local v69 = math.max(0, v68)
		local v70
		if v_u_33(p61, v64) then
			if v65.active then
				v70 = v65.active
				v70.Position = UDim2.fromOffset(1, 1)
				v70.Size = UDim2.fromOffset(1, 1)
				v70.ImageTransparency = 0.999
				v65.active = nil
			end
			if v65.playing then
				v65.voice:Stop()
				v65.playing = nil
			end
			v65.at = nil
		else
			local v71 = v66 and (v66.key == "sage" and not v66.look)
			if v71 then
				v71 = not v66.summoned
			end
			if v71 and (v66.hp > 0 and (v69 < 1 and (v67 >= -0.05 and (not p61.packet or (not p61.packet.done or p61.packet.time + 1.199 > p62))))) then
				if v65.playing then
					if p61.c.p.settings.sfx == false then
						v65.voice:Stop()
						v65.playing = nil
					else
						local v72 = p61.c.p.settings
						local v73 = p61.packet
						local v74 = v65.voice
						v74.Volume = (v72.sfxVolume or 8) * 0.038
						local v75
						if v73 and v73.paused then
							v75 = 0
						else
							local v76 = v73 and v73.speed or 1
							v75 = math.clamp(v76, 0.5, 3)
						end
						v74.PlaybackSpeed = v75
					end
				end
				if not p63 then
					v65.visual = false
					if v65.active then
						local v77 = v65.active
						v77.Position = UDim2.fromOffset(1, 1)
						v77.Size = UDim2.fromOffset(1, 1)
						v77.ImageTransparency = 0.999
						v65.active = nil
					end
				end
				if not v65.visual then
					continue
				end
				local v78 = v69 * 36 + 0.5
				local v79 = math.floor(v78)
				local v80 = math.min(35, v79)
				local v81 = v65.pages[v65.index][v80 < 18 and 1 or 2]
				if v65.active ~= v81 then
					if v65.active then
						local v82 = v65.active
						v82.Position = UDim2.fromOffset(1, 1)
						v82.Size = UDim2.fromOffset(1, 1)
						v82.ImageTransparency = 0.999
					end
					v65.active = v81
				end
				local v83 = v65.flip and -1 or 1
				local v84 = (p61.c.designWidth or 1280) * 0.68
				local v85 = p61.reducedLayers and 692 or 814
				local v86 = math.min(v84, v85)
				local v87 = v86 * 0.5625
				local v88 = p61.unitMap[v65.target]
				if v88 and v88.hp > 0 then
					local v89, v90 = p61:Point(v65.target, true)
					v65.x = v89
					v65.y = v90
				end
				local v91 = v65.x - v83 * v86 * (v_u_4[v65.index][4] - 320) / 640
				local v92 = v65.y - v87 * 97 / 360
				v81.Position = UDim2.fromOffset(v91, v92)
				v81.Size = UDim2.fromOffset(v86, v87)
				v81.ImageRectSize = Vector2.new(v83 * 336, 166)
				local v93 = Vector2.new
				local v94 = v80 % 3 * 340 + 2 + (v65.flip and 336 or 0)
				local v95 = v80 % 18 / 3
				v81.ImageRectOffset = v93(v94, math.floor(v95) * 170 + 2)
				local v96 = (1 - v69) * 9
				local v97 = math.min(1, v96)
				v81.ImageTransparency = 1 - v97 * (p61.reducedLayers and 0.9 or 1)
				local v98 = p61.views[v64]
				if not v98 or (v98.deadAt or v97 <= 0.38) then
					continue
				end
				v98.frame.Visible = false
				v98.shadow.Visible = false
				v98.healthFrame.Visible = false
			else
				if v65.active then
					v70 = v65.active
					v70.Position = UDim2.fromOffset(1, 1)
					v70.Size = UDim2.fromOffset(1, 1)
					v70.ImageTransparency = 0.999
					v65.active = nil
				end
				if v65.playing then
					v65.voice:Stop()
					v65.playing = nil
				end
				v65.at = nil
			end
		end
	end
end
function v1.Clear(p99) -- name: Clear
	-- upvalues: (copy) v_u_9
	if p99.moriTracks then
		for _, v100 in pairs(p99.moriTracks) do
			v_u_9(v100)
		end
		p99.moriTracks = nil
	end
end
return v1
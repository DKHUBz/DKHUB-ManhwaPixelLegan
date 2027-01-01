-- Path : ReplicatedStorage.ManhwaPixel.SlayerTeamFX
local v1 = {}
local v_u_2 = require(script.Parent.TeamUps)
local v_u_3 = game:GetService("ContentProvider")
game:GetService("RunService"):IsClient()
local v_u_4 = {
	{ "rbxassetid://107878942502561", "rbxassetid://89579547728971", "rbxassetid://127773142785376" },
	{ "rbxassetid://112433816163886", "rbxassetid://97466242462476", "rbxassetid://123083878308172" },
	{ "rbxassetid://83032001794031", "rbxassetid://124947194007564", "rbxassetid://99852846236463" },
	{ "rbxassetid://134365804534981", "rbxassetid://93757239764709", "rbxassetid://79066722889564" }
}
local function v_u_11(p5, p6, p7, p8) -- name: rowFor
	if p6 and (p7 and (p6.key == "white" and (p7.key == "karaka" and p6.side == p7.side))) then
		local v9 = p6 and (not p6.summoned and (not p6.arenaNPC and (not p6.copiedKey and (not p6.look and (p6.hp or 0) > 0)))) and (not p6.teamUp or p6.teamUp == p5) and (p6.awake and 2 or 1) or nil
		if v9 and (p7 and (not p7.summoned and (not p7.arenaNPC and (not p7.copiedKey and (not p7.look and (p7.hp or 0) > 0)))) and (not p7.teamUp or p7.teamUp == p5) and (p7.awake and 2 or 1) or nil) == v9 then
			if p5 == "slayers" and not p8 then
				return v9
			end
			if p5 == "train" and (p8 and (p8.key == "waveborn" and p8.side == p6.side)) then
				local v10
				if p8 and (not p8.summoned and (not p8.arenaNPC and (not p8.copiedKey and (not p8.look and (p8.hp or 0) > 0)))) then
					v10 = (not p8.teamUp or p8.teamUp == p5) and (p8.awake and 2 or 1) or nil
				else
					v10 = nil
				end
				if v10 == v9 then
					return v9 + 2
				end
			end
		end
	else
		return
	end
end
local function v_u_15(p12) -- name: destroy
	if p12.active then
		local v13 = p12.active
		v13.ImageTransparency = 0.999
		v13.Size = UDim2.fromOffset(1, 1)
		v13.Position = UDim2.fromOffset(1, 1)
		p12.active = nil
	end
	if p12.playing then
		p12.voice:Stop()
		p12.playing = nil
	end
	p12.at = nil
	p12.visual = nil
	for _, v14 in ipairs(p12.pages) do
		v14:Destroy()
	end
	if p12.voice then
		p12.voice:Destroy()
	end
end
function v1.Clear(p16) -- name: Clear
	-- upvalues: (copy) v_u_15
	if p16.slayerTracks then
		for _, v17 in pairs(p16.slayerTracks) do
			v_u_15(v17)
		end
		p16.slayerTracks = nil
	end
end
local function v_u_49(p18, p19, p20, p21, p22, p23) -- name: obtain
	-- upvalues: (copy) v_u_15, (copy) v_u_4
	local v24 = p18.c.p.settings
	local v25 = v24.fx == true
	local v26
	if v24.sfx == false then
		v26 = false
	else
		v26 = (v24.sfxVolume or 8) > 0
	end
	local v27 = p20.side
	local v28 = p18.slayerTracks
	local v29
	if v28 then
		v29 = v28[v27]
	else
		v29 = v28
	end
	local v30, v31, v32, v33, v34
	if v29 then
		if v29.white == p20.id and v29.karaka == p21.id then
			local v35 = v29.bam
			local v36
			if p22 then
				v36 = p22.id
			else
				v36 = p22
			end
			if v35 == v36 and v29.form == p23 then
				if v25 or v26 then
					if not v29 then
						v29 = {
							["pages"] = {},
							["white"] = p20.id,
							["karaka"] = p21.id
						}
						if p22 then
							p22 = p22.id
						end
						v29.bam = p22
						v29.link = p19
						v29.form = p23
						v29.flip = v27 == 2
						if not v28 then
							v28 = {}
							p18.slayerTracks = v28
						end
						v28[v27] = v29
					end
					if v25 or #v29.pages <= 0 then
						if v25 and #v29.pages == 0 then
							v30 = v29.pages
							for v45, v46 in ipairs(v_u_4[p23]) do
								v31 = Instance.new("ImageLabel")
								v31.Name = "SlayerTeam_" .. v27 .. "_" .. p23 .. "_" .. v45
								v31.BackgroundTransparency = 1
								v31.AnchorPoint = Vector2.new(0.5, 0.5)
								v31.ZIndex = 62
								v31.ResampleMode = Enum.ResamplerMode.Pixelated
								v31.ImageRectSize = Vector2.new(320, 166)
								v31.ImageRectOffset = Vector2.new(2, 2)
								v31.ImageTransparency = 0.999
								v31.Size = UDim2.fromOffset(1, 1)
								v31.Position = UDim2.fromOffset(1, 1)
								v31.Parent = p18.effects
								v30[v45] = v31
								require(script.Parent.SheetQueue).Add(v31, v46, true)
							end
						end
					else
						v29.visual = nil
						v29.active = nil
						for v47, v48 in ipairs(v29.pages) do
							v48:Destroy()
						end
						v29.pages = {}
					end
					if v29.voice and not v26 then
						v29.voice:Stop()
						v29.voice:Destroy()
						v29.voice = nil
						v29.playing = nil
					end
					v32 = p18.c.audio
					if v26 and (not v29.voice and (v32 and (v32.root and v32.master))) then
						v33 = Instance.new("AudioPlayer")
						v33.Name = "SlayerTeamVoice_" .. v27
						v33.Volume = 0
						v33.Asset = "rbxassetid://109124588698100"
						v33.Parent = v32.root
						v34 = Instance.new("Wire")
						v34.SourceInstance = v33
						v34.TargetInstance = v32.master
						v34.Parent = v33
						v29.voice = v33
					end
					return v29
				end
				if v29 then
					v_u_15(v29)
					v28[v27] = nil
				end
				return
			end
			v_u_15(v29)
			v28[v27] = nil
			v29 = nil
		else
			v_u_15(v29)
			v28[v27] = nil
			v29 = nil
		end
		if v25 or v26 then
			if not v29 then
				v29 = {
					["pages"] = {},
					["white"] = p20.id,
					["karaka"] = p21.id
				}
				if p22 then
					p22 = p22.id
				end
				v29.bam = p22
				v29.link = p19
				v29.form = p23
				v29.flip = v27 == 2
				if not v28 then
					v28 = {}
					p18.slayerTracks = v28
				end
				v28[v27] = v29
			end
			if v25 or #v29.pages <= 0 then
				if v25 and #v29.pages == 0 then
					v30 = v29.pages
					for v45, v46 in ipairs(v_u_4[p23]) do
						v31 = Instance.new("ImageLabel")
						v31.Name = "SlayerTeam_" .. v27 .. "_" .. p23 .. "_" .. v45
						v31.BackgroundTransparency = 1
						v31.AnchorPoint = Vector2.new(0.5, 0.5)
						v31.ZIndex = 62
						v31.ResampleMode = Enum.ResamplerMode.Pixelated
						v31.ImageRectSize = Vector2.new(320, 166)
						v31.ImageRectOffset = Vector2.new(2, 2)
						v31.ImageTransparency = 0.999
						v31.Size = UDim2.fromOffset(1, 1)
						v31.Position = UDim2.fromOffset(1, 1)
						v31.Parent = p18.effects
						v30[v45] = v31
						require(script.Parent.SheetQueue).Add(v31, v46, true)
					end
				end
			else
				v29.visual = nil
				v29.active = nil
				for v47, v48 in ipairs(v29.pages) do
					v48:Destroy()
				end
				v29.pages = {}
			end
			if v29.voice and not v26 then
				v29.voice:Stop()
				v29.voice:Destroy()
				v29.voice = nil
				v29.playing = nil
			end
			v32 = p18.c.audio
			if v26 and (not v29.voice and (v32 and (v32.root and v32.master))) then
				v33 = Instance.new("AudioPlayer")
				v33.Name = "SlayerTeamVoice_" .. v27
				v33.Volume = 0
				v33.Asset = "rbxassetid://109124588698100"
				v33.Parent = v32.root
				v34 = Instance.new("Wire")
				v34.SourceInstance = v33
				v34.TargetInstance = v32.master
				v34.Parent = v33
				v29.voice = v33
			end
			return v29
		end
		if v29 then
			v_u_15(v29)
			v28[v27] = nil
		end
	else
		if v25 or v26 then
			if not v29 then
				v29 = {
					["pages"] = {},
					["white"] = p20.id,
					["karaka"] = p21.id
				}
				if p22 then
					p22 = p22.id
				end
				v29.bam = p22
				v29.link = p19
				v29.form = p23
				v29.flip = v27 == 2
				if not v28 then
					v28 = {}
					p18.slayerTracks = v28
				end
				v28[v27] = v29
			end
			if v25 or #v29.pages <= 0 then
				if v25 and #v29.pages == 0 then
					v30 = v29.pages
					for v45, v46 in ipairs(v_u_4[p23]) do
						v31 = Instance.new("ImageLabel")
						v31.Name = "SlayerTeam_" .. v27 .. "_" .. p23 .. "_" .. v45
						v31.BackgroundTransparency = 1
						v31.AnchorPoint = Vector2.new(0.5, 0.5)
						v31.ZIndex = 62
						v31.ResampleMode = Enum.ResamplerMode.Pixelated
						v31.ImageRectSize = Vector2.new(320, 166)
						v31.ImageRectOffset = Vector2.new(2, 2)
						v31.ImageTransparency = 0.999
						v31.Size = UDim2.fromOffset(1, 1)
						v31.Position = UDim2.fromOffset(1, 1)
						v31.Parent = p18.effects
						v30[v45] = v31
						require(script.Parent.SheetQueue).Add(v31, v46, true)
					end
				end
			else
				v29.visual = nil
				v29.active = nil
				for v47, v48 in ipairs(v29.pages) do
					v48:Destroy()
				end
				v29.pages = {}
			end
			if v29.voice and not v26 then
				v29.voice:Stop()
				v29.voice:Destroy()
				v29.voice = nil
				v29.playing = nil
			end
			v32 = p18.c.audio
			if v26 and (not v29.voice and (v32 and (v32.root and v32.master))) then
				v33 = Instance.new("AudioPlayer")
				v33.Name = "SlayerTeamVoice_" .. v27
				v33.Volume = 0
				v33.Asset = "rbxassetid://109124588698100"
				v33.Parent = v32.root
				v34 = Instance.new("Wire")
				v34.SourceInstance = v33
				v34.TargetInstance = v32.master
				v34.Parent = v33
				v29.voice = v33
			end
			return v29
		end
		if v29 then
			v_u_15(v29)
			v28[v27] = nil
		end
	end
end
function v1.Warm(p50) -- name: Warm
	-- upvalues: (copy) v_u_2, (copy) v_u_11, (copy) v_u_49, (copy) v_u_15
	local v51 = p50.unitMap
	if v51 then
		local v52 = {}
		for _, v53 in pairs(v51) do
			if v53.key ~= "white" or (v53.summoned or (v53.copiedKey or (v53.look or v53.arenaNPC))) then
				continue
			end
			local v54 = {}
			local v55 = nil
			local v56 = nil
			for _, v57 in pairs(v51) do
				if v53.side ~= v57.side or (not v57.key or (v57.summoned or v57.arenaNPC)) then
					continue
				end
				local v58 = v57.key
				table.insert(v54, v58)
				if v57.key == "karaka" then
					v55 = v57
				else
					if v57.key ~= "waveborn" then
						continue
					end
					v56 = v57
				end
			end
			if not v55 then
				break
			end
			local v59 = v53.teamUp
			if not (v59 or p50.packet) then
				local v60 = v_u_2.Resolve(v54)
				v59 = v60.white
				if v59 then
					v59 = v60.white.id
				end
			end
			if v59 ~= "train" then
				v56 = nil
			end
			local v61 = v_u_11(v59, v53, v55, v56)
			if not v61 then
				break
			end
			v52[v53.side] = v_u_49(p50, v59, v53, v55, v56, v61)
		end
		if p50.slayerTracks then
			for v62, v63 in pairs(p50.slayerTracks) do
				if v63 == v52[v62] then
					continue
				end
				if v63.at then
					local v64 = p50.unitMap
					local v65 = v64[v63.white]
					if v65 then
						if v65.side == v62 then
							local v66 = v_u_11
							local v67 = v63.link
							local v68 = v64[v63.karaka]
							local v69 = v63.bam
							if v69 then
								v69 = v64[v63.bam]
							end
							v65 = v66(v67, v65, v68, v69) == v63.form
						else
							v65 = false
						end
					end
					if v65 then
						continue
					end
				end
				v_u_15(v63)
				p50.slayerTracks[v62] = nil
			end
		end
	end
end
function v1.Claim(p70, p71, p72) -- name: Claim
	if not p70.slayerTracks then
		return false, false
	end
	for _, v73 in pairs(p70.slayerTracks) do
		if not v73.at or v73.white ~= p71 and (v73.karaka ~= p71 and v73.bam ~= p71) or (v73.at - 0.00001 > p72 or p72 >= v73.at + v73.duration) then
			continue
		end
		return v73.visual == true, v73.playing == true
	end
	return false, false
end
local function v_u_76(p74) -- name: ready
	-- upvalues: (copy) v_u_3
	if #p74.pages ~= 3 then
		return false
	end
	for _, v75 in ipairs(p74.pages) do
		if v75.Image ~= "" and (v75.IsLoaded or v_u_3:GetAssetFetchStatus(v75.Image) == Enum.AssetFetchStatus.Success) then
			continue
		end
		return false
	end
	return true
end
function v1.Begin(p77, p78, p79, p80, p81) -- name: Begin
	-- upvalues: (copy) v_u_11, (copy) v_u_49, (copy) v_u_76
	if not p79 or (not p80 or (not p81 or (not p81.id or p78.link ~= "slayers" and p78.link ~= "train"))) then
		return false, false
	end
	local v82 = p78.kind == "art_pair"
	if not v82 and p78.kind ~= "art_finish" then
		return false, false
	end
	local v83 = p78.third
	if v83 then
		v83 = p77.unitMap[p78.third]
	end
	if p78.link == "train" ~= (v83 ~= nil) then
		return false, false
	end
	local v84 = nil
	local v85 = nil
	local v86 = nil
	for _, v87 in ipairs({ p79, p80, v83 }) do
		if v87.key == "white" then
			v84 = v87
		elseif v87.key == "karaka" then
			v85 = v87
		else
			if v87.key ~= "waveborn" then
				continue
			end
			v86 = v87
		end
	end
	local v88 = v_u_11(p78.link, v84, v85, v86)
	if not v88 then
		return false, false
	end
	local v89 = v_u_49(p77, p78.link, v84, v85, v86, v88)
	if not v89 then
		return false, false
	end
	local v90 = p77.clock - p78.time
	local v91 = math.max(0, v90)
	local v92 = v82 and 0.5 or 0.74
	if v92 <= v91 or v89.at and p78.time < v89.at then
		return false, false
	end
	if v89.at == p78.time and v89.open == v82 then
		return v89.visual == true, v89.playing == true
	end
	local v93 = p77.c.p.settings
	local v94
	if v93.fx == true then
		v94 = v_u_76(v89)
	else
		v94 = false
	end
	local v95 = v89.voice and v89.voice.IsReady
	if v95 then
		if v93.sfx == false then
			v95 = false
		else
			v95 = v91 < v92 - 0.04
		end
	end
	if v89.active then
		local v96 = v89.active
		v96.ImageTransparency = 0.999
		v96.Size = UDim2.fromOffset(1, 1)
		v96.Position = UDim2.fromOffset(1, 1)
		v89.active = nil
	end
	if v89.playing then
		v89.voice:Stop()
		v89.playing = nil
	end
	v89.at = nil
	v89.visual = nil
	if v93.fx and not v94 then
		return false, false
	end
	if not (v94 or v95) then
		return false, false
	end
	v89.at = p78.time
	v89.open = v82
	v89.duration = v92
	v89.visual = v94
	v89.foe = p81.id
	local v97, v98 = p77:Point(p81.id, true)
	v89.x = v97
	v89.y = v98
	if v95 then
		local v99 = 16 + (v89.form - 1) * 2 + (v82 and 0 or 1)
		local v100 = v89.voice
		v100:Stop()
		v100.PlaybackRegion = NumberRange.new(v99, v99 + (v82 and 0.5 or 0.74))
		v100.TimePosition = v99 + v91
		local v101 = p77.packet
		local v102
		if v101 and v101.paused then
			v102 = 0
		else
			local v103 = v101 and v101.speed or 1
			v102 = math.clamp(v103, 0.5, 3)
		end
		v89.voice.Volume = p77.c.audio.muted and 0 or (p77.c.p.settings.sfxVolume or 8) * 0.038
		v89.voice.PlaybackSpeed = v102
		v100:Play()
		v89.playing = true
	end
	return v94, v89.playing == true
end
local function v_u_110(p104, p105) -- name: hide
	local v106 = p104.views[p105]
	if v106 and not v106.deadAt then
		v106.frame.Visible = false
		v106.shadow.Visible = false
		if v106.healthFrame then
			v106.healthFrame.Visible = false
		end
		local v107 = p104.prestige
		if v107 then
			local v108 = v107.idles
			if v108 then
				v108 = v107.idles[p105]
			end
			if v108 then
				v108.Visible = false
			end
			local v109 = v107.field
			if v109 and v109.active[p105] then
				v109:Hide(p105)
			end
		end
	end
end
function v1.Update(p111, p112, p113) -- name: Update
	-- upvalues: (copy) v_u_11, (copy) v_u_110
	if not p111.slayerTracks then
		return
	end
	for v114, v115 in pairs(p111.slayerTracks) do
		if not v115.at then
			continue
		end
		local v116 = p112 - v115.at
		local v117
		if v115.duration <= v116 or v116 < -0.05 then
			if v115.active then
				v117 = v115.active
				v117.ImageTransparency = 0.999
				v117.Size = UDim2.fromOffset(1, 1)
				v117.Position = UDim2.fromOffset(1, 1)
				v115.active = nil
			end
			if v115.playing then
				v115.voice:Stop()
				v115.playing = nil
			end
			v115.at = nil
			v115.visual = nil
		else
			local v118 = p111.unitMap
			local v119 = v118[v115.white]
			if v119 then
				if v119.side == v114 then
					local v120 = v_u_11
					local v121 = v115.link
					local v122 = v118[v115.karaka]
					local v123 = v115.bam
					if v123 then
						v123 = v118[v115.bam]
					end
					v119 = v120(v121, v119, v122, v123) == v115.form
				else
					v119 = false
				end
			end
			if v119 and (not p111.packet or (not p111.packet.done or p111.packet.time + 1.199 > p112)) then
				local v124 = math.max(v116, 0)
				if v115.playing then
					if p111.c.p.settings.sfx == false then
						v115.voice:Stop()
						v115.playing = nil
					else
						local v125 = p111.packet
						local v126
						if v125 and v125.paused then
							v126 = 0
						else
							local v127 = v125 and v125.speed or 1
							v126 = math.clamp(v127, 0.5, 3)
						end
						v115.voice.Volume = p111.c.audio.muted and 0 or (p111.c.p.settings.sfxVolume or 8) * 0.038
						v115.voice.PlaybackSpeed = v126
					end
				end
				if not p113 then
					if v115.active then
						local v128 = v115.active
						v128.ImageTransparency = 0.999
						v128.Size = UDim2.fromOffset(1, 1)
						v128.Position = UDim2.fromOffset(1, 1)
						v115.active = nil
					end
					v115.visual = nil
				end
				if not v115.visual then
					continue
				end
				local v129
				if v115.open then
					local v130 = v124 * 18 / 0.5 + 0.00001
					local v131 = math.floor(v130)
					v129 = math.min(17, v131)
				elseif v124 < 0.324 then
					local v132 = v124 / 0.018 + 0.00001
					local v133 = math.floor(v132)
					v129 = math.min(17, v133) + 18
				else
					local v134 = (v124 - 0.324) * 18 / 0.416 + 0.00001
					local v135 = math.floor(v134)
					v129 = math.min(17, v135) + 36
				end
				local v136 = v115.pages
				local v137 = v129 / 18
				local v138 = v136[math.floor(v137) + 1]
				if v138 ~= v115.active then
					if v115.active then
						local v139 = v115.active
						v139.ImageTransparency = 0.999
						v139.Size = UDim2.fromOffset(1, 1)
						v139.Position = UDim2.fromOffset(1, 1)
					end
					v115.active = v138
				end
				if v138.Image == "" or not v138.IsLoaded then
					v138.ImageTransparency = 0.999
					v138.Size = UDim2.fromOffset(1, 1)
					v138.Position = UDim2.fromOffset(1, 1)
				else
					local v140 = p111.unitMap[v115.foe]
					if v140 and (v140.hp or 0) > 0 then
						local v141, v142 = p111:Point(v115.foe, true)
						v115.x = v141
						v115.y = v142
					end
					local v143 = v115.flip and -1 or 1
					local v144
					if v115.bam then
						v144 = v115.form == 3 and 105 or 116
					else
						v144 = v115.form == 1 and 118 or 129
					end
					local v145 = 640 * (v115.form % 2 == 1 and 142 or 156) / v144
					local v146 = (p111.c.designWidth or 1280) * 0.71
					local v147 = p111.reducedLayers and 708 or 888
					local v148 = math.min(v146, v147, v145)
					local v149 = v148 / 640
					local v150 = v115.x - v143 * 148 * v149
					local v151 = v115.y - v149 * 88
					local v152, v153
					if v115.open then
						local v154 = v124 / 0.23
						v152 = 1 - math.clamp(v154, 0, 1)
						if not v152 then
							v153 = (v124 - 0.39) / 0.35
							v152 = math.clamp(v153, 0, 1)
						end
					else
						v153 = (v124 - 0.39) / 0.35
						v152 = math.clamp(v153, 0, 1)
					end
					if v152 > 0 then
						local v155, v156 = p111:Point(v115.white, true)
						local v157, v158 = p111:Point(v115.karaka, true)
						local v159 = (v155 + v157) / 2
						local v160 = (v156 + v158) / 2
						if v115.bam then
							local v161, v162 = p111:Point(v115.bam, true)
							v159 = (v155 + v157 + v161) / 3
							v160 = (v156 + v158 + v162) / 3
						end
						local v163 = v152 * v152 * (3 - 2 * v152)
						v150 = v150 + (v159 + v143 * v149 * 169 - v150) * v163
						v151 = v151 + (v160 - v149 * (v115.bam and 62 or 83) - v151) * v163
					end
					v138.Position = UDim2.fromOffset(math.round(v150), (math.round(v151)))
					v138.Size = UDim2.fromOffset(v148, v149 * 332)
					v138.ImageRectSize = Vector2.new(v143 * 320, 166)
					local v164 = Vector2.new
					local v165 = v129 % 3 * 324 + 2 + (v115.flip and 320 or 0)
					local v166 = v129 % 18 / 3
					v138.ImageRectOffset = v164(v165, math.floor(v166) * 170 + 2)
					local v167
					if v115.open then
						v167 = 1
					else
						local v168 = (0.74 - v124) / 0.105
						v167 = math.min(1, v168)
					end
					v138.ImageTransparency = 1 - v167 * (p111.reducedLayers and 0.9 or 1)
					if v167 <= 0.35 then
						continue
					end
					v_u_110(p111, v115.white)
					v_u_110(p111, v115.karaka)
					if not v115.bam then
						continue
					end
					v_u_110(p111, v115.bam)
				end
			else
				if v115.active then
					v117 = v115.active
					v117.ImageTransparency = 0.999
					v117.Size = UDim2.fromOffset(1, 1)
					v117.Position = UDim2.fromOffset(1, 1)
					v115.active = nil
				end
				if v115.playing then
					v115.voice:Stop()
					v115.playing = nil
				end
				v115.at = nil
				v115.visual = nil
			end
		end
	end
end
return v1
-- Path : ReplicatedStorage.ManhwaPixel.EclipseDuet
local v1 = {}
local v_u_2 = game:GetService("ContentProvider")
game:GetService("RunService"):IsClient()
local v_u_3 = {
	{ "rbxassetid://103469933771450", "rbxassetid://103212852719907", "rbxassetid://137251782940516" },
	{ "rbxassetid://137627390114205", "rbxassetid://127731851866314", "rbxassetid://120340830715492" }
}
local function v_u_7(p4) -- name: destroy
	if p4.active then
		local v5 = p4.active
		v5.ImageTransparency = 0.999
		v5.Size = UDim2.fromOffset(1, 1)
		v5.Position = UDim2.fromOffset(1, 1)
		p4.active = nil
	end
	if p4.playing then
		p4.voice:Stop()
		p4.playing = nil
	end
	p4.at = nil
	p4.visual = nil
	for _, v6 in ipairs(p4.pages) do
		v6:Destroy()
	end
	if p4.voice then
		p4.voice:Destroy()
	end
end
function v1.Clear(p8) -- name: Clear
	-- upvalues: (copy) v_u_7
	if p8.eclipseTracks then
		for _, v9 in pairs(p8.eclipseTracks) do
			v_u_7(v9)
		end
		p8.eclipseTracks = nil
	end
end
local function v_u_29(p10, p11, p12) -- name: obtain
	-- upvalues: (copy) v_u_7, (copy) v_u_3
	local v13 = p10.c.p.settings
	local v14 = v13.fx == true
	local v15
	if v13.sfx == false then
		v15 = false
	else
		v15 = (v13.sfxVolume or 8) > 0
	end
	local v16 = p11.side
	local v17 = p11 and (not p11.summoned and (not p11.arenaNPC and (not p11.copiedKey and (not p11.look and (p11.hp or 0) > 0)))) and (not p11.teamUp or p11.teamUp == "rivals") and (p11.awake and 2 or 1) or nil
	if v17 then
		local v18 = p11 and (p12 and (p11.key == "gun" and (p12.key == "goo" and p11.side == p12.side) and (p11 and (not p11.summoned and (not p11.arenaNPC and (not p11.copiedKey and (not p11.look and (p11.hp or 0) > 0)))) and (not p11.teamUp or p11.teamUp == "rivals") and (p11.awake and 2 or 1) or nil)))
		if v18 then
			v18 = (p11 and (not p11.summoned and (not p11.arenaNPC and (not p11.copiedKey and (not p11.look and (p11.hp or 0) > 0)))) and (not p11.teamUp or p11.teamUp == "rivals") and (p11.awake and 2 or 1) or nil) == (p12 and (not p12.summoned and (not p12.arenaNPC and (not p12.copiedKey and (not p12.look and (p12.hp or 0) > 0)))) and (not p12.teamUp or p12.teamUp == "rivals") and (p12.awake and 2 or 1) or nil)
		end
		if v18 then
			local v19 = p10.eclipseTracks
			local v20
			if v19 then
				v20 = v19[v16]
			else
				v20 = v19
			end
			if v20 and (v20.gun ~= p11.id or (v20.goo ~= p12.id or v20.form ~= v17)) then
				v_u_7(v20)
				v19[v16] = nil
				v20 = nil
			end
			if v14 or v15 then
				if not v20 then
					v20 = {
						["pages"] = {},
						["gun"] = p11.id,
						["goo"] = p12.id,
						["form"] = v17,
						["flip"] = v16 == 2
					}
					if not v19 then
						v19 = {}
						p10.eclipseTracks = v19
					end
					v19[v16] = v20
				end
				if v14 or #v20.pages <= 0 then
					if v14 and #v20.pages == 0 then
						local v21 = v20.pages
						for v22, v23 in ipairs(v_u_3[v17]) do
							local v24 = Instance.new("ImageLabel")
							v24.Name = "EclipseDuet_" .. v16 .. "_" .. v17 .. "_" .. v22
							v24.BackgroundTransparency = 1
							v24.AnchorPoint = Vector2.new(0.5, 0.5)
							v24.ZIndex = 62
							v24.ResampleMode = Enum.ResamplerMode.Pixelated
							v24.ImageRectSize = Vector2.new(320, 166)
							v24.ImageRectOffset = Vector2.new(2, 2)
							v24.ImageTransparency = 0.999
							v24.Size = UDim2.fromOffset(1, 1)
							v24.Position = UDim2.fromOffset(1, 1)
							v24.Parent = p10.effects
							v21[v22] = v24
							require(script.Parent.SheetQueue).Add(v24, v23, true)
						end
					end
				else
					v20.visual = nil
					v20.active = nil
					for _, v25 in ipairs(v20.pages) do
						v25:Destroy()
					end
					v20.pages = {}
				end
				if v20.voice and not v15 then
					v20.voice:Stop()
					v20.voice:Destroy()
					v20.voice = nil
					v20.playing = nil
				end
				local v26 = p10.c.audio
				if v15 and (not v20.voice and (v26 and (v26.root and v26.master))) then
					local v27 = Instance.new("AudioPlayer")
					v27.Name = "EclipseDuetVoice_" .. v16
					v27.Volume = 0
					v27.Asset = "rbxassetid://91282301513203"
					v27.Parent = v26.root
					local v28 = Instance.new("Wire")
					v28.SourceInstance = v27
					v28.TargetInstance = v26.master
					v28.Parent = v27
					v20.voice = v27
				end
				return v20
			end
			if v20 then
				v_u_7(v20)
				v19[v16] = nil
			end
			return
		end
	end
end
function v1.Warm(p30) -- name: Warm
	-- upvalues: (copy) v_u_7, (copy) v_u_29
	local v31 = p30.unitMap
	if v31 then
		if p30.eclipseTracks then
			for v32, v33 in pairs(p30.eclipseTracks) do
				local v34 = v31[v33.gun]
				local v35 = v31[v33.goo]
				local v36 = v34 and (v35 and (v34.key == "gun" and (v35.key == "goo" and v34.side == v35.side) and (v34 and (not v34.summoned and (not v34.arenaNPC and (not v34.copiedKey and (not v34.look and (v34.hp or 0) > 0)))) and (not v34.teamUp or v34.teamUp == "rivals") and (v34.awake and 2 or 1) or nil)))
				if v36 then
					local v37 = v34 and (not v34.summoned and (not v34.arenaNPC and (not v34.copiedKey and (not v34.look and (v34.hp or 0) > 0)))) and (not v34.teamUp or v34.teamUp == "rivals") and (v34.awake and 2 or 1) or nil
					local v38
					if v35 and (not v35.summoned and (not v35.arenaNPC and (not v35.copiedKey and (not v35.look and (v35.hp or 0) > 0)))) then
						v38 = (not v35.teamUp or v35.teamUp == "rivals") and (v35.awake and 2 or 1) or nil
					else
						v38 = nil
					end
					v36 = v37 == v38
				end
				if v36 and v34.side == v32 then
					local v39
					if v34 and (not v34.summoned and (not v34.arenaNPC and (not v34.copiedKey and (not v34.look and (v34.hp or 0) > 0)))) then
						v39 = (not v34.teamUp or v34.teamUp == "rivals") and (v34.awake and 2 or 1) or nil
					else
						v39 = nil
					end
					if v39 == v33.form then
						continue
					end
				end
				v_u_7(v33)
				p30.eclipseTracks[v32] = nil
			end
		end
		for _, v40 in pairs(v31) do
			if v40.key ~= "gun" or (not v40 or (v40.summoned or (v40.arenaNPC or (v40.copiedKey or (v40.look or (v40.hp or 0) <= 0)))) or v40.teamUp and v40.teamUp ~= "rivals") then
				continue
			end
			for _, v41 in pairs(v31) do
				if v41.key ~= "goo" then
					continue
				end
				local v42 = v40 and (v41 and (v40.key == "gun" and (v41.key == "goo" and v40.side == v41.side) and (v40 and (not v40.summoned and (not v40.arenaNPC and (not v40.copiedKey and (not v40.look and (v40.hp or 0) > 0)))) and (not v40.teamUp or v40.teamUp == "rivals") and (v40.awake and 2 or 1) or nil)))
				if v42 then
					v42 = (v40 and (not v40.summoned and (not v40.arenaNPC and (not v40.copiedKey and (not v40.look and (v40.hp or 0) > 0)))) and (not v40.teamUp or v40.teamUp == "rivals") and (v40.awake and 2 or 1) or nil) == (v41 and (not v41.summoned and (not v41.arenaNPC and (not v41.copiedKey and (not v41.look and (v41.hp or 0) > 0)))) and (not v41.teamUp or v41.teamUp == "rivals") and (v41.awake and 2 or 1) or nil)
				end
				if not v42 then
					continue
				end
				v_u_29(p30, v40, v41)
			end
		end
	end
end
local function v_u_45(p43) -- name: ready
	-- upvalues: (copy) v_u_2
	if #p43.pages ~= 3 then
		return false
	end
	for _, v44 in ipairs(p43.pages) do
		if v44.Image ~= "" and (v44.IsLoaded or v_u_2:GetAssetFetchStatus(v44.Image) == Enum.AssetFetchStatus.Success) then
			continue
		end
		return false
	end
	return true
end
function v1.Begin(p46, p47, p48, p49, p50) -- name: Begin
	-- upvalues: (copy) v_u_29, (copy) v_u_45
	if p47.link ~= "rivals" or not (p48 and (p49 and (p50 and p50.id))) then
		return false, false
	end
	local v51 = p48.key == "gun" and p48 and p48 or p49
	if v51 == p48 then
		p48 = p49 or p48
	end
	local v52 = v51 and (p48 and (v51.key == "gun" and (p48.key == "goo" and v51.side == p48.side) and (v51 and (not v51.summoned and (not v51.arenaNPC and (not v51.copiedKey and (not v51.look and (v51.hp or 0) > 0)))) and (not v51.teamUp or v51.teamUp == "rivals") and (v51.awake and 2 or 1) or nil)))
	if v52 then
		v52 = (v51 and (not v51.summoned and (not v51.arenaNPC and (not v51.copiedKey and (not v51.look and (v51.hp or 0) > 0)))) and (not v51.teamUp or v51.teamUp == "rivals") and (v51.awake and 2 or 1) or nil) == (p48 and (not p48.summoned and (not p48.arenaNPC and (not p48.copiedKey and (not p48.look and (p48.hp or 0) > 0)))) and (not p48.teamUp or p48.teamUp == "rivals") and (p48.awake and 2 or 1) or nil)
	end
	if not v52 then
		return false, false
	end
	local v53 = p47.kind == "art_pair"
	if not v53 and p47.kind ~= "art_finish" then
		return false, false
	end
	local v54 = v_u_29(p46, v51, p48)
	if not v54 then
		return false, false
	end
	local v55 = p46.clock - p47.time
	local v56 = math.max(0, v55)
	local v57 = v53 and 0.5 or 0.74
	if v57 <= v56 or v54.at and p47.time < v54.at then
		return false, false
	end
	if v54.at == p47.time and v54.open == v53 then
		return v54.visual == true, v54.playing == true
	end
	local v58 = p46.c.p.settings
	local v59
	if v58.fx == true then
		v59 = v_u_45(v54)
	else
		v59 = false
	end
	local v60 = v54.voice and v54.voice.IsReady
	if v60 then
		if v58.sfx == false then
			v60 = false
		else
			v60 = v56 < v57 - 0.04
		end
	end
	if v54.active then
		local v61 = v54.active
		v61.ImageTransparency = 0.999
		v61.Size = UDim2.fromOffset(1, 1)
		v61.Position = UDim2.fromOffset(1, 1)
		v54.active = nil
	end
	if v54.playing then
		v54.voice:Stop()
		v54.playing = nil
	end
	v54.at = nil
	v54.visual = nil
	if v58.fx and not v59 then
		return false, false
	end
	if not (v59 or v60) then
		return false, false
	end
	v54.at = p47.time
	v54.open = v53
	v54.duration = v57
	v54.visual = v59
	v54.foe = p50.id
	local v62, v63 = p46:Point(p50.id, true)
	v54.x = v62
	v54.y = v63
	if v60 then
		local v64 = (v54.form - 1) * 2 + (v53 and 0 or 1)
		local v65 = v54.voice
		v65:Stop()
		v65.PlaybackRegion = NumberRange.new(v64, v64 + (v53 and 0.48 or 0.74))
		v65.TimePosition = v64 + v56
		local v66 = p46.packet
		local v67
		if v66 and v66.paused then
			v67 = 0
		else
			local v68 = v66 and v66.speed or 1
			v67 = math.clamp(v68, 0.5, 3)
		end
		v54.voice.Volume = p46.c.audio.muted and 0 or (p46.c.p.settings.sfxVolume or 8) * 0.038
		v54.voice.PlaybackSpeed = v67
		v65:Play()
		v54.playing = true
	end
	return v59, v54.playing == true
end
local function v_u_75(p69, p70) -- name: hide
	local v71 = p69.views[p70]
	if v71 and not v71.deadAt then
		v71.frame.Visible = false
		v71.shadow.Visible = false
		if v71.healthFrame then
			v71.healthFrame.Visible = false
		end
		local v72 = p69.prestige
		if v72 then
			local v73 = v72.idles
			if v73 then
				v73 = v72.idles[p70]
			end
			if v73 then
				v73.Visible = false
			end
			local v74 = v72.field
			if v74 and v74.active[p70] then
				v74:Hide(p70)
			end
		end
	end
end
function v1.Update(p76, p77, p78) -- name: Update
	-- upvalues: (copy) v_u_75
	if not p76.eclipseTracks then
		return
	end
	for v79, v80 in pairs(p76.eclipseTracks) do
		if not v80.at then
			continue
		end
		local v81 = p76.unitMap[v80.gun]
		local v82 = p76.unitMap[v80.goo]
		local v83 = p77 - v80.at
		local v84 = v81 and (v82 and (v81.key == "gun" and (v82.key == "goo" and v81.side == v82.side) and (v81 and (not v81.summoned and (not v81.arenaNPC and (not v81.copiedKey and (not v81.look and (v81.hp or 0) > 0)))) and (not v81.teamUp or v81.teamUp == "rivals") and (v81.awake and 2 or 1) or nil)))
		if v84 then
			local v85 = v81 and (not v81.summoned and (not v81.arenaNPC and (not v81.copiedKey and (not v81.look and (v81.hp or 0) > 0)))) and (not v81.teamUp or v81.teamUp == "rivals") and (v81.awake and 2 or 1) or nil
			local v86
			if v82 and (not v82.summoned and (not v82.arenaNPC and (not v82.copiedKey and (not v82.look and (v82.hp or 0) > 0)))) then
				v86 = (not v82.teamUp or v82.teamUp == "rivals") and (v82.awake and 2 or 1) or nil
			else
				v86 = nil
			end
			v84 = v85 == v86
		end
		if v84 and ((v81 and (not v81.summoned and (not v81.arenaNPC and (not v81.copiedKey and (not v81.look and (v81.hp or 0) > 0)))) and (not v81.teamUp or v81.teamUp == "rivals") and (v81.awake and 2 or 1) or nil) == v80.form and (v81.side == v79 and (v80.duration > v83 and v83 >= -0.05))) then
			local v87 = math.max(v83, 0)
			if v80.playing then
				if p76.c.p.settings.sfx == false then
					v80.voice:Stop()
					v80.playing = nil
				else
					local v88 = p76.packet
					local v89
					if v88 and v88.paused then
						v89 = 0
					else
						local v90 = v88 and v88.speed or 1
						v89 = math.clamp(v90, 0.5, 3)
					end
					v80.voice.Volume = p76.c.audio.muted and 0 or (p76.c.p.settings.sfxVolume or 8) * 0.038
					v80.voice.PlaybackSpeed = v89
				end
			end
			if not p78 then
				if v80.active then
					local v91 = v80.active
					v91.ImageTransparency = 0.999
					v91.Size = UDim2.fromOffset(1, 1)
					v91.Position = UDim2.fromOffset(1, 1)
					v80.active = nil
				end
				v80.visual = nil
			end
			if not v80.visual then
				continue
			end
			local v92
			if v80.open then
				local v93 = v87 * 18 / 0.48 + 0.00001
				local v94 = math.floor(v93)
				v92 = math.min(17, v94)
			elseif v87 < 0.324 then
				local v95 = v87 / 0.018 + 0.00001
				v92 = math.floor(v95) + 18
			else
				local v96 = (v87 - 0.324) * 18 / 0.416 + 0.00001
				local v97 = math.floor(v96)
				v92 = math.min(17, v97) + 36
			end
			local v98 = v80.pages
			local v99 = v92 / 18
			local v100 = v98[math.floor(v99) + 1]
			if v100 ~= v80.active then
				if v80.active then
					local v101 = v80.active
					v101.ImageTransparency = 0.999
					v101.Size = UDim2.fromOffset(1, 1)
					v101.Position = UDim2.fromOffset(1, 1)
				end
				v80.active = v100
			end
			local v102 = p76.unitMap[v80.foe]
			if v102 and (v102.hp or 0) > 0 then
				local v103, v104 = p76:Point(v80.foe, true)
				v80.x = v103
				v80.y = v104
			end
			local v105 = v80.flip and -1 or 1
			local v106 = 640 * (v80.form == 1 and 124 or 143) / 133
			local v107 = (p76.c.designWidth or 1280) * 0.71
			local v108 = p76.reducedLayers and 708 or 888
			local v109 = math.min(v107, v108, v106)
			local v110 = v109 / 640
			local v111 = v80.x - v105 * ((v80.form == 1 and 404 or 367) - 320) * v110
			local v112 = v80.y - v110 * 88
			local v113, v114
			if v80.open then
				local v115 = v87 / 0.23
				v113 = 1 - math.clamp(v115, 0, 1)
				if not v113 then
					v114 = (v87 - 0.39) / 0.35
					v113 = math.clamp(v114, 0, 1)
				end
			else
				v114 = (v87 - 0.39) / 0.35
				v113 = math.clamp(v114, 0, 1)
			end
			if v113 > 0 then
				local v116, v117 = p76:Point(v80.gun, true)
				local v118, v119 = p76:Point(v80.goo, true)
				local v120 = v113 * v113 * (3 - 2 * v113)
				v111 = v111 + ((v116 + v118) * 0.5 + v105 * v110 * (v80.form == 1 and 171 or 158) - v111) * v120
				v112 = v112 + ((v117 + v119) * 0.5 - v110 * (v80.form == 1 and 83 or 93) - v112) * v120
			end
			v100.Position = UDim2.fromOffset(math.round(v111), (math.round(v112)))
			v100.Size = UDim2.fromOffset(v109, v110 * 332)
			v100.ImageRectSize = Vector2.new(v105 * 320, 166)
			local v121 = Vector2.new
			local v122 = v92 % 3 * 324 + 2 + (v80.flip and 320 or 0)
			local v123 = v92 % 18 / 3
			v100.ImageRectOffset = v121(v122, math.floor(v123) * 170 + 2)
			local v124
			if v80.open then
				v124 = 1
			else
				local v125 = (0.74 - v87) / 0.105
				v124 = math.min(1, v125)
			end
			v100.ImageTransparency = 1 - v124 * (p76.reducedLayers and 0.9 or 1)
			if v124 <= 0.35 then
				continue
			end
			v_u_75(p76, v80.gun)
			v_u_75(p76, v80.goo)
		else
			if v80.active then
				local v126 = v80.active
				v126.ImageTransparency = 0.999
				v126.Size = UDim2.fromOffset(1, 1)
				v126.Position = UDim2.fromOffset(1, 1)
				v80.active = nil
			end
			if v80.playing then
				v80.voice:Stop()
				v80.playing = nil
			end
			v80.at = nil
			v80.visual = nil
		end
	end
end
return v1
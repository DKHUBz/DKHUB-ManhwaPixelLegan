-- Path : ReplicatedStorage.ManhwaPixel.EncoreThrone
local v_u_1 = require(script.Parent.EncoreAtlas)
local v_u_2 = require(script.Parent.EncoreStage)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.Widgets)
local v_u_5 = game:GetService("ContentProvider")
local v_u_6 = math.round
local v_u_7 = math.clamp
local v_u_8 = UDim2.fromOffset
local v_u_9 = Vector2.new(0.5, 0.5)
local v_u_10 = Color3.fromHex
local v_u_11 = {
	v_u_10("ffc8ee"),
	v_u_10("df8dff"),
	v_u_10("9952e2"),
	v_u_10("fff1ff")
}
local function v_u_17(p12, p13) -- name: fade
	local v14 = Instance.new("UIGradient")
	local v15 = {}
	for _, v16 in p13 do
		v15[#v15 + 1] = NumberSequenceKeypoint.new(v16[1], v16[2])
	end
	v14.Transparency = NumberSequence.new(v15)
	v14.Parent = p12
	return v14
end
return function(p_u_18, p19, p_u_20, p_u_21, p_u_22, p23, p24, p_u_25)
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_9, (copy) v_u_3, (copy) v_u_1, (copy) v_u_8, (copy) v_u_6, (copy) v_u_2, (copy) v_u_11, (copy) v_u_5, (copy) v_u_17, (copy) v_u_7
	local v26 = p_u_20.AbsoluteSize
	if v26.X < 2 or (v26.Y < 2 or p19.AbsoluteSize.Y < 2) then
		return false
	end
	local v27 = p19.AbsoluteSize.Y / 580
	local v28 = v26.X / v27
	local v_u_29 = math.ceil(v28) + 4
	local v30 = v26.Y / v27
	local v_u_31 = math.ceil(v30) + 4
	local v_u_32 = v_u_4.Frame(p19, "EclipseV03", 460, 320, v_u_29, v_u_31, v_u_10("050312"))
	v_u_32.AnchorPoint = v_u_9
	v_u_32.ClipsDescendants = true
	local v33 = v_u_32.ZIndex
	local v_u_34 = v_u_3.Frame(v_u_32, "Singularity", 0, 0, v_u_29, v_u_31)
	v_u_34.ZIndex = v33 + 4
	local v35 = v_u_31 * 2.015873015873016
	local v36 = math.min(v_u_29, v35)
	local v37 = v36 * 252 / 508
	local v_u_38 = {}
	local v_u_39 = {}
	for v40, v41 in ipairs(v_u_1.Divine) do
		local v42 = "Eclipse" .. v40
		local v43 = v33 + 5
		local v44 = Instance.new("ImageLabel")
		v44.Name = v42
		v44.BackgroundTransparency = 1
		v44.BorderSizePixel = 0
		v44.Image = v41
		v44.ResampleMode = Enum.ResamplerMode.Pixelated
		v44.ZIndex = v43
		v44.Parent = v_u_34
		v44.Position = v_u_8(18, 18)
		v44.Size = v_u_8(4, 4)
		v44.ImageTransparency = 0.99
		v44.ImageRectSize = Vector2.new(508, 252)
		v44.ImageRectOffset = Vector2.new(2, 2)
		v44.Visible = true
		v_u_38[v40] = v44
		v_u_39[#v_u_39 + 1] = v44
	end
	local v45 = v_u_31 * 2.204
	local v_u_46 = math.min(v_u_29, v45)
	local v_u_47 = v_u_46 / 2.204
	local v_u_48 = v_u_3.Frame(v_u_32, "EclipsePlate", v_u_6((v_u_29 - v_u_46) * 0.5), v_u_6((v_u_31 - v_u_47) * 0.5), v_u_6(v_u_46), (v_u_6(v_u_47)))
	v_u_48.ClipsDescendants = true
	v_u_48.ZIndex = v33 + 2
	v_u_48.Visible = true
	local v_u_49 = Instance.new("ImageLabel")
	v_u_49.Name = "PaintedThrone"
	v_u_49.BackgroundTransparency = 1
	v_u_49.BorderSizePixel = 0
	v_u_49.Image = "rbxassetid://130791449744328"
	v_u_49.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_49.ZIndex = 1
	v_u_49.Parent = v_u_48
	v_u_49.Size = v_u_8(4, 4)
	v_u_49.ImageTransparency = 0.99
	v_u_39[#v_u_39 + 1] = v_u_49
	local v_u_50 = v_u_2.voice(p_u_18, v_u_32)
	if v_u_50 then
		v_u_39[#v_u_39 + 1] = v_u_50
	end
	local v51 = v_u_3.Text(v_u_34, "EclipseLoading", "\226\156\166", v_u_29 * 0.5 - 28, v_u_31 * 0.5 - 28, 56, 56, 26, v_u_11[1], Enum.TextXAlignment.Center)
	local v52 = os.clock() + 4.5
	local v_u_53
	if v_u_50 then
		if p_u_18.p.settings.sfx == false or p_u_18.p.settings.sfxVolume == 0 then
			v_u_53 = false
		else
			v_u_53 = not p_u_18.audio.muted
		end
	else
		v_u_53 = v_u_50
	end
	task.spawn(function()
		-- upvalues: (ref) v_u_5, (copy) v_u_39
		local function v54()
			-- upvalues: (ref) v_u_5, (ref) v_u_39
			v_u_5:PreloadAsync(v_u_39)
		end
		pcall(v54)
	end)
	local function v58() -- name: loaded
		-- upvalues: (copy) v_u_38, (ref) v_u_5, (copy) v_u_49
		for v55 = 1, 10 do
			local v56 = v_u_38[v55]
			if v56.IsLoaded or v_u_5:GetAssetFetchStatus(v56.Image) == Enum.AssetFetchStatus.Success then
				continue
			end
			return false
		end
		local v57 = v_u_49
		return v57.IsLoaded or v_u_5:GetAssetFetchStatus(v57.Image) == Enum.AssetFetchStatus.Success
	end
	while p_u_22() do
		local v59
		if v58() then
			if v_u_53 then
				v59 = not v_u_50.IsReady
			else
				v59 = v_u_53
			end
		else
			v59 = true
		end
		if not v59 or os.clock() >= v52 then
			break
		end
		v51.Rotation = os.clock() * 130 % 360
		task.wait(0.033)
	end
	if not p_u_22() then
		return true
	end
	if not v58() then
		v_u_32:Destroy()
		return false
	end
	v51:Destroy()
	for _, v60 in ipairs(v_u_38) do
		v60.Visible = false
		v60.ImageTransparency = 0
		v60.Position = v_u_8(v_u_6((v_u_29 - v36) * 0.5), (v_u_6((v_u_31 - v37) * 0.5)))
		v60.Size = v_u_8(v_u_6(v36), (v_u_6(v37)))
	end
	v_u_48.Visible = false
	v_u_49.ImageTransparency = 0
	v_u_49.Size = UDim2.fromScale(1, 1)
	local v61 = v_u_4.Frame(v_u_48, "LeftShade", 0, 0, v_u_6(v_u_46 * 0.53), v_u_6(v_u_47), v_u_10("0b051b"))
	v61.ZIndex = 2
	v_u_17(v61, {
		{ 0, 0.04 },
		{ 0.43, 0.12 },
		{ 0.65, 0.32 },
		{ 1, 1 }
	})
	local v_u_62 = v_u_38[10]
	v_u_62.Parent = v_u_48
	v_u_62.ZIndex = 6
	v_u_62.Name = "DivineInscription"
	v_u_62.ImageRectSize = Vector2.new(252, 205)
	v_u_62.Size = v_u_8(v_u_6(v_u_46 * 252 / 640), (v_u_6(v_u_47 * 205 / 292)))
	v_u_62.Position = v_u_8(v_u_6(v_u_46 * 8 / 640), (v_u_6(v_u_47 * 28 / 292)))
	local v_u_63 = v_u_4.Frame(v_u_48, "RoseSheen", -700, 0, v_u_6(v_u_46 * 0.36), v_u_6(v_u_47), v_u_11[1])
	v_u_63.ZIndex = 5
	v_u_17(v_u_63, {
		{ 0, 1 },
		{ 0.41, 0.99 },
		{ 0.5, 0.68 },
		{ 0.59, 0.97 },
		{ 1, 1 }
	}).Rotation = 22
	local v_u_64 = {}
	for v65 = 1, 52 do
		local v66 = v_u_4.Frame(v_u_48, "Ash", 0, 0, v65 % 5 == 0 and 6 or 3, v65 % 3 == 0 and 7 or 3, v_u_11[v65 % 4 + 1])
		v66.ZIndex = 4
		v66.AnchorPoint = v_u_9
		v66.Rotation = 45
		v_u_64[v65] = v66
	end
	local function v_u_77(p67) -- name: illuminate
		-- upvalues: (copy) v_u_63, (ref) v_u_8, (copy) v_u_46, (ref) v_u_6, (copy) v_u_64, (copy) v_u_47
		v_u_63.Position = v_u_8(v_u_6(v_u_46 * (p67 * 0.52 % 2 - 0.49)), 0)
		for v68, v69 in ipairs(v_u_64) do
			local v70 = (v68 * 0.618 + p67 * (0.12 + 0.017 * (v68 % 5))) % 1
			local v71 = v68 * 0.477
			local v72 = v68 + 2 * v70
			local v73 = (v71 + math.sin(v72) * 0.06 - v70 * 0.071) % 1
			local v74 = 1 - v70
			local v75
			if v73 < 0.4 and (v74 > 0.18 and v74 < 0.78) then
				v75 = true
			elseif v73 > 0.49 and v73 < 0.85 then
				v75 = v74 < 0.67
			else
				v75 = false
			end
			v69.Visible = not v75
			v69.Position = v_u_8(v_u_6(v73 * v_u_46), (v_u_6(v74 * v_u_47)))
			local v76 = 3.141592653589793 * v70
			v69.BackgroundTransparency = 1 - math.sin(v76) * 0.85
		end
	end
	local v_u_78 = v_u_4.Frame(v_u_32, "Fracture", 0, 0, v_u_29, v_u_31, v_u_10("ffe2fd"))
	v_u_78.ZIndex = v33 + 6
	v_u_78.Visible = false
	local v_u_79 = {}
	for v80 = 1, 2 do
		local v81 = v_u_4.Frame(v_u_32, "CoronalRift", 0, 0, v_u_6(v_u_46 * 0.025), v_u_31 * 2, v_u_10("fee7ff"))
		v81.AnchorPoint = v_u_9
		v81.Rotation = 26
		v81.ZIndex = v33 + 5
		v81.Visible = false
		v_u_17(v81, {
			{ 0, 1 },
			{ 0.35, 0.45 },
			{ 0.5, 0 },
			{ 0.65, 0.45 },
			{ 1, 1 }
		})
		v_u_79[v80] = v81
	end
	local v_u_82 = os.clock()
	local v_u_83 = -1
	local v_u_84 = false
	local v_u_85 = false
	if v_u_53 then
		v_u_53 = v_u_50.IsReady
	end
	local v86 = v_u_3.Frame(v_u_32, "RevealSingle", 0, 0, 0, 0)
	v86.Visible = false
	p24.Parent = v86
	p_u_20:SetAttribute("RevealStyle", "EclipseV03")
	p23.Text = ""
	local function v114(p87) -- name: update
		-- upvalues: (copy) v_u_53, (ref) v_u_2, (copy) p_u_18, (copy) v_u_50, (copy) p_u_25, (ref) v_u_83, (copy) v_u_38, (ref) v_u_84, (copy) p_u_20, (copy) p_u_21, (ref) v_u_85, (copy) v_u_48, (copy) v_u_34, (ref) v_u_7, (copy) v_u_29, (ref) v_u_6, (copy) v_u_79, (ref) v_u_8, (copy) v_u_46, (copy) v_u_31, (copy) v_u_78, (copy) v_u_62, (copy) v_u_77
		if v_u_53 then
			v_u_2.sync(p_u_18, v_u_50, "divine", p87, nil, 0.86)
		end
		if p87 < 4.6 then
			local v88 = p87 / 4.6 * 72
			local v89 = math.floor(v88)
			local v90 = math.min(71, v89)
			local v91 = not p_u_25 and (v90 >= 43 and v90 <= 47) and 48 or v90
			if v91 ~= v_u_83 then
				local v92 = v91 / 8
				local v93 = math.floor(v92) + 1
				local v94 = v_u_38[v93]
				local v95 = Vector2.new
				local v96 = v91 % 2 * 512 + 2
				local v97 = v91 % 8 / 2
				v94.ImageRectOffset = v95(v96, math.floor(v97) * 256 + 2)
				v94.Visible = true
				if v_u_83 >= 0 then
					local v98 = v_u_83 / 8
					if math.floor(v98) ~= v93 - 1 then
						local v99 = v_u_38
						local v100 = v_u_83 / 8
						v99[math.floor(v100) + 1].Visible = false
					end
				end
				if not v_u_53 and v91 == 0 then
					p_u_18.audio:Play("summon_charge", true)
				end
				v_u_83 = v91
			end
			if p87 >= 2.7 and not v_u_84 then
				v_u_84 = true
				p_u_20:SetAttribute("RevealPhase", "reveal")
				p_u_20:SetAttribute("RevealKey", p_u_21.key)
				if not v_u_53 then
					p_u_18.audio:Play("awaken", true)
				end
			end
		else
			local v101 = p87 - 4.6
			if not v_u_85 then
				v_u_85 = true
				v_u_48.Visible = true
				v_u_34:Destroy()
				if not v_u_84 then
					p_u_20:SetAttribute("RevealPhase", "reveal")
					p_u_20:SetAttribute("RevealKey", p_u_21.key)
				end
				if not v_u_53 then
					p_u_18.audio:Play("level_up", true)
				end
			end
			local v102 = 1 - (1 - v_u_7(v101 / 0.56, 0, 1)) ^ 3
			local v103 = math.max(0.002, v102)
			local v104 = v_u_6(v_u_29 * 0.5)
			for v105, v106 in ipairs(v_u_79) do
				v106.Visible = v101 < 0.56
				v106.Position = v_u_8(v104 + (v105 == 1 and -1 or 1) * v_u_46 * 0.83 * v103, v_u_31 * 0.5)
			end
			local v107 = v_u_78
			local v108 = p_u_25
			if v108 then
				v108 = v101 < 0.38
			end
			v107.Visible = v108
			v_u_78.BackgroundTransparency = 1 - (1 - v_u_7(v101 / 0.38, 0, 1)) ^ 3
			if v101 >= 0.32 then
				v_u_62.Visible = true
				local v109 = v_u_7(v_u_6((v101 - 0.32) / 0.098), 0, 15)
				local v110 = v_u_62
				local v111 = Vector2.new
				local v112 = v109 % 4 * 256 + 2
				local v113 = v109 / 4
				v110.ImageRectOffset = v111(v112, math.floor(v113) * 254 + 2)
			end
			v_u_77(v101)
		end
	end
	while p_u_22() and (v_u_32.Parent and os.clock() - v_u_82 < 6.52) do
		v114(os.clock() - v_u_82)
		task.wait(0.016)
	end
	if not (p_u_22() and v_u_32.Parent) then
		return true
	end
	local v115 = os.clock() - v_u_82
	v114((math.max(6.52, v115)))
	local v116 = v_u_3.Text
	local v117 = p_u_21.sealed and "SEALED DIVINE IN BAG" or (p_u_21.new and "NEW HUNTER" or (p_u_21.refund or "COPY / HUNTERS > GRADE UP"))
	local v118 = v_u_47 * 0.81
	local v119 = v_u_46 * 0.425
	local v120 = v_u_47 * 0.1
	local v121 = v_u_6(v_u_47 * 0.032)
	v116(v_u_48, "RevealStatus", v117, 0, v118, v119, v120, math.max(15, v121), v_u_11[1], Enum.TextXAlignment.Center).ZIndex = 8
	task.spawn(function()
		-- upvalues: (copy) v_u_32, (copy) p_u_22, (copy) v_u_82, (copy) v_u_77, (copy) v_u_53, (ref) v_u_2, (copy) p_u_18, (copy) v_u_50
		while v_u_32.Parent and p_u_22() do
			local v122 = os.clock() - v_u_82
			v_u_77(v122 - 4.6)
			if v_u_53 and v122 < 9.04 then
				v_u_2.sync(p_u_18, v_u_50, "divine", v122, nil, 0.86)
			end
			task.wait(0.04)
		end
	end)
	return true
end
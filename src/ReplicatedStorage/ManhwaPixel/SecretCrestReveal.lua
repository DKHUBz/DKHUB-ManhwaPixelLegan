-- Path : ReplicatedStorage.ManhwaPixel.SecretCrestReveal
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = game:GetService("RunService")
local v4 = {}
local function v_u_6(p5) -- name: rgb
	return Color3.fromHex(p5)
end
local v_u_7 = Color3.fromHex("fffde9")
local v_u_8 = Vector2.new(0.5, 0.5)
local v_u_9 = UDim2.fromOffset
local function v_u_15(p10, p11, p12, p13) -- name: grade
	local v14 = Instance.new("UIGradient")
	v14.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, p11), ColorSequenceKeypoint.new(0.5, p12), ColorSequenceKeypoint.new(1, p13) })
	v14.Parent = p10
	return v14
end
local function v_u_25(p16, p17, p18, p19, p20, p21, p22, p23) -- name: caption
	-- upvalues: (copy) v_u_2, (copy) v_u_9
	local v24 = v_u_2.Text(p16, p17, p18, 0, p19, p20, p21, p22, p23, Enum.TextXAlignment.Center)
	v24.AnchorPoint = Vector2.new(0.5, 0)
	v24.Position = v_u_9(480, p19)
	v24.ZIndex = 18
	return v24
end
function v4.Show(p_u_26, p27, p28) -- name: Show
	-- upvalues: (copy) v_u_15, (copy) v_u_6, (copy) v_u_2, (copy) v_u_8, (copy) v_u_7, (copy) v_u_1, (copy) v_u_25, (copy) v_u_9, (copy) v_u_3
	local v29 = p_u_26.gui
	local v_u_30 = p_u_26.overlay
	if v29 and (v_u_30 and (p27.r == 5 and not v29:FindFirstChild("SecretCrestReveal"))) then
		local v_u_31 = p_u_26.p.settings or {}
		local v_u_32 = p27.id == "celestial"
		local v33 = Color3.fromHex(v_u_32 and "ffdf87" or "ff81ec")
		local v34 = Color3.fromHex(v_u_32 and "64faff" or "9e57ff")
		local v35 = Color3.fromHex(v_u_32 and "0675aa" or "511cb7")
		local v_u_36 = v_u_31.fx ~= false
		local v_u_37 = Instance.new("TextButton")
		v_u_37.Name = "SecretCrestReveal"
		v_u_37.Text = ""
		v_u_37.BorderSizePixel = 0
		v_u_37.AutoButtonColor = false
		v_u_37.Active = true
		v_u_37.ZIndex = 9400
		v_u_37.Size = UDim2.fromScale(1, 1)
		v_u_37.BackgroundColor3 = Color3.fromHex("ffffff")
		v_u_37.BackgroundTransparency = 1
		v_u_37:SetAttribute("Crest", p27.id)
		v_u_37:SetAttribute("Hunter", p28)
		v_u_15(v_u_37, Color3.fromHex("030617"), Color3.fromHex(v_u_32 and "0d2942" or "220f43"), v_u_6("030415")).Rotation = 90
		local v38 = v_u_2.Frame(v_u_37, "CrownStage", 0, 0, 960, 640)
		v38.Position = UDim2.fromScale(0.5, 0.5)
		v38.AnchorPoint = v_u_8
		local v_u_39 = Instance.new("UIScale")
		v_u_39.Parent = v38
		v_u_37:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: resize
			-- upvalues: (copy) v_u_37, (copy) v_u_39
			local v40 = v_u_37.AbsoluteSize
			local v41 = v_u_39
			local v42 = v40.X / 960
			local v43 = v40.Y / 640
			local v44 = math.min(v42, v43)
			v41.Scale = math.max(0.01, v44)
		end)
		local v45 = v_u_2.Frame(v38, "CrownLight", 480, 253, 0, 0)
		local v46 = Random.new(v_u_32 and 605 or 127)
		local v_u_47 = {}
		local v_u_48 = {}
		local v_u_49 = {}
		if v_u_36 then
			for v50 = 1, 18 do
				local v51 = v_u_7
				local v52 = v_u_1.Frame(v45, "Sunbeam", 0, 0, 1, 1, v51)
				v52.AnchorPoint = v_u_8
				v52.ZIndex = 2
				v_u_15(v52, v35, v34, v33).Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1) })
				v_u_47[v50] = v52
			end
			for v53 = -1, 1, 2 do
				for v54 = 1, 6 do
					local v55 = v_u_7
					local v56 = v_u_1.Frame(v45, v_u_32 and "AuroraFeather" or "RiftShard", 0, 0, 1, 1, v55)
					v56.AnchorPoint = v_u_8
					v56.ZIndex = 3
					v56.Rotation = 45
					local v57 = v_u_15(v56, v35, v34, v33)
					v57.Rotation = v53 * 45
					local v58 = v_u_7
					local v59 = v_u_1.Frame(v56, "Facet", 0, 0, 1, 1, v58)
					v59.AnchorPoint = v_u_8
					v59.ZIndex = 4
					v59.Size = UDim2.fromScale(0.76, 0.76)
					v59.Position = UDim2.fromScale(0.5, 0.5)
					v_u_15(v59, v35, Color3.fromHex(v_u_32 and "194872" or "281145"), v34).Rotation = 90
					if v_u_32 then
						local v60 = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 1),
							NumberSequenceKeypoint.new(0.21, 0),
							NumberSequenceKeypoint.new(0.77, 0.08),
							NumberSequenceKeypoint.new(1, 1)
						})
						v57.Rotation = v53 == 1 and 0 or 180
						v57.Transparency = v60
						v59.Rotation = -v53 * 5
						v59.Size = UDim2.fromScale(0.87, 0.53)
						local v61 = v_u_1.Frame(v56, "Quill", 0, 0, 13, 13, v33)
						v61.AnchorPoint = v_u_8
						v61.ZIndex = 5
						v61.Rotation = 45
						v61.Position = UDim2.fromScale(v53 == 1 and 0.96 or 0.04, 0.5)
					end
					local v62 = v_u_7
					local v63 = v_u_1.Frame(v56, "Spark", 0, 0, 1, 1, v62)
					v63.AnchorPoint = v_u_8
					v63.ZIndex = 5
					v63.Size = UDim2.fromScale(v_u_32 and 0.54 or 0.4, v_u_32 and 0.18 or 0.4)
					v63.Position = UDim2.fromScale(0.5, 0.5)
					table.insert(v_u_48, {
						["side"] = v53,
						["n"] = v54,
						["f"] = v56
					})
				end
			end
			for v64 = 1, 32 do
				local v65 = v64 % 3 == 1 and v_u_7
				if not v65 then
					if v64 % 3 == 2 then
						v65 = v33 or v34
					else
						v65 = v34
					end
				end
				local v66 = v_u_1.Frame(v45, "Stardust", 0, 0, 5, 5, v65)
				v66.AnchorPoint = v_u_8
				v66.ZIndex = 9
				v66.Rotation = 45
				if v64 % 4 == 0 then
					for _, v67 in { 0, 90 } do
						local v68 = v_u_7
						local v69 = v_u_1.Frame(v66, "Glint", 0, 0, 2, 20, v68)
						v69.AnchorPoint = v_u_8
						v69.ZIndex = 1
						v69.Rotation = 45 + v67
						v69.Position = UDim2.fromScale(0.5, 0.5)
						v69.Size = UDim2.fromScale(0.32, 3.6)
					end
				end
				local v70 = v46:NextNumber(0, 6.283185307179586)
				v_u_49[v64] = {
					["f"] = v66,
					["x"] = math.cos(v70),
					["y"] = math.sin(v70),
					["r"] = v46:NextNumber(160, 450),
					["size"] = v46:NextInteger(4, 10)
				}
			end
		end
		local v_u_71 = v_u_1.CrestIcon(v45, p27, 0, 0, 264)
		v_u_71.Name = "Crown"
		v_u_71.AnchorPoint = v_u_8
		v_u_71.ZIndex = 8
		v_u_71.CrestArt.ResampleMode = Enum.ResamplerMode.Pixelated
		local v_u_72 = Instance.new("UIScale")
		v_u_72.Parent = v_u_71
		local v73 = v_u_7
		local v_u_74 = v_u_1.Frame(v45, "Lens", 0, 0, 1, 1, v73)
		v_u_74.AnchorPoint = v_u_8
		v_u_74.ZIndex = 12
		v_u_15(v_u_74, v34, v_u_7, v33).Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
		local v_u_75 = v_u_25(v38, "Rarity", "SECRET CREST", 26, 830, 66, 42, v_u_7)
		local v_u_76 = v_u_25(v38, "CrownName", p27.name, 396, 910, 70, 48, v_u_7)
		v_u_15(v_u_75, v34, v_u_7, v34)
		local v_u_77 = v_u_15(v_u_76, v33, v_u_7, v33)
		local v78 = string.split(v_u_1.CrestStats(p27.stats), "   ")
		local v_u_79 = v_u_25(v38, "CrownBonus", table.concat(v78, "   ", 1, 3), 470, 900, 41, 24, v_u_6("abffdc"))
		local v_u_80 = v_u_25(v38, "CrownBonus2", table.concat(v78, "   ", 4, 6), 514, 900, 41, 24, v_u_6("abffdc"))
		local v_u_81 = v_u_25(v38, "Continue", "TAP TO CONTINUE", 574, 700, 38, 19, v_u_7)
		local v_u_82 = 0
		local v_u_83 = false
		local v_u_84 = false
		local function v_u_156(p85) -- name: paint
			-- upvalues: (copy) v_u_37, (copy) v_u_72, (copy) v_u_36, (copy) v_u_71, (ref) v_u_9, (copy) v_u_74, (copy) v_u_31, (copy) v_u_47, (copy) v_u_32, (copy) v_u_48, (copy) v_u_49, (copy) v_u_75, (copy) v_u_76, (copy) v_u_77, (copy) v_u_79, (copy) v_u_80, (copy) v_u_81, (ref) v_u_83, (copy) p_u_26, (ref) v_u_84
			local v86 = (p85 - 0) / 0.55
			local v87 = math.clamp(v86, 0, 1)
			local v88 = (p85 - 0.55) / 0.5700000000000001
			local v89 = 1 - (1 - math.clamp(v88, 0, 1)) ^ 3
			local v90 = (p85 - 0.75) / 0.53
			local v91 = math.clamp(v90, 0, 1)
			local v92 = v_u_37
			local v93 = (p85 - 0) / 0.42
			v92.BackgroundTransparency = 0.94 - 0.87 * (1 - (1 - math.clamp(v93, 0, 1)) ^ 3)
			v_u_72.Scale = v_u_36 and (0.08 + v89 * 1.1 - 0.18 * v91 or 1) or 1
			local v94 = v_u_71.CrestArt
			local v95 = (p85 - 0.52) / 0.26
			v94.ImageTransparency = 1 - (1 - (1 - math.clamp(v95, 0, 1)) ^ 3)
			local v96 = v_u_71
			local v97 = v_u_9
			local v98 = 0
			local v99
			if v_u_36 then
				local v100 = p85 * 3
				local v101 = math.sin(v100) * 5
				v99 = math.floor(v101) or 0
			else
				v99 = 0
			end
			v96.Position = v97(v98, v99)
			local v102 = p85 - 0.59
			local v103 = 1 - math.abs(v102) / 0.32
			local v104 = math.max(0, v103)
			local v105 = v_u_74
			local v106 = v_u_36
			if v106 then
				v106 = v104 > 0
			end
			v105.Visible = v106
			v_u_74.Size = v_u_9(v104 * 790 + 80, v104 * 12 + 3)
			v_u_74.BackgroundTransparency = v_u_31.flash == false and 1 or 1 - v104 * 0.89
			for v107, v108 in ipairs(v_u_47) do
				local v109 = v107 * 20 + (v_u_32 and 1 or -1) * p85 * 5
				local v110 = (v107 % 2 == 0 and 380 or 245) * (0.24 + 0.76 * v89)
				local v111 = v110 * 0.51
				local v112 = v_u_9
				local v113 = math.rad(v109)
				local v114 = math.cos(v113) * v111
				local v115 = math.rad(v109)
				v108.Position = v112(v114, math.sin(v115) * v111 * 0.62)
				v108.Size = v_u_9(v110, v107 % 3 == 1 and 46 or 21)
				v108.Rotation = v109
				local v116 = v107 + p85 * 3
				v108.BackgroundTransparency = 0.95 - v89 * (math.sin(v116) * 0.06 + 0.13)
			end
			for _, v117 in ipairs(v_u_48) do
				local v118 = v117.n
				local v119 = v117.f
				local v120 = 0.49 + v118 * 0.038
				local v121 = 1.15 + v118 * 0.035
				local v122 = (p85 - v120) / (v121 - v120)
				local v123 = 1 - (1 - math.clamp(v122, 0, 1)) ^ 3
				local v124, v125
				if v_u_32 then
					v124 = 266 - 20 * v118
					v125 = -92 + 34 * v118
				else
					local v126 = v118 * 0.45
					v124 = math.sin(v126) * 103 + 140
					v125 = -157 + v118 * 43
				end
				local v127 = (v_u_32 and 245 - v118 * 29 or 25 + 10 * (v118 % 3)) * v123
				v119.Visible = v123 > 0
				local v128 = v_u_9
				local v129 = v117.side * v124 * v123
				local v130 = v125 * v123
				local v131 = p85 * 2 + v118
				v119.Position = v128(v129, v130 + math.sin(v131) * 6)
				local v132 = v_u_9
				local v133 = math.max(1, v127)
				local v134 = 1
				if v_u_32 then
					v127 = 18 * v123 or v127
				end
				v119.Size = v132(v133, (math.max(v134, v127)))
				v119.Rotation = v117.side * (v_u_32 and -38 + v118 * 6 or 45) + v117.side * (1 - v123) * 70
			end
			for v135, v136 in ipairs(v_u_49) do
				local v137 = p85 < 0.55 and (1 - v87) * v136.r or v136.r * v89
				local v138 = v136.size
				local v139 = p85 * 4 + v135
				local v140 = v138 * (math.sin(v139) * 0.34 + 0.66)
				local v141 = v136.f
				local v142 = v_u_9
				local v143 = v137 * v136.x
				local v144 = math.floor(v143)
				local v145 = v137 * v136.y * 0.49 + (v_u_32 and -1 or 1) * p85 * 6
				v141.Position = v142(v144, (math.floor(v145)))
				v136.f.Size = v_u_9(v140, v140)
				local v146 = v136.f
				local v147 = v136.f.Position.Y.Offset
				v146.Visible = math.abs(v147) < 154
			end
			v_u_75.Visible = p85 > 0.57
			v_u_75.Position = v_u_9(480, 13 + 15 * v89)
			v_u_76.Visible = p85 > 0.77
			local v148 = v_u_76
			local v149 = v_u_9
			local v150 = (p85 - 0.77) / 0.4099999999999999
			v148.Position = v149(480, 424 - 28 * (1 - (1 - math.clamp(v150, 0, 1)) ^ 3))
			local v151 = v_u_77
			local v152 = Vector2.new
			local v153 = (p85 - 1.5) * 1.25
			v151.Offset = v152(math.clamp(v153, -1, 1), 0)
			v_u_79.Visible = p85 > 1.04
			v_u_80.Visible = p85 > 1.11
			v_u_81.Visible = p85 > 1.28
			if p85 >= 0.56 and not v_u_83 then
				v_u_83 = true
				v_u_37:SetAttribute("Phase", "unseal")
				if p_u_26.audio and v_u_31.sfx ~= false then
					local v154 = p_u_26.audio.Play
					local v155 = p_u_26.audio
					pcall(v154, v155, "reveal_mythic", true)
				end
			end
			if p85 >= 1.28 and not v_u_84 then
				v_u_84 = true
				v_u_37:SetAttribute("Phase", "result")
			end
		end
		local v_u_157 = nil
		local v_u_158 = 0
		v_u_2.OnRevealTap(v_u_37, function()
			-- upvalues: (ref) v_u_84, (ref) v_u_157, (copy) v_u_37
			if v_u_84 then
				if v_u_157 then
					v_u_157:Disconnect()
					v_u_157 = nil
				end
				v_u_37:Destroy()
			end
		end)
		v_u_37.Destroying:Connect(function()
			-- upvalues: (ref) v_u_157
			if v_u_157 then
				v_u_157:Disconnect()
				v_u_157 = nil
			end
		end)
		v_u_37:SetAttribute("Phase", "charge")
		v_u_37.Parent = v29
		local v159 = v_u_37.AbsoluteSize
		local v160 = v159.X / 960
		local v161 = v159.Y / 640
		local v162 = math.min(v160, v161)
		v_u_39.Scale = math.max(0.01, v162)
		local v_u_163 = v_u_36 and 0 or 1.35
		v_u_156(v_u_163)
		if v_u_36 then
			local v164 = v_u_32 and "summon_charge" or "finish_dark"
			if p_u_26.audio and v_u_31.sfx ~= false then
				local v165 = p_u_26.audio.Play
				local v166 = p_u_26.audio
				pcall(v165, v166, v164, true)
			end
		end
		v_u_157 = v_u_3.Heartbeat:Connect(function(p167)
			-- upvalues: (copy) v_u_36, (ref) v_u_82, (ref) v_u_158, (copy) v_u_71, (copy) p_u_26, (copy) v_u_30, (copy) v_u_37, (ref) v_u_157, (copy) v_u_156, (copy) v_u_163
			if v_u_36 and (v_u_82 >= 0.39 and (v_u_82 < 0.54 and (v_u_158 < 1 and not v_u_71.CrestArt.IsLoaded))) then
				v_u_158 = v_u_158 + p167
			else
				v_u_82 = v_u_82 + p167
			end
			if v_u_82 >= 4.6 or (p_u_26.overlay ~= v_u_30 or (p_u_26.modalPage ~= "crests" or not v_u_37.Parent)) then
				if v_u_157 then
					v_u_157:Disconnect()
					v_u_157 = nil
				end
				v_u_37:Destroy()
			else
				v_u_156(v_u_82 + v_u_163)
			end
		end)
		return v_u_37
	end
end
return v4
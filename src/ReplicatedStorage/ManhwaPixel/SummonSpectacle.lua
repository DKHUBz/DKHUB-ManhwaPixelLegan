-- Path : ReplicatedStorage.ManhwaPixel.SummonSpectacle
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.GameData)
local v_u_4 = game:GetService("TweenService")
local v_u_5 = v_u_1.C
local v_u_6 = Color3.new(1, 1, 1)
local v_u_7 = Vector2.new
local v_u_8 = UDim2.fromOffset
local v_u_9 = Color3.fromHex
local v_u_10 = Enum.TextXAlignment.Center
local function v_u_20(p11, p12, p13, p14, p15, p16, p17) -- name: streak
	-- upvalues: (copy) v_u_1, (copy) v_u_7
	local v18 = v_u_1.Frame(p11, "Ray", p12, p13, p14, p15, p16)
	v18.AnchorPoint = v_u_7(0.5, 0.5)
	v18.Rotation = p17
	local v19 = Instance.new("UIGradient")
	v19.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.03), NumberSequenceKeypoint.new(1, 1) })
	v19.Parent = v18
	return v18
end
local function v_u_36(p21, p22, p23, p24, p25) -- name: star
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_7, (copy) v_u_6
	local v26 = v_u_2.Frame(p21, "Glint", p22, p23, 0, 0)
	local v27 = v_u_1.Frame(v26, "Spark", 0, 0, p24, p24, p25)
	v27.AnchorPoint = v_u_7(0.5, 0.5)
	v27.Rotation = 45
	local v28 = p24 * 0.32
	local v29 = math.max(2, v28)
	local v30 = p24 * 2.9
	local v31 = v_u_6
	v_u_1.Frame(v26, "Spark", 0, 0, v29, v30, v31).AnchorPoint = v_u_7(0.5, 0.5)
	local v32 = p24 * 2.4
	local v33 = p24 * 0.32
	local v34 = math.max(2, v33)
	local v35 = v_u_6
	v_u_1.Frame(v26, "Spark", 0, 0, v32, v34, v35).AnchorPoint = v_u_7(0.5, 0.5)
	return v26
end
local function v_u_51(p37, p38, p39, p40) -- name: burst
	-- upvalues: (copy) v_u_20, (copy) v_u_6, (copy) v_u_8, (copy) v_u_4
	for v41 = 1, 14 do
		local v42 = v41 * 3.141592653589793 / 7
		local v43 = v_u_20
		local v44 = 64
		local v45 = v41 % 3 * 4 + 5
		local v46
		if v41 % 2 == 0 then
			v46 = v_u_6 or p40
		else
			v46 = p40
		end
		local v47 = v43(p37, p38, p39, v44, v45, v46, (math.deg(v42)))
		local v48 = v41 % 4 * 106 + 440
		local v49 = v41 % 5 * 0.055 + 0.54
		local v50 = {
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["Position"] = v_u_8(p38 + math.cos(v42) * v48, p39 + math.sin(v42) * v48),
			["Size"] = v_u_8(295, 2)
		}
		v_u_4:Create(v47, TweenInfo.new(v49, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v50):Play()
	end
end
local v_u_52 = {
	["gun"] = "e4edff",
	["goo"] = "52ffe5",
	["seolhwa"] = "53fddd",
	["enryu"] = "ff3648",
	["shadow"] = "76f0ff",
	["regressor"] = "69ffd4",
	["cheon"] = "ff6999",
	["urek"] = "fff4bd",
	["thomas"] = "ffc451",
	["sage"] = "ffcc49"
}
local function v_u_66(p53, p54, p55, p56, p57, p58, p59, p60, p61) -- name: sprite
	-- upvalues: (copy) v_u_2, (copy) v_u_7
	local v62 = v_u_2.Frame(p53, p54, p57, p58, p59, p60)
	v62.AnchorPoint = v_u_7(0.5, 0.5)
	v62.ClipsDescendants = true
	v62.ZIndex = p53.ZIndex + p61
	local v63 = Instance.new("ImageLabel")
	v63.Name = "Energy"
	v63.BackgroundTransparency = 1
	v63.Image = p55
	v63.ResampleMode = Enum.ResamplerMode.Pixelated
	local v64 = p56[3] - p56[1]
	local v65 = p56[4] - p56[2]
	v63.Size = UDim2.fromScale(1 / v64, 1 / v65)
	v63.Position = UDim2.fromScale(-p56[1] / v64, -p56[2] / v65)
	v63.ZIndex = v62.ZIndex + 1
	v63.Parent = v62
	return v62, v63
end
return {
	["Show"] = function(p67, p68, p69, p70, p71, p72, p73, p74, p75) -- name: Show
		-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_52, (copy) v_u_2, (copy) v_u_7, (copy) v_u_66, (copy) v_u_5, (copy) v_u_1, (copy) v_u_8, (copy) v_u_4, (copy) v_u_51, (copy) v_u_36, (copy) v_u_6, (copy) v_u_10, (copy) v_u_20
		local v76 = v_u_3.Heroes[p70.key]
		local v77 = v76.r >= 5
		local v78 = p67.p.settings
		local v79 = v78.fx ~= false
		local v80 = v77 and "rbxassetid://100252259140690" or "rbxassetid://132410652346151"
		local v_u_81 = v_u_9(v_u_52[p70.key] or "c3a3ff")
		local v82 = p70.key == "enryu" and v_u_9("ff3648") or (v77 and v_u_9("ffe376") or v_u_9("e0c5ff"))
		local v83 = v_u_2.Frame(p68, v77 and "SolarDragons" or "TempestWings", 0, 0, 920, 580)
		p69:SetAttribute("RevealStyle", v83.Name)
		local v_u_84 = v_u_2.Frame(v83, "SummonFX", 0, 0, 920, 580)
		local v85 = v_u_7(460, 177)
		local v86 = Random.new(987 + p73)
		local v87 = v_u_66(v_u_84, "Nucleus", v80, {
			0.511,
			0.507,
			0.994,
			0.995
		}, 460, 182, 32, 32, 3)
		local v88, v89 = v_u_66(v_u_84, "FootVortex", v80, {
			0.002,
			0.57,
			0.496,
			0.934
		}, 460, 316, 18, 16, 2)
		local v90 = {}
		local v91 = {}
		for v92, v93 in ipairs({ -1, 1 }) do
			local v94, v95 = v_u_66(v_u_84, v77 and "SolarSpirit" or "ArcWing", v80, v92 == 1 and ({
				0.001,
				0.002,
				0.25,
				0.497
			} or {
				0.25,
				0.002,
				0.494,
				0.497
			}) or {
				0.25,
				0.002,
				0.494,
				0.497
			}, 460, 194, v77 and 232 or 215, v77 and 341 or 321, 4)
			v95.ImageTransparency = 1
			v90[v92] = {
				["box"] = v94,
				["img"] = v95,
				["side"] = v93
			}
		end
		if v79 then
			for v96 = 1, 26 do
				local v97 = v96 % 4 * 2 + 3
				local v98
				if v96 % 3 == 0 then
					v98 = v_u_5.silver or v_u_81
				else
					v98 = v_u_81
				end
				local v99 = v_u_1.Frame(v_u_84, "Mote", 0, 0, v97, v97, v98)
				v99.AnchorPoint = v_u_7(0.5, 0.5)
				v99.Rotation = 45
				v91[v96] = v99
			end
		end
		local v100 = v79 and (v77 and 1.96 or 1.48) or 0.36
		local v101 = os.clock()
		local v102 = false
		p72.Text = "SUMMON " .. p73 .. " / " .. p74
		local v103 = v77 and "finish_dark" or "summon_charge"
		if p71() and (p67.audio and v78.sfx ~= false) then
			p67.audio:Play(v103, true)
		end
		local v104 = {}
		if v79 then
			for v105 = -1, 1, 2 do
				local v106 = {}
				for v107 = 1, 8 do
					local v108 = 22 - v107 * 2
					local v109 = 22 - v107 * 2
					local v110
					if v107 <= 3 then
						v110 = v_u_5.silver or v82
					else
						v110 = v82
					end
					local v111 = v_u_1.Frame(v_u_84, "Trail", 0, 0, v108, v109, v110)
					v111.AnchorPoint = v_u_7(0.5, 0.5)
					v106[v107] = v111
					v106[v107].Rotation = 45
				end
				v104[v105] = v106
			end
		end
		while p71() do
			local v112 = (os.clock() - v101) / v100
			local v113 = math.min(1, v112)
			local v114 = 1 - (1 - v113) ^ 3
			local v115 = (v113 - 0.8) * 5
			local v116 = math.clamp(v115, 0, 1)
			local v117 = v114 * 215 + 48 - v116 ^ 2 * 185
			v87.Size = v_u_8(v117, v117)
			local v118 = v_u_8
			local v119 = v113 * 3.141592653589793 * 2
			v87.Position = v118(460, math.sin(v119) * 10 + 183)
			v88.Size = v_u_8(v114 * 395 + 40, v114 * 126 + 19)
			v89.ImageTransparency = 1 - v114 * 0.88
			if v113 > 0.52 and (v79 and not v102) then
				v102 = true
				local v120 = v77 and "trial_thunder" or "star"
				if p71() and (p67.audio and v78.sfx ~= false) then
					p67.audio:Play(v120, true)
				end
			end
			for v121, v122 in pairs(v104) do
				for v123, v124 in ipairs(v122) do
					local v125 = v113 - v123 * 0.014
					local v126 = math.max(0, v125)
					local v127 = v126 * 3.141592653589793 * 3.75
					local v128 = (1 - v126) * 238 + 125
					v124.Position = v_u_8(460 + v121 * v128 * math.cos(v127), 180 + v121 * v128 * 0.44 * math.sin(v127))
					local v129 = 0.075 * v123 + v116
					v124.BackgroundTransparency = math.clamp(v129, 0, 1)
				end
			end
			for v130, v131 in ipairs(v91) do
				local v132 = 2.4 * v130 + v113 * (v77 and 4 or 2)
				local v133 = (1 - v113) ^ 1.55 * (280 + v130 % 7 * 65) + 20
				v131.Position = v_u_8(460 + math.cos(v132) * v133, v85.Y + math.sin(v132) * v133 * 0.62)
			end
			if v113 >= 1 then
				break
			end
			task.wait(0.026)
		end
		if p71() then
			v87:Destroy()
			p69:SetAttribute("RevealPhase", "reveal")
			local v134 = v77 and "awaken" or "reveal_mythic"
			if p71() and (p67.audio and v78.sfx ~= false) then
				p67.audio:Play(v134, true)
			end
			if v79 then
				local v135, v136 = v_u_66(v_u_84, "Release", v80, {
					0.508,
					0.001,
					0.998,
					0.496
				}, 460, v77 and 166 or 116, v77 and 90 or 480, v77 and 90 or 502, 6)
				if v78.flash == false then
					v136.ImageTransparency = 0.76
				end
				if v77 then
					local v137 = {
						["Size"] = v_u_8(740, 694)
					}
					v_u_4:Create(v135, TweenInfo.new(0.54, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v137):Play()
				end
				v_u_4:Create(v136, TweenInfo.new(v77 and 0.85 or 0.66, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
					["ImageTransparency"] = 1
				}):Play()
				v_u_51(v_u_84, 460, v85.Y, v_u_81)
				local v_u_138 = v_u_5.silver
				local v_u_139 = 337
				task.delay(0, function()
					-- upvalues: (copy) v_u_84, (copy) v_u_139, (copy) v_u_138, (ref) v_u_1, (ref) v_u_7, (ref) v_u_8, (ref) v_u_4
					if v_u_84.Parent then
						local v140 = v_u_84
						local v141 = v_u_139
						local v142 = v_u_138
						local v143 = v_u_1.Frame(v140, "Shockwave", 460, v141, 20, 4, v142)
						v143.AnchorPoint = v_u_7(0.5, 0.5)
						v143.BackgroundTransparency = 1
						local v144 = Instance.new("UICorner")
						v144.CornerRadius = UDim.new(1, 0)
						v144.Parent = v143
						local v145 = Instance.new("UIStroke")
						v145.Thickness = 4
						v145.Color = v_u_138
						v145.Parent = v143
						local v146 = {
							["Size"] = v_u_8(1030, 118)
						}
						v_u_4:Create(v143, TweenInfo.new(0.79, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v146):Play()
						v_u_4:Create(v145, TweenInfo.new(0.79, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
							["Thickness"] = 1,
							["Transparency"] = 1
						}):Play()
					end
				end)
				local v_u_147 = 337
				task.delay(0.12, function()
					-- upvalues: (copy) v_u_84, (copy) v_u_147, (copy) v_u_81, (ref) v_u_1, (ref) v_u_7, (ref) v_u_8, (ref) v_u_4
					if v_u_84.Parent then
						local v148 = v_u_84
						local v149 = v_u_147
						local v150 = v_u_81
						local v151 = v_u_1.Frame(v148, "Shockwave", 460, v149, 20, 4, v150)
						v151.AnchorPoint = v_u_7(0.5, 0.5)
						v151.BackgroundTransparency = 1
						local v152 = Instance.new("UICorner")
						v152.CornerRadius = UDim.new(1, 0)
						v152.Parent = v151
						local v153 = Instance.new("UIStroke")
						v153.Thickness = 4
						v153.Color = v_u_81
						v153.Parent = v151
						local v154 = {
							["Size"] = v_u_8(1030, 118)
						}
						v_u_4:Create(v151, TweenInfo.new(0.79, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v154):Play()
						v_u_4:Create(v153, TweenInfo.new(0.79, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
							["Thickness"] = 1,
							["Transparency"] = 1
						}):Play()
					end
				end)
				for v155, v156 in ipairs(v91) do
					local v157 = v155 * 2.39996
					local v158 = 185 + v155 * 107 % 540
					local v159 = 0.74 + v155 % 6 * 0.12
					local v160 = {
						["Position"] = nil,
						["BackgroundTransparency"] = 1,
						["Position"] = v_u_8(460 + math.cos(v157) * v158, v85.Y + math.sin(v157) * v158 * 0.54)
					}
					v_u_4:Create(v156, TweenInfo.new(v159, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v160):Play()
				end
			end
			for _, v_u_161 in ipairs(v90) do
				local v162 = v77 and 157 or 172
				local v_u_163 = v_u_8(460 + v_u_161.side * (v77 and 209 or 147), v162)
				if v79 then
					v_u_161.box.Position = v_u_8(460 + v_u_161.side * (v77 and 363 or 82), v162 + (v77 and -63 or 58))
					v_u_4:Create(v_u_161.box, TweenInfo.new(0.54, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
						["Position"] = v_u_163
					}):Play()
					v_u_4:Create(v_u_161.img, TweenInfo.new(0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
						["ImageTransparency"] = 0.06
					}):Play()
					task.delay(0.57, function()
						-- upvalues: (copy) v_u_161, (ref) v_u_4, (copy) v_u_163, (ref) v_u_8
						if v_u_161.box.Parent then
							local v164 = TweenInfo.new(1.32, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
							v_u_4:Create(v_u_161.box, v164, {
								["Position"] = v_u_163 + v_u_8(8 * v_u_161.side, -14)
							}):Play()
							v_u_4:Create(v_u_161.img, v164, {
								["ImageTransparency"] = 0.26
							}):Play()
						end
					end)
				else
					v_u_161.box.Position = v_u_163
					v_u_161.img.ImageTransparency = 0.48
				end
			end
			local v165 = {
				["Size"] = v_u_8(v77 and 530 or 477, 157)
			}
			v_u_4:Create(v88, TweenInfo.new(0.61, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v165):Play()
			if v79 then
				for v166 = 1, 14 do
					local v167 = v166 % 2 == 0 and 1 or -1
					local v168 = 460 + v167 * (139 + v86:NextInteger(0, 290))
					local v169 = v86:NextInteger(17, 334)
					local v170 = v_u_36(v_u_84, v168, v169, v86:NextInteger(4, 12), v_u_81)
					local v171 = TweenInfo.new(v166 % 5 * 0.24 + 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
					v_u_4:Create(v170, v171, {
						["Position"] = v_u_8(v168 + v167 * 12, v169 - 31)
					}):Play()
					local v172 = Instance.new("UIScale")
					v172.Parent = v170
					v_u_4:Create(v172, v171, {
						["Scale"] = 0.25
					}):Play()
				end
			end
			local v173 = v_u_2.Frame(v83, "RevealSingle", 460, 337, 0, 0)
			v173.ZIndex = v_u_84.ZIndex + 9
			local v174 = v77 and 330 or 316
			local v175 = v_u_9("0c0416")
			local v176 = v_u_1.Frame(v173, "ContactShadow", 0, -3, 196, 18, v175)
			v176.AnchorPoint = v_u_7(0.5, 0.5)
			v176.BackgroundTransparency = 0.25
			local v177 = Instance.new("UICorner")
			v177.CornerRadius = UDim.new(1, 0)
			v177.Parent = v176
			local v178 = p75 or v_u_1.AnimatedPortrait(v173, p70.key, -v174 / 2, -v174, v174, false)
			v178.Parent = v173
			v178.ImageTransparency = 0
			v178.Name = "RevealPortrait"
			v178.ZIndex = v173.ZIndex + 4
			if v79 then
				v178.ImageColor3 = v_u_9("322243")
				local v179 = {
					["ImageColor3"] = v_u_6
				}
				v_u_4:Create(v178, TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v179):Play()
			end
			local v180 = v_u_2.Frame(v83, "SummonLegend", 0, 0, 920, 580)
			v180.ZIndex = v173.ZIndex + 10
			v_u_2.Text(v180, "RevealRarity", v_u_3.Rarity[v76.r].name, 200, 377, 520, 43, 30, v82, v_u_10)
			for _, v181 in ipairs({ -1, 1 }) do
				local v182 = 460 + v181 * 137
				v_u_36(v180, v182, 398, 11, v82)
				local v183 = v_u_20(v180, v182 + v181 * 93, 398, 158, 4, v_u_81, 0)
				if not v79 then
					continue
				end
				v183.Size = v_u_8(0, 4)
				local v184 = {
					["Size"] = v_u_8(158, 4)
				}
				v_u_4:Create(v183, TweenInfo.new(0.48, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v184):Play()
			end
			v_u_2.Text(v180, "RevealName", v76.name, 70, 423, 780, 54, 40, v_u_5.silver, v_u_10)
			v_u_2.Text(v180, "RevealSpecial", v76.special, 100, 481, 720, 32, 22, v_u_81, v_u_10)
			v_u_1.Badges(v180, p70.key, false, 460, 517, 25).AnchorPoint = v_u_7(0.5, 0)
			local v185 = p70.sealed and "SEALED  /  BAG > FIGHTERS" or (p70.new and "NEW HUNTER" or (p70.refund or "COPY / HUNTERS > GRADE UP"))
			v_u_2.Text(v180, "RevealStatus", v185, 76, 549, 768, 34, 20, v82, v_u_10)
			if v79 then
				v_u_2.EnterArt(v180, 0, 21)
			end
		end
	end,
	["Warm"] = function() -- name: warm
		local v186 = require(script.Parent.ImageStream)
		v186.Add("rbxassetid://132410652346151", 3)
		v186.Add("rbxassetid://100252259140690", 3)
	end,
	["Gate"] = function(p187, p188, p189) -- name: Gate
		-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6
		local v190 = v_u_1.Icon(p187, v_u_3.Assets.Icons, 7, 0, 0, p189)
		v190.Name = "RarityGate"
		v190.AnchorPoint = Vector2.new(0.5, 0.5)
		v190.ImageColor3 = p188
		local function v199(p191, p192, p193, p194, p195, p196, p197) -- name: piece
			local v198 = Instance.new("Frame")
			v198.Name = p192
			v198.Active = false
			v198.BorderSizePixel = 0
			v198.BackgroundColor3 = p197
			v198.Size = UDim2.fromScale(p195, p196)
			v198.AnchorPoint = Vector2.new(0.5, 0.5)
			v198.Position = UDim2.fromScale(p193, p194)
			v198.ZIndex = p191.ZIndex + 1
			v198.Parent = p191
			return v198
		end
		local v200 = p188:Lerp(v_u_6, 0.76)
		local v201 = v199(v190, "GateLight", 0.5, 0.516, 0.348, 0.531, p188)
		local v202 = Instance.new("UICorner")
		v202.CornerRadius = UDim.new(0.5, 0)
		v202.Parent = v201
		local v203 = Instance.new("UIGradient")
		v203.Rotation = 67
		local v204 = NumberSequenceKeypoint.new
		v203.Transparency = NumberSequence.new({
			v204(0, 0.13),
			v204(0.23, 0.61),
			v204(0.47, 0.85),
			v204(0.7, 0.57),
			v204(1, 0.08)
		})
		v203.Parent = v201
		local v205 = v199(v190, "Keystone", 0.5, 0.166, 0.071, 0.071, p188)
		v205.Rotation = 45
		v199(v205, "Facet", 0.5, 0.5, 0.44, 0.44, v_u_6)
		for _, v206 in ipairs({ -1, 1 }) do
			local v207 = v199(v190, "Sigil", 0.5 + v206 * 0.265, 0.552, 0.078, 0.078, p188)
			v207.Rotation = 45
			v199(v207, "Inlay", 0.5, 0.5, 0.51, 0.51, v200)
		end
		v199(v190, "Star", 0.5, 0.501, 0.06, 0.06, v_u_6).Rotation = 45
		v199(v190, "Spark", 0.5, 0.501, 0.009, 0.138, v_u_6)
		v199(v190, "Spark", 0.5, 0.501, 0.133, 0.009, v_u_6)
		return v190
	end
}
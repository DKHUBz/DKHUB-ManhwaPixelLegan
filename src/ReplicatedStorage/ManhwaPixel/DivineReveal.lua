-- Path : ReplicatedStorage.ManhwaPixel.DivineReveal
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.GameData)
local v_u_4 = game:GetService("GuiService")
local v_u_5 = game:GetService("TweenService")
local v6 = {}
local v_u_7 = Vector2.new(0.5, 0.5)
local v_u_8 = UDim2.fromOffset
local v_u_9 = Color3.fromHex
local v_u_10 = v_u_9("ffffff")
local v_u_11 = v_u_9("ffd4e7")
local v_u_12 = v_u_9("ff93bf")
local v_u_13 = v_u_9("952257")
local v_u_14 = v_u_9("120c24")
local v_u_15 = math.clamp
local v_u_16 = math.round
local function v_u_25(p17, p18, p19, p20, p21) -- name: pulse
	-- upvalues: (copy) v_u_1, (copy) v_u_7
	local v22 = v_u_1.Frame(p17, "Lustre", 0, 0, p18, p19, p20)
	v22.AnchorPoint = v_u_7
	v22.BackgroundTransparency = 0
	v22.Rotation = p21 or 0
	local v23 = Instance.new("UIGradient")
	local v24 = NumberSequenceKeypoint.new
	v23.Transparency = NumberSequence.new({
		v24(0, 1),
		v24(0.41, 0.22),
		v24(0.5, 0.01),
		v24(0.59, 0.22),
		v24(1, 1)
	})
	v23.Parent = v22
	return v22
end
local function v_u_53(p26, p27, p28, p29) -- name: pixelStar
	-- upvalues: (copy) v_u_2, (copy) v_u_12, (copy) v_u_1, (copy) v_u_7, (copy) v_u_11, (copy) v_u_10
	local v30 = v_u_2.Frame(p26, "WishingStar", p27, p28, 0, 0)
	local v31 = 5 * p29
	local v32 = 5 * p29
	local v33 = v_u_12
	local v34 = v_u_1.Frame(v30, "Rim", 0, 0, v31, v32, v33)
	v34.AnchorPoint = v_u_7
	v34.BackgroundTransparency = 0
	local v35 = 3 * p29
	local v36 = 9 * p29
	local v37 = v_u_11
	local v38 = v_u_1.Frame(v30, "Arm", 0, 0, v35, v36, v37)
	v38.AnchorPoint = v_u_7
	v38.BackgroundTransparency = 0
	local v39 = 9 * p29
	local v40 = 3 * p29
	local v41 = v_u_11
	local v42 = v_u_1.Frame(v30, "Arm", 0, 0, v39, v40, v41)
	v42.AnchorPoint = v_u_7
	v42.BackgroundTransparency = 0
	local v43 = 15 * p29
	local v44 = v_u_10
	local v45 = v_u_1.Frame(v30, "Ray", 0, 0, p29, v43, v44)
	v45.AnchorPoint = v_u_7
	v45.BackgroundTransparency = 0
	local v46 = 13 * p29
	local v47 = v_u_10
	local v48 = v_u_1.Frame(v30, "Ray", 0, 0, v46, p29, v47)
	v48.AnchorPoint = v_u_7
	v48.BackgroundTransparency = 0
	local v49 = 3 * p29
	local v50 = 3 * p29
	local v51 = v_u_10
	local v52 = v_u_1.Frame(v30, "Heart", 0, 0, v49, v50, v51)
	v52.AnchorPoint = v_u_7
	v52.BackgroundTransparency = 0
	return v30
end
local function v_u_87(p54, p55, p56) -- name: feather
	-- upvalues: (copy) v_u_2, (copy) v_u_13, (copy) v_u_9, (copy) v_u_12, (copy) v_u_11, (copy) v_u_10, (copy) v_u_1, (copy) v_u_7
	local v57 = v_u_2.Frame(p54, "Feather" .. p56, 0, 0, 0, 0)
	local v58 = ({
		225,
		255,
		240,
		192,
		153
	})[p56]
	local v59 = ({
		24,
		30,
		24,
		21,
		18
	})[p56]
	local v60 = p56 % 2 == 0 and v_u_13 or v_u_9("c84483")
	local v61 = Instance.new("UIScale")
	v61.Parent = v57
	for v62 = 0, 4 do
		local v63 = v59 * v62 / 5
		local v64 = math.floor(v63)
		local v65 = v58 - v62 * 18
		local v66 = p55 * (v64 * 1.5 + v65 / 2)
		local v67 = 2 * v59 / 5 - v64
		local v68 = v59 / 5
		local v69 = math.ceil(v68) + 1
		local v70 = ({
			v_u_13,
			v60,
			v_u_12,
			v_u_11,
			v_u_10
		})[v62 + 1]
		local v71 = v62 < 2 and 0.12 or 0
		local v72 = v_u_1.Frame(v57, "Prism", v66, v67, v65, v69, v70)
		v72.AnchorPoint = v_u_7
		v72.BackgroundTransparency = v71 or 0
	end
	local v73 = p55 * v58 * 0.48
	local v74 = -v59 * 0.07
	local v75 = v58 * 0.66
	local v76 = v_u_10
	local v77 = v_u_1.Frame(v57, "Inlay", v73, v74, v75, 3, v76)
	v77.AnchorPoint = v_u_7
	v77.BackgroundTransparency = 0
	local v78 = p55 * (v58 - 9)
	local v79 = -v59 * 0.16
	local v80 = v_u_10
	local v81 = v_u_1.Frame(v57, "Edge", v78, v79, 36, 3, v80)
	v81.AnchorPoint = v_u_7
	v81.BackgroundTransparency = 0
	local v82 = p55 * (v58 + 24)
	local v83 = v_u_12
	local v84 = v_u_1.Frame(v57, "Facet", v82, 0, 12, 12, v83)
	v84.AnchorPoint = v_u_7
	v84.BackgroundTransparency = 0
	v84.Rotation = 45
	local v85 = v_u_10
	local v86 = v_u_1.Frame(v84, "Pearl", 6, 6, 6.24, 6.24, v85)
	v86.AnchorPoint = v_u_7
	v86.BackgroundTransparency = 0
	return {
		["body"] = v57,
		["scale"] = v61,
		["dir"] = p55,
		["i"] = p56
	}
end
local function v_u_154(p88) -- name: paintSeal
	-- upvalues: (copy) v_u_2, (copy) v_u_13, (copy) v_u_12, (copy) v_u_1, (copy) v_u_7, (copy) v_u_11, (copy) v_u_87, (copy) v_u_53, (copy) v_u_10, (copy) v_u_25, (copy) v_u_8, (copy) v_u_15, (copy) v_u_16, (copy) v_u_5
	local v_u_89 = v_u_2.Frame(p88, "PrismSanctum", 460, 183, 0, 0)
	local v_u_90 = v_u_2.Frame(v_u_89, "Seal", 0, 0, 0, 0)
	local v_u_91 = Instance.new("UIScale")
	v_u_91.Parent = v_u_90
	local v_u_92 = {}
	for v93, v94 in { 188, 162, 145 } do
		local v95 = v93 == 1 and v_u_13 or v_u_12
		local v96 = v_u_1.Frame(v_u_90, "Shell", 0, 0, v94, v94, v95)
		v96.AnchorPoint = v_u_7
		v96.BackgroundTransparency = 0.96
		v96.Rotation = 45
		local v97 = Instance.new("UIStroke")
		v97.Thickness = v93 == 2 and 3 or 1.5
		v97.Color = v93 == 2 and v_u_11 or v_u_12
		v97.Transparency = v93 == 2 and 0.08 or 0.33
		v97.Parent = v96
	end
	local v_u_98 = {}
	for _, v99 in { -1, 1 } do
		for v100 = 1, 5 do
			local v101 = v_u_87(v_u_89, v99, v100)
			table.insert(v_u_98, v101)
		end
	end
	for v102 = 1, 30 do
		local v103 = v102 % 5 == 0 and v_u_53(v_u_89, 0, 0, 2)
		if not v103 then
			local v104 = v102 % 2 * 3 + 3
			local v105 = v102 % 2 * 3 + 3
			local v106 = v102 % 3 == 0 and v_u_12 or v_u_10
			v103 = v_u_1.Frame(v_u_89, "Stardust", 0, 0, v104, v105, v106)
			v103.AnchorPoint = v_u_7
			v103.BackgroundTransparency = 0
		end
		v_u_92[v102] = v103
	end
	local v_u_107 = v_u_2.Frame(v_u_89, "NineSeals", 0, 0, 0, 0)
	local v_u_108 = {}
	for v109 = 1, 9 do
		local v110 = v_u_12
		local v111 = v_u_1.Frame(v_u_107, "Facet", 0, 0, 18, 18, v110)
		v111.AnchorPoint = v_u_7
		v111.BackgroundTransparency = 0
		v111.Rotation = 45
		local v112 = v_u_10
		local v113 = v_u_1.Frame(v111, "Pearl", 9, 9, 9.36, 9.36, v112)
		v113.AnchorPoint = v_u_7
		v113.BackgroundTransparency = 0
		v111.Visible = false
		v_u_108[v109] = v111
	end
	local v_u_114 = v_u_2.Frame(v_u_89, "FirstLight", 0, 0, 0, 0)
	local v_u_115 = Instance.new("UIScale")
	v_u_115.Parent = v_u_114
	local v_u_116 = v_u_25(v_u_114, 580, 5, v_u_12)
	v_u_25(v_u_114, 420, 3, v_u_10, 90)
	v_u_53(v_u_114, 0, 0, 6)
	local v117 = v_u_2.Frame(v_u_89, "Landing", 0, 153, 0, 0)
	v_u_25(v117, 808, 5, v_u_11)
	v_u_25(v117, 566, 2, v_u_12).Position = v_u_8(0, 8)
	local v_u_118 = Instance.new("UIScale")
	v_u_118.Parent = v117
	return function(p119, p120, p121) -- name: update
		-- upvalues: (ref) v_u_15, (copy) v_u_91, (copy) v_u_90, (ref) v_u_16, (copy) v_u_115, (copy) v_u_116, (ref) v_u_8, (copy) v_u_118, (copy) v_u_107, (copy) v_u_92, (copy) v_u_108, (copy) v_u_98
		local v122 = 1 - (1 - v_u_15(p119 / 0.66, 0, 1)) ^ 3
		local v123 = v_u_15((p119 - 0.73) * 4, 0, 1) ^ 2
		local v124 = 1 - (1 - v_u_15(p120 / 0.56, 0, 1)) ^ 3
		local v125 = v122 * (1 - v123)
		v_u_91.Scale = 0.05 + v125 + 0.82 * v124
		v_u_90.Rotation = v_u_16((45 * (1 - v122) + v123 * 45) / 3) * 3
		v_u_115.Scale = 0.03 + v122 * 1.3 - v123 * 0.99 + v124 * (p121 and 1.36 or 0.75)
		v_u_116.Size = v_u_8(360 + 290 * v125, 4)
		v_u_118.Scale = 0.02 + 0.6 * v125 + v124
		if p119 >= 1 then
			v_u_107.Visible = false
		end
		if p119 < 1 then
			for v126, v127 in v_u_92 do
				local v128 = v126 * 2.4 + 2.4 * p119
				local v129 = (1 - p119) ^ 2 * (135 + v126 * 27 % 276) + 65 * v125
				v127.Position = v_u_8(v_u_16(math.cos(v128) * v129 / 3) * 3, v_u_16(math.sin(v128) * v129 * 0.51 / 3) * 3)
			end
			for v130, v131 in v_u_108 do
				local v132 = (v130 - 1) * 2 * 3.141592653589793 / 9 - 1.5707963267948966 + (1 - v122) * 3.141592653589793
				local v133 = 143 * v125
				local v134
				if v130 * 0.061 <= p119 then
					v134 = v123 < 0.85
				else
					v134 = false
				end
				v131.Visible = v134
				v131.Position = v_u_8(v_u_16(math.cos(v132) * v133 / 3) * 3, v_u_16(math.sin(v132) * v133 / 3) * 3)
			end
		end
		for _, v135 in v_u_98 do
			local v136 = v135.i
			local v137 = v135.dir
			local v138 = 1 - (1 - v_u_15((p120 - v136 * 0.034) / 0.51, 0, 1)) ^ 3
			local v139 = v125 * (1 - (1 - v_u_15((p119 - v136 * 0.052) / 0.7, 0, 1)) ^ 3)
			v135.scale.Scale = 0.01 + v139 * 0.58 + v138
			v135.body.Position = v_u_8(v_u_16(v137 * (86 * v125 + 109 * v138) / 3) * 3, v_u_16(((v136 - 2) * 9 - 12 * v138) / 3) * 3)
			v135.body.Rotation = v137 * (v_u_16((-65 + (v136 - 1) * 15 + (23 + 2 * v136) * v138) / 3) * 3)
		end
	end, function(p140, p141) -- name: release
		-- upvalues: (copy) v_u_107, (copy) v_u_92, (ref) v_u_8, (ref) v_u_16, (copy) v_u_114, (ref) v_u_5, (ref) v_u_25, (copy) v_u_89, (ref) v_u_11, (ref) v_u_12
		if p140 then
			local v142 = TweenInfo.new(0.68, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
			local v_u_143 = {}
			for v144, v145 in v_u_92 do
				local v146 = v144 * 2.39996
				local v147 = 210 + v144 * 109 % 223
				v145.Position = v_u_8(0, 0)
				v_u_5:Create(v145, v142, {
					["Position"] = v_u_8(v_u_16(math.cos(v146) * v147 / 3) * 3, v_u_16(math.sin(v146) * v147 * 0.41 / 3) * 3)
				}):Play()
				if v144 % 2 ~= 0 then
					continue
				end
				local v148 = v_u_25(v_u_89, 204, p141 and 6 or 3, v144 % 4 == 0 and v_u_11 or v_u_12, (math.deg(v146)))
				v148.BackgroundTransparency = p141 and 0.08 or 0.58
				v_u_5:Create(v148, v142, {
					["Position"] = nil,
					["BackgroundTransparency"] = 1,
					["Position"] = v_u_8(math.cos(v146) * 400, math.sin(v146) * 195)
				}):Play()
				table.insert(v_u_143, v148)
			end
			return function()
				-- upvalues: (ref) v_u_107, (ref) v_u_114, (copy) v_u_143
				v_u_107:Destroy()
				v_u_114:Destroy()
				for _, v149 in v_u_143 do
					v149:Destroy()
				end
			end
		end
		v_u_107:Destroy()
		for v150, v151 in v_u_92 do
			local v152 = v150 * 2.39996
			local v153 = 235 + v150 * 109 % 180
			v151.Position = v_u_8(v_u_16(math.cos(v152) * v153 / 3) * 3, v_u_16(math.sin(v152) * v153 * 0.41 / 3) * 3)
		end
		v_u_114:Destroy()
	end
end
local function v_u_170(p_u_155, p156) -- name: haloFor
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	if p156.key == "kangwoo" then
		local v157 = require(script.Parent.KangWooAssets)
		local v_u_158 = require(script.Parent.KangWooFrames).aura
		local v_u_159 = Instance.new("ImageLabel")
		v_u_159.Name = "BoundAura"
		v_u_159.BackgroundTransparency = 1
		v_u_159.AnchorPoint = v_u_7
		v_u_159.Position = v_u_8(460, 175)
		v_u_159.Size = v_u_8(538, 432)
		v_u_159.Image = v157.King[v_u_158.sheets[1]]
		v_u_159.ImageRectSize = Vector2.new(v_u_158.size[1], v_u_158.size[2])
		v_u_159.ResampleMode = Enum.ResamplerMode.Pixelated
		v_u_159.ZIndex = p_u_155.ZIndex + 1
		v_u_159.ImageTransparency = 0.999
		v_u_159.Parent = p_u_155
		local v160 = Vector2.new
		local v161 = 0 % v_u_158.grid[1] * v_u_158.stride[1] + v_u_158.inset[1]
		local v162 = 0 / v_u_158.grid[1]
		v_u_159.ImageRectOffset = v160(v161, math.floor(v162) * v_u_158.stride[2] + v_u_158.inset[2])
		return function()
			-- upvalues: (copy) v_u_159, (copy) p_u_155, (copy) v_u_158
			v_u_159.ImageTransparency = 0.08
			task.spawn(function()
				-- upvalues: (ref) v_u_159, (ref) p_u_155, (ref) v_u_158
				local v163 = os.clock()
				while v_u_159.Parent and p_u_155.Parent do
					local v164 = (os.clock() - v163) * 12
					local v165 = math.floor(v164) % 16
					if v165 > 8 then
						v165 = 16 - v165 or v165
					end
					local v166 = v_u_159
					local v167 = Vector2.new
					local v168 = v165 % v_u_158.grid[1] * v_u_158.stride[1] + v_u_158.inset[1]
					local v169 = v165 / v_u_158.grid[1]
					v166.ImageRectOffset = v167(v168, math.floor(v169) * v_u_158.stride[2] + v_u_158.inset[2])
					task.wait(0.041666666666666664)
				end
			end)
		end
	end
end
local function v_u_196(p171, p172, p173) -- name: title
	-- upvalues: (copy) v_u_2, (copy) v_u_25, (copy) v_u_12, (copy) v_u_8, (copy) v_u_53, (copy) v_u_1, (copy) v_u_7, (copy) v_u_10, (copy) v_u_3, (copy) v_u_11
	local v174 = v_u_2.Frame(p171, "SummonLegend", 0, 0, 920, 580)
	v174.ZIndex = p171.ZIndex + 16
	local v175 = Enum.TextXAlignment.Center
	for _, v176 in { -1, 1 } do
		local v177 = 460 + v176 * 154
		v_u_25(v174, 198, 4, v_u_12).Position = v_u_8(v177 + v176 * 99, 391)
		v_u_53(v174, v177, 391, 3)
		local v178 = v177 + v176 * 75
		local v179 = v_u_12
		local v180 = v_u_1.Frame(v174, "Facet", v178, 391, 12, 12, v179)
		v180.AnchorPoint = v_u_7
		v180.BackgroundTransparency = 0
		v180.Rotation = 45
		local v181 = v_u_10
		local v182 = v_u_1.Frame(v180, "Pearl", 6, 6, 6.24, 6.24, v181)
		v182.AnchorPoint = v_u_7
		v182.BackgroundTransparency = 0
		local v183 = v177 + v176 * 107
		local v184 = v_u_12
		local v185 = v_u_1.Frame(v174, "Facet", v183, 391, 10, 10, v184)
		v185.AnchorPoint = v_u_7
		v185.BackgroundTransparency = 0
		v185.Rotation = 45
		local v186 = v_u_10
		local v187 = v_u_1.Frame(v185, "Pearl", 5, 5, 5.2, 5.2, v186)
		v187.AnchorPoint = v_u_7
		v187.BackgroundTransparency = 0
		local v188 = v177 + v176 * 139
		local v189 = v_u_12
		local v190 = v_u_1.Frame(v174, "Facet", v188, 391, 8, 8, v189)
		v190.AnchorPoint = v_u_7
		v190.BackgroundTransparency = 0
		v190.Rotation = 45
		local v191 = v_u_10
		local v192 = v_u_1.Frame(v190, "Pearl", 4, 4, 4.16, 4.16, v191)
		v192.AnchorPoint = v_u_7
		v192.BackgroundTransparency = 0
	end
	local v193 = v_u_2.Text(v174, "RevealRarity", v_u_3.Rarity[6].name, 250, 365, 420, 48, 38, v_u_10, v175)
	local v194 = Instance.new("UIGradient")
	local v195 = ColorSequenceKeypoint.new
	v194.Color = ColorSequence.new({
		v195(0, v_u_12),
		v195(0.38, v_u_11),
		v195(0.5, v_u_10),
		v195(0.62, v_u_11),
		v195(1, v_u_12)
	})
	v194.Rotation = 66
	v194.Parent = v193
	v_u_2.Text(v174, "RevealName", p173.name, 66, 416, 788, 56, 39, v_u_10, v175)
	v_u_2.Text(v174, "RevealSpecial", p173.special, 84, 474, 752, 34, 22, v_u_11, v175)
	v_u_1.Badges(v174, p172.key, false, 460, 512, 27).AnchorPoint = Vector2.new(0.5, 0)
	v_u_2.Text(v174, "RevealStatus", p172.sealed and "SEALED DIVINE IN BAG" or (p172.new and "NEW HUNTER" or (p172.refund or "COPY / HUNTERS > GRADE UP")), 60, 544, 800, 36, 20, v_u_11, v175)
end
local function v_u_367(_, p197, p198, p199, p_u_200, _, _, _, p201, p202, p203) -- name: eclipse
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_9, (copy) v_u_7, (copy) v_u_2, (copy) v_u_8, (copy) v_u_25, (copy) v_u_11, (copy) v_u_12, (copy) v_u_10, (copy) v_u_53, (copy) v_u_170, (copy) v_u_15, (copy) v_u_16
	local v204 = v_u_3.Heroes[p199.key]
	local v205 = p198.AbsoluteSize
	if v205.X < 2 or (v205.Y < 2 or p197.AbsoluteSize.Y < 2) then
		return false
	end
	local v206 = p197.AbsoluteSize.Y / 580
	local v207 = v205.X / v206
	local v_u_208 = math.ceil(v207) + 4
	local v209 = v205.Y / v206
	local v_u_210 = math.ceil(v209) + 4
	local v_u_211 = v_u_208 * 0.5
	local v_u_212 = v_u_210 * 0.5
	local v_u_213 = v_u_1.Frame(p197, "ThroneOfEclipse", 460, 320, v_u_208, v_u_210, v_u_9("080417"))
	v_u_213.AnchorPoint = v_u_7
	v_u_213.ClipsDescendants = true
	p198:SetAttribute("RevealStyle", "ThroneOfEclipse")
	local function v223(p214, p215, p216) -- name: fade
		local v217 = Instance.new("UIGradient")
		v217.Rotation = p215
		local v218 = {}
		for _, v219 in ipairs(p216) do
			local v220 = NumberSequenceKeypoint.new
			local v221 = v219[1]
			local v222 = v219[2]
			table.insert(v218, v220(v221, v222))
		end
		v217.Transparency = NumberSequence.new(v218)
		v217.Parent = p214
		return v217
	end
	local v224 = v_u_9("ffc8e7")
	local v225 = v_u_9("9251ff")
	local v226 = v_u_9("0b071d")
	local v227 = v_u_2.Frame(v_u_213, "BeyondTheGate", 0, 0, v_u_208, v_u_210)
	v227.ZIndex = v_u_213.ZIndex + 1
	local v228 = Instance.new("ImageLabel")
	v228.Name = "AbyssalKing"
	v228.BackgroundTransparency = 1
	v228.ResampleMode = Enum.ResamplerMode.Pixelated
	v228.Image = "rbxassetid://130791449744328"
	v228.AnchorPoint = v_u_7
	v228.Position = v_u_8(v_u_211, v_u_212)
	v228.ZIndex = v227.ZIndex + 1
	v228.Parent = v227
	local v229 = v_u_208 * 1.18
	local v230 = v_u_210 * 2.2025862068965516
	local v231 = math.min(v229, v230)
	local v_u_232 = math.max(v_u_208, v231)
	local v_u_233 = v_u_232 / 2.2025862068965516
	v228.Size = v_u_8(v_u_232, v_u_233)
	local v234 = v_u_1.Frame(v227, "Shade", 0, 0, v_u_208, v_u_210, v226)
	v234.ZIndex = v228.ZIndex + 1
	v223(v234, 0, {
		{ 0, 0.08 },
		{ 0.2, 0.29 },
		{ 0.39, 0.92 },
		{ 0.54, 1 },
		{ 1, 1 }
	})
	local v235 = v_u_1.Frame(v227, "Edges", 0, 0, v_u_208, v_u_210, v226)
	v235.ZIndex = v228.ZIndex + 2
	v223(v235, 90, {
		{ 0, 0.06 },
		{ 0.095, 0.9 },
		{ 0.21, 1 },
		{ 0.68, 1 },
		{ 0.84, 0.83 },
		{ 1, 0.02 }
	})
	local v_u_236 = v_u_2.Frame(v_u_213, "Eclipse", 0, 0, v_u_208, v_u_210)
	v_u_236.ZIndex = v_u_213.ZIndex + 5
	v_u_236.BackgroundColor3 = v226
	v_u_236.BackgroundTransparency = 0
	local v237 = v_u_25(v_u_236, v_u_208 * 0.76, v_u_210, v225, 0)
	v237.Position = v_u_8(v_u_211, v_u_212)
	v237.BackgroundTransparency = 0.72
	local v238 = v_u_2.Frame(v_u_236, "Constellation", v_u_211, v_u_212, 0, 0)
	local v239 = {}
	for v240 = 1, 48 do
		local v241 = v240 % 6 == 0 and 17 or (v240 % 3 == 0 and 8 or 4)
		local v242 = v240 % 6 == 0 and v_u_11
		if not v242 then
			if v240 % 3 == 0 then
				v242 = v_u_12 or v225
			else
				v242 = v225
			end
		end
		local v243 = v_u_1.Frame(v238, "Rune", 0, 0, v241, v241, v242)
		v243.AnchorPoint = v_u_7
		v243.BackgroundTransparency = 0
		v243.Rotation = 45
		if v240 % 6 == 0 then
			local v244 = v241 / 2
			local v245 = v241 / 2
			local v246 = v241 * 0.5
			local v247 = v241 * 0.5
			local v248 = v_u_1.Frame(v243, "Heart", v244, v245, v246, v247, v226)
			v248.AnchorPoint = v_u_7
			v248.BackgroundTransparency = 0
		end
		v239[v240] = v243
	end
	local function v260(p249, p250, p251, p252) -- name: circle
		-- upvalues: (copy) v_u_236, (copy) v_u_211, (copy) v_u_212, (ref) v_u_1, (ref) v_u_7
		local v253 = v_u_236
		local v254 = v_u_211
		local v255 = v_u_212
		local v256 = p250 * 2
		local v257 = p250 * 2
		local v258 = v_u_1.Frame(v253, p249, v254, v255, v256, v257, p251)
		v258.AnchorPoint = v_u_7
		v258.BackgroundTransparency = 0
		v258.ZIndex = v_u_236.ZIndex + p252
		local v259 = Instance.new("UICorner")
		v259.CornerRadius = UDim.new(1, 0)
		v259.Parent = v258
		return v258
	end
	local v261 = v260("VioletCrown", 175, v225, 3)
	local v262 = v260("EclipseRing", 164, v_u_10, 4)
	local v263 = v260("BlackSun", 158, v226, 5)
	local v264 = v_u_2.Frame(v_u_236, "EclipseLight", v_u_211, v_u_212, 0, 0)
	v264.ZIndex = v_u_236.ZIndex + 6
	local v265 = v_u_25(v264, 14, v_u_208 * 2, v_u_10, 90)
	local v266 = v_u_53(v264, 0, 0, 5)
	local v267 = v_u_2.Frame(v_u_236, "Shadow", v_u_211 - 460, v_u_212 - 175, 920, 430)
	v267.ZIndex = v_u_236.ZIndex + 7
	local v268 = v_u_170(v267, p199)
	local v269 = v_u_2.Frame(v267, "RevealSingle", 460, 337, 0, 0)
	v269.ZIndex = v267.ZIndex + 4
	p201.Parent = v269
	p201.ZIndex = v269.ZIndex + 2
	p201.ImageColor3 = v226
	p201.ImageTransparency = 0.999
	local v270 = {}
	local v271 = v_u_25(v_u_236, 128, v_u_210 * 1.25, v_u_11, 0)
	v271.ZIndex = v_u_236.ZIndex + 10
	v270[1] = v271
	v271.Visible = false
	local v272 = v_u_25(v_u_236, 128, v_u_210 * 1.25, v_u_11, 0)
	v272.ZIndex = v_u_236.ZIndex + 10
	v270[2] = v272
	v272.Visible = false
	local v273 = v_u_2.Frame(v_u_213, "Break", 0, 0, v_u_208, v_u_210)
	v273.ZIndex = v_u_213.ZIndex + 8
	v273.BackgroundColor3 = v_u_11
	local v274 = v_u_2.Frame(v_u_213, "Starfall", 0, 0, v_u_208, v_u_210)
	v274.ZIndex = v_u_213.ZIndex + 9
	local v_u_275 = {}
	for v276 = 1, 52 do
		local v277 = v276 % 7 == 0 and 9 or (v276 % 3 == 0 and 6 or 3)
		local v278
		if v276 % 4 == 0 then
			v278 = v277 * 2 or v277
		else
			v278 = v277
		end
		local v279 = v276 % 3 == 0 and v225 and v225 or (v276 % 3 == 1 and v_u_11 or v_u_12)
		local v280 = v_u_1.Frame(v274, "Ember", 0, 0, v277, v278, v279)
		v280.AnchorPoint = v_u_7
		v280.BackgroundTransparency = 0
		v280.Rotation = 45
		v_u_275[v276] = v280
	end
	local v281 = v_u_210 / 675
	local v282 = v_u_208 / 1340
	local v283 = v_u_15(math.min(v281, v282), 0.6, 1.18)
	local v284 = v_u_2.Frame(v_u_213, "HunterLegend", 0, 0, v_u_208, v_u_210)
	v284.ZIndex = v_u_213.ZIndex + 10
	local v285 = v_u_2.Frame(v284, "Identity", 0, 0, 460, 350)
	local v286 = Instance.new("UIScale")
	v286.Scale = v283
	v286.Parent = v285
	local v287 = v_u_11
	v_u_2.Text(v285, "RevealRarity", "D I V I N E", 2, 5, 426, 50, 32, v287, Enum.TextXAlignment.Left)
	local v288 = v_u_12
	local v289 = v_u_1.Frame(v285, "Inlay", 183, 66, 361, 3, v288)
	v289.AnchorPoint = v_u_7
	v289.BackgroundTransparency = 0
	v223(v289, 0, {
		{ 0, 0 },
		{ 0.46, 0.23 },
		{ 1, 1 }
	})
	local v290 = v_u_10
	local v291 = v_u_1.Frame(v285, "Facet", 8, 66, 10, 10, v290)
	v291.AnchorPoint = v_u_7
	v291.BackgroundTransparency = 0
	v291.Rotation = 45
	local v292 = v_u_10
	local v293 = v_u_1.Frame(v291, "Pearl", 5, 5, 5.2, 5.2, v292)
	v293.AnchorPoint = v_u_7
	v293.BackgroundTransparency = 0
	local v294 = v_u_10
	local v295 = v_u_1.Frame(v285, "Facet", 31, 66, 9, 9, v294)
	v295.AnchorPoint = v_u_7
	v295.BackgroundTransparency = 0
	v295.Rotation = 45
	local v296 = v_u_10
	local v297 = v_u_1.Frame(v295, "Pearl", 4.5, 4.5, 4.68, 4.68, v296)
	v297.AnchorPoint = v_u_7
	v297.BackgroundTransparency = 0
	local v298 = v_u_10
	local v299 = v_u_1.Frame(v285, "Facet", 54, 66, 8, 8, v298)
	v299.AnchorPoint = v_u_7
	v299.BackgroundTransparency = 0
	v299.Rotation = 45
	local v300 = v_u_10
	local v301 = v_u_1.Frame(v299, "Pearl", 4, 4, 4.16, 4.16, v300)
	v301.AnchorPoint = v_u_7
	v301.BackgroundTransparency = 0
	local v302 = v204.name
	local v303 = v_u_10
	local v304 = v_u_2.Text(v285, "RevealName", v302, 0, 85, 461, 79, 56, v303, Enum.TextXAlignment.Left)
	local v305 = Instance.new("UIGradient")
	local v306 = ColorSequenceKeypoint.new
	v305.Color = ColorSequence.new({
		v306(0, v_u_10),
		v306(0.45, v_u_10),
		v306(0.8, v_u_11),
		v306(1, v_u_12)
	})
	v305.Rotation = 83
	v305.Parent = v304
	local v307 = v_u_1.Badges(v285, p199.key, false, 2, 176, 35)
	local v308 = v204.special
	local v309 = v_u_2.Text(v285, "RevealSpecial", v308, 2, 236, 440, 43, 23, v224, Enum.TextXAlignment.Left)
	local v310 = p199.sealed and "SEALED DIVINE IN BAG" or (p199.new and "NEW HUNTER" or (p199.refund or "COPY / HUNTERS > GRADE UP"))
	local v311 = v_u_10
	local v312 = v_u_2.Text(v285, "RevealStatus", v310, 2, 288, 430, 38, 20, v311, Enum.TextXAlignment.Left)
	v285.Visible = false
	local v_u_313 = {}
	for v314, v315 in ipairs({
		{ 0.582, 0.57 },
		{ 0.648, 0.155 },
		{ 0.478, 0.437 },
		{ 0.794, 0.309 }
	}) do
		local v316 = v_u_53(v274, 0, 0, v314 == 1 and 3 or 2)
		local v317 = Instance.new("UIScale")
		v317.Parent = v316
		v316.Visible = false
		v_u_313[v314] = { v316, v317, v315 }
	end
	local function v_u_330(p318, p319) -- name: embers
		-- upvalues: (copy) v_u_275, (copy) v_u_211, (copy) v_u_208, (copy) v_u_210, (ref) v_u_8, (ref) v_u_16, (ref) v_u_15
		for v320, v321 in ipairs(v_u_275) do
			local v322 = (v320 * 0.618034 + p318 * (0.085 + 0.009 * (v320 % 7))) % 1
			local v323 = v320 % 2 == 0 and 1 or -1
			local v324 = v_u_211
			local v325 = v_u_208 * (0.025 + 0.48 * (v320 * 173 % 997 / 997))
			local v326 = v320 + p318 * 1.3
			local v327 = v324 + v323 * (v325 + math.sin(v326) * 48 + p319 * 68)
			local v328 = v_u_210 * (1.06 - v322 * 1.12)
			v321.Position = v_u_8(v_u_16(v327 / 3) * 3, v_u_16(v328 / 3) * 3)
			local v329 = 4 * p318 + v320
			v321.BackgroundTransparency = v_u_15(math.sin(v329) * 0.35 + 0.52 + (p319 > 0 and v327 < v_u_208 * 0.36 and 0.35 or 0), 0.08, 0.98)
		end
	end
	local v_u_331 = os.clock()
	p202("summon_charge")
	local v332 = 0
	while p_u_200() and v_u_213.Parent do
		local v333 = os.clock() - v_u_331
		if v333 >= 0.58 and v332 == 0 then
			p202("star")
			v332 = 1
		end
		if v333 >= 1.06 and v332 == 1 then
			v332 = 2
			p202("reveal_mythic")
			if v268 then
				v268()
			end
			p201.ImageTransparency = 0
			p198:SetAttribute("RevealPhase", "reveal")
			p198:SetAttribute("RevealKey", p199.key)
		end
		local v334 = 1 - (1 - v_u_15(v333 / 0.94, 0, 1)) ^ 3
		local v335 = 1 - (1 - v_u_15((v333 - 1.02) / 0.57, 0, 1)) ^ 3
		local v336 = 28 + v334 * 132 + v335 * 31
		for v337, v338 in ipairs(v239) do
			local v339 = v337 * 3.141592653589793 / 24 + v333 * 0.26 + v334 * 0.7
			local v340 = v336 + 48 + 110 * (1 - v334)
			local v341 = v337 * 2 + v333 * 3
			local v342 = v340 + math.cos(v341) * 7
			v338.Position = v_u_8(v_u_16(math.cos(v339) * v342 / 3) * 3, v_u_16(math.sin(v339) * v342 / 3) * 3)
		end
		v262.Size = v_u_8(2 * v336, 2 * v336)
		v261.Size = v_u_8(2 * v336 + 15, 2 * v336 + 15)
		v263.Size = v_u_8(2 * v336 - 8, 2 * v336 - 8)
		v263.Position = v_u_8(v_u_211 + (1 - v334) * 29 + v335 * 5, v_u_212 - (1 - v334) * 43 - v335 * 3)
		v265.Size = v_u_8(4 + 8 * v334, v_u_208 * 0.48 * v334)
		local v343 = 0.07 + v335
		v265.BackgroundTransparency = math.min(1, v343)
		v266.Visible = v333 < 1.12
		p201.ImageColor3 = v226:Lerp(v_u_10, v335)
		local v344 = 1 - (1 - v_u_15((v333 - 1.96) / 0.59, 0, 1)) ^ 3
		if v344 > 0 then
			if not v228.IsLoaded then
				p201.Parent = p197
				p201.ImageTransparency = 0.999
				p201.ImageColor3 = v_u_10
				v_u_213:Destroy()
				return false
			end
			if v332 == 2 then
				p202("explosion")
				p202("awaken")
				v_u_236.BackgroundTransparency = 1
				v237.Visible = false
				v238.Visible = false
				v262.Visible = false
				v263.Visible = false
				v261.Visible = false
				v267.Visible = false
				v264.Visible = false
				v332 = 3
				for v345 = 1, 2 do
					local v346 = v_u_1.Frame(v_u_236, "Door", 0, 0, v_u_208 / 2, v_u_210, v226)
					v346.ZIndex = v_u_236.ZIndex + 8
					v346.Name = "Door" .. v345
				end
			end
			for v347, v348 in ipairs(v270) do
				v348.Visible = v344 < 1
				local v349 = v_u_211 + (v347 == 1 and -1 or 1) * v344 * v_u_211
				v348.Position = v_u_8(v349, v_u_212)
				local v350 = v_u_236["Door" .. v347]
				local v351 = v_u_8
				if v347 == 1 then
					v349 = v349 - v_u_211 or v349
				end
				v350.Position = v351(v349, 0)
			end
			v228.ImageColor3 = v_u_9("7d54a5"):Lerp(v_u_10, v344)
		end
		if p203 then
			local v352 = v333 - 1.07
			local v353 = 1 - math.abs(v352) / 0.15
			local v354 = math.max(0, v353)
			local v355 = v333 - 2.02
			local v356 = 1 - math.abs(v355) / 0.25
			local v357 = math.max(0, v356)
			v273.BackgroundTransparency = 1 - v354 * 0.35 - v357 * 0.64
		end
		v_u_330(v333, v344)
		if v333 >= 2.32 then
			if v332 == 3 then
				p202("level_up")
				v332 = 4
			end
			v285.Visible = true
			v285.Position = v_u_8(v_u_208 * 0.057 - (1 - (1 - (1 - v_u_15((v333 - 2.32) / 0.53, 0, 1)) ^ 3)) * v_u_208 * 0.37, v_u_212 - v283 * 166)
			v307.Visible = v333 >= 2.63
			v309.Visible = v333 >= 2.73
			v312.Visible = v333 >= 2.86
		end
		if v333 >= 3.15 then
			break
		end
		task.wait(0.016)
	end
	if not (p_u_200() and v_u_213.Parent) then
		return true
	end
	local v358 = v_u_2.Frame(v_u_213, "RevealSingle", 0, 0, 0, 0)
	v358.Visible = false
	p201.Parent = v358
	v_u_236:Destroy()
	v273:Destroy()
	local function v_u_365(p359) -- name: glimmer
		-- upvalues: (copy) v_u_313, (ref) v_u_8, (copy) v_u_211, (copy) v_u_232, (copy) v_u_212, (copy) v_u_233
		for v360, v361 in ipairs(v_u_313) do
			local v362 = (p359 - v360 * 0.61) * 2.4
			local v363 = math.sin(v362)
			local v364 = math.max(0, v363) ^ 5
			v361[1].Position = v_u_8(v_u_211 + (v361[3][1] - 0.5) * v_u_232, v_u_212 + (v361[3][2] - 0.5) * v_u_233)
			v361[1].Visible = v364 > 0.01
			v361[2].Scale = v364 + 0.3
		end
	end
	v_u_365(0)
	task.spawn(function()
		-- upvalues: (copy) v_u_213, (copy) p_u_200, (copy) v_u_331, (copy) v_u_330, (copy) v_u_365
		while v_u_213.Parent and p_u_200() do
			local v366 = os.clock() - v_u_331
			v_u_330(v366, 1)
			v_u_365(v366)
			task.wait(0.045)
		end
	end)
	return true
end
function v6.Enabled(p368, p369, p370, p371) -- name: Enabled
	if p369 == 6 then
		return p368.showDivinePulls ~= false
	end
	local v372 = not p370
	if v372 then
		p371 = v372
	elseif p371 then
		p371 = p369 == 4 and true or p369 == 5
	end
	return p371
end
function v6.Show(p_u_373, p374, p375, p376, p_u_377, p378, p379, p380, p381) -- name: Show
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_367, (copy) v_u_2, (copy) v_u_170, (copy) v_u_154, (copy) v_u_25, (copy) v_u_14, (copy) v_u_8, (copy) v_u_10, (copy) v_u_15, (copy) v_u_196
	local v382 = v_u_3.Heroes[p376.key]
	local v_u_383 = p_u_373.p.settings
	local v384
	if v_u_383.fx == false then
		v384 = false
	else
		v384 = not v_u_4.ReducedMotionEnabled
	end
	local v385
	if v384 then
		v385 = v_u_383.flash ~= false
	else
		v385 = v384
	end
	local function v387(p386) -- name: cue
		-- upvalues: (copy) p_u_377, (copy) v_u_383, (copy) p_u_373
		if p_u_377() and (v_u_383.sfx ~= false and (v_u_383.sfxVolume ~= 0 and p_u_373.audio)) then
			p_u_373.audio:Play(p386, true)
		end
	end
	if v384 and (not v_u_383.dataSaver and p376.key == "kangwoo") then
		p378.Text = "SUMMON " .. p379 .. " / " .. p380
		if require(script.Parent.EncoreThrone)(p_u_373, p374, p375, p376, p_u_377, p378, p381, v385) then
			return
		end
		if v_u_367(p_u_373, p374, p375, p376, p_u_377, p378, p379, p380, p381, v387, v385) then
			return
		end
	end
	local v388 = v_u_2.Frame(p374, "PearlAscension", 0, 0, 920, 580)
	p375:SetAttribute("RevealStyle", v388.Name)
	p378.Text = "SUMMON " .. p379 .. " / " .. p380
	local v389 = v384 and not v_u_383.dataSaver
	if v389 then
		v389 = v_u_170(v388, p376)
	end
	local v390, v391 = v_u_154(v388)
	if v384 then
		local v392 = os.clock()
		local v393 = 1
		if p_u_377() and (v_u_383.sfx ~= false and (v_u_383.sfxVolume ~= 0 and p_u_373.audio)) then
			p_u_373.audio:Play("summon_charge", true)
		end
		while p_u_377() do
			local v394 = (os.clock() - v392) / 1.84
			local v395 = math.min(1, v394)
			v390(v395, 0, v385)
			if v395 > 0.33 and v393 == 1 then
				v393 = 2
				if p_u_377() and (v_u_383.sfx ~= false and (v_u_383.sfxVolume ~= 0 and p_u_373.audio)) then
					p_u_373.audio:Play("star", true)
				end
			elseif v395 > 0.66 and v393 == 2 then
				v393 = 3
				if p_u_377() and (v_u_383.sfx ~= false and (v_u_383.sfxVolume ~= 0 and p_u_373.audio)) then
					p_u_373.audio:Play("reveal_legend", true)
				end
			end
			if v395 >= 1 then
				break
			end
			task.wait(0.026)
		end
	else
		v390(1, 1, false)
	end
	if not p_u_377() then
		return
	end
	p375:SetAttribute("RevealPhase", "reveal")
	p375:SetAttribute("RevealKey", p376.key)
	if p_u_377() and (v_u_383.sfx ~= false and (v_u_383.sfxVolume ~= 0 and p_u_373.audio)) then
		p_u_373.audio:Play("awaken", true)
	end
	local v396 = v391(v384, v385)
	if v389 then
		v389()
	end
	local v397 = v_u_2.Frame(v388, "RevealSingle", 460, 337, 0, 0)
	v397.ZIndex = v388.ZIndex + 8
	v_u_25(v397, 248, 10, v_u_14).Position = v_u_8(0, -5)
	p381.Parent = v397
	p381.ZIndex = v397.ZIndex + 2
	p381.ImageTransparency = 0
	if v384 then
		local v398 = os.clock()
		local v399 = false
		while p_u_377() do
			local v400 = os.clock() - v398
			local v401 = math.min(0.78, v400)
			v390(1, v401, v385)
			p381.ImageColor3 = v_u_14:Lerp(v_u_10, 1 - (1 - v_u_15((v401 - 0.12) / 0.52, 0, 1)) ^ 3)
			if not v399 and v401 >= 0.36 then
				if p_u_377() and (v_u_383.sfx ~= false and (v_u_383.sfxVolume ~= 0 and p_u_373.audio)) then
					p_u_373.audio:Play("level_up", true)
					v399 = true
				else
					v399 = true
				end
			end
			if v401 >= 0.78 then
				break
			end
			task.wait(0.026)
		end
		if not p_u_377() then
			return
		end
		v396()
	end
	v_u_196(v388, p376, v382)
end
return v6
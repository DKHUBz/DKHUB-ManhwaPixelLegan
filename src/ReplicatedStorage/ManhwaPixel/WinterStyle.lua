-- Path : ReplicatedStorage.ManhwaPixel.WinterStyle
local v_u_1 = require(script.Parent.WinterCatalog)
local v2 = {}
local v_u_3 = { "8CFFEC", "FFD371", "FF91A7" }
function v2.public(p4) -- name: public
	-- upvalues: (copy) v_u_1
	if not p4 then
		return nil
	end
	local v5 = v_u_1.scarfVisible(p4) or nil
	if p4.hide then
		return v5 and {
			["scarf"] = true
		} or nil
	end
	local v6 = p4.decor or {}
	return (v5 or (p4.badge or (p4.color or (p4.aurora or next(v6))))) and {
		["scarf"] = v5,
		["badge"] = p4.badge,
		["color"] = p4.color,
		["aurora"] = p4.aurora,
		["parcel"] = v6["1"],
		["window"] = v6["2"],
		["station"] = v6["3"],
		["star"] = v6["5"]
	} or nil
end
function v2.chat() -- name: chat
	local v7 = game:GetService("TextChatService")
	local v_u_8 = game:GetService("Players")
	function v7.OnIncomingMessage(p9)
		-- upvalues: (copy) v_u_8
		local v10 = p9.TextSource
		if v10 then
			v10 = v_u_8:GetPlayerByUserId(p9.TextSource.UserId)
		end
		if v10 then
			if v10:GetAttribute("TrainChat") then
				local v11 = Instance.new("TextChatMessageProperties")
				v11.PrefixText = "<font color=\"#94FFEE\">\226\157\132</font> " .. p9.PrefixText
				return v11
			end
		end
	end
end
local v_u_12 = {
	["drake"] = {
		0.615,
		0.592,
		0.35,
		-2,
		0.18
	},
	["fox"] = {
		0.693,
		0.586,
		0.228,
		12,
		0.18
	},
	["phoenix"] = {
		0.647,
		0.495,
		0.178,
		12,
		0.158
	},
	["wisp"] = {
		0.582,
		0.595,
		0.3,
		7,
		0.17
	},
	["beast_fox"] = {
		0.749,
		0.657,
		0.215,
		9,
		0.157
	},
	["beast_phoenix"] = {
		0.74,
		0.498,
		0.142,
		12,
		0.16
	},
	["rift_beetle"] = {
		0.558,
		0.665,
		0.225,
		21,
		0.155
	},
	["rift_blood"] = {
		0.616,
		0.519,
		0.26,
		5,
		0.19
	},
	["rift_glacier"] = {
		0.699,
		0.549,
		0.379,
		3,
		0.213
	},
	["rift_lantern"] = {
		0.569,
		0.53,
		0.376,
		6,
		0.187
	},
	["rift_prism"] = {
		0.643,
		0.59,
		0.203,
		0,
		0.17
	},
	["rift_queer"] = {
		0.628,
		0.512,
		0.245,
		10,
		0.17
	},
	["rift_tidejaw"] = {
		0.489,
		0.579,
		0.3,
		-55,
		0.202,
		22
	},
	["train_mir"] = {
		0.394,
		0.565,
		0.293,
		-41,
		0.17,
		-32
	},
	["train_nuri"] = {
		0.733,
		0.457,
		0.265,
		-5,
		0.179
	},
	["train_podo"] = {
		0.447,
		0.459,
		0.372,
		1,
		0.191
	},
	["train_punch"] = {
		0.594,
		0.601,
		0.33,
		3,
		0.205
	},
	["train_sori"] = {
		0.6,
		0.458,
		0.652,
		7,
		0.378,
		2
	},
	["train_tori"] = {
		0.571,
		0.542,
		0.331,
		-1,
		0.21
	}
}
local v_u_13 = {
	["drake"] = {
		0.679,
		0.611,
		0.307,
		4,
		0.16
	},
	["fox"] = {
		0.691,
		0.597,
		0.241,
		6,
		0.17
	},
	["phoenix"] = {
		0.69,
		0.474,
		0.19,
		10,
		0.17
	},
	["wisp"] = {
		0.591,
		0.639,
		0.288,
		6,
		0.155
	},
	["beast_fox"] = {
		0.737,
		0.624,
		0.225,
		7,
		0.18
	},
	["beast_phoenix"] = {
		0.734,
		0.53,
		0.167,
		13,
		0.166
	}
}
local v_u_14 = {
	0.55,
	0.58,
	0.29,
	4,
	0.19
}
local v_u_15 = {
	["wisp"] = 1,
	["drake"] = 3,
	["fox"] = 3,
	["phoenix"] = 2,
	["beast_fox"] = 5,
	["beast_phoenix"] = 4
}
v2.scarfVisible = v_u_1.scarfVisible
local function v_u_31(p_u_16) -- name: makeScarf
	-- upvalues: (copy) v_u_1
	local v_u_17 = Instance.new("Frame")
	v_u_17.Name = "BellScarf"
	v_u_17.BackgroundTransparency = 1
	v_u_17.Size = UDim2.fromScale(1, 1)
	v_u_17.ZIndex = p_u_16.ZIndex + 6
	local function v25(p18, p19, p20, p21, p22, p23) -- name: fabric
		-- upvalues: (ref) v_u_1, (copy) v_u_17
		local v24 = v_u_1.scarf(v_u_17, p18, 0, 0, 1)
		v24.ImageRectOffset = v24.ImageRectOffset + Vector2.new(p19, p20)
		v24.ImageRectSize = Vector2.new(p21, p22)
		v24.ScaleType = Enum.ScaleType.Stretch
		v24.ZIndex = v_u_17.ZIndex + p23
		return v24
	end
	local v_u_26 = v25("Wrap", 45, 10, 206, 113, 1)
	v_u_26.AnchorPoint = Vector2.new(0.5, 0.715)
	local v_u_27 = Instance.new("ImageLabel")
	v_u_27.Name = "Chin"
	v_u_27.BackgroundTransparency = 1
	v_u_27.Size = UDim2.fromScale(1, 1)
	v_u_27.ZIndex = v_u_17.ZIndex + 2
	v_u_27.Parent = v_u_17
	local v28 = Instance.new("UIGradient")
	v28.Name = "Neck"
	v28.Rotation = 90
	v28.Parent = v_u_27
	local v_u_29 = v25("Fringe", 3, 101, 219, 151, 3)
	local v30 = Instance.new("UIGradient")
	v30.Rotation = 90
	v30.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.035, 0), NumberSequenceKeypoint.new(1, 0) })
	v30.Parent = v_u_29
	if game:GetService("RunService"):IsClient() and not p_u_16.IsLoaded then
		v_u_26.Visible = false
		v_u_29.Visible = false
		v_u_27.Visible = false
		task.defer(function()
			-- upvalues: (copy) v_u_17, (copy) p_u_16, (copy) v_u_26, (copy) v_u_29, (copy) v_u_27
			for _ = 1, 40 do
				if not v_u_17.Parent then
					return
				end
				if p_u_16.IsLoaded then
					break
				end
				task.wait(0.075)
			end
			if v_u_17.Parent then
				v_u_26.Visible = true
				v_u_29.Visible = true
				v_u_27.Visible = true
			end
		end)
	end
	v_u_17.Parent = p_u_16
	return v_u_17
end
function v2.pet(p32, p33, p34, p35, p36, p37) -- name: pet
	-- upvalues: (copy) v_u_1, (copy) v_u_31, (copy) v_u_13, (copy) v_u_12, (copy) v_u_14, (copy) v_u_15
	local v38 = p32:FindFirstChild("BellScarf")
	if v_u_1.scarfVisible(p33) then
		local v39 = v38 or v_u_31(p32)
		if p35 and p34 then
			p34 = "beast_" .. p34 or p34
		end
		local v40 = p36 and v_u_13[p34] or (v_u_12[p34] or v_u_14)
		local v41, v42, v43, v44, v45 = table.unpack(v40)
		if p37 and v_u_15[p34] then
			local v46 = (p37 - 1) % 4
			if v46 == 2 then
				v42 = v42 - v_u_15[p34] / 64
			elseif v46 == 3 then
				v42 = v42 + 0.015625
			end
		end
		local v47 = v39.Wrap
		local v48 = v39.Chin
		local v49 = v39.Fringe
		v47.Position = UDim2.fromScale(v41, v42)
		v47.Size = UDim2.fromScale(v43, v43 * 0.5)
		v47.Rotation = v44
		v48.Image = p32.Image
		v48.ImageRectOffset = p32.ImageRectOffset
		v48.ImageRectSize = p32.ImageRectSize
		v48.ScaleType = p32.ScaleType
		v48.ResampleMode = p32.ResampleMode
		v48.ImageColor3 = p32.ImageColor3
		local v50 = v48.Neck
		local v51 = (p34 or "default") .. (p36 and "_shiny" or "")
		if v39:GetAttribute("Variant") ~= v51 then
			v39:SetAttribute("Variant", v51)
			local v52 = v40[2] - v43 * 0.46
			local v53 = v40[2] - v43 * 0.159
			v50.Rotation = math.clamp(v44, -16, 16) * 0.4 + 90
			v50.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(v52 - 0.01, 1),
				NumberSequenceKeypoint.new(v52, 0),
				NumberSequenceKeypoint.new(v53, 0),
				NumberSequenceKeypoint.new(v53 + 0.015, 1),
				NumberSequenceKeypoint.new(1, 1)
			})
		end
		v50.Offset = Vector2.new(0, v42 - v40[2])
		local v54 = p34 == "train_sori"
		if v54 ~= (v49.ImageRectSize.X < 0) then
			v49.ImageRectOffset = v49.ImageRectOffset + Vector2.new(v49.ImageRectSize.X, 0)
			v49.ImageRectSize = Vector2.new(-v49.ImageRectSize.X, v49.ImageRectSize.Y)
		end
		v49.AnchorPoint = Vector2.new(v54 and 0.35 or 0.65, 0.06)
		local v55 = UDim2.fromScale
		local v56
		if v54 then
			v56 = 0.45
		else
			local v57 = v45 * 1.55
			local v58 = v43 * 1.06
			v56 = math.min(v57, v58)
		end
		v49.Size = v55(v56, v45)
		v49.Position = UDim2.fromScale(v41 + (v54 and 0.061 or v43 * 0.04), v42 + (v54 and 0.021 or v43 * 0.018))
		local v59 = v40[6] or v44 * 0.25 + 5
		v49.Rotation = v59
		v39.Visible = true
		return v49, v59
	end
	if v38 then
		v38.Visible = false
	end
end
function v2.sway(p60, p61, p62) -- name: sway
	local v63 = p62 * 3.6 - 0.45
	local v64 = math.sin(v63) * 5
	local v65 = p62 * 7.2
	local v66 = v64 + math.sin(v65) * 2
	local v67 = math.round(v66)
	if p60.ImageRectSize.X < 0 then
		local v68 = v67 * 0.45
		v67 = math.round(v68) or v67
	end
	local v69 = p61 + v67
	if p60.Rotation ~= v69 then
		p60.Rotation = v69
	end
end
local v_u_70 = Color3.fromHex
local v_u_71 = {
	"6D260E",
	"D46E1E",
	"FFDF75",
	"FFFBC0",
	"ED9930",
	"9A4415",
	"F1A936",
	"FFF8A4",
	"C36119"
}
local v_u_72 = {
	"4A6CEE",
	"60FFDF",
	"ADFFD0",
	"57E3FF",
	"B779FE"
}
local function v_u_82(p73, p74, p75, p76, p77, p78, p79, p80) -- name: rect
	-- upvalues: (copy) v_u_70
	local v81 = Instance.new("Frame")
	v81.Name = p74
	v81.BorderSizePixel = 0
	v81.BackgroundColor3 = v_u_70(p79 or "FFFFFF")
	v81.Position = UDim2.fromOffset(p75, p76)
	v81.Size = UDim2.fromOffset(p77, p78)
	v81.ZIndex = p80 or 1
	v81.Parent = p73
	return v81
end
local function v_u_90(p83, p84, p85) -- name: sheen
	-- upvalues: (copy) v_u_70
	local v86 = {}
	for v87, v88 in ipairs(p84) do
		v86[v87] = ColorSequenceKeypoint.new((v87 - 1) / (#p84 - 1), v_u_70(v88))
	end
	local v89 = Instance.new("UIGradient")
	v89.Rotation = p85 or 0
	v89.Color = ColorSequence.new(v86)
	v89.Parent = p83
	return v89
end
local function v_u_98(p91, p92, p93, p94, p95, p96) -- name: gem
	-- upvalues: (copy) v_u_82, (copy) v_u_90, (copy) v_u_71
	local v97 = v_u_82(p91, "Jewel", p92 - p94, p93 - p94, p94 * 2, p94 * 2, "100E20", p96)
	v97.Rotation = 45
	v_u_90(v_u_82(v97, "Facet", 2, 2, 2 * (p94 - 2), 2 * (p94 - 2), nil, 2), v_u_71, 35)
	if p94 >= 7 then
		v_u_90(v_u_82(v97, "Facet", 4, 4, 2 * (p94 - 4), 2 * (p94 - 4), nil, 3), {
			"FFFEDE",
			p95,
			"0A516B",
			"13304B"
		}, 45)
		v_u_82(v97, "Glint", 5, 5, 3, 3, "F1FFFF", 4)
	else
		v_u_82(v97, "Facet", 3, 3, 2 * (p94 - 3), 2 * (p94 - 3), p95, 3)
	end
end
local function v_u_113(p99, p100, p101, p102, p103) -- name: cog
	-- upvalues: (copy) v_u_82, (copy) v_u_90, (copy) v_u_71, (copy) v_u_98
	local v104 = v_u_82(p99, "Clockwork", p100 - 18, p101 - 18, 36, 36, "100E20", 7)
	v104.BackgroundTransparency = 1
	if p102 then
		v104.AnchorPoint = Vector2.new(0.5, 0.5)
		v104.Position = UDim2.fromOffset(p100, p101)
		local v105 = Instance.new("UIScale")
		v105.Scale = 0.76
		v105.Parent = v104
	end
	for v106 = 0, 3 do
		local v107 = v_u_82(v104, "Teeth", 12, -2, 12, 40, "100E20", 1)
		v107.Rotation = v106 * 45
		v_u_90(v_u_82(v107, "Tooth", 2, 2, 8, 36, nil, 2), v_u_71, 90)
	end
	for v108, v109 in ipairs({
		"532316",
		"FFFFFF",
		"83401B",
		"172238"
	}) do
		local v110 = 16 - v108 * 2
		for v111 = 0, 1 do
			local v112 = v_u_82(v104, "Bearing", 18 - v110, 18 - v110, 2 * v110, 2 * v110, v109, v108 + 1)
			v112.Rotation = v111 * 45
			if v108 ~= 2 then
				continue
			end
			v_u_90(v112, v_u_71, 55)
		end
	end
	v_u_98(v104, 18, 18, 9, p103, 8)
end
function v2.trainMask(p114) -- name: trainMask
	local v115
	if p114 < 100 and p114 then
		v115 = p114
	else
		local v116 = p114 * 1.09
		v115 = math.round(v116)
	end
	local v117 = (p114 - v115) * 0.5
	local v118 = math.floor(v117)
	local v119 = (p114 - v115) * 0.66
	local v120 = math.floor(v119)
	local v121 = v115 * 0.125
	local v122 = v118 + math.round(v121)
	local v123 = v115 * 0.158
	local v124 = v120 + math.round(v123)
	local v125 = v115 * 0.75
	local v126 = math.round(v125)
	local v127 = v115 * 0.72
	return v122, v124, v126, math.round(v127)
end
local function v_u_139(p128, p129) -- name: express
	-- upvalues: (copy) v_u_90
	local v130 = p128.Size.X.Offset
	local v131
	if v130 < 100 and v130 then
		v131 = v130
	else
		local v132 = v130 * 1.09
		v131 = math.round(v132)
	end
	local v133 = (v130 - v131) * 0.5
	local v134 = math.floor(v133)
	local v135 = (v130 - v131) * 0.66
	local v136 = math.floor(v135)
	local v137 = Instance.new("ImageLabel")
	v137.Name = "LastTrainAurora"
	v137.BackgroundTransparency = 1
	v137.Position = UDim2.fromOffset(v134, v136)
	v137.Size = UDim2.fromOffset(v131, v131)
	v137.ZIndex = 3
	v137.Interactable = false
	v137.Image = "rbxassetid://85265163223038"
	v137.Parent = p128
	if p129 then
		local v138 = v_u_90(v137, {
			"E4E6FA",
			"E4E6FA",
			"FFFFFF",
			"E4E6FA",
			"E4E6FA"
		}, 25)
		v138.Name = "Shine"
		return v138
	end
end
local function v_u_152(p140, p141, p142, p143) -- name: trainDecor
	-- upvalues: (copy) v_u_82, (copy) v_u_1, (copy) v_u_98
	local v144 = v_u_82(p140, "StationTrim", 0, 0, 232, 232, "100E20", 4)
	v144.BackgroundTransparency = 1
	v144.Interactable = false
	local v145 = Instance.new("UIScale")
	v145.Scale = p140.Size.X.Offset / 232
	v145.Parent = v144
	if p142.window and p141 then
		local v146 = v_u_82(p141, "CarriageGlass", 0, 0, 1, 1, "C3F9FF", 8)
		v146.Size = UDim2.fromScale(1, 1)
		v146.Interactable = false
		local v147 = Instance.new("UIGradient")
		v147.Rotation = 32
		v147.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.61),
			NumberSequenceKeypoint.new(0.16, 0.88),
			NumberSequenceKeypoint.new(0.165, 1),
			NumberSequenceKeypoint.new(0.19, 1),
			NumberSequenceKeypoint.new(0.192, 0.83),
			NumberSequenceKeypoint.new(0.211, 0.83),
			NumberSequenceKeypoint.new(0.214, 1),
			NumberSequenceKeypoint.new(0.85, 1),
			NumberSequenceKeypoint.new(1, 0.73)
		})
		v147.Parent = v146
	end
	if p142.parcel then
		v_u_1.art(v144, "ParcelSticker", 4, 12, -5, 186, 41).ZIndex = 6
	end
	if p142.badge then
		v_u_98(v144, 215, 177, 12, "0DCABC", 6)
		for v148 = 0, 2 do
			v_u_82(v144, "Ice", 214, 168, 2, 18, "EFFFFF", 7).Rotation = v148 * 60
		end
	end
	if p142.color then
		for _, v149 in ipairs({ 18, 214 }) do
			v_u_98(v144, v149, 110, 8, p143, 6)
		end
	end
	if p142.star or p142.aurora then
		for _, v150 in ipairs({ 58, 174 }) do
			local v151 = v_u_82(v144, "TicketStar", v150 - 4, 207, 8, 8, p142.aurora and "88FFEB" or "FFE883", 6)
			v151.Rotation = 45
			v_u_82(v151, "Center", 2, 2, 4, 4, "FFFFFF")
		end
	end
	return v144
end
local function v_u_168(p153, p154, p155) -- name: window
	-- upvalues: (copy) v_u_82, (copy) v_u_90, (copy) v_u_71, (copy) v_u_113
	local v156 = v_u_82(p153, "BrassRail", 0, 0, 232, 232, "100E20", 3)
	v156.BackgroundTransparency = 1
	v156.Interactable = false
	local v157 = Instance.new("UIScale")
	v157.Scale = p153.Size.X.Offset / 232
	v157.Parent = v156
	if p155 then
		for _, v158 in ipairs({ 0, 216 }) do
			v_u_90(v_u_82(v156, "Rim", 10, v158, 212, 16), v_u_71, 90)
			v_u_90(v_u_82(v156, "Rim", v158, 10, 16, 212), v_u_71, 0)
		end
		for _, v159 in ipairs({ 14, 218 }) do
			for _, v160 in ipairs({ 14, 218 }) do
				v_u_82(v156, "Stud", v159 - 11, v160 - 11, 22, 22, p154, 3).Rotation = 45
			end
		end
		return v156
	else
		for v161 = 0, 3 do
			local v162 = v_u_82(v156, "Side", 0, 0, 232, 232, "100E20", 1)
			v162.BackgroundTransparency = 1
			v162.Rotation = v161 * 90
			v_u_82(v162, "Rim", 10, 0, 212, 16, "100E20")
			v_u_90(v_u_82(v162, "Edge", 12, 2, 208, 11, nil, 2), v_u_71, 0)
			v_u_82(v162, "Enamel", 14, 6, 204, 5, "0A374B", 3)
			v_u_82(v162, "Fillet", 18, 6, 196, 2, "137878", 4)
			for _, v163 in ipairs({ 28, 176 }) do
				local v164 = v_u_82(v162, "Brace", v163, 3, 28, 10, "572010", 5)
				v_u_90(v_u_82(v164, "Flute", 1, 1, 26, 7), v_u_71, 90)
				v_u_82(v164, "Seam", 12, 1, 3, 7, "753918", 3)
			end
			local v165 = v_u_82(v162, "Light", 16, 2, 200, 3, nil, 6)
			local v166 = Instance.new("UIGradient")
			v166.Name = "Shine"
			v166.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.37, 1),
				NumberSequenceKeypoint.new(0.5, 0),
				NumberSequenceKeypoint.new(0.63, 1),
				NumberSequenceKeypoint.new(1, 1)
			})
			v166.Parent = v165
		end
		for _, v167 in ipairs({ 14, 218 }) do
			v_u_113(v156, v167, 14, false, p154)
			v_u_113(v156, v167, 218, true, p154)
		end
		return v156
	end
end
local function v_u_184(p169, p170, p171, p172, p173) -- name: ornament
	-- upvalues: (copy) v_u_82, (copy) v_u_1, (copy) v_u_98, (copy) v_u_90, (copy) v_u_71, (copy) v_u_72
	local v174 = v_u_82(p169, "StationTrim", 0, 0, 232, 232, "100E20", 4)
	v174.BackgroundTransparency = 1
	v174.Interactable = false
	local v175 = Instance.new("UIScale")
	v175.Scale = p169.Size.X.Offset / 232
	v175.Parent = v174
	if p170.parcel then
		v_u_1.art(v174, "ParcelSticker", 4, 12, p172 and -7 or 4, p172 and 192 or 182, 43).ZIndex = 8
	end
	if p170.badge then
		local v176 = p172 and 224 or 212
		v_u_98(v174, v176, 158, 14, "41DDE3", 6)
		for v177 = 0, 2 do
			v_u_82(v174, "Flake", v176 - 1, 147, 3, 22, "F0FFFF", 7).Rotation = v177 * 60
		end
	end
	if p170.color then
		local v178 = v_u_82(v174, "Lantern", (p172 and 7 or 18) - 11, 75, 22, 29, "100E20", 8)
		v_u_90(v_u_82(v178, "Glass", 3, 2, 16, 25), {
			"6B2C1F",
			p171,
			"FFFFEC",
			p171,
			"743024"
		}, 0)
		for _, v179 in ipairs({ -1, 24 }) do
			v_u_90(v_u_82(v178, "Cap", -2, v179, 26, 6, nil, 3), v_u_71)
		end
		v_u_82(v178, "Loop", 8, -5, 6, 5, "FFD371")
	end
	if p170.star or (p170.aurora or p172) then
		local v180 = p172 and 224 or (p173 and 223 or 216)
		if p172 then
			for v181 = 0, 1 do
				local v182 = v_u_82(v174, "Buckle", v181 == 0 and 74 or 118, v180 - 4, 40, 9, "100E20", 2)
				v182.Rotation = v181 == 0 and 8 or -8
				v_u_90(v_u_82(v182, "Inlay", 2, 2, 36, 5), p170.aurora and v_u_72 or v_u_71)
			end
		end
		v_u_98(v174, 116, v180, 10, p170.aurora and "D694FF" or p171, 6)
		if p170.star then
			for _, v183 in ipairs({
				-35,
				-20,
				20,
				35
			}) do
				v_u_98(v174, 116 + v183, v180 - 2, math.abs(v183) == 20 and 6 or 5, "FFFCD5", 5)
			end
		end
	end
	return v174
end
local function v_u_197(p185, p186, p187, p188) -- name: landscape
	-- upvalues: (copy) v_u_70, (copy) v_u_1, (copy) v_u_82, (copy) v_u_90, (copy) v_u_72
	local v189 = Instance.new("ImageLabel")
	v189.Name = p186 and "StationSky" or "Midnight"
	v189.ZIndex = 0
	v189.Size = UDim2.fromScale(1, 1)
	v189.BorderSizePixel = 0
	v189.BackgroundColor3 = v_u_70("122A51")
	if p186 then
		v189.Image = v_u_1.sheets[1]
		v189.ScaleType = Enum.ScaleType.Crop
		v189.ImageColor3 = v_u_70("A1C4E0")
		v189.ResampleMode = Enum.ResamplerMode.Pixelated
	end
	v189.Parent = p185
	local v190 = p185:FindFirstChild("LookHalo")
	if v190 and p186 then
		v190.ImageTransparency = 0.77
	end
	if p187 or p186 then
		local v191 = v_u_82(v189, "NorthernLights", 0, 0, 1, 1)
		v191.Size = UDim2.fromScale(1, 0.65)
		local v192 = v_u_90(v191, v_u_72, 72)
		v192.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.94),
			NumberSequenceKeypoint.new(0.24, 0.66),
			NumberSequenceKeypoint.new(0.4, 0.89),
			NumberSequenceKeypoint.new(0.67, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
		local v193 = {}
		for v194 = 1, p188 and 14 or 5 do
			local v195 = v194 % 4 == 0 and 4 or 2
			local v196 = v_u_82(v189, "Snow", 0, 0, v195, v195, "EAFFFF", 2)
			v196.BackgroundTransparency = v194 % 4 * 0.13 + 0.08
			v196.Position = UDim2.fromScale(v194 * 0.618 % 1, v194 * 0.367 % 1)
			v193[v194] = v196
		end
		return v192, v193
	end
end
local function v_u_239(p_u_198, p_u_199, p200, p_u_201, p_u_202, p203, p_u_204) -- name: shimmer
	-- upvalues: (copy) v_u_82
	local v_u_205 = {}
	if p200 then
		for _, v206 in ipairs(p200:GetChildren()) do
			if v206.Name ~= "Side" then
				continue
			end
			local v207 = v206.Light.Shine
			table.insert(v_u_205, v207)
		end
	end
	local v_u_208 = {}
	for v209, v210 in ipairs(p_u_204 and {
		{ 116, 9 },
		{ 213, 21 },
		{ 157, 213 },
		{ 17, 60 }
	} or (p203 and {
		{ 39, 4 },
		{ 227, 56 },
		{ 177, 226 },
		{ 4, 154 }
	} or {
		{ 37, 40 },
		{ 197, 53 },
		{ 188, 193 },
		{ 26, 148 }
	})) do
		local v211 = v_u_82(p_u_199, "Spark", v210[1], v210[2], 1, 1, "FFFCE1", 12)
		v211.BackgroundTransparency = 1
		v_u_82(v211, "Ray", -1, -11, 2, 22, "FFF6BC")
		v_u_82(v211, "Ray", -8, -1, 16, 2, "FFF6BC")
		v_u_82(v211, "Core", -3, -3, 6, 6, "FFFFFF", 2).Rotation = 45
		local v212 = Instance.new("UIScale")
		v212.Parent = v211
		v_u_208[v209] = v212
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_198, (copy) p_u_199, (copy) p_u_204, (copy) v_u_205, (copy) v_u_208, (copy) p_u_201, (copy) p_u_202
		local v213 = os.clock()
		while p_u_198:IsDescendantOf(game) and p_u_199.Parent do
			local v214 = os.clock() - v213
			local v215 = v214 / 3.8 % 1
			if p_u_204 then
				local v216 = p_u_204
				local v217 = Vector2.new
				local v218 = v215 * 2.2 - 0.8
				v216.Offset = v217(math.clamp(v218, -0.8, 0.8), 0)
			end
			for v219, v220 in ipairs(v_u_205) do
				local v221 = Vector2.new
				local v222 = (v215 * 5 - v219 + 0.95) * 1.4 - 0.7
				v220.Offset = v221(math.clamp(v222, -0.72, 0.72), 0)
			end
			for v223, v224 in ipairs(v_u_208) do
				local v225 = v215 * 5 - v223 + 0.7
				local v226 = 1 - math.abs(v225) * 2.7
				local v227 = math.max(0, v226)
				v224.Scale = v227 * v227 * (3 - v227 * 2)
			end
			if p_u_201 then
				local v228 = p_u_201
				local v229 = Vector2.new
				local v230 = v214 * 1.12
				local v231 = math.sin(v230) * 0.045
				local v232 = v214 * 0.82
				v228.Offset = v229(v231, math.sin(v232) * 0.065)
				for v233, v234 in ipairs(p_u_202) do
					local v235 = (v233 * 0.367 + v214 * (0.1 + 0.023 * (v233 % 5))) % 1
					local v236 = UDim2.fromScale
					local v237 = 0.05 + 0.86 * (v233 * 0.618 % 1)
					local v238 = v214 * 1.6 + v233
					v234.Position = v236(v237 + math.sin(v238) * 0.038, v235 * 0.96)
				end
			end
			task.wait(0.05)
		end
	end)
end
function v2.profile(p240, p241, p242, p243, p244) -- name: profile
	-- upvalues: (copy) v_u_3, (copy) v_u_197, (copy) v_u_139, (copy) v_u_152, (copy) v_u_239, (copy) v_u_168, (copy) v_u_184, (copy) v_u_113
	local v245 = p242 == "train" and true or p242 == "window"
	local v246 = p243 or {}
	local v247 = v246.station
	if v245 or (v247 or (v246.window or (v246.star or (v246.aurora or (v246.parcel or (v246.badge or v246.color)))))) then
		local v248 = v_u_3[v246.color] or "8CFFEC"
		local v249 = p240.Size.X.Offset < 100
		local v250 = p241:FindFirstChild("PortraitMask")
		local v251, v252
		if v250 and (v247 or (v245 or v246.aurora)) then
			v251, v252 = v_u_197(v250, v247, v246.aurora, p244)
		else
			v252 = nil
			v251 = nil
		end
		if p242 == "train" then
			local v253 = v_u_139
			local v254
			if p244 then
				v254 = not v249
			else
				v254 = p244
			end
			local v255 = v253(p240, v254)
			if not v249 then
				local v256 = v_u_152(p240, v250, v246, v248)
				if p244 then
					v_u_239(p240, v256, nil, v251, v252, true, v255)
				end
			end
		else
			local v257
			if v245 then
				v257 = v_u_168(p240, v248, v249)
			else
				v257 = v245
			end
			if not v249 then
				local v258 = v_u_184(p240, v246, v248, v245, p242 ~= "plain")
				if not v245 and v246.window then
					for _, v259 in ipairs({ 18, 214 }) do
						v_u_113(v258, v259, 54, true, v248)
					end
				end
				if p244 then
					v_u_239(p240, v258, v257, v251, v252, v245)
				end
			end
		end
	else
		return
	end
end
function v2.outfit(p260, p261) -- name: outfit
	local v262 = p261 and not p261.hide and (p261.decor and p261.decor["4"] and 2 or (p261.uniform and 1 or 0)) or 0
	if p260:GetAttribute("TrainOutfit") == v262 then
		return
	else
		p260:SetAttribute("TrainOutfit", v262)
		local v263 = p260:FindFirstChild("NewYearCoat")
		if v263 then
			v263:Destroy()
		end
		if v262 ~= 0 then
			local v264 = Instance.new("UIGradient")
			v264.Name = "NewYearCoat"
			v264.Rotation = 90
			v264.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(0.4, Color3.new(1, 1, 1)),
				ColorSequenceKeypoint.new(0.53, Color3.fromHex(v262 == 2 and "E9A2FF" or "84FFDC")),
				ColorSequenceKeypoint.new(0.9, Color3.fromHex(v262 == 2 and "9A99FF" or "8EE8FF")),
				ColorSequenceKeypoint.new(1, Color3.fromHex("FFCC80"))
			})
			v264.Parent = p260
		end
	end
end
return v2
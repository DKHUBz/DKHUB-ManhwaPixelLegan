-- Path : ReplicatedStorage.ManhwaPixel.FreyUltimateV02
local v_u_1 = require(script.Parent.FreyUltimateAtlas)
local v_u_2 = math.round
local v_u_3 = math.clamp
local v_u_4 = {}
local v_u_5 = {}
for v6 = 0, 3 do
	local v7 = v6 % 2 == 1
	local v8 = v6 >= 2
	local v9 = NumberSequenceKeypoint.new
	v_u_4[v6] = NumberSequence.new({
		v9(0, v7 and 1 or 0),
		v9(0.055, v7 and 0.76 or 0),
		v9(0.19, 0),
		v9(0.87, 0),
		v9(0.97, v8 and 0.9 or 0),
		v9(1, v8 and 1 or 0)
	})
end
local function v_u_12(p10) -- name: taper
	local v11 = Instance.new("UIGradient")
	v11.Rotation = 90
	v11.Parent = p10
	return {
		["fade"] = v11,
		["sides"] = {}
	}
end
local function v_u_60(p_u_13, p_u_14, p_u_15, p_u_16, p17, p_u_18, p_u_19, p_u_20) -- name: feather
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	local v_u_21 = p_u_16 and -1 or 1
	local v22 = p_u_15[7] == 0
	local v23 = p_u_15[7] + p_u_15[9] == 640
	local v_u_24 = (p_u_15[8] == 0 and 1 or 0) + (p_u_15[8] + p_u_15[10] == 360 and 2 or 0)
	local v25 = p_u_15[5] / 13
	local v26 = math.floor(v25)
	local v27 = v_u_2(50 * p_u_15[5] / (p_u_15[9] * 6))
	local v28 = math.max(1, v27)
	local v_u_29 = math.min(v26, v28)
	local v30 = v22 and (v_u_29 * 6 or 0) or 0
	local v31 = p_u_15[5] - (v23 and (v_u_29 * 6 or 0) or 0)
	local v_u_32 = v_u_2(p17 - p_u_19 * 0.5)
	local v33
	if p_u_16 then
		v33 = p_u_15[5] - v30 or v30
	else
		v33 = v30
	end
	local v34 = v_u_2(v33 * p_u_19 / p_u_15[5])
	local v35
	if p_u_16 then
		v35 = p_u_15[5] - v31 or v31
	else
		v35 = v31
	end
	local v36 = v_u_2(v35 * p_u_19 / p_u_15[5])
	local v_u_37 = math.min(v34, v36)
	local function v_u_48(p38, p39, p40, p41) -- name: piece
		-- upvalues: (copy) p_u_16, (copy) p_u_15, (copy) p_u_19, (ref) v_u_2, (copy) v_u_32, (copy) v_u_37, (copy) p_u_18, (copy) p_u_20, (copy) v_u_21
		local v42
		if p_u_16 then
			v42 = p_u_15[5] - p39 or p39
		else
			v42 = p39
		end
		local v43 = v_u_2(v42 * p_u_19 / p_u_15[5])
		local v44
		if p_u_16 then
			v44 = p_u_15[5] - p40 or p40
		else
			v44 = p40
		end
		local v45 = v_u_2(v44 * p_u_19 / p_u_15[5])
		local v46 = v43 - v45
		local v47 = math.abs(v46)
		p38.Position = UDim2.fromOffset(p41 and v_u_32 + v_u_37 + v47 * 0.5 or math.min(v43, v45) - v_u_37, p41 and v_u_2(p_u_18) or 0)
		p38.Size = UDim2.fromOffset(v47, p_u_20)
		p38.ImageRectOffset = Vector2.new(p_u_15[3] + (p_u_16 and p40 and p40 or p39), p_u_15[4])
		p38.ImageRectSize = Vector2.new(v_u_21 * (p40 - p39), p_u_15[6])
	end
	v_u_48(p_u_14, v30, v31, true)
	if v_u_24 ~= p_u_13.flags then
		p_u_13.fade.Transparency = v_u_4[v_u_24]
		p_u_13.flags = v_u_24
	end
	local v_u_49 = 0
	local function v56(p50, p51) -- name: side
		-- upvalues: (ref) v_u_49, (copy) p_u_13, (copy) p_u_14, (copy) v_u_24, (ref) v_u_4, (copy) v_u_48, (copy) v_u_29
		v_u_49 = v_u_49 + 1
		local v52 = p_u_13.sides[v_u_49]
		if not v52 then
			local v53 = Instance.new("ImageLabel")
			v53.Name = "Edge" .. v_u_49
			v53.BackgroundTransparency = 1
			v53.ResampleMode = Enum.ResamplerMode.Pixelated
			v53.ZIndex = p_u_14.ZIndex
			v53.Parent = p_u_14
			v52 = {
				["image"] = v53,
				["fade"] = p_u_13.fade:Clone(),
				["flags"] = v_u_24
			}
			v52.fade.Parent = v53
			p_u_13.sides[v_u_49] = v52
		end
		local v54 = v52.image
		if v52.flags ~= v_u_24 then
			v52.fade.Transparency = v_u_4[v_u_24]
			v52.flags = v_u_24
		end
		if v54.Image ~= p_u_14.Image then
			v54.Image = p_u_14.Image
		end
		v_u_48(v54, p50, p50 + v_u_29, false)
		local v55 = (p51 - 0.5) / 6
		v54.ImageTransparency = v55 * v55 * (3 - 2 * v55)
		v54.Visible = true
	end
	local v57 = v_u_49
	for v58 = 1, 6 do
		if v23 then
			v56(v31 + (v58 - 1) * v_u_29, v58)
		end
		if not v22 then
			continue
		end
		v56(v30 - v58 * v_u_29, v58)
	end
	for v59 = v57 + 1, #p_u_13.sides do
		p_u_13.sides[v59].image.Visible = false
	end
end
function v_u_5.Init(p61, p62, p63, p64) -- name: Init
	-- upvalues: (copy) v_u_12, (copy) v_u_1
	local v65 = {}
	for v66, v67 in ipairs({
		24,
		95,
		96,
		25,
		98,
		94
	}) do
		local v68 = p64((v66 == 1 and true or v66 == 4) and p62.ground or p62.effects, "FreyV02_" .. p63.id .. "_" .. v66, v67)
		v68.AnchorPoint = Vector2.new(0.5, 0.5)
		v65[v66] = v68
	end
	p61.ulayers = v65
	p61.edges = {
		[4] = v_u_12(v65[4]),
		[5] = v_u_12(v65[5])
	}
	local v69 = Instance.new("AudioPlayer")
	v69.Name = "FreyUltVoice_" .. p63.id
	v69.Volume = 0
	v69.Asset = v_u_1.Sound
	v69.Parent = p62.c.audio.root
	local v70 = Instance.new("Wire")
	v70.SourceInstance = v69
	v70.TargetInstance = p62.c.audio.master
	v70.Parent = v69
	p61.ultVoice = v69
end
function v_u_5.Hide(p71) -- name: Hide
	for _, v72 in ipairs(p71.ulayers) do
		v72.Visible = false
	end
end
function v_u_5.Clear(p73) -- name: Clear
	for _, v74 in ipairs(p73.ulayers) do
		v74:Destroy()
	end
	p73.ultVoice:Destroy()
end
function v_u_5.Prime(p75, p76, p77, p78) -- name: Prime
	-- upvalues: (copy) v_u_1
	local v79 = p76 == 2 and v_u_1.Timeline.Lava or v_u_1.Timeline.Field
	local v80 = #v79
	for v81 = p77, math.min(p78, v80) do
		for _, v82 in ipairs(v79[v81]) do
			p75[v_u_1.Pages[v82[2]]] = true
		end
	end
end
function v_u_5.Draw(p83, p84, p85, p86, p87, p88, p89, p90) -- name: Draw
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_60
	local v91 = (p86.j == 2 and v_u_1.Timeline.Lava or v_u_1.Timeline.Field)[p87]
	if v91 then
		local v92 = p83.views[p86.target]
		if v92 and (v92.x and (v92.y and v92.data.hp > 0)) then
			local v93 = v92.x
			local v94 = v92.y
			p86.tx = v93
			p86.ty = v94
			p86.h = v_u_3((v92.bodyHeight or 150) / 142, 1.08, 1.48)
		elseif not p86.tx then
			local v95, v96 = p83:Point(p86.target, true)
			p86.tx = v95
			p86.ty = v96
			p86.h = 1.2
		end
		local v97 = p89 / 142
		local v98 = p88 and -1 or 1
		local v99 = v98 * (p86.tx - p84.x)
		local v100 = p86.h
		local v101 = v_u_3((v99 - 28) / 186, 0.79, 1.48)
		local v102 = math.min(v100, v101)
		local v103 = (p87 - 1) / 20
		local v104 = 0
		for _, v105 in ipairs(v91) do
			local v106 = v105[1]
			local v107 = p85.ulayers[v106]
			local v108 = v105[7] + 0.5 * v105[9]
			local v109 = v105[8] + 0.5 * v105[10]
			local v110, v111, v112, v113
			if v106 <= 2 then
				local v114 = p86.j == 2 and 144 or 145
				v110 = p84.x + v98 * (v108 - v114) * v97
				v111 = p84.y + (v109 - 281) * v97
				v112 = v97
				v113 = v112
				local v115 = v112
				v112 = v113
				v115 = v113
			elseif v106 == 3 then
				local v116 = v_u_3((v103 - 1.6) / 0.7, 0, 1)
				local v117 = v116 * (v116 * 0.23 + 0.77)
				local v118 = 3.141592653589793 * v116
				local v119 = math.sin(v118) * 15
				local v120 = v_u_2(p90) + 67
				local v121 = v120 + 144
				local v122 = v121 + (470 - v121) * v117
				local v123 = v116 + 202 - v119
				local v124 = p84.x + v98 * v120 * v97
				v110 = v124 + (p86.tx - v124) * v117 + v98 * (v108 - v122) * v97
				local v125 = p84.y - 79 * v97
				v111 = v125 + (p86.ty - v102 * 78 - v125) * v116 + (v109 - v123 - v119) * v97
				v112 = v97
				v113 = v112
				local v126 = v112
				v112 = v113
				v126 = v113
			elseif v106 == 6 then
				local v127 = (v103 < 1.24 and 34 or 47) + v_u_2(p90)
				local v128 = (v99 + v102 * 89 - v127 * v97) / (414 - v127)
				v112 = math.max(0.15, v128)
				v110 = p84.x + v98 * (v127 * v97 + (v108 - 145 - v127) * v112)
				v111 = p84.y + (v109 - 281) * v97
				v113 = v97
			else
				v110 = p86.tx + v98 * (v108 - 470) * v102
				v111 = p86.ty + (v109 - 281) * v102
				v112 = v102
				v113 = v112
				local v129 = v112
				v112 = v113
				v129 = v113
			end
			local v130 = v_u_1.Pages[v105[2]]
			if v107.Image ~= v130 then
				v107.Image = v130
			end
			local v131 = v_u_2(v105[9] * v112)
			local v132 = math.max(1, v131)
			local v133 = v_u_2(v105[10] * v113)
			local v134 = math.max(1, v133)
			if p85.edges[v106] then
				v_u_60(p85.edges[v106], v107, v105, p88, v110, v111, v132, v134)
			else
				v107.ImageRectOffset = Vector2.new(p88 and v105[3] + v105[5] or v105[3], v105[4])
				v107.ImageRectSize = Vector2.new(v98 * v105[5], v105[6])
				v107.Position = UDim2.fromOffset(v_u_2(v110), (v_u_2(v111)))
				v107.Size = UDim2.fromOffset(v132, v134)
			end
			v107.Visible = true
			local v135 = bit32.lshift(1, v106)
			v104 = bit32.bor(v104, v135)
		end
		for v136, v137 in ipairs(p85.ulayers) do
			local v138 = bit32.lshift(1, v136)
			if bit32.btest(v104, v138) then
				continue
			end
			v137.Visible = false
		end
	else
		v_u_5.Hide(p85)
	end
end
return table.freeze(v_u_5)
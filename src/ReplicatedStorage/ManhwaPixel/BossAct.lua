-- Path : ReplicatedStorage.ManhwaPixel.BossAct
local v1 = {}
local v_u_2 = math.sin
local v_u_3 = math.clamp
local v_u_4 = math.abs
local v_u_5 = {
	[3] = {
		"paw",
		127,
		47,
		35,
		8,
		"frost",
		26,
		0.24,
		0.43,
		0.08,
		0.7
	},
	[4] = {
		"slam",
		171,
		89,
		48,
		11,
		"fire",
		16,
		0.81,
		0.14,
		0.08,
		0.83
	},
	[5] = {
		"bite",
		130,
		67,
		60,
		9,
		"water",
		26,
		0.16,
		0.26,
		0.09,
		0.42
	},
	[6] = {
		"draw",
		192,
		23,
		61,
		8,
		"steel",
		3,
		0.76,
		0.18,
		0.04,
		0.4
	},
	[7] = {
		"chant",
		0,
		16,
		28,
		5,
		"fire",
		27,
		0.4,
		0.35,
		0.3,
		0.41
	},
	[8] = {
		"root",
		0,
		57,
		29,
		7,
		"nature",
		21,
		0.25,
		0.51,
		0.18,
		0.83
	},
	[9] = {
		"ram",
		139,
		21,
		42,
		7,
		"brass",
		16,
		0.27,
		0.27,
		0.14,
		0.7
	},
	[10] = {
		"prism",
		0,
		66,
		38,
		5,
		"amethyst",
		11,
		0.33,
		0.45,
		0.17,
		0.42
	},
	[11] = {
		"regent",
		143,
		81,
		39,
		11,
		"light",
		3,
		0.25,
		0.2,
		0.13,
		0.75
	},
	[12] = {
		"dive",
		122,
		130,
		42,
		13,
		"night",
		9,
		0.39,
		0.53,
		0.14,
		0.69
	},
	[13] = {
		"bell",
		0,
		44,
		27,
		9,
		"lantern",
		30,
		0.23,
		0.21,
		0.16,
		0.74
	},
	[14] = {
		"sickle",
		157,
		42,
		45,
		12,
		"fire",
		14,
		0.84,
		0.19,
		0.1,
		0.5
	},
	[15] = {
		"hydra",
		0,
		25,
		36,
		7,
		"dark",
		19,
		0.21,
		0.28,
		0.13,
		0.42
	},
	[44] = {
		"spore",
		0,
		47,
		32,
		6,
		"poison",
		12,
		0.23,
		0.27,
		0.14,
		0.45
	},
	[45] = {
		"pincer",
		152,
		33,
		59,
		9,
		"brass",
		10,
		0.25,
		0.68,
		0.12,
		0.54
	},
	[46] = {
		"frost",
		143,
		52,
		55,
		8,
		"frost",
		3,
		0.37,
		0.1,
		0.11,
		0.76
	},
	[47] = {
		"moon",
		0,
		77,
		31,
		5,
		"rose",
		32,
		0.25,
		0.25,
		0.11,
		0.53
	}
}
v1.moves = v_u_5
function v1.get(p6, p7, p8) -- name: get
	-- upvalues: (copy) v_u_5
	if p6 and (p6.side == 2 and (p6.boss and (not p6.summoned and (p6.art == "Enemies" and (p7 == "story" or p7 == "dungeon" and (p8 or 1) <= 2))))) then
		return v_u_5[p6.row]
	end
end
function v1.point(p9, p10) -- name: point
	-- upvalues: (copy) v_u_2
	local v11 = p9.sprite
	if not (v11 and v11.meta) then
		return p9.x - 62, p9.y - (p9.bodyHeight or 160) * 0.52
	end
	local v12 = v11.meta
	local v13 = (v11.index - 1) % 4
	local v14 = v13 == 2 and 10 or 8
	local v15 = (p10[v14] * v12.w - v12.px) * v11.factor
	local v16 = (p10[v14 + 1] * v12.h - v12.py) * v11.factor
	if v13 == 0 or v13 == 3 then
		v15 = -(p9.bodyHeight or 150) * 0.36
		v16 = -(p9.bodyHeight or 150) * 0.48
	end
	if v11.flip then
		v15 = -v15
	end
	local v17 = p9.guardAngle or 0
	local v18 = math.rad(v17)
	local v19 = (v12.w * 0.5 - v12.px) * v11.factor * (v11.flip and -1 or 1)
	local v20 = (v12.h * 0.5 - v12.py) * v11.factor
	local v21 = math.cos(v18)
	local v22 = v_u_2(v18)
	return p9.x + v19 + (v15 - v19) * v21 - (v16 - v20) * v22, p9.y + v20 + (v15 - v19) * v22 + (v16 - v20) * v21
end
function v1.pose(p23, p24, p25, p26, p27, p28, p29, p30) -- name: pose
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v31 = p23.clock
	local v32 = p26[1]
	local v33 = p26[2]
	local v34 = v33 == 0
	local v35 = (v32 == "prism" or (v32 == "moon" or (v32 == "bell" or v32 == "dive"))) and true or v32 == "spore"
	local v36 = p25.pose == "special"
	local v37 = v36 and 0.54 or 0.305
	local v38 = v31 * 3.55 + p25.row * 0.88
	local v39 = v_u_2(v38)
	p24.guardMove = p26
	p24.guardPhase = v39 > 0.24 and 3 or 0
	p24.guardAngle = 0
	p24.guardGhost = false
	if p25.hp <= 0 then
		p24.guardPhase = 3
		return p27, p28, 0
	end
	if not v36 and p25.pose ~= "attack" or p30 + v37 < p29 then
		local v40 = v35 and v39 * 7 + -9 or 0
		return p27 + (v35 and v_u_2(v38 * 0.5) * 4 or 0), p28 + v40, v40
	end
	local v41 = p27 - 335
	if p24.gStart ~= p25.poseAt or p24.gBig ~= v36 then
		local v42 = p23.views[p25.target]
		local v43 = v42 and v42.shownPose or p23.unitMap[p25.target]
		local v44
		if v43 then
			v41, v44 = p23.c:Position(v43)
		else
			v44 = p28
		end
		local v45 = (p27 - v41) * 0.65
		local v46 = math.max(78, v45)
		local v47 = math.min(v33, v46)
		p24.gStart = p25.poseAt
		p24.gBig = v36
		local v48 = p27 - 23
		local v49 = v41 + v47
		p24.gX = math.min(v48, v49)
		p24.gY = v_u_3(v44, p28 - 47, p28 + 39)
	end
	local v50 = v_u_3(p29 / p30, 0, 1)
	local v51 = v_u_3((p29 - p30) / v37, 0, 1)
	local v52 = v36 and 1 or 0.58
	local v53 = v36 and 1 or 0.76
	local v54 = (v32 == "slam" or v32 == "regent") and true or v32 == "dive"
	local v55 = v34 and 0.57 or (v54 and 0.39 or ((v32 == "draw" or v32 == "frost") and 0.61 or 0.51))
	local v56 = v_u_3(v50 / v55, 0, 1)
	local v57 = v56 * v56 * (3 - v56 * 2)
	local v58 = v_u_3((v50 - v55) / (1 - v55), 0, 1)
	local v59 = v58 * v58 * (3 - v58 * 2)
	local v60 = v54 and 0.36 or 0.27
	local v61 = v_u_3((v51 - v60) / (1 - v60), 0, 1)
	local v62 = v61 * v61 * (3 - v61 * 2)
	local v63 = v_u_2(3.141592653589793 * v_u_3(v51 / v60, 0, 1)) * (v51 < v60 and 1 or 0)
	local v64 = v59 * (1 - v62)
	local v65 = v57 * (1 - v59)
	local v66 = v_u_2(3.141592653589793 * v62)
	local v67 = p26[3] * v52
	local v68 = 0
	local v69, v70
	if v34 then
		local v71 = v32 == "chant" and 0.25 or (v32 == "hydra" and 0.45 or 0.71)
		v69 = p26[4] * v52 * v65 - (v32 == "hydra" and 77 or (v32 == "root" and 67 or 36)) * v64 + 10 * v63
		v70 = -v67 * (v65 + v71 * v64 + v66 * 0.23)
		if v32 == "root" then
			local v72 = -v67
			local v73 = v_u_3((v50 - 0.05) / 0.95, 0, 1)
			local v74 = v_u_2(3.141592653589793 * (v73 * v73 * (3 - v73 * 2)))
			v70 = v72 * math.max(0, v74)
		end
		if v32 == "bell" then
			v69 = v69 - v_u_2(3.141592653589793 * v50) * 24
		end
	else
		local v75
		if v32 == "draw" or (v32 == "frost" or v32 == "bite") then
			v75 = 1 - (1 - v59) ^ 2
		else
			v75 = v59
		end
		local v76 = v75 * (1 - v62)
		v69 = (p24.gX - p27) * v76 + p26[4] * v65 * v52 - (v54 and 5 or 14) * v63
		v68 = (p24.gY - p28) * v76
		local v77
		if v54 then
			local v78 = -v67
			local v79 = v_u_3((v50 - 0.09) / 0.91, 0, 1)
			v77 = v78 * v_u_2(3.141592653589793 * (v79 * v79 * (3 - v79 * 2)))
			if v32 == "dive" then
				v77 = v77 - 29 * v65
			end
		elseif v32 == "bite" or v32 == "paw" then
			v77 = -v67 * v_u_2(3.141592653589793 * v59)
		elseif v32 == "sickle" then
			v77 = -v67 * v_u_2(3.141592653589793 * v50)
		else
			v77 = -v67 * v_u_2(3.141592653589793 * v59) * 0.65
		end
		v70 = v77 - v66 * (v32 == "ram" and 11 or (v32 == "dive" and 69 or 35)) * v52
	end
	local v80 = p26[5] * v53 * (v65 - v64 * 0.67 + v66 * 0.53 - 0.2 * v63)
	p24.guardAngle = math.round(v80)
	local v81 = v54 and 0.83 or (v32 == "draw" and 0.87 or (v34 and 0.78 or 0.82))
	p24.guardPhase = v50 < 0.12 and 0 or (v50 < v81 and 1 or (v51 < v60 + 0.07 and 2 or (v51 < 0.92 and 3 or 0)))
	local v82 = not v34
	if v82 then
		if v55 < v50 and v50 < 1 then
			v82 = true
		elseif v62 > 0.01 then
			v82 = v62 < 0.89
		else
			v82 = false
		end
	end
	p24.guardGhost = v82
	return p27 + v69, p28 + v68 + v70, v70
end
function v1.trail(p83, p84, p85) -- name: trail
	-- upvalues: (copy) v_u_4
	local v86 = p83.clock
	local v87 = p84.trailFrames
	local v88 = p85 and not p83.reducedLayers
	if v88 then
		v88 = p84.guardGhost
	end
	if v88 or v87 then
		if not v87 then
			v87 = {}
			p84.trailFrames = v87
			for v89 = 1, 2 do
				local v90 = Instance.new("ImageLabel")
				v90.Name = "AttackEcho"
				v90.Visible = false
				v90.BackgroundTransparency = 1
				v90.ResampleMode = Enum.ResamplerMode.Pixelated
				v90.ZIndex = 1
				v90.Parent = p84.frame
				v87[v89] = {
					["im"] = nil,
					["at"] = -1,
					["im"] = v90
				}
			end
		end
		if p85 and (not p83.reducedLayers and p84.data.hp > 0) then
			if v88 and (not v87.stamp or v86 - v87.stamp >= 0.034) then
				local v91 = v87.index == 1 and 2 or 1
				v87.index = v91
				v87.stamp = v86
				local v92 = v87[v91]
				local v93 = v92.im
				local v94 = p84.image
				v92.at = v86
				v92.x = p84.x
				v92.y = p84.y
				v93.Image = v94.Image
				v93.ImageRectOffset = v94.ImageRectOffset
				v93.ImageRectSize = v94.ImageRectSize
				v93.Size = v94.Size
				v93.AnchorPoint = v94.AnchorPoint
				v93.Rotation = p84.guardAngle
				v93.ImageColor3 = p84.guardTint or Color3.fromRGB(168, 191, 255)
			end
			for _, v95 in ipairs(v87) do
				local v96 = v86 - v95.at
				local v97 = v95.im
				if v96 >= 0 and (v96 < 0.124 and v_u_4(p84.x - v95.x) > 16) then
					v97.Position = UDim2.fromOffset(85 + v95.x - p84.x, 180 + v95.y - p84.y)
					v97.ImageTransparency = 0.64 + v96 * 2.88
					v97.Visible = true
				else
					v97.Visible = false
				end
			end
		else
			for _, v98 in ipairs(v87) do
				v98.im.Visible = false
				v98.at = -1
			end
		end
	else
		return
	end
end
return v1
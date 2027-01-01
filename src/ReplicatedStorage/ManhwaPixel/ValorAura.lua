-- Path : ReplicatedStorage.ManhwaPixel.ValorAura
local v1 = {}
local v_u_2 = require(script.Parent.HunterDuoArt)
local v_u_3 = {
	["johan"] = {
		["veil"] = 0,
		["duo437"] = true,
		["tower"] = true,
		["start"] = 0,
		["rate"] = 1.3333333333333333
	},
	["minbyung"] = {
		["veil"] = 1,
		["duo437"] = true,
		["tower"] = true,
		["start"] = 0,
		["rate"] = 1.3333333333333333
	},
	["enryu"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = nil,
		["rate"] = v_u_2.awakeVeil.enryu.cyclesPerSecond
	},
	["gun"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["ran"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["hwaryun"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["evan"] = {
		["veil"] = 0,
		["tower"] = true,
		["start"] = 0,
		["rate"] = 1.3333333333333333
	},
	["endorsi"] = {
		["veil"] = 1,
		["tower"] = true,
		["start"] = 0,
		["rate"] = 1.3333333333333333
	},
	["chloe"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["desir"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["jooheon"] = {
		["veil"] = 0,
		["relic"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["irene"] = {
		["veil"] = 1,
		["relic"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["gongja"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["hansoo"] = {
		["updated"] = true,
		["start"] = 0,
		["rate"] = 1
	},
	["chung"] = {
		["veil"] = 0,
		["plum"] = true,
		["start"] = 0,
		["rate"] = 1.1666666666666667
	},
	["cheon"] = {
		["veil"] = 0,
		["blade"] = true,
		["start"] = 0,
		["rate"] = 1.75
	},
	["artisan"] = {
		["forge"] = true,
		["veil"] = 0,
		["rate"] = 1.75,
		["start"] = 0
	},
	["lloyd"] = {
		["forge"] = true,
		["veil"] = 1,
		["rate"] = 1.5,
		["start"] = 0
	},
	["bloodwing"] = {
		["veil"] = 0,
		["rate"] = 2.5,
		["start"] = 0
	},
	["dongsoo"] = {
		["veil"] = 1,
		["rate"] = 2.5,
		["start"] = 0
	},
	["blade"] = {
		["start"] = 0,
		["rate"] = 1.1666666666666667,
		["row"] = 0
	},
	["beast"] = {
		["start"] = 0,
		["rate"] = 1.1666666666666667,
		["row"] = 2
	},
	["gunhee"] = {
		["images"] = nil,
		["opacity"] = nil,
		["rate"] = 0.625,
		["start"] = 0,
		["factor"] = 0.711942,
		["feet"] = nil,
		["images"] = { "rbxassetid://113509149539614", "rbxassetid://113644947666095", "rbxassetid://80334254565828" },
		["opacity"] = { 0.61, 0.67, 0.7 },
		["feet"] = {
			{ 133.52, 495 },
			{ 382.6, 495 },
			{ 628.71, 496 },
			{ 886.64, 495 }
		}
	},
	["jongin"] = {
		["images"] = nil,
		["opacity"] = nil,
		["rate"] = 0.8125,
		["start"] = 0.278,
		["factor"] = 0.711942,
		["feet"] = nil,
		["images"] = { "rbxassetid://85138681340666", "rbxassetid://83937326865148", "rbxassetid://71701794248445" },
		["opacity"] = { 0.56, 0.63, 0.68 },
		["feet"] = {
			{ 120.72, 494 },
			{ 372.1, 494 },
			{ 628.784, 495 },
			{ 900.35, 494 }
		}
	},
	["thomas"] = {
		["images"] = nil,
		["opacity"] = nil,
		["rate"] = 0.5625,
		["start"] = 0.714,
		["factor"] = 0.7592760000000001,
		["feet"] = nil,
		["images"] = { "rbxassetid://130779510070845", "rbxassetid://82335380052286", "rbxassetid://137410154485590" },
		["opacity"] = { 0.68, 0.75, 0.78 },
		["feet"] = {
			{ 130.89, 497 },
			{ 372.81, 497 },
			{ 626.672, 498 },
			{ 880.78, 498 }
		}
	}
}
local v_u_4 = {
	{ 0, 0 },
	{ -4, 4 },
	{ 10, 13 },
	{ 5, 26 },
	{ 0, 4 },
	{ -8, 7 },
	{ -2, 14 },
	{ 13, 48 }
}
function v1.Has(p5) -- name: Has
	-- upvalues: (copy) v_u_3
	return v_u_3[p5] ~= nil
end
local function v_u_24(p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) -- name: paint
	if p6.Image ~= p7 then
		p6.Image = p7
	end
	p6.ImageRectOffset = Vector2.new(p8 + (p10 < 0 and 256 or 0), p9)
	p6.ImageRectSize = Vector2.new(256 * p10, 192)
	local v17 = 256 * p13
	local v18 = math.round(v17)
	local v19 = 192 * p13
	local v20 = math.round(v19)
	p6.Size = UDim2.fromOffset(v18, v20)
	local v21 = UDim2.fromOffset
	local v22 = math.round(p11)
	local v23 = p12 + 18 * p13
	p6.Position = v21(v22, math.round(v23) - v20 * (1 - p6.AnchorPoint.Y))
	p6.Rotation = 0
	p6.ImageTransparency = 1 - p14
	p6.ZIndex = p15
	p6.Visible = p16
end
function v1.Draw(p25, p26, p27, p28, p29, p30) -- name: Draw
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_24
	local v31 = v_u_3[p30]
	local v32 = p25:Petals(p27)
	v32.rear.Visible = false
	local v33 = p28.ascentPose
	local v34 = p27.side == 2 and -1 or 1
	local v35 = p28.frame.ZIndex
	local v36 = p28.frame.Visible
	local v37 = p29 - (p28.valorLast or p29)
	if p30 ~= p28.valorKey or (v37 < 0 or v37 > 0.2) then
		local v38 = v31.start
		p28.valorKey = p30
		p28.valorEnergy = 0
		p28.valorPhase = v38
		v37 = 0
	end
	p28.valorLast = p29
	local v39
	if v33 then
		v39 = v33.valorLit
	else
		v39 = v33
	end
	local v40
	if type(v39) == "number" then
		v40 = v39 > 0.24
	else
		v40 = false
	end
	if type(v39) ~= "number" then
		v40 = p27.pose == "attack" and true or p27.pose == "special"
	end
	local v41 = p28.valorEnergy
	local v42 = (v40 and 1 or 0) - p28.valorEnergy
	local v43 = -8 * v37
	local v44 = v41 + v42 * (1 - math.exp(v43))
	p28.valorEnergy = v44
	p28.valorPhase = (p28.valorPhase + v37 * v31.rate * (1 + 0.75 * v44)) % 1
	if v31.updated then
		local v45 = v_u_2.awakeVeil[p30]
		local v46 = v_u_2.AwakeTile(v45, p28.valorPhase)
		local v47 = p28.bodyHeight or 132
		local v48 = v47 * v45.span
		local v49 = math.round(v48)
		v32.far.Visible = false
		v32.near.Visible = false
		p26.Image = v45.image
		local v50 = v45.visibleHeight or 256
		p26.ImageRectSize = Vector2.new(v34 * 256, v50)
		p26.ImageRectOffset = Vector2.new((v46 + (v34 < 0 and 1 or 0)) * 256, v45.row * 256)
		p26.ResampleMode = Enum.ResamplerMode.Pixelated
		local v51 = v49 * v50 / 256
		p26.Size = UDim2.fromOffset(v49, v51)
		local v52 = UDim2.fromOffset
		local v53 = p28.x - v34 * v47 * v45.offset
		local v54 = math.round(v53)
		local v55 = p28.y - v49 * (v45.battlePivot or 0.944) + v51 * p26.AnchorPoint.Y
		p26.Position = v52(v54, (math.round(v55)))
		p26.ImageTransparency = 1 - v45.opacity * (1 - 0.16 * v44)
		p26.Rotation = 0
		p26.ZIndex = v35 - 1
		p26.Visible = v36
		return
	elseif v31.veil then
		local v56 = 4 * p28.valorPhase
		local v57 = math.floor(v56)
		local v58 = p28.bodyHeight or 132
		local v59 = v58 * 1.15 * 256 / 246
		local v60 = math.round(v59)
		v32.far.Visible = false
		v32.near.Visible = false
		p26.Image = v31.duo437 and v_u_2.duo437 or v31.spire and v_u_2.spireVeil or (v31.tower and v_u_2.towerVeil or v31.support and v_u_2.supportVeil or (v31.relic and v_u_2.relicVeil or v31.second and v_u_2.secondVeil) or (v31.plum and v_u_2.plumVeil or v31.blade and v_u_2.bladeVeil or (v31.forge and v_u_2.forgeVeils or v_u_2.veils)))
		p26.ImageRectOffset = Vector2.new(v57 * 256 + (v34 < 0 and 256 or 0), v31.veil * 256)
		p26.ImageRectSize = Vector2.new(v34 * 256, 256)
		p26.ResampleMode = Enum.ResamplerMode.Pixelated
		p26.Size = UDim2.fromOffset(v60, v60)
		local v61 = UDim2.fromOffset
		local v62 = p28.x - v34 * v58 * (p30 == "dongsoo" and 0.09 or 0.071)
		local v63 = math.round(v62)
		local v64 = p28.y + 4 - v60 * (0.98046875 - p26.AnchorPoint.Y)
		p26.Position = v61(v63, (math.round(v64)))
		local v65 = p29 * 6
		p26.ImageTransparency = 0.035 - math.sin(v65) * 0.035 + v44 * 0.4
		if v31.tower then
			local v66 = 6 * p28.valorPhase
			local v67 = math.floor(v66)
			local v68 = 6 - v67
			local v69 = math.min(v67, v68)
			p26.ImageRectOffset = Vector2.new(v69 * 256 + (v34 < 0 and 256 or 0), v31.veil * 256)
			local v70 = v58 * 169 / 139 * 256 / 252
			local v71 = math.round(v70)
			p26.Size = UDim2.fromOffset(v71, v71)
			local v72 = UDim2.fromOffset
			local v73 = p28.x
			local v74 = math.round(v73)
			local v75 = p28.y - v71 * (0.91 - p26.AnchorPoint.Y)
			p26.Position = v72(v74, (math.round(v75)))
			p26.ImageTransparency = 0.12 + 0.3 * v44
		elseif v31.relic then
			local v76 = v_u_2.relicAura[p30]
			local v77 = v58 * v76.span
			local v78 = math.round(v77)
			p26.Size = UDim2.fromOffset(v78, v78)
			local v79 = UDim2.fromOffset
			local v80 = p28.x - v34 * v58 * v76.offset
			local v81 = math.round(v80)
			local v82 = p28.y - v78 * (0.911 - p26.AnchorPoint.Y)
			p26.Position = v79(v81, (math.round(v82)))
			p26.ImageTransparency = 1 - v76.opacity * (1 - 0.16 * v44)
		elseif v31.support or v31.second then
			local v83 = 6 * p28.valorPhase
			local v84 = math.floor(v83)
			local v85 = 6 - v84
			local v86 = math.min(v84, v85)
			p26.ImageRectOffset = Vector2.new(v86 * 256 + (v34 < 0 and 256 or 0), v31.veil * 256)
			local v87 = v58 * 195 / 139 * 256 / 252
			local v88 = math.round(v87)
			p26.Size = UDim2.fromOffset(v88, v88)
			local v89 = UDim2.fromOffset
			local v90 = p28.x
			local v91 = math.round(v90)
			local v92 = p28.y - v88 * ((v31.support and 0.91 or 0.875) - p26.AnchorPoint.Y)
			p26.Position = v89(v91, (math.round(v92)))
			p26.ImageTransparency = (p30 == "chloe" and 0.16 or (p30 == "desir" and 0.21 or (p30 == "hansoo" and 0.11 or 0.18))) + 0.22 * v44
		elseif v31.plum then
			local v93 = 6 * p28.valorPhase
			local v94 = math.floor(v93)
			local v95 = 6 - v94
			local v96 = math.min(v94, v95)
			p26.ImageRectOffset = Vector2.new(v96 * 256 + (v34 < 0 and 256 or 0), 0)
			local v97 = v58 * 192 / 139 * 256 / 252
			local v98 = math.round(v97)
			p26.Size = UDim2.fromOffset(v98, v98)
			local v99 = UDim2.fromOffset
			local v100 = p28.x + v34 * v98 * 0.01
			local v101 = math.round(v100)
			local v102 = p28.y + v58 * 13 / 139 - v98 * (0.95 - p26.AnchorPoint.Y)
			p26.Position = v99(v101, (math.round(v102)))
			p26.ImageTransparency = 0.18 + 0.24 * v44
		elseif v31.blade then
			local v103 = v58 * 179 / 139 * 256 / 252
			local v104 = math.round(v103)
			p26.Size = UDim2.fromOffset(v104, v104)
			local v105 = UDim2.fromOffset
			local v106 = p28.x + v34 * v104 * 0.02
			local v107 = math.round(v106)
			local v108 = p28.y + v58 * 8 / 139 - v104 * (0.943 - p26.AnchorPoint.Y)
			p26.Position = v105(v107, (math.round(v108)))
			p26.ImageTransparency = 0.17 + 0.27 * v44
		elseif v31.forge then
			local v109 = p30 == "artisan"
			local v110 = v58 * (v109 and 158 or 167) / 132 * 256 / 252
			local v111 = math.round(v110)
			p26.Size = UDim2.fromOffset(v111, v111)
			local v112 = UDim2.fromOffset
			local v113 = p28.x + v34 * v111 * (v109 and 0.008 or -0.012)
			local v114 = math.round(v113)
			local v115 = p28.y + v58 * 7 / 132 - v111 * ((v109 and 0.912 or 0.849) - p26.AnchorPoint.Y)
			p26.Position = v112(v114, (math.round(v115)))
			p26.ImageTransparency = 1 - (v109 and 0.86 or 0.84) * (1 - 0.3 * v44)
		end
		p26.Rotation = 0
		p26.ZIndex = v35 - 1
		p26.Visible = v36
		return
	elseif v31.row then
		local v116 = 8 * p28.valorPhase
		local v117 = math.floor(v116)
		local v118 = p30 == "blade" and 143 or 158
		local v119 = v118 * 256 / (p30 == "blade" and 163 or 184)
		local v120 = math.round(v119)
		local v121
		if v33 then
			local v122 = (p28.bodyHeight or v118) / v118
			v121 = math.clamp(v122, 0.56, 1.28) or 1
		else
			v121 = 1
		end
		local v123 = v120 * v121
		local v124 = math.round(v123)
		v32.far.Visible = false
		v32.near.Visible = false
		p26.Image = v_u_2.aura
		local v125 = Vector2.new
		local v126 = v117 % 4 * 256 + (v34 < 0 and 256 or 0)
		local v127 = v31.row
		local v128 = v117 / 4
		p26.ImageRectOffset = v125(v126, (v127 + math.floor(v128)) * 256)
		p26.ImageRectSize = Vector2.new(256 * v34, 256)
		p26.ResampleMode = Enum.ResamplerMode.Pixelated
		p26.Size = UDim2.fromOffset(v124, v124)
		local v129 = UDim2.fromOffset
		local v130 = p28.x
		local v131 = math.round(v130)
		local v132 = p28.y - v124 * (0.90234375 - p26.AnchorPoint.Y)
		p26.Position = v129(v131, (math.round(v132)))
		p26.ImageTransparency = 0.21 + 0.25 * v44
		p26.Rotation = 0
		p26.ZIndex = v35 - 1
		p26.Visible = v36
	else
		local v133 = 16 * p28.valorPhase
		local v134 = math.floor(v133)
		local v135 = v134 % 4 * 256
		local v136 = v134 / 4
		local v137 = math.floor(v136) * 192
		local v138 = p28.sprite
		local v139
		if v138 then
			v139 = v138.factor
		else
			v139 = v138
		end
		if v138 then
			v138 = v138.meta
		end
		local v140 = p30 == "thomas"
		local v141
		if v140 then
			if v33 then
				v141 = v33.hammer
			else
				v141 = v33
			end
		else
			v141 = v140
		end
		local v142 = (p28.contactPose or 0) % 4 + 1
		local v143 = (p28.bodyHeight or 132) / (v140 and 161 or 142)
		local v144 = p28.x
		local v145 = p28.y
		if type(v141) == "number" and (v141 >= 1 and v141 <= 4) then
			v142 = 4 + v141
			local v146 = v33.valorScale
			if v146 then
				v143 = v146
			elseif v139 then
				v143 = v139 * 0.728 / 0.424 or v143
			end
		elseif v139 then
			v143 = v139 / v31.factor
			if v138 and (v138.x and (v138.y and (v138.px and v138.py))) then
				local v147 = v31.feet[v142]
				local v148 = v147[1] - v138.x - v138.px
				local v149 = v147[2] - v138.y - v138.py
				if math.abs(v148) < 24 and math.abs(v149) < 12 then
					v144 = v144 + v34 * v148 * v139
					v145 = v145 + v149 * v139
				end
			end
		end
		local v150
		if v33 then
			v150 = v33.valorLink
		else
			v150 = v33
		end
		local v151 = v143 * (v140 and 1.02 or (v150 and v33.valorUpper and 0.92 or 1))
		local v152 = v151 * (1 + 0.045 * v44)
		local v153, v154
		if v140 then
			local v155 = v_u_4[v142][1] * v143
			v153 = v34 * math.round(v155)
			local v156 = v_u_4[v142][2] * v143
			v154 = math.round(v156)
		else
			v153 = 0
			v154 = 0
		end
		local v157 = v31.images
		local v158 = v31.opacity
		v_u_24(v32.far, v157[1], v135, v137, v34, v144, v145, v152, v158[1] * (v150 and 0.88 or 1), v35 - 2, v36)
		v_u_24(p26, v157[2], v135, v137, v34, v144 + v153, v145 + v154, v152, v158[2], v35 - 1, v36)
		v_u_24(v32.near, v157[3], v135, v137, v34, v144, v145, v151 * (1 + 0.015 * v44), v158[3], v35 + 1, v36)
	end
end
return v1
-- Path : ReplicatedStorage.ManhwaPixel.ResonanceFX
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.TowerDuet)
local v_u_3 = require(script.Parent.EclipseDuet)
local v_u_4 = require(script.Parent.SlayerTeamFX)
local v_u_5 = require(script.Parent.AscentFX)
local v_u_6 = require(script.Parent.RoseFX)
local v_u_7 = require(script.Parent.ValorFX)
local v_u_8 = {}
v_u_8.__index = v_u_8
local v9 = v_u_1.LegendArts.moves
local v_u_10 = {
	["reader"] = {
		"138eb9",
		"fcdc89",
		"swing",
		1.2,
		"steel",
		0.71
	},
	["shadow"] = {
		"6b36eb",
		"efbaff",
		"swing",
		1.32,
		"blood",
		0.78
	},
	["regressor"] = {
		"1673ef",
		"9efff4",
		"swing",
		0.88,
		"shield",
		1.15
	},
	["sage"] = {
		"ff9214",
		"fff79a",
		"staff",
		1.25,
		"explosion",
		1.15
	},
	["cheon"] = {
		"8a173a",
		"ff5272",
		"swing",
		1.12,
		"fire",
		0.78
	},
	["thomas"] = {
		"bf6e1b",
		"ffeb93",
		"kick",
		0.72,
		"explosion",
		0.78
	},
	["urek"] = {
		"fa3a09",
		"ffda38",
		"kick",
		1.12,
		"explosion",
		1.32
	},
	["gun"] = {
		"595695",
		"ecedff",
		"kick",
		0.91,
		"blood",
		0.86
	},
	["goo"] = {
		"2465e0",
		"d5fffe",
		"swing",
		1.45,
		"star",
		0.81
	},
	["jooheon"] = {
		"662989",
		"ffbc57",
		"staff",
		0.81,
		"shield",
		0.79
	},
	["enryu"] = {
		"b70d38",
		"ff5965",
		"fire",
		1.52,
		"staff",
		0.72
	},
	["irene"] = {
		"cc8e1b",
		"fff8c6",
		"star",
		1.1,
		"heal",
		1.27
	}
}
for v11, v12 in pairs(v9) do
	v_u_10[v11] = {
		v12[4],
		v12[5],
		v12[6],
		v12[8],
		v12[7],
		v12[8] * 0.94
	}
end
for _, v13 in pairs(v_u_10) do
	v13[1] = Color3.fromHex(v13[1])
	v13[2] = Color3.fromHex(v13[2])
end
local v_u_14 = Color3.new(1, 1, 1)
local v_u_15 = { Color3.fromHex("286de8"), Color3.fromHex("a6ffff") }
local v_u_16 = math.cos
local v_u_17 = math.sin
local v_u_18 = {
	"rbxassetid://122010906828353",
	"rbxassetid://77660040621632",
	"rbxassetid://128385401316399",
	"rbxassetid://97542257056697",
	"rbxassetid://77154062000638",
	"rbxassetid://140006267397867",
	"rbxassetid://125371592516485",
	"rbxassetid://85821610820715"
}
local v_u_19 = {}
v_u_19.__index = v_u_19
local v_u_20 = Color3.fromRGB(243, 5, 39)
local v_u_21 = Color3.fromRGB(16, 0, 20)
function v_u_19.anchor(p22, p23) -- name: anchor
	local v24 = p22.v
	local v25 = v24.unitMap[p23]
	if not v25 then
		return v24:Point(p23)
	end
	local v26, v27 = v24.c:Position(v25)
	return v26, v27 - 65
end
function v_u_19.new(p28) -- name: new
	-- upvalues: (copy) v_u_19
	local v29 = v_u_19
	return setmetatable({
		["v"] = p28,
		["live"] = {},
		["pool"] = {},
		["seen"] = {}
	}, v29)
end
function v_u_19.add(p30, p31, p32, p33, p34, p35, p36, p37, p38, p39, p40, p41, p42, p43, p44, p45, p46, p47) -- name: add
	-- upvalues: (copy) v_u_18, (copy) v_u_14
	if (p30.v.reducedLayers == true and 68 or 126) > #p30.live then
		local v48 = table.remove(p30.pool)
		if not v48 then
			local v49 = Instance.new("ImageLabel")
			v49.Name = "ScarletParticle"
			v49.BackgroundTransparency = 1
			v49.Visible = false
			v49.AnchorPoint = Vector2.new(0.5, 0.5)
			v49.Image = p30.sheet or "rbxassetid://122010906828353"
			v49.Name = p30.sheet and "PlumWind" or "ScarletParticle"
			v49.ImageRectSize = Vector2.new(126, 126)
			v49.ResampleMode = Enum.ResamplerMode.Pixelated
			v49.Parent = p30.v.effects
			v48 = {
				["im"] = v49
			}
		end
		v48.glint = p31 == -1
		if v48.glint then
			v48.im.Image = v_u_18[6]
			p47 = p47 or Color3.fromRGB(255, 234, 156)
			p46 = 0
			p31 = 7
		elseif p30.sheet then
			if p31 >= 15 then
				v48.im.Image = v_u_18[8]
				p31 = p31 - 15
			else
				v48.im.Image = p30.sheet
			end
		else
			v48.im.Image = "rbxassetid://122010906828353"
		end
		v48.row = p31
		v48.at = p32
		v48.d = p33
		v48.x = p34
		v48.y = p35
		v48.w = p36
		v48.h = p37
		v48.r = p38 or 0
		v48.dx = p39 or 0
		v48.dy = p40 or 0
		v48.s = p41 or 1
		v48.spin = p42 or 0
		v48.alpha = p43 or 1
		v48.curve = p45
		v48.arc = p46 or 0
		v48.frame = -1
		if p30.behind then
			v48.im.Parent = p44 == 0 and p30.v.ground or p30.v.effects
		end
		v48.im.ZIndex = p44 or 3
		v48.im.ImageColor3 = p47 or v_u_14
		p30.live[#p30.live + 1] = v48
	end
end
function v_u_19.update(p50, p51, p52) -- name: update
	local v53 = p50.live
	for v54 = #v53, 1, -1 do
		local v55 = v53[v54]
		local v56 = (p51 - v55.at) / v55.d
		local v57 = v55.im
		if p52 and v56 < 1 then
			if v56 < 0 then
				continue
			end
			local v58 = v55.curve
			local v59 = v58 == "flight" and v56 ^ 1.85 or (v58 == "drift" and v56 and v56 or 1 - (1 - v56) ^ 3)
			local v60 = 1 + (v55.s - 1) * v59
			local v61 = v55.row >= 7 and v55.row - 7
			if not v61 then
				local v62 = 8
				local v63, v64
				if v58 == "twig" then
					local v65 = v56 * 2.75
					v63 = math.min(0.999, v65)
					if v63 then
						v64 = v62 * v63
						v61 = math.floor(v64)
					else
						if v58 == "gate" then
							v63 = v56 * 3 % 1 or v56
						else
							v63 = v56
						end
						v64 = v62 * v63
						v61 = math.floor(v64)
					end
				else
					if v58 == "gate" then
						v63 = v56 * 3 % 1 or v56
					else
						v63 = v56
					end
					v64 = v62 * v63
					v61 = math.floor(v64)
				end
			end
			if v61 ~= v55.frame then
				v55.frame = v61
				local v66 = v55.glint and Vector2.new(1, 385)
				if not v66 then
					local v67 = Vector2.new
					local v68 = 128 * v61 + 1
					local v69 = v55.row
					v66 = v67(v68, math.min(7, v69) * 128 + 1)
				end
				v57.ImageRectOffset = v66
			end
			v57.Position = UDim2.fromOffset(v55.x + v55.dx * v59, v55.y + v55.dy * v59 - v55.arc * 4 * v59 * (1 - v59))
			v57.Rotation = v55.r + v55.spin * (v58 == "gate" and v56 and v56 or v59)
			local v70 = UDim2.fromOffset
			local v71 = v55.w * v60
			local v72 = math.max(1, v71)
			local v73 = v55.h * v60
			v57.Size = v70(v72, (math.max(1, v73)))
			local v74, v75, v76, v77, v78
			if v58 == "twig" then
				local v79 = v56 * 9
				local v80 = (1 - v56) * 3
				v74 = math.min(1, v79, v80)
				if v74 then
					v57.ImageTransparency = 1 - v74 * v55.alpha
					v57.Visible = true
				elseif v58 == "flight" then
					v75 = v56 * 7
					v76 = (1 - v56) * 8
					v74 = math.min(1, v75, v76)
					if v74 then
						::l10::
						v57.ImageTransparency = 1 - v74 * v55.alpha
						v57.Visible = true
					else
						if v58 ~= "gate" then
							v74 = 1 - v56 ^ 2.6
							goto l9
						end
						v77 = v56 * 8
						v78 = (1 - v56) * 4
						v74 = math.min(1, v77, v78)
						if not v74 then
							v74 = 1 - v56 ^ 2.6
							goto l9
						end
						v57.ImageTransparency = 1 - v74 * v55.alpha
						v57.Visible = true
					end
				else
					if v58 ~= "gate" then
						v74 = 1 - v56 ^ 2.6
						goto l9
					end
					v77 = v56 * 8
					v78 = (1 - v56) * 4
					v74 = math.min(1, v77, v78)
					if v74 then
						v57.ImageTransparency = 1 - v74 * v55.alpha
						v57.Visible = true
					else
						v74 = 1 - v56 ^ 2.6
						::l9::
						v57.ImageTransparency = 1 - v74 * v55.alpha
						v57.Visible = true
					end
				end
			elseif v58 == "flight" then
				v75 = v56 * 7
				v76 = (1 - v56) * 8
				v74 = math.min(1, v75, v76)
				if v74 then
					goto l10
				end
				if v58 ~= "gate" then
					v74 = 1 - v56 ^ 2.6
					goto l9
				end
				v77 = v56 * 8
				v78 = (1 - v56) * 4
				v74 = math.min(1, v77, v78)
				if not v74 then
					v74 = 1 - v56 ^ 2.6
					goto l9
				end
				v57.ImageTransparency = 1 - v74 * v55.alpha
				v57.Visible = true
			else
				if v58 ~= "gate" then
					v74 = 1 - v56 ^ 2.6
					goto l9
				end
				v77 = v56 * 8
				v78 = (1 - v56) * 4
				v74 = math.min(1, v77, v78)
				if not v74 then
					v74 = 1 - v56 ^ 2.6
					goto l9
				end
				v57.ImageTransparency = 1 - v74 * v55.alpha
				v57.Visible = true
			end
		else
			v57.Visible = false
			p50.pool[#p50.pool + 1] = v55
			v53[v54] = v53[#v53]
			v53[#v53] = nil
		end
	end
	if not p52 then
		local v81 = p50.seen
		table.clear(v81)
	end
end
function v_u_19.shoot(p82, p83, p84, p85, p86, p87, p88, p89, p90) -- name: shoot
	-- upvalues: (copy) v_u_20
	local v91 = p86 - p84
	local v92 = p85 - p83
	local v93 = math.atan2(v91, v92)
	local v94 = math.deg(v93)
	local v95 = (p85 - p83) ^ 2 + (p86 - p84) ^ 2
	local v96 = math.sqrt(v95)
	local v97 = math.max(1, v96)
	local v98 = v97 * 0.95
	local v99 = math.min(p89, v98)
	local v100 = p85 - p83
	local v101 = p86 - p84
	local v102 = (1 - v99 * 0.42 / v97) / 0.7893924047929444
	p82:add(0, p87, p88 / 0.88, p83, p84, v99, v99 * 0.88, v94, v100 * v102, v101 * v102, 1.13, 0, 1, 5, "flight", p90)
	p82:add(7, p87, p88 / 0.88, p83, p84, v99 * 1.2, v99 * 0.44, v94, v100 * v102, v101 * v102, 1, 0, 0.48, 2, "flight", p90, v_u_20)
	if not p82.v.reducedLayers then
		p82:add(10, p87 + p88 * 0.13, p88 * 0.97, p83, p84, v99 * 1.7, v99 * 0.23, v94, v100 * v102 * 0.92, v101 * v102 * 0.92, 1.5, 0, 0.73, 4, "flight", p90)
	end
end
function v_u_19.begin(p103, p104, p105, p106, p107) -- name: begin
	-- upvalues: (copy) v_u_21, (copy) v_u_20, (copy) v_u_17, (copy) v_u_16
	local v108 = p103.v
	local v109, v110 = v108:Point(p104.id)
	local v111, v112 = p103:anchor(p105)
	local v113 = v109 < v111 and 1 or -1
	local v114 = v112 - 144
	local v115 = math.clamp(v114, 175, 286)
	local v116 = v111 - v113 * 90
	local v117 = v112 - v115
	local v118 = v108.reducedLayers == true
	p103.seen[p104.id] = nil
	if v108.c.p.settings.fx then
		p103:add(7, p106, p107.last + 0.44, v111, v112 - 95, 1030, 840, 0, 0, 0, 1.12, 0, 0.77, 1, "gate", 0, v_u_21)
		p103:add(5, p106, 0.54, v109, v110, 84, 84, -45, 0, -44, 2.4, 100)
		p103:add(7, p106, p107.last + 0.08, v109, v110, 282, 332, 0, 0, -34, 1.2, 0, 0.41, 1, "gate", 0, v_u_20)
		for v119 = 0, v118 and 2 or 4 do
			local v120 = v109 + v113 * (50 - v119 * 22)
			local v121 = v110 - 57 - v_u_17(v119 * 1.72) * 17
			local v122 = v116 - v120
			local v123 = v117 - v121
			local v124 = p106 + v119 * 0.036
			local v125 = math.atan2(v123, v122)
			p103:add(10, v124, 0.4, v120, v121, 167, 44, math.deg(v125), v122, v123, 1.12, 15, 1, 4, "drift", v119 * 13 + 79)
		end
		p103:add(3, p106, 0.65, v109, v110 + 54, 184, 62, 0, 0, 0, 1.52)
		p103:add(11, p106, p107.last, v109, v110, 237, 286, 0, 0, -65, 1.45, 47, 0.98, 3, "gate")
		p103:add(8, p106, 0.38, v109, v110, 348, 135, -5, 0, 0, 0.75)
		for v126 = -1, 1 do
			p103:add(13, p106, p107.last + 0.36, v116 + v126 * 74, v117, 245, 124, v126 * 10, v126 * 80, -15, 1.52, 0, 0.77, 1, "gate")
		end
		p103:add(7, p106, p107.last + 0.27, v116, v117, 412, 166, 0, 0, 0, 1.4, 0, 0.86, 2, "gate", 0, v_u_20)
		p103:add(1, p106, p107.last + 0.16, v116, v117, 204, 53, -6 * v113, 0, -7, 2.39, 9 * v113, 0.98, 3, "gate")
		p103:add(5, p106, p107.last + 0.04, v116, v117, 295, 94, 0, 0, 0, 1.76, -5, 0.98, 4, "gate")
		p103:add(8, p106 + 0.09, 0.29, v116, v117, 497, 105, -4, 0, 0, 1.2)
		for v127 = 0, 1 do
			local v128 = p106 + p107.contacts[v127 + 1]
			local v129 = v118 and 2 or 3
			for v130 = -v129, v129 do
				local v131 = v130 / v129
				local v132 = math.abs(v131) * 0.074
				local v133 = v116 + v131 * 181 + 55 * v113 * v127
				local v134 = v111 + 113 * v131 + 12 * v113 * v127
				p103:shoot(v133, v117, v134, v112 + 29, v128 - 0.29 + v132, 0.29, v_u_16(v130 * 3) * 34 + 203, 0)
				if v118 and v130 ~= 0 then
					continue
				end
				p103:add(9, v128 - 0.29 + v132, 0.2, v133, v117, 72, 96, 0, 0, 0, 0.5)
				local v135 = v112 + 29 - v117
				local v136 = v134 - v133
				local v137 = math.atan2(v135, v136)
				local v138 = math.deg(v137)
				p103:add(10, v128 - 0.085 + v132, 0.2, (v133 + v134) * 0.5, (v117 + v112 + 29) * 0.5, 395, 53, v138, 0, 20, 1, 0, 0.86, 3)
				p103:add(2, v128 + v132, 0.28, v134, v112 + 8, 82, 87, v130 * 4, 0, 0, 1.35)
			end
		end
		for v139 = 3, #p107.contacts do
			local v140 = p106 + p107.contacts[v139]
			local v141 = v139 == #p107.contacts
			local v142 = (1 / 0)
			for v143, v144 in pairs(v108.unitMap) do
				if v144.side == p104.side or (v144.hp or 0) <= 0 then
					continue
				end
				local v145 = v144.hp
				local v146 = v144.maxHp
				if v145 / math.max(1, v146) >= v142 then
					continue
				end
				local v147 = v144.hp
				local v148 = v144.maxHp
				v142 = v147 / math.max(1, v148)
				v111, v112 = p103:anchor(v143)
			end
			local v149 = v111 + (v141 and -70 or 92) * v113
			local v150 = v117 - 50
			local v151 = v141 and 0.26 or 0.19
			p103:add(12, v140 - v151 - 0.14, v151 + 0.14, v149, v150 + 49, 84, 84, 0, 0, 0, v141 and 1.97 or 1.4, 0, 0.85, 3, "gate")
			p103:add(14, v140 - v151 - 0.1, v151 + 0.15, v149, v150 + 49, 239, 239, 0, 0, 0, 0.36, 12, 0.92, 4, "gate")
			p103:add(8, v140 - v151, 0.2, v149, v150 + 49, 404, 184, 0, 0, 0, 0.32)
			p103:shoot(v149, v150, v111, v112 + 26, v140 - v151, v151, v141 and 295 or 180, 0)
			if not v141 then
				break
			end
			p103:add(6, v140 - 0.18, 0.35, v111, v112 - v115 * 0.54, 202, v115 * 1.45, 0, 0, 0, 1.08)
		end
	end
end
function v_u_19.contact(p152, p153, p154, p155, p156) -- name: contact
	-- upvalues: (copy) v_u_20, (copy) v_u_14, (copy) v_u_16, (copy) v_u_17
	local v157 = p152.v
	local v158, v159 = v157:Point(p154)
	local v160 = p153.side == 1 and 1 or -1
	local v161 = p152.seen[p153.id]
	local v162 = not v161 or p155 - v161 > 0.065
	if v162 then
		p152.seen[p153.id] = p155
	end
	if v157.c.p.settings.fx then
		if v162 then
			local v163, v164 = p152:anchor(p154)
			local v165 = v163 - v158
			if math.abs(v165) > 145 then
				local v166 = v158 - v163
				local v167 = v159 - v164 + 198
				local v168 = p155 - 0.025
				local v169 = (v163 + v158) * 0.5
				local v170 = (v164 + v159 - 198) * 0.5
				local v171 = v166 * v166 + v167 * v167
				local v172 = math.sqrt(v171)
				local v173 = math.atan2(v167, v166)
				p152:add(0, v168, 0.21, v169, v170, v172, 172, math.deg(v173), 0, 0, 1.1, 0, 0.88, 4)
			end
			local v174 = p156 and 1 or 0.7
			p152:add(7, p155, 0.38, v158, v159, 390 * v174, 320 * v174, 0, 0, 0, 1.5, 0, 0.92, 3, nil, 0, v_u_20)
			p152:add(2, p155, 0.44, v158, v159 - 13, 289 * v174, 332 * v174, 0, 0, 0, 1.26)
			p152:add(8, p155, 0.26, v158, v159, 616 * v174, 215 * v174, 0, 0, 0, 0.87, 0, 1, 6)
			p152:add(3, p155, 0.42, v158, v159 + 45, 417 * v174, 131 * v174, 0, 0, 0, 1.44, 0, 1, 4)
			p152:add(4, p155, 0.49, v158, v159, 343 * v174, 286 * v174, 0, 16 * v160, -7, 1.28, -9, 0.99, 5)
			if p156 then
				p152:add(0, p155 - 0.045, 0.33, v158 - 28 * v160, v159 - 143, 415, 327, 90 - 13 * v160, 4, 78, 0.93, 0, 0.99, 4)
				p152:add(7, p155, 0.27, v158, v159 - 116, 140, 567, 13 * v160, 0, 0, 0.86, 0, 0.78, 5, nil, 0, v_u_14)
				p152:add(14, p155, 0.27, v158, v159, 324, 245, -8, 0, 0, 1.44, 0, 0.65)
				for v175 = -1, 1, 2 do
					p152:add(2, p155 + 0.06, 0.43, v158 + v175 * 95, v159 - 9, 175, 248, v175 * 32, v175 * 25, 0, 1.46)
					p152:add(8, p155 + 0.14, 0.28, v158 + v175 * 46, v159 - 14, 354, 115, v175 * 18, v175 * 36, 9, 0.78)
				end
				p152:add(5, p155, 0.54, v158, v159, 142, 106, -16, 0, 0, 2.62, 65)
				p152:add(3, p155 + 0.12, 0.54, v158, v159 + 40, 416, 128, 0, 0, 0, 1.69)
				p152:add(11, p155, 0.86, v158, v159, 375, 271, 0, 0, -99, 1.36, 27)
				for v176 = 1, v157.reducedLayers and 5 or 14 do
					local v177 = v176 * 2.4
					local v178 = v_u_16(v177) * (v176 % 6 * 10 + 103)
					p152:add(-1, p155 + v176 % 4 * 0.015, v176 % 7 * 0.025 + 0.33, v158, v159, v176 % 3 * 4 + 36, 22, math.deg(v177), v178, v_u_17(v177) * 95, 0.24, 45, 0.97, 5, "drift")
				end
			end
		else
			p152:add(4, p155, 0.28, v158, v159, 128, 128, 0, 0, 0, 1.18)
		end
	else
		return
	end
end
local v_u_179 = {}
v_u_179.__index = v_u_179
local v_u_180 = Color3.fromRGB(34, 86, 250)
local v_u_181 = Color3.fromRGB(4, 0, 25)
function v_u_179.new(p182) -- name: new
	-- upvalues: (copy) v_u_179
	local v183 = v_u_179
	return setmetatable({
		["v"] = p182,
		["live"] = {},
		["pool"] = {},
		["seen"] = {}
	}, v183)
end
function v_u_179.add(p184, p185, p186, p187, p188, p189, p190, p191, p192, p193, p194, p195, p196, p197, p198, p199, p200, p201) -- name: add
	-- upvalues: (copy) v_u_14
	if (p184.v.reducedLayers and 66 or 92) > #p184.live then
		local v202 = table.remove(p184.pool)
		if not v202 then
			local v203 = Instance.new("ImageLabel")
			v203.Name = "ChronoParticle"
			v203.BackgroundTransparency = 1
			v203.Visible = false
			v203.AnchorPoint = Vector2.new(0.5, 0.5)
			v203.Image = "rbxassetid://77660040621632"
			v203.ImageRectSize = Vector2.new(126, 126)
			v203.ResampleMode = Enum.ResamplerMode.Pixelated
			v203.Parent = p184.v.effects
			v202 = {
				["im"] = v203
			}
		end
		v202.row = p185
		v202.at = p186
		v202.d = p187
		v202.x = p188
		v202.y = p189
		v202.w = p190
		v202.h = p191
		v202.r = p192 or 0
		v202.dx = p193 or 0
		v202.dy = p194 or 0
		v202.s = p195 or 1
		v202.spin = p196 or 0
		v202.alpha = p197 or 1
		v202.curve = p199
		v202.arc = p200 or 0
		v202.frame = -1
		local v204 = p184.v.ground or p184.v.effects
		local v205 = (p185 == 7 or (p185 == 1 or (p185 == 9 or (p185 == 10 or p185 == 11)))) and true or p185 == 14
		v202.im.Parent = v205 and v204 and v204 or p184.v.effects
		v202.im.ZIndex = p198 or 3
		v202.im.ImageColor3 = p201 or v_u_14
		p184.live[#p184.live + 1] = v202
	end
end
function v_u_179.update(p206, p207, p208) -- name: update
	local v209 = p206.live
	for v210 = #v209, 1, -1 do
		local v211 = v209[v210]
		local v212 = (p207 - v211.at) / v211.d
		local v213 = v211.im
		if p208 and v212 < 1 then
			if v212 < 0 then
				continue
			end
			local v214 = v211.curve
			local v215 = v214 == "flight" and v212 ^ 1.85 or (v214 == "drift" and v212 and v212 or 1 - (1 - v212) ^ 3)
			local v216 = 1 + (v211.s - 1) * v215
			local v217 = v211.row >= 7 and v211.row - 7
			if not v217 then
				local v218 = 8
				local v219 = v214 == "gate" and v212 * 3 % 1
				if not v219 then
					if v214 == "back" then
						v219 = 0.999 - v212 * 0.999 or v212
					else
						v219 = v212
					end
				end
				local v220 = v218 * v219
				v217 = math.floor(v220)
			end
			if v217 ~= v211.frame then
				v211.frame = v217
				local v221 = Vector2.new
				local v222 = 128 * v217 + 1
				local v223 = v211.row
				v213.ImageRectOffset = v221(v222, math.min(7, v223) * 128 + 1)
			end
			v213.Position = UDim2.fromOffset(v211.x + v211.dx * v215, v211.y + v211.dy * v215 - v211.arc * 4 * v215 * (1 - v215))
			v213.Rotation = v211.r + v211.spin * (v214 == "gate" and v212 and v212 or v215)
			local v224 = UDim2.fromOffset
			local v225 = v211.w * v216
			local v226 = math.max(1, v225)
			local v227 = v211.h * v216
			v213.Size = v224(v226, (math.max(1, v227)))
			local v228, v229
			if v214 == "flight" then
				local v230 = v212 * 7
				local v231 = (1 - v212) * 8
				v228 = math.min(1, v230, v231)
				if v228 then
					v213.ImageTransparency = 1 - v228 * v211.alpha
					v213.Visible = true
				else
					if v214 == "gate" then
						goto l29
					end
					if v214 == "back" then
						v229 = v212 * 3.141592653589793
						v228 = math.sin(v229) ^ 0.3
						if not v228 then
							goto l17
						end
						v213.ImageTransparency = 1 - v228 * v211.alpha
						v213.Visible = true
					else
						v228 = 1 - v212 ^ 2.6
						v213.ImageTransparency = 1 - v228 * v211.alpha
						v213.Visible = true
					end
				end
			elseif v214 == "gate" then
				::l29::
				local v232 = v212 * 8
				local v233 = (1 - v212) * 4
				v228 = math.min(1, v232, v233)
				if v228 then
					v213.ImageTransparency = 1 - v228 * v211.alpha
					v213.Visible = true
				elseif v214 == "back" then
					v229 = v212 * 3.141592653589793
					v228 = math.sin(v229) ^ 0.3
					if v228 then
						v213.ImageTransparency = 1 - v228 * v211.alpha
						v213.Visible = true
					else
						::l17::
						v228 = 1 - v212 ^ 2.6
						v213.ImageTransparency = 1 - v228 * v211.alpha
						v213.Visible = true
					end
				else
					v228 = 1 - v212 ^ 2.6
					v213.ImageTransparency = 1 - v228 * v211.alpha
					v213.Visible = true
				end
			elseif v214 == "back" then
				v229 = v212 * 3.141592653589793
				v228 = math.sin(v229) ^ 0.3
				if not v228 then
					goto l17
				end
				v213.ImageTransparency = 1 - v228 * v211.alpha
				v213.Visible = true
			else
				v228 = 1 - v212 ^ 2.6
				v213.ImageTransparency = 1 - v228 * v211.alpha
				v213.Visible = true
			end
		else
			v213.Visible = false
			p206.pool[#p206.pool + 1] = v211
			v209[v210] = v209[#v209]
			v209[#v209] = nil
		end
	end
	if not p208 then
		local v234 = p206.seen
		table.clear(v234)
	end
end
function v_u_179.attack(p235, p236, p237, p238) -- name: attack
	local v239 = p235.v
	local v240, v241 = v239:Point(p236.id)
	local v242, v243 = v239:Point(p237.id)
	local v244 = v240 < v242 and 1 or -1
	local v245 = (p236.attackCount or 0) % 2 == 1 and 1 or -1
	if v239.c.p.settings.fx then
		local v246 = p238 + 0.076
		local v247 = (v240 + v242) * 0.5
		local v248 = v242 - v240
		p235:add(6, v246, 0.27, v247, v241, math.abs(v248), 124, 0, 63 * v244, 0, 1, 0, 0.53)
		p235:add(0, p238 + 0.126, 0.34, v242 - v244 * 39, v243, 221, 187, v245 * 53, 35 * v244, 4, 1.14, 18)
		p235:add(8, p238 + 0.321, 0.223, v242, v243, 227, 105, -32 * v245, 0, 0, 0.53)
		p235:add(4, p238 + 0.34, 0.29, v242, v243, 127, 130, 0, 28 * v244, 0, 1.27, 16)
	end
end
function v_u_179.pierce(p249, p250, _, p251) -- name: pierce
	local v252 = p249.v
	local v253, v254 = v252:Point(p250.id)
	local v255, v256 = v252.c:Position(p250)
	local v257 = v256 - 68
	if v252.c.p.settings.fx then
		p249:add(1, p251, 0.53, v253, v254, 150, 150, 0, v255 - v253, v257 - v254, 0.52, -149, 0.92)
		p249:add(10, p251, 0.53, v253, v254, 132, 132, 20, v255 - v253, v257 - v254, 0.51, -404)
		for v258 = -1, 1 do
			p249:add(9, p251 + (v258 + 1) * 0.034, 0.45, v253, v254, 76, 76, 0, v255 - v253, v257 - v254, 0.25, 88, 0.97, 4, "drift", v258 * 65)
		end
		p249:add(8, p251 + 0.34, 0.22, v255, v257, 143, 125, 0, 0, 0, 0.31)
	end
end
function v_u_179.begin(p259, p260, p261, p262, p263) -- name: begin
	-- upvalues: (copy) v_u_181, (copy) v_u_180
	local v264 = p259.v
	local v265, v266 = v264:Point(p260.id)
	local v267, v268 = v264:Point(p261)
	local v269 = v265 < v267 and 1 or -1
	local v270 = p263.last
	local v271 = v267 - v269 * 117
	local v272 = v268 - 114
	p259.seen[p260.id] = {
		["n"] = 0,
		["last"] = -100
	}
	if v264.c.p.settings.fx then
		p259:add(7, p262, v270 + 0.45, v271, v272, 1050, 830, 0, 0, 0, 1.38, 0, 0.91, 1, "gate", 0, v_u_181)
		p259:add(7, p262, v270 + 0.23, v271, v272, 585, 589, 0, 0, 0, 1.17, 0, 0.48, 1, "gate", 0, v_u_180)
		p259:add(12, p262, 0.44, v265, v266, 201, 211, 30, 0, 0, 0.3, -152, 0.88)
		p259:add(8, p262, 0.32, v265, v266, 234, 114, -10, 0, 0, 0.54)
		local v273 = p262 + 0.14
		local v274 = (v265 + v267) * 0.5
		local v275 = v267 - v265
		p259:add(6, v273, 0.43, v274, v266, math.abs(v275) + 54, 152, 0, 59 * v269, 0, 1.18, 0, 0.81)
		for v276 = -1, 1 do
			p259:add(8, p262 + 0.19 + v276 * 0.035, 0.32, v265, v266, 161, 73, 0, v267 - v265, v268 - v266, 0.92, v276 * 7, 0.89, 5, "drift", v276 * 68)
		end
		p259:add(1, p262, v270 + 0.13, v271, v272, 134, 134, 0, 0, 0, 3.28, -22, 0.99, 2, "gate")
		p259:add(9, p262, v270 + 0.13, v271, v272, 134, 134, 0, 0, 0, 3.28, 0, 1, 3, "gate")
		p259:add(10, p262, v270 + 0.13, v271, v272, 100, 100, -87, 0, 0, 3.12, -480, 1, 4, "gate")
		p259:add(10, p262, v270 + 0.13, v271, v272, 66, 66, 39, 0, 0, 3.12, -90, 1, 4, "gate")
		p259:add(11, p262, v270 + 0.34, v271, v272, 457, 457, 0, 0, 0, 1.29, -50, 0.96, 3, "gate")
		p259:add(14, p262, 0.46, v271, v272, 560, 490, 0, 0, 0, 0.35, 4, 0.38, 3, "back")
		p259:add(4, p262, 0.44, v271, v272, 417, 379, 0, 0, 0, 0.86, -40, 0.95, 3, "back")
		for v277, v278 in ipairs(p263.contacts) do
			local v279 = v277 == #p263.contacts
			local v280 = (v279 and -4 or (v277 == 1 and -36 or 40)) * v269
			p259:add(0, p262 + v278 - 0.208, 0.33, v267 - v269 * 78, v268, 248, 275, v280 - 13, 76 * v269, -16, 1.44, -28, 0.84, 5)
			if not v279 then
				continue
			end
			p259:add(14, p262 + v278 - 0.212, 0.205, v271, v272, 576, 474, 0, 0, 0, 0.28, -26, 0.83)
			p259:add(8, p262 + v278 - 0.138, 0.22, v267, v268, 597, 65, v280, 0, 0, 0.87)
		end
	end
end
function v_u_179.contact(p281, p282, p283, p284, p285) -- name: contact
	-- upvalues: (copy) v_u_180, (copy) v_u_16, (copy) v_u_17
	local v286 = p281.v
	local v287 = p281.seen[p282.id]
	if v287 and p284 - v287.last >= 0.07 then
		v287.n = v287.n + 1
		v287.last = p284
		local v288, v289 = v286:Point(p283)
		local v290 = p282.side == 1 and 1 or -1
		local v291 = v288 - v290 * 117
		local v292 = v289 - 114
		local v293 = (p285 and -4 or (v287.n == 1 and -36 or 40)) * v290
		if v286.c.p.settings.fx then
			p281:add(2, p284 - 0.04, p285 and 0.48 or 0.29, v288, v289, p285 and 702 or 428, p285 and 152 or 80, v293, 0, 0, 1.18, 0, 0.98, 5)
			p281:add(8, p284, 0.183, v288, v289, p285 and 725 or 453, p285 and 316 or 106, v293, 0, 0, 0.78, 0, 0.99, 6)
			p281:add(3, p284, 0.4, v291, v292, p285 and 426 or 294, p285 and 426 or 294, v293, 0, 0, 1.05, 0, 0.91)
			p281:add(4, p284, 0.45, v288, v289, 218, 199, v293, 21 * v290, -19, 1.42, -12, 0.99, 5)
			if p285 then
				p281:add(7, p284, 0.32, v288, v289, 498, 169, -5, 0, 0, 0.91, 0, 0.9, 3, nil, 0, v_u_180)
				p281:add(8, p284, 0.245, v291, v292, 443, 315, 0, 0, 0, 0.36, 0, 0.99)
				p281:add(2, p284 - 0.02, 0.33, v291, v292, 548, 101, 33 * v290, 0, 0, 1.25, 0, 0.97, 5)
				p281:add(8, p284, 0.25, v288 - v290 * 360, v289 + 30 * v290, 955, 61, -4 * v290, 220 * v290, -22, 0.88, 0, 0.96, 4)
				for v294 = 1, 12 do
					local v295 = v294 * 3.141592653589793 / 6
					p281:add(10, p284, 0.61, v291 + v_u_16(v295) * 138, v292 + v_u_17(v295) * 138, 64, 46, v294 * 30, v_u_16(v295) * 141, v_u_17(v295) * 142 + 65, 0.26, v294 * 43, 0.99, 5, "drift", 70)
				end
				p281:add(4, p284, 0.72, v291, v292, 429, 434, 0, 0, 28, 1.33, 22, 0.98, 5)
				p281:add(12, p284, 0.51, v288, v289 + 42, 249, 83, 0, 0, 0, 2.41, 0, 0.97)
				p281:add(6, p284, 0.33, v288, v289, 558, 145, -4, 52 * v290, 0, 1.19, 0, 0.79)
				p281:add(11, p284, 0.9, v291, v292, 504, 365, 0, 0, -49, 1.39, 17, 0.95)
				for v296 = 1, v286.reducedLayers and 8 or 17 do
					local v297 = v296 * 2.4
					local v298 = v_u_16(v297) * 119
					local v299 = v_u_17(v297) * 119
					p281:add(13, p284 + v296 % 4 * 0.023, v296 % 6 * 0.042 + 0.45, v291 + v298, v292 + v299, v296 % 4 * 5 + 22, v296 % 5 * 3 + 11, v297 * 57, v298 * 1.25, v299 * 0.6 + 130, 0.38, 211, 0.96, 4, "drift", v296 % 3 * 16 + 87)
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_8.TimeShield(p300, p301, p302) -- name: TimeShield
	local v303, v304 = p300.v.c:Position(p301)
	p300.dial:add(5, p302 + 0.14, 0.76, v303, v304 - 61, 86, 90, 0, 0, -6, 2.13, 0, 0.94, 4)
	p300.dial:add(8, p302 + 0.235, 0.315, v303, v304 - 68, 242, 196, 0, 0, 0, 0.28, 0, 0.92)
	if p300.aeon then
		p300.aeon:add(5, p302 + 0.09, 0.81, v303, v304 - 65, 141, 144, 0, 0, 0, 1.6, -60, 0.95, 5, "gate")
	end
end
local v_u_305 = {
	["shadow"] = {
		"void",
		19,
		0,
		1,
		"eclipse",
		0.86
	},
	["sage"] = {
		"storm",
		7,
		4,
		14,
		"pillar",
		1.04
	},
	["cheon"] = {
		"steel",
		13,
		0,
		22,
		"lattice",
		0.88
	},
	["thomas"] = {
		"stone",
		11,
		2,
		5,
		"rampart",
		0.78
	},
	["urek"] = {
		"sun",
		14,
		20,
		6,
		"nova",
		0.92
	},
	["gun"] = {
		"impact",
		3,
		1,
		22,
		"uppercut",
		0.86
	},
	["goo"] = {
		"steel",
		17,
		0,
		23,
		"waltz",
		1.22
	},
	["jooheon"] = {
		"iron",
		12,
		18,
		13,
		"bind",
		0.87
	},
	["irene"] = {
		"sun",
		15,
		17,
		13,
		"verdict",
		1.19
	},
	["blade"] = {
		"steel",
		14,
		0,
		20,
		"radiance",
		1.13
	},
	["waveborn"] = {
		"tide",
		19,
		16,
		7,
		"sink",
		0.83
	},
	["artisan"] = {
		"iron",
		6,
		0,
		20,
		"forge",
		1.08
	},
	["beast"] = {
		"fang",
		1,
		1,
		2,
		"tiger",
		0.84
	},
	["arbiter"] = {
		"tide",
		7,
		16,
		23,
		"gravity",
		0.97
	},
	["gongja"] = {
		"spirit",
		17,
		20,
		11,
		"citadel",
		0.81
	},
	["chung"] = {
		"steel",
		8,
		0,
		9,
		"plum",
		1.29
	},
	["gunhee"] = {
		"sun",
		14,
		2,
		12,
		"hand",
		0.77
	},
	["hansoo"] = {
		"fire",
		6,
		0,
		19,
		"abyss",
		0.76
	},
	["yuri"] = {
		"steel",
		8,
		20,
		10,
		"rose",
		1.02
	},
	["karaka"] = {
		"void",
		11,
		18,
		10,
		"roots",
		0.92
	},
	["white"] = {
		"spirit",
		12,
		0,
		23,
		"spirits",
		1.07
	},
	["johan"] = {
		"impact",
		7,
		23,
		0,
		"mirror",
		1.26
	},
	["chloe"] = {
		"bloom",
		8,
		15,
		8,
		"remedy",
		1.18
	},
	["evan"] = {
		"gust",
		17,
		23,
		15,
		"compass",
		1.17
	},
	["minbyung"] = {
		"spirit",
		11,
		12,
		15,
		"sanctuary",
		0.96
	},
	["endorsi"] = {
		"gust",
		13,
		3,
		2,
		"warp",
		1.24
	},
	["desir"] = {
		"glass",
		17,
		13,
		22,
		"inversion",
		0.97
	}
}
local v_u_306 = false
local function v_u_316(p307, p_u_308, p_u_309, p_u_310, p_u_311, p_u_312) -- name: cue
	local v_u_313 = p307.v
	local v_u_314 = v_u_313.c.audio
	if v_u_314 and v_u_313.c.p.settings.sfx ~= false then
		local function v315() -- name: play
			-- upvalues: (copy) v_u_313, (copy) p_u_309, (copy) v_u_314, (copy) p_u_308, (copy) p_u_310, (copy) p_u_311, (copy) p_u_312
			if v_u_313.clock <= p_u_309 + 0.28 and v_u_313.c.p.settings.sfx ~= false then
				if v_u_314.Accent then
					v_u_314:Accent(p_u_308, p_u_310 or 0.28, p_u_311 or 1, p_u_312 or 2)
				end
			end
		end
		if v_u_313.clock < p_u_309 then
			v_u_313:Schedule(p_u_309, v315)
		elseif v_u_313.clock <= p_u_309 + 0.28 then
			if v_u_313.c.p.settings.sfx == false then
				return
			end
			if v_u_314.Accent then
				v_u_314:Accent(p_u_308, p_u_310 or 0.28, p_u_311 or 1, p_u_312 or 2)
			end
		end
	else
		return
	end
end
for v317 in pairs(v_u_1.HighArts.classic) do
	v_u_10[v317] = nil
	v_u_305[v317] = nil
end
local v_u_318 = Color3.fromRGB(251, 20, 97)
local v_u_319 = Color3.fromRGB(17, 2, 28)
local v_u_320 = {}
local function v_u_325(p_u_321) -- name: primeAtlas
	-- upvalues: (copy) v_u_320
	if not v_u_320[p_u_321] and game:GetService("RunService"):IsClient() then
		v_u_320[p_u_321] = true
		task.defer(function()
			-- upvalues: (copy) p_u_321, (ref) v_u_320
			local function v324()
				-- upvalues: (ref) p_u_321, (ref) v_u_320
				local v322 = { p_u_321 }
				game:GetService("ContentProvider"):PreloadAsync(v322, function(_, p323)
					-- upvalues: (ref) v_u_320, (ref) p_u_321
					if p323 ~= Enum.AssetFetchStatus.Success then
						v_u_320[p_u_321] = nil
					end
				end)
			end
			if not pcall(v324) then
				v_u_320[p_u_321] = nil
			end
		end)
	end
end
local function v_u_404(p326, p327, p_u_328, p_u_329, p_u_330) -- name: fxSheet
	-- upvalues: (copy) v_u_325, (copy) v_u_14
	if p326[p327] then
		return p326[p327]
	end
	v_u_325(p_u_328)
	local v_u_331 = p326.v
	local v403 = {
		["live"] = {},
		["pool"] = {},
		["add"] = function(p332, p333, p334, p335, p336, p337, p338, p339, p340, p341, p342, p343, p344, p345, p346, p347, p348, p349) -- name: add
			-- upvalues: (copy) v_u_331, (copy) p_u_329, (copy) p_u_328, (ref) v_u_14
			if #p332.live < (v_u_331.reducedLayers and 66 or 102) then
				local v350 = table.remove(p332.pool)
				if not v350 then
					local v351 = Instance.new("ImageLabel")
					v351.Name = p_u_329
					v351.Image = p_u_328
					v351.BackgroundTransparency = 1
					v351.Visible = false
					v351.AnchorPoint = Vector2.new(0.5, 0.5)
					v351.ResampleMode = Enum.ResamplerMode.Pixelated
					v351.ImageRectSize = Vector2.new(126, 126)
					v350 = {
						["im"] = v351
					}
				end
				local v352 = v350.im
				local v353 = Vector2.new
				local v354 = 128 * (p333 % 4) + 1
				local v355 = p333 / 4
				v352.ImageRectOffset = v353(v354, math.floor(v355) * 128 + 1)
				v352.ImageColor3 = p349 or v_u_14
				v352.Parent = p345 < 0 and v_u_331.ground or v_u_331.effects
				v352.ZIndex = math.abs(p345)
				v350.k = p333
				v350.t = p334
				v350.d = p335
				v350.x = p336
				v350.y = p337
				v350.w = p338
				v350.h = p339
				v350.r = p340
				v350.dx = p341
				v350.dy = p342
				v350.s = p343
				v350.spin = p344
				v350.fade = p346
				v350.style = p347
				v350.bend = p348 or 0
				p332.live[#p332.live + 1] = v350
			end
		end,
		["update"] = function(p356, p357, p358) -- name: update
			-- upvalues: (copy) p_u_330
			local v359 = p356.live
			for v360 = #v359, 1, -1 do
				local v361 = v359[v360]
				local v362 = v361.im
				local v363 = (p357 - v361.t) / v361.d
				if p358 and v363 < 1 then
					if v363 < 0 then
						continue
					end
					local v364 = v361.style
					local v365 = 1 - (1 - v363) ^ 3
					local v366 = 1 - v363 ^ 2.7
					local v367
					if v364 == "regent" then
						local v368 = p357 - v361.t
						local v369 = v368 / 0.62
						v367 = 1 - (1 - math.min(1, v369)) ^ 3
						local v370 = 1 - (v361.d - v368) / 0.26
						local v371 = math.max(0, v370)
						local v372 = v368 * 6.8
						v365 = v367 + (math.sin(v372) * 0.024 - v371 ^ 2 * 1.5)
						local v373 = v368 * 5
						local v374 = (v361.d - v368) * 5
						v366 = math.min(1, v373, v374)
					elseif v364 == "dagger" then
						local v375 = p357 - v361.t
						local v376 = 1 - (v361.d - v375) / 0.205
						v365 = math.max(0, v376) ^ 2.4
						local v377 = v375 * 4
						v367 = 1 - (1 - math.min(1, v377)) ^ 3
						local v378 = v375 * 7
						local v379 = (v361.d - v375) * 28
						v366 = math.min(1, v378, v379)
					elseif v364 == "pierce" then
						v365 = v363 * v363
						local v380 = v363 * 8
						local v381 = (1 - v363) * 7
						v366 = math.min(1, v380, v381)
						v367 = v363
					elseif v364 == "line" then
						local v382 = v363 * 6
						local v383 = (1 - v363) * 3
						v366 = math.min(1, v382, v383)
						v367 = v363
						v365 = v367
						local v384 = v367
						v367 = v365
						v384 = v365
					elseif v364 == "mist" then
						local v385 = v363 * 6
						local v386 = (1 - v363) * 2.4
						v366 = math.min(v385, 1, v386)
						v367 = v363
					elseif v364 == "glass" then
						v365 = 1 - (1 - v363) ^ 2
						local v387 = v363 * 13
						local v388 = (1 - v363) * 2.2
						v366 = math.min(v387, 1, v388)
						v367 = v363
					else
						v367 = v365
					end
					local v389 = 1 + (v361.s - 1) * v365
					if v364 == "dagger" then
						v389 = v389 * (0.36 + 0.64 * v367)
					end
					if p_u_330 and v361.k == 12 then
						local v390 = Vector2.new
						local v391 = (p357 - v361.t) * 16
						v362.ImageRectOffset = v390(math.floor(v391) % 4 * 128 + 1, 385)
					end
					local v392 = UDim2.fromOffset
					local v393 = v361.x + v361.dx * v365
					local v394 = v361.y + v361.dy * v365 - v361.bend * 4 * v365 * (1 - v365)
					local v395
					if v364 == "dagger" then
						local v396 = 24 * (1 - v367)
						local v397 = v363 * 5
						v395 = v396 + math.sin(v397) * 5 or 0
					else
						v395 = 0
					end
					v362.Position = v392(v393, v394 + v395)
					local v398 = UDim2.fromOffset
					local v399 = v361.w * v389
					local v400 = math.max(3, v399)
					local v401 = v361.h * v389
					v362.Size = v398(v400, (math.max(3, v401)))
					v362.Rotation = v361.r + v361.spin * v367
					local v402 = 16 * v366 * v361.fade + 0.5
					v362.ImageTransparency = 1 - math.floor(v402) / 16
					v362.Visible = true
				else
					v362.Visible = false
					p356.pool[#p356.pool + 1] = v361
					v359[v360] = v359[#v359]
					v359[#v359] = nil
				end
			end
		end
	}
	p326[p327] = v403
	return v403
end
local function v_u_417(p405, p406, p407, p408) -- name: eclipseEvent
	-- upvalues: (copy) v_u_404
	local v409 = p405.v
	local v410 = p406.time
	if p406.kind == "attack" or p406.kind == "art_proc" then
		if v409.c.p.settings.fx then
			local v411 = v_u_404(p405, "umbra", "rbxassetid://81101859695763", "BlackEclipse", true)
			local v412, v413 = v409:Point(p407.id)
			local v414, v415 = v409:Point(p408.id)
			local v416 = v412 < v414 and 1 or -1
			if p406.kind == "attack" then
				v411:add(1, v410, 0.36, v412 + 40 * v416, v413 - 26, 141, 141, 0, 16 * v416, 0, 0.14, 158 * v416, 3, 0.99, "mist")
				v411:add(9, v410 + 0.12, 0.233, v412 + 59 * v416, v413 - 28, 129, 65, 0, 0, 0, 0.13, 22, 4, 1)
				v411:add(12, v410 + 0.144, 0.59, v414, v415 + 55, 115, 26, 0, 0, 0, 2.7, 0, -3, 0.99, "mist")
				v411:add(4, v410 + 0.197, 0.32, v414 + -152, v415 - 71, 124, 144, -29, 163, 101, 1.31, 62, 3, 1, "pierce")
				v411:add(4, v410 + 0.197, 0.32, v414 + 152, v415 - 71, 124, 144, 29, -163, 101, 1.31, -62, 3, 1, "pierce")
				v411:add(11, v410 + 0.415, 0.31, v414, v415, 107, 104, 0, 0, 0, 2.44, 3, -6, 1)
				v411:add(9, v410 + 0.418, 0.197, v414, v415, 207, 83, 0, 0, 0, 0.23, 0, 4, 1)
			else
				v411:add(4, v410, 0.42, v414, v415 - 16, 121, 144, 36, 0, 30, 1.17, -9, 5, 0.94)
				v411:add(3, v410, 0.48, v414, v415, 95, 78, 0, 0, -31, 2.4, 26, -3, 0.97, "mist")
			end
		else
			return
		end
	else
		return
	end
end
local function v_u_442(p418, p419, p420, p421, p422) -- name: eclipseCast
	-- upvalues: (copy) v_u_404
	local v423 = p418.v
	if v423.c.p.settings.fx then
		local v424 = v_u_404(p418, "umbra", "rbxassetid://81101859695763", "BlackEclipse", true)
		local v425, v426 = v423:Point(p419.id)
		local v427, v428 = v423:Point(p420)
		local v429 = v425 < v427 and 1 or -1
		local v430 = v427 - 145 * v429
		local v431 = v428 - 157
		local v432 = p421 + p422.last
		v424.source = p420
		v424.hitCount = 0
		v424.lastEcho = nil
		v424:add(8, p421, p422.last + 0.48, (v425 + v427) * 0.5, v428 - 32, 2600, 1340, 0, 0, 0, 1.19, 0, -1, 1, "mist", 0, Color3.fromRGB(2, 0, 19))
		v424:add(8, p421 + 0.06, p422.last, v430, v431, 695, 677, 0, 0, 0, 1.32, 0, -2, 0.83, "mist", 0, Color3.fromRGB(55, 11, 133))
		v424:add(12, p421, p422.last, v430, v431, 320, 320, 0, 0, 0, 1.69, -94, -3, 1, "regent")
		v424:add(0, p421 + 0.09, p422.last - 0.09, v430, v431, 237, 237, -67, 0, 0, 1.56, 69, -4, 1, "regent")
		v424:add(1, p421 + 0.28, p422.last - 0.28, v430, v431, 429, 391, -53, 0, 0, 1.1, 318 * v429, -5, 0.95, "mist")
		v424:add(3, p421 + 0.07, p422.last, v430, v431, 438, 426, 0, 0, 0, 1.21, -189 * v429, -5, 0.68, "mist")
		v424:add(9, p421 + 0.54, 0.398, v430, v431, 346, 146, 0, 0, 0, 0.14, 0, -7, 1, "mist")
		v424:add(12, p421 + 0.42, p422.last + 0.08, v427, v428 + 54, 124, 44, 0, 0, 0, 4.47, 0, -4, 0.99, "mist")
		v424:add(10, p421 + p422.release, 0.295, v425, v426, 262, 91, 0, v427 - v425 - 81 * v429, v428 - v426 - 36, 2.55, 0, 4, 1, "line", 27)
		for v433 = 1, #p422.contacts - 1 do
			local v434 = p421 + p422.contacts[v433]
			local v435 = v433 % 2 == 1 and v429 and v429 or -v429
			local v436 = v427 - v435 * (v433 % 3 * 32 + 168)
			local v437 = v428 - 70 - (v433 - 1) % 4 * 45
			local v438 = v428 - v437
			local v439 = v427 - v436
			local v440 = math.atan2(v438, v439)
			local v441 = math.deg(v440)
			v424:add(2, v434 - 0.26, 0.276, v436, v437, 114, 145, -17 * v435, v427 - v436, v428 - v437, 0.7, 24 * v435, -8, 0.99, "pierce", 28)
			v424:add(10, v434 - 0.15, 0.195, v436, v437, 208, 79, v441, (v427 - v436) * 1.12, (v428 - v437) * 1.12, 1.62, 0, -7, 0.98, "line")
			if v423.reducedLayers then
				continue
			end
			v424:add(3, v434 - 0.26, 0.24, v436, v437, 125, 117, 0, 19 * v435, 0, 1.57, 19, -6, 0.87, "mist")
		end
		v424:add(1, v432 - 0.37, 0.383, v430, v431, 354, 354, 35, v427 - v430, v428 - v431, 0.054, 199, -9, 1, "pierce")
		v424:add(9, v432 - 0.196, 0.211, v427, v428, 98, 149, 0, 0, 0, 1.59, 0, 4, 1, "line")
	end
end
local function v_u_453(p443, _, p444, p445, p446) -- name: eclipseHit
	-- upvalues: (copy) v_u_404
	if p443.v.c.p.settings.fx then
		local v447 = v_u_404(p443, "umbra", "rbxassetid://81101859695763", "BlackEclipse", true)
		local v448, v449 = p443.v:Point(p444)
		if p446 then
			if v447.lastEcho then
				local v450 = p445 - v447.lastEcho
				if math.abs(v450) < 0.07 then
					v447:add(5, p445, 0.31, v448, v449, 213, 89, 37, 0, 0, 1.46, 0, 5, 0.94)
					v447:add(5, p445, 0.31, v448, v449, 213, 89, -37, 0, 0, 1.46, 0, 5, 0.94)
					return
				end
			end
			v447.lastEcho = p445
			v447:add(11, p445, 0.43, v448, v449, 333, 328, 0, 0, 0, 2.41, 0, -7, 1)
			v447:add(8, p445, 0.18, v448, v449, 352, 288, 0, 0, 0, 1.88, 0, -5, 0.99)
			for v451 = -1, 1, 2 do
				v447:add(5, p445, 0.459, v448, v449, 460, 124, v451 * 39, 0, 0, 2.02, 0, 5, 1)
				v447:add(10, p445 + 0.022, 0.31, v448, v449, 383, 222, v451 * 39, 0, 0, 2.2, 0, 4, 1)
			end
			v447:add(1, p445, 0.445, v448, v449 + 57, 286, 92, 0, 0, 0, 2.43, 0, -5, 0.99)
			v447:add(3, p445, 0.712, v448, v449, 171, 166, 0, 0, -42, 3.92, 32, 4, 1)
			v447:add(9, p445, 0.211, v448, v449, 338, 287, 0, 0, 0, 0.2, 0, 6, 1)
		else
			v447.hitCount = (v447.hitCount or 0) + 1
			local v452 = v447.hitCount % 2 == 0 and -1 or 1
			v447:add(6, p445 - 0.014, 0.165, v448, v449, 178, 176, 90 * v452, 18 * v452, 0, 1.5, 108 * v452, 4, 0.95)
			v447:add(5, p445, 0.135, v448, v449, 237, 76, v452 * (33 + v447.hitCount * 13 % 36), 0, 6, 1.28, 0, 5, 0.97)
		end
	else
		return
	end
end
local function v_u_499(p454, p455, p456, p457, p458) -- name: nightCast
	-- upvalues: (copy) v_u_442, (copy) v_u_404, (copy) v_u_17
	if p455.awake then
		return v_u_442(p454, p455, p456, p457, p458)
	else
		local v459 = p454.v
		if v459.c.p.settings.fx then
			local v460 = v_u_404(p454, "night", "rbxassetid://75370059658786", "ShadowOfNight", true)
			local v461, v462 = v459:Point(p455.id)
			local v463, v464 = v459:Point(p456)
			local v465 = v461 < v463 and 1 or -1
			local v466 = v461 + (v463 - v461) * 0.438
			local v467 = v464 - 163
			local v468 = p457 + p458.last
			local v469 = v459.reducedLayers
			local v470 = Color3.fromRGB(4, 2, 22)
			local v471 = Color3.fromRGB(79, 25, 223)
			v460:add(8, p457, p458.last + 0.54, v466 + 60 * v465, v467 + 55, 2344, 1230, 0, 0, 0, 1.1, 0, -1, 1, "mist", 0, v470)
			v460:add(8, p457, p458.last + 0.21, v466, v467, 936, 840, 0, 0, 0, 1.12, 0, -2, 0.91, "mist", 0, v470)
			v460:add(8, p457 + 0.03, p458.last, v466, v467, 434, 373, 0, 0, 0, 1.5, 0, -3, 0.57, "mist", 0, v471)
			v460:add(12, p457, p458.last + 0.15, v466, v464 + 55, 128, 58, 0, 0, 0, 5.64, 0, -3, 0.98, "mist")
			v460:add(8, p457 + 0.121, p458.last - 0.06, v466, v464 + 57, 296, 63, 0, 0, 0, 1.6, 0, -4, 0.86, "mist", 0, v471)
			v460:add(10, p457 + 0.226, 1.94, v466, v464 + 60, 251, 38, 0, 0, 0, 1.48, 0, -6, 0.71, "mist")
			v460:add(6, p457 + 0.13, 1.97, v466, v464 + 57, 171, 51, 0, 0, 0, 1.87, 0, -5, 0.81, "mist")
			v460:add(6, p457 + 0.26, 1.97, v466, v464 + 57, 223, 59, 180, 0, 0, 1.87, 0, -5, 0.81, "mist")
			v460:add(3, p457 + 0.31, 1.85, v466, v464 + 32, 156, 86, 180, 0, -42, 1.5, 0, -6, 0.97, "mist")
			v460:add(8, p457 + 0.256, 1.85, v466, v464 + 20, 111, 156, 0, 0, -35, 1.78, 0, -5, 0.58, "mist", 0, v471)
			v460:add(3, p457, 0.95, v466, v464 + 12, 319, 100, 0, 0, -182, 1.73, 0, -5, 1, "mist")
			v460:add(12, p457 + 0.066, p458.last - 0.044, v466, v467 + 108, 332, 278, -35, 0, -70, 1.53, 56, -4, 0.96, "regent")
			v460:add(2, p457 + 0.04, p458.last - 0.04, v466, v467 + 175, 285, 207, 0, 0, -76, 1.48, 0, -5, 1, "regent")
			v460:add(0, p457 + 0.068, p458.last - 0.068, v466, v467 + 96, 161, 170, 0, 0, -96, 1.44, 0, -6, 1, "regent")
			v460:add(1, p457 + 0.068, p458.last - 0.068, v466, v467 + 96, 161, 170, 0, 0, -96, 1.44, 0, -7, 1, "regent")
			v460:add(10, p457 + 0.546, 0.36, v466, v467 - 3, 125, 21, 0, 0, 0, 3.35, 0, -9, 0.92, "mist")
			if not v469 then
				v460:add(3, p457 + 0.228, p458.last, v466, v467, 258, 261, 0, 0, -18, 1.61, 75, -5, 0.64, "mist")
				v460:add(3, p457 + 0.649, 1.36, v466, v467, 233, 206, 0, 0, -61, 2, -62, -5, 0.87, "mist")
			end
			for v472 = 1, 10 do
				local v473 = v472 % 2 == 1 and -1 or 1
				local v474 = (v472 - 1) / 2
				local v475 = math.floor(v474)
				local v476 = v466 + v473 * (v_u_17(v475 * 0.8) * 46 + 187)
				local v477 = v467 - 93 + v475 * 52
				local v478 = v463 - v476
				local v479 = v464 - v477
				local v480 = math.atan2(v479, v478)
				local v481 = math.deg(v480)
				local v482 = p457 + 0.253 + v475 * 0.067
				local v483 = p457 + p458.contacts[v472]
				v460:add(4, v482, v483 - v482 + 0.012, v476, v477, 117, 81, v481 + v473 * 119, v478, v479, 1.47, -v473 * 119, -9, 1, "dagger", v475 * 4 + 29)
				if v469 then
					continue
				end
				v460:add(9, v482 + 0.064, 0.201, v476, v477, 63, 71, 0, 0, 0, 0.27, 22, -10, 0.95)
				v460:add(10, v483 - 0.115, 0.164, v476, v477, 193, 45, v481, v478, v479, 1.88, 0, -7, 0.91, "line", 23)
			end
			local v484 = v463 - 57 * v465
			v460:add(10, p457 + p458.release, 0.24, v461, v462, 228, 115, 0, v484 - v461, v464 - v462 - 42, 2.25, 0, 3, 1, "line", 19)
			v460:add(9, v468 - 0.38, 0.27, v466, v467, 168, 123, 0, 0, 0, 0.28, 0, -9, 1, "mist")
			v460:add(3, v468 - 0.3, 0.317, v466, v467, 292, 220, 0, v463 - v466, v464 - v467, 0.28, 35, -8, 1, "pierce")
			local v485 = v464 - v467
			local v486 = v463 - v466
			local v487 = math.atan2(v485, v486)
			local v488 = math.deg(v487)
			for v489 = -1, 1 do
				v460:add(10, v468 - 0.276 + v489 * 0.018, 0.295, v466, v467 + v489 * 68, 266, 95, v488 - 9 * v465 * v489, v463 - v466, v464 - v467 - v489 * 68, 1.71, 0, -6, 1, "pierce", v489 * 46)
			end
			v460:add(9, v468 - 0.32, 0.282, v463, v464, 198, 158, 0, 0, 0, 0.087, 40, 3, 0.97, "line")
			v460:add(11, v468 - 0.28, 0.32, v463, v464, 183, 183, 0, 0, 0, 1.62, 0, -7, 0.76, "mist")
			for v490 = -1, 1, 2 do
				local v491 = 4
				local v492 = v468 - 0.284
				local v493 = 0.285
				local v494 = v463 - v490 * 181 * v465
				local v495 = v464 - 158
				local v496 = 142
				local v497 = 95
				local v498
				if v490 == 1 then
					v498 = v465 == 1 and 41 or 139
				else
					v498 = v465 == 1 and 139 or 41
				end
				v460:add(v491, v492, v493, v494, v495, v496, v497, v498, v490 * 191 * v465, 167, 1.5, 0, -10, 1, "pierce")
			end
		end
	end
end
local function v_u_511(p500, p501, p502, p503, p504) -- name: nightHit
	-- upvalues: (copy) v_u_453, (copy) v_u_404
	if p501.awake then
		return v_u_453(p500, p501, p502, p503, p504)
	elseif p500.v.c.p.settings.fx then
		local v505 = v_u_404(p500, "night", "rbxassetid://75370059658786", "ShadowOfNight", true)
		local v506, v507 = p500.v:Point(p502)
		local v508 = p501.side == 1 and 1 or -1
		if p504 then
			v505.streak = 0
			v505:add(8, p503, 0.185, v506, v507, 459, 383, 0, 0, 0, 1.56, 0, -4, 0.85)
			v505:add(11, p503, 0.402, v506, v507, 304, 260, 0, 0, 0, 2.09, 0, -6, 0.99)
			v505:add(9, p503, 0.242, v506, v507, 329, 286, 0, 0, 0, 0.36, 0, 6, 0.96)
			for v509 = -1, 1, 2 do
				v505:add(5, p503, 0.442, v506, v507, 378, 134, v509 * 36, 0, 0, 2.1, 0, 5, 1)
				v505:add(6, p503 + 0.02, 0.35, v506, v507, 195, 179, v509 * 109, 0, 0, 1.93, -v509 * 65, -7, 1)
			end
			v505:add(3, p503, 0.638, v506, v507, 185, 173, 0, 0, -16, 3.21, -35, 4, 1)
			v505:add(7, p503, 0.418, v506, v507, 226, 154, 0, 0, 0, 2.74, 4, 5, 1)
			v505:add(12, p503, 0.58, v506, v507 + 57, 284, 71, 0, 0, 0, 2.18, 0, -4, 0.97)
		else
			v505.streak = (v505.streak or 0) + 1
			local v510 = (v505.streak % 2 == 1 and -1 or 1) * (22 + v505.streak * 23 % 57)
			v505:add(5, p503, 0.167, v506, v507, 196, 88, v510, 27 * v508, 0, 1.64, 0, 4, 0.96)
			v505:add(7, p503, 0.227, v506, v507, 65, 57, v510, 23 * v508, 0, 2.74, 8, 5, 0.99)
		end
	else
		return
	end
end
local function v_u_529(p512, p513, p514) -- name: bookCast
	-- upvalues: (copy) v_u_404
	local v515 = p512.v
	if v515.c.p.settings.fx then
		local v516 = v_u_404(p512, "folio", "rbxassetid://70428427361540", "FourthWall", true)
		local v517, v518 = v515:Point(p513.id)
		local v519 = p513.side == 1 and 1 or -1
		local v520 = v517 + 88 * v519
		local v521 = v518 - 31
		if p513.awake then
			local v522 = v517 + v519 * 139
			local v523 = v518 - 134
			local v524 = math.max(160, v523)
			v516:add(8, p514, 1.329, v522, v524, 1866, 964, 0, 0, 0, 1.12, 0, -1, 0.96, "mist", 0, Color3.fromRGB(1, 12, 39))
			v516:add(4, p514, 1.164, v522, v524, 153, 153, -57, 0, 0, 2.36, 103, -4, 1, "regent")
			v516:add(11, p514 + 0.09, 1.14, v522, v524, 92, 92, 15, 0, 0, 2.77, -86, -5, 0.81, "mist")
			v516:add(2, p514 + 0.134, 0.91, v522, v524, 112, 113, 0, 0, 0, 2.09, 0, -7, 1, "regent")
			v516:add(10, p514 + 0.289, 0.29, v522, v524, 184, 56, 0, 0, 0, 3.5, 0, -8, 0.88, "mist")
			v516:add(9, p514 + 0.48, 0.27, v522, v524, 147, 146, 0, 0, 0, 0.2, 36, -9, 0.98)
			v516:add(3, p514 + 0.39, 1.079, v522, v524, 215, 195, 0, 0, -9, 1.85, 87, -5, 0.5, "mist")
			for _, v525 in pairs(v515.unitMap) do
				if v525.side ~= p513.side or (v525.hp or 0) <= 0 then
					continue
				end
				local v526, v527 = v515:Point(v525.id)
				v516:add(9, p514 + 0.48, 0.276, v522, v524, 78, 71, 0, v526 - v522, v527 - v524, 0.46, 53, -9, 1, "pierce", 39)
			end
		else
			v516:add(8, p514, 0.744, v520, v521, 396, 218, 0, 0, -31, 1.61, 0, -2, 0.87, "mist", 0, Color3.fromRGB(0, 56, 93))
			v516:add(3, p514 + 0.055, 0.714, v520, v521, 113, 84, 0, 0, -56, 2.17, -54, -5, 1, "mist")
		end
		v516:add(0, p514, 0.756, v520, v521 + 22, 86, 86, -15 * v519, 0, -38, p513.awake and 1.52 or 1.79, 15 * v519, 3, 1, "mist")
		for v528 = 0, 2 do
			v516:add(1, p514 + 0.052 + v528 * 0.08, 0.211, v520, v521 + 9, 75, 66, 16 * v519, 0, -61, 1.49, -27 * v519, 4, 0.92, "line")
		end
	end
end
local function v_u_541(p530, p531, p532, p533, p534) -- name: bookHit
	-- upvalues: (copy) v_u_404
	local v535 = p530.v
	if v535.c.p.settings.fx then
		local v536 = v535.unitMap[p532]
		if v536 then
			local v537 = v_u_404(p530, "folio", "rbxassetid://70428427361540", "FourthWall", true)
			local v538, v539 = v535:Point(p532)
			if v536.side == p531.side then
				local v540 = p531.awake and p534
				if v540 or p532 == p531.id then
					v537:add(5, p533, v540 and 0.872 or (p531.awake and 0.346 or 0.853), v538, v539, 123, 146, 0, 0, 0, 1.25, 0, 3, 0.78, "mist")
					v537:add(9, p533, 0.276, v538, v539 + 43, 71, 62, 0, 0, -37, 0.42, 0, 4, 0.91)
					if v540 then
						v537:add(6, p533, 0.866, v538, v539 + 92, 79, 84, 0, 0, -13, 1.01, 0, 4, 0.98, "mist")
						v537:add(12, p533, 0.715, v538, v539, 164, 180, 0, 0, -16, 1.29, -27, -5, 0.94, "mist")
					else
						v537:add(3, p533, 0.616, v538, v539 + 37, 112, 95, 0, 0, -97, 1.61, 14, -5, 0.92, "mist")
					end
				else
					return
				end
			else
				v537:add(7, p533, 0.83, v538, v539, 202, 214, 0, 0, 0, 0.82, 0, 3, 1, "mist")
				v537:add(10, p533, 0.461, v538, v539 - 49, 192, 41, 0, 0, 102, 1.01, 0, 4, 0.82, "line")
				if p531.awake then
					v537:add(2, p533, 0.675, v538, v539 - 49, 62, 56, 0, 0, 5, 1.08, 0, -5, 1, "mist")
				end
				return
			end
		else
			return
		end
	else
		return
	end
end
local function v_u_565(p542, p543, p544, p545, p546, p547, p548, p549, p550, p551) -- name: vermFly
	local v552 = p547 - p545
	local v553 = p548 - p546
	local v554 = math.atan2(v553, v552)
	local v555 = math.deg(v554)
	local v556 = v552 * v552 + v553 * v553
	local v557 = math.sqrt(v556)
	local v558 = math.max(1, v557)
	local v559 = 1 - 0.46 * p549 / v558
	local v560 = math.max(0.48, v559) / 0.8398980554899258
	p542:add(0, p543, p544 / 0.91, p545, p546, p549, p549 * 0.72, v555, v552 * v560, v553 * v560, 1.08, 0, 1, 0, "flight", p550)
	if p551 or not p542.v.reducedLayers then
		local v561 = math.rad(v555)
		local v562 = math.cos(v561)
		local v563 = math.rad(v555)
		local v564 = math.sin(v563)
		p542:add(2, p543, p544 / 0.91, p545 - v562 * p549 * 0.51, p546 - v564 * p549 * 0.51, p549 * 1.38, p549 * 0.61, v555, v552 * v560, v553 * v560, 1.18, 0, p551 and 0.98 or 0.78, 0, "flight", p550)
		p542:add(10, p543 + p544 * 0.63, p544 * 0.73, (p547 + p545) * 0.5, (p548 + p546) * 0.5 - p550 * 0.61, v558 * 0.8, p551 and 88 or 36, v555, v552 * 0.12, v553 * 0.12, 1, 0, 0.78, 4)
	end
end
local function v_u_577(p566, _, p567, p568, p569, p570, p571, p572, p573) -- name: redNormal
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_565
	if not p566.feathers then
		local v574 = v_u_19.new(p566.v)
		v574.sheet = "rbxassetid://71421561449639"
		v574.behind = true
		v_u_325(v574.sheet)
		p566.feathers = v574
	end
	local v575 = p566.feathers
	local v576 = p573 == 0 and -1 or 1
	v575:add(13, p572, 0.214, p567 - 67 * p571, p568 - 64 + v576 * 25, 103, 64, (p571 == 1 and 0 or 180) + v576 * 11, 93 * p571, -4, 1.97, -v576 * 10, 1, 0)
	v575:add(8, p572 + 0.084, 0.16, p567 + 33 * p571, p568 - 49, 118, 94, 0, 0, 0, 0.35)
	v_u_565(v575, p572 + 0.123, 0.267, p567 + 30 * p571, p568 - 47, p569, p570, 238, 32 + v576 * 12, true)
	v575:add(3, p572 + 0.37, 0.34, p569, p570, 176, 162, 0, 16 * p571, 0, 1.18)
	v575:add(4, p572 + 0.38, 0.33, p569, p570, 131, 115, 13, 38 * p571, 0, 1.22)
end
local function v_u_589(p578, _, _, p579, p580, p581, p582) -- name: redProc
	-- upvalues: (copy) v_u_19, (copy) v_u_325
	if not p578.feathers then
		local v583 = v_u_19.new(p578.v)
		v583.sheet = "rbxassetid://71421561449639"
		v583.behind = true
		v_u_325(v583.sheet)
		p578.feathers = v583
	end
	local v584 = p578.feathers
	v584:add(5, p582, 0.39, p579, p580, 119, 147, 0, 0, 0, 1.64, 91, 0.88)
	v584:add(10, p582, 0.26, p579, p580, 435, 86, 0, 0, 0, 1.18)
	for v585 = -2, 2 do
		local v586 = v585 * 23 * p581 + (p581 < 0 and 180 or 0)
		local v587 = p581 * (226 - math.abs(v585) * 22)
		local v588 = v585 * 84
		v584:add(0, p582, 0.245, p579 - 23 * p581, p580, 142, 94, v586, v587, v588, 1.18, v585 * 3, 1, 5, "drift")
		v584:add(2, p582 + 0.02, 0.35, p579, p580, 202, 78, v586, v587 * 0.87, v588 * 0.88, 1.17, -v585 * 4, 0.78, 4, "drift")
	end
	v584:add(-1, p582, 0.32, p579, p580, 191, 143, 0, 0, 0, 1.33, 6)
end
local function v_u_624(p590, p591, p592, p593, p594, p595, p596, p597, p598) -- name: vermCast
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_20, (copy) v_u_16, (copy) v_u_565
	if not p590.feathers then
		local v599 = v_u_19.new(p590.v)
		v599.sheet = "rbxassetid://71421561449639"
		v599.behind = true
		v_u_325(v599.sheet)
		p590.feathers = v599
	end
	local v600 = p590.feathers
	local v601 = p593 - 45 * p597
	local v602 = p594 - 52
	v600.seen[p591.id] = nil
	v600:add(7, p592, 1.39, (p593 + p595) * 0.5, p594 - 52, 1690, 890, 0, 0, 0, 1.15, 0, 0.93, 0, "gate", 0, Color3.fromRGB(17, 0, 23))
	v600:add(7, p592, 0.89, v601, v602, 622, 556, 0, 0, 0, 1.16, 0, 0.69, 0, "gate", 0, v_u_20)
	v600:add(12, p592, 0.92, p593, p594 + 57, 235, 65, 0, 0, 0, 1.61, 0, 0.98, 0, "gate")
	v600:add(5, p592, 0.83, p593, p594 + 51, 249, 72, 0, 0, -3, 1.36, 3, 0.94, 0, "gate")
	for v603 = 1, 9 do
		local v604 = (v603 - 5) / 4
		v600:add(10, p592 + v603 * 0.012, 0.47, p593 - p597 * 59, p594 + 40, 88, 22, -90 - v604 * 26, -57 * p597 + v604 * 132, -111 - v_u_16(v604 * 3.14) * 48, 0.28, v604 * -17, 0.85, 0, "drift")
	end
	v600:add(11, p592, 0.89, p593, p594, 302, 287, 0, 0, -174, 1.54, 17, 0.97, 0, "drift")
	local v605 = v600.v.reducedLayers and 3 or 5
	for v606 = -1, 1, 2 do
		for v607 = 1, v605 do
			local v608 = v607 / v605
			local v609 = p593 - p597 * (193 - v608 * 164)
			local v610 = p594 + v606 * (27 + 114 * v608) - 49
			local v611 = p596 - v610
			local v612 = p595 - v609
			local v613 = math.atan2(v611, v612)
			local v614 = math.deg(v613)
			local v615 = p592 + v607 * 0.011
			local v616 = p592 + (v606 < 0 and 0.115 or 0.358) + 0.044 * v608
			local v617 = p592 + p598.contacts[v606 < 0 and 1 or 2]
			local v618 = v606 * (v608 * 137 + 18)
			v600:add(13, v615, v616 - v615 + 0.04, v601, v602, 87, 53, v614, v609 - v601, v610 - v602, 1.86, 0, 1, 0)
			v600:add(8, v616 - 0.097, 0.22, v609, v610, 141, 91, 0, 0, 0, 0.36)
			v_u_565(v600, v616, v617 - v616 + 0.046 * v608, v609, v610, p595 + v608 * 39 * p597, p596 + v618 * 0.3, 191 + v608 * 45, -v618 * 0.37, v607 == 3)
			v600:add(3, v617 + 0.036 * v608, 0.23, p595 + v608 * 39 * p597, p596 + v618 * 0.32, 91, 83, 0, 18 * p597, 0, 1.12)
		end
	end
	for v619 = -1, 1, 2 do
		v600:add(1, p592 + 0.44, 0.29, v601 - 80 * p597, p594 + v619 * 132, 313, 104, p597 < 0 and 180 or 0, p597 * 121, -v619 * 144, 0.62, 0, 0.84, 0, "drift")
	end
	v600:add(8, p592 + 0.55, 0.24, p593 + 55 * p597, p594 - 12, 265, 204, 0, 0, 0, 0.24)
	v600:add(13, p592 + 0.47, 0.255, p593 - 90 * p597, p594 - 7, 154, 91, p597 < 0 and 180 or 0, 132 * p597, 0, 2.3, 0, 1, 0)
	v_u_565(v600, p592 + 0.675, 0.265, p593 + 28 * p597, p594 - 13, p595, p596, 461, 0, true)
	local v620 = p592 + 0.783
	local v621 = (p593 + p595) * 0.5
	local v622 = p594 - 4
	local v623 = p595 - p593
	v600:add(1, v620, 0.38, v621, v622, math.abs(v623) * 1.24, 158, p597 < 0 and 180 or 0, 101 * p597, 0, 0.94, 0, 0.97, 0)
end
local function v_u_640(p625, p626, p627, p628, p629) -- name: redImpact
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_20, (copy) v_u_16, (copy) v_u_17
	if not p625.feathers then
		local v630 = v_u_19.new(p625.v)
		v630.sheet = "rbxassetid://71421561449639"
		v630.behind = true
		v_u_325(v630.sheet)
		p625.feathers = v630
	end
	local v631 = p625.feathers
	local v632, v633 = p625.v:Point(p627)
	local v634 = p626.side == 1 and 1 or -1
	v631:add(3, p628, 0.36, v632, v633, 188, 184, 0, 0, 0, 1.37)
	if p629 then
		v631:add(7, p628, 0.52, v632, v633, 527, 418, 0, 0, 0, 1.48, 0, 0.95, 0, nil, 0, v_u_20)
		v631:add(10, p628 - 0.04, 0.33, v632, v633, 913, 182, 0, 0, 0, 1.2)
		v631:add(14, p628, 0.19, v632, v633, 248, 456, -9, 0, 0, 0.57)
		v631:add(5, p628, 0.61, v632, v633, 196, 306, 12, 27 * v634, -9, 1.38, 25, 0.97, 0, "gate")
		for v635 = -2, 2 do
			v631:add(2, p628 + math.abs(v635) * 0.017, 0.46, v632, v633 + 16, 221, 100, v635 * 15 + 90, v635 * 66, v635 * 10 * v635 + -112, 1.66, -v635 * 6, 0.82, 0, "drift")
		end
		v631:add(4, p628, 0.55, v632, v633, 420, 368, 0, 0, 0, 1.21)
		v631:add(12, p628, 0.49, v632, v633 + 55, 247, 78, 0, 0, 0, 2.1)
		v631:add(-1, p628, 0.38, v632, v633, 225, 182, 0, 0, 0, 1.54, 15)
		for v636 = 1, 18 do
			local v637 = v636 * 2.4
			local v638 = v_u_16(v637) * 213
			local v639 = v_u_17(v637) * 143
			v631:add(-1, p628 + v636 % 4 * 0.013, v636 % 6 * 0.036 + 0.37, v632, v633, v636 % 3 * 15 + 45, 22, math.deg(v637), v638, v639, 0.16, 26, 0.98, 4, "drift")
		end
	else
		if p628 - (v631.seen[p626.id] or -1) > 0.08 then
			v631:add(5, p628, 0.33, v632, v633, 105, 218, 0, 18 * v634, 0, 1.51, 27, 0.92, 3)
			v631:add(-1, p628, 0.28, v632, v633, 155, 122, 0, 21 * v634, -27, 1.42, 17, 0.96, 0)
		end
		v631.seen[p626.id] = p628
	end
end
local function v_u_660(p641, p642, p643, p644, p645) -- name: solarCast
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_16, (copy) v_u_17, (copy) v_u_624
	if not p641.solar then
		local v646 = v_u_19.new(p641.v)
		v646.sheet = "rbxassetid://74346171043864"
		v_u_325(v646.sheet)
		p641.solar = v646
	end
	local v647 = p641.solar
	local v648 = p641.v
	local v649, v650 = v648:Point(p642.id)
	local v651, v652 = p641.rain:anchor(p643)
	local v653 = v649 < v651 and 1 or -1
	if p642.awake then
		p641.rain:begin(p642, p643, p644, p645)
		if v648.c.p.settings.fx then
			local v654 = v652 - 144
			local v655 = v652 - math.clamp(v654, 175, 286)
			v647:add(12, p644, 1.34, v651 - 90 * v653, v655, 204, 160, 0, 0, -18, 1.57, 48, 0.93, 2, "gate")
			v647:add(5, p644, 1.34, v651 - 90 * v653, v655, 243, 182, 0, 0, -18, 1.75, -75, 1, 3, "gate")
			for v656 = 0, 7 do
				local v657 = v656 * 3.141592653589793 / 4
				local v658 = v_u_16(v657) * 227
				local v659 = v_u_17(v657) * 102
				v647:add(8, p644 + v656 * 0.025, 0.75, v651 - 90 * v653 + v658, v655 + v659, 53, 53, 0, -v658 * 0.87, -v659 * 0.87, 0.46, 100, 1, 5, "drift")
			end
		end
	else
		if v648.c.p.settings.fx then
			v_u_624(p641, p642, p644, v649, v650, v651, v652, v653, p645)
		end
		return
	end
end
local function v_u_675(p661, p662, p663, p664, p665) -- name: solarHit
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_16, (copy) v_u_17, (copy) v_u_640
	if not p661.solar then
		local v666 = v_u_19.new(p661.v)
		v666.sheet = "rbxassetid://74346171043864"
		v_u_325(v666.sheet)
		p661.solar = v666
	end
	local v667 = p661.solar
	local v668 = p661.v
	local v669, v670 = v668:Point(p663)
	if p662.awake then
		p661.rain:contact(p662, p663, p664, p665)
		if p665 and v668.c.p.settings.fx then
			v667:add(5, p664, 0.49, v669, v670, 238, 214, 0, 0, 0, 1.91, 127)
			for v671 = 1, 10 do
				local v672 = v671 * 2.4
				local v673 = v_u_16(v672) * 182
				local v674 = v_u_17(v672) * 135
				v667:add(-1, p664 + 0.04, 0.46, v669, v670, 40, 47, 0, v673, v674, 0.15, 85, 0.87, 5, "drift")
			end
		end
	elseif v668.c.p.settings.fx then
		v_u_640(p661, p662, p663, p664, p665)
	end
end
local function v_u_686(p676, p677, p678, p679, p680, p681) -- name: prismScatter
	-- upvalues: (copy) v_u_16, (copy) v_u_17
	if p676.v.reducedLayers then
		local v682 = p680 * 0.5
		p680 = math.ceil(v682)
	end
	for v683 = 1, p680 do
		local v684 = v683 * 2.4
		local v685 = p681 * (v683 % 5 * 0.14 + 0.5)
		p676:add(9, p677 + v683 % 4 * 0.017, v683 % 6 * 0.05 + 0.38, p678, p679, v683 % 4 * 4 + 16, v683 % 3 * 7 + 24, v684 * 57, v685 * v_u_16(v684), v685 * v_u_17(v684) * 0.68 + 51, 0.23, v683 * 137 % 360, 0.99, 5, "drift", 47)
	end
end
local function v_u_713(p687, p688, p689, p690, p691) -- name: aeonCast
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_16, (copy) v_u_17, (copy) v_u_181
	local v692 = p687.v
	if not p687.aeon then
		local v693 = v_u_19.new(p687.v)
		v693.sheet = "rbxassetid://92619847886553"
		v_u_325(v693.sheet)
		p687.aeon = v693
	end
	local v694 = p687.aeon
	local v695, v696 = v692:Point(p688.id)
	local v697, v698 = v692:Point(p689)
	local v699 = v695 < v697 and 1 or -1
	if p688.awake then
		p687.dial:begin(p688, p689, p690, p691)
		if v692.c.p.settings.fx then
			local v700 = v697 - v699 * 117
			local v701 = v698 - 114
			v694:add(12, p690, 0.42, v700, v701, 143, 172, 0, 0, 0, 0.43, -180, 0.99, 5, "gate")
			for v702 = 0, 11 do
				local v703 = v702 * 3.141592653589793 / 6
				local v704 = v_u_16(v703) * 236
				local v705 = v_u_17(v703) * 236
				v694:add(9, p690 + v702 * 0.016, 0.65, v700 + v704, v701 + v705, 32, 53, v702 * 30, -v704 * 0.4, -v705 * 0.4, 0.58, -130, 0.85, 4, "drift")
			end
			v694:add(11, p690 + 0.15, 1.15, v700, v701, 324, 324, 0, 0, 0, 1.48, -120, 0.98, 4, "gate")
		end
	else
		v694.seen[p688.id] = nil
		if v692.c.p.settings.fx then
			v694:add(7, p690, 0.97, v697, v698 - 42, 664, 565, 0, 0, 0, 1.27, 0, 0.83, 1, "gate", 0, v_u_181)
			v694:add(3, p690, 0.35, v695, v696, 187, 171, 0, 0, 0, 0.31, -146)
			local v706 = p690 + 0.08
			local v707 = (v697 + v695) / 2
			local v708 = v697 - v695
			v694:add(6, v706, 0.35, v707, v696, math.abs(v708), 167, 0, 0, 0, 1, 0, 0.95)
			v694:add(1, p690 + 0.055, 0.76, v697, v698 - 41, 413, 238, 89, 0, 0, 1.27, 0, 0.91, 3)
			for v709 = -1, 1, 2 do
				for v710 = 1, 4 do
					local v711 = (v710 - 2.5) * 79
					v694:add(9, p690 + v710 * 0.042, 0.51, v697 + v709 * (124 - v710 * 12), v698 - 38 + v711, 42, 76, v709 * 34, -v709 * 90, -v711 * 0.43, 0.25, v709 * 148, 0.93, 4, "drift")
				end
				local v712 = v709 < 0 and 0.43 or 0.65
				v694:add(0, p690 + v712 - 0.222, 0.36, v697 - 56 * v699, v698 - v709 * 31, 310, 252, v709 * 92 + (v699 < 0 and 180 or 0), 95 * v699, v709 * 38, 1.51, v709 * -138, 1, 5)
				v694:add(10, p690 + v712 - 0.07, 0.246, v697, v698, 572, 92, -v709 * 42 * v699, 0, 0, 1.16)
			end
		end
	end
end
local function v_u_726(p714, p715, p716, p717, p718) -- name: aeonContact
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_686
	local v719 = p714.v
	if not p714.aeon then
		local v720 = v_u_19.new(p714.v)
		v720.sheet = "rbxassetid://92619847886553"
		v_u_325(v720.sheet)
		p714.aeon = v720
	end
	local v721 = p714.aeon
	if p715.awake then
		return p714.dial:contact(p715, p716, p717, p718)
	elseif v719.c.p.settings.fx and p717 - (v721.seen[p715.id] or -100) >= 0.07 then
		v721.seen[p715.id] = p717
		local v722, v723 = v719:Point(p716)
		local v724 = p715.side == 1 and 1 or -1
		local v725 = p718 and -42 * v724 or 42 * v724
		v721:add(1, p717 - 0.044, 0.33, v722, v723, 490, 98, v725, 0, 0, 1.22)
		v721:add(8, p717, 0.21, v722, v723, 277, 143, v725, 0, 0, 0.38)
		if p718 then
			v721:add(1, p717 - 0.032, 0.34, v722, v723, 468, 91, -v725, 0, 0, 1.22)
			v721:add(4, p717, 0.51, v722, v723, 318, 288, 0, 0, 0, 1.45, 38)
			v721:add(3, p717, 0.48, v722, v723 + 43, 291, 81, 0, 0, 0, 1.81, 37)
			v_u_686(v721, p717, v722, v723, 17, 204)
		else
			v721:add(2, p717, 0.26, v722, v723, 206, 185)
		end
	else
		return
	end
end
local function v_u_745(p727, p728, p729, p730, p731, p732, p733, p734) -- name: scatter
	-- upvalues: (copy) v_u_16, (copy) v_u_17
	if p727.v.reducedLayers then
		local v735 = p732 * 0.48
		p732 = math.ceil(v735)
	end
	for v736 = 1, p732 do
		local v737 = p734 + v736 * 2.4
		local v738 = v_u_16(v737) * p731
		local v739 = v_u_17(v736 * 39.7)
		local v740 = v738 * (math.abs(v739) * 0.4 + 0.58)
		local v741 = v_u_17(v737) * p731 * 0.6
		local v742 = v736 * 11 % 19 + 12
		local v743 = p728 + v736 % 6 * 0.011
		local v744 = v_u_16(v737)
		p727:add(-1, v743, p733 * (math.abs(v744) * 0.34 + 0.69), p729 + v740 * 0.12, p730 + v741 * 0.12, v742, v742 * 0.88, v736 * 47, v740, v741, 0.6, v736 % 2 == 1 and 120 or -105, 1, 5, "drift", 0, Color3.fromRGB(255, 205, 246))
	end
end
local function v_u_753(p746, p747, p748, p749, p750, p751, p752) -- name: arc
	p746:add(0, p747 - 0.058, 0.285, p748, p749, p750, p750 * 0.71, p751 - p752 * 36, 0, 0, 1.23, 67 * p752, 1, 4)
	p746:add(13, p747 - 0.023, 0.245, p748, p749, p750 * 1.52, 76, p751, 0, 0, 1.05, 0, 0.98, 6)
	p746:add(8, p747, 0.21, p748, p749, 188, 81, -p751, 0, 0, 0.57, 0, 1, 6)
	p746:add(14, p747, 0.29, p748, p749, 147, 114, p751, 0, 0, 1.47, 9, 0.81, 5)
end
local function v_u_767(p754, p755, p756, p757, p758, p759, p760, p761, p762) -- name: petalWind
	local v763 = p758 - p756
	local v764 = p759 - p757
	local v765 = math.atan2(v764, v763)
	local v766 = math.deg(v765)
	p754:add(4, p755, p762, p756, p757, p761, p761 * 0.58, v766, v763, v764, 1.2, 0, 0.99, 3, "drift", p760)
	p754:add(13, p755, p762, p756, p757, p761 * 0.86, p761 * 0.42, v766, v763, v764, 0.79, 0, 0.93, 5, "drift", p760)
end
local v_u_768 = Color3.fromRGB(56, 85, 241)
local v_u_769 = Color3.fromRGB(5, 4, 26)
local function v_u_788(p770, p771, p772, p773, p774, p775, p776, p777, p778) -- name: spiritSword
	-- upvalues: (copy) v_u_768
	local v779 = p775 - p773
	local v780 = p776 - p774
	local v781 = math.atan2(v780, v779)
	local v782 = math.deg(v781)
	local v783 = v779 * v779 + v780 * v780
	local v784 = math.sqrt(v783)
	local v785 = math.max(1, v784)
	local v786 = 1 - 0.35 * p777 / v785
	local v787 = math.clamp(v786, 0.46, 1)
	p770:add(15, p771, p772, p773, p774, p777, p777 * 0.54, v782, v779 * v787, v780 * v787, 1.13, 0, 1, 5, "flight", p778)
	if not p770.v.reducedLayers then
		p770:add(22, p771, p772, p773, p774, p777 * 1.67, p777 * 0.61, v782, v779 * v787, v780 * v787, 0.9, 0, 0.87, 2, "flight", p778, v_u_768)
	end
end
local function v_u_796(p789, p790, p791, p792, p793, p794, p795) -- name: blueCut
	p789:add(21, p790 - 0.046, 0.285, p791, p792, p793, p793 * 0.74, p794 - 60 * p795, 0, 0, 1.19, 99 * p795, 0.97, 4)
	p789:add(28, p790, 0.223, p791, p792, p793 * 1.49, 87, p794, 0, 0, 1.06, 0, 1, 5)
	p789:add(23, p790, 0.216, p791, p792, 205, 96, -p794, 0, 0, 0.35, 0, 1, 6)
end
local function v_u_812(p797, p798, p799, p800, p801, _, p802, p803) -- name: windSkill
	-- upvalues: (copy) v_u_16, (copy) v_u_17, (copy) v_u_788, (copy) v_u_796
	if p797.v.c.p.settings.fx then
		local v804 = p801 < p802 and 1 or -1
		for v805 = -1, 1 do
			local v806 = v805 * 1.14
			local v807 = p802 - v804 * 249 * v_u_16(v806)
			local v808 = p803 - v_u_17(v806) * 150 - 44
			v_u_788(p798, p800, v805 * 0.048 + 0.226, v807, v808, p802, p803, 159, 0)
			p798:add(23, p800, 0.16, v807, v808, 95, 62, v805 * 28, 0, 0, 0.48)
		end
		p798:add(17, p800, 0.43, p802, p803 + 47, 271, 74, 0, 0, 0, 0.46, 0, 0.86, 3, "gate")
		for _, v809 in pairs(p797.v.unitMap) do
			if v809.side == p799.side or (v809.hp or 0) <= 0 then
				continue
			end
			local v810, v811 = p797.v:Point(v809.id)
			p798:add(20, p800 + 0.13, 0.42, v810, v811, 193, 146, 0, 0, -46, 1.35, 28, 0.96, 4)
			p798:add(29, p800 + 0.19, 0.29, v810, v811, 119, 129, 33, 0, 0, 1.58, 2, 1, 4)
		end
		v_u_796(p798, p800 + 0.206, p802, p803, 241, -34 * v804, -v804)
		p798:add(1, p800 + 0.238, 0.3, p802, p803, 336, 85, 33 * v804)
	end
end
local function v_u_853(p_u_813, p_u_814, p_u_815, p816, p817, p818, p819, p820, p821, p822) -- name: blossomDomain
	-- upvalues: (copy) v_u_769, (copy) v_u_768, (copy) v_u_788
	local v_u_823 = p_u_813.v
	local v_u_824 = p_u_813.casts[p_u_815.id]
	v_u_824.home = p816
	v_u_824.points = {}
	if not v_u_823.c.p.settings.fx then
		return
	end
	local v825 = (p821 + p819) * 0.5
	local _ = p819 < p821
	local v826 = math.min(p820, p822) - 211
	local v827 = math.clamp(v826, 158, 269)
	local v828 = p818.last
	p_u_814:add(22, p817, v828 + 0.61, v825, v827 + 138, 1740, 956, 0, 0, 0, 1.16, 0, 0.99, 1, "gate", 0, v_u_769)
	p_u_814:add(22, p817, v828 + 0.5, v825, v827 + 21, 956, 560, 0, 0, 0, 1.23, 0, 0.68, 1, "gate", 0, v_u_768)
	p_u_814:add(24, p817, v828 + 0.41, v825, v827 + 58, 175, 175, 0, 0, -68, 1.39, 0, 1, 2, "gate")
	p_u_814:add(25, p817, v828 + 0.35, v825, v827 + 38, 212, 212, -37, 0, -54, 1.43, 58, 0.91, 2, "gate")
	for v829 = -1, 1, 2 do
		p_u_814:add(2, p817 + 0.012, v828 + 0.49, v825 + v829 * 263, v827 + 94, 397, 347, v829 == 1 and -102 or 2, v829 * 26, -49, 1.17, v829 * -6, 0.93, 2, "twig")
		p_u_814:add(26, p817, v828 + 0.31, v825 + v829 * 143, v827 + 51, 344, 137, 0, v829 * 104, -16, 1.13, 0, 0.75, 3, "gate")
		p_u_814:add(20, p817 + 0.03, v828 + 0.39, v825 + v829 * 218, v827 + 39, 499, 246, v829 * 12, v829 * 63, 162, 1.08, v829 * -15, 0.94, 3, "drift", 36)
	end
	p_u_814:add(17, p817, v828 + 0.58, v825, p822 + 48, 332, 93, 0, 0, 0, 2.85, 0, 0.91, 2, "gate")
	p_u_814:add(17, p817 + 0.04, 0.72, p819, p820 - 23, 218, 212, 0, 0, -16, 1.31, -42, 0.89, 3, "gate")
	p_u_814:add(23, p817 + 0.06, 0.34, p819, p820 - 16, 256, 103, -13)
	local v830 = p817 + 0.227
	local v831 = (p820 + p822) * 0.5
	local v832 = p821 - p819
	local v833 = math.abs(v832) + 134
	local v834 = p822 - p820
	local v835 = p821 - p819
	local v836 = math.atan2(v834, v835)
	p_u_814:add(16, v830, 0.325, v825, v831, v833, 136, (math.deg(v836)))
	for v837, v838 in ipairs(p818.contacts) do
		if v837 == 7 then
			break
		end
		local v_u_839 = v837 % 2 == 1 and -1 or 1
		local v840 = v837 / 2
		local v841 = math.ceil(v840)
		local v_u_842 = p821 + v_u_839 * ({ 199, 268, 111 })[v841]
		local v_u_843 = p822 - ({ 141, 35, 222 })[v841]
		local v844 = p822 - v_u_843
		local v845 = p821 - v_u_842
		local v846 = math.atan2(v844, v845)
		local v847 = math.deg(v846)
		local v848 = 0.025 * v837
		local v849 = v838 - 0.19 - v848
		p_u_814:add(15, p817 + v848, v849 + 0.025, v_u_842, v_u_843 + 47, 157, 91, v847, 0, -47, 1.12, 0, 0.98, 4, "gate")
		p_u_814:add(23, p817 + v848, 0.28, v_u_842, v_u_843, 101, 93, v847)
		v_u_824.points[v837] = { v_u_842, v_u_843 }
		local v_u_850 = p817 + v838 - 0.19
		v_u_823:Schedule(v_u_850, function()
			-- upvalues: (copy) p_u_813, (copy) p_u_815, (copy) v_u_824, (copy) v_u_823, (copy) v_u_850, (ref) v_u_788, (copy) p_u_814, (copy) v_u_842, (copy) v_u_843, (copy) v_u_839
			if p_u_813.casts[p_u_815.id] == v_u_824 and (not v_u_824.done and (v_u_823.c.p.settings.fx and v_u_823.clock <= v_u_850 + 0.205)) then
				local v851, v852 = v_u_823:Point(v_u_824.home)
				v_u_788(p_u_814, v_u_850, 0.222, v_u_842, v_u_843, v851, v852, 177, v_u_839 * 16)
			end
		end)
	end
end
local function v_u_880(p854, p855, p856, p857, p858, p859, p860, p861) -- name: domainHit
	-- upvalues: (copy) v_u_769, (copy) v_u_768, (copy) v_u_745
	if p861 then
		local v862 = (p857 + p856.x) * 0.5
		p855:add(22, p859, 0.56, p857, p858 - 72, 593, 708, 0, 0, 0, 1.2, 0, 0.85, 2, "gate", 0, v_u_768)
		p855:add(16, p859 - 0.04, 0.49, p857, p858 - 142, 594, 254, 90, 0, 0, 1.19, 0, 1, 5)
		p855:add(19, p859, 0.62, p857, p858, 212, 207, 0, 0, -35, 2.36, 43, 0.93, 4)
		p855:add(23, p859, 0.369, p857, p858, 489, 251, 0, 0, 0, 0.56, 0, 1, 6)
		local v863 = p859 + 0.022
		local v864 = p858 + 12
		local v865 = p856.x - p857
		p855:add(1, v863, 0.43, v862, v864, math.abs(v865) + 582, 138, 0, 0, 0, 1.18, 0, 0.97, 5)
		p855:add(17, p859, 0.6, p857, p858 + 49, 255, 85, 0, 0, 0, 2.95, 0, 0.95, 2)
		for v866 = -1, 1, 2 do
			p855:add(20, p859 + 0.01, 0.82, p857, p858, 344, 258, 0, v866 * 323, -107, 1.46, v866 * 42, 1, 5, "drift", 94)
			p855:add(21, p859 + 0.052, 0.487, p857, p858, 423, 225, v866 * 85, v866 * 86, 0, 1.43, v866 * 119, 1, 4)
		end
		for _, v867 in pairs(p854.v.unitMap) do
			if v867.side == p856.side or (v867.id == p856.victim or (v867.hp or 0) <= 0) then
				continue
			end
			local v868, v869 = p854.v:Point(v867.id)
			p855:add(16, p859, 0.33, v868, v869 - 64, 328, 121, 90)
			p855:add(19, p859, 0.5, v868, v869, 141, 136, 0, 0, 0, 1.47, 46, 0.94, 4)
		end
		v_u_745(p855, p859, p857, p858, 291, 13, 1.2, 0.7)
		p855:add(20, p859 + 0.19, 0.82, p857, p858, 367, 131, 0, p856.x - p857, p856.y - p858, 0.75, 0, 1, 4, "drift", 81)
		p855:add(17, p859 + 0.213, 0.57, p856.x, p856.y + 55, 182, 52, 0, 0, 0, 1.35)
	else
		local v870 = p856.points[p860] or { p857 - 160, p858 - 44 }
		local v871 = p857 - v870[1]
		local v872 = p858 - v870[2]
		local v873 = math.atan2(v872, v871)
		local v874 = math.deg(v873)
		local v875 = p860 % 2 == 1 and -1 or 1
		local v876 = p859 - 0.027
		local v877 = (p857 + v870[1]) * 0.5
		local v878 = (p858 + v870[2]) * 0.5
		local v879 = v871 * v871 + v872 * v872
		p855:add(16, v876, 0.243, v877, v878, math.sqrt(v879) + 146, 89, v874, 0, 0, 1.11, 0, 0.94, 5)
		p855:add(23, p859, 0.21, p857, p858, 205, 143, v874, 0, 0, 0.59, 0, 1, 6)
		p855:add(29, p859, 0.26, p857, p858, 162, 157, 0, 0, 0, 1.54, 9, 1, 4)
		if v875 == 1 then
			p855:add(0, p859 - 0.02, 0.32, p857, p858, 245, 187, v874, 0, 0, 1.25, 69, 1, 4)
			p855:add(20, p859, 0.48, p857, p858, 179, 149, 9, 7, -34, 1.34, 35, 0.96, 3)
		end
		if p860 == 6 then
			p855:add(18, p859, 0.421, p857, p858, 394, 394, 0, 0, 0, 0.16, 88, 0.89, 4)
			p855:add(22, p859, 0.36, p857, p858, 281, 241, 0, 0, 0, 0.14, 0, 0.99, 3, "gate", 0, v_u_769)
		end
	end
end
local function v_u_901(p881, p882, p883, p884, p885) -- name: plumCast
	-- upvalues: (copy) v_u_19, (copy) v_u_853, (copy) v_u_319, (copy) v_u_318, (copy) v_u_745, (copy) v_u_767
	local v886
	if p881.spring then
		v886 = p881.spring
	else
		v886 = v_u_19.new(p881.v)
		v886.sheet = "rbxassetid://125371592516485"
		p881.spring = v886
	end
	local v887 = p881.v
	local v888, v889 = v887:Point(p882.id)
	local v890, v891 = v887:Point(p883)
	local v892 = v888 < v890 and 1 or -1
	p881.casts[p882.id] = {
		["count"] = 0,
		["stamp"] = -1,
		["at"] = nil,
		["x"] = nil,
		["y"] = nil,
		["side"] = nil,
		["at"] = p884,
		["x"] = v888,
		["y"] = v889,
		["side"] = p882.side
	}
	if p882.awake then
		return v_u_853(p881, v886, p882, p883, p884, p885, v888, v889, v890, v891)
	elseif v887.c.p.settings.fx then
		v886:add(7, p884, 1.83, (v888 + v890) * 0.5, v891 - 71, 1540, 946, 0, 0, 0, 1.14, 0, 0.88, 1, "gate", 0, v_u_319)
		v886:add(7, p884, 1.48, v888, v889 - 77, 465, 453, 0, -24, -28, 1.11, 0, 0.65, 1, "gate", 0, v_u_318)
		v886:add(2, p884, 1.49, v888 - 41 * v892, v889 - 74, 249, 226.59, v892 == 1 and -28 or 58, -23 * v892, -36, 1.13, -4, 0.93, 2, "twig")
		v886:add(3, p884, 0.68, v888, v889 + 54, 189, 43, 0, 0, 0, 1.58, 0, 0.94, 3, "gate")
		v886:add(8, p884 + 0.05, 0.34, v888 + 32 * v892, v889, 242, 72, -11 * v892, 0, 0, 1.07)
		v886:add(13, p884 + 0.065, 0.35, v888, v889 + 7, 429, 66, -8 * v892, 0, 0, 1.14)
		v_u_745(v886, p884, v888, v889 - 46, 167, 8, 1.08, 0)
		v_u_767(v886, p884 + 0.093, v888, v889, v890, v891, -83, 247, 0.31)
		v_u_767(v886, p884 + 0.093, v888, v889, v890, v891, 83, 247, 0.31)
		local v893 = v890 - v888
		local v894 = v891 - v889
		local v895 = p884 + 0.201
		local v896 = (v888 + v890) * 0.5
		local v897 = (v889 + v891) * 0.5
		local v898 = v893 * v893 + v894 * v894
		local v899 = math.sqrt(v898) + 156
		local v900 = math.atan2(v894, v893)
		v886:add(1, v895, 0.27, v896, v897, v899, 123, (math.deg(v900)))
	end
end
local v_u_902 = {
	-24,
	64,
	-52,
	18,
	-74,
	41
}
local function v_u_926(p903, p904, p905, p906, p907) -- name: plumContact
	-- upvalues: (copy) v_u_19, (copy) v_u_880, (copy) v_u_902, (copy) v_u_753, (copy) v_u_16, (copy) v_u_17, (copy) v_u_319, (copy) v_u_745, (copy) v_u_318, (copy) v_u_767
	local v908 = p903.casts[p904.id]
	if v908 and not v908.done then
		local v909
		if p903.spring then
			v909 = p903.spring
		else
			v909 = v_u_19.new(p903.v)
			v909.sheet = "rbxassetid://125371592516485"
			p903.spring = v909
		end
		local v910 = p903.v
		local v911, v912 = v910:Point(p905)
		if p906 - v908.stamp < 0.055 then
			if v908.victim ~= p905 and v910.c.p.settings.fx then
				v909:add(5, p906, 0.29, v911, v912, 160, 144, 7)
			end
			return
		else
			v908.stamp = p906
			v908.victim = p905
			v908.count = v908.count + 1
			local v913 = v908.count
			v908.done = p907
			if v910.c.p.settings.fx then
				if p904.awake then
					v908.home = p905
					return v_u_880(p903, v909, v908, v911, v912, p906, v913, p907)
				elseif p907 then
					v909:add(7, p906, 0.71, v911, v912, 702, 603, 0, 0, 0, 1.31, 0, 0.58, 1, "gate", 0, v_u_318)
					v909:add(3, p906 - 0.033, 0.58, v911, v912, 132, 132, -21, 0, 0, 3.3, 32, 0.63, 2)
					v909:add(5, p906, 0.42, v911, v912, 395, 335, 11, 0, 0, 1.42, 0, 1, 4)
					v909:add(1, p906 - 0.021, 0.42, v911, v912, 690.2499999999999, 172, -11, 0, 0, 1.2, 0, 1, 6)
					v909:add(8, p906, 0.34, v911, v912, 509, 244, -11, 0, 0, 0.61, 0, 0.93, 6)
					v909:add(0, p906 + 0.054, 0.44, v911, v912, 343.75, 140.25, -7, 0, 0, 1.27, 69, 1, 5)
					v_u_767(v909, p906 + 0.02, v911, v912, v911 + -282, v912 - -64, 61, 231, 0.54)
					v_u_767(v909, p906 + 0.02, v911, v912, v911 + 282, v912 - 64, 61, 231, 0.54)
					v_u_745(v909, p906, v911, v912, 242, 14, 1.21, 0.5)
					local v914 = v908.x - v911
					local v915 = v908.y - v912
					local v916 = v914 > 0 and 1 or -1
					v909:add(4, p906 + 0.225, 0.535, v911, v912, 329, 133, v916 == 1 and 0 or 180, v914, v915, 0.64, 0, 0.9, 3, "drift", 81)
					for v917 = 1, v910.reducedLayers and 5 or 13 do
						local v918 = v917 / 14
						v909:add(v917 % 5 == 1 and 9 or 12, p906 + 0.19 + v918 * 0.37, 1.04, v911 + v914 * v918, v912 + v915 * v918 - v_u_17(3.141592653589793 * v918) * 54, 27, 24, v917 * 38, v916 * 95, 95, 0.37, v917 % 2 == 1 and 192 or -125, 0.96, 4, "drift", v_u_17(v917 * 2.4) * 41 + 33)
					end
					v909:add(8, p906 + 0.52, 0.38, v908.x, v908.y + 11, 191, 65, -7, 0, 0, 0.52, 0, 1, 5)
					v909:add(10, p906, 0.8, v911, v912, 207, 197, 0, 0, -26, 1.93, 42, 0.84, 4)
				else
					local v919 = v_u_902[(v913 - 1) % 6 + 1]
					local v920 = v913 % 2 == 1 and 1 or -1
					v_u_753(v909, p906, v911, v912, 214.5, v919, v920)
					local v921 = v_u_16((math.rad(v919))) * v920
					local v922 = v_u_17((math.rad(v919))) * v920
					v909:add(8, p906, 0.196, v911 + v921 * 84, v912 + v922 * 84, 109, 78, v919, 68 * v921, 68 * v922, 0.53, 0, 0.96, 6, "drift", 0, Color3.fromRGB(255, 217, 117))
					if v913 == 1 then
						v909:add(7, p906, 0.92, v911, v912 - 24, 601, 503, 0, 0, 0, 1.25, 0, 0.83, 1, "gate", 0, v_u_319)
						v909:add(6, p906, 0.68, v911, v912, 236.5, 236.5, -62, 0, 0, 1.26, 102, 0.45, 2, "gate")
						v909:add(10, p906, 0.89, v911, v912, 275, 275, 40, 0, 0, 1.18, 31, 0.69, 3, "gate")
					end
					local v923 = 6.283185307179586 * (v913 - 1) / 5 - 1.5707963267948966
					if v913 <= 5 then
						local v924 = v911 + v_u_16(v923) * 129
						local v925 = v912 + v_u_17(v923) * 109
						v909:add(9, p906, 1.13 - v913 * 0.117, v924, v925, 25, 25, v919, 0, 0, 1.36, 49, 0.92, 4, "gate")
						v909:add(8, p906, 0.252, v924, v925, 81, 55, v919)
						v909:add(4, p906, 0.34, v924, v925, 151, 74, math.deg(v923) + 180, v911 - v924, v912 - v925, 0.78, 0, 0.88, 4, "flight", v920 * 43)
					else
						v909:add(3, p906 - 0.04, 0.49, v911, v912, 338.25, 338.25, 0, 0, 0, 0.36, 34, 0.98, 3, "gate")
					end
					v_u_745(v909, p906, v911, v912, 156, 3, 0.59, v919)
				end
			else
				return
			end
		end
	else
		return
	end
end
function v_u_8.new(p927) -- name: new
	-- upvalues: (ref) v_u_306, (copy) v_u_18, (copy) v_u_179, (copy) v_u_19, (copy) v_u_8
	if not v_u_306 and game:GetService("RunService"):IsClient() then
		v_u_306 = true
		task.defer(function()
			-- upvalues: (ref) v_u_18, (ref) v_u_306
			local function v928()
				-- upvalues: (ref) v_u_18
				game:GetService("ContentProvider"):PreloadAsync(v_u_18)
			end
			if not pcall(v928) then
				v_u_306 = false
			end
		end)
	end
	local v929 = {
		["v"] = nil,
		["view"] = nil,
		["dial"] = nil,
		["rain"] = nil,
		["live"] = nil,
		["pool"] = nil,
		["casts"] = nil,
		["enemyAt"] = nil,
		["last"] = nil,
		["made"] = 0,
		["v"] = p927,
		["view"] = p927,
		["dial"] = v_u_179.new(p927),
		["rain"] = v_u_19.new(p927),
		["live"] = {},
		["pool"] = {},
		["casts"] = {},
		["enemyAt"] = {},
		["last"] = {}
	}
	local v930 = v_u_8
	return setmetatable(v929, v930)
end
local v_u_931 = Color3.fromRGB(9, 4, 24)
local _ = { Color3.fromHex("ff8022"), Color3.fromHex("fffbb8") }
local v_u_932 = { Color3.fromHex("317afa"), Color3.fromHex("bfffff") }
local v_u_933 = { Color3.fromHex("00ad6e"), Color3.fromHex("a0ffba") }
local v_u_934 = { Color3.fromHex("ef095a"), Color3.fromHex("ffd2ef") }
local _ = { Color3.fromHex("5114db"), Color3.fromHex("d6adff") }
local v_u_935 = { Color3.fromHex("ff230a"), Color3.fromHex("ffcd41") }
local function v_u_1049(p_u_936, p937, p_u_938, p_u_939) -- name: phase
	-- upvalues: (copy) v_u_18, (copy) v_u_14, (copy) v_u_16, (copy) v_u_17, (copy) v_u_316
	local v_u_940 = p_u_936.v.reducedLayers
	local v_u_941 = p937[1]
	local v_u_942 = p937[2]
	local function v_u_965(p943, p944, p945, p946, p947, p948, p949, p950, p951, p952, p953, p954, p955, p956, p957, p958, p959) -- name: add
		-- upvalues: (copy) p_u_936, (copy) v_u_940, (ref) v_u_18, (copy) p_u_939, (copy) p_u_938
		if p_u_936.v.c.p.settings.fx then
			local v960 = p_u_936.live
			if (v_u_940 and 78 or 158) > #v960 then
				local v961 = table.remove(p_u_936.pool)
				if not v961 then
					local v962 = Instance.new("ImageLabel")
					v962.Name = "Orbit"
					v962.BackgroundTransparency = 1
					v962.Visible = false
					v962.AnchorPoint = Vector2.new(0.5, 0.5)
					v962.ImageRectSize = Vector2.new(126, 126)
					v962.ResampleMode = Enum.ResamplerMode.Pixelated
					local v963 = p_u_936
					v963.made = v963.made + 1
					v961 = {
						["im"] = v962
					}
				end
				local v964 = v961.im
				v964.Parent = p959 == 0 and p_u_936.v.ground or p_u_936.v.effects
				if p957 == "fall" and (p944.R > p944.G * 1.18 and p944.R > p944.B * 1.04) then
					p944 = Color3.fromRGB(255, 224, 133)
					p943 = 24
					p958 = 0
				end
				v964.Image = v_u_18[6]
				v964.ImageColor3 = p944
				v964.ZIndex = p959 or 3
				v961.hunterInk = not p_u_939
				v961.tile = p943
				v961.at = p_u_938 + p945
				v961.d = math.max(0.065, p946)
				v961.x = p947
				v961.y = p948
				v961.w = p949
				v961.h = p950
				v961.r = p951 or 0
				v961.dx = p955 or 0
				v961.dy = p956 or 0
				v961.spin = p952 or 0
				v961.scale = p953 or 1
				v961.curve = p957
				v961.alpha = p954 or 1
				v961.bend = p958 or 0
				v961.frame = -1
				v960[#v960 + 1] = v961
			end
		else
			return
		end
	end
	local function v_u_982(p966, p967, p968, p969, p970, p971, p972, p973) -- name: line
		-- upvalues: (copy) v_u_965, (copy) v_u_941, (copy) v_u_942, (copy) v_u_940, (ref) v_u_14
		local v974 = (p969 - p967) ^ 2 + (p970 - p968) ^ 2
		local v975 = math.sqrt(v974)
		local v976 = p970 - p968
		local v977 = p969 - p967
		local v978 = math.atan2(v976, v977)
		local v979 = math.deg(v978)
		local v980 = (p967 + p969) * 0.5
		local v981 = (p968 + p970) * 0.5
		v_u_965(0, v_u_941, p966, p972, v980, v981, v975 * 1.5, p971 * 3, v979, 0, 0.86, 0.9)
		v_u_965(p973 or 2, v_u_941, p966, p972, v980, v981, v975 * 1.27, p971, v979, 0, 0.84, 0.99)
		v_u_965(p973 or 2, v_u_942, p966 + 0.015, p972 * 0.83, v980, v981, v975 * 1.17, p971 * 0.58, v979, 0, 0.78, 1)
		if not v_u_940 then
			v_u_965(2, v_u_14, p966 + 0.02, p972 * 0.64, v980, v981, v975 * 1.15, p971 * 0.25, v979, 0, 0.62, 1)
		end
	end
	return v_u_965, function(p983, p984, p985, p986, p987, p988, p989) -- name: halo
		-- upvalues: (copy) v_u_965, (copy) v_u_941
		v_u_965(0, p989 or v_u_941, p983, p988 or 0.44, p984, p985, p986, p987, 0, 0, 1.3, 0.84, 0, 0, "soft", 0, 1)
	end, function(p990, p991, p992, p993, p994) -- name: star
		-- upvalues: (copy) v_u_965, (copy) v_u_941, (ref) v_u_14, (copy) v_u_942
		v_u_965(0, v_u_941, p990, 0.29, p991, p992, p993, p993 * 0.72, 0, 0, 1.3, 0.84, 0, 0, "soft", 0, 1)
		v_u_965(1, v_u_14, p990, 0.28, p991, p992, p993, p993 * 0.43, p994 or 0, 0, 0.12, 1, 0, 0, nil, 0, 6)
		v_u_965(24, v_u_942, p990, 0.34, p991, p992, p993 * 0.52, p993 * 0.55, p994 or 0, 18, 0.34, 0.95, 0, 0, nil, 0, 5)
	end, v_u_982, function(p995, p996, p997, p998, p999, p1000, p1001, p1002, p1003, p1004, p1005) -- name: fly
		-- upvalues: (copy) v_u_965, (copy) v_u_941, (copy) v_u_942, (copy) v_u_940
		local v1006 = p1001 - p999
		local v1007 = p1000 - p998
		local v1008 = math.atan2(v1006, v1007)
		local v1009 = math.deg(v1008)
		v_u_965(p995, v_u_941, p996, p997, p998, p999, p1002, p1003, v1009, p1005, 1.18, 0.96, p1000 - p998, p1001 - p999, "flight", p1004)
		v_u_965(p995, v_u_942, p996, p997, p998, p999, p1002 * 0.84, p1003 * 0.63, v1009, p1005, 1.2, 1, p1000 - p998, p1001 - p999, "flight", p1004, 4)
		if not v_u_940 then
			v_u_965(0, v_u_941, p996, p997, p998, p999, p1002 * 1.51, p1003 * 1.78, v1009, p1005, 1, 0.91, p1000 - p998, p1001 - p999, "flight", p1004, 2)
		end
	end, function(p1010, p1011, p1012, p1013, p1014, p1015, p1016, p1017, p1018) -- name: ring
		-- upvalues: (copy) v_u_965, (copy) v_u_941, (copy) v_u_942
		v_u_965(0, v_u_941, p1011, p1012 or 0.44, p1013, p1014, p1015 * 1.32, p1016 * 1.66, 0, 0, 1.3, 0.84, 0, 0, "soft", 0, 1)
		v_u_965(p1010, v_u_941, p1011, p1012, p1013, p1014, p1015, p1016, 0, p1017, p1018, 0.98, 0, 0, "open")
		v_u_965(p1010, v_u_942, p1011 + 0.04, p1012, p1013, p1014, p1015 * 0.86, p1016 * 0.86, 0, p1017, p1018, 1, 0, 0, "open")
	end, function(p1019, p1020, p1021, p1022, p1023, p1024) -- name: cut
		-- upvalues: (ref) v_u_16, (ref) v_u_17, (copy) v_u_965, (copy) v_u_941, (copy) v_u_942, (copy) v_u_982
		local v1025 = math.rad(p1023)
		local v1026 = v_u_16(v1025) * p1022 * 0.67
		local v1027 = v_u_17(v1025) * p1022 * 0.67
		v_u_965(56, v_u_941, p1019 - 0.053, 0.38, p1020, p1021, p1022, p1022 * 0.76, p1023 - 80 * p1024, 155 * p1024, 1.31, 0.92)
		v_u_965(3, v_u_942, p1019 - 0.038, 0.29, p1020, p1021, p1022 * 0.87, p1022 * 0.61, p1023 - 101 * p1024, 146 * p1024, 1.31, 0.94)
		v_u_982(p1019, p1020 - v1026, p1021 - v1027, p1020 + v1026, p1021 + v1027, p1022 * 0.41, 0.26)
	end, function(p1028, p1029, p1030, p1031, p1032, p1033, p1034, p1035, p1036) -- name: drift
		-- upvalues: (copy) v_u_940, (ref) v_u_16, (ref) v_u_17, (copy) v_u_965, (copy) v_u_942, (copy) v_u_941
		if v_u_940 then
			local v1037 = p1033 * 0.42
			p1033 = math.ceil(v1037) or p1033
		end
		for v1038 = 1, p1033 do
			local v1039 = v1038 * 2.4 + p1029
			local v1040 = p1032 * (v1038 * 13 % 17 / 30 + 0.45)
			local v1041 = p1034 * (v1038 * 19 % 13 / 15 + 0.6)
			local v1042 = v_u_16(v1039) * v1040
			local v1043 = v_u_17(v1039) * v1040 * 0.66
			v_u_965(p1028, v1038 % 2 == 0 and v_u_942 or v_u_941, p1029 + v1038 % 4 * 0.023, p1036 or v1038 % 5 * 0.068 + 0.42, p1030 + v1042 * 0.12, p1031 + v1043 * 0.12, v1041, v1041 * 0.78, math.deg(v1039), p1028 == 2 and 0 or (v1038 % 2 == 0 and 167 or -211), 0.42, 1, v1042, v1043, "fall", p1035 or 45, 5)
		end
	end, function(p1044, p1045, p1046, p1047, p1048) -- name: sound
		-- upvalues: (ref) v_u_316, (copy) p_u_936, (copy) p_u_938
		v_u_316(p_u_936, p1044, p_u_938 + p1045, p1046, p1047, p1048 or 2)
	end, v_u_941, v_u_942
end
local function v_u_1055(p1050, p1051) -- name: bindSheet
	-- upvalues: (copy) v_u_325
	local v1052 = p1050.v.effects
	if v1052 and v1052.Parent then
		local v1053 = p1050.sheetPins
		if not v1053 then
			v1053 = {}
			p1050.sheetPins = v1053
		end
		if not v1053[p1051] then
			v_u_325(p1051)
			local v1054 = Instance.new("ImageLabel")
			v1054.Name = "ResonanceCache"
			v1054.BackgroundTransparency = 1
			v1054.Interactable = false
			v1054.Size = UDim2.fromOffset(1, 1)
			v1054.ImageRectSize = Vector2.one
			v1054.ImageTransparency = 0.99
			v1054.Image = p1051
			v1054.Parent = v1052
			v1053[p1051] = v1054
		end
	else
		return
	end
end
function v_u_8.WarmDuets(p1056) -- name: WarmDuets
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	p1056.checkedPlum = false
	v_u_2.Warm(p1056.v)
	v_u_3.Warm(p1056.v)
	v_u_4.Warm(p1056.v)
end
function v_u_8.Update(p1057, p1058, p1059) -- name: Update
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1055, (copy) v_u_18, (copy) v_u_1, (copy) v_u_404, (copy) v_u_19, (copy) v_u_325
	v_u_2.Update(p1057.v, p1058, p1059)
	v_u_3.Update(p1057.v, p1058, p1059)
	v_u_4.Update(p1057.v, p1058, p1059)
	if p1059 and not p1057.checkedPlum then
		v_u_1055(p1057, v_u_18[6])
		v_u_1055(p1057, v_u_18[8])
		v_u_1055(p1057, v_u_1.Assets.UltimateCrescendo)
		for _, v1060 in pairs(p1057.v.unitMap) do
			local v1061
			if v1060 then
				if v1060.key == "shadow" then
					v1061 = not v1060.look
				else
					v1061 = false
				end
			else
				v1061 = v1060
			end
			if v1061 then
				if v1060.awake then
					v_u_404(p1057, "umbra", "rbxassetid://81101859695763", "BlackEclipse", true)
				else
					v_u_404(p1057, "night", "rbxassetid://75370059658786", "ShadowOfNight", true)
				end
			else
				local v1062
				if v1060 then
					if (v1060.key or v1060.copiedKey) == "reader" then
						v1062 = not v1060.look
					else
						v1062 = false
					end
				else
					v1062 = v1060
				end
				if v1062 then
					v_u_404(p1057, "folio", "rbxassetid://70428427361540", "FourthWall", true)
				else
					local v1063
					if v1060 then
						if v1060.key == "enryu" then
							v1063 = not v1060.look
						else
							v1063 = false
						end
					else
						v1063 = v1060
					end
					if v1063 then
						local v1064 = v_u_1055
						if not p1057.solar then
							local v1065 = v_u_19.new(p1057.v)
							v1065.sheet = "rbxassetid://74346171043864"
							v_u_325(v1065.sheet)
							p1057.solar = v1065
						end
						v1064(p1057, p1057.solar.sheet)
						if v1060.awake then
							v_u_1055(p1057, "rbxassetid://122010906828353")
						else
							local v1066 = v_u_1055
							if not p1057.feathers then
								local v1067 = v_u_19.new(p1057.v)
								v1067.sheet = "rbxassetid://71421561449639"
								v1067.behind = true
								v_u_325(v1067.sheet)
								p1057.feathers = v1067
							end
							v1066(p1057, p1057.feathers.sheet)
						end
					else
						local v1068
						if v1060 then
							if v1060.key == "regressor" then
								v1068 = not v1060.look
							else
								v1068 = false
							end
						else
							v1068 = v1060
						end
						if v1068 then
							local v1069 = v_u_1055
							if not p1057.aeon then
								local v1070 = v_u_19.new(p1057.v)
								v1070.sheet = "rbxassetid://92619847886553"
								v_u_325(v1070.sheet)
								p1057.aeon = v1070
							end
							v1069(p1057, p1057.aeon.sheet)
							if not v1060.awake then
								continue
							end
							v_u_1055(p1057, "rbxassetid://77660040621632")
						else
							if v1060.key ~= "chung" or v1060.look then
								continue
							end
							local v1071 = v_u_1055
							local v1072
							if p1057.spring then
								v1072 = p1057.spring
							else
								v1072 = v_u_19.new(p1057.v)
								v1072.sheet = "rbxassetid://125371592516485"
								p1057.spring = v1072
							end
							v1071(p1057, v1072.sheet)
						end
					end
				end
			end
		end
		p1057.checkedPlum = next(p1057.v.unitMap) ~= nil
	end
	if p1057.folio then
		p1057.folio:update(p1058, p1059)
	end
	if p1057.umbra then
		p1057.umbra:update(p1058, p1059)
	end
	if p1057.night then
		p1057.night:update(p1058, p1059)
	end
	if p1057.feathers then
		p1057.feathers:update(p1058, p1059)
	end
	if p1057.solar then
		p1057.solar:update(p1058, p1059)
	end
	if p1057.aeon then
		p1057.aeon:update(p1058, p1059)
	end
	p1057.dial:update(p1058, p1059)
	p1057.rain:update(p1058, p1059)
	if p1057.spring then
		p1057.spring:update(p1058, p1059)
	end
	local v1073 = p1057.live
	for v1074 = #v1073, 1, -1 do
		local v1075 = v1073[v1074]
		local v1076 = v1075.im
		local v1077 = (p1058 - v1075.at) / v1075.d
		if p1059 and v1077 < 1 then
			if v1077 < 0 then
				continue
			end
			local v1078 = v1075.curve
			local v1079 = 1 - (1 - v1077) ^ 3
			local v1080 = v1078 == "flight"
			local v1081 = v1078 == "open"
			local v1082 = v1080 and v1077 ^ 1.32 or (v1078 == "fall" and 1 - (1 - v1077) ^ 1.65 or (v1081 and v1077 and v1077 or v1079))
			local v1083 = 1
			local v1084 = v1075.scale - 1
			local v1085
			if v1081 then
				v1085 = v1079 or v1082
			else
				v1085 = v1082
			end
			local v1086 = v1083 + v1084 * v1085
			local v1087
			if v1081 then
				local v1088 = 0.4 + 5 * v1077
				v1087 = math.min(1, v1088) or 1
			else
				v1087 = 1
			end
			local v1089 = v1086 * v1087
			local v1090
			if v1075.tile >= 32 then
				local v1091 = v1075.tile
				local v1092 = (p1058 - v1075.at) * 22
				v1090 = v1091 + math.floor(v1092) % 8
				if not v1090 then
					v1090 = v1075.tile
				end
			else
				v1090 = v1075.tile
			end
			if v1090 ~= v1075.frame then
				v1075.frame = v1090
				local v1093 = Vector2.new
				local v1094 = v1090 % 8 * 128 + 1
				local v1095 = v1090 / 8
				v1076.ImageRectOffset = v1093(v1094, math.floor(v1095) * 128 + 1)
			end
			local v1096 = v1075.x + v1075.dx * v1082
			local v1097 = v1075.y + v1075.dy * v1082 - v1075.bend * 4 * v1082 * (1 - v1082)
			v1076.Position = UDim2.fromOffset(v1096, v1097)
			local v1098 = v1075.w * v1089
			local v1099 = math.max(1, v1098)
			local v1100 = v1075.h * v1089
			local v1101 = math.max(1, v1100)
			v1076.Size = UDim2.fromOffset(v1099, v1101)
			v1076.Rotation = v1075.r + v1075.spin * v1082
			local v1102
			if v1080 or (v1081 or v1078 == "soft") then
				local v1103 = v1077 * 8
				local v1104 = (1 - v1077) * 6
				v1102 = math.min(v1103, 1, v1104)
				if v1102 then
					v1076.ImageTransparency = 1 - v1075.alpha * v1102
					v1076.Visible = true
				else
					v1102 = 1 - v1077 ^ 2.65
					v1076.ImageTransparency = 1 - v1075.alpha * v1102
					v1076.Visible = true
				end
			else
				v1102 = 1 - v1077 ^ 2.65
				v1076.ImageTransparency = 1 - v1075.alpha * v1102
				v1076.Visible = true
			end
		else
			v1076.Visible = false
			p1057.pool[#p1057.pool + 1] = v1075
			v1073[v1074] = v1073[#v1073]
			v1073[#v1073] = nil
		end
	end
end
local v_u_1105 = require(script.Parent.BossV02)
function v_u_8.Clear(p1106) -- name: Clear
	-- upvalues: (copy) v_u_1105, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	p1106.v.guardAudioCue = nil
	v_u_1105.stopAudio(p1106.v.c.audio)
	v_u_2.Clear(p1106.v)
	v_u_3.Clear(p1106.v)
	v_u_4.Clear(p1106.v)
	p1106.checkedPlum = false
	p1106:Update(0, false)
	local v1107 = p1106.casts
	table.clear(v1107)
	local v1108 = p1106.last
	table.clear(v1108)
	local v1109 = p1106.enemyAt
	table.clear(v1109)
end
local v_u_1110 = {
	["gongja"] = true,
	["chloe"] = true,
	["evan"] = true,
	["minbyung"] = true
}
function v_u_8.cast(p1111, p_u_1112, p1113, p1114, p1115) -- name: cast
	-- upvalues: (copy) v_u_529, (copy) v_u_499, (copy) v_u_901, (copy) v_u_713, (copy) v_u_660, (copy) v_u_305, (copy) v_u_10, (copy) v_u_1049, (copy) v_u_16, (copy) v_u_17, (copy) v_u_1110, (copy) v_u_931
	local v1116
	if p_u_1112 then
		if (p_u_1112.key or p_u_1112.copiedKey) == "reader" then
			v1116 = not p_u_1112.look
		else
			v1116 = false
		end
	else
		v1116 = p_u_1112
	end
	if v1116 then
		return v_u_529(p1111, p_u_1112, p1114)
	else
		local v1117
		if p_u_1112 then
			if p_u_1112.key == "shadow" then
				v1117 = not p_u_1112.look
			else
				v1117 = false
			end
		else
			v1117 = p_u_1112
		end
		if v1117 then
			return v_u_499(p1111, p_u_1112, p1113, p1114, p1115)
		elseif p_u_1112.key == "chung" then
			return v_u_901(p1111, p_u_1112, p1113, p1114, p1115)
		elseif p_u_1112.key == "regressor" then
			return v_u_713(p1111, p_u_1112, p1113, p1114, p1115)
		elseif p_u_1112.key == "enryu" then
			return v_u_660(p1111, p_u_1112, p1113, p1114, p1115)
		else
			local v1118 = p_u_1112.key
			local v1119 = v_u_305[v1118]
			if v1119 then
				local v_u_1120 = p1111.v
				local v1121 = v_u_10[v1118]
				local v_u_1122, v_u_1123 = v_u_1120:Point(p_u_1112.id)
				local v1124, v1125 = v_u_1120:Point(p1113)
				local v1126 = p_u_1112.side == 1 and 1 or -1
				local v_u_1127 = p1115.first
				local v_u_1128 = p1115.last + 0.15
				local v1129 = v_u_1127 - 0.32
				local v_u_1130 = math.max(0.025, v1129)
				local v_u_1131, v1132, v1133, v_u_1134, v_u_1135, v_u_1136, _, v_u_1137, v1138, v1139, v_u_1140 = v_u_1049(p1111, v1121, p1114)
				p1111.casts[p_u_1112.id] = {
					["count"] = 0,
					["stamp"] = -1,
					["at"] = nil,
					["x"] = nil,
					["y"] = nil,
					["at"] = p1114,
					["x"] = v_u_1122,
					["y"] = v_u_1123
				}
				v1138(v1119[1] .. "cast", 0, 0.27, v1119[6])
				local v1141 = v1119[1] .. "pass"
				local v1142 = v_u_1127 - 0.21
				v1138(v1141, math.max(0.01, v1142), 0.21, v1119[6])
				if v_u_1120.c.p.settings.fx then
					local function v1155(p1143, p1144, p1145, p1146, p1147, p1148, p1149) -- name: converge
						-- upvalues: (copy) v_u_1135, (copy) v_u_1127, (ref) v_u_16, (ref) v_u_17
						for v1150 = 1, p1149 do
							local v1151 = v1150 * 2 * 3.141592653589793 / p1149
							local v1152 = v1150 * 0.022
							local v1153 = v_u_1135
							local v1154 = v_u_1127 - v1152
							v1153(p1143, v1152, math.max(0.16, v1154), p1144 + p1148 * v_u_16(v1151), p1145 + p1148 * v_u_17(v1151) * 0.75, p1144, p1145, p1146, p1147, 30)
						end
					end
					local function v1160(p1156) -- name: team
						-- upvalues: (copy) v_u_1120, (copy) p_u_1112
						for _, v1157 in pairs(v_u_1120.unitMap) do
							if v1157.side ~= p_u_1112.side or ((v1157.hp or 0) <= 0 or v1157.summoned) then
								continue
							end
							local v1158, v1159 = v_u_1120:Point(v1157.id)
							p1156(v1158, v1159)
						end
					end
					local v1161 = v_u_1110[v1118] and v_u_1122 and v_u_1122 or v1124
					local v1162 = v_u_1110[v1118] and v_u_1123 and v_u_1123 or v1125
					v_u_1131(0, v_u_931, 0, v_u_1128 + 0.27, v1161, v1162 - 60, 910, 760, 0, 0, 1.14, 0.77, 0, 0, "soft", 0, 1)
					v1132(0, v_u_1122, v_u_1123, 252, 326, v_u_1127 + 0.15)
					v1133(v_u_1130, v_u_1122 + v1126 * 33, v_u_1123 - 14, 167, -8)
					if v1118 == "chung" then
						v1138("gustpass", 0.06, 0.18, 1.1)
						for v1163 = 0, 4 do
							local v1164 = v_u_1122 + v1126 * (v1163 * 47 - 108)
							local v1165 = v_u_1123 + 33 - v1163 * 32
							v_u_1131(21, v1139, v1163 * 0.051, v_u_1128 * 0.8, v1164, v1165, 118, 51, -35 * v1126, 0, 1.18, 0.94, -12, -13, "open")
							v_u_1131(12, v1163 % 2 == 1 and v_u_1140 and v_u_1140 or v1139, v1163 * 0.05 + 0.071, v_u_1128 * 0.82, v1164 + 22, v1165 - 19, 25, 25, 13, 53, 1.68, 1, 19, -25, "open")
						end
						v_u_1137(13, 0.12, v_u_1122, v_u_1123, 233, 13, 27, 103, 0.97)
						v_u_1135(56, v_u_1130, 0.35, v_u_1122, v_u_1123, v1124, v1125, 266, 194, 91, 204)
						return
					elseif v1118 == "cheon" then
						v1138("glasscast", 0.08, 0.15, 0.8)
						v_u_1136(22, 0, v_u_1128, v1124, v1125, 196, 214, -86, 1.4)
						for v1166 = -2, 2 do
							local v1167 = v1124 + v1166 * 78
							local v1168 = v1125 - 192 + v1166 * 18 * v1166
							v_u_1131(10, v_u_1140, (v1166 + 2) * 0.036, v_u_1127 + 0.12, v1167, v1168, 152, 79, v1166 * 18 + 90, 0, 1.12, 0.94, 0, -36, "open")
							v_u_1135(10, v_u_1130 + (v1166 + 2) * 0.045, 0.32, v1167, v1168 - 36, v1124, v1125, 223, 94, 0)
						end
						return
					elseif v1118 == "sage" then
						v1138("gustcast", 0, 0.19, 0.72)
						v1138("ironpass", v_u_1130, 0.24, 0.72)
						for v1169 = -2, 2 do
							local v1170 = v1124 + v1169 * 73
							local v1171 = v1125 - 220 + math.abs(v1169) * 18
							v_u_1131(23, v1169 % 2 == 0 and v_u_1140 and v_u_1140 or v1139, (v1169 + 2) * 0.019, v_u_1128, v1170, v1171, 236, 127, 0, 0, 1.25, 0.75, 52 * v1126, -19, "soft")
							v_u_1131(9, v_u_1140, v_u_1130 + v1169 * 0.026, 0.33, v1170, v1171 + 51, 174, 103, 72 - v1169 * 16, 0, 1.4, 0.92)
						end
						v_u_1136(4, 0.04, v_u_1128, v1124, v1125 - 209, 285, 63, 0, 1.58)
						v_u_1134(v_u_1130, v1124, v1125 - 338, v1124, v1125 + 24, 188, 0.55)
						v_u_1135(8, 0.09, v_u_1127, v_u_1122, v_u_1123, v1124, v1125 - 220, 169, 78, 116)
						return
					elseif v1118 == "shadow" then
						v1138("fangpass", v_u_1130, 0.18, 0.75)
						v_u_1131(0, v_u_931, 0.01, v_u_1128, v1124, v1125, 421, 464, 0, 0, 1.2, 0.99, 0, 0, "soft")
						v_u_1136(32, 0.02, v_u_1128, v1124, v1125, 244, 253, 126, 1.28)
						for v1172 = 1, 7 do
							local v1173 = v1172 * 2 * 3.141592653589793 / 7
							local v1174 = v1124 + v_u_16(v1173) * 176
							local v1175 = v1125 + v_u_17(v1173) * 141
							v_u_1131(10, v_u_1140, v1172 * 0.021, v_u_1127, v1174, v1175, 94, 41, math.deg(v1173) + 180, 0, 1.21, 0.99, 0, 0, "open")
							v_u_1135(10, v_u_1130 + v1172 * 0.034, 0.28, v1174, v1175, v1124, v1125, 167, 58, 5)
						end
						return
					elseif v1118 == "thomas" then
						v1138("ironcast", 0.03, 0.18, 0.7)
						v_u_1136(22, 0, v_u_1127 + 0.27, v_u_1122, v_u_1123, 153, 161, -55, 1.51)
						for v1176 = -2, 2 do
							local v1177 = v1124 + v1176 * 64
							v_u_1131(17, v1139, v_u_1130 + math.abs(v1176) * 0.042, 0.52, v1177, v1125 + 68, 205, 117, v1176 * 15 + -90, 0, 1.35, 1, 0, -100)
							v_u_1131(16, v_u_1140, v_u_1130, 0.55, v1177, v1125 + 61, 153, 66, 0, 0, 1.47)
						end
						return
					elseif v1118 == "urek" then
						v1138("firecast", 0.025, 0.21, 0.77)
						v1132(0.02, v_u_1122 + v1126 * 36, v_u_1123, 455, 398, v_u_1127)
						v1155(2, v_u_1122 + v1126 * 36, v_u_1123, 126, 64, 221, 9)
						v_u_1131(40, v1139, 0.01, v_u_1127, v_u_1122 + 36 * v1126, v_u_1123, 163, 171, 0, 0, 1.38, 1)
						v_u_1136(5, 0.01, v_u_1127, v_u_1122 + v1126 * 36, v_u_1123, 317, 317, -40, 0.09)
						v_u_1135(27, v_u_1130, 0.29, v_u_1122, v_u_1123, v1124, v1125, 388, 169, 0)
						return
					elseif v1118 == "gun" then
						v1138("voidpass", v_u_1130, 0.18, 0.71)
						for v1178 = 0, 2 do
							local v1179 = v_u_1122 + (v1124 - v_u_1122) * v1178 * 0.33
							v_u_1131(26, v_u_1140, v1178 * 0.08, 0.39, v1179, v_u_1123 - v1178 * 24, 192, 89, v1178 * 14, 0, 1.22, 0.69, 95 * v1126, 10)
							v_u_1136(5, v1178 * 0.076, 0.32, v1179, v_u_1123, 55, 181, 0, 1.24)
						end
						v_u_1134(v_u_1130, v_u_1122, v_u_1123 + 59, v1124, v1125 + 56, 98, 0.39)
						return
					elseif v1118 == "goo" then
						v1138("glasspass", v_u_1130, 0.21, 1.24)
						v_u_1131(0, v_u_1140, 0, v_u_1128, v1124, v1125 - 132, 306, 306, 0, 0, 1.3, 0.74, 0, -52, "soft")
						v_u_1131(3, v_u_1140, 0, v_u_1128, v1124, v1125 - 132, 169, 166, 105, -57, 1.35, 1, 0, -52, "open")
						v_u_1135(3, 0.04, v_u_1127, v_u_1122, v_u_1123, v1124, v1125, 254, 205, -137, -340)
						v_u_1135(3, 0.04, v_u_1127, v_u_1122, v_u_1123, v1124, v1125, 254, 205, 137, 340)
						return
					elseif v1118 == "jooheon" then
						v1138("fangpass", 0.1, 0.15, 0.85)
						v_u_1136(4, 0.03, v_u_1128, v1124, v1125 + 55, 275, 73, 0, 1.19)
						for v1180 = -1, 1, 2 do
							v_u_1131(14, v_u_1140, 0.05, v_u_1127 + 0.27, v_u_1122 + v1180 * 67, v_u_1123 - 72, 203, 123, v1180 == 1 and 0 or -109, v1180 * 33, 1.47, 0.96, v1180 * 37, -34, "open")
							v_u_1135(15, v_u_1130, 0.35, v1124 + v1180 * 262, v1125 - 193, v1124, v1125, 329, 128, 0)
						end
						v_u_1137(14, 0.16, v_u_1122, v_u_1123, 204, 8, 46, 99)
						return
					elseif v1118 == "irene" then
						v1138("glasscast", 0, 0.19, 1.25)
						v_u_1136(30, 0, v_u_1128, v1124, v1125 - 123, 154, 154, 85, 1.23)
						for v1181 = -2, 2 do
							local v1182 = v1124 + v1181 * 73
							v_u_1131(30, v_u_1140, v1181 * 0.034 + 0.1, v_u_1128, v1182, v1125 - 191 + v1181 * 22 * v1181, 59, 71, v1181 * 27, 90, 1.07, 1, 0, -43, "open")
							v_u_1135(11, v_u_1130 + (v1181 + 2) * 0.03, 0.32, v1182, v1125 - 211, v1124 + v1181 * 31, v1125, 157, 77, 0)
						end
						return
					elseif v1118 == "blade" then
						v1138("sunpass", v_u_1130, 0.21, 1.32)
						for v1183 = -1, 1 do
							local v1184 = v_u_1122 + v1126 * 34 + v1183 * 43
							v1133((v1183 + 1) * 0.08, v1184, v_u_1123 - 85 + v1183 * 20, 138, -26)
							v_u_1135(10, v_u_1130 + (v1183 + 1) * 0.05, 0.28, v1184, v_u_1123 - 85 + v1183 * 20, v1124, v1125, 276, 83, v1183 * 66)
						end
						v_u_1134(v_u_1130, v_u_1122, v_u_1123 + 52, v1124 + 92 * v1126, v1125 - 54, 109, 0.36)
						return
					elseif v1118 == "waveborn" then
						v1138("voidcast", 0, 0.17, 1.05)
						v_u_1136(32, 0, v_u_1128, v1124, v1125 + 19, 331, 187, 74, 1.2)
						for v1185 = 1, 4 do
							v_u_1135(20, v1185 * 0.05, v_u_1127, v_u_1122, v_u_1123, v1124, v1125, 147, 118, (v1185 % 2 == 1 and -32 or 46) * v1185, 211)
						end
						v_u_1131(0, v_u_931, 0.18, v_u_1128, v1124, v1125, 241, 235, 0, 0, 1.19, 0.98, 0, 0, "soft")
						return
					elseif v1118 == "artisan" then
						v1138("firepass", 0.09, 0.19, 0.83)
						v_u_1134(0.02, v1124 - 118, v1125 + 51, v1124 + 118, v1125 + 51, 145, v_u_1128, 48)
						for v1186 = -1, 1 do
							v_u_1135(17, v_u_1130 + math.abs(v1186) * 0.07, 0.32, v1124 + v1186 * 96, v1125 - 285, v1124 + v1186 * 55, v1125, 235, 118, 0)
						end
						v_u_1137(2, 0.07, v_u_1122, v_u_1123 + 37, 153, 10, 47, 95)
						return
					elseif v1118 == "beast" then
						v1138("gustpass", 0.14, 0.22, 0.81)
						for v1187 = -1, 1, 2 do
							v_u_1131(11, v_u_1140, 0, v_u_1127 + 0.17, v_u_1122 + v1187 * 35, v_u_1123 - 81, 66, 34, v1187 * -19, 0, 1.47, 1, v1187 * 17, 0, "open")
							v_u_1135(26, v_u_1130, 0.28, v_u_1122, v_u_1123, v1124, v1125, 256, 151, v1187 * 72, v1187 * 80)
						end
						return
					elseif v1118 == "arbiter" then
						v1138("gustcast", 0, 0.18, 0.91)
						for v1188 = 0, 3 do
							local v1189 = v_u_1122 + (v1124 - v_u_1122) * v1188 * 0.33
							v_u_1131(20, v1188 % 2 == 0 and v_u_1140 and v_u_1140 or v1139, v1188 * 0.081, 0.54, v1189, v_u_1123 + 31, 179, 111, 29, -69, 1.58, 0.94, 0, -60)
						end
						v_u_1136(5, 0.02, v_u_1128, v1124, v1125, 213, 213, 0, 1.26)
						return
					elseif v1118 == "gongja" then
						v1138("clock", 0, 0.19, 0.79)
						v_u_1136(30, 0, v_u_1128 + 0.4, v_u_1122, v_u_1123 - 44, 204, 204, -130, 1.33)
						v1160(function(p1190, p1191)
							-- upvalues: (copy) v_u_1131, (copy) v_u_1140, (copy) v_u_1130, (copy) v_u_1136
							v_u_1131(22, v_u_1140, v_u_1130, 0.84, p1190, p1191, 119, 144, 0, 0, 1.25, 0.94, 0, -8, "open")
							v_u_1136(5, 0.08, 0.66, p1190, p1191 + 42, 159, 49, 0, 1.3)
						end)
						return
					elseif v1118 == "gunhee" then
						v1138("impactcast", 0.045, 0.21, 0.81)
						v_u_1136(4, 0, v_u_1128, v1124, v1125 - 165, 226, 75, 0, 1.36)
						for v1192 = -2, 2 do
							v_u_1135(10, v_u_1130 + (v1192 + 2) * 0.043, 0.34, v1124 + v1192 * 106, v1125 - 194, v1124 + v1192 * 26, v1125, 237, 99, 0)
						end
						return
					elseif v1118 == "hansoo" then
						v1138("voidcast", 0.01, 0.21, 0.88)
						for v1193 = -1, 1, 2 do
							v_u_1134(0.03, v_u_1122 + v1193 * 45, v_u_1123 + 48, v_u_1122 + v1193 * 128, v_u_1123 - 163, 118, v_u_1127, 48)
							v_u_1135(40, v_u_1130, 0.33, v_u_1122, v_u_1123, v1124, v1125, 231, 154, v1193 * 62)
						end
						v_u_1134(v_u_1130, v1124 - 21, v1125 + 119, v1124 + 21, v1125 - 229, 220, 0.51, 8)
						return
					elseif v1118 == "yuri" then
						v1138("rootpass", 0.05, 0.17, 1.19)
						v_u_1135(21, 0.08, v_u_1127, v_u_1122, v_u_1123, v1124, v1125, 294, 83, -93)
						v_u_1135(21, 0.08, v_u_1127, v_u_1122, v_u_1123, v1124, v1125, 294, 83, 93)
						v_u_1131(12, v_u_1140, 0.02, v_u_1128, v1124, v1125, 159, 159, 0, -132, 1.54, 0.68, 0, 0, "open")
						v_u_1135(10, v_u_1130, 0.33, v_u_1122, v_u_1123, v1124, v1125, 339, 89, 0)
						return
					elseif v1118 == "karaka" then
						v1138("ironpass", 0.08, 0.19, 0.81)
						v_u_1136(6, 0, v_u_1128, v_u_1122, v_u_1123 + 45, 191, 65, 0, 1.4)
						for v1194 = -2, 2 do
							local v1195 = v1124 + v1194 * 65
							v_u_1131(21, v1139, math.abs(v1194) * 0.05, v_u_1128, v1195, v1125 + 83, 227, 118, v1194 * 18 + -90, 12, 1.4, 1, 0, -92, "open")
							v_u_1135(15, v_u_1130, 0.39, v1195, v1125 + 115, v1124, v1125 - 93, 206, 59, 0)
						end
						return
					elseif v1118 == "white" then
						v1138("steelpass", v_u_1130, 0.15, 1.31)
						for v1196 = 0, 6 do
							local v1197 = (v1196 - 3) * 0.45
							v_u_1135(19, v1196 * 0.025, v_u_1127, v_u_1122 - 159 * v1126 * v_u_16(v1197), v_u_1123 + v_u_17(v1197) * 141, v1124, v1125, 178, 78, v_u_17(v1197) * 75)
						end
						v_u_1136(56, 0.04, v_u_1128, v1124, v1125, 269, 261, 103, 1.14)
						return
					elseif v1118 == "johan" then
						v1138("glasspass", 0.11, 0.18, 0.83)
						for v1198 = 0, 2 do
							local v1199 = v_u_1122 + (v1124 - v_u_1122) * v1198 * 0.36
							v_u_1131(18, v_u_1140, v1198 * 0.081, 0.32, v1199, v_u_1123 - v_u_17(v1198 * 1.4) * 75, 215, 93, -13, 25, 1.18, 0.76, 60 * v1126, 0)
							v_u_1135(3, v_u_1130 + v1198 * 0.055, 0.29, v1199, v_u_1123 - 37, v1124, v1125, 206, 122, (v1198 - 1) * 85, 204)
						end
						return
					elseif v1118 == "chloe" then
						v1138("glasspass", v_u_1130, 0.18, 1.36)
						v1160(function(p1200, p1201)
							-- upvalues: (copy) v_u_1135, (copy) v_u_1127, (copy) v_u_1122, (copy) v_u_1123, (copy) v_u_1131, (copy) v_u_1140, (copy) v_u_1137
							v_u_1135(11, 0.06, v_u_1127, v_u_1122, v_u_1123, p1200, p1201, 66, 61, 132, 360)
							v_u_1131(12, v_u_1140, v_u_1127 - 0.06, 0.66, p1200, p1201 + 44, 162, 56, 0, 0, 1.41, 0.86)
							v_u_1137(13, v_u_1127, p1200, p1201, 106, 6, 24, 132)
						end)
						return
					elseif v1118 == "evan" then
						v1138("glasshit", 0.08, 0.11, 1.25)
						v_u_1136(28, 0, v_u_1128, v_u_1122, v_u_1123 - 86, 178, 178, 148, 1.27)
						v1160(function(p1202, p1203)
							-- upvalues: (copy) v_u_1135, (copy) v_u_1127, (copy) v_u_1122, (copy) v_u_1123, (copy) v_u_1136, (copy) v_u_1130
							v_u_1135(14, 0.02, v_u_1127, v_u_1122, v_u_1123 - 86, p1202, p1203, 122, 96, 61, -75)
							v_u_1136(56, v_u_1130, 0.75, p1202, p1203 + 6, 144, 92, -53, 1.3)
						end)
						return
					elseif v1118 == "minbyung" then
						v1138("suncast", 0.09, 0.17, 1.18)
						v_u_1131(14, v_u_1140, 0.04, v_u_1128, v_u_1122 + -81, v_u_1123 - 75, 232, 152, -112, -11, 1.42, 0.93, -57, -26, "open")
						v_u_1131(14, v_u_1140, 0.04, v_u_1128, v_u_1122 + 81, v_u_1123 - 75, 232, 152, -4, 11, 1.42, 0.93, 57, -26, "open")
						v1160(function(p1204, p1205)
							-- upvalues: (copy) v_u_1136, (copy) v_u_1128, (copy) v_u_1134, (copy) v_u_1130
							v_u_1136(4, 0.04, v_u_1128, p1204, p1205 + 43, 169, 49, 0, 1.24)
							v_u_1134(v_u_1130, p1204, p1205 - 221, p1204, p1205 + 53, 117, 0.76)
						end)
						return
					elseif v1118 == "endorsi" then
						v1138("spiritpass", 0.13, 0.2, 1.38)
						v_u_1136(4, 0, v_u_1127 + 0.17, v_u_1122, v_u_1123, 75, 202, 0, 0.22)
						v_u_1136(4, v_u_1130, 0.61, v1124 - v1126 * 67, v1125, 53, 145, 0, 1.62)
						v1133(0.13, v_u_1122, v_u_1123, 257, 21)
						v_u_1135(1, v_u_1130, 0.22, v_u_1122, v_u_1123, v1124, v1125, 287, 74, 114)
					elseif v1118 == "desir" then
						v1138("voidpass", 0.13, 0.15, 1.32)
						v_u_1136(22, 0, v_u_1128, v1124, v1125, 227, 210, 85, 1.19)
						for v1206 = -1, 1 do
							local v1207 = (v_u_1122 + v1124) * 0.5
							local v1208 = v_u_1123 + v1206 * 118
							v_u_1131(11, v_u_1140, 0.02, v_u_1127, v1207, v1208, 87, 77, 0, 90, 1.2, 0.91, 0, 0, "open")
							v_u_1134(0.1, v_u_1122, v_u_1123, v1207, v1208, 53, v_u_1127)
							v_u_1134(v_u_1130, v1207, v1208, v1124, v1125, 66, 0.38)
						end
					end
				else
					return
				end
			else
				return
			end
		end
	end
end
function v_u_8.Contact(p1209, p1210, p1211, p1212, p1213) -- name: Contact
	-- upvalues: (copy) v_u_541, (copy) v_u_511, (copy) v_u_926, (copy) v_u_726, (copy) v_u_675, (copy) v_u_305, (copy) v_u_10, (copy) v_u_1049, (copy) v_u_931, (copy) v_u_16, (copy) v_u_17, (copy) v_u_1110
	local v1214
	if p1210 then
		if (p1210.key or p1210.copiedKey) == "reader" then
			v1214 = not p1210.look
		else
			v1214 = false
		end
	else
		v1214 = p1210
	end
	if v1214 then
		return v_u_541(p1209, p1210, p1211, p1212, p1213)
	else
		local v1215
		if p1210 then
			if p1210.key == "shadow" then
				v1215 = not p1210.look
			else
				v1215 = false
			end
		else
			v1215 = p1210
		end
		if v1215 then
			return v_u_511(p1209, p1210, p1211, p1212, p1213)
		elseif p1210.key == "chung" then
			return v_u_926(p1209, p1210, p1211, p1212, p1213)
		elseif p1210.key == "regressor" then
			return v_u_726(p1209, p1210, p1211, p1212, p1213)
		elseif p1210.key == "enryu" then
			return v_u_675(p1209, p1210, p1211, p1212, p1213)
		else
			local v1216 = p1210.key
			local v1217 = v_u_305[v1216]
			local v1218 = p1209.casts[p1210.id]
			if v1217 and v1218 then
				local v1219 = p1209.v
				local v_u_1220, v_u_1221 = v1219:Point(p1211)
				local v_u_1222, v1223, v_u_1224, v1225, v1226, v_u_1227, v1228, v1229, v1230, v1231, v1232 = v_u_1049(p1209, v_u_10[v1216], p1212)
				if p1212 - v1218.stamp < 0.048 and (not p1213 or v1218.done) then
					if v1218.victim ~= p1211 then
						v_u_1224(0, v_u_1220, v_u_1221, 105, 6)
					end
					return
				else
					v1218.stamp = p1212
					v1218.count = v1218.count + 1
					v1218.victim = p1211
					if p1213 then
						v1218.done = true
					end
					local v1233 = v1218.count
					local v1234 = v1233 % 2 == 0 and 1 or -1
					local v1235 = v1233 * 2.4
					local v1236 = 20 + v1233 * 11 % 50
					local v_u_1237 = p1210.awake and 323 or 256
					v1230(v1217[1] .. (p1213 and "end" or "hit"), 0, p1213 and 0.39 or 0.17, v1217[6] * (p1213 and 0.95 or 1 + 0.045 * (v1233 % 3)), p1213 and 3 or 2)
					if v1219.c.p.settings.fx then
						if p1213 then
							local function v1239(p1238) -- name: well
								-- upvalues: (copy) v_u_1227, (copy) v_u_1220, (copy) v_u_1221, (copy) v_u_1237, (copy) v_u_1222, (ref) v_u_931, (copy) v_u_1224
								v_u_1227(p1238, 0, 0.59, v_u_1220, v_u_1221, v_u_1237, v_u_1237, 116, 0.12)
								v_u_1222(0, v_u_931, 0, 0.51, v_u_1220, v_u_1221, v_u_1237, v_u_1237, 0, 0, 0.06, 1)
								v_u_1224(0.27, v_u_1220, v_u_1221, v_u_1237 * 1.41, 0)
							end
							if v1216 == "chung" then
								v1230("bloompass", 0.08, 0.19, 1.29, 2)
								for v1240 = 0, 4 do
									local v1241 = v1240 * 1.257
									v_u_1222(13, v1232, v1240 * 0.022, 0.64, v_u_1220, v_u_1221, 128, 115, v1240 * 72, 40, 1.31, 0.91, v_u_16(v1241) * 102, v_u_17(v1241) * 96)
								end
								v_u_1222(12, v1231, 0, 0.58, v_u_1220, v_u_1221, v_u_1237, v_u_1237, 14, 40, 1.23, 0.67)
								v1228(0.1, v_u_1220, v_u_1221, v_u_1237 * 1.43, -12, -1)
								v1229(13, 0.045, v_u_1220, v_u_1221, 243, 12, 48, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "cheon" then
								v1230("glassend", 0.095, 0.19, 0.85, 2)
								for v1242 = -2, 2 do
									local v1243 = v1242 * 0.61
									v1225(v1242 * 0.02, v_u_1220 - v_u_16(v1243) * 216, v_u_1221 - v_u_17(v1243) * 216, v_u_1220 + v_u_16(v1243) * 216, v_u_1221 + v_u_17(v1243) * 216, 96, 0.31)
								end
								v_u_1222(16, v1231, 0.07, 0.53, v_u_1220, v_u_1221, 289, 262, 0, 0, 1.46)
								v1229(11, 0.045, v_u_1220, v_u_1221, 214, 12, 41, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "sage" then
								v1230("impactend", 0.03, 0.19, 0.75, 2)
								v1225(0, v_u_1220, v_u_1221 - 348, v_u_1220, v_u_1221 + 66, 248, 0.48)
								for v1244 = -1, 1, 2 do
									v1225(0.03, v_u_1220 + v1244 * 133, v_u_1221 - 248, v_u_1220, v_u_1221 + 52, 97, 0.43, 9)
									v1226(23, 0.06, 0.58, v_u_1220, v_u_1221 + 42, v_u_1220 + v1244 * 237, v_u_1221 + 27, 213, 108, 13)
								end
								v_u_1227(5, 0, 0.47, v_u_1220, v_u_1221 + 61, 185, 64, 0, 3.3)
								v1229(2, 0.045, v_u_1220, v_u_1221, 226, 12, 61, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "shadow" then
								v1230("voidpass", 0.11, 0.19, 0.82, 2)
								v1228(0, v_u_1220, v_u_1221, v_u_1237 * 1.34, 39, 1)
								v1228(0.11, v_u_1220, v_u_1221, v_u_1237 * 1.34, -39, -1)
								v_u_1222(14, v1231, 0.11, 0.59, v_u_1220 - 111, v_u_1221 - 54, 302, 193, -107, -19, 1.42, 1, -65, -34)
								v_u_1222(14, v1231, 0.11, 0.59, v_u_1220 + 111, v_u_1221 - 54, 302, 193, 0, 19, 1.42, 1, 65, -34)
								v1229(14, 0.045, v_u_1220, v_u_1221, 226, 12, 51, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "thomas" then
								v1230("ironend", 0.12, 0.19, 0.67, 2)
								for v1245 = -2, 2 do
									v_u_1222(17, v1232, math.abs(v1245) * 0.05, 0.54, v_u_1220 + v1245 * 74, v_u_1221 + 53, 319 - math.abs(v1245) * 68, 141, v1245 * 14 + -90, 0, 1.2, 0.95, 0, -95)
								end
								v_u_1222(16, v1231, 0, 0.57, v_u_1220, v_u_1221 + 58, 421, 155, 0, 0, 1.4)
								v1229(11, 0.045, v_u_1220, v_u_1221, 232, 12, 51, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "urek" then
								v1230("fireend", 0.081, 0.19, 0.74, 2)
								v1223(0, v_u_1220, v_u_1221, 593, 562, 0.6)
								v_u_1222(40, v1231, 0.03, 0.63, v_u_1220, v_u_1221, 420, 441, 0, 0, 1.55, 1, 0, -93)
								v_u_1227(5, 0, 0.41, v_u_1220, v_u_1221, 151, 151, 0, 3.26)
								v1229(2, 0.045, v_u_1220, v_u_1221, 301, 12, 83, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "gun" then
								v1230("ironhit", 0.045, 0.19, 0.69, 2)
								v1225(0, v_u_1220 - 146, v_u_1221 + 132, v_u_1220 + 114, v_u_1221 - 231, 145, 0.3)
								for v1246 = 0, 2 do
									v_u_1227(5, v1246 * 0.063, 0.33, v_u_1220, v_u_1221 - v1246 * 62, 133, 58, 0, 2.2)
								end
								v1229(11, 0.045, v_u_1220, v_u_1221, 202, 12, 34, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "goo" then
								v1230("glasshit", 0.155, 0.19, 1.31, 2)
								for v1247 = -1, 1, 2 do
									v_u_1227(3, 0, 0.48, v_u_1220, v_u_1221, v_u_1237, v_u_1237, v1247 * 215, 1.41)
									v1228((v1247 + 1) * 0.051, v_u_1220, v_u_1221, v_u_1237, v1247 * 63, v1247)
								end
								v1229(1, 0.045, v_u_1220, v_u_1221, 212, 12, 36, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "jooheon" then
								v1230("ironhit", 0.065, 0.19, 0.81, 2)
								v1225(0, v_u_1220 - 194, v_u_1221 - -118, v_u_1220 + 194, v_u_1221 + -118, 143, 0.59, 15)
								v1225(0, v_u_1220 - 194, v_u_1221 - 118, v_u_1220 + 194, v_u_1221 + 118, 143, 0.59, 15)
								v_u_1227(4, 0.02, 0.76, v_u_1220, v_u_1221, v_u_1237, v_u_1237, -53, 0.58)
								v1229(14, 0.045, v_u_1220, v_u_1221, 229, 12, 56, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "irene" then
								v1230("glasspass", 0.1, 0.19, 1.41, 2)
								v_u_1227(30, 0, 0.61, v_u_1220, v_u_1221, v_u_1237, v_u_1237, -82, 0.38)
								v_u_1222(29, v1232, 0.06, 0.71, v_u_1220, v_u_1221 - 104, 111, 95, 0, 0, 1.43, 1, 0, -43)
								v1229(30, 0.045, v_u_1220, v_u_1221, 202, 12, 47, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "blade" then
								v1230("sunhit", 0.07, 0.19, 1.23, 2)
								v1228(0, v_u_1220, v_u_1221, v_u_1237 * 1.22, -61, 1)
								v1225(0, v_u_1220 + -152, v_u_1221 - 221, v_u_1220, v_u_1221 + 44, 82, 0.42)
								v1225(0.041, v_u_1220 + 0, v_u_1221 - 221, v_u_1220, v_u_1221 + 44, 82, 0.42)
								v1225(0.082, v_u_1220 + 152, v_u_1221 - 221, v_u_1220, v_u_1221 + 44, 82, 0.42)
								v1229(24, 0.045, v_u_1220, v_u_1221, 241, 12, 31, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "waveborn" then
								v1230("tidepass", 0.24, 0.19, 0.73, 2)
								v1239(32)
								for v1248 = 1, 4 do
									local v1249 = v1248 * 1.57
									v1226(48, 0.18, 0.44, v_u_1220, v_u_1221, v_u_1220 + v_u_16(v1249) * 212, v_u_1221 + v_u_17(v1249) * 136, 188, 84, 72)
								end
								return
							elseif v1216 == "artisan" then
								v1230("ironhit", 0.13, 0.19, 0.69, 2)
								v1225(0, v_u_1220, v_u_1221 - 258, v_u_1220, v_u_1221 + 43, 226, 0.38, 17)
								v_u_1222(40, v1231, 0.03, 0.6, v_u_1220, v_u_1221 + 9, 356, 263, 0, 0, 1.4, 0.92, 0, -85)
								v1229(2, 0.045, v_u_1220, v_u_1221, 264, 12, 81, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "beast" then
								v1230("impacthit", 0.095, 0.19, 0.85, 2)
								v_u_1222(26, v1232, 0, 0.48, v_u_1220, v_u_1221, 337, 243, -52, 0, 1.19, 0.98, -72, 58)
								v_u_1222(26, v1232, 0.106, 0.48, v_u_1220, v_u_1221, 337, 243, 52, 0, 1.19, 0.98, 72, 58)
								v1229(11, 0.045, v_u_1220, v_u_1221, 185, 12, 39, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "arbiter" then
								v1230("stormhit", 0.06, 0.19, 0.93, 2)
								v_u_1227(20, 0, 0.59, v_u_1220, v_u_1221, v_u_1237, v_u_1237, -135, 1.32)
								v_u_1222(48, v1232, 0, 0.61, v_u_1220, v_u_1221, 336, 243, -90, 0, 1.32, 0.98, 0, -141)
								v1229(1, 0.045, v_u_1220, v_u_1221, 221, 12, 26, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "gunhee" then
								v1230("sunend", 0.12, 0.19, 0.79, 2)
								v_u_1227(22, 0, 0.46, v_u_1220, v_u_1221, v_u_1237, v_u_1237, 60, 0.15)
								v_u_1222(16, v1232, 0.04, 0.55, v_u_1220, v_u_1221, 268, 214, 0, 0, 1.53)
								v1229(11, 0.045, v_u_1220, v_u_1221, 201, 12, 46, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "hansoo" then
								v1230("fireend", 0.13, 0.19, 0.72, 2)
								v1228(0, v_u_1220, v_u_1221, v_u_1237 * 1.37, -65, -1)
								for v1250 = -1, 1 do
									v_u_1222(40, v1250 == 0 and v1232 and v1232 or v1231, math.abs(v1250) * 0.05, 0.64, v_u_1220 + v1250 * 93, v_u_1221, 237, 314, v1250 * 15, 0, 1.41, 1, 0, -97)
								end
								v1229(2, 0.045, v_u_1220, v_u_1221, 185, 12, 58, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "yuri" then
								v1230("rootpass", 0.091, 0.19, 1.16, 2)
								v_u_1222(12, v1231, 0, 0.61, v_u_1220, v_u_1221, v_u_1237, v_u_1237, 0, 90, 1.3)
								for v1251 = 1, 6 do
									v1226(21, 0, 0.46, v_u_1220, v_u_1221, v_u_1220 + v_u_16(v1251 * 1.047) * 221, v_u_1221 + v_u_17(v1251 * 1.047) * 173, 186, 89, 34)
								end
								v1229(13, 0.045, v_u_1220, v_u_1221, 237, 12, 35, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "karaka" then
								v1230("ironhit", 0.12, 0.19, 0.81, 2)
								v1239(6)
								for v1252 = -2, 2 do
									v1225(math.abs(v1252) * 0.063, v_u_1220 + v1252 * 101, v_u_1221 + 87, v_u_1220, v_u_1221 - 71, 155, 0.47, 15)
								end
								return
							elseif v1216 == "white" then
								v1230("steelpass", 0.1, 0.19, 1.17, 2)
								v1228(0, v_u_1220, v_u_1221, v_u_1237 * 1.28, -17, -1)
								for v1253 = -1, 1 do
									v1226(19, 0.08, 0.61, v_u_1220, v_u_1221, v1218.x, v1218.y, 179, 79, v1253 * 115)
								end
								return
							elseif v1216 == "johan" then
								v1230("glasshit", 0.09, 0.19, 0.78, 2)
								v_u_1222(16, v1232, 0, 0.47, v_u_1220, v_u_1221, v_u_1237, v_u_1237, 0, 0, 1.61)
								for v1254 = 0, 2 do
									v_u_1222(56, v1231, v1254 * 0.069, 0.38, v_u_1220, v_u_1221, v_u_1237, v_u_1237 * 0.69, v1254 * 71, 151, 1.13)
								end
								v1229(11, 0.045, v_u_1220, v_u_1221, 237, 12, 44, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "endorsi" then
								v1230("impactpass", 0.07, 0.19, 1.3, 2)
								v_u_1227(4, 0, 0.55, v_u_1220, v_u_1221, v_u_1237, v_u_1237, -96, 0.45)
								v1225(0.09, v_u_1220, v_u_1221 + 101, v_u_1220, v_u_1221 - 203, 177, 0.37)
								v1229(24, 0.045, v_u_1220, v_u_1221, 204, 12, 49, 81)
								v_u_1224(0, v_u_1220, v_u_1221, v_u_1237 * 1.36, -6)
								return
							elseif v1216 == "desir" then
								v1230("glasshit", 0.159, 0.19, 0.88, 2)
								v1239(22)
								for v1255 = 1, 6 do
									v1226(11, 0.18, 0.42, v_u_1220, v_u_1221, v_u_1220 + v_u_16(v1255 * 1.047) * 227, v_u_1221 + v_u_17(v1255 * 1.047) * 163, 101, 70, 0, 172)
								end
							elseif v_u_1110[v1216] then
								local v1256 = ({
									["gongja"] = 22,
									["chloe"] = 12,
									["evan"] = 28,
									["minbyung"] = 29
								})[v1216]
								v1230(v1216 == "gongja" and "clock" or "bloompass", 0.09, 0.19, 1.14, 2)
								for _, v1257 in pairs(v1219.unitMap) do
									if v1257.side ~= p1210.side or ((v1257.hp or 0) <= 0 or v1257.summoned) then
										continue
									end
									local v1258, v1259 = v1219:Point(v1257.id)
									v_u_1222(v1256, v1232, 0, 0.85, v1258, v1259, v1216 == "gongja" and 146 or 83, v1216 == "gongja" and 179 or 81, 0, 0, 1.18, 0.94, 0, v1216 == "gongja" and -12 or -118, "open")
									v_u_1227(5, 0, 0.55, v1258, v1259 + 56, 122, 47, 0, 1.68)
									v1229(v1216 == "evan" and 14 or 1, 0, v1258, v1259, 122, 6, 35, 87)
								end
							end
						else
							if v1216 == "shadow" or (v1216 == "blade" or (v1216 == "white" or (v1216 == "goo" or (v1216 == "cheon" or (v1216 == "chung" or v1216 == "hansoo"))))) then
								v1228(0, v_u_1220, v_u_1221, v_u_1237 * 0.64, v1234 * v1236, v1234)
								if v1216 == "chung" then
									v1229(13, 0, v_u_1220, v_u_1221, 141, 5, 23, 45)
									return
								end
								if v1216 == "cheon" then
									v_u_1222(10, v1232, 0, 0.25, v_u_1220, v_u_1221, 245, 102, v1234 * v1236, 0, 1.15)
									return
								end
								if v1216 == "shadow" then
									v_u_1222(0, v_u_931, 0, 0.28, v_u_1220, v_u_1221, 208, 209, 0, 0, 1.22, 0.77, 0, 0, "soft", 0, 1)
									return
								end
								if v1216 == "white" then
									v1226(19, 0, 0.36, v_u_1220, v_u_1221, v1218.x, v1218.y, 95, 59, 91 * v1234)
									return
								end
								if v1216 == "goo" then
									v_u_1227(3, 0, 0.35, v_u_1220, v_u_1221, 173, 173, 138 * v1234, 1.42)
									return
								end
								if v1216 == "hansoo" then
									v_u_1222(40, v1231, 0, 0.41, v_u_1220, v_u_1221, 234, 267, 0, 0, 1.33, 1, 0, -79)
									return
								end
							else
								if v1216 == "sage" then
									v1225(0, v_u_1220 + 97 * v1234, v_u_1221 - 244, v_u_1220, v_u_1221 + 62, 141, 0.33, 9)
									v_u_1227(5, 0, 0.3, v_u_1220, v_u_1221, 141, 46, 0, 2.21)
									return
								end
								if v1216 == "waveborn" or v1216 == "arbiter" then
									v_u_1222(20, v1232, 0, 0.37, v_u_1220, v_u_1221, v_u_1237 * 0.8, v_u_1237 * 0.47, v1233 * 63, 127, 1.44)
									v1226(48, 0, 0.28, v_u_1220 + v_u_16(v1235) * 164, v_u_1221 + v_u_17(v1235) * 122, v_u_1220, v_u_1221, 164, 69, 38 * v1234)
									return
								end
								if v1216 == "beast" or v1216 == "johan" then
									v_u_1222(v1216 == "beast" and 26 or 56, v1232, 0, 0.32, v_u_1220, v_u_1221, 237, 159, v1236 * v1234, 73 * v1234, 1.29)
									v1229(2, 0, v_u_1220, v_u_1221, 122, 6, 55)
									return
								end
								if v1216 == "yuri" or v1216 == "karaka" then
									v1225(0, v_u_1220 + v_u_16(v1235) * 192, v_u_1221 + v_u_17(v1235) * 192, v_u_1220, v_u_1221, 106, 0.34, 21)
									v_u_1224(0, v_u_1220, v_u_1221, 142, v1236 * v1234)
									return
								end
								v_u_1224(0, v_u_1220, v_u_1221, 210, v1236 * v1234)
								v_u_1227(5, 0, 0.27, v_u_1220, v_u_1221, 107, 91, 0, 2.12)
								v1229(v1216 == "artisan" and 2 or 11, 0, v_u_1220, v_u_1221, 128, 6, 33, 37)
							end
							return
						end
					else
						return
					end
				end
			else
				return
			end
		end
	end
end
local v_u_1260 = {}
local function v_u_1277(p1261, p1262, p1263, p1264) -- name: plumEvent
	-- upvalues: (copy) v_u_19, (copy) v_u_926, (copy) v_u_1, (copy) v_u_788, (copy) v_u_796, (copy) v_u_753, (copy) v_u_745, (copy) v_u_812
	local v1265
	if p1261.spring then
		v1265 = p1261.spring
	else
		v1265 = v_u_19.new(p1261.v)
		v1265.sheet = "rbxassetid://125371592516485"
		p1261.spring = v1265
	end
	local v1266 = p1261.v
	local v1267, v1268 = v1266:Point(p1264.id)
	local v1269, v1270 = v1266:Point(p1263.id)
	local v1271 = p1262.time
	if p1262.kind == "legend_finish" then
		local v1272 = p1261.casts[p1263.id]
		if v1272 and not v1272.done then
			v_u_926(p1261, p1263, p1264.id, v1271, true)
			return
		end
	else
		if p1262.kind == "attack" then
			local v1273 = ((p1263.attackCount or 1) - 1) % 3
			local v1274 = ({ -31, 37, -9 })[v1273 + 1]
			local v1275 = v1271 + v_u_1.Kit(p1263.key, p1263.awake).hits[1][1]
			if p1263.awake then
				if v1266.c.p.settings.fx then
					local v1276 = v1273 == 1 and -1 or 1
					v_u_788(v1265, v1271 + 0.014, 0.31, v1269, v1270 - 19, v1267, v1268, 157, 61 * v1276)
					v1265:add(0, v1275 - 0.052, 0.26, v1267, v1268, 173, 127, -v1274, 0, 0, 1.16, 49 * v1276, 0.92, 4)
					v_u_796(v1265, v1275 + 0.078, v1267, v1268, v1273 == 2 and 227 or 181, v1274, v1276)
					v1265:add(20, v1275 + 0.033, 0.41, v1267, v1268, 127, 114, v1274, 18, -37, 1.38, 49, 0.91, 4)
				end
			elseif v1266.c.p.settings.fx then
				v1265:add(4, v1271 + 0.035, 0.34, v1269, v1270 + 24, 199, 71, 0, v1267 - v1269, v1268 - v1270, 1, 0, 0.86, 3, "drift", 26)
				v_u_753(v1265, v1275, v1267, v1268, v1273 == 2 and 216 or 171, v1274, v1273 == 1 and -1 or 1)
				v_u_745(v1265, v1275, v1267, v1268, 91, 4, 0.56, 1)
			end
		end
		if p1262.kind == "art_proc" then
			if p1263.awake then
				return v_u_812(p1261, v1265, p1263, v1271, v1269, v1270, v1267, v1268)
			end
			if not v1266.c.p.settings.fx then
				return
			end
			v1265:add(3, v1271, 0.56, v1267, v1268, 234, 234, 24, 0, 0, 0.48, -67, 0.95, 3, "gate")
			v1265:add(1, v1271 + 0.19, 0.29, v1267, v1268, 343, 115, -38, 0, 0, 1.21)
			v1265:add(5, v1271 + 0.21, 0.32, v1267, v1268, 241, 217, 0, 0, 0, 1.05)
			v_u_745(v1265, v1271 + 0.21, v1267, v1268, 143, 9, 0.74, 0)
		end
	end
end
local function v_u_1290(p1278, p1279, p1280, p1281) -- name: bookAttack
	-- upvalues: (copy) v_u_404
	if p1279.kind == "attack" then
		local v1282 = p1279.time
		local v1283 = p1278.v
		if v1283.c.p.settings.fx then
			local v1284 = v_u_404(p1278, "folio", "rbxassetid://70428427361540", "FourthWall", true)
			local v1285, v1286 = v1283:Point(p1280.id)
			local v1287, v1288 = v1283:Point(p1281.id)
			local v1289 = v1285 < v1287 and 1 or -1
			v1284:add(3, v1282, 0.332, v1285, v1286, 115, 136, 0, (v1287 - v1285) * 0.75, v1288 - v1286, 1.32, -37 * v1289, -3, 0.89, "line", 29)
			if p1280.awake then
				v1284:add(2, v1282 + 0.057, 0.34, v1287, v1288 - 91, 112, 116, -4, 0, 0, 0.65, 4, -5, 0.97, "mist")
				v1284:add(12, v1282 + 0.129, 0.39, v1287 - 51 * v1289, v1288, 174, 135, -45 * v1289, 42 * v1289, 0, 1.43, 0, -6, 0.94, "mist")
			end
			v1284:add(10, v1282 + 0.246, 0.177, v1287 - 73 * v1289, v1288 + 28, 188, 81, -32 * v1289, 107 * v1289, -65, 1.62, 0, 4, 1, "line")
			v1284:add(9, v1282 + 0.34, 0.217, v1287, v1288, 124, 106, 0, 12 * v1289, 0, 0.28, 20, 4, 0.99)
			v1284:add(3, v1282 + 0.34, 0.334, v1287, v1288, 104, 88, 0, 18 * v1289, -9, 1.98, 23, 3, 0.99)
		end
	else
		return
	end
end
local function v_u_1311(p1291, p1292, p1293, p1294) -- name: nightEvent
	-- upvalues: (copy) v_u_417, (copy) v_u_404
	if p1293.awake then
		return v_u_417(p1291, p1292, p1293, p1294)
	else
		local v1295 = p1291.v
		local v1296 = p1292.time
		if p1292.kind == "attack" or p1292.kind == "art_proc" then
			local v1297 = (p1293.attackCount or 0) % 2 == 0 and 1 or -1
			if v1295.c.p.settings.fx then
				local v1298 = v_u_404(p1291, "night", "rbxassetid://75370059658786", "ShadowOfNight", true)
				local v1299, v1300 = v1295:Point(p1293.id)
				local v1301, v1302 = v1295:Point(p1294.id)
				local v1303 = v1299 < v1301 and 1 or -1
				if p1292.kind == "attack" then
					local v1304 = v1301 - v1299
					local v1305 = math.abs(v1304) - 76
					local v1306 = math.max(95, v1305)
					v1298:add(10, v1296 + 0.025, 0.248, v1299, v1300, 188, 94, 0, v1306 * v1303, v1302 - v1300, 2, 0, -2, 0.75, "line", 19)
					v1298:add(12, v1296, 0.31, v1299, v1300 + 28, 88, 161, 32, 27 * v1303, -11, 1.45, 56, -3, 0.89, "mist")
					for v1307 = 1, 2 do
						local v1308 = v1296 + (v1307 == 1 and 0.34 or 0.5)
						local v1309 = v1307 == 1 and v1297 and v1297 or -v1297
						local v1310 = (v1303 == 1 and 0 or 180) + v1309 * 41
						v1298:add(6, v1308 - 0.127, 0.24, v1301 - 37 * v1303, v1302, 192, 163, v1310 - v1309 * 95, 31 * v1303, -14, 1.44, 154 * v1309, 3, 0.99, "line")
						v1298:add(5, v1308 - 0.036, 0.149, v1301 - 22 * v1303, v1302 + v1309 * 11, 237, 67, v1310, 38 * v1303, -16 * v1309, 1.43, 3, 4, 1)
						v1298:add(7, v1308, 0.28, v1301, v1302, 74, 62, v1310, 29 * v1303, -15, 2.16, 14, 4, 1)
					end
				else
					v1298:add(3, v1296, 0.47, v1301, v1302, 83, 104, 0, 0, -26, 2.06, -12, 5, 1, "mist")
					v1298:add(9, v1296, 0.23, v1301, v1302, 141, 107, 0, 0, -7, 0.36, -9, 5, 0.91)
				end
			else
				return
			end
		else
			return
		end
	end
end
local function v_u_1335(p1312, p1313, p1314, p1315) -- name: sunEvent
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_577, (copy) v_u_589
	if not p1312.solar then
		local v1316 = v_u_19.new(p1312.v)
		v1316.sheet = "rbxassetid://74346171043864"
		v_u_325(v1316.sheet)
		p1312.solar = v1316
	end
	local v1317 = p1312.solar
	local v1318 = p1312.v
	local v1319 = p1313.time
	local v1320, v1321 = v1318:Point(p1314.id)
	local v1322, v1323 = v1318:Point(p1315.id)
	local v1324 = v1320 < v1322 and 1 or -1
	local v1325 = p1314.awake
	local v1326 = p1312.rain
	if p1313.kind == "attack" then
		v1317.index = ((v1317.index or 0) + 1) % 2
		if v1318.c.p.settings.fx then
			if v1325 then
				local v1327 = v1317.index == 1 and 1 or -1
				v1326:add(1, v1319, 0.34, v1320 + 44 * v1324, v1321 - 44, 92, 152, 16 * v1327, 0, -30, 1.29, -33 * v1327, 0.94, 3, "gate")
				for v1328 = -1, 1 do
					local v1329 = v1320 + v1324 * (v1328 * 26 + 67)
					local v1330 = v1321 - 82 + v1328 * 56
					v1317:add(5, v1319, 0.305, v1329, v1330, 57, 57, 0, 0, 0, 1.4, 86, 1, 4, "gate")
					v1326:shoot(v1329, v1330, v1322, v1323, v1319 + 0.075 + math.abs(v1328) * 0.02, 0.295, 190 - v1328 * 18, v1328 * 45)
				end
				v1326:add(4, v1319 + 0.37, 0.37, v1322, v1323, 157, 140, 0, 0, 0, 1.38)
				v1317:add(5, v1319 + 0.37, 0.35, v1322, v1323, 92, 92, 0, 0, 0, 1.76, -75)
			else
				v_u_577(p1312, p1314, v1320, v1321, v1322, v1323, v1324, v1319, v1317.index)
			end
		else
			return
		end
	else
		if p1313.kind == "art_proc" then
			if not v1318.c.p.settings.fx then
				return
			end
			if v1325 then
				v1326:add(1, v1319, 0.46, v1322, v1323, 168, 152, 4, 0, 0, 1.46, -61, 0.9, 3, "gate")
				v1326:shoot(v1322 - 146 * v1324, v1323 + -104, v1322 + 119 * v1324, v1323 - -78, v1319, 0.19, 160, 0)
				v1326:shoot(v1322 - 146 * v1324, v1323 + 104, v1322 + 119 * v1324, v1323 - 78, v1319, 0.19, 160, 0)
				v1326:add(8, v1319 + 0.11, 0.21, v1322, v1323, 293, 136)
			else
				v_u_589(p1312, v1320, v1321, v1322, v1323, v1324, v1319)
			end
			for v1331, v1332 in pairs(v1318.unitMap) do
				if v1332.side == p1314.side or (v1331 == p1315.id or v1332.hp <= 0) then
					continue
				end
				local v1333, v1334 = v1318:Point(v1331)
				v1317:add(2, v1319, 0.29, v1333, v1334, 120, 102, 0, 0, 0, 1.18)
			end
		end
		return
	end
end
local function v_u_1356(p1336, p1337, p1338, p1339) -- name: aeonEvent
	-- upvalues: (copy) v_u_19, (copy) v_u_325, (copy) v_u_16, (copy) v_u_17
	if not p1336.aeon then
		local v1340 = v_u_19.new(p1336.v)
		v1340.sheet = "rbxassetid://92619847886553"
		v_u_325(v1340.sheet)
		p1336.aeon = v1340
	end
	local v1341 = p1336.aeon
	local v1342 = p1336.v
	local v1343 = p1337.time
	local v1344, v1345 = v1342:Point(p1338.id)
	local v1346, v1347 = v1342:Point(p1339.id)
	local v1348 = v1344 < v1346 and 1 or -1
	if p1337.kind == "attack" then
		v1341.index = ((v1341.index or 0) + 1) % 2
		local v1349 = v1341.index == 1 and 1 or -1
		if v1342.c.p.settings.fx then
			if p1338.awake then
				p1336.dial:attack(p1338, p1339, v1343)
				v1341:add(11, v1343, 0.31, v1344, v1345, 138, 138, 0, 0, 0, 0.42, -134, 1, 3, "gate")
				for v1350 = 1, 3 do
					v1341:add(13, v1343 + v1350 * 0.057, 0.25, v1346 - v1348 * 63, v1347 + v1349 * 29 * v1350, 179, 48, -v1349 * 15 * v1348, -v1348 * 121, 0, 0.25, -21 * v1349, 0.91, 4, "drift")
				end
			else
				v1341:add(0, v1343 + 0.091, 0.38, v1346 - v1348 * 68, v1347, 208, 189, v1349 * 59 * v1348 + (v1348 < 0 and 180 or 0), v1348 * 44, 0, 1.26, -111 * v1349 * v1348)
				v1341:add(10, v1343 + 0.235, 0.23, v1346, v1347, 303, 32, -v1349 * 43 * v1348, 0, 0, 1.11)
				v1341:add(2, v1343 + 0.331, 0.28, v1346, v1347, 127, 136, 0, 0, 0, 1.13)
			end
		else
			return
		end
	else
		if p1337.kind == "art_proc" then
			if not v1342.c.p.settings.fx then
				return
			end
			if p1338.awake then
				p1336.dial:pierce(p1338, p1339, v1343)
			end
			local v1351, v1352 = v1342.c:Position(p1338)
			local v1353 = v1352 - 65
			for v1354 = 1, 3 do
				local v1355 = v1354 * 2 * 3.141592653589793 / 3
				v1341:add(9, v1343, 0.37, v1344 + v_u_16(v1355) * 74, v1345 + v_u_17(v1355) * 74, 31, 48, v1354 * 120, v1351 - v1344 - v_u_16(v1355) * 74, v1353 - v1345 - v_u_17(v1355) * 74, 0.31, -158, 0.96, 5, "drift", 33)
			end
			v1341:add(p1338.awake and 12 or 3, v1343 + 0.21, 0.46, v1351, v1353, 125, 138, 0, 0, -18, 1.4, p1338.awake and 0 or -139)
			v1341:add(8, v1343 + 0.33, 0.23, v1351, v1353, 142, 95)
		end
		return
	end
end
local v_u_1357 = {
	["trio"] = { 16, "tide" },
	["authors"] = { 22, "glass" },
	["association"] = { 14, "sun" },
	["rulers"] = { 11, "sun" },
	["seoul"] = { 4, "storm" },
	["shadow"] = { 19, "void" },
	["relicPair"] = { 12, "iron" },
	["frontier"] = { 0, "steel" },
	["train"] = { 21, "fire" },
	["scavenger"] = { 5, "stone" },
	["commission"] = { 6, "fire" },
	["princess"] = { 16, "gust" },
	["wolhaik"] = { 15, "spirit" },
	["workshop"] = { 16, "fire" },
	["companions"] = { 18, "spirit" },
	["survivors"] = { 14, "bloom" },
	["slayers"] = { 1, "void" },
	["frontline"] = { 1, "fang" },
	["forges"] = { 20, "iron" },
	["blades"] = { 9, "steel" },
	["retries"] = { 17, "glass" },
	["iron"] = { 11, "iron" },
	["blood"] = { 2, "fang" },
	["rescue"] = { 8, "bloom" },
	["power"] = { 4, "sun" },
	["rivals"] = { 0, "impact" },
	["redriver"] = { 21, "tide" },
	["redlight"] = { 4, "storm" },
	["mimic"] = { 23, "impact" },
	["medic"] = { 8, "fang" },
	["guide"] = { 17, "gust" },
	["sanctum"] = { 12, "spirit" },
	["decode"] = { 13, "glass" },
	["martial"] = { 9, "gust" },
	["resolve"] = { 11, "sun" },
	["blackedge"] = { 0, "void" }
}
for v1358, v1359 in pairs({
	["dark"] = { "5317b6", "edaaff" },
	["light"] = { "e4a123", "fff8c1" },
	["water"] = { "1873f9", "9effff" },
	["nature"] = { "23a54d", "bcff98" },
	["fire"] = { "e22217", "ffdf70" }
}) do
	v_u_1260[v1358] = { Color3.fromHex(v1359[1]), Color3.fromHex(v1359[2]) }
end
local v_u_1360 = {
	["trio"] = { 20, 48, -16 },
	["authors"] = { 11, 30, 45 },
	["association"] = { 24, 10, 52 },
	["rulers"] = { 22, 24, 0 },
	["seoul"] = { 9, 48, 17 },
	["shadow"] = { 10, 14, 62 },
	["relicPair"] = { 14, 30, 15 },
	["frontier"] = { 3, 10, 45 },
	["train"] = { 19, 15, 8 },
	["scavenger"] = { 16, 17, 7 },
	["commission"] = { 40, 3, 25 },
	["princess"] = { 12, 20, 21 },
	["wolhaik"] = { 24, 21, 30 },
	["workshop"] = { 27, 48, 11 },
	["companions"] = { 15, 1, 33 },
	["survivors"] = { 14, 24, 16 },
	["slayers"] = { 10, 21, 52 },
	["frontline"] = { 26, 40, 54 },
	["forges"] = { 17, 27, 75 },
	["blades"] = { 13, 10, 42 },
	["retries"] = { 30, 28, 7 },
	["iron"] = { 22, 40, 2 },
	["blood"] = { 26, 13, 41 },
	["rescue"] = { 12, 1, 0 },
	["power"] = { 9, 24, 78 },
	["rivals"] = { 3, 16, 37 },
	["redriver"] = { 10, 20, 65 },
	["redlight"] = { 10, 9, 78 },
	["mimic"] = { 18, 56, 34 },
	["medic"] = { 26, 12, 37 },
	["guide"] = { 14, 13, 23 },
	["sanctum"] = { 14, 24, 24 },
	["decode"] = { 22, 40, 16 },
	["martial"] = { 13, 20, 12 },
	["resolve"] = { 22, 30, 0 },
	["blackedge"] = { 3, 19, 52 }
}
local function v_u_1433(p1361, p1362, p1363, p1364, p1365) -- name: towerDuet
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_316, (copy) v_u_1049, (copy) v_u_931, (copy) v_u_16, (copy) v_u_17
	local v1366 = p1361.v
	local v1367 = p1363.key == "enryu" and p1363 and p1363 or p1364
	if v1367 == p1363 then
		p1363 = p1364 or p1363
	end
	local v1368 = p1362.link == "redriver"
	local v1369 = v1367.awake
	if v1369 then
		v1369 = p1363.awake
	end
	local v1370 = p1362.time
	local v1371 = p1362.kind == "art_pair"
	if not v1371 then
		v1366:AbilityName(v1367, v_u_1.HighArts.ComboName(p1362.link))
	end
	local v1372, v1373 = v_u_2.Begin(v1366, p1362, v1367, p1363, p1365)
	if not v1373 then
		if v1371 then
			v_u_316(p1361, v1368 and "tidecast" or "stormcast", v1370, 0.23, v1369 and 0.79 or 1.14, 2)
			v_u_316(p1361, v1368 and (v1369 and "voidpass" or "glasspass") or "impactpass", v1370 + (v1369 and 0.27 or 0.2), 0.18, v1369 and 1.21 or 0.94, 2)
		else
			local v1374 = v_u_316
			local v1375
			if v1368 then
				v1375 = v1369 and "voidend" or "tidehit"
			else
				v1375 = v1369 and "impactend" or "impacthit"
			end
			v1374(p1361, v1375, v1370, 0.33, v1369 and 0.87 or 1.04, 3)
			if not v1366.reducedLayers then
				local v1376 = v_u_316
				local v1377
				if v1368 then
					v1377 = v1369 and "tideend" or "glasshit"
				else
					v1377 = v1369 and "stormend" or "sunpass"
				end
				v1376(p1361, v1377, v1370 + 0.085, 0.15, v1369 and 1.24 or 1.09, 2)
			end
		end
	end
	if v1372 or not v1366.c.p.settings.fx then
		return
	else
		local v1378, v1379 = v1366:Point(v1367.id)
		local v1380, v1381 = v1366:Point(p1363.id)
		local v1382, v1383 = v1366:Point(p1365.id)
		local v_u_1384 = (v1378 + v1380) * 0.5 < v1382 and 1 or -1
		local v1385 = v1366.reducedLayers
		local v1386 = Color3.fromHex
		local v_u_1387 = v1386("f40b3e")
		local v_u_1388 = v1386("ffac82")
		local v_u_1389 = v1368 and v1386("0851d9") or v1386("ff600c")
		local v_u_1390 = v1368 and v1386("62faff") or v1386("ffed72")
		local v_u_1391, _, v1392, v1393, v1394, v1395, _, v1396 = v_u_1049(p1361, { v_u_1389, v_u_1390 }, v1370)
		local _, _, v1397, v1398, _, v1399, _, v1400 = v_u_1049(p1361, { v_u_1387, v_u_1388 }, v1370)
		local function v1406(p1401, p1402, p1403, p1404, p1405) -- name: vortex
			-- upvalues: (copy) v_u_1391, (copy) v_u_1389, (ref) v_u_931, (copy) v_u_1390, (copy) v_u_1384, (copy) v_u_1387
			v_u_1391(0, v_u_1389, p1404, p1405, p1401, p1402, p1403 * 1.9, p1403 * 1.9, 0, 0, 1, 0.78, 0, 0, "open")
			v_u_1391(24, v_u_931, p1404, p1405, p1401, p1402, p1403 * 0.78, p1403 * 0.78, 0, 0, 1, 0.98, 0, 0, "open")
			v_u_1391(6, v_u_1390, p1404, p1405, p1401, p1402, p1403, p1403, 0, -340 * v_u_1384, 0.64, 0.95, 0, 0, "open")
			v_u_1391(56, v_u_1387, p1404 + 0.04, p1405 - 0.04, p1401, p1402, p1403 * 1.22, p1403 * 1.22, 62, 280 * v_u_1384, 0.74, 1, 0, 0, "open")
		end
		local function v1422(p1407, p1408, p1409, p1410) -- name: fracture
			-- upvalues: (ref) v_u_16, (ref) v_u_17, (copy) v_u_1391, (copy) v_u_1388, (copy) v_u_1390
			for v1411 = 1, p1410 do
				local v1412 = v1411 * 2 * 3.141592653589793 / p1410 + 0.31
				local v1413 = v_u_16(v1412) * p1409
				local v1414 = v_u_17(v1412) * p1409 * 0.84
				local v1415 = v_u_1391
				local v1416 = v1411 % 2 == 0 and v_u_1388 or v_u_1390
				local v1417 = v1411 * 0.008
				local v1418 = p1407 + v1413 * 0.54
				local v1419 = p1408 + v1414 * 0.54
				local v1420 = p1409 * 1.16
				local v1421 = math.atan2(v1414, v1413)
				v1415(9, v1416, v1417, 0.38, v1418, v1419, v1420, 42, math.deg(v1421), 0, 1.17, 0.96, v1413 * 0.19, v1414 * 0.19)
			end
		end
		if v1371 then
			v1399(5, 0, 0.36, v1378, v1379 + 52, 130, 34, 0, 1.44)
			v1395(5, 0, 0.36, v1380, v1381 + 52, 130, 34, 0, 1.44)
			if v1368 then
				local v1423 = v1382 - v_u_1384 * (v1369 and 0 or 138)
				local v1424 = v1383 - (v1369 and 164 or 8)
				v1394(20, 0, 0.31, v1380, v1381, v1423, v1424, 155, 86, v1369 and 88 or -61, 0)
				p1361.rain:shoot(v1378, v1379, v1423, v1424, v1370, 0.3, 193, v1369 and -35 or 72)
				v1406(v1423, v1424, v1369 and 185 or 118, 0.115, 0.39)
				if v1369 then
					v1395(5, 0.14, 0.38, v1382, v1383 + 52, 272, 52, 0, 0.52)
					for v1425 = -1, 1 do
						p1361.rain:shoot(v1382 + v1425 * 128, v1383 - 165 + math.abs(v1425) * 28, v1382, v1383, v1370 + 0.29, 0.19, 129, 0)
					end
					v1394(20, 0.27, 0.21, v1382, v1383 + 79, v1382, v1383 - 15, 108, 77, 0, 0)
				else
					p1361.rain:shoot(v1423, v1424, v1382, v1383, v1370 + 0.29, 0.19, 121, 0)
					v1394(3, 0.26, 0.24, v1423, v1424, v1382, v1383, 100, 59, -43, -125)
					v1394(3, 0.26, 0.24, v1423, v1424, v1382, v1383, 100, 59, 43, 125)
				end
			else
				local v1426 = v1382 - v_u_1384 * (v1369 and 96 or 172)
				local v1427 = v1383 - (v1369 and 100 or 0)
				p1361.rain:shoot(v1378, v1379, v1426, v1427, v1370, 0.235, 197, 64)
				v1394(17, 0.045, 0.295, v1380, v1381, v1426, v1427, 185, 96, -32, 0)
				if v1369 then
					for v1428 = -1, 1, 2 do
						local v1429 = v1382 + v1428 * v_u_1384 * 96
						local v1430 = v1383 + v1428 * 100
						v_u_1391(28, v1428 == 1 and v_u_1390 and v_u_1390 or v_u_1387, 0.12, 0.38, v1429, v1430, 138, 138, v1428 * 45, v1428 * 128, 0.62, 1, 0, 0, "open")
						p1361.rain:shoot(v1429, v1430, v1382, v1383, v1370 + 0.32, 0.16, 117, 0)
					end
					v_u_1391(22, v_u_1388, 0.18, 0.32, v1382, v1383, 264, 264, 30, 60, 0.39, 0.74, 0, 0, "open")
					v1394(18, 0.29, 0.2, v1426, v1427, v1382, v1383, 225, 100, 0, 0)
				else
					v1399(5, 0.15, 0.34, v1426, v1427, 62, 180, 0, 0.64)
					p1361.rain:shoot(v1426, v1427 + -51, v1382, v1383, v1370 + 0.32, 0.16, 137, 0)
					p1361.rain:shoot(v1426, v1427 + 51, v1382, v1383, v1370 + 0.32, 0.16, 137, 0)
					v1394(17, 0.32, 0.17, v1426, v1427, v1382, v1383, 206, 111, 0, 0)
				end
			end
		elseif v1368 then
			if v1369 then
				v1393(0, v1382, v1383 - 188, v1382, v1383 + 63, 109, 0.24)
				for v1431 = -1, 1, 2 do
					v_u_1391(56, v1431 == 1 and v_u_1390 and v_u_1390 or v_u_1387, 0, 0.44, v1382, v1383, 172, 172, v1431 * 113, v1431 * 165, 1.85, 0.97)
					v_u_1391(20, v_u_1390, 0.055, 0.47, v1382, v1383 + 30, 148, 62, v1431 * 18 + -90, 0, 0.22, 1, v1431 * 83, -201, "fall")
				end
				v1395(5, 0.035, 0.56, v1382, v1383 + 52, 135, 39, 0, 2.72)
				v1400(13, 0.065, v1382, v1383, 174, 10, 36, 105, 0.6)
			else
				v1398(0, v1382 - v_u_1384 * 153, v1383 - 7, v1382 + v_u_1384 * 120, v1383, 53, 0.21)
				v_u_1391(6, v_u_1390, 0.025, 0.42, v1382, v1383, 108, 108, 0, 244 * v_u_1384, 1.97, 0.93)
				v1396(13, 0.03, v1382, v1383, 119, 7, 35, 58, 0.53)
			end
			v1392(0, v1382, v1383, v1369 and 288 or 194, v1369 and 85 or -8)
			v1399(5, 0.12, 0.47, v1382, v1383 + 47, 106, 28, 0, 1.38)
		else
			if v1369 then
				v1398(0, v1382 - v_u_1384 * 155, v1383 - 162, v1382 + v_u_1384 * 126, v1383 + 132, 92, 0.25)
				v1393(0.02, v1382 - v_u_1384 * 131, v1383 + 117, v1382 + v_u_1384 * 131, v1383 - 117, 66, 0.2)
				v1422(v1382, v1383, 169, v1385 and 5 or 8)
				v_u_1391(22, v_u_1390, 0.05, 0.47, v1382, v1383, 120, 120, 30, -30, 2.67, 0.95)
				v1400(13, 0.04, v1382, v1383, 190, 11, 54, 49, 0.62)
			else
				v1393(0, v1382 - v_u_1384 * 216, v1383, v1382 + v_u_1384 * 112, v1383, 91, 0.24)
				for v1432 = 0, 2 do
					v_u_1391(5, v1432 == 1 and v_u_1387 and v_u_1387 or v_u_1390, v1432 * 0.045, 0.39, v1382, v1383, 61, 155, 0, 0, 1.54, 0.98, v_u_1384 * (v1432 * 39 + 52), 0)
				end
				v1422(v1382, v1383, 114, 5)
			end
			v1397(0, v1382, v1383, v1369 and 310 or 241, v1369 and 42 * v_u_1384 or 0)
			v1396(11, 0.04, v1382, v1383, v1369 and 199 or 136, 8, 30, 50, 0.49)
		end
	end
end
function v_u_8.duet(p1434, p1435, p1436, p1437) -- name: duet
	-- upvalues: (copy) v_u_1433, (copy) v_u_1357, (copy) v_u_1360, (copy) v_u_6, (copy) v_u_7, (copy) v_u_5, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1, (copy) v_u_316, (copy) v_u_2, (copy) v_u_10, (copy) v_u_1260, (copy) v_u_15, (copy) v_u_1049, (copy) v_u_16, (copy) v_u_17
	local v1438 = p1434.v
	local v1439 = v1438.unitMap[p1435.partner]
	if v1439 then
		if p1435.link == "redriver" or p1435.link == "redlight" then
			return v_u_1433(p1434, p1435, p1436, v1439, p1437)
		else
			local v1440 = v_u_1357[p1435.link]
			local v1441 = v_u_1360[p1435.link]
			if v1440 and v1441 then
				local v1442
				if p1435.link == "rivals" or (p1435.link == "slayers" or (p1435.link == "train" or (p1435.link == "trio" or (v_u_6.Duet(p1435.link) or v_u_7.Duet(p1435.link))))) then
					local v1443
					if v_u_7.Duet(p1435.link) then
						v1443, v1442 = v_u_7.Combo(v1438, p1435, p1436, v1439, p1437)
					elseif v_u_6.Duet(p1435.link) then
						v1443, v1442 = v_u_6.Combo(v1438, p1435, p1436, v1439, p1437)
					elseif p1435.link == "trio" then
						v1443, v1442 = v_u_5.Combo(v1438, p1435, p1436, v1439, p1437)
					else
						v1443, v1442 = (p1435.link == "rivals" and v_u_3 or v_u_4).Begin(v1438, p1435, p1436, v1439, p1437)
					end
					if v1443 or v1442 then
						local v1444 = p1435.kind == "art_pair"
						if not v1444 then
							v1438:AbilityName(v1439, v_u_1.HighArts.ComboName(p1435.link))
						end
						if not v1442 then
							v_u_316(p1434, v1440[2] .. (v1444 and "cast" or "end"), p1435.time, v1444 and 0.21 or 0.32, v1444 and 1.13 or 0.92, 3)
						end
						return
					end
				else
					v1442 = false
				end
				if (p1435.link == "seoul" or p1435.link == "power") and (p1436.awake and true or false) == (v1439.awake and true or false) then
					local v1445 = p1436.key == "sage" and p1436 and p1436 or v1439
					local v1446 = v1445 == p1436 and v1439 and v1439 or p1436
					if v1445.key == "sage" and v1446.key == (p1435.link == "seoul" and "arbiter" or "urek") then
						local v1447
						v1447, v1442 = v_u_2.Begin(v1438, p1435, v1445, v1446, p1437)
						if v1447 then
							local v1448 = p1435.kind == "art_pair"
							if not v1448 then
								v1438:AbilityName(v1445, v_u_1.HighArts.ComboName(p1435.link))
							end
							if not v1442 then
								v_u_316(p1434, v1440[2] .. (v1448 and "cast" or "end"), p1435.time, v1448 and 0.21 or 0.32, v1448 and 1.13 or 0.92, 3)
							end
							return
						end
					end
				end
				local v1449 = v_u_10[p1436.key] or (v_u_1260[p1436.element] or v_u_15)
				local v1450 = v_u_10[v1439.key] or (v_u_1260[v1439.element] or v_u_15)
				local v1451 = p1435.time
				local v1452, v1453 = v1438:Point(p1437.id)
				local v1454, v1455 = v1438:Point(p1436.id)
				local v1456, v1457 = v1438:Point(v1439.id)
				local v1458 = v_u_1.HighArts.Kind(p1435.link)
				local v1459, _, v1460, v1461, v1462, v1463, v1464, v1465, v1466, _, _ = v_u_1049(p1434, { v1449[1], v1450[2] }, v1451)
				local _, _, _, v1467, v1468, v1469, v1470, v1471 = v_u_1049(p1434, { v1450[1], v1449[2] }, v1451)
				if p1435.kind == "art_pair" then
					if not v1442 then
						v1466(v1440[2] .. "cast", 0, 0.21, 1.13)
					end
					v1461(0, v1454, v1455, v1456, v1457, 68, 0.34, 48)
					v1463(5, 0, 0.46, v1454, v1455 + 51, 146, 54, 0, 1.38)
					v1469(5, 0, 0.46, v1456, v1457 + 51, 146, 54, 0, 1.38)
					v1462(v1441[1], 0.035, 0.46, v1454, v1455, v1452, v1453, 163, 95, 126, 54)
					v1468(v1441[2], 0.075, 0.42, v1456, v1457, v1452, v1453, 163, 95, -47, -54)
					local v1472 = p1435.third
					if v1472 then
						v1472 = v1438.unitMap[p1435.third]
					end
					if v1472 then
						local v1473, v1474 = v1438:Point(v1472.id)
						v1463(5, 0, 0.46, v1473, v1474 + 51, 146, 54, 0, 1.38)
						v1462(v1441[1], 0.055, 0.43, v1473, v1474, v1452, v1453, 163, 95, 40, 0)
					end
				else
					v1438:AbilityName(v1439, v_u_1.HighArts.ComboName(p1435.link))
					if not v1442 then
						v1466(v1440[2] .. "end", 0, 0.32, 0.92, 3)
					end
					if v1458 == "ward" then
						for _, v1475 in pairs(v1438.unitMap) do
							if v1475.side ~= p1436.side or ((v1475.hp or 0) <= 0 or v1475.summoned) then
								continue
							end
							local v1476, v1477 = v1438:Point(v1475.id)
							v1463(5, 0, 0.56, v1476, v1477 + 51, 123, 45, 0, 1.33)
							v1459(v1441[1], v1449[2], 0.02, 0.73, v1476, v1477, 135, 154, v1441[3], 0, 1.19, 0.89, 0, -36, "open")
							v1459(v1441[2], v1450[2], 0.04, 0.75, v1476, v1477 + 28, 83, 88, -v1441[3], 0, 1.32, 0.96, 0, -131, "open")
						end
					elseif p1435.link == "power" then
						for v1478 = -1, 1 do
							v1467(math.abs(v1478) * 0.05, v1452 + v1478 * 177, v1453 - 256, v1452, v1453 + 23, 116, 0.36, 9)
						end
						v1461(0.05, v1452, v1453 - 294, v1452, v1453 + 64, 222, 0.4, v1441[1])
					elseif p1435.link == "blades" or p1435.link == "martial" then
						v1465(13, 0.04, v1452, v1453, 255, 17, 47, 64, 0.83)
						v1470(0.03, v1452, v1453, 331, 37, -1)
						v1464(0.125, v1452, v1453, 358, -37, 1)
					elseif p1435.link == "retries" or p1435.link == "authors" then
						v1463(30, 0, 0.76, v1452, v1453, 303, 303, -144, 0.32)
						v1469(28, 0.13, 0.53, v1452, v1453, 137, 137, 146, 1.94)
					elseif v1458 == "curse" then
						v1463(4, 0, 0.71, v1452, v1453, 314, 314, -68, 0.68)
						for v1479 = -1, 1 do
							v1467(math.abs(v1479) * 0.053, v1452 + v1479 * 189, v1453 - 124, v1452 - v1479 * 189, v1453 + 105, 113, 0.39, v1441[1])
						end
						v1465(v1441[2], 0.08, v1452, v1453, 182, 7, 46)
					else
						local v1480 = v1441[3]
						local v1481 = math.rad(v1480)
						local v1482 = v_u_16(v1481) * 203
						local v1483 = v_u_17(v1481) * 203
						v1461(0, v1452 - v1482, v1453 - v1483, v1452 + v1482, v1453 + v1483, 148, 0.38, v1441[1])
						v1467(0.064, v1452 - v1482, v1453 + v1483, v1452 + v1482, v1453 - v1483, 155, 0.43, v1441[2])
						v1471(v1441[1], 0.06, v1452, v1453, 208, 8, 47)
					end
					if v1458 ~= "ward" then
						v1460(0.063, v1452, v1453, 396, -11)
					end
				end
			else
				return
			end
		end
	else
		return
	end
end
local v_u_1484 = {
	["shadow"] = {
		3,
		10,
		32,
		87,
		"fangpass",
		0.07
	},
	["sage"] = {
		8,
		9,
		68,
		116,
		"gusthit",
		0.09
	},
	["cheon"] = {
		10,
		22,
		61,
		-65,
		"glasspass",
		0.11
	},
	["thomas"] = {
		16,
		5,
		6,
		0,
		"ironhit",
		0.15
	},
	["urek"] = {
		24,
		40,
		0,
		60,
		"firepass",
		0.12
	},
	["gun"] = {
		7,
		16,
		21,
		0,
		"ironpass",
		0.06
	},
	["goo"] = {
		3,
		56,
		41,
		101,
		"glasshit",
		0.17
	},
	["jooheon"] = {
		15,
		14,
		18,
		91,
		"ironpass",
		0.14
	},
	["irene"] = {
		30,
		11,
		0,
		144,
		"glasshit",
		0.09
	},
	["blade"] = {
		3,
		24,
		52,
		71,
		"sunhit",
		0.09
	},
	["waveborn"] = {
		20,
		32,
		0,
		51,
		"voidpass",
		0.14
	},
	["artisan"] = {
		10,
		40,
		75,
		43,
		"firehit",
		0.15
	},
	["beast"] = {
		26,
		26,
		51,
		0,
		"impactpass",
		0.06
	},
	["arbiter"] = {
		48,
		20,
		12,
		42,
		"gustpass",
		0.115
	},
	["gongja"] = {
		10,
		30,
		42,
		0,
		"clock",
		0.17
	},
	["chung"] = {
		3,
		12,
		24,
		92,
		"bloompass",
		0.14
	},
	["gunhee"] = {
		7,
		22,
		0,
		0,
		"sunpass",
		0.08
	},
	["hansoo"] = {
		3,
		27,
		65,
		-21,
		"firepass",
		0.09
	},
	["yuri"] = {
		10,
		21,
		11,
		40,
		"rootpass",
		0.09
	},
	["karaka"] = {
		15,
		21,
		38,
		-39,
		"ironhit",
		0.15
	},
	["white"] = {
		56,
		19,
		55,
		93,
		"spiritpass",
		0.09
	},
	["johan"] = {
		56,
		18,
		36,
		54,
		"glasshit",
		0.18
	},
	["chloe"] = {
		11,
		12,
		0,
		94,
		"glasspass",
		0.16
	},
	["evan"] = {
		14,
		28,
		9,
		126,
		"bloompass",
		0.11
	},
	["minbyung"] = {
		24,
		4,
		0,
		82,
		"sunhit",
		0.15
	},
	["endorsi"] = {
		1,
		4,
		12,
		133,
		"spiritpass",
		0.04
	},
	["desir"] = {
		11,
		22,
		22,
		46,
		"voidhit",
		0.16
	}
}
function v_u_8.Event(p1485, p1486, p1487, p1488) -- name: Event
	-- upvalues: (copy) v_u_1277, (copy) v_u_1290, (copy) v_u_1311, (copy) v_u_1335, (copy) v_u_1356, (copy) v_u_305, (copy) v_u_10, (copy) v_u_1484, (copy) v_u_1049, (copy) v_u_1, (copy) v_u_1110
	if p1487 and p1488 then
		if p1486.kind == "art_pair" or p1486.kind == "art_finish" then
			p1485:duet(p1486, p1487, p1488)
			return
		elseif p1487.look then
			return
		elseif p1487.key == "chung" then
			return v_u_1277(p1485, p1486, p1487, p1488)
		else
			local v1489
			if p1487 then
				if (p1487.key or p1487.copiedKey) == "reader" then
					v1489 = not p1487.look
				else
					v1489 = false
				end
			else
				v1489 = p1487
			end
			if v1489 then
				return v_u_1290(p1485, p1486, p1487, p1488)
			else
				local v1490
				if p1487 then
					if p1487.key == "shadow" then
						v1490 = not p1487.look
					else
						v1490 = false
					end
				else
					v1490 = p1487
				end
				if v1490 then
					return v_u_1311(p1485, p1486, p1487, p1488)
				else
					local v1491
					if p1487 then
						if p1487.key == "enryu" then
							v1491 = not p1487.look
						else
							v1491 = false
						end
					else
						v1491 = p1487
					end
					if v1491 then
						return v_u_1335(p1485, p1486, p1487, p1488)
					else
						local v1492
						if p1487 then
							if p1487.key == "regressor" then
								v1492 = not p1487.look
							else
								v1492 = false
							end
						else
							v1492 = p1487
						end
						if v1492 then
							return v_u_1356(p1485, p1486, p1487, p1488)
						else
							local v1493 = p1487.key
							local v1494 = v_u_305[v1493]
							if v1494 then
								local v1495 = p1485.v
								local v1496 = v_u_10[v1493]
								local v1497, v1498 = v1495:Point(p1488.id)
								local v1499, v1500 = v1495:Point(p1487.id)
								local v1501 = p1486.time
								local v1502 = (p1487.attackCount or 0) % 2 == 0 and 1 or -1
								local v1503 = v_u_1484[v1493]
								local v1504, _, v1505, v1506, v1507, v1508, v1509, v1510, v1511, v1512, v1513 = v_u_1049(p1485, v1496, v1501)
								if p1486.kind == "attack" then
									local v1514 = v_u_1.Kit(v1493, p1487.awake)
									local v1515 = v1514.hits and v1514.hits[1][1] or 0.32
									local v1516 = v1494[1] .. "pass"
									local v1517 = v1515 - 0.22
									v1511(v1516, math.max(0, v1517), 0.145, v1494[6], 1)
									v1511(v1494[1] .. "hit", v1515, 0.15, v1494[6], 1)
									if p1487.role == "fighter" or p1487.role == "tank" then
										v1504(v1503[1], v1512, v1515 - 0.128, 0.29, v1497, v1498, 196, 151, v1503[3] * v1502, -47 * v1502, 1.22)
										v1504(v1503[1], v1513, v1515 - 0.097, 0.21, v1497, v1498, 172, 114, v1503[3] * v1502, -47 * v1502, 1.22)
									else
										v1507(v1503[1], 0.025, v1515, v1499, v1500, v1497, v1498, 111, 64, v1503[4] * 0.52)
									end
									v1505(v1515, v1497, v1498, 113, v1503[3] * v1502)
								elseif p1486.kind == "art_proc" then
									v1511(v1494[1] .. "hit", 0.03, 0.21, v1494[6] * 0.87)
									v1511(v1503[5], v1503[6], 0.148, v1494[6])
									if v1493 == "thomas" or (v1493 == "urek" or (v1493 == "irene" or (v_u_1110[v1493] or (v1493 == "gunhee" or v1493 == "karaka")))) then
										v1498 = v1500
										v1497 = v1499
									end
									local v1518 = v1503[2]
									if v1518 == 5 or (v1518 == 22 or (v1518 == 30 or (v1518 == 4 or v1518 == 28))) then
										v1508(v1518, 0, 0.65, v1497, v1498, 167, 166, v1502 * 65, 1.21)
										v1510(1, 0.06, v1497, v1498, 121, 6, 33, 88)
										return
									end
									if v1518 ~= 12 then
										if v1518 == 40 or (v1518 == 27 or v1518 == 21) then
											for v1519 = -1, 1 do
												v1504(v1518, v1519 == 0 and v1513 and v1513 or v1512, math.abs(v1519) * 0.04, 0.48, v1497 + v1519 * 53, v1498 + 48, 172, 111, v1518 == 40 and 0 or v1519 * 17 + -90, 0, 1.37, 1, 0, -83)
											end
											return
										elseif v1518 == 19 or v1518 == 14 then
											v1507(v1518, 0, 0.55, v1497, v1498, v1499, v1500, 148, 85, 119)
											v1510(v1518, 0, v1497, v1498, 143, 6, 38, 61)
											return
										elseif v1518 == 32 or v1518 == 20 then
											v1508(v1518, 0, 0.54, v1497, v1498, 228, 196, -91, 0.61)
											v1505(0.19, v1497, v1498, 196, 18)
											return
										elseif v1518 == 9 then
											v1506(0, v1497 + 84, v1498 - 215, v1497, v1498 + 31, 115, 0.36, 9)
											v1508(5, 0.02, 0.36, v1497, v1498 + 37, 146, 41, 0, 1.97)
											return
										elseif v1518 == 16 or v1518 == 24 then
											v1504(v1518, v1513, 0, 0.47, v1497, v1498, 218, 242, 0, 0, 1.24)
											v1505(0.01, v1497, v1498, 272, 11)
											v1510(2, 0, v1497, v1498, 169, 8, 46)
										else
											v1504(v1518, v1512, 0, 0.41, v1497, v1498, 248, 171, v1503[3] * -1, -21, 1.26, 1, -32, -16)
											v1504(v1518, v1513 or v1512, 0.1, 0.41, v1497, v1498, 248, 171, v1503[3] * 1, 21, 1.26, 1, 32, -16)
											v1505(0.08, v1497, v1498, 209, -12)
										end
									end
									v1504(12, v1513, 0, 0.46, v1497, v1498, 127, 137, 0, 51, 1.53, 0.9)
									v1510(13, 0, v1497, v1498, 163, 9, 27, v1503[4])
									if v1493 == "chung" then
										v1509(0.04, v1497, v1498, 222, -17, v1502)
										return
									end
								elseif p1486.kind == "legend_finish" then
									local v1520 = p1485.casts[p1487.id]
									if v1520 and not v1520.done then
										p1485:Contact(p1487, p1488.id, v1501, true)
									end
								end
							else
								return
							end
						end
					end
				end
			end
		end
	else
		return
	end
end
local v_u_1521 = {
	{
		10,
		"steel",
		"ambush",
		44,
		1.32
	},
	{
		26,
		"fang",
		"fang",
		65,
		1.07
	},
	{
		3,
		"iron",
		"cleave",
		98,
		0.78
	},
	{
		26,
		"frost",
		"tundra",
		26,
		0.81
	},
	{
		16,
		"stone",
		"hammer",
		77,
		0.7
	},
	{
		48,
		"tide",
		"coil",
		86,
		1.21
	},
	{
		3,
		"steel",
		"cross",
		27,
		0.86
	},
	{
		27,
		"fire",
		"wyrm",
		95,
		0.71
	},
	{
		21,
		"root",
		"moonroot",
		24,
		0.76
	},
	{
		16,
		"iron",
		"piston",
		30,
		0.7
	},
	{
		11,
		"glass",
		"prism",
		110,
		0.82
	},
	{
		29,
		"sun",
		"edict",
		104,
		0.84
	},
	{
		9,
		"storm",
		"plunge",
		114,
		0.93
	},
	{
		30,
		"iron",
		"bell",
		73,
		0.65
	},
	{
		40,
		"fire",
		"siege",
		128,
		0.86
	},
	{
		19,
		"void",
		"hydra",
		133,
		0.75
	},
	{
		3,
		"steel",
		"scissors",
		54,
		1.21
	},
	{
		11,
		"glass",
		"ray",
		80,
		1.26
	},
	{
		27,
		"fire",
		"bite",
		27,
		1.28
	},
	{
		40,
		"fire",
		"ember",
		123,
		1.36
	},
	{
		19,
		"frost",
		"trail",
		45,
		1.26
	},
	{
		17,
		"frost",
		"glacier",
		35,
		0.71
	},
	{
		1,
		"spirit",
		"wisp",
		131,
		1.31
	},
	{
		14,
		"fire",
		"fan",
		71,
		1.11
	},
	{
		12,
		"root",
		"maw",
		28,
		0.93
	},
	{
		21,
		"root",
		"thorn",
		0,
		1.12
	},
	{
		11,
		"iron",
		"rivet",
		13,
		1.16
	},
	{
		17,
		"iron",
		"anvil",
		93,
		0.76
	},
	{
		15,
		"tide",
		"anchor",
		-46,
		0.85
	},
	{
		20,
		"tide",
		"pinch",
		31,
		0.73
	},
	{
		11,
		"glass",
		"dive",
		118,
		0.91
	},
	{
		10,
		"sun",
		"banner",
		44,
		1.09
	},
	{
		14,
		"gust",
		"wind",
		58,
		1.21
	},
	{
		27,
		"fang",
		"rails",
		19,
		0.88
	},
	{
		14,
		"fire",
		"wing",
		99,
		0.81
	},
	{
		32,
		"void",
		"sink",
		41,
		0.65
	},
	{
		40,
		"fire",
		"phoenix",
		109,
		0.83
	},
	{
		20,
		"tide",
		"breaker",
		42,
		0.79
	},
	{
		21,
		"root",
		"canopy",
		104,
		0.74
	},
	{
		24,
		"sun",
		"crown",
		97,
		0.86
	},
	{
		26,
		"void",
		"leap",
		97,
		1.12
	},
	{
		17,
		"stone",
		"keep",
		21,
		0.69
	},
	{
		16,
		"impact",
		"tusks",
		34,
		0.71
	},
	{
		21,
		"root",
		"decay",
		76,
		0.63
	},
	{
		12,
		"root",
		"spores",
		108,
		0.97
	},
	{
		10,
		"iron",
		"sting",
		129,
		1.14
	},
	{
		3,
		"frost",
		"shogun",
		0,
		0.87
	},
	{
		19,
		"spirit",
		"eclipse",
		143,
		0.79
	}
}
local v_u_1522 = {
	{
		10,
		"stone",
		"sentinel",
		32,
		1.13
	},
	{
		26,
		"fire",
		"azure",
		48,
		0.88
	},
	{
		16,
		"tide",
		"bastion",
		63,
		0.68
	},
	{
		27,
		"fire",
		"magma",
		131,
		0.73
	},
	{
		9,
		"storm",
		"eel",
		89,
		0.96
	},
	{
		3,
		"root",
		"venom",
		47,
		0.78
	},
	{
		26,
		"gust",
		"blizzard",
		86,
		0.73
	},
	{
		3,
		"void",
		"ink",
		84,
		0.85
	},
	{
		40,
		"sun",
		"barrage",
		115,
		0.77
	},
	{
		32,
		"void",
		"rift",
		88,
		0.66
	}
}
local v_u_1523 = {
	["shadow"] = {
		10,
		"void",
		"shade",
		59,
		0.83
	},
	["regressor"] = {
		3,
		"steel",
		"reprise",
		76,
		0.78
	},
	["twin"] = {
		27,
		"fire",
		"binary",
		126,
		0.86
	}
}
local v_u_1524 = {
	20,
	"tide",
	"abyss",
	135,
	0.62
}
local v_u_1525 = {
	19,
	"fire",
	"blackSun",
	121,
	0.68
}
local function v_u_1530(p1526, p1527) -- name: enemyStyle
	-- upvalues: (copy) v_u_1525, (copy) v_u_935, (copy) v_u_1524, (copy) v_u_932, (copy) v_u_1523, (copy) v_u_1522, (copy) v_u_1521, (copy) v_u_1260, (copy) v_u_15, (copy) v_u_933, (copy) v_u_934
	if p1527.art == "IronEclipse" then
		return v_u_1525, v_u_935
	end
	if p1527.side == 2 and (p1526.v.packet and p1526.v.packet.mode == "world") then
		return v_u_1524, v_u_932
	end
	local v1528 = v_u_1523[p1527.raidBoss] or v_u_1522[p1527.rushBoss] or (v_u_1521[(p1527.row or 0) + 1] or v_u_1521[1])
	local v1529 = v_u_1260[p1527.element] or v_u_15
	if p1527.rushBoss == 2 then
		return v1528, v_u_932
	end
	if p1527.row == 43 or p1527.row == 8 then
		return v1528, v_u_933
	end
	if p1527.row == 6 then
		v1529 = v_u_934
	end
	return v1528, v1529
end
function v_u_8.Omen(p1531, p1532, p1533, p1534) -- name: Omen
	-- upvalues: (copy) v_u_1530, (copy) v_u_1049, (copy) v_u_1524, (copy) v_u_931
	local v1535 = p1531.v
	local v1536, v1537 = v_u_1530(p1531, p1532)
	local v1538, _, v1539, v1540, _, v1541, _, v1542, v1543, _, _ = v_u_1049(p1531, v1537, p1533, true)
	local v1544, v1545 = v1535:Point(p1532.id)
	v1543(v1536[2] .. (p1534 and "end" or "cast"), 0, p1534 and 0.38 or 0.27, 0.79, 3)
	if p1534 then
		for _, v1546 in pairs(v1535.unitMap) do
			if v1546.side == p1532.side or (v1546.hp or 0) <= 0 then
				continue
			end
			local v1547, v1548 = v1535:Point(v1546.id)
			v1540(0, v1547, v1548 - 246, v1547, v1548 + 53, 134, 0.44, v1536 == v_u_1524 and 48 or 9)
			v1539(0.06, v1547, v1548, 234)
			v1542(11, 0, v1547, v1548, 122, 5, 25)
		end
	else
		v1541(4, 0, 1.05, v1544, v1545 - 112, 286, 247, -96, 1.29)
		v1538(0, v_u_931, 0, 1.02, v1544, v1545 - 112, 274, 268, 0, 0, 1.48, 1, 0, 0, "soft")
		v1541(v1536 == v_u_1524 and 20 or 3, 0.08, 0.91, v1544, v1545 - 112, 182, 183, 179, 1.23)
	end
end
function v_u_8.Enemy(p1549, p1550, p1551, p1552, p1553, p_u_1554) -- name: Enemy
	-- upvalues: (copy) v_u_1530, (copy) v_u_1524, (copy) v_u_1525, (copy) v_u_1049, (copy) v_u_1105, (copy) v_u_931
	local v1555 = p1549.v
	local v1556, v1557 = v_u_1530(p1549, p1550)
	local v1558, v1559, v1560, v1561, v1562 = table.unpack(v1556)
	local v_u_1563, v_u_1564 = v1555:Point(p1550.id)
	local v_u_1565, v_u_1566 = v1555:Point(p1551 or p1550.target)
	local v1567 = p1550.boss or p1550.raidBoss or (p1550.rushBoss or (v1556 == v_u_1524 and true or v1556 == v_u_1525))
	local v_u_1568, v1569, _, v1570, v_u_1571, v1572, v1573, v1574, v1575, v_u_1576, v_u_1577 = v_u_1049(p1549, v1557, p1552, true)
	local v1578 = p_u_1554 - 0.26
	local v_u_1579 = math.max(0.01, v1578)
	local v_u_1580 = p_u_1554 + 0.19
	local v1581 = v_u_1563 < v_u_1565 and 1 or -1
	local v1582 = v1555.views[p1550.id]
	if v1582 then
		v1582 = v1555.views[p1550.id].guardMove
	end
	if v_u_1105.audio(v1555, p1550, p1552, p1553, false, p_u_1554) then
		return
	else
		v1575(v1559 .. (p1553 and "cast" or "pass"), 0, p1553 and 0.25 or (v1567 and 0.117 or 0.079), v1562, p1553 and 2 or 1)
		if v1582 then
			if p1553 then
				v1575(v1559 .. "pass", p_u_1554 - 0.19, 0.2, v1562 * 1.06)
			end
			return
		elseif v1555.c.p.settings.fx then
			if p1553 then
				if v1567 then
					v_u_1568(0, v_u_931, 0, v_u_1580, v_u_1565, v_u_1566 - 44, 738, 566, 0, 0, 1.08, 0.62, 0, 0, "soft", 0, 1)
					v1569(0, v_u_1563, v_u_1564, 346, 331, v_u_1580)
					v1575(v1559 .. "pass", v_u_1579, 0.15, v1562 * 1.12)
				end
				local function v1589(p1583, p1584, p1585, p1586) -- name: fall
					-- upvalues: (copy) v_u_1571, (copy) p_u_1554, (copy) v_u_1565, (copy) v_u_1566
					for v1587 = 1, p1584 do
						local v1588 = v1587 - (p1584 + 1) * 0.5
						v_u_1571(p1583, math.abs(v1588) * 0.023, p_u_1554, v_u_1565 + v1588 * p1585, v_u_1566 - 222 - math.abs(v1588) * 24, v_u_1565 + v1588 * p1585 * 0.51, v_u_1566, p1586, p1586 * 0.5, 0)
					end
				end
				local function v1596(p1590, p1591, p1592, p1593) -- name: fans
					-- upvalues: (copy) v_u_1571, (copy) p_u_1554, (copy) v_u_1563, (copy) v_u_1564, (copy) v_u_1565, (copy) v_u_1566
					for v1594 = 1, p1591 do
						local v1595 = v1594 - (p1591 + 1) * 0.5
						v_u_1571(p1590, math.abs(v1595) * 0.04, p_u_1554, v_u_1563, v_u_1564 - 32, v_u_1565, v_u_1566 + v1595 * 21, p1593, p1593 * 0.55, v1595 * p1592)
					end
				end
				local function v1601(p1597, p1598, p1599) -- name: rise
					-- upvalues: (copy) v_u_1568, (copy) v_u_1577, (copy) v_u_1576, (copy) v_u_1579, (copy) v_u_1565, (copy) v_u_1566
					for v1600 = -p1598, p1598 do
						v_u_1568(p1597, v1600 == 0 and v_u_1577 or v_u_1576, v_u_1579 + math.abs(v1600) * 0.06, 0.49, v_u_1565 + v1600 * p1599, v_u_1566 + 84, 209, 116, v1600 * 13 + -90, 0, 1.34, 0.94, 0, -102)
					end
				end
				local function v1603(p1602) -- name: wings
					-- upvalues: (copy) v_u_1568, (copy) v_u_1577, (copy) v_u_1580, (copy) v_u_1563, (copy) v_u_1564
					v_u_1568(p1602, v_u_1577, 0, v_u_1580, v_u_1563 + -73, v_u_1564 - 53, 230, 137, -113, -18, 1.42, 0.93, -63, -44, "open")
					v_u_1568(p1602, v_u_1577, 0, v_u_1580, v_u_1563 + 73, v_u_1564 - 53, 230, 137, 0, 18, 1.42, 0.93, 63, -44, "open")
				end
				local function v1607(p1604, p1605, p1606) -- name: sweep
					-- upvalues: (copy) v_u_1568, (copy) v_u_1576, (copy) v_u_1579, (copy) v_u_1565, (copy) v_u_1566, (copy) v_u_1577
					v_u_1568(p1604, v_u_1576, v_u_1579 + 0, 0.38, v_u_1565, v_u_1566, p1606, p1606 * 0.78, p1605 * -1, -81, 1.24, 0.95, -42, -13)
					v_u_1568(p1604, v_u_1577 or v_u_1576, v_u_1579 + 0.094, 0.38, v_u_1565, v_u_1566, p1606, p1606 * 0.78, p1605 * 1, 81, 1.24, 0.95, 42, -13)
				end
				if v1560 == "breaker" then
					v1575("gustpass", v_u_1579, 0.19, 0.76)
					for v1608 = 0, 4 do
						local v1609 = v_u_1563 + (v_u_1565 - v_u_1563) * v1608 * 0.25
						v_u_1568(20, v_u_1576, v1608 * p_u_1554 * 0.18, 0.55, v1609, v_u_1566 + 31, v1608 * 28 + 174, v1608 * 26 + 133, 60, -108, 1.4, 0.93, v1581 * 77, -66)
						v_u_1568(20, v_u_1577, 0.055 + v1608 * p_u_1554 * 0.18, 0.49, v1609, v_u_1566 + 22, v1608 * 24 + 156, v1608 * 22 + 117, 57, -98, 1.45, 0.93, v1581 * 72, -72)
					end
					v1570(v_u_1579, v_u_1563, v_u_1564 + 48, v_u_1565, v_u_1566 + 44, 121, 0.43, 48)
					return
				elseif v1560 == "phoenix" then
					v1575("gustcast", 0, 0.16, 0.88)
					v1603(14)
					v1572(5, 0, v_u_1580, v_u_1563, v_u_1564 - 69, 227, 229, 0, 1.47)
					for v1610 = -2, 2 do
						v_u_1571(14, math.abs(v1610) * 0.04, p_u_1554, v_u_1563 + v1610 * 85, v_u_1564 - 91, v_u_1565 + v1610 * 28, v_u_1566, 152, 93, 101 - v1610 * 27, v1610 * 66)
					end
					return
				elseif v1560 == "canopy" then
					v1575("gustpass", 0.09, 0.18, 0.74)
					for v1611 = -2, 2 do
						v_u_1568(21, v_u_1576, math.abs(v1611) * 0.03, v_u_1580, v_u_1565 + v1611 * 62, v_u_1566 - 162, 191, 95, v1611 * 36, v1611 * -21, 1.16, 0.98, 0, -52, "open")
						v_u_1571(13, v_u_1579, 0.35, v_u_1565 + v1611 * 65, v_u_1566 - 172, v_u_1565 + v1611 * 33, v_u_1566, 99, 87, 19, 91)
					end
					v1601(21, 1, 71)
					return
				elseif v1560 == "crown" then
					v_u_1568(29, v_u_1577, 0, v_u_1580, v_u_1565, v_u_1566 - 175, 185, 153, 0, 0, 1.36, 1, 0, -37, "open")
					v1589(10, 5, 82, 194)
					return
				elseif v1560 == "leap" then
					v1572(3, 0, v_u_1580, v_u_1563, v_u_1564 - 91, 211, 211, 164, 1.32)
					v_u_1571(19, 0.02, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 297, 141, 111)
					v1607(26, 44, 301)
					return
				elseif v1560 == "keep" then
					v1589(17, 3, 153, 226)
					v1601(16, 2, 64)
					return
				elseif v1560 == "tusks" then
					v1570(v_u_1579, v_u_1565 + -161, v_u_1566 + 68, v_u_1565 + -32, v_u_1566 - 126, 166, 0.39, 17)
					v1570(v_u_1579, v_u_1565 + 161, v_u_1566 + 68, v_u_1565 + 32, v_u_1566 - 126, 166, 0.39, 17)
					v1572(5, v_u_1579, 0.48, v_u_1565, v_u_1566 + 49, 151, 61, 0, 3)
					return
				elseif v1560 == "decay" then
					v1572(4, 0, v_u_1580, v_u_1565, v_u_1566 + 49, 275, 81, 0, 1.38)
					v1601(21, 2, 64)
					v1574(12, v_u_1579, v_u_1565, v_u_1566, 181, 7, 29)
					return
				elseif v1560 == "spores" then
					v1596(12, 5, 70, 84)
					v1574(1, v_u_1579, v_u_1565, v_u_1566, 188, 11, 45, 64)
					return
				elseif v1560 == "sting" then
					v_u_1571(15, 0, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 366, 102, 97)
					v1570(v_u_1579, v_u_1565 + 117, v_u_1566 - 196, v_u_1565, v_u_1566, 119, 0.3, 10)
					return
				elseif v1560 == "shogun" then
					v1570(v_u_1579, v_u_1565 - 232, v_u_1566 + 44, v_u_1565 + 232, v_u_1566 - 44, 135, 0.3)
					v1601(17, 2, 61)
					return
				elseif v1560 == "eclipse" then
					v1572(32, 0, v_u_1580, v_u_1565, v_u_1566 - 156, 178, 175, 94, 1.34)
					v1570(v_u_1579, v_u_1565, v_u_1566 - 172, v_u_1565, v_u_1566 + 37, 169, 0.39, 48)
					v1596(19, 4, 84, 136)
					return
				elseif v1560 == "abyss" then
					v1575("voidcast", 0, 0.18, 0.73)
					v1572(32, 0, v_u_1580, v_u_1565, v_u_1566 + 43, 386, 116, 0, 1.46)
					v_u_1568(20, v_u_1577, v_u_1579, 0.69, v_u_1565 + -161, v_u_1566, 323, 309, -90, 91, 1.42, 1, 132, -54)
					v_u_1568(20, v_u_1577, v_u_1579, 0.69, v_u_1565 + 161, v_u_1566, 323, 309, 90, -91, 1.42, 1, -132, -54)
					v1589(48, 3, 118, 287)
					return
				elseif v1560 == "blackSun" then
					v1572(40, 0, v_u_1580, v_u_1563, v_u_1564 - 124, 245, 246, 71, 1.33)
					v_u_1568(0, v_u_931, 0, v_u_1580, v_u_1563, v_u_1564 - 124, 295, 292, 0, 0, 1.31, 1, 0, 0, "soft")
					for v1612 = -2, 2 do
						v_u_1571(27, v1612 * 0.04 + 0.09, p_u_1554 - 0.06, v_u_1563, v_u_1564 - 124, v_u_1565, v_u_1566 + v1612 * 30, 213, 112, v1612 * 83)
					end
					return
				elseif v1560 == "shade" then
					v1572(32, 0, v_u_1580, v_u_1565, v_u_1566, 307, 253, 135, 1.1)
					v1589(10, 5, 77, 199)
					return
				elseif v1560 == "reprise" then
					v1572(30, 0, v_u_1580, v_u_1565, v_u_1566, 284, 285, -138, 1.15)
					v1607(56, 61, 293)
					return
				elseif v1560 == "binary" then
					v_u_1571(40, 0.02, p_u_1554, v_u_1563, v_u_1564 - 32, v_u_1565, v_u_1566 + -10.5, 237, 130.35000000000002, -121)
					v_u_1571(40, 0.02, p_u_1554, v_u_1563, v_u_1564 - 32, v_u_1565, v_u_1566 + 10.5, 237, 130.35000000000002, 121)
					v1607(3, 40, 254)
					return
				elseif v1560 == "sentinel" then
					v1572(22, 0, v_u_1580, v_u_1563, v_u_1564, 181, 186, 21, 1.39)
					v1601(17, 1, 71)
					return
				elseif v1560 == "azure" then
					v1596(27, 3, 75, 163)
					v1607(26, 44, 241)
					return
				elseif v1560 == "bastion" then
					v1572(22, 0, v_u_1580, v_u_1565, v_u_1566, 211, 217, 31, 0.56)
					v1601(20, 2, 62)
					return
				elseif v1560 == "magma" then
					v1589(40, 4, 85, 167)
					v1601(27, 2, 49)
					return
				elseif v1560 == "eel" then
					v1596(9, 3, 77, 197)
					v1572(48, v_u_1579, 0.43, v_u_1565, v_u_1566, 225, 260, 92, 0.49)
					return
				elseif v1560 == "venom" then
					v1607(3, 21, 273)
					v1574(12, v_u_1579, v_u_1565, v_u_1566, 172, 10, 32, 82)
					return
				elseif v1560 == "blizzard" then
					v1603(20)
					v1596(17, 5, 56, 159)
					return
				elseif v1560 == "ink" then
					v1607(56, 69, 282)
					v1570(v_u_1579, v_u_1565, v_u_1566 - 193, v_u_1565, v_u_1566 + 72, 194, 0.37, 19)
					return
				elseif v1560 == "barrage" then
					v1572(4, 0, v_u_1580, v_u_1565, v_u_1566 - 193, 253, 68, 0, 1.26)
					v1589(27, 6, 75, 211)
					return
				elseif v1560 == "rift" then
					for v1613 = -1, 1 do
						v1572(32, math.abs(v1613) * 0.04, v_u_1580, v_u_1565 + v1613 * 156, v_u_1566 - 175 + math.abs(v1613) * 64, 121, 124, 93, 1.38)
						v_u_1571(8, v_u_1579, 0.31, v_u_1565 + v1613 * 156, v_u_1566 - 175, v_u_1565, v_u_1566, 173, 92, 21)
					end
					return
				elseif v1560 == "ambush" then
					v_u_1571(10, 0.03, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 161, 69, 46)
					return
				elseif v1560 == "fang" then
					v1607(26, 22, 182)
					return
				elseif v1560 == "cleave" then
					v1573(p_u_1554, v_u_1565, v_u_1566, 201, 55, -1)
					return
				elseif v1560 == "tundra" then
					v1607(26, 62, 193)
					v1601(17, 1, 41)
					return
				elseif v1560 == "hammer" then
					v_u_1571(17, 0, p_u_1554, v_u_1565 + 0, v_u_1566 - 222 - 0, v_u_1565 + 0, v_u_1566, 254, 127, 0)
					v1572(5, v_u_1579, 0.4, v_u_1565, v_u_1566 + 36, 144, 66, 0, 2)
					return
				elseif v1560 == "coil" then
					v_u_1571(48, 0.02, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 231, 108, 68)
					v1572(56, v_u_1579, 0.39, v_u_1565, v_u_1566, 198, 141, 118, 0.41)
					return
				elseif v1560 == "cross" then
					v1573(p_u_1554 - 0.1, v_u_1565, v_u_1566, 245, 47, 1)
					v1573(p_u_1554 + 0.04, v_u_1565, v_u_1566, 251, -47, -1)
					return
				elseif v1560 == "wyrm" then
					v1596(27, 3, 71, 201)
					v1570(v_u_1579, v_u_1563, v_u_1564 - 51, v_u_1565, v_u_1566, 163, 0.43, 48)
					return
				elseif v1560 == "moonroot" then
					v1572(3, 0, v_u_1580, v_u_1565, v_u_1566 - 146, 168, 168, 77, 1.36)
					v1601(21, 2, 47)
					return
				elseif v1560 == "piston" then
					v1589(17, 2, 99, 178)
					v_u_1568(16, v_u_1577, v_u_1579, 0.51, v_u_1565, v_u_1566 + 46, 264, 118, 0, 0, 1.5)
					return
				elseif v1560 == "prism" then
					v1572(22, 0, v_u_1580, v_u_1563, v_u_1564, 144, 141, 66, 1.48)
					v1596(11, 5, 46, 133)
					return
				elseif v1560 == "edict" then
					v1572(4, 0, v_u_1580, v_u_1565, v_u_1566 - 156, 178, 175, 94, 1.34)
					v1570(v_u_1579, v_u_1565, v_u_1566 - 172, v_u_1565, v_u_1566 + 37, 169, 0.39, 48)
					v1589(11, 3, 88, 123)
					return
				elseif v1560 == "plunge" then
					v1603(14)
					v1570(v_u_1579, v_u_1565 + 108, v_u_1566 - 249, v_u_1565, v_u_1566, 217, 0.44, 9)
					return
				elseif v1560 == "bell" then
					v1572(30, 0, 0.42, v_u_1565, v_u_1566, 113, 119, -71, 1.4)
					v1572(30, 0.09, 0.42, v_u_1565, v_u_1566, 113, 119, -71, 1.89)
					v1572(30, 0.18, 0.42, v_u_1565, v_u_1566, 113, 119, -71, 2.38)
					return
				elseif v1560 == "siege" then
					v1589(40, 3, 111, 145)
					return
				elseif v1560 == "hydra" then
					v1596(19, 3, 127, 214)
					v1572(6, v_u_1579, 0.46, v_u_1565, v_u_1566, 217, 203, 102, 0.27)
					return
				elseif v1560 == "scissors" then
					v1607(3, 43, 208)
					return
				elseif v1560 == "ray" then
					v1570(v_u_1579, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 111, 0.34)
					v1574(11, p_u_1554, v_u_1565, v_u_1566, 117, 5, 26)
					return
				elseif v1560 == "bite" then
					v1607(27, 16, 149)
					return
				elseif v1560 == "ember" then
					v_u_1571(40, 0.01, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 104, 99, 123)
					return
				elseif v1560 == "trail" then
					v1570(v_u_1579, v_u_1563, v_u_1564 + 41, v_u_1565, v_u_1566 + 41, 75, 0.4, 48)
					v1601(17, 1, 42)
					return
				elseif v1560 == "glacier" then
					v1601(17, 2, 43)
					return
				elseif v1560 == "wisp" then
					v1596(1, 3, 61, 97)
					return
				elseif v1560 == "fan" then
					v1596(14, 4, 54, 99)
					return
				elseif v1560 == "maw" then
					v1572(12, 0, v_u_1580, v_u_1565, v_u_1566 + 44, 201, 89, -22, 0.44)
					v1601(21, 1, 37)
					return
				elseif v1560 == "thorn" then
					v1570(v_u_1579, v_u_1565 - 54, v_u_1566 + 71, v_u_1565 + 31, v_u_1566 - 91, 99, 0.37, 21)
					return
				elseif v1560 == "rivet" then
					v1596(11, 3, 38, 105)
					return
				elseif v1560 == "anvil" then
					v_u_1571(17, 0, p_u_1554, v_u_1565 + 0, v_u_1566 - 222 - 0, v_u_1565 + 0, v_u_1566, 178, 89, 0)
					v1574(2, p_u_1554, v_u_1565, v_u_1566, 113, 7, 34)
					return
				elseif v1560 == "anchor" then
					v1570(0.1, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 78, 0.49, 15)
					v_u_1571(11, v_u_1579, 0.37, v_u_1565, v_u_1566, v_u_1563, v_u_1564, 98, 58, -47)
					return
				elseif v1560 == "pinch" then
					v1607(20, 83, 177)
					return
				elseif v1560 == "dive" then
					v_u_1571(11, 0.03, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 202, 83, 125)
					v_u_1568(16, v_u_1577, p_u_1554, 0.33, v_u_1565, v_u_1566, 199, 188, 0, 0, 1.3)
					return
				elseif v1560 == "banner" then
					v1570(v_u_1579, v_u_1563, v_u_1564 - 52, v_u_1565, v_u_1566, 101, 0.32, 10)
					return
				elseif v1560 == "wind" then
					v1596(3, 3, 73, 123)
					return
				elseif v1560 == "rails" then
					v1570(v_u_1579, v_u_1563, v_u_1564 + -26, v_u_1565, v_u_1566 + -26, 77, 0.38, 27)
					v1570(v_u_1579, v_u_1563, v_u_1564 + 26, v_u_1565, v_u_1566 + 26, 77, 0.38, 27)
					return
				elseif v1560 == "wing" then
					v1603(14)
					v_u_1571(40, 0.03, p_u_1554, v_u_1563, v_u_1564, v_u_1565, v_u_1566, 161, 117, 91)
				elseif v1560 == "sink" then
					v1572(32, 0, v_u_1580, v_u_1565, v_u_1566, 255, 249, -157, 0.31)
				end
			else
				local v1614 = v1567 and 146 or 91
				if v1558 == 3 or (v1558 == 26 or v1558 == 16) then
					v_u_1568(v1558, v_u_1576, p_u_1554 - 0.14, 0.31, v_u_1565, v_u_1566, v1614 * 1.3, v1614, v1581 * v1561, -v1581 * 63, 1.32)
					v_u_1568(v1558, v_u_1577, p_u_1554 - 0.09, 0.24, v_u_1565, v_u_1566, v1614, v1614 * 0.78, v1581 * v1561, -v1581 * 63, 1.27)
				else
					v_u_1571(v1558, 0.035, p_u_1554 - 0.025, v_u_1563, v_u_1564, v_u_1565, v_u_1566, v1614, v1614 * 0.61, v1561 * 0.41)
				end
			end
		else
			return
		end
	end
end
function v_u_8.EnemyHit(p1615, p1616, _, p1617, p1618, p1619, p1620) -- name: EnemyHit
	-- upvalues: (copy) v_u_1530, (copy) v_u_1049, (copy) v_u_1105
	local v1621, v1622 = v_u_1530(p1615, p1616)
	local v1623, v1624, v1625, v1626, v1627 = table.unpack(v1621)
	local v1628, _, v1629, _, _, v1630, v1631, v1632, v1633, v1634, v1635 = v_u_1049(p1615, v1622, p1617, true)
	local v1636 = p1617 - (p1615.enemyAt[p1616.id] or -10) > 0.075
	if v1636 then
		p1615.enemyAt[p1616.id] = p1617
		if v_u_1105.audio(p1615.v, p1616, p1617, p1618, true) then
			return
		end
		local v1637 = p1615.v.views[p1616.id]
		if v1637 then
			v1637 = p1615.v.views[p1616.id].guardMove
		end
		v1633(v1624 .. (p1618 and "end" or "hit"), 0, p1618 and (v1637 and 0.35 or 0.29) or 0.124, v1627, p1618 and 2 or 1)
		if v1637 and p1618 then
			v1633(v1637[2] == 0 and "voidhit" or "impacthit", 0.043, 0.155, 0.86, 2)
		end
	end
	if p1615.v.views[p1616.id] and p1615.v.views[p1616.id].guardMove then
		return
	elseif p1615.v.c.p.settings.fx then
		if p1618 then
			local v1638 = (p1616.boss or (p1616.raidBoss or p1616.rushBoss)) and 251 or 159
			v1629(0, p1619, p1620, v1638 * 1.2, -11)
			if v1636 then
				if v1625 == "breaker" or v1625 == "abyss" then
					v1628(20, v1635, 0, 0.51, p1619 + -66, p1620 + 26, 236, 221, -90, 125, 1.27, 0.96, -68, -77)
					v1628(20, v1635, 0, 0.51, p1619 + 66, p1620 + 26, 236, 221, 90, -125, 1.27, 0.96, 68, -77)
					v1632(11, 0.03, p1619, p1620, 179, 9, 28, 76)
					return
				elseif v1625 == "phoenix" or v1625 == "binary" then
					v1628(40, v1634, 0, 0.59, p1619, p1620, 346, 349, 0, 0, 1.38, 0.97, 0, -88)
					v1632(14, 0, p1619, p1620, 195, 11, 43, 55)
					return
				elseif v1625 == "canopy" or v1625 == "decay" then
					v1630(21, 0, 0.46, p1619, p1620, 251, 222, -79, 1.29)
					v1632(13, 0.02, p1619, p1620, 211, 14, 39, 87)
					return
				elseif v1625 == "leap" or (v1625 == "shogun" or v1625 == "ink") then
					v1631(0, p1619, p1620, 251, -33, 1)
					v1632(11, 0, p1619, p1620, 164, 8, 38)
					return
				elseif v1625 == "crown" or v1625 == "edict" then
					v1630(4, 0, 0.46, p1619, p1620 + 42, 204, 79, 0, 1.87)
					v1632(24, 0, p1619, p1620, 151, 7, 41)
				else
					v1628(v1623, v1634, 0, 0.37, p1619, p1620, v1638, v1638 * 0.94, v1626, -43, 1.36)
					v1628(v1623, v1635, 0.03, 0.32, p1619, p1620, v1638 * 0.81, v1638 * 0.71, v1626, -43, 1.26)
					v1632(v1624 == "fire" and 2 or (v1624 == "root" and 13 or (v1624 == "iron" and 11 or 1)), 0, p1619, p1620, v1638 * 0.69, 7, 33)
				end
			else
				return
			end
		else
			v1628(v1623, v1635, 0, 0.23, p1619, p1620, 108, 88, v1626, 19, 1.2)
			v1629(0, p1619, p1620, 99, -18)
			return
		end
	else
		return
	end
end
v_u_8.Styles = v_u_10
v_u_8.Links = v_u_1357
v_u_8.Enemies = v_u_1521
v_u_8.Profiles = v_u_305
return v_u_8
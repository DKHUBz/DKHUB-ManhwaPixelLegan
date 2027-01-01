-- Path : ReplicatedStorage.ManhwaPixel.UD1RiftPetFX
local v_u_1 = require(script.Parent.PetForms)
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = math.sin
local v_u_4 = math.cos
local v_u_5 = math.round
local v_u_6 = math.clamp
local v_u_7 = UDim2.fromOffset
local v_u_8 = Color3.fromHex("fffce7")
local v_u_9 = {
	{ Color3.fromHex("8340db"), Color3.fromHex("e398ff"), 35 },
	{ Color3.fromHex("1268c9"), Color3.fromHex("65f8ff"), 32 },
	{ Color3.fromHex("d7285b"), Color3.fromHex("ff9993"), 35 },
	{ Color3.fromHex("6491ff"), Color3.fromHex("ffda6a"), 30 },
	{ Color3.fromHex("ed872d"), Color3.fromHex("ffea8b"), 31 },
	{ Color3.fromHex("4486e5"), Color3.fromHex("a5fbff"), 36 },
	{ Color3.fromHex("32ad75"), Color3.fromHex("bfff5d"), 33 }
}
local v_u_10 = {
	["surge"] = 31,
	["mend"] = 30,
	["return"] = 30,
	["energy"] = 30,
	["restore"] = 30,
	["haste"] = 31,
	["prism"] = 31,
	["ice"] = 32,
	["fang"] = 35
}
local function v_u_14(p11) -- name: node
	local v12 = Instance.new("Frame")
	v12.Name = "Ink"
	v12.BorderSizePixel = 0
	v12.Visible = false
	v12.AnchorPoint = Vector2.new(0.5, 0.5)
	v12.Parent = p11.canvas
	local v13 = {
		["a"] = v12
	}
	p11.pool[#p11.pool + 1] = v13
	return v13
end
local function v_u_30(p15, p16, p17, p18, p19, p20) -- name: ink
	-- upvalues: (copy) v_u_14, (copy) v_u_5, (copy) v_u_7
	local v21 = p15.used + 1
	if v21 <= 192 then
		p15.used = v21
		local v22 = p15.pool[v21] or v_u_14(p15)
		local v23 = v22.a
		local v24 = v_u_5(p16 / 3) * 3
		local v25 = v_u_5(p17 / 3) * 3
		local v26 = v_u_5((p18 + 1) / 3) * 3
		local v27 = math.max(3, v26)
		local v28 = v_u_5((p19 + 1) / 3) * 3
		local v29 = math.max(3, v28)
		if v24 ~= v22.x or v25 ~= v22.y then
			v23.Position = v_u_7(v24, v25)
			v22.x = v24
			v22.y = v25
		end
		if v27 ~= v22.w or v29 ~= v22.h then
			v23.Size = v_u_7(v27, v29)
			v22.w = v27
			v22.h = v29
		end
		if p20 ~= v22.c then
			v22.c = p20
			v23.BackgroundColor3 = p20
		end
		if p15.was < v21 then
			v23.Visible = true
		end
	end
end
local function v_u_36(p31, p32, p33, p34, p35) -- name: star
	-- upvalues: (copy) v_u_30, (copy) v_u_8
	v_u_30(p31, p32, p33, p34 * 5, p34, p35)
	v_u_30(p31, p32, p33, p34, p34 * 6, p35)
	v_u_30(p31, p32, p33, p34 * 3, p34 * 2, p35)
	v_u_30(p31, p32, p33, p34 * 2, p34 * 2, v_u_8)
end
local function v_u_40(p37, p38) -- name: loc
	if p38 == p37.m.b.petSource then
		return p37.x, p37.y
	end
	if p37.m.view then
		return p37.m.view:Point(p38.id)
	end
	if p38.side ~= 2 then
		return p37.m.party:point(p38)
	end
	local v39 = p37.m.actors[p38]
	if v39 then
		return (v39.px or v39.x) + v39.size * 0.5, (v39.py or v39.y) + v39.size * 0.56
	end
end
function v_u_2.new(p41, p42) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_14
	local v43 = v_u_2
	local v44 = setmetatable({
		["m"] = nil,
		["im"] = nil,
		["pool"] = nil,
		["list"] = nil,
		["x"] = 55,
		["y"] = 165,
		["used"] = 0,
		["tally"] = 0,
		["m"] = p41,
		["im"] = p42,
		["pool"] = {},
		["list"] = {}
	}, v43)
	local v45 = Instance.new("Frame")
	v45.Name = "PetArts"
	v45.BackgroundTransparency = 1
	v45.Interactable = false
	v45.Size = UDim2.fromScale(1, 1)
	v45.ZIndex = p41.field.ZIndex + 16
	v45.Parent = p41.field
	v44.canvas = v45
	if p42 then
		p42.ResampleMode = Enum.ResamplerMode.Pixelated
		p42.ZIndex = p41.field.ZIndex + 5
		local v46 = p42:GetAttribute("PetArtFrame")
		if v46 and (v_u_1.frames[v46 + 3] and not p41.b.spirit) then
			v44.first = v46
			v44.frame = v46
			v44.petAt = p41.b.petAt
			p42:SetAttribute("SpriteFrame", v46)
		end
	end
	for _ = 1, 36 do
		v_u_14(v44)
	end
	return v44
end
local v_u_47 = {
	5,
	4,
	7,
	6,
	3,
	2
}
local v_u_48 = {
	"arc",
	"restore",
	"haste",
	"shelter",
	"fang",
	"snow"
}
function v_u_2.winterCast(p49, p50, p51) -- name: winterCast
	-- upvalues: (copy) v_u_47, (copy) v_u_48
	local v52 = p49.m.b
	if p49.im and (v_u_47[p50.n] and not v52.spirit) then
		p49.winter = {
			["i"] = v_u_47[p50.n],
			["nextAt"] = v52.petAt or p50.time + 15
		}
		p49.im:SetAttribute("TrainCast", p50.name)
		local v53 = v_u_48[p50.n]
		if p50.n == 1 or p50.n == 5 then
			local v54 = p51[p50.t]
			if v54 then
				p49:cue(v52.petSource, v54, v53, p50.time)
				return
			end
		else
			for _, v55 in ipairs(v52.units) do
				if v55.hp <= 0 or v55.side ~= (p50.n == 6 and 2 or 1) then
					continue
				end
				p49:cue(v52.petSource, v55, v53, p50.time)
			end
		end
	end
end
function v_u_2.cue(p56, p57, p58, p59, p60) -- name: cue
	-- upvalues: (copy) v_u_9, (copy) v_u_40, (copy) v_u_10
	local v61 = p56.m
	local v62 = v61.b.spirit or p56.winter
	if v62 then
		local v63 = v62.i
		local v64 = v_u_9[v63]
		p56.tally = p56.tally + 1
		if p59 ~= "proc" and (p59 ~= "mend" and p56.last ~= p60) then
			p56.last = p60
			p56.cast = v61.time
			p56.jump = 0
			if not v61.view then
				v61.mix:play(42 + ((v63 - 1) % 6 + 1), 2, v61.b.petSource)
			end
		end
		local v65 = 0
		local v66
		if p59 == "arc" then
			v66 = p56.jump * 0.047
			p56.jump = p56.jump + 1
		else
			v66 = (p59 == "return" or (p59 == "restore" or p59 == "surge")) and 0.125 or v65
		end
		local v67, v68 = v_u_40(p56, p58)
		if v67 then
			local v69, v70 = v_u_40(p56, p57)
			if not v69 then
				v69 = p56.x
				v70 = p56.y
			end
			local v71 = p59 == "proc" and true or p59 == "mend"
			local v72 = v71 and 0 or (p59 == "arc" and 0.083 or 0.153)
			local v73 = v61.time + v66
			local v74 = v_u_10[p59] or v64[3]
			local v75 = (p59 == "arc" or (p59 == "siphon" or (p59 == "crack" or p59 == "fang"))) and 120 or 88
			if #p56.list >= 12 then
				table.remove(p56.list, 1)
			end
			p56.list[#p56.list + 1] = {
				["a"] = p57,
				["t"] = p58,
				["k"] = p59,
				["i"] = v63,
				["sx"] = v69,
				["sy"] = v70,
				["x"] = v67,
				["y"] = v68,
				["start"] = v73,
				["span"] = v72,
				["size"] = v75,
				["cell"] = v74,
				["life"] = p59 == "scan" and 0.85 or (v71 and 0.29 or 0.49)
			}
		end
	else
		return
	end
end
local function v_u_94(p76, p77, p78, p79, p80) -- name: fly
	-- upvalues: (copy) v_u_3, (copy) v_u_36, (copy) v_u_30, (copy) v_u_8
	local v81 = p77.sx
	local v82 = p77.sy
	local v83 = p77.x - p77.sx
	local v84 = p77.y - p77.sy
	local v85 = p77.k == "arc"
	local v86 = v85 and 19 or 11
	for v87 = v86, 0, -1 do
		local v88 = p78 - v87 / v86 * (v85 and 0.86 or 0.4)
		if v88 < 0 then
			continue
		end
		local v89 = v81 + v83 * v88
		local v90 = v85 and (v87 % 4 - 2) * 9 + v_u_3(v88 * 32) * 6
		if not v90 then
			local v91 = math.abs(v83) * 0.13
			v90 = -math.min(59, v91) * v_u_3(3.141592653589793 * v88)
		end
		local v92 = v82 + v84 * v88 + v90
		if v87 == 0 then
			v_u_36(p76, v89, v92, 5, p80)
		else
			local v93 = v86 * 0.63 < v87 and 4 or 6
			v_u_30(p76, v89, v92, v85 and 18 or v93 * 2, v93, v87 % 3 == 0 and p79 and p79 or p80)
			if v87 % 2 ~= 0 then
				continue
			end
			v_u_30(p76, v89, v92 - 2, 6, 2, v_u_8)
		end
	end
end
local function v_u_147(p95, p96, p97, p98, p99) -- name: bloom
	-- upvalues: (copy) v_u_30, (copy) v_u_8, (copy) v_u_4, (copy) v_u_3, (copy) v_u_36
	local v100 = p96.k
	local v101 = p96.x
	local v102 = p96.y
	local v103 = 14 + 28 * (1 - (1 - p97) ^ 3)
	local v104 = p97 > 0.76 and 3 or 5
	if v100 == "arc" then
		for v105 = -1, 1 do
			for v106 = 0, 6 do
				v_u_30(p95, v101 + v105 * v103 * 0.62 + ((v106 * 7 + v105) % 3 - 1) * 6, v102 - 55 + v106 * 12 + p97 * 18, v104 + 1, 15, v106 % 2 == 1 and p99 and p99 or v_u_8)
			end
		end
		return
	elseif v100 == "crack" or v100 == "fang" then
		for v107 = -1, 1, 2 do
			for v108 = -4, 4 do
				local v109 = 0.32 - p97
				local v110 = v107 * (math.abs(v109) * 90 + 6 - v108 * v108 * 0.65)
				v_u_30(p95, v101 + v108 * 9, v102 + v110, 10, v104 + 2, p98)
				if v108 % 2 ~= 0 then
					continue
				end
				v_u_30(p95, v101 + v108 * 9, v102 + v110 - v107 * 5, 6, 12, p99)
			end
		end
		return
	elseif v100 == "siphon" then
		for v111 = 0, 13 do
			local v112 = p97 * 4 + v111 * 3.141592653589793 / 7
			local v113 = 43 - 36 * p97
			local v114 = v_u_30
			local v115 = v101 + v_u_4(v112) * v113
			local v116 = v102 + v_u_3(v112) * v113
			local v117 = 6
			local v118 = 8
			local v119
			if v111 % 3 == 0 then
				v119 = v_u_8 or p98
			else
				v119 = p98
			end
			v114(p95, v115, v116, v117, v118, v119)
		end
		return
	elseif v100 == "mend" or (v100 == "return" or v100 == "restore") then
		for v120 = -1, 1 do
			local v121 = v102 + 20 - 53 * p97 - math.abs(v120) * 11
			local v122 = v101 + v120 * 22
			v_u_30(p95, v122, v121, v104 * 3, v104, p99)
			v_u_30(p95, v122, v121, v104, v104 * 3, v_u_8)
		end
		return
	elseif v100 == "prism" or (v100 == "haste" or v100 == "energy") then
		for v123 = 0, 2 do
			local v124 = v101 + v_u_4(p97 * 4 + v123 * 2 * 3.141592653589793 / 3) * 26
			local v125 = v102 + 22 - 52 * p97 + v_u_3(p97 * 4 + v123 * 2 * 3.141592653589793 / 3) * 11
			local v126 = v123 == 0 and p99 and p99 or (v123 == 1 and p98 and p98 or v_u_8)
			for v127 = -2, 2 do
				v_u_30(p95, v124, v125 + v127 * 4, (3 - math.abs(v127)) * v104, 4, v126)
			end
		end
		return
	elseif v100 == "shelter" or v100 == "surge" then
		for v128 = -6, 6 do
			local v129 = v128 * 3.141592653589793 / 12
			local v130 = v101 + v_u_3(v129) * v103
			local v131 = v102 + 11 - v_u_4(v129) * v103 * 1.36
			v_u_30(p95, v130, v131, 10, 8, p98)
			v_u_30(p95, v130, v131 - 4, 8, 4, p99)
		end
		v_u_36(p95, v101, v102 + 4 - v103 * 1.36, v104, p99)
		return
	elseif v100 == "snow" or v100 == "ice" then
		for v132 = 1, 6 do
			local v133 = v132 * 3.141592653589793 / 3 + p97 * 0.62
			for v134 = 1, 4 do
				local v135 = v103 * v134 * 0.25
				local v136 = v_u_30
				local v137 = v101 + v_u_4(v133) * v135
				local v138 = v102 + v_u_3(v133) * v135 - 12 * p97
				local v139 = v104 + 2
				local v140 = v104 + 2
				local v141
				if v134 == 4 then
					v141 = v_u_8 or p99
				else
					v141 = p99
				end
				v136(p95, v137, v138, v139, v140, v141)
			end
			v_u_30(p95, v101 + v_u_4(v133 + 0.25) * v103 * 0.75, v102 + v_u_3(v133 + 0.25) * v103 * 0.75 - 12 * p97, 4, v104, p98)
		end
	elseif v100 == "scan" or v100 == "proc" then
		local v142 = 18 + 21 * (1 - p97) ^ 3
		for v143 = -1, 1, 2 do
			for v144 = -1, 1, 2 do
				v_u_30(p95, v101 + v143 * v142, v102 + v144 * (v142 - 5), 4, 14, p99)
				v_u_30(p95, v101 + v143 * (v142 - 5), v102 + v144 * v142, 14, 4, p99)
			end
		end
		local v145 = v_u_30
		local v146 = p97 * 7
		v145(p95, v101, v102 + math.sin(v146) * v142, v142 * 2, 3, v_u_8)
	end
end
function v_u_2.draw(p148, p149) -- name: draw
	-- upvalues: (copy) v_u_1, (copy) v_u_9, (copy) v_u_6, (copy) v_u_3, (copy) v_u_5, (copy) v_u_7, (copy) v_u_30, (copy) v_u_4, (copy) v_u_8, (copy) v_u_40, (copy) v_u_94, (copy) v_u_147
	local v150 = p148.m
	local v151 = v150.b.spirit or p148.winter
	if p148.im or v150.view then
		local v152
		if v151 then
			v152 = v151.nextAt
		else
			v152 = v151
		end
		if p148.first then
			local v153 = p148.first
			local v154 = v150.time * 4
			local v155 = v153 + math.floor(v154) % 4
			if v155 ~= p148.frame then
				local v156 = v_u_1.frames[v155]
				p148.frame = v155
				p148.im.ImageRectOffset = Vector2.new(v156.x, v156.y)
				p148.im:SetAttribute("SpriteFrame", v155)
			end
			v152 = v150.b.petAt
			if v152 and (p148.petAt and p148.petAt < v152) then
				p148.cast = v150.time
			end
			p148.petAt = v152
		elseif not v151 then
			return
		end
		local v157 = v151 and v_u_9[v151.i] or v_u_9[4]
		p148.was = p148.used
		p148.used = 0
		local v158 = (v150.view or not v152) and 0 or (v_u_6(1 - (v152 - p149) / 0.69, 0, 1) or 0)
		local v159 = v_u_6((v150.time - (p148.cast or -1)) / 0.46, 0, 1)
		local v160 = v_u_5((v150.petX or 53) - 7 * v158 + v_u_3(3.141592653589793 * v159) * 19)
		local v161 = v_u_5((v150.petY or 169) + (p148.first and 3 or 6) * v_u_3(v150.time * 4) - 11 * v158 - v_u_3(3.141592653589793 * v159) * 14)
		if not v150.view and (p148.x ~= v160 or p148.y ~= v161) then
			p148.x = v160
			p148.y = v161
			p148.im.Position = v_u_7(v160 - 36, v161 - 36)
		end
		if v150.effects and v158 > 0 then
			for v162 = 1, 10 do
				local v163 = v162 * 3.141592653589793 * 0.2 + v158 * 3
				v_u_30(p148, v160 + v_u_4(v163) * (48 - 16 * v158), v161 + v_u_3(v163) * (36 - 12 * v158), 6, 4, v162 % 2 == 0 and v157[2] or v_u_8)
			end
		end
		for v164 = #p148.list, 1, -1 do
			local v165 = p148.list[v164]
			local v166 = v150.time - v165.start
			if v165.span + v165.life <= v166 then
				table.remove(p148.list, v164)
			else
				if v166 < 0 then
					continue
				end
				local v167, v168 = v_u_40(p148, v165.t)
				if v167 then
					v165.x = v167
					v165.y = v168
				end
				if v166 < v165.span then
					if not v150.effects then
						continue
					end
					v_u_94(p148, v165, v166 / v165.span, v157[1], v157[2])
				else
					if not v165.hit then
						if v150.view then
							if v150.effects then
								v150.view:Burst(v165.x, v165.y, v157[2], 5, 94)
							end
						else
							v150:burst(v165.cell, v165.x, v165.y, v165.size, v165.life, 2)
							v150.mix:play(v165.cell, 2, v150.b.petSource)
						end
						v165.hit = true
					end
					if not v150.effects then
						continue
					end
					v_u_147(p148, v165, (v166 - v165.span) / v165.life, v157[1], v157[2])
				end
			end
		end
		for v169 = p148.used + 1, p148.was do
			p148.pool[v169].a.Visible = false
		end
	end
end
function v_u_2.mainCast(p170, p171, p172) -- name: mainCast
	-- upvalues: (copy) v_u_2, (copy) v_u_47, (copy) v_u_48
	local v173 = p170.petPixels
	if not v173 then
		v173 = v_u_2.new({
			["field"] = p170.effects,
			["view"] = p170
		}, nil)
		p170.petPixels = v173
	end
	local v174 = v173.m
	local v175 = p172.rift or v_u_47[p172.winter]
	if v173.winter and v175 ~= v173.winter.i then
		local v176 = v173.list
		table.clear(v176)
	end
	v174.time = p170.clock
	v174.effects = true
	v174.b = {
		["petSource"] = {
			["id"] = "PET"
		}
	}
	v173.winter = {
		["i"] = v175,
		["nextAt"] = p170.clock + 15
	}
	local v177, v178 = p170.c:Position({
		["side"] = 1,
		["slot"] = 5
	})
	v173.x = v177
	v173.y = v178
	v173.y = v173.y - 34
	if p172.rift then
		for _, v179 in ipairs(p171.pixels or {}) do
			local v180 = p170.unitMap[v179[2]]
			if not v180 then
				continue
			end
			v173:cue(p170.unitMap[v179[3]] or v174.b.petSource, v180, v179[1], p171.time)
		end
	else
		local v181 = p172.winter
		for _, v182 in ipairs(p170.c.b.units) do
			local v183 = v181 == 1 and true or v181 == 5
			if (not v183 or v182.id ~= p171.t) and (v183 or (v182.hp <= 0 or v182.summoned) or v182.side ~= (v181 == 6 and 2 or 1)) then
				continue
			end
			v173:cue(v174.b.petSource, v182, v_u_48[v181], p171.time)
		end
	end
end
function v_u_2.close(p184) -- name: close
	p184.canvas:Destroy()
	local v185 = p184.list
	table.clear(v185)
	local v186 = p184.pool
	table.clear(v186)
end
return v_u_2
-- Path : ReplicatedStorage.ManhwaPixel.GuildVarkuunFX
local v_u_1 = require(script.Parent.GuildVarkuun)
local v_u_2 = require(script.Parent.CrownV02Audio)
local v_u_3 = require(script.Parent.EncoreStage)
local v_u_5 = {
	["close"] = function(p4) -- name: close
		-- upvalues: (copy) v_u_3
		v_u_3.close(p4.encore)
		p4.shell.close(p4)
	end
}
v_u_5.__index = v_u_5
local v_u_6 = Color3.fromHex("07757d")
local v_u_7 = Color3.fromHex("19ecdf")
local v_u_8 = Color3.fromHex("f6fff2")
local v_u_9 = Color3.fromHex("ffc247")
local v_u_10 = Color3.fromHex("753c16")
function v_u_5.new(p11, p12, p13, p14, p15) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2
	local v16 = v_u_5
	setmetatable(v16, {
		["__index"] = p15
	})
	local v17 = v_u_5
	local v18 = setmetatable({
		["c"] = nil,
		["row"] = 15,
		["field"] = nil,
		["id"] = nil,
		["z"] = nil,
		["pool"] = nil,
		["actors"] = nil,
		["pins"] = nil,
		["sounds"] = nil,
		["speed"] = 1,
		["count"] = 0,
		["icons"] = 0,
		["c"] = p11,
		["field"] = p12,
		["id"] = p14,
		["z"] = p13,
		["pool"] = {
			{},
			{}
		},
		["actors"] = {},
		["pins"] = {},
		["sounds"] = {}
	}, v17)
	v18.shell = p15
	v18.encore = v_u_3.new(p11, p12, "Boss")
	local v19 = p11.audio
	if v19 and v19.master then
		local v_u_20 = {}
		for v21, v22 in ipairs({
			"BastionFist",
			"BastionFault",
			"BastionBell",
			"BastionCrash"
		}) do
			local v23 = Instance.new("AudioPlayer")
			v23.Name = v22
			v23.Asset = v21 == 3 and require(script.Parent.GuildUltimateV02).audio or v_u_2.asset
			v23.Volume = 0
			v23.Parent = v19.root
			local v24 = Instance.new("Wire")
			v24.SourceInstance = v23
			v24.TargetInstance = v19.master
			v24.Parent = v23
			v18.sounds[v21] = v23
			table.insert(v_u_20, v23)
		end
		task.spawn(function()
			-- upvalues: (copy) v_u_20
			local function v25()
				-- upvalues: (ref) v_u_20
				game:GetService("ContentProvider"):PreloadAsync(v_u_20)
			end
			pcall(v25)
		end)
	end
	return v18
end
function v_u_5.clip(p26, p27, p28, p29, p30) -- name: clip
	local v31 = p26.sounds[p27]
	if v31 and (v31.IsReady and p26:volume() > 0) then
		local v32 = math.max(0, p29)
		if p28[2] - 0.02 > v32 then
			p26:stop(p27)
			v31.PlaybackRegion = NumberRange.new(p28[1], p28[1] + p28[2])
			v31.TimePosition = p28[1] + v32
			local v33 = p26.speed
			v31.PlaybackSpeed = math.clamp(v33, 1, 3)
			v31:SetAttribute("Gain", p30)
			v31.Volume = p30 * p26:volume()
			v31:Play()
		end
	else
		return
	end
end
function v_u_5.chargeUp(p34, p35, p36, p37) -- name: chargeUp
	-- upvalues: (copy) v_u_3
	p34.charge = {
		["due"] = p35 + p36,
		["time"] = p35
	}
	p34.cast = nil
	if not v_u_3.cast(p34.encore, "bossUlt", p35, nil) then
		p34:clip(3, { 6.8, 5.98 }, p37 - p35, 0.78)
	end
end
function v_u_5.event(p38, p39, p40, _, p41, p42) -- name: event
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v43 = p40.time
	if p40.kind == "attack" or p40.kind == "special" then
		p38.charge = nil
		local v44 = p40.kind == "special"
		p38.cast = {
			["skill"] = v44,
			["time"] = v43,
			["target"] = p40.t
		}
		if not (v44 and v_u_3.cast(p38.encore, "bossSkill", v43, p40.t)) then
			p38:clip(v44 and 2 or 1, v44 and v_u_2[14].s or v_u_2[2].a, p39.clock - v43, 0.76)
			return
		end
	else
		if p40.kind == "nuke_charge" then
			p38:chargeUp(v43, 3.5, p39.clock)
			return
		end
		if p40.kind == "nuke_break" then
			v_u_3.stop(p38.encore)
			p38:stop(3)
			p38.charge = nil
			p38.breakAt = v43
			p38:clip(4, v_u_2[1].a, p39.clock - v43, 0.55)
			return
		end
		if p40.kind == "nuke" then
			if not p38.charge then
				p38:chargeUp(v43 - 3.5, 3.5, p39.clock)
			end
			p38.charge.fired = true
			p38.charge.due = v43
			if not p38.encore.audible then
				p38:clip(4, v_u_2[14].b, p39.clock - v43, 0.52)
				return
			end
		elseif p40.kind == "hit" and (p38.charge or p38.cast) and (p40.t and (p39.unitMap[p40.t] and p39.unitMap[p40.t].side == 1)) then
			p38.actors[p40.t] = {
				["x"] = p41,
				["y"] = p42,
				["at"] = v43,
				["big"] = p38.charge ~= nil and true or p38.cast.skill
			}
		end
	end
end
function v_u_5.pose(p45, p46, p47, p48, p49, p50, p51) -- name: pose
	-- upvalues: (copy) v_u_3
	local v52 = p46.clock
	p47.guardAngle = nil
	p47.guardPhase = 0
	if p48.hp <= 0 then
		return p49, p50, p51
	end
	local v53 = v_u_3.sample(p45.encore, v52)
	if v53 and (p45.c.p.settings.fx and (not p45.c.p.settings.dataSaver and (p45.charge or p45.cast and p45.cast.skill))) then
		p47.guardPhase = v53[2]
		return p49 + v53[3] * 1.26, p50 + v53[4] * 1.26, p51 + v53[4] * 1.26
	end
	local v54 = v52 * 3.4
	local v55 = math.sin(v54) * 5 + 8
	local v56 = p45.cast
	if p45.charge then
		local v57 = v52 - p45.charge.due
		local v58 = (v57 + 3.5) / 1.4
		local v59 = math.clamp(v58, 0, 1)
		local v60 = v59 * v59 * (3 - 2 * v59)
		local v61 = (v57 + 0.21) / 0.21
		local v62 = math.clamp(v61, 0, 1)
		local v63 = v60 * (1 - v62 * v62 * (3 - 2 * v62))
		local v64 = v52 * 6
		v55 = v55 + v63 * (math.sin(v64) * 6 + 50)
		p49 = p49 + v63 * 14
		if v57 < 0 then
			p47.guardPhase = v57 < -0.16 and 6 or 2
		elseif v57 < 1.1 then
			local v65 = v57 % 0.3 / 0.3
			local v66 = 1 - math.clamp(v65, 0, 1)
			local v67 = 3.14159 * v66
			v55 = math.sin(v67) * 6 + 6
			p47.guardPhase = v66 > 0.4 and 7 or 3
		elseif v57 < 1.8 then
			p47.guardPhase = 8
		end
	elseif p45.breakAt and v52 - p45.breakAt < 0.4 then
		local v68 = (v52 - p45.breakAt) / 0.4
		local v69 = math.clamp(v68, 0, 1)
		p49 = p49 + 25 * (1 - v69 * v69 * (3 - 2 * v69))
		p47.guardPhase = 5
	elseif v56 then
		local v70 = v52 - v56.time
		if v56.skill then
			p47.guardPhase = v70 < 0.6 and 6 or (v70 < 0.78 and 2 or (v70 < 0.98 and 7 or (v70 < 1.18 and 3 or (v70 < 1.42 and 7 or 8))))
			local v71 = v70 / 0.55
			local v72 = math.clamp(v71, 0, 1)
			local v73 = 34 * (v72 * v72 * (3 - 2 * v72))
			local v74 = (v70 - 0.57) / 0.24
			local v75 = math.clamp(v74, 0, 1)
			v55 = v55 + v73 * (1 - v75 * v75 * (3 - 2 * v75))
			local v76 = (v70 - 0.55) / 0.24
			local v77 = math.clamp(v76, 0, 1)
			local v78 = 42 * (v77 * v77 * (3 - 2 * v77))
			local v79 = (v70 - 1.38) / 0.4
			local v80 = math.clamp(v79, 0, 1)
			p49 = p49 - v78 * (1 - v80 * v80 * (3 - 2 * v80))
		else
			local v81 = v56.target and p46:Point(v56.target) or p49 - 440
			local v82 = (v70 - 0.18) / 0.25
			local v83 = math.clamp(v82, 0, 1)
			local v84 = v83 * v83 * (3 - 2 * v83)
			local v85 = (v70 - 0.53) / 0.43
			local v86 = math.clamp(v85, 0, 1)
			local v87 = v84 * (1 - v86 * v86 * (3 - 2 * v86))
			local v88 = v70 / 0.18
			local v89 = math.clamp(v88, 0, 1)
			local v90 = 12 * (v89 * v89 * (3 - 2 * v89)) * (1 - v87)
			local v91 = (v70 - 0.53) / 0.43
			local v92 = math.clamp(v91, 0, 1)
			local v93 = v90 * (1 - v92 * v92 * (3 - 2 * v92))
			local v94 = p49 - v81 - 124
			p49 = p49 + (v93 - math.max(0, v94) * v87)
			local v95 = (v70 - 0.17) / 0.33
			local v96 = 3.14159 * math.clamp(v95, 0, 1)
			v55 = v55 + math.sin(v96) * 12
			p47.guardPhase = v70 < 0.19 and 3 or (v70 < 0.39 and 2 or (v70 < 0.6 and 4 or (v70 < 0.82 and 2 or 8)))
		end
	elseif v52 - (p47.hitAt or -2) < 0.09 and v52 - (p47.varkuunHit or -2) > 0.4 then
		p47.varkuunHit = v52
		p47.guardPhase = 5
	elseif v52 - (p47.varkuunHit or -2) < 0.13 then
		p47.guardPhase = 5
	else
		local v97 = v52 * 3.4
		p47.guardPhase = math.sin(v97) > 0.18 and 1 or 0
	end
	return p49, p50 - v55, p51 - v55
end
function v_u_5.pixel(p98, p99, p100, p101, p102, p103, p104) -- name: pixel
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_9
	if p98.count < 224 and (p101 > 0 and p102 > 0) then
		p98.count = p98.count + 1
		local v105 = p98.pool[1][p98.count]
		if not v105 then
			v105 = Instance.new("Frame")
			v105.Name = "SpirePixel"
			v105.BorderSizePixel = 0
			v105.Parent = p98.field
			p98.pool[1][p98.count] = v105
		end
		v105.ZIndex = p98.z + (p103 == v_u_8 and 2 or (p103 == v_u_7 and 1 or (p103 == v_u_9 and 1 or 0)))
		local v106 = UDim2.fromOffset
		local v107 = p101 / 3
		local v108 = math.round(v107) * 3
		local v109 = math.max(3, v108)
		local v110 = p102 / 3
		local v111 = math.round(v110) * 3
		v105.Size = v106(v109, (math.max(3, v111)))
		local v112 = UDim2.fromOffset
		local v113 = (p99 - p101 * 0.5) / 3
		local v114 = math.round(v113) * 3
		local v115 = (p100 - p102 * 0.5) / 3
		v105.Position = v112(v114, math.round(v115) * 3)
		v105.BackgroundColor3 = p103
		v105.BackgroundTransparency = math.clamp(p104 or 0, 0, 1)
		v105.Visible = true
	end
end
function v_u_5.jewel(p116, p117, p118, p119, p120) -- name: jewel
	-- upvalues: (copy) v_u_1
	p116.icons = p116.icons + 1
	local v121 = p116.pool[2][p116.icons]
	if not v121 then
		v121 = Instance.new("ImageLabel")
		v121.Name = "SpireSigil"
		v121.BackgroundTransparency = 1
		v121.AnchorPoint = Vector2.new(0.5, 0.5)
		v121.Image = v_u_1.asset
		v121.ImageRectOffset = Vector2.new(11, 800)
		v121.ImageRectSize = Vector2.new(230, 198)
		v121.ResampleMode = Enum.ResamplerMode.Pixelated
		v121.ZIndex = p116.z + 3
		v121.Parent = p116.field
		p116.pool[2][p116.icons] = v121
	end
	local v122 = UDim2.fromOffset
	local v123 = p117 / 3
	local v124 = math.round(v123) * 3
	local v125 = p118 / 3
	v121.Position = v122(v124, math.round(v125) * 3)
	local v126 = UDim2.fromOffset
	local v127 = p119 / 3
	local v128 = math.round(v127) * 3
	local v129 = p119 * 0.86 / 3
	v121.Size = v126(v128, math.round(v129) * 3)
	v121.ImageTransparency = math.clamp(p120, 0, 1)
	v121.Visible = true
end
function v_u_5.spire(p130, p131, p132, p133, p134) -- name: spire
	-- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_10, (copy) v_u_6, (copy) v_u_8
	if p133 >= 0 and p133 <= 0.33 then
		local v135 = p133 / 0.33
		local v136 = (p134 and 230 or 148) * (1 - v135 * v135)
		local v137 = v135 * 6
		local v138 = v136 * (0.44 + 0.56 * math.clamp(v137, 0, 1))
		local v139 = (p134 and 44 or 28) * (1 - v135)
		local v140 = p134 and v_u_9 or v_u_7
		local v141 = p134 and v_u_10 or v_u_6
		for v142 = -1, 1 do
			local v143 = v142 == 0 and v138 and v138 or v138 * 0.58
			local v144 = p131 + v139 * v142 * 0.72
			p130:pixel(v144, p132 - v143 * 0.5, v139 * 0.64, v143, v141, 0.12 + 0.5 * v135)
			p130:pixel(v144, p132 - v143 * 0.54, v139 * 0.42, v143, v140, 0.06 + 0.66 * v135)
			p130:pixel(v144, p132 - v143 * 0.63, v139 * 0.15, v143 * 0.95, v_u_8, 0.07 + 0.69 * v135)
		end
		for v145 = -1, 1, 2 do
			p130:pixel(p131 + v145 * 58 * v135, p132 - 7, 28 * (1 - v135), 6, v140, 0.38 * v135)
			p130:pixel(p131 + v145 * 40 * v135, p132 - v138 * 0.76, 6, 19, v140, 0.5 * v135)
		end
	end
end
function v_u_5.update(p146, p147, p148, p149) -- name: update
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_7, (copy) v_u_8, (copy) v_u_1
	p146:sync(p148.speed, p148.paused)
	local v150 = p147.clock
	local v151 = p147.views[p146.id]
	local v152 = p147.unitMap[p146.id]
	local v153
	if v152 then
		if v152.hp > 0 then
			v153 = not p148.done
		else
			v153 = false
		end
	else
		v153 = v152
	end
	if v153 then
		if p148.bossNuke and (p148.bossNuke.id == p146.id and (not p146.charge and (v150 < p148.bossNuke.untilAt and (p148.bossNuke.untilAt - 3.5 <= v150 and not p146.breakAt)))) then
			p146:chargeUp(p148.bossNuke.untilAt - 3.5, 3.5, v150)
		end
	else
		if p146.charge or p146.cast then
			p146:stop(1)
			p146:stop(2)
			p146:stop(3)
			p146:stop(4)
		end
		p146.charge = nil
		p146.cast = nil
		local v154 = p146.actors
		table.clear(v154)
	end
	if not p148.bossNuke and (p146.breakAt and v150 - p146.breakAt > 0.45) then
		p146.breakAt = nil
	end
	if p146.charge and p146.charge.due + 1.79 < v150 then
		p146.charge = nil
	end
	if p146.cast and p146.cast.time + (p146.cast.skill and 1.78 or 0.96) < v150 then
		p146.cast = nil
	end
	p146.count = 0
	p146.icons = 0
	local v155 = v_u_3.draw(p146.encore, p147, p146.id, v152, p149)
	if v155 then
		local v156 = p146.actors
		table.clear(v156)
	end
	if not v155 and (p149 and (v153 and (v151 and v151.x))) then
		local v157 = p146.cast
		local v158 = p146.charge
		local v159 = v151.x
		local v160 = v151.y - 110
		local v161 = v158 ~= nil
		if v161 or v157 and v157.skill then
			local v162 = v150 - (v161 and v158.due or v157.time + 0.85)
			if v162 < 0 then
				local v163 = 1 + v162 / (v161 and 3.5 or 0.85)
				local v164 = math.clamp(v163, 0, 1)
				local v165 = 29 + (v161 and 69 or 31) * v164
				local v166 = v160 - 65
				if v161 then
					p146:jewel(v159, v166, 110 + 60 * v164, 0.05)
				end
				for v167 = 1, 16 do
					local v168 = v150 * 2.6 + v167 * 0.392699
					local v169 = v167 % 2 == 0 and v_u_9 or v_u_7
					p146:pixel(v159 + math.cos(v168) * v165, v166 + math.sin(v168) * v165 * 0.72, 9, v167 % 4 == 0 and 17 or 6, v169, 0.11)
				end
			end
			for v170, v171 in pairs(p147.unitMap) do
				if v171.side ~= 1 or (v171.hp <= 0 or not p147.views[v170]) then
					continue
				end
				local v172, v173 = p147:Point(v170, true)
				if v162 < 0 then
					local v174 = -v162
					local v175 = math.min(0.94, v174) * 31 + 25
					for v176 = -1, 1, 2 do
						p146:pixel(v172 + v176 * v175, v173 - 6, 26, 7, v161 and v_u_9 or v_u_7)
						p146:pixel(v172 + v176 * (v175 + 11), v173 - 14, 5, 16, v_u_8)
						p146:pixel(v172 + v176 * (v175 - 13), v173 - 3, 10, 3, v161 and v_u_9 or v_u_7)
					end
					if not v161 then
						break
					end
					local v177 = v173 - 167
					local v178 = v150 * 5
					p146:jewel(v172, v177 + math.sin(v178) * 6, 48, 0)
					p146:pixel(v172, v173 - 137, 7, 10, v_u_9)
				elseif v161 then
					for v179, v180 in ipairs(v_u_1.move.beats) do
						p146:spire(v172, v173, v162 - v180, v179 == 4)
					end
				else
					p146:spire(v172 - 15, v173, v162, false)
					p146:spire(v172 + 15, v173, v162 - 0.4, false)
				end
			end
		elseif v157 then
			local v181 = v150 - v157.time
			if v181 > 0.2 and v181 < 0.64 then
				for v182 = 1, 13 do
					local v183 = (v182 - 7) * 8
					p146:pixel(v159 + 58, v160 + v183, v182 * 37 % 85 + 24, 4, v182 % 2 == 0 and v_u_7 or v_u_9, 0.41)
				end
			end
		end
		for v184, v185 in pairs(p146.actors) do
			local v186 = (v150 - v185.at) / 0.29
			if v186 >= 1 then
				p146.actors[v184] = nil
			else
				if v186 < 0 then
					continue
				end
				local v187 = (v185.big and 66 or 49) * math.sqrt(v186)
				p146:pixel(v185.x, v185.y, 66 * (1 - v186), 6, v_u_8, v186)
				p146:pixel(v185.x, v185.y, 6, 76 * (1 - v186), v_u_8, v186)
				for v188 = 1, 9 do
					local v189 = v188 * 0.698132
					p146:pixel(v185.x + v187 * math.cos(v189), v185.y + v187 * math.sin(v189) + 18 * v186 * v186, 9 - 6 * v186, 9 - 6 * v186, v188 % 2 == 0 and v_u_7 or v_u_9, v186)
				end
			end
		end
	end
	for v190, v191 in ipairs(p146.pool) do
		for v192 = (v190 == 1 and p146.count or p146.icons) + 1, #v191 do
			v191[v192].Visible = false
		end
	end
end
return v_u_5
-- Path : ReplicatedStorage.ManhwaPixel.VorakhFX
local v_u_1 = require(script.Parent.VorakhMedia)
local v_u_2 = require(script.Parent.GateV02Audio)
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = UDim2.fromOffset
local v_u_5 = math.clamp
local v_u_6 = math.cos
local v_u_7 = math.sin
local v_u_8 = math.round
local v_u_9 = math.max
local v_u_10 = math.min
function v_u_3.new(p11, p12, p13, p14) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_4
	local v15 = v_u_3
	local v16 = setmetatable({
		["c"] = nil,
		["id"] = nil,
		["field"] = nil,
		["front"] = nil,
		["back"] = nil,
		["pins"] = nil,
		["sounds"] = nil,
		["speed"] = 1,
		["stats"] = nil,
		["contacts"] = nil,
		["c"] = p11,
		["id"] = p13,
		["field"] = p12,
		["front"] = {},
		["back"] = {},
		["pins"] = {},
		["sounds"] = {},
		["stats"] = {},
		["contacts"] = {}
	}, v15)
	v16.sync = p14.sync
	v16.stop = p14.stop
	v16.volume = p14.volume
	local v17 = {}
	local v_u_18 = {}
	for _, v19 in ipairs({ v_u_1.poses, v_u_1.fx }) do
		for _, v20 in ipairs(v19) do
			if v17[v20.id] then
				continue
			end
			local v21 = Instance.new("ImageLabel")
			v21.Name = "VorakhVFX"
			v21.BackgroundTransparency = 1
			v21.BorderSizePixel = 0
			v21.ZIndex = 1
			v21.Visible = false
			v21.AnchorPoint = Vector2.new(0.5, 0.5)
			v21.ResampleMode = Enum.ResamplerMode.Pixelated
			v21.Parent = p12
			v21.Image = v20.id
			v21.ImageRectOffset = Vector2.new(v20.x, v20.y)
			v21.ImageRectSize = Vector2.new(v20.w, v20.h)
			v21.Size = v_u_4(2, 2)
			v21.Visible = true
			v21.ImageTransparency = 0.995
			local v22 = v16.pins
			table.insert(v22, v21)
			table.insert(v_u_18, v21)
			v17[v20.id] = true
		end
	end
	local v23 = p11.audio
	if v23 and v23.master then
		for v24 = 1, 4 do
			local v25 = Instance.new("AudioPlayer")
			v25.Name = "VorakhVoice" .. v24
			v25.Asset = "rbxassetid://97766629060767"
			v25.Volume = 0
			v25.Parent = v23.root
			local v26 = Instance.new("Wire")
			v26.SourceInstance = v25
			v26.TargetInstance = v23.master
			v26.Parent = v25
			v16.sounds[v24] = v25
			table.insert(v_u_18, v25)
		end
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_18
		local function v27()
			-- upvalues: (ref) v_u_18
			game:GetService("ContentProvider"):PreloadAsync(v_u_18)
		end
		pcall(v27)
	end)
	return v16
end
function v_u_3.loaded(p28) -- name: loaded
	for _, v29 in ipairs(p28.pins) do
		if v29.IsLoaded then
			continue
		end
		return false
	end
	return true
end
function v_u_3.ready(p30) -- name: ready
	local v31 = p30.sounds[1] and p30.sounds[1].IsReady
	if v31 then
		v31 = p30.sounds[2].IsReady
	end
	return v31
end
function v_u_3.play(p32, p33, p34, p35, p36) -- name: play
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	local v37 = p32.sounds[p33]
	if v37 and (v37.IsReady and p32:volume() > 0) then
		local v38 = v_u_2[p34][p35]
		p32:stop(p33)
		v37.PlaybackRegion = NumberRange.new(v38[1], v38[1] + v38[2])
		v37.TimePosition = v38[1]
		v37.PlaybackSpeed = v_u_5(p32.speed, 1, 3)
		v37:SetAttribute("Gain", p36)
		v37.Volume = p32:volume() * p36
		v37:Play()
		p32.stats.audio = (p32.stats.audio or 0) + 1
	end
end
function v_u_3.close(p39) -- name: close
	for v40, v41 in ipairs(p39.sounds) do
		p39:stop(v40)
		v41:Destroy()
	end
	for _, v42 in ipairs({ p39.front, p39.back, p39.pins }) do
		for _, v43 in ipairs(v42) do
			v43:Destroy()
		end
		table.clear(v42)
	end
	local v44 = p39.sounds
	table.clear(v44)
	local v45 = p39.contacts
	table.clear(v45)
end
function v_u_3.event(p46, p47, p48, p49, p50, p51) -- name: event
	local v52 = p48.kind
	p46.speed = p47.c.b and p47.c.b.speed or p46.speed
	if v52 == "attack" or (v52 == "special" or (v52 == "nuke_charge" or v52 == "nuke")) then
		p46.move = v52
		p46.at = p48.time
		p46.target = p48.t or p49.target
		p46.stats[v52] = (p46.stats[v52] or 0) + 1
		p46.lastHit = nil
		if v52 == "attack" then
			p46:play(1, 6, "wind", 0.65)
			return
		end
		if v52 == "special" then
			p46:play(1, 5, "pre", 0.73)
			p46:play(4, 1, "domain", 0.39)
			return
		end
		if v52 == "nuke_charge" then
			p46:play(3, 5, "charge", 0.82)
			return
		end
		p46:stop(3)
		p46:play(4, 5, "ult", 0.79)
		p46:play(1, 1, "ult", 0.46)
		if p47.c.p.settings.shake ~= false and p47.c.p.settings.fx then
			p47.shakeAt = p47.clock
			p47.shakePower = 4
			return
		end
	else
		if v52 == "nuke_break" then
			p46:stop(3)
			p46.move = "cancel"
			p46.at = p48.time
			p46.stats.breaks = (p46.stats.breaks or 0) + 1
			return
		end
		if v52 == "hit" and ((p48.n or 0) + (p48.absorbed or 0) > 0 and (p48.sourceKind ~= "gear" and p48.sourceKind ~= "poison")) then
			if #p46.contacts < 12 then
				local v53 = p46.contacts
				local v54 = {
					["at"] = p48.time,
					["x"] = p50,
					["y"] = p51,
					["big"] = p48.special
				}
				table.insert(v53, v54)
			end
			if p46.lastHit ~= p48.time then
				p46.lastHit = p48.time
				if p46.move == "special" then
					p46:play(2, p48.time - p46.at > 1.12 and 5 or 1, "special", 0.79)
				elseif p46.move ~= "nuke" then
					p46:play(2, 5, "hit", 0.74)
				end
				p46.stats.hits = (p46.stats.hits or 0) + 1
			end
		end
	end
end
local v_u_55 = {
	-35,
	-12,
	0,
	10,
	-35,
	-14,
	0,
	26
}
function v_u_3.pose(p56, p57, p58, _, p59, p60) -- name: pose
	-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_1, (copy) v_u_55
	local v61 = p57.clock
	local v62 = v61 - (p56.at or 0)
	local v63 = p56.move
	local v64 = v_u_7(v61 * 3.45)
	local v65 = v64 > 0.12 and 2 or 1
	local v66 = 0
	local v67 = v64 * -2.6
	local v68 = 0
	if v63 == "attack" and v62 < 0.94 then
		local v69 = v_u_5((v62 - 0.2) / 0.25, 0, 1)
		local v70 = v69 * v69 * (3 - 2 * v69)
		local v71 = v_u_5((0.91 - v62) / 0.46, 0, 1)
		local v72 = v70 * (v71 * v71 * (3 - 2 * v71))
		v65 = v62 < 0.08 and 2 or (v62 < 0.325 and 3 or (v62 < 0.68 and 4 or 2))
		local v73 = v_u_5((v62 - 0) / 0.21, 0, 1)
		local v74 = v73 * v73 * (3 - 2 * v73)
		local v75 = v_u_5((0.32 - v62) / 0.11000000000000001, 0, 1)
		v66 = 19 * (v74 * (v75 * v75 * (3 - 2 * v75))) - 103 * v72
		local v76 = v_u_5((v62 - 0.05) / 0.22000000000000003, 0, 1)
		local v77 = v76 * v76 * (3 - 2 * v76)
		local v78 = v_u_5((0.46 - v62) / 0.19, 0, 1)
		v67 = -11 * (v77 * (v78 * v78 * (3 - 2 * v78))) + 6 * v72
		local v79 = v_u_5((v62 - 0) / 0.21, 0, 1)
		local v80 = v79 * v79 * (3 - 2 * v79)
		local v81 = v_u_5((0.36 - v62) / 0.15, 0, 1)
		v68 = 5 * (v80 * (v81 * v81 * (3 - 2 * v81))) - 4 * v72
	elseif v63 == "special" and v62 < 2.04 then
		v65 = v62 < 0.56 and 5 or (v62 < 0.98 and 6 or (v62 < 1.15 and 5 or (v62 < 1.74 and 6 or 2)))
		local v82 = v_u_5((v62 - 0) / 0.44, 0, 1)
		local v83 = v82 * v82 * (3 - 2 * v82)
		local v84 = v_u_5((0.61 - v62) / 0.16999999999999998, 0, 1)
		local v85 = 15 * (v83 * (v84 * v84 * (3 - 2 * v84)))
		local v86 = v_u_5((v62 - 0.51) / 0.18999999999999995, 0, 1)
		local v87 = v86 * v86 * (3 - 2 * v86)
		local v88 = v_u_5((0.99 - v62) / 0.29000000000000004, 0, 1)
		local v89 = v85 - 38 * (v87 * (v88 * v88 * (3 - 2 * v88)))
		local v90 = v_u_5((v62 - 1.08) / 0.18999999999999995, 0, 1)
		local v91 = v90 * v90 * (3 - 2 * v90)
		local v92 = v_u_5((1.91 - v62) / 0.6399999999999999, 0, 1)
		v66 = v89 - 52 * (v91 * (v92 * v92 * (3 - 2 * v92)))
		local v93 = v_u_5((v62 - 0.03) / 0.52, 0, 1)
		local v94 = v93 * v93 * (3 - 2 * v93)
		local v95 = v_u_5((1.71 - v62) / 1.16, 0, 1)
		v67 = -14 * (v94 * (v95 * v95 * (3 - 2 * v95)))
	elseif v63 == "nuke_charge" then
		v65 = v62 < 0.31 and 5 or (v62 < 0.62 and 3 or 7)
		local v96 = v_u_7(v62 * 34) * 2
		local v97 = v_u_5(v62 / 2, 0, 1)
		v66 = v96 * (v97 * v97 * (3 - 2 * v97))
		local v98 = v_u_5(v62 / 0.97, 0, 1)
		v67 = -34 * (v98 * v98 * (3 - 2 * v98)) - v_u_7(v62 * 4) * 4
	elseif v63 == "nuke" and v62 < 0.96 then
		v65 = v62 < 0.67 and 8 or 2
		local v99 = v_u_5((v62 - 0) / 0.14, 0, 1)
		local v100 = v99 * v99 * (3 - 2 * v99)
		local v101 = v_u_5((0.67 - v62) / 0.53, 0, 1)
		v67 = 8 * (v100 * (v101 * v101 * (3 - 2 * v101)))
		local v102 = v_u_5((v62 - -0.12) / 0.35, 0, 1)
		local v103 = v102 * v102 * (3 - 2 * v102)
		local v104 = v_u_5((0.92 - v62) / 0.6900000000000001, 0, 1)
		v66 = -29 * (v103 * (v104 * v104 * (3 - 2 * v104)))
	elseif v63 == "cancel" and v62 < 0.46 then
		local v105 = v_u_5((v62 - 0) / 0.13, 0, 1)
		local v106 = v105 * v105 * (3 - 2 * v105)
		local v107 = v_u_5((0.45 - v62) / 0.32, 0, 1)
		v66 = 23 * (v106 * (v107 * v107 * (3 - 2 * v107)))
		local v108 = v_u_5((v62 - 0) / 0.13, 0, 1)
		local v109 = v108 * v108 * (3 - 2 * v108)
		local v110 = v_u_5((0.43 - v62) / 0.3, 0, 1)
		v68 = 6 * (v109 * (v110 * v110 * (3 - 2 * v110)))
		v65 = 2
	elseif v61 - (p58.hitAt or -9) < 0.15 then
		local v111 = v61 - p58.hitAt
		local v112 = v_u_5((v111 - 0) / 0.045, 0, 1)
		local v113 = v112 * v112 * (3 - 2 * v112)
		local v114 = v_u_5((0.15 - v111) / 0.105, 0, 1)
		v66 = 8 * (v113 * (v114 * v114 * (3 - 2 * v114)))
		v65 = 2
		v68 = 2
	elseif v61 < 0.62 then
		v65 = v61 < 0.3 and 8 or 2
		local v115 = v_u_5(v61 / 0.62, 0, 1)
		v66 = 48 * (1 - v115 * v115 * (3 - 2 * v115))
		local v116 = v_u_5(v61 / 0.4, 0, 1)
		v67 = -28 * (1 - v116 * v116 * (3 - 2 * v116))
	end
	p58.guardPhase = v65 - 1
	p58.guardAngle = v68
	p58.guardGhost = false
	p58.guardMove = nil
	p58.riftScale = 214 / v_u_1.poses[1].h
	p58.riftBlend = 1
	p56.poseIndex = v65
	return p59 + v66 + v_u_55[v65], p60 + v67, v67
end
function v_u_3.stamp(p117, p118, p119, p120, p121, p122, p123, p124, p125) -- name: stamp
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_8, (copy) v_u_5
	if p125 <= 0.02 or (p122 < 2 or p123 < 2) then
		return
	else
		local v126 = p118 and p117.back or p117.front
		local v127 = (v126.used or 0) + 1
		if (p117.low and 17 or 44) >= v127 then
			local v128 = v126[v127]
			if not v128 then
				local v129 = p118 and p117.floor or p117.field
				v128 = Instance.new("ImageLabel")
				v128.Name = "VorakhVFX"
				v128.BackgroundTransparency = 1
				v128.BorderSizePixel = 0
				v128.ZIndex = p118 and 6 or 156
				v128.Visible = false
				v128.AnchorPoint = Vector2.new(0.5, 0.5)
				v128.ResampleMode = Enum.ResamplerMode.Pixelated
				v128.Parent = v129
				v126[v127] = v128
			end
			v126.used = v127
			if v128:GetAttribute("Cell") ~= p119 then
				local v130 = v_u_1.fx[p119]
				v128.Image = v130.id
				v128.ImageRectOffset = Vector2.new(v130.x, v130.y)
				v128.ImageRectSize = Vector2.new(v130.w, v130.h)
				v128:SetAttribute("Cell", p119)
			end
			v128.Position = v_u_4(v_u_8(p120), (v_u_8(p121)))
			v128.Size = v_u_4(v_u_8(p122), (v_u_8(p123)))
			v128.Rotation = p124 or 0
			v128.ImageTransparency = 1 - v_u_5(p125, 0, 1)
			v128.Visible = true
		end
	end
end
local function v_u_139(p131) -- name: area
	-- upvalues: (copy) v_u_10, (copy) v_u_9
	local v132 = (1 / 0)
	local v133 = (-1 / 0)
	local v134 = 0
	local v135 = 0
	for _, v136 in pairs(p131.unitMap) do
		if v136.side ~= 1 or (v136.hp <= 0 or v136.summoned) then
			continue
		end
		local v137, v138 = p131.c:Position(v136)
		v132 = v_u_10(v132, v137)
		v133 = v_u_9(v133, v137)
		v134 = v134 + v138
		v135 = v135 + 1
	end
	if v135 == 0 then
		return 350, 550, 300
	else
		return (v132 + v133) / 2, v134 / v135, v_u_9(285, v133 - v132 + 112)
	end
end
function v_u_3.update(p140, p141, p142, p143) -- name: update
	-- upvalues: (copy) v_u_5
	local v144 = p141.clock
	local v145 = p141.views[p140.id]
	p140:sync(p142.speed, p142.paused or (p142.choice or p142.rescueLeft))
	p140.front.used = 0
	p140.back.used = 0
	p140.floor = p141.ground
	p140.low = p141.reducedLayers or p141.c.p.settings.dataSaver
	local v146 = p142.bossNuke
	if not p140.move and (v146 and v146.id == p140.id) then
		p140.move = "nuke_charge"
		p140.at = v146.untilAt - 3.5
	end
	if v145 and (v145.x and (not v145.retire and v145.data.hp > 0)) then
		if p143 then
			p140:draw(p141, v145, v144)
		end
	else
		if p140.move then
			for v147 in ipairs(p140.sounds) do
				p140:stop(v147)
			end
		end
		p140.move = nil
		local v148 = p140.contacts
		table.clear(v148)
	end
	for v149 = #p140.contacts, 1, -1 do
		local v150 = p140.contacts[v149]
		local v151 = (v144 - v150.at) / 0.29
		if v151 > 1 then
			table.remove(p140.contacts, v149)
		else
			if not p143 or v151 < 0 then
				continue
			end
			local v152 = v150.big and 148 or 108
			local v153 = v_u_5(v151, 0, 1)
			local v154 = v152 * (0.68 + 0.54 * (v153 * v153 * (3 - 2 * v153)))
			p140:stamp(false, 3, v150.x, v150.y, v154, v154, 12 * v151, (1 - v151) ^ 0.65)
		end
	end
	local v155 = p140.front
	for v156 = v155.used + 1, #v155 do
		v155[v156].Visible = false
	end
	local v157 = p140.back
	for v158 = v157.used + 1, #v157 do
		v157[v158].Visible = false
	end
end
function v_u_3.draw(p159, p160, p161, p162) -- name: draw
	-- upvalues: (copy) v_u_55, (copy) v_u_5, (copy) v_u_7, (copy) v_u_139, (copy) v_u_6
	local v163 = p162 - (p159.at or 0)
	local v164 = p159.move
	local v165 = p159.poseIndex or 1
	local v166 = p161.x - v_u_55[v165]
	local v167 = p161.y
	local v168
	if v164 == "nuke_charge" then
		local v169 = v_u_5(v163 / 3.5, 0, 1)
		v168 = v169 * v169 * (3 - 2 * v169) or 0
	else
		v168 = 0
	end
	local v170 = v_u_7(p162 * 2.3) * 9 + 234 + 106 * v168
	p159:stamp(true, 1, v166, v167 - 112, v170, v170, -p162 * 17, 0.5 + v168 * 0.4)
	p159:stamp(true, 8, v166, v167 - 2, v170 * 0.96, v170 * 0.21, 0, 0.4)
	if not p159.low then
		for v171 = 1, 6 do
			local v172 = (p162 * 0.61 + v171 * 0.317) % 1
			local v173 = p162 * 1.31 + v171 * 2.4
			local v174 = (v171 % 3 * 5 + 9) * (1 + v168)
			p159:stamp(true, 3, v166 + v_u_7(v173) * (107 + 12 * v168), v167 - 10 - 226 * v172, v174, v174, v171 * 67, v_u_7(v172 * 3.141592653589793) * 0.82)
		end
	end
	if v164 == "attack" and (v163 >= 0 and v163 < 0.95) then
		local v175, v176 = p160:Point(p159.target)
		local v177 = v_u_5((v163 - 0) / 0.27, 0, 1)
		local v178 = v177 * v177 * (3 - 2 * v177)
		local v179 = v_u_5((0.36 - v163) / 0.08999999999999997, 0, 1)
		local v180 = v178 * (v179 * v179 * (3 - 2 * v179))
		p159:stamp(false, 3, v166 - 93, v167 - 243, 108 * v180, 108 * v180, 20, v180)
		for v181 = 0, p159.low and 1 or 3 do
			local v182 = (v163 - 0.29 - v181 * 0.026) / 0.19
			if v182 < 0 or v182 > 1.68 then
				continue
			end
			local v183 = v_u_5(v182, 0, 1)
			local v184 = v166 - 122
			local v185 = v184 + (v175 - v184) * v183
			local v186 = v167 - 171
			local v187 = v186 + (v176 - v186) * v183 - v_u_7(v183 * 3.141592653589793) * 29
			local v188 = 148 + 59 * v183
			local v189 = 188 + 43 * v183
			local v190 = -33 + 63 * v183
			local v191 = 1 - v181 * 0.22
			local v192 = v_u_5((v182 - 1) / 0.63, 0, 1)
			p159:stamp(false, 4, v185, v187, v188, v189, v190, v191 * (1 - v192 * v192 * (3 - 2 * v192)))
		end
		if v163 >= 0.48 then
			local v193 = (v163 - 0.48) / 0.43
			local v194 = v176 + 52
			local v195 = v_u_5(v193, 0, 1)
			local v196 = 235 + 94 * (v195 * v195 * (3 - 2 * v195))
			local v197 = v_u_5(v193, 0, 1)
			p159:stamp(false, 7, v175, v194, v196, 128, 0, 1 - v197 * v197 * (3 - 2 * v197))
		end
		return
	elseif v164 and v164 ~= "cancel" then
		local v198, v199, v200 = v_u_139(p160)
		local v201 = v199 - 70
		if v164 == "special" and v163 < 2.04 then
			local v202 = p161.x - (v165 == 6 and 127 or 32)
			local v203 = v167 - (v165 == 6 and 148 or 119)
			local v204 = v_u_5((v163 - 0) / 0.48, 0, 1)
			local v205 = v204 * v204 * (3 - 2 * v204)
			local v206 = v_u_5((1.61 - v163) / 1.1300000000000001, 0, 1)
			local v207 = v205 * (v206 * v206 * (3 - 2 * v206))
			p159:stamp(false, 1, v202, v203, 125 * v207, 125 * v207, v163 * 186, 0.91)
			p159:stamp(false, 5, v202, v203, 68 * v207, 68 * v207, -v163 * 182, 1)
			p159:stamp(true, 1, v198, v199, v200 * 1.23, 86, 0, v207 * 0.89)
			for v208 = 1, 2 do
				local v209 = v163 - (v208 == 1 and 0.92 or 1.37)
				if v209 < -0.37 or v209 > 0.52 then
					continue
				end
				for v210 = -1, 1 do
					local v211 = v198 + v210 * v200 * 0.35
					local v212 = v_u_5(1 + v209 / 0.37, 0, 1)
					local v213 = v208 == 1 and -1 or 1
					local v214 = v202 + (v211 - v202) * v212
					local v215 = v203 + (v201 - v203) * v212 + v213 * (v210 * 42 + 84) * v_u_7(v212 * 3.141592653589793)
					if v209 < 0.08 then
						local v216 = v201 - v203 + v213 * (v210 * 42 + 84) * 3.141592653589793 * v_u_6(v212 * 3.141592653589793)
						local v217 = v211 - v202
						local v218 = math.atan2(v216, v217)
						local v219 = math.deg(v218) - 180
						local v220 = v_u_5(v209 / 0.08, 0, 1)
						p159:stamp(false, 2, v214, v215, 203, 117, v219, 1 - v220 * v220 * (3 - 2 * v220))
					end
					if v209 < 0 then
						continue
					end
					local v221 = v209 / 0.52
					local v222 = v208 == 1 and 176 or 232
					local v223 = v_u_5(v221, 0, 1)
					local v224 = v222 * (1 + 0.4 * (v223 * v223 * (3 - 2 * v223)))
					local v225 = v210 * 37 + 64 * v221
					local v226 = v_u_5(v221, 0, 1)
					p159:stamp(false, 8, v211, v201, v224, v224, v225, 1 - v226 * v226 * (3 - 2 * v226))
					local v227 = v224 * 0.8
					local v228 = v224 * 0.8
					local v229 = v210 * 20
					local v230 = v_u_5(v221 * 1.9, 0, 1)
					p159:stamp(false, 3, v211, v201, v227, v228, v229, 1 - v230 * v230 * (3 - 2 * v230))
				end
			end
			return
		elseif v164 == "nuke_charge" then
			local v231 = v_u_5(v163 / 3.5, 0, 1)
			local v232 = v_u_5(v231, 0, 1)
			local v233 = 228 + 144 * (v232 * v232 * (3 - 2 * v232))
			local v234 = v200 * 1.5
			local v235 = v_u_5(v231 * 6, 0, 1)
			p159:stamp(true, 1, v198, v199, v234, 135, 0, v235 * v235 * (3 - 2 * v235))
			p159:stamp(true, 8, v198, v199, v200 * 1.3 * (1 - v231 * 0.59), 96 * (1 - v231 * 0.59), 0, 0.86)
			local v236 = v201 - 202 - v_u_7(v163 * 2.21) * 23
			local v237 = v233 * 1.31
			local v238 = v233 * 1.31
			local v239 = 48 * v163
			local v240 = v_u_5(v231 * 3, 0, 1)
			p159:stamp(true, 1, v198, v236, v237, v238, v239, v240 * v240 * (3 - 2 * v240))
			local v241 = -36 * v163
			local v242 = v_u_5(v231 * 4, 0, 1)
			p159:stamp(false, 5, v198, v236, v233, v233, v241, v242 * v242 * (3 - 2 * v242))
			local v243 = v_u_5(v231, 0, 1)
			local v244 = 64 + 151 * (v243 * v243 * (3 - 2 * v243))
			p159:stamp(false, 5, v166, v167 - 258, v244, v244, v163 * 67, 0.94)
			for v245 = 1, p159.low and 3 or 7 do
				local v246 = (v163 * 1.35 + v245 * 0.29) % 1
				local v247 = v166 + (v198 - v166) * v246
				local v248 = v167 - 258
				p159:stamp(false, 2, v247, v248 + (v236 - v248) * v246 + v_u_7(v246 * 3.141592653589793) * 63 * v_u_7(v245 * 9.5), 102, 57, -5, v_u_7(v246 * 3.141592653589793) * 0.86)
			end
			for v249 = -1, 1 do
				local v250 = v198 + v249 * v200 * 0.36
				local v251 = v163 * 108 + v249 * 26
				local v252 = v_u_5((v231 - 0.48) * 4, 0, 1)
				p159:stamp(true, 1, v250, v201, 94, 94, v251, v252 * v252 * (3 - 2 * v252))
				local v253 = v_u_5((v231 - 0.78) * 4.6, 0, 1)
				local v254 = 213 * (v253 * v253 * (3 - 2 * v253))
				local v255 = v201 - 150
				local v256 = v_u_5((v231 - 0.81) * 5.2, 0, 1)
				p159:stamp(false, 6, v250, v255, v254, 322, 0, 0.54 * (v256 * v256 * (3 - 2 * v256)))
			end
		elseif v164 == "nuke" and v163 < 1.11 then
			local v257 = v_u_5(v163 / 1.11, 0, 1)
			p159:stamp(true, 7, v198, v199, v200 * 1.56, 274, 0, 1 - v257)
			p159:stamp(false, 7, v166 - 53, v167 + 4, 273, 133, 0, 1 - v257)
			for v258 = -2, 2 do
				local v259 = v198 + v258 * v200 * 0.19
				local v260 = 1 - math.abs(v258) * 0.16
				local v261 = v_u_5((v257 - 0.33 + math.abs(v258) * 0.061) / 0.57, 0, 1)
				local v262 = v261 * v261 * (3 - 2 * v261)
				p159:stamp(false, 6, v259, v199 - 201, v260 * 309 * (1 - v262), v260 * 504, 0, 1 - v262)
			end
			local v263 = v_u_5(v257, 0, 1)
			local v264 = v200 * (1 + v263 * v263 * (3 - 2 * v263))
			local v265 = v_u_5(v257, 0, 1)
			local v266 = 412 * (1 + v265 * v265 * (3 - 2 * v265))
			local v267 = 47 * v257
			local v268 = v_u_5(v257, 0, 1)
			p159:stamp(false, 8, v198, v201, v264, v266, v267, 1 - v268 * v268 * (3 - 2 * v268))
			local v269 = 430 * (1 - v257)
			local v270 = 430 * (1 - v257)
			local v271 = 27 * v257
			local v272 = v_u_5(v257 * 2, 0, 1)
			p159:stamp(false, 3, v198, v201, v269, v270, v271, 1 - v272 * v272 * (3 - 2 * v272))
			for v273 = 1, p159.low and 4 or 12 do
				local v274 = v273 * 2.3999
				local v275 = v_u_5(v257, 0, 1)
				local v276 = (112 + 262 * (v275 * v275 * (3 - 2 * v275))) * (v273 % 4 * 0.08 + 1)
				local v277 = v198 + v_u_6(v274) * v276
				local v278 = v201 + v_u_7(v274) * v276 * 0.61
				local v279 = math.deg(v274) + 180 * v257
				local v280 = v_u_5(v257, 0, 1)
				p159:stamp(false, 4, v277, v278, 101, 172, v279, 1 - v280 * v280 * (3 - 2 * v280))
			end
		end
	else
		return
	end
end
return v_u_3
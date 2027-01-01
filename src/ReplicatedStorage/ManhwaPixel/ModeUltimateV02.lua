-- Path : ReplicatedStorage.ManhwaPixel.ModeUltimateV02
local v_u_1 = require(script.Parent.ModeUltimateRules)
local v_u_2 = require(script.Parent.ModeUltimateAssets)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = {}
v_u_4.__index = v_u_4
local v_u_5 = math.clamp
local v_u_6 = math.round
local v_u_7 = UDim2.fromOffset
local function v_u_14(p8) -- name: bar
	-- upvalues: (copy) v_u_3
	local v9 = p8.ZIndex + 36
	local v10 = v_u_3.Frame(p8, "ModeCharge", 313, 3, 406, 40, Color3.fromRGB(14, 18, 35))
	v10.ZIndex = v9
	v10.BackgroundTransparency = 0.12
	v10.Visible = false
	local v11 = v_u_3.Text(v10, "", 2, 0, 402, 19, 15, Color3.fromRGB(255, 195, 85), Enum.TextXAlignment.Center)
	local v12 = v_u_3.Text(v10, "FILL THE BAR, STUN OR FREEZE TO INTERRUPT", 2, 18, 402, 17, 12, Color3.fromRGB(229, 237, 255), Enum.TextXAlignment.Center)
	local v13 = v_u_3.Frame(v10, "Interrupt", 0, 36, 0, 4, Color3.fromRGB(101, 232, 210))
	v11.ZIndex = v9 + 1
	v12.ZIndex = v9 + 1
	v13.ZIndex = v9 + 1
	return v10, v11, v13
end
local function v_u_36(p15, p16, p17, p18, p19, p20, p21) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_2, (copy) v_u_14
	local v22 = v_u_1.Id(p17)
	local v23 = {
		["c"] = p15,
		["row"] = v22,
		["id"] = p17.id,
		["battleId"] = p16.id,
		["pins"] = {},
		["sounds"] = {},
		["stats"] = {},
		["trial"] = p21,
		["speed"] = p16.speed or 1
	}
	local v24 = v_u_4
	local v25 = setmetatable(v23, v24)
	local v26 = v22 / 5
	local v27 = math.ceil(v26)
	v25.layers = require(script.Parent["ModeUltimateFrames" .. v27])[v22]
	v25.scale = v_u_2.scale[v22]
	local v28 = {}
	local v29 = p21 and (p18.ZIndex + 1 or 6) or 6
	local v30 = Instance.new("ImageLabel")
	v30.Name = "ModeUltBack"
	v30.BackgroundTransparency = 1
	v30.Visible = false
	v30.ZIndex = v29
	v30.ResampleMode = Enum.ResamplerMode.Pixelated
	v30.ScaleType = Enum.ScaleType.Stretch
	v30.Parent = p19
	local v31 = Instance.new("ImageLabel")
	v31.Name = "ModeUltFront"
	v31.BackgroundTransparency = 1
	v31.Visible = false
	v31.ZIndex = p20
	v31.ResampleMode = Enum.ResamplerMode.Pixelated
	v31.ScaleType = Enum.ScaleType.Stretch
	v31.Parent = p18
	__set_list(v28, 1, {v30, v31})
	v25.guildLayers = v28
	if p21 then
		local v32, v33, v34 = v_u_14(p18)
		v25.bar = v32
		v25.title = v33
		v25.fill = v34
		v25.banner = v25.bar
		v25.bannerTitle = v25.title
	end
	local v35 = v22 >= 30 and 30 or (v22 >= 22 and 22 or (v22 >= 14 and 14 or 1))
	v25.audio = v_u_2.audio[v35]
	v25.offset = (v22 - v35) * 6.4 + 0.4
	v25.field = p18
	v25:prepare()
	return v25
end
function v_u_4.bind(p37, p38) -- name: bind
	-- upvalues: (copy) v_u_1, (copy) v_u_36
	if not p37.c.rift then
		local v39 = nil
		for _, v40 in ipairs(p38.units) do
			if v40.modeUltimate == 55 or (not v_u_1.Id(v40) or v40.hp <= 0) then
				continue
			end
			v39 = v40
		end
		local v41 = p37.modeFX
		if v41 and (v41.battleId ~= p38.id or (not v39 or (v41.row ~= v39.modeUltimate or v41.id ~= v39.id))) then
			v41:close()
			p37.modeFX = nil
		end
		if v39 and not (p38.done or p37.modeFX) then
			p37.modeFX = v_u_36(p37.c, p38, v39, p37.effects, p37.ground, 157, false)
		end
	end
end
function v_u_4.track(p42, p43) -- name: track
	-- upvalues: (copy) v_u_1, (copy) v_u_36
	if v_u_1.Id(p43) and not p42.modeFX then
		p42.modeUnit = p43
		p42.modeFX = v_u_36(p42.c, p42.b, p43, p42.field, p42.field, p42.field.ZIndex + 18, true)
	end
end
function v_u_4.prepare(p44) -- name: prepare
	-- upvalues: (copy) v_u_2, (copy) v_u_7
	local v45 = p44.c.p.settings
	local v46 = p44.c.audio
	if not p44.pinned and v45.fx ~= false or not p44.sounds[3] and (v46 and (v46.master and (v45.sfx ~= false and v45.sfxVolume ~= 0))) then
		local v_u_47 = {}
		if v45.fx ~= false and not p44.pinned then
			p44.pinned = true
			local v48 = {}
			for _, v49 in ipairs(p44.layers) do
				for _, v50 in ipairs(v49) do
					if v50[4] <= 0 or v48[v50[1]] then
						continue
					end
					v48[v50[1]] = true
					local v51 = p44.field
					local v52 = p44.field.ZIndex
					local v53 = Instance.new("ImageLabel")
					v53.Name = "ModeUltPin"
					v53.BackgroundTransparency = 1
					v53.Visible = false
					v53.ZIndex = v52
					v53.ResampleMode = Enum.ResamplerMode.Pixelated
					v53.ScaleType = Enum.ScaleType.Stretch
					v53.Parent = v51
					v53.Image = v_u_2.textures[v50[1]]
					v53.Size = v_u_7(2, 2)
					v53.ImageTransparency = 0.995
					v53.Visible = true
					local v54 = p44.pins
					table.insert(v54, v53)
					table.insert(v_u_47, v53)
				end
			end
		end
		if not p44.sounds[3] and (v46 and (v46.master and (v45.sfx ~= false and (v45.sfxVolume or 8) > 0))) then
			local v55 = Instance.new("AudioPlayer")
			v55.Name = "ModeUltimateV02"
			v55.Asset = p44.audio
			v55.Volume = 0
			v55.Parent = v46.root
			local v56 = Instance.new("Wire")
			v56.SourceInstance = v55
			v56.TargetInstance = v46.master
			v56.Parent = v55
			p44.sounds[3] = v55
			table.insert(v_u_47, v55)
		end
		if #v_u_47 > 0 then
			task.spawn(function()
				-- upvalues: (copy) v_u_47
				local function v57()
					-- upvalues: (ref) v_u_47
					game:GetService("ContentProvider"):PreloadAsync(v_u_47)
				end
				pcall(v57)
			end)
		end
	end
end
function v_u_4.ready(p58) -- name: ready
	local v59 = p58.sounds[3]
	local v60
	if v59 == nil then
		v60 = false
	else
		v60 = v59.IsReady
	end
	return v60
end
function v_u_4.loaded(p61) -- name: loaded
	if not p61.pinned then
		return false
	end
	for _, v62 in ipairs(p61.pins) do
		if v62.IsLoaded then
			continue
		end
		return false
	end
	return true
end
function v_u_4.clear(p63) -- name: clear
	p63.charge = nil
	local v64 = p63.sounds[3]
	if v64 then
		v64:Stop()
	end
	if p63.bar then
		p63.bar.Visible = false
	end
	for _, v65 in ipairs(p63.guildLayers) do
		v65.Visible = false
	end
end
function v_u_4.close(p66) -- name: close
	p66:clear()
	if p66.bar then
		p66.bar:Destroy()
	end
	if p66.sounds[3] then
		p66.sounds[3]:Destroy()
	end
	for _, v67 in ipairs({ p66.pins, p66.guildLayers }) do
		for _, v68 in ipairs(v67) do
			v68:Destroy()
		end
	end
	local v69 = p66.sounds
	table.clear(v69)
end
function v_u_4.sound(p70, p71, p72) -- name: sound
	-- upvalues: (copy) v_u_5
	local v73 = p70.sounds[3]
	local v74 = p70.charge
	if v73 and (v73.IsReady and v74) then
		local v75 = p70.c.audio
		local v76 = p70.c.p.settings
		local v77 = v74.fired and 3.5 + p71 - v74.fired or p71 - v74.time
		local v78 = v_u_5((v76.sfxVolume or (v75.volume or 8)) * 0.1, 0, 1)
		if p72 or (v75.paused or (v75.muted or (v76.sfx == false or (v78 <= 0 or (v77 < 0 or v77 >= 5.63))))) then
			if v73.IsPlaying then
				v73:Stop()
			end
			v74.playing = false
			return
		else
			v73.Volume = v78 * 0.77
			v73.PlaybackSpeed = v_u_5(p70.speed, 1, 3)
			if v74.playing then
				local v79 = v73.TimePosition - p70.offset - v77
				if math.abs(v79) > 0.22 and v73.IsPlaying then
					v73.TimePosition = p70.offset + v77
				end
			else
				v73.PlaybackRegion = NumberRange.new(p70.offset, p70.offset + 5.98)
				v73.TimePosition = p70.offset + v77
				v73:Play()
				v74.playing = true
			end
		end
	else
		return
	end
end
function v_u_4.begin(p80, p81) -- name: begin
	if p80.charge then
		local v82 = p80.charge.time - p81
		if math.abs(v82) < 0.03 then
			return
		end
	end
	p80:clear()
	p80.charge = {
		["time"] = nil,
		["due"] = nil,
		["last"] = nil,
		["i"] = 1,
		["time"] = p81,
		["due"] = p81 + 3.5,
		["last"] = p81 + 3.5
	}
	p80.stats.u = (p80.stats.u or 0) + 1
end
function v_u_4.event(p83, p84) -- name: event
	if p84.a ~= p83.id then
		return false
	end
	local v85 = p84.time
	if p84.kind == "nuke_charge" then
		p83:begin(v85)
	elseif p84.kind == "nuke_break" then
		p83.stats.cancel = (p83.stats.cancel or 0) + 1
		p83:clear()
		if p83.trial then
			p83.c.audio:Play("shield")
		end
	elseif p84.kind == "nuke" then
		if not p83.charge then
			p83:begin(v85 - 3.5)
		end
		local v86 = p83.charge
		if not v86.fired then
			v86.fired = v85
			v86.last = v85
			p83.stats.fire = (p83.stats.fire or 0) + 1
			if not p83:ready() then
				p83.c.audio:Play("special")
			end
		end
	else
		if p84.kind ~= "hit" or (not p84.special or (not p83.charge or p83.charge.fired ~= v85)) then
			return false
		end
		p83.stats.hits = (p83.stats.hits or 0) + 1
	end
	return true
end
function v_u_4.step(p87, p88, p89, p90, p91, p92) -- name: step
	-- upvalues: (copy) v_u_1, (copy) v_u_7, (copy) v_u_5
	if p89 and (p89.hp > 0 and not p88.done) then
		p87.speed = p91 or 1
		if not (p87.pinned and p87.sounds[3]) then
			p87:prepare()
		end
		local v93 = p88.bossNuke
		if v93 and (v93.id == p87.id and (not p87.charge and (v93.untilAt - 3.5 <= p90 and p90 < v93.untilAt))) then
			p87:begin(v93.untilAt - 3.5)
		end
		if p87.bar then
			local v94 = p87.bar
			local v95
			if v93 == nil or v93.id ~= p87.id then
				v95 = false
			else
				v95 = not p88.choice
			end
			v94.Visible = v95
			if p87.bar.Visible then
				local v96 = p87.title
				local v97 = v_u_1.Names[p87.row]
				local v98 = string.format
				local v99 = v93.untilAt - p90
				local v100 = math.max(0, v99) * 10 - 1e-6
				v96.Text = v97 .. " / " .. v98("%.1fs", math.ceil(v100) / 10)
				p87.fill.Size = v_u_7(v_u_5(v93.damage / v93.need, 0, 1) * 406, 4)
			end
		end
		local v101 = p87.charge
		if v101 then
			local v102 = v101.fired and 3.5 + p90 - v101.fired
			if not v102 then
				local v103 = p90 - v101.time
				v102 = math.min(3.499, v103)
			end
			if v102 >= 5.63 or not v101.fired and v101.due + 0.35 < p90 then
				p87:clear()
			else
				p87:sound(p90, p92)
				local v104 = p87.layers[1]
				while v101.i > 1 and v104[v101.i][10] > v102 + 0.0001 do
					v101.i = v101.i - 1
				end
				while v101.i < #v104 and v104[v101.i + 1][10] <= v102 + 0.0001 do
					v101.i = v101.i + 1
				end
				v101.t = v102
			end
		else
			return
		end
	else
		p87:clear()
		return
	end
end
function v_u_4.layout(p105, p106, p107, p108, p109) -- name: layout
	-- upvalues: (copy) v_u_5
	local v110 = p105.charge
	local v111 = v110.t
	local v112 = (p107 - p106) / 248
	local v113 = p105.trial and v_u_5(v112, 1.32, 1.9) or v_u_5(v112, 1.7, 2.33)
	local v114 = v_u_5(v111 / 0.52, 0, 1)
	local v115 = v114 * v114 * (3 - 2 * v114)
	local v116 = v_u_5((v111 - 4.14) / 0.67, 0, 1)
	local v117 = v115 * (1 - v116 * v116 * (3 - 2 * v116))
	v110.x = p106
	v110.sx = v112 + (v113 - v112) * v117
	v110.sy = p109 or v_u_5(v113, 1.75, 2.26)
	v110.y = p108 - 41 * v110.sy
	local v118 = p105.layers[1][v110.i]
	local v119 = p106 + v110.sx * (248 + v118[11])
	local v120 = p108 + v110.sy * v118[12]
	local v121 = v_u_5(v111 / 0.34, 0, 1)
	local v122 = v121 * v121 * (3 - 2 * v121)
	local v123 = v_u_5((4.81 - v111) / 0.61, 0, 1)
	local v124 = v123 * v123 * (3 - 2 * v123)
	return v118, v119, v120, math.min(v122, v124)
end
function v_u_4.pose(p125, p126, p127, p128, p129, p130, p131) -- name: pose
	-- upvalues: (copy) v_u_5
	local v132 = p126.c
	local v133 = (v132:Position({
		["side"] = 1,
		["slot"] = 4
	}) + v132:Position({
		["side"] = 1,
		["slot"] = 1
	})) * 0.5
	local v134, v135 = v132:Position(p128)
	local v136, v137, v138, v139 = p125:layout(v133, v134, v135)
	if p125.charge.fired and (p128.pose == "attack" or p128.pose == "special" and (p128.poseAt or 0) > p125.charge.fired) and (p128.poseAt or 0) >= p125.charge.fired then
		local v140 = v_u_5(((p128.poseAt or 0) + 0.34 - p126.clock) / 0.23, 0, 1)
		v139 = math.min(v139, v140)
	end
	if v139 <= 0 then
		return p129, p130, p131
	end
	p127.guardPhase = v136[13]
	p127.guardAngle = 0
	p127.guardGhost = false
	p127.riftScale = p125.scale * p125.charge.sy
	p127.riftBlend = v139
	return p129 + (v137 - p129) * v139, p130 + (v138 - p130) * v139, p131 + (v138 - p130) * v139
end
function v_u_4.trialPose(p141, p142, p143) -- name: trialPose
	-- upvalues: (copy) v_u_2, (copy) v_u_7, (copy) v_u_6
	local v144 = 1032
	local v145 = 0
	for _, v146 in pairs(p142.allies) do
		local v147 = v146.x + 52
		v144 = math.min(v144, v147)
		v145 = math.max(v145, v147)
	end
	local v148, v149, v150, v151 = p141:layout((v144 + v145) * 0.5, p143.x + p143.size * 0.5, 216, 1.33)
	if v151 > 0 then
		local v152 = v148[13] + 1
		local v153 = v_u_2.cells[p141.row == 33 and 33 or 22][v152]
		local v154 = (p141.row == 33 and p141.scale[v152] or p141.scale) * p141.charge.sy
		local v155 = v153[3] * v154
		local v156 = v153[4] * v154
		local v157 = p143.im
		if not p141.originalSize then
			p141.originalSize = v157.Size
		end
		v157.ImageRectOffset = Vector2.new(v153[1], v153[2])
		v157.ImageRectSize = Vector2.new(v153[3], v153[4])
		local v158 = p143.size + (v155 - p143.size) * v151
		local v159 = p143.size + (v156 - p143.size) * v151
		v157.Size = v_u_7(v_u_6(v158), (v_u_6(v159)))
		local v160 = v149 - v153[5] * v154
		local v161 = v150 - v153[6] * v154
		p143.px = v_u_6(p143.x + (v160 - p143.x) * v151)
		p143.py = v_u_6(p143.y + (v161 - p143.y) * v151)
		v157.Position = v_u_7(p143.px, p143.py)
		if p143.shadow then
			p143.shadow.Position = v_u_7(v_u_6(p143.px + 0.5 * v158), 217)
			p143.lastDX = nil
		end
		p143.frame = nil
		p143.pose = nil
	end
end
function v_u_4.restore(p162, p163) -- name: restore
	if p162.originalSize then
		p163.im.Size = p162.originalSize
		p162.originalSize = nil
		p163.px = nil
		p163.py = nil
		p163.frame = nil
		p163.pose = nil
	end
end
function v_u_4.paint(p164, p165) -- name: paint
	-- upvalues: (copy) v_u_2, (copy) v_u_7, (copy) v_u_6
	local v166 = p164.charge
	local v167 = p165 and (v166 and v166.x)
	if v167 then
		v167 = p164:loaded()
	end
	for v168, v169 in ipairs(p164.guildLayers) do
		local v170
		if v167 then
			v170 = p164.layers[v168][v166.i]
		else
			v170 = v167
		end
		if v170 and (v170[4] > 0 and v170[5] > 0) then
			local v171 = v_u_2.textures[v170[1]]
			if v169.Image ~= v171 then
				v169.Image = v171
			end
			v169.ImageRectOffset = Vector2.new(v170[2], v170[3])
			v169.ImageRectSize = Vector2.new(v170[4], v170[5])
			v169.Position = v_u_7(v_u_6(v166.x + v166.sx * v170[6]), (v_u_6(v166.y + v166.sy * v170[7])))
			v169.Size = v_u_7(v_u_6(v166.sx * v170[8]), (v_u_6(v166.sy * v170[9])))
			v169.Visible = true
		else
			v169.Visible = false
		end
	end
end
function v_u_4.trialStep(p172, p173, p174, p175) -- name: trialStep
	local v176 = p173.b
	for _, v177 in ipairs(p173.party.buffer) do
		p172:event(v177)
	end
	p172:step(v176, p173.modeUnit or v176.chief, p174, p175, v176.paused or v176.choice)
end
return v_u_4
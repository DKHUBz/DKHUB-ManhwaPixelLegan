-- Path : ReplicatedStorage.ManhwaPixel.RiftV02
local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = require(script.Parent.RiftV02Frames)
local v_u_3 = require(script.Parent.RiftV02Audio)
local v_u_4 = require(script.Parent.SkillSockets)
local v_u_5 = {
	"rbxassetid://117126782724343",
	"rbxassetid://103614952192403",
	"rbxassetid://111533734087017",
	"rbxassetid://77612188533428",
	"rbxassetid://136037573476488"
}
local v_u_6 = {
	["shadow"] = 9,
	["regressor"] = 10,
	["twin"] = 11
}
function v_u_1.new(p7, p8, p9, p10, p11) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v12 = v_u_1
	local v13 = setmetatable({
		["c"] = nil,
		["row"] = nil,
		["id"] = nil,
		["field"] = nil,
		["z"] = nil,
		["images"] = nil,
		["pool"] = nil,
		["actors"] = nil,
		["sounds"] = nil,
		["pins"] = nil,
		["count"] = 0,
		["speed"] = 1,
		["c"] = p7,
		["row"] = p9,
		["id"] = p11,
		["field"] = p8,
		["z"] = p10,
		["images"] = {},
		["pool"] = {},
		["actors"] = {},
		["sounds"] = {},
		["pins"] = {}
	}, v12)
	local v_u_14 = {}
	for v15 = 1, 5 do
		if v15 <= 2 ~= (p9 <= 8) then
			continue
		end
		local v16 = Instance.new("ImageLabel")
		v16.Name = "RiftV02"
		v16.BackgroundTransparency = 1
		v16.Visible = false
		v16.ZIndex = p10
		v16.ResampleMode = Enum.ResamplerMode.Pixelated
		v16.ScaleType = Enum.ScaleType.Stretch
		v16.Parent = p8
		v16.Image = v_u_5[v15]
		v16.Size = UDim2.fromOffset(3, 3)
		v16.Visible = true
		v16.ImageTransparency = 0.995
		v16.Name = "V02Pin"
		local v17 = v13.pins
		table.insert(v17, v16)
		table.insert(v_u_14, v16)
		local v18 = {
			["used"] = 0
		}
		v13.pool[v15] = v18
		if p9 < 9 or p9 > 11 then
			continue
		end
		for _ = 1, 3 do
			local v19 = Instance.new("ImageLabel")
			v19.Name = "RiftV02"
			v19.BackgroundTransparency = 1
			v19.Visible = false
			v19.ZIndex = p10
			v19.ResampleMode = Enum.ResamplerMode.Pixelated
			v19.ScaleType = Enum.ScaleType.Stretch
			v19.Parent = p8
			v19.Image = v_u_5[v15]
			v19.Size = UDim2.fromOffset(2, 2)
			v19.ImageTransparency = 0.995
			v19.Visible = true
			v19.Name = "V02Standby"
			table.insert(v18, v19)
			table.insert(v_u_14, v19)
		end
	end
	local v20 = p7.audio
	if v20 and v20.master then
		for v21, v22 in ipairs({ "RiftDrawV02", "RiftImpactV02", "RiftWarningV02" }) do
			local v23 = Instance.new("AudioPlayer")
			v23.Name = v22
			v23.Asset = "rbxassetid://85655835590863"
			v23.Volume = 0
			v23.Parent = v20.root
			local v24 = Instance.new("Wire")
			v24.SourceInstance = v23
			v24.TargetInstance = v20.master
			v24.Parent = v23
			v13.sounds[v21] = v23
			table.insert(v_u_14, v23)
		end
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_14
		local function v25()
			-- upvalues: (ref) v_u_14
			game:GetService("ContentProvider"):PreloadAsync(v_u_14)
		end
		pcall(v25)
	end)
	return v13
end
function v_u_1.raid(p26, p27, p28) -- name: raid
	-- upvalues: (copy) v_u_6, (copy) v_u_1
	if p28.mode == "raid" and not (p28.winter or p26.rift) then
		for _, v29 in ipairs(p28.units) do
			local v30 = v_u_6[v29.raidBoss]
			if not v30 then
				continue
			end
			return v_u_1.new(p26, p27, v30, 156, v29.id)
		end
	end
end
function v_u_1.ready(p31) -- name: ready
	local v32 = p31.sounds[1]
	if v32 then
		v32 = p31.sounds[1].IsReady
	end
	return v32
end
function v_u_1.stop(p33, p34) -- name: stop
	local v35 = p33.sounds[p34]
	if v35 then
		v35:Stop()
		v35:SetAttribute("Resume", nil)
	end
end
function v_u_1.close(p36) -- name: close
	for v37, v38 in ipairs(p36.sounds) do
		p36:stop(v37)
		v38:Destroy()
	end
	for _, v39 in pairs(p36.pool) do
		for _, v40 in ipairs(v39) do
			v40:Destroy()
		end
	end
	for _, v41 in ipairs(p36.pins) do
		v41:Destroy()
	end
	local v42 = p36.sounds
	table.clear(v42)
	local v43 = p36.actors
	table.clear(v43)
end
function v_u_1.loaded(p44) -- name: loaded
	for _, v45 in ipairs(p44.pins) do
		if v45.IsLoaded then
			continue
		end
		return false
	end
	return true
end
function v_u_1.volume(p46) -- name: volume
	local v47 = p46.c.audio
	local v48 = p46.c.p.settings
	if not v47 or (v47.muted or v48.sfx == false) then
		return 0
	end
	local v49 = (v48.sfxVolume or v47.volume or 8) * 0.1
	return math.clamp(v49, 0, 1)
end
function v_u_1.sound(p50, p51, p52, p53, p54) -- name: sound
	-- upvalues: (copy) v_u_3
	local v55 = p50.sounds[p51]
	local v56 = v_u_3[p50.row][p52]
	if not v55 or (not v55.IsReady or (not v56 or p50:volume() == 0)) then
		return
	end
	p50:stop(p51)
	local v57 = p54 and 0.105 or v56[2]
	local v58 = ({ 0.44, 0.64, 0.36 })[p51] * v56[3]
	v55.PlaybackRegion = NumberRange.new(v56[1], v56[1] + v57)
	local v59 = v56[1]
	local v60 = v57 - (p53 or v57)
	local v61 = v57 - 0.015
	v55.TimePosition = v59 + math.clamp(v60, 0, v61)
	local v62, v63
	if p51 == 2 then
		local v64 = p50.speed - 1
		v62 = math.min(2, v64) * 0.08 + 1
		if v62 then
			v55.PlaybackSpeed = v62
			v55:SetAttribute("Gain", v58)
			v55.Volume = p50:volume() * v58
			v55:Play()
		else
			v63 = p50.speed
			v62 = math.clamp(v63, 1, 3)
			v55.PlaybackSpeed = v62
			v55:SetAttribute("Gain", v58)
			v55.Volume = p50:volume() * v58
			v55:Play()
		end
	else
		v63 = p50.speed
		v62 = math.clamp(v63, 1, 3)
		v55.PlaybackSpeed = v62
		v55:SetAttribute("Gain", v58)
		v55.Volume = p50:volume() * v58
		v55:Play()
		return
	end
end
function v_u_1.sync(p65, p66, p67) -- name: sync
	p65.speed = math.max(1, p66 or 1)
	local v68 = p65:volume()
	for v69, v70 in ipairs(p65.sounds) do
		local v71 = v70:GetAttribute("Resume")
		if v68 <= 0 then
			if not (v70.IsPlaying or v71) then
				continue
			end
			p65:stop(v69)
		else
			if p67 or p65.c.audio.paused then
				if v70.IsPlaying then
					v70:SetAttribute("Resume", v70.TimePosition)
					v70:Stop()
				end
			elseif v71 then
				v70.TimePosition = v71
				v70:SetAttribute("Resume", nil)
				v70:Play()
			end
			if not v70.IsPlaying then
				continue
			end
			v70.Volume = v68 * (v70:GetAttribute("Gain") or 0)
			if v69 == 2 then
				continue
			end
			local v72 = p65.speed
			v70.PlaybackSpeed = math.min(v72, 3)
		end
	end
end
function v_u_1.draw(p73, p74, p75, p76, p77, p78, p79, p80) -- name: draw
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	local v81 = v_u_2[p73.row][p74]
	local v82 = v81[1]
	for _, v83 in ipairs(v81) do
		if p75 < v83[10] then
			break
		end
		v82 = v83
	end
	if v82 then
		p73.count = p73.count + 1
		local v84 = p73.count
		local v85 = p73.pool[v82[1]]
		v85.used = v85.used + 1
		local v86 = v85[v85.used]
		if not v86 then
			local v87 = p73.field
			local v88 = p73.z
			v86 = Instance.new("ImageLabel")
			v86.Name = "RiftV02"
			v86.BackgroundTransparency = 1
			v86.Visible = false
			v86.ZIndex = v88
			v86.ResampleMode = Enum.ResamplerMode.Pixelated
			v86.ScaleType = Enum.ScaleType.Stretch
			v86.Parent = v87
			v86.Image = v_u_5[v82[1]]
			v85[v85.used] = v86
		end
		if v86.Name == "V02Standby" then
			v86.Name = "RiftV02"
		end
		p73.images[v84] = v86
		v86.ZIndex = p73.z + (p74 == 5 and 0 or (p74 == 1 and 1 or 2))
		v86.ImageRectOffset = Vector2.new(v82[2], v82[3])
		v86.ImageRectSize = Vector2.new(v82[4], v82[5])
		local v89 = UDim2.fromOffset
		local v90 = p76 + p78 * v82[6]
		local v91 = math.round(v90)
		local v92 = p77 + p79 * v82[7]
		v86.Position = v89(v91, (math.round(v92)))
		local v93 = UDim2.fromOffset
		local v94 = v82[8] * p78
		local v95 = math.round(v94)
		local v96 = v82[9] * p79
		v86.Size = v93(v95, (math.round(v96)))
		v86.ImageTransparency = p80
		v86.Visible = true
	end
end
function v_u_1.charge(p97, p98, p99) -- name: charge
	if p98 then
		if p97.warning ~= p98 then
			p97.warning = p98
			p97:sound(3, "charge", p98 - p99)
		end
	else
		if p97.warning then
			p97:stop(3)
			p97.warning = nil
		end
		return
	end
end
function v_u_1.wind(p100, p101, p102, p103, p104) -- name: wind
	if p100.windAt ~= p101 or p103 ~= p100.big then
		p100.windAt = p101
		p100.delay = p102
		p100.big = p103
		local v105 = p101 - p104
		p100:sound(1, p103 and "pre" or "wind", (math.min(p102, v105)))
	end
end
function v_u_1.cancel(p106) -- name: cancel
	p106:charge(nil)
	p106:stop(1)
	p106.windAt = nil
	p106.triple = nil
end
function v_u_1.impact(p107, p108, p109, p110, p111, p112) -- name: impact
	local v113 = p107.row
	local v114
	if p108 > 2 then
		v114 = true
	elseif v113 == 11 then
		v114 = p108 == 2
	else
		v114 = false
	end
	if p108 == 4 or v114 and v113 <= 8 then
		p107:charge(nil)
	end
	if v114 then
		for _, v115 in ipairs(p107.actors) do
			if v115.k ~= p108 or v115.at ~= p111 then
				continue
			end
			local v116 = v115.lo
			v115.lo = math.min(v116, p109)
			local v117 = v115.hi
			v115.hi = math.max(v117, p109)
			local v118 = v115.top
			v115.top = math.min(v118, p110)
			local v119 = v115.bottom
			v115.bottom = math.max(v119, p110)
			return
		end
	end
	if p107.lastHit ~= p111 or p107.lastKind ~= p108 then
		p107.lastHit = p111
		p107.lastKind = p108
		if p108 ~= 4 then
			p107:stop(1)
			p107.windAt = nil
		end
		local v120
		if p108 == 2 and (v113 == 12 or v113 == 9) then
			v120 = p111 - (p107.first or -1) < 0.31
		else
			v120 = false
		end
		if not v120 then
			if p108 == 2 then
				p107.first = p111
			end
			local v121 = 2
			local v122 = p108 == 2 and "hit" or ((v113 <= 8 or p108 == 4) and "ult" or "special")
			local v123 = nil
			local v124 = v113 == 9 and not v114
			if v124 then
				v124 = not p107.triple
			end
			p107:sound(v121, v122, v123, v124)
		end
	end
	if #p107.actors >= 9 then
		table.remove(p107.actors, 1)
	end
	local v125 = p107.actors
	local v126 = {
		["k"] = p108,
		["lo"] = p109,
		["hi"] = p109,
		["top"] = p110,
		["bottom"] = p110,
		["at"] = p111,
		["start"] = p112,
		["ox"] = p107.ox
	}
	table.insert(v125, v126)
end
function v_u_1.paint(p127, p128, p129, p130) -- name: paint
	-- upvalues: (copy) v_u_2
	p127.count = 0
	for _, v131 in pairs(p127.pool) do
		v131.used = 0
	end
	local v132 = p127.row
	local v133
	if v132 >= 9 then
		v133 = v132 <= 11
	else
		v133 = false
	end
	local v134 = (v132 - 1) % 4 + 1
	local v135 = v133 and 2.2 or 1.69
	if p130 and p127.ox then
		if p127.warning and p128 < p127.warning then
			local v136 = v132 > 8 and true or v134 == 2
			local v137 = (p127.warning - p128) * 0.31
			local v138 = math.clamp(v137, 0, 1)
			local v139 = p128 * 13
			p127:draw(5, math.floor(v139) % 6, v136 and p127.cx or p127.ox, v136 and p127.cy or p127.oy, v135, v135, v138 * 0.25 + 0.08)
		end
		if p127.windAt then
			local v140 = (p127.windAt - p128) / p127.delay
			if v140 > 0 and v140 <= 1 then
				local v141 = v140 * 11
				p127:draw(1, -math.ceil(v141), p127.ox, p127.oy, v135, v135, 0.04)
			end
		end
	end
	for v142 = #p127.actors, 1, -1 do
		local v143 = p127.actors[v142]
		local v144 = v143.k
		local v145 = v_u_2[v132][v144]
		local v146 = v145[#v145][10]
		local v147 = (p129 - v143.start) * 29
		local v148 = math.max(0, v147)
		if v146 + 1 < v148 then
			table.remove(p127.actors, v142)
		else
			if not p130 then
				continue
			end
			local v149 = (v143.lo + v143.hi) * 0.5
			local v150 = (v143.top + v143.bottom) * 0.5
			local v151, v152
			if v132 <= 8 then
				if v134 == 4 then
					local v153 = ((v143.ox or (p127.ox or 776)) - v149) / 215
					v151 = math.clamp(v153, 1.1, 3.7)
					v152 = v135
				elseif v134 == 3 and v144 == 3 then
					if v143.hi == v143.lo then
						v151 = 1.12
					else
						local v154 = (v143.hi - v143.lo + 93) / 112
						v151 = math.clamp(v154, 1.6, 3)
					end
					v152 = v135
				elseif v134 == 2 and v144 == 3 then
					v151 = 1.53
					v152 = 1.43
				else
					v152 = v135
					v151 = 1.98
				end
			elseif v132 == 11 and v144 < 4 then
				local v155 = ((v143.ox or (p127.ox or 960)) - v149) / 152
				v151 = math.clamp(v155, 1.3, 4.6)
				v152 = v135
			elseif v144 > 2 then
				local v156 = (v143.hi - v143.lo + 134) / 210
				v151 = math.clamp(v156, v133 and 2.35 or 1.68, 3.8)
				if v132 == 12 and v144 == 4 then
					v152 = 1.4
				else
					v152 = v135
				end
			else
				v152 = v135
				v151 = v152
				local v157 = v152
				v152 = v151
				v157 = v151
			end
			local v158 = (v148 - v146 + 2) / 3
			p127:draw(v144, v148, v149, v150, v151, v152, (math.clamp(v158, 0, 1)))
		end
	end
	for _, v159 in pairs(p127.pool) do
		for v160 = v159.used + 1, #v159 do
			v159[v160].Visible = false
		end
	end
end
function v_u_1.dungeon(p161, p162, p163, p164, p165, p166, p167, p168, p169) -- name: dungeon
	p161.ox = p165
	p161.oy = p166
	local v170 = p164.x + p164.size * 0.5
	local v171 = p164.y + p164.size * 0.55
	p161.cx = v170
	p161.cy = v171
	if p169 or (p163.hp <= 0 or p162.done) then
		p161:cancel()
		return
	end
	local v172 = p162.far
	if v172 then
		v172 = p162.far.at
	end
	p161:charge(v172, p168)
	if p167 > 0 and p167 <= 0.41 then
		if p161.windAt then
			local v173 = p161.windAt - p168 - p167
			if math.abs(v173) <= 0.03 then
				return
			end
			p161:wind(p168 + p167, 0.41, false, p168)
		else
			p161:wind(p168 + p167, 0.41, false, p168)
		end
	end
end
function v_u_1.winter(p174, p175, p176, p177, p178, p179) -- name: winter
	local v180 = p175.b
	local v181 = (p177.px or p177.x) + 109
	local v182 = (p177.py or p177.y) + 110
	p174.cx = v181
	p174.cy = v182
	local v183 = p174.cx - 54
	local v184 = p174.cy - 24
	p174.ox = v183
	p174.oy = v184
	if p175.party then
		for _, v185 in ipairs(p175.party.buffer) do
			if v185.a ~= p176.id then
				continue
			end
			if v185.kind == "attack" or v185.kind == "special" then
				local v186 = v185.kind == "special"
				local v187 = v186 and 0.87 or 0.34
				p174:wind(v185.time + v187, v187, v186, v185.time)
			else
				if v185.kind ~= "hit" or (v185.n or 0) + (v185.absorbed or 0) <= 0 then
					continue
				end
				local v188 = p175.modeFX
				if v188 then
					if p175.modeFX.id == p176.id then
						v188 = p175.modeFX.charge
					else
						v188 = false
					end
				end
				if v185.special and (v188 and (v188.fired == v185.time and (v185.sourceKind ~= "bell" and v185.sourceKind ~= "crossing"))) then
					continue
				end
				local v189 = v185.sourceKind == "bell" and 4 or ((v185.sourceKind == "crossing" or v185.special) and 3 or 2)
				if not v189 then
					continue
				end
				for _, v190 in pairs(p175.allies) do
					if v190.u.id ~= v185.t then
						continue
					end
					local v191, v192 = p179(p175, v190.u)
					p174:impact(v189, v191, v192, v185.time, p175.time)
				end
			end
		end
	end
	if p176.hp <= 0 or v180.done then
		p174:cancel()
	else
		local v193 = v180.bellUntil
		if not v193 or (v193 - p178 > 1.8 or not v193) then
			v193 = nil
		end
		p174:charge(v193, p178)
	end
end
function v_u_1.event(p194, p195, p196, p197, p198, p199, p200) -- name: event
	if p196.kind == "nuke_break" and (not p197 or p197.id == p194.id) then
		p194:cancel()
		return
	elseif p197 and p197.id == p194.id then
		local v201 = p196.time
		if p196.kind == "attack" or p196.kind == "special" then
			local v202
			if p194.row == 9 then
				v202 = p200 < 0.4
			else
				v202 = false
			end
			p194.triple = v202
			p194.due = v201 + p200
			p194.directSpecial = p196.kind == "special"
			p194:wind(v201 + p200, p200, p196.kind == "special", v201)
			return
		elseif p196.kind == "nuke_charge" then
			p194:charge(v201 + 3.5, v201)
			return
		elseif p196.kind == "nuke" then
			p194:charge(nil)
			p194.nukeAt = v201
		elseif p196.kind == "hit" and ((p196.n or 0) + (p196.absorbed or 0) > 0 and (p196.sourceKind ~= "gear" and (p196.sourceKind ~= "decay" and p196.sourceKind ~= "status"))) then
			local v203 = v201 == p194.nukeAt and 4 or (p196.special and 3 or 2)
			if v203 ~= 4 then
				local v204 = v201 - (p194.due or -10)
				if v203 == 3 ~= p194.directSpecial or v204 < -0.04 or (p194.triple and 0.32 or 0.095) < v204 then
					return
				end
			end
			p194:impact(v203, p198, p199, v201, p195.clock)
		end
	else
		return
	end
end
function v_u_1.update(p205, p206, p207, p208) -- name: update
	-- upvalues: (copy) v_u_4
	local v209 = p206.unitMap[p205.id]
	local v210 = p206.views[p205.id]
	p205:sync(p207.speed, p207.paused)
	if v209 and (v209.hp > 0 and not p207.done) then
		if v210 and v210.x then
			local v211 = v210.x
			local v212 = v210.y - 110
			p205.cx = v211
			p205.cy = v212
			local v213, v214 = v_u_4.Point(v210, p205.row == 11 and p205.big and "mouth" or "weapon")
			p205.ox = v213
			p205.oy = v214
		end
	else
		p205:cancel()
	end
	p205:paint(p206.clock, p206.clock, p208)
end
return v_u_1
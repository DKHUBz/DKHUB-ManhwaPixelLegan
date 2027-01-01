-- Path : ReplicatedStorage.ManhwaPixel.ComboV02
local v_u_1 = require(script.Parent.SeraDuets)
local v_u_2 = table.clone(require(script.Parent.ComboAtlas))
local v_u_3 = require(script.Parent.ComboMedia)
local v_u_4 = table.clone(v_u_3.images)
local v5 = #v_u_4
local v_u_6 = {}
for v7, v8 in ipairs(v_u_1.images) do
	v_u_4[v5 + v7] = v8
end
for v9, v10 in pairs(v_u_1.atlas) do
	local v11 = #v10.frames
	local v12 = table.create(v11)
	for v13, v14 in ipairs(v10.frames) do
		local v15 = table.clone(v14)
		if v15[1] > 0 then
			v15[1] = v15[1] + v5
		end
		v12[v13] = v15
	end
	v_u_2[v9] = {
		["start"] = v10.start,
		["fps"] = v10.fps,
		["frames"] = v12
	}
end
local v_u_16 = require(script.Parent.ComboCast)
local v_u_17 = game:GetService("ContentProvider")
local v_u_18 = {
	["galebreaker"] = { "WH", "sera", "hanislat" },
	["arcane_downpour"] = { "FW", "frey", "sera" },
	["abyssal_snare"] = { "TO", "ud1_tide", "kangwoo" },
	["arcane_breach"] = { "GF", "ud1_greed", "frey" },
	["niflheim"] = { "HY", "yurnet", "hanislat" },
	["arcane_edge"] = { "JF", "frey", "jinhyeok" },
	["hungry_fang"] = { "JO", "kangwoo", "jinhyeok" },
	["split_eclipse"] = { "FO", "frey", "kangwoo" },
	["twin_daggers"] = { "JS", "jinhyeok", "shadow" },
	["guarded_edge"] = { "YR", "yurnet", "regressor" }
}
local v_u_19 = math.round
local v_u_20 = math.abs
local v_u_21 = math.clamp
local function v_u_32(_, p22, p23, p24) -- name: actors
	-- upvalues: (copy) v_u_18
	local v25 = v_u_18[p22]
	if v25 and (p23 and p24) then
		if p23.key == v25[2] then
			local v26 = p23
			p23 = p24
			p24 = v26
		end
		if p24.key == v25[2] and (p23.key == v25[3] and p24.side == p23.side) then
			local v27 = v25[1]
			local v28
			if p24.key == "kangwoo" then
				v28 = false
			else
				v28 = p24.awake == true
			end
			local v29
			if p23.key == "kangwoo" then
				v29 = false
			else
				v29 = p23.awake == true
			end
			local v30
			if v28 then
				v30 = v29 and "A" or "Y"
			else
				v30 = v29 and "H" or "N"
			end
			local v31 = (v27 == "FO" or (v27 == "JO" or v27 == "TO")) and ((v28 or v29) and "A" or "N") or v30
			return v27, p24, p23, v27 .. "1" .. (v28 and "A" or "N"), v27 .. "2" .. (v29 and "A" or "N"), v27 .. v31
		end
	end
end
local function v_u_35(p33) -- name: bank
	if p33.duetV02 then
		return p33.duetV02
	end
	local v34 = {
		["active"] = nil,
		["pins"] = nil,
		["requested"] = nil,
		["pool"] = nil,
		["hidden"] = nil,
		["lifted"] = nil,
		["levels"] = nil,
		["oldPos"] = nil,
		["oldZ"] = nil,
		["lookPos"] = nil,
		["skip"] = nil,
		["consumed"] = nil,
		["plays"] = 0,
		["starts"] = 0,
		["beats"] = 0,
		["fallback"] = 0,
		["active"] = {},
		["pins"] = {},
		["requested"] = {},
		["pool"] = {},
		["hidden"] = {},
		["lifted"] = {},
		["levels"] = {},
		["oldPos"] = {},
		["oldZ"] = {},
		["lookPos"] = {},
		["skip"] = {},
		["consumed"] = {}
	}
	p33.duetV02 = v34
	return v34
end
local function v_u_61(p36, p37, p38) -- name: slot
	if p36.pool[p38] then
		return p36.pool[p38]
	end
	local v39 = {
		["nodes"] = {}
	}
	local v40 = p37.ground
	local v41 = "DuetV02_" .. "Jaw" .. p38
	local v42 = Instance.new("ImageLabel")
	v42.Name = v41
	v42.Visible = false
	v42.BackgroundTransparency = 1
	v42.ResampleMode = Enum.ResamplerMode.Pixelated
	v42.ZIndex = 49
	v42.Parent = v40
	local v43 = v39.nodes
	table.insert(v43, v42)
	v39.rear = v42
	local v44 = p37.effects
	local v45 = "DuetV02_" .. "FollowAura" .. p38
	local v46 = Instance.new("ImageLabel")
	v46.Name = v45
	v46.Visible = false
	v46.BackgroundTransparency = 1
	v46.ResampleMode = Enum.ResamplerMode.Pixelated
	v46.ZIndex = 98
	v46.Parent = v44
	local v47 = v39.nodes
	table.insert(v47, v46)
	v39.follow = v46
	v39.follow.AnchorPoint = Vector2.new(0.5, 0.5)
	local v48 = p37.effects
	local v49 = "DuetV02_" .. "Shield" .. p38
	local v50 = Instance.new("ImageLabel")
	v50.Name = v49
	v50.Visible = false
	v50.BackgroundTransparency = 1
	v50.ResampleMode = Enum.ResamplerMode.Pixelated
	v50.ZIndex = 109
	v50.Parent = v48
	local v51 = v39.nodes
	table.insert(v51, v50)
	v39.shield = v50
	v39.layers = {}
	for v52 = 1, 2 do
		local v53 = v39.layers
		local v54 = {
			["name"] = "DuetV02_Hero" .. v52 .. p38
		}
		local v55 = p37.effects
		local v56 = "Fx" .. v52
		local v57 = v52 + 110
		local v58 = "DuetV02_" .. v56 .. p38
		local v59 = Instance.new("ImageLabel")
		v59.Name = v58
		v59.Visible = false
		v59.BackgroundTransparency = 1
		v59.ResampleMode = Enum.ResamplerMode.Pixelated
		v59.ZIndex = v57
		v59.Parent = v55
		local v60 = v39.nodes
		table.insert(v60, v59)
		v54.strike = v59
		v53[v52] = v54
	end
	v39.voices = {}
	p36.pool[p38] = v39
	return v39
end
local function v_u_69(p62, p63, p64, p65) -- name: voiceFor
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	local v66 = (p64 == "WH" and true or p64 == "FW") and v_u_1.sound or v_u_3.sound
	if p62.voices[v66] then
		return p62.voices[v66]
	end
	local v67 = Instance.new("AudioPlayer")
	v67.Name = ((p64 == "WH" and true or p64 == "FW") and "SeraLink_" or "DuetV02_") .. p65
	v67.Asset = v66
	v67.Volume = 0
	v67.Parent = p63.c.audio.root
	local v68 = Instance.new("Wire")
	v68.SourceInstance = v67
	v68.TargetInstance = p63.c.audio.master
	v68.Parent = v67
	p62.voices[v66] = v67
	return v67
end
local function v_u_83(p70, p71, p72, p73) -- name: need
	-- upvalues: (copy) v_u_16, (copy) v_u_2, (copy) v_u_4
	if p71 then
		local v74 = p70.requested[p73] or {}
		p70.requested[p73] = v74
		for _, v75 in v_u_16.images(p71) do
			if v74[v75] then
				continue
			end
			local v76 = p70.stage
			local v77 = Instance.new("ImageLabel")
			v77.Name = "LinkWarm"
			v77.Visible = false
			v77.BackgroundTransparency = 1
			v77.ResampleMode = Enum.ResamplerMode.Pixelated
			v77.ZIndex = 105
			v77.Parent = v76
			v77.Size = UDim2.fromOffset(1, 1)
			v77.Position = UDim2.fromOffset(3, 3)
			v77.ImageTransparency = 0.99
			v77.Image = v75
			v77.Visible = true
			v74[v75] = v77
			table.insert(p72, v77)
		end
		for _, v78 in v_u_2[p71].frames do
			local v79 = v78[1]
			if v79 <= 0 or p70.pins[v79] then
				continue
			end
			local v80 = p70.parent
			local v81 = "DuetPage" .. v79
			local v82 = Instance.new("ImageLabel")
			v82.Name = v81
			v82.Visible = false
			v82.BackgroundTransparency = 1
			v82.ResampleMode = Enum.ResamplerMode.Pixelated
			v82.ZIndex = 1
			v82.Parent = v80
			v82.Size = UDim2.fromOffset(1, 1)
			v82.Position = UDim2.fromOffset(3, 3)
			v82.ImageTransparency = 0.99
			v82.Image = v_u_4[v79]
			v82.Visible = true
			p70.pins[v79] = v82
			table.insert(p72, v82)
		end
	end
end
local function v_u_85(p84) -- name: rear
	if p84 == "TO" then
		return "TO2B"
	end
	if p84 == "JO" then
		return "JO1B"
	end
	if p84 == "FO" then
		return "FO2B"
	end
end
function v_u_6.Prime(p86, p87) -- name: Prime
	-- upvalues: (copy) v_u_18, (copy) v_u_32, (copy) v_u_35, (copy) v_u_83, (copy) v_u_69, (copy) v_u_61, (copy) v_u_17
	if p86.c.p.settings.fx then
		local v88 = {}
		local v_u_89 = {}
		for _, v90 in ipairs(p87) do
			local v91 = v90.teamUp
			if not (v91 and v_u_18[v91]) then
				continue
			end
			local v92 = v90.side .. "/" .. v91
			local v93, _, _, v94, v95 = v_u_32(p86, v91, v88[v92], v90)
			if v93 then
				local v96 = v_u_35(p86)
				v96.parent = p86.ground
				v96.stage = p86.effects
				v_u_83(v96, v94, v_u_89, v90.side)
				v_u_83(v96, v95, v_u_89, v90.side)
				v_u_83(v96, v93 == "TO" and "TO2B" or (v93 == "JO" and "JO1B" or (v93 == "FO" and "FO2B" or nil)), v_u_89, v90.side)
				if v93 == "GF" then
					v_u_83(v96, "GF1C", v_u_89, v90.side)
				end
				v_u_69(v_u_61(v96, p86, 1), p86, v93, 1)
			else
				v88[v92] = v90
			end
		end
		if #v_u_89 > 0 then
			task.spawn(function()
				-- upvalues: (ref) v_u_17, (copy) v_u_89
				local v97 = v_u_17.PreloadAsync
				local v98 = v_u_17
				local v99 = v_u_89
				pcall(v97, v98, v99)
			end)
		end
	end
end
function v_u_6.Reset(p100) -- name: Reset
	local v101 = p100.duetV02
	if v101 then
		for v102 in pairs(v101.lifted) do
			if not v102.Parent then
				continue
			end
			v102.Visible = false
		end
		local v103 = v101.lifted
		table.clear(v103)
		for v104 in pairs(v101.hidden) do
			if not v104.Parent then
				continue
			end
			v104.Visible = true
		end
		for v105, v106 in pairs(v101.levels) do
			if not v105.Parent then
				continue
			end
			v105.Volume = v106
		end
		for v107, v108 in pairs(v101.oldPos) do
			if not v107.Parent then
				continue
			end
			v107.Position = v108
		end
		for v109, v110 in pairs(v101.oldZ) do
			if not v109.Parent then
				continue
			end
			v109.ZIndex = v110
		end
		local v111 = v101.oldZ
		table.clear(v111)
		local v112 = v101.lookPos
		table.clear(v112)
		local v113 = v101.skip
		table.clear(v113)
		local v114 = v101.hidden
		table.clear(v114)
		local v115 = v101.levels
		table.clear(v115)
		local v116 = v101.oldPos
		table.clear(v116)
	end
end
local function v_u_120(p117) -- name: finish
	-- upvalues: (copy) v_u_16
	for _, v118 in ipairs(p117.nodes) do
		v118.Visible = false
	end
	for _, v119 in ipairs(p117.layers) do
		v_u_16.release(v119)
	end
	p117.voice:Stop()
	p117.taken = nil
end
function v_u_6.Clear(p121) -- name: Clear
	-- upvalues: (copy) v_u_6
	local v122 = p121.duetV02
	if v122 then
		v_u_6.Reset(p121)
		for _, v123 in ipairs(v122.pool) do
			for _, v124 in pairs(v123.voices) do
				v124:Destroy()
			end
			for _, v125 in ipairs(v123.nodes) do
				v125:Destroy()
			end
		end
		for _, v126 in pairs(v122.requested) do
			for _, v127 in pairs(v126) do
				v127:Destroy()
			end
		end
		for _, v128 in pairs(v122.pins) do
			v128:Destroy()
		end
		p121.duetV02 = nil
	end
end
local function v_u_136(p129, p130, p131) -- name: loaded
	-- upvalues: (copy) v_u_16, (copy) v_u_2
	if not p130 then
		return true
	end
	for _, v132 in v_u_16.images(p130) do
		local v133 = p129.requested[p131]
		if v133 then
			v133 = p129.requested[p131][v132]
		end
		if v133 and v133.IsLoaded then
			continue
		end
		return false
	end
	for _, v134 in v_u_2[p130].frames do
		local v135 = v134[1]
		if v135 <= 0 or p129.pins[v135] and p129.pins[v135].IsLoaded then
			continue
		end
		return false
	end
	return true
end
local v_u_137 = {
	["hanislat"] = "hanislat",
	["jinhyeok"] = "jinhyeok",
	["yurnet"] = "yurnet",
	["frey"] = "frey",
	["kangwoo"] = "kangwoo"
}
local function v_u_144(p138, p139) -- name: takeOver
	-- upvalues: (copy) v_u_137
	local v140 = p139.key == "sera" and p138.views[p139.id]
	if v140 then
		v140.gale = nil
		if v140.galeFX then
			v140.galeFX.finish()
		end
		if v140.encore then
			require(script.Parent.EncoreStage).stop(v140.encore)
		end
	end
	local v141 = p139.key == "ud1_tide" and p138.tideV05
	if not v141 then
		if p139.key == "ud1_greed" then
			v141 = p138.greedA
		else
			v141 = false
		end
	end
	if v141 then
		v141.casts[p139.id] = nil
		v141.tracks[p139.id] = nil
		if v141.basic then
			v141.basic[p139.id] = nil
		end
		if v141.voices[p139.id] then
			v141.voices[p139.id]:Stop()
		end
	end
	local v142 = p138[v_u_137[p139.key]]
	if v142 then
		v142 = v142[p139.id]
	end
	if v142 then
		v142.cast = nil
		if p139.key == "frey" then
			if v142.voice then
				v142.voice:Stop()
			end
			if v142.ultVoice then
				v142.ultVoice:Stop()
			end
			if v142.basic then
				v142.basic = nil
				for _, v143 in ipairs(v142.basicLayers or {}) do
					v143.Visible = false
				end
			end
		end
	end
end
function v_u_6.Event(p145, p146) -- name: Event
	-- upvalues: (copy) v_u_18, (copy) v_u_6, (copy) v_u_32, (copy) v_u_136, (copy) v_u_85, (copy) v_u_120, (copy) v_u_61, (copy) v_u_1, (copy) v_u_3, (copy) v_u_69, (copy) v_u_144
	if not v_u_18[p146.link] then
		return false
	end
	if not p145.duetV02 and (p146.kind == "team_start" and p145.c.b) then
		v_u_6.Prime(p145, p145.c.b.units)
	end
	local v147 = p145.duetV02
	local v148 = p145.unitMap[p146.a]
	if v148 then
		local v149 = v148.side
		v148 = tostring(v149) .. "/" .. p146.link
	end
	if not (v147 and v148) then
		return false
	end
	if p146.kind ~= "team_start" then
		local v150 = v147.active[v148]
		if not v150 then
			return false
		end
		if p146.kind == "team_contact" then
			v147.beats = v147.beats + 1
			local v151 = p146.a == v150.ids[1] and 1 or 2
			if v150.k == "GF" and v151 == 1 then
				local v152 = v150.shield and p145.unitMap[p146.t]
				if v152 then
					v152 = (p145.unitMap[p146.t].shield or 0) <= 0
				end
				v150.broken = v152
			end
			local v153 = {
				["j"] = v151,
				["at"] = p146.time,
				["guard"] = p146.op == "ward",
				["finish"] = p146.finish == true,
				["target"] = p146.t
			}
			local v154 = v150.contacts
			table.insert(v154, v153)
			if not v153.guard and (p145.c.p.settings.shake and p145.c.p.settings.fx) then
				p145.shakeAt = p145.clock
				p145.shakePower = v153.finish and 6.4 or 3.6
			end
		end
		local v155 = p145.unitMap[p146.t]
		if v155 and v155.side ~= v150.side then
			local v156 = p146.a == v150.ids[1] and 1 or 2
			v150.targets[v156] = p146.t
			if v150.k ~= "FO" then
				v150.targets[1] = p146.t
				v150.targets[2] = p146.t
			end
			v147.lastTarget = p146.t
		end
		if p146.finish then
			v150.hit = true
		end
		return true
	end
	if not p145.c.p.settings.fx then
		return false
	end
	local v157, v158, v159, v160, v161, v162 = v_u_32(p145, p146.link, p145.unitMap[p146.a], p145.unitMap[p146.partner])
	if not (v157 and (v_u_136(v147, v160, v158.side) and (v_u_136(v147, v161, v158.side) and v_u_136(v147, v_u_85(v157))))) then
		v147.fallback = v147.fallback + 1
		return false
	end
	local v163
	if v147.active[v148] then
		v_u_120(v147.active[v148].slot)
		v163 = 1
	else
		v163 = 1
	end
	while v147.pool[v163] and v147.pool[v163].taken do
		v163 = v163 + 1
	end
	local v164 = v_u_61(v147, p145, v163)
	v164.taken = true
	local v165 = v157 == "WH" and true or v157 == "FW"
	local v166 = v165 and 0.65 or 1
	local v167 = v165 and v_u_1.starts[v162] + v166 or v_u_3.starts[v162]
	local v168 = v_u_69(v164, p145, v157, v163)
	v164.voice = v168
	v168:Stop()
	local v169 = NumberRange.new
	local v170 = v167 - 0.55
	v168.PlaybackRegion = v169(math.max(0, v170), v167 + (v165 and 4.25 or 2.9))
	v168.TimePosition = v167
	local v171 = {
		["slot"] = v164,
		["tag"] = v162,
		["k"] = v157,
		["side"] = v158.side,
		["ids"] = { v158.id, v159.id },
		["keys"] = { v160, v161 },
		["offset"] = v167,
		["at"] = p146.time,
		["wave"] = p145.c.b.wave,
		["targets"] = { p146.t, p146.t },
		["land"] = {},
		["home"] = { p145:Point(p146.t, true) },
		["back"] = v157 == "TO" and "TO2B" or (v157 == "JO" and "JO1B" or (v157 == "FO" and "FO2B" or nil)),
		["origin"] = v166,
		["limit"] = v165 and 4.81 or 3.53,
		["stop"] = v165 and 4.2 or (v157 == "JF" and 3.16 or 3.01)
	}
	for v172 = 1, 2 do
		local v173 = v164.layers[v172]
		v173.strike.ZIndex = (v165 and 101 or 110) + v172
		v173.warm = v147.requested[v158.side]
		local v174 = p145.views[v171.ids[v172]]
		local v175
		if v174 then
			v175 = v174.x
		else
			v175 = v174
		end
		v173.startX = v175
		if v174 then
			v174 = v174.y
		end
		v173.startY = v174
		v173.px = nil
		v173.py = nil
	end
	v171.contacts = {}
	if v157 == "GF" then
		local v176
		if p145.unitMap[p146.t] and (p145.unitMap[p146.t].shield or 0) > 0 then
			v176 = v_u_136(v147, "GF1C") or false
		else
			v176 = false
		end
		v171.shield = v176
	end
	if v157 == "FO" then
		for _, v177 in ipairs(p145.c.b.units) do
			if v177.side == v158.side or (v177.hp <= 0 or v177.id == p146.t) then
				continue
			end
			v171.targets[2] = v177.id
		end
	end
	v147.consumed[p146.a] = {
		["at"] = p146.time,
		["untilAt"] = p146.time + 4.5
	}
	v_u_144(p145, v158)
	v_u_144(p145, v159)
	p145:FocusStage(p146.time, v171.stop - v166 - 0.25)
	v147.active[v148] = v171
	v147.starts = v147.starts + 1
	v147.tag = v162
	v147.lastTarget = p146.t
	return true
end
function v_u_6.Pose(p178, p179) -- name: Pose
	-- upvalues: (copy) v_u_20
	local v180 = p178.duetV02
	local v181
	if v180 then
		v181 = v180.consumed[p179.id]
	else
		v181 = v180
	end
	if not v181 then
		return p179
	end
	if p178.clock >= v181.untilAt or (p179.poseAt or 0) > v181.at + 0.01 then
		v180.consumed[p179.id] = nil
		return p179
	end
	if p179.pose ~= "special" or v_u_20((p179.poseAt or 0) - v181.at) >= 0.01 then
		return p179
	end
	if v181.last ~= p179 then
		v181.last = p179
		v181.idle = table.clone(p179)
		v181.idle.pose = "idle"
	end
	return v181.idle
end
function v_u_6.Prepare(p182, p183) -- name: Prepare
	-- upvalues: (copy) v_u_18, (copy) v_u_6
	local v184 = p182.duetV02
	if v184 then
		for _, v185 in ipairs(p183) do
			if v185.kind ~= "team_start" or not (v_u_18[v185.link] and v_u_6.Event(p182, v185)) then
				continue
			end
			v184.skip[v185] = true
			for _, v186 in ipairs(p183) do
				if v186.kind ~= "special" or v186.a ~= v185.a then
					continue
				end
				local v187 = v186.time - v185.time
				if math.abs(v187) >= 0.001 then
					continue
				end
				v184.skip[v186] = true
			end
		end
	end
end
local function v_u_201(p188, p189, p190, p191) -- name: suppress
	-- upvalues: (copy) v_u_137
	local v192 = p189[v_u_137[p189.unitMap[p190].key]]
	if v192 then
		v192 = v192[p190]
	end
	if v192 then
		local v193 = v192.image
		if v193 and v193.Visible then
			p188.hidden[v193] = true
			v193.Visible = false
		end
		local v194 = v192.hand
		if v194 and v194.Visible then
			p188.hidden[v194] = true
			v194.Visible = false
		end
		local v195 = v192.line
		if v195 and v195.Visible then
			p188.hidden[v195] = true
			v195.Visible = false
		end
		for _, v196 in { "fx", "ulayers", "basicLayers" } do
			if not v192[v196] then
				continue
			end
			for _, v197 in pairs(v192[v196]) do
				if not (v197 and v197.Visible) then
					continue
				end
				p188.hidden[v197] = true
				v197.Visible = false
			end
		end
		if p191 then
			local v198 = v192.voice
			if v198 and v198.Volume > 0 then
				p188.levels[v198] = v198.Volume
				v198.Volume = 0
			end
			local v199 = v192.ultVoice
			if v199 and v199.Volume > 0 then
				p188.levels[v199] = v199.Volume
				v199.Volume = 0
			end
			if v192.voices then
				for _, v200 in pairs(v192.voices) do
					if not v200 or v200.Volume <= 0 then
						continue
					end
					p188.levels[v200] = v200.Volume
					v200.Volume = 0
				end
			end
		end
	end
end
local function v_u_218(p202, p203, p204, p205, p206, p207, _) -- name: carry
	-- upvalues: (copy) v_u_137, (copy) v_u_19
	local v208 = p203[v_u_137[p203.unitMap[p205].key]]
	if v208 then
		v208 = v208[p205]
	end
	if v208 then
		local v209 = v208.back
		if v209 and v209.Visible then
			local v210 = v209.Position.X.Offset + p206 - p204.x
			local v211 = v209.Position.Y.Offset + p207 - p204.y
			if v209 then
				p202.oldPos[v209] = p202.oldPos[v209] or v209.Position
				v209.Position = UDim2.fromOffset(v_u_19(v210), (v_u_19(v211)))
			end
		end
		local v212 = v208.halo
		if v212 and v212.Visible then
			local v213 = v212.Position.X.Offset + p206 - p204.x
			local v214 = v212.Position.Y.Offset + p207 - p204.y
			if v212 then
				p202.oldPos[v212] = p202.oldPos[v212] or v212.Position
				v212.Position = UDim2.fromOffset(v_u_19(v213), (v_u_19(v214)))
			end
		end
		local v215 = v208.front
		if v215 and v215.Visible then
			local v216 = v215.Position.X.Offset + p206 - p204.x
			local v217 = v215.Position.Y.Offset + p207 - p204.y
			if v215 then
				p202.oldPos[v215] = p202.oldPos[v215] or v215.Position
				v215.Position = UDim2.fromOffset(v_u_19(v216), (v_u_19(v217)))
			end
		end
		if v208.front and v208.front.Visible then
			p202.oldZ[v208.front] = v208.front.ZIndex
			v208.front.ZIndex = 108
		end
	end
end
local function v_u_229(p219, p220, p221, p222) -- name: audio
	-- upvalues: (copy) v_u_21
	local v223 = p221.slot.voice
	local v224 = p219.c.b
	local v225 = p219.c.audio
	if not p219.c.p.settings.sfx or (v225.muted or (v225.volume <= 0 or (v224.paused or (v224.choice or (v224.rescueLeft or not v223.IsReady))))) then
		if v223.IsPlaying then
			v223:Stop()
		end
		return false
	end
	local v226 = p221.offset + p222 - p221.origin
	local v227 = v_u_21(v224.speed or 1, 0.1, 3)
	v223.Volume = v_u_21(v225.volume * 0.105 / math.sqrt(v227), 0, 1)
	v223.PlaybackSpeed = v227
	if v223.IsPlaying then
		local v228 = v223.TimePosition - v226
		if math.abs(v228) > 0.18 and p222 - (p221.sought or 0) > 0.38 then
			v223.TimePosition = v226
			p221.sought = p222
		end
	else
		v223.TimePosition = v226
		v223:Play()
		if not p221.voiced then
			p221.voiced = true
			p220.plays = p220.plays + 1
		end
	end
	return true
end
local function v_u_243(p230, p231, p232, p233) -- name: drawFx
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_19, (copy) v_u_20
	local v234 = v_u_2[p231]
	if v234 then
		local v235 = v234.frames
		local v236 = (p232 - v234.start) * v234.fps + 0.0001
		v234 = v235[math.floor(v236) + 1]
	end
	if v234 and v234[1] ~= 0 then
		local v237 = p233(v234[6], v234[7])
		local v238 = p233(v234[6] + v234[8], v234[7] + v234[9])
		local _, v239 = p233(v234[6] + v234[8] * 0.5, v234[7])
		local _, v240 = p233(v234[6] + v234[8] * 0.5, v234[7] + v234[9])
		local v241 = v_u_4[v234[1]]
		if p230.Image ~= v241 then
			p230.Image = v241
		end
		local v242 = v238 < v237
		p230.ImageRectOffset = Vector2.new(v242 and v234[2] + v234[4] or v234[2], v234[3])
		p230.ImageRectSize = Vector2.new(v242 and -v234[4] or v234[4], v234[5])
		p230.Position = UDim2.fromOffset(v_u_19((math.min(v237, v238))), (v_u_19(v239)))
		p230.Size = UDim2.fromOffset(v_u_19((v_u_20(v237 - v238))), (v_u_19(v240 - v239)))
		p230.Visible = true
	else
		p230.Visible = false
	end
end
local function v_u_328(p_u_244, p245, p_u_246, p_u_247) -- name: draw
	-- upvalues: (copy) v_u_229, (copy) v_u_21, (copy) v_u_16, (copy) v_u_19, (copy) v_u_201, (copy) v_u_218, (copy) v_u_243
	local v248 = p_u_246.slot
	local v_u_249 = p_u_246.k
	local v250 = v_u_229(p_u_244, p245, p_u_246, p_u_247)
	local v_u_251 = p_u_246.side == 1 and 1 or -1
	local v_u_252 = v_u_21((p_u_244.c.designHeight or 720) / 430, 1.38, 1.84)
	local v253 = (p_u_247 - p_u_246.origin) / 0.24
	local v254 = (p_u_246.stop - p_u_247) / 0.34
	local v255 = v_u_21(math.min(v253, v254), 0, 1)
	local v_u_256 = v255 * v255 * (3 - v255 * 2)
	local function v296(p257, p258, p259) -- name: placement
		-- upvalues: (copy) p_u_246, (copy) p_u_244, (copy) v_u_249, (copy) p_u_247, (copy) v_u_251, (copy) v_u_252, (ref) v_u_256, (ref) v_u_21
		local v260 = p_u_246.targets[p257]
		local v261 = p_u_244.views[v260]
		if v261 and not v261.retire then
			p_u_246.land[p257] = p_u_246.land[p257] or {}
			local v262 = p_u_246.land[p257]
			local v263 = p_u_246.land[p257]
			local v264, v265 = p_u_244:Point(v260, true)
			v262[1] = v264
			v263[2] = v265
		end
		local v266 = p_u_246.land[p257] or p_u_246.home
		local v_u_267 = v266[1]
		local v_u_268 = v266[2] - 14
		local v269 = v_u_249 == "FO"
		local v_u_270, v_u_271
		if v269 then
			v_u_270 = p_u_246.home[1]
			v_u_271 = p_u_246.home[2] - 14
		else
			v_u_271 = v_u_268
			v_u_270 = v_u_267
		end
		local v_u_272 = p257 == 1 ~= ((v_u_249 == "JS" or v_u_249 == "TO") and true or v_u_249 == "GF")
		local v273 = p_u_247 < p_u_246.origin + 0.35
		local v_u_274 = v273 and p259.startX or p258.x
		local v_u_275 = v273 and p259.startY or p258.y
		local v_u_276 = 0
		local v_u_277 = 0
		local v_u_278 = (v_u_249 == "TO" or v_u_249 == "GF") and 487 or 478
		local function v285(p279, p280) -- name: body
			-- upvalues: (ref) v_u_270, (ref) v_u_251, (copy) v_u_278, (ref) v_u_252, (ref) v_u_271, (ref) v_u_256, (copy) v_u_274, (ref) v_u_276, (ref) v_u_277, (copy) v_u_275, (copy) v_u_272
			local v281 = v_u_270 + v_u_251 * (p279 - v_u_278) * v_u_252
			local v282 = v_u_271 + (p280 - 274) * v_u_252
			if v_u_256 < 1 and v_u_274 then
				local v283 = v_u_256 * 3.141592653589793
				local v284 = math.sin(v283)
				v_u_276 = (v_u_274 - v281) * (1 - v_u_256)
				v_u_277 = (v_u_275 - v282) * (1 - v_u_256) + v284 * (v_u_272 and -52 or 14)
			end
			return v281 + v_u_276, v282 + v_u_277
		end
		if not v269 then
			return v285, function(p286, p287)
				-- upvalues: (copy) v_u_267, (ref) v_u_251, (copy) v_u_278, (ref) v_u_252, (ref) v_u_276, (copy) v_u_268, (ref) v_u_277
				return v_u_267 + v_u_251 * (p286 - v_u_278) * v_u_252 + v_u_276, v_u_268 + (p287 - 274) * v_u_252 + v_u_277
			end
		end
		local v_u_288, v_u_289, v290
		if p257 == 2 then
			v_u_288 = 263
			v_u_289 = 523
			v290 = 291
		else
			v_u_288 = 130
			v_u_289 = 407
			v290 = 214
		end
		local v_u_291 = v_u_267 - (v_u_270 + v_u_251 * (v_u_289 - v_u_278) * v_u_252)
		local v_u_292 = v_u_268 - (v_u_271 + (v290 - 274) * v_u_252)
		return v285, function(p293, p294) -- name: spell
			-- upvalues: (ref) v_u_288, (ref) v_u_289, (ref) v_u_21, (ref) v_u_270, (ref) v_u_251, (copy) v_u_278, (ref) v_u_252, (copy) v_u_291, (ref) v_u_276, (ref) v_u_271, (copy) v_u_292, (ref) v_u_277
			local v295 = v_u_21((p293 - v_u_288) / (v_u_289 - v_u_288), 0, 1)
			return v_u_270 + v_u_251 * (p293 - v_u_278) * v_u_252 + v_u_291 * v295 + v_u_276 * (1 - v295), v_u_271 + (p294 - 274) * v_u_252 + v_u_292 * v295 + v_u_277 * (1 - v295)
		end
	end
	local v297 = v_u_256
	for v298 = 1, 2 do
		local v299 = p_u_246.ids[v298]
		local v300 = p_u_244.views[v299]
		local v301 = v248.layers[v298]
		local v302, v303 = v296(v298, v300, v301)
		local v304, v305, v306 = v_u_16.draw(v301, p_u_246.keys[v298], p_u_247, v302, v_u_251 * v_u_252)
		if v304 and v300.x then
			v301.px = v304
			v301.py = v305
			v301.height = v306
			local v307 = p_u_244.unitMap[v299]
			if v307.key == "sera" then
				local v308 = v300.image
				if v308 and v308.Visible then
					p245.hidden[v308] = true
					v308.Visible = false
				end
				local v309 = v300.frame
				if v309 then
					p245.oldPos[v309] = p245.oldPos[v309] or v309.Position
					v309.Position = UDim2.fromOffset(v_u_19(v304), (v_u_19(v305)))
				end
				if v300.gale then
					v300.gale = nil
					if v300.galeFX then
						v300.galeFX.finish()
					end
					if v300.encore then
						require(script.Parent.EncoreStage).stop(v300.encore)
					end
				end
			elseif v307.key == "ud1_tide" or v307.key == "ud1_greed" then
				local v310 = v300.image:FindFirstChild("UD1Aura")
				local v311 = v248.follow
				if v310 and (v307.awake and v310.IsLoaded) then
					local v312 = v306 / 136
					v311.Image = v310.Image
					v311.ImageRectOffset = v310.ImageRectOffset
					v311.ImageRectSize = v310.ImageRectSize
					v311.ImageTransparency = 0
					v311.Size = UDim2.fromOffset(v_u_19(v310.Size.X.Offset * v312), (v_u_19(v310.Size.Y.Offset * v312)))
					v311.Position = UDim2.fromOffset(v_u_19(v304 + (v310.Position.X.Offset - 85) * v312), (v_u_19(v305 + (v310.Position.Y.Offset - 180) * v312)))
					v311.Visible = true
					local v313 = v300.frame
					if v313 and v313.Visible then
						p245.hidden[v313] = true
						v313.Visible = false
					end
				elseif v307.awake then
					local v314 = v300.image:FindFirstChild("UD1Preview")
					if v314 and v314.Visible then
						p245.hidden[v314] = true
						v314.Visible = false
					end
					local v315 = v300.frame
					if v315 then
						p245.oldPos[v315] = p245.oldPos[v315] or v315.Position
						v315.Position = UDim2.fromOffset(v_u_19(v304), (v_u_19(v305)))
					end
				else
					v311.Visible = false
					local v316 = v300.frame
					if v316 and v316.Visible then
						p245.hidden[v316] = true
						v316.Visible = false
					end
				end
			elseif v307.key == "kangwoo" and (v307.look == "kangwoo" and (p_u_244.kangwoo and p_u_244.kangwoo[v299])) then
				v_u_16.release(v301)
				local v317 = v_u_21((p_u_247 - p_u_246.origin) / (p_u_246.stop - p_u_246.origin), 0, 1)
				require(script.Parent.SatanFX).pose(p_u_244, p_u_244.kangwoo[v299], v300, 3, v317 * 4.15, true, v307.side == 2)
				local v318 = v300.frame
				if v318 then
					p245.oldPos[v318] = p245.oldPos[v318] or v318.Position
					v318.Position = UDim2.fromOffset(v_u_19(v304), (v_u_19(v305)))
				end
			elseif v307.look and v300.halo then
				v_u_16.release(v301)
				local v319 = v300.frame
				if v319 then
					p245.oldPos[v319] = p245.oldPos[v319] or v319.Position
					v319.Position = UDim2.fromOffset(v_u_19(v304), (v_u_19(v305)))
				end
				p245.lookPos[v300] = { v304, v305 }
			else
				local v320 = v300.frame
				if v320 and v320.Visible then
					p245.hidden[v320] = true
					v320.Visible = false
				end
			end
			v_u_201(p245, p_u_244, v299, v250)
			v_u_218(p245, p_u_244, v300, v299, v304, v305, v_u_251)
			local v321 = v298 == 1 ~= ((v_u_249 == "JS" or v_u_249 == "TO") and true or v_u_249 == "GF")
			local v322 = p_u_246.home[2] + (v321 and -25 or 12) * v_u_252
			local v323 = v300.y + (v322 - v300.y) * v297
			v301.ground = math.max(v305, v323)
			if v300.shadow then
				if not v300.shadow.Visible then
					p245.lifted[v300.shadow] = true
					v300.shadow.Visible = true
				end
				local v324 = v300.shadow
				local v325 = v301.ground + 2
				if v324 then
					p245.oldPos[v324] = p245.oldPos[v324] or v324.Position
					v324.Position = UDim2.fromOffset(v_u_19(v304), (v_u_19(v325)))
				end
			end
			if v300.healthFrame.Visible then
				local v326 = v300.healthFrame
				local v327 = v305 + 180 * (p_u_244.c.hudZoom or 1) - v306 - 24
				if v326 then
					p245.oldPos[v326] = p245.oldPos[v326] or v326.Position
					v326.Position = UDim2.fromOffset(v_u_19(v304), (v_u_19(v327)))
				end
			end
		else
			v_u_16.release(v301)
		end
		if v_u_249 == "GF" and v298 == 1 then
			if p_u_246.shield and (p_u_247 < 1.5 or p_u_246.broken) then
				v_u_243(v248.shield, "GF1C", p_u_247, v303)
			else
				v248.shield.Visible = false
			end
		end
		v_u_243(v301.strike, p_u_246.keys[v298], p_u_247, v303)
		if (v_u_249 ~= "FO" and v_u_249 ~= "TO" or v298 ~= 2) and (v_u_249 ~= "JO" or v298 ~= 1) then
			continue
		end
		v_u_243(v248.rear, p_u_246.back, p_u_247, v303)
	end
end
function v_u_6.Render(p329, p330) -- name: Render
	-- upvalues: (copy) v_u_120, (copy) v_u_16, (copy) v_u_229, (copy) v_u_328
	local v331 = p329.duetV02
	if v331 then
		local v332 = p329.c.b
		for v333, v334 in pairs(v331.active) do
			local v335 = p329.clock - v334.at + v334.origin
			local v336 = p330 and (v332 and not v332.done)
			if v336 then
				if v332.wave == v334.wave and v335 < v334.limit then
					v336 = v334.origin - 0.03 <= v335
				else
					v336 = false
				end
			end
			for _, v337 in ipairs(v334.ids) do
				local v338 = p329.views[v337]
				if v338 and (not v338.retire and v338.data.hp > 0) then
					continue
				end
				v336 = false
			end
			if not v334.hit and v335 > 1.45 then
				local v339 = p329.views[v334.targets[2]]
				if not v339 or v339.retire then
					v336 = false
				end
			end
			if v336 then
				if v334.stop <= v335 then
					if not v334.tail then
						for _, v340 in ipairs(v334.slot.nodes) do
							v340.Visible = false
						end
						for _, v341 in ipairs(v334.slot.layers) do
							v_u_16.release(v341)
						end
						v334.tail = true
					end
					v_u_229(p329, v331, v334, v335)
				else
					v_u_328(p329, v331, v334, v335)
				end
			else
				v_u_120(v334.slot)
				v331.active[v333] = nil
			end
		end
	end
end
return v_u_6
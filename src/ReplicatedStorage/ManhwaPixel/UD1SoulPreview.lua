-- Path : ReplicatedStorage.ManhwaPixel.UD1SoulPreview
return function(p1)
	local v_u_2 = game:GetService("RunService")
	local v3 = v_u_2:IsStudio()
	if v3 then
		v3 = v_u_2:IsClient()
	end
	assert(v3, "Run in Studio Play / Client")
	local v4 = game.Players.LocalPlayer.PlayerGui
	if v4:FindFirstChild("SoulQA") then
		v4.SoulQA:Destroy()
	end
	local v_u_5 = game.ReplicatedStorage.ManhwaPixel:Clone()
	local v6 = require(v_u_5.GameData)
	local v_u_7 = require(v_u_5.UD1Roster)
	for _, v8 in { 4, 5 } do
		local v9 = v_u_7[v8]
		local v10 = v9.base.key
		v6.Heroes[v10] = v6.DeepCopy(v9.base)
		v6.AwakenedKits[v10] = v6.DeepCopy(v9.awake)
	end
	local v_u_11 = require(v_u_5.Progression)
	local v_u_12 = require(v_u_5.BattleEngine)
	local v13 = require(v_u_5.CombatView)
	local v_u_14 = require(v_u_5.UD1Soul)
	local v_u_15 = require(v_u_5.UD1Art)
	local v_u_16 = Instance.new("ScreenGui")
	v_u_16.Name = "SoulQA"
	v_u_16.DisplayOrder = 99999
	v_u_16.IgnoreGuiInset = true
	v_u_16.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v_u_16.Parent = v4
	local v17 = Instance.new("ImageButton")
	v17.AutoButtonColor = false
	v17.Selectable = false
	v17.Active = true
	v17.Image = "rbxassetid://126750929486026"
	v17.ScaleType = Enum.ScaleType.Crop
	v17.Size = UDim2.fromScale(1, 1)
	v17.BackgroundColor3 = Color3.fromRGB(9, 19, 45)
	v17.ImageColor3 = Color3.fromRGB(167, 177, 201)
	v17.Parent = v_u_16
	local v_u_18 = Instance.new("Frame")
	v_u_18.Name = "Field"
	v_u_18.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_18.Position = UDim2.fromScale(0.5, 0.5)
	v_u_18.Size = UDim2.fromOffset(968, 430)
	v_u_18.BackgroundTransparency = 1
	v_u_18.Parent = v_u_16
	local v_u_19 = Instance.new("UIScale")
	v_u_19.Parent = v_u_18
	local v20 = v_u_16.AbsoluteSize.X / 968
	local v21 = v_u_16.AbsoluteSize.Y / 430
	v_u_19.Scale = math.min(v20, v21)
	v_u_16:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: fit
		-- upvalues: (copy) v_u_19, (copy) v_u_16
		local v22 = v_u_19
		local v23 = v_u_16.AbsoluteSize.X / 968
		local v24 = v_u_16.AbsoluteSize.Y / 430
		v22.Scale = math.min(v23, v24)
	end)
	local v_u_25 = {
		["sfx"] = true,
		["fx"] = true,
		["sfxVolume"] = 6,
		["flash"] = true
	}
	local v_u_26 = {
		["field"] = nil,
		["p"] = nil,
		["audio"] = nil,
		["b"] = nil,
		["hudZoom"] = 1,
		["field"] = v_u_18,
		["p"] = {
			["settings"] = v_u_25
		},
		["audio"] = require(v_u_5.GameAudio).new(v_u_16),
		["b"] = {
			["paused"] = false,
			["speed"] = 1
		}
	}
	local v27 = {
		["c"] = nil,
		["ground"] = nil,
		["actors"] = nil,
		["effects"] = nil,
		["text"] = nil,
		["views"] = nil,
		["unitMap"] = nil,
		["packet"] = nil,
		["clock"] = 0,
		["c"] = v_u_26
	}
	local v28 = Instance.new("Frame")
	v28.Size = UDim2.fromScale(1, 1)
	v28.Name = "Ground"
	v28.BackgroundTransparency = 1
	v28.ZIndex = 5
	v28.Parent = v_u_18
	v27.ground = v28
	local v29 = Instance.new("Frame")
	v29.Size = UDim2.fromScale(1, 1)
	v29.Name = "Actors"
	v29.BackgroundTransparency = 1
	v29.ZIndex = 10
	v29.Parent = v_u_18
	v27.actors = v29
	local v30 = Instance.new("Frame")
	v30.Size = UDim2.fromScale(1, 1)
	v30.Name = "FX"
	v30.BackgroundTransparency = 1
	v30.ZIndex = 20
	v30.Parent = v_u_18
	v27.effects = v30
	local v31 = Instance.new("Frame")
	v31.Size = UDim2.fromScale(1, 1)
	v31.Name = "Vitals"
	v31.BackgroundTransparency = 1
	v31.ZIndex = 30
	v31.Parent = v_u_18
	v27.text = v31
	v27.views = {}
	v27.unitMap = {}
	v27.packet = {
		["mode"] = "infinite",
		["units"] = nil,
		["units"] = {}
	}
	local v_u_32 = setmetatable(v27, v13)
	local function v40(p33, p34, p35, p36, p37, p38) -- name: control
		-- upvalues: (copy) v_u_18
		local v39 = Instance.new("TextButton")
		v39.Name = p38 and (p33:gsub(" ", "") or "Caption") or "Caption"
		v39.Text = p33
		v39.Font = Enum.Font.Arcade
		v39.TextSize = 16
		v39.TextColor3 = Color3.new(1, 1, 1)
		v39.BackgroundColor3 = p37
		v39.BorderSizePixel = 2
		v39.BorderColor3 = Color3.fromRGB(6, 11, 24)
		v39.Size = UDim2.fromOffset(p36, 36)
		v39.Position = UDim2.fromOffset(p34, p35)
		v39.ZIndex = 60
		v39.Parent = v_u_18
		if p38 then
			v39.Activated:Connect(p38)
			return v39
		else
			v39.AutoButtonColor = false
			return v39
		end
	end
	local v_u_41 = Color3.fromRGB(16, 32, 65)
	local v_u_42 = v40("LOADING", 224, 9, 520, v_u_41)
	local v_u_43 = v40("", 248, 342, 472, v_u_41)
	v_u_43.TextSize = 14
	v_u_43.BackgroundTransparency = 1
	v_u_43.BorderSizePixel = 0
	local v_u_44 = nil
	local v_u_45 = nil
	local v_u_46 = nil
	local v_u_47 = p1 == 4 and 4 or 5
	local v_u_48 = false
	local v_u_49 = 0
	local v_u_50 = 0
	local v_u_51 = 0
	local v_u_52 = {}
	local v_u_53 = nil
	local v_u_54 = nil
	local v_u_55 = nil
	local v_u_56 = nil
	local v_u_57 = nil
	local function v_u_80(p58, p59) -- name: prepare
		-- upvalues: (copy) v_u_52, (copy) v_u_11, (copy) v_u_7, (copy) v_u_12, (copy) v_u_5
		local v60 = p58 * 10 + p59
		if v_u_52[v60] then
			return v_u_52[v60]
		end
		local v61 = v_u_11.New(111, os.time())
		v61.settings.auto = false
		v61.settings.speed = 1
		local v62 = { v_u_7[p58].base.key }
		if p58 == 5 then
			table.insert(v62, "karaka")
			table.insert(v62, "shadow")
			table.insert(v62, "sage")
		end
		v61.teams[1] = v62
		for v63, v64 in v62 do
			local v65 = v61.heroes
			local v66 = {
				["level"] = 60,
				["grade"] = 0,
				["gear"] = nil,
				["xp"] = 0,
				["awake"] = nil,
				["gear"] = {}
			}
			local v67
			if v63 == 1 then
				v67 = p59 > 2
			else
				v67 = false
			end
			v66.awake = v67
			v65[v64] = v66
		end
		local v68 = v_u_12.new(v61, {
			["mode"] = "dummy",
			["duration"] = 60
		}, Random.new(120))
		local v69 = v68:Find("H1")
		for _, v70 in v68.units do
			v70.nextAt = 100
			v70.busy = 0
			v70.energy = 0
		end
		if p58 == 5 then
			local v71 = v68:Find("H2")
			v71.hp = v71.hp * 0.56
			local v72 = v68:Find("H3")
			v72.hp = v72.hp * 0.84
			local v73 = v68:Find("H4")
			v73.hp = v73.hp * 0.4
		end
		if p59 ~= 5 then
			if p59 % 2 == 0 then
				v69.energy = 100
				assert(v68:Special(v69))
			else
				v69.attackCount = 2
				v68:Normal(v69)
				v69.nextAt = 100
			end
		end
		local v74 = v68:Snapshot(0)
		local v75 = p59 == 5 and 4 or require(p58 == 4 and v_u_5.UD1SolarAtlas or v_u_5.UD1JadeAtlas).Motion[p59].duration
		local v76 = v75 * 20
		for _ = 1, math.ceil(v76) do
			v68:Step(0.05, v61)
		end
		local v77 = {}
		for _, v78 in v68:Snapshot(0).events do
			if v78.a ~= "H1" or v78.kind ~= "ud1_contact" and (v78.kind ~= "ud1_skill" and (v78.kind ~= "ud1_relay" and v78.kind ~= "special")) then
				continue
			end
			table.insert(v77, v78)
		end
		local v79 = {
			["events"] = v77,
			["packet"] = v74,
			["duration"] = v75
		}
		v_u_52[v60] = v79
		return v79
	end
	local v_u_81 = {
		{ 178, 334 },
		{ 491, 280 },
		{ 645, 337 },
		{ 810, 288 }
	}
	local function v_u_96(p82, p83, p84) -- name: place
		-- upvalues: (ref) v_u_57, (copy) v_u_15, (copy) v_u_32, (copy) v_u_81, (ref) v_u_54, (ref) v_u_53, (copy) v_u_14
		if v_u_57 ~= p82 then
			v_u_15.Clear(v_u_32, p83.packet.units)
			for _, v85 in v_u_32.views do
				v85.frame:Destroy()
				v85.healthFrame:Destroy()
				v85.shadow:Destroy()
			end
			local v86 = v_u_32.views
			table.clear(v86)
		end
		v_u_57 = p82
		local v87 = v_u_32.unitMap
		table.clear(v87)
		v_u_32.packet = p83.packet
		for _, v88 in p83.packet.units do
			if v88.side ~= 1 and p82 ~= 4 then
				continue
			end
			local v89 = table.clone(v88)
			local v90 = v89.side == 2 and { 735, 327 } or (p82 == 4 and { 230, 327 } or v_u_81[v89.slot])
			if p84 then
				v89.side = 3 - v89.side
			end
			v_u_32.unitMap[v89.id] = v89
			local v91 = v_u_32.views[v89.id]
			if not v91 then
				v91 = v_u_32:Actor(v89)
				v_u_32.views[v89.id] = v91
			end
			local v92 = p84 and 968 - v90[1] or v90[1]
			local v93 = v90[2]
			v91.x = v92
			v91.y = v93
			v91.frame.Position = UDim2.fromOffset(v92, v93)
			v91.shadow.Position = v91.frame.Position
			v91.healthFrame.Visible = false
		end
		v_u_54 = v_u_32.unitMap.H1
		v_u_53 = v_u_32.views.H1
		v_u_15.Prime(v_u_32, p83.packet.units)
		v_u_14.ResetPreview(v_u_32)
		for v94, v95 in v_u_32.unitMap do
			if v94 == "H1" then
				continue
			end
			v_u_32:Sprite(v_u_32.views[v94], v95, 0)
		end
	end
	local function v_u_98(p97) -- name: render
		-- upvalues: (ref) v_u_49, (copy) v_u_32, (ref) v_u_56, (ref) v_u_55, (ref) v_u_54, (ref) v_u_53, (copy) v_u_15, (copy) v_u_25
		v_u_49 = p97
		v_u_32.clock = p97
		while v_u_56 <= #v_u_55.events and v_u_55.events[v_u_56].time <= p97 + 0.00001 do
			v_u_32:Event(v_u_55.events[v_u_56])
			v_u_56 = v_u_56 + 1
		end
		if v_u_55.duration <= p97 then
			v_u_54.pose = "idle"
		end
		v_u_32:Sprite(v_u_53, v_u_54, p97)
		v_u_15.Draw(v_u_32, v_u_25.fx)
	end
	local v_u_99 = {}
	local function v_u_115(p100, p101, p102, p103, p104, p105) -- name: start
		-- upvalues: (ref) v_u_51, (ref) v_u_48, (ref) v_u_50, (ref) v_u_47, (ref) v_u_49, (copy) v_u_32, (copy) v_u_25, (copy) v_u_26, (ref) v_u_46, (ref) v_u_55, (copy) v_u_80, (ref) v_u_56, (copy) v_u_96, (ref) v_u_44, (copy) v_u_41, (ref) v_u_45, (copy) v_u_99, (copy) v_u_14, (copy) v_u_42, (copy) v_u_43, (copy) v_u_2, (copy) v_u_16, (copy) v_u_7, (ref) v_u_54, (copy) v_u_98
		v_u_51 = v_u_51 + 1
		local v106 = v_u_51
		v_u_48 = false
		v_u_50 = p101
		v_u_47 = p100
		v_u_49 = 0
		v_u_32.clock = 0
		v_u_25.fx = p103 ~= false
		v_u_25.sfx = p104 ~= false
		v_u_26.b.speed = p105 or (v_u_26.b.speed or 1)
		v_u_26.b.paused = false
		local v107 = v_u_46
		local v108 = v_u_26.b.speed
		v107.Text = tostring(v108) .. "X"
		v_u_55 = v_u_80(p100, p101)
		v_u_56 = 1
		v_u_96(p100, v_u_55, p102)
		local v109 = Color3.fromRGB(11, 124, 135)
		v_u_44.BackgroundColor3 = p100 == 5 and v109 and v109 or v_u_41
		v_u_45.BackgroundColor3 = p100 == 4 and Color3.fromRGB(159, 92, 24) or v_u_41
		for v110, v111 in v_u_99 do
			v111.BackgroundColor3 = p101 == v110 and v109 and v109 or v_u_41
		end
		if not v_u_14.Loaded(v_u_32) then
			v_u_42.Text = "LOADING"
			v_u_43.Text = ""
			local v112 = os.clock() + 18
			v_u_2.Heartbeat:Wait()
			if v106 ~= v_u_51 or not v_u_16.Parent then
				return false
			end
			if not v_u_14.Loaded(v_u_32) and v112 >= os.clock() then
				continue
			end
			if not v_u_14.Loaded(v_u_32) then
				v_u_42.Text = "CHECK ASSET ACCESS"
				return false
			end
		end
		local v113 = v_u_7[p100]
		local v114 = v_u_54.awake and v113.awake or v113.base
		v_u_42.Text = p101 == 5 or p101 % 2 == 0 and v114.special or v114.attackName
		v_u_43.Text = v113.base.name .. "    /    " .. (v_u_54.awake and "AWAKE" or "NORMAL") .. "    /    " .. (p101 == 5 and "IDLE" or (p101 % 2 == 0 and "ULTIMATE" or "SKILL"))
		v_u_98(0)
		v_u_48 = true
		return true
	end
	local function v_u_134() -- name: check
		-- upvalues: (copy) v_u_32, (ref) v_u_53, (ref) v_u_47, (ref) v_u_49, (ref) v_u_50, (ref) v_u_48, (copy) v_u_14, (copy) v_u_16, (copy) v_u_42
		local v116 = v_u_32.ud1Soul
		local v117 = v116.voices.H1
		local v118 = v_u_53.image:FindFirstChild("UD1Preview")
		local v119 = 0
		local v120 = 0
		for _, v121 in v116.batches do
			for _, v122 in v121.groups do
				for v123 = 1, v122.prev do
					v119 = v119 + 1
					if v122[v123].o.IsLoaded then
						continue
					end
					v120 = v120 + 1
				end
			end
		end
		local v124 = {
			["char"] = v_u_47,
			["time"] = v_u_49,
			["idx"] = v_u_50,
			["active"] = v_u_48,
			["casting"] = v116.casts.H1 ~= nil,
			["resident"] = v_u_14.Loaded(v_u_32),
			["missing"] = v120,
			["live"] = v119,
			["body"] = v118 and {
				v118.IsLoaded,
				v118.Visible,
				v118.ImageRectSize.X,
				v118.ImageTransparency
			} or false
		}
		local v125
		if v117 then
			local v126 = {}
			local v127 = v117.IsReady
			local v128 = v117.IsPlaying
			local v129 = v117.TimeLength
			local v130 = v117.TimePosition
			local v131 = v117.PlaybackSpeed
			local v132 = v117.PlaybackRegion
			__set_list(v126, 1, {v127, v128, v129, v130, v131, (tostring(v132))})
			v125 = v126 or false
		else
			v125 = false
		end
		v124.voice = v125
		local v133 = v_u_16.AbsoluteSize
		v124.size = tostring(v133)
		v124.allocated = #v_u_32.effects:GetChildren() + #v_u_32.ground:GetChildren()
		v124.title = v_u_42.Text
		return v124
	end
	local function v_u_145(p135) -- name: stats
		table.sort(p135)
		local v136 = 0
		for _, v137 in p135 do
			if v137 <= 33.33 then
				continue
			end
			v136 = v136 + 1
		end
		local v138 = {}
		local v139 = #p135 * 0.5
		local v140 = (p135[math.ceil(v139)] or 0) * 100
		v138.median = math.round(v140) / 100
		local v141 = #p135 * 0.95
		local v142 = (p135[math.ceil(v141)] or 0) * 100
		v138.p95 = math.round(v142) / 100
		local v143 = #p135 * 1
		local v144 = (p135[math.ceil(v143)] or 0) * 100
		v138.peak = math.round(v144) / 100
		v138.over33 = v136
		return v138
	end
	local function v_u_177(p146, p147) -- name: profile
		-- upvalues: (copy) v_u_115, (ref) v_u_48, (copy) v_u_32, (ref) v_u_55, (copy) v_u_2, (copy) v_u_16, (copy) v_u_98, (ref) v_u_53, (ref) v_u_56, (copy) v_u_145
		local v148 = {}
		local v149 = {}
		local v150 = 0
		local v151 = 0
		local v152 = 0
		local v153 = 0
		local v154 = {}
		for v155 = 1, 5 do
			local v156 = v_u_115(p146, v155, false, true, true, p147)
			assert(v156, "load failed")
			v_u_48 = false
			local v157 = v_u_32.ud1Soul
			local v158 = v157.voices.H1
			v157.missing = 0
			local v159 = 0
			local v160 = 0
			local v161 = 0
			local v162 = 0
			local v163 = v157.growth or 0
			local v164
			if v155 == 5 then
				v164 = 1.6
			else
				v164 = v_u_55.duration
			end
			local v165 = v_u_2.RenderStepped:Wait()
			local v166 = v_u_16.Parent
			assert(v166, "viewer closed")
			local v167 = v165 * 1000
			table.insert(v148, v167)
			local v168 = os.clock()
			v_u_98(v159)
			local v169 = (os.clock() - v168) * 1000
			table.insert(v149, v169)
			local v170 = v_u_53.image:FindFirstChild("UD1Preview")
			if not (v170 and (v170.IsLoaded and v170.Visible)) then
				v150 = v150 + 1
			end
			if v158 and v158.IsPlaying then
				v160 = v160 + 1
				local v171 = v158.TimePosition
				v162 = math.max(v171, v162)
			end
			if v155 == 5 and v157.active < 2 then
				v150 = v150 + 1
			end
			local v172 = v157.active or 0
			v161 = math.max(v161, v172)
			v159 = v159 + v165 * p147
			if v164 > v159 then
				continue
			end
			v151 = v151 + ((v157.growth or 0) - v163)
			v152 = v152 + v157.missing
			v153 = math.max(v153, v161)
			local v173 = {
				["i"] = v155,
				["voice"] = v160
			}
			local v174 = v162 * 100
			v173.position = math.round(v174) / 100
			v173.peak = v161
			v173.events = v_u_56 - 1
			v173.unready = v157.missing
			table.insert(v154, v173)
		end
		v_u_48 = true
		local v175 = {
			["id"] = p146,
			["n"] = #v148,
			["rate"] = p147,
			["dt"] = v_u_145(v148),
			["cpu"] = v_u_145(v149),
			["missing"] = v152,
			["gaps"] = v150,
			["growth"] = v151,
			["peak"] = v153,
			["clips"] = v154
		}
		local v176 = v_u_16.AbsoluteSize
		v175.screen = tostring(v176)
		return v175
	end
	local v178 = Instance.new("BindableFunction")
	v178.Name = "Step"
	v178.Parent = v_u_16
	function v178.OnInvoke(p179, ...)
		-- upvalues: (copy) v_u_115, (copy) v_u_177, (ref) v_u_48, (copy) v_u_98, (copy) v_u_26, (copy) v_u_25, (ref) v_u_49, (ref) v_u_54, (ref) v_u_51, (copy) v_u_15, (copy) v_u_32, (copy) v_u_16, (copy) v_u_134
		if p179 == "start" then
			v_u_115(...)
		else
			if p179 == "profile" then
				return v_u_177(...)
			end
			if p179 == "at" then
				v_u_48 = false
				v_u_98(...)
			elseif p179 == "shot" then
				local v180, v181, v182, v183 = ...
				local v184 = v_u_115(v180, v181, v183, true, false, 1)
				assert(v184)
				v_u_48 = false
				v_u_26.b.paused = true
				v_u_98(v182)
			elseif p179 == "mute" then
				v_u_25.sfx = false
				v_u_98(v_u_49)
			elseif p179 == "pause" then
				v_u_26.b.paused = true
				v_u_48 = false
				v_u_98(v_u_49)
			elseif p179 == "resume" then
				v_u_26.b.paused = false
				v_u_48 = true
				v_u_98(v_u_49)
			elseif p179 == "die" then
				v_u_54.hp = 0
				v_u_48 = false
				v_u_98(v_u_49)
			elseif p179 == "off" then
				v_u_25.fx = false
				v_u_98(v_u_49)
			else
				if p179 == "clear" then
					v_u_51 = v_u_51 + 1
					v_u_48 = false
					v_u_15.Clear(v_u_32)
					return #v_u_32.effects:GetChildren()
				end
				if p179 == "close" then
					v_u_16:Destroy()
					return true
				end
			end
		end
		return v_u_134()
	end
	local _ = v40("NING", 24, 342, 104, v_u_41, function()
		-- upvalues: (copy) v_u_115
		v_u_115(5, 1)
	end)
	local _ = v40("QIAN", 137, 342, 104, v_u_41, function()
		-- upvalues: (copy) v_u_115
		v_u_115(4, 1)
	end)
	local _ = v40("1X", 728, 342, 104, v_u_41, function()
		-- upvalues: (copy) v_u_26, (ref) v_u_46
		v_u_26.b.speed = v_u_26.b.speed == 3 and 1 or 3
		local v185 = v_u_46
		local v186 = v_u_26.b.speed
		v185.Text = tostring(v186) .. "X"
	end)
	v40("X", 840, 342, 104, Color3.fromRGB(171, 32, 68), function()
		-- upvalues: (copy) v_u_16
		v_u_16:Destroy()
	end)
	local v_u_187 = v_u_51
	local v_u_188 = v_u_49
	local v_u_189 = v_u_48
	local v_u_190 = v_u_47
	for v_u_191, v192 in ipairs({
		"BASE SKILL",
		"BASE ULT",
		"AWAKE SKILL",
		"AWAKE ULT",
		"AURA"
	}) do
		v_u_99[v_u_191] = v40(v192, 24 + (v_u_191 - 1) * 186, 386, 176, v_u_41, function()
			-- upvalues: (copy) v_u_115, (ref) v_u_190, (copy) v_u_191
			v_u_115(v_u_190, v_u_191)
		end)
	end
	local v_u_194 = v_u_2.RenderStepped:Connect(function(p193)
		-- upvalues: (ref) v_u_189, (copy) v_u_26, (copy) v_u_98, (ref) v_u_188
		if v_u_189 and not v_u_26.b.paused then
			v_u_98(v_u_188 + math.min(p193, 0.1) * v_u_26.b.speed)
		end
	end)
	v_u_16.Destroying:Once(function()
		-- upvalues: (ref) v_u_187, (ref) v_u_189, (copy) v_u_194, (copy) v_u_15, (copy) v_u_32, (copy) v_u_26, (copy) v_u_5
		v_u_187 = v_u_187 + 1
		v_u_189 = false
		v_u_194:Disconnect()
		v_u_15.Clear(v_u_32)
		v_u_26.audio:Destroy()
		v_u_5:Destroy()
	end)
	task.spawn(v_u_115, v_u_190, 1)
	return v_u_16
end
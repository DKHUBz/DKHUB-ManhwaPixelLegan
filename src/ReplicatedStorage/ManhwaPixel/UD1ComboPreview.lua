-- Path : ReplicatedStorage.ManhwaPixel.UD1ComboPreview
return function(p1)
	local v_u_2 = game:GetService("RunService")
	local v3 = v_u_2:IsStudio()
	if v3 then
		v3 = v_u_2:IsClient()
	end
	assert(v3, "Run from a Studio Play client")
	local v4 = game.Players.LocalPlayer.PlayerGui
	if v4:FindFirstChild("UD1TeamQA") then
		v4.UD1TeamQA:Destroy()
	end
	local v_u_5 = game.ReplicatedStorage.ManhwaPixel:Clone()
	local v_u_6, v_u_7 = require(v_u_5.UD1Combinations).Private(v_u_5)
	local v8 = require(v_u_5.CombatView)
	local v_u_9 = require(v_u_5.UD1Art)
	local v_u_10 = require(v_u_5.UD1ComboPixels)
	local v_u_11 = require(v_u_5.Progression)
	local v_u_12 = require(v_u_5.BattleEngine)
	local v_u_13 = require(v_u_5.UD1Tide)
	local v_u_14 = require(v_u_5.UD1Greed)
	local v_u_15 = require(v_u_5.UD1Soul)
	local v_u_16 = require(v_u_5.UD1Mythic)
	local v_u_17 = Instance.new("ScreenGui")
	v_u_17.Name = "UD1TeamQA"
	v_u_17.DisplayOrder = 99999
	v_u_17.IgnoreGuiInset = true
	v_u_17.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v_u_17.Parent = v4
	local v18 = Instance.new("ImageButton")
	v18.AutoButtonColor = false
	v18.Selectable = false
	v18.Active = true
	v18.Image = "rbxassetid://126750929486026"
	v18.ScaleType = Enum.ScaleType.Crop
	v18.Size = UDim2.fromScale(1, 1)
	v18.BackgroundColor3 = Color3.fromRGB(9, 19, 45)
	v18.ImageColor3 = Color3.fromRGB(167, 177, 201)
	v18.Parent = v_u_17
	local v_u_19 = Instance.new("Frame")
	v_u_19.Name = "Field"
	v_u_19.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_19.Position = UDim2.fromScale(0.5, 0.5)
	v_u_19.Size = UDim2.fromOffset(968, 430)
	v_u_19.BackgroundTransparency = 1
	v_u_19.Parent = v_u_17
	local v_u_20 = Instance.new("UIScale")
	v_u_20.Parent = v_u_19
	local v21 = v_u_17.AbsoluteSize.X / 968
	local v22 = v_u_17.AbsoluteSize.Y / 430
	v_u_20.Scale = math.min(v21, v22)
	v_u_17:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: fit
		-- upvalues: (copy) v_u_20, (copy) v_u_17
		local v23 = v_u_20
		local v24 = v_u_17.AbsoluteSize.X / 968
		local v25 = v_u_17.AbsoluteSize.Y / 430
		v23.Scale = math.min(v24, v25)
	end)
	local v_u_26 = {
		["sfx"] = true,
		["fx"] = true,
		["sfxVolume"] = 6,
		["flash"] = true
	}
	local v_u_27 = {
		["designWidth"] = 968,
		["designHeight"] = 430,
		["field"] = nil,
		["p"] = nil,
		["audio"] = nil,
		["b"] = nil,
		["hudZoom"] = 1,
		["field"] = v_u_19,
		["p"] = {
			["settings"] = v_u_26
		},
		["audio"] = require(v_u_5.GameAudio).new(v_u_17),
		["b"] = {
			["paused"] = false,
			["speed"] = 1
		}
	}
	local v28 = {
		["c"] = nil,
		["ground"] = nil,
		["actors"] = nil,
		["effects"] = nil,
		["text"] = nil,
		["views"] = nil,
		["unitMap"] = nil,
		["packet"] = nil,
		["clock"] = 0,
		["c"] = v_u_27
	}
	local v29 = Instance.new("Frame")
	v29.Size = UDim2.fromScale(1, 1)
	v29.Name = "Ground"
	v29.BackgroundTransparency = 1
	v29.ZIndex = 5
	v29.Parent = v_u_19
	v28.ground = v29
	local v30 = Instance.new("Frame")
	v30.Size = UDim2.fromScale(1, 1)
	v30.Name = "Actors"
	v30.BackgroundTransparency = 1
	v30.ZIndex = 10
	v30.Parent = v_u_19
	v28.actors = v30
	local v31 = Instance.new("Frame")
	v31.Size = UDim2.fromScale(1, 1)
	v31.Name = "FX"
	v31.BackgroundTransparency = 1
	v31.ZIndex = 20
	v31.Parent = v_u_19
	v28.effects = v31
	local v32 = Instance.new("Frame")
	v32.Size = UDim2.fromScale(1, 1)
	v32.Name = "Vitals"
	v32.BackgroundTransparency = 1
	v32.ZIndex = 30
	v32.Parent = v_u_19
	v28.text = v32
	v28.views = {}
	v28.unitMap = {}
	v28.packet = {
		["mode"] = "infinite",
		["units"] = nil,
		["units"] = {}
	}
	local v_u_33 = setmetatable(v28, v8)
	local function v41(p34, p35, p36, p37, p38, p39) -- name: control
		-- upvalues: (copy) v_u_19
		local v40 = Instance.new("TextButton")
		v40.Name = p39 and (p34:gsub(" ", "") or "Caption") or "Caption"
		v40.Text = p34
		v40.Font = Enum.Font.Arcade
		v40.TextSize = 16
		v40.TextColor3 = Color3.new(1, 1, 1)
		v40.BackgroundColor3 = p38
		v40.BorderSizePixel = 2
		v40.BorderColor3 = Color3.fromRGB(6, 11, 24)
		v40.Size = UDim2.fromOffset(p37, 36)
		v40.Position = UDim2.fromOffset(p35, p36)
		v40.ZIndex = 60
		v40.Parent = v_u_19
		if p39 then
			v40.Activated:Connect(p39)
			return v40
		else
			v40.AutoButtonColor = false
			return v40
		end
	end
	local v_u_42 = Color3.fromRGB(16, 32, 65)
	local v43 = Color3.fromRGB(19, 115, 136)
	local v_u_44 = Color3.fromRGB(100, 64, 168)
	local v_u_45 = v41("TEAM ARTS", 124, 8, 565, v_u_42)
	local v_u_46 = v41("", 128, 51, 712, v_u_42)
	v_u_46.TextSize = 14
	v_u_46.BackgroundTransparency = 1
	v_u_46.BorderSizePixel = 0
	v_u_46.TextStrokeTransparency = 0.12
	local v_u_47 = v41("", 18, 300, 932, v_u_42)
	v_u_47.TextSize = 13
	v_u_47.BackgroundTransparency = 1
	v_u_47.BorderSizePixel = 0
	v_u_47.TextStrokeTransparency = 0.15
	local v_u_48 = {}
	local v_u_49 = {}
	local v_u_50 = {}
	local v_u_51 = false
	local v_u_52 = 0
	local v_u_53 = 1
	local v_u_54 = 0
	local v_u_55 = 0
	local v_u_56 = nil
	local v_u_57 = nil
	local v_u_58 = nil
	local v_u_59 = nil
	local v_u_60 = nil
	local v_u_61 = nil
	local v_u_62 = nil
	local v_u_63 = nil
	local function v_u_96(p64, p65, p66) -- name: make
		-- upvalues: (copy) v_u_11, (copy) v_u_7, (copy) v_u_12
		local v_u_67 = v_u_11.New(111, os.time())
		v_u_67.settings.auto = false
		v_u_67.settings.speed = 1
		v_u_67.teamSlot = 1
		v_u_67.teams[1] = p65
		for v68, v69 in ipairs(p65) do
			local v70 = v_u_67.heroes
			local v71 = {
				["level"] = 60,
				["grade"] = 0,
				["gear"] = nil,
				["xp"] = 0,
				["awake"] = nil,
				["bond"] = 1,
				["crest"] = "",
				["gear"] = {}
			}
			local v72 = 2 ^ (v68 - 1)
			v71.awake = bit32.btest(p66, v72)
			v70[v69] = v71
		end
		local v73 = v_u_7.Pick(p65, p64)
		assert(v73, "invalid team choice")
		local v_u_74 = v_u_12.new(v_u_67, {
			["mode"] = "dummy",
			["duration"] = 60
		}, Random.new(120))
		for _, v75 in ipairs(v_u_74.units) do
			v75.nextAt = 100
			v75.energy = 0
			v75.busy = 0
			if v75.side ~= 1 then
				continue
			end
			local v76 = v75.maxHp * (0.38 + 0.08 * v75.slot)
			v75.hp = math.floor(v76)
		end
		local v77 = v_u_74:Snapshot(0)
		local v_u_78 = {}
		local v_u_79 = 0
		local function v85(p80) -- name: advance
			-- upvalues: (copy) v_u_74, (copy) v_u_67, (ref) v_u_79, (copy) v_u_78
			local v81 = p80 * 20
			for _ = 1, math.ceil(v81) do
				v_u_74:Step(0.05, v_u_67)
				for _, v82 in ipairs(v_u_74.events) do
					if v_u_79 >= v82.seq then
						continue
					end
					v_u_79 = v82.seq
					if v82.kind ~= "team_start" and (v82.kind ~= "team_wind" and v82.kind ~= "team_contact") then
						continue
					end
					local v83 = v_u_78
					local v84 = table.clone
					table.insert(v83, v84(v82))
				end
			end
		end
		for _, v86 in ipairs(p64) do
			local v87 = v_u_7.ById[v86]
			for v88 = 1, 2 do
				local v89 = v_u_74:Find("H" .. table.find(p65, v87.members[v88]))
				v89.energy = 100
				local v90 = v_u_74:Special(v89)
				assert(v90, v86)
				v85(1.25)
			end
		end
		v85(3.2)
		local v91 = #v_u_78 > 0
		local v92 = p64[1]
		assert(v91, v92)
		local v93 = v_u_78[1].time - 0.52
		for _, v94 in ipairs(v_u_78) do
			local v95 = v94.time - v93
			v94.time = math.max(0.01, v95)
		end
		return {
			["packet"] = v77,
			["events"] = v_u_78,
			["duration"] = v_u_78[#v_u_78].time + 1.05,
			["keys"] = p65,
			["ids"] = p64
		}
	end
	local function v_u_99() -- name: ready
		-- upvalues: (copy) v_u_26, (copy) v_u_10, (copy) v_u_33, (copy) v_u_50
		if v_u_26.fx and not v_u_10.Loaded(v_u_33) then
			return false
		end
		for v97 in pairs(v_u_50) do
			if v97.Loaded(v_u_33) then
				continue
			end
			return false
		end
		for _, v98 in pairs(v_u_33.views) do
			if v98.image.Image == "" or v98.image.IsLoaded then
				continue
			end
			return false
		end
		return true
	end
	local function v_u_117(p100) -- name: prepare
		-- upvalues: (copy) v_u_9, (copy) v_u_33, (copy) v_u_49, (copy) v_u_50, (copy) v_u_10, (copy) v_u_6, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15, (copy) v_u_16, (copy) v_u_26
		v_u_9.Clear(v_u_33, p100.packet.units)
		for _, v101 in pairs(v_u_33.views) do
			v101.frame:Destroy()
			v101.shadow:Destroy()
			v101.healthFrame:Destroy()
		end
		local v102 = v_u_33.views
		table.clear(v102)
		local v103 = v_u_33.unitMap
		table.clear(v103)
		local v104 = v_u_49
		table.clear(v104)
		local v105 = v_u_50
		table.clear(v105)
		v_u_33.clock = 0
		v_u_33.packet = p100.packet
		v_u_10.Draw(v_u_33, false)
		for _, v106 in ipairs(p100.packet.units) do
			v_u_33.unitMap[v106.id] = v106
			local v107 = v106.side == 1
			local v108 = #p100.keys
			local v109 = v107 and (85 + (v106.slot - 1) * (v108 == 4 and 146 or 187) + (v108 == 2 and 60 or 0) or 810) or 810
			local v110 = v107 and (v106.slot % 2 == 0 and 292 or 272) or 284
			v_u_49[v106.id] = { v109, v110 }
			local v111 = v_u_33:Actor(v106)
			v111.x = v109
			v111.y = v110
			v111.healthFrame.Visible = false
			v111.shadow.Position = UDim2.fromOffset(v109, v110)
			v111.frame.Position = v111.shadow.Position
			local v112 = v111.frame
			local v113 = v110 / 10
			v112.ZIndex = math.floor(v113)
			local v114 = v106.key
			if v114 then
				v114 = v_u_6.Heroes[v114].ud1Passive
			end
			if not v114 then
				continue
			end
			v_u_50[v114 == 2 and v_u_13 or v114 == 3 and v_u_14 or (v114 <= 5 and v_u_15 or v_u_16)] = true
		end
		v_u_9.Prime(v_u_33, p100.packet.units)
		if v_u_26.fx then
			v_u_10.Prime(v_u_33)
		end
		for v115, v116 in pairs(v_u_33.views) do
			v_u_33:Sprite(v116, v_u_33.unitMap[v115], 0)
		end
		v_u_9.Draw(v_u_33, v_u_26.fx)
	end
	local function v_u_129(p118) -- name: render
		-- upvalues: (ref) v_u_52, (copy) v_u_33, (ref) v_u_53, (ref) v_u_56, (copy) v_u_46, (copy) v_u_6, (copy) v_u_49, (copy) v_u_10, (copy) v_u_9, (copy) v_u_26
		v_u_52 = p118
		v_u_33.clock = p118
		while v_u_53 <= #v_u_56.events and v_u_56.events[v_u_53].time <= p118 + 0.00001 do
			local v119 = v_u_56.events[v_u_53]
			v_u_53 = v_u_53 + 1
			v_u_33:Event(v119)
			if v119.kind ~= "team_wind" then
				continue
			end
			local v120 = v_u_33.unitMap[v119.a]
			local v121 = v_u_33.unitMap[v119.t]
			v_u_46.Text = v119.link .. "   /   " .. v_u_6.Heroes[v120.key].name .. "   >   " .. (v121.key and v_u_6.Heroes[v121.key].name or "TARGET")
			v_u_46.TextColor3 = v120.awake and Color3.fromRGB(255, 219, 108) or Color3.fromRGB(153, 236, 255)
		end
		for v122, v123 in pairs(v_u_33.views) do
			local v124 = v_u_49[v122]
			local v125, v126, v127, v128 = v_u_10.Pose(v_u_33, v_u_33.unitMap[v122], v124[1], v124[2], p118)
			v123.x = v126
			v123.y = v127
			v123.frame.Position = UDim2.fromOffset(v126, v127)
			v123.shadow.Position = v123.frame.Position
			v_u_33:Sprite(v123, v125, v128)
		end
		v_u_9.Draw(v_u_33, v_u_26.fx)
		v_u_10.Draw(v_u_33, v_u_26.fx)
	end
	local function v_u_152(p130, p131, p132, p133, p134, p135, p136) -- name: launch
		-- upvalues: (copy) v_u_7, (ref) v_u_54, (ref) v_u_51, (ref) v_u_57, (ref) v_u_58, (ref) v_u_59, (copy) v_u_26, (copy) v_u_27, (ref) v_u_60, (ref) v_u_62, (ref) v_u_63, (copy) v_u_46, (copy) v_u_47, (copy) v_u_45, (copy) v_u_48, (copy) v_u_6, (copy) v_u_44, (copy) v_u_42, (copy) v_u_96, (ref) v_u_56, (copy) v_u_117, (copy) v_u_99, (copy) v_u_2, (copy) v_u_17, (ref) v_u_52, (ref) v_u_53, (copy) v_u_10, (copy) v_u_33, (copy) v_u_129, (ref) v_u_61
		local v137 = v_u_7.ById[p130]
		local v138 = assert(v137, p130)
		v_u_54 = v_u_54 + 1
		local v139 = v_u_54
		v_u_51 = false
		v_u_57 = p130
		v_u_58 = p131 or 0
		v_u_59 = p132 or "solo"
		v_u_26.fx = p134 ~= false
		v_u_26.sfx = p135 ~= false
		v_u_27.b.speed = p133 or v_u_27.b.speed
		v_u_27.audio.muted = not v_u_26.sfx
		v_u_27.b.paused = false
		v_u_27.audio:Update(v_u_27.b.speed, false, v_u_26.sfxVolume)
		local v140 = v_u_60
		local v141 = v_u_27.b.speed
		v140.Text = tostring(v141) .. "X"
		v_u_62.Text = v_u_26.fx and "FX ON" or "FX OFF"
		v_u_63.Text = v_u_26.sfx and "SFX ON" or "MUTE"
		local v142 = table.clone(v138.members)
		local v143
		if v_u_59 == "solo" then
			v143 = { p130 }
		else
			v143 = v_u_59 == "pairs" and ({ "P02", "P11" } or { "T01" }) or { "T01" }
			v142 = {
				"sage",
				"enryu",
				"ud1_tide",
				"ud1_oscar"
			}
		end
		v_u_46.Text = ""
		v_u_47.Text = "LOADING"
		v_u_45.Text = table.concat(v143, " + ") .. "    " .. v_u_7.ById[v143[1]].name
		if #v143 > 1 then
			v_u_45.Text = v_u_45.Text .. " + " .. v_u_7.ById[v143[2]].name
		end
		for v144, v145 in ipairs(v_u_48) do
			v145.Visible = v142[v144] ~= nil
			if not v142[v144] then
				continue
			end
			local v146 = v_u_58
			local v147 = 2 ^ (v144 - 1)
			local v148 = bit32.btest(v146, v147)
			v145.Text = v_u_6.Heroes[v142[v144]].name .. "  " .. (v148 and "AWK" or "BASE")
			v145.TextSize = #v145.Text > 19 and 11 or 13
			v145.BackgroundColor3 = v148 and v_u_44 or v_u_42
			v145.Position = UDim2.fromOffset(484 - #v142 * 116 + (v144 - 1) * 232, 339)
		end
		local v149 = v_u_96(v143, v142, v_u_58)
		v_u_56 = v149
		v_u_117(v149)
		local v150 = os.clock() + 15
		if not v_u_99() and os.clock() < v150 then
			v_u_2.Heartbeat:Wait()
			if v_u_17.Parent and v139 == v_u_54 then
				continue
			end
			return false
		end
		if not v_u_99() then
			v_u_47.Text = "ASSET NOT READY"
			return false
		end
		v_u_47.Text = v_u_59 == "pairs" and "ACTIVE   P02 + P11      /      REPLACES   T01" or (v_u_59 == "trio" and "ACTIVE   T01 + FREE SLOT      /      REPLACES   P02 + P11" or "TITLE = LIST     /     HUNTER = BASE OR AWAKE")
		local v151 = p136 ~= false
		v_u_52 = 0
		v_u_53 = 1
		v_u_51 = v151
		v_u_10.Draw(v_u_33, false)
		v_u_46.Text = ""
		v_u_129(0)
		v_u_61.Text = v151 and "PAUSE" or "RUN"
		return true
	end
	local v_u_153 = Instance.new("ScrollingFrame")
	v_u_153.Name = "TeamArts"
	v_u_153.BackgroundColor3 = Color3.fromRGB(7, 15, 36)
	v_u_153.BorderSizePixel = 2
	v_u_153.Size = UDim2.fromOffset(916, 355)
	v_u_153.Position = UDim2.fromOffset(26, 53)
	v_u_153.ScrollBarThickness = 10
	v_u_153.ScrollBarImageColor3 = Color3.fromRGB(100, 205, 228)
	local v154 = UDim2.fromOffset
	local v155 = #v_u_7.List / 2
	v_u_153.CanvasSize = v154(0, math.ceil(v155) * 60 + 10)
	v_u_153.ZIndex = 89
	v_u_153.Visible = false
	v_u_153.Parent = v_u_19
	local function v_u_160(p156) -- name: show
		-- upvalues: (copy) v_u_153, (ref) v_u_51, (ref) v_u_61, (copy) v_u_27, (copy) v_u_26, (copy) v_u_7, (ref) v_u_57
		v_u_153.Visible = p156
		if p156 then
			v_u_51 = false
			v_u_61.Text = "RUN"
			v_u_27.b.paused = true
			v_u_27.audio:Update(v_u_27.b.speed, true, v_u_26.sfxVolume)
			local v157 = v_u_153
			local v158 = Vector2.new
			local v159 = ((table.find(v_u_7.List, v_u_7.ById[v_u_57]) or 1) - 1) / 2
			v157.CanvasPosition = v158(0, math.floor(v159) * 60)
		else
			v_u_27.b.paused = false
			v_u_51 = true
			v_u_61.Text = "PAUSE"
			v_u_27.audio:Update(v_u_27.b.speed, false, v_u_26.sfxVolume)
		end
	end
	v_u_45.Activated:Connect(function()
		-- upvalues: (copy) v_u_160, (copy) v_u_153
		v_u_160(not v_u_153.Visible)
	end)
	local v_u_161 = v_u_51
	local v_u_162 = v_u_63
	local v_u_163 = v_u_52
	local v_u_164 = v_u_56
	local v_u_165 = v_u_62
	local v_u_166 = v_u_53
	local v_u_167 = v_u_61
	local v_u_168 = v_u_54
	local v_u_169 = v_u_59
	local v_u_170 = v_u_57
	local v_u_171 = v_u_60
	local v_u_172 = v_u_58
	for v173, v_u_174 in ipairs(v_u_7.List) do
		local v175 = {}
		local function v176() -- name: choose
			-- upvalues: (copy) v_u_153, (copy) v_u_152, (copy) v_u_174, (ref) v_u_172, (copy) v_u_26
			v_u_153.Visible = false
			v_u_152(v_u_174.id, v_u_172, "solo", nil, v_u_26.fx, v_u_26.sfx)
		end
		for _, v177 in ipairs(v_u_174.members) do
			local v178 = v_u_6.Heroes[v177].shortName or v_u_6.Heroes[v177].name
			table.insert(v175, v178)
		end
		local v179 = v_u_174.id .. "   " .. v_u_174.name
		local v180 = 9 + (v173 - 1) % 2 * 448
		local v181 = (v173 - 1) / 2
		local v182 = v41(v179, v180, math.floor(v181) * 60 + 9, 438, #v_u_174.members == 3 and v_u_44 and v_u_44 or v_u_42, v176)
		v182.Parent = v_u_153
		v182.Size = UDim2.fromOffset(438, 50)
		v182.ZIndex = 90
		v182.TextSize = 13
		v182.Text = v182.Text .. "\n" .. table.concat(v175, " / ")
		v182.TextScaled = true
		local v183 = Instance.new("UITextSizeConstraint")
		v183.MaxTextSize = 14
		v183.Parent = v182
	end
	v41("<", 18, 8, 96, v43, function()
		-- upvalues: (copy) v_u_7, (ref) v_u_170, (copy) v_u_153, (copy) v_u_152, (ref) v_u_172, (copy) v_u_26
		local v184 = table.find(v_u_7.List, v_u_7.ById[v_u_170]) or 1
		v_u_153.Visible = false
		v_u_152(v_u_7.List[(v184 + -1 - 1) % #v_u_7.List + 1].id, v_u_172, "solo", nil, v_u_26.fx, v_u_26.sfx)
	end)
	v41(">", 700, 8, 94, v43, function()
		-- upvalues: (copy) v_u_7, (ref) v_u_170, (copy) v_u_153, (copy) v_u_152, (ref) v_u_172, (copy) v_u_26
		local v185 = table.find(v_u_7.List, v_u_7.ById[v_u_170]) or 1
		v_u_153.Visible = false
		v_u_152(v_u_7.List[(v185 + 1 - 1) % #v_u_7.List + 1].id, v_u_172, "solo", nil, v_u_26.fx, v_u_26.sfx)
	end)
	v_u_60 = v41("1X", 804, 8, 75, v_u_42, function()
		-- upvalues: (copy) v_u_27, (ref) v_u_171
		v_u_27.b.speed = v_u_27.b.speed % 3 + 1
		v_u_171.Text = v_u_27.b.speed .. "X"
	end)
	v41("X", 891, 8, 59, Color3.fromRGB(186, 45, 78), function()
		-- upvalues: (copy) v_u_17
		v_u_17:Destroy()
	end)
	for v_u_186 = 1, 4 do
		v_u_48[v_u_186] = v41("FORM" .. v_u_186, 18, 339, 224, v_u_42, function()
			-- upvalues: (copy) v_u_152, (ref) v_u_170, (ref) v_u_172, (copy) v_u_186, (ref) v_u_169, (copy) v_u_26
			local v187 = v_u_152
			local v188 = v_u_170
			local v189 = v_u_172
			local v190 = 2 ^ (v_u_186 - 1)
			v187(v188, bit32.bxor(v189, v190), v_u_169, nil, v_u_26.fx, v_u_26.sfx)
		end)
	end
	v41("BASE", 18, 385, 106, v_u_42, function()
		-- upvalues: (copy) v_u_152, (ref) v_u_170, (ref) v_u_169, (copy) v_u_26
		v_u_152(v_u_170, 0, v_u_169, nil, v_u_26.fx, v_u_26.sfx)
	end)
	v41("AWAKE", 133, 385, 117, v_u_44, function()
		-- upvalues: (copy) v_u_152, (ref) v_u_170, (ref) v_u_169, (copy) v_u_26
		v_u_152(v_u_170, 15, v_u_169, nil, v_u_26.fx, v_u_26.sfx)
	end)
	v41("2 + 2", 260, 385, 111, v43, function()
		-- upvalues: (copy) v_u_152, (ref) v_u_172, (copy) v_u_26
		v_u_152("P02", v_u_172, "pairs", nil, v_u_26.fx, v_u_26.sfx)
	end)
	v41("3 + 1", 381, 385, 111, v43, function()
		-- upvalues: (copy) v_u_152, (ref) v_u_172, (copy) v_u_26
		v_u_152("T01", v_u_172, "trio", nil, v_u_26.fx, v_u_26.sfx)
	end)
	v_u_62 = v41("FX ON", 502, 385, 121, v_u_42, function()
		-- upvalues: (copy) v_u_26, (ref) v_u_165, (ref) v_u_164, (copy) v_u_129, (ref) v_u_163
		v_u_26.fx = not v_u_26.fx
		v_u_165.Text = v_u_26.fx and "FX ON" or "FX OFF"
		if v_u_164 then
			v_u_129(v_u_163)
		end
	end)
	v_u_63 = v41("SFX ON", 633, 385, 127, v_u_42, function()
		-- upvalues: (copy) v_u_26, (copy) v_u_27, (ref) v_u_162, (ref) v_u_161
		v_u_26.sfx = not v_u_26.sfx
		v_u_27.audio.muted = not v_u_26.sfx
		v_u_162.Text = v_u_26.sfx and "SFX ON" or "MUTE"
		v_u_27.audio:Update(v_u_27.b.speed, not v_u_161, v_u_26.sfxVolume)
	end)
	v_u_61 = v41("PAUSE", 770, 385, 180, v43, function()
		-- upvalues: (ref) v_u_164, (ref) v_u_161, (ref) v_u_167, (copy) v_u_27, (copy) v_u_26
		if v_u_164 then
			v_u_161 = not v_u_161
			v_u_167.Text = v_u_161 and "PAUSE" or "RUN"
			v_u_27.b.paused = not v_u_161
			v_u_27.audio:Update(v_u_27.b.speed, v_u_27.b.paused, v_u_26.sfxVolume)
		end
	end)
	local function v_u_197() -- name: info
		-- upvalues: (copy) v_u_33, (copy) v_u_27, (ref) v_u_170, (ref) v_u_172, (copy) v_u_47, (copy) v_u_99, (ref) v_u_163, (copy) v_u_17, (ref) v_u_164, (ref) v_u_161
		local v191 = v_u_33.teamPixels
		local v192 = 0
		local v193 = 0
		for _, v194 in ipairs(v_u_27.audio.trackVoices) do
			if v194.IsReady then
				v192 = v192 + 1
			end
			if not v194.IsPlaying then
				continue
			end
			v193 = v193 + 1
		end
		local v195 = {
			["selected"] = v_u_170,
			["mask"] = v_u_172,
			["status"] = v_u_47.Text,
			["ready"] = v_u_99(),
			["at"] = v_u_163
		}
		local v196 = v_u_17.AbsoluteSize
		v195.screen = tostring(v196)
		v195.soundReady = v192
		v195.playing = v193
		v195.plays = v191 and (v191.plays or 0) or 0
		v195.contacts = v191 and (v191.contacts or 0) or 0
		v195.pool = v191 and (#v191.pool or 0) or 0
		v195.visible = v191 and (#v191.list or 0) or 0
		v195.overflow = v191 and (v191.over or 0) or 0
		v195.maxBits = v191 and v191.maxBits or 0
		v195.duration = v_u_164 and v_u_164.duration or 0
		v195.active = v_u_161
		return v195
	end
	local v198 = Instance.new("BindableFunction")
	v198.Name = "Step"
	v198.Parent = v_u_17
	function v198.OnInvoke(p199, ...)
		-- upvalues: (copy) v_u_152, (ref) v_u_163, (ref) v_u_166, (ref) v_u_161, (copy) v_u_10, (copy) v_u_33, (copy) v_u_46, (copy) v_u_129, (ref) v_u_61, (copy) v_u_160, (copy) v_u_17, (copy) v_u_197
		if p199 == "start" then
			v_u_152(...)
		elseif p199 == "at" then
			local v200 = ...
			if v200 < v_u_163 then
				v_u_163 = 0
				v_u_166 = 1
				v_u_161 = false
				v_u_10.Draw(v_u_33, false)
				v_u_46.Text = ""
				v_u_129(0)
				v_u_61.Text = "RUN"
			end
			v_u_161 = false
			v_u_61.Text = "RUN"
			v_u_129(v200)
		else
			if p199 == "frame" then
				v_u_161 = false
				v_u_129(...)
				return true
			end
			if p199 == "restart" then
				v_u_163 = 0
				v_u_166 = 1
				v_u_161 = false
				v_u_10.Draw(v_u_33, false)
				v_u_46.Text = ""
				v_u_129(0)
				v_u_61.Text = "RUN"
			elseif p199 == "picker" then
				v_u_160(...)
			elseif p199 == "close" then
				v_u_17:Destroy()
				return true
			end
		end
		return v_u_197()
	end
	local v_u_202 = v_u_2.RenderStepped:Connect(function(p201)
		-- upvalues: (ref) v_u_161, (ref) v_u_164, (ref) v_u_55, (copy) v_u_27, (copy) v_u_26, (ref) v_u_163, (ref) v_u_166, (copy) v_u_10, (copy) v_u_33, (copy) v_u_46, (copy) v_u_129, (ref) v_u_61
		if v_u_161 and v_u_164 then
			v_u_55 = v_u_55 + p201
			if v_u_55 > 0.12 then
				v_u_55 = 0
				v_u_27.audio:Update(v_u_27.b.speed, false, v_u_26.sfxVolume)
			end
			if v_u_163 >= v_u_164.duration then
				v_u_163 = 0
				v_u_166 = 1
				v_u_161 = true
				v_u_10.Draw(v_u_33, false)
				v_u_46.Text = ""
				v_u_129(0)
				v_u_61.Text = "PAUSE"
			else
				v_u_129(v_u_163 + math.min(0.1, p201) * v_u_27.b.speed)
			end
		else
			return
		end
	end)
	v_u_17.Destroying:Once(function()
		-- upvalues: (ref) v_u_161, (ref) v_u_168, (copy) v_u_202, (copy) v_u_10, (copy) v_u_33, (copy) v_u_9, (copy) v_u_27, (copy) v_u_5
		v_u_161 = false
		v_u_168 = v_u_168 + 1
		v_u_202:Disconnect()
		v_u_10.Clear(v_u_33)
		v_u_9.Clear(v_u_33)
		v_u_27.audio:Destroy()
		v_u_5:Destroy()
	end)
	task.spawn(v_u_152, p1 or "P02", 0, "solo", 1, true, true)
	return v_u_17
end
-- Path : ReplicatedStorage.ManhwaPixel.UD1V01Preview
return function(p1)
	local v_u_2 = game:GetService("RunService")
	local v3 = v_u_2:IsStudio()
	if v3 then
		v3 = v_u_2:IsClient()
	end
	assert(v3, "Run in Studio Play / Client")
	local v4 = game.Players.LocalPlayer.PlayerGui
	if v4:FindFirstChild("UD1PixelQA") then
		v4.UD1PixelQA:Destroy()
	end
	local v_u_5 = game.ReplicatedStorage.ManhwaPixel:Clone()
	local v6 = require(v_u_5.GameData)
	local v_u_7 = require(v_u_5.UD1Roster)
	for v8 = 11, 21 do
		local v9 = v_u_7[v8]
		local v10 = v9.base.key
		v6.Heroes[v10] = v6.DeepCopy(v9.base)
		v6.AwakenedKits[v10] = v6.DeepCopy(v9.awake)
	end
	local v_u_11 = require(v_u_5.Progression)
	local v_u_12 = require(v_u_5.BattleEngine)
	local v13 = require(v_u_5.CombatView)
	local v_u_14 = require(v_u_5.UD1Mythic)
	local v_u_15 = require(v_u_5.UD1Art)
	local v_u_16 = Instance.new("ScreenGui")
	v_u_16.Name = "UD1PixelQA"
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
	local v_u_43 = v40("", 194, 46, 580, v_u_41)
	v_u_43.TextSize = 14
	v_u_43.BackgroundTransparency = 1
	v_u_43.BorderSizePixel = 0
	local v_u_44 = {}
	local v_u_45 = nil
	local v46 = tonumber(p1) or 11
	local v47 = math.floor(v46)
	local v_u_48 = math.clamp(v47, 11, 21)
	local v_u_49 = false
	local v_u_50 = 0
	local v_u_51 = 0
	local v_u_52 = 0
	local v_u_53 = {}
	local v_u_54 = nil
	local v_u_55 = nil
	local v_u_56 = nil
	local v_u_57 = nil
	local v_u_58 = nil
	local function v_u_79(p59, p60) -- name: prepare
		-- upvalues: (copy) v_u_53, (copy) v_u_11, (copy) v_u_7, (copy) v_u_12, (copy) v_u_5
		local v61 = p59 * 10 + p60
		if v_u_53[v61] then
			return v_u_53[v61]
		end
		local v62 = v_u_11.New(111, os.time())
		v62.settings.auto = false
		v62.settings.speed = 1
		local v63 = { v_u_7[p59].base.key }
		if p59 == 14 or (p59 == 11 or (p59 == 18 or p59 == 12 and p60 % 2 == 1)) then
			table.insert(v63, "karaka")
		end
		v62.teams[1] = v63
		for v64, v65 in v63 do
			local v66 = v62.heroes
			local v67 = {
				["level"] = 60,
				["grade"] = 0,
				["gear"] = nil,
				["xp"] = 0,
				["awake"] = nil,
				["gear"] = {}
			}
			local v68
			if v64 == 1 then
				v68 = p60 > 2
			else
				v68 = false
			end
			v67.awake = v68
			v66[v65] = v67
		end
		local v69 = v_u_12.new(v62, {
			["mode"] = "dummy",
			["duration"] = 60
		}, Random.new(120))
		local v70 = v69:Find("H1")
		for _, v71 in v69.units do
			v71.nextAt = 100
			v71.busy = 0
			v71.energy = 0
		end
		if p59 == 14 or (p59 == 11 or (p59 == 18 or p59 == 12 and p60 % 2 == 1)) then
			local v72 = v69:Find("H2")
			v72.hp = v72.hp * 0.35
		end
		if p60 ~= 5 then
			if p60 % 2 == 0 then
				v70.energy = 100
				assert(v69:Special(v70))
			else
				v70.attackCount = 2
				v69:Normal(v70)
				v70.nextAt = 100
			end
		end
		local v73 = v69:Snapshot(0)
		local v74 = p60 == 5 and 4 or require(v_u_5["UD1V01_" .. p59]).Motion[p60].duration
		local v75 = v74 * 20
		for _ = 1, math.ceil(v75) do
			v69:Step(0.05, v62)
		end
		local v76 = {}
		for _, v77 in v69:Snapshot(0).events do
			if v77.a ~= "H1" or v77.kind ~= "ud1_contact" and (v77.kind ~= "ud1_skill" and (v77.kind ~= "ud1_relay" and v77.kind ~= "special")) then
				continue
			end
			table.insert(v76, v77)
		end
		local v78 = {
			["events"] = v76,
			["packet"] = v73,
			["duration"] = v74
		}
		v_u_53[v61] = v78
		return v78
	end
	local function v_u_96(p80, p81, p82) -- name: place
		-- upvalues: (ref) v_u_58, (copy) v_u_15, (copy) v_u_32, (ref) v_u_55, (ref) v_u_54, (copy) v_u_14
		if v_u_58 ~= p80 then
			v_u_15.Clear(v_u_32, p81.packet.units)
			for _, v83 in v_u_32.views do
				v83.frame:Destroy()
				v83.healthFrame:Destroy()
				v83.shadow:Destroy()
			end
			local v84 = v_u_32.views
			table.clear(v84)
		end
		v_u_58 = p80
		local v85 = v_u_32.unitMap
		table.clear(v85)
		v_u_32.packet = p81.packet
		for _, v86 in p81.packet.units do
			if v86.id ~= "H1" and (v86.side ~= 2 or (p80 == 11 or (p80 == 14 or (p80 == 18 or p80 == 12 and #p81.packet.units ~= 2)))) and (v86.id ~= "H2" or p80 ~= 14) then
				continue
			end
			local v87 = table.clone(v86)
			local v88 = v87.id == "H1" and ({ p80 == 16 and 298 or 264, 321 } or { 674, 321 }) or { 674, 321 }
			if p82 then
				v87.side = 3 - v87.side
			end
			v_u_32.unitMap[v87.id] = v87
			local v89 = v_u_32.views[v87.id]
			if v89 then
				v89.data = v87
			end
			if not v89 then
				v89 = v_u_32:Actor(v87)
				v_u_32.views[v87.id] = v89
			end
			local v90 = p82 and 968 - v88[1] or v88[1]
			local v91 = v88[2]
			v89.x = v90
			v89.y = v91
			v89.frame.Position = UDim2.fromOffset(v90, v91)
			v89.shadow.Position = v89.frame.Position
			v89.healthFrame.Visible = false
		end
		for v92, v93 in v_u_32.views do
			if v_u_32.unitMap[v92] then
				continue
			end
			v93.frame:Destroy()
			v93.healthFrame:Destroy()
			v93.shadow:Destroy()
			v_u_32.views[v92] = nil
		end
		v_u_55 = v_u_32.unitMap.H1
		v_u_54 = v_u_32.views.H1
		v_u_15.Prime(v_u_32, p81.packet.units)
		v_u_14.ResetPreview(v_u_32)
		for v94, v95 in v_u_32.unitMap do
			if v94 == "H1" then
				continue
			end
			v_u_32:Sprite(v_u_32.views[v94], v95, 0)
		end
	end
	local function v_u_98(p97) -- name: render
		-- upvalues: (ref) v_u_50, (copy) v_u_32, (ref) v_u_57, (ref) v_u_56, (ref) v_u_55, (ref) v_u_54, (copy) v_u_15, (copy) v_u_25
		v_u_50 = p97
		v_u_32.clock = p97
		while v_u_57 <= #v_u_56.events and v_u_56.events[v_u_57].time <= p97 + 0.00001 do
			v_u_32:Event(v_u_56.events[v_u_57])
			v_u_57 = v_u_57 + 1
		end
		if v_u_56.duration <= p97 then
			v_u_55.pose = "idle"
		end
		v_u_32:Sprite(v_u_54, v_u_55, p97)
		v_u_15.Draw(v_u_32, v_u_25.fx)
	end
	local v_u_99 = {}
	local v_u_100 = {
		"MIRIA",
		"RYDER",
		"SEO JUNHO",
		"KAI",
		"JIYOUNG",
		"ILPYO",
		"GINA",
		"YERIM",
		"JIHYE",
		"GILYOUNG",
		"WOO JINCHUL"
	}
	local v_u_101 = 11
	local function v_u_121(p102, p103, p104, p105, p106, p107) -- name: start
		-- upvalues: (ref) v_u_52, (ref) v_u_49, (ref) v_u_51, (ref) v_u_48, (ref) v_u_50, (copy) v_u_32, (copy) v_u_25, (copy) v_u_26, (ref) v_u_45, (ref) v_u_56, (copy) v_u_79, (ref) v_u_57, (copy) v_u_96, (ref) v_u_101, (copy) v_u_44, (copy) v_u_100, (copy) v_u_41, (copy) v_u_99, (copy) v_u_14, (copy) v_u_42, (copy) v_u_43, (copy) v_u_2, (copy) v_u_16, (copy) v_u_7, (ref) v_u_55, (copy) v_u_98
		v_u_52 = v_u_52 + 1
		local v108 = v_u_52
		v_u_49 = false
		v_u_51 = p103
		v_u_48 = p102
		v_u_50 = 0
		v_u_32.clock = 0
		v_u_25.fx = p105 ~= false
		v_u_25.sfx = p106 ~= false
		v_u_26.b.speed = p107 or (v_u_26.b.speed or 1)
		v_u_26.b.paused = false
		local v109 = v_u_45
		local v110 = v_u_26.b.speed
		v109.Text = tostring(v110) .. "X"
		v_u_56 = v_u_79(p102, p103)
		v_u_57 = 1
		v_u_96(p102, v_u_56, p104)
		local v111 = Color3.fromRGB(11, 124, 135)
		local v112 = (p102 - 11) / 5
		v_u_101 = math.floor(v112) * 5 + 11
		for v113, v114 in v_u_44 do
			local v115 = v113 + v_u_101 - 1
			v114.Visible = v115 <= 21
			v114.Text = v_u_100[v115 - 10] or ""
			v114.BackgroundColor3 = p102 == v115 and v111 and v111 or v_u_41
		end
		for v116, v117 in v_u_99 do
			v117.BackgroundColor3 = p103 == v116 and v111 and v111 or v_u_41
		end
		if not v_u_14.Loaded(v_u_32) then
			v_u_42.Text = "LOADING"
			v_u_43.Text = ""
			local v118 = os.clock() + 18
			v_u_2.Heartbeat:Wait()
			if v108 ~= v_u_52 or not v_u_16.Parent then
				return false
			end
			if not v_u_14.Loaded(v_u_32) and v118 >= os.clock() then
				continue
			end
			if not v_u_14.Loaded(v_u_32) then
				v_u_42.Text = "CHECK ASSET ACCESS"
				return false
			end
		end
		local v119 = v_u_7[p102]
		local v120 = v_u_55.awake and v119.awake or v119.base
		v_u_42.Text = p103 == 5 or p103 % 2 == 0 and v120.special or v120.attackName
		v_u_43.Text = v119.base.name .. "    /    " .. (v_u_55.awake and "AWAKE" or "NORMAL") .. "    /    " .. (p103 == 5 and "IDLE" or (p103 % 2 == 0 and "ULTIMATE" or "SKILL"))
		v_u_98(0)
		v_u_49 = true
		return true
	end
	local function v_u_140() -- name: check
		-- upvalues: (copy) v_u_32, (ref) v_u_54, (ref) v_u_48, (ref) v_u_50, (ref) v_u_51, (ref) v_u_49, (copy) v_u_14, (copy) v_u_16, (copy) v_u_42
		local v122 = v_u_32.ud1Mythic
		local v123 = v122.voices.H1
		local v124 = v_u_54.image:FindFirstChild("UD1Preview")
		local v125 = 0
		local v126 = 0
		for _, v127 in v122.batches do
			for _, v128 in v127.groups do
				for v129 = 1, v128.prev do
					v125 = v125 + 1
					if v128[v129].o.IsLoaded then
						continue
					end
					v126 = v126 + 1
				end
			end
		end
		local v130 = {
			["char"] = v_u_48,
			["time"] = v_u_50,
			["idx"] = v_u_51,
			["active"] = v_u_49,
			["casting"] = v122.casts.H1 ~= nil,
			["resident"] = v_u_14.Loaded(v_u_32),
			["missing"] = v126,
			["live"] = v125,
			["body"] = v124 and {
				v124.IsLoaded,
				v124.Visible,
				v124.ImageRectSize.X,
				v124.ImageTransparency
			} or false
		}
		local v131
		if v123 then
			local v132 = {}
			local v133 = v123.IsReady
			local v134 = v123.IsPlaying
			local v135 = v123.TimeLength
			local v136 = v123.TimePosition
			local v137 = v123.PlaybackSpeed
			local v138 = v123.PlaybackRegion
			__set_list(v132, 1, {v133, v134, v135, v136, v137, (tostring(v138))})
			v131 = v132 or false
		else
			v131 = false
		end
		v130.voice = v131
		local v139 = v_u_16.AbsoluteSize
		v130.size = tostring(v139)
		v130.allocated = #v_u_32.effects:GetChildren() + #v_u_32.ground:GetChildren()
		v130.title = v_u_42.Text
		return v130
	end
	local function v_u_151(p141) -- name: stats
		table.sort(p141)
		local v142 = 0
		for _, v143 in p141 do
			if v143 <= 33.33 then
				continue
			end
			v142 = v142 + 1
		end
		local v144 = {}
		local v145 = #p141 * 0.5
		local v146 = (p141[math.ceil(v145)] or 0) * 100
		v144.median = math.round(v146) / 100
		local v147 = #p141 * 0.95
		local v148 = (p141[math.ceil(v147)] or 0) * 100
		v144.p95 = math.round(v148) / 100
		local v149 = #p141 * 1
		local v150 = (p141[math.ceil(v149)] or 0) * 100
		v144.peak = math.round(v150) / 100
		v144.over33 = v142
		return v144
	end
	local function v_u_191(p152, p153) -- name: profile
		-- upvalues: (copy) v_u_121, (ref) v_u_49, (copy) v_u_32, (ref) v_u_56, (copy) v_u_2, (copy) v_u_16, (copy) v_u_98, (ref) v_u_54, (ref) v_u_57, (copy) v_u_151
		local v154 = {}
		local v155 = {}
		local v156 = 0
		local v157 = 0
		local v158 = 0
		local v159 = 0
		local v160 = {}
		for v161 = 1, 5 do
			local v162 = os.clock()
			local v163 = v_u_121(p152, v161, false, true, true, p153)
			local v164 = "load failed " .. p152
			assert(v163, v164)
			local v165 = (os.clock() - v162) * 1000
			local v166 = math.round(v165)
			v_u_49 = false
			local v167 = v_u_32.ud1Mythic
			local v168 = v167.voices.H1
			v167.missing = 0
			local v169 = 0
			local v170 = 0
			local v171 = 0
			local v172 = 0
			local v173 = 0
			local v174 = 0
			local v175 = v167.growth or 0
			local v176
			if v161 == 5 then
				v176 = 1.6
			else
				v176 = v_u_56.duration
			end
			local v177 = v_u_2.RenderStepped:Wait()
			local v178 = v_u_16.Parent
			assert(v178, "viewer closed")
			local v179 = v177 * 1000
			table.insert(v154, v179)
			if v177 > 0.03333 then
				v173 = v173 + 1
			end
			local v180 = v177 * 1000
			v174 = math.max(v174, v180)
			local v181 = os.clock()
			v_u_98(v169)
			local v182 = (os.clock() - v181) * 1000
			table.insert(v155, v182)
			local v183 = v_u_54.image:FindFirstChild("UD1Preview")
			if not (v183 and (v183.IsLoaded and v183.Visible)) then
				v156 = v156 + 1
			end
			if v168 and v168.IsPlaying then
				v170 = v170 + 1
				local v184 = v168.TimePosition
				v172 = math.max(v184, v172)
			end
			if v161 == 5 and v167.active < 2 then
				v156 = v156 + 1
			end
			local v185 = v167.active or 0
			v171 = math.max(v171, v185)
			v169 = v169 + v177 * p153
			if v176 > v169 then
				continue
			end
			v_u_98(v176)
			v157 = v157 + ((v167.growth or 0) - v175)
			v158 = v158 + v167.missing
			v159 = math.max(v159, v171)
			local v186 = {
				["i"] = v161,
				["spikes"] = v173
			}
			local v187 = v174 * 100
			v186.dtPeak = math.round(v187) / 100
			v186.delay = v166
			v186.voice = v170
			local v188 = v172 * 100
			v186.position = math.round(v188) / 100
			v186.peak = v171
			v186.events = v_u_57 - 1
			v186.unready = v167.missing
			table.insert(v160, v186)
		end
		v_u_49 = true
		local v189 = {
			["id"] = p152,
			["n"] = #v154,
			["rate"] = p153,
			["dt"] = v_u_151(v154),
			["cpu"] = v_u_151(v155),
			["missing"] = v158,
			["gaps"] = v156,
			["growth"] = v157,
			["peak"] = v159,
			["clips"] = v160
		}
		local v190 = v_u_16.AbsoluteSize
		v189.screen = tostring(v190)
		return v189
	end
	local v192 = Instance.new("BindableFunction")
	v192.Name = "Step"
	v192.Parent = v_u_16
	function v192.OnInvoke(p193, ...)
		-- upvalues: (copy) v_u_121, (copy) v_u_191, (copy) v_u_79, (ref) v_u_49, (copy) v_u_98, (copy) v_u_26, (copy) v_u_25, (ref) v_u_50, (ref) v_u_55, (ref) v_u_52, (copy) v_u_15, (copy) v_u_32, (copy) v_u_16, (copy) v_u_140
		if p193 == "start" then
			local v194 = v_u_121(...)
			assert(v194, "asset not ready")
		else
			if p193 == "profile" then
				return v_u_191(...)
			end
			if p193 == "events" then
				return v_u_79(...).events
			end
			if p193 == "at" then
				v_u_49 = false
				v_u_98(...)
			elseif p193 == "shot" then
				local v195, v196, v197, v198 = ...
				local v199 = v_u_121(v195, v196, v198, true, false, 1)
				assert(v199)
				v_u_49 = false
				v_u_26.b.paused = true
				v_u_98(v197)
			elseif p193 == "mute" then
				v_u_25.sfx = false
				v_u_98(v_u_50)
			elseif p193 == "pause" then
				v_u_26.b.paused = true
				v_u_49 = false
				v_u_98(v_u_50)
			elseif p193 == "resume" then
				v_u_26.b.paused = false
				v_u_49 = true
				v_u_98(v_u_50)
			elseif p193 == "die" then
				v_u_55.hp = 0
				v_u_49 = false
				v_u_98(v_u_50)
			elseif p193 == "off" then
				v_u_25.fx = false
				v_u_98(v_u_50)
			else
				if p193 == "clear" then
					v_u_52 = v_u_52 + 1
					v_u_49 = false
					v_u_15.Clear(v_u_32)
					return #v_u_32.effects:GetChildren()
				end
				if p193 == "close" then
					v_u_16:Destroy()
					return true
				end
			end
		end
		return v_u_140()
	end
	local v_u_200 = v_u_52
	local v_u_201 = v_u_50
	local v_u_202 = v_u_49
	local v_u_203 = v_u_48
	local v_u_204 = v_u_45
	local v_u_205 = v_u_51
	local v_u_206 = v_u_101
	for v_u_207 = 1, 5 do
		v_u_44[v_u_207] = v40(v_u_100[v_u_207], (v_u_207 - 1) * 160 + 88, 343, 151, v_u_41, function()
			-- upvalues: (ref) v_u_206, (copy) v_u_207, (copy) v_u_121
			if v_u_206 + v_u_207 - 1 <= 21 then
				v_u_121(v_u_206 + v_u_207 - 1, 1)
			end
		end)
	end
	v40("<", 24, 343, 54, v_u_41, function()
		-- upvalues: (ref) v_u_206, (copy) v_u_121, (ref) v_u_205
		local v208 = v_u_206 + -5
		v_u_121(v208 > 21 and 11 or (v208 < 11 and 21 or v208), v_u_205 == 0 and 1 or v_u_205)
	end)
	v40(">", 890, 343, 54, v_u_41, function()
		-- upvalues: (ref) v_u_206, (copy) v_u_121, (ref) v_u_205
		local v209 = v_u_206 + 5
		v_u_121(v209 > 21 and 11 or (v209 < 11 and 21 or v209), v_u_205 == 0 and 1 or v_u_205)
	end)
	v_u_45 = v40("1X", 24, 9, 104, v_u_41, function()
		-- upvalues: (copy) v_u_26, (ref) v_u_204
		v_u_26.b.speed = v_u_26.b.speed == 3 and 1 or 3
		local v210 = v_u_204
		local v211 = v_u_26.b.speed
		v210.Text = tostring(v211) .. "X"
	end)
	v40("X", 840, 9, 104, Color3.fromRGB(171, 32, 68), function()
		-- upvalues: (copy) v_u_16
		v_u_16:Destroy()
	end)
	for v_u_212, v213 in ipairs({
		"BASE SKILL",
		"BASE ULT",
		"AWAKE SKILL",
		"AWAKE ULT",
		"AURA"
	}) do
		v_u_99[v_u_212] = v40(v213, 24 + (v_u_212 - 1) * 186, 386, 176, v_u_41, function()
			-- upvalues: (copy) v_u_121, (ref) v_u_203, (copy) v_u_212
			v_u_121(v_u_203, v_u_212)
		end)
	end
	local v_u_215 = v_u_2.RenderStepped:Connect(function(p214)
		-- upvalues: (ref) v_u_202, (copy) v_u_26, (copy) v_u_98, (ref) v_u_201
		if v_u_202 and not v_u_26.b.paused then
			v_u_98(v_u_201 + math.min(p214, 0.1) * v_u_26.b.speed)
		end
	end)
	v_u_16.Destroying:Once(function()
		-- upvalues: (ref) v_u_200, (ref) v_u_202, (copy) v_u_215, (copy) v_u_15, (copy) v_u_32, (copy) v_u_26, (copy) v_u_5
		v_u_200 = v_u_200 + 1
		v_u_202 = false
		v_u_215:Disconnect()
		v_u_15.Clear(v_u_32)
		v_u_26.audio:Destroy()
		v_u_5:Destroy()
	end)
	task.spawn(v_u_121, v_u_203, 1)
	return v_u_16
end
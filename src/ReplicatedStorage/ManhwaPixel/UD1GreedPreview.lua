-- Path : ReplicatedStorage.ManhwaPixel.UD1GreedPreview
return function()
	local v_u_1 = game:GetService("RunService")
	local v2 = v_u_1:IsStudio()
	if v2 then
		v2 = v_u_1:IsClient()
	end
	assert(v2, "Run in Studio Play / Client")
	local v3 = require(script.Parent.UD1GreedAtlas).Sound ~= ""
	assert(v3, "Greed asset import pending")
	local v4 = game.Players.LocalPlayer.PlayerGui
	if v4:FindFirstChild("GreedQA") then
		v4.GreedQA:Destroy()
	end
	local v_u_5 = game.ReplicatedStorage.ManhwaPixel:Clone()
	local v6 = require(v_u_5.GameData)
	local v7 = require(v_u_5.UD1Roster)[3]
	v6.Heroes.ud1_greed = v6.DeepCopy(v7.base)
	v6.AwakenedKits.ud1_greed = v6.DeepCopy(v7.awake)
	local v8 = require(v_u_5.CombatView)
	local v_u_9 = require(v_u_5.UD1Greed)
	v_u_9.Ready()
	local v_u_10 = require(v_u_5.UD1Art)
	local v_u_11 = Instance.new("ScreenGui")
	v_u_11.Name = "GreedQA"
	v_u_11.DisplayOrder = 99999
	v_u_11.IgnoreGuiInset = true
	v_u_11.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v_u_11.Parent = v4
	local v12 = Instance.new("ImageLabel")
	v12.Image = "rbxassetid://126750929486026"
	v12.ScaleType = Enum.ScaleType.Crop
	v12.Size = UDim2.fromScale(1, 1)
	v12.BackgroundColor3 = Color3.fromRGB(9, 19, 45)
	v12.ImageColor3 = Color3.fromRGB(167, 177, 201)
	v12.Parent = v_u_11
	local v_u_13 = Instance.new("Frame")
	v_u_13.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_13.Position = UDim2.fromScale(0.5, 0.5)
	v_u_13.Size = UDim2.fromOffset(880, 396)
	v_u_13.BackgroundTransparency = 1
	v_u_13.Parent = v_u_11
	local v_u_14 = Instance.new("UIScale")
	v_u_14.Parent = v_u_13
	local v15 = v_u_11.AbsoluteSize.X / 880
	local v16 = v_u_11.AbsoluteSize.Y / 396
	v_u_14.Scale = math.min(v15, v16)
	v_u_11:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: fit
		-- upvalues: (copy) v_u_14, (copy) v_u_11
		local v17 = v_u_14
		local v18 = v_u_11.AbsoluteSize.X / 880
		local v19 = v_u_11.AbsoluteSize.Y / 396
		v17.Scale = math.min(v18, v19)
	end)
	local v_u_20 = {
		["sfx"] = true,
		["fx"] = true,
		["sfxVolume"] = 6,
		["flash"] = true
	}
	local v_u_21 = {
		["field"] = nil,
		["p"] = nil,
		["audio"] = nil,
		["b"] = nil,
		["hudZoom"] = 1,
		["field"] = v_u_13,
		["p"] = {
			["settings"] = v_u_20
		},
		["audio"] = require(v_u_5.GameAudio).new(v_u_11),
		["b"] = {
			["paused"] = false,
			["speed"] = 1
		}
	}
	local v22 = {
		["c"] = nil,
		["ground"] = nil,
		["actors"] = nil,
		["effects"] = nil,
		["text"] = nil,
		["views"] = nil,
		["unitMap"] = nil,
		["packet"] = nil,
		["clock"] = 0,
		["c"] = v_u_21
	}
	local v23 = Instance.new("Frame")
	v23.Size = UDim2.fromScale(1, 1)
	v23.Name = "Ground"
	v23.BackgroundTransparency = 1
	v23.ZIndex = 5
	v23.Parent = v_u_13
	v22.ground = v23
	local v24 = Instance.new("Frame")
	v24.Size = UDim2.fromScale(1, 1)
	v24.Name = "Actors"
	v24.BackgroundTransparency = 1
	v24.ZIndex = 10
	v24.Parent = v_u_13
	v22.actors = v24
	local v25 = Instance.new("Frame")
	v25.Size = UDim2.fromScale(1, 1)
	v25.Name = "FX"
	v25.BackgroundTransparency = 1
	v25.ZIndex = 20
	v25.Parent = v_u_13
	v22.effects = v25
	local v26 = Instance.new("Frame")
	v26.Size = UDim2.fromScale(1, 1)
	v26.Name = "Vitals"
	v26.BackgroundTransparency = 1
	v26.ZIndex = 30
	v26.Parent = v_u_13
	v22.text = v26
	v22.views = {}
	v22.unitMap = {}
	v22.packet = {
		["mode"] = "infinite",
		["units"] = nil,
		["units"] = {}
	}
	local v_u_27 = setmetatable(v22, v8)
	local v_u_28 = {
		["id"] = "H1",
		["key"] = "ud1_greed",
		["side"] = 1,
		["slot"] = 1,
		["hp"] = 1000,
		["maxHp"] = 1000,
		["pose"] = "idle",
		["element"] = "dark",
		["awake"] = false,
		["art"] = "UD1_3",
		["energy"] = 100,
		["poseAt"] = 0
	}
	local v_u_29 = {
		["id"] = "E1",
		["side"] = 2,
		["slot"] = 1,
		["hp"] = 1000,
		["maxHp"] = 1000,
		["pose"] = "idle",
		["element"] = "dark",
		["art"] = "Enemies",
		["row"] = 0,
		["energy"] = 0,
		["poseAt"] = 0
	}
	v_u_27.unitMap.H1 = v_u_28
	v_u_27.unitMap.E1 = v_u_29
	v_u_27.packet.units = { v_u_28, v_u_29 }
	local v_u_30 = v_u_27:Actor(v_u_28)
	local v_u_31 = v_u_27:Actor(v_u_29)
	v_u_27.views.H1 = v_u_30
	v_u_27.views.E1 = v_u_31
	v_u_30.x = 236
	v_u_30.y = 312
	v_u_30.frame.Position = UDim2.fromOffset(236, 312)
	v_u_30.shadow.Position = v_u_30.frame.Position
	v_u_30.healthFrame.Position = v_u_30.frame.Position
	v_u_30.hp.Text = "1000"
	v_u_31.x = 644
	v_u_31.y = 312
	v_u_31.frame.Position = UDim2.fromOffset(644, 312)
	v_u_31.shadow.Position = v_u_31.frame.Position
	v_u_31.healthFrame.Position = v_u_31.frame.Position
	v_u_31.hp.Text = "1000"
	v_u_27:Sprite(v_u_31, v_u_29, 0)
	local function v39(p32, p33, p34, p35, p36, p37) -- name: control
		-- upvalues: (copy) v_u_13
		local v38 = Instance.new("TextButton")
		v38.Text = p32
		v38.Font = Enum.Font.Arcade
		v38.TextSize = 16
		v38.TextColor3 = Color3.new(1, 1, 1)
		v38.BackgroundColor3 = p36
		v38.BorderSizePixel = 2
		v38.BorderColor3 = Color3.fromRGB(6, 11, 24)
		v38.Size = UDim2.fromOffset(p35, 36)
		v38.Position = UDim2.fromOffset(p33, p34)
		v38.ZIndex = 60
		v38.Parent = v_u_13
		if p37 then
			v38.Activated:Connect(p37)
			return v38
		else
			v38.AutoButtonColor = false
			return v38
		end
	end
	local v_u_40 = v39("JEGAL TAEK   /   GREED A", 239, 10, 402, (Color3.fromRGB(16, 32, 65)))
	local v_u_41 = {
		"MEGALODON",
		"GREED",
		"MEGALODON",
		"GREED",
		"AURA"
	}
	local v_u_42 = false
	local v_u_43 = 0
	local v_u_44 = 0
	local v_u_45 = 0
	local function v_u_47(p46) -- name: render
		-- upvalues: (ref) v_u_43, (copy) v_u_27, (copy) v_u_28, (copy) v_u_30, (copy) v_u_10, (copy) v_u_20, (copy) v_u_31
		v_u_43 = p46
		v_u_27.clock = p46
		if p46 > 2.08 then
			v_u_28.pose = "idle"
		end
		v_u_27:Sprite(v_u_30, v_u_28, p46)
		v_u_10.Draw(v_u_27, v_u_20.fx)
		v_u_30.healthFrame.Position = UDim2.fromOffset(v_u_30.x, 502 - v_u_30.bodyHeight - 28)
		v_u_31.healthFrame.Position = UDim2.fromOffset(v_u_31.x, 474 - (v_u_31.bodyHeight or 140))
	end
	local function v_u_60(p48, p49, p50, p51, p52) -- name: start
		-- upvalues: (ref) v_u_45, (ref) v_u_42, (ref) v_u_44, (copy) v_u_9, (copy) v_u_27, (copy) v_u_20, (copy) v_u_10, (copy) v_u_40, (copy) v_u_1, (copy) v_u_11, (copy) v_u_28, (copy) v_u_29, (copy) v_u_30, (copy) v_u_31, (copy) v_u_21, (copy) v_u_41, (copy) v_u_47
		v_u_45 = v_u_45 + 1
		local v53 = v_u_45
		v_u_42 = false
		v_u_44 = p48
		v_u_9.ResetPreview(v_u_27)
		v_u_20.fx = p50 ~= false
		v_u_20.sfx = p51 ~= false
		v_u_10.Prime(v_u_27, v_u_27.packet.units)
		if not v_u_9.Loaded(v_u_27) then
			v_u_40.Text = "JEGAL TAEK   /   LOADING"
			local v54 = os.clock() + 9
			v_u_1.Heartbeat:Wait()
			if v53 ~= v_u_45 or not v_u_11.Parent then
				return
			end
			v_u_9.Ready()
			if not v_u_9.Loaded(v_u_27) and v54 >= os.clock() then
				continue
			end
			if not v_u_9.Loaded(v_u_27) then
				v_u_40.Text = "RETRY   /   SELECT SKILL"
				return
			end
		end
		local v55 = p48 % 2 == 0
		v_u_28.awake = p48 > 2
		v_u_28.hp = 1000
		v_u_28.pose = v55 and "special" or "attack"
		v_u_28.side = p49 and 2 or 1
		v_u_29.side = 3 - v_u_28.side
		local v56 = v_u_30
		local v57 = p49 and 644 or 236
		v56.x = v57
		v56.y = 312
		v56.frame.Position = UDim2.fromOffset(v57, 312)
		v56.shadow.Position = v56.frame.Position
		v56.healthFrame.Position = v56.frame.Position
		v56.hp.Text = "1000"
		local v58 = v_u_31
		local v59 = p49 and 236 or 644
		v58.x = v59
		v58.y = 312
		v58.frame.Position = UDim2.fromOffset(v59, 312)
		v58.shadow.Position = v58.frame.Position
		v58.healthFrame.Position = v58.frame.Position
		v58.hp.Text = "1000"
		v_u_27:Sprite(v_u_31, v_u_29, 0)
		v_u_21.b.speed = p52 or 1
		v_u_21.b.paused = false
		v_u_40.Text = (v_u_28.awake and "AWAKE" or "BASE") .. "  /  " .. v_u_41[p48]
		v_u_27.clock = 0
		if p48 == 5 then
			v_u_28.pose = "idle"
		else
			v_u_27:Event({
				["a"] = nil,
				["t"] = nil,
				["kind"] = nil,
				["time"] = 0,
				["castAt"] = 0,
				["a"] = v_u_28.id,
				["t"] = v_u_29.id,
				["kind"] = v55 and "special" or "ud1_skill"
			})
		end
		v_u_47(0)
		v_u_42 = true
	end
	local function v_u_78() -- name: check
		-- upvalues: (copy) v_u_27, (copy) v_u_30, (copy) v_u_9, (ref) v_u_43, (ref) v_u_44, (copy) v_u_11
		local v61 = v_u_27.greedA
		local v62 = v61.voices.H1
		local v63 = v61.bed
		local v64 = v_u_30.image:FindFirstChild("UD1Aura")
		local v65 = v_u_30.image.UD1Preview
		local v66 = true
		for v67 = 1, v61.used do
			if v61.pool[v67].IsLoaded then
				continue
			end
			v66 = false
		end
		local v68 = {
			["allocated"] = nil,
			["pos"] = nil,
			["casting"] = nil,
			["version"] = "A",
			["resident"] = nil,
			["preloaded"] = nil,
			["pool"] = nil,
			["time"] = nil,
			["i"] = nil,
			["body"] = nil,
			["fx"] = nil,
			["loaded"] = nil,
			["aura"] = nil,
			["voice"] = nil,
			["bed"] = nil,
			["screen"] = nil,
			["allocated"] = #v_u_27.effects:GetChildren() + #v_u_27.ground:GetChildren(),
			["pos"] = v65.AbsolutePosition.X,
			["casting"] = v61.casts.H1 ~= nil,
			["resident"] = v_u_9.Loaded(v_u_27),
			["preloaded"] = v_u_9.Ready(),
			["pool"] = #v61.pool,
			["time"] = v_u_43,
			["i"] = v_u_44,
			["body"] = { v65.IsLoaded, v65.Visible, v65.ImageRectSize.X },
			["fx"] = v61.used,
			["loaded"] = v66,
			["aura"] = v64 and (v64.Visible and { v64.IsLoaded, v64.ImageTransparency }) or false
		}
		local v69
		if v62 then
			local v70 = {}
			local v71 = v62.IsReady
			local v72 = v62.IsPlaying
			local v73 = v62.TimeLength
			local v74 = v62.TimePosition
			local v75 = v62.PlaybackSpeed
			local v76 = v62.PlaybackRegion
			__set_list(v70, 1, {v71, v72, v73, v74, v75, (tostring(v76))})
			v69 = v70 or false
		else
			v69 = false
		end
		v68.voice = v69
		v68.bed = v63 and { v63.IsReady, v63.IsPlaying, v63.TimePosition } or false
		local v77 = v_u_11.AbsoluteSize
		v68.screen = tostring(v77)
		return v68
	end
	local v79 = Instance.new("BindableFunction")
	v79.Name = "Step"
	v79.Parent = v_u_11
	function v79.OnInvoke(p80, ...)
		-- upvalues: (copy) v_u_60, (ref) v_u_42, (copy) v_u_1, (copy) v_u_47, (copy) v_u_27, (copy) v_u_30, (copy) v_u_11, (copy) v_u_20, (ref) v_u_43, (copy) v_u_21, (copy) v_u_28, (ref) v_u_45, (copy) v_u_10, (copy) v_u_78
		if p80 == "start" then
			v_u_60(...)
		else
			if p80 == "profile" then
				local v81 = ... or 1
				local v82 = {}
				local v83 = {}
				local v84 = 0
				local v85 = 0
				local v86 = 0
				local v87 = 0
				v_u_42 = false
				for v88 = 1, 4 do
					v_u_60(v88, false, true, true, v81)
					v_u_42 = false
					local v89 = 0
					local v90 = v_u_1.RenderStepped:Wait()
					local v91 = v90 * 1000
					table.insert(v82, v91)
					local v92 = os.clock()
					v_u_47(v89)
					local v93 = (os.clock() - v92) * 1000
					table.insert(v83, v93)
					local v94 = v_u_27.greedA
					if not v_u_30.image.UD1Preview.IsLoaded then
						v85 = v85 + 1
					end
					if v88 > 2 and not (v_u_30.image.UD1Aura and (v_u_30.image.UD1Aura.Visible and v_u_30.image.UD1Aura.IsLoaded)) then
						v84 = v84 + 1
					end
					for v95 = 1, v94.used do
						if v94.pool[v95].IsLoaded then
							continue
						end
						v85 = v85 + 1
					end
					local v96 = v94.used
					v87 = math.max(v87, v96)
					v86 = v86 + 1
					v89 = v89 + v90 * v81
					if v89 < 2.25 then
						continue
					end
					break
				end
				local function v107(p97) -- name: stats
					table.sort(p97)
					local v98 = 0
					for _, v99 in p97 do
						if v99 <= 33.33 then
							continue
						end
						v98 = v98 + 1
					end
					local v100 = {}
					local v101 = #p97 * 0.5
					local v102 = p97[math.ceil(v101)] * 100
					v100.median = math.round(v102) / 100
					local v103 = #p97 * 0.95
					local v104 = p97[math.ceil(v103)] * 100
					v100.p95 = math.round(v104) / 100
					local v105 = #p97 * 1
					local v106 = p97[math.ceil(v105)] * 100
					v100.peak = math.round(v106) / 100
					v100.over33 = v98
					return v100
				end
				v_u_42 = true
				local v108 = {
					["n"] = v86,
					["dt"] = v107(v82),
					["cpu"] = v107(v83),
					["missing"] = v85,
					["auraGaps"] = v84,
					["maxFx"] = v87
				}
				local v109 = v_u_11.AbsoluteSize
				v108.size = tostring(v109)
				return v108
			end
			if p80 == "at" then
				v_u_42 = false
				v_u_47(...)
			elseif p80 == "mute" then
				v_u_20.sfx = false
				v_u_47(v_u_43)
			elseif p80 == "pause" then
				v_u_21.b.paused = true
				v_u_42 = false
				v_u_47(v_u_43)
			elseif p80 == "resume" then
				v_u_21.b.paused = false
				v_u_42 = true
				v_u_47(v_u_43)
			elseif p80 == "die" then
				v_u_28.hp = 0
				v_u_47(v_u_43)
			elseif p80 == "off" then
				v_u_20.fx = false
				v_u_47(v_u_43)
			elseif p80 == "nextBattle" then
				v_u_45 = v_u_45 + 1
				v_u_42 = false
				v_u_10.Clear(v_u_27, v_u_27.packet.units)
				v_u_10.Prime(v_u_27, v_u_27.packet.units)
			elseif p80 == "clear" then
				v_u_45 = v_u_45 + 1
				v_u_42 = false
				v_u_10.Clear(v_u_27)
				return #v_u_27.effects:GetChildren()
			end
		end
		return not v_u_27.greedA and {
			["cancelled"] = true
		} or v_u_78()
	end
	local v_u_110 = v_u_44
	local v_u_111 = v_u_45
	local v_u_112 = v_u_43
	local v_u_113 = v_u_42
	for v_u_114, v115 in ipairs({
		"BASE   SKILL",
		"BASE   ULT",
		"AWAKE   SKILL",
		"AWAKE   ULT"
	}) do
		v39(v115, 86 + (v_u_114 - 1) * 179, 345, 170, v_u_114 == 4 and Color3.fromRGB(170, 35, 72) or (v_u_114 == 3 and Color3.fromRGB(18, 116, 146) or Color3.fromRGB(32, 78, 150)), function()
			-- upvalues: (copy) v_u_60, (copy) v_u_114
			v_u_60(v_u_114)
		end)
	end
	v39("AURA", 16, 10, 98, Color3.fromRGB(91, 44, 158), function()
		-- upvalues: (copy) v_u_60
		v_u_60(5)
	end)
	v39("X", 813, 10, 40, Color3.fromRGB(184, 35, 69), function()
		-- upvalues: (copy) v_u_11
		v_u_11:Destroy()
	end)
	local v_u_117 = v_u_1.RenderStepped:Connect(function(p116)
		-- upvalues: (ref) v_u_113, (copy) v_u_47, (ref) v_u_112, (copy) v_u_21
		if v_u_113 then
			v_u_47(v_u_112 + math.min(p116, 0.1) * v_u_21.b.speed)
		end
	end)
	v_u_11.Destroying:Once(function()
		-- upvalues: (ref) v_u_111, (ref) v_u_113, (copy) v_u_117, (copy) v_u_10, (copy) v_u_27, (copy) v_u_21, (copy) v_u_5
		v_u_111 = v_u_111 + 1
		v_u_113 = false
		v_u_117:Disconnect()
		v_u_10.Clear(v_u_27)
		v_u_21.audio:Destroy()
		v_u_5:Destroy()
	end)
	v_u_47(0)
	task.spawn(function()
		-- upvalues: (copy) v_u_11, (ref) v_u_110, (copy) v_u_30, (copy) v_u_9, (copy) v_u_27, (copy) v_u_60
		local v118 = os.clock() + 9
		while v_u_11.Parent and (v_u_110 == 0 and (os.clock() < v118 and not (v_u_30.image.UD1Preview.IsLoaded and v_u_9.Loaded(v_u_27)))) do
			task.wait(0.06)
		end
		if v_u_11.Parent and v_u_110 == 0 then
			v_u_60(1)
		end
	end)
end
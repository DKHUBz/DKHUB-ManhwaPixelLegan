-- Path : ReplicatedStorage.ManhwaPixel.UD1TidePreview
return function()
	local v_u_1 = game:GetService("RunService")
	local v2 = v_u_1:IsStudio()
	if v2 then
		v2 = v_u_1:IsClient()
	end
	assert(v2, "Run in Studio Play / Client")
	local v3 = game.Players.LocalPlayer.PlayerGui
	if v3:FindFirstChild("TideQA") then
		v3.TideQA:Destroy()
	end
	local v_u_4 = game.ReplicatedStorage.ManhwaPixel:Clone()
	local v5 = require(v_u_4.GameData)
	local v6 = require(v_u_4.UD1Roster)[2]
	v5.Heroes.ud1_tide = v5.DeepCopy(v6.base)
	v5.AwakenedKits.ud1_tide = v5.DeepCopy(v6.awake)
	local v7 = require(v_u_4.CombatView)
	local v_u_8 = require(v_u_4.UD1Tide)
	v_u_8.Ready()
	local v_u_9 = require(v_u_4.UD1Art)
	local v_u_10 = Instance.new("ScreenGui")
	v_u_10.Name = "TideQA"
	v_u_10.DisplayOrder = 99999
	v_u_10.IgnoreGuiInset = true
	v_u_10.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v_u_10.Parent = v3
	local v11 = Instance.new("ImageLabel")
	v11.Image = "rbxassetid://126750929486026"
	v11.ScaleType = Enum.ScaleType.Crop
	v11.Size = UDim2.fromScale(1, 1)
	v11.BackgroundColor3 = Color3.fromRGB(9, 19, 45)
	v11.ImageColor3 = Color3.fromRGB(167, 177, 201)
	v11.Parent = v_u_10
	local v_u_12 = Instance.new("Frame")
	v_u_12.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_12.Position = UDim2.fromScale(0.5, 0.5)
	v_u_12.Size = UDim2.fromOffset(880, 396)
	v_u_12.BackgroundTransparency = 1
	v_u_12.Parent = v_u_10
	local v_u_13 = Instance.new("UIScale")
	v_u_13.Parent = v_u_12
	local v14 = v_u_10.AbsoluteSize.X / 880
	local v15 = v_u_10.AbsoluteSize.Y / 396
	v_u_13.Scale = math.min(v14, v15)
	v_u_10:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: fit
		-- upvalues: (copy) v_u_13, (copy) v_u_10
		local v16 = v_u_13
		local v17 = v_u_10.AbsoluteSize.X / 880
		local v18 = v_u_10.AbsoluteSize.Y / 396
		v16.Scale = math.min(v17, v18)
	end)
	local v_u_19 = {
		["sfx"] = true,
		["fx"] = true,
		["sfxVolume"] = 6,
		["flash"] = true
	}
	local v_u_20 = {
		["field"] = nil,
		["p"] = nil,
		["audio"] = nil,
		["b"] = nil,
		["hudZoom"] = 1,
		["field"] = v_u_12,
		["p"] = {
			["settings"] = v_u_19
		},
		["audio"] = require(v_u_4.GameAudio).new(v_u_10),
		["b"] = {
			["paused"] = false,
			["speed"] = 1
		}
	}
	local v21 = {
		["c"] = nil,
		["ground"] = nil,
		["actors"] = nil,
		["effects"] = nil,
		["text"] = nil,
		["views"] = nil,
		["unitMap"] = nil,
		["packet"] = nil,
		["clock"] = 0,
		["c"] = v_u_20
	}
	local v22 = Instance.new("Frame")
	v22.Size = UDim2.fromScale(1, 1)
	v22.Name = "Ground"
	v22.BackgroundTransparency = 1
	v22.ZIndex = 5
	v22.Parent = v_u_12
	v21.ground = v22
	local v23 = Instance.new("Frame")
	v23.Size = UDim2.fromScale(1, 1)
	v23.Name = "Actors"
	v23.BackgroundTransparency = 1
	v23.ZIndex = 10
	v23.Parent = v_u_12
	v21.actors = v23
	local v24 = Instance.new("Frame")
	v24.Size = UDim2.fromScale(1, 1)
	v24.Name = "FX"
	v24.BackgroundTransparency = 1
	v24.ZIndex = 20
	v24.Parent = v_u_12
	v21.effects = v24
	local v25 = Instance.new("Frame")
	v25.Size = UDim2.fromScale(1, 1)
	v25.Name = "Vitals"
	v25.BackgroundTransparency = 1
	v25.ZIndex = 30
	v25.Parent = v_u_12
	v21.text = v25
	v21.views = {}
	v21.unitMap = {}
	v21.packet = {
		["mode"] = "infinite",
		["units"] = nil,
		["units"] = {}
	}
	local v_u_26 = setmetatable(v21, v7)
	local v_u_27 = {
		["id"] = "H1",
		["key"] = "ud1_tide",
		["side"] = 1,
		["slot"] = 1,
		["hp"] = 1000,
		["maxHp"] = 1000,
		["pose"] = "idle",
		["element"] = "water",
		["awake"] = false,
		["art"] = "UD1_2",
		["energy"] = 100,
		["poseAt"] = 0
	}
	local v_u_28 = {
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
	v_u_26.unitMap.H1 = v_u_27
	v_u_26.unitMap.E1 = v_u_28
	v_u_26.packet.units = { v_u_27, v_u_28 }
	local v_u_29 = v_u_26:Actor(v_u_27)
	local v_u_30 = v_u_26:Actor(v_u_28)
	v_u_26.views.H1 = v_u_29
	v_u_26.views.E1 = v_u_30
	v_u_29.x = 236
	v_u_29.y = 304
	v_u_29.frame.Position = UDim2.fromOffset(236, 304)
	v_u_29.shadow.Position = v_u_29.frame.Position
	v_u_29.healthFrame.Position = v_u_29.frame.Position
	v_u_29.hp.Text = "1000"
	v_u_30.x = 644
	v_u_30.y = 304
	v_u_30.frame.Position = UDim2.fromOffset(644, 304)
	v_u_30.shadow.Position = v_u_30.frame.Position
	v_u_30.healthFrame.Position = v_u_30.frame.Position
	v_u_30.hp.Text = "1000"
	v_u_26:Sprite(v_u_30, v_u_28, 0)
	local function v38(p31, p32, p33, p34, p35, p36) -- name: control
		-- upvalues: (copy) v_u_12
		local v37 = Instance.new("TextButton")
		v37.Text = p31
		v37.Font = Enum.Font.Arcade
		v37.TextSize = 16
		v37.TextColor3 = Color3.new(1, 1, 1)
		v37.BackgroundColor3 = p35
		v37.BorderSizePixel = 2
		v37.BorderColor3 = Color3.fromRGB(6, 11, 24)
		v37.Size = UDim2.fromOffset(p34, 36)
		v37.Position = UDim2.fromOffset(p32, p33)
		v37.ZIndex = 60
		v37.Parent = v_u_12
		if p36 then
			v37.Activated:Connect(p36)
			return v37
		else
			v37.AutoButtonColor = false
			return v37
		end
	end
	local v_u_39 = v38("TANG SAN   /   V08", 239, 10, 402, (Color3.fromRGB(16, 32, 65)))
	local v_u_40 = {
		"BLUE SILVER PRISON",
		"HAOTIAN HAMMER",
		"UNFIXED STORM",
		"ASURA BLOOD SWORD"
	}
	local v_u_41 = false
	local v_u_42 = 0
	local v_u_43 = 0
	local v_u_44 = 0
	local function v_u_46(p45) -- name: render
		-- upvalues: (ref) v_u_42, (copy) v_u_26, (copy) v_u_27, (copy) v_u_29, (copy) v_u_9, (copy) v_u_19, (copy) v_u_30
		v_u_42 = p45
		v_u_26.clock = p45
		if p45 > 2.08 then
			v_u_27.pose = "idle"
		end
		v_u_26:Sprite(v_u_29, v_u_27, p45)
		v_u_9.Draw(v_u_26, v_u_19.fx)
		v_u_29.healthFrame.Position = UDim2.fromOffset(v_u_29.x, 466 - v_u_29.bodyHeight)
		v_u_30.healthFrame.Position = UDim2.fromOffset(v_u_30.x, 466 - (v_u_30.bodyHeight or 140))
	end
	local function v_u_59(p47, p48, p49, p50, p51) -- name: start
		-- upvalues: (ref) v_u_44, (ref) v_u_41, (ref) v_u_43, (copy) v_u_8, (copy) v_u_26, (copy) v_u_19, (copy) v_u_9, (copy) v_u_39, (copy) v_u_1, (copy) v_u_10, (copy) v_u_27, (copy) v_u_28, (copy) v_u_29, (copy) v_u_30, (copy) v_u_20, (copy) v_u_40, (copy) v_u_46
		v_u_44 = v_u_44 + 1
		local v52 = v_u_44
		v_u_41 = false
		v_u_43 = p47
		v_u_8.ResetPreview(v_u_26)
		v_u_19.fx = p49 ~= false
		v_u_19.sfx = p50 ~= false
		v_u_9.Prime(v_u_26, v_u_26.packet.units)
		if not v_u_8.Loaded(v_u_26) then
			v_u_39.Text = "TANG SAN   /   LOADING"
			local v53 = os.clock() + 9
			v_u_1.Heartbeat:Wait()
			if v52 ~= v_u_44 or not v_u_10.Parent then
				return
			end
			v_u_8.Ready()
			if not v_u_8.Loaded(v_u_26) and v53 >= os.clock() then
				continue
			end
			if not v_u_8.Loaded(v_u_26) then
				v_u_39.Text = "RETRY   /   SELECT SKILL"
				return
			end
		end
		local v54 = p47 % 2 == 0
		v_u_27.awake = p47 > 2
		v_u_27.hp = 1000
		v_u_27.pose = v54 and "special" or "attack"
		v_u_27.side = p48 and 2 or 1
		v_u_28.side = 3 - v_u_27.side
		local v55 = v_u_29
		local v56 = p48 and 644 or 236
		v55.x = v56
		v55.y = 304
		v55.frame.Position = UDim2.fromOffset(v56, 304)
		v55.shadow.Position = v55.frame.Position
		v55.healthFrame.Position = v55.frame.Position
		v55.hp.Text = "1000"
		local v57 = v_u_30
		local v58 = p48 and 236 or 644
		v57.x = v58
		v57.y = 304
		v57.frame.Position = UDim2.fromOffset(v58, 304)
		v57.shadow.Position = v57.frame.Position
		v57.healthFrame.Position = v57.frame.Position
		v57.hp.Text = "1000"
		v_u_26:Sprite(v_u_30, v_u_28, 0)
		v_u_20.b.speed = p51 or 1
		v_u_20.b.paused = false
		v_u_39.Text = (v_u_27.awake and "AWAKE" or "BASE") .. "  /  " .. v_u_40[p47]
		v_u_26.clock = 0
		v_u_26:Event({
			["a"] = nil,
			["t"] = nil,
			["kind"] = nil,
			["time"] = 0,
			["castAt"] = 0,
			["a"] = v_u_27.id,
			["t"] = v_u_28.id,
			["kind"] = v54 and "special" or "ud1_skill"
		})
		v_u_46(0)
		v_u_41 = true
	end
	local function v_u_77() -- name: check
		-- upvalues: (copy) v_u_26, (copy) v_u_29, (copy) v_u_8, (ref) v_u_42, (ref) v_u_43, (copy) v_u_10
		local v60 = v_u_26.tideV05
		local v61 = v60.voices.H1
		local v62 = v60.bed
		local v63 = v_u_29.image:FindFirstChild("UD1Aura")
		local v64 = v_u_29.image.UD1Preview
		local v65 = true
		for v66 = 1, v60.used do
			if v60.pool[v66].IsLoaded then
				continue
			end
			v65 = false
		end
		local v67 = {
			["version"] = 8,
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
			["resident"] = v_u_8.Loaded(v_u_26),
			["preloaded"] = v_u_8.Ready(),
			["pool"] = #v60.pool,
			["time"] = v_u_42,
			["i"] = v_u_43,
			["body"] = { v64.IsLoaded, v64.Visible, v64.ImageRectSize.X },
			["fx"] = v60.used,
			["loaded"] = v65,
			["aura"] = v63 and (v63.Visible and { v63.IsLoaded, v63.ImageTransparency }) or false
		}
		local v68
		if v61 then
			local v69 = {}
			local v70 = v61.IsReady
			local v71 = v61.IsPlaying
			local v72 = v61.TimeLength
			local v73 = v61.TimePosition
			local v74 = v61.PlaybackSpeed
			local v75 = v61.PlaybackRegion
			__set_list(v69, 1, {v70, v71, v72, v73, v74, (tostring(v75))})
			v68 = v69 or false
		else
			v68 = false
		end
		v67.voice = v68
		v67.bed = v62 and { v62.IsReady, v62.IsPlaying, v62.TimePosition } or false
		local v76 = v_u_10.AbsoluteSize
		v67.screen = tostring(v76)
		return v67
	end
	local v78 = Instance.new("BindableFunction")
	v78.Name = "Step"
	v78.Parent = v_u_10
	function v78.OnInvoke(p79, ...)
		-- upvalues: (copy) v_u_59, (ref) v_u_41, (copy) v_u_46, (copy) v_u_19, (ref) v_u_42, (copy) v_u_20, (copy) v_u_27, (ref) v_u_44, (copy) v_u_9, (copy) v_u_26, (copy) v_u_77
		if p79 == "start" then
			v_u_59(...)
		elseif p79 == "at" then
			v_u_41 = false
			v_u_46(...)
		elseif p79 == "mute" then
			v_u_19.sfx = false
			v_u_46(v_u_42)
		elseif p79 == "pause" then
			v_u_20.b.paused = true
			v_u_41 = false
			v_u_46(v_u_42)
		elseif p79 == "resume" then
			v_u_20.b.paused = false
			v_u_41 = true
			v_u_46(v_u_42)
		elseif p79 == "die" then
			v_u_27.hp = 0
			v_u_46(v_u_42)
		elseif p79 == "off" then
			v_u_19.fx = false
			v_u_46(v_u_42)
		elseif p79 == "nextBattle" then
			v_u_44 = v_u_44 + 1
			v_u_41 = false
			v_u_9.Clear(v_u_26, v_u_26.packet.units)
			v_u_9.Prime(v_u_26, v_u_26.packet.units)
		elseif p79 == "clear" then
			v_u_44 = v_u_44 + 1
			v_u_41 = false
			v_u_9.Clear(v_u_26)
			return #v_u_26.effects:GetChildren()
		end
		return not v_u_26.tideV05 and {
			["cancelled"] = true
		} or v_u_77()
	end
	local v_u_80 = v_u_43
	local v_u_81 = v_u_44
	local v_u_82 = v_u_42
	local v_u_83 = v_u_41
	for v_u_84, v85 in ipairs({
		"BASE   SKILL",
		"BASE   ULT",
		"AWAKE   SKILL",
		"AWAKE   ULT"
	}) do
		v38(v85, 86 + (v_u_84 - 1) * 179, 345, 170, v_u_84 == 4 and Color3.fromRGB(170, 35, 72) or (v_u_84 == 3 and Color3.fromRGB(18, 116, 146) or Color3.fromRGB(32, 78, 150)), function()
			-- upvalues: (copy) v_u_59, (copy) v_u_84
			v_u_59(v_u_84)
		end)
	end
	v38("X", 813, 10, 40, Color3.fromRGB(184, 35, 69), function()
		-- upvalues: (copy) v_u_10
		v_u_10:Destroy()
	end)
	local v_u_87 = v_u_1.RenderStepped:Connect(function(p86)
		-- upvalues: (ref) v_u_83, (copy) v_u_46, (ref) v_u_82, (copy) v_u_20
		if v_u_83 then
			v_u_46(v_u_82 + math.min(p86, 0.1) * v_u_20.b.speed)
		end
	end)
	v_u_10.Destroying:Once(function()
		-- upvalues: (ref) v_u_81, (ref) v_u_83, (copy) v_u_87, (copy) v_u_9, (copy) v_u_26, (copy) v_u_20, (copy) v_u_4
		v_u_81 = v_u_81 + 1
		v_u_83 = false
		v_u_87:Disconnect()
		v_u_9.Clear(v_u_26)
		v_u_20.audio:Destroy()
		v_u_4:Destroy()
	end)
	v_u_46(0)
	task.spawn(function()
		-- upvalues: (copy) v_u_10, (ref) v_u_80, (copy) v_u_29, (copy) v_u_8, (copy) v_u_26, (copy) v_u_59
		local v88 = os.clock() + 9
		while v_u_10.Parent and (v_u_80 == 0 and (os.clock() < v88 and not (v_u_29.image.UD1Preview.IsLoaded and v_u_8.Loaded(v_u_26)))) do
			task.wait(0.06)
		end
		if v_u_10.Parent and v_u_80 == 0 then
			v_u_59(1)
		end
	end)
end
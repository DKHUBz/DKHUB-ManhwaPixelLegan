-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.DialUI
local v_u_1 = script.Parent.Parent
local v_u_2 = require(v_u_1.Widgets)
local v_u_3 = require(v_u_1.MenuKit)
local v_u_4 = require(script.Parent.Encounter).tiers
local v_u_5 = require(script.Parent.DialRules)
local v_u_6 = game:GetService("RunService")
local v_u_7 = game:GetService("HttpService")
local v8 = {}
local v_u_9 = Color3.fromHex
local v_u_10 = v_u_9("050C20")
local v_u_11 = v_u_9("0B1C38")
local v_u_12 = v_u_9("162F52")
local v_u_13 = v_u_9("4A91CB")
local v_u_14 = v_u_9("F8FDFF")
local v_u_15 = v_u_9("70EFFF")
local v_u_16 = v_u_9("A7C6E5")
local v_u_17 = v_u_9("51F3AD")
local v_u_18 = v_u_9("FFE268")
local v_u_19 = v_u_9("FF7284")
local v_u_20 = Enum.TextXAlignment.Center
local v_u_21 = v_u_2.Frame
local function v_u_59(p22, p_u_23) -- name: buildFace
	-- upvalues: (copy) v_u_21, (copy) v_u_10, (copy) v_u_9, (copy) v_u_18, (copy) v_u_17, (copy) v_u_14, (copy) v_u_13, (copy) v_u_12
	local v_u_24 = v_u_21(p22, "Dial", 16, 8, 348, 348, v_u_10)
	v_u_24.BackgroundTransparency = 1
	local function v41(p25, p26, p27, p28, p29) -- name: arc
		-- upvalues: (copy) p_u_23, (ref) v_u_21, (copy) v_u_24
		local v30 = (p27 - p26) / 5
		local v31 = math.ceil(v30)
		local v32 = math.max(1, v31)
		local v33 = (p27 - p26) / v32
		local v34 = (151 - p29 * 0.5) * math.rad(v33) - 1
		for v35 = 1, v32 do
			local v36 = p_u_23.target + p26 + v33 * (v35 - 0.5)
			local v37 = 151 - p29 * 0.5
			local v38 = math.rad(v36)
			local v39 = 174 + v37 * math.sin(v38)
			local v40 = 174 - v37 * math.cos(v38)
			v_u_21(v_u_24, p25, v39 - v34 / 2, v40 - p29 / 2, v34, p29, p28).Rotation = v36
		end
	end
	v41("Miss", p_u_23.gold, 360 - p_u_23.gold, v_u_9("CE445C"), 19)
	v41("Good", -p_u_23.gold, -p_u_23.green, v_u_18, 28)
	v41("Good", p_u_23.green, p_u_23.gold, v_u_18, 28)
	v41("Perfect", -p_u_23.green, p_u_23.green, v_u_17, 36)
	for v42 = 0, 11 do
		local v43 = v42 % 3 == 0
		local v44 = v42 * 30
		local v45 = v43 and 6 or 4
		local v46 = v43 and 19 or 11
		local v47 = v43 and v_u_14 or v_u_13
		local v48 = math.rad(v44)
		local v49 = 174 + 100 * math.sin(v48)
		local v50 = 174 - 100 * math.cos(v48)
		v_u_21(v_u_24, "Tick", v49 - v45 / 2, v50 - v46 / 2, v45, v46, v47).Rotation = v44
	end
	local v51 = p_u_23.target
	local v52 = v_u_17
	local v53 = math.rad(v51)
	local v54 = 174 + 161 * math.sin(v53)
	local v55 = 174 - 161 * math.cos(v53)
	local v56 = v_u_21(v_u_24, "Target", v54 - 6.5, v55 - 6.5, 13, 13, v52)
	v56.Rotation = v51
	v56.Rotation = p_u_23.target + 45
	v_u_21(v56, "Center", 3, 3, 7, 7, v_u_14)
	local v57 = v_u_21(v_u_24, "Hand", 172, 172, 4, 4, v_u_14)
	v57.BackgroundTransparency = 1
	v_u_21(v57, "Outline", -6, -143, 16, 174, v_u_10)
	v_u_21(v57, "Needle", -2, -135, 8, 163, v_u_14)
	v_u_21(v57, "TipEdge", -9, -151, 22, 22, v_u_10).Rotation = 45
	v_u_21(v57, "Tip", -5, -147, 14, 14, v_u_14).Rotation = 45
	local v58 = v_u_21(v_u_24, "Axle", 155, 155, 38, 38, v_u_10)
	v58.Rotation = 45
	v_u_21(v58, "Gold", 4, 4, 30, 30, v_u_18)
	v_u_21(v58, "Inset", 9, 9, 20, 20, v_u_12)
	v_u_21(v58, "Pin", 14, 14, 10, 10, v_u_14)
	return v57
end
local function v_u_143(p_u_60, p61, p_u_62) -- name: mount
	-- upvalues: (copy) v_u_10, (copy) v_u_21, (copy) v_u_13, (copy) v_u_15, (copy) v_u_11, (copy) v_u_12, (copy) v_u_17, (copy) v_u_18, (copy) v_u_14, (copy) v_u_3, (copy) v_u_20, (copy) v_u_4, (copy) v_u_19, (copy) v_u_16, (copy) v_u_9, (copy) v_u_59, (copy) v_u_5, (copy) v_u_1, (copy) v_u_7, (copy) v_u_2, (copy) v_u_6
	local v_u_63 = p_u_60.gui:GetAttribute("ThaiText") == true
	local v_u_64 = Instance.new("ImageButton")
	v_u_64.Name = "NYClock"
	v_u_64.Size = UDim2.fromScale(1, 1)
	v_u_64.BorderSizePixel = 0
	v_u_64.BackgroundColor3 = v_u_10
	v_u_64.BackgroundTransparency = 0.25
	v_u_64.AutoButtonColor = false
	v_u_64.Selectable = false
	v_u_64.Active = true
	v_u_64.ZIndex = 280
	local v_u_65 = {
		["battle"] = p61.id,
		["serial"] = p_u_62.serial,
		["shade"] = v_u_64
	}
	p_u_60.nyDial = v_u_65
	local v66 = v_u_21(v_u_64, "ClockPanel", 0, 0, 802, 444, v_u_10)
	v66.AnchorPoint = Vector2.new(0.5, 0.5)
	v66.Position = UDim2.fromScale(0.5, 0.5)
	local v_u_67 = Instance.new("UIScale")
	v_u_67.Parent = v66
	local v68 = p_u_60.gui.AbsoluteSize
	local v69 = (v68.X - 32) / 802
	local v70 = (v68.Y - 68) / 444
	local v71 = math.min(v69, v70)
	v_u_67.Scale = math.clamp(v71, 0.25, 1.34)
	v_u_64:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: fit
		-- upvalues: (copy) p_u_60, (copy) v_u_67
		local v72 = p_u_60.gui.AbsoluteSize
		local v73 = v_u_67
		local v74 = (v72.X - 32) / 802
		local v75 = (v72.Y - 68) / 444
		local v76 = math.min(v74, v75)
		v73.Scale = math.clamp(v76, 0.25, 1.34)
	end)
	v_u_21(v66, "Rim", 4, 4, 794, 436, v_u_13)
	v_u_21(v66, "Light", 10, 4, 782, 4, v_u_15)
	local v_u_77 = v_u_21(v66, "Body", 9, 68, 784, 367, v_u_11)
	local v78 = v_u_21(v66, "Header", 9, 9, 784, 59, v_u_12)
	v_u_21(v78, "Divider", 0, 55, 784, 4, v_u_10)
	for v79 = 1, 3 do
		local v80 = v79 <= p_u_62.completed and v_u_17 or (v79 == p_u_62.completed + 1 and v_u_18 or v_u_13)
		local v81 = v_u_21(v78, "Seal" .. v79, (v79 - 1) * 29 + 24, 19, 16, 16, v80)
		v81.Rotation = 45
		if p_u_62.completed >= v79 then
			continue
		end
		v_u_21(v81, "Inset", 4, 4, 8, 8, v_u_12)
	end
	local v82 = p_u_62.completed + 1
	local v83 = (v_u_63 and "\224\184\156\224\184\153\224\184\182\224\184\129 " or "SEAL ") .. math.min(3, v82) .. "/3"
	local v84 = v_u_14
	local v85 = Enum.TextXAlignment.Left
	v_u_3.Text(v78, "Gate", v83, 108, 3, 160, 49, 22, v84, v85 or v_u_20).AutoLocalize = false
	local v86 = (v_u_63 and "\224\184\158\224\184\165\224\184\178\224\184\148 " or "MISSES ") .. p_u_62.errors
	local v87
	if p_u_62.tier == 1 then
		v87 = v86 .. (v_u_63 and "  /  \224\184\157\224\184\182\224\184\129\224\184\139\224\185\137\224\184\173\224\184\161" or "  /  PRACTICE")
	else
		v87 = v86 .. "/" .. v_u_4[p_u_62.tier].grace + 1
	end
	local v88 = p_u_62.errors > 0 and v_u_19 or v_u_16
	v_u_3.Text(v78, "Misses", v87, 272, 5, 230, 45, 18, v88, v_u_20).AutoLocalize = false
	local v89 = v_u_15
	local v90 = Enum.TextXAlignment.Right
	local v_u_91 = v_u_3.Text(v78, "Remaining", "", 506, 2, 134, 51, 24, v89, v90 or v_u_20)
	v_u_91.AutoLocalize = false
	v_u_3.Button(v78, "ExitDial", v_u_63 and "\224\184\173\224\184\173\224\184\129" or "EXIT", 660, 3, 116, 49, function()
		-- upvalues: (copy) p_u_60, (copy) v_u_65, (copy) v_u_64
		if p_u_60.nyDial == v_u_65 and v_u_64.Visible then
			p_u_60:Request("Pause")
		end
	end, v_u_9("A13A58"), 19).AutoLocalize = false
	local v_u_92 = v_u_21(v_u_21(v_u_77, "Track", 0, 0, 784, 7, v_u_10), "Time", 0, 0, 784, 7, v_u_15)
	local v_u_93 = v_u_59(v_u_77, p_u_62)
	local v_u_94 = p_u_62.lastResult == "miss" and true or p_u_62.lastResult == "late"
	local v95 = v_u_14
	v_u_3.Text(v_u_77, "Instruction", v_u_63 and "\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\130\224\185\135\224\184\161\224\184\138\224\184\181\224\185\137\224\184\170\224\184\181\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135" or "Stop on green or yellow", 366, 13, 406, 58, 24, v95, v_u_20).AutoLocalize = false
	local function v102(p96, p97, p98, p99) -- name: key
		-- upvalues: (ref) v_u_21, (copy) v_u_77, (ref) v_u_12, (ref) v_u_3, (ref) v_u_20
		local v100 = v_u_21(v_u_77, p97, 370, 76 + (p96 - 1) * 46, 392, 42, v_u_12)
		v_u_21(v100, "Stripe", 0, 0, 7, 42, p98)
		local v101 = Enum.TextXAlignment.Left
		v_u_3.Text(v100, "Name", p99, 14, 1, 370, 40, 18, p98, v101 or v_u_20).AutoLocalize = false
	end
	v102(1, "Perfect", v_u_17, v_u_63 and "\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167   \224\184\156\224\185\136\224\184\178\224\184\153\224\185\129\224\184\165\224\184\176\224\184\165\224\184\148 HP \224\184\154\224\184\173\224\184\170 5%" or "PERFECT   /   BOSS HP -5%")
	v102(2, "Good", v_u_18, v_u_63 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135   \224\184\156\224\185\136\224\184\178\224\184\153\224\184\156\224\184\153\224\184\182\224\184\129" or "GOOD   /   SEAL BROKEN")
	v102(3, "Miss", v_u_19, v_u_63 and "\224\185\129\224\184\148\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178   \224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "RED OR TIMEOUT   /   MISS")
	local v103 = v_u_15
	local v_u_104 = v_u_3.Text(v_u_77, "Status", "", 365, 214, 402, 45, 20, v103, v_u_20)
	v_u_104.AutoLocalize = false
	local function v_u_107() -- name: current
		-- upvalues: (copy) p_u_60, (copy) v_u_65, (copy) v_u_64
		local v105 = p_u_60.b
		local v106 = p_u_60.nyDial == v_u_65 and (v_u_64.Parent == p_u_60.gui and p_u_60.gui.Parent) and (not p_u_60.riftBattle and (v105 and (v105.id == v_u_65.battle and (v105.mode == "ny_last_hour" and not v105.done))) and (v105.ny and v105.ny.open))
		if v106 then
			v106 = v105.ny.serial == v_u_65.serial
		end
		return v106
	end
	local function v_u_113() -- name: stop
		-- upvalues: (copy) v_u_107, (copy) v_u_65, (copy) v_u_64, (copy) p_u_62, (copy) v_u_93, (ref) v_u_5, (ref) v_u_1, (ref) v_u_7, (copy) p_u_60
		if v_u_107() and (not v_u_65.pending and v_u_64.Visible) then
			local v108 = workspace:GetServerTimeNow()
			if v108 >= p_u_62.startsAt and p_u_62.endsAt > v108 then
				v_u_65.pending = true
				v_u_93.Rotation = v_u_5.angle(p_u_62, v108)
				task.spawn(function()
					-- upvalues: (ref) v_u_1, (ref) v_u_7, (ref) v_u_65, (ref) v_u_107, (ref) p_u_60
					local function v109()
						-- upvalues: (ref) v_u_1, (ref) v_u_7, (ref) v_u_65
						return v_u_1.Command:InvokeServer(v_u_7:GenerateGUID(false), "NyeTap", {
							["battleId"] = v_u_65.battle,
							["serial"] = v_u_65.serial
						})
					end
					local v110, v111 = pcall(v109)
					if v110 and (type(v111) == "table" and v111.ok) then
						if v111.state then
							p_u_60:Apply(v111.state)
						end
						local v112 = v111.result
						if v_u_107() and (v112 and (v112.accepted == false and v112.reason == "ready")) then
							v_u_65.pending = false
						end
					elseif v_u_107() then
						v_u_65.pending = false
						v_u_65.busyUntil = workspace:GetServerTimeNow() + 0.75
					end
				end)
			end
		else
			return
		end
	end
	local v_u_115 = v_u_3.Button(v_u_77, "StopClock", v_u_63 and "\224\185\128\224\184\149\224\184\163\224\184\181\224\184\162\224\184\161\224\184\149\224\184\177\224\184\167" or "READY", 369, 260, 394, 92, function(p114)
		-- upvalues: (copy) v_u_113
		if not p114 or p114.UserInputType ~= Enum.UserInputType.Touch and p114.UserInputType ~= Enum.UserInputType.MouseButton1 then
			v_u_113()
		end
	end, v_u_13, 31)
	v_u_115.AutoLocalize = false
	v_u_115.InputBegan:Connect(function(p116)
		-- upvalues: (copy) v_u_113
		if p116.UserInputType == Enum.UserInputType.Touch or p116.UserInputType == Enum.UserInputType.MouseButton1 then
			v_u_113()
		end
	end)
	local v_u_117 = nil
	local v_u_118 = nil
	local function v142() -- name: update
		-- upvalues: (copy) v_u_107, (copy) p_u_60, (copy) v_u_65, (copy) v_u_64, (copy) p_u_62, (ref) v_u_118, (copy) v_u_91, (copy) v_u_63, (ref) v_u_19, (ref) v_u_15, (copy) v_u_92, (copy) v_u_93, (ref) v_u_5, (ref) v_u_117, (copy) v_u_94, (ref) v_u_13, (ref) v_u_16, (ref) v_u_9, (ref) v_u_17, (ref) v_u_18, (ref) v_u_14, (ref) v_u_2, (ref) v_u_115, (copy) v_u_104
		if v_u_107() then
			local v119 = p_u_60.overlay
			if v119 then
				v119 = p_u_60.modalPage == "ny_exit"
			end
			local v120 = not v119
			if v_u_64.Visible ~= v120 then
				v_u_64.Visible = v120
			end
			local v121 = workspace:GetServerTimeNow()
			local v122 = p_u_62.endsAt - v121
			local v123 = math.max(0, v122)
			local v124 = v123 * 10
			local v125 = math.ceil(v124)
			if v125 ~= v_u_118 then
				v_u_118 = v125
				v_u_91.Text = string.format("%.1f", v125 / 10) .. (v_u_63 and " \224\184\167\224\184\180" or "s")
				v_u_91.TextColor3 = v123 <= 2 and v_u_19 or v_u_15
				local v126 = v_u_92
				local v127 = UDim2.fromScale
				local v128 = v123 / (p_u_62.endsAt - p_u_62.startsAt)
				v126.Size = v127(math.clamp(v128, 0, 1), 1)
				v_u_92.BackgroundColor3 = v_u_91.TextColor3
			end
			if not v_u_65.pending then
				local v129 = v_u_93
				local v130 = v_u_5.angle
				local v131 = p_u_62
				local v132 = p_u_62.startsAt
				local v133 = p_u_62.endsAt
				v129.Rotation = v130(v131, (math.clamp(v121, v132, v133)))
			end
			local v134 = v_u_65.pending and "sent" or (v121 < p_u_62.startsAt and "ready" or (v123 <= 0 and "timeout" or (v_u_65.busyUntil and v121 < v_u_65.busyUntil and "busy" or v_u_5.zone(p_u_62, v121))))
			if v134 ~= v_u_117 then
				v_u_117 = v134
				local v135, v136, v137, v138
				if v134 == "ready" then
					v135 = v_u_94 and (p_u_62.lastResult == "late" and (v_u_63 and "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178 \224\184\165\224\184\173\224\184\135\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "TIME UP  /  TRY AGAIN") or (v_u_63 and "\224\184\158\224\184\165\224\184\178\224\184\148 \224\184\165\224\184\173\224\184\135\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "MISS  /  TRY AGAIN")) or (v_u_63 and "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\184\138\224\184\177\224\185\136\224\184\167\224\184\132\224\184\163\224\184\178\224\184\167" or "BATTLE PAUSED")
					v136 = v_u_63 and "\224\185\128\224\184\149\224\184\163\224\184\181\224\184\162\224\184\161\224\184\149\224\184\177\224\184\167" or "GET READY"
					v137 = v_u_13
					v138 = v_u_94 and v_u_19 or v_u_15
				elseif v134 == "sent" or v134 == "timeout" then
					v135 = v134 == "sent" and (v_u_63 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\156\224\184\165" or "CHECKING\226\128\166") or (v_u_63 and "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178" or "TIME UP")
					v137 = v_u_13
					v138 = v_u_16
					v136 = "\226\128\166"
				else
					local v139 = v134 == "perfect" and true or v134 == "good"
					v135 = v134 == "busy" and (v_u_63 and "\224\184\129\224\184\148\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "TAP AGAIN") or (v139 and (v_u_63 and "\224\184\129\224\184\148\224\185\128\224\184\165\224\184\162!" or "NOW!") or (v_u_63 and "\224\184\163\224\184\173\224\185\128\224\184\130\224\185\135\224\184\161\224\185\128\224\184\130\224\185\137\224\184\178\224\185\128\224\184\130\224\184\149\224\184\170\224\184\181" or "WAIT FOR THE COLOR"))
					v136 = v_u_63 and "\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148" or "STOP"
					v137 = v139 and v_u_9("078661") or v_u_9("276EB4")
					v138 = v134 == "perfect" and v_u_17 or (v134 == "good" and v_u_18 or v_u_14)
				end
				v_u_2.PaintButton(v_u_115, v137)
				v_u_115.Text = v136
				v_u_104.Text = v135
				v_u_104.TextColor3 = v138
			end
		else
			if p_u_60.nyDial == v_u_65 then
				local v140 = p_u_60
				local v141 = v140.nyDial
				if not v141 then
					return
				end
				v140.nyDial = nil
				if v141.frame then
					v141.frame:Disconnect()
				end
				v141.shade:Destroy()
			end
			return
		end
	end
	v_u_64.Parent = p_u_60.gui
	v142()
	if p_u_60.nyDial == v_u_65 then
		v_u_65.frame = v_u_6.PreRender:Connect(v142)
	end
end
function v8.sync(p144, p145) -- name: sync
	-- upvalues: (copy) v_u_143
	local v146 = p145 and (p145.mode == "ny_last_hour" and not (p145.done or p144.riftBattle))
	if v146 then
		v146 = p145.ny
	end
	local v147 = p144.nyDial and (not v146 or (not v146.open or (p144.nyDial.battle ~= p145.id or p144.nyDial.serial ~= v146.serial))) and p144.nyDial
	if v147 then
		p144.nyDial = nil
		if v147.frame then
			v147.frame:Disconnect()
		end
		v147.shade:Destroy()
	end
	if v146 and (v146.open and (v146.startsAt and (v146.endsAt and not p144.nyDial))) then
		v_u_143(p144, p145, v146)
	end
end
return v8
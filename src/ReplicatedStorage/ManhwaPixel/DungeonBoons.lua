-- Path : ReplicatedStorage.ManhwaPixel.DungeonBoons
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = game:GetService("TweenService")
local v_u_5 = v_u_1.BoonRules
local v_u_6 = v_u_3.C
local v_u_7 = Color3.fromHex
local v_u_8 = Enum.TextXAlignment.Center
local v_u_9 = {}
local v_u_10 = {
	["attack"] = {
		["stat"] = "ATK",
		["title"] = "TEAM ATK",
		["effect"] = "Stronger hits",
		["action"] = "BOOST ATTACK",
		["accent"] = nil,
		["face"] = nil,
		["glow"] = nil,
		["dark"] = nil,
		["accent"] = v_u_7("ffba62"),
		["face"] = v_u_7("cc4825"),
		["glow"] = v_u_7("a43924"),
		["dark"] = v_u_7("391631")
	},
	["health"] = {
		["stat"] = "HP",
		["title"] = "MAX HP",
		["effect"] = "Heal 25% now",
		["action"] = "BOOST HEALTH",
		["accent"] = nil,
		["face"] = nil,
		["glow"] = nil,
		["dark"] = nil,
		["accent"] = v_u_7("63ffe1"),
		["face"] = v_u_7("087e75"),
		["glow"] = v_u_7("126977"),
		["dark"] = v_u_7("0c2949")
	}
}
local function v_u_19(p11, p12, p13) -- name: percent
	-- upvalues: (copy) v_u_5
	local v14 = p13 and p13 * p12 * 10
	if not v14 then
		local v15 = ((1 + v_u_5[p11] / 100) ^ p12 - 1) * 1000
		v14 = math.round(v15)
	end
	local v16 = "+"
	if v14 % 10 ~= 0 then
		v18 = string.format("%.1f", v14 / 10)
		return v16 .. v18 .. "%"
	end
	local v17 = v14 / 10
	local v18 = tostring(v17)
	if v18 then
		return v16 .. v18 .. "%"
	end
	v18 = string.format("%.1f", v14 / 10)
	return v16 .. v18 .. "%"
end
local function v_u_56(p_u_20, p_u_21, p_u_22, p23, p24) -- name: card
	-- upvalues: (copy) v_u_10, (copy) v_u_3, (copy) v_u_6, (copy) v_u_2, (copy) v_u_7, (copy) v_u_1, (copy) v_u_5, (copy) v_u_8, (copy) v_u_19
	local v25 = v_u_10[p_u_22]
	local v26
	if p_u_22 == "attack" then
		v26 = p_u_21.attack
	else
		v26 = false
	end
	local v27 = v_u_3.Frame(p_u_21.body, "Selected_" .. p_u_22, p23 - 4, 133, 444, 254, v_u_6.gold)
	local v30 = v_u_2.Button(p_u_21.body, "Boon_" .. p_u_22, "", p23, 137, 436, 246, function() -- name: selectBoon
		-- upvalues: (copy) p_u_21, (copy) p_u_22, (copy) p_u_20
		if p_u_21.pick then
			p_u_21.pick(p_u_21, p_u_22)
			return
		else
			local v28 = p_u_20.b
			if not p_u_20.busy and (p_u_20.boonPage == p_u_21 and (v28 and (v28.id == p_u_21.id and (v28.wave == p_u_21.floor and v28.choice)))) then
				p_u_20:Request("Choose", {
					["choice"] = p_u_22,
					["battleId"] = p_u_21.id,
					["floor"] = p_u_21.floor
				}, nil, function(p29)
					-- upvalues: (ref) p_u_20, (ref) p_u_21
					if p_u_20.boonPage == p_u_21 and p29 ~= "NO CHOICE AVAILABLE" then
						p_u_20:Toast(p29, true)
					end
				end)
			end
		end
	end, v25.accent)
	local v31 = v_u_3.Frame(v30, "Art", 0, 0, 424, 180, v_u_7("ffffff"))
	local v32 = Instance.new("UIGradient")
	v32.Color = ColorSequence.new(v25.glow, v25.dark)
	v32.Rotation = 16
	v32.Parent = v31
	local v33 = v_u_3.Frame(v31, "Emblem", 37, 25, 86, 86, v25.accent)
	v33.Rotation = 45
	v_u_3.Frame(v33, "Inner", 4, 4, 78, 78, v25.dark)
	local v34 = v_u_3.Icon(v31, v_u_1.Assets.Stats, v_u_1.StatIcons[v25.stat], 30, 18, 100)
	v34.Name = "BoonIcon"
	v_u_2.EnterArt(v34, 0, 12)
	local v35 = v25.accent
	v_u_3.Frame(v31, "Spark", 17, 30, 12, 4, v35)
	v_u_3.Frame(v31, "Spark", 21, 26, 4, 12, v35)
	local v36 = v25.accent
	v_u_3.Frame(v31, "Spark", 121, 105, 16, 4, v36)
	v_u_3.Frame(v31, "Spark", 127, 99, 4, 16, v36)
	local v37 = v_u_6.silver
	v_u_3.Frame(v31, "Spark", 123, 19, 8, 4, v37)
	v_u_3.Frame(v31, "Spark", 125, 17, 4, 8, v37)
	local v38 = "+" .. (v26 or v_u_5[p_u_22]) .. "%"
	local v39 = v25.accent
	v_u_2.Text(v31, "Bonus", v38, 151, 5, 264, 54, 42, v39, v_u_8)
	local v40 = v25.title
	local v41 = v_u_6.silver
	v_u_2.Text(v31, "Stat", v40, 151, 60, 264, 33, 26, v41, v_u_8)
	local v42 = v25.effect
	local v43 = v_u_6.silver
	v_u_2.Text(v31, "Effect", v42, 151, 96, 264, 31, 20, v43, v_u_8)
	local v44 = v_u_3.Frame(v31, "Stacks", 8, 134, 408, 39, v25.dark)
	local v45 = v_u_3.Frame(v44, "StackBadge", 2, 2, 82, 35, v25.face)
	local v46 = "x" .. p24
	local v47 = v_u_6.silver
	v_u_2.Text(v45, "StackCount", v46, 2, 0, 78, 35, 20, v47, v_u_8)
	local v48 = v_u_19(p_u_22, p24, v26)
	local v49 = v_u_6.silver
	v_u_2.Text(v44, "Current", v48, 90, 1, 134, 36, 20, v49, v_u_8)
	local v50 = v_u_6.gold
	v_u_2.Text(v44, "Arrow", ">", 226, 1, 32, 36, 22, v50, v_u_8)
	local v51 = v_u_19(p_u_22, p24 + 1, v26)
	local v52 = v25.accent
	v_u_2.Text(v44, "Preview", v51, 261, 1, 144, 36, 21, v52, v_u_8)
	local v53 = v_u_3.Frame(v30, "Pick", 0, 180, 424, 54, v25.face)
	v_u_3.Frame(v53, "Edge", 0, 0, 424, 3, v25.accent)
	local v54 = v25.action
	local v55 = v_u_6.silver
	p_u_21[p_u_22] = {
		["ring"] = v27,
		["action"] = v_u_2.Text(v53, "Action", v54, 6, 3, 412, 49, 24, v55, v_u_8)
	}
end
local function v_u_78(p57, p58) -- name: summary
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_6, (copy) v_u_2, (copy) v_u_8, (copy) v_u_5, (copy) v_u_1
	local v59 = 0
	local v60 = 0
	local v61 = 0
	local v62 = 0
	for _, v63 in ipairs(p58.units) do
		if v63.side ~= 1 or v63.summoned then
			continue
		end
		local v64 = v63.hp
		v59 = v59 + math.max(0, v64)
		v60 = v60 + v63.maxHp
		v61 = v61 + 1
		if v63.hp <= 0 then
			continue
		end
		v62 = v62 + 1
	end
	local v65 = v_u_3.Frame(p57, "RunStatus", 24, 49, 892, 70, v_u_7("0b142e"))
	local v66 = "FLOOR " .. p58.wave .. " CLEARED"
	local v67 = v_u_6.gold
	v_u_2.Text(v65, "Floor", v66, 10, 6, 420, 32, 23, v67, v_u_8)
	for v68 = 1, v_u_5.floors do
		local v69 = (v68 - 1) * 20 + 14
		local v70 = (v68 - 1) / 5
		local v71 = v69 + math.floor(v70) * 5
		v_u_3.Frame(v65, "Step" .. v68, v71, 47, 17, 10, v68 <= p58.wave and v_u_6.gold or v_u_7("3b4667"))
	end
	v_u_3.Icon(v65, v_u_1.Assets.Stats, v_u_1.StatIcons.HP, 464, 12, 44)
	local v72 = v_u_6.silver
	v_u_2.Text(v65, "Team", "TEAM HP", 509, 4, 138, 33, 20, v72, v_u_8)
	local v73 = v59 * 100 / math.max(1, v60)
	local v74 = math.floor(v73) .. "%"
	local v75 = v_u_6.green
	v_u_2.Text(v65, "HP", v74, 647, 4, 97, 33, 21, v75, v_u_8)
	local v76 = v62 .. " / " .. v61
	local v77 = v_u_6.silver
	v_u_2.Text(v65, "Alive", v76, 747, 4, 127, 33, 20, v77, v_u_8)
	v_u_3.Bar(v65, 512, 41, 358, 19, v59, v60, v_u_6.green)
end
local function v_u_91(p79, p80) -- name: refresh
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_10, (copy) v_u_6, (copy) v_u_4
	local v81 = (p80.auto or p79.partyHint ~= nil) and not p80.paused
	if v81 then
		v81 = not p80.lootBlocked
	end
	local v82 = p80.boonLeft or v_u_5.seconds
	local v83 = v_u_5.seconds
	local v84 = math.clamp(v82, 0, v83)
	local v85
	if v81 then
		v85 = p80.boonPick or v_u_1.DungeonBoon(p80.units)
	else
		v85 = v81
	end
	for v86, v87 in pairs(v_u_10) do
		local v88 = p79[v86]
		v88.ring.Visible = v85 == v86
		v88.action.Text = v85 == v86 and "AUTO IN " .. math.ceil(v84) .. "s" or v87.action
		v88.action.TextColor3 = v85 == v86 and v_u_6.gold or v_u_6.silver
	end
	p79.hint.Text = p79.partyHint or (v81 and "Tap to override AUTO" or "Pick one for this run")
	p79.timer.Visible = v81
	if v81 then
		local v89 = v84 * 880 / v_u_5.seconds
		local v90 = math.round(v89)
		if p79.lastWidth ~= v90 then
			p79.lastWidth = v90
			if p79.tween then
				p79.tween:Cancel()
			end
			p79.tween = v_u_4:Create(p79.fill, TweenInfo.new(0.09, Enum.EasingStyle.Linear), {
				["Size"] = UDim2.fromOffset(v90, 8)
			})
			p79.tween:Play()
		end
	end
end
local function v_u_109(p92, p93, p94) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_78, (copy) v_u_56, (copy) v_u_1, (copy) v_u_3, (copy) v_u_7, (copy) v_u_6, (copy) v_u_8, (copy) v_u_91
	local v95 = v_u_2.Page(p92, "DUNGEON BOON", 940, 482)
	p92.modalPage = p94 and "rift_boon" or "dungeon_boon"
	local v96 = {
		["body"] = v95,
		["id"] = p93.id,
		["floor"] = p93.wave,
		["overlay"] = p92.overlay
	}
	if p94 then
		v96.attack = p94.attack
		v96.pick = p94.pick
		v96.partyHint = p94.partyHint
	else
		p92.boonPage = v96
		if p92.boonReturn then
			p92.boonReturn.Visible = false
		end
	end
	v_u_78(v95, p93)
	local v97 = p93.boons or {
		["attack"] = 0,
		["health"] = 0
	}
	v_u_56(p92, v96, "attack", 24, v97.attack)
	v_u_56(p92, v96, "health", 480, v97.health)
	local v98 = p93.wave + 1
	local v99 = v_u_1.DungeonActs
	local v100 = v98 / 5
	local v101 = v99[math.ceil(v100)]
	local v102 = v_u_3.Frame(v95, "Next", 24, 398, 365, 57, v_u_7("0b142e"))
	local v103 = v98 % 5 == 0
	local v104 = (v103 and "BOSS FLOOR " or "NEXT FLOOR ") .. v98
	local v105 = v103 and v_u_6.orange or v_u_6.cyan
	v_u_2.Text(v102, "NextFloor", v104, 4, 1, 357, 27, 19, v105, v_u_8)
	local v106 = p94 and p94.area or v101.name
	local v107 = v_u_6.silver
	v_u_2.Text(v102, "Area", v106, 4, 28, 357, 27, 17, v107, v_u_8)
	local v108 = v_u_6.silver
	v96.hint = v_u_2.Text(v95, "Hint", "", 398, 397, 518, 60, 21, v108, v_u_8)
	v96.timer = v_u_3.Frame(v95, "Countdown", 28, 461, 884, 10, v_u_6.bg)
	v96.fill = v_u_3.Frame(v96.timer, "TimeLeft", 2, 1, 880, 8, v_u_6.gold)
	v_u_91(v96, p93)
	return v96
end
function v_u_9.Open(p110) -- name: Open
	-- upvalues: (copy) v_u_109
	local v111 = p110.b
	if v111 and (v111.mode == "dungeon" and v111.choice) then
		v_u_109(p110, v111)
	end
end
function v_u_9.Trial(p_u_112, p_u_113, p_u_114, p_u_115) -- name: Trial
	-- upvalues: (copy) v_u_109, (copy) v_u_91, (copy) v_u_2, (copy) v_u_6
	local v_u_116 = nil
	local v_u_117 = nil
	local v_u_118 = nil
	local function v_u_124() -- name: show
		-- upvalues: (copy) p_u_112, (copy) p_u_113, (ref) v_u_117, (ref) v_u_118, (ref) v_u_116, (ref) v_u_109, (copy) p_u_115
		local v119 = p_u_112.riftBattle == p_u_113 and (p_u_113.choice == true and not p_u_113.done) and not (p_u_113.paused or p_u_113.winter)
		if v119 then
			v119 = not p_u_113.eclipse
		end
		if v119 and not p_u_112.overlay then
			v_u_117 = p_u_113.wave
			if v_u_118 then
				v_u_118.Visible = false
			end
			v_u_116 = v_u_109(p_u_112, p_u_113, {
				["attack"] = p_u_115.attack,
				["area"] = p_u_115.area(p_u_113.wave + 1),
				["partyHint"] = p_u_113.partySize and p_u_115.partyHint or nil,
				["pick"] = function(p120, p121) -- name: pick
					-- upvalues: (ref) v_u_116, (ref) p_u_112, (ref) p_u_113, (ref) p_u_115
					local v122 = v_u_116
					if v122 then
						if p_u_112.modalPage == "rift_boon" and p_u_112.overlay == v_u_116.overlay then
							v122 = v_u_116.body.Parent ~= nil
						else
							v122 = false
						end
					end
					if v122 and v_u_116 == p120 then
						local v123 = p_u_112.riftBattle == p_u_113 and p_u_113.choice == true and not p_u_113.done and not (p_u_113.paused or p_u_113.winter)
						if v123 then
							v123 = not p_u_113.eclipse
						end
						if v123 and (p_u_113.wave == p120.floor and p_u_113.id == p120.id) then
							p_u_115.choose(p120.floor, p121)
						end
					end
				end
			})
		end
	end
	return function() -- name: update
		-- upvalues: (ref) v_u_116, (copy) p_u_112, (copy) p_u_113, (ref) v_u_118, (ref) v_u_117, (ref) v_u_91, (copy) v_u_124, (ref) v_u_2, (copy) p_u_114, (ref) v_u_6
		local v125
		if v_u_116 then
			local v126 = p_u_112.riftBattle == p_u_113 and (p_u_113.choice == true and not p_u_113.done) and not (p_u_113.paused or p_u_113.winter)
			if v126 then
				v126 = not p_u_113.eclipse
			end
			local v127
			if v126 then
				local v128 = v_u_116
				if v128 then
					if p_u_112.modalPage == "rift_boon" and p_u_112.overlay == v_u_116.overlay then
						v128 = v_u_116.body.Parent ~= nil
					else
						v128 = false
					end
				end
				if v128 and p_u_113.wave == v_u_116.floor then
					v125 = p_u_112.riftBattle == p_u_113 and (p_u_113.choice == true and not p_u_113.done) and not (p_u_113.paused or p_u_113.winter)
					if v125 then
						v125 = not p_u_113.eclipse
					end
					if v125 then
						if v_u_116 then
							v_u_91(v_u_116, p_u_113)
							return
						elseif v_u_117 == p_u_113.wave or p_u_112.overlay then
							if not (v_u_118 or p_u_112.overlay) then
								v_u_2.Button(p_u_114, "ReopenBoon", "CHOOSE BOON", 0, 0, 356, 82, v_u_124, v_u_6.gold, 24)
								v_u_118 = p_u_114:FindFirstChild("ReopenBoon")
								v_u_118.AnchorPoint = Vector2.new(0.5, 0.5)
								v_u_118.Position = UDim2.fromScale(0.5, 0.46)
								v_u_118.ZIndex = 80
							end
							if v_u_118 then
								v_u_118.Visible = not p_u_112.overlay
							end
						else
							v_u_124()
						end
					else
						if v_u_118 then
							v_u_118.Visible = false
						end
						if not p_u_113.choice then
							v_u_117 = nil
						end
						return
					end
				end
				if v_u_116 then
					if v_u_116.tween then
						v_u_116.tween:Cancel()
					end
					v127 = v_u_116
					if v127 then
						if p_u_112.modalPage == "rift_boon" and p_u_112.overlay == v_u_116.overlay then
							v127 = v_u_116.body.Parent ~= nil
						else
							v127 = false
						end
					end
					v_u_116 = nil
					if v127 then
						p_u_112:Close(true)
					end
				end
			elseif v_u_116 then
				if v_u_116.tween then
					v_u_116.tween:Cancel()
				end
				v127 = v_u_116
				if v127 then
					if p_u_112.modalPage == "rift_boon" and p_u_112.overlay == v_u_116.overlay then
						v127 = v_u_116.body.Parent ~= nil
					else
						v127 = false
					end
				end
				v_u_116 = nil
				if v127 then
					p_u_112:Close(true)
				end
			end
			v125 = p_u_112.riftBattle == p_u_113 and (p_u_113.choice == true and not p_u_113.done) and not (p_u_113.paused or p_u_113.winter)
			if v125 then
				v125 = not p_u_113.eclipse
			end
			if v125 then
				if v_u_116 then
					v_u_91(v_u_116, p_u_113)
					return
				elseif v_u_117 == p_u_113.wave or p_u_112.overlay then
					if not (v_u_118 or p_u_112.overlay) then
						v_u_2.Button(p_u_114, "ReopenBoon", "CHOOSE BOON", 0, 0, 356, 82, v_u_124, v_u_6.gold, 24)
						v_u_118 = p_u_114:FindFirstChild("ReopenBoon")
						v_u_118.AnchorPoint = Vector2.new(0.5, 0.5)
						v_u_118.Position = UDim2.fromScale(0.5, 0.46)
						v_u_118.ZIndex = 80
					end
					if v_u_118 then
						v_u_118.Visible = not p_u_112.overlay
					end
				else
					v_u_124()
				end
			else
				if v_u_118 then
					v_u_118.Visible = false
				end
				if not p_u_113.choice then
					v_u_117 = nil
				end
				return
			end
		else
			v125 = p_u_112.riftBattle == p_u_113 and (p_u_113.choice == true and not p_u_113.done) and not (p_u_113.paused or p_u_113.winter)
			if v125 then
				v125 = not p_u_113.eclipse
			end
			if v125 then
				if v_u_116 then
					v_u_91(v_u_116, p_u_113)
					return
				elseif v_u_117 == p_u_113.wave or p_u_112.overlay then
					if not (v_u_118 or p_u_112.overlay) then
						v_u_2.Button(p_u_114, "ReopenBoon", "CHOOSE BOON", 0, 0, 356, 82, v_u_124, v_u_6.gold, 24)
						v_u_118 = p_u_114:FindFirstChild("ReopenBoon")
						v_u_118.AnchorPoint = Vector2.new(0.5, 0.5)
						v_u_118.Position = UDim2.fromScale(0.5, 0.46)
						v_u_118.ZIndex = 80
					end
					if v_u_118 then
						v_u_118.Visible = not p_u_112.overlay
					end
				else
					v_u_124()
				end
			else
				if v_u_118 then
					v_u_118.Visible = false
				end
				if not p_u_113.choice then
					v_u_117 = nil
				end
				return
			end
		end
	end, function() -- name: close
		-- upvalues: (ref) v_u_116, (copy) p_u_112
		if v_u_116 then
			if v_u_116.tween then
				v_u_116.tween:Cancel()
			end
			local v129 = v_u_116
			if v129 then
				if p_u_112.modalPage == "rift_boon" and p_u_112.overlay == v_u_116.overlay then
					v129 = v_u_116.body.Parent ~= nil
				else
					v129 = false
				end
			end
			v_u_116 = nil
			if v129 then
				p_u_112:Close(true)
			end
		end
	end
end
function v_u_9.Update(p_u_130, p131) -- name: Update
	-- upvalues: (copy) v_u_91, (copy) v_u_2, (copy) v_u_9, (copy) v_u_6
	local v132 = p131 and (p131.mode == "dungeon" and p131.choice)
	if v132 then
		v132 = not p131.done
	end
	local v133 = p_u_130.boonPage
	if v133 then
		if p_u_130.modalPage == "dungeon_boon" and (v132 and (p131.id == v133.id and p131.wave == v133.floor)) then
			v_u_91(v133, p131)
		else
			if v133.tween then
				v133.tween:Cancel()
			end
			p_u_130.boonPage = nil
			if p_u_130.modalPage == "dungeon_boon" then
				p_u_130:Close(true)
			end
		end
	end
	local v134 = v132 and not (p_u_130.overlay or p131.lootBlocked)
	if v134 then
		local v135 = p_u_130.shownChoice
		local v136 = p131.id
		local v137 = p131.wave
		local v138 = p131.choice
		v134 = v135 == v136 .. "/" .. v137 .. "/" .. tostring(v138)
	end
	if v134 and not p_u_130.boonReturn then
		v_u_2.Button(p_u_130.canvas, "ReopenBoon", "CHOOSE BOON", 0, 0, 356, 82, function()
			-- upvalues: (copy) p_u_130, (ref) v_u_9
			if not p_u_130.overlay then
				v_u_9.Open(p_u_130)
			end
		end, v_u_6.gold, 24)
		local v139 = p_u_130.canvas:FindFirstChild("ReopenBoon")
		v139.AnchorPoint = Vector2.new(0.5, 0.5)
		v139.Position = UDim2.fromScale(0.5, 0.46)
		v139.ZIndex = 80
		p_u_130.boonReturn = v139
	end
	if p_u_130.boonReturn then
		p_u_130.boonReturn.Visible = v134 == true
	end
end
return v_u_9
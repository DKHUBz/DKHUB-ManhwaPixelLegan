-- Path : ReplicatedStorage.ManhwaPixel.CombatView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.WinterTicket)
local v_u_3 = require(script.Parent.CombatInk)
local v_u_4 = game:GetService("RunService"):IsStudio()
local function v_u_7(p5, p6) -- name: cueOrder
	if p5.time == p6.time then
		return (p5.seq or (1 / 0)) < (p6.seq or (1 / 0))
	else
		return p5.time < p6.time
	end
end
local v_u_8 = require(script.Parent.Widgets)
local v_u_9 = require(script.Parent.BattleHUD)
local v_u_10 = require(script.Parent.SpriteCrops)
local v_u_11 = require(script.Parent.PetSkinView)
local v_u_12 = require(script.Parent.WinterStyle)
local v_u_13 = require(script.Parent.ResonanceFX)
local v_u_14 = require(script.Parent.MoriHeaven)
local v_u_15 = game:GetService("RunService"):IsStudio()
if v_u_15 then
	v_u_15 = require(script.Parent.ZephyrCombat)
end
local v_u_16 = v_u_1.Heroes.frey
if v_u_16 then
	v_u_16 = require(script.Parent.FreyCombat)
end
local v_u_17 = v_u_1.Heroes.jinhyeok
if v_u_17 then
	v_u_17 = require(script.Parent.JinhyeokCombat)
end
local v_u_18 = v_u_1.Heroes.hanislat
if v_u_18 then
	v_u_18 = require(script.Parent.HanIslatCombat)
end
local v_u_19 = v_u_1.Heroes.yurnet
if v_u_19 then
	v_u_19 = require(script.Parent.YurnetSidCombat)
end
local v_u_20 = v_u_1.Heroes.kangwoo
if v_u_20 then
	v_u_20 = require(script.Parent.KangWooCombat)
end
local v_u_21 = require(script.Parent.CrownDuoFX)
local v_u_22 = require(script.Parent.UrekSource)
local v_u_23 = require(script.Parent.ShinsuKarateFX)
local v_u_24 = require(script.Parent.AscentFX)
local v_u_25 = require(script.Parent.RoseFX)
local v_u_26 = require(script.Parent.ValorFX)
local v_u_27 = require(script.Parent.OriginalVFX)
local v_u_28 = require(script.Parent.AuthoredFX)
local v_u_29 = require(script.Parent.RosterFX)
local v_u_30 = require(script.Parent.PrestigeFX)
local v_u_31 = require(script.Parent.RaidOmenFX)
local v_u_32 = require(script.Parent.RiftV02)
local v_u_33 = require(script.Parent.GateV02)
local v_u_34 = require(script.Parent.CrownV02)
local v_u_35 = require(script.Parent.ModeUltimateV02)
local v_u_36 = require(script.Parent.UltimateStance)
local v_u_37 = require(script.Parent.UltimateCrescendo)
local v_u_38 = require(script.Parent.BossPresence)
local v_u_39 = {}
v_u_39.__index = v_u_39
local v_u_40 = v_u_8.C
function v_u_39.FocusStage(p41, p42, p43) -- name: FocusStage
	local v44 = p41.focusUntil or 0
	local v45 = p43 + 0.09
	local v46 = p42 + math.clamp(v45, 0.7, 3.35)
	p41.focusUntil = math.max(v44, v46)
end
function v_u_39.UpdateFocus(p47, p48, p49, p50, p51) -- name: UpdateFocus
	if not p49 or p51 then
		p47.focusUntil = nil
	end
	local v52 = p49 and not p51
	if v52 then
		v52 = p50 or p47.clock < (p47.focusUntil or 0)
	end
	local v53 = p47.focusPhase or 0
	local v54
	if p49 then
		local v55 = v53 + (v52 and p48 / 0.12 or -p48 / 0.32)
		v54 = math.clamp(v55, 0, 1) or 0
	else
		v54 = 0
	end
	if v53 ~= v54 then
		p47.focusPhase = v54
		p47.focusShade.BackgroundTransparency = 1 - 0.48 * (v54 * v54 * (3 - 2 * v54))
		p47.focusShade.Visible = v54 > 0
	end
end
local v_u_56 = v_u_9.LayoutNotice
local v_u_57 = {
	["dark"] = Color3.fromHex("c39dff"),
	["water"] = Color3.fromHex("70e6ff"),
	["nature"] = Color3.fromHex("91f2bf"),
	["fire"] = Color3.fromHex("ffba8f"),
	["light"] = Color3.fromHex("d7faff")
}
local v_u_58 = require(script.Parent.WorldFX)
local v_u_59 = require(script.Parent.BossAct)
local v_u_60 = require(script.Parent.BossV02)
local function v_u_66(p61, p62) -- name: enemyContact
	-- upvalues: (copy) v_u_1
	if p61.modeUltimate == 55 then
		return p62 and 0.92 or 0.48
	end
	if p61.worldChapter and not p61.summoned then
		return p61.worldChapter >= 19 and (p61.boss and (p62 and 0.97 or 0.32) or (p62 and 0.96 or 0.85)) or (p61.boss and (p62 and 1.208 or 0.32) or (p62 and 0.978 or 0.868))
	end
	if p61.storyRole and p62 then
		return p61.boss and 0.52 or 0.42
	end
	if p61.art == "IronEclipse" then
		return p62 and 0.83 or 0.42
	end
	if not p61.rushBoss then
		return p62 and 0.5 or (p61.raidBoss == "shadow" and (p61.attackCount or 0) % 3 == 1 and 0.3 or (p61.raidBoss and 0.52 or 0.32))
	end
	local v63 = v_u_1.Rush.Bosses[p61.rushBoss]
	if p62 then
		return v63.steps[1][1]
	end
	local v64 = p61.attackCount or 1
	local v65 = (math.max(1, v64) - 1) % #v63.attacks + 1
	return v63.attacks[v65][1][1]
end
function v_u_39.new(p_u_67) -- name: new
	-- upvalues: (copy) v_u_39, (copy) v_u_8, (copy) v_u_40, (copy) v_u_13, (copy) v_u_27, (copy) v_u_28, (copy) v_u_29, (copy) v_u_31, (copy) v_u_37, (copy) v_u_30, (copy) v_u_9
	local v68 = {
		["c"] = nil,
		["views"] = nil,
		["queue"] = nil,
		["seen"] = 0,
		["numbers"] = nil,
		["numberPool"] = nil,
		["particles"] = nil,
		["particlePool"] = nil,
		["ghosts"] = nil,
		["ghostPool"] = nil,
		["projectiles"] = nil,
		["projectilePool"] = nil,
		["rng"] = nil,
		["clock"] = 0,
		["frameSamples"] = nil,
		["cpuSamples"] = nil,
		["metricsAt"] = nil,
		["lastAudio"] = "",
		["c"] = p_u_67,
		["views"] = {},
		["queue"] = {},
		["numbers"] = {},
		["numberPool"] = {},
		["particles"] = {},
		["particlePool"] = {},
		["ghosts"] = {},
		["ghostPool"] = {},
		["projectiles"] = {},
		["projectilePool"] = {},
		["rng"] = Random.new(24),
		["frameSamples"] = {},
		["cpuSamples"] = {},
		["metricsAt"] = os.clock()
	}
	local v69 = v_u_39
	local v_u_70 = setmetatable(v68, v69)
	v_u_70.focusShade = v_u_8.Frame(p_u_67.field, "UltimateShade", -16, -16, 1, 1, Color3.fromRGB(9, 6, 24))
	v_u_70.focusShade.Size = UDim2.new(1, 32, 1, 32)
	v_u_70.focusShade.ZIndex = 0
	v_u_70.focusShade.BackgroundTransparency = 1
	v_u_70.focusShade.Visible = false
	local v71 = p_u_67.field
	local v72 = v_u_8.Frame(v71, "GroundEffects", 0, 0, 1280, 720, v_u_40.bg)
	v72.Size = UDim2.fromScale(1, 1)
	v72.BackgroundTransparency = 1
	v72.ZIndex = 5
	v_u_70.ground = v72
	local v73 = p_u_67.field
	local v74 = v_u_8.Frame(v73, "Actors", 0, 0, 1280, 720, v_u_40.bg)
	v74.Size = UDim2.fromScale(1, 1)
	v74.BackgroundTransparency = 1
	v74.ZIndex = 10
	v_u_70.actors = v74
	local v75 = p_u_67.field
	local v76 = v_u_8.Frame(v75, "VisibleEffects", 0, 0, 1280, 720, v_u_40.bg)
	v76.Size = UDim2.fromScale(1, 1)
	v76.BackgroundTransparency = 1
	v76.ZIndex = 20
	v_u_70.effects = v76
	local v77 = p_u_67.field
	local v78 = v_u_8.Frame(v77, "DamageNumbers", 0, 0, 1280, 720, v_u_40.bg)
	v78.Size = UDim2.fromScale(1, 1)
	v78.BackgroundTransparency = 1
	v78.ZIndex = 30
	v_u_70.text = v78
	v_u_70.ground.Interactable = false
	v_u_70.actors.Interactable = false
	v_u_70.effects.Interactable = false
	v_u_70.resonance = v_u_13.new(v_u_70)
	v_u_70.original = v_u_27.new(v_u_70.effects, v_u_70.actors, function(p79)
		-- upvalues: (copy) v_u_70, (copy) p_u_67
		local v80 = v_u_70.views[p79]
		if v80 and v80.x then
			return v80.x, v80.y
		end
		local v81 = v_u_70.unitMap
		if v81 then
			v81 = v_u_70.unitMap[p79]
		end
		if v81 then
			return p_u_67:Position(v81)
		end
	end, function(p82)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p82]
	end, function()
		-- upvalues: (copy) p_u_67
		return p_u_67.designWidth or 1280, p_u_67.designHeight or 720
	end)
	v_u_70.authored = v_u_28.new(v_u_70.actors, function(p83)
		-- upvalues: (copy) v_u_70
		return v_u_70:Point(p83, true)
	end, function(p84)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p84]
	end)
	v_u_70.rosterFX = v_u_29.new(v_u_70.actors, function(p85)
		-- upvalues: (copy) v_u_70
		return v_u_70:Point(p85, true)
	end, function(p86)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p86]
	end)
	v_u_70.bossFX = require(script.Parent.BossFX).new(v_u_70.effects, function(p87)
		-- upvalues: (copy) v_u_70
		return v_u_70:Point(p87, true)
	end, function(p88)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p88]
	end)
	v_u_70.raidFX = v_u_31.new(v_u_70.effects, function(p89)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p89]
	end)
	v_u_70.crescendo = v_u_37.new(v_u_70.effects, function(p90)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p90]
	end, function(p91, p92)
		-- upvalues: (copy) v_u_70
		return v_u_70:Point(p91, p92)
	end)
	v_u_70.prestige = v_u_30.new(v_u_70.actors, function(p93)
		-- upvalues: (copy) v_u_70
		return v_u_70.views[p93]
	end, function(p94)
		-- upvalues: (copy) v_u_70
		return v_u_70:Point(p94, true)
	end)
	v_u_70.flash = v_u_8.Frame(v_u_70.effects, "ImpactLight", 0, 0, 1280, 720, Color3.fromHex("aacfff"))
	v_u_70.flash.Size = UDim2.fromScale(1, 1)
	v_u_70.flash.BackgroundTransparency = 1
	v_u_70.flash.ZIndex = 1
	v_u_70.bossBanner = v_u_8.Frame(v_u_70.text, "BossMechanicBanner", 0, 0, 480, 52, v_u_40.bg)
	v_u_70.bossBanner.BackgroundTransparency = 0.12
	v_u_70.bossBanner.Visible = false
	v_u_9.SetScale(v_u_70.bossBanner, p_u_67.hudZoom or 1)
	v_u_70.bossBannerTitle = v_u_8.Text(v_u_70.bossBanner, "", 8, 1, 464, 25, 17, v_u_40.gold, Enum.TextXAlignment.Center)
	v_u_70.bossBannerHint = v_u_8.Text(v_u_70.bossBanner, "", 8, 25, 464, 21, 13, v_u_40.silver, Enum.TextXAlignment.Center)
	v_u_70.bossBannerFill = v_u_8.Frame(v_u_70.bossBanner, "ChargeProgress", 0, 48, 480, 4, v_u_40.orange)
	return v_u_70
end
local v_u_95 = require(script.Parent.UD1Art)
local v_u_96 = require(script.Parent.OniField)
local v_u_97 = require(script.Parent.UD1ComboPixels)
local v_u_98 = require(script.Parent.ComboV02)
local v_u_99 = require(script.Parent.NYLastHour.CombatFX)
function v_u_39.Actor(p100, p101) -- name: Actor
	-- upvalues: (copy) v_u_8, (copy) v_u_40, (copy) v_u_1, (copy) v_u_96, (copy) v_u_99, (copy) v_u_9
	if p100.c.rift and p101.side == 2 then
		local v102 = Instance.new("Frame")
		v102.Name = "Target_" .. p101.id
		v102.Visible = false
		v102.Parent = p100.actors
		local v103 = {
			["frame"] = v102,
			["healthFrame"] = Instance.new("Frame"),
			["shadow"] = Instance.new("Frame"),
			["data"] = p101
		}
		v103.shadow.Parent = v102
		v103.healthFrame.Parent = v102
		v103.image = Instance.new("ImageLabel")
		v103.image.Parent = v102
		p100.views[p101.id] = v103
		return v103
	end
	local v104 = v_u_8.Frame(p100.actors, "Unit_" .. p101.id, 0, 0, 170, 180, v_u_40.bg)
	v104.BackgroundTransparency = 1
	v104.AnchorPoint = Vector2.new(0.5, 1)
	local v105 = p101.key or p101.copiedKey
	if v105 then
		v105 = v_u_1.Heroes[p101.key or p101.copiedKey]
	end
	local v106
	if p101.art == "Enemies" then
		v106 = v_u_1.EnemyVisuals[p101.row + 1]
	else
		v106 = false
	end
	local v107 = v106 and v106.art
	if not v107 then
		if p101.awake and v105 then
			v107 = v105.awakeArt or "Awakened"
		else
			v107 = p101.art
		end
	end
	local v108 = v_u_1.HunterLooks[p101.look]
	if v108 and (p101.look ~= "kangwoo" and not v_u_96.owns(p101)) then
		p100.c.audio:WarmSkins(p101.look)
	end
	local v109 = (v_u_99.owns(p100, p101) or v105 and v105.ud1Kit) and v_u_8.Icon(v104, "", 0, 0, 0, 170) or v108 and v_u_8.Icon(v104, v108.idle, 0, 0, 0, 170) or (p100.c.imageStream and p100.c.imageStream.Take(v107, v104) or v_u_8.Icon(v104, v_u_1.Assets[v107], 0, 0, 0, 170))
	local v110 = v_u_8.Frame(p100.text, "Vitals_" .. p101.id, 0, 0, 170, 180, v_u_40.bg)
	v110.BackgroundTransparency = 1
	v110.AnchorPoint = v104.AnchorPoint
	v110.ZIndex = 200
	v_u_9.SetScale(v110, p100.c.hudZoom or 1)
	local v111 = p101.boss and -50 or -10
	local v112, v113 = v_u_8.Bar(v110, 39, v111, 92, 16, 1, 1, p101.side == 1 and v_u_40.green or v_u_40.red)
	v112.Name = "HealthBar"
	local v114 = v_u_8.Text(v112, "", 0, -2, 92, 20, 11, v_u_40.silver, Enum.TextXAlignment.Center)
	local v115
	if p101.element == "neutral" then
		v115 = v_u_8.FitText(v110, "\195\1511", 18, v111 - 2, 20, 20, 13, v_u_40.silver, Enum.TextXAlignment.Center, 13, "NeutralIcon", false)
	else
		v115 = v_u_8.Icon(v110, v_u_1.Assets.Badges, v_u_1.ElementIcons[p101.element] or 9, 18, v111 - 2, 18)
	end
	v115.Name = "Element_" .. p101.element
	v115:SetAttribute("Element", p101.element)
	local v116, v117 = v_u_8.Bar(v110, 39, v111 + 18, 92, 8, 0, 100, v_u_40.cyan)
	v116.Name = "SpecialEnergy"
	v116:SetAttribute("MaxEnergy", 100)
	local v118 = v_u_8.Frame(v110, "StatusIcons", 0, v111 - 25, 170, 22, v_u_40.bg)
	v118.BackgroundTransparency = 1
	if p101.elite then
		v_u_8.Text(v110, p101.worldChapter and p101.name or "ELITE / " .. p101.name, -52, v111 - 48, 274, 22, 12, v_u_40.orange, Enum.TextXAlignment.Center)
	end
	if p101.raidBoss then
		v_u_8.Text(v110, p101.name, -50, v111 - 48, 163, 22, 13, v_u_40.gold, Enum.TextXAlignment.Right)
		v_u_8.Text(v110, string.upper(p101.element), 120, v111 - 48, 104, 22, 13, v_u_40.silver).Name = "RaidBossElement"
		v115.Size = UDim2.fromOffset(26, 26)
		v115.Position = UDim2.fromOffset(9, v111)
	elseif p101.boss then
		local v119 = v_u_8.Text
		local v120
		if p100.packet.mode == "dummy" then
			v120 = p100.c.hudThai and "\224\184\171\224\184\184\224\185\136\224\184\153\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154" or "TRAINING DUMMY"
		else
			v120 = p101.name
		end
		v119(v110, v120, -55, v111 - 48, 280, 22, 12, v_u_40.gold, Enum.TextXAlignment.Center)
	end
	local v121 = v_u_8.Frame(p100.ground, "Shadow_" .. p101.id, 0, 0, 75, 14, Color3.fromRGB(2, 5, 14))
	v121.AnchorPoint = Vector2.new(0.5, 0.5)
	v121.BackgroundTransparency = 0.45
	local v122 = Instance.new("UICorner")
	v122.CornerRadius = UDim.new(1, 0)
	v122.Parent = v121
	local v123 = {
		["healthFrame"] = v110,
		["frame"] = v104,
		["image"] = v109,
		["texture"] = v_u_1.Assets[v107],
		["bar"] = v112,
		["hp"] = v114,
		["fill"] = v113,
		["energy"] = v116,
		["ef"] = v117,
		["status"] = v118,
		["statusIcons"] = {},
		["shadow"] = v121,
		["data"] = p101,
		["displayHP"] = p101.hp
	}
	v_u_9.Vitals(v123, v115, p100.packet)
	if p101.element2 and (p101.element2 ~= p101.element and v_u_1.ElementIcons[p101.element2]) then
		local v124 = v115.Size.X.Offset
		local v125 = v_u_8.Icon(v110, v_u_1.Assets.Badges, v_u_1.ElementIcons[p101.element2], v115.Position.X.Offset - v124 - 2, v115.Position.Y.Offset, v124)
		v125.Name = "Element_" .. p101.element2
		v125:SetAttribute("Element", p101.element2)
	end
	p100.views[p101.id] = v123
	v_u_96.attach(p100, v123, p101)
	return v123
end
local function v_u_132(p126, p127, p128) -- name: setSnapshot
	local v129 = p126.data
	if v129 and (v129.poseAt ~= p127.poseAt or v129.pose ~= p127.pose) then
		local v130 = p127.poseAt or 0
		if p128 < v130 and (v129.poseAt or 0) < v130 then
			local v131 = p126.pendingPoses or {}
			p126.pendingPoses = v131
			if #v131 >= 4 then
				table.remove(v131, 1)
			end
			v131[#v131 + 1] = {
				["untilAt"] = v130,
				["pose"] = v129
			}
		else
			p126.pendingPoses = nil
		end
	end
	p126.data = p127
	p126.retire = nil
end
local function v_u_136(p133, p134) -- name: displayPose
	local v135 = p133.pendingPoses
	if not v135 then
		return p133.data
	end
	while v135[1] do
		if p134 < v135[1].untilAt then
			return v135[1].pose
		end
		table.remove(v135, 1)
	end
	p133.pendingPoses = nil
	return p133.data
end
function v_u_39.Receive(p_u_137, p138) -- name: Receive
	-- upvalues: (copy) v_u_96, (copy) v_u_99, (copy) v_u_32, (copy) v_u_33, (copy) v_u_2, (copy) v_u_19, (copy) v_u_18, (copy) v_u_17, (copy) v_u_20, (copy) v_u_16, (copy) v_u_15, (copy) v_u_98, (copy) v_u_97, (copy) v_u_3, (copy) v_u_14, (copy) v_u_22, (copy) v_u_23, (copy) v_u_95, (copy) v_u_34, (copy) v_u_35, (copy) v_u_58, (copy) v_u_59, (copy) v_u_60, (copy) v_u_132, (copy) v_u_9, (copy) v_u_1, (copy) v_u_8
	if p_u_137.battleId ~= p138.id then
		v_u_96.clear(p_u_137)
		v_u_99.clear(p_u_137)
		p_u_137:UpdateFocus(0, false)
		p_u_137.raidFX:Clear()
		p_u_137.raidImpactSoundAt = nil
		if p_u_137.riftFX then
			p_u_137.riftFX:close()
			p_u_137.riftFX = nil
		end
		p_u_137.riftFX = v_u_32.raid(p_u_137.c, p_u_137.effects, p138)
		if p_u_137.gateFX then
			p_u_137.gateFX:close()
			p_u_137.gateFX = nil
		end
		p_u_137.gateFX = v_u_33.battle(p_u_137.c, p_u_137.effects, p138)
		if p_u_137.petPixels then
			p_u_137.petPixels:close()
			p_u_137.petPixels = nil
		end
		if p_u_137.starfall then
			require(script.Parent.WyrmStarfallFX).clear(p_u_137)
		end
		if p_u_137.trainLights then
			v_u_2.clear(p_u_137)
		end
		if v_u_19 then
			v_u_19.Clear(p_u_137)
		end
		if v_u_18 then
			v_u_18.Clear(p_u_137)
		end
		if v_u_17 then
			v_u_17.Clear(p_u_137)
		end
		if v_u_20 then
			v_u_20.Clear(p_u_137)
		end
		if v_u_16 then
			v_u_16.Clear(p_u_137)
		end
		if v_u_15 then
			v_u_15.Clear(p_u_137)
		end
		v_u_98.Clear(p_u_137)
		v_u_97.Clear(p_u_137)
		v_u_3.Clear(p_u_137)
		p_u_137.resonance:Clear()
		v_u_14.Clear(p_u_137)
		v_u_22.Clear(p_u_137)
		v_u_23.Clear(p_u_137)
		p_u_137.heroCasts = {}
		p_u_137.crescendo:Clear()
		p_u_137.c.audio:ClearHeroSkills()
		for _, v139 in pairs(p_u_137.views) do
			v139.frame:Destroy()
			v139.healthFrame:Destroy()
			v139.shadow:Destroy()
		end
		p_u_137.views = {}
		p_u_137.queue = {}
		p_u_137.seen = 0
		local v140 = p138.time - (p_u_137.c.p.settings.dataSaver and 0.2 or 0.1) * p138.speed
		p_u_137.clock = math.max(0, v140)
		p_u_137.battleId = p138.id
		v_u_95.Clear(p_u_137, p138.units)
		p_u_137.original:Clear()
		p_u_137.authored:Clear()
		p_u_137.rosterFX:Clear()
		p_u_137.bossFX:Clear()
		p_u_137.prestige:Clear()
		p_u_137.shakeAt = nil
		p_u_137.flashAt = nil
		p_u_137.shakePower = nil
		p_u_137.shaking = false
		p_u_137.c.field.Position = UDim2.fromOffset(0, 0)
		p_u_137.c:ClearCutins()
		for _, v141 in ipairs(p_u_137.numbers) do
			v141.gui.Visible = false
			local v142 = p_u_137.numberPool
			table.insert(v142, v141)
		end
		local v143 = p_u_137.numbers
		table.clear(v143)
		p_u_137.lastNumber = nil
		for _, v144 in ipairs(p_u_137.particles) do
			v144.gui.Visible = false
			local v145 = p_u_137.particlePool
			table.insert(v145, v144)
		end
		local v146 = p_u_137.particles
		table.clear(v146)
		for _, v147 in ipairs(p_u_137.projectiles) do
			v147.image.Visible = false
			local v148 = p_u_137.projectilePool
			table.insert(v148, v147)
		end
		local v149 = p_u_137.projectiles
		table.clear(v149)
		for _, v150 in ipairs(p_u_137.abilityNames or {}) do
			v150.gui.Visible = false
			local v151 = p_u_137.abilityNamePool
			table.insert(v151, v150)
		end
		p_u_137.abilityNames = {}
	end
	v_u_34.bind(p_u_137, p138)
	v_u_35.bind(p_u_137, p138)
	v_u_58.bind(p_u_137, p138)
	local v152 = p_u_137.packet
	local v153 = p_u_137.unitMap
	local v154 = p_u_137.c.p.settings
	local v155
	if v154.sfx == false then
		v155 = false
	else
		v155 = (v154.sfxVolume or 8) > 0
	end
	local v156 = not v152 or ((v152.id ~= p138.id or (#v152.units ~= #p138.units or p_u_137.warmFx ~= v154.fx)) and true or p_u_137.warmSound ~= v155)
	p_u_137.packet = p138
	p_u_137.receivedAt = os.clock()
	p_u_137.unitMap = {}
	for _, v157 in ipairs(p138.units) do
		local v158
		if v153 then
			v158 = v153[v157.id]
		else
			v158 = v153
		end
		v156 = v156 or ((not v158 or (v158.key ~= v157.key or (v158.awake ~= v157.awake or (v158.look ~= v157.look or (v158.slot ~= v157.slot or (v158.side ~= v157.side or (v158.copiedKey ~= v157.copiedKey or (v158.summoned ~= v157.summoned or (v158.teamUp ~= v157.teamUp or v158.arenaNPC ~= v157.arenaNPC))))))))) and true or (v158.hp > 0 ~= (v157.hp > 0) and true or v156))
		if not v_u_99.boss(p_u_137, v157) and v_u_59.get(v157, p138.mode, p138.diff) then
			if v154.fx then
				v_u_60.warm(p_u_137.bossFX)
			end
			if v155 then
				v_u_60.audioWarm(p_u_137.c.audio)
			end
		end
		local v159 = p_u_137.views[v157.id]
		if v159 and (v159.data.key ~= v157.key or (v159.data.element ~= v157.element or (v159.data.element2 ~= v157.element2 or (v159.data.awake ~= v157.awake or v159.data.look ~= v157.look)))) then
			v_u_96.detach(p_u_137, v159)
			v159.frame:Destroy()
			v159.healthFrame:Destroy()
			v159.shadow:Destroy()
			p_u_137.views[v157.id] = nil
			p_u_137.heroCasts[v157.id] = nil
		end
		p_u_137.unitMap[v157.id] = v157
		local v160 = p_u_137.views[v157.id] or p_u_137:Actor(v157)
		v_u_132(v160, v157, p_u_137.clock)
		if p_u_137.c.rift and v157.side == 2 then
			v160.healthFrame.Visible = false
		else
			if v160.lastHP ~= v157.hp or v160.lastMaxHP ~= v157.maxHp then
				v160.hp.Text = v_u_9.Health(v160, v157)
				v160.bar:SetAttribute("HP", v157.hp)
				v160.lastHP = v157.hp
			end
			if v160.lastMaxHP ~= v157.maxHp then
				v160.bar:SetAttribute("MaxHP", v157.maxHp)
				v160.lastMaxHP = v157.maxHp
			end
			if v160.lastShield ~= v157.shield then
				v160.bar:SetAttribute("Shield", v157.shield)
				v160.lastShield = v157.shield
			end
			if v160.lastEnergy ~= v157.energy then
				local v161 = v160.ef
				local v162 = UDim2.fromOffset
				local v163 = v160.hpWidth
				local v164 = v157.energy / 100
				v161.Size = v162(v163 * math.clamp(v164, 0, 1), 4)
				v160.energy:SetAttribute("Energy", v157.energy)
				v160.lastEnergy = v157.energy
			end
			local v165 = v160.statusRows
			if not v165 then
				v165 = {}
				v160.statusRows = v165
			end
			local v166 = 0
			for v167, v168 in ipairs(v_u_1.StatusOrder) do
				if not v157.status[v168] and (v168 ~= "shield" or v157.shield <= 0) then
					continue
				end
				v166 = v166 + 1
				local v169 = v165[v166]
				if not v169 then
					v169 = {}
					v165[v166] = v169
				end
				v169.key = v168
				v169.index = v167 - 1
				local v170
				if v168 == "shield" then
					v170 = v157.shieldLeft or 0
				else
					v170 = v157.status[v168].left
				end
				v169.left = v170
			end
			for v171 = #v165, v166 + 1, -1 do
				v165[v171] = nil
			end
			local v172 = #v165 / 6
			local v173 = math.ceil(v172)
			local v174 = math.max(1, v173)
			local v175 = v160.bar.Position.Y.Offset - v174 * 23 - 2
			if v160.statusY ~= v175 then
				v160.statusY = v175
				v160.status.Position = UDim2.fromOffset(0, v175)
				if v157.boss or v157.elite then
					for _, v176 in v160.healthFrame:GetChildren() do
						if not v176:IsA("TextLabel") then
							continue
						end
						v176.Position = UDim2.fromOffset(v176.Position.X.Offset, v175 - 24)
					end
				end
			end
			for v177, v178 in ipairs(v165) do
				local v179 = v160.statusIcons[v177]
				if not v179 then
					local v180 = v_u_8.Icon(v160.status, v_u_1.Assets.Status, v178.index, 0, 0, 21)
					local v181 = Instance.new("TextButton")
					v181.Name = "StatusHelp"
					v181.Size = UDim2.fromScale(1, 1)
					v181.Text = ""
					v181.BackgroundTransparency = 1
					v181.ZIndex = v180.ZIndex + 1
					v181.Parent = v180
					local v_u_182 = v_u_8.Tooltip(v181, "", 320, 76, p_u_137.c.canvas)
					v181.Activated:Connect(function()
						-- upvalues: (copy) p_u_137, (copy) v_u_182
						p_u_137.c.audio:Play("click")
						v_u_182.Toggle()
					end)
					v179 = {
						["image"] = v180,
						["tip"] = v_u_182.tip,
						["help"] = v_u_182
					}
					v160.statusIcons[v177] = v179
				end
				if v179.key ~= v178.key then
					local v183 = require(script.Parent.StatusCrops)[v178.index + 1]
					v179.image.ImageRectOffset = Vector2.new(v183.x, v183.y)
					v179.image.ImageRectSize = Vector2.new(v183.s, v183.s)
					v179.image.Name = "Status_" .. v178.key
					v179.image:SetAttribute("Status", v178.key)
					v179.key = v178.key
					v179.seconds = nil
				end
				if v179.left ~= v178.left then
					v179.left = v178.left
					v179.image:SetAttribute("Remaining", v178.left)
				end
				if not v179.image.Visible then
					v179.image.Visible = true
				end
				local v184 = (v177 - 1) / 6
				local v185 = math.floor(v184)
				local v186 = #v165 - v185 * 6
				local v187 = math.min(6, v186)
				v179.image.Position = UDim2.fromOffset((170 - v187 * 23) / 2 + (v177 - 1) % 6 * 23, v185 * 23)
				local v188 = v178.left
				local v189 = math.ceil(v188)
				if v179.seconds == v189 then
					continue
				end
				v179.tip.Text = v_u_1.Statuses[v178.key].name .. " / " .. v189 .. "s\n" .. v_u_1.StatusHelp[v178.key]
				v179.seconds = v189
			end
			for v190 = #v165 + 1, #v160.statusIcons do
				local v191 = v160.statusIcons[v190]
				if not v191.image.Visible then
					continue
				end
				v191.image.Visible = false
				v191.help.Hide()
			end
		end
	end
	for v192, v193 in pairs(p_u_137.views) do
		if p_u_137.unitMap[v192] or v193.retire then
			continue
		end
		v193.retire = p_u_137.clock + 0.4
		v193.deadAt = v193.deadAt or p_u_137.clock
	end
	for _, v194 in ipairs(p138.events) do
		if v194.seq <= p_u_137.seen then
			continue
		end
		p_u_137.seen = v194.seq
		if v194.time < p138.time - 1.5 then
			continue
		end
		if v194.kind == "ud1_skill" and (p_u_137.views[v194.a] and p_u_137.views[v194.a].data.key == "ud1_tide") then
			p_u_137.views[v194.a].tideSkillAt = v194.castAt or v194.time
		end
		local v195 = p_u_137.queue
		table.insert(v195, v194)
	end
	if v156 then
		for _, v196 in ipairs(p138.units) do
			if v196.key ~= "night_dispatch" then
				continue
			end
			v_u_2.prepare(p_u_137, v196)
		end
		v_u_95.Prime(p_u_137, p138.units)
		if v_u_15 then
			v_u_15.Prime(p_u_137, p138.units)
		end
		if v_u_16 then
			v_u_16.Prime(p_u_137, p138.units)
		end
		if v_u_17 then
			v_u_17.Prime(p_u_137, p138.units)
		end
		if v_u_18 then
			v_u_18.Prime(p_u_137, p138.units)
		end
		if v_u_19 then
			v_u_19.Prime(p_u_137, p138.units)
		end
		if v_u_20 then
			v_u_20.Prime(p_u_137, p138.units)
		end
		v_u_98.Prime(p_u_137, p138.units)
		v_u_99.prime(p_u_137, p138.units)
		if v154.fx and v_u_1.UD1Studio then
			for _, v197 in ipairs(p138.units) do
				if not (v197.teamUp and v_u_1.UD1Combinations.ById[v197.teamUp]) then
					continue
				end
				v_u_97.Prime(p_u_137)
			end
		end
		p_u_137.resonance:WarmDuets()
		v_u_14.Warm(p_u_137)
		v_u_22.Warm(p_u_137)
		v_u_23.Warm(p_u_137)
		p_u_137.warmFx = v154.fx
		p_u_137.warmSound = v155
	end
end
function v_u_39.Point(p198, p199, p200) -- name: Point
	local v201 = p198.views[p199]
	if v201 and v201.x then
		return v201.x, v201.y - (p200 and 0 or 65)
	end
	local v202 = p198.unitMap[p199]
	if not v202 then
		return 650, 500
	end
	local v203, v204 = p198.c:Position(v202)
	return v203, v204 - (p200 and 0 or 65)
end
function v_u_39.Schedule(p205, p206, p207) -- name: Schedule
	local v208 = p205.queue
	table.insert(v208, {
		["time"] = nil,
		["kind"] = "_visual",
		["fn"] = nil,
		["time"] = p206,
		["fn"] = p207
	})
end
function v_u_39.Burst(p209, p210, p211, p212, p213, p214) -- name: Burst
	-- upvalues: (copy) v_u_8
	if p212.R > p212.G * 1.18 and p212.R > p212.B * 1.04 then
		p212 = Color3.fromRGB(255, 220, 110)
	end
	for v215 = 1, p213 do
		if #p209.particles >= 56 then
			break
		end
		local v216 = table.remove(p209.particlePool)
		if not v216 then
			local v217 = v_u_8.Frame(p209.effects, "HitSpark", 0, 0, 3, 3, p212)
			v217.ZIndex = 110
			v216 = {
				["gui"] = v217
			}
		end
		local v218 = p209.rng:NextNumber(-3.141592653589793, 3.141592653589793)
		local v219 = p209.rng:NextNumber(55, p214 or 180)
		v216.x = p210
		v216.y = p211
		v216.vx = math.cos(v218) * v219
		v216.vy = math.sin(v218) * v219 - 35
		v216.age = 0
		v216.life = p209.rng:NextNumber(0.18, 0.4)
		local v220 = v216.gui
		local v221
		if v215 <= 2 then
			v221 = Color3.new(1, 1, 1) or p212
		else
			v221 = p212
		end
		v220.BackgroundColor3 = v221
		v216.gui.BackgroundTransparency = 0
		v216.gui.Size = UDim2.fromOffset(v215 <= 2 and 10 or 6, 2)
		v216.gui.Rotation = math.deg(v218)
		v216.gui.Visible = true
		local v222 = p209.particles
		table.insert(v222, v216)
	end
end
function v_u_39.Number(p223, p224, p225, p226) -- name: Number
	-- upvalues: (copy) v_u_8, (copy) v_u_40
	if p223.c.p.settings.nums then
		if (p224.n or 0) <= 0 then
			if (p224.absorbed or 0) > 0 then
				p223:Word("BLOCK " .. v_u_8.Number(p224.absorbed), p224.t, v_u_40.cyan)
			end
			return
		else
			local v227 = p224.kind == "heal"
			local v228 = p223.lastNumber
			if v228 and (v228.id == p224.t and (v228.heal == v227 and p223.clock - v228.at < 0.065)) then
				v228.amount = v228.amount + p224.n
				v228.gui.Text = (v227 and "+" or "") .. v_u_8.Number(v228.amount)
				return
			elseif #p223.numbers < 24 then
				local v229 = table.remove(p223.numberPool) or {
					["gui"] = v_u_8.Text(p223.text, "", 0, 0, 130, 32, 18, v_u_40.silver, Enum.TextXAlignment.Center)
				}
				v229.id = p224.t
				v229.amount = p224.n
				v229.heal = v227
				v229.x = p225 - 65 + p223.rng:NextInteger(-12, 12)
				v229.y = p226 - 42
				v229.age = 0
				v229.at = p223.clock
				v229.gui.Text = (v227 and "+" or "") .. v_u_8.Number(p224.n)
				v229.gui.TextSize = p224.crit and 27 or (v227 and 17 or 20)
				v229.gui.TextColor3 = v227 and v_u_40.green or (p224.crit and Color3.fromHex("dbb8ff") or v_u_40.silver)
				v229.gui.TextTransparency = 0
				v229.gui.TextStrokeTransparency = 0
				v229.gui.Visible = true
				local v230 = p223.numbers
				table.insert(v230, v229)
				p223.lastNumber = v229
			end
		end
	else
		return
	end
end
function v_u_39.Word(p231, p232, p233, p234) -- name: Word
	-- upvalues: (copy) v_u_8, (copy) v_u_40
	if p231.c.p.settings.nums and #p231.numbers < 24 then
		local v235, v236 = p231:Point(p233)
		local v237 = table.remove(p231.numberPool) or {
			["gui"] = v_u_8.Text(p231.text, "", 0, 0, 130, 32, 18, v_u_40.silver, Enum.TextXAlignment.Center)
		}
		v237.id = p233
		v237.amount = 0
		v237.heal = false
		v237.at = -10
		v237.x = v235 - 65
		v237.y = v236 - 42
		v237.age = 0
		v237.gui.Text = p232
		v237.gui.TextColor3 = p234
		v237.gui.TextSize = 16
		v237.gui.TextTransparency = 0
		v237.gui.TextStrokeTransparency = 0
		v237.gui.Visible = true
		local v238 = p231.numbers
		table.insert(v238, v237)
	end
end
function v_u_39.AbilityName(p239, p240, p241) -- name: AbilityName
	-- upvalues: (copy) v_u_8, (copy) v_u_40, (copy) v_u_57
	p239.abilityNames = p239.abilityNames or {}
	p239.abilityNamePool = p239.abilityNamePool or {}
	local v242 = nil
	for _, v243 in ipairs(p239.abilityNames) do
		if v243.id ~= p240.id then
			continue
		end
		v242 = v243
	end
	if not v242 then
		if #p239.abilityNames >= 6 then
			return
		end
		v242 = table.remove(p239.abilityNamePool) or {
			["gui"] = v_u_8.Text(p239.text, "", 0, 0, 360, 35, 21, v_u_40.silver, Enum.TextXAlignment.Center)
		}
		local v244 = p239.abilityNames
		table.insert(v244, v242)
	end
	local v245 = 346 / ((utf8.len(p241) or #p241) + 1)
	local v246 = math.floor(v245)
	v242.limit = math.clamp(v246, 14, 24)
	v242.gui.TextWrapped = false
	local v247 = v242.gui
	local v248 = v242.limit
	v247.TextSize = math.min(24, v248)
	v242.id = p240.id
	v242.age = 0
	v242.raise = (p240.key == "hanislat" or p240.key == "yurnet") and (p240.awake and p239.c.p.settings.fx) and 48 or (p240.boss and 42 or 0)
	v242.gui.Text = p241 .. (p241:sub(-1) == "!" and "" or "!")
	v242.gui.TextColor3 = p240.side == 1 and (v_u_57[p240.element] or v_u_40.cyan) or v_u_40.red
	v242.gui.Visible = true
	v242.gui.TextTransparency = 0
	v242.gui.TextStrokeTransparency = 0
end
function v_u_39.Projectile(p249, p250, p251, p252) -- name: Projectile
	-- upvalues: (copy) v_u_8, (copy) v_u_1, (copy) v_u_57, (copy) v_u_40
	if #p249.projectiles < 10 then
		local v253 = table.remove(p249.projectilePool)
		if not v253 then
			v253 = {
				["image"] = v_u_8.Icon(p249.effects, v_u_1.Assets.Glyphs, 0, 0, 0, 32)
			}
			v253.image.AnchorPoint = Vector2.new(0.5, 0.5)
			v253.image.ZIndex = 95
		end
		v253.a = p250.id
		v253.t = p251.id
		v253.at = p252
		v253.life = 0.32
		v253.color = v_u_57[p250.element] or v_u_40.cyan
		v253.image.ImageColor3 = v253.color
		v253.image.Visible = true
		v253.image.ImageTransparency = 0
		local v254 = p249.projectiles
		table.insert(v254, v253)
	end
end
function v_u_39.HeroUltimate(p_u_255, p_u_256, p_u_257, p_u_258, p259, p_u_260) -- name: HeroUltimate
	-- upvalues: (copy) v_u_21, (copy) v_u_14, (copy) v_u_22, (copy) v_u_23, (copy) v_u_13, (copy) v_u_1
	if p_u_256.target ~= p_u_257 then
		p_u_256 = table.clone(p_u_256)
		p_u_256.target = p_u_257
	end
	local v_u_261 = {
		["at"] = p_u_258,
		["profile"] = p_u_260
	}
	p_u_255.heroCasts[p_u_256.id] = v_u_261
	local v262 = p_u_255.c.p.settings
	local v263 = p_u_260.key
	if v_u_21.Has(p_u_256.look) then
		v_u_261.soloFX = v_u_21.Begin(p_u_255, p_u_256, p_u_257, p_u_258, true)
		v_u_261.soloAudio = p_u_255.c.audio:SkinCue(p_u_256, "charge", p_u_258) ~= nil
	elseif v263 == "sage" then
		local v264, v265 = v_u_14.Begin(p_u_255, p_u_256, p_u_257, p_u_258, true)
		v_u_261.soloFX = v264
		v_u_261.soloAudio = v265
	elseif v263 == "urek" then
		local v266, v267 = v_u_22.Begin(p_u_255, p_u_256, p_u_257, p_u_258, true)
		v_u_261.soloFX = v266
		v_u_261.soloAudio = v267
	elseif v_u_23.Supports(v263) then
		local v268, v269 = v_u_23.Begin(p_u_255, p_u_256, p_u_257, p_u_258, true)
		v_u_261.soloFX = v268
		v_u_261.soloAudio = v269
	end
	if (v_u_261.soloAudio or p_u_255.c.audio:HeroSkill(p_u_256, "charge", p_u_258)) and (p_u_255.c.music and v262.sfxVolume > 0) then
		p_u_255.c.music:Duck(0.58)
	end
	local function v271() -- name: release
		-- upvalues: (copy) p_u_255, (ref) p_u_256, (copy) v_u_261, (copy) p_u_258, (copy) p_u_260
		local v270 = p_u_255.unitMap[p_u_256.id]
		if v270 and (v270.hp > 0 and p_u_255.heroCasts[p_u_256.id] == v_u_261) then
			p_u_255.c.audio:HeroSkill(p_u_256, "release", p_u_258 + p_u_260.release)
		end
	end
	if not v_u_261.soloAudio then
		if p_u_255.clock >= p_u_258 + p_u_260.release then
			local v272 = p_u_255.unitMap[p_u_256.id]
			if v272 and (v272.hp > 0 and p_u_255.heroCasts[p_u_256.id] == v_u_261) then
				p_u_255.c.audio:HeroSkill(p_u_256, "release", p_u_258 + p_u_260.release)
			end
		else
			p_u_255:Schedule(p_u_258 + p_u_260.release, v271)
		end
	end
	if v_u_261.soloFX then
		return
	elseif v_u_13.Styles[v263] and not p_u_256.look then
		p_u_255.resonance:cast(p_u_256, p_u_257, p_u_258, p_u_260)
		return
	elseif v262.fx then
		if v_u_1.HunterLooks[p_u_256.look] and p_u_255.views[p_u_256.id] then
			v_u_261.target = p_u_257
			p_u_255.views[p_u_256.id].sigCast = v_u_261
			p_u_255.views[p_u_256.id].sigAttack = nil
		else
			p_u_255.crescendo:Begin(p_u_256, p_u_257, p_u_258, p259)
			if p_u_256.awake then
				p_u_255.prestige.cast:Begin(p_u_256, p_u_258, p259)
				local v_u_273 = p_u_255.rosterFX:BeginAwake(p_u_256, p_u_258, p259)
				if v_u_273 then
					local v_u_274 = v_u_273.finish - v_u_273.lead
					p_u_255:Schedule(v_u_274, function()
						-- upvalues: (copy) p_u_255, (ref) p_u_256, (copy) v_u_261, (copy) p_u_257, (copy) v_u_273, (copy) v_u_274
						local v275 = p_u_255.unitMap[p_u_256.id]
						if v275 and (v275.hp > 0 and (p_u_255.heroCasts[p_u_256.id] == v_u_261 and p_u_255.c.p.settings.fx)) then
							p_u_255.rosterFX:Release(p_u_256, p_u_257, v_u_273, v_u_274)
						end
					end)
				end
			end
			if v263 == "shadow" then
				p_u_255.original:Spawn(p_u_256, p_u_257, p_u_258, false)
			elseif v263 == "sage" then
				p_u_255.authored:Spawn(p_u_256, p_u_257, p_u_258, false)
				if p_u_256.awake then
					p_u_255.authored:Spawn(p_u_256, p_u_257, p_u_258 + 1.12, false, true)
				end
			end
		end
	else
		return
	end
end
function v_u_39.HeroContact(p276, p277, p278, p279, p280) -- name: HeroContact
	-- upvalues: (copy) v_u_40, (copy) v_u_26, (copy) v_u_13, (copy) v_u_1, (copy) v_u_29
	local v281 = p276.heroCasts
	if v281 then
		v281 = p276.heroCasts[p277.id]
	end
	if not v281 or (p279 < v281.at or v281.at + v281.profile.duration + 0.18 < p279) then
		return false
	end
	local v282 = v281.profile
	local v283 = v281.at + v282.last - 0.025 > p279 and (v282.key == "sage" and not p277.awake)
	if v283 then
		v283 = v281.at + 0.82 - 0.025 <= p279
	end
	if v282.key == "johan" and not v283 then
		local v284 = false
		for v285, v286 in pairs(p276.unitMap) do
			if v286.side == p277.side or (v285 == p278 or (v286.hp or 0) <= 0) then
				continue
			end
			v284 = true
		end
		v283 = not v284
	end
	if not v281.soloAudio then
		p276.c.audio:HeroSkill(p277, "impact", p279, v283)
	end
	if v281.soloFX then
		if p277.key == "desir" and (p280 == "guard" and (p276.c.p.settings.fx and p278 ~= p277.id)) then
			local v287, v288 = p276:Point(p278)
			p276:Burst(v287, v288, v_u_40.cyan, 5, 68)
		end
		if p280 == "hit" and p277.key == "johan" then
			v_u_26.Kick437(p276, p277, p278, p279)
		end
		if p280 == "hit" and p277.key == "irene" then
			v_u_26.RelicHit(p276, p277, p278, p279)
		end
		if v283 and not v281.landed then
			v281.landed = true
			if p280 == "hit" and (p276.c.p.settings.fx and p276.c.p.settings.shake) then
				p276.shakeAt = p276.clock
				p276.shakePower = p277.awake and 3.6 or 2.6
			end
		end
		return true
	end
	if v283 and not (v281.finishSound or v281.soloAudio) then
		v281.finishSound = true
		local v289 = p277.role == "healer" and "heal" or (p280 ~= "hit" and p277.role == "tank" and "guard" or p277.element)
		if v289 and (p277.awake and not p277.look) then
			p276.c.audio:Play("finish_" .. v289, true)
		end
	end
	if v_u_13.Styles[v282.key] and not p277.look then
		p276.resonance:Contact(p277, p278, p279, v283)
		if v283 and not v281.landed then
			v281.landed = true
			if p280 == "hit" and (p276.c.p.settings.fx and p276.c.p.settings.shake) then
				p276.shakeAt = p276.clock
				p276.shakePower = p277.awake and 3.6 or 2.6
			end
		end
		return true
	end
	if not p276.c.p.settings.fx then
		return true
	end
	if v283 and (p280 == "hit" and not v281.landed) then
		v281.landed = true
		if p276.c.p.settings.shake then
			p276.shakeAt = p276.clock
			p276.shakePower = p277.awake and 3.4 or 2.6
		end
	end
	if v_u_1.HunterLooks[p277.look] then
		return true
	end
	p276.crescendo:Contact(p277, p278, p279, p280)
	if p277.awake then
		p276.prestige.cast:Contact(p277, p278, p279)
	elseif v_u_29.Rows[v282.key] and v281.accentAt ~= p279 then
		p276.rosterFX:Spawn(p277, p278, p279, true, false, false, {
			["anchor"] = "body",
			["span"] = nil,
			["duration"] = 0.22,
			["span"] = v283 and 102 or 75
		})
		v281.accentAt = p279
	end
	return true
end
local function v_u_476(p_u_290, p291, p292, p293) -- name: signature
	-- upvalues: (copy) v_u_21, (copy) v_u_1
	if v_u_21.Has(p292.look) then
		return
	else
		local v_u_294 = p291.mantle
		if p293 and (not p292.summoned and (p292.look and (p292.hp > 0 and v_u_1.HunterLooks[p292.look]))) then
			if not v_u_294 then
				local v_u_295 = {}
				p291.mantle = v_u_295
				p291.frame.Destroying:Once(function()
					-- upvalues: (ref) v_u_295
					for _, v296 in pairs(v_u_295) do
						v296:Destroy()
					end
				end)
				v_u_294 = v_u_295
			end
			local v297 = p_u_290.reducedLayers
			local v298 = p_u_290.clock
			local v_u_299 = p292.look == "shadow"
			local v300 = p292.side == 1 and 1 or -1
			local v_u_301 = v_u_1.HunterLooks[p292.look].effects
			local v_u_302 = v_u_1.SkinContactArt
			local v_u_303 = p291.sigUsage or {}
			p291.sigUsage = v_u_303
			table.clear(v_u_303)
			local function v322(p304, p305, p306, p307, p308, p309, p310, p311) -- name: draw
				-- upvalues: (copy) v_u_303, (ref) v_u_294, (copy) p_u_290, (copy) v_u_299, (copy) v_u_301, (copy) v_u_302
				if p311 > 0.015 and (p308 >= 1 and p309 >= 1) then
					local v312
					if p305 < 0 then
						v312 = p304 + 6 or p304
					else
						v312 = p304
					end
					local v313 = (v_u_303[v312] or 0) + 1
					v_u_303[v312] = v313
					local v314 = v312 * 100 + v313
					local v315 = v_u_294[v314]
					if not v315 then
						v315 = Instance.new("ImageLabel")
						v315.Name = "SignatureLayer"
						v315.BackgroundTransparency = 1
						v315.AnchorPoint = Vector2.new(0.5, 0.5)
						v315.ResampleMode = Enum.ResamplerMode.Pixelated
						v_u_294[v314] = v315
						local v316 = p305 < 0 and p_u_290.ground or p_u_290.effects
						if v315.Parent ~= v316 then
							v315.Parent = v316
						end
						local v317 = 0
						local v318 = 0
						local v319 = 256
						local v320 = 256
						if p304 == 1 then
							v319 = 512
						elseif p304 == 2 then
							v318 = 256
						elseif p304 == 3 then
							v317 = 256
							v318 = 256
						elseif p304 == 4 then
							v317 = v_u_299 and 0 or 128
							v319 = 128
						elseif p304 == 5 then
							v317 = 256
							v318 = 256
						else
							v318 = 384
							v320 = 128
						end
						local v321 = p304 < 4 and v_u_301 or v_u_302
						if v315.Image ~= v321 then
							v315.Image = v321
						end
						v315.ImageRectOffset = Vector2.new(v317, v318)
						v315.ImageRectSize = Vector2.new(v319, v320)
					end
					v315.ZIndex = math.abs(p305)
					v315.Size = UDim2.fromOffset(p308, p309)
					v315.Position = UDim2.fromOffset(p306, p307)
					v315.Rotation = p310 % 360
					v315.ImageTransparency = 1 - math.clamp(p311, 0, 1)
					v315.Visible = true
				end
			end
			local v323 = p291.x
			local v324 = p291.y - 70
			local v325 = p291.sigCast
			local v326 = v298 * 3.5 + (p292.slot or 0)
			local v327 = math.sin(v326) * 5
			local v328 = v325 and 1.27 or 1
			v322(1, -5, v323, v324 - 10, (v327 + 238) * v328, (v327 + 133) * v328, 0, 0.93)
			v322(3, -6, v323, p291.y - 2, v327 + 182, v327 * 0.4 + 36, 0, 0.82)
			for v329 = 1, 5, v297 and 2 or 1 do
				local v330 = v298 * 1.85 + v329 * 1.256637
				local v331 = (v329 * 0.4 + v298 * 0.74) % 1
				local v332 = v_u_299 and 24 or 35
				local v333 = v_u_299 and 6 or 4
				local v334 = math.sin(v330) > 0.5 and 3 or -7
				local v335 = v323 + math.cos(v330) * 92
				local v336 = v324 + (v_u_299 and 79 - 140 * v331 or math.sin(v330) * 29 + 8)
				local v337 = v_u_299 and 29 or 17
				local v338 = v_u_299 and -65 or math.cos(v330) * 14
				local v339
				if v_u_299 then
					local v340 = v331 * 3.141592653589793
					v339 = math.sin(v340) or 0.86
				else
					v339 = 0.86
				end
				v322(v333, v334, v335, v336, v337, v332, v338, v339)
			end
			local v341 = p291.sigAttack
			if v341 then
				local v342 = v298 - v341.at
				local v343 = v342 / v341.lead
				local v344 = math.clamp(v343, 0, 1)
				local v345 = (v342 - 0.06) / (v341.lead - 0.06)
				local v346 = math.clamp(v345, 0, 1)
				local v347, v348 = p_u_290:Point(v341.target)
				local v349 = v341.x + (v347 - v341.x) * v346
				local v350 = v341.y + (v348 - v341.y) * v346
				local v351 = (v342 - v341.lead) / 0.21
				local v352 = 1 - math.clamp(v351, 0, 1)
				if v342 >= 0 and v352 > 0 then
					if v_u_299 then
						for v353 = -1, 1, 2 do
							local v354 = v353 * 69
							local v355 = 3.141592653589793 * v346
							local v356 = v354 * math.sin(v355)
							v322(6, 5, v349 - 86 * v300, v350 + v356, 310, 83, v353 * v300 * (12 - 24 * v346), v352)
							v322(4, 6, v349, v350 + v356, 79, 172, -90 * v300 + v353 * v300 * (15 - 30 * v346), v352)
						end
					else
						v322(3, 4, v323 + v300 * 50, v324, 230, 225, 90 + v300 * (v344 * 180 - 210), v352)
						v322(6, 5, v349 - 74 * v300, v350, 255, 80, -7 * v300, v352 * 0.9)
						v322(3, 6, v349 - 55 * v300, v350, 185, 218, (v300 < 0 and 180 or 0) + v300 * (v344 * 60 - 56), v352)
					end
				elseif v352 <= 0 then
					p291.sigAttack = nil
				end
			end
			if v325 then
				local v357 = v325.profile
				local v358 = v298 - v325.at
				local v359, v360 = p_u_290:Point(v325.target)
				local v361 = v358 - v357.last
				local v362 = v358 / v357.release
				local v363 = 1 - (1 - math.clamp(v362, 0, 1)) ^ 3
				local v364 = v361 / 0.48
				local v365 = 1 - math.clamp(v364, 0, 1)
				local v366 = p292.awake and 1 or 0.91
				local v367 = p_u_290.c.designWidth or 1280
				local v368 = v359 - v300 * 239
				local v369 = v367 * 0.31
				local v370 = v367 * 0.69
				local v371 = math.clamp(v368, v369, v370)
				local v372 = v360 - 77
				local v373 = (p_u_290.c.designHeight or 720) - 290
				local v374 = math.clamp(v372, 210, v373)
				local v375 = (v358 - v357.release) / (v357.first - v357.release)
				local v376 = math.clamp(v375, 0, 1)
				local v377 = (0.17 + 0.83 * v363) * v366
				local v378 = 1 - 0.22 * v376
				local v379 = v361 / 0.32
				local v380 = v377 * (v378 + 0.3 * (1 - (1 - math.clamp(v379, 0, 1)) ^ 3))
				local v381 = v358 / v357.release
				local v382 = math.min(1, v381)
				if v_u_299 then
					local v383 = (v358 - 0.06) / (0.78 * v357.release)
					local v384 = 1 - (1 - math.clamp(v383, 0, 1)) ^ 3
					local v385 = 410 * v380
					local v386 = v374 - 8
					local v387 = (240 + 730 * v384) * v366
					local v388 = 140 + 270 * v384
					local v389 = 8 * v358
					v322(1, -10, v371, v386, v387, (v388 + math.sin(v389) * 22) * v366, 0, v365)
					local v390 = v358 * 3
					v322(2, -11, v371, v374, v385, v385, math.sin(v390) * 10, v365)
					v322(3, -12, v371, v374, v385 * 1.04, v385 * 1.04, v358 * 210, v365 * 0.82)
					for v391 = 1, 8, v297 and 2 or 1 do
						local v392 = v391 * 3.141592653589793 * 0.25 + v382 * 2.7 + v358 * 0.43
						local v393 = (v358 - (v357.release + (v391 - 1) * 0.09)) / 0.23
						local v394 = math.clamp(v393, 0, 1)
						local v395 = v371 + math.cos(v392) * 222 * v377
						local v396 = v374 + math.sin(v392) * 176 * v377
						local v397 = v360 - v396
						local v398 = v359 - v395
						local v399 = math.atan2(v397, v398)
						local v400 = math.deg(v399) - 90
						local v401 = v394 * v394
						local v402 = v395 + (v359 - v395) * v401
						local v403 = v394 * v394
						v322(4, 7, v402, v396 + (v360 - v396) * v403, 63 * v377, 156 * v377, v400, (1 - v394 * v394) * v363)
					end
					if v357.release < v358 then
						local v404 = (v358 - v357.release) * 570
						v322(3, 9, v359, v360, 415, 345, v404, v376 * v365 * 0.95)
						v322(3, 8, v359, v360, 330, 365, 170 - v404, v376 * v365 * 0.85)
					end
				else
					local v405 = 514 * v380
					local v406 = -235 * (1 - (1 - math.clamp(v382, 0, 1)) ^ 3)
					local v407 = v361 / 0.4
					local v408 = v406 + (1 - (1 - math.clamp(v407, 0, 1)) ^ 3) * 125
					v322(1, -10, v371, v374, 887 * v377, 388 * v377, 0, v365)
					for v409 = 1, 2 do
						local v410 = v409 == 1 and 203 + v408 or 64 + v408 * 2
						local v411 = math.rad(v410)
						local v412 = (v409 == 1 and 72 or 101) * v380
						v322(4, -13, v371 + v412 * math.cos(v411), v374 + v412 * math.sin(v411), v412 * 0.49, v412 * 2.1, math.deg(v411) - 90, v365)
					end
					v322(2, -11, v371, v374, v405, v405, v408, v365)
					v322(3, -12, v371, v374, v405 * 1.02, v405 * 1.02, 12 + v408 * 1.5, v365 * 0.88)
					for v413 = 1, 12, v297 and 2 or 1 do
						local v414 = v413 * 30 + v408
						local v415 = math.rad(v414)
						local v416 = math.cos(v415)
						local v417 = math.sin(v415)
						local v418 = v413 % 3
						local v419 = v357.last - v357.first
						local v420 = v418 * math.max(0, v419) * 0.5
						local v421 = (v358 - v357.release - v420) / (v357.first - v357.release)
						local v422 = math.clamp(v421, 0, 1)
						local v423 = v371 + v416 * 251 * v377
						local v424 = v374 + v417 * 210 * v377
						local v425 = v413 * 30 + v408 + 90
						local v426 = v360 - v424
						local v427 = v359 - v423
						local v428 = math.atan2(v426, v427)
						local v429 = (math.deg(v428) - 90 - v425 + 180) % 360 - 180
						local v430 = v422 * v422
						local v431 = v423 + (v359 - v423) * v430
						local v432 = v422 * v422
						local v433 = v424 + (v360 - v424) * v432
						local v434 = 72 * v377
						local v435 = (124 + 55 * v422) * v377
						local v436 = v422 * 2
						v322(4, 8, v431, v433, v434, v435, v425 + v429 * (1 - (1 - math.clamp(v436, 0, 1)) ^ 3), (1 - v422 ^ 4) * v363)
					end
					local v437 = v359 - v300 * 112
					local v438 = (v358 - v357.release) / 0.24
					local v439 = math.clamp(v438, 0, 1)
					v322(6, 10, v437 + (v359 - v437) * v439, v360 - 12, v367 * 0.85 * v439, 126, -9 * v300, v376 * v365 * 0.9)
					v322(3, 9, v359, v360, 380, 345, 25 + v376 * 196, v376 * v365)
				end
				local v440 = (v361 + 0.23) / 0.23
				local v441 = math.clamp(v440, 0, 1)
				if v361 > -0.23 then
					if v_u_299 then
						for v442 = -1, 1, 2 do
							local v443 = 310 * (1 - v441 * v441)
							local v444 = v361 / 0.34
							local v445 = v443 - (1 - (1 - math.clamp(v444, 0, 1)) ^ 3) * 182
							local v446 = v359 - v442 * v445
							local v447 = v360 - v445 * 0.72
							local v448 = -v442 * 55
							local v449 = v441 * 2
							v322(4, 11, v446, v447, 159, 389, v448, v365 * (1 - (1 - math.clamp(v449, 0, 1)) ^ 3))
							v322(6, 12, v359 - v442 * v445, v360 - v445 * 0.72, 1033 * v441, 119 * v365, v442 * 36, v365 * v441)
						end
					else
						local v450 = v359 - v300 * 19
						local v451 = v360 - 151 - (1 - v441 * v441) * 260
						local v452 = v300 * -7
						local v453 = v441 * 2
						v322(4, 11, v450, v451, 222, 448, v452, v365 * (1 - (1 - math.clamp(v453, 0, 1)) ^ 3))
					end
					if v361 >= 0 then
						local v454 = v361 / 0.53
						local v455 = 1 - (1 - math.clamp(v454, 0, 1)) ^ 3
						v322(3, 12, v359, v360 + 64, 165 + v455 * 779, 52 + v455 * 106, 0, v365)
						v322(5, 13, v359, v360, 286 + v455 * 305, 300 + v455 * 225, 0, v365 ^ 1.85)
						v322(6, 14, v359, v360, v367 * v455, 235 * v365, 0, v365)
						for v456 = 1, 13, v297 and 3 or 1 do
							local v457 = v456 * 2.4
							local v458 = (v456 % 4 * 56 + 185) * v455
							v322(6, 15, v359 + math.cos(v457) * v458, v360 + math.sin(v457) * v458 * 0.7, 85 * v365, 37, math.deg(v457), v365)
						end
					end
				end
				if v361 > 0.54 then
					p291.sigCast = nil
				end
			end
			local v459 = p291.sigHits
			if v459 then
				for v460 = #v459, 1, -1 do
					local v461 = v459[v460]
					local v462 = (v298 - v461.at) / (v461.big and 0.265 or 0.32)
					local v463 = math.clamp(v462, 0, 1)
					if v463 >= 1 then
						table.remove(v459, v460)
					else
						local v464, v465 = p_u_290:Point(v461.id)
						local v466 = v461.big and 1.36 or 1
						local v467 = (1 - v463 * v463) * (v461.big and v_u_299 and 0.62 or 0.95)
						local v468 = v463 * 3
						local v469 = (160 + 189 * (1 - (1 - math.clamp(v468, 0, 1)) ^ 3)) * v466
						local v470 = v461.angle * v300
						v322(6, 16, v464, v465, v469, (1 - v463) * 112, v470, v467)
						if v_u_299 then
							v322(6, 17, v464, v465, v469 * 0.91, 84 * (1 - v463), -v470, v467 * 0.84)
						end
						v322(5, 18, v464, v465, v469 * 0.53, v469 * 0.53, v470, (v461.big and 0.44 or 0.69) * (1 - v463) ^ 2)
						if v461.big and v_u_299 then
							continue
						end
						v322(3, 15, v464, v465, 242 * v466, 207 * v466, v470 + v300 * (v463 * 145 - 90), v467 * 0.87)
					end
				end
			end
			for v471, v472 in pairs(v_u_294) do
				local v473 = v471 % 100
				local v474 = v471 / 100
				if (v_u_303[math.floor(v474)] or 0) >= v473 then
					continue
				end
				v472.Visible = false
			end
		else
			if v_u_294 then
				for _, v475 in pairs(v_u_294) do
					v475:Destroy()
				end
				p291.mantle = nil
				p291.sigUsage = nil
			end
			p291.sigCast = nil
			p291.sigAttack = nil
			p291.sigHits = nil
		end
	end
end
local function v_u_483(p477, p478, p479) -- name: skinStrike
	local v480 = p477.views[p478.id]
	if v480 then
		local v481 = v480.sigHits or {}
		v480.sigHits = v481
		while #v481 >= (p477.reducedLayers and 2 or 5) do
			table.remove(v481, 1)
		end
		v480.swing = (v480.swing or 0) + 1
		local v482 = {
			["at"] = p477.clock,
			["id"] = p479.t,
			["big"] = p479.special,
			["angle"] = (v480.swing % 2 == 0 and 1 or -1) * (24 + v480.swing * 13 % 38)
		}
		table.insert(v481, v482)
	end
end
function v_u_39.Event(p_u_484, p_u_485) -- name: Event
	-- upvalues: (copy) v_u_96, (copy) v_u_99, (copy) v_u_1, (copy) v_u_2, (copy) v_u_58, (copy) v_u_66, (copy) v_u_98, (copy) v_u_97, (copy) v_u_17, (copy) v_u_18, (copy) v_u_19, (copy) v_u_20, (copy) v_u_16, (copy) v_u_15, (copy) v_u_95, (copy) v_u_26, (copy) v_u_21, (copy) v_u_14, (copy) v_u_22, (copy) v_u_23, (copy) v_u_13, (copy) v_u_29, (copy) v_u_40, (copy) v_u_483, (copy) v_u_36, (copy) v_u_57, (copy) v_u_8
	if p_u_485.kind == "_visual" then
		p_u_485.fn()
		return
	else
		local v_u_486 = p_u_484.unitMap[p_u_485.a]
		local v487 = p_u_484.unitMap[p_u_485.t]
		local v488 = p_u_484.c.p.settings
		local v489, v490 = p_u_484:Point(p_u_485.t)
		if v_u_96.event(p_u_484, p_u_485, v_u_486, v487) or v_u_99.event(p_u_484, p_u_485, v_u_486, v487) then
			return
		else
			if p_u_485.kind == "wave" and p_u_484.starfall then
				require(script.Parent.WyrmStarfallFX).clear(p_u_484)
			end
			if v488.fx and (p_u_485.a == "PET" or p_u_485.a == "RIVALPET") and (p_u_484.starfall or p_u_485.kind == "pet_cast" and (p_u_485.pixels and (p_u_485.pixels[1] and p_u_485.pixels[1][1] == "starfall")) or p_u_485.kind == "shield" and p_u_484.c.b.pet == "eclipse_wyrm") then
				require(script.Parent.WyrmStarfallFX).event(p_u_484, p_u_485)
			end
			if p_u_485.kind == "pet_cast" and p_u_485.a == "PET" then
				local v491 = v_u_1.PetById[p_u_484.c.b.pet]
				if v491 and v491.starborn then
					p_u_484.eclipseRise = p_u_484.clock
				end
				local v492 = ((not v491 or (not v491.rift or v491.rift ~= 4 and v491.rift ~= 5)) and true or false) and (v491 and v491.winter)
				if v492 then
					if p_u_485.n >= 2 then
						v492 = p_u_485.n <= 4
					else
						v492 = false
					end
				end
				p_u_484.c.audio:Play(v492 and "shield" or "special")
				if v488.fx and (v491 and (v491.rift or v491.winter)) then
					require(script.Parent.UD1RiftPetFX).mainCast(p_u_484, p_u_485, v491)
				end
				return
			else
				if p_u_485.kind == "wave" and p_u_484.trainLights then
					v_u_2.reset(p_u_484)
				end
				local v493 = p_u_484.worldFX
				if v493 then
					v493 = v_u_58.event(p_u_484, p_u_485, v_u_486)
				end
				if v493 and p_u_485.kind == "attack" then
					return
				else
					local v494 = p_u_484.modeFX
					if v494 then
						v494 = p_u_484.modeFX:event(p_u_485)
					end
					if p_u_484.riftFX and not v494 then
						if v_u_486 then
							local v495
							if p_u_485.kind == "attack" or p_u_485.kind == "special" then
								v495 = v_u_66(v_u_486, p_u_485.kind == "special")
							else
								v495 = false
							end
						end
						p_u_484.riftFX:event(p_u_484, p_u_485, v_u_486, v489, v490, v495)
					end
					local v496 = not v494
					if v496 then
						v496 = p_u_484.crownFX or p_u_484.gateFX
					end
					local v497 = v496 and v_u_486
					if v497 then
						v497 = v_u_486.id == v496.id
					end
					local v498 = p_u_485.kind == "nuke_charge" and true or p_u_485.kind == "nuke"
					local v499
					if v493 then
						v499 = v493
					elseif v494 then
						v499 = v494
					elseif v497 then
						v499 = v496:ready(v498)
					else
						v499 = v497
					end
					if not v493 then
						if v494 then
							v493 = v494
						elseif v497 then
							v493 = v496:loaded(v498)
						else
							v493 = v497
						end
					end
					if v_u_99.boss(p_u_484, v_u_486) then
						v499 = true
						v493 = true
					end
					if v497 then
						v496:event(p_u_484, p_u_485, v_u_486, v489, v490, (v_u_66(v_u_486, p_u_485.kind == "special")))
						if p_u_484.crownFX and (v493 and (not v499 and v488.sfx ~= false)) then
							if p_u_485.kind == "attack" or (p_u_485.kind == "special" or (p_u_485.kind == "nuke_charge" or p_u_485.kind == "nuke")) then
								p_u_484.c.audio:Play(p_u_485.kind == "nuke_charge" and "notify" or (p_u_485.kind == "attack" and "hit" or "special"))
								v499 = true
							else
								v499 = true
							end
						end
						if p_u_485.kind == "attack" and v499 then
							return
						end
					end
					local v500 = p_u_485.kind == "death" and v487 and v487 or v_u_486
					if v488.fx and (not v493 or p_u_485.kind == "death") and (p_u_485.kind == "wave" or v500 and (v500.boss or v500.rushBoss) and not v500.raidBoss) then
						local v501 = (p_u_485.kind == "attack" or p_u_485.kind == "special") and v_u_486
						if v501 then
							v501 = v_u_66(v_u_486, p_u_485.kind == "special")
						end
						p_u_484.bossFX:Event(v500, p_u_485, v501, p_u_484.c.b.mode, p_u_484.reducedLayers, p_u_484.c.b.diff)
					end
					if v_u_486 and (v487 and (v_u_486.key == "night_dispatch" and (p_u_485.kind == "attack" or p_u_485.kind == "special"))) then
						v_u_2.cast(p_u_484, v_u_486, v487, p_u_485)
						return
					elseif p_u_485.kind == "shield" and (v_u_486 and (v_u_486.key == "night_dispatch" and (v487 and v_u_2.contact(p_u_484, v_u_486, p_u_485)))) then
						return
					elseif p_u_485.kind == "team_start" or (p_u_485.kind == "team_wind" or p_u_485.kind == "team_contact") then
						if not v_u_98.Event(p_u_484, p_u_485) then
							v_u_97.Event(p_u_484, p_u_485)
						end
						return
					elseif v_u_486 and (v_u_486.key == "sera" and require(script.Parent.SeraArt).event(p_u_484, p_u_485, v_u_486)) then
						return
					else
						local v502 = v_u_486 and v_u_486.key
						if v502 then
							v502 = v_u_1.Heroes[v_u_486.key]
						end
						if v_u_17 and (v_u_486 and (v_u_486.key == "jinhyeok" and v_u_17.Event(p_u_484, p_u_485, v_u_486))) then
							return
						elseif v_u_18 and (v_u_486 and (v_u_486.key == "hanislat" and v_u_18.Event(p_u_484, p_u_485, v_u_486))) then
							return
						elseif v_u_19 and (v_u_486 and (v_u_486.key == "yurnet" and v_u_19.Event(p_u_484, p_u_485, v_u_486))) then
							return
						elseif v_u_20 and (v_u_486 and (v_u_486.key == "kangwoo" and v_u_20.Event(p_u_484, p_u_485, v_u_486))) then
							return
						elseif v_u_16 and (v_u_486 and (v_u_486.key == "frey" and v_u_16.Event(p_u_484, p_u_485, v_u_486))) then
							return
						elseif v_u_15 and (v_u_486 and (v_u_486.key == "zephyr" and v_u_15.Event(p_u_484, p_u_485, v_u_486))) then
							return
						elseif not (v502 and (v502.ud1Kit and v_u_95.Event(p_u_484, p_u_485, v_u_486, v502.ud1Passive))) then
							if v_u_486 and (not v_u_486.key and v_u_486.copiedKey) then
								v_u_486 = table.clone(v_u_486)
								v_u_486.key = v_u_486.copiedKey
							end
							if p_u_485.kind == "wave" or p_u_485.kind == "death" or (p_u_485.kind == "skill_contact" or p_u_485.kind == "heal") and (v_u_486 and v_u_486.key == "hwaryun") then
								v_u_26.GuideEvent(p_u_484, p_u_485, v_u_486, v487)
							end
							local v503 = false
							local v504 = false
							if p_u_485.kind == "attack" and (v_u_486 and (v487 and v_u_21.Has(v_u_486.look))) then
								v503 = v_u_21.Begin(p_u_484, v_u_486, p_u_485.t, p_u_485.time, false)
								v504 = p_u_484.c.audio:SkinCue(v_u_486, "swing", p_u_485.time) ~= nil
								if not v504 then
									p_u_484.c.audio:Play("swing")
								end
							elseif p_u_485.kind == "attack" and (p_u_485.moriKick and (v_u_486 and v487)) then
								v503, v504 = v_u_14.Begin(p_u_484, v_u_486, p_u_485.t, p_u_485.time, false)
							elseif p_u_485.kind == "attack" and (v_u_486 and (v_u_486.key == "urek" and v487)) then
								v503, v504 = v_u_22.Begin(p_u_484, v_u_486, p_u_485.t, p_u_485.time, false)
							elseif p_u_485.kind == "attack" and (v_u_486 and (v487 and v_u_23.Supports(v_u_486.key))) then
								v503, v504 = v_u_23.Begin(p_u_484, v_u_486, p_u_485.t, p_u_485.time, false)
							end
							if p_u_485.kind == "attack" and not (v503 or v504) or (p_u_485.kind == "art_pair" or (p_u_485.kind == "art_finish" or (p_u_485.kind == "art_proc" or p_u_485.kind == "legend_finish"))) then
								p_u_484.resonance:Event(p_u_485, v_u_486, v487)
							end
							if p_u_485.kind == "art_proc" and (v_u_486 and (v_u_13.Styles[v_u_486.key] and not v_u_486.look)) then
								p_u_484.c.audio:Play("special")
							end
							if p_u_485.kind == "attack" and (v_u_486 and v487) then
								local v_u_505
								if v_u_486.normalKind == "authority" then
									v_u_505 = false
								elseif v_u_486.normalKind == "melee" or (v_u_486.role == "fighter" or (v_u_486.role == "tank" or v_u_486.key == "bloodwing")) then
									v_u_505 = true
								elseif v_u_486.art == "Enemies" then
									v_u_505 = not v_u_486.boss
								else
									v_u_505 = false
								end
								if v_u_21.Has(v_u_486.look) then
									return
								end
								if v_u_486.look then
									p_u_484:Schedule(p_u_485.time + 0.15, function()
										-- upvalues: (copy) p_u_484, (ref) v_u_486, (copy) p_u_485
										if p_u_484.c.audio:SkinCue(v_u_486, "swing", p_u_485.time) == nil then
											p_u_484.c.audio:Play("swing")
										end
									end)
								elseif v_u_505 and (v_u_486.side == 1 and not v504) then
									p_u_484:Schedule(p_u_485.time + 0.22, function()
										-- upvalues: (copy) p_u_484, (ref) v_u_486
										p_u_484.c.audio:Play(v_u_486.key == "sage" and "staff" or "swing")
									end)
									if v_u_486.key == "sage" and p_u_485.moriKick then
										p_u_484:Schedule(p_u_485.time + 0.55, function()
											-- upvalues: (copy) p_u_484
											p_u_484.c.audio:Play("kick")
										end)
									end
								end
								if not v504 and (not v_u_486.look and (v_u_486.normalKind == "authority" and v_u_486.awake)) then
									p_u_484:Schedule(p_u_485.time + 0.42, function()
										-- upvalues: (copy) p_u_484
										p_u_484.c.audio:Play("contact_shadow_awake")
									end)
								end
								if v503 or v_u_13.Styles[v_u_486.key] and not v_u_486.look then
									return
								end
								if v_u_1.HunterLooks[v_u_486.look] then
									local v506 = p_u_484.views[v_u_486.id]
									if v488.fx and v506 then
										local v507 = v_u_1.Kit(v_u_486.key, v_u_486.awake)
										local v508, v509 = p_u_484:Point(v_u_486.id)
										v506.sigAttack = {
											["at"] = p_u_485.time,
											["x"] = v508,
											["y"] = v509,
											["lead"] = v507.hits[1][1],
											["target"] = p_u_485.t
										}
									end
								else
									if v_u_486.art == "Enemies" or v_u_486.art == "IronEclipse" then
										if not (p_u_484.riftFX and (v_u_486.raidBoss and p_u_484.riftFX:ready())) then
											p_u_484.resonance:Enemy(v_u_486, p_u_485.t, p_u_485.time, false, (v_u_66(v_u_486, false)))
										end
										return
									end
									if v_u_29.Rows[v_u_486.key or v_u_486.copiedKey] then
										if v488.fx then
											local v510 = v_u_1.Kit(v_u_486.key or v_u_486.copiedKey, v_u_486.awake)
											local v_u_511 = p_u_485.time + (v510.hits and v510.hits[1][1] or 0.32) - 0.12
											p_u_484:Schedule(v_u_511, function()
												-- upvalues: (copy) p_u_484, (ref) v_u_486, (copy) v_u_511, (copy) v_u_505, (copy) p_u_485
												p_u_484.rosterFX:Spawn(v_u_486, v_u_486.id, v_u_511, false, true, false, {
													["anchor"] = "hand"
												})
												if not v_u_505 then
													p_u_484.rosterFX:Spawn(v_u_486, p_u_485.t, v_u_511, false, false, false, {
														["anchor"] = "travel",
														["span"] = 64,
														["duration"] = 0.12
													})
												end
											end)
										end
									elseif v488.fx and v_u_486.normalKind == "authority" then
										p_u_484:Schedule(p_u_485.time + 0.25, function()
											-- upvalues: (copy) p_u_484, (ref) v_u_486, (copy) p_u_485
											p_u_484.original:Authority(v_u_486, p_u_485.t, p_u_485.time + 0.25)
										end)
									elseif v488.fx and v_u_505 then
										local v_u_512 = v_u_486.key == "shadow" and 0.244 or 0.26
										p_u_484:Schedule(p_u_485.time + v_u_512, function()
											-- upvalues: (ref) v_u_486, (copy) p_u_484, (copy) p_u_485, (copy) v_u_512
											if v_u_486.key == "shadow" then
												p_u_484.original:Spawn(v_u_486, p_u_485.t, p_u_485.time + v_u_512, true)
											elseif v_u_486.key == "sage" then
												p_u_484.authored:Spawn(v_u_486, p_u_485.t, p_u_485.time, true)
												if (v_u_486.renewalCount or v_u_486.attackCount or 0) % 3 == 0 then
													p_u_484.authored:Spawn(v_u_486, p_u_485.t, p_u_485.time + 0.22, true, false, true)
													return
												end
											else
												p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time + v_u_512, "H", 1, 86)
											end
										end)
									elseif v488.fx and v_u_486.role ~= "healer" then
										p_u_484:Projectile(v_u_486, v487, p_u_485.time)
									end
								end
								if v488.fx and (not v_u_486.look and (v_u_486.normalKind == "authority" and v_u_486.awake)) then
									p_u_484.prestige:Spawn(v_u_486, p_u_485.t, p_u_485.time + 0.25, "authority")
								end
							elseif p_u_485.kind == "hit" then
								if p_u_485.sourceKind == "decay" then
									if v488.fx and (p_u_485.n or 0) > 0 then
										p_u_484:Burst(v489, v490, v_u_40.purple, 3, 86)
									end
									p_u_484:Number(p_u_485, v489, v490)
									return
								end
								local v513 = (p_u_485.n or 0) + (p_u_485.absorbed or 0) > 0
								if v513 and (v488.fx and (v_u_486 and (v_u_486.look and (v_u_486.look ~= "kangwoo" and (not v_u_96.owns(v_u_486) and (not v_u_21.Has(v_u_486.look) and (p_u_484.views[p_u_485.t] and p_u_485.sourceKind ~= "gear"))))))) then
									v_u_483(p_u_484, v_u_486, p_u_485)
								end
								local v514 = v_u_486 and (v_u_486.raidBoss and p_u_485.special)
								if v514 then
									if v513 then
										v514 = p_u_484.raidFX:Contact(v_u_486, p_u_485.t, p_u_485.time)
									else
										v514 = v513
									end
								end
								local v515 = v_u_486 and v_u_13.Styles[v_u_486.key] and not (v_u_486.look or p_u_485.special)
								if v515 then
									v515 = p_u_485.sourceKind ~= "gear"
								end
								local v516 = false
								local v517 = false
								if v_u_96.hit(p_u_484, p_u_485, v_u_486) or v_u_99.hit(p_u_484, p_u_485, v_u_486, v487, v513) or v_u_486 and (v_u_17 and v_u_486.key == "jinhyeok" or (v_u_18 and v_u_486.key == "hanislat" or v_u_19 and v_u_486.key == "yurnet")) and (not p_u_485.sourceKind or p_u_485.sourceKind == "skill") or (v_u_20 and (v_u_486 and (v_u_486.key == "kangwoo" and (not p_u_485.sourceKind or p_u_485.sourceKind == "skill"))) or v_u_16 and (v_u_486 and (v_u_486.key == "frey" and (p_u_485.special and (not p_u_485.sourceKind or p_u_485.sourceKind == "skill"))))) then
									v516 = true
									v517 = true
								elseif v_u_16 and (v_u_486 and (v_u_486.key == "frey" and not (p_u_485.special or p_u_485.sourceKind))) then
									v516, v517 = v_u_16.BasicContact(p_u_484, p_u_485, v513)
								elseif v_u_15 and (v_u_486 and (v_u_486.key == "zephyr" and p_u_485.zephyrBeat)) then
									v516, v517 = v_u_15.Contact(p_u_484, p_u_485, v513)
								elseif v_u_486 and (v_u_486.key == "urek" and (not p_u_485.special and (p_u_485.sourceKind ~= "gear" and p_u_485.sourceKind ~= "combo"))) then
									v516, v517 = v_u_22.Contact(p_u_484, v_u_486, p_u_485.time)
								elseif v_u_486 and (not v_u_486.look and (v_u_23.Supports(v_u_486.key) and (not p_u_485.special and (p_u_485.sourceKind ~= "gear" and p_u_485.sourceKind ~= "combo")))) then
									v516, v517 = v_u_23.Contact(p_u_484, v_u_486, p_u_485.time)
								end
								local v518 = v513 and v_u_486
								if v518 then
									if v487 then
										if v_u_486.key == "night_dispatch" then
											v487 = v_u_2.contact(p_u_484, v_u_486, p_u_485)
										else
											v487 = false
										end
									end
								else
									v487 = v518
								end
								local v519 = not v487 and (p_u_485.sourceKind ~= "combo" and (not v515 and (not v516 and v_u_486 and ((v_u_486.key or v_u_486.copiedKey) and p_u_485.special))))
								if v519 then
									if p_u_485.sourceKind == "gear" then
										v519 = false
									elseif v513 then
										v519 = p_u_484:HeroContact(v_u_486, p_u_485.t, p_u_485.time, "hit")
									else
										v519 = v513
									end
								end
								local v520 = p_u_484.views[p_u_485.t]
								if v520 then
									v520.hitAt = p_u_484.clock
									v520.push = (v_u_486 and v_u_486.side == 1 and 1 or -1) * (p_u_485.crit and 12 or 6)
								end
								if v488.fx and (not v493 and (not v514 and (v513 and (v_u_486 and (not v_u_486.key and (v_u_486.side == 2 and (v_u_486.boss or v_u_486.rushBoss))))))) and p_u_485.sourceKind ~= "gear" then
									p_u_484.bossFX:Impact(p_u_485.t, v_u_486.element, p_u_485.time, p_u_485.special, v_u_486, p_u_484.c.b.mode, p_u_484.reducedLayers, p_u_484.c.b.diff)
								end
								if v488.fx and (not v519 and (p_u_485.sourceKind ~= "gear" and (v_u_486 and not v_u_486.look))) and (v_u_29.Rows[v_u_486.key or v_u_486.copiedKey] and v513) then
									local v521
									if p_u_485.special then
										v521 = v_u_486.lungeSpecial == true
									else
										v521 = (v_u_486.normalKind == "melee" or v_u_486.role == "fighter") and true or v_u_486.role == "tank"
									end
									local v522 = p_u_485.special and v_u_486.awake
									if v522 then
										v522 = p_u_484.rosterFX:AwakeHit(v_u_486, p_u_485.t, p_u_485.time, v521)
									end
									if not v522 then
										local v523 = v_u_486.id
										local v524 = p_u_485.time
										local v525 = tostring(v524)
										local v526 = p_u_485.special
										local v527 = v523 .. ":" .. v525 .. ":" .. tostring(v526)
										if not v521 or p_u_484.lastHandStrike ~= v527 then
											p_u_484.rosterFX:Spawn(v_u_486, p_u_485.t, p_u_485.time, p_u_485.special == true, false, false, {
												["anchor"] = v521 and "hand" or "body",
												["span"] = p_u_485.special and 205 or 100
											})
											p_u_484.lastHandStrike = v527
										end
										if v521 then
											p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time, "H", 1, p_u_485.special and 84 or 55, 0.19)
										end
									end
								end
								if v488.fx and not (v493 or (v514 or (v519 or v_u_486 and v_u_486.look))) and (p_u_485.n or 0) > 0 then
									p_u_484:Burst(v489, v490, Color3.fromRGB(255, 224, 133), p_u_485.crit and 12 or 5, p_u_485.crit and 230 or 140)
									if p_u_485.crit and (not v_u_486 or v_u_486.key ~= "shadow" and v_u_486.key ~= "sage" and not v_u_29.Rows[v_u_486.key or v_u_486.copiedKey]) then
										p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time, "H", 1, 120)
									end
									if p_u_485.finisher then
										if not v_u_486 or v_u_486.key ~= "shadow" then
											p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time, "H", 1, 135)
										end
										p_u_484.shakeAt = p_u_484.clock
										p_u_484.shakePower = 3
										p_u_484.flashAt = p_u_484.clock
									end
								end
								if p_u_485.crit and not v519 then
									p_u_484.shakeAt = p_u_484.clock
									p_u_484.shakePower = 2.5
								end
								if v_u_486 then
									local v528
									if v_u_486.art == "Enemies" then
										v528 = v_u_486.row == 1 and "contact_enemy_hound" or (v_u_486.row == 3 and "contact_enemy_frost" or (v_u_486.row == 4 and "contact_boss_stone" or (v_u_486.row == 6 and "swing" or (v_u_486.row == 5 and "contact_enemy_hound" or (v_u_486.row == 7 and "special" or false)))))
									else
										v528 = false
									end
								end
								if v_u_486 and (v_u_486.art == "Enemies" or v_u_486.art == "IronEclipse") and (v513 and (not v_u_486.key and p_u_485.sourceKind ~= "gear")) then
									if not (v499 or p_u_484.riftFX and (v_u_486.raidBoss and p_u_484.riftFX:ready())) then
										p_u_484.resonance:EnemyHit(v_u_486, p_u_485.t, p_u_485.time, p_u_485.special, v489, v490)
									end
									if v514 and (p_u_484.c.music and v488.sfxVolume > 0) then
										p_u_484.c.music:Duck(0.4)
									end
								elseif not v517 and (not v519 or (v516 or v515 and v513)) and (not v_u_486 or (not v_u_486.look or (p_u_485.sourceKind == "gear" or p_u_484.c.audio:SkinCue(v_u_486, "hit", p_u_485.time) == nil))) then
									p_u_484.c.audio:Play(v528 or (p_u_485.crit and "crit" or "hit"))
								end
								p_u_484:Number(p_u_485, v489, v490)
							elseif p_u_485.kind == "special" and v_u_486 then
								if v488.cutin and (v_u_486.side == 2 or not v_u_486.summoned) then
									p_u_484.c:ShowCutin(v_u_486, p_u_485.name or v_u_486.special, "special", p_u_485.time)
								end
								if v_u_486.raidBoss then
									if v488.fx then
										p_u_484:FocusStage(p_u_485.time, 0.95)
									end
									p_u_484:AbilityName(v_u_486, p_u_485.name or v_u_486.special)
									p_u_484.raidFX:Begin(v_u_486, p_u_485.t, p_u_485.time, false)
									if not (p_u_484.riftFX and (v_u_486.raidBoss and p_u_484.riftFX:ready())) then
										local v529 = p_u_484.resonance
										local v530 = p_u_485.t
										local v531 = p_u_485.time
										local v532 = true
										local v533
										if v_u_486.modeUltimate == 55 then
											v533 = 0.92
										elseif v_u_486.worldChapter and not v_u_486.summoned then
											if v_u_486.worldChapter >= 19 then
												v533 = v_u_486.boss and 0.97 or 0.96
											else
												v533 = v_u_486.boss and 1.208 or 0.978
											end
										elseif v_u_486.storyRole then
											v533 = v_u_486.boss and 0.52 or 0.42
										else
											v533 = v_u_486.art == "IronEclipse" and 0.83 or (not v_u_486.rushBoss and 0.5 or v_u_1.Rush.Bosses[v_u_486.rushBoss].steps[1][1])
										end
										v529:Enemy(v_u_486, v530, v531, v532, v533)
									end
									if v488.sfx and (p_u_484.c.music and v488.sfxVolume > 0) then
										p_u_484.c.music:Duck(0.55)
									end
									return
								end
								p_u_484:AbilityName(v_u_486, p_u_485.name or "SPECIAL")
								local v534 = v_u_486.key or v_u_486.copiedKey
								local v535
								if v534 then
									v535 = v_u_1.Kit(v534, v_u_486.awake)
								else
									v535 = v534
								end
								local v536
								if v535 then
									v536 = v_u_36.Profile(v534, v_u_486.awake, v535)
								else
									v536 = v535
								end
								if v488.fx and (v_u_486.side == 2 or not v_u_486.summoned) then
									p_u_484:FocusStage(p_u_485.time, v536 and (v536.last or 0.65) or 0.65)
								end
								if v499 then
									return
								end
								if v536 then
									p_u_484:HeroUltimate(v_u_486, p_u_485.t, p_u_485.time, v535, v536)
								elseif v_u_486.art == "Enemies" or v_u_486.art == "IronEclipse" then
									local v537 = p_u_484.resonance
									local v538 = p_u_485.t
									local v539 = p_u_485.time
									local v540 = true
									local v541
									if v_u_486.modeUltimate == 55 then
										v541 = 0.92
									elseif v_u_486.worldChapter and not v_u_486.summoned then
										if v_u_486.worldChapter >= 19 then
											v541 = v_u_486.boss and 0.97 or 0.96
										else
											v541 = v_u_486.boss and 1.208 or 0.978
										end
									elseif v_u_486.storyRole then
										v541 = v_u_486.boss and 0.52 or 0.42
									else
										v541 = v_u_486.art == "IronEclipse" and 0.83 or (not v_u_486.rushBoss and 0.5 or v_u_1.Rush.Bosses[v_u_486.rushBoss].steps[1][1])
									end
									v537:Enemy(v_u_486, v538, v539, v540, v541)
								else
									p_u_484.c.audio:Play("special")
									if v488.fx then
										p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time + 0.4, "H", 1, 180)
										p_u_484:Burst(v489, v490 - 75, v_u_57[v_u_486.element] or v_u_40.cyan, 12, 180)
									end
								end
							elseif p_u_485.kind == "gear" then
								p_u_484.c.audio:Play(p_u_485.abilityKind == "shield" and "shield" or "special")
								if v488.fx then
									p_u_484:Burst(v489, v490, v_u_40.cyan, 12, 180)
									if p_u_485.abilityKind ~= "shield" then
										p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time, "H", 1, 165)
									end
								end
							elseif p_u_485.kind == "extract" then
								p_u_484.c.audio:Play("poof")
								if v488.fx then
									p_u_484.rosterFX:Generic(v_u_486, p_u_485.t, p_u_485.time, "H", 3, 180, 0.75)
								end
							elseif p_u_485.kind == "skill_contact" then
								if v_u_486 and (v_u_486.key == "minbyung" or (v_u_486.key == "chloe" or v_u_486.key == "evan")) and (v_u_26.HealContact(p_u_484, v_u_486, p_u_485.t, p_u_485.time, p_u_485.normal) and p_u_485.normal) then
									return
								end
								if v_u_486 and (not p_u_485.normal and p_u_484:HeroContact(v_u_486, p_u_485.t, p_u_485.time, p_u_485.visualKind or "support")) then
									return
								end
								if v488.fx and v_u_486 then
									if v_u_486.look then
										return
									end
									if p_u_485.visualKind == "reader" then
										p_u_484:Burst(v489, v490, v_u_40.purple, 8, 110)
									else
										p_u_484.rosterFX:Spawn(v_u_486, p_u_485.t, p_u_485.time, p_u_485.normal ~= true, false, false, {
											["span"] = p_u_485.normal and 95 or 165
										})
									end
								end
							elseif p_u_485.kind == "heal" then
								p_u_484:Number(p_u_485, v489, v490)
								if not p_u_485.skillContact then
									local v542 = v_u_486 and ((v_u_486.key == "minbyung" or (v_u_486.key == "chloe" or v_u_486.key == "evan")) and p_u_484.valor)
									if v542 then
										v542 = p_u_484.valor[v_u_486.id]
									end
									local v543 = v542 and v542.at
									if v543 then
										if v542.i == 99 or (v542.i == 101 or (v542.i == 107 or (v542.i == 109 or (v542.i == 127 or v542.i == 129)))) then
											local v544 = p_u_485.time - v542.at - ((v542.i == 99 or (v542.i == 107 or v542.i == 127)) and 0.39 or 0.37)
											v543 = math.abs(v544) <= 0.061
										else
											v543 = false
										end
									end
									if not (v543 and v542.playing) then
										p_u_484.c.audio:Play("heal")
									end
									if v488.fx and ((p_u_485.n or 0) > 30 and (not v543 or (not v542.visual or v_u_486.key ~= "chloe" and v_u_486.key ~= "minbyung"))) then
										p_u_484:Burst(v489, v490, v_u_40.green, 3, 70)
									end
								end
							elseif p_u_485.kind == "shield" then
								if v488.fx and (p_u_485.skillContact and (v_u_486 and (v_u_486.awake and (v_u_486.key == "regressor" and (not v_u_486.look and p_u_485.a == p_u_485.t))))) then
									p_u_484.resonance:TimeShield(v_u_486, p_u_485.time)
								end
								if v488.fx and not p_u_485.skillContact then
									if v_u_486 and (v_u_29.Rows[v_u_486.key or v_u_486.copiedKey] and not v_u_1.Heroes[v_u_486.key or v_u_486.copiedKey].legacyRework) then
										p_u_484.rosterFX:Spawn(v_u_486, p_u_485.t, p_u_485.time, true, false, true)
									end
									p_u_484:Burst(v489, v490, v_u_40.cyan, 5, 95)
								end
							elseif p_u_485.kind == "dodge" or p_u_485.kind == "miss" then
								p_u_484:Word(string.upper(p_u_485.kind), p_u_485.t, v_u_40.cyan)
							elseif p_u_485.kind == "nano_recovery" then
								local v545 = p_u_484.c.gui or p_u_484.text:FindFirstAncestorWhichIsA("ScreenGui")
								p_u_484:Word(v545 and v545:GetAttribute("ThaiText") and "\224\184\153\224\184\178\224\185\130\224\184\153\224\184\159\224\184\183\224\185\137\224\184\153\224\184\159\224\184\185" or "NANO HEAL", p_u_485.t, v_u_40.green)
							elseif p_u_485.kind == "revive" then
								local v546 = p_u_484.unitMap[p_u_485.t]
								if v546 and (v546.key or v546.copiedKey) == "regressor" then
									p_u_484.c.audio:Play("revive_regressor")
								end
								local v547 = p_u_484.views[p_u_485.t]
								if v547 then
									v547.deadAt = nil
									v547.retire = nil
								end
								p_u_484:Word("REVIVE", p_u_485.t, v_u_40.green)
								p_u_484.c.audio:Play("heal")
								if v488.fx then
									p_u_484.rosterFX:Generic(v546, p_u_485.t, p_u_485.time, "C", 2, 180, 0.65)
								end
							elseif p_u_485.kind == "story_drop" then
								local v548, v549 = p_u_484:Point(p_u_485.enemy, true)
								p_u_484.c:StoryPickup(p_u_485, v548, v549, p_u_484.battleId)
							elseif p_u_485.kind == "death" then
								local v550 = p_u_484.views[p_u_485.t]
								if v550 then
									v550.deadAt = v550.deadAt or p_u_484.clock
								end
								local v551 = p_u_484.unitMap[p_u_485.t]
								if v551 and (v551.side == 2 and not v551.summoned) then
									local v552, v553 = p_u_484:Point(p_u_485.t, true)
									p_u_484.lastDrop = {
										["id"] = p_u_484.battleId,
										["x"] = v552,
										["y"] = v553,
										["at"] = p_u_485.time
									}
								end
								p_u_484.c.audio:Play("ko")
							elseif p_u_485.kind == "wave" then
								p_u_484.focusUntil = nil
								p_u_484.c.audio:Play("notify")
							elseif p_u_485.kind == "domain" or p_u_485.kind == "domain_pulse" then
								if p_u_485.kind == "domain" and v_u_486 then
									p_u_484:AbilityName(v_u_486, p_u_485.name)
									if not v499 then
										p_u_484.c.audio:Play("special")
									end
								end
								if v488.fx and (not v493 and v_u_486) then
									local v554, v555 = p_u_484:Point(v_u_486.id)
									p_u_484:Burst(v554, v555 - 70, v_u_57[p_u_485.element] or v_u_40.gold, p_u_485.kind == "domain" and 14 or 7, 160)
								end
							elseif p_u_485.kind == "beastmode" or p_u_485.kind == "fury" then
								if v_u_486 then
									p_u_484:AbilityName(v_u_486, p_u_485.kind == "beastmode" and "BEAST MODE" or "FURY +" .. (p_u_485.pct or 0) .. "%")
									if v488.fx and (not v493 or p_u_485.kind ~= "beastmode") then
										local v556, v557 = p_u_484:Point(v_u_486.id)
										p_u_484:Burst(v556, v557 - 70, v_u_40.orange, 12, 180)
									end
								end
								if p_u_485.kind == "fury" or (not v499 or p_u_484.crownFX and not v496:ready()) then
									p_u_484.c.audio:Play("special")
								end
							elseif p_u_485.kind == "secret_fight" then
								p_u_484.c:Toast(v_u_1.SecretTrial.title .. " / " .. v_u_1.SecretTrial.name)
								p_u_484.c.audio:Play("awaken")
							elseif p_u_485.kind == "secret_loot" then
								local v558 = p_u_484.lastDrop
								p_u_484.c:StoryPickup(p_u_485, v558 and (v558.x or 850) or 850, v558 and v558.y or 400, p_u_484.battleId)
							elseif p_u_485.kind == "secret_clear" then
								local v559 = p_u_484.c
								local v560 = v_u_1.SecretTrial.title
								local v561 = v_u_1.BlueGems
								local v562 = p_u_484.c.p
								local v563 = p_u_485.n
								v559:Toast(v560 .. " CLEARED / +" .. tostring(v561(v562, v563)) .. " GEMS")
								p_u_484.c.audio:Play("coin")
							elseif p_u_485.kind == "nuke_charge" then
								if v_u_486 then
									p_u_484:AbilityName(v_u_486, p_u_485.name or "COLLAPSE")
									if v488.cutin then
										p_u_484.c:ShowCutin(v_u_486, p_u_485.name or "ANNIHILATION", "charge", p_u_485.time)
									end
								end
								if v494 then
									if not p_u_484.modeFX:ready() then
										p_u_484.c.audio:Play("notify")
									end
									if v488.sfx and p_u_484.c.music then
										p_u_484.c.music:Duck(0.55)
									end
								elseif v_u_486 and v_u_486.raidBoss then
									p_u_484.raidFX:Begin(v_u_486, v_u_486.target, p_u_485.time, true)
									if not (p_u_484.riftFX and (v_u_486.raidBoss and p_u_484.riftFX:ready())) then
										p_u_484.resonance:Omen(v_u_486, p_u_485.time, false)
									end
									if v488.sfx and (p_u_484.c.music and v488.sfxVolume > 0) then
										p_u_484.c.music:Duck(0.55)
									end
								elseif v499 or (not v_u_486 or v_u_486.art ~= "IronEclipse") then
									if not v499 then
										p_u_484.c.audio:Play("notify")
									end
								else
									p_u_484.resonance:Omen(v_u_486, p_u_485.time, false)
								end
							elseif p_u_485.kind == "nuke_break" then
								p_u_484.c:FinishBossCutin(v_u_486 and v_u_486.id or p_u_485.a)
								if v_u_486 then
									p_u_484:Word(p_u_485.reason or "BREAK", v_u_486.id, v_u_40.green)
									if v_u_486.raidBoss then
										p_u_484.raidFX:Clear()
									end
								end
								p_u_484.c.audio:Play("shield")
							elseif p_u_485.kind == "nuke" then
								if v488.fx then
									p_u_484:FocusStage(p_u_485.time, 0.72)
								end
								p_u_484.c:FinishBossCutin(v_u_486 and v_u_486.id or p_u_485.a)
								if v494 then
									if v488.fx and v488.shake ~= false then
										p_u_484.shakeAt = p_u_484.clock
										p_u_484.shakePower = 4
									end
									return
								end
								if v_u_486 and (v_u_486.raidBoss or v_u_486.art == "IronEclipse") then
									if not (v499 or p_u_484.riftFX and (v_u_486.raidBoss and p_u_484.riftFX:ready())) then
										p_u_484.resonance:Omen(v_u_486, p_u_485.time, true)
									end
									if v_u_486.raidBoss then
										p_u_484.raidFX:Detonate(v_u_486, p_u_485.time)
									end
									return
								end
								if v499 then
									return
								end
								if v_u_486 and (v_u_486.key == "sage" and v_u_486.boss) then
									p_u_484.c.audio:Play("trial_thunder", true)
									if v488.fx then
										for _, v564 in pairs(p_u_484.unitMap) do
											if v564.side ~= 1 or v564.hp <= 0 then
												continue
											end
											p_u_484.authored:Spawn(v_u_486, v564.id, p_u_485.time, false, true)
										end
									end
									return
								end
								p_u_484.c.audio:Play("crit", true)
								if v488.fx then
									for _, v565 in pairs(p_u_484.unitMap) do
										if v565.side ~= 1 then
											continue
										end
										local v566, v567 = p_u_484:Point(v565.id)
										p_u_484:Burst(v566, v567 - 35, v_u_57[p_u_485.element] or v_u_40.orange, 10, 200)
									end
								end
							elseif p_u_485.kind == "crest_drop" then
								p_u_484.c:CrestPickup(p_u_485.n)
							elseif p_u_485.kind == "reward" then
								if p_u_485.gear then
									local v568 = p_u_484.lastDrop
									if p_u_485.gearDef and (v568 and (v568.id == p_u_484.battleId and p_u_485.time - v568.at < 1)) then
										p_u_484.c:StoryPickup(p_u_485, v568.x, v568.y, p_u_484.battleId)
									else
										p_u_484.c:QueueGearDrop(p_u_485)
									end
								end
								p_u_484.c:Toast((p_u_485.rushPile and "BOSS CLEAR / PILE " .. v_u_8.Integer(v_u_1.BattleGems(p_u_484.c.p, p_u_485.rushPile)) .. " GEMS" or "WAVE CLEAR / +" .. p_u_485.n .. " GEMS / +" .. (p_u_485.ore or 0) .. " ORE") .. (p_u_485.egg and " / PET EGG" or "") .. (p_u_485.elementKey and " / ELEMENTAL KEY" or "") .. (p_u_485.skinToken and " / PET CAPSULE TOKEN" or "") .. (p_u_485.salvage and (p_u_485.salvage == "BAG FULL" and " / BAG FULL" or " / AUTO SALVAGED") .. (p_u_485.rushPile and (" / +" .. (p_u_485.saleGems or 0) .. " GEMS" or "") or "") or (p_u_485.gear and (p_u_485.stored and " / GEAR STORED" or " / GEAR FOUND") or "")))
								p_u_484.c.audio:Play("coin")
							end
						end
					end
				end
			end
		end
	end
end
local function v_u_582(p569, p570) -- name: syncIdle
	-- upvalues: (copy) v_u_1, (copy) v_u_8, (copy) v_u_10
	local v571 = p569.image
	if p570.key and (v_u_1.Heroes[p570.key] and (v_u_1.Heroes[p570.key].ud1Kit and v571:FindFirstChild("UD1Preview"))) then
		return true
	end
	local v572 = p569.idleCel
	if p569.look then
		if v572 then
			v572:Destroy()
			p569.idleCel = nil
		end
		return v571.IsLoaded
	end
	if v571.IsLoaded or not (p569.sprite and p569.frame.Visible) then
		if v572 then
			v572:Destroy()
			p569.idleCel = nil
		end
		return v571.IsLoaded
	end
	local v573 = v_u_1.Heroes[p570.key or p570.copiedKey]
	local v574
	if p570.art == "Enemies" then
		v574 = v_u_1.EnemyVisuals[p570.row + 1]
	else
		v574 = false
	end
	local v575 = v574 and v574.art
	if not v575 then
		if v573 then
			v575 = p570.awake and v573.awakeArt or v573.art
		else
			v575 = v573
		end
	end
	local v576 = v574 and v574.row * 4 + 1
	if not v576 then
		if v573 then
			v576 = (p570.awake and v573.awakeRow or v573.row) * 4 + 1
		else
			v576 = v573
		end
	end
	local v577
	if v575 then
		v577 = v_u_8.Still(v575, v576)
	else
		v577 = v575
	end
	if v572 and (not v577 or p569.idleEntry ~= v577) then
		v572:Destroy()
		p569.idleCel = nil
		v572 = nil
	end
	if not v577 then
		return false
	end
	local v578 = p569.sprite.flip
	if not v572 then
		v572 = v_u_8.Icon(p569.frame, v577.id, 0, 0, 0, 170)
		v572.Name = "IdleCel"
		v572.ZIndex = v571.ZIndex
		local v579 = v_u_10[v575] and (v_u_10[v575][v576] or {
			["w"] = 256,
			["h"] = 256,
			["px"] = 128,
			["py"] = 240
		}) or {
			["w"] = 256,
			["h"] = 256,
			["px"] = 128,
			["py"] = 240
		}
		local v580 = p569.sprite.factor
		if v573 and not v574 then
			local v581 = v_u_1.SpriteBodyHeight
			if v581 then
				v581 = v_u_1.SpriteBodyHeight[v575]
			end
			if v581 then
				v580 = (p570.awake and v581.awakeDisplay or (v581.display or 125)) / (p570.awake and v581.awake or v581.base)
			else
				v580 = v575 == "Jinwoo" and 0.6640625 or v580
			end
		end
		v572.Size = UDim2.fromOffset(v579.w * v580, v579.h * v580)
		v572.AnchorPoint = Vector2.new((v578 and v579.w - v579.px or v579.px) / v579.w, v579.py / v579.h)
		v572.ImageRectOffset = Vector2.new(v577.x + (v578 and (v577.w or 0) or 0), v577.y)
		v572.ImageRectSize = Vector2.new(v578 and -v577.w or v577.w, v577.h)
		p569.idleCel = v572
		p569.idleEntry = v577
	end
	v572.Position = v571.Position
	v572.ImageColor3 = v571.ImageColor3
	v572.ImageTransparency = v571.ImageTransparency
	v572.Rotation = v571.Rotation
	return v572.IsLoaded
end
local function v592(p583, p584, p585, p586, p587, p588, p589, p590, p591) -- name: stance
	return {
		["x"] = p583,
		["y"] = p584,
		["w"] = p585,
		["h"] = p586,
		["px"] = p587,
		["py"] = p588,
		["scale"] = p589 / p586,
		["hand"] = { p590, p591 }
	}
end
local v_u_593 = {
	["shadow"] = {
		v592(0, 0, 1024, 1024, 552, 985, 159, 67, 63),
		v592(0, 0, 456, 449, 237, 427, 131, 75, 59),
		v592(489, 0, 535, 449, 249, 426, 134, 72, 49),
		v592(0, 490, 455, 534, 256, 498, 160, 77, 29),
		(v592(472, 560, 552, 464, 255, 423, 119, 77, 61))
	},
	["regressor"] = {
		v592(0, 0, 1024, 1024, 631, 993, 147, 53, 57),
		v592(0, 0, 464, 445, 269, 418, 122, 43, 56),
		v592(0, 0, 1023, 682, 447, 663, 134, 62, 56),
		v592(0, 462, 462, 562, 266, 526, 164, 36, 24),
		(v592(468, 569, 556, 455, 239, 391, 112, 67, 61))
	}
}
local function v_u_618(p594, p595, p596, p597, p598) -- name: costumeSprite
	-- upvalues: (copy) v_u_8, (copy) v_u_593
	local v599 = p596.side == 2
	local v600 = 1
	if p596.pose == "attack" then
		local v601 = p596.duration or 0.65
		local v602 = p597 / math.max(0.1, v601)
		v600 = v602 < 0.34 and 2 or (v602 < 0.72 and 3 or (v602 < 0.91 and 5 or 1))
	elseif p596.pose == "charge" then
		v600 = 4
	elseif p596.pose == "special" then
		local v603 = p595.ultimateProfile
		local v604 = v603 and (v603.release or 0.35) or 0.35
		local v605 = v603 and v603.last or (p596.specialDuration or 1) - 0.2
		if p597 < v604 then
			v600 = 4
		elseif p597 < v604 + 0.1 then
			v600 = 2
		elseif v605 - 0.04 <= p597 then
			v600 = 5
		else
			local v606 = (p597 - v604) * 7
			v600 = math.floor(v606) % 2 == 0 and 3 or 5
		end
	end
	if p595.look ~= p596.look then
		p595.look = p596.look
		p595.lastIndex = nil
		if p595.halo then
			p595.halo:Destroy()
		end
		p595.halo = v_u_8.LookHalo(p595.frame, p598, 85, 87, 133)
		p595.halo.ZIndex = p595.image.ZIndex - 1
		if p595.lookProbe then
			p595.lookProbe:Destroy()
		end
		if p595.gripProbe then
			p595.gripProbe:Destroy()
			p595.gripProbe = nil
		end
		p595.lookProbe = v_u_8.Icon(p595.frame, p598.poses, 0, 0, 0, 1)
		p595.lookProbe.ImageTransparency = 0.999
		if p598.grip then
			p595.gripProbe = v_u_8.Icon(p595.frame, p598.grip, 0, 0, 0, 1)
			p595.gripProbe.ImageTransparency = 0.999
		end
	end
	if v600 > 1 then
		local v607 = v600 == 3 and p595.gripProbe or p595.lookProbe
		v600 = not (v607.IsLoaded or p594.c.imageStream and p594.c.imageStream.LookReady(v607.Image)) and 1 or v600
	end
	local v608 = p595.halo
	local v609 = p594.c.p.settings.fx
	if v609 then
		v609 = p596.hp > 0
	end
	v608.Visible = v609
	if v608.Visible then
		local v610 = p596.pose == "special" and true or p596.pose == "charge"
		local v611 = p594.clock * 3 + (p596.slot or 0)
		local v612 = math.sin(v611)
		local v613 = (v610 and 215 or 157) + v612 * 6
		local v614 = math.round(v613)
		v608.Size = UDim2.fromOffset(v614, v614)
		v608.ImageTransparency = v610 and 0.01 or v612 * 0.06 + 0.09
		v608.Rotation = p596.look == "shadow" and v612 * 6 or -(p594.clock * 12 + (v610 and math.min(p597, 0.65) * 190 or 0)) % 360
	end
	if p595.lastIndex ~= v600 or p595.lastFlip ~= v599 then
		local v615 = v_u_593[p596.look][v600]
		local v616 = p595.image
		local v617 = v600 == 1 and p598.idle or (v600 == 3 and p598.grip or p598.poses)
		if v616.Image ~= v617 then
			v616.Image = v617
		end
		p595.texture = v617
		p595.lastArt = p596.look
		p595.lastIndex = v600
		p595.lastFlip = v599
		p595.lastFactor = v615.scale
		p595.sprite = {
			["art"] = p596.look,
			["index"] = v600,
			["meta"] = v615,
			["factor"] = v615.scale,
			["flip"] = v599
		}
		p595.bodyHeight = 148
		p595.contactPose = v600 - 1
		v616.ImageRectOffset = Vector2.new(v615.x + (v599 and (v615.w or 0) or 0), v615.y)
		v616.ImageRectSize = Vector2.new(v599 and -v615.w or v615.w, v615.h)
		v616.Size = UDim2.fromOffset(v615.w * v615.scale, v615.h * v615.scale)
		v616.AnchorPoint = Vector2.new(v599 and 1 - v615.px / v615.w or v615.px / v615.w, v615.py / v615.h)
		v616.Position = UDim2.fromOffset(85, 180)
		v616:SetAttribute("SpriteArt", p596.look)
		v616:SetAttribute("SpriteFrame", v600)
		v616:SetAttribute("SpriteFactor", v615.scale)
	end
end
local function v_u_642(p619, p620, p621) -- name: teamSceneScale
	-- upvalues: (copy) v_u_1, (copy) v_u_10
	local v622 = 0
	for v623, v624 in ipairs(p620.who) do
		local v625 = p619.unitMap[v624]
		if not v625 then
			return 1
		end
		if not v625.awake then
			continue
		end
		v622 = v622 + 2 ^ (v623 - 1)
	end
	if p620.fitMask == v622 and p620.fitClip == p621 then
		return p620.teamFit
	end
	local v626 = 1.34
	for v627, v628 in ipairs(p620.who) do
		local v629 = p619.unitMap[v628]
		local v630 = v_u_1.Heroes[v629.key]
		local v631 = v629.awake and v630.awakeArt or v630.art
		local v632 = v_u_1.SpriteBodyHeight[v631]
		local v633 = v_u_10[v631]
		if v633 then
			v633 = v_u_10[v631][1 + (v629.awake and v630.awakeFrameOffset or 0)]
		end
		if not (v632 and v633) then
			continue
		end
		local v634 = v629.awake and v632.awakeDisplay or (v632.display or 125)
		local v635 = v633.h * v634 / (v629.awake and v632.awake or v632.base)
		local v636 = 0
		for _, v637 in ipairs(p621.poses) do
			for _, v638 in ipairs(v637) do
				if v638[1] ~= v627 then
					continue
				end
				local v639 = v638[2]
				local v640 = v638[6]
				if v629.key == "thomas" and v639 > 4 or v629.key == "bulwark" and v639 == 14 then
					continue
				end
				if v629.key == "beast" and (not v629.awake and v639 > 4) then
					v640 = v640 * (v634 / (v632.awakeDisplay or v634))
				end
				v636 = math.max(v636, v640)
			end
		end
		if v636 <= 0 then
			break
		end
		local v641 = v635 / v636
		v626 = math.min(v626, v641)
	end
	p620.fitMask = v622
	p620.fitClip = p621
	p620.teamFit = v626
	return v626
end
function v_u_39.CastSceneScale(p643, p644, p645) -- name: CastSceneScale
	-- upvalues: (copy) v_u_642, (copy) v_u_1, (copy) v_u_10
	if p644.team then
		return v_u_642(p643, p644, p645[p644.row])
	end
	if p644.soloFit then
		return p644.soloFit
	end
	local v646 = p643.unitMap[p644.who[1] or p644.who[2]]
	local v647
	if v646 then
		v647 = v_u_1.Heroes[v646.key]
	else
		v647 = v646
	end
	if not v647 then
		return 1
	end
	local v648 = v646.awake and v647.awakeArt or v647.art
	local v649 = v_u_1.SpriteBodyHeight[v648]
	local v650 = v_u_10[v648]
	if v650 then
		v650 = v_u_10[v648][1 + (v646.awake and v647.awakeFrameOffset or 0)]
	end
	if not (v649 and v650) then
		return 1
	end
	local v651 = v646.awake and v649.awakeDisplay or (v649.display or 125)
	local v652 = v650.h * v651 / (v646.awake and v649.awake or v649.base)
	local v653 = 0
	for v654 = p644.row, p644.row + 1 do
		for _, v655 in ipairs(p645[v654].poses) do
			local v656 = v655[1]
			if not v656 then
				continue
			end
			local v657 = v656[2]
			if v646.key == "thomas" and v657 > 4 or (v646.key == "bulwark" and (not v646.awake and v657 == 14) or v646.key == "strategist" and (v646.awake and v657 == 2)) then
				continue
			end
			local v658 = v656[6]
			if v646.key == "beast" and (not v646.awake and v657 > 4) then
				v658 = v658 * (v651 / (v649.awakeDisplay or v651))
			end
			v653 = math.max(v653, v658)
		end
	end
	local v659
	if v653 > 0 then
		local v660 = v652 / v653
		v659 = math.min(1.2, v660) or 1
	else
		v659 = 1
	end
	p644.soloFit = v659
	return p644.soloFit
end
function v_u_39.Sprite(p661, p662, p663, p664) -- name: Sprite
	-- upvalues: (copy) v_u_99, (copy) v_u_17, (copy) v_u_18, (copy) v_u_19, (copy) v_u_20, (copy) v_u_16, (copy) v_u_15, (copy) v_u_1, (copy) v_u_95, (copy) v_u_21, (copy) v_u_618, (copy) v_u_10, (copy) v_u_66, (copy) v_u_24
	if p662.oni then
		return
	end
	if v_u_99.actor(p661, p662, p663) then
		return
	end
	if (p663.key or p663.copiedKey) == "sera" then
		require(script.Parent.SeraArt).actor(p661, p662, p663, p664)
		return
	end
	if v_u_17 and p663.key == "jinhyeok" then
		v_u_17.Actor(p662, p663)
		return
	end
	if v_u_18 and p663.key == "hanislat" then
		v_u_18.Actor(p662, p663)
		return
	end
	if v_u_19 and p663.key == "yurnet" then
		v_u_19.Actor(p662, p663)
		return
	end
	if v_u_20 and p663.key == "kangwoo" then
		v_u_20.Actor(p662, p663)
		return
	end
	if v_u_16 and p663.key == "frey" then
		v_u_16.Actor(p662, p663, p664)
		return
	end
	if v_u_15 and p663.key == "zephyr" then
		v_u_15.Actor(p662, p663, p664)
		return
	end
	local v665 = p663.key
	if v665 then
		v665 = v_u_1.Heroes[p663.key]
	end
	if v665 and (v665.ud1Kit and v_u_95.Actor(p662, p663, p664, v665.ud1Passive, p661.clock, p661.c.p.settings.fx, p661)) then
		return
	end
	local v666 = p663.look
	if v666 then
		v666 = v_u_1.HunterLooks[p663.look]
	end
	if p662.crownPool and p662.look ~= p663.look then
		v_u_21.Clear(p662)
	end
	if v666 and (p663.key == p663.look and v_u_21.Has(p663.look)) then
		if v_u_21.Ready(p661, p662, p663, v666) then
			v_u_21.Sprite(p661, p662, p663, v666)
			return
		end
		v666 = nil
	end
	if v666 and p663.key == p663.look then
		v_u_618(p661, p662, p663, p664, v666)
		return
	end
	if p662.look then
		p662.halo:Destroy()
		p662.lookProbe:Destroy()
		if p662.gripProbe then
			p662.gripProbe:Destroy()
			p662.gripProbe = nil
		end
		p662.halo = nil
		p662.lookProbe = nil
		p662.look = nil
		p662.lastArt = nil
		p662.idleStep = nil
	end
	local v667 = p663.pose == "special" and 3 or (p663.pose == "attack" and (p664 < 0.12 and 1 or 2) or 0)
	local v668 = p663.key or p663.copiedKey
	if v668 then
		v668 = v_u_1.Heroes[p663.key or p663.copiedKey]
	end
	local v669
	if p663.awake and v668 then
		v669 = v668.awakeArt or "Awakened"
	else
		v669 = p663.art
	end
	if v668 and (v668.duoCards or v668.roseCards) then
		v669 = v668.art
	end
	if v668 and (v669 == "RosterC" or v669 == "AwakenedLaunch") and p663.pose == "special" then
		if p663.key == "sage" then
			v667 = p664 < 0.72 and 1 or (p664 < 1.15 and 2 or 3)
		else
			v667 = p664 < 0.22 and 1 or (p664 < 0.8 and 2 or 3)
		end
	end
	local v670
	if v669 == "Awakened" then
		v670 = table.find(v_u_1.HeroOrder, p663.key or p663.copiedKey)
	elseif v669 == "Enemies" then
		v670 = p663.row + 1
	else
		v670 = (p663.awake and v668 and v668.awakeRow or p663.row) * 4 + v667 + 1
	end
	local v671 = ((v669 ~= "NightShift" or not v_u_1.Winter.poses[v670]) and true or false) and v_u_10[v669]
	if v671 then
		v671 = v_u_10[v669][v670]
	end
	if v669 == "Jinwoo" then
		local v672 = 0
		local v673 = p661.clock * 6
		local v674 = math.floor(v673) % 4
		if p663.pose == "attack" then
			if p664 < 0.16 then
				local v675 = p664 * 20
				local v676 = math.floor(v675)
				v674 = math.min(3, v676)
				v672 = 1
			elseif p664 < 0.28 then
				v674 = 0
				v672 = 2
			elseif p664 < 0.4 then
				v674 = 1
				v672 = 2
			elseif p664 < 0.57 then
				v674 = 2
				v672 = 2
			elseif p664 < 0.65 then
				v674 = 3
				v672 = 2
			else
				local v677 = (p664 - 0.65) * 22
				local v678 = math.floor(v677)
				v674 = 3 - math.min(3, v678)
				v672 = 1
			end
		elseif p663.pose == "special" then
			if p664 < 0.25 then
				v674 = 0
				v672 = 2
			elseif p664 < 0.75 then
				local v679 = p664 * 16
				v674 = math.floor(v679) % 4
				v672 = 1
			elseif p664 < 1.95 then
				local v680 = (p664 - 0.75) * 18
				v674 = math.floor(v680) % 3
				v672 = 2
			elseif p664 < 2.3 then
				v674 = 2
				v672 = 2
			elseif p664 < 2.55 then
				v674 = 3
				v672 = 2
			else
				local v681 = (p664 - 2.55) * 12
				local v682 = math.floor(v681)
				v674 = 3 - math.min(3, v682)
				v672 = 1
			end
		end
		v671 = {
			["x"] = nil,
			["y"] = nil,
			["w"] = 256,
			["h"] = 256,
			["px"] = 128,
			["py"] = 240,
			["x"] = v674 * 256,
			["y"] = v672 * 256
		}
		v670 = v672 * 4 + v674 + 1
		if v672 == 2 and v_u_1.Assets.ShadowMelee then
			v669 = "ShadowMelee"
		end
	end
	if v669 == "AwakeJinwoo" or v669 == "AwakeJinwooPrestige" then
		local v683 = 0
		local v684 = p661.clock * 5
		local v685 = math.floor(v684) % 4
		if p663.pose == "attack" then
			v685 = p664 < 0.14 and 0 or (p664 < 0.6 and 2 or 3)
			v683 = 3
		elseif p663.pose == "special" then
			if p664 < 0.25 then
				v683 = 3
				v685 = 0
			elseif p664 < 0.75 then
				local v686 = p664 * 14
				v685 = math.floor(v686) % 4
				v683 = 1
			elseif p664 < 2.5 then
				local v687 = (p664 - 0.75) * 13
				v685 = math.floor(v687) % 2 + 1
				v683 = 2
			elseif p664 < 3 then
				v683 = 3
				v685 = 2
			else
				v683 = 3
				v685 = 3
			end
		end
		v670 = v683 * 4 + v685 + 1
		v671 = v_u_10[v669][v670]
	end
	if v668 and v668.compactPoseAtlas then
		local v688 = 0
		if p663.pose == "special" then
			v688 = p662.ultimatePose or v667
			if v668.season05 then
				local v689 = p663.key or p663.copiedKey
				local v690 = p663.awake
				if p662.kitKey ~= v689 or p662.kitAwake ~= v690 then
					p662.animationKit = v_u_1.Kit(v689, v690)
					p662.kitKey = v689
					p662.kitAwake = v690
				end
				local v691 = p662.animationKit
				v688 = p664 < v691.specialContacts[1] and 1 or 0
				for v692, v693 in ipairs(v691.specialContacts) do
					if v693 - 0.125 <= p664 and p664 < v693 + 0.11 then
						v688 = v692 == #v691.specialContacts and 3 or 2
					else
						if p664 >= v693 then
							continue
						end
						v688 = 1
					end
				end
			end
		elseif p663.pose == "attack" then
			local v694 = p663.key or p663.copiedKey
			local v695 = p663.awake
			if p662.kitKey ~= v694 or p662.kitAwake ~= v695 then
				p662.animationKit = v_u_1.Kit(v694, v695)
				p662.kitKey = v694
				p662.kitAwake = v695
			end
			local v696 = p662.animationKit.hits
			local v697 = v696 and (v696[1][1] or 0.32) or 0.32
			local v698
			if v696 then
				v698 = v696[#v696][1] or v697
			else
				v698 = v697
			end
			v688 = p664 < v697 - 0.075 and 1 or (p664 < v698 + 0.14 and 2 or 0)
		end
		v670 = (p663.awake and 4 or 0) + v688 + 1
		v671 = v_u_10[v669]
		if v671 then
			v671 = v_u_10[v669][v670]
		end
	elseif v668 and (v668.animationAtlas and (v669 ~= "Awakened" and v669 ~= "AwakenedLaunch")) then
		local v699 = p661.clock * 5
		local v700 = math.floor(v699) % 4
		local v701
		if p663.pose == "attack" or p663.pose == "special" then
			local v702 = p663.key or p663.copiedKey
			local v703 = p663.awake
			if p662.kitKey ~= v702 or p662.kitAwake ~= v703 then
				p662.animationKit = v_u_1.Kit(v702, v703)
				p662.kitKey = v702
				p662.kitAwake = v703
			end
			local v704 = p662.animationKit
			local v705 = p663.pose == "special"
			local v706 = not v705 or v704.specialContacts or ({ 0.6 } or nil)
			local v707 = v705 and v706[1] or (v704.hits and (v704.hits[1][1] or 0.32) or 0.32)
			local v708 = v705 and v706[#v706] or (v704.hits and (v704.hits[#v704.hits][1] or 0.32) or 0.32)
			v701 = v705 and 3 or 2
			if p664 < v707 - 0.16 then
				v700 = 0
			elseif p664 < v707 then
				v700 = 1
			elseif v708 + 0.16 < p664 then
				v700 = 3
			else
				v700 = 2
				local v709 = nil
				if v705 then
					for _, v710 in ipairs(v706) do
						if p664 >= v710 then
							continue
						end
						v709 = v710
					end
				else
					for _, v711 in ipairs(v704.hits or {}) do
						if p664 >= v711[1] then
							continue
						end
						v709 = v711[1]
					end
				end
				if v709 and (v709 - p664 < 0.14 and v709 - p664 > 0.02) then
					v700 = 1
				end
			end
			local v712
			if v705 then
				v712 = v704.specialDuration or 1.5
			else
				v712 = p663.duration or 0.8
			end
			local v713 = v668.legacyRework
			if v713 then
				if p663.normalKind == "melee" or (p663.role == "fighter" or p663.role == "tank") then
					v713 = not v705 or p663.lungeSpecial
				else
					v713 = false
				end
			end
			if not v705 and (v713 and (p664 < v712 * 0.18 or v712 * 0.82 < p664)) then
				local v714 = p664 * 18
				v700 = math.floor(v714) % 4
				v701 = 1
			end
			if v705 and p662.ultimatePose ~= nil then
				v700 = p662.ultimatePose
				v701 = 3
			end
		else
			v701 = 0
		end
		if (p663.key or p663.copiedKey) == "sage" and p663.pose == "special" then
			if v669 == "MoriPrestige" or v669 == "MoriAwakePrestige" then
				v700 = p664 < 0.28 and 0 or (p664 < 0.55 and 1 or (p664 < 0.74 and 0 or (p664 < 1.28 and 2 or 3)))
				v701 = 3
			elseif p664 < 0.2 then
				v701 = 2
				v700 = 0
			elseif p664 < 0.34 then
				v701 = 2
				v700 = 1
			elseif p664 < 0.55 then
				v701 = 2
				v700 = 2
			elseif p664 < 0.72 then
				v701 = 2
				v700 = 3
			elseif p664 < 0.82 then
				v701 = 3
				v700 = 1
			elseif p664 < 1.28 then
				v701 = 3
				v700 = 2
			else
				v701 = 3
				v700 = 3
			end
		elseif (p663.key or p663.copiedKey) == "sage" and p663.pose == "attack" and ((p663.renewalCount or (p663.attackCount or 0)) % 3 == 0 and p664 > 0.46) then
			v700 = p664 < 0.53 and 0 or 1
			v701 = 3
		end
		v670 = v701 * 4 + v700 + 1 + (p663.awake and (v668.awakeFrameOffset or 0) or 0)
		v671 = v_u_10[v669]
		if v671 then
			v671 = v_u_10[v669][v670]
		end
	end
	local v715 = p662.ascentPose
	if v715 then
		v670 = v715.cell
		v671 = v715.meta or v_u_10[v669][v670]
		v669 = v715.art or v669
	end
	local v716 = p663.art == "Enemies" and v_u_1.EnemyVisuals
	if v716 then
		v716 = v_u_1.EnemyVisuals[p663.row + 1]
	end
	if v716 then
		v669 = v716.art
		local v717 = p661.clock * 2
		local v718 = math.floor(v717) % 2 == 0 and 0 or 3
		if p662.guardPhase == nil then
			if p662.raidPose == nil then
				if p663.pose == "attack" or p663.pose == "special" then
					local v719 = v_u_66(p663, p663.pose == "special")
					local v720 = p663.raidBoss == "shadow" and ((p663.attackCount or 0) % 3 == 1 and p663.pose == "attack") and (p664 < 0.38 and 0.3 or (p664 < 0.5 and 0.42 or 0.54)) or v719
					v718 = p664 < v720 and 1 or (p664 < v720 + 0.18 and 2 or 3)
				end
			else
				v718 = p662.raidPose
			end
		else
			v718 = p662.guardPhase
		end
		v670 = v716.row * 4 + v718 + 1
		v671 = v_u_10[v669][v670]
	end
	if v669 == "IronEclipse" then
		local v721 = p661.clock * 4
		local v722 = math.floor(v721) % 4 + 1
		if p663.pose == "attack" then
			v670 = p664 < 0.18 and 5 or (p664 < 0.39 and 6 or (p664 < 0.63 and 7 or 8))
		elseif p663.pose == "charge" then
			v670 = p664 < 0.38 and 9 or 10
		else
			v670 = p663.pose == "special" and (p664 < 0.31 and 9 or (p664 < 0.79 and 10 or (p664 < 1.12 and 11 or 12))) or v722
		end
		if p662.riftScale and p662.guardPhase ~= nil then
			v670 = p662.guardPhase + 1
		end
		v671 = v_u_1.EclipseFrame(v670)
	end
	if not v671 then
		return
	end
	local v723 = v_u_1.SpriteBodyHeight
	if v723 then
		v723 = v_u_1.SpriteBodyHeight[v669]
	end
	local v724 = v716 and (p663.boss and v716.bossHeight or (p663.elite and v716.height * 1.12 or v716.height)) or (not v723 or p663.awake and v723.awakeDisplay or (v723.display or 125))
	local v725 = v669 == "NightShift" and 136 or v724
	local v726 = v669 == "IronEclipse" and 211 or v725
	if v668 and (v668.season05 and (v670 - 1) % 4 == 2) then
		local v727 = 0.85 * (p663.awake and v723.awake or v723.base) / v671.h
		v726 = v726 * math.clamp(v727, 1, 1.38)
	end
	p662.bodyHeight = v726
	p662.contactPose = (v670 - 1) % 4
	local v728 = p663.boss and 225 or 170
	local v729 = v716 and v726 / v716.body or v723 and v726 / (p663.awake and v723.awake or v723.base) or v728 / (v_u_1.SpriteCellSize[v669] or (v669 == "Awakened" and 341 or 256))
	local v730 = v669 ~= "IronEclipse" and v669 ~= "Enemies" and v_u_1.SpriteNativeLeft
	if v730 then
		v730 = v_u_1.SpriteNativeLeft[v669]
	end
	local v731 = ((not v730 or p663.side ~= 1) and true or false) and not v730
	if v731 then
		v731 = p663.side == 2
	end
	if p662.riftScale and (v716 or v669 == "IronEclipse") then
		v729 = v729 + (p662.riftScale - v729) * p662.riftBlend
		p662.bodyHeight = v671.h * v729
	end
	if v669 == "NightShift" then
		v729 = 0.544
		local v732 = p661.c.p
		if p663.side == 1 and (not p663.ownerId or p663.ownerId == v732.userId) then
			require(script.Parent.WinterStyle).outfit(p662.image, v732.winter26)
		end
	end
	if v715 then
		v729 = v729 + (v715.height / v671.h - v729) * v715.blend
		p662.bodyHeight = v671.h * v729
	end
	if v715 or p662.ascentTip then
		v671 = v_u_24.Crop(p662, v715, v671, v731)
	end
	p662.sprite = p662.sprite or {}
	p662.sprite.art = v669
	p662.sprite.index = v670
	p662.sprite.meta = v671
	p662.sprite.factor = v729
	p662.sprite.flip = v731
	local v733, v734
	if p662.lastArt == v669 and (p662.lastIndex == v670 and (p662.lastFlip == v731 and p662.lastFactor == v729)) then
		local v735 = p662.lastReleased
		local v736
		if v715 then
			v736 = v715.released or false
		else
			v736 = false
		end
		if v735 ~= v736 then
			if v715 then
				v733 = v715.released or false
			else
				v733 = false
			end
			p662.lastReleased = v733
			v734 = v715 and v715.asset or (v669 == "Vorakh" and v671.page or v_u_1.Assets[v669])
			if p662.texture ~= v734 then
				p662.image.Image = v734
				p662.texture = v734
			end
			p662.image.ImageRectOffset = Vector2.new(v671.x + (v731 and (v671.w or 0) or 0), v671.y)
			p662.image.ImageRectSize = Vector2.new(v731 and -v671.w or v671.w, v671.h)
			p662.image.Size = UDim2.fromOffset(v671.w * v729, v671.h * v729)
			p662.image.AnchorPoint = Vector2.new((v731 and v671.w - v671.px or v671.px) / v671.w, v671.py / v671.h)
			p662.image.Position = UDim2.fromOffset(85, 180)
			p662.image:SetAttribute("SpriteArt", v669)
			p662.image:SetAttribute("SpriteFrame", v670)
			p662.image:SetAttribute("SpriteFactor", v729)
			p662.lastArt = v669
			p662.lastIndex = v670
			p662.lastFlip = v731
			p662.lastFactor = v729
		end
	else
		if v715 then
			v733 = v715.released or false
		else
			v733 = false
		end
		p662.lastReleased = v733
		v734 = v715 and v715.asset or (v669 == "Vorakh" and v671.page or v_u_1.Assets[v669])
		if p662.texture ~= v734 then
			p662.image.Image = v734
			p662.texture = v734
		end
		p662.image.ImageRectOffset = Vector2.new(v671.x + (v731 and (v671.w or 0) or 0), v671.y)
		p662.image.ImageRectSize = Vector2.new(v731 and -v671.w or v671.w, v671.h)
		p662.image.Size = UDim2.fromOffset(v671.w * v729, v671.h * v729)
		p662.image.AnchorPoint = Vector2.new((v731 and v671.w - v671.px or v671.px) / v671.w, v671.py / v671.h)
		p662.image.Position = UDim2.fromOffset(85, 180)
		p662.image:SetAttribute("SpriteArt", v669)
		p662.image:SetAttribute("SpriteFrame", v670)
		p662.image:SetAttribute("SpriteFactor", v729)
		p662.lastArt = v669
		p662.lastIndex = v670
		p662.lastFlip = v731
		p662.lastFactor = v729
		return
	end
end
local function v_u_754(p737, p738, p739, p740, p741, p742, p743) -- name: actorDepth
	-- upvalues: (copy) v_u_1
	local v744 = p741 / 10
	local v745 = math.floor(v744)
	local v746 = math.clamp(v745, -10, 69)
	local v747 = v746 + 20
	if p739.side ~= 1 or (not p740 or (not v_u_1.Heroes[p740] or (p739.summoned or (p739.hp <= 0 or (p739.boss or (p739.raidBoss or p739.rushBoss)))))) then
		return v747
	end
	local v748 = p738.crownClip
	local v749 = false
	local v750 = false
	if v748 and ((p738.crownStep or 0) > 0 and v748.key == p739.look) then
		v750 = v748.idx % 2 == 0
		p742 = true
	elseif p739.pose == "special" then
		p742 = v749
		v750 = true
	else
		local v751 = not p743 and p737.ud1Soul
		if v751 then
			v751 = p737.ud1Soul.casts[p739.id]
		end
		local v752 = p737.tideV05
		if v752 then
			v752 = p737.tideV05.casts[p739.id]
		end
		if v751 and (p737.clock >= v751.at and p737.clock < v751.at + v751.move.duration) then
			v750 = v751.index % 2 == 0
			p742 = not v750
			if p742 then
				p742 = v751.move.melee
			end
		elseif v752 and (v752.ult and p737.clock >= v752.at) and p737.clock < v752.at + (v752.aw and 2.08 or 1.86) then
			p742 = v749
			v750 = true
		elseif p742 then
			p742 = p739.pose == "attack"
		end
	end
	if not (v750 or p742) then
		return v747
	end
	local v753 = (v746 + 10) / 4
	return (v750 and 118 or 94) + math.floor(v753)
end
function v_u_39.Update(p755, p756, p757) -- name: Update
	-- upvalues: (copy) v_u_98, (copy) v_u_56, (copy) v_u_96, (copy) v_u_99, (copy) v_u_2, (copy) v_u_95, (copy) v_u_476, (copy) v_u_19, (copy) v_u_18, (copy) v_u_17, (copy) v_u_20, (copy) v_u_16, (copy) v_u_15, (copy) v_u_97, (copy) v_u_3, (copy) v_u_14, (copy) v_u_22, (copy) v_u_23, (copy) v_u_58, (copy) v_u_136, (copy) v_u_24, (copy) v_u_25, (copy) v_u_26, (copy) v_u_59, (copy) v_u_21, (copy) v_u_36, (copy) v_u_1, (copy) v_u_66, (copy) v_u_754, (copy) v_u_38, (copy) v_u_40, (copy) v_u_582, (copy) v_u_7, (copy) v_u_8, (copy) v_u_57, (copy) v_u_10, (copy) v_u_11, (copy) v_u_12, (copy) v_u_4
	v_u_98.Reset(p755)
	local v758 = p757 or p756
	local v759 = os.clock()
	local v760 = p755.c
	local v761 = v760.b
	if not v760.p then
		return
	end
	if not v760.rift then
		v_u_56(v760)
	end
	if v761 and (not v761.paused and v758 > 0) then
		p755.frameCost = (p755.frameCost or 0.016666666666666666) * 0.92 + math.min(v758, 0.072) * 0.08
		if p755.frameCost > 0.035 then
			p755.reducedLayers = true
		elseif p755.frameCost < 0.024 then
			p755.reducedLayers = false
		end
	end
	local v762 = v760.p.settings
	local v763
	if v761 then
		v763 = v761.paused or false
	else
		v763 = false
	end
	local v764 = v761 and (v761.speed or 1) or 1
	local v765 = tostring(v764)
	local v766 = tostring(v763)
	local v767 = v762.sfxVolume
	local v768 = v762.sfx
	local v769 = v765 .. v766 .. v767 .. tostring(v768)
	if p755.lastAudio ~= v769 or (p755.nextMixUpdate or 0) <= v759 then
		v760.audio.muted = not v762.sfx
		v760.audio:Update(v764, v763, v762.sfxVolume)
		p755.lastAudio = v769
		p755.nextMixUpdate = v759 + 0.12
	end
	if not v761 then
		p755:UpdateFocus(0, false)
		p755.bossBanner.Visible = false
		if p755.battleId then
			v_u_96.clear(p755)
			v_u_99.clear(p755)
			p755.battleId = nil
			p755.packet = nil
			v760.audio:ClearHeroSkills()
			v760:ClearCutins()
			if p755.starfall then
				require(script.Parent.WyrmStarfallFX).clear(p755)
			end
			if p755.trainLights then
				v_u_2.clear(p755)
			end
			v_u_95.Clear(p755)
			for _, v770 in pairs(p755.views) do
				if v770.presence then
					v770.presence.group.Visible = false
				end
				if not v770.mantle then
					continue
				end
				v_u_476(p755, v770, v770.data, false)
			end
			if v_u_19 then
				v_u_19.Clear(p755)
			end
			if v_u_18 then
				v_u_18.Clear(p755)
			end
			if v_u_17 then
				v_u_17.Clear(p755)
			end
			if v_u_20 then
				v_u_20.Clear(p755)
			end
			if v_u_16 then
				v_u_16.Clear(p755)
			end
			if v_u_15 then
				v_u_15.Clear(p755)
			end
			v_u_98.Clear(p755)
			v_u_97.Clear(p755)
			v_u_3.Clear(p755)
			p755.resonance:Clear()
			v_u_14.Clear(p755)
			v_u_22.Clear(p755)
			v_u_23.Clear(p755)
			if p755.riftFX then
				p755.riftFX:close()
				p755.riftFX = nil
			end
			if p755.gateFX then
				p755.gateFX:close()
				p755.gateFX = nil
			end
			if p755.crownFX then
				p755.crownFX:close()
				p755.crownFX = nil
			end
			if p755.modeFX then
				p755.modeFX:close()
				p755.modeFX = nil
			end
			if p755.worldFX then
				v_u_58.clear(p755)
			end
			p755.bossFX:Clear()
			p755.raidFX:Clear()
			p755.crescendo:Clear()
			p755.prestige:Clear()
		end
		if v760.music then
			v760.music:Update(p756, {
				["units"] = nil,
				["mode"] = "lobby",
				["units"] = {}
			}, v760.p.settings)
		end
		local v771 = v760.toast
		local v772
		if os.clock() < (v760.toastUntil or 0) then
			v772 = not v760.overlay or v760.toastOverModal
		else
			v772 = false
		end
		v771.Visible = v772
		v760.cutin.Visible = false
		return
	end
	if p755.packet ~= v761 then
		p755:Receive(v761)
	end
	local v773 = os.clock()
	local v774 = v761.paused and 0 or p756 * v761.speed
	if v760.music then
		v760.music:Update(p756, v761, v760.p.settings)
	end
	local v775 = p755.c.p and (p755.c.p.settings and p755.c.p.settings.dataSaver) and 0.2 or 0.1
	local v776 = v761.time
	local v777 = v775 + 0.1
	local v778 = v773 - p755.receivedAt
	local v779 = v776 + (math.min(v777, v778) - v775) * v761.speed
	if v760.rift then
		p755.clock = v761.time
	elseif v761.done then
		local v780 = v761.time + 1.2
		local v781 = p755.clock
		local v782 = v761.time
		local v783 = math.max(v781, v782)
		local v784 = v761.speed
		local v785 = v783 + p756 * math.max(1, v784)
		p755.clock = math.min(v780, v785)
	elseif v761.paused or (v761.choice or (v761.rescueLeft or v761.time <= 0)) then
		p755.clock = v761.time
	else
		local v786 = v779 - p755.clock - v774
		local v787 = v761.speed
		local v788 = v786 / math.max(0.001, v787)
		local v789 = 1 + v788 * 5
		local v790 = v774 * math.clamp(v789, 0.85, 1.15)
		local v791 = p755.clock + v790
		if v788 > 0.4 then
			local v792 = v779 - 0.08 * v761.speed
			v791 = math.max(v791, v792)
		end
		local v793 = p755.clock
		local v794 = v761.time + 0.1 * v761.speed
		local v795 = math.min(v794, v791)
		p755.clock = math.max(v793, v795)
	end
	for _, v796 in pairs(p755.views) do
		v796.shownPose = v_u_98.Pose(p755, (v_u_136(v796, p755.clock)))
	end
	v_u_24.Prepare(p755, p755.clock, v762.fx)
	v_u_25.Prepare(p755, p755.clock, v762.fx)
	v_u_26.Prepare(p755, p755.clock, v762.fx)
	if p755.modeFX then
		p755.modeFX:step(v761, p755.unitMap[p755.modeFX.id], p755.clock, v764, v763 or v761.choice)
	end
	if p755.worldFX then
		v_u_58.step(p755, v761)
	end
	local v797 = p755.actors.AbsoluteSize.X
	local v798 = v760.designWidth or 1280
	local v799 = v797 / math.max(1, v798)
	for v800, v801 in pairs(p755.views) do
		local v802 = v801.shownPose
		local v803, v804 = v760:Position(v802)
		if v760.rift and v802.side == 2 then
			v801.x = v803
			v801.y = v804
			if not v801.retire then
				continue
			end
			v801.frame:Destroy()
			p755.views[v800] = nil
			p755.resonance.enemyAt[v800] = nil
			p755.resonance.casts[v800] = nil
		else
			local v805 = v_u_58.actor(v802)
			local v806 = not v_u_99.boss(p755, v802)
			if v806 then
				v806 = v_u_59.get(v802, v761.mode, v761.diff)
			end
			local v807 = p755.crownFX or p755.gateFX
			if not v807 or (v807.id ~= v802.id or not v807) then
				v807 = nil
			end
			local v808 = v802.art == "Enemies" and v802.row ~= 7 and not v806
			if v808 then
				v808 = not v807
				if v808 then
					v808 = not v805
				end
			end
			local v809 = p755.clock - (v802.poseAt or 0)
			local v810 = math.max(0, v809)
			local v811
			if v802.normalKind == "authority" and v802.pose ~= "special" then
				v811 = false
			elseif v802.role == "fighter" or (v802.role == "tank" or v802.key == "bloodwing") then
				v811 = true
			elseif v802.pose == "special" then
				v811 = v802.lungeSpecial or v808
			else
				v811 = v808
			end
			if v805 or p755.crownFX and v807 then
				v811 = false
			end
			local v812 = v802.key or v802.copiedKey
			local v813 = p755.ud1Mythic
			if v813 then
				v813 = p755.ud1Mythic.casts[v800]
			end
			if v813 and (v813.id >= 11 and (p755.clock >= v813.at and p755.clock < v813.at + v813.move.duration)) then
				v811 = false
			end
			if v812 == "ud1_tide" then
				if v802.pose == "special" then
					v811 = false
				elseif v801.tideSkillAt then
					local v814 = v801.tideSkillAt - (v802.poseAt or -99)
					if math.abs(v814) < 0.01 then
						v811 = false
					end
				end
			end
			if v_u_15 and (v812 == "zephyr" and (v802.pose == "special" or (v802.attackCount or 0) % 3 == 0)) then
				v811 = false
			end
			local v815 = ((not v_u_17 or v802.key ~= "jinhyeok") and (not v_u_18 or v802.key ~= "hanislat") and true or false) and v_u_19
			if v815 then
				v815 = v802.key == "yurnet"
			end
			if v815 or (v812 == "sera" or (v_u_99.owns(p755, v802) or v_u_99.linked(p755, v802))) then
				v811 = false
			end
			local v816 = v_u_96.owns(v802) or (v_u_21.Has(v802.look) or v802.look == "kangwoo")
			if v816 then
				v811 = false
			end
			local v817
			if v815 or (v816 or (not v812 or (v_u_99.owns(p755, v802) or (v_u_99.linked(p755, v802) or v802.pose ~= "special")))) then
				v817 = nil
			else
				if v801.ultimateKey ~= v812 or v801.ultimateAwake ~= v802.awake then
					local v818 = v_u_36.Profile
					local v819 = v802.awake
					local v820 = v802.awake
					if v801.kitKey ~= v812 or v801.kitAwake ~= v820 then
						v801.animationKit = v_u_1.Kit(v812, v820)
						v801.kitKey = v812
						v801.kitAwake = v820
					end
					v801.ultimateProfile = v818(v812, v819, v801.animationKit)
					v801.ultimateKey = v812
					v801.ultimateAwake = v802.awake
				end
				v817 = v801.ultimateProfile
			end
			v801.ultimatePose = nil
			local v821, v822, v823
			if v817 then
				local v824
				v821, v822, v824, v823 = v_u_36.Pose(v817, v810, v802.side)
				v801.ultimatePose = v824
			else
				v823 = nil
				v822 = nil
				v821 = nil
			end
			if v811 and (v802.pose == "attack" or v802.pose == "special" and (v802.key == "shadow" or (v802.key == "sage" or (v802.lungeSpecial or v808)))) and v802.target then
				local v825 = p755.views[v802.target]
				local v826 = v825 and v825.shownPose or p755.unitMap[v802.target]
				if v826 then
					local v827, v828 = v760:Position(v826)
					local _ = 715 + ((v760.designWidth or 1280) - 1280) * 0.5
					local v829 = v827 - (v802.side == 1 and (86 + (v802.slot - 1) * 20 or -86) or -86)
					local v830
					if v826.target == v802.id and v826.pose == "attack" then
						if v826.role == "fighter" or v826.role == "tank" then
							v830 = true
						elseif v826.art == "Enemies" and v826.row ~= 7 then
							v830 = not v826.worldChapter
						else
							v830 = false
						end
					else
						v830 = false
					end
					if v830 then
						v829 = (v803 + v827) * 0.5 + (v802.side == 1 and -65 or 65)
					end
					if v801.dashAt == v802.poseAt and (v801.dashTarget == v802.target and v801.dashX ~= v829) then
						local v831 = v801.dashX
						local v832 = v774 * 15
						local v833 = math.min(1, v832)
						v829 = v831 + (v829 - v831) * v833
					end
					v801.dashAt = v802.poseAt
					v801.dashTarget = v802.target
					v801.dashX = v829
					local v834 = (v760.designHeight or 720) - 145 - (v760.hudFieldLift or 0)
					local v835 = v828 + (v802.side == 1 and (v802.slot % 2 == 1 and -32 or 22) or 0)
					local v836 = math.min(v834, v835)
					if v760.minContactY then
						local v837 = v760.minContactY
						v836 = math.max(v836, v837)
					end
					local v838
					if v802.pose == "special" then
						v838 = v802.specialDuration or (v802.key == "sage" and 1.9 or 2.8)
					else
						v838 = v802.duration
					end
					if v808 then
						v838 = v_u_66(v802, v802.pose == "special") + 0.35
					end
					local v839 = v810 / v838
					local v840 = math.clamp(v839, 0, 1)
					if v823 then
						v803 = v803 + (v829 - v803) * v823
						v804 = v804 + (v836 - v804) * v823
					else
						local v841
						if v840 < 0.22 then
							local v842 = v840 / 0.22
							v823 = v842 * v842 * (3 - 2 * v842)
							if v823 then
								v803 = v803 + (v829 - v803) * v823
								v804 = v804 + (v836 - v804) * v823
							else
								if v840 > 0.78 then
									v841 = (1 - v840) / 0.22
									v823 = v841 * v841 * (3 - 2 * v841) or 1
								else
									v823 = 1
								end
								v803 = v803 + (v829 - v803) * v823
								v804 = v804 + (v836 - v804) * v823
							end
						else
							if v840 > 0.78 then
								v841 = (1 - v840) / 0.22
								v823 = v841 * v841 * (3 - 2 * v841) or 1
							else
								v823 = 1
							end
							v803 = v803 + (v829 - v803) * v823
							v804 = v804 + (v836 - v804) * v823
						end
					end
				end
			end
			if v821 then
				v803 = v803 + v821
				v804 = v804 + v822
			end
			if v816 and v801.crownPool then
				v803, v804 = v_u_21.Position(p755, v801, v802, v803, v804)
			end
			if v812 == "night_dispatch" and (v802.pose == "attack" or v802.pose == "special") then
				local v843 = v802.side == 1 and 1 or -1
				if v802.pose == "attack" then
					local v844 = (v810 - 0.06) / 0.075
					local v845 = math.clamp(v844, 0, 1)
					local v846 = (v810 - 0.15) / 0.26
					local v847 = 1 - math.clamp(v846, 0, 1)
					v803 = v803 + v843 * (v845 * 14 - 6) * v847
				else
					local v848 = v810 / 0.18
					local v849 = math.clamp(v848, 0, 1)
					local v850 = (v810 - 0.55) / 0.26
					v803 = v803 - v843 * (v849 * (1 - math.clamp(v850, 0, 1))) * 7
				end
			end
			local v851 = not (p755.valorPoses and p755.valorPoses[v800]) and (not (p755.rosePoses and p755.rosePoses[v800]) and p755.ascentPoses)
			if v851 then
				v851 = p755.ascentPoses[v800]
			end
			v801.ascentPose = v851
			if v851 then
				v803 = v851.x
				v804 = v851.y
				v822 = 0
			elseif p755.valorPull and p755.valorPull[v800] then
				v803 = v803 + p755.valorPull[v800]
				v804 = v804 + (p755.valorLift and (p755.valorLift[v800] or 0) or 0)
			end
			if p755.teamPixels and not v851 then
				v802, v803, v804, v810 = v_u_97.Pose(p755, v802, v803, v804, v810)
			end
			if v801.spearAssist then
				v802, v803, v804, v810 = v_u_96.assist(p755, v801, v802, v803, v804, v810)
			end
			local v852
			if v815 then
				v803, v804, v852 = (v802.key == "yurnet" and v_u_19 or (v802.key == "hanislat" and v_u_18 or v_u_17)).Position(p755, v801, v802, v803, v804)
			else
				v852 = v822 or 0
			end
			v801.riftScale = nil
			if v805 then
				v803, v804, v852 = v_u_58.pose(p755, v801, v802, v805, v803, v804)
			elseif v806 then
				v803, v804, v852 = v_u_59.pose(p755, v801, v802, v806, v803, v804, v810, (v_u_66(v802, v802.pose == "special")))
			elseif v807 then
				v803, v804, v852 = v807:pose(p755, v801, v802, v803, v804, v852)
			else
				v801.guardPhase = nil
				v801.guardAngle = nil
				v801.guardMove = nil
				v801.riftScale = nil
			end
			local v853
			if v802.raidBoss then
				local v854, v855
				v854, v853, v855 = p755.raidFX:Pose(v802, p755.clock, v761.bossNuke)
				v801.raidPose = v855
				if v854 then
					v803 = v803 + v854
					v804 = v804 + v853
				else
					v853 = v852
				end
			else
				v853 = v852
			end
			if p755.modeFX and (p755.modeFX.id == v800 and p755.modeFX.charge) then
				v803, v804, v853 = p755.modeFX:pose(p755, v801, v802, v803, v804, v853)
			end
			if p755.nyCombat then
				v803, v804, v853 = v_u_99.motion(p755, v801, v802, v803, v804, v853)
			end
			local v856 = p755.clock - (v801.hitAt or -10)
			if v856 < 0.18 then
				local v857 = v801.push or 0
				local v858 = math.max(0, v856) / 0.18 * 3.141592653589793
				v803 = v803 + v857 * math.sin(v858)
			end
			if v760.rift and (v802.side == 1 and v802.target) then
				local v859 = p755.unitMap[v802.target]
				local v860
				if v859 then
					v860 = v760.rift.actors[v859.source]
				else
					v860 = v859
				end
				if v860 then
					local v861 = ((v860.px or v860.x) + v860.size * 0.34) / 0.6 - (v859.boss and 99 or 75) - ((v802.slot or 1) - 1) * 12
					v803 = math.min(v803, v861)
				end
			end
			local v862, v863
			if p755.kangwoo and v762.fx then
				v862, v863 = v_u_20.Clearance(p755, v800)
			else
				v863 = 0
				v862 = 0
			end
			if v815 then
				local v864 = v802.awake and v762.fx and 91 or 0
				local v865 = v802.key == "yurnet" and (v762.fx and v801.yurnetCast == 4) and 145 or v864
				local v866 = v802.target
				if v866 then
					v866 = p755.views[v802.target]
				end
				if v866 and v866.x then
					local v867 = v803 - v866.x
					if math.abs(v867) < 205 then
						local v868 = v803 - v866.x
						local v869 = 205 - math.abs(v868)
						local v870 = math.clamp(v869, 0, 68)
						v865 = math.max(v865, v870)
					end
				end
				v862 = math.max(v862, v865)
			end
			v801.kingLift = v863
			local v871 = v804 - v863
			if v799 > 0 then
				local v872 = v803 * v799
				v803 = math.round(v872) / v799
				local v873 = v871 * v799
				v871 = math.round(v873) / v799
			end
			if v801.x ~= v803 or v801.y ~= v871 then
				v801.frame.Position = UDim2.fromOffset(v803, v871)
				v801.x = v803
				v801.y = v871
			end
			local v874 = v_u_754(p755, v801, v802, v812, v871, v811 or v815, v813)
			if v802.key == "yurnet" and v801.yurnetCast then
				v874 = math.max(93, v874)
			end
			if v801.frame.ZIndex ~= v874 then
				v801.frame.ZIndex = v874
			end
			local v875 = v871 - v853 + 2 + v863
			if (not v813 or v813.id < 11) and (v801.shadowX ~= v803 or v801.shadowY ~= v875) then
				v801.shadow.Position = UDim2.fromOffset(v803, v875)
				v801.shadowX = v803
				v801.shadowY = v875
			end
			p755:Sprite(v801, v802, v810)
			if p755.nyCombat then
				v_u_99.partner(p755, v801, v802)
			end
			local v876 = v801.data
			if v806 then
				local v877 = v_u_59.trail
				local v878 = v762.fx
				if v878 then
					v878 = not v761.done
				end
				v877(p755, v801, v878)
			end
			if not v_u_99.boss(p755, v876) then
				v_u_38.Update(v801, v876, v761, p755.clock, v760.p.settings.fx)
			end
			local v879 = v871 + (180 - (v876.boss and -50 or -10)) * (v760.hudZoom or 1) - (v801.bodyHeight or 140) - 28 + (v863 - v862)
			local v880 = v803 + (v851 and (v851.vitalsOffset or 0) or 0) + (v801.ud1OffsetX or 0)
			if v801.vitalsX ~= v880 or v801.vitalsY ~= v879 then
				v801.healthFrame.Position = UDim2.fromOffset(v880, v879)
				v801.vitalsX = v880
				v801.vitalsY = v879
			end
			local v881 = v760.p.settings.flash
			if v881 then
				if v856 >= 0 then
					v881 = v856 < 0.065
				else
					v881 = false
				end
			end
			if not v801.painted or (v801.hitTint ~= v881 or (v801.summonTint ~= v876.summoned or v801.baseTint ~= v876.tint)) then
				v801.image.ImageColor3 = v881 and Color3.fromRGB(245, 224, 255) or v876.summoned and v_u_40.purple or (v876.tint and Color3.fromHex(v876.tint) or Color3.new(1, 1, 1))
				v801.painted = true
				v801.hitTint = v881
				v801.summonTint = v876.summoned
				v801.baseTint = v876.tint
			end
			if v876.hp <= 0 and not v801.deadAt then
				v801.deadAt = p755.clock
			end
			local v882
			if v801.deadAt then
				local v883 = (p755.clock - v801.deadAt) / 0.38
				v882 = math.clamp(v883, 0, 1) or 0
			else
				v882 = 0
			end
			local v884 = v882 + (v876.summoned and (0.2 * (1 - v882) or 0) or 0)
			local v885 = (v851 and v851.valorAngle or (v801.guardAngle or 0)) * (1 - v882) + v882 * (v876.side == 1 and -20 or 20)
			if v801.paintAlpha ~= v884 then
				v801.image.ImageTransparency = v884
				v801.paintAlpha = v884
			end
			if v801.paintRotation ~= v885 then
				v801.image.Rotation = v885
				v801.paintRotation = v885
			end
			if v801.frame.Visible ~= (v882 < 1) then
				v801.frame.Visible = v882 < 1
			end
			local v886 = v_u_582(v801, v876)
			local v887
			if v882 == 0 then
				v887 = v886
			else
				v887 = false
			end
			if v882 >= 0.5 then
				v886 = false
			end
			if v801.healthFrame.Visible ~= v887 then
				v801.healthFrame.Visible = v887
			end
			if v801.shadow.Visible ~= v886 then
				v801.shadow.Visible = v886
			end
			if v801.bar.Visible ~= (v882 == 0) then
				v801.bar.Visible = v882 == 0
			end
			if v801.energy.Visible ~= (v882 == 0) then
				v801.energy.Visible = v882 == 0
			end
			local v888 = v801.displayHP
			local v889 = v876.hp
			local v890 = p756 * 16
			local v891 = math.min(1, v890)
			v801.displayHP = v888 + (v889 - v888) * v891
			local v892 = v801.hpWidth
			local v893 = v801.displayHP
			local v894 = v876.maxHp
			local v895 = v893 / math.max(1, v894)
			local v896 = v892 * math.clamp(v895, 0, 1)
			local v897 = math.round(v896)
			if v801.fillWidth ~= v897 then
				v801.fill.Size = UDim2.fromOffset(v897, v801.hpHeight)
				v801.fillWidth = v897
			end
			if (v801.look or (v876.key or v876.copiedKey) and v_u_1.Heroes[v876.key or v876.copiedKey].compactPoseAtlas) and (v876.pose == "idle" and (v876.hp > 0 and v801.sprite)) then
				local v898 = v801.sprite
				local v899 = v898.meta.h * v898.factor
				local v900 = p755.clock * 3.3 + (v876.slot or 0)
				local v901 = 1.5 * math.sin(v900)
				local v902 = math.round(v901)
				if v801.idleStep ~= v902 then
					v801.image.Size = UDim2.fromOffset(v898.meta.w * v898.factor, v899 + v902)
					v801.idleStep = v902
				end
			else
				v801.idleStep = nil
			end
			if not v801.retire or p755.clock < v801.retire then
				continue
			end
			v801.frame:Destroy()
			v801.healthFrame:Destroy()
			v801.shadow:Destroy()
			p755.views[v800] = nil
			if p755.valorCache then
				p755.valorCache[v800] = nil
			end
			if p755.roseCache then
				p755.roseCache[v800] = nil
			end
			if p755.ascentCache then
				p755.ascentCache[v800] = nil
			end
			local v903 = p755.resonance
			v903.enemyAt[v800] = nil
			v903.casts[v800] = nil
			for _, v904 in ipairs({
				"rain",
				"dial",
				"feathers",
				"aeon"
			}) do
				local v905 = v903[v904]
				if not (v905 and v905.seen) then
					continue
				end
				v905.seen[v800] = nil
			end
		end
	end
	local v906 = p755.bossFX
	local v907 = p755.clock
	local v908 = v761.mode ~= "ny_last_hour" and v760.p.settings.fx and not (p755.worldFX or v761.done)
	if v908 then
		local v909 = p755.modeFX
		if v909 then
			v909 = p755.modeFX.charge
		end
		v908 = not v909
		if v908 then
			local v910 = p755.crownFX
			if v910 then
				v910 = p755.crownFX:loaded()
			end
			v908 = not v910
		end
	end
	v906:Update(v761, v907, v908)
	if #p755.queue > 0 then
		local v911 = p755.due or {}
		p755.due = v911
		local v912 = 0
		for _, v913 in ipairs(p755.queue) do
			if v913.time <= p755.clock then
				table.insert(v911, v913)
			else
				v912 = v912 + 1
				p755.queue[v912] = v913
			end
		end
		for v914 = #p755.queue, v912 + 1, -1 do
			p755.queue[v914] = nil
		end
		if #v911 > 1 then
			table.sort(v911, v_u_7)
		end
		if not v761.done then
			v_u_98.Prepare(p755, v911)
		end
		v_u_99.prepare(p755, v911)
		for _, v915 in ipairs(v911) do
			if v761.done and v915.time > v761.time or p755.duetV02 and p755.duetV02.skip[v915] then
				continue
			end
			p755:Event(v915)
		end
		table.clear(v911)
	end
	if p755.teamPixels then
		if p755.teamPixels.ink and p755.teamPixels.ink.warming then
			v_u_97.Loaded(p755)
		end
		v_u_97.Draw(p755, v762.fx)
	end
	if p755.ud1Fx or (p755.tideV05 or (p755.greedA or (p755.ud1Soul or p755.ud1Mythic))) then
		v_u_95.Draw(p755, v762.fx)
	end
	if p755.zephyr then
		v_u_15.Update(p755, v762.fx)
	end
	if p755.frey then
		v_u_16.Update(p755, v762.fx)
	end
	if p755.jinhyeok then
		v_u_17.Update(p755, v762.fx)
	end
	if p755.hanislat then
		v_u_18.Update(p755, v762.fx)
	end
	if p755.yurnet then
		v_u_19.Update(p755, v762.fx)
	end
	if p755.kangwoo then
		v_u_20.Update(p755, v762.fx)
	end
	v_u_98.Render(p755, v762.fx)
	v_u_99.render(p755, v762.fx)
	v_u_96.render(p755, v762.fx)
	for _, v916 in pairs(p755.views) do
		if v916.oni or (v916.data.look == "kangwoo" or not (v916.data.look or v916.mantle)) then
			continue
		end
		local v917 = p755.duetV02
		if v917 then
			v917 = p755.duetV02.lookPos[v916]
		end
		local v918 = v916.x
		local v919 = v916.y
		if v917 then
			local v920 = v917[1]
			local v921 = v917[2]
			v916.x = v920
			v916.y = v921
		end
		local v922 = v_u_476
		local v923 = v916.data
		local v924 = v762.fx
		if v924 then
			v924 = not v916.retire
		end
		v922(p755, v916, v923, v924)
		v916.x = v918
		v916.y = v919
	end
	p755:UpdateFocus(v761.paused and not v761.done and 0 or p756, v762.fx, v761.bossNuke ~= nil, v761.done)
	v760:UpdateCutins(v773, v761)
	local v925 = v760.toast
	local v926 = v773 < (v760.toastUntil or 0) and (not v760.overlay or v760.toastOverModal)
	if v926 then
		v926 = not v760.cutin.Visible or v760.overlay ~= nil
	end
	v925.Visible = v926
	local v927
	if v761 then
		v927 = v761.secretStage == "fight"
	else
		v927 = v761
	end
	local v928 = p755.bossBanner
	local v929 = (v761 ~= nil and (v761.bossNuke ~= nil or (v927 or (v761.mode == "guild" or (v761.mode == "element" or (v761.mode == "rush" or v761.mode == "raid"))))) and true or false) and not v761.done
	if v929 then
		if (v927 or (v761.mode == "rush" or (v761.mode == "raid" or (v761.elementDomain or v761.bossNuke ~= nil)))) and v760.overlay == nil then
			v929 = v761.bossNuke ~= nil and true or not v760.cutin.Visible
		else
			v929 = false
		end
	end
	v928.Visible = v929
	if p755.bossBanner.Visible and (p755.bannerPacket ~= v761 or (p755.bannerWidth ~= v760.designWidth or (p755.bannerZoom ~= v760.hudZoom or (p755.bannerFloor ~= v760.hudNoticeFloor or v761.bossNuke)))) then
		p755.bannerPacket = v761
		p755.bannerWidth = v760.designWidth
		p755.bannerZoom = v760.hudZoom
		p755.bannerFloor = v760.hudNoticeFloor
		local v930 = v760.hudNoticeFloor or 0
		local v931 = math.max(190, v930)
		if v761.bossNuke and v760.cutin.Visible then
			local v932 = v760.designHeight or 720
			local v933 = v760.cutin
			local v934 = v933.Position.Y.Scale * v932 + v933.Position.Y.Offset + (1 - v933.AnchorPoint.Y) * (v933.Size.Y.Scale * v932 + v933.Size.Y.Offset) * (v760.hudZoom or 1)
			local v935 = math.ceil(v934) + 6
			local v936 = v932 - 125
			v931 = math.clamp(v935, 190, v936)
		end
		p755.bossBanner.Position = UDim2.fromOffset(((v760.designWidth or 1280) - 480 * (v760.hudZoom or 1)) / 2, v931)
		local v937 = v761.bossNuke
		local v938 = v_u_1.ElementDomains[v761.element]
		local v939 = p755.bossBannerTitle
		local v940, v941, v942, v943, v944, v945, v946, v947, v948, v949, v950, v951, v952, v953, v954
		if v937 then
			local v955 = string.format
			local v956 = v937.untilAt - v761.time
			v940 = "COLLAPSE / " .. v955("%.1fs", (math.max(0, v956)))
			if v940 then
				v939.Text = v940
				p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
				v941 = p755.bossBannerHint
				if v937 then
					v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				elseif v761.mode == "rush" then
					v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
					v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
					v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
					if not v942 then
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						goto l600
					end
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				else
					v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
					::l600::
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				end
			else
				v940 = v761.mode == "rush" and "PILE / " .. v_u_8.Integer(v_u_1.BattleGems(p755.c.p, v761.rush and (v761.rush.pile or 0) or 0)) .. " GEMS"
				if v940 then
					v939.Text = v940
					p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v941 = p755.bossBannerHint
					if v937 then
						v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					elseif v761.mode == "rush" then
						v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
						v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
						v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
						if not v942 then
							v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
							goto l600
						end
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					else
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						::l600::
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					end
				elseif v761.mode == "raid" then
					v954 = (v761.raidRage or 0) * 100 + 0.5
					v940 = "RAGE / +" .. math.floor(v954) .. "% ATK"
					if v940 then
						v939.Text = v940
						p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v941 = p755.bossBannerHint
						if v937 then
							v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
							v941.Text = v942
							p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
							v943 = p755.bossBannerFill
							v944 = UDim2.fromOffset
							if v937 then
								v945 = v937.damage / v937.need
								v946 = 480 * math.clamp(v945, 0, 1) or 480
							else
								v946 = 480
							end
							v943.Size = v944(v946, 4)
							if v937 and v937.name then
								v947 = p755.bossBannerTitle
								v948 = v937.name
								v949 = string.format
								v950 = v937.untilAt - v761.time
								v951 = math.max(0, v950) * 10 - 1e-6
								v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
								p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
							end
							if v927 then
								if not v937 then
									p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
								end
								if not v937 then
									p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
								end
							end
						elseif v761.mode == "rush" then
							v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
							v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
							v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
							if not v942 then
								v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
								goto l600
							end
							v941.Text = v942
							p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
							v943 = p755.bossBannerFill
							v944 = UDim2.fromOffset
							if v937 then
								v945 = v937.damage / v937.need
								v946 = 480 * math.clamp(v945, 0, 1) or 480
							else
								v946 = 480
							end
							v943.Size = v944(v946, 4)
							if v937 and v937.name then
								v947 = p755.bossBannerTitle
								v948 = v937.name
								v949 = string.format
								v950 = v937.untilAt - v761.time
								v951 = math.max(0, v950) * 10 - 1e-6
								v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
								p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
							end
							if v927 then
								if not v937 then
									p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
								end
								if not v937 then
									p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
								end
							end
						else
							v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
							::l600::
							v941.Text = v942
							p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
							v943 = p755.bossBannerFill
							v944 = UDim2.fromOffset
							if v937 then
								v945 = v937.damage / v937.need
								v946 = 480 * math.clamp(v945, 0, 1) or 480
							else
								v946 = 480
							end
							v943.Size = v944(v946, 4)
							if v937 and v937.name then
								v947 = p755.bossBannerTitle
								v948 = v937.name
								v949 = string.format
								v950 = v937.untilAt - v761.time
								v951 = math.max(0, v950) * 10 - 1e-6
								v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
								p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
							end
							if v927 then
								if not v937 then
									p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
								end
								if not v937 then
									p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
								end
							end
						end
					else
						v940 = v938 and v938.name or "DOMAIN ACTIVE"
						v939.Text = v940
						p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v941 = p755.bossBannerHint
						if v937 then
							v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
							v941.Text = v942
							p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
							v943 = p755.bossBannerFill
							v944 = UDim2.fromOffset
							if v937 then
								v945 = v937.damage / v937.need
								v946 = 480 * math.clamp(v945, 0, 1) or 480
							else
								v946 = 480
							end
							v943.Size = v944(v946, 4)
							if v937 and v937.name then
								v947 = p755.bossBannerTitle
								v948 = v937.name
								v949 = string.format
								v950 = v937.untilAt - v761.time
								v951 = math.max(0, v950) * 10 - 1e-6
								v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
								p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
							end
							if v927 then
								if not v937 then
									p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
								end
								if not v937 then
									p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
								end
							end
						elseif v761.mode == "rush" then
							v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
							v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
							v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
							if not v942 then
								v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
								goto l600
							end
							v941.Text = v942
							p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
							v943 = p755.bossBannerFill
							v944 = UDim2.fromOffset
							if v937 then
								v945 = v937.damage / v937.need
								v946 = 480 * math.clamp(v945, 0, 1) or 480
							else
								v946 = 480
							end
							v943.Size = v944(v946, 4)
							if v937 and v937.name then
								v947 = p755.bossBannerTitle
								v948 = v937.name
								v949 = string.format
								v950 = v937.untilAt - v761.time
								v951 = math.max(0, v950) * 10 - 1e-6
								v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
								p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
							end
							if v927 then
								if not v937 then
									p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
								end
								if not v937 then
									p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
								end
							end
						else
							v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
							::l600::
							v941.Text = v942
							p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
							v943 = p755.bossBannerFill
							v944 = UDim2.fromOffset
							if v937 then
								v945 = v937.damage / v937.need
								v946 = 480 * math.clamp(v945, 0, 1) or 480
							else
								v946 = 480
							end
							v943.Size = v944(v946, 4)
							if v937 and v937.name then
								v947 = p755.bossBannerTitle
								v948 = v937.name
								v949 = string.format
								v950 = v937.untilAt - v761.time
								v951 = math.max(0, v950) * 10 - 1e-6
								v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
								p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
							end
							if v927 then
								if not v937 then
									p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
								end
								if not v937 then
									p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
								end
							end
						end
					end
				else
					v940 = v938 and v938.name or "DOMAIN ACTIVE"
					v939.Text = v940
					p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v941 = p755.bossBannerHint
					if v937 then
						v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					elseif v761.mode == "rush" then
						v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
						v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
						v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
						if not v942 then
							v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
							goto l600
						end
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					else
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						::l600::
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					end
				end
			end
		else
			v940 = v761.mode == "rush" and "PILE / " .. v_u_8.Integer(v_u_1.BattleGems(p755.c.p, v761.rush and (v761.rush.pile or 0) or 0)) .. " GEMS"
			if v940 then
				v939.Text = v940
				p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
				v941 = p755.bossBannerHint
				if v937 then
					v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				elseif v761.mode == "rush" then
					v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
					v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
					v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
					if not v942 then
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						goto l600
					end
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				else
					v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
					::l600::
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				end
			elseif v761.mode == "raid" then
				v954 = (v761.raidRage or 0) * 100 + 0.5
				v940 = "RAGE / +" .. math.floor(v954) .. "% ATK"
				if v940 then
					v939.Text = v940
					p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v941 = p755.bossBannerHint
					if v937 then
						v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					elseif v761.mode == "rush" then
						v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
						v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
						v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
						if not v942 then
							v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
							goto l600
						end
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					else
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						::l600::
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					end
				else
					v940 = v938 and v938.name or "DOMAIN ACTIVE"
					v939.Text = v940
					p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v941 = p755.bossBannerHint
					if v937 then
						v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					elseif v761.mode == "rush" then
						v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
						v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
						v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
						if not v942 then
							v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
							goto l600
						end
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					else
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						::l600::
						v941.Text = v942
						p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
						v943 = p755.bossBannerFill
						v944 = UDim2.fromOffset
						if v937 then
							v945 = v937.damage / v937.need
							v946 = 480 * math.clamp(v945, 0, 1) or 480
						else
							v946 = 480
						end
						v943.Size = v944(v946, 4)
						if v937 and v937.name then
							v947 = p755.bossBannerTitle
							v948 = v937.name
							v949 = string.format
							v950 = v937.untilAt - v761.time
							v951 = math.max(0, v950) * 10 - 1e-6
							v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
							p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
						end
						if v927 then
							if not v937 then
								p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
							end
							if not v937 then
								p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
							end
						end
					end
				end
			else
				v940 = v938 and v938.name or "DOMAIN ACTIVE"
				v939.Text = v940
				p755.bossBannerTitle.TextColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
				v941 = p755.bossBannerHint
				if v937 then
					v942 = "DAMAGE, STUN OR FREEZE TO INTERRUPT"
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				elseif v761.mode == "rush" then
					v952 = v761.rush and v761.rush.beast and "BEAST MODE / " or ""
					v953 = (v761.rush and (v761.rush.fury or 0) or 0) * (v761.rush and (v761.rush.rules.furyPer or 0.15) or 0.15) * 100
					v942 = v952 .. "FURY +" .. math.floor(v953) .. "%"
					if not v942 then
						v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
						goto l600
					end
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				else
					v942 = v761.mode == "raid" and "RAGE RISES EVERY 10s / LAST STAND AT 20% HP" or "DOMAIN ACTIVE / ALLIED HEALING -50%"
					::l600::
					v941.Text = v942
					p755.bossBannerFill.BackgroundColor3 = v937 and v_u_40.orange or (v_u_57[v761.element] or v_u_40.gold)
					v943 = p755.bossBannerFill
					v944 = UDim2.fromOffset
					if v937 then
						v945 = v937.damage / v937.need
						v946 = 480 * math.clamp(v945, 0, 1) or 480
					else
						v946 = 480
					end
					v943.Size = v944(v946, 4)
					if v937 and v937.name then
						v947 = p755.bossBannerTitle
						v948 = v937.name
						v949 = string.format
						v950 = v937.untilAt - v761.time
						v951 = math.max(0, v950) * 10 - 1e-6
						v947.Text = v948 .. " / " .. v949("%.1fs", math.ceil(v951) / 10)
						p755.bossBannerHint.Text = "FILL THE BAR, STUN OR FREEZE TO INTERRUPT"
					end
					if v927 then
						if not v937 then
							p755.bossBannerTitle.Text = v_u_1.SecretTrial.name
						end
						if not v937 then
							p755.bossBannerHint.Text = v_u_1.SecretTrial.title .. " / +" .. v_u_1.BlueGems(p755.c.p, v_u_1.SecretTrial.reward) .. " GEMS"
						end
					end
				end
			end
		end
	end
	if p755.worldFX then
		v_u_58.draw(p755, v761)
	end
	if p755.modeFX then
		local v957 = p755.modeFX
		local v958 = v762.fx
		if v958 then
			v958 = not v761.done
		end
		v957:paint(v958)
	end
	local v959 = p755.raidFX
	local v960 = p755.clock
	local v961 = v760.p.settings.fx
	if v961 then
		local v962 = p755.modeFX
		if v962 then
			v962 = p755.modeFX.charge
		end
		v961 = not v962
		if v961 then
			v961 = not v761.done or p755.clock < v761.time + 0.65
		end
	end
	v959:Update(v761, v960, v961)
	if p755.riftFX then
		local v963 = p755.riftFX
		local v964 = v760.p.settings.fx
		if v964 then
			v964 = not v761.done or p755.clock < v761.time + 0.9
		end
		v963:update(p755, v761, v964)
	end
	if p755.gateFX then
		local v965 = p755.gateFX
		local v966 = v760.p.settings.fx
		if v966 then
			v966 = not v761.done or p755.clock < v761.time + 0.9
		end
		v965:update(p755, v761, v966)
	end
	if p755.crownFX then
		local v967 = p755.crownFX
		local v968 = v760.p.settings.fx
		if v968 then
			v968 = not v761.done or p755.clock < v761.time + 0.9
		end
		v967:update(p755, v761, v968)
	end
	local v969 = p755.crescendo
	local v970 = p755.clock
	local v971 = v760.p.settings.fx
	if v971 then
		v971 = not v761.done or p755.clock < v761.time + 1.2
	end
	v969:Update(v970, v971, p755.unitMap)
	for v972, v973 in pairs(p755.heroCasts) do
		if p755.unitMap[v972] and p755.clock <= v973.at + v973.profile.duration + 0.45 then
			continue
		end
		p755.heroCasts[v972] = nil
	end
	local v974 = p755.prestige
	local v975
	if v761.done then
		v975 = nil
	else
		v975 = p755.unitMap or nil
	end
	local v976 = p755.clock
	local v977 = v760.p.settings.fx
	if v977 then
		v977 = not v761.done or p755.clock < v761.time + 1.2
	end
	local v978, v979 = v974:Update(v975, v976, v977, v773)
	p755.resonance:Update(p755.clock, v762.fx)
	v_u_14.Update(p755, p755.clock, v762.fx)
	v_u_22.Update(p755, p755.clock, v762.fx)
	v_u_23.Update(p755, p755.clock, v762.fx)
	v_u_26.Foreground(p755)
	v_u_3.Update(p755, v762.fx)
	p755.original:Update(p755.clock)
	p755.authored:Update(p755.clock)
	p755.rosterFX:Update(p755.clock)
	for v980 = #(p755.abilityNames or {}), 1, -1 do
		local v981 = p755.abilityNames[v980]
		v981.age = v981.age + (v761.paused and 0 or p756)
		if v981.age >= 1.05 then
			v981.gui.Visible = false
			local v982 = p755.abilityNamePool
			table.insert(v982, v981)
			table.remove(p755.abilityNames, v980)
		else
			local v983, v984 = p755:Point(v981.id, true)
			local v985 = v981.gui
			local v986 = UDim2.fromOffset
			local v987 = v983 - 180
			local v988 = (v760.designWidth or 1280) - 365
			local v989 = math.clamp(v987, 95, v988)
			local v990 = v984 - 272 - (v981.raise or 0)
			local v991 = v981.age / 0.25
			local v992 = math.clamp(v991, 0, 1)
			v985.Position = v986(v989, v990 - 14 * (v992 * v992 * (3 - 2 * v992)))
			local v993 = v981.limit or 24
			local v994 = 1 - v981.age / 0.14
			local v995 = math.max(0, v994) * 4 + 20
			local v996 = math.floor(v995)
			local v997 = math.min(v993, v996)
			if v981.gui.TextSize ~= v997 then
				v981.gui.TextSize = v997
			end
			if v981.age <= 0.72 then
				continue
			end
			local v998 = (v981.age - 0.72) / 0.33
			v981.gui.TextTransparency = v998
			v981.gui.TextStrokeTransparency = v998
		end
	end
	for v999 = #p755.numbers, 1, -1 do
		local v1000 = p755.numbers[v999]
		v1000.age = v1000.age + v774
		local v1001 = v1000.age / 0.7
		if v1001 >= 1 then
			v1000.gui.Visible = false
			local v1002 = p755.numberPool
			table.insert(v1002, v1000)
			table.remove(p755.numbers, v999)
		else
			v1000.gui.Position = UDim2.fromOffset(v1000.x, v1000.y - 45 * (1 - (1 - v1001) ^ 2))
			if v1001 <= 0.55 then
				continue
			end
			local v1003 = (v1001 - 0.55) / 0.45
			v1000.gui.TextTransparency = v1003
			v1000.gui.TextStrokeTransparency = v1003
		end
	end
	for v1004 = #p755.particles, 1, -1 do
		local v1005 = p755.particles[v1004]
		v1005.age = v1005.age + v774
		if v1005.age >= v1005.life then
			v1005.gui.Visible = false
			local v1006 = p755.particlePool
			table.insert(v1006, v1005)
			table.remove(p755.particles, v1004)
		else
			v1005.x = v1005.x + v1005.vx * v774
			v1005.y = v1005.y + v1005.vy * v774
			v1005.vy = v1005.vy + 240 * v774
			local v1007 = UDim2.fromOffset
			local v1008 = v1005.x / 2
			local v1009 = math.floor(v1008) * 2
			local v1010 = v1005.y / 2
			local v1011 = v1007(v1009, math.floor(v1010) * 2)
			if v1005.gui.Position ~= v1011 then
				v1005.gui.Position = v1011
			end
			v1005.gui.BackgroundTransparency = v1005.age / v1005.life
		end
	end
	if p755.starfall then
		require(script.Parent.WyrmStarfallFX).draw(p755)
	end
	if p755.petPixels and (#p755.petPixels.list > 0 or p755.petPixels.used > 0) then
		p755.petPixels.m.time = p755.clock
		p755.petPixels.m.effects = v760.p.settings.fx
		p755.petPixels:draw(p755.clock)
	end
	if p755.trainLights then
		v_u_2.draw(p755)
	end
	for v1012 = #p755.projectiles, 1, -1 do
		local v1013 = p755.projectiles[v1012]
		local v1014 = (p755.clock - v1013.at) / v1013.life
		if v1014 >= 1 then
			v1013.image.Visible = false
			local v1015 = p755.projectilePool
			table.insert(v1015, v1013)
			table.remove(p755.projectiles, v1012)
		else
			local v1016, v1017 = p755:Point(v1013.a)
			local v1018, v1019 = p755:Point(v1013.t)
			local v1020 = v1013.image
			local v1021 = UDim2.fromOffset
			local v1022 = v1016 + (v1018 - v1016) * v1014
			local v1023 = v1017 + (v1019 - v1017) * v1014
			local v1024 = v1014 * 3.141592653589793
			v1020.Position = v1021(v1022, v1023 - math.sin(v1024) * 18)
			v1013.image.Rotation = v1014 * 120
		end
	end
	if v761.pet then
		if not p755.pet then
			p755.pet = v_u_8.Icon(p755.actors, v_u_1.Assets.Pets, 12, 0, 0, 64)
			p755.pet.Name = "BattlePet"
			p755.pet.AnchorPoint = Vector2.new(0.5, 1)
		end
		local v1025, v1026 = v760:Position({
			["side"] = 1,
			["slot"] = 5
		})
		local v1027 = v_u_1.PetById[v761.pet]
		if v1027 and v1027.starborn then
			require(script.Parent.EclipsePet).Step(p755, p755.pet)
		elseif v1027 and (v1027.rift or v1027.winter) then
			if p755.petId ~= v761.pet then
				v_u_8.PetForms.Apply(p755.pet, v1027, v761.petShine)
				p755.petFrame = nil
				p755.petId = v761.pet
				p755.pet:SetAttribute("PetId", v761.pet)
				p755.pet.AnchorPoint = Vector2.new(0.5, 1)
				p755.pet.Size = UDim2.fromOffset(68, 68)
			end
		else
			local v1028 = v_u_8.PetForms.First
			local v1029 = v761.pet
			local v1030 = v761.petBeast
			local v1031 = not v761.petShine and v761.petStats
			if v1031 then
				v1031 = v761.petStats.shiny
			end
			local v1032 = v1028(v1029, v1030, v1031)
			local v1033 = p755.clock * 4
			local v1034 = v1032 + math.floor(v1033) % 4
			if p755.petFrame ~= v1034 or p755.petId ~= v761.pet then
				local v1035 = v_u_10.PetsAnimated[v1034]
				local v1036 = 56 / (v_u_10.PetsAnimated[v1032].h - 2)
				p755.pet.Image = v_u_1.Assets.Pets
				p755.pet.ImageRectOffset = Vector2.new(v1035.x, v1035.y)
				p755.pet.ImageRectSize = Vector2.new(v1035.w, v1035.h)
				p755.pet.Size = UDim2.fromOffset(v1035.w * v1036, v1035.h * v1036)
				p755.pet.AnchorPoint = Vector2.new(v1035.px / v1035.w, v1035.py / v1035.h)
				p755.pet:SetAttribute("SpriteFrame", v1034)
				p755.pet:SetAttribute("Facing", "Right")
				p755.pet:SetAttribute("PetId", v761.pet)
				p755.petFrame = v1034
				p755.petId = v761.pet
			end
		end
		if p755.pet:GetAttribute("Skin") ~= (v761.petSkin or "") then
			v_u_11.Dress(p755.pet, v761.petSkin)
		end
		if p755.pet:GetAttribute("Shining") ~= (v761.petShine == true) then
			p755.pet:SetAttribute("Shining", v761.petShine == true)
			v_u_11.Shine(p755.pet, v761.petShine)
		end
		local v1037 = v761.petShine and p755.pet:FindFirstChild("ShinyGlints")
		if v1037 then
			local v1038 = UDim2.fromScale
			local v1039 = p755.clock * 2.8
			local v1040 = math.cos(v1039) * 0.04
			local v1041 = p755.clock * 3.7
			v1037.Position = v1038(v1040, math.sin(v1041) * 0.085)
		end
		local v1042 = v_u_12.scarfVisible(v760.p.winter26)
		if p755.petScarf ~= v1042 or v1042 and (p755.scarfPet ~= v761.pet or (p755.scarfPose ~= p755.petFrame or p755.scarfSkin ~= v761.petSkin)) then
			p755.petScarf = v1042
			p755.scarfPet = v761.pet
			p755.scarfPose = p755.petFrame
			p755.scarfSkin = v761.petSkin
			local v1043 = not v761.petShine and v761.petStats
			if v1043 then
				v1043 = v761.petStats.shiny
			end
			local v1044, v1045 = v_u_12.pet(p755.pet, v760.p.winter26, v761.pet, v761.petBeast, v1043, p755.petFrame)
			p755.fringe = v1044
			p755.fringeRest = v1045
		end
		if p755.fringe and v760.p.settings.fx ~= false then
			v_u_12.sway(p755.fringe, p755.fringeRest, p755.clock)
		end
		p755.pet.Position = UDim2.fromOffset(v1025 - 7, v1026 + 27)
		p755.pet.Visible = true
	elseif p755.pet then
		p755.pet.Visible = false
	end
	local v1046 = p755.clock - (p755.shakeAt or -10)
	if v760.p.settings.shake and (v1046 >= 0 and v1046 < 0.13) then
		local v1047 = (p755.shakePower or 2) * (1 - v1046 / 0.13)
		local v1048 = v760.field
		local v1049 = UDim2.fromOffset
		local v1050 = v1046 * 83
		local v1051 = math.sin(v1050) * v1047
		local v1052 = v1046 * 97
		v1048.Position = v1049(v1051, math.cos(v1052) * v1047 * 0.6)
		p755.shaking = true
	elseif p755.shaking then
		v760.field.Position = UDim2.fromOffset(0, 0)
		p755.shaking = false
	end
	local v1053 = p755.clock - (p755.flashAt or -10)
	local v1054 = v760.p.settings.flash and (v1053 >= 0 and (v1053 < 0.055 and 0.94 + v1053 * 0.9)) or 1
	if p755.flash.BackgroundTransparency ~= v1054 then
		p755.flash.BackgroundTransparency = v1054
	end
	if not v760.rift and v_u_4 then
		if (p755.nextDiagnostics or 0) <= v773 then
			p755.nextDiagnostics = v773 + 0.2
			v760.gui:SetAttribute("PrestigeIdleActive", v978)
			v760.gui:SetAttribute("PrestigeBurstActive", v979)
			v760.gui:SetAttribute("RosterFXActive", #p755.rosterFX.active)
			v760.gui:SetAttribute("AuthoredFXActive", #p755.authored.active)
			v760.gui:SetAttribute("OriginalFXActive", #p755.original.active)
			v760.gui:SetAttribute("ShadowAfterimages", #p755.original.ghosts)
		end
		p755.frameSamples[#p755.frameSamples + 1] = v758 * 1000
		p755.cpuSamples[#p755.cpuSamples + 1] = (os.clock() - v759) * 1000
		if v773 - p755.metricsAt >= 3 then
			local v1055 = p755.frameSamples
			table.sort(v1055)
			local v1056 = 0
			for _, v1057 in ipairs(v1055) do
				v1056 = v1056 + v1057
			end
			local v1058 = v1056 / #v1055
			local v1059 = #v1055 * 0.95
			local v1060 = math.floor(v1059)
			local v1061 = v1055[math.max(1, v1060)]
			local v1062 = p755.cpuSamples
			table.sort(v1062)
			local v1063 = 0
			for _, v1064 in ipairs(v1062) do
				v1063 = v1063 + v1064
			end
			local v1065 = v1063 / #v1062
			local v1066 = #v1062 * 0.95
			local v1067 = math.floor(v1066)
			local v1068 = v1062[math.max(1, v1067)]
			v760.gui:SetAttribute("FrameMeanMs", v1058)
			v760.gui:SetAttribute("FrameP95Ms", v1061)
			v760.gui:SetAttribute("CombatCPUMeanMs", v1065)
			v760.gui:SetAttribute("CombatCPUP95Ms", v1068)
			v760.gui:SetAttribute("FXActive", #p755.rosterFX.active + #p755.authored.active + #p755.original.active)
			v760.gui:SetAttribute("NumbersActive", #p755.numbers)
			v760.gui:SetAttribute("ParticleActive", #p755.particles)
			p755.frameSamples = {}
			p755.cpuSamples = {}
			p755.metricsAt = v773
		end
	end
end
return v_u_39
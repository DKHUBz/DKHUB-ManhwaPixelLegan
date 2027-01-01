-- Path : ReplicatedStorage.JinwooPrototype.Demo
local v_u_1 = game:GetService("RunService")
game:GetService("CollectionService")
local v_u_2 = game:GetService("ContentProvider")
local v_u_3 = require(script.Parent.Config)
local v_u_4 = require(script.Parent.SpriteAnimator)
local v_u_5 = require(script.Parent.PixelVFX)
local v_u_6 = require(script.Parent.GameHUD)
local v_u_7 = require(script.Parent.SheetFX)
local v_u_8 = require(script.Parent.GameAudio)
local v9 = {}
local v_u_10 = {
	["ink"] = Color3.fromRGB(9, 10, 20),
	["panel"] = Color3.fromRGB(19, 20, 36),
	["stone"] = Color3.fromRGB(28, 29, 48),
	["edge"] = Color3.fromRGB(52, 45, 77),
	["violet"] = Color3.fromRGB(167, 91, 255),
	["pale"] = Color3.fromRGB(235, 224, 255),
	["muted"] = Color3.fromRGB(137, 133, 159),
	["gold"] = Color3.fromRGB(242, 198, 110),
	["green"] = Color3.fromRGB(122, 234, 179),
	["red"] = Color3.fromRGB(255, 112, 147)
}
local function v_u_17(p11, p12, p13) -- name: make
	local v14 = Instance.new(p11)
	for v15, v16 in pairs(p13 or {}) do
		v14[v15] = v16
	end
	v14.Parent = p12
	return v14
end
local function v_u_25(p18, p19, p20, p21, p22, p23, p24) -- name: rect
	-- upvalues: (copy) v_u_17
	return v_u_17("Frame", p18, {
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BorderSizePixel"] = 0,
		["ZIndex"] = nil,
		["Position"] = UDim2.fromOffset(p19, p20),
		["Size"] = UDim2.fromOffset(p21, p22),
		["BackgroundColor3"] = p23,
		["ZIndex"] = p24 or 1
	})
end
local function v_u_36(p26, p27, p28, p29, p30, p31, p32, p33, p34) -- name: text
	-- upvalues: (copy) v_u_17
	local v35 = {
		["Text"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["TextSize"] = nil,
		["BackgroundTransparency"] = 1,
		["TextXAlignment"] = nil,
		["ZIndex"] = nil,
		["Text"] = p27,
		["Position"] = UDim2.fromOffset(p28, p29),
		["Size"] = UDim2.fromOffset(p30, p31),
		["TextSize"] = p32,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["ZIndex"] = p34 or 50
	}
	if p33 then
		v35.TextColor3 = p33
	end
	return v_u_17("TextLabel", p26, v35)
end
local function v_u_42(p37) -- name: buildTheme
	-- upvalues: (copy) v_u_17, (copy) v_u_10
	local v38 = p37:FindFirstChild("Theme")
	if v38 then
		return v38
	end
	local v39 = v_u_17("StyleSheet", p37, {
		["Name"] = "Theme"
	})
	local v40 = {
		{
			"TextLabel",
			{
				["Font"] = Enum.Font.Arcade,
				["TextColor3"] = v_u_10.pale
			}
		},
		{
			"TextButton",
			{
				["Font"] = nil,
				["BorderSizePixel"] = 0,
				["Font"] = Enum.Font.Arcade
			}
		},
		{
			".HunterButton",
			{
				["BackgroundColor3"] = Color3.fromRGB(18, 25, 45)
			}
		},
		{
			".HunterButton:Hover",
			{
				["BackgroundColor3"] = Color3.fromRGB(33, 42, 68)
			}
		},
		{
			".HunterButton:Press",
			{
				["BackgroundColor3"] = Color3.fromRGB(46, 43, 80)
			}
		},
		{
			".HunterPrimary",
			{
				["BackgroundColor3"] = Color3.new(1, 1, 1)
			}
		},
		{
			".HunterPrimary:Hover",
			{
				["BackgroundColor3"] = Color3.fromRGB(233, 233, 255)
			}
		},
		{
			".HunterPrimary:Press",
			{
				["BackgroundColor3"] = Color3.fromRGB(205, 205, 240)
			}
		},
		{
			".ShadowAction",
			{
				["BackgroundColor3"] = v_u_10.panel
			}
		},
		{
			".ShadowAction:Hover",
			{
				["BackgroundColor3"] = Color3.fromRGB(40, 31, 61)
			}
		},
		{
			".ShadowAction:Press",
			{
				["BackgroundColor3"] = Color3.fromRGB(59, 37, 85)
			}
		},
		{
			".ShadowPrimary",
			{
				["BackgroundColor3"] = Color3.fromRGB(72, 35, 113)
			}
		},
		{
			".ShadowPrimary:Hover",
			{
				["BackgroundColor3"] = Color3.fromRGB(94, 45, 146)
			}
		},
		{
			".ShadowPrimary:Press",
			{
				["BackgroundColor3"] = Color3.fromRGB(119, 57, 181)
			}
		}
	}
	for _, v41 in ipairs(v40) do
		v_u_17("StyleRule", v39, {
			["Selector"] = v41[1]
		}):SetProperties(v41[2])
	end
	return v39
end
local function v_u_44(p43) -- name: background
	-- upvalues: (copy) v_u_17, (copy) v_u_3
	v_u_17("ImageLabel", p43, {
		["Name"] = "ShadowCathedral",
		["Image"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["ScaleType"] = nil,
		["ResampleMode"] = nil,
		["ZIndex"] = 1,
		["Image"] = v_u_3.Background,
		["Size"] = UDim2.fromScale(1, 1),
		["ScaleType"] = Enum.ScaleType.Crop,
		["ResampleMode"] = Enum.ResamplerMode.Pixelated
	})
end
local function v_u_48(p45) -- name: sentinel
	-- upvalues: (copy) v_u_17, (copy) v_u_25, (copy) v_u_10
	local v46 = v_u_17("Frame", p45, {
		["Name"] = "GateSentinel",
		["Size"] = nil,
		["AnchorPoint"] = nil,
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 18,
		["Size"] = UDim2.fromOffset(120, 148),
		["AnchorPoint"] = Vector2.new(0.5, 1)
	})
	for _, v47 in ipairs({
		{
			29,
			8,
			62,
			45,
			"edge"
		},
		{
			38,
			0,
			11,
			22,
			"edge"
		},
		{
			79,
			0,
			11,
			22,
			"edge"
		},
		{
			33,
			14,
			55,
			31,
			"stone"
		},
		{
			36,
			28,
			19,
			5,
			"violet"
		},
		{
			66,
			28,
			19,
			5,
			"violet"
		},
		{
			45,
			45,
			34,
			17,
			"ink"
		},
		{
			21,
			58,
			78,
			45,
			"edge"
		},
		{
			29,
			59,
			62,
			41,
			"stone"
		},
		{
			55,
			65,
			14,
			24,
			"violet"
		},
		{
			59,
			70,
			6,
			12,
			"pale"
		},
		{
			6,
			52,
			26,
			29,
			"edge"
		},
		{
			90,
			52,
			26,
			29,
			"edge"
		},
		{
			6,
			81,
			19,
			35,
			"stone"
		},
		{
			98,
			81,
			19,
			35,
			"stone"
		},
		{
			31,
			102,
			25,
			34,
			"edge"
		},
		{
			68,
			102,
			25,
			34,
			"edge"
		},
		{
			24,
			134,
			34,
			13,
			"stone"
		},
		{
			67,
			134,
			34,
			13,
			"stone"
		},
		{
			108,
			95,
			6,
			42,
			"muted"
		},
		{
			99,
			101,
			23,
			5,
			"violet"
		}
	}) do
		v_u_25(v46, v47[1], v47[2], v47[3], v47[4], v_u_10[v47[5]], 19)
	end
	return v46
end
function v9.Mount(p49) -- name: Mount
	-- upvalues: (copy) v_u_17, (copy) v_u_8, (copy) v_u_42, (copy) v_u_25, (copy) v_u_10, (copy) v_u_3, (copy) v_u_44, (copy) v_u_5, (copy) v_u_7, (copy) v_u_6, (copy) v_u_4, (copy) v_u_48, (copy) v_u_36, (copy) v_u_2, (copy) v_u_1
	local v50 = p49:FindFirstChild("JinwooTraining")
	if v50 then
		v50:Destroy()
	end
	local v_u_51 = v_u_17("ScreenGui", p49, {
		["Name"] = "JinwooTraining",
		["IgnoreGuiInset"] = true,
		["ResetOnSpawn"] = false,
		["DisplayOrder"] = 40,
		["ZIndexBehavior"] = nil,
		["ZIndexBehavior"] = Enum.ZIndexBehavior.Global
	})
	local v_u_52 = v_u_8.new(v_u_51)
	v_u_17("StyleLink", v_u_51, {
		["StyleSheet"] = v_u_42(script.Parent)
	})
	v_u_25(v_u_51, 0, 0, 0, 0, v_u_10.ink).Size = UDim2.fromScale(1, 1)
	v_u_17("ImageLabel", v_u_51, {
		["Name"] = "PeripheralBackdrop",
		["Image"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["ImageColor3"] = nil,
		["ScaleType"] = nil,
		["ZIndex"] = 1,
		["Image"] = v_u_3.Background,
		["Size"] = UDim2.fromScale(1, 1),
		["ImageColor3"] = Color3.fromRGB(48, 48, 63),
		["ScaleType"] = Enum.ScaleType.Crop
	})
	local v53 = v_u_17("Frame", v_u_51, {
		["Name"] = "Canvas",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["ClipsDescendants"] = true,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(1280, 720)
	})
	local v_u_54 = v_u_17("UIScale", v53, {
		["Scale"] = 1
	})
	local v_u_55 = v_u_17("Frame", v53, {
		["Name"] = "Arena",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Size"] = UDim2.fromScale(1, 1)
	})
	v_u_44(v_u_55)
	local v_u_56 = v_u_17("Frame", v_u_55, {
		["Name"] = "Effects",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 30,
		["Size"] = UDim2.fromScale(1, 1)
	})
	local v_u_57 = v_u_5.new(v_u_56, v_u_3.MaxParticles)
	local v_u_58 = v_u_7.new(v_u_56)
	local v_u_59 = v_u_6.Create(v53, v_u_55, v_u_3)
	local v_u_60 = v_u_59.WaveLabel
	local v_u_61 = v_u_59.StatusLabel
	local v_u_62 = v_u_59.HeroBar
	local v_u_63 = v_u_59.HeroHealthText
	local v_u_64 = v_u_59.TargetName
	local v_u_65 = v_u_59.TargetBar
	local v_u_66 = v_u_59.TargetHealthText
	local v_u_67 = v_u_59.Banner
	local v_u_68 = v_u_59.Notice
	local v_u_69 = v_u_17("ImageLabel", v_u_55, {
		["Name"] = "Jinwoo",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 23,
		["AnchorPoint"] = Vector2.new(0.5, 1),
		["Size"] = UDim2.fromOffset(v_u_3.SpriteSize, v_u_3.SpriteSize),
		["Position"] = UDim2.fromOffset(310, v_u_3.GroundY)
	})
	local v_u_70 = v_u_4.new(v_u_69, v_u_3)
	local v_u_71 = v_u_48(v_u_55)
	local v_u_72 = v_u_17("UIScale", v_u_71, {
		["Scale"] = 1
	})
	local v73 = v_u_59.AttackButton
	local v74 = v_u_59.SummonButton
	local v_u_75 = v_u_59.SummonHint
	local v76 = v_u_59.AutoButton
	local _ = v_u_59.AutoHint
	local v77 = v_u_59.PauseButton
	local v_u_78 = v_u_59.PauseHint
	local v79 = v_u_59.ResetButton
	local v_u_80 = {
		["time"] = 0,
		["wave"] = 1,
		["heroX"] = 310,
		["enemyX"] = 945,
		["hp"] = 900,
		["enemyHp"] = 160,
		["auto"] = false,
		["speed"] = 1,
		["paused"] = false,
		["busy"] = false,
		["moving"] = false,
		["pendingSummon"] = false,
		["queued"] = nil,
		["nextAttack"] = 0.3,
		["cooldown"] = 0,
		["hitstop"] = 0,
		["shake"] = 0,
		["flash"] = 0,
		["hits"] = 0,
		["summons"] = 0,
		["kills"] = 0,
		["clear"] = false,
		["dead"] = false,
		["transition"] = 0,
		["enemyAttack"] = 1.8,
		["bannerAge"] = 0,
		["trail"] = 0,
		["mounted"] = true
	}
	local v_u_81 = {}
	local v_u_82 = {}
	local v_u_83 = {}
	local v_u_84 = {}
	local function v_u_92(p85, p86, p87, p88, p89) -- name: float
		-- upvalues: (ref) v_u_36, (copy) v_u_56, (ref) v_u_17, (ref) v_u_10, (copy) v_u_82
		local v90 = v_u_36(v_u_56, tostring(p85), p86 - 60, p87 - 28, 120, 34, p89 and 30 or 23, p88, 40)
		v90.TextXAlignment = Enum.TextXAlignment.Center
		v_u_17("UIStroke", v90, {
			["Color"] = nil,
			["Thickness"] = 2,
			["Color"] = v_u_10.ink
		})
		local v91 = v_u_82
		table.insert(v91, {
			["label"] = nil,
			["x"] = nil,
			["y"] = nil,
			["age"] = 0,
			["label"] = v90,
			["x"] = p86,
			["y"] = p87
		})
	end
	local function v_u_108() -- name: drawBars
		-- upvalues: (ref) v_u_3, (copy) v_u_80, (copy) v_u_62, (copy) v_u_59, (copy) v_u_63, (copy) v_u_65, (copy) v_u_66
		local v93 = v_u_3.Waves[v_u_80.wave]
		local v94 = v_u_62
		local v95 = UDim2.fromOffset
		local v96 = v_u_59.HeroBarWidth
		local v97 = v_u_80.hp / 900
		v94.Size = v95(v96 * math.clamp(v97, 0, 1), 9)
		local v98 = v_u_63
		local v99 = string.format
		local v100 = v_u_80.hp
		v98.Text = v99("%d / 900", (math.max(0, v100)))
		local v101 = v_u_65
		local v102 = UDim2.fromOffset
		local v103 = v_u_59.TargetBarWidth
		local v104 = v_u_80.enemyHp / v93.hp
		v101.Size = v102(v103 * math.clamp(v104, 0, 1), 6)
		local v105 = v_u_66
		local v106 = string.format
		local v107 = v_u_80.enemyHp
		v105.Text = v106("%d / %d", math.max(0, v107), v93.hp)
	end
	local function v_u_114() -- name: spawnEnemy
		-- upvalues: (ref) v_u_3, (copy) v_u_80, (copy) v_u_71, (copy) v_u_72, (copy) v_u_64, (copy) v_u_60, (copy) v_u_61, (copy) v_u_57, (copy) v_u_108, (copy) v_u_67, (copy) v_u_68
		local v109 = v_u_3.Waves[v_u_80.wave]
		local v110 = v_u_80
		local v111 = v_u_80
		v_u_80.enemyHp = v109.hp
		v110.enemyX = 945
		v111.enemyAttack = 1.8
		v_u_71.Visible = true
		v_u_72.Scale = v109.scale
		v_u_64.Text = v109.name
		v_u_60.Text = string.format("WAVE %02d", v_u_80.wave)
		v_u_61.Text = v109.boss and "BOSS ENCOUNTER" or "CLEAR THE GATE"
		v_u_57:Portal(v_u_80.enemyX, v_u_3.GroundY - 2)
		v_u_108()
		if v109.boss then
			local v112 = v_u_68
			local v113 = v_u_80
			v_u_67.Text = "GATE GUARDIAN"
			v112.Text = "THE FINAL HUNTER\'S TRIAL"
			v113.bannerAge = 1.7
		end
	end
	local function v_u_129(p115, p116) -- name: damage
		-- upvalues: (copy) v_u_80, (ref) v_u_3, (copy) v_u_57, (copy) v_u_52, (copy) v_u_58, (copy) v_u_92, (ref) v_u_10, (copy) v_u_108, (copy) v_u_71, (copy) v_u_67, (copy) v_u_68, (copy) v_u_61
		if v_u_80.enemyHp > 0 and not (v_u_80.clear or v_u_80.dead) then
			local v117 = v_u_80
			local v118 = v_u_80.enemyHp - p115
			v117.enemyHp = math.max(0, v118)
			local v119 = v_u_80
			v119.hits = v119.hits + 1
			local v120 = v_u_80
			local v121 = v_u_80.shake
			v120.shake = math.max(v121, p116 and 7 or 3)
			v_u_80.hitstop = p116 and 0.065 or 0.032
			local v122 = v_u_3.GroundY - 72 * v_u_3.Waves[v_u_80.wave].scale
			v_u_57:Impact(v_u_80.enemyX - 15, v122, p116)
			v_u_52:Play(p116 and "crit" or "hit")
			if p116 then
				v_u_58:Spawn("CriticalHit", v_u_80.enemyX, v122, 1.45, {
					["pivotShift"] = 32
				})
			end
			v_u_92(p115, v_u_80.enemyX, v122 - 35, p116 and v_u_10.gold or v_u_10.pale, p116)
			local v123 = v_u_80
			local v124 = v_u_80.enemyX + (p116 and 11 or 4)
			v123.enemyX = math.min(985, v124)
			v_u_108()
			if v_u_80.enemyHp <= 0 then
				local v125 = v_u_80
				v125.kills = v125.kills + 1
				v_u_52:Play("ko")
				v_u_71.Visible = false
				v_u_57:Dissolve(v_u_80.enemyX, v_u_3.GroundY, v_u_3.Waves[v_u_80.wave].scale)
				if v_u_80.wave >= #v_u_3.Waves then
					local v126 = v_u_80
					v_u_80.clear = true
					v126.auto = false
					v_u_52:Play("victory")
					local v127 = v_u_68
					local v128 = v_u_80
					v_u_67.Text = "GATE CLEARED"
					v127.Text = "YOUR SHADOWS GROW STRONGER.  /  RETRY TO ENTER AGAIN"
					v128.bannerAge = 1.7
					v_u_61.Text = "ALL FIVE GATES CLEARED"
					return
				end
				v_u_80.transition = 1.3
				v_u_61.Text = "NEXT GATE OPENING..."
			end
		end
	end
	local function v_u_138() -- name: summonShadows
		-- upvalues: (copy) v_u_80, (copy) v_u_52, (copy) v_u_58, (ref) v_u_3, (copy) v_u_57, (copy) v_u_67, (copy) v_u_68, (copy) v_u_69, (copy) v_u_55, (copy) v_u_81, (ref) v_u_4
		local v130 = v_u_80
		v130.summons = v130.summons + 1
		v_u_52:Play("special")
		local v131 = {
			["duration"] = 2.1,
			["fade"] = 0.45,
			["follow"] = nil,
			["follow"] = function() -- name: follow
				-- upvalues: (ref) v_u_80, (ref) v_u_3
				return v_u_80.heroX, v_u_3.GroundY + 3
			end
		}
		v_u_58:Spawn("ShadowFlames", v_u_80.heroX, v_u_3.GroundY + 3, 2, v131)
		v_u_57:Portal(v_u_80.heroX, v_u_3.GroundY - 3)
		local v132 = v_u_68
		local v133 = v_u_80
		v_u_67.Text = "ARISE"
		v132.Text = "THE SHADOWS ANSWER YOUR CALL"
		v133.bannerAge = 1.7
		for v134 = 1, 3 do
			local v135 = v_u_69:Clone()
			v135.Name = "ShadowEcho"
			v135.ZIndex = 21
			v135.ImageColor3 = Color3.fromRGB(105, 37, 193)
			v135.ImageTransparency = 0.18
			v135.Size = UDim2.fromOffset(210, 210)
			v135.Parent = v_u_55
			local v136 = v_u_81
			local v137 = {
				["image"] = nil,
				["animator"] = nil,
				["start"] = nil,
				["finish"] = nil,
				["age"] = nil,
				["struck"] = false,
				["wave"] = nil,
				["image"] = v135,
				["animator"] = v_u_4.new(v135, v_u_3),
				["start"] = v_u_80.heroX - 70 - v134 * 38,
				["finish"] = v_u_80.enemyX - 45,
				["age"] = -v134 * 0.11,
				["wave"] = v_u_80.wave
			}
			table.insert(v136, v137)
		end
	end
	local function v_u_143(p139) -- name: beginAction
		-- upvalues: (copy) v_u_80, (ref) v_u_3, (copy) v_u_70, (copy) v_u_52
		if v_u_80.paused or (v_u_80.busy or (v_u_80.dead or (v_u_80.clear or v_u_80.enemyHp <= 0))) then
			return
		elseif p139 == "Summon" and v_u_80.cooldown > 0 then
			return
		elseif p139 == "Attack" and v_u_80.enemyX - v_u_80.heroX > v_u_3.AttackRange then
			local v140 = v_u_80
			v_u_80.queued = p139
			v140.moving = true
			v_u_70:Play("Run")
		else
			local v141 = v_u_80
			local v142 = v_u_80
			v_u_80.busy = true
			v141.moving = false
			v142.queued = nil
			if p139 == "Summon" then
				v_u_80.cooldown = v_u_3.SummonCooldown
				v_u_52:Play("summon_charge")
			end
			v_u_70:Play(p139, true)
		end
	end
	local function v_u_166() -- name: retry
		-- upvalues: (copy) v_u_83, (copy) v_u_81, (copy) v_u_82, (copy) v_u_57, (copy) v_u_58, (copy) v_u_80, (copy) v_u_69, (copy) v_u_70, (copy) v_u_114
		local v144 = v_u_83
		table.clear(v144)
		for _, v145 in ipairs(v_u_81) do
			v145.image:Destroy()
		end
		local v146 = v_u_81
		table.clear(v146)
		for _, v147 in ipairs(v_u_82) do
			v147.label:Destroy()
		end
		local v148 = v_u_82
		table.clear(v148)
		v_u_57:Clear()
		v_u_58:Clear()
		local v149 = v_u_80
		local v150 = v_u_80
		local v151 = v_u_80
		v_u_80.wave = 1
		v149.hp = 900
		v150.heroX = 310
		v151.cooldown = 0
		local v152 = v_u_80
		local v153 = v_u_80
		local v154 = v_u_80
		local v155 = v_u_80
		local v156 = v_u_80
		v_u_80.auto = false
		v152.paused = false
		v153.busy = false
		v154.moving = false
		v155.clear = false
		v156.dead = false
		local v157 = v_u_80
		local v158 = v_u_80
		local v159 = v_u_80
		local v160 = v_u_80
		local v161 = v_u_80
		v_u_80.queued = nil
		v157.transition = 0
		v158.hitstop = 0
		v159.shake = 0
		v160.bannerAge = 0
		v161.flash = 0
		local v162 = v_u_80
		v_u_80.pendingSummon = false
		v162.nextAttack = 0.3
		local v163 = v_u_80
		local v164 = v_u_80
		v_u_80.hits = 0
		v163.kills = 0
		v164.summons = 0
		v_u_69.Visible = true
		local v165 = v_u_69
		v_u_69.ImageTransparency = 0
		v165.Rotation = 0
		v_u_70:Play("Idle", true)
		v_u_114()
	end
	local function v_u_169(p167) -- name: command
		-- upvalues: (copy) v_u_80, (copy) v_u_143, (copy) v_u_70, (copy) v_u_166
		if p167 == "Summon" then
			if v_u_80.paused or (v_u_80.dead or (v_u_80.clear or v_u_80.cooldown > 0)) then
				return
			elseif v_u_80.busy or v_u_80.moving then
				v_u_80.pendingSummon = true
			else
				v_u_143(p167)
			end
		elseif p167 == "Attack" then
			v_u_143(p167)
		elseif p167 == "Auto" then
			if v_u_80.clear or v_u_80.dead then
				return
			end
			v_u_80.auto = not v_u_80.auto
			if not v_u_80.auto and v_u_80.moving then
				v_u_80.moving = false
				v_u_80.queued = nil
				v_u_70:Play("Idle")
				return
			end
		else
			if p167 == "Speed" then
				v_u_80.speed = v_u_80.speed == 1 and 2 or 1
				return
			end
			if p167 == "Pause" then
				v_u_80.paused = not v_u_80.paused
				return
			end
			if p167 == "Reset" then
				v_u_166()
				return
			end
			if p167 == "Run" and not (v_u_80.busy or (v_u_80.clear or v_u_80.dead)) then
				local v168 = v_u_80
				v_u_80.moving = true
				v168.queued = nil
				v_u_70:Play("Run")
			end
		end
	end
	v_u_59.OnAction = v_u_169
	local v_u_170 = v_u_17("InputContext", v_u_51, {
		["Name"] = "HunterControls",
		["Enabled"] = true,
		["Priority"] = 3000,
		["Sink"] = true
	})
	local function v178(p_u_171, p172, p173, p174) -- name: bind
		-- upvalues: (ref) v_u_17, (copy) v_u_170, (copy) v_u_169, (copy) v_u_84
		local v175 = v_u_17("InputAction", v_u_170, {
			["Name"] = p_u_171,
			["Type"] = Enum.InputActionType.Bool
		})
		v_u_17("InputBinding", v175, {
			["Name"] = "Keyboard",
			["KeyCode"] = nil,
			["KeyCode"] = p172
		})
		v_u_17("InputBinding", v175, {
			["Name"] = "Gamepad",
			["KeyCode"] = nil,
			["KeyCode"] = p173
		})
		v_u_17("InputBinding", v175, {
			["Name"] = "Touch",
			["UIButton"] = nil,
			["UIButton"] = p174
		})
		local v176 = v175.Pressed:Connect(function()
			-- upvalues: (ref) v_u_169, (copy) p_u_171
			v_u_169(p_u_171)
		end)
		local v177 = v_u_84
		table.insert(v177, v176)
	end
	v178("Attack", Enum.KeyCode.E, Enum.KeyCode.ButtonX, v73)
	v178("Summon", Enum.KeyCode.R, Enum.KeyCode.ButtonY, v74)
	v178("Auto", Enum.KeyCode.F, Enum.KeyCode.ButtonL1, v76)
	v178("Pause", Enum.KeyCode.P, Enum.KeyCode.ButtonR1, v77)
	v178("Reset", Enum.KeyCode.T, Enum.KeyCode.ButtonB, v79)
	v178("Speed", Enum.KeyCode.Q, Enum.KeyCode.DPadUp, v_u_59.SpeedButton)
	local v179 = v_u_17("BindableEvent", v_u_51, {
		["Name"] = "Command"
	}).Event:Connect(v_u_169)
	table.insert(v_u_84, v179)
	local v_u_180 = v_u_17("Folder", v_u_51, {
		["Name"] = "SessionState"
	})
	local function v_u_181() -- name: publishState
		-- upvalues: (copy) v_u_180, (copy) v_u_70, (copy) v_u_80, (copy) v_u_57, (copy) v_u_69, (copy) v_u_52, (copy) v_u_58
		v_u_180:SetAttribute("Animation", v_u_70.name)
		v_u_180:SetAttribute("AnimationTime", v_u_70.time)
		v_u_180:SetAttribute("Wave", v_u_80.wave)
		v_u_180:SetAttribute("Speed", v_u_80.speed)
		v_u_180:SetAttribute("EnemyHP", v_u_80.enemyHp)
		v_u_180:SetAttribute("HeroHP", v_u_80.hp)
		v_u_180:SetAttribute("Hits", v_u_80.hits)
		v_u_180:SetAttribute("Kills", v_u_80.kills)
		v_u_180:SetAttribute("Summons", v_u_80.summons)
		v_u_180:SetAttribute("Particles", #v_u_57.active)
		v_u_180:SetAttribute("ParticleObjects", v_u_57.allocated)
		v_u_180:SetAttribute("Paused", v_u_80.paused)
		v_u_180:SetAttribute("Cleared", v_u_80.clear)
		v_u_180:SetAttribute("Auto", v_u_80.auto)
		v_u_180:SetAttribute("QueuedSummon", v_u_80.pendingSummon)
		v_u_180:SetAttribute("AtlasLoaded", v_u_69.IsLoaded)
		v_u_180:SetAttribute("SfxReady", v_u_52:Ready())
		v_u_180:SetAttribute("PixelFxActive", #v_u_58.active)
	end
	v_u_114()
	task.spawn(function()
		-- upvalues: (ref) v_u_2, (copy) v_u_69, (ref) v_u_3
		local function v182()
			-- upvalues: (ref) v_u_2, (ref) v_u_69, (ref) v_u_3
			v_u_2:PreloadAsync({
				v_u_69,
				v_u_3.IconsAtlas,
				v_u_3.GlyphsAtlas,
				v_u_3.Background
			})
		end
		local v183, v184 = pcall(v182)
		if not v183 then
			warn("[JinwooPrototype] Sprite preload: " .. tostring(v184))
		end
	end)
	local v_u_185 = 0
	local v264 = v_u_1.PreRender:Connect(function(p186)
		-- upvalues: (copy) v_u_54, (copy) v_u_80, (copy) v_u_57, (copy) v_u_58, (copy) v_u_114, (ref) v_u_3, (copy) v_u_70, (copy) v_u_143, (copy) v_u_52, (copy) v_u_129, (copy) v_u_138, (copy) v_u_81, (copy) v_u_92, (ref) v_u_10, (copy) v_u_108, (copy) v_u_69, (copy) v_u_67, (copy) v_u_68, (copy) v_u_82, (copy) v_u_83, (copy) v_u_71, (copy) v_u_59, (copy) v_u_55, (copy) v_u_56, (copy) v_u_78, (copy) v_u_75, (ref) v_u_185, (copy) v_u_181
		local v187 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local v188 = v_u_54
		local v189 = v187.X / 1280
		local v190 = v187.Y / 720
		v188.Scale = math.min(v189, v190)
		local v191 = math.min(p186, 0.065) * v_u_80.speed
		if not v_u_80.paused then
			local v192 = v_u_80
			v192.time = v192.time + v191
			local v193 = v_u_80
			local v194 = v_u_80.cooldown - v191
			v193.cooldown = math.max(0, v194)
			local v195 = v_u_80
			local v196 = v_u_80.bannerAge - v191
			v195.bannerAge = math.max(0, v196)
			local v197 = v_u_80
			local v198 = v_u_80.flash - v191
			v197.flash = math.max(0, v198)
			local v199
			if v_u_80.hitstop > 0 then
				local v200 = v_u_80
				local v201 = v_u_80.hitstop - v191
				v200.hitstop = math.max(0, v201)
				v199 = 0
			else
				v199 = v191
			end
			v_u_57:Update(v199)
			v_u_58:Update(v199)
			if v_u_80.transition > 0 then
				local v202 = v_u_80
				local v203 = v_u_80.transition - v191
				v202.transition = math.max(0, v203)
				if v_u_80.transition == 0 then
					local v204 = v_u_80
					v204.wave = v204.wave + 1
					v_u_114()
				end
			end
			if v_u_80.moving and (not v_u_80.dead and v_u_80.enemyHp > 0) then
				local v205 = v_u_80
				local v206 = v_u_80.enemyX - v_u_3.AttackRange
				local v207 = v_u_80.heroX + v_u_3.WalkSpeed * v199
				v205.heroX = math.min(v206, v207)
				local v208 = v_u_80
				v208.trail = v208.trail + v191
				if v_u_80.trail > 0.09 then
					v_u_80.trail = 0
					v_u_57:Trail(v_u_80.heroX, v_u_3.GroundY)
				end
				if v_u_80.enemyX - v_u_80.heroX <= v_u_3.AttackRange + 0.01 then
					local v209 = v_u_80.queued
					local v210 = v_u_80
					v_u_80.moving = false
					v210.queued = nil
					v_u_70:Play("Idle")
					if v209 then
						v_u_143(v209)
					end
				end
			end
			if v_u_80.pendingSummon and (not v_u_80.busy and (v_u_80.enemyHp > 0 and not (v_u_80.dead or v_u_80.clear))) then
				local v211 = v_u_80
				local v212 = v_u_80
				v_u_80.pendingSummon = false
				v211.moving = false
				v212.queued = nil
				if not v_u_80.paused and (not v_u_80.busy and (not v_u_80.dead and (not v_u_80.clear and (v_u_80.enemyHp > 0 and v_u_80.cooldown <= 0)))) then
					local v213 = v_u_80
					local v214 = v_u_80
					v_u_80.busy = true
					v213.moving = false
					v214.queued = nil
					v_u_80.cooldown = v_u_3.SummonCooldown
					v_u_52:Play("summon_charge")
					v_u_70:Play("Summon", true)
				end
			end
			if v_u_80.auto and (not v_u_80.busy and (not v_u_80.moving and (v_u_80.enemyHp > 0 and not (v_u_80.dead or v_u_80.clear)))) then
				local v215 = v_u_80
				v215.nextAttack = v215.nextAttack - v191
				if v_u_80.nextAttack <= 0 then
					v_u_80.nextAttack = 0.19
					if not v_u_80.paused and (not v_u_80.busy and (not v_u_80.dead and (not v_u_80.clear and v_u_80.enemyHp > 0))) then
						if v_u_80.enemyX - v_u_80.heroX > v_u_3.AttackRange then
							local v216 = v_u_80
							v_u_80.queued = "Attack"
							v216.moving = true
							v_u_70:Play("Run")
						else
							local v217 = v_u_80
							local v218 = v_u_80
							v_u_80.busy = true
							v217.moving = false
							v218.queued = nil
							v_u_70:Play("Attack", true)
						end
					end
				end
			end
			for _, v219 in ipairs(v_u_70:Update(v199)) do
				if v219 == "VFXDouble" then
					v_u_58:Spawn("DoubleSlash", v_u_80.heroX + 20, v_u_3.GroundY - 56, 2)
				elseif v219 == "Slash1" or v219 == "Slash2" then
					if v_u_80.enemyX - v_u_80.heroX > v_u_3.AttackRange + 24 then
						continue
					end
					v_u_129(v_u_3.AttackDamage, v219 == "Slash2")
				elseif v219 == "Arise" then
					v_u_138()
				else
					if v219 ~= "Complete" then
						continue
					end
					v_u_80.busy = false
					v_u_70:Play("Idle")
				end
			end
			for v220 = #v_u_81, 1, -1 do
				local v221 = v_u_81[v220]
				v221.age = v221.age + v191
				v221.image.Visible = v221.age >= 0
				if v221.age >= 0 then
					local v222 = v221.age / 0.52
					local v223 = math.clamp(v222, 0, 1)
					v221.image.Position = UDim2.fromOffset(v221.start + (v221.finish - v221.start) * v223, v_u_3.GroundY)
					v221.animator:Play(v223 < 1 and "Run" or "Attack")
					v221.animator:Update(v199)
					if v221.age >= 0.65 and not v221.struck then
						v221.struck = true
						if v221.wave == v_u_80.wave then
							v_u_129(38, true)
						end
					end
					local v224 = v221.image
					local v225 = (v221.age - 0.95) / 0.4
					v224.ImageTransparency = math.clamp(v225, 0, 1) * 0.82 + 0.18
				end
				if v221.age <= 1.35 then
					continue
				end
				v221.image:Destroy()
				table.remove(v_u_81, v220)
			end
			if v_u_80.enemyHp > 0 and (not v_u_80.dead and (not v_u_80.clear and v_u_80.enemyX - v_u_80.heroX < v_u_3.AttackRange + 30)) then
				local v226 = v_u_80
				v226.enemyAttack = v226.enemyAttack - v191
				if v_u_80.enemyAttack <= 0 then
					v_u_80.enemyAttack = 1.8
					local v227 = v_u_3.Waves[v_u_80.wave].damage
					local v228 = v_u_80
					local v229 = v_u_80.hp - v227
					v228.hp = math.max(0, v229)
					v_u_80.flash = 0.16
					v_u_92(v227, v_u_80.heroX, v_u_3.GroundY - 175, v_u_10.red, false)
					v_u_57:Impact(v_u_80.heroX, v_u_3.GroundY - 95, false)
					v_u_108()
					if v_u_80.hp == 0 then
						local v230 = v_u_80
						local v231 = v_u_80
						local v232 = v_u_80
						v_u_80.dead = true
						v230.auto = false
						v231.moving = false
						v232.busy = false
						v_u_70:Play("Idle")
						v_u_69.Visible = false
						v_u_57:Dissolve(v_u_80.heroX, v_u_3.GroundY, 1.4)
						local v233 = v_u_68
						local v234 = v_u_80
						v_u_67.Text = "HUNTER DOWN"
						v233.Text = "RETRY TO CHALLENGE THE GATE AGAIN"
						v234.bannerAge = 1.7
					end
				end
			end
			for v235 = #v_u_82, 1, -1 do
				local v236 = v_u_82[v235]
				v236.age = v236.age + v191
				v236.label.Position = UDim2.fromOffset(v236.x - 60, v236.y - 28 - v236.age * 55)
				local v237 = v236.label
				local v238 = (v236.age - 0.35) / 0.3
				v237.TextTransparency = math.clamp(v238, 0, 1)
				if v236.age <= 0.65 then
					continue
				end
				v236.label:Destroy()
				table.remove(v_u_82, v235)
			end
			for v239 = #v_u_83, 1, -1 do
				if v_u_80.time < v_u_83[v239].at then
					continue
				end
				local v240 = v_u_83[v239].callback
				table.remove(v_u_83, v239)
				v240()
			end
			local v241 = v_u_80
			local v242 = v_u_80.shake - v191 * 30
			v241.shake = math.max(0, v242)
		end
		local v243
		if v_u_80.busy and v_u_70.name == "Attack" then
			local v244 = v_u_70.time / 0.54
			local v245 = math.min(v244, 1) * 3.141592653589793
			v243 = math.sin(v245) * 13 or 0
		else
			v243 = 0
		end
		local v246 = v_u_69
		local v247 = UDim2.fromOffset
		local v248 = v_u_80.heroX + v243
		v246.Position = v247(math.floor(v248), v_u_3.GroundY)
		v_u_69.ImageColor3 = v_u_80.flash > 0 and v_u_10.red or Color3.new(1, 1, 1)
		local v249 = v_u_71
		local v250 = UDim2.fromOffset
		local v251 = v_u_80.enemyX
		local v252 = math.floor(v251)
		local v253 = v_u_3.GroundY - 7
		local v254 = v_u_80.time * 2.5
		local v255 = math.sin(v254) * 2
		v249.Position = v250(v252, v253 + math.floor(v255))
		local v256 = v_u_59.Settings.shake and v_u_80.shake or 0
		local v257 = v_u_55
		local v258 = UDim2.fromOffset
		local v259 = v_u_80.time * 107
		local v260 = math.sin(v259) * v256
		local v261 = math.floor(v260)
		local v262 = v_u_80.time * 83
		local v263 = math.cos(v262) * v256 * 0.5
		v257.Position = v258(v261, (math.floor(v263)))
		v_u_56.Visible = v_u_59.Settings.effects
		v_u_52.muted = v_u_59.Settings.sfx == false
		v_u_78.Text = v_u_80.paused and "RESUME" or "PAUSE"
		v_u_75.Text = v_u_80.pendingSummon and "ARISE QUEUED" or (v_u_80.cooldown > 0 and string.format("ARISE / %.1fs", v_u_80.cooldown) or "ARISE [R]")
		v_u_67.Visible = v_u_80.bannerAge > 0 and true or (v_u_80.clear or v_u_80.dead)
		v_u_68.Visible = v_u_67.Visible
		v_u_185 = v_u_185 + v191
		if v_u_185 >= 0.12 then
			v_u_185 = 0
			v_u_181()
			v_u_59:Update(v_u_80)
		end
	end)
	table.insert(v_u_84, v264)
	local v266 = v_u_51.Destroying:Connect(function()
		-- upvalues: (copy) v_u_80, (copy) v_u_52, (copy) v_u_84
		v_u_80.mounted = false
		v_u_52:Destroy()
		for _, v265 in ipairs(v_u_84) do
			v265:Disconnect()
		end
	end)
	table.insert(v_u_84, v266)
	v_u_181()
	print("[JinwooPrototype] Ready: E slash / R arise / F auto / P pause / T retry")
	return {
		["Gui"] = v_u_51,
		["Command"] = v_u_169,
		["GetState"] = function() -- name: GetState
			-- upvalues: (copy) v_u_80
			return v_u_80
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (copy) v_u_51
			v_u_51:Destroy()
		end
	}
end
return v9
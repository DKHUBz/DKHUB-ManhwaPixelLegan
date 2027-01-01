-- Path : ReplicatedStorage.JinwooPrototype.GameHUD
local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("CollectionService")
local v_u_3 = require(script.Parent.ModeCatalog)
local v4 = {}
local v_u_5 = {
	["black"] = Color3.fromRGB(5, 12, 25),
	["dark"] = Color3.fromRGB(18, 31, 53),
	["purple"] = Color3.fromRGB(36, 62, 87),
	["light"] = Color3.fromRGB(117, 209, 229),
	["accent"] = Color3.fromRGB(80, 217, 238),
	["pale"] = Color3.fromRGB(222, 242, 250),
	["blue"] = Color3.fromRGB(80, 217, 238),
	["pink"] = Color3.fromRGB(173, 117, 245),
	["green"] = Color3.fromRGB(69, 215, 191),
	["muted"] = Color3.fromRGB(147, 177, 196)
}
local function v_u_12(p6, p7, p8) -- name: new
	local v9 = Instance.new(p6)
	for v10, v11 in pairs(p8 or {}) do
		v9[v10] = v11
	end
	v9.Parent = p7
	return v9
end
local function v_u_20(p13, p14, p15, p16, p17, p18, p19) -- name: box
	-- upvalues: (copy) v_u_12
	return v_u_12("Frame", p13, {
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BorderSizePixel"] = 0,
		["ZIndex"] = nil,
		["Position"] = UDim2.fromOffset(p14, p15),
		["Size"] = UDim2.fromOffset(p16, p17),
		["BackgroundColor3"] = p18,
		["ZIndex"] = p19 or 50
	})
end
local function v_u_31(p21, p22, p23, p24, p25, p26, p27, p28, p29) -- name: label
	-- upvalues: (copy) v_u_12, (copy) v_u_5
	local v30 = v_u_12("TextLabel", p21, {
		["Text"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["TextSize"] = nil,
		["TextScaled"] = true,
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["BackgroundTransparency"] = 1,
		["ZIndex"] = nil,
		["Text"] = p22,
		["Position"] = UDim2.fromOffset(p23, p24),
		["Size"] = UDim2.fromOffset(p25, p26),
		["TextSize"] = p27,
		["TextColor3"] = p28 or v_u_5.pale,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["ZIndex"] = p29 or 55
	})
	v_u_12("UITextSizeConstraint", v30, {
		["MaxTextSize"] = p27,
		["MinTextSize"] = math.min(9, p27)
	})
	v_u_12("UIStroke", v30, {
		["Color"] = v_u_5.black,
		["Thickness"] = p27 >= 24 and 3 or (p27 <= 10 and 1 or 2),
		["LineJoinMode"] = Enum.LineJoinMode.Miter
	})
	return v30
end
local function v_u_40(p32, p33, p34, p35, p36, p37) -- name: panel
	-- upvalues: (copy) v_u_20, (copy) v_u_5, (copy) v_u_12
	local v38 = v_u_20(p32, p33, p34, p35, p36, v_u_5.dark, p37)
	v_u_12("UIStroke", v38, {
		["Color"] = nil,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_5.black or v_u_5.accent,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	})
	local v39 = (p37 or 50) + 1
	v_u_20(v38, 0, 0, p35, 4, v_u_5.accent, v39)
	v_u_20(v38, 0, 0, 4, p36, v_u_5.accent, v39)
	v_u_20(v38, p35 - 4, 0, 4, p36, Color3.fromRGB(32, 82, 109), v39)
	v_u_20(v38, 0, p36 - 4, p35, 4, Color3.fromRGB(32, 82, 109), v39)
	v_u_20(v38, 1, 1, p35 - 3, 1, Color3.fromRGB(214, 240, 250), v39 + 1)
	v_u_20(v38, 6, 6, p35 - 12, 3, Color3.fromRGB(54, 99, 126), v39)
	v_u_20(v38, 6, 6, 3, p36 - 12, Color3.fromRGB(54, 99, 126), v39)
	v_u_20(v38, 6, p36 - 9, p35 - 12, 3, v_u_5.black, v39)
	v_u_20(v38, p35 - 9, 6, 3, p36 - 12, v_u_5.black, v39)
	return v38
end
local function v_u_45(p41, p42) -- name: skin
	-- upvalues: (copy) v_u_5
	p41.BackgroundColor3 = p42
	local v43 = p41:FindFirstChild("BevelTop")
	local v44 = p41:FindFirstChild("BevelBottom")
	if v43 then
		v43.BackgroundColor3 = p42:Lerp(Color3.new(1, 1, 1), 0.25)
	end
	if v44 then
		v44.BackgroundColor3 = p42:Lerp(v_u_5.black, 0.48)
	end
end
local function v_u_55(p46, p47, p48, p49, p50, p51, p52) -- name: button
	-- upvalues: (copy) v_u_12, (copy) v_u_2, (copy) v_u_5, (copy) v_u_20, (copy) v_u_45, (copy) v_u_31
	local v53 = v_u_12("TextButton", p46, {
		["Text"] = "",
		["Position"] = nil,
		["Size"] = nil,
		["BorderSizePixel"] = 0,
		["AutoButtonColor"] = false,
		["ZIndex"] = nil,
		["Position"] = UDim2.fromOffset(p48, p49),
		["Size"] = UDim2.fromOffset(p50, p51),
		["ZIndex"] = p52 or 55
	})
	v_u_2:AddTag(v53, "ShadowPrimary")
	v_u_12("UIStroke", v53, {
		["Color"] = nil,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_5.black or v_u_5.accent,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	})
	v_u_20(v53, 0, 0, p50, 4, v_u_5.light, (p52 or 55) + 1).Name = "BevelTop"
	v_u_20(v53, 0, p51 - 7, p50, 7, Color3.fromRGB(15, 31, 51), (p52 or 55) + 1).Name = "BevelBottom"
	v_u_20(v53, 0, 0, 3, p51, Color3.fromRGB(123, 195, 214), (p52 or 55) + 1)
	v_u_20(v53, p50 - 4, 0, 4, p51, Color3.fromRGB(16, 39, 59), (p52 or 55) + 1)
	v_u_45(v53, v_u_5.purple)
	local v54 = v_u_31(v53, p47, 5, 3, p50 - 10, p51 - 8, 16, v_u_5.pale, (p52 or 55) + 2)
	v54.TextXAlignment = Enum.TextXAlignment.Center
	return v53, v54
end
local function v_u_63(p56, p57, p58, p59, p60, p61, p62) -- name: image
	-- upvalues: (copy) v_u_12
	return v_u_12("ImageLabel", p56, {
		["Image"] = nil,
		["ImageRectOffset"] = nil,
		["ImageRectSize"] = nil,
		["ResampleMode"] = nil,
		["ScaleType"] = nil,
		["BackgroundTransparency"] = 1,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Image"] = p57.Atlas,
		["ImageRectOffset"] = Vector2.new(0, 0),
		["ImageRectSize"] = Vector2.new(256, 256),
		["ResampleMode"] = Enum.ResamplerMode.Pixelated,
		["ScaleType"] = Enum.ScaleType.Stretch,
		["Position"] = UDim2.fromOffset(p58, p59),
		["Size"] = UDim2.fromOffset(p60, p61),
		["ZIndex"] = p62 or 55
	})
end
local function v_u_77(p64, p65, p66, p67, p68, p69, p70) -- name: glyph
	-- upvalues: (copy) v_u_12
	local v71 = require(script.Parent.Config)
	local v72 = v_u_12
	local v73 = {
		["Name"] = nil,
		["Image"] = nil,
		["ImageRectOffset"] = nil,
		["ImageRectSize"] = nil,
		["ResampleMode"] = nil,
		["BackgroundTransparency"] = 1,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Name"] = "OriginalGlyph" .. p65,
		["Image"] = v71.GlyphsAtlas
	}
	local v74 = Vector2.new
	local v75 = p65 % 4 * 256
	local v76 = p65 / 4
	v73.ImageRectOffset = v74(v75, math.floor(v76) * 256)
	v73.ImageRectSize = Vector2.new(256, 256)
	v73.ResampleMode = Enum.ResamplerMode.Pixelated
	v73.Position = UDim2.fromOffset(p66, p67)
	v73.Size = UDim2.fromOffset(p68, p69)
	v73.ZIndex = p70
	return v72("ImageLabel", p64, v73)
end
local function v_u_84(p78, p79, p80, p81, p82, p83) -- name: diamond
	-- upvalues: (copy) v_u_12, (copy) v_u_5, (copy) v_u_77
	if (p83 or 17) > 24 then
		return v_u_12("ImageLabel", p78, {
			["Image"] = nil,
			["ImageRectOffset"] = nil,
			["ImageRectSize"] = nil,
			["ResampleMode"] = nil,
			["BackgroundTransparency"] = 1,
			["Position"] = nil,
			["Size"] = nil,
			["ZIndex"] = nil,
			["Image"] = require(script.Parent.Config).IconsAtlas,
			["ImageRectOffset"] = Vector2.new(768, 256),
			["ImageRectSize"] = Vector2.new(256, 256),
			["ResampleMode"] = Enum.ResamplerMode.Pixelated,
			["Position"] = UDim2.fromOffset(p79 - 17, p80 - 16),
			["Size"] = UDim2.fromOffset(68, 68),
			["ZIndex"] = p82 + 1
		})
	else
		return v_u_77(p78, p81 == v_u_5.pink and 1 or (p81 == v_u_5.blue and 0 or 4), p79 - 5, p80 - 6, (p83 or 17) * 1.8, (p83 or 17) * 1.8, p82)
	end
end
local function v_u_97(p85, p86, p87, p88, _, p89) -- name: icon
	-- upvalues: (copy) v_u_12
	local v90 = require(script.Parent.Config)
	local v91 = ({
		["PLAY"] = 0,
		["HEROES"] = 1,
		["BAG"] = 2,
		["PETS"] = 3,
		["GUILD"] = 4,
		["MORE"] = 5,
		["SHOP"] = 6
	})[p86] or 5
	local v92 = v_u_12
	local v93 = {
		["Name"] = nil,
		["Image"] = nil,
		["ImageRectOffset"] = nil,
		["ImageRectSize"] = nil,
		["ResampleMode"] = nil,
		["BackgroundTransparency"] = 1,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Name"] = "HunterIcon" .. p86,
		["Image"] = v90.IconsAtlas
	}
	local v94 = Vector2.new
	local v95 = v91 % 4 * 256
	local v96 = v91 / 4
	v93.ImageRectOffset = v94(v95, math.floor(v96) * 256)
	v93.ImageRectSize = Vector2.new(256, 256)
	v93.ResampleMode = Enum.ResamplerMode.Pixelated
	v93.Position = UDim2.fromOffset(p87 - 8, p88 - 8)
	v93.Size = UDim2.fromOffset(54, 54)
	v93.ZIndex = p89 + 1
	return v92("ImageLabel", p85, v93)
end
function v4.Create(p98, p99, p_u_100) -- name: Create
	-- upvalues: (copy) v_u_40, (copy) v_u_31, (copy) v_u_5, (copy) v_u_20, (copy) v_u_77, (copy) v_u_55, (copy) v_u_45, (copy) v_u_12, (copy) v_u_97, (copy) v_u_63, (copy) v_u_84, (copy) v_u_3, (copy) v_u_1
	local v_u_101 = {
		["Canvas"] = nil,
		["State"] = nil,
		["OnAction"] = nil,
		["Best"] = 0,
		["Settings"] = nil,
		["Canvas"] = p98,
		["OnAction"] = function() -- name: OnAction end,
		["Settings"] = {
			["effects"] = true,
			["shake"] = true,
			["sfx"] = true
		}
	}
	local v102 = v_u_40(p98, 148, 12, 240, 53, 50)
	v_u_31(v102, "LV", 9, 8, 30, 18, 13, v_u_5.accent)
	v_u_101.Level = v_u_31(v102, "1", 39, 3, 37, 32, 27, v_u_5.accent)
	v_u_20(v102, 83, 13, 123, 12, v_u_5.black, 51)
	v_u_20(v102, 85, 15, 10, 8, v_u_5.accent, 52)
	v_u_31(v102, "0 / 100 XP", 83, 29, 126, 15, 10, v_u_5.muted)
	local v103 = v_u_40(p98, 464, 12, 350, 79, 50)
	v_u_101.WaveLabel = v_u_31(v103, "WAVE 1", 8, 7, 334, 37, 29, v_u_5.accent)
	v_u_101.WaveLabel.TextXAlignment = Enum.TextXAlignment.Center
	v_u_101.BestText = v_u_31(v103, "BEST 0", 12, 53, 95, 14, 10, v_u_5.muted)
	v_u_101.BossText = v_u_31(v103, "BOSS IN 4", 117, 53, 122, 14, 10, v_u_5.pink)
	local v104 = v_u_5.accent
	v_u_77(v103, v104 == v_u_5.pink and 1 or (v104 == v_u_5.blue and 0 or 4), 248, 45, 19.8, 19.8, 54)
	v_u_101.Coins = v_u_31(v103, "0", 273, 48, 64, 18, 13, v_u_5.accent)
	local v105, v106 = v_u_55(p98, "PAUSE", 414, 101, 144, 37)
	v_u_101.PauseButton = v105
	v_u_101.PauseHint = v106
	local v107, v108 = v_u_55(p98, "1x", 570, 101, 144, 37)
	v_u_101.SpeedButton = v107
	v_u_101.SpeedHint = v108
	local v109, v110 = v_u_55(p98, "AUTO", 726, 101, 144, 37)
	v_u_101.AutoButton = v109
	v_u_101.AutoHint = v110
	v_u_45(v_u_101.PauseButton, Color3.fromRGB(54, 45, 87))
	v_u_45(v_u_101.SpeedButton, Color3.fromRGB(29, 76, 103))
	v_u_45(v_u_101.AutoButton, Color3.fromRGB(27, 102, 107))
	v_u_101.PauseButton.Name = "PauseButton"
	v_u_101.SpeedButton.Name = "SpeedButton"
	v_u_101.AutoButton.Name = "AutoButton"
	v_u_77(v_u_101.SpeedButton, 2, 8, 4, 28, 28, 59)
	v_u_101.SpeedHint.Position = UDim2.fromOffset(39, 3)
	v_u_101.SpeedHint.Size = UDim2.fromOffset(72, 29)
	local v111 = v_u_40(p98, 930, 24, 335, 45, 50)
	local v112 = v_u_5.pink
	v_u_77(v111, v112 == v_u_5.pink and 1 or (v112 == v_u_5.blue and 0 or 4), 11, 7, 28.8, 28.8, 54)
	v_u_31(v111, "0", 45, 10, 87, 23, 19, v_u_5.pale)
	local v113 = v_u_5.blue
	v_u_77(v111, v113 == v_u_5.pink and 1 or (v113 == v_u_5.blue and 0 or 4), 141, 7, 28.8, 28.8, 54)
	v_u_101.Gems = v_u_31(v111, "0", 177, 10, 103, 23, 19, v_u_5.pale)
	local v114, v115 = v_u_55(v111, "", 292, 7, 32, 30, 54)
	v115:Destroy()
	v_u_77(v114, 7, 3, 2, 26, 26, 59)
	v_u_45(v114, Color3.fromRGB(41, 92, 113))
	v114.Activated:Connect(function()
		-- upvalues: (copy) v_u_101
		v_u_101:Open("SHOP")
	end)
	local v116, v117 = v_u_55(p98, "PLAYERS", 1090, 97, 175, 37)
	v_u_77(v116, 3, 5, 1, 34, 32, 59)
	v117.Position = UDim2.fromOffset(38, 3)
	v117.Size = UDim2.fromOffset(94, 29)
	local v118 = v_u_20(v116, 136, 4, 34, 28, Color3.fromRGB(48, 93, 119), 59)
	v_u_12("UIStroke", v118, {
		["Color"] = nil,
		["Thickness"] = 1,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_5.black or v_u_5.accent,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	})
	v_u_101.PlayerCount = v_u_31(v118, "1", 1, 1, 32, 26, 14, v_u_5.pale, 61)
	v_u_101.PlayerCount.TextXAlignment = Enum.TextXAlignment.Center
	v116.Activated:Connect(function()
		-- upvalues: (copy) v_u_101
		v_u_101:Open("PLAYERS")
	end)
	local v119, v120 = v_u_55(p98, "STATS  v", 1120, 146, 145, 32)
	v120.Position = UDim2.fromOffset(29, 3)
	v120.Size = UDim2.fromOffset(110, 24)
	v_u_77(v119, 6, 4, 3, 25, 25, 59)
	local v_u_121 = v_u_40(p98, 1045, 189, 220, 147, 78)
	v_u_121.Visible = false
	v_u_101.StatsText = v_u_31(v_u_121, "", 12, 12, 195, 123, 13, v_u_5.pale, 80)
	v119.Activated:Connect(function()
		-- upvalues: (copy) v_u_121
		v_u_121.Visible = not v_u_121.Visible
	end)
	local v122 = {
		Color3.fromRGB(27, 71, 91),
		Color3.fromRGB(51, 42, 85),
		Color3.fromRGB(40, 62, 83),
		Color3.fromRGB(40, 55, 88),
		Color3.fromRGB(36, 71, 84),
		Color3.fromRGB(44, 49, 78),
		Color3.fromRGB(59, 41, 85)
	}
	for v123, v_u_124 in ipairs({
		"PLAY",
		"HEROES",
		"BAG",
		"PETS",
		"GUILD",
		"MORE",
		"SHOP"
	}) do
		local v125 = v_u_55(p98, "", 14, 85 + (v123 - 1) * 76, 80, 68)
		v125.Name = "Nav" .. v_u_124
		v_u_45(v125, v122[v123])
		v_u_97(v125, v_u_124, 21, 7, v_u_124 == "SHOP" and v_u_5.pink or v_u_5.pale, 58)
		v_u_31(v125, v_u_124, 2, 45, 76, 18, 12, v_u_5.pale, 59).TextXAlignment = Enum.TextXAlignment.Center
		v125.Activated:Connect(function()
			-- upvalues: (copy) v_u_101, (copy) v_u_124
			v_u_101:Open(v_u_124)
		end)
	end
	for v126 = 1, 4 do
		local v127, v128 = v_u_55(p98, "", (v126 - 1) * 257 + 112, 608, 245, 99, 54)
		v_u_45(v127, v_u_5.dark)
		v_u_12("UIStroke", v_u_12("Frame", v127, {
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 55,
			["Position"] = UDim2.fromOffset(1, 1),
			["Size"] = UDim2.new(1, -2, 1, -2)
		}), {
			["Color"] = nil,
			["Thickness"] = 2,
			["ApplyStrokeMode"] = nil,
			["Color"] = v126 == 1 and Color3.fromRGB(174, 117, 245) or Color3.fromRGB(80, 174, 205) or v_u_5.accent,
			["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
		})
		v127.Name = "TeamSlot" .. v126
		v128:Destroy()
		if v126 == 1 then
			v_u_20(v127, 7, 7, 87, 85, v_u_5.black, 56)
			local v129 = v_u_63(v127, p_u_100, 8, 7, 86, 86, 57)
			v129.ImageRectOffset = Vector2.new(40, 0)
			v129.ImageRectSize = Vector2.new(180, 180)
			v_u_31(v127, "JINWOO", 101, 6, 136, 19, 13, v_u_5.pale, 58)
			v_u_31(v127, "LV 1", 101, 28, 48, 17, 10, v_u_5.muted, 58)
			v_u_31(v127, "\226\152\133\226\152\133\226\152\133\226\152\133\226\152\133", 150, 26, 88, 20, 13, v_u_5.accent, 58)
			v_u_20(v127, 101, 54, 132, 11, v_u_5.black, 57)
			v_u_101.HeroBar = v_u_20(v127, 102, 55, 130, 9, v_u_5.green, 58)
			v_u_101.HeroHealthText = v_u_31(v127, "900 / 900", 103, 53, 128, 14, 9, v_u_5.pale, 59)
			v_u_101.HeroHealthText.TextXAlignment = Enum.TextXAlignment.Center
			v_u_101.SummonHint = v_u_31(v127, "ARISE READY", 102, 76, 132, 16, 10, v_u_5.accent, 59)
			v_u_101.SummonButton = v127
		else
			v_u_31(v127, "?", 20, 13, 63, 65, 51, v_u_5.edge or v_u_5.muted, 57).TextXAlignment = Enum.TextXAlignment.Center
			v_u_31(v127, "EMPTY SLOT", 98, 15, 140, 22, 13, v_u_5.muted, 58)
			v_u_31(v127, "SELECT A HERO", 98, 54, 140, 20, 10, v_u_5.accent, 58)
			v127.Activated:Connect(function()
				-- upvalues: (copy) v_u_101
				v_u_101:Open("HEROES")
			end)
		end
	end
	local v130, v131 = v_u_55(p98, "", 1150, 591, 115, 116, 55)
	v_u_45(v130, Color3.fromRGB(56, 40, 91))
	v130.Name = "SummonBanner"
	v131:Destroy()
	v_u_84(v130, 43, 22, v_u_5.accent, 59, 29)
	v_u_31(v130, "SUMMON", 3, 74, 109, 22, 14, v_u_5.pale, 59).TextXAlignment = Enum.TextXAlignment.Center
	local v132 = v_u_20(v130, 13, -23, 90, 22, Color3.fromRGB(24, 38, 69), 57)
	v_u_12("UIStroke", v132, {
		["Color"] = nil,
		["Thickness"] = 3,
		["ApplyStrokeMode"] = nil,
		["Color"] = v_u_5.black or v_u_5.accent,
		["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border
	})
	v_u_31(v132, "LIMITED!", 3, 3, 84, 16, 11, v_u_5.pale, 59).TextXAlignment = Enum.TextXAlignment.Center
	v130.Activated:Connect(function()
		-- upvalues: (copy) v_u_101
		v_u_101:Open("SUMMON")
	end)
	v_u_101.AttackButton = v_u_12("TextButton", p98, {
		["Name"] = "AttackKeyBinding",
		["Visible"] = false,
		["Text"] = "",
		["Size"] = nil,
		["Size"] = UDim2.fromOffset(0, 0)
	})
	v_u_101.ResetButton = v_u_12("TextButton", p98, {
		["Name"] = "RetryKeyBinding",
		["Visible"] = false,
		["Text"] = "",
		["Size"] = nil,
		["Size"] = UDim2.fromOffset(0, 0)
	})
	v_u_101.HeroBarWidth = 130
	v_u_101.TargetBarWidth = 156
	v_u_101.TargetPanel = v_u_40(p99, 860, 315, 180, 42, 25)
	v_u_101.TargetName = v_u_31(v_u_101.TargetPanel, "GATE SENTINEL", 7, 3, 167, 15, 10, v_u_5.pale, 27)
	v_u_20(v_u_101.TargetPanel, 11, 23, 158, 8, v_u_5.black, 26)
	v_u_101.TargetBar = v_u_20(v_u_101.TargetPanel, 12, 24, 156, 6, v_u_5.green, 27)
	v_u_101.TargetHealthText = v_u_31(v_u_101.TargetPanel, "160 / 160", 12, 21, 156, 12, 8, v_u_5.pale, 28)
	v_u_101.TargetHealthText.TextXAlignment = Enum.TextXAlignment.Center
	v_u_101.StatusLabel = v_u_31(p98, "", 350, 151, 590, 20, 11, v_u_5.accent, 49)
	v_u_101.StatusLabel.TextXAlignment = Enum.TextXAlignment.Center
	v_u_101.Banner = v_u_31(p98, "", 110, 245, 1040, 65, 48, v_u_5.pale, 70)
	v_u_101.Banner.TextXAlignment = Enum.TextXAlignment.Center
	v_u_101.Notice = v_u_31(p98, "", 150, 315, 960, 30, 15, v_u_5.muted, 70)
	v_u_101.Notice.TextXAlignment = Enum.TextXAlignment.Center
	local v_u_133 = v_u_20(p98, 0, 203, 1280, 135, Color3.fromRGB(20, 43, 68), 69)
	v_u_20(v_u_133, 0, 0, 1280, 7, Color3.fromRGB(84, 211, 235), 70)
	v_u_20(v_u_133, 0, 126, 1280, 9, v_u_5.black, 70)
	v_u_20(v_u_133, 0, 122, 1280, 4, v_u_5.accent, 71)
	local v_u_134 = v_u_63(v_u_133, p_u_100, 100, -31, 195, 195, 72)
	v_u_101.Banner.Parent = v_u_133
	v_u_101.Banner.Position = UDim2.fromOffset(328, 26)
	v_u_101.Banner.Size = UDim2.fromOffset(900, 48)
	v_u_101.Notice.Parent = v_u_133
	v_u_101.Notice.Position = UDim2.fromOffset(328, 82)
	v_u_101.Notice.Size = UDim2.fromOffset(900, 25)
	v_u_133.Visible = false
	local v_u_135 = v_u_20(p98, 0, 0, 1280, 720, v_u_5.black, 100)
	v_u_135.BackgroundTransparency = 0.22
	v_u_135.Active = true
	v_u_135.Visible = false
	local v136 = v_u_40(v_u_135, 220, 125, 900, 455, 101)
	v_u_101.ModalTitle = v_u_31(v136, "HEROES", 24, 12, 750, 36, 26, v_u_5.accent, 105)
	local v137 = v_u_55(v136, "X", 844, 12, 40, 36, 106)
	v137.Activated:Connect(function()
		-- upvalues: (copy) v_u_135
		v_u_135.Visible = false
	end)
	local v_u_138 = v_u_12("Frame", v136, {
		["Name"] = "MenuBody",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["ZIndex"] = 104,
		["Position"] = UDim2.fromOffset(22, 63),
		["Size"] = UDim2.fromOffset(856, 369)
	})
	v_u_101.Modal = v_u_135
	v_u_101.Body = v_u_138
	v_u_135.Name = "MenuShade"
	v136.Name = "MenuPanel"
	v137.Name = "Close"
	function v_u_101.Open(p_u_139, p140) -- name: Open
		-- upvalues: (copy) v_u_138, (copy) v_u_135, (ref) v_u_40, (ref) v_u_63, (copy) p_u_100, (ref) v_u_31, (ref) v_u_5, (ref) v_u_55, (ref) v_u_3, (ref) v_u_1
		v_u_138:ClearAllChildren()
		p_u_139.ModalTitle.Text = p140
		v_u_135.Visible = true
		if p140 == "HEROES" then
			local v141 = v_u_40(v_u_138, 8, 7, 245, 302, 107)
			v_u_63(v141, p_u_100, 16, 8, 212, 212, 110)
			v_u_31(v141, "JINWOO", 17, 220, 212, 27, 20, v_u_5.pale, 111).TextXAlignment = Enum.TextXAlignment.Center
			v_u_31(v141, "\226\152\133\226\152\133\226\152\133\226\152\133\226\152\133  /  IN TEAM", 17, 258, 212, 20, 13, v_u_5.accent, 111).TextXAlignment = Enum.TextXAlignment.Center
			v_u_31(v_u_138, "SHADOW HUNTER", 286, 17, 540, 35, 27, v_u_5.pale, 110)
			v_u_31(v_u_138, "DARK  /  FIGHTER  /  LV 1", 288, 62, 540, 25, 15, v_u_5.accent, 110)
			v_u_31(v_u_138, "HP   900\nATK  22 x 2\n\nARISE\nCall three shadows to strike the enemy.", 288, 108, 540, 160, 17, v_u_5.pale, 110)
			v_u_55(v_u_138, "VIEW ARISE", 288, 292, 250, 48, 110).Activated:Connect(function()
				-- upvalues: (ref) v_u_135, (copy) p_u_139
				v_u_135.Visible = false
				p_u_139.OnAction("Summon")
			end)
			v_u_31(v_u_138, "TEAM  1 / 4", 600, 307, 225, 25, 16, v_u_5.muted, 110)
			return
		elseif p140 == "PLAY" then
			for v142, v_u_143 in ipairs(v_u_3) do
				local v144 = (v142 - 1) % 3
				local v145 = (v142 - 1) / 3
				local v146 = math.floor(v145)
				local v147, v148 = v_u_55(v_u_138, "", 6 + v144 * 284, v146 * 96 + 4, 273, 85, 110)
				v147.Name = "Mode_" .. v_u_143.id
				v148:Destroy()
				v_u_31(v147, v_u_143.name, 10, 8, 253, 22, 17, v_u_5.pale, 113)
				v_u_31(v147, v_u_143.short, 10, 33, 253, 17, 10, v_u_5.muted, 113)
				v_u_31(v147, v_u_143.status, 10, 59, 253, 16, 10, v_u_5.accent, 113)
				v147.Activated:Connect(function()
					-- upvalues: (copy) p_u_139, (copy) v_u_143
					p_u_139:Open("MODE:" .. v_u_143.id)
				end)
			end
			local v149 = v_u_55(v_u_138, "TRAINING / 5 WAVES", 6, 305, 273, 49, 111)
			v149.Name = "TrainingStart"
			v149.Activated:Connect(function()
				-- upvalues: (ref) v_u_135, (copy) p_u_139
				v_u_135.Visible = false
				p_u_139.OnAction("Reset")
				p_u_139.OnAction("Auto")
			end)
			local v150 = v_u_55(v_u_138, "DPS TEST", 290, 305, 273, 49, 111)
			v150.Name = "Mode_dummy"
			v150.Activated:Connect(function()
				-- upvalues: (copy) p_u_139
				p_u_139:Open("MODE:dummy")
			end)
			local v151 = v_u_55(v_u_138, "GUILD BOSS", 574, 305, 273, 49, 111)
			v151.Name = "Mode_guildboss"
			v151.Activated:Connect(function()
				-- upvalues: (copy) p_u_139
				p_u_139:Open("MODE:guildboss")
			end)
		elseif p140:sub(1, 5) == "MODE:" then
			local v152 = p140:sub(6)
			local v153 = v_u_3.ById[v152]
			if v153 then
				p_u_139.ModalTitle.Text = v153.name
				v_u_31(v_u_138, v153.rules, 28, 20, 800, 225, 19, v_u_5.pale, 110)
				v_u_31(v_u_138, v153.status, 18, 260, 820, 40, 20, v_u_5.accent, 110).TextXAlignment = Enum.TextXAlignment.Center
				v_u_55(v_u_138, "BACK TO PLAY", 270, 310, 316, 46, 111).Activated:Connect(function()
					-- upvalues: (copy) p_u_139
					p_u_139:Open("PLAY")
				end)
				return
			end
		else
			if p140 == "SUMMON" or p140 == "SHOP" then
				p_u_139.ModalTitle.Text = "SUMMON"
				v_u_31(v_u_138, "SHADOW BANNER", 18, 0, 820, 40, 25, v_u_5.accent, 110).TextXAlignment = Enum.TextXAlignment.Center
				v_u_63(v_u_138, p_u_100, 318, 44, 220, 220, 110)
				v_u_31(v_u_138, "JINWOO", 18, 259, 820, 40, 22, v_u_5.pale, 110).TextXAlignment = Enum.TextXAlignment.Center
				local v154 = v_u_55(v_u_138, "100 GEMS / x1", 144, 315, 265, 44, 111)
				local v155 = v_u_55(v_u_138, "1,000 GEMS / x10", 445, 315, 265, 44, 111)
				local v_u_156 = v_u_31(v_u_138, "", 100, 290, 655, 20, 12, v_u_5.pink, 112)
				v_u_156.TextXAlignment = Enum.TextXAlignment.Center
				v154.Activated:Connect(function()
					-- upvalues: (copy) v_u_156
					v_u_156.Text = "NOT ENOUGH GEMS"
				end)
				v155.Activated:Connect(function()
					-- upvalues: (copy) v_u_156
					v_u_156.Text = "NOT ENOUGH GEMS"
				end)
				return
			end
			if p140 == "PLAYERS" then
				for v157, v158 in ipairs(v_u_1:GetPlayers()) do
					local v159 = v_u_40(v_u_138, 12, 12 + (v157 - 1) * 53, 830, 43, 107)
					v_u_31(v159, v158.DisplayName, 14, 7, 650, 28, 18, v_u_5.pale, 110)
					v_u_31(v159, "LV 1", 730, 8, 85, 24, 14, v_u_5.accent, 110)
				end
				return
			end
			if p140 == "MORE" then
				v_u_31(v_u_138, "SETTINGS", 18, 9, 820, 40, 26, v_u_5.accent, 110).TextXAlignment = Enum.TextXAlignment.Center
				local v160, v_u_161 = v_u_55(v_u_138, "", 125, 87, 605, 65, 110)
				local v162, v_u_163 = v_u_55(v_u_138, "", 125, 172, 605, 65, 110)
				local v164, v_u_165 = v_u_55(v_u_138, "", 125, 257, 605, 65, 110)
				v160.Activated:Connect(function()
					-- upvalues: (copy) p_u_139, (copy) v_u_165, (copy) v_u_161, (copy) v_u_163
					p_u_139.Settings.effects = not p_u_139.Settings.effects
					v_u_165.Text = "SOUND EFFECTS  /  " .. (p_u_139.Settings.sfx and "ON" or "OFF")
					v_u_161.Text = "BATTLE EFFECTS  /  " .. (p_u_139.Settings.effects and "ON" or "OFF")
					v_u_163.Text = "SCREEN SHAKE  /  " .. (p_u_139.Settings.shake and "ON" or "OFF")
				end)
				v162.Activated:Connect(function()
					-- upvalues: (copy) p_u_139, (copy) v_u_165, (copy) v_u_161, (copy) v_u_163
					p_u_139.Settings.shake = not p_u_139.Settings.shake
					v_u_165.Text = "SOUND EFFECTS  /  " .. (p_u_139.Settings.sfx and "ON" or "OFF")
					v_u_161.Text = "BATTLE EFFECTS  /  " .. (p_u_139.Settings.effects and "ON" or "OFF")
					v_u_163.Text = "SCREEN SHAKE  /  " .. (p_u_139.Settings.shake and "ON" or "OFF")
				end)
				v164.Activated:Connect(function()
					-- upvalues: (copy) p_u_139, (copy) v_u_165, (copy) v_u_161, (copy) v_u_163
					p_u_139.Settings.sfx = not p_u_139.Settings.sfx
					v_u_165.Text = "SOUND EFFECTS  /  " .. (p_u_139.Settings.sfx and "ON" or "OFF")
					v_u_161.Text = "BATTLE EFFECTS  /  " .. (p_u_139.Settings.effects and "ON" or "OFF")
					v_u_163.Text = "SCREEN SHAKE  /  " .. (p_u_139.Settings.shake and "ON" or "OFF")
				end)
				v_u_165.Text = "SOUND EFFECTS  /  " .. (p_u_139.Settings.sfx and "ON" or "OFF")
				v_u_161.Text = "BATTLE EFFECTS  /  " .. (p_u_139.Settings.effects and "ON" or "OFF")
				v_u_163.Text = "SCREEN SHAKE  /  " .. (p_u_139.Settings.shake and "ON" or "OFF")
				return
			end
			if p140 == "BAG" then
				v_u_31(v_u_138, "YOUR BAG IS EMPTY", 18, 100, 820, 40, 26, v_u_5.pale, 110).TextXAlignment = Enum.TextXAlignment.Center
				v_u_31(v_u_138, "Equipment and materials appear here.", 18, 155, 820, 40, 16, v_u_5.muted, 110).TextXAlignment = Enum.TextXAlignment.Center
				return
			end
			if p140 == "PETS" then
				v_u_31(v_u_138, "NO PETS YET", 18, 100, 820, 40, 26, v_u_5.pale, 110).TextXAlignment = Enum.TextXAlignment.Center
				v_u_31(v_u_138, "Your companions appear here.", 18, 155, 820, 40, 16, v_u_5.muted, 110).TextXAlignment = Enum.TextXAlignment.Center
				return
			end
			if p140 == "GUILD" then
				v_u_31(v_u_138, "NO GUILD", 18, 100, 820, 40, 26, v_u_5.pale, 110).TextXAlignment = Enum.TextXAlignment.Center
				v_u_31(v_u_138, "Your guild appears here.", 18, 155, 820, 40, 16, v_u_5.muted, 110).TextXAlignment = Enum.TextXAlignment.Center
			end
		end
	end
	function v_u_101.Update(p166, p167) -- name: Update
		-- upvalues: (copy) v_u_133, (copy) v_u_134, (copy) p_u_100, (ref) v_u_5, (ref) v_u_1
		v_u_133.Visible = p166.Banner.Visible
		v_u_134.Visible = p166.Banner.Text == "ARISE"
		p166.State = p167
		local v168 = p166.Best
		local v169 = p167.kills
		p166.Best = math.max(v168, v169)
		p166.BestText.Text = "BEST " .. p166.Best
		p166.BossText.Text = p167.wave == #p_u_100.Waves and "BOSS WAVE" or "BOSS IN " .. #p_u_100.Waves - p167.wave
		local v170 = p166.Coins
		local v171 = p167.kills * 25
		v170.Text = tostring(v171)
		p166.SpeedHint.Text = p167.speed == 2 and "2x" or "1x"
		p166.TargetPanel.Visible = p167.enemyHp > 0
		p166.TargetPanel.Position = UDim2.fromOffset(p167.enemyX - 90, p_u_100.GroundY - 165 * p_u_100.Waves[p167.wave].scale)
		p166.StatsText.Text = string.format("JINWOO\n\nHITS   %d\nKILLS  %d\nARISE  %d", p167.hits, p167.kills, p167.summons)
		p166.AutoHint.TextColor3 = v_u_5.pale
		local v172 = p166.PlayerCount
		local v173 = #v_u_1:GetPlayers()
		v172.Text = tostring(v173)
	end
	return v_u_101
end
return v4
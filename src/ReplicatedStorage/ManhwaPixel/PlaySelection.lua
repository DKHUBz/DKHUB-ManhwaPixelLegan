-- Path : ReplicatedStorage.ManhwaPixel.PlaySelection
local v_u_1 = game.ReplicatedStorage.ManhwaPixel
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.Widgets)
local v_u_4 = require(v_u_1.SceneTransition)
local v_u_5 = require(v_u_1.BattleHUD)
local v_u_6 = require(v_u_1.PixelWindowFrame)
local v_u_7 = require(v_u_1.LootNotices)
local v_u_8 = game:GetService("GuiService")
local v_u_9 = game:GetService("TweenService")
local v_u_10 = UDim2.fromOffset
local v_u_11 = Color3.fromHex
local v_u_12 = {}
local function v_u_23(p13, p14, p15, p16, p17, p18, p19, p20, p21) -- name: block
	-- upvalues: (copy) v_u_10, (copy) v_u_11
	local v22 = Instance.new("Frame")
	v22.Name = p14
	v22.BorderSizePixel = 0
	v22.Position = v_u_10(p15, p16)
	v22.Size = v_u_10(p17, p18)
	v22.BackgroundColor3 = v_u_11(p19 or "060918")
	v22.BackgroundTransparency = p19 and (p21 or 0) or 1
	v22.ZIndex = p20 or 1
	v22.Parent = p13
	return v22
end
local function v_u_34(p24, p25, p26, p27, p28, p29, p30, p31) -- name: relief
	-- upvalues: (copy) v_u_23
	local v32 = p30 or 4
	local v33 = p31 or 5
	v_u_23(p24, "Depth", v32, v32, p25 - 2 * v32, p26 - 2 * v32, p29, 1)
	v_u_23(p24, "Light", v32, v32, p25 - 2 * v32 - v33, p26 - 2 * v32 - v33 - 1, p28, 2)
	v_u_23(p24, "Surface", v32 + v33, v32 + v33, p25 - 2 * v32 - 2 * v33, p26 - 2 * v32 - 2 * v33 - 1, p27, 3)
end
local function v_u_48(p35, p36, p37, p38, p39, p40, p41) -- name: well
	-- upvalues: (copy) v_u_23, (copy) v_u_10, (copy) v_u_11
	local v42 = v_u_23(p35, p36, p37, p38, p39, p40, p41, 4)
	local v43 = p40 - 3
	local v44 = Instance.new("Frame")
	v44.Name = "Ink"
	v44.BorderSizePixel = 0
	v44.Position = v_u_10(0, 0)
	v44.Size = v_u_10(p39, v43)
	v44.BackgroundColor3 = v_u_11("060918")
	v44.BackgroundTransparency = 0
	v44.ZIndex = 1
	v44.Parent = v42
	local v45 = p39 - 6
	local v46 = p40 - 9
	local v47 = Instance.new("Frame")
	v47.Name = "Picture"
	v47.BorderSizePixel = 0
	v47.Position = v_u_10(3, 3)
	v47.Size = v_u_10(v45, v46)
	v47.BackgroundColor3 = v_u_11("060918")
	v47.BackgroundTransparency = 0
	v47.ZIndex = 2
	v47.Parent = v42
	v47.ClipsDescendants = true
	return v47
end
local v_u_49 = {
	["eclipse"] = { "273C64", "6779B2", "101B36" },
	["train"] = { "195046", "44947F", "0C2B28" },
	["winterraid"] = { "663343", "BC6473", "331429" },
	["infinite"] = { "184D56", "318173", "0C2F36" },
	["raid"] = { "422861", "785294", "29153C" },
	["dungeon"] = { "253E79", "4D6CAE", "16254C" },
	["rush"] = { "6E3630", "A65B45", "441C20" },
	["element"] = { "164860", "287797", "0B2D47" },
	["world"] = { "5C2346", "984269", "37142C" },
	["guild"] = { "293F6F", "506BA6", "192748" },
	["arena"] = { "5D2A52", "985182", "391934" },
	["duel"] = { "3D2C6B", "7055A3", "271C47" },
	["dummy"] = { "214555", "477684", "142C3B" }
}
function v_u_12.CardSurface(p50, p51, p52, p53, p54) -- name: CardSurface
	-- upvalues: (copy) v_u_49, (copy) v_u_34, (copy) v_u_48
	local v55 = v_u_49[p51]
	v_u_34(p50, p52, p53, v55[1], v55[2], v55[3], 4, 5)
	if p54 then
		return v_u_48(p50, "Scene", 13, 13, p52 - 26, p54, v55[2])
	end
end
local function v_u_79(p_u_56, p57, p58, p_u_59, p60) -- name: bind
	-- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_5
	local v61 = p57.Parent
	local v62 = p57.Name
	local v63 = p57.ZIndex
	local v_u_64 = Instance.new("Frame")
	v_u_64.Name = v62
	v_u_64.BorderSizePixel = 0
	v_u_64.Position = v_u_10(0, 0)
	v_u_64.Size = v_u_10(1, 1)
	v_u_64.BackgroundColor3 = v_u_11("060918")
	v_u_64.BackgroundTransparency = 1
	v_u_64.ZIndex = v63 or 1
	v_u_64.Parent = v61
	v_u_64.Position = p57.Position
	v_u_64.Size = p57.Size
	local v65 = Instance.new("Frame")
	v65.Name = "Face"
	v65.BorderSizePixel = 0
	v65.Position = v_u_10(0, 0)
	v65.Size = v_u_10(1, 1)
	v65.BackgroundColor3 = v_u_11("060918")
	v65.BackgroundTransparency = 1
	v65.ZIndex = 2
	v65.Parent = v_u_64
	v65.Size = UDim2.fromScale(1, 1)
	v65.AnchorPoint = Vector2.new(0.5, 0.5)
	v65.Position = UDim2.fromScale(0.5, 0.5)
	p57.Name = "Content"
	p57.Parent = v65
	p57.Position = UDim2.fromOffset(0, 0)
	p57.ZIndex = 1
	local v_u_66 = p_u_56.client
	local v_u_67 = p_u_56.overlay
	local v70 = v_u_5.Press(p57, p58, function()
		-- upvalues: (copy) p_u_56, (copy) v_u_66, (copy) v_u_67, (copy) v_u_64, (copy) p_u_59
		if not p_u_56.pending then
			local v68
			if v_u_66.overlay == v_u_67 then
				v68 = v_u_64:IsDescendantOf(v_u_67)
			else
				v68 = false
			end
			if v68 then
				p_u_56.pending = true
				task.defer(function()
					-- upvalues: (ref) v_u_66, (ref) v_u_67, (ref) v_u_64, (ref) p_u_56, (ref) p_u_59
					local v69
					if v_u_66.overlay == v_u_67 then
						v69 = v_u_64:IsDescendantOf(v_u_67)
					else
						v69 = false
					end
					if v69 then
						p_u_56.pending = false
						p_u_59()
					end
				end)
				return
			end
		end
	end, p60)
	if p_u_56.minTouch > 0 and (p58 == "ViewLoot" or (p58 == "NavBack" or (p58 == "Close" or (p58 == "ReturnToBattle" or (p58 == "ManageRaidParty" or p58 == "LeaveRaidParty"))))) then
		local v71 = p_u_56.minTouch - v_u_64.Size.X.Offset
		local v72 = math.max(0, v71)
		local v73 = p_u_56.minTouch - v_u_64.Size.Y.Offset
		local v74 = math.max(0, v73)
		local v75 = UDim2.fromOffset
		local v76 = v72 / 2
		local v77 = -math.floor(v76)
		local v78 = v74 / 2
		v70.Position = v75(v77, -math.floor(v78))
		v70.Size = UDim2.new(1, v72, 1, v74)
	end
	v70.SelectionOrder = p_u_56.order
	p_u_56.order = p_u_56.order + 1
	return v_u_64, v70
end
local function v_u_83(p_u_80, p_u_81, p82) -- name: enter
	if p82 == "infinite" and (p_u_80.b and (p_u_80.b.mode == "infinite" and not p_u_80.b.done)) then
		p_u_80:Close()
		return
	elseif p82 == "dungeon" then
		if p_u_80.riftBattle then
			p_u_80:DungeonMenu()
			return
		elseif p_u_80.raid and p_u_80.raid.party then
			p_u_80:Raid()
		else
			p_u_80:Request("RaidBrowse", {}, function()
				-- upvalues: (copy) p_u_80, (copy) p_u_81
				if p_u_80.overlay == p_u_81 and p_u_81.Parent then
					if p_u_80.raid and p_u_80.raid.party then
						p_u_80:Raid()
					else
						p_u_80:DungeonMenu()
					end
				else
					return
				end
			end)
		end
	elseif p82 == "raid" then
		p_u_80:Raid()
		return
	elseif p82 == "rush" then
		p_u_80:Rush()
		return
	elseif p82 == "element" then
		p_u_80:Element()
		return
	elseif p82 == "world" then
		p_u_80:WorldBoss()
		return
	elseif p82 == "dummy" then
		p_u_80:Dummy()
		return
	elseif p82 == "duel" then
		p_u_80:Duels()
		return
	elseif p82 == "guild" then
		p_u_80.guildPage = "BOSS"
		p_u_80:Guild()
	elseif p82 == "infinite" or p82 == "arena" then
		p_u_80:StartBattle({
			["mode"] = p82
		})
	end
end
local function v_u_306(p_u_84, p_u_85, p_u_86, p_u_87) -- name: draw
	-- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_11, (copy) v_u_3, (copy) v_u_4, (copy) v_u_23, (copy) v_u_34, (copy) v_u_6, (copy) v_u_79, (copy) v_u_2, (copy) v_u_7, (copy) v_u_9, (copy) v_u_48, (copy) v_u_12, (copy) v_u_1, (copy) v_u_83
	local v_u_88 = p_u_84.client
	local v_u_89 = p_u_84.overlay
	local v90 = v_u_88.gui
	local v_u_91 = v90:GetAttribute("ThaiText") == true
	local v_u_92 = game:GetService("LocalizationService"):FindFirstChild("ManhwaPixelTranslations")
	local v93 = p_u_86 / 5
	local v_u_94 = math.ceil(v93)
	local v95 = v90.AbsoluteSize
	if v95.X < 1 or v95.Y < 1 then
		v95 = workspace.CurrentCamera.ViewportSize
	end
	local v_u_96 = v95.Y < 550 and true or v95.X < 950
	local v97 = v_u_8.TopbarInset
	local v98 = (v95.X - 32) / 1200
	local v99 = (v95.Y - 18) / 604
	local v100 = math.min(v98, v99, 1.65)
	local v101 = 0
	if not v_u_96 then
		local v102 = (v95.X - 80) / 1200
		local v103 = v95.Y * 0.857 / 604
		v100 = math.min(v102, v103, 1.65)
		if (v95.X - v100 * 1200) / 2 + v100 * 10 < v97.Min.X and (v95.Y - v100 * 604) / 2 < v97.Max.Y then
			v101 = v97.Max.Y
			local v104 = (v95.Y - v101 - 14) / 604
			v100 = math.min(v100, v104)
		end
	end
	if v_u_96 and ((v95.Y - v100 * 604) / 2 + v100 * 13 < v97.Max.Y and (v95.X - v100 * 1200) / 2 + v100 * 452 < v97.Min.X + 6) then
		v101 = v97.Max.Y
		local v105 = (v95.Y - v101 - 12) / 604
		v100 = math.min(v100, v105)
	end
	local v_u_106 = math.max(v100, 0.1)
	p_u_84.order = 1
	local v107
	if v_u_96 then
		local v108 = 40 / v_u_106
		local v109 = math.ceil(v108)
		v107 = math.clamp(v109, 60, 76) or 0
	else
		v107 = 0
	end
	p_u_84.minTouch = v107
	local v110 = v_u_88.riftBattle
	local v_u_111, v112
	if v110 then
		v_u_111 = nil
		if v110.winter then
			v112 = "winterraid"
		elseif v110.eclipse then
			v112 = "eclipse"
		elseif v110.level == 2 then
			v112 = "abyss"
		else
			v112 = "nightmare"
		end
	else
		v_u_111 = v_u_88.raid
		if v_u_111 then
			v_u_111 = v_u_88.raid.party
		end
		if v_u_88.b and not v_u_88.b.done then
			v112 = v_u_88.b.mode or nil
		else
			v112 = nil
		end
	end
	local function v_u_116() -- name: progress
		-- upvalues: (copy) v_u_88, (copy) v_u_91
		local v113 = v_u_88.riftBattle
		if v113 then
			if v113.winter or v113.eclipse then
				return (v_u_91 and "\224\185\128\224\184\159\224\184\170 " or "PHASE ") .. (v113.phase or 1) .. "/3"
			else
				return (v_u_91 and "\224\184\138\224\184\177\224\185\137\224\184\153 " or "FLOOR ") .. (v113.wave or 1) .. "/20"
			end
		else
			local v114 = v_u_91 and "\224\185\128\224\184\167\224\184\159 " or "WAVE "
			local v115 = v_u_88.b and v_u_88.b.wave or 1
			return v114 .. tostring(v115)
		end
	end
	local v117 = v_u_88.p.best or 0
	local v_u_118 = p_u_84.loot
	v_u_89:SetAttribute("ViewingLoot", v_u_118)
	local function v_u_141(p119, p120, p121, p122, p123, p124, p125, p126, p127, p128, p129) -- name: label
		-- upvalues: (ref) v_u_10, (copy) v_u_91, (ref) v_u_11, (ref) v_u_106, (copy) v_u_96
		local v130 = Instance.new("TextLabel")
		v130.Name = p120
		v130.AutoLocalize = false
		v130.BackgroundTransparency = 1
		v130.Position = v_u_10(p122, p123)
		v130.Size = v_u_10(p124, p125)
		v130.ZIndex = p129 or 8
		local v131 = v_u_91
		if v131 then
			v131 = string.find(p121, "[\224][\184-\185]") ~= nil
		end
		v130.Font = v131 and Enum.Font.BuilderSansBold or Enum.Font.Arcade
		v130.TextColor3 = v_u_11(p127 or "F5F9FF")
		v130.Text = p121
		v130.TextXAlignment = p128 or Enum.TextXAlignment.Left
		v130.TextScaled = true
		v130.TextWrapped = true
		local v132 = (p120 == "Title" or (p120 == "Story" or p120 == "Mode")) and true or p120 == "Label"
		local v133 = Instance.new("UIStroke")
		v133.LineJoinMode = Enum.LineJoinMode.Miter
		v133.Color = v_u_11("050714")
		local v134 = (v132 and (p126 >= 40 and 2.8 or 2.15) or 1.45) * v_u_106 * (v131 and 0.82 or 1)
		v133.Thickness = math.max(1, v134)
		v133.Parent = v130
		local v135 = Instance.new("UITextSizeConstraint")
		local v136 = 8
		local v137 = p126 * v_u_106
		local v138
		if v131 then
			v138 = v_u_96 and 1.38 or 1.21
		else
			v138 = v_u_96 and 1.1 or 1
		end
		local v139 = v137 * v138
		local v140 = math.round(v139)
		v135.MaxTextSize = math.max(v136, v140)
		v135.MinTextSize = 1
		v135.Parent = v130
		v130.Parent = p119
		return v130
	end
	local v_u_142 = Enum.TextXAlignment.Center
	local function v_u_152(p143, p144, p145, p146, p147, p148, p149, p150) -- name: art
		-- upvalues: (ref) v_u_4, (copy) v_u_94, (ref) v_u_11, (ref) v_u_10
		local v151 = Instance.new("ImageLabel")
		v151.Name = "Scenery"
		v151.BorderSizePixel = 0
		v151.Image = v_u_4.Asset(p144, p144 == "story" and (v_u_94 or 1) or 1)
		v151.ImageColor3 = v_u_11(p150 or "FFFFFF")
		v151.ResampleMode = Enum.ResamplerMode.Pixelated
		v151.BackgroundTransparency = 1
		v151.ScaleType = Enum.ScaleType.Crop
		v151.Size = v_u_10(p147, p148)
		v151.Position = v_u_10(p145, p146)
		v151.ZIndex = p149 or 1
		v151.Parent = p143
		return v151
	end
	local function v159(p153, p154, p155, p156, p157) -- name: arrow
		-- upvalues: (ref) v_u_23
		for v158 = -2, 2 do
			v_u_23(p153, "Arrow", p154 + (2 - math.abs(v158)) * p156, p155 + v158 * p156, 2 * p156, p156, p157, 7)
		end
	end
	local function v169(p160, p161, p162, p163, p164, p165, p166) -- name: key
		-- upvalues: (ref) v_u_10, (ref) v_u_11, (ref) v_u_34
		local v167 = Instance.new("Frame")
		v167.Name = p161
		v167.BorderSizePixel = 0
		v167.Position = v_u_10(p162, p163)
		v167.Size = v_u_10(p164, p165)
		v167.BackgroundColor3 = v_u_11("060918")
		v167.BackgroundTransparency = 0
		v167.ZIndex = 8
		v167.Parent = p160
		local v168 = v_u_11(p166)
		v_u_34(v167, p164, p165, p166, v168:Lerp(v_u_11("ffffff"), 0.32):ToHex(), v168:Lerp(v_u_11("060918"), 0.48):ToHex(), 4, 5)
		return v167
	end
	local v_u_170 = Instance.new("Frame")
	v_u_170.Name = "ReferenceBody"
	v_u_170.BorderSizePixel = 0
	v_u_170.Position = v_u_10(0, 0)
	v_u_170.Size = v_u_10(1200, 604)
	v_u_170.BackgroundColor3 = v_u_11("060918")
	v_u_170.BackgroundTransparency = 1
	v_u_170.ZIndex = 2
	v_u_170.Parent = nil
	v_u_170.AnchorPoint = Vector2.new(0.5, 0.5)
	local v171 = UDim2.new
	local v172 = v101 / 2
	v_u_170.Position = v171(0.5, 0, 0.5, (math.floor(v172)))
	local v173 = Instance.new("UIScale")
	v173.Scale = v_u_106
	v173.Parent = v_u_170
	v_u_6.Mount(v_u_170)(v_u_11("387CC4"), v_u_11("1A284A"))
	local v174 = Instance.new("Frame")
	v174.Name = "Header"
	v174.BorderSizePixel = 0
	v174.Position = v_u_10(13, 13)
	v174.Size = v_u_10(1174, 76)
	v174.BackgroundColor3 = v_u_11("121C3A")
	v174.BackgroundTransparency = 0
	v174.ZIndex = 3
	v174.Parent = v_u_170
	local v175 = Instance.new("Frame")
	v175.Name = "HeaderTop"
	v175.BorderSizePixel = 0
	v175.Position = v_u_10(13, 13)
	v175.Size = v_u_10(1174, 71)
	v175.BackgroundColor3 = v_u_11("273F6F")
	v175.BackgroundTransparency = 0
	v175.ZIndex = 4
	v175.Parent = v_u_170
	local v176 = Instance.new("Frame")
	v176.Name = "HeaderRim"
	v176.BorderSizePixel = 0
	v176.Position = v_u_10(13, 13)
	v176.Size = v_u_10(1174, 4)
	v176.BackgroundColor3 = v_u_11("405E95")
	v176.BackgroundTransparency = 0
	v176.ZIndex = 4
	v176.Parent = v_u_170
	local v177 = (v95.X - v_u_106 * 1200) / 2
	local v178
	if (v95.Y + v101 - v_u_106 * 604) / 2 + v_u_106 * 13 < v97.Max.Y then
		local v179 = (v97.Min.X + 7 - v177) / v_u_106
		local v180 = math.ceil(v179)
		v178 = math.max(0, v180) or 0
	else
		v178 = 0
	end
	local v181 = v178 > 29
	local v182 = math.max(29, v178)
	local v183 = v_u_118 and (v_u_91 and "\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "LOOT") or (v_u_91 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\130\224\184\171\224\184\161\224\184\148" or "PLAY")
	local v184 = 297
	local v185 = 666
	if v181 then
		local v186 = (859 - v182) * 0.255
		local v187 = math.floor(v186)
		local v188 = math.clamp(v187, 100, 195)
		v184 = v182 + v188 + 12
		local v189 = (859 - v182) * 0.3
		local v190 = math.floor(v189)
		v185 = 859 - math.clamp(v190, 120, 193)
		if p_u_87 then
			local v191 = v169(v_u_170, "Back", v182, 19, v188, 59, "327BD1")
			v_u_141(v191, "Title", "< " .. v183, 7, 4, v188 - 14, 47, 31, "F5F9FF", v_u_142)
			v_u_79(p_u_84, v191, "NavBack", p_u_87)
		else
			v_u_141(v_u_170, "Title", v183, v182, 13, v188, 67, 41, "F5F9FF", v_u_142)
		end
	else
		if p_u_87 then
			local v192 = v169(v_u_170, "Back", v182, 19, 62, 59, "327BD1")
			v_u_141(v192, "Label", "<", 5, 2, 52, 51, 34, "F5F9FF", v_u_142)
			v_u_79(p_u_84, v192, "NavBack", p_u_87)
		else
			local v193 = v_u_2.Assets.Icons
			local v194 = v_u_3.Icon(v_u_170, v193, 0, v182, 18, 57)
			v194.ZIndex = 6
			v194.ResampleMode = Enum.ResamplerMode.Pixelated
		end
		v_u_141(v_u_170, "Title", v183, v182 + 71, 13, 186, 67, 52, "F5F9FF")
	end
	local v_u_195, v_u_196
	if v_u_2.UD1Studio then
		local v197 = (v185 - v184) * 0.37
		local v198 = math.round(v197)
		local v199 = math.max(86, v198)
		local v200 = math.min(138, v199)
		local v201 = v169(v_u_170, "ScrollModes", v184, 19, v200, 59, "426595")
		if not v_u_118 then
			v_u_7.Bind(v_u_88, v201, "playLower", 18, -10, 8)
		end
		v_u_195 = v_u_141(v201, "Label", v_u_91 and "\224\184\148\224\184\185\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161" or "MORE", 4, 3, v200 - 30, 49, 21, "F5F9FF", v_u_142)
		local v202 = v200 - 30
		local v203 = Instance.new("Frame")
		v203.Name = "Down"
		v203.BorderSizePixel = 0
		v203.Position = v_u_10(v202, 22)
		v203.Size = v_u_10(19, 13)
		v203.BackgroundColor3 = v_u_11("060918")
		v203.BackgroundTransparency = 1
		v203.ZIndex = 8
		v203.Parent = v201
		v_u_196 = v203
		local v204 = Instance.new("Frame")
		v204.Name = "Step"
		v204.BorderSizePixel = 0
		v204.Position = v_u_10(0, 0)
		v204.Size = v_u_10(19, 4)
		v204.BackgroundColor3 = v_u_11("F5F9FF")
		v204.BackgroundTransparency = 0
		v204.ZIndex = 8
		v204.Parent = v_u_196
		local v205 = Instance.new("Frame")
		v205.Name = "Step"
		v205.BorderSizePixel = 0
		v205.Position = v_u_10(3, 4)
		v205.Size = v_u_10(13, 4)
		v205.BackgroundColor3 = v_u_11("F5F9FF")
		v205.BackgroundTransparency = 0
		v205.ZIndex = 8
		v205.Parent = v_u_196
		local v206 = Instance.new("Frame")
		v206.Name = "Step"
		v206.BorderSizePixel = 0
		v206.Position = v_u_10(6, 8)
		v206.Size = v_u_10(7, 4)
		v206.BackgroundColor3 = v_u_11("F5F9FF")
		v206.BackgroundTransparency = 0
		v206.ZIndex = 8
		v206.Parent = v_u_196
		v_u_79(p_u_84, v201, "Play_More", function()
			-- upvalues: (copy) p_u_84, (ref) v_u_9
			local v207 = p_u_84.list
			if v207 and v207.Parent then
				local v208 = v207.AbsoluteCanvasSize.Y - v207.AbsoluteWindowSize.Y
				local v209 = math.max(0, v208)
				v_u_9:Create(v207, TweenInfo.new(0.19, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					["CanvasPosition"] = Vector2.new(0, v207.CanvasPosition.Y >= v209 * 0.5 and 0 or v209)
				}):Play()
			end
		end)
		v184 = v184 + (v200 + 9)
		v181 = true
	else
		v_u_196 = nil
		v_u_195 = nil
	end
	local v210 = v185 - v184 - 10
	local v211 = 859 - v185
	local v212 = v169(v_u_170, "Loot", 872, 19, 221, 59, v_u_118 and "774BB9" or "327BD1")
	local v213 = v_u_2.Assets.Icons
	local v214 = v_u_3.Icon(v212, v213, 6, 12, 6, 42)
	v214.ZIndex = 8
	v214.ResampleMode = Enum.ResamplerMode.Pixelated
	v_u_141(v212, "Label", v_u_118 and (v_u_91 and "\224\184\162\224\185\137\224\184\173\224\184\153\224\184\129\224\184\165\224\184\177\224\184\154" or "BACK") or (v_u_91 and "\224\184\148\224\184\185\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "VIEW LOOT"), 57, 4, 151, 47, 27, "F5F9FF", v_u_142)
	v_u_79(p_u_84, v212, "ViewLoot", function()
		-- upvalues: (copy) p_u_84
		p_u_84.loot = not p_u_84.loot
		p_u_84.redraw("ViewLoot")
	end)
	local v215 = v169(v_u_170, "Close", 1113, 19, 61, 59, "DC3856")
	v_u_141(v215, "Label", "X", 5, 2, 49, 51, 40, "F5F9FF", v_u_142)
	v_u_79(p_u_84, v215, "Close", function()
		-- upvalues: (copy) v_u_88
		v_u_88:Close()
	end)
	p_u_84.wave = nil
	if v_u_111 then
		local v216 = v169(v_u_170, "Manage", v184, 19, v210, 59, "2979C9")
		v_u_141(v216, "Label", v_u_111.mode == "dungeon" and (v_u_91 and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON PARTY") or (v_u_91 and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\128\224\184\163\224\184\148" or "RAID PARTY"), 7, 4, v210 - 14, 47, 27, "F5F9FF", v_u_142)
		v_u_79(p_u_84, v216, "ManageRaidParty", function()
			-- upvalues: (copy) v_u_88
			v_u_88:Raid()
		end)
		local v217 = v169(v_u_170, "Leave", v185, 19, v211, 59, "BD3950")
		v_u_141(v217, "Label", v_u_91 and "\224\184\173\224\184\173\224\184\129\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or (v181 and "LEAVE" or "LEAVE PARTY"), 7, 4, v211 - 14, 47, 25, "F5F9FF", v_u_142)
		v_u_79(p_u_84, v217, "LeaveRaidParty", function()
			-- upvalues: (copy) v_u_88, (copy) v_u_111
			local v218 = v_u_88
			local v219 = v218.riftBattle
			local v220
			if v219 then
				v220 = nil
				if not (v219.winter or v219.eclipse) then
					local _ = v219.level == 2
				end
			else
				v220 = v218.raid
				if v220 then
					v220 = v218.raid.party
				end
				local _ = v218.b and (not v218.b.done and v218.b.mode)
			end
			if v220 and v220.id == v_u_111.id then
				v_u_88:LeaveRaidParty()
			end
		end)
	elseif v112 then
		local v221 = v169(v_u_170, "Resume", v185, 19, v211, 59, "23A471")
		v_u_141(v221, "Label", v_u_91 and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\170\224\184\185\224\185\137" or "RESUME", 6, 4, v211 - 12, 47, 28, "F5F9FF", v_u_142)
		v_u_79(p_u_84, v221, "ReturnToBattle", function()
			-- upvalues: (copy) v_u_88
			v_u_88:Close()
		end)
		local v222 = Instance.new("Frame")
		v222.Name = "Playing"
		v222.BorderSizePixel = 0
		v222.Position = v_u_10(v184, 20)
		v222.Size = v_u_10(v210, 57)
		v222.BackgroundColor3 = v_u_11("060918")
		v222.BackgroundTransparency = 0
		v222.ZIndex = 5
		v222.Parent = v_u_170
		local v223 = v210 - 6
		local v224 = Instance.new("Frame")
		v224.Name = "StatusFace"
		v224.BorderSizePixel = 0
		v224.Position = v_u_10(3, 4)
		v224.Size = v_u_10(v223, 50)
		v224.BackgroundColor3 = v_u_11("124743")
		v224.BackgroundTransparency = 0
		v224.ZIndex = 6
		v224.Parent = v222
		if not v181 then
			local v225 = Instance.new("Frame")
			v225.Name = "Light"
			v225.BorderSizePixel = 0
			v225.Position = v_u_10(19, 21)
			v225.Size = v_u_10(13, 13)
			v225.BackgroundColor3 = v_u_11("58EBAD")
			v225.BackgroundTransparency = 0
			v225.ZIndex = 8
			v225.Parent = v222
		end
		local v_u_226 = v112 == "infinite" and (v_u_91 and "\224\185\132\224\184\161\224\185\136\224\184\170\224\184\180\224\185\137\224\184\153\224\184\170\224\184\184\224\184\148" or "INFINITE")
		if not v_u_226 then
			v_u_226 = (v_u_2.ModeById[v112] or {}).name or v112
			if v_u_91 then
				if v_u_226 == "ABYSS" then
					v_u_226 = "\224\184\171\224\185\137\224\184\167\224\184\135\224\184\165\224\184\182\224\184\129"
				elseif v_u_92 then
					local v227, v228 = pcall(function()
						-- upvalues: (copy) v_u_92, (copy) v_u_89, (copy) v_u_226
						return v_u_92:GetTranslator("th-th"):Translate(v_u_89, v_u_226)
					end)
					if v227 then
						v_u_226 = v228 or v_u_226
					end
				end
			end
		end
		local v229 = v_u_88.riftBattle and (v112 == "winterraid" and (v_u_91 and "\224\185\128\224\184\163\224\184\148\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140" or "WINTER RAID") or v112 == "eclipse" and (v_u_91 and "\224\184\132\224\184\163\224\184\178\224\184\170\224\184\151\224\184\165\224\184\178\224\184\162" or "ECLIPSE") or (v112 == "abyss" and (v_u_91 and "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181" or "ABYSS") or (v_u_91 and "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140" or "NIGHTMARE"))) or v_u_226
		if v210 < 255 then
			v_u_141(v222, "Active", v229, 5, 3, v210 - 10, 25, 23, "A1FFCE", v_u_142)
			p_u_84.wave = v_u_141(v222, "Wave", v_u_116(), 5, 27, v210 - 10, 25, 22, "F5F9FF", v_u_142)
		else
			local v230 = v210 * 0.55
			local v231 = math.round(v230)
			local v232 = v181 and 8 or 39
			v_u_141(v222, "Active", v229, v232, 3, v231 - v232 - 4, 49, 26, "A1FFCE", v_u_142)
			local v233 = Instance.new("Frame")
			v233.Name = "Divider"
			v233.BorderSizePixel = 0
			v233.Position = v_u_10(v231, 14)
			v233.Size = v_u_10(3, 28)
			v233.BackgroundColor3 = v_u_11("528E92")
			v233.BackgroundTransparency = 0
			v233.ZIndex = 8
			v233.Parent = v222
			p_u_84.wave = v_u_141(v222, "Wave", v_u_116(), v231 + 7, 3, v210 - v231 - 13, 49, 25, "F5F9FF", v_u_142)
		end
	else
		v_u_141(v_u_170, "Hint", v_u_118 and (v_u_91 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\130\224\184\171\224\184\161\224\184\148\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\148\224\184\185\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "SELECT A REWARD LIST") or (v_u_91 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\130\224\184\171\224\184\161\224\184\148\224\184\151\224\184\181\224\185\136\224\184\149\224\185\137\224\184\173\224\184\135\224\184\129\224\184\178\224\184\163\224\185\128\224\184\165\224\185\136\224\184\153" or "CHOOSE YOUR NEXT BATTLE"), v184, 20, 859 - v184, 57, 25, "BBDBFF", v_u_142)
	end
	local v234 = Instance.new("Frame")
	v234.Name = "Story"
	v234.BorderSizePixel = 0
	v234.Position = v_u_10(22, 100)
	v234.Size = v_u_10(1156, 122)
	v234.BackgroundColor3 = v_u_11("060918")
	v234.BackgroundTransparency = 0
	v234.ZIndex = 6
	v234.Parent = v_u_170
	local v235 = Instance.new("Frame")
	v235.Name = "Depth"
	v235.BorderSizePixel = 0
	v235.Position = v_u_10(4, 4)
	v235.Size = v_u_10(1148, 114)
	v235.BackgroundColor3 = v_u_11("211B3D")
	v235.BackgroundTransparency = 0
	v235.ZIndex = 1
	v235.Parent = v234
	local v236 = Instance.new("Frame")
	v236.Name = "Light"
	v236.BorderSizePixel = 0
	v236.Position = v_u_10(4, 4)
	v236.Size = v_u_10(1143, 108)
	v236.BackgroundColor3 = v_u_11("675E95")
	v236.BackgroundTransparency = 0
	v236.ZIndex = 2
	v236.Parent = v234
	local v237 = Instance.new("Frame")
	v237.Name = "Surface"
	v237.BorderSizePixel = 0
	v237.Position = v_u_10(9, 9)
	v237.Size = v_u_10(1138, 103)
	v237.BackgroundColor3 = v_u_11("34315C")
	v237.BackgroundTransparency = 0
	v237.ZIndex = 3
	v237.Parent = v234
	v_u_152(v_u_48(v234, "Gates", 14, 13, 481, 96, "534F80"), "story", 0, -21, 475, 221, 1)
	v_u_141(v234, "Story", v_u_91 and "\224\185\128\224\184\153\224\184\183\224\185\137\224\184\173\224\185\128\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135" or "STORY", 521, 12, v_u_91 and 171 or 145, 48, 40, "F5F9FF")
	local v238 = Instance.new("Frame")
	v238.Name = "Tag"
	v238.BorderSizePixel = 0
	v238.Position = v_u_10(v_u_91 and 706 or 685, 18)
	v238.Size = v_u_10(112, 34)
	v238.BackgroundColor3 = v_u_11("165644")
	v238.BackgroundTransparency = 0
	v238.ZIndex = 7
	v238.Parent = v234
	local v239 = Instance.new("Frame")
	v239.Name = "Top"
	v239.BorderSizePixel = 0
	v239.Position = v_u_10(0, 0)
	v239.Size = v_u_10(112, 3)
	v239.BackgroundColor3 = v_u_11("35806A")
	v239.BackgroundTransparency = 0
	v239.ZIndex = 1
	v239.Parent = v238
	local v240 = Instance.new("Frame")
	v240.Name = "Bottom"
	v240.BorderSizePixel = 0
	v240.Position = v_u_10(0, 31)
	v240.Size = v_u_10(112, 3)
	v240.BackgroundColor3 = v_u_11("102C35")
	v240.BackgroundTransparency = 0
	v240.ZIndex = 1
	v240.Parent = v238
	local v241 = v_u_141
	local v242 = "Normal"
	local v_u_243 = v_u_2.Difficulties[p_u_85].name
	if v_u_91 then
		if v_u_243 == "ABYSS" then
			v_u_243 = "\224\184\171\224\185\137\224\184\167\224\184\135\224\184\165\224\184\182\224\184\129"
		elseif v_u_92 then
			local v244, v245 = pcall(function()
				-- upvalues: (copy) v_u_92, (copy) v_u_89, (copy) v_u_243
				return v_u_92:GetTranslator("th-th"):Translate(v_u_89, v_u_243)
			end)
			if v244 then
				v_u_243 = v245 or v_u_243
			end
		end
	end
	v241(v238, v242, v_u_243, 2, 1, 108, 32, 24, "94FFD2", v_u_142)
	v_u_141(v234, "Stage", v_u_2.StoryCode(p_u_86), 521, 61, 77, 39, 29, "79DEFF")
	local v246 = Instance.new("Frame")
	v246.Name = "Rule"
	v246.BorderSizePixel = 0
	v246.Position = v_u_10(602, 68)
	v246.Size = v_u_10(3, 25)
	v246.BackgroundColor3 = v_u_11("7D7FA1")
	v246.BackgroundTransparency = 0
	v246.ZIndex = 8
	v246.Parent = v234
	local v247 = v_u_141
	local v248 = "Name"
	local v_u_249 = v_u_2.Chapters[v_u_94]
	if v_u_91 then
		if v_u_249 == "ABYSS" then
			v_u_249 = "\224\184\171\224\185\137\224\184\167\224\184\135\224\184\165\224\184\182\224\184\129"
		elseif v_u_92 then
			local v250, v251 = pcall(function()
				-- upvalues: (copy) v_u_92, (copy) v_u_89, (copy) v_u_249
				return v_u_92:GetTranslator("th-th"):Translate(v_u_89, v_u_249)
			end)
			if v250 then
				v_u_249 = v251 or v_u_249
			end
		end
	end
	v247(v234, v248, v_u_249, 617, 61, 235, 39, 29, "F5F9FF")
	local v252 = v169(v234, "Continue", 867, 23, 264, 76, "ED7E22")
	v_u_141(v252, "Label", v_u_118 and (v_u_91 and "\224\184\148\224\184\185\224\184\148\224\185\136\224\184\178\224\184\153" or "STAGES") or (v_u_91 and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\149\224\185\136\224\184\173" or "CONTINUE"), 13, 4, 198, 65, 34, "F5F9FF", v_u_142)
	v159(v252, 217, 34, 5, "F5F9FF")
	v_u_79(p_u_84, v234, "Play_story", function()
		-- upvalues: (copy) v_u_88, (copy) p_u_85, (copy) v_u_94, (copy) p_u_86
		v_u_88:Story(p_u_85, v_u_94, p_u_86)
	end, true)
	p_u_84.best = nil
	p_u_84.rush = nil
	local v_u_253 = {
		{
			"infinite",
			"INFINITE",
			"\224\185\132\224\184\161\224\185\136\224\184\170\224\184\180\224\185\137\224\184\153\224\184\170\224\184\184\224\184\148",
			"BEST WAVE " .. v117,
			"\224\184\170\224\184\150\224\184\180\224\184\149\224\184\180 " .. v117 .. " \224\185\128\224\184\167\224\184\159",
			"70FFD1"
		},
		{
			"raid",
			"RAIDS",
			"\224\185\128\224\184\163\224\184\148",
			"SOLO / PARTY",
			"\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167 / \224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137",
			"D3B3FF"
		},
		{
			"dungeon",
			"DUNGEON",
			"\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153",
			v_u_2.UD1Studio and "4 TIERS / 20 FLOORS" or "20 FLOORS",
			v_u_2.UD1Studio and "4 \224\184\163\224\184\176\224\184\148\224\184\177\224\184\154 / 20 \224\184\138\224\184\177\224\185\137\224\184\153" or "20 \224\184\138\224\184\177\224\185\137\224\184\153",
			"95CEFF"
		},
		{
			"rush",
			"BOSS RUSH",
			"\224\184\154\224\184\173\224\184\170\224\184\163\224\184\177\224\184\138",
			"10 BOSSES",
			"10 \224\184\154\224\184\173\224\184\170",
			"FFBB76"
		},
		{
			"element",
			"ELEMENTAL",
			"\224\184\154\224\184\173\224\184\170\224\184\152\224\184\178\224\184\149\224\184\184",
			"5 ELEMENTS",
			"5 \224\184\152\224\184\178\224\184\149\224\184\184",
			"87DEFF"
		},
		{
			"world",
			"WORLD BOSS",
			"\224\184\154\224\184\173\224\184\170\224\185\130\224\184\165\224\184\129",
			"60 SECONDS",
			"60 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181",
			"FF8FA7"
		},
		{
			"guild",
			"GUILD BOSS",
			"\224\184\154\224\184\173\224\184\170\224\184\129\224\184\180\224\184\165\224\184\148\224\185\140",
			"3 TRIES / DAY",
			"\224\184\167\224\184\177\224\184\153\224\184\165\224\184\176 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135",
			"94C8FF"
		},
		{
			"arena",
			"ARENA",
			"\224\184\173\224\184\178\224\184\163\224\184\181\224\184\153\224\184\178",
			"W +10 / L +2",
			"\224\184\138\224\184\153\224\184\176 +10 \224\185\129\224\184\158\224\185\137 +2",
			"FFADCF"
		},
		{
			"duel",
			"DUELS",
			"\224\184\148\224\184\167\224\184\165\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153",
			"PVP / NO LOOT",
			"\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155",
			"DFBCFF"
		},
		{
			"dummy",
			"DPS DUMMY",
			"\224\184\171\224\184\184\224\185\136\224\184\153\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154",
			"TEST DAMAGE",
			"\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136",
			"88DDE8"
		}
	}
	local v_u_254
	if v_u_2.UD1Studio then
		for v255, v256 in ipairs({
			{
				"eclipse",
				"ECLIPSE",
				"\224\184\132\224\184\163\224\184\178\224\184\170\224\184\151\224\184\165\224\184\178\224\184\162",
				"BOSS / 3 SEALS",
				"\224\184\154\224\184\173\224\184\170 / 3 \224\184\156\224\184\153\224\184\182\224\184\129",
				"FFD783",
				3,
				5
			},
			{
				"train",
				"CHRISTMAS",
				"\224\184\132\224\184\163\224\184\180\224\184\170\224\184\149\224\185\140\224\184\161\224\184\178\224\184\170",
				"LAST TRAIN",
				"\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181\224\184\163\224\184\150\224\185\132\224\184\159",
				"91FFE0",
				4
			},
			{
				"winterraid",
				"WINTER RAID",
				"\224\185\128\224\184\163\224\184\148\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140",
				"1\226\128\1474 PLAYERS",
				"\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153 1\226\128\1474 \224\184\132\224\184\153",
				"FFD594",
				5
			}
		}) do
			local v257 = 5 + v255
			table.insert(v_u_253, v257, v256)
		end
		v_u_254 = Instance.new("ScrollingFrame")
		v_u_254.Name = "Modes"
		v_u_254.Position = v_u_10(10, 228)
		v_u_254.Size = v_u_10(1180, 364)
		v_u_254.BackgroundTransparency = 1
		v_u_254.BorderSizePixel = 0
		v_u_254.ZIndex = 5
		v_u_254.CanvasSize = v_u_10(0, 546)
		v_u_254.ScrollingDirection = Enum.ScrollingDirection.Y
		v_u_254.ScrollBarThickness = 7
		v_u_254.ScrollBarImageColor3 = v_u_11("87B8F8")
		v_u_254.ElasticBehavior = Enum.ElasticBehavior.Never
		v_u_254.Active = true
		v_u_254.Parent = v_u_170
		p_u_84.list = v_u_254
		local function v260() -- name: mark
			-- upvalues: (ref) v_u_254, (copy) p_u_84, (ref) v_u_195, (copy) v_u_91, (ref) v_u_196
			local v258 = v_u_254.CanvasPosition.Y
			p_u_84.offset = v258
			local v259 = (v_u_254.AbsoluteCanvasSize.Y - v_u_254.AbsoluteWindowSize.Y) * 0.5 <= v258
			v_u_195.Text = v259 and (v_u_91 and "\224\184\148\224\185\137\224\184\178\224\184\153\224\184\154\224\184\153" or "TOP") or (v_u_91 and "\224\184\148\224\184\185\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161" or "MORE")
			v_u_196.Rotation = v259 and 180 or 0
		end
		v_u_254:GetPropertyChangedSignal("CanvasPosition"):Connect(v260)
		task.defer(function()
			-- upvalues: (ref) v_u_254, (copy) p_u_84, (ref) v_u_195, (copy) v_u_91, (ref) v_u_196
			if v_u_254.Parent then
				v_u_254.CanvasPosition = Vector2.new(0, p_u_84.offset or 0)
				local v261 = v_u_254.CanvasPosition.Y
				p_u_84.offset = v261
				local v262 = (v_u_254.AbsoluteCanvasSize.Y - v_u_254.AbsoluteWindowSize.Y) * 0.5 <= v261
				v_u_195.Text = v262 and (v_u_91 and "\224\184\148\224\185\137\224\184\178\224\184\153\224\184\154\224\184\153" or "TOP") or (v_u_91 and "\224\184\148\224\184\185\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161" or "MORE")
				v_u_196.Rotation = v262 and 180 or 0
			end
		end)
	else
		v_u_254 = v_u_170
	end
	local function v_u_265(p263) -- name: visit
		-- upvalues: (copy) v_u_88, (ref) v_u_12, (copy) p_u_85, (copy) p_u_86, (copy) p_u_87, (ref) v_u_1, (copy) v_u_118
		function v_u_88.riftHome()
			-- upvalues: (ref) v_u_12, (ref) v_u_88, (ref) p_u_85, (ref) p_u_86, (ref) p_u_87
			v_u_12.Open(v_u_88, p_u_85, p_u_86, p_u_87, false)
		end
		if p263 == 3 then
			local v264 = require(v_u_1.UD1TrialMenu)
			if v_u_118 then
				v264.Shop(v_u_88, 3)
			else
				v264.Open(v_u_88, 3)
			end
		else
			require(v_u_1.WinterMenu).Open(v_u_88, v_u_118 and 3 or (p263 == 5 and 2 or 1))
			return
		end
	end
	local function v296() -- name: tiles
		-- upvalues: (copy) v_u_253, (copy) v_u_88, (copy) v_u_89, (copy) p_u_84, (copy) v_u_170, (ref) v_u_254, (ref) v_u_10, (ref) v_u_11, (ref) v_u_12, (ref) v_u_1, (ref) v_u_2, (copy) v_u_152, (copy) v_u_141, (copy) v_u_91, (copy) v_u_96, (copy) v_u_142, (copy) v_u_118, (ref) v_u_7, (ref) v_u_79, (copy) v_u_265, (copy) p_u_85, (copy) p_u_86, (copy) p_u_87, (ref) v_u_83
		for v266, v_u_267 in ipairs(v_u_253) do
			if v266 % 2 == 1 then
				task.wait()
				if v_u_88.overlay ~= v_u_89 or (p_u_84.frame ~= v_u_170 or not v_u_170.Parent) then
					return
				end
			end
			local v268 = 22 + (v266 - 1) % 5 * 234
			local v269 = #v_u_253 % 5
			if #v_u_253 - v269 < v266 then
				v268 = v268 + (5 - v269) * 117
			end
			local v270 = (v266 - 1) / 5
			local v271 = math.floor(v270) * 182 + 235
			local v_u_272, v273, v274, v275, v276, v277 = table.unpack(v_u_267)
			local v278 = v_u_254
			local v279 = v268 - (v_u_254 == v_u_170 and 0 or 10)
			local v280 = v271 - (v_u_254 == v_u_170 and 0 or 228)
			local v281 = Instance.new("Frame")
			v281.Name = v_u_272
			v281.BorderSizePixel = 0
			v281.Position = v_u_10(v279, v280)
			v281.Size = v_u_10(220, 167)
			v281.BackgroundColor3 = v_u_11("060918")
			v281.BackgroundTransparency = 0
			v281.ZIndex = 5
			v281.Parent = v278
			local v282 = v_u_12.CardSurface(v281, v_u_272, 220, 167, 77)
			local v283 = ({
				["infinite"] = 10,
				["raid"] = 8,
				["rush"] = 15,
				["element"] = 8,
				["world"] = 11,
				["guild"] = 7,
				["arena"] = 5,
				["duel"] = 11,
				["dummy"] = 7,
				["dungeon"] = 8
			})[v_u_272]
			if v_u_267[8] then
				local v284 = require(v_u_1.UD1InventoryArt).draw(v282, "Stage", v_u_267[8], 0, 0, 188, "stages")
				v284.Size = v_u_10(188, 68)
				v284.ScaleType = Enum.ScaleType.Crop
			elseif v_u_267[7] then
				local v285 = Instance.new("ImageLabel")
				v285.BackgroundTransparency = 1
				v285.Image = v_u_2.Winter.sheets[1]
				v285.Name = "Station"
				v285.Size = v_u_10(188, 68)
				v285.ScaleType = Enum.ScaleType.Crop
				v285.ZIndex = v282.ZIndex + 1
				v285.Parent = v282
				if v_u_267[7] == 5 then
					v_u_2.Winter.art(v282, "Jong", 2, 4, 51, -3, 86, 76).ZIndex = v285.ZIndex + 1
				end
			else
				v_u_152(v282, v_u_272, 0, v283 - 20, 188, 111, 1)
			end
			local v286 = v_u_141
			local v287 = "Mode"
			if v_u_91 then
				v273 = v274 or v273
			end
			v286(v281, v287, v273, 12, 88, 196, 38, v_u_96 and 33 or 30, "F5F9FF", v_u_142)
			if v_u_267[7] then
				local v288 = v_u_141
				local v289 = "Summary"
				local v290 = v_u_118 and (v_u_267[7] <= 3 and (v_u_91 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129" or "RIFT SHOP") or (v_u_91 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161" or "EVENT SHOP"))
				if v290 then
					v275 = v290
				elseif v_u_91 then
					v275 = v276 or v275
				end
				v288(v281, v289, v275, 8, 123, 204, 31, v_u_96 and 24 or 21, v277, v_u_142)
				if v_u_267[7] == 3 then
					v_u_7.Bind(v_u_88, v281, "riftShop", 24, -9, 8)
				elseif v_u_267[7] == 4 then
					v_u_7.Bind(v_u_88, v281, "winterLocker", 24, -9, 8)
				end
				v_u_79(p_u_84, v281, "Play_" .. v_u_272, function()
					-- upvalues: (ref) v_u_265, (copy) v_u_267
					v_u_265(v_u_267[7])
				end, true)
			elseif v_u_118 then
				local v291
				if v_u_272 == "duel" then
					v291 = false
				else
					v291 = v_u_272 ~= "dummy"
				end
				v_u_141(v281, "Summary", v_u_272 == "arena" and (v_u_91 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\173\224\184\178\224\184\163\224\184\181\224\184\153\224\184\178" or "ARENA SHOP") or (v291 and (v_u_91 and "\224\184\148\224\184\185\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "VIEW LOOT") or (v_u_91 and "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "NO LOOT")), 14, 123, 192, 31, v_u_96 and 24 or 21, v291 and v277 and v277 or "C4CADD", v_u_142)
				if v291 then
					v_u_79(p_u_84, v281, v_u_272 == "arena" and "ArenaStore" or "Loot_" .. v_u_272, function()
						-- upvalues: (copy) v_u_272, (ref) v_u_88, (ref) v_u_1, (ref) v_u_12, (ref) p_u_85, (ref) p_u_86, (ref) p_u_87
						if v_u_272 == "arena" then
							v_u_88:ArenaShop()
						else
							require(v_u_1.ModeLoot).Open(v_u_88, v_u_272, function()
								-- upvalues: (ref) v_u_88, (ref) v_u_12, (ref) p_u_85, (ref) p_u_86, (ref) p_u_87
								if v_u_88.p then
									v_u_12.Open(v_u_88, p_u_85, p_u_86, p_u_87, true)
								end
							end)
						end
					end, true)
				else
					local v292 = Instance.new("Frame")
					v292.Name = "Disabled"
					v292.BorderSizePixel = 0
					v292.Position = v_u_10(4, 4)
					v292.Size = v_u_10(212, 159)
					v292.BackgroundColor3 = v_u_11("060918")
					v292.BackgroundTransparency = 0.53
					v292.ZIndex = 7
					v292.Parent = v281
				end
			else
				local v293 = v_u_141
				local v294 = "Summary"
				if v_u_91 then
					v275 = v276 or v275
				end
				local v295 = v293(v281, v294, v275, 14, 123, 192, 31, v_u_96 and 24 or 21, v277, v_u_142)
				if v_u_272 == "infinite" then
					p_u_84.best = v295
				end
				if v_u_272 == "rush" then
					p_u_84.rush = v295
				end
				if v_u_272 == "guild" or v_u_272 == "duel" then
					v_u_7.Bind(v_u_88, v281, v_u_272 == "duel" and "duelInvite" or "guildBoss", 24, -9, 8)
				end
				v_u_79(p_u_84, v281, "Play_" .. v_u_272, function()
					-- upvalues: (ref) v_u_83, (ref) v_u_88, (ref) v_u_89, (copy) v_u_272
					v_u_83(v_u_88, v_u_89, v_u_272)
				end, true)
			end
		end
		p_u_84.refresh()
	end
	function p_u_84.refresh()
		-- upvalues: (copy) p_u_84, (copy) v_u_116, (copy) v_u_88, (copy) v_u_91
		if p_u_84.wave then
			p_u_84.wave.Text = v_u_116()
		end
		if p_u_84.best then
			local v297 = v_u_88.p.best or 0
			local v298 = p_u_84.best
			local v299 = "BEST WAVE " .. v297
			local v300 = "\224\184\170\224\184\150\224\184\180\224\184\149\224\184\180 " .. v297 .. " \224\185\128\224\184\167\224\184\159"
			if v_u_91 then
				v299 = v300 or v299
			end
			v298.Text = v299
		end
		if p_u_84.rush then
			local v301 = ((v_u_88.p.rushReady or 0) - os.time()) / 60
			local v302 = math.ceil(v301)
			local v303 = p_u_84.rush
			local v304
			if v302 > 0 then
				v304 = "LOOT IN " .. v302 .. " MIN"
				local v305 = "\224\184\163\224\184\173\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165 " .. v302 .. " \224\184\153\224\184\178\224\184\151\224\184\181"
				if v_u_91 then
					v304 = v305 or v304
				end
				if v304 then
					v303.Text = v304
				else
					v304 = v_u_91 and "10 \224\184\154\224\184\173\224\184\170" or "10 BOSSES"
					v303.Text = v304
				end
			else
				v304 = v_u_91 and "10 \224\184\154\224\184\173\224\184\170" or "10 BOSSES"
				v303.Text = v304
			end
		end
	end
	p_u_84.frame = v_u_170
	v_u_170.Parent = v_u_89
	task.spawn(v296)
end
function v_u_12.Open(p_u_307, p_u_308, p_u_309, p_u_310, p311) -- name: Open
	-- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_8, (copy) v_u_306, (copy) v_u_9
	local v_u_312 = p_u_307.gui
	local v313 = p_u_307.modalPage ~= "modes"
	p_u_307:Close(true)
	local v_u_314 = Instance.new("Frame")
	v_u_314.Name = "ModalOverlay"
	v_u_314.BorderSizePixel = 0
	v_u_314.Position = v_u_10(0, 0)
	v_u_314.Size = v_u_10(1, 1)
	v_u_314.BackgroundColor3 = v_u_11("020717")
	v_u_314.BackgroundTransparency = 0.18
	v_u_314.ZIndex = 100
	v_u_314.Parent = v_u_312
	v_u_314.Size = UDim2.fromScale(1, 1)
	v_u_314.Active = true
	v_u_314:SetAttribute("NativeCoordinates", true)
	v_u_314:SetAttribute("PlayVersion", 537)
	p_u_307.overlay = v_u_314
	p_u_307.modalPage = "modes"
	local v_u_315 = {
		["client"] = p_u_307,
		["overlay"] = v_u_314,
		["loot"] = p311 == true
	}
	local function v_u_337() -- name: metrics
		-- upvalues: (copy) v_u_312, (ref) v_u_8, (copy) p_u_307, (copy) v_u_315
		local v316 = v_u_312.AbsoluteSize
		local v317 = v_u_8.TopbarInset
		local v318 = p_u_307
		local v319 = v318.riftBattle
		local v320, v321
		if v319 then
			v320 = nil
			if v319.winter then
				v321 = "winterraid"
			elseif v319.eclipse then
				v321 = "eclipse"
			elseif v319.level == 2 then
				v321 = "abyss"
			else
				v321 = "nightmare"
			end
		else
			v320 = v318.raid
			if v320 then
				v320 = v318.raid.party
			end
			if v318.b and not v318.b.done then
				v321 = v318.b.mode or nil
			else
				v321 = nil
			end
		end
		local v322 = table.concat
		local v323 = {}
		local v324 = v316.X
		local v325 = v316.Y
		local v326 = v317.Min.X
		local v327 = v317.Max.Y
		local v328 = v_u_312
		local v329 = tostring(v328:GetAttribute("ThaiText"))
		local v330 = v_u_315.loot
		local v331 = tostring(v330)
		local v332 = tostring(v321)
		local v333 = v320 ~= nil
		local v334 = tostring(v333)
		local v335
		if v320 then
			v335 = v320.mode
		else
			v335 = v320
		end
		local v336 = tostring(v335)
		if v320 then
			v320 = v320.id
		end
		__set_list(v323, 1, {v324, v325, v326, v327, v329, v331, v332, v334, v336, (tostring(v320))})
		return v322(v323, "/")
	end
	local v_u_338 = nil
	local function v_u_345(p339) -- name: reflow
		-- upvalues: (copy) p_u_307, (copy) v_u_314, (copy) v_u_315, (copy) v_u_337, (ref) v_u_338, (ref) v_u_8, (ref) v_u_306, (copy) p_u_308, (copy) p_u_309, (copy) p_u_310
		local v340
		if p_u_307.overlay == v_u_314 then
			v340 = v_u_314.Parent ~= nil
		else
			v340 = false
		end
		if v340 and (not v_u_315.pending and p_u_307.p) then
			local v341 = v_u_337()
			if v_u_338 ~= v341 then
				local v342 = v_u_8.SelectedObject
				local v343 = v342 and v342:IsDescendantOf(v_u_314)
				if v343 then
					v343 = p339 or v342.Name
				end
				if v_u_315.frame then
					v_u_315.frame:Destroy()
				end
				v_u_306(v_u_315, p_u_308, p_u_309, p_u_310)
				v_u_338 = v341
				if v343 then
					local v344 = v_u_314:FindFirstChild(v343, true)
					if not (v344 and v344:IsA("GuiButton")) then
						v344 = v_u_314:FindFirstChild("ViewLoot", true)
					end
					if v344 then
						v_u_8.SelectedObject = v344
					end
				end
			end
			v_u_315.refresh()
		end
	end
	v_u_315.redraw = v_u_345
	p_u_307.nativeReflow = v_u_345
	v_u_345()
	if v313 then
		if p_u_307.audio then
			p_u_307.audio:Play("open")
		end
		if not v_u_8.ReducedMotionEnabled then
			v_u_314.BackgroundTransparency = 1
			v_u_9:Create(v_u_314, TweenInfo.new(0.13), {
				["BackgroundTransparency"] = 0.18
			}):Play()
		end
	end
	local function v_u_347() -- name: tickView
		-- upvalues: (copy) p_u_307, (copy) v_u_314, (copy) v_u_345, (copy) v_u_347
		local v346
		if p_u_307.overlay == v_u_314 then
			v346 = v_u_314.Parent ~= nil
		else
			v346 = false
		end
		if v346 then
			v_u_345()
			task.delay(1, v_u_347)
		end
	end
	task.delay(1, v_u_347)
end
return v_u_12
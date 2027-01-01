-- Path : ReplicatedStorage.ManhwaPixel.SocialMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v5 = {}
local v_u_6 = v_u_3.Text
local v_u_7 = v_u_3.Button
local v_u_8 = v_u_3.Panel
local v_u_9 = {
	{
		"dealt",
		"DAMAGE DEALT",
		"ATK",
		v_u_4.red
	},
	{
		"taken",
		"DAMAGE TAKEN",
		"DEFENSE",
		v_u_4.blue
	},
	{
		"healed",
		"HEALING DONE",
		"HP",
		v_u_4.green
	}
}
local function v_u_73(p10, p11, p12, p13, p14, p15, p16) -- name: vipPortrait
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_2
	local v17 = v_u_3.Frame(p10, "VipRubyCrown", p13, p14, p15, p15)
	local v18 = p15 * 0.172
	local v19 = math.floor(v18)
	local v20 = p15 * 0.654
	local v21 = math.floor(v20)
	local v22 = v_u_3.Frame
	local v23 = p15 * 0.193
	local v24 = v22(v17, "PortraitMask", v19, math.floor(v23), v21, v21)
	v24.ClipsDescendants = true
	if p11 and v_u_1.Heroes[p11] then
		v_u_2.Portrait(v24, p11, 0, 0, v21, p12, 0.62, nil, p16)
	else
		v_u_2.Icon(v24, v_u_1.Assets.Glyphs, 3, 0, 0, v21)
	end
	local v_u_25 = Instance.new("ImageLabel")
	v_u_25.Name = "RubyCrown"
	v_u_25.BackgroundTransparency = 1
	v_u_25.Size = UDim2.fromScale(1, 1)
	v_u_25.Image = "rbxassetid://132219900769753"
	v_u_25.ZIndex = v24.ZIndex + 3
	v_u_25.Parent = v17
	local v_u_26 = p15 > 100
	local v_u_27 = Color3.fromRGB(255, 182, 25)
	local v_u_28 = Color3.fromRGB(255, 255, 222)
	local v_u_29 = v_u_3.Frame(v17, "CrownGlint", 0, 0, p15, p15)
	v_u_29.ZIndex = v_u_25.ZIndex + 1
	local function v_u_39(p30, p31, p32, p33, p34, p35, p36, p37) -- name: block
		-- upvalues: (copy) v_u_29
		local v38 = Instance.new("Frame")
		v38.Name = p31
		v38.AnchorPoint = Vector2.new(0.5, 0.5)
		v38.Position = UDim2.fromScale(p32, p33)
		v38.Size = UDim2.fromScale(p34, p35)
		v38.BorderSizePixel = 0
		v38.BackgroundColor3 = p36
		v38.ZIndex = v_u_29.ZIndex + p37
		v38.Parent = p30
		return v38
	end
	local v_u_40 = {}
	local function v48(p41, p42, p43, p44) -- name: star
		-- upvalues: (ref) v_u_3, (copy) v_u_29, (copy) v_u_39, (copy) v_u_27, (copy) v_u_28, (copy) v_u_40
		local v45 = v_u_3.Frame(v_u_29, "Facet", 0, 0, 1, 1)
		v45.AnchorPoint = Vector2.new(0.5, 0.5)
		v45.Position = UDim2.fromScale(p41, p42)
		v45.Size = UDim2.fromScale(p43, p43)
		v45.ZIndex = v_u_29.ZIndex + 1
		v_u_39(v45, "Aura", 0.5, 0.5, 0.47, 0.47, v_u_27, 1).Rotation = 45
		v_u_39(v45, "Vertical", 0.5, 0.5, 0.17, 1.18, v_u_27, 2)
		v_u_39(v45, "Horizontal", 0.5, 0.5, 1, 0.17, v_u_27, 2)
		v_u_39(v45, "Heart", 0.5, 0.5, 0.36, 0.36, v_u_28, 3).Rotation = 45
		v_u_39(v45, "Ray", 0.5, 0.5, 0.095, 1, v_u_28, 3)
		v_u_39(v45, "Ray", 0.5, 0.5, 0.84, 0.095, v_u_28, 3)
		local v46 = Instance.new("UIScale")
		v46.Scale = 0
		v46.Parent = v45
		local v47 = v_u_40
		table.insert(v47, { v46, p44 })
	end
	local v_u_49 = {}
	local function v60(p50, p51, p52, p53, p54, p55) -- name: rail
		-- upvalues: (copy) v_u_39, (copy) v_u_29, (copy) v_u_28, (copy) v_u_49
		local v56 = v_u_39(v_u_29, "RimLight", p50, p51, p52, p53, v_u_28, 0)
		local v57 = Instance.new("UIGradient")
		v57.Rotation = p54
		v57.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.28, 1),
			NumberSequenceKeypoint.new(0.46, 0.25),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(0.54, 0.25),
			NumberSequenceKeypoint.new(0.72, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
		v57.Parent = v56
		local v58 = v_u_49
		local v59 = { v57, p55, p54 == 0 and Vector2.xAxis or Vector2.yAxis }
		table.insert(v58, v59)
	end
	if v_u_26 then
		v60(0.49, 0.187, 0.71, 0.012, 0, 0.05)
		v60(0.111, 0.493, 0.014, 0.49, 90, 0.04)
		v60(0.868, 0.493, 0.014, 0.49, 90, 0.49)
		v48(0.116, 0.197, 0.125, 0.08)
		v48(0.49, 0.119, 0.18, 0.31)
		v48(0.86, 0.197, 0.125, 0.53)
		v48(0.15, 0.825, 0.105, 0.46)
		v48(0.827, 0.825, 0.136, 0.82)
	else
		v48(0.49, 0.119, 0.235, 0.31)
	end
	local v61 = Instance.new("NumberValue")
	v61.Name = "LightPhase"
	v61.Parent = v_u_29
	local function v71(p62) -- name: animate
		-- upvalues: (copy) v_u_29, (copy) v_u_25, (copy) v_u_40, (copy) v_u_26, (copy) v_u_49
		v_u_29.Visible = v_u_25.IsLoaded
		if v_u_29.Visible then
			for _, v63 in ipairs(v_u_40) do
				local v64 = p62 - v63[2]
				local v65 = 1 - math.abs(v64) / (v_u_26 and 0.143 or 0.22)
				local v66 = math.clamp(v65, 0, 1)
				v63[1].Scale = v66 * v66 * (3 - v66 * 2)
			end
			for _, v67 in ipairs(v_u_49) do
				local v68 = v67[1]
				local v69 = v67[3]
				local v70 = ((p62 - v67[2]) / (v67[2] == 0.05 and 0.52 or 0.4) - 0.5) * 1.48
				v68.Offset = v69 * math.clamp(v70, -0.76, 0.76)
			end
		end
	end
	v61.Changed:Connect(v71)
	v71(0)
	local v_u_72 = game:GetService("TweenService"):Create(v61, TweenInfo.new(v_u_26 and 2.15 or 2.8, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, 0.38), {
		["Value"] = 1
	})
	v_u_29.Destroying:Once(function()
		-- upvalues: (copy) v_u_72
		v_u_72:Cancel()
		v_u_72:Destroy()
	end)
	v_u_72:Play()
	return v17
end
local function v_u_116(p74, p75, p76, p77, p78, p79, p80, p81, p82, p83) -- name: portrait
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_73, (copy) v_u_3, (copy) v_u_4
	if v_u_1.HunterLooks[p75] then
		return v_u_2.SkinFrame(p74, p75, p80, p81, p82, p77, p79, {
			["key"] = p76,
			["look"] = p78
		})
	elseif p75 == "vip" and p79 then
		return v_u_73(p74, p76, p77, p80, p81, p82, p78)
	else
		local v84 = v_u_3.Frame(p74, "Profile_" .. p75, p80, p81, p82, p82)
		local v85 = p82 * 0.06
		local v86 = math.floor(v85)
		if p75 == "crypt" or p75 == "orbits" then
			local v87 = p75 == "orbits"
			local v88 = p82 * 0.026 + 0.5
			local v89 = math.floor(v88)
			local v90 = math.max(2, v89)
			local v91 = Color3.fromHex(v87 and "ffe489" or "adc6ff")
			local v92 = Color3.fromHex(v87 and "d06729" or "6634a2")
			v86 = v90 * 5
			for v93, v94 in ipairs({
				v_u_4.bg,
				v92,
				v91,
				v_u_4.bg
			}) do
				local v95 = v90 * v93
				v_u_2.Frame(v84, "RiftEdge", v95, v95, p82 - v95 * 2, p82 - v95 * 2, v94)
			end
			for v96 = 0, 3 do
				local v97 = v96 % 2 == 0 and v90 * 2 or p82 - v90 * 2
				local v98 = v96 < 2 and v90 * 2 or p82 - v90 * 2
				local v99 = v_u_2.Frame(v84, "Rune", v97 - v90 * 2, v98 - v90 * 2, v90 * 4, v90 * 4, v92)
				v99.Rotation = 45
				v99.ZIndex = v99.ZIndex + 4
				v_u_2.Frame(v99, "Heart", v90, v90, v90 * 2, v90 * 2, v91).ZIndex = v99.ZIndex + 1
			end
			require(script.Parent.UD1InventoryArt).draw(v84, "Emblem", v87 and 18 or 14, p82 * 0.5 - v90 * 4, 0, v90 * 8, "big").ZIndex = v84.ZIndex + 7
		elseif p75 == "azure" then
			local v100 = p82 * 0.14
			v86 = math.floor(v100)
			local v101 = p82 * 0.08
			local v102 = math.floor(v101)
			local v103 = p82 - v102 * 2
			v_u_2.Frame(v84, "Sapphire", v102, v102, v103, v103, Color3.fromHex("236ad6"))
			local v104 = p82 * 0.023
			local v105 = math.floor(v104)
			local v106 = math.max(1, v105)
			v_u_2.Frame(v84, "Frost", v102 + v106, v102 + v106, v103 - v106 * 2, v103 - v106 * 2, v_u_4.cyan)
			v_u_2.Frame(v84, "Night", v102 + v106 * 2, v102 + v106 * 2, v103 - v106 * 4, v103 - v106 * 4, v_u_4.bg)
			for _, v107 in ipairs({ v102, p82 - v102 }) do
				for _, v108 in ipairs({ v102, p82 - v102 }) do
					local v109 = v_u_2.Frame(v84, "Diamond", v107 - v106 * 2, v108 - v106 * 2, v106 * 4, v106 * 4, v_u_4.cyan)
					v109.Rotation = 45
					v109.ZIndex = v109.ZIndex + 3
					v_u_2.Frame(v109, "Glint", v106, v106, v106 * 2, v106 * 2, v_u_4.silver).ZIndex = v109.ZIndex + 1
				end
			end
		elseif p75 == "window" then
			local v110 = p82 * 0.066
			v86 = math.round(v110)
		end
		local v111 = p82 - v86 * 2
		local v112
		if p75 == "train" then
			local v113, v114, v115
			v113, v114, v111, v115 = require(script.Parent.WinterStyle).trainMask(p82)
			v112 = v_u_3.Frame(v84, "PortraitMask", v113, v114, v111, v115)
			v112.ClipsDescendants = true
			v86 = 0
		elseif p83 then
			v112 = v_u_3.Frame(v84, "PortraitMask", v86, v86, v111, v111)
			v112.ClipsDescendants = true
			v86 = 0
		else
			v112 = v84
		end
		if v_u_1.Heroes[p76] then
			v_u_2.Portrait(v112, p76, v86, v86, v111, p77, 0.62, nil, p78)
			return v84
		else
			v_u_2.Icon(v112, v_u_1.Assets.Glyphs, 3, v86, v86, v111)
			return v84
		end
	end
end
local function v_u_132(p117, p118, p119, p120, p121, p122, p123, p124, p125, p126, p127) -- name: framed
	-- upvalues: (copy) v_u_1, (copy) v_u_116, (copy) v_u_3
	if not p118 or p118 == "auto" then
		p118 = (not p121 or (p121 ~= p119 or not (v_u_1.HunterLooks[p121] and p121))) and (p122 and "vip" or "plain") or p121
	end
	local v128 = p118 == "plain" and (p126 and p126.window) and "window" or p118
	if p127 == nil and (not p126 and v128 ~= "train") then
		return v_u_116(p117, v128, p119, p120, p121, p122, p123, p124, p125, false)
	end
	local v129 = v_u_3.Frame(p117, "PortraitStage", p123, p124, p125, p125)
	local v130 = v_u_3.Frame(v129, "ProfileSubject", 0, 0, p125, p125)
	v130.ZIndex = 2
	local v131 = v_u_116(v130, v128, p119, p120, p121, p122, 0, 0, p125, true)
	require(script.Parent.WinterStyle).profile(v129, v131, v128, p126, p127)
	return v129
end
v5.FramedPortrait = v_u_132
local function v_u_136(p133) -- name: players
	-- upvalues: (copy) v_u_1
	local v134 = {
		{
			["id"] = p133.p.userId,
			["name"] = game.Players.LocalPlayer.DisplayName,
			["username"] = game.Players.LocalPlayer.Name,
			["level"] = p133.p.level,
			["best"] = p133.p.best,
			["raids"] = p133.p.stats.raids or 0,
			["summons"] = p133.p.stats.summons or 0,
			["rushMs"] = p133.p.stats.rushMs,
			["power"] = v_u_1.TeamPower(p133.p),
			["team"] = p133.p.teams[p133.p.teamSlot],
			["heroes"] = p133.p.heroes
		}
	}
	for _, v135 in ipairs((p133.social or {}).players or {}) do
		if v135.id == p133.p.userId then
			continue
		end
		table.insert(v134, v135)
	end
	return v134
end
local function v_u_157(p137, p138) -- name: data
	-- upvalues: (copy) v_u_9
	local v139 = p138 and p137.lastBattleStats or (p137.riftBattle or p137.b)
	local v_u_140 = {}
	local v_u_141 = {
		["dealt"] = 0,
		["taken"] = 0,
		["healed"] = 0,
		["peak"] = 0
	}
	for _, v142 in ipairs(v139 and (v139.units or {}) or {}) do
		if v142.side ~= 1 then
			continue
		end
		table.insert(v_u_140, v142)
		for _, v143 in ipairs(v_u_9) do
			local v144 = v143[1]
			v_u_141[v144] = v_u_141[v144] + ((v142.stats or {})[v143[1]] or 0)
		end
		local v145 = v_u_141.peak
		local v146 = (v142.stats or {}).peak or 0
		v_u_141.peak = math.max(v145, v146)
	end
	local function v155(p147) -- name: includePet
		-- upvalues: (copy) v_u_140, (ref) v_u_9, (copy) v_u_141
		local v148 = v_u_140
		table.insert(v148, p147)
		for _, v149 in ipairs(v_u_9) do
			local v150 = v_u_141
			local v151 = v149[1]
			v150[v151] = v150[v151] + (p147.stats[v149[1]] or 0)
		end
		local v152 = v_u_141
		local v153 = v_u_141.peak
		local v154 = p147.stats.peak or 0
		v152.peak = math.max(v153, v154)
	end
	if v139 and v139.petStats then
		v155(v139.petStats)
	end
	if v139 and v139.previousPets then
		for _, v156 in ipairs(v139.previousPets) do
			v155(v156)
		end
	end
	return v139, v_u_140, v_u_141
end
local function v_u_168(p158) -- name: signature
	local v159 = {}
	for _, v160 in ipairs(p158) do
		local v161 = v160.id
		local v162 = not v160.key and v160.pet
		if v162 then
			local v163 = v160.name
			local v164 = v160.shiny
			v162 = v163 .. tostring(v164)
		end
		local v165 = tostring(v162)
		local v166 = v160.awake
		local v167 = v161 .. v165 .. tostring(v166)
		table.insert(v159, v167)
	end
	return table.concat(v159, "|")
end
local function v_u_176(p169, p170, p171, p172) -- name: statsPetIcon
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v173 = p170.beast and v_u_1.BeastById[p170.pet] or v_u_1.PetById[p170.pet]
	local v174 = v_u_2.PetTile(p169, 6, p171, p172, v173.r)
	local v175 = v_u_2.Icon(v174, v_u_1.Assets.Pets, 11 + v173.r, 0, 0, v174.Size.X.Offset)
	v_u_2.PetForms.Apply(v175, v173, p170.shiny)
end
local function v_u_183(p177, p178) -- name: statsTitle
	local v179 = p177.time or 0
	local v180 = math.floor(v179)
	local v181 = math.max(0, v180)
	local v182 = v181 >= 3600 and string.format("%d:%02d:%02d", v181 // 3600, v181 // 60 % 60, v181 % 60) or string.format("%d:%02d", v181 // 60, v181 % 60)
	return (not p177.done and (p178 and "LAST BATTLE" or "THIS BATTLE (STILL GOING)") or (({
		["infinite"] = nil,
		["story"] = nil,
		["rush"] = "BOSS RUSH",
		["raid"] = "RAID",
		["duel"] = "DUEL",
		["guild"] = "GUILD BOSS",
		["element"] = "ELEMENTAL RUSH",
		["dungeon"] = nil,
		["dummy"] = "TRAINING DUMMY",
		["world"] = "WORLD BOSS",
		["infinite"] = "INFINITE RUN - REACHED WAVE " .. (p177.wave or 1),
		["story"] = "STORY STAGE " .. (p177.stage or 1),
		["dungeon"] = "DUNGEON FLOOR " .. (p177.wave or 1)
	})[p177.mode] or "BATTLE") .. (p177.mode == "infinite" and "" or (p177.win and " - CLEARED" or " - ENDED"))) .. "   TIME " .. v182
end
function v5.Attach(p184) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_4, (copy) v_u_8, (copy) v_u_132, (copy) v_u_7, (copy) v_u_136, (copy) v_u_2, (copy) v_u_157, (copy) v_u_168, (copy) v_u_9, (copy) v_u_176, (copy) v_u_183
	local function v_u_191(p185, p186) -- name: portraitFor
		-- upvalues: (ref) v_u_1
		if p186.id == p185.p.userId then
			return v_u_1.ProfilePicture(p185.p)
		end
		if p186.picture and v_u_1.Heroes[p186.picture.key] then
			return p186.picture
		end
		local v187 = p186.team
		if v187 then
			v187 = p186.team[1]
		end
		local v188 = v187 and p186.heroes
		if v188 then
			v188 = p186.heroes[v187]
		end
		local v189 = {
			["key"] = v187
		}
		local v190
		if v188 then
			v190 = v188.awake
		else
			v190 = v188
		end
		v189.awake = v190
		if v188 then
			v188 = v188.look
		end
		v189.look = v188
		return v189
	end
	function p184.ProfilePictures(p_u_192, p_u_193, p_u_194, p195) -- name: ProfilePictures
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_6, (ref) v_u_4, (ref) v_u_8, (ref) v_u_132, (ref) v_u_7
		local v196 = p_u_192.p
		if p_u_193.id ~= v196.userId then
			return
		end
		local function v_u_197() -- name: back
			-- upvalues: (copy) p_u_192, (copy) p_u_193, (copy) p_u_194
			p_u_192:PlayerInspect(p_u_193, p_u_194)
		end
		local v198 = {}
		local v199 = v196.profileHunter
		if not v_u_1.CanProfilePicture(v196, v199, v196.profileSkin == true) then
			v199 = nil
		end
		local v200 = (v196.teams[v196.teamSlot] or {})[1]
		v198[1] = {
			["key"] = "auto",
			["hero"] = nil,
			["title"] = "FOLLOW LEADER",
			["look"] = nil,
			["hero"] = v200,
			["look"] = v_u_1.HunterLook(v196, v200)
		}
		for _, v201 in ipairs({ true, false }) do
			for _, v202 in ipairs(v_u_1.HeroOrder) do
				if not v_u_1.CanProfilePicture(v196, v202, v201) then
					continue
				end
				v198[#v198 + 1] = {
					["key"] = v202,
					["hero"] = v202,
					["title"] = v201 and v_u_1.HunterLooks[v202].title or v_u_1.Heroes[v202].name,
					["look"] = v201 and v202 and v202 or nil
				}
				if p195 or v199 ~= v202 or v196.profileSkin == true ~= v201 then
					continue
				end
				local v203 = #v198 / 8
				p195 = math.ceil(v203)
			end
		end
		local v204 = #v198 / 8
		local v205 = math.ceil(v204)
		local v_u_206 = math.clamp(p195 or 1, 1, v205)
		local v207 = v_u_3.Page(p_u_192, "PROFILE PICTURE", 936, 612, v_u_197)
		p_u_192.modalPage = "profile_picture"
		v_u_6(v207, "PortraitInfo", "PROFILE ONLY / YOUR TEAM AND BATTLE SKINS STAY THE SAME", 14, 46, 908, 40, 18, v_u_4.silver, Enum.TextXAlignment.Center)
		for v208 = 0, 7 do
			local v_u_209 = v198[(v_u_206 - 1) * 8 + v208 + 1]
			if not v_u_209 then
				break
			end
			local v_u_210
			if v_u_209.key == "auto" then
				v_u_210 = false
			else
				v_u_210 = v_u_209.look ~= nil
			end
			local v_u_211
			if v_u_209.key == "auto" and v199 == nil then
				v_u_211 = true
			elseif v_u_209.key == v199 then
				v_u_211 = v196.profileSkin == true == v_u_210
			else
				v_u_211 = false
			end
			local v212 = v_u_211 and v_u_4.gold or (v_u_210 and v_u_4.purple or v_u_4.line)
			local v213 = v_u_8
			local v214 = "Avatar_" .. v_u_209.key .. (v_u_210 and "_skin" or "")
			local v215 = v208 % 4 * 228 + 16
			local v216 = v208 / 4
			local v_u_217 = v213(v207, v214, v215, math.floor(v216) * 220 + 91, 218, 211, v212)
			local v218 = v196.heroes[v_u_209.hero]
			local v219 = v_u_1.ProfileFrame(v196)
			local v220 = v219 == "train" and 8 or 0
			local v221 = v_u_132
			local v222 = v_u_209.hero
			if v218 then
				v218 = v218.awake
			end
			v221(v_u_217, v219, v222, v218, v_u_209.look, v_u_1.HasPass(v196, "vip"), 43 + v220, 2 + v220, 118 - v220 * 2)
			v_u_6(v_u_217, "AvatarName", v_u_209.title, 4, 120, 196, 26, 16, v_u_210 and v_u_4.gold or v_u_4.silver, Enum.TextXAlignment.Center)
			v_u_7(v_u_217, "PickPicture", v_u_211 and "EQUIPPED" or "SET PICTURE", 6, 149, 192, 43, function() -- name: choose
				-- upvalues: (copy) p_u_192, (copy) v_u_211, (copy) v_u_209, (copy) v_u_210, (ref) v_u_3, (copy) v_u_217, (copy) v_u_197
				if not (p_u_192.busy or v_u_211) then
					p_u_192:Request("ProfilePicture", {
						["key"] = v_u_209.key,
						["skin"] = v_u_210
					}, v_u_3.WhileVisible(p_u_192, v_u_217, v_u_197))
				end
			end, v_u_211 and v_u_4.green or v_u_4.blue, 16)
		end
		v_u_7(v207, "PrevPortrait", "<", 18, 539, 225, 53, v_u_206 > 1 and (function()
			-- upvalues: (copy) p_u_192, (copy) p_u_193, (copy) p_u_194, (ref) v_u_206
			p_u_192:ProfilePictures(p_u_193, p_u_194, v_u_206 - 1)
		end or nil) or nil, v_u_206 > 1 and v_u_4.blue or v_u_4.line, 23)
		v_u_6(v207, "PicturePage", v_u_206 .. " / " .. v205, 260, 539, 416, 53, 23, v_u_4.gold, Enum.TextXAlignment.Center)
		v_u_7(v207, "NextPortrait", ">", 693, 539, 225, 53, v_u_206 < v205 and (function()
			-- upvalues: (copy) p_u_192, (copy) p_u_193, (copy) p_u_194, (ref) v_u_206
			p_u_192:ProfilePictures(p_u_193, p_u_194, v_u_206 + 1)
		end or nil) or nil, v_u_206 < v205 and v_u_4.blue or v_u_4.line, 23)
	end
	local function v_u_230(p223, p224, p225) -- name: listAnchor
		local v226 = p223.AbsoluteCanvasSize.Y
		local v227 = p223.CanvasSize.Y.Offset
		local v228 = v226 / math.max(1, v227)
		local v229 = p223.CanvasPosition.Y / (v228 > 0 and v228 and v228 or 1)
		return {
			["id"] = p224,
			["offset"] = v229,
			["relative"] = p225 - v229
		}
	end
	function p184.PlayerList(p_u_231, p_u_232, p233) -- name: PlayerList
		-- upvalues: (ref) v_u_136, (ref) v_u_3, (ref) v_u_6, (ref) v_u_4, (ref) v_u_7, (ref) v_u_2, (copy) v_u_230, (copy) v_u_191, (ref) v_u_1, (ref) v_u_132
		if p_u_232 == nil and p_u_231.modalPage == "players_drop" then
			p_u_231:Close()
		else
			local v_u_234 = v_u_136(p_u_231)
			local v235 = nil
			if p233 then
				for v236, v237 in ipairs(v_u_234) do
					if v237.id ~= p233.id then
						continue
					end
					v235 = v236
				end
				if not v235 then
					p_u_232 = false
				end
			end
			p_u_231.playerSelection = p_u_232 or nil
			local v_u_238 = #v_u_234 * 78 + (p_u_232 and 78 or 0)
			local v239 = v_u_238 + 78 + (#v_u_234 <= 1 and 48 or 0)
			local v240 = math.clamp(v239, 160, 470)
			local v241 = v_u_3.Dock(p_u_231, "players_drop", 470, v240, 10, 136)
			v_u_6(v241, "DropTitle", "IN THIS SERVER (" .. #v_u_234 .. ")", 20, 14, 390, 28, 20, v_u_4.gold)
			v_u_6(v241, "PlayerCount", #v_u_234 .. " PLAYER" .. (#v_u_234 > 1 and "S" or ""), 20, 42, 390, 24, 17, v_u_4.muted)
			v_u_7(v241, "ClosePlayers", "X", 416, 6, 44, 44, function()
				-- upvalues: (copy) p_u_231
				p_u_231:Close()
			end, v_u_4.red, 24)
			local v_u_242 = v_u_2.Scroll(v241, 10, 70, 450, v240 - 80, v_u_238)
			v_u_242.Name = "PlayersList"
			local v_u_243 = nil
			if p_u_232 then
				for v244, v245 in ipairs(v_u_234) do
					if v245.id ~= p_u_232 then
						continue
					end
					v_u_243 = v244
				end
			end
			local function v_u_254(p246) -- name: mount
				-- upvalues: (copy) v_u_234, (ref) v_u_243, (ref) p_u_232, (ref) v_u_7, (copy) v_u_242, (copy) p_u_231, (ref) v_u_230, (ref) v_u_4, (ref) v_u_191, (ref) v_u_1, (ref) v_u_132, (ref) v_u_6, (ref) v_u_2
				local v_u_247 = v_u_234[p246]
				local v_u_248 = (p246 - 1) * 78 + (v_u_243 and v_u_243 < p246 and 78 or 0)
				local v249 = p_u_232 == v_u_247.id
				local _, v251 = v_u_7(v_u_242, "Player_" .. v_u_247.id, "", 0, v_u_248, 436, v249 and 140 or 70, function()
					-- upvalues: (copy) v_u_247, (ref) p_u_232, (ref) p_u_231, (ref) v_u_230, (ref) v_u_242, (copy) v_u_248
					local v250 = v_u_247.id
					if p_u_232 == v_u_247.id then
						v250 = false
					end
					p_u_231:PlayerList(v250, (v_u_230(v_u_242, v_u_247.id, v_u_248)))
				end, v_u_247.id == p_u_231.p.userId and v_u_4.gold or v_u_4.line)
				local v252 = v_u_191(p_u_231, v_u_247)
				local v253 = v_u_247.id == p_u_231.p.userId and v_u_1.HasPass(p_u_231.p, "vip") or v_u_247.vip == true
				v_u_132(v251, v_u_247.id == p_u_231.p.userId and v_u_1.ProfileFrame(p_u_231.p) or v_u_247.profileFrame, v252.key, v252.awake, v252.look, v253, 0, -1, 58)
				v_u_6(v251, "PlayerName", string.upper(v_u_247.name) .. (v_u_247.id == p_u_231.p.userId and " (YOU)" or ""), 66, 3, 350, 26, 20, v_u_4.silver)
				v_u_6(v251, "PlayerSub", "LV " .. (v_u_247.level or 1) .. " / BEST " .. (v_u_247.best or 0) .. " / PWR " .. v_u_2.Number(v_u_247.power or 0), 66, 33, 350, 24, 14, v_u_4.cyan)
				if v249 then
					v_u_7(v251, "PlayerInspect_" .. v_u_247.id, "INSPECT", 10, 76, v_u_247.id == p_u_231.p.userId and 402 or 132, 48, function()
						-- upvalues: (ref) p_u_231, (copy) v_u_247, (ref) v_u_230, (ref) v_u_242, (copy) v_u_248
						p_u_231.profileReturn = nil
						p_u_231:PlayerInspect(v_u_247, (v_u_230(v_u_242, v_u_247.id, v_u_248)))
					end, v_u_4.blue, 19)
					if v_u_247.id ~= p_u_231.p.userId then
						v_u_7(v251, "PlayerDuel_" .. v_u_247.id, "DUEL", 146, 76, 124, 48, function()
							-- upvalues: (ref) p_u_231, (copy) v_u_247
							p_u_231:Request("DuelRequest", {
								["userId"] = v_u_247.id
							}, function()
								-- upvalues: (ref) p_u_231
								p_u_231:Close()
							end)
						end, v_u_4.purple, 19)
						v_u_7(v251, "PlayerTrade_" .. v_u_247.id, "TRADE", 276, 76, 136, 48, function()
							-- upvalues: (ref) p_u_231, (copy) v_u_247
							p_u_231:InviteTrade(v_u_247)
						end, v_u_4.cyan, 19)
					end
				end
				return v251.Parent.Parent.Parent
			end
			if p233 then
				local v255 = v240 - 80
				local v256 = p233.offset
				if v235 then
					local v257 = (v235 - 1) * 78
					v256 = v257 - p233.relative
					if p_u_232 then
						local v258 = v257 + 148 - v255
						v256 = math.clamp(v256, v258, v257)
					end
				end
				local v259 = v_u_238 - v255
				local v260 = math.max(0, v259)
				local v_u_261 = math.clamp(v256, 0, v260)
				local function v264() -- name: align
					-- upvalues: (copy) v_u_242, (copy) v_u_238, (ref) v_u_261
					if v_u_242.Parent then
						local v262 = v_u_238
						local v263 = v_u_242.AbsoluteCanvasSize.Y / math.max(1, v262)
						v_u_242.CanvasPosition = Vector2.new(0, v_u_261 * v263)
					end
				end
				if v_u_242.Parent then
					local v265 = v_u_242.AbsoluteCanvasSize.Y / math.max(1, v_u_238)
					v_u_242.CanvasPosition = Vector2.new(0, v_u_261 * v265)
				end
				local v_u_266 = v_u_242:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v264)
				task.delay(0.23, function()
					-- upvalues: (copy) v_u_266
					v_u_266:Disconnect()
				end)
			end
			local v_u_267 = {}
			local v_u_268 = {}
			v_u_2.MountRows(v_u_242, #v_u_234 + (v_u_243 and 1 or 0), 1, 78, function(p269)
				-- upvalues: (ref) v_u_243, (copy) v_u_268, (copy) v_u_267, (copy) v_u_254
				if v_u_243 and v_u_243 < p269 then
					p269 = p269 - 1 or p269
				end
				v_u_268[p269] = (v_u_268[p269] or 0) + 1
				if not v_u_267[p269] then
					v_u_267[p269] = v_u_254(p269)
				end
			end, false, function(p270)
				-- upvalues: (ref) v_u_243, (copy) v_u_268, (copy) v_u_267
				if v_u_243 and v_u_243 < p270 then
					p270 = p270 - 1 or p270
				end
				local v271 = v_u_268
				v271[p270] = v271[p270] - 1
				if v_u_268[p270] == 0 then
					v_u_267[p270]:Destroy()
					v_u_267[p270] = nil
				end
			end)
		end
	end
	function p184.ProfileFrames(p_u_272, p_u_273, p_u_274, p_u_275) -- name: ProfileFrames
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_2, (ref) v_u_6, (ref) v_u_4, (ref) v_u_8, (ref) v_u_132, (ref) v_u_7
		if p_u_273.id == p_u_272.p.userId then
			local function v_u_276() -- name: back
				-- upvalues: (copy) p_u_275, (copy) p_u_272, (copy) p_u_273, (copy) p_u_274
				if p_u_275 then
					p_u_275()
				else
					p_u_272:PlayerInspect(p_u_273, p_u_274)
				end
			end
			local v_u_277 = v_u_3.Page(p_u_272, "PROFILE FRAMES", 936, 612, v_u_276)
			p_u_272.modalPage = "profile_frames"
			local v278 = p_u_272.p
			local v279 = v_u_1.ProfilePicture(v278)
			local v280 = v279.key
			local v281 = v279.look
			local v282 = v_u_1.HasPass(v278, "vip")
			local v283 = {
				{ "auto", "AUTO FRAME" },
				{ "plain", "NO FRAME" },
				{ "azure", "AZURE CRYSTAL" },
				{ "vip", "VIP CROWN" },
				{ "shadow", "BLOOD ECLIPSE" },
				{ "regressor", "CHRONO REGENT" },
				{ "gun", "BLACK RAIN" },
				{ "sage", "JADE CROWN" }
			}
			if v278.rift then
				if v278.rift.titles.crypt then
					table.insert(v283, { "crypt", "CRYPT SOVEREIGN" })
				end
				if v278.rift.titles.orbits then
					table.insert(v283, { "orbits", "THREE ORBITS" })
				end
			end
			if v278.winter26 and v278.winter26.frame then
				table.insert(v283, { "train", "LAST TRAIN" })
			end
			if v_u_1.CanProfileFrame(v278, "enryu") then
				local v284 = { "enryu", p_u_272.gui:GetAttribute("ThaiText") and "\224\184\171\224\184\173\224\184\129\224\185\130\224\184\155\224\184\163\224\184\162\224\184\155\224\184\163\224\184\178\224\184\162" or "SPEARFALL" }
				table.insert(v283, v284)
			end
			if v_u_1.CanProfileFrame(v278, "kangwoo") then
				local v285 = { "kangwoo", p_u_272.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\158\224\184\165\224\184\180\224\184\135\224\185\130\224\184\165\224\184\129\224\184\177\224\184\153\224\184\149\224\184\163\224\185\140" or "CRIMSON INFERNO" }
				table.insert(v283, v285)
			end
			local v286 = #v283 > 6
			local v287 = v_u_2.Scroll
			local v288 = #v283 / 4
			local v289 = v287(v_u_277, 15, 89, 914, 509, math.ceil(v288) * 249 + 5)
			v289.Name = "ProfileFrameList"
			local v290 = v_u_1.ProfileFrame(v278)
			v_u_6(v_u_277, "FrameInfo", "PROFILE FRAME / AUTO FOLLOWS YOUR PORTRAIT SKIN OR VIP", 18, 47, 900, 38, 17, v_u_4.silver, Enum.TextXAlignment.Center)
			for v291, v292 in ipairs(v283) do
				local v_u_293 = v292[1]
				local v_u_294 = v_u_1.CanProfileFrame(v278, v_u_293)
				local v_u_295 = v_u_293 == v290
				local v296 = v_u_8
				local v297 = "FrameCard_" .. v_u_293
				local v298 = 3 + (v291 - 1) % 4 * 225
				local v299 = (v291 - 1) / (v286 and 4 or 3)
				local v300 = v296(v289, v297, v298, math.floor(v299) * 249 + 5, v286 and 216 or 292, 239, v_u_295 and v_u_4.gold or v_u_4.line)
				v_u_6(v300, "FrameTitle", v292[2], 5, 2, v286 and 204 or 266, 31, 18, v_u_295 and v_u_4.gold or v_u_4.silver, Enum.TextXAlignment.Center)
				local v301 = v_u_293 == "train" and 9 or 0
				local v302 = v_u_132
				local v303
				if v279 then
					v303 = v279.awake
				else
					v303 = v279
				end
				v302(v300, v_u_293, v280, v303, v281, v282 or v_u_293 == "vip", (v286 and 38 or 68) + v301, 30 + v301, 140 - v301 * 2)
				local v304 = v_u_295 and "EQUIPPED" or (v_u_294 and "EQUIP" or (v_u_293 == "vip" and "VIP REQUIRED" or "SKIN PACK REQUIRED"))
				local function v305() -- name: equip
					-- upvalues: (copy) p_u_272, (copy) v_u_294, (copy) v_u_295, (copy) v_u_293, (ref) v_u_3, (copy) v_u_277, (copy) v_u_276
					if not p_u_272.busy and (v_u_294 and not v_u_295) then
						p_u_272:Request("ProfileFrame", {
							["frame"] = v_u_293
						}, v_u_3.WhileVisible(p_u_272, v_u_277, v_u_276))
					end
				end
				local v306 = v_u_7
				local v307 = "PickFrame_" .. v_u_293
				local v308 = 8
				local v309 = 167
				local v310 = v286 and 196 or 260
				local v311 = 49
				if not v_u_294 or (v_u_295 or not v305) then
					v305 = nil
				end
				v306(v300, v307, v304, v308, v309, v310, v311, v305, v_u_295 and v_u_4.green or (v_u_294 and v_u_4.blue or v_u_4.line), 18)
			end
		end
	end
	local function v_u_321(p312, p313, p314) -- name: inspectEquipment
		-- upvalues: (ref) v_u_2, (ref) v_u_1
		local v315 = require(script.Parent.ItemTile550)
		local v316 = v_u_2.Frame(p312, "InspectEquipment", 0, 216, 150, 54, Color3.fromHex("090e20"))
		local v317 = v_u_1.CrestById[p313.crest]
		v315.profileGear(v316, v317 and "InspectCrest" or "EmptyInspectCrest", 1, 3, 48, v317, nil, true)
		for v318 = 1, 2 do
			local v319 = p313.gear
			if v319 then
				v319 = p314[p313.gear[v318]]
			end
			local v320
			if v319 then
				v320 = v_u_1.GearById[v319.def]
			else
				v320 = v319
			end
			v315.profileGear(v316, (v320 and "InspectGear" or "EmptyInspectGear") .. v318, v318 * 50 + 1, 3, 48, v320, v319)
		end
	end
	function p184.PlayerInspect(p_u_322, p_u_323, p_u_324) -- name: PlayerInspect
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (copy) v_u_191, (ref) v_u_132, (ref) v_u_6, (ref) v_u_4, (ref) v_u_2, (copy) v_u_321, (ref) v_u_8, (ref) v_u_7
		if p_u_323 then
			local v_u_325 = p_u_323.id == p_u_322.p.userId
			local v326 = v_u_3.Page(p_u_322, string.upper(p_u_323.name), 980, 610, function()
				-- upvalues: (copy) p_u_322, (copy) p_u_324
				if p_u_322.profileReturn == "rankings" then
					p_u_322:Rankings()
					return
				elseif p_u_324 then
					p_u_322:PlayerList(p_u_324.id, p_u_324)
				else
					p_u_322:PlayerList()
				end
			end)
			p_u_322.modalPage = "player_profile"
			local v327 = v_u_325 and p_u_322.p.teams[p_u_322.p.teamSlot] or (p_u_323.team or {})
			local v_u_328 = v_u_325 and p_u_322.p.heroes or (p_u_323.heroes or {})
			local function v331(p329) -- name: costume
				-- upvalues: (copy) v_u_325, (ref) v_u_1, (copy) p_u_322, (copy) v_u_328
				if v_u_325 then
					return v_u_1.HunterLook(p_u_322.p, p329)
				end
				local v330 = v_u_328[p329]
				if v330 then
					v330 = v_u_328[p329].look
				end
				return v330
			end
			local v332 = v_u_191(p_u_322, p_u_323)
			local v333 = v_u_325 and v_u_1.HasPass(p_u_322.p, "vip") or p_u_323.vip == true
			local v334 = v_u_325 and v_u_1.ProfileFrame(p_u_322.p) or p_u_323.profileFrame
			local v335 = require(script.Parent.WinterStyle)
			local v336 = p_u_323.trainStyle
			if v_u_325 then
				v336 = v335.public(p_u_322.p.winter26)
			end
			local v337 = Enum.TextXAlignment.Center
			local v338
			if p_u_322.p.settings.fx == false then
				v338 = false
			else
				v338 = not p_u_322.p.settings.dataSaver
			end
			v_u_132(v326, v334, v332.key, v332.awake, v332.look, v333, 44, 56, 232, v336, v338)
			v_u_6(v326, "ProfileName", string.upper(p_u_323.name), 20, 299, 280, 30, 24, v_u_4.gold, v337)
			v_u_6(v326, "ProfileIdentity", "LEVEL " .. (p_u_323.level or 1) .. (p_u_323.username and (" / @" .. string.upper(p_u_323.username) or "") or ""), 20, 329, 280, 24, 15, v_u_4.muted, v337)
			local v339 = v_u_325 and p_u_322.p.title or p_u_323.title
			v_u_6(v326, "ProfileTitle", (not v339 or (v339 == "" or not v339)) and "NO TITLE EQUIPPED" or v339, 20, 488, 280, 64, 19, v_u_4.purple, Enum.TextXAlignment.Center)
			local v340 = v_u_325 and p_u_322.p.duels or (p_u_323.duels or {})
			local v341 = {}
			local v342 = { "ATK", "TEAM POWER", v_u_2.Number(p_u_323.power or 0) }
			local v343 = {}
			local v344 = p_u_323.best or 0
			__set_list(v343, 1, {"ENERGY", "BEST WAVE", (tostring(v344))})
			local v345 = {}
			local v346 = v_u_325 and p_u_322.p.stats.raids or (p_u_323.raids or 0)
			__set_list(v345, 1, {"GRADE", "RAID WINS", (tostring(v346))})
			__set_list(v341, 1, {v342, v343, v345, { "CRIT", "DUELS", (v340.w or 0) .. "W " .. (v340.l or 0) .. "L " .. (v340.d or 0) .. "D" }})
			for v347, v348 in ipairs(v341) do
				v_u_2.StatIcon(v326, v348[1], 20, 357 + (v347 - 1) * 30, 26)
				v_u_6(v326, "ProfileStatName" .. v347, v348[2], 54, 361 + (v347 - 1) * 30, 120, 24, 15, v_u_4.muted)
				v_u_6(v326, "ProfileStatValue" .. v347, v348[3], 160, 359 + (v347 - 1) * 30, 150, 26, 19, v_u_4.silver, Enum.TextXAlignment.Right)
			end
			v_u_6(v326, "ProfileTeamTitle", "TEAM", 330, 40, 620, 20, 20, v_u_4.gold)
			for v349 = 1, 4 do
				local v350 = v327[v349]
				local v351
				if v350 then
					v351 = v_u_328[v350]
				else
					v351 = v350
				end
				local v352
				if v350 then
					v352 = v_u_1.Heroes[v350]
				else
					v352 = v350
				end
				local v353 = v_u_2.Frame(v326, "InspectHunter" .. v349, (v349 - 1) * 158 + 330, 66, 150, 276, v_u_4.panel:Lerp(v_u_4.bg, 0.23))
				if v352 and v351 then
					v_u_2.HunterTile(v353, "InspectPortrait", v350, v351, 6, 4, 138, 0.7, v331(v350))
					v_u_6(v353, "InspectHunterName", v_u_2.DivineView.title("hero", v350, v352.name), 5, 142, 140, 30, 14, v_u_4.silver, Enum.TextXAlignment.Center)
					v_u_2.Badges(v353, v350, v351.awake, 8, 175, 13)
					v_u_6(v353, "InspectHunterLevel", "LV " .. v351.level .. (v351.awake and " AWK" or ""), 5, 196, 140, 20, 13, v_u_4.cyan, Enum.TextXAlignment.Center)
					v_u_321(v353, v351, v_u_325 and p_u_322.p.gear or (p_u_323.gear or {}))
				else
					v_u_6(v353, "EmptyInspectSlot", "EMPTY", 8, 94, 134, 40, 20, v_u_4.muted, Enum.TextXAlignment.Center)
				end
			end
			local v354 = v_u_325 and p_u_322.p.pets[p_u_322.p.petId] or p_u_323.pet
			local v355 = v_u_8(v326, "ProfilePet", 330, 354, 620, 86, v_u_4.line)
			if v354 and v_u_1.PetById[v354.def] then
				local v356 = v_u_1.PetDef(v354)
				v_u_2.PetRim(v355, v356.r)
				local v357 = v_u_2.Icon(v355, v_u_1.Assets.Pets, 11 + v356.r, 8, 8, 70)
				v_u_2.PetForms.Apply(v357, v356, v354.shiny)
				v335.pet(v357, v336, v356.id, v356.beast, v354.shiny)
				v_u_6(v355, "ProfilePetName", v_u_2.DivineView.title("pet", v356.id, v356.name) .. (v354.shiny and " / SHINY" or ""), 92, 10, 510, 28, 22, v_u_4.gold)
				v_u_6(v355, "ProfilePetBonus", "+" .. string.format("%.1f", (v354.value or v356.lo) * (1 + 0.1 * (v354.stars or 0)) * (v354.shiny and 1.1 or 1) * 100) .. "% " .. v356.stat:upper() .. " / " .. (v354.stars or 0) .. " UPGRADES", 92, 44, 510, 26, 17, v_u_4.cyan)
			else
				v_u_6(v355, "ProfilePetEmpty", "NO PET EQUIPPED", 20, 20, 580, 44, 20, v_u_4.muted)
			end
			if v_u_325 then
				v_u_7(v326, "ProfilePictureButton", "CHANGE PICTURE", 330, 466, 198, 64, function()
					-- upvalues: (copy) p_u_322, (copy) p_u_323, (copy) p_u_324
					p_u_322:ProfilePictures(p_u_323, p_u_324)
				end, v_u_4.blue, 18)
				v_u_7(v326, "ProfileFrameButton", "CHANGE FRAME", 538, 466, 198, 64, function()
					-- upvalues: (copy) p_u_322, (copy) p_u_323, (copy) p_u_324
					p_u_322:ProfileFrames(p_u_323, p_u_324)
				end, v_u_4.purple, 18)
				v_u_7(v326, "ProfileAction", "VIEW MY HUNTERS", 746, 466, 204, 64, function()
					-- upvalues: (copy) p_u_322
					p_u_322:Heroes()
				end, v_u_4.cyan, 17)
			else
				local v358 = game:GetService("Players"):GetPlayerByUserId(p_u_323.id) ~= nil
				v_u_7(v326, "ProfileAction", v358 and "DUEL" or "OTHER SERVER", 330, 466, 292, 64, v358 and (function()
					-- upvalues: (copy) p_u_322, (copy) p_u_323
					p_u_322:Request("DuelRequest", {
						["userId"] = p_u_323.id
					}, function()
						-- upvalues: (ref) p_u_322
						p_u_322:Close()
					end)
				end or nil) or nil, v358 and v_u_4.purple or v_u_4.line, 23)
				v_u_7(v326, "ProfileTrade", v358 and "TRADE" or "NOT IN SERVER", 636, 466, 314, 64, v358 and function()
					-- upvalues: (copy) p_u_322, (copy) p_u_323
					p_u_322:InviteTrade(p_u_323)
				end or nil, v358 and v_u_4.green or v_u_4.line, 23)
			end
		else
			return
		end
	end
	function p184.BattleStats(p_u_359, p360) -- name: BattleStats
		-- upvalues: (ref) v_u_157, (ref) v_u_3, (ref) v_u_168, (ref) v_u_9, (ref) v_u_6, (ref) v_u_4, (ref) v_u_2, (ref) v_u_1, (ref) v_u_176, (ref) v_u_7
		if p_u_359.modalPage == "stats_drop" and not p360 then
			p_u_359:Close()
			return
		elseif p_u_359.b and (p_u_359.b.done and not p360) then
			p_u_359:StatsOverview()
		else
			local _, v361 = v_u_157(p_u_359, false)
			local v362 = p_u_359.lastBattleStats and 50 or 8
			local v363 = p_u_359.designHeight - 166
			local v364 = #v361 * 90 + 58 + v362
			local v365 = math.min(v363, v364)
			local v366 = p_u_359.canvas:FindFirstChild("BattleStats")
			local v367 = v366 and v366.Position.Y.Offset + v366.Size.Y.Offset + 4 or 166
			local v368 = v_u_3.Dock(p_u_359, "stats_drop", 370, v365, 14, v367)
			p_u_359.statRows = {}
			p_u_359.statsView = "dock"
			p_u_359.statsDock = v368
			p_u_359.statsSignature = v_u_168(v361)
			local v369 = p_u_359.gui:GetAttribute("ThaiText")
			if v369 then
				v369 = p_u_359.gui.AbsoluteSize.Y < 550
			end
			local v370 = v369 and 56 or 23
			for v371, v372 in ipairs(v_u_9) do
				v_u_6(v368, "StatsHead_" .. v372[1], ({ "DEALT", "TAKEN", "HEALED" })[v371] .. " 0", 12 + (v371 - 1) * 346 / 3, 6, 112.33333333333333, v370, v369 and 22 or 18, v372[4])
			end
			v_u_6(v368, "StatsDps", "DPS 0 / PEAK 0", 12, v370 + 7, 346, 24, 18, v_u_4.gold)
			local v373 = v_u_2.Scroll(v368, 4, v370 + 33, 362, v365 - v370 - 35 - v362, #v361 * 90)
			v373.Name = "StatsDockRows"
			for v374, v375 in ipairs(v361) do
				local v376 = v_u_3.Frame(v373, "StatsDock_" .. v375.id, 0, (v374 - 1) * 90, 362, 88)
				local v377 = v375.key or v375.copiedKey
				if v377 and v_u_1.Heroes[v377] then
					v_u_2.Portrait(v376, v377, 6, 5, 50, v375.awake, 0.62)
				elseif v375.pet and v_u_1.PetById[v375.pet] then
					v_u_176(v376, v375, 5, 50)
				else
					v_u_2.Icon(v376, v_u_1.Assets.Glyphs, 3, 8, 9, 36)
				end
				v_u_6(v376, "StatsDockName", v_u_2.DivineView.unit(v375), 64, 0, 286, 22, 16, v_u_4.silver)
				local v378 = {}
				local v379 = {}
				for v380, v381 in ipairs(v_u_9) do
					local v382 = 23 + (v380 - 1) * 22
					local _, v383 = v_u_2.Bar(v376, 64, v382 + 6, 192, 7, 0, 1, v381[4])
					v378[v381[1]] = v383
					v379[v381[1]] = v_u_6(v376, "StatsDockValue_" .. v381[1], "0", 264, v382, 94, 22, 18, v381[4])
				end
				p_u_359.statRows[v375.id] = {
					["nums"] = v379,
					["dockBars"] = v378
				}
			end
			if p_u_359.lastBattleStats then
				v_u_7(v368, "StatsViewLast", "LAST BATTLE", 90, v365 - 46, 190, 40, function()
					-- upvalues: (copy) p_u_359
					p_u_359:StatsOverview(true)
				end, v_u_4.purple, 18)
			end
			p_u_359:UpdateBattleStats()
		end
	end
	function p184.StatsOverview(p_u_384, p385) -- name: StatsOverview
		-- upvalues: (ref) v_u_157, (ref) v_u_3, (ref) v_u_168, (ref) v_u_2, (ref) v_u_6, (ref) v_u_183, (ref) v_u_4, (ref) v_u_9, (ref) v_u_8, (ref) v_u_1, (ref) v_u_176
		local v386, v_u_387, _ = v_u_157(p_u_384, p385)
		if v386 then
			local v388 = #v_u_387 * 78 + 12
			local v389 = math.max(90, v388)
			local v390 = math.min(402, v389)
			local v391 = v_u_3.Page(p_u_384, "BATTLE STATS", 940, v390 + 190, function()
				-- upvalues: (copy) p_u_384
				p_u_384:BattleStats(true)
			end)
			p_u_384.modalPage = "battle_stats"
			p_u_384.statsView = "overview"
			p_u_384.statsOverviewLast = p385 == true
			p_u_384.statRows = {}
			p_u_384.statsTotals = {}
			p_u_384.statsSignature = v_u_168(v_u_387)
			local v_u_392 = v_u_2.MenuSteps(p_u_384)
			local v_u_393 = p_u_384.statRows
			p_u_384.statsSub = v_u_6(v391, "StatsSub", v_u_183(v386, p385), 40, 44, 860, 28, 20, v_u_4.cyan, Enum.TextXAlignment.Center)
			v_u_6(v391, "StatsFighterHeading", "FIGHTER", 54, 78, 200, 22, 14, v_u_4.muted, Enum.TextXAlignment.Center)
			for v394, v395 in ipairs(v_u_9) do
				v_u_2.StatIcon(v391, v395[3], 260 + (v394 - 1) * 158, 76, 20)
				v_u_6(v391, "StatsHeading_" .. v395[1], v395[2], 284 + (v394 - 1) * 158, 78, 124, 22, 13, v395[4])
			end
			v_u_2.StatIcon(v391, "ATK", 734, 76, 20)
			v_u_6(v391, "StatsDpsHeading", "DPS", 758, 78, 124, 22, 14, v_u_4.gold)
			local v_u_396 = v_u_2.Scroll(v391, 30, 106, 880, v390, #v_u_387 * 78 + 8)
			v_u_396.Name = "StatsOverviewRows"
			local function v_u_406(p397) -- name: mount
				-- upvalues: (copy) p_u_384, (copy) v_u_393, (copy) v_u_387, (ref) v_u_8, (copy) v_u_396, (ref) v_u_4, (ref) v_u_1, (ref) v_u_2, (ref) v_u_176, (ref) v_u_6, (ref) v_u_9
				if p_u_384.statRows == v_u_393 then
					local v398 = v_u_387[p397]
					local v399 = v_u_8(v_u_396, "StatsOverview_" .. v398.id, 14, (p397 - 1) * 78, 842, 72, v_u_4.line)
					local v400 = v398.key or v398.copiedKey
					if v400 and v_u_1.Heroes[v400] then
						v_u_2.Portrait(v399, v400, 6, 7, 56, v398.awake, 0.62)
					elseif v398.pet and v_u_1.PetById[v398.pet] then
						v_u_176(v399, v398, 7, 56)
					else
						v_u_2.Icon(v399, v_u_1.Assets.Glyphs, 3, 12, 14, 42)
					end
					v_u_6(v399, "StatsUnitName", require(script.Parent.UD1Locale).word(p_u_384, v_u_2.DivineView.unit(v398)), 74, 10, 152, 24, 16, v_u_4.silver)
					v_u_6(v399, "StatsUnitKind", v398.summoned and "SUMMON" or (v398.awake and "AWK" or ""), 74, 40, 152, 20, 13, v_u_4.muted)
					local v401 = {
						["nums"] = {},
						["shares"] = {},
						["bars"] = {}
					}
					for v402, v403 in ipairs(v_u_9) do
						local v404 = 236 + (v402 - 1) * 158
						v401.nums[v403[1]] = v_u_6(v399, "StatNumber_" .. v403[1], "0", v404, 7, 150, 26, 19, v403[4])
						v401.shares[v403[1]] = v_u_6(v399, "StatShare_" .. v403[1], "0% OF PARTY", v404, 34, 150, 20, 12, v_u_4.muted)
						local _, v405 = v_u_2.Bar(v399, v404, 57, 142, 7, 0, 1, v403[4])
						v401.bars[v403[1]] = v405
					end
					v401.dps = v_u_6(v399, "StatDps", "0", 710, 7, 128, 26, 20, v_u_4.gold)
					v_u_6(v399, "StatPerSecond", "PER SECOND", 710, 36, 128, 20, 12, v_u_4.muted)
					v_u_393[v398.id] = v401
					p_u_384:UpdateBattleStats()
				end
			end
			local v407 = v_u_8(v391, "StatsPartyTotal", 44, v390 + 114, 842, 58, v_u_4.purple)
			v_u_6(v407, "StatsPartyLabel", "PARTY TOTAL", 16, 14, 210, 30, 20, v_u_4.gold)
			for v408, v409 in ipairs(v_u_9) do
				p_u_384.statsTotals[v409[1]] = v_u_6(v407, "StatsTotal_" .. v409[1], "0", 236 + (v408 - 1) * 158, 12, 150, 32, 21, v409[4])
			end
			p_u_384.statsTotalDps = v_u_6(v407, "StatsTotalDps", "0", 710, 5, 128, 28, 21, v_u_4.gold)
			p_u_384.statsTotalPeak = v_u_6(v407, "StatsTotalPeak", "PEAK 0", 710, 35, 128, 18, 12, v_u_4.muted)
			p_u_384:UpdateBattleStats()
			task.spawn(function()
				-- upvalues: (copy) v_u_392, (copy) p_u_384, (copy) v_u_393, (copy) v_u_396, (ref) v_u_2, (copy) v_u_387, (copy) v_u_406
				if v_u_392() and (p_u_384.statRows == v_u_393 and v_u_396.Parent) then
					v_u_2.MountRows(v_u_396, #v_u_387, 1, 78, v_u_406, true, nil, 1)
				end
			end)
		else
			p_u_384:Toast("NO BATTLE DATA YET", true)
		end
	end
	function p184.UpdateBattleStats(p410) -- name: UpdateBattleStats
		-- upvalues: (ref) v_u_157, (ref) v_u_168, (ref) v_u_9, (ref) v_u_2, (ref) v_u_183
		if (p410.modalPage == "stats_drop" or p410.modalPage == "battle_stats") and p410.statRows then
			local v411 = v_u_157
			local v412
			if p410.statsView == "overview" then
				v412 = p410.statsOverviewLast
			else
				v412 = false
			end
			local v413, v414, v415 = v411(p410, v412)
			if v413 then
				if p410.statsSignature == v_u_168(v414) then
					local v416 = v413.time
					local v417 = math.max(1, v416)
					local v418 = {
						["dealt"] = 0,
						["taken"] = 0,
						["healed"] = 0
					}
					for _, v419 in ipairs(v414) do
						for _, v420 in ipairs(v_u_9) do
							local v421 = v420[1]
							local v422 = v418[v420[1]]
							local v423 = (v419.stats or {})[v420[1]] or 0
							v418[v421] = math.max(v422, v423)
						end
					end
					for _, v424 in ipairs(v414) do
						local v425 = p410.statRows[v424.id]
						if not v425 then
							continue
						end
						for _, v426 in ipairs(v_u_9) do
							local v427 = v426[1]
							local v428 = (v424.stats or {})[v427] or 0
							if v425.nums[v427].Parent then
								v425.nums[v427].Text = p410.statsView == "dock" and v_u_2.Number(v428) or v_u_2.Integer(v428)
							end
							if v425.dockBars then
								local v429
								if v428 > 0 and v418[v427] > 0 then
									local v430 = v428 / v418[v427]
									v429 = math.max(0.03, v430) or 0
								else
									v429 = 0
								end
								v425.dockBars[v427].Size = UDim2.fromOffset(188 * v429, 3)
								v425.dockBars[v427].Visible = v429 > 0
							end
							if not v425.shares then
								continue
							end
							local v431 = v425.shares[v427]
							local v432 = v415[v427]
							local v433 = v428 / math.max(1, v432) * 100 + 0.5
							v431.Text = math.floor(v433) .. "% OF PARTY"
							local v434 = v425.bars[v427]
							local v435 = UDim2.fromOffset
							local v436 = 138 * v428
							local v437 = v415[v427]
							v434.Size = v435(v436 / math.max(1, v437), 3)
						end
						if not v425.dps then
							break
						end
						v425.dps.Text = v_u_2.Integer(((v424.stats or {}).dealt or 0) / v417)
					end
					if p410.statsView == "overview" then
						if p410.statsSub and p410.statsSub.Parent then
							p410.statsSub.Text = v_u_183(v413, p410.statsOverviewLast)
						end
						for _, v438 in ipairs(v_u_9) do
							p410.statsTotals[v438[1]].Text = v_u_2.Integer(v415[v438[1]])
						end
						p410.statsTotalDps.Text = v_u_2.Integer(v415.dealt / v417)
						p410.statsTotalPeak.Text = "PEAK " .. v_u_2.Number(v413.peakDps or v415.peak)
					elseif p410.statsDock and p410.statsDock.Parent then
						for v439, v440 in ipairs(v_u_9) do
							p410.statsDock:FindFirstChild("StatsHead_" .. v440[1]).Text = ({ "DEALT", "TAKEN", "HEALED" })[v439] .. " " .. v_u_2.Number(v415[v440[1]])
						end
						p410.statsDock.StatsDps.Text = "DPS " .. v_u_2.Number(v415.dealt / v417) .. " / PEAK " .. v_u_2.Number(v413.peakDps or v415.peak)
					end
				elseif p410.statsView == "dock" then
					p410:BattleStats(true)
				else
					p410:StatsOverview(p410.statsOverviewLast)
				end
			else
				return
			end
		else
			return
		end
	end
	function p184.Rankings(p_u_441, p442) -- name: Rankings
		-- upvalues: (ref) v_u_3, (ref) v_u_7, (ref) v_u_4, (ref) v_u_6, (ref) v_u_2, (ref) v_u_8, (ref) v_u_136
		if p_u_441.busy then
			p_u_441:Toast("PLEASE WAIT FOR THE CURRENT REQUEST")
		else
			local v_u_443 = p442 or (p_u_441.rankCategory or "best")
			p_u_441.rankCategory = v_u_443
			local v_u_444 = v_u_3.Page(p_u_441, "LEADERBOARDS", 960, 650, function()
				-- upvalues: (copy) p_u_441
				p_u_441:More()
			end)
			p_u_441.modalPage = "rankings"
			for v445, v_u_446 in ipairs({
				{ "best", "BEST WAVES" },
				{ "power", "TEAM POWER" },
				{ "level", "LEVEL" },
				{ "raids", "RAID WINS" },
				{ "summons", "SUMMONS" },
				{ "guild", "GUILDS" },
				{ "rushMs", "SPEEDRUNS" }
			}) do
				local v447 = v445 <= 4
				local v448 = v447 and 226 or 302
				local v449 = v447 and v445 - 1 or v445 - 5
				v_u_7(v_u_444, "RankTab_" .. v_u_446[1], v_u_446[2], 28 + v449 * v448, v447 and 45 or 98, v448 - 7, 48, function()
					-- upvalues: (copy) p_u_441, (copy) v_u_446
					p_u_441:Rankings(v_u_446[1])
				end, v_u_443 == v_u_446[1] and v_u_4.gold or v_u_4.line, 19)
			end
			local v_u_450 = v_u_443 == "rushMs"
			local v_u_451 = v_u_6(v_u_444, "RankScope", v_u_450 and "GLOBAL TOP 30   /   BOSS RUSH   /   10 BOSSES   /   FASTEST TIME" or "GLOBAL TOP 30   /   ALL SERVERS", 30, 153, 900, 28, 17, v_u_4.cyan)
			local v_u_452 = v_u_2.Scroll(v_u_444, 25, 188, 910, 367, 0)
			v_u_452.Name = "RankingRows"
			local function v_u_460(p453) -- name: value
				-- upvalues: (copy) v_u_450, (ref) v_u_2
				if not v_u_450 then
					return v_u_2.Integer(p453 or 0)
				end
				if not p453 or p453 <= 0 then
					return "NO CLEAR"
				end
				local v454 = string.format
				local v455 = p453 / 60000
				local v456 = math.floor(v455)
				local v457 = p453 / 1000
				local v458 = math.floor(v457) % 60
				local v459 = p453 / 10
				return v454("%d:%02d.%02d", v456, v458, math.floor(v459) % 100)
			end
			local v_u_461 = v_u_6(v_u_8(v_u_444, "RankPersonal", 30, 570, 900, 56, v_u_4.line), "RankPersonalText", "LOADING GLOBAL RANKINGS...", 20, 13, 860, 32, 19, v_u_4.gold)
			local v_u_462 = p_u_441.overlay
			local function v_u_476(p_u_463, p_u_464, p_u_465, p_u_466) -- name: rankRequest
				-- upvalues: (copy) p_u_441, (copy) v_u_444, (copy) v_u_462, (ref) v_u_443
				local v_u_467 = {}
				p_u_441.rankTicket = v_u_467
				local function v471() -- name: send
					-- upvalues: (copy) v_u_467, (ref) p_u_441, (ref) v_u_444, (ref) v_u_462, (ref) v_u_443, (copy) p_u_463, (copy) p_u_464, (copy) p_u_465, (copy) p_u_466
					if v_u_467 == p_u_441.rankTicket then
						local v468 = v_u_444.Parent
						if v468 then
							if p_u_441.overlay == v_u_462 and p_u_441.modalPage == "rankings" then
								v468 = p_u_441.rankCategory == v_u_443
							else
								v468 = false
							end
						end
						if v468 then
							p_u_441:Request(p_u_463, p_u_464, function(p469)
								-- upvalues: (ref) p_u_441, (ref) p_u_463, (ref) v_u_467, (ref) v_u_444, (ref) v_u_462, (ref) v_u_443, (ref) p_u_465
								p_u_441.rankReadyAt = os.clock() + (p_u_463 == "RankInspect" and 0.6 or 0.16)
								if v_u_467 == p_u_441.rankTicket then
									local v470 = v_u_444.Parent
									if v470 then
										if p_u_441.overlay == v_u_462 and p_u_441.modalPage == "rankings" then
											v470 = p_u_441.rankCategory == v_u_443
										else
											v470 = false
										end
									end
									if v470 then
										p_u_465(p469)
									end
								end
							end, p_u_466)
							return
						end
					end
				end
				local v472 = (p_u_441.rankReadyAt or 0) - os.clock()
				if v472 > 0 then
					task.delay(v472, v471)
				elseif v_u_467 == p_u_441.rankTicket then
					local v473 = v_u_444.Parent
					if v473 then
						if p_u_441.overlay == v_u_462 and p_u_441.modalPage == "rankings" then
							v473 = p_u_441.rankCategory == v_u_443
						else
							v473 = false
						end
					end
					if not v473 then
						return
					end
					p_u_441:Request(p_u_463, p_u_464, function(p474)
						-- upvalues: (ref) p_u_441, (copy) p_u_463, (copy) v_u_467, (ref) v_u_444, (ref) v_u_462, (ref) v_u_443, (copy) p_u_465
						p_u_441.rankReadyAt = os.clock() + (p_u_463 == "RankInspect" and 0.6 or 0.16)
						if v_u_467 == p_u_441.rankTicket then
							local v475 = v_u_444.Parent
							if v475 then
								if p_u_441.overlay == v_u_462 and p_u_441.modalPage == "rankings" then
									v475 = p_u_441.rankCategory == v_u_443
								else
									v475 = false
								end
							end
							if v475 then
								p_u_465(p474)
							end
						end
					end, p_u_466)
				end
			end
			v_u_476("RankRead", {
				["category"] = v_u_443
			}, function(p477)
				-- upvalues: (ref) v_u_136, (copy) p_u_441, (ref) v_u_443, (copy) v_u_451, (ref) v_u_8, (copy) v_u_452, (ref) v_u_4, (ref) v_u_6, (ref) v_u_7, (copy) v_u_476, (copy) v_u_460, (copy) v_u_450, (copy) v_u_461
				local v478 = p477.rows
				local v479 = v_u_136(p_u_441)[1][v_u_443]
				local v480 = v_u_443 == "guild"
				local v481 = v480 and p_u_441.p.guildId or p_u_441.p.userId
				local v482 = nil
				if p477.stale then
					v_u_451.Text = v_u_451.Text .. " / CACHED"
				end
				for v483, v_u_484 in ipairs(v478) do
					local v485 = v_u_484.id == v481
					if v485 then
						v482 = v483
					end
					local v486 = v_u_8(v_u_452, "RankingRow" .. v483, 5, (v483 - 1) * 74, 886, 66, v485 and v_u_4.cyan or (v483 == 1 and v_u_4.gold or v_u_4.line))
					v_u_6(v486, "RankPosition", "#" .. v483, 14, 15, 78, 34, 23, v483 == 1 and v_u_4.gold or v_u_4.muted)
					v_u_6(v486, "RankName", string.upper(v_u_484.name) .. (v485 and (v480 and " (YOURS)" or " (YOU)") or ""), 100, 15, 430, 30, 20, v_u_4.silver)
					if not v480 then
						v_u_7(v486, "RankInspect_" .. v_u_484.id, "INSPECT", 537, 10, 136, 44, function()
							-- upvalues: (ref) v_u_476, (ref) v_u_443, (copy) v_u_484, (ref) p_u_441
							v_u_476("RankInspect", {
								["category"] = v_u_443,
								["userId"] = v_u_484.id
							}, function(p487)
								-- upvalues: (ref) p_u_441
								p_u_441.profileReturn = "rankings"
								p_u_441:PlayerInspect(p487)
							end)
						end, v_u_4.blue, 17)
					end
					v_u_6(v486, "RankValue", v_u_460(v_u_484.score), 680, 13, 188, 36, 23, v_u_4.gold, Enum.TextXAlignment.Right)
				end
				if #v478 == 0 then
					v_u_6(v_u_452, "RankingEmpty", v_u_450 and "CLEAR ALL 10 BOSSES TO RECORD YOUR TIME" or "NO SCORES RECORDED YET", 20, 70, 860, 60, 23, v_u_4.muted, Enum.TextXAlignment.Center)
				end
				local v488 = v_u_452
				local v489 = UDim2.fromOffset
				local v490 = #v478 * 74
				v488.CanvasSize = v489(0, (math.max(150, v490)))
				v_u_461.Text = (v480 and "YOUR GUILD" or "YOU  " .. v_u_460(v479)) .. "   /   " .. (v482 and "RANK #" .. v482 or "OUTSIDE TOP 30") .. "   /   UPDATES EVERY MINUTE"
			end, function(p491)
				-- upvalues: (copy) v_u_444, (copy) p_u_441, (copy) v_u_462, (ref) v_u_443, (copy) v_u_461, (ref) v_u_7, (copy) v_u_452, (ref) v_u_4
				local v492 = v_u_444.Parent
				if v492 then
					if p_u_441.overlay == v_u_462 and p_u_441.modalPage == "rankings" then
						v492 = p_u_441.rankCategory == v_u_443
					else
						v492 = false
					end
				end
				if v492 then
					v_u_461.Text = p491
					v_u_7(v_u_452, "RankRetry", "RETRY", 290, 116, 320, 54, function()
						-- upvalues: (ref) p_u_441, (ref) v_u_443
						p_u_441:Rankings(v_u_443)
					end, v_u_4.blue, 20)
				end
			end)
		end
	end
end
return v5
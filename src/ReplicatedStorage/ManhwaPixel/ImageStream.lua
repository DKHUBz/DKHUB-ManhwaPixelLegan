-- Path : ReplicatedStorage.ManhwaPixel.ImageStream
local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.SceneTransition)
local v_u_4 = require(script.Parent.SpriteAtlas)
local v_u_5 = {}
local v_u_6 = {}
local v_u_7 = {}
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = 0
local v_u_11 = 0
local v_u_12 = nil
local v_u_13 = {}
local v_u_14 = {}
local v_u_15 = {}
local v_u_16 = true
function v_u_5.Economy() -- name: economy
	-- upvalues: (ref) v_u_16, (ref) v_u_12
	if v_u_16 then
		return true
	end
	local v17 = v_u_12
	if v17 then
		v17 = v_u_12.Parent
	end
	if not v17 then
		return true
	end
	local v18 = v17.AbsoluteSize
	return v18.X < 950 and true or (v18.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
end
local function v_u_22(p19, p20) -- name: keep
	-- upvalues: (copy) v_u_15, (ref) v_u_12, (copy) v_u_14
	if p20 and (not v_u_15[p20] and (v_u_12 and v_u_12.Parent)) then
		local v21 = v_u_14[p20] or Instance.new("ImageLabel")
		v_u_14[p20] = nil
		v21.Name = p19
		v21.BackgroundTransparency = 1
		v21.ImageTransparency = 0.999
		v21.ResampleMode = Enum.ResamplerMode.Pixelated
		v21.ImageRectSize = Vector2.new(128, 128)
		v21.Size = UDim2.fromOffset(160, 160)
		v21.Image = p20
		v21.Parent = v_u_12
		v_u_15[p20] = v21
	end
end
local function v_u_25(p23) -- name: pin
	-- upvalues: (ref) v_u_13, (copy) v_u_15, (copy) v_u_14, (ref) v_u_12
	if v_u_13[p23] and (not v_u_15[p23] and (not v_u_14[p23] and (v_u_12 and v_u_12.Parent))) then
		local v24 = Instance.new("ImageLabel")
		v24.Name = "MapTexture"
		v24.BackgroundTransparency = 1
		v24.ImageTransparency = 0.999
		v24.ResampleMode = Enum.ResamplerMode.Pixelated
		v24.ImageRectSize = Vector2.new(128, 128)
		v24.Size = UDim2.fromOffset(128, 128)
		v24.Image = p23
		v24.Parent = v_u_12
		v_u_14[p23] = v24
	end
end
local v_u_26 = {}
local v_u_27 = 0
local function v_u_32(p28, p29, p30) -- name: warmTile
	-- upvalues: (copy) v_u_15, (copy) v_u_14, (ref) v_u_12
	if p29 and (not v_u_15[p29] and (not v_u_14[p29] and (not p28[p29] and (v_u_12 and v_u_12.Parent)))) then
		local v31 = Instance.new("ImageLabel")
		v31.Name = p30 and "SceneThumb" or "MenuSprite"
		v31.BackgroundTransparency = 1
		v31.ImageTransparency = 0.999
		v31.ResampleMode = Enum.ResamplerMode.Pixelated
		if not p30 then
			v31.ImageRectSize = Vector2.new(128, 128)
		end
		v31.Size = p30 and UDim2.fromOffset(240, 128) or UDim2.fromOffset(140, 140)
		v31.Image = p29
		v31.Parent = v_u_12
		p28[p29] = v31
	end
end
function v_u_5.SetDataSaver(p33) -- name: SetDataSaver
	-- upvalues: (ref) v_u_16, (ref) v_u_27, (copy) v_u_26, (copy) v_u_15
	local v34 = p33 == true
	if v_u_16 == v34 then
		return
	else
		v_u_16 = v34
		if v34 then
			v_u_27 = v_u_27 + 1
			for _, v35 in pairs(v_u_26) do
				v35:Destroy()
			end
			local v36 = v_u_26
			table.clear(v36)
			for v37, v38 in pairs(v_u_15) do
				if v38.Name == "RosterTexture" or v38.Name == "StarTexture" then
					continue
				end
				v38:Destroy()
				v_u_15[v37] = nil
			end
		end
	end
end
function v_u_5.MenuHints(p39) -- name: MenuHints
	-- upvalues: (ref) v_u_27, (copy) v_u_26, (ref) v_u_16, (ref) v_u_12, (copy) v_u_4, (copy) v_u_2, (copy) v_u_32, (copy) v_u_3
	v_u_27 = v_u_27 + 1
	for _, v40 in pairs(v_u_26) do
		v40:Destroy()
	end
	local v41 = v_u_26
	table.clear(v41)
	local v42
	if v_u_16 then
		v42 = true
	else
		local v43 = v_u_12
		if v43 then
			v43 = v_u_12.Parent
		end
		if v43 then
			local v44 = v43.AbsoluteSize
			v42 = (v44.X < 950 or v44.Y < 550) and true or game:GetService("UserInputService").TouchEnabled
		else
			v42 = true
		end
	end
	if not v42 then
		local v_u_45 = v_u_27
		local v46 = p39 and { v_u_4.pages[4], v_u_2.Assets.ElementKey, v_u_2.Assets.BeastEgg } or { v_u_2.Assets.Sigils, v_u_2.Assets.Food, v_u_2.Assets.BossPresence }
		for v47, v_u_48 in ipairs(v46) do
			local v49 = v47 * 0.09
			local v_u_50 = false
			task.delay(v49, function()
				-- upvalues: (copy) v_u_45, (ref) v_u_27, (ref) v_u_16, (ref) v_u_12, (ref) v_u_32, (ref) v_u_26, (copy) v_u_48, (copy) v_u_50
				if v_u_45 == v_u_27 then
					local v51
					if v_u_16 then
						v51 = true
					else
						local v52 = v_u_12
						if v52 then
							v52 = v_u_12.Parent
						end
						if v52 then
							local v53 = v52.AbsoluteSize
							v51 = v53.X < 950 and true or (v53.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
						else
							v51 = true
						end
					end
					if not v51 then
						v_u_32(v_u_26, v_u_48, v_u_50)
					end
				end
			end)
		end
		if p39 then
			local v54 = (p39 - 1) / 9
			local v55 = math.floor(v54) * 9 + 1
			local v56 = p39 - 1
			local v57 = v55 + 4
			local v58 = math.clamp(v56, v55, v57)
			for v59 = v58, v58 + 4 do
				local v_u_60 = v_u_3.Asset("story", v59)
				local v61 = (v59 - v58) * 0.09 + 0.04
				local v_u_62 = true
				task.delay(v61, function()
					-- upvalues: (copy) v_u_45, (ref) v_u_27, (ref) v_u_16, (ref) v_u_12, (ref) v_u_32, (ref) v_u_26, (copy) v_u_60, (copy) v_u_62
					if v_u_45 == v_u_27 then
						local v63
						if v_u_16 then
							v63 = true
						else
							local v64 = v_u_12
							if v64 then
								v64 = v_u_12.Parent
							end
							if v64 then
								local v65 = v64.AbsoluteSize
								v63 = v65.X < 950 and true or (v65.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
							else
								v63 = true
							end
						end
						if not v63 then
							v_u_32(v_u_26, v_u_60, v_u_62)
						end
					end
				end)
			end
			local v_u_66 = v_u_3.Asset("world")
			local v_u_67 = true
			task.delay(0.56, function()
				-- upvalues: (copy) v_u_45, (ref) v_u_27, (ref) v_u_16, (ref) v_u_12, (ref) v_u_32, (ref) v_u_26, (copy) v_u_66, (copy) v_u_67
				if v_u_45 == v_u_27 then
					local v68
					if v_u_16 then
						v68 = true
					else
						local v69 = v_u_12
						if v69 then
							v69 = v_u_12.Parent
						end
						if v69 then
							local v70 = v69.AbsoluteSize
							v68 = v70.X < 950 and true or (v70.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
						else
							v68 = true
						end
					end
					if not v68 then
						v_u_32(v_u_26, v_u_66, v_u_67)
					end
				end
			end)
			local v_u_71 = v_u_3.Asset("dummy")
			local v_u_72 = true
			task.delay(0.75, function()
				-- upvalues: (copy) v_u_45, (ref) v_u_27, (ref) v_u_16, (ref) v_u_12, (ref) v_u_32, (ref) v_u_26, (copy) v_u_71, (copy) v_u_72
				if v_u_45 == v_u_27 then
					local v73
					if v_u_16 then
						v73 = true
					else
						local v74 = v_u_12
						if v74 then
							v74 = v_u_12.Parent
						end
						if v74 then
							local v75 = v74.AbsoluteSize
							v73 = v75.X < 950 and true or (v75.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
						else
							v73 = true
						end
					end
					if not v73 then
						v_u_32(v_u_26, v_u_71, v_u_72)
					end
				end
			end)
		end
		task.delay(16, function()
			-- upvalues: (ref) v_u_27, (copy) v_u_45, (ref) v_u_26
			if v_u_27 == v_u_45 then
				v_u_27 = v_u_27 + 1
				for _, v76 in pairs(v_u_26) do
					v76:Destroy()
				end
				local v77 = v_u_26
				table.clear(v77)
			end
		end)
	end
end
function v_u_5.ModeRow(p78) -- name: ModeRow
	-- upvalues: (ref) v_u_16, (ref) v_u_12, (ref) v_u_11, (copy) v_u_3, (ref) v_u_10, (copy) v_u_9, (copy) v_u_32, (copy) v_u_15
	local v79
	if v_u_16 then
		v79 = true
	else
		local v80 = v_u_12
		if v80 then
			v80 = v_u_12.Parent
		end
		if v80 then
			local v81 = v80.AbsoluteSize
			v79 = (v81.X < 950 or v81.Y < 550) and true or game:GetService("UserInputService").TouchEnabled
		else
			v79 = true
		end
	end
	if not v79 then
		local v_u_82 = v_u_11
		local v_u_83 = {
			v_u_3.Asset("story", p78),
			v_u_3.Asset("raid"),
			v_u_3.Asset("rush"),
			v_u_3.Asset("element")
		}
		task.spawn(function()
			-- upvalues: (copy) v_u_83, (copy) v_u_82, (ref) v_u_11, (ref) v_u_10, (ref) v_u_9, (ref) v_u_16, (ref) v_u_12, (ref) v_u_32, (ref) v_u_15
			for _, v84 in ipairs(v_u_83) do
				while v_u_82 == v_u_11 and (v_u_10 >= 3 or #v_u_9 > 0) do
					task.wait(0.25)
				end
				local v85
				if v_u_16 then
					v85 = true
				else
					local v86 = v_u_12
					if v86 then
						v86 = v_u_12.Parent
					end
					if v86 then
						local v87 = v86.AbsoluteSize
						v85 = (v87.X < 950 or v87.Y < 550) and true or game:GetService("UserInputService").TouchEnabled
					else
						v85 = true
					end
				end
				if v85 or (v_u_82 ~= v_u_11 or not (v_u_12 and v_u_12.Parent)) then
					return
				end
				v_u_32(v_u_15, v84, true)
				task.wait(0.48)
			end
		end)
	end
end
local function v_u_94(p_u_88) -- name: fetch
	-- upvalues: (copy) v_u_1, (copy) v_u_7, (copy) v_u_8, (copy) v_u_25, (copy) v_u_5
	local v_u_89 = Instance.new("ImageLabel")
	v_u_89.Image = p_u_88.id
	local v_u_90 = false
	local function v92()
		-- upvalues: (ref) v_u_1, (copy) v_u_89, (ref) v_u_90
		v_u_1:PreloadAsync({ v_u_89 }, function(_, p91)
			-- upvalues: (ref) v_u_90
			v_u_90 = p91 == Enum.AssetFetchStatus.Success
		end)
	end
	local v93 = pcall(v92)
	if v93 then
		v93 = v_u_90 or v_u_89.IsLoaded
	end
	v_u_90 = v93
	v_u_89:Destroy()
	v_u_7[p_u_88.id] = nil
	if v_u_90 then
		v_u_8[p_u_88.id] = true
		v_u_25(p_u_88.id)
	elseif p_u_88.tries < 2 then
		task.delay(p_u_88.tries == 0 and 0.45 or 1.6, function()
			-- upvalues: (ref) v_u_5, (copy) p_u_88
			v_u_5.Add(p_u_88.id, p_u_88.priority, p_u_88.tries + 1)
		end)
	else
		warn("Image unavailable after retries", p_u_88.id)
	end
end
local function v_u_102()
	-- upvalues: (ref) v_u_10, (copy) v_u_9, (copy) v_u_6, (copy) v_u_7, (copy) v_u_94, (ref) v_u_102
	while v_u_10 < 5 and #v_u_9 > 0 do
		local v95 = 1
		for v96 = 2, #v_u_9 do
			if v_u_9[v96].priority >= v_u_9[v95].priority then
				continue
			end
			v95 = v96
		end
		local v_u_97 = v_u_9[v95]
		if v_u_97.priority > 1 and v_u_10 >= 3 then
			return
		end
		table.remove(v_u_9, v95)
		v_u_6[v_u_97.id] = nil
		v_u_7[v_u_97.id] = true
		v_u_10 = v_u_10 + 1
		task.defer(function()
			-- upvalues: (ref) v_u_94, (copy) v_u_97, (ref) v_u_7, (ref) v_u_10, (ref) v_u_102
			local v98 = v_u_94
			local v99 = v_u_97
			local v100, v101 = pcall(v98, v99)
			if not v100 then
				v_u_7[v_u_97.id] = nil
				warn("Image fetch", v101)
			end
			v_u_10 = v_u_10 - 1
			v_u_102()
		end)
	end
end
function v_u_5.Add(p103, p104, p105) -- name: Add
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_1, (copy) v_u_25, (copy) v_u_6, (copy) v_u_9, (ref) v_u_102
	if type(p103) == "string" and (p103 ~= "" and not v_u_7[p103]) then
		local v106 = p104 or 1
		if v_u_8[p103] and v_u_1:GetAssetFetchStatus(p103) == Enum.AssetFetchStatus.Success then
			v_u_25(p103)
		else
			v_u_8[p103] = nil
			if v_u_6[p103] then
				local v107 = v_u_6[p103]
				local v108 = v_u_6[p103].priority
				v107.priority = math.min(v106, v108)
			else
				local v109 = {
					["id"] = p103,
					["priority"] = v106,
					["tries"] = p105 or 0
				}
				v_u_6[p103] = v109
				local v110 = v_u_9
				table.insert(v110, v109)
			end
			v_u_102()
		end
	else
		return
	end
end
function v_u_5.Boot() -- name: Boot
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_2
	v_u_5.Add(v_u_4.pages[1], 0)
	for _, v111 in ipairs({
		"Icons",
		"Infinite",
		"Glyphs",
		"Badges",
		"Stars",
		"Status"
	}) do
		v_u_5.Add(v_u_2.Assets[v111], 1)
	end
end
function v_u_5.StoryPreview(p112, p113, p114) -- name: StoryPreview
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_4, (copy) v_u_3, (ref) v_u_13, (copy) v_u_14, (copy) v_u_8, (copy) v_u_25
	local v115, v116 = v_u_2.StoryAtlas.Preview(p112, p113, v_u_2.GearDropDefaults, 1)
	local v117 = {}
	local v118 = 0
	local v119 = v118
	for _, v120 in ipairs(v116) do
		local v121 = v120.id
		local v122 = v_u_2.EnemyVisuals[v121]
		local v123 = v122 and v122.art or "Enemies"
		local v124 = v_u_2.EnemyVisuals[v120.id]
		local v125 = v124 and v_u_4.frames[v123]
		if v125 then
			v125 = v_u_4.frames[v123][v124.row * 4 + 1]
		end
		local v126 = v125 and v125.source == v_u_2.Assets[v123] and v125.id or v_u_2.Assets[v123]
		if not v126 then
			continue
		end
		if v117[v126] then
			continue
		end
		if v119 < 6 then
			v118 = v119 + 1
			v117[v126] = true
			v119 = v118
		end
		v_u_5.Add(v126, p114)
	end
	if p114 ~= 2 then
		local v127 = v_u_2.StoryLineup(p112, 1)
		for _, v128 in ipairs(v127) do
			local v129 = v_u_5.Add
			local v130 = v_u_2.Assets
			local v131 = v_u_2.EnemyVisuals[v128]
			v129(v130[v131 and v131.art or "Enemies"], 0)
		end
	end
	for _, v132 in ipairs(v115) do
		local v133 = v_u_2.GearById[v132.id].icon
		local v134
		if v133 >= 100 and not v_u_2.GearTiles[v133] then
			local v135 = (v133 - 100) / 16
			v134 = "Relics" .. math.floor(v135) or "Equipment"
		else
			v134 = "Equipment"
		end
		local v136 = v_u_2.WorldGearIcons[v133] and v_u_2.WorldGearIcons[v133].id or v_u_2.Assets[v134]
		if not v136 then
			continue
		end
		if v117[v136] then
			continue
		end
		if v119 < 6 then
			v118 = v119 + 1
			v117[v136] = true
			v119 = v118
		end
		v_u_5.Add(v136, p114)
	end
	local v137 = v_u_3.Asset
	local v138 = p112 / 5
	local v139 = v137("story", (math.ceil(v138)))
	if v139 and not v117[v139] then
		if v119 < 6 then
			v118 = v119 + 1
			v117[v139] = true
		end
		v_u_5.Add(v139, p114)
	end
	if p114 ~= 2 then
		v_u_13 = v117
		for v140, v141 in pairs(v_u_14) do
			if v_u_13[v140] then
				continue
			end
			v141:Destroy()
			v_u_14[v140] = nil
		end
		for v142 in pairs(v_u_13) do
			if not v_u_8[v142] then
				continue
			end
			v_u_25(v142)
		end
	end
end
local v_u_143 = {}
local function v_u_154(p144) -- name: stage
	-- upvalues: (ref) v_u_12, (ref) v_u_143, (copy) v_u_2, (copy) v_u_5
	if not (v_u_12 and v_u_12.Parent) then
		return
	end
	local v145 = v_u_143
	v_u_143 = {}
	for v146, v147 in ipairs(p144) do
		if v146 > 8 then
			break
		end
		local v_u_148 = v_u_2.Assets[v147]
		if not v_u_148 then
			continue
		end
		local v149 = v145[v_u_148]
		if v149 then
			v149 = table.remove(v145[v_u_148])
		end
		if not v149 then
			local v_u_150 = Instance.new("ImageLabel")
			v_u_150.Name = "NextActor"
			v_u_150.BackgroundTransparency = 1
			v_u_150.ResampleMode = Enum.ResamplerMode.Pixelated
			v_u_150.ImageRectSize = Vector2.new(128, 128)
			v_u_150.Size = UDim2.fromOffset(192, 192)
			v_u_150.ImageTransparency = 0.999
			v_u_150.Image = v_u_148
			v_u_150.Parent = v_u_12
			task.delay(0.65, function()
				-- upvalues: (ref) v_u_150, (ref) v_u_12, (ref) v_u_5, (copy) v_u_148
				if v_u_150.Parent == v_u_12 and not v_u_150.IsLoaded then
					v_u_5.Add(v_u_148, 0)
				end
			end)
			v149 = v_u_150
		end
		local v151 = v_u_143[v_u_148] or {}
		v_u_143[v_u_148] = v151
		v151[#v151 + 1] = v149
	end
	for _, v152 in pairs(v145) do
		for _, v153 in ipairs(v152) do
			v153:Destroy()
		end
	end
end
function v_u_5.Take(p155, p156) -- name: Take
	-- upvalues: (ref) v_u_143, (copy) v_u_2
	local v157 = v_u_143[v_u_2.Assets[p155]]
	if v157 and #v157 ~= 0 then
		local v158 = table.remove(v157)
		v158.Name = "Icon"
		v158.ZIndex = p156.ZIndex + 1
		v158.Parent = p156
		v158.ImageTransparency = 0
		return v158
	end
end
local function v_u_164(p159) -- name: lineup
	-- upvalues: (copy) v_u_2
	local v160 = {}
	for _, v161 in ipairs(p159) do
		local v162 = #v160 + 1
		local v163 = v_u_2.EnemyVisuals[v161]
		v160[v162] = v163 and v163.art or "Enemies"
	end
	return v160
end
function v_u_5.Prepare(p165, p166) -- name: Prepare
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_154, (copy) v_u_164
	if p166 and p166.mode then
		if p165 and (p165.hunterLooks and next(p165.hunterLooks)) then
			v_u_5.WarmLooks(p165)
		end
		local v167 = p166.mode
		local v168 = p166.stage or 1
		for _, v169 in ipairs(p165 and (p165.teams[p165.teamSlot] or {}) or {}) do
			local v170 = p165.heroes[v169]
			local v171 = v_u_5.Add
			local v172 = v_u_2.Assets
			if v170 then
				v170 = v170.awake
			end
			local v173 = v_u_2.Heroes[v169]
			local v174
			if v173 then
				if v170 then
					v174 = v173.awakeArt or "Awakened"
				else
					v174 = v173.art
				end
			else
				v174 = nil
			end
			v171(v172[v174], 0)
		end
		local v175 = v_u_5.Add
		local v176 = v_u_3.Asset
		local v177 = v168 / 5
		v175(v176(v167, math.ceil(v177), p166.raidHero), 1)
		if v167 == "story" then
			local v178 = v_u_2.StoryEncounters
			local v179 = v168 / 5
			if v178[math.ceil(v179)] then
				v_u_154((v_u_164(v_u_2.StoryLineup(v168, 1))))
				return
			end
		end
		if v167 == "element" and v_u_2.ElementBosses[p166.element] then
			local v180 = v_u_154
			local v181 = {}
			local v182 = v_u_2.ElementBosses[p166.element]
			local v183 = v_u_2.EnemyVisuals[v182]
			__set_list(v181, 1, {v183 and v183.art or "Enemies"})
			v180(v181)
			return
		elseif v167 == "raid" then
			v_u_5.Add(v_u_2.Assets.RaidSecretGear, 2)
			local v184 = v_u_154
			local v185 = {}
			local v186 = (v_u_2.RaidBosses[p166.raidHero] or v_u_2.RaidBosses.shadow).enemy
			local v187 = v_u_2.EnemyVisuals[v186]
			__set_list(v185, 1, {v187 and v187.art or "Enemies"})
			v184(v185)
			return
		elseif v167 == "dungeon" then
			v_u_154((v_u_164(v_u_2.DungeonLineup(1))))
			return
		elseif v167 == "rush" then
			local v188 = v_u_154
			local v189 = {}
			local v190 = v_u_2.Rush.Bosses[1].enemy
			local v191 = v_u_2.EnemyVisuals[v190]
			__set_list(v189, 1, {v191 and v191.art or "Enemies"})
			v188(v189)
			return
		elseif v167 == "world" then
			local v192 = v_u_154
			local v193 = {}
			local v194 = v_u_2.EnemyVisuals[6]
			__set_list(v193, 1, {v194 and v194.art or "Enemies"})
			v192(v193)
		elseif v167 == "guild" then
			v_u_5.Add(v_u_2.Assets.GuildGear, 1)
			local v195 = v_u_154
			local v196 = {}
			local v197 = (v_u_2.GuildTiers[p166.diff] or v_u_2.GuildTiers[1]).enemy
			local v198 = v_u_2.EnemyVisuals[v197]
			__set_list(v196, 1, {v198 and v198.art or "Enemies"})
			v195(v196)
		end
	else
		return
	end
end
local function v_u_205(p199) -- name: primeCircuit
	-- upvalues: (ref) v_u_16, (ref) v_u_12, (copy) v_u_5, (copy) v_u_2
	local v200
	if v_u_16 then
		v200 = true
	else
		local v201 = v_u_12
		if v201 then
			v201 = v_u_12.Parent
		end
		if v201 then
			local v202 = v201.AbsoluteSize
			v200 = (v202.X < 950 or v202.Y < 550) and true or game:GetService("UserInputService").TouchEnabled
		else
			v200 = true
		end
	end
	if not v200 then
		v_u_5.Add(v_u_2.Assets.CircuitRelics, p199)
		v_u_5.Add(v_u_2.Assets["BossGear" .. 1], 2)
		v_u_5.Add(v_u_2.Assets["BossGear" .. 2], 2)
		v_u_5.Add(v_u_2.Assets["BossGear" .. 3], 2)
		v_u_5.Add(v_u_2.Assets["BossGear" .. 4], 2)
		v_u_5.Add(v_u_2.Assets.HandOfMidas, p199)
		for _, v203 in ipairs({ "gun", "goo" }) do
			local v204 = v_u_2.Heroes[v203]
			if not v204 then
				continue
			end
			v_u_5.Add(v_u_2.Assets[v204.art], p199)
		end
	end
end
function v_u_5.Starter() -- name: Starter
	-- upvalues: (copy) v_u_205, (copy) v_u_5, (copy) v_u_4
	v_u_205(2)
	v_u_5.Add(v_u_4.pages[1], 0)
end
function v_u_5.Summon(p206, p207) -- name: Summon
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	v_u_5.Starter()
	if not p207 then
		local v208 = #p206
		for v209 = 1, math.min(2, v208) do
			local v210 = v_u_5.Add
			local v211 = v_u_2.Assets
			local v212 = p206[v209].key
			local v213 = v_u_2.Heroes[v212]
			local v214
			if v213 then
				v214 = v213.art
			else
				v214 = nil
			end
			v210(v211[v214], 0)
		end
	end
end
local v_u_215 = {}
local v_u_216 = {}
function v_u_5.LookReady(p217) -- name: LookReady
	-- upvalues: (copy) v_u_215
	local v218 = v_u_215[p217]
	if v218 then
		v218 = v218.IsLoaded
	end
	return v218
end
function v_u_5.WarmLooks(p219) -- name: WarmLooks
	-- upvalues: (copy) v_u_216, (ref) v_u_12, (copy) v_u_2, (copy) v_u_215, (copy) v_u_5
	local v220 = v_u_216
	table.clear(v220)
	if v_u_12 and v_u_12.Parent then
		local v221 = {}
		for v222, v223 in pairs(v_u_2.HunterLooks) do
			if not v_u_2.HunterLook(p219, v222) then
				continue
			end
			v221[v223.idle] = true
			v221[v223.poses] = true
			if v223.portrait then
				v221[v223.portrait] = true
			end
			if v223.grip then
				v221[v223.grip] = true
			end
			if not p219.settings.fx then
				continue
			end
			v221[v223.effects] = true
			if v223.id == "oni" then
				local v224 = require(script.Parent.OniAssets)
				local v225 = table.clone(v224.Aura)
				local v226 = p219.heroes[v222].awake
				local v227 = v226 and v224.Skill1 or v224.Skill0
				table.insert(v225, v227)
				local v228 = v226 and v224.Ult1 or v224.Ult0
				table.insert(v225, v228)
				for _, v229 in ipairs(v225) do
					v221[v229] = true
				end
				v_u_216[v222] = v225
			elseif v223.rim then
				if v223.aura2 then
					v221[v223.aura2] = true
				end
				v_u_216[v222] = require(script.Parent.CrownDuoFX).Assets(v222, p219.heroes[v222].awake)
				for _, v230 in ipairs(v_u_216[v222]) do
					v221[v230] = true
				end
			else
				v221["rbxassetid://127578439478251"] = true
				v221[v_u_2.SkinContactArt] = true
			end
		end
		for v231, v232 in pairs(v_u_215) do
			if v221[v231] and v232.Parent == v_u_12 then
				continue
			end
			v232:Destroy()
			v_u_215[v231] = nil
		end
		for v233 in pairs(v221) do
			if v_u_215[v233] then
				continue
			end
			local v234 = Instance.new("ImageLabel")
			v234.Name = "SkinTexture"
			v234.BackgroundTransparency = 1
			v234.ImageTransparency = 0.999
			v234.ImageRectSize = Vector2.new(160, 160)
			v234.Size = UDim2.fromOffset(160, 160)
			v234.Image = v233
			v234.Parent = v_u_12
			v_u_215[v233] = v234
			v_u_5.Add(v233, 1)
		end
	end
end
function v_u_5.SkinOpening(p235) -- name: SkinOpening
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_216
	for _, v236 in ipairs(p235.units) do
		local v237 = v236.look
		if v237 then
			v237 = v_u_2.HunterLooks[v236.look]
		end
		if not v237 or (not v237.rim or (v236.side ~= 1 or v236.summoned)) then
			continue
		end
		if v_u_5.LookReady(v237.poses) == false or (v_u_5.LookReady(v237.effects) == false or v237.aura2 and v_u_5.LookReady(v237.aura2) == false) then
			return true
		end
		if not v_u_216[v236.look] then
			continue
		end
		for _, v238 in ipairs(v_u_216[v236.look]) do
			if v_u_5.LookReady(v238) ~= false then
				continue
			end
			return true
		end
	end
	return false
end
function v_u_5.Battle(p239, p240, p241) -- name: Battle
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_15, (copy) v_u_14, (copy) v_u_5, (copy) v_u_154, (copy) v_u_164
	local v242 = p240.id
	local v243 = tostring(v242) .. "/" .. p240.wave .. "/" .. (p240.secretStage or "")
	if p239.artToken == v243 then
		if p240.nextArt then
			p239.nextTextures = table.clone(p240.nextArt)
		end
		if p240.choice == "secret" then
			v_u_5.Add(v_u_2.Assets.IronEclipse, 0)
		end
	else
		p239.artToken = v243
		p239.artStart = os.clock()
		p239.nextTextures = {}
		if p241 then
			p241 = p239.openingBattle ~= p240.id
		end
		p239.openingCovers = {}
		local v244 = {}
		local v245 = false
		for _, v246 in ipairs(p240.units) do
			local v247, v248, v249, v250, v251, v252, v253, v254, v255
			if v246.art == "Enemies" then
				local v256 = v246.row + 1
				local v257 = v_u_2.EnemyVisuals[v256]
				v247 = v257 and v257.art or "Enemies"
				if v247 then
					if p241 and not v246.summoned then
						v244[#v244 + 1] = v247
						if v246.art == "Enemies" then
							v248 = v_u_2.EnemyVisuals[v246.row + 1]
						else
							v248 = false
						end
						v249 = v_u_2.Heroes[v246.key or v246.copiedKey]
						v250 = v248 and v248.row * 4 + 1
						if v250 then
							v249 = v250
						elseif v249 then
							v249 = (v246.awake and v249.awakeRow or v249.row) * 4 + 1
						end
						v251 = v_u_4.frames[v247]
						if v251 then
							v251 = v_u_4.frames[v247][v249]
						end
						if v251 and v251.source == v_u_2.Assets[v247] then
							p239.openingCovers[v251.source] = v_u_15[v251.id] or v_u_14[v251.id]
						end
					end
					if v247 ~= "Jinwoo" then
						continue
					end
					v245 = true
				else
					v252 = v246.key or v246.copiedKey
					v253 = v246.awake
					v254 = v_u_2.Heroes[v252]
					if v254 then
						if v253 then
							v255 = v254.awakeArt or "Awakened"
						else
							v255 = v254.art
						end
					else
						v255 = nil
					end
					v247 = v255 or v246.art
					if p241 and not v246.summoned then
						v244[#v244 + 1] = v247
						if v246.art == "Enemies" then
							v248 = v_u_2.EnemyVisuals[v246.row + 1]
						else
							v248 = false
						end
						v249 = v_u_2.Heroes[v246.key or v246.copiedKey]
						v250 = v248 and v248.row * 4 + 1
						if v250 then
							v249 = v250
						elseif v249 then
							v249 = (v246.awake and v249.awakeRow or v249.row) * 4 + 1
						end
						v251 = v_u_4.frames[v247]
						if v251 then
							v251 = v_u_4.frames[v247][v249]
						end
						if v251 and v251.source == v_u_2.Assets[v247] then
							p239.openingCovers[v251.source] = v_u_15[v251.id] or v_u_14[v251.id]
						end
					end
					if v247 ~= "Jinwoo" then
						continue
					end
					v245 = true
				end
			else
				v252 = v246.key or v246.copiedKey
				v253 = v246.awake
				v254 = v_u_2.Heroes[v252]
				if v254 then
					if v253 then
						v255 = v254.awakeArt or "Awakened"
					else
						v255 = v254.art
					end
				else
					v255 = nil
				end
				v247 = v255 or v246.art
				if p241 and not v246.summoned then
					v244[#v244 + 1] = v247
					if v246.art == "Enemies" then
						v248 = v_u_2.EnemyVisuals[v246.row + 1]
					else
						v248 = false
					end
					v249 = v_u_2.Heroes[v246.key or v246.copiedKey]
					v250 = v248 and v248.row * 4 + 1
					if v250 then
						v249 = v250
					elseif v249 then
						v249 = (v246.awake and v249.awakeRow or v249.row) * 4 + 1
					end
					v251 = v_u_4.frames[v247]
					if v251 then
						v251 = v_u_4.frames[v247][v249]
					end
					if v251 and v251.source == v_u_2.Assets[v247] then
						p239.openingCovers[v251.source] = v_u_15[v251.id] or v_u_14[v251.id]
					end
				end
				if v247 ~= "Jinwoo" then
					continue
				end
				v245 = true
			end
		end
		p239.needMelee = v245
		if p241 then
			p239.openingBattle = p240.id
			if p240.mode == "story" then
				local v258
				if v_u_5.SkinOpening(p240) then
					v258 = p239.artStart + 1.25 or nil
				else
					v258 = nil
				end
				p239.stagingUntil = v258
				p239.openingCovers = nil
			else
				p239.stagingUntil = p239.artStart + 2.5
			end
			v_u_154(v244)
		else
			p239.stagingUntil = nil
		end
		if p240.pet then
			v_u_5.Add(v_u_2.Assets.PetsAnimated, 1)
		end
		if p240.mode == "story" and p240.wave < 3 then
			p239.nextTextures = v_u_164(v_u_2.StoryLineup(p240.stage, p240.wave + 1))
		elseif p240.mode == "dungeon" and p240.wave < 20 then
			p239.nextTextures = v_u_164(v_u_2.DungeonLineup(p240.wave + 1))
		elseif p240.mode == "rush" and v_u_2.Rush.Bosses[p240.wave + 1] then
			local v259 = {}
			local v260 = v_u_2.Rush.Bosses[p240.wave + 1].enemy
			local v261 = v_u_2.EnemyVisuals[v260]
			__set_list(v259, 1, {v261 and v261.art or "Enemies"})
			p239.nextTextures = v259
		end
		if p240.nextArt then
			p239.nextTextures = table.clone(p240.nextArt)
		end
		if p240.choice == "secret" then
			v_u_5.Add(v_u_2.Assets.IronEclipse, 0)
		end
	end
end
function v_u_5.Opening(p262) -- name: Opening
	-- upvalues: (copy) v_u_5, (ref) v_u_143
	if not p262.stagingUntil then
		return false
	end
	if p262.waitingForArt and (p262.b and (p262.b.id == p262.openingBattle and (os.clock() < p262.stagingUntil and not p262.previewState))) then
		if os.clock() - p262.artStart < 1.25 and v_u_5.SkinOpening(p262.b) then
			return true
		end
		if p262.b.mode == "story" then
			p262.stagingUntil = nil
			return false
		end
		for v263, v264 in pairs(v_u_143) do
			local v265 = p262.openingCovers[v263]
			if v265 and (v265.Parent and v265.IsLoaded) then
				continue
			end
			for _, v266 in ipairs(v264) do
				if v266.IsLoaded then
					continue
				end
				return true
			end
		end
	end
	p262.openingCovers = nil
	p262.stagingUntil = nil
	return false
end
function v_u_5.Promote(p267) -- name: Promote
	-- upvalues: (copy) v_u_154
	local v268 = p267.nextTextures
	if v268 then
		p267.nextTextures = nil
		if p267.needMelee or table.find(v268, "Jinwoo") then
			v268[#v268 + 1] = "ShadowMelee"
		end
		v_u_154(v268)
	end
end
function v_u_5.Ready(p269) -- name: Ready
	-- upvalues: (copy) v_u_2
	local v270 = p269.b
	if not v270 or (not p269.combat or p269.combat.battleId ~= v270.id) then
		return false
	end
	for _, v271 in ipairs(v270.units) do
		local v272 = p269.combat.views[v271.id]
		if v271.hp <= 0 then
			continue
		end
		if not v272 then
			return false
		end
		if v271.look and (v_u_2.HunterLooks[v271.look] and (v_u_2.HunterLooks[v271.look].rim and (v271.look ~= "enryu" and (not v272.crownPool and (p269.artStart and os.clock() - p269.artStart < 1.25))))) then
			return false
		end
		local v273 = v272.image
		local v274
		if v273.Image == "" then
			v274 = v273:FindFirstChild("UD1Preview")
			if v274 then
				if not v274:IsA("ImageLabel") then
					v274 = v273
				end
			else
				v274 = v273
			end
		else
			v274 = v273
		end
		if v274.IsLoaded or v270.mode == "story" and (v272.idleCel and v272.idleCel.IsLoaded) then
			continue
		end
		return false
	end
	if v270.mode == "story" then
		return true
	end
	local v275 = p269.scenePendingImage or p269.background
	return not v275 or v275.IsLoaded
end
function v_u_5.PrimeGear(p276, p277) -- name: PrimeGear
	-- upvalues: (ref) v_u_16, (ref) v_u_12, (ref) v_u_11, (copy) v_u_2, (copy) v_u_15, (ref) v_u_10, (copy) v_u_9, (copy) v_u_22
	local v278
	if v_u_16 then
		v278 = true
	else
		local v279 = v_u_12
		if v279 then
			v279 = v_u_12.Parent
		end
		if v279 then
			local v280 = v279.AbsoluteSize
			v278 = (v280.X < 950 or v280.Y < 550) and true or game:GetService("UserInputService").TouchEnabled
		else
			v278 = true
		end
	end
	if not v278 and (p276 and (p276.gear and not (p276.settings and p276.settings.dataSaver))) and (v_u_12 and v_u_12.Parent) then
		local v281 = v_u_11
		local v_u_282 = {}
		local v283 = {}
		for _, v284 in pairs(p276.gear) do
			local v285 = v_u_2.GearById[v284.def]
			if not v285 then
				continue
			end
			v_u_282[v284.def] = v_u_282[v284.def] or v_u_2.GearOrder(v285)
			table.insert(v283, v284)
		end
		table.sort(v283, function(p286, p287)
			-- upvalues: (copy) v_u_282
			if v_u_282[p286.def] == v_u_282[p287.def] then
				return (p286.q or 0) > (p287.q or 0)
			else
				return v_u_282[p286.def] > v_u_282[p287.def]
			end
		end)
		local v288 = require(script.Parent.Widgets)
		local v289 = Instance.new("Frame")
		local v290 = #v283
		local v_u_291 = {}
		local v292 = {}
		for v293 = 1, math.min(35, v290) do
			local v294 = v288.GearImage(v_u_2.GearById[v283[v293].def], v289)[1]
			if not v294 or (v294 == "" or v_u_15[v294]) then
				continue
			end
			if not v_u_291[v294] then
				table.insert(v292, v294)
			end
			v_u_291[v294] = (v_u_291[v294] or 0) + 1
		end
		v289:Destroy()
		table.sort(v292, function(p295, p296)
			-- upvalues: (copy) v_u_291
			return v_u_291[p295] > v_u_291[p296]
		end)
		if not p277 and v_u_2.Assets.BeastEgg then
			local v297 = #v292 + 1
			local v298 = math.min(2, v297)
			local v299 = v_u_2.Assets.BeastEgg
			table.insert(v292, v298, v299)
		end
		local v300 = #v292
		for v301 = 1, math.min(p277 and 2 or 4, v300) do
			task.wait(0.27)
			local v302
			if v_u_16 then
				v302 = true
			else
				local v303 = v_u_12
				if v303 then
					v303 = v_u_12.Parent
				end
				if v303 then
					local v304 = v303.AbsoluteSize
					v302 = (v304.X < 950 or v304.Y < 550) and true or game:GetService("UserInputService").TouchEnabled
				else
					v302 = true
				end
			end
			if v302 or (v281 ~= v_u_11 or not (v_u_12 and v_u_12.Parent)) then
				return
			end
			if v_u_10 >= 3 or #v_u_9 ~= 0 then
				continue
			end
			v_u_22(v292[v301] == v_u_2.Assets.BeastEgg and "RewardTexture" or "BagTexture", v292[v301])
		end
	end
end
function v_u_5.Mount(p_u_305, p306) -- name: Mount
	-- upvalues: (ref) v_u_16, (ref) v_u_12, (ref) v_u_27, (copy) v_u_26, (copy) v_u_14, (ref) v_u_13, (ref) v_u_143, (copy) v_u_15, (copy) v_u_22, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5, (ref) v_u_11
	v_u_16 = true
	local v307 = p306 or p_u_305
	if v_u_12 then
		v_u_12:Destroy()
	end
	local v_u_308 = Instance.new("ScreenGui")
	v_u_308.Name = "ManhwaTextures"
	v_u_308.ResetOnSpawn = false
	v_u_308.ScreenInsets = p_u_305.ScreenInsets
	v_u_308.DisplayOrder = v307.DisplayOrder - 1
	v_u_308.ZIndexBehavior = p_u_305.ZIndexBehavior
	v_u_308.AutoLocalize = false
	v_u_308.Enabled = p_u_305.Enabled
	v_u_308.Parent = p_u_305.Parent
	p_u_305:GetPropertyChangedSignal("Enabled"):Connect(function()
		-- upvalues: (copy) v_u_308, (copy) p_u_305
		v_u_308.Enabled = p_u_305.Enabled
	end)
	p_u_305.Destroying:Once(function()
		-- upvalues: (copy) v_u_308
		v_u_308:Destroy()
	end)
	v_u_27 = v_u_27 + 1
	for _, v309 in pairs(v_u_26) do
		v309:Destroy()
	end
	local v310 = v_u_26
	table.clear(v310)
	local v311 = v_u_14
	table.clear(v311)
	local v312 = v_u_13
	table.clear(v312)
	local v313 = v_u_143
	table.clear(v313)
	local v314 = v_u_15
	table.clear(v314)
	v_u_12 = Instance.new("Frame")
	v_u_12.Name = "MapPreviews"
	v_u_12.Size = UDim2.fromOffset(8, 8)
	v_u_12.BackgroundTransparency = 1
	v_u_12.ZIndex = 0
	v_u_12.Interactable = false
	v_u_12.Parent = v_u_308
	v_u_22("RosterTexture", v_u_4.pages[1])
	v_u_22("StarTexture", v_u_2.Assets.Stars)
	local v_u_315 = {}
	local function v_u_322(p316) -- name: check
		-- upvalues: (copy) v_u_315, (copy) p_u_305, (ref) v_u_5
		local v_u_317 = p316.Image
		if v_u_317 == "" or (p316.IsLoaded or not v_u_317:match("^rbxassetid://%d+$")) then
			return
		else
			local v318 = v_u_315[v_u_317]
			if v318 then
				v318[#v318 + 1] = p316
			else
				local v_u_319 = { p316 }
				v_u_315[v_u_317] = v_u_319
				task.delay(0.85, function()
					-- upvalues: (ref) v_u_315, (copy) v_u_317, (ref) p_u_305, (ref) v_u_319, (ref) v_u_5
					v_u_315[v_u_317] = nil
					if p_u_305.Parent then
						for v320 = #v_u_319, 1, -1 do
							local v321 = v_u_319[v320]
							if not v321.Parent or (v321.Image ~= v_u_317 or not v321.Visible) then
								continue
							end
							if not v321.IsLoaded then
								v_u_5.Add(v_u_317, 1)
							end
							return
						end
					end
				end)
			end
		end
	end
	local function v324(p_u_323) -- name: bind
		-- upvalues: (copy) v_u_322
		if p_u_323:IsA("ImageLabel") or p_u_323:IsA("ImageButton") then
			if p_u_323.Image == "" then
				p_u_323:GetPropertyChangedSignal("Image"):Once(function()
					-- upvalues: (ref) v_u_322, (copy) p_u_323
					v_u_322(p_u_323)
				end)
			else
				v_u_322(p_u_323)
			end
		else
			return
		end
	end
	p_u_305.DescendantAdded:Connect(v324)
	if v307 ~= p_u_305 then
		v307.DescendantAdded:Connect(v324)
	end
	v_u_11 = v_u_11 + 1
	local v_u_325 = v_u_11
	local v_u_326 = 2
	task.delay(0.35, function()
		-- upvalues: (copy) p_u_305, (ref) v_u_11, (copy) v_u_325, (ref) v_u_16, (ref) v_u_12, (ref) v_u_22, (copy) v_u_326, (ref) v_u_4
		if p_u_305.Parent and v_u_11 == v_u_325 then
			local v327
			if v_u_16 then
				v327 = true
			else
				local v328 = v_u_12
				if v328 then
					v328 = v_u_12.Parent
				end
				if v328 then
					local v329 = v328.AbsoluteSize
					v327 = v329.X < 950 and true or (v329.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
				else
					v327 = true
				end
			end
			if not v327 then
				v_u_22("AwakeRoster" .. v_u_326, v_u_4.pages[v_u_326])
			end
		end
	end)
	local v_u_330 = 3
	task.delay(0.7, function()
		-- upvalues: (copy) p_u_305, (ref) v_u_11, (copy) v_u_325, (ref) v_u_16, (ref) v_u_12, (ref) v_u_22, (copy) v_u_330, (ref) v_u_4
		if p_u_305.Parent and v_u_11 == v_u_325 then
			local v331
			if v_u_16 then
				v331 = true
			else
				local v332 = v_u_12
				if v332 then
					v332 = v_u_12.Parent
				end
				if v332 then
					local v333 = v332.AbsoluteSize
					v331 = v333.X < 950 and true or (v333.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
				else
					v331 = true
				end
			end
			if not v331 then
				v_u_22("AwakeRoster" .. v_u_330, v_u_4.pages[v_u_330])
			end
		end
	end)
	task.delay(2, function()
		-- upvalues: (copy) p_u_305, (ref) v_u_11, (copy) v_u_325, (ref) v_u_16, (ref) v_u_12, (ref) v_u_22, (ref) v_u_2, (ref) v_u_5
		if p_u_305.Parent and v_u_11 == v_u_325 then
			local v334
			if v_u_16 then
				v334 = true
			else
				local v335 = v_u_12
				if v335 then
					v335 = v_u_12.Parent
				end
				if v335 then
					local v336 = v335.AbsoluteSize
					v334 = v336.X < 950 and true or (v336.Y < 550 and true or game:GetService("UserInputService").TouchEnabled)
				else
					v334 = true
				end
			end
			if not v334 then
				for _, v337 in ipairs({
					"Stats",
					"ItemsPrestige",
					"Equipment",
					"PetEgg"
				}) do
					v_u_22(v337 .. "Texture", v_u_2.Assets[v337])
				end
				v_u_5.Add(v_u_2.Assets.EnemyTechniques, 3)
				return
			end
		end
	end)
end
return v_u_5
-- Path : ReplicatedStorage.ManhwaPixel.BossDropPreview
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = {}
local v_u_5 = Color3.fromHex
local v_u_6 = v_u_5("080F20")
local v_u_7 = v_u_5("13243C")
local v_u_8 = v_u_5("314F70")
local v_u_9 = v_u_5("81E3FA")
local v_u_10 = v_u_5("F2F6FF")
local v_u_11 = Enum.TextXAlignment.Center
local function v_u_19(p12, p13, p14, p15, p16, p17) -- name: box
	-- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_8, (copy) v_u_7
	local v18 = v_u_2.Frame(p12, p13, p14, p15, p16, p17, v_u_6)
	v_u_2.Frame(v18, "Top", 2, 2, p16 - 4, 3, v_u_8)
	v_u_2.Frame(v18, "Interior", 2, 5, p16 - 4, p17 - 7, v_u_7)
	return v18
end
local function v_u_24(p20, p21, p22) -- name: tap
	-- upvalues: (copy) v_u_2
	local v_u_23 = Instance.new("TextButton")
	v_u_23.Name = p21
	v_u_23.Text = ""
	v_u_23.AutoButtonColor = false
	v_u_23.BackgroundTransparency = 1
	v_u_23.Size = UDim2.fromScale(1, 1)
	v_u_23.ZIndex = p20.ZIndex + 12
	v_u_23.Parent = p20
	v_u_2.Actions[v_u_23] = p22
	v_u_23.Activated:Connect(p22)
	v_u_23.Destroying:Connect(function()
		-- upvalues: (ref) v_u_2, (copy) v_u_23
		v_u_2.Actions[v_u_23] = nil
	end)
	return v_u_23
end
function v_u_4.Items(p25, p26) -- name: Items
	-- upvalues: (copy) v_u_1
	local v27 = {}
	if p26.mode == "world" then
		for _, v28 in ipairs(p26.vorakh and v_u_1.WorldEvent.VorakhLoot or v_u_1.WorldEvent.BagLoot) do
			local v29 = v_u_1.WorldEvent.BagOdds(v28.id)
			if v29 <= 0 then
				continue
			end
			local v30 = {
				["gear"] = v_u_1.GearById[v28.id],
				["prob"] = v29
			}
			table.insert(v27, v30)
		end
		if p26.vorakh then
			return v27, 1 - v_u_1.WorldEvent.VorakhOreOdds - v_u_1.WorldEvent.BagOdds(v_u_1.WorldEvent.VorakhPet.id), "world/vorakh"
		else
			return v27, 1, "world/bag"
		end
	else
		local v31 = v_u_1.LootKey(p26)
		if not v31 then
			return v27, 0, ""
		end
		local v32 = v_u_1.DropMultiplier(p25.p)
		local v33, v34 = v_u_1.GearDropOdds(p26, p25.gearDropRules or v_u_1.GearDropDefaults, v32)
		for v35 = #v34, 1, -1 do
			for _, v36 in ipairs(v_u_1.DropPool(v35, v31, p26.diff) or {}) do
				local v37 = v_u_1.GearById[v36]
				local v38 = v_u_1.GearItemChance(v37, v33, v34, v31)
				if v38 <= 0 then
					continue
				end
				table.insert(v27, {
					["gear"] = v37,
					["prob"] = v38
				})
			end
		end
		return v27, v33, v31, v32
	end
end
local function v_u_85(p_u_39, p40, p41, p42, p43, p44, p45, p_u_46, p47) -- name: strip
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_6, (copy) v_u_1, (copy) v_u_5, (copy) v_u_24
	local v48, v49, v50, v_u_51 = v_u_4.Items(p_u_39, p41)
	local v_u_52 = p41.mode == "world" and "PER BAG" or "PER WIN"
	p40:SetAttribute("LootKey", v50)
	p40:SetAttribute("GearChance", v49)
	p40:SetAttribute("DropMultiplier", v_u_51)
	p40:SetAttribute("GearCount", #v48)
	if #v48 == 0 then
		local v53 = v_u_2.C.muted
		local v54 = v_u_3.Text(p40, "NoGear", "NO GEAR", p42, p43, p44, p45, 16, v53 or v_u_10, v_u_11)
		v54.TextWrapped = false
		v54.TextScaled = true
		return v49, v_u_51
	else
		local v55 = p44 / #v48
		local v56 = math.floor(v55) - 4
		local v57 = math.min(p45, v56)
		for v58, v59 in ipairs(v48) do
			local v_u_60 = v59.gear
			local v_u_61 = v59.prob
			local v62 = (v58 - 1) * v55
			local v63 = math.floor(v62)
			local v64 = v58 * v55
			local v65 = math.floor(v64) - v63
			local v_u_66 = v_u_2.Frame(p40, "DropSlot" .. v58, p42 + v63, p43, v65, v57 + (p47 == "below" and 24 or 0), v_u_6)
			v_u_66.BackgroundTransparency = 1
			local v67 = v_u_2.GearArt
			local v68
			if p47 == "side" then
				v68 = 4
			else
				local v69 = (v65 - v57) / 2
				v68 = math.floor(v69)
			end
			v67(v_u_66, v_u_60, v68, 0, v57)
			if p47 == "below" then
				local v70 = v_u_1.DropPercent(v_u_61)
				local v71 = v57 + 2
				local v72 = v65 - 2
				local v73 = v_u_10
				local v74 = v_u_3.Text(v_u_66, "ItemChance", v70, 1, v71, v72, 22, 15, v73 or v_u_10, v_u_11)
				v74.TextWrapped = false
				v74.TextScaled = true
			elseif p47 == "side" then
				local v75 = v57 + 12
				local v76 = v_u_2.DivineView.gear(v_u_60)
				local v77 = v65 - v75 - 5
				local v78 = v_u_5(v_u_1.GearTier(v_u_60).color):Lerp(v_u_10, 0.25)
				local v79 = v_u_3.Text(v_u_66, "ItemName", v76, v75, 0, v77, 29, 16, v78 or v_u_10, v_u_11)
				v79.TextWrapped = false
				v79.TextScaled = true
				local v80 = v_u_1.DropPercent(v_u_61)
				local v81 = v65 - v75 - 5
				local v82 = v_u_10
				local v83 = v_u_3.Text(v_u_66, "ItemChance", v80, v75, 30, v81, 24, 17, v82 or v_u_10, v_u_11)
				v83.TextWrapped = false
				v83.TextScaled = true
			end
			local v84 = v_u_24(v_u_66, "InspectDrop_" .. v_u_60.id, function()
				-- upvalues: (copy) v_u_66, (copy) p_u_39, (copy) v_u_60, (copy) v_u_61, (copy) v_u_52, (copy) p_u_46, (copy) v_u_51
				if v_u_66.Parent then
					if p_u_39.audio then
						p_u_39.audio:Play("open")
					end
					require(script.Parent.BossLootView).Piece(p_u_39, v_u_60, v_u_61, v_u_52, p_u_46, v_u_51)
				end
			end)
			v84:SetAttribute("GearName", v_u_2.DivineView.gear(v_u_60))
			v84:SetAttribute("Chance", v_u_61)
		end
		return v49, v_u_51
	end
end
function v_u_4.Element(p86, p87, p88, p89) -- name: Element
	-- upvalues: (copy) v_u_19, (copy) v_u_85, (copy) v_u_1, (copy) v_u_9, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_2
	local v90 = v_u_19(p87, "ElementDrops", 515, 342, 365, 128)
	local v91, v92 = v_u_85(p86, v90, {
		["mode"] = "element",
		["waveBoss"] = true,
		["element"] = nil,
		["wave"] = 1,
		["element"] = p88
	}, 6, 34, 353, 63, p89, "below")
	local v93 = "GEAR / WIN  " .. v_u_1.DropPercent(v91) .. (v92 and " (\195\151" .. v92 .. ")" or "")
	local v94 = v_u_9
	local v95 = v_u_3.Text(v90, "GearChance", v93, 5, 5, 355, 27, 18, v94 or v_u_10, v_u_11)
	v95.TextWrapped = false
	v95.TextScaled = true
	local v96 = v_u_1.SingleWaveWins.element
	local v97 = v_u_19(p87, "WinRewards", 346, 181, 532, 44)
	local v98 = (p86.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\153\224\184\176 " or "WIN ") .. v_u_1.GemBonusLabel(p86.p)
	local v99 = v_u_9
	local v100 = v_u_3.Text(v97, "Base", v98, 5, 6, 130, 34, 15, v99 or v_u_10, v_u_11)
	v100.TextWrapped = false
	v100.TextScaled = true
	v_u_2.Gem(v97, false, 145, 8, 27)
	local v101 = v_u_2.Integer(v_u_1.SingleWinGems(p86.p, "element"))
	local v102 = v_u_10
	local v103 = v_u_3.Text(v97, "Gems", v101, 178, 6, 90, 34, 17, v102 or v_u_10, v_u_11)
	v103.TextWrapped = false
	v103.TextScaled = true
	v_u_2.Icon(v97, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 288, 8, 29)
	local v104 = v_u_2.Integer(v96.ore)
	local v105 = v_u_10
	local v106 = v_u_3.Text(v97, "Ore", v104, 322, 6, 62, 34, 17, v105 or v_u_10, v_u_11)
	v106.TextWrapped = false
	v106.TextScaled = true
	v_u_2.Icon(v97, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 410, 8, 29)
	local v107 = v_u_10
	local v108 = v_u_3.Text(v97, "Crests", "10", 444, 6, 62, 34, 17, v107 or v_u_10, v_u_11)
	v108.TextWrapped = false
	v108.TextScaled = true
end
function v_u_4.Rush(p109, p110, p111, p112, p113) -- name: Rush
	-- upvalues: (copy) v_u_19, (copy) v_u_85, (copy) v_u_10, (copy) v_u_3, (copy) v_u_11, (copy) v_u_1, (copy) v_u_9
	local v114 = {
		["mode"] = "rush",
		["waveBoss"] = true,
		["wave"] = nil,
		["wave"] = p111
	}
	if p112 then
		v_u_85(p109, v_u_19(p110, "RushDrops", 6, 231, 294, 82), v114, 5, 10, 284, 63, p113)
	else
		local v115 = v_u_19(p110, "RushDrops", 405, 42, 448, 55)
		local v116, v117 = v_u_85(p109, v115, v114, 218, 5, 224, 46, p113)
		local v118 = "BOSS " .. p111 .. " / GEAR"
		local v119 = v_u_10
		local v120 = v_u_3.Text(v115, "Heading", v118, 5, 2, 210, 26, 16, v119 or v_u_10, v_u_11)
		v120.TextWrapped = false
		v120.TextScaled = true
		local v121 = v_u_1.DropPercent(v116) .. " PER WIN (\195\151" .. v117 .. ")"
		local v122 = v_u_9
		local v123 = v_u_3.Text(v115, "GearChance", v121, 5, 28, 210, 26, 15, v122 or v_u_10, v_u_11)
		v123.TextWrapped = false
		v123.TextScaled = true
	end
end
function v_u_4.Raid(p_u_124, p125, p_u_126, p_u_127) -- name: Raid
	-- upvalues: (copy) v_u_1, (copy) v_u_19, (copy) v_u_85, (copy) v_u_10, (copy) v_u_3, (copy) v_u_11, (copy) v_u_9, (copy) v_u_5, (copy) v_u_2, (copy) v_u_24
	local v_u_128 = v_u_1.RaidDifficulties[p_u_127]
	local v129 = v_u_19(p125, "RaidDrops", 20, 496, 752, 75)
	local function v_u_130()
		-- upvalues: (copy) p_u_124, (copy) p_u_126, (copy) p_u_127
		p_u_124:Raid(p_u_126, p_u_127)
	end
	local v131, v132 = v_u_85(p_u_124, v129, {
		["mode"] = "raid",
		["raidHero"] = nil,
		["diff"] = nil,
		["waveBoss"] = true,
		["raidHero"] = p_u_126,
		["diff"] = v_u_128.id
	}, 155, 8, 588, 59, v_u_130)
	local v133 = v_u_10
	local v134 = v_u_3.Text(v129, "Heading", "GEAR / WIN", 6, 5, 144, 31, 17, v133 or v_u_10, v_u_11)
	v134.TextWrapped = false
	v134.TextScaled = true
	local v135 = v_u_1.DropPercent(v131) .. (v132 and " (\195\151" .. v132 .. ")" or "")
	local v136 = v_u_9
	local v137 = v_u_3.Text(v129, "GearChance", v135, 6, 36, 144, 30, 19, v136 or v_u_10, v_u_11)
	v137.TextWrapped = false
	v137.TextScaled = true
	local v138 = v_u_19(p125, "RaidMedalPreview", 782, 496, 318, 75)
	local v139 = v_u_1.RaidBosses[p_u_126].medals
	local v140 = v_u_10
	local v141 = v_u_3.Text(v138, "Heading", "MEDALS", 5, 8, 125, 29, 16, v140 or v_u_10, v_u_11)
	v141.TextWrapped = false
	v141.TextScaled = true
	local v142 = v_u_1.DropPercent(v_u_128.medalRate) .. " EACH"
	local v143 = v_u_5("FFB4E4")
	local v144 = v_u_3.Text(v138, "MedalChance", v142, 5, 36, 125, 29, 16, v143 or v_u_10, v_u_11)
	v144.TextWrapped = false
	v144.TextScaled = true
	local v145 = #v139
	local v146 = 180 / math.max(1, v145)
	local v147 = math.floor(v146) - 2
	local v148 = math.min(63, v147)
	for v149, v150 in ipairs(v139) do
		local v151 = v_u_2.MedalArt
		local v152 = 132 + (v149 - 0.5) * v146 - v148 / 2
		local v153 = math.floor(v152)
		local v154 = (75 - v148) / 2
		v151(v138, v150, v153, math.floor(v154), v148)
	end
	v_u_24(v138, "InspectMedals", function()
		-- upvalues: (copy) p_u_124, (copy) p_u_126, (copy) v_u_128, (copy) v_u_130
		p_u_124:RaidDrops(p_u_126, v_u_128.id, v_u_130)
	end)
end
function v_u_4.World(p_u_155, p156, p157) -- name: World
	-- upvalues: (copy) v_u_19, (copy) v_u_9, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_85, (copy) v_u_2, (copy) v_u_1
	local v158 = v_u_19(p156, "WorldBagPreview", 24, 618, 1052, 76)
	if p157 then
		local v159 = p_u_155.gui:GetAttribute("ThaiText")
		local v160 = v_u_9
		local v161 = v_u_3.Text(v158, "Heading", v159 and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH CACHE", 6, 9, 179, 27, 19, v160 or v_u_10, v_u_11)
		v161.TextWrapped = false
		v161.TextScaled = true
		local v162 = v_u_10
		local v163 = v_u_3.Text(v158, "BagCount", v159 and "\224\184\170\224\184\184\224\185\136\224\184\161 1 \224\184\138\224\184\180\224\185\137\224\184\153" or "1 ROLL", 6, 37, 179, 27, 17, v162 or v_u_10, v_u_11)
		v163.TextWrapped = false
		v163.TextScaled = true
		v_u_85(p_u_155, v158, {
			["mode"] = "world",
			["vorakh"] = true
		}, 190, 3, 560, 45, function()
			-- upvalues: (copy) p_u_155
			p_u_155:WorldBoss()
		end, "below")
		local v164 = require(script.Parent.EclipsePet)
		local v165 = v_u_2.PetTile(v158, 752, 7, 60, v164.def.r)
		v_u_2.PetForms.Apply(v_u_2.Icon(v165, v_u_1.Assets.Icons, 2, 0, 0, v165.Size.X.Offset), v164.def, false)
		local v166 = v_u_2.DivineView.title("pet", v164.def.id, v159 and "\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163\224\184\132\224\184\163\224\184\178\224\184\170" or "ECLIPSE WYRM") .. " " .. v_u_1.DropPercent(v_u_1.WorldEvent.BagOdds(v_u_1.WorldEvent.VorakhPet.id))
		local v167 = v_u_9
		local v168 = v_u_3.Text(v158, "CachePet", v166, 814, 8, 230, 28, 16, v167 or v_u_10, v_u_11)
		v168.TextWrapped = false
		v168.TextScaled = true
		local v169 = (v159 and "\224\185\129\224\184\163\224\185\136 100 " or "100 ORE ") .. v_u_1.DropPercent(v_u_1.WorldEvent.VorakhOreOdds)
		local v170 = v_u_10
		local v171 = v_u_3.Text(v158, "CacheOre", v169, 814, 38, 230, 26, 16, v170 or v_u_10, v_u_11)
		v171.TextWrapped = false
		v171.TextScaled = true
	else
		local v172 = v_u_9
		local v173 = v_u_3.Text(v158, "Heading", "PER BAG", 6, 9, 179, 27, 19, v172 or v_u_10, v_u_11)
		v173.TextWrapped = false
		v173.TextScaled = true
		local v174 = v_u_10
		local v175 = v_u_3.Text(v158, "BagCount", "1 PIECE", 6, 37, 179, 27, 17, v174 or v_u_10, v_u_11)
		v175.TextWrapped = false
		v175.TextScaled = true
		v_u_85(p_u_155, v158, {
			["mode"] = "world"
		}, 190, 10, 852, 56, function()
			-- upvalues: (copy) p_u_155
			p_u_155:WorldBoss()
		end, "side")
	end
end
function v_u_4.Dungeon(p_u_176, p177, p_u_178) -- name: Dungeon
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_19, (copy) v_u_2, (copy) v_u_6, (copy) v_u_9, (copy) v_u_10, (copy) v_u_11, (copy) v_u_85
	local v179 = p_u_178 > 2
	local v180 = require(script.Parent.UD1RiftData)
	local v181 = require(script.Parent.UD1Locale)
	local v182 = v_u_1.UD1Studio
	if v182 then
		v182 = require(script.Parent.UD1InventoryArt)
	end
	local v183 = v_u_3.Frame(p177, "DungeonBosses", 24, 164, 892, 208)
	for v184, v185 in ipairs(v_u_1.DungeonActs) do
		local v186 = v184 * 5
		local v187 = v_u_19(v183, "FloorDrops" .. v184, (v184 - 1) * 224, 0, 218, 208)
		local v188 = v_u_2.Frame(v187, "Scene", 4, 5, 210, 117, v_u_6)
		v188.ClipsDescendants = true
		if v182 then
			local v189 = v182.draw(v188, "Stage", v184 + (p_u_178 == 4 and 5 or 0), 0, 0, 210, "stages")
			v189.Size = UDim2.fromOffset(210, 117)
			v189.ScaleType = Enum.ScaleType.Crop
			v189.ImageColor3 = Color3.fromRGB(131, 150, 173)
		end
		local v190 = v180.boss[v184]
		if not v179 and v_u_1.Enemies[v185.boss].name:upper() ~= v190:upper() then
			v190 = v_u_1.Enemies[v185.boss].name
		end
		local v191 = v181.word(p_u_176, v190):upper()
		for v192 = 1, 2 do
			local v193 = v192 == 1 and 0 or 148
			local v194
			if v179 then
				local v195 = v180.floors[v186 - 4][v192]
				v194 = v182.draw(v188, "Enemy" .. v192, (v195 - 1) % 20 + 1, v193, 53, 62, p_u_178 == 4 and "abyss" or "night")
			else
				v194 = v_u_2.EnemyArt(v188, v185.roster[v192], v193, 53, 62, 61)
			end
			v194.Name = "Enemy" .. v192
			v194.ZIndex = v188.ZIndex + 2
		end
		local v196
		if v179 then
			v196 = v182.draw(v188, "Boss" .. v184, v184 + (p_u_178 == 4 and 5 or 0), 46, 0, 118, "big")
		else
			v196 = v_u_2.EnemyArt(v188, v185.boss, 44, 1, 122, 114)
			v196.Name = "Boss" .. v184
		end
		v196.ZIndex = v188.ZIndex + 3
		local v197 = v_u_2.Frame(v188, "Floor", 0, 0, 52, 27, v_u_6)
		v197.ZIndex = v196.ZIndex + 1
		local v198 = (p_u_176.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\177\224\185\137\224\184\153 " or "F") .. v186
		local v199 = v_u_9
		local v200 = v_u_3.Text(v197, "Number", v198, 1, 0, 50, 27, 15, v199 or v_u_10, v_u_11)
		v200.TextWrapped = false
		v200.TextScaled = true
		local v201 = v_u_2.Frame(v187, "NamePlate", 4, 122, 210, 29, v_u_6)
		local v202 = {
			["mode"] = "dungeon",
			["waveBoss"] = true,
			["wave"] = nil,
			["diff"] = nil,
			["wave"] = v186,
			["diff"] = v179 and 2 or p_u_178
		}
		if v179 then
			local v203 = v_u_2.C.gold
			local v204 = v_u_3.Text(v201, "FloorBoss", v191, 2, 0, 206, 29, 16, v203 or v_u_10, v_u_11)
			v204.TextWrapped = false
			v204.TextScaled = true
			local v205 = v_u_1.BattleGems(p_u_176.p, v_u_1.RiftGems(p_u_178 - 2, v186))
			v_u_2.Gem(v187, false, 10, 160, 36)
			local v206 = v_u_2.Integer(v205)
			local v207 = v_u_9
			local v208 = v_u_3.Text(v187, "WaveGems", v206, 47, 155, 68, 47, 17, v207 or v_u_10, v_u_11)
			v208.TextWrapped = false
			v208.TextScaled = true
			v_u_2.Icon(v187, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 121, 160, 36)
			local v209 = "+" .. v_u_1.WaveOre.boss
			local v210 = v_u_10
			local v211 = v_u_3.Text(v187, "WaveOre", v209, 158, 155, 54, 47, 17, v210 or v_u_10, v_u_11)
			v211.TextWrapped = false
			v211.TextScaled = true
		else
			local v212, v213 = v_u_85(p_u_176, v187, v202, 5, 155, 208, 48, function()
				-- upvalues: (copy) p_u_176, (copy) p_u_178
				p_u_176.dungeonDiff = p_u_178
				p_u_176:DungeonMenu(p_u_178)
			end)
			local v214 = v_u_2.C.gold
			local v215 = v_u_3.Text(v201, "FloorBoss", v191, 3, 0, 127, 29, 15, v214 or v_u_10, v_u_11)
			v215.TextWrapped = false
			v215.TextScaled = true
			local v216 = v_u_1.DropPercent(v212) .. (v213 and " (\195\151" .. v213 .. ")" or "")
			local v217 = v_u_9
			local v218 = v_u_3.Text(v201, "Chance", v216, 132, 0, 75, 29, 15, v217 or v_u_10, v_u_11)
			v218.TextWrapped = false
			v218.TextScaled = true
		end
	end
	return v183
end
function v_u_4.ElementInfo(p219, p220, p221, p222) -- name: ElementInfo
	-- upvalues: (copy) v_u_19, (copy) v_u_9, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_85, (copy) v_u_2, (copy) v_u_8, (copy) v_u_1
	local v223 = v_u_19(p220, "ElementInfoDrops", 28, 354, 704, 119)
	local v224 = v_u_9
	local v225 = v_u_3.Text(v223, "Inspect", "TAP FOR STATS", 9, 6, 349, 24, 16, v224 or v_u_10, v_u_11)
	v225.TextWrapped = false
	v225.TextScaled = true
	v_u_85(p219, v223, {
		["mode"] = "element",
		["element"] = nil,
		["waveBoss"] = true,
		["wave"] = 1,
		["element"] = p221
	}, 8, 32, 351, 58, p222, "below")
	v_u_2.Frame(v223, "Rule", 367, 14, 2, 91, v_u_8)
	local v226 = v_u_9
	local v227 = v_u_3.Text(v223, "Bonus", "BONUS ROLLS", 376, 6, 320, 24, 16, v226 or v_u_10, v_u_11)
	v227.TextWrapped = false
	v227.TextScaled = true
	v_u_2.EggTile(v223, "egg", 390, 32, 36)
	local v228 = v_u_1.DropPercent(v_u_1.PetEggDropChance) .. " / WIN"
	local v229 = v_u_3.Text(v223, "Egg", v228, 434, 32, 255, 36, 16, v_u_10, v_u_11)
	v229.TextWrapped = false
	v229.TextScaled = true
	v_u_2.Icon(v223, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 390, 73, 36)
	local v230 = v_u_1.DropPercent(v_u_1.CrestDropChance) .. " / ENEMY"
	local v231 = v_u_3.Text(v223, "Crest", v230, 434, 73, 255, 36, 16, v_u_10, v_u_11)
	v231.TextWrapped = false
	v231.TextScaled = true
end
function v_u_4.RaidMaterials(_, p232, p233) -- name: RaidMaterials
	-- upvalues: (copy) v_u_1, (copy) v_u_19, (copy) v_u_9, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_2
	local v234 = v_u_1.RaidScroll(p233.id)
	local v235 = v_u_19(p232, "RaidMaterials", 0, 81, 444, 31)
	local v236 = v_u_9
	local v237 = v_u_3.Text(v235, "WinItems", "ON WIN", 4, 1, 113, 29, 16, v236 or v_u_10, v_u_11)
	v237.TextWrapped = false
	v237.TextScaled = true
	v_u_2.Icon(v235, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 122, 3, 26)
	local v238 = "+" .. p233.ore
	local v239 = v_u_3.Text(v235, "Ore", v238, 149, 1, 79, 29, 16, v_u_10, v_u_11)
	v239.TextWrapped = false
	v239.TextScaled = true
	v_u_2.Icon(v235, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork["scroll_" .. v234.kind], 235, 3, 26)
	local v240 = "SCROLL " .. string.upper(v234.kind) .. " x" .. v234.count
	local v241 = v_u_3.Text(v235, "Scroll", v240, 263, 1, 175, 29, 15, v_u_10, v_u_11)
	v241.TextWrapped = false
	v241.TextScaled = true
	return v235
end
function v_u_4.FloorClear(p242, p243, p244) -- name: FloorClear
	-- upvalues: (copy) v_u_1, (copy) v_u_19, (copy) v_u_2, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_9
	local v245 = p244 > 2
	local v246 = v_u_1.DungeonTiers[v245 and 2 or p244]
	local v247 = v_u_19(p243, "FloorClear", 24, 380, 892, 58)
	local v248 = p242.gui:GetAttribute("ThaiText") and "\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\184\138\224\184\177\224\185\137\224\184\153 20" or "F20 BONUS"
	local v249 = v_u_2.C.gold
	local v250 = v_u_3.Text(v247, "Clear", v248, 6, 5, 151, 48, 17, v249 or v_u_10, v_u_11)
	v250.TextWrapped = false
	v250.TextScaled = true
	local v251 = v_u_2.Integer(v_u_1.BattleGems(p242.p, v245 and v_u_1.RiftGems(p244 - 2) or v246.gems))
	local v252 = v_u_3.Frame(v247, "Gems", 173, 5, 138, 48)
	v_u_2.Gem(v252, false, 0, 5, 38)
	local v253 = v_u_9 or v_u_10
	local v254 = v_u_3.Text(v252, "Value", v251, 40, 0, 97, 48, 18, v253 or v_u_10, v_u_11)
	v254.TextWrapped = false
	v254.TextScaled = true
	local v255 = v_u_2.Integer(v246.ore)
	local v256 = v_u_3.Frame(v247, "Ore", v245 and 330 or 372, 5, 114, 48)
	v_u_2.Icon(v256, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore or v_u_1.ItemArtwork.crest, 0, 5, 38)
	local v257 = v_u_10
	local v258 = v_u_3.Text(v256, "Value", v255, 40, 0, 73, 48, 18, v257 or v_u_10, v_u_11)
	v258.TextWrapped = false
	v258.TextScaled = true
	local v259 = "+" .. v246.crest
	local v260 = v_u_3.Frame(v247, "Crests", v245 and 452 or 545, 5, 110, 48)
	v_u_2.Icon(v260, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 0, 5, 38)
	local v261 = v_u_10
	local v262 = v_u_3.Text(v260, "Value", v259, 40, 0, 69, 48, 18, v261 or v_u_10, v_u_11)
	v262.TextWrapped = false
	v262.TextScaled = true
	if v245 then
		local v263 = "+" .. require(script.Parent.UD1RiftData).drops[p244 - 2]
		local v264 = v_u_3.Frame(v247, "RiftToken", 572, 5, 95, 48)
		require(script.Parent.UD1InventoryArt).draw(v264, "RiftToken", 19, 0, 4, 40, "big")
		local v265 = v_u_10
		local v266 = v_u_3.Text(v264, "Value", v263, 40, 0, 54, 48, 18, v265 or v_u_10, v_u_11)
		v266.TextWrapped = false
		v266.TextScaled = true
		local v267 = p242.p.rift and p242.p.rift.egg and (p242.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\177\224\184\154\224\184\167\224\184\177\224\184\153\224\184\153\224\184\181\224\185\137\224\185\129\224\184\165\224\185\137\224\184\167" or "CLAIMED") or (p242.gui:GetAttribute("ThaiText") and "1 \224\184\149\224\185\136\224\184\173\224\184\167\224\184\177\224\184\153" or "1 / DAY")
		local v268 = v_u_3.Frame(v247, "RiftEgg", 678, 5, 207, 48)
		require(script.Parent.UD1InventoryArt).draw(v268, "RiftEgg", 28, 0, 4, 40, "main")
		local v269 = v_u_10
		local v270 = v_u_3.Text(v268, "Value", v267, 40, 0, 166, 48, 18, v269 or v_u_10, v_u_11)
		v270.TextWrapped = false
		v270.TextScaled = true
	else
		local v271 = "x" .. v246.egg
		local v272 = v_u_3.Frame(v247, "Egg", 711, 5, 119, 48)
		v_u_2.EggTile(v272, "egg", 0, 5, 38)
		local v273 = v_u_10
		local v274 = v_u_3.Text(v272, "Value", v271, 40, 0, 78, 48, 18, v273 or v_u_10, v_u_11)
		v274.TextWrapped = false
		v274.TextScaled = true
	end
end
return v_u_4
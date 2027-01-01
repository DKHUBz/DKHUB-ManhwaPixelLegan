-- Path : ReplicatedStorage.ManhwaPixel.MobileEquipment
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local function v_u_11(p5, p6) -- name: wearer
	for v7, v8 in pairs(p5.heroes) do
		for v9, v10 in ipairs(v8.gear) do
			if v10 ~= p6 then
				continue
			end
			return v7, v9
		end
	end
end
local function v_u_13(p12) -- name: stats
	-- upvalues: (copy) v_u_1
	return v_u_1.GearValues(p12)
end
local v_u_14 = {
	["hp"] = "HP",
	["atk"] = "ATK",
	["spd"] = "INTERVAL",
	["crit"] = "CRIT",
	["en"] = "ENERGY",
	["sp"] = "SPECIAL",
	["ls"] = "LIFESTEAL",
	["dr"] = "DEFENSE",
	["dodge"] = "DODGE"
}
local function v_u_43(p15, p16, p17, p18, p19) -- name: statRows
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_14
	local v20 = 0
	local v21 = v_u_1.GearValues(p16)
	if p19 then
		p19 = v_u_1.GearValues(p19)
	end
	for _, v22 in ipairs({
		"hp",
		"atk",
		"spd",
		"crit",
		"en",
		"sp",
		"ls",
		"dr",
		"dodge"
	}) do
		if not (v21[v22] or p19 and p19[v22]) then
			continue
		end
		local v23 = v_u_2.Panel(p15, "GearStat_" .. v22, 0, p17 + v20 * 54, p18, 48, v_u_3.line)
		v_u_2.Icon(v23, v_u_1.Assets.Stats, v_u_1.StatIcons[v_u_14[v22]], 5, 4, 28)
		local v24 = v22 == "spd" and "ATTACK SPEED" or v_u_14[v22]
		local v25 = p18 * 0.43
		local v26 = v_u_3.muted
		v_u_2.Text(v23, v24, 45, 0, v25, 33, 16, v26).TextSize = 16
		local v27 = "+"
		local v28 = v21[v22] or 0
		local v29, v30, v31, v32, v33
		if v22 == "hp" or v22 == "atk" then
			local v34 = math.round(v28)
			v29 = tostring(v34)
			if v29 then
				v30 = v27 .. v29
				v31 = p18 * 0.47
				v32 = p18 * 0.22
				v33 = v_u_3.cyan
				v_u_2.Text(v23, v30, v31, 0, v32, 33, 18, v33).TextSize = 18
				if p19 then
					::l15::
					local v35 = (v21[v22] or 0) - (p19[v22] or 0)
					local v36 = v35 >= 0 and "+" or ""
					local v37, v38, v39, v40, v41
					if v22 == "hp" or v22 == "atk" then
						local v42 = math.round(v35)
						v37 = tostring(v42)
						if v37 then
							v38 = v36 .. v37
							v39 = p18 * 0.72
							v40 = p18 * 0.24 - 14
							v41 = v35 >= 0 and v_u_3.green or v_u_3.red
							v_u_2.Text(v23, v38, v39, 0, v40, 33, 17, v41).TextSize = 17
						else
							v37 = string.format("%.1f%%", v35 * 100)
							v38 = v36 .. v37
							v39 = p18 * 0.72
							v40 = p18 * 0.24 - 14
							v41 = v35 >= 0 and v_u_3.green or v_u_3.red
							v_u_2.Text(v23, v38, v39, 0, v40, 33, 17, v41).TextSize = 17
						end
					else
						v37 = string.format("%.1f%%", v35 * 100)
						v38 = v36 .. v37
						v39 = p18 * 0.72
						v40 = p18 * 0.24 - 14
						v41 = v35 >= 0 and v_u_3.green or v_u_3.red
						v_u_2.Text(v23, v38, v39, 0, v40, 33, 17, v41).TextSize = 17
					end
					v20 = v20 + 1
				else
					v20 = v20 + 1
				end
			else
				v29 = string.format("%.1f%%", v28 * 100)
				v30 = v27 .. v29
				v31 = p18 * 0.47
				v32 = p18 * 0.22
				v33 = v_u_3.cyan
				v_u_2.Text(v23, v30, v31, 0, v32, 33, 18, v33).TextSize = 18
				if p19 then
					goto l15
				end
				v20 = v20 + 1
			end
		else
			v29 = string.format("%.1f%%", v28 * 100)
			v30 = v27 .. v29
			v31 = p18 * 0.47
			v32 = p18 * 0.22
			v33 = v_u_3.cyan
			v_u_2.Text(v23, v30, v31, 0, v32, 33, 18, v33).TextSize = 18
			if p19 then
				goto l15
			end
			v20 = v20 + 1
		end
	end
	return p17 + v20 * 54
end
function v4.Attach(p44) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_11, (copy) v_u_43, (copy) v_u_13
	local v_u_45 = p44.Inventory
	function p44.Inventory(p_u_46, p47) -- name: Inventory
		-- upvalues: (copy) v_u_45, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
		if not p_u_46:UseCompactLayout() then
			return v_u_45(p_u_46, p47)
		end
		local v48 = (not p47 and (p_u_46.mobileInventoryList and p_u_46.mobileInventoryList.Parent) and true or false) and p_u_46.mobileInventoryList.CanvasPosition.Y or (p_u_46.mobileInventoryY or 0)
		local v49, v_u_50, v51 = p_u_46:MobileModal("INVENTORY")
		p_u_46.modalPage = "inventory_mobile"
		p_u_46.mobileInventoryList = v_u_50
		local v_u_52 = {
			{ "all", "ALL" },
			{ "eggs", "EGGS & BAGS" },
			{ "fighters", "FIGHTERS" },
			{ "consumables", "CONSUMABLES" },
			{ "materials", "MATERIALS" },
			{ "gear", "GEAR" }
		}
		local v53 = p_u_46.inventoryFilter or "all"
		local v_u_54 = 1
		local v55 = p47 and 0 or v48
		for v56, v57 in ipairs(v_u_52) do
			if v57[1] ~= v53 then
				continue
			end
			v_u_54 = v56
		end
		local v58 = (v51 - 40) / 3
		local v59 = v_u_52[v_u_54][2]
		local v60 = v_u_3.blue
		local v61, _ = v_u_2.Button(v49, v59, 12, 102, v58, 56, function()
			-- upvalues: (copy) p_u_46, (copy) v_u_52, (ref) v_u_54
			p_u_46.inventoryFilter = v_u_52[v_u_54 % #v_u_52 + 1][1]
			p_u_46:Inventory(true)
		end, v60, "MobileInventoryCategory")
		v61.TextSize = 18
		local v62 = p_u_46.inventoryCommon and "COMMON FIRST" or "RAREST FIRST"
		local v63 = 20 + v58
		local v64 = v_u_3.purple
		local v65, _ = v_u_2.Button(v49, v62, v63, 102, v58, 56, function()
			-- upvalues: (copy) p_u_46
			p_u_46.inventoryCommon = not p_u_46.inventoryCommon
			p_u_46:Inventory(true)
		end, v64, "MobileInventorySort")
		v65.TextSize = 18
		local v66 = 28 + v58 * 2
		local v67 = v_u_3.gold
		local v68, _ = v_u_2.Button(v49, "BLACKSMITH", v66, 102, v58, 56, function()
			-- upvalues: (copy) p_u_46
			p_u_46:Smith()
		end, v67, "MobileInventoryForge")
		v68.TextSize = 18
		local v69 = {}
		for _, v70 in ipairs(p_u_46:InventoryItems()) do
			if not v_u_1.InBagTab(v53, v70) then
				continue
			end
			table.insert(v69, v70)
		end
		local v71 = 0
		for _ in pairs(p_u_46.p.gear) do
			v71 = v71 + 1
		end
		local _, v72 = v_u_1.GearCounts(p_u_46.p)
		local v73 = v51 >= 620
		local v74 = "GEAR " .. v71 .. " / " .. v_u_1.GearCapacity(p_u_46.p) .. " / STORED " .. v72
		local v75 = v51 - 32
		local v76 = v72 > 0 and v_u_3.gold or v_u_3.line
		local v77, _ = v_u_2.Button(v_u_50, v74, 0, 0, v75, 56, function()
			-- upvalues: (copy) p_u_46
			p_u_46:GearStorage()
		end, v76, "MobileOpenGearStorage")
		v77.TextSize = 18
		local v78 = v73 and 2 or 1
		local v79 = (v51 - 32 - (v78 - 1) * 10) / v78
		for v80, v_u_81 in ipairs(v69) do
			local v82 = (v80 - 1) / v78
			local v83 = math.floor(v82) * 164 + 74
			local _, v84 = v_u_2.Button(v_u_50, "", (v80 - 1) % v78 * (v79 + 10), v83, v79, 154, function()
				-- upvalues: (copy) p_u_46, (copy) v_u_50, (copy) v_u_81
				p_u_46.mobileInventoryY = v_u_50.CanvasPosition.Y
				if v_u_81.category == "gear" then
					p_u_46.mobileEquipKey = nil
					p_u_46:GearDetail(v_u_81.id:sub(6))
				else
					p_u_46:MobileItem(v_u_81.id)
				end
			end, v_u_81.r > 0 and Color3.fromHex((v_u_81.gear and v_u_1.GearTier(v_u_1.GearById[v_u_81.gear.def]) or v_u_1.Rarity[v_u_81.r]).color) or v_u_3.line, "MobileInventory_" .. v_u_81.id)
			v_u_2.ItemSurface(v84, v_u_81.r, v_u_81.category == "gear")
			if v_u_81.category == "gear" then
				v_u_2.GearArt(v84, v_u_1.GearById[p_u_46.p.gear[v_u_81.id:sub(6)].def], 7, 16, 94, p_u_46.p.gear[v_u_81.id:sub(6)])
			else
				v_u_2.ItemArt(v84, v_u_81, 7, 16, 94)
			end
			local v85 = v_u_81.name
			local v86 = v79 - 139
			local v87 = v_u_3.silver
			v_u_2.Text(v84, v85, 114, 7, v86, 52, 18, v87).TextSize = 18
			local v88 = "x" .. v_u_2.Number(v_u_81.count)
			local v89 = v79 - 139
			local v90 = v_u_3.gold
			v_u_2.Text(v84, v88, 114, 65, v89, 27, 18, v90).TextSize = 18
			local v91 = v_u_81.equipped and "EQUIPPED" or (v_u_81.r > 0 and ((v_u_81.gear and v_u_1.GearTier(v_u_1.GearById[v_u_81.gear.def]) or v_u_1.Rarity[v_u_81.r]).name or "COMMON") or "COMMON")
			local v92 = v79 - 139
			local v93 = v_u_81.equipped and v_u_3.green or v_u_3.muted
			v_u_2.Text(v84, v91, 114, 103, v92, 27, 15, v93).TextSize = 15
		end
		if #v69 == 0 then
			local v94 = v53 == "fighters" and "NO FIGHTER ITEMS YET" or "NO ITEMS IN THIS CATEGORY"
			local v95 = v51 - 64
			local v96 = v_u_3.muted
			v_u_2.Text(v_u_50, v94, 8, 74, v95, 76, 19, v96).TextSize = 19
		end
		local v97 = UDim2.fromOffset
		local v98 = #v69 / v78
		local v99 = math.ceil(v98) * 164
		v_u_50.CanvasSize = v97(0, math.max(76, v99) + 74 + 8)
		local v100 = Vector2.new
		local v101 = v_u_50.CanvasSize.Y.Offset - v_u_50.AbsoluteSize.Y
		local v102 = math.max(0, v101)
		v_u_50.CanvasPosition = v100(0, (math.clamp(v55, 0, v102)))
		p_u_46.mobileInventoryY = v55
		function p_u_46.nativeReflow()
			-- upvalues: (copy) p_u_46
			p_u_46:Inventory()
		end
	end
	function p44.MobileItem(p_u_103, p_u_104) -- name: MobileItem
		-- upvalues: (ref) v_u_3, (ref) v_u_2
		local v105 = nil
		for _, v106 in ipairs(p_u_103:InventoryItems()) do
			if v106.id ~= p_u_104 then
				continue
			end
			v105 = v106
		end
		if not v105 then
			return p_u_103:Inventory()
		end
		local v107, v108, v109 = p_u_103:MobileModal(v105.name)
		p_u_103.modalPage = "item_mobile"
		local v110 = v109 - 24
		local v111 = v_u_3.blue
		local v112, _ = v_u_2.Button(v107, "< INVENTORY", 12, 102, v110, 56, function()
			-- upvalues: (copy) p_u_103
			p_u_103:Inventory()
		end, v111, "MobileItemBack")
		v112.TextSize = 18
		if v105.gear then
			v_u_2.ItemArt(v108, v105, 8, 6, 128)
		else
			local v113 = v_u_2.ItemTile(v108, 8, 6, 128, v105.r)
			v_u_2.ItemArt(v113, v105, 5, 5, 112)
		end
		local v114 = v105.name
		local v115 = v109 - 204
		local v116 = v_u_3.silver
		v_u_2.Text(v108, v114, 154, 5, v115, 64, 22, v116).TextSize = 22
		local v117 = "OWNED " .. v105.count
		local v118 = v109 - 204
		local v119 = v_u_3.gold
		v_u_2.Text(v108, v117, 154, 77, v118, 32, 19, v119).TextSize = 19
		local v120 = v105.info
		local v121 = v109 - 64
		local v122 = v_u_3.silver
		v_u_2.Text(v108, v120, 8, 152, v121, 100, 18, v122).TextSize = 18
		local v123 = "FROM: " .. v105.source
		local v124 = v109 - 64
		local v125 = v_u_3.cyan
		v_u_2.Text(v108, v123, 8, 264, v124, 70, 16, v125).TextSize = 16
		local v126 = v105.verb
		local v127 = v109 - 32
		local v128 = v105.action
		local v129 = v_u_3.purple
		local v130, _ = v_u_2.Button(v108, v126, 0, 350, v127, 56, v128, v129, "MobileUseItem")
		v130.TextSize = 18
		v108.CanvasSize = UDim2.fromOffset(0, 420)
		function p_u_103.nativeReflow()
			-- upvalues: (copy) p_u_103, (copy) p_u_104
			p_u_103:MobileItem(p_u_104)
		end
	end
	local v_u_131 = p44.Gear
	function p44.Gear(p_u_132, p_u_133, p_u_134) -- name: Gear
		-- upvalues: (copy) v_u_131, (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_11
		if not p_u_132:UseCompactLayout() then
			return v_u_131(p_u_132, p_u_133, p_u_134)
		end
		p_u_132.mobileEquipKey = p_u_133
		p_u_132.mobileEquipSlot = p_u_134
		local v135, v136, v137 = p_u_132:MobileModal(p_u_133 and ("GEAR / " .. v_u_1.Heroes[p_u_133].shortName .. " / SLOT " .. p_u_134 or "GEAR COLLECTION") or "GEAR COLLECTION")
		p_u_132.modalPage = "gear_mobile"
		local v138 = (v137 - 40) / 3
		local v139 = v_u_3.blue
		local v140, _ = v_u_2.Button(v135, p_u_133 and "< HUNTER" or "< INVENTORY", 12, 102, v138, 56, function()
			-- upvalues: (copy) p_u_133, (copy) p_u_132
			if p_u_133 then
				p_u_132:Hero(p_u_133, false)
			else
				p_u_132:Inventory()
			end
		end, v139, "MobileGearBack")
		v140.TextSize = 18
		local v141 = 20 + v138
		local v142 = v_u_3.gold
		local v143, _ = v_u_2.Button(v135, "BLACKSMITH", v141, 102, v138, 56, function()
			-- upvalues: (copy) p_u_132
			p_u_132:Smith()
		end, v142, "MobileGearForge")
		v143.TextSize = 18
		local v144 = p_u_133 and "UNEQUIP SLOT" or (p_u_132.inventoryCommon and "COMMON FIRST" or "RAREST FIRST")
		local v145 = 28 + v138 * 2
		local v146 = p_u_133 and v_u_3.red or v_u_3.purple
		local v147, _ = v_u_2.Button(v135, v144, v145, 102, v138, 56, function()
			-- upvalues: (copy) p_u_133, (copy) p_u_132, (copy) p_u_134
			if p_u_133 then
				p_u_132:Request("Equip", {
					["key"] = nil,
					["slot"] = nil,
					["uid"] = "",
					["key"] = p_u_133,
					["slot"] = p_u_134
				}, function()
					-- upvalues: (ref) p_u_132, (ref) p_u_133, (ref) p_u_134
					p_u_132:Gear(p_u_133, p_u_134)
				end)
			else
				p_u_132.inventoryCommon = not p_u_132.inventoryCommon
				p_u_132:Gear()
			end
		end, v146, "MobileGearSlot")
		v147.TextSize = 18
		local v148 = {}
		for v149 in pairs(p_u_132.p.gear) do
			table.insert(v148, v149)
		end
		table.sort(v148, function(p150, p151)
			-- upvalues: (copy) p_u_132, (ref) v_u_1
			local v152 = p_u_132.p.gear[p150]
			local v153 = p_u_132.p.gear[p151]
			local v154 = v_u_1.GearOrder(v_u_1.GearById[v152.def])
			local v155 = v_u_1.GearOrder(v_u_1.GearById[v153.def])
			if v154 == v155 then
				if v152.q == v153.q then
					return p150 < p151
				else
					return v152.q > v153.q
				end
			else
				local v156 = ((not p_u_132.inventoryCommon or v154 >= v155) and true or false) and not p_u_132.inventoryCommon
				if v156 then
					v156 = v155 < v154
				end
				return v156
			end
		end)
		local v157 = "STORAGE " .. #v148 .. " / 100 / ORE " .. v_u_2.Number(p_u_132.p.ore)
		local v158 = v137 - 52
		local v159 = v_u_3.muted
		v_u_2.Text(v136, v157, 4, 0, v158, 30, 16, v159).TextSize = 16
		local v160 = v137 >= 620 and 2 or 1
		local v161 = (v137 - 32 - (v160 - 1) * 10) / v160
		for v162, v_u_163 in ipairs(v148) do
			local v164 = p_u_132.p.gear[v_u_163]
			local v165 = v_u_1.GearById[v164.def]
			local v166 = v_u_11(p_u_132.p, v_u_163)
			local v167 = v_u_2.Button
			local v168 = (v162 - 1) % v160 * (v161 + 10)
			local v169 = (v162 - 1) / v160
			local _, v170 = v167(v136, "", v168, math.floor(v169) * 190 + 42, v161, 180, function()
				-- upvalues: (copy) p_u_132, (copy) v_u_163
				p_u_132:GearDetail(v_u_163)
			end, Color3.fromHex(v_u_1.GearTier(v165).color), "MobileGearItem_" .. v_u_163)
			v_u_2.GearArt(v170, v165, 7, 20, 100, v164)
			local v171 = v165.name .. " +" .. v164.level
			local v172 = v161 - 147
			local v173 = v_u_3.silver
			v_u_2.Text(v170, v171, 120, 5, v172, 50, 18, v173).TextSize = 18
			local v174 = "GRADE " .. v_u_1.Grade(v164.q) .. " / " .. v_u_1.GearTier(v165).name
			local v175 = v161 - 147
			local v176 = v_u_3.gold
			v_u_2.Text(v170, v174, 120, 61, v175, 46, 15, v176).TextSize = 15
			local v177 = v166 and ("ON " .. v_u_1.Heroes[v166].shortName or "UNEQUIPPED") or "UNEQUIPPED"
			local v178 = v161 - 36
			local v179 = v166 and v_u_3.green or v_u_3.muted
			v_u_2.Text(v170, v177, 8, 131, v178, 28, 16, v179).TextSize = 16
		end
		if #v148 == 0 then
			local v180 = v137 - 60
			local v181 = v_u_3.muted
			v_u_2.Text(v136, "CLEAR WAVES TO FIND GEAR.\nCRAFT AFTER STORY 1-1.", 12, 65, v180, 100, 20, v181).TextSize = 20
		end
		local v182 = UDim2.fromOffset
		local v183 = #v148 / v160
		v136.CanvasSize = v182(0, math.ceil(v183) * 190 + 42 + 8)
		function p_u_132.nativeReflow()
			-- upvalues: (copy) p_u_132, (copy) p_u_133, (copy) p_u_134
			p_u_132:Gear(p_u_133, p_u_134)
		end
	end
	local v_u_184 = p44.GearDetail
	function p44.GearDetail(p_u_185, p_u_186) -- name: GearDetail
		-- upvalues: (copy) v_u_184, (ref) v_u_1, (ref) v_u_11, (ref) v_u_3, (ref) v_u_2, (ref) v_u_43, (ref) v_u_13
		if not p_u_185:UseCompactLayout() then
			return v_u_184(p_u_185, p_u_186)
		end
		local v_u_187 = p_u_185.p.gear[p_u_186]
		if not v_u_187 then
			return p_u_185:Gear()
		end
		local v_u_188 = v_u_1.GearById[v_u_187.def]
		local v189 = v_u_11(p_u_185.p, p_u_186)
		local v_u_190 = p_u_185.mobileEquipKey
		local v_u_191 = p_u_185.mobileEquipSlot
		local v192, v_u_193, v_u_194 = p_u_185:MobileModal(v_u_188.name .. " +" .. v_u_187.level)
		p_u_185.modalPage = "gear_detail_mobile"
		local v195 = (v_u_194 - 40) / 3
		local v196 = "< " .. (v_u_190 and "GEAR" or "INVENTORY")
		local v197 = v_u_3.blue
		local v198, _ = v_u_2.Button(v192, v196, 12, 102, v195, 56, function()
			-- upvalues: (copy) v_u_190, (copy) p_u_185, (copy) v_u_191
			if v_u_190 then
				p_u_185:Gear(v_u_190, v_u_191)
			else
				p_u_185:Inventory()
			end
		end, v197, "MobileGearDetailBack")
		v198.TextSize = 18
		local v199 = 20 + v195
		local v200 = v_u_3.gold
		local v201, _ = v_u_2.Button(v192, "BLACKSMITH", v199, 102, v195, 56, function()
			-- upvalues: (copy) p_u_185
			p_u_185:Smith()
		end, v200, "MobileDetailForge")
		v201.TextSize = 18
		local v202 = v_u_187.locked and "UNLOCK" or "LOCK"
		local v203 = 28 + v195 * 2
		local v204 = v_u_187.locked and v_u_3.orange or v_u_3.blue
		local v205, _ = v_u_2.Button(v192, v202, v203, 102, v195, 56, function()
			-- upvalues: (copy) p_u_185, (copy) p_u_186, (copy) v_u_187
			p_u_185:Request("GearLock", {
				["uid"] = p_u_186,
				["locked"] = not v_u_187.locked
			}, function()
				-- upvalues: (ref) p_u_185, (ref) p_u_186
				p_u_185:GearDetail(p_u_186)
			end)
		end, v204, "MobileGearLock")
		v205.TextSize = 18
		v_u_2.GearArt(v_u_193, v_u_188, 0, 0, 172, v_u_187)
		local v206 = v_u_188.name
		local v207 = v_u_194 - 240
		local v208 = v_u_3.silver
		v_u_2.Text(v_u_193, v206, 190, 0, v207, 54, 22, v208).TextSize = 22
		local v209 = v_u_1.GearTier(v_u_188).name
		local v210 = v_u_1.Grade(v_u_187.q)
		local v211 = v_u_187.q * 100
		local v212 = v209 .. " / GRADE " .. v210 .. "\nROLL " .. math.floor(v211) .. "%"
		local v213 = v_u_194 - 240
		local v214 = Color3.fromHex(v_u_1.GearTier(v_u_188).color)
		v_u_2.Text(v_u_193, v212, 190, 60, v213, 58, 17, v214).TextSize = 17
		local v215 = v189 and ("EQUIPPED: " .. v_u_1.Heroes[v189].name or "UNEQUIPPED") or "UNEQUIPPED"
		local v216 = v_u_194 - 240
		local v217 = v189 and v_u_3.green or v_u_3.muted
		v_u_2.Text(v_u_193, v215, 190, 125, v216, 44, 16, v217).TextSize = 16
		local v218
		if v_u_190 then
			v218 = p_u_185.p.gear[p_u_185.p.heroes[v_u_190].gear[v_u_191]]
		else
			v218 = v_u_190
		end
		local v219 = 186
		local v220 = v_u_194 - 45
		local v221 = v_u_3.cyan
		v_u_2.Text(v_u_193, v218 and "CURRENT STATS / CHANGE IF EQUIPPED" or "CURRENT STATS / UPGRADE INCLUDED", 3, v219, v220, 30, 16, v221).TextSize = 16
		local v_u_222 = v_u_43(v_u_193, v_u_187, v219 + 40, v_u_194 - 32, v218)
		local function v241(p223, p224, p225) -- name: section
			-- upvalues: (copy) v_u_193, (ref) v_u_222, (copy) v_u_194, (ref) v_u_2, (ref) v_u_3
			local v226 = v_u_193
			local v227 = v_u_222 + 10
			local v228 = v_u_194 - 48
			v_u_2.Text(v226, p223, 3, v227, v228, 30, 19, p225).TextSize = 19
			v_u_222 = v_u_222 + 48
			local v229 = v_u_193
			local v230 = v_u_222
			local v231 = v_u_194 - 48
			local v232 = v_u_3.silver
			local v233 = v_u_2.Text(v229, p224, 3, v230, v231, 20, 17, v232)
			v233.TextSize = 17
			v233.TextYAlignment = Enum.TextYAlignment.Top
			v233.AutomaticSize = Enum.AutomaticSize.Y
			local v234 = #p224
			local v235 = (v_u_194 - 48) / 11
			local v236 = math.floor(v235)
			local v237 = v234 / math.max(20, v236)
			local v238 = math.ceil(v237)
			local v239 = v_u_222
			local v240 = math.max(1, v238) * 23
			v_u_222 = v239 + (math.max(50, v240) + 15)
		end
		local v242 = v_u_1.Heroes[v_u_188.designHunter]
		if v242 then
			v241("INSPIRED BY " .. v242.shortName, v242.series .. "\n" .. (v_u_188.designNote or v_u_188.name), v_u_3.gold)
		end
		v241("HOW TO OBTAIN", v_u_1.GearSource(v_u_188), v_u_3.cyan)
		v241("PASSIVE / " .. (v_u_188.passive or "NONE"), v_u_1.GearPassiveText(v_u_188) or "No passive effect on this piece.", v_u_3.purple)
		if v_u_188.ability then
			v241("ACTIVE / " .. v_u_188.ability, v_u_1.GearActiveText(v_u_188) .. " First ready " .. v_u_188.first .. "s / cooldown " .. v_u_188.cd .. "s.", v_u_3.cyan)
		end
		if v_u_188.set then
			v241("2-PIECE " .. string.upper(v_u_188.set) .. " SET", v_u_188.set == "night" and "+15% ATK / +3% LIFESTEAL" or "+8% HP / +5% SPECIAL", v_u_3.gold)
		end
		local function v_u_243() -- name: again
			-- upvalues: (copy) p_u_185, (copy) p_u_186
			p_u_185:GearDetail(p_u_186)
		end
		local v244
		if v_u_190 then
			local v245 = "EQUIP TO SLOT " .. v_u_191 .. " / " .. v_u_1.Heroes[v_u_190].shortName
			local v246 = v_u_194 - 32
			local v247 = v_u_3.green
			local v248, _ = v_u_2.Button(v_u_193, v245, 0, v_u_222, v246, 56, function()
				-- upvalues: (copy) p_u_185, (copy) v_u_190, (copy) v_u_191, (copy) p_u_186
				p_u_185:Request("Equip", {
					["key"] = v_u_190,
					["slot"] = v_u_191,
					["uid"] = p_u_186
				}, function()
					-- upvalues: (ref) p_u_185, (ref) v_u_190
					p_u_185:Hero(v_u_190, false)
				end)
			end, v247, "MobileEquipGear")
			v248.TextSize = 18
			v_u_222 = v_u_222 + 68
			v244 = v_u_222
		else
			v244 = v_u_222
		end
		local v_u_249 = p_u_185.p.reforgePending
		if v_u_249 then
			if v_u_249.uid == p_u_186 then
				v241("REFORGE / NEW ROLL " .. v_u_1.Grade(v_u_249.q), v_u_2.Stats(v_u_13({
					["def"] = v_u_187.def,
					["stats"] = v_u_249.stats,
					["level"] = v_u_187.level
				})), v_u_3.gold)
				local v250 = (v_u_194 - 42) / 2
				local v251 = v_u_3.line
				local v252, _ = v_u_2.Button(v_u_193, "KEEP OLD", 0, v244, v250, 56, function()
					-- upvalues: (copy) p_u_185, (copy) v_u_243
					p_u_185:Request("ReforgeChoice", {
						["take"] = false
					}, v_u_243)
				end, v251, "MobileReforgeKeep")
				v252.TextSize = 18
				local v253 = v250 + 10
				local v254 = v_u_3.cyan
				local v255, _ = v_u_2.Button(v_u_193, "TAKE NEW", v253, v244, v250, 56, function()
					-- upvalues: (copy) p_u_185, (copy) v_u_243
					p_u_185:Request("ReforgeChoice", {
						["take"] = true
					}, v_u_243)
				end, v254, "MobileReforgeTake")
				v255.TextSize = 18
				v_u_222 = v244 + 68
				v244 = v_u_222
			else
				local v256 = v_u_194 - 32
				local v257 = v_u_3.gold
				local v258, _ = v_u_2.Button(v_u_193, "RESOLVE PENDING REFORGE", 0, v244, v256, 56, function()
					-- upvalues: (copy) p_u_185, (copy) v_u_249
					p_u_185:GearDetail(v_u_249.uid)
				end, v257, "MobilePendingReforge")
				v258.TextSize = 18
				v_u_222 = v244 + 68
				v244 = v_u_222
			end
		end
		local v259 = v_u_1.GearCap(v_u_187)
		local v260 = v259 <= v_u_187.level
		local v261 = v260 and "LEVEL CAP / +" .. v259 or "UPGRADE +" .. v_u_187.level + 1 .. " / " .. v_u_1.GearUpgradeCost(v_u_187) .. " GEMS"
		local v262 = v_u_194 - 32
		local v263 = not v260 and (function()
			-- upvalues: (copy) p_u_185, (copy) p_u_186, (copy) v_u_187, (ref) v_u_1, (copy) v_u_243
			p_u_185:Request("UpgradeGear", {
				["uid"] = p_u_186,
				["level"] = v_u_187.level,
				["gems"] = v_u_1.GearUpgradeCost(v_u_187)
			}, v_u_243)
		end or nil) or nil
		local v264 = v260 and v_u_3.line or v_u_3.green
		local v265, _ = v_u_2.Button(v_u_193, v261, 0, v244, v262, 56, v263, v264, "MobileUpgradeGear")
		v265.TextSize = 18
		v_u_222 = v244 + 68
		local v266 = v259 >= 10 and "MAX CAP +10" or "LIMIT BREAK / CAP +" .. v259 + 1
		local v267 = v_u_222
		local v268 = v_u_194 - 32
		local v269 = v259 < 10 and (function()
			-- upvalues: (copy) p_u_185, (copy) p_u_186, (copy) v_u_243
			p_u_185:LimitBreakGear(p_u_186, v_u_243)
		end or nil) or nil
		local v270 = v259 < 10 and v_u_3.gold or v_u_3.line
		local v271, _ = v_u_2.Button(v_u_193, v266, 0, v267, v268, 56, v269, v270, "MobileBreakGear")
		v271.TextSize = 18
		v_u_222 = v_u_222 + 68
		local v272 = "REFORGE / " .. v_u_1.ReforgeCost(v_u_188) .. " ORE"
		local v273 = v_u_222
		local v274 = v_u_194 - 32
		local v275 = v_u_249 and v_u_3.line or v_u_3.purple
		local v276, _ = v_u_2.Button(v_u_193, v272, 0, v273, v274, 56, not v_u_249 and (function()
			-- upvalues: (copy) p_u_185, (copy) p_u_186, (copy) v_u_243
			p_u_185:Request("Reforge", {
				["uid"] = p_u_186
			}, v_u_243)
		end or nil) or nil, v275, "MobileReforgeGear")
		v276.TextSize = 18
		v_u_222 = v_u_222 + 68
		local v277 = v_u_187.locked and "LOCKED" or (v189 and "UNEQUIP BEFORE SALVAGING" or "SALVAGE / +" .. v_u_188.r * 50 .. " GEMS / +" .. v_u_188.r * 5 .. " ORE")
		local v278 = v_u_222
		local v279 = v_u_194 - 32
		local v280 = not v189 and (not v_u_187.locked and (not v_u_249 or v_u_249.uid ~= p_u_186)) and (function()
			-- upvalues: (copy) p_u_185, (copy) v_u_188, (copy) v_u_187, (copy) p_u_186, (copy) v_u_243
			p_u_185:Confirm("SALVAGE " .. v_u_188.name .. " +" .. v_u_187.level .. "?\n+" .. v_u_188.r * 50 .. " GEMS / +" .. v_u_188.r * 5 .. " ORE", function()
				-- upvalues: (ref) p_u_185, (ref) p_u_186
				p_u_185:Request("SellGear", {
					["ids"] = { p_u_186 }
				}, function()
					-- upvalues: (ref) p_u_185
					p_u_185:Inventory()
				end)
			end, v_u_243)
		end or nil) or nil
		local v281 = (v189 or v_u_187.locked) and v_u_3.line or v_u_3.red
		local v282, _ = v_u_2.Button(v_u_193, v277, 0, v278, v279, 56, v280, v281, "MobileSellGear")
		v282.TextSize = 18
		v_u_222 = v_u_222 + 72
		v_u_193.CanvasSize = UDim2.fromOffset(0, v_u_222)
		p_u_185.nativeReflow = v_u_243
	end
	local v_u_283 = p44.Confirm
	function p44.Confirm(p_u_284, p_u_285, p_u_286, p_u_287) -- name: Confirm
		-- upvalues: (copy) v_u_283, (ref) v_u_3, (ref) v_u_2
		if not p_u_284:UseCompactLayout() then
			return v_u_283(p_u_284, p_u_285, p_u_286)
		end
		local v288, v289, v290 = p_u_284:MobileModal("CONFIRM")
		local v291 = v290 - 64
		local v292 = v_u_3.silver
		v_u_2.Text(v289, p_u_285, 8, 8, v291, 100, 20, v292).TextSize = 20
		local v293 = (v290 - 34) / 2
		local v294 = v_u_3.line
		local v295, _ = v_u_2.Button(v288, "CANCEL", 12, 102, v293, 56, p_u_287 or function()
			-- upvalues: (copy) p_u_284
			p_u_284:Inventory()
		end, v294, "MobileConfirmCancel")
		v295.TextSize = 18
		local v296 = 22 + (v290 - 34) / 2
		local v297 = (v290 - 34) / 2
		local v298 = v_u_3.cyan
		local v299, _ = v_u_2.Button(v288, "CONFIRM", v296, 102, v297, 56, p_u_286, v298, "MobileConfirmYes")
		v299.TextSize = 18
		v289.CanvasSize = UDim2.fromOffset(0, 140)
		function p_u_284.nativeReflow()
			-- upvalues: (copy) p_u_284, (copy) p_u_285, (copy) p_u_286, (copy) p_u_287
			p_u_284:Confirm(p_u_285, p_u_286, p_u_287)
		end
	end
	local v_u_300 = p44.Supplies
	function p44.Supplies(p301) -- name: Supplies
		-- upvalues: (copy) v_u_300
		if not p301:UseCompactLayout() then
			return v_u_300(p301)
		end
		p301.inventoryFilter = "all"
		return p301:Inventory(true)
	end
	local v_u_302 = p44.ScrollPicker
	function p44.ScrollPicker(p_u_303, p_u_304, p305) -- name: ScrollPicker
		-- upvalues: (copy) v_u_302, (ref) v_u_1, (ref) v_u_3, (ref) v_u_2
		if not p_u_303:UseCompactLayout() or p305 then
			return v_u_302(p_u_303, p_u_304, p305)
		end
		local v306, v307, v308 = p_u_303:MobileModal(({
			["s"] = "SMALL",
			["m"] = "MEDIUM",
			["l"] = "LARGE"
		})[p_u_304] .. " XP SCROLL")
		local v_u_309 = {}
		function p_u_303.refreshHunterXP(_, p310)
			-- upvalues: (copy) v_u_309, (ref) v_u_1
			for v311, v312 in pairs(v_u_309) do
				local v313 = p310.heroes[v311]
				if not (v312.Parent and v313) then
					continue
				end
				v312.Text = "LV " .. v313.level .. " / " .. v_u_1.LevelCap(v311, v313)
			end
		end
		local v314 = v308 - 24
		local v315 = v_u_3.blue
		local v316, _ = v_u_2.Button(v306, "< INVENTORY", 12, 102, v314, 56, function()
			-- upvalues: (copy) p_u_303
			p_u_303:Inventory()
		end, v315, "MobileScrollBack")
		v316.TextSize = 18
		local v317 = "OWNED " .. p_u_303.p.scrolls[p_u_304] .. " / +" .. v_u_2.Number(({
			["s"] = 300,
			["m"] = 1500,
			["l"] = 6000
		})[p_u_304]) .. " XP EACH"
		local v318 = v308 - 48
		local v319 = v_u_3.cyan
		v_u_2.Text(v307, v317, 4, 0, v318, 35, 18, v319).TextSize = 18
		local v320 = v308 >= 620 and 2 or 1
		local v321 = (v308 - 32 - (v320 - 1) * 10) / v320
		local v322 = 0
		for _, v_u_323 in ipairs(v_u_1.HeroOrder) do
			local v324 = p_u_303.p.heroes[v_u_323]
			if not v324 then
				continue
			end
			local v325 = v_u_2.Panel
			local v326 = "MobileScrollTarget_" .. v_u_323
			local v327 = v322 % v320 * (v321 + 10)
			local v328 = v322 / v320
			local v329 = v325(v307, v326, v327, math.floor(v328) * 200 + 48, v321, 190, v_u_3.panel:Lerp(v_u_3.bg, 0.23))
			v322 = v322 + 1
			v_u_2.HunterTile(v329, "Portrait", v_u_323, v324, 6, 4, 100, nil, v_u_1.HunterLook(p_u_303.p, v_u_323))
			local v330 = v_u_1.Heroes[v_u_323].name
			local v331 = v321 - 145
			local v332 = v_u_3.silver
			v_u_2.Text(v329, v330, 119, 1, v331, 56, 17, v332).TextSize = 17
			local v333 = "LV " .. v324.level .. " / " .. v_u_1.LevelCap(v_u_323, v324)
			local v334 = v321 - 145
			local v335 = v_u_3.muted
			local v336 = v_u_2.Text(v329, v333, 119, 65, v334, 30, 17, v335)
			v336.TextSize = 17
			v_u_309[v_u_323] = v336
			local v337 = (v321 - 32) / 2
			for v338, v_u_339 in ipairs({ 1, 10 }) do
				local v340 = "USE x" .. v_u_339
				local v341 = 5 + (v338 - 1) * (v337 + 10)
				local v342 = v_u_3.green
				local v343 = "MobileScrollUse_" .. v_u_323 .. "_" .. v_u_339
				local v344, _ = v_u_2.Button(v329, v340, v341, 120, v337, 56, function()
					-- upvalues: (copy) p_u_303, (copy) v_u_323, (copy) p_u_304, (copy) v_u_339
					p_u_303:Request("Scroll", {
						["key"] = v_u_323,
						["kind"] = p_u_304,
						["count"] = v_u_339
					}, function()
						-- upvalues: (ref) p_u_303, (ref) p_u_304
						p_u_303:ScrollPicker(p_u_304)
					end)
				end, v342, v343)
				v344.TextSize = 18
			end
		end
		local v345 = UDim2.fromOffset
		local v346 = v322 / v320
		v307.CanvasSize = v345(0, math.ceil(v346) * 200 + 48)
		function p_u_303.nativeReflow()
			-- upvalues: (copy) p_u_303, (copy) p_u_304
			p_u_303:ScrollPicker(p_u_304)
		end
	end
	local v_u_347 = p44.Smith
	function p44.Smith(p_u_348) -- name: Smith
		-- upvalues: (copy) v_u_347, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
		if not p_u_348:UseCompactLayout() then
			return v_u_347(p_u_348)
		end
		local v349 = p_u_348.p
		local v350, v351, v352 = p_u_348:MobileModal("BLACKSMITH")
		p_u_348.modalPage = "smith_mobile"
		local v353 = v352 - 24
		local v354 = v_u_3.blue
		local v355, _ = v_u_2.Button(v350, "< INVENTORY", 12, 102, v353, 56, function()
			-- upvalues: (copy) p_u_348
			p_u_348:Inventory()
		end, v354, "MobileSmithBack")
		v355.TextSize = 18
		local v356 = "FRAGMENTS " .. v_u_2.Number(v349.fragments) .. " / ORE " .. v_u_2.Number(v349.ore) .. "\nMYTHIC TOKENS " .. v349.mythicTokens
		local v357 = v352 - 48
		local v358 = v_u_3.cyan
		v_u_2.Text(v351, v356, 5, 0, v357, 54, 17, v358).TextSize = 17
		local v359 = v352 >= 620 and 2 or 1
		local v360 = (v352 - 32 - (v359 - 1) * 10) / v359
		local v361 = {}
		for _, v362 in ipairs(v_u_1.Gear) do
			if not v_u_1.CraftPrice(v362) then
				continue
			end
			table.insert(v361, v362)
		end
		for v363, v_u_364 in ipairs(v361) do
			local v365 = (v363 - 1) / v359
			local v366 = math.floor(v365) * 202 + 70
			local v367 = v_u_2.Panel(v351, "MobileRecipe_" .. v_u_364.id, (v363 - 1) % v359 * (v360 + 10), v366, v360, 192, Color3.fromHex(v_u_1.GearTier(v_u_364).color))
			v_u_2.GearArt(v367, v_u_364, 6, 7, 90)
			local v368 = v_u_364.name
			local v369 = v360 - 138
			local v370 = v_u_3.silver
			v_u_2.Text(v367, v368, 110, 4, v369, 54, 18, v370).TextSize = 18
			local v371 = v_u_1.CraftPrice(v_u_364) .. " FRAGMENTS"
			local v372 = v360 - 138
			local v373 = v_u_3.gold
			v_u_2.Text(v367, v371, 110, 64, v372, 43, 16, v373).TextSize = 16
			local v374 = v_u_364.r <= 3 and "CRAFT" or "RAID DROP"
			local v375 = v360 - 22
			local v376 = v_u_364.r <= 3 and (function()
				-- upvalues: (copy) p_u_348, (copy) v_u_364
				p_u_348:Request("CraftGear", {
					["def"] = v_u_364.id
				}, function()
					-- upvalues: (ref) p_u_348
					p_u_348:Smith()
				end)
			end or nil) or nil
			local v377 = v_u_364.r <= 3 and v_u_3.cyan or v_u_3.line
			local v378 = "MobileCraft_" .. v_u_364.id
			local v379, _ = v_u_2.Button(v367, v374, 5, 121, v375, 56, v376, v377, v378)
			v379.TextSize = 18
		end
		local v380 = #v361 / v359
		local v381 = math.ceil(v380) * 202 + 70
		for _, v_u_382 in ipairs(v_u_1.MythicKeys(true)) do
			local v383 = v_u_1.Heroes[v_u_382].name .. " / MEDALS " .. (v349.medals[v_u_382] or 0)
			local v384 = v352 - 48
			local v385 = v_u_3.purple
			v_u_2.Text(v351, v383, 4, v381, v384, 40, 19, v385).TextSize = 19
			local v386 = v381 + 48
			local v387 = "CRAFT MEDAL / " .. v_u_1.MedalCostText()
			local v388 = v352 - 32
			local v389 = v_u_3.gold
			local v390 = "MobileCraftMedal_" .. v_u_382
			local v391, _ = v_u_2.Button(v351, v387, 0, v386, v388, 56, function()
				-- upvalues: (copy) p_u_348, (copy) v_u_382
				p_u_348:Smith("mythic", v_u_382)
			end, v389, v390)
			v391.TextSize = 18
			v381 = v386 + 68
			if v_u_1.Heroes[v_u_382].limited then
				continue
			end
			local v392 = v352 - 32
			local v393 = v_u_3.purple
			local v394 = "MobileCraftHunter_" .. v_u_382
			local v395, _ = v_u_2.Button(v351, "CRAFT HUNTER / 10 MYTHIC TOKENS", 0, v381, v392, 56, function()
				-- upvalues: (copy) p_u_348, (copy) v_u_382
				p_u_348:Request("CraftHero", {
					["key"] = v_u_382
				}, function()
					-- upvalues: (ref) p_u_348
					p_u_348:Smith()
				end)
			end, v393, v394)
			v395.TextSize = 18
			v381 = v381 + 80
		end
		v351.CanvasSize = UDim2.fromOffset(0, v381)
		function p_u_348.nativeReflow()
			-- upvalues: (copy) p_u_348
			p_u_348:Smith()
		end
	end
end
return v4
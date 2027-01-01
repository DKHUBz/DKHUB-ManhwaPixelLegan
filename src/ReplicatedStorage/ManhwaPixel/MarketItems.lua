-- Path : ReplicatedStorage.ManhwaPixel.MarketItems
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = {}
local v_u_3 = {
	["egg"] = { "PET EGG", v_u_1.ItemTier.egg },
	["beastEgg"] = { "BEAST EGG", v_u_1.ItemTier.beastEgg },
	["elementKeys"] = { "ELEMENTAL KEY", v_u_1.ItemTier.elementKeys },
	["mythicTokens"] = { "MYTHIC TOKEN", v_u_1.ItemTier.mythicTokens }
}
local function v_u_9(p4, p5) -- name: equal
	-- upvalues: (copy) v_u_9
	if type(p4) ~= "table" or type(p5) ~= "table" then
		return p4 == p5
	end
	for v6, v7 in pairs(p4) do
		if v_u_9(v7, p5[v6]) then
			continue
		end
		return false
	end
	for v8 in pairs(p5) do
		if p4[v8] ~= nil then
			continue
		end
		return false
	end
	return true
end
local function v_u_14(p10, p11) -- name: worn
	-- upvalues: (copy) v_u_1
	if v_u_1.SavedWearer(p10, p11) then
		return true
	end
	for _, v12 in pairs(p10.heroes) do
		if not table.find(v12.gear or {}, p11) then
			continue
		end
		return true
	end
	for _, v13 in pairs(p10.suspendedLoadouts or {}) do
		if not table.find(v13, p11) then
			continue
		end
		return true
	end
	return false
end
local function v_u_39(p15, p16, p17) -- name: quote
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_14
	if type(p16) ~= "table" then
		return nil, "SELECT AN ITEM"
	end
	local v18 = p16.id
	if type(v18) ~= "string" then
		return nil, "SELECT AN ITEM"
	end
	local v19 = p16.kind
	local v20 = p16.id
	local v21 = p16.count or 1
	if type(v21) ~= "number" or (v21 < 1 or (v21 > 1000000 or v21 % 1 ~= 0)) then
		return nil, "INVALID QUANTITY"
	end
	if v19 == "fighter" then
		if v_u_1.SealedHunter(v20) and v21 == 1 and ((p15.fighterItems or {})[v20] or 0) >= 1 then
			local v22 = v_u_1.Heroes[v20].r
			return {
				["kind"] = "fighter",
				["id"] = nil,
				["count"] = 1,
				["name"] = nil,
				["rarity"] = nil,
				["detail"] = nil,
				["id"] = v20,
				["name"] = v_u_1.Heroes[v20].name,
				["rarity"] = v22,
				["detail"] = (v22 == 6 and "DIVINE" or "SECRET") .. " / SEALED / ONE COPY"
			}
		else
			local v23 = nil
			if v20 == "kangwoo" then
				return v23, "SEALED DIVINE REQUIRED"
			else
				return v23, "SEALED SECRET REQUIRED"
			end
		end
	end
	if v19 == "stack" then
		local v24 = v_u_3[v20]
		if v24 and (p15[v20] or 0) >= v21 then
			return {
				["kind"] = v19,
				["id"] = v20,
				["count"] = v21,
				["name"] = v24[1],
				["rarity"] = v24[2],
				["detail"] = "QUANTITY " .. v21
			}
		else
			return nil, "INSUFFICIENT ITEMS"
		end
	end
	if v21 ~= 1 then
		return nil, "SELECT ONE UNIQUE ITEM"
	end
	local v25 = v19 == "gear" and p15.gear[v20]
	if not v25 then
		if v19 == "pet" then
			v25 = p15.pets[v20]
		else
			v25 = false
		end
	end
	if not v25 then
		return nil, "ITEM NOT FOUND IN BAG"
	end
	if v25.locked or v19 == "pet" and p15.petId == v20 or v19 == "gear" and (v_u_14(p15, v20) or p15.reforgePending and p15.reforgePending.uid == v20) then
		return nil, "UNEQUIP OR UNLOCK THE ITEM FIRST"
	end
	local v26
	if v19 == "gear" then
		v26 = v_u_1.GearById[v25.def]
	else
		v26 = v_u_1.PetDef(v25)
	end
	if not v26 then
		return nil, "UNKNOWN ITEM"
	end
	if v19 == "gear" then
		local v27
		if v26.winter then
			v27 = "LAST TRAIN / ACCOUNT BOUND"
		elseif v26.ud1Gear then
			v27 = v25.riftOrigin == "test" and "STUDIO TEST GEAR" or (v25.riftOrigin ~= "play" and "RIFT GEAR / ORIGIN UNVERIFIED" or (not p17 and "RIFT GEAR / DIRECT TRADE ONLY" or nil))
		else
			v27 = p17 and v26.r < 3 and "LEGENDARY OR HIGHER REQUIRED" or nil
		end
		if v27 then
			return nil, v27
		end
	elseif v26.winter then
		return nil, "LAST TRAIN / ACCOUNT BOUND"
	end
	if v19 == "pet" then
		v38 = (v25.shiny and "SHINY / " or "") .. (v25.stars or 0) .. " STARS / " .. string.upper(v26.stat) .. " +" .. string.format("%.2f%%", v_u_1.PetBoost(v25) * 100)
		return {
			["kind"] = nil,
			["id"] = nil,
			["count"] = 1,
			["name"] = nil,
			["rarity"] = nil,
			["item"] = nil,
			["detail"] = nil,
			["kind"] = v19,
			["id"] = v20,
			["name"] = v26.name,
			["rarity"] = v26.r,
			["item"] = v_u_1.DeepCopy(v25),
			["detail"] = v38
		}
	end
	local v28 = { "+" .. (v25.level or 0) .. " / CAP +" .. v_u_1.GearCap(v25), "GRADE " .. v_u_1.Grade(v25.q or 0) }
	local v29 = {}
	for v30 in pairs(v25.stats or {}) do
		table.insert(v29, v30)
	end
	table.sort(v29)
	for _, v31 in ipairs(v29) do
		local v32 = v_u_1.GearStatValue(v25, v31)
		local v33 = string.upper(v31)
		local v34 = " "
		local v35, v36
		if v31 == "atk" or v31 == "hp" then
			local v37 = math.round(v32)
			v35 = tostring(v37)
			if v35 then
				v36 = v33 .. v34 .. v35
				table.insert(v28, v36)
			else
				v35 = string.format("%.2f%%", v32 * 100)
				v36 = v33 .. v34 .. v35
				table.insert(v28, v36)
			end
		else
			v35 = string.format("%.2f%%", v32 * 100)
			v36 = v33 .. v34 .. v35
			table.insert(v28, v36)
		end
	end
	local v38 = table.concat(v28, " / ")
	return {
		["kind"] = nil,
		["id"] = nil,
		["count"] = 1,
		["name"] = nil,
		["rarity"] = nil,
		["item"] = nil,
		["detail"] = nil,
		["kind"] = v19,
		["id"] = v20,
		["name"] = v26.name,
		["rarity"] = v26.r,
		["item"] = v_u_1.DeepCopy(v25),
		["detail"] = v38
	}
end
function v_u_2.Quote(p40, p41) -- name: Quote
	-- upvalues: (copy) v_u_39
	return v_u_39(p40, p41, false)
end
function v_u_2.List(p42, p43, p44) -- name: List
	-- upvalues: (copy) v_u_39, (copy) v_u_1, (copy) v_u_3
	local v45 = not p44 or p44 == "all"
	local v46 = {}
	if v45 or p44 == "fighter" then
		for v47 in pairs(p42.fighterItems or {}) do
			local v48 = v_u_39(p42, {
				["kind"] = "fighter",
				["id"] = nil,
				["id"] = v47
			}, p43)
			if not v48 then
				continue
			end
			table.insert(v46, v48)
		end
	end
	if v45 or p44 == "gear" then
		for v49, v50 in pairs(p42.gear) do
			local v51 = v_u_1.GearById[v50.def]
			if p43 then
				if not v51 then
					continue
				end
				local v52
				if v51.winter then
					v52 = "LAST TRAIN / ACCOUNT BOUND"
				elseif v51.ud1Gear then
					v52 = v50.riftOrigin == "test" and "STUDIO TEST GEAR" or (v50.riftOrigin ~= "play" and "RIFT GEAR / ORIGIN UNVERIFIED" or nil)
				else
					v52 = v51.r < 3 and "LEGENDARY OR HIGHER REQUIRED" or nil
				end
				if v52 then
					continue
				end
			end
			local v53 = v_u_39(p42, {
				["kind"] = "gear",
				["id"] = nil,
				["id"] = v49
			}, p43)
			if not v53 then
				continue
			end
			table.insert(v46, v53)
		end
	end
	if v45 or p44 == "pet" then
		for v54 in pairs(p42.pets) do
			local v55 = v_u_39(p42, {
				["kind"] = "pet",
				["id"] = nil,
				["id"] = v54
			}, p43)
			if not v55 then
				continue
			end
			table.insert(v46, v55)
		end
	end
	if v45 or p44 == "stack" then
		for v56 in pairs(v_u_3) do
			local v57 = v_u_39(p42, {
				["kind"] = "stack",
				["id"] = nil,
				["id"] = v56
			}, p43)
			if not v57 then
				continue
			end
			table.insert(v46, v57)
		end
	end
	table.sort(v46, function(p58, p59)
		if p58.kind == p59.kind then
			if p58.rarity == p59.rarity then
				if p58.name == p59.name then
					return p58.id < p59.id
				else
					return p58.name < p59.name
				end
			else
				return p58.rarity > p59.rarity
			end
		else
			return p58.kind < p59.kind
		end
	end)
	return v46
end
function v_u_2.Take(p60, p61) -- name: Take
	-- upvalues: (copy) v_u_2, (copy) v_u_9
	local v62, v63 = v_u_2.Quote(p60, p61)
	if not (v62 and v_u_9(v62.item, p61.item)) then
		return false, v63 or "ITEM CHANGED / REVIEW THE OFFER"
	end
	if v62.kind == "fighter" then
		local v64 = p60.fighterItems[v62.id]
		p60.fighterItems[v62.id] = v64 > 1 and v64 - 1 or nil
	elseif v62.kind == "stack" then
		local v65 = v62.id
		p60[v65] = p60[v65] - v62.count
	elseif v62.kind == "gear" then
		p60.gear[v62.id] = nil
	else
		p60.pets[v62.id] = nil
	end
	return true
end
function v_u_2.Give(p66, p67, p68, p69) -- name: Give
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	if p67.kind == "fighter" then
		if p67.count == 1 then
			local v70 = p67.id
			if type(v70) == "string" and (p69 or v_u_1.SealedHunter(p67.id)) then
				p66.fighterItems = p66.fighterItems or {}
				p66.fighterItems[p67.id] = (p66.fighterItems[p67.id] or 0) + 1
				return true
			end
		end
		return false, "INVALID FIGHTER ITEM"
	end
	if p67.kind == "stack" then
		if not v_u_3[p67.id] then
			return false, "UNKNOWN ITEM"
		end
		if p67.id == "elementKeys" and (p66[p67.id] or 0) + p67.count > 1000000 then
			return false, "ELEMENTAL KEY LIMIT"
		end
		p66[p67.id] = (p66[p67.id] or 0) + p67.count
		return true
	end
	local v71 = p67.kind == "pet"
	if not p69 and v71 then
		local v72 = p66.pets
		local v73 = 0
		for _ in pairs(v72 or {}) do
			v73 = v73 + 1
		end
		if v_u_1.PetCapacity(p66) <= v73 then
			return false, "PET STORAGE FULL"
		end
	end
	if not (p69 or (v71 or v_u_1.HasGearRoom(p66))) then
		return false, "GEAR STORAGE FULL"
	end
	local v74 = v71 and p66.pets or p66.gear
	if not v71 and v_u_1.GearCounts(p66) >= v_u_1.GearCapacity(p66) then
		v74 = p66.gearStorage
	end
	local v75 = p67.id
	if p68 then
		if v74[v75] then
			return false, "ITEM ALREADY PRESENT"
		end
	else
		repeat
			v75 = (v71 and "p" or "g") .. p66.nextId
			p66.nextId = p66.nextId + 1
		until not (p66.gear[v75] or (p66.pets[v75] or p66.gearStorage[v75]))
	end
	local v76 = v_u_1.DeepCopy(p67.item)
	v76.uid = v75
	v74[v75] = v76
	return true
end
local v_u_77 = {
	["worldBags"] = "ABYSSAL LOOT BAG",
	["guildLootBags"] = "GUILD LOOT BAG"
}
local function v_u_80(p78) -- name: passDef
	for _, v79 in ipairs(require(script.Parent.CommerceCatalog).gifts) do
		if v79.key ~= p78 or not v79.pass then
			continue
		end
		return v79
	end
end
local function v_u_85(p81, p82) -- name: voucherId
	for v83, v84 in pairs(p81.giftVouchers or {}) do
		if v84.key ~= p82 or (p81.giftOutbox or {})[v83] then
			continue
		end
		return v83
	end
end
function v_u_2.EarnedTradeItem(p86) -- name: EarnedTradeItem
	local v87
	if p86.kind == "stack" then
		v87 = p86.id == "worldBags"
	else
		v87 = false
	end
	return v87
end
function v_u_2.DirectQuote(p88, p89) -- name: DirectQuote
	-- upvalues: (copy) v_u_2, (copy) v_u_80, (copy) v_u_85, (copy) v_u_77, (copy) v_u_39
	if type(p89) == "table" then
		local v90 = p89.id
		if type(v90) == "string" then
			local v91 = p89.id
			if p89.kind == "fighter" then
				local v92 = p89.count == nil and 1 or p89.count
				local v93
				if type(v92) == "number" and (v92 >= 1 and v92 <= 1000000) then
					v93 = v92 % 1 == 0
				else
					v93 = false
				end
				if not v93 then
					return nil, "ENTER A QUANTITY YOU OWN"
				end
				local v94, v95 = v_u_2.Quote(p88, {
					["kind"] = "fighter",
					["id"] = nil,
					["id"] = v91
				})
				if not v94 then
					return nil, v95
				end
				if p88.fighterItems[v91] < v92 then
					return nil, "ENTER A QUANTITY YOU OWN"
				end
				v94.count = v92
				if v92 > 1 then
					v94.detail = (v94.rarity == 6 and "SEALED DIVINE x" or "SEALED SECRET x") .. v92
				end
				return v94
			elseif p89.kind == "voucher" then
				local v96 = v_u_80(v91)
				if v96 and ((p89.count or 1) == 1 and v_u_85(p88, v91)) then
					return {
						["kind"] = "voucher",
						["id"] = nil,
						["count"] = 1,
						["rarity"] = 3,
						["name"] = nil,
						["detail"] = "UNUSED / REDEEM IN SHOP",
						["id"] = v91,
						["name"] = v96.name:gsub("^GIFT ", "") .. " VOUCHER"
					}
				else
					return nil, "UNUSED PASS VOUCHER REQUIRED"
				end
			elseif p89.kind == "stack" and v_u_77[v91] then
				local v97 = p89.count or 1
				if type(v97) == "number" and (v97 % 1 == 0 and (v97 >= 1 and (v97 <= 1000000 and (p88[v91] or 0) >= v97))) then
					return {
						["kind"] = "stack",
						["id"] = nil,
						["count"] = nil,
						["rarity"] = 2,
						["name"] = nil,
						["detail"] = nil,
						["id"] = v91,
						["count"] = v97,
						["name"] = v_u_77[v91],
						["detail"] = "UNOPENED / " .. v97
					}
				else
					return nil, "INSUFFICIENT BAGS"
				end
			else
				return v_u_39(p88, p89, true)
			end
		end
	end
	return nil, "SELECT AN ITEM"
end
function v_u_2.UnavailableGear(p_u_98, p99) -- name: UnavailableGear
	-- upvalues: (copy) v_u_1
	local v_u_100 = {}
	local v_u_101 = {}
	local v_u_102 = {}
	local v_u_103 = {}
	for _, v104 in ipairs(v_u_1.PresetOrder) do
		local v105 = (p_u_98.presetGear or {})[tostring(v104)]
		for v106, v107 in pairs(v105 or {}) do
			for _, v108 in ipairs(v107) do
				if v108 == "" or v_u_100[v108] then
					continue
				end
				v_u_100[v108] = v106
				v_u_101[v108] = v104
			end
		end
	end
	for _, v109 in ipairs(p99) do
		if v109.kind ~= "gear" then
			continue
		end
		v_u_102[v109.id] = true
	end
	for v110, v111 in pairs(p_u_98.heroes) do
		for _, v112 in pairs(v111.gear or {}) do
			if v112 == "" then
				continue
			end
			v_u_100[v112] = v110
			v_u_101[v112] = p_u_98.teamSlot
		end
	end
	for _, v113 in pairs(p_u_98.suspendedLoadouts or {}) do
		for _, v114 in pairs(v113) do
			v_u_103[v114] = true
		end
	end
	local v_u_115 = {}
	local function v124(p116, p117, p118) -- name: add
		-- upvalues: (copy) v_u_102, (ref) v_u_1, (copy) v_u_100, (copy) v_u_101, (copy) v_u_103, (copy) p_u_98, (copy) v_u_115
		if v_u_102[p116] then
			return
		else
			local v119 = v_u_1.GearById[p117.def]
			if v119 then
				local v120
				if v119.winter then
					v120 = "LAST TRAIN / ACCOUNT BOUND"
				elseif v119.ud1Gear then
					v120 = p117.riftOrigin == "test" and "STUDIO TEST GEAR" or (p117.riftOrigin ~= "play" and "RIFT GEAR / ORIGIN UNVERIFIED" or nil)
				else
					v120 = v119.r < 3 and "LEGENDARY OR HIGHER REQUIRED" or nil
				end
				if not v120 then
					if p118 then
						v120 = "CLAIM FROM GEAR STORAGE FIRST"
					elseif v_u_100[p116] then
						local v121 = v_u_101[p116]
						v120 = v121 == 5 and "UNEQUIP FROM PVP TEAM" or (v121 and "UNEQUIP FROM TEAM " .. v_u_1.PresetLabel(v121) or "UNEQUIP FROM YOUR HUNTER FIRST")
					else
						v120 = v_u_103[p116] and "RESERVED FOR AN INACTIVE HUNTER" or (p_u_98.reforgePending and p_u_98.reforgePending.uid == p116 and "FINISH REFORGING FIRST" or (p117.locked and "GEAR IS LOCKED" or "UNAVAILABLE FOR TRADE"))
					end
				end
				local v122 = v_u_115
				local v123 = {
					["kind"] = "gear",
					["id"] = nil,
					["rarity"] = nil,
					["name"] = nil,
					["item"] = nil,
					["detail"] = nil,
					["blocked"] = true,
					["stored"] = nil,
					["wearer"] = nil,
					["id"] = p116,
					["rarity"] = v119.r,
					["name"] = v119.name,
					["item"] = p117,
					["detail"] = v120,
					["stored"] = p118,
					["wearer"] = v_u_100[p116]
				}
				table.insert(v122, v123)
			end
		end
	end
	for v125, v126 in pairs(p_u_98.gear) do
		v124(v125, v126, false)
	end
	for v127, v128 in pairs(p_u_98.gearStorage or {}) do
		if v_u_102[v127] then
			continue
		end
		local v129 = v_u_1.GearById[v128.def]
		if not v129 then
			continue
		end
		local v130
		if v129.winter then
			v130 = "LAST TRAIN / ACCOUNT BOUND"
		elseif v129.ud1Gear then
			v130 = v128.riftOrigin == "test" and "STUDIO TEST GEAR" or (v128.riftOrigin ~= "play" and "RIFT GEAR / ORIGIN UNVERIFIED" or nil)
		else
			v130 = v129.r < 3 and "LEGENDARY OR HIGHER REQUIRED" or nil
		end
		local v131 = {
			["kind"] = "gear",
			["id"] = nil,
			["rarity"] = nil,
			["name"] = nil,
			["item"] = nil,
			["detail"] = nil,
			["blocked"] = true,
			["stored"] = true,
			["wearer"] = nil,
			["id"] = v127,
			["rarity"] = v129.r,
			["name"] = v129.name,
			["item"] = v128,
			["detail"] = v130 or "CLAIM FROM GEAR STORAGE FIRST",
			["wearer"] = v_u_100[v127]
		}
		table.insert(v_u_115, v131)
	end
	table.sort(v_u_115, function(p132, p133)
		if p132.rarity == p133.rarity then
			if p132.name == p133.name then
				return p132.id < p133.id
			else
				return p132.name < p133.name
			end
		else
			return p132.rarity > p133.rarity
		end
	end)
	return v_u_115
end
function v_u_2.WatchTradeGear(p134) -- name: WatchTradeGear
	-- upvalues: (copy) v_u_1, (copy) v_u_9
	local function v_u_142(p135) -- name: relevant
		local v136 = {}
		for v137, v138 in pairs(p135.heroes) do
			local v139 = v138.gear
			if not v139 or (v139[1] or "") == "" and (v139[2] or "") == "" then
				continue
			end
			v136[v137] = v139
		end
		local v140 = {
			["gear"] = p135.gear,
			["storage"] = p135.gearStorage,
			["team"] = p135.teamSlot,
			["active"] = v136,
			["saved"] = p135.presetGear,
			["inactive"] = p135.suspendedLoadouts
		}
		local v141 = p135.reforgePending
		if v141 then
			v141 = p135.reforgePending.uid
		end
		v140.forge = v141
		return v140
	end
	local v_u_143 = v_u_1.DeepCopy((v_u_142(p134)))
	return function(p144)
		-- upvalues: (copy) v_u_142, (ref) v_u_9, (ref) v_u_143, (ref) v_u_1
		local v145 = v_u_142(p144)
		if v_u_9(v_u_143, v145) then
			return false
		end
		v_u_143 = v_u_1.DeepCopy(v145)
		return true
	end
end
function v_u_2.DirectList(p146, p147) -- name: DirectList
	-- upvalues: (copy) v_u_2
	local v148 = v_u_2.List(p146, true, p147)
	if not p147 or (p147 == "all" or p147 == "stack") then
		for _, v149 in ipairs({ "worldBags", "guildLootBags" }) do
			local v150 = v_u_2.DirectQuote(p146, {
				["kind"] = "stack",
				["id"] = nil,
				["id"] = v149
			})
			if not v150 then
				continue
			end
			table.insert(v148, v150)
		end
	end
	if p147 and (p147 ~= "all" and p147 ~= "voucher") then
		return v148
	end
	local v151 = {}
	for _, v152 in pairs(p146.giftVouchers or {}) do
		if v151[v152.key] then
			continue
		end
		local v153 = v_u_2.DirectQuote(p146, {
			["kind"] = "voucher",
			["id"] = nil,
			["id"] = v152.key
		})
		if v153 then
			table.insert(v148, v153)
		end
		v151[v152.key] = true
	end
	return v148
end
function v_u_2.DirectTake(p154, p155) -- name: DirectTake
	-- upvalues: (copy) v_u_2, (copy) v_u_9, (copy) v_u_85, (copy) v_u_77
	local v156, v157 = v_u_2.DirectQuote(p154, p155)
	if not v156 then
		return false, v157
	end
	if v156.kind == "fighter" then
		if p155.item ~= nil then
			return false, "ITEM CHANGED / REVIEW THE OFFER"
		end
		local v158 = p154.fighterItems[v156.id] - v156.count
		p154.fighterItems[v156.id] = v158 > 0 and v158 and v158 or nil
	elseif v156.kind == "gear" then
		if not v_u_9(v156.item, p155.item) then
			return false, "ITEM CHANGED / REVIEW THE OFFER"
		end
		p154.gear[v156.id] = nil
	elseif v156.kind == "voucher" then
		local v159 = v_u_85(p154, v156.id)
		if not v159 then
			return false, "VOUCHER ALREADY USED"
		end
		p154.giftVouchers[v159] = nil
	else
		if v156.kind ~= "stack" or not v_u_77[v156.id] then
			return v_u_2.Take(p154, p155)
		end
		local v160 = v156.id
		p154[v160] = p154[v160] - v156.count
	end
	return true
end
function v_u_2.DirectGive(p161, p162, p163, p164, p165) -- name: DirectGive
	-- upvalues: (copy) v_u_1, (copy) v_u_77, (copy) v_u_2
	if p162.kind == "fighter" then
		local v166 = p162.count
		local v167
		if type(v166) == "number" and (v166 >= 1 and v166 <= 1000000) then
			v167 = v166 % 1 == 0
		else
			v167 = false
		end
		if v167 then
			local v168 = p162.id
			if type(v168) == "string" and (p164 or v_u_1.SealedHunter(p162.id)) then
				p161.fighterItems = p161.fighterItems or {}
				p161.fighterItems[p162.id] = (p161.fighterItems[p162.id] or 0) + p162.count
				return true
			end
		end
		return false, "INVALID FIGHTER ITEM"
	end
	if p162.kind ~= "voucher" then
		if p162.kind ~= "stack" or not v_u_77[p162.id] then
			return v_u_2.Give(p161, p162, p163, p164)
		end
		p161[p162.id] = (p161[p162.id] or 0) + p162.count
		return true
	end
	local v169 = "trade_" .. p165 .. "_" .. p162.id
	p161.giftVouchers = p161.giftVouchers or {}
	if p161.giftVouchers[v169] or (p161.giftOutbox or {})[v169] then
		return false, "DUPLICATE VOUCHER"
	end
	p161.giftVouchers[v169] = {
		["key"] = p162.id,
		["at"] = os.time()
	}
	return true
end
local v170 = script.Parent.NYLastHour
local v_u_171 = require(v170.Config)
local v_u_172 = require(v170.Rewards)
local v_u_173 = nil
local v176 = {
	["tradable"] = function(p174) -- name: tradable
		-- upvalues: (ref) v_u_173, (copy) v_u_172, (copy) v_u_171
		v_u_173 = v_u_173 or v_u_172.scheduled(v_u_171)
		local v175
		if v_u_173 == nil then
			v175 = false
		else
			v175 = v_u_173.tradable(p174)
		end
		return v175
	end
}
require(v170.TradePolicy).bind(v_u_2, require(v170.Catalog), v176, os.time)
return v_u_2
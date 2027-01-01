-- Path : ReplicatedStorage.ManhwaPixel.PetsMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.LootNotices)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = require(script.Parent.MenuKit)
local v_u_5 = require(script.Parent.PetSkinView)
local v_u_6 = require(script.Parent.PetStarSwap)
local v_u_7 = v_u_3.C
local v_u_8 = {}
local v_u_9 = v_u_4.Text
local v_u_10 = v_u_4.Button
local v_u_11 = v_u_4.Panel
local v_u_12 = {
	["heal"] = { "Heals every living hunter for 5% of their maximum HP." },
	["burn"] = { "Burns all enemies for 5 seconds (12% ATK each tick)." },
	["haste"] = { "Grants the whole team 20% Haste for 4 seconds." },
	["regen"] = { "Grants the whole team regeneration: 4% maximum HP each second for 5 seconds." },
	["ward"] = { "Shields each living ally for 12% of their max HP for 5 seconds." },
	["storm"] = { "Grants every living ally 18% ATK for 6 seconds." }
}
local v_u_13 = {
	["hp"] = "MAX HP",
	["atk"] = "ATK",
	["spd"] = "ATTACK SPEED",
	["sp"] = "SPECIAL DAMAGE",
	["crit"] = "CRIT CHANCE",
	["en"] = "ENERGY GAIN"
}
function v_u_8.SkillInfo(p14) -- name: SkillInfo
	-- upvalues: (copy) v_u_13, (copy) v_u_12
	if p14.starborn or (p14.rift or p14.winter) then
		return p14.abilityName .. " / 15s", p14.description, v_u_13[p14.stat]
	else
		return "ABILITY: " .. p14.abilityName .. " / EVERY 15 SECONDS", v_u_12[p14.ability][1], v_u_13[p14.stat]
	end
end
local function v_u_19(p15, p16, p17, p18) -- name: petPreview
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	v_u_3.PetForms.Apply(p15, p17, p18)
	if p16 then
		v_u_5.Preview(p15, p16, p17.id)
		require(script.Parent.WinterStyle).pet(p15, p16.winter26, p17.id, p17.beast, p18)
	end
end
local function v_u_21(p20) -- name: color
	-- upvalues: (copy) v_u_1
	return Color3.fromHex(v_u_1.Rarity[p20.r].color)
end
local v_u_22 = v_u_1.PetBoost
local v_u_23 = v_u_1.PetFusionCopies
local v_u_24 = {
	["HP"] = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148",
	["ATK"] = "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181",
	["SPD"] = "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167",
	["EN"] = "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153",
	["SP"] = "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\170\224\184\129\224\184\180\224\184\165",
	["DR"] = "\224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136",
	["LS"] = "\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148",
	["EV"] = "\224\184\171\224\184\165\224\184\154\224\184\171\224\184\165\224\184\181\224\184\129",
	["CRIT"] = "\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165"
}
local function v_u_42(p25, p26, p27, p28, p29, p30, p31, p32, p33, p34) -- name: cell
	-- upvalues: (copy) v_u_10, (copy) v_u_21, (copy) v_u_3, (copy) v_u_1, (copy) v_u_19, (copy) v_u_5, (copy) v_u_9, (copy) v_u_7
	local _, v35 = v_u_10(p25, p26, "", p28, p29, 100, 100, p30, v_u_21(p27))
	v_u_3.PetRim(v35, p27.r)
	local v36 = v_u_3.Icon(v35, v_u_1.Assets.Pets, 11 + p27.r, 10, 8, 68)
	local v37 = v_u_19
	local v38
	if p31 then
		v38 = p31.shiny
	else
		v38 = p31
	end
	v37(v36, p34, p27, v38)
	local v39 = v_u_5.Shine
	local v40 = p31 and p31.shiny
	if v40 then
		v40 = not p31.hideShine
	end
	v39(v36, v40)
	v_u_9(v35, "PetGrade", p31 and (v_u_1.Grade(p31.q) or "") or "", 0, 0, p31 and p31.shiny and 21 or 26, 22, 17, v_u_7.cyan)
	v_u_9(v35, "PetStars", p31 and (string.rep("*", p31.stars) or "") or "", 0, 69, 78, 20, 15, v_u_7.gold)
	local v41 = p25:FindFirstAncestorWhichIsA("ScreenGui")
	if v41 then
		v41 = v41:GetAttribute("ThaiText")
	end
	if p33 then
		v_u_9(v35, "EquippedMark", v41 and "\224\185\131\224\184\138\224\185\137" or "OK", 65, 68, 26, 20, 13, v_u_7.green)
	end
	if p31 and p31.locked then
		v_u_9(v35, "LockedMark", v41 and "\224\184\165\224\185\135\224\184\173\224\184\129" or "L", 61, 0, 28, 20, 13, v_u_7.gold)
	end
	if p31 and p31.shiny then
		v_u_9(v35, "ShinyMark", v41 and "\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136" or "SH", 22, -2, 30, 18, 13, v_u_7.pink)
	end
	v_u_3.PetSelected(v35, p32 == true)
	return v35
end
function v_u_8.Attach(p43) -- name: Attach
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_7, (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5, (copy) v_u_22, (copy) v_u_9, (copy) v_u_42, (copy) v_u_21, (copy) v_u_11, (copy) v_u_19, (copy) v_u_23, (copy) v_u_8, (copy) v_u_13, (copy) v_u_24, (copy) v_u_6
	function p43.Pets(p_u_44, p45, p46, p_u_47) -- name: Pets
		-- upvalues: (ref) v_u_4, (ref) v_u_10, (ref) v_u_7, (ref) v_u_2, (ref) v_u_1, (ref) v_u_3, (ref) v_u_5, (ref) v_u_22, (ref) v_u_9, (ref) v_u_42, (ref) v_u_21, (ref) v_u_11, (ref) v_u_19, (ref) v_u_23, (ref) v_u_8, (ref) v_u_13, (ref) v_u_24
		local v48
		if p_u_44.modalPage == "pets" and p_u_44.petTab == "bag" then
			v48 = p_u_44.overlay:FindFirstChild("PetGrid", true)
		else
			v48 = false
		end
		local v_u_49 = p_u_44.p
		p_u_44.petTab = p45 or (p_u_44.petTab or "bag")
		local v_u_50 = p_u_44.petTab
		local v51 = p_u_44.petSort or 1
		local v52 = tostring(v51)
		local v53 = p_u_44.petShiny == true
		local v54 = v52 .. tostring(v53)
		if v48 then
			if v48:GetAttribute("OrderKey") == v54 then
				v48 = v48.CanvasPosition.Y
			else
				v48 = false
			end
		end
		if p46 then
			if v_u_50 == "bag" then
				p_u_44.petSelected = p46
			else
				p_u_44.petSpecies = p46
			end
		end
		if p_u_44.modalPage ~= "pets" and (p_u_44.modalPage ~= "pet_sale" and (p_u_44.modalPage ~= "pet_filter" and (p_u_44.modalPage ~= "pet_fusion" and (p_u_44.modalPage ~= "pet_swap" and (p_u_44.modalPage ~= "egg_hatch" and p_u_44.modalPage ~= "pet_result"))))) then
			p_u_44.petsFromBag = p_u_44.modalPage == "inventory" and true or p_u_44.modalPage == "inventory_mobile"
		end
		local v55 = v_u_4.Page(p_u_44, p_u_44.hudThai and "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135" or "PETS", 1060, 650, p_u_44.petsFromBag and (function()
			-- upvalues: (copy) p_u_44
			p_u_44:Inventory()
		end or nil) or nil)
		p_u_44.modalPage = "pets"
		for v56, v_u_57 in ipairs({
			{ "bag", "PETS" },
			{ "index", "EGGS" },
			{ "skins", "SKINS" }
		}) do
			local v58 = v_u_10
			local v59 = "PetTab_" .. v_u_57[1]
			local v60 = v_u_57[2]
			local v61 = ({ "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135", "\224\185\132\224\184\130\224\185\136", "\224\184\170\224\184\129\224\184\180\224\184\153" })[v56]
			if p_u_44.hudThai then
				v60 = v61 or v60
			end
			local v62 = v58(v55, v59, v60, 270 + (v56 - 1) * 180, 44, 170, 40, function()
				-- upvalues: (copy) p_u_44, (copy) v_u_57
				p_u_44:Pets(v_u_57[1])
			end, v_u_50 == v_u_57[1] and v_u_7.gold or v_u_7.line, 18).Parent.Parent.Parent.Parent
			for _, v63 in v62:GetDescendants() do
				if not v63:IsA("GuiObject") then
					continue
				end
				v63.ZIndex = v63.ZIndex + 20
			end
			v62.ZIndex = v62.ZIndex + 20
		end
		for v64, v65 in pairs({
			["bag"] = "petBag",
			["index"] = "petEggs",
			["skins"] = "skins"
		}) do
			v_u_2.Bind(p_u_44, v55:FindFirstChild("PetTab_" .. v64), v65, 18, -8, 6)
		end
		if v_u_1.UD1Studio and v_u_50 ~= "skins" then
			if v_u_49.rift then
				local v66 = v_u_10(v55, "RiftEggs", p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129" or "RIFT EGGS", 811, 44, 110, 40, function()
					-- upvalues: (copy) p_u_44
					require(script.Parent.UD1TrialMenu).Eggs(p_u_44, true)
				end, v_u_7.purple, 14)
				v_u_2.Bind(p_u_44, v66, "riftEgg", 14, -7, 7)
			end
			if v_u_1.Winter and require(script.Parent.WinterState).visible(v_u_49, v_u_1.SummonNow()) then
				local v67 = v_u_10(v55, "WinterEggs", p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140" or "WINTER", 926, 44, 112, 40, function()
					-- upvalues: (copy) p_u_44
					require(script.Parent.WinterMenu).Open(p_u_44, 4)
				end, v_u_7.blue, 14)
				v_u_2.Bind(p_u_44, v67, "winterEgg", 14, -7, 7)
			end
		end
		local v_u_68 = {}
		local v_u_69 = nil
		local v70 = v_u_3.MenuSteps(p_u_44)
		if v70() then
			if v_u_50 == "skins" then
				v_u_2.Open(p_u_44, "capsule")
				return v_u_5.Show(p_u_44, v55)
			else
				p_u_44.lastCapsule = nil
				local v_u_71 = p_u_44.petEggKind == "beast"
				local v_u_72
				if v_u_50 == "index" then
					v_u_72 = p_u_44.petIndexShiny == true
				else
					v_u_72 = false
				end
				local v_u_73 = v_u_71 and v_u_1.BeastPets or v_u_1.Pets
				local v_u_74 = v_u_71 and v_u_1.BeastById or v_u_1.PetById
				if not v_u_74[p_u_44.petSpecies] then
					p_u_44.petSpecies = v_u_73[1].id
				end
				local v_u_75 = {}
				for v76, v77 in pairs(v_u_49.pets) do
					if p_u_44.petShiny and not v77.shiny then
						continue
					end
					table.insert(v_u_75, v76)
				end
				table.sort(v_u_75, function(p78, p79)
					-- upvalues: (ref) v_u_49, (copy) p_u_44, (ref) v_u_22, (ref) v_u_1
					local v80 = v_u_49.pets[p78]
					local v81 = v_u_49.pets[p79]
					if p_u_44.petSort == 2 and v_u_22(v80) ~= v_u_22(v81) then
						return v_u_22(v80) > v_u_22(v81)
					elseif p_u_44.petSort == 3 and v80.stars ~= v81.stars then
						return v80.stars > v81.stars
					else
						local v82 = v_u_1.PetById[v80.def].r
						local v83 = v_u_1.PetById[v81.def].r
						if v82 == v83 then
							return p78 < p79
						else
							return v83 < v82
						end
					end
				end)
				if v_u_50 == "bag" then
					local v84 = v_u_9
					local v85 = p_u_44.hudThai and "\224\184\132\224\184\165\224\184\177\224\184\135\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140  " or "PET STORAGE  "
					local v86 = v55
					local v87 = 0
					local v88 = "PetStorage"
					for _ in pairs(v_u_49.pets) do
						v87 = v87 + 1
					end
					v84(v86, v88, v85 .. v87 .. " / " .. v_u_1.PetCapacity(v_u_49), 26, 94, 218, 26, 19, v_u_7.silver)
					local v89 = v_u_10
					local v90 = "PetSort"
					local v91 = "SORT: " .. ({ "RARITY", "BOOST", "STARS" })[p_u_44.petSort or 1]
					local v92 = ({ "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129", "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\135\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170", "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\135\224\184\148\224\184\178\224\184\167" })[p_u_44.petSort or 1]
					if p_u_44.hudThai then
						v91 = v92 or v91
					end
					v89(v55, v90, v91, 248, 86, 144, 40, function()
						-- upvalues: (copy) p_u_44
						p_u_44.petSort = (p_u_44.petSort or 1) % 3 + 1
						p_u_44:Pets()
					end, v_u_7.blue, 14)
					v_u_10(v55, "PetShiny", p_u_44.petShiny and (p_u_44.hudThai and "\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136" or "SHINY: ONLY") or (p_u_44.hudThai and "\224\185\129\224\184\170\224\184\148\224\184\135\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "SHINY: ALL"), 398, 86, 136, 40, function()
						-- upvalues: (copy) p_u_44
						p_u_44.petShiny = not p_u_44.petShiny
						p_u_44:Pets()
					end, v_u_7.purple, 14)
					v_u_10(v55, "SellPets", p_u_44.hudThai and "\224\184\130\224\184\178\224\184\162\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140" or "SELL PETS", 540, 86, 146, 40, function()
						-- upvalues: (copy) p_u_44
						p_u_44:PetSale({})
					end, v_u_7.red, 16)
					v_u_10(v55, "SellExtras", p_u_44.hudThai and "\224\184\130\224\184\178\224\184\162\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179" or "SELL EXTRAS", 692, 86, 170, 40, function()
						-- upvalues: (copy) p_u_44, (ref) v_u_1
						p_u_44:PetSale(v_u_1.PetExtras(p_u_44.p), true)
					end, v_u_7.gold, 16)
					v_u_10(v55, "PetHatchShortcut", p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\184\130\224\184\173\224\184\135\224\184\137\224\184\177\224\184\153" or "MY EGGS", 868, 86, 170, 40, function()
						-- upvalues: (copy) p_u_44
						p_u_44:Pets("index")
					end, v_u_7.green, 17)
					v_u_2.Bind(p_u_44, v55:FindFirstChild("PetHatchShortcut"), "petEggs", 17, -9, 9)
					if not (v_u_49.pets[p_u_44.petSelected] and table.find(v_u_75, p_u_44.petSelected)) then
						p_u_44.petSelected = table.find(v_u_75, v_u_49.petId) and v_u_49.petId or v_u_75[1]
					end
					if #v_u_75 == 0 then
						local v93 = v_u_3.Frame(v55, "EmptyCollection", 24, 148, 1012, 475, v_u_7.bg)
						local v_u_94 = p_u_44.petShiny
						local v95 = v_u_94 and v_u_3.Icon(v93, v_u_1.Assets.Icons, 3, 414, 31, 184) or v_u_3.EggTile(v93, "egg", 408, 25, 196)
						v_u_4.EnterArt(v95, 0, 12)
						v_u_9(v93, "EmptyPets", v_u_94 and "NO SHINY PETS YET" or "NO PETS YET", 20, 230, 972, 49, 29, v_u_7.gold, Enum.TextXAlignment.Center)
						v_u_9(v93, "EggHelp", v_u_94 and "Clear the filter to see all your pets." or "Open My Eggs to hatch a companion.", 24, 286, 964, 52, 23, v_u_7.silver, Enum.TextXAlignment.Center)
						v_u_10(v93, "EmptyPetAction", v_u_94 and "SHOW ALL PETS" or "MY EGGS", 264, 365, 484, 76, function()
							-- upvalues: (copy) v_u_94, (copy) p_u_44
							if v_u_94 then
								p_u_44.petShiny = false
								p_u_44:Pets("bag")
							else
								p_u_44:Pets("index")
							end
						end, v_u_7.green, 24)
						return
					end
				else
					p_u_44:PetEggPanel(v55)
				end
				local v96 = v_u_50 == "bag" and 20 or 356
				local v97 = v_u_50 == "bag" and 1016 or 680
				local v98 = v_u_50 == "bag" and 218 or 207
				local v_u_99 = v_u_3.Scroll(v55, v96, 130, v97, v98, v98)
				v_u_99.Name = "PetGrid"
				local v_u_100
				if v_u_50 == "bag" then
					local v101 = #v_u_75 / 9
					local v102 = math.ceil(v101)
					local v103 = UDim2.fromOffset
					local v104 = 0
					if v102 > 2 then
						v98 = v102 * 109 + 5 or v98
					end
					v_u_99.CanvasSize = v103(v104, v98)
					v_u_99:SetAttribute("OrderKey", v54)
					if v48 then
						v_u_99.CanvasPosition = Vector2.new(0, v48)
					else
						local v105 = ((table.find(v_u_75, p_u_44.petSelected) or 1) - 1) / 9
						local v106 = math.floor(v105)
						local v107 = v106 > 1 and v106 - 0.5 + 0.03669724770642202 or 0
						v_u_3.ScrollToItem(v_u_99, v107, 109)
					end
					v_u_3.MountRows(v_u_99, #v_u_75, 9, 109, function(p108)
						-- upvalues: (copy) v_u_75, (ref) v_u_49, (ref) v_u_42, (copy) v_u_99, (ref) v_u_1, (ref) v_u_2, (copy) p_u_44, (ref) v_u_69, (copy) v_u_68
						local v_u_109 = v_u_75[p108]
						local v110 = v_u_49.pets[v_u_109]
						local v111 = v_u_42
						local v112 = v_u_99
						local v113 = "PetCopy_" .. v_u_109
						local v114 = v_u_1.PetDef(v110)
						local v115 = 6 + (p108 - 1) % 9 * 110
						local v116 = (p108 - 1) / 9
						local v117 = v111(v112, v113, v114, v115, math.floor(v116) * 109 + 4, function()
							-- upvalues: (ref) v_u_2, (ref) p_u_44, (copy) v_u_109, (ref) v_u_69
							v_u_2.Open(p_u_44, "pet_" .. v_u_109)
							if not (v_u_69 and v_u_69(v_u_109)) then
								p_u_44:Pets("bag", v_u_109)
							end
						end, v110, p_u_44.petSelected == v_u_109, v_u_49.petId == v_u_109, v_u_49)
						v_u_68[v_u_109] = v117
						v_u_2.Bind(p_u_44, v117, "pet_" .. v_u_109, 16, -12, v110.locked and 35 or 11)
					end, "nextFrame", nil, 2)
					v_u_100 = v55
				else
					local v118 = {}
					for _, v119 in pairs(v_u_49.pets) do
						if v119.beast == true ~= v_u_71 or v119.shiny == true ~= v_u_72 then
							continue
						end
						v118[v119.def] = (v118[v119.def] or 0) + 1
					end
					v_u_10(v55, "BrowsePetEgg", "PET EGG", 356, 88, 123, 38, function()
						-- upvalues: (copy) p_u_44
						p_u_44.petEggKind = "egg"
						p_u_44:Pets("index")
					end, not v_u_71 and v_u_7.cyan or v_u_7.line, 15)
					v_u_10(v55, "BrowseBeastEgg", "BEAST EGG", 483, 88, 128, 38, function()
						-- upvalues: (copy) p_u_44
						p_u_44.petEggKind = "beast"
						p_u_44:Pets("index")
					end, v_u_71 and v_u_7.cyan or v_u_7.line, 15)
					v_u_2.Bind(p_u_44, v55:FindFirstChild("BrowsePetEgg"), "egg", 16, -8, 8)
					v_u_2.Bind(p_u_44, v55:FindFirstChild("BrowseBeastEgg"), "beast", 16, -8, 8)
					v_u_10(v55, "PreviewBase", "NORMAL", 625, 88, 102, 38, function()
						-- upvalues: (copy) p_u_44
						p_u_44.petIndexShiny = false
						p_u_44:Pets("index")
					end, not v_u_72 and v_u_7.gold or v_u_7.line, 15)
					v_u_10(v55, "PreviewShiny", "SHINY", 731, 88, 98, 38, function()
						-- upvalues: (copy) p_u_44
						p_u_44.petIndexShiny = true
						p_u_44:Pets("index")
					end, v_u_72 and v_u_7.pink or v_u_7.line, 15)
					local v120 = v_u_9
					v_u_100 = v55
					local v121 = 0
					local v122 = "IN STORAGE  "
					local v123 = "EggPetCount"
					for _ in pairs(v_u_49.pets) do
						v121 = v121 + 1
					end
					v120(v55, v123, v122 .. v121 .. " / " .. v_u_1.PetCapacity(v_u_49), 833, 92, 203, 30, 15, v_u_7.muted, Enum.TextXAlignment.Right)
					for v124, v_u_125 in ipairs(v_u_73) do
						if v124 % 2 == 1 and not v70() then
							return
						end
						local _, v126 = v_u_10(v_u_99, "PetSpecies_" .. v_u_125.id, "", 7 + (v_u_71 and 163 or 0) + (v124 - 1) * 167, 6, 154, 192, function()
							-- upvalues: (copy) p_u_44, (copy) v_u_125
							p_u_44:Pets("index", v_u_125.id)
						end, v_u_21(v_u_125))
						local v127 = v_u_3.Icon(v126, v_u_1.Assets.Pets, 11 + v_u_125.r, 19, 12, 104)
						v_u_3.PetForms.Apply(v127, v_u_125, v_u_72)
						v_u_9(v126, "PetChance", v_u_1.DropPercent(v_u_125.weight / (v_u_125.winter and 100000 or 100) * (v_u_72 and v_u_1.PetShinyChance or 1 - v_u_1.PetShinyChance)), 1, 0, 110, 18, 14, v_u_7.gold)
						v_u_3.PetRim(v126, v_u_125.r)
						v_u_3.PetSelected(v126, p_u_44.petSpecies == v_u_125.id)
						v_u_9(v126, "PetSpeciesName", v_u_125.name, 1, 112, 140, 37, 16, v_u_7.silver, Enum.TextXAlignment.Center)
						v_u_9(v126, "Owned_" .. v_u_125.id, v_u_1.Rarity[v_u_125.r].name, 3, 150, 97, 24, 15, Color3.fromHex(v_u_1.Rarity[v_u_125.r].color), Enum.TextXAlignment.Center)
						v_u_9(v126, "FormCount", "x" .. (v118[v_u_125.id] or 0), 102, 150, 38, 24, 15, v_u_7.silver, Enum.TextXAlignment.Center)
					end
				end
				if v70() then
					local function v_u_197() -- name: drawDetail
						-- upvalues: (ref) v_u_50, (ref) v_u_49, (copy) p_u_44, (ref) v_u_1, (copy) v_u_74, (copy) v_u_73, (ref) v_u_11, (copy) v_u_100, (ref) v_u_9, (ref) v_u_7, (ref) v_u_3, (copy) v_u_72, (ref) v_u_19, (ref) v_u_5, (ref) v_u_10, (ref) v_u_4, (ref) v_u_21, (ref) v_u_23, (copy) v_u_71, (ref) p_u_47, (ref) v_u_8, (ref) v_u_13, (ref) v_u_22, (ref) v_u_24
						local v_u_128 = v_u_50 == "bag" and v_u_49.pets[p_u_44.petSelected] or nil
						local v129 = v_u_1.PetDef(v_u_128)
						if not v129 then
							if v_u_50 == "index" then
								v129 = v_u_74[p_u_44.petSpecies] or v_u_73[1]
							else
								v129 = false
							end
						end
						local v130 = v_u_11
						local v131 = v_u_100
						local v132 = "PetDetail"
						local v133 = v_u_50 == "bag" and 192 or 360
						local v134 = v_u_50 == "bag" and 354 or 344
						local v135 = 676
						local v136 = 282
						local v137
						if v129 then
							v137 = Color3.fromHex(v_u_1.Rarity[v129.r].color)
						else
							v137 = v129
						end
						local v_u_138 = v130(v131, v132, v133, v134, v135, v136, v137)
						if not v129 then
							v_u_9(v_u_138, "SelectPet", "SELECT A PET TO VIEW ITS DETAILS", 20, 80, 636, 70, 23, v_u_7.muted, Enum.TextXAlignment.Center)
							return
						end
						v_u_3.PetRim(v_u_138, v129.r)
						local v139 = v_u_72
						if not v139 then
							if v_u_128 then
								v139 = v_u_128.shiny
							else
								v139 = v_u_128
							end
						end
						local v140 = v_u_3.Icon(v_u_138, v_u_1.Assets.Pets, 11 + v129.r, 12, 5, 140)
						local v141 = v_u_19
						v_u_128 = v_u_128
						if v_u_128 then
							local v142 = v_u_49
						end
						v141(v140, v142, v129, v139)
						local v143 = v_u_5.Shine
						if v139 then
							local v144
							if v_u_128 then
								v144 = v_u_128.hideShine
							else
								v144 = v_u_128
							end
							local v145 = not v144
						end
						v143(v140, v145)
						if v_u_128 and v_u_128.shiny then
							v_u_10(v_u_138, "PetShine", v_u_128.hideShine and "SHOW SPARKLES" or "HIDE SPARKLES", 365, 98, 133, 45, function()
								-- upvalues: (ref) p_u_44, (copy) v_u_128, (ref) v_u_4, (copy) v_u_138
								p_u_44:Request("PetShine", {
									["uid"] = v_u_128.uid,
									["show"] = v_u_128.hideShine == true
								}, v_u_4.WhileVisible(p_u_44, v_u_138, function()
									-- upvalues: (ref) p_u_44, (ref) v_u_128
									p_u_44:Pets("bag", v_u_128.uid)
								end))
							end, v_u_7.purple, 14)
						end
						local v146 = v_u_9
						local v147 = v139 and (p_u_44.hudThai and "\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136 " or "SHINY " or "") or ""
						local v148 = v129.name
						v146(v_u_138, "PetName", v147 .. require(script.Parent.HudLanguage).text(p_u_44, v148), 164, 8, v_u_128 and 226 or 248, 32, 23, v_u_7.silver)
						local v149 = v_u_9
						local v150 = "PetRarity"
						local v151 = v_u_1.Rarity[v129.r].name
						local v152 = require(script.Parent.HudLanguage).text(p_u_44, v151)
						local v153 = "   "
						local v154
						if v_u_128 then
							local v155 = v_u_128.stars
							local v156 = v_u_128.stars == 1 and " STAR (MAX 5)" or " STARS (MAX 5)"
							v154 = v155 .. (p_u_44.hudThai and " \224\184\148\224\184\178\224\184\167 (\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 5)" or v156)
							if not v154 then
								v154 = p_u_44.petEggKind == "beast" and (p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\184\173\224\184\170\224\184\185\224\184\163" or "BEAST EGG") or (p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140" or "PET EGG")
							end
						else
							v154 = p_u_44.petEggKind == "beast" and (p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\184\173\224\184\170\224\184\185\224\184\163" or "BEAST EGG") or (p_u_44.hudThai and "\224\185\132\224\184\130\224\185\136\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140" or "PET EGG")
						end
						v149(v_u_138, v150, v152 .. v153 .. v154, 164, 43, v_u_128 and 195 or 310, 25, 16, v_u_21(v129))
						local v157 = v_u_1.Heroes[v129.designHunter]
						local v158 = v_u_9
						local v159 = "PetRole"
						local v160 = v129.starborn and (p_u_44.hudThai and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH CACHE")
						if not v160 then
							local v161 = v157.shortName
							v160 = require(script.Parent.HudLanguage).text(p_u_44, v161) .. (p_u_44.hudThai and " / \224\184\132\224\184\185\224\185\136\224\184\171\224\184\185" or " / COMPANION")
						end
						v158(v_u_138, v159, v160, 164, 70, v_u_128 and 195 or 310, 24, 15, v_u_7.green)
						local v162 = v_u_9
						local v163 = "PetRoll"
						local v164
						if v_u_128 then
							local v165 = p_u_44.hudThai and "\224\185\128\224\184\129\224\184\163\224\184\148 " or "ROLL "
							local v166 = v_u_1.Grade(v_u_128.q)
							local v167 = v_u_128.q * 100 + 0.5
							v164 = v165 .. v166 .. "  (" .. math.floor(v167) .. "%)" or "ROLLED BOOST RANGE"
						else
							v164 = "ROLLED BOOST RANGE"
						end
						v162(v_u_138, v163, v164, 164, 97, 198, 24, 17, v_u_7.pink)
						if v_u_128 then
							v_u_10(v_u_138, "PetLock", v_u_128.locked and (p_u_44.hudThai and "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129" or "UNLOCK") or (p_u_44.hudThai and "\224\184\165\224\185\135\224\184\173\224\184\129" or "LOCK"), 398, 7, 100, 32, function()
								-- upvalues: (ref) p_u_44, (copy) v_u_128, (ref) v_u_4, (copy) v_u_138
								p_u_44:Request("PetLock", {
									["uid"] = v_u_128.uid,
									["value"] = not v_u_128.locked
								}, v_u_4.WhileVisible(p_u_44, v_u_138, function()
									-- upvalues: (ref) p_u_44
									p_u_44:Pets()
								end))
							end, v_u_7.line, 13)
							v_u_10(v_u_138, "PetEquip", v_u_49.petId == v_u_128.uid and (p_u_44.hudThai and "\224\184\150\224\184\173\224\184\148" or "UNEQUIP") or (p_u_44.hudThai and "\224\184\170\224\184\167\224\184\161\224\185\131\224\184\170\224\185\136" or "EQUIP"), 506, 7, 156, 40, function()
								-- upvalues: (ref) p_u_44, (ref) v_u_49, (copy) v_u_128, (ref) v_u_4, (copy) v_u_138
								p_u_44:Request("PetEquip", {
									["uid"] = v_u_49.petId == v_u_128.uid and "" or v_u_128.uid
								}, v_u_4.WhileVisible(p_u_44, v_u_138, function()
									-- upvalues: (ref) p_u_44
									p_u_44:Pets()
								end))
							end, v_u_49.petId == v_u_128.uid and v_u_7.red or v_u_7.green, 17)
							v_u_10(v_u_138, "SwapPetStars", p_u_44.hudThai and "\224\184\170\224\184\165\224\184\177\224\184\154\224\184\148\224\184\178\224\184\167" or "SWAP STARS", 365, 50, 133, 42, function()
								-- upvalues: (ref) p_u_44, (copy) v_u_128
								p_u_44:PetStarSwap(v_u_128.uid)
							end, v_u_7.blue, 15)
							local v_u_168 = v_u_23(v_u_49, v_u_128)
							local v_u_169 = v_u_128.stars + 1
							v_u_10(v_u_138, "PetFuse", v_u_128.stars >= 5 and (p_u_44.hudThai and "\224\184\148\224\184\178\224\184\167\224\185\128\224\184\149\224\185\135\224\184\161" or "MAX STARS") or (p_u_44.hudThai and "\224\184\163\224\184\167\224\184\161\224\184\148\224\184\178\224\184\167 " or "FUSE / ") .. #v_u_168 .. (p_u_44.hudThai and " / " or " OF ") .. v_u_169, 506, 57, 156, 40, function()
								-- upvalues: (copy) v_u_128, (copy) v_u_168, (copy) v_u_169, (ref) p_u_44
								if v_u_128.stars < 5 and v_u_169 <= #v_u_168 then
									p_u_44:PetFusion(v_u_128.uid)
								else
									p_u_44:Toast(v_u_128.stars >= 5 and "MAX STARS" or "NEED " .. v_u_169 .. " UNLOCKED SPARE COPIES", true)
								end
							end, v_u_169 <= #v_u_168 and v_u_7.gold or v_u_7.line, 14)
							v_u_9(v_u_138, "PetCopyCount", #v_u_168 .. (p_u_44.hudThai and " \224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179\224\184\151\224\184\181\224\185\136\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129" or " UNLOCKED SPARE COPIES"), 164, 126, 198, 24, 14, v_u_7.muted)
							if v_u_1.PetCanSell(v_u_49, v_u_128.uid) then
								v_u_10(v_u_138, "PetSellSingle", (p_u_44.hudThai and "\224\184\130\224\184\178\224\184\162 +" or "SELL +") .. v_u_1.PetSalePrice(v_u_128), 506, 105, 156, 43, function()
									-- upvalues: (ref) p_u_44, (copy) v_u_128
									p_u_44:PetSale({
										[v_u_128.uid] = true
									}, false, true)
								end, v_u_7.red, 16)
							else
								local v170 = v_u_9
								local v171 = v_u_138
								local v172 = "SellBlocked"
								local v173
								if v129.winter then
									v173 = p_u_44.gui:GetAttribute("ThaiText") and "\224\184\156\224\184\185\224\184\129\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181" or "BOUND"
								else
									v173 = v_u_128.locked and (p_u_44.hudThai and "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\130\224\184\178\224\184\162" or "UNLOCK TO SELL") or (p_u_44.hudThai and "\224\184\150\224\184\173\224\184\148\224\184\129\224\185\136\224\184\173\224\184\153\224\184\130\224\184\178\224\184\162" or "UNEQUIP TO SELL")
								end
								v170(v171, v172, v173, 506, 105, 156, 43, 15, v_u_7.muted, Enum.TextXAlignment.Center)
							end
						else
							v_u_9(v_u_138, "PetOdds", (v_u_72 and "SHINY RATE " or "NORMAL RATE ") .. v_u_1.DropPercent(v129.weight / (v129.winter and 100000 or 100) * (v_u_72 and v_u_1.PetShinyChance or 1 - v_u_1.PetShinyChance)), 412, 10, 249, 30, 17, v_u_7.gold, Enum.TextXAlignment.Right)
							v_u_9(v_u_138, "ShinyOdds", "PREVIEW ONLY / SHINY 1%", 475, 45, 186, 36, 15, v_u_7.muted, Enum.TextXAlignment.Right)
							local v174 = 0
							local v_u_175 = nil
							for v176, v177 in pairs(v_u_49.pets) do
								if v177.def ~= v129.id or (v177.beast == true ~= v_u_71 or v177.shiny == true ~= v_u_72) then
									continue
								end
								v174 = v174 + 1
								v_u_175 = v_u_175 or v176
							end
							v_u_9(v_u_138, "PetCopiesOwned", v174 > 0 and (v174 .. " IN STORAGE" or "NONE IN STORAGE") or "NONE IN STORAGE", 164, 124, 300, 30, 16, v174 > 0 and v_u_7.green or v_u_7.muted)
							v_u_10(v_u_138, "SeePetCopies", "SEE MY COPIES", 486, 106, 176, 40, v_u_175 and (function()
								-- upvalues: (ref) p_u_44, (ref) v_u_72, (ref) v_u_175
								p_u_44.petShiny = v_u_72
								p_u_44:Pets("bag", v_u_175)
							end or nil) or nil, v_u_175 and v_u_7.blue or v_u_7.line, 15)
						end
						local v178 = p_u_47 and v_u_128
						local v179 = v_u_3.Scroll(v_u_138, 8, 156, 660, 118, v178 and 310 or 194)
						v179.Name = "PetAbilityScroll"
						local v180, v181, v182 = v_u_8.SkillInfo(v129)
						if v178 then
							v_u_9(v179, "FusionSuccess", "FUSION COMPLETE", 8, 0, 635, 27, 19, v_u_7.gold, Enum.TextXAlignment.Center)
							v_u_9(v179, "FusionChange", v_u_13[v129.stat] .. string.format("  +%.2f%%  ->  +%.2f%%", p_u_47 * 100, v_u_22(v_u_128) * 100), 8, 30, 635, 38, 24, v_u_7.green, Enum.TextXAlignment.Center)
							v_u_9(v179, "FusionActive", v_u_49.petId == v_u_128.uid and (p_u_44.b and (p_u_44.b.mode == "infinite" and not p_u_44.b.done) and "EQUIPPED / CHANGES APPLY NEXT WAVE" or "EQUIPPED / ACTIVE NEXT BATTLE") or "EQUIP THIS PET TO BOOST YOUR TEAM", 8, 70, 635, 26, 16, v_u_7.silver, Enum.TextXAlignment.Center)
							v179 = v_u_4.Frame(v179, "MorePetInfo", 0, 118, 646, 194)
						end
						local v183 = v_u_9
						local v184 = "AbilityName"
						if p_u_44.hudThai and (v129.starborn or (v129.rift or v129.winter)) then
							local v185 = v129.abilityName
							v180 = require(script.Parent.HudLanguage).text(p_u_44, v185) .. " / \224\184\151\224\184\184\224\184\129 15 \224\184\167\224\184\180" or v180
						end
						v183(v179, v184, v180, 8, 0, 635, 23, 18, v_u_7.pink)
						v_u_9(v179, "AbilityDescription", require(script.Parent.HudLanguage).text(p_u_44, v181), 8, 23, 635, 41, 18, v_u_7.silver)
						v_u_9(v179, "PassiveTitle", p_u_44.hudThai and "\224\184\170\224\184\129\224\184\180\224\184\165\224\184\149\224\184\180\224\184\148\224\184\149\224\184\177\224\184\167\224\184\170\224\184\179\224\184\171\224\184\163\224\184\177\224\184\154\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161" or "PASSIVE ABILITY - FOR YOUR WHOLE TEAM", 8, 66, 635, 22, 16, v_u_7.gold)
						local v186 = v_u_9
						local v187 = "PetDesign"
						local v188
						if v129.starborn then
							local v189 = v129.designNote
							v188 = require(script.Parent.HudLanguage).text(p_u_44, v189)
							if not v188 then
								v188 = (v129.rift or v129.winter) and (p_u_44.hudThai and v129.designNote:gsub("%u+", v_u_24) or v129.designNote) or v157.series .. " / " .. v129.designNote
							end
						else
							v188 = (v129.rift or v129.winter) and (p_u_44.hudThai and v129.designNote:gsub("%u+", v_u_24) or v129.designNote) or v157.series .. " / " .. v129.designNote
						end
						v186(v179, v187, v188, 8, 122, 635, 61, 16, v_u_7.silver)
						if v_u_128 and (v129.winter or v129.rift) then
							local v190
							if v129.winter then
								v190 = v_u_1.Winter.petStats(v_u_128)
							else
								v190 = require(script.Parent.UD1TrialPet).stats(v129.rift, v_u_128.stars, v_u_128.shiny, v_u_128.q)
							end
							local v191 = {}
							for _, v192 in ipairs({
								"hp",
								"atk",
								"crit",
								"spd",
								"en",
								"sp",
								"dr",
								"ls",
								"ev"
							}) do
								if not v190[v192] then
									continue
								end
								local v193 = (p_u_44.hudThai and v_u_24[v192:upper()] or v192:upper()) .. " +" .. string.format("%.2f%%", 100 * v190[v192])
								table.insert(v191, v193)
							end
							v_u_9(v179, "PassiveValue", table.concat(v191, "   "), 8, 87, 635, 33, #v191 > 4 and 13 or 16, v_u_7.green)
						else
							if v_u_128 then
								v_u_128 = v_u_22(v_u_128)
							end
							local function v196(p194) -- name: range
								-- upvalues: (ref) v_u_22, (ref) v_u_72
								local v195 = {
									["value"] = p194,
									["shiny"] = v_u_72
								}
								return string.format("%.1f", v_u_22(v195) * 100):gsub("%.0$", "")
							end
							v_u_9(v179, "PassiveValue", v_u_128 and "+" .. string.format("%.2f%%", v_u_128 * 100) .. " " .. v182 .. " (INCLUDING STARS / SHINY)" or v196(v129.lo) .. "-" .. v196(v129.hi) .. "% " .. v_u_13[v129.stat], 8, 88, 635, 26, 18, v_u_7.green)
						end
					end
					local v_u_198 = {}
					local function v205() -- name: showDetail
						-- upvalues: (copy) v_u_198, (copy) v_u_100, (copy) v_u_197
						for _, v199 in ipairs(v_u_198) do
							v199:Destroy()
						end
						local v200 = v_u_198
						table.clear(v200)
						local v201 = {}
						for _, v202 in ipairs(v_u_100:GetChildren()) do
							v201[v202] = true
						end
						v_u_197()
						for _, v203 in ipairs(v_u_100:GetChildren()) do
							if v201[v203] then
								continue
							end
							local v204 = v_u_198
							table.insert(v204, v203)
						end
					end
					v205()
					if v_u_50 == "bag" then
						if v_u_49.rift or v_u_49.winter26 then
							local v206 = Enum.TextXAlignment.Center
							local v_u_207 = v_u_49.settings.petAutoLock ~= false
							local v_u_208 = 0
							for _ in pairs(v_u_1.LockedEggPets(v_u_49)) do
								v_u_208 = v_u_208 + 1
							end
							local v_u_209 = v_u_4.WhileVisible(p_u_44, v_u_100, function()
								-- upvalues: (copy) p_u_44
								p_u_44:Pets("bag")
							end)
							v_u_9(v_u_100, "EggLockTitle", p_u_44.hudThai and "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\136\224\184\178\224\184\129\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129 \224\185\129\224\184\165\224\184\176\224\185\132\224\184\130\224\185\136\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140" or "RIFT / WINTER EGG PETS", 876, 356, 162, 44, 15, v_u_7.gold, v206)
							v_u_10(v_u_100, "EggAutoLock", v_u_207 and (p_u_44.hudThai and "\224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180\n\224\185\128\224\184\155\224\184\180\224\184\148" or "AUTO LOCK\nON") or (p_u_44.hudThai and "\224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180\n\224\184\155\224\184\180\224\184\148" or "AUTO LOCK\nOFF"), 876, 406, 162, 62, function()
								-- upvalues: (copy) p_u_44, (copy) v_u_207, (copy) v_u_209
								p_u_44:Request("Setting", {
									["key"] = "petAutoLock",
									["value"] = nil,
									["value"] = not v_u_207
								}, v_u_209)
							end, v_u_207 and v_u_7.green or v_u_7.line, 16)
							v_u_10(v_u_100, "EggUnlockAll", (p_u_44.hudThai and "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\n" or "UNLOCK ALL\n") .. v_u_208, 876, 474, 162, 62, function()
								-- upvalues: (ref) v_u_208, (copy) p_u_44
								if v_u_208 == 0 then
									p_u_44:Toast("NO LOCKED EGG PETS", true)
								else
									local v210 = p_u_44
									local v211 = "UNLOCK " .. v_u_208 .. " RIFT / WINTER EGG PETS?\nTHEY CAN THEN BE FUSED, AND RIFT PETS CAN BE SOLD."
									local v212 = "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\136\224\184\178\224\184\129\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129\224\185\129\224\184\165\224\184\176\224\185\132\224\184\130\224\185\136\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140 " .. v_u_208 .. " \224\184\149\224\184\177\224\184\167?\n\224\184\136\224\184\178\224\184\129\224\184\153\224\184\177\224\185\137\224\184\153\224\184\136\224\184\176\224\184\163\224\184\167\224\184\161\224\184\148\224\184\178\224\184\167\224\185\132\224\184\148\224\185\137 \224\185\129\224\184\165\224\184\176\224\184\130\224\184\178\224\184\162\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129\224\185\132\224\184\148\224\185\137"
									if p_u_44.hudThai then
										v211 = v212 or v211
									end
									v210:Confirm(v211, function()
										-- upvalues: (ref) p_u_44
										p_u_44:Request("PetUnlockEggs", {
											["confirm"] = true
										}, function()
											-- upvalues: (ref) p_u_44
											p_u_44:Pets("bag")
										end, function(p213)
											-- upvalues: (ref) p_u_44
											p_u_44:Pets("bag")
											p_u_44:Toast(p213, true)
										end)
									end, function()
										-- upvalues: (ref) p_u_44
										p_u_44:Pets("bag")
									end, p_u_44.hudThai and "\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "UNLOCK ALL")
								end
							end, v_u_208 > 0 and v_u_7.blue or v_u_7.line, 16)
							v_u_9(v_u_100, "EggLockHelp", v_u_207 and (p_u_44.hudThai and "\224\184\149\224\184\177\224\184\167\224\184\151\224\184\181\224\185\136\224\184\159\224\184\177\224\184\129\224\185\131\224\184\171\224\184\161\224\185\136\224\184\136\224\184\176\224\184\165\224\185\135\224\184\173\224\184\129\224\185\132\224\184\167\224\185\137\224\185\131\224\184\171\224\185\137" or "NEW PETS HATCH LOCKED.") or (p_u_44.hudThai and "\224\184\149\224\184\177\224\184\167\224\184\151\224\184\181\224\185\136\224\184\159\224\184\177\224\184\129\224\185\131\224\184\171\224\184\161\224\185\136\224\184\136\224\184\176\224\185\132\224\184\161\224\185\136\224\184\165\224\185\135\224\184\173\224\184\129" or "NEW PETS HATCH UNLOCKED."), 876, 542, 162, 52, 14, v_u_7.muted, v206)
						end
					end
				else
					return
				end
			end
		else
			return
		end
	end
	function p43.PetSale(p_u_214, p_u_215, p_u_216, p_u_217) -- name: PetSale
		-- upvalues: (ref) v_u_4, (ref) v_u_1, (ref) v_u_9, (ref) v_u_7, (ref) v_u_10, (ref) v_u_3, (ref) v_u_42
		local v_u_218 = p_u_214.p
		local v_u_219 = {}
		local v_u_220 = Enum.TextXAlignment.Center
		local function v221() -- name: back
			-- upvalues: (copy) p_u_214
			p_u_214:Pets("bag")
		end
		local v222 = v_u_4.Page(p_u_214, p_u_217 and "CONFIRM SALE" or (p_u_216 and "SELL EXTRAS" or "SELL PETS"), 992, 598, v221)
		p_u_214.modalPage = "pet_sale"
		local v223
		if p_u_216 then
			v223 = v_u_1.PetExtras(v_u_218)
		else
			v223 = p_u_216
		end
		for v224 in pairs(p_u_215) do
			if v_u_1.PetCanSell(v_u_218, v224) and (not v223 or v223[v224]) then
				continue
			end
			p_u_215[v224] = nil
		end
		for v225 in pairs(v_u_218.pets) do
			if not v_u_1.PetCanSell(v_u_218, v225) or (p_u_217 or v223 and not v223[v225]) and not p_u_215[v225] then
				continue
			end
			table.insert(v_u_219, v225)
		end
		table.sort(v_u_219, function(p226, p227)
			-- upvalues: (ref) v_u_1, (copy) v_u_218
			local v228 = v_u_1.PetSalePrice(v_u_218.pets[p226])
			local v229 = v_u_1.PetSalePrice(v_u_218.pets[p227])
			if v228 == v229 then
				return p226 < p227
			else
				return v228 < v229
			end
		end)
		v_u_9(v222, "Hint", p_u_217 and "THIS SALE CANNOT BE UNDONE" or (p_u_216 and "RARE + EPIC ONLY / BEST, SHINY AND STARRED PETS ARE KEPT" or "TAP TO SELECT \226\128\162 LOCKED AND EQUIPPED PETS ARE HIDDEN"), 15, 55, 962, 34, 20, p_u_217 and v_u_7.red or v_u_7.silver, v_u_220)
		local v_u_230 = p_u_214.gui
		if v_u_230 then
			if p_u_214.gui.AbsoluteSize.Y > 0 then
				v_u_230 = p_u_214.gui.AbsoluteSize.Y < 520
			else
				v_u_230 = false
			end
		end
		local v231 = not p_u_217
		if v231 then
			v231 = not p_u_216
		end
		if v231 then
			v_u_9(v222, "QuickHint", "NO STARS / NON-SHINY", 24, 94, 232, 58, 18, v_u_7.gold, v_u_220)
			for v_u_232 = 1, 4 do
				v_u_10(v222, "SellTier_" .. v_u_232, v_u_1.Rarity[v_u_232].name, (v_u_232 - 1) * 178 + 262, 94, 168, 58, function()
					-- upvalues: (copy) v_u_219, (copy) v_u_218, (ref) v_u_1, (copy) v_u_232, (copy) p_u_215, (copy) p_u_214, (copy) p_u_216
					local v233 = false
					for _, v234 in ipairs(v_u_219) do
						local v235 = v_u_218.pets[v234]
						if v_u_1.PetById[v235.def].r ~= v_u_232 or (v235.shiny or v235.stars ~= 0) then
							continue
						end
						p_u_215[v234] = true
						v233 = true
					end
					if v233 then
						p_u_214:PetSale(p_u_215, p_u_216, false)
					else
						p_u_214:Toast("NO MATCHING PETS", true)
					end
				end, Color3.fromHex(v_u_1.Rarity[v_u_232].color), 19)
			end
		end
		local v_u_236 = v_u_230 and 6 or 8
		local v_u_237 = v_u_230 and 176 or 134
		local v238 = v231 and 274 or 336
		local v239 = v_u_3.Scroll
		local v240 = 435 - v238
		local v241 = #v_u_219 / v_u_236
		local v242 = math.ceil(v241) * v_u_237 + 6
		local v_u_243 = v239(v222, 24, v240, 948, v238, (math.max(v238, v242)))
		v_u_243.Name = "SaleGrid"
		local v_u_244 = v_u_9(v222, "Quote", "", 24, 438, 944, 44, 24, v_u_7.green, v_u_220)
		local function v_u_250() -- name: quote
			-- upvalues: (copy) v_u_219, (copy) p_u_215, (copy) v_u_218, (ref) v_u_1, (copy) v_u_244, (ref) v_u_7
			local v245 = {}
			local v246 = 0
			local v247 = 0
			for _, v248 in ipairs(v_u_219) do
				if not p_u_215[v248] then
					continue
				end
				local v249 = v_u_218.pets[v248]
				table.insert(v245, v248)
				v246 = v246 + v_u_1.PetSalePrice(v249)
				if not v249.shiny and (v249.stars <= 0 and v_u_1.PetDef(v249).r < 3) then
					continue
				end
				v247 = v247 + 1
			end
			v_u_244.Text = #v245 .. " PETS    /    +" .. v246 .. " GEMS" .. (v247 > 0 and ("    /    " .. v247 .. " LEGENDARY+, SHINY OR STARRED" or "") or "")
			v_u_244.TextColor3 = v247 > 0 and v_u_7.gold or v_u_7.green
			return v245, v246
		end
		if #v_u_219 == 0 then
			v_u_9(v_u_243, "Empty", p_u_216 and "NO SPARE PETS TO SELL" or "NO PETS AVAILABLE TO SELL", 10, 120, 915, 48, 23, v_u_7.gold, v_u_220)
		end
		v_u_3.MountRows(v_u_243, #v_u_219, v_u_236, v_u_237, function(p251)
			-- upvalues: (copy) v_u_219, (copy) v_u_218, (ref) v_u_1, (copy) v_u_236, (copy) v_u_230, (copy) v_u_237, (ref) v_u_42, (copy) v_u_243, (copy) p_u_217, (copy) p_u_215, (ref) v_u_3, (copy) v_u_250, (ref) v_u_9, (ref) v_u_7, (copy) v_u_220
			local v_u_252 = v_u_219[p251]
			local v253 = v_u_218.pets[v_u_252]
			local v254 = v_u_1.PetDef(v253)
			local v255 = 8 + (p251 - 1) % v_u_236 * (v_u_230 and 155 or 116)
			local v256 = (p251 - 1) / v_u_236
			local v257 = 6 + math.floor(v256) * v_u_237
			local v_u_258 = nil
			local v_u_259 = nil
			v_u_258 = v_u_42(v_u_243, "Sale_" .. v_u_252, v254, v255, v257, function()
				-- upvalues: (ref) p_u_217, (ref) p_u_215, (copy) v_u_252, (ref) v_u_259, (ref) v_u_3, (ref) v_u_258, (ref) v_u_250
				if not p_u_217 then
					p_u_215[v_u_252] = not p_u_215[v_u_252] or nil
					v_u_259.Visible = p_u_215[v_u_252] == true
					v_u_3.PetSelected(v_u_258, v_u_259.Visible)
					v_u_250()
				end
			end, v253, p_u_215[v_u_252], false, v_u_218)
			if v_u_230 then
				local v260 = Instance.new("UIScale")
				v260.Scale = 1.32
				v260.Parent = v_u_258.Parent.Parent.Parent
			end
			v_u_259 = v_u_9(v_u_258, "Chosen", "OK", 56, 44, 35, 25, 17, v_u_7.green, v_u_220)
			v_u_259.Visible = p_u_215[v_u_252] == true
			v_u_9(v_u_258, "Price", "+" .. v_u_1.PetSalePrice(v253), -6, 96, 100, 24, 18, v_u_7.cyan, v_u_220)
		end)
		local v_u_261, v_u_262 = v_u_250()
		v_u_10(v222, "Cancel", "CANCEL", 24, 497, 242, 68, v221, v_u_7.line, 20)
		v_u_10(v222, "Change", p_u_217 and "EDIT" or "CLEAR", 277, 497, 215, 68, function()
			-- upvalues: (copy) p_u_217, (copy) p_u_214, (copy) p_u_215, (copy) p_u_216
			if p_u_217 then
				p_u_214:PetSale(p_u_215, p_u_216, false)
			else
				p_u_214:PetSale({}, p_u_216)
			end
		end, v_u_7.blue, 20)
		local v_u_263 = false
		v_u_10(v222, "Next", p_u_217 and "CONFIRM SALE" or "REVIEW SALE", 504, 497, 464, 68, function()
			-- upvalues: (ref) v_u_263, (copy) p_u_214, (copy) v_u_250, (copy) p_u_217, (copy) p_u_215, (copy) p_u_216, (copy) v_u_261, (copy) v_u_262
			if v_u_263 or p_u_214.busy then
				return
			elseif #v_u_250() == 0 then
				p_u_214:Toast("SELECT PETS TO SELL", true)
				return
			elseif p_u_217 then
				v_u_263 = true
				p_u_214:Request("PetSell", {
					["ids"] = v_u_261,
					["quote"] = v_u_262,
					["extras"] = p_u_216 == true
				}, function()
					-- upvalues: (ref) p_u_214
					if p_u_214.modalPage == "pet_sale" then
						p_u_214:Pets("bag")
					end
				end)
				task.delay(3, function()
					-- upvalues: (ref) v_u_263
					v_u_263 = false
				end)
			else
				p_u_214:PetSale(p_u_215, p_u_216, true)
			end
		end, p_u_217 and v_u_7.red or v_u_7.gold, 21)
	end
	function p43.PetSaleFilter(p_u_264, p_u_265) -- name: PetSaleFilter
		-- upvalues: (ref) v_u_4, (ref) v_u_1, (ref) v_u_9, (ref) v_u_7, (ref) v_u_3, (ref) v_u_11, (ref) v_u_21, (ref) v_u_10
		local function v_u_266()
			-- upvalues: (copy) p_u_264, (copy) p_u_265
			p_u_264.petEggKind = p_u_265
			p_u_264:Pets("index")
		end
		local v_u_267 = v_u_4.Page(p_u_264, "PET AUTO-SELL", 876, 528, v_u_266)
		p_u_264.modalPage = "pet_filter"
		local v268 = Enum.TextXAlignment.Center
		local v_u_269 = v_u_1.PetSaleMask(p_u_264.p, p_u_265)
		local v270 = p_u_265 == "beast" and v_u_1.BeastPets or v_u_1.Pets
		v_u_9(v_u_267, "FilterEgg", p_u_265 == "beast" and "BEAST EGGS ONLY" or "NORMAL EGGS ONLY", 24, 54, 828, 35, 23, v_u_7.gold, v268)
		v_u_9(v_u_267, "FilterHint", "SELL NEW HATCHES ONLY / EVEN THE FIRST COPY", 22, 91, 832, 32, 19, v_u_7.silver, v268)
		local v_u_271 = {}
		local function v_u_275() -- name: paint
			-- upvalues: (copy) v_u_271, (ref) v_u_1, (ref) v_u_269, (ref) v_u_3, (ref) v_u_7
			for v272, v273 in pairs(v_u_271) do
				local v274 = v_u_1.SellHatchedTier(v_u_269, v272)
				v273.Text = v274 and "SELL" or "KEEP"
				v_u_3.PaintButton(v273, v274 and v_u_7.orange or v_u_7.blue)
			end
		end
		for v276, v277 in ipairs(v270) do
			local v_u_278 = v277.r
			local v279 = 24 + (v276 - 1) % 2 * 420
			local v280 = (v276 - 1) / 2
			local v281 = math.floor(v280) * 111 + 138 + (#v270 == 2 and 52 or 0)
			local v282 = v_u_11(v_u_267, "FilterCard" .. v_u_278, v279, v281, 404, 98, v_u_21(v277))
			v_u_3.PetRim(v282, v277.r)
			local v283 = v_u_3.Icon(v282, v_u_1.Assets.Pets, 11 + v277.r, 4, 7, 70)
			v_u_3.PetForms.Apply(v283, v277, false)
			v_u_9(v282, "Tier", v_u_1.Rarity[v_u_278].name, 82, 6, 164, 35, 19, Color3.fromHex(v_u_1.Rarity[v277.r].color), v268)
			v_u_9(v282, "Price", "+" .. v_u_1.PetSalePrice({
				["def"] = v277.id,
				["beast"] = v277.beast
			}) .. " GEMS", 78, 43, 174, 34, 17, v_u_7.silver, v268)
			v_u_271[v_u_278] = v_u_10(v282, "TogglePetTier_" .. v_u_278, "KEEP", 254, 9, 128, 66, function()
				-- upvalues: (copy) v_u_267, (ref) v_u_269, (copy) v_u_278, (copy) v_u_275
				if not v_u_267:GetAttribute("SavingFilter") then
					local v284 = v_u_269
					local v285 = 2 ^ (v_u_278 - 1)
					v_u_269 = bit32.bxor(v284, v285)
					v_u_275()
				end
			end, v_u_7.blue, 21)
		end
		v_u_275()
		v_u_9(v_u_267, "Protection", "SHINY PETS AND PETS ALREADY IN STORAGE ARE SAFE", 16, 363, 844, 42, 18, v_u_7.cyan, v268)
		v_u_10(v_u_267, "PetFilterCancel", "CANCEL", 24, 428, 206, 72, v_u_266, v_u_7.line, 20)
		v_u_10(v_u_267, "PetFilterClear", "KEEP ALL", 244, 428, 224, 72, function()
			-- upvalues: (copy) v_u_267, (ref) v_u_269, (copy) v_u_275
			if not v_u_267:GetAttribute("SavingFilter") then
				v_u_269 = 0
				v_u_275()
			end
		end, v_u_7.blue, 19)
		v_u_10(v_u_267, "PetFilterSave", "SAVE FILTER", 482, 428, 370, 72, function()
			-- upvalues: (copy) p_u_264, (copy) v_u_267, (ref) v_u_269, (ref) v_u_1, (copy) p_u_265, (ref) v_u_4, (copy) v_u_266
			if p_u_264.busy or v_u_267:GetAttribute("SavingFilter") then
				return
			elseif v_u_269 == v_u_1.PetSaleMask(p_u_264.p, p_u_265) then
				p_u_264.petEggKind = p_u_265
				p_u_264:Pets("index")
			else
				v_u_267:SetAttribute("SavingFilter", true)
				p_u_264:Request("PetAutoSell", {
					["kind"] = p_u_265,
					["mask"] = v_u_269
				}, v_u_4.WhileVisible(p_u_264, v_u_267, v_u_266), v_u_4.WhileVisible(p_u_264, v_u_267, function(p286)
					-- upvalues: (ref) v_u_267, (ref) p_u_264
					v_u_267:SetAttribute("SavingFilter", nil)
					p_u_264:Toast(p286, true)
				end))
			end
		end, v_u_7.green, 22)
	end
	function p43.HatchEggs(p_u_287, p_u_288, p_u_289, p290, p291) -- name: HatchEggs
		-- upvalues: (ref) v_u_1, (ref) v_u_4
		if p_u_287.overlay and (p_u_288:IsDescendantOf(p_u_287.overlay) and not (p_u_288:GetAttribute("Hatching") or p_u_287.busy)) then
			if (p_u_289 == "beast" and p_u_287.p.beastEgg or p_u_287.p.egg) < p290 then
				p_u_287:Toast("NOT ENOUGH EGGS", true)
				return
			else
				local v292 = v_u_1.PetCapacity(p_u_287.p)
				local v293 = p_u_287.p
				local v294 = 0
				for _ in pairs(v293.pets) do
					v294 = v294 + 1
				end
				if v292 - v294 < p290 then
					p_u_287:Toast("PET STORAGE FULL", true)
				else
					p_u_288:SetAttribute("Hatching", true)
					p_u_287:Request("Hatch", {
						["kind"] = p_u_289,
						["count"] = p290,
						["mask"] = p291 or 0
					}, v_u_4.WhileVisible(p_u_287, p_u_288, function(p295)
						-- upvalues: (copy) p_u_287, (copy) p_u_289
						p_u_287.petEggKind = p_u_289
						p_u_287:PetHatchResult(p295.pets or {}, p_u_289)
					end), v_u_4.WhileVisible(p_u_287, p_u_288, function(p296)
						-- upvalues: (copy) p_u_288, (copy) p_u_287
						p_u_288:SetAttribute("Hatching", nil)
						p_u_287:Toast(p296, true)
					end))
				end
			end
		else
			return
		end
	end
	function p43.HatchActions(p_u_297, p298, p_u_299, p_u_300, p301, p302) -- name: HatchActions
		-- upvalues: (ref) v_u_1, (ref) v_u_4, (ref) v_u_10, (ref) v_u_7, (ref) v_u_3, (ref) v_u_9
		if p_u_300 == "rift" or p_u_300 == "winter" then
			return require(script.Parent.UD1Eggs).actions(p_u_297, p298, p_u_299, p_u_300, p301, p302)
		else
			local v303 = p_u_300 == "beast" and p_u_297.p.beastEgg or p_u_297.p.egg
			local v304 = v_u_1.PetCapacity(p_u_297.p)
			local v305 = p_u_297.p
			local v306 = 0
			local v307 = 0
			for _ in pairs(v305.pets) do
				v306 = v306 + 1
			end
			local v308 = v304 - v306
			local v309 = math.max(v307, v308)
			local v310 = #p_u_299
			local v_u_311 = math.min(v310, v303, v309, 10)
			local v_u_312 = v_u_1.PetSaleMask(p_u_297.p, p_u_300)
			local v_u_313 = v_u_4.Frame(p298, "HatchActions", p301, p302, 852, 76)
			local function v315() -- name: view
				-- upvalues: (copy) p_u_297, (copy) p_u_299
				p_u_297.petShiny = false
				for _, v314 in ipairs(p_u_299) do
					if not p_u_297.p.pets[v314.uid] then
						continue
					end
					p_u_297:Pets("bag", v314.uid)
					return
				end
				p_u_297:Pets("bag")
			end
			v_u_10(v_u_313, "HatchViewPets", "VIEW PETS", 0, 0, 224, 72, v315, v_u_7.blue, 19)
			v_u_10(v_u_313, "HatchMyEggs", "MY EGGS", 238, 0, 206, 72, function()
				-- upvalues: (copy) p_u_297, (copy) p_u_300, (copy) p_u_299
				p_u_297.petEggKind = p_u_300
				local v316 = p_u_297
				local v317 = p_u_299[1]
				if v317 then
					v317 = p_u_299[1].shiny == true
				end
				v316.petIndexShiny = v317
				local v318 = p_u_297
				local v319 = "index"
				local v320 = p_u_299[1]
				if v320 then
					v320 = p_u_299[1].def
				end
				v318:Pets(v319, v320)
			end, v_u_7.purple, 19)
			if v309 < 1 then
				v_u_10(v_u_313, "ManageFullBag", "STORAGE FULL / MANAGE PETS", 458, 0, 394, 72, v315, v_u_7.gold, 18)
				return
			elseif v_u_311 > 0 then
				local v321, v322 = v_u_10(v_u_313, "HatchAgain", "", 458, 0, 394, 72, function()
					-- upvalues: (copy) p_u_297, (copy) v_u_313, (copy) p_u_300, (copy) v_u_311, (copy) v_u_312
					p_u_297:HatchEggs(v_u_313, p_u_300, v_u_311, v_u_312)
				end, v_u_7.green, 21)
				v322.BackgroundColor3 = v_u_7.green
				v_u_3.EggTile(v322, p_u_300, 15, 3, 54)
				v_u_9(v322, "HatchAgainLabel", "HATCH AGAIN x" .. v_u_311, 74, 0, 300, 34, 22, v_u_7.silver, Enum.TextXAlignment.Center)
				v_u_9(v322, "EggsRemaining", (p_u_300 == "beast" and "BEAST EGGS LEFT " or "PET EGGS LEFT ") .. v303, 74, 34, 300, 24, 16, v_u_7.silver, Enum.TextXAlignment.Center)
				v321.ZIndex = v322.ZIndex + 10
			else
				v_u_9(v_u_313, "NoMoreEggs", p_u_300 == "beast" and "NO BEAST EGGS LEFT" or "NO PET EGGS LEFT", 458, 0, 394, 72, 18, v_u_7.gold, Enum.TextXAlignment.Center)
			end
		end
	end
	function p43.PetEggPanel(p_u_323, p324) -- name: PetEggPanel
		-- upvalues: (ref) v_u_2, (ref) v_u_11, (ref) v_u_9, (ref) v_u_7, (ref) v_u_10, (ref) v_u_1, (ref) v_u_3, (ref) v_u_21
		local v_u_325 = p_u_323.petEggKind or "egg"
		local v_u_326 = v_u_325 == "beast"
		local v327 = p_u_323.p
		local v328 = v_u_326 and v327.beastEgg or v327.egg
		v_u_2.Open(p_u_323, v_u_325)
		local v_u_329 = v_u_11(p324, "MyEggs", 24, 44, 320, 582)
		v_u_9(v_u_329, "EggTitle", "MY EGGS", 10, 8, 300, 24, 21, v_u_7.gold, Enum.TextXAlignment.Center)
		v_u_10(v_u_329, "EggPrevious", "<", 18, 84, 56, 52, function()
			-- upvalues: (copy) p_u_323, (copy) v_u_326
			p_u_323.petEggKind = v_u_326 and "egg" or "beast"
			p_u_323:Pets("index")
		end, v_u_7.purple, 26)
		v_u_10(v_u_329, "EggNext", ">", 246, 84, 56, 52, function()
			-- upvalues: (copy) p_u_323, (copy) v_u_326
			p_u_323.petEggKind = v_u_326 and "egg" or "beast"
			p_u_323:Pets("index")
		end, v_u_7.purple, 26)
		v_u_2.Bind(p_u_323, v_u_329:FindFirstChild("EggPrevious"), v_u_326 and "egg" or "beast")
		v_u_2.Bind(p_u_323, v_u_329:FindFirstChild("EggNext"), v_u_326 and "egg" or "beast")
		local v330 = v_u_1.ItemTier[v_u_325]
		local v331 = v_u_11(v_u_329, "EggSlot", 90, 40, 140, 140, Color3.fromHex(v_u_1.Rarity[v330].color))
		v_u_3.PetRim(v331, v330)
		v_u_3.Icon(v331, v_u_326 and v_u_1.Assets.BeastEgg or v_u_1.Assets.PetEgg, 0, 15, 3, 110)
		v_u_9(v331, "EggCount", "x" .. v328, 45, 0, 84, 26, 24, v_u_7.silver, Enum.TextXAlignment.Right)
		v_u_9(v331, "EggKind", v_u_326 and "BEAST EGG" or "PET EGG", 6, 110, 128, 24, 16, v_u_7.gold, Enum.TextXAlignment.Center)
		v_u_9(v_u_329, "EggOwned", "BOTH FORMS COMBINED", 12, 190, 296, 25, 17, v_u_7.gold, Enum.TextXAlignment.Center)
		for v332, v333 in ipairs(v_u_326 and v_u_1.BeastPets or v_u_1.Pets) do
			local v334 = v333.weight
			v_u_9(v_u_329, "EggOdds_" .. v333.id, v333.name .. " " .. v334 .. "%", 20, 220 + (v332 - 1) * 22, 280, 22, 14, v_u_21(v333))
		end
		if v_u_326 then
			v_u_9(v_u_329, "BeastBuffs", "DUSK FOX / CRIT + SHIELD", 15, 268, 290, 22, 15, v_u_7.pink)
			v_u_9(v_u_329, "BeastStorm", "TEMPEST CRANE / ENERGY + ATK", 15, 292, 290, 22, 15, v_u_7.cyan)
		end
		v_u_9(v_u_329, "EggDescription", v_u_326 and "Fuse matching Beast pets only. Shiny chance: 1%." or "Every pet rolls its own boost. Fuse spare copies for stars. Shiny chance: 1%.", 15, 318, 290, 42, 14, v_u_7.muted)
		local v335 = v_u_1.PetCapacity(v327)
		local v336 = 0
		local v337 = 0
		for _ in pairs(v327.pets) do
			v336 = v336 + 1
		end
		local v338 = v335 - v336
		local v339 = math.max(v337, v338)
		local v340 = math.min(10, v328, v339)
		local v_u_341 = v_u_1.PetSaleMask(v327, v_u_325)
		if v339 == 0 then
			v_u_10(v_u_329, "ManageFullBag", "STORAGE FULL / MANAGE PETS", 15, 364, 290, 56, function()
				-- upvalues: (copy) p_u_323
				p_u_323.petShiny = false
				p_u_323:Pets("bag")
			end, v_u_7.gold, 16)
		else
			for v342, v_u_343 in ipairs(v340 > 1 and ({ 1, v340 } or { 1 }) or { 1 }) do
				v_u_10(v_u_329, "Hatch_" .. v_u_343, "HATCH x" .. v_u_343, 15 + (v342 - 1) * 149, 364, v340 > 1 and 141 or 290, 56, function()
					-- upvalues: (copy) p_u_323, (copy) v_u_329, (copy) v_u_325, (copy) v_u_343, (copy) v_u_341
					p_u_323:HatchEggs(v_u_329, v_u_325, v_u_343, v_u_341)
				end, v_u_343 <= v328 and v_u_7.green or v_u_7.line, 18)
			end
		end
		local v344 = Enum.TextXAlignment.Center
		local _, v345 = v_u_10(v_u_329, "PetAutoSell", "", 15, 429, 290, 64, function()
			-- upvalues: (copy) p_u_323, (copy) v_u_325
			p_u_323:PetSaleFilter(v_u_325)
		end, v_u_341 == 0 and v_u_7.blue or v_u_7.orange)
		v345.BackgroundColor3 = v_u_341 == 0 and v_u_7.blue or v_u_7.orange
		v_u_9(v345, "SellState", v_u_341 == 0 and "AUTO-SELL / OFF" or "AUTO-SELL / ON", 0, 0, 274, v_u_341 == 0 and 48 or 23, 18, v_u_7.silver, v344)
		local v346 = {}
		for _, v347 in ipairs(v_u_326 and v_u_1.BeastPets or v_u_1.Pets) do
			if not v_u_1.SellHatchedTier(v_u_341, v347.r) then
				continue
			end
			table.insert(v346, v347)
		end
		for v348, v349 in ipairs(v346) do
			local v350 = 274 / #v346
			v_u_9(v345, "Selling_" .. v349.r, v_u_1.Rarity[v349.r].name, (v348 - 1) * v350, 24, v350, 22, 15, v_u_7.silver, v344)
		end
		v_u_9(v_u_329, "EggHow", "HOW TO GET " .. (v_u_326 and "BEAST EGGS" or "PET EGGS"), 15, 497, 290, 19, 15, v_u_7.gold, Enum.TextXAlignment.Center)
		v_u_9(v_u_329, "EggSources", v_u_326 and "Clear Boss Rush or claim the fifth daily reward." or "Battle drops and daily rewards.", 15, 516, 290, 28, 14, v_u_7.muted, v344)
		local v351 = v_u_9
		local v352 = v_u_1.PetCapacity(v327)
		local v353 = 0
		local v354 = 0
		local v355 = "ROOM FOR "
		local v356 = "PetRoom"
		for _ in pairs(v327.pets) do
			v353 = v353 + 1
		end
		local v357 = v352 - v353
		v351(v_u_329, v356, v355 .. math.max(v354, v357) .. " MORE PETS", 15, 546, 290, 19, 15, v_u_7.muted, Enum.TextXAlignment.Center)
	end
	function p43.PetStarSwap(p_u_358, p_u_359, p360) -- name: PetStarSwap
		-- upvalues: (ref) v_u_6, (ref) v_u_1, (ref) v_u_4, (ref) v_u_3, (ref) v_u_19, (ref) v_u_5, (ref) v_u_9, (ref) v_u_7, (ref) v_u_22, (ref) v_u_11, (ref) v_u_21, (ref) v_u_13, (ref) v_u_10
		local v_u_361 = p_u_358.p
		local v362 = v_u_361.pets[p_u_359]
		local function v_u_363() -- name: bag
			-- upvalues: (copy) p_u_358, (copy) p_u_359
			p_u_358:Pets("bag", p_u_359)
		end
		local function v364() -- name: pick
			-- upvalues: (copy) p_u_358, (copy) p_u_359
			p_u_358:PetStarSwap(p_u_359)
		end
		local v365 = v_u_6.Invalid(v362, p_u_359)
		if v365 then
			p_u_358:Pets("bag", p_u_359)
			p_u_358:Toast(v365, true)
			return
		else
			local v366 = p360 and v_u_6.Reason(v_u_361, p_u_359, p360)
			if v366 then
				p_u_358:PetStarSwap(p_u_359)
				p_u_358:Toast(v366, true)
				return
			else
				local v_u_367 = v_u_1.PetDef(v362)
				local v368 = v_u_6.Cost()
				local v_u_369 = Enum.TextXAlignment.Center
				local v_u_370 = Enum.TextXAlignment.Right
				local v_u_371 = v_u_4.Page(p_u_358, p360 and "REVIEW PET STAR SWAP" or "SWAP PET STARS", 900, 552, p360 and v364 and v364 or v_u_363)
				p_u_358.modalPage = "pet_swap"
				local function v_u_377(p372, p373, p374, p375, p376) -- name: form
					-- upvalues: (ref) v_u_9, (ref) v_u_7, (copy) v_u_361, (copy) v_u_370
					v_u_9(p372, "Form", p373.shiny and "SHINY" or "NORMAL", p374, p375, p376, 25, 16, p373.shiny and v_u_7.pink or v_u_7.muted)
					if p373.uid == v_u_361.petId then
						v_u_9(p372, "Equipped", "EQUIPPED", p374 + p376 * 0.46, p375, p376 * 0.54, 25, 14, v_u_7.green, v_u_370)
					end
				end
				local v378 = v362.beast and "BEAST EGG" or "PET EGG"
				if p360 then
					local v379 = v_u_361.pets[p360]
					local v_u_380 = {
						["uid"] = p_u_359,
						["other"] = p360,
						["stars"] = v362.stars,
						["otherStars"] = v379.stars,
						["price"] = v368
					}
					v_u_9(v_u_371, "Species", v_u_367.name, 25, 52, 416, 40, 23, v_u_21(v_u_367))
					v_u_9(v_u_371, "Egg", v378, 450, 52, 424, 40, 19, v_u_7.cyan, v_u_370)
					local function v395(p381, p382, p383, p384) -- name: review
						-- upvalues: (ref) v_u_11, (copy) v_u_371, (ref) v_u_21, (copy) v_u_367, (ref) v_u_3, (ref) v_u_1, (ref) v_u_19, (copy) v_u_361, (ref) v_u_5, (copy) v_u_377, (ref) v_u_9, (ref) v_u_7, (copy) v_u_369, (ref) v_u_13, (ref) v_u_22
						local v385 = v_u_11(v_u_371, p384, p383, 101, 414, 242, v_u_21(v_u_367))
						v_u_3.PetRim(v385, v_u_367.r)
						local v386 = v_u_367
						local v387 = v_u_3.Icon(v385, v_u_1.Assets.Pets, 11 + v386.r, 10, 11, 104)
						v_u_19(v387, v_u_361, v_u_367, p381.shiny)
						local v388 = v_u_5.Shine
						local v389 = p381.shiny
						if v389 then
							v389 = not p381.hideShine
						end
						v388(v387, v389)
						v_u_377(v385, p381, 128, 18, 267)
						local v390 = v_u_9
						local v391 = v_u_1.Grade(p381.q)
						local v392 = p381.q * 100 + 0.5
						v390(v385, "Grade", "ROLL " .. v391 .. "  (" .. math.floor(v392) .. "%)", 128, 54, 262, 29, 17, v_u_7.silver)
						v_u_9(v385, "StarsLabel", "STARS", 19, 121, 131, 40, 17, v_u_7.gold)
						v_u_9(v385, "OldStars", p381.stars .. " / 5", 150, 121, 91, 40, 20, v_u_7.silver, v_u_369)
						v_u_9(v385, "Arrow", ">", 245, 121, 35, 40, 23, v_u_7.muted, v_u_369)
						v_u_9(v385, "NewStars", p382 .. " / 5", 282, 121, 113, 40, 22, v_u_7.gold, v_u_369)
						local v393 = table.clone(p381)
						v393.stars = p382
						local v394 = v_u_3.Frame(v385, "StatRow", 10, 171, 394, 55, v_u_7.bg)
						v_u_9(v394, "Stat", v_u_13[v_u_367.stat], 9, 0, 124, 55, 16, v_u_7.silver)
						v_u_9(v394, "OldBoost", string.format("+%.2f%%", v_u_22(p381) * 100), 133, 0, 109, 55, 17, v_u_7.silver, v_u_369)
						v_u_9(v394, "Arrow", ">", 242, 0, 28, 55, 19, v_u_7.muted, v_u_369)
						v_u_9(v394, "NewBoost", string.format("+%.2f%%", v_u_22(v393) * 100), 269, 0, 121, 55, 19, p381.stars < p382 and v_u_7.green or v_u_7.red, v_u_369)
					end
					v395(v362, v379.stars, 26, "FirstPet")
					v395(v379, v362.stars, 460, "SecondPet")
					v_u_9(v_u_371, "SwapRule", "ONLY STARS CHANGE / BOTH PETS ARE KEPT", 23, 349, 854, 39, 18, v_u_7.silver, v_u_369)
					local v396 = v368 <= v_u_361.gems
					v_u_3.Gem(v_u_371, false, 26, 400, 36)
					v_u_9(v_u_371, "Cost", "SWAP FEE / " .. v_u_3.Integer(v368) .. " GEMS", 74, 397, 353, 44, 19, v_u_7.gold)
					v_u_9(v_u_371, "Balance", v396 and v_u_3.Integer(v_u_361.gems) .. "  >  " .. v_u_3.Integer(v_u_361.gems - v368) .. " GEMS" or "NOT ENOUGH GEMS", 436, 397, 438, 44, 19, v396 and v_u_7.cyan or v_u_7.red, v_u_370)
					v_u_10(v_u_371, "CancelSwap", "CANCEL", 26, 462, 312, 65, v364, v_u_7.line, 21)
					local v_u_397 = false
					v_u_10(v_u_371, "ConfirmSwap", v396 and "CONFIRM SWAP" or "NOT ENOUGH GEMS", 354, 462, 520, 65, v396 and function()
						-- upvalues: (ref) v_u_397, (copy) p_u_358, (copy) v_u_371, (copy) v_u_380, (ref) v_u_4, (copy) v_u_363, (copy) p_u_359
						if not v_u_397 and (not p_u_358.busy and (p_u_358.overlay and v_u_371:IsDescendantOf(p_u_358.overlay))) then
							v_u_397 = true
							p_u_358:Request("PetStarSwap", v_u_380, v_u_4.WhileVisible(p_u_358, v_u_371, v_u_363), v_u_4.WhileVisible(p_u_358, v_u_371, function(p398)
								-- upvalues: (ref) v_u_397, (ref) p_u_358, (ref) p_u_359
								v_u_397 = false
								p_u_358:PetStarSwap(p_u_359)
								p_u_358:Toast(p398, true)
							end))
						end
					end or nil, v396 and v_u_7.green or v_u_7.line, 21)
				else
					local v399 = v_u_11(v_u_371, "SwapSource", 26, 59, 848, 124, v_u_21(v_u_367))
					v_u_3.PetRim(v399, v_u_367.r)
					local v400 = v_u_3.Icon(v399, v_u_1.Assets.Pets, 11 + v_u_367.r, 12, 8, 108)
					v_u_19(v400, v_u_361, v_u_367, v362.shiny)
					local v401 = v_u_5.Shine
					local v402 = v362.shiny
					if v402 then
						v402 = not v362.hideShine
					end
					v401(v400, v402)
					v_u_9(v399, "PetName", v_u_367.name, 133, 11, 298, 33, 22, v_u_21(v_u_367))
					v_u_377(v399, v362, 133, 46, 254)
					local v403 = v_u_9
					local v404 = v_u_1.Grade(v362.q)
					local v405 = v362.q * 100 + 0.5
					v403(v399, "Grade", "ROLL " .. v404 .. "  (" .. math.floor(v405) .. "%)", 133, 80, 248, 28, 17, v_u_7.silver)
					v_u_9(v399, "Stars", v362.stars .. " / 5", 425, 12, 140, 33, 25, v_u_7.gold, v_u_369)
					v_u_9(v399, "Stat", v_u_13[v_u_367.stat], 389, 49, 210, 23, 15, v_u_7.muted, v_u_369)
					v_u_9(v399, "Boost", string.format("+%.2f%%", v_u_22(v362) * 100), 390, 76, 210, 34, 23, v_u_7.green, v_u_369)
					v_u_9(v399, "Egg", v378, 610, 17, 215, 32, 18, v_u_7.cyan, v_u_370)
					v_u_9(v399, "Cost", v_u_3.Integer(v368) .. " GEMS", 599, 64, 226, 37, 20, v_u_7.gold, v_u_370)
					v_u_9(v_u_371, "PickRule", "SELECT A SECOND PET OF THE SAME SPECIES AND EGG TYPE", 25, 191, 850, 34, 18, v_u_7.silver, v_u_369)
					local v_u_406 = {}
					for v407 in pairs(v_u_361.pets) do
						if v_u_6.Reason(v_u_361, p_u_359, v407) then
							continue
						end
						table.insert(v_u_406, v407)
					end
					table.sort(v_u_406, function(p408, p409)
						-- upvalues: (copy) v_u_361
						local v410 = v_u_361.pets[p408]
						local v411 = v_u_361.pets[p409]
						if v410.q == v411.q then
							if v410.stars == v411.stars then
								return p408 < p409
							else
								return v410.stars > v411.stars
							end
						else
							return v410.q > v411.q
						end
					end)
					if #v_u_406 == 0 then
						v_u_9(v_u_371, "NoPairs", "NEED AN UNLOCKED COPY WITH DIFFERENT STARS", 64, 284, 772, 76, 22, v_u_7.gold, v_u_369)
					else
						local v412 = v_u_3.Scroll
						local v413 = #v_u_406 / 3
						local v414 = math.ceil(v413) * 110 + 4
						local v_u_415 = v412(v_u_371, 23, 231, 854, 223, (math.max(223, v414)))
						v_u_415.Name = "SwapChoices"
						v_u_3.MountRows(v_u_415, #v_u_406, 3, 110, function(p416)
							-- upvalues: (copy) v_u_406, (copy) v_u_361, (ref) v_u_10, (copy) v_u_415, (copy) p_u_358, (copy) p_u_359, (ref) v_u_21, (copy) v_u_367, (ref) v_u_3, (ref) v_u_1, (ref) v_u_19, (ref) v_u_5, (copy) v_u_377, (ref) v_u_9, (ref) v_u_7, (ref) v_u_22, (copy) v_u_370
							local v_u_417 = v_u_406[p416]
							local v418 = v_u_361.pets[v_u_417]
							local v419 = v_u_10
							local v420 = v_u_415
							local v421 = "SwapWith_" .. v_u_417
							local v422 = 4 + (p416 - 1) % 3 * 282
							local v423 = (p416 - 1) / 3
							local _, v424 = v419(v420, v421, "", v422, math.floor(v423) * 110 + 4, 272, 99, function()
								-- upvalues: (ref) p_u_358, (ref) p_u_359, (copy) v_u_417
								p_u_358:PetStarSwap(p_u_359, v_u_417)
							end, v_u_21(v_u_367))
							v_u_3.PetRim(v424, v_u_367.r)
							local v425 = v_u_367
							local v426 = v_u_3.Icon(v424, v_u_1.Assets.Pets, 11 + v425.r, 2, 5, 76)
							v_u_19(v426, v_u_361, v_u_367, v418.shiny)
							local v427 = v_u_5.Shine
							local v428 = v418.shiny
							if v428 then
								v428 = not v418.hideShine
							end
							v427(v426, v428)
							v_u_377(v424, v418, 83, 0, 171)
							local v429 = v_u_9
							local v430 = v_u_1.Grade(v418.q)
							local v431 = v418.q * 100 + 0.5
							v429(v424, "Grade", "ROLL " .. v430 .. "  (" .. math.floor(v431) .. "%)", 83, 27, 171, 24, 15, v_u_7.silver)
							v_u_9(v424, "Stars", v418.stars .. " / 5", 83, 55, 62, 26, 16, v_u_7.gold)
							v_u_9(v424, "Boost", string.format("+%.2f%%", v_u_22(v418) * 100), 146, 55, 108, 26, 17, v_u_7.green, v_u_370)
						end, true)
					end
					v_u_10(v_u_371, "CancelSwapPick", "CANCEL", 26, 469, 218, 58, v_u_363, v_u_7.line, 18)
					v_u_9(v_u_371, "SwapRule", "ONLY STARS CHANGE / BOTH PETS ARE KEPT", 262, 472, 612, 52, 17, v_u_7.cyan, v_u_369)
				end
			end
		end
	end
	function p43.PetFusion(p_u_432, p_u_433) -- name: PetFusion
		-- upvalues: (ref) v_u_23, (ref) v_u_4, (ref) v_u_1, (ref) v_u_3, (ref) v_u_19, (ref) v_u_9, (ref) v_u_7, (ref) v_u_13, (ref) v_u_22, (ref) v_u_42, (ref) v_u_10
		local v_u_434 = p_u_432.p.pets[p_u_433]
		if v_u_434 then
			local v_u_435 = v_u_23(p_u_432.p, v_u_434)
			local v_u_436 = v_u_434.stars + 1
			if v_u_434.stars < 5 and #v_u_435 >= v_u_436 then
				local v_u_437 = {}
				local v_u_438 = Enum.TextXAlignment.Center
				local function v439() -- name: back
					-- upvalues: (copy) p_u_432, (copy) p_u_433
					p_u_432:Pets("bag", p_u_433)
				end
				local v_u_440 = v_u_4.Page(p_u_432, "FUSE PET", 840, 602, v439)
				p_u_432.modalPage = "pet_fusion"
				local v_u_441 = v_u_1.PetDef(v_u_434)
				local v442 = v_u_3.PetTile(v_u_440, 28, 56, 108, v_u_441.r)
				local v443 = v_u_19
				local v444 = v442.Size.X.Offset
				v443(v_u_3.Icon(v442, v_u_1.Assets.Pets, 11 + v_u_441.r, 0, 0, v444), p_u_432.p, v_u_441, v_u_434.shiny)
				v_u_9(v_u_440, "FuseTarget", (v_u_434.shiny and "SHINY " or "") .. v_u_441.name, 162, 50, 648, 36, 22, v_u_7.gold)
				v_u_9(v_u_440, "FuseStars", v_u_434.stars .. " / 5  ->  " .. v_u_434.stars + 1 .. " / 5", 162, 86, 185, 34, 20, v_u_7.silver)
				v_u_9(v_u_440, "FuseRule", "EACH STAR ADDS 10% OF THE BASE BOOST", 355, 86, 460, 34, 16, v_u_7.silver)
				local v445 = table.clone(v_u_434)
				v445.stars = v445.stars + 1
				v_u_9(v_u_440, "FuseBoost", v_u_13[v_u_441.stat] .. string.format("  +%.2f%%  ->  +%.2f%%", v_u_22(v_u_434) * 100, v_u_22(v445) * 100), 162, 122, 648, 36, 22, v_u_7.green)
				local v_u_446 = v_u_9(v_u_440, "FuseNotice", "", 16, 162, 808, 42, 17, v_u_7.red, v_u_438)
				v_u_446.Text = "SELECT COPIES " .. #v_u_437 .. " / " .. v_u_436 .. "  \226\128\162  FUSION PERMANENTLY CONSUMES THEM"
				local v447 = v_u_3.Scroll
				local v448 = #v_u_435 / 7
				local v449 = math.ceil(v448) * 130 + 8
				local v_u_450 = v447(v_u_440, 24, 210, 796, 270, (math.max(270, v449)))
				v_u_450.Name = "FusionChoices"
				v_u_3.MountRows(v_u_450, #v_u_435, 7, 130, function(p451)
					-- upvalues: (copy) v_u_435, (copy) p_u_432, (ref) v_u_42, (copy) v_u_450, (copy) v_u_441, (copy) v_u_437, (copy) v_u_436, (ref) v_u_3, (copy) v_u_446, (ref) v_u_9, (ref) v_u_22, (ref) v_u_7, (copy) v_u_438
					local v_u_452 = v_u_435[p451]
					local v453 = p_u_432.p.pets[v_u_452]
					local v_u_454 = nil
					local v455 = v_u_42
					local v456 = v_u_450
					local v457 = "Consumed_" .. v_u_452
					local v458 = v_u_441
					local v459 = 8 + (p451 - 1) % 7 * 110
					local v460 = (p451 - 1) / 7
					v_u_454 = v455(v456, v457, v458, v459, math.floor(v460) * 130 + 7, function()
						-- upvalues: (ref) v_u_437, (copy) v_u_452, (ref) v_u_436, (ref) v_u_3, (ref) v_u_454, (ref) v_u_446
						local v461 = table.find(v_u_437, v_u_452)
						if v461 then
							table.remove(v_u_437, v461)
						else
							if #v_u_437 >= v_u_436 then
								return
							end
							local v462 = v_u_437
							local v463 = v_u_452
							table.insert(v462, v463)
						end
						v_u_3.PetSelected(v_u_454, not v461)
						v_u_446.Text = "SELECT COPIES " .. #v_u_437 .. " / " .. v_u_436 .. "  \226\128\162  FUSION PERMANENTLY CONSUMES THEM"
					end, v453, table.find(v_u_437, v_u_452) ~= nil, false, p_u_432.p)
					v_u_9(v_u_454, "Boost", string.format("+%.2f%%", v_u_22(v453) * 100), -4, 94, 100, 22, 15, v_u_7.cyan, v_u_438)
				end)
				v_u_10(v_u_440, "CancelFusion", "CANCEL", 24, 502, 300, 65, v439, v_u_7.line, 21)
				local v_u_464 = false
				v_u_10(v_u_440, "ConfirmFusion", "CONFIRM FUSION", 336, 502, 480, 65, function()
					-- upvalues: (ref) v_u_464, (copy) p_u_432, (copy) v_u_437, (copy) v_u_436, (copy) p_u_433, (ref) v_u_4, (copy) v_u_440, (ref) v_u_22, (copy) v_u_434
					if v_u_464 or p_u_432.busy then
						return
					elseif #v_u_437 == v_u_436 then
						v_u_464 = true
						p_u_432:Request("PetFuse", {
							["uid"] = p_u_433,
							["copies"] = table.clone(v_u_437)
						}, v_u_4.WhileVisible(p_u_432, v_u_440, function()
							-- upvalues: (ref) p_u_432, (ref) p_u_433, (ref) v_u_22, (ref) v_u_434
							p_u_432:Pets("bag", p_u_433, v_u_22(v_u_434))
						end), v_u_4.WhileVisible(p_u_432, v_u_440, function(p465)
							-- upvalues: (ref) v_u_464, (ref) p_u_432
							v_u_464 = false
							p_u_432:Toast(p465, true)
						end))
					else
						p_u_432:Toast("SELECT THE REQUIRED COPIES", true)
					end
				end, v_u_7.gold, 21)
			end
		else
			return
		end
	end
	function p43.PetHatchResult(p_u_466, p467, p468) -- name: PetHatchResult
		-- upvalues: (ref) v_u_4, (ref) v_u_1, (ref) v_u_42, (ref) v_u_3, (ref) v_u_7, (ref) v_u_9
		local v469
		if p468 == "rift" then
			v469 = #p467 > 10
		else
			v469 = false
		end
		local v470 = v469 and 7 or 5
		local v471 = #p467 / v470
		local v472 = math.ceil(v471)
		local v473 = v469 and 1080 or 900
		local v474 = v469 and v472 * 150 + 178
		if not v474 then
			local v475 = v472 * 165 + 240
			v474 = math.max(390, v475)
		end
		local v476 = p_u_466.gui:GetAttribute("ThaiText") and "\224\184\156\224\184\165\224\184\129\224\184\178\224\184\163\224\184\159\224\184\177\224\184\129\224\185\132\224\184\130\224\185\136" or "HATCH RESULTS"
		local v477 = v_u_4.Page
		if v469 then
			v476 = v476 .. "  x" .. #p467 or v476
		end
		local v478 = v477(p_u_466, v476, v473, v474)
		p_u_466.modalPage = "pet_result"
		local v479 = 0
		local v480 = 0
		for v481, v_u_482 in ipairs(p467) do
			local v483 = v_u_1.PetDef(v_u_482)
			local v484 = (v481 - 1) / v470
			local v485 = math.floor(v484)
			local v486 = v469 and 148 or 172
			local v487
			if v469 then
				local v488 = #p467 - v485 * v470
				v487 = (v473 - math.min(v470, v488) * v486) / 2 or 24
			else
				v487 = 24
			end
			local v489 = v487 + (v481 - 1) % v470 * v486
			local v490 = v469 and v485 * 150 + 56 or v485 * 165 + 65
			local function v491() -- name: openCopy
				-- upvalues: (copy) p_u_466, (copy) v_u_482
				p_u_466.petShiny = false
				p_u_466:Pets("bag", v_u_482.uid)
			end
			local v492 = v_u_42
			local v493 = "Hatched_" .. v481
			local v494 = v489 + (v469 and 24 or 30)
			if v_u_482.soldFor or not v491 then
				v491 = nil
			end
			local v495 = v492(v478, v493, v483, v494, v490, v491, v_u_482, false, false, p_u_466.p)
			if v_u_482.soldFor then
				v479 = v479 + 1
				v480 = v480 + v_u_482.soldFor
				local v496 = v_u_3.Frame(v495, "Sold", 0, 52, 86, 32, v_u_7.bg)
				v496.ZIndex = v495.ZIndex + 6
				v_u_9(v496, "Price", "+" .. v_u_482.soldFor, 0, 0, 86, 32, 18, v_u_7.gold, Enum.TextXAlignment.Center)
			end
			v_u_9(v478, "HatchedName_" .. v481, (v_u_482.shiny and (p_u_466.hudThai and "\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136 " or "SHINY ") or "") .. require(script.Parent.HudLanguage).text(p_u_466, v483.name), v489, v490 + 105, v469 and 148 or 160, 42, 16, Color3.fromHex(v_u_1.Rarity[v483.r].color), Enum.TextXAlignment.Center)
		end
		if v479 > 0 then
			v_u_9(v478, "PetSaleSummary", "AUTO-SOLD " .. v479 .. " / +" .. v480 .. " GEMS", 18, v472 * 165 + 60, 864, 32, 21, v_u_7.gold, Enum.TextXAlignment.Center)
		end
		p_u_466:HatchActions(v478, p467, p468 or (p_u_466.petEggKind or "egg"), (v473 - 852) / 2, v474 - 100)
	end
end
return v_u_8
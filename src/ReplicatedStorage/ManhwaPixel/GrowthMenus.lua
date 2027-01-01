-- Path : ReplicatedStorage.ManhwaPixel.GrowthMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v5 = {}
local v_u_6 = v_u_3.Text
local v_u_7 = v_u_3.Button
local v_u_8 = v_u_3.Panel
local function v_u_18(p9, p10) -- name: bondXP
	local v11 = p10.bond * 30
	local v12 = p10.bond >= 10
	local v13 = p9.Fill
	local v14 = UDim2.fromOffset
	local v15 = 586
	local v16
	if v12 then
		v16 = 1
	else
		local v17 = p10.bondXp / v11
		v16 = math.clamp(v17, 0, 1)
	end
	v13.Size = v14(v15 * v16, 28)
	p9.BondXP.Text = v12 and "MAX BOND LEVEL" or p10.bondXp .. " / " .. v11 .. " TO LEVEL " .. p10.bond + 1
end
function v5.Attach(p19) -- name: Attach
	-- upvalues: (copy) v_u_18, (copy) v_u_3, (copy) v_u_1, (copy) v_u_6, (copy) v_u_4, (copy) v_u_2, (copy) v_u_7, (copy) v_u_8
	function p19.RefreshBond(p20, p21) -- name: RefreshBond
		-- upvalues: (ref) v_u_18
		if p20.modalPage == "bonds" and p20.overlay then
			local v22 = p20.p
			local v23 = p20.bondSelected
			local v24 = v22.heroes[v23]
			local v25 = p21.heroes[v23]
			if v24 and (v25 and (p21.bondFocus == v22.bondFocus and (p21.settings.autoBond == v22.settings.autoBond and v25.bond == v24.bond))) then
				local v26 = v25.bondXp ~= v24.bondXp and p20.overlay:FindFirstChild("BondProgress", true)
				if v26 then
					v_u_18(v26, v24)
				end
			else
				local v27 = v23 ~= p21.bondFocus and ((v24 and true or false) and v22.settings.autoBond)
				if v27 then
					v27 = not p21.settings.autoBond
				end
				if v27 then
					v23 = v22.bondFocus or v23
				end
				p20:Bonds(v23, p20.bondReturn)
			end
		else
			return
		end
	end
	function p19.Bonds(p_u_28, p29, p_u_30) -- name: Bonds
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_6, (ref) v_u_4, (ref) v_u_2, (ref) v_u_7, (ref) v_u_18, (ref) v_u_8
		local v31 = p_u_28.p
		local v_u_32 = p29 or v31.bondFocus
		if not v31.heroes[v_u_32] then
			v_u_32 = v31.teams[v31.teamSlot][1]
		end
		local v33 = p_u_28.modalPage ~= "bonds"
		local v_u_34 = v_u_3.Page(p_u_28, "BOND", 760, 560, p_u_30 or function()
			-- upvalues: (copy) p_u_28
			p_u_28:More()
		end)
		p_u_28.modalPage = "bonds"
		p_u_28.bondSelected = v_u_32
		p_u_28.bondReturn = p_u_30
		v_u_1.WatchGemPreview(p_u_28, function()
			-- upvalues: (copy) p_u_28, (ref) v_u_32, (copy) p_u_30
			p_u_28:Bonds(v_u_32, p_u_30)
		end, true)
		local function v_u_35() -- name: refreshSelection
			-- upvalues: (copy) p_u_28, (copy) v_u_34, (ref) v_u_32, (copy) p_u_30
			if p_u_28.overlay and (v_u_34:IsDescendantOf(p_u_28.overlay) and p_u_28.bondSelected == v_u_32) then
				p_u_28:Bonds(v_u_32, p_u_30)
			end
		end
		if v_u_32 then
			local v_u_36 = v31.heroes[v_u_32]
			local v37 = v_u_1.Heroes[v_u_32]
			v_u_2.HunterTile(v_u_34, "BondFace", v_u_32, v_u_36, 30, 52, 96, 0.62, v_u_1.HunterLook(v31, v_u_32))
			v_u_6(v_u_34, "BondName", v37.name, 140, 52, 360, 28, 24, v_u_4.green)
			v_u_6(v_u_34, "BondLevel", "BOND LEVEL " .. v_u_36.bond, 140, 84, 190, 22, 17, v_u_4.pink)
			local v_u_38 = v31.settings.autoBond == true
			local v39 = v_u_1.BondTarget(v31)
			local v_u_40
			if v31.bondFocus == v_u_32 then
				v_u_40 = v_u_36.bond < 10
			else
				v_u_40 = false
			end
			v_u_7(v_u_34, "BondFocus", v_u_36.bond >= 10 and "MAX BOND LEVEL" or (v_u_40 and "BONDING WITH THIS HUNTER" or "BOND WITH THIS HUNTER"), 508, 50, 222, 52, function()
				-- upvalues: (copy) v_u_36, (copy) v_u_40, (copy) p_u_28, (ref) v_u_32, (copy) v_u_35
				if v_u_36.bond < 10 and not v_u_40 then
					p_u_28:Request("BondFocus", {
						["key"] = v_u_32
					}, v_u_35)
				end
			end, v_u_36.bond >= 10 and v_u_4.line or (v_u_40 and v_u_4.green or v_u_4.gold), 15)
			local v41 = v_u_2.Bar(v_u_34, 140, 114, 590, 32, 0, 1, v_u_4.pink)
			v41.Name = "BondProgress"
			v_u_6(v41, "BondXP", "", 0, 0, 590, 32, 16, v_u_4.silver, Enum.TextXAlignment.Center)
			v_u_18(v41, v_u_36)
			if not v33 or v_u_2.MenuSteps(p_u_28)() then
				v_u_6(v_u_34, "BondBonus", v_u_36.bond >= 10 and "+10% HP / ATK AND +3% ENERGY" or (v_u_36.bond >= 5 and "+5% HP / ATK" or "NO BONUS YET - LEVEL 5 GIVES +5% HP AND ATK"), 30, 152, 700, 22, 14, v_u_4.muted, Enum.TextXAlignment.Center)
				v_u_7(v_u_34, "AutoBond", v_u_38 and (v39 and "AUTO BOND: ON" or "AUTO BOND: PAUSED") or "AUTO BOND: OFF", 25, 182, 264, 60, function()
					-- upvalues: (copy) p_u_28, (copy) v_u_38
					p_u_28:Request("Setting", {
						["key"] = "autoBond",
						["value"] = nil,
						["value"] = not v_u_38
					})
				end, v_u_38 and (v39 and v_u_4.green or v_u_4.orange) or v_u_4.line, 18)
				v_u_6(v_u_34, "BondRule", v_u_38 and (v39 and "AT LV 10, MOVE TO THE NEXT TEAM HUNTER" or "NO ELIGIBLE HUNTER / CHANGE YOUR TEAM TO RESUME") or "PICK ONE HUNTER AND KEEP THEM ON YOUR TEAM", 302, 181, 430, 31, 15, v_u_4.silver, Enum.TextXAlignment.Center)
				local v42 = v_u_1.Heroes[v31.bondFocus]
				v_u_6(v_u_34, "BondActive", v39 and "BONDING WITH " .. v_u_1.Heroes[v39].name or (v_u_38 and "AUTO BOND IS WAITING" or (v42 and v42.name or "")), 302, 212, 430, 29, 16, v_u_4.gold, Enum.TextXAlignment.Center)
				local v_u_43 = v_u_2.Scroll(v_u_34, 25, 249, 710, 175, 414)
				v_u_43.Name = "BondMilestones"
				v_u_2.MountRows(v_u_43, 9, 1, 46, function(p44)
					-- upvalues: (ref) v_u_8, (copy) v_u_43, (copy) v_u_36, (ref) v_u_4, (ref) v_u_6, (ref) v_u_1, (copy) p_u_28
					local v45 = p44 + 1
					local v46 = v_u_8(v_u_43, "BondLevel_" .. v45, 4, (v45 - 2) * 46, 692, 40, v45 <= v_u_36.bond and v_u_4.green or v_u_4.line)
					v_u_6(v46, "MilestoneLevel", "LV " .. v45, 12, 9, 66, 22, 17, v_u_4.silver)
					v_u_6(v46, "MilestoneLock", v45 <= v_u_36.bond and "OK" or "LOCK", 82, 9, 66, 22, 12, v45 <= v_u_36.bond and v_u_4.green or v_u_4.gold)
					local v47 = "+" .. v_u_1.BlueGems(p_u_28.p, v45 * 100) .. " GEMS"
					if v45 == 5 then
						v47 = v47 .. " / +5% HP & ATK / HUNTER TITLE"
					elseif v45 == 6 or v45 == 9 then
						v47 = v47 .. " / +3 PET EGGS"
					elseif v45 == 10 then
						v47 = v47 .. " / +10% HP & ATK TOTAL / +3% ENERGY"
					end
					v_u_6(v46, "MilestoneReward", v47, 160, 8, 516, 28, 16, v_u_4.silver)
				end, "nextFrame", nil, 1)
				v_u_7(v_u_34, "BondTitle", v_u_36.bond >= 5 and (v31.title == v37.awakenName and "TITLE EQUIPPED" or "EQUIP HUNTER TITLE") or "TITLE: BOND LEVEL 5", 25, 434, 344, 56, function()
					-- upvalues: (copy) p_u_28, (ref) v_u_32, (copy) v_u_35
					p_u_28:Request("BondTitle", {
						["key"] = v_u_32
					}, v_u_35)
				end, v_u_36.bond >= 5 and v_u_4.purple or v_u_4.line, 18)
				v_u_7(v_u_34, "BondChooseHunter", "CHOOSE HUNTER", 391, 434, 344, 56, function()
					-- upvalues: (copy) p_u_28, (ref) v_u_32, (copy) p_u_30
					p_u_28:BondPicker(v_u_32, p_u_30)
				end, v_u_4.blue, 18)
				v_u_6(v_u_34, "CurrentBondTitle", v31.title == "" and "NO TITLE EQUIPPED" or ("TITLE: " .. v31.title or "NO TITLE EQUIPPED"), 30, 498, 700, 22, 14, v_u_4.muted, Enum.TextXAlignment.Center)
				v_u_6(v_u_34, "BondTitleLocation", "YOUR TITLE SHOWS ON YOUR PLAYER PROFILE.", 30, 522, 700, 20, 12, v_u_4.muted, Enum.TextXAlignment.Center)
			end
		else
			v_u_6(v_u_34, "NoBondHunter", "COLLECT A HUNTER FIRST", 30, 100, 700, 70, 25, v_u_4.muted, Enum.TextXAlignment.Center)
			return
		end
	end
	function p19.BondPicker(p_u_48, p_u_49, p_u_50) -- name: BondPicker
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_2, (ref) v_u_7, (ref) v_u_4, (ref) v_u_6
		local v51 = v_u_3.Page(p_u_48, "CHOOSE BOND HUNTER", 760, 560, function()
			-- upvalues: (copy) p_u_48, (copy) p_u_49, (copy) p_u_50
			p_u_48:Bonds(p_u_49, p_u_50)
		end)
		p_u_48.modalPage = "bond_picker"
		local v_u_52 = p_u_48.p
		local v_u_53 = {}
		for _, v54 in ipairs(v_u_1.HeroOrder) do
			if not v_u_52.heroes[v54] then
				continue
			end
			table.insert(v_u_53, v54)
		end
		local v55 = v_u_2.Scroll
		local v56 = #v_u_53 / 5
		local v57 = math.ceil(v56) * 160
		local v_u_58 = v55(v51, 24, 58, 712, 478, (math.max(478, v57)))
		v_u_2.MountRows(v_u_58, #v_u_53, 5, 160, function(p59)
			-- upvalues: (copy) v_u_53, (copy) v_u_52, (ref) v_u_7, (copy) v_u_58, (copy) p_u_48, (copy) p_u_50, (ref) v_u_4, (ref) v_u_2, (ref) v_u_1, (ref) v_u_6
			local v_u_60 = v_u_53[p59]
			local v61 = v_u_52.heroes[v_u_60]
			local v62 = p59 - 1
			local v63 = v_u_7
			local v64 = v_u_58
			local v65 = "BondHunter_" .. v_u_60
			local v66 = v62 % 5 * 140
			local v67 = v62 / 5
			local _, v68 = v63(v64, v65, "", v66, math.floor(v67) * 160, 132, 152, function()
				-- upvalues: (ref) p_u_48, (copy) v_u_60, (ref) p_u_50
				p_u_48:Bonds(v_u_60, p_u_50)
			end, v_u_52.bondFocus == v_u_60 and v_u_4.gold or v_u_4.line)
			v_u_2.HunterTile(v68, "Portrait", v_u_60, v61, 12, 4, 96, 0.62, v_u_1.HunterLook(v_u_52, v_u_60))
			v_u_6(v68, "BondHunterName", v_u_1.Heroes[v_u_60].name, 4, 102, 112, 28, 13, v_u_4.silver, Enum.TextXAlignment.Center)
			v_u_6(v68, "BondHunterLevel", "BOND LV " .. v61.bond, 4, 127, 112, 20, 12, v_u_4.pink, Enum.TextXAlignment.Center)
		end, "nextFrame", nil, 1)
	end
	function p19.Kitchen(p_u_69, p70, p71) -- name: Kitchen
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_7, (ref) v_u_4, (ref) v_u_6, (ref) v_u_2, (ref) v_u_8
		local v_u_72 = p_u_69.p
		p_u_69.kitchenTab = p70 or (p_u_69.kitchenTab or "cook")
		local v_u_73 = p_u_69.kitchenTab
		p_u_69.foodSelected = p71 or (p_u_69.foodSelected or v_u_1.Recipes[1].id)
		if p_u_69.modalPage ~= "kitchen" and (p_u_69.modalPage ~= "food_replace" and p_u_69.modalPage ~= "dish_picker") then
			p_u_69.kitchenFromBag = p_u_69.modalPage == "inventory" and true or p_u_69.modalPage == "inventory_mobile"
		end
		local v_u_74 = v_u_3.Page(p_u_69, "KITCHEN", 980, 620, function()
			-- upvalues: (copy) p_u_69
			if p_u_69.kitchenFromBag then
				p_u_69:Inventory()
			else
				p_u_69:More()
			end
		end)
		p_u_69.modalPage = "kitchen"
		for v75, v_u_76 in ipairs({
			{ "cook", "COOK" },
			{ "bag", "MY FOOD" }
		}) do
			v_u_7(v_u_74, "KitchenTab_" .. v_u_76[1], v_u_76[2], 24 + (v75 - 1) * 200, 46, 190, 40, function()
				-- upvalues: (copy) p_u_69, (copy) v_u_76
				p_u_69:Kitchen(v_u_76[1])
			end, v_u_73 == v_u_76[1] and v_u_4.gold or v_u_4.line, 18)
		end
		v_u_6(v_u_74, "KitchenIngredients", "INGREDIENTS " .. v_u_2.Integer(v_u_72.ingredients), 600, 52, 350, 30, 20, v_u_4.cyan, Enum.TextXAlignment.Right)
		local v77 = v_u_2.MenuSteps(p_u_69)
		if v77() then
			local v78 = Enum.TextXAlignment.Center
			local v_u_79 = v_u_1.RecipeById[p_u_69.foodSelected] or v_u_1.Recipes[1]
			local v_u_80 = v_u_1.HasPass(v_u_72, "autokitchen")
			local v_u_81
			if v_u_80 then
				v_u_81 = v_u_1.RecipeById[v_u_72.autoKitchen]
			else
				v_u_81 = v_u_80
			end
			local v82 = v_u_8(v_u_74, "RecipeWell", 20, 92, 506, 346)
			for v83, v_u_84 in ipairs(v_u_1.Recipes) do
				if v83 == 3 and not v77() then
					return
				end
				local v85 = v83 == 5
				local v86 = v_u_7
				local v87 = "FoodRecipe_" .. v_u_84.id
				local v88 = 10 + (v83 - 1) % 2 * 247
				local v89 = (v83 - 1) / 2
				local _, v90 = v86(v82, v87, "", v88, math.floor(v89) * 109 + 10, v85 and 486 or 239, 102, function()
					-- upvalues: (copy) p_u_69, (ref) v_u_73, (copy) v_u_84
					p_u_69:Kitchen(v_u_73, v_u_84.id)
				end, v_u_84 == v_u_79 and v_u_4.gold or v_u_4.line)
				v_u_2.Icon(v90, v_u_1.Assets.Food, v83 - 1, 4, 7, 76)
				v_u_6(v90, "FoodName", v_u_84.name, 83, 1, v85 and 376 or 139, 32, 17, v_u_4.silver)
				v_u_6(v90, "FoodBonus", v_u_84.text, 83, 33, v85 and 376 or 139, 32, p_u_69.gui:GetAttribute("ThaiText") and p_u_69.gui.AbsoluteSize.Y < 550 and 19 or 15, v_u_4.green)
				v_u_6(v90, "FoodInBag", "IN BAG: " .. (v_u_72.foods[v_u_84.id] or 0), 83, 66, 143, 22, 14, v_u_4.muted)
			end
			if v77() then
				local v_u_91 = v_u_8(v_u_74, "FoodDetails", 536, 92, 424, 508)
				v_u_2.Icon(v_u_91, v_u_1.Assets.Food, table.find(v_u_1.Recipes, v_u_79) - 1, 14, 13, 112)
				v_u_6(v_u_91, "SelectedFood", v_u_79.name, 136, 11, 273, 42, 23, v_u_4.gold)
				v_u_6(v_u_91, "SelectedFoodBonus", v_u_79.text, 136, 54, 273, 68, 20, v_u_4.green)
				v_u_6(v_u_91, "FoodDurationRule", "+1 HOUR EACH. SAME FOOD STACKS TO 5 HOURS. ONE FOOD AT A TIME.", 16, 129, 392, 48, 16, v_u_4.muted, v78)
				v_u_6(v_u_91, "IngredientHead", "INGREDIENTS", 16, 185, 190, 27, 17, v_u_4.gold)
				v_u_6(v_u_91, "IngredientCost", "NEEDED: " .. v_u_79.cost, 16, 213, 188, 32, 20, v_u_4.silver)
				local v_u_92 = v_u_6(v_u_91, "IngredientOwned", "", 204, 213, 204, 32, 20, v_u_4.cyan, Enum.TextXAlignment.Right)
				v_u_6(v_u_91, "FoodInventory", "IN BAG: " .. (v_u_72.foods[v_u_79.id] or 0), 206, 185, 202, 27, 17, v_u_4.silver, Enum.TextXAlignment.Right)
				local v93 = v_u_8(v_u_91, "CurrentMeal", 16, 255, 392, 89, v_u_4.line)
				local v_u_94 = v_u_6(v93, "ActiveFood", "", 11, 7, 230, 34, 19, v_u_4.gold)
				local v_u_95 = v_u_6(v93, "MealTime", "", 243, 7, 138, 34, 20, v_u_4.cyan, v78)
				local v_u_96 = v_u_6(v93, "ActiveBuff", "", 11, 40, 370, 40, 16, v_u_4.green)
				local v_u_97 = v_u_3.WhileVisible(p_u_69, v_u_91, function()
					-- upvalues: (copy) p_u_69, (ref) v_u_73, (copy) v_u_79
					p_u_69:Kitchen(v_u_73, v_u_79.id)
				end)
				local function v98() -- name: eat
					-- upvalues: (copy) p_u_69, (copy) v_u_79, (ref) v_u_73, (copy) v_u_91
					p_u_69:EatKitchenDish(v_u_79, v_u_73, v_u_91)
				end
				local function v_u_100(p99) -- name: cook
					-- upvalues: (copy) p_u_69, (copy) v_u_79, (ref) v_u_3, (copy) v_u_91
					p_u_69:Request("Cook", {
						["id"] = v_u_79.id,
						["count"] = p99
					}, v_u_3.WhileVisible(p_u_69, v_u_91, function()
						-- upvalues: (ref) p_u_69, (ref) v_u_79
						p_u_69:Kitchen("bag", v_u_79.id)
					end))
				end
				if v_u_73 == "cook" then
					for v101, v_u_102 in ipairs({ 1, 5 }) do
						v_u_7(v_u_91, "CookFood_" .. v_u_102, "COOK " .. v_u_102, 16 + (v101 - 1) * 202, 354, 190, 54, function()
							-- upvalues: (copy) v_u_100, (copy) v_u_102
							v_u_100(v_u_102)
						end, v_u_72.ingredients >= v_u_79.cost * v_u_102 and v_u_4.green or v_u_4.line, 21)
					end
				else
					v_u_7(v_u_91, "ReturnCook", "COOK", 16, 354, 392, 54, function()
						-- upvalues: (copy) p_u_69, (copy) v_u_79
						p_u_69:Kitchen("cook", v_u_79.id)
					end, v_u_4.blue, 20)
				end
				v_u_7(v_u_91, "PickManualDish", "PICK DISH", 16, 414, 157, 54, function()
					-- upvalues: (copy) p_u_69, (ref) v_u_73, (copy) v_u_79
					p_u_69:KitchenDishPicker(false, v_u_73, v_u_79.id)
				end, v_u_4.blue, 18)
				local v103 = (v_u_72.foods[v_u_79.id] or 0) > 0
				v_u_7(v_u_91, "EatFood", v103 and "EAT / ADD 1 HOUR" or "NO MEALS LEFT", 181, 414, 227, 54, v103 and v98 and v98 or nil, v103 and v_u_4.orange or v_u_4.line, 18)
				v_u_6(v_u_91, "FoodHow", "GET INGREDIENTS BY CLEARING BATTLE WAVES.", 12, 472, 400, 24, 14, v_u_4.muted, v78)
				if v77() then
					local v104 = v_u_8(v_u_74, "KitchenAutoPanel", 20, 445, 506, 155, v_u_81 and v_u_4.green or v_u_4.purple)
					local v105 = v_u_2.Icon(v104, "rbxassetid://87439312190385", 0, 10, 11, 65)
					v105.ImageRectSize = Vector2.zero
					v105.ImageRectOffset = Vector2.zero
					v_u_6(v104, "AutoName", v_u_81 and (v_u_81.name or "AUTO KITCHEN") or "AUTO KITCHEN", 83, 7, 197, 34, 20, v_u_4.gold)
					local v_u_106 = v_u_6(v104, "AutoStatus", "", 83, 41, 197, 34, 16, v_u_4.cyan)
					local v_u_107 = v_u_7(v104, "KitchenAuto", v_u_80 and (v_u_81 and "STOP KITCHEN" or "PICK AUTO DISH") or "AUTO / R$ 99", 287, 13, 204, 65, function()
						-- upvalues: (ref) v_u_1, (copy) p_u_69, (copy) v_u_81, (copy) v_u_97, (ref) v_u_73, (copy) v_u_79
						if v_u_1.HasPass(p_u_69.p, "autokitchen") then
							if v_u_81 then
								p_u_69:Request("AutoKitchen", {
									["id"] = false
								}, v_u_97)
							else
								p_u_69:KitchenDishPicker(true, v_u_73, v_u_79.id)
							end
						else
							p_u_69:BuyPassKey("autokitchen")
							return
						end
					end, v_u_81 and v_u_4.red or (v_u_80 and v_u_4.green or v_u_4.purple), 19)
					if not (v_u_80 or p_u_69.previewState) then
						local v_u_108 = require(script.Parent.CommerceRules).Find(require(script.Parent.CommerceCatalog).passes, "autokitchen")
						task.spawn(function()
							-- upvalues: (copy) v_u_108, (copy) v_u_107
							local v109 = game:GetService("MarketplaceService")
							local v110 = v109.GetProductInfoAsync
							local v111 = v_u_108.id
							local v112 = Enum.InfoType.GamePass
							local v113, v114 = pcall(v110, v109, v111, v112)
							if v113 and (v114 and (v114.PriceInRobux and v_u_107.Parent)) then
								v_u_107.Text = "AUTO / R$ " .. v114.PriceInRobux
							end
						end)
					end
					if v_u_81 then
						v_u_7(v104, "ChangeAutoDish", "CHANGE AUTO DISH", 14, 87, 478, 54, function()
							-- upvalues: (copy) p_u_69, (ref) v_u_73, (copy) v_u_79
							p_u_69:KitchenDishPicker(true, v_u_73, v_u_79.id)
						end, v_u_4.blue, 19)
					else
						v_u_6(v104, "AutoHelp", "ONLINE ONLY. EATS FROM YOUR BAG FIRST, THEN COOKS THE SAME DISH.", 14, 81, 478, 62, 17, v_u_4.silver, v78)
					end
					local function v_u_120() -- name: update
						-- upvalues: (copy) p_u_69, (copy) v_u_80, (ref) v_u_1, (copy) v_u_72, (copy) v_u_97, (copy) v_u_79, (copy) v_u_74, (ref) v_u_2, (copy) v_u_92, (copy) v_u_94, (copy) v_u_96, (copy) v_u_95, (copy) v_u_106, (copy) v_u_81
						local v115 = p_u_69.p
						local v116 = os.time()
						if v_u_80 == v_u_1.HasPass(v115, "autokitchen") and v_u_72.autoKitchen == v115.autoKitchen then
							if v115 ~= v_u_72 then
								for _, v117 in ipairs(v_u_1.Recipes) do
									if v_u_72.foods[v117.id] == v115.foods[v117.id] then
										continue
									end
									v_u_97()
									return
								end
								for _, v118 in ipairs({ 1, 5 }) do
									if v_u_72.ingredients >= v118 * v_u_79.cost == (v115.ingredients >= v118 * v_u_79.cost) then
										continue
									end
									v_u_97()
									return
								end
							end
							v_u_74.KitchenIngredients.Text = "INGREDIENTS " .. v_u_2.Integer(v115.ingredients)
							v_u_92.Text = "OWNED: " .. v115.ingredients
							local v119 = v_u_1.ActiveDish(v115, v116)
							v_u_94.Text = v119 and (v119.name or "NO FOOD ACTIVE") or "NO FOOD ACTIVE"
							v_u_96.Text = v119 and (v119.text or "") or ""
							v_u_95.Text = v119 and v_u_2.FoodTime(v115.food.untilAt - v116) or ""
							v_u_106.Text = v_u_80 and (v_u_81 and (v119 and "AUTO ON / QUEUED" or "WAITING FOR INGREDIENTS") or "AUTO DISH OFF") or "PERMANENT PASS"
						else
							v_u_97()
						end
					end
					v_u_120()
					task.spawn(function()
						-- upvalues: (copy) v_u_91, (copy) p_u_69, (copy) v_u_120
						while v_u_91.Parent and (p_u_69.overlay and v_u_91:IsDescendantOf(p_u_69.overlay)) do
							task.wait(1)
							if not (v_u_91.Parent and (p_u_69.overlay and v_u_91:IsDescendantOf(p_u_69.overlay))) then
								continue
							end
							v_u_120()
						end
					end)
				end
			else
				return
			end
		else
			return
		end
	end
	function p19.EatKitchenDish(p_u_121, p_u_122, p_u_123, p124) -- name: EatKitchenDish
		-- upvalues: (ref) v_u_1, (ref) v_u_3
		local v125 = v_u_1.ActiveDish(p_u_121.p, os.time())
		if v125 and v125 ~= p_u_122 then
			p_u_121:FoodReplace(p_u_122.id)
		else
			p_u_121:Request("Food", {
				["id"] = p_u_122.id
			}, v_u_3.WhileVisible(p_u_121, p124, function()
				-- upvalues: (copy) p_u_121, (copy) p_u_123, (copy) p_u_122
				p_u_121:Kitchen(p_u_123, p_u_122.id)
			end))
		end
	end
	function p19.KitchenDishPicker(p_u_126, p_u_127, p_u_128, p_u_129) -- name: KitchenDishPicker
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_6, (ref) v_u_4, (ref) v_u_7, (ref) v_u_2
		if p_u_127 and not v_u_1.HasPass(p_u_126.p, "autokitchen") then
			p_u_126:Toast("AUTO KITCHEN PASS REQUIRED")
		else
			local v_u_130
			if p_u_127 then
				v_u_130 = p_u_126.p.autoKitchen
			else
				v_u_130 = p_u_127
			end
			local v_u_131 = v_u_1.RecipeById[v_u_130] or (v_u_1.RecipeById[p_u_129] or v_u_1.Recipes[1])
			local v132 = Enum.TextXAlignment.Center
			local v_u_133 = v_u_3.Page(p_u_126, p_u_127 and "CHOOSE ONE DISH FOR AUTO KITCHEN" or "CHOOSE A DISH TO EAT", 884, 620, function()
				-- upvalues: (copy) p_u_126, (copy) p_u_128, (copy) p_u_129
				p_u_126:Kitchen(p_u_128, p_u_129)
			end)
			p_u_126.modalPage = "dish_picker"
			v_u_6(v_u_133, "PickDishTip", p_u_127 and "AUTO USES ONLY THIS DISH. IT WAITS FOR THE CURRENT BUFF TO END." or "TAP A DISH, THEN CONFIRM. CHANGING FOOD REPLACES THE CURRENT BUFF.", 30, 46, 824, 43, 18, v_u_4.silver, v132)
			local v_u_134 = {}
			local function v136() -- name: confirm
				-- upvalues: (ref) v_u_131, (copy) p_u_127, (copy) p_u_126, (ref) v_u_3, (copy) v_u_133, (copy) p_u_128
				local v_u_135 = v_u_131
				if p_u_127 then
					p_u_126:Request("AutoKitchen", {
						["id"] = v_u_135.id
					}, v_u_3.WhileVisible(p_u_126, v_u_133, function()
						-- upvalues: (ref) p_u_126, (ref) p_u_128, (copy) v_u_135
						p_u_126:Kitchen(p_u_128, v_u_135.id)
					end))
					return
				elseif (p_u_126.p.foods[v_u_135.id] or 0) > 0 then
					p_u_126:EatKitchenDish(v_u_135, p_u_128, v_u_133)
				else
					p_u_126:Kitchen("cook", v_u_135.id)
				end
			end
			local v_u_137 = v_u_6(v_u_133, "DishChoice", v_u_131.name, 30, p_u_127 and 526 or 535, 395, p_u_127 and 35 or 55, 23, v_u_4.gold, v132)
			local v_u_138
			if p_u_127 then
				v_u_138 = v_u_6(v_u_133, "DishAutoCost", "", 30, 564, 395, 32, 16, v_u_4.cyan, v132)
			else
				v_u_138 = p_u_127
			end
			local v_u_139 = v_u_7(v_u_133, "ConfirmDish", "EAT THIS DISH", 436, 530, 420, 65, v136, v_u_4.green, 22)
			local function v_u_146() -- name: sync
				-- upvalues: (copy) v_u_137, (ref) v_u_131, (copy) v_u_138, (copy) p_u_126, (copy) v_u_139, (copy) p_u_127, (copy) v_u_130, (copy) v_u_134, (ref) v_u_4
				v_u_137.Text = v_u_131.name
				if v_u_138 then
					v_u_138.Text = "WHEN EMPTY: " .. v_u_131.cost .. " INGREDIENTS"
				end
				local v140 = p_u_126.p.foods[v_u_131.id] or 0
				local v141 = v_u_139
				local v142
				if p_u_127 then
					v142 = v_u_130 and "SAVE AUTO DISH" or "START AUTO"
				else
					v142 = v140 > 0 and "EAT THIS DISH" or "GO TO COOK"
				end
				v141.Text = v142
				for _, v143 in ipairs(v_u_134) do
					local v144 = v143.recipe
					local v145 = v144 == v_u_131
					v143.marker.Visible = v145
					v143.name.TextColor3 = v145 and v_u_4.gold or v_u_4.silver
					v143.qty.Text = "IN BAG: " .. (p_u_126.p.foods[v144.id] or 0)
					v143.tag.Text = v145 and "SELECTED" or (v144.id == p_u_126.p.autoKitchen and "AUTO DISH" or "")
					v143.tag.TextColor3 = v145 and v_u_4.gold or v_u_4.cyan
				end
			end
			local v147 = v_u_2.MenuSteps(p_u_126)
			for v148, v_u_149 in ipairs(v_u_1.Recipes) do
				if v148 % 2 == 1 then
					v_u_146()
					if not v147() then
						return
					end
				end
				local _, v150 = v_u_7(v_u_133, "PickDish_" .. v_u_149.id, "", 28, 96 + (v148 - 1) * 85, 828, 78, function()
					-- upvalues: (ref) v_u_131, (copy) v_u_149, (copy) v_u_146
					v_u_131 = v_u_149
					v_u_146()
				end, v_u_4.line)
				local v151 = v_u_2.Frame(v150, "PickedDishEdge", 0, 0, 6, 66, v_u_4.gold)
				v_u_2.Icon(v150, v_u_1.Assets.Food, v148 - 1, 12, 1, 64)
				local v152 = v_u_6(v150, "PickDishName", v_u_149.name, 89, 0, 486, 31, 20, v_u_4.silver)
				v_u_6(v150, "PickDishBonus", v_u_149.text, 89, 31, 486, 34, 17, v_u_4.green)
				local v153 = {
					["recipe"] = v_u_149,
					["marker"] = v151,
					["name"] = v152,
					["qty"] = v_u_6(v150, "PickDishStock", "", 590, 0, 211, 31, 17, v_u_4.silver, Enum.TextXAlignment.Right),
					["tag"] = v_u_6(v150, "PickDishFlag", "", 590, 32, 211, 29, 17, v_u_4.gold, Enum.TextXAlignment.Right)
				}
				table.insert(v_u_134, v153)
			end
			v_u_146()
			task.spawn(function()
				-- upvalues: (copy) p_u_126, (copy) v_u_137, (copy) v_u_146
				local v154 = p_u_126.p
				while v_u_137.Parent do
					task.wait(1)
					if not v_u_137.Parent or v154 == p_u_126.p then
						continue
					end
					v154 = p_u_126.p
					v_u_146()
				end
			end)
		end
	end
	function p19.FoodReplace(p_u_155, p_u_156) -- name: FoodReplace
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_6, (ref) v_u_4, (ref) v_u_7
		local v_u_157 = v_u_3.Page(p_u_155, "REPLACE YOUR FOOD?", 660, 380, function()
			-- upvalues: (copy) p_u_155, (copy) p_u_156
			p_u_155:Kitchen("bag", p_u_156)
		end)
		p_u_155.modalPage = "food_replace"
		local v158 = nil
		for _, v159 in ipairs(v_u_1.Recipes) do
			if v159.id ~= p_u_156 then
				continue
			end
			v158 = v159
		end
		if v158 then
			v_u_6(v_u_157, "ReplacementDish", v158.name, 30, 66, 600, 44, 24, v_u_4.gold, Enum.TextXAlignment.Center)
			v_u_6(v_u_157, "FoodReplaceNote", "THIS WILL REMOVE YOUR CURRENT BUFF AND ITS REMAINING TIME.", 30, 116, 600, 94, 22, v_u_4.silver, Enum.TextXAlignment.Center)
			v_u_7(v_u_157, "KeepFood", "KEEP CURRENT", 22, 232, 300, 66, function()
				-- upvalues: (copy) p_u_155, (copy) p_u_156
				p_u_155:Kitchen("bag", p_u_156)
			end, v_u_4.line, 21)
			v_u_7(v_u_157, "ReplaceFood", "REPLACE IT", 338, 232, 300, 66, function()
				-- upvalues: (copy) p_u_155, (copy) p_u_156, (ref) v_u_3, (copy) v_u_157
				p_u_155:Request("Food", {
					["id"] = p_u_156
				}, v_u_3.WhileVisible(p_u_155, v_u_157, function()
					-- upvalues: (ref) p_u_155, (ref) p_u_156
					p_u_155:Kitchen("bag", p_u_156)
				end))
			end, v_u_4.orange, 21)
		end
	end
end
return v5
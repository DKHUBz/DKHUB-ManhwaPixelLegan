-- Path : ReplicatedStorage.ManhwaPixel.AutoSalvageView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v5 = {}
local v_u_6 = Enum.TextXAlignment.Center
function v5.Attach(p7) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_6, (copy) v_u_1
	function p7.AutoSalvage(p_u_8, p9) -- name: AutoSalvage
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_4, (ref) v_u_6, (ref) v_u_1
		local v10 = v_u_3.Page(p_u_8, "AUTO SELL", 978, 706, p9 or function()
			-- upvalues: (copy) p_u_8
			p_u_8:Inventory()
		end)
		p_u_8.modalPage = "auto_salvage"
		local v11 = v_u_2.MenuSteps(p_u_8)
		if v11() then
			local v12 = v_u_3.Panel(v10, "GearCapacity", 24, 52, 930, 58)
			local v_u_13 = v_u_3.Text(v12, "BagCount", "", 12, 8, 288, 42, 19, v_u_4.cyan, v_u_6)
			local v_u_14 = v_u_3.Text(v12, "StorageCount", "", 321, 8, 251, 42, 18, v_u_4.silver, v_u_6)
			v_u_2.Icon(v12, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 624, 10, 40)
			local v_u_15 = v_u_3.Text(v12, "Ore", "", 675, 8, 240, 42, 18, v_u_4.gold)
			local v16 = p_u_8.p
			local v17, v18 = v_u_1.GearCounts(v16)
			v_u_13.Text = "BAG  " .. v17 .. " / " .. v_u_1.GearCapacity(v16)
			v_u_14.Text = "STORED  " .. v18
			v_u_15.Text = "ORE  " .. v_u_2.Integer(v16.ore)
			v_u_3.Text(v10, "NewDropsOnly", "NEW DROPS ONLY / TAP TO SWITCH", 24, 120, 402, 44, 18, v_u_4.gold, v_u_6)
			v_u_3.Text(v10, "KeepLegend", "BLUE = KEEP", 435, 120, 210, 44, 18, v_u_4.cyan, v_u_6)
			v_u_3.Text(v10, "SellLegend", "ORANGE = AUTO SELL", 646, 120, 308, 44, 18, v_u_4.orange, v_u_6)
			local v19 = {
				"D",
				"C",
				"B",
				"A",
				"S"
			}
			v_u_3.Text(v10, "GradeHeading", "RARITY  /  GRADE", 20, 173, 220, 32, 16, v_u_4.muted, v_u_6)
			for v20, v21 in ipairs(v19) do
				v_u_3.Text(v10, "Grade_" .. v21, v21, 243 + (v20 - 1) * 144, 171, 132, 36, 23, v_u_4.silver, v_u_6)
			end
			for v22, v_u_23 in ipairs({
				1,
				"G",
				"R",
				2,
				3,
				4
			}) do
				if not v11() then
					return
				end
				local v24 = type(v_u_23) == "string" and 1 or v_u_23
				local v25 = v_u_23 == "G" and v_u_1.UncommonTier or (v_u_23 == "R" and v_u_1.Rarity[1] or v_u_1.GearRarity[v_u_23])
				local v26 = Color3.fromHex(v25.color)
				local v27 = 201 + (v22 - 1) * 66
				local v28 = v_u_3.Panel(v10, "Rank_" .. v_u_23, 24, v27, 206, 61, v26)
				v_u_3.Text(v28, "Rank", v25.name, 6, 1, 194, 26, 18, v26, v_u_6)
				v_u_3.Text(v28, "SalvageValue", "+" .. v24 * 50 .. " GEMS / +" .. v24 * 5 .. " ORE", 5, 28, 196, 24, p_u_8.gui:GetAttribute("ThaiText") and p_u_8.gui.AbsoluteSize.Y < 550 and 18 or 14, v_u_4.silver, v_u_6)
				for v29, v_u_30 in ipairs(v19) do
					local v_u_31 = v_u_23 .. ":" .. v_u_30
					local v_u_32 = (p_u_8.p.autoSell or {})[v_u_31] == true
					local v_u_33 = nil
					local _ = v_u_3.Button(v10, "AutoSalvage_" .. v_u_23 .. "_" .. v_u_30, v_u_32 and "SELL" or "KEEP", 243 + (v29 - 1) * 144, v27, 132, 61, function()
						-- upvalues: (copy) p_u_8, (copy) v_u_23, (copy) v_u_30, (ref) v_u_32, (ref) v_u_3, (ref) v_u_33, (copy) v_u_31, (ref) v_u_2, (ref) v_u_4, (ref) v_u_1, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15
						p_u_8:Request("AutoSell", {
							["rarity"] = v_u_23,
							["grade"] = v_u_30,
							["value"] = not v_u_32
						}, v_u_3.WhileVisible(p_u_8, v_u_33, function()
							-- upvalues: (ref) v_u_32, (ref) p_u_8, (ref) v_u_31, (ref) v_u_33, (ref) v_u_2, (ref) v_u_4, (ref) v_u_1, (ref) v_u_13, (ref) v_u_14, (ref) v_u_15
							v_u_32 = (p_u_8.p.autoSell or {})[v_u_31] == true
							v_u_33.Text = v_u_32 and "SELL" or "KEEP"
							v_u_2.PaintButton(v_u_33, v_u_32 and v_u_4.orange or v_u_4.line)
							local v34 = p_u_8.p
							local v35, v36 = v_u_1.GearCounts(v34)
							v_u_13.Text = "BAG  " .. v35 .. " / " .. v_u_1.GearCapacity(v34)
							v_u_14.Text = "STORED  " .. v36
							v_u_15.Text = "ORE  " .. v_u_2.Integer(v34.ore)
						end))
					end, v_u_32 and v_u_4.orange or v_u_4.line, 20)
				end
			end
			local v37 = v_u_3.Panel(v10, "Protected", 24, 598, 930, 94, v_u_4.cyan)
			v_u_3.Text(v37, "SafeGrades", "SECRET, LIMITED AND PERFECT X ARE PROTECTED", 12, 3, 906, 37, 18, v_u_4.cyan, v_u_6)
			v_u_3.Text(v37, "StorageRules", "FULL BAG ON KEEP / COMMON TO LEGENDARY BECOME GEMS. MYTHIC AND PROTECTED GO TO STORAGE.", 16, 42, 898, 39, 16, v_u_4.silver, v_u_6)
		end
	end
end
return v5
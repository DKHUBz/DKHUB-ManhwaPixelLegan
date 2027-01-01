-- Path : ReplicatedStorage.ManhwaPixel.SmithMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v5 = {}
local v_u_6 = v_u_3.Text
local v_u_7 = v_u_3.Button
local v_u_8 = v_u_3.Panel
local v_u_9 = {
	"hp",
	"atk",
	"spd",
	"crit",
	"en",
	"sp",
	"ls",
	"dr",
	"dodge"
}
local function v_u_11(p10) -- name: color
	-- upvalues: (copy) v_u_1
	return Color3.fromHex(v_u_1.GearTier(p10).color)
end
local function v_u_26(p12) -- name: ranges
	-- upvalues: (copy) v_u_9
	local v13 = {}
	for _, v14 in ipairs(v_u_9) do
		local v15 = p12.stats[v14]
		if not v15 then
			continue
		end
		local v16 = string.upper(v14)
		local v17 = "  "
		local v18 = v15[1]
		local v19, v20, v21, v22, v23
		if v14 == "hp" or v14 == "atk" then
			local v24 = math.round(v18)
			v19 = tostring(v24)
			if v19 then
				v20 = " - "
				v21 = v15[2]
				if v14 == "hp" or v14 == "atk" then
					::l9::
					local v25 = math.round(v21)
					v22 = tostring(v25)
					if v22 then
						v23 = v16 .. v17 .. v19 .. v20 .. v22
						table.insert(v13, v23)
					else
						v22 = string.format("%.1f%%", v21 * 100)
						v23 = v16 .. v17 .. v19 .. v20 .. v22
						table.insert(v13, v23)
					end
				else
					v22 = string.format("%.1f%%", v21 * 100)
					v23 = v16 .. v17 .. v19 .. v20 .. v22
					table.insert(v13, v23)
				end
			else
				v19 = string.format("%.1f%%", v18 * 100)
				v20 = " - "
				v21 = v15[2]
				if v14 == "hp" or v14 == "atk" then
					goto l9
				end
				v22 = string.format("%.1f%%", v21 * 100)
				v23 = v16 .. v17 .. v19 .. v20 .. v22
				table.insert(v13, v23)
			end
		else
			v19 = string.format("%.1f%%", v18 * 100)
			v20 = " - "
			v21 = v15[2]
			if v14 == "hp" or v14 == "atk" then
				goto l9
			end
			v22 = string.format("%.1f%%", v21 * 100)
			v23 = v16 .. v17 .. v19 .. v20 .. v22
			table.insert(v13, v23)
		end
	end
	return table.concat(v13, "\n")
end
local v_u_27 = Enum.TextXAlignment.Center
local function v_u_117(p_u_28, p29, p_u_30, p_u_31, p_u_32) -- name: autoReforge
	-- upvalues: (copy) v_u_8, (copy) v_u_2, (copy) v_u_6, (copy) v_u_11, (copy) v_u_1, (copy) v_u_4, (copy) v_u_27, (copy) v_u_3, (copy) v_u_7
	local v_u_33 = v_u_8(p29, "ReforgeDetails", 602, 0, 430, 520)
	v_u_2.GearArt(v_u_33, p_u_31, 16, 12, 96, p_u_30)
	v_u_6(v_u_33, "ReforgeName", p_u_31.name .. " +" .. p_u_30.level, 124, 16, 290, 50, 22, v_u_11(p_u_31))
	local v34 = v_u_6
	local v35 = v_u_1.GearTier(p_u_31).name
	local v36 = p_u_30.q
	local v37 = v_u_1.Grade(v36)
	local v38 = string.format
	local v39 = v36 * 10000 + 1e-7
	v34(v_u_33, "ReforgeGrade", v35 .. " / " .. v37 .. "  " .. v38("%.2f%%", math.floor(v39) / 100), 124, 70, 290, 30, 16, v_u_4.gold)
	local v40 = v_u_8(p29, "AutoCompare", 0, 0, 590, 520)
	v_u_6(v40, "CompareTitle", "QUALITY BEFORE AND AFTER", 18, 18, 554, 42, 23, v_u_4.gold, v_u_27)
	v_u_2.GearArt(v40, p_u_31, 202, 69, 180, p_u_30)
	local v_u_41 = v_u_3.Frame(v40, "BestStats", 26, 266, 538, 232)
	v_u_41:ClearAllChildren()
	v_u_2.GearRollRows(v_u_41, p_u_31, p_u_30, 538, p_u_30)
	local v_u_42 = p_u_30.uid
	local v_u_43 = v_u_1.ReforgeCost(p_u_31)
	local function v45() -- name: back
		-- upvalues: (copy) p_u_28, (copy) v_u_42, (copy) v_u_33
		local v44
		if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
			v44 = v_u_33:IsDescendantOf(p_u_28.gui)
		else
			v44 = false
		end
		if v44 then
			p_u_28:Smith("reforge", v_u_42)
		end
	end
	local v_u_46 = v_u_1.ReforgeRank(p_u_30.q)
	local v47 = v_u_46 + 1
	local v_u_48 = math.min(5, v47)
	local v_u_49 = v_u_3.Frame(v_u_33, "ReforgePicker", 0, 115, 430, 400)
	local v_u_50 = p_u_28.fastReforge ~= false
	v_u_6(v_u_49, "AutoTitle", "AUTO REFORGE", 16, 0, 228, 32, 19, v_u_4.gold, v_u_27)
	v_u_6(v_u_49, "AutoCost", v_u_43 .. " ORE PER ROLL", 16, 32, 228, 26, 15, v_u_4.cyan, v_u_27)
	local v_u_51 = nil
	local _ = v_u_7(v_u_49, "ReforgeSpeed", v_u_50 and "FAST x3" or "NORMAL x1", 252, 3, 162, 53, function()
		-- upvalues: (ref) v_u_50, (copy) p_u_28, (ref) v_u_51, (ref) v_u_2, (ref) v_u_4
		v_u_50 = not v_u_50
		p_u_28.fastReforge = v_u_50
		v_u_51.Text = v_u_50 and "FAST x3" or "NORMAL x1"
		v_u_2.PaintButton(v_u_51, v_u_50 and v_u_4.cyan or v_u_4.line)
	end, v_u_50 and v_u_4.cyan or v_u_4.line, 17)
	local v_u_52 = v_u_6(v_u_49, "GradeHint", "", 14, 185, 402, 42, 17, v_u_4.gold, v_u_27)
	local v_u_53 = {}
	local function v_u_57(p54) -- name: choose
		-- upvalues: (copy) v_u_46, (ref) v_u_48, (copy) v_u_53, (ref) v_u_2, (ref) v_u_4, (ref) v_u_1, (copy) v_u_52
		if p54 >= v_u_46 then
			v_u_48 = p54
			for v55, v56 in pairs(v_u_53) do
				v_u_2.PaintButton(v56, v55 == p54 and v_u_4.blue or v_u_4.line)
				v56.TextColor3 = v55 == p54 and v_u_4.gold or (v55 < v_u_46 and v_u_4.muted or v_u_4.silver)
				v56.Text = v55 < v_u_46 and "-" or (v55 == p54 and "[X] " or "") .. v_u_1.ReforgeGrades[v55]
			end
			v_u_52.Text = p54 == v_u_46 and "STOP ON BETTER QUALITY" or (p54 == 6 and "PERFECT X ONLY" or "STOP AT GRADE " .. v_u_1.ReforgeGrades[p54] .. " OR HIGHER")
		end
	end
	for v_u_58 = 1, 6 do
		local v59 = v_u_58 - 1
		local v60 = v_u_7
		local v61 = "ReforgeTier" .. v_u_58
		local v62 = v59 % 3 * 135 + 16
		local v63 = v59 / 3
		v_u_53[v_u_58] = v60(v_u_49, v61, " ", v62, math.floor(v63) * 58 + 65, 128, 52, function()
			-- upvalues: (copy) v_u_57, (copy) v_u_58
			v_u_57(v_u_58)
		end, v_u_4.line, 19)
	end
	v_u_57(v_u_48)
	v_u_6(v_u_49, "AutoRule", "KEEPS BEST QUALITY. SOME STATS MAY FALL. STOP FINISHES THE CURRENT BATCH.", 20, 228, 390, 77, 15, v_u_4.silver, v_u_27)
	v_u_7(v_u_49, "ReforgeBack", "BACK", 16, 319, 150, 64, v45, v_u_4.line, 19)
	local v_u_64 = false
	v_u_7(v_u_49, "ReforgeStart", "START", 178, 319, 236, 64, function() -- name: start
		-- upvalues: (ref) v_u_64, (copy) p_u_28, (copy) v_u_42, (copy) v_u_33, (copy) v_u_43, (copy) v_u_49, (ref) v_u_48, (copy) p_u_30, (ref) v_u_50, (ref) v_u_3, (ref) v_u_6, (copy) v_u_52, (ref) v_u_4, (ref) v_u_27, (ref) v_u_1, (ref) v_u_2, (ref) v_u_7, (copy) p_u_32, (copy) p_u_31, (copy) v_u_41
		if not (v_u_64 or p_u_28.busy) then
			local v65
			if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
				v65 = v_u_33:IsDescendantOf(p_u_28.gui)
			else
				v65 = false
			end
			if v65 then
				if p_u_28.p.ore < v_u_43 then
					p_u_28:Toast("NOT ENOUGH ORE", true)
				else
					v_u_64 = true
					v_u_49.Visible = false
					local v_u_66 = v_u_48
					local v_u_67 = p_u_30.q
					local v_u_68 = v_u_50 and 3 or 1
					local v69 = v_u_3.Frame(v_u_33, "ReforgeRun", 0, 115, 430, 400)
					local v_u_70 = false
					local v_u_71 = false
					local v_u_72 = false
					local v_u_73 = 0
					local v_u_74 = 0
					v_u_6(v69, "Goal", v_u_52.Text, 16, 0, 398, 43, 20, v_u_4.gold, v_u_27)
					local v_u_75 = v_u_6(v69, "LastGrade", "ROLLING...", 16, 55, 398, 38, 19, v_u_4.silver, v_u_27)
					local v76 = v_u_6
					local v77 = v_u_67
					local v78 = v_u_1.Grade(v77)
					local v79 = string.format
					local v80 = v77 * 10000 + 1e-7
					local v_u_81 = v76(v69, "BestGrade", "BEST  " .. v78 .. "  " .. v79("%.2f%%", math.floor(v80) / 100), 16, 105, 398, 56, 26, v_u_4.green, v_u_27)
					local v_u_82 = v_u_6(v69, "RollCount", "ROLLS  0", 16, 172, 398, 32, 19, v_u_4.cyan, v_u_27)
					local v_u_83 = v_u_6(v69, "OreSpent", "ORE USED  0", 16, 207, 398, 32, 18, v_u_4.silver, v_u_27)
					local v_u_84 = v_u_6(v69, "RunStatus", "", 16, 250, 398, 58, 18, v_u_4.gold, v_u_27)
					local v_u_85 = nil
					v_u_85 = v_u_7(v69, "StopReforge", "STOP", 16, 319, 398, 64, function()
						-- upvalues: (ref) p_u_28, (ref) v_u_42, (ref) v_u_33, (ref) v_u_72, (ref) v_u_70, (ref) v_u_71, (ref) v_u_85, (copy) v_u_84, (ref) v_u_2, (ref) v_u_4
						local v86
						if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
							v86 = v_u_33:IsDescendantOf(p_u_28.gui)
						else
							v86 = false
						end
						if v86 then
							if v_u_72 then
								local v87
								if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
									v87 = v_u_33:IsDescendantOf(p_u_28.gui)
								else
									v87 = false
								end
								if v87 then
									p_u_28:Smith("reforge", v_u_42)
								end
								return
							else
								v_u_70 = true
								if v_u_71 then
									v_u_85.Text = "STOPPING..."
								else
									v_u_72 = true
									v_u_84.Text = "STOPPED"
									v_u_85.Text = "BACK"
									v_u_2.PaintButton(v_u_85, v_u_4.blue)
								end
							end
						else
							return
						end
					end, v_u_4.red, 21)
					local function v_u_116() -- name: roll
						-- upvalues: (ref) v_u_70, (ref) v_u_72, (ref) p_u_28, (ref) v_u_42, (ref) v_u_33, (copy) v_u_116, (ref) v_u_67, (ref) p_u_30, (copy) v_u_84, (ref) v_u_85, (ref) v_u_2, (ref) v_u_4, (ref) v_u_43, (ref) v_u_71, (copy) v_u_66, (copy) v_u_68, (ref) v_u_73, (ref) v_u_74, (copy) v_u_82, (copy) v_u_83, (ref) p_u_32, (copy) v_u_75, (ref) v_u_1, (copy) v_u_81, (ref) p_u_31, (ref) v_u_41
						if not (v_u_70 or v_u_72) then
							local v88
							if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
								v88 = v_u_33:IsDescendantOf(p_u_28.gui)
							else
								v88 = false
							end
							if v88 then
								if p_u_28.busy then
									task.delay(0.1, v_u_116)
									return
								else
									local v89 = p_u_28.p.gear[v_u_42]
									if v89 and (v89.q == v_u_67 and (v89.def == p_u_30.def and not p_u_28.p.reforgePending)) then
										if p_u_28.p.ore < v_u_43 then
											v_u_72 = true
											v_u_84.Text = "NOT ENOUGH ORE"
											v_u_85.Text = "BACK"
											v_u_2.PaintButton(v_u_85, v_u_4.blue)
										else
											v_u_71 = true
											local v_u_90 = os.clock()
											p_u_28:Request("Reforge", {
												["uid"] = v_u_42,
												["def"] = p_u_30.def,
												["quality"] = v_u_67,
												["autoTarget"] = v_u_66,
												["batchSize"] = v_u_68
											}, function(p91)
												-- upvalues: (ref) v_u_71, (ref) p_u_28, (ref) v_u_42, (ref) v_u_33, (ref) v_u_73, (ref) v_u_74, (ref) v_u_67, (ref) v_u_82, (ref) v_u_83, (ref) v_u_2, (ref) p_u_32, (ref) v_u_75, (ref) v_u_1, (ref) v_u_4, (ref) v_u_81, (ref) p_u_31, (ref) v_u_41, (ref) p_u_30, (ref) v_u_72, (ref) v_u_84, (ref) v_u_85, (ref) v_u_70, (ref) v_u_43, (ref) v_u_68, (copy) v_u_90, (ref) v_u_116
												v_u_71 = false
												local v92
												if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
													v92 = v_u_33:IsDescendantOf(p_u_28.gui)
												else
													v92 = false
												end
												if v92 then
													if p91 and p91.bestQuality then
														v_u_73 = v_u_73 + (p91.rolls or 1)
														v_u_74 = v_u_74 + p91.cost
														v_u_67 = p91.bestQuality
														v_u_82.Text = "ROLLS  " .. v_u_73
														v_u_83.Text = "ORE USED  " .. v_u_2.Integer(v_u_74)
														p_u_32.Text = v_u_2.Integer(p_u_28.p.ore)
														local v93 = v_u_75
														local v94 = p91.rolledQuality
														local v95 = v_u_1.Grade(v94)
														local v96 = string.format
														local v97 = v94 * 10000 + 1e-7
														v93.Text = "LAST  " .. v95 .. "  " .. v96("%.2f%%", math.floor(v97) / 100)
														v_u_75.TextColor3 = p91.improved and p91.rolledQuality == v_u_67 and v_u_4.green or v_u_4.silver
														local v98 = v_u_81
														local v99 = v_u_67
														local v100 = v_u_1.Grade(v99)
														local v101 = string.format
														local v102 = v99 * 10000 + 1e-7
														v98.Text = "BEST  " .. v100 .. "  " .. v101("%.2f%%", math.floor(v102) / 100)
														local v103 = v_u_33.ReforgeGrade
														local v104 = v_u_1.GearTier(p_u_31).name
														local v105 = v_u_67
														local v106 = v_u_1.Grade(v105)
														local v107 = string.format
														local v108 = v105 * 10000 + 1e-7
														v103.Text = v104 .. " / " .. v106 .. "  " .. v107("%.2f%%", math.floor(v108) / 100)
														if p91.improved then
															local v109 = p_u_28.p.gear[v_u_42]
															v_u_41:ClearAllChildren()
															v_u_2.GearRollRows(v_u_41, p_u_31, p_u_30, 538, v109)
														end
														if p91.reached then
															v_u_72 = true
															v_u_84.Text = "TARGET REACHED"
															v_u_85.Text = "BACK"
															v_u_2.PaintButton(v_u_85, v_u_4.blue)
															return
														elseif v_u_70 then
															v_u_72 = true
															v_u_84.Text = "STOPPED"
															v_u_85.Text = "BACK"
															v_u_2.PaintButton(v_u_85, v_u_4.blue)
															return
														elseif p_u_28.p.ore < v_u_43 then
															v_u_72 = true
															v_u_84.Text = "NOT ENOUGH ORE"
															v_u_85.Text = "BACK"
															v_u_2.PaintButton(v_u_85, v_u_4.blue)
														else
															local v110 = task.delay
															local v111
															if v_u_68 == 3 then
																local v112 = 0.3 - (os.clock() - v_u_90)
																v111 = math.max(0.04, v112) or 0.55
															else
																v111 = 0.55
															end
															v110(v111, v_u_116)
														end
													else
														local v113
														if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
															v113 = v_u_33:IsDescendantOf(p_u_28.gui)
														else
															v113 = false
														end
														if v113 then
															p_u_28:Smith("reforge", v_u_42)
														end
														return
													end
												else
													return
												end
											end, function(p114)
												-- upvalues: (ref) v_u_71, (ref) p_u_28, (ref) v_u_42, (ref) v_u_33, (ref) v_u_72, (ref) v_u_84, (ref) v_u_85, (ref) v_u_2, (ref) v_u_4
												v_u_71 = false
												local v115
												if p_u_28.modalPage == "smith" and (p_u_28.smithTab == "reforge" and p_u_28.smithGear == v_u_42) then
													v115 = v_u_33:IsDescendantOf(p_u_28.gui)
												else
													v115 = false
												end
												if v115 then
													v_u_72 = true
													v_u_84.Text = p114
													v_u_85.Text = "BACK"
													v_u_2.PaintButton(v_u_85, v_u_4.blue)
												end
											end)
										end
									else
										v_u_72 = true
										v_u_84.Text = "GEAR CHANGED / SELECT AGAIN"
										v_u_85.Text = "BACK"
										v_u_2.PaintButton(v_u_85, v_u_4.blue)
										return
									end
								end
							end
						end
					end
					v_u_116()
				end
			end
		end
	end, v_u_4.green, 20)
end
function v5.Attach(p118) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_7, (copy) v_u_4, (copy) v_u_8, (copy) v_u_1, (copy) v_u_6, (copy) v_u_117, (copy) v_u_11, (copy) v_u_26
	function p118.Smith(p_u_119, p120, p121, p122, p123) -- name: Smith
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_7, (ref) v_u_4, (ref) v_u_8, (ref) v_u_1, (ref) v_u_6
		local v124
		if p_u_119.modalPage == "smith" then
			v124 = p_u_119.overlay:FindFirstChild("ReforgeGrid", true)
		else
			v124 = false
		end
		p_u_119.reforgeY = v124 and v124.CanvasPosition.Y or nil
		if p_u_119.modalPage ~= "smith" then
			p_u_119.smithBackGear = p122 or (p_u_119.modalPage == "more" and ({
				["more"] = true
			} or nil) or nil)
		end
		local function v126() -- name: back
			-- upvalues: (copy) p_u_119
			local v125 = p_u_119.smithBackGear
			p_u_119.smithBackGear = nil
			if v125 and v125.guide then
				v125.guide()
				return
			elseif v125 and v125.more then
				p_u_119:More()
				return
			elseif v125 and v125.medalKey then
				p_u_119:Hero(v125.medalKey, false)
				return
			elseif v125 then
				p_u_119:Gear(v125.key, v125.slot, v125.uid, v125.y)
			else
				p_u_119:Inventory()
			end
		end
		p_u_119.smithTab = p120 or (p_u_119.smithTab or "reforge")
		local v127 = p_u_119.smithTab
		if p121 then
			if v127 == "reforge" then
				p_u_119.smithGear = p121
			elseif v127 == "craft" then
				p_u_119.smithRecipe = p121
			else
				p_u_119.smithHero = p121
			end
		end
		local v128 = p_u_119.p
		local v129 = v_u_3.Page(p_u_119, "BLACKSMITH", 1080, 660, v126)
		p_u_119.modalPage = "smith"
		local v130 = v_u_2.MenuSteps(p_u_119)
		if v130() then
			for v131, v_u_132 in ipairs({
				{ "reforge", "REFORGE" },
				{ "craft", "CRAFT" },
				{ "mythic", "MYTHIC" }
			}) do
				v_u_7(v129, "SmithTab_" .. v_u_132[1], v_u_132[2], 34 + (v131 - 1) * 200, 46, 190, 46, function()
					-- upvalues: (copy) p_u_119, (copy) v_u_132
					p_u_119:Smith(v_u_132[1])
				end, v127 == v_u_132[1] and v_u_4.gold or v_u_4.line, 18)
			end
			require(script.Parent.LootNotices).Bind(p_u_119, v129:FindFirstChild("SmithTab_reforge"), "reforgeChoice", 20, -8, 7)
			local v133 = v_u_8(v129, "SmithWallet", 726, 46, 330, 46)
			v_u_2.Icon(v133, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 7, 6, 30)
			v_u_6(v133, "ForgeOre", v_u_2.Integer(v128.ore), 43, 8, 112, 28, 19, v_u_4.silver)
			v_u_2.Gem(v133, false, 162, 6, 30)
			v_u_6(v133, "SmithGems", v_u_2.Integer(v128.gems), 198, 8, 124, 28, 18, v_u_4.cyan, Enum.TextXAlignment.Right)
			local v134 = v_u_3.Frame(v129, "SmithPage", 24, 104, 1032, 542)
			if v130() then
				if v127 == "reforge" then
					p_u_119:SmithReforge(v134, p123, v133.ForgeOre, v130)
					return
				elseif v127 == "craft" then
					p_u_119:SmithCraft(v134, v130)
				else
					p_u_119:SmithMythic(v134, v130)
				end
			else
				return
			end
		else
			return
		end
	end
	function p118.SmithReforge(p_u_135, p136, p137, p138, p139) -- name: SmithReforge
		-- upvalues: (ref) v_u_117, (ref) v_u_1, (ref) v_u_8, (ref) v_u_2, (ref) v_u_7, (ref) v_u_11, (ref) v_u_6, (ref) v_u_4
		local v_u_140 = p_u_135.p
		local v_u_141 = v_u_140.reforgePending
		if v_u_141 then
			p_u_135.smithGear = v_u_141.uid
		end
		local v142 = v_u_140.gear[p_u_135.smithGear]
		if p137 and (v142 and (v142.q < 1 and not v_u_141)) then
			v_u_117(p_u_135, p136, v142, v_u_1.GearById[v142.def], p138)
			return
		else
			local v143 = v_u_8(p136, "ReforgeWell", 0, 0, 590, 436)
			local v_u_144 = v_u_2.Scroll(v143, 4, 4, 582, 428, 428)
			v_u_144.Name = "ReforgeGrid"
			local v_u_145 = {}
			for v146 in pairs(v_u_140.gear) do
				table.insert(v_u_145, v146)
			end
			table.sort(v_u_145, function(p147, p148)
				-- upvalues: (ref) v_u_1, (copy) v_u_140
				local v149 = v_u_1.GearById[v_u_140.gear[p147].def]
				local v150 = v_u_1.GearById[v_u_140.gear[p148].def]
				if v149.r == v150.r then
					return p147 < p148
				else
					return v149.r > v150.r
				end
			end)
			if not v_u_140.gear[p_u_135.smithGear] then
				p_u_135.smithGear = v_u_145[1]
			end
			local v_u_151 = {}
			for _, v152 in pairs(v_u_140.heroes) do
				for _, v153 in ipairs(v152.gear) do
					if v153 == "" then
						continue
					end
					v_u_151[v153] = true
				end
			end
			local v154 = UDim2.fromOffset
			local v155 = #v_u_145 / 6
			local v156 = math.ceil(v155) * 94 + 8
			v_u_144.CanvasSize = v154(0, (math.max(428, v156)))
			if p_u_135.reforgeY then
				v_u_144.CanvasPosition = Vector2.new(0, p_u_135.reforgeY)
			else
				local v157 = v_u_2.ScrollToItem
				local v158 = ((table.find(v_u_145, p_u_135.smithGear) or 1) - 1) / 6
				v157(v_u_144, math.floor(v158), 94)
			end
			local v_u_159 = {}
			local v_u_160 = Instance.new("Frame")
			v_u_144.Destroying:Once(function()
				-- upvalues: (copy) v_u_160
				v_u_160:Destroy()
			end)
			local v161 = v_u_144.Size.Y.Offset / 94
			local v_u_162 = math.ceil(v161) + 1
			local function v_u_180(p163) -- name: bind
				-- upvalues: (copy) v_u_162, (copy) v_u_159, (copy) v_u_145, (copy) v_u_140, (ref) v_u_1, (ref) v_u_7, (copy) v_u_144, (copy) p_u_135, (copy) v_u_141, (ref) v_u_11, (ref) v_u_2, (copy) v_u_160, (copy) v_u_151
				local v164 = (p163 - 1) % (v_u_162 * 6) + 1
				local v165 = v_u_159[v164]
				local v166 = v_u_145[p163]
				if v165 and v165.uid == v166 then
					return
				elseif v166 then
					local v167 = v_u_140.gear[v166]
					local v168 = v_u_1.GearById[v167.def]
					local v169 = 6 + (p163 - 1) % 6 * 94
					local v170 = (p163 - 1) / 6
					local v171 = math.floor(v170) * 94 + 6
					local v172 = "SmithGear_" .. v166
					if not v165 then
						local v_u_173 = {
							["artX"] = 2,
							["artY"] = 2,
							["artSize"] = 68,
							["serial"] = 0
						}
						local v177, v178 = v_u_7(v_u_144, v172, "", v169, v171, 84, 84, function()
							-- upvalues: (ref) p_u_135, (ref) v_u_144, (ref) v_u_173, (ref) v_u_141
							local v174 = p_u_135.overlay and v_u_144.Parent
							if v174 then
								v174 = v_u_144:IsDescendantOf(p_u_135.overlay)
							end
							if v174 and (v_u_173.uid and v_u_173.shell.Visible) then
								local v175 = v_u_173.down
								if v175 then
									if v_u_173.down == v_u_173.serial then
										local v176 = v_u_173.at - v_u_144.CanvasPosition.Y
										v175 = math.abs(v176) > 6
									else
										v175 = true
									end
								end
								v_u_173.down = nil
								if v175 then
									return
								elseif v_u_141 and v_u_173.uid ~= v_u_141.uid then
									p_u_135:Toast("KEEP OR TAKE THE PENDING REFORGE FIRST", true)
								elseif v_u_173.uid ~= p_u_135.smithGear then
									p_u_135:Smith("reforge", v_u_173.uid)
								end
							else
								return
							end
						end, v_u_11(v168))
						v_u_173.hit = v177
						v_u_173.face = v178
						v_u_173.shell = v178.Parent.Parent.Parent
						v177.InputBegan:Connect(function(p179)
							-- upvalues: (ref) v_u_173, (ref) v_u_144
							if p179.UserInputType == Enum.UserInputType.Touch or p179.UserInputType == Enum.UserInputType.MouseButton1 then
								v_u_173.down = v_u_173.serial
								v_u_173.at = v_u_144.CanvasPosition.Y
							end
						end)
						v_u_159[v164] = v_u_173
						v165 = v_u_173
					end
					v165.uid = v166
					v165.serial = v165.serial + 1
					v165.hit.Name = v172
					v165.shell.Name = v172
					v165.shell.Position = UDim2.fromOffset(v169, v171 + 4)
					v_u_2.CatalogArt(v165, v168, v_u_160)
					v_u_2.GearBadge(v165.face, v167, 84, v_u_151[v166], nil, v165)
					v_u_2.GearSelection(v165.face, v166 == p_u_135.smithGear)
					v165.shell.Visible = true
				elseif v165 then
					v165.uid = nil
					v165.shell.Visible = false
				end
			end
			local v_u_181 = false
			local v_u_182 = nil
			local function v196() -- name: schedule
				-- upvalues: (ref) v_u_181, (copy) p_u_135, (copy) v_u_144, (ref) v_u_182, (copy) v_u_162, (copy) v_u_159, (copy) v_u_145, (copy) v_u_180
				if not v_u_181 then
					local v183 = p_u_135.overlay and v_u_144.Parent
					if v183 then
						v183 = v_u_144:IsDescendantOf(p_u_135.overlay)
					end
					if v183 then
						v_u_181 = true
						task.spawn(function()
							-- upvalues: (ref) p_u_135, (ref) v_u_144, (ref) v_u_182, (ref) v_u_162, (ref) v_u_159, (ref) v_u_145, (ref) v_u_180, (ref) v_u_181
							local v184 = 0
							game:GetService("RunService").Heartbeat:Wait()
							local v185 = p_u_135.overlay and v_u_144.Parent
							if v185 then
								v185 = v_u_144:IsDescendantOf(p_u_135.overlay)
							end
							if not v185 then
								return
							end
							local v186 = v_u_144.AbsoluteCanvasSize.Y
							local v187 = v_u_144.CanvasSize.Y.Offset
							local v188 = v186 / math.max(1, v187)
							local v189 = v_u_144.CanvasPosition.Y / math.max(0.001, v188) / 94
							local v190 = math.floor(v189)
							local v191 = math.max(0, v190)
							local v192, v193, v194, v195
							if v191 == v_u_182 then
								if v184 == 0 then
									v_u_181 = false
								else
									v192 = 6
									while v184 < v_u_162 * 6 do
										v193 = v191 * 6 + v184 + 1
										v194 = v_u_159[(v193 - 1) % (v_u_162 * 6) + 1]
										if v194 and v194.uid ~= v_u_145[v193] or not v194 and v_u_145[v193] then
											v195 = v194 and 1 or 3
											if v192 < v195 then
												break
											end
											v192 = v192 - v195
										end
										v_u_180(v193)
										v184 = v184 + 1
									end
									if v_u_162 * 6 > v184 then
										break
									end
									v_u_181 = false
								end
							else
								v_u_182 = v191
								v184 = 0
								v192 = 6
								while v184 < v_u_162 * 6 do
									v193 = v191 * 6 + v184 + 1
									v194 = v_u_159[(v193 - 1) % (v_u_162 * 6) + 1]
									if v194 and v194.uid ~= v_u_145[v193] or not v194 and v_u_145[v193] then
										v195 = v194 and 1 or 3
										if v192 < v195 then
											break
										end
										v192 = v192 - v195
									end
									v_u_180(v193)
									v184 = v184 + 1
								end
								if v_u_162 * 6 > v184 then
									break
								end
								v_u_181 = false
								return
							end
						end)
						return
					end
				end
			end
			v_u_144:GetPropertyChangedSignal("CanvasPosition"):Connect(v196)
			v_u_144:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
				-- upvalues: (ref) v_u_182, (ref) v_u_181, (copy) p_u_135, (copy) v_u_144, (copy) v_u_162, (copy) v_u_159, (copy) v_u_145, (copy) v_u_180
				v_u_182 = nil
				if not v_u_181 then
					local v197 = p_u_135.overlay and v_u_144.Parent
					if v197 then
						v197 = v_u_144:IsDescendantOf(p_u_135.overlay)
					end
					if not v197 then
						return
					end
					v_u_181 = true
					task.spawn(function()
						-- upvalues: (ref) p_u_135, (ref) v_u_144, (ref) v_u_182, (ref) v_u_162, (ref) v_u_159, (ref) v_u_145, (ref) v_u_180, (ref) v_u_181
						local v198 = 0
						game:GetService("RunService").Heartbeat:Wait()
						local v199 = p_u_135.overlay and v_u_144.Parent
						if v199 then
							v199 = v_u_144:IsDescendantOf(p_u_135.overlay)
						end
						if not v199 then
							return
						end
						local v200 = v_u_144.AbsoluteCanvasSize.Y
						local v201 = v_u_144.CanvasSize.Y.Offset
						local v202 = v200 / math.max(1, v201)
						local v203 = v_u_144.CanvasPosition.Y / math.max(0.001, v202) / 94
						local v204 = math.floor(v203)
						local v205 = math.max(0, v204)
						local v206, v207, v208, v209
						if v205 == v_u_182 then
							if v198 == 0 then
								v_u_181 = false
							else
								v206 = 6
								while v198 < v_u_162 * 6 do
									v207 = v205 * 6 + v198 + 1
									v208 = v_u_159[(v207 - 1) % (v_u_162 * 6) + 1]
									if v208 and v208.uid ~= v_u_145[v207] or not v208 and v_u_145[v207] then
										v209 = v208 and 1 or 3
										if v206 < v209 then
											break
										end
										v206 = v206 - v209
									end
									v_u_180(v207)
									v198 = v198 + 1
								end
								if v_u_162 * 6 > v198 then
									break
								end
								v_u_181 = false
							end
						else
							v_u_182 = v205
							v198 = 0
							v206 = 6
							while v198 < v_u_162 * 6 do
								v207 = v205 * 6 + v198 + 1
								v208 = v_u_159[(v207 - 1) % (v_u_162 * 6) + 1]
								if v208 and v208.uid ~= v_u_145[v207] or not v208 and v_u_145[v207] then
									v209 = v208 and 1 or 3
									if v206 < v209 then
										break
									end
									v206 = v206 - v209
								end
								v_u_180(v207)
								v198 = v198 + 1
							end
							if v_u_162 * 6 > v198 then
								break
							end
							v_u_181 = false
							return
						end
					end)
				end
			end)
			if not v_u_181 then
				local v210 = p_u_135.overlay and v_u_144.Parent
				if v210 then
					v210 = v_u_144:IsDescendantOf(p_u_135.overlay)
				end
				if v210 then
					v_u_181 = true
					task.spawn(function()
						-- upvalues: (copy) p_u_135, (copy) v_u_144, (ref) v_u_182, (copy) v_u_162, (copy) v_u_159, (copy) v_u_145, (copy) v_u_180, (ref) v_u_181
						local v211 = 0
						game:GetService("RunService").Heartbeat:Wait()
						local v212 = p_u_135.overlay and v_u_144.Parent
						if v212 then
							v212 = v_u_144:IsDescendantOf(p_u_135.overlay)
						end
						if not v212 then
							return
						end
						local v213 = v_u_144.AbsoluteCanvasSize.Y
						local v214 = v_u_144.CanvasSize.Y.Offset
						local v215 = v213 / math.max(1, v214)
						local v216 = v_u_144.CanvasPosition.Y / math.max(0.001, v215) / 94
						local v217 = math.floor(v216)
						local v218 = math.max(0, v217)
						local v219, v220, v221, v222
						if v218 == v_u_182 then
							if v211 == 0 then
								v_u_181 = false
							else
								v219 = 6
								while v211 < v_u_162 * 6 do
									v220 = v218 * 6 + v211 + 1
									v221 = v_u_159[(v220 - 1) % (v_u_162 * 6) + 1]
									if v221 and v221.uid ~= v_u_145[v220] or not v221 and v_u_145[v220] then
										v222 = v221 and 1 or 3
										if v219 < v222 then
											break
										end
										v219 = v219 - v222
									end
									v_u_180(v220)
									v211 = v211 + 1
								end
								if v_u_162 * 6 > v211 then
									break
								end
								v_u_181 = false
							end
						else
							v_u_182 = v218
							v211 = 0
							v219 = 6
							while v211 < v_u_162 * 6 do
								v220 = v218 * 6 + v211 + 1
								v221 = v_u_159[(v220 - 1) % (v_u_162 * 6) + 1]
								if v221 and v221.uid ~= v_u_145[v220] or not v221 and v_u_145[v220] then
									v222 = v221 and 1 or 3
									if v219 < v222 then
										break
									end
									v219 = v219 - v222
								end
								v_u_180(v220)
								v211 = v211 + 1
							end
							if v_u_162 * 6 > v211 then
								break
							end
							v_u_181 = false
							return
						end
					end)
				end
			end
			if #v_u_145 == 0 then
				v_u_6(v_u_144, "EmptyReforge", "NO GEAR YET - EARN DROPS OR CRAFT A PIECE", 20, 70, 540, 70, 22, v_u_4.muted, Enum.TextXAlignment.Center)
			end
			local v223 = v_u_8(p136, "ReforgeFooter", 0, 448, 590, 72)
			if p_u_135.gui:GetAttribute("ThaiText") and p_u_135.gui.AbsoluteSize.Y < 550 then
				v_u_6(v223, "ReforgeRule", "ORE REROLLS STATS / GEMS UPGRADE LEVELS.", 14, 5, 338, 60, 21, v_u_4.muted)
				v_u_7(v223, "SmithGearBag", "GEAR BAG", 360, 8, 214, 56, function()
					-- upvalues: (copy) p_u_135
					p_u_135:Gear()
				end, v_u_4.blue, 22)
			else
				v_u_6(v223, "ReforgeRule", "ORE REROLLS STATS / GEMS UPGRADE LEVELS.", 14, 8, 560, 25, 15, v_u_4.muted)
				v_u_7(v223, "SmithGearBag", "GEAR BAG", 310, 34, 264, 30, function()
					-- upvalues: (copy) p_u_135
					p_u_135:Gear()
				end, v_u_4.blue, 16)
			end
			local v224 = v_u_8(p136, "ReforgeDetails", 602, 0, 430, 520)
			local v_u_225 = v_u_140.gear[p_u_135.smithGear]
			local v226
			if v_u_225 then
				v226 = v_u_1.GearById[v_u_225.def]
			else
				v226 = v_u_225
			end
			if v226 then
				v_u_2.GearArt(v224, v226, 16, 12, 96, v_u_225)
				v_u_6(v224, "ReforgeName", v226.name .. " +" .. v_u_225.level, 124, 16, 290, 50, 22, v_u_11(v226))
				local v227 = v_u_6
				local v228 = v_u_1.GearTier(v226).name
				local v229 = v_u_1.Grade(v_u_225.q)
				local v230 = v_u_225.q * 100
				v227(v224, "ReforgeGrade", v228 .. " / GRADE " .. v229 .. " (" .. math.floor(v230) .. "%)", 124, 70, 290, 30, 16, v_u_4.gold)
				if p139() then
					local function v_u_231() -- name: syncReforge
						-- upvalues: (copy) p_u_135
						if p_u_135.modalPage == "smith" and (p_u_135.smithTab == "reforge" and p_u_135.overlay) then
							p_u_135:Smith("reforge")
						end
					end
					local v232 = v_u_2.Scroll(v224, 12, 122, 406, 254, 254)
					v232.Name = "ReforgeComparison"
					if v_u_141 then
						local v233 = v_u_2.GearRollRows(v232, v226, v_u_225, 388, v_u_141)
						local v234 = v_u_6
						local v235 = v_u_1.Grade(v_u_141.q)
						local v236 = v_u_141.q * 100
						v234(v232, "ReforgePaid", "NEW GRADE " .. v235 .. " / " .. math.floor(v236) .. "%  /  PAID", 8, v233 + 6, 376, 34, 16, v_u_4.gold)
						require(script.Parent.LootNotices).Bind(p_u_135, v232:FindFirstChild("ReforgePaid"), "reforgeChoice", 18, -6, 6)
						local v237 = UDim2.fromOffset
						local v238 = v233 + 46
						v232.CanvasSize = v237(0, (math.max(254, v238)))
						v_u_7(v224, "KeepReforge", "KEEP OLD", 16, 438, 192, 62, function()
							-- upvalues: (copy) p_u_135, (copy) v_u_231
							p_u_135:Request("ReforgeChoice", {
								["take"] = false
							}, v_u_231)
						end, v_u_4.line, 20)
						v_u_7(v224, "TakeReforge", "TAKE NEW", 222, 438, 192, 62, function()
							-- upvalues: (copy) p_u_135, (copy) v_u_231
							p_u_135:Request("ReforgeChoice", {
								["take"] = true
							}, v_u_231)
						end, v_u_4.green, 20)
					else
						local v239 = v_u_2.GearRollRows(v232, v226, v_u_225, 388)
						v_u_6(v232, "RollRanges", v226.passive and ("PASSIVE / " .. v226.passive or "BASE STATS ONLY") or "BASE STATS ONLY", 8, v239 + 8, 376, 26, 16, v_u_4.gold)
						v_u_6(v232, "RollHint", "Only stats reroll. Level and abilities stay.", 8, v239 + 42, 368, 48, 15, v_u_4.silver)
						local v240 = UDim2.fromOffset
						local v241 = v239 + 98
						v232.CanvasSize = v240(0, (math.max(254, v241)))
						if not p139() then
							return
						end
						v_u_6(v224, "ReforgeCost", "COST: " .. v_u_1.ReforgeCost(v226) .. " ORE", 16, 390, 398, 28, 20, v_u_4.gold, Enum.TextXAlignment.Center)
						v_u_7(v224, "ReforgeNow", "REFORGE", 16, 438, 172, 62, function()
							-- upvalues: (copy) p_u_135, (copy) v_u_225, (copy) v_u_231
							p_u_135:Request("Reforge", {
								["uid"] = v_u_225.uid
							}, v_u_231)
						end, v_u_140.ore >= v_u_1.ReforgeCost(v226) and v_u_4.orange or v_u_4.line, 19)
						v_u_7(v224, "OpenAutoReforge", "AUTO REFORGE", 197, 438, 217, 62, function()
							-- upvalues: (copy) p_u_135, (copy) v_u_225
							if p_u_135.busy then
								return
							elseif v_u_225.q >= 1 then
								p_u_135:Toast("PERFECT GRADE ALREADY", true)
							else
								p_u_135:Smith("reforge", v_u_225.uid, nil, true)
							end
						end, v_u_225.q < 1 and v_u_4.purple or v_u_4.line, 18)
					end
				end
			else
				v_u_6(v224, "PickReforge", "PICK A PIECE TO REFORGE", 20, 30, 390, 44, 22, v_u_4.muted, Enum.TextXAlignment.Center)
				v_u_6(v224, "ReforgeExplanation", "A reforged piece rolls every stat again inside its ranges. You always choose: keep the old roll or take the new one.", 20, 84, 390, 154, 22, v_u_4.silver)
				return
			end
		end
	end
	function p118.SmithCraft(p_u_242, p243, p244) -- name: SmithCraft
		-- upvalues: (ref) v_u_2, (ref) v_u_1, (ref) v_u_7, (ref) v_u_4, (ref) v_u_8, (ref) v_u_6, (ref) v_u_11, (ref) v_u_26, (ref) v_u_3
		local v245 = p_u_242.p
		local v246 = v_u_2.Scroll(p243, 0, 0, 250, 520, 520)
		v246.Name = "CraftCategories"
		for v247, v_u_248 in ipairs({
			{ 0, "ALL RECIPES" },
			{ 1, "COMMON" },
			{ 2, "EPIC" },
			{ 3, "LEGENDARY" }
		}) do
			local v249 = 0
			for _, v250 in ipairs(v_u_1.Gear) do
				if not v_u_1.CraftPrice(v250) or v_u_248[1] ~= 0 and v250.r ~= v_u_248[1] then
					continue
				end
				v249 = v249 + 1
			end
			v_u_7(v246, "CraftCategory_" .. v_u_248[1], v_u_248[2] .. " (" .. v249 .. ")", 4, (v247 - 1) * 72, 238, 62, function()
				-- upvalues: (copy) p_u_242, (copy) v_u_248
				p_u_242.smithCategory = v_u_248[1]
				p_u_242:Smith("craft")
			end, (p_u_242.smithCategory or 0) == v_u_248[1] and v_u_4.gold or v_u_4.line, 17)
		end
		if p244() then
			local v251 = v_u_8(p243, "CraftRecipes", 262, 0, 330, 520)
			v_u_6(v251, "CraftMap", "RIFT EQUIPMENT", 10, 10, 310, 26, 22, v_u_4.gold, Enum.TextXAlignment.Center)
			v_u_6(v251, "Fragments", "RIFT FRAGMENTS  x" .. v_u_2.Integer(v245.fragments), 14, 47, 302, 35, 19, v_u_4.cyan)
			v_u_6(v251, "CraftUnlock", (v245.story["1:1"] or 0) > 0 and "CRAFTING UNLOCKED" or "CLEAR STORY 1-1 TO UNLOCK", 14, 85, 302, 24, 14, (v245.story["1:1"] or 0) > 0 and v_u_4.green or v_u_4.red)
			local v_u_252 = {}
			for _, v253 in ipairs(v_u_1.Gear) do
				if not v_u_1.CraftPrice(v253) or (p_u_242.smithCategory or 0) ~= 0 and v253.r ~= p_u_242.smithCategory then
					continue
				end
				table.insert(v_u_252, v253)
			end
			local v254 = v_u_2.Scroll
			local v255 = #v_u_252 / 3
			local v256 = math.ceil(v255) * 100
			local v_u_257 = v254(v251, 10, 116, 310, 394, (math.max(394, v256)))
			v_u_257.Name = "RecipeGrid"
			v_u_2.MountRows(v_u_257, #v_u_252, 3, 100, function(p258)
				-- upvalues: (copy) v_u_252, (copy) v_u_257, (copy) p_u_242, (ref) v_u_7, (ref) v_u_11, (ref) v_u_2
				local v259 = p258 - 1
				local v_u_260 = v_u_252[p258]
				local v261 = v_u_257
				local v262 = v259 % 3 * 100
				local v263 = v259 / 3
				local v264 = math.floor(v263) * 100
				local function v265()
					-- upvalues: (ref) p_u_242, (copy) v_u_260
					p_u_242:Smith("craft", v_u_260.id)
				end
				local v266 = v_u_260.id == p_u_242.smithRecipe
				local _, v267 = v_u_7(v261, "SmithGear_" .. v_u_260.id, "", v262, v264, 92, 92, v265, v_u_11(v_u_260))
				v_u_2.GearArt(v267, v_u_260, 2, 2, 76)
				v_u_2.GearSelection(v267, v266 == true)
			end, "nextFrame", nil, 1)
			if p244() then
				local v_u_268 = v_u_8(p243, "CraftDetails", 602, 0, 430, 520)
				local v_u_269 = v_u_1.GearById[p_u_242.smithRecipe]
				if v_u_269 then
					v_u_2.GearArt(v_u_268, v_u_269, 16, 16, 96)
					v_u_6(v_u_268, "RecipeName", v_u_269.name, 124, 16, 290, 50, 22, v_u_11(v_u_269))
					v_u_6(v_u_268, "RecipeRarity", v_u_1.GearTier(v_u_269).name, 124, 72, 290, 26, 17, v_u_4.gold)
					v_u_6(v_u_268, "RecipeRanges", v_u_26(v_u_269), 20, 138, 390, 158, 22, v_u_4.silver)
					v_u_6(v_u_268, "RecipePassive", "PASSIVE: " .. (v_u_269.passive or "NONE") .. (v_u_269.ability and ("\nACTIVE: " .. v_u_269.ability or "") or ""), 20, 307, 390, 76, 18, v_u_4.cyan)
					local v270 = v_u_1.CraftPrice(v_u_269)
					v_u_6(v_u_268, "CraftCost", v270 and v270 .. " RIFT FRAGMENTS" or v_u_1.GearSource(v_u_269), 20, 390, 390, 30, 18, v_u_4.gold, Enum.TextXAlignment.Center)
					if v270 then
						v_u_7(v_u_268, "CraftGearNow", "CRAFT", 16, 438, 398, 62, function()
							-- upvalues: (copy) p_u_242, (copy) v_u_269, (ref) v_u_3, (copy) v_u_268
							p_u_242:Request("CraftGear", {
								["def"] = v_u_269.id
							}, v_u_3.WhileVisible(p_u_242, v_u_268, function(p271)
								-- upvalues: (ref) p_u_242
								p_u_242.lastCraftedGear = p271.gear
								p_u_242:Smith("craft")
							end))
						end, v270 <= v245.fragments and v_u_4.green or v_u_4.line, 24)
					else
						v_u_7(v_u_268, "MythicGearSources", "VIEW DROP RATES", 16, 438, 398, 62, function()
							-- upvalues: (copy) p_u_242, (copy) v_u_269
							local v_u_272 = p_u_242.smithBackGear
							p_u_242:GearRatesFor(v_u_269, function()
								-- upvalues: (ref) p_u_242, (ref) v_u_269, (copy) v_u_272
								p_u_242:Smith("craft", v_u_269.id, v_u_272)
							end)
						end, v_u_4.blue, 23)
					end
				else
					v_u_6(v_u_268, "PickRecipe", "PICK A PIECE TO CRAFT", 20, 30, 390, 40, 22, v_u_4.muted, Enum.TextXAlignment.Center)
					v_u_6(v_u_268, "CraftExplanation", "A crafted piece rolls its own stats, like a drop.\n\nCommon: 15 fragments\nEpic: 50 fragments\nLegendary: 150 fragments\n\nMythic gear comes from battle drops. Each piece keeps its own rolls.", 20, 90, 390, 260, 21, v_u_4.silver)
					v_u_7(v_u_268, "CraftGearBag", "GEAR BAG", 85, 420, 260, 62, function()
						-- upvalues: (copy) p_u_242
						p_u_242:Gear()
					end, v_u_4.blue, 22)
					return
				end
			else
				return
			end
		else
			return
		end
	end
	function p118.SmithMythic(p_u_273, p274, p275) -- name: SmithMythic
		-- upvalues: (ref) v_u_2, (ref) v_u_1, (ref) v_u_6, (ref) v_u_4, (ref) v_u_7, (ref) v_u_8, (ref) v_u_3
		local v_u_276 = p_u_273.p
		v_u_2.Icon(p274, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.mythic, 4, 0, 30)
		v_u_6(p274, "MythicTokens", "MYTHIC TOKENS  " .. v_u_276.mythicTokens .. " / 10", 40, 0, 560, 30, 24, v_u_4.gold)
		v_u_6(p274, "MythicTokenRule", "EXCESS HIGH-RARITY DUPLICATES GIVE TOKENS. 10 TOKENS CRAFT A MYTHIC.", 6, 34, 600, 22, 13, v_u_4.muted)
		local v277 = p_u_273.smithHero and (v_u_1.Raid.MedalBosses(p_u_273.smithHero) or {}) or {}
		local v278 = #v277 > 0 and 349 or 456
		local v_u_279 = v_u_2.Scroll(p274, 0, 64, 592, v278, v278)
		v_u_279.Name = "MythicList"
		local v_u_280 = v_u_1.MythicKeys(true)
		if #v277 > 0 then
			v_u_6(p274, "MedalSources", v_u_1.MedalRateLine(), 6, 421, 580, 30, 17, v_u_4.cyan)
			local v281 = 580 / #v277
			local v282 = math.floor(v281)
			for v283, v_u_284 in ipairs(v277) do
				v_u_7(p274, "MedalBoss_" .. v_u_284, v_u_1.Raid.Bosses[v_u_284].name .. " / DROPS", 6 + (v283 - 1) * v282, 459, v282 - 10, 57, function()
					-- upvalues: (copy) p_u_273, (copy) v_u_284
					local v_u_285 = p_u_273.smithBackGear
					local v_u_286 = p_u_273.smithHero
					p_u_273:RaidDrops(v_u_284, 1, function()
						-- upvalues: (ref) p_u_273, (copy) v_u_286, (copy) v_u_285
						p_u_273:Smith("mythic", v_u_286, v_u_285)
					end)
				end, v_u_4.blue, 18)
			end
		end
		local v287 = UDim2.fromOffset
		local v288 = #v_u_280 / 5
		local v289 = math.ceil(v288) * 140
		v_u_279.CanvasSize = v287(0, (math.max(v278, v289)))
		v_u_2.MountRows(v_u_279, #v_u_280, 5, 140, function(p290)
			-- upvalues: (copy) v_u_280, (copy) v_u_276, (ref) v_u_7, (copy) v_u_279, (copy) p_u_273, (ref) v_u_4, (ref) v_u_2, (ref) v_u_6
			local v_u_291 = v_u_280[p290]
			local v292 = v_u_276.heroes[v_u_291]
			local v293 = v_u_7
			local v294 = v_u_279
			local v295 = "MythicRecipe_" .. v_u_291
			local v296 = (p290 - 1) % 5 * 112
			local v297 = (p290 - 1) / 5
			local _, v298 = v293(v294, v295, "", v296, math.floor(v297) * 140, 104, 132, function()
				-- upvalues: (ref) p_u_273, (copy) v_u_291
				p_u_273:Smith("mythic", v_u_291)
			end, v_u_291 == p_u_273.smithHero and v_u_4.gold or v_u_4.line)
			v_u_2.HunterTile(v298, "Portrait", v_u_291, nil, 0, 0, 92, 0.62)
			v_u_6(v298, "MythicOwned", v292 and ("OWNED +" .. v292.grade or "NOT OWNED") or "NOT OWNED", 0, 99, 92, 22, 12, v292 and v_u_4.green or v_u_4.muted, Enum.TextXAlignment.Center)
		end, "nextFrame", nil, 1)
		if p275() then
			local v_u_299 = v_u_8(p274, "MythicDetails", 602, 58, 430, 462)
			local v_u_300 = p_u_273.smithHero
			if v_u_300 and table.find(v_u_280, v_u_300) then
				v_u_2.HunterTile(v_u_299, "Portrait", v_u_300, nil, 20, 15, 136, 0.62)
				local v_u_301 = v_u_1.Heroes[v_u_300]
				local v_u_302 = v_u_276.heroes[v_u_300]
				v_u_6(v_u_299, "MythicName", v_u_301.name, 174, 24, 236, 58, 23, v_u_4.silver)
				v_u_6(v_u_299, "MythicOwnership", v_u_302 and ("OWNED / GRADE +" .. v_u_302.grade or "NOT OWNED") or "NOT OWNED", 174, 90, 236, 30, 16, v_u_4.gold)
				v_u_6(v_u_299, "MythicCraftInfo", v_u_301.limited and "LIMITED HUNTER\nOwned hunters can still craft their medal." or "CRAFT A HUNTER / 10 MYTHIC TOKENS\nAn owned copy increases grade up to +5.", 20, 160, 390, 85, 18, v_u_4.muted)
				v_u_2.MedalArt(v_u_299, v_u_300, 20, 253, 76)
				local v303 = v_u_1.MedalCredits(v_u_276)
				local v304
				if v_u_276.ore >= v_u_1.AwakenMedalOre then
					v304 = v_u_1.AwakenMedalWins <= v303
				else
					v304 = false
				end
				v_u_6(v_u_299, "MedalRecipe", "ORE  " .. v_u_2.Integer(v_u_276.ore) .. " / " .. v_u_2.Integer(v_u_1.AwakenMedalOre), 108, 247, 302, 29, 18, v_u_276.ore >= v_u_1.AwakenMedalOre and v_u_4.green or v_u_4.gold)
				v_u_6(v_u_299, "MedalCredits", "RAID CREDITS " .. v303 .. " / " .. v_u_1.AwakenMedalWins, 108, 278, 302, 30, 17, v_u_1.AwakenMedalWins <= v303 and v_u_4.green or v_u_4.gold)
				v_u_6(v_u_299, "MedalHint", "+1 CREDIT PER RAID WIN / ANY BOSS", 16, 316, 398, 30, 15, v_u_4.silver, Enum.TextXAlignment.Center)
				if not v_u_1.Heroes[v_u_300].limited then
					v_u_7(v_u_299, "CraftMythicHunter", "CRAFT HUNTER", 16, 358, 398, 42, function()
						-- upvalues: (copy) p_u_273, (copy) v_u_300, (ref) v_u_3, (copy) v_u_299
						p_u_273:Request("CraftHero", {
							["key"] = v_u_300
						}, v_u_3.WhileVisible(p_u_273, v_u_299, function()
							-- upvalues: (ref) p_u_273
							p_u_273:Smith("mythic")
						end))
					end, v_u_276.mythicTokens >= 10 and v_u_4.green or v_u_4.line, 21)
				end
				if v_u_302 and (v_u_302.awake or (v_u_276.medals[v_u_300] or 0) > 0) then
					v_u_7(v_u_299, "MedalToHunter", v_u_302.awake and "ALREADY AWAKENED" or "VIEW HUNTER / AWAKEN", 16, 410, 398, 42, function()
						-- upvalues: (copy) p_u_273, (copy) v_u_300
						p_u_273:Hero(v_u_300, false)
					end, v_u_4.green, 18)
				else
					v_u_7(v_u_299, "CraftMythicMedal", v_u_302 and "CRAFT AWAKENING MEDAL" or "REQUIRES THIS HUNTER", 16, 410, 398, 42, function()
						-- upvalues: (copy) v_u_302, (copy) p_u_273, (ref) v_u_1, (copy) v_u_300, (copy) v_u_301
						if v_u_302 then
							if p_u_273.p.ore < v_u_1.AwakenMedalOre then
								p_u_273:Toast("NEED " .. v_u_1.AwakenMedalOre .. " ORE", true)
								return
							elseif v_u_1.MedalCredits(p_u_273.p) < v_u_1.AwakenMedalWins then
								p_u_273:Toast("NEED " .. v_u_1.AwakenMedalWins .. " RAID CREDITS", true)
							else
								local v_u_305 = p_u_273.smithBackGear
								local function v306() -- name: back
									-- upvalues: (ref) p_u_273, (ref) v_u_300, (copy) v_u_305
									p_u_273:Smith("mythic", v_u_300, v_u_305)
								end
								p_u_273:Confirm("CRAFT " .. v_u_301.name .. " MEDAL?\n" .. v_u_1.MedalCostText(), function()
									-- upvalues: (ref) p_u_273, (ref) v_u_300, (copy) v_u_305
									p_u_273:Request("CraftMedal", {
										["key"] = v_u_300
									}, function()
										-- upvalues: (ref) v_u_305, (ref) v_u_300, (ref) p_u_273
										if v_u_305 and v_u_305.medalKey == v_u_300 then
											p_u_273:Hero(v_u_300, false)
										else
											p_u_273:Smith("mythic", v_u_300, v_u_305)
										end
									end, function(p307)
										-- upvalues: (ref) p_u_273, (ref) v_u_300, (ref) v_u_305
										p_u_273:Smith("mythic", v_u_300, v_u_305)
										p_u_273:Toast(p307, true)
									end)
								end, v306, "CRAFT")
							end
						else
							p_u_273:Toast("RECRUIT THIS HUNTER FIRST", true)
							return
						end
					end, v_u_302 and (v304 and v_u_4.orange) or v_u_4.line, 18)
				end
			else
				v_u_6(v_u_299, "PickMythic", "PICK A MYTHIC TO CRAFT", 20, 30, 390, 60, 23, v_u_4.muted, Enum.TextXAlignment.Center)
				return
			end
		else
			return
		end
	end
end
return v5
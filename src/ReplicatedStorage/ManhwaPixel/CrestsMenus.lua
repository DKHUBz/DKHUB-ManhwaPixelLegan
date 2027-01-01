-- Path : ReplicatedStorage.ManhwaPixel.CrestsMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.ThaiLocalization)
local v_u_4 = require(script.Parent.MenuKit)
local v_u_5 = v_u_2.C
local v6 = {}
local v_u_7 = v_u_4.Text
local v_u_8 = v_u_4.Button
local v_u_9 = v_u_4.Panel
local v_u_10 = Enum.TextXAlignment.Center
local v_u_11 = {
	"COMMON",
	"EPIC",
	"LEGENDARY",
	"MYTHIC",
	"SECRET"
}
local v_u_12 = {
	v_u_5.silver,
	Color3.fromHex("#d795ff"),
	v_u_5.gold,
	Color3.fromHex("#ff6789"),
	Color3.fromHex("#adfbff")
}
local function v_u_14(p13) -- name: crestEdge
	-- upvalues: (copy) v_u_1, (copy) v_u_12, (copy) v_u_5
	if p13 and (p13.r == 4 or p13.r == 5) then
		return Color3.fromHex(v_u_1.GearRarity[p13.r].color)
	else
		return p13 and v_u_12[p13.r] or v_u_5.muted
	end
end
local v_u_15 = {
	"",
	"EPIC OR BETTER",
	"LEGENDARY OR BETTER",
	"MYTHIC OR BETTER",
	"SECRET"
}
local function v_u_83(p_u_16, p_u_17, p_u_18, p_u_19) -- name: untilPanel
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_7, (copy) v_u_5, (copy) v_u_10, (copy) v_u_2, (copy) v_u_11, (copy) v_u_8, (copy) v_u_15, (copy) v_u_12
	local v_u_20 = p_u_19 == v_u_1.CrestAutoLimit
	if p_u_19 and (p_u_19 ~= 10 and not v_u_20) then
		p_u_16:Crests(p_u_18)
		return
	elseif v_u_20 and not v_u_1.HasPass(p_u_16.p, "instantcrest") then
		p_u_16:Toast("INSTANT CREST ROLL PASS REQUIRED", true)
		p_u_16:Crests(p_u_18)
	else
		local v21 = p_u_16.crestTarget or (p_u_19 and 4 or 2)
		local v_u_22 = math.clamp(v21, 2, 5)
		local v_u_23
		if p_u_19 then
			local v24 = p_u_16.p.crestTokens
			v_u_23 = math.min(p_u_19, v24)
		else
			v_u_23 = p_u_19
		end
		local v_u_25 = p_u_19 and ("AUTO x" .. p_u_19 or "ROLL UNTIL") or "ROLL UNTIL"
		local v_u_26 = v_u_4.Frame(p_u_17, "UntilPicker", 0, 100, 420, 430)
		v_u_7(v_u_26, "UntilTitle", v_u_25, 12, 0, 396, 42, 25, v_u_5.gold, v_u_10)
		v_u_7(v_u_26, "UntilHint", "CHOOSE A MINIMUM RARITY", 12, 44, 396, 30, 16, v_u_5.silver, v_u_10)
		local v_u_27 = {}
		local function v_u_31(p28) -- name: choose
			-- upvalues: (ref) v_u_22, (copy) p_u_16, (copy) v_u_27, (ref) v_u_2, (ref) v_u_5, (ref) v_u_11
			v_u_22 = p28
			p_u_16.crestTarget = p28
			for v29, v30 in pairs(v_u_27) do
				v_u_2.PaintButton(v30, v29 == p28 and v_u_5.blue or v_u_5.line)
				v30.TextColor3 = v29 == p28 and v_u_5.gold or v_u_5.silver
				v30.Text = (v29 == p28 and "[X] " or "[ ] ") .. v_u_11[v29]
			end
		end
		local function v33() -- name: back
			-- upvalues: (copy) p_u_16, (copy) p_u_18, (copy) p_u_17
			local v32 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
			if v32 then
				v32 = p_u_17:IsDescendantOf(p_u_16.overlay)
			end
			if v32 then
				p_u_16:Crests(p_u_18)
			end
		end
		for v_u_34 = 2, 5 do
			local v35 = v_u_34 - 2
			local v36 = v_u_8
			local v37 = "UntilTier" .. v_u_34
			local v38 = v35 % 2 * 198 + 16
			local v39 = v35 / 2
			v_u_27[v_u_34] = v36(v_u_26, v37, " ", v38, math.floor(v39) * 66 + 84, 190, 60, function()
				-- upvalues: (copy) v_u_31, (copy) v_u_34
				v_u_31(v_u_34)
			end, v_u_5.line, 17)
		end
		v_u_31(v_u_22)
		v_u_7(v_u_26, "UntilCost", p_u_19 and ("UP TO " .. v_u_23 .. " TOKENS" or "1 TOKEN PER ROLL") or "1 TOKEN PER ROLL", 12, 218, 396, 32, 19, v_u_5.gold, v_u_10)
		v_u_7(v_u_26, "UntilRules", v_u_20 and "1 TOKEN PER ROLL. STOPS AT TARGET. STOP FINISHES THE CURRENT SET OF UP TO 10." or (p_u_19 and "1 TOKEN PER ROLL. STOP AT TARGET OR LIMIT. KEEP YOUR OLD CREST UNTIL YOU CHOOSE." or "SKIPS LOWER TIERS AND KEEPS YOUR CURRENT CREST. STOPS AT THE TARGET OR WHEN TOKENS RUN OUT."), 20, 252, 380, 80, 15, v_u_5.muted, v_u_10)
		v_u_8(v_u_26, "UntilBack", "BACK", 16, 350, 146, 65, v33, v_u_5.line, 19)
		local v_u_40 = false
		v_u_8(v_u_26, "UntilStart", "START", 172, 350, 232, 65, function() -- name: start
			-- upvalues: (ref) v_u_40, (copy) p_u_16, (copy) p_u_18, (copy) p_u_17, (copy) v_u_23, (copy) v_u_20, (ref) v_u_1, (copy) v_u_26, (ref) v_u_22, (copy) p_u_19, (ref) v_u_4, (ref) v_u_7, (copy) v_u_25, (ref) v_u_5, (ref) v_u_10, (ref) v_u_15, (ref) v_u_12, (ref) v_u_8, (ref) v_u_2
			if not v_u_40 then
				local v41 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
				if v41 then
					v41 = p_u_17:IsDescendantOf(p_u_16.overlay)
				end
				if v41 and not p_u_16.busy then
					if p_u_16.p.crestPending then
						local v42 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
						if v42 then
							v42 = p_u_17:IsDescendantOf(p_u_16.overlay)
						end
						if v42 then
							p_u_16:Crests(p_u_18)
						end
						return
					elseif p_u_16.p.crestTokens < 1 or v_u_23 == 0 then
						p_u_16:Toast("NO CREST TOKENS", true)
						return
					elseif v_u_20 and not v_u_1.HasPass(p_u_16.p, "instantcrest") then
						p_u_16:Toast("INSTANT CREST ROLL PASS REQUIRED", true)
						local v43 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
						if v43 then
							v43 = p_u_17:IsDescendantOf(p_u_16.overlay)
						end
						if v43 then
							p_u_16:Crests(p_u_18)
						end
					else
						v_u_40 = true
						v_u_26.Visible = false
						local v_u_44 = v_u_22
						local v_u_45 = p_u_19
						if v_u_45 then
							local v46 = v_u_23
							local v47 = p_u_16.p.crestTokens
							v_u_45 = math.min(v46, v47)
						end
						local v_u_48 = string.rep("1", v_u_44 - 1) .. string.rep("0", 5 - v_u_44)
						local v_u_49 = false
						local v_u_50 = false
						local v_u_51 = 0
						local v52 = v_u_4.Frame(p_u_17, "UntilRun", 0, 100, 420, 430)
						v_u_7(v52, "RollingTitle", v_u_25, 12, 0, 396, 30, 18, v_u_5.silver, v_u_10)
						v_u_7(v52, "UntilGoal", v_u_15[v_u_44], 10, 31, 400, 42, 23, v_u_12[v_u_44], v_u_10)
						local v_u_53 = v_u_4.Frame(v52, "LastRollIcon", 146, 80, 128, 128)
						local v_u_54 = v_u_7(v52, "LastRoll", "ROLLING...", 12, 214, 396, 40, 21, v_u_5.silver, v_u_10)
						local v_u_55 = v_u_7(v52, "RollCount", "ROLLS  0", 12, 258, 396, 38, 19, v_u_5.cyan, v_u_10)
						local v_u_56 = v_u_7(v52, "RollState", "", 12, 300, 396, 42, 15, v_u_5.muted, v_u_10)
						local v_u_57 = nil
						v_u_57 = v_u_8(v52, "UntilStop", "STOP", 16, 350, 388, 65, function()
							-- upvalues: (ref) v_u_49, (ref) p_u_16, (ref) p_u_18, (ref) p_u_17, (ref) v_u_50, (ref) v_u_57
							if not v_u_49 then
								local v58 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
								if v58 then
									v58 = p_u_17:IsDescendantOf(p_u_16.overlay)
								end
								if v58 then
									v_u_49 = true
									if v_u_50 then
										v_u_57.Text = "STOPPING..."
									else
										local v59 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
										if v59 then
											v59 = p_u_17:IsDescendantOf(p_u_16.overlay)
										end
										if v59 then
											p_u_16:Crests(p_u_18)
										end
									end
								end
							end
						end, v_u_5.red, 21)
						local function v_u_63(p60) -- name: fail
							-- upvalues: (ref) p_u_16, (ref) p_u_18, (ref) p_u_17, (ref) v_u_49
							local v61 = p_u_16.modalPage == "crests" and p_u_16.crestSelected == p_u_18 and p_u_16.overlay
							if v61 then
								v61 = p_u_17:IsDescendantOf(p_u_16.overlay)
							end
							if v61 then
								v_u_49 = true
								p_u_16:Toast(p60, true)
								local v62 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
								if v62 then
									v62 = p_u_17:IsDescendantOf(p_u_16.overlay)
								end
								if v62 then
									p_u_16:Crests(p_u_18)
								end
							end
						end
						local function v_u_82() -- name: roll
							-- upvalues: (ref) v_u_49, (ref) v_u_50, (ref) p_u_16, (ref) p_u_18, (ref) p_u_17, (copy) v_u_45, (ref) v_u_51, (copy) v_u_82, (copy) v_u_48, (ref) v_u_20, (ref) v_u_1, (ref) v_u_2, (copy) v_u_55, (copy) v_u_44, (copy) v_u_53, (copy) v_u_54, (ref) v_u_12, (ref) v_u_5, (copy) v_u_56, (ref) v_u_57, (copy) v_u_63
							if not (v_u_49 or v_u_50) then
								local v64 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
								if v64 then
									v64 = p_u_17:IsDescendantOf(p_u_16.overlay)
								end
								if v64 then
									if p_u_16.p.crestPending or v_u_45 and v_u_45 <= v_u_51 then
										local v65 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
										if v65 then
											v65 = p_u_17:IsDescendantOf(p_u_16.overlay)
										end
										if v65 then
											p_u_16:Crests(p_u_18)
										end
										return
									elseif p_u_16.p.crestTokens < 1 then
										local v66 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
										if v66 then
											v66 = p_u_17:IsDescendantOf(p_u_16.overlay)
										end
										if v66 then
											v_u_49 = true
											p_u_16:Toast("NO CREST TOKENS", true)
											local v67 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
											if v67 then
												v67 = p_u_17:IsDescendantOf(p_u_16.overlay)
											end
											if v67 then
												p_u_16:Crests(p_u_18)
											end
										end
									elseif p_u_16.busy then
										task.delay(0.3, v_u_82)
									else
										v_u_50 = true
										local v_u_68 = p_u_16
										local v_u_69 = p_u_17
										local v_u_70 = {
											["key"] = p_u_18,
											["skip"] = v_u_48,
											["autoBudget"] = v_u_20 and v_u_45 - v_u_51 or nil
										}
										local function v_u_78(p71)
											-- upvalues: (ref) v_u_50, (ref) p_u_16, (ref) p_u_18, (ref) p_u_17, (ref) v_u_1, (ref) v_u_49, (ref) v_u_51, (ref) v_u_2, (ref) v_u_55, (ref) v_u_45, (ref) v_u_44, (ref) v_u_53, (ref) v_u_54, (ref) v_u_12, (ref) v_u_5, (ref) v_u_56, (ref) v_u_57, (ref) v_u_82
											v_u_50 = false
											local v72 = p_u_16.modalPage == "crests" and p_u_16.crestSelected == p_u_18 and p_u_16.overlay
											if v72 then
												v72 = p_u_17:IsDescendantOf(p_u_16.overlay)
											end
											if v72 then
												local v73
												if p71 then
													v73 = v_u_1.CrestById[p71.crest]
												else
													v73 = p71
												end
												if v73 then
													v_u_51 = v_u_51 + (p71.count or 1)
													p_u_17.CrestTokens.Text = "x " .. v_u_2.Integer(p_u_16.p.crestTokens)
													p_u_17.CrestPity.Text = "SECRET PITY " .. v_u_2.Integer(p_u_16.p.crestPity) .. " / 10,000"
													v_u_55.Text = v_u_45 and "ROLLS  " .. v_u_51 .. " / " .. v_u_45 or "ROLLS  " .. v_u_51
													if v_u_49 or (not p71.skipped or (v_u_44 <= v73.r or p_u_16.p.crestPending)) then
														local v74 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
														if v74 then
															v74 = p_u_17:IsDescendantOf(p_u_16.overlay)
														end
														if v74 then
															p_u_16:Crests(p_u_18)
														end
														return
													else
														v_u_53:ClearAllChildren()
														local v75 = v_u_53
														if v73 then
															v_u_2.CrestIcon(v75, v73, 0, 0, 128)
														else
															v_u_2.Icon(v75, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 12.8, 12.8, 102.4).ImageTransparency = 0.48
														end
														v_u_54.Text = v73.name
														v_u_54.TextColor3 = v73 and v_u_12[v73.r] or v_u_5.muted
														if p_u_16.p.crestTokens < 1 or v_u_45 and v_u_45 <= v_u_51 then
															v_u_56.Text = p_u_16.p.crestTokens < 1 and "OUT OF TOKENS" or "LIMIT REACHED / KEPT OLD CREST"
															v_u_56.TextColor3 = v_u_5.gold
															v_u_57.Text = "BACK"
														else
															v_u_56.Text = "SKIPPED  /  KEPT OLD CREST"
															task.delay(0.55, v_u_82)
														end
													end
												else
													local v76 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
													if v76 then
														v76 = p_u_17:IsDescendantOf(p_u_16.overlay)
													end
													if v76 then
														v_u_49 = true
														p_u_16:Toast("REQUEST FAILED", true)
														local v77 = p_u_16.modalPage == "crests" and (p_u_16.crestSelected == p_u_18 and p_u_16.overlay)
														if v77 then
															v77 = p_u_17:IsDescendantOf(p_u_16.overlay)
														end
														if v77 then
															p_u_16:Crests(p_u_18)
														end
													end
												end
											else
												return
											end
										end
										local v_u_79 = "CrestRoll"
										v_u_68:Request("CrestRoll", v_u_70, function(p80)
											-- upvalues: (copy) v_u_68, (copy) v_u_79, (ref) v_u_1, (copy) v_u_69, (copy) v_u_78, (copy) v_u_70
											if v_u_68.modalPage == "crests" and v_u_68.refreshCrests then
												if v_u_68.overlay and v_u_68.gui then
													local v81
													if v_u_79 == "CrestRoll" then
														if p80 then
															v81 = v_u_1.CrestById[p80.crest]
														else
															v81 = p80
														end
													else
														v81 = false
													end
													if v_u_69:IsDescendantOf(v_u_68.overlay) then
														v_u_78(p80)
													else
														v_u_68.refreshCrests(v_u_68.crestSelected)
													end
													if v81 and (v81.r == 5 and (v_u_68.modalPage == "crests" and v_u_68.overlay)) then
														require(script.Parent.SecretCrestReveal).Show(v_u_68, v81, v_u_70.key)
													end
												end
											else
												return
											end
										end, v_u_63)
									end
								end
							end
						end
						v_u_82()
					end
				end
			end
		end, v_u_5.green, 19)
	end
end
function v6.Attach(p84) -- name: Attach
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_7, (copy) v_u_5, (copy) v_u_9, (copy) v_u_1, (copy) v_u_3, (copy) v_u_10, (copy) v_u_8, (copy) v_u_12, (copy) v_u_83, (copy) v_u_11, (copy) v_u_14
	function p84.Crests(p_u_85, p86, p87, p88) -- name: Crests
		-- upvalues: (ref) v_u_4, (ref) v_u_2, (ref) v_u_7, (ref) v_u_5, (ref) v_u_9, (ref) v_u_1, (ref) v_u_3, (ref) v_u_10, (ref) v_u_8, (ref) v_u_12, (ref) v_u_83, (ref) v_u_11
		if p_u_85.modalPage ~= "crests" and p_u_85.modalPage ~= "crest_index" then
			p_u_85.crestBack = p88 or ((p_u_85.modalPage == "inventory" and true or p_u_85.modalPage == "inventory_mobile") and (function()
				-- upvalues: (copy) p_u_85
				p_u_85:Inventory()
			end or function()
				-- upvalues: (copy) p_u_85
				p_u_85:More()
			end) or function()
				-- upvalues: (copy) p_u_85
				p_u_85:More()
			end)
		end
		if p_u_85.modalPage == "crests" and p_u_85.refreshCrests then
			p_u_85.refreshCrests(p86, p87)
			return
		else
			local v89 = p_u_85.modalPage == "crest_index"
			local v_u_90 = v89 and (p_u_85.crestTop or 0) or 0
			local v91 = p_u_85.p
			local v92 = p86 or (v89 and p_u_85.crestSelected or v91.crestPending and v91.crestPending.key or (p_u_85.crestSelected or v91.bondFocus))
			local v93 = v_u_4.Page(p_u_85, "CRESTS", 1040, 640, p_u_85.crestBack)
			p_u_85.modalPage = "crests"
			local v_u_94 = v_u_2.MenuSteps(p_u_85)
			if v_u_94() then
				local v_u_95 = p_u_85.gui:GetAttribute("ThaiText")
				if v_u_95 then
					v_u_95 = p_u_85.gui.AbsoluteSize.Y < 550
				end
				local v_u_96 = v_u_7(v93, "CrestHeader", "", 34, v_u_95 and 42 or 46, 540, v_u_95 and 25 or 18, v_u_95 and 19 or 14, v_u_5.muted)
				local v_u_97 = v_u_2.Input(v93, "SEARCH...", 24, 68, 190, 38)
				v_u_97.Name = "CrestSearch"
				v_u_97.Text = p_u_85.crestQuery or ""
				v_u_97.TextSize = 15
				local v_u_98 = p_u_85.crestFilter or "all"
				local v99 = v_u_9(v93, "CrestRosterWell", 24, 110, 560, 496)
				local v_u_100 = v_u_2.Scroll(v99, 4, 4, 552, 488, 488)
				v_u_100.Name = "CrestRoster"
				v_u_100.ScrollingDirection = Enum.ScrollingDirection.Y
				local v_u_101 = v_u_9(v93, "CrestSide", 596, 44, 420, 562)
				local v_u_102 = {}
				local function v_u_139(p103) -- name: refreshGrid
					-- upvalues: (copy) p_u_85, (copy) v_u_97, (ref) v_u_1, (ref) v_u_98, (ref) v_u_3, (copy) v_u_102, (copy) v_u_96, (copy) v_u_100, (ref) v_u_7, (ref) v_u_5, (ref) v_u_10, (ref) v_u_2, (ref) v_u_8, (copy) v_u_95, (ref) v_u_4, (ref) v_u_12
					local v_u_104 = p_u_85.p
					local v105 = v_u_97.Text:lower()
					p_u_85.crestQuery = v_u_97.Text
					local v106 = 0
					local v_u_107 = {}
					local v108 = {}
					local v109 = 0
					local v110 = 0
					for _, v111 in ipairs(v_u_1.HeroOrder) do
						local v112 = v_u_104.heroes[v111]
						local v113 = v_u_1.Heroes[v111]
						if not (v112 and v_u_1.IsHeroEnabled(v111)) then
							continue
						end
						v106 = v106 + 1
						if v112.crest ~= "" then
							v110 = v110 + 1
						end
						local v114 = table.find(v_u_104.teams[v_u_104.teamSlot], v111)
						if v_u_98 ~= "all" and (v_u_98 ~= "team" or not v114) and (v_u_98 ~= "none" or v112.crest ~= "") or not v_u_3.Matches(v113.name, v105) then
							continue
						end
						v109 = v109 + 1
						v_u_107[v109] = v111
						v108[v111] = v109
					end
					for v115, v116 in pairs(v_u_102) do
						local v117 = v108[v115]
						if v117 then
							if v116.index == v117 then
								continue
							end
							v116.shell.Visible = false
						else
							v116.shell:Destroy()
							v_u_102[v115] = nil
						end
					end
					v_u_96.Text = "TAP A HUNTER TO ROLL ITS CREST    " .. v110 .. " / " .. v106 .. " WEAR ONE"
					local v118 = v_u_100:FindFirstChild("EmptyCrestSearch")
					if v109 == 0 and not v118 then
						v_u_7(v_u_100, "EmptyCrestSearch", "NO MATCHING HUNTERS", 15, 70, 510, 60, 21, v_u_5.muted, v_u_10)
					elseif v109 > 0 and v118 then
						v118:Destroy()
					end
					local v119 = v_u_100
					local v120 = UDim2.fromOffset
					local v121 = v109 / 4
					local v122 = math.ceil(v121) * 168
					v119.CanvasSize = v120(0, (math.max(488, v122)))
					if p103 then
						v_u_100.CanvasPosition = Vector2.zero
					end
					local v123 = next(v_u_102) == nil
					v_u_2.MountRows(v_u_100, v109, 4, 168, function(p124)
						-- upvalues: (copy) v_u_107, (copy) v_u_104, (ref) v_u_1, (ref) v_u_102, (ref) v_u_8, (ref) v_u_100, (ref) p_u_85, (ref) v_u_5, (ref) v_u_2, (ref) v_u_7, (ref) v_u_95, (ref) v_u_10, (ref) v_u_4, (ref) v_u_12
						local v_u_125 = v_u_107[p124]
						local v126 = v_u_104.heroes[v_u_125]
						local v127 = v_u_1.Heroes[v_u_125]
						local v128 = (p124 - 1) % 4 * 134
						local v129 = (p124 - 1) / 4
						local v130 = math.floor(v129) * 168
						local v131 = v_u_102[v_u_125]
						local v132 = v_u_1.HunterLook(v_u_104, v_u_125)
						if v131 and (v131.grade ~= v126.grade or (v131.awake ~= v126.awake or v131.look ~= v132)) then
							v131.shell:Destroy()
							v_u_102[v_u_125] = nil
							v131 = nil
						end
						if not v131 then
							local v133, v134 = v_u_8(v_u_100, "CrestHunter_" .. v_u_125, "", v128, v130, 126, 160, function()
								-- upvalues: (ref) p_u_85, (ref) v_u_100, (copy) v_u_125
								if p_u_85.modalPage == "crests" and (v_u_100:IsDescendantOf(p_u_85.overlay) and p_u_85.crestSelected ~= v_u_125) then
									p_u_85:Crests(v_u_125)
								end
							end, v_u_5.line)
							local v135 = v134.Parent.Parent.Parent
							local v136 = v_u_2.Frame(v134, "SelectedHunter", 5, 5, 14, 14, v_u_5.bg)
							v136.Rotation = 45
							v136.ZIndex = v134.ZIndex + 12
							v_u_2.Frame(v136, "White", 2, 2, 10, 10, v_u_5.silver)
							v_u_2.HunterTile(v134, "Portrait", v_u_125, v126, 10, 4, 94, 0.7, v132)
							v_u_7(v134, "HunterName", v127.name, 2, v_u_95 and 97 or 101, 110, 32, v_u_95 and 18 or 14, v_u_5.silver, v_u_10)
							v133.ZIndex = v134.ZIndex + 20
							v131 = {
								["shell"] = v135,
								["grade"] = v126.grade,
								["awake"] = v126.awake,
								["look"] = v132,
								["mark"] = v136,
								["art"] = v_u_4.Frame(v134, "Badge", 78, 2, 37, 37),
								["caption"] = v_u_7(v134, "HunterCrest", "", 2, v_u_95 and 128 or 132, 110, v_u_95 and 25 or 18, v_u_95 and 17 or 10, v_u_5.muted, v_u_10)
							}
							v_u_102[v_u_125] = v131
						end
						v131.index = p124
						v131.shell.Position = UDim2.fromOffset(v128, v130 + 4)
						v131.shell.Visible = true
						v131.shell.Edge.BackgroundColor3 = v_u_5.panel:Lerp(v_u_5.bg, 0.23)
						if v131.mark then
							v131.mark.Visible = p_u_85.crestSelected == v_u_125
						end
						if v131.crest ~= v126.crest then
							v131.crest = v126.crest
							v131.art:ClearAllChildren()
							local v137 = v_u_1.CrestById[v126.crest]
							if v137 then
								local v138 = v131.art
								if v137 then
									v_u_2.CrestIcon(v138, v137, 0, 0, 37)
								else
									v_u_2.Icon(v138, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 3.7, 3.7, 29.6).ImageTransparency = 0.48
								end
							end
							v131.caption.Text = v137 and (v137.name or "NO CREST") or "NO CREST"
							v131.caption.TextColor3 = v137 and v_u_12[v137.r] or v_u_5.muted
						end
					end, v123 and "nextFrame" or false, nil, v123 and 1 or nil)
				end
				v_u_97:GetPropertyChangedSignal("Text"):Connect(function()
					-- upvalues: (copy) v_u_139
					v_u_139(true)
				end)
				local v_u_140 = v_u_98
				local v_u_141 = {}
				for v142, v143 in ipairs({
					{ "all", "ALL", 80 },
					{ "team", "EQUIPPED TEAM", 150 },
					{ "none", "NO CREST", 116 }
				}) do
					local v_u_144 = v143[1]
					v_u_141[v_u_144] = v_u_8(v93, "CrestFilter_" .. v_u_144, v143[2], ({ 222, 308, 464 })[v142], 68, v143[3], 38, function()
						-- upvalues: (ref) v_u_140, (copy) v_u_144, (copy) p_u_85, (copy) v_u_141, (ref) v_u_2, (ref) v_u_5, (copy) v_u_139
						if v_u_140 ~= v_u_144 then
							v_u_140 = v_u_144
							p_u_85.crestFilter = v_u_144
							for v145, v146 in pairs(v_u_141) do
								v_u_2.PaintButton(v146, v145 == v_u_144 and v_u_5.gold or v_u_5.line)
							end
							v_u_139(true)
						end
					end, v_u_140 == v_u_144 and v_u_5.gold or v_u_5.line, 13)
				end
				if v_u_94() then
					local function v277(p147, p148, p149) -- name: show
						-- upvalues: (copy) p_u_85, (ref) v_u_1, (copy) v_u_139, (copy) v_u_90, (copy) v_u_100, (copy) v_u_101, (ref) v_u_4, (ref) v_u_2, (ref) v_u_7, (ref) v_u_5, (copy) v_u_95, (ref) v_u_8, (ref) v_u_10, (ref) v_u_12, (ref) v_u_83, (ref) v_u_11, (copy) v_u_94
						local v_u_150 = p_u_85.p
						local v_u_151 = p147 or p_u_85.crestSelected
						if not (v_u_150.heroes[v_u_151] and v_u_1.IsHeroEnabled(v_u_151)) then
							v_u_151 = v_u_150.teams[v_u_150.teamSlot][1]
							if not (v_u_150.heroes[v_u_151] and v_u_1.IsHeroEnabled(v_u_151)) then
								v_u_151 = nil
								for _, v152 in ipairs(v_u_1.HeroOrder) do
									if not (v_u_150.heroes[v152] and v_u_1.IsHeroEnabled(v152)) then
										continue
									end
									v_u_151 = v152
								end
							end
						end
						p_u_85.crestSelected = v_u_151
						v_u_139(false)
						if p149 and (v_u_90 and v_u_90 > 0) then
							v_u_100.CanvasPosition = Vector2.new(0, v_u_90)
						end
						v_u_101:ClearAllChildren()
						local v_u_153 = v_u_4.Frame(v_u_101, "CrestDetail", 0, 0, 420, 562)
						v_u_2.Icon(v_u_153, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 12, 6, 61)
						v_u_7(v_u_153, "CrestTokens", "x " .. v_u_2.Integer(v_u_150.crestTokens), 76, 10, 136, 32, 24, v_u_5.gold)
						v_u_7(v_u_153, "TokenCaption", "CREST TOKENS", 78, v_u_95 and 42 or 46, 136, v_u_95 and 25 or 18, v_u_95 and 18 or 11, v_u_5.muted)
						v_u_8(v_u_153, "AllCrests", "ALL CRESTS", 224, 12, 180, 50, function()
							-- upvalues: (ref) p_u_85
							p_u_85:CrestIndex()
						end, v_u_5.blue, 18)
						if v_u_151 and v_u_150.heroes[v_u_151] then
							local v154 = v_u_150.heroes[v_u_151]
							local v155 = v_u_1.CrestById[v154.crest]
							local v156 = v_u_2.RarityBand
							local v157 = v_u_101.Parent.Parent.Parent
							local v158 = v155 and (v155.r or 0) or 0
							local v159
							if v155 == nil then
								v159 = false
							else
								v159 = v155.r >= 4
							end
							v156(v157, v158, v159)
							local v_u_160 = v_u_150.crestPending
							v_u_7(v_u_153, "CrestPity", "SECRET PITY " .. v_u_2.Integer(v_u_150.crestPity) .. " / 10,000", 16, 532, 388, 24, 16, v_u_5.gold, v_u_10)
							if v_u_160 then
								local v161 = v_u_1.Heroes[v_u_160.key]
								local v162 = v_u_150.heroes[v_u_160.key]
								local v163 = v_u_1.CrestById[v_u_160.id]
								local function v_u_173(p164) -- name: choose
									-- upvalues: (ref) p_u_85, (copy) v_u_153, (copy) v_u_160, (ref) v_u_151, (ref) v_u_1
									if p_u_85.busy or not (p_u_85.overlay and v_u_153:IsDescendantOf(p_u_85.overlay)) then
										return
									else
										local v165 = p_u_85.p.crestPending
										if v165 and (v165.key == v_u_160.key and v165.id == v_u_160.id) then
											local v_u_166 = p_u_85
											local v_u_167 = v_u_153
											local v_u_168 = {
												["take"] = p164
											}
											local function v_u_169()
												-- upvalues: (ref) p_u_85, (ref) v_u_151
												p_u_85:Crests(v_u_151)
											end
											local v_u_170 = "CrestChoice"
											v_u_166:Request("CrestChoice", v_u_168, function(p171)
												-- upvalues: (copy) v_u_166, (copy) v_u_170, (ref) v_u_1, (copy) v_u_167, (copy) v_u_169, (copy) v_u_168
												if v_u_166.modalPage == "crests" and v_u_166.refreshCrests then
													if v_u_166.overlay and v_u_166.gui then
														local v172
														if v_u_170 == "CrestRoll" then
															if p171 then
																v172 = v_u_1.CrestById[p171.crest]
															else
																v172 = p171
															end
														else
															v172 = false
														end
														if v_u_167:IsDescendantOf(v_u_166.overlay) then
															v_u_169(p171)
														else
															v_u_166.refreshCrests(v_u_166.crestSelected)
														end
														if v172 and (v172.r == 5 and (v_u_166.modalPage == "crests" and v_u_166.overlay)) then
															require(script.Parent.SecretCrestReveal).Show(v_u_166, v172, v_u_168.key)
														end
													end
												else
													return
												end
											end, nil)
										else
											p_u_85:Crests(v_u_151)
										end
									end
								end
								v_u_7(v_u_153, "PendingTitle", "CHOOSE A CREST", 12, 69, 174, 28, 16, v_u_5.gold, v_u_10)
								require(script.Parent.LootNotices).Bind(p_u_85, v_u_153:FindFirstChild("PendingTitle"), "crestChoice", 18, -6, 3)
								v_u_7(v_u_153, "PendingOwner", v161 and (v161.name or "UNKNOWN HUNTER") or "UNKNOWN HUNTER", 188, 69, 220, 28, 19, v_u_5.silver, v_u_10)
								local function v180(p174, p175, p_u_176) -- name: option
									-- upvalues: (copy) v_u_153, (ref) v_u_2, (ref) v_u_1, (ref) v_u_7, (ref) v_u_12, (ref) v_u_5, (ref) v_u_10, (ref) v_u_8, (copy) v_u_173
									local v177 = p_u_176 and "Pending" or "Current"
									if p175 then
										local v178 = v_u_153
										local v179 = p174 + 8
										if p175 then
											v_u_2.CrestIcon(v178, p175, 12, v179, 52)
										else
											v_u_2.Icon(v178, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 17.2, v179 + 5.2, 41.6).ImageTransparency = 0.48
										end
									end
									v_u_7(v_u_153, v177 .. "CrestName", p175 and (p175.name or "NO CREST YET") or "NO CREST YET", 63, p174, 218, 24, 18, p175 and v_u_12[p175.r] or v_u_5.muted, v_u_10)
									v_u_7(v_u_153, v177 .. "CrestStats", p175 and v_u_2.CrestStats(p175.stats) or "", 62, p174 + 24, 218, 48, 16, v_u_5.silver, v_u_10)
									v_u_8(v_u_153, p_u_176 and "TakeCrest" or "KeepCrest", p_u_176 and "TAKE NEW" or "KEEP OLD", 284, p174 + 4, 122, 64, function()
										-- upvalues: (ref) v_u_173, (copy) p_u_176
										v_u_173(p_u_176)
									end, p_u_176 and v_u_5.green or v_u_5.blue, 16)
								end
								local v181 = 99
								v162 = v162
								local v182
								if v162 then
									v182 = v_u_1.CrestById[v162.crest]
								else
									v182 = v162
								end
								v180(v181, v182, false)
								if v161 and (v162 and (v163 and v_u_1.IsHeroEnabled(v_u_160.key))) then
									v180(176, v163, true)
								else
									v_u_7(v_u_153, "UnavailableRoll", "ROLL UNAVAILABLE / KEEP OLD TO CONTINUE", 16, 177, 388, 68, 16, v_u_5.gold, v_u_10)
								end
							else
								v_u_7(v_u_153, "SelectedCrestHunter", v_u_1.Heroes[v_u_151].name, 16, 70, 388, 28, 20, v_u_5.silver, Enum.TextXAlignment.Center)
								if p148 then
									v_u_83(p_u_85, v_u_153, v_u_151, type(p148) == "number" and p148 and p148 or nil)
									return
								end
								if v155 then
									v_u_2.CrestIcon(v_u_153, v155, 16, 102, 148)
								else
									v_u_2.Icon(v_u_153, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 30.8, 116.8, 118.4).ImageTransparency = 0.48
								end
								v_u_7(v_u_153, "EquippedCrestName", v155 and (v155.name or "NO CREST YET") or "NO CREST YET", 196, 106, 212, 50, 21, v155 and (v155 and v_u_12[v155.r] or v_u_5.muted) or v_u_5.muted)
								v_u_7(v_u_153, "EquippedCrestRarity", v155 and (v_u_11[v155.r] .. " CREST" or "ROLL TO EQUIP YOUR FIRST CREST.") or "ROLL TO EQUIP YOUR FIRST CREST.", 196, 160, 212, 38, 14, v_u_5.muted)
								v_u_7(v_u_153, "EquippedCrestStats", v155 and (v_u_2.CrestStats(v155.stats) or "") or "", 196, 198, 212, 56, 17, v_u_5.green)
							end
							if not p149 or v_u_94() and v_u_153:IsDescendantOf(v_u_101) then
								local v_u_183 = p_u_85.crestSkip or {
									false,
									false,
									false,
									false
								}
								p_u_85.crestSkip = v_u_183
								local v_u_184 = false
								local v_u_185 = 10
								local v_u_186 = false
								local function v_u_188() -- name: rerender
									-- upvalues: (ref) p_u_85, (copy) v_u_153, (ref) v_u_151
									local v187 = p_u_85.modalPage == "crests" and p_u_85.overlay
									if v187 then
										v187 = v_u_153:IsDescendantOf(p_u_85.overlay)
									end
									if v187 then
										p_u_85:Crests(v_u_151)
									end
								end
								local function v_u_203(p189, p190, p191, p192, p193, p194, p195, p_u_196, p197, p198) -- name: rollButton
									-- upvalues: (ref) v_u_95, (ref) v_u_8, (ref) p_u_85, (copy) v_u_153, (copy) v_u_160, (ref) v_u_151, (ref) v_u_5
									if v_u_95 and p193 == 485 then
										p198 = 19
										if p190 == "AutoCrest1000" then
											p191 = p191 == "AUTO x1000" and "\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137\n\195\1511000" or "\224\184\158\224\184\178\224\184\170\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137\n\195\1511000"
										elseif p191:sub(1, 6) == "BEST x" then
											p191 = "\224\184\148\224\184\181\224\184\170\224\184\184\224\184\148\n\195\151" .. p191:sub(7)
										end
									end
									local v199 = v_u_8
									local function v202()
										-- upvalues: (ref) p_u_85, (ref) v_u_153, (ref) v_u_160, (ref) v_u_151, (copy) p_u_196
										local v200 = p_u_85.modalPage == "crests" and p_u_85.overlay
										if v200 then
											v200 = v_u_153:IsDescendantOf(p_u_85.overlay)
										end
										if v200 then
											if v_u_160 or p_u_85.p.crestPending then
												if v_u_160 ~= p_u_85.p.crestPending then
													local v201 = p_u_85.modalPage == "crests" and p_u_85.overlay
													if v201 then
														v201 = v_u_153:IsDescendantOf(p_u_85.overlay)
													end
													if v201 then
														p_u_85:Crests(v_u_151)
													end
												end
												if p_u_85.p.crestPending then
													p_u_85:Toast("CHOOSE A CREST FIRST", true)
												end
											else
												p_u_196()
											end
										else
											return
										end
									end
									if v_u_160 then
										p197 = v_u_5.line or p197
									end
									return v199(p189, p190, p191, p192, p193, p194, p195, v202, p197, p198)
								end
								local v_u_204 = nil
								if v_u_160 then
									v_u_7(v_u_153, "NextRollLabel", "NEXT ROLL", 12, 315, 125, 26, 15, v_u_5.muted, v_u_10)
									v_u_7(v_u_153, "SelectedCrestHunter", v_u_1.Heroes[v_u_151].name, 140, 315, 268, 26, 17, v_u_5.cyan, v_u_10)
								else
									v_u_204 = v_u_7(v_u_153, "FirstCrestNote", v155 and "KEEP OLD OR EQUIP THE NEW CREST" or "FIRST ACCEPTED CREST EQUIPS AUTOMATICALLY", 12, 317, 396, 24, 13, v_u_5.muted, v_u_10)
								end
								local function v_u_208(p205) -- name: failed
									-- upvalues: (ref) p_u_85, (copy) v_u_153, (ref) v_u_151
									local v206 = p_u_85.modalPage == "crests" and p_u_85.overlay
									if v206 then
										v206 = v_u_153:IsDescendantOf(p_u_85.overlay)
									end
									if v206 then
										p_u_85:Toast(p205, true)
										local v207 = p_u_85.modalPage == "crests" and p_u_85.overlay
										if v207 then
											v207 = v_u_153:IsDescendantOf(p_u_85.overlay)
										end
										if v207 then
											p_u_85:Crests(v_u_151)
										end
									end
								end
								local v_u_209 = nil
								local function v_u_233() -- name: roll
									-- upvalues: (ref) p_u_85, (copy) v_u_153, (ref) v_u_186, (ref) v_u_184, (copy) v_u_233, (ref) v_u_151, (copy) v_u_183, (ref) v_u_185, (ref) v_u_2, (ref) v_u_1, (ref) v_u_204, (ref) v_u_209, (ref) v_u_101, (copy) v_u_208
									local v210 = p_u_85.modalPage == "crests" and p_u_85.overlay
									if v210 then
										v210 = v_u_153:IsDescendantOf(p_u_85.overlay)
									end
									if v210 and not v_u_186 then
										if p_u_85.busy then
											if v_u_184 then
												task.delay(0.3, v_u_233)
											else
												local v211 = p_u_85.modalPage == "crests" and p_u_85.overlay
												if v211 then
													v211 = v_u_153:IsDescendantOf(p_u_85.overlay)
												end
												if v211 then
													p_u_85:Toast("ANOTHER ACTION IS IN PROGRESS", true)
													local v212 = p_u_85.modalPage == "crests" and p_u_85.overlay
													if v212 then
														v212 = v_u_153:IsDescendantOf(p_u_85.overlay)
													end
													if v212 then
														p_u_85:Crests(v_u_151)
													end
												end
											end
										elseif p_u_85.p.crestPending then
											local v213 = p_u_85.modalPage == "crests" and p_u_85.overlay
											if v213 then
												v213 = v_u_153:IsDescendantOf(p_u_85.overlay)
											end
											if v213 then
												p_u_85:Crests(v_u_151)
											end
											return
										elseif p_u_85.p.crestTokens < 1 then
											local v214 = p_u_85.modalPage == "crests" and p_u_85.overlay
											if v214 then
												v214 = v_u_153:IsDescendantOf(p_u_85.overlay)
											end
											if v214 then
												p_u_85:Toast("NO CREST TOKENS", true)
												local v215 = p_u_85.modalPage == "crests" and p_u_85.overlay
												if v215 then
													v215 = v_u_153:IsDescendantOf(p_u_85.overlay)
												end
												if v215 then
													p_u_85:Crests(v_u_151)
												end
											end
										else
											local v_u_216 = p_u_85
											local v_u_217 = v_u_153
											local v_u_218 = {
												["key"] = v_u_151,
												["skip"] = ((("" .. (v_u_183[1] and "1" or "0")) .. (v_u_183[2] and "1" or "0")) .. (v_u_183[3] and "1" or "0")) .. (v_u_183[4] and "1" or "0")
											}
											local function v_u_229(p219)
												-- upvalues: (ref) p_u_85, (ref) v_u_153, (ref) v_u_186, (ref) v_u_151, (ref) v_u_185, (ref) v_u_2, (ref) v_u_1, (ref) v_u_204, (ref) v_u_184, (ref) v_u_209, (ref) v_u_233, (ref) v_u_101
												local v220 = p_u_85.modalPage == "crests" and p_u_85.overlay
												if v220 then
													v220 = v_u_153:IsDescendantOf(p_u_85.overlay)
												end
												if v220 then
													if v_u_186 then
														local v221 = p_u_85.modalPage == "crests" and p_u_85.overlay
														if v221 then
															v221 = v_u_153:IsDescendantOf(p_u_85.overlay)
														end
														if v221 then
															p_u_85:Crests(v_u_151)
														end
													else
														v_u_185 = v_u_185 - 1
														if p219 and p219.skipped then
															v_u_153.CrestTokens.Text = "x " .. v_u_2.Integer(p_u_85.p.crestTokens)
															v_u_153.CrestPity.Text = "SECRET PITY " .. v_u_2.Integer(p_u_85.p.crestPity) .. " / 10,000"
															local v222 = "SKIPPED  " .. v_u_1.CrestById[p219.crest].name .. "  /  KEPT OLD"
															v_u_204.Text = v222
															if v_u_184 and (not v_u_186 and (v_u_185 > 0 and p_u_85.p.crestTokens > 0)) then
																local v223 = v_u_209
																local v224 = v_u_185
																local v225 = p_u_85.p.crestTokens
																v223.Text = "STOP  " .. math.min(v224, v225)
																task.delay(0.55, v_u_233)
																return
															end
															v_u_184 = false
															local v226 = p_u_85.modalPage == "crests" and p_u_85.overlay
															if v226 then
																v226 = v_u_153:IsDescendantOf(p_u_85.overlay)
															end
															if v226 then
																p_u_85:Crests(v_u_151)
															end
															local v227 = v_u_101:FindFirstChild("FirstCrestNote", true)
															if v227 then
																v227.Text = v222
																return
															end
														else
															local v228 = p_u_85.modalPage == "crests" and p_u_85.overlay
															if v228 then
																v228 = v_u_153:IsDescendantOf(p_u_85.overlay)
															end
															if v228 then
																p_u_85:Crests(v_u_151)
															end
														end
													end
												else
													return
												end
											end
											local v_u_230 = "CrestRoll"
											v_u_216:Request("CrestRoll", v_u_218, function(p231)
												-- upvalues: (copy) v_u_216, (copy) v_u_230, (ref) v_u_1, (copy) v_u_217, (copy) v_u_229, (copy) v_u_218
												if v_u_216.modalPage == "crests" and v_u_216.refreshCrests then
													if v_u_216.overlay and v_u_216.gui then
														local v232
														if v_u_230 == "CrestRoll" then
															if p231 then
																v232 = v_u_1.CrestById[p231.crest]
															else
																v232 = p231
															end
														else
															v232 = false
														end
														if v_u_217:IsDescendantOf(v_u_216.overlay) then
															v_u_229(p231)
														else
															v_u_216.refreshCrests(v_u_216.crestSelected)
														end
														if v232 and (v232.r == 5 and (v_u_216.modalPage == "crests" and v_u_216.overlay)) then
															require(script.Parent.SecretCrestReveal).Show(v_u_216, v232, v_u_218.key)
														end
													end
												else
													return
												end
											end, v_u_208)
										end
									else
										return
									end
								end
								v_u_203(v_u_153, "RollCrest", v155 and "REROLL  /  1 TOKEN" or "ROLL  /  1 TOKEN", 16, 257, 196, 56, function()
									-- upvalues: (ref) v_u_184, (ref) p_u_85, (copy) v_u_153, (ref) v_u_185, (copy) v_u_233
									if not (v_u_184 or p_u_85.busy) then
										local v234 = p_u_85.modalPage == "crests" and p_u_85.overlay
										if v234 then
											v234 = v_u_153:IsDescendantOf(p_u_85.overlay)
										end
										if v234 then
											v_u_185 = 1
											v_u_233()
										end
									end
								end, v_u_150.crestTokens > 0 and v_u_5.gold or v_u_5.line, 16)
								v_u_203(v_u_153, "RollUntil", "ROLL UNTIL", 220, 257, 184, 56, function()
									-- upvalues: (ref) v_u_184, (ref) p_u_85, (copy) v_u_153, (ref) v_u_151
									if not (v_u_184 or p_u_85.busy) then
										local v235 = p_u_85.modalPage == "crests" and p_u_85.overlay
										if v235 then
											v235 = v_u_153:IsDescendantOf(p_u_85.overlay)
										end
										if v235 then
											p_u_85:Crests(v_u_151, true)
										end
									end
								end, v_u_5.purple, 18)
								v_u_209 = v_u_203(v_u_153, "AutoCrest", "AUTO x10", 16, 485, 92, 46, function()
									-- upvalues: (ref) v_u_184, (ref) v_u_186, (ref) p_u_85, (copy) v_u_153, (ref) v_u_151, (copy) v_u_183, (ref) v_u_185, (ref) v_u_209, (copy) v_u_233
									if v_u_184 then
										v_u_186 = true
										v_u_184 = false
										local v236 = p_u_85.modalPage == "crests" and p_u_85.overlay
										if v236 then
											v236 = v_u_153:IsDescendantOf(p_u_85.overlay)
										end
										if v236 then
											p_u_85:Crests(v_u_151)
										end
										return
									elseif p_u_85.busy then
										return
									elseif p_u_85.p.crestTokens < 1 then
										p_u_85:Toast("NO CREST TOKENS", true)
										return
									elseif ((("" .. (v_u_183[1] and "1" or "0")) .. (v_u_183[2] and "1" or "0")) .. (v_u_183[3] and "1" or "0")) .. (v_u_183[4] and "1" or "0") == "0000" then
										p_u_85:Crests(v_u_151, 10)
									else
										v_u_184 = true
										v_u_153:SetAttribute("AutoRunning", true)
										local v237 = p_u_85.p.crestTokens
										v_u_185 = math.min(10, v237)
										v_u_209.Text = "STOP  " .. v_u_185
										v_u_233()
									end
								end, v_u_5.blue, 14)
								local v238 = v_u_1.HasPass(v_u_150, "instantcrest")
								local v239 = v238 and "AUTO x1000" or "AUTO x1000 / PASS"
								local function v_u_240()
									-- upvalues: (ref) v_u_184, (ref) p_u_85, (ref) v_u_1, (ref) v_u_151
									if v_u_184 or p_u_85.busy then
										return
									elseif v_u_1.HasPass(p_u_85.p, "instantcrest") then
										if p_u_85.p.crestTokens < 1 then
											p_u_85:Toast("NO CREST TOKENS", true)
										else
											p_u_85:Crests(v_u_151, v_u_1.CrestAutoLimit)
										end
									else
										p_u_85:BuyPassKey("instantcrest")
										return
									end
								end
								local v241 = v238 and v_u_5.green or v_u_5.line
								local v242
								if v_u_95 then
									v239 = v239 == "AUTO x1000" and "\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137\n\195\1511000" or "\224\184\158\224\184\178\224\184\170\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137\n\195\1511000"
									v242 = 19
								else
									v242 = 14
								end
								local v243 = v_u_8
								local v244 = "AutoCrest1000"
								local v245 = 114
								local v246 = 485
								local v247 = 96
								local v248 = 46
								local function v251()
									-- upvalues: (ref) p_u_85, (copy) v_u_153, (copy) v_u_160, (ref) v_u_151, (copy) v_u_240
									local v249 = p_u_85.modalPage == "crests" and p_u_85.overlay
									if v249 then
										v249 = v_u_153:IsDescendantOf(p_u_85.overlay)
									end
									if v249 then
										if v_u_160 or p_u_85.p.crestPending then
											if v_u_160 ~= p_u_85.p.crestPending then
												local v250 = p_u_85.modalPage == "crests" and p_u_85.overlay
												if v250 then
													v250 = v_u_153:IsDescendantOf(p_u_85.overlay)
												end
												if v250 then
													p_u_85:Crests(v_u_151)
												end
											end
											if p_u_85.p.crestPending then
												p_u_85:Toast("CHOOSE A CREST FIRST", true)
											end
										else
											v_u_240()
										end
									else
										return
									end
								end
								if v_u_160 then
									v241 = v_u_5.line or v241
								end
								v243(v_u_153, v244, v239, v245, v246, v247, v248, v251, v241, v242)
								v_u_7(v_u_153, "CrestOdds", "COMMON 88.899%   EPIC 10%   LEGENDARY 1%", 10, 339, 400, 20, 15, v_u_5.silver, v_u_10)
								v_u_7(v_u_153, "CrestRareOdds", "MYTHIC 0.1%     SECRET 0.001%", 10, 359, 400, 20, 15, v_u_5.gold, v_u_10)
								v_u_7(v_u_153, "AutoSkipCaption", "AUTO SKIP  /  KEEP OLD", 14, 379, 392, 20, 17, v_u_5.cyan, v_u_10)
								for v_u_252 = 1, 4 do
									local v_u_253 = nil
									local v254 = v_u_8
									local v255 = "CrestSkip" .. v_u_252
									local v256 = (v_u_183[v_u_252] and "[X] " or "[ ] ") .. v_u_11[v_u_252]
									local v257 = (v_u_252 - 1) % 2 * 198 + 16
									local v258 = (v_u_252 - 1) / 2
									local v259 = v254(v_u_153, v255, v256, v257, math.floor(v258) * 42 + 401, 190, 38, function()
										-- upvalues: (ref) v_u_184, (ref) p_u_85, (copy) v_u_183, (copy) v_u_252, (ref) v_u_253, (ref) v_u_11, (ref) v_u_12, (ref) v_u_5
										if not (v_u_184 or p_u_85.busy) then
											v_u_183[v_u_252] = not v_u_183[v_u_252]
											v_u_253.Text = (v_u_183[v_u_252] and "[X] " or "[ ] ") .. v_u_11[v_u_252]
											v_u_253.TextColor3 = v_u_183[v_u_252] and v_u_12[v_u_252] or v_u_5.silver
										end
									end, v_u_5.line, 15)
									v259.TextColor3 = v_u_183[v_u_252] and v_u_12[v_u_252] or v_u_5.silver
								end
								if v238 then
									local v260
									if v_u_150.crestTokens > 0 then
										local v261 = v_u_150.crestTokens
										v260 = math.min(100, v261) or 100
									else
										v260 = 100
									end
									local function v275(p262, p263, p_u_264) -- name: batch
										-- upvalues: (copy) v_u_150, (copy) v_u_203, (copy) v_u_153, (ref) v_u_184, (ref) p_u_85, (ref) v_u_151, (ref) v_u_1, (copy) v_u_188, (copy) v_u_208, (ref) v_u_5
										local v265
										if p_u_264 > 0 then
											v265 = p_u_264 <= v_u_150.crestTokens
										else
											v265 = false
										end
										v_u_203(v_u_153, p262, "BEST x" .. p_u_264, p263, 485, 92, 46, function()
											-- upvalues: (ref) v_u_184, (ref) p_u_85, (ref) v_u_153, (ref) v_u_151, (copy) p_u_264, (ref) v_u_1, (ref) v_u_188, (ref) v_u_208
											if not (v_u_184 or p_u_85.busy) then
												local v266 = p_u_85.modalPage == "crests" and p_u_85.overlay
												if v266 then
													v266 = v_u_153:IsDescendantOf(p_u_85.overlay)
												end
												if v266 then
													if p_u_85.p.crestPending then
														local v267 = p_u_85.modalPage == "crests" and p_u_85.overlay
														if v267 then
															v267 = v_u_153:IsDescendantOf(p_u_85.overlay)
														end
														if v267 then
															p_u_85:Crests(v_u_151)
														end
														return
													elseif p_u_264 < 1 or p_u_85.p.crestTokens < p_u_264 then
														p_u_85:Toast(p_u_264 == v_u_1.MaxInstantCrests and "NEED 500 CREST TOKENS" or "NO CREST TOKENS", true)
													else
														local v_u_268 = p_u_85
														local v_u_269 = v_u_153
														local v_u_270 = {
															["key"] = v_u_151,
															["count"] = p_u_264
														}
														local v_u_271 = v_u_188
														local v_u_272 = "CrestRoll"
														v_u_268:Request("CrestRoll", v_u_270, function(p273)
															-- upvalues: (copy) v_u_268, (copy) v_u_272, (ref) v_u_1, (copy) v_u_269, (copy) v_u_271, (copy) v_u_270
															if v_u_268.modalPage == "crests" and v_u_268.refreshCrests then
																if v_u_268.overlay and v_u_268.gui then
																	local v274
																	if v_u_272 == "CrestRoll" then
																		if p273 then
																			v274 = v_u_1.CrestById[p273.crest]
																		else
																			v274 = p273
																		end
																	else
																		v274 = false
																	end
																	if v_u_269:IsDescendantOf(v_u_268.overlay) then
																		v_u_271(p273)
																	else
																		v_u_268.refreshCrests(v_u_268.crestSelected)
																	end
																	if v274 and (v274.r == 5 and (v_u_268.modalPage == "crests" and v_u_268.overlay)) then
																		require(script.Parent.SecretCrestReveal).Show(v_u_268, v274, v_u_270.key)
																	end
																end
															else
																return
															end
														end, v_u_208)
													end
												end
											end
										end, v265 and v_u_5.gold or v_u_5.line, 14)
									end
									v275("InstantCrests", 216, v260)
									v275("InstantCrests" .. v_u_1.MaxInstantCrests, 314, v_u_1.MaxInstantCrests)
								else
									v_u_203(v_u_153, "InstantCrests", "INSTANT ROLL PASS", 216, 485, 190, 46, function()
										-- upvalues: (ref) v_u_184, (ref) p_u_85, (copy) v_u_153
										if not (v_u_184 or p_u_85.busy) then
											local v276 = p_u_85.modalPage == "crests" and p_u_85.overlay
											if v276 then
												v276 = v_u_153:IsDescendantOf(p_u_85.overlay)
											end
											if v276 then
												p_u_85:BuyPassKey("instantcrest")
											end
										end
									end, v_u_5.blue, 14)
								end
							end
						else
							v_u_7(v_u_153, "PickCrestHunter", "PICK A HUNTER", 20, 150, 380, 50, 23, v_u_5.muted, Enum.TextXAlignment.Center)
							return
						end
					end
					p_u_85.refreshCrests = v277
					v277(v92, p87, true)
				end
			else
				return
			end
		end
	end
	function p84.CrestIndex(p_u_278) -- name: CrestIndex
		-- upvalues: (ref) v_u_4, (ref) v_u_11, (ref) v_u_7, (ref) v_u_12, (ref) v_u_10, (ref) v_u_2, (ref) v_u_1, (ref) v_u_9, (ref) v_u_14, (ref) v_u_5
		local v279 = p_u_278.overlay
		if v279 then
			v279 = p_u_278.overlay:FindFirstChild("CrestRoster", true)
		end
		p_u_278.crestTop = v279 and v279.CanvasPosition.Y or 0
		local v280 = v_u_4.Page(p_u_278, "ALL CRESTS", 1050, 640, function()
			-- upvalues: (copy) p_u_278
			p_u_278:Crests()
		end)
		p_u_278.modalPage = "crest_index"
		local v281 = {
			"88.899%",
			"10%",
			"1%",
			"0.1%",
			"0.001%"
		}
		for v282, v283 in ipairs(v_u_11) do
			v_u_7(v280, "Odds_" .. v283, v283 .. " " .. v281[v282], 16 + (v282 - 1) * 203, 44, 201, 26, 16, v_u_12[v282], v_u_10)
		end
		local v284 = v_u_2.Scroll
		local v285 = #v_u_1.Crests / 4
		local v_u_286 = v284(v280, 21, 80, 1008, 513, math.ceil(v285) * 258 + 10)
		v_u_286.Name = "CrestIndexList"
		v_u_2.MountRows(v_u_286, #v_u_1.Crests, 4, 258, function(p287)
			-- upvalues: (ref) v_u_1, (ref) v_u_9, (copy) v_u_286, (ref) v_u_14, (ref) v_u_2, (ref) v_u_7, (ref) v_u_12, (ref) v_u_5, (ref) v_u_10, (ref) v_u_11, (copy) p_u_278
			local v288 = v_u_1.Crests[p287]
			local v289 = v_u_9
			local v290 = v_u_286
			local v291 = "CrestIndex_" .. v288.id
			local v292 = 6 + (p287 - 1) % 4 * 248
			local v293 = (p287 - 1) / 4
			local v294 = v289(v290, v291, v292, math.floor(v293) * 258 + 5, 236, 248, v_u_14(v288))
			if v288 then
				v_u_2.CrestIcon(v294, v288, 54, 10, 128)
			else
				v_u_2.Icon(v294, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 66.8, 22.8, 102.4).ImageTransparency = 0.48
			end
			v_u_7(v294, "CrestName", v288.name, 8, 141, 220, 26, 17, v288 and v_u_12[v288.r] or v_u_5.muted, v_u_10)
			v_u_7(v294, "CrestRarity", v_u_11[v288.r] .. "  " .. v288.weight .. "%", 8, 167, 220, 22, p_u_278.gui:GetAttribute("ThaiText") and p_u_278.gui.AbsoluteSize.Y < 550 and 18 or 13, v_u_5.muted, v_u_10)
			v_u_7(v294, "CrestStats", v_u_2.CrestStats(v288.stats), 10, 189, 216, 51, 15, v_u_5.green, v_u_10)
		end, "nextFrame", nil, 1)
		v_u_7(v280, "CrestTokenSources", "PVE DROP " .. v_u_1.DropPercent(v_u_1.CrestDropChance) .. " PER FOE  /  MODE REWARDS  /  1 TOKEN PER ROLL", 18, 601, 1014, 24, 14, v_u_5.cyan, v_u_10)
	end
end
return v6
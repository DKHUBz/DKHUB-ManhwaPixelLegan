-- Path : ReplicatedStorage.ManhwaPixel.MobileHunterView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
return {
	["Attach"] = function(p4) -- name: Attach
		-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
		function p4.MobileModal(p_u_5, p6, _) -- name: MobileModal
			-- upvalues: (ref) v_u_3, (ref) v_u_2
			p_u_5:Close(true)
			local v7 = p_u_5.gui.AbsoluteSize
			local v8 = v7.X
			local v9 = v7.Y
			local v10 = Instance.new("Frame")
			v10.Name = "NativeModalOverlay"
			v10.BorderSizePixel = 0
			v10.BackgroundColor3 = v_u_3.bg
			v10.BackgroundTransparency = 0
			v10.Size = UDim2.fromScale(1, 1)
			v10.ZIndex = 100
			v10.Active = true
			v10:SetAttribute("NativeCoordinates", true)
			v10.Parent = p_u_5.gui
			p_u_5.overlay = v10
			task.defer(require(script.Parent.BossLanguage).Mount, p_u_5, v10)
			local _, v11 = v_u_2.Panel(v10, "NativeMenuPlate", 8, 38, v8 - 16, v9 - 46, v_u_3.gold)
			v11.ZIndex = 0
			if p_u_5.audio then
				p_u_5.audio:Play("open")
			end
			local v12 = v8 - 100
			local v13 = v_u_3.gold
			v_u_2.Text(v10, p6, 16, 42, v12, 48, 22, v13, nil).TextSize = 22
			local v14 = v8 - 68
			local v15 = v_u_3.red
			local v16, _ = v_u_2.Button(v10, "X", v14, 40, 56, 56, function()
				-- upvalues: (copy) p_u_5
				p_u_5:Close()
			end, v15, "MobileClose")
			v16.TextSize = 18
			local v17 = v_u_2.Scroll
			local v18 = v8 - 24
			local v19 = v9 - 172
			local v20 = v17(v10, 12, 164, v18, math.max(80, v19), 900)
			v20.Name = "MobileContent"
			v20.ScrollBarThickness = 7
			v10.Position = UDim2.fromOffset(0, 24)
			game:GetService("TweenService"):Create(v10, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				["Position"] = UDim2.fromOffset(0, 0)
			}):Play()
			p_u_5.modalPage = "mobile"
			return v10, v20, v8, v9
		end
		function p4.SyncNativeToast(p21, p22) -- name: SyncNativeToast
			-- upvalues: (ref) v_u_3, (ref) v_u_2
			local v23 = p21.overlay
			local v24 = p21.nativeToast
			if v24 and (p22.wave or (v24.Parent ~= v23 or not v23)) then
				v24:Destroy()
				p21.nativeToast = nil
				v24 = nil
			end
			if not p22.wave and (v23 and v23:GetAttribute("NativeCoordinates")) then
				if not v24 then
					local v25 = p21.gui.AbsoluteSize.X - 24
					local v26 = v_u_3.cyan
					local v27 = Enum.TextXAlignment.Center
					v24 = v_u_2.Text(v23, "", 12, 103, v25, 56, 18, v26, v27)
					v24.TextSize = 18
					v24.Name = "MobileToast"
					v24.ZIndex = 6000
					v24.BackgroundTransparency = 0
					v24.BackgroundColor3 = v_u_3.bg
					v24.BorderSizePixel = 2
					p21.nativeToast = v24
				end
				if v24.Text ~= p21.toast.Text then
					v24.Text = p21.toast.Text
				end
				if v24.TextColor3 ~= p21.toast.TextColor3 then
					v24.TextColor3 = p21.toast.TextColor3
				end
				v24.BorderColor3 = v24.TextColor3
			end
		end
		local v_u_28 = p4.Hero
		function p4.Hero(p_u_29, p_u_30, p_u_31, p_u_32) -- name: Hero
			-- upvalues: (ref) v_u_1, (copy) v_u_28, (ref) v_u_3, (ref) v_u_2
			if v_u_1.IsHeroEnabled(p_u_30) then
				if not p_u_29:UseCompactLayout() then
					return v_u_28(p_u_29, p_u_30, p_u_31, p_u_32)
				end
				if p_u_29.modalPage == "index_mobile" then
					p_u_29.heroReturn = "index"
				elseif p_u_29.modalPage == "heroes_mobile" then
					p_u_29.heroReturn = "heroes"
				end
				local v33 = v_u_1.PresetView(p_u_29.p, p_u_29.inspectTeamSlot)
				local v_u_34 = v33.heroes[p_u_30]
				local v_u_35 = not (v_u_1.IsDivine(p_u_30) or p_u_32)
				if v_u_35 then
					if p_u_31 then
						v_u_35 = p_u_31
					elseif v_u_34 then
						v_u_35 = v_u_34.awake
					else
						v_u_35 = v_u_34
					end
				end
				local v36 = v_u_1.Kit(p_u_30, v_u_35)
				local v37, v_u_38, v39 = p_u_29:MobileModal(v_u_35 and v36.awakenName or v36.name)
				p_u_29.modalPage = "hero_mobile"
				local v40 = (v39 - 48) / 4
				local v41 = {}
				local v42 = p_u_29.heroReturn == "index" and "< INDEX" or "< HUNTERS"
				local v43 = v_u_3.blue
				local v44, _ = v_u_2.Button(v37, v42, 12, 102, v40, 56, function()
					-- upvalues: (copy) p_u_29
					if p_u_29.heroReturn == "index" then
						p_u_29:Index()
					else
						p_u_29:Heroes()
					end
				end, v43, "MobileHeroBack")
				v44.TextSize = 18
				v41[1] = v44
				local v45 = 20 + v40
				local v46 = v_u_3.purple
				local v47, _ = v_u_2.Button(v37, v_u_35 and "VIEW BASE" or "VIEW AWAKE", v45, 102, v40, 56, function()
					-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) v_u_35
					p_u_29:Hero(p_u_30, not v_u_35, v_u_35)
				end, v46, "MobileHeroForm")
				v47.TextSize = 18
				v41[2] = v47
				if v_u_1.IsDivine(p_u_30) then
					v41[2].Visible = false
				end
				local v48 = 28 + v40 * 2
				local v49 = v_u_3.cyan
				local v50, _ = v_u_2.Button(v37, "STATS HELP", v48, 102, v40, 56, function()
					-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) p_u_31, (copy) p_u_32
					p_u_29:StatsHelp(p_u_30, p_u_31, p_u_32)
				end, v49, "MobileStatsHelp")
				v50.TextSize = 18
				v41[3] = v50
				local v51 = 36 + v40 * 3
				local v52 = v_u_3.green
				local v53, _ = v_u_2.Button(v37, "GEAR GUIDE", v51, 102, v40, 56, function()
					-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) p_u_31, (copy) p_u_32
					p_u_29:GearGuide(p_u_30, p_u_31, p_u_32)
				end, v52, "MobileGearGuide")
				v53.TextSize = 18
				v41[4] = v53
				for _, v54 in ipairs(v41) do
					v54.TextScaled = true
					local v55 = Instance.new("UITextSizeConstraint")
					v55.MaxTextSize = 17
					v55.Parent = v54
				end
				local v56, v_u_57
				if p_u_32 and (v_u_34 and v_u_34.awake) then
					v56 = v_u_1.DeepCopy(v33)
					v_u_57 = v56.heroes[p_u_30]
					v_u_57.awake = false
					local v58 = v_u_57.level
					v_u_57.level = math.min(v58, 60)
				else
					v56 = v33
					v_u_57 = v_u_34
				end
				if not v_u_57 then
					v_u_57 = {
						["level"] = nil,
						["grade"] = 0,
						["awake"] = false,
						["gear"] = nil,
						["crest"] = "",
						["bond"] = 1,
						["level"] = v_u_1.IsDivine(p_u_30) and 80 or 1,
						["gear"] = {}
					}
					v56 = v_u_1.DeepCopy(v33)
					v56.heroes[p_u_30] = v_u_57
					v56.pets = {}
					v56.petId = ""
					v56.food = nil
				end
				local v59
				if v_u_35 then
					v59 = not v_u_57.awake
				else
					v59 = v_u_35
				end
				if v59 then
					v56 = table.clone(v56)
					v56.heroes = table.clone(v56.heroes)
					v56.heroes[p_u_30] = table.clone(v_u_57)
					v56.heroes[p_u_30].awake = true
				end
				local v60 = v_u_1.HunterDisplayStats(v56, p_u_30, p_u_29.inspectTeamSlot)
				local v61 = (v39 - 24) * 0.29
				local v62 = math.floor(v61)
				local v63 = math.min(200, v62)
				local v64 = v39 - v63 - 40
				local v65 = v_u_2.Panel(v_u_38, "MobilePortrait", 0, 0, v63, 252, Color3.fromHex(v_u_1.Rarity[v_u_1.Heroes[p_u_30].r].color))
				local v66
				if v_u_35 then
					local v67
					if v_u_34 then
						v67 = v_u_34.awake
					else
						v67 = v_u_34
					end
					v66 = not v67
				else
					v66 = v_u_35
				end
				local v68 = not v66
				if v68 then
					v68 = v_u_1.HunterLook(v33, p_u_30)
				end
				local v69 = v_u_1.HunterLooks[p_u_30] ~= nil
				local v70 = v63 - 12
				local v71 = math.min(v70, v69 and 126 or 176)
				local v72 = v_u_2.AnimatedPortrait
				local v73 = (v63 - 12 - v71) / 2
				local v74 = v72(v65, p_u_30, math.max(0, v73), 0, v71, v_u_35, nil, true, v68)
				if v69 then
					v_u_2.Button(v65, "SKINS", 1, 128, v63 - 15, 45, function()
						-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) p_u_31, (copy) p_u_32
						p_u_29:DuoLooks(function()
							-- upvalues: (ref) p_u_29, (ref) p_u_30, (ref) p_u_31, (ref) p_u_32
							p_u_29:Hero(p_u_30, p_u_31, p_u_32)
						end, p_u_30)
					end, v_u_3.pink, "DetailSkins")
				end
				v_u_2.MaskLockedAwake(v74, v_u_35, v_u_34)
				local v75 = v_u_2.Badges(v65, p_u_30, v_u_35, 7, 182, 24):FindFirstChild("ExplainBadges")
				v75.Size = UDim2.new(1, 0, 0, 44)
				v75.Position = UDim2.fromOffset(0, -8)
				local v76 = "LV " .. v_u_57.level .. " / GRADE +" .. v_u_57.grade
				local v77 = v63 - 28
				local v78 = v_u_3.muted
				local v79 = Enum.TextXAlignment.Center
				v_u_2.Text(v65, v76, 8, 201, v77, 22, 14, v78, v79).TextSize = 14
				if v_u_34 then
					local v80 = v63 - 24
					local v81 = v_u_3.cyan
					local v82 = Enum.TextXAlignment.Center
					local v_u_83 = v_u_2.Text(v65, "", 6, 222, v80, 18, 13, v81, v82)
					v_u_83.TextSize = 13
					v_u_83.Name = "HunterXP"
					v_u_83.TextScaled = true
					local function v87(_, p84) -- name: update
						-- upvalues: (copy) p_u_30, (copy) v_u_38, (copy) v_u_34, (copy) p_u_29, (copy) p_u_31, (copy) p_u_32, (copy) v_u_83, (ref) v_u_57, (ref) v_u_1
						local v85 = p84.heroes[p_u_30]
						if v85 and v_u_38.Parent then
							if v85.level == v_u_34.level and v85.awake == v_u_34.awake then
								v_u_83.Text = v_u_57.level >= v_u_1.LevelCap(p_u_30, v_u_57) and "MAX LEVEL" or v85.xp .. " / " .. v_u_1.CharacterNeed(v_u_57.level) .. " XP"
							else
								local v86 = v_u_38.CanvasPosition
								p_u_29:Hero(p_u_30, p_u_31, p_u_32)
								if p_u_29.hunterDetailList and p_u_29.hunterDetailList.Parent then
									p_u_29.hunterDetailList.CanvasPosition = v86
								end
							end
						else
							return
						end
					end
					p_u_29.hunterDetailList = v_u_38
					p_u_29.refreshHunterXP = v87
					v87(nil, v33)
				end
				local v88 = {}
				local v89 = {}
				local v90 = v60.hp * 1
				__set_list(v89, 1, {"HP", (math.floor(v90))})
				local v91 = {}
				local v92 = v60.atk * 1
				__set_list(v91, 1, {"ATK", (math.floor(v92))})
				local v93 = { "INTERVAL", string.format("%.2fs", v60.interval) }
				local v94 = {}
				local v95 = v60.crit * 100
				__set_list(v94, 1, {"CRIT", math.floor(v95) .. "% / 60%"})
				local v96 = { "ENERGY", "+" .. string.format("%.1f", v_u_1.ActionEnergy(v36, v60.en)) .. " / 100" }
				local v97 = {}
				local v98 = (1 + v60.sp) * 100
				__set_list(v97, 1, {"SPECIAL", math.floor(v98) .. "%"})
				local v99 = {}
				local v100 = v60.ls * 100
				__set_list(v99, 1, {"LIFESTEAL", math.floor(v100) .. "% / 15%"})
				local v101 = { "GRADE", "+" .. v_u_57.grade .. " / +5" }
				local v102 = {}
				local v103 = v60.dr * 100 + 1e-7
				__set_list(v102, 1, {"DEFENSE", math.floor(v103) .. "% / 75%"})
				local v104 = {}
				local v105 = v60.dodge * 100
				__set_list(v104, 1, {"DODGE", math.floor(v105) .. "% / 40%"})
				__set_list(v88, 1, {v89, v91, v93, v94, v96, v97, v99, v101, v102, v104})
				local v106 = (v64 - 8) / 2
				for v107, v108 in ipairs(v88) do
					local v109 = v63 + 12 + (v107 - 1) % 2 * (v106 + 8)
					local v110 = (v107 - 1) / 2
					local v111 = math.floor(v110) * 50
					local v112 = v_u_2.Panel(v_u_38, "MobileStat_" .. v108[1], v109, v111, v106, 46, v_u_3.line)
					local v113 = v_u_2.StatIcon(v112, v108[1], 1, 1, 30):FindFirstChild("StatHint_" .. v108[1])
					v113.Size = UDim2.fromOffset(44, 44)
					v113.Position = UDim2.fromOffset(-7, -7)
					local v114 = v108[1]
					local v115 = v106 - 55
					local v116 = v_u_3.muted
					v_u_2.Text(v112, v114, 36, -2, v115, 19, 14, v116, nil).TextSize = 14
					local v117 = v108[2]
					local v118 = tostring(v117)
					local v119 = v106 - 55
					local v120 = v_u_3.silver
					v_u_2.Text(v112, v118, 36, 15, v119, 20, 18, v120, nil).TextSize = 18
				end
				local v121 = v39 - 48
				local v122 = "ATTACK / " .. (v36.attackName or "NORMAL ATTACK")
				local v123 = v_u_3.cyan
				v_u_2.Text(v_u_38, v122, 6, 270, v121, 30, 19, v123, nil).TextSize = 19
				local v124 = v36.attackType
				local v125 = v_u_3.green
				v_u_2.Text(v_u_38, v124, 6, 302, v121, 26, 17, v125, nil).TextSize = 17
				local v126 = v_u_1.NormalPreview
				local v127 = v60.atk * 1
				local v128, v129 = v126(v36, math.floor(v127), v_u_35)
				local v130 = v128 .. v_u_2.Number(v129)
				local v131 = v_u_3.orange
				local v132 = Enum.TextXAlignment.Right
				v_u_2.Text(v_u_38, v130, 6, 302, v121, 26, 16, v131, v132).TextSize = 16
				local v133 = v36.attackText
				local v134 = v_u_3.silver
				v_u_2.Text(v_u_38, v133, 6, 330, v121, 69, 17, v134, nil).TextSize = 17
				require(script.Parent.HunterPassiveView).Mount(v_u_38, v36, 6, 405, v121, 104)
				local v135 = "SPECIAL / " .. v36.special
				local v136 = v_u_3.cyan
				v_u_2.Text(v_u_38, v135, 6, 514, v121, 30, 19, v136, nil).TextSize = 19
				local v137 = v36.ultInfo
				local v138 = v_u_3.green
				v_u_2.Text(v_u_38, v137, 6, 547, v121, 34, 18, v138, nil).TextSize = 18
				local v139 = v36.specialText
				local v140 = v_u_3.silver
				v_u_2.Text(v_u_38, v139, 6, 583, v121, 82, 17, v140, nil).TextSize = 17
				local v141 = v_u_1.UltNote
				local v142 = v_u_3.muted
				v_u_2.Text(v_u_38, v141, 6, 667, v121, 34, 14, v142, nil).TextSize = 14
				if v_u_34 then
					local v143 = (v121 - 10) / 2
					local v_u_144 = p_u_29.inspectTeamSlot or v33.teamSlot
					local v145 = table.find(v33.teams[v_u_144], p_u_30)
					local v146 = v_u_3.green
					local v147, _ = v_u_2.Button(v_u_38, "SET TEAM SLOT", 6, 707, v145 and v143 and v143 or v121, 56, function()
						-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) v_u_144
						p_u_29:TeamSelect(p_u_30, v_u_144)
					end, v146, "MobileSetTeam")
					v147.TextSize = 18
					if v145 then
						local v148 = 16 + v143
						local v149 = v_u_3.red
						local v150, _ = v_u_2.Button(v_u_38, "REMOVE FROM TEAM", v148, 707, v143, 56, function()
							-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) v_u_144, (copy) p_u_31, (copy) p_u_32
							p_u_29:Request("TeamRemove", {
								["key"] = p_u_30,
								["preset"] = v_u_144
							}, function()
								-- upvalues: (ref) p_u_29, (ref) p_u_30, (ref) p_u_31, (ref) p_u_32
								p_u_29:Hero(p_u_30, p_u_31, p_u_32)
							end)
						end, v149, "MobileRemoveTeam")
						v150.TextSize = 18
					end
					for v_u_151 = 1, 2 do
						local v152 = v33.gear[v_u_34.gear[v_u_151]]
						local v153
						if v152 then
							v153 = v_u_1.GearById[v152.def]
						else
							v153 = v152
						end
						local v154 = v153 and v153.name .. " +" .. v152.level or "GEAR " .. v_u_151 .. " / EMPTY"
						local v155 = 6 + (v_u_151 - 1) * (v143 + 10)
						local v156 = v_u_3.blue
						local v157 = "MobileGear" .. v_u_151
						local v158, _ = v_u_2.Button(v_u_38, v154, v155, 775, v143, 56, function()
							-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) v_u_151
							p_u_29:Gear(p_u_30, v_u_151)
						end, v156, v157)
						v158.TextSize = 18
					end
					if not v_u_1.IsDivine(p_u_30) then
						local v159 = "SCROLL +300 / " .. v33.scrolls.s
						local v160 = v_u_3.green
						local v161, _ = v_u_2.Button(v_u_38, v159, 6, 843, v143, 56, function()
							-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) p_u_31, (copy) p_u_32
							p_u_29:Request("Scroll", {
								["key"] = nil,
								["kind"] = "s",
								["count"] = 1,
								["key"] = p_u_30
							}, function()
								-- upvalues: (ref) p_u_29, (ref) p_u_30, (ref) p_u_31, (ref) p_u_32
								p_u_29:Hero(p_u_30, p_u_31, p_u_32)
							end)
						end, v160, "MobileScroll")
						v161.TextSize = 18
					end
					local v162 = "CREST / " .. (v_u_1.CrestById[v_u_34.crest] and (v_u_1.CrestById[v_u_34.crest].name or "EMPTY") or "EMPTY")
					local v163 = 16 + v143
					local v164 = v_u_3.purple
					local v165, _ = v_u_2.Button(v_u_38, v162, v163, 843, v143, 56, function()
						-- upvalues: (copy) p_u_29, (copy) p_u_30
						p_u_29:Crests(p_u_30)
					end, v164, "MobileCrest")
					v165.TextSize = 18
					local v166 = p_u_30 == "ny_aster" and "FREE" or (v36.r == 6 and "" or (v36.r == 4 and "1 MEDAL" or ({
						2500,
						5000,
						10000,
						0,
						25000
					})[v36.r] .. " GEMS"))
					if not v_u_34.awake and v36.r ~= 6 then
						local v167 = p_u_30 == "ny_aster" and p_u_29.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\184\159\224\184\163\224\184\181\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 60" or "AWAKEN AT LEVEL 60 / " .. v166
						local v168 = v_u_3.gold
						local v169, _ = v_u_2.Button(v_u_38, v167, 6, 911, v121, 56, function()
							-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) p_u_31, (copy) p_u_32
							p_u_29:Request("Awaken", {
								["key"] = p_u_30
							}, function()
								-- upvalues: (ref) p_u_29, (ref) p_u_30, (ref) p_u_31, (ref) p_u_32
								p_u_29:Hero(p_u_30, p_u_31, p_u_32)
							end)
						end, v168, "MobileAwaken")
						v169.TextSize = 18
					end
					v_u_38.CanvasSize = UDim2.fromOffset(0, ((v_u_34.awake or v36.r == 6) and 709 or 779) + 202)
				elseif p_u_30 == "ny_aster" then
					local v170 = p_u_29.gui:GetAttribute("ThaiText") and "\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\185\129\224\184\154\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129" or "SEALED ASTER"
					local v171 = v_u_3.purple
					local v172, _ = v_u_2.Button(v_u_38, v170, 6, 707, v121, 56, function()
						-- upvalues: (copy) p_u_29
						require(script.Parent.NYMenu).Acquire(p_u_29)
					end, v171, "MobileRecruit")
					v172.TextSize = 18
					v_u_38.CanvasSize = UDim2.fromOffset(0, 777)
				elseif v_u_1.IsDivine(p_u_30) then
					v_u_38.CanvasSize = UDim2.fromOffset(0, 707)
				else
					local v173 = v_u_3.purple
					local v174, _ = v_u_2.Button(v_u_38, "NOT COLLECTED / VIEW SUMMON", 6, 707, v121, 56, function()
						-- upvalues: (copy) p_u_29
						p_u_29:Summon()
					end, v173, "MobileRecruit")
					v174.TextSize = 18
					v_u_38.CanvasSize = UDim2.fromOffset(0, 777)
				end
				function p_u_29.nativeReflow()
					-- upvalues: (copy) p_u_29, (copy) p_u_30, (copy) p_u_31, (copy) p_u_32
					p_u_29:Hero(p_u_30, p_u_31, p_u_32)
				end
			end
		end
		local v_u_175 = p4.StatsHelp
		function p4.StatsHelp(p_u_176, p_u_177, p_u_178, p_u_179) -- name: StatsHelp
			-- upvalues: (copy) v_u_175, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
			if not p_u_176:UseCompactLayout() then
				return v_u_175(p_u_176, p_u_177, p_u_178, p_u_179)
			end
			local v180, v181, v182 = p_u_176:MobileModal("STATS HELP")
			local v183 = v182 - 24
			local v184 = v_u_3.blue
			local v185, _ = v_u_2.Button(v180, "< HUNTER", 12, 102, v183, 56, function()
				-- upvalues: (copy) p_u_176, (copy) p_u_177, (copy) p_u_178, (copy) p_u_179
				p_u_176:Hero(p_u_177, p_u_178, p_u_179)
			end, v184, nil)
			v185.TextSize = 18
			local v186 = 0
			for _, v187 in ipairs({
				"HP",
				"ATK",
				"INTERVAL",
				"CRIT",
				"ENERGY",
				"SPECIAL",
				"LIFESTEAL",
				"DEFENSE",
				"DODGE",
				"GRADE"
			}) do
				local v188 = v_u_2.Panel(v181, "MobileStatHelp_" .. v187, 0, v186, v182 - 30, 122, v_u_3.line)
				v_u_2.StatIcon(v188, v187, 7, 5, 32)
				local v189 = v182 - 105
				local v190 = v_u_3.cyan
				v_u_2.Text(v188, v187, 49, 3, v189, 30, 19, v190, nil).TextSize = 19
				local v191 = v_u_1.StatDescriptions[v187]
				local v192 = v182 - 65
				local v193 = v_u_3.silver
				v_u_2.Text(v188, v191, 9, 41, v192, 64, 17, v193, nil).TextSize = 17
				v186 = v186 + 134
			end
			v181.CanvasSize = UDim2.fromOffset(0, v186)
			function p_u_176.nativeReflow()
				-- upvalues: (copy) p_u_176, (copy) p_u_177, (copy) p_u_178, (copy) p_u_179
				p_u_176:StatsHelp(p_u_177, p_u_178, p_u_179)
			end
		end
		local v_u_194 = p4.TeamSelect
		function p4.TeamSelect(p_u_195, p_u_196, p197) -- name: TeamSelect
			-- upvalues: (copy) v_u_194, (ref) v_u_1, (ref) v_u_3, (ref) v_u_2
			if not p_u_195:UseCompactLayout() then
				return v_u_194(p_u_195, p_u_196, p197)
			end
			local v_u_198 = p197 or p_u_195.p.teamSlot
			local v199, v200, v201 = p_u_195:MobileModal("TEAM " .. v_u_1.PresetLabel(v_u_198) .. " / " .. v_u_1.Heroes[p_u_196].shortName)
			local v202 = (v201 - 32) / 2
			local v203 = v_u_3.blue
			local v204, _ = v_u_2.Button(v199, "< HUNTER", 12, 102, v202, 56, function()
				-- upvalues: (copy) p_u_195, (copy) p_u_196
				p_u_195:Hero(p_u_196, false)
			end, v203, nil)
			v204.TextSize = 18
			local v205 = v_u_198 == p_u_195.p.teamSlot and "ACTIVE TEAM" or "SET ACTIVE TEAM"
			local v206 = 20 + (v201 - 32) / 2
			local v207 = (v201 - 32) / 2
			local v208 = v_u_3.green
			local v209, _ = v_u_2.Button(v199, v205, v206, 102, v207, 56, function()
				-- upvalues: (copy) p_u_195, (ref) v_u_198, (copy) p_u_196
				p_u_195:Request("TeamSlot", {
					["slot"] = v_u_198
				}, function()
					-- upvalues: (ref) p_u_195, (ref) p_u_196, (ref) v_u_198
					p_u_195:TeamSelect(p_u_196, v_u_198)
				end)
			end, v208, nil)
			v209.TextSize = 18
			local v210 = (v201 - 34) / 2
			for v_u_211 = 1, 4 do
				local v212 = v_u_1.Formation(p_u_195.p, v_u_198)[v_u_211]
				local v213 = v_u_2.Button
				local v214 = (v_u_211 - 1) % 2 * (v210 + 10)
				local v215 = (v_u_211 - 1) / 2
				local _, v216 = v213(v200, "", v214, math.floor(v215) * 176, v210, 166, function()
					-- upvalues: (copy) p_u_195, (copy) p_u_196, (copy) v_u_211, (ref) v_u_198
					p_u_195:Request("Team", {
						["position"] = true,
						["key"] = nil,
						["slot"] = nil,
						["preset"] = nil,
						["key"] = p_u_196,
						["slot"] = v_u_211,
						["preset"] = v_u_198
					}, function()
						-- upvalues: (ref) p_u_195, (ref) p_u_196, (ref) v_u_198
						p_u_195:TeamSelect(p_u_196, v_u_198)
					end)
				end, v_u_3.panel:Lerp(v_u_3.bg, 0.23), "MobileTeamSlot" .. v_u_211)
				local v217 = ({
					"FRONT LEFT",
					"FRONT RIGHT",
					"BACK RIGHT",
					"BACK LEFT"
				})[v_u_211]
				local v218 = v210 - 30
				local v219 = v_u_3.gold
				local v220 = Enum.TextXAlignment.Center
				v_u_2.Text(v216, v217, 8, 2, v218, 26, 17, v219, v220).TextSize = 17
				if v212 then
					v_u_2.HunterTile(v216, "Portrait", v212, p_u_195.p.heroes[v212], 13, 34, 106, nil, v_u_1.HunterLook(p_u_195.p, v212))
					local v221 = v_u_1.Heroes[v212].name
					local v222 = v210 - 155
					local v223 = v_u_3.silver
					v_u_2.Text(v216, v221, 130, 39, v222, 60, 17, v223, nil).TextSize = 17
					local v224 = v210 - 155
					local v225 = v_u_3.cyan
					v_u_2.Text(v216, "TAP TO SWAP", 130, 105, v224, 30, 15, v225, nil).TextSize = 15
				else
					local v226 = v210 - 34
					local v227 = v_u_3.muted
					local v228 = Enum.TextXAlignment.Center
					v_u_2.Text(v216, "EMPTY / TAP TO EQUIP", 10, 48, v226, 72, 18, v227, v228).TextSize = 18
				end
			end
			for v229, v_u_230 in ipairs(v_u_1.PresetOrder) do
				local v231 = v_u_1.CanPreset(p_u_195.p, v_u_230) and (v_u_1.PresetLabel(v_u_230) or "5+") or "5+"
				local v232 = (v229 - 1) * (v201 - 24) / 6
				local v233 = (v201 - 24) / 6 - 5
				local function v234()
					-- upvalues: (ref) v_u_1, (copy) p_u_195, (copy) v_u_230, (copy) p_u_196
					if v_u_1.CanPreset(p_u_195.p, v_u_230) then
						p_u_195.inspectTeamSlot = v_u_230
						p_u_195:TeamSelect(p_u_196, v_u_230)
					else
						p_u_195:OpenTeamFive()
					end
				end
				local v235 = v_u_230 == v_u_198 and v_u_3.cyan or v_u_3.line
				local v236 = "MobilePreset" .. v_u_230
				local v237, _ = v_u_2.Button(v200, v231, v232, 363, v233, 56, v234, v235, v236)
				v237.TextSize = 18
			end
			v200.CanvasSize = UDim2.fromOffset(0, 432)
			function p_u_195.nativeReflow()
				-- upvalues: (copy) p_u_195, (copy) p_u_196, (ref) v_u_198
				p_u_195:TeamSelect(p_u_196, v_u_198)
			end
		end
		local v_u_238 = p4.Mount
		function p4.Mount(p_u_239, p240) -- name: Mount
			-- upvalues: (copy) v_u_238
			local v241 = v_u_238(p_u_239, p240)
			p_u_239.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: (copy) p_u_239
				if p_u_239.overlay and (p_u_239.overlay:GetAttribute("NativeCoordinates") and p_u_239.nativeReflow) then
					local v_u_242 = p_u_239.nativeReflow
					task.defer(function()
						-- upvalues: (ref) p_u_239, (copy) v_u_242
						if p_u_239.overlay and p_u_239.overlay:GetAttribute("NativeCoordinates") then
							v_u_242()
						end
					end)
				end
			end)
			return v241
		end
	end
}
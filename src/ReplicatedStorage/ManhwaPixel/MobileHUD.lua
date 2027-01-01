-- Path : ReplicatedStorage.ManhwaPixel.MobileHUD
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local v_u_5 = {
	"Level",
	"Wave",
	"Currencies",
	"Pause",
	"Speed",
	"Auto",
	"Players",
	"BattleStats",
	"Summon",
	"Nav_PLAY",
	"Nav_HUNTERS",
	"Nav_BAG",
	"Nav_PETS",
	"Nav_GUILD",
	"Nav_MORE",
	"Nav_SHOP",
	"HeroSlot1",
	"HeroSlot2",
	"HeroSlot3",
	"HeroSlot4"
}
function v4.Attach(p6) -- name: Attach
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_5
	function p6.GearActions(p_u_7) -- name: GearActions
		-- upvalues: (ref) v_u_2, (ref) v_u_3, (ref) v_u_1
		local v8, v9, v10 = p_u_7:MobileModal("ACTIVE GEAR SKILLS")
		p_u_7.mobileGearActions = {
			["root"] = v8,
			["rows"] = {}
		}
		v_u_2.Button(v8, "BACK TO BATTLE", 12, 102, v10 - 24, 56, function()
			-- upvalues: (copy) p_u_7
			p_u_7:Close()
		end, v_u_3.blue).TextSize = 18
		local v11 = v10 - 48
		local v12 = v_u_3.muted
		v_u_2.Text(v9, "AUTO uses ready gear automatically. Turn AUTO off to choose the timing yourself.", 5, 2, v11, 54, 17, v12, nil).TextSize = 17
		local v13 = 68
		for v_u_14 = 1, 4 do
			local v15 = nil
			for _, v16 in ipairs(p_u_7.b and (p_u_7.b.units or {}) or {}) do
				if v16.id ~= "H" .. v_u_14 then
					continue
				end
				v15 = v16
			end
			if not v15 or v15.ownerId and v15.ownerId ~= p_u_7.p.userId then
				break
			end
			local v17 = v15.key
			local v18 = v_u_2.Panel(v9, "MobileGearActions" .. v_u_14, 0, v13, v10 - 32, 146, v_u_3.purple)
			local v19 = v_u_1.Heroes[v17].shortName or v_u_1.Heroes[v17].name
			local v20 = v10 - 64
			local v21 = v_u_3.silver
			v_u_2.Text(v18, v19, 8, 1, v20, 30, 18, v21, nil).TextSize = 18
			local v22 = (v10 - 64) / 2
			for v_u_23 = 1, 2 do
				local v24 = v_u_1.CombatGear(v15, v_u_23)
				local v25
				if v24 then
					v25 = v_u_1.GearById[v24.def]
				else
					v25 = v24
				end
				local v26
				if v24 then
					local v27 = (v24.ready or 0) - p_u_7.b.time
					local v28 = math.ceil(v27)
					v26 = math.max(0, v28) or 0
				else
					v26 = 0
				end
				local v29 = v25 and v25.ability and (v25.ability .. "\n" .. (v26 > 0 and v26 .. "s" or "READY") or "NO ACTIVE GEAR") or "NO ACTIVE GEAR"
				local v30 = v25 and v25.ability and (function()
					-- upvalues: (copy) p_u_7, (copy) v_u_14, (copy) v_u_23
					p_u_7:Request("GearSkill", {
						["slot"] = v_u_14,
						["gear"] = v_u_23
					}, function()
						-- upvalues: (ref) p_u_7
						p_u_7:GearActions()
					end)
				end or nil) or nil
				local v31 = v_u_2.Button(v18, v29, 8 + (v_u_23 - 1) * (v22 + 8), 39, v22, 88, v30, v30 and v_u_3.cyan or v_u_3.line, "MobileUseGear" .. v_u_14 .. "_" .. v_u_23)
				v31.TextSize = 18
				local v32 = p_u_7.mobileGearActions.rows
				table.insert(v32, {
					["button"] = v31,
					["slot"] = v_u_14,
					["gearSlot"] = v_u_23
				})
			end
			v13 = v13 + 160
		end
		v9.CanvasSize = UDim2.fromOffset(0, v13)
		function p_u_7.nativeReflow()
			-- upvalues: (copy) p_u_7
			p_u_7:GearActions()
		end
	end
	for _, v33 in ipairs({ "Modal", "MobileModal" }) do
		local v_u_34 = p6[v33]
		p6[v33] = function(p35, ...)
			-- upvalues: (copy) v_u_34
			if p35.mobileHud then
				p35.mobileHud.root.Visible = false
			end
			return v_u_34(p35, ...)
		end
	end
	local v_u_36 = p6.Render
	function p6.Render(p37, p38) -- name: Render
		-- upvalues: (copy) v_u_36
		v_u_36(p37, p38)
		if p37.mobileHud then
			local v39 = p37.mobileHud.root
			local v40 = p37.mobileHud.ready
			if v40 then
				v40 = not p37.overlay
			end
			v39.Visible = v40
		end
		if p37.mobileHud and not p37.overlay then
			local v41 = p37.mobileHud
			v41.notice.Text = p37.toast.Visible and p37.toast.Text or p37.battleHint.Text
			v41.notice.Visible = v41.notice.Text ~= ""
			p37.toast.Visible = false
			p37.battleHint.Visible = false
		end
	end
	local v_u_42 = p6.HUD
	function p6.HUD(p_u_43) -- name: HUD
		-- upvalues: (copy) v_u_42, (ref) v_u_1, (ref) v_u_5, (ref) v_u_2, (ref) v_u_3
		v_u_42(p_u_43)
		local v44 = p_u_43.mobileGearActions
		if v44 and (v44.root == p_u_43.overlay and p_u_43.b) then
			for _, v45 in ipairs(v44.rows) do
				local v46 = nil
				for _, v47 in ipairs(p_u_43.b.units) do
					if v47.id ~= "H" .. v45.slot then
						continue
					end
					v46 = v47
				end
				local v48 = v_u_1.CombatGear(v46, v45.gearSlot)
				local v49
				if v48 then
					v49 = v_u_1.GearById[v48.def]
				else
					v49 = v48
				end
				if not (v49 and (v49.ability and v45.button.Parent)) then
					break
				end
				local v50 = (v48.ready or 0) - p_u_43.b.time
				local v51 = math.ceil(v50)
				local v52 = math.max(0, v51)
				v45.button.Text = v49.ability .. "\n" .. (v52 > 0 and v52 .. "s" or "READY")
			end
		end
		if p_u_43.p then
			local v53 = p_u_43.gui.AbsoluteSize
			if p_u_43:UseCompactLayout() then
				local v54 = p_u_43.p
				local v55 = p_u_43.b
				local v56 = not v54.onboarding or v54.onboarding.done
				for _, v57 in ipairs(v_u_5) do
					local v58 = p_u_43.canvas:FindFirstChild(v57)
					if not v58 then
						continue
					end
					v58.Visible = false
				end
				p_u_43.status.Visible = p_u_43.save == "SAVE RETRY"
				local v59 = p_u_43.mobileHud
				if not v59 or (v59.w ~= v53.X or v59.h ~= v53.Y) then
					if v59 then
						v59.root:Destroy()
					end
					local v60 = v53.X
					local v61 = v53.Y
					local v62 = Instance.new("Frame")
					v62.Name = "NativeBattleHUD"
					v62.BorderSizePixel = 0
					v62.BackgroundTransparency = 1
					v62.Size = UDim2.fromOffset(v60, v61)
					v62.ZIndex = 40
					v62.Parent = p_u_43.gui
					v59 = {
						["root"] = v62,
						["w"] = v60,
						["h"] = v61,
						["cards"] = {}
					}
					p_u_43.mobileHud = v59
					local v63 = v60 - 192
					local v64 = 168
					local v65 = { v63 * 140 / 513, v63 * 150 / 513, v63 * 223 / 513 }
					local v66 = v_u_2.Panel(v62, "MobileLevel", v64, 4, v65[1], 36, v_u_3.gold)
					local v67 = v_u_3.gold
					local v68 = v_u_2.Text(v66, "", 3, -1, 58, 23, 17, v67, nil)
					v68.TextSize = 17
					v59.level = v68
					local v69 = v65[1] - 76
					local v70 = v_u_3.silver
					local v71 = Enum.TextXAlignment.Right
					local v72 = v_u_2.Text(v66, "", 62, 0, v69, 20, 14, v70, v71)
					v72.TextSize = 14
					v59.xp = v72
					local _, v73 = v_u_2.Bar(v66, 2, 18, v65[1] - 16, 6, 0, 1, v_u_3.purple)
					v59.xpFill = v73
					v59.xpWidth = v65[1] - 20
					local v74 = v64 + (v65[1] + 8)
					local v75 = v_u_2.Panel(v62, "MobileWave", v74, 4, v65[2], 36, v_u_3.gold)
					local v76 = v65[2] - 18
					local v77 = v_u_3.cyan
					local v78 = Enum.TextXAlignment.Center
					local v79 = v_u_2.Text(v75, "", 3, -2, v76, 21, 16, v77, v78)
					v79.TextSize = 16
					v59.wave = v79
					local v80 = v65[2] - 18
					local v81 = v_u_3.gold
					local v82 = Enum.TextXAlignment.Center
					local v83 = v_u_2.Text(v75, "", 3, 15, v80, 18, 13, v81, v82)
					v83.TextSize = 13
					v59.boss = v83
					local v84 = v74 + (v65[2] + 8)
					local v85 = v_u_2.Panel(v62, "MobileCash", v84, 4, v65[3], 36, v_u_3.gold)
					local v86 = (v65[3] - 12) / 2
					v_u_2.Gem(v85, true, 1, 0, 23)
					local v87 = v86 - 31
					local v88 = v_u_3.pink
					local v89 = v_u_2.Text(v85, "", 27, 0, v87, 24, 16, v88, nil)
					v89.TextSize = 16
					v59.paid = v89
					v_u_2.Gem(v85, false, v86, 0, 23)
					local v90 = v86 + 26
					local v91 = v86 - 29
					local v92 = v_u_3.cyan
					local v93 = v_u_2.Text(v85, "", v90, 0, v91, 24, 16, v92, nil)
					v93.TextSize = 16
					v59.gems = v93
					local v94 = {
						{
							"MENU",
							78,
							function()
								-- upvalues: (copy) p_u_43
								p_u_43:More()
							end,
							v_u_3.blue
						},
						{
							"HUNTERS",
							100,
							function()
								-- upvalues: (copy) p_u_43
								p_u_43:Heroes()
							end,
							v_u_3.purple
						},
						{
							"BAG",
							76,
							function()
								-- upvalues: (copy) p_u_43
								p_u_43:Inventory()
							end,
							v_u_3.orange
						},
						{
							"PAUSE",
							92,
							function()
								-- upvalues: (copy) p_u_43
								p_u_43:Request("Pause")
							end,
							v_u_3.purple
						},
						{
							"1x",
							70,
							function()
								-- upvalues: (copy) p_u_43, (ref) v_u_1
								p_u_43:Request("Setting", {
									["key"] = "speed",
									["value"] = nil,
									["value"] = v_u_1.NextSpeed(p_u_43.p, p_u_43:ControlValue("speed"))
								})
							end,
							v_u_3.cyan
						},
						{
							"AUTO",
							96,
							function()
								-- upvalues: (copy) p_u_43
								p_u_43:Request("Setting", {
									["key"] = "auto",
									["value"] = nil,
									["value"] = not p_u_43:ControlValue("auto")
								})
							end,
							v_u_3.green
						},
						{
							"SUMMON",
							129,
							function()
								-- upvalues: (copy) p_u_43
								p_u_43:Summon()
							end,
							v_u_3.gold
						}
					}
					local v95 = (v60 - 64) / 641
					local v96 = 8
					for v97, v98 in ipairs(v94) do
						local v99 = v98[2] * v95
						local v100 = v_u_2.Button(v62, v98[1], v96, 44, v99, 56, v98[3], v98[4], "MobileBattleAction" .. v97)
						v100.TextSize = 16
						v59["button" .. v97] = v100
						v96 = v96 + (v99 + 8)
					end
					require(script.Parent.LootNotices).Bind(p_u_43, v62:FindFirstChild("MobileBattleAction1"), "mobileMore", 16, -5, 6)
					local v101 = require(script.Parent.LootNotices)
					for v102, v103 in pairs({
						[2] = "HUNTERS",
						[3] = "BAG",
						[7] = "SUMMON"
					}) do
						v101.Bind(p_u_43, v62:FindFirstChild("MobileBattleAction" .. v102), v103, 16, -5, 6)
					end
					local v104 = v60 - 16
					local v105 = v_u_3.cyan
					local v106 = Enum.TextXAlignment.Center
					local v107 = v_u_2.Text(v62, "", 8, 103, v104, 28, 17, v105, v106)
					v107.TextSize = 17
					v59.notice = v107
					local v108, v109 = v_u_2.FoodHUD(v62, p_u_43, true)
					v59.food = v108
					v59.timer = v109
					v59.timer.Position = UDim2.fromOffset(8, 103)
					local v110 = (v60 - 40) / 4
					for v_u_111 = 1, 4 do
						local v112, v113 = v_u_2.Button(v62, "", 8 + (v_u_111 - 1) * (v110 + 8), v61 - 94, v110, 90, function()
							-- upvalues: (copy) p_u_43, (copy) v_u_111
							p_u_43:TapCard(v_u_111)
						end, v_u_3.cyan, "MobileHeroSlot" .. v_u_111)
						local v114 = v_u_2.Portrait(v113, "shadow", 1, 0, 44, false)
						local v115 = v110 - 64
						local v116 = v_u_3.silver
						local v117 = v_u_2.Text(v113, "", 48, -1, v115, 22, 14, v116, nil)
						v117.TextSize = 14
						local v118 = v_u_3.muted
						local v119 = Enum.TextXAlignment.Center
						local v120 = v_u_2.Text(v113, "", 1, 48, 43, 20, 14, v118, v119)
						v120.TextSize = 14
						local v121, v122 = v_u_2.Bar(v113, 48, 43, v110 - 67, 15, 1, 1, v_u_3.green)
						local v123 = v110 - 67
						local v124 = v_u_3.silver
						local v125 = Enum.TextXAlignment.Center
						local v126 = v_u_2.Text(v121, "", 0, -2, v123, 20, 14, v124, v125)
						v126.TextSize = 14
						local _, v127 = v_u_2.Bar(v113, 48, 62, v110 - 67, 8, 0, 100, v_u_3.cyan)
						v59.cards[v_u_111] = {
							["shell"] = v113.Parent.Parent.Parent,
							["button"] = v112,
							["face"] = v113,
							["portrait"] = v114,
							["name"] = v117,
							["level"] = v120,
							["hp"] = v126,
							["hpFill"] = v122,
							["enFill"] = v127,
							["width"] = v110 - 71
						}
					end
				end
				v59.ready = v56
				local v128 = v59.root
				if v56 then
					v56 = not p_u_43.overlay
				end
				v128.Visible = v56
				p_u_43.hudControlsReady = nil
				local v129 = v59.food(v54, v59.root.Visible) and 156 or 0
				v59.notice.Position = UDim2.fromOffset(8 + v129, 103)
				v59.notice.Size = UDim2.fromOffset(v59.w - 16 - v129, 28)
				v59.notice.TextScaled = true
				v59.level.Text = "LV " .. v54.level
				local v130 = v59.xp
				local v131 = v54.xp / v_u_1.PlayerNeed(v54.level) * 100
				v130.Text = math.floor(v131) .. "% XP"
				local v132 = v59.xpFill
				local v133 = UDim2.fromOffset
				local v134 = v59.xpWidth
				local v135 = v54.xp / v_u_1.PlayerNeed(v54.level)
				v132.Size = v133(v134 * math.clamp(v135, 0, 1), 2)
				v59.wave.Text = p_u_43.wave.Text
				v59.boss.Text = v55 and (p_u_43.bossInfo.Text or "PLAY") or "PLAY"
				v59.paid.Text = v_u_2.Number(v54.paidGems or 0)
				v59.gems.Text = v_u_2.Number(v54.gems)
				v59.button4.Text = v55 and (v55.paused and "RESUME" or "PAUSE") or "PLAY"
				v59.button5.Text = p_u_43.speed.Text
				v59.button6.Text = v55 and p_u_43.auto.Text == "AUTO" and "AUTO ON" or ((v55 or not p_u_43:ControlValue("auto")) and "AUTO OFF" or "AUTO ON")
				for v136, v137 in ipairs(v59.cards) do
					local v138 = nil
					for _, v139 in ipairs(v55 and (v55.units or {}) or {}) do
						if v139.id ~= "H" .. v136 then
							continue
						end
						v138 = v139
					end
					local v140
					if v138 then
						v140 = v138.key
					else
						v140 = v138
					end
					local v141 = v138 and v138.loadout
					if not v141 then
						if v140 then
							v141 = v54.heroes[v140]
						else
							v141 = v140
						end
					end
					local v142
					if v140 then
						v142 = v_u_1.Heroes[v140]
					else
						v142 = v140
					end
					local v143 = v137.shell
					local v144
					if v55 == nil or v142 == nil then
						v144 = false
					else
						v144 = v141 ~= nil
					end
					v143.Visible = v144
					if not (v142 and v141) then
						break
					end
					local v145
					if v138 and v138.awake ~= nil then
						v145 = v138.awake
					else
						v145 = v141.awake
					end
					if not v137.awakeTag then
						local v146 = v137.face
						local v147 = v_u_3.gold
						local v148 = Enum.TextXAlignment.Center
						local v149 = v_u_2.Text(v146, "AWK", 1, 30, 41, 16, 13, v147, v148)
						v149.TextSize = 13
						v149.Name = "AwakeTag"
						v149.ZIndex = v137.portrait.ZIndex + 4
						v149.BackgroundTransparency = 1
						v137.awakeTag = v149
					end
					if not v137.gradeTag then
						local v150 = v137.face
						local v151 = v_u_3.gold
						local v152 = Enum.TextXAlignment.Center
						local v153 = v_u_2.Text(v150, "", 1, 60, 43, 18, 13, v151, v152)
						v153.TextSize = 13
						v153.Name = "ActiveGrade"
						v153.ZIndex = v137.awakeTag.ZIndex
						v153.BackgroundTransparency = 1
						v137.gradeTag = v153
					end
					v137.gradeTag.Visible = (v141.grade or 0) > 0
					v137.gradeTag.Text = "+" .. (v141.grade or 0)
					v137.gradeTag.TextColor3 = v141.grade == 5 and v_u_3.gold or v_u_3.cyan
					v137.awakeTag.Visible = v145 == true
					v_u_2.HudCrest(v137, v141.crest, true)
					v_u_2.UpdatePortrait(v137.portrait, v140, v145, nil, v138.look)
					v137.name.Text = v_u_2.DivineView.title("hero", v140, v142.shortName or v142.name)
					v137.level.Text = "L" .. (v_u_1.DisplayHunterLevel(v54, v138, v140) or v141.level)
					local v154 = v140 .. tostring(v145)
					if v137.badgeKey ~= v154 then
						if v137.badges then
							v137.badges:Destroy()
						end
						v137.badges = v_u_2.Badges(v137.face, v140, v145, 48, 21, 15)
						v137.badges.ExplainBadges:Destroy()
						v137.badgeKey = v154
					end
					local v155 = v138 and (v138.hp or 0) or 0
					local v156 = v138 and (v138.maxHp or 1) or 1
					local v157 = v138 and v138.energy or 0
					v137.hp.Text = v_u_2.Number(v155)
					local v158 = v137.hpFill
					local v159 = UDim2.fromOffset
					local v160 = v137.width
					local v161 = v155 / v156
					v158.Size = v159(v160 * math.clamp(v161, 0, 1), 11)
					local v162 = v137.enFill
					local v163 = UDim2.fromOffset
					local v164 = v137.width
					local v165 = v157 / 100
					v162.Size = v163(v164 * math.clamp(v165, 0, 1), 4)
					v137.name.TextColor3 = v157 >= 100 and v_u_3.gold or v_u_3.silver
				end
			else
				if p_u_43.mobileHud then
					p_u_43.mobileHud.root:Destroy()
					p_u_43.mobileHud = nil
				end
				for _, v166 in ipairs({ "Level", "Wave", "Currencies" }) do
					local v167 = p_u_43.canvas:FindFirstChild(v166)
					if not v167 then
						continue
					end
					v167.Visible = true
				end
				p_u_43.status.Visible = p_u_43.save == "SAVE RETRY"
				p_u_43.battleHint.Visible = true
			end
		else
			return
		end
	end
end
return v4
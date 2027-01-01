-- Path : ReplicatedStorage.ManhwaPixel.MobileUtilities
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
return {
	["Attach"] = function(p4) -- name: Attach
		-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
		local v_u_5 = p4.Settings
		function p4.Settings(p_u_6) -- name: Settings
			-- upvalues: (copy) v_u_5, (ref) v_u_3, (ref) v_u_2
			if not p_u_6:UseCompactLayout() then
				return v_u_5(p_u_6)
			end
			local v7 = p_u_6.mobileSettingsList and p_u_6.mobileSettingsList.Parent and (p_u_6.mobileSettingsList.CanvasPosition.Y or 0) or 0
			local v8, v9, v10 = p_u_6:MobileModal("SETTINGS / AUDIO & DISPLAY")
			p_u_6.mobileSettingsList = v9
			local v11 = v10 - 24
			local v12 = v_u_3.blue
			local v13, _ = v_u_2.Button(v8, "< MORE", 12, 102, v11, 56, function()
				-- upvalues: (copy) p_u_6
				p_u_6:More()
			end, v12, "MobileUtilityBack")
			v13.TextSize = 18
			p_u_6.modalPage = "settings_mobile"
			local v14 = (v10 - 42) / 2
			local v15 = 0
			for _, v16 in ipairs({
				{ "auto", "AUTO SPECIALS" },
				{ "fx", "BATTLE EFFECTS" },
				{ "nums", "DAMAGE NUMBERS" },
				{ "shake", "CAMERA SHAKE" },
				{ "flash", "IMPACT FLASH" },
				{ "cutin", "SPECIAL BANNERS" },
				{ "sfx", "SOUND EFFECTS" },
				{ "music", "BACKGROUND MUSIC" },
				{ "ambience", "AMBIENCE" }
			}) do
				local v_u_17 = v16[1]
				local v18 = v16[2]
				local v19 = v10 - 232
				local v20 = v_u_3.silver
				v_u_2.Text(v9, v18, 6, v15, v19, 50, 18, v20).TextSize = 18
				local v21 = p_u_6.p.settings[v_u_17] and "ON" or "OFF"
				local v22 = v10 - 206
				local v23 = p_u_6.p.settings[v_u_17] and v_u_3.green or v_u_3.line
				local v24 = "MobileToggle_" .. v_u_17
				local v25, _ = v_u_2.Button(v9, v21, v22, v15, 174, 56, function()
					-- upvalues: (copy) p_u_6, (copy) v_u_17
					p_u_6:Request("Setting", {
						["key"] = v_u_17,
						["value"] = not p_u_6.p.settings[v_u_17]
					}, function()
						-- upvalues: (ref) p_u_6
						p_u_6:Settings()
					end)
				end, v23, v24)
				v25.TextSize = 18
				v15 = v15 + 68
			end
			for _, v26 in ipairs({
				{ "musicVolume", "MUSIC" },
				{ "sfxVolume", "SFX" },
				{ "ambienceVolume", "AMBIENCE" }
			}) do
				local v_u_27 = v26[1]
				local v_u_28 = p_u_6.p.settings[v_u_27]
				local v29 = v26[2] .. " VOLUME / " .. v_u_28 .. " OF 10"
				local v30 = v10 - 52
				local v31 = v_u_3.cyan
				v_u_2.Text(v9, v29, 6, v15, v30, 32, 19, v31).TextSize = 19
				local v32 = v15 + 42
				local v33 = v_u_28 > 0 and (function()
					-- upvalues: (copy) p_u_6, (copy) v_u_27, (copy) v_u_28
					p_u_6:Request("Setting", {
						["key"] = v_u_27,
						["value"] = v_u_28 - 1
					}, function()
						-- upvalues: (ref) p_u_6
						p_u_6:Settings()
					end)
				end or nil) or nil
				local v34 = v_u_28 > 0 and v_u_3.line or v_u_3.bg
				local v35 = "MobileVolumeDown_" .. v_u_27
				local v36, _ = v_u_2.Button(v9, "- LOWER", 0, v32, v14, 56, v33, v34, v35)
				v36.TextSize = 18
				local v37 = v14 + 10
				local v38 = v_u_28 < 10 and (function()
					-- upvalues: (copy) p_u_6, (copy) v_u_27, (copy) v_u_28
					p_u_6:Request("Setting", {
						["key"] = v_u_27,
						["value"] = v_u_28 + 1
					}, function()
						-- upvalues: (ref) p_u_6
						p_u_6:Settings()
					end)
				end or nil) or nil
				local v39 = v_u_28 < 10 and v_u_3.blue or v_u_3.bg
				local v40 = "MobileVolumeUp_" .. v_u_27
				local v41, _ = v_u_2.Button(v9, "+ LOUDER", v37, v32, v14, 56, v38, v39, v40)
				v41.TextSize = 18
				v15 = v32 + 76
			end
			local v42 = v10 - 52
			local v43 = v_u_3.muted
			v_u_2.Text(v9, "BATTLE SPEED: 1x / 2x. MUSIC KEEPS ITS ORIGINAL TEMPO.", 6, v15, v42, 76, 17, v43).TextSize = 17
			v9.CanvasSize = UDim2.fromOffset(0, v15 + 88)
			local v44 = Vector2.new
			local v45 = v15 + 88 - v9.AbsoluteSize.Y
			local v46 = math.max(0, v45)
			v9.CanvasPosition = v44(0, (math.clamp(v7, 0, v46)))
			function p_u_6.nativeReflow()
				-- upvalues: (copy) p_u_6
				p_u_6:Settings()
			end
		end
		local v_u_47 = p4.Codes
		function p4.Codes(p_u_48) -- name: Codes
			-- upvalues: (copy) v_u_47, (ref) v_u_3, (ref) v_u_2
			if not p_u_48:UseCompactLayout() then
				return v_u_47(p_u_48)
			end
			local v49, v50, v51 = p_u_48:MobileModal("CODES")
			local v52 = v51 - 24
			local v53 = v_u_3.blue
			local v54, _ = v_u_2.Button(v49, "< MORE", 12, 102, v52, 56, function()
				-- upvalues: (copy) p_u_48
				p_u_48:More()
			end, v53, "MobileUtilityBack")
			v54.TextSize = 18
			p_u_48.modalPage = "codes_mobile"
			local v55 = v51 - 52
			local v56 = v_u_3.gold
			v_u_2.Text(v50, "REDEEM YOUR REWARD", 6, 0, v55, 42, 23, v56).TextSize = 23
			local v_u_57 = v_u_2.Input(v50, "ENTER CODE", 0, 58, v51 - 32, 64)
			v_u_57.TextSize = 20
			v_u_57.Text = p_u_48.mobileCodeDraft or ""
			v_u_57:GetPropertyChangedSignal("Text"):Connect(function()
				-- upvalues: (copy) p_u_48, (copy) v_u_57
				p_u_48.mobileCodeDraft = v_u_57.Text
			end)
			local v58 = v51 - 32
			local v59 = v_u_3.purple
			local v60, _ = v_u_2.Button(v50, "REDEEM", 0, 140, v58, 56, function()
				-- upvalues: (copy) v_u_57, (copy) p_u_48
				v_u_57:ReleaseFocus()
				p_u_48:Request("Code", {
					["code"] = v_u_57.Text
				}, function()
					-- upvalues: (ref) p_u_48
					p_u_48.mobileCodeDraft = ""
					p_u_48:Codes()
				end)
			end, v59, "MobileRedeemCode")
			v60.TextSize = 18
			local v61 = v51 - 52
			local v62 = v_u_3.cyan
			v_u_2.Text(v50, "STARTER CODE: FIRSTGATE", 6, 218, v61, 45, 18, v62).TextSize = 18
			v50.CanvasSize = UDim2.fromOffset(0, 280)
			function p_u_48.nativeReflow()
				-- upvalues: (copy) p_u_48
				p_u_48:Codes()
			end
		end
		local v_u_63 = p4.Help
		function p4.Help(p_u_64) -- name: Help
			-- upvalues: (copy) v_u_63, (ref) v_u_3, (ref) v_u_2
			if not p_u_64:UseCompactLayout() then
				return v_u_63(p_u_64)
			end
			local v65, v66, v67 = p_u_64:MobileModal("HELP / HUNTER GUIDE")
			local v68 = v67 - 24
			local v69 = v_u_3.blue
			local v70, _ = v_u_2.Button(v65, "< MORE", 12, 102, v68, 56, function()
				-- upvalues: (copy) p_u_64
				p_u_64:More()
			end, v69, "MobileUtilityBack")
			v70.TextSize = 18
			p_u_64.modalPage = "help_mobile"
			local v71 = 0
			for _, v72 in ipairs(p_u_64:HelpTopics()) do
				local v73 = v72[1]
				local v74 = v67 - 48
				local v75 = v_u_3.cyan
				v_u_2.Text(v66, v73, 5, v71, v74, 34, 21, v75).TextSize = 21
				local v76 = v71 + 44
				local v77 = v72[2]
				local v78 = v67 - 48
				local v79 = v_u_3.silver
				local v80 = v_u_2.Text(v66, v77, 5, v76, v78, 20, 18, v79)
				v80.TextSize = 18
				v80.TextYAlignment = Enum.TextYAlignment.Top
				v80.AutomaticSize = Enum.AutomaticSize.Y
				local v81 = #v72[2]
				local v82 = (v67 - 48) / 12
				local v83 = math.floor(v82)
				local v84 = v81 / math.max(24, v83)
				local v85 = math.ceil(v84) * 25
				v71 = v76 + (math.max(76, v85) + 26)
			end
			v66.CanvasSize = UDim2.fromOffset(0, v71 + 10)
			function p_u_64.nativeReflow()
				-- upvalues: (copy) p_u_64
				p_u_64:Help()
			end
		end
		local v_u_86 = p4.Rankings
		function p4.Rankings(p_u_87) -- name: Rankings
			-- upvalues: (copy) v_u_86, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
			if not p_u_87:UseCompactLayout() then
				return v_u_86(p_u_87)
			end
			local v88, v89, v90 = p_u_87:MobileModal("RANKINGS / THIS SERVER")
			local v91 = v90 - 24
			local v92 = v_u_3.blue
			local v93, _ = v_u_2.Button(v88, "< MORE", 12, 102, v91, 56, function()
				-- upvalues: (copy) p_u_87
				p_u_87:More()
			end, v92, "MobileUtilityBack")
			v93.TextSize = 18
			p_u_87.modalPage = "rankings_mobile"
			local v94 = p_u_87.p
			local v95 = {
				{
					["name"] = game.Players.LocalPlayer.DisplayName,
					["id"] = v94.userId,
					["best"] = v94.best,
					["level"] = v94.level,
					["power"] = v_u_1.TeamPower(v94)
				}
			}
			for _, v96 in ipairs((p_u_87.social or {}).players or {}) do
				table.insert(v95, v96)
			end
			table.sort(v95, function(p97, p98)
				return p97.best > p98.best
			end)
			for v99, v100 in ipairs(v95) do
				local v101 = v_u_2.Panel(v89, "MobileRank_" .. v99, 0, (v99 - 1) * 126, v90 - 32, 116, v99 == 1 and v_u_3.gold or v_u_3.line)
				local v102 = v99 .. ". " .. v100.name
				local v103 = v90 - 78
				local v104 = v_u_3.silver
				v_u_2.Text(v101, v102, 9, 4, v103, 38, 21, v104).TextSize = 21
				local v105 = "BEST WAVE " .. v100.best .. " / LEVEL " .. v100.level
				local v106 = v90 - 78
				local v107 = v_u_3.cyan
				v_u_2.Text(v101, v105, 9, 45, v106, 27, 17, v107).TextSize = 17
				local v108 = "TEAM POWER " .. v_u_2.Number(v100.power)
				local v109 = v90 - 78
				local v110 = v_u_3.purple
				v_u_2.Text(v101, v108, 9, 77, v109, 26, 17, v110).TextSize = 17
			end
			v89.CanvasSize = UDim2.fromOffset(0, #v95 * 126 + 8)
			function p_u_87.nativeReflow()
				-- upvalues: (copy) p_u_87
				p_u_87:Rankings()
			end
		end
		local v_u_111 = p4.Rewards
		function p4.Rewards(p_u_112) -- name: Rewards
			-- upvalues: (copy) v_u_111, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1
			if not p_u_112:UseCompactLayout() then
				return v_u_111(p_u_112)
			end
			local v113, v114, v115 = p_u_112:MobileModal("REWARDS / DAILY MISSIONS")
			local v116 = v115 - 24
			local v117 = v_u_3.blue
			local v118, _ = v_u_2.Button(v113, "< MORE", 12, 102, v116, 56, function()
				-- upvalues: (copy) p_u_112
				p_u_112:More()
			end, v117, "MobileUtilityBack")
			v118.TextSize = 18
			p_u_112.modalPage = "rewards_mobile"
			v_u_1.WatchGemPreview(p_u_112, function()
				-- upvalues: (copy) p_u_112
				p_u_112:Rewards()
			end, true)
			local v119 = p_u_112.p
			local _ = (v115 - 42) / 2
			local v120 = os.time() / 86400
			local v121 = math.floor(v120) == v119.dailyDay
			local v122 = 0
			local v123 = v121 and "DAILY CLAIMED" or "CLAIM DAILY / DAY " .. v119.dailyStreak % 5 + 1
			local v124 = v115 - 32
			local v125 = v121 and v_u_3.line or v_u_3.gold
			local v126, _ = v_u_2.Button(v114, v123, 0, v122, v124, 56, not v121 and (function()
				-- upvalues: (copy) p_u_112
				p_u_112:Request("Daily", {}, function()
					-- upvalues: (ref) p_u_112
					p_u_112:Rewards()
				end)
			end or nil) or nil, v125, "MobileClaimDaily")
			v126.TextSize = 18
			local v127 = v122 + 76
			local v128 = v119.offline
			local v129 = v128 and ("OFFLINE: +" .. v_u_2.Integer(v_u_1.BlueGems(p_u_112.p, v128.gems)) .. " GEMS / +" .. v128.ore .. " ORE / +" .. v128.eggs .. " EGGS" or "NO OFFLINE LOOT WAITING") or "NO OFFLINE LOOT WAITING"
			local v130 = v115 - 48
			local v131 = v_u_3.muted
			v_u_2.Text(v114, v129, 5, v127, v130, 60, 17, v131).TextSize = 17
			local v132 = v127 + 70
			local v133 = v115 - 32
			local v134 = v128 and v_u_3.purple or v_u_3.line
			local v135, _ = v_u_2.Button(v114, v128 and "CLAIM OFFLINE LOOT" or "OFFLINE LOOT EMPTY", 0, v132, v133, 56, v128 and (function()
				-- upvalues: (copy) p_u_112
				p_u_112:Request("Offline", {}, function()
					-- upvalues: (ref) p_u_112
					p_u_112:Rewards()
				end)
			end or nil) or nil, v134, "MobileClaimOffline")
			v135.TextSize = 18
			local v136 = v132 + 76
			for _, v_u_137 in ipairs(v_u_1.Missions) do
				local v138 = v119.mission[v_u_137.id] or 0
				local v139 = v119.missionClaims[v_u_137.id]
				local v140
				if v_u_137.need <= v138 then
					v140 = not v139
				else
					v140 = false
				end
				local v141 = v_u_2.Panel(v114, "MobileMission_" .. v_u_137.id, 0, v136, v115 - 32, 150, v_u_3.blue)
				local v142 = v_u_137.name
				local v143 = v_u_137.need
				local v144 = v142 .. " / " .. math.min(v138, v143) .. " OF " .. v_u_137.need
				local v145 = v115 - 72
				local v146 = v_u_3.silver
				v_u_2.Text(v141, v144, 8, 4, v145, 40, 18, v146).TextSize = 18
				v_u_2.Bar(v141, 8, 49, v115 - 72, 10, v138, v_u_137.need, v_u_3.cyan)
				local v147 = v139 and "CLAIMED" or (v140 and ("CLAIM " .. v_u_1.BlueGems(p_u_112.p, v_u_137.reward) .. " GEMS" or "IN PROGRESS") or "IN PROGRESS")
				local v148 = v115 - 56
				local v149 = v140 and v_u_3.green or v_u_3.line
				local v150 = "MobileClaimMission_" .. v_u_137.id
				local v151, _ = v_u_2.Button(v141, v147, 6, 74, v148, 56, v140 and (function()
					-- upvalues: (copy) p_u_112, (copy) v_u_137
					p_u_112:Request("Mission", {
						["id"] = v_u_137.id
					}, function()
						-- upvalues: (ref) p_u_112
						p_u_112:Rewards()
					end)
				end or nil) or nil, v149, v150)
				v151.TextSize = 18
				v136 = v136 + 162
			end
			local v152 = "ALL FIVE MISSIONS: +" .. v_u_1.BlueGems(v119, v_u_1.PersonalQuests.daily.bonus) .. " GEMS / +1 PET EGG"
			local v153 = v115 - 48
			local v154 = v_u_3.gold
			v_u_2.Text(v114, v152, 5, v136, v153, 70, 18, v154).TextSize = 18
			local v155 = v136 + 82
			local v156 = v115 - 32
			local v157 = v_u_3.purple
			local v158, _ = v_u_2.Button(v114, "COLLECTION REWARDS / HUNTER INDEX", 0, v155, v156, 56, function()
				-- upvalues: (copy) p_u_112
				p_u_112:Index()
			end, v157, "MobileCollectionRewards")
			v158.TextSize = 18
			local v159 = v155 + 68
			local v160 = v115 - 32
			local v161 = v_u_3.blue
			local v162, _ = v_u_2.Button(v114, "REDEEM CODES", 0, v159, v160, 56, function()
				-- upvalues: (copy) p_u_112
				p_u_112:Codes()
			end, v161, "MobileRewardCodes")
			v162.TextSize = 18
			local v163 = v159 + 74
			v114.CanvasSize = UDim2.fromOffset(0, v163)
			function p_u_112.nativeReflow()
				-- upvalues: (copy) p_u_112
				p_u_112:Rewards()
			end
		end
	end
}
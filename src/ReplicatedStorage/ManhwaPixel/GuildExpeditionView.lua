-- Path : ReplicatedStorage.ManhwaPixel.GuildExpeditionView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_1.Expeditions
local v_u_5 = v_u_2.C
local v6 = {}
local function v_u_8(p7) -- name: loot
	-- upvalues: (copy) v_u_2
	return v_u_2.Integer(p7.gems) .. " GEMS  /  " .. v_u_2.Integer(p7.ore) .. " ORE\n" .. p7.tokens .. " TOKENS  /  " .. p7.rank .. " RANK XP\n" .. v_u_2.Integer(p7.xp) .. " XP PER HUNTER" .. (p7.egg > 0 and "  /  PET EGG" or "") .. (p7.beastEgg > 0 and "  /  BEAST EGG" or "")
end
function v6.Show(p_u_9, p_u_10, p_u_11) -- name: Show
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5, (copy) v_u_2, (copy) v_u_8
	local v_u_12 = p_u_9.p
	local v13 = workspace:GetServerTimeNow()
	local v14 = math.floor(v13)
	local v_u_15 = v_u_4.Board(v_u_12, v14)
	local v16 = v_u_12.guildExpeditions or {}
	local v17 = v_u_4.Rank(v_u_12)
	local v18 = v_u_1.HasPass(v_u_12, "vip") and 4 or 3
	local v_u_19 = p_u_9.expeditionQuest
	if v_u_12.guildId == "" or v_u_19 and v_u_15.used[tostring(v_u_19)] then
		p_u_9.expeditionQuest = nil
		v_u_19 = nil
	end
	if v_u_19 then
		local v20 = v_u_4.Quests[v_u_19]
		local v_u_21 = p_u_9.expeditionCrew or {}
		p_u_9.expeditionCrew = v_u_21
		local v_u_22 = v_u_12.expeditionLocks or {}
		for v23 = #v_u_21, 1, -1 do
			if not v_u_22[v_u_21[v23]] then
				continue
			end
			table.remove(v_u_21, v23)
		end
		v_u_3.Text(p_u_10, "ExpeditionSelectTitle", "CHOOSE 1 TO 3 RESERVE HUNTERS", 16, 8, 516, 32, 20, v_u_5.gold)
		local v_u_24 = v_u_4.Target(v_u_15, v_u_19)
		local v25 = {}
		for _, v26 in ipairs(v_u_1.HeroOrder) do
			if not v_u_12.heroes[v26] or (not v_u_1.IsHeroEnabled(v26) or (table.find(v_u_12.teams[v_u_12.teamSlot], v26) or v_u_4.Away(v_u_12, v26))) then
				continue
			end
			table.insert(v25, v26)
		end
		table.sort(v25, function(p27, p28)
			-- upvalues: (copy) v_u_22, (ref) v_u_1, (copy) v_u_24
			if v_u_22[p27] ~= nil == (v_u_22[p28] ~= nil) then
				local v29 = v_u_1.HasElement(v_u_1.Heroes[p27], v_u_24)
				if v29 == v_u_1.HasElement(v_u_1.Heroes[p28], v_u_24) then
					return p27 < p28
				else
					return v29
				end
			else
				return not v_u_22[p27]
			end
		end)
		local v30 = v_u_2.Scroll
		local v31 = #v25 * 66
		local v32 = v30(p_u_10, 15, 48, 509, 302, (math.max(302, v31)))
		v32.Name = "ExpeditionBench"
		if #v25 == 0 then
			v_u_3.Text(v32, "NoBench", "UNEQUIP A HUNTER FROM YOUR ACTIVE TEAM TO DISPATCH THEM.", 18, 48, 462, 138, 20, v_u_5.muted)
		end
		for v33, v_u_34 in ipairs(v25) do
			local v35 = table.find(v_u_21, v_u_34)
			local v36 = v_u_1.Heroes[v_u_34]
			local v_u_37 = v_u_22[v_u_34]
			local _, v41 = v_u_3.Button(v32, "ExpeditionHunter_" .. v_u_34, "", 2, (v33 - 1) * 66, 487, 60, function()
				-- upvalues: (copy) v_u_37, (copy) p_u_9, (ref) v_u_4, (copy) v_u_21, (copy) v_u_34
				if v_u_37 then
					p_u_9:Toast(v_u_4.LockMessage(v_u_37), true)
				else
					local v38 = table.find(v_u_21, v_u_34)
					if v38 then
						table.remove(v_u_21, v38)
					else
						if #v_u_21 >= 3 then
							p_u_9:Toast("SELECT UP TO THREE HUNTERS")
							return
						end
						local v39 = v_u_21
						local v40 = v_u_34
						table.insert(v39, v40)
					end
					p_u_9:Guild()
				end
			end, v_u_37 and v_u_5.line or (v35 and v_u_5.green or v_u_5.panel:Lerp(v_u_5.bg, 0.23)))
			v_u_2.HunterTile(v41, "Portrait", v_u_34, v_u_12.heroes[v_u_34], 4, 1, 46, 0.67, v_u_1.HunterLook(v_u_12, v_u_34))
			v_u_3.Text(v41, "Name", v36.shortName or v36.name, 61, 0, 366, 28, 17, v_u_5.silver)
			if v_u_37 then
				v_u_3.Text(v41, "InfiniteLock", v_u_37 == 2 and "INFINITE / FALLEN" or "INFINITE / HP 25% OR LESS", 62, 26, 344, 21, 14, v_u_5.red)
			else
				v_u_3.Text(v41, "Level", "LV " .. v_u_12.heroes[v_u_34].level .. (v35 and "  /  SELECTED" or "") .. (v_u_1.HasElement(v36, v_u_24) and "  +10%" or ""), 62, 26, 344, 21, 14, v_u_1.HasElement(v36, v_u_24) and v_u_5.green or v_u_5.muted)
				v_u_2.Icon(v41, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_1.HasElement(v36, v_u_24) and v_u_24 and v_u_24 or v36.element], 416, 5, 39)
			end
		end
		v_u_3.Text(p_u_10, "ExpeditionName", v_u_4.Title(v_u_15, v_u_19), 547, 17, 420, 63, 25, v_u_5.gold)
		v_u_3.Text(p_u_10, "ExpeditionDuration", v20.hours .. (v20.hours == 1 and " HOUR  /  " or " HOURS  /  ") .. #v_u_21 .. " OF 3 SELECTED", 547, 83, 416, 46, 18, v_u_5.cyan)
		v_u_2.Icon(p_u_10, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_24], 547, 124, 37)
		v_u_3.Text(p_u_10, "MatchTarget", string.upper(v_u_24) .. "  /  +10% EACH", 594, 124, 365, 37, 18, v_u_5.green)
		local v42 = v17[3] + v_u_4.Match(v_u_15, v_u_19, v_u_21, v_u_1.Heroes)
		local v43 = v_u_1.BlueGems(v_u_12, 100 + v42) - 100
		local v44 = p_u_9.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\158\224\184\138\224\184\163 +" .. v43 .. "% / \224\185\129\224\184\163\224\185\136 +" .. v42 .. "%" or "GEMS +" .. v43 .. "% / ORE +" .. v42 .. "%"
		v_u_3.Text(p_u_10, "MatchReward", v44, 547, 165, 419, 29, 18, v_u_5.gold)
		local v45 = v_u_4.Quote(v_u_12, v_u_19, v_u_15, v_u_21, v_u_1.Heroes)
		for v46, v47 in ipairs(string.split(v_u_8(v45), "\n")) do
			v_u_3.Text(p_u_10, "ExpeditionLoot" .. v46, v47, 547, 193 + (v46 - 1) * 30, 419, 29, 16, v_u_5.silver)
		end
		v_u_3.Text(p_u_10, "ExpeditionLock", "DISPATCHED HUNTERS RETURN WHEN YOU COLLECT THEIR REWARDS.", 547, 285, 420, 58, 15, v_u_5.muted)
		v_u_3.Button(p_u_10, "ExpeditionBack", "BACK", 16, 353, 501, 54, function()
			-- upvalues: (copy) p_u_9
			p_u_9.expeditionQuest = nil
			p_u_9.expeditionCrew = nil
			p_u_9:Guild()
		end, v_u_5.line, 19)
		v_u_3.Button(p_u_10, "GuildDispatch", "DISPATCH", 542, 353, 426, 54, function()
			-- upvalues: (copy) v_u_21, (copy) p_u_11, (ref) v_u_19, (copy) v_u_15
			if #v_u_21 > 0 then
				p_u_11("GuildDispatch", {
					["quest"] = v_u_19,
					["week"] = v_u_15.week,
					["round"] = v_u_15.round,
					["crew"] = table.clone(v_u_21)
				})
			end
		end, #v_u_21 > 0 and v_u_5.green or v_u_5.line, 20)
	else
		v_u_3.Text(p_u_10, "WeeklyBoardTitle", "WEEKLY QUEST BOARD", 15, 6, 478, 34, 22, v_u_5.gold)
		local v48 = v17[3]
		local v49 = v_u_1.BlueGems(v_u_12, 100 + v48) - 100
		local v50 = p_u_9.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\158\224\184\138\224\184\163 +" .. v49 .. "% / \224\185\129\224\184\163\224\185\136 +" .. v48 .. "%" or "GEMS +" .. v49 .. "% / ORE +" .. v48 .. "%"
		v_u_3.Text(p_u_10, "DispatchRank", "RANK " .. v17[1] .. " / " .. (v_u_12.guildRankXP or 0) .. " XP / " .. v50, 15, 41, 486, 30, 15, v_u_5.muted)
		local v51 = true
		for v_u_52, v53 in ipairs(v_u_4.Quests) do
			local v_u_54 = v_u_15.used[tostring(v_u_52)]
			if not v_u_54 then
				v51 = false
			end
			local _, v55 = v_u_3.Button(p_u_10, "ExpeditionQuest" .. v_u_52, "", 16, 82 + (v_u_52 - 1) * 64, 482, 58, function()
				-- upvalues: (copy) v_u_12, (copy) v_u_54, (copy) p_u_9, (copy) v_u_52
				if v_u_12.guildId ~= "" and not v_u_54 then
					p_u_9.expeditionQuest = v_u_52
					p_u_9.expeditionCrew = {}
					p_u_9:Guild()
				end
			end, v_u_54 and v_u_5.line or v_u_5.blue)
			v_u_2.Icon(v55, v_u_1.Assets.Badges, v_u_1.ElementIcons[v_u_4.Target(v_u_15, v_u_52)], 5, 5, 36)
			v_u_3.Text(v55, "QuestTitle", v_u_4.Title(v_u_15, v_u_52), 48, 0, 313, 25, 17, v_u_5.silver)
			v_u_3.Text(v55, "QuestLoot", v_u_2.Integer(v_u_4.Quote(v_u_12, v_u_52).gems) .. " GEMS  /  " .. v53.tokens .. " TOKENS", 48, 25, 313, 20, 14, v_u_5.gold)
			v_u_3.Text(v55, "QuestLength", v_u_54 and "SENT" or v53.hours .. "H", 372, 3, 88, 38, 21, v_u_5.cyan, Enum.TextXAlignment.Right)
		end
		v_u_3.Button(p_u_10, "GuildNewBoard", "NEW BOARD", 16, 353, 482, 55, function()
			-- upvalues: (copy) p_u_11, (copy) v_u_15
			p_u_11("GuildNewBoard", {
				["week"] = v_u_15.week,
				["round"] = v_u_15.round
			})
		end, v51 and not next(v16) and v_u_5.green or v_u_5.line, 19)
		v_u_3.Text(p_u_10, "ActiveTitle", "ACTIVE EXPEDITIONS", 522, 6, 444, 34, 22, v_u_5.gold)
		v_u_3.Text(p_u_10, "OfflineClock", "TIMERS CONTINUE WHILE OFFLINE", 522, 41, 446, 29, 15, v_u_5.muted)
		local v_u_56 = {}
		for v_u_57 = 1, 4 do
			local v_u_58 = v16[tostring(v_u_57)]
			if v_u_58 then
				local _, v69 = v_u_3.Button(p_u_10, "GuildExpeditionSlot" .. v_u_57, "", 522, (v_u_57 - 1) * 64 + 82, 444, 58, function()
					-- upvalues: (copy) v_u_58, (copy) p_u_11, (copy) v_u_57, (copy) p_u_9
					local v59 = workspace:GetServerTimeNow()
					if math.floor(v59) >= v_u_58.finish then
						p_u_11("GuildExpeditionClaim", {
							["slot"] = v_u_57,
							["job"] = v_u_58.id
						})
					else
						local v60 = p_u_9
						local v61 = v_u_58.title
						local v62 = v_u_58.finish
						local v63 = workspace:GetServerTimeNow()
						local v64 = v62 - math.floor(v63)
						local v65 = string.format
						local v66 = v64 / 3600
						local v67 = math.floor(v66)
						local v68 = v64 / 60
						v60:Toast(v61 .. " / " .. v65("%02d:%02d:%02d", v67, math.floor(v68) % 60, v64 % 60))
					end
				end, v_u_58.finish <= v14 and v_u_5.green or v_u_5.purple)
				require(script.Parent.LootNotices).Bind(p_u_9, v69, "dispatch_" .. v_u_57, 22, -6, 6)
				v_u_3.Text(v69, "QuestName", v_u_58.title, 8, 0, 415, 25, 17, v_u_5.silver)
				local v70 = {
					["label"] = v_u_3.Text(v69, "Clock", "", 8, 25, 415, 20, 14, v_u_5.gold),
					["job"] = v_u_58
				}
				table.insert(v_u_56, v70)
			else
				v_u_3.Text(p_u_10, "EmptySlot" .. v_u_57, v_u_57 <= v18 and ("SLOT " .. v_u_57 .. "  /  AVAILABLE" or "SLOT 4  /  VIP") or "SLOT 4  /  VIP", 532, (v_u_57 - 1) * 64 + 83, 414, 55, 17, v_u_5.muted)
			end
		end
		v_u_3.Text(p_u_10, "DispatchHelp", "USE RESERVES. COLLECT A FINISHED SLOT TO RETURN ITS HUNTERS TO YOUR TEAM.", 525, 350, 438, 62, 15, v_u_5.muted)
		if #v_u_56 > 0 then
			task.spawn(function()
				-- upvalues: (copy) p_u_10, (copy) v_u_56
				while p_u_10.Parent do
					for _, v71 in ipairs(v_u_56) do
						local v72 = v71.job.finish
						local v73 = workspace:GetServerTimeNow()
						local v74 = v72 - math.floor(v73)
						local v75 = v71.label
						local v76
						if v74 <= 0 then
							v76 = "READY  /  TAP TO COLLECT"
						else
							local v77 = string.format
							local v78 = v74 / 3600
							local v79 = math.floor(v78)
							local v80 = v74 / 60
							v76 = "RETURNS IN " .. v77("%02d:%02d:%02d", v79, math.floor(v80) % 60, v74 % 60) .. "  /  " .. #v71.job.crew .. " HUNTERS"
						end
						v75.Text = v76
					end
					task.wait(1)
				end
			end)
		end
	end
end
return v6
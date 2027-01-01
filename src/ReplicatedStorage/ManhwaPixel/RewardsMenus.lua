-- Path : ReplicatedStorage.ManhwaPixel.RewardsMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.LootNotices)
local v_u_5 = v_u_2.C
local v6 = {}
local v_u_7 = v_u_3.Text
local v_u_8 = v_u_3.Button
local v_u_9 = v_u_3.Panel
local function v_u_16(p_u_10, p11) -- name: rewardPage
	-- upvalues: (copy) v_u_3, (copy) v_u_8, (copy) v_u_5, (copy) v_u_4
	local v12 = v_u_3.Page(p_u_10, "REWARDS", 960, 640, function()
		-- upvalues: (copy) p_u_10
		p_u_10:More()
	end)
	p_u_10.modalPage = "rewards_" .. p11
	p_u_10.rewardTab = p11
	for v13, v_u_14 in ipairs({
		{ "daily", "DAILY" },
		{ "quests", "QUESTS" },
		{ "collection", "COLLECTION" },
		{ "codes", "CODES" }
	}) do
		local _, v15 = v_u_8(v12, "RewardTab_" .. v_u_14[1], v_u_14[2], 34 + (v13 - 1) * 223, 46, 218, 46, function()
			-- upvalues: (copy) v_u_14, (copy) p_u_10
			if v_u_14[1] == "codes" then
				p_u_10:Codes()
			else
				p_u_10:Rewards(v_u_14[1])
			end
		end, p11 == v_u_14[1] and v_u_5.gold or v_u_5.line, 18)
		if v_u_14[1] == "codes" then
			continue
		end
		v_u_4.Bind(p_u_10, v15, v_u_14[1] == "daily" and "dailyRewards" or v_u_14[1], 23, -12, 11)
	end
	return v12
end
function v6.Attach(p17) -- name: Attach
	-- upvalues: (copy) v_u_16, (copy) v_u_1, (copy) v_u_2, (copy) v_u_7, (copy) v_u_5, (copy) v_u_9, (copy) v_u_8, (copy) v_u_4, (copy) v_u_3
	function p17.Rewards(p_u_18, p19) -- name: Rewards
		-- upvalues: (ref) v_u_16, (ref) v_u_1, (ref) v_u_2, (ref) v_u_7, (ref) v_u_5, (ref) v_u_9, (ref) v_u_8, (ref) v_u_4
		if p_u_18.p then
			local v_u_20 = p19 or (p_u_18.rewardTab == "codes" and "daily" or (p_u_18.rewardTab or "daily"))
			if v_u_20 == "codes" then
				p_u_18:Codes()
			else
				local v21 = p_u_18.p
				local v_u_22 = v_u_16(p_u_18, v_u_20)
				v_u_1.WatchGemPreview(p_u_18, function()
					-- upvalues: (copy) p_u_18, (ref) v_u_20
					p_u_18:Rewards(v_u_20)
				end, true)
				local v23 = v_u_2.MenuSteps(p_u_18)
				local function v_u_24() -- name: refreshReward
					-- upvalues: (copy) p_u_18, (copy) v_u_22, (ref) v_u_20
					if p_u_18.overlay and (v_u_22:IsDescendantOf(p_u_18.overlay) and p_u_18.modalPage == "rewards_" .. v_u_20) then
						p_u_18:Rewards(v_u_20)
					end
				end
				if v_u_20 == "daily" then
					local v25 = v_u_1.SummonNow() / 86400
					local v26 = math.floor(v25)
					local v27 = v21.dailyDay == v26
					local v28 = v27 and v21.dailyStreak or (v21.dailyDay == v26 - 1 and (v21.dailyStreak % 5 + 1 or 1) or 1)
					v_u_7(v_u_22, "DailyHeading", "LOGIN STREAK: DAY " .. v28 .. " OF 5 / MISS A DAY TO START OVER", 30, 110, 900, 30, 20, v_u_5.silver)
					local v29 = {
						{ v_u_2.Integer(v_u_1.BlueGems(v21, 500)) .. " GEMS" },
						{ "PET EGG x1", "egg" },
						{ v_u_2.Integer(v_u_1.BlueGems(v21, 2000)) .. " GEMS" },
						{ "PET EGGS x5", "egg" },
						{ "BEAST EGG x1", "beast" }
					}
					for v30, v31 in ipairs(v29) do
						if v30 % 2 == 1 and not v23() then
							return
						end
						local v32 = ((not v27 or v30 > v28) and true or false) and not v27
						if v32 then
							v32 = v30 < v28
						end
						local v33 = v_u_9(v_u_22, "DailyDay" .. v30, 26 + (v30 - 1) * 184, 150, 176, 210, v30 == v28 and v_u_5.gold or v_u_5.line)
						v_u_7(v33, "DailyDayNumber", "DAY " .. v30, 8, 10, 160, 28, 22, v_u_5.gold, Enum.TextXAlignment.Center)
						if v31[2] then
							v_u_2.EggTile(v33, v31[2], 42, 50, 92)
						else
							v_u_2.Gem(v33, false, 42, 50, 92)
						end
						v_u_7(v33, "DailyReward", v31[1], 8, 152, 160, 28, 20, v_u_5.silver, Enum.TextXAlignment.Center)
						v_u_7(v33, "DailyState", v32 and "CLAIMED" or (v30 == v28 and "NOW" or "LOCKED"), 8, 180, 160, 28, 15, v32 and v_u_5.green or v_u_5.muted, Enum.TextXAlignment.Center)
					end
					if not v23() then
						return
					end
					v_u_7(v_u_22, "DailyHint", v27 and "COME BACK TOMORROW TO KEEP YOUR STREAK!" or "YOUR NEXT LOGIN REWARD IS READY", 30, 370, 900, 26, 18, v_u_5.cyan, Enum.TextXAlignment.Center)
					v_u_8(v_u_22, "ClaimDaily", v27 and "CLAIMED TODAY" or "CLAIM DAILY REWARD", 250, 412, 460, 68, not v27 and (function()
						-- upvalues: (copy) p_u_18, (copy) v_u_24
						p_u_18:Request("Daily", {}, v_u_24)
					end or nil) or nil, v27 and v_u_5.line or v_u_5.green, 25)
					v_u_4.Bind(p_u_18, v_u_22:FindFirstChild("ClaimDaily"), "dailyLogin", 24, -14, 10)
					local v34 = v21.offline
					local v35 = v_u_9(v_u_22, "OfflineReward", 30, 518, 900, 88, v_u_5.line)
					v_u_7(v35, "OfflineRewardText", v34 and ("OFFLINE LOOT / " .. v_u_2.Integer(v_u_1.BlueGems(p_u_18.p, v34.gems or 0)) .. " GEMS / " .. (v34.ore or 0) .. " ORE / " .. (v34.eggs or 0) .. " EGGS" or "NO OFFLINE LOOT WAITING") or "NO OFFLINE LOOT WAITING", 18, 12, 570, 58, 20, v34 and v_u_5.gold or v_u_5.muted)
					v_u_8(v35, "ClaimOffline", v34 and "CLAIM" or "EMPTY", 632, 16, 250, 56, v34 and (function()
						-- upvalues: (copy) p_u_18, (copy) v_u_24
						p_u_18:Request("Offline", {}, v_u_24)
					end or nil) or nil, v34 and v_u_5.purple or v_u_5.line, 23)
					v_u_4.Bind(p_u_18, v35:FindFirstChild("ClaimOffline"), "offline", 24, -14, 10)
				elseif v_u_20 == "quests" then
					local v_u_36 = p_u_18.questPeriod or "daily"
					local v_u_37 = v_u_1.PersonalQuests[v_u_36]
					local _, _, v_u_38 = v_u_1.QuestState(v21, v_u_36)
					local _, v_u_39 = v_u_1.QuestWindow(v_u_36, v21.now or os.time())
					local v_u_40 = {}
					for v41, v_u_42 in ipairs({ "daily", "weekly", "monthly" }) do
						local _, v43 = v_u_8(v_u_22, "Period_" .. v_u_42, string.upper(v_u_42), 24 + (v41 - 1) * 232, 108, 225, 50, function()
							-- upvalues: (copy) p_u_18, (copy) v_u_42
							p_u_18.questPeriod = v_u_42
							p_u_18:Rewards("quests")
						end, v_u_42 == v_u_36 and v_u_5.gold or v_u_5.line, 18)
						v_u_4.Bind(p_u_18, v43, "quest_" .. v_u_42, 23, -12, 11)
					end
					local v_u_44 = v_u_8(v_u_22, "ClaimReady", "CLAIM ALL", 720, 108, 216, 50, function()
						-- upvalues: (copy) p_u_18, (copy) v_u_36, (copy) v_u_38, (copy) v_u_24
						if not p_u_18.busy then
							p_u_18:Request("Mission", {
								["period"] = nil,
								["periodId"] = nil,
								["id"] = "all",
								["period"] = v_u_36,
								["periodId"] = v_u_38
							}, v_u_24)
						end
					end, v_u_5.green, 18)
					local v_u_45 = v_u_7(v_u_22, "QuestReset", "", 24, 162, 385, 36, 16, v_u_5.cyan)
					local v_u_46 = v_u_7(v_u_22, "QuestBonus", "", 409, 162, 527, 36, 16, v_u_5.gold, Enum.TextXAlignment.Right)
					for v47, v_u_48 in ipairs(v_u_37.rows) do
						local v49 = v_u_9(v_u_22, "Quest_" .. v_u_48.id, 24, 202 + (v47 - 1) * 84, 912, 79, v_u_5.line)
						v_u_7(v49, "QuestName", v_u_48.name, 18, 6, 622, 29, 20, v_u_5.silver)
						v_u_7(v49, "QuestReward", "+" .. v_u_2.Integer(v_u_1.BlueGems(p_u_18.p, v_u_48.reward)) .. " GEMS", 18, 39, 194, 30, 18, v_u_5.gold)
						local v50, v51 = v_u_2.Bar(v49, 215, 40, 418, 27, 0, v_u_48.need, v_u_5.green)
						local v52 = v_u_7(v50, "QuestProgress", "", 0, 0, 418, 27, 16, v_u_5.silver, Enum.TextXAlignment.Center)
						v52.ZIndex = v51.ZIndex + 1
						v_u_40[v47] = {
							["button"] = v_u_8(v49, "ClaimMission_" .. v_u_48.id, "CLAIM", 658, 10, 237, 58, function()
								-- upvalues: (copy) v_u_48, (copy) p_u_18, (copy) v_u_36, (copy) v_u_38, (copy) v_u_24
								local v53 = v_u_48.id
								if not p_u_18.busy then
									p_u_18:Request("Mission", {
										["period"] = v_u_36,
										["periodId"] = v_u_38,
										["id"] = v53
									}, v_u_24)
								end
							end, v_u_5.green, 18),
							["fill"] = v51,
							["progress"] = v52
						}
					end
					local function v69() -- name: update
						-- upvalues: (ref) v_u_1, (copy) p_u_18, (copy) v_u_36, (copy) v_u_38, (copy) v_u_37, (copy) v_u_40, (ref) v_u_2, (ref) v_u_4, (ref) v_u_5, (copy) v_u_44, (copy) v_u_46
						local v54, v55, v56 = v_u_1.QuestState(p_u_18.p, v_u_36)
						if v56 == v_u_38 then
							local v57 = false
							for v58, v59 in ipairs(v_u_37.rows) do
								local v60 = v_u_40[v58]
								local v61 = v54[v59.id] or 0
								local v62 = v59.need
								local v63 = math.min(v61, v62)
								v60.fill.Size = UDim2.fromOffset(v63 * 414 / v59.need, 23)
								v60.progress.Text = v_u_2.Integer(v63) .. " / " .. v_u_2.Integer(v59.need)
								local v64 = not v55[v59.id]
								if v64 then
									v64 = v59.need <= v63
								end
								v_u_4.ClaimDot(v60.button, v64)
								local v65 = v60.button
								v65.Text = v55[v59.id] and "CLAIMED" or (v64 and "CLAIM" or "IN PROGRESS")
								v65.Interactable = v64
								v65.Selectable = v64
								local v66 = v64 and v_u_5.green or v_u_5.line
								v_u_2.PaintButton(v65, v66)
								v57 = v57 or v64
							end
							local v67 = v_u_44
							v67.Text = "CLAIM ALL"
							v67.Interactable = v57
							v67.Selectable = v57
							local v68 = v57 and v_u_5.green or v_u_5.line
							v_u_2.PaintButton(v67, v68)
							v_u_4.ClaimDot(v_u_44, v57)
							v_u_46.Text = v55.bonus and "ALL REWARDS CLAIMED" or "ALL 5 / +" .. v_u_2.Integer(v_u_1.BlueGems(p_u_18.p, v_u_37.bonus)) .. " GEMS + 1 " .. (v_u_37.egg == "egg" and "PET EGG" or "BEAST EGG")
						else
							p_u_18:Rewards("quests")
						end
					end
					p_u_18.refreshQuests = v69
					v69()
					task.spawn(function()
						-- upvalues: (copy) v_u_45, (copy) v_u_39
						while v_u_45.Parent do
							local v70 = (v_u_39 - workspace:GetServerTimeNow()) / 60
							local v71 = math.ceil(v70)
							local v72 = math.max(0, v71)
							local v73 = v_u_45
							local v74 = string.format
							local v75 = v72 / 1440
							local v76 = math.floor(v75)
							local v77 = v72 / 60
							v73.Text = v74("RESET IN %dD %dH %dM", v76, math.floor(v77) % 24, v72 % 60)
							task.wait(10)
						end
					end)
				else
					local v78 = 0
					for v79 in pairs(v21.heroes) do
						if not v_u_1.IsHeroEnabled(v79) or v_u_1.IsDivine(v79) then
							continue
						end
						v78 = v78 + 1
					end
					v_u_7(v_u_22, "CollectionHeading", "HUNTER COLLECTION / " .. v78 .. " UNIQUE HUNTERS", 30, 110, 900, 32, 21, v_u_5.gold)
					local v80 = v_u_2.Scroll(v_u_22, 24, 154, 912, 450, #v_u_1.CollectionGoals * 92)
					v80.Name = "CollectionRewardsList"
					for v81, v_u_82 in ipairs(v_u_1.CollectionGoals) do
						local v83 = v21.collectionClaims[tostring(v_u_82)]
						local v84
						if v_u_82 <= v78 then
							v84 = not v83
						else
							v84 = false
						end
						local v85 = v_u_9(v80, "CollectionGoal" .. v_u_82, 6, (v81 - 1) * 92, 886, 84, v84 and v_u_5.green or v_u_5.line)
						v_u_7(v85, "CollectionGoalName", "COLLECT " .. v_u_82 .. " HUNTERS", 16, 8, 570, 28, 22, v_u_5.silver)
						v_u_7(v85, "CollectionReward", "+" .. v_u_2.Integer(v_u_1.BlueGems(p_u_18.p, v_u_82 * 150)) .. " GEMS", 16, 44, 540, 26, 19, v_u_5.gold)
						v_u_8(v85, "ClaimCollection_" .. v_u_82, v83 and "CLAIMED" or (v84 and "CLAIM" or v78 .. " / " .. v_u_82), 600, 16, 268, 52, v84 and (function()
							-- upvalues: (copy) p_u_18, (copy) v_u_82, (copy) v_u_24
							p_u_18:Request("Collection", {
								["goal"] = v_u_82
							}, v_u_24)
						end or nil) or nil, v84 and v_u_5.green or v_u_5.line, 21)
						v_u_4.Bind(p_u_18, v85:FindFirstChild("ClaimCollection_" .. v_u_82), "collect_" .. v_u_82, 22, -12, 10)
					end
				end
			end
		else
			return
		end
	end
	function p17.Codes(p_u_86) -- name: Codes
		-- upvalues: (ref) v_u_16, (ref) v_u_2, (ref) v_u_9, (ref) v_u_5, (ref) v_u_1, (ref) v_u_7, (ref) v_u_3, (ref) v_u_8
		local v87 = v_u_16(p_u_86, "codes")
		local v88 = v_u_2.MenuSteps(p_u_86)
		if v88() then
			local v_u_89 = v_u_9(v87, "CodeCard", 130, 117, 700, 488, v_u_5.line)
			v_u_2.Icon(v_u_89, v_u_1.Assets.Glyphs, 5, 34, 26, 72)
			v_u_7(v_u_89, "CodeHeading", "GOT A CODE? TYPE IT IN FOR FREE REWARDS!", 122, 34, 550, 28, 20, v_u_5.silver)
			v_u_7(v_u_89, "CodeHint", "NEW CODES COME WITH UPDATES. EACH CODE WORKS ONCE PER ACCOUNT.", 122, 66, 550, 28, 14, v_u_5.muted)
			if v88() then
				v_u_7(v_u_89, "CodesPrevious", "SORRYFORBUG  +20,000 GEMS   /   UPDATE1  +50,000 GEMS", 20, 302, 660, 26, 16, v_u_5.cyan, Enum.TextXAlignment.Center)
				v_u_7(v_u_89, "CodesCrestBoost", "CRESTBOOST  +5,000 GEMS / MEDIUM XP SCROLL x5 / +50 CREST TOKENS", 20, 328, 660, 26, 16, v_u_5.cyan, Enum.TextXAlignment.Center)
				v_u_7(v_u_89, "CodesRestart", "SORRYFORRESTARTS  +5,000 GEMS", 20, 354, 648, 26, 19, v_u_5.gold, Enum.TextXAlignment.Center)
				v_u_7(v_u_89, "CodesFixBug", "FIXBUG / FIXBUG2  +5,000 GEMS EACH", 20, 380, 648, 26, 16, v_u_5.silver, Enum.TextXAlignment.Center)
				v_u_7(v_u_89, "CodesLevel5", "THANKYOU100PLAYERS  +50,000 GEMS  /  LV 5+", 20, 406, 648, 26, 17, v_u_5.green, Enum.TextXAlignment.Center)
				v_u_7(v_u_89, "CodesAvailable", "UPD05  +20,000 GEMS     /     RELEASE  +500 GEMS", 20, 458, 648, 26, 16, v_u_5.gold, Enum.TextXAlignment.Center)
				v_u_7(v_u_89, "CodesLevel50", "THANKFOR20PLAYER  +20,000 GEMS  /  LV 50+", 20, 432, 648, 26, 17, v_u_5.cyan, Enum.TextXAlignment.Center)
				if v88() then
					local v_u_90 = v_u_2.Input(v_u_89, "ENTER CODE", 30, 116, 640, 76)
					v_u_90.Name = "CodeBox"
					v_u_90.TextScaled = true
					v_u_90.TextXAlignment = Enum.TextXAlignment.Center
					local v91 = Instance.new("UITextSizeConstraint")
					v91.MinTextSize = 1
					v91.MaxTextSize = 40
					v91.Parent = v_u_90
					v_u_90:GetPropertyChangedSignal("Text"):Connect(function()
						-- upvalues: (copy) v_u_90
						local v92 = v_u_90.Text:upper():sub(1, 32)
						if v_u_90.Text ~= v92 then
							v_u_90.Text = v92
						end
					end)
					local v_u_93 = v_u_7(v_u_89, "CodeStatus", "UPDATE2  +70,000 GEMS / LARGE XP SCROLL x30", 30, 201, 640, 41, 17, v_u_5.cyan, Enum.TextXAlignment.Center)
					local v_u_94 = nil
					local function v_u_96() -- name: clearReceipt
						-- upvalues: (ref) v_u_94, (copy) v_u_89
						if v_u_94 then
							v_u_94:Destroy()
							v_u_94 = nil
							for _, v95 in ipairs(v_u_89:GetChildren()) do
								if not v95:IsA("TextLabel") or v95.Name:sub(1, 5) ~= "Codes" then
									continue
								end
								v95.Visible = true
							end
						end
					end
					local function v_u_108(p97) -- name: showReceipt
						-- upvalues: (copy) v_u_93, (copy) v_u_96, (ref) v_u_5, (copy) v_u_89, (ref) v_u_94, (ref) v_u_3, (ref) v_u_7, (ref) v_u_2
						if v_u_93.Parent then
							v_u_96()
							v_u_93.Text = p97.message or "REWARD CLAIMED"
							v_u_93.TextColor3 = v_u_5.green
							local v98 = p97.liveRewards
							if v98 then
								for _, v99 in ipairs(v_u_89:GetChildren()) do
									if not v99:IsA("TextLabel") or v99.Name:sub(1, 5) ~= "Codes" then
										continue
									end
									v99.Visible = false
								end
								v_u_94 = v_u_3.Frame(v_u_89, "LiveCodeReceipt", 20, 307, 660, 170)
								local v100 = {
									{ "gems", "BLUE GEMS" },
									{ "largeScrolls", "LARGE XP SCROLLS" },
									{ "elementKeys", "ELEMENT KEYS" },
									{ "eggs", "PET EGGS" },
									{ "crestTokens", "CREST TOKENS" },
									{ "luckyMinutes", p97.luckyRestricted and "LUCKY RESTRICTED" or "LUCKY x2 (MIN)" }
								}
								local v101 = 0
								for _, v102 in ipairs(v100) do
									local v103 = v98[v102[1]]
									if not v103 then
										continue
									end
									local v104 = v101 % 2 * 335
									local v105 = v101 / 2
									local v106 = math.floor(v105) * 56
									local v107 = v_u_3.Frame(v_u_94, v102[1], v104, v106, 325, 50)
									v107.BackgroundColor3 = v_u_5.line
									v107.BackgroundTransparency = 0.55
									v_u_7(v107, "Reward", v102[2], 10, 4, 199, 42, 16, v_u_5.silver)
									v_u_7(v107, "Amount", "+" .. v_u_2.Integer(v103), 210, 4, 104, 42, 17, v102[1] == "luckyMinutes" and v_u_5.gold or v_u_5.cyan, Enum.TextXAlignment.Right)
									v101 = v101 + 1
								end
							end
						else
							return
						end
					end
					v_u_90:GetPropertyChangedSignal("Text"):Connect(function()
						-- upvalues: (ref) v_u_94, (copy) v_u_96, (copy) v_u_93, (ref) v_u_5
						if v_u_94 then
							v_u_96()
							v_u_93.Text = ""
							v_u_93.TextColor3 = v_u_5.cyan
						end
					end)
					v_u_8(v_u_89, "RedeemCode", "REDEEM", 200, 248, 300, 50, function()
						-- upvalues: (copy) p_u_86, (copy) v_u_90, (copy) v_u_108, (copy) v_u_93, (copy) v_u_96, (ref) v_u_5
						p_u_86:Request("Code", {
							["code"] = v_u_90.Text
						}, v_u_108, function(p109)
							-- upvalues: (ref) v_u_93, (ref) v_u_96, (ref) v_u_5
							if v_u_93.Parent then
								v_u_96()
								v_u_93.Text = p109
								v_u_93.TextColor3 = v_u_5.red
							end
						end)
					end, v_u_5.green, 26)
				end
			else
				return
			end
		else
			return
		end
	end
end
return v6
-- Path : ReplicatedStorage.ManhwaPixel.FriendMenus
require(script.Parent.FriendPlay)
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.GameData)
local v_u_4 = v_u_1.C
local v_u_5 = Enum.TextXAlignment.Center
return {
	["HUD"] = function(p_u_6, p7) -- name: HUD
		-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5
		local v8 = v_u_1.Button(p7, " ", 98, 554, 218, 46, function()
			-- upvalues: (copy) p_u_6
			p_u_6:Friends()
		end, v_u_4.line, "FriendBoost")
		v8.Text = ""
		v_u_1.Icon(v8, v_u_3.Assets.Glyphs, 3, 0, 1, 29)
		p_u_6.friendLabel = v_u_2.Text(v8, "FriendLabel", "FRIENDS", 33, 0, 93, 31, 16, v_u_4.silver, v_u_5)
		p_u_6.friendPct = v_u_2.Text(v8, "GemBoost", "+0%", 126, 0, 45, 31, 16, v_u_4.cyan, v_u_5)
		v_u_1.Gem(v8, false, 174, 2, 26)
		require(script.Parent.LootNotices).Bind(p_u_6, v8, "partyInvite", 20, -6, 4)
	end,
	["Update"] = function(p9) -- name: Update
		-- upvalues: (copy) v_u_3, (copy) v_u_4
		local v10 = p9.raid or {}
		local v11 = not v10.party and v10.invite
		if v11 then
			v11 = v10.invite.expires > v_u_3.SummonNow()
		end
		if p9.friendPct then
			local v12 = v11 and "\224\184\132\224\184\179\224\185\128\224\184\138\224\184\180\224\184\141!" or "\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153"
			p9.friendLabel.Text = not (p9.gui and (p9.gui:GetAttribute("ThaiText") and v12)) and (v11 and "INVITE!" or "FRIENDS") or v12
			p9.friendLabel.TextColor3 = v11 and v_u_4.gold or v_u_4.silver
			p9.friendPct.Text = "+" .. (v10.percent or 0) .. "%"
		end
		local v13
		if v11 then
			local v14 = v10.invite.sender
			local v15 = tostring(v14)
			local v16 = v10.invite.room
			v13 = v15 .. "/" .. tostring(v16) .. "/" .. v10.invite.expires or nil
		else
			v13 = nil
		end
		if v13 and p9.notifiedParty ~= v13 then
			p9:Toast(v10.invite.name .. " / " .. (v10.invite.mode == "dungeon" and (p9.gui and p9.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON") or (p9.gui and p9.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\148" or "RAID")) .. (p9.gui and p9.gui:GetAttribute("ThaiText") and " / \224\185\128\224\184\155\224\184\180\224\184\148\224\185\128\224\184\161\224\184\153\224\184\185\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153" or " / OPEN FRIENDS"), false, "party", v10.invite)
		end
		p9.notifiedParty = v13
		local v17 = p9.result and p9.result.reward
		if v17 then
			v17 = p9.result.reward.friendGift
		end
		if v17 and p9.lastFriendDay ~= p9.p.friendWinDay then
			p9.lastFriendDay = p9.p.friendWinDay
			p9:Toast((p9.gui and p9.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\153\224\184\176\224\184\129\224\184\177\224\184\154\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153  +" or "FRIEND WIN  +") .. v17 .. (p9.gui and p9.gui:GetAttribute("ThaiText") and " \224\185\128\224\184\158\224\184\138\224\184\163" or " GEMS"))
		end
	end,
	["Attach"] = function(p18) -- name: Attach
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1, (copy) v_u_5
		function p18.Friends(p_u_19) -- name: Friends
			-- upvalues: (ref) v_u_2, (ref) v_u_3, (ref) v_u_4, (ref) v_u_1, (ref) v_u_5
			local v20 = p_u_19.raid or {}
			local v_u_21 = v20.party
			local v_u_24 = v_u_2.Page(p_u_19, p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\129\224\184\177\224\184\154\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153" or "PLAY WITH FRIENDS", 962, 606, function()
				-- upvalues: (copy) p_u_19
				local v22 = p_u_19
				local v23 = v22.raid
				if v23 then
					v23 = v22.raid.party
				end
				if v23 then
					v22:RaidParty()
				else
					v22:Modes()
				end
			end)
			p_u_19.modalPage = "friend_menu"
			local v25 = v20.invite
			if v25 then
				v25 = v20.invite.expires
			end
			p_u_19.shownInvite = v25
			p_u_19.shownFriends = v20.friendCount
			v_u_3.WatchGemPreview(p_u_19, function()
				-- upvalues: (copy) p_u_19
				p_u_19:Friends()
			end)
			if not v_u_24:GetAttribute("FriendsLanguage") then
				v_u_24:SetAttribute("FriendsLanguage", true)
				local v_u_26 = p_u_19.gui:GetAttributeChangedSignal("ThaiText"):Connect(function()
					-- upvalues: (copy) v_u_24, (copy) p_u_19
					task.defer(function()
						-- upvalues: (ref) v_u_24, (ref) p_u_19
						if v_u_24.Parent and p_u_19.modalPage == "friend_menu" then
							p_u_19:Friends()
						end
					end)
				end)
				v_u_24.Destroying:Once(function()
					-- upvalues: (copy) v_u_26
					v_u_26:Disconnect()
				end)
			end
			local v27 = v_u_2.Panel(v_u_24, "BoostPanel", 24, 54, 914, 118, v_u_4.blue)
			v_u_1.Gem(v27, false, 19, 22, 72)
			v_u_2.Text(v27, "BoostTitle", "+" .. (p_u_19.p.gemFriendPct or (v20.percent or 0)) .. (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "% \224\184\136\224\184\178\224\184\129\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153" or "% FRIEND BONUS"), 102, 3, 429, 34, 22, v_u_4.cyan)
			v_u_2.Text(v27, "BoostHelp", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\185\131\224\184\153\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\132\224\184\153\224\184\165\224\184\176 +5% \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 +20%" or "+5% PER FRIEND HERE / MAX +20%", 102, 38, 429, 33, 16, v_u_4.silver)
			v_u_2.Text(v27, "BoostTotal", (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\167\224\184\161\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\185\128\224\184\158\224\184\138\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137 " or "BATTLE GEMS ") .. v_u_3.GemBonusLabel(p_u_19.p) .. (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and " \224\184\129\224\185\136\224\184\173\224\184\153\224\184\155\224\184\177\224\184\148\224\185\128\224\184\168\224\184\169" or " BEFORE ROUNDING"), 102, 73, 429, 35, 16, v_u_4.gold)
			for v28 = 1, 4 do
				local v29 = v28 <= (v20.friendCount or 0)
				local v30 = v_u_2.Panel(v27, "Bonus" .. v28, (v28 - 1) * 92 + 538, 19, 82, 80, v29 and v_u_4.green or v_u_4.line)
				v_u_1.Icon(v30, v_u_3.Assets.Glyphs, 3, 24, 6, 33)
				v_u_2.Text(v30, "Percent", "+" .. v28 * 5 .. "%", 3, 43, 76, 30, 16, v29 and v_u_4.gold or v_u_4.muted, v_u_5)
			end
			local v31 = p_u_19.p.friendWinDay
			local v32 = os.time() / 86400
			local v33 = v31 == math.floor(v32)
			v_u_2.Text(v_u_24, "Daily", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\153\224\184\176\224\185\128\224\184\163\224\184\148\224\184\171\224\184\163\224\184\183\224\184\173\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\129\224\184\177\224\184\154\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\184\130\224\184\173\224\184\135\224\184\167\224\184\177\224\184\153" or "FIRST RAID OR DUNGEON WIN WITH A FRIEND", 26, 181, 654, 42, 19, v_u_4.silver)
			v_u_2.Text(v_u_24, "DailyStatus", v33 and (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\177\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167" or "CLAIMED") or "+" .. v_u_3.BlueGems(p_u_19.p, 500) .. (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and " \224\185\128\224\184\158\224\184\138\224\184\163 / \224\184\167\224\184\177\224\184\153" or " GEMS / DAY"), 686, 181, 249, 42, 20, v33 and v_u_4.green or v_u_4.gold, Enum.TextXAlignment.Right)
			local v_u_34 = v20.invite
			if v_u_34 and (v_u_34.expires > v_u_3.SummonNow() and not v_u_21) then
				v_u_2.Text(v_u_24, "Inviter", v_u_34.name .. "  /  " .. (v_u_34.mode == "dungeon" and (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON") or (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\148" or "RAID")), 27, 230, 430, 65, 22, v_u_4.gold)
				v_u_2.Button(v_u_24, "AcceptParty", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\163\224\185\136\224\184\167\224\184\161" or "JOIN", 464, 230, 228, 65, function()
					-- upvalues: (copy) p_u_19, (copy) v_u_34
					p_u_19:Request("RaidJoin", {
						["room"] = v_u_34.room
					}, function()
						-- upvalues: (ref) p_u_19
						p_u_19:RaidParty()
					end)
				end, v_u_4.green, 21)
				require(script.Parent.LootNotices).Bind(p_u_19, v_u_24:FindFirstChild("AcceptParty"), "partyInvite", 22, -12, 9)
				v_u_2.Button(v_u_24, "DeclineParty", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\143\224\184\180\224\185\128\224\184\170\224\184\152" or "DECLINE", 704, 230, 232, 65, function()
					-- upvalues: (copy) p_u_19
					p_u_19:Request("RaidDismiss", {}, function()
						-- upvalues: (ref) p_u_19
						p_u_19:Friends()
					end)
				end, v_u_4.red, 20)
			elseif v_u_21 then
				v_u_2.Button(v_u_24, "Room", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\165\224\184\177\224\184\154\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "BACK TO PARTY", 26, 230, 438, 65, function()
					-- upvalues: (copy) p_u_19
					p_u_19:RaidParty()
				end, v_u_4.purple, 21)
				v_u_2.Text(v_u_24, "Occupancy", (v_u_21.mode == "dungeon" and (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON") or (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\148" or "RAID")) .. "   " .. #v_u_21.members .. " / 4", 480, 230, 442, 65, 22, v_u_4.gold, v_u_5)
			else
				v_u_2.Button(v_u_24, "RaidFriends", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\128\224\184\163\224\184\148" or "RAID PARTY", 26, 230, 449, 65, function()
					-- upvalues: (copy) p_u_19
					p_u_19:Raid()
				end, v_u_4.orange, 21)
				v_u_2.Button(v_u_24, "DungeonFriends", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON PARTY", 487, 230, 449, 65, function()
					-- upvalues: (copy) p_u_19
					p_u_19:DungeonMenu()
				end, v_u_4.purple, 21)
			end
			local v35 = v_u_1.Scroll
			local v36 = (v20.friendCount or 0) * 77
			local v37 = v35(v_u_24, 25, 308, 911, 168, (math.max(168, v36)))
			local v38 = 0
			for _, v_u_39 in ipairs(p_u_19.social and (p_u_19.social.players or {}) or {}) do
				if not table.find(v20.friendIds or {}, v_u_39.id) then
					continue
				end
				local v40 = v_u_2.Panel(v37, "Friend" .. v_u_39.id, 4, v38 * 77 + 3, 884, 70, v_u_4.line)
				v38 = v38 + 1
				v_u_1.Icon(v40, v_u_3.Assets.Glyphs, 3, 11, 11, 44)
				v_u_2.Text(v40, "Name", v_u_39.name .. "   @" .. v_u_39.username, 74, 8, 524, 50, 19, v_u_4.silver)
				local v41 = false
				if v_u_21 then
					for _, v42 in ipairs(v_u_21.members) do
						if v42.id ~= v_u_39.id then
							continue
						end
						v41 = true
					end
				end
				if v_u_21 and (v_u_21.phase == "lobby" and (#v_u_21.members < 4 and not v41)) then
					v_u_2.Button(v40, "Invite" .. v_u_39.id, p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\167\224\184\153\224\185\128\224\184\130\224\185\137\224\184\178\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "INVITE TO PARTY", 603, 7, 269, 54, function()
						-- upvalues: (copy) p_u_19, (copy) v_u_21, (copy) v_u_39
						p_u_19:Request("RaidInvite", {
							["room"] = v_u_21.id,
							["user"] = v_u_39.id
						})
					end, v_u_4.green, 17)
				else
					v_u_2.Text(v40, "Status", v41 and (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\173\224\184\162\224\184\185\224\185\136\224\185\131\224\184\153\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "IN PARTY") or (p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "+5% / \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 20%" or "+5% / MAX 20%"), 605, 9, 259, 48, 17, v_u_4.cyan, v_u_5)
				end
			end
			if v38 == 0 then
				v_u_1.Icon(v37, v_u_3.Assets.Glyphs, 3, 411, 15, 76)
				v_u_2.Text(v37, "NoFriends", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\167\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\161\224\184\178\224\185\128\224\184\165\224\185\136\224\184\153\224\185\131\224\184\153\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\224\184\153\224\184\181\224\185\137" or "INVITE A FRIEND TO THIS SERVER", 12, 97, 871, 47, 22, v_u_4.muted, v_u_5)
			end
			v_u_2.Button(v_u_24, "RobloxInvite", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\167\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153" or "INVITE FRIENDS", 26, 495, 552, 79, function()
				-- upvalues: (copy) p_u_19
				local v_u_43 = p_u_19
				if not v_u_43.promptBusy then
					v_u_43.promptBusy = true
					task.spawn(function()
						-- upvalues: (copy) v_u_43
						local function v54()
							-- upvalues: (ref) v_u_43
							local v44 = game:GetService("SocialService")
							local v45 = game:GetService("Players").LocalPlayer
							if not v44:CanSendGameInviteAsync(v45) then
								error("unavailable")
							end
							local v46 = Instance.new("ExperienceInviteOptions")
							local v47 = v_u_43
							local v48 = v47.raid
							if v48 then
								v48 = v47.raid.party
							end
							if v48 and (v48.phase == "lobby" and #v48.members < 4) then
								local v49 = table.concat
								local v50 = {}
								local v51 = game.JobId
								local v52 = v48.id
								local v53 = v45.UserId
								__set_list(v50, 1, {"MPL05", v51, v52, (tostring(v53))})
								v46.LaunchData = v49(v50, "/")
							end
							v44:PromptGameInvite(v45, v46)
						end
						local v55 = pcall(v54)
						v_u_43.promptBusy = false
						if not v55 then
							local v56 = v_u_43
							v_u_43:Toast(v56.gui and v56.gui:GetAttribute("ThaiText") and "\224\184\130\224\184\147\224\184\176\224\184\153\224\184\181\224\185\137\224\184\170\224\185\136\224\184\135\224\184\132\224\184\179\224\185\128\224\184\138\224\184\180\224\184\141\224\184\156\224\185\136\224\184\178\224\184\153 Roblox \224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "ROBLOX INVITES UNAVAILABLE", true)
						end
					end)
				end
			end, v_u_4.green, 24)
			v_u_2.Button(v_u_24, "Refresh", p_u_19.gui and p_u_19.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\181\224\185\128\224\184\159\224\184\163\224\184\138" or "REFRESH", 590, 495, 346, 79, function()
				-- upvalues: (copy) p_u_19
				p_u_19:Request("RaidBrowse", {}, function()
					-- upvalues: (ref) p_u_19
					p_u_19:Friends()
				end)
			end, v_u_4.blue, 21)
		end
		function p18.DungeonMenu(p_u_57, p58) -- name: DungeonMenu
			-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_4, (ref) v_u_1, (ref) v_u_5
			local v59 = p_u_57.riftBattle
			if not v59 then
				local v60 = p_u_57.raid
				if v60 then
					v60 = p_u_57.raid.party
				end
				if v60 then
					p_u_57:RaidParty()
					return
				end
			end
			if v59 and not (p58 or (v59.winter or v59.eclipse)) then
				p58 = v59.level + 2
			end
			local v61 = v_u_3.UD1Studio and 4 or 2
			local v62 = tonumber(p58)
			if not v62 then
				local v63 = p_u_57.dungeonDiff
				v62 = tonumber(v63) or 1
			end
			local v64 = math.floor(v62)
			local v_u_65 = math.clamp(v64, 1, v61)
			if not v59 and v_u_65 <= 2 then
				p_u_57.dungeonDiff = v_u_65
			end
			local v66 = v_u_2.Page(p_u_57, p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON", 940, 664, function()
				-- upvalues: (copy) p_u_57
				p_u_57:Modes()
			end)
			local v_u_67 = v_u_2.Frame(v66, "DungeonPane", 0, 0, 940, 664)
			v_u_67:SetAttribute("Tier", v_u_65)
			p_u_57.modalPage = v_u_65 > 2 and "ud1_rift" or "dungeon_list"
			p_u_57.ud1TrialPage = v_u_65 > 2 and v_u_67 and v_u_67 or nil
			v_u_3.WatchGemPreview(p_u_57, function()
				-- upvalues: (copy) v_u_67, (copy) p_u_57, (copy) v_u_65
				if v_u_67.Parent and v_u_67.Name == "DungeonPane" then
					p_u_57:DungeonMenu(v_u_65)
				end
			end)
			local v_u_68 = p_u_57.overlay
			local v_u_69 = p_u_57.gui:GetAttributeChangedSignal("ThaiText"):Connect(function()
				-- upvalues: (copy) v_u_67, (copy) p_u_57, (copy) v_u_68, (copy) v_u_65
				task.defer(function()
					-- upvalues: (ref) v_u_67, (ref) p_u_57, (ref) v_u_68, (ref) v_u_65
					if v_u_67.Name == "DungeonPane" and (p_u_57.overlay == v_u_68 and (v_u_67:IsDescendantOf(v_u_68) and (p_u_57.modalPage == "dungeon_list" or p_u_57.modalPage == "ud1_rift"))) then
						p_u_57:DungeonMenu(v_u_65)
					end
				end)
			end)
			v_u_67.Destroying:Once(function()
				-- upvalues: (copy) v_u_69
				v_u_69:Disconnect()
			end)
			local v70 = {}
			local v71 = v_u_3.DungeonTiers[1].name
			local v72 = ({
				["NORMAL"] = "\224\184\155\224\184\129\224\184\149\224\184\180",
				["HARD"] = "\224\184\162\224\184\178\224\184\129"
			})[string.upper(v71)] or v71
			if not (p_u_57.gui and (p_u_57.gui:GetAttribute("ThaiText") and v72)) then
				v72 = v71
			end
			local v73 = v_u_3.DungeonTiers[2].name
			local v74 = ({
				["NORMAL"] = "\224\184\155\224\184\129\224\184\149\224\184\180",
				["HARD"] = "\224\184\162\224\184\178\224\184\129"
			})[string.upper(v73)] or v73
			if p_u_57.gui and (p_u_57.gui:GetAttribute("ThaiText") and v74) then
				v73 = v74
			end
			__set_list(v70, 1, {v72, v73, p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140" or "NIGHTMARE", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181" or "ABYSS"})
			local v75 = 904 / v61
			for v_u_76 = 1, v61 do
				v_u_2.Button(v_u_67, "Tier" .. v_u_76, v70[v_u_76], 24 + (v_u_76 - 1) * v75, 48, v75 - 12, 55, function()
					-- upvalues: (copy) v_u_65, (copy) v_u_76, (copy) v_u_67, (copy) p_u_57
					if v_u_65 ~= v_u_76 and v_u_67.Name == "DungeonPane" then
						p_u_57:DungeonMenu(v_u_76)
					end
				end, v_u_76 == v_u_65 and v_u_4.gold or v_u_4.line, 20)
			end
			if v_u_65 > 2 then
				require(script.Parent.UD1TrialMenu).Dungeon(p_u_57, v_u_67, v_u_65 - 2)
				return
			else
				local v77 = v_u_3.DungeonTiers[v_u_65]
				local v78 = v_u_2.Frame(v_u_67, "DifficultyInfo", 24, 110, 646, 47)
				v_u_2.Text(v78, "Desc", (p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "20 \224\184\138\224\184\177\224\185\137\224\184\153 / \224\184\158\224\184\165\224\184\177\224\184\135 " or "20F / REC. ") .. v_u_1.Number(v77.power) .. " / " .. v_u_1.Integer(v_u_3.DungeonGemTotal(p_u_57.p, v_u_65)) .. (p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and " \224\185\128\224\184\158\224\184\138\224\184\163 " or " GEMS ") .. "(" .. v_u_3.GemBonusLabel(p_u_57.p) .. ")", 0, 1, 646, 45, 19, v_u_4.silver, v_u_5)
				v_u_2.Button(v_u_67, "DungeonLoot", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\185\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "VIEW LOOT", 680, 110, 236, 47, function()
					-- upvalues: (copy) p_u_57, (copy) v_u_65
					require(script.Parent.ModeLoot).Open(p_u_57, "dungeon", function()
						-- upvalues: (ref) p_u_57, (ref) v_u_65
						p_u_57:DungeonMenu(v_u_65)
					end)
				end, v_u_4.blue, 18)
				local v79 = require(script.Parent.BossDropPreview)
				v79.Dungeon(p_u_57, v_u_67, v_u_65)
				v79.FloorClear(p_u_57, v_u_67, v_u_65)
				if v59 then
					v_u_2.Button(v_u_67, "DungeonResume", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137" or "RETURN TO BATTLE", 24, 447, 892, 68, function()
						-- upvalues: (copy) p_u_57
						p_u_57:Close()
					end, v_u_4.green, 22)
				else
					v_u_2.Button(v_u_67, "DungeonSolo", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\132\224\184\153\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167" or "PLAY SOLO", 24, 447, 439, 68, function()
						-- upvalues: (copy) p_u_57, (copy) v_u_65
						p_u_57:StartBattle({
							["mode"] = "dungeon",
							["diff"] = nil,
							["diff"] = v_u_65
						})
					end, v_u_4.blue, 22)
					v_u_2.Button(v_u_67, "DungeonCreate", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "CREATE PARTY", 475, 447, 441, 68, function()
						-- upvalues: (copy) p_u_57, (copy) v_u_65
						p_u_57:Request("RaidCreate", {
							["mode"] = "dungeon",
							["diff"] = nil,
							["diff"] = v_u_65
						}, function()
							-- upvalues: (ref) p_u_57
							p_u_57:RaidParty()
						end)
					end, v_u_4.green, 22)
					local v80 = {}
					for _, v81 in ipairs(p_u_57.raid and (p_u_57.raid.dungeons or {}) or {}) do
						if (v81.diff or 1) > 2 then
							continue
						end
						table.insert(v80, v81)
					end
					v_u_2.Text(v_u_67, "Open", (p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\151\224\184\181\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\162\224\184\185\224\185\136" or "OPEN PARTIES") .. " (" .. #v80 .. ")", 24, 518, 550, 44, 19, v_u_4.cyan)
					v_u_2.Button(v_u_67, "DungeonRefresh", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\181\224\185\128\224\184\159\224\184\163\224\184\138" or "REFRESH", 700, 521, 216, 42, function()
						-- upvalues: (copy) p_u_57, (copy) v_u_68, (copy) v_u_67, (copy) v_u_65
						p_u_57:Request("RaidBrowse", {}, function()
							-- upvalues: (ref) p_u_57, (ref) v_u_68, (ref) v_u_67, (ref) v_u_65
							if p_u_57.modalPage == "dungeon_list" and (p_u_57.overlay == v_u_68 and (v_u_67.Name == "DungeonPane" and v_u_67.Parent)) then
								p_u_57:DungeonMenu(v_u_65)
							end
						end)
					end, v_u_4.line, 17)
					local v82 = v_u_1.Scroll
					local v83 = #v80 * 76
					local v84 = v82(v_u_67, 24, 568, 892, 78, (math.max(78, v83)))
					if #v80 == 0 then
						v_u_1.Icon(v84, v_u_3.Assets.Icons, 0, 103, 3, 67)
						v_u_2.Text(v84, "Empty", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\151\224\184\181\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\162\224\184\185\224\185\136" or "NO OPEN PARTIES", 175, 0, 535, 35, 19, v_u_4.silver, v_u_5)
						v_u_2.Text(v84, "Hint", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\129\224\184\165\224\185\137\224\184\167\224\184\138\224\184\167\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\161\224\184\178\224\185\128\224\184\165\224\185\136\224\184\153" or "CREATE A PARTY AND INVITE YOUR FRIENDS", 175, 35, 535, 35, 16, v_u_4.muted, v_u_5)
					end
					for v85, v_u_86 in ipairs(v80) do
						local v87 = v_u_2.Panel(v84, "Room" .. v_u_86.id, 4, 3 + (v85 - 1) * 76, 866, 70, v_u_4.line)
						v_u_2.Text(v87, "Host", v_u_86.name, 18, 5, 294, 60, 20, v_u_4.silver)
						local v88 = v_u_2.Text
						local v89 = "Difficulty"
						local v90 = v_u_86.diff
						local v91
						if v90 == 3 then
							v91 = p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140" or "NIGHTMARE"
						elseif v90 == 4 then
							v91 = p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181" or "ABYSS"
						else
							v91 = v_u_3.DungeonTiers[v90 or 1].name
							local v92 = ({
								["NORMAL"] = "\224\184\155\224\184\129\224\184\149\224\184\180",
								["HARD"] = "\224\184\162\224\184\178\224\184\129"
							})[string.upper(v91)] or v91
							if p_u_57.gui and (p_u_57.gui:GetAttribute("ThaiText") and v92) then
								v91 = v92
							end
						end
						v88(v87, v89, v91, 318, 5, 156, 60, 19, v_u_86.diff == 2 and v_u_4.gold or v_u_4.cyan, v_u_5)
						v_u_2.Text(v87, "Size", v_u_86.count .. " / 4", 486, 5, 114, 60, 21, v_u_4.gold)
						v_u_2.Button(v87, "Join", p_u_57.gui and p_u_57.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\163\224\185\136\224\184\167\224\184\161" or "JOIN", 625, 6, 231, 58, function()
							-- upvalues: (copy) p_u_57, (copy) v_u_86
							p_u_57:Request("RaidJoin", {
								["room"] = v_u_86.id
							}, function()
								-- upvalues: (ref) p_u_57
								p_u_57:RaidParty()
							end)
						end, v_u_4.green, 20)
					end
				end
			end
		end
		function p18.RefreshDungeonRepeat(p93) -- name: RefreshDungeonRepeat
			-- upvalues: (ref) v_u_1, (ref) v_u_4
			local v94 = p93.dungeonRepeatButton
			if v94 and v94.Parent then
				local v95 = p93.raid
				if v95 then
					v95 = p93.raid.party
				end
				if v95 and v95.mode == "dungeon" then
					local v96 = v95.leader == p93.p.userId
					local v97 = v95.auto == true
					local v98
					if v95.phase == "result" then
						v98 = p93.result
					else
						v98 = false
					end
					local v99 = v96 and (v97 and (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180 / \224\184\171\224\184\162\224\184\184\224\184\148" or "AUTO REPEAT ON / STOP") or (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\180\224\184\148\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179 / \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161" or "AUTO REPEAT OFF / START")) or (v97 and (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\155\224\184\180\224\184\148\224\185\128\224\184\165\224\185\136\224\184\153\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\139\224\185\137\224\184\179" or "DUNGEON REPEAT ON") or (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\180\224\184\148\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179 / \224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\132\224\184\167\224\184\154\224\184\132\224\184\184\224\184\161" or "REPEAT OFF / LEADER CONTROL"))
					if v97 and v98 then
						local v100 = v98.dungeonRetryIn
						if v98.dungeonWait then
							v99 = v96 and (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\184\151\224\184\181\224\184\161\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161 / \224\184\171\224\184\162\224\184\184\224\184\148" or "PARTY NOT READY / STOP") or require(script.Parent.HudLanguage).text(p93, v98.dungeonWait)
						elseif v100 then
							v99 = v96 and (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179\224\185\131\224\184\153 " or "REPEAT IN ") .. v100 .. (p93.gui and p93.gui:GetAttribute("ThaiText") and " \224\184\167\224\184\180 / \224\184\171\224\184\162\224\184\184\224\184\148" or "s / STOP") or (p93.gui and p93.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\185\131\224\184\171\224\184\161\224\185\136\224\185\131\224\184\153 " or "DUNGEON RESTART IN ") .. v100 .. (p93.gui and p93.gui:GetAttribute("ThaiText") and " \224\184\167\224\184\180" or "s")
						end
					end
					local v101
					if v96 then
						local v102
						if v95.diff == 3 or v95.diff == 4 then
							v102 = v95.phase == "battle"
						else
							v102 = false
						end
						v101 = not v102
					else
						v101 = v96
					end
					v94.Interactable = v101
					v_u_1.PaintButton(v94, v96 and (v97 and v_u_4.red or v_u_4.blue) or v_u_4.line)
					if v94.Text ~= v99 then
						v94.Text = v99
					end
				else
					v94.Interactable = false
				end
			else
				p93.dungeonRepeatButton = nil
				return
			end
		end
		function p18.DungeonRepeatButton(p_u_103, p_u_104, p105, p106, p107, p108) -- name: DungeonRepeatButton
			-- upvalues: (ref) v_u_2, (ref) v_u_4
			local v_u_109 = p_u_103.raid
			if v_u_109 then
				v_u_109 = p_u_103.raid.party
			end
			p_u_103.dungeonRepeatButton = v_u_2.Button(p_u_104, "DungeonRepeat", p_u_103.gui and p_u_103.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180" or "AUTO REPEAT", p105, p106, p107, p108, function()
				-- upvalues: (copy) p_u_103, (copy) p_u_104, (copy) v_u_109
				local v110 = p_u_103
				local v111 = v110.raid
				if v111 then
					v111 = v110.raid.party
				end
				if not p_u_103.busy and (p_u_104.Parent and (v111 and (v_u_109 and (v_u_109.id == v111.id and (v111.mode == "dungeon" and v111.leader == p_u_103.p.userId))))) then
					local v112 = p_u_103
					local v113 = "RaidDungeonAuto"
					local v114 = {
						["room"] = v111.id,
						["after"] = v111.retryId,
						["phase"] = v111.phase
					}
					local v115 = p_u_103.b
					if v115 then
						v115 = p_u_103.b.id
					end
					v114.battle = v115
					v114.value = not v111.auto
					v112:Request(v113, v114)
				end
			end, v_u_4.blue, 19)
			p_u_103:RefreshDungeonRepeat()
		end
		function p18.DungeonParty(p_u_116, p_u_117) -- name: DungeonParty
			-- upvalues: (ref) v_u_2, (ref) v_u_3, (ref) v_u_4, (ref) v_u_5, (ref) v_u_1
			local v118 = v_u_2.Page(p_u_116, p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "DUNGEON PARTY", 1080, 636, function()
				-- upvalues: (copy) p_u_116
				p_u_116:Modes()
			end)
			p_u_116.modalPage = "raid_party"
			local v_u_119 = p_u_117.leader == p_u_116.p.userId
			local v_u_120 = nil
			for _, v121 in ipairs(p_u_117.members) do
				if v121.id ~= p_u_116.p.userId then
					continue
				end
				v_u_120 = v121
			end
			local v122 = v_u_2.Text
			local v123 = "PartySize"
			local v124 = #p_u_117.members
			local v125 = p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and " / 4    \226\128\162    20 \224\184\138\224\184\177\224\185\137\224\184\153    /    " or " / 4    \226\128\162    20 FLOORS    /    "
			local v126 = p_u_117.diff
			local v127
			if v126 == 3 then
				v127 = p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140" or "NIGHTMARE"
			elseif v126 == 4 then
				v127 = p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181" or "ABYSS"
			else
				v127 = v_u_3.DungeonTiers[v126 or 1].name
				local v128 = ({
					["NORMAL"] = "\224\184\155\224\184\129\224\184\149\224\184\180",
					["HARD"] = "\224\184\162\224\184\178\224\184\129"
				})[string.upper(v127)] or v127
				if p_u_116.gui and (p_u_116.gui:GetAttribute("ThaiText") and v128) then
					v127 = v128
				end
			end
			v122(v118, v123, v124 .. v125 .. v127, 24, 49, 518, 48, 19, v_u_4.gold)
			local v129 = not p_u_117.retryId
			if v129 then
				v129 = p_u_117.phase == "lobby" and true or p_u_117.phase == "result"
			end
			if p_u_117.retryId then
				v_u_2.Text(v118, "AutoStarting", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\173\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179  /  \224\184\165\224\185\135\224\184\173\224\184\129\224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167" or "REPEAT ON  /  SQUAD LOCKED", 551, 48, 503, 52, 19, v_u_4.gold, v_u_5)
			else
				v_u_2.Button(v118, "Friends", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\167\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153" or "INVITE FRIENDS", v129 and 554 or 710, 48, 344, 52, function()
					-- upvalues: (copy) p_u_116
					p_u_116:Friends()
				end, v_u_4.green, 20)
			end
			if v129 then
				v_u_2.Button(v118, "PartyTrade", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\151\224\184\163\224\184\148" or "TRADE", 910, 48, 144, 52, function()
					-- upvalues: (copy) p_u_116
					p_u_116:Trade()
				end, v_u_4.cyan, 18)
			end
			for v130 = 1, 4 do
				local v131 = p_u_117.squad[v130]
				local v132 = v_u_2.Panel(v118, "Slot" .. v130, (v130 - 1) * 260 + 24, 114, 250, 203, v_u_4.panel:Lerp(v_u_4.bg, 0.23))
				if v131 then
					for _, v133 in ipairs(p_u_117.members) do
						if v133.id ~= v131.ownerId then
							continue
						end
						local v134 = v133.heroes[v131.key]
						v_u_1.HunterTile(v132, "Portrait", v131.key, v134, 63, 7, 122, 0.62, v134.look)
						v_u_2.Text(v132, "Owner", v133.name, 9, 130, 232, 33, 18, v131.ownerId == p_u_116.p.userId and v_u_4.gold or v_u_4.silver, v_u_5)
						v_u_2.Text(v132, "Hero", require(script.Parent.HudLanguage).text(p_u_116, v_u_1.DivineView.title("hero", v131.key, v_u_3.Heroes[v131.key].shortName)), 8, 163, 234, 31, 15, v_u_4.gold, v_u_5)
					end
				else
					v_u_2.Text(v132, "Free", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\167\224\185\136\224\184\178\224\184\135" or "OPEN", 5, 71, 240, 60, 20, v_u_4.muted, v_u_5)
				end
			end
			v_u_2.Text(v118, "Pick", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140\224\184\130\224\184\173\224\184\135\224\184\132\224\184\184\224\184\147" or "YOUR FIGHTER", 25, 324, 525, 43, 20, v_u_4.gold)
			for v135, v_u_136 in ipairs(p_u_116.p.teams[p_u_116.p.teamSlot]) do
				local _, v137 = v_u_2.Button(v118, "Pick_" .. v_u_136, "", 24 + (v135 - 1) * 128, 368, 118, 117, function()
					-- upvalues: (copy) p_u_117, (copy) p_u_116, (copy) v_u_136
					if not p_u_117.retryId and p_u_117.phase == "lobby" then
						p_u_116:Request("RaidPick", {
							["key"] = v_u_136
						}, function()
							-- upvalues: (ref) p_u_116
							p_u_116:RaidParty()
						end)
					end
				end, v_u_120 and v_u_120.pick == v_u_136 and v_u_4.gold or v_u_4.line)
				v_u_1.HunterTile(v137, "Portrait", v_u_136, p_u_116.p.heroes[v_u_136], 8, 4, 90, 0.6, v_u_3.HunterLook(p_u_116.p, v_u_136))
			end
			local v_u_138 = p_u_117.diff == 3 and true or p_u_117.diff == 4
			if v_u_138 then
				local v139 = require(script.Parent.UD1RiftData).partyScale
				local v140 = #p_u_117.members
				local v141 = v139[math.max(2, v140)]
				local v142 = p_u_117.core and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\151\224\185\137\224\184\178\224\184\151\224\184\178\224\184\162\224\185\129\224\184\129\224\184\153" or "CORE TRIAL") or (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153" or "STANDARD")
				local v143 = p_u_117.reserve and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\173\224\184\135\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180" or "HOLD ULT") or (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180" or "AUTO ULT")
				v_u_2.Text(v118, "Config", v142 .. "   /   " .. v143, 544, 318, 503, 33, 17, v_u_4.gold, v_u_5)
				v_u_2.Text(v118, "Scaling", #p_u_117.members < 2 and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\173\224\184\170\224\184\161\224\184\178\224\184\138\224\184\180\224\184\129\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\173\224\184\181\224\184\129 1 \224\184\132\224\184\153" or "WAITING FOR 1 MORE PLAYER") or (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185   \224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 +" or "ENEMIES   HP +") .. v141.hp - 100 .. (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "%    \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +" or "%    ATK +") .. v141.atk - 100 .. "%", 544, 351, 503, 36, 19, v_u_4.cyan, v_u_5)
				v_u_2.Text(v118, "Rules", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\158\224\184\163\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161  /  \224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\185\129\224\184\162\224\184\129\224\184\132\224\184\153" or "SHARED BOON  /  PERSONAL LOOT", 544, 387, 503, 35, 16, v_u_4.silver, v_u_5)
				p_u_116:DungeonRepeatButton(v118, 548, 425, 503, 61)
			elseif p_u_117.phase == "result" and p_u_117.auto then
				v_u_2.Text(v118, "RepeatMode", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\128\224\184\148\224\184\180\224\184\161 / \224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\185\128\224\184\148\224\184\180\224\184\161" or "SAME PARTY / SAME DIFFICULTY", 544, 329, 503, 59, 19, v_u_4.cyan, v_u_5)
				p_u_116:DungeonRepeatButton(v118, 548, 398, 503, 83)
			elseif p_u_117.phase == "result" then
				local v144 = 0
				for _, v145 in ipairs(p_u_117.members) do
					if not v145.ready then
						continue
					end
					v144 = v144 + 1
				end
				v_u_2.Text(v118, "RematchCount", (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179 " or "REMATCH READY ") .. v144 .. " / " .. #p_u_117.members, 544, 322, 503, 40, 18, v_u_4.cyan, v_u_5)
				p_u_116:DungeonRepeatButton(v118, 548, 364, 503, 57)
				v_u_2.Button(v118, "DungeonRematch", v_u_120 and v_u_120.ready and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161" or "CANCEL READY") or (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179" or "READY FOR REMATCH"), 548, 431, 503, 62, function()
					-- upvalues: (copy) p_u_116, (copy) p_u_117, (ref) v_u_120
					local v146 = p_u_116
					local v147 = v146.raid
					if v147 then
						v147 = v146.raid.party
					end
					if v147 and (v147.id == p_u_117.id and (v147.phase == "result" and (v147.revision == p_u_117.revision and v_u_120))) then
						p_u_116:Request("RaidReady", {
							["value"] = not v_u_120.ready
						})
					end
				end, v_u_120 and (v_u_120.ready and v_u_4.line) or v_u_4.green, 21)
			else
				v_u_2.Text(v118, "Rules", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\158\224\184\163\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\184\161\224\184\181\224\184\156\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161" or "FIRST BOON PICK APPLIES TO THE WHOLE TEAM", 544, 324, 503, 38, 16, v_u_4.cyan, v_u_5)
				v_u_2.Text(v118, "Loot", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\132\224\184\153\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155\224\185\129\224\184\162\224\184\129\224\184\129\224\184\177\224\184\153" or "EACH PLAYER KEEPS THEIR OWN DROPS", 544, 364, 503, 37, 16, v_u_4.silver, v_u_5)
				p_u_116:DungeonRepeatButton(v118, 548, 411, 503, 75)
			end
			local v148 = v_u_119 and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" or "START DUNGEON") or (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\173\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "WAIT FOR LEADER")
			local v149
			if p_u_117.phase == "battle" then
				v149 = p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137" or "BACK TO BATTLE"
			else
				v149 = p_u_117.phase == "result" and (v_u_119 and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\165\224\184\177\224\184\154\224\184\171\224\185\137\224\184\173\224\184\135\224\184\163\224\184\173" or "BACK TO LOBBY") or (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\173\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "WAIT FOR LEADER")) or v148
			end
			local v150 = v_u_138 and #p_u_117.members < 2 and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\184\153\224\185\137\224\184\173\224\184\162 2 \224\184\132\224\184\153" or "NEED 2 PLAYERS") or v149
			local v151 = p_u_117.retryId and (p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\136\224\184\176\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179" or "RESTARTING SOON") or v150
			v_u_2.Button(v118, "Begin", v151, 24, 511, 500, 85, function()
				-- upvalues: (copy) p_u_117, (copy) p_u_116, (copy) v_u_119, (copy) v_u_138
				if p_u_117.retryId then
					return
				elseif p_u_117.phase == "battle" then
					p_u_116:Close()
					return
				elseif p_u_117.phase == "result" then
					if v_u_119 then
						p_u_116:Request("RaidLobby", {}, function()
							-- upvalues: (ref) p_u_116
							p_u_116:RaidParty()
						end)
					else
						local v152 = p_u_116
						p_u_116:Toast(v152.gui and v152.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\173\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "WAIT FOR LEADER")
					end
				elseif v_u_138 and #p_u_117.members < 2 then
					local v153 = p_u_116
					p_u_116:Toast(v153.gui and v153.gui:GetAttribute("ThaiText") and "\224\184\138\224\184\167\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\173\224\184\181\224\184\129 1 \224\184\132\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\165\224\185\136\224\184\153" or "INVITE ANOTHER PLAYER", true)
				elseif v_u_119 then
					p_u_116:Request("RaidStart", {}, function()
						-- upvalues: (ref) p_u_116
						if not p_u_116.riftBattle then
							p_u_116:Close(true)
						end
					end)
				end
			end, v_u_138 and (p_u_117.retryId or (#p_u_117.members < 2 or not v_u_119)) and v_u_4.line or v_u_4.purple, 23)
			v_u_2.Button(v118, "Leave", p_u_116.gui and p_u_116.gui:GetAttribute("ThaiText") and "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "LEAVE PARTY", 548, 511, 503, 85, function()
				-- upvalues: (copy) p_u_116
				p_u_116:LeaveRaidParty()
			end, v_u_4.red, 22)
		end
	end
}
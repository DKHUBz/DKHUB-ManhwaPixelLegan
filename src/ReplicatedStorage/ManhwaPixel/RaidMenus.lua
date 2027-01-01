-- Path : ReplicatedStorage.ManhwaPixel.RaidMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.SceneTransition)
local v_u_5 = v_u_2.C
local v_u_6 = v_u_3.Text
local v_u_7 = v_u_3.Button
local v_u_8 = v_u_3.Panel
local v9 = {}
local v_u_10 = {
	[1] = v_u_5.green,
	[3] = v_u_5.red,
	[4] = v_u_5.purple
}
local v_u_11 = v_u_1.DropPercent
local v_u_12 = {
	["shadow"] = {
		["accent"] = "d58950",
		["fill"] = "34251f"
	},
	["regressor"] = {
		["accent"] = "d36c78",
		["fill"] = "292836"
	},
	["twin"] = {
		["accent"] = "58ae92",
		["fill"] = "182e2d"
	}
}
local function v_u_22(p13, p14) -- name: raidTheme
	-- upvalues: (copy) v_u_12, (copy) v_u_5
	local v15 = v_u_12[p14]
	local v16 = Color3.fromHex(v15.accent)
	local v17 = Color3.fromHex(v15.fill)
	p13:SetAttribute("MenuAccentHex", v15.accent)
	p13:SetAttribute("MenuFillHex", v15.fill)
	local v18 = p13.Parent.Parent.Parent
	v18.BackgroundColor3 = v16
	v18.EdgeHighlight.BackgroundColor3 = v16:Lerp(v_u_5.silver, 0.22)
	v18.Rim.BackgroundColor3 = v17
	v18.Rim.Face.BackgroundColor3 = v17
	local v19 = p13.TitleRibbon.Edge
	local v20 = v16:Lerp(v17, 0.48)
	v19.BackgroundColor3 = v16
	v19.EdgeHighlight.BackgroundColor3 = v16:Lerp(v_u_5.silver, 0.22)
	v19.Rim.BackgroundColor3 = v17
	v19.Rim.Face.BackgroundColor3 = v20
	for _, v21 in p13:GetChildren() do
		if v21.Name ~= "RibbonFold" then
			continue
		end
		v21.BackgroundColor3 = v16:Lerp(v17, 0.63)
	end
	return v16
end
local function v_u_35(p23, p24, p25, p26, p27, p28) -- name: encounterArt
	-- upvalues: (copy) v_u_8, (copy) v_u_12, (copy) v_u_2, (copy) v_u_4, (copy) v_u_1
	local v29 = v_u_8(p23, "RaidBossWell", p25, p26, p27, p28, Color3.fromHex(v_u_12[p24].accent))
	local v30 = v_u_2.Icon(v29, v_u_4.RaidAsset(p24), 0, 5, 5, p27 - 10)
	v30.Name = "RaidArenaArtwork"
	v30.ImageRectOffset = Vector2.zero
	v30.ImageRectSize = Vector2.zero
	v30.Size = UDim2.fromOffset(p27 - 10, p28 - 10)
	v30.ScaleType = Enum.ScaleType.Crop
	local v31 = p28 * 0.07
	local v32 = math.floor(v31)
	local v33 = math.max(6, v32)
	local v34 = v_u_2.EnemyArt(v29, v_u_1.RaidBosses[p24].enemy, v33, v33, p27 - v33 * 2, p28 - v33 * 2)
	v34.Name = "RaidBossPortrait"
	v34.ZIndex = v30.ZIndex + 1
end
local function v_u_49(p36) -- name: updateRetry
	-- upvalues: (copy) v_u_1
	local v37 = p36.raidRetryLabel
	local v38 = p36.result
	if v37 and (v37.Parent and (v38 and p36.modalPage == "raid_result")) then
		local v39 = p36.raid
		if v39 then
			v39 = p36.raid.party
		end
		local v40 = not (v39 and v39.auto or v39)
		if v40 then
			v40 = p36.p.settings.raidAuto
		end
		local v41 = nil
		if v39 and not v40 then
			local v42 = 0
			for _, v43 in ipairs(v39.members) do
				if not v43.ready then
					continue
				end
				v42 = v42 + 1
			end
			if v42 < #v39.members then
				v41 = "REMATCH READY " .. v42 .. " / " .. #v39.members
			end
		elseif not v40 then
			local v44 = v38.raidReadyIn or 0
			v41 = v44 > 0 and "RAID READY IN " .. v44 .. "s" or "AUTO RAID OFF / TAP RETRY OR ENABLE AUTO RAID"
		end
		local v45 = p36.raidManualButton
		if not v39 and (v45 and v45.Parent) then
			local v46 = v38.raidReadyIn or 0
			local v47 = v46 > 0 and "RAID READY IN " .. v46 .. "s" or (v38.win and "RAID AGAIN" or "RETRY")
			if v45.Text ~= v47 then
				v45.Text = v47
			end
			v45.Interactable = v46 == 0
		end
		if not v41 then
			local v48 = v38.raidRetryIn or v_u_1.Raid.AutoDelay
			v41 = v38.raidWait or (v48 > 0 and "RAID RESTART IN " .. v48 .. "s" or "STARTING RAID")
		end
		if v37.Text ~= v41 then
			v37.Text = v41
		end
	end
end
local function v_u_53(p50, p51) -- name: raidDropOdds
	-- upvalues: (copy) v_u_1
	local v52 = p50.gearDropRules or v_u_1.GearDropDefaults
	return v_u_1.GearDropOdds({
		["mode"] = "raid",
		["waveBoss"] = true,
		["diff"] = nil,
		["diff"] = p51
	}, v52, v_u_1.DropMultiplier(p50.p))
end
function v9.Attach(p54) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_5, (copy) v_u_7, (copy) v_u_49, (copy) v_u_1, (copy) v_u_53, (copy) v_u_2, (copy) v_u_8, (copy) v_u_10, (copy) v_u_35, (copy) v_u_22, (copy) v_u_11
	function p54.LeaveRaidParty(p_u_55, p_u_56) -- name: LeaveRaidParty
		local v57 = p_u_55.raid
		if v57 then
			v57 = p_u_55.raid.party
		end
		if v57 then
			if p_u_55.busy then
				p_u_55:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
			else
				p_u_55:Request("RaidLeave", {
					["room"] = v57.id
				}, function()
					-- upvalues: (copy) p_u_55, (copy) p_u_56
					local v58 = p_u_55
					local v59 = v58.raid
					if v59 then
						v59 = v58.raid.party
					end
					if v59 then
						p_u_55:RaidParty()
						return
					elseif p_u_56 then
						p_u_56()
					else
						p_u_55:Modes()
					end
				end)
			end
		else
			p_u_55:Modes()
			return
		end
	end
	local v_u_60 = p54.Request
	function p54.Request(p_u_61, p_u_62, p_u_63, p_u_64, p_u_65) -- name: Request
		-- upvalues: (ref) v_u_3, (ref) v_u_6, (ref) v_u_5, (ref) v_u_7, (copy) v_u_60
		local v_u_66 = p_u_61.raid
		if v_u_66 then
			v_u_66 = p_u_61.raid.party
		end
		if not v_u_66 or p_u_62 ~= "Start" and (p_u_62 ~= "DuelRequest" and p_u_62 ~= "DuelAccept") then
			return v_u_60(p_u_61, p_u_62, p_u_63, p_u_64, p_u_65)
		end
		local v67 = v_u_3.Page(p_u_61, "LEAVE PARTY?", 760, 346)
		p_u_61.modalPage = "leave_for_mode"
		v_u_6(v67, "RaidSwitchReason", "LEAVE YOUR PARTY TO SWITCH MODES", 24, 64, 712, 52, 25, v_u_5.gold, Enum.TextXAlignment.Center)
		v_u_6(v67, "RaidSwitchCost", "LEAVING DURING A FIGHT FORFEITS ITS REWARDS.", 30, 126, 700, 72, 19, v_u_5.silver, Enum.TextXAlignment.Center)
		v_u_7(v67, "StayInParty", "STAY IN PARTY", 26, 224, 340, 80, function()
			-- upvalues: (copy) p_u_61
			p_u_61:Raid()
		end, v_u_5.blue, 21)
		v_u_7(v67, "LeaveAndSwitch", "LEAVE AND CONTINUE", 388, 224, 346, 80, function()
			-- upvalues: (copy) p_u_61, (copy) v_u_66, (ref) v_u_60, (copy) p_u_62, (copy) p_u_63, (copy) p_u_64, (copy) p_u_65
			local v68 = p_u_61
			local v69 = v68.raid
			if v69 then
				v69 = v68.raid.party
			end
			if v69 and v69.id == v_u_66.id then
				p_u_61:LeaveRaidParty(function()
					-- upvalues: (ref) p_u_61, (ref) v_u_60, (ref) p_u_62, (ref) p_u_63, (ref) p_u_64, (ref) p_u_65
					p_u_61:Modes()
					v_u_60(p_u_61, p_u_62, p_u_63, p_u_64, p_u_65)
				end)
			else
				p_u_61:Modes()
			end
		end, v_u_5.red, 21)
	end
	local v_u_70 = p54.Apply
	function p54.Apply(p71, p72) -- name: Apply
		-- upvalues: (copy) v_u_70, (ref) v_u_49
		local v73 = p71.raid
		if v73 then
			v73 = p71.raid.party
		end
		local v74
		if v73 then
			v74 = v73.phase
		else
			v74 = v73
		end
		local v75
		if v73 then
			v75 = v73.revision
		else
			v75 = v73
		end
		local v76 = p71.raid
		if v76 then
			v76 = p71.raid.version
		end
		if p72 and (p72.raid and not p71.previewState) then
			p71.raid = p72.raid
			p71.raidReceivedAt = os.clock()
		end
		v_u_70(p71, p72)
		if p71.previewState then
			return
		end
		local v77 = p71.raid
		if v77 then
			v77 = p71.raid.party
		end
		v_u_49(p71)
		local v78 = p71.modalPage
		if v78 then
			v78 = p71.modalPage:match("^raid")
		end
		if p71.modalPage == "friend_menu" and (p72 and p72.raid) then
			local v79
			if v77 then
				v79 = v77.phase
			else
				v79 = v77
			end
			if v74 == v79 and (not v73 or (not v77 or v73.revision == v77.revision)) then
				local v80 = p71.shownInvite
				local v81 = p72.raid.invite
				if v81 then
					v81 = p72.raid.invite.expires
				end
				if v80 == v81 and p71.shownFriends == p72.raid.friendCount then
					if v73 and (v74 == "result" and (v77 and (v77.id == v73.id and (v77.phase == "lobby" and (not p71.overlay or p71.modalPage == "battle_result"))))) then
						p71:RaidParty()
					end
					if p71.modalPage == "dungeon_list" and (not p71.riftBattle and (p72 and (p72.raid and (not v77 and v76 ~= p72.raid.version)))) then
						p71:DungeonMenu()
					end
					if v77 and (v77.phase == "lobby" and (not v73 and (p72 and p72.restartParty))) then
						p71:RaidParty()
						return
					elseif v77 and (v77.phase == "vote" and (v74 ~= "vote" and (not v77.auto or (not p71.overlay or v78)))) then
						p71:RaidPetVote()
						return
					elseif v77 and (v77.phase == "battle" and (v74 ~= "battle" and v78)) then
						p71:Close(true)
						return
					elseif p71.modalPage == "raid_party" and (v77 and v77.revision ~= v75) then
						p71:RaidParty()
						return
					elseif (p71.modalPage == "raid_party" or p71.modalPage == "raid_result" and v73 or p71.modalPage == "leave_for_mode") and not v77 then
						p71:Modes()
						return
					elseif p71.modalPage == "raid_vote" and (v77 and (v77.phase == "vote" and v77.revision ~= v75)) then
						p71:RaidPetVote()
						return
					elseif p71.modalPage == "raid_vote" and (not v77 or v77.phase ~= "vote") then
						if v77 and v77.phase == "lobby" then
							p71:RaidParty()
						else
							p71:Close()
						end
					elseif p71.modalPage == "raid_result" and (v77 and v77.revision ~= v75) then
						if v77.phase == "lobby" then
							p71:RaidParty()
						else
							p71:RaidResult()
						end
					else
						if p71.modalPage == "raid_browse" and (p72 and (p72.raid and v76 ~= p72.raid.version)) then
							p71:RaidBrowse()
						end
						return
					end
				end
				if v77 and (v77.phase == "battle" or v77.phase == "vote") and not p71.riftBattle then
					p71:Close(true)
				else
					p71:Friends()
				end
			elseif v77 and (v77.phase == "battle" or v77.phase == "vote") and not p71.riftBattle then
				p71:Close(true)
			else
				p71:Friends()
			end
			if v73 and (v74 == "result" and (v77 and (v77.id == v73.id and (v77.phase == "lobby" and (not p71.overlay or p71.modalPage == "battle_result"))))) then
				p71:RaidParty()
			end
			if p71.modalPage == "dungeon_list" and (not p71.riftBattle and (p72 and (p72.raid and (not v77 and v76 ~= p72.raid.version)))) then
				p71:DungeonMenu()
			end
			if v77 and (v77.phase == "lobby" and (not v73 and (p72 and p72.restartParty))) then
				p71:RaidParty()
				return
			elseif v77 and (v77.phase == "vote" and (v74 ~= "vote" and (not v77.auto or (not p71.overlay or v78)))) then
				p71:RaidPetVote()
				return
			elseif v77 and (v77.phase == "battle" and (v74 ~= "battle" and v78)) then
				p71:Close(true)
				return
			elseif p71.modalPage == "raid_party" and (v77 and v77.revision ~= v75) then
				p71:RaidParty()
				return
			elseif (p71.modalPage == "raid_party" or p71.modalPage == "raid_result" and v73 or p71.modalPage == "leave_for_mode") and not v77 then
				p71:Modes()
				return
			elseif p71.modalPage == "raid_vote" and (v77 and (v77.phase == "vote" and v77.revision ~= v75)) then
				p71:RaidPetVote()
				return
			elseif p71.modalPage == "raid_vote" and (not v77 or v77.phase ~= "vote") then
				if v77 and v77.phase == "lobby" then
					p71:RaidParty()
				else
					p71:Close()
				end
			elseif p71.modalPage == "raid_result" and (v77 and v77.revision ~= v75) then
				if v77.phase == "lobby" then
					p71:RaidParty()
				else
					p71:RaidResult()
				end
			else
				if p71.modalPage == "raid_browse" and (p72 and (p72.raid and v76 ~= p72.raid.version)) then
					p71:RaidBrowse()
				end
				return
			end
		else
			if v73 and (v74 == "result" and (v77 and (v77.id == v73.id and (v77.phase == "lobby" and (not p71.overlay or p71.modalPage == "battle_result"))))) then
				p71:RaidParty()
			end
			if p71.modalPage == "dungeon_list" and (not p71.riftBattle and (p72 and (p72.raid and (not v77 and v76 ~= p72.raid.version)))) then
				p71:DungeonMenu()
			end
			if v77 and (v77.phase == "lobby" and (not v73 and (p72 and p72.restartParty))) then
				p71:RaidParty()
				return
			elseif v77 and (v77.phase == "vote" and (v74 ~= "vote" and (not v77.auto or (not p71.overlay or v78)))) then
				p71:RaidPetVote()
				return
			elseif v77 and (v77.phase == "battle" and (v74 ~= "battle" and v78)) then
				p71:Close(true)
				return
			elseif p71.modalPage == "raid_party" and (v77 and v77.revision ~= v75) then
				p71:RaidParty()
				return
			elseif (p71.modalPage == "raid_party" or p71.modalPage == "raid_result" and v73 or p71.modalPage == "leave_for_mode") and not v77 then
				p71:Modes()
				return
			elseif p71.modalPage == "raid_vote" and (v77 and (v77.phase == "vote" and v77.revision ~= v75)) then
				p71:RaidPetVote()
				return
			elseif p71.modalPage == "raid_vote" and (not v77 or v77.phase ~= "vote") then
				if v77 and v77.phase == "lobby" then
					p71:RaidParty()
				else
					p71:Close()
				end
			elseif p71.modalPage == "raid_result" and (v77 and v77.revision ~= v75) then
				if v77.phase == "lobby" then
					p71:RaidParty()
				else
					p71:RaidResult()
				end
			else
				if p71.modalPage == "raid_browse" and (p72 and (p72.raid and v76 ~= p72.raid.version)) then
					p71:RaidBrowse()
				end
				return
			end
		end
	end
	function p54.Raid(p82, p83, p84) -- name: Raid
		-- upvalues: (ref) v_u_1, (ref) v_u_53
		if p82.p then
			local v85 = v_u_1.RaidBosses[p83] and p83 and p83 or p82.raidSelectedHero
			if not v_u_1.RaidBosses[v85] then
				v85 = v_u_1.Raid.Order[1]
			end
			local v86 = tonumber(p84) or (p82.raidSelectedDifficulty or 1)
			local v87 = math.floor(v86)
			local v88 = #v_u_1.RaidDifficulties
			local v89 = math.clamp(v87, 1, v88)
			p82.raidSelectedHero = v85
			p82.raidSelectedDifficulty = v89
			local v90 = p82.raid
			if v90 then
				v90 = p82.raid.party
			end
			if v90 and not p82.riftBattle then
				if v90.phase == "vote" then
					p82:RaidPetVote()
				else
					p82:RaidParty()
				end
			else
				require(script.Parent.RaidSelection).Open(p82, v85, v89, v_u_53)
				return
			end
		else
			return
		end
	end
	function p54.RaidDrops(p91, p92, p93, p94) -- name: RaidDrops
		-- upvalues: (ref) v_u_1
		local v95 = p92 or (p91.raidSelectedHero or "shadow")
		local v96 = p93 or v_u_1.RaidDifficulties[p91.raidSelectedDifficulty or 1].id
		require(script.Parent.BossLootView).Raid(p91, v95, v96, nil, p94)
	end
	function p54.RaidBrowse(p_u_97) -- name: RaidBrowse
		-- upvalues: (ref) v_u_3, (ref) v_u_6, (ref) v_u_5, (ref) v_u_7, (ref) v_u_2, (ref) v_u_8, (ref) v_u_10, (ref) v_u_35, (ref) v_u_1
		local v98 = v_u_3.Page(p_u_97, "FIND RAID PARTY", 1120, 664, function()
			-- upvalues: (copy) p_u_97
			p_u_97:Raid()
		end)
		p_u_97.modalPage = "raid_browse"
		v_u_6(v98, "RaidBrowseHelp", "PARTIES IN THIS SERVER / UP TO 4 PLAYERS", 24, 48, 850, 28, 20, v_u_5.cyan)
		v_u_7(v98, "RaidRefresh", "REFRESH", 886, 42, 210, 44, function()
			-- upvalues: (copy) p_u_97
			local v_u_99 = p_u_97
			local v_u_100 = "RaidBrowse"
			v_u_99:Request("RaidBrowse", {}, function()
				-- upvalues: (copy) v_u_100, (copy) v_u_99
				if v_u_100 then
					v_u_99[v_u_100](v_u_99)
				end
			end)
		end, v_u_5.blue, 18)
		local v101 = v_u_2.Scroll(v98, 24, 102, 1072, 526, 526)
		local v102 = p_u_97.raid and (p_u_97.raid.rooms or {}) or {}
		for v103, v_u_104 in ipairs(v102) do
			local v105 = v_u_8(v101, "RaidRoom_" .. v_u_104.id, 4, (v103 - 1) * 112, 1044, 100, v_u_10[v_u_104.diff])
			v_u_35(v105, v_u_104.boss, 8, 8, 136, 84)
			v_u_3.RaidElement(v105, v_u_104.boss, 603, 30, 190, 40)
			v_u_6(v105, "RaidHost", v_u_104.name .. "\'S PARTY", 160, 8, 431, 28, 22, v_u_5.gold)
			v_u_6(v105, "RaidRoomInfo", v_u_1.RaidBosses[v_u_104.boss].name .. " / " .. v_u_1.RaidDifficulty(v_u_104.diff).name .. " / " .. v_u_104.count .. " OF 4", 160, 44, 431, 43, 18, v_u_5.silver)
			v_u_7(v105, "RaidJoin_" .. v_u_104.id, "JOIN", 810, 20, 210, 58, function()
				-- upvalues: (copy) p_u_97, (copy) v_u_104
				local v_u_106 = p_u_97
				local v_u_107 = "RaidParty"
				v_u_106:Request("RaidJoin", {
					["room"] = v_u_104.id
				}, function()
					-- upvalues: (copy) v_u_107, (copy) v_u_106
					if v_u_107 then
						v_u_106[v_u_107](v_u_106)
					end
				end)
			end, v_u_5.green)
		end
		if #v102 == 0 then
			local v_u_108 = p_u_97.raidSelectedHero or "shadow"
			local v_u_109 = v_u_1.RaidDifficulties[p_u_97.raidSelectedDifficulty or 1]
			local v110 = v_u_2.Frame(v101, "EmptyRaid", 4, 14, 1052, 490, v_u_5.bg)
			v_u_35(v110, v_u_108, 24, 62, 478, 312)
			v_u_3.RaidElement(v110, v_u_108, 304, 397, 194, 36)
			v_u_6(v110, "Target", v_u_1.RaidBosses[v_u_108].name, 23, 390, 275, 50, 24, v_u_5.gold, Enum.TextXAlignment.Center)
			v_u_6(v110, "NoRaidRooms", "NO OPEN PARTIES", 515, 61, 510, 68, 29, v_u_5.silver, Enum.TextXAlignment.Center)
			v_u_6(v110, "RaidInvite", "Host a party and invite up to 3 teammates.", 524, 143, 492, 90, 22, v_u_5.muted, Enum.TextXAlignment.Center)
			v_u_6(v110, "Difficulty", v_u_109.name, 520, 252, 500, 43, 23, v_u_5.gold, Enum.TextXAlignment.Center)
			v_u_7(v110, "HostRaid", "CREATE PARTY", 546, 305, 450, 76, function()
				-- upvalues: (copy) p_u_97, (copy) v_u_108, (copy) v_u_109
				local v_u_111 = p_u_97
				local v_u_112 = "RaidParty"
				v_u_111:Request("RaidCreate", {
					["boss"] = v_u_108,
					["diff"] = v_u_109.id
				}, function()
					-- upvalues: (copy) v_u_112, (copy) v_u_111
					if v_u_112 then
						v_u_111[v_u_112](v_u_111)
					end
				end)
			end, v_u_5.green, 23)
			v_u_7(v110, "EditRaid", "CHANGE BOSS", 546, 393, 450, 60, function()
				-- upvalues: (copy) p_u_97
				p_u_97:Raid()
			end, v_u_5.blue, 19)
		end
		local v113 = UDim2.fromOffset
		local v114 = #v102 * 112
		v101.CanvasSize = v113(0, (math.max(526, v114)))
	end
	function p54.RaidParty(p_u_115) -- name: RaidParty
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_22, (ref) v_u_6, (ref) v_u_5, (ref) v_u_2, (ref) v_u_8, (ref) v_u_7, (ref) v_u_35, (ref) v_u_10, (ref) v_u_11
		local v_u_116 = p_u_115.raid
		if v_u_116 then
			v_u_116 = p_u_115.raid.party
		end
		if v_u_116 then
			if v_u_116.phase == "vote" then
				p_u_115:RaidPetVote()
				return
			elseif v_u_116.mode == "dungeon" then
				p_u_115:DungeonParty(v_u_116)
				return
			else
				local v_u_117 = v_u_116.leader == p_u_115.p.userId
				local v118 = v_u_3.Page(p_u_115, "RAID PARTY", 1120, 664, function()
					-- upvalues: (copy) p_u_115
					p_u_115:Modes()
				end)
				p_u_115.modalPage = "raid_party"
				v_u_1.WatchGemPreview(p_u_115, function()
					-- upvalues: (copy) p_u_115
					p_u_115:RaidParty()
				end)
				local v119 = 0
				local v120 = nil
				local v121 = nil
				for _, v122 in ipairs(v_u_116.members) do
					if v122.id == v_u_116.leader then
						v120 = v122
					end
					if v122.id ~= p_u_115.p.userId then
						continue
					end
					v121 = v122
				end
				for _, v123 in ipairs(v_u_116.squad) do
					for _, v124 in ipairs(v_u_116.members) do
						if v124.id ~= v123.ownerId then
							continue
						end
						v119 = v119 + (v124.stats and v124.stats[v123.key] and (v124.stats[v123.key].power or 0) or 0)
					end
				end
				local v125 = v_u_1.RaidDifficulty(v_u_116.diff)
				local v126 = v_u_22(v118, v_u_116.boss)
				v_u_6(v118, "RaidPartyHeading", (v120 and v120.name or "LEADER") .. "\'S PARTY / " .. v_u_1.RaidBosses[v_u_116.boss].name .. " / " .. #v_u_116.members .. " OF 4", 20, 44, 620, 30, 20, v_u_5.gold)
				v_u_6(v118, "RaidSquadPower", "SQUAD " .. v_u_2.Number(v119) .. " / REC LV " .. v125.level .. " / " .. v_u_2.Number(v125.rec), 654, 48, 440, 26, 17, v125.rec <= v119 and v_u_5.green or v_u_5.orange, Enum.TextXAlignment.Right)
				local v127 = {
					[4] = 1,
					[3] = 2,
					[1] = 3,
					[2] = 4
				}
				for v_u_128 = 1, 4 do
					local v_u_129 = v_u_116.squad[v_u_128]
					local v130 = 20 + ((v_u_128 <= 2 and 5 - v_u_128 or v_u_128 - 2) - 1) * 272
					local v131 = v_u_8(v118, "RaidFormation_" .. v_u_128, v130, 82, 262, 232, v_u_5.panel:Lerp(v_u_5.bg, 0.23))
					if v_u_129 then
						local v_u_132 = nil
						for _, v133 in ipairs(v_u_116.members) do
							if v133.id ~= v_u_129.ownerId then
								continue
							end
							v_u_132 = v133
						end
						local v_u_134 = v_u_132.heroes[v_u_129.key]
						local v135 = v_u_132.pick == v_u_129.key
						v_u_2.HunterTile(v131, "Portrait", v_u_129.key, v_u_134, 76, 8, 110, 0.62, v_u_134.look)
						v_u_2.Badges(v131, v_u_129.key, v_u_134.awake, 54, 121, 14)
						v_u_6(v131, "FormationHunter", v_u_2.DivineView.title("hero", v_u_129.key, v_u_1.Heroes[v_u_129.key].shortName), 8, 142, 246, 22, 16, v_u_5.silver, Enum.TextXAlignment.Center)
						v_u_6(v131, "FormationOwner", (v135 and (v_u_132.vip and "[VIP] " or "") or "FILLED IN BY ") .. v_u_129.ownerName .. (v135 and v_u_132.id == v_u_116.leader and " (LEADER)" or ""), 8, 165, 246, 22, 14, v_u_129.ownerId == p_u_115.p.userId and v_u_5.gold or (v135 and v_u_5.cyan or v_u_5.muted), Enum.TextXAlignment.Center)
						v_u_6(v131, "FormationPower", v135 and ("POWER " .. v_u_2.Number(v_u_132.power) or "OPEN SPOT / A PLAYER CAN STILL JOIN") or "OPEN SPOT / A PLAYER CAN STILL JOIN", 8, 188, 246, 19, 13, v_u_5.muted, Enum.TextXAlignment.Center)
						v_u_6(v131, "FormationRow", (v_u_128 <= 2 and "FRONT " or "BACK ") .. (v_u_128 % 2 == 1 and "L" or "R"), 8, 211, 246, 18, 15, v_u_128 <= 2 and v_u_5.orange or v_u_5.blue, Enum.TextXAlignment.Center)
						if v_u_132.pet and v135 then
							local v136 = v_u_1.PetDef(v_u_132.pet)
							local v137 = v_u_2.PetTile(v131, 8, 8, 44, v136.r)
							local v138 = v_u_2.Icon(v137, v_u_1.Assets.Pets, 11 + v136.r, 0, 0, v137.Size.X.Offset)
							v_u_2.PetForms.Apply(v138, v136, v_u_132.pet.shiny)
						end
						if v135 and v_u_132.id ~= p_u_115.p.userId then
							v_u_7(v131, "RaidInspect_" .. v_u_132.id, "INSPECT", 190, 6, 68, 36, function()
								-- upvalues: (copy) v_u_134, (ref) v_u_132, (copy) p_u_115, (copy) v_u_129
								local v139 = {}
								for _, v140 in ipairs(v_u_134.gear) do
									if not (v_u_132.gear and v_u_132.gear[v140]) then
										continue
									end
									local v141 = v_u_132.gear[v140]
									table.insert(v139, v141)
								end
								p_u_115:ForeignRaidHunter({
									["key"] = v_u_129.key,
									["awake"] = v_u_134.awake,
									["loadout"] = v_u_134,
									["ownerName"] = v_u_132.name,
									["ownerId"] = v_u_132.id,
									["gear"] = v139
								})
							end, v_u_5.purple, 12)
						end
						if not v_u_117 or v_u_116.phase ~= "lobby" then
							break
						end
						for _, v142 in ipairs({ -1, 1 }) do
							local v_u_143 = v127[(v_u_128 <= 2 and 5 - v_u_128 or v_u_128 - 2) + v142]
							if not (v_u_143 and v_u_116.squad[v_u_143]) then
								continue
							end
							v_u_7(v131, "RaidMove_" .. v_u_128 .. "_" .. v_u_143, v142 < 0 and "<" or ">", v142 < 0 and 10 or 196, 66, 56, 46, function()
								-- upvalues: (copy) p_u_115, (copy) v_u_128, (copy) v_u_143
								local v_u_144 = p_u_115
								local v_u_145 = "RaidParty"
								v_u_144:Request("RaidMove", {
									["from"] = v_u_128,
									["to"] = v_u_143
								}, function()
									-- upvalues: (copy) v_u_145, (copy) v_u_144
									if v_u_145 then
										v_u_144[v_u_145](v_u_144)
									end
								end)
							end, v_u_5.blue, 24)
						end
					else
						v_u_6(v131, "RaidEmptySlot", "EMPTY / WAITING FOR A HUNTER", 16, 90, 230, 50, 22, v_u_5.muted, Enum.TextXAlignment.Center)
					end
				end
				v_u_6(v118, "RaidPickHeading", "YOUR FIGHTER (TAP TO PICK)", 20, 328, 500, 24, 18, v_u_5.gold)
				for v146, v_u_147 in ipairs(v121 and (v121.team or {}) or {}) do
					local v148 = p_u_115.p.heroes[v_u_147]
					local _, v151 = v_u_7(v118, "RaidPick_" .. v_u_147, "", 20 + (v146 - 1) * 126, 356, 118, 132, function()
						-- upvalues: (copy) p_u_115, (copy) v_u_147
						local v_u_149 = p_u_115
						local v_u_150 = "RaidParty"
						v_u_149:Request("RaidPick", {
							["key"] = v_u_147
						}, function()
							-- upvalues: (copy) v_u_150, (copy) v_u_149
							if v_u_150 then
								v_u_149[v_u_150](v_u_149)
							end
						end)
					end, v121 and v121.pick == v_u_147 and v_u_5.gold or v_u_5.line)
					v_u_2.HunterTile(v151, "Portrait", v_u_147, v148, 7, 5, 92, 0.62, v_u_1.HunterLook(p_u_115.p, v_u_147))
					v_u_6(v151, "PickHunter", v_u_1.Heroes[v_u_147].shortName, 5, 102, 108, 28, 12, v_u_5.silver, Enum.TextXAlignment.Center)
				end
				v_u_6(v118, "RaidLobbyDifficulty", "DIFFICULTY", 550, 328, 155, 24, 17, v_u_5.gold)
				v_u_3.RaidElement(v118, v_u_116.boss, 708, 320, 180, 32)
				v_u_3.RaidElement(v118, v_u_116.boss, 897, 320, 197, 32, true)
				if v_u_116.phase == "lobby" and #v_u_116.members < 4 then
					v_u_7(v118, "InviteFriends", "INVITE FRIENDS", 20, 518, 292, 81, function()
						-- upvalues: (copy) p_u_115
						p_u_115:Friends()
					end, v_u_5.green, 20)
					v_u_7(v118, "PartyTrade", "TRADE", 326, 518, 191, 81, function()
						-- upvalues: (copy) p_u_115
						p_u_115:Trade()
					end, v_u_5.cyan, 20)
				elseif v_u_116.phase == "lobby" or v_u_116.phase == "result" then
					v_u_35(v118, v_u_116.boss, 20, 504, 180, 110)
					v_u_7(v118, "PartyTrade", "TRADE", 216, 518, 301, 81, function()
						-- upvalues: (copy) p_u_115
						p_u_115:Trade()
					end, v_u_5.cyan, 20)
				else
					v_u_35(v118, v_u_116.boss, 20, 504, 180, 110)
					local v152 = v_u_1.RaidBosses[v_u_116.boss]
					v_u_6(v118, "RaidPartyBoss", v152.name, 216, 514, 306, 37, 25, v126:Lerp(v_u_5.silver, 0.35))
					v_u_6(v118, "RaidPartyTrait", v152.trait, 216, 555, 306, 45, 17, v_u_5.muted)
				end
				v_u_7(v118, "RaidDiffPrev", "<<", 550, 356, 58, 46, function()
					-- upvalues: (copy) v_u_117, (ref) v_u_1, (copy) v_u_116, (copy) p_u_115
					if v_u_117 then
						local _, v153 = v_u_1.RaidDifficulty(v_u_116.diff)
						local v_u_154 = p_u_115
						local v155 = {}
						local v156 = v_u_1.RaidDifficulties
						local v157 = v153 - 1
						v155.diff = v156[math.max(1, v157)].id
						local v_u_158 = "RaidParty"
						v_u_154:Request("RaidConfigure", v155, function()
							-- upvalues: (copy) v_u_158, (copy) v_u_154
							if v_u_158 then
								v_u_154[v_u_158](v_u_154)
							end
						end)
					end
				end, v_u_5.blue, 22)
				v_u_6(v_u_8(v118, "RaidDifficultyPlate", 614, 356, 416, 46, v_u_10[v_u_116.diff]), "RaidPartyDiff", v125.name, 6, 5, 404, 36, 23, v_u_5.silver, Enum.TextXAlignment.Center)
				v_u_7(v118, "RaidDiffNext", ">>", 1036, 356, 58, 46, function()
					-- upvalues: (copy) v_u_117, (ref) v_u_1, (copy) v_u_116, (copy) p_u_115
					if v_u_117 then
						local _, v159 = v_u_1.RaidDifficulty(v_u_116.diff)
						local v_u_160 = p_u_115
						local v161 = {}
						local v162 = v_u_1.RaidDifficulties
						local v163 = v159 + 1
						v161.diff = v162[math.min(3, v163)].id
						local v_u_164 = "RaidParty"
						v_u_160:Request("RaidConfigure", v161, function()
							-- upvalues: (copy) v_u_164, (copy) v_u_160
							if v_u_164 then
								v_u_160[v_u_164](v_u_160)
							end
						end)
					end
				end, v_u_5.blue, 22)
				local v165 = v_u_116.diff
				local v166 = p_u_115.gearDropRules or v_u_1.GearDropDefaults
				local v167, v168 = v_u_1.GearDropOdds({
					["mode"] = "raid",
					["waveBoss"] = true,
					["diff"] = nil,
					["diff"] = v165
				}, v166, v_u_1.DropMultiplier(p_u_115.p))
				v_u_6(v118, "RaidLobbyLoot", "GEAR " .. v_u_11(v167) .. " (\195\151" .. v_u_1.DropMultiplier(p_u_115.p) .. ") / MYTHIC " .. v_u_11(v167 * v168[4]) .. " / SECRET " .. v_u_11(v167 * v168[5]), 550, 404, 544, 20, 15, Color3.fromHex("E4BEFF"))
				local v169 = v_u_2.Integer(v_u_1.RaidGemQuote(p_u_115.p, v_u_116.boss, v125, 25)) .. "-" .. v_u_2.Integer(v_u_1.RaidGemQuote(p_u_115.p, v_u_116.boss, v125, 100))
				v_u_6(v118, "RaidLobbyMedals", "MEDAL " .. v_u_11(v125.medalRate) .. " EACH / " .. v169 .. " GEMS (" .. v_u_1.GemBonusLabel(p_u_115.p) .. ")", 550, 425, 544, 20, 15, v_u_5.silver)
				v_u_6(v118, "RaidSquadNote", "FRONT TWO SLOTS TANK. PARTY GEMS 25-100% BY DEPLOYED POWER OR CONTRIBUTION. SUPPORT COUNTS.", 550, 446, 544, 42, 14, v_u_5.muted)
				v_u_7(v118, "RaidStart", v_u_116.phase == "battle" and "BACK TO BATTLE" or (v_u_116.phase == "result" and "RAID RESULT" or (v_u_117 and "START RAID" or "WAIT FOR LEADER")), 550, 502, 330, 70, function()
					-- upvalues: (copy) v_u_116, (copy) p_u_115, (copy) v_u_117
					if v_u_116.phase == "battle" then
						p_u_115:Close()
						return
					elseif v_u_116.phase == "result" then
						p_u_115:RaidResult()
					elseif v_u_117 then
						p_u_115:Request("RaidStart", {}, function()
							-- upvalues: (ref) p_u_115
							local v170 = p_u_115
							local v171 = v170.raid
							if v171 then
								v171 = v170.raid.party
							end
							if p_u_115.modalPage == "raid_party" and v171 then
								if v171.phase == "vote" then
									p_u_115:RaidPetVote()
								elseif v171.phase == "battle" then
									p_u_115:Close(true)
								end
							else
								return
							end
						end)
					end
				end, v_u_5.red, 24)
				v_u_7(v118, "RaidLeave", "LEAVE PARTY", 894, 502, 200, 70, function()
					-- upvalues: (copy) p_u_115
					p_u_115:LeaveRaidParty()
				end, v_u_5.orange, 18)
				if v_u_117 and v_u_116.phase ~= "battle" then
					v_u_7(v118, "RaidCloseParty", "CLOSE PARTY", 894, 578, 200, 43, function()
						-- upvalues: (copy) p_u_115
						local v_u_172 = p_u_115
						local v_u_173 = "Modes"
						v_u_172:Request("RaidClose", {}, function()
							-- upvalues: (copy) v_u_173, (copy) v_u_172
							if v_u_173 then
								v_u_172[v_u_173](v_u_172)
							end
						end)
					end, v_u_5.line, 16)
				end
				if v_u_117 then
					v_u_7(v118, "RaidPartyAuto", "AUTO RAID: " .. (v_u_116.auto and "ON" or "OFF"), 550, 578, 330, 43, function()
						-- upvalues: (copy) p_u_115, (copy) v_u_116
						local v_u_174 = p_u_115
						local v_u_175 = "RaidParty"
						v_u_174:Request("Setting", {
							["key"] = "raidAuto",
							["value"] = nil,
							["value"] = not v_u_116.auto
						}, function()
							-- upvalues: (copy) v_u_175, (copy) v_u_174
							if v_u_175 then
								v_u_174[v_u_175](v_u_174)
							end
						end)
					end, v_u_116.auto and v_u_5.green or v_u_5.line, 18)
				else
					v_u_6(v118, "RaidAutoNote", v_u_116.auto and "AUTO RAID IS ON / RESTARTS AFTER EVERY RESULT" or "THE LEADER STARTS THE NEXT RAID", 550, 584, 544, 30, 14, v_u_5.muted)
				end
			end
		else
			p_u_115:Raid()
			return
		end
	end
	function p54.RaidPetVote(p_u_176) -- name: RaidPetVote
		-- upvalues: (ref) v_u_3, (ref) v_u_22, (ref) v_u_35, (ref) v_u_6, (ref) v_u_5, (ref) v_u_1, (ref) v_u_8, (ref) v_u_2, (ref) v_u_7
		local v177 = p_u_176.raid
		if v177 then
			v177 = p_u_176.raid.party
		end
		if v177 and v177.phase == "vote" then
			local v178 = v_u_3.Page(p_u_176, "VOTE: WHOSE PET COMES ALONG?", 1120, 664)
			p_u_176.modalPage = "raid_vote"
			v_u_22(v178, v177.boss)
			v_u_35(v178, v177.boss, 930, 44, 164, 88)
			v_u_3.RaidElement(v178, v177.boss, 716, 98, 192, 34)
			v_u_6(v178, "RaidPetVoteHelp", "ONE PET BUFFS THE WHOLE SQUAD. MOST VOTES WINS; A TIE USES THE LEADER\'S VOTE.", 24, 46, 884, 46, 17, v_u_5.silver)
			local v_u_179 = v_u_6(v178, "RaidPetVoteTimer", "", 24, 100, 675, 28, 22, v_u_5.gold)
			local v_u_180 = "vote"
			local v_u_181 = "VOTE ENDS IN "
			task.spawn(function()
				-- upvalues: (copy) v_u_179, (copy) p_u_176, (copy) v_u_180, (copy) v_u_181
				while v_u_179.Parent do
					local v182 = p_u_176
					local v183 = v182.raid
					if v183 then
						v183 = v182.raid.party
					end
					if not v183 or v183.phase ~= v_u_180 then
						return
					end
					local v184 = v_u_179
					local v185 = v_u_181
					local v186 = v183.left - (os.clock() - (p_u_176.raidReceivedAt or os.clock()))
					local v187 = math.ceil(v186)
					v184.Text = v185 .. math.max(0, v187) .. "s"
					task.wait(0.2)
				end
			end)
			local v188 = {}
			for _, v189 in ipairs(v177.members) do
				if not v189.pet then
					continue
				end
				table.insert(v188, v189)
			end
			for v190, v_u_191 in ipairs(v188) do
				local v192 = v_u_1.PetDef(v_u_191.pet)
				local v193 = v_u_8(v178, "RaidPetCandidate_" .. v_u_191.id, 24 + (v190 - 1) * 270, 148, 258, 420, Color3.fromHex(v_u_1.Rarity[v192.r].color))
				v_u_2.PetRim(v193, v192.r)
				local v194 = v_u_2.Icon(v193, v_u_1.Assets.Pets, 11 + v192.r, 54, 10, 150)
				v_u_2.PetForms.Apply(v194, v192, v_u_191.pet.shiny)
				v_u_6(v193, "VotePetName", v_u_2.DivineView.title("pet", v192.id, (v_u_191.pet.shiny and "SHINY " or "") .. v192.name), 12, 176, 234, 48, 21, v_u_5.silver)
				v_u_6(v193, "VotePetOwner", v_u_191.name .. "\'S PET", 12, 230, 234, 30, 16, v_u_5.cyan)
				local v195 = 0
				for _, v196 in pairs(v177.votes) do
					if v196 ~= v_u_191.id then
						continue
					end
					v195 = v195 + 1
				end
				v_u_6(v193, "VotePetBoost", "TEAM " .. string.upper(v192.stat) .. " +" .. string.format("%.1f%%", v_u_1.PetBoost(v_u_191.pet) * 100), 12, 272, 234, 46, 17, v_u_5.gold)
				v_u_6(v193, "PetVoteCount", v195 .. " VOTES", 12, 322, 234, 26, 20, v_u_5.silver)
				local v197 = v_u_7
				local v198 = "RaidVote_" .. v_u_191.id
				local v199 = v177.votes
				local v200 = p_u_176.p.userId
				v197(v193, v198, v199[tostring(v200)] == v_u_191.id and "VOTED" or "VOTE", 12, 360, 234, 48, function()
					-- upvalues: (copy) p_u_176, (copy) v_u_191
					local v_u_201 = p_u_176
					local v_u_202 = "RaidPetVote"
					v_u_201:Request("RaidVote", {
						["owner"] = v_u_191.id
					}, function()
						-- upvalues: (copy) v_u_202, (copy) v_u_201
						if v_u_202 then
							v_u_201[v_u_202](v_u_201)
						end
					end)
				end, v_u_5.green, 21)
			end
			v_u_7(v178, "RaidVoteLeave", "LEAVE PARTY", 24, 594, 300, 48, function()
				-- upvalues: (copy) p_u_176
				p_u_176:LeaveRaidParty()
			end, v_u_5.red, 19)
		else
			p_u_176:RaidParty()
		end
	end
	local v_u_203 = p54.BattleResult
	function p54.BattleResult(p204) -- name: BattleResult
		-- upvalues: (copy) v_u_203
		if p204.result and p204.result.mode == "raid" then
			p204:RaidResult()
		else
			v_u_203(p204)
		end
	end
	function p54.RaidResult(p_u_205) -- name: RaidResult
		-- upvalues: (ref) v_u_3, (ref) v_u_22, (ref) v_u_35, (ref) v_u_6, (ref) v_u_1, (ref) v_u_2, (ref) v_u_5, (ref) v_u_8, (ref) v_u_7, (ref) v_u_49
		local v206 = p_u_205.result
		if v206 and v206.mode == "raid" then
			local v207 = v206.reward or {}
			local v_u_208 = p_u_205.raid
			if v_u_208 then
				v_u_208 = p_u_205.raid.party
			end
			local v209 = v_u_3.Page(p_u_205, v206.win and "RAID VICTORY!" or "RAID DEFEAT", 900, 600)
			p_u_205.modalPage = "raid_result"
			p_u_205.resultOverlay = p_u_205.overlay
			local v_u_210 = p_u_205.b
			if v_u_210 then
				v_u_210 = p_u_205.b.id
			end
			local v_u_211 = p_u_205.b and p_u_205.b.diff or (v_u_208 and (v_u_208.diff or 1) or 1)
			local v_u_212 = not (v_u_208 and v_u_208.auto or v_u_208)
			if v_u_212 then
				v_u_212 = p_u_205.p.settings.raidAuto
			end
			local function v215() -- name: toggle
				-- upvalues: (copy) p_u_205, (copy) v_u_210, (copy) v_u_212
				local v213 = p_u_205.modalPage == "raid_result" and p_u_205.b and (p_u_205.b.id == v_u_210 and (p_u_205.b.done and p_u_205.result))
				if v213 then
					v213 = p_u_205.result.mode == "raid"
				end
				if v213 then
					p_u_205:Request("Setting", {
						["key"] = "raidAuto",
						["value"] = nil,
						["value"] = not v_u_212
					}, function()
						-- upvalues: (ref) p_u_205, (ref) v_u_210
						local v214 = p_u_205.modalPage == "raid_result" and p_u_205.b and (p_u_205.b.id == v_u_210 and (p_u_205.b.done and p_u_205.result))
						if v214 then
							v214 = p_u_205.result.mode == "raid"
						end
						if v214 then
							p_u_205:RaidResult()
						end
					end)
				end
			end
			local v_u_216 = p_u_205.b and p_u_205.b.mode == "raid" and p_u_205.b.raidHero or v_u_208 and v_u_208.boss or (p_u_205.raidSelectedHero or "shadow")
			local v217 = v_u_22(v209, v_u_216)
			v_u_35(v209, v_u_216, 24, 44, 150, 90)
			v_u_6(v209, "RaidResultStats", v_u_1.RaidBosses[v_u_216].name .. " / TEAM DAMAGE " .. v_u_2.Number(v206.damage), 192, 48, 438, 38, 19, v217:Lerp(v_u_5.silver, 0.35))
			local v218 = v_u_8(v209, "RaidClock", 640, 43, 236, 48, v_u_5.line)
			v_u_6(v218, "RaidClockTitle", p_u_205.b and p_u_205.b.timedOut and "TIME UP" or "TIME USED", 5, 2, 120, 40, 16, v_u_5.silver, Enum.TextXAlignment.Center)
			v_u_6(v218, "RaidElapsed", v_u_1.Raid.Clock(v206.time), 126, 2, 100, 40, 24, v206.win and v_u_5.green or v_u_5.orange, Enum.TextXAlignment.Center)
			local v219 = v_u_6(v209, "RaidResultCurrency", "+" .. v_u_2.Integer(v207.gems or 0) .. " GEMS / +" .. (v207.ore or 0) .. " ORE" .. (v207.scroll and (" / " .. v207.scroll.label .. " XP x" .. v207.scroll.count or "") or "") .. ((v207.crestDrops or 0) > 0 and " / +1 CREST TOKEN" or ""), 192, 96, 684, 38, 21, v_u_5.gold)
			local v220 = v_u_3.FirstEntry
			local v221 = v209
			local v222 = "result_"
			local v223 = p_u_205.b
			if v223 then
				v223 = p_u_205.b.id
			end
			if v220(v221, v222 .. tostring(v223)) then
				v_u_3.EnterArt(v219, 0, 14)
				if p_u_205.audio then
					p_u_205.audio:Play(v206.win and "reward" or "error")
				end
			end
			local v224 = v_u_2.Scroll(v209, 24, 148, 852, 296, 296)
			local v225 = v207.medals or {}
			for v226, v227 in ipairs(v225) do
				local v228 = 12 + (v226 - 1) * 274
				v_u_2.MedalArt(v224, v227, v228, 4, 80)
				v_u_6(v224, "ResultMedal_" .. v227, v_u_1.Heroes[v227].shortName .. " MEDAL x1", v228 + 86, 12, 178, 68, 16, v_u_5.pink)
			end
			if v206.win then
				if #v225 >= 3 then
					v_u_6(v224, "RaidCreditEarned", "+1 RAID CREDIT", 12, 86, 816, 26, 18, v_u_5.gold, Enum.TextXAlignment.Center)
				else
					v_u_6(v224, "RaidCreditEarned", "+1 RAID CREDIT", 556, 22, 272, 42, 18, v_u_5.gold, Enum.TextXAlignment.Center)
				end
			end
			for v229, v230 in ipairs(v207.gear or {}) do
				local v231 = v_u_1.GearById[v230.def]
				v_u_2.GearArt(v224, v231, 12 + (v229 - 1) * 260, 116, 88, v230)
				v_u_6(v224, "ResultGear_" .. v229, v231.name .. " / " .. v_u_1.Grade(v230.q), 110 + (v229 - 1) * 260, 128, 600, 58, 20, v_u_5.silver)
			end
			if v206.win and #(v207.medals or {}) == 0 then
				v_u_6(v224, "RaidMedalOutcome", "NO AWAKENING MEDAL THIS CLEAR", 12, 16, 508, 54, 19, v_u_5.muted)
			end
			if v206.win and #(v207.gear or {}) == 0 then
				local v232 = v207.salvage
				v_u_6(v224, "RaidGearOutcome", v232 and (v_u_1.GearById[v232.def].name .. (v232.reason == "BAG FULL" and " / BAG FULL / +" .. v232.gems .. " GEMS" or " / AUTO SALVAGED / +" .. v232.gems .. " GEMS / +" .. v232.ore .. " ORE") or "NO GEAR DROPPED THIS CLEAR") or "NO GEAR DROPPED THIS CLEAR", 12, 116, 816, 56, 18, v_u_5.muted)
			end
			if v206.win and (v207.raidGemPercent and v207.raidGemPercent < 100) then
				v_u_6(v224, "RaidGemShare", "PARTY GEMS " .. v207.raidGemPercent .. "% / DEPLOYED POWER AND CONTRIBUTION", 12, 216, 816, 30, 17, v_u_5.gold)
				v_u_6(v224, "RaidGemHelp", "DAMAGE, HEALING, SHIELDS, BUFFS AND TANKING COUNT", 12, 248, 816, 30, 16, v_u_5.silver)
			else
				v_u_6(v224, "RaidRewardDestination", v206.win and "REWARDS ADDED TO YOUR ACCOUNT / GEAR FOLLOWS YOUR AUTO SALVAGE FILTERS" or "NO VICTORY REWARDS / EDIT YOUR SQUAD AND TRY AGAIN", 12, 216, 816, 60, 17, v_u_5.muted)
			end
			if v_u_208 then
				local v_u_233 = nil
				for _, v234 in ipairs(v_u_208.members) do
					if v234.id ~= p_u_205.p.userId then
						continue
					end
					v_u_233 = v234
				end
				p_u_205.raidRetryLabel = v_u_6(v209, "RaidReadyCount", "", 24, 450, v_u_208.leader == p_u_205.p.userId and 378 or 690, 46, 17, v_u_5.cyan, Enum.TextXAlignment.Center)
				v_u_7(v209, "ResultTrade", "TRADE", v_u_208.leader == p_u_205.p.userId and 412 or 728, 450, 148, 46, function()
					-- upvalues: (copy) p_u_205
					p_u_205:Trade()
				end, v_u_5.cyan, 17)
				if v_u_208.leader == p_u_205.p.userId then
					v_u_7(v209, "RaidResultAuto", "AUTO RAID: " .. (v_u_212 and "ON" or "OFF"), 570, 450, 306, 46, v215, v_u_212 and v_u_5.green or v_u_5.blue, 18)
				end
				v_u_7(v209, "RaidRematchReady", v_u_208.auto and "AUTO RAID IS ON" or (v_u_233 and v_u_233.ready and "CANCEL READY" or "READY FOR REMATCH"), 24, 506, 310, 60, function()
					-- upvalues: (copy) p_u_205, (copy) v_u_210, (copy) v_u_208, (ref) v_u_233
					local v235 = p_u_205.modalPage == "raid_result" and p_u_205.b and (p_u_205.b.id == v_u_210 and (p_u_205.b.done and p_u_205.result))
					if v235 then
						v235 = p_u_205.result.mode == "raid"
					end
					if v235 then
						if v_u_208.auto then
							p_u_205:Toast("AUTO RAID IS ON / RESTARTS AFTER EVERY RESULT")
						else
							local v236 = p_u_205
							local v237 = "RaidReady"
							local v238 = {}
							local v239 = v_u_233
							if v239 then
								v239 = v_u_233.ready
							end
							v238.value = not v239
							v236:Request(v237, v238, function()
								-- upvalues: (ref) p_u_205, (ref) v_u_210
								local v240 = p_u_205.modalPage == "raid_result" and p_u_205.b and (p_u_205.b.id == v_u_210 and (p_u_205.b.done and p_u_205.result))
								if v240 then
									v240 = p_u_205.result.mode == "raid"
								end
								if v240 then
									p_u_205:RaidResult()
								end
							end)
						end
					else
						return
					end
				end, v_u_5.green, 20)
				if v_u_208.leader == p_u_205.p.userId then
					v_u_7(v209, "RaidReturnLobby", "BACK TO LOBBY", 346, 506, 254, 60, function()
						-- upvalues: (copy) p_u_205
						local v_u_241 = p_u_205
						local v_u_242 = "RaidParty"
						v_u_241:Request("RaidLobby", {}, function()
							-- upvalues: (copy) v_u_242, (copy) v_u_241
							if v_u_242 then
								v_u_241[v_u_242](v_u_241)
							end
						end)
					end, v_u_5.blue, 18)
				end
				v_u_7(v209, "RaidResultLeave", "LEAVE PARTY", v_u_208.leader == p_u_205.p.userId and 612 or 346, 506, v_u_208.leader == p_u_205.p.userId and 264 or 530, 60, function()
					-- upvalues: (copy) p_u_205
					p_u_205:LeaveRaidParty()
				end, v_u_5.red, 20)
			else
				p_u_205.raidRetryLabel = v_u_6(v209, "RaidRetryStatus", "", 24, 450, 852, 46, 20, v_u_5.cyan, Enum.TextXAlignment.Center)
				p_u_205.raidManualButton = v_u_7(v209, "RaidResultRetry", v206.win and "RAID AGAIN" or "RETRY", 24, 506, 245, 58, function()
					-- upvalues: (copy) p_u_205, (copy) v_u_210, (copy) v_u_216, (copy) v_u_211
					local v243 = p_u_205.modalPage == "raid_result" and p_u_205.b and (p_u_205.b.id == v_u_210 and (p_u_205.b.done and p_u_205.result))
					if v243 then
						v243 = p_u_205.result.mode == "raid"
					end
					if v243 then
						local v244 = p_u_205
						local v245 = v244.raid
						if v245 then
							v245 = v244.raid.party
						end
						if not v245 and (p_u_205.result.raidReadyIn or 0) == 0 then
							p_u_205:StartBattle({
								["mode"] = "raid",
								["raidHero"] = nil,
								["diff"] = nil,
								["raidRetryFrom"] = nil,
								["raidHero"] = v_u_216,
								["diff"] = v_u_211,
								["raidRetryFrom"] = v_u_210
							})
						end
					end
				end, v_u_5.green, 21)
				v_u_7(v209, "RaidResultAuto", "AUTO RAID: " .. (v_u_212 and "ON" or "OFF"), 281, 506, 260, 58, v215, v_u_212 and v_u_5.green or v_u_5.blue, 18)
				v_u_7(v209, "RaidResultList", "RAIDS", 553, 506, 149, 58, function()
					-- upvalues: (ref) v_u_1, (copy) v_u_211, (copy) p_u_205, (copy) v_u_216
					local _, v246 = v_u_1.RaidDifficulty(v_u_211)
					p_u_205:Raid(v_u_216, v246)
				end, v_u_5.blue, 18)
				v_u_7(v209, "RaidResultClose", "CLOSE", 714, 506, 162, 58, function()
					-- upvalues: (copy) p_u_205
					p_u_205:Close()
				end, v_u_5.line, 18)
			end
			v_u_49(p_u_205)
		end
	end
	function p54.ForeignRaidHunter(p247, p248) -- name: ForeignRaidHunter
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_6, (ref) v_u_5
		local v249 = p248.loadout
		local v250 = v_u_1.Heroes[p248.key]
		if v249 and v250 then
			local v251 = v_u_3.Page(p247, v_u_2.DivineView.title("hero", p248.key, v250.name) .. " / RAID HUNTER", 900, 560)
			p247.modalPage = "raid_hunter"
			v_u_2.Portrait(v251, p248.key, 24, 66, 240, p248.awake)
			v_u_6(v251, "ForeignOwner", "OWNER / " .. p248.ownerName, 296, 64, 576, 40, 24, v_u_5.cyan)
			v_u_6(v251, "ForeignLevel", "LV " .. v249.level .. " / GRADE +" .. v249.grade .. (p248.awake and " / AWAKENED" or ""), 296, 114, 576, 40, 22, v_u_5.gold)
			v_u_6(v251, "ForeignSkill", v_u_2.DivineView.hidden("hero", p248.key) and "???" or v_u_1.Kit(p248.key, p248.awake).special .. "\n" .. v_u_1.Kit(p248.key, p248.awake).specialText, 296, 174, 576, 142, 20, v_u_5.silver)
			for v252 = 1, 2 do
				local v253 = v_u_1.CombatGear(p248, v252)
				if not v253 then
					continue
				end
				local v254 = v_u_1.GearById[v253.def]
				v_u_2.GearArt(v251, v254, (v252 - 1) * 270 + 296, 346, 96, v253)
				v_u_6(v251, "ForeignGear_" .. v252, v_u_2.DivineView.gear(v254) .. " +" .. (v253.level or 0), (v252 - 1) * 270 + 296, 452, 252, 40, 17, v_u_5.silver)
			end
			v_u_6(v251, "ForeignReadOnly", "THIS HUNTER IS CONTROLLED BY ITS OWNER", 24, 506, 852, 28, 19, v_u_5.muted)
		end
	end
end
return v9
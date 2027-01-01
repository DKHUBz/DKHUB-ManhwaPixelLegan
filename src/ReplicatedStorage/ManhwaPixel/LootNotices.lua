-- Path : ReplicatedStorage.ManhwaPixel.LootNotices
local v_u_1 = {}
local v_u_2 = {
	["egg"] = "egg",
	["beast"] = "beastEgg",
	["crest"] = "crestTokens",
	["ore"] = "ore",
	["fragment"] = "fragments",
	["ingredients"] = "ingredients",
	["mythic"] = "mythicTokens",
	["elementkey"] = "elementKeys",
	["vorakhcache"] = "vorakhCaches",
	["worldbag"] = "worldBags",
	["guildbag"] = "guildLootBags"
}
local v_u_3 = {
	["egg"] = "eggs",
	["beast"] = "eggs",
	["vorakhcache"] = "eggs",
	["worldbag"] = "eggs",
	["guildbag"] = "eggs",
	["scroll"] = "consumables",
	["food"] = "consumables",
	["crest"] = "consumables",
	["capsule"] = "consumables",
	["fighter"] = "fighters"
}
local function v_u_23(p4) -- name: amounts
	-- upvalues: (copy) v_u_2
	local v5 = {}
	for v6, v7 in pairs(v_u_2) do
		v5[v6] = p4[v7] or 0
	end
	v5.capsule = p4.petSkins and (p4.petSkins.tokens or 0) or 0
	for v8, v9 in pairs(p4.scrolls or {}) do
		v5["scroll_" .. v8] = v9
	end
	for v10, v11 in pairs(p4.foods or {}) do
		v5["food_" .. v10] = v11
	end
	for v12, v13 in pairs(p4.medals or {}) do
		v5["medal_" .. v12] = v13
	end
	for v14, v15 in pairs(p4.fighterItems or {}) do
		v5["fighter_" .. v14] = v15
	end
	for v16, v17 in pairs(p4.heroes or {}) do
		v5["hunter_" .. v16] = 1 + (v17.grade or 0) + (v17.copies or 0)
	end
	for v18 in pairs(p4.gear or {}) do
		v5["gear_" .. v18] = 1
	end
	for v19 in pairs(p4.gearStorage or {}) do
		v5["gear_" .. v19] = 1
	end
	for v20 in pairs(p4.pets or {}) do
		v5["pet_" .. v20] = 1
	end
	for v21, v22 in pairs(p4.petSkins and p4.petSkins.owned or {}) do
		if not v22 then
			continue
		end
		v5["skin_" .. v21] = 1
	end
	return v5
end
function v_u_1.Track(p24) -- name: Track
	-- upvalues: (copy) v_u_23
	local v25 = p24.p
	local v26 = p24.lootBaseline
	local v27 = v_u_23(v25)
	p24.lootBaseline = v27
	local v28 = v25.unseenLoot
	local v29 = type(v28) == "table" and (v25.unseenLoot or {}) or {}
	v25.unseenLoot = v29
	for v30 in pairs(v29) do
		if (v27[v30] or 0) > 0 then
			continue
		end
		v29[v30] = nil
	end
	if v26 then
		for v31, v32 in pairs(v27) do
			if (v26[v31] or 0) >= v32 then
				continue
			end
			v25.lootSerial = (v25.lootSerial or 0) + 1
			v29[v31] = v25.lootSerial
		end
	end
end
function v_u_1.TrackSummon(p33, p34) -- name: TrackSummon
	-- upvalues: (copy) v_u_1
	local v35 = p33.p
	local v36 = p33.lootBaseline
	if not v36 then
		return v_u_1.Track(p33)
	end
	v35.unseenLoot = v35.unseenLoot or {}
	for v37, v38 in pairs(p34) do
		local v39 = "hunter_" .. v37
		local v40 = 1 + (v38.grade or 0) + (v38.copies or 0)
		if (v36[v39] or 0) >= v40 then
			continue
		end
		v35.lootSerial = (v35.lootSerial or 0) + 1
		v35.unseenLoot[v39] = v35.lootSerial
		v36[v39] = v40
	end
	for v41, v42 in pairs(v35.fighterItems or {}) do
		local v43 = "fighter_" .. v41
		if (v36[v43] or 0) >= v42 then
			continue
		end
		v35.lootSerial = (v35.lootSerial or 0) + 1
		v35.unseenLoot[v43] = v35.lootSerial
		v36[v43] = v42
	end
	local v44 = v35.mythicTokens or 0
	if (v36.mythic or 0) < v44 then
		v35.lootSerial = (v35.lootSerial or 0) + 1
		v35.unseenLoot.mythic = v35.lootSerial
		v36.mythic = v44
	end
end
function v_u_1.Read(p45, p46, p47) -- name: Read
	if type(p46) == "string" and (#p46 <= 100 and type(p47) == "number") then
		local v48 = p45.p
		if v48.unseenLoot and v48.unseenLoot[p46] == p47 then
			v48.unseenLoot[p46] = nil
			v48.revision = v48.revision + 1
			p45.dirty = true
			return true
		end
	end
end
local v_u_49 = require(script.Parent.GameData)
function v_u_1.QuestReady(p50, p51) -- name: QuestReady
	-- upvalues: (copy) v_u_49
	local v52, v53 = v_u_49.QuestState(p50, p51)
	if not (v52 and v53) then
		return false
	end
	for _, v54 in ipairs(v_u_49.PersonalQuests[p51].rows) do
		if v53[v54.id] or (v52[v54.id] or 0) < v54.need then
			continue
		end
		return true
	end
	return false
end
local v_u_55 = require(script.Parent.AuctionBook)
local function v_u_63(p56, p57) -- name: flags
	-- upvalues: (copy) v_u_55, (copy) v_u_49, (copy) v_u_1, (copy) v_u_3
	local v58 = {}
	if (p56.level or 0) >= v_u_55.Level and ((p56.auctionMailCount or 0) > 0 or next(p56.auctionVault or {})) then
		v58.MORE = true
		v58.auctionMail = true
	end
	for v59 in pairs(v_u_49.PersonalQuests) do
		if not v_u_1.QuestReady(p56, v59) then
			continue
		end
		v58.MORE = true
		v58.quests = true
		v58["quest_" .. v59] = true
	end
	for v60, v61 in pairs(p56.unseenLoot or {}) do
		if p57 and p57[v60] == v61 then
			continue
		end
		v58[v60] = true
		local v62 = v60:match("^([^_]+)")
		if v62 == "hunter" then
			v58.HUNTERS = true
			v58.newHunter = true
		elseif v62 == "pet" then
			v58.PETS = true
			v58.petBag = true
		elseif v62 == "skin" then
			v58.PETS = true
			v58.skins = true
			v58[v60:match("^skin_.+_") or "skins"] = true
		elseif v62 == "gear" then
			v58.BAG = true
			v58.gear = true
			v58.HUNTERS = true
			if not (p56.gearStorage and p56.gearStorage[v60:sub(6)]) then
				continue
			end
			v58.stored = true
		else
			v58.BAG = true
			v58.all = true
			v58[v_u_3[v62] or "materials"] = true
			if v60 == "egg" or v60 == "beast" then
				v58.PETS = true
				v58.petEggs = true
			end
			if v60 ~= "capsule" then
				continue
			end
			v58.PETS = true
			v58.skins = true
		end
	end
	return v58
end
v_u_1.Flags = v_u_63
local function v_u_85(p64, p65, p66) -- name: paint
	local v67 = p64:FindFirstChild("NewLootDot")
	if p65.recycled and v67 then
		if v67.Visible ~= (p66 and true or false) then
			v67.Visible = p66 and true or false
		end
		return
	elseif p66 then
		if v67 then
			v67.Visible = true
		else
			local function v76(p68, p69, p70, p71, p72, p73, p74) -- name: block
				local v75 = Instance.new("Frame")
				v75.Name = p69
				v75.BorderSizePixel = 0
				v75.BackgroundColor3 = Color3.fromHex(p70)
				v75.Active = false
				v75.Position = UDim2.fromScale(p71, p72)
				v75.Size = UDim2.fromScale(p73, p74)
				v75.ZIndex = p68.ZIndex + 1
				v75.Parent = p68
				return v75
			end
			local v77 = v76(p64, "NewLootDot", "170a20", 0, 0, 1, 1)
			v77.BackgroundTransparency = 1
			v77.ZIndex = p64.ZIndex + 24
			v77.Size = UDim2.fromOffset(p65.size, p65.size)
			local v78 = p65.size / 2
			local v79 = math.ceil(v78)
			local v80 = UDim2.new
			local v81 = p65.x
			local v82 = -v79
			local v83 = math.min(v81, v82)
			local v84 = p65.y
			v77.Position = v80(1, v83, 0, (math.max(v84, v79)))
			v77.AnchorPoint = Vector2.new(0.5, 0.5)
			v76(v77, "Outline", "170a20", 0.2, 0, 0.6, 1)
			v76(v77, "Outline", "170a20", 0, 0.2, 1, 0.6)
			v76(v77, "Shadow", "a11037", 0.1, 0.2, 0.8, 0.6)
			v76(v77, "Shadow", "a11037", 0.2, 0.1, 0.6, 0.8)
			v76(v77, "Red", "ff3658", 0.1, 0.2, 0.8, 0.5)
			v76(v77, "Red", "ff3658", 0.2, 0.1, 0.6, 0.7)
			v76(v77, "Shine", "fff2e3", 0.25, 0.2, 0.25, 0.2)
		end
	else
		if v67 then
			v67:Destroy()
		end
		return
	end
end
function v_u_1.ClaimDot(p86, p87) -- name: ClaimDot
	-- upvalues: (copy) v_u_85
	v_u_85(p86, {
		["size"] = 22,
		["x"] = -14,
		["y"] = 13
	}, p87)
end
local function v_u_91(p88) -- name: liveTargets
	local v89 = p88.lootTargets
	if not v89 then
		v89 = {}
		p88.lootTargets = v89
	end
	p88.lootBindCount = (p88.lootBindCount or 0) + 1
	if p88.lootBindCount >= 128 then
		p88.lootBindCount = 0
		for v90 in pairs(v89) do
			if v90.Parent then
				continue
			end
			v89[v90] = nil
		end
	end
	return v89
end
function v_u_1.Bind(p92, p93, p94, p95, p96, p97) -- name: Bind
	-- upvalues: (copy) v_u_91, (copy) v_u_85
	if p93 then
		local v98 = {
			["key"] = p94,
			["size"] = p95 or 18,
			["x"] = p96 or -6,
			["y"] = p97 or 6
		}
		v_u_91(p92)[p93] = v98
		local v99 = v_u_85
		local v100 = p92.lootFlags
		if v100 then
			v100 = p92.lootFlags[p94]
		end
		v99(p93, v98, v100)
	end
end
function v_u_1.BindRecycled(p101, p102, p103, p104, p105, p106) -- name: BindRecycled
	-- upvalues: (copy) v_u_91, (copy) v_u_85
	if p102 then
		local v107 = p101.lootTargets
		if v107 then
			v107 = p101.lootTargets[p102]
		end
		if not (v107 and v107.recycled) then
			v107 = {
				["recycled"] = true,
				["size"] = nil,
				["x"] = nil,
				["y"] = nil,
				["size"] = p104,
				["x"] = p105,
				["y"] = p106
			}
			v_u_91(p101)[p102] = v107
		end
		v107.key = p103
		local v108 = v_u_85
		local v109 = p103 and p101.lootFlags
		if v109 then
			v109 = p101.lootFlags[p103]
		end
		v108(p102, v107, v109)
	end
end
function v_u_1.GuildQuest(p110, p111, p112, p113) -- name: GuildQuest
	-- upvalues: (copy) v_u_49
	if p111 and (p110.guildId and (p110.guildId ~= "" and not p111.closed)) then
		local v114 = p111.week
		local v115 = (p113 or v_u_49.SummonNow()) / 604800
		if v114 == math.floor(v115) then
			if p111.members then
				local v116 = p111.members
				local v117 = p110.userId
				if v116[tostring(v117)] then
					local v118 = p110.guildId .. ":" .. p111.week .. ":" .. p112.stat
					local v119 = not (p110.guildQuestClaims or {})[v118]
					if v119 then
						v119 = ((p111.progress or {})[p112.stat] or 0) >= p112.goal
					end
					return v119
				end
			end
			return false
		end
	end
	return false
end
local v_u_120 = {}
for _, v121 in ipairs(require(script.Parent.CommerceCatalog).gifts) do
	v_u_120[v121.key] = true
end
function v_u_1.ViewGift(p122, p123) -- name: ViewGift
	-- upvalues: (copy) v_u_1
	p122.viewedVouchers = p122.viewedVouchers or {}
	for v124, v125 in pairs(p122.p.giftVouchers or {}) do
		if v125.key ~= p123 then
			continue
		end
		p122.viewedVouchers[v124] = true
	end
	v_u_1.Sync(p122)
end
local function v_u_174(p126, p127, p128, p129, p130) -- name: liveFlags
	-- upvalues: (copy) v_u_49, (copy) v_u_120
	local v131 = p130 / 86400
	local v132 = math.floor(v131)
	local v133 = (v132 + 1) * 86400
	if p127.dailyDay ~= v132 then
		p128.dailyLogin = true
	end
	if p127.offline then
		p128.offline = true
	end
	p128.dailyRewards = p128.dailyLogin or p128.offline
	local v134 = v133
	local v135 = 0
	for v136 in pairs(p127.heroes or {}) do
		if not v_u_49.IsHeroEnabled(v136) or v_u_49.IsDivine(v136) then
			continue
		end
		v135 = v135 + 1
	end
	for _, v137 in ipairs(v_u_49.CollectionGoals) do
		if v137 > v135 or (p127.collectionClaims or {})[tostring(v137)] then
			continue
		end
		p128["collect_" .. v137] = true
		p128.collection = true
		p128.HUNTERS = true
	end
	p128.rewards = p128.quests or (p128.dailyRewards or p128.collection)
	if v_u_49.HasPass(p127, "vip") and p127.vipDay ~= v132 then
		p128.vipDaily = true
	end
	for v138, v139 in pairs(p127.giftVouchers or {}) do
		if not v_u_120[v139.key] or p126.viewedVouchers and p126.viewedVouchers[v138] then
			continue
		end
		p128["voucher_" .. v139.key] = true
		p128.vouchers = true
	end
	p128.SHOP = p128.vipDaily or p128.vouchers
	if p127.freeAt then
		local v140 = p127.freeAt
		local v141
		if v140 and p130 < v140 then
			v133 = math.min(v134, v140)
			v134 = v133
			v141 = true
		else
			v141 = false
		end
		if not v141 and (not p127.onboarding or p127.onboarding.done) then
			p128.freeSummon = true
		end
	end
	if p127.crestPending then
		p128.crestChoice = true
		if p127.crestPending.key then
			p128["pendingCrest_" .. p127.crestPending.key] = true
		end
	end
	local v142 = p127.reforgePending
	if v142 then
		v142 = p127.reforgePending.uid
	end
	if v142 and (p127.gear or {})[v142] then
		p128.reforgeChoice = true
		p128.BAG = true
		p128.gear = true
		p128["gear_" .. v142] = true
	end
	local v143 = p126.raid
	if v143 and (not v143.party and v143.invite) then
		local v144 = v143.invite.expires
		local v145
		if v144 and p130 < v144 then
			v133 = math.min(v134, v144)
			v134 = v133
			v145 = true
		else
			v145 = false
		end
		if v145 then
			p128.partyInvite = true
		end
	end
	if next(p127.gearStorage or {}) and v_u_49.GearCounts(p127) < v_u_49.GearCapacity(p127) then
		p128.storageReady = true
		p128.stored = true
		p128.BAG = true
		p128.gear = true
	end
	local v146 = p129.trade
	if v146 and (v146.id and (v146.side == 2 and (v146.allowed or v146.roomAccess))) and not (v146.joined or v146.pending) then
		local v147 = v146.expires
		local v148
		if v147 and p130 < v147 then
			v133 = math.min(v134, v147)
			v134 = v133
			v148 = true
		else
			v148 = false
		end
		if v148 then
			p128.tradeInvite = true
		end
	end
	if p129.incoming then
		local v149 = p129.incoming.expires
		local v150
		if v149 and p130 < v149 then
			v133 = math.min(v134, v149)
			v134 = v133
			v150 = true
		else
			v150 = false
		end
		if v150 then
			p128.duelInvite = true
		end
	end
	for v151 = 1, 4 do
		local v152 = (p127.guildExpeditions or {})[tostring(v151)]
		if not (v152 and v152.finish) then
			continue
		end
		local v153 = v152.finish
		local v154
		if v153 and p130 < v153 then
			v133 = math.min(v134, v153)
			v134 = v133
			v154 = true
		else
			v154 = false
		end
		if v154 then
			continue
		end
		p128["dispatch_" .. v151] = true
		p128.guildBoard = true
	end
	local v155 = p129.guild
	local v156 = p127.userId
	local v157 = tostring(v156)
	if v155 and (p127.guildId and (p127.guildId ~= "" and (not v155.closed and (v155.members and v155.members[v157])))) then
		local v158 = false
		for v159 in pairs(p127.guildClaims or {}) do
			if not v159:match(":" .. v132 .. "$") then
				continue
			end
			v158 = true
		end
		if not v158 then
			p128.guildCheck = true
		end
		if ((v155.chestEntitlements or {})[v157] or 0) > ((p127.guildChestClaims or {})[p127.guildId] or 0) then
			p128.guildChest = true
		end
		if v155.day == v132 then
			for v160 in ipairs(v_u_49.GuildTiers) do
				if v_u_49.GuardianState(p127, v155, v160, v132, p127.guildId, false) ~= "ready" then
					continue
				end
				p128["guardian_" .. v160] = true
				p128.guildBoss = true
			end
		end
	end
	p128.GUILD = p128.guildQuests or (p128.guildCheck or p128.guildChest or (p128.guildBoss or p128.guildBoard))
	p128.hunterIndex = p128.collection or p128.newHunter
	p128.HUNTERS = p128.hunterIndex or p128.gear
	local v161 = v_u_49.CanTestUD1(p127)
	local v162
	if v161 then
		v162 = not p127.ud1Collected or nil
	else
		v162 = nil
	end
	p128.ud1Hunters = v162
	if v161 and (v_u_49.UD1Gear and not p127.ud1GearClaimed) then
		local v163, v164 = v_u_49.GearCounts(p127)
		local v165 = v_u_49.GearCapacity(p127) - v163
		local v166 = math.max(0, v165)
		local v167 = v_u_49.GearStorageLimit - v164
		local v168 = v166 + math.max(0, v167)
		p128.ud1Gear = (#v_u_49.UD1Gear <= v168 or v168 > 0 and #require(script.Parent.UD1Equipment).Missing(v_u_49, p127) <= v168) and true or nil
	end
	p128.SUMMON = p128.freeSummon or p128.hunterIndex
	local v169 = v_u_49.UD1Studio
	if v169 then
		v169 = p127.rift
	end
	if v169 then
		p128.riftHatch = (v169.eggs or 0) > 0 and true or nil
		p128.riftChoice = (v169.choices or 0) > 0 and true or nil
		p128.riftEgg = p128.riftHatch or p128.riftChoice
		for _, v170 in ipairs({ 2, 4 }) do
			if ((v169.tickets or {})[v170] or 0) <= 0 or not v169.clears or (v170 ~= 2 or not v169.clears[1]) and (v170 ~= 4 or not (v169.clears[2] or v169.clears[3])) then
				continue
			end
			p128["riftTier" .. v170] = true
			p128.riftTicket = true
		end
		p128.riftShop = p128.riftTicket or p128.riftEgg
	end
	local v171 = v_u_49.Winter
	if v171 then
		v171 = p127.winter26
	end
	if v171 then
		if (v171.eggs or 0) > 0 then
			p128.winterEgg = true
		end
		if (v171.eggs or 0) > 1 then
			p128.winterBatch = true
		end
		if (v171.gifts or 0) > 0 then
			p128.winterGift = true
		end
		for v172 = 1, 4 do
			if ((v171.pending or {})[v172] or 0) <= 0 and ((v171.boxes or {})[v172 > 2 and 2 or 1] or 0) <= 0 then
				continue
			end
			p128["winterPick" .. v172] = true
			p128.winterGear = true
		end
		if (v171.lanterns or 0) > 0 then
			for v173 = 1, 3 do
				if (v171.lamps or {})[tostring(v173)] then
					continue
				end
				p128["winterLamp" .. v173] = true
				p128.winterLight = true
			end
		end
		p128.winterLocker = p128.winterEgg or p128.winterGift or (p128.winterGear or p128.winterLight)
	end
	p128.PETS = p128.PETS or (p128.riftEgg or p128.winterEgg)
	p128.playLower = p128.duelInvite or p128.guildBoss
	p128.PLAY = p128.playLower or (p128.riftShop or p128.winterLocker)
	p128.MORE = p128.MORE or p128.GUILD or (p128.rewards or p128.tradeInvite or (p128.crestChoice or p128.reforgeChoice))
	p128.mobileMore = p128.MORE or p128.GUILD
	p126.noticeDeadline = v134
end
function v_u_1.Tick(p175) -- name: Tick
	-- upvalues: (copy) v_u_49, (copy) v_u_1
	if p175.p and (p175.noticeDeadline and (p175.checkNoticesAt or 0) <= os.clock()) then
		p175.checkNoticesAt = os.clock() + 1
		if v_u_49.SummonNow() >= p175.noticeDeadline then
			v_u_1.Sync(p175)
			if p175.friendLabel and (p175.friendLabel.Parent and not p175.lootFlags.partyInvite) then
				p175.friendLabel.Text = p175.gui and p175.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153" or "FRIENDS"
				p175.friendLabel.TextColor3 = require(script.Parent.Widgets).C.silver
			end
			if p175.modalPage == "friend_menu" and (p175.overlay and (p175.shownInvite and not p175.lootFlags.partyInvite)) then
				p175:Friends()
			end
			if p175.guardianUpdate then
				p175.guardianUpdate()
			end
		end
	end
end
function v_u_1.Sync(p_u_176, p177, p178) -- name: Sync
	-- upvalues: (copy) v_u_63, (copy) v_u_49, (copy) v_u_1, (copy) v_u_174, (copy) v_u_85
	local v179 = p_u_176.p
	p_u_176.lootRead = p_u_176.lootRead or {}
	for v180, v181 in pairs(p_u_176.lootRead) do
		if v179.unseenLoot and v179.unseenLoot[v180] == v181 then
			continue
		end
		p_u_176.lootRead[v180] = nil
	end
	local v182 = p_u_176.lootFlags or {}
	p_u_176.lootFlags = v_u_63(v179, p_u_176.lootRead)
	local v183 = p178 or v_u_49.SummonNow()
	local v184 = p177 or (p_u_176.social or {})
	local v185 = v184.guild
	for _, v186 in ipairs(v_u_49.GuildQuests) do
		if not v_u_1.GuildQuest(v179, v185, v186, v183) then
			continue
		end
		p_u_176.lootFlags.GUILD = true
		p_u_176.lootFlags.guildQuests = true
		p_u_176.lootFlags["guildQuest_" .. v186.stat] = true
	end
	v_u_174(p_u_176, v179, p_u_176.lootFlags, v184, v183)
	local v_u_187 = p_u_176.modalPage == "rewards_daily" and p_u_176.lootFlags.dailyLogin
	if v_u_187 then
		v_u_187 = not v182.dailyLogin
	end
	local v188 = p_u_176.modalPage == "guild" and ((p_u_176.guildPage ~= "TREASURY" or v182.guildChest == p_u_176.lootFlags.guildChest) and (((not p_u_176.guildPage or p_u_176.guildPage == "OVERVIEW") and true or false) and p_u_176.lootFlags.guildCheck))
	if v188 then
		v188 = not v182.guildCheck
	end
	if (v_u_187 or v188) and p_u_176.overlay then
		local v_u_189 = p_u_176.overlay
		local v_u_190 = p_u_176.modalPage
		local v_u_191 = p_u_176.guildPage
		task.defer(function()
			-- upvalues: (copy) p_u_176, (copy) v_u_189, (copy) v_u_190, (copy) v_u_187, (copy) v_u_191
			if p_u_176.overlay == v_u_189 and p_u_176.modalPage == v_u_190 then
				if v_u_187 then
					p_u_176:Rewards("daily")
				elseif v_u_191 == p_u_176.guildPage then
					p_u_176:Guild()
				end
			else
				return
			end
		end)
	end
	for v192, v193 in pairs(p_u_176.lootTargets or {}) do
		if v192.Parent then
			if v182[v193.key] == p_u_176.lootFlags[v193.key] then
				if not p_u_176.lootFlags[v193.key] then
					continue
				end
				local v194 = v192:FindFirstChild("NewLootDot")
				if v194 and v194.Visible then
					continue
				end
				v_u_85(v192, v193, true)
			else
				v_u_85(v192, v193, p_u_176.lootFlags[v193.key])
			end
		else
			p_u_176.lootTargets[v192] = nil
		end
	end
end
function v_u_1.Open(p195, p196) -- name: Open
	-- upvalues: (copy) v_u_1
	if p195.previewState or not (p195.p and (p195.lootFlags and p195.lootFlags[p196])) then
		return
	else
		local v197 = (p195.p.unseenLoot or {})[p196]
		if v197 then
			p195.lootRead[p196] = v197
			v_u_1.Sync(p195)
			p195:ReadLoot(p196, v197)
		end
	end
end
return v_u_1
-- Path : ReplicatedStorage.ManhwaPixel.GameClient
game:GetService("Players")
local v_u_1 = game:GetService("RunService")
game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("HttpService")
local v_u_3 = script.Parent
local v_u_4 = require(v_u_3.GameData)
local v_u_5 = require(v_u_3.Widgets)
local v_u_6 = v_u_5.C
require(v_u_3.SpriteCrops)
local v_u_7 = require(v_u_3.ImageStream)
local v_u_8 = require(v_u_3.BattleAnnouncements)
local v_u_9 = require(v_u_3.FriendMenus)
local v_u_10 = require(v_u_3.BattleHUD)
local v_u_11 = require(v_u_3.NYMenu)
local v_u_12 = require(v_u_3.HudLanguage)
local v_u_13 = require(v_u_3.DungeonBoons)
local v_u_14 = require(v_u_3.LootNotices)
local v_u_15 = require(v_u_3.PageHold)
local v_u_16 = {}
v_u_16.__index = v_u_16
function v_u_16.UseCompactLayout(_) -- name: UseCompactLayout
	return false
end
local v_u_17 = require(v_u_3.HudToasts)
function v_u_16.Toast(p18, p19, p20, p21, p22) -- name: Toast
	-- upvalues: (copy) v_u_17
	v_u_17.push(p18, p19, p20, p21, p22)
end
local function v_u_36(p_u_23, p24) -- name: warmRaid
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_7
	if p24 and (p24.mode ~= "dungeon" and (p24.phase == "lobby" or p24.phase == "vote")) then
		if p_u_23.warmRoom ~= p24.id then
			p_u_23.warmRoom = p24.id
			p_u_23.warmRevision = nil
			p_u_23.warmIds = {}
		end
		if p_u_23.warmRevision ~= p24.revision then
			p_u_23.warmRevision = p24.revision
			local v_u_25 = {}
			local v_u_26 = p_u_23.warmIds
			local v27 = v_u_4.Assets.RaidBossForms
			if v27 and (v27 ~= "" and not v_u_26[v27]) then
				v_u_26[v27] = true
				table.insert(v_u_25, v27)
			end
			local v28 = require(v_u_3.SceneTransition).RaidAsset(p24.boss)
			if v28 and (v28 ~= "" and not v_u_26[v28]) then
				v_u_26[v28] = true
				table.insert(v_u_25, v28)
			end
			local v29 = v_u_4.Assets.BossPresence
			if v29 and (v29 ~= "" and not v_u_26[v29]) then
				v_u_26[v29] = true
				table.insert(v_u_25, v29)
			end
			for _, v30 in ipairs(p24.squad) do
				local v31 = v_u_4.Heroes[v30.key]
				for _, v32 in ipairs(p24.members) do
					if v32.id ~= v30.ownerId or not v31 then
						continue
					end
					local v33 = v32.heroes[v30.key]
					local v34 = v_u_4.Assets[v33 and v33.awake and v31.awakeArt or v31.art]
					if not v34 or (v34 == "" or v_u_26[v34]) then
						break
					end
					v_u_26[v34] = true
					table.insert(v_u_25, v34)
				end
			end
			if #v_u_25 > 0 then
				task.defer(function()
					-- upvalues: (copy) p_u_23, (copy) v_u_26, (copy) v_u_25, (ref) v_u_7
					if p_u_23.warmIds == v_u_26 then
						for _, v35 in ipairs(v_u_25) do
							v_u_7.Add(v35, 1)
						end
					end
				end)
			end
		end
	else
		p_u_23.warmRoom = nil
		return
	end
end
function v_u_16.ReadLoot(_, p37, p38) -- name: ReadLoot
	-- upvalues: (copy) v_u_3
	v_u_3.State:FireServer("ReadLoot", p37, p38)
end
function v_u_16.KeepBattleCues(p39, p40) -- name: KeepBattleCues
	local v41 = p39.b
	if v41 and (p40 and (v41.id == p40.id and (not p39.combat or p39.combat.packet ~= v41))) then
		local v42 = v41.events
		if v42 and (#v42 ~= 0 and p40.events) then
			local v43 = p39.combat and p39.combat.battleId == p40.id and (p39.combat.seen or 0) or 0
			local v44 = p40.events[1] and p40.events[1].seq or (p40.seq or 0) + 1
			local v45 = {}
			for _, v46 in ipairs(v42) do
				if v43 >= v46.seq or (v46.seq >= v44 or v46.time < p40.time - 1.5) then
					continue
				end
				table.insert(v45, v46)
			end
			if #v45 > 0 then
				for _, v47 in ipairs(p40.events) do
					table.insert(v45, v47)
				end
				p40.events = v45
			end
		end
	else
		return
	end
end
local function v_u_63(p48, p49) -- name: completeAutoSummon
	-- upvalues: (copy) v_u_4
	local v50 = p48.result
	local v51
	if type(v50) == "table" then
		v51 = p48.result.units
	else
		v51 = false
	end
	if type(v51) ~= "table" or #v51 ~= p49.count then
		return false
	end
	for v52 = 1, p49.count do
		local v53 = v51[v52]
		if type(v53) == "table" and (v_u_4.Heroes[v53.key] and v53.r == v_u_4.Heroes[v53.key].r) then
			continue
		end
		return false
	end
	local v54 = p48.summonPatch
	if not v54 then
		local v55 = p48.state
		if type(v55) == "table" then
			v54 = p48.state.profile
		else
			v54 = false
		end
	end
	local v56
	if type(v54) == "table" then
		local v57 = v54.revision
		if type(v57) == "number" then
			local v58 = p49.summonRevision
			if type(v58) == "number" and v54.revision > p49.summonRevision then
				local v59 = v54.heroes
				if type(v59) == "table" then
					local v60 = v54.gems
					if type(v60) == "number" then
						local v61 = v54.rolls
						if type(v61) == "number" then
							local v62 = v54.pity
							v56 = type(v62) == "number"
						else
							v56 = false
						end
					else
						v56 = false
					end
				else
					v56 = false
				end
			else
				v56 = false
			end
		else
			v56 = false
		end
	else
		v56 = false
	end
	return v56
end
function v_u_16.ApplySummonPatch(p64, p65) -- name: ApplySummonPatch
	local v66 = p64.p
	if type(p65) == "table" then
		local v67 = p65.revision
		if type(v67) == "number" then
			if v66 and v66.revision >= p65.revision then
				return true
			end
			if p64.previewState or (not v66 or v66.revision ~= p65.revision - 1) then
				return false
			end
			local v68 = p65.heroes
			if type(v68) == "table" then
				local v69 = p65.gems
				if type(v69) == "number" then
					local v70 = p65.rolls
					if type(v70) == "number" then
						local v71 = p65.pity
						if type(v71) == "number" then
							local v72 = table.clone(v66)
							for v73, v74 in pairs(p65) do
								if v73 == "heroes" then
									continue
								end
								v72[v73] = v74
							end
							v72.heroes = table.clone(v66.heroes)
							for v75, v76 in pairs(p65.heroes) do
								v72.heroes[v75] = v76
							end
							p64:Apply({
								["profile"] = nil,
								["summonOnly"] = true,
								["profile"] = v72
							})
							return true
						end
					end
				end
			end
			return false
		end
	end
	return false
end
function v_u_16.Apply(p_u_77, p78) -- name: Apply
	-- upvalues: (copy) v_u_14, (copy) v_u_36, (copy) v_u_4, (copy) v_u_3, (copy) v_u_7, (copy) v_u_5, (copy) v_u_9
	local v79
	if p78 then
		v79 = p78.countsPatch
	else
		v79 = p78
	end
	if v79 and not p78.profile then
		local v80 = p_u_77.previewState and p_u_77.previewProfile or p_u_77.p
		if v80 and v80.revision == v79.revision then
			v80.stats = v79.stats
			v80.mission = v79.mission
			v80.questPeriods = v79.questPeriods
			if not p_u_77.previewState then
				if p_u_77.modalPage == "rewards_quests" and p_u_77.refreshQuests then
					p_u_77.refreshQuests()
				end
				v_u_14.Sync(p_u_77, p_u_77.social)
			end
		end
	end
	if p78 and (p78.raid and not p_u_77.previewState) then
		v_u_36(p_u_77, p78.raid.party)
	end
	if p_u_77.previewState then
		p_u_77.previewLive = p78
		if p78.profile then
			p_u_77.previewProfile = p78.profile
		end
		return
	elseif p78 then
		local v81
		if p78.paidRandomAllowed == nil then
			v81 = false
		else
			v81 = p_u_77.paidRandomAllowed ~= p78.paidRandomAllowed
		end
		if p78.luckyGiftAllowed ~= nil then
			v81 = v81 or p_u_77.luckyGiftAllowed ~= p78.luckyGiftAllowed
			p_u_77.luckyGiftAllowed = p78.luckyGiftAllowed
		end
		if p78.rushRules then
			p_u_77.rushRules = p78.rushRules
		end
		if p78.gearDropRules then
			p_u_77.gearDropRules = p78.gearDropRules
		end
		if p78.paidRandomAllowed ~= nil then
			p_u_77.paidRandomAllowed = p78.paidRandomAllowed
		end
		if p78.profile and (not p_u_77.p or p78.profile.revision >= p_u_77.p.revision) then
			local v82 = p_u_77.p and p_u_77.p.petSkins and (p_u_77.p.petSkins.paidTokens or 0) or 0
			local v83 = p_u_77.p
			if v83 then
				v83 = v_u_4.HasPass(p_u_77.p, "autoskip")
			end
			local v84 = p_u_77.p
			if v84 then
				v84 = p_u_77.p.lootSerial
			end
			local v_u_85 = p_u_77.p
			p_u_77.p = p78.profile
			require(v_u_3.DivineSealNotice).Update(p_u_77)
			if p_u_77.toast and ((p_u_77.p.entitlements or {}).gemChecking and not (v_u_85 and (v_u_85.entitlements or {}).gemChecking)) then
				p_u_77:Toast(p_u_77.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\158\224\184\178\224\184\170 \224\184\163\224\184\176\224\184\154\224\184\154\224\184\136\224\184\176\224\185\128\224\184\149\224\184\180\224\184\161\224\184\170\224\185\136\224\184\167\224\184\153\224\184\149\224\185\136\224\184\178\224\184\135\224\185\128\224\184\158\224\184\138\224\184\163\224\185\131\224\184\171\224\185\137\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180" or "CHECKING PASSES / PENDING BONUS GEMS WILL BE CREDITED AUTOMATICALLY")
			end
			if p_u_77.pendingDropUpgrade and p_u_77.p.dropUpgrade then
				p_u_77.pendingDropUpgrade = nil
			end
			if not p78.summonOnly then
				local v86 = v_u_7.SetDataSaver
				local v87 = p_u_77.p.settings
				if v87 then
					v87 = p_u_77.p.settings.dataSaver
				end
				v86(v87)
				v_u_7.WarmLooks(p_u_77.p)
			end
			if v_u_85 and not p78.summonOnly then
				local v88 = false
				local v89 = false
				local v_u_90 = false
				for v91 in pairs(p_u_77.p.giftVouchers or {}) do
					if (v_u_85.giftVouchers or {})[v91] then
						continue
					end
					v_u_90 = true
				end
				for v92 in pairs(p_u_77.p.giftOutbox or {}) do
					if (v_u_85.giftOutbox or {})[v92] then
						continue
					end
					v88 = true
				end
				local v93 = 0
				for v94, v95 in pairs(p_u_77.p.giftReceived or {}) do
					if (v_u_85.giftReceived or {})[v94] then
						continue
					end
					if type(v95) == "table" and v95.key == "gp_lucky" then
						v93 = v93 + 1
					else
						v89 = true
					end
				end
				if v_u_90 then
					p_u_77:Toast("VOUCHER READY / SHOP > MY GIFTS")
				end
				if v89 then
					p_u_77:Toast("GIFT RECEIVED")
				end
				if v88 then
					p_u_77:Toast("GIFT QUEUED FOR DELIVERY")
				end
				if p_u_77.modalPage == "crests" and (p_u_77.refreshCrests and v_u_4.HasPass(v_u_85, "instantcrest") ~= v_u_4.HasPass(p_u_77.p, "instantcrest")) then
					local v_u_96 = p_u_77.overlay
					task.defer(function()
						-- upvalues: (copy) p_u_77, (copy) v_u_96
						if p_u_77.overlay == v_u_96 and (v_u_96 and (p_u_77.modalPage == "crests" and p_u_77.refreshCrests)) then
							local v97 = v_u_96:FindFirstChild("CrestDetail", true)
							if v97 and not (v97:FindFirstChild("UntilRun") or (v97:FindFirstChild("UntilPicker") or v97:GetAttribute("AutoRunning"))) then
								p_u_77.refreshCrests(p_u_77.crestSelected)
							end
						end
					end)
				end
				local v98 = v_u_4.HasPass(v_u_85, "guild30") ~= v_u_4.HasPass(p_u_77.p, "guild30")
				local v99 = p_u_77.social
				if v99 then
					v99 = p_u_77.social.guild
				end
				local v100 = p78.social
				if v100 then
					v100 = p78.social.guild
				end
				local v_u_101
				if v100 then
					v_u_101 = not v99 or v_u_4.GuildCapacity(v99) ~= v_u_4.GuildCapacity(v100)
				end
				if v99 and (v100 and (p_u_77.modalPage == "guild" and p_u_77.guildPage == "MEMBERS")) then
					for v102, v103 in pairs(v100.members or {}) do
						local v104 = (v99.members or {})[v102]
						if v104 and (type(v103) ~= "table" or type(v104) == "table" and v103.role == v104.role) then
							continue
						end
						v_u_101 = true
					end
					if not v_u_101 then
						for v105 in pairs(v99.members or {}) do
							if (v100.members or {})[v105] then
								continue
							end
							v_u_101 = true
						end
					end
				end
				local v106 = v_u_85.luckyUntil ~= p_u_77.p.luckyUntil
				if v106 and (p_u_77.p.luckyUntil or 0) > (v_u_85.luckyUntil or 0) then
					local v107 = p_u_77.gui:GetAttribute("ThaiText")
					local v108 = require(v_u_3.LuckySummon).format
					local v109 = p_u_77.p.luckyUntil - v_u_4.SummonNow()
					local v110 = v108((math.max(0, v109)))
					if v93 > 0 then
						p_u_77:Toast(v107 and "\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 Lucky \195\1512 " .. v93 .. " \224\184\138\224\184\180\224\185\137\224\184\153 \226\128\162 \224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " .. v110:gsub("d ", " \224\184\167\224\184\177\224\184\153 ") or "LUCKY \195\1512 GIFTS RECEIVED " .. v93 .. " / " .. v110 .. " LEFT")
					else
						p_u_77:Toast(v107 and "Lucky \195\1512 \224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\128\224\184\167\224\184\165\224\184\178\224\185\129\224\184\165\224\185\137\224\184\167 \226\128\162 \224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " .. v110:gsub("d ", " \224\184\167\224\184\177\224\184\153 ") or "LUCKY \195\1512 EXTENDED / " .. v110 .. " LEFT")
					end
				end
				if v81 or v106 then
					if p_u_77.modalPage == "robux_shop" then
						v106 = p_u_77.shopPage == "passes"
					else
						v106 = false
					end
				end
				local v111
				if p_u_77.modalPage == "gift" and (p_u_77.openGiftKey == "gp_drops" or p_u_77.openGiftKey == "gp_drops3") then
					v111 = v81 or (v_u_4.DropMultiplier(v_u_85) ~= v_u_4.DropMultiplier(p_u_77.p) and true or require(v_u_3.DropPass).Offer(v_u_85) ~= require(v_u_3.DropPass).Offer(p_u_77.p))
				else
					v111 = false
				end
				local v_u_112 = p_u_77.modalPage == "gift" and (p_u_77.openGiftKey == "gp_lucky" and v81) and true or v111
				if p_u_77.modalPage == "robux_shop" and p_u_77.shopPage == "passes" then
					local v113 = require(v_u_3.CommerceRules)
					for _, v114 in ipairs(require(v_u_3.CommerceCatalog).passes) do
						if v_u_4.HasPass(v_u_85, v114.key) == v_u_4.HasPass(p_u_77.p, v114.key) and v113.PassUnknown(v_u_85, v114.key) == v113.PassUnknown(p_u_77.p, v114.key) then
							continue
						end
						v106 = true
					end
				end
				if v_u_90 or (v89 or (v98 or (v_u_101 or (v106 or v_u_112)))) then
					local v_u_115 = p_u_77.overlay
					task.defer(function()
						-- upvalues: (copy) p_u_77, (copy) v_u_115, (ref) v_u_90, (ref) v_u_112, (ref) v_u_101
						if p_u_77.overlay == v_u_115 and v_u_115 then
							if (v_u_90 or v_u_112) and (p_u_77.modalPage == "gift" and p_u_77.openGiftKey) then
								p_u_77:Gift(p_u_77.openGiftKey)
								return
							elseif v_u_101 and p_u_77.modalPage == "guild" then
								p_u_77:Guild()
							elseif p_u_77.modalPage == "robux_shop" and p_u_77.shopPage == "passes" then
								local v116 = v_u_115:FindFirstChild("PassList", true)
								if v116 then
									v116 = v116.CanvasPosition
								end
								p_u_77:Shop("passes")
								local v117 = p_u_77.overlay
								if v117 then
									v117 = p_u_77.overlay:FindFirstChild("PassList", true)
								end
								if v117 and v116 then
									v117.CanvasPosition = v116
									return
								end
							elseif p_u_77.modalPage == "robux_shop" and p_u_77.shopPage == "gifts" then
								p_u_77:Shop("gifts")
							end
						else
							return
						end
					end)
				end
			end
			if v_u_85 and p_u_77.modalPage == "satan_look" then
				local v118 = require(v_u_3.CommerceRules)
				if v_u_4.HasPass(v_u_85, "satan") ~= v_u_4.HasPass(p_u_77.p, "satan") or v118.PassUnknown(v_u_85, "satan") ~= v118.PassUnknown(p_u_77.p, "satan") then
					p_u_77:DuoLooks(p_u_77.satanBack, "kangwoo")
				end
			end
			if v_u_85 and p_u_77.modalPage == "oni_look" then
				local v119 = require(v_u_3.CommerceRules)
				if v_u_4.HasPass(v_u_85, "oni") ~= v_u_4.HasPass(p_u_77.p, "oni") or v119.PassUnknown(v_u_85, "oni") ~= v119.PassUnknown(p_u_77.p, "oni") then
					p_u_77:DuoLooks(p_u_77.oniBack, "enryu")
				end
			end
			if v_u_85 and (v_u_4.HasPass(v_u_85, "duoSkin") ~= v_u_4.HasPass(p_u_77.p, "duoSkin") or v_u_4.HasPass(v_u_85, "crownDuo") ~= v_u_4.HasPass(p_u_77.p, "crownDuo")) and p_u_77.modalPage == "duo_looks" then
				p_u_77:DuoLooks(p_u_77.duoBack)
			end
			if p_u_77.modalPage == "rewards_quests" and p_u_77.refreshQuests then
				p_u_77.refreshQuests()
			end
			if p_u_77.autoSummonDock then
				p_u_77:UpdateAutoDock()
			end
			if p_u_77.modalPage == "summon" and (p_u_77.refreshPullWallet and (not v_u_85 or (v_u_85.gems ~= p_u_77.p.gems or (v_u_85.paidGems ~= p_u_77.p.paidGems or (v_u_85.pity ~= p_u_77.p.pity or v_u_85.luckyUntil ~= p_u_77.p.luckyUntil))))) then
				p_u_77.refreshPullWallet()
			end
			if v_u_85 and p_u_77.modalPage == "bonds" then
				p_u_77:RefreshBond(v_u_85)
			end
			v_u_14.Sync(p_u_77, p78.social or p_u_77.social)
			local v_u_120 = p_u_77.refreshHunterXP
			if v_u_120 and (v_u_85 and p_u_77.overlay) then
				local v_u_121 = p_u_77.overlay
				task.defer(function()
					-- upvalues: (copy) p_u_77, (copy) v_u_121, (copy) v_u_120, (copy) v_u_85
					if p_u_77.overlay == v_u_121 and v_u_120 == p_u_77.refreshHunterXP then
						v_u_120(v_u_85, p_u_77.p)
					end
				end)
			end
			if p_u_77.refreshLoot and v84 ~= p_u_77.p.lootSerial then
				p_u_77.refreshLoot()
			end
			if (p_u_77.modalPage == "summon" or p_u_77.modalPage == "settings" and p_u_77.settingsTab == "game") and v83 ~= v_u_4.HasPass(p_u_77.p, "autoskip") then
				local v_u_122 = p_u_77.overlay
				task.defer(function()
					-- upvalues: (copy) p_u_77, (copy) v_u_122
					if p_u_77.overlay == v_u_122 and p_u_77.modalPage == "settings" then
						p_u_77:Settings(p_u_77.settingsTab)
					elseif p_u_77.overlay == v_u_122 and p_u_77.modalPage == "summon" then
						p_u_77:Summon(p_u_77.summonBanner, p_u_77.summonPaid)
					end
				end)
			end
			local v_u_123 = (p_u_77.p.petSkins and (p_u_77.p.petSkins.paidTokens or 0) or 0) - v82
			if v_u_123 > 0 and p_u_77.modalPage == "capsule_shop" then
				task.defer(function()
					-- upvalues: (copy) p_u_77, (copy) v_u_123
					if p_u_77.modalPage == "capsule_shop" then
						p_u_77:Pets("skins")
						p_u_77:Toast("+" .. v_u_123 .. " PET CAPSULE TOKENS")
					end
				end)
			end
		end
		if p78.summonOnly then
			if p_u_77.gems then
				p_u_77.gems.Text = v_u_5.Integer(p_u_77.p.gems)
			end
		else
			if p_u_77.p and (not p78.profile or p_u_77.p ~= p78.profile) and (p78.raid or p78.social) then
				v_u_14.Sync(p_u_77, p78.social or p_u_77.social)
			end
			if p78.social then
				if p_u_77.modalPage == "gift" and (p_u_77.openGiftKey == "gp_drops" or (p_u_77.openGiftKey == "gp_drops3" or p_u_77.openGiftKey == "gp_lucky")) then
					local v124 = p_u_77.openGiftKey == "gp_lucky"
					local v125 = (p_u_77.social or {}).players or {}
					local v126 = p78.social.players or {}
					local v127 = {}
					for _, v128 in ipairs(v125) do
						v127[v128.id] = v124 or (v128.dropTier or 0)
					end
					local v129 = #v125 ~= #v126
					for _, v130 in ipairs(v126) do
						if v127[v130.id] == (v124 or (v130.dropTier or 0)) then
							continue
						end
						v129 = true
					end
					if v129 then
						local v_u_131 = p_u_77.overlay
						task.defer(function()
							-- upvalues: (copy) v_u_131, (copy) p_u_77
							if v_u_131 and (p_u_77.overlay == v_u_131 and (p_u_77.modalPage == "gift" and p_u_77.openGiftKey)) then
								p_u_77:Gift(p_u_77.openGiftKey)
							end
						end)
					end
				end
				p_u_77.social = p78.social
				local v132 = p78.social.incoming
				local v133
				if v132 and v132.expires > v_u_4.SummonNow() then
					local v134 = v132.userId
					v133 = tostring(v134) .. "/" .. v132.expires or nil
				else
					v133 = nil
				end
				if v133 and p_u_77.notifiedDuel ~= v133 then
					if p_u_77.modalPage == "duels" then
						p_u_77:Duels()
					end
					p_u_77:Toast(p_u_77.gui:GetAttribute("ThaiText") and "\224\184\132\224\184\179\224\184\151\224\185\137\224\184\178\224\184\148\224\184\167\224\184\165\224\184\136\224\184\178\224\184\129 " .. v132.name .. " / \224\185\128\224\184\165\224\185\136\224\184\153 > \224\184\148\224\184\167\224\184\165" or "DUEL REQUEST FROM " .. v132.name .. " / OPEN PLAY > DUELS", false, "duel", v132)
				end
				p_u_77.notifiedDuel = v133
			end
			if not p78.battle or (not p_u_77.b or p_u_77.b.id ~= p78.battle.id) then
				p_u_77.pendingBattleResult = nil
				p_u_77.reviewBattleId = nil
				p_u_77.autoAdvance = nil
				if p_u_77.overlay and p_u_77.overlay == p_u_77.resultOverlay then
					p_u_77:Close(true)
				end
				p_u_77.resultOverlay = nil
				if p_u_77.b and p_u_77.b.done then
					p_u_77.lastBattleStats = v_u_4.DeepCopy(p_u_77.b)
				end
				p_u_77.lastSeq = 0
				p_u_77.shownResult = nil
				p_u_77.shownChoice = nil
			end
			if p78.battle and (p78.battle.swapHeld and (not p78.battle.done and (not p_u_77.b or (p_u_77.b.id ~= p78.battle.id or p_u_77.b.swapHeld ~= p78.battle.swapHeld)))) then
				p_u_77:Toast(p78.battle.swapHeld == 2 and "TEAM CHANGE ON HOLD / FALLEN HUNTER LOCKED" or "TEAM CHANGE ON HOLD / HEAL ABOVE 25% HP", true)
			end
			p_u_77:KeepBattleCues(p78.battle)
			p_u_77.b = p78.battle
			p_u_77.result = p78.result
			p_u_77.save = p78.save
			p_u_77.online = p78.online
			if p78.raid and p_u_77.p then
				v_u_9.Update(p_u_77)
			end
			if p78.social and p_u_77.guardianUpdate then
				p_u_77.guardianUpdate()
			end
			if p78.social and p_u_77.guildQuestUpdate then
				p_u_77.guildQuestUpdate()
			end
			if p_u_77.b then
				v_u_7.Battle(p_u_77, p_u_77.b, p78.waitingForArt == true)
				p_u_77.waitingForArt = p78.waitingForArt == true
			end
			if p_u_77.p then
				p_u_77:HUD()
				if p_u_77.p.onboarding and (not p_u_77.p.onboarding.done and (p_u_77.modalPage ~= "onboarding" and p_u_77.modalPage ~= "starter_results")) then
					p_u_77:Onboarding()
				end
			end
		end
	else
		return
	end
end
function v_u_16.ControlValue(p135, p136) -- name: ControlValue
	if p135.riftBattle and (p136 == "auto" or p136 == "speed") then
		return p135.riftBattle[p136]
	else
		local v137 = p135.controlEdits
		if v137 then
			v137 = p135.controlEdits[p136]
		end
		if v137 then
			return v137.value
		else
			return p135.p.settings[p136]
		end
	end
end
local function v_u_144(p138) -- name: showControls
	-- upvalues: (copy) v_u_11, (copy) v_u_12
	local v139 = p138.riftBattle or p138.b
	if p138.auto and p138.p then
		if v_u_11.Controls(p138, v139) then
			return
		elseif v139 then
			local v140 = p138.controlEdits or {}
			local v141 = not (v139.raidShared and p138.p.settings.auto or v139.raidShared)
			if v141 then
				v141 = v139.auto
			end
			if v140.auto then
				v141 = v140.auto.value
			end
			p138.auto.Text = v_u_12.text(p138, v141 and "AUTO" or "MANUAL")
			p138.speed.Text = (v140.speed and v140.speed.value or v139.speed) .. "x"
			p138.pause.Text = v_u_12.text(p138, v139.paused and "RESUME" or "PAUSE")
			local v142 = p138.mobileHud
			if v142 and v142.button6 then
				v142.button4.Text = p138.pause.Text
				v142.button5.Text = p138.speed.Text
				v142.button6.Text = v_u_12.text(p138, v141 and "AUTO ON" or "AUTO OFF")
			end
		else
			p138.pause.Text = v_u_12.text(p138, "PLAY")
			p138.speed.Text = p138:ControlValue("speed") .. "x"
			p138.auto.Text = v_u_12.text(p138, p138:ControlValue("auto") and "AUTO" or "MANUAL")
			local v143 = p138.mobileHud
			if v143 and v143.button6 then
				v143.button4.Text = p138.pause.Text
				v143.button5.Text = p138.speed.Text
				v143.button6.Text = v_u_12.text(p138, p138:ControlValue("auto") and "AUTO ON" or "AUTO OFF")
			end
		end
	else
		return
	end
end
local function v_u_148(p145) -- name: drain
	local v146 = p145.controlQueue
	if v146 and (#v146 > 0 and not p145.busy) then
		local v147 = table.remove(v146, 1)
		if v147.action ~= "Setting" and (not p145.b or (p145.b.id ~= v147.battle or (p145.b.done or os.clock() - v147.at >= 1.2))) then
			continue
		end
		p145:Request(v147.action, v147.args, v147.refresh, v147.onError)
	end
end
function v_u_16.Request(p_u_149, p_u_150, p_u_151, p_u_152, p_u_153) -- name: Request
	-- upvalues: (copy) v_u_11, (copy) v_u_144, (copy) v_u_3, (copy) v_u_2, (copy) v_u_148, (copy) v_u_1, (copy) v_u_4, (copy) v_u_63
	local v154 = p_u_149.riftBattle
	if v154 or not v_u_11.ControlRequest(p_u_149, p_u_150, p_u_151) then
		if v154 and p_u_149.riftControl then
			if p_u_150 == "Pause" then
				p_u_149.riftControl("pause", not v154.paused)
				return
			end
			if p_u_150 == "Setting" and (p_u_151 and (p_u_151.key == "speed" or p_u_151.key == "auto")) then
				p_u_149.riftControl(p_u_151.key, p_u_151.value)
				return
			end
			if p_u_150 == "Ult" then
				p_u_149.riftControl("ult", p_u_151.slot)
				return
			end
			if p_u_150 == "GearSkill" then
				p_u_149.riftControl("gear" .. p_u_151.gear, p_u_151.slot)
				return
			end
		end
		if p_u_150 == "Pause" and not p_u_149.b then
			if p_u_149.p and (p_u_149.p.onboarding and p_u_149.p.onboarding.done) then
				p_u_149:Modes()
			end
			return
		else
			local v_u_155 = p_u_149.overlay
			local v_u_156
			if p_u_150 == "Summon" then
				v_u_156 = p_u_149.summonRepeat or nil
			else
				v_u_156 = nil
			end
			local v_u_157 = p_u_150 == "Setting" and p_u_151
			if v_u_157 then
				v_u_157 = p_u_151.key
			end
			local v_u_158 = (v_u_157 == "auto" or (v_u_157 == "speed" or (v_u_157 == "musicVolume" or v_u_157 == "sfxVolume"))) and true or v_u_157 == "ambienceVolume"
			if p_u_149.busy then
				if p_u_150 ~= "Sync" then
					if v_u_157 or (p_u_150 == "Pause" or p_u_150 == "Ult") then
						p_u_149.controlQueue = p_u_149.controlQueue or {}
						local v159 = v_u_157 or (p_u_150 == "Ult" and ("ult" .. p_u_151.slot or "pause") or "pause")
						local v160 = p_u_149.controlQueue
						for v161, v162 in ipairs(v160) do
							if v162.id ~= v159 then
								continue
							end
							if p_u_150 == "Ult" then
								return
							end
							table.remove(v160, v161)
							if p_u_150 == "Pause" then
								return
							end
						end
						if #v160 < 10 then
							if v_u_158 then
								p_u_149.controlEdits = p_u_149.controlEdits or {}
								p_u_149.controlEdits[v_u_157] = p_u_151
								v_u_144(p_u_149)
							end
							local v164 = {
								["id"] = v159,
								["action"] = p_u_150,
								["args"] = p_u_151,
								["refresh"] = p_u_152 and function(p163)
									-- upvalues: (copy) p_u_149, (copy) v_u_155, (copy) p_u_152
									if p_u_149.overlay == v_u_155 then
										p_u_152(p163)
									end
								end or p_u_152,
								["onError"] = p_u_153
							}
							local v165 = p_u_149.b
							if v165 then
								v165 = p_u_149.b.id
							end
							v164.battle = v165
							v164.at = os.clock()
							table.insert(v160, v164)
							return
						end
					end
					if p_u_153 then
						p_u_153("PLEASE WAIT FOR YOUR CURRENT REQUEST")
					else
						p_u_149:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
					end
				end
			else
				p_u_149.busy = true
				if v_u_158 then
					p_u_149.controlEdits = p_u_149.controlEdits or {}
					p_u_149.controlEdits[v_u_157] = p_u_151
					v_u_144(p_u_149)
				end
				if p_u_150 == "Sync" then
					p_u_151 = p_u_151 and table.clone(p_u_151) or {}
					local v166 = p_u_149.feed
					if v166 then
						v166 = p_u_149.feed.n
					end
					p_u_151.feed = v166
				end
				task.spawn(function()
					-- upvalues: (copy) v_u_156, (ref) p_u_151, (copy) p_u_149, (ref) v_u_3, (ref) v_u_2, (copy) p_u_150, (copy) v_u_158, (copy) v_u_157, (ref) v_u_144, (ref) v_u_148, (ref) v_u_1, (copy) p_u_153, (ref) v_u_4, (copy) p_u_152, (ref) v_u_63, (copy) v_u_155
					if v_u_156 and (p_u_151 and (p_u_149.p and not p_u_149.previewState)) then
						p_u_151.summonRevision = p_u_149.p.revision
					end
					local function v167()
						-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) p_u_150, (ref) p_u_151
						return v_u_3.Command:InvokeServer(v_u_2:GenerateGUID(false), p_u_150, p_u_151 or {})
					end
					local v168, v169 = pcall(v167)
					if v168 and (type(v169) == "table" and (v169.feed and p_u_149.feed)) then
						local v170 = os.clock() + 2
						while (p_u_149.feed.n or 0) < v169.feed and os.clock() < v170 do
							task.wait()
						end
					end
					p_u_149.busy = false
					if v_u_158 and p_u_149.controlEdits[v_u_157] == p_u_151 then
						p_u_149.controlEdits[v_u_157] = nil
						v_u_144(p_u_149)
					end
					if p_u_149.controlQueue and #p_u_149.controlQueue > 0 then
						task.defer(v_u_148, p_u_149)
					end
					if v168 and type(v169) ~= "table" then
						v168 = false
						v169 = "EMPTY COMMAND RESPONSE"
					end
					if v168 and (p_u_150 == "Sync" and (v169 and (not v169.ok and v169.message == "LOADING PROFILE"))) then
						return
					else
						if v_u_1:IsStudio() then
							p_u_149.gui:SetAttribute("QA_LastAction", p_u_150)
							local v171 = p_u_149.gui
							local v172 = "QA_LastOK"
							local v173
							if v168 then
								v173 = v169.ok == true
							else
								v173 = v168
							end
							v171:SetAttribute(v172, v173)
							local v174 = p_u_149.gui
							local v175 = "QA_LastMessage"
							local v176
							if v168 then
								v176 = v169.message or "OK"
							else
								v176 = tostring(v169)
							end
							v174:SetAttribute(v175, v176)
						end
						if v168 then
							if v169.ok then
								if v_u_156 and not v_u_63(v169, p_u_151) then
									if p_u_149.summonRepeat == v_u_156 then
										p_u_149:StopAutoRoll()
									end
									p_u_149:Toast("SUMMON COMPLETE / CHECK BAG / AUTO STOPPED", true)
									p_u_149:Request("Sync")
									return
								else
									if v169.summonPatch then
										if not p_u_149:ApplySummonPatch(v169.summonPatch) then
											p_u_149:StopAutoRoll()
											p_u_149:Request("Sync")
											p_u_149:Toast("SUMMON COMPLETE / CHECK BAG / AUTO STOPPED", true)
											return
										end
									elseif v169.tradePatch then
										p_u_149:ApplyTradePatch(v169.tradePatch)
									elseif v169.state then
										p_u_149:Apply(v169.state)
									end
									if (v_u_157 == "auto" or v_u_157 == "storyAuto") and (p_u_149.b and (p_u_149.b.done and p_u_149.result)) then
										local v177 = p_u_149.autoAdvance
										if v_u_4.AutoRoute(p_u_149.b, p_u_149.result, p_u_149.p.settings) then
											if not v177 or v177.finished then
												p_u_149.autoAdvance = nil
												if p_u_149.overlay == p_u_149.resultOverlay and p_u_149.overlay then
													p_u_149:BattleResult()
												else
													p_u_149:QueueAdvance()
												end
											end
										elseif v177 then
											v177.finished = true
										end
									end
									if p_u_150 == "Awaken" and (p_u_151 and (v169.result and (v169.result.awakened == p_u_151.key and (p_u_149.p and (p_u_149.p.heroes[p_u_151.key] and p_u_149.p.heroes[p_u_151.key].awake))))) then
										if p_u_149.overlay == v_u_155 or (not p_u_149.overlay or (p_u_149.modalPage == "hero" or p_u_149.modalPage == "hero_mobile")) then
											p_u_149:AwakenReveal(p_u_151.key)
										else
											p_u_149:Toast("AWAKENED")
										end
									else
										if v169.message and (p_u_150 ~= "Winter" and p_u_150 ~= "RiftHatch" or not p_u_152) then
											p_u_149:Toast(v169.message)
										end
										local v178 = v169.result
										if type(v178) == "table" and v169.result.units then
											p_u_149:SummonResult(v169.result.units, v_u_156)
										elseif p_u_152 and (not v_u_157 or p_u_149.overlay == v_u_155) then
											p_u_149.refreshAt = os.clock()
											p_u_152(v169.result)
										end
									end
								end
							elseif p_u_153 then
								p_u_153(v169.message or "REQUEST FAILED")
								return
							elseif p_u_150 == "Equip" and (v169.message and v169.message:find("EQUIPPED BY", 1, true)) then
								p_u_149:Confirm(v169.message, function()
									-- upvalues: (ref) v_u_4, (ref) p_u_151, (ref) p_u_149, (ref) p_u_150, (ref) p_u_152
									local v179 = v_u_4.DeepCopy(p_u_151)
									v179.confirm = true
									p_u_149:Request(p_u_150, v179, p_u_152)
								end)
							else
								p_u_149:Toast(v169.message, true)
							end
						else
							if p_u_153 then
								p_u_153("CONNECTION INTERRUPTED. TRY AGAIN.")
							else
								p_u_149:Toast("CONNECTION INTERRUPTED. TRY AGAIN.", true)
							end
							if v_u_156 then
								p_u_149:Request("Sync")
							end
							return
						end
					end
				end)
				return
			end
		end
	else
		return
	end
end
function v_u_16.AwakenReveal(p180, p181, p182) -- name: AwakenReveal
	-- upvalues: (copy) v_u_3
	require(v_u_3.AwakenReveal).Show(p180, p181, p182)
end
local function v_u_189(p183) -- name: updateAdvance
	local v184 = p183.deadline - os.clock()
	local v185 = math.ceil(v184)
	local v186 = math.max(0, v185)
	local v187 = p183.button
	if v187 and v187.Parent then
		local v188 = p183.pending and "STARTING BATTLE" or (v186 == 0 and "PLEASE WAIT FOR YOUR CURRENT REQUEST" or (p183.attempts > 0 and "RETRYING AUTO / STOP" or "AUTO " .. p183.title .. " IN " .. v186 .. "s  /  STOP"))
		if v187.Text ~= v188 then
			v187.Text = v188
		end
	end
	return v186
end
local v_u_190 = {
	["PLEASE WAIT FOR YOUR CURRENT REQUEST"] = true,
	["PLEASE WAIT A MOMENT"] = true,
	["SAVING BATTLE RESULT"] = true,
	["CONNECTION INTERRUPTED. TRY AGAIN."] = true,
	["FINISHING YOUR TRADE / PLEASE WAIT"] = true,
	["SAVING YOUR GUILD DONATION"] = true,
	["LOADING PROFILE"] = true,
	["WORLD BOSS SYNCING / TRY AGAIN"] = true
}
function v_u_16.QueueAdvance(p_u_191) -- name: QueueAdvance
	-- upvalues: (copy) v_u_4, (copy) v_u_7, (copy) v_u_190, (copy) v_u_189
	local v192 = p_u_191.b
	if not p_u_191.previewState and (v192 and (v192.mode ~= "infinite" and v192.mode ~= "element")) then
		if p_u_191.autoAdvance and (p_u_191.autoAdvance.id == v192.id and not p_u_191.autoAdvance.finished) then
			return p_u_191.autoAdvance
		end
		local v193 = v_u_4.AutoRoute(v192, p_u_191.result, p_u_191.p.settings)
		if v193 then
			local v_u_194 = {
				["id"] = nil,
				["mode"] = nil,
				["deadline"] = nil,
				["title"] = nil,
				["attempts"] = 0,
				["id"] = v192.id,
				["mode"] = v193.mode,
				["deadline"] = os.clock() + 4
			}
			local v195 = p_u_191.result
			local v196 = p_u_191.p.settings
			v_u_194.title = v193.mode == "story" and v195.win and (v195.reward and (v195.reward.nextStory and (not v196 or v196.storyAuto ~= "repeat")) and "NEXT STAGE" or "REPEAT") or "RETRY"
			p_u_191.autoAdvance = v_u_194
			v_u_7.Prepare(p_u_191.p, v193)
			local function v_u_202(p197) -- name: rejected
				-- upvalues: (copy) p_u_191, (copy) v_u_194, (ref) v_u_190
				local v198 = p_u_191.autoAdvance == v_u_194 and (not v_u_194.finished and p_u_191.b)
				if v198 then
					if p_u_191.b.id == v_u_194.id then
						v198 = p_u_191.b.done
					else
						v198 = false
					end
				end
				if v198 then
					v_u_194.pending = false
					if p197 == "AUTO STOPPED / BATTLE CHANGED" then
						v_u_194.finished = true
						return
					elseif v_u_190[p197] and v_u_194.attempts < 5 then
						local v199 = v_u_194
						local v200 = os.clock()
						local v201 = 2 ^ (v_u_194.attempts - 1)
						v199.deadline = v200 + math.min(4, v201)
					else
						v_u_194.finished = true
						v_u_194.reason = p197 or "REQUEST FAILED"
						p_u_191:Toast(v_u_194.reason, true)
					end
				else
					return
				end
			end
			task.spawn(function()
				-- upvalues: (copy) p_u_191, (copy) v_u_194, (ref) v_u_4, (ref) v_u_189, (copy) v_u_202
				while true do
					local v203 = p_u_191.autoAdvance == v_u_194 and (not v_u_194.finished and p_u_191.b)
					if v203 then
						if p_u_191.b.id == v_u_194.id then
							v203 = p_u_191.b.done
						else
							v203 = false
						end
					end
					if not v203 or (not p_u_191.gui.Parent or p_u_191.riftBattle) then
						break
					end
					if not p_u_191.previewState then
						local v204 = v_u_4.AutoRoute(p_u_191.b, p_u_191.result, p_u_191.p.settings)
						if not v204 then
							break
						end
						local v205 = v_u_194
						local v206 = p_u_191.result
						local v207 = p_u_191.p.settings
						v205.title = v204.mode == "story" and v206.win and (v206.reward and (v206.reward.nextStory and (not v207 or v207.storyAuto ~= "repeat")) and "NEXT STAGE" or "REPEAT") or "RETRY"
						if v_u_189(v_u_194) == 0 and not (p_u_191.busy or v_u_194.pending) then
							v204.continueFrom = v_u_194.id
							v_u_194.pending = true
							local v208 = v_u_194
							v208.attempts = v208.attempts + 1
							p_u_191:Request("Start", v204, function()
								-- upvalues: (ref) p_u_191, (ref) v_u_194
								local v209 = p_u_191.autoAdvance == v_u_194 and (not v_u_194.finished and p_u_191.b)
								if v209 then
									if p_u_191.b.id == v_u_194.id then
										v209 = p_u_191.b.done
									else
										v209 = false
									end
								end
								if v209 then
									v_u_194.finished = true
									v_u_194.pending = false
								end
							end, v_u_202)
						end
					end
					task.wait(0.15)
				end
				v_u_194.finished = true
				if v_u_194.reason and (v_u_194.button and v_u_194.button.Parent) then
					v_u_194.button.Text = v_u_194.reason
					v_u_194.button.Active = false
					v_u_194.button.Interactable = false
				elseif v_u_194.control and v_u_194.control.Parent then
					v_u_194.control:Destroy()
				end
			end)
			return v_u_194
		end
	end
end
function v_u_16.ShowResultWhenReady(p210, p211) -- name: ShowResultWhenReady
	local v212 = p210.b
	if v212 and (v212.id == p211 and (v212.done and p210.result)) then
		if v212.mode == "infinite" and not p210.result.win then
			return
		elseif p210.riftBattle then
			p210.pendingBattleResult = nil
			p210.reviewBattleId = p211
			return
		else
			p210:QueueAdvance()
			if p210.overlay then
				if p210.overlay ~= p210.resultOverlay then
					p210.pendingBattleResult = p211
				end
			else
				p210.pendingBattleResult = nil
				p210.reviewBattleId = p211
				p210:BattleResult()
				p210.resultOverlay = p210.overlay
				return
			end
		end
	else
		return
	end
end
local v_u_213 = {}
local v_u_214 = 0
local function v_u_225(p215) -- name: retire
	-- upvalues: (copy) v_u_213, (ref) v_u_214, (copy) v_u_1
	if p215.Parent and p215:GetAttribute("KeepAlive") then
		p215.Visible = false
		p215.Interactable = false
		p215.Active = false
		p215.Name = "CachedMenu"
		return
	elseif p215.Parent and (p215:GetAttribute("ReferenceTitle") or (p215:GetAttribute("PlayVersion") or p215:GetAttribute("DockedPanel"))) then
		local v216 = p215.Name ~= "ClosingMenu"
		p215.Visible = false
		p215.Interactable = false
		p215.Active = false
		p215.Name = "RetiringMenu"
		local v217 = v_u_213
		table.insert(v217, { p215 })
		v_u_214 = #v_u_213 == 1 and (v216 and 2 or 1) or 0
		if #v_u_213 == 1 then
			task.spawn(function()
				-- upvalues: (ref) v_u_213, (ref) v_u_1, (ref) v_u_214
				while #v_u_213 > 0 do
					v_u_1.Heartbeat:Wait()
					if v_u_214 > 0 then
						v_u_214 = v_u_214 - 1
					else
						local v218 = v_u_213[1]
						local v219 = os.clock()
						local v220 = (#v_u_213 - 1) * 0.00055 + 0.00062
						local v221 = v219 + math.min(0.0028, v220)
						local v222 = table.remove(v218)
						if v222.Parent then
							if #v222:GetDescendants() > 72 then
								local v223 = v222:GetChildren()
								table.insert(v218, v222)
								for _, v224 in v223 do
									table.insert(v218, v224)
								end
							else
								v222:Destroy()
							end
						end
						if #v218 ~= 0 and v221 > os.clock() then
							continue
						end
						if #v218 ~= 0 then
							break
						end
						table.remove(v_u_213, 1)
					end
				end
			end)
		end
	else
		p215:Destroy()
		return
	end
end
function v_u_16.Close(p_u_226, p227) -- name: Close
	-- upvalues: (copy) v_u_5, (copy) v_u_15, (copy) v_u_225, (copy) v_u_13
	if p227 or (not p_u_226.p or (not p_u_226.p.onboarding or p_u_226.p.onboarding.done)) then
		p_u_226.refreshQuests = nil
		p_u_226.refreshCrests = nil
		p_u_226.refreshLoot = nil
		p_u_226.guardianUpdate = nil
		p_u_226.refreshHunterXP = nil
		p_u_226.hunterDetailList = nil
		v_u_5.HideTooltip()
		if p_u_226.summonScene then
			p_u_226.summonScene = nil
			p_u_226.summonBusy = false
		end
		local v_u_228 = p_u_226.overlay
		local v229 = p_u_226.modalPage
		p_u_226.menuBuild = nil
		if v_u_228 and not v_u_228:GetAttribute("KeepAlive") then
			v_u_5.CancelRowsUnder(v_u_228)
		end
		if not p227 then
			v_u_15.Release(p_u_226)
		end
		p_u_226.overlay = nil
		p_u_226.modalPage = nil
		p_u_226.statRows = nil
		p_u_226.nativeReflow = nil
		if v229 == "summon" then
			p_u_226.refreshPullWallet = nil
		end
		local v230 = p_u_226.summonRepeat
		if v229 == "summon_odds" and (v230 and (v230.odds and not (p_u_226.summonTransition or v230.trial))) then
			if not p227 then
				if v_u_228 then
					v_u_225(v_u_228)
				end
				p_u_226:Summon(v230.banner, false)
				return
			end
			p_u_226:StopAutoRoll()
		end
		if v230 and (v229 == "secret_trial" and v230.trial) then
			if not p227 then
				if v_u_228 then
					v_u_225(v_u_228)
				end
				p_u_226:ResumeSummonAfterTrial(v230)
				return
			end
			p_u_226:StopAutoRoll()
		elseif (v229 == "summon" or v229 == "summon_reveal") and (not (p_u_226.summonTransition or v230 and v230.trial) and (v229 ~= "summon" or not p_u_226:MinimizeAutoRoll(v230))) then
			p_u_226:StopAutoRoll()
		end
		if v_u_228 then
			if p_u_226.boonPage then
				v_u_13.Update(p_u_226, p_u_226.b)
			end
			if p_u_226.pendingBattleResult then
				local v_u_231 = p_u_226.pendingBattleResult
				task.delay(p227 and 0 or 0.13, function()
					-- upvalues: (copy) p_u_226, (copy) v_u_231
					if p_u_226.pendingBattleResult == v_u_231 and not p_u_226.overlay then
						p_u_226.pendingBattleResult = nil
						p_u_226:ShowResultWhenReady(v_u_231)
					end
				end)
			end
			if p227 then
				if not v_u_15.Page(p_u_226, v_u_228, v229, v_u_225) then
					v_u_15.Release(p_u_226)
					v_u_225(v_u_228)
				end
				return
			else
				if p_u_226.audio then
					p_u_226.audio:Play("close")
				end
				v_u_228.Name = "ClosingMenu"
				v_u_228.Active = false
				v_u_228.Interactable = false
				if v_u_228:GetAttribute("NativeCoordinates") then
					local v232 = game:GetService("TweenService"):Create(v_u_228, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
						["Position"] = UDim2.fromOffset(0, 24)
					})
					p_u_226.closeSlide = v232
					v232:Play()
					v232.Completed:Once(function()
						-- upvalues: (copy) p_u_226, (copy) v_u_228, (ref) v_u_225
						if p_u_226.overlay ~= v_u_228 then
							v_u_225(v_u_228)
						end
					end)
					return
				else
					local v233 = v_u_228:FindFirstChild("Modal") or v_u_228:FindFirstChild("DockedPanel")
					if v233 then
						if v_u_228:GetAttribute("ReferenceTitle") or (v_u_228:GetAttribute("PlayVersion") or v_u_228:GetAttribute("DockedPanel")) then
							local v234 = game:GetService("TweenService"):Create(v233, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
								["Position"] = v233.Position + UDim2.fromOffset(0, 14)
							})
							v234.Completed:Once(function()
								-- upvalues: (ref) v_u_225, (copy) v_u_228
								v_u_225(v_u_228)
							end)
							v234:Play()
						else
							local v235 = v233:FindFirstChild("MenuPop") or Instance.new("UIScale")
							v235.Name = "MenuPop"
							v235.Parent = v233
							local v236 = game:GetService("TweenService"):Create(v235, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
								["Scale"] = v235.Scale * 0.88
							})
							v236.Completed:Once(function()
								-- upvalues: (ref) v_u_225, (copy) v_u_228
								v_u_225(v_u_228)
							end)
							v236:Play()
						end
					else
						v_u_225(v_u_228)
						return
					end
				end
			end
		else
			return
		end
	else
		return
	end
end
function v_u_16.Confirm(p_u_237, p238, p239) -- name: Confirm
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v240 = p_u_237:Modal("CONFIRM")
	v_u_5.Text(v240, p238, 35, 100, 1000, 130, 22, v_u_6.silver, Enum.TextXAlignment.Center)
	v_u_5.Button(v240, "CANCEL", 25, 360, 490, 70, function()
		-- upvalues: (copy) p_u_237
		p_u_237:Gear()
	end)
	v_u_5.Button(v240, "CONFIRM MOVE", 555, 360, 490, 70, p239, v_u_6.cyan)
end
function v_u_16.Modal(p_u_241, p242) -- name: Modal
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_3
	p_u_241:Close(true)
	local v243 = v_u_5.Frame(p_u_241.canvas, "ModalOverlay", 0, 0, 1280, 720, v_u_6.bg)
	v243.BackgroundTransparency = 0.12
	v243.ZIndex = 100
	p_u_241.overlay = v243
	task.defer(require(v_u_3.BossLanguage).Mount, p_u_241, v243)
	v243.Active = true
	v243.Size = UDim2.fromScale(1, 1)
	if p_u_241.audio then
		p_u_241.audio:Play("open")
	end
	local v_u_244, v_u_245 = v_u_5.Panel(v243, "Modal", 130, 85, 1115, 555, v_u_6.gold)
	v_u_245.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_245.Position = UDim2.new(0.5, 0, 0.5, 4)
	local v246 = v_u_5.Frame(v_u_244, "ModalHeading", 0, 0, 1103, 43, v_u_6.purple:Lerp(v_u_6.bg, 0.35))
	v246.BackgroundTransparency = 0
	v_u_5.Frame(v246, "HeadingAccent", 0, 0, 5, 43, v_u_6.gold)
	v_u_5.Text(v246, p242, 18, 3, 960, 32, 23, v_u_6.gold)
	if p_u_241:UseCompactLayout() then
		local v247 = p_u_241.gui.AbsoluteSize
		local v248 = p_u_241.canvas.AbsoluteSize.X / p_u_241.canvas.Size.X.Offset
		local v249 = (v247.X - 16) / (1115 * v248)
		local v250 = (v247.Y - 48) / (555 * v248)
		local v251 = math.min(1.2, v249, v250)
		v_u_245:SetAttribute("MenuScale", (math.max(1, v251)))
		v_u_245.Position = UDim2.new(0.5, 0, 0.5, 16 / v248)
		task.defer(function()
			-- upvalues: (copy) v_u_245, (copy) v_u_244
			if v_u_245.Parent then
				for _, v252 in ipairs(v_u_244:GetDescendants()) do
					if not (v252:IsA("TextLabel") or (v252:IsA("TextButton") or v252:IsA("TextBox"))) or v252.TextSize >= 18 then
						continue
					end
					v252.TextSize = 18
				end
			end
		end)
	end
	v_u_5.Button(v_u_244, "X", 1035, 4, 54, 43, function()
		-- upvalues: (copy) p_u_241
		p_u_241:Close()
	end, v_u_6.red, "Close")
	v_u_5.Pop(v_u_245)
	return v_u_244
end
function v_u_16.Heroes(p_u_253) -- name: Heroes
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	if p_u_253.p then
		local v254 = p_u_253:Modal("HUNTERS / COLLECTION")
		p_u_253.modalPage = "heroes"
		v_u_5.Text(v254, "TEAM " .. v_u_4.PresetLabel(p_u_253.p.teamSlot) .. " / TAP A HUNTER FOR STATS, PASSIVE, GEAR AND AWAKENING", 20, 48, 1060, 30, 13, v_u_6.muted)
		for v255, v_u_256 in ipairs(v_u_4.PresetOrder) do
			v_u_5.Button(v254, "TEAM " .. v_u_4.PresetLabel(v_u_256), 20 + (v255 - 1) * 177, 85, 170, 37, function()
				-- upvalues: (ref) v_u_4, (copy) p_u_253, (copy) v_u_256
				if v_u_4.CanPreset(p_u_253.p, v_u_256) then
					p_u_253:Request("TeamSlot", {
						["slot"] = v_u_256
					}, function()
						-- upvalues: (ref) p_u_253
						p_u_253:Heroes()
					end)
				else
					p_u_253:OpenTeamFive()
				end
			end, p_u_253.p.teamSlot == v_u_256 and v_u_6.cyan or v_u_6.line)
		end
		local v_u_257 = {
			"all",
			"fighter",
			"tank",
			"ranged",
			"healer",
			"support"
		}
		local v_u_258 = {
			"all",
			"fire",
			"water",
			"nature",
			"light",
			"dark"
		}
		local v_u_259 = { "RARITY", "LEVEL", "NAME" }
		p_u_253.heroRole = p_u_253.heroRole or 1
		p_u_253.heroElement = p_u_253.heroElement or 1
		p_u_253.heroSort = p_u_253.heroSort or 1
		local v_u_260 = v_u_5.Input(v254, "SEARCH HUNTER...", 20, 130, 310, 36)
		v_u_260.Text = p_u_253.heroSearch or ""
		v_u_5.Button(v254, "CLASS: " .. string.upper(v_u_257[p_u_253.heroRole]), 340, 130, 230, 36, function()
			-- upvalues: (copy) p_u_253, (copy) v_u_257
			p_u_253.heroRole = p_u_253.heroRole % #v_u_257 + 1
			p_u_253:Heroes()
		end, v_u_6.blue)
		v_u_5.Button(v254, "TYPE: " .. string.upper(v_u_258[p_u_253.heroElement]), 580, 130, 230, 36, function()
			-- upvalues: (copy) p_u_253, (copy) v_u_258
			p_u_253.heroElement = p_u_253.heroElement % #v_u_258 + 1
			p_u_253:Heroes()
		end, v_u_6.purple)
		v_u_5.Button(v254, "SORT: " .. v_u_259[p_u_253.heroSort], 820, 130, 250, 36, function()
			-- upvalues: (copy) p_u_253, (copy) v_u_259
			p_u_253.heroSort = p_u_253.heroSort % #v_u_259 + 1
			p_u_253:Heroes()
		end, v_u_6.cyan)
		local v_u_261 = v_u_5.Frame(v254, "HunterGrid", 0, 178, 1090, 345, v_u_6.bg)
		v_u_261.BackgroundTransparency = 1
		local function v_u_291() -- name: render
			-- upvalues: (copy) v_u_261, (copy) v_u_260, (ref) v_u_4, (copy) v_u_257, (copy) p_u_253, (copy) v_u_258, (ref) v_u_5, (ref) v_u_6
			for _, v262 in ipairs(v_u_261:GetChildren()) do
				v262:Destroy()
			end
			local v263 = string.lower(v_u_260.Text)
			local v264 = {}
			for _, v265 in ipairs(v_u_4.HeroOrder) do
				local v266 = v_u_4.Heroes[v265]
				if v_u_257[p_u_253.heroRole] ~= "all" and v_u_257[p_u_253.heroRole] ~= v266.role or v_u_258[p_u_253.heroElement] ~= "all" and not v_u_4.HasElement(v266, v_u_258[p_u_253.heroElement]) or v263 ~= "" and not string.find(string.lower(v266.name .. " " .. (v266.awakenName or v266.name)), v263, 1, true) then
					continue
				end
				table.insert(v264, v265)
			end
			table.sort(v264, function(p267, p268)
				-- upvalues: (ref) v_u_4, (ref) p_u_253
				local v269 = v_u_4.Heroes[p267]
				local v270 = v_u_4.Heroes[p268]
				if p_u_253.heroSort == 2 then
					local v271 = p_u_253.p.heroes[p267]
					local v272 = p_u_253.p.heroes[p268]
					local v273 = v271 and v271.level or 0
					local v274 = v272 and v272.level or 0
					if v273 ~= v274 then
						return v274 < v273
					end
				elseif p_u_253.heroSort == 1 and v269.r ~= v270.r then
					return v269.r > v270.r
				end
				return v269.name < v270.name
			end)
			if #v264 == 0 then
				v_u_5.Text(v_u_261, "NO HUNTERS MATCH THESE FILTERS", 20, 70, 1050, 60, 22, v_u_6.muted, Enum.TextXAlignment.Center)
			end
			for v275, v_u_276 in ipairs(v264) do
				local v277 = v_u_4.Heroes[v_u_276]
				local v278 = p_u_253.p.heroes[v_u_276]
				local v279 = 20 + (v275 - 1) % 3 * 355
				local v280 = (v275 - 1) / 3
				local v281 = math.floor(v280) * 110
				local _, v282 = v_u_5.Button(v_u_261, "", v279, v281, 340, 102, function()
					-- upvalues: (ref) p_u_253, (copy) v_u_276
					p_u_253:Hero(v_u_276, false)
				end, v278 and Color3.fromHex(v_u_4.Rarity[v277.r].color) or v_u_6.line, "Hunter_" .. v_u_276)
				local v283 = v_u_5.Portrait
				local v284 = 0
				local v285 = -1
				local v286 = 90
				local v287
				if v278 then
					v287 = v278.awake
				else
					v287 = v278
				end
				local v288 = v283(v282, v_u_276, v284, v285, v286, v287)
				if not v278 then
					v288.ImageColor3 = Color3.fromRGB(95, 92, 116)
				end
				v_u_5.Text(v282, v278 and v278.awake and v277.awakenName or v277.name, 95, 2, 232, 28, 13)
				local v289 = v_u_5.Badges
				local v290
				if v278 then
					v290 = v278.awake
				else
					v290 = v278
				end
				v289(v282, v_u_276, v290, 95, 29, 24, function()
					-- upvalues: (ref) p_u_253, (copy) v_u_276
					p_u_253:Hero(v_u_276, false)
				end)
				v_u_5.Text(v282, v278 and ("LV " .. v278.level .. " +" .. v278.grade .. " / " .. (table.find(p_u_253.p.teams[p_u_253.p.teamSlot], v_u_276) and "IN TEAM" or "OWNED") or "SUMMON TO RECRUIT") or "SUMMON TO RECRUIT", 95, 59, 232, 28, 12, v278 and v_u_6.cyan or v_u_6.muted)
			end
		end
		local v_u_292 = 0
		v_u_260:GetPropertyChangedSignal("Text"):Connect(function()
			-- upvalues: (copy) p_u_253, (copy) v_u_260, (ref) v_u_292, (copy) v_u_291
			p_u_253.heroSearch = v_u_260.Text
			v_u_292 = v_u_292 + 1
			local v_u_293 = v_u_292
			task.delay(0.12, function()
				-- upvalues: (ref) v_u_260, (copy) v_u_293, (ref) v_u_292, (ref) v_u_291
				if v_u_260.Parent and v_u_293 == v_u_292 then
					v_u_291()
				end
			end)
		end)
		v_u_291()
	end
end
function v_u_16.Hero(p_u_294, p_u_295, p_u_296, p_u_297) -- name: Hero
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	if v_u_4.IsHeroEnabled(p_u_295) then
		if p_u_294.modalPage == "index" or p_u_294.modalPage == "heroes" then
			p_u_294.heroReturn = p_u_294.modalPage
		end
		local v298 = p_u_294.p
		local v299 = v298.heroes[p_u_295]
		local v300 = not (v_u_4.IsDivine(p_u_295) or p_u_297)
		if v300 then
			if p_u_296 then
				v300 = p_u_296
			elseif v299 then
				v300 = v299.awake
			else
				v300 = v299
			end
		end
		local v301 = v_u_4.Kit(p_u_295, v300)
		local v302 = p_u_294:Modal(v300 and v301.awakenName or v301.name)
		local function v_u_303() -- name: rerender
			-- upvalues: (copy) p_u_294, (copy) p_u_295, (copy) p_u_296, (copy) p_u_297
			p_u_294:Hero(p_u_295, p_u_296, p_u_297)
		end
		v_u_5.Button(v302, p_u_294.heroReturn == "index" and "< INDEX" or "< HUNTERS", 18, 48, 170, 35, function()
			-- upvalues: (copy) p_u_294
			if p_u_294.heroReturn == "index" then
				p_u_294:Index()
			else
				p_u_294:Heroes()
			end
		end)
		v_u_5.Button(v302, "BASE FORM", 200, 48, 190, 35, function()
			-- upvalues: (copy) p_u_294, (copy) p_u_295
			p_u_294:Hero(p_u_295, false, true)
		end, not v300 and v_u_6.cyan or v_u_6.line)
		if not v_u_4.IsDivine(p_u_295) then
			v_u_5.Button(v302, "AWAKENED", 400, 48, 190, 35, function()
				-- upvalues: (copy) p_u_294, (copy) p_u_295
				p_u_294:Hero(p_u_295, true, false)
			end, v300 and v_u_6.purple or v_u_6.line)
		end
		v_u_5.Button(v302, "STATS HELP", 610, 48, 185, 35, function()
			-- upvalues: (copy) p_u_294, (copy) p_u_295, (copy) p_u_296, (copy) p_u_297
			p_u_294:StatsHelp(p_u_295, p_u_296, p_u_297)
		end, v_u_6.blue, "HeroStatsHelp")
		local v304 = v_u_5.Panel(v302, "Portrait", 18, 97, 300, 270, Color3.fromHex(v_u_4.Rarity[v301.r].color))
		local v305 = v_u_5.Portrait(v304, p_u_295, 8, 0, 270, v300)
		if v_u_5.MaskLockedAwake(v305, v300, v299) then
			v_u_5.Text(v304, "AWAKEN TO REVEAL", 6, 220, 278, 32, 14, v_u_6.purple, Enum.TextXAlignment.Center)
		end
		v_u_5.Badges(v302, p_u_295, v300, 30, 374, 30)
		local v306 = v_u_5.Panel(v302, "HunterAbilityDetails", 338, 265, 724, 156, v_u_6.line)
		local v307 = v_u_5.Scroll(v306, 5, 5, 701, 133, 330)
		v_u_5.Text(v307, "ATTACK: " .. (v301.attackName or "NORMAL ATTACK"), 0, 0, 676, 26, 14, v_u_6.cyan)
		v_u_5.Text(v307, v301.attackText or "Standard attack based on this hunter\'s class, attack power and interval.", 0, 29, 676, 58, 13).TextYAlignment = Enum.TextYAlignment.Top
		require(script.Parent.HunterPassiveView).Mount(v307, v301, 0, 98, 676, 98)
		v_u_5.Text(v307, "SPECIAL: " .. v301.special, 0, 202, 676, 26, 14, v_u_6.cyan)
		v_u_5.Text(v307, v301.specialText, 0, 231, 676, 79, 13).TextYAlignment = Enum.TextYAlignment.Top
		local v308, v309
		if p_u_297 and (v299 and v299.awake) then
			v308 = v_u_4.DeepCopy(v298)
			v309 = v308.heroes[p_u_295]
			v309.awake = false
			local v310 = v309.level
			v309.level = math.min(v310, 60)
		else
			v308 = v298
			v309 = v299
		end
		if not v309 then
			v309 = {
				["level"] = nil,
				["grade"] = 0,
				["awake"] = false,
				["gear"] = nil,
				["crest"] = "",
				["bond"] = 1,
				["level"] = v_u_4.IsDivine(p_u_295) and 80 or 1,
				["gear"] = {}
			}
			v308 = v_u_4.DeepCopy(v298)
			v308.heroes[p_u_295] = v309
			v308.pets = {}
			v308.petId = ""
			v308.food = nil
		end
		local v311 = v_u_4.HeroStats(v308, p_u_295)
		local v312 = v300 and not v309.awake and 1.2 or 1
		local v313 = {}
		local v314 = {}
		local v315 = v311.hp * v312
		__set_list(v314, 1, {"HP", (math.floor(v315))})
		local v316 = {}
		local v317 = v311.atk * v312
		__set_list(v316, 1, {"ATK", (math.floor(v317))})
		local v318 = { "INTERVAL", string.format("%.2fs", v311.interval) }
		local v319 = {}
		local v320 = v311.crit * 100
		__set_list(v319, 1, {"CRIT", math.floor(v320) .. "% / 60%"})
		local v321 = { "ENERGY", "+" .. string.format("%.1f", v_u_4.ActionEnergy(v301, v311.en)) }
		local v322 = {}
		local v323 = (1 + v311.sp) * 100
		__set_list(v322, 1, {"SPECIAL", math.floor(v323) .. "%"})
		local v324 = {}
		local v325 = v311.ls * 100
		__set_list(v324, 1, {"LIFESTEAL", math.floor(v325) .. "%"})
		local v326 = {}
		local v327 = v311.dr * 100
		__set_list(v326, 1, {"DEFENSE", math.floor(v327) .. "%"})
		local v328 = {}
		local v329 = v311.dodge * 100
		__set_list(v328, 1, {"DODGE", math.floor(v329) .. "%"})
		__set_list(v313, 1, {v314, v316, v318, v319, v321, v322, v324, v326, v328, { "GRADE", "+" .. v309.grade .. " / +5" }})
		for v330, v331 in ipairs(v313) do
			local v332 = 338 + (v330 - 1) % 2 * 370
			local v333 = (v330 - 1) / 2
			local v334 = math.floor(v333) * 31 + 99
			local v335 = v_u_5.Panel(v302, "Stat_" .. v331[1], v332, v334, 356, 29)
			v_u_5.StatIcon(v335, v331[1], 2, -4, 26)
			v_u_5.Text(v335, v331[1], 35, 0, 112, 18, 11, v_u_6.muted)
			local v336 = v_u_5.Text
			local v337 = v331[2]
			v336(v335, tostring(v337), 150, 0, 184, 18, 12, v_u_6.silver, Enum.TextXAlignment.Right)
		end
		if v299 then
			v_u_5.Text(v302, (p_u_297 and v299.awake and "BASE PREVIEW / " or "LEVEL ") .. v309.level .. " / " .. v_u_4.LevelCap(p_u_295, v309) .. "   XP " .. v309.xp .. " / " .. v_u_4.CharacterNeed(v309.level), 22, 410, 300, 30, 12)
			if not v_u_4.IsDivine(p_u_295) then
				v_u_5.Button(v302, "SCROLL +300  (" .. v298.scrolls.s .. ")", 18, 450, 300, 38, function()
					-- upvalues: (copy) p_u_294, (copy) p_u_295, (copy) v_u_303
					p_u_294:Request("Scroll", {
						["key"] = nil,
						["kind"] = "s",
						["count"] = 1,
						["key"] = p_u_295
					}, v_u_303)
				end, v_u_6.green)
			end
			if not v_u_4.IsDivine(p_u_295) then
				v_u_5.Button(v302, "SCROLL +1500 (" .. v298.scrolls.m .. ")", 18, 494, 300, 35, function()
					-- upvalues: (copy) p_u_294, (copy) p_u_295, (copy) v_u_303
					p_u_294:Request("Scroll", {
						["key"] = nil,
						["kind"] = "m",
						["count"] = 1,
						["key"] = p_u_295
					}, v_u_303)
				end)
			end
			for v_u_338 = 1, 2 do
				local v339 = v299.gear[v_u_338]
				local v340 = v298.gear[v339]
				local v341
				if v340 then
					v341 = v_u_4.GearById[v340.def]
				else
					v341 = v340
				end
				v_u_5.Button(v302, v341 and v341.name .. " +" .. v340.level .. " [" .. v_u_4.Grade(v340.q) .. "]" or "GEAR " .. v_u_338 .. "  +", (v_u_338 - 1) * 370 + 338, 427, 355, 39, function()
					-- upvalues: (copy) p_u_294, (copy) p_u_295, (copy) v_u_338
					p_u_294:Gear(p_u_295, v_u_338)
				end)
			end
			v_u_5.Button(v302, "CREST: " .. (v_u_4.CrestById[v299.crest] and (v_u_4.CrestById[v299.crest].name or "EMPTY") or "EMPTY"), 338, 476, 355, 42, function()
				-- upvalues: (copy) p_u_294, (copy) p_u_295
				p_u_294:Crests(p_u_295)
			end, v_u_6.purple)
			if not v_u_4.IsDivine(p_u_295) then
				local v342 = v_u_5.Button
				local v343
				if v299.awake then
					v343 = "ALREADY AWAKENED"
				elseif p_u_295 == "ny_aster" then
					v343 = p_u_294.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\184\159\224\184\163\224\184\181\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 60" or "AWAKEN FREE AT LV 60"
				else
					v343 = "AWAKEN AT LV 60  /  " .. (v301.r == 4 and "1 MEDAL" or ({
						2500,
						5000,
						10000,
						0,
						25000
					})[v301.r] .. " GEMS")
				end
				v342(v302, v343, 708, 476, 355, 42, function()
					-- upvalues: (copy) p_u_294, (copy) p_u_295, (copy) v_u_303
					p_u_294:Request("Awaken", {
						["key"] = p_u_295
					}, v_u_303)
				end, v_u_6.cyan)
			end
			local v_u_344 = p_u_294.inspectTeamSlot or v298.teamSlot
			local v_u_345 = table.find(v298.teams[v_u_344], p_u_295)
			v_u_5.Button(v302, v_u_345 and "REMOVE FROM TEAM" or "SET TEAM SLOT", 810, 48, 250, 35, function()
				-- upvalues: (copy) v_u_345, (copy) p_u_294, (copy) p_u_295, (copy) v_u_344, (copy) v_u_303
				if v_u_345 then
					p_u_294:Request("TeamRemove", {
						["key"] = p_u_295,
						["preset"] = v_u_344
					}, v_u_303)
				else
					p_u_294:TeamSelect(p_u_295, v_u_344)
				end
			end, v_u_345 and v_u_6.red or v_u_6.green, "HeroTeamAction")
			return
		elseif v_u_4.IsDivine(p_u_295) then
			v_u_5.Text(v302, "DIVINE / LV 80", 22, 410, 300, 45, 13, v_u_6.cyan)
		else
			v_u_5.Text(v302, "BASE STATS AT LEVEL 1 / NOT COLLECTED", 22, 410, 300, 45, 13, v_u_6.muted, Enum.TextXAlignment.Center)
			v_u_5.Button(v302, "VIEW SUMMON", 22, 472, 295, 46, function()
				-- upvalues: (copy) p_u_294
				p_u_294:Summon()
			end, v_u_6.purple)
			v_u_5.Text(v302, "Recruit this hunter to equip gear, gain levels and unlock awakening.", 338, 435, 720, 80, 19, v_u_6.muted, Enum.TextXAlignment.Center)
		end
	else
		return
	end
end
function v_u_16.TeamSelect(p_u_346, p_u_347, p348) -- name: TeamSelect
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v349 = require(v_u_3.MenuKit)
	local v_u_350 = p348 or p_u_346.p.teamSlot
	local v351 = v349.Page(p_u_346, "SET TEAM SLOT", 1000, 477, function()
		-- upvalues: (copy) p_u_346, (copy) p_u_347
		p_u_346:Hero(p_u_347, false)
	end)
	p_u_346.modalPage = "team_select"
	local v352, v_u_353 = v_u_4.Formation(p_u_346.p, v_u_350)
	local v354 = Enum.TextXAlignment.Center
	local v355 = p_u_346.p.heroes[p_u_347]
	v_u_5.HunterTile(v351, "IncomingPortrait", p_u_347, v355, 33, 47, 83, nil, v_u_4.HunterLook(p_u_346.p, p_u_347))
	v349.Text(v351, "Incoming", v_u_4.Heroes[p_u_347].name, 132, 56, 595, 60, 28, v_u_6.gold)
	v349.Text(v351, "Preset", v_u_350 == 5 and "PVP" or "TEAM " .. v_u_4.PresetLabel(v_u_350), 722, 56, 250, 60, 26, v_u_6.cyan, Enum.TextXAlignment.Right)
	for v_u_356 = 1, 4 do
		local v_u_357 = v352[v_u_356]
		local v_u_358 = p_u_347 == v_u_357
		local v359 = v_u_358 and v_u_6.green or (v_u_356 <= 2 and v_u_6.orange or v_u_6.blue)
		local v360 = v349.Button(v351, "AssignSlot" .. v_u_356, "", (v_u_356 - 1) * 240 + 24, 139, 232, 255, function()
			-- upvalues: (copy) v_u_358, (copy) p_u_346, (copy) p_u_347, (copy) v_u_356, (ref) v_u_350, (copy) v_u_357, (copy) v_u_353
			if not v_u_358 then
				p_u_346:Request("Team", {
					["position"] = true,
					["key"] = nil,
					["slot"] = nil,
					["preset"] = nil,
					["expected"] = nil,
					["from"] = nil,
					["key"] = p_u_347,
					["slot"] = v_u_356,
					["preset"] = v_u_350,
					["expected"] = v_u_357 or "",
					["from"] = v_u_353[p_u_347] or 0
				}, function()
					-- upvalues: (ref) p_u_346, (ref) v_u_350
					if p_u_346.modalPage == "team_select" then
						p_u_346.inspectTeamSlot = v_u_350
						p_u_346:Heroes()
					end
				end)
			end
		end, v359)
		local v361 = v_u_5.Frame(v360, "Hunter", 0, 0, 220, 194, v_u_6.bg)
		v349.Text(v361, "Slot", ({
			"FRONT L",
			"FRONT R",
			"BACK R",
			"BACK L"
		})[v_u_356], 4, 4, 212, 27, 18, v359, v354)
		if v_u_357 then
			v_u_5.HunterTile(v361, "SlotPortrait", v_u_357, p_u_346.p.heroes[v_u_357], 49, 33, 122, nil, v_u_4.HunterLook(p_u_346.p, v_u_357))
			v349.EnterArt(v361.SlotPortrait, 0, 8)
			v349.Text(v361, "Name", v_u_4.Heroes[v_u_357].name, 6, 157, 208, 31, 17, v_u_6.silver, v354)
		else
			v349.Text(v361, "Vacant", "+", 6, 40, 208, 118, 58, v_u_6.muted, v354)
		end
		local v362 = v_u_5.Frame(v360, "Foot", 0, 194, 220, 49, v359)
		v349.Text(v362, "Action", v_u_358 and "EQUIPPED" or (v_u_357 and "REPLACE" or "ADD"), 6, 1, 208, 46, 21, v_u_6.silver, v354)
		v360.Interactable = not v_u_358
	end
	v349.Text(v351, "NextBattle", "Infinite changes next wave. Other modes change next battle.", 24, 409, 952, 43, 20, v_u_6.silver, v354)
end
function v_u_16.Summon(p_u_363) -- name: Summon
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_6, (copy) v_u_3
	local v364 = p_u_363.p
	local v365 = p_u_363:Modal("RIFT SUMMON  /  EARNED GEMS")
	p_u_363.summonTier = p_u_363.summonTier or 1
	v_u_5.Icon(v365, v_u_4.Assets.Icons, 7, 35, 100, 285)
	v_u_5.Text(v365, "FEATURED MYTHIC", 335, 66, 700, 32, 22, v_u_6.purple)
	local v366 = v_u_4.CurrentFeatured(v_u_4.SummonNow())
	v_u_5.Portrait(v365, v366, 425, 100, 260, false)
	v_u_5.Text(v365, v_u_4.Heroes[v366].name, 335, 352, 700, 32, 23, v_u_6.cyan)
	v_u_5.Text(v365, "PITY " .. v364.pity .. " / 5,000  |  DUPLICATES UPGRADE TO +5", 335, 390, 700, 30, 13, v_u_6.muted)
	for v_u_367, v368 in ipairs(v_u_4.SummonTiers) do
		v_u_5.Button(v365, v368.name .. "  " .. v368.cost .. " GEMS", 20 + (v_u_367 - 1) * 354, 430, 337, 35, function()
			-- upvalues: (copy) p_u_363, (copy) v_u_367
			p_u_363.summonTier = v_u_367
			p_u_363:Summon()
		end, p_u_363.summonTier == v_u_367 and v_u_6.cyan or v_u_6.line)
	end
	v_u_5.Button(v365, "PAID x10 / MOON GEMS", 20, 384, 295, 37, function()
		-- upvalues: (copy) p_u_363
		p_u_363:PaidSummon()
	end, v_u_6.pink)
	v_u_5.Button(v365, "OUTCOME ODDS", 20, 61, 295, 35, function()
		-- upvalues: (copy) p_u_363
		p_u_363:SummonOdds(false)
	end, v_u_6.blue)
	local v369 = v_u_4.SummonNow()
	local v_u_370 = require(v_u_3.LuckySummon).active(v364, v369)
	local v371 = v_u_4.SummonOdds(v_u_4.SummonTiers[p_u_363.summonTier], v364.pity, v369, "standard", v364)
	local v372 = {
		0,
		0,
		0,
		0,
		0,
		0
	}
	for v373, v374 in pairs(v371) do
		local v375 = v_u_4.Heroes[v373]
		if not v375 then
			continue
		end
		local v376 = v375.r
		v372[v376] = v372[v376] + v374
	end
	local v377 = {}
	for v378, v379 in ipairs(v372) do
		local v380 = v_u_4.Rarity[v378].name .. " " .. v_u_4.DropPercent(v379 / 100)
		table.insert(v377, v380)
	end
	v_u_5.Text(v365, table.concat(v377, " / "), 20, 474, 1050, 20, 11, v_u_6.muted)
	for v381, v_u_382 in ipairs({ 1, 10, 50 }) do
		v_u_5.Button(v365, "SUMMON x" .. v_u_382, 20 + (v381 - 1) * 268, 502, 250, 35, function()
			-- upvalues: (copy) p_u_363, (copy) v_u_382, (copy) v_u_370
			p_u_363:Request("Summon", {
				["count"] = v_u_382,
				["tier"] = p_u_363.summonTier,
				["expectedLucky"] = v_u_370
			})
		end, v_u_6.purple)
	end
	v_u_5.Button(v365, v_u_4.SummonNow() >= v364.freeAt and "FREE x" .. v_u_4.FreeSummonCount or "FREE: DAILY", 825, 502, 235, 35, function()
		-- upvalues: (copy) p_u_363, (copy) v_u_370
		p_u_363:Request("Summon", {
			["count"] = 1,
			["tier"] = 1,
			["free"] = true,
			["expectedLucky"] = nil,
			["expectedLucky"] = v_u_370
		})
	end, v_u_6.green)
end
function v_u_16.SummonResult(p_u_383, p384) -- name: SummonResult
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	local v385 = p_u_383:Modal("RIFT SUMMON  /  RESULTS")
	if p_u_383.p.onboarding and not p_u_383.p.onboarding.done then
		p_u_383.modalPage = "starter_results"
	end
	local v386 = v_u_5.Scroll
	local v387 = #p384 / 5
	local v388 = v386(v385, 15, 55, 1060, 420, math.ceil(v387) * 170)
	local v389 = 1
	for v390, v391 in ipairs(p384) do
		local v392 = v_u_4.Heroes[v391.key]
		local v393 = v392.r
		v389 = math.max(v389, v393)
		local v394 = 8 + (v390 - 1) % 5 * 208
		local v395 = (v390 - 1) / 5
		local v396 = math.floor(v395) * 170
		local v397 = v_u_5.Panel(v388, "Reveal", v394, v396, 198, 160, Color3.fromHex(v_u_4.Rarity[v392.r].color))
		v_u_5.Portrait(v397, v391.key, 40, -10, 115, false)
		v_u_5.Text(v397, v392.name, 4, 102, 178, 28, 11, v_u_6.silver, Enum.TextXAlignment.Center)
		local v398 = v_u_5.Text
		local v399
		if v391.new then
			v399 = "NEW HUNTER"
		else
			local v400 = v391.grade or ""
			v399 = "DUPLICATE +" .. tostring(v400)
		end
		v398(v397, v399, 4, 131, 178, 17, 10, v_u_6.cyan, Enum.TextXAlignment.Center)
	end
	p_u_383.audio:Play(({
		"reveal_rare",
		"reveal_epic",
		"reveal_legend",
		"reveal_mythic",
		"reveal_mythic",
		"reveal_mythic"
	})[v389])
	if p_u_383.p.onboarding and not p_u_383.p.onboarding.done then
		v_u_5.Button(v385, "YOUR TEAM IS READY / BEGIN +500 GEMS", 20, 485, 1030, 45, function()
			-- upvalues: (copy) p_u_383
			p_u_383:Request("StarterComplete", {}, function()
				-- upvalues: (ref) p_u_383
				p_u_383:Close()
			end)
		end, v_u_6.gold, "StarterComplete")
	else
		v_u_5.Button(v385, "SUMMON AGAIN", 20, 485, 500, 45, function()
			-- upvalues: (copy) p_u_383
			p_u_383:Summon()
		end, v_u_6.purple)
		v_u_5.Button(v385, "VIEW HUNTERS", 550, 485, 500, 45, function()
			-- upvalues: (copy) p_u_383
			p_u_383:Heroes()
		end, v_u_6.cyan)
	end
end
function v_u_16.Gear(p_u_401, p_u_402, p_u_403) -- name: Gear
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v404 = p_u_401.p
	local v405 = p_u_401:Modal(p_u_402 and ("EQUIP / " .. v_u_4.Heroes[p_u_402].name .. " / SLOT " .. p_u_403 or "BAG / GEAR") or "BAG / GEAR")
	local v406 = {}
	for v407 in pairs(v404.gear) do
		table.insert(v406, v407)
	end
	table.sort(v406)
	v_u_5.Text(v405, "ORE " .. v404.ore .. "  /  RIFT FRAGMENTS " .. v404.fragments .. "  /  STORAGE " .. #v406 .. " / 100", 20, 49, 1040, 24, 13, v_u_6.muted)
	v_u_5.Button(v405, "BLACKSMITH", 820, 80, 240, 38, function()
		-- upvalues: (copy) p_u_401
		p_u_401:Smith()
	end, v_u_6.cyan)
	if not p_u_402 then
		v_u_5.Button(v405, "GEAR", 20, 80, 240, 38, function()
			-- upvalues: (copy) p_u_401
			p_u_401:Gear()
		end, v_u_6.gold)
		v_u_5.Button(v405, "SUPPLIES", 280, 80, 240, 38, function()
			-- upvalues: (copy) p_u_401
			p_u_401:Supplies()
		end, v_u_6.blue)
	end
	if p_u_402 then
		v_u_5.Button(v405, "UNEQUIP SLOT", 20, 80, 280, 38, function()
			-- upvalues: (copy) p_u_401, (copy) p_u_402, (copy) p_u_403
			p_u_401:Request("Equip", {
				["key"] = nil,
				["slot"] = nil,
				["uid"] = "",
				["key"] = p_u_402,
				["slot"] = p_u_403
			}, function()
				-- upvalues: (ref) p_u_401, (ref) p_u_402
				p_u_401:Hero(p_u_402, false)
			end)
		end, v_u_6.red)
	end
	local v408 = v_u_5.Scroll
	local v409 = #v406 / 2
	local v410 = math.ceil(v409) * 132
	local v411 = v408(v405, 15, 130, 1070, 392, (math.max(380, v410)))
	if #v406 == 0 then
		v_u_5.Text(v411, "Clear waves to find randomized equipment.\nCraft equipment at the Blacksmith after Story 1-1.", 30, 80, 970, 90, 19, v_u_6.muted, Enum.TextXAlignment.Center)
	end
	for v412, v_u_413 in ipairs(v406) do
		local v414 = v404.gear[v_u_413]
		local v415 = v_u_4.GearById[v414.def]
		local v416 = v_u_5.Panel
		local v417 = 8 + (v412 - 1) % 2 * 525
		local v418 = (v412 - 1) / 2
		local v419 = v416(v411, "Gear", v417, math.floor(v418) * 132, 510, 124, Color3.fromHex(v_u_4.GearRarity[v415.r].color))
		v_u_5.GearArt(v419, v415, 3, 5, 94, v414)
		v_u_5.Text(v419, v415.name .. " +" .. v414.level .. " [" .. v_u_4.Grade(v414.q) .. "]", 112, 2, 375, 25, 15)
		local v420 = v_u_4.GearValues(v414)
		v_u_5.Text(v419, v_u_5.Stats(v420), 112, 30, 375, 35, 13, v_u_6.muted)
		if p_u_402 then
			v_u_5.Button(v419, "EQUIP", 112, 76, 128, 36, function()
				-- upvalues: (copy) p_u_401, (copy) p_u_402, (copy) p_u_403, (copy) v_u_413
				p_u_401:Request("Equip", {
					["key"] = p_u_402,
					["slot"] = p_u_403,
					["uid"] = v_u_413
				}, function()
					-- upvalues: (ref) p_u_401, (ref) p_u_402
					p_u_401:Hero(p_u_402, false)
				end)
			end, v_u_6.cyan)
		else
			v_u_5.Button(v419, "DETAILS", 112, 76, 128, 36, function()
				-- upvalues: (copy) p_u_401, (copy) v_u_413
				p_u_401:GearDetail(v_u_413)
			end, v_u_6.cyan)
		end
		v_u_5.Text(v419, v415.passive or "", 252, 77, 235, 27, 13, v_u_6.purple)
	end
end
function v_u_16.Supplies(p_u_421) -- name: Supplies
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4
	local v_u_422 = require(v_u_3.MenuKit)
	local _ = p_u_421.p
	local v423 = p_u_421:ReferenceModal("SUPPLIES", 1080, 642, function()
		-- upvalues: (copy) p_u_421
		p_u_421:Inventory()
	end)
	p_u_421.modalPage = "supplies"
	for v424, v425 in ipairs({
		{ "INVENTORY", function()
				-- upvalues: (copy) p_u_421
				p_u_421:Inventory()
			end },
		{ "GEAR", function()
				-- upvalues: (copy) p_u_421
				p_u_421:Gear()
			end },
		{ "BLACKSMITH", function()
				-- upvalues: (copy) p_u_421
				p_u_421:Smith()
			end },
		{ "KITCHEN", function()
				-- upvalues: (copy) p_u_421
				p_u_421:Kitchen()
			end }
	}) do
		v_u_422.Button(v423, "SupplyNav" .. v424, v425[1], 24 + (v424 - 1) * 260, 48, 250, 54, v425[2], v424 == 3 and v_u_6.orange or v_u_6.blue, 18)
	end
	local v_u_426 = {}
	for _, v427 in ipairs(p_u_421:InventoryItems()) do
		if v427.category == "gear" then
			continue
		end
		table.insert(v_u_426, v427)
	end
	local v_u_428 = p_u_421.gui:GetAttribute("ThaiText")
	if v_u_428 then
		v_u_428 = p_u_421.gui.AbsoluteSize.Y < 550
	end
	local v_u_429 = v_u_428 and 2 or 3
	local v_u_430 = v_u_428 and 502 or 330
	local v_u_431 = v_u_428 and 226 or 202
	local v432 = v_u_5.Scroll
	local v433 = #v_u_426 / v_u_429
	local v_u_434 = v432(v423, 21, 118, 1040, 504, math.ceil(v433) * v_u_431 + 8)
	v_u_5.MountRows(v_u_434, #v_u_426, v_u_429, v_u_431, function(p435)
		-- upvalues: (copy) v_u_426, (copy) v_u_422, (copy) v_u_434, (copy) v_u_429, (copy) v_u_430, (copy) v_u_431, (ref) v_u_4, (ref) v_u_6, (ref) v_u_5, (copy) v_u_428
		local v436 = v_u_426[p435]
		local v437 = v_u_422.Panel
		local v438 = v_u_434
		local v439 = 5 + (p435 - 1) % v_u_429 * (v_u_430 + 14)
		local v440 = (p435 - 1) / v_u_429
		local v441 = v437(v438, "Supply", v439, 4 + math.floor(v440) * v_u_431, v_u_430, v_u_431 - 12, v_u_4.Rarity[v436.r] and Color3.fromHex(v_u_4.Rarity[v436.r].color) or v_u_6.line)
		v_u_5.ItemArt(v441, v436, 10, 12, 74)
		v_u_422.Text(v441, "SupplyName", v436.name, 94, 8, v_u_430 - 106, 44, v_u_428 and 25 or 19, v_u_6.silver)
		v_u_422.Text(v441, "SupplyOwned", "OWNED " .. v_u_5.Integer(v436.count), 94, 53, v_u_430 - 106, 27, v_u_428 and 22 or 16, v_u_6.cyan)
		v_u_422.Text(v441, "SupplyInfo", v436.info, 12, 85, v_u_430 - 24, v_u_428 and 62 or 42, v_u_428 and 22 or 15, v_u_6.muted)
		v_u_422.Button(v441, "Supply_" .. v436.id, v436.verb, 12, v_u_431 - 70, v_u_430 - 24, v_u_428 and 50 or 46, v436.action, v_u_6.blue, v_u_428 and 22 or 17)
	end, "nextFrame", nil, 1)
	if #v_u_426 == 0 then
		v_u_422.Text(v_u_434, "EmptySupplies", "NO SUPPLIES YET", 20, 100, 992, 80, 22, v_u_6.muted, Enum.TextXAlignment.Center)
	end
end
function v_u_16.ScrollPicker(p_u_442, p_u_443, p_u_444, p445) -- name: ScrollPicker
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4
	local v446 = require(v_u_3.MenuKit)
	local v447 = p_u_442.p
	local v448 = Enum.TextXAlignment.Center
	local v449 = v446.Page(p_u_442, "XP SCROLLS", 986, 572, function()
		-- upvalues: (copy) p_u_444, (copy) p_u_442
		if p_u_444 then
			p_u_442:Hero(p_u_444, false)
		else
			p_u_442:Inventory()
		end
	end)
	p_u_442.modalPage = "scroll_picker"
	for v450, v_u_451 in ipairs({ "s", "m", "l" }) do
		local v452 = v446.Button(v449, "ChooseScroll_" .. v_u_451, "", 22 + (v450 - 1) * 318, 55, 306, 99, function()
			-- upvalues: (copy) p_u_442, (copy) v_u_451, (copy) p_u_444
			p_u_442:ScrollPicker(v_u_451, p_u_444)
		end, p_u_443 == v_u_451 and v_u_6.gold or v_u_6.line)
		local v453 = v_u_5.Frame(v452, "Item", 0, 0, 294, 87, v_u_6.bg)
		local v454 = v_u_4.ItemArtwork["scroll_" .. v_u_451]
		v_u_5.Icon(v453, v454 and v_u_4.Assets.ItemsPrestige or v_u_4.Assets.Status, v454 or 24, 9, 9, 68)
		v446.Text(v453, "XP", "+" .. v_u_5.Integer(v_u_4.ScrollXP[v_u_451]) .. " XP", 88, 4, 202, 40, 20, p_u_443 == v_u_451 and v_u_6.gold or v_u_6.silver)
		v446.Text(v453, "Count", "x" .. v_u_5.Integer(v447.scrolls[v_u_451]), 88, 46, 202, 35, 19, v_u_6.cyan)
	end
	local v455 = {}
	if p_u_444 and v447.heroes[p_u_444] then
		table.insert(v455, p_u_444)
	end
	for _, v456 in ipairs(v_u_4.HeroOrder) do
		if not v447.heroes[v456] or v456 == p_u_444 then
			continue
		end
		table.insert(v455, v456)
	end
	local v457 = #v455 / 2
	local v458 = math.ceil(v457)
	local v459 = v_u_5.Scroll
	local v460 = v458 * 188
	local v_u_461 = v459(v449, 22, 170, 944, 378, (math.max(378, v460)))
	local v_u_462 = {}
	function p_u_442.refreshHunterXP(_, p463)
		-- upvalues: (copy) v_u_461, (copy) v_u_462, (ref) v_u_4, (copy) p_u_443, (copy) p_u_442, (copy) p_u_444
		if v_u_461.Parent then
			for v464, v465 in pairs(v_u_462) do
				local v466 = p463.heroes[v464]
				if v466 and (v466.level ~= v465.level or (v466.awake ~= v465.awake or (v466.grade ~= v465.grade or v_u_4.ScrollCount(v466, p_u_443, p463.scrolls[p_u_443], v464) ~= v465.max))) then
					p_u_442:ScrollPicker(p_u_443, p_u_444, v_u_461.CanvasPosition.Y)
					return
				end
				if not v466 or (v465.xp == v466.xp or v466.level >= v465.cap) then
					continue
				end
				v465.xp = v466.xp
				local v467 = v_u_4.CharacterNeed(v466.level)
				v465.label.Text = v466.xp .. " / " .. v467 .. " XP"
				local v468 = v465.fill
				local v469 = UDim2.fromOffset
				local v470 = v466.xp / v467
				v468.Size = v469(math.clamp(v470, 0, 1) * 306, 22)
			end
		end
	end
	for v471, v_u_472 in ipairs(v455) do
		local v473 = v447.heroes[v_u_472]
		local v474 = v_u_4.LevelCap(v_u_472, v473)
		local v475 = v_u_4.ScrollCount(v473, p_u_443, v447.scrolls[p_u_443], v_u_472)
		local v476 = v446.Panel
		local v477 = "ScrollTarget_" .. v_u_472
		local v478 = 4 + (v471 - 1) % 2 * 465
		local v479 = (v471 - 1) / 2
		local v_u_480 = v476(v_u_461, v477, v478, math.floor(v479) * 188 + 4, 456, 178, v_u_472 == p_u_444 and v_u_6.gold or v_u_6.line)
		v_u_5.HunterTile(v_u_480, "Portrait", v_u_472, v473, 10, 8, 106, nil, v_u_4.HunterLook(p_u_442.p, v_u_472))
		v446.Text(v_u_480, "Name", v_u_4.Heroes[v_u_472].name, 125, 10, 316, 39, 22, v_u_6.silver)
		v446.Text(v_u_480, "Level", "LV " .. v473.level .. " / " .. v474, 125, 48, 316, 34, 20, v_u_6.gold)
		local v481, v482 = v_u_5.Bar(v_u_480, 125, 85, 310, 26, v474 <= v473.level and 1 or v473.xp, v474 <= v473.level and 1 or v_u_4.CharacterNeed(v473.level), v_u_6.green)
		local v483 = v446.Text(v481, "XP", v474 <= v473.level and "MAX LEVEL" or v473.xp .. " / " .. v_u_4.CharacterNeed(v473.level) .. " XP", 1, 0, 307, 25, 17, v_u_6.silver, v448)
		v_u_462[v_u_472] = {
			["level"] = v473.level,
			["awake"] = v473.awake,
			["grade"] = v473.grade,
			["xp"] = v473.xp,
			["max"] = v475,
			["cap"] = v474,
			["label"] = v483,
			["fill"] = v482
		}
		if v475 < 1 then
			v446.Text(v_u_480, "Unavailable", v474 <= v473.level and "MAX LEVEL" or "NO SCROLLS", 18, 120, 420, 48, 19, v_u_6.muted, v448)
		else
			for v484, v_u_485 in ipairs(v475 == 1 and ({ 1 } or { 1, v475 }) or { 1, v475 }) do
				v446.Button(v_u_480, "Use_" .. v_u_472 .. "_" .. v_u_485, "USE x" .. v_u_485, 12 + (v484 - 1) * 218, 119, v475 == 1 and 430 or 212, 49, function()
					-- upvalues: (copy) v_u_461, (copy) p_u_442, (copy) v_u_472, (copy) p_u_443, (copy) v_u_485, (copy) v_u_480, (copy) p_u_444
					local v_u_486 = v_u_461.CanvasPosition.Y
					p_u_442:Request("Scroll", {
						["key"] = v_u_472,
						["kind"] = p_u_443,
						["count"] = v_u_485
					}, function()
						-- upvalues: (ref) p_u_442, (ref) v_u_480, (ref) p_u_443, (ref) p_u_444, (copy) v_u_486
						if p_u_442.modalPage == "scroll_picker" and v_u_480.Parent then
							p_u_442:ScrollPicker(p_u_443, p_u_444, v_u_486)
						end
					end)
				end, v484 == 1 and v_u_6.blue or v_u_6.green, 20)
			end
		end
	end
	if p445 then
		v_u_461.CanvasPosition = Vector2.new(0, p445)
	end
end
function v_u_16.GearDetail(p_u_487, p_u_488) -- name: GearDetail
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v_u_489 = p_u_487.p.gear[p_u_488]
	if v_u_489 then
		local v490 = v_u_4.GearById[v_u_489.def]
		local v491 = p_u_487:Modal(v490.name .. " +" .. v_u_489.level .. " / GRADE " .. v_u_4.Grade(v_u_489.q))
		local function v_u_492() -- name: again
			-- upvalues: (copy) p_u_487, (copy) p_u_488
			p_u_487:GearDetail(p_u_488)
		end
		v_u_5.GearArt(v491, v490, 25, 80, 220, v_u_489)
		local v493 = v_u_4.GearValues(v_u_489)
		v_u_5.Text(v491, v_u_5.Stats(v493), 270, 90, 770, 80, 20, v_u_6.cyan)
		local v494 = v_u_5.Text
		local v495 = v_u_4.GearRarity[v490.r].name
		local v496 = v_u_489.q * 100
		v494(v491, v495 .. " / ROLL " .. math.floor(v496) .. "%", 25, 305, 235, 32, 16, Color3.fromHex(v_u_4.GearRarity[v490.r].color), Enum.TextXAlignment.Center)
		local v497 = v_u_5.Scroll(v491, 270, 180, 770, 160, 430)
		local v498 = v_u_4.Heroes[v490.designHunter]
		local v499 = (v498 and v498.series .. " / " .. v498.shortName or v_u_4.GearSource(v490)) .. "\n" .. (v490.designNote or v490.name) .. "\n\nPASSIVE: " .. (v490.passive or "NONE") .. "\n" .. (v_u_4.GearPassiveText(v490) or "No passive effect on this piece.") .. "\n\nACTIVE: " .. (v490.ability or "NONE")
		if v490.ability then
			v499 = v499 .. "\n" .. v_u_4.GearActiveText(v490) .. "\nFIRST READY " .. v490.first .. "s / COOLDOWN " .. v490.cd .. "s"
		end
		if v490.set then
			v499 = v499 .. "\n\n2-PIECE " .. string.upper(v490.set) .. " SET: " .. (v490.set == "night" and "+15% ATK / +3% LIFESTEAL" or "+8% HP / +5% SPECIAL")
		end
		if v490.eventOnly then
			v499 = v499 .. "\n\n" .. v_u_4.GearSource(v490)
		end
		v_u_5.Text(v497, v499, 0, 0, 748, 420, 16, v_u_6.silver).TextYAlignment = Enum.TextYAlignment.Top
		v_u_5.Button(v491, v_u_489.level < v_u_4.GearCap(v_u_489) and ("UPGRADE / " .. v_u_4.GearUpgradeCost(v_u_489) .. " GEMS" or "LEVEL CAP") or "LEVEL CAP", 25, 355, 325, 50, function()
			-- upvalues: (copy) p_u_487, (copy) p_u_488, (copy) v_u_489, (ref) v_u_4, (copy) v_u_492
			p_u_487:Request("UpgradeGear", {
				["uid"] = p_u_488,
				["level"] = v_u_489.level,
				["gems"] = v_u_4.GearUpgradeCost(v_u_489)
			}, v_u_492)
		end, v_u_6.green)
		v_u_5.Button(v491, "REFORGE / " .. v_u_4.ReforgeCost(v490) .. " ORE", 375, 355, 325, 50, function()
			-- upvalues: (copy) p_u_487, (copy) p_u_488, (copy) v_u_492
			p_u_487:Request("Reforge", {
				["uid"] = p_u_488
			}, v_u_492)
		end, v_u_6.purple)
		v_u_5.Button(v491, "SELL UNEQUIPPED", 725, 355, 325, 50, function()
			-- upvalues: (copy) p_u_487, (copy) p_u_488
			p_u_487:Request("SellGear", {
				["ids"] = { p_u_488 }
			}, function()
				-- upvalues: (ref) p_u_487
				p_u_487:Gear()
			end)
		end, v_u_6.red)
		local v500 = p_u_487.p.reforgePending
		if v500 then
			v_u_5.Text(v491, "NEW ROLL [" .. v_u_4.Grade(v500.q) .. "]  " .. v_u_5.Stats(v_u_4.GearValues({
				["stats"] = v500.stats,
				["def"] = v_u_489.def,
				["level"] = v_u_489.level
			})), 25, 425, 1020, 45, 15, v_u_6.cyan)
			v_u_5.Button(v491, "KEEP OLD", 25, 485, 495, 45, function()
				-- upvalues: (copy) p_u_487, (copy) v_u_492
				p_u_487:Request("ReforgeChoice", {
					["take"] = false
				}, v_u_492)
			end)
			v_u_5.Button(v491, "TAKE NEW", 555, 485, 495, 45, function()
				-- upvalues: (copy) p_u_487, (copy) v_u_492
				p_u_487:Request("ReforgeChoice", {
					["take"] = true
				}, v_u_492)
			end, v_u_6.cyan)
		end
	else
		p_u_487:Gear()
	end
end
function v_u_16.Smith(p_u_501) -- name: Smith
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_4
	local v502 = p_u_501.p
	local v503 = p_u_501:Modal("BLACKSMITH / CRAFTING")
	local v504 = v_u_5.Scroll(v503, 10, 55, 1080, 472, 850)
	v_u_5.Text(v504, "FRAGMENTS " .. v502.fragments .. "  /  ORE " .. v502.ore .. "  /  MYTHIC TOKENS " .. v502.mythicTokens, 15, 0, 1035, 35, 15, v_u_6.cyan)
	for v505, v_u_506 in ipairs(v_u_4.Gear) do
		local v507 = v_u_5.Panel
		local v508 = 15 + (v505 - 1) % 3 * 350
		local v509 = (v505 - 1) / 3
		local v510 = v507(v504, "Recipe", v508, math.floor(v509) * 136 + 50, 335, 125)
		v_u_5.Text(v510, v_u_506.name, 8, 5, 308, 28, 13)
		v_u_5.Text(v510, v_u_506.r <= 3 and ({ 15, 50, 150 })[v_u_506.r] .. " RIFT FRAGMENTS" or v_u_4.GearSource(v_u_506), 8, 38, 308, 25, 12, v_u_6.muted)
		if v_u_506.r > 3 then
			continue
		end
		v_u_5.Button(v510, "CRAFT", 8, 75, 303, 32, function()
			-- upvalues: (copy) p_u_501, (copy) v_u_506
			p_u_501:Request("CraftGear", {
				["def"] = v_u_506.id
			}, function()
				-- upvalues: (ref) p_u_501
				p_u_501:Smith()
			end)
		end, v_u_6.cyan)
	end
	v504.CanvasSize = UDim2.fromOffset(0, #v_u_4.MythicKeys(true) * 100 + 640)
	for v511, v_u_512 in ipairs(v_u_4.MythicKeys(true)) do
		local v513 = 620 + (v511 - 1) * 100
		v_u_5.Text(v504, v_u_4.Heroes[v_u_512].name .. " / MEDALS " .. (v502.medals[v_u_512] or 0), 15, v513, 1030, 25, 14, v_u_6.purple)
		v_u_5.Button(v504, "CRAFT MEDAL / " .. v_u_4.MedalCostText(), 15, v513 + 33, 505, 40, function()
			-- upvalues: (copy) p_u_501, (copy) v_u_512
			p_u_501:Smith("mythic", v_u_512)
		end)
		if v_u_4.Heroes[v_u_512].limited then
			continue
		end
		v_u_5.Button(v504, "CRAFT HUNTER / 10 MYTHIC TOKENS", 550, v513 + 33, 505, 40, function()
			-- upvalues: (copy) p_u_501, (copy) v_u_512
			p_u_501:Request("CraftHero", {
				["key"] = v_u_512
			}, function()
				-- upvalues: (ref) p_u_501
				p_u_501:Smith()
			end)
		end, v_u_6.cyan)
	end
end
function v_u_16.Crests(p_u_514, p515) -- name: Crests
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v_u_516 = p515 or p_u_514.p.bondFocus
	local v517 = p_u_514.p
	local v518 = v517.heroes[v_u_516]
	local v519 = p_u_514:Modal("CRESTS / " .. v_u_4.Heroes[v_u_516].name)
	v_u_5.Icon(v519, v_u_4.Assets.Glyphs, 5, 55, 100, 230)
	v_u_5.Text(v519, "EQUIPPED", 330, 80, 700, 30, 18, v_u_6.muted)
	local v520 = v_u_4.CrestById[v518.crest]
	v_u_5.Text(v519, v520 and (v520.name or "NO CREST") or "NO CREST", 330, 125, 700, 45, 26, v_u_6.purple)
	v_u_5.Text(v519, v520 and v_u_5.CrestStats(v520.stats) or "Roll a crest to gain permanent stat bonuses.", 330, 185, 700, 70, 17)
	v_u_5.Text(v519, "TOKENS " .. v517.crestTokens .. "   SECRET PITY " .. v517.crestPity .. " / 10,000", 20, 355, 1040, 35, 16, v_u_6.cyan)
	v_u_5.Text(v519, "ODDS: RARE 88.899% / EPIC 10% / LEGENDARY 1% / MYTHIC 0.1% / SECRET 0.001%", 20, 305, 1040, 30, 11, v_u_6.muted)
	local v521 = v517.crestPending
	if v521 then
		local v522 = v_u_4.CrestById[v521.id]
		v_u_5.Text(v519, "NEW: " .. v522.name .. "   " .. v_u_5.CrestStats(v522.stats), 20, 405, 1040, 50, 16, v_u_6.purple)
		v_u_5.Button(v519, "KEEP OLD", 20, 480, 505, 45, function()
			-- upvalues: (copy) p_u_514, (ref) v_u_516
			p_u_514:Request("CrestChoice", {
				["take"] = false
			}, function()
				-- upvalues: (ref) p_u_514, (ref) v_u_516
				p_u_514:Crests(v_u_516)
			end)
		end)
		v_u_5.Button(v519, "TAKE NEW", 550, 480, 505, 45, function()
			-- upvalues: (copy) p_u_514, (ref) v_u_516
			p_u_514:Request("CrestChoice", {
				["take"] = true
			}, function()
				-- upvalues: (ref) p_u_514, (ref) v_u_516
				p_u_514:Crests(v_u_516)
			end)
		end, v_u_6.cyan)
	else
		v_u_5.Button(v519, "ROLL CREST / 1 TOKEN", 20, 480, 1035, 45, function()
			-- upvalues: (copy) p_u_514, (ref) v_u_516
			p_u_514:Request("CrestRoll", {
				["key"] = v_u_516
			}, function()
				-- upvalues: (ref) p_u_514, (ref) v_u_516
				p_u_514:Crests(v_u_516)
			end)
		end, v_u_6.purple)
	end
end
function v_u_16.Pets(p_u_523) -- name: Pets
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_4
	local v524 = p_u_523.p
	local v525 = p_u_523:Modal("PETS / HATCHERY")
	v_u_5.Text(v525, "EGGS " .. v524.egg .. "  /  BEAST EGGS " .. v524.beastEgg .. "   |   ONE EQUIPPED PET BUFFS ALL FOUR HUNTERS", 20, 50, 1040, 30, 13, v_u_6.muted)
	v_u_5.Button(v525, "HATCH EGG x1", 20, 90, 500, 42, function()
		-- upvalues: (copy) p_u_523
		p_u_523:Request("Hatch", {
			["count"] = 1
		}, function()
			-- upvalues: (ref) p_u_523
			p_u_523:Pets()
		end)
	end, v_u_6.cyan)
	v_u_5.Button(v525, "HATCH BEAST x1", 550, 90, 500, 42, function()
		-- upvalues: (copy) p_u_523
		p_u_523:Request("Hatch", {
			["count"] = 1,
			["kind"] = "beast"
		}, function()
			-- upvalues: (ref) p_u_523
			p_u_523:Pets()
		end)
	end, v_u_6.purple)
	v_u_5.Text(v525, "EGG ODDS: WISP 66.5% / DRAKE 22% / FOX 11% / PHOENIX 0.5%   |   BEAST: DUSK FOX 99.5% / TEMPEST CRANE 0.5%", 20, 145, 1040, 28, 10, v_u_6.muted)
	local v526 = {}
	for v527 in pairs(v524.pets) do
		table.insert(v526, v527)
	end
	table.sort(v526)
	local v528 = v_u_5.Scroll
	local v529 = #v526 / 2
	local v530 = math.ceil(v529) * 120
	local v531 = v528(v525, 15, 185, 1070, 342, (math.max(340, v530)))
	for v532, v_u_533 in ipairs(v526) do
		local v534 = v524.pets[v_u_533]
		local v535 = v_u_4.PetDef(v534)
		local v536 = v_u_5.Panel
		local v537 = 8 + (v532 - 1) % 2 * 525
		local v538 = (v532 - 1) / 2
		local v539 = v536(v531, "Pet", v537, math.floor(v538) * 120, 510, 110)
		v_u_5.PetForms.Apply(v_u_5.Icon(v539, v_u_4.Assets.Pets, 11 + v535.r, 0, 0, 82), v535, v534.shiny)
		v_u_5.Text(v539, (v534.shiny and "SHINY " or "") .. v535.name, 90, 4, 400, 27, 14, v_u_6.cyan)
		v_u_5.Text(v539, "STARS " .. v534.stars .. "   " .. string.upper(v535.stat) .. " +" .. string.format("%.1f%%", v534.value * 100), 90, 32, 400, 25, 12, v_u_6.muted)
		v_u_5.Button(v539, v524.petId == v_u_533 and "EQUIPPED" or "EQUIP", 90, 65, 190, 30, function()
			-- upvalues: (copy) p_u_523, (copy) v_u_533
			p_u_523:Request("PetEquip", {
				["uid"] = v_u_533
			}, function()
				-- upvalues: (ref) p_u_523
				p_u_523:Pets()
			end)
		end, v_u_6.green)
		v_u_5.Button(v539, "FUSE", 292, 65, 190, 30, function()
			-- upvalues: (copy) p_u_523, (copy) v_u_533
			p_u_523:PetFusion(v_u_533)
		end, v_u_6.purple)
	end
end
function v_u_16.Kitchen(p_u_540) -- name: Kitchen
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_4
	local v541 = p_u_540.p
	local v542 = p_u_540:Modal("KITCHEN / BATTLE FOOD")
	v_u_5.Text(v542, "INGREDIENTS " .. v541.ingredients .. "   |   FOOD LASTS 1 HOUR. SAME FOOD STACKS UP TO 5 HOURS.", 20, 55, 1040, 35, 14, v_u_6.muted)
	for v543, v_u_544 in ipairs(v_u_4.Recipes) do
		local v545 = v_u_5.Panel(v542, "Recipe", 20, 110 + (v543 - 1) * 130, 1035, 115)
		v_u_5.Text(v545, v_u_544.name .. " / " .. v_u_544.text, 15, 9, 620, 32, 18, v_u_6.cyan)
		v_u_5.Text(v545, v_u_544.cost .. " INGREDIENTS  /  OWNED " .. (v541.foods[v_u_544.id] or 0), 15, 52, 620, 28, 13, v_u_6.muted)
		v_u_5.Button(v545, "COOK", 660, 12, 165, 35, function()
			-- upvalues: (copy) p_u_540, (copy) v_u_544
			p_u_540:Request("Cook", {
				["id"] = nil,
				["count"] = 1,
				["id"] = v_u_544.id
			}, function()
				-- upvalues: (ref) p_u_540
				p_u_540:Kitchen()
			end)
		end, v_u_6.green)
		v_u_5.Button(v545, "EAT", 840, 12, 165, 35, function()
			-- upvalues: (copy) p_u_540, (copy) v_u_544
			p_u_540:Request("Food", {
				["id"] = v_u_544.id
			}, function()
				-- upvalues: (ref) p_u_540
				p_u_540:Kitchen()
			end)
		end, v_u_6.cyan)
	end
end
function v_u_16.Rewards(p_u_546) -- name: Rewards
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_4
	local v547 = p_u_546.p
	local v548 = p_u_546:Modal("REWARDS / DAILY MISSIONS")
	v_u_5.Button(v548, "CLAIM DAILY / DAY " .. v547.dailyStreak % 5 + 1, 20, 55, 500, 40, function()
		-- upvalues: (copy) p_u_546
		p_u_546:Request("Daily", {}, function()
			-- upvalues: (ref) p_u_546
			p_u_546:Rewards()
		end)
	end, v_u_6.cyan)
	v_u_5.Button(v548, "CLAIM OFFLINE LOOT", 550, 55, 500, 40, function()
		-- upvalues: (copy) p_u_546
		p_u_546:Request("Offline", {}, function()
			-- upvalues: (ref) p_u_546
			p_u_546:Rewards()
		end)
	end, v_u_6.purple)
	for v549, v_u_550 in ipairs(v_u_4.Missions) do
		local v551 = 115 + (v549 - 1) * 51
		v_u_5.Text(v548, v_u_550.name .. "   " .. (v547.mission[v_u_550.id] or 0) .. " / " .. v_u_550.need, 25, v551, 730, 35, 15)
		v_u_5.Button(v548, v547.missionClaims[v_u_550.id] and "CLAIMED" or "CLAIM " .. v_u_550.reward, 800, v551, 250, 35, function()
			-- upvalues: (copy) p_u_546, (copy) v_u_550
			p_u_546:Request("Mission", {
				["id"] = v_u_550.id
			}, function()
				-- upvalues: (ref) p_u_546
				p_u_546:Rewards()
			end)
		end, v547.missionClaims[v_u_550.id] and v_u_6.line or v_u_6.green)
	end
	for v552, v_u_553 in ipairs({ 4, 6, 9 }) do
		v_u_5.Button(v548, "COLLECT " .. v_u_553 .. " HUNTERS", 20 + (v552 - 1) * 354, 382, 335, 38, function()
			-- upvalues: (copy) p_u_546, (copy) v_u_553
			p_u_546:Request("Collection", {
				["goal"] = v_u_553
			}, function()
				-- upvalues: (ref) p_u_546
				p_u_546:Rewards()
			end)
		end)
	end
	local v_u_554 = v_u_5.Input(v548, "ENTER CODE", 20, 450, 710, 47)
	v_u_5.Button(v548, "REDEEM", 755, 450, 295, 47, function()
		-- upvalues: (copy) p_u_546, (copy) v_u_554
		p_u_546:Request("Code", {
			["code"] = v_u_554.Text
		}, function()
			-- upvalues: (ref) p_u_546
			p_u_546:Rewards()
		end)
	end, v_u_6.cyan)
	v_u_5.Text(v548, "STARTER CODE: FIRSTGATE", 25, 505, 1020, 22, 12, v_u_6.muted)
end
function v_u_16.Settings(p_u_555) -- name: Settings
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v556 = p_u_555:Modal("SETTINGS / AUDIO & DISPLAY")
	for v557, v558 in ipairs({
		{ "auto", "AUTO BATTLE" },
		{ "fx", "BATTLE EFFECTS" },
		{ "nums", "DAMAGE NUMBERS" },
		{ "shake", "CAMERA SHAKE" },
		{ "flash", "IMPACT FLASH" },
		{ "cutin", "SPECIAL BANNERS" },
		{ "sfx", "SOUND EFFECTS" },
		{ "music", "BACKGROUND MUSIC" },
		{ "ambience", "AMBIENCE" }
	}) do
		local v_u_559 = v558[1]
		local v560 = v558[2]
		local v561 = 25 + (v557 - 1) % 2 * 535
		local v562 = (v557 - 1) / 2
		local v563 = math.floor(v562) * 47 + 65
		v_u_5.Text(v556, v560, v561, v563, 340, 35, 16, v_u_6.muted)
		v_u_5.Button(v556, p_u_555.p.settings[v_u_559] and "ON" or "OFF", v561 + 355, v563, 145, 35, function()
			-- upvalues: (copy) p_u_555, (copy) v_u_559
			p_u_555:Request("Setting", {
				["key"] = v_u_559,
				["value"] = not p_u_555.p.settings[v_u_559]
			}, function()
				-- upvalues: (ref) p_u_555
				p_u_555:Settings()
			end)
		end, p_u_555.p.settings[v_u_559] and v_u_6.green or v_u_6.line, "Toggle_" .. v_u_559)
	end
	for v564, v565 in ipairs({
		{ "musicVolume", "MUSIC" },
		{ "sfxVolume", "SFX" },
		{ "ambienceVolume", "AMBIENCE" }
	}) do
		local v_u_566 = v565[1]
		local v567 = v565[2]
		local v568 = 320 + (v564 - 1) * 51
		local v_u_569 = p_u_555.p.settings[v_u_566]
		v_u_5.Text(v556, v567 .. " VOLUME", 25, v568, 440, 38, 17, v_u_6.cyan)
		v_u_5.Text(v556, v_u_569 .. " / 10", 640, v568, 150, 38, 18, v_u_6.silver, Enum.TextXAlignment.Center)
		v_u_5.Button(v556, "-", 555, v568, 65, 38, function()
			-- upvalues: (copy) p_u_555, (copy) v_u_566, (copy) v_u_569
			local v570 = p_u_555
			local v571 = {
				["key"] = v_u_566
			}
			local v572 = v_u_569 - 1
			v571.value = math.max(0, v572)
			v570:Request("Setting", v571, function()
				-- upvalues: (ref) p_u_555
				p_u_555:Settings()
			end)
		end, v_u_6.line, "VolumeDown_" .. v_u_566)
		v_u_5.Button(v556, "+", 810, v568, 65, 38, function()
			-- upvalues: (copy) p_u_555, (copy) v_u_566, (copy) v_u_569
			local v573 = p_u_555
			local v574 = {
				["key"] = v_u_566
			}
			local v575 = v_u_569 + 1
			v574.value = math.min(10, v575)
			v573:Request("Setting", v574, function()
				-- upvalues: (ref) p_u_555
				p_u_555:Settings()
			end)
		end, v_u_6.cyan, "VolumeUp_" .. v_u_566)
	end
	v_u_5.Text(v556, "SPEED 1x / 2x. MUSIC KEEPS ITS ORIGINAL TEMPO. BASIC ATTACKS ALWAYS RUN.", 25, 488, 1020, 40, 13, v_u_6.muted)
end
function v_u_16.More(p_u_576) -- name: More
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v577 = p_u_576:Modal("HUNTER HQ")
	for v578, v579 in ipairs({
		{ "DAILY / MISSIONS", function()
				-- upvalues: (copy) p_u_576
				p_u_576:Rewards()
			end },
		{ "CRESTS", function()
				-- upvalues: (copy) p_u_576
				p_u_576:Crests()
			end },
		{ "BLACKSMITH", function()
				-- upvalues: (copy) p_u_576
				p_u_576:Smith()
			end },
		{ "KITCHEN", function()
				-- upvalues: (copy) p_u_576
				p_u_576:Kitchen()
			end },
		{ "BONDS", function()
				-- upvalues: (copy) p_u_576
				p_u_576:Bonds()
			end },
		{ "SETTINGS", function()
				-- upvalues: (copy) p_u_576
				p_u_576:Settings()
			end }
	}) do
		local v580 = v_u_5.Button
		local v581 = v579[1]
		local v582 = 20 + (v578 - 1) % 2 * 530
		local v583 = (v578 - 1) / 2
		v580(v577, v581, v582, math.floor(v583) * 140 + 95, 510, 110, v579[2], v578 % 2 == 0 and v_u_6.purple or v_u_6.cyan)
	end
end
function v_u_16.Bonds(p_u_584) -- name: Bonds
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	local v585 = p_u_584:Modal("BONDS / FOCUS HUNTER")
	local v586 = v_u_5.Scroll(v585, 15, 60, 1060, 460, 630)
	local v587 = 0
	for _, v_u_588 in ipairs(v_u_4.HeroOrder) do
		local v589 = p_u_584.p.heroes[v_u_588]
		if not v589 then
			continue
		end
		local v590 = v587 * 110
		v587 = v587 + 1
		v_u_5.Portrait(v586, v_u_588, 10, v590, 95, v589.awake)
		v_u_5.Text(v586, v_u_4.Heroes[v_u_588].name .. " / BOND LV " .. v589.bond .. " / XP " .. v589.bondXp .. " / " .. v589.bond * 30, 120, v590 + 5, 900, 30, 16, v_u_6.cyan)
		v_u_5.Button(v586, p_u_584.p.bondFocus == v_u_588 and "FOCUSED" or "SET FOCUS", 120, v590 + 50, 430, 35, function()
			-- upvalues: (copy) p_u_584, (copy) v_u_588
			p_u_584:Request("BondFocus", {
				["key"] = v_u_588
			}, function()
				-- upvalues: (ref) p_u_584
				p_u_584:Bonds()
			end)
		end, v_u_6.green)
		v_u_5.Button(v586, "EQUIP TITLE / BOND 5", 575, v590 + 50, 430, 35, function()
			-- upvalues: (copy) p_u_584, (copy) v_u_588
			p_u_584:Request("BondTitle", {
				["key"] = v_u_588
			}, function()
				-- upvalues: (ref) p_u_584
				p_u_584:Bonds()
			end)
		end, v_u_6.purple)
	end
end
function v_u_16.Modes(p_u_591) -- name: Modes
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	local v592 = p_u_591:Modal("UPDATE 1 / SELECT A MODE")
	local v593 = v_u_5.Scroll(v592, 8, 55, 1080, 475, 1068)
	local function v_u_595(p594) -- name: play
		-- upvalues: (copy) p_u_591
		if p594.id == "story" then
			p_u_591:Story(1, 1)
			return
		elseif p594.id == "raid" then
			p_u_591:Raid()
			return
		elseif p594.id == "element" then
			p_u_591:Element()
			return
		elseif p594.id == "guild" then
			p_u_591:Guild()
			return
		elseif p594.id == "duel" then
			p_u_591:Duels()
		else
			p_u_591:StartBattle({
				["mode"] = p594.id
			})
		end
	end
	for v596, v_u_597 in ipairs(v_u_4.Modes) do
		local v598 = v596 <= 4
		local v599 = v598 and v596 - 1 or v596 - 5
		local v600 = v598 and 520 or 335
		local v601 = v598 and 215 or 182
		local v602 = 12 + v599 % (v598 and 2 or 3) * (v598 and 535 or 354)
		local v603, v604
		if v598 then
			local v605 = v599 / 2
			v603 = math.floor(v605) * 230 + 8
			if not v603 then
				v604 = v599 / 3
				v603 = math.floor(v604) * 188 + 497
			end
		else
			v604 = v599 / 3
			v603 = math.floor(v604) * 188 + 497
		end
		local v606 = ({
			["infinite"] = v_u_6.gold,
			["story"] = v_u_6.green,
			["raid"] = v_u_6.purple,
			["rush"] = v_u_6.orange
		})[v_u_597.id] or v_u_6.blue
		local v607 = v_u_5.Panel(v593, "Mode_" .. v_u_597.id, v602, v603, v600, v601, v606)
		local v608 = Instance.new("ImageLabel")
		v608.Name = "ModePreview"
		v608.BackgroundTransparency = 1
		v608.Image = v_u_4.Assets[v_u_4.SceneAssets[v_u_597.id] or "Background"]
		v608.ScaleType = Enum.ScaleType.Crop
		v608.ResampleMode = Enum.ResamplerMode.Pixelated
		v608.Position = UDim2.fromOffset(0, 2)
		v608.Size = UDim2.new(1, 0, 0, v598 and 92 or 60)
		v608.ZIndex = v607.ZIndex + 1
		v608.Parent = v607
		v_u_5.Text(v608, v_u_597.id == "arena" and "ARENA TRAINING" or v_u_597.name, 8, 0, v600 - 28, v598 and 80 or 52, v598 and 25 or 19, v_u_6.silver, Enum.TextXAlignment.Center)
		local v609 = v_u_597.id == "arena" and "Practice against an AI rival squad. No entry fee." or v_u_597.desc
		v_u_5.Text(v607, v609, 12, v598 and 97 or 64, v600 - 36, v598 and 51 or 48, 12, v_u_6.muted)
		v_u_5.Button(v607, "PLAY", 12, v601 - 56, v600 - 36, 36, function()
			-- upvalues: (copy) v_u_595, (copy) v_u_597
			v_u_595(v_u_597)
		end, v606, "Play_" .. v_u_597.id)
	end
	v_u_5.Text(v593, "MORE ACTIVITIES", 20, 465, 1030, 28, 18, v_u_6.cyan)
end
function v_u_16.Guild(p_u_610) -- name: Guild
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v611 = p_u_610.p
	local v612 = p_u_610.social or {}
	local v613 = p_u_610:Modal("GUILDS / DAILY GUARDIAN")
	local function v_u_614() -- name: again
		-- upvalues: (copy) p_u_610
		p_u_610:Guild()
	end
	if v611.guildId == "" then
		v_u_5.Button(v613, "CREATE GUILD / FREE", 25, 65, 1020, 55, function()
			-- upvalues: (copy) p_u_610, (copy) v_u_614
			p_u_610:Request("GuildCreate", {}, v_u_614)
		end, v_u_6.cyan)
		v_u_5.Text(v613, "GUILDS WITH MEMBERS IN THIS SERVER", 25, 145, 1020, 35, 17, v_u_6.muted)
		local v615 = v612.guilds or {}
		local v616 = v_u_5.Scroll
		local v617 = #v615 * 65
		local v618 = v616(v613, 20, 195, 1040, 300, (math.max(290, v617)))
		if #v615 == 0 then
			v_u_5.Text(v618, "No guilds here yet. Create one to start your daily guardian.", 10, 30, 1000, 75, 19, v_u_6.muted, Enum.TextXAlignment.Center)
		end
		for v619, v_u_620 in ipairs(v615) do
			v_u_5.Text(v618, v_u_620.name, 10, (v619 - 1) * 65, 700, 45, 18, v_u_6.cyan)
			v_u_5.Button(v618, "JOIN", 760, (v619 - 1) * 65, 250, 42, function()
				-- upvalues: (copy) p_u_610, (copy) v_u_620, (copy) v_u_614
				p_u_610:Request("GuildJoin", {
					["id"] = v_u_620.id
				}, v_u_614)
			end, v_u_6.green)
		end
	else
		local v621 = v612.guild
		local v622 = 0
		if v621 then
			for _ in pairs(v621.members) do
				v622 = v622 + 1
			end
		end
		v_u_5.Text(v613, "HUNTERS #" .. v611.guildId, 25, 65, 1000, 50, 25, v_u_6.cyan)
		v_u_5.Text(v613, "LEVEL " .. (v621 and (v621.level or 1) or 1) .. " / MEMBERS " .. v622 .. " / 20\nTODAY\'S TEAM CONTRIBUTION: " .. v_u_5.Number(v621 and v621.damage or 0) .. " DAMAGE\nYOUR ATTEMPTS: " .. v611.guildAttempts .. " / 3", 25, 135, 1000, 120, 19)
		v_u_5.Button(v613, "FIGHT GUILD GUARDIAN", 25, 300, 1020, 65, function()
			-- upvalues: (copy) p_u_610
			p_u_610:StartBattle({
				["mode"] = "guild"
			})
		end, v_u_6.purple)
		v_u_5.Button(v613, "REFRESH", 25, 430, 490, 50, function()
			-- upvalues: (copy) p_u_610, (copy) v_u_614
			p_u_610:Request("GuildRefresh", {}, v_u_614)
		end, v_u_6.cyan)
		v_u_5.Button(v613, "LEAVE GUILD", 555, 430, 490, 50, function()
			-- upvalues: (copy) p_u_610, (copy) v_u_614
			p_u_610:Request("GuildLeave", {}, v_u_614)
		end, v_u_6.red)
	end
end
function v_u_16.Duels(p_u_623) -- name: Duels
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_14, (copy) v_u_5, (copy) v_u_4
	local v624 = require(v_u_3.MenuKit)
	local v625 = Enum.TextXAlignment.Center
	local v626 = p_u_623.social or {}
	local v_u_627 = v626.incoming
	local v628
	if v_u_627 then
		v628 = v_u_627.expires > os.time()
	else
		v628 = v_u_627
	end
	local v629 = v626.players or {}
	local v630 = v624.Page(p_u_623, "DUELS", 912, 492, function()
		-- upvalues: (copy) p_u_623
		p_u_623:Modes()
	end)
	p_u_623.modalPage = "duels"
	local function v_u_631() -- name: refresh
		-- upvalues: (copy) p_u_623
		if p_u_623.modalPage == "duels" then
			p_u_623:Duels()
		end
	end
	if v628 then
		local v_u_632 = v624.Frame(v630, "DuelInvitation", 28, 47, 856, 110)
		v624.Text(v_u_632, "Challenger", v_u_627.name, 0, 0, 420, 41, 25, v_u_6.gold)
		local v_u_633 = v624.Text(v_u_632, "Expires", "", 430, 0, 426, 41, 23, v_u_6.cyan, Enum.TextXAlignment.Right)
		v624.Button(v_u_632, "AcceptDuel", "ACCEPT", 0, 47, 420, 61, function()
			-- upvalues: (copy) p_u_623
			p_u_623:Request("DuelAccept", {}, function()
				-- upvalues: (ref) p_u_623
				if p_u_623.modalPage == "duels" then
					p_u_623:Close()
				end
			end)
		end, v_u_6.green, 22)
		v_u_14.Bind(p_u_623, v_u_632:FindFirstChild("AcceptDuel"), "duelInvite", 22, -13, 9)
		v624.Button(v_u_632, "DeclineDuel", "DECLINE", 436, 47, 420, 61, function()
			-- upvalues: (copy) p_u_623, (copy) v_u_631
			p_u_623:Request("DuelDecline", {}, v_u_631)
		end, v_u_6.red, 22)
		task.spawn(function()
			-- upvalues: (copy) v_u_632, (copy) p_u_623, (copy) v_u_627, (copy) v_u_633
			while v_u_632.Parent and (p_u_623.overlay and v_u_632:IsDescendantOf(p_u_623.overlay)) do
				local v634 = v_u_627.expires - os.time()
				if v634 <= 0 then
					if p_u_623.modalPage == "duels" then
						p_u_623:Duels()
						return
					end
					break
				end
				v_u_633.Text = "DUEL INVITE / " .. v634 .. "s"
				task.wait(0.5)
			end
		end)
	else
		v624.Text(v630, "Rules", "Auto battle  /  No entry fee  /  No items lost", 24, 50, 864, 48, 21, v_u_6.cyan, v625)
	end
	local v635 = v628 and 170 or 109
	if #v629 == 0 then
		local v636 = v_u_5.Frame(v630, "EmptyDuels", 26, v635, 860, 461 - v635, v_u_6.bg)
		local v637 = v628 and 95 or 130
		v624.EnterArt(v_u_5.Icon(v636, v_u_4.Assets.Icons, 0, 430 - v637 / 2, 13, v637), 0, 9)
		v624.Text(v636, "Solo", "NO OPPONENTS HERE", 10, v637 + 22, 840, 41, 27, v_u_6.gold, v625)
		v624.Text(v636, "Tip", "Play against an AI team in Arena Training.", 25, v637 + 70, 810, 43, 21, v_u_6.silver, v625)
		v624.Button(v636, "DuelTraining", "ARENA TRAINING", 175, 371 - v635, 510, 69, function()
			-- upvalues: (copy) p_u_623
			p_u_623:StartBattle({
				["mode"] = "arena"
			})
		end, v_u_6.green, 23)
	else
		local v638 = v_u_5.Scroll
		local v639 = 465 - v635
		local v640 = 465 - v635
		local v641 = #v629 * 101
		local v642 = v638(v630, 24, v635, 864, v639, (math.max(v640, v641)))
		for v643, v_u_644 in ipairs(v629) do
			local v645 = v_u_5.Frame(v642, "Rival_" .. v_u_644.id, 3, (v643 - 1) * 101, 844, 94, v_u_6.bg)
			local v646 = v_u_644.team
			if v646 then
				v646 = v_u_644.team[1]
			end
			if v646 and v_u_4.Heroes[v646] then
				local v647 = v_u_5.Portrait
				local v648 = 8
				local v649 = 7
				local v650 = 80
				local v651
				if v_u_644.heroes and v_u_644.heroes[v646] then
					v651 = v_u_644.heroes[v646].awake or false
				else
					v651 = false
				end
				v647(v645, v646, v648, v649, v650, v651)
			else
				v_u_5.Icon(v645, v_u_4.Assets.Icons, 1, 8, 7, 80)
			end
			v624.Text(v645, "Name", v_u_644.name, 106, 6, 426, 42, 23, v_u_6.silver)
			v624.Text(v645, "Level", "LV " .. (v_u_644.level or 1), 106, 52, 138, 31, 19, v_u_6.gold)
			v_u_5.Icon(v645, v_u_4.Assets.Glyphs, 4, 258, 50, 33)
			v624.Text(v645, "Power", v_u_5.Number(v_u_644.power or 0), 306, 52, 245, 31, 20, v_u_6.cyan)
			local v_u_652
			if v628 then
				v_u_652 = v_u_627.userId == v_u_644.id
			else
				v_u_652 = v628
			end
			v624.Button(v645, "Challenge_" .. v_u_644.id, v_u_652 and "DUEL INVITE" or (v_u_644.busy and "IN DUEL" or "CHALLENGE"), 556, 14, 272, 66, function()
				-- upvalues: (copy) v_u_644, (copy) v_u_652, (copy) p_u_623, (copy) v_u_631
				if not (v_u_644.busy or v_u_652) then
					p_u_623:Request("DuelRequest", {
						["userId"] = v_u_644.id
					}, v_u_631)
				end
			end, (v_u_644.busy or v_u_652) and v_u_6.line or v_u_6.blue, 21).Interactable = not (v_u_644.busy or v_u_652)
		end
	end
end
function v_u_16.StartBattle(p_u_653, p654, p655) -- name: StartBattle
	-- upvalues: (copy) v_u_7, (copy) v_u_4
	v_u_7.Prepare(v_u_4.BossView(p_u_653.p, p654.mode, v_u_4.BossTarget(p654)), p654)
	p_u_653:Request("Start", p654, function()
		-- upvalues: (copy) p_u_653
		p_u_653:Close()
		p_u_653.shownResult = nil
		p_u_653.shownChoice = nil
	end, p655)
end
function v_u_16.Story(p_u_656, p_u_657, p_u_658) -- name: Story
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v659 = p_u_656:Modal("STORY / " .. v_u_4.Chapters[p_u_658])
	for v_u_660, v661 in ipairs(v_u_4.Difficulties) do
		v_u_5.Button(v659, v661.name, 20 + (v_u_660 - 1) * 265, 56, 250, 36, function()
			-- upvalues: (copy) p_u_656, (copy) v_u_660, (copy) p_u_658
			p_u_656:Story(v_u_660, p_u_658)
		end, p_u_657 == v_u_660 and v_u_6.cyan or v_u_6.line)
	end
	v_u_5.Button(v659, "< CHAPTER", 20, 105, 300, 36, function()
		-- upvalues: (copy) p_u_656, (copy) p_u_657, (copy) p_u_658
		local v662 = p_u_656
		local v663 = p_u_657
		local v664 = p_u_658 - 1
		v662:Story(v663, (math.max(1, v664)))
	end)
	v_u_5.Text(v659, "CHAPTER " .. p_u_658 .. " / " .. #v_u_4.Chapters, 340, 105, 370, 32, 17, v_u_6.cyan, Enum.TextXAlignment.Center)
	v_u_5.Button(v659, "CHAPTER >", 740, 105, 310, 36, function()
		-- upvalues: (copy) p_u_656, (copy) p_u_657, (ref) v_u_4, (copy) p_u_658
		local v665 = p_u_656
		local v666 = p_u_657
		local v667 = #v_u_4.Chapters
		local v668 = p_u_658 + 1
		v665:Story(v666, (math.min(v667, v668)))
	end)
	for v669 = 1, 5 do
		local v_u_670 = (p_u_658 - 1) * 5 + v669
		local v671 = p_u_656.p.story[p_u_657 .. ":" .. v_u_670] or 0
		local v672 = v_u_670 == 1 and true or p_u_656.p.story[p_u_657 .. ":" .. v_u_670 - 1]
		local v673 = v_u_5.Panel(v659, "Stage", (v669 - 1) * 212 + 20, 190, 198, 250, v672 and v_u_6.cyan or v_u_6.line)
		v_u_5.Icon(v673, v_u_4.Assets.Icons, 7, 24, 15, 135)
		v_u_5.Text(v673, p_u_658 .. "-" .. v669, 10, 155, 166, 25, 21, v_u_6.cyan, Enum.TextXAlignment.Center)
		v_u_5.Button(v673, v672 and "PLAY / " .. v671 .. " STARS" or "LOCKED", 8, 196, 170, 36, function()
			-- upvalues: (copy) p_u_656, (copy) v_u_670, (copy) p_u_657
			p_u_656:StartBattle({
				["mode"] = "story",
				["stage"] = nil,
				["diff"] = nil,
				["stage"] = v_u_670,
				["diff"] = p_u_657
			})
		end)
	end
	v_u_5.Text(v659, "Clear stages in order. Keep all four hunters alive for 3 stars.", 25, 480, 1020, 40, 15, v_u_6.muted)
end
function v_u_16.Raid(p_u_674) -- name: Raid
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	local v675 = p_u_674:Modal("RAIDS / AWAKENING MEDALS")
	for v676, v_u_677 in ipairs({ "shadow", "regressor" }) do
		v_u_5.Portrait(v675, v_u_677, 70 + (v676 - 1) * 530, 80, 240, false)
		v_u_5.Text(v675, v_u_4.Heroes[v_u_677].name, 20 + (v676 - 1) * 530, 335, 500, 30, 19, v_u_6.purple, Enum.TextXAlignment.Center)
		for v_u_678 = 1, 4 do
			local v679 = v_u_5.Button
			local v680 = v_u_4.Difficulties[v_u_678].name
			local v681 = 25 + (v676 - 1) * 530 + (v_u_678 - 1) % 2 * 250
			local v682 = (v_u_678 - 1) / 2
			v679(v675, v680, v681, math.floor(v682) * 65 + 390, 235, 48, function()
				-- upvalues: (copy) p_u_674, (copy) v_u_677, (copy) v_u_678
				p_u_674:StartBattle({
					["mode"] = "raid",
					["raidHero"] = nil,
					["diff"] = nil,
					["raidHero"] = v_u_677,
					["diff"] = v_u_678
				})
			end, v_u_6.cyan)
		end
	end
end
function v_u_16.Element(p_u_683) -- name: Element
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_4, (copy) v_u_3
	local v684 = p_u_683:Modal("ELEMENTAL RUSH")
	v_u_5.Text(v684, "BRING 1-4 COUNTER-ELEMENT HUNTERS / 1 KEY PER FIGHT", 25, 60, 1020, 55, 15, v_u_6.muted)
	for v685, v_u_686 in ipairs(v_u_4.Elements) do
		v_u_5.Button(v684, string.upper(v_u_686) .. " / BRING " .. string.upper(v_u_4.Counter(v_u_686)) .. " / KEYS " .. (p_u_683.p.elementKeys or 0), 25, 145 + (v685 - 1) * 71, 1020, 52, function()
			-- upvalues: (ref) v_u_3, (copy) p_u_683, (copy) v_u_686
			require(v_u_3.ElementRepeatUI).start(p_u_683, v_u_686)
		end, v_u_6.cyan)
	end
end
local function v_u_691(p_u_687, p688, p689) -- name: autoResult
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_189
	if p_u_687.previewState then
		return
	else
		p_u_687.resultOverlay = p_u_687.overlay
		local v_u_690 = p_u_687:QueueAdvance()
		if v_u_690 and not v_u_690.finished then
			v_u_690.button = require(v_u_3.MenuKit).Button(p688, "StopAutoAdvance", "AUTO", p689 and 467 or 565, 51, p689 and 454 or 473, 53, function()
				-- upvalues: (copy) p_u_687, (copy) v_u_690
				if p_u_687.autoAdvance == v_u_690 and not (v_u_690.finished or p_u_687.busy) then
					v_u_690.finished = true
					if v_u_690.mode == "story" then
						p_u_687:Request("Setting", {
							["key"] = "storyAuto",
							["value"] = "off"
						})
					else
						p_u_687:Request("Setting", {
							["key"] = "auto",
							["value"] = false
						})
					end
				else
					return
				end
			end, v_u_6.red, 19)
			v_u_690.control = p688:FindFirstChild("StopAutoAdvance")
			v_u_189(v_u_690)
		end
	end
end
function v_u_16.BattleResult(p_u_692) -- name: BattleResult
	-- upvalues: (copy) v_u_11, (copy) v_u_3, (copy) v_u_691, (copy) v_u_4, (copy) v_u_6, (copy) v_u_5
	local v693 = p_u_692.result
	if v693 then
		p_u_692.audio:Play(v693.win and "reward" or "error")
		if v693.mode == "ny_last_hour" then
			return v_u_11.Result(p_u_692, v693)
		elseif v693.mode == "story" then
			local v_u_694 = require(v_u_3.MenuKit)
			local v695 = v_u_694.Page(p_u_692, v693.win and "VICTORY" or "DEFEATED", 1070, 542)
			p_u_692.modalPage = "story_result"
			v_u_691(p_u_692, v695)
			if v693.mode == "story" then
				local v_u_696 = p_u_692.b.stage
				local v_u_697 = p_u_692.b.diff
				local v698 = Enum.TextXAlignment.Center
				local v699 = require(v_u_3.MenuKit).Text
				local v700 = v_u_4.StoryCode(v_u_696)
				local v701 = v_u_4.Difficulties[v_u_697].name
				local v702 = v_u_4.Chapters
				local v703 = v_u_696 / 5
				v699(v695, "Stage", "STAGE " .. v700 .. " / " .. v701 .. " / " .. v702[math.ceil(v703)], 23, 48, p_u_692.autoAdvance and not p_u_692.autoAdvance.finished and 520 or 1024, 61, 22, v_u_6.silver, v698)
				local v704 = v693.reward or {}
				if v693.win then
					local v705 = require(v_u_3.StarCrops)[(v_u_4.StarStyle[3] or 0) + 1]
					for v706 = 1, 3 do
						local v_u_707 = v_u_5.Icon(v695, v_u_4.Assets.Stars, 0, (v706 - 1) * 70 + 433, 125, 62)
						v_u_707.Name = "StoryResultStar" .. v706
						v_u_707.ImageRectOffset = Vector2.new(v705.x, v705.y)
						v_u_707.ImageRectSize = Vector2.new(v705.s, v705.s)
						if v706 <= (v704.stars or 0) then
							v_u_707.Visible = false
							task.delay((v706 - 1) * 0.085, function()
								-- upvalues: (copy) v_u_707, (copy) v_u_694
								if v_u_707.Parent then
									v_u_707.Visible = true
									v_u_694.EnterArt(v_u_707, 0, 10)
								end
							end)
						else
							v_u_707.ImageColor3 = Color3.fromRGB(77, 64, 94)
							v_u_707.ImageTransparency = 0.3
						end
					end
					v_u_5.Text(v695, (v704.firstClear and "FIRST CLEAR" or "REPLAY") .. " / " .. (v704.stars or 0) .. " OF 3 STARS", 20, 189, 1030, 31, 21, v_u_6.gold, v698).Name = "StoryResultClearType"
				else
					v_u_5.Text(v695, "REACHED WAVE " .. v693.wave .. " / 3", 20, 160, 1030, 45, 25, v_u_6.orange, v698)
				end
				require(v_u_3.StoryView).Results(p_u_692, v695, v704, v693.win)
				v_u_694.Text(v695, "Damage", "DAMAGE " .. v_u_5.Number(v693.damage) .. " / " .. v693.time .. "s", 20, 359, 1030, 27, 19, v_u_6.silver, v698)
				v_u_694.Button(v695, "StoryRetry", "RETRY", 20, 390, 500, 52, function()
					-- upvalues: (copy) p_u_692, (copy) v_u_696, (copy) v_u_697
					p_u_692:StartBattle({
						["mode"] = "story",
						["stage"] = nil,
						["diff"] = nil,
						["stage"] = v_u_696,
						["diff"] = v_u_697
					})
				end, v_u_6.purple, 22)
				local v_u_708, v_u_709
				if v693.win and v704.nextStory then
					v_u_708 = v704.nextStory.diff
					v_u_709 = v704.nextStory.stage
				else
					v_u_709 = nil
					v_u_708 = nil
				end
				if v_u_709 then
					local v710 = "NEXT / " .. v_u_4.StoryCode(v_u_709) .. " / " .. v_u_4.Difficulties[v_u_708].name
					v_u_694.Button(v695, "StoryNext", v710, 550, 390, 500, 52, function()
						-- upvalues: (copy) p_u_692, (ref) v_u_709, (ref) v_u_708
						p_u_692:StartBattle({
							["mode"] = "story",
							["stage"] = nil,
							["diff"] = nil,
							["stage"] = v_u_709,
							["diff"] = v_u_708
						})
					end, v_u_6.green, 22)
				end
				v_u_694.Button(v695, "StoryMap", "STORY MAP", v_u_709 and 20 or 550, v_u_709 and 455 or 390, 500, 52, function()
					-- upvalues: (copy) p_u_692, (copy) v_u_697, (copy) v_u_696
					local v711 = p_u_692
					local v712 = v_u_697
					local v713 = v_u_696 / 5
					v711:Story(v712, math.ceil(v713), v_u_696)
				end, v_u_6.cyan, 22)
				v_u_694.Button(v695, "StoryInfinite", "INFINITE", v_u_709 and 550 or 20, 455, v_u_709 and 500 or 1030, 52, function()
					-- upvalues: (copy) p_u_692
					p_u_692:StartBattle({
						["mode"] = "infinite"
					})
				end, v_u_6.gold, 22)
			end
			return
		else
			local v714 = require(v_u_3.ModeLoot).Results(p_u_692, v693)
			if v693.mode == "element" then
				p_u_692.resultOverlay = p_u_692.overlay
				require(v_u_3.ElementRepeatUI).result(p_u_692, v714)
			else
				v_u_691(p_u_692, v714, true)
			end
		end
	else
		return
	end
end
function v_u_16.Choice(p715) -- name: Choice
	-- upvalues: (copy) v_u_3, (copy) v_u_13
	if p715.b.choice == "secret" then
		p715:PauseSummonForTrial()
		return require(v_u_3.SecretTrialView).Show(p715)
	end
	if p715.b.mode == "dungeon" then
		return v_u_13.Open(p715)
	end
	if p715.b.mode == "rush" then
		return p715:RushChoice()
	end
end
function v_u_16.TapCard(p716, p717) -- name: TapCard
	-- upvalues: (copy) v_u_11
	if p716.riftBattle then
		local v718 = p716.riftBattle.map["H" .. p717]
		if v718 and (v718.ownerId and v718.ownerId ~= p716.p.userId) then
			p716:Toast(v718.ownerName or "PARTY")
			return
		elseif v718 and (v718.energy >= 100 and not p716.riftBattle.done) then
			p716.riftControl("ult", p717)
		elseif v718 and v718.key then
			p716:Hero(v718.key, false)
		end
	elseif p716.p then
		local v719 = nil
		for _, v720 in ipairs(p716.b and (p716.b.units or {}) or {}) do
			if v720.id ~= "H" .. p717 then
				continue
			end
			v719 = v720
		end
		if p716.b and not v719 then
			return
		elseif v_u_11.Tap(p716, v719) then
			return
		else
			local v721 = v719 and v719.key or p716.p.teams[p716.p.teamSlot][p717]
			if p716.b and (not v719 or (not v719.ownerId or v719.ownerId == p716.p.userId)) and (not (p716.b.raidShared and p716.p.settings.auto) and ((p716.b.raidShared or not p716.b.auto) and (not p716.b.done and (v719 and (v719.hp > 0 and v719.energy >= 100))))) then
				p716:Request("Ult", {
					["slot"] = p717
				})
				return
			elseif v719 and (v719.ownerId and v719.ownerId ~= p716.p.userId) then
				p716:ForeignRaidHunter(v719)
			elseif v721 then
				p716:Hero(v721, false)
			end
		end
	else
		return
	end
end
function v_u_16.ShowCutin(p722, p723, p724, p725, p726) -- name: ShowCutin
	-- upvalues: (copy) v_u_8
	if not p722.announcements then
		p722.announcements = v_u_8.new(p722)
	end
	return p722.announcements:Push(p723, p724, p725, p726, os.clock())
end
function v_u_16.UpdateCutins(p727, p728) -- name: UpdateCutins
	if p727.announcements then
		return p727.announcements:Update(p728)
	else
		return false
	end
end
function v_u_16.FinishBossCutin(p729, p730) -- name: FinishBossCutin
	if p729.announcements then
		p729.announcements:Finish(p730, os.clock())
	end
end
function v_u_16.ClearCutins(p731) -- name: ClearCutins
	if p731.announcements then
		p731.announcements:Clear()
	end
end
function v_u_16.RescuePrompt(p_u_732, p_u_733, p734) -- name: RescuePrompt
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_6
	local v735 = p_u_733 and (p_u_733.rescueLeft and not p_u_733.done)
	if v735 then
		v735 = v_u_4.CanRescue(p734, os.time())
	end
	if not v735 or p_u_732.rescueId ~= p_u_733.id then
		if p_u_732.modalPage == "rescue" then
			p_u_732:Close()
		end
		p_u_732.rescueTimer = nil
		p_u_732.rescueId = nil
	end
	if v735 then
		if p_u_732.rescueId == p_u_733.id then
			if p_u_732.rescueTimer and p_u_732.rescueTimer.Parent then
				p_u_732.rescueTimer.Text = "TIME LEFT " .. p_u_733.rescueLeft .. "s"
			end
			return
		elseif not p_u_732.overlay then
			local v736 = require(v_u_3.MenuKit)
			local v737 = Enum.TextXAlignment.Center
			local v738 = v736.Page(p_u_732, "TEAM REVIVE", 722, 380)
			p_u_732.rescueId = p_u_733.id
			p_u_732.modalPage = "rescue"
			p_u_732.rescueTimer = v736.Text(v738, "Countdown", "TIME LEFT " .. p_u_733.rescueLeft .. "s", 20, 56, 682, 42, 28, v_u_6.gold, v737)
			v736.Text(v738, "Effect", "RESTORE FULL HP AND ENERGY TO THE WHOLE TEAM", 24, 110, 674, 52, 23, v_u_6.green, v737)
			v736.Text(v738, "Cost", p_u_733.raidShared and "FIRST TO ACCEPT USES THEIR DAILY REVIVE FOR EVERYONE" or "USES YOUR FREE DAILY REVIVE", 24, 173, 674, 58, 20, v_u_6.silver, v737)
			local v_u_739 = false
			local function v_u_742(p740) -- name: answer
				-- upvalues: (copy) p_u_733, (copy) p_u_732, (ref) v_u_739
				if p740 and p_u_733.raidShared then
					p_u_732:Close()
					return
				elseif not (v_u_739 or p_u_732.busy) then
					v_u_739 = true
					p_u_732:Request("ReviveTeam", {
						["battleId"] = p_u_733.id,
						["wave"] = p_u_733.wave,
						["pass"] = p740
					}, function()
						-- upvalues: (ref) p_u_732, (ref) p_u_733
						if p_u_732.modalPage == "rescue" and p_u_732.rescueId == p_u_733.id then
							p_u_732:Close()
						end
					end, function(p741)
						-- upvalues: (ref) v_u_739, (ref) p_u_732
						v_u_739 = false
						p_u_732:Toast(p741, true)
					end)
				end
			end
			v736.Button(v738, "DeclineRevive", p_u_733.raidShared and "DISMISS" or "GIVE UP", 24, 258, 274, 78, function()
				-- upvalues: (copy) v_u_742
				v_u_742(true)
			end, v_u_6.line, 22)
			v736.Button(v738, "AcceptRevive", "REVIVE TEAM", 312, 258, 386, 78, function()
				-- upvalues: (copy) v_u_742
				v_u_742(false)
			end, v_u_6.green, 22)
		end
	else
		return
	end
end
function v_u_16.UpdateGearButtons(p_u_743, p_u_744, p745, p_u_746) -- name: UpdateGearButtons
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v747 = p_u_743.riftBattle or p_u_743.b
	local v748 = p_u_743.p
	if not p_u_744.gearButtons then
		p_u_744.gearButtons = {}
		for v_u_749 = 1, 2 do
			local v752, v753 = v_u_5.Button(p_u_744.name.Parent, "GEAR " .. v_u_749, (v_u_749 - 1) * 89 + 114, -34, 82, 32, function()
				-- upvalues: (copy) p_u_744, (copy) v_u_749, (copy) p_u_743, (copy) p_u_746
				local v750 = p_u_744.gearButtons[v_u_749]
				local v751 = p_u_743.riftBattle or p_u_743.b
				if v751 and (not v751.gearBlocked and (v750.frame.Visible and v750.button.Interactable)) then
					p_u_743:Request("GearSkill", {
						["slot"] = p_u_746,
						["gear"] = v_u_749
					})
				end
			end, Color3.fromHex("135679"))
			p_u_744.gearButtons[v_u_749] = {
				["button"] = v752,
				["frame"] = v753.Parent.Parent.Parent
			}
		end
	end
	for v754, v755 in ipairs(p_u_744.gearButtons) do
		local v756 = v_u_4.CombatGear(p745, v754)
		local v757
		if v756 then
			v757 = v_u_4.GearById[v756.def]
		else
			v757 = v756
		end
		local v758
		if v757 and v757.ability ~= nil then
			v758 = not p745.ownerId or p745.ownerId == v748.userId
		else
			v758 = false
		end
		if v755.frame.Visible ~= v758 then
			v755.frame.Visible = v758
		end
		if not v758 then
			continue
		end
		local v759 = (v756.ready or 0) - v747.time
		local v760 = math.ceil(v759)
		local v761 = math.max(0, v760)
		local v762 = not v747.gearBlocked
		if v762 then
			if v747.mode == "duel" or p745.hp <= 0 then
				v762 = false
			else
				v762 = v761 == 0
			end
		end
		if v755.button.Interactable ~= v762 then
			v755.button.Interactable = v762
		end
		local v763 = v761 > 0 and v761 .. (p_u_743.hudThai and " \224\184\167\224\184\180" or "s") or (v762 and ((p_u_743.hudThai and "\224\185\131\224\184\138\224\185\137 " or "USE ") .. v754 or "--") or "--")
		if v755.button.Text == v763 then
			continue
		end
		v755.button.Text = v763
	end
end
function v_u_16.RefreshBattleCards(p764) -- name: RefreshBattleCards
	-- upvalues: (copy) v_u_4, (copy) v_u_12, (copy) v_u_10, (copy) v_u_6, (copy) v_u_11
	local v765 = p764.riftBattle or p764.b
	local v766 = p764.p
	if p764.cards then
		if p764.battleCover or not (v765 and v766) then
			for _, v767 in ipairs(p764.cards) do
				if not (v767.shell and v767.shell.Visible) then
					continue
				end
				v767.shell.Visible = false
			end
		else
			for v768, v769 in ipairs(p764.cards) do
				local v770 = nil
				for _, v771 in ipairs(v765.units) do
					if v771.id ~= "H" .. v768 then
						continue
					end
					v770 = v771
				end
				local v772
				if v770 then
					v772 = v770.key
				else
					v772 = v770
				end
				local v773 = v_u_4.Heroes[v772]
				local v774
				if v770 then
					v774 = v770.loadout or v766.heroes[v772]
				else
					v774 = v770
				end
				local v775 = v769.shell
				if v773 and v774 then
					if v775 and not v775.Visible then
						v775.Visible = true
					end
					p764:UpdateGearButtons(v769, v770, v768)
					local v776 = v_u_4.HiddenDivine(v766, v772)
					if v769.hudKey ~= v772 or v769.hudHidden ~= v776 then
						v769.hudKey = v772
						v769.hudHidden = v776
						v769.hunterKey = nil
						v769.name.Text = v776 and "???" or v_u_12.text(p764, string.upper(v773.shortName or v773.name))
					end
					local v777 = v_u_4.DisplayHunterLevel(v766, v770, v772) or v774.level
					if v769.hudLevel ~= v777 then
						v769.hudLevel = v777
						v769.level.Text = (p764.hudThai and "\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 " or "LV") .. v777
					end
					local v778
					if v770.awake == nil then
						v778 = v774.awake
					else
						v778 = v770.awake
					end
					v_u_10.Card(v769, v770, v774, v772, v778)
					local v779 = v770.energy or 0
					local v780 = v779 >= 100 and ((v770 and (v770.ownerId and v770.ownerId ~= v766.userId) or (v765.raidShared and (v770 and v770.ownerAuto) or not v765.raidShared and v765.auto)) and "ULT READY" or "TAP FOR ULT") or ""
					local v781 = v_u_12.text(p764, v780)
					local v782 = v779 >= 100 and v_u_6.gold or v_u_6.silver
					if v765.mode == "ny_last_hour" and (v765.ny and v765.ny.open) then
						v781, v782 = v_u_11.Card(p764, v765, v770)
					end
					if v769.ready.Text ~= v781 then
						v769.ready.Text = v781
					end
					if v769.ready.TextColor3 == v782 then
						break
					end
					v769.ready.TextColor3 = v782
				else
					if not v775 then
						break
					end
					v775.Visible = false
				end
			end
		end
	else
		return
	end
end
function v_u_16.HUD(p_u_783) -- name: HUD
	-- upvalues: (copy) v_u_3, (copy) v_u_10, (copy) v_u_5, (copy) v_u_12, (copy) v_u_4, (copy) v_u_11, (copy) v_u_144, (copy) v_u_13, (copy) v_u_6
	local v784 = p_u_783.p
	local v785 = p_u_783.b
	if v784 then
		require(v_u_3.ElementRepeatUI).hud(p_u_783, v785)
		p_u_783:RescuePrompt(v785, v784)
		if p_u_783.foodHUD then
			local v786 = p_u_783.foodHUD
			local v787 = not p_u_783:UseCompactLayout()
			if v787 then
				v787 = not v784.onboarding or v784.onboarding.done
			end
			v786(v784, v787)
		end
		v_u_10.Experience(p_u_783, v784)
		p_u_783.gems.Text = v_u_5.Integer(v784.gems)
		p_u_783.paid.Text = v_u_5.Integer(v784.paidGems or 0)
		p_u_783.status.Text = p_u_783.save == "SAVE RETRY" and (v_u_12.text(p_u_783, "SAVE RETRY") or "") or ""
		p_u_783.status.Visible = p_u_783.save == "SAVE RETRY"
		if p_u_783.onlineCount then
			local v788 = p_u_783.onlineCount
			local v789 = p_u_783.online or 1
			v788.Text = tostring(v789)
		end
		if p_u_783.UpdateBattleStats then
			p_u_783:UpdateBattleStats()
		end
		local v790
		if v785 then
			v790 = v785.squadPower
		else
			v790 = v785
		end
		if p_u_783.hudPowerProfile ~= v784 or (p_u_783.hudPowerRevision ~= v784.revision or p_u_783.hudBattlePower ~= v790) then
			p_u_783.hudBattlePower = v790
			p_u_783.power.Text = v_u_5.Number(v790 or v_u_4.TeamPower(v784))
			p_u_783.hudPowerProfile = v784
			p_u_783.hudPowerRevision = v784.revision
		end
		local v791 = not v784.onboarding or v784.onboarding.done
		if p_u_783.train then
			local v792 = workspace:GetServerTimeNow()
			local v793 = math.floor(v792)
			if p_u_783.lastEventSecond ~= v793 or p_u_783.lastWinterProfile ~= v784 then
				p_u_783.lastEventSecond = v793
				p_u_783.lastWinterProfile = v784
				local v794 = v_u_4.Winter
				if v794 then
					v794 = require(v_u_3.WinterState).visible(v784, v793) == true
				end
				p_u_783.trainOpen = v794
			end
			v_u_11.EventButton(p_u_783, v791, v793)
		end
		if p_u_783.hudControlsReady ~= v791 then
			for _, v795 in ipairs({
				"Nav_PLAY",
				"Nav_HUNTERS",
				"Nav_BAG",
				"Nav_PETS",
				"Nav_GUILD",
				"Nav_MORE",
				"Nav_SHOP",
				"Summon",
				"Pause",
				"Speed",
				"Auto",
				"Players",
				"BattleStats",
				"FriendBoost"
			}) do
				local v796 = p_u_783.canvas:FindFirstChild(v795)
				if not v796 then
					continue
				end
				v796.Visible = v791
			end
			p_u_783.hudControlsReady = v791
		end
		if p_u_783.riftBattle then
			local v797 = p_u_783.riftBattle
			local v798 = p_u_783.gui:GetAttribute("ThaiText")
			local v799 = v797.phase or 1
			local v800 = v797.winter and 300 - v797.time or (v797.eclipse and 150 - v797.time or v797.time - v797.waveAt)
			local v801 = math.max(0, v800)
			local v802 = math.ceil(v801)
			if p_u_783.raidHeaderId ~= v797.id or (p_u_783.raidHeaderWave ~= v797.wave or (p_u_783.raidHeaderPhase ~= v799 or p_u_783.raidHeaderThai ~= v798)) then
				p_u_783.raidHeaderId = v797.id
				p_u_783.raidHeaderThai = v798
				p_u_783.raidHeaderPhase = v799
				p_u_783.raidHeaderWave = v797.wave
				p_u_783.wave.Text = (v797.winter or v797.eclipse) and (v798 and "\224\185\128\224\184\159\224\184\170" or "PHASE") .. "\194\160" .. v799 .. "/3" or (v798 and "\224\184\138\224\184\177\224\185\137\224\184\153" or "FLOOR") .. "\194\160" .. v797.wave .. "/20"
				if v797.winter then
					p_u_783.best.Text = require(v_u_3.WinterState).tierName(v797.winter, v798)
				else
					p_u_783.best.Text = (v798 and { "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140", "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181", "\224\184\132\224\184\163\224\184\178\224\184\170" } or { "NIGHTMARE", "ABYSS", "ECLIPSE" })[v797.level]
				end
				p_u_783.battleHint.Text = ""
			end
			local v803 = v802 .. (v798 and " \224\184\167\224\184\180" or "s")
			if p_u_783.bossInfo.Text ~= v803 then
				p_u_783.bossInfo.Text = v803
			end
			v_u_10.Wave(p_u_783, v797)
			v_u_144(p_u_783)
			if p_u_783.resultExit and p_u_783.resultExit.Visible then
				p_u_783.resultExit.Visible = false
			end
			if not p_u_783.battleCover then
				p_u_783:RefreshBattleCards()
			end
			return
		else
			if p_u_783.raidHeaderId then
				p_u_783.hudSource = {}
			end
			p_u_783.raidHeaderId = nil
			if p_u_783.resultExit or v785 and v785.done then
				require(v_u_3.ModeLoot).ResultExit(p_u_783)
			end
			if v785 then
				if p_u_783.background then
					local v804 = require(v_u_3.SceneTransition)
					local v805 = v804.Set
					local v806 = v804.Asset
					local v807 = v785.mode
					local v808
					if v785.mode == "story" then
						local v809 = v785.stage / 5
						v808 = math.ceil(v809) or nil
					else
						v808 = nil
					end
					v805(p_u_783, v806(v807, v808, v785.raidHero), v785.mode)
				end
				local v810 = v785.mode == "infinite" and "BEST " .. v784.best or (v_u_4.ModeById[v785.mode] and v_u_4.ModeById[v785.mode].name or string.upper(v785.mode))
				local v811 = v785.mode == "infinite" and "WAVE" or string.upper(v785.mode) .. " " .. v785.wave
				v_u_144(p_u_783)
				local v812 = v785.mode == "infinite" and (v785.wave % 5 == 0 or "BOSS IN " .. 5 - v785.wave % 5) or (v785.mode == "story" and "WAVE " .. v785.wave .. " / 3" or (v785.mode == "rush" and ("BOSS " .. v785.wave .. " / 10" or "") or ""))
				if v785.mode == "story" then
					local v813 = v785.stage / 5
					v811 = "STAGE " .. math.ceil(v813) .. "-" .. (v785.stage - 1) % 5 + 1
				elseif v785.mode == "raid" then
					v811 = v785.done and "TIME USED  " .. v_u_4.Raid.Clock(v785.time)
					if not v811 then
						local v814 = "TIME LEFT  "
						local v815 = v_u_4.Raid.Clock
						local v816 = v785.raidLeft
						if not v816 then
							local v817 = v_u_4.Raid.Seconds - v785.time
							v816 = math.ceil(v817)
						end
						v811 = v814 .. v815(v816)
					end
					v812 = (v_u_4.RaidBosses[v785.raidHero] or v_u_4.RaidBosses.shadow).name
				elseif v785.mode == "rush" then
					v811 = "BOSS RUSH"
				elseif v785.mode == "dummy" then
					v812 = v_u_4.DummyLabel(v785.element, p_u_783.hudThai)
					v811 = "TRAINING DUMMY"
				end
				if v785.mode == "dungeon" then
					v810 = v_u_4.DungeonTiers[v785.diff or 1].name
					v811 = "FLOOR " .. v785.wave .. " / 20"
				end
				if v785.mode == "element" then
					v812 = string.upper(v785.element or "")
					v811 = "ELEMENTAL RUSH"
				end
				if v785.secretStage == "fight" then
					v811 = v_u_4.SecretTrial.title
					v812 = "SECRET BOSS"
				end
				local v818
				if v785.paused then
					v818 = "BATTLE PAUSED"
				elseif v785.mode == "dummy" or v785.mode == "world" then
					local v819 = v_u_5.Number(v785.totalDamage)
					local v820 = (v785.timeLimit or 60) - v785.time
					local v821 = math.ceil(v820)
					v818 = "DAMAGE " .. v819 .. "  /  " .. math.max(0, v821) .. "s" or ""
				else
					v818 = ""
				end
				if v785.mode == "ny_last_hour" and v785.ny then
					v811, v810, v812, v818 = v_u_11.Header(p_u_783, v785)
				end
				if v785.mode == "infinite" and (v785.done and (p_u_783.result and not p_u_783.result.win)) then
					v818 = p_u_783.result.restartBlocked or "DEFEATED / WAVE 1 IN " .. (p_u_783.result.restartIn or 3) .. "s"
				end
				v_u_12.dynamic(p_u_783, p_u_783.best, v810)
				v_u_12.dynamic(p_u_783, p_u_783.wave, v811)
				v_u_12.dynamic(p_u_783, p_u_783.bossInfo, v812)
				v_u_12.dynamic(p_u_783, p_u_783.battleHint, v818)
				v_u_10.Wave(p_u_783, v785)
				if not p_u_783.battleCover then
					p_u_783:RefreshBattleCards()
				end
				if v785.done and (p_u_783.result and (p_u_783.shownResult ~= v785.seq or p_u_783.shownBattleId ~= v785.id)) then
					p_u_783.shownResult = v785.seq
					p_u_783.shownBattleId = v785.id
					local v822 = p_u_783.result.reward or {}
					if #(v822.storyLoot or {}) > 0 or (#(v822.modeLoot and (v822.modeLoot.gear or {}) or {}) > 0 or ((v822.modeLoot and (v822.modeLoot.skins or 0) or 0) > 0 or (v822.crestDrops or 0) > 0)) then
						local v_u_823 = v785.id
						task.delay(0.85, function()
							-- upvalues: (copy) p_u_783, (copy) v_u_823
							p_u_783:ShowResultWhenReady(v_u_823)
						end)
					else
						p_u_783:ShowResultWhenReady(v785.id)
					end
				end
				if v785.mode == "dungeon" or (p_u_783.boonPage or p_u_783.boonReturn) then
					v_u_13.Update(p_u_783, v785)
				end
				if p_u_783.modalPage == "secret_trial" and v785.choice ~= "secret" then
					p_u_783:Close()
				end
				local v824 = v785.choice
				if v824 then
					local v825 = v785.id
					local v826 = v785.wave
					local v827 = v785.choice
					v824 = v825 .. "/" .. v826 .. "/" .. tostring(v827)
				end
				local v828 = v785.mode == "dungeon" and (p_u_783.overlay or v785.lootBlocked) or p_u_783.overlay and (v785.mode == "rush" and v785.rush) and v785.rush.auto
				if not v828 then
					if v785.choice == "secret" then
						v828 = p_u_783.riftAgain ~= nil
					else
						v828 = false
					end
				end
				if v824 and (p_u_783.shownChoice ~= v824 and not v828) then
					p_u_783.shownChoice = v824
					p_u_783:Choice()
				elseif not v824 then
					p_u_783.shownChoice = nil
				end
				if p_u_783.modalPage == "secret_trial" and p_u_783.secretTimer then
					local v829 = v785.secretChoiceLeft or 0
					local v830 = math.ceil(v829)
					p_u_783.secretTimer.Text = "IGNORE (" .. v830 .. ")"
					p_u_783.secretTimer.TextColor3 = v830 <= 5 and Color3.fromHex("ffe572") or v_u_6.silver
				end
			else
				if p_u_783.boonPage or p_u_783.boonReturn then
					v_u_13.Update(p_u_783, nil)
				end
				v_u_144(p_u_783)
				p_u_783.bossInfo.Text = ""
				p_u_783.wave.Text = v_u_12.text(p_u_783, v791 and (p_u_783.raid and p_u_783.raid.party and "PARTY" or "CHOOSE YOUR NEXT BATTLE") or "WELCOME, HUNTER")
				p_u_783.best.Text = v_u_12.text(p_u_783, "BEST " .. v784.best)
				v_u_10.Wave(p_u_783, nil)
				for _, v831 in ipairs(p_u_783.cards) do
					v831.shell.Visible = false
				end
			end
		end
	else
		return
	end
end
local v_u_832 = {
	{ 535, 525 },
	{ 414, 590 },
	{ 315, 525 },
	{ 202, 590 },
	{ 655, 550 }
}
local v_u_833 = {
	{ 930, 590 },
	{ 829, 525 },
	{ 1113, 590 },
	{ 1042, 525 },
	{ 1200, 570 }
}
function v_u_16.Position(p834, p835) -- name: Position
	-- upvalues: (copy) v_u_832, (copy) v_u_833
	local v836 = p834.designWidth or 1280
	local v837 = p834.designHeight or 720
	local v838 = p834.hudFieldLift or 0
	if p834:UseCompactLayout() then
		local v839 = p834.gui.AbsoluteSize.X / 1280
		local v840 = p834.gui.AbsoluteSize.Y / 720
		local v841 = math.min(v839, v840)
		local v842 = 26 / math.max(0.01, v841)
		v838 = math.max(v838, v842)
	end
	local v843 = p835.side == 1
	local v844 = v843 and v_u_832 or v_u_833
	local v845 = p835.slot
	local v846 = v844[math.clamp(v845, 1, 5)]
	return v846[1] + (v836 - 1280) * (v843 and 0.2 or 0.8), v846[2] + v837 - 720 - v838
end
function v_u_16.Render(p847, p848) -- name: Render
	-- upvalues: (copy) v_u_4, (copy) v_u_14, (copy) v_u_17, (copy) v_u_3, (copy) v_u_7, (copy) v_u_1
	v_u_4.TickGemPreview(p847)
	v_u_14.Tick(p847)
	v_u_17.step(p847, p848)
	if p847.riftBattle then
		p847.toast.Visible = os.clock() >= (p847.toastUntil or 0) or not p847.overlay or (p847.toastOverModal or false)
		return
	else
		if not p847.combat then
			p847.combat = require(v_u_3.CombatView).new(p847)
		end
		if v_u_7.Opening(p847) then
			return
		else
			local v849 = p848 + (p847.coverElapsed or 0)
			local v850 = p847.battleCover
			if v850 then
				v850 = not p847.field.Visible
			end
			if v850 and (p847.combat.packet == p847.b and v849 < 0.03333333333333333) then
				p847.coverElapsed = v849
			else
				p847.coverElapsed = nil
				p847.combat:Update(v849, p848)
				if p847.nextTextures and (p847.b and p847.combat.packet == p847.b) then
					v_u_7.Promote(p847)
				end
				if not p847.previewState and (p847.b and (p847.waitingForArt and (p847.sentArt ~= p847.b.id and v_u_7.Ready(p847)))) then
					p847.sentArt = p847.b.id
					v_u_3.State:FireServer(p847.b.id)
					if v_u_1:IsStudio() then
						local v851 = p847.gui
						local v852 = (os.clock() - p847.artStart) * 1000
						v851:SetAttribute("QA_ArtReadyMs", (math.round(v852)))
					end
				end
			end
		end
	end
end
local function v_u_859(p853, p_u_854) -- name: makeArena
	-- upvalues: (copy) v_u_3
	local v855 = p853:FindFirstChild("ManhwaArena")
	if v855 then
		v855:Destroy()
	end
	local v_u_856 = Instance.new("ScreenGui")
	v_u_856.Name = "ManhwaArena"
	v_u_856.ResetOnSpawn = false
	v_u_856.ScreenInsets = p_u_854.ScreenInsets
	v_u_856.ClipToDeviceSafeArea = p_u_854.ClipToDeviceSafeArea
	v_u_856.ZIndexBehavior = p_u_854.ZIndexBehavior
	v_u_856.DisplayOrder = p_u_854.DisplayOrder - 1
	v_u_856.Enabled = p_u_854.Enabled
	local v857 = Instance.new("StyleLink")
	v857.StyleSheet = p_u_854.HunterTheme
	v857.Parent = v_u_856
	local function v858() -- name: syncLanguage
		-- upvalues: (copy) v_u_856, (copy) p_u_854
		v_u_856:SetAttribute("ThaiText", p_u_854:GetAttribute("ThaiText"))
		v_u_856.AutoLocalize = p_u_854.AutoLocalize
	end
	v_u_856:SetAttribute("ThaiText", p_u_854:GetAttribute("ThaiText"))
	v_u_856.AutoLocalize = p_u_854.AutoLocalize
	p_u_854:GetAttributeChangedSignal("ThaiText"):Connect(v858)
	p_u_854:GetPropertyChangedSignal("AutoLocalize"):Connect(v858)
	require(v_u_3.HudTypography).bind(v_u_856)
	p_u_854:GetPropertyChangedSignal("Enabled"):Connect(function()
		-- upvalues: (copy) v_u_856, (copy) p_u_854
		v_u_856.Enabled = p_u_854.Enabled
	end)
	p_u_854.Destroying:Once(function()
		-- upvalues: (copy) v_u_856
		v_u_856:Destroy()
	end)
	v_u_856.Parent = p853
	return v_u_856
end
function v_u_16.Mount(p_u_860, p861) -- name: Mount
	-- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_859, (copy) v_u_6, (copy) v_u_10, (copy) v_u_8, (copy) v_u_4, (copy) v_u_3, (copy) v_u_1
	v_u_5.DivineView.bind(p_u_860)
	task.delay(6, function()
		-- upvalues: (copy) p_u_860, (ref) v_u_7
		if p_u_860.gui and p_u_860.gui.Parent then
			p_u_860:PrimeModeTiles()
			v_u_7.PrimeGear(p_u_860.p, p_u_860.gui.AbsoluteSize.Y < 550 and true or p_u_860.gui.AbsoluteSize.X < 950)
		end
	end)
	local v862 = p861:FindFirstChild("ManhwaPixel")
	if v862 then
		v862:Destroy()
	end
	local v_u_863 = Instance.new("ScreenGui")
	v_u_863.Name = "ManhwaPixel"
	v_u_863.ResetOnSpawn = false
	v_u_863.IgnoreGuiInset = true
	v_u_863.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v_u_863.DisplayOrder = 20
	v_u_863.Parent = p861
	v_u_5.Theme(v_u_863)
	p_u_860.gui = v_u_863
	local v864 = v_u_859(p861, v_u_863)
	p_u_860.imageStream = v_u_7
	v_u_7.Mount(v_u_863, v864)
	local v865 = workspace.CurrentCamera
	if v865 then
		v865.CameraType = Enum.CameraType.Scriptable
		v865.CFrame = CFrame.lookAt(Vector3.new(0, 50, 0), Vector3.new(0, 60, -1))
		v865.Focus = CFrame.new(0, 60, -1)
	end
	game:GetService("Lighting").GlobalShadows = false
	local v_u_866 = Instance.new("Frame")
	v_u_866.Name = "Canvas"
	v_u_866.BorderSizePixel = 0
	v_u_866.Size = UDim2.fromOffset(1280, 720)
	v_u_866.Position = UDim2.fromScale(0.5, 0.5)
	v_u_866.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_866.BackgroundColor3 = v_u_6.bg
	v_u_866.Parent = v_u_863
	p_u_860.canvas = v_u_866
	local v_u_867 = Instance.new("UIScale")
	v_u_867.Parent = v_u_866
	local v_u_868 = v_u_866:Clone()
	local v_u_869 = v_u_868:FindFirstChildOfClass("UIScale")
	v_u_868.Parent = v864
	v_u_866.BackgroundTransparency = 1
	local function v_u_887() -- name: resize
		-- upvalues: (copy) v_u_863, (copy) v_u_867, (copy) p_u_860, (copy) v_u_866, (copy) v_u_869, (copy) v_u_868, (ref) v_u_10, (ref) v_u_8
		local v870 = v_u_863.AbsoluteSize
		local v871 = v_u_867
		local v872 = v870.X / 1280
		local v873 = v870.Y / 720
		local v874 = math.min(v872, v873)
		v871.Scale = math.clamp(v874, 0.45, 1.5)
		p_u_860.designWidth = v870.X / v_u_867.Scale
		p_u_860.designHeight = v870.Y / v_u_867.Scale
		local v875 = p_u_860.designWidth
		local v876 = p_u_860.designHeight
		v_u_866.Size = UDim2.fromOffset(v875, v876)
		v_u_869.Scale = v_u_867.Scale
		v_u_868.Size = v_u_866.Size
		v_u_10.Layout(p_u_860, v_u_867.Scale)
		local v877 = v_u_868:FindFirstChild("Ground")
		if v877 then
			v877.Position = UDim2.fromOffset(95, v876 - 135)
			v877.Size = UDim2.fromOffset(v875 - 95, 135)
		end
		if p_u_860.field then
			p_u_860.field.Size = UDim2.fromScale(1, 1)
		end
		if p_u_860.toast then
			v_u_10.LayoutNotice(p_u_860)
		end
		if p_u_860.cutin then
			v_u_8.Resize(p_u_860, v875 - 100, 1)
		end
		local v_u_878 = p_u_860.overlay
		local v_u_879 = p_u_860.nativeReflow
		if v_u_878 and (v_u_878:GetAttribute("NativeCoordinates") and v_u_879) then
			task.defer(function()
				-- upvalues: (ref) p_u_860, (copy) v_u_878, (copy) v_u_879
				if p_u_860.overlay == v_u_878 then
					v_u_879()
				end
			end)
		end
		if v_u_878 and v_u_878:GetAttribute("ReferenceTitle") then
			local v880 = v_u_878:FindFirstChild("Modal")
			local v881
			if v880 then
				v881 = v880:GetAttribute("ReferenceWidth")
			else
				v881 = v880
			end
			local v882
			if v880 then
				v882 = v880:GetAttribute("ReferenceHeight")
			else
				v882 = v880
			end
			local v883
			if v880 then
				v883 = v880:FindFirstChild("MenuPop")
			else
				v883 = v880
			end
			if v881 and (v882 and (v883 and p_u_860.ComputeModalFit)) then
				local v884, v885 = p_u_860:ComputeModalFit(v881, v882, true, v_u_878:GetAttribute("ReferenceTitle"))
				v880:SetAttribute("MenuScale", v884)
				v883.Scale = v884
				v880.Position = UDim2.new(0.5, 0, 0.5, v885)
			end
		end
		local v886 = v_u_878 and (v_u_878:GetAttribute("DockedPanel") and v_u_878:FindFirstChild("DockedPanel"))
		if v886 then
			v886.Position = UDim2.fromOffset(v875 - (v886:GetAttribute("DockWidth") or 370) - (v886:GetAttribute("DockRight") or 14), v886:GetAttribute("DockTop") or 166)
		end
	end
	local v_u_888 = game:GetService("GuiService")
	local v_u_889 = v_u_863.AbsoluteSize
	local v_u_890 = v_u_888.TopbarInset
	local v_u_891 = false
	local function v894() -- name: queueResize
		-- upvalues: (ref) v_u_891, (copy) v_u_863, (copy) v_u_888, (ref) v_u_889, (ref) v_u_890, (copy) v_u_887
		if not v_u_891 then
			v_u_891 = true
			task.defer(function()
				-- upvalues: (ref) v_u_891, (ref) v_u_863, (ref) v_u_888, (ref) v_u_889, (ref) v_u_890, (ref) v_u_887
				v_u_891 = false
				if v_u_863.Parent then
					local v892 = v_u_863.AbsoluteSize
					local v893 = v_u_888.TopbarInset
					if v892 ~= v_u_889 or v893 ~= v_u_890 then
						v_u_889 = v892
						v_u_890 = v893
						v_u_887()
					end
				else
					return
				end
			end)
		end
	end
	v_u_863:GetPropertyChangedSignal("AbsoluteSize"):Connect(v894)
	v_u_888:GetPropertyChangedSignal("TopbarInset"):Connect(v894)
	v_u_887()
	local v895 = Instance.new("ImageLabel")
	v895.Name = "BattleBackdrop"
	v895.BackgroundTransparency = 1
	v895.Image = v_u_4.Assets.Infinite
	v895.Size = UDim2.fromScale(1, 1)
	v895.ScaleType = Enum.ScaleType.Crop
	v895.ResampleMode = Enum.ResamplerMode.Pixelated
	v895.ImageColor3 = Color3.new(1, 1, 1)
	v895.Parent = v_u_868
	p_u_860.background = v895
	require(v_u_3.SceneTransition).Layout(p_u_860)
	local v896 = v_u_5.Frame(v_u_868, "Shade", 0, 0, 1280, 720, v_u_6.bg)
	v896.Size = UDim2.fromScale(1, 1)
	v896.BackgroundTransparency = 0.92
	local v897 = v_u_5.Frame(v_u_868, "Ground", 95, 555, 1185, 165, v_u_6.bg)
	v897.BackgroundTransparency = 1
	v895.ZIndex = 0
	v896.ZIndex = 0
	v897.ZIndex = 0
	p_u_860.field = v_u_5.Frame(v_u_868, "Battlefield", 0, 0, 1280, 720, v_u_6.bg)
	p_u_860.field.BackgroundTransparency = 1
	p_u_860.field.ZIndex = 1
	p_u_860.audio = require(v_u_3.GameAudio).new(v_u_863)
	p_u_860.music = require(v_u_3.GameMusic).new(p_u_860.audio, v_u_863)
	local function v901(p898, p899) -- name: fitText
		p898.TextWrapped = false
		p898.TextScaled = true
		local v900 = Instance.new("UITextSizeConstraint")
		v900.MaxTextSize = p899
		v900.MinTextSize = 1
		v900.Parent = p898
		return p898
	end
	v_u_10.Mount(p_u_860)
	if v_u_4.UD1Studio then
		task.defer(function()
			-- upvalues: (ref) v_u_3, (copy) v_u_863, (copy) p_u_860
			local v902 = v_u_3:WaitForChild("RiftStream", 12)
			if v902 and v_u_863.Parent then
				local v_u_907 = v902.OnClientEvent:Connect(function(p903)
					-- upvalues: (ref) p_u_860, (ref) v_u_3
					local v904 = p903.joinDungeon
					if v904 and p_u_860.p then
						local v905 = p_u_860.riftBattle and p_u_860.riftBattle.done
						if v905 then
							v905 = p_u_860.dismissDungeon
						end
						local v906 = v905 and p_u_860.overlay
						if v906 then
							v906 = p_u_860.modalPage ~= "raid_party"
						end
						if v905 then
							p_u_860.dismissDungeon()
						end
						if not p_u_860.riftBattle then
							require(v_u_3.UD1TrialMenu).Fight(p_u_860, v904, nil, v906)
						end
					else
						return
					end
				end)
				v_u_863.Destroying:Once(function()
					-- upvalues: (copy) v_u_907
					v_u_907:Disconnect()
				end)
			end
		end)
	end
	p_u_860.toast = v_u_5.Text(v_u_866, "", 130, 192, 945, 44, 17, v_u_6.cyan, Enum.TextXAlignment.Center)
	p_u_860.toast.Name = "NoticeText"
	p_u_860.toast.ZIndex = 6000
	p_u_860.toast.Visible = false
	p_u_860.toast.BackgroundTransparency = 1
	p_u_860.toast.BorderSizePixel = 0
	p_u_860.toast.Active = false
	p_u_860.toast.Selectable = false
	p_u_860.toast.TextScaled = true
	local v908 = Instance.new("UITextSizeConstraint")
	v908.MinTextSize = 1
	v908.MaxTextSize = 22
	v908.Parent = p_u_860.toast
	p_u_860.battleHint = v_u_5.Text(v_u_866, "", 380, 146, 520, 34, 18, v_u_6.cyan, Enum.TextXAlignment.Center)
	v_u_8.Build(p_u_860, v_u_866, v901)
	v_u_887()
	local v_u_909 = require(v_u_3:WaitForChild("BattleStream"))
	local v_u_910 = {}
	local v_u_911 = 0
	local v_u_912 = require(v_u_3:WaitForChild("ProfileStream"))
	local v_u_913 = {}
	p_u_860.feed = v_u_913
	v_u_3.State.OnClientEvent:Connect(function(p914)
		-- upvalues: (copy) p_u_860, (copy) v_u_912, (copy) v_u_913, (ref) v_u_911, (ref) v_u_3, (copy) v_u_909, (copy) v_u_910
		if p914.tradePatch then
			p_u_860:ApplyTradePatch(p914.tradePatch)
			return
		else
			if p914.profileFeed then
				p914.profile = v_u_912.ReadProfile(v_u_913, p914.profileFeed)
				local v915 = p914.socialFeed
				if v915 then
					v915 = v_u_912.ReadSocial(v_u_913, p914.socialFeed)
				end
				p914.social = v915
				if (not p914.profile or p914.socialFeed and not p914.social) and os.clock() >= v_u_911 then
					v_u_911 = os.clock() + 1
					v_u_3.State:FireServer("BattleRepair")
				end
				p914.profileFeed = nil
				p914.socialFeed = nil
			end
			if v_u_909.Decode(v_u_910, p914) then
				p_u_860:Apply(p914)
				return
			elseif os.clock() >= v_u_911 then
				v_u_911 = os.clock() + 1
				v_u_3.State:FireServer("BattleRepair")
			end
		end
	end)
	v_u_1.RenderStepped:Connect(function(p916)
		-- upvalues: (copy) p_u_860
		p_u_860:Render(p916)
	end)
	local v917 = Instance.new("InputContext")
	v917.Name = "HunterControls"
	v917.Priority = 100
	v917.Enabled = true
	v917.Parent = v_u_863
	local v918 = {
		{ "Pause", Enum.KeyCode.P, function()
				-- upvalues: (copy) p_u_860
				p_u_860:Request("Pause")
			end },
		{ "Speed", Enum.KeyCode.Q, function()
				-- upvalues: (copy) p_u_860, (ref) v_u_4
				if p_u_860.p then
					p_u_860:Request("Setting", {
						["key"] = "speed",
						["value"] = nil,
						["value"] = v_u_4.NextSpeed(p_u_860.p, p_u_860:ControlValue("speed"))
					})
				end
			end },
		{ "Auto", Enum.KeyCode.F, function()
				-- upvalues: (copy) p_u_860
				if p_u_860.p then
					p_u_860:Request("Setting", {
						["key"] = "auto",
						["value"] = nil,
						["value"] = not p_u_860:ControlValue("auto")
					})
				end
			end }
	}
	for v_u_919, v920 in ipairs({
		Enum.KeyCode.One,
		Enum.KeyCode.Two,
		Enum.KeyCode.Three,
		Enum.KeyCode.Four
	}) do
		local v921 = { "Special" .. v_u_919, v920, function()
				-- upvalues: (copy) p_u_860, (copy) v_u_919
				p_u_860:Request("Ult", {
					["slot"] = v_u_919
				})
			end }
		table.insert(v918, v921)
	end
	for _, v_u_922 in ipairs(v918) do
		local v923 = Instance.new("InputAction")
		v923.Name = v_u_922[1]
		v923.Type = Enum.InputActionType.Bool
		v923.Parent = v917
		local v924 = Instance.new("InputBinding")
		v924.KeyCode = v_u_922[2]
		v924.Parent = v923
		v923.Pressed:Connect(function()
			-- upvalues: (copy) p_u_860, (copy) v_u_922
			if not p_u_860.overlay then
				v_u_922[3]()
			end
		end)
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_860
		for _ = 1, 30 do
			if p_u_860.p then
				break
			end
			p_u_860:Request("Sync")
			task.wait(1)
		end
	end)
	if v_u_1:IsStudio() then
		local v925 = Instance.new("BindableFunction")
		v925.Name = "StudioUiCheck"
		v925.Parent = v_u_863
		local v_u_926 = {
			["Duels"] = true,
			["Trade"] = true,
			["TradePicker"] = true,
			["RushChoice"] = true,
			["RushResult"] = true,
			["RaidParty"] = true,
			["RaidBrowse"] = true,
			["RaidPetVote"] = true,
			["RaidDrops"] = true,
			["RaidResult"] = true,
			["PetHatchResult"] = true,
			["GearStorage"] = true,
			["StoredGear"] = true,
			["SummonResult"] = true,
			["GearActions"] = true,
			["BattleStats"] = true,
			["StatsOverview"] = true,
			["PlayerInspect"] = true,
			["PlayerList"] = true,
			["Codes"] = true,
			["Help"] = true,
			["Rankings"] = true,
			["Inventory"] = true,
			["AutoSalvage"] = true,
			["PreviewGearDrop"] = true,
			["DropRates"] = true,
			["GearDetail"] = true,
			["Guild"] = true,
			["Heroes"] = true,
			["Index"] = true,
			["Hero"] = true,
			["Supplies"] = true,
			["ScrollPicker"] = true,
			["Modes"] = true,
			["DungeonMenu"] = true,
			["Friends"] = true,
			["Story"] = true,
			["Raid"] = true,
			["Element"] = true,
			["Rush"] = true,
			["Dummy"] = true,
			["WorldBoss"] = true,
			["Gear"] = true,
			["Pets"] = true,
			["Rewards"] = true,
			["More"] = true,
			["Settings"] = true,
			["WaveReset"] = true,
			["Summon"] = true,
			["Smith"] = true,
			["Kitchen"] = true,
			["Bonds"] = true,
			["Crests"] = true,
			["Shop"] = true,
			["PaidItems"] = true,
			["PaidSummon"] = true,
			["SummonOdds"] = true,
			["LuckyShop"] = true,
			["Gift"] = true,
			["BestLoadout"] = true,
			["HunterGrade"] = true,
			["TeamUps"] = true,
			["Auction"] = true,
			["CrestIndex"] = true
		}
		function v925.OnInvoke(p927, p_u_928)
			-- upvalues: (copy) p_u_860, (ref) v_u_4, (ref) v_u_3, (ref) v_u_7, (ref) v_u_5, (copy) v_u_926
			if p927 == "PreviewAwakening" then
				if not p_u_860.previewState or (type(p_u_928) ~= "table" or not v_u_4.IsHeroEnabled(p_u_928.key)) then
					return false
				end
				p_u_860:AwakenReveal(p_u_928.key)
				return true
			end
			if p927 == "PreviewTimedResult" then
				if not (p_u_860.previewState and p_u_860.previewRestore) then
					return false
				end
				local v929 = p_u_928 and p_u_928.mode == "world" and "world" or "dummy"
				p_u_860.result = {
					["mode"] = nil,
					["win"] = true,
					["wave"] = 1,
					["damage"] = 24000,
					["time"] = nil,
					["reward"] = nil,
					["mode"] = v929,
					["time"] = v929 == "world" and 60 or 120,
					["reward"] = {
						["gems"] = 0,
						["ore"] = 0
					}
				}
				p_u_860:BattleResult()
				return true
			end
			if p927 == "PreviewOnboarding" then
				if p_u_860.previewState then
					return false
				end
				p_u_860:Close(true)
				local v_u_930 = p_u_860.p
				local v_u_931 = p_u_860.b
				local v932 = p_u_860
				local v_u_933 = rawget(v932, "Request")
				local v_u_934 = require(v_u_3.Progression)
				local v_u_935 = require(v_u_3.BattleEngine)
				local v_u_936 = v_u_934.New(99999998, os.time())
				local v_u_937 = nil
				local v_u_938 = true
				p_u_860.previewState = true
				p_u_860.previewLive = nil
				p_u_860.previewProfile = v_u_930
				p_u_860.p = v_u_936
				p_u_860.b = nil
				local function v_u_941() -- name: renderPreview
					-- upvalues: (ref) p_u_860, (ref) v_u_936, (ref) v_u_937
					p_u_860.p = v_u_936
					local v939 = p_u_860
					local v940 = v_u_937
					if v940 then
						v940 = v_u_937:Snapshot(0)
					end
					v939.b = v940
					p_u_860:HUD()
					p_u_860.gui:SetAttribute("QA_DemoGems", v_u_936.gems)
					p_u_860.gui:SetAttribute("QA_DemoRolled", v_u_936.onboarding.rolled)
					p_u_860.gui:SetAttribute("QA_DemoDone", v_u_936.onboarding.done)
					p_u_860.gui:SetAttribute("QA_GuideStep", v_u_936.onboarding.guide)
				end
				function p_u_860.Request(_, p942, p943, p944)
					-- upvalues: (ref) v_u_937, (copy) v_u_935, (ref) v_u_936, (ref) v_u_4, (ref) p_u_860, (copy) v_u_941, (copy) v_u_934
					if p942 == "Start" and (p943.mode == "dummy" or p943.mode == "story") then
						v_u_937 = v_u_935.new(v_u_936, p943, Random.new(706))
						v_u_4.Tutorial.StartBattle(v_u_936, v_u_937, p943)
						p_u_860.lastSeq = 0
						v_u_941()
						if p944 then
							p944({})
						end
						return
					elseif p942 == "Ult" and (v_u_937 and v_u_937.tutorialDrill) then
						local v945 = v_u_937
						local v946 = p943.slot
						local v947 = v945:Find("H" .. tostring(v946))
						if v947 and v947.energy >= 100 then
							v947.manual = true
							v_u_4.Tutorial.Manual(v_u_937, v947)
						end
						return
					elseif p942 == "Pause" and v_u_937 then
						v_u_937.paused = not v_u_937.paused
						v_u_941()
						return
					elseif table.find({
						"StarterSummon",
						"StarterComplete",
						"TutorialInspect",
						"Team",
						"TutorialSkip",
						"TutorialReplay",
						"Setting"
					}, p942) then
						local v948, v949 = v_u_934.Apply(v_u_936, p942, p943 or {}, Random.new(705), os.time())
						if v948 then
							v_u_936 = v948
							if p942 == "Setting" and v_u_937 then
								local v950 = v_u_937
								local v951 = v_u_936.settings.speed
								local v952 = v_u_4.MaxSpeed
								local v953 = v_u_936
								v950.speed = math.min(v951, v952(v953))
								local v954 = v_u_937
								local v955 = not v_u_937.tutorialDrill
								if v955 then
									v955 = v_u_936.settings.auto
								end
								v954.auto = v955
							end
							if p942 == "StarterComplete" or p942 == "TutorialSkip" and (v_u_937 and v_u_937.tutorialDrill) then
								v_u_937 = v_u_935.new(v_u_936, {
									["mode"] = "infinite"
								}, Random.new(707))
								p_u_860.lastSeq = 0
							end
							v_u_941()
							if v949.units then
								p_u_860:SummonResult(v949.units)
								return
							elseif p942 == "Team" and v_u_936.onboarding.guide == "drill" then
								p_u_860:Close(true)
								p_u_860:UpdateHunterGuide()
							elseif p944 then
								p944(v949)
							end
						else
							p_u_860:Toast(v949, true)
							return
						end
					else
						return
					end
				end
				p_u_860.gui:SetAttribute("QA_IsolatedPreview", true)
				v_u_941()
				p_u_860:Onboarding()
				local function v_u_957() -- name: restore
					-- upvalues: (ref) v_u_938, (ref) p_u_860, (copy) v_u_933, (copy) v_u_930, (copy) v_u_931
					if v_u_938 then
						v_u_938 = false
						p_u_860.previewRestore = nil
						local v956 = p_u_860.previewLive
						p_u_860.Request = v_u_933
						p_u_860.previewState = nil
						p_u_860.p = p_u_860.previewProfile or v_u_930
						p_u_860.b = v_u_931
						p_u_860.lastSeq = 0
						p_u_860.previewProfile = nil
						p_u_860.previewLive = nil
						p_u_860.gui:SetAttribute("QA_IsolatedPreview", false)
						p_u_860:Close(true)
						if v956 then
							p_u_860:Apply(v956)
						else
							p_u_860:Request("Sync")
						end
					else
						return
					end
				end
				p_u_860.previewRestore = v_u_957
				task.spawn(function()
					-- upvalues: (ref) v_u_938, (ref) p_u_860, (ref) v_u_937, (ref) v_u_4, (ref) v_u_936, (copy) v_u_941, (copy) v_u_957
					local v958 = os.clock() + 180
					while v_u_938 and (p_u_860.gui.Parent and os.clock() < v958) do
						if v_u_937 then
							v_u_937:Step(0.05)
							v_u_4.Tutorial.SettleDrill(v_u_936, v_u_937)
							v_u_941()
						end
						task.wait(0.05)
					end
					v_u_957()
				end)
				return true
			end
			if p927 == "DuoView" and p_u_860.previewState then
				if p_u_928 and p_u_928[1] == "kangwoo" then
					p_u_860:DuoLooks(function()
						-- upvalues: (ref) p_u_860
						p_u_860:Close(true)
					end, "kangwoo")
				else
					local v959 = p_u_860
					local v960 = nil
					local v961 = nil
					if p_u_928 then
						p_u_928 = p_u_928[1]
					end
					v959:DuoLooks(v960, v961, p_u_928)
				end
				return true
			end
			if p927 == "CancelPreview" and p_u_860.previewRestore then
				p_u_860.previewRestore()
				return true
			end
			if p927 ~= "PreviewBattle" then
				if p927 == "Close" then
					p_u_860:Close()
					return true
				end
				if p927 == "Cutin" then
					local v962 = p_u_928 and p_u_928[1] or "shadow"
					local v963 = v_u_4.Heroes[v962]
					p_u_860:ShowCutin({
						["key"] = nil,
						["name"] = nil,
						["element"] = nil,
						["awake"] = false,
						["key"] = v962,
						["name"] = v963.name,
						["element"] = v963.element
					}, v963.special)
					p_u_860.cutinUntil = os.clock() + 5
					return true
				end
				if p927 == "Tooltip" then
					local v964 = v_u_5.Tooltips[p_u_928]
					if not v964 then
						return false
					end
					v964.Show()
					return true
				end
				if p927 ~= "Click" then
					if not (v_u_926[p927] and p_u_860.p) then
						return false
					end
					p_u_860[p927](p_u_860, table.unpack(p_u_928 or {}))
					return true
				end
				if typeof(p_u_928) == "Instance" then
					local v965 = v_u_5.Actions[p_u_928]
					if not (v965 and p_u_928.Parent) then
						return false
					end
					v965()
					return true
				end
				local v966 = 0
				local v967 = nil
				for v968, v969 in pairs(v_u_5.Actions) do
					if not v968.Parent or v968:GetFullName() ~= p_u_928 then
						continue
					end
					v966 = v966 + 1
					v967 = v969
				end
				if v966 ~= 1 then
					return false
				end
				v967()
				return true
			end
			if p_u_860.previewState then
				return false
			end
			p_u_860:Close(true)
			local v_u_970 = p_u_860.p
			local v_u_971 = p_u_860.b
			local v_u_972 = p_u_860.result
			local v_u_973 = v_u_4.DeepCopy(p_u_860.p)
			local v_u_974 = p_u_928 and p_u_928.keys or (p_u_928 or {
				"sage",
				"artisan",
				"heiress",
				"bloodwing"
			})
			local v975 = p_u_860
			local v_u_976 = rawget(v975, "Request")
			local v_u_977 = p_u_860.social
			local v_u_978 = p_u_860.raid
			local v_u_979 = nil
			local v_u_980 = nil
			local v_u_981
			if p_u_928 and p_u_928.commerceDemo then
				v_u_973.userId = 99999990
				v_u_973.gems = 500000
				v_u_973.paidGems = 10000
				v_u_973.giftVouchers = {
					["qa_voucher"] = {
						["key"] = "gp_autoskip",
						["at"] = nil,
						["at"] = os.time()
					}
				}
				v_u_973.giftOutbox = {}
				v_u_973.giftReceived = {}
				v_u_973.giftPasses = {}
				v_u_973.bundles = {}
				v_u_973.entitlements = {
					["drops"] = false,
					["drops3"] = false
				}
				v_u_973.dropUpgrade = nil
				if p_u_928.commerceDemo == "drops2" then
					v_u_973.giftPasses.drops = true
				end
				v_u_973.food = nil
				v_u_973.gemFriendPct = 0
				if p_u_928.commerceDemo == "blueOnly" then
					v_u_973.entitlements.blue2 = true
				end
				if p_u_928.commerceDemo == "vipOnly" then
					v_u_973.entitlements.vip = true
				end
				if p_u_928.commerceDemo == "gemMeal" then
					v_u_973.entitlements.blue2 = true
					v_u_973.entitlements.vip = true
					v_u_973.gemFriendPct = 10
					for v982, v983 in pairs(v_u_4.RecipeById) do
						if v983.gemPct ~= 13 then
							continue
						end
						v_u_973.food = {
							["id"] = v982,
							["untilAt"] = v_u_4.SummonNow() + 6
						}
					end
				end
				v_u_973.luckyUntil = nil
				if p_u_928.commerceDemo == "lucky" then
					v_u_973.luckyUntil = v_u_4.SummonNow() + require(v_u_3.LuckySummon).seconds
				end
				if p_u_928.commerceDemo == "luckyExtended" then
					v_u_973.luckyUntil = v_u_4.SummonNow() + 3 * require(v_u_3.LuckySummon).seconds
				end
				if p_u_928.commerceDemo == "luckyExpiry" then
					v_u_973.luckyUntil = v_u_4.SummonNow() + 5
				end
				if p_u_928.commerceDemo == "owned" then
					for _, v984 in ipairs(require(v_u_3.CommerceCatalog).passes) do
						v_u_973.giftPasses[v984.key] = true
					end
				end
				v_u_981 = require(v_u_3.Progression).New(99999989, os.time())
				v_u_981.entitlements = {
					["drops"] = false,
					["drops3"] = false
				}
				if p_u_928.commerceDemo == "drops2" then
					v_u_981.giftPasses.drops3 = true
				end
				if p_u_928.commerceDemo == "blueGifts" then
					v_u_981.entitlements.blue2 = false
					v_u_973.entitlements.blue2 = false
					v_u_973.giftVouchers = {
						["qa_blue"] = {
							["key"] = "gp_blue2",
							["at"] = nil,
							["at"] = os.time()
						}
					}
					p_u_860.gui:SetAttribute("QA_GiftDelivered", false)
				end
				if p_u_928.commerceDemo == "luckyGifts" then
					v_u_981.luckyUntil = v_u_4.SummonNow() + 3600
					p_u_860.gui:SetAttribute("QA_LuckyStart", v_u_981.luckyUntil)
					p_u_860.gui:SetAttribute("QA_LuckyRecipient", nil)
					v_u_973.giftVouchers = {
						["qa_A"] = {
							["key"] = "gp_lucky",
							["at"] = nil,
							["luckyHours"] = 1,
							["at"] = os.time()
						},
						["qa_B"] = {
							["key"] = "gp_lucky",
							["at"] = nil,
							["luckyHours"] = 1,
							["at"] = os.time()
						}
					}
				end
				p_u_860.social = {
					["players"] = {
						{
							["id"] = 99999989,
							["dropTier"] = nil,
							["name"] = "TEST HUNTER",
							["username"] = "isolated_receiver",
							["level"] = 20,
							["best"] = 35,
							["dropTier"] = v_u_4.DropMultiplier(v_u_981)
						}
					},
					["guilds"] = {}
				}
			else
				v_u_981 = nil
			end
			if p_u_928 and p_u_928.guildDemo then
				v_u_973.userId = 99999995
				v_u_973.guildId = p_u_928.guildDemo == "empty" and "" or "99999995"
				v_u_973.gems = 5000
				v_u_973.guildTokens = 50
				v_u_973.guildAttempts = 0
				v_u_973.guildClaims = {}
				v_u_973.guildQuestClaims = {}
				v_u_973.guildBossClaims = {}
				local v985 = os.time() / 86400
				local v986 = math.floor(v985)
				local v987 = os.time() / 604800
				local v988 = math.floor(v987)
				local v989 = {
					["name"] = "SHADOW ALLIANCE",
					["owner"] = nil,
					["level"] = 3,
					["xp"] = 1450,
					["style"] = nil,
					["members"] = nil,
					["day"] = nil,
					["week"] = nil,
					["damage"] = nil,
					["damageBy"] = nil,
					["progress"] = nil,
					["checkins"] = nil,
					["owner"] = v_u_973.userId,
					["style"] = {
						["color"] = 1,
						["icon"] = 3,
						["icolor"] = 10
					}
				}
				local v990 = {}
				local v991 = v_u_973.userId
				v990[tostring(v991)] = {
					["role"] = 3
				}
				v990["99999994"] = {
					["role"] = 2
				}
				v990["99999993"] = {
					["role"] = 1
				}
				v989.members = v990
				v989.day = v986
				v989.week = v988
				v989.damage = p_u_928.guildDemo == "defeated" and 30000000 or 4200000
				local v992 = {}
				local v993 = v_u_973.userId
				v992[tostring(v993)] = 120000
				v989.damageBy = v992
				v989.progress = {}
				v989.checkins = {}
				v_u_980 = v989
				for _, v994 in ipairs(v_u_4.GuildQuests) do
					v_u_980.progress[v994.stat] = v994.goal
				end
				local v995 = p_u_860
				local v996 = {}
				local v997
				if v_u_973.guildId == "" then
					v997 = nil
				else
					v997 = v_u_980 or nil
				end
				v996.guild = v997
				v996.guilds = {
					{
						["id"] = "99999995",
						["name"] = nil,
						["level"] = 3,
						["count"] = 3,
						["cap"] = 53,
						["style"] = nil,
						["name"] = v_u_980.name,
						["style"] = v_u_980.style
					}
				}
				v995.social = v996
			end
			if p_u_928 and p_u_928.petDemo then
				v_u_4.PetSkins.Init(v_u_973).tokens = 10
				v_u_973.petSkins.paidTokens = p_u_928.paidDemo and 9 or 0
				v_u_973.pets = {}
				v_u_973.petId = "qa_pet_1"
				v_u_973.egg = 10
				v_u_973.beastEgg = 3
				for v998 = 1, 14 do
					local v999 = v998 <= 8 and "fox" or v_u_4.Pets[(v998 - 9) % 4 + 1].id
					v_u_973.pets["qa_pet_" .. v998] = {
						["uid"] = "qa_pet_" .. v998,
						["def"] = v999,
						["value"] = v998 * 0.002 + 0.05,
						["q"] = v998 / 15,
						["stars"] = v998 == 1 and 1 or 0,
						["shiny"] = v998 == 8,
						["locked"] = v998 == 7
					}
				end
			end
			local v_u_1000 = p_u_928 and p_u_928.workshopDemo
			if v_u_1000 then
				v_u_1000 = Random.new(725)
			end
			if p_u_928 and p_u_928.workshopDemo then
				local v1001 = require(v_u_3.Progression)
				v_u_973.gems = 100000
				v_u_973.ore = 5000
				v_u_973.fragments = 1000
				v_u_973.ingredients = 100
				v_u_973.foods = {}
				for _, v1002 in ipairs(v_u_4.Recipes) do
					v_u_973.foods[v1002.id] = 3
				end
				v_u_973.food = nil
				v_u_973.mythicTokens = 20
				v_u_973.crestTokens = 10
				v_u_973.crestPity = 0
				v_u_973.crestPending = nil
				v_u_973.reforgePending = nil
				v_u_973.story["1:1"] = 3
				v_u_973.gear = {}
				v_u_973.gearStorage = {}
				v_u_973.nextId = 900000
				for _, v1003 in pairs(v_u_973.heroes) do
					v1003.gear = { "", "" }
					v1003.crest = "swift"
				end
				for _, v1004 in ipairs({ "rift_charm", "moon_guard", "night_blade" }) do
					v1001.AddGear(v_u_973, v1004, Random.new(724), {
						["keep"] = true
					})
				end
				if p_u_928.breakDemo then
					for v1005 = 1, 5 do
						v1001.AddGear(v_u_973, "night_blade", Random.new(724 + v1005), {
							["keep"] = true
						})
					end
				end
			end
			if p_u_928 and p_u_928.storyDemo then
				v_u_973.story = {}
				v_u_973.storyRewards = {}
				if p_u_928.storyDemo ~= "empty" then
					for v1006 = 1, 4 do
						for v1007 = 1, v_u_4.StoryStageCount do
							if v1006 >= 4 and v1007 <= 45 or p_u_928.storyDemo == "world1" and v1007 > 45 then
								continue
							end
							v_u_973.story[v1006 .. ":" .. v1007] = 3
						end
					end
				end
			end
			if p_u_928 and p_u_928.storageDemo then
				local v1008 = require(v_u_3.Progression)
				v_u_973.userId = 99999996
				v_u_973.gear = {}
				v_u_973.gearStorage = {}
				v_u_973.autoSell = {}
				v_u_973.reforgePending = nil
				v_u_973.nextId = 1000
				for _, v1009 in pairs(v_u_973.heroes) do
					v1009.gear = { "", "" }
				end
				local v1010 = v_u_4.GearCapacity(v_u_973)
				local v1011 = p_u_928.storageDemo
				local v1012 = v_u_4.GearStorageLimit
				for v1013 = 1, v1010 + math.clamp(v1011, 1, v1012) do
					local v1014 = v1013 <= v1010 and "rift_charm" or (v1013 == v1010 + 1 and "night_blade" or v_u_4.Gear[(v1013 - v1010 - 1) % #v_u_4.Gear + 1].id)
					v1008.AddGear(v_u_973, v1014, Random.new(1000 + v1013), {
						["keep"] = true
					})
				end
			end
			v_u_973.teams[v_u_973.teamSlot] = v_u_4.DeepCopy(v_u_974)
			v_u_973.settings.auto = false
			v_u_973.settings.speed = 1
			if p_u_928 and p_u_928.cutin ~= nil then
				v_u_973.settings.cutin = p_u_928.cutin == true
			end
			for _, v1015 in ipairs(v_u_974) do
				local v1016 = v_u_973.heroes
				local v1017 = {
					["level"] = 20,
					["xp"] = 0,
					["grade"] = 0,
					["awake"] = nil,
					["gear"] = nil,
					["crest"] = "",
					["bond"] = 1,
					["bondXp"] = 0
				}
				if p_u_928 then
					local v1018
					if p_u_928.awake == true then
						v1018 = true
					else
						local v1019 = p_u_928.awake
						if type(v1019) == "table" then
							v1018 = p_u_928.awake[v1015] == true
						else
							v1018 = false
						end
					end
				end
				v1017.awake = v1018
				v1017.gear = { "", "" }
				v1016[v1015] = v1017
			end
			if p_u_928 and p_u_928.teamDemo then
				v_u_973.teamPositions = {}
				v_u_973.teamSlot = 1
				v_u_973.teams[1] = v_u_4.DeepCopy(v_u_974)
				for v1020, v1021 in ipairs(v_u_4.HeroOrder) do
					if table.find(v_u_974, v1021) then
						continue
					end
					v_u_973.heroes[v1021] = {
						["level"] = 9,
						["xp"] = 0,
						["grade"] = nil,
						["awake"] = false,
						["gear"] = nil,
						["crest"] = "",
						["bond"] = 1,
						["bondXp"] = 0,
						["grade"] = v1020 % 6,
						["gear"] = { "", "" }
					}
				end
				v_u_973.heroes[v_u_974[1]].copies = 2
				v_u_973.heroes[v_u_974[2]].grade = 5
			end
			if p_u_928 and (p_u_928.commerceDemo and p_u_928.skinTest) then
				v_u_973.entitlements.crownDuo = false
				v_u_973.entitlements.duoSkin = false
				v_u_973.entitlements.satan = false
				v_u_973.entitlements.oni = false
				v_u_981.entitlements = {
					["crownDuo"] = false,
					["satan"] = false,
					["oni"] = false
				}
				v_u_973.hunterLooks = {}
				if p_u_928.commerceDemo == "owned" then
					v_u_973.hunterLooks = {
						["sage"] = true,
						["gun"] = true
					}
				end
				if p_u_928.giftDemo == "satan" then
					v_u_973.giftVouchers = {
						["qa_satan"] = {
							["key"] = "gp_satan",
							["at"] = nil,
							["at"] = os.time()
						}
					}
				elseif p_u_928.giftDemo then
					v_u_973.giftVouchers = {
						["qa_crown"] = {
							["key"] = "gp_crownDuo",
							["at"] = nil,
							["at"] = os.time()
						}
					}
				end
				v_u_7.WarmLooks(v_u_973)
			end
			if p_u_928 and p_u_928.awakenDemo then
				v_u_973.gems = 100000
				if p_u_928.fromForge then
					v_u_973.ore = v_u_4.AwakenMedalOre
					v_u_973.stats.raids = v_u_4.AwakenMedalWins
					v_u_973.medalCreditsSpent = 0
				end
				for _, v1022 in ipairs(v_u_974) do
					v_u_973.heroes[v1022].level = 60
					v_u_973.medals[v1022] = p_u_928.fromForge and 0 or 1
				end
			end
			if p_u_928 and p_u_928.secretTrial then
				v_u_973.settings.secretSkip = false
				v_u_973.settings.secretAuto = false
			end
			if p_u_928 and p_u_928.sealedDemo then
				local v1023 = require(v_u_3.Progression)
				v_u_973.level = p_u_928.traderLevel or v_u_4.TradeLevel
				if p_u_928.demoSkip then
					v_u_973.giftPasses = {
						["autoskip"] = true
					}
					v_u_973.settings.skipSummon = true
				end
				v_u_973.gems = 100000
				v_u_973.fighterItems = {}
				v_u_973.heroes.sage = nil
				local v1024
				v_u_973, v1024 = v1023.Apply(v_u_973, "Summon", {
					["count"] = 1,
					["tier"] = 1
				}, {
					["NextNumber"] = function() -- name: NextNumber
						return 0
					end,
					["NextInteger"] = function(_, p1025) -- name: NextInteger
						return p1025
					end
				}, os.time())
				local v1026
				if v_u_973 then
					v1026 = v1024.units[1].sealed
				else
					v1026 = v_u_973
				end
				assert(v1026)
				p_u_860.social = {
					["players"] = {},
					["trade"] = p_u_928.sealedDemo == "trade" and {
						["allowed"] = true,
						["side"] = 1,
						["joined"] = true,
						["id"] = "studio",
						["version"] = 2,
						["other"] = "TEST PARTNER",
						["otherUsername"] = "isolated",
						["offers"] = nil,
						["confirmed"] = nil,
						["expires"] = nil,
						["offers"] = {
							{},
							{
								{
									["kind"] = "stack",
									["id"] = "egg",
									["name"] = "PET EGG",
									["count"] = 2,
									["rarity"] = 1,
									["detail"] = "QUANTITY 2"
								}
							}
						},
						["confirmed"] = { false, false },
						["expires"] = os.time() + 120
					} or {
						["allowed"] = true
					}
				}
				p_u_860.gui:SetAttribute("QA_SealedKey", v1024.units[1].key)
			end
			if p_u_928 and p_u_928.workshopDemo then
				for _, v1027 in ipairs(v_u_974) do
					v_u_973.heroes[v1027].bond = 5
					v_u_973.heroes[v1027].crest = "swift"
				end
			end
			if p_u_928 and v_u_4.PetById[p_u_928.appearancePet] then
				v_u_973.pets.qa_appearance_pet = {
					["uid"] = "qa_appearance_pet",
					["def"] = nil,
					["value"] = 0.05,
					["q"] = 0.5,
					["stars"] = 0,
					["shiny"] = false,
					["locked"] = false,
					["def"] = p_u_928.appearancePet
				}
				v_u_973.petId = "qa_appearance_pet"
			end
			local v_u_1028 = require(v_u_3.BattleEngine)
			if p_u_928 and p_u_928.storyReview then
				v_u_973.settings.auto = true
				v_u_973.settings.speed = p_u_928.reviewSpeed or 1
				v_u_973.gear = {}
				v_u_973.gearStorage = {}
				v_u_973.autoSell = {}
				for _, v1029 in ipairs(v_u_974) do
					v_u_973.heroes[v1029].level = p_u_928.reviewLevel or 45
				end
			end
			local v_u_1030 = p_u_928 and p_u_928.zephyrReview
			if v_u_1030 then
				v_u_1030 = table.find(v_u_974, "zephyr")
			end
			local v_u_1031 = p_u_928 and (p_u_928.freyReview and v_u_4.Heroes.frey)
			if v_u_1031 then
				v_u_1031 = table.find(v_u_974, "frey")
			end
			local v_u_1032 = p_u_928 and (p_u_928.jinhyeokReview and v_u_4.Heroes.jinhyeok)
			if v_u_1032 then
				v_u_1032 = table.find(v_u_974, "jinhyeok")
			end
			local v_u_1033 = p_u_928 and (p_u_928.hanIslatReview and v_u_4.Heroes.hanislat)
			if v_u_1033 then
				v_u_1033 = table.find(v_u_974, "hanislat")
			end
			local v_u_1034 = p_u_928 and (p_u_928.yurnetReview and v_u_4.Heroes.yurnet)
			if v_u_1034 then
				v_u_1034 = table.find(v_u_974, "yurnet")
			end
			local v_u_1035 = p_u_928 and (p_u_928.kangwooReview and v_u_4.Heroes.kangwoo)
			if v_u_1035 then
				v_u_1035 = table.find(v_u_974, "kangwoo")
			end
			if v_u_1035 and (p_u_928.satanReview and v_u_4.HunterLooks.kangwoo) then
				v_u_973.hunterLooks = table.clone(v_u_973.hunterLooks or {})
				v_u_973.hunterLooks.kangwoo = true
				v_u_973.giftPasses = table.clone(v_u_973.giftPasses or {})
				v_u_973.giftPasses.satan = true
			end
			if v_u_1030 or (v_u_1031 or (v_u_1035 or (v_u_1032 or (v_u_1033 or v_u_1034)))) then
				local v1036 = v_u_973.settings
				local v1037
				if v_u_1035 then
					v1037 = p_u_928.noSfx
				else
					v1037 = v_u_1035
				end
				v1036.sfx = not v1037
				v_u_973.settings.sfxVolume = 9
				v_u_973.settings.music = false
				v_u_973.settings.ambience = false
				v_u_973.settings.fx = p_u_928.noFx ~= true
				v_u_973.settings.shake = true
				v_u_973.settings.nums = true
				local v1038 = v_u_1034 and "yurnet" or (v_u_1033 and "hanislat" or (v_u_1032 and "jinhyeok" or (v_u_1035 and "kangwoo" or (v_u_1030 and "zephyr" or "frey"))))
				if v_u_1032 or (v_u_1033 or v_u_1034) then
					v_u_973.settings.sfx = p_u_928.noSfx ~= true
					local v1039 = v_u_973.heroes[v1038]
					local v1040 = v_u_973.heroes[v1038].level
					local v1041 = v_u_4.LevelCap
					local v1042 = v_u_973.heroes[v1038]
					v1039.level = math.clamp(v1040, 1, v1041(v1038, v1042))
				end
				local v1043 = v_u_973.heroes[v1038]
				local v1044 = p_u_928.reviewGrade
				local v1045 = tonumber(v1044) or 0
				local v1046 = math.floor(v1045)
				v1043.grade = math.clamp(v1046, 0, 5)
				v_u_973.petId = ""
				v_u_973.settings.cutin = false
			end
			local v1047 = v_u_1028.new
			local v1048 = {
				["mode"] = p_u_928 and (p_u_928.mode or "dummy") or "dummy"
			}
			local v1049
			if p_u_928 then
				v1049 = p_u_928.stage
			else
				v1049 = p_u_928
			end
			v1048.stage = v1049
			local v1050
			if p_u_928 then
				v1050 = p_u_928.diff
			else
				v1050 = p_u_928
			end
			v1048.diff = v1050
			local v1051
			if p_u_928 then
				v1051 = p_u_928.element
			else
				v1051 = p_u_928
			end
			v1048.element = v1051
			local v_u_1052 = v1047(v_u_973, v1048, Random.new(702))
			p_u_860.previewSequence = (p_u_860.previewSequence or 0) + 1
			v_u_1052.id = -702 - p_u_860.previewSequence
			if p_u_928 and (p_u_928.reviewFloor and v_u_1052.mode == "dungeon") then
				local v1053 = p_u_928.reviewFloor
				v_u_1052.wave = math.clamp(v1053, 1, 20)
				v_u_1052:SpawnWave()
			end
			if p_u_928 and p_u_928.appearanceEnemies then
				local v1054 = v_u_1052:Living(2)[1]
				for v1055 = #v_u_1052.units, 1, -1 do
					if v_u_1052.units[v1055].side ~= 2 then
						continue
					end
					table.remove(v_u_1052.units, v1055)
				end
				for v1056, v1057 in ipairs(p_u_928.appearanceEnemies) do
					if v1056 > 4 or not v_u_4.Enemies[v1057 + 1] then
						continue
					end
					local v1058 = v_u_4.DeepCopy(v1054)
					local v1059 = v_u_4.Enemies[v1057 + 1]
					v1058.id = "QA_Enemy_" .. v1056
					v1058.key = nil
					v1058.copiedKey = nil
					v1058.raidBoss = nil
					v1058.rushBoss = nil
					v1058.art = "Enemies"
					v1058.row = v1057
					v1058.name = v1059.name
					v1058.special = v1059.special
					v1058.specialKind = "aoe"
					v1058.circuit = nil
					v1058.normalKind = nil
					v1058.lungeSpecial = nil
					v1058.hits = nil
					v1058.specialDuration = nil
					v1058.element = v1059.element
					v1058.slot = v1056
					v1058.boss = v1057 >= 4
					v1058.maxHp = 10000000
					v1058.hp = v1058.maxHp
					v1058.atk = 0
					v1058.nextAt = 0.9 + v1056 * 0.17
					v1058.pose = "idle"
					v1058.poseAt = 0
					local v1060 = v_u_1052.units
					table.insert(v1060, v1058)
				end
			end
			if p_u_928 and p_u_928.elementDemo then
				v_u_973.elementKeys = 3
				for _, v1061 in ipairs(v_u_1052.units) do
					if v1061.side == 2 then
						v1061.maxHp = 1000000
						v1061.hp = 690000
						v1061.atk = 20
						v1061.nextAt = 100
					else
						v1061.hp = v1061.maxHp * 0.8
						v1061.nextAt = 100
					end
				end
				v_u_1052.time = 19
				v_u_1052.nextBossNuke = 20
			end
			if p_u_928 and p_u_928.rushDemo then
				local v1062 = p_u_928.rushDemo
				local v1063 = v1062.wave or 1
				v_u_1052.wave = math.clamp(v1063, 1, 10)
				v_u_1052:SpawnWave()
				v_u_1052.time = v1062.time or 0
				v_u_1052.waveStartedAt = 0
				v_u_1052.cleared = v_u_1052.wave - 1
				v_u_1052.rushPile = v_u_4.Rush.Pile(v_u_1052.cleared)
				for _, v1064 in ipairs(v_u_1052.units) do
					if v1064.side == 2 then
						v1064.hp = v1064.maxHp * (v1062.hp or 0.45)
						v1064.nextAt = 1000
					else
						v1064.nextAt = 1000
					end
				end
				if v1062.choice then
					v_u_1052.choice = true
					v_u_1052.choiceLeft = 15
					v_u_1052.cleared = v_u_1052.wave
					v_u_1052.rushPile = v_u_4.Rush.Pile(v_u_1052.cleared)
				end
				if v1062.result then
					v_u_1052.cleared = v1062.result == "clear" and 10 or v_u_1052.wave
					v_u_1052.rushPile = v_u_4.Rush.Pile(v_u_1052.cleared)
					v_u_1052.banked = v1062.result == "bank"
					v_u_1052:Finish(v1062.result ~= "lose")
					local v1065 = require(v_u_3.Progression).RewardResult(v_u_973, v_u_1052, Random.new(735))
					v_u_1052.qaResult = {
						["win"] = nil,
						["mode"] = "rush",
						["wave"] = nil,
						["damage"] = 100000,
						["reward"] = nil,
						["time"] = 60,
						["win"] = v_u_1052.win,
						["wave"] = v_u_1052.wave,
						["reward"] = v1065
					}
				end
			end
			if p_u_928 and (p_u_928.secretTrial and (v_u_1052:OfferSecret() and p_u_928.secretTrial == "fight")) then
				v_u_1052:Choose("fight")
			end
			if p_u_928 and p_u_928.enemySkill then
				for _, v1066 in ipairs(v_u_1052.units) do
					if v1066.side ~= 2 then
						continue
					end
					v1066.energy = 100
					v1066.crit = 1
				end
			end
			if p_u_928 and (p_u_928.extractKey and v_u_4.Heroes[p_u_928.extractKey]) then
				local v1067 = v_u_4.Kit(p_u_928.extractKey, true)
				local v1068 = v_u_1052:Living(2)[1]
				v1068.slot = 2
				local v1069 = v_u_4.DeepCopy(v1068)
				v1069.id = "QA_ExtractTarget"
				v1069.slot = 1
				v1069.role = v1067.role
				v1069.lungeSpecial = v1067.lungeSpecial
				v1069.normalKind = v1067.normalKind
				v1069.duration = v1067.duration
				v1069.key = p_u_928.extractKey
				v1069.art = v1067.art
				v1069.row = v1067.row
				v1069.awake = true
				v1069.boss = false
				v1069.hp = 1
				v1069.maxHp = 1
				v1069.atk = 0
				v1069.revived = true
				v1069.special = v1067.special
				v1069.specialKind = v1067.specialKind
				v1069.specialDuration = v1067.specialDuration
				v1069.hits = v1067.hits
				v1069.nextAt = 100
				v1069.status.taunt = {
					["left"] = 100,
					["v"] = 1,
					["source"] = nil,
					["atk"] = 0,
					["tick"] = 0,
					["source"] = v1069.id
				}
				local v1070 = v_u_1052.units
				table.insert(v1070, v1069)
			end
			if p_u_928 and p_u_928.raidDemo then
				v_u_979 = require(v_u_3.StudioRaidPreview).new(v_u_973, p_u_928.raidDemo)
				local v1071, v1072, v1073
				v1071, v_u_973, v1072, v1073 = v_u_979:State()
				p_u_860.raid = v1071
				p_u_860.raidReceivedAt = os.clock()
				v_u_1052 = v1072 or v_u_1052
				v_u_1052.qaResult = v1073
			end
			local v1074
			if p_u_928 then
				v1074 = p_u_928.idleSeconds
			else
				v1074 = p_u_928
			end
			local v1075 = tonumber(v1074) or 0
			local v_u_1076 = math.clamp(v1075, 0, 16)
			if v_u_1076 > 0 then
				for _, v1077 in ipairs(v_u_1052.units) do
					local v1078 = v1077.nextAt or 0
					v1077.nextAt = math.max(v1078, v_u_1076)
					local v1079 = v1077.busy or 0
					v1077.busy = math.max(v1079, v_u_1076)
				end
			end
			if p_u_928 and p_u_928.compareUltimate then
				v_u_1052.petAt = 90
				for _, v1080 in ipairs(v_u_1052.units) do
					v1080.energy = 0
					v1080.nextAt = v1080.id == "H1" and 0.55 or 90
					if v1080.side == 1 then
						local v1081 = v1080.maxHp * 0.76
						v1080.hp = math.floor(v1081)
					else
						v1080.hp = 1000000
						v1080.maxHp = v1080.hp
						v1080.dodge = 0
					end
				end
			end
			local v_u_1082 = {}
			p_u_860.previewToken = v_u_1082
			p_u_860.previewState = true
			p_u_860.previewProfile = v_u_970
			p_u_860.previewLive = nil
			local function v_u_1084() -- name: restore
				-- upvalues: (ref) p_u_860, (copy) v_u_1082, (copy) v_u_976, (copy) v_u_970, (copy) v_u_971, (copy) v_u_972, (copy) v_u_977, (copy) v_u_978
				if p_u_860.previewToken == v_u_1082 then
					local v1083 = p_u_860.previewLive
					p_u_860.previewState = nil
					p_u_860.previewToken = nil
					p_u_860.previewRestore = nil
					p_u_860.Request = v_u_976
					p_u_860.gui:SetAttribute("QA_IsolatedPreview", false)
					p_u_860.p = p_u_860.previewProfile or v_u_970
					p_u_860.b = v_u_971
					p_u_860.result = v_u_972
					p_u_860.social = v_u_977
					p_u_860.raid = v_u_978
					p_u_860.previewProfile = nil
					p_u_860.previewLive = nil
					if v1083 then
						p_u_860:Apply(v1083)
					else
						p_u_860:Request("Sync")
					end
				else
					return
				end
			end
			p_u_860.previewRestore = v_u_1084
			task.delay(p_u_928 and p_u_928.review and 42 or (p_u_928 and (p_u_928.storageDemo or (p_u_928.raidDemo or p_u_928.petDemo)) and 60 or 16), v_u_1084)
			if p_u_928 and (p_u_928.skinTest and p_u_928.commerceDemo == "owned") then
				function p_u_860.Request() end
				local v1085 = os.clock()
				while p_u_860.previewToken == v_u_1082 and (os.clock() - v1085 < 1.25 and v_u_7.SkinOpening(v_u_1052)) do
					task.wait()
				end
				if p_u_860.previewToken ~= v_u_1082 then
					return false
				end
				local v1086 = p_u_860.gui
				local v1087 = (os.clock() - v1085) * 1000
				v1086:SetAttribute("QA_SkinWarmMs", (math.round(v1087)))
			end
			p_u_860.p = v_u_973
			p_u_860.b = v_u_1052:Snapshot(0)
			p_u_860.result = v_u_1052.qaResult
			p_u_860.lastSeq = 0
			p_u_860.gui:SetAttribute("QA_IsolatedPreview", true)
			if p_u_928.teamDemo then
				p_u_860.selectedHunter = v_u_974[1]
				p_u_860.inspectTeamSlot = 1
				p_u_860.gui:SetAttribute("QA_Formation", table.concat(v_u_973.teams[1], ","))
			end
			function p_u_860.Request(_, p1088, p1089, p1090, p1091)
				-- upvalues: (copy) p_u_928, (ref) v_u_1052, (copy) v_u_1028, (ref) v_u_973, (ref) p_u_860, (ref) v_u_979, (ref) v_u_3, (ref) v_u_981, (ref) v_u_4, (ref) v_u_980, (copy) v_u_1000
				if p1088 == "Sync" then
					if p1090 then
						p1090({})
					end
					return
				elseif p_u_928 and (p_u_928.routeAudit and p1088 == "Start") then
					v_u_1052 = v_u_1028.new(v_u_973, p1089, Random.new(702))
					local v1092 = p_u_860
					v1092.previewSequence = v1092.previewSequence + 1
					v_u_1052.id = -702 - p_u_860.previewSequence
					p_u_860.b = v_u_1052:Snapshot(0)
					p_u_860.result = nil
					p_u_860:HUD()
					p_u_860.gui:SetAttribute("QA_ModeLaunch", v_u_1052.mode)
					if p1090 then
						p1090({})
					end
					return
				elseif v_u_979 then
					local v1093 = p1089 or {}
					local v1094, v1095
					if p1088:sub(1, 4) == "Raid" then
						v1094, v1095 = v_u_979:Handle(p1088, v1093)
					else
						if p1088 ~= "Setting" then
							p_u_860:Toast("ISOLATED RAID PREVIEW / NO LIVE REQUESTS")
							return
						end
						local v1096
						v1096, v1095 = v_u_979.manager:Control(v_u_979.sessions[v_u_979.players[1]], v_u_979.players[1], p1088, v1093)
						if v1096 then
							local v1097
							v1097, v1095 = require(v_u_3.Progression).Apply(v_u_973, p1088, v1093, Random.new(812), os.time())
							v1094 = v1097 ~= nil
							if v1097 then
								v_u_973 = v1097
								v_u_979.sessions[v_u_979.players[1]].p = v1097
								if v1093.key == "raidAuto" then
									local v1098 = v_u_979.manager.rooms[v_u_979.sessions[v_u_979.players[1]].raidRoom]
									if v1098 then
										v_u_979.manager:SetAuto(v1098, v1097.settings.raidAuto)
									end
								end
							end
						else
							v1094 = false
						end
					end
					local v1099, v1100, v1101, v1102 = v_u_979:State()
					p_u_860.raid = v1099
					p_u_860.raidReceivedAt = os.clock()
					v_u_973 = v1100
					p_u_860.p = v_u_973
					if v1101 then
						v_u_1052 = v1101
						p_u_860.b = v_u_1052:Snapshot(0)
					end
					p_u_860.result = v1102
					p_u_860:HUD()
					p_u_860.gui:SetAttribute("QA_RaidAction", p1088)
					p_u_860.gui:SetAttribute("QA_RaidOK", v1094)
					if v1094 then
						if p1090 then
							p1090({})
							return
						end
					else
						p_u_860:Toast(tostring(v1095), true)
					end
					return
				elseif p_u_928 and p_u_928.sealedDemo then
					local v1103 = p_u_860.social.trade
					if p1088 == "TradeOffer" and v1103.id then
						local v1104 = require(v_u_3.MarketItems).DirectQuote(v_u_973, p1089.item)
						assert(v1104)
						v1103.offers[1] = p1089.remove and {} or { v1104 }
						v1103.version = v1103.version + 1
					else
						if p1088 ~= "UseFighter" or v1103.id then
							return
						end
						local v1105, v1106 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089, Random.new(23), os.time())
						if not v1105 then
							p_u_860:Toast(tostring(v1106), true)
							return
						end
						p_u_860.p = v1105
						v_u_973 = v1105
						p_u_860.gui:SetAttribute("QA_Bound", v1106.bound)
					end
					if p1090 then
						p1090({})
					end
					return
				elseif p_u_928 and (p_u_928.secretTrial and p1088 == "Choose") then
					if v_u_1052:ResolveSecret(v_u_973, p1089) then
						p_u_860.gui:SetAttribute("QA_Trial", p1089.choice .. (v_u_973.settings.secretAuto and "/auto" or (v_u_973.settings.secretSkip and "/skip" or "/once")))
						p_u_860.b = v_u_1052:Snapshot(0)
						p_u_860:HUD()
						if p1090 then
							p1090({})
						end
					end
					return
				elseif p_u_928 and (p_u_928.rushDemo and p1088 == "Choose") then
					if v_u_1052:Choose(p1089.choice) then
						p_u_860.b = v_u_1052:Snapshot(0)
						p_u_860:HUD()
						if p1090 then
							p1090({})
						end
					end
					return
				else
					if p_u_928 and p_u_928.commerceDemo then
						if p1088 == "GiftPick" then
							if p1090 then
								p1090({
									["product"] = require(v_u_3.CommerceRules).Find(require(v_u_3.CommerceCatalog).gifts, p1089.key).id
								})
							end
							return
						end
						if p1088 == "GiftSend" then
							local v1107 = require(v_u_3.CommerceRules)
							local v1108 = v1107.Vouchers(v_u_973, p1089.key)[1]
							local v1109, v1110 = v1107.Prepare(v_u_973, v1108, p1089.userId, os.time(), "qa_transfer_" .. tostring(v1108))
							if v1109 then
								v_u_973 = v1109
								local v1111 = v1107.Receive
								local v1112 = v_u_981
								local v1113 = os.time
								v_u_981 = assert(v1111(v1112, v1110, v1113()))
								p_u_860.p = v_u_973
								if v1110.key == "gp_lucky" then
									p_u_860.gui:SetAttribute("QA_LuckyRecipient", v_u_981.luckyUntil)
								end
								p_u_860.gui:SetAttribute("QA_GiftDelivered", (v1110.key == "gp_blue2" and v_u_4.BlueGems(v_u_981, 10) == 20 or (v1110.key == "gp_lucky" or v1110.key == "gp_satan" and v_u_981.giftPasses.satan == true)) and true or ((v_u_981.giftPasses.autoskip == true or v_u_981.giftPasses.crownDuo and v_u_981.paidGems == 2500) and true or false))
								if p1090 then
									p1090({})
								end
							else
								p_u_860:Toast(v1110, true)
							end
						end
						if p1088 == "Summon" or (p1088 == "Setting" or (p1088 == "VipDaily" or (p1088 == "GiftRedeem" or (p1088 == "Code" or (p1088 == "HunterLook" or (p1088 == "ProfileFrame" or p1088 == "AutoEquipBest")))))) then
							local v1114, v1115 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089 or {}, Random.new(727), os.time())
							p_u_860.gui:SetAttribute("QA_CommerceAction", p1088)
							p_u_860.gui:SetAttribute("QA_CommerceOK", v1114 ~= nil)
							if v1114 then
								v_u_973 = v1114
								p_u_860.p = v_u_973
								p_u_860:HUD()
								if v1115.units then
									p_u_860:SummonResult(v1115.units)
									return
								end
								if p1090 then
									p1090(v1115)
									return
								end
							else
								if p1091 then
									p1091(v1115)
									return
								end
								p_u_860:Toast(v1115, true)
							end
							return
						end
					end
					if p_u_928 and (p_u_928.guildDemo and p1088:sub(1, 5) == "Guild") then
						local v1116 = p1089 or {}
						local v1117 = true
						local v1118 = {
							["message"] = "ISOLATED GUILD PREVIEW"
						}
						if p1088 == "GuildCreate" then
							local v1119 = v1116.name
							if type(v1119) == "string" and (#v1116.name >= 3 and (#v1116.name <= 18 and (v1116.name:match("^[%w _%-]+$") and v_u_973.gems >= 3000))) then
								v_u_973.guildId = "99999995"
								local v1120 = v_u_973
								v1120.gems = v1120.gems - 3000
								v_u_980.name = v1116.name:upper()
								v_u_980.style = require(v_u_3.GuildStyle).Normalize(v1116.style)
								p_u_860.social.guild = v_u_980
							else
								v1117 = false
								v1118 = "INVALID NAME OR NOT ENOUGH GEMS"
							end
						elseif p1088 == "GuildJoin" then
							v_u_973.guildId = "99999995"
							p_u_860.social.guild = v_u_980
						elseif p1088 == "GuildLeave" then
							v_u_973.guildId = ""
							p_u_860.social.guild = nil
						elseif p1088 == "GuildCheckIn" or (p1088 == "GuildQuestClaim" or (p1088 == "GuildBossClaim" or p1088 == "GuildShop")) then
							local v1121 = v_u_4.DeepCopy(v1116)
							v1121.week = v_u_980.week
							local v1122
							if p1088 == "GuildBossClaim" and v_u_980.damage >= 30000000 then
								local v1123 = v_u_980.damageBy
								local v1124 = v_u_973.userId
								v1122 = (v1123[tostring(v1124)] or 0) > 0
							else
								v1122 = false
							end
							v1121.ready = v1122
							if p1088 == "GuildQuestClaim" then
								for _, v1125 in ipairs(v_u_4.GuildQuests) do
									if v1125.stat ~= v1116.quest then
										continue
									end
									v1121.ready = (v_u_980.progress[v1125.stat] or 0) >= v1125.goal
								end
							end
							local v1126
							v1126, v1118 = require(v_u_3.Progression).Apply(v_u_973, p1088, v1121, Random.new(726), os.time())
							v1117 = v1126 ~= nil
							if v1126 then
								v_u_973 = v1126
								if p1088 == "GuildCheckIn" then
									local v1127 = v_u_980
									v1127.xp = v1127.xp + 10
								end
							end
						elseif p1088 ~= "GuildRefresh" and (p1088 ~= "GuildBrowse" and p1088 ~= "GuildFind") then
							v1117 = false
							v1118 = "GUILD BATTLES ARE DISABLED IN THIS UI PREVIEW"
						end
						p_u_860.p = v_u_973
						p_u_860.gui:SetAttribute("QA_GuildAction", p1088)
						p_u_860.gui:SetAttribute("QA_GuildOK", v1117)
						p_u_860.gui:SetAttribute("QA_GuildGems", v_u_973.gems)
						p_u_860.gui:SetAttribute("QA_GuildTokens", v_u_973.guildTokens)
						p_u_860.gui:SetAttribute("QA_GuildEmblem", v_u_980.style.icon)
						if v1117 then
							p_u_860:HUD()
							if p1090 then
								p1090(v1118)
								return
							end
						else
							p_u_860:Toast(v1118, true)
						end
						return
					elseif p_u_928 and (p_u_928.workshopDemo or p_u_928.teamDemo) and ({
						["Team"] = true,
						["TeamRemove"] = true,
						["TeamSlot"] = true,
						["HunterGrade"] = true,
						["AutoSell"] = true,
						["UpgradeGear"] = true,
						["LimitBreakGear"] = true,
						["Equip"] = true,
						["SellGear"] = true,
						["Cook"] = true,
						["Food"] = true,
						["BondFocus"] = true,
						["BondTitle"] = true,
						["CrestRoll"] = true,
						["CrestChoice"] = true,
						["Reforge"] = true,
						["ReforgeChoice"] = true,
						["CraftGear"] = true,
						["CraftHero"] = true,
						["CraftMedal"] = true
					})[p1088] then
						local v1128, v1129 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089 or {}, p1088 == "Reforge" and v_u_1000 or Random.new(725), os.time())
						if p_u_928.teamDemo and v1128 then
							p_u_860.gui:SetAttribute("QA_Formation", table.concat(v1128.teams[1], ","))
						end
						p_u_860.gui:SetAttribute("QA_WorkshopAction", p1088)
						p_u_860.gui:SetAttribute("QA_WorkshopOK", v1128 ~= nil)
						if v1128 and v1129.equippedKey then
							v_u_1052:SetCrest(v1129.equippedKey, v1128.heroes[v1129.equippedKey].crest)
							p_u_860.b = v_u_1052:Snapshot(0)
						end
						if v1128 then
							v_u_973 = v1128
							p_u_860.p = v_u_973
							p_u_860:HUD()
							if p1090 then
								p1090(v1129)
								return
							end
						else
							if p1091 then
								p1091(v1129)
								return
							end
							p_u_860:Toast(v1129, true)
						end
						return
					elseif p_u_928 and (p_u_928.awakenDemo and p1088 == "Awaken") then
						local v1130, v1131 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089 or {}, Random.new(732), os.time())
						if v1130 then
							v_u_973 = v1130
							p_u_860.p = v_u_973
							v_u_1052:QueueAwakening(v1131.awakened)
							p_u_860:HUD()
							p_u_860:AwakenReveal(v1131.awakened)
						else
							p_u_860:Toast(v1131, true)
						end
					else
						if p_u_928 and (p_u_928.petDemo and p1088 == "PetCapsule") then
							p1089.paidAllowed = p_u_860.paidRandomAllowed == true
						end
						if p_u_928 and (p_u_928.petDemo and (p1088 == "PetCapsule" or (p1088 == "PetSkinEquip" or (p1088 == "PetSkinHide" or (p1088 == "Hatch" or (p1088 == "PetEquip" or (p1088 == "PetLock" or (p1088 == "PetFuse" or (p1088 == "PetStarSwap" or (p1088 == "PetSell" or (p1088 == "PetAutoSell" or p1088 == "PetShine"))))))))))) then
							local v1132, v1133 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089 or {}, Random.new(723), os.time())
							p_u_860.gui:SetAttribute("QA_PetAction", p1088)
							p_u_860.gui:SetAttribute("QA_PetOK", v1132 ~= nil)
							if v1132 then
								v_u_973 = v1132
								p_u_860.p = v_u_973
								p_u_860:HUD()
								if p1090 then
									p1090(v1133)
									return
								end
							else
								p_u_860:Toast(v1133, true)
							end
							return
						elseif p_u_928 and (p_u_928.settingsDemo and p1088 == "Setting") then
							local v1134, v1135 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089 or {}, Random.new(721), os.time())
							if v1134 then
								v_u_973 = v1134
								p_u_860.p = v_u_973
								v_u_1052.auto = v_u_973.settings.auto
								v_u_1052.secretSkip = v_u_973.settings.secretSkip
								v_u_1052.secretAuto = v_u_973.settings.secretAuto
								v_u_1052.rushAuto = v_u_973.settings.rushAuto ~= false
								v_u_1052.speed = v_u_973.settings.speed
								v_u_1052.resetAt = v_u_973.settings.waveReset or 0
								p_u_860.b = v_u_1052:Snapshot(0)
								p_u_860:HUD()
								p_u_860.gui:SetAttribute("QA_SettingKey", p1089.key)
								p_u_860.gui:SetAttribute("QA_SettingValue", p1089.value)
								if p1090 then
									p1090(v1135)
									return
								end
							else
								p_u_860:Toast(v1135, true)
							end
							return
						elseif p_u_928 and (p_u_928.storageDemo and (p1088 == "ClaimStoredGear" or p1088 == "SellGear")) then
							local v1136, v1137 = require(v_u_3.Progression).Apply(v_u_973, p1088, p1089 or {}, Random.new(720), os.time())
							p_u_860.gui:SetAttribute("QA_StorageAction", p1088)
							p_u_860.gui:SetAttribute("QA_StorageOK", v1136 ~= nil)
							p_u_860.gui:SetAttribute("QA_StorageMessage", v1136 and v1137.message or tostring(v1137))
							if v1136 then
								v_u_973 = v1136
								p_u_860.p = v_u_973
								p_u_860:HUD()
								if p1090 then
									p1090(v1137)
									return
								end
							else
								p_u_860:Toast(v1137, true)
							end
						else
							p_u_860:Toast("ISOLATED PREVIEW / YOUR SAVE IS UNCHANGED", true)
						end
					end
				end
			end
			local function v1138()
				-- upvalues: (ref) p_u_860
				p_u_860:HUD()
			end
			local v1139, v1140 = pcall(v1138)
			if not v1139 then
				v_u_1084()
				error(v1140)
			end
			task.spawn(function()
				-- upvalues: (copy) p_u_928, (copy) v_u_1076, (ref) p_u_860, (copy) v_u_1082, (ref) v_u_1052, (copy) v_u_974, (ref) v_u_4, (ref) v_u_973, (ref) v_u_979, (ref) v_u_3, (copy) v_u_1030, (copy) v_u_1031, (copy) v_u_1035, (copy) v_u_1032, (copy) v_u_1033, (copy) v_u_1034, (copy) v_u_1084
				local v1141 = os.clock()
				local v1142 = os.clock() + (p_u_928 and (p_u_928.review or p_u_928.commerceDemo) and 40 or (p_u_928 and (p_u_928.storageDemo or (p_u_928.raidDemo or p_u_928.petDemo)) and 58 or (p_u_928 and p_u_928.freezeAt and 30 or 14)))
				local v1143 = 1
				local v1144
				if p_u_928 and p_u_928.compareUltimate then
					v1144 = 2.25
				else
					local v1145 = v_u_1076
					v1144 = math.max(0.6, v1145)
				end
				local v1146 = Random.new(p_u_928 and p_u_928.reviewSeed or 1234)
				local v1147 = Random.new(p_u_928 and p_u_928.reviewSeed or 1234)
				while os.clock() < v1142 and (p_u_860.gui.Parent and p_u_860.previewToken == v_u_1082) do
					if p_u_928 and (p_u_928.compareUltimate and v_u_1052.time >= 0.6) then
						v_u_1052:Find("H1").nextAt = 90
					end
					if not (p_u_928 and (p_u_928.rushDemo or (p_u_928.raidDemo or p_u_928.storyReview))) and (v1144 <= v_u_1052.time and v1143 <= #v_u_974) then
						local v1148 = v_u_1052:Find("H" .. v1143)
						v1148.energy = 100
						if v_u_1052:Special(v1148) then
							v1143 = v1143 + 1
							v1144 = v_u_1052.time + 2.6
						end
					end
					if p_u_928 and (p_u_928.freezeAt and v_u_1052.time >= p_u_928.freezeAt) then
						v_u_1052.paused = true
					end
					if p_u_928 and p_u_928.storageDemo then
						v_u_1052.lootBlocked = not v_u_4.CanFarmGear(v_u_973)
					end
					if v_u_979 then
						v_u_979:Step(0.05)
						local v1149, v1150, v1151, v1152 = v_u_979:State()
						p_u_860.raid = v1149
						p_u_860.raidReceivedAt = os.clock()
						v_u_973 = v1150
						p_u_860.p = v_u_973
						if v1151 then
							v_u_1052 = v1151
						end
						p_u_860.result = v1152
					else
						v_u_1052:Step(0.05)
					end
					p_u_860.gui:SetAttribute("QA_PreviewTime", v_u_1052.time)
					if p_u_928 and (p_u_928.storyReview and not v_u_1052.rewarded) then
						local v1153 = require(v_u_3.Progression)
						v1153.ClaimSecretTrial(v_u_973, v_u_1052, v1146)
						v1153.CrestDrops(v_u_973, v_u_1052, v1147)
						v1153.StoryDrops(v_u_973, v_u_1052, v1146, p_u_860.gearDropRules)
						if v_u_1052.pendingWaveReward then
							v_u_1052.pendingWaveReward = false
							v1153.RewardWave(v_u_973, v_u_1052, v1146, p_u_860.gearDropRules)
						end
						if v_u_1052.done then
							v_u_1052.rewarded = true
							local v1154 = v1153.RewardResult(v_u_973, v_u_1052, v1146)
							local v1155 = p_u_860
							local v1156 = {
								["mode"] = v_u_1052.mode,
								["win"] = v_u_1052.win,
								["wave"] = v_u_1052.wave,
								["reward"] = v1154
							}
							local v1157 = v_u_1052.time
							v1156.time = math.floor(v1157)
							local v1158 = v_u_1052.totalDamage
							v1156.damage = math.floor(v1158)
							v1155.result = v1156
							p_u_860.gui:SetAttribute("QA_StoryLoot", #(v_u_1052.storyLoot or {}))
						end
					end
					if p_u_928 and p_u_928.extractKey then
						for _, v1159 in ipairs(v_u_1052.units) do
							if not v1159.summoned or v1159.qaSpecial then
								continue
							end
							v1159.energy = 100
							v1159.busy = 0
							if not v_u_1052:Special(v1159) then
								continue
							end
							v1159.qaSpecial = true
						end
					end
					p_u_860.b = v_u_1052:Snapshot(0)
					p_u_860:HUD()
					if v_u_1030 or (v_u_1031 or (v_u_1035 or (v_u_1032 or (v_u_1033 or v_u_1034)))) then
						local v1160 = v1141 + 0.05
						local v1161 = os.clock() - 0.1
						v1141 = math.max(v1160, v1161)
						local v1162 = task.wait
						local v1163 = v1141 - os.clock()
						v1162((math.max(0, v1163)))
					else
						task.wait(0.05)
					end
				end
				v_u_1084()
			end)
			return true
		end
	end
	return p_u_860
end
function v_u_16.BindController(p_u_1164, p_u_1165, p_u_1166) -- name: BindController
	-- upvalues: (copy) v_u_5
	local v_u_1167 = false
	local function v1170(p1168) -- name: switch
		-- upvalues: (ref) v_u_1167, (copy) p_u_1166
		local v1169 = p1168.Name:match("^Gamepad") ~= nil
		if v_u_1167 == v1169 then
			return
		else
			v_u_1167 = v1169
			if v1169 then
				p_u_1166:EnableGamepadCursor(nil)
			else
				p_u_1166:DisableGamepadCursor()
			end
		end
	end
	local v_u_1171 = p_u_1165.LastInputTypeChanged:Connect(v1170)
	local v_u_1177 = p_u_1165.InputBegan:Connect(function(p1172, p1173)
		-- upvalues: (copy) p_u_1165, (copy) p_u_1164, (ref) v_u_5
		if p1173 or (p1172.KeyCode ~= Enum.KeyCode.ButtonB or p_u_1165:GetFocusedTextBox()) then
			return
		elseif p_u_1164.overlay and not (p_u_1164.busy or (p_u_1164.summonScene or p_u_1164.summonBusy)) then
			if p_u_1164.p and (p_u_1164.p.onboarding and not p_u_1164.p.onboarding.done) then
				return
			else
				local v1174 = p_u_1164.overlay:FindFirstChild("ReferenceBody", true)
				if v1174 then
					local v1175 = v1174:FindFirstChild("NavBack") or v1174:FindFirstChild("Close")
					local v1176 = v1175 and v1175.Visible
					if v1176 then
						v1176 = v1175:FindFirstChildWhichIsA("GuiButton", true)
					end
					if v1176 and (v1176.Visible and v_u_5.Actions[v1176]) then
						v_u_5.Actions[v1176]()
					end
				end
			end
		else
			return
		end
	end)
	p_u_1164.gui.Destroying:Once(function()
		-- upvalues: (copy) v_u_1171, (copy) v_u_1177, (ref) v_u_1167, (copy) p_u_1166
		v_u_1171:Disconnect()
		v_u_1177:Disconnect()
		if v_u_1167 then
			p_u_1166:DisableGamepadCursor()
		end
	end)
	local v1178 = p_u_1165:GetLastInputType().Name:match("^Gamepad") ~= nil
	if v_u_1167 ~= v1178 then
		v_u_1167 = v1178
		if v1178 then
			p_u_1166:EnableGamepadCursor(nil)
		else
			p_u_1166:DisableGamepadCursor()
		end
	end
end
function v_u_16.Start(p1179) -- name: Start
	-- upvalues: (copy) v_u_16
	local v1180 = v_u_16
	local v1181 = setmetatable({
		["views"] = nil,
		["numbers"] = nil,
		["lastSeq"] = 0,
		["views"] = {},
		["numbers"] = {}
	}, v1180):Mount(p1179)
	v1181:BindController(game:GetService("UserInputService"), game:GetService("GamepadService"))
	return v1181
end
require(v_u_3.CommerceView).Attach(v_u_16)
require(v_u_3.HuntersView).Attach(v_u_16)
require(v_u_3.TeamUpsView).Attach(v_u_16)
require(v_u_3.GuildView).Attach(v_u_16)
require(v_u_3.InventoryView).Attach(v_u_16)
require(v_u_3.HubView).Attach(v_u_16)
require(v_u_3.OnboardingView).Attach(v_u_16)
require(v_u_3.BattleStatsView).Attach(v_u_16)
require(v_u_3.MobileHunterView).Attach(v_u_16)
require(v_u_3.MobileMenus).Attach(v_u_16)
require(v_u_3.MobileEquipment).Attach(v_u_16)
require(v_u_3.DropRatesView).Attach(v_u_16)
require(v_u_3.GearDropView).Attach(v_u_16)
require(v_u_3.AutoSalvageView).Attach(v_u_16)
require(v_u_3.MobileUtilities).Attach(v_u_16)
require(v_u_3.MobileSummon).Attach(v_u_16)
require(v_u_3.MobileHUD).Attach(v_u_16)
require(v_u_3.GearStorageView).Attach(v_u_16)
require(v_u_3.ModeSelectView).Attach(v_u_16)
require(v_u_3.ReferenceMenus).Attach(v_u_16)
require(v_u_3.PlayMenus).Attach(v_u_16)
require(v_u_3.UtilityMenus).Attach(v_u_16)
require(v_u_3.TradeMenus).Attach(v_u_16)
require(v_u_3.SocialMenus).Attach(v_u_16)
require(v_u_3.RewardsMenus).Attach(v_u_16)
require(v_u_3.PetsMenus).Attach(v_u_16)
require(v_u_3.CrestsMenus).Attach(v_u_16)
require(v_u_3.SmithMenus).Attach(v_u_16)
require(v_u_3.GrowthMenus).Attach(v_u_16)
require(v_u_3.ShopMenus).Attach(v_u_16)
require(v_u_3.RobuxShopMenus).Attach(v_u_16)
require(v_u_3.AuctionMenus).Attach(v_u_16)
require(v_u_3.SummonMenus).Attach(v_u_16)
require(v_u_3.RushMenus).Attach(v_u_16)
require(v_u_3.RaidMenus).Attach(v_u_16)
v_u_9.Attach(v_u_16)
require(v_u_3.EggHatch).Attach(v_u_16)
require(v_u_3.TutorialView).Attach(v_u_16)
return v_u_16
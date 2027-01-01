-- Path : ReplicatedStorage.ManhwaPixel.NYMenu
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.MenuKit)
local v_u_4 = require(v_u_1.Widgets)
local v5 = v_u_1.NYLastHour
local v_u_6 = require(v5.DialUI)
local v_u_7 = require(v5.Config)
local v_u_8 = require(v5.Rewards)
local v_u_9 = require(v5.Encounter).tiers
local v_u_10 = require(v5.Media)
local v_u_11
if v_u_7.preview == true and v_u_7.openAt == nil then
	v_u_11 = game:GetService("RunService"):IsStudio()
else
	v_u_11 = false
end
local v_u_12
if v_u_11 then
	v_u_12 = v_u_8.new(1800000000, v_u_7.rates) or nil
else
	v_u_12 = nil
end
local v_u_13 = {}
local function v_u_15(p14) -- name: hex
	return Color3.fromHex(p14)
end
local v_u_16 = Color3.fromHex("122849")
local v_u_17 = Color3.fromHex("08152C")
local v_u_18 = Color3.fromHex("4888BA")
local v_u_19 = Color3.fromHex("F8FDFF")
local v_u_20 = Color3.fromHex("B9D0E7")
local v_u_21 = Color3.fromHex("69EAFF")
local v_u_22 = Color3.fromHex("FFDB83")
local v_u_23 = Color3.fromHex("FF96CB")
local v_u_24 = Color3.fromHex("119573")
local v_u_25 = Color3.fromHex("CE425E")
local v_u_26 = Color3.fromHex("2E6EB6")
local v_u_27 = Color3.fromHex("78FF9D")
local v_u_28 = Enum.TextXAlignment.Center
local function v_u_31(p29, p30) -- name: tierName
	return (p29.gui:GetAttribute("ThaiText") == true and { "\224\184\157\224\184\182\224\184\129\224\184\139\224\185\137\224\184\173\224\184\161", "\224\184\163\224\184\178\224\184\149\224\184\163\224\184\181", "\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\135\224\184\132\224\184\183\224\184\153" } or { "PRACTICE", "NIGHT", "MIDNIGHT" })[p30]
end
local v_u_32 = { 200000, 375000, 525000 }
local function v_u_41(p_u_33, p_u_34, p_u_35) -- name: watchStatus
	-- upvalues: (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_2
	local v_u_36 = p_u_33.overlay
	v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
	local v_u_37
	if v_u_12 == nil then
		v_u_37 = false
	else
		v_u_37 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
	end
	p_u_35(v_u_37)
	if not v_u_11 and v_u_36 then
		local function v_u_40() -- name: update
			-- upvalues: (copy) v_u_36, (copy) p_u_33, (copy) p_u_34, (ref) v_u_2, (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_11, (ref) v_u_37, (copy) p_u_35, (copy) v_u_40
			if v_u_36 == p_u_33.overlay and (p_u_34.Parent and p_u_34:IsDescendantOf(v_u_36)) then
				local v38 = v_u_2.SummonNow()
				v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
				local v39
				if v_u_12 == nil then
					v39 = false
				else
					v39 = v_u_12.active(v_u_11 and v_u_12.opens or (v38 or v_u_2.SummonNow()))
				end
				if v39 ~= v_u_37 then
					v_u_37 = v39
					p_u_35(v39)
				end
				if not v_u_12 or v38 < v_u_12.closes then
					task.delay(1, v_u_40)
				end
			end
		end
		task.delay(1, v_u_40)
	end
end
local function v_u_50(p42, p43, p44, p45, p46, p47, p48) -- name: panel
	-- upvalues: (copy) v_u_4, (copy) v_u_16, (copy) v_u_18, (copy) v_u_17
	local v49 = v_u_4.Frame(p42, p43, p44, p45, p46, p47, p48 or v_u_16)
	v_u_4.Frame(v49, "Edge", 0, 0, p46, 3, v_u_18)
	v_u_4.Frame(v49, "Base", 0, p47 - 3, p46, 3, v_u_17)
	return v49
end
local function v_u_58(p51, p52, p53, p54, p55, p56) -- name: image
	-- upvalues: (copy) v_u_10
	local v57 = Instance.new("ImageLabel")
	v57.Name = p52
	v57.BackgroundTransparency = 1
	v57.Size = UDim2.fromOffset(p55, p56)
	v57.Position = UDim2.fromOffset(p53, p54)
	v57.ZIndex = p51.ZIndex + 1
	v57.Parent = p51
	v_u_10.frame(v57, p52, 0)
	return v57
end
local v_u_59 = { "portrait", "ny_epoch", "ny_dawn" }
local v_u_60 = {
	["ny_aster"] = 1,
	["ny_epoch"] = 2,
	["ny_dawn"] = 3
}
local v_u_61 = v_u_8.rateSheet(v_u_7.rates)
local v_u_62 = v_u_8.bonus
local v_u_63 = {
	["ore"] = { "FORGE ORE", "\224\185\129\224\184\163\224\185\136\224\184\149\224\184\181\224\184\154\224\184\167\224\184\129" },
	["scroll_m"] = { "XP SCROLL M", "\224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 EXP \224\184\129\224\184\165\224\184\178\224\184\135" },
	["scroll_l"] = { "XP SCROLL L", "\224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 EXP \224\185\131\224\184\171\224\184\141\224\185\136" },
	["crest"] = { "CREST TOKEN", "\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\149\224\184\163\224\184\178" },
	["elementkey"] = { "ELEMENTAL KEY", "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\152\224\184\178\224\184\149\224\184\184" }
}
local function v_u_69(p64, p65) -- name: item
	-- upvalues: (copy) v_u_63
	if type(p65) ~= "string" then
		return (p64.gui:GetAttribute("ThaiText") == true and { "\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140 (\224\184\156\224\184\153\224\184\182\224\184\129)", "\224\184\132\224\184\151\224\184\178\224\184\170\224\184\180\224\185\137\224\184\153\224\184\162\224\184\184\224\184\132", "\224\185\130\224\184\165\224\185\136\224\184\163\224\184\184\224\185\136\224\184\135\224\184\173\224\184\163\224\184\184\224\184\147" } or { "ASTER (SEALED)", "EPOCH SCEPTER", "DAWN AEGIS" })[p65]
	end
	local v66 = v_u_63[p65]
	local v67 = v66[1]
	local v68 = v66[2]
	if p64.gui:GetAttribute("ThaiText") == true then
		v67 = v68 or v67
	end
	return v67
end
local function v_u_83(p70, p71, p72, p73, p74) -- name: icon
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_59, (copy) v_u_58, (copy) v_u_10
	local v75 = type(p71) == "number"
	local v76 = v75 and 5 or v_u_2.ItemTier[p71]
	local v77 = v_u_4.ItemTile(p70, p72, p73, p74, v76)
	local v78 = v77.Parent
	local v79 = "LastHourItem"
	local v80
	if v75 then
		v80 = v_u_59[p71] or p71
	else
		v80 = p71
	end
	v78:SetAttribute(v79, v80)
	v77.Parent:SetAttribute("LastHourRank", v76)
	local v81
	if v75 then
		v81 = v_u_58(v77, v_u_59[p71], 0, 0, p74, p74)
		if p71 == 1 then
			v81:SetAttribute("PortraitCrop", true)
			v_u_10.portrait(v81, false)
		end
	elseif p71 == "elementkey" then
		v81 = v_u_4.Icon(v77, v_u_2.Assets.ElementKey, 0, 0, 0, p74)
	else
		v81 = v_u_4.Icon(v77, v_u_2.Assets.ItemsPrestige, v_u_2.ItemArtwork[p71], 0, 0, p74)
	end
	v81.AnchorPoint = Vector2.new(0.5, 0.5)
	v81.Position = UDim2.fromScale(0.5, 0.5)
	local v82 = p71 == "elementkey" and 1.32 or 0.96
	v77.ClipsDescendants = true
	v81.Size = UDim2.fromScale(v82, v82)
	return v77.Parent
end
local v_u_84 = {
	["THE LAST HOUR IS CLOSED"] = "\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161\224\184\155\224\184\181\224\185\131\224\184\171\224\184\161\224\185\136\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167",
	["SELECT A VALID TIER"] = "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135",
	["EQUIP FOUR HUNTERS"] = "\224\184\136\224\184\177\224\184\148\224\184\151\224\184\181\224\184\161\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140\224\185\131\224\184\171\224\185\137\224\184\132\224\184\163\224\184\154 4 \224\184\132\224\184\153",
	["FINISH YOUR CURRENT BATTLE FIRST"] = "\224\184\136\224\184\154\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\184\155\224\184\177\224\184\136\224\184\136\224\184\184\224\184\154\224\184\177\224\184\153\224\184\129\224\185\136\224\184\173\224\184\153",
	["LEAVE YOUR CURRENT PARTY FIRST"] = "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\129\224\185\136\224\184\173\224\184\153",
	["BATTLE CHANGED"] = "\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\185\129\224\184\165\224\185\137\224\184\167",
	["WAIT FOR AN OPEN SEAL"] = "\224\184\163\224\184\173\224\184\156\224\184\153\224\184\182\224\184\129\224\185\128\224\184\155\224\184\180\224\184\148\224\184\129\224\185\136\224\184\173\224\184\153",
	["SPECIAL IS NOT READY"] = "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161",
	["FREE GEAR STORAGE FIRST"] = "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\151\224\184\181\224\185\136\224\184\167\224\185\136\224\184\178\224\184\135\224\185\131\224\184\153\224\184\138\224\185\136\224\184\173\224\184\135\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\129\224\185\136\224\184\173\224\184\153",
	["NO PENDING GEAR"] = "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\163\224\184\173\224\184\163\224\184\177\224\184\154",
	["PLEASE WAIT FOR YOUR CURRENT REQUEST"] = "\224\184\163\224\184\173\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\184\170\224\184\177\224\184\129\224\184\132\224\184\163\224\184\185\224\185\136",
	["CONNECTION INTERRUPTED. TRY AGAIN."] = "\224\184\129\224\184\178\224\184\163\224\185\128\224\184\138\224\184\183\224\185\136\224\184\173\224\184\161\224\184\149\224\185\136\224\184\173\224\184\130\224\184\177\224\184\148\224\184\130\224\185\137\224\184\173\224\184\135 \224\184\165\224\184\173\224\184\135\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135"
}
local function v_u_91(p_u_85, p86) -- name: start
	-- upvalues: (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_2, (copy) v_u_84
	v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
	local v87
	if v_u_12 == nil then
		v87 = false
	else
		v87 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
	end
	if v87 then
		if p_u_85.riftBattle or p_u_85.b and (not p_u_85.b.done and p_u_85.b.mode ~= "infinite") then
			p_u_85:Toast(p_u_85.gui:GetAttribute("ThaiText") == true and v_u_84["FINISH YOUR CURRENT BATTLE FIRST"] or "FINISH YOUR CURRENT BATTLE FIRST", true)
			return
		elseif #(p_u_85.p.teams[p_u_85.p.teamSlot] or {}) == 4 then
			local v_u_88 = p_u_85.overlay
			p_u_85:Request("NyeStart", {
				["tier"] = p86
			}, function()
				-- upvalues: (copy) p_u_85, (copy) v_u_88
				if p_u_85.overlay == v_u_88 then
					p_u_85:Close()
				end
				p_u_85.shownResult = nil
				p_u_85.shownChoice = nil
			end, function(p89)
				-- upvalues: (copy) p_u_85, (ref) v_u_84
				local v90 = p_u_85
				if v90.gui:GetAttribute("ThaiText") == true then
					p89 = v_u_84[p89] or p89
				end
				v90:Toast(p89, true)
			end)
		else
			p_u_85:Toast(p_u_85.gui:GetAttribute("ThaiText") == true and v_u_84["EQUIP FOUR HUNTERS"] or "EQUIP FOUR HUNTERS", true)
		end
	else
		p_u_85:Toast(p_u_85.gui:GetAttribute("ThaiText") == true and v_u_84["THE LAST HOUR IS CLOSED"] or "THE LAST HOUR IS CLOSED", true)
		return
	end
end
local function v_u_97(p_u_92, p93) -- name: leave
	-- upvalues: (copy) v_u_84
	if p_u_92.b and (p_u_92.b.id == p93 and p_u_92.b.mode == "ny_last_hour") then
		local v_u_94 = p_u_92.overlay
		p_u_92:Request("NyeExit", {
			["battleId"] = p93
		}, function()
			-- upvalues: (copy) p_u_92, (copy) v_u_94
			if p_u_92.overlay == v_u_94 then
				p_u_92:Close()
			end
		end, function(p95)
			-- upvalues: (copy) p_u_92, (ref) v_u_84
			local v96 = p_u_92
			if v96.gui:GetAttribute("ThaiText") == true then
				p95 = v_u_84[p95] or p95
			end
			v96:Toast(p95, true)
		end)
	else
		p_u_92:Toast(p_u_92.gui:GetAttribute("ThaiText") == true and v_u_84["BATTLE CHANGED"] or "BATTLE CHANGED", true)
	end
end
local function v_u_120(p_u_98, p99, p_u_100) -- name: clock
	-- upvalues: (copy) v_u_21, (copy) v_u_3, (copy) v_u_19, (copy) v_u_28, (copy) v_u_11, (copy) v_u_22, (copy) v_u_2, (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_4, (copy) v_u_16
	local v101 = v_u_21
	local v102 = Enum.TextXAlignment.Right
	local v_u_103 = v_u_3.Text(p99, "EventClock", "", 598, 47, 452, 43, 18, v101 or v_u_19, v102 or v_u_28)
	v_u_103.AutoLocalize = false
	if v_u_11 then
		v_u_103.Text = p_u_98.gui:GetAttribute("ThaiText") == true and "\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154  /  \224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "PREVIEW  /  NO REWARDS"
		v_u_103.TextColor3 = v_u_22
	else
		local v_u_104 = p_u_98.overlay
		local function v_u_119() -- name: tick
			-- upvalues: (copy) v_u_103, (copy) v_u_104, (copy) p_u_98, (ref) v_u_2, (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_11, (copy) p_u_100, (ref) v_u_4, (ref) v_u_16, (copy) v_u_119
			if not v_u_103.Parent or (v_u_104 ~= p_u_98.overlay or not v_u_103:IsDescendantOf(v_u_104)) then
				return
			end
			local v105 = v_u_2.SummonNow()
			v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
			local v106
			if v_u_12 == nil then
				v106 = false
			else
				v106 = v_u_12.active(v_u_11 and v_u_12.opens or (v105 or v_u_2.SummonNow()))
			end
			local v107 = v_u_103
			local v108
			if v106 then
				local v109 = p_u_98
				local v110 = v_u_12.closes - v105
				local v111 = math.max(v110, 0)
				local v112 = string.format
				local v113 = v109.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 %d \224\184\167\224\184\177\224\184\153 %02d \224\184\138\224\184\161. %02d \224\184\153\224\184\178\224\184\151\224\184\181 %02d \224\184\167\224\184\180" or "%dd %02dh %02dm %02ds LEFT"
				local v114 = v111 / 86400
				local v115 = math.floor(v114)
				local v116 = v111 / 3600
				local v117 = math.floor(v116) % 24
				local v118 = v111 / 60
				v108 = v112(v113, v115, v117, math.floor(v118) % 60, v111 % 60)
				if v108 then
					v107.Text = v108
					if v106 then
						task.delay(1, v_u_119)
					else
						p_u_100.Interactable = false
						p_u_100.Text = p_u_98.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED"
						v_u_4.PaintButton(p_u_100, v_u_16)
					end
				else
					v108 = p_u_98.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "EVENT CLOSED"
					v107.Text = v108
					if v106 then
						task.delay(1, v_u_119)
					else
						p_u_100.Interactable = false
						p_u_100.Text = p_u_98.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED"
						v_u_4.PaintButton(p_u_100, v_u_16)
					end
				end
			else
				v108 = p_u_98.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "EVENT CLOSED"
				v107.Text = v108
				if v106 then
					task.delay(1, v_u_119)
				else
					p_u_100.Interactable = false
					p_u_100.Text = p_u_98.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED"
					v_u_4.PaintButton(p_u_100, v_u_16)
				end
			end
		end
		v_u_119()
	end
end
function v_u_13.EventButton(p121, p122, p123) -- name: EventButton
	-- upvalues: (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_2, (copy) v_u_58
	v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
	local v124
	if v_u_12 == nil then
		v124 = false
	else
		v124 = v_u_12.active(v_u_11 and v_u_12.opens or (p123 or v_u_2.SummonNow()))
	end
	local v125 = v124 or (v_u_11 and 0 or #(p121.p.nyPendingGear or {})) > 0
	if p122 then
		p122 = v125 or p121.trainOpen == true
	end
	if p121.train.Visible ~= p122 then
		p121.train.Visible = p122
	end
	if p122 then
		if v125 then
			v125 = not p121.trainOpen
		end
		if v125 and not p121.nyIcon then
			p121.nyIcon = v_u_58(p121.train, "ny_epoch", 6, 4, 48, 48)
			p121.nyIcon.ZIndex = p121.train.ZIndex + 7
		end
		if p121.nyIcon then
			p121.nyIcon.Visible = v125
		end
		if p121.trainGift then
			p121.trainGift.Visible = not v125
		end
		local v126 = v125 and (p121.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\181\224\185\131\224\184\171\224\184\161\224\185\136" or "NEW YEAR") or (p121.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140" or "EVENT")
		if p121.trainText.Text ~= v126 then
			p121.trainText.Text = v126
		end
	end
end
function v_u_13.Events(p_u_127) -- name: Events
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_84, (copy) v_u_13, (copy) v_u_3, (copy) v_u_50, (copy) v_u_58, (copy) v_u_19, (copy) v_u_28, (copy) v_u_21, (copy) v_u_24, (copy) v_u_26, (copy) v_u_41, (copy) v_u_4, (copy) v_u_16, (copy) v_u_22
	if p_u_127.p then
		local v128 = v_u_2.Winter
		if v128 then
			v128 = require(v_u_1.WinterState).visible(p_u_127.p, v_u_2.SummonNow())
		end
		local function v129() -- name: train
			-- upvalues: (ref) v_u_1, (copy) p_u_127
			require(v_u_1.WinterMenu).Open(p_u_127, p_u_127.riftBattle and 4 or nil)
		end
		v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
		local v130
		if v_u_12 == nil then
			v130 = false
		else
			v130 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
		end
		if v130 or (v_u_11 and 0 or #(p_u_127.p.nyPendingGear or {})) ~= 0 then
			if not v128 then
				return v_u_13.Open(p_u_127)
			end
			local v131 = v_u_3.Page(p_u_127, p_u_127.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161" or "EVENTS", 800, 284)
			p_u_127.modalPage = "events"
			local v132 = v_u_50(v131, "LastHour", 24, 54, 752, 94)
			v_u_58(v132, "portrait", 8, 5, 84, 84)
			local v133 = p_u_127.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\177\224\185\136\224\184\167\224\185\130\224\184\161\224\184\135\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162" or "THE LAST HOUR"
			local v134 = v_u_19
			local v135 = Enum.TextXAlignment.Left
			v_u_3.Text(v132, "Title", v133, 102, 5, 376, 42, 23, v134 or v_u_19, v135 or v_u_28).AutoLocalize = false
			local v136 = (v_u_11 and 0 or #(p_u_127.p.nyPendingGear or {})) > 0 and (p_u_127.gui:GetAttribute("ThaiText") == true and "\224\184\161\224\184\181\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\163\224\184\173\224\184\163\224\184\177\224\184\154" or "GEAR WAITING") or (p_u_127.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\181\224\185\131\224\184\171\224\184\161\224\185\136  /  \224\185\128\224\184\165\224\185\136\224\184\153\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167" or "NEW YEAR  /  SOLO")
			local v137 = v_u_21
			local v138 = Enum.TextXAlignment.Left
			v_u_3.Text(v132, "Info", v136, 102, 45, 376, 39, 18, v137 or v_u_19, v138 or v_u_28).AutoLocalize = false
			local v139 = p_u_127.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\155\224\184\180\224\184\148" or "OPEN"
			local function v140()
				-- upvalues: (ref) v_u_13, (copy) p_u_127
				v_u_13.Open(p_u_127)
			end
			local v141 = v_u_24
			local v_u_142 = v_u_3.Button(v132, "NewYear", v139, 501, 12, 238, 70, v140, v141 or v_u_26, 19)
			v_u_142.AutoLocalize = false
			v_u_41(p_u_127, v_u_142, function(p143)
				-- upvalues: (copy) p_u_127, (ref) v_u_11, (copy) v_u_142, (ref) v_u_4, (ref) v_u_16
				if not p143 and (v_u_11 and 0 or #(p_u_127.p.nyPendingGear or {})) == 0 then
					v_u_142.Interactable = false
					v_u_142.Text = p_u_127.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED"
					v_u_4.PaintButton(v_u_142, v_u_16)
				end
			end)
			local v144 = v_u_50(v131, "Winter", 24, 157, 752, 94)
			v_u_2.Winter.art(v144, "Present", 4, 12, 11, 9, 76)
			local v145 = p_u_127.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162" or "THE LAST TRAIN"
			local v146 = v_u_19
			local v147 = Enum.TextXAlignment.Left
			v_u_3.Text(v144, "Title", v145, 102, 5, 376, 42, 23, v146 or v_u_19, v147 or v_u_28).AutoLocalize = false
			local v148 = p_u_127.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\151\224\184\168\224\184\129\224\184\178\224\184\165\224\184\164\224\184\148\224\184\185\224\184\171\224\184\153\224\184\178\224\184\167" or "WINTER EVENT"
			local v149 = v_u_22
			local v150 = Enum.TextXAlignment.Left
			v_u_3.Text(v144, "Info", v148, 102, 45, 376, 39, 18, v149 or v_u_19, v150 or v_u_28).AutoLocalize = false
			local v151 = p_u_127.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\155\224\184\180\224\184\148" or "OPEN"
			local v152 = v_u_26
			v_u_3.Button(v144, "Train", v151, 501, 12, 238, 70, v129, v152 or v_u_26, 19).AutoLocalize = false
			return
		elseif v128 then
			require(v_u_1.WinterMenu).Open(p_u_127, p_u_127.riftBattle and 4 or nil)
		else
			p_u_127:Toast(p_u_127.gui:GetAttribute("ThaiText") == true and v_u_84["THE LAST HOUR IS CLOSED"] or "THE LAST HOUR IS CLOSED", true)
		end
	else
		return
	end
end
function v_u_13.Rates(p_u_153, p154, p_u_155) -- name: Rates
	-- upvalues: (copy) v_u_3, (copy) v_u_11, (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_2, (copy) v_u_21, (copy) v_u_19, (copy) v_u_28, (copy) v_u_41, (copy) v_u_31, (copy) v_u_22, (copy) v_u_20, (copy) v_u_4, (copy) v_u_15, (copy) v_u_60, (copy) v_u_17, (copy) v_u_83, (copy) v_u_69, (copy) v_u_62, (copy) v_u_61, (copy) v_u_23, (copy) v_u_26
	local v156 = p154 or function()
		-- upvalues: (copy) p_u_153
		p_u_153:Close()
	end
	local v_u_157 = v_u_3.Page(p_u_153, p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\177\224\185\136\224\184\167\224\185\130\224\184\161\224\184\135\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162  /  \224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\148\224\184\163\224\184\173\224\184\155" or "THE LAST HOUR  /  DROPS", 1080, 658, v156)
	p_u_153.modalPage = "ny_rates"
	local v_u_158 = Enum.TextXAlignment.Left
	v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
	local v159
	if v_u_12 == nil then
		v159 = false
	else
		v159 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
	end
	local v160 = v_u_11 and (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154" or "PREVIEW") or (not v159 and (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED") or (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\149\224\185\136\224\184\173\224\184\138\224\184\177\224\184\162\224\184\138\224\184\153\224\184\176" or "PER WIN"))
	local v161 = v_u_21
	local v_u_162 = v_u_3.Text(v_u_157, "Mode", v160, 24, 46, 335, 47, 19, v161 or v_u_19, v_u_158 or v_u_28)
	v_u_162.AutoLocalize = false
	v_u_41(p_u_153, v_u_162, function(p163)
		-- upvalues: (copy) v_u_162, (ref) v_u_11, (copy) p_u_153
		v_u_162.Text = v_u_11 and (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154" or "PREVIEW") or (not p163 and (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED") or (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\149\224\185\136\224\184\173\224\184\138\224\184\177\224\184\162\224\184\138\224\184\153\224\184\176" or "PER WIN"))
	end)
	local v164 = {
		p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148\224\184\129\224\184\181\224\185\136\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\129\224\185\135\224\185\132\224\184\148\224\185\137" or "ANY MISSES",
		p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 0\226\128\1472 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "0\226\128\1472 MISSES",
		p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "1 MISS",
		p_u_153.gui:GetAttribute("ThaiText") == true and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\165\224\184\178\224\184\148\224\185\128\224\184\165\224\184\162" or "0 MISSES"
	}
	local v_u_165 = {
		"practice",
		"night",
		"midnight",
		"perfect"
	}
	for v166, v167 in ipairs(v164) do
		local v168 = 400 + (v166 - 1) * 164
		local v169 = "Mode" .. v166
		local v170 = v_u_31(p_u_153, (math.min(v166, 3)))
		local v171 = v166 == 4 and v_u_22 or v_u_19
		v_u_3.Text(v_u_157, v169, v170, v168, 46, 162, 28, 17, v171 or v_u_19, v_u_28).AutoLocalize = false
		local v172 = "Miss" .. v166
		local v173 = v166 == 4 and v_u_22 or v_u_20
		v_u_3.Text(v_u_157, v172, v167, v168, 74, 162, 27, 15, v173 or v_u_19, v_u_28).AutoLocalize = false
	end
	local function v192(p174, p175, p176, p177) -- name: line
		-- upvalues: (copy) p_u_155, (ref) v_u_60, (ref) v_u_4, (copy) v_u_157, (ref) v_u_17, (ref) v_u_22, (ref) v_u_83, (ref) v_u_69, (copy) p_u_153, (ref) v_u_2, (ref) v_u_19, (copy) v_u_158, (ref) v_u_3, (ref) v_u_28, (copy) v_u_165, (ref) v_u_62, (ref) v_u_61, (ref) v_u_15, (ref) v_u_21
		local v178 = not p177 and p_u_155
		if v178 then
			v178 = v_u_60[p_u_155] == p176
		end
		local v179 = v_u_4.Frame(v_u_157, "Loot_" .. tostring(p174), 24, p175, 1032, 49, v178 and Color3.fromHex("493046") or v_u_17)
		if v178 then
			v_u_4.Frame(v179, "Focus", 0, 0, 4, 49, v_u_22)
		end
		v_u_83(v179, p174, 10, 2, 45)
		local v180 = v_u_69(p_u_153, p174)
		if p174 == "scroll_m" or p174 == "scroll_l" then
			v180 = v180 .. "  +" .. v_u_4.Integer(v_u_2.ScrollXP[p174:sub(-1)])
		end
		local v181 = v178 and v_u_22 or v_u_19
		local v182 = v_u_158
		v_u_3.Text(v179, "Name", v180, 68, 2, 300, 45, 16, v181 or v_u_19, v182 or v_u_28).AutoLocalize = false
		for v183, v184 in ipairs(v_u_165) do
			local v185
			if p177 then
				local v186 = v_u_62[v184]
				v185 = v186.weights[p176] > 0 and (string.format("%d%% x%d", v186.weights[p176] / 100, v186.counts[p176]) or "\226\128\148") or "\226\128\148"
			elseif v184 == "practice" then
				v185 = "\226\128\148"
			else
				local v187 = v_u_61[v184][p176]
				v185 = string.format("%.2f%%", v187 / 100)
			end
			local v188 = 376 + (v183 - 1) * 164
			v_u_4.Frame(v179, "Divider" .. v183, v188, 6, 2, 37, v_u_15("294261"))
			local v189 = "Rate_" .. v184
			local v190 = v188 + 4
			local v191 = v183 == 4 and v_u_22 or v_u_21
			v_u_3.Text(v179, v189, v185, v190, 2, 156, 45, 17, v191 or v_u_19, v_u_28).AutoLocalize = false
		end
	end
	local v193 = p_u_153.gui:GetAttribute("ThaiText") == true and "Secret   /   \224\184\170\224\184\184\224\185\136\224\184\161\224\185\129\224\184\162\224\184\129\224\184\151\224\184\177\224\185\137\224\184\135 3 \224\184\138\224\184\180\224\185\137\224\184\153 \224\184\173\224\184\178\224\184\136\224\185\132\224\184\148\224\185\137\224\184\171\224\184\165\224\184\178\224\184\162\224\184\138\224\184\180\224\185\137\224\184\153\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\184\162" or "SECRET   /   EACH ITEM ROLLS SEPARATELY"
	local v194 = v_u_23
	v_u_4.Frame(v_u_157, "SecretHeadingBand", 24, 104, 1032, 34, v_u_15("203C60"))
	v_u_3.Text(v_u_157, "SecretHeading", v193, 36, 104, 1008, 34, 17, v194 or v_u_19, v_u_158 or v_u_28).AutoLocalize = false
	v192(1, 141, 1, false)
	v192(2, 193, 2, false)
	v192(3, 245, 3, false)
	local v195 = p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161   /   \224\185\132\224\184\148\224\185\137 1 \224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\185\129\224\184\153\224\185\136\224\184\153\224\184\173\224\184\153     % \224\184\132\224\184\183\224\184\173\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170   x \224\184\132\224\184\183\224\184\173\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153" or "BONUS   /   ONE PER WIN     % = ODDS    x = AMOUNT"
	local v196 = v_u_22
	v_u_4.Frame(v_u_157, "BonusHeadingBand", 24, 298, 1032, 34, v_u_15("203C60"))
	v_u_3.Text(v_u_157, "BonusHeading", v195, 36, 298, 1008, 34, 17, v196 or v_u_19, v_u_158 or v_u_28).AutoLocalize = false
	for v197, v198 in ipairs(v_u_62.ids) do
		v192(v198, 335 + (v197 - 1) * 52, v197, true)
	end
	local v199 = (p_u_153.p.elementKeys or 0) >= 1000000 and (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\149\224\185\135\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167 \224\184\171\224\184\178\224\184\129\224\184\170\224\184\184\224\185\136\224\184\161\224\185\132\224\184\148\224\185\137\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\136\224\184\176\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\185\128\224\184\155\224\185\135\224\184\153\224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 EXP \224\185\131\224\184\171\224\184\141\224\185\136 1 \224\185\128\224\184\165\224\185\136\224\184\161" or "Key limit reached. A key gives one large XP scroll instead.") or (p_u_153.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\129\224\184\177\224\184\154\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135\224\184\156\224\185\136\224\184\178\224\184\153\224\184\151\224\184\177\224\185\137\224\184\135\224\184\132\224\184\185\224\185\136 \224\185\129\224\184\148\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\153\224\184\177\224\184\154\224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\185\129\224\184\158\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "Green and yellow both pass. Red or timeout adds one miss. Defeat gives no loot.")
	local v200 = v_u_20
	v_u_3.Text(v_u_157, "Rule", v199, 24, 595, 769, 54, 16, v200 or v_u_19, v_u_158 or v_u_28).AutoLocalize = false
	local v201 = p_u_153.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\165\224\184\177\224\184\154" or "BACK"
	local v202 = v_u_26
	v_u_3.Button(v_u_157, "Return", v201, 805, 595, 251, 52, v156, v202 or v_u_26, 19).AutoLocalize = false
end
local function v_u_222(p_u_203) -- name: guide
	-- upvalues: (copy) v_u_3, (copy) v_u_13, (copy) v_u_50, (copy) v_u_23, (copy) v_u_22, (copy) v_u_19, (copy) v_u_28, (copy) v_u_26, (copy) v_u_222, (copy) v_u_24
	local v204 = v_u_3.Page(p_u_203, p_u_203.gui:GetAttribute("ThaiText") == true and "\224\184\167\224\184\180\224\184\152\224\184\181\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\184\156\224\184\153\224\184\182\224\184\129" or "BREAK THE SEALS", 1024, 644, function()
		-- upvalues: (ref) v_u_13, (copy) p_u_203
		v_u_13.Open(p_u_203)
	end)
	p_u_203.modalPage = "ny_guide"
	for v205, v206 in ipairs({
		{
			"1   /   FIGHT WITH FOUR HUNTERS",
			"1   /   \224\184\136\224\184\177\224\184\148\224\184\151\224\184\181\224\184\161 4 \224\184\132\224\184\153",
			"Try a tank, a healer and two attackers. Use Auto, speed and ultimates normally. At 75%, 45% and 15% boss HP the fight and its timer pause.",
			"\224\184\165\224\184\173\224\184\135\224\185\131\224\184\138\224\185\137\224\185\129\224\184\151\224\184\135\224\184\129\224\185\140 1 \224\184\174\224\184\181\224\184\165 1 \224\185\129\224\184\165\224\184\176\224\184\149\224\184\177\224\184\167\224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136 2 \224\184\132\224\184\153 \224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137 \224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\129\224\184\165\224\184\176\224\185\131\224\184\138\224\185\137\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\185\132\224\184\148\224\185\137\224\184\149\224\184\178\224\184\161\224\184\155\224\184\129\224\184\149\224\184\180 \224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\185\129\224\184\165\224\184\176\224\185\128\224\184\167\224\184\165\224\184\178\224\184\136\224\184\176\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\154\224\184\173\224\184\170\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 HP 75%, 45% \224\185\129\224\184\165\224\184\176 15%"
		},
		{
			"2   /   TAP STOP ON GREEN OR YELLOW",
			"2   /   \224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\130\224\185\135\224\184\161\224\184\138\224\184\181\224\185\137\224\184\170\224\184\181\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135",
			"One tap breaks the seal. Yellow passes. Green also removes 5% of the boss\226\128\153s max HP. Red or timeout adds one miss. Outside Practice your team takes a hit on a retry.",
			"\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\185\129\224\184\165\224\184\176\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135\224\184\156\224\185\136\224\184\178\224\184\153\224\185\131\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167 \224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\165\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\154\224\184\173\224\184\170\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 5% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\129\224\184\148\224\184\149\224\184\173\224\184\153\224\185\129\224\184\148\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\153\224\184\177\224\184\154\224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\150\224\185\137\224\184\178\224\184\149\224\185\137\224\184\173\224\184\135\224\184\165\224\184\173\224\184\135\224\185\131\224\184\171\224\184\161\224\185\136\224\184\151\224\184\181\224\184\161\224\184\136\224\184\176\224\185\130\224\184\148\224\184\153\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 \224\184\162\224\184\129\224\185\128\224\184\167\224\185\137\224\184\153\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129"
		},
		{
			"3   /   MISSES COUNT ACROSS ALL THREE SEALS",
			"3   /   \224\184\153\224\184\177\224\184\154\224\184\158\224\184\165\224\184\178\224\184\148\224\184\163\224\184\167\224\184\161\224\184\151\224\184\177\224\185\137\224\184\135 3 \224\184\156\224\184\153\224\184\182\224\184\129",
			"Practice allows unlimited misses but ends after three timeouts in a row. Night gives the same odds at 0\226\128\1472 misses. A third miss ends the run.",
			"\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\184\158\224\184\165\224\184\178\224\184\148\224\185\132\224\184\148\224\185\137\224\185\132\224\184\161\224\185\136\224\184\136\224\184\179\224\184\129\224\184\177\224\184\148 \224\185\129\224\184\149\224\185\136\224\184\150\224\185\137\224\184\178\224\184\155\224\184\165\224\185\136\224\184\173\224\184\162\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\149\224\184\180\224\184\148\224\184\129\224\184\177\224\184\153\224\184\136\224\184\176\224\184\136\224\184\154\224\184\163\224\184\173\224\184\154 \224\184\163\224\184\178\224\184\149\224\184\163\224\184\181\224\184\158\224\184\165\224\184\178\224\184\148 0\226\128\1472 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\132\224\184\148\224\185\137\224\185\128\224\184\163\224\184\149\224\185\128\224\184\151\224\185\136\224\184\178\224\184\129\224\184\177\224\184\153 \224\184\158\224\184\165\224\184\178\224\184\148\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\185\129\224\184\158\224\185\137"
		},
		{
			"MIDNIGHT   /   BEST ODDS WITH NO MISSES",
			"\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\135\224\184\132\224\184\183\224\184\153   /   \224\185\132\224\184\161\224\185\136\224\184\158\224\184\165\224\184\178\224\184\148\224\185\132\224\184\148\224\185\137\224\185\128\224\184\163\224\184\149\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148",
			"Even three yellow stops qualify for the best rates. One miss lowers them. A second ends the run. Taking damage during combat is not a miss.",
			"\224\184\171\224\184\162\224\184\184\224\184\148\224\184\151\224\184\181\224\185\136\224\184\170\224\184\181\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135\224\184\151\224\184\177\224\185\137\224\184\135 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\129\224\185\135\224\185\132\224\184\148\224\185\137\224\185\128\224\184\163\224\184\149\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\162\224\184\177\224\184\135\224\184\138\224\184\153\224\184\176\224\185\132\224\184\148\224\185\137\224\185\129\224\184\149\224\185\136\224\185\128\224\184\163\224\184\149\224\184\165\224\184\148\224\184\165\224\184\135 \224\184\158\224\184\165\224\184\178\224\184\148\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 2 \224\185\129\224\184\158\224\185\137 \224\184\129\224\184\178\224\184\163\224\185\130\224\184\148\224\184\153\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\163\224\184\176\224\184\171\224\184\167\224\185\136\224\184\178\224\184\135\224\184\170\224\184\185\224\185\137\224\185\132\224\184\161\224\185\136\224\184\153\224\184\177\224\184\154\224\184\167\224\185\136\224\184\178\224\184\158\224\184\165\224\184\178\224\184\148"
		},
		{
			"VICTORY LOOT",
			"\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\138\224\184\153\224\184\176",
			"Win for one bonus and three Secret rolls. Practice gives only the bonus. Unseal base Aster and awaken free at Lv 60. Trade sealed Aster and gear after the event.",
			"\224\184\138\224\184\153\224\184\176\224\185\132\224\184\148\224\185\137\224\184\130\224\184\173\224\184\135\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161 1 \224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163\224\185\129\224\184\165\224\184\176\224\184\165\224\184\184\224\185\137\224\184\153 Secret \224\185\129\224\184\162\224\184\129 3 \224\184\138\224\184\180\224\185\137\224\184\153 \224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\130\224\184\173\224\184\135\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161 \224\185\128\224\184\155\224\184\180\224\184\148\224\184\156\224\184\153\224\184\182\224\184\129\224\185\132\224\184\148\224\185\137\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\184\163\224\185\136\224\184\178\224\184\135\224\184\155\224\184\129\224\184\149\224\184\180 \224\184\155\224\184\165\224\184\184\224\184\129\224\184\159\224\184\163\224\184\181\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 60 \224\184\171\224\184\165\224\184\177\224\184\135\224\184\136\224\184\154\224\184\135\224\184\178\224\184\153\224\185\128\224\184\151\224\184\163\224\184\148\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\184\156\224\184\153\224\184\182\224\184\129\224\185\129\224\184\165\224\184\176\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\155\224\184\181\224\185\131\224\184\171\224\184\161\224\185\136"
		}
	}) do
		local v207 = v_u_50(v204, "Rule" .. v205, 24, 49 + (v205 - 1) * 103, 976, 99)
		local v208 = v206[1]
		local v209 = v206[2]
		if p_u_203.gui:GetAttribute("ThaiText") == true then
			v208 = v209 or v208
		end
		local v210 = v205 == 2 and v_u_23 or v_u_22
		local v211 = Enum.TextXAlignment.Left
		v_u_3.Text(v207, "Title", v208, 15, 3, 946, 32, 18, v210 or v_u_19, v211 or v_u_28).AutoLocalize = false
		local v212 = v206[3]
		local v213 = v206[4]
		if p_u_203.gui:GetAttribute("ThaiText") == true then
			v212 = v213 or v212
		end
		local v214 = v_u_19
		local v215 = Enum.TextXAlignment.Left
		v_u_3.Text(v207, "Help", v212, 15, 34, 946, 60, 17, v214 or v_u_19, v215 or v_u_28).AutoLocalize = false
	end
	local v216 = p_u_203.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\165\224\184\177\224\184\154\224\184\171\224\184\153\224\185\137\224\184\178\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161" or "BACK TO EVENT"
	local function v217()
		-- upvalues: (ref) v_u_13, (copy) p_u_203
		v_u_13.Open(p_u_203)
	end
	local v218 = v_u_26
	v_u_3.Button(v204, "Return", v216, 24, 573, 472, 54, v217, v218 or v_u_26, 19).AutoLocalize = false
	local v219 = p_u_203.gui:GetAttribute("ThaiText") == true and "\224\184\148\224\184\185\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\148\224\184\163\224\184\173\224\184\155\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "ALL DROP RATES"
	local function v220()
		-- upvalues: (ref) v_u_13, (copy) p_u_203, (ref) v_u_222
		v_u_13.Rates(p_u_203, function()
			-- upvalues: (ref) v_u_222, (ref) p_u_203
			v_u_222(p_u_203)
		end)
	end
	local v221 = v_u_24
	v_u_3.Button(v204, "Rates", v219, 506, 573, 494, 54, v220, v221 or v_u_26, 19).AutoLocalize = false
end
function v_u_13.Open(p_u_223, p224) -- name: Open
	-- upvalues: (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_2, (copy) v_u_84, (copy) v_u_3, (copy) v_u_21, (copy) v_u_19, (copy) v_u_28, (copy) v_u_26, (copy) v_u_13, (copy) v_u_24, (copy) v_u_9, (copy) v_u_4, (copy) v_u_22, (copy) v_u_31, (copy) v_u_32, (copy) v_u_27, (copy) v_u_50, (copy) v_u_17, (copy) v_u_58, (copy) v_u_23, (copy) v_u_20, (copy) v_u_83, (copy) v_u_69, (copy) v_u_15, (copy) v_u_62, (copy) v_u_222, (copy) v_u_91, (copy) v_u_120
	local v225 = p_u_223.b
	local v226 = not p_u_223.riftBattle
	if v226 then
		if v225 then
			if v225.mode == "ny_last_hour" then
				v225 = not v225.done
			else
				v225 = false
			end
		end
	else
		v225 = v226
	end
	if v225 then
		p_u_223:Close()
		return
	else
		v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
		local v227
		if v_u_12 == nil then
			v227 = false
		else
			v227 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
		end
		if v227 then
			local v_u_228 = p224 or (p_u_223.nyTier or 2)
			p_u_223.nyTier = v_u_228
			local v229 = v_u_9[v_u_228]
			local v230 = v_u_3.Page(p_u_223, p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\177\224\185\136\224\184\167\224\185\130\224\184\161\224\184\135\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162" or "THE LAST HOUR", 1080, 660, p_u_223.trainOpen and (function()
				-- upvalues: (ref) v_u_13, (copy) p_u_223
				v_u_13.Events(p_u_223)
			end or nil) or nil)
			p_u_223.modalPage = "ny_event"
			local v231 = v_u_2.TeamPower(p_u_223.p)
			local v232 = (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\165\224\185\136\224\184\153\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167   /   \224\184\158\224\184\165\224\184\177\224\184\135\224\184\151\224\184\181\224\184\161\224\184\130\224\184\173\224\184\135\224\184\132\224\184\184\224\184\147 " or "SOLO   /   YOUR TEAM POWER ") .. v_u_4.Number(v231)
			local v233 = v_u_22
			local v234 = Enum.TextXAlignment.Left
			v_u_3.Text(v230, "Subtitle", v232, 24, 47, 560, 43, 20, v233 or v_u_19, v234 or v_u_28).AutoLocalize = false
			for v_u_235 = 1, 3 do
				local v236 = "Tier" .. v_u_235
				local v237 = v_u_31(p_u_223, v_u_235)
				local v238 = (v_u_235 - 1) * 347 + 24
				local function v239()
					-- upvalues: (ref) v_u_13, (copy) p_u_223, (copy) v_u_235
					v_u_13.Open(p_u_223, v_u_235)
				end
				local v240 = v_u_228 == v_u_235 and Color3.fromHex("B87B22") or v_u_26
				local v241 = v_u_3.Button(v230, v236, v237, v238, 94, 337, 62, v239, v240 or v_u_26, 21)
				v241.AutoLocalize = false
				v241.Text = ""
				local v242 = v_u_31(p_u_223, v_u_235)
				v_u_3.Text(v241, "Name", v242, 4, 1, 315, 29, 21, v_u_19, v_u_28).AutoLocalize = false
				local v243 = (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\153\224\184\176\224\184\153\224\184\179 " or "SUGGESTED POWER ") .. v_u_32[v_u_235] / 1000 .. "K"
				local v244 = v_u_32[v_u_235] <= v231 and v_u_27 or Color3.fromHex("FFD0B0")
				v_u_3.Text(v241, "Power", v243, 4, 29, 315, 23, 16, v244 or v_u_19, v_u_28).AutoLocalize = false
			end
			local v245 = v_u_50(v230, "Meridian", 24, 167, 380, 307, v_u_17)
			v_u_58(v245, "arena", 4, 4, 372, 209)
			v_u_58(v245, "meridian", 90, 4, 201, 201)
			local v246 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\161\224\184\163\224\184\180\224\185\128\224\184\148\224\184\181\224\184\162\224\184\153" or "MERIDIAN"
			local v247 = v_u_22
			v_u_3.Text(v245, "Name", v246, 6, 211, 368, 38, 21, v247 or v_u_19, v_u_28).AutoLocalize = false
			local v248 = "HP " .. v_u_4.Integer(v229.hp) .. "   /   " .. v229.limit .. (p_u_223.gui:GetAttribute("ThaiText") == true and " \224\184\167\224\184\180" or "s")
			local v249 = v_u_19
			v_u_3.Text(v245, "Stats", v248, 8, 248, 364, 49, 18, v249 or v_u_19, v_u_28).AutoLocalize = false
			local v250 = v_u_50(v230, "Loot", 416, 167, 640, 307)
			local v251 = v_u_228 == 3 and "midnight" or (v_u_228 == 2 and "night" or "practice")
			local v252 = v_u_12.rates[v251]
			local v253 = v_u_228 == 1 and (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\184\139\224\185\137\224\184\173\224\184\161  /  \224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\130\224\184\173\224\184\135\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161" or "PRACTICE  /  BONUS ONLY") or (p_u_223.gui:GetAttribute("ThaiText") == true and "Secret  /  \224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\148\224\184\163\224\184\173\224\184\155\224\184\149\224\185\136\224\184\173\224\184\138\224\184\177\224\184\162\224\184\138\224\184\153\224\184\176" or "SECRET  /  CHANCE PER WIN")
			local v254 = v_u_23
			v_u_3.Text(v250, "Title", v253, 10, 6, 620, 37, 20, v254 or v_u_19, v_u_28).AutoLocalize = false
			local v255 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155" or "DROP"
			local v256 = v_u_20
			local v257 = Enum.TextXAlignment.Left
			v_u_3.Text(v250, "Odds", v255, 16, 46, 285, 36, 17, v256 or v_u_19, v257 or v_u_28).AutoLocalize = false
			if v_u_228 == 3 then
				local v258 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "1 MISS"
				local v259 = v_u_20
				v_u_3.Text(v250, "OneError", v258, 303, 46, 159, 36, 17, v259 or v_u_19, v_u_28).AutoLocalize = false
				local v260 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\165\224\184\178\224\184\148" or "0 MISSES"
				local v261 = v_u_22
				v_u_3.Text(v250, "Perfect", v260, 463, 46, 165, 36, 17, v261 or v_u_19, v_u_28).AutoLocalize = false
			else
				local v262 = v_u_228 == 1 and (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\185\132\224\184\161\224\185\136\224\184\148\224\184\163\224\184\173\224\184\155" or "NOT IN PRACTICE") or (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 0\226\128\1472 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "0\226\128\1472 MISSES")
				local v263 = v_u_20
				v_u_3.Text(v250, "Fixed", v262, 389, 46, 233, 36, 17, v263 or v_u_19, v_u_28).AutoLocalize = false
			end
			for v264 = 1, 3 do
				local v265 = (v264 - 1) * 59 + 83
				local v266 = v_u_4.Frame(v250, "Roll" .. v264, 10, v265, 620, 55, v_u_17)
				v_u_83(v266, v264, 6, 3, 49)
				local v267 = v_u_69(p_u_223, v264)
				local v268 = v_u_228 == 3 and 222 or 346
				local v269 = v_u_19
				local v270 = Enum.TextXAlignment.Left
				v_u_3.Text(v266, "Name", v267, 66, 4, v268, 47, 18, v269 or v_u_19, v270 or v_u_28).AutoLocalize = false
				local v271
				if v_u_228 == 1 then
					v271 = "\226\128\148"
				else
					local v272 = v252[v264]
					v271 = string.format("%.2f%%", v272 / 100)
				end
				local v273 = v_u_228 == 3 and 293 or 429
				local v274 = v_u_228 == 3 and 159 or 183
				local v275 = v_u_21
				v_u_3.Text(v266, "Rate", v271, v273, 4, v274, 47, 19, v275 or v_u_19, v_u_28).AutoLocalize = false
				if v_u_228 ~= 3 then
					continue
				end
				local v276 = v_u_12.rates.perfect[v264]
				local v277 = string.format("%.2f%%", v276 / 100)
				local v278 = v_u_22
				v_u_3.Text(v266, "PerfectRate", v277, 453, 4, 165, 47, 19, v278 or v_u_19, v_u_28).AutoLocalize = false
			end
			local v279 = v_u_228 == 1
			local v280 = v279 and (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\185\132\224\184\161\224\185\136\224\184\148\224\184\163\224\184\173\224\184\155 Secret \224\185\129\224\184\149\224\185\136\224\184\138\224\184\153\224\184\176\224\185\132\224\184\148\224\185\137\224\184\130\224\184\173\224\184\135\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161 1 \224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163" or "No Secret drops here. Win for 1 small bonus.") or (v_u_228 == 2 and (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 0\226\128\1472 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\132\224\184\148\224\185\137\224\185\128\224\184\163\224\184\149\224\185\128\224\184\151\224\185\136\224\184\178\224\184\129\224\184\177\224\184\153 \224\184\158\224\184\165\224\184\178\224\184\148\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\184\136\224\184\176\224\185\129\224\184\158\224\185\137" or "Same odds at 0\226\128\1472 misses. Lose at 3.") or (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\165\224\184\178\224\184\148\224\185\128\224\184\165\224\184\162\224\185\132\224\184\148\224\185\137\224\185\128\224\184\163\224\184\149\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\158\224\184\165\224\184\178\224\184\148\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 2 \224\184\136\224\184\176\224\185\129\224\184\158\224\185\137" or "Best odds at 0 misses. Lose at 2."))
			local v281 = v_u_19
			v_u_3.Text(v250, "Rule", v280, 10, 260, 620, 43, 16, v281 or v_u_19, v_u_28).AutoLocalize = false
			local v282 = v_u_50(v230, "Bonus", 24, 482, 1032, 72, v_u_15("102442"))
			local v283 = 0
			for v284, v285 in ipairs(v_u_62.ids) do
				if v_u_62[v251].weights[v284] <= 0 then
					continue
				end
				v_u_83(v282, v285, v283 * 56 + 10, 11, 50)
				v283 = v283 + 1
			end
			local v286 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\153\224\184\176\224\184\163\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161\224\185\129\224\184\153\224\185\136\224\184\153\224\184\173\224\184\153 1 \224\184\163\224\184\178\224\184\162\224\184\129\224\184\178\224\184\163" or "1 GUARANTEED BONUS PER WIN"
			local v287 = v_u_22
			local v288 = Enum.TextXAlignment.Left
			v_u_3.Text(v282, "Heading", v286, 300, 4, 468, 34, 17, v287 or v_u_19, v288 or v_u_28).AutoLocalize = false
			local v289 = v279 and (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\153\224\185\137\224\184\173\224\184\162\224\184\129\224\184\167\224\185\136\224\184\178\224\184\163\224\184\178\224\184\149\224\184\163\224\184\181\224\185\129\224\184\165\224\184\176\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\135\224\184\132\224\184\183\224\184\153" or "Smaller than Night and Midnight") or (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\170\224\184\184\224\185\136\224\184\161\224\185\129\224\184\162\224\184\129\224\184\136\224\184\178\224\184\129 Secret \224\184\151\224\184\177\224\185\137\224\184\135 3 \224\184\138\224\184\180\224\185\137\224\184\153" or "Separate from the 3 Secret rolls")
			local v290 = v_u_20
			local v291 = Enum.TextXAlignment.Left
			v_u_3.Text(v282, "Details", v289, 300, 35, 468, 32, 16, v290 or v_u_19, v291 or v_u_28).AutoLocalize = false
			local v292 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "ALL RATES"
			local function v293()
				-- upvalues: (ref) v_u_13, (copy) p_u_223, (copy) v_u_228
				v_u_13.Rates(p_u_223, function()
					-- upvalues: (ref) v_u_13, (ref) p_u_223, (ref) v_u_228
					v_u_13.Open(p_u_223, v_u_228)
				end)
			end
			local v294 = v_u_26
			v_u_3.Button(v282, "Rates", v292, 778, 9, 244, 53, v293, v294 or v_u_26, 18).AutoLocalize = false
			local v295 = (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148\224\184\151\224\184\181\224\185\136\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135" or "STOP ON GREEN OR YELLOW") .. "   /   " .. v229.window .. (p_u_223.gui:GetAttribute("ThaiText") == true and " \224\184\167\224\184\180 \224\184\149\224\185\136\224\184\173\224\184\156\224\184\153\224\184\182\224\184\129" or "s PER SEAL") .. "   /   " .. (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\129\224\184\148\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\153\224\184\177\224\184\154\224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "RED OR TIMEOUT = 1 MISS")
			local v296 = v_u_21
			v_u_3.Text(v230, "Timing", v295, 24, 555, 1032, 34, 17, v296 or v_u_19, v_u_28).AutoLocalize = false
			local v297 = v_u_11 and 0 or #(p_u_223.p.nyPendingGear or {})
			local v298 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\167\224\184\180\224\184\152\224\184\181\224\185\128\224\184\165\224\185\136\224\184\153" or "HOW TO PLAY"
			local function v299()
				-- upvalues: (ref) v_u_222, (copy) p_u_223
				v_u_222(p_u_223)
			end
			local v300 = v_u_26
			v_u_3.Button(v230, "Guide", v298, 24, 588, 251, 57, v299, v300 or v_u_26, 19).AutoLocalize = false
			if v297 > 0 then
				local v301 = (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\177\224\184\154\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 " or "COLLECT ") .. v297
				local function v307()
					-- upvalues: (copy) p_u_223, (ref) v_u_11, (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_2, (ref) v_u_13, (ref) v_u_84
					local v_u_302 = p_u_223
					if not v_u_11 then
						local v_u_303 = v_u_302.overlay
						v_u_302:Request("NyeClaim", {}, function()
							-- upvalues: (copy) v_u_303, (copy) v_u_302, (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_11, (ref) v_u_2, (ref) v_u_13
							if v_u_303 == v_u_302.overlay then
								v_u_302:Toast(v_u_302.gui:GetAttribute("ThaiText") == true and "\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\129\224\184\165\224\184\176\224\184\132\224\184\165\224\184\177\224\184\135\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140" or "CHECK YOUR BAG AND STORAGE")
								v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
								local v304
								if v_u_12 == nil then
									v304 = false
								else
									v304 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
								end
								if v304 or (v_u_11 and 0 or #(v_u_302.p.nyPendingGear or {})) > 0 then
									v_u_13.Open(v_u_302)
								else
									v_u_302:Close()
								end
							else
								return
							end
						end, function(p305)
							-- upvalues: (copy) v_u_302, (ref) v_u_84
							local v306 = v_u_302
							if v306.gui:GetAttribute("ThaiText") == true then
								p305 = v_u_84[p305] or p305
							end
							v306:Toast(p305, true)
						end)
					end
				end
				local v308, v309 = Color3.fromHex("A65F30")
				v_u_3.Button(v230, "Claim", v301, 284, 588, 283, 57, v307, v308 or v_u_26, v309 or 19).AutoLocalize = false
			else
				local v310 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\136\224\184\177\224\184\148\224\184\151\224\184\181\224\184\161" or "EDIT TEAM"
				local v311 = v_u_26
				v_u_3.Button(v230, "Team", v310, 284, 588, 283, 57, function()
					-- upvalues: (copy) p_u_223
					p_u_223:Heroes()
				end, v311 or v_u_26, 19).AutoLocalize = false
			end
			local v312 = (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161  /  " or "START  /  ") .. v_u_31(p_u_223, v_u_228)
			local function v313()
				-- upvalues: (ref) v_u_91, (copy) p_u_223, (copy) v_u_228
				v_u_91(p_u_223, v_u_228)
			end
			local v314 = v_u_24
			local v315 = v_u_3.Button(v230, "Fight", v312, 576, 588, 480, 57, v313, v314 or v_u_26, 21)
			v315.AutoLocalize = false
			v_u_120(p_u_223, v230, v315)
			return
		elseif (v_u_11 and 0 or #(p_u_223.p.nyPendingGear or {})) == 0 then
			p_u_223:Close()
			p_u_223:Toast(p_u_223.gui:GetAttribute("ThaiText") == true and v_u_84["THE LAST HOUR IS CLOSED"] or "THE LAST HOUR IS CLOSED", true)
		else
			local v316 = v_u_3.Page(p_u_223, p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\163\224\184\173\224\184\163\224\184\177\224\184\154" or "PENDING GEAR", 730, 244)
			p_u_223.modalPage = "ny_claim"
			local v317 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\151\224\184\181\224\185\136\224\184\167\224\185\136\224\184\178\224\184\135\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\184\171\224\184\163\224\184\183\224\184\173\224\184\132\224\184\165\224\184\177\224\184\135\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\129\224\184\148\224\184\163\224\184\177\224\184\154\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\151\224\184\181\224\185\136\224\184\132\224\185\137\224\184\178\224\184\135\224\184\173\224\184\162\224\184\185\224\185\136" or "Free space in your bag or storage, then collect your pending gear."
			local v318 = v_u_21
			v_u_3.Text(v316, "Waiting", v317, 25, 52, 680, 80, 20, v318 or v_u_19, v_u_28).AutoLocalize = false
			local v319 = p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" or "BAG"
			local v320 = v_u_26
			v_u_3.Button(v316, "Gear", v319, 25, 146, 326, 69, function()
				-- upvalues: (copy) p_u_223
				p_u_223:Gear()
			end, v320 or v_u_26, 19).AutoLocalize = false
			local v321 = (p_u_223.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\177\224\184\154\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 " or "COLLECT ") .. (v_u_11 and 0 or #(p_u_223.p.nyPendingGear or {}))
			local function v327()
				-- upvalues: (copy) p_u_223, (ref) v_u_11, (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_2, (ref) v_u_13, (ref) v_u_84
				local v_u_322 = p_u_223
				if not v_u_11 then
					local v_u_323 = v_u_322.overlay
					v_u_322:Request("NyeClaim", {}, function()
						-- upvalues: (copy) v_u_323, (copy) v_u_322, (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_11, (ref) v_u_2, (ref) v_u_13
						if v_u_323 == v_u_322.overlay then
							v_u_322:Toast(v_u_322.gui:GetAttribute("ThaiText") == true and "\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\129\224\184\165\224\184\176\224\184\132\224\184\165\224\184\177\224\184\135\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140" or "CHECK YOUR BAG AND STORAGE")
							v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
							local v324
							if v_u_12 == nil then
								v324 = false
							else
								v324 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
							end
							if v324 or (v_u_11 and 0 or #(v_u_322.p.nyPendingGear or {})) > 0 then
								v_u_13.Open(v_u_322)
							else
								v_u_322:Close()
							end
						else
							return
						end
					end, function(p325)
						-- upvalues: (copy) v_u_322, (ref) v_u_84
						local v326 = v_u_322
						if v326.gui:GetAttribute("ThaiText") == true then
							p325 = v_u_84[p325] or p325
						end
						v326:Toast(p325, true)
					end)
				end
			end
			local v328 = v_u_24
			v_u_3.Button(v316, "Collect", v321, 367, 146, 338, 69, v327, v328 or v_u_26, 19).AutoLocalize = false
		end
	end
end
function v_u_13.Card(p329, p330, p331) -- name: Card
	-- upvalues: (copy) v_u_20, (copy) v_u_21
	if p330.done or (not p331 or (p331.hp or 0) <= 0) then
		return "", v_u_20
	else
		return p329.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\177\224\184\129\224\185\128\224\184\167\224\184\165\224\184\178" or "PAUSED", v_u_21
	end
end
function v_u_13.Header(p332, p333) -- name: Header
	-- upvalues: (copy) v_u_9
	local v334 = p333.ny
	local v335 = (p332.gui:GetAttribute("ThaiText") == true and "\224\184\156\224\184\153\224\184\182\224\184\129 " or "SEALS ") .. v334.completed .. "/3"
	local v336 = (p332.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 " or "MISS ") .. v334.errors
	if v334.tier ~= 1 then
		v336 = v336 .. "/" .. v_u_9[v334.tier].grace + 1
	end
	local v337 = v334.left
	local v338 = math.ceil(v337) .. (p332.gui:GetAttribute("ThaiText") == true and " \224\184\167\224\184\180" or "s")
	local v339
	if p333.done then
		v339 = ""
	else
		if v334.open then
			if p332.gui:GetAttribute("ThaiText") == true then
				return v335, v336, v338, "\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\130\224\185\135\224\184\161\224\184\138\224\184\181\224\185\137\224\184\170\224\184\181\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135"
			else
				return v335, v336, v338, "STOP ON GREEN OR YELLOW"
			end
		end
		if v334.mark == 0 then
			if p332.gui:GetAttribute("ThaiText") == true then
				return v335, v336, v338, "\224\185\130\224\184\132\224\185\136\224\184\153\224\185\128\224\184\161\224\184\163\224\184\180\224\185\128\224\184\148\224\184\181\224\184\162\224\184\153"
			else
				return v335, v336, v338, "DEFEAT MERIDIAN"
			end
		end
		local v340 = p332.gui:GetAttribute("ThaiText") == true and "\224\184\156\224\184\153\224\184\182\224\184\129\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\154\224\184\173\224\184\170\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "NEXT SEAL AT "
		local v341 = v334.mark * 100
		v339 = v340 .. math.round(v341) .. "% HP"
	end
	return v335, v336, v338, v339
end
function v_u_13.Tap(p342, _) -- name: Tap
	local v343 = p342.b
	if v343 and (v343.mode == "ny_last_hour" and (v343.done and (not p342.riftBattle and (p342.reviewBattleId ~= v343.id or p342.overlay and p342.overlay == p342.resultOverlay)))) then
		return true
	end
	local v344 = p342.b
	local v345 = not p342.riftBattle
	if v345 then
		if v344 then
			if v344.mode == "ny_last_hour" then
				v344 = not v344.done
			else
				v344 = false
			end
		end
	else
		v344 = v345
	end
	local v346
	if v344 then
		v346 = not v343.ny or v343.ny.open or false
	else
		v346 = false
	end
	return v346
end
function v_u_13.Controls(p347, p348) -- name: Controls
	-- upvalues: (copy) v_u_6
	v_u_6.sync(p347, p348)
	if not p348 or (p348.mode ~= "ny_last_hour" or p348.done) then
		return false
	end
	local v349 = p348.ny
	if v349 and (v349.lastResult and (p347.nyFeedbackBattle ~= p348.id or p347.nyFeedbackSerial ~= v349.feedbackSerial)) then
		p347.nyFeedbackBattle = p348.id
		p347.nyFeedbackSerial = v349.feedbackSerial
		if v349.lastResult == "perfect" then
			p347:Toast(p347.gui:GetAttribute("ThaiText") == true and "\224\185\129\224\184\161\224\185\136\224\184\153\224\184\162\224\184\179  /  \224\184\165\224\184\148 HP \224\184\154\224\184\173\224\184\170 5%" or "PERFECT  /  BOSS HP -5%")
		elseif v349.lastResult == "good" then
			p347:Toast(p347.gui:GetAttribute("ThaiText") == true and "\224\184\156\224\185\136\224\184\178\224\184\153  /  \224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\184\156\224\184\153\224\184\182\224\184\129\224\185\129\224\184\165\224\185\137\224\184\167" or "GOOD  /  SEAL BROKEN")
		end
	end
	local v350 = p347.controlEdits or {}
	local v351 = p348.auto
	if v350.auto then
		v351 = v350.auto.value
	end
	if v349 then
		v349 = v349.open
	end
	p347.pause.Text = p347.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\184\129" or "EXIT"
	p347.speed.Text = v349 and "II" or (v350.speed and v350.speed.value or (p348.speed or 1)) .. "x"
	p347.auto.Text = v349 and (p347.gui:GetAttribute("ThaiText") == true and "\224\184\153\224\184\178\224\184\172\224\184\180\224\184\129\224\184\178" or "CLOCK") or (v351 and (p347.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137" or "AUTO") or (p347.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\148\224\185\128\224\184\173\224\184\135" or "MANUAL"))
	local v352 = p347.mobileHud
	if v352 and v352.button6 then
		v352.button4.Text = p347.pause.Text
		v352.button5.Text = p347.speed.Text
		v352.button6.Text = v349 and p347.auto.Text or v351 and (p347.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137 \224\185\128\224\184\155\224\184\180\224\184\148" or "AUTO ON") or (p347.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137 \224\184\155\224\184\180\224\184\148" or "AUTO OFF")
	end
	return true
end
function v_u_13.ControlRequest(p_u_353, p354, p355) -- name: ControlRequest
	-- upvalues: (copy) v_u_3, (copy) v_u_22, (copy) v_u_19, (copy) v_u_28, (copy) v_u_24, (copy) v_u_26, (copy) v_u_97, (copy) v_u_25
	local v356 = p_u_353.b
	local v357 = not p_u_353.riftBattle
	if v357 then
		if v356 then
			if v356.mode == "ny_last_hour" then
				v356 = not v356.done
			else
				v356 = false
			end
		end
	else
		v356 = v357
	end
	if not v356 then
		return false
	end
	if p354 ~= "Pause" then
		return p_u_353.b.ny and (p_u_353.b.ny.open and (p354 == "Ult" or (p354 == "GearSkill" or p354 == "Setting" and (p355 and (p355.key == "speed" or p355.key == "auto"))))) and true or false
	end
	local v_u_358 = p_u_353.b.id
	local v359 = v_u_3.Page(p_u_353, p_u_353.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136" or "LEAVE BATTLE?", 764, 239)
	p_u_353.modalPage = "ny_exit"
	local v360 = p_u_353.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\167\224\184\165\224\184\178\224\184\162\224\184\177\224\184\135\224\185\128\224\184\148\224\184\180\224\184\153\224\184\173\224\184\162\224\184\185\224\185\136 \224\184\171\224\184\178\224\184\129\224\184\173\224\184\173\224\184\129\224\184\136\224\184\176\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\185\129\224\184\165\224\184\176\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "Time keeps running. Leaving forfeits this attempt and its rewards."
	local v361 = v_u_22
	v_u_3.Text(v359, "Warning", v360, 24, 56, 716, 69, 20, v361 or v_u_19, v_u_28).AutoLocalize = false
	local v362 = p_u_353.gui:GetAttribute("ThaiText") == true and "\224\184\170\224\184\185\224\185\137\224\184\149\224\185\136\224\184\173" or "KEEP FIGHTING"
	local v363 = v_u_24
	v_u_3.Button(v359, "Resume", v362, 24, 148, 345, 64, function()
		-- upvalues: (copy) p_u_353
		p_u_353:Close()
	end, v363 or v_u_26, 19).AutoLocalize = false
	local v364 = p_u_353.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137" or "LEAVE"
	local function v365()
		-- upvalues: (copy) p_u_353, (copy) v_u_358, (ref) v_u_97
		if p_u_353.b and (p_u_353.b.id == v_u_358 and not p_u_353.b.done) then
			v_u_97(p_u_353, v_u_358)
		else
			p_u_353:Close()
		end
	end
	local v366 = v_u_25
	v_u_3.Button(v359, "Leave", v364, 383, 148, 353, 64, v365, v366 or v_u_26, 19).AutoLocalize = false
	return true
end
function v_u_13.Acquire(p367) -- name: Acquire
	-- upvalues: (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_11, (copy) v_u_2, (copy) v_u_13
	if ((p367.p.fighterItems or {}).ny_aster or 0) > 0 then
		p367.inventoryFilter = "fighters"
		p367.inventorySelected = nil
		p367:Inventory(true)
		return
	else
		v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
		local v368
		if v_u_12 == nil then
			v368 = false
		else
			v368 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
		end
		if v368 or (v_u_11 and 0 or #(p367.p.nyPendingGear or {})) > 0 then
			v_u_13.Open(p367)
		else
			p367:Toast(p367.gui:GetAttribute("ThaiText") == true and "\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\185\129\224\184\154\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129 \224\185\132\224\184\148\224\185\137\224\184\136\224\184\178\224\184\129\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140\224\184\155\224\184\181\224\185\131\224\184\171\224\184\161\224\185\136\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\151\224\184\163\224\184\148\224\184\129\224\184\177\224\184\154\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153" or "SEALED ASTER  /  NEW YEAR EVENT OR PLAYER TRADE")
		end
	end
end
local v_u_369 = {
	["materials"] = { "BONUS", "\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161" },
	["preview"] = { "PREVIEW ONLY", "\224\184\136\224\184\179\224\184\165\224\184\173\224\184\135\224\185\128\224\184\151\224\185\136\224\184\178\224\184\153\224\184\177\224\185\137\224\184\153" },
	["fighters"] = { "BAG  /  FIGHTERS", "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178  /  \224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163" },
	["bag"] = { "BAG", "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" },
	["storage"] = { "STORAGE", "\224\184\132\224\184\165\224\184\177\224\184\135\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140" },
	["pending"] = { "WAITING FOR SPACE", "\224\184\163\224\184\173\224\184\151\224\184\181\224\185\136\224\184\167\224\185\136\224\184\178\224\184\135" }
}
local v_u_370 = {
	["miss"] = { "The hand stopped on red. Aim for green or yellow.", "\224\185\128\224\184\130\224\185\135\224\184\161\224\184\171\224\184\162\224\184\184\224\184\148\224\184\151\224\184\181\224\185\136\224\184\170\224\184\181\224\185\129\224\184\148\224\184\135 \224\184\163\224\184\173\224\184\154\224\184\171\224\184\153\224\185\137\224\184\178\224\184\129\224\184\148\224\184\149\224\184\173\224\184\153\224\185\128\224\184\130\224\185\135\224\184\161\224\184\138\224\184\181\224\185\137\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135" },
	["late"] = { "Clock timed out. Tap STOP on green or yellow before time runs out.", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\156\224\184\153\224\184\182\224\184\129 \224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148\224\184\151\224\184\181\224\185\136\224\184\170\224\184\181\224\185\128\224\184\130\224\184\181\224\184\162\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\185\128\224\184\167\224\184\165\224\184\178\224\184\171\224\184\161\224\184\148" },
	["time"] = { "Battle time ran out.", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137" },
	["defeat"] = { "Team defeated.", "\224\184\151\224\184\181\224\184\161\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137" },
	["closed"] = { "Event ended before victory. No rewards.", "\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161\224\184\136\224\184\154\224\184\129\224\185\136\224\184\173\224\184\153\224\184\138\224\184\153\224\184\176 \224\184\136\224\184\182\224\184\135\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" },
	["error"] = { "Could not verify this attempt. No rewards.", "\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\156\224\184\165\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137 \224\184\136\224\184\182\224\184\135\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" }
}
function v_u_13.Result(p_u_371, p_u_372) -- name: Result
	-- upvalues: (copy) v_u_3, (copy) v_u_31, (copy) v_u_21, (copy) v_u_19, (copy) v_u_28, (copy) v_u_50, (copy) v_u_17, (copy) v_u_60, (copy) v_u_369, (copy) v_u_69, (copy) v_u_83, (copy) v_u_22, (copy) v_u_23, (copy) v_u_370, (copy) v_u_58, (copy) v_u_11, (copy) v_u_20, (copy) v_u_97, (copy) v_u_26, (copy) v_u_13, (ref) v_u_12, (copy) v_u_8, (copy) v_u_7, (copy) v_u_2, (copy) v_u_91, (copy) v_u_24, (copy) v_u_41, (copy) v_u_4, (copy) v_u_16
	local v373 = p_u_372.ny or {}
	local v_u_374 = v373.tier or (p_u_371.nyTier or 2)
	local v_u_375 = v373.drops or {}
	local v376 = v_u_3.Page(p_u_371, p_u_372.win and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\130\224\184\132\224\185\136\224\184\153\224\185\128\224\184\161\224\184\163\224\184\180\224\185\128\224\184\148\224\184\181\224\184\162\224\184\153\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136" or "MERIDIAN DEFEATED") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\178\224\184\165\224\185\128\224\184\167\224\184\165\224\184\178\224\185\129\224\184\149\224\184\129\224\184\170\224\184\165\224\184\178\224\184\162" or "TIME SHATTERED"), 970, 452)
	p_u_371.modalPage = "battle_result"
	p_u_371.nyTier = v_u_374
	local v377 = v373.errors or 0
	local v378 = (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 " or "MISSES ") .. v377 .. (p_u_371.gui:GetAttribute("ThaiText") == true and " \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "")
	if p_u_372.win and v_u_374 == 3 then
		v378 = v373.row == "perfect" and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\165\224\184\178\224\184\148 / \224\185\128\224\184\163\224\184\149\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" or "0 MISSES / BEST RATES") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\158\224\184\165\224\184\178\224\184\148 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 / \224\185\128\224\184\163\224\184\149\224\184\165\224\184\148\224\184\165\224\184\135" or "1 MISS / LOWER RATES")
	elseif p_u_372.win and v_u_374 == 2 then
		v378 = v378 .. (p_u_371.gui:GetAttribute("ThaiText") == true and " / \224\185\128\224\184\163\224\184\149\224\184\163\224\184\178\224\184\149\224\184\163\224\184\181" or " / NIGHT RATES")
	end
	local v379 = v_u_31(p_u_371, v_u_374) .. "    /    " .. (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\156\224\184\153\224\184\182\224\184\129 " or "SEALS ") .. (v373.completed or 0) .. "/3    /    " .. v378 .. "    /    " .. (p_u_372.time or 0) .. (p_u_371.gui:GetAttribute("ThaiText") == true and " \224\184\167\224\184\180" or "s")
	local v380 = v_u_21
	v_u_3.Text(v376, "Report", v379, 24, 50, 922, 45, 21, v380 or v_u_19, v_u_28).AutoLocalize = false
	local v381 = v_u_50(v376, "Outcome", 24, 103, 922, 201, v_u_17)
	if #v_u_375 > 0 then
		local v382 = 910 / #v_u_375
		local v383 = math.floor(v382)
		local v384 = math.min(292, v383)
		for v385, v386 in ipairs(v_u_375) do
			local v387 = 461 + (v385 - (#v_u_375 + 1) / 2) * v384
			local v388 = math.floor(v387)
			local v389 = v_u_60[v386.def] or v386.def
			local v390 = v_u_369[v386.where] or v_u_369.bag
			local v391 = v386.bonus == true
			local v392 = v_u_69(p_u_371, v389)
			if v391 then
				local v393 = v386.quantity
				v392 = v392 .. " x" .. tostring(v393)
			end
			v_u_83(v381, v389, v388 - 47, 12, 94)
			local v394 = "Name" .. v385
			local v395 = v388 - v384 / 2 + 3
			local v396 = v384 - 6
			local v397 = v391 and v_u_22 or v_u_23
			v_u_3.Text(v381, v394, v392, v395, 112, v396, 45, 17, v397 or v_u_19, v_u_28).AutoLocalize = false
			local v398 = "Where" .. v385
			local v399 = v390[1]
			local v400 = v390[2]
			if p_u_371.gui:GetAttribute("ThaiText") == true then
				v399 = v400 or v399
			end
			local v401 = v388 - v384 / 2 + 3
			local v402 = v384 - 6
			local v403 = v386.where == "pending" and v_u_22 or v_u_21
			v_u_3.Text(v381, v398, v399, v401, 157, v402, 36, 15, v403 or v_u_19, v_u_28).AutoLocalize = false
		end
	else
		local v404 = v_u_370[v373.reason] or v_u_370.defeat
		local v405 = v_u_374 == 1 and v373.reason == "late" and { "Practice ended after three timeouts in a row.", "\224\184\136\224\184\154\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\185\128\224\184\158\224\184\163\224\184\178\224\184\176\224\184\155\224\184\165\224\185\136\224\184\173\224\184\162\224\185\131\224\184\171\224\185\137\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\149\224\184\180\224\184\148\224\184\129\224\184\177\224\184\153" } or v404
		local v406, v407, v408, v409
		if p_u_372.win then
			v406 = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "Checking rewards\226\128\166"
			v_u_58(v381, "meridian", 29, 10, 184, 184)
			v407 = p_u_372.win and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\153\224\184\176" or "VICTORY") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\129\224\184\158\224\185\137" or "DEFEAT")
			v408 = v_u_22
			v_u_3.Text(v381, "Status", v407, 239, 36, 657, 49, 25, v408 or v_u_19, v_u_28).AutoLocalize = false
			v409 = v_u_19
			v_u_3.Text(v381, "Why", v406, 239, 85, 657, 78, 19, v409 or v_u_19, v_u_28).AutoLocalize = false
		else
			v406 = v405[1]
			local v410 = v405[2]
			if p_u_371.gui:GetAttribute("ThaiText") == true then
				v406 = v410 or v406
			end
			if v406 then
				v_u_58(v381, "meridian", 29, 10, 184, 184)
				v407 = p_u_372.win and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\153\224\184\176" or "VICTORY") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\129\224\184\158\224\185\137" or "DEFEAT")
				v408 = v_u_22
				v_u_3.Text(v381, "Status", v407, 239, 36, 657, 49, 25, v408 or v_u_19, v_u_28).AutoLocalize = false
				v409 = v_u_19
				v_u_3.Text(v381, "Why", v406, 239, 85, 657, 78, 19, v409 or v_u_19, v_u_28).AutoLocalize = false
			else
				v406 = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "Checking rewards\226\128\166"
				v_u_58(v381, "meridian", 29, 10, 184, 184)
				v407 = p_u_372.win and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\138\224\184\153\224\184\176" or "VICTORY") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\129\224\184\158\224\185\137" or "DEFEAT")
				v408 = v_u_22
				v_u_3.Text(v381, "Status", v407, 239, 36, 657, 49, 25, v408 or v_u_19, v_u_28).AutoLocalize = false
				v409 = v_u_19
				v_u_3.Text(v381, "Why", v406, 239, 85, 657, 78, 19, v409 or v_u_19, v_u_28).AutoLocalize = false
			end
		end
	end
	local v_u_411 = v_u_11 and 0 or #(p_u_371.p.nyPendingGear or {})
	local v_u_412 = ((p_u_371.p.fighterItems or {}).ny_aster or 0) > 0
	local v413
	if #v_u_375 > 0 then
		v413 = v_u_375[#v_u_375].keyFull
	else
		v413 = false
	end
	local v414 = not p_u_372.win and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\138\224\184\153\224\184\176\224\184\136\224\184\182\224\184\135\224\185\132\224\184\148\224\185\137\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165 \224\184\163\224\184\173\224\184\154\224\184\151\224\184\181\224\185\136\224\185\129\224\184\158\224\185\137\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\148\224\184\163\224\184\173\224\184\155" or "No loot on defeat. Win to earn rewards.") or ((v_u_11 or v373.preview) and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\173\224\184\154\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154\224\185\131\224\184\153 Studio \224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\129\224\184\178\224\184\163\224\184\163\224\184\177\224\184\154\224\184\171\224\184\163\224\184\183\224\184\173\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "STUDIO PREVIEW  /  NO REWARDS OR ITEMS SAVED") or v413 and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\149\224\185\135\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167 \224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 EXP \224\185\131\224\184\171\224\184\141\224\185\136\224\185\129\224\184\151\224\184\153 1 \224\185\128\224\184\165\224\185\136\224\184\161" or "Key limit reached. You received a large XP scroll instead.")) or (v_u_411 > 0 and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\151\224\184\181\224\185\136\224\184\167\224\185\136\224\184\178\224\184\135\224\184\170\224\184\179\224\184\171\224\184\163\224\184\177\224\184\154\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\129\224\184\148\224\184\163\224\184\177\224\184\154\224\185\131\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140" or "Free up gear space, then collect from the event menu.") or v_u_374 == 1 and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\163\224\184\173\224\184\154\224\184\157\224\184\182\224\184\129\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\130\224\184\173\224\184\135\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161 \224\184\138\224\184\153\224\184\176\224\184\163\224\184\178\224\184\149\224\184\163\224\184\181\224\184\171\224\184\163\224\184\183\224\184\173\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\135\224\184\132\224\184\183\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\165\224\184\184\224\185\137\224\184\153 Secret" or "Practice gives a bonus only. Win Night or Midnight to roll for Secrets.") or (v_u_412 and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\156\224\184\153\224\184\182\224\184\129\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\163\224\184\177\224\184\154\224\184\163\224\185\136\224\184\178\224\184\135\224\184\155\224\184\129\224\184\149\224\184\180 \224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\184\159\224\184\163\224\184\181\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\150\224\184\182\224\184\135\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 60" or "Unseal in Bag for base Aster. Awaken for free at Lv 60.") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\171\224\184\165\224\184\177\224\184\135\224\184\136\224\184\154\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140 \224\185\128\224\184\151\224\184\163\224\184\148\224\185\132\224\184\148\224\185\137\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\129\224\184\173\224\184\170\224\185\128\224\184\151\224\184\173\224\184\163\224\185\140\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\184\156\224\184\153\224\184\182\224\184\129\224\185\129\224\184\165\224\184\176\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\173\224\184\135\224\184\138\224\184\180\224\185\137\224\184\153" or "Only sealed Aster and the two gears unlock for trade after the event.")))
	local v415 = v_u_20
	v_u_3.Text(v376, "Note", v414, 24, 307, 922, 47, 17, v415 or v_u_19, v_u_28).AutoLocalize = false
	local v416 = v_u_11 and (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\163\224\184\173\224\184\154\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154" or "EXIT PREVIEW") or (p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\130\224\184\171\224\184\161\224\184\148\224\185\132\224\184\161\224\185\136\224\184\170\224\184\180\224\185\137\224\184\153\224\184\170\224\184\184\224\184\148" or "INFINITE")
	local function v417()
		-- upvalues: (ref) v_u_97, (copy) p_u_371, (copy) p_u_372
		v_u_97(p_u_371, p_u_372.battleId)
	end
	local v418 = v_u_26
	v_u_3.Button(v376, "Return", v416, 24, 366, 222, 63, v417, v418 or v_u_26, 19).AutoLocalize = false
	local v419 = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" or "BAG"
	local function v421()
		-- upvalues: (copy) v_u_411, (copy) p_u_371, (copy) v_u_412, (ref) v_u_13, (copy) v_u_375
		if v_u_411 > 0 then
			p_u_371:Gear()
			return
		elseif v_u_412 then
			v_u_13.Acquire(p_u_371)
		else
			local v420 = v_u_375[#v_u_375]
			if v420 and v420.bonus then
				p_u_371.inventoryFilter = (v420.def == "ore" or v420.def == "elementkey") and "materials" or "consumables"
				p_u_371.inventorySelected = nil
			end
			p_u_371:Inventory(true)
		end
	end
	local v422 = v_u_26
	v_u_3.Button(v376, "Bag", v419, 254, 366, 195, 63, v421, v422 or v_u_26, 19).AutoLocalize = false
	local v423 = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140" or "EVENT"
	local function v425()
		-- upvalues: (ref) v_u_12, (ref) v_u_8, (ref) v_u_7, (ref) v_u_11, (ref) v_u_2, (copy) p_u_371, (ref) v_u_13, (copy) v_u_374
		v_u_12 = v_u_12 or v_u_8.scheduled(v_u_7)
		local v424
		if v_u_12 == nil then
			v424 = false
		else
			v424 = v_u_12.active(v_u_11 and v_u_12.opens or v_u_2.SummonNow())
		end
		if v424 or (v_u_11 and 0 or #(p_u_371.p.nyPendingGear or {})) > 0 then
			v_u_13.Open(p_u_371, v_u_374)
		else
			p_u_371:Modes()
		end
	end
	local v426 = v_u_26
	local v_u_427 = v_u_3.Button(v376, "Event", v423, 457, 366, 208, 63, v425, v426 or v_u_26, 19)
	v_u_427.AutoLocalize = false
	local v428 = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "PLAY AGAIN"
	local function v429()
		-- upvalues: (ref) v_u_91, (copy) p_u_371, (copy) v_u_374
		v_u_91(p_u_371, v_u_374)
	end
	local v430 = v_u_24
	local v_u_431 = v_u_3.Button(v376, "Retry", v428, 673, 366, 273, 63, v429, v430 or v_u_26, 19)
	v_u_431.AutoLocalize = false
	v_u_41(p_u_371, v_u_431, function(p432)
		-- upvalues: (copy) v_u_411, (copy) v_u_427, (copy) p_u_371, (copy) v_u_431, (ref) v_u_4, (ref) v_u_16
		if not p432 then
			if v_u_411 == 0 then
				v_u_427.Text = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\185\130\224\184\171\224\184\161\224\184\148\224\184\173\224\184\183\224\185\136\224\184\153" or "MODES"
			end
			v_u_431.Text = p_u_371.gui:GetAttribute("ThaiText") == true and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED"
			v_u_431.Interactable = false
			v_u_4.PaintButton(v_u_431, v_u_16)
		end
	end)
end
return v_u_13
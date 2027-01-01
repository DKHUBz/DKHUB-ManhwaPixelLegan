-- Path : ReplicatedStorage.ManhwaPixel.SummonMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.CommerceCatalog)
local v_u_5 = require(script.Parent.LuckySummon)
local v_u_6 = game:GetService("TweenService")
local v_u_7 = v_u_2.C
local v_u_8 = {}
local v_u_9 = v_u_3.Text
local v_u_10 = v_u_3.Button
local v_u_11 = v_u_3.Panel
function v_u_8.LuckyAllowed(p12) -- name: LuckyAllowed
	local v13 = p12.paidRandomAllowed == true or (p12.previewState and true or false)
	if v13 then
		local v14 = p12.p.entitlements
		if v14 then
			v14 = p12.p.entitlements.dropBlocked
		end
		v13 = not v14
	end
	return v13
end
function v_u_8.Checking(p15, p16) -- name: Checking
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v17 = not p15.previewState
	if v17 then
		v17 = v_u_5.checking(p15.p, p16 or v_u_1.SummonNow())
	end
	return v17
end
function v_u_8.LuckyLabel(p18, p19) -- name: LuckyLabel
	-- upvalues: (copy) v_u_8, (copy) v_u_5, (copy) v_u_4
	local v20 = p18.gui:GetAttribute("ThaiText")
	if v_u_8.Checking(p18, p19) then
		return v20 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154 Lucky \195\1512" or "CHECKING Lucky \195\1512"
	end
	if not v_u_5.active(p18.p, p19) then
		return "Lucky \195\1512  /  " .. v_u_4.lucky.hours .. (v20 and " \224\184\138\224\184\161." or "H")
	end
	local v21 = v_u_5.format(v_u_5.remaining(p18.p, p19))
	local v22 = "Lucky \195\1512   "
	if v20 then
		v21 = v21:gsub("d ", " \224\184\167\224\184\177\224\184\153 ") or v21
	end
	return v22 .. v21
end
function v_u_8.RatesChanged(p23, p24) -- name: RatesChanged
	local v25 = p23.gui:GetAttribute("ThaiText")
	if p24 then
		p23:Toast(v25 and "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\170\224\184\184\224\185\136\224\184\161\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180\224\185\129\224\184\165\224\185\137\224\184\167 \226\128\162 \224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153" or "AUTO STOPPED / SUMMON ODDS CHANGED", true)
	else
		p23:Toast(v25 and "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153 \224\185\130\224\184\155\224\184\163\224\184\148\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\129\224\185\136\224\184\173\224\184\153\224\184\170\224\184\184\224\185\136\224\184\161\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "ODDS CHANGED / REVIEW BEFORE SUMMONING", true)
	end
end
function v_u_8.WatchOdds(p_u_26, p_u_27, p_u_28, p_u_29, p_u_30, p31, p_u_32, p33) -- name: WatchOdds
	-- upvalues: (copy) v_u_8, (copy) v_u_5, (copy) v_u_1
	local v_u_34 = p_u_26.overlay
	local v_u_35 = table.concat(p_u_29.featured, ",")
	local v_u_36 = p_u_26.p.pity
	local v_u_37 = p_u_26.paidRandomAllowed == true
	local v_u_38 = v_u_8.LuckyAllowed(p_u_26)
	local v_u_39 = v_u_5.active(p_u_26.p, p31 or v_u_1.SummonNow())
	local v_u_40 = v_u_8.Checking(p_u_26, p31)
	local v_u_41 = p33 or function()
		-- upvalues: (copy) p_u_26, (copy) p_u_30
		p_u_26:SummonOdds(p_u_30)
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_27, (copy) p_u_26, (copy) v_u_34, (ref) v_u_1, (copy) p_u_28, (copy) p_u_29, (copy) v_u_35, (copy) v_u_41, (copy) v_u_36, (copy) v_u_37, (copy) v_u_38, (ref) v_u_8, (copy) v_u_39, (ref) v_u_5, (copy) v_u_40, (copy) p_u_32
		while p_u_27.Parent and p_u_26.overlay == v_u_34 do
			task.wait(0.4)
			if not p_u_27.Parent or p_u_26.overlay ~= v_u_34 then
				break
			end
			local v42 = v_u_1.SummonNow()
			local v43 = v_u_1.SummonBannerInfo(p_u_28, v42)
			if v43.endsAt ~= p_u_29.endsAt or (v43.name ~= p_u_29.name or table.concat(v43.featured, ",") ~= v_u_35) then
				if p_u_28 == "limited" then
					p_u_26:StopAutoRoll()
					if not v_u_1.LimitedOpen(v42) then
						p_u_26.summonBanner = "standard"
					end
				end
				v_u_41()
				return
			end
			if p_u_26.p.pity ~= v_u_36 or (v_u_37 ~= (p_u_26.paidRandomAllowed == true) or (v_u_38 ~= v_u_8.LuckyAllowed(p_u_26) or (v_u_39 ~= v_u_5.active(p_u_26.p, v42) or v_u_40 ~= v_u_8.Checking(p_u_26, v42)))) then
				v_u_41()
				return
			end
			if not (v_u_39 and (p_u_32 and p_u_32.Parent)) then
				continue
			end
			p_u_32.Text = v_u_8.LuckyLabel(p_u_26, v42)
		end
	end)
end
function v_u_8.Attach(p44) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_7, (copy) v_u_11, (copy) v_u_9, (copy) v_u_10, (copy) v_u_3, (copy) v_u_8, (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	local v_u_45 = Enum.TextXAlignment.Center
	local function v_u_59(p46) -- name: clockString
		local v47 = math.floor(p46)
		local v48 = math.max(0, v47)
		if v48 >= 86400 then
			local v49 = string.format
			local v50 = v48 / 86400
			local v51 = math.floor(v50)
			local v52 = v48 / 3600
			return v49("%dd %02dh", v51, math.floor(v52) % 24)
		end
		if v48 < 3600 then
			local v53 = string.format
			local v54 = v48 / 60
			return v53("%02d:%02d", math.floor(v54), v48 % 60)
		end
		local v55 = string.format
		local v56 = v48 / 3600
		local v57 = math.floor(v56)
		local v58 = v48 / 60
		return v55("%02d:%02d:%02d", v57, math.floor(v58) % 60, v48 % 60)
	end
	local function v_u_65(p60) -- name: totals
		-- upvalues: (ref) v_u_1
		local v61 = {
			0,
			0,
			0,
			0,
			0,
			0
		}
		for v62, v63 in pairs(p60) do
			local v64 = v_u_1.Heroes[v62].r
			v61[v64] = v61[v64] + v63
		end
		return v61
	end
	local function v_u_70(p66) -- name: heroNames
		-- upvalues: (ref) v_u_1
		local v67 = {}
		for _, v68 in ipairs(p66) do
			local v69 = v_u_1.Heroes[v68].shortName or v_u_1.Heroes[v68].name
			table.insert(v67, v69)
		end
		return table.concat(v67, " + ")
	end
	local function v_u_110(p_u_71, p72, p_u_73, p_u_74) -- name: autoOptions
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_7, (ref) v_u_11, (ref) v_u_9, (ref) v_u_10, (copy) v_u_45
		if p72:FindFirstChild("AutoOptionsLayer") then
			return
		else
			local v_u_75 = v_u_1.HasPass(p_u_71.p, "autoskip")
			local v_u_76 = p_u_71.summonRepeat
			if p_u_71.busy or (p_u_71.summonBusy or v_u_76 and v_u_76.pending) then
				p_u_71:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
			else
				local v_u_77 = require(script.Parent.UtilityMenus)
				local v_u_78 = v_u_2.Frame(p72, "AutoOptionsLayer", 0, 0, p72.Size.X.Offset, p72.Size.Y.Offset, v_u_7.bg)
				v_u_78.Size = UDim2.fromScale(1, 1)
				v_u_78.ZIndex = p72.ZIndex + 120
				v_u_78.BackgroundTransparency = 0.15
				v_u_78.Active = true
				local v79 = Instance.new("TextButton")
				v79.Name = "AutoInputShield"
				v79.Text = ""
				v79.BackgroundTransparency = 1
				v79.Size = UDim2.fromScale(1, 1)
				v79.ZIndex = v_u_78.ZIndex
				v79.Selectable = false
				v79.Parent = v_u_78
				local v80 = v_u_11
				local v81 = (p72.Size.X.Offset - 808) / 2
				local v_u_82 = v80(v_u_78, "AutoOptionsCard", math.floor(v81), v_u_75 and 32 or 174, 808, v_u_75 and 618 or 264, Color3.fromHex("609FE9"))
				local v_u_83 = false
				local function v85() -- name: done
					-- upvalues: (copy) p_u_71, (copy) v_u_78, (copy) v_u_76, (ref) v_u_83, (ref) v_u_1, (copy) p_u_73, (copy) p_u_74
					local v84 = p_u_71.modalPage == "summon" and p_u_71.overlay
					if v84 then
						v84 = v_u_78:IsDescendantOf(p_u_71.overlay)
					end
					if v84 then
						if p_u_71.busy then
							p_u_71:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
						else
							if v_u_76 and v_u_76.options == v_u_78 then
								v_u_76.options = nil
							end
							v_u_78:Destroy()
							if v_u_83 or v_u_1.SummonNow() >= p_u_71.summonEpoch then
								p_u_71:Summon(p_u_73, p_u_74)
							end
						end
					else
						return
					end
				end
				v_u_9(v_u_82, "AutoTitle", "AUTO SETTINGS", 24, 14, 470, 38, 25, v_u_7.gold)
				if v_u_76 then
					v_u_9(v_u_82, "AutoPaused", v_u_76.confirmRoll and "PAUSED" or "AUTO PAUSED UNTIL YOU CLOSE THIS MENU", 24, 54, 720, 24, 14, v_u_7.cyan)
				end
				v_u_10(v_u_82, "AutoOptionsDone", "DONE", 604, 14, 180, 54, v85, v_u_7.blue, 19)
				local v_u_86 = {}
				local function v_u_92() -- name: paint
					-- upvalues: (ref) v_u_1, (copy) p_u_71, (copy) v_u_86, (copy) v_u_77, (ref) v_u_2, (ref) v_u_7, (copy) v_u_82, (copy) v_u_75
					local v87 = v_u_1.HideAutoResults(p_u_71.p)
					for _, v88 in ipairs(v_u_86) do
						local v89 = v_u_77.AutoValue(p_u_71.p, v88.key)
						v88.toggle.Text = v89 and "ON" or "OFF"
						v_u_2.PaintButton(v88.toggle, v89 and v_u_7.green or v_u_7.line)
						v88.title.TextColor3 = v88.dependent and not v87 and v_u_7.muted or v_u_7.silver
					end
					local v90 = v_u_82.AutoHint
					local v91 = v_u_75
					if v91 then
						v91 = not v87
					end
					v90.Visible = v91
				end
				local function v105(p93, p94, p_u_95, p96) -- name: option
					-- upvalues: (ref) v_u_11, (copy) v_u_82, (ref) v_u_7, (ref) v_u_9, (ref) v_u_10, (copy) p_u_71, (copy) v_u_78, (ref) v_u_1, (copy) v_u_77, (ref) v_u_83, (copy) v_u_92, (copy) v_u_86
					local v_u_97 = p93[1]
					local v98 = 84 + (p94 - 1) * 71
					local v99 = v_u_11(v_u_82, "AutoRow_" .. v_u_97, 20, v98, 768, 66, p_u_95 and Color3.fromHex("d987ae") or v_u_7.line)
					local v100 = v_u_9(v99, "Name", p93[2], 16, 5, 538, 24, 19, v_u_7.silver)
					v_u_9(v99, "Description", p93[3], 16, 31, 548, 29, 14, v_u_7.muted)
					local v101 = v_u_86
					local v104 = {
						["key"] = v_u_97,
						["title"] = v100,
						["toggle"] = v_u_10(v99, "AutoToggle_" .. v_u_97, "OFF", 580, 7, 174, 52, function()
							-- upvalues: (ref) p_u_71, (ref) v_u_78, (copy) p_u_95, (ref) v_u_1, (copy) v_u_97, (ref) v_u_77, (ref) v_u_83, (ref) v_u_92
							local v102 = p_u_71.modalPage == "summon" and p_u_71.overlay
							if v102 then
								v102 = v_u_78:IsDescendantOf(p_u_71.overlay)
							end
							if v102 and (not p_u_71.busy and (p_u_95 or v_u_1.HasPass(p_u_71.p, "autoskip"))) then
								p_u_71:Request("Setting", {
									["key"] = v_u_97,
									["value"] = not v_u_77.AutoValue(p_u_71.p, v_u_97)
								}, function()
									-- upvalues: (ref) p_u_71, (ref) v_u_78, (ref) v_u_83, (ref) v_u_92
									local v103 = p_u_71.modalPage == "summon" and p_u_71.overlay
									if v103 then
										v103 = v_u_78:IsDescendantOf(p_u_71.overlay)
									end
									if v103 then
										v_u_83 = true
										v_u_92()
									end
								end)
							end
						end, v_u_7.line, 22),
						["dependent"] = p96
					}
					table.insert(v101, v104)
				end
				for v106, v107 in ipairs(v_u_77.DivineOptions) do
					v105(v107, v106, true, false)
				end
				if v_u_75 then
					for v108, v109 in ipairs(v_u_77.AutoOptions) do
						v105(v109, v108 + #v_u_77.DivineOptions, false, v108 > 2)
					end
				end
				v_u_9(v_u_82, "AutoHint", "TURN ON HIDE AUTO RESULTS TO USE THE LAST THREE OPTIONS", 20, 574, 768, 34, 15, v_u_7.gold, v_u_45)
				v_u_92()
				if v_u_76 then
					v_u_76.options = v_u_78
				end
			end
		end
	end
	function p44.ClearAutoDock(p111) -- name: ClearAutoDock
		local v112 = p111.autoSummonDock
		p111.autoSummonDock = nil
		p111.autoRollBalance = nil
		if v112 then
			v112:Destroy()
		end
	end
	local v_u_113 = require(script.Parent.DivineReveal)
	local function v_u_123(p114) -- name: bagNotice
		-- upvalues: (ref) v_u_1
		local v115 = 0
		local v116 = 0
		local v117 = 0
		local v118 = false
		local v119 = false
		local v120 = false
		for _, v121 in ipairs(p114) do
			if v121.r == 6 or v_u_1.Heroes[v121.key] and v_u_1.Heroes[v121.key].r == 6 then
				if v121.refund then
					v120 = true
				elseif v121.sealed then
					v118 = true
				else
					v119 = true
				end
			else
				if not v121.sealed then
					continue
				end
				if v121.key == "sage" then
					v117 = v117 + 1
				elseif v121.key == "enryu" then
					v116 = v116 + 1
				else
					v115 = v115 + 1
				end
			end
		end
		if v118 then
			return v117 + v116 + v115 > 0 and "SEALED DIVINE AND SECRET IN BAG" or "SEALED DIVINE IN BAG"
		end
		if v119 or v120 then
			local v122 = v119 and "DIVINE RECEIVED" or "DIVINE DUPLICATE / MYTHIC TOKEN"
			if v117 + v116 + v115 > 0 then
				v122 = v122 .. " / SEALED SECRET IN BAG" or v122
			end
			return v122
		end
		if v115 > 0 then
			return "SEALED SECRET IN BAG"
		end
		if v117 > 0 and v116 > 0 then
			return "SECRET IN BAG / JIN MORI x" .. v117 .. " + ENRYU x" .. v116
		end
		if v117 > 0 then
			return "SECRET IN BAG / JIN MORI x" .. v117
		end
		if v116 > 0 then
			return "SECRET IN BAG / ENRYU x" .. v116
		end
	end
	local function v_u_128(p124) -- name: detachedNotice
		-- upvalues: (copy) v_u_123, (ref) v_u_1
		local v125 = v_u_123(p124)
		if v125 then
			return v125
		end
		for _, v126 in ipairs(p124) do
			local v127 = v_u_1.Heroes[v126.key]
			if not v127 or v127.r ~= 4 then
				continue
			end
			if not v126.refund then
				return "MYTHIC RECEIVED"
			end
			v125 = "MYTHIC TOKEN RECEIVED"
		end
		return v125
	end
	function p44.StopAutoRoll(p_u_129) -- name: StopAutoRoll
		-- upvalues: (copy) v_u_128
		local v130 = p_u_129.summonRepeat
		local v_u_131 = p_u_129.overlay
		p_u_129:ClearAutoDock()
		p_u_129.summonRepeat = nil
		p_u_129.summonAuto = false
		if v130 then
			local v132 = v130.oddsReceipt
			if not v132 then
				if v130.trial or p_u_129.modalPage ~= "summon_reveal" then
					v132 = v130.units
				else
					v132 = false
				end
			end
			v130.oddsReceipt = nil
			v130.units = nil
			v130.ticket = nil
			if v132 then
				local v133 = v_u_128(v132)
				if v133 and p_u_129.Toast then
					p_u_129:Toast(v133)
				end
			end
			if typeof(v_u_131) == "Instance" then
				if p_u_129.modalPage == "summon_odds" then
					local v134 = v_u_131:FindFirstChild("OddsPaused", true)
					if v134 then
						v134:Destroy()
						return
					end
				else
					local v_u_135 = p_u_129.modalPage == "summon" and (v_u_131:FindFirstChild("SummonContinue", true) or v_u_131:FindFirstChild("SummonAuto", true))
					if v_u_135 then
						task.defer(function()
							-- upvalues: (copy) p_u_129, (copy) v_u_131, (copy) v_u_135
							if p_u_129.overlay == v_u_131 and (p_u_129.modalPage == "summon" and (v_u_135.Parent and not (p_u_129.summonRepeat or p_u_129.summonAuto))) then
								p_u_129:Summon(p_u_129.summonBanner, p_u_129.summonPaid)
							end
						end)
					end
				end
			end
		else
			return
		end
	end
	function p44.MinimizeAutoRoll(p_u_136, p137) -- name: MinimizeAutoRoll
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_7, (ref) v_u_9, (copy) v_u_45, (ref) v_u_10
		if not p137 or (p137 ~= p_u_136.summonRepeat or (not p_u_136.summonAuto or (p_u_136.previewState or (p137.trial or (not v_u_1.HideAutoResults(p_u_136.p) or p_u_136.p.onboarding and not p_u_136.p.onboarding.done))))) then
			return false
		end
		if p137.count ~= 1 and (p137.count ~= 10 and p137.count ~= 50) then
			return false
		end
		p_u_136:ClearAutoDock()
		local v138 = p_u_136.canvas:FindFirstChildOfClass("UIScale")
		if game:GetService("UserInputService").PreferredInput == Enum.PreferredInput.Touch then
			v138 = true
		elseif v138 then
			v138 = v138.Scale < 0.8
		end
		local v139, v140, v141, v142
		if v138 then
			v139 = 12
			v140 = 400
			v141 = 38
			v142 = 98
		else
			v139 = 6
			v140 = 288
			v141 = 25
			v142 = 37
		end
		local v143 = (v140 - v139 * 2) / 2
		local v_u_144 = v_u_2.Frame(p_u_136.canvas, "AutoSummonDock", 0, 0, v140, v141 + v142 + v139 / 2, v_u_7.bg)
		v_u_144.AnchorPoint = Vector2.new(1, 1)
		require(script.Parent.BattleHUD).Dock(p_u_136, v_u_144)
		v_u_144.ZIndex = 75
		p_u_136.autoSummonDock = v_u_144
		p137.dock = v_u_144
		p137.page = nil
		p137.options = nil
		local v145 = v_u_2.Integer(v_u_1.SummonTiers[p137.tier].cost * p137.count)
		v_u_9(v_u_144, "AutoRollCost", "AUTO x" .. p137.count .. " / " .. v145 .. " GEMS", 3, 2, v140 - 6, v141 - 4, v138 and 21 or 15, v_u_7.gold, v_u_45)
		v_u_10(v_u_144, "AutoRollStop", "STOP", v140 / 2 + v139 / 2, v141, v143, v142, function()
			-- upvalues: (copy) p_u_136, (copy) v_u_144
			local v146 = p_u_136.summonRepeat
			if v146 then
				if v146.dock == v_u_144 then
					if p_u_136.autoSummonDock ~= v_u_144 then
						v146 = false
					end
				else
					v146 = false
				end
			end
			if v146 then
				p_u_136:StopAutoRoll()
				p_u_136:Toast("AUTO SUMMON OFF")
			end
		end, v_u_7.red, v138 and 26 or 16)
		p137.confirmRoll = nil
		p_u_136.autoRollBalance = v_u_9(v_u_2.Frame(v_u_144, "AutoRollWallet", v139 / 2, v141, v143, v142, v_u_7.panel), "AutoRollBalance", "", 3, 0, v143 - 6, v142, v138 and 23 or 15, v_u_7.cyan, v_u_45)
		p_u_136:UpdateAutoDock()
		return true
	end
	function p44.UpdateAutoDock(p147) -- name: UpdateAutoDock
		-- upvalues: (ref) v_u_2
		local v148 = p147.autoSummonDock
		if v148 then
			local v149 = p147.summonRepeat
			if v149 and v149.dock == v148 then
				local v150 = p147.autoRollBalance
				if v150 and v150.Parent then
					v150.Text = v_u_2.Integer(p147.p.gems) .. " GEMS"
				end
			else
				p147:ClearAutoDock()
			end
		else
			return
		end
	end
	function p44.Summon(p_u_151, p152, p153) -- name: Summon
		-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_2, (ref) v_u_10, (ref) v_u_7, (ref) v_u_9, (copy) v_u_45, (ref) v_u_11, (copy) v_u_70, (copy) v_u_59, (ref) v_u_8, (ref) v_u_5, (copy) v_u_65, (copy) v_u_110, (ref) v_u_4
		local v154 = p_u_151.summonRepeat
		if p_u_151.autoSummonDock then
			if v154 then
				v154.dock = nil
			end
			p_u_151:ClearAutoDock()
		end
		if v154 then
			v154.odds = nil
		end
		p_u_151.summonOddsTier = nil
		if not v_u_1.SkipSummons(p_u_151.p) or (p_u_151.p.settings.showMythicPulls or p_u_151.summonAuto and (v_u_1.HideAutoResults(p_u_151.p) and p_u_151.p.settings.autoRareReveal)) then
			require(script.Parent.SummonSpectacle).Warm()
		end
		local v_u_155
		if (p152 == true and true or p153) == true then
			v_u_155 = p_u_151.paidRandomAllowed == true
		else
			v_u_155 = false
		end
		local v_u_156 = type(p152) == "string" and p152 or (p_u_151.summonBanner or (v_u_1.LimitedOpen(v_u_1.SummonNow()) and "limited" or "standard"))
		local v157 = v_u_1.SummonNow()
		if v_u_156 == "limited" and not v_u_1.LimitedOpen(v157) then
			p_u_151:StopAutoRoll()
			v_u_156 = "standard"
		end
		if p_u_151.summonRepeat and (p_u_151.summonRepeat.banner ~= v_u_156 or p_u_151.summonRepeat.tier ~= p_u_151.summonTier) then
			p_u_151:StopAutoRoll()
		end
		p_u_151.summonBanner = v_u_156
		p_u_151.summonPaid = v_u_155 == true
		p_u_151.summonTier = p_u_151.summonTier or 1
		local v_u_158 = v_u_1.SummonBannerInfo(v_u_156, v157)
		if v_u_156 == "limited" and (p_u_151.summonRepeat and p_u_151.summonRepeat.endsAt ~= v_u_158.endsAt) then
			p_u_151:StopAutoRoll()
		end
		p_u_151.summonEpoch = v_u_158.endsAt
		local v159 = v_u_1.SummonTiers[p_u_151.summonTier]
		p_u_151.summonTransition = true
		local v160 = v_u_1.HideAutoResults(p_u_151.p)
		local v_u_161 = v_u_3.Page(p_u_151, "SUMMON HUNTERS", 1072, v160 and 740 or 686, function()
			-- upvalues: (copy) p_u_151
			p_u_151:Close()
		end)
		p_u_151.summonTransition = nil
		if p_u_151.summonRepeat then
			p_u_151.summonRepeat.page = p_u_151.overlay
		end
		p_u_151.modalPage = "summon"
		v_u_161:SetAttribute("Banner", v_u_156)
		local v162 = v_u_2.MenuSteps(p_u_151)
		if p_u_151.imageStream then
			p_u_151.imageStream.Starter(p_u_151.overlay)
		end
		local v_u_163 = v_u_1.LimitedOpen(v157)
		if v_u_163 then
			v_u_10(v_u_161, "SummonLimited", "LIMITED / " .. v_u_1.SummonBannerInfo("limited", v157).name, 24, 45, 408, 49, function()
				-- upvalues: (copy) p_u_151
				p_u_151:Summon("limited")
			end, v_u_156 == "limited" and v_u_7.orange or v_u_7.line, 19)
			v_u_10(v_u_161, "SummonStandard", "STANDARD", 444, 45, 290, 49, function()
				-- upvalues: (copy) p_u_151
				p_u_151:Summon("standard")
			end, v_u_156 == "standard" and v_u_7.orange or v_u_7.line, 20)
		else
			v_u_9(v_u_161, "SummonStandard", "STANDARD  /  FEATURED ROTATION", 24, 45, 706, 49, 22, v_u_7.gold, v_u_45)
		end
		v_u_10(v_u_161, "SummonIndex", "ALL HUNTERS", 746, 45, 302, 49, function()
			-- upvalues: (copy) p_u_151
			p_u_151.indexReturn = "summon"
			p_u_151:Index()
		end, v_u_7.blue, 20)
		require(script.Parent.LootNotices).Bind(p_u_151, v_u_161:FindFirstChild("SummonIndex"), "hunterIndex", 20, -10, 7)
		if p_u_151.summonRepeat or v162() then
			local v164 = v_u_11(v_u_161, "OriginalSummonBanner", 24, 108, 1024, 378, v_u_156 == "limited" and Color3.fromHex("A488FE") or Color3.fromHex("529CE9"))
			local v165 = v_u_3.Frame(v164, "BannerArtwork", 4, 4, 1016, 370)
			v165.ClipsDescendants = true
			v165.BackgroundTransparency = 0
			v165.BackgroundColor3 = v_u_156 == "limited" and Color3.fromHex("422740") or Color3.fromHex("263a59")
			local v166
			if v_u_156 == "limited" then
				v166 = not v_u_158.whiteGhost
			else
				v166 = false
			end
			local v167 = v_u_158.whiteGhost and v_u_1.Assets.SummonLimitedBanner or (v166 and require(script.Parent.UD1InventoryArt).worlds or v_u_1.Assets.SummonStandardBanner)
			if v167 then
				local v168 = Instance.new("ImageLabel")
				v168.Name = "BannerIllustration"
				v168.BackgroundTransparency = 1
				v168.Image = v167
				v168.ResampleMode = Enum.ResamplerMode.Pixelated
				if v166 then
					require(script.Parent.UD1InventoryArt).apply(v168, 5, "stages")
				end
				v168.ScaleType = Enum.ScaleType.Crop
				v168.Size = UDim2.fromScale(1, 1)
				v168.ZIndex = v165.ZIndex + 1
				v168.Parent = v165
			end
			local v169 = v_u_2.Frame(v165, "TitleScrim", 0, 0, 620, 370, v_u_7.bg)
			v169.ZIndex = v165.ZIndex + 2
			local v170 = Instance.new("UIGradient")
			v170.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.04), NumberSequenceKeypoint.new(0.5, 0.19), NumberSequenceKeypoint.new(1, 1) })
			v170.Parent = v169
			local v171 = v_u_3.Frame(v165, "FeaturedStage", 0, 4, 1016, 362)
			v171.ZIndex = v165.ZIndex + 3
			local v172 = v_u_158.featured
			local v173 = v172[1]
			local v174 = v_u_1.Heroes[v173]
			if v_u_158.whiteGhost then
				v_u_2.AnimatedPortrait(v171, v172[2], 554, 67, 174, false, nil, "featured")
				v_u_2.AnimatedPortrait(v171, v173, 371, 94, 190, false, nil, "featured")
			elseif v172[2] then
				v_u_2.AnimatedPortrait(v171, v172[2], 554, 79, 202, false, nil, "featured")
				v_u_2.AnimatedPortrait(v171, v173, 360, 78, 204, false, nil, "featured")
			else
				v_u_2.AnimatedPortrait(v171, v173, 397, 33, 320, false, nil, "featured")
			end
			if v_u_158.whiteGhost then
				v_u_9(v171, "FeaturedHeading", "LIMITED FEATURED MYTHICS", 22, 37, 372, 29, 20, v_u_7.gold)
				v_u_9(v171, "FeaturedName", v_u_70(v172), 22, 73, 375, 66, 38, v_u_7.silver)
				v_u_9(v171, "FeaturedSeries", "LOOKISM", 22, 148, 361, 29, 20, v_u_7.cyan)
				v_u_9(v171, "FeaturedAwakening", "ULTRA INSTINCT  /  MOONLIGHT BLADES", 22, 203, 352, 54, 19, v_u_7.silver)
			else
				v_u_9(v171, "FeaturedHeading", v_u_156 == "limited" and "LIMITED MYTHICS" or "FEATURED MYTHIC", 22, 37, 340, 29, 20, v_u_7.gold)
				v_u_9(v171, "FeaturedName", v172[2] and v174.name .. "\n+ " .. v_u_1.Heroes[v172[2]].name or v_u_70(v172), 22, 73, 340, 70, v172[2] and 27 or 38, v_u_7.silver)
				v_u_9(v171, "FeaturedSeries", v174.series, 22, 148, 340, 29, 20, v_u_7.cyan)
				v_u_9(v171, "FeaturedAwakening", v172[2] and "MYTHIC / 1 OF 2" or "AWAKENS INTO " .. v174.awakenName, 22, 203, 340, 54, 19, v_u_7.silver)
			end
			v_u_2.Badges(v171, v173, false, 22, 277, 30)
			if p_u_151.summonRepeat or v162() then
				local v175 = v_u_11(v171, "BannerDetails", 737, 11, 267, 322, Color3.fromHex("66BEED"))
				if v_u_156 == "limited" then
					v_u_9(v175, "LimitedHeading", v_u_158.whiteGhost and "LIMITED ONLY" or "MYTHIC PAIR", 12, 7, 243, 28, 19, v_u_7.gold, v_u_45)
					v_u_9(v175, "LimitedNotice", v_u_158.whiteGhost and "Gun Park and Goo Kim leave summons when this event ends." or (p_u_151.gui:GetAttribute("ThaiText") and "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\132\224\184\185\224\185\136\224\184\153\224\184\181\224\185\137 \224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\173\224\184\135\224\184\149\224\184\185\224\185\137\224\184\161\224\184\181\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140" or "Only this Mythic pair. Secret and Divine in both banners."), 12, 37, 243, 58, 16, v_u_7.silver, v_u_45)
				else
					v_u_9(v175, "NextHeading", "NEXT UP", 14, 9, 238, 25, 17, v_u_7.gold)
					for v176, v177 in ipairs(v_u_158.nextFeatured) do
						v_u_2.Portrait(v175, v177, 12 + (v176 - 1) * 35, 40, 48, false, 0.66)
					end
					local v178 = #v_u_158.nextFeatured > 1 and 100 or 70
					v_u_9(v175, "NextFeature", v_u_70(v_u_158.nextFeatured), v178, 40, 253 - v178, 48, 16, v_u_7.silver)
				end
				local v_u_179 = v_u_9(v175, "NextPickTimer", "", 13, 98, 238, 28, 22, v_u_7.cyan, v_u_45)
				v_u_9(v175, "PityTitle", "MYTHIC PITY", 12, 135, 243, 26, 19, v_u_7.gold, v_u_45)
				local v180, v_u_181 = v_u_2.Bar(v175, 12, 165, 243, 30, p_u_151.p.pity, 5000, v_u_7.pink)
				local v182 = v_u_9
				local v183 = v_u_2.Integer
				local v184 = p_u_151.p.pity
				local v_u_185 = v182(v180, "SummonPity", v183((math.min(v184, 5000))) .. " / 5,000", 0, 0, 243, 30, 17, v_u_7.silver, v_u_45)
				local v_u_186 = v_u_10(v175, "SummonFree", "", 11, 204, 245, 46, function()
					-- upvalues: (ref) v_u_1, (copy) p_u_151, (ref) v_u_59
					if v_u_1.SummonNow() >= p_u_151.p.freeAt then
						p_u_151:RollSummon(v_u_1.FreeSummonCount, false, true)
					else
						p_u_151:Toast("DAILY SUMMON IN " .. v_u_59(p_u_151.p.freeAt - v_u_1.SummonNow()))
					end
				end, v_u_7.green, 16)
				require(script.Parent.LootNotices).Bind(p_u_151, v_u_186, "freeSummon", 20, -7, 5)
				local v_u_187 = v_u_2.Gem
				v_u_187(v175, false, 10, 259, 24)
				v_u_187(v175, true, 10, 285, 24)
				local v_u_188 = v_u_9(v175, "SummonBalance", "GEMS " .. v_u_2.Integer(p_u_151.p.gems), 39, 259, 217, 26, 19, v_u_7.cyan, v_u_45)
				local v_u_189 = v_u_9(v175, "PaidBalance", "MOON " .. v_u_2.Integer(p_u_151.p.paidGems), 39, 285, 217, 26, 19, v_u_7.pink, v_u_45)
				local v_u_190 = p_u_151.overlay
				local v_u_191 = v_u_1.HasPass(p_u_151.p, "autoskip")
				local v_u_192 = p_u_151.paidRandomAllowed == true
				local v_u_193 = v_u_8.LuckyAllowed(p_u_151)
				local v_u_194 = v_u_8.Checking(p_u_151, v157)
				local v_u_195 = (p_u_151.p.entitlements or {}).dropChecking == true
				local v196 = v_u_193 or v_u_194
				local v_u_197 = nil
				local v_u_198 = nil
				local v_u_199 = {}
				local v_u_200 = p_u_151.p.pity
				local v_u_201 = v_u_5.active(p_u_151.p, v157)
				p_u_151.summonLuckyDisplayed = v_u_201
				local function v_u_211(p202) -- name: refreshRates
					-- upvalues: (ref) v_u_5, (copy) p_u_151, (ref) v_u_197, (ref) v_u_8, (ref) v_u_201, (ref) v_u_2, (ref) v_u_7, (ref) v_u_198, (copy) v_u_194, (ref) v_u_200, (copy) v_u_199, (ref) v_u_65, (ref) v_u_1, (ref) v_u_156
					local v203 = v_u_5.active(p_u_151.p, p202)
					if v_u_197 then
						local v204 = v_u_8.LuckyLabel(p_u_151, p202)
						if v_u_197.Text ~= v204 then
							v_u_197.Text = v204
						end
						if v203 ~= v_u_201 then
							v_u_2.PaintButton(v_u_197, v203 and v_u_7.green or v_u_7.gold)
						end
					end
					if v_u_198 then
						v_u_198.Visible = v203 or v_u_194
					end
					if v_u_200 ~= p_u_151.p.pity or v_u_201 ~= v203 then
						v_u_200 = p_u_151.p.pity
						v_u_201 = v203
						p_u_151.summonLuckyDisplayed = v203
						for v205, v206 in ipairs(v_u_199) do
							local v207 = v_u_65(v_u_1.SummonOdds(v_u_1.SummonTiers[v205], v_u_200, p202, v_u_156, p_u_151.p))
							for v208, v209 in ipairs(v206) do
								local v210 = v207[v208]
								v209.Text = v210 == 0 and "0%" or string.format("%.6f", v210):gsub("0+$", ""):gsub("%.$", "") .. "%"
							end
						end
					end
				end
				function p_u_151.refreshPullWallet()
					-- upvalues: (copy) p_u_151, (copy) v_u_190, (copy) v_u_179, (copy) v_u_158, (ref) v_u_1, (copy) v_u_191, (copy) v_u_211, (copy) v_u_188, (ref) v_u_2, (copy) v_u_189, (copy) v_u_185, (copy) v_u_181
					if p_u_151.overlay ~= v_u_190 or (not v_u_179.Parent or (p_u_151.modalPage ~= "summon" or (p_u_151.summonEpoch ~= v_u_158.endsAt or (v_u_1.HasPass(p_u_151.p, "autoskip") ~= v_u_191 or v_u_1.SummonNow() >= v_u_158.endsAt)))) then
						return false
					end
					v_u_211(v_u_1.SummonNow())
					v_u_188.Text = "GEMS " .. v_u_2.Integer(p_u_151.p.gems)
					v_u_189.Text = "MOON " .. v_u_2.Integer(p_u_151.p.paidGems)
					local v212 = v_u_185
					local v213 = v_u_2.Integer
					local v214 = p_u_151.p.pity
					v212.Text = v213((math.min(v214, 5000))) .. " / 5,000"
					local v215 = v_u_181
					local v216 = UDim2.fromOffset
					local v217 = p_u_151.p.pity / 5000
					v215.Size = v216(math.clamp(v217, 0, 1) * 239, 26)
					return true
				end
				local function v_u_219() -- name: updateCountdown
					-- upvalues: (ref) v_u_1, (copy) v_u_211, (copy) v_u_179, (ref) v_u_156, (ref) v_u_59, (copy) v_u_158, (copy) v_u_186, (copy) p_u_151
					local v218 = v_u_1.SummonNow()
					v_u_211(v218)
					v_u_179.Text = (v_u_156 == "limited" and "ENDS  " or "NEXT PICK  ") .. v_u_59(v_u_158.endsAt - v218)
					v_u_186.Text = p_u_151.p.freeAt <= v218 and "FREE DAILY x" .. v_u_1.FreeSummonCount or "FREE IN " .. v_u_59(p_u_151.p.freeAt - v218)
				end
				v_u_219()
				task.spawn(function()
					-- upvalues: (copy) v_u_179, (copy) p_u_151, (ref) v_u_1, (copy) v_u_158, (copy) v_u_163, (copy) v_u_192, (copy) v_u_193, (ref) v_u_8, (copy) v_u_194, (copy) v_u_195, (copy) v_u_161, (ref) v_u_156, (ref) v_u_155, (copy) v_u_219
					while v_u_179.Parent do
						task.wait(1)
						if not (v_u_179.Parent and (p_u_151.overlay and v_u_179:IsDescendantOf(p_u_151.overlay))) then
							break
						end
						local v220 = v_u_1.SummonNow()
						if (v_u_158.endsAt <= v220 or v_u_1.LimitedOpen(v220) ~= v_u_163 or (v_u_192 ~= (p_u_151.paidRandomAllowed == true) or (v_u_193 ~= v_u_8.LuckyAllowed(p_u_151) or v_u_194 ~= v_u_8.Checking(p_u_151, v220))) or v_u_195 ~= ((p_u_151.p.entitlements or {}).dropChecking == true)) and not v_u_161:FindFirstChild("AutoOptionsLayer") then
							p_u_151:Summon(v_u_156, v_u_155)
							return
						end
						v_u_219()
					end
				end)
				if p_u_151.summonRepeat or v162() then
					local v221 = v_u_1.SummonNow()
					v_u_211(v221)
					local function v222() -- name: toggleSheet
						-- upvalues: (copy) p_u_151, (ref) v_u_156, (ref) v_u_155
						p_u_151.summonShowOdds = not p_u_151.summonShowOdds
						p_u_151:Summon(v_u_156, v_u_155)
					end
					local v_u_223
					if p_u_151.summonShowOdds then
						local v224 = v_u_3.Frame(v_u_161, "SummonLuckSheet", 78, 286, 916, 199)
						v224.ZIndex = v164.Parent.Parent.Parent.ZIndex + 34
						local v225 = v_u_11(v224, "LuckOptions", 0, 0, 916, 199, Color3.fromHex("609FE9"))
						v_u_9(v225, "OddsHeading", "NEXT PULL ODDS", 13, 7, 237, 28, 20, v_u_7.gold)
						v_u_198 = v_u_9(v225, "LuckyScope", p_u_151.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\149\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153 \195\1512 \226\128\162 \224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 / \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 / \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140" or "BASE \195\1512 \226\128\162 MYTHIC / SECRET / DIVINE", 258, 7, 373, 28, 16, v_u_7.green, v_u_45)
						v_u_198.Visible = v_u_201 or v_u_194
						if v_u_194 then
							v_u_198.Text = p_u_151.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154 Lucky \226\128\162 \224\185\128\224\184\163\224\184\149\224\184\153\224\184\181\224\185\137\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161 \195\1512" or "CHECKING LUCKY \226\128\162 \195\1512 NOT INCLUDED YET"
						end
						v_u_10(v225, "SummonIndividualOdds", "INDIVIDUAL ODDS", 642, 5, 263, 32, function()
							-- upvalues: (copy) p_u_151, (ref) v_u_155
							p_u_151:SummonOdds(v_u_155)
						end, v_u_7.blue, 16)
						v_u_223 = v_u_201
						for v226, v227 in ipairs({
							"RARE",
							"EPIC",
							"LEGEND",
							"MYTHIC",
							"SECRET",
							"DIVINE"
						}) do
							v_u_9(v225, "TierHeading_" .. v226, v227, 413 + (v226 - 1) * 82, 42, 81, 20, 13, v_u_7.muted, v_u_45)
						end
						for v_u_228, v229 in ipairs(v_u_1.SummonTiers) do
							local v230 = 66 + (v_u_228 - 1) * 42
							local v231 = v_u_65(v_u_1.SummonOdds(v229, p_u_151.p.pity, v221, v_u_156, p_u_151.p))
							v_u_10(v225, "SummonTier_" .. v_u_228, v229.name, 11, v230, 130, 36, function()
								-- upvalues: (copy) p_u_151, (copy) v_u_228, (ref) v_u_156
								p_u_151.summonTier = v_u_228
								p_u_151:Summon(v_u_156)
							end, p_u_151.summonTier == v_u_228 and v_u_7.green or v_u_7.line, 17):SetAttribute("Selected", p_u_151.summonTier == v_u_228)
							v_u_9(v225, "TierPrices_" .. v_u_228, "x1 " .. v_u_2.Integer(v229.cost) .. " / x10 " .. v_u_2.Integer(v229.cost * 10) .. " / x50 " .. v_u_2.Integer(v229.cost * 50), 149, v230, 198, 36, 13, v_u_7.silver, v_u_45)
							v_u_9(v225, "TierPity_" .. v_u_228, "+" .. v229.pity .. " PITY", 349, v230, 65, 36, 13, v_u_7.gold, v_u_45)
							v_u_199[v_u_228] = {}
							for v232, v233 in ipairs(v231) do
								v_u_199[v_u_228][v232] = v_u_9(v225, "TierOdds_" .. v_u_228 .. "_" .. v232, v233 == 0 and "0%" or string.format("%.6f", v233):gsub("0+$", ""):gsub("%.$", "") .. "%", 413 + (v232 - 1) * 82, v230, 81, 36, 12, Color3.fromHex(v_u_1.Rarity[v232].color), v_u_45)
							end
						end
					else
						v_u_223 = v_u_201
					end
					v_u_10(v_u_161, "SummonLuck", "LUCK: " .. v159.name, 24, 498, v196 and 238 or 324, 45, v222, v_u_7.blue, 17)
					v_u_10(v_u_161, "SummonOdds", p_u_151.summonShowOdds and "HIDE ODDS" or "SHOW ODDS", v196 and 274 or 360, 498, v196 and 194 or 326, 45, v222, v_u_7.blue, 17)
					v_u_10(v_u_161, "SummonOutcomeOdds", "HUNTER ODDS", v196 and 480 or 698, 498, v196 and 224 or 350, 45, function()
						-- upvalues: (copy) p_u_151, (ref) v_u_155
						p_u_151:SummonOdds(v_u_155)
					end, v_u_7.line, 17)
					if v196 then
						v_u_197 = v_u_10(v_u_161, "SummonLucky", v_u_8.LuckyLabel(p_u_151, v221), 716, 498, 332, 45, function()
							-- upvalues: (copy) p_u_151, (copy) v_u_190, (ref) v_u_8, (ref) v_u_156, (ref) v_u_155
							if p_u_151.overlay == v_u_190 and v_u_8.LuckyAllowed(p_u_151) then
								p_u_151:LuckyShop(function()
									-- upvalues: (ref) p_u_151, (ref) v_u_156, (ref) v_u_155
									p_u_151:Summon(v_u_156, v_u_155)
								end)
							end
						end, v_u_194 and v_u_7.line or (v_u_223 and v_u_7.green or v_u_7.gold), 18)
					end
					local v_u_234 = p_u_151.summonRepeat
					if v_u_234 and (v_u_234.confirmRoll and not v_u_234.trial) then
						local v235 = v_u_1.SummonTiers[v_u_234.tier]
						v_u_9(v_u_161, "AutoPaused", "PAUSED", 24, 556, 290, 46, 25, v_u_7.gold, v_u_45)
						v_u_9(v_u_161, "AutoPausedCost", v235.name .. " x" .. v_u_234.count .. " / " .. v_u_2.Integer(v235.cost * v_u_234.count) .. " GEMS", 24, 602, 290, 62, 18, v_u_7.silver, v_u_45)
						v_u_10(v_u_161, "SummonContinue", "CONTINUE", 330, 554, 227, 116, function()
							-- upvalues: (copy) p_u_151, (copy) v_u_234, (copy) v_u_190, (copy) v_u_161, (ref) v_u_223, (ref) v_u_5, (ref) v_u_1, (copy) v_u_219, (ref) v_u_8
							local v236 = p_u_151.summonRepeat == v_u_234 and p_u_151.overlay == v_u_190 and (v_u_234.confirmRoll and v_u_161.Parent)
							if v236 then
								v236 = not v_u_234.trial
							end
							if v236 then
								if v_u_223 == v_u_5.active(p_u_151.p, v_u_1.SummonNow()) then
									v_u_234.expectedLucky = v_u_223
									v_u_234.confirmRoll = nil
									p_u_151:Summon(v_u_234.banner, false)
								else
									v_u_219()
									v_u_8.RatesChanged(p_u_151, false)
								end
							else
								return
							end
						end, v_u_7.green, 22)
						v_u_10(v_u_161, "SummonStop", "STOP", 569, 554, 227, 116, function()
							-- upvalues: (copy) p_u_151, (copy) v_u_234, (copy) v_u_190, (copy) v_u_161, (ref) v_u_156, (ref) v_u_155
							local v237 = p_u_151.summonRepeat == v_u_234 and p_u_151.overlay == v_u_190 and (v_u_234.confirmRoll and v_u_161.Parent)
							if v237 then
								v237 = not v_u_234.trial
							end
							if v237 then
								p_u_151:StopAutoRoll()
								p_u_151:Summon(v_u_156, v_u_155)
							end
						end, v_u_7.red, 22)
						v_u_10(v_u_161, "SummonAutoSettings", "AUTO SETTINGS", 808, 554, 240, 116, function()
							-- upvalues: (copy) p_u_151, (copy) v_u_234, (copy) v_u_190, (copy) v_u_161, (ref) v_u_110, (ref) v_u_156, (ref) v_u_155
							local v238 = p_u_151.summonRepeat == v_u_234 and p_u_151.overlay == v_u_190 and (v_u_234.confirmRoll and v_u_161.Parent)
							if v238 then
								v238 = not v_u_234.trial
							end
							if v238 then
								v_u_110(p_u_151, v_u_161, v_u_156, v_u_155)
							end
						end, v_u_7.blue, 17)
						if v_u_234.oddsReceipt and not v_u_234.pending then
							local v239 = v_u_234.oddsReceipt
							v_u_234.oddsReceipt = nil
							p_u_151:SummonResult(v239, v_u_234)
						end
						return
					elseif p_u_151.summonRepeat or v162() then
						local function v253(p240, p_u_241, p_u_242, p243, p244, p245, p246) -- name: pullButton
							-- upvalues: (copy) v_u_194, (ref) v_u_7, (ref) v_u_10, (copy) v_u_161, (copy) p_u_151, (copy) v_u_187, (ref) v_u_9, (ref) v_u_45, (ref) v_u_2
							if v_u_194 then
								p246 = v_u_7.line
							end
							local v247 = v_u_10(v_u_161, p240, "", p244, 554, p245, 62, function()
								-- upvalues: (ref) p_u_151, (copy) p_u_242, (copy) p_u_241
								p_u_151:RollSummon(p_u_242, p_u_241)
							end, p246, 18)
							local v248 = v247.Parent
							v248.BackgroundColor3 = p246
							v248.Parent.BackgroundColor3 = p246
							v247:SetAttribute("Cost", p243)
							v247:SetAttribute("Currency", p_u_241 and "Moon Gems" or "Gems")
							v_u_187(v247, p_u_241, 7, 5, 40)
							local v249 = p245 - 66
							v_u_9(v247, "SummonAmount", (p_u_241 and "PAID x" or "SUMMON x") .. p_u_242, 48, -2, v249, 25, 19, v_u_7.silver, v_u_45)
							local v250 = v_u_9
							local v251 = "SummonPrice"
							local v252
							if v_u_194 then
								v252 = p_u_151.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154" or "CHECKING"
							else
								v252 = v_u_2.Integer(p243) .. (p_u_241 and " MOON GEMS" or " GEMS")
							end
							v250(v247, v251, v252, 48, 23, v249, 26, 17, v_u_7.silver, v_u_45)
						end
						for v254, v255 in ipairs({ 1, 10, 50 }) do
							v253("SummonPull_" .. v255, false, v255, v159.cost * v255, 24 + (v254 - 1) * 254, 240, ({ v_u_7.red, v_u_7.orange, v_u_7.gold })[v254])
						end
						if v_u_192 then
							local v256 = v_u_4.paidSummon
							v253("SummonPaidPull", true, v256.count, v256.cost, 786, 262, v_u_7.pink)
						else
							local v257 = v_u_11(v_u_161, "PaidSummonUnavailable", 786, 554, 262, 62, v_u_7.line)
							v_u_9(v257, "PaidLabel", "PAID x10", 0, 0, 262, 24, 17, v_u_7.muted, v_u_45)
							v_u_9(v257, "PaidState", v_u_195 and (p_u_151.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154" or "CHECKING") or "UNAVAILABLE", 0, 24, 262, 26, 16, v_u_7.silver, v_u_45)
						end
						if p_u_151.summonRepeat or v162() then
							local v258 = v_u_1.HasPass(p_u_151.p, "autoskip")
							local v_u_259 = v_u_1.SkipSummons(p_u_151.p)
							local v260 = p_u_151.summonAuto
							if v260 then
								v260 = v_u_1.HideAutoResults(p_u_151.p)
							end
							local v_u_261 = nil
							local v_u_262 = nil
							local v_u_263 = {}
							local function v_u_266() -- name: paintStops
								-- upvalues: (copy) v_u_263, (copy) p_u_151, (ref) v_u_2, (ref) v_u_7
								for _, v264 in ipairs(v_u_263) do
									local v265
									if p_u_151.p.settings[v264.key] == true then
										v265 = true
									elseif v264.key == "stopAutoDivine" then
										v265 = p_u_151.p.settings[v264.key] ~= false
									else
										v265 = false
									end
									v264.button.Text = v264.label .. (v265 and ": ON" or ": OFF")
									v_u_2.PaintButton(v264.button, v265 and v_u_7.green or v_u_7.line)
								end
							end
							local v_u_267 = v260 and "autoRareReveal" or "showMythicPulls"
							local v_u_268 = v_u_3.WhileVisible(p_u_151, v_u_161, function()
								-- upvalues: (copy) p_u_151, (copy) v_u_259, (ref) v_u_1, (ref) v_u_156, (ref) v_u_155, (copy) v_u_266, (ref) v_u_261, (ref) v_u_2, (ref) v_u_7, (ref) v_u_262, (copy) v_u_267
								if p_u_151.summonRepeat and v_u_259 == v_u_1.SkipSummons(p_u_151.p) then
									v_u_266()
									v_u_261.Text = "SKIP ANIMATION: " .. (v_u_1.SkipSummons(p_u_151.p) and "ON" or "OFF")
									v_u_2.PaintButton(v_u_261, v_u_1.SkipSummons(p_u_151.p) and v_u_7.green or v_u_7.gold)
									if v_u_262 then
										v_u_262.Text = "MYTHIC / SECRET: " .. (p_u_151.p.settings[v_u_267] and "ON" or "OFF")
										v_u_2.PaintButton(v_u_262, p_u_151.p.settings[v_u_267] and v_u_7.purple or v_u_7.line)
									end
								else
									p_u_151:Summon(v_u_156, v_u_155)
								end
							end)
							local _ = v_u_10(v_u_161, "SummonSkip", v258 and ("SKIP ANIMATION: " .. (v_u_1.SkipSummons(p_u_151.p) and "ON" or "OFF") or "SKIP ANIMATION / PASS") or "SKIP ANIMATION / PASS", 24, 627, (v_u_259 or v260) and 252 or 502, 45, function()
								-- upvalues: (ref) v_u_1, (copy) p_u_151, (copy) v_u_268
								if v_u_1.HasPass(p_u_151.p, "autoskip") then
									p_u_151:Request("Setting", {
										["key"] = "skipSummon",
										["value"] = nil,
										["value"] = not v_u_1.SkipSummons(p_u_151.p)
									}, v_u_268)
								else
									p_u_151:BuyPassKey("autoskip")
								end
							end, v_u_259 and v_u_7.green or v_u_7.gold, 17)
							if v_u_259 or v260 then
								local _ = v_u_10(v_u_161, "SummonKeepMythic", "MYTHIC / SECRET: " .. (p_u_151.p.settings[v_u_267] and "ON" or "OFF"), 284, 627, 242, 45, function()
									-- upvalues: (copy) p_u_151, (copy) v_u_267, (copy) v_u_268
									p_u_151:Request("Setting", {
										["key"] = v_u_267,
										["value"] = not p_u_151.p.settings[v_u_267]
									}, v_u_268)
								end, p_u_151.p.settings[v_u_267] and v_u_7.purple or v_u_7.line, 17)
							end
							if v160 then
								local function v277(p269, p270, p_u_271, p272, p273) -- name: addStop
									-- upvalues: (ref) v_u_10, (copy) v_u_161, (copy) p_u_151, (copy) v_u_268, (ref) v_u_7, (copy) v_u_263
									local v274 = v_u_263
									local v276 = {
										["key"] = p_u_271,
										["label"] = p270,
										["button"] = v_u_10(v_u_161, p269, p270, p272, 681, p273, 45, function()
											-- upvalues: (ref) p_u_151, (copy) p_u_271, (ref) v_u_268
											local v275 = p_u_151.p.settings[p_u_271]
											if p_u_271 == "stopAutoDivine" then
												v275 = v275 ~= false
											end
											p_u_151:Request("Setting", {
												["key"] = p_u_271,
												["value"] = not v275
											}, v_u_268)
										end, v_u_7.line, 17)
									}
									table.insert(v274, v276)
								end
								v277("SummonStopMythic", "STOP ON MYTHIC", "stopAutoMythic", 24, 334)
								v277("SummonStopSecret", "STOP ON SECRET", "stopAutoSecret", 370, 334)
								v277("SummonStopDivine", "STOP ON DIVINE", "stopAutoDivine", 716, 332)
								v_u_266()
							end
							local v_u_278 = nil
							v_u_278 = v_u_10(v_u_161, "SummonAutoSettings", "AUTO SETTINGS", 808, 627, 240, 45, function()
								-- upvalues: (copy) p_u_151, (ref) v_u_278, (ref) v_u_110, (copy) v_u_161, (ref) v_u_156, (ref) v_u_155
								if p_u_151.modalPage == "summon" and (p_u_151.overlay and v_u_278:IsDescendantOf(p_u_151.overlay)) then
									v_u_110(p_u_151, v_u_161, v_u_156, v_u_155)
								end
							end, v_u_7.blue, 17)
							v_u_10(v_u_161, "SummonAuto", v260 and p_u_151.summonRepeat and "STOP AUTO" or "AUTO SUMMON: " .. (p_u_151.summonAuto and "ON" or "OFF"), 538, 627, 258, 45, function()
								-- upvalues: (copy) p_u_151, (ref) v_u_1, (ref) v_u_156, (ref) v_u_155
								if p_u_151.summonAuto then
									p_u_151:StopAutoRoll()
								else
									p_u_151.summonAuto = true
									if v_u_1.HideAutoResults(p_u_151.p) then
										p_u_151:Toast(p_u_151.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\180\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178\224\184\170\224\184\184\224\185\136\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167 AUTO \224\184\136\224\184\176\224\185\131\224\184\138\224\185\137\224\185\128\224\184\158\224\184\138\224\184\163\224\184\149\224\185\136\224\184\173 \224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129" or "AUTO KEEPS SPENDING GEMS AFTER CLOSE / TAP STOP TO END")
									end
								end
								p_u_151:Summon(v_u_156, v_u_155)
							end, v260 and p_u_151.summonRepeat and v_u_7.red or (p_u_151.summonAuto and v_u_7.green or v_u_7.line), 17)
						end
					else
						return
					end
				else
					return
				end
			else
				return
			end
		else
			return
		end
	end
	function p44.PaidSummon(p279) -- name: PaidSummon
		p279:Summon(p279.summonBanner, true)
	end
	function p44.SummonOdds(p_u_280, p281) -- name: SummonOdds
		-- upvalues: (ref) v_u_1, (ref) v_u_4, (ref) v_u_8, (ref) v_u_5, (ref) v_u_3, (ref) v_u_9, (ref) v_u_7, (copy) v_u_45, (ref) v_u_10, (ref) v_u_2, (copy) v_u_65
		local v282 = p_u_280.summonBanner or "standard"
		local v283 = v_u_1.SummonNow()
		if v282 == "limited" and not v_u_1.LimitedOpen(v283) then
			v282 = "standard"
			p_u_280.summonBanner = v282
			p_u_280:StopAutoRoll()
		end
		local v284 = p_u_280.summonRepeat
		if p_u_280.modalPage ~= "summon_odds" then
			p_u_280.summonOddsTier = nil
		end
		if v284 and not v284.trial then
			v284.odds = true
			v284.confirmRoll = true
		end
		local v285 = p_u_280.paidRandomAllowed == true
		local v286
		if p281 == true then
			v286 = v285
		else
			v286 = false
		end
		p_u_280.summonOddsPaid = v286
		local v287 = p_u_280.summonOddsTier or (p_u_280.summonTier or 1)
		local v288 = v286 and v_u_4.paidSummon or v_u_1.SummonTiers[v287]
		local v289 = v_u_1.SummonBannerInfo(v282, v283)
		local v_u_290 = v_u_1.SummonOdds(v288, p_u_280.p.pity, v283, v282, p_u_280.p)
		local v291 = v_u_8.Checking(p_u_280, v283)
		local v292 = v_u_5.active(p_u_280.p, v283) or v291
		p_u_280.summonTransition = true
		local v293 = v_u_3.Page(p_u_280, "HUNTER ODDS", 940, 630, function()
			-- upvalues: (copy) p_u_280
			p_u_280:Summon(p_u_280.summonBanner, p_u_280.summonOddsPaid)
		end)
		p_u_280.summonTransition = nil
		p_u_280.modalPage = "summon_odds"
		local v294 = v284 and 610 or 880
		local v295
		if v292 then
			v294 = v294 - 269
			v295 = v_u_9(v293, "OddsLucky", v_u_8.LuckyLabel(p_u_280, v283), 33 + v294, 50, 260, 32, 18, v291 and v_u_7.gold or v_u_7.green, v_u_45)
		else
			v295 = nil
		end
		v_u_9(v293, "OddsBanner", string.upper(v289.name) .. " / NEXT PULL", 24, 50, v294, 32, 22, v_u_7.gold, v_u_45)
		if v284 then
			v_u_9(v293, "OddsPaused", "PAUSED", 646, 50, 266, 32, 20, v_u_7.gold, v_u_45)
		end
		local v296 = v285 and 224 or 298
		for v_u_297, v298 in ipairs(v285 and {
			"NORMAL",
			"GOLD",
			"DIAMOND",
			"PAID x10"
		} or { "NORMAL", "GOLD", "DIAMOND" }) do
			local v299 = ((not v286 or v_u_297 ~= 4) and true or false) and not v286
			if v299 then
				v299 = v_u_297 == v287
			end
			v_u_10(v293, "OutcomeTier_" .. v_u_297, v298, 24 + (v_u_297 - 1) * v296, 90, v296 - 14, 45, function()
				-- upvalues: (copy) v_u_297, (copy) p_u_280
				if v_u_297 < 4 then
					p_u_280.summonOddsTier = v_u_297
					if not p_u_280.summonRepeat then
						p_u_280.summonTier = v_u_297
					end
				end
				p_u_280:SummonOdds(v_u_297 == 4)
			end, v299 and v_u_7.orange or v_u_7.line, 18)
		end
		local v_u_300 = v_u_2.Scroll(v293, 26, 150, 888, 382, 0)
		v_u_300.Name = "IndividualHunterOdds"
		v_u_8.WatchOdds(p_u_280, v_u_300, v282, v289, v286, v283, v295)
		local v_u_301 = {}
		for _, v302 in ipairs(v_u_1.HeroOrder) do
			if (v_u_290[v302] or 0) <= 0 then
				continue
			end
			table.insert(v_u_301, v302)
		end
		table.sort(v_u_301, function(p303, p304)
			-- upvalues: (ref) v_u_1
			local v305 = v_u_1.Heroes[p303]
			local v306 = v_u_1.Heroes[p304]
			local v307
			if v305.r > v306.r then
				v307 = true
			elseif v305.r == v306.r then
				v307 = v305.name < v306.name
			else
				v307 = false
			end
			return v307
		end)
		local v308 = UDim2.fromOffset
		local v309 = #v_u_301 / 2
		v_u_300.CanvasSize = v308(0, math.ceil(v309) * 63)
		v_u_2.MountRows(v_u_300, #v_u_301, 2, 63, function(p310)
			-- upvalues: (copy) v_u_301, (ref) v_u_1, (copy) p_u_280, (ref) v_u_2, (copy) v_u_300, (ref) v_u_7, (ref) v_u_9, (copy) v_u_290
			local v311 = v_u_301[p310]
			local v312 = (p310 - 1) % 2 * 439
			local v313 = (p310 - 1) / 2
			local v314 = math.floor(v313) * 63
			local v315 = v_u_1.Heroes[v311]
			local v316 = v_u_1.HiddenDivine(p_u_280.p, v311)
			local v317 = v_u_2.Frame(v_u_300, v316 and "Outcome_Divine01" or "Outcome_" .. v311, v312 + 2, v314 + 2, 430, 57, v_u_7.panel:Lerp(v_u_7.bg, 0.23))
			v_u_2.RollPreview(v317, v311, p_u_280.p, 6, 4, 48)
			v_u_9(v317, "HunterName", v316 and "DIVINE  /  ???" or (v315.shortName or v315.name), 62, 3, 206, 50, 16, v316 and Color3.fromHex(v_u_1.Rarity[6].color) or v_u_7.silver)
			local v318 = v_u_9
			local v319 = v_u_290[v311]
			v318(v317, "Value", v319 == 0 and "0%" or string.format("%.6f", v319):gsub("0+$", ""):gsub("%.$", "") .. "%", 267, 3, 153, 50, 17, v_u_7.cyan, Enum.TextXAlignment.Right)
		end, 3)
		local v320 = v_u_65(v_u_290)
		local v321 = p_u_280.gui:GetAttribute("ThaiText")
		local v322 = v321 and "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 %s    /    \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 %s    /    \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 %s" or "MYTHIC %s    /    SECRET %s    /    DIVINE %s"
		local v323 = v_u_9
		local v324 = string.format
		local v325 = v320[4]
		local v326 = v325 == 0 and "0%" or string.format("%.6f", v325):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v327 = v320[5]
		local v328 = v327 == 0 and "0%" or string.format("%.6f", v327):gsub("0+$", ""):gsub("%.$", "") .. "%"
		local v329 = v320[6]
		v323(v293, "HighTierOdds", v324(v322, v326, v328, v329 == 0 and "0%" or string.format("%.6f", v329):gsub("0+$", ""):gsub("%.$", "") .. "%"), 27, 536, 886, 27, 18, v_u_7.gold, v_u_45)
		v_u_9(v293, "PityExplanation", v321 and "\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\132\224\184\163\224\184\154 5,000 \224\185\129\224\184\149\224\185\137\224\184\161 \224\184\163\224\184\177\224\184\154\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\185\128\224\184\148\224\185\136\224\184\153\224\185\131\224\184\153\224\184\129\224\184\178\224\184\163\224\184\170\224\184\184\224\185\136\224\184\161\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\151\224\184\181\224\185\136\224\185\132\224\184\161\224\185\136\224\185\131\224\184\138\224\185\136\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149\224\184\171\224\184\163\224\184\183\224\184\173\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 \224\184\170\224\184\173\224\184\135\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\153\224\184\181\224\185\137\224\185\128\224\184\129\224\185\135\224\184\154\224\185\129\224\184\149\224\185\137\224\184\161\224\185\132\224\184\167\224\185\137 \224\185\128\224\184\163\224\184\149\224\184\132\224\184\179\224\184\153\224\184\167\224\184\147\224\185\131\224\184\171\224\184\161\224\185\136\224\184\151\224\184\184\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "At 5,000 pity, the next pull below Secret is a featured Mythic. Secret and Divine keep pity. Odds update after each pull.", 27, 565, 886, 51, 17, v_u_7.muted, v_u_45)
	end
	local function v_u_335(p330, p331, p332) -- name: active
		-- upvalues: (ref) v_u_1
		if p331 and (not p331.trial and (p330.summonRepeat == p331 and (p330.summonAuto and (not p330.previewState and (p330.summonBanner == p331.banner and p330.summonTier == p331.tier))))) then
			if p331.odds then
				local v333
				if p330.modalPage == "summon_odds" then
					v333 = p330.overlay ~= nil
				else
					v333 = false
				end
				return v333
			elseif p331.dock then
				local v334
				if p330.autoSummonDock == p331.dock and p331.dock.Parent == p330.canvas then
					v334 = v_u_1.HideAutoResults(p330.p)
				else
					v334 = false
				end
				return v334
			else
				if p332 then
					if p330.overlay == p332 then
						p332 = p330.modalPage == "summon"
					else
						p332 = false
					end
				end
				return p332
			end
		else
			return false
		end
	end
	local function v_u_346(p_u_336, p_u_337, p_u_338, p339) -- name: queue
		-- upvalues: (copy) v_u_335, (ref) v_u_1, (ref) v_u_8
		if p_u_337 and p_u_336.summonRepeat == p_u_337 then
			p_u_337.retryEpoch = p_u_338
			if not (p_u_337.trial or p_u_337.pending) then
				local v_u_340 = {}
				p_u_337.ticket = v_u_340
				if not p_u_337.dock then
					p_u_337.page = p_u_336.overlay
				end
				task.delay(0.4 + (p339 or 0), function()
					-- upvalues: (copy) p_u_336, (copy) p_u_337, (copy) v_u_340, (ref) v_u_335, (ref) v_u_1, (ref) v_u_8, (copy) p_u_338
					local v341 = os.clock() + 5
					while p_u_336.summonRepeat == p_u_337 and (p_u_337.ticket == v_u_340 and not p_u_337.trial) do
						if not v_u_335(p_u_336, p_u_337, p_u_337.page) then
							p_u_336:StopAutoRoll()
							return
						end
						local v342 = v_u_1.SummonNow()
						local v343 = v_u_1.SummonBannerInfo(p_u_337.banner, v342).endsAt
						local v344 = p_u_337.options and p_u_337.options.Parent or p_u_337.confirmRoll or (p_u_337.odds or v_u_8.Checking(p_u_336, v342))
						local v345 = p_u_337.dock and p_u_336.modalPage == "secret_trial" and true or v344
						if (p_u_337.dock or not v345) and (p_u_337.banner ~= "standard" and (not v_u_1.LimitedOpen(v342) or v343 ~= p_u_337.endsAt)) then
							p_u_336:StopAutoRoll()
							if p_u_337.dock then
								p_u_336:Toast("SUMMON BANNER NOT AVAILABLE", true)
							else
								p_u_336:Summon(p_u_337.banner)
							end
						end
						if not v345 and (not p_u_336.busy and (not p_u_336.summonBusy and (not p_u_337.pending and (not p_u_338 or (v343 ~= p_u_338 or v341 <= os.clock()))))) then
							p_u_337.ticket = nil
							p_u_336:RollSummon(p_u_337.count, false, false, p_u_337, p_u_338 ~= nil and true or p_u_337.retried)
							return
						end
						task.wait(0.15)
					end
				end)
			end
		else
			return
		end
	end
	function p44.ResumeAutoRoll(p347, p348, p349, p350, p351) -- name: ResumeAutoRoll
		-- upvalues: (ref) v_u_1, (ref) v_u_5, (ref) v_u_8, (copy) v_u_346
		local v352 = p347.p
		if v352 then
			v352 = p347.p.settings
		end
		local v353 = require(script.Parent.AwayResume)
		if p347.summonRepeat or (p347.previewState or not (v352 and (v_u_1.HideAutoResults(p347.p) and v353.MayResumeSummon(v352)))) then
			return false
		else
			local v354 = v353.ValidSummonPlan({
				["banner"] = p348,
				["tier"] = p349,
				["count"] = p350,
				["endsAt"] = p351
			})
			if v354 then
				local v355 = v354.endsAt or v_u_1.SummonBannerInfo("standard", v_u_1.SummonNow()).endsAt
				p347.summonBanner = p348
				p347.summonTier = p349
				p347.summonPaid = false
				p347.summonEpoch = v355
				p347.summonAuto = true
				local v356 = {
					["count"] = nil,
					["tier"] = nil,
					["banner"] = nil,
					["endsAt"] = nil,
					["waits"] = 0,
					["expectedLucky"] = nil,
					["count"] = p350,
					["tier"] = p349,
					["banner"] = p348,
					["endsAt"] = v355,
					["expectedLucky"] = v_u_5.active(p347.p, v_u_1.SummonNow()) or v_u_8.Checking(p347)
				}
				p347.summonRepeat = v356
				if p347:MinimizeAutoRoll(v356) then
					p347:Toast("AUTO SUMMON CONTINUES ON THIS SERVER")
					v_u_346(p347, v356)
					return true
				else
					p347.summonRepeat = nil
					p347.summonAuto = false
					return false
				end
			else
				return false
			end
		end
	end
	function p44.PauseSummonForTrial(p357) -- name: PauseSummonForTrial
		local v358 = p357.summonRepeat
		if v358 and (p357.summonAuto and not p357.previewState) then
			if p357.modalPage == "summon" or (p357.modalPage == "summon_reveal" or p357.modalPage == "summon_odds") then
				if v358.oddsReceipt then
					v358.units = v358.oddsReceipt
					v358.oddsReceipt = nil
				end
				v358.trial = true
				v358.odds = nil
				v358.ticket = nil
				v358.page = nil
			end
		else
			return
		end
	end
	function p44.ResumeSummonAfterTrial(p359, p360) -- name: ResumeSummonAfterTrial
		-- upvalues: (ref) v_u_1, (copy) v_u_346
		if p359.summonRepeat == p360 and (p360.trial and p359.summonAuto) then
			p360.trial = nil
			if p359.previewState or (p359.summonTier ~= p360.tier or (p359.summonBanner ~= p360.banner or p360.banner == "limited" and not v_u_1.LimitedOpen(v_u_1.SummonNow()))) then
				p359:StopAutoRoll()
				return
			else
				p359:Summon(p360.banner, false)
				if p359.summonRepeat == p360 then
					p360.page = p359.overlay
					if p360.pending then
						return
					elseif p360.units then
						local v361 = p360.units
						p360.units = nil
						p359:SummonResult(v361, p360)
					else
						v_u_346(p359, p360, p360.retryEpoch, 1.5)
					end
				else
					return
				end
			end
		else
			return
		end
	end
	function p44.ContinueSummon(p362, p363) -- name: ContinueSummon
		-- upvalues: (copy) v_u_346
		local v364 = p362.summonRepeat
		if v364 then
			v364.units = nil
			v364.retried = nil
			v364.retryEpoch = nil
			v364.waits = nil
		end
		if v364 and v364.dock then
			if p362.modalPage == "summon_reveal" then
				p362.summonTransition = true
				p362:Close(true)
				p362.summonTransition = nil
			end
			p362:UpdateAutoDock()
		elseif not (v364 and (p363 and (p362.refreshPullWallet and p362.refreshPullWallet()))) then
			p362:Summon(p362.summonBanner, p362.summonPaid)
		end
		v_u_346(p362, v364, nil, p363)
	end
	function p44.RollSummon(p_u_365, p366, p_u_367, p368, p369, p_u_370) -- name: RollSummon
		-- upvalues: (ref) v_u_1, (ref) v_u_8, (copy) v_u_346, (ref) v_u_5, (ref) v_u_4, (copy) v_u_335, (ref) v_u_2, (ref) v_u_7
		if p_u_365.summonBusy then
			return
		else
			local v371 = p_u_365.summonRepeat
			if v371 and (v371.confirmRoll or v371.odds) then
				p_u_365:Toast("PAUSED")
				return
			elseif v371 and (not p369 and (v371.pending or v_u_1.HideAutoResults(p_u_365.p))) then
				p_u_365:Toast("AUTO SUMMON: ON")
				return
			elseif p_u_365.busy then
				p_u_365:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
				return
			elseif v_u_8.Checking(p_u_365) then
				if p369 then
					v_u_346(p_u_365, p369, nil, 0.5)
				else
					p_u_365:Toast(v_u_5.waiting)
				end
			elseif p_u_367 and p_u_365.paidRandomAllowed ~= true then
				p_u_365:Toast("PAID RANDOM SUMMONS ARE UNAVAILABLE FOR THIS ACCOUNT", true)
				return
			elseif p_u_367 and p366 ~= v_u_4.paidSummon.count then
				p_u_365:Toast("PAID SUMMONS ARE x10 ONLY", true)
				return
			else
				local v_u_372 = p_u_365.summonBanner or "standard"
				local v373 = v_u_1.SummonNow()
				local v_u_374 = p_u_365.overlay
				if p369 and not v_u_335(p_u_365, p369, v_u_374) then
					return
				else
					local v375 = v_u_5.active(p_u_365.p, v373)
					if p369 and (p369.expectedLucky and not v375) then
						p_u_365:StopAutoRoll()
						v_u_8.RatesChanged(p_u_365, true)
						return
					elseif p369 or (p_u_365.modalPage ~= "summon" or p_u_365.summonLuckyDisplayed == v375) then
						local v376 = p_u_365.summonAuto and not (p_u_367 or p368)
						if v376 then
							v376 = not p_u_365.previewState
						end
						if p369 and (v_u_372 == "limited" and p369.endsAt ~= v_u_1.SummonBannerInfo(v_u_372, v373).endsAt) then
							p_u_365:StopAutoRoll()
						else
							if v_u_372 == "limited" and not v_u_1.LimitedOpen(v373) or p_u_365.summonEpoch ~= v_u_1.SummonBannerInfo(v_u_372, v373).endsAt then
								if not v376 or v_u_372 ~= "standard" then
									p_u_365.summonAuto = false
									p_u_365.summonRepeat = nil
									p_u_365:Summon(v_u_372, p_u_367)
									p_u_365:Toast(v_u_372 == "limited" and "SUMMON BANNER NOT AVAILABLE" or "BANNER ROTATED / CHECK THE NEW FEATURED HUNTERS", true)
									return
								end
								if p369 and p369.dock then
									p_u_365.summonEpoch = v_u_1.SummonBannerInfo(v_u_372, v373).endsAt
								else
									p_u_365:Summon(v_u_372, p_u_367)
									v_u_374 = p_u_365.overlay
								end
							end
							local v377 = p368 and 1 or (p_u_365.summonTier or 1)
							local v_u_378 = p_u_365.summonEpoch
							if p_u_367 or p368 then
								p_u_365.summonAuto = false
							end
							local v_u_379
							if v376 then
								local v380 = {
									["count"] = nil,
									["tier"] = nil,
									["banner"] = nil,
									["endsAt"] = nil,
									["page"] = nil,
									["expectedLucky"] = nil,
									["pending"] = true,
									["dock"] = nil,
									["retried"] = nil,
									["waits"] = nil,
									["count"] = p366,
									["tier"] = v377,
									["banner"] = v_u_372,
									["endsAt"] = v_u_378,
									["page"] = v_u_374,
									["expectedLucky"] = v375
								}
								local v381
								if p369 then
									v381 = p369.dock
								else
									v381 = p369
								end
								v380.dock = v381
								v380.retried = p_u_370
								v380.waits = p369 and (p369.waits or 0) or 0
								v_u_379 = v380 or nil
							else
								v_u_379 = nil
							end
							if v_u_379 and v_u_379.dock then
								v_u_379.page = nil
								v_u_374 = nil
							end
							p_u_365.summonRepeat = v_u_379
							if v_u_379 and (not p369 and (v_u_374 and (p_u_365.modalPage == "summon" and v_u_1.HideAutoResults(p_u_365.p)))) then
								local v382 = v_u_374:FindFirstChild("SummonAuto", true)
								if v382 then
									v382 = v382:FindFirstChildWhichIsA("TextButton", true)
								end
								if v382 then
									v382.Text = "STOP AUTO"
									v_u_2.PaintButton(v382, v_u_7.red)
								end
							end
							p_u_365:Request("Summon", {
								["count"] = p366,
								["paid"] = p_u_367 == true,
								["free"] = p368 == true,
								["tier"] = v377,
								["banner"] = v_u_372,
								["expectedEndsAt"] = tostring(v_u_378),
								["expectedLucky"] = v375
							}, nil, function(p383)
								-- upvalues: (copy) p_u_365, (copy) v_u_379, (ref) v_u_335, (ref) v_u_5, (ref) v_u_346, (copy) p_u_370, (copy) v_u_372, (copy) v_u_378, (ref) v_u_374, (copy) p_u_367
								if p_u_365.summonRepeat == v_u_379 then
									if v_u_379 then
										v_u_379.pending = nil
									end
									if v_u_379 and (v_u_379.trial or v_u_335(p_u_365, v_u_379, v_u_379.page)) and (p383 == "PLEASE WAIT FOR YOUR CURRENT REQUEST" or (p383 == "PLEASE WAIT A MOMENT" or p383 == v_u_5.waiting)) then
										local v384 = v_u_379
										local v385 = (v_u_379.waits or 0) + 1
										v384.waits = math.min(4, v385)
										if v_u_379.waits == 1 then
											p_u_365:Toast(p383)
										end
										v_u_346(p_u_365, v_u_379, nil, 0.5 * 2 ^ (v_u_379.waits - 1))
										return
									elseif p383 == "BANNER ROTATED / CHECK THE NEW FEATURED HUNTERS" and (not p_u_370 and (v_u_372 == "standard" and (v_u_379 and (v_u_379.trial or v_u_335(p_u_365, v_u_379, v_u_379.page))))) then
										v_u_346(p_u_365, v_u_379, v_u_378)
									else
										p_u_365:StopAutoRoll()
										p_u_365:Toast(p383, true)
										if p_u_365.overlay == (v_u_379 and v_u_379.page or v_u_374) and (p_u_365.modalPage == "summon" and p_u_365.summonBanner == v_u_372) then
											p_u_365:Summon(v_u_372, p_u_367)
										end
									end
								else
									return
								end
							end)
						end
					else
						if p_u_365.refreshPullWallet then
							p_u_365.refreshPullWallet()
						end
						v_u_8.RatesChanged(p_u_365, false)
						return
					end
				end
			end
		end
	end
	local function v_u_449(p386, p387) -- name: instantGrid
		-- upvalues: (ref) v_u_3, (ref) v_u_9, (ref) v_u_7, (copy) v_u_45, (ref) v_u_1, (ref) v_u_2
		local v388 = #p387
		local v389 = v388 == 1 and 1 or (v388 <= 10 and 5 or 10)
		local v390 = v388 / v389
		local v391 = math.ceil(v390)
		local v_u_392 = 84
		local v_u_393 = 87
		local v394 = 6
		if v388 == 1 then
			v_u_393 = 392
			v_u_392 = 322
		elseif v388 <= 10 then
			v_u_393 = 204
			v394 = 12
			v_u_392 = 162
		end
		local v_u_395 = v_u_3.Frame(p386, "PullGrid", 0, 0, 920, 580)
		local v396 = (459 - v391 * (v_u_393 + v394) + v394) / 2
		local v397 = math.floor(v396) + 56
		local v398 = 0
		local v399 = 0
		local v400 = 0
		local v401 = 0
		local v402 = 0
		for _, v403 in ipairs(p387) do
			if v403.sealed then
				v398 = v398 + 1
			elseif v403.new then
				v399 = v399 + 1
			elseif v403.refund then
				if v403.refund:find("TOKEN", 1, true) then
					v400 = v400 + 1
				else
					local v404 = v403.refund
					v401 = v401 + (tonumber(v404:match("%d+")) or 0)
				end
			else
				v402 = v402 + 1
			end
		end
		local v405 = p386.Parent:FindFirstChild("SummonStopAuto") and 672 or 900
		local v406 = {
			{ "ResultsTitle", "SUMMON RESULTS  x" .. v388 },
			{ "PullFresh", "NEW " .. v399 },
			{ "PullCopies", "COPIES " .. v402 }
		}
		if v398 > 0 then
			local v407 = { "PullBag", "BAG " .. v398 }
			table.insert(v406, v407)
		end
		local v408 = v405 / #v406
		local v409 = math.floor(v408)
		for v410, v411 in ipairs(v406) do
			v_u_9(v_u_395, v411[1], v411[2], 10 + (v410 - 1) * v409, 3, v409 - 6, 24, 19, v_u_7.gold, v_u_45)
		end
		if v400 > 0 then
			local v412 = v405 / 2
			v405 = math.floor(v412) or v405
		end
		v_u_9(v_u_395, "PullRefund", "REFUND +" .. v401 .. " GEMS", 10, 29, v405 - 4, 22, 17, v_u_7.cyan, v_u_45)
		if v400 > 0 then
			v_u_9(v_u_395, "PullTokens", "MYTHIC TOKENS +" .. v400, 10 + v405, 29, v405 - 4, 22, 17, v_u_7.gold, v_u_45)
		end
		local v_u_413 = v_u_9(v_u_395, "ResultDetail", "", 4, 522, 660, 45, 21, v_u_7.silver, v_u_45)
		local v_u_414 = v_u_9(v_u_395, "ResultStatus", "", 670, 522, 242, 45, 20, v_u_7.gold, v_u_45)
		local v415 = 0
		local v_u_416 = {}
		local v_u_417 = nil
		local v418 = {}
		local v419 = 1
		for v_u_420, v421 in ipairs(p387) do
			local v_u_422 = v_u_1.Heroes[v421.key]
			if v415 < v_u_422.r then
				v415 = v_u_422.r
				v419 = v_u_420
			end
			local v_u_423 = v_u_1.Rarity[v_u_422.r]
			local v_u_424 = Color3.fromHex(v_u_423.color)
			local v425 = (v_u_420 - 1) / v389
			local v426 = math.floor(v425)
			local v427 = v388 - v426 * v389
			local v428 = (920 - math.min(v389, v427) * (v_u_392 + v394) + v394) / 2
			local v429 = math.floor(v428) + (v_u_420 - 1) % v389 * (v_u_392 + v394)
			local v430 = v397 + v426 * (v_u_393 + v394)
			local v_u_431 = v_u_2.Frame(v_u_395, "InstantPull_" .. v_u_420, v429, v430, v_u_392, v_u_393, v_u_424)
			v_u_431:SetAttribute("HunterKey", v421.key)
			v_u_431:SetAttribute("RarityRank", v_u_422.r)
			local v432 = require(script.Parent.RarityDepth).weight
			local v433 = v_u_431.AbsoluteSize.X / v_u_392
			v432(v_u_431, math.max(0.1, v433) * 3, v_u_424)
			if v_u_422.r == 4 or (v_u_422.r == 5 or v_u_422.r == 6) then
				v_u_2.RarityBand(v_u_431, v_u_422.r, true)
			end
			local v_u_434 = v_u_2.Frame(v_u_431, "Face", 3, 3, v_u_392 - 6, v_u_393 - 6, v_u_7.bg:Lerp(v_u_424, 0.19))
			v_u_434.ClipsDescendants = true
			v_u_2.OnPixelSize(v_u_431, function(p435)
				-- upvalues: (ref) v_u_392, (copy) v_u_434, (copy) v_u_431, (copy) v_u_424
				local v436 = p435.X
				local v437 = p435.Y
				if math.min(v436, v437) >= 4 then
					local v438 = require(script.Parent.RarityDepth)
					local v439 = v438.pixels(p435.X / v_u_392, p435.X, p435.Y)
					v_u_434.Position = UDim2.fromScale(v439 / p435.X, v439 / p435.Y)
					v_u_434.Size = UDim2.fromScale(1 - 2 * v439 / p435.X, 1 - 2 * v439 / p435.Y)
					v_u_431:SetAttribute("Thickness", v439)
					v438.weight(v_u_431, v439, v_u_424)
				end
			end)
			local v440 = v_u_392 - 6
			local v441 = v_u_2.Portrait(v_u_434, v421.key, 0, 0, v440, false, 0.7)
			local v_u_442 = v421.sealed and "SEALED / BAG" or (v421.new and "NEW" or (v421.refund or "COPY"))
			local v_u_443 = v421.new and v_u_7.green or (v421.sealed and v_u_7.pink or v_u_7.gold)
			if v388 <= 10 then
				v_u_9(v_u_434, "PullName", v_u_422.shortName or v_u_422.name, 2, v440 - 1, v440 - 4, v388 == 1 and 35 or 21, v388 == 1 and 25 or 16, v_u_7.silver, v_u_45)
				v_u_9(v_u_434, "PullStatus", v_u_442, 2, v_u_393 - (v388 == 1 and 39 or 27), v440 - 4, v388 == 1 and 31 or 20, v388 == 1 and 20 or 14, v_u_443, v_u_45)
			else
				if not v441.IsLoaded then
					v_u_416[v441] = v_u_422.shortName or v_u_422.name
				end
				local v444 = v_u_9(v_u_434, "PullStatus", v421.sealed and "BAG" or v_u_442:gsub("MYTHIC TOKEN", "TOKEN"), 0, v_u_393 - 26, v440, 20, 15, v_u_443, v_u_45)
				v444.BackgroundColor3 = v_u_7.bg
				v444.BackgroundTransparency = 0.08
				v444.ZIndex = v441.ZIndex + 1
			end
			local v_u_445 = Instance.new("TextButton")
			v_u_445.Name = "InspectPull"
			v_u_445.Text = ""
			v_u_445.AutoButtonColor = false
			v_u_445.BackgroundTransparency = 1
			v_u_445.Size = UDim2.fromScale(1, 1)
			v_u_445.ZIndex = v_u_434.ZIndex + 5
			v_u_445.Parent = v_u_431
			local function v446() -- name: inspect
				-- upvalues: (ref) v_u_417, (copy) v_u_431, (ref) v_u_2, (ref) v_u_393, (ref) v_u_392, (ref) v_u_7, (copy) v_u_413, (copy) v_u_420, (copy) v_u_422, (copy) v_u_423, (copy) v_u_414, (copy) v_u_442, (copy) v_u_443, (copy) v_u_424
				if v_u_417 then
					v_u_417.Visible = false
				end
				v_u_417 = v_u_431:FindFirstChild("Selection") or v_u_2.Frame(v_u_431, "Selection", 0, v_u_393, v_u_392, 3, v_u_7.silver)
				v_u_417.Visible = true
				v_u_413.Text = "#" .. v_u_420 .. "   " .. v_u_422.name .. "  /  " .. v_u_423.name
				v_u_414.Text = v_u_442
				v_u_414.TextColor3 = v_u_443
				v_u_413.TextColor3 = v_u_424:Lerp(v_u_7.silver, 0.42)
			end
			v418[v_u_420] = v446
			v_u_2.Actions[v_u_445] = v446
			v_u_445.Activated:Connect(v446)
			v_u_445.MouseEnter:Connect(v446)
			v_u_445.Destroying:Connect(function()
				-- upvalues: (ref) v_u_2, (copy) v_u_445
				v_u_2.Actions[v_u_445] = nil
			end)
		end
		v418[v419]()
		if next(v_u_416) then
			task.defer(function()
				-- upvalues: (copy) v_u_395, (copy) v_u_416, (ref) v_u_9, (ref) v_u_392, (ref) v_u_7, (ref) v_u_45
				while v_u_395.Parent and next(v_u_416) do
					for v447, v448 in pairs(v_u_416) do
						if v447.Parent and not v447.IsLoaded then
							if type(v448) ~= "string" then
								continue
							end
							v_u_416[v447] = v_u_9(v447.Parent, "PullName", v448, 2, 10, v_u_392 - 10, 54, 15, v_u_7.silver, v_u_45)
						else
							if type(v448) ~= "string" then
								v448:Destroy()
							end
							v_u_416[v447] = nil
						end
					end
					if not next(v_u_416) then
						break
					end
					task.wait(0.03)
				end
			end)
		end
	end
	function p44.SummonResult(p_u_450, p_u_451, p452) -- name: SummonResult
		-- upvalues: (copy) v_u_335, (copy) v_u_128, (ref) v_u_1, (copy) v_u_113, (copy) v_u_123, (ref) v_u_3, (ref) v_u_2, (ref) v_u_9, (ref) v_u_7, (ref) v_u_10, (copy) v_u_449, (copy) v_u_45, (ref) v_u_6
		if type(p_u_451) == "table" and #p_u_451 ~= 0 then
			local v_u_453 = p452 or p_u_450.summonRepeat
			if v_u_453 and p_u_450.summonRepeat == v_u_453 then
				v_u_453.pending = nil
				if v_u_453.trial then
					v_u_453.units = p_u_451
					return
				end
				if v_u_453.odds then
					v_u_453.oddsReceipt = p_u_451
					return
				end
			end
			if v_u_453 and not v_u_335(p_u_450, v_u_453, v_u_453.page) then
				if p_u_450.summonRepeat == v_u_453 then
					p_u_450:StopAutoRoll()
				end
				local v454 = v_u_128(p_u_451) or "AUTO SUMMON COMPLETE"
				if p_u_450.Toast then
					p_u_450:Toast(v454)
				end
				return
			else
				if v_u_453 then
					v_u_453.page = nil
				end
				local v_u_455 = require(script.Parent.ImageStream)
				local v_u_456 = v_u_453 ~= nil and v_u_1.HideAutoResults(p_u_450.p)
				if v_u_456 then
					local v457 = p_u_450.p.onboarding
					if v457 then
						v457 = not p_u_450.p.onboarding.done
					end
					v_u_456 = not v457
				end
				local v458 = v_u_456 or v_u_1.SkipSummons(p_u_450.p)
				local v459
				if v458 then
					v459 = p_u_450.p.settings[v_u_456 and "autoRareReveal" or "showMythicPulls"] == true
				else
					v459 = v458
				end
				local v_u_460 = nil
				local v_u_461 = nil
				local v_u_462 = {}
				local v_u_463 = nil
				for v464, v467 in ipairs(p_u_451) do
					if v467.sealed and not (v_u_1.IsDivine(v467.key) or v_u_460) then
						v_u_460 = v467.key
					end
					local v466 = v_u_1.Heroes[v467.key]
					if v466 and (v466.r == 4 and (not v_u_461 or v_u_461.refund and not v467.refund)) then
						v_u_461 = v467
					end
					if not v466 or (v466.r ~= 6 or v_u_463 and (not v_u_463.refund or v467.refund)) then
						local v467 = v_u_463
					end
					if v466 and v_u_113.Enabled(p_u_450.p.settings, v466.r, v458, v459) then
						table.insert(v_u_462, v464)
						v_u_463 = v467
					else
						v_u_463 = v467
					end
				end
				local v_u_468 = #v_u_462 == 0
				local function v_u_476() -- name: finishBatch
					-- upvalues: (copy) v_u_453, (copy) p_u_450, (ref) v_u_128, (copy) p_u_451, (copy) v_u_456, (ref) v_u_460, (ref) v_u_461, (ref) v_u_463, (ref) v_u_123
					if v_u_453 and p_u_450.summonRepeat ~= v_u_453 then
						local v469 = v_u_128(p_u_451)
						if p_u_450.modalPage == "summon_reveal" and not p_u_450.summonRepeat then
							p_u_450:Close(true)
						end
						if v469 then
							p_u_450:Toast(v469)
						end
						return
					else
						local v470 = v_u_456 and (p_u_450.summonRepeat == v_u_453 and p_u_450.summonAuto)
						if v470 then
							v470 = not v_u_453.trial
						end
						local v471 = not (v_u_460 and v_u_453)
						if not v471 then
							if v470 then
								v471 = p_u_450.p.settings.stopAutoSecret == true
							else
								v471 = v470
							end
						end
						local v472 = v_u_461
						if v472 then
							if v470 then
								v470 = p_u_450.p.settings.stopAutoMythic == true
							end
						else
							v470 = v472
						end
						local v473 = v_u_463 and (((v_u_453 or not v_u_463.sealed) and true or false) and v_u_453)
						if v473 then
							v473 = p_u_450.p.settings.stopAutoDivine ~= false
						end
						local v474 = v_u_123(p_u_451)
						local v475 = not v474 and (v_u_456 and v_u_461) and (v_u_461.refund and "MYTHIC TOKEN RECEIVED" or "MYTHIC RECEIVED") or v474
						if v473 or (v471 or v470) then
							if v_u_453 then
								v_u_453.units = nil
								v_u_453.ticket = nil
							end
							p_u_450:StopAutoRoll()
							if v_u_453 and (v_u_453.dock and p_u_450.overlay) then
								if p_u_450.modalPage == "summon_reveal" then
									p_u_450:Close(true)
								end
								p_u_450:Toast(v475 or "AUTO SUMMON OFF")
							else
								if v473 then
									if v_u_463.sealed then
										p_u_450.inventoryFilter = "fighters"
										p_u_450.inventorySearch = ""
										p_u_450.mobileInventoryY = 0
										p_u_450.inventorySelected = "fighter_" .. v_u_463.key
										p_u_450:Inventory(true)
									elseif p_u_450.p.heroes[v_u_463.key] then
										p_u_450.selectedHunter = v_u_463.key
										p_u_450.heroReturn = "heroes"
										p_u_450:Hero(v_u_463.key)
									else
										p_u_450:Summon(p_u_450.summonBanner, p_u_450.summonPaid)
									end
								elseif v471 or v_u_461.refund then
									p_u_450.inventoryFilter = v471 and "fighters" or "materials"
									p_u_450.inventorySearch = ""
									p_u_450.mobileInventoryY = 0
									p_u_450.inventorySelected = v471 and "fighter_" .. v_u_460 or "mythic"
									p_u_450:Inventory(true)
								else
									p_u_450.selectedHunter = v_u_461.key
									p_u_450.heroReturn = "heroes"
									p_u_450:Hero(v_u_461.key)
								end
								if v475 and v_u_453 then
									p_u_450:Toast(v475)
								end
							end
						else
							p_u_450:ContinueSummon(v_u_456 and 1.5 or nil)
							if v475 then
								p_u_450:Toast(v475)
							end
							return
						end
					end
				end
				if v_u_456 and (v_u_468 or v_u_453.dock and (p_u_450.overlay or v_u_453.confirmRoll)) then
					v_u_476()
				else
					v_u_455.Summon(p_u_451, v458)
					if v459 and not v_u_468 then
						require(script.Parent.SummonSpectacle).Warm()
						v_u_455.Add(v_u_1.Assets[v_u_1.Heroes[p_u_451[v_u_462[1]].key].art], 0)
					end
					if v_u_453 then
						v_u_453.units = p_u_451
					end
					p_u_450.summonTransition = true
					p_u_450:Close(true)
					p_u_450.summonTransition = nil
					local v_u_477 = v_u_3.Frame(p_u_450.canvas, "SummonReveal", 0, 0, p_u_450.designWidth, p_u_450.designHeight)
					v_u_3.DimReveal(v_u_477, 0.18, v_u_468)
					task.defer(require(script.Parent.BossLanguage).Mount, p_u_450, v_u_477)
					p_u_450.overlay = v_u_477
					p_u_450.modalPage = p_u_450.p.onboarding and not p_u_450.p.onboarding.done and "starter_results" or "summon_reveal"
					p_u_450.summonBusy = true
					local v_u_478 = {}
					p_u_450.summonScene = v_u_478
					v_u_477:SetAttribute("AnimationsPlayed", 0)
					v_u_477:SetAttribute("ResultCount", #p_u_451)
					v_u_477:SetAttribute("Instant", v_u_468)
					local v479 = "MythicOnly"
					if v459 then
						v459 = not v_u_463
					end
					v_u_477:SetAttribute(v479, v459)
					local v480 = "DivineReveal"
					local v481
					if v_u_463 == nil then
						v481 = false
					else
						v481 = p_u_450.p.settings.showDivinePulls ~= false
					end
					v_u_477:SetAttribute(v480, v481)
					local v_u_482 = Instance.new("TextButton")
					v_u_482.Name = "SummonTap"
					v_u_482.Text = ""
					v_u_482.AutoButtonColor = false
					v_u_482.BackgroundTransparency = 1
					v_u_482.Size = UDim2.fromScale(1, 1)
					v_u_482.ZIndex = 301
					v_u_482.Parent = v_u_477
					local v_u_483 = 0
					local v_u_484 = false
					local function v_u_485() -- name: advance
						-- upvalues: (ref) v_u_484, (ref) v_u_483
						if v_u_484 then
							v_u_483 = v_u_483 + 1
						end
					end
					v_u_2.Actions[v_u_482] = v_u_485
					v_u_482.Activated:Connect(v_u_485)
					v_u_482.Destroying:Connect(function()
						-- upvalues: (ref) v_u_2, (copy) v_u_482
						v_u_2.Actions[v_u_482] = nil
					end)
					local function v_u_487() -- name: alive
						-- upvalues: (copy) v_u_477, (copy) p_u_450, (copy) v_u_478
						local v486 = v_u_477.Parent
						if v486 then
							if p_u_450.overlay == v_u_477 then
								v486 = p_u_450.summonScene == v_u_478
							else
								v486 = false
							end
						end
						return v486
					end
					local v_u_488 = v_u_3.Frame(v_u_477, "RevealStage", 0, 0, 920, 640)
					v_u_488.ZIndex = v_u_482.ZIndex + 1
					v_u_488.AnchorPoint = Vector2.new(0.5, 0.5)
					v_u_488.Position = UDim2.fromScale(0.5, 0.5)
					local v489 = Instance.new("UIScale")
					v489.Scale = p_u_450:ComputeModalFit(920, 640)
					v489.Parent = v_u_488
					local v_u_490 = v_u_9(v_u_488, "RevealPrompt", "", 160, 593, 600, 30, 20, v_u_7.muted, Enum.TextXAlignment.Center)
					v_u_490.ZIndex = 330
					if p_u_450.summonRepeat then
						v_u_10(v_u_488, "SummonStopAuto", "STOP AUTO", 700, 12, 190, 44, function()
							-- upvalues: (copy) p_u_450
							p_u_450:StopAutoRoll()
						end, v_u_7.red, 18).ZIndex = 340
					end
					local v_u_491 = v_u_3.Frame(v_u_488, "AnimatedReveal", 0, 0, 920, 580)
					local function v_u_496(p492) -- name: waitTap
						-- upvalues: (ref) v_u_483, (ref) v_u_484, (copy) v_u_477, (copy) p_u_450, (copy) v_u_478
						local v493 = v_u_483
						v_u_484 = true
						local v494 = os.clock()
						while true do
							local v495 = v_u_477.Parent
							if v495 then
								if p_u_450.overlay == v_u_477 then
									v495 = p_u_450.summonScene == v_u_478
								else
									v495 = false
								end
							end
							if not v495 or (v_u_483 ~= v493 or os.clock() - v494 >= p492) then
								v_u_484 = false
								return
							end
							task.wait(0.03)
						end
					end
					local v_u_497 = v_u_3.Frame(v_u_488, "PortraitStandby", 0, 0, 920, 580)
					local v_u_498 = 7
					local v_u_499 = {}
					local function v_u_506(p500, p501) -- name: preparePortrait
						-- upvalues: (copy) v_u_497, (ref) v_u_2
						local v502 = p501.r >= 5 and 330 or (p501.r == 4 and 316 or 300)
						local v503, v504
						if p501.r >= 4 then
							v503 = -v502 / 2
							v504 = -v502
						else
							v503 = 190
							v504 = 59
						end
						v_u_497.Position = p501.r >= 4 and UDim2.fromOffset(460, 337) or UDim2.fromOffset(0, 0)
						local v505 = v_u_2.AnimatedPortrait(v_u_497, p500.key, v503, v504, v502, false)
						v505.Name = "RevealPortrait"
						v505.ImageTransparency = 0.999
						return v505
					end
					local v_u_507 = require(script.Parent.SummonSpectacle).Gate
					local function v_u_527(p508, p509, p510, p511) -- name: waitForArt
						-- upvalues: (copy) v_u_499, (ref) v_u_498, (copy) v_u_455, (copy) v_u_477, (copy) p_u_450, (copy) v_u_478, (ref) v_u_7
						local v512 = os.clock()
						local v513 = p508.Image
						local v514
						if v_u_499[v513] then
							v514 = 0
						else
							local v515 = v_u_498
							v514 = math.min(v515, 4)
						end
						if not p508.IsLoaded then
							v_u_455.Add(v513, 0)
						end
						while true do
							local v516 = v_u_477.Parent
							if v516 then
								if p_u_450.overlay == v_u_477 then
									v516 = p_u_450.summonScene == v_u_478
								else
									v516 = false
								end
							end
							if not v516 or (p508.IsLoaded or os.clock() - v512 >= v514) then
								local v517 = v_u_477.Parent
								if v517 then
									if p_u_450.overlay == v_u_477 then
										v517 = p_u_450.summonScene == v_u_478
									else
										v517 = false
									end
								end
								if not v517 then
									return false
								end
								local v518 = v_u_498 - (os.clock() - v512)
								v_u_498 = math.max(0, v518)
								v_u_477:SetAttribute("PortraitReady", p508.IsLoaded)
								if not p508.IsLoaded then
									v_u_499[v513] = true
								end
								return true
							end
							local v519 = os.clock() - v512
							if p509 then
								local v520 = v519 * 6
								local v521 = math.sin(v520) * 11 + 170
								p509.Size = UDim2.fromOffset(v521, v521)
							end
							if p510 and p_u_450.p.settings.fx ~= false then
								for v522, v523 in ipairs(p510) do
									local v524 = v522 * 2.4 + v519 * 2
									local v525 = v519 * 4 + v522
									local v526 = math.sin(v525) * 21 + 75
									v523.Position = UDim2.fromOffset(math.cos(v524) * v526 + 460, math.sin(v524) * v526 + 270)
									v523.BackgroundColor3 = v522 % 2 == 0 and p511 and p511 or v_u_7.silver
								end
							end
							task.wait(0.03)
						end
					end
					local function v_u_534(p_u_528, p529, p530) -- name: present
						-- upvalues: (copy) v_u_477, (copy) p_u_450, (copy) v_u_478, (copy) v_u_490, (copy) v_u_507, (ref) v_u_2, (ref) v_u_1, (copy) v_u_496
						local v531 = v_u_477.Parent
						if v531 then
							if p_u_450.overlay == v_u_477 then
								v531 = p_u_450.summonScene == v_u_478
							else
								v531 = false
							end
						end
						if v531 then
							v_u_490.Text = "TAP TO CONTINUE"
							if not p_u_528.IsLoaded then
								local v_u_532 = p530 and v_u_507(p_u_528.Parent, p530, 156) or v_u_2.Icon(p_u_528.Parent, v_u_1.Assets.Icons, 7, 0, 0, 156)
								v_u_532.Name = "PortalFallback"
								v_u_532.AnchorPoint = Vector2.new(0.5, 0.5)
								v_u_532.Position = p_u_528.Parent.Size.X.Offset == 0 and UDim2.fromOffset(0, -158) or UDim2.fromOffset(340, 209)
								v_u_532.ZIndex = p_u_528.ZIndex - 1
								task.spawn(function()
									-- upvalues: (ref) v_u_477, (ref) p_u_450, (ref) v_u_478, (copy) v_u_532, (copy) p_u_528
									while true do
										local v533 = v_u_477.Parent
										if v533 then
											if p_u_450.overlay == v_u_477 then
												v533 = p_u_450.summonScene == v_u_478
											else
												v533 = false
											end
										end
										if not v533 or (not v_u_532.Parent or p_u_528.IsLoaded) then
											if v_u_532.Parent and p_u_528.IsLoaded then
												v_u_532:Destroy()
												v_u_477:SetAttribute("PortraitReady", true)
											end
											return
										end
										task.wait(0.04)
									end
								end)
								p529 = math.max(1.7, p529)
							end
							v_u_496(p529)
						end
					end
					local function v_u_545(p535) -- name: summary
						-- upvalues: (copy) v_u_477, (copy) p_u_450, (copy) v_u_478, (copy) v_u_456, (copy) v_u_491, (copy) v_u_490, (ref) v_u_10, (copy) v_u_488, (copy) v_u_485, (ref) v_u_7, (ref) v_u_449, (copy) p_u_451, (copy) v_u_496, (ref) v_u_3, (ref) v_u_2, (ref) v_u_1, (ref) v_u_9, (ref) v_u_45, (copy) v_u_476
						local v536 = v_u_477.Parent
						if v536 then
							if p_u_450.overlay == v_u_477 then
								v536 = p_u_450.summonScene == v_u_478
							else
								v536 = false
							end
						end
						if v536 then
							if not (p535 or v_u_456) then
								for _, v537 in v_u_491:GetChildren() do
									v537:Destroy()
								end
								v_u_490.Visible = false
								v_u_477:SetAttribute("RevealPhase", "summary")
								v_u_10(v_u_488, "SummonSummaryDone", "CONTINUE", 315, 582, 290, 47, v_u_485, v_u_7.blue, 20)
								v_u_449(v_u_491, p_u_451)
								p_u_450.audio:Play("reward")
								v_u_496(p_u_450.summonRepeat and 1.5 or 30)
							end
							local v538 = v_u_477.Parent
							if v538 then
								if p_u_450.overlay == v_u_477 then
									v538 = p_u_450.summonScene == v_u_478
								else
									v538 = false
								end
							end
							if v538 then
								p_u_450.summonBusy = false
								p_u_450.summonScene = nil
								if p_u_450.p.onboarding and not p_u_450.p.onboarding.done then
									local v539 = v_u_3.Page(p_u_450, "YOUR FIRST HUNTERS", 920, 420)
									p_u_450.modalPage = "starter_results"
									local v540 = v539:FindFirstChild("Close", true)
									if v540 then
										v540.Visible = false
									end
									for v541, v542 in ipairs(p_u_450.p.teams[1]) do
										local v543 = 28 + (v541 - 1) * 216
										v_u_2.Portrait(v539, v542, v543 + 23, 54, 170, false)
										local v544 = v_u_1.Heroes[v542]
										v_u_9(v539, "StarterName" .. v541, v544.shortName or v544.name, v543, 222, 216, 34, 19, Color3.fromHex(v_u_1.Rarity[v544.r].color), v_u_45)
									end
									v_u_10(v539, "StarterComplete", "BEGIN / +500 GEMS", 40, 270, 840, 70, function()
										-- upvalues: (ref) p_u_450
										p_u_450:Request("StarterComplete", {}, function()
											-- upvalues: (ref) p_u_450
											p_u_450:Close()
										end)
									end, v_u_7.gold, 26)
								else
									v_u_476()
								end
							else
								return
							end
						else
							return
						end
					end
					v_u_477.Destroying:Connect(function()
						-- upvalues: (copy) p_u_450, (copy) v_u_478
						if p_u_450.summonScene == v_u_478 then
							p_u_450.summonScene = nil
							p_u_450.summonBusy = false
						end
					end)
					task.spawn(function()
						-- upvalues: (copy) v_u_468, (copy) v_u_545, (copy) v_u_462, (copy) p_u_451, (copy) v_u_455, (ref) v_u_1, (copy) v_u_477, (copy) p_u_450, (copy) v_u_478, (copy) v_u_491, (copy) v_u_490, (copy) v_u_506, (copy) v_u_527, (ref) v_u_113, (copy) v_u_487, (copy) v_u_534, (copy) v_u_453, (copy) v_u_507, (ref) v_u_2, (ref) v_u_7, (ref) v_u_3, (ref) v_u_6, (ref) v_u_9, (ref) v_u_45
						if v_u_468 then
							v_u_545(false)
							return
						end
						for v546, v547 in ipairs(v_u_462) do
							local v548 = p_u_451[v547]
							local v549 = p_u_451[v_u_462[v546 + 1]]
							if v549 then
								v_u_455.Add(v_u_1.Assets[v_u_1.Heroes[v549.key].art], 1)
							end
							local v550 = v_u_477.Parent
							if v550 then
								if p_u_450.overlay == v_u_477 then
									v550 = p_u_450.summonScene == v_u_478
								else
									v550 = false
								end
							end
							if not v550 then
								return
							end
							local v551 = v_u_1.Heroes[v548.key]
							if not v551 then
								continue
							end
							v_u_477:SetAttribute("AnimationsPlayed", v_u_477:GetAttribute("AnimationsPlayed") + 1)
							for _, v552 in v_u_491:GetChildren() do
								v552:Destroy()
							end
							local v553 = Color3.fromHex(v_u_1.Rarity[v551.r].color)
							local v554 = v551.r >= 4
							v_u_477:SetAttribute("RevealPhase", v554 and "introduction" or "charge")
							local v555 = v_u_477
							local v556 = "RevealKey"
							local v557
							if v551.r == 6 then
								v557 = nil
							else
								v557 = v548.key or nil
							end
							v555:SetAttribute(v556, v557)
							v_u_490.Text = v554 and v551.r ~= 6 and v_u_1.Rarity[v551.r].name .. " SIGNAL DETECTED" or "SUMMON " .. v547 .. " / " .. #p_u_451
							local v558 = v_u_506(v548, v551)
							if v554 then
								if not v_u_527(v558) then
									return
								end
								v_u_477:SetAttribute("RevealPhase", "introduction")
								if v551.r == 6 then
									v_u_113.Show(p_u_450, v_u_491, v_u_477, v548, v_u_487, v_u_490, v547, #p_u_451, v558)
								else
									require(script.Parent.SummonSpectacle).Show(p_u_450, v_u_491, v_u_477, v548, v_u_487, v_u_490, v547, #p_u_451, v558)
								end
								local v559 = v_u_477.Parent
								if v559 then
									if p_u_450.overlay == v_u_477 then
										v559 = p_u_450.summonScene == v_u_478
									else
										v559 = false
									end
								end
								if not v559 then
									return
								end
								v_u_534(v558, (#p_u_451 > 1 or v_u_453) and (v551.r == 6 and 3.2 or (v551.r == 5 and 2.45 or 1.8)) or 30)
							else
								v_u_477:SetAttribute("RevealStyle", "Orb")
								local v560 = v_u_507(v_u_491, v553, 160)
								v560.Position = UDim2.fromOffset(460, 270)
								local v561 = {}
								for v562 = 1, 16 do
									v561[v562] = v_u_2.Frame(v_u_491, "ChargePixel", 0, 0, 8, 8, v553)
									v561[v562].AnchorPoint = Vector2.new(0.5, 0.5)
								end
								p_u_450.audio:Play("summon_charge")
								local v563 = os.clock()
								local v564
								if #p_u_451 > 1 then
									v564 = 0.36
								else
									v564 = 0.72
								end
								while true do
									local v565 = v_u_477.Parent
									if v565 then
										if p_u_450.overlay == v_u_477 then
											v565 = p_u_450.summonScene == v_u_478
										else
											v565 = false
										end
									end
									if not v565 or os.clock() - v563 >= v564 then
										break
									end
									local v566 = (os.clock() - v563) / v564
									local v567 = math.clamp(v566, 0, 1)
									for v568, v569 in ipairs(v561) do
										local v570 = v568 / #v561 * 3.141592653589793 * 2 + v567 * 5
										local v571 = (1 - v567) * 220
										local v572 = UDim2.fromOffset
										local v573 = math.cos(v570) * v571 / 4
										local v574 = math.floor(v573) * 4 + 460
										local v575 = math.sin(v570) * v571 / 4
										v569.Position = v572(v574, math.floor(v575) * 4 + 270)
										local v576
										if v568 % 4 == 0 then
											v576 = v_u_7.silver or v553
										else
											v576 = v553
										end
										v569.BackgroundColor3 = v576
									end
									v560.Size = UDim2.fromOffset(v567 * 100 + 72, v567 * 100 + 72)
									task.wait(0.03)
								end
								local v577 = v_u_477.Parent
								if v577 then
									if p_u_450.overlay == v_u_477 then
										v577 = p_u_450.summonScene == v_u_478
									else
										v577 = false
									end
								end
								if not (v577 and v_u_527(v558, v560, v561, v553)) then
									return
								end
								for _, v578 in v_u_491:GetChildren() do
									v578:Destroy()
								end
								v_u_477:SetAttribute("RevealPhase", "reveal")
								p_u_450.audio:Play(({ "reveal_rare", "reveal_epic", "reveal_legend" })[v551.r])
								local v579 = v_u_3.Frame(v_u_491, "RevealSingle", 460, 290, 680, 552)
								v579.AnchorPoint = Vector2.new(0.5, 0.5)
								local v580 = Instance.new("UIScale")
								v580.Scale = 0.78
								v580.Parent = v579
								local v581 = Enum.EasingStyle.Back
								v_u_6:Create(v580, TweenInfo.new(0.32, v581 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
									["Scale"] = 1
								}):Play()
								v_u_9(v579, "RevealRarity", v_u_1.Rarity[v551.r].name, 40, 5, 600, 48, 34, v553, v_u_45)
								v558.Parent = v579
								v558.ImageTransparency = 0
								v558.ZIndex = v579.ZIndex + 8
								v_u_2.Badges(v579, v548.key, false, 340, 369, 27).AnchorPoint = Vector2.new(0.5, 0)
								v_u_9(v579, "RevealName", v551.name, 20, 409, 640, 49, 33, v_u_7.silver, v_u_45)
								v_u_9(v579, "RevealSpecial", v551.special, 18, 462, 644, 34, 21, v553, v_u_45)
								v_u_9(v579, "RevealStatus", v548.sealed and "SEALED / BAG" or (v548.new and "NEW HUNTER!" or (v548.refund or "COPY / HUNTERS > GRADE UP")), 20, 505, 640, 35, 20, v548.new and v_u_7.green or v_u_7.gold, v_u_45)
								if p_u_450.p.settings.fx ~= false then
									for v582 = 1, 14 do
										local v583 = v582 * 3.141592653589793 / 7
										local v584 = v_u_2.Frame(v_u_491, "RevealMote", 460, 270, 9, 9, v582 % 2 == 0 and v553 and v553 or v_u_7.silver)
										v584.Rotation = 45
										v584.ZIndex = v_u_491.ZIndex
										local v585 = {
											["Position"] = nil,
											["BackgroundTransparency"] = 1,
											["Position"] = UDim2.fromOffset(math.cos(v583) * 310 + 460, math.sin(v583) * 178 + 270)
										}
										v_u_6:Create(v584, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v585):Play()
									end
								end
								local v586 = v_u_534
								local v587
								if #p_u_451 > 1 then
									v587 = v548.new and 0.96 or 0.65
								else
									v587 = v_u_453 and 1.5 or 30
								end
								v586(v558, v587, v553)
							end
						end
						local v588 = v_u_545
						local v589
						if #p_u_451 == 1 then
							v589 = v_u_477:GetAttribute("AnimationsPlayed") > 0
						else
							v589 = false
						end
						v588(v589)
					end)
				end
			end
		else
			if p452 and p_u_450.summonRepeat == p452 then
				p_u_450:StopAutoRoll()
			end
			return
		end
	end
end
return v_u_8
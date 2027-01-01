-- Path : ReplicatedStorage.ManhwaPixel.MobileSummon
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.CommerceCatalog)
local v_u_4 = require(script.Parent.LuckySummon)
local v_u_5 = v_u_2.C
return {
	["Attach"] = function(p6) -- name: Attach
		-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_5, (copy) v_u_2, (copy) v_u_4
		local v_u_7 = p6.Summon
		local v_u_8 = p6.PaidSummon
		local v_u_9 = p6.SummonOdds
		local v_u_10 = p6.SummonResult
		function p6.MobileSummonPage(p_u_11, p_u_12) -- name: MobileSummonPage
			-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_5, (ref) v_u_2, (ref) v_u_4
			local v_u_13 = require(script.Parent.SummonMenus)
			local v14 = p_u_11.p
			local v_u_15, v16, v17, v18 = p_u_11:MobileModal(p_u_12 and "PAID SUMMON / MOON GEMS" or "SUMMON / EARNED GEMS")
			p_u_11.summonTier = p_u_11.summonTier or 1
			local v19 = p_u_12 and v_u_3.paidSummon or v_u_1.SummonTiers[p_u_11.summonTier]
			local v20 = (v17 - 40) / 3
			local v21 = v_u_5.blue
			v_u_2.Button(v_u_15, "OUTCOME ODDS", 12, 102, v20, 56, function()
				-- upvalues: (copy) p_u_11, (copy) p_u_12
				p_u_11:SummonOdds(p_u_12)
			end, v21, "MobileSummonOdds").TextSize = 18
			local v22 = 20 + v20
			local v23 = v_u_5.purple
			v_u_2.Button(v_u_15, p_u_12 and "EARNED" or "PAID x10", v22, 102, v20, 56, function()
				-- upvalues: (copy) p_u_12, (copy) p_u_11
				if p_u_12 then
					p_u_11:Summon()
				else
					p_u_11:PaidSummon()
				end
			end, v23, "MobileSummonCurrency").TextSize = 18
			local v24 = p_u_12 and "SHOP" or "LUCK / " .. v19.name
			local v25 = 28 + v20 * 2
			local function v26()
				-- upvalues: (copy) p_u_12, (copy) p_u_11, (ref) v_u_1
				if p_u_12 then
					p_u_11:Shop()
				else
					p_u_11.summonTier = p_u_11.summonTier % #v_u_1.SummonTiers + 1
					p_u_11:Summon()
				end
			end
			local v27 = v_u_5.gold
			v_u_2.Button(v_u_15, v24, v25, 102, v20, 56, v26, v27, "MobileSummonShop").TextSize = 18
			local v28 = UDim2.fromOffset
			local v29 = v17 - 24
			local v30 = v18 - 236
			v16.Size = v28(v29, (math.max(80, v30)))
			local v31 = v_u_1.SummonNow()
			if p_u_11.summonBanner == "limited" and not v_u_1.LimitedOpen(v31) then
				p_u_11.summonBanner = "standard"
				p_u_11.summonAuto = false
				p_u_11.summonRepeat = nil
			end
			local v_u_32 = p_u_11.summonBanner or "standard"
			local v_u_33 = v_u_1.SummonBannerInfo(v_u_32, v31)
			local v_u_34 = v_u_4.active(p_u_11.p, v31)
			local function v_u_39(p35) -- name: pull
				-- upvalues: (copy) p_u_11, (copy) v_u_15, (ref) v_u_1, (copy) v_u_13, (ref) v_u_4, (copy) v_u_34, (copy) p_u_12, (copy) v_u_32, (copy) v_u_33
				if p_u_11.overlay == v_u_15 then
					local v36 = v_u_1.SummonNow()
					if v_u_13.Checking(p_u_11, v36) then
						p_u_11:Toast(v_u_4.waiting)
						return
					elseif p35.paid and p_u_11.paidRandomAllowed ~= true then
						p_u_11:MobileSummonPage(false)
						return
					elseif v_u_34 == v_u_4.active(p_u_11.p, v36) then
						if v_u_32 == "limited" and not v_u_1.LimitedOpen(v36) or v_u_1.SummonBannerInfo(v_u_32, v36).endsAt ~= v_u_33.endsAt then
							p_u_11:MobileSummonPage(p_u_12)
							p_u_11:Toast(v_u_32 == "limited" and "SUMMON BANNER NOT AVAILABLE" or "BANNER ROTATED / CHECK THE NEW FEATURED HUNTERS", true)
						else
							p35.banner = v_u_32
							local v37 = v_u_33.endsAt
							p35.expectedEndsAt = tostring(v37)
							p35.expectedLucky = v_u_34
							p_u_11.lastMobilePaid = p_u_12
							p_u_11:Request("Summon", p35, nil, function(p38)
								-- upvalues: (ref) p_u_11, (ref) v_u_15, (ref) p_u_12
								p_u_11.summonAuto = false
								p_u_11.summonRepeat = nil
								if p_u_11.overlay == v_u_15 and (p38 == "BANNER ROTATED / CHECK THE NEW FEATURED HUNTERS" or (p38 == "SUMMON BANNER NOT AVAILABLE" or p38 == "LUCKY STATUS CHANGED / REVIEW ODDS")) then
									p_u_11:MobileSummonPage(p_u_12)
								end
								p_u_11:Toast(p38, true)
							end)
						end
					else
						p_u_11:MobileSummonPage(p_u_12)
						v_u_13.RatesChanged(p_u_11, false)
						return
					end
				else
					return
				end
			end
			local v40 = v_u_2.Portrait(v16, v_u_33.featured[1], 4, 2, 96, false)
			local v41 = v17 - 160
			local v42 = v_u_5.silver
			local v43 = v_u_2.Text(v16, "", 112, 0, v41, 26, 21, v42)
			v43.TextSize = 21
			local v44 = v17 - 160
			local v45 = v_u_5.gold
			local v46 = v_u_2.Text(v16, "", 112, 28, v44, 24, 17, v45)
			v46.TextSize = 17
			local v47 = "BALANCE "
			local v48 = v_u_2.Number
			local v49
			if p_u_12 then
				v49 = v14.paidGems or 0
			else
				v49 = v14.gems
			end
			local v50 = v47 .. v48(v49) .. "\nPITY " .. v14.pity .. " / 5,000"
			local v51 = v17 - 160
			local v52 = p_u_12 and v_u_5.pink or v_u_5.cyan
			v_u_2.Text(v16, v50, 112, 53, v51, 48, 18, v52).TextSize = 18
			p_u_11.nativeBanner = {
				["endsAt"] = v_u_33.endsAt,
				["limitedVisible"] = v_u_1.LimitedOpen(v31),
				["root"] = v_u_15,
				["art"] = v40,
				["name"] = v43,
				["heading"] = v46,
				["paid"] = p_u_12,
				["boosted"] = v_u_34,
				["luckyAllowed"] = v_u_13.LuckyAllowed(p_u_11),
				["paidAllowed"] = p_u_11.paidRandomAllowed == true,
				["checking"] = v_u_13.Checking(p_u_11, v31)
			}
			local v53 = 114
			if p_u_11.nativeBanner.luckyAllowed or p_u_11.nativeBanner.checking then
				local v54 = p_u_11.nativeBanner
				local v55 = v_u_13.LuckyLabel(p_u_11, v31)
				local v56 = v17 - 32
				local v57 = p_u_11.nativeBanner.checking and v_u_5.line or (v_u_34 and v_u_5.green or v_u_5.gold)
				local v58 = v_u_2.Button(v16, v55, 0, v53, v56, 56, function()
					-- upvalues: (copy) p_u_11, (copy) v_u_15, (copy) v_u_13, (copy) p_u_12
					if p_u_11.overlay == v_u_15 and v_u_13.LuckyAllowed(p_u_11) then
						p_u_11:LuckyShop(function()
							-- upvalues: (ref) p_u_11, (ref) p_u_12
							p_u_11:MobileSummonPage(p_u_12)
						end)
					end
				end, v57, "MobileLucky")
				v58.TextSize = 18
				v54.lucky = v58
				v53 = v53 + 64
			end
			if v_u_32 == "limited" then
				local v59 = p_u_11.gui:GetAttribute("ThaiText") and "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\132\224\184\185\224\185\136\224\184\153\224\184\181\224\185\137 \224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\173\224\184\135\224\184\149\224\184\185\224\185\137\224\184\161\224\184\181\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140" or "Only this Mythic pair. Secret and Divine in both banners."
				local v60 = v17 - 48
				local v61 = v_u_5.gold
				v_u_2.Text(v16, v59, 5, v53, v60, 51, 17, v61).TextSize = 17
				v53 = v53 + 56
			end
			if v_u_1.LimitedOpen(v31) then
				local v62 = p_u_11.gui:GetAttribute("ThaiText")
				local v63 = v_u_33.whiteGhost and "\224\184\160\224\184\185\224\184\149\224\184\130\224\184\178\224\184\167" or (v_u_33.niflheim and "\224\184\153\224\184\180\224\184\159\224\184\165\224\185\140\224\185\128\224\184\174\224\184\161" or "\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
				local v64
				if v_u_32 == "limited" then
					v64 = v62 and v63 .. "  /  \224\185\132\224\184\155\224\184\149\224\184\185\224\185\137\224\184\152\224\184\163\224\184\163\224\184\161\224\184\148\224\184\178" or v_u_33.name .. "  /  SWITCH TO STANDARD"
				else
					v64 = v62 and "\224\184\149\224\184\185\224\185\137\224\184\152\224\184\163\224\184\163\224\184\161\224\184\148\224\184\178  /  \224\185\132\224\184\155\224\184\149\224\184\185\224\185\137\224\184\165\224\184\180\224\184\161\224\184\180\224\185\128\224\184\149\224\185\135\224\184\148" or "STANDARD  /  SWITCH TO LIMITED"
				end
				local v65 = v17 - 32
				local v66 = v_u_5.orange
				v_u_2.Button(v16, v64, 0, v53, v65, 56, function()
					-- upvalues: (copy) p_u_11, (copy) v_u_32, (copy) p_u_12
					p_u_11.summonBanner = v_u_32 == "limited" and "standard" or "limited"
					p_u_11:MobileSummonPage(p_u_12)
				end, v66, "MobileBannerSwitch").TextSize = 18
				v53 = v53 + 64
			end
			local v67
			if p_u_12 then
				local v68 = p_u_11.paidRandomAllowed == true
				local v69 = v17 - 48
				local v70 = v_u_5.muted
				v_u_2.Text(v16, v68 and "Paid x10 costs 800 Moon Gems. Paid and earned balances stay separate." or "Paid random summons are unavailable for this account. Earned summons and guaranteed items are available.", 5, v53, v69, 88, 18, v70).TextSize = 18
				v67 = v53 + 100
				local v71 = v18 - 64
				local v72 = v17 - 24
				local v73 = v68 and v_u_5.pink or v_u_5.line
				v_u_2.Button(v_u_15, v68 and "SUMMON x10 / 800 MOON GEMS" or "PAID RANDOM SUMMONS UNAVAILABLE", 12, v71, v72, 56, v68 and function()
					-- upvalues: (copy) v_u_39
					v_u_39({
						["paid"] = true,
						["count"] = 10
					})
				end or nil, v73, "MobilePaidPull").TextSize = 18
			else
				local v74 = (v17 - 40) / 3
				for v75, v_u_76 in ipairs({ 1, 10, 50 }) do
					local v77 = "x" .. v_u_76 .. " / " .. v_u_2.Number(v19.cost * v_u_76) .. " GEMS"
					local v78 = 12 + (v75 - 1) * (v74 + 8)
					local v79 = v18 - 64
					local v80 = v_u_5.purple
					local v81 = "MobilePull" .. v_u_76
					v_u_2.Button(v_u_15, v77, v78, v79, v74, 56, function()
						-- upvalues: (copy) v_u_39, (copy) v_u_76, (copy) p_u_11
						v_u_39({
							["count"] = v_u_76,
							["tier"] = p_u_11.summonTier
						})
					end, v80, v81).TextSize = 18
				end
				local v82 = v_u_1.SummonNow() >= v14.freeAt and "FREE DAILY x" .. v_u_1.FreeSummonCount or "FREE SUMMON / NOT READY"
				local v83 = v17 - 32
				local function v84()
					-- upvalues: (copy) v_u_39, (ref) v_u_1
					v_u_39({
						["count"] = nil,
						["tier"] = 1,
						["free"] = true,
						["count"] = v_u_1.FreeSummonCount
					})
				end
				local v85 = v_u_5.green
				local v86 = v_u_2.Button(v16, v82, 0, v53, v83, 56, v84, v85, "MobileFreeSummon")
				v86.TextSize = 18
				p_u_11.nativeBanner.free = v86
				v67 = v53 + 68
			end
			v16.CanvasSize = UDim2.fromOffset(0, v67 + 10)
			function p_u_11.nativeReflow()
				-- upvalues: (copy) p_u_11, (copy) p_u_12
				p_u_11:MobileSummonPage(p_u_12)
			end
		end
		function p6.Summon(p87) -- name: Summon
			-- upvalues: (copy) v_u_7
			if p87:UseCompactLayout() then
				return p87:MobileSummonPage(false)
			else
				return v_u_7(p87)
			end
		end
		function p6.PaidSummon(p88) -- name: PaidSummon
			-- upvalues: (copy) v_u_8
			if p88:UseCompactLayout() then
				return p88:MobileSummonPage(true)
			else
				return v_u_8(p88)
			end
		end
		function p6.SummonOdds(p_u_89, p90) -- name: SummonOdds
			-- upvalues: (copy) v_u_9, (ref) v_u_1, (ref) v_u_4, (ref) v_u_5, (ref) v_u_2, (ref) v_u_3
			if not p_u_89:UseCompactLayout() then
				return v_u_9(p_u_89, p90)
			end
			local v_u_91
			if p90 == true then
				v_u_91 = p_u_89.paidRandomAllowed == true
			else
				v_u_91 = false
			end
			local v92 = require(script.Parent.SummonMenus)
			local v93, v94, v95 = p_u_89:MobileModal("SUMMON / EVERY OUTCOME")
			local v96 = v_u_1.SummonNow()
			local v97 = v_u_4.active(p_u_89.p, v96)
			local v98 = v97 and (v95 - 32) * 0.42 or v95 - 24
			local v99 = v_u_5.blue
			v_u_2.Button(v93, "BACK TO SUMMON", 12, 102, v98, 56, function()
				-- upvalues: (copy) p_u_89, (ref) v_u_91
				p_u_89:MobileSummonPage(v_u_91)
			end, v99, "MobileOddsBack").TextSize = 18
			local v100
			if v97 then
				v100 = v_u_2.FitText(v93, v92.LuckyLabel(p_u_89, v96), 20 + (v95 - 32) * 0.42, 102, (v95 - 32) * 0.58, 56, 18, v_u_5.green, Enum.TextXAlignment.Center, 18, "MobileOddsLucky", true)
			else
				v100 = nil
			end
			local v101 = p_u_89.summonBanner or "standard"
			if v101 == "limited" and not v_u_1.LimitedOpen(v96) then
				v101 = "standard"
				p_u_89.summonBanner = v101
			end
			local v102 = v_u_91 and v_u_3.paidSummon or v_u_1.SummonTiers[p_u_89.summonTier or 1]
			local v103 = v_u_1.SummonOdds(v102, p_u_89.p.pity, v96, v101, p_u_89.p)
			v92.WatchOdds(p_u_89, v94, v101, v_u_1.SummonBannerInfo(v101, v96), v_u_91, v96, v100)
			local v104 = p_u_89.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\163\224\184\149\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\163\224\184\167\224\184\161\224\185\129\224\184\149\224\185\137\224\184\161\224\184\170\224\184\176\224\184\170\224\184\161 \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140\224\185\132\224\184\161\224\185\136\224\184\163\224\184\181\224\185\128\224\184\139\224\185\135\224\184\149\224\185\129\224\184\149\224\185\137\224\184\161" or "Next pull including pity. Secret and Divine keep pity."
			local v105 = v95 - 48
			local v106 = v_u_5.muted
			v_u_2.Text(v94, v104, 4, 0, v105, 70, 17, v106).TextSize = 17
			local v107 = {
				0,
				0,
				0,
				0,
				0,
				0
			}
			for v108, v109 in pairs(v103) do
				local v110 = v_u_1.Heroes[v108].r
				v107[v110] = v107[v110] + v109
			end
			local v111 = p_u_89.gui:GetAttribute("ThaiText") and "\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155 / \224\185\129\224\184\163\224\184\163\224\185\140 %s / \224\185\128\224\184\173\224\184\155\224\184\180\224\184\129 %s\n\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153 %s / \224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 %s\n\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 %s / \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 %s" or "NEXT PULL / RARE %s / EPIC %s\nLEGENDARY %s / MYTHIC %s\nSECRET %s / DIVINE %s"
			local v112 = string.format
			local v113 = v107[1]
			local v114 = string.format("%.6f", v113):gsub("0+$", ""):gsub("%.$", "") .. "%"
			local v115 = v107[2]
			local v116 = string.format("%.6f", v115):gsub("0+$", ""):gsub("%.$", "") .. "%"
			local v117 = v107[3]
			local v118 = string.format("%.6f", v117):gsub("0+$", ""):gsub("%.$", "") .. "%"
			local v119 = v107[4]
			local v120 = string.format("%.6f", v119):gsub("0+$", ""):gsub("%.$", "") .. "%"
			local v121 = v107[5]
			local v122 = string.format("%.6f", v121):gsub("0+$", ""):gsub("%.$", "") .. "%"
			local v123 = v107[6]
			local v124 = v112(v111, v114, v116, v118, v120, v122, string.format("%.6f", v123):gsub("0+$", ""):gsub("%.$", "") .. "%")
			local v125 = v95 - 48
			local v126 = v_u_5.muted
			v_u_2.Text(v94, v124, 5, 76, v125, 88, 17, v126).TextSize = 17
			local v127 = 0
			for _, v128 in ipairs(v_u_1.HeroOrder) do
				if (v103[v128] or 0) <= 0 then
					continue
				end
				local v129 = v127 * 74 + 172
				v127 = v127 + 1
				local v130 = v_u_2.Frame(v94, v_u_1.HiddenDivine(p_u_89.p, v128) and "MobileOutcome_Divine01" or "MobileOutcome_" .. v128, 0, v129, v95 - 32, 66, v_u_5.panel:Lerp(v_u_5.bg, 0.23))
				v_u_2.RollPreview(v130, v128, p_u_89.p, 3, 9, 48)
				local v131 = v_u_1.HiddenDivine(p_u_89.p, v128) and "DIVINE  /  ???" or v_u_1.Heroes[v128].name
				local v132 = v95 - 270
				local v133 = v_u_5.silver
				v_u_2.Text(v130, v131, 58, -1, v132, 50, 18, v133).TextSize = 18
				local v134 = string.format("%.6f%%", v103[v128])
				local v135 = v95 - 208
				local v136 = v_u_5.cyan
				local v137 = v_u_2.Text(v130, v134, v135, 8, 157, 30, 18, v136)
				v137.TextSize = 18
				v137.TextXAlignment = Enum.TextXAlignment.Right
			end
			v94.CanvasSize = UDim2.fromOffset(0, v127 * 74 + 172)
			function p_u_89.nativeReflow()
				-- upvalues: (copy) p_u_89, (ref) v_u_91
				p_u_89:SummonOdds(v_u_91)
			end
		end
		function p6.SummonResult(p_u_138, p_u_139) -- name: SummonResult
			-- upvalues: (copy) v_u_10, (ref) v_u_5, (ref) v_u_2, (ref) v_u_1
			if not p_u_138:UseCompactLayout() or p_u_138.p.onboarding and not p_u_138.p.onboarding.done then
				return v_u_10(p_u_138, p_u_139)
			end
			require(script.Parent.ImageStream).Summon(p_u_139, true)
			local v140, v141, v142 = p_u_138:MobileModal("SUMMON / RESULTS")
			local v143 = (v142 - 32) / 2
			local v144 = v_u_5.purple
			v_u_2.Button(v140, "SUMMON AGAIN", 12, 102, v143, 56, function()
				-- upvalues: (copy) p_u_138
				p_u_138:MobileSummonPage(p_u_138.lastMobilePaid == true)
			end, v144, "MobileSummonAgain").TextSize = 18
			local v145 = 20 + v143
			local v146 = v_u_5.cyan
			v_u_2.Button(v140, "HUNTERS", v145, 102, v143, 56, function()
				-- upvalues: (copy) p_u_138
				p_u_138:Heroes()
			end, v146, "MobileSummonHunters").TextSize = 18
			local v147 = (v142 - 44) / 2
			local v148 = 1
			for v149, v150 in ipairs(p_u_139) do
				local v151 = v_u_1.Heroes[v150.key]
				local v152 = v151.r
				v148 = math.max(v148, v152)
				local v153 = v_u_2.Panel
				local v154 = "MobileReveal" .. v149
				local v155 = (v149 - 1) % 2 * (v147 + 12)
				local v156 = (v149 - 1) / 2
				local v157 = v153(v141, v154, v155, math.floor(v156) * 150, v147, 140, Color3.fromHex(v_u_1.Rarity[v151.r].color))
				v_u_2.Portrait(v157, v150.key, 1, 4, 88, false)
				local v158 = v151.name
				local v159 = v147 - 121
				local v160 = v_u_5.silver
				v_u_2.Text(v157, v158, 97, 1, v159, 56, 18, v160).TextSize = 18
				local v161 = v_u_1.Rarity[v151.r].name
				local v162 = v147 - 121
				local v163 = v_u_5.gold
				v_u_2.Text(v157, v161, 97, 60, v162, 26, 16, v163).TextSize = 16
				local v164 = v150.new and "NEW HUNTER" or (v150.sealed and "SEALED / BAG" or (v150.refund or "MATCHING COPY"))
				local v165 = v147 - 26
				local v166 = v_u_5.cyan
				v_u_2.Text(v157, v164, 7, 100, v165, 26, 17, v166).TextSize = 17
			end
			local v167 = UDim2.fromOffset
			local v168 = #p_u_139 / 2
			v141.CanvasSize = v167(0, math.ceil(v168) * 150)
			p_u_138.audio:Play(({
				"reveal_rare",
				"reveal_epic",
				"reveal_legend",
				"reveal_mythic",
				"reveal_mythic",
				"reveal_mythic"
			})[v148])
			function p_u_138.nativeReflow()
				-- upvalues: (copy) p_u_138, (copy) p_u_139
				p_u_138:SummonResult(p_u_139)
			end
		end
		local v_u_169 = p6.HUD
		function p6.HUD(p170) -- name: HUD
			-- upvalues: (copy) v_u_169, (ref) v_u_1, (ref) v_u_4, (ref) v_u_2
			v_u_169(p170)
			local v171 = p170.nativeBanner
			if v171 and (v171.root == p170.overlay and v171.art.Parent) then
				local v172 = v_u_1.SummonNow()
				local v173 = require(script.Parent.SummonMenus)
				if v171.endsAt <= v172 or v171.limitedVisible ~= v_u_1.LimitedOpen(v172) or (v171.paidAllowed ~= (p170.paidRandomAllowed == true) or (v171.boosted ~= v_u_4.active(p170.p, v172) or (v171.luckyAllowed ~= v173.LuckyAllowed(p170) or v171.checking ~= v173.Checking(p170, v172)))) then
					p170:MobileSummonPage(v171.paid)
					return
				end
				if v171.lucky and v171.boosted then
					v171.lucky.Text = v173.LuckyLabel(p170, v172)
				end
				if p170.summonBanner == "limited" then
					if not v_u_1.LimitedOpen(v172) then
						p170:MobileSummonPage(v171.paid)
						return
					end
					local v174 = v_u_1.SummonBannerInfo("limited", v172)
					local v175 = require(script.Parent.UD1Locale)
					local v176 = p170.gui:GetAttribute("ThaiText")
					v171.name.Text = v176 and v174.whiteGhost and "\224\184\158\224\184\177\224\184\132\224\184\136\224\184\135\224\184\129\224\184\173\224\184\153 + \224\184\132\224\184\180\224\184\161\224\184\136\224\184\184\224\184\153\224\184\129\224\184\185" or v175.word(p170, v_u_1.Heroes[v174.featured[1]].name) .. " + " .. v175.word(p170, v_u_1.Heroes[v174.featured[2]].name)
					local v177 = v174.endsAt - v172
					local v178 = math.max(0, v177)
					local v179, v180, v181, v182, v183
					if v178 >= 86400 then
						local v184 = string.format
						local v185 = v178 / 86400
						local v186 = math.floor(v185)
						local v187 = v178 / 3600
						v179 = v184(v176 and "%d \224\184\167\224\184\177\224\184\153 %02d \224\184\138\224\184\161." or "%dd %02dh", v186, math.floor(v187) % 24)
						if v179 then
							v171.heading.Text = (v176 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "ENDS IN ") .. v179
						else
							v180 = string.format
							v181 = v178 / 3600
							v182 = math.floor(v181)
							v183 = v178 / 60
							v179 = v180("%02d:%02d:%02d", v182, math.floor(v183) % 60, v178 % 60)
							v171.heading.Text = (v176 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "ENDS IN ") .. v179
						end
					else
						v180 = string.format
						v181 = v178 / 3600
						v182 = math.floor(v181)
						v183 = v178 / 60
						v179 = v180("%02d:%02d:%02d", v182, math.floor(v183) % 60, v178 % 60)
						v171.heading.Text = (v176 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "ENDS IN ") .. v179
						return
					end
				else
					local v188 = v_u_1.CurrentFeatured(v172)
					if v171.key ~= v188 then
						v171.key = v188
						v_u_2.UpdatePortrait(v171.art, v188, false)
						v171.name.Text = v_u_1.Heroes[v188].name
					end
					local v189 = v_u_1.SummonBannerInfo("standard", v172).endsAt - v172
					local v190 = v171.heading
					local v191 = string.format
					local v192 = v189 / 60
					v190.Text = v191("ROTATES IN %02d:%02d", math.floor(v192), v189 % 60)
					return
				end
			else
				return
			end
		end
	end
}
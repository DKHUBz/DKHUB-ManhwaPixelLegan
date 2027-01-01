-- Path : ReplicatedStorage.ManhwaPixel.LuckyShop
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.CommerceCatalog)
local v_u_5 = require(script.Parent.LuckySummon)
local v_u_6 = require(script.Parent.CommerceRules)
local v_u_7 = game:GetService("MarketplaceService")
local v_u_8 = v_u_4.lucky
local v_u_9 = v_u_6.Find(v_u_4.gifts, "gp_lucky")
local v_u_10 = v_u_2.C
local v_u_11 = Enum.TextXAlignment.Center
local v_u_12 = Enum.TextXAlignment.Left
local v_u_13 = v_u_3.Text
local v_u_14 = v_u_3.Button
local v_u_19 = {
	["GiftAllowed"] = function(p15, p16) -- name: GiftAllowed
		if p15.previewState then
			return true
		end
		local v17
		if p15.paidRandomAllowed == true then
			local v18 = p15.p.entitlements
			if v18 then
				v18 = p15.p.entitlements.dropBlocked
			end
			v17 = not v18
		else
			v17 = false
		end
		if v17 then
			v17 = p16 or p15.luckyGiftAllowed == true
		end
		return v17
	end
}
local function v_u_33(p20, p21) -- name: price
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_7
	local v22 = p21 or v_u_8
	if p20.previewState then
		return v22.robux
	end
	local v23
	if p20.paidRandomAllowed == true then
		local v24 = p20.p.entitlements
		if v24 then
			v24 = p20.p.entitlements.dropBlocked
		end
		v23 = not v24
	else
		v23 = false
	end
	if v23 and v_u_4.salesEnabled then
		local v25 = v22.id
		if type(v25) == "number" and v22.id > 0 then
			local v26 = v_u_7.GetProductInfoAsync
			local v27 = v_u_7
			local v28 = v22.id
			local v29 = Enum.InfoType.Product
			local v30, v31 = pcall(v26, v27, v28, v29)
			if v30 and (v31 and v31.IsForSale == true) then
				local v32 = v31.PriceInRobux
				if type(v32) == "number" and v31.PriceInRobux > 0 then
					return v31.PriceInRobux
				end
			end
			return
		end
	end
end
local function v_u_45(p_u_34, p35, p36) -- name: giftButton
	-- upvalues: (copy) v_u_9, (copy) v_u_19, (copy) v_u_6, (copy) v_u_14, (copy) v_u_10, (copy) v_u_2, (copy) v_u_33
	if v_u_9 then
		local v37 = p_u_34.gui:GetAttribute("ThaiText")
		local v_u_38 = v37 and "\224\184\170\224\185\136\224\184\135\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141" or "GIFT"
		local v_u_39 = v_u_14(p35, p36 and "GiftLucky" or "GiftPass_lucky", v_u_38, p36 and 618 or 244, p36 and 550 or 140, p36 and 268 or 150, p36 and 56 or 54, function() -- name: open
			-- upvalues: (ref) v_u_19, (copy) p_u_34, (ref) v_u_6, (ref) v_u_9
			if v_u_19.GiftAllowed(p_u_34, #v_u_6.Vouchers(p_u_34.p, v_u_9.key) > 0) then
				p_u_34:Gift(v_u_9.key)
			end
		end, v_u_10.pink, 18)
		local v40 = #v_u_6.Vouchers(p_u_34.p, v_u_9.key)
		if v_u_19.GiftAllowed(p_u_34, v40 > 0) then
			if v40 > 0 then
				v_u_39.Text = v_u_38 .. " \195\151" .. v40
			elseif p36 then
				task.spawn(function()
					-- upvalues: (ref) v_u_33, (copy) p_u_34, (ref) v_u_9, (copy) v_u_39, (copy) v_u_38
					local v41 = v_u_33(p_u_34, v_u_9)
					local v42 = p_u_34
					local v43 = v_u_39
					local v44 = v42.overlay
					if v44 then
						v44 = v43:IsDescendantOf(v42.overlay)
					end
					if v44 and v41 then
						v_u_39.Text = v_u_38 .. "  /  R$ " .. v41
					end
				end)
			end
		else
			v_u_39.Text = v37 and "\224\184\170\224\185\136\224\184\135\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "GIFT UNAVAILABLE"
			v_u_39.Interactable = false
			v_u_2.PaintButton(v_u_39, v_u_10.line)
			return
		end
	else
		return
	end
end
function v_u_19.Card(p_u_46, p47) -- name: Card
	-- upvalues: (copy) v_u_2, (copy) v_u_8, (copy) v_u_13, (copy) v_u_10, (copy) v_u_12, (copy) v_u_11, (copy) v_u_14, (copy) v_u_45, (copy) v_u_33, (copy) v_u_5, (copy) v_u_1
	local v_u_48 = p_u_46.gui:GetAttribute("ThaiText")
	local v49 = v_u_2.Icon(p47, "rbxassetid://" .. v_u_8.icon, 0, 12, 18, 106)
	v49.Name = "LuckyIcon"
	v49.ImageRectOffset = Vector2.zero
	v49.ImageRectSize = Vector2.zero
	v_u_13(p47, "PassName", "Lucky \195\1512", 126, 8, 154, 40, 25, v_u_10.green, v_u_12)
	v_u_13(p47, "LuckyHours", "+" .. v_u_8.hours .. (v_u_48 and " \224\184\138\224\184\161." or " h"), 284, 8, 110, 40, 21, v_u_10.gold, v_u_11)
	v_u_13(p47, "PassDescription", v_u_48 and "\224\184\170\224\184\184\224\185\136\224\184\161\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\184\130\224\184\182\224\185\137\224\184\153\224\185\132\224\184\155\n\224\184\149\224\184\185\224\185\137\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\165\224\184\176\224\184\165\224\184\180\224\184\161\224\184\180\224\185\128\224\184\149\224\185\135\224\184\148" or "Mythic and higher odds\nStandard + Limited", 126, 48, 268, 52, 18, v_u_10.silver, v_u_12)
	local v_u_50 = v_u_13(p47, "LuckyRemaining", "", 126, 101, 268, 32, 17, v_u_10.gold, v_u_12)
	local v_u_51 = v_u_48 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149" or "RATES"
	local v_u_52 = v_u_14(p47, "OpenLucky", v_u_51, 14, 140, 218, 54, function()
		-- upvalues: (copy) p_u_46
		p_u_46:LuckyShop()
	end, v_u_10.green, 18)
	v_u_45(p_u_46, p47, false)
	task.spawn(function()
		-- upvalues: (ref) v_u_33, (copy) p_u_46, (copy) v_u_52, (copy) v_u_51
		local v53 = v_u_33(p_u_46)
		if v53 then
			local v54 = p_u_46
			local v55 = v_u_52
			local v56 = v54.overlay
			if v56 then
				v56 = v55:IsDescendantOf(v54.overlay)
			end
			if v56 then
				v_u_52.Text = v_u_51 .. "    /    R$ " .. v53
			end
		end
	end)
	task.spawn(function()
		-- upvalues: (copy) p_u_46, (copy) v_u_50, (ref) v_u_5, (ref) v_u_1, (copy) v_u_48
		while true do
			local v57, v58, v59, v60
			while true do
				local v61 = p_u_46
				local v62 = v_u_50
				local v63 = v61.overlay
				if v63 then
					v63 = v62:IsDescendantOf(v61.overlay)
				end
				if not v63 then
					return
				end
				local v64 = v_u_5.remaining(p_u_46.p, v_u_1.SummonNow())
				local v65 = v_u_50
				if v64 <= 0 then
					break
				end
				local v66 = v_u_48 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "LEFT  "
				local v67 = v_u_48
				local v68 = v_u_5.format(v64)
				if v67 then
					v68 = v68:gsub("d ", " \224\184\167\224\184\177\224\184\153 ") or v68
				end
				v57 = v66 .. v68
				if v57 then
					v65.Text = v57
					task.wait(1)
				else
					if p_u_46.previewState then
						v57 = v_u_48 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\139\224\185\137\224\184\179\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178" or "BUY AGAIN TO EXTEND"
						goto l9
					end
					v58 = p_u_46
					if v58.paidRandomAllowed == true then
						v59 = v58.p.entitlements
						if v59 then
							v59 = v58.p.entitlements.dropBlocked
						end
						v60 = not v59
					else
						v60 = false
					end
					if v60 then
						v57 = v_u_48 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\139\224\185\137\224\184\179\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178" or "BUY AGAIN TO EXTEND"
						goto l9
					end
					::l20::
					v57 = v_u_48 and "\224\185\132\224\184\161\224\185\136\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161\224\185\131\224\184\138\224\185\137\224\184\135\224\184\178\224\184\153" or "UNAVAILABLE"
					v65.Text = v57
					task.wait(1)
				end
			end
			if p_u_46.previewState then
				v57 = v_u_48 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\139\224\185\137\224\184\179\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178" or "BUY AGAIN TO EXTEND"
			else
				v58 = p_u_46
				if v58.paidRandomAllowed == true then
					v59 = v58.p.entitlements
					if v59 then
						v59 = v58.p.entitlements.dropBlocked
					end
					v60 = not v59
				else
					v60 = false
				end
				if not v60 then
					goto l20
				end
				v57 = v_u_48 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\139\224\185\137\224\184\179\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178" or "BUY AGAIN TO EXTEND"
			end
			::l9::
			v65.Text = v57
			task.wait(1)
		end
	end)
end
local function v_u_112(p_u_69, p_u_70, p_u_71, p_u_72) -- name: purchase
	-- upvalues: (copy) v_u_4, (copy) v_u_8, (copy) v_u_33, (copy) v_u_7
	if p_u_69.previewState then
		p_u_69.gui:SetAttribute("QA_PurchaseBlocked", true)
	elseif p_u_71 and not (p_u_69.luckyCheckout or p_u_69.busy) then
		local v73
		if p_u_69.paidRandomAllowed == true then
			local v74 = p_u_69.p.entitlements
			if v74 then
				v74 = p_u_69.p.entitlements.dropBlocked
			end
			v73 = not v74
		else
			v73 = false
		end
		if v73 then
			if v_u_4.salesEnabled == true then
				local v75 = v_u_8.id
				if type(v75) == "number" then
					v73 = v_u_8.id > 0
				else
					v73 = false
				end
			else
				v73 = false
			end
		end
		if v73 then
			local v76 = p_u_69.overlay
			if v76 then
				v76 = p_u_70:IsDescendantOf(p_u_69.overlay)
			end
			if v76 then
				local v_u_77 = p_u_69.gui:GetAttribute("ThaiText")
				local v_u_78 = v_u_77 and "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178\224\184\139\224\184\183\224\185\137\224\184\173\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137 \224\185\130\224\184\155\224\184\163\224\184\148\224\184\165\224\184\173\224\184\135\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "Could not open checkout. Please try again."
				local v_u_79 = {}
				p_u_69.luckyCheckout = v_u_79
				p_u_72(p_u_71)
				local v_u_80 = nil
				local function v_u_81() -- name: release
					-- upvalues: (ref) v_u_80, (copy) p_u_69, (copy) v_u_79
					if v_u_80 then
						v_u_80:Disconnect()
						v_u_80 = nil
					end
					if p_u_69.luckyCheckout == v_u_79 then
						p_u_69.luckyCheckout = nil
					end
				end
				p_u_69:Request("LuckyPurchase", {}, function(p82)
					-- upvalues: (ref) v_u_80, (copy) p_u_69, (copy) v_u_79, (ref) v_u_8, (copy) v_u_78, (ref) v_u_4, (copy) p_u_70, (ref) v_u_33, (copy) p_u_71, (copy) p_u_72, (copy) v_u_77, (ref) v_u_7, (copy) v_u_81
					local v_u_83
					if type(p82) == "table" then
						v_u_83 = p82.token
					else
						v_u_83 = false
					end
					if v_u_83 and p82.product == v_u_8.id then
						local v84 = p_u_69.luckyCheckout == v_u_79 and not p_u_69.previewState
						if v84 then
							local v85 = p_u_69
							if v85.paidRandomAllowed == true then
								local v86 = v85.p.entitlements
								if v86 then
									v86 = v85.p.entitlements.dropBlocked
								end
								v84 = not v86
							else
								v84 = false
							end
							if v84 then
								if v_u_4.salesEnabled == true then
									local v87 = v_u_8.id
									if type(v87) == "number" then
										v84 = v_u_8.id > 0
									else
										v84 = false
									end
								else
									v84 = false
								end
							end
							if v84 then
								local v88 = p_u_69
								local v89 = p_u_70
								v84 = v88.overlay
								if v84 then
									v84 = v89:IsDescendantOf(v88.overlay)
								end
							end
						end
						if v84 then
							local v90 = v_u_33(p_u_69)
							local v91 = p_u_69.luckyCheckout == v_u_79 and not p_u_69.previewState
							if v91 then
								local v92 = p_u_69
								if v92.paidRandomAllowed == true then
									local v93 = v92.p.entitlements
									if v93 then
										v93 = v92.p.entitlements.dropBlocked
									end
									v91 = not v93
								else
									v91 = false
								end
								if v91 then
									if v_u_4.salesEnabled == true then
										local v94 = v_u_8.id
										if type(v94) == "number" then
											v91 = v_u_8.id > 0
										else
											v91 = false
										end
									else
										v91 = false
									end
								end
								if v91 then
									local v95 = p_u_69
									local v96 = p_u_70
									v91 = v95.overlay
									if v91 then
										v91 = v96:IsDescendantOf(v95.overlay)
									end
								end
							end
							if v91 then
								if v90 == p_u_71 then
									local v_u_97 = game.Players.LocalPlayer
									local v_u_98 = p_u_69.p.luckyUntil or 0
									v_u_80 = v_u_7.PromptProductPurchaseFinished:Connect(function(p99, p100, p101)
										-- upvalues: (copy) v_u_97, (ref) v_u_8, (ref) v_u_80, (ref) p_u_69, (ref) v_u_79, (copy) v_u_83, (copy) v_u_98
										if p99 == v_u_97.UserId and p100 == v_u_8.id then
											if p101 then
												v_u_80:Disconnect()
												v_u_80 = nil
												v_u_79.accepted = true
												while p_u_69.luckyCheckout == v_u_79 and (p_u_69.p.luckyUntil or 0) <= v_u_98 do
													task.wait(0.25)
												end
												if v_u_80 then
													v_u_80:Disconnect()
													v_u_80 = nil
												end
												if p_u_69.luckyCheckout == v_u_79 then
													p_u_69.luckyCheckout = nil
												end
											else
												if v_u_80 then
													v_u_80:Disconnect()
													v_u_80 = nil
												end
												if p_u_69.luckyCheckout == v_u_79 then
													p_u_69.luckyCheckout = nil
												end
												if v_u_83 then
													task.spawn(function()
														-- upvalues: (ref) p_u_69, (ref) v_u_83
														while p_u_69.busy do
															task.wait(0.1)
														end
														local v102 = {
															["token"] = v_u_83
														}
														p_u_69:Request("LuckyCancel", v102)
													end)
												end
											end
										else
											return
										end
									end)
									task.delay(180, v_u_81)
									local v103 = v_u_7.PromptProductPurchase
									local v104 = v_u_7
									local v105 = v_u_8.id
									if not pcall(v103, v104, v_u_97, v105) then
										if v_u_80 then
											v_u_80:Disconnect()
											v_u_80 = nil
										end
										if p_u_69.luckyCheckout == v_u_79 then
											p_u_69.luckyCheckout = nil
										end
										if v_u_83 then
											task.spawn(function()
												-- upvalues: (ref) p_u_69, (copy) v_u_83
												while p_u_69.busy do
													task.wait(0.1)
												end
												local v106 = {
													["token"] = v_u_83
												}
												p_u_69:Request("LuckyCancel", v106)
											end)
										end
										p_u_69:Toast(v_u_78, true)
									end
								else
									if v_u_80 then
										v_u_80:Disconnect()
										v_u_80 = nil
									end
									if p_u_69.luckyCheckout == v_u_79 then
										p_u_69.luckyCheckout = nil
									end
									if v_u_83 then
										task.spawn(function()
											-- upvalues: (ref) p_u_69, (copy) v_u_83
											while p_u_69.busy do
												task.wait(0.1)
											end
											local v107 = {
												["token"] = v_u_83
											}
											p_u_69:Request("LuckyCancel", v107)
										end)
									end
									p_u_72(v90)
									p_u_69:Toast(v_u_77 and "\224\185\130\224\184\155\224\184\163\224\184\148\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "Please check the updated price.", true)
								end
							else
								if v_u_80 then
									v_u_80:Disconnect()
									v_u_80 = nil
								end
								if p_u_69.luckyCheckout == v_u_79 then
									p_u_69.luckyCheckout = nil
								end
								if v_u_83 then
									task.spawn(function()
										-- upvalues: (ref) p_u_69, (copy) v_u_83
										while p_u_69.busy do
											task.wait(0.1)
										end
										local v108 = {
											["token"] = v_u_83
										}
										p_u_69:Request("LuckyCancel", v108)
									end)
								end
								return
							end
						else
							if v_u_80 then
								v_u_80:Disconnect()
								v_u_80 = nil
							end
							if p_u_69.luckyCheckout == v_u_79 then
								p_u_69.luckyCheckout = nil
							end
							if v_u_83 then
								task.spawn(function()
									-- upvalues: (ref) p_u_69, (copy) v_u_83
									while p_u_69.busy do
										task.wait(0.1)
									end
									local v109 = {
										["token"] = v_u_83
									}
									p_u_69:Request("LuckyCancel", v109)
								end)
							end
							return
						end
					else
						if v_u_80 then
							v_u_80:Disconnect()
							v_u_80 = nil
						end
						if p_u_69.luckyCheckout == v_u_79 then
							p_u_69.luckyCheckout = nil
						end
						if v_u_83 then
							task.spawn(function()
								-- upvalues: (ref) p_u_69, (copy) v_u_83
								while p_u_69.busy do
									task.wait(0.1)
								end
								local v110 = {
									["token"] = v_u_83
								}
								p_u_69:Request("LuckyCancel", v110)
							end)
						end
						p_u_69:Toast(v_u_78, true)
						return
					end
				end, function(p111)
					-- upvalues: (ref) v_u_80, (copy) p_u_69, (copy) v_u_79, (copy) v_u_78
					if v_u_80 then
						v_u_80:Disconnect()
						v_u_80 = nil
					end
					if p_u_69.luckyCheckout == v_u_79 then
						p_u_69.luckyCheckout = nil
					end
					p_u_69:Toast(p111 or v_u_78, true)
				end)
				return
			end
		end
	end
end
local function v_u_120(p113, p114, p115) -- name: rankOdds
	-- upvalues: (copy) v_u_1
	local v116 = {
		0,
		0,
		0,
		0,
		0,
		0
	}
	for v117, v118 in pairs(v_u_1.SummonOdds(p113, p114, p115, "standard")) do
		local v119 = v_u_1.Heroes[v117].r
		v116[v119] = v116[v119] + v118
	end
	return v116
end
function v_u_19.Open(p_u_121, p122, p_u_123) -- name: Open
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_8, (copy) v_u_9, (copy) v_u_2, (copy) v_u_13, (copy) v_u_10, (copy) v_u_12, (copy) v_u_11, (copy) v_u_1, (copy) v_u_4, (copy) v_u_120, (copy) v_u_5, (copy) v_u_14, (copy) v_u_45, (copy) v_u_112, (copy) v_u_33
	local v_u_124 = p_u_121.gui:GetAttribute("ThaiText")
	local v125 = v_u_3.Page(p_u_121, p_u_123 and (v_u_124 and "\224\185\128\224\184\163\224\184\149\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 Lucky \195\1512" or "LUCKY \195\1512 GIFT ODDS") or "Lucky \195\1512", 910, 628, p122)
	p_u_121.modalPage = p_u_123 and "lucky_gift_odds" or "lucky_shop"
	local v_u_126 = "+" .. (p_u_123 and v_u_6.LuckyGiftHours(p_u_121.p) or v_u_8.hours) .. (v_u_124 and " \224\184\138\224\184\161." or " h")
	local v127
	if p_u_123 then
		v127 = v_u_9
	else
		v127 = p_u_123
	end
	local v128 = v_u_2.Icon(v125, "rbxassetid://" .. (v127 or v_u_8).icon, 0, 24, 48, 98)
	v128.Name = v127 and "LuckyGiftIcon" or "LuckyIcon"
	v128.ImageRectOffset = Vector2.zero
	v128.ImageRectSize = Vector2.zero
	v_u_13(v125, "LuckyScope", v_u_124 and "\224\184\170\224\184\184\224\185\136\224\184\161\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140 \226\128\162 \224\184\149\224\184\185\224\185\137\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\165\224\184\176\224\184\165\224\184\180\224\184\161\224\184\180\224\185\128\224\184\149\224\185\135\224\184\148" or "STANDARD + LIMITED SUMMONS", 136, 45, 451, 34, 22, v_u_10.green, v_u_12)
	v_u_13(v125, "LuckyRanks", v_u_124 and "\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\185\132\224\184\148\224\185\137\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 \224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 \195\1512" or "\195\1512 Mythic, Secret and Divine odds", 136, 80, 451, 31, 19, v_u_10.silver, v_u_12)
	v_u_13(v125, "LuckyStacking", v_u_126 .. (v_u_124 and " \224\184\151\224\184\184\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\185\132\224\184\148\224\185\137\224\185\132\224\184\161\224\185\136\224\184\136\224\184\179\224\184\129\224\184\177\224\184\148 \224\184\149\224\184\177\224\184\167\224\184\132\224\184\185\224\184\147\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \195\1512" or " each time. Unlimited extensions. Max \195\1512."), 136, 111, 451, 32, 17, v_u_10.gold, v_u_12)
	local v129 = v_u_3.Panel(v125, "LuckyTimer", 598, 47, 288, 101, v_u_10.green)
	v129.Parent.BackgroundColor3 = v_u_10.green:Lerp(v_u_10.bg, 0.87)
	local v_u_130 = not p_u_123
	if v_u_130 then
		v_u_130 = v_u_13(v129, "LuckyRemaining", "", 10, 9, 268, 43, 25, v_u_10.silver, v_u_11)
	end
	v_u_13(v129, "LuckyOffline", v_u_124 and "\224\185\128\224\184\167\224\184\165\224\184\178\224\184\153\224\184\177\224\184\154\224\184\149\224\185\136\224\184\173\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140" or "Time runs while offline", 10, 53, 268, 37, 17, v_u_10.gold, v_u_11)
	local v_u_131 = p_u_121.summonPaid and 4 or (p_u_121.summonTier or 1)
	local v_u_132 = v_u_13(v125, "LuckyNext", "", 28, 208, 331, 36, 18, v_u_10.gold, v_u_12)
	local v_u_133 = v_u_13(v125, "LuckyBase", "", 360, 208, 248, 36, 19, v_u_10.silver, v_u_11)
	local v_u_134 = v_u_13(v125, "LuckyBoosted", "", 618, 208, 268, 36, 19, v_u_10.green, v_u_11)
	local v135 = v_u_124 and {
		"\224\185\129\224\184\163\224\184\163\224\185\140",
		"\224\185\128\224\184\173\224\184\155\224\184\180\224\184\129",
		"\224\185\128\224\184\165\224\185\128\224\184\136\224\184\153\224\184\148\224\184\178\224\184\163\224\184\181",
		"\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129",
		"\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149",
		"\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140"
	} or v_u_124
	local v_u_136 = {}
	local v137 = v_u_124 and {
		"\224\184\155\224\184\129\224\184\149\224\184\180 + \224\184\159\224\184\163\224\184\181\224\184\163\224\184\178\224\184\162\224\184\167\224\184\177\224\184\153",
		"\224\184\151\224\184\173\224\184\135",
		"\224\185\128\224\184\158\224\184\138\224\184\163",
		"\224\185\128\224\184\158\224\184\138\224\184\163\224\185\128\224\184\149\224\184\180\224\184\161\224\185\128\224\184\135\224\184\180\224\184\153"
	} or {
		"NORMAL + DAILY",
		"GOLD",
		"DIAMOND",
		"MOON GEMS"
	}
	local v_u_138 = {}
	for v139 = 1, 6 do
		local v140 = v_u_2.Frame(v125, "LuckyRank_" .. v139, 24, (v139 - 1) * 38 + 246, 862, 35, v_u_10.bg)
		v140.BackgroundTransparency = 0.25
		local v141 = Color3.fromHex(v_u_1.Rarity[v139].color)
		v_u_2.Frame(v140, "RankColor", 0, 0, 6, 35, v141)
		v_u_13(v140, "Rank", v135 and v135[v139] or v_u_1.Rarity[v139].name, 19, 0, 304, 35, 18, v141, v_u_12)
		local v142 = v_u_13(v140, "Rate1", "", 336, 0, 248, 35, 19, v_u_10.silver, v_u_11)
		local v143 = v_u_13(v140, "Rate2", "", 594, 0, 268, 35, 19, v139 >= 4 and v_u_10.green or v_u_10.silver, v_u_11)
		v143.BackgroundColor3 = v_u_10.green
		v143.BackgroundTransparency = 0.9
		v_u_136[v139] = { v142, v143 }
	end
	local v_u_144 = v_u_13(v125, "LuckyPity", "", 26, 474, 858, 33, 17, v_u_10.gold, v_u_11)
	v_u_13(v125, "LuckyRounding", v_u_124 and "\224\185\128\224\184\163\224\184\149\224\184\155\224\184\177\224\184\148\224\185\128\224\184\168\224\184\169\224\184\170\224\184\179\224\184\171\224\184\163\224\184\177\224\184\154\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155 \224\184\132\224\184\179\224\184\153\224\184\167\224\184\147\224\185\131\224\184\171\224\184\161\224\185\136\224\184\151\224\184\184\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\185\129\224\184\149\224\185\137\224\184\161\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181\224\184\170\224\184\176\224\184\170\224\184\161\224\184\149\224\184\178\224\184\161\224\185\128\224\184\148\224\184\180\224\184\161" or "Rounded odds for the next pull. Rates update after each pull. Pity rules stay the same.", 26, 507, 858, 32, 16, v_u_10.muted, v_u_11)
	local v_u_145 = 0
	local v_u_146 = false
	local function v_u_166(p147) -- name: compare
		-- upvalues: (ref) v_u_131, (ref) v_u_145, (copy) p_u_123, (ref) v_u_146, (copy) p_u_121, (ref) v_u_4, (ref) v_u_1, (ref) v_u_120, (ref) v_u_5, (copy) v_u_138, (ref) v_u_2, (ref) v_u_10, (copy) v_u_136, (copy) v_u_132, (copy) v_u_124, (copy) v_u_144
		v_u_131 = p147
		local v148
		if p_u_123 then
			v148 = v_u_146 and 5000 or 0
		else
			v148 = p_u_121.p.pity or 0
		end
		v_u_145 = v148
		local v149 = p147 == 4 and v_u_4.paidSummon or v_u_1.SummonTiers[p147]
		local v150 = v_u_1.SummonNow()
		local v151 = v_u_120(v149, v_u_145, v150)
		local v152 = v_u_120(v_u_5.boost(v149), v_u_145, v150)
		for v153, v154 in ipairs(v_u_138) do
			v_u_2.PaintButton(v154, v153 == p147 and v_u_10.gold or v_u_10.blue)
		end
		for v155, v156 in ipairs(v_u_136) do
			local v157 = v156[1]
			local v158 = v151[v155]
			v157.Text = string.format("%.6f", v158):gsub("0+$", ""):gsub("%.$", "") .. "%"
			local v159 = v156[2]
			local v160 = v152[v155]
			v159.Text = string.format("%.6f", v160):gsub("0+$", ""):gsub("%.$", "") .. "%"
		end
		local v161 = v_u_132
		local v162
		if p_u_123 then
			if v_u_146 then
				v162 = v_u_124 and "\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\150\224\184\182\224\184\135\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181" or "GUARANTEED PULL"
			else
				v162 = v_u_124 and "\224\184\129\224\185\136\224\184\173\224\184\153\224\184\150\224\184\182\224\184\135\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181" or "REGULAR PULL"
			end
		else
			local v163 = v_u_145
			v162 = (v_u_124 and "\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181 " or "PITY  ") .. v_u_2.Integer((math.min(5000, v163))) .. " / 5,000   (+" .. v149.pity .. ")"
		end
		v161.Text = v162
		local v164 = v_u_144
		local v165
		if v_u_145 + v149.pity >= 5000 then
			v165 = v_u_124 and "\224\184\150\224\184\182\224\184\135\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167 \224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149\224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 \195\1512 \224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\185\128\224\184\155\224\185\135\224\184\153\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129" or "Pity pull \226\128\162 Secret and Divine odds double. Every other outcome is Mythic."
		else
			v165 = v_u_124 and "\224\185\128\224\184\163\224\184\149\224\185\129\224\184\163\224\184\163\224\185\140\224\184\165\224\184\148\224\184\165\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\170\224\184\178\224\184\161\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\150\224\184\182\224\184\135\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181\224\184\136\224\184\176\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149\224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140" or "Rare odds decrease. At pity, only Secret and Divine odds double."
		end
		v164.Text = v165
	end
	local v_u_167 = v_u_145
	local v_u_168 = v_u_146
	for v_u_169, v170 in ipairs(v137) do
		v_u_138[v_u_169] = v_u_14(v125, "LuckyTier_" .. v_u_169, v170, 24 + (v_u_169 - 1) * 218, 157, 208, 46, function()
			-- upvalues: (copy) v_u_166, (copy) v_u_169
			v_u_166(v_u_169)
		end, v_u_10.blue, 17)
	end
	v_u_166(v_u_131)
	if p_u_123 then
		v_u_133.Text = v_u_124 and "\195\1511 \224\184\155\224\184\129\224\184\149\224\184\180" or "\195\1511 BASE"
		v_u_134.Text = "Lucky \195\1512"
		local v_u_171 = nil
		local v172 = v_u_14
		local v173 = "LuckyGiftPity"
		local v174
		if v_u_168 then
			v174 = v_u_124 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149\224\184\129\224\185\136\224\184\173\224\184\153\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181" or "SHOW REGULAR ODDS"
		else
			v174 = v_u_124 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\150\224\184\182\224\184\135\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181" or "SHOW PITY ODDS"
		end
		local _ = v172(v129, v173, v174, 10, 9, 268, 43, function()
			-- upvalues: (ref) v_u_168, (ref) v_u_171, (copy) v_u_124, (copy) v_u_166, (ref) v_u_131
			v_u_168 = not v_u_168
			local v175 = v_u_171
			local v176
			if v_u_168 then
				v176 = v_u_124 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149\224\184\129\224\185\136\224\184\173\224\184\153\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181" or "SHOW REGULAR ODDS"
			else
				v176 = v_u_124 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\150\224\184\182\224\184\135\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181" or "SHOW PITY ODDS"
			end
			v175.Text = v176
			v_u_166(v_u_131)
		end, v_u_10.blue, 17)
		v_u_14(v125, "BackLucky", v_u_124 and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\156\224\184\185\224\185\137\224\184\163\224\184\177\224\184\154" or "BACK TO RECIPIENTS", 24, 550, 862, 56, p122, v_u_10.pink, 20)
	else
		v_u_14(v125, "BackLucky", v_u_124 and "\224\184\129\224\184\165\224\184\177\224\184\154" or "BACK", 24, 550, 194, 56, p122, v_u_10.blue, 19)
		local v_u_177 = nil
		local v_u_178 = nil
		local v_u_179 = nil
		local function v_u_205() -- name: draw
			-- upvalues: (copy) p_u_121, (copy) v_u_130, (ref) v_u_167, (copy) v_u_166, (ref) v_u_131, (ref) v_u_1, (ref) v_u_5, (copy) v_u_124, (copy) v_u_133, (copy) v_u_134, (ref) v_u_178, (ref) v_u_177, (ref) v_u_4, (ref) v_u_8, (ref) v_u_179, (ref) v_u_2, (ref) v_u_10, (copy) v_u_126
			local v180 = p_u_121
			local v181 = v_u_130
			local v182 = v180.overlay
			if v182 then
				v182 = v181:IsDescendantOf(v180.overlay)
			end
			if not v182 then
				return
			end
			if v_u_167 ~= (p_u_121.p.pity or 0) then
				v_u_166(v_u_131)
			end
			local v183 = v_u_1.SummonNow()
			local v184 = v_u_5.remaining(p_u_121.p, v183)
			local v185 = not v_u_5.active(p_u_121.p, v183) or p_u_121.previewState
			if not v185 then
				local v186 = p_u_121
				if v186.paidRandomAllowed == true then
					local v187 = v186.p.entitlements
					if v187 then
						v187 = v186.p.entitlements.dropBlocked
					end
					v185 = not v187
				else
					v185 = false
				end
			end
			local v188 = v_u_130
			local v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199, v200, v201
			if v184 > 0 then
				local v202 = v_u_124 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "LEFT  "
				local v203 = v_u_124
				local v204 = v_u_5.format(v184)
				if v203 then
					v204 = v204:gsub("d ", " \224\184\167\224\184\177\224\184\153 ") or v204
				end
				v189 = v202 .. v204
				if v189 then
					v188.Text = v189
					v190 = v_u_133
					if v185 then
						v191 = v_u_124 and "\195\1511 \224\184\155\224\184\129\224\184\149\224\184\180" or "\195\1511 BASE"
					else
						v191 = v_u_124 and "\195\1511 \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1511 ACTIVE"
					end
					v190.Text = v191
					v_u_134.Text = v185 and (v_u_124 and "\195\1512 \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1512 ACTIVE") or "Lucky \195\1512"
					v192 = nil
					if p_u_121.luckyCheckout then
						if p_u_121.luckyCheckout.accepted then
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\129\224\184\178\224\184\163\224\184\139\224\184\183\224\185\137\224\184\173" or "CONFIRMING PURCHASE"
						else
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\128\224\184\155\224\184\180\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178\224\184\139\224\184\183\224\185\137\224\184\173" or "OPENING CHECKOUT"
						end
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						return
					end
					if not p_u_121.previewState and (p_u_121.paidRandomAllowed == nil or (p_u_121.p.entitlements or {}).dropChecking) then
						v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\130\224\184\173\224\184\135\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181" or "CHECKING ACCOUNT ELIGIBILITY"
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						return
					end
					if p_u_121.previewState then
						if v_u_178 then
							if v_u_177 then
								if p_u_121.previewState then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v195 = p_u_121
								if v195.paidRandomAllowed == true then
									v196 = v195.p.entitlements
									if v196 then
										v196 = v195.p.entitlements.dropBlocked
									end
									v197 = not v196
								else
									v197 = false
								end
								if v197 then
									if v_u_4.salesEnabled == true then
										v198 = v_u_8.id
										if type(v198) == "number" then
											v197 = v_u_8.id > 0
										else
											v197 = false
										end
									else
										v197 = false
									end
								end
								if v197 then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							else
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							end
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						else
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178" or "CHECKING PRICE"
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						end
					else
						v199 = p_u_121
						if v199.paidRandomAllowed == true then
							v200 = v199.p.entitlements
							if v200 then
								v200 = v199.p.entitlements.dropBlocked
							end
							v201 = not v200
						else
							v201 = false
						end
						if not v201 then
							v192 = v_u_124 and "\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181\224\184\153\224\184\181\224\185\137\224\185\131\224\184\138\224\185\137 Lucky \195\1512 \224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "LUCKY \195\1512 UNAVAILABLE FOR THIS ACCOUNT"
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
							return
						end
						if v_u_178 then
							if v_u_177 then
								if p_u_121.previewState then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v195 = p_u_121
								if v195.paidRandomAllowed == true then
									v196 = v195.p.entitlements
									if v196 then
										v196 = v195.p.entitlements.dropBlocked
									end
									v197 = not v196
								else
									v197 = false
								end
								if v197 then
									if v_u_4.salesEnabled == true then
										v198 = v_u_8.id
										if type(v198) == "number" then
											v197 = v_u_8.id > 0
										else
											v197 = false
										end
									else
										v197 = false
									end
								end
								if v197 then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							else
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							end
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						else
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178" or "CHECKING PRICE"
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						end
					end
				else
					v189 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\185\131\224\184\138\224\185\137" or "INACTIVE"
					v188.Text = v189
					v190 = v_u_133
					if v185 then
						v191 = v_u_124 and "\195\1511 \224\184\155\224\184\129\224\184\149\224\184\180" or "\195\1511 BASE"
					else
						v191 = v_u_124 and "\195\1511 \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1511 ACTIVE"
					end
					v190.Text = v191
					v_u_134.Text = v185 and (v_u_124 and "\195\1512 \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1512 ACTIVE") or "Lucky \195\1512"
					v192 = nil
					if p_u_121.luckyCheckout then
						if p_u_121.luckyCheckout.accepted then
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\129\224\184\178\224\184\163\224\184\139\224\184\183\224\185\137\224\184\173" or "CONFIRMING PURCHASE"
						else
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\128\224\184\155\224\184\180\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178\224\184\139\224\184\183\224\185\137\224\184\173" or "OPENING CHECKOUT"
						end
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						return
					end
					if not p_u_121.previewState and (p_u_121.paidRandomAllowed == nil or (p_u_121.p.entitlements or {}).dropChecking) then
						v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\130\224\184\173\224\184\135\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181" or "CHECKING ACCOUNT ELIGIBILITY"
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						return
					end
					if p_u_121.previewState then
						if v_u_178 then
							if v_u_177 then
								if p_u_121.previewState then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v195 = p_u_121
								if v195.paidRandomAllowed == true then
									v196 = v195.p.entitlements
									if v196 then
										v196 = v195.p.entitlements.dropBlocked
									end
									v197 = not v196
								else
									v197 = false
								end
								if v197 then
									if v_u_4.salesEnabled == true then
										v198 = v_u_8.id
										if type(v198) == "number" then
											v197 = v_u_8.id > 0
										else
											v197 = false
										end
									else
										v197 = false
									end
								end
								if v197 then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							else
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							end
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						else
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178" or "CHECKING PRICE"
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						end
					else
						v199 = p_u_121
						if v199.paidRandomAllowed == true then
							v200 = v199.p.entitlements
							if v200 then
								v200 = v199.p.entitlements.dropBlocked
							end
							v201 = not v200
						else
							v201 = false
						end
						if not v201 then
							v192 = v_u_124 and "\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181\224\184\153\224\184\181\224\185\137\224\185\131\224\184\138\224\185\137 Lucky \195\1512 \224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "LUCKY \195\1512 UNAVAILABLE FOR THIS ACCOUNT"
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
							return
						end
						if v_u_178 then
							if v_u_177 then
								if p_u_121.previewState then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v195 = p_u_121
								if v195.paidRandomAllowed == true then
									v196 = v195.p.entitlements
									if v196 then
										v196 = v195.p.entitlements.dropBlocked
									end
									v197 = not v196
								else
									v197 = false
								end
								if v197 then
									if v_u_4.salesEnabled == true then
										v198 = v_u_8.id
										if type(v198) == "number" then
											v197 = v_u_8.id > 0
										else
											v197 = false
										end
									else
										v197 = false
									end
								end
								if v197 then
									v193 = v192 == nil
									if v_u_179.Interactable ~= v193 then
										v_u_179.Interactable = v193
										v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
									end
									if v185 then
										v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
									else
										v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
									end
									v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
									return
								end
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							else
								v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
							end
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						else
							v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178" or "CHECKING PRICE"
							v193 = v192 == nil
							if v_u_179.Interactable ~= v193 then
								v_u_179.Interactable = v193
								v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
							end
							if v185 then
								v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
							else
								v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
							end
							v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						end
					end
				end
			else
				v189 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\185\131\224\184\138\224\185\137" or "INACTIVE"
				v188.Text = v189
				v190 = v_u_133
				if v185 then
					v191 = v_u_124 and "\195\1511 \224\184\155\224\184\129\224\184\149\224\184\180" or "\195\1511 BASE"
				else
					v191 = v_u_124 and "\195\1511 \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1511 ACTIVE"
				end
				v190.Text = v191
				v_u_134.Text = v185 and (v_u_124 and "\195\1512 \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1512 ACTIVE") or "Lucky \195\1512"
				v192 = nil
				if p_u_121.luckyCheckout then
					if p_u_121.luckyCheckout.accepted then
						v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\129\224\184\178\224\184\163\224\184\139\224\184\183\224\185\137\224\184\173" or "CONFIRMING PURCHASE"
					else
						v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\128\224\184\155\224\184\180\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178\224\184\139\224\184\183\224\185\137\224\184\173" or "OPENING CHECKOUT"
					end
					v193 = v192 == nil
					if v_u_179.Interactable ~= v193 then
						v_u_179.Interactable = v193
						v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
					end
					if v185 then
						v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
					else
						v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
					end
					v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
					return
				end
				if not p_u_121.previewState and (p_u_121.paidRandomAllowed == nil or (p_u_121.p.entitlements or {}).dropChecking) then
					v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\130\224\184\173\224\184\135\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181" or "CHECKING ACCOUNT ELIGIBILITY"
					v193 = v192 == nil
					if v_u_179.Interactable ~= v193 then
						v_u_179.Interactable = v193
						v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
					end
					if v185 then
						v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
					else
						v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
					end
					v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
					return
				end
				if p_u_121.previewState then
					if v_u_178 then
						if v_u_177 then
							if p_u_121.previewState then
								v193 = v192 == nil
								if v_u_179.Interactable ~= v193 then
									v_u_179.Interactable = v193
									v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
								end
								if v185 then
									v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
								else
									v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
								end
								v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
								return
							end
							v195 = p_u_121
							if v195.paidRandomAllowed == true then
								v196 = v195.p.entitlements
								if v196 then
									v196 = v195.p.entitlements.dropBlocked
								end
								v197 = not v196
							else
								v197 = false
							end
							if v197 then
								if v_u_4.salesEnabled == true then
									v198 = v_u_8.id
									if type(v198) == "number" then
										v197 = v_u_8.id > 0
									else
										v197 = false
									end
								else
									v197 = false
								end
							end
							if v197 then
								v193 = v192 == nil
								if v_u_179.Interactable ~= v193 then
									v_u_179.Interactable = v193
									v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
								end
								if v185 then
									v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
								else
									v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
								end
								v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
								return
							end
							v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
						else
							v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
						end
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
					else
						v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178" or "CHECKING PRICE"
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
					end
				else
					v199 = p_u_121
					if v199.paidRandomAllowed == true then
						v200 = v199.p.entitlements
						if v200 then
							v200 = v199.p.entitlements.dropBlocked
						end
						v201 = not v200
					else
						v201 = false
					end
					if not v201 then
						v192 = v_u_124 and "\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181\224\184\153\224\184\181\224\185\137\224\185\131\224\184\138\224\185\137 Lucky \195\1512 \224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "LUCKY \195\1512 UNAVAILABLE FOR THIS ACCOUNT"
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
						return
					end
					if v_u_178 then
						if v_u_177 then
							if p_u_121.previewState then
								v193 = v192 == nil
								if v_u_179.Interactable ~= v193 then
									v_u_179.Interactable = v193
									v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
								end
								if v185 then
									v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
								else
									v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
								end
								v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
								return
							end
							v195 = p_u_121
							if v195.paidRandomAllowed == true then
								v196 = v195.p.entitlements
								if v196 then
									v196 = v195.p.entitlements.dropBlocked
								end
								v197 = not v196
							else
								v197 = false
							end
							if v197 then
								if v_u_4.salesEnabled == true then
									v198 = v_u_8.id
									if type(v198) == "number" then
										v197 = v_u_8.id > 0
									else
										v197 = false
									end
								else
									v197 = false
								end
							end
							if v197 then
								v193 = v192 == nil
								if v_u_179.Interactable ~= v193 then
									v_u_179.Interactable = v193
									v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
								end
								if v185 then
									v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
								else
									v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
								end
								v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
								return
							end
							v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
						else
							v192 = v_u_124 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
						end
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
					else
						v192 = v_u_124 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\163\224\184\178\224\184\132\224\184\178" or "CHECKING PRICE"
						v193 = v192 == nil
						if v_u_179.Interactable ~= v193 then
							v_u_179.Interactable = v193
							v_u_2.PaintButton(v_u_179, v193 and v_u_10.green or v_u_10.line)
						end
						if v185 then
							v194 = v_u_124 and "\224\184\149\224\185\136\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "EXTEND MINE "
						else
							v194 = v_u_124 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 " or "BUY FOR ME "
						end
						v_u_179.Text = v192 or v194 .. v_u_126 .. "    /    R$ " .. v_u_177
					end
				end
			end
		end
		local function v_u_207(p206) -- name: update
			-- upvalues: (ref) v_u_177, (ref) v_u_178, (copy) v_u_205
			v_u_177 = p206
			v_u_178 = true
			v_u_205()
		end
		v_u_45(p_u_121, v125, true)
		v_u_179 = v_u_14(v125, "BuyLucky", "...", 230, 550, 376, 56, function()
			-- upvalues: (ref) v_u_112, (copy) p_u_121, (ref) v_u_179, (ref) v_u_177, (copy) v_u_207
			v_u_112(p_u_121, v_u_179, v_u_177, v_u_207)
		end, v_u_10.line, 18)
		v_u_179.Interactable = false
		local v_u_208
		if p_u_121.paidRandomAllowed == true then
			local v209 = p_u_121.p.entitlements
			if v209 then
				v209 = p_u_121.p.entitlements.dropBlocked
			end
			v_u_208 = not v209
		else
			v_u_208 = false
		end
		task.spawn(function()
			-- upvalues: (ref) v_u_33, (copy) p_u_121, (ref) v_u_177, (ref) v_u_178, (copy) v_u_205
			v_u_177 = v_u_33(p_u_121)
			v_u_178 = true
			v_u_205()
		end)
		task.spawn(function()
			-- upvalues: (copy) p_u_121, (copy) v_u_130, (ref) v_u_208, (ref) v_u_178, (ref) v_u_177, (ref) v_u_33, (copy) v_u_205
			while true do
				local v210 = p_u_121
				local v211 = v_u_130
				local v212 = v210.overlay
				if v212 then
					v212 = v211:IsDescendantOf(v210.overlay)
				end
				if not v212 then
					return
				end
				local v213 = v_u_208
				local v214 = p_u_121
				local v215
				if v214.paidRandomAllowed == true then
					local v216 = v214.p.entitlements
					if v216 then
						v216 = v214.p.entitlements.dropBlocked
					end
					v215 = not v216
				else
					v215 = false
				end
				if v213 ~= v215 then
					local v217 = p_u_121
					local v218
					if v217.paidRandomAllowed == true then
						local v219 = v217.p.entitlements
						if v219 then
							v219 = v217.p.entitlements.dropBlocked
						end
						v218 = not v219
					else
						v218 = false
					end
					v_u_208 = v218
					v_u_178 = false
					v_u_177 = nil
					task.spawn(function()
						-- upvalues: (ref) v_u_33, (ref) p_u_121, (ref) v_u_177, (ref) v_u_178, (ref) v_u_205
						v_u_177 = v_u_33(p_u_121)
						v_u_178 = true
						v_u_205()
					end)
				end
				v_u_205()
				task.wait(0.5)
			end
		end)
	end
end
return v_u_19
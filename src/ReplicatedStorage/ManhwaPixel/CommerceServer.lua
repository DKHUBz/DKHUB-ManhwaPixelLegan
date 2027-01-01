-- Path : ReplicatedStorage.ManhwaPixel.CommerceServer
local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("MarketplaceService")
local v_u_3 = game:GetService("HttpService")
local v_u_4 = require(script.Parent.GameData)
local v_u_5 = require(script.Parent.CommerceCatalog)
local v_u_6 = require(script.Parent.CommerceRules)
local v_u_7 = require(script.Parent.DropPass)
local v_u_8 = require(script.Parent.GemOwnership)
local v_u_9 = require(script.Parent.GemCredit)
local v_u_10 = require(script.Parent.GiftDelivery)
local v11 = game:GetService("RunService")
local v_u_12 = v11:IsServer()
if v_u_12 then
	v_u_12 = require(game:GetService("ServerStorage").DropUpgradeCompensation)
end
local v_u_13 = v_u_12 and not v11:IsStudio()
if v_u_13 then
	if game.GameId == 10783779709 and game.PlaceId == 72355874123608 then
		v_u_13 = require(script.Parent.StoreScope) == "global"
	else
		v_u_13 = false
	end
end
local v_u_14 = {}
v_u_14.__index = v_u_14
function v_u_14.new(p15, p16, p17) -- name: new
	-- upvalues: (copy) v_u_10, (copy) v_u_14
	local v18 = {
		["store"] = p15,
		["sessions"] = p16,
		["emit"] = p17,
		["mail"] = v_u_10.new()
	}
	local v19 = v_u_14
	return setmetatable(v18, v19)
end
function v_u_14.Refresh(p_u_20, p_u_21, p_u_22) -- name: Refresh
	-- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4, (copy) v_u_8, (copy) v_u_13, (copy) v_u_12, (copy) v_u_9
	if p_u_22.passChecking then
		p_u_22.passRefreshQueued = true
		return
	else
		p_u_22.passChecking = true
		local v_u_23 = table.clone(p_u_22.p.entitlements or {})
		local v_u_24 = false
		local v_u_25 = false
		local function v33(p26) -- name: check
			-- upvalues: (ref) v_u_2, (copy) p_u_21, (ref) v_u_24, (ref) v_u_25, (copy) v_u_23
			local v27 = v_u_2.UserOwnsGamePassAsync
			local v28 = v_u_2
			local v29 = p_u_21.UserId
			local v30 = p26.id
			local v31, v32 = pcall(v27, v28, v29, v30)
			if not v31 or type(v32) ~= "boolean" then
				if p26.key ~= "vip" and (p26.key ~= "blue2" and v_u_23[p26.key] == false) then
					v_u_23[p26.key] = nil
				end
				return false
			end
			if p26.key == "crownDuo" then
				v_u_24 = v32
			end
			if p26.key == "drops" and p26.id == 2117846135 then
				v_u_25 = v32
			end
			v_u_23[p26.key] = v32
			return true
		end
		local v34 = v_u_6.Find(v_u_5.passes, "autoskip")
		if v34 then
			local v35
			if v_u_23.autoskip == nil then
				v35 = not v_u_4.HasPass(p_u_22.p, "autoskip")
			else
				v35 = false
			end
			p_u_22.checkingSkip = v35
			if not v33(v34) and (p_u_22.checkingSkip and p_u_20.sessions[p_u_21] == p_u_22) then
				task.wait(0.15)
				v33(v34)
			end
			p_u_22.checkingSkip = false
			if p_u_20.sessions[p_u_21] ~= p_u_22 then
				return
			end
			if v_u_23.autoskip and not v_u_4.HasPass(p_u_22.p, "autoskip") then
				v_u_23.dropBlocked = p_u_22.paidRandomAllowed ~= true
				v_u_23.dropChecking = p_u_22.paidRandomAllowed == nil and true or nil
				p_u_22.p.entitlements = p_u_22.p.entitlements or {}
				p_u_22.p.entitlements.autoskip = true
				p_u_22.p.revision = (p_u_22.p.revision or 0) + 1
				p_u_22.dirty = true
				p_u_20.emit(p_u_21, p_u_22, true)
			end
		end
		local v36 = v_u_24
		local v37 = v_u_25
		for _, v38 in ipairs(v_u_5.passes) do
			if p_u_20.sessions[p_u_21] ~= p_u_22 then
				return
			end
			if v38 == v34 then
				continue
			end
			v33(v38)
		end
		while p_u_20.sessions[p_u_21] == p_u_22 and (not p_u_22.releasing and (p_u_22.tx or (p_u_22.receiptBusy or p_u_22.p.tradePending))) do
			task.wait(0.1)
		end
		p_u_22.passChecking = false
		if p_u_20.sessions[p_u_21] == p_u_22 and not p_u_22.releasing then
			local v39 = p_u_22.p.entitlements or {}
			v_u_8.merge(p_u_22, v_u_23)
			local v40 = v_u_6.CreditSkinBonus(p_u_22.p, "crownDuo", v36)
			local v41 = v_u_13 and (p_u_20.store.primary and (not p_u_22.resumeTicket and (not p_u_22.afkSaving and (not p_u_22.rejoining and (p_u_22.p.dropUpgrade == true and v_u_12.Credit(p_u_22.p, p_u_21.UserId, v37, os.time())))))) and true or v40
			for _, v42 in ipairs(v_u_5.passes) do
				if v39[v42.key] == v_u_23[v42.key] then
					continue
				end
				v41 = true
			end
			local v43 = p_u_22.p.teamSlot
			local v44 = p_u_22.b
			if v44 then
				v44 = p_u_22.b.speed
			end
			v_u_23.dropBlocked = p_u_22.paidRandomAllowed ~= true
			v_u_23.dropChecking = p_u_22.paidRandomAllowed == nil and true or nil
			p_u_22.p.entitlements = v_u_23
			local v45 = v_u_9.resolve(p_u_22.p) > 0 and true or v41
			if p_u_20.syncGuildPass then
				task.defer(p_u_20.syncGuildPass, p_u_21, p_u_22)
			end
			v_u_4.RefreshLooks(p_u_22.p, p_u_22.b)
			if v_u_23.team5 == false and (p_u_22.p.teamSlot == 6 and not v_u_4.CanPreset(p_u_22.p, 6)) then
				v_u_4.SwapPreset(p_u_22.p, 1)
			end
			if p_u_22.b and not p_u_22.raidShared then
				local v46 = p_u_22.b
				local v47
				if p_u_22.b.mode == "duel" then
					v47 = 1
				else
					local v48 = p_u_22.p.settings.speed
					local v49 = v_u_4.MaxSpeed
					local v50 = p_u_22.p
					v47 = math.min(v48, v49(v50))
				end
				v46.speed = v47
			end
			if v45 or v43 ~= p_u_22.p.teamSlot then
				p_u_22.p.revision = (p_u_22.p.revision or 0) + 1
				p_u_22.dirty = true
				p_u_20.emit(p_u_21, p_u_22, true)
			elseif p_u_22.b and v44 ~= p_u_22.b.speed then
				p_u_22.dirty = true
			end
			if p_u_22.passRefreshQueued then
				p_u_22.passRefreshQueued = nil
				task.defer(function()
					-- upvalues: (copy) p_u_20, (copy) p_u_21, (copy) p_u_22
					if p_u_20.sessions[p_u_21] == p_u_22 then
						p_u_20:Refresh(p_u_21, p_u_22)
					end
				end)
			end
		end
	end
end
function v_u_14.LuckyPurchase(p51, p52, p53) -- name: LuckyPurchase
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_3
	local v54, v55
	if p51.sessions[p52] == p53 and not (p53.releasing or (p53.tx or (p53.receiptBusy or p53.p.tradePending))) then
		if p53.paidRandomAllowed == true then
			if p53.luckyPrompt and p53.luckyPrompt.expires > os.time() then
				v54 = false
				v55 = "FINISH THE OPEN LUCKY PURCHASE FIRST"
			else
				v54 = true
				v55 = nil
			end
		else
			v54 = false
			v55 = "LUCKY IS UNAVAILABLE FOR THIS ACCOUNT"
		end
	else
		v54 = false
		v55 = "PLEASE WAIT FOR YOUR CURRENT REQUEST"
	end
	if not v54 then
		return nil, v55
	end
	local v56 = v_u_5.lucky
	if not v_u_5.salesEnabled or v56.id <= 0 then
		return nil, "LUCKY IS NOT ON SALE YET"
	end
	local v57 = v_u_2.GetProductInfoAsync
	local v58 = v_u_2
	local v59 = v56.id
	local v60 = Enum.InfoType.Product
	local v61, v62 = pcall(v57, v58, v59, v60)
	if v61 and (v62 and v62.IsForSale == true) then
		local v63 = v62.PriceInRobux
		if type(v63) == "number" and v62.PriceInRobux > 0 then
			local v64, v65
			if p51.sessions[p52] == p53 and not (p53.releasing or (p53.tx or (p53.receiptBusy or p53.p.tradePending))) then
				if p53.paidRandomAllowed == true then
					if p53.luckyPrompt and p53.luckyPrompt.expires > os.time() then
						v64 = false
						v65 = "FINISH THE OPEN LUCKY PURCHASE FIRST"
					else
						v64 = true
						v65 = nil
					end
				else
					v64 = false
					v65 = "LUCKY IS UNAVAILABLE FOR THIS ACCOUNT"
				end
			else
				v64 = false
				v65 = "PLEASE WAIT FOR YOUR CURRENT REQUEST"
			end
			if not v64 then
				return nil, v65
			end
			local v66 = v_u_3:GenerateGUID(false)
			p53.luckyPrompt = {
				["token"] = v66,
				["expires"] = os.time() + 180
			}
			return {
				["product"] = v56.id,
				["token"] = v66,
				["price"] = v62.PriceInRobux
			}
		end
	end
	return nil, "LUCKY IS NOT ON SALE YET"
end
function v_u_14.CancelLucky(_, p67, p68) -- name: CancelLucky
	if p67.luckyPrompt and p67.luckyPrompt.token == p68.token then
		p67.luckyPrompt = nil
	end
end
function v_u_14.DropUpgrade(p_u_69, p_u_70, p_u_71) -- name: DropUpgrade
	-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3
	local function v72() -- name: check
		-- upvalues: (copy) p_u_69, (copy) p_u_70, (copy) p_u_71, (ref) v_u_7
		if p_u_69.sessions[p_u_70] == p_u_71 and not (p_u_71.releasing or (p_u_71.tx or (p_u_71.receiptBusy or p_u_71.p.tradePending))) then
			if p_u_71.dropPrompt and p_u_71.dropPrompt.expires > os.time() then
				return false, "FINISH THE OPEN UPGRADE FIRST"
			else
				return v_u_7.CanUpgrade(p_u_71.p, p_u_71.paidRandomAllowed)
			end
		else
			return false, "PLEASE WAIT FOR YOUR CURRENT REQUEST"
		end
	end
	local v73, v74 = v72()
	if not v73 then
		return nil, v74
	end
	local v75 = v_u_5.dropUpgrade
	if not v_u_5.salesEnabled or v75.id <= 0 then
		return nil, "THIS PASS IS NOT ON SALE YET"
	end
	local v76 = v_u_2.GetProductInfoAsync
	local v77 = v_u_2
	local v78 = v75.id
	local v79 = Enum.InfoType.Product
	local v80, v81 = pcall(v76, v77, v78, v79)
	if not (v80 and (v81 and (v81.IsForSale and v81.PriceInRobux))) then
		return nil, "THIS PASS IS NOT ON SALE YET"
	end
	local v82, v83 = v72()
	if not v82 then
		return nil, v83
	end
	local v84 = v_u_3:GenerateGUID(false)
	p_u_71.dropPrompt = {
		["token"] = v84,
		["expires"] = os.time() + 180
	}
	return {
		["product"] = v75.id,
		["token"] = v84
	}
end
function v_u_14.CancelUpgrade(_, p85, p86) -- name: CancelUpgrade
	if p85.dropPrompt and p85.dropPrompt.token == p86.token then
		p85.dropPrompt = nil
	end
end
function v_u_14.Eligible(p87, p88, p89, p90, p91) -- name: Eligible
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_1, (copy) v_u_7
	local v92 = v_u_6.Find(v_u_5.gifts, p90)
	if v92 then
		local v93
		if type(p91) == "number" then
			v93 = v_u_1:GetPlayerByUserId(p91)
		else
			v93 = false
		end
		local v94
		if v93 then
			v94 = p87.sessions[v93]
		else
			v94 = v93
		end
		if v94 and v93 ~= p88 then
			if v92.lucky then
				if not v_u_6.CanGiftLucky(p89) then
					return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
				end
				if v94.releasing or not v_u_6.CanGiftLucky(v94) then
					return nil, "THIS GIFT IS UNAVAILABLE FOR THE RECIPIENT"
				end
			end
			if v_u_6.PassUnknown(v94.p, v92.pass) then
				return nil, "CHECKING RECIPIENT PASSES / TRY AGAIN SHORTLY"
			elseif v_u_7.IsKey(v92.pass) and (v94.dropPrompt and v94.dropPrompt.expires > os.time()) then
				return nil, "RECIPIENT IS UPGRADING DROPS"
			elseif v92.pass and v_u_6.PassCovered(v94.p, v92.pass) then
				return nil, "THIS PLAYER ALREADY HAS THAT PASS"
			elseif v92.bundle and (v94.p.bundles[v92.bundle] or 0) > 0 then
				return nil, "THIS PLAYER ALREADY HAS THAT BUNDLE"
			elseif (v_u_7.IsKey(v92.pass) or (v92.pass == "blue2" or (v92.pass == "vip" or v92.bundle))) and v94.paidRandomAllowed ~= true then
				return nil, "THIS GIFT IS UNAVAILABLE FOR THE RECIPIENT"
			else
				return v92, v93
			end
		else
			return nil, "CHOOSE ANOTHER PLAYER IN THIS SERVER"
		end
	else
		return nil, "UNKNOWN GIFT"
	end
end
function v_u_14.Pick(p95, p96, p97, p98) -- name: Pick
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_7, (copy) v_u_2, (copy) v_u_3
	local v99 = v_u_6.Find(v_u_5.gifts, p98.key)
	if not v99 then
		return nil, "UNKNOWN GIFT"
	end
	if v99.lucky and not v_u_6.CanGiftLucky(p97) then
		return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
	end
	if (v99.pass == "blue2" or v_u_7.IsKey(v99.pass)) and p97.paidRandomAllowed ~= true then
		return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
	end
	if v99.lucky or (v99.pass == "blue2" or (v99.pass == "crownDuo" or (v99.pass == "oni" or (v99.pass == "satan" or v_u_7.IsKey(v99.pass))))) then
		local v100 = v_u_2.GetProductInfoAsync
		local v101 = v_u_2
		local v102 = v99.id
		local v103 = Enum.InfoType.Product
		local v104, v105 = pcall(v100, v101, v102, v103)
		if not (v_u_5.salesEnabled and (v104 and (v105 and (v105.IsForSale and v105.PriceInRobux)))) then
			return nil, "THIS GIFT IS NOT ON SALE YET"
		end
		if p95.sessions[p96] ~= p97 or (p97.releasing or (p97.tx or p97.receiptBusy)) then
			return nil, "PLEASE WAIT FOR YOUR CURRENT REQUEST"
		end
	end
	if v99.lucky and not v_u_6.CanGiftLucky(p97) then
		return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
	end
	if v99.pass == "blue2" and p97.paidRandomAllowed ~= true then
		return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
	end
	local v106 = "YOUR VOUCHER"
	local v107 = nil
	if p98.userId == p96.UserId then
		if (v99.pass == "vip" or (v_u_7.IsKey(v99.pass) or v99.bundle)) and p97.paidRandomAllowed ~= true then
			return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
		end
	else
		local v108, v109 = p95:Eligible(p96, p97, p98.key, p98.userId)
		if not v108 then
			return nil, v109
		end
		v107 = v109.UserId
		v106 = v109.DisplayName
	end
	p97.giftChoice = p97.giftChoice or {}
	local v110 = p97.giftChoice[v99.key]
	if v110 and v110.expires > os.time() then
		return nil, "FINISH THE OPEN GIFT PURCHASE FIRST"
	end
	if v_u_6.Vouchers(p97.p, v99.key)[1] then
		return nil, "USE THE VOUCHER IN MY GIFTS FIRST"
	end
	if v110 and v107 then
		return nil, "BUY A VOUCHER AND SEND IT FROM MY GIFTS"
	end
	local v111 = v_u_3:GenerateGUID(false)
	p97.giftChoice[v99.key] = {
		["to"] = v107,
		["token"] = v111,
		["expires"] = os.time() + 180
	}
	return {
		["product"] = v99.id,
		["key"] = v99.key,
		["recipient"] = v106,
		["token"] = v111
	}
end
function v_u_14.CancelPick(_, p112, p113) -- name: CancelPick
	local v114 = p112.giftChoice
	if v114 then
		v114 = p112.giftChoice[p113.key]
	end
	if v114 and v114.token == p113.token then
		p112.giftChoice[p113.key] = nil
	end
end
function v_u_14.Send(p_u_115, p_u_116, p_u_117, p118) -- name: Send
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_7, (copy) v_u_3
	local v119 = v_u_6.Find(v_u_5.gifts, p118.key)
	if v119 and (v119.pass == "blue2" or v_u_7.IsKey(v119.pass)) and p_u_117.paidRandomAllowed ~= true then
		return nil, "THIS GIFT IS UNAVAILABLE FOR THIS ACCOUNT"
	end
	local v120, v121 = p_u_115:Eligible(p_u_116, p_u_117, p118.key, p118.userId)
	if not v120 then
		return nil, v121
	end
	local v122 = v_u_6.Vouchers(p_u_117.p, v120.key)[1]
	if not v122 then
		return nil, "NO UNSENT GIFT - BUY ONE FIRST"
	end
	local v123, v124 = v_u_6.Prepare(p_u_117.p, v122, v121.UserId, os.time(), v_u_3:GenerateGUID(false))
	if not v123 then
		return nil, v124
	end
	p_u_117.tx = true
	p_u_117.p = v123
	local v125 = p_u_115.store.Save
	local v126 = p_u_115.store
	local v127 = p_u_116.UserId
	local v128 = p_u_117.p
	local v129, v130 = pcall(v125, v126, v127, v128, false)
	p_u_117.tx = false
	p_u_117.dirty = true
	if not (v129 and v130) then
		return {
			["message"] = "GIFT SAVED IN OUTBOX / RETRYING DELIVERY"
		}
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_115, (copy) p_u_116, (copy) p_u_117
		p_u_115:Flush(p_u_116, p_u_117)
	end)
	return {
		["message"] = "GIFT QUEUED FOR " .. v121.DisplayName:upper()
	}
end
function v_u_14.Flush(p_u_131, p132, p133) -- name: Flush
	-- upvalues: (copy) v_u_1
	if not p133.giftWorking and (not p133.tx and (not p133.receiptBusy and next(p133.p.giftOutbox))) then
		p133.giftWorking = true
		p133.tx = true
		local v134 = p_u_131.store.Save
		local v135 = p_u_131.store
		local v136 = p132.UserId
		local v137 = p133.p
		local v138, v139 = pcall(v134, v135, v136, v137, false)
		if v138 and v139 then
			for v140, v141 in pairs(p133.p.giftOutbox) do
				local v142, v143 = p_u_131.mail:Put(v141)
				if not (v142 and v143) then
					continue
				end
				p133.p.giftOutbox[v140] = nil
				local v144 = p133.p
				v144.revision = v144.revision + 1
				p133.dirty = true
				local v_u_145 = v_u_1:GetPlayerByUserId(v141.to)
				local v_u_146
				if v_u_145 then
					v_u_146 = p_u_131.sessions[v_u_145]
				else
					v_u_146 = v_u_145
				end
				if not v_u_146 then
					continue
				end
				task.defer(function()
					-- upvalues: (copy) p_u_131, (copy) v_u_145, (copy) v_u_146
					p_u_131:Drain(v_u_145, v_u_146)
				end)
			end
		end
		p133.tx = false
		p133.giftWorking = false
	end
end
function v_u_14.Drain(p147, p148, p149) -- name: Drain
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_7
	if p149.giftReading then
		return
	else
		p149.giftReading = true
		local v150 = p147.mail:Read(p148.UserId)
		if v150 and (next(v150) and (p147.sessions[p148] == p149 and not (p149.tx or p149.receiptBusy))) then
			p149.tx = true
			local v151 = p149.unsyncedGift == true
			local v152 = {}
			for v153, v154 in pairs(v150) do
				local v155 = v_u_6.Find(v_u_5.gifts, v154.key)
				if v155 and (not (p149.p.giftReceived or {})[v153] and v_u_6.PassUnknown(p149.p, v155.pass)) or (v155 and v155.lucky and not ((p149.p.giftReceived or {})[v153] or v_u_6.CanGiftLucky(p149)) or (v155 and (v155.pass == "blue2" and p149.paidRandomAllowed ~= true) and not (p149.p.giftReceived or {})[v153] or v155 and v_u_7.IsKey(v155.pass) and (not (p149.p.giftReceived or {})[v153] and (p149.paidRandomAllowed ~= true or p149.dropPrompt and p149.dropPrompt.expires > os.time())))) then
					continue
				end
				local v156, v157 = v_u_6.Receive(p149.p, v154, os.time())
				if not v156 then
					continue
				end
				p149.p = v156
				table.insert(v152, v153)
				v151 = v151 or v157
			end
			if #v152 == 0 then
				p149.tx = false
				p149.giftReading = false
			else
				local v158 = p147.store.Save
				local v159 = p147.store
				local v160 = p148.UserId
				local v161 = p149.p
				local v162, v163 = pcall(v158, v159, v160, v161, false)
				local v164
				if v151 then
					v164 = not (v162 and v163) or nil
				else
					v164 = nil
				end
				p149.unsyncedGift = v164
				if v162 and v163 then
					p147.mail:Ack(p148.UserId, v152)
					if v151 then
						p149.dirty = true
						p147.emit(p148, p149, true)
						if p147.syncGuildPass then
							task.defer(p147.syncGuildPass, p148, p149)
						end
					end
				end
				p149.tx = false
				p149.giftReading = false
			end
		else
			p149.giftReading = false
			return
		end
	end
end
function v_u_14.BindGift(p165, p166, p167, p168, p169, p170, p171) -- name: BindGift
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_3
	if p169 ~= "gift" or not (p170 and p167.giftChoice) then
		return p171
	end
	local v172 = p167.giftChoice[p170.key]
	if not v172 then
		return p171
	end
	local v173 = p171.giftVouchers[p168.PurchaseId]
	if not v173 or v173.key ~= p170.key then
		return p171
	end
	p167.giftChoice[p170.key] = nil
	local v174 = v172.to
	if not v174 or os.time() >= v172.expires then
		return p171
	end
	local v175 = v_u_1:GetPlayerByUserId(v174)
	if v175 and p165.sessions[v175] then
		if not p165:Eligible(p166, p167, p170.key, v174) then
			return p171
		end
	elseif p170.pass ~= "guild30" and (p170.pass ~= "duoSkin" and (p170.pass ~= "crownDuo" and (p170.pass ~= "oni" and p170.pass ~= "satan"))) then
		return p171
	end
	return v_u_6.Prepare(p171, p168.PurchaseId, v174, os.time(), v_u_3:GenerateGUID(false)) or p171
end
function v_u_14.AfterReceipt(p176, p177, p178) -- name: AfterReceipt
	if p176.sessions[p177] == p178 and next(p178.p.giftOutbox) then
		p176:Flush(p177, p178)
	end
end
return v_u_14
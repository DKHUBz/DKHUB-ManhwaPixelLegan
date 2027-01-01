-- Path : ReplicatedStorage.ManhwaPixel.GemOwnership
local v1 = require(script.Parent.CommerceCatalog)
local v_u_2 = require(script.Parent.GemCredit)
local v_u_3 = {}
for _, v4 in ipairs(v1.passes) do
	if v4.key ~= "vip" and v4.key ~= "blue2" then
		continue
	end
	v_u_3[v4.id] = v4.key
end
local v_u_29 = {
	["lookup"] = function(p5, p6) -- name: lookup
		return game:GetService("MarketplaceService"):UserOwnsGamePassAsync(p5, p6)
	end,
	["prime"] = function(p7, p_u_8, p_u_9, p10) -- name: prime
		-- upvalues: (copy) v_u_3, (copy) v_u_29, (copy) v_u_2
		local v_u_11 = os.clock() + (p10 or 2.5)
		local v_u_12 = {}
		for v_u_13, v_u_14 in pairs(v_u_3) do
			if p7.giftPasses and p7.giftPasses[v_u_14] then
				continue
			end
			local v_u_15 = p7.userId
			task.spawn(function()
				-- upvalues: (copy) v_u_11, (copy) p_u_8, (copy) p_u_9, (ref) v_u_29, (copy) v_u_15, (copy) v_u_13, (copy) v_u_12, (copy) v_u_14
				for v16 = 1, 3 do
					if v_u_11 <= os.clock() or not p_u_8() then
						return
					end
					local v17 = p_u_9 or v_u_29.lookup
					local v18 = v_u_15
					local v19 = v_u_13
					local v20, v21 = pcall(v17, v18, v19)
					if v20 and type(v21) == "boolean" then
						v_u_12[v_u_14] = v21
						return
					end
					if v16 >= 3 then
						continue
					end
					task.wait(v16 * 0.15)
				end
			end)
		end
		while p_u_8() and os.clock() < v_u_11 and ((p7.giftPasses or {}).vip ~= true and v_u_12.vip == nil or (p7.giftPasses or {}).blue2 ~= true and v_u_12.blue2 == nil) do
			task.wait()
		end
		if not p_u_8() then
			return false
		end
		p7.entitlements = {
			["vip"] = nil,
			["blue2"] = nil,
			["dropBlocked"] = true,
			["dropChecking"] = true,
			["vip"] = v_u_12.vip,
			["blue2"] = v_u_12.blue2
		}
		v_u_2.resolve(p7)
		return not p7.entitlements.gemChecking
	end,
	["purchased"] = function(p22, p23) -- name: purchased
		-- upvalues: (copy) v_u_3, (copy) v_u_2
		local v24 = v_u_3[p23]
		if not v24 then
			return false
		end
		p22.gemPurchases = p22.gemPurchases or {}
		p22.gemPurchases[v24] = true
		local v25 = p22.p
		v25.entitlements = v25.entitlements or {}
		v25.entitlements[v24] = true
		v_u_2.resolve(v25)
		v25.revision = v25.revision + 1
		p22.dirty = true
		return true
	end,
	["merge"] = function(p26, p27) -- name: merge
		for v28 in pairs(p26.gemPurchases or {}) do
			p27[v28] = true
		end
	end
}
return v_u_29
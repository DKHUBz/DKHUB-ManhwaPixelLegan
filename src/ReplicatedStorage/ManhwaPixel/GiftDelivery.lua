-- Path : ReplicatedStorage.ManhwaPixel.GiftDelivery
local v_u_1 = game:GetService("DataStoreService")
local v_u_2 = {}
v_u_2.__index = v_u_2
function v_u_2.new(p3) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v4 = {
		["ds"] = p3 or v_u_1:GetDataStore("ManhwaPixel_GiftInbox_v1", require(script.Parent.StoreScope))
	}
	local v5 = v_u_2
	return setmetatable(v4, v5)
end
function v_u_2.Put(p_u_6, p_u_7) -- name: Put
	return pcall(function()
		-- upvalues: (copy) p_u_6, (copy) p_u_7
		return p_u_6.ds:UpdateAsync("User_" .. p_u_7.to, function(p8, p9)
			-- upvalues: (ref) p_u_7
			local v10 = p8 or {
				["items"] = {}
			}
			v10.items = v10.items or {}
			v10.items[p_u_7.id] = v10.items[p_u_7.id] or p_u_7
			return v10, { p_u_7.to }, p9 and p9:GetMetadata() or {}
		end)
	end)
end
function v_u_2.Read(p_u_11, p_u_12) -- name: Read
	local v13, v14 = pcall(function()
		-- upvalues: (copy) p_u_11, (copy) p_u_12
		return p_u_11.ds:GetAsync("User_" .. p_u_12)
	end)
	return not v13 or v14 and v14.items or ({} or nil)
end
function v_u_2.Ack(p_u_15, p_u_16, p_u_17) -- name: Ack
	return pcall(function()
		-- upvalues: (copy) p_u_15, (copy) p_u_16, (copy) p_u_17
		return p_u_15.ds:UpdateAsync("User_" .. p_u_16, function(p18, p19)
			-- upvalues: (ref) p_u_17, (ref) p_u_16
			if not p18 then
				return nil
			end
			for _, v20 in ipairs(p_u_17) do
				p18.items[v20] = nil
			end
			return p18, { p_u_16 }, p19 and p19:GetMetadata() or {}
		end)
	end)
end
return v_u_2
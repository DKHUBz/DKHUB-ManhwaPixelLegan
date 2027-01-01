-- Path : ReplicatedStorage.ManhwaPixel.PetStarSwap
local v_u_1 = require(script.Parent.GameData)
local v_u_23 = {
	["Price"] = function(p2) -- name: Price
		return (type(p2) ~= "number" or (p2 < 5000 or (p2 > 10000 or p2 % 1 ~= 0))) and 5000 or p2
	end,
	["Cost"] = function() -- name: Cost
		-- upvalues: (copy) v_u_23
		return v_u_23.Price(script.Parent:GetAttribute("PetStarSwapGems"))
	end,
	["Invalid"] = function(p3, p4) -- name: Invalid
		-- upvalues: (copy) v_u_1
		if type(p4) ~= "string" or (p4 == "" or (type(p3) ~= "table" or p3.uid ~= p4)) then
			return "PET SELECTION CHANGED"
		end
		local v5, v6
		if p3.beast == nil then
			if p3.beast then
				v5 = v_u_1.BeastById
			else
				v5 = v_u_1.PetById
			end
			if v5[p3.def] then
				v6 = p3.stars
				if type(v6) == "number" and (p3.stars % 1 == 0 and (p3.stars >= 0 and p3.stars <= 5)) then
					if p3.locked then
						return "UNLOCK BOTH PETS FIRST"
					end
					return
				end
			end
		else
			local v7 = p3.beast
			if type(v7) ~= "boolean" then
				return "PET SELECTION CHANGED"
			end
			if p3.beast then
				v5 = v_u_1.BeastById
			else
				v5 = v_u_1.PetById
			end
			if v5[p3.def] then
				v6 = p3.stars
				if type(v6) == "number" and (p3.stars % 1 == 0 and (p3.stars >= 0 and p3.stars <= 5)) then
					if p3.locked then
						return "UNLOCK BOTH PETS FIRST"
					end
					return
				end
			end
		end
		return "PET SELECTION CHANGED"
	end,
	["Reason"] = function(p8, p9, p10) -- name: Reason
		-- upvalues: (copy) v_u_23, (copy) v_u_1
		if type(p9) ~= "string" or (type(p10) ~= "string" or p9 == p10) then
			return "SELECT TWO DIFFERENT PETS"
		end
		local v11 = p8.pets[p9]
		local v12 = p8.pets[p10]
		local v13 = v_u_23.Invalid(v11, p9) or v_u_23.Invalid(v12, p10)
		if v13 then
			return v13
		end
		if v_u_1.PetVariant(v11) ~= v_u_1.PetVariant(v12) then
			return "SAME SPECIES AND EGG TYPE ONLY"
		end
		if v11.stars == v12.stars then
			return "BOTH PETS HAVE THE SAME STARS"
		end
	end,
	["Apply"] = function(p14, p15) -- name: Apply
		-- upvalues: (copy) v_u_23
		if p14.tradePending or p14.auctionPending then
			return nil, "COMPLETE YOUR TRANSFER FIRST"
		end
		if type(p15) ~= "table" then
			return nil, "PET SELECTION CHANGED"
		end
		local v16 = v_u_23.Reason(p14, p15.uid, p15.other)
		if v16 then
			return nil, v16
		end
		local v17 = p14.pets[p15.uid]
		local v18 = p14.pets[p15.other]
		local v19 = v_u_23.Cost()
		if p15.price ~= v19 or (p15.stars ~= v17.stars or p15.otherStars ~= v18.stars) then
			return nil, "STAR SWAP CHANGED / REVIEW AGAIN"
		end
		local v20 = p14.gems
		if type(v20) ~= "number" or v19 > p14.gems then
			return nil, "NOT ENOUGH GEMS"
		end
		local v21 = v18.stars
		local v22 = v17.stars
		v17.stars = v21
		v18.stars = v22
		p14.gems = p14.gems - v19
		return {
			["message"] = "PET STARS SWAPPED",
			["cost"] = nil,
			["equipped"] = nil,
			["cost"] = v19,
			["equipped"] = p14.petId == v17.uid and true or p14.petId == v18.uid
		}
	end
}
return v_u_23
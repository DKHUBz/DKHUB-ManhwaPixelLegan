-- Path : ReplicatedStorage.ManhwaPixel.HunterRules
local v1 = {}
local v_u_2 = table.freeze({
	["fire"] = "nature",
	["nature"] = "water",
	["water"] = "fire",
	["light"] = "dark",
	["dark"] = "light"
})
function v1.HasElement(p3, p4) -- name: HasElement
	-- upvalues: (copy) v_u_2
	local v5
	if p3 == nil or p4 == nil then
		v5 = false
	elseif p3.element == p4 then
		v5 = true
	else
		local v6 = p3.element
		local v7 = p3.element2
		if v7 == nil or (v6 == v7 or v_u_2[v6] == nil) then
			v5 = false
		else
			v5 = v_u_2[v7] ~= nil
		end
		if v5 then
			v5 = p3.element2 == p4
		end
	end
	return v5
end
function v1.ElementName(p8) -- name: ElementName
	-- upvalues: (copy) v_u_2
	local v9 = string.upper(p8.element)
	local v10 = p8.element
	local v11 = p8.element2
	local v12
	if v11 == nil or (v10 == v11 or v_u_2[v10] == nil) then
		v12 = false
	else
		v12 = v_u_2[v11] ~= nil
	end
	if v12 then
		return v9 .. " + " .. string.upper(p8.element2)
	else
		return v9
	end
end
function v1.ElementMult(p13, p14, p15, p16) -- name: ElementMult
	-- upvalues: (copy) v_u_2
	local v17
	if p15 == nil or (p13 == p15 or v_u_2[p13] == nil) then
		v17 = false
	else
		v17 = v_u_2[p15] ~= nil
	end
	local v18
	if p16 == nil or (p14 == p16 or v_u_2[p14] == nil) then
		v18 = false
	else
		v18 = v_u_2[p16] ~= nil
	end
	local v19 = p13 and p14 and (v_u_2[p13] == p14 and 1 or (v_u_2[p14] == p13 and -1 or 0)) or 0
	if not (v17 or v18) then
		return v19 == 1 and 2 or (v19 == -1 and 0.5 or 1)
	end
	if v17 and v18 and (p13 == p14 and p15 == p16 or p13 == p16 and p15 == p14) then
		return 1
	end
	if v17 then
		v19 = v19 + (p15 and p14 and (v_u_2[p15] == p14 and 1 or (v_u_2[p14] == p15 and -1 or 0)) or 0)
	end
	if v18 then
		v19 = v19 + (p13 and p16 and (v_u_2[p13] == p16 and 1 or (v_u_2[p16] == p13 and -1 or 0)) or 0)
	end
	if v17 and v18 then
		v19 = v19 + (p15 and p16 and (v_u_2[p15] == p16 and 1 or (v_u_2[p16] == p15 and -1 or 0)) or 0)
	end
	local v20 = v19 / (v17 and v18 and 4 or 2)
	return v20 < 0 and 1 / (1 - v20) or 1 + v20
end
return table.freeze(v1)
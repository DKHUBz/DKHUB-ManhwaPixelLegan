-- Path : ReplicatedStorage.ManhwaPixel.DivineView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = {}
local v_u_3 = nil
function v_u_2.bind(p4) -- name: bind
	-- upvalues: (ref) v_u_3
	v_u_3 = p4
end
function v_u_2.hidden(p5, p6) -- name: hidden
	-- upvalues: (ref) v_u_3, (copy) v_u_1
	local v7 = v_u_3
	if v7 then
		v7 = v_u_3.p
	end
	if p5 == "hero" then
		return v_u_1.HiddenDivine(v7, p6)
	elseif p5 == "gear" then
		local v8 = v_u_1.GearById[p6]
		if v8 and v8.r == 6 then
			return not (v7 and v7.heroes) or v_u_1.GuideOwned(v7, "", p6) == "NOT OWNED"
		else
			return false
		end
	else
		if p5 ~= "pet" then
			return false
		end
		local v9 = v_u_1.PetById[p6]
		if not v9 or v9.r ~= 6 then
			return false
		end
		for _, v10 in pairs(v7 and v7.pets or {}) do
			if v10.def ~= p6 or v10.beast then
				continue
			end
			return false
		end
		return true
	end
end
function v_u_2.title(p11, p12, p13) -- name: title
	-- upvalues: (copy) v_u_2
	return v_u_2.hidden(p11, p12) and "???" or p13
end
function v_u_2.gear(p14) -- name: gear
	-- upvalues: (copy) v_u_2
	return v_u_2.title("gear", p14.id, p14.name)
end
function v_u_2.offer(p15) -- name: offer
	-- upvalues: (copy) v_u_2
	if p15.kind == "fighter" and v_u_2.hidden("hero", p15.id) then
		return "DIVINE / ???"
	end
	local v16 = p15.item
	if v16 then
		local v17 = p15.item
		if type(v17) == "table" then
			v16 = p15.item.def
		else
			v16 = false
		end
	end
	return v16 and v_u_2.hidden(p15.kind, v16) and "???" or p15.name
end
function v_u_2.unit(p18) -- name: unit
	-- upvalues: (copy) v_u_2
	local v19 = p18.key or p18.copiedKey
	return (v19 and v_u_2.hidden("hero", v19) or p18.pet and v_u_2.hidden("pet", p18.pet)) and "???" or p18.name
end
function v_u_2.clear(p20) -- name: clear
	local v21 = p20:GetAttribute("DivineOriginalColor")
	if v21 then
		p20.ImageColor3 = v21
		p20:SetAttribute("DivineOriginalColor", nil)
	end
end
function v_u_2.paint(p22, p23, p24) -- name: paint
	-- upvalues: (copy) v_u_2
	if not v_u_2.hidden(p23, p24) then
		v_u_2.clear(p22)
		return false
	end
	if not p22:GetAttribute("DivineOriginalColor") then
		p22:SetAttribute("DivineOriginalColor", p22.ImageColor3)
	end
	p22.ImageColor3 = Color3.new(0, 0, 0)
	return true
end
return v_u_2
-- Path : ReplicatedStorage.ManhwaPixel.EclipsePet
local v_u_1 = {}
local v_u_2 = require(script.Parent.VorakhMedia).pet
local v_u_3 = {
	["id"] = "eclipse_wyrm",
	["name"] = "ECLIPSE WYRM",
	["r"] = 6,
	["starborn"] = true,
	["stat"] = "sp",
	["lo"] = 0.155,
	["hi"] = 0.195,
	["designHunter"] = "sage",
	["ability"] = "starfall",
	["abilityName"] = "STARFALL",
	["description"] = "Hits all enemies for 240% of the strongest living hunter\'s ATK, or 420% against bosses. First cast at 8s.",
	["designNote"] = "STAR BLESSING / Every 3 team ultimates, the ally with the lowest HP percentage gains 8 energy and a 12% max HP shield for 4s."
}
v_u_1.def = v_u_3
function v_u_1.Grant(p4, p5) -- name: Grant
	-- upvalues: (copy) v_u_3
	local v6 = p5:NextNumber()
	repeat
		local v7 = "p" .. p4.nextId
		p4.nextId = p4.nextId + 1
	until not p4.pets[v7]
	local v8 = {
		["uid"] = nil,
		["def"] = nil,
		["q"] = nil,
		["value"] = nil,
		["stars"] = 0,
		["locked"] = true,
		["shiny"] = false,
		["uid"] = v7,
		["def"] = v_u_3.id,
		["q"] = v6,
		["value"] = v_u_3.lo + (v_u_3.hi - v_u_3.lo) * v6
	}
	p4.pets[v7] = v8
	return v8
end
function v_u_1.Paint(p9, p10) -- name: Paint
	-- upvalues: (copy) v_u_2
	local v11 = v_u_2[p10 or 1] or v_u_2[1]
	p9.Image = v11.id
	p9.ImageRectOffset = Vector2.new(v11.x, v11.y)
	p9.ImageRectSize = Vector2.new(v11.w, v11.h)
	p9.ScaleType = Enum.ScaleType.Fit
	p9.ResampleMode = Enum.ResamplerMode.Pixelated
	p9:SetAttribute("PetArtFrame", p10 or 1)
	return p9
end
local v_u_12 = {
	1,
	1,
	2,
	3,
	3,
	4,
	2
}
function v_u_1.Step(p13, p14) -- name: Step
	-- upvalues: (copy) v_u_12, (copy) v_u_3, (copy) v_u_1, (copy) v_u_2
	local v15 = p13.clock - (p13.eclipseRise or -100)
	local v16
	if v15 >= 0 and v15 < 0.95 then
		v16 = v15 < 0.14 and 5 or (v15 < 0.38 and 6 or (v15 < 0.64 and 7 or 8))
	else
		local v17 = v_u_12
		local v18 = p13.clock * 7
		v16 = v17[math.floor(v18) % #v_u_12 + 1]
	end
	if p13.petId ~= v_u_3.id or p13.petFrame ~= v16 then
		v_u_1.Paint(p14, v16)
		p14:SetAttribute("PetId", v_u_3.id)
		p14:SetAttribute("Facing", "Right")
		local v19 = v_u_2[v16]
		p14.Size = UDim2.fromOffset(v19.w * 0.355, v19.h * 0.355)
		p14.AnchorPoint = Vector2.new(0.5, 1)
		p13.petId = v_u_3.id
		p13.petFrame = v16
	end
end
return v_u_1
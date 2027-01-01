-- Path : ReplicatedStorage.ManhwaPixel.PetForms
local v_u_1 = {
	["asset"] = "rbxassetid://95279398314150",
	["frames"] = nil,
	["frames"] = {}
}
local v_u_2 = {
	["fox"] = 17,
	["phoenix"] = 21
}
local v_u_3 = {
	["wisp"] = 1,
	["drake"] = 5,
	["fox"] = 9,
	["phoenix"] = 13
}
for v4 = 0, 47 do
	local v5 = v_u_1.frames
	local v6 = v4 + 1
	local v7 = {
		["x"] = nil,
		["y"] = nil,
		["w"] = 64,
		["h"] = 64,
		["px"] = 32,
		["py"] = 62,
		["x"] = v4 % 8 * 68 + 2
	}
	local v8 = v4 / 8
	v7.y = math.floor(v8) * 68 + 2
	v5[v6] = v7
end
function v_u_1.First(p9, p10, p11) -- name: First
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	return (p10 and v_u_2[p9] or (v_u_3[p9] or 1)) + (p11 and 24 or 0)
end
function v_u_1.Apply(p12, p13, p14) -- name: Apply
	-- upvalues: (copy) v_u_1
	if p12:GetAttribute("DivineOriginalColor") then
		require(script.Parent.DivineView).clear(p12)
	end
	if p13.starborn then
		require(script.Parent.EclipsePet).Paint(p12, 1)
		require(script.Parent.DivineView).paint(p12, "pet", p13.id)
		require(script.Parent.RarityDepth).focus(p12)
		return p12
	end
	if p13.winter then
		p12:SetAttribute("PetArtFrame", nil)
		return require(script.Parent.WinterCatalog).paint(p12, 4, 4 + p13.winter)
	end
	if p13.rift then
		require(script.Parent.UD1InventoryArt).apply(p12, 20 + p13.rift)
		p12:SetAttribute("PetArtFrame", nil)
		return p12
	end
	local v15 = v_u_1.First(p13.id, p13.beast, p14)
	local v16 = v_u_1.frames[v15]
	p12.Image = v_u_1.asset
	p12.ImageRectOffset = Vector2.new(v16.x, v16.y)
	p12.ImageRectSize = Vector2.new(v16.w, v16.h)
	p12.ScaleType = Enum.ScaleType.Fit
	p12.ResampleMode = Enum.ResamplerMode.Pixelated
	p12:SetAttribute("PetArtFrame", v15)
	return p12
end
return v_u_1
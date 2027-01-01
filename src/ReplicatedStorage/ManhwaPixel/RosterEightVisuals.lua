-- Path : ReplicatedStorage.ManhwaPixel.RosterEightVisuals
local v_u_1 = {
	["Order"] = {
		"thomas",
		"gunhee",
		"jongin",
		"dongsoo",
		"yuri",
		"urek",
		"white",
		"karaka"
	},
	["Row"] = {}
}
for v2, v3 in ipairs(v_u_1.Order) do
	v_u_1.Row[v3] = v2
end
function v_u_1.Frame(p4, p5, p6, p7, p8) -- name: Frame
	-- upvalues: (copy) v_u_1
	local v9 = v_u_1.Row[p6]
	if not (v9 and p5) then
		return false
	end
	p4.Image = p5
	p4.ImageRectOffset = Vector2.new((p7 + (p8 and 1 or 0)) * 128, (v9 - 1) * 128)
	p4.ImageRectSize = Vector2.new(p8 and -128 or 128, 128)
	return true
end
function v_u_1.BaseFrame(p10, p11, p12, p13) -- name: BaseFrame
	-- upvalues: (copy) v_u_1
	local v14 = v_u_1.Row[p12]
	if not (v14 and p11) then
		return false
	end
	local v15 = v14 - 1
	p10.Image = p11
	local v16 = Vector2.new
	local v17 = (v15 % 4 + (p13 and 1 or 0)) * 256
	local v18 = v15 / 4
	p10.ImageRectOffset = v16(v17, math.floor(v18) * 256)
	p10.ImageRectSize = Vector2.new(p13 and -256 or 256, 256)
	return true
end
return v_u_1
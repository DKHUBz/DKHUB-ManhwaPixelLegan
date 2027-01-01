-- Path : ReplicatedStorage.ManhwaPixel.AwakePowerArt
local v1 = {
	["Order"] = {
		"reader",
		"squire",
		"healer",
		"blade",
		"strategist",
		"waveborn",
		"regressor",
		"beast",
		"artisan",
		"heiress",
		"bulwark",
		"bloodwing",
		"arbiter",
		"chung",
		"cheon",
		"gongja",
		"lloyd",
		"hansoo",
		"sooyoung",
		"sangah",
		"sage",
		"shadow"
	},
	["Index"] = {}
}
for v2, v3 in ipairs(v1.Order) do
	v1.Index[v3] = v2
end
v1.Spirits = {
	"rbxassetid://74246836746725",
	"rbxassetid://119144518665422",
	"rbxassetid://108975272660843",
	"rbxassetid://121269478363085",
	"rbxassetid://83004251277039",
	"rbxassetid://81166638590849"
}
v1.Discharge = { "rbxassetid://95624236287682", "rbxassetid://102685605263707", "rbxassetid://87939664868549" }
function v1.SpiritTile(p4, p5, p6, p7, p8) -- name: SpiritTile
	local v9 = (p5 - 1) % 4 * 2 + (p7 and 1 or 0)
	p4.ImageRectOffset = Vector2.new((p6 + (p8 and 1 or 0)) * 64, v9 * 64)
	p4.ImageRectSize = Vector2.new(p8 and -64 or 64, 64)
end
function v1.Tile(p10, p11, p12) -- name: Tile
	local v13 = Vector2.new
	local v14 = (p11 % 8 + (p12 and 1 or 0)) * 128
	local v15 = p11 / 8
	p10.ImageRectOffset = v13(v14, math.floor(v15) * 128)
	p10.ImageRectSize = Vector2.new(p12 and -128 or 128, 128)
end
return v1
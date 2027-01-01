-- Path : ReplicatedStorage.ManhwaPixel.GuildStyle
local v_u_5 = {
	["Atlas"] = "rbxassetid://95768054489408",
	["Colors"] = nil,
	["Emblems"] = nil,
	["Colors"] = {
		"6934ad",
		"238ac7",
		"d44879",
		"249a68",
		"d68127",
		"b73e48",
		"4356af",
		"a98c30",
		"367c85",
		"f2e6c9"
	},
	["Emblems"] = {
		"CROWN",
		"DAGGERS",
		"MOON",
		"FORTRESS",
		"COMET",
		"FOX",
		"FLAME",
		"SPELLBOOK",
		"LIGHTNING",
		"WINGED SPEAR"
	},
	["Index"] = function(p1, p2) -- name: Index
		return (type(p1) ~= "number" or (p1 ~= p1 or (p1 % 1 ~= 0 or (p1 < 1 or p2 < p1)))) and 1 or p1
	end,
	["Normalize"] = function(p3) -- name: Normalize
		-- upvalues: (copy) v_u_5
		local v4 = type(p3) == "table" and p3 and p3 or {}
		return {
			["color"] = v_u_5.Index(v4.color, #v_u_5.Colors),
			["icon"] = v_u_5.Index(v4.icon, #v_u_5.Emblems),
			["icolor"] = v4.icolor == nil and 10 or v_u_5.Index(v4.icolor, #v_u_5.Colors)
		}
	end
}
return v_u_5
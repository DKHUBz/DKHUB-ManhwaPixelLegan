-- Path : ReplicatedStorage.ManhwaPixel.AwakeRoster
local v_u_1 = {
	["reader"] = "rbxassetid://92445105705601",
	["squire"] = "rbxassetid://75588190144726",
	["healer"] = "rbxassetid://123875232374685",
	["blade"] = "rbxassetid://76858306595312",
	["strategist"] = "rbxassetid://116213862771731",
	["waveborn"] = "rbxassetid://87579225226232",
	["regressor"] = "rbxassetid://118735830471821",
	["beast"] = "rbxassetid://90666737943641",
	["artisan"] = "rbxassetid://124300953790437",
	["heiress"] = "rbxassetid://128442821971192",
	["arbiter"] = "rbxassetid://94639772165339",
	["cheon"] = "rbxassetid://94378568985239",
	["chung"] = "rbxassetid://123522657967970",
	["gongja"] = "rbxassetid://108645280020993",
	["lloyd"] = "rbxassetid://133580695898297",
	["bloodwing"] = "rbxassetid://137991009429042",
	["bulwark"] = "rbxassetid://119112131401374",
	["hansoo"] = "rbxassetid://80160849662262",
	["sangah"] = "rbxassetid://115037253576265",
	["sooyoung"] = "rbxassetid://137159345693682"
}
local v_u_2 = {
	["reader"] = 165,
	["squire"] = 157,
	["healer"] = 155,
	["blade"] = 177,
	["strategist"] = 184,
	["waveborn"] = 163,
	["regressor"] = 167,
	["beast"] = 180,
	["artisan"] = 161,
	["heiress"] = 172,
	["arbiter"] = 180,
	["cheon"] = 176,
	["chung"] = 186,
	["gongja"] = 177,
	["lloyd"] = 196,
	["bloodwing"] = 180,
	["bulwark"] = 125,
	["hansoo"] = 177,
	["sangah"] = 173,
	["sooyoung"] = 181
}
return function(p3)
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	for v4, v5 in pairs(v_u_1) do
		local v6 = "Awake_" .. v4
		local v7 = p3.Heroes[v4]
		v7.awakeArt = v6
		v7.awakeRow = 0
		v7.awakeFrameOffset = 0
		p3.Assets[v6] = v5
		p3.SpriteCellSize[v6] = 256
		p3.SpriteBodyHeight[v6] = {
			["base"] = v_u_2[v4],
			["awake"] = v_u_2[v4],
			["display"] = v4 == "bulwark" and 143 or 132
		}
	end
end
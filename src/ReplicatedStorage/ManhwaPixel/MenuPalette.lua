-- Path : ReplicatedStorage.ManhwaPixel.MenuPalette
local v_u_1 = {
	{ "BOSS RUSH", "648FC8", "172842" },
	{ "RUSH BOSS ", "648FC8", "172842" },
	{ "GEAR STORAGE", "718cce", "152442" },
	{ "STORED /", "718cce", "152442" },
	{ "MARKET", "ffb84b", "21213b" },
	{ "SECRET BOSS", "ffc454", "261d3c" },
	{ "AWAKENING MEDAL", "ffc454", "222642" },
	{ "GUILD", "42d68b", "102e2a" },
	{ "INVENTORY", "efad40", "302719" },
	{ "GEAR", "efad40", "302719" },
	{ "BLACKSMITH", "ef8d38", "302319" },
	{ "PET", "39d6dd", "123139" },
	{ "SHOP", "f06bb9", "30213a" },
	{ "GIFT", "f06bb9", "30213a" },
	{ "STATS", "62adff", "172b47" },
	{ "CREST", "46dcc0", "133330" },
	{ "KITCHEN", "f6a64c", "34251d" },
	{ "SUMMON", "539df3", "162948" },
	{ "BOND", "f786ae", "342237" },
	{ "STORY", "f6a64c", "34251d" },
	{ "BOSS DEFEATED", "f59640", "33271d" },
	{ "ELEMENT", "44d9d0", "133139" },
	{ "RAID", "fa7275", "34212a" },
	{ "RUSH", "f59640", "33271d" },
	{ "DUNGEON", "ffca58", "192446" },
	{ "WORLD BOSS", "fa7275", "34212a" },
	{ "HUNTER", "a087f6", "26263e" },
	{ "REWARD", "efc64e", "302b1c" }
}
return {
	["For"] = function(p2) -- name: For
		-- upvalues: (copy) v_u_1
		if p2 == "DUNGEON" or p2 == "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153" then
			return "5e9bdb", "1d2b49"
		end
		local v3 = (p2 or ""):upper()
		for _, v4 in ipairs(v_u_1) do
			if not v3:find(v4[1], 1, true) then
				continue
			end
			return v4[2], v4[3]
		end
		return "5e9bdb", "1d2b49"
	end
}
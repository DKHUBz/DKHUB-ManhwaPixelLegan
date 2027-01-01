-- Path : ReplicatedStorage.ManhwaPixel.RobuxShopMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.CommerceCatalog)
local v_u_5 = require(script.Parent.LuckyShop)
local v_u_6 = require(script.Parent.CommerceRules)
local v_u_7 = require(script.Parent.LootNotices)
local v_u_8 = require(script.Parent.ShopCrops)
local v_u_9 = game:GetService("MarketplaceService")
local v_u_10 = v_u_2.C
local v_u_11 = v_u_3.Text
local v_u_12 = v_u_3.Button
local v_u_13 = v_u_3.Panel
local v_u_14 = {
	v_u_10.cyan,
	v_u_10.gold,
	v_u_10.orange,
	v_u_10.cyan,
	v_u_10.pink,
	v_u_10.green,
	v_u_10.blue
}
local function v_u_34(p15, p16, p17, p18, p19) -- name: art
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_2, (copy) v_u_8
	if p16 == 16 or p16 == 17 then
		local v20 = p16 == 16 and v_u_6.Find(v_u_4.passes, "satan") or v_u_6.Find(v_u_4.gifts, "gp_satan")
		local v21 = v_u_2.Icon(p15, "rbxassetid://" .. v20.icon, 0, p17, p18, p19)
		v21.Name = p16 == 16 and "SatanPassIcon" or "SatanGiftIcon"
		v21.ImageRectOffset = Vector2.zero
		v21.ImageRectSize = Vector2.zero
		return v21
	end
	if p16 == 14 or p16 == 15 then
		local v22 = p16 == 14 and v_u_6.Find(v_u_4.passes, "blue2") or v_u_6.Find(v_u_4.gifts, "gp_blue2")
		local v23 = v_u_2.Icon(p15, "rbxassetid://" .. v22.icon, 0, p17, p18, p19)
		v23.Name = p16 == 14 and "BlueGemPassIcon" or "BlueGemGiftIcon"
		v23.ImageRectOffset = Vector2.zero
		v23.ImageRectSize = Vector2.zero
		return v23
	end
	if p16 == 12 or p16 == 13 then
		local v24 = p16 == 12 and v_u_6.Find(v_u_4.passes, "oni") or v_u_6.Find(v_u_4.gifts, "gp_oni")
		local v25 = v_u_2.Icon(p15, "rbxassetid://" .. v24.icon, 0, p17, p18, p19)
		v25.Name = p16 == 12 and "OniPassIcon" or "OniGiftIcon"
		v25.ImageRectOffset = Vector2.zero
		v25.ImageRectSize = Vector2.zero
		return v25
	end
	if p16 == 11 then
		local v26 = v_u_2.Icon(p15, "rbxassetid://88401872728828", 0, p17, p18, p19)
		v26.Name = "CrownDuoIcon"
		v26.ImageRectOffset = Vector2.zero
		v26.ImageRectSize = Vector2.zero
		return v26
	end
	if p16 == 10 then
		local v27 = v_u_2.Icon(p15, "rbxassetid://126993015187460", 0, p17, p18, p19)
		v27.ImageRectOffset = Vector2.zero
		v27.ImageRectSize = Vector2.zero
		return v27
	end
	if p16 == 9 then
		local v28 = v_u_2.Icon(p15, "rbxassetid://102932026282127", 0, p17, p18, p19)
		v28.ImageRectSize = Vector2.zero
		return v28
	end
	if p16 == 8 then
		local v29 = v_u_2.Icon(p15, "rbxassetid://113104714680401", 0, p17, p18, p19)
		v29.ImageRectOffset = Vector2.zero
		v29.ImageRectSize = Vector2.zero
		return v29
	end
	if p16 == 7 then
		local v30 = v_u_2.Icon(p15, "rbxassetid://87439312190385", 0, p17, p18, p19)
		v30.ImageRectOffset = Vector2.zero
		v30.ImageRectSize = Vector2.zero
		return v30
	end
	if p16 == 6 then
		local v31 = v_u_2.Icon(p15, "rbxassetid://90447259835971", 0, p17, p18, p19)
		v31.Name = "OriginalSpeedPassIcon"
		v31.ImageRectOffset = Vector2.zero
		v31.ImageRectSize = Vector2.zero
		return v31
	end
	local v32 = Instance.new("ImageLabel")
	v32.Name = "OriginalShopArt"
	v32.BackgroundTransparency = 1
	v32.Image = "rbxassetid://91916022084984"
	local v33 = v_u_8[p16 + 1]
	v32.ImageRectOffset = Vector2.new(v33.x, v33.y)
	v32.ImageRectSize = Vector2.new(v33.s, v33.s)
	v32.ResampleMode = Enum.ResamplerMode.Pixelated
	v32.Position = UDim2.fromOffset(p17, p18)
	v32.Size = UDim2.fromOffset(p19, p19)
	v32.ZIndex = p15.ZIndex + 1
	v32.Parent = p15
	return v32
end
local v_u_35 = {
	["drops"] = 2,
	["drops3"] = 3
}
local function v_u_48(p36, p37, p38, p39, p40, p41) -- name: dropArt
	-- upvalues: (copy) v_u_35, (copy) v_u_2, (copy) v_u_34, (copy) v_u_10, (copy) v_u_11
	local v42 = v_u_35[p37.key]
	local v43 = p38 and p38.icon or p37.icon
	local v44
	if type(v43) == "number" and v43 > 0 then
		v44 = v_u_2.Icon(p36, "rbxassetid://" .. v43, 0, p39, p40, p41)
		v44.ImageRectOffset = Vector2.zero
		v44.ImageRectSize = Vector2.zero
		if v42 == 3 then
			v44.Name = "TripleSwordDrops"
			return
		end
	else
		v44 = v_u_34(p36, p37.art, p39, p40, p41)
	end
	local v45 = v42 == 3 and v_u_10.gold or v_u_10.green
	local v46 = v_u_2.Frame(v44, "DropBadge", 0, 0, 62, 34, v45)
	v46.Position = UDim2.new(0.5, -31, 1, -34)
	local v47 = v_u_11(v46, "DropTier", "\195\151" .. v42, 2, 2, 58, 30, 24, v45, Enum.TextXAlignment.Center)
	v47.BackgroundColor3 = v_u_10.bg
	v47.BackgroundTransparency = 0
end
local function v_u_58(p49, p50) -- name: dropPrice
	-- upvalues: (copy) v_u_4, (copy) v_u_9
	if v_u_4.salesEnabled and p49 then
		local v51 = p49.id
		if type(v51) == "number" and p49.id > 0 then
			local v52 = v_u_9.GetProductInfoAsync
			local v53 = v_u_9
			local v54 = p49.id
			local v55, v56 = pcall(v52, v53, v54, p50)
			if v55 and (v56 and v56.IsForSale == true) then
				local v57 = v56.PriceInRobux
				if type(v57) == "number" and v56.PriceInRobux > 0 then
					return v56.PriceInRobux
				end
			end
			return
		end
	end
end
local function v_u_110(p_u_59, p_u_60, p_u_61) -- name: dropComparison
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_10, (copy) v_u_11, (copy) v_u_12, (copy) v_u_110
	local v62 = p_u_59.gui:GetAttribute("ThaiText")
	local v_u_63 = v_u_3.Page(p_u_59, v62 and "\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140" or "GEAR DROP CHANCES", 928, 650, p_u_60)
	p_u_59.modalPage = "drop_pass_odds"
	local v_u_64 = p_u_59.gearDropRules or v_u_1.GearDropDefaults
	local v_u_65 = v_u_1.DropMultiplier(p_u_59.p)
	local v_u_66 = Enum.TextXAlignment.Left
	local v_u_67 = Enum.TextXAlignment.Center
	local function v74(p68, p69, p70, p71) -- name: oddsRow
		-- upvalues: (ref) v_u_3, (copy) v_u_63, (ref) v_u_10, (ref) v_u_11, (copy) v_u_66, (ref) v_u_1, (copy) v_u_65, (copy) v_u_67
		local v72 = v_u_3.Frame(v_u_63, p68, 22, p69, 884, 38)
		v72.BackgroundColor3 = v_u_10.bg
		v72.BackgroundTransparency = 0.22
		v_u_11(v72, "Mode", p70, 12, 0, 450, 38, 16, v_u_10.silver, v_u_66)
		for v73 = 1, 3 do
			v_u_11(v72, "Rate" .. v73, v_u_1.DropPercent(p71(v73)), (v73 - 1) * 137 + 467, 0, 137, 38, 18, v_u_65 == v73 and v_u_10.green or v_u_10.silver, v_u_67)
		end
	end
	v_u_11(v_u_63, "Roll", v62 and "\224\185\130\224\184\171\224\184\161\224\184\148 / \224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\185\132\224\184\148\224\185\137\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\149\224\185\136\224\184\173\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "MODE / CHANCE PER GEAR ROLL", 34, 42, 441, 46, 17, v_u_10.gold, v_u_66)
	for v75 = 1, 3 do
		local v76 = "\195\151" .. v75 .. (v75 == v_u_65 and (v62 and " \224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136" or " ACTIVE") or "")
		v_u_11(v_u_63, "Tier" .. v75, v76, (v75 - 1) * 137 + 489, 42, 137, 46, 16, v75 == v_u_65 and v_u_10.green or v_u_10.gold, v_u_67)
	end
	local v_u_77 = "infinite"
	local v_u_78 = false
	v74("Waves", 90, v62 and "\224\185\128\224\184\167\224\184\159\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155 / \224\184\173\224\184\178\224\184\163\224\184\181\224\184\153\224\184\178 / \224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\165\224\184\176\224\184\162\224\184\178\224\184\129" or "WAVES / ARENA / DUNGEON NORMAL + HARD", function(p79)
		-- upvalues: (ref) v_u_1, (copy) v_u_77, (copy) v_u_78, (copy) v_u_64
		local v80 = {
			["mode"] = nil,
			["waveBoss"] = nil,
			["diff"] = 1,
			["mode"] = v_u_77,
			["waveBoss"] = v_u_78
		}
		return v_u_1.GearDropOdds(v80, v_u_64, p79)
	end)
	local v_u_81 = "dungeon"
	local v_u_82 = true
	v74("Bosses", 131, v62 and "\224\185\128\224\184\167\224\184\159\224\184\154\224\184\173\224\184\170 / \224\184\154\224\184\173\224\184\170\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\165\224\184\176\224\184\162\224\184\178\224\184\129" or "BOSS WAVES / DUNGEON BOSSES N + H", function(p83)
		-- upvalues: (ref) v_u_1, (copy) v_u_81, (copy) v_u_82, (copy) v_u_64
		local v84 = {
			["mode"] = nil,
			["waveBoss"] = nil,
			["diff"] = 1,
			["mode"] = v_u_81,
			["waveBoss"] = v_u_82
		}
		return v_u_1.GearDropOdds(v84, v_u_64, p83)
	end)
	local v_u_85 = "element"
	local v_u_86 = true
	v74("Element", 172, v62 and "\224\184\154\224\184\173\224\184\170\224\184\152\224\184\178\224\184\149\224\184\184 / \224\184\154\224\184\173\224\184\170\224\184\163\224\184\177\224\184\138" or "ELEMENT BOSS / BOSS RUSH", function(p87)
		-- upvalues: (ref) v_u_1, (copy) v_u_85, (copy) v_u_86, (copy) v_u_64
		local v88 = {
			["mode"] = nil,
			["waveBoss"] = nil,
			["diff"] = 1,
			["mode"] = v_u_85,
			["waveBoss"] = v_u_86
		}
		return v_u_1.GearDropOdds(v88, v_u_64, p87)
	end)
	local v_u_89 = "raid"
	local v_u_90 = true
	v74("Raid", 213, v62 and "\224\185\128\224\184\163\224\184\148 / \224\184\149\224\185\136\224\184\173\224\184\138\224\184\177\224\184\162\224\184\138\224\184\153\224\184\176" or "RAID / PER VICTORY", function(p91)
		-- upvalues: (ref) v_u_1, (copy) v_u_89, (copy) v_u_90, (copy) v_u_64
		local v92 = {
			["mode"] = nil,
			["waveBoss"] = nil,
			["diff"] = 1,
			["mode"] = v_u_89,
			["waveBoss"] = v_u_90
		}
		return v_u_1.GearDropOdds(v92, v_u_64, p91)
	end)
	v74("Vorga", 254, v62 and "\224\184\167\224\184\173\224\184\163\224\185\140\224\184\129\224\184\178 / \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\138\224\184\153\224\184\176\224\184\154\224\184\173\224\184\170\224\184\165\224\184\177\224\184\154" or "VORGA / SECRET BOSS VICTORY", function(p93)
		-- upvalues: (ref) v_u_1
		local v94 = v_u_1.SecretTrial.treasureChance * p93
		return math.min(1, v94)
	end)
	v_u_11(v_u_63, "Story", v62 and "\224\185\128\224\184\153\224\184\183\224\185\137\224\184\173\224\185\128\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135 / \224\184\149\224\185\136\224\184\173\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\184\129\224\184\179\224\184\136\224\184\177\224\184\148" or "STORY / PER ENEMY", 34, 301, 308, 44, 17, v_u_10.gold, v_u_66)
	for v_u_95, v96 in ipairs(v_u_1.Difficulties) do
		local v97 = v62 and ({
			"\224\184\155\224\184\129\224\184\149\224\184\180",
			"\224\184\162\224\184\178\224\184\129",
			"\224\184\157\224\184\177\224\184\153\224\184\163\224\185\137\224\184\178\224\184\162",
			"\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181"
		})[v_u_95] or v96.name
		v_u_12(v_u_63, "StoryTier" .. v_u_95, v97, 342 + (v_u_95 - 1) * 142, 301, 136, 44, function()
			-- upvalues: (ref) v_u_110, (copy) p_u_59, (copy) p_u_60, (copy) v_u_95
			v_u_110(p_u_59, p_u_60, v_u_95)
		end, v_u_95 == p_u_61 and v_u_10.gold or v_u_10.blue, 14)
	end
	local v_u_98 = "normal"
	v74("StoryEnemy", 352, v62 and "\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155" or "NORMAL ENEMY", function(p99)
		-- upvalues: (ref) v_u_1, (copy) v_u_98, (copy) p_u_61, (copy) v_u_64
		local v100 = 0
		for _, v101 in ipairs(v_u_1.StoryAtlas.Rates(v_u_98, p_u_61, v_u_64, p99)) do
			v100 = v100 + v101
		end
		return v100
	end)
	local v_u_102 = "elite"
	v74("StoryElite", 393, v62 and "\224\184\173\224\184\181\224\184\165\224\184\180\224\184\149" or "ELITE", function(p103)
		-- upvalues: (ref) v_u_1, (copy) v_u_102, (copy) p_u_61, (copy) v_u_64
		local v104 = 0
		for _, v105 in ipairs(v_u_1.StoryAtlas.Rates(v_u_102, p_u_61, v_u_64, p103)) do
			v104 = v104 + v105
		end
		return v104
	end)
	local v_u_106 = "boss"
	v74("StoryBoss", 434, v62 and "\224\184\154\224\184\173\224\184\170" or "BOSS", function(p107)
		-- upvalues: (ref) v_u_1, (copy) v_u_106, (copy) p_u_61, (copy) v_u_64
		local v108 = 0
		for _, v109 in ipairs(v_u_1.StoryAtlas.Rates(v_u_106, p_u_61, v_u_64, p107)) do
			v108 = v108 + v109
		end
		return v108
	end)
	v_u_11(v_u_63, "Rule", v62 and "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\185\132\224\184\148\224\185\137\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 100% \224\185\131\224\184\138\224\185\137\224\184\158\224\184\178\224\184\170\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148\224\184\149\224\184\177\224\184\167\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167 \224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\138\224\184\180\224\185\137\224\184\153\224\185\128\224\184\151\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161" or "Gear chance only, capped at 100%. Highest pass only. Same item count.", 30, 478, 868, 43, 16, v_u_10.gold, v_u_67)
	v_u_11(v_u_63, "Exclusions", v62 and "\224\185\132\224\184\161\224\185\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\157\224\184\177\224\184\153\224\184\163\224\185\137\224\184\178\224\184\162\224\185\129\224\184\165\224\184\176\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181 (Rift) \224\184\150\224\184\184\224\184\135\224\184\154\224\184\173\224\184\170\224\185\130\224\184\165\224\184\129 \224\184\171\224\184\181\224\184\154\224\184\129\224\184\180\224\184\165\224\184\148\224\185\140 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\173\224\184\181\224\185\128\224\184\167\224\184\153\224\184\149\224\185\140\n\224\185\128\224\184\163\224\184\149\224\184\170\224\184\184\224\185\136\224\184\161\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163 \224\185\132\224\184\130\224\185\136 \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135 \224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136 \224\185\129\224\184\165\224\184\176\224\185\128\224\184\158\224\184\138\224\184\163\224\185\128\224\184\151\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161" or "Excludes Nightmare and Abyss dungeons (Rift), world bags, guild chests and events.\nHunter pulls, eggs, medals, scrolls, keys and gems are unchanged.", 28, 519, 872, 76, 15, v_u_10.silver, v_u_67)
end
local v_u_111 = {
	{ "gems", "PAID GEMS", v_u_10.pink },
	{ "passes", "GAMEPASSES", v_u_10.gold },
	{ "skins", "SKINS", v_u_10.pink },
	{ "bundles", "BUNDLES", v_u_10.orange },
	{ "gifts", "MY GIFTS", v_u_10.cyan }
}
local v_u_112 = {}
local function v_u_144(p_u_113, p_u_114, p115, p116, p_u_117) -- name: buyDrops
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_58, (copy) v_u_9
	if p_u_113.previewState then
		p_u_113.gui:SetAttribute("QA_PurchaseBlocked", true)
		return
	elseif p_u_113.openingDropPass or p_u_113.pendingDropUpgrade then
		p_u_113:Toast("PLEASE WAIT FOR YOUR CURRENT REQUEST")
		return
	else
		local v118 = p_u_114.key
		local v_u_119
		if v_u_6.PassCovered(p_u_113.p, v118) then
			v_u_119 = "owned"
		else
			local v120 = v_u_6.DropOffer(p_u_113.p)
			v_u_119 = v120 ~= "full" and (v118 ~= "drops3" or v120 ~= "upgrade") and "checking" or v120
		end
		if v_u_119 == "owned" then
			p_u_113:Toast("YOU ALREADY HAVE THIS PASS")
			return
		elseif v_u_119 == "checking" or p115 and p115 ~= v_u_119 then
			p_u_113:Toast("CHECKING YOUR PASSES / TRY AGAIN SHORTLY")
			return
		else
			local function v_u_125() -- name: eligible
				-- upvalues: (copy) p_u_117, (copy) p_u_113, (copy) p_u_114, (ref) v_u_6, (copy) v_u_119, (ref) v_u_4
				if p_u_117 and not (p_u_113.overlay and p_u_117:IsDescendantOf(p_u_113.overlay)) then
					return false
				end
				if not p_u_113.previewState then
					local v121 = p_u_113
					local v122 = p_u_114.key
					local v123
					if v_u_6.PassCovered(v121.p, v122) then
						v123 = "owned"
					else
						local v124 = v_u_6.DropOffer(v121.p)
						v123 = v124 ~= "full" and (v122 ~= "drops3" or v124 ~= "upgrade") and "checking" or v124
					end
					if v123 == v_u_119 then
						if p_u_113.paidRandomAllowed ~= true then
							p_u_113:Toast("THIS PASS IS UNAVAILABLE FOR THIS ACCOUNT", true)
							return false
						end
						if v_u_4.salesEnabled then
							return true
						end
						p_u_113:Toast("THIS PASS IS NOT ON SALE YET")
						return false
					end
				end
				return false
			end
			if v_u_125() then
				local v126 = v_u_119 == "upgrade"
				local v_u_127
				if v126 then
					v_u_127 = v_u_4.dropUpgrade
				else
					v_u_127 = p_u_114
				end
				p_u_113.openingDropPass = true
				local v128 = v_u_58(v_u_127, v126 and Enum.InfoType.Product or Enum.InfoType.GamePass)
				p_u_113.openingDropPass = nil
				if v_u_125() then
					if v128 then
						if p116 and p116 ~= v128 then
							p_u_113:Shop("passes", p_u_114.key)
							return
						else
							local v_u_129 = game.Players.LocalPlayer
							if v126 then
								p_u_113.openingDropPass = true
								p_u_113:Request("DropUpgrade", {}, function(p_u_130)
									-- upvalues: (copy) p_u_113, (copy) v_u_125, (ref) v_u_4, (ref) v_u_9, (copy) v_u_129, (ref) v_u_127
									p_u_113.openingDropPass = nil
									if v_u_125() and not p_u_113.pendingDropUpgrade then
										if p_u_130 and (p_u_130.token and p_u_130.product == v_u_4.dropUpgrade.id) then
											p_u_113.pendingDropUpgrade = p_u_130.token
											local v_u_131 = nil
											local function v132() -- name: release
												-- upvalues: (ref) v_u_131, (ref) p_u_113, (copy) p_u_130
												if v_u_131 then
													v_u_131:Disconnect()
													v_u_131 = nil
												end
												if p_u_113.pendingDropUpgrade == p_u_130.token then
													p_u_113.pendingDropUpgrade = nil
												end
											end
											v_u_131 = v_u_9.PromptProductPurchaseFinished:Connect(function(p133, p134, p135)
												-- upvalues: (ref) v_u_129, (ref) v_u_127, (ref) v_u_131, (ref) p_u_113, (copy) p_u_130
												if p133 == v_u_129.UserId and p134 == v_u_127.id then
													v_u_131:Disconnect()
													v_u_131 = nil
													if not p135 then
														if v_u_131 then
															v_u_131:Disconnect()
															v_u_131 = nil
														end
														if p_u_113.pendingDropUpgrade == p_u_130.token then
															p_u_113.pendingDropUpgrade = nil
														end
														if p_u_130 and p_u_130.token then
															p_u_113:Request("DropUpgradeCancel", {
																["token"] = p_u_130.token
															})
														end
													end
												end
											end)
											task.delay(180, v132)
											local v136 = v_u_9.PromptProductPurchase
											local v137 = v_u_9
											local v138 = v_u_129
											local v139 = v_u_127.id
											if not pcall(v136, v137, v138, v139) then
												if v_u_131 then
													v_u_131:Disconnect()
													v_u_131 = nil
												end
												if p_u_113.pendingDropUpgrade == p_u_130.token then
													p_u_113.pendingDropUpgrade = nil
												end
												if p_u_130 and p_u_130.token then
													p_u_113:Request("DropUpgradeCancel", {
														["token"] = p_u_130.token
													})
												end
												p_u_113:Toast("PURCHASE COULD NOT OPEN", true)
											end
										else
											if p_u_130 and p_u_130.token then
												p_u_113:Request("DropUpgradeCancel", {
													["token"] = p_u_130.token
												})
											end
											p_u_113:Toast("PURCHASE COULD NOT OPEN", true)
										end
									else
										if p_u_130 and p_u_130.token then
											p_u_113:Request("DropUpgradeCancel", {
												["token"] = p_u_130.token
											})
										end
										return
									end
								end, function(p140)
									-- upvalues: (copy) p_u_113
									p_u_113.openingDropPass = nil
									p_u_113:Toast(p140, true)
								end)
							else
								local v141 = v_u_9.PromptGamePassPurchase
								local v142 = v_u_9
								local v143 = p_u_114.id
								if not pcall(v141, v142, v_u_129, v143) then
									p_u_113:Toast("PURCHASE COULD NOT OPEN", true)
								end
							end
						end
					else
						p_u_113:Toast("THIS PASS IS NOT ON SALE YET")
						return
					end
				else
					return
				end
			else
				return
			end
		end
	end
end
local function v_u_154(p_u_145, p_u_146, p147, p_u_148, p_u_149) -- name: price
	-- upvalues: (copy) v_u_9
	p_u_145.shopPrices = p_u_145.shopPrices or {}
	local v150 = p_u_145.shopPrices[p_u_146]
	if not v150 then
		task.spawn(function()
			-- upvalues: (ref) v_u_9, (copy) p_u_146, (copy) p_u_148, (copy) p_u_145, (copy) p_u_149
			local function v151()
				-- upvalues: (ref) v_u_9, (ref) p_u_146, (ref) p_u_148
				return v_u_9:GetProductInfoAsync(p_u_146, p_u_148)
			end
			local v152, v153 = pcall(v151)
			if v152 and v153.PriceInRobux then
				p_u_145.shopPrices[p_u_146] = v153.PriceInRobux
				if p_u_149 and p_u_149.Parent then
					p_u_149.Text = "R$ " .. v153.PriceInRobux
				end
			end
		end)
	end
	return v150 or p147
end
local function v_u_188(p_u_155, p_u_156, p_u_157, p158) -- name: dropCard
	-- upvalues: (copy) v_u_35, (copy) v_u_1, (copy) v_u_6, (copy) v_u_11, (copy) v_u_12, (copy) v_u_110, (copy) v_u_10, (copy) v_u_48, (copy) v_u_4, (copy) v_u_58, (copy) v_u_2
	local v_u_159 = p_u_155.gui:GetAttribute("ThaiText")
	local v160 = v_u_35[p_u_157.key]
	local v161 = v_u_159 and "\224\184\148\224\184\163\224\184\173\224\184\155 \195\151" .. v160 or "\195\151" .. v160 .. " DROPS"
	local v162 = (p_u_155.gearDropRules or v_u_1.GearDropDefaults).raidBoss
	local v163 = v_u_1.DropMultiplier(p_u_155.p)
	local v164 = v_u_1.DropPercent
	local v165 = v162 * v163
	local v166 = v164((math.min(1, v165)))
	if v163 < v160 and not v_u_6.PassCovered(p_u_155.p, p_u_157.key) then
		local v167 = v_u_1.DropPercent
		local v168 = v162 * v160
		v166 = v166 .. " \226\134\146 " .. v167((math.min(1, v168)))
	end
	local v169 = v_u_159 and "\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\171\224\184\165\224\184\178\224\184\162\224\185\130\224\184\171\224\184\161\224\184\148 \224\185\128\224\184\138\224\185\136\224\184\153 \224\185\128\224\184\163\224\184\148 " .. v166 or "Gear in multiple modes, e.g. raid " .. v166
	v_u_11(p_u_156, "PassName", v161, 126, 8, 155, 40, 20, p158, Enum.TextXAlignment.Left)
	v_u_12(p_u_156, "DropRates_" .. p_u_157.key, v_u_159 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149" or "RATES", 284, 8, 110, 38, function()
		-- upvalues: (ref) v_u_110, (copy) p_u_155, (copy) p_u_157
		v_u_110(p_u_155, function()
			-- upvalues: (ref) p_u_155, (ref) p_u_157
			p_u_155:Shop("passes", p_u_157.key)
		end, 1)
	end, v_u_10.blue, 16)
	v_u_11(p_u_156, "PassDescription", v169, 126, 48, 268, 44, 15, v_u_10.silver, Enum.TextXAlignment.Left)
	v_u_11(p_u_156, "DropNotice", v_u_159 and "\195\1513 \224\185\129\224\184\151\224\184\153 \195\1512 \224\185\132\224\184\161\224\185\136\224\184\151\224\184\154\224\185\128\224\184\155\224\185\135\224\184\153 \195\1515 \224\184\171\224\184\163\224\184\183\224\184\173 \195\1516" or "\195\1513 replaces \195\1512. No stacking to \195\1515 or \195\1516.", 126, 92, 265, 41, 15, v_u_10.gold, Enum.TextXAlignment.Left)
	local v170 = p_u_157.key
	local v171
	if v_u_6.PassCovered(p_u_155.p, v170) then
		v171 = "owned"
	else
		local v172 = v_u_6.DropOffer(p_u_155.p)
		v171 = v172 ~= "full" and (v170 ~= "drops3" or v172 ~= "upgrade") and "checking" or v172
	end
	local v_u_173 = p_u_155.previewState and v171 == "checking" and (v_u_6.PassCovered(p_u_155.p, "drops") and "upgrade" or "full") or v171
	local v174 = v_u_48
	local v175 = p_u_156
	local v176
	if v_u_173 == "upgrade" then
		v176 = v_u_4.dropUpgrade or nil
	else
		v176 = nil
	end
	v174(v175, p_u_157, v176, 12, 22, 106)
	local v_u_177 = nil
	local v_u_178 = v_u_12(p_u_156, "BuyPass_" .. p_u_157.key, "...", 14, 140, 218, 54, function()
		-- upvalues: (ref) v_u_177, (copy) p_u_155, (copy) p_u_157, (ref) v_u_173, (copy) p_u_156
		if v_u_177 then
			p_u_155:BuyPassKey(p_u_157.key, v_u_173, v_u_177, p_u_156)
		end
	end, v_u_10.line, 18)
	v_u_178.Interactable = false
	if v_u_173 == "owned" then
		local v179
		if v160 == 2 and v_u_1.DropMultiplier(p_u_155.p) == 3 then
			v179 = v_u_159 and "\224\185\131\224\184\138\224\185\137 \195\1513 \224\184\173\224\184\162\224\184\185\224\185\136" or "\195\1513 ACTIVE"
		else
			v179 = v_u_159 and "\224\184\161\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167" or "OWNED"
		end
		v_u_178.Text = v179
	elseif v_u_173 == "checking" then
		v_u_178.Text = v_u_159 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140" or "CHECKING PASSES"
	elseif p_u_155.previewState or p_u_155.paidRandomAllowed == true then
		local v_u_180 = v_u_173 == "upgrade"
		local v_u_181
		if v_u_180 then
			v_u_181 = v_u_4.dropUpgrade
		else
			v_u_181 = p_u_157
		end
		task.spawn(function()
			-- upvalues: (copy) p_u_155, (ref) v_u_177, (ref) v_u_181, (ref) v_u_58, (copy) v_u_180, (copy) v_u_178, (copy) v_u_159, (copy) p_u_157, (ref) v_u_6, (ref) v_u_173, (ref) v_u_4, (ref) v_u_2, (ref) v_u_10
			if p_u_155.previewState then
				local v182 = v_u_181
				if v182 then
					v182 = v_u_181.robux
				end
				v_u_177 = v182
			else
				v_u_177 = v_u_58(v_u_181, v_u_180 and Enum.InfoType.Product or Enum.InfoType.GamePass)
			end
			if v_u_178.Parent then
				if v_u_177 then
					if not p_u_155.previewState then
						local v183 = p_u_155
						local v184 = p_u_157.key
						local v185
						if v_u_6.PassCovered(v183.p, v184) then
							v185 = "owned"
						else
							local v186 = v_u_6.DropOffer(v183.p)
							v185 = v186 ~= "full" and (v184 ~= "drops3" or v186 ~= "upgrade") and "checking" or v186
						end
						if v185 ~= v_u_173 or (p_u_155.paidRandomAllowed ~= true or not v_u_4.salesEnabled) then
							v_u_177 = nil
							v_u_178.Text = v_u_159 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "UNAVAILABLE"
							return
						end
					end
					v_u_178.Text = (v_u_180 and (v_u_159 and "\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148 " or "UPGRADE ") or "") .. "R$ " .. v_u_177
					v_u_178.Interactable = true
					v_u_2.PaintButton(v_u_178, v_u_10.green)
				else
					v_u_178.Text = v_u_159 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\178\224\184\162" or "OFF SALE"
				end
			else
				return
			end
		end)
	else
		v_u_178.Text = v_u_159 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "UNAVAILABLE"
	end
	local v_u_187 = "gp_" .. p_u_157.key
	if v_u_6.Find(v_u_4.gifts, v_u_187) then
		v_u_12(p_u_156, "GiftPass_" .. p_u_157.key, v_u_159 and "\224\184\170\224\185\136\224\184\135\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141" or "GIFT", 244, 140, 150, 54, function()
			-- upvalues: (copy) p_u_155, (copy) v_u_187
			p_u_155:Gift(v_u_187)
		end, v_u_10.pink, 18)
	end
end
local v189 = {}
for _, v190 in ipairs(v_u_111) do
	v_u_112[v190[1]] = true
end
local function v_u_207(p_u_191, p192, p_u_193, p194) -- name: tabs
	-- upvalues: (copy) v_u_1, (copy) v_u_111, (copy) v_u_12, (copy) v_u_10, (copy) v_u_7
	local v195 = v_u_1.HasPass(p_u_191.p, "vip")
	local v196 = #v_u_111 + (v195 and 1 or 0)
	local v197 = (p194 - 40) / v196
	local v198 = math.floor(v197)
	for v199, v_u_200 in ipairs(v_u_111) do
		local v_u_201 = v_u_12(p192, "RobuxShopTab_" .. v_u_200[1], v_u_200[2], 24 + (v199 - 1) * v198, 52, v198 - 8, 48, function()
			-- upvalues: (copy) v_u_200, (copy) p_u_193, (copy) p_u_191
			if v_u_200[1] ~= p_u_193 then
				p_u_191:Shop(v_u_200[1])
			end
		end, p_u_193 == v_u_200[1] and v_u_200[3] or v_u_10.line, 16)
		if v_u_200[1] ~= "gifts" then
			continue
		end
		local function v203() -- name: caption
			-- upvalues: (copy) p_u_191, (copy) v_u_201
			local v202 = p_u_191.gui:GetAttribute("ThaiText")
			if v202 then
				v202 = p_u_191.gui.AbsoluteSize.Y < 550
			end
			v_u_201.Text = v202 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141" or "MY GIFTS"
		end
		local v_u_204 = p_u_191.gui:GetAttributeChangedSignal("ThaiText"):Connect(v203)
		local v_u_205 = p_u_191.gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(v203)
		v_u_201.Destroying:Once(function()
			-- upvalues: (copy) v_u_204, (copy) v_u_205
			v_u_204:Disconnect()
			v_u_205:Disconnect()
		end)
		local v206 = p_u_191.gui:GetAttribute("ThaiText")
		if v206 then
			v206 = p_u_191.gui.AbsoluteSize.Y < 550
		end
		v_u_201.Text = v206 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141" or "MY GIFTS"
	end
	v_u_7.Bind(p_u_191, p192:FindFirstChild("RobuxShopTab_gifts"), "vouchers", 20, -8, 7)
	if v195 then
		v_u_12(p192, "VipDaily", "VIP DAILY GIFT", #v_u_111 * v198 + 24, 52, v198 - 8, 48, function()
			-- upvalues: (copy) p_u_191, (copy) p_u_193
			p_u_191:Request("VipDaily", {}, function()
				-- upvalues: (ref) p_u_191, (ref) p_u_193
				p_u_191:Shop(p_u_193)
			end)
		end, v_u_10.gold, 15)
		v_u_7.Bind(p_u_191, p192:FindFirstChild("VipDaily"), "vipDaily", 20, -8, 7)
	end
end
local function v_u_234(p_u_208, p209, p_u_210, p_u_211, p_u_212) -- name: skinActions
	-- upvalues: (copy) v_u_1, (copy) v_u_12, (copy) v_u_3, (copy) v_u_10, (copy) v_u_6, (copy) v_u_4, (copy) v_u_34, (copy) v_u_9, (copy) v_u_2
	local v_u_213 = p_u_208.gui:GetAttribute("ThaiText")
	local v_u_214 = v_u_1.HunterLooks[p_u_211]
	local v215 = v_u_1.CanUseLook(p_u_208.p, p_u_211)
	local v216 = p_u_211 == "kangwoo"
	local v217 = p_u_208.p.heroes[p_u_211]
	local v_u_218 = v_u_1.HunterLook(p_u_208.p, p_u_211) ~= nil
	local v219 = p209 and 546 or 658
	local v220 = p209 and 198 or 268
	if v215 then
		local v221
		if v217 then
			if v_u_218 then
				v221 = v_u_213 and "\224\184\150\224\184\173\224\184\148\224\184\170\224\184\129\224\184\180\224\184\153" or "REMOVE SKIN"
			else
				v221 = v_u_213 and "\224\185\131\224\184\170\224\185\136\224\184\170\224\184\129\224\184\180\224\184\153" or "EQUIP SKIN"
			end
		elseif v216 then
			v221 = v_u_213 and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\130\224\184\173\224\184\132\224\184\177\224\184\135\224\184\173\224\184\185\224\184\129\224\185\136\224\184\173\224\184\153" or "OH KANG-WOO REQUIRED"
		else
			v221 = v_u_213 and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\128\224\184\173\224\184\153\224\184\163\224\184\180\224\184\167\224\184\129\224\185\136\224\184\173\224\184\153" or "ENRYU REQUIRED"
		end
		v_u_12(p_u_210, "Wear_" .. p_u_211, v221, 24, 514, p209 and 252 or 306, 65, v217 and (function()
			-- upvalues: (copy) p_u_208, (copy) p_u_211, (copy) v_u_218, (ref) v_u_3, (copy) p_u_210, (copy) p_u_212
			if not p_u_208.busy then
				p_u_208:Request("HunterLook", {
					["key"] = p_u_211,
					["equip"] = not v_u_218
				}, v_u_3.WhileVisible(p_u_208, p_u_210, p_u_212))
			end
		end or nil) or nil, not v217 and v_u_10.line or (v_u_218 and v_u_10.red or v_u_10.green), 17).Interactable = v217 ~= nil
		v_u_12(p_u_210, "ChooseSkinFrame", v_u_213 and "\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\129\224\184\163\224\184\173\224\184\154" or "CHANGE FRAME", p209 and 288 or 342, 514, p209 and 246 or 304, 65, function()
			-- upvalues: (copy) p_u_208, (copy) p_u_212
			p_u_208:ProfileFrames({
				["id"] = p_u_208.p.userId
			}, nil, p_u_212)
		end, v_u_10.purple, 17)
	else
		local v_u_222 = v_u_6.Find(v_u_4.passes, v_u_214.pass)
		local v223 = v_u_6.PassUnknown(p_u_208.p, v_u_214.pass)
		local v_u_224 = v_u_12(p_u_210, v216 and "BuySatan" or "BuyOni", "...", 24, 514, v219 - 36, 65, function()
			-- upvalues: (copy) p_u_208, (copy) v_u_214
			p_u_208:BuyPassKey(v_u_214.pass)
		end, v_u_10.line, 19)
		local v225 = v_u_34(v_u_224, v_u_222.art, 10, 0, 44)
		v225.AnchorPoint = Vector2.new(0, 0.5)
		v225.Position = UDim2.new(0, 10, 0.5, 0)
		v225.ZIndex = v_u_224.ZIndex + 3
		v_u_224.Interactable = false
		if v223 then
			v_u_224.Text = v_u_213 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140" or "CHECKING PASS"
		elseif v_u_4.salesEnabled then
			if p_u_208.previewState then
				v_u_224.Text = "R$ " .. v_u_222.robux
			else
				task.spawn(function()
					-- upvalues: (ref) v_u_9, (copy) v_u_222, (copy) v_u_224, (copy) v_u_213, (ref) v_u_2, (ref) v_u_10
					local v226 = v_u_9.GetProductInfoAsync
					local v227 = v_u_9
					local v228 = v_u_222.id
					local v229 = Enum.InfoType.GamePass
					local v230, v231 = pcall(v226, v227, v228, v229)
					if v_u_224.Parent then
						if v230 and (v231 and (v231.IsForSale and v231.PriceInRobux)) then
							v_u_224.Text = (v_u_213 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\170\224\184\129\224\184\180\224\184\153\224\185\129\224\184\165\224\184\176\224\184\129\224\184\163\224\184\173\224\184\154" or "BUY SKIN + FRAME") .. "   R$ " .. v231.PriceInRobux
							v_u_2.PaintButton(v_u_224, v_u_10.green)
							v_u_224.Interactable = true
						else
							v_u_224.Text = v230 and "OFF SALE" or (v_u_213 and "\224\184\165\224\184\173\224\184\135\224\185\128\224\184\155\224\184\180\224\184\148\224\184\163\224\185\137\224\184\178\224\184\153\224\185\131\224\184\171\224\184\161\224\185\136" or "REOPEN SHOP TO RETRY")
						end
					else
						return
					end
				end)
			end
		else
			v_u_224.Text = "OFF SALE"
		end
	end
	local v232 = v_u_12(p_u_210, v216 and "GiftSatan" or "GiftOni", v_u_213 and "\224\184\170\224\185\136\224\184\135\224\184\129\224\184\180\224\185\138\224\184\159" or "GIFT", v219, 514, v220, 65, function()
		-- upvalues: (copy) p_u_208, (copy) v_u_214
		p_u_208.shopPage = "skins"
		p_u_208.duoPack = v_u_214.pass
		p_u_208:Gift("gp_" .. v_u_214.pass)
	end, v_u_10.pink, 19)
	local v233 = v_u_34(v232, v216 and 17 or 13, 9, 0, 44)
	v233.AnchorPoint = Vector2.new(0, 0.5)
	v233.Position = UDim2.new(0, 9, 0.5, 0)
	v233.ZIndex = v232.ZIndex + 3
	if p209 then
		v_u_12(p_u_210, "DoneLooks", v_u_213 and "\224\184\129\224\184\165\224\184\177\224\184\154" or "BACK", 756, 514, 170, 65, p209, v_u_10.blue, 19)
	end
end
local function v_u_244(p_u_235, p_u_236, p237) -- name: inferno
	-- upvalues: (copy) v_u_3, (copy) v_u_11, (copy) v_u_10, (copy) v_u_13, (copy) v_u_2, (copy) v_u_234
	local v238 = p_u_235.gui:GetAttribute("ThaiText")
	local v239 = p237 or v_u_3.Page(p_u_235, "OH KANG-WOO   /   SATAN", 950, 602, p_u_236)
	p_u_235.modalPage = "satan_look"
	p_u_235.satanBack = p_u_236
	local v240 = Enum.TextXAlignment.Center
	if not p237 then
		v_u_11(v239, "Cosmetic", v238 and "\224\184\170\224\184\129\224\184\180\224\184\153\224\184\150\224\184\178\224\184\167\224\184\163 / \224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140" or "PERMANENT DIVINE SKIN", 24, 45, 902, 44, 20, v_u_10.gold, v240)
	end
	local v241 = v_u_13(v239, "Look_kangwoo", 24, 92, 504, 410, Color3.fromHex("ef3756"))
	v241.Parent.BackgroundColor3 = Color3.fromHex("180b18")
	v241.ClipsDescendants = true
	local v242 = p_u_235.p.heroes.kangwoo and p_u_235.p.settings.fx
	if v242 then
		v242 = not p_u_235.p.settings.dataSaver
	end
	v_u_2.AnimatedPortrait(v241, "kangwoo", 120, 50, 264, false, v242, false, "kangwoo").Name = "SatanCostume"
	v_u_11(v241, "Style", "DIVINE   /   SATAN", 13, 8, 478, 40, 23, v_u_10.gold, v240)
	v_u_11(v241, "Scope", v238 and "\224\184\170\224\184\129\224\184\180\224\184\153\224\184\150\224\184\178\224\184\167\224\184\163 \224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\130\224\184\173\224\184\132\224\184\177\224\184\135\224\184\173\224\184\185\224\184\150\224\184\182\224\184\135\224\184\136\224\184\176\224\185\131\224\184\170\224\185\136\224\185\132\224\184\148\224\185\137\n\224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163" or "PERMANENT SKIN FOR OH KANG-WOO\nREQUIRES OH KANG-WOO. HUNTER NOT INCLUDED.", 13, 323, 478, 68, 16, v_u_10.silver, v240)
	local v243 = v_u_13(v239, "SatanFrame", 542, 92, 384, 410, v_u_10.gold)
	v243.Parent.BackgroundColor3 = Color3.fromHex("180e1c")
	v_u_2.SkinFrame(v243, "kangwoo", 59, 13, 266, false, false)
	v_u_11(v243, "FrameLabel", v238 and "\224\184\129\224\184\163\224\184\173\224\184\154\224\185\128\224\184\158\224\184\165\224\184\180\224\184\135\224\185\130\224\184\165\224\184\129\224\184\177\224\184\153\224\184\149\224\184\163\224\185\140" or "CRIMSON INFERNO FRAME", 16, 275, 352, 40, 19, v_u_10.gold, v240)
	v_u_11(v243, "EffectScope", v238 and "\224\185\131\224\184\138\224\185\137\224\184\129\224\184\163\224\184\173\224\184\154\224\185\132\224\184\148\224\185\137\224\184\129\224\184\177\224\184\154\224\184\151\224\184\184\224\184\129\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163 \224\184\170\224\184\129\224\184\180\224\184\153\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\160\224\184\178\224\184\158\224\185\129\224\184\165\224\184\176\224\185\128\224\184\170\224\184\181\224\184\162\224\184\135\224\185\130\224\184\148\224\184\162\224\185\132\224\184\161\224\185\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135" or "Use the frame with any portrait. The skin changes visuals and sound only.", 23, 316, 338, 70, 15, v_u_10.silver, v240)
	v_u_234(p_u_235, p_u_236, v239, "kangwoo", function()
		-- upvalues: (copy) p_u_235, (copy) p_u_236
		p_u_235:DuoLooks(p_u_236, "kangwoo")
	end)
end
local function v_u_272(p_u_245, p_u_246, p247) -- name: midnight
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_11, (copy) v_u_10, (copy) v_u_13, (copy) v_u_2, (copy) v_u_234
	local v248 = v_u_1.HunterLooks.enryu
	local v249 = require(script.Parent.OniAssets)
	local v250 = p_u_245.gui:GetAttribute("ThaiText")
	local v251 = p_u_245.p.heroes.enryu
	local function v252() -- name: refresh
		-- upvalues: (copy) p_u_245, (copy) p_u_246
		p_u_245:DuoLooks(p_u_246, "enryu")
	end
	local v253 = p247 or v_u_3.Page(p_u_245, v250 and "\224\185\128\224\184\173\224\184\153\224\184\163\224\184\180\224\184\167 / \224\185\130\224\184\173\224\184\153\224\184\180\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\135\224\184\132\224\184\183\224\184\153" or "ENRYU / " .. v248.title, 950, 602, p_u_246)
	p_u_245.modalPage = "oni_look"
	p_u_245.oniBack = p_u_246
	local v254 = Enum.TextXAlignment.Center
	local v255 = Color3.fromHex(v248.color)
	if not p247 then
		v_u_11(v253, "Cosmetic", v250 and "\224\184\170\224\184\129\224\184\180\224\184\153\224\184\155\224\184\181\224\185\131\224\184\171\224\184\161\224\185\136 / \224\184\163\224\185\136\224\184\178\224\184\135\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\165\224\184\176\224\184\163\224\185\136\224\184\178\224\184\135\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135" or "NEW YEAR SKIN  /  BASE + AWAKENED", 24, 45, 902, 44, 20, v_u_10.gold, v254)
	end
	local v256 = v_u_13(v253, "Look_enryu", 24, 92, 504, 410, v255)
	v256.Parent.BackgroundColor3 = Color3.fromHex("200f21")
	v256.ClipsDescendants = true
	local v257 = v_u_2.Icon(v256, v249.Aura[1], 0, 1, 62, 502)
	v257.Name = "OniAura"
	v257.Size = UDim2.fromOffset(502, 282)
	local v258 = p_u_245.p.settings.fx
	if v258 then
		v258 = not p_u_245.p.settings.dataSaver
	end
	v_u_2.OniStrip(v257, v249.Aura, 40, 5, 200, 112, v258)
	local v259 = v_u_2.Portrait
	local v260 = "enryu"
	local v261 = 136
	local v262 = 61
	local v263 = 232
	local v264
	if v251 then
		v264 = v251.awake
	else
		v264 = v251
	end
	local v265 = v259(v256, v260, v261, v262, v263, v264, nil, nil, "enryu")
	v265.Name = "Costume"
	v265.ZIndex = v257.ZIndex + 1
	v_u_11(v256, "Style", v248.title, 13, 8, 478, 40, 23, v_u_10.gold, v254)
	v_u_11(v256, "Finish", v250 and "\224\184\170\224\184\129\224\184\180\224\184\153\224\184\150\224\184\178\224\184\167\224\184\163\224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\173\224\184\135\224\184\163\224\185\136\224\184\178\224\184\135 \224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\128\224\184\173\224\184\153\224\184\163\224\184\180\224\184\167\224\184\150\224\184\182\224\184\135\224\184\136\224\184\176\224\185\131\224\184\170\224\185\136\224\185\132\224\184\148\224\185\137\n\224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163" or "PERMANENT SKIN FOR BOTH FORMS\nREQUIRES ENRYU. HUNTER NOT INCLUDED.", 13, 326, 478, 67, 16, v_u_10.silver, v254)
	local v266 = v_u_13(v253, "OniFrame", 542, 92, 384, 410, v_u_10.gold)
	v266.Parent.BackgroundColor3 = Color3.fromHex("180e1c")
	local v267 = v_u_2.SkinFrame
	local v268 = "enryu"
	local v269 = 59
	local v270 = 13
	local v271 = 266
	if v251 then
		v251 = v251.awake
	end
	v267(v266, v268, v269, v270, v271, v251, false)
	v_u_11(v266, "FrameLabel", v250 and "\224\184\129\224\184\163\224\184\173\224\184\154\224\184\171\224\184\173\224\184\129\224\185\130\224\184\155\224\184\163\224\184\162\224\184\155\224\184\163\224\184\178\224\184\162" or "SPEARFALL FRAME", 16, 275, 352, 40, 19, v_u_10.gold, v254)
	v_u_11(v266, "EffectScope", v250 and "\224\185\128\224\184\173\224\184\159\224\185\128\224\184\159\224\184\129\224\184\149\224\185\140\224\185\129\224\184\165\224\184\176\224\185\128\224\184\170\224\184\181\224\184\162\224\184\135\224\185\131\224\184\171\224\184\161\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\129\224\184\180\224\184\165 \224\184\173\224\184\177\224\184\165\224\184\149\224\184\180 \224\185\129\224\184\165\224\184\176\224\184\132\224\184\173\224\184\161\224\185\130\224\184\154 12 \224\184\138\224\184\184\224\184\148 \224\184\158\224\184\165\224\184\177\224\184\135\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\185\128\224\184\151\224\185\136\224\184\178\224\185\128\224\184\148\224\184\180\224\184\161" or "Skill, ultimate and 12 team-up effects with sound. Combat stats stay the same.", 23, 316, 338, 70, 15, v_u_10.silver, v254)
	v_u_234(p_u_245, p_u_246, v253, "enryu", v252)
end
function v189.Attach(p273) -- name: Attach
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_244, (copy) v_u_272, (copy) v_u_1, (copy) v_u_6, (copy) v_u_3, (copy) v_u_207, (copy) v_u_12, (copy) v_u_10, (copy) v_u_34, (copy) v_u_11, (copy) v_u_13, (copy) v_u_2, (copy) v_u_9, (copy) v_u_35, (copy) v_u_144, (copy) v_u_112, (copy) v_u_14, (copy) v_u_154, (copy) v_u_188, (copy) v_u_7, (copy) v_u_48, (copy) v_u_110, (copy) v_u_58
	function p273.LuckyShop(p_u_274, p275) -- name: LuckyShop
		-- upvalues: (ref) v_u_5, (ref) v_u_4
		v_u_5.Open(p_u_274, p275 or function()
			-- upvalues: (copy) p_u_274, (ref) v_u_4
			p_u_274:Shop("passes", v_u_4.lucky.key)
		end)
	end
	function p273.DuoLooks(p_u_276, p_u_277, p_u_278, p_u_279) -- name: DuoLooks
		-- upvalues: (ref) v_u_244, (ref) v_u_272, (ref) v_u_1, (ref) v_u_6, (ref) v_u_4, (ref) v_u_3, (ref) v_u_207, (ref) v_u_12, (ref) v_u_10, (ref) v_u_34, (ref) v_u_11, (ref) v_u_13, (ref) v_u_2, (ref) v_u_9
		if p_u_277 and (p_u_278 == "kangwoo" or p_u_279 == "satan") then
			return v_u_244(p_u_276, p_u_277)
		end
		if p_u_277 and (p_u_278 == "enryu" or p_u_279 == "oni") then
			return v_u_272(p_u_276, p_u_277)
		end
		local v280 = not p_u_277
		if v280 then
			p_u_276.shopPage = "skins"
		end
		local v281
		if p_u_278 then
			v281 = v_u_1.HunterLooks[p_u_278]
		else
			v281 = p_u_278
		end
		if not p_u_279 then
			if v281 then
				p_u_279 = v281.pass or "duoSkin"
			else
				p_u_279 = v280 and p_u_276.duoPack or (v280 and "oni" or "crownDuo")
			end
		end
		p_u_276.duoPack = p_u_279
		local v282 = p_u_279 == "crownDuo"
		local v_u_283 = v_u_6.Find(v_u_4.passes, p_u_279)
		local v_u_284 = "gp_" .. p_u_279
		local v_u_285 = v_u_1.HasPass(p_u_276.p, v_u_283.key)
		local v_u_286 = v_u_3.Page(p_u_276, v280 and "SHOP" or v_u_283.name, 950, v280 and 664 or 602, p_u_277)
		if v280 then
			v_u_207(p_u_276, v_u_286, "skins", 950)
			v_u_286 = v_u_3.Frame(v_u_286, "SkinShelf", 0, 62, 950, 602)
		end
		p_u_276.modalPage = "duo_looks"
		p_u_276.duoBack = p_u_277
		local v_u_287 = Enum.TextXAlignment.Center
		if v280 then
			for v288, v_u_289 in ipairs({
				"satan",
				"oni",
				"crownDuo",
				"duoSkin"
			}) do
				local v290 = v_u_6.Find(v_u_4.passes, v_u_289)
				local v291 = 24 + (v288 - 1) * 228
				local v292
				if v_u_289 == "satan" then
					v292 = p_u_276.gui:GetAttribute("ThaiText") and "\224\185\130\224\184\173\224\184\132\224\184\177\224\184\135\224\184\173\224\184\185 / \224\184\139\224\184\178\224\184\149\224\184\178\224\184\153" or "KANG-WOO / SATAN"
				elseif v_u_289 == "oni" then
					v292 = p_u_276.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\173\224\184\153\224\184\163\224\184\180\224\184\167 / \224\185\130\224\184\173\224\184\153\224\184\180" or "ENRYU / ONI"
				else
					v292 = v290.name
				end
				local v293 = v_u_12(v_u_286, "DuoTab_" .. v_u_289, v292, v291, 43, 218, 42, function()
					-- upvalues: (copy) p_u_279, (copy) v_u_289, (copy) p_u_278, (copy) p_u_276
					if p_u_279 ~= v_u_289 or p_u_278 then
						p_u_276:DuoLooks(nil, nil, v_u_289)
					end
				end, v_u_289 == p_u_279 and v_u_10.gold or v_u_10.line, 14)
				local v_u_294 = v_u_34(v293, v290.art, 6, 0, 30)
				v_u_294.ZIndex = v293.ZIndex + 3
				local v_u_295 = v293:IsA("TextButton") and v293 and v293 or v293:FindFirstChildWhichIsA("TextButton", true)
				if not v_u_295 then
					continue
				end
				local function v296() -- name: fitIcon
					-- upvalues: (copy) v_u_294, (copy) v_u_295
					v_u_294.Visible = v_u_295.AbsoluteSize.X - v_u_295.TextBounds.X >= 2 * (v_u_294.AbsoluteSize.X + 8)
				end
				v_u_295:GetPropertyChangedSignal("AbsoluteSize"):Connect(v296)
				v_u_295:GetPropertyChangedSignal("TextBounds"):Connect(v296)
				v_u_294:GetPropertyChangedSignal("AbsoluteSize"):Connect(v296)
				v_u_294.Visible = v_u_295.AbsoluteSize.X - v_u_295.TextBounds.X >= 2 * (v_u_294.AbsoluteSize.X + 8)
			end
		else
			v_u_11(v_u_286, "SkinRule", "BASE + AWAKENED  /  COSMETIC ONLY", 22, 45, 906, 39, 19, v_u_10.silver, v_u_287)
		end
		if p_u_279 == "satan" then
			return v_u_244(p_u_276, p_u_277, v_u_286)
		end
		if p_u_279 == "oni" then
			return v_u_272(p_u_276, p_u_277, v_u_286)
		end
		if type(p_u_278) == "string" then
			local v297 = v_u_1.HunterLooks[p_u_278]
			if not v297 then
				p_u_278 = v297
			end
		else
			p_u_278 = false
		end
		local function v315(p_u_298, p299) -- name: showHunter
			-- upvalues: (ref) v_u_1, (copy) p_u_276, (ref) v_u_13, (ref) v_u_286, (ref) v_u_10, (ref) v_u_11, (copy) v_u_287, (ref) v_u_2, (copy) v_u_285, (ref) v_u_12, (copy) p_u_278, (copy) p_u_277, (ref) v_u_3
			local v300 = v_u_1.HunterLooks[p_u_298]
			local v301 = Color3.fromHex(v300.color)
			local v_u_302 = v_u_1.HunterLook(p_u_276.p, p_u_298) ~= nil
			local v_u_303 = v_u_13(v_u_286, "Look_" .. p_u_298, 24 + (p299 - 1) * 458, 89, 442, 410, v301)
			v_u_303.BackgroundColor3 = v301:Lerp(v_u_10.bg, 0.92)
			v_u_11(v_u_303, "Style", v300.title, 8, 1, 414, 36, 24, v301, v_u_287)
			local v_u_304 = v_u_2.LookHalo(v_u_303, v300, 215, 159, 230)
			local v305 = v_u_2.Portrait(v_u_303, p_u_298, 100, 46, 230, false, nil, nil, p_u_298)
			v305.ZIndex = v_u_304.ZIndex + 1
			v305.Name = "Costume"
			v_u_2.SkinFrame(v_u_303, p_u_298, 318, 152, 108, false, false)
			v_u_11(v_u_303, "FrameLabel", "LEAD HUNTER FRAME", 290, 252, 145, 24, 11, v301, v_u_287)
			if v300.rim then
				if p_u_298 == "sage" then
					v_u_304.Position = UDim2.fromOffset(215, 154)
					v_u_304.Size = UDim2.fromOffset(298, 298)
					v305.Size = UDim2.fromOffset(200, 200)
					v305.Position = UDim2.fromOffset(115, 47)
				end
				if p_u_276.p.settings.fx then
					task.spawn(function()
						-- upvalues: (copy) v_u_304, (copy) v_u_303, (copy) p_u_298
						while v_u_304.Parent and v_u_303:IsDescendantOf(game) do
							local v306 = os.clock() * (p_u_298 == "sage" and 10 or 4)
							local v307 = math.floor(v306) % (p_u_298 == "sage" and 16 or 4)
							local v308 = v_u_304
							local v309 = Vector2.new
							local v310 = v307 % 4 * 256
							local v311 = v307 / 4
							v308.ImageRectOffset = v309(v310, math.floor(v311) * 256)
							task.wait(0.095)
						end
					end)
				end
			elseif p_u_276.p.settings.fx then
				local v312 = game:GetService("TweenService")
				local v313 = p_u_298 == "shadow" and ({
					["ImageTransparency"] = 0.32
				} or {
					["Rotation"] = -360
				}) or {
					["Rotation"] = -360
				}
				v312:Create(v_u_304, TweenInfo.new(p_u_298 == "shadow" and 1.6 or 32, p_u_298 == "shadow" and Enum.EasingStyle.Sine or Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, p_u_298 == "shadow"), v313):Play()
			end
			v_u_11(v_u_303, "Hunter", v_u_1.Heroes[p_u_298].name, 10, 275, 410, 39, 19, v_u_10.silver, v_u_287)
			local v314 = v_u_285
			if v314 then
				v314 = p_u_276.p.heroes[p_u_298]
			end
			v_u_12(v_u_303, "SkinDetails_" .. p_u_298, p_u_278 and "BACK TO SKINS" or "VIEW DETAILS", 19, 321, v_u_285 and 190 or 392, 64, function()
				-- upvalues: (ref) p_u_278, (ref) p_u_276, (ref) p_u_277, (copy) p_u_298
				if p_u_278 then
					p_u_276:DuoLooks(p_u_277)
				else
					p_u_276:DuoLooks(p_u_277, p_u_298)
				end
			end, v_u_10.blue, v_u_285 and 15 or 21)
			if v_u_285 then
				v_u_12(v_u_303, "Wear_" .. p_u_298, v314 and (v_u_302 and "REMOVE SKIN" or "EQUIP SKIN") or "HUNTER REQUIRED", 219, 321, 192, 64, v314 and (function()
					-- upvalues: (ref) p_u_276, (copy) p_u_298, (copy) v_u_302, (ref) v_u_3, (copy) v_u_303, (ref) p_u_277, (ref) p_u_278
					p_u_276:Request("HunterLook", {
						["key"] = p_u_298,
						["equip"] = not v_u_302
					}, v_u_3.WhileVisible(p_u_276, v_u_303, function()
						-- upvalues: (ref) p_u_276, (ref) p_u_277, (ref) p_u_278
						p_u_276:DuoLooks(p_u_277, p_u_278)
					end))
				end or nil) or nil, not v314 and v_u_10.line or (v_u_302 and v_u_10.red or v_u_10.green), 16)
			end
		end
		if p_u_278 then
			v315(p_u_278, 1)
			local v316 = p_u_278 == "shadow"
			local v317 = v_u_13(v_u_286, "SkinContents", 482, 89, 442, 410, v_u_10.gold)
			v_u_11(v317, "Contents", "WHAT YOU GET", 11, 7, 417, 38, 21, v_u_10.gold, v_u_287)
			v_u_11(v317, "PackRule", "ONE PURCHASE / 2 PERMANENT SKINS + 2 MATCHING FRAMES", 16, 46, 408, 51, 16, v_u_10.silver, v_u_287)
			local v318 = v_u_11
			local v319 = "NewVisual"
			local v320
			if v282 then
				v320 = p_u_278 == "gun" and "Black Rain punches and a golden gate." or "Golden cloud, white spirits and jade lightning."
			else
				v320 = v316 and "Crimson wings, twin blades and an eclipse finisher." or "Jade aura, a time dial and falling swords."
			end
			v318(v317, v319, v320, 16, 101, 408, 55, 17, v_u_10.gold, v_u_287)
			v_u_11(v317, "NewSound", v282 and "2,500 MOON GEMS ONCE PER ACCOUNT" or (v316 and "Hear paired slashes and a deep impact." or "Hear a ticking clock and a ringing blade."), 16, 157, 408, 46, 16, v_u_10.cyan, v_u_287)
			v_u_11(v317, "Scope", "New looks, effects and sound for attacks, skills and ultimates in both forms.", 16, 210, 408, 64, 15, v_u_10.silver, v_u_287)
			v_u_11(v317, "LeadRule", "Pick either frame for any hunter, even without equipping the skin.", 16, 276, 408, 60, 15, v_u_10.gold, v_u_287)
			v_u_11(v317, "Exclusions", "Hunters not included. Stats, damage and cutscenes stay the same.", 16, 340, 408, 56, 15, v_u_10.silver, v_u_287)
		else
			v315(v282 and "gun" or "shadow", 1)
			v315(v282 and "sage" or "regressor", 2)
		end
		if v_u_285 then
			v_u_12(v_u_286, "ChooseSkinFrame", "CHANGE FRAME", 24, 514, 301, 65, function()
				-- upvalues: (copy) p_u_276, (copy) p_u_277, (copy) p_u_278
				p_u_276:ProfileFrames({
					["id"] = p_u_276.p.userId
				}, nil, function()
					-- upvalues: (ref) p_u_276, (ref) p_u_277, (ref) p_u_278
					p_u_276:DuoLooks(p_u_277, p_u_278)
				end)
			end, v_u_10.purple, 20)
			v_u_11(v_u_286, "SkinHelp", v282 and "2,500 MOON GEMS ONCE PER ACCOUNT" or "USE FRAMES WITH ANY HUNTER", 337, 512, 352, 63, 16, v_u_10.gold, v_u_287)
			if v280 then
				v_u_12(v_u_286, "GiftDuo", "GIFT", 710, 514, 214, 65, function()
					-- upvalues: (copy) p_u_276, (copy) v_u_284
					p_u_276:Gift(v_u_284)
				end, v_u_10.pink, 20)
			else
				v_u_12(v_u_286, "DoneLooks", "DONE", 710, 514, 214, 65, p_u_277, v_u_10.green, 22)
			end
		else
			v_u_11(v_u_286, "Pack", v282 and "2 SKINS + 2 FRAMES + 2,500 MOON GEMS" or "2 SKINS + 2 FRAMES", 24, 507, 419, 36, v282 and 15 or 19, v_u_10.gold, v_u_287)
			v_u_11(v_u_286, "NoHunters", "HUNTERS NOT INCLUDED", 24, 543, 419, 34, 16, v_u_10.silver, v_u_287)
			local v_u_321 = false
			v_u_12(v_u_286, "GiftDuo", "GIFT", 462, 514, 195, 65, function()
				-- upvalues: (copy) p_u_276, (copy) v_u_284
				p_u_276:Gift(v_u_284)
			end, v_u_10.pink, 20)
			local v_u_322 = v_u_12(v_u_286, "BuyDuo", v282 and "R$ 459 / OFF SALE" or "OFF SALE", 675, 514, 249, 65, function()
				-- upvalues: (ref) v_u_321, (copy) p_u_276, (copy) v_u_283
				if v_u_321 then
					p_u_276:BuyPassKey(v_u_283.key)
				end
			end, v_u_10.line, v282 and 15 or 21)
			v_u_322.Interactable = false
			if not p_u_276.previewState and v_u_4.salesEnabled then
				task.spawn(function()
					-- upvalues: (ref) v_u_9, (copy) v_u_283, (copy) v_u_322, (ref) v_u_321, (ref) v_u_2, (ref) v_u_10
					local v323 = v_u_9.GetProductInfoAsync
					local v324 = v_u_9
					local v325 = v_u_283.id
					local v326 = Enum.InfoType.GamePass
					local v327, v328 = pcall(v323, v324, v325, v326)
					if v327 and (v_u_322.Parent and (v328 and (v328.IsForSale and v328.PriceInRobux))) then
						v_u_321 = true
						v_u_322.Interactable = true
						v_u_322.TextSize = 21
						v_u_322.Text = "R$ " .. v328.PriceInRobux
						v_u_2.PaintButton(v_u_322, v_u_10.green)
					end
				end)
			end
		end
	end
	function p273.OpenTeamFive(p_u_329) -- name: OpenTeamFive
		-- upvalues: (ref) v_u_6, (ref) v_u_4, (ref) v_u_3, (ref) v_u_2, (ref) v_u_11, (ref) v_u_10, (ref) v_u_12, (ref) v_u_1, (ref) v_u_9
		local v_u_330 = v_u_6.Find(v_u_4.passes, "team5")
		local function v331() -- name: back
			-- upvalues: (copy) p_u_329
			p_u_329:Heroes()
		end
		local v332 = v_u_3.Page(p_u_329, v_u_330.name, 632, 354, v331)
		p_u_329.modalPage = "team_five"
		local v333 = v_u_2.Icon(v332, "rbxassetid://113104714680401", 0, 28, 69, 158)
		v333.ImageRectOffset = Vector2.zero
		v333.ImageRectSize = Vector2.zero
		v_u_11(v332, "ExtraPreset", v_u_330.desc, 204, 60, 399, 125, 23, v_u_10.silver, Enum.TextXAlignment.Left)
		v_u_11(v332, "Duration", "ONE-TIME PURCHASE", 204, 188, 399, 38, 18, v_u_10.gold, Enum.TextXAlignment.Left)
		v_u_12(v332, "CancelSlot", "BACK", 24, 251, 218, 73, v331, v_u_10.blue, 22)
		local v_u_334 = v_u_12(v332, "BuyTeam5", "R$ " .. v_u_330.robux, 256, 251, 350, 73, function()
			-- upvalues: (ref) v_u_1, (copy) p_u_329
			if v_u_1.HasPass(p_u_329.p, "team5") then
				p_u_329.inspectTeamSlot = 6
				p_u_329:Heroes()
			else
				p_u_329:BuyPassKey("team5")
			end
		end, v_u_10.green, 22)
		if not p_u_329.previewState then
			task.spawn(function()
				-- upvalues: (ref) v_u_9, (copy) v_u_330, (copy) v_u_334, (ref) v_u_4, (ref) v_u_2, (ref) v_u_10
				local v335 = v_u_9.GetProductInfoAsync
				local v336 = v_u_9
				local v337 = v_u_330.id
				local v338 = Enum.InfoType.GamePass
				local v339, v340 = pcall(v335, v336, v337, v338)
				if v_u_334.Parent then
					if v339 and (v340 and (v340.IsForSale and v_u_4.salesEnabled)) then
						local v341 = v_u_334
						local v342 = v340.PriceInRobux or v_u_330.robux
						v341.Text = "R$ " .. tostring(v342)
					else
						v_u_334.Text = "OFF SALE"
						v_u_2.PaintButton(v_u_334, v_u_10.line)
					end
				else
					return
				end
			end)
		end
	end
	function p273.BuyPassKey(p343, p344, p345, p346, p347) -- name: BuyPassKey
		-- upvalues: (ref) v_u_6, (ref) v_u_4, (ref) v_u_35, (ref) v_u_144, (ref) v_u_1, (ref) v_u_9
		local v_u_348 = v_u_6.Find(v_u_4.passes, p344)
		if v_u_348 then
			if v_u_35[p344] then
				return v_u_144(p343, v_u_348, p345, p346, p347)
			elseif v_u_1.HasPass(p343.p, p344) then
				p343:Toast("YOU ALREADY HAVE THIS PASS")
				return
			elseif p343.previewState then
				p343.gui:SetAttribute("QA_PurchaseBlocked", true)
				return
			elseif v_u_6.PassUnknown(p343.p, p344) then
				p343:Toast("CHECKING YOUR PASSES / TRY AGAIN SHORTLY")
				return
			elseif v_u_4.salesEnabled then
				if (p344 == "vip" or p344 == "blue2") and p343.paidRandomAllowed ~= true then
					p343:Toast("THIS PASS IS UNAVAILABLE FOR THIS ACCOUNT", true)
				else
					if p344 == "blue2" or (p344 == "autokitchen" or (p344 == "team5" or (p344 == "duoSkin" or (p344 == "crownDuo" or (p344 == "oni" or (p344 == "satan" or p344 == "guild30")))))) then
						if p343.openingKitchenPass then
							return
						end
						p343.openingKitchenPass = true
						local v349 = v_u_9.GetProductInfoAsync
						local v350 = v_u_9
						local v351 = v_u_348.id
						local v352 = Enum.InfoType.GamePass
						local v353, v354 = pcall(v349, v350, v351, v352)
						p343.openingKitchenPass = nil
						if not (v353 and (v354 and v354.IsForSale)) then
							p343:Toast("THIS PASS IS NOT ON SALE YET")
							return
						end
						if v_u_1.HasPass(p343.p, p344) then
							return
						end
						if p344 == "blue2" and p343.paidRandomAllowed ~= true then
							return
						end
						if v_u_6.PassUnknown(p343.p, p344) then
							p343:Toast("CHECKING YOUR PASSES / TRY AGAIN SHORTLY")
							return
						end
					end
					local function v355()
						-- upvalues: (ref) v_u_9, (copy) v_u_348
						v_u_9:PromptGamePassPurchase(game.Players.LocalPlayer, v_u_348.id)
					end
					if not pcall(v355) then
						p343:Toast("PURCHASE COULD NOT OPEN", true)
					end
				end
			else
				p343:Toast("THIS PASS IS NOT ON SALE YET")
				return
			end
		else
			return
		end
	end
	function p273.BuyBundle(p356, p357) -- name: BuyBundle
		-- upvalues: (ref) v_u_6, (ref) v_u_4, (ref) v_u_9
		local v_u_358 = v_u_6.Find(v_u_4.bundles, p357)
		if v_u_358 then
			if v_u_358.once and (p356.p.bundles[p357] or 0) > 0 then
				p356:Toast("BUNDLE ALREADY OWNED")
				return
			elseif p356.previewState then
				p356.gui:SetAttribute("QA_PurchaseBlocked", true)
				return
			elseif v_u_4.salesEnabled then
				if p356.paidRandomAllowed == true then
					local function v359()
						-- upvalues: (ref) v_u_9, (copy) v_u_358
						v_u_9:PromptProductPurchase(game.Players.LocalPlayer, v_u_358.id)
					end
					if not pcall(v359) then
						p356:Toast("PURCHASE COULD NOT OPEN", true)
					end
				else
					p356:Toast("THIS BUNDLE IS UNAVAILABLE FOR THIS ACCOUNT", true)
				end
			else
				p356:Toast("THIS BUNDLE IS NOT ON SALE YET")
				return
			end
		else
			return
		end
	end
	function p273.Shop(p_u_360, p361, p362) -- name: Shop
		-- upvalues: (ref) v_u_112, (ref) v_u_3, (ref) v_u_207, (ref) v_u_13, (ref) v_u_10, (ref) v_u_2, (ref) v_u_11, (ref) v_u_4, (ref) v_u_14, (ref) v_u_12, (ref) v_u_154, (ref) v_u_5, (ref) v_u_35, (ref) v_u_188, (ref) v_u_34, (ref) v_u_1, (ref) v_u_6, (ref) v_u_9, (ref) v_u_7
		local v363 = p361 or p_u_360.shopPage
		local v364 = not v_u_112[v363] and "passes" or v363
		p_u_360.shopPage = v364
		if v364 == "skins" then
			p_u_360:DuoLooks()
			return
		else
			local v365 = v_u_3.Page(p_u_360, "SHOP", 900, 620)
			p_u_360.modalPage = "robux_shop"
			v_u_207(p_u_360, v365, v364, 900)
			if v364 == "gems" then
				local v366 = v_u_13(v365, "ShopWallet", 30, 118, 840, 76, v_u_10.pink)
				v_u_2.Gem(v366, true, 12, 12, 52)
				v_u_11(v366, "PaidGemsCaption", "PAID GEMS", 74, 9, 200, 22, 16, v_u_10.muted)
				v_u_11(v366, "PaidGems", v_u_2.Integer(p_u_360.p.paidGems or 0), 74, 32, 200, 32, 29, v_u_10.pink)
				v_u_11(v366, "PaidGemRule", "MOON GEMS COME FROM ROBUX. FIRST PURCHASE OF EACH PACK GIVES 2x.", 286, 12, 540, 52, 16, v_u_10.silver)
				for v_u_367, v368 in ipairs(v_u_4.packs) do
					local v369 = not p_u_360.p.paidPackBought[v368.key]
					local v370 = v_u_13(v365, "MoonPack_" .. v368.key, 30 + (v_u_367 - 1) * 214, 208, 198, 330, v_u_14[v_u_367])
					v_u_2.Gem(v370, true, 45, 32, 108)
					v_u_11(v370, "FirstPackBonus", v369 and "2x FIRST PURCHASE!" or "MOON GEM PACK", 10, 146, 178, 30, 16, v369 and v_u_10.green or v_u_10.muted, Enum.TextXAlignment.Center)
					v_u_11(v370, "PackAmount", "+" .. v_u_2.Integer(v368.gems * (v369 and 2 or 1)), 10, 183, 178, 36, 28, v_u_10.pink, Enum.TextXAlignment.Center)
					v_u_11(v370, "PackBase", "BASE " .. v_u_2.Integer(v368.gems), 10, 225, 178, 24, 14, v_u_10.muted, Enum.TextXAlignment.Center)
					local v371 = v_u_12(v370, "Buy_" .. v368.key, "R$ " .. v368.robux, 14, 274, 170, 46, function()
						-- upvalues: (copy) p_u_360, (copy) v_u_367
						p_u_360:BuyPaidPack(v_u_367)
					end, v_u_10.green, 20)
					v371.Text = "R$ " .. v_u_154(p_u_360, v368.id, v368.robux, Enum.InfoType.Product, v371)
				end
			elseif v364 == "passes" then
				local v_u_372 = { v_u_4.lucky }
				for _, v373 in ipairs(v_u_4.passes) do
					if v373.key == "duoSkin" or (v373.key == "crownDuo" or (v373.key == "oni" or v373.key == "satan")) then
						continue
					end
					table.insert(v_u_372, v373)
				end
				for v374, v375 in ipairs(v_u_372) do
					if v375.key ~= "drops" or (v374 % 2 ~= 0 or (not v_u_372[v374 + 1] or v_u_372[v374 + 1].key ~= "drops3")) then
						continue
					end
					local v376 = v374 + 1
					local v377 = table.remove
					local v378 = v374 - 1
					table.insert(v_u_372, v376, v377(v_u_372, v378))
				end
				local v379 = v_u_2.Scroll
				local v380 = #v_u_372 / 2
				local v_u_381 = v379(v365, 20, 114, 860, 458, math.ceil(v380) * 218 + 8)
				v_u_381.Name = "PassList"
				if p362 then
					for v382, v383 in ipairs(v_u_372) do
						if p362 ~= v383.key then
							continue
						end
						local v384 = v_u_2.ScrollToItem
						local v385 = (v382 - 1) / 2
						v384(v_u_381, math.floor(v385), 218)
					end
				end
				v_u_2.MountRows(v_u_381, #v_u_372, 2, 218, function(p386)
					-- upvalues: (copy) v_u_372, (ref) v_u_4, (ref) v_u_10, (ref) v_u_14, (ref) v_u_13, (copy) v_u_381, (ref) v_u_5, (copy) p_u_360, (ref) v_u_35, (ref) v_u_188, (ref) v_u_34, (ref) v_u_11, (ref) v_u_1, (ref) v_u_12, (ref) v_u_2, (ref) v_u_6, (ref) v_u_9, (ref) v_u_154
					local v_u_387 = v_u_372[p386]
					local v388 = v_u_387 == v_u_4.lucky and v_u_10.green or (v_u_387.key == "drops3" and v_u_10.gold or v_u_387.key == "blue2" and v_u_10.cyan or (v_u_14[p386 - 1] or v_u_10.blue))
					local v389 = v_u_13
					local v390 = v_u_381
					local v391 = "Pass_" .. v_u_387.key
					local v392 = 8 + (p386 - 1) % 2 * 421
					local v393 = (p386 - 1) / 2
					local v394 = v389(v390, v391, v392, math.floor(v393) * 218 + 6, 409, 206, v388)
					v394.Parent.BackgroundColor3 = v388:Lerp(v_u_10.bg, 0.81)
					if v_u_387 == v_u_4.lucky then
						v_u_5.Card(p_u_360, v394)
						return
					elseif v_u_35[v_u_387.key] then
						v_u_188(p_u_360, v394, v_u_387, v388)
					else
						v_u_34(v394, v_u_387.art, 12, 22, 106)
						v_u_11(v394, "PassName", v_u_387.name, 126, 10, 269, 45, 20, v388, Enum.TextXAlignment.Left)
						v_u_11(v394, "PassDescription", v_u_387.desc, 126, 56, 265, 76, 17, v_u_10.silver, Enum.TextXAlignment.Left)
						local v395 = v_u_1.HasPass(p_u_360.p, v_u_387.key)
						local v396 = v_u_387.key == "autokitchen"
						local v_u_397 = v_u_12(v394, "BuyPass_" .. v_u_387.key, v395 and "OWNED" or "R$ " .. v_u_387.robux, 14, 140, v396 and 119 or 218, 54, not v395 and (function()
							-- upvalues: (ref) p_u_360, (copy) v_u_387
							p_u_360:BuyPassKey(v_u_387.key)
						end or nil) or nil, v395 and v_u_10.line or v_u_10.green, 21)
						if p_u_360.previewState or (v395 or (v_u_387.key ~= "blue2" or p_u_360.paidRandomAllowed ~= false)) then
							if p_u_360.previewState or not v_u_6.PassUnknown(p_u_360.p, v_u_387.key) then
								if v395 or not v396 and (v_u_387.key ~= "blue2" and (v_u_387.key ~= "team5" and v_u_387.key ~= "guild30")) or p_u_360.previewState then
									if not v395 then
										v_u_397.Text = "R$ " .. v_u_154(p_u_360, v_u_387.id, v_u_387.robux, Enum.InfoType.GamePass, v_u_397)
									end
								else
									v_u_397.Text = "..."
									task.spawn(function()
										-- upvalues: (ref) v_u_9, (copy) v_u_387, (copy) v_u_397, (ref) v_u_4, (ref) v_u_2, (ref) v_u_10
										local v398 = v_u_9.GetProductInfoAsync
										local v399 = v_u_9
										local v400 = v_u_387.id
										local v401 = Enum.InfoType.GamePass
										local v402, v403 = pcall(v398, v399, v400, v401)
										if v_u_397.Parent then
											if v402 and (v403 and (v403.IsForSale and (v403.PriceInRobux and v_u_4.salesEnabled))) then
												v_u_397.Text = "R$ " .. v403.PriceInRobux
											else
												v_u_397.Text = "OFF SALE"
												v_u_2.PaintButton(v_u_397, v_u_10.line)
											end
										else
											return
										end
									end)
								end
							else
								v_u_397.Text = "CHECKING PASSES"
								v_u_2.PaintButton(v_u_397, v_u_10.line)
							end
						else
							v_u_397.Text = p_u_360.gui:GetAttribute("ThaiText") and "\224\185\131\224\184\138\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "UNAVAILABLE"
							v_u_397.Interactable = false
							v_u_2.PaintButton(v_u_397, v_u_10.line)
						end
						if v396 then
							v_u_12(v394, "OpenKitchen", "KITCHEN", 143, 140, 91, 54, function()
								-- upvalues: (ref) p_u_360
								p_u_360:Kitchen("cook")
							end, v_u_10.blue, 16)
						end
						local v_u_404 = "gp_" .. v_u_387.key
						if v_u_6.Find(v_u_4.gifts, v_u_404) then
							v_u_12(v394, "GiftPass_" .. v_u_387.key, "GIFT", 244, 140, 150, 54, function()
								-- upvalues: (ref) p_u_360, (copy) v_u_404
								p_u_360:Gift(v_u_404)
							end, v_u_10.pink, 18)
						end
					end
				end, "nextFrame", nil, 1)
			elseif v364 == "bundles" then
				local v405 = v_u_2.Scroll(v365, 20, 118, 860, 450, 450)
				v405.Name = "BundleList"
				for v406, v_u_407 in ipairs(v_u_4.bundles) do
					local v408 = v_u_13(v405, "Bundle_" .. v_u_407.key, 10 + (v406 - 1) * 280, 8, 268, 410, v_u_14[v406])
					v_u_34(v408, v406 == 1 and 1 or (v406 == 2 and 4 or 0), 76, 14, 112)
					v_u_11(v408, "BundleName", v_u_407.name, 10, 134, 248, 34, 23, v_u_14[v406], Enum.TextXAlignment.Center)
					v_u_11(v408, "BundleRewards", "+" .. v_u_2.Integer(v_u_407.paid) .. " PAID GEMS\n+" .. v_u_2.Integer(v_u_407.gems) .. " GEMS\n+" .. v_u_2.Integer(v_u_407.ore) .. " FORGE ORE\n+" .. v_u_407.crest .. " CREST TOKENS" .. (v_u_407.capsules and ("\n+" .. v_u_407.capsules .. " PET CAPSULE TOKENS" or "") or ""), 18, 184, 232, 132, 18, v_u_10.silver)
					v_u_11(v408, "BundleOnce", "ONE-TIME PURCHASE", 10, 320, 248, 24, 14, v_u_10.muted, Enum.TextXAlignment.Center)
					local v409 = (p_u_360.p.bundles[v_u_407.key] or 0) > 0
					local v410 = v_u_12(v408, "BuyBundle_" .. v_u_407.key, v409 and "OWNED" or "R$ " .. v_u_407.robux, 10, 356, 164, 44, function()
						-- upvalues: (copy) p_u_360, (copy) v_u_407
						p_u_360:BuyBundle(v_u_407.key)
					end, v409 and v_u_10.line or v_u_10.green, 21)
					if not v409 then
						v410.Text = "R$ " .. v_u_154(p_u_360, v_u_407.id, v_u_407.robux, Enum.InfoType.Product, v410)
					end
					v_u_12(v408, "GiftBundle_" .. v_u_407.key, "GIFT", 182, 356, 76, 44, function()
						-- upvalues: (copy) p_u_360, (copy) v_u_407
						p_u_360:Gift("gb_" .. v_u_407.key)
					end, v_u_10.pink, 17)
				end
			else
				local v411 = v_u_2.Scroll(v365, 24, 118, 852, 450, 0)
				v411.Name = "UnsentGifts"
				local v412 = 0
				for _, v_u_413 in ipairs(v_u_4.gifts) do
					local v414 = #v_u_6.Vouchers(p_u_360.p, v_u_413.key)
					if v414 <= 0 then
						continue
					end
					local v415 = v_u_13(v411, "Unsent_" .. v_u_413.key, 6, v412 * 82, 824, 74, v_u_10.cyan)
					v412 = v412 + 1
					local v416 = v_u_413.lucky
					if v416 then
						v416 = p_u_360.gui:GetAttribute("ThaiText")
					end
					local v417 = v_u_413.name
					if v_u_413.lucky then
						local v418 = v_u_6.LuckyGiftHours(p_u_360.p)
						v417 = v416 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 Lucky \195\1512 \226\128\162 \224\185\131\224\184\154\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155 +" .. v418 .. " \224\184\138\224\184\161." or "LUCKY \195\1512 GIFT / NEXT +" .. v418 .. " h"
					end
					v_u_11(v415, "GiftName", v417, 16, 10, 540, 28, 20, v_u_10.silver)
					v_u_11(v415, "GiftCount", (v416 and "\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135\224\184\132\224\184\135\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 \195\151" or "UNSENT x") .. v414, 16, 41, 540, 22, 15, v_u_10.gold)
					v_u_12(v415, "OpenGift_" .. v_u_413.key, v416 and "\224\184\170\224\185\136\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\185\131\224\184\138\224\185\137\224\185\128\224\184\173\224\184\135" or (v_u_413.lucky and "SEND OR USE" or "SEND GIFT"), 594, 13, 214, 48, function()
						-- upvalues: (copy) p_u_360, (copy) v_u_413
						p_u_360:Gift(v_u_413.key)
					end, v_u_10.pink, 19)
					v_u_7.Bind(p_u_360, v415:FindFirstChild("OpenGift_" .. v_u_413.key), "voucher_" .. v_u_413.key, 20, -9, 7)
				end
				if v412 == 0 then
					v_u_11(v411, "NoUnsentGifts", "NO UNSENT GIFTS\nUSE THE GIFT BUTTON ON A PASS OR BUNDLE.", 30, 100, 792, 100, 23, v_u_10.muted, Enum.TextXAlignment.Center)
				end
				local v419 = UDim2.fromOffset
				local v420 = v412 * 82
				v411.CanvasSize = v419(0, (math.max(450, v420)))
			end
			if v364 == "bundles" and p_u_360.paidRandomAllowed == true then
				v_u_11(v365, "SkinBundleOdds", "PET SKINS    RARE 50%   EPIC 30%   LEGENDARY 15%   MYTHIC 5%", 26, 555, 616, 48, 15, v_u_10.silver, Enum.TextXAlignment.Center)
				v_u_12(v365, "ShopCapsules", "PET CAPSULES", 652, 553, 218, 50, function()
					-- upvalues: (copy) p_u_360
					p_u_360.skinOwnedOnly = false
					p_u_360:Pets("skins")
				end, v_u_10.blue, 16)
			else
				v_u_11(v365, "ShopSalesNote", v_u_4.salesEnabled and "ALL PURCHASES USE ROBLOX CHECKOUT." or "PRICES SHOWN IN ROBUX / SALES OPEN WITH THE GAME RELEASE.", 30, 578, 840, 24, 15, v_u_10.muted, Enum.TextXAlignment.Center)
			end
		end
	end
	function p273.Gift(p_u_421, p_u_422) -- name: Gift
		-- upvalues: (ref) v_u_6, (ref) v_u_4, (ref) v_u_7, (ref) v_u_3, (ref) v_u_35, (ref) v_u_2, (ref) v_u_48, (ref) v_u_34, (ref) v_u_11, (ref) v_u_10, (ref) v_u_12, (ref) v_u_5, (ref) v_u_110, (ref) v_u_154, (ref) v_u_58, (ref) v_u_9, (ref) v_u_13
		local v_u_423 = v_u_6.Find(v_u_4.gifts, p_u_422)
		if v_u_423 then
			p_u_421.openGiftKey = p_u_422
			v_u_7.ViewGift(p_u_421, p_u_422)
			local v_u_424 = v_u_3.Page(p_u_421, v_u_423.lucky and p_u_421.gui:GetAttribute("ThaiText") and "\224\184\170\224\185\136\224\184\135\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141" or "SEND A GIFT", 680, 620, function()
				-- upvalues: (copy) p_u_421
				p_u_421:Shop()
			end)
			p_u_421.modalPage = "gift"
			local v_u_425 = #v_u_6.Vouchers(p_u_421.p, p_u_422)
			local v426 = v_u_423.pass
			if v426 then
				v426 = v_u_6.Find(v_u_4.passes, v_u_423.pass)
			end
			local v_u_427 = p_u_421.gui:GetAttribute("ThaiText")
			local v_u_428 = v_u_35[v_u_423.pass]
			local v_u_429 = v_u_423.lucky == true
			local v430
			if v_u_429 then
				v430 = v_u_6.LuckyGiftHours(p_u_421.p)
			else
				v430 = v_u_429
			end
			local v_u_431 = v_u_429 or (v_u_428 or v_u_423.pass == "blue2")
			local v432 = v_u_423.name
			if v_u_429 then
				local v433 = v_u_2.Icon(v_u_424, "rbxassetid://" .. v_u_423.icon, 0, 30, 66, 96)
				v433.Name = "LuckyGiftIcon"
				v433.ImageRectOffset = Vector2.zero
				v433.ImageRectSize = Vector2.zero
				v432 = v_u_427 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 Lucky \195\1512" or "LUCKY \195\1512 GIFT"
			elseif v_u_428 then
				v_u_48(v_u_424, v426, v_u_423, 30, 66, 96)
				v432 = v_u_427 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141\224\184\148\224\184\163\224\184\173\224\184\155 \195\151" .. v_u_428 or "GIFT \195\151" .. v_u_428 .. " DROPS"
			else
				v_u_34(v_u_424, v_u_423.pass == "blue2" and 15 or (v_u_423.pass == "satan" and 17 or (v_u_423.pass == "oni" and 13 or (v426 and v426.art or 1))), 30, 66, 96)
			end
			v_u_11(v_u_424, "GiftName", v432, 142, 66, v_u_431 and 376 or 500, 40, (v_u_423.pass == "crownDuo" or (v_u_423.pass == "oni" or v_u_423.pass == "satan")) and 19 or 26, v_u_10.gold)
			if v_u_429 then
				v_u_12(v_u_424, "GiftLuckyRates", v_u_427 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149" or "ODDS", 524, 66, 116, 40, function()
					-- upvalues: (ref) v_u_5, (copy) p_u_421, (copy) p_u_422
					v_u_5.Open(p_u_421, function()
						-- upvalues: (ref) p_u_421, (ref) p_u_422
						p_u_421:Gift(p_u_422)
					end, true)
				end, v_u_10.blue, 16)
			elseif v_u_428 then
				v_u_12(v_u_424, "GiftDropRates", v_u_427 and "\224\184\148\224\184\185\224\185\128\224\184\163\224\184\149" or "RATES", 524, 66, 116, 40, function()
					-- upvalues: (ref) v_u_110, (copy) p_u_421, (copy) p_u_422
					v_u_110(p_u_421, function()
						-- upvalues: (ref) p_u_421, (ref) p_u_422
						p_u_421:Gift(p_u_422)
					end, 1)
				end, v_u_10.blue, 16)
			end
			local v_u_434 = v_u_11(v_u_424, "GiftPrice", v_u_425 > 0 and ("YOU HAVE " .. v_u_425 .. " UNSENT / SENDING IS FREE" or "") or "", 142, 108, 500, 28, 20, v_u_425 > 0 and v_u_10.green or v_u_10.silver)
			if v_u_429 and v_u_425 > 0 then
				v_u_434.Text = v_u_427 and "\224\184\161\224\184\181\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135 " .. v_u_425 .. " \224\185\131\224\184\154 \226\128\162 \224\184\170\224\185\136\224\184\135\224\184\159\224\184\163\224\184\181" or v_u_425 .. (v_u_425 == 1 and " VOUCHER" or " VOUCHERS") .. " \226\128\162 NO EXTRA CHARGE"
			end
			local v435
			if v_u_425 == 0 and (v_u_431 or (v_u_423.pass == "autokitchen" or (v_u_423.pass == "guild30" or (v_u_423.pass == "duoSkin" or (v_u_423.pass == "crownDuo" or (v_u_423.pass == "oni" or v_u_423.pass == "satan")))))) then
				v435 = not p_u_421.previewState
			else
				v435 = false
			end
			local v_u_436 = v_u_4.salesEnabled
			if v_u_436 then
				v_u_436 = not v435
			end
			local v_u_437 = nil
			local v_u_438 = {}
			if v435 then
				v_u_434.Text = "..."
			elseif v_u_431 and v_u_425 == 0 then
				v_u_434.Text = "R$ " .. v_u_423.robux
			elseif v_u_425 == 0 then
				v_u_434.Text = "R$ " .. v_u_154(p_u_421, v_u_423.id, v_u_423.robux, Enum.InfoType.Product, v_u_434)
			end
			local function v_u_444(p439) -- name: blocked
				-- upvalues: (copy) v_u_431, (copy) v_u_429, (ref) v_u_5, (copy) p_u_421, (copy) v_u_425, (copy) v_u_427, (ref) v_u_6, (copy) v_u_423, (copy) v_u_428
				if v_u_431 then
					if v_u_429 then
						local v440 = v_u_5.GiftAllowed
						local v441 = p_u_421
						local v442
						if v_u_425 > 0 then
							v442 = p439 == p_u_421.p.userId
						else
							v442 = false
						end
						if not v440(v441, v442) then
							return v_u_427 and "\224\185\131\224\184\138\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "UNAVAILABLE"
						end
					end
					if p_u_421.paidRandomAllowed == true or p_u_421.previewState then
						if p439 == p_u_421.p.userId then
							if v_u_425 ~= 0 and not v_u_429 then
								if v_u_6.PassCovered(p_u_421.p, v_u_423.pass) then
									return v_u_427 and "\224\184\161\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167" or "OWNED"
								end
								if v_u_428 and p_u_421.pendingDropUpgrade then
									return v_u_427 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148" or "UPGRADING"
								end
								if v_u_6.PassUnknown(p_u_421.p, v_u_423.pass) then
									return v_u_427 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154" or "CHECKING PASSES"
								end
							end
						else
							for _, v443 in ipairs((p_u_421.social or {}).players or {}) do
								if v443.id ~= p439 then
									continue
								end
								if v_u_423.pass == "blue2" and v443.blue2 then
									return v_u_427 and "\224\184\161\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167" or "OWNED"
								end
								if v_u_428 and v_u_428 <= (v443.dropTier or 0) then
									return v_u_427 and "\224\184\161\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167" or "OWNED"
								end
								return
							end
							return v_u_427 and "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\185\128\224\184\129\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167" or "OFFLINE"
						end
					else
						return v_u_427 and "\224\185\131\224\184\138\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "UNAVAILABLE"
					end
				else
					return
				end
			end
			local function v_u_467(p_u_445) -- name: buyGift
				-- upvalues: (copy) v_u_431, (copy) p_u_421, (ref) v_u_436, (copy) p_u_422, (copy) v_u_423, (copy) v_u_434, (copy) v_u_424, (ref) v_u_58, (ref) v_u_437, (ref) v_u_4, (copy) v_u_444, (copy) v_u_429, (ref) v_u_6, (ref) v_u_9
				if v_u_431 and p_u_421.previewState then
					p_u_421.gui:SetAttribute("QA_PurchaseBlocked", true)
					return
				elseif v_u_436 then
					p_u_421:Request("GiftPick", {
						["key"] = p_u_422,
						["userId"] = p_u_445
					}, function(p_u_446)
						-- upvalues: (ref) p_u_421, (ref) v_u_423, (ref) p_u_422, (ref) v_u_434, (ref) v_u_424, (ref) v_u_431, (ref) v_u_58, (ref) v_u_437, (ref) v_u_4, (ref) v_u_444, (copy) p_u_445, (ref) v_u_429, (ref) v_u_6, (ref) v_u_9
						if p_u_421.previewState then
							p_u_421.gui:SetAttribute("QA_PurchaseBlocked", true)
							return
						elseif type(p_u_446) == "table" and p_u_446.product == v_u_423.id then
							if v_u_434.Parent and (p_u_421.overlay and v_u_424:IsDescendantOf(p_u_421.overlay)) then
								if v_u_431 then
									local v447 = v_u_58(v_u_423, Enum.InfoType.Product)
									if not (v_u_434.Parent and (p_u_421.overlay and v_u_424:IsDescendantOf(p_u_421.overlay))) then
										task.spawn(function()
											-- upvalues: (ref) p_u_421, (ref) p_u_422, (copy) p_u_446
											while p_u_421.busy do
												task.wait(0.1)
											end
											local v448 = p_u_421
											local v449 = {
												["key"] = p_u_422,
												["token"] = p_u_446.token
											}
											v448:Request("GiftCancel", v449)
										end)
										return
									end
									if not v447 or (v447 ~= v_u_437 or (not v_u_4.salesEnabled or (p_u_421.previewState or v_u_444(p_u_445)))) or (v_u_429 or v_u_423.pass == "blue2") and (not p_u_446.token or (p_u_446.key ~= p_u_422 or #v_u_6.Vouchers(p_u_421.p, p_u_422) > 0)) then
										task.spawn(function()
											-- upvalues: (ref) p_u_421, (ref) p_u_422, (copy) p_u_446
											while p_u_421.busy do
												task.wait(0.1)
											end
											local v450 = p_u_421
											local v451 = {
												["key"] = p_u_422,
												["token"] = p_u_446.token
											}
											v450:Request("GiftCancel", v451)
										end)
										p_u_421:Gift(p_u_422)
										return
									end
								end
								local v_u_452 = game.Players.LocalPlayer
								local v_u_453 = nil
								local function v454() -- name: release
									-- upvalues: (ref) v_u_453
									if v_u_453 then
										v_u_453:Disconnect()
										v_u_453 = nil
									end
								end
								v_u_453 = v_u_9.PromptProductPurchaseFinished:Connect(function(p455, p456, p457)
									-- upvalues: (copy) v_u_452, (ref) v_u_423, (ref) v_u_453, (ref) p_u_421, (ref) p_u_422, (copy) p_u_446
									if p455 == v_u_452.UserId and p456 == v_u_423.id then
										if v_u_453 then
											v_u_453:Disconnect()
											v_u_453 = nil
										end
										if not p457 then
											task.spawn(function()
												-- upvalues: (ref) p_u_421, (ref) p_u_422, (ref) p_u_446
												while p_u_421.busy do
													task.wait(0.1)
												end
												local v458 = p_u_421
												local v459 = {
													["key"] = p_u_422,
													["token"] = p_u_446.token
												}
												v458:Request("GiftCancel", v459)
											end)
										end
									end
								end)
								task.delay(180, v454)
								local v460 = v_u_9.PromptProductPurchase
								local v461 = v_u_9
								local v462 = v_u_423.id
								if not pcall(v460, v461, v_u_452, v462) then
									if v_u_453 then
										v_u_453:Disconnect()
										v_u_453 = nil
									end
									task.spawn(function()
										-- upvalues: (ref) p_u_421, (ref) p_u_422, (copy) p_u_446
										while p_u_421.busy do
											task.wait(0.1)
										end
										local v463 = p_u_421
										local v464 = {
											["key"] = p_u_422,
											["token"] = p_u_446.token
										}
										v463:Request("GiftCancel", v464)
									end)
									p_u_421:Toast("PURCHASE COULD NOT OPEN", true)
								end
							else
								task.spawn(function()
									-- upvalues: (ref) p_u_421, (ref) p_u_422, (copy) p_u_446
									while p_u_421.busy do
										task.wait(0.1)
									end
									local v465 = p_u_421
									local v466 = {
										["key"] = p_u_422,
										["token"] = p_u_446.token
									}
									v465:Request("GiftCancel", v466)
								end)
							end
						else
							p_u_421:Toast("GIFT SERVICE UNAVAILABLE", true)
							return
						end
					end)
				else
					p_u_421:Toast("THIS GIFT IS NOT ON SALE YET")
				end
			end
			if v_u_429 then
				v_u_11(v_u_424, "GiftInstruction", v_u_427 and "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149 \224\185\129\224\184\165\224\184\176\224\184\148\224\184\181\224\185\132\224\184\167\224\184\153\224\185\140 \195\1512 \224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\173\224\184\135\224\184\149\224\184\185\224\185\137\n+" .. v430 .. " \224\184\138\224\184\161. \224\184\170\224\184\176\224\184\170\224\184\161\224\185\132\224\184\148\224\185\137\224\185\132\224\184\161\224\185\136\224\184\136\224\184\179\224\184\129\224\184\177\224\184\148 \224\184\153\224\184\177\224\184\154\224\185\128\224\184\167\224\184\165\224\184\178\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\224\184\148\224\185\137\224\184\167\224\184\162" or "Mythic, Secret and Divine \195\1512 on both banners\n+" .. v430 .. " h. No time cap. Runs offline.", 142, 140, 500, 52, 16, v_u_10.gold)
			elseif v_u_423.pass == "blue2" then
				v_u_11(v_u_424, "GiftInstruction", v_u_427 and "\224\184\163\224\184\177\224\184\154\224\185\128\224\184\158\224\184\138\224\184\163\224\184\159\224\185\137\224\184\178 \195\1512 \224\184\150\224\184\178\224\184\167\224\184\163\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\185\128\224\184\165\224\185\136\224\184\153 \224\185\128\224\184\132\224\184\167\224\184\170\224\184\149\224\185\140 \224\185\129\224\184\165\224\184\176\224\184\173\224\184\173\224\184\159\224\185\132\224\184\165\224\184\153\224\185\140\n\224\185\132\224\184\161\224\185\136\224\184\139\224\185\137\224\184\173\224\184\153\224\184\129\224\184\177\224\184\153 \224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\185\130\224\184\132\224\185\137\224\184\148 \224\184\139\224\184\183\224\185\137\224\184\173\224\184\130\224\184\178\224\184\162 \224\184\162\224\185\136\224\184\173\224\184\162\224\184\130\224\184\173\224\184\135 \224\185\129\224\184\165\224\184\176\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 VIP" or "Permanent \195\1512 on play, quests and offline gems. No stacking.\nExcludes codes, purchases, trades, salvage and VIP gifts.", 142, 140, 500, 52, 16, v_u_10.gold)
			elseif v_u_428 then
				v_u_11(v_u_424, "GiftInstruction", (v_u_427 and "\195\1513 \224\185\129\224\184\151\224\184\153 \195\1512 \224\185\132\224\184\161\224\185\136\224\184\151\224\184\154\224\185\128\224\184\155\224\185\135\224\184\153 \195\1515 \224\184\171\224\184\163\224\184\183\224\184\173 \195\1516" or "\195\1513 replaces \195\1512. No stacking to \195\1515 or \195\1516.") .. "\n" .. (v_u_427 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141\224\184\163\224\184\178\224\184\132\224\184\178\224\185\128\224\184\149\224\185\135\224\184\161 \224\184\170\224\185\136\224\184\135\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\173\224\184\177\224\184\155\224\185\128\224\184\129\224\184\163\224\184\148\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "Full-price gift. Upgrades are for your account only."), 142, 140, 500, 52, 16, v_u_10.gold)
			else
				local v468 = v_u_11
				local v469 = "GiftInstruction"
				local v470
				if v_u_423.pass == "satan" then
					v470 = v_u_427 and "\224\184\170\224\184\129\224\184\180\224\184\153\224\185\129\224\184\165\224\184\176\224\184\129\224\184\163\224\184\173\224\184\154 \224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\130\224\184\173\224\184\132\224\184\177\224\184\135\224\184\173\224\184\185\224\184\150\224\184\182\224\184\135\224\184\136\224\184\176\224\185\131\224\184\170\224\185\136\224\184\170\224\184\129\224\184\180\224\184\153\224\185\132\224\184\148\224\185\137 \224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163" or "SKIN + FRAME. OH KANG-WOO REQUIRED FOR SKIN. HUNTER NOT INCLUDED."
				elseif v_u_423.pass == "oni" then
					v470 = v_u_427 and "\224\185\132\224\184\148\224\185\137\224\184\170\224\184\129\224\184\180\224\184\153\224\185\129\224\184\165\224\184\176\224\184\129\224\184\163\224\184\173\224\184\154 \224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\128\224\184\173\224\184\153\224\184\163\224\184\180\224\184\167\224\184\150\224\184\182\224\184\135\224\185\131\224\184\170\224\185\136\224\184\170\224\184\129\224\184\180\224\184\153\224\185\132\224\184\148\224\185\137 \224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163" or "SKIN AND FRAME. ENRYU REQUIRED TO EQUIP. HUNTER NOT INCLUDED."
				else
					v470 = v_u_423.pass == "crownDuo" and "RECIPIENT GETS 2 SKINS, 2 FRAMES AND 2,500 MOON GEMS ONCE. NO HUNTERS." or (v_u_423.pass == "duoSkin" and "2 SKINS AND 2 PROFILE FRAMES. HUNTERS NOT INCLUDED." or (v_u_423.pass == "guild30" and "ADDS 30 SLOTS WHILE THE RECIPIENT LEADS A GUILD. DOES NOT STACK." or (v_u_423.bundle == "legend" and "INCLUDES 5 CAPSULES. RARE 50% / EPIC 30% / LEGENDARY 15% / MYTHIC 5%" or "PICK A PLAYER IN THIS SERVER. A PURCHASE IS ONLY CHARGED THROUGH ROBLOX CHECKOUT.")))
				end
				v468(v_u_424, v469, v470, 142, 144, 500, 32, 13, v_u_10.muted)
			end
			local v471 = v_u_2.Scroll(v_u_424, 30, 204, 620, 400, 0)
			v471.Name = "GiftList"
			local v472 = (p_u_421.social or {}).players or {}
			local v473 = v_u_13(v471, "OwnGiftVoucher", 5, 0, 600, 76, v_u_10.gold)
			local v474 = v_u_425 > 0 and "USE ONE YOURSELF" or "KEEP A VOUCHER FOR LATER"
			local v475 = v_u_425 > 0 and "USE VOUCHER" or "BUY VOUCHER"
			local v476 = v_u_425 > 0 and "SEND" or "BUY GIFT"
			local v477
			if v_u_429 then
				v474 = v_u_425 > 0 and (v_u_427 and "\224\185\131\224\184\138\224\185\137\224\185\128\224\184\173\224\184\135 +" .. v430 .. " \224\184\138\224\184\161." or "USE FOR MYSELF  +" .. v430 .. " h") or (v_u_427 and "\224\185\128\224\184\129\224\185\135\224\184\154\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135\224\185\132\224\184\167\224\185\137\224\184\170\224\185\136\224\184\135\224\184\160\224\184\178\224\184\162\224\184\171\224\184\165\224\184\177\224\184\135" or "SAVE A VOUCHER FOR LATER")
				v475 = v_u_427 and (v_u_425 > 0 and "\224\185\131\224\184\138\224\185\137\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135\224\185\128\224\184\173\224\184\135" or "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135") or v475
				v476 = v_u_427 and (v_u_425 > 0 and "\224\184\170\224\185\136\224\184\135\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135" or "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\170\224\185\136\224\184\135\224\185\131\224\184\171\224\185\137") or v476
				v477 = v_u_427 and "\224\185\128\224\184\167\224\184\165\224\184\178\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\153\224\184\177\224\184\154\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\131\224\184\138\224\185\137\224\185\128\224\184\173\224\184\135\224\184\171\224\184\163\224\184\183\224\184\173\224\184\156\224\184\185\224\185\137\224\184\163\224\184\177\224\184\154\224\185\132\224\184\148\224\185\137\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141" or "Time starts on redemption or delivery."
			else
				v477 = "A VOUCHER STAYS IN MY GIFTS UNTIL USED OR SENT."
			end
			v_u_11(v473, "VoucherHeading", v474, 15, 8, 370, 28, 19, v_u_10.gold)
			v_u_11(v473, "VoucherHint", v477, 15, 42, 370, 22, v_u_429 and 14 or 11, v_u_10.muted)
			local v478 = v_u_12(v473, "GiftVoucher", v475, 408, 13, 178, 50, function()
				-- upvalues: (copy) v_u_444, (copy) p_u_421, (copy) v_u_425, (copy) p_u_422, (ref) v_u_3, (copy) v_u_434, (copy) v_u_467
				if v_u_444(p_u_421.p.userId) then
					return
				elseif v_u_425 > 0 then
					p_u_421:Request("GiftRedeem", {
						["key"] = p_u_422
					}, v_u_3.WhileVisible(p_u_421, v_u_434, function()
						-- upvalues: (ref) p_u_421, (ref) p_u_422
						p_u_421:Gift(p_u_422)
					end))
				else
					v_u_467(p_u_421.p.userId)
				end
			end, v_u_10.gold, 16)
			local v479 = v_u_444(p_u_421.p.userId)
			if v479 then
				v478.Text = v479
				v_u_2.PaintButton(v478, v_u_10.line)
				v478.Interactable = false
			else
				if v_u_431 and v435 then
					v478.Interactable = false
				end
				table.insert(v_u_438, v478)
			end
			for v480, v_u_481 in ipairs(v472) do
				local v482 = v_u_13(v471, "GiftRecipient_" .. v_u_481.id, 5, v480 * 84, 600, 76, v_u_10.line)
				v_u_11(v482, "RecipientName", v_u_481.name, 15, 8, 370, 28, 23, v_u_10.silver)
				v_u_11(v482, "RecipientUser", v_u_481.username and "@" .. v_u_481.username or "#" .. v_u_481.id, 15, 41, 370, 22, 15, v_u_10.muted)
				local v483 = v_u_12(v482, "GiftTo_" .. v_u_481.id, v476, 408, 13, 178, 50, function()
					-- upvalues: (copy) v_u_444, (copy) v_u_481, (copy) v_u_425, (copy) p_u_421, (copy) p_u_422, (ref) v_u_3, (copy) v_u_434, (copy) v_u_467
					if v_u_444(v_u_481.id) then
						return
					elseif v_u_425 > 0 then
						p_u_421:Request("GiftSend", {
							["key"] = p_u_422,
							["userId"] = v_u_481.id
						}, v_u_3.WhileVisible(p_u_421, v_u_434, function()
							-- upvalues: (ref) p_u_421, (ref) p_u_422
							p_u_421:Gift(p_u_422)
						end))
					else
						v_u_467(v_u_481.id)
					end
				end, v_u_10.pink, 18)
				local v484 = v_u_444(v_u_481.id)
				if v484 then
					v483.Text = v484
					v_u_2.PaintButton(v483, v_u_10.line)
					v483.Interactable = false
				else
					if v_u_431 and v435 then
						v483.Interactable = false
					end
					table.insert(v_u_438, v483)
				end
			end
			if v435 then
				task.spawn(function()
					-- upvalues: (ref) v_u_9, (copy) v_u_423, (copy) v_u_434, (copy) v_u_428, (copy) p_u_421, (copy) v_u_429, (ref) v_u_5, (copy) v_u_427, (ref) v_u_4, (ref) v_u_436, (ref) v_u_437, (copy) v_u_431, (copy) v_u_438, (ref) v_u_2, (ref) v_u_10
					local v485 = v_u_9.GetProductInfoAsync
					local v486 = v_u_9
					local v487 = v_u_423.id
					local v488 = Enum.InfoType.Product
					local v489, v490 = pcall(v485, v486, v487, v488)
					if not v_u_434.Parent then
						return
					end
					if (v_u_428 or v_u_423.pass == "blue2") and p_u_421.paidRandomAllowed ~= true or v_u_429 and not v_u_5.GiftAllowed(p_u_421, false) then
						v_u_434.Text = v_u_427 and "\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181\224\184\153\224\184\181\224\185\137\224\184\139\224\184\183\224\185\137\224\184\173\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137" or "UNAVAILABLE FOR THIS ACCOUNT"
						return
					end
					if v489 and (v490 and v490.IsForSale == true) then
						local v491 = v490.PriceInRobux
						if type(v491) == "number" and (v490.PriceInRobux > 0 and v_u_4.salesEnabled) then
							v_u_434.Text = "R$ " .. v490.PriceInRobux
							v_u_436 = true
							v_u_437 = v490.PriceInRobux
							if v_u_431 then
								for _, v492 in ipairs(v_u_438) do
									v492.Interactable = true
								end
								return
							end
						else
							v_u_434.Text = v489 and (v_u_423.pass == "crownDuo" and "R$ 459 / OFF SALE" or "THIS GIFT IS NOT ON SALE YET") or "GIFT SERVICE UNAVAILABLE"
							for v495, v496 in ipairs(v_u_438) do
								v496.Text = "OFF SALE"
								v_u_2.PaintButton(v496, v_u_10.line)
								v496.Interactable = false
							end
						end
					else
						v_u_434.Text = v489 and (v_u_423.pass == "crownDuo" and "R$ 459 / OFF SALE" or "THIS GIFT IS NOT ON SALE YET") or "GIFT SERVICE UNAVAILABLE"
						for v495, v496 in ipairs(v_u_438) do
							v496.Text = "OFF SALE"
							v_u_2.PaintButton(v496, v_u_10.line)
							v496.Interactable = false
						end
						return
					end
				end)
			end
			if #v472 == 0 then
				v_u_11(v471, "GiftNobody", v_u_429 and v_u_427 and "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\173\224\184\183\224\185\136\224\184\153\224\185\131\224\184\153\224\185\128\224\184\139\224\184\180\224\184\163\224\185\140\224\184\159\224\185\128\224\184\167\224\184\173\224\184\163\224\185\140\n\224\185\128\224\184\129\224\185\135\224\184\154\224\184\132\224\184\185\224\184\155\224\184\173\224\184\135\224\185\132\224\184\167\224\185\137\224\184\170\224\185\136\224\184\135\224\184\160\224\184\178\224\184\162\224\184\171\224\184\165\224\184\177\224\184\135\224\185\132\224\184\148\224\185\137" or "NO OTHER PLAYERS IN THIS SERVER\nYOU CAN KEEP AN UNSENT GIFT AND SEND IT LATER.", 20, 110, 570, 110, 21, v_u_10.muted, Enum.TextXAlignment.Center)
			end
			local v497 = UDim2.fromOffset
			local v498 = (#v472 + 1) * 84
			v471.CanvasSize = v497(0, (math.max(400, v498)))
		end
	end
end
return v189
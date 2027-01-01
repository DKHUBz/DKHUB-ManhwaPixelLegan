-- Path : ReplicatedStorage.ManhwaPixel.UD1TrialMenu
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = require(script.Parent.UD1RiftData)
local v_u_5 = require(script.Parent.UD1RiftLink)
local v_u_6 = require(script.Parent.UD1TrialPet)
local v_u_7 = require(script.Parent.WinterStyle)
local v_u_8 = require(script.Parent.UD1TrialStore)
local v_u_9 = require(script.Parent.UD1InventoryArt)
local v_u_10 = require(script.Parent.UD1RiftMotion)
local v_u_11 = v_u_3.C
local v_u_12 = Color3.new(1, 1, 1)
local v_u_13 = Enum.TextXAlignment.Center
local v_u_14 = Color3.fromHex("0a142d")
local v_u_15 = Color3.fromHex("47e1ba")
local v_u_16 = Color3.fromHex("9551ce")
local v_u_17 = Color3.fromHex("81cdfa")
local v_u_18 = {
	["level"] = 1,
	["order"] = 1,
	["reserve"] = true,
	["challenge"] = false
}
local v_u_19 = {}
local v_u_20 = require(script.Parent.LootNotices)
local v_u_21 = require(script.Parent.UD1Locale)
local v_u_22 = v_u_21.word
local function v_u_70(p_u_23, p_u_24, p25) -- name: shop
	-- upvalues: (copy) v_u_19, (copy) v_u_2, (copy) v_u_70, (copy) v_u_9, (copy) v_u_3, (copy) v_u_14, (copy) v_u_11, (copy) v_u_12, (copy) v_u_13, (copy) v_u_21, (copy) v_u_1, (copy) v_u_8, (copy) v_u_22, (copy) v_u_20, (copy) v_u_16
	local v_u_26 = p_u_23.p.rift
	local v27 = {}
	local v_u_28 = false
	for _, v29 in ipairs({ p_u_23.p.gear, p_u_23.p.gearStorage or {} }) do
		for _, v30 in pairs(v29) do
			v27[v30.def] = (v27[v30.def] or 0) + 1
		end
	end
	local function v_u_33(p31, p32)
		-- upvalues: (copy) p_u_23
		if p_u_23.gui:GetAttribute("ThaiText") then
			p31 = p32 or p31
		end
		return p31
	end
	local v34 = v_u_33("RIFT SHOP", "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
	local function v36()
		-- upvalues: (copy) p_u_23, (ref) v_u_19
		local v35 = p_u_23
		v_u_19.Open(v35)
	end
	local v37 = v_u_2.Page(p_u_23, v34, 1080, 592, v36)
	p_u_23.modalPage = "ud1_rift"
	p_u_23.ud1TrialPage = v37
	local v38 = v_u_9.draw(v37, "Stage", 10, 24, 55, 1032, "stages")
	v38.Size = UDim2.fromOffset(1032, 147)
	v38.ScaleType = Enum.ScaleType.Stretch
	v_u_9.draw(v38, "Merchant", 20, 32, 1, 143, "big")
	local v_u_39 = v_u_3.Frame(v38, "ShopWallet", 649, 47, 365, 57, v_u_14)
	v_u_9.draw(v_u_39, "RiftMark", 19, 11, 5, 47, "big")
	v_u_9.draw(v_u_39, "TrialEgg", 28, 216, 5, 47)
	local v40 = v_u_26.tokens
	local v41 = tostring(v40)
	local v42 = v_u_11.gold
	v_u_2.Text(v_u_39, "Marks", v41, 60, 3, 137, 51, 23, v42 or v_u_12, v_u_13)
	local v43 = v_u_26.eggs
	local v44 = tostring(v43)
	local v45 = v_u_11.cyan
	v_u_2.Text(v_u_39, "Eggs", v44, 263, 3, 92, 51, 23, v45 or v_u_12, v_u_13)
	local v46 = v_u_21.message(p_u_23, p25) or v_u_33("CHOICE TICKETS    EPIC  ", "\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\159\224\184\163\224\184\181    \224\184\173\224\184\181\224\184\155\224\184\180\224\184\129  ") .. v_u_26.tickets[2] .. v_u_33("    /    MYTHIC  ", "    /    \224\184\161\224\184\180\224\184\152\224\184\180\224\184\129  ") .. v_u_26.tickets[4]
	local v47 = v_u_11.gold
	local v_u_48 = v_u_2.Text(v37, "Mode", v46, 25, 208, 1030, 39, 20, v47 or v_u_12, v_u_13)
	for v49 = 1, 7 do
		local v_u_50 = (p_u_24 - 1) * 7 + v49
		local v51 = (v49 - 1) * 148 + 26
		local v52
		if v_u_50 > 1 then
			v52 = v_u_1.GearById[v_u_1.UD1Gear[v_u_50 - 1]]
		else
			v52 = false
		end
		local v_u_53 = v_u_8.price(v_u_26, v_u_50, v_u_1)
		local v54 = v_u_50 == 1 and v_u_26.eggs or (v27[v52.id] or 0)
		local v55 = v52 and Color3.fromHex(v_u_1.GearTier(v52).color) or v_u_11.cyan
		local v56 = v_u_2.Panel(v37, "Item" .. v_u_50, v51, 254, 140, 164, v55)
		v_u_9.draw(v56, "ShopArt", v_u_50 == 1 and 28 or v_u_50 - 1, 22, 8, 96)
		if v54 > 0 then
			local v57 = "x" .. v54
			local v58 = v_u_11.gold
			v_u_2.Text(v56, "Owned", v57, 78, 5, 55, 26, 16, v58 or v_u_12, v_u_13)
		end
		local v59 = v52 and v_u_22(p_u_23, v52.name) or v_u_33("RIFT EGG", "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
		local v60 = v_u_12
		v_u_2.Text(v56, "Description", v59, 7, 103, 126, 53, 16, v60 or v_u_12, v_u_13)
		v_u_2.Button(v37, "Buy" .. v_u_50, v_u_53 and (v_u_53 == 0 and v_u_33("FREE", "\224\184\159\224\184\163\224\184\181") or tostring(v_u_53)) or v_u_33("LOCK", "\224\184\165\224\185\135\224\184\173\224\184\129"), v51, 422, 140, 53, function()
			-- upvalues: (ref) v_u_28, (copy) v_u_53, (copy) v_u_48, (copy) v_u_33, (copy) v_u_26, (copy) p_u_23, (copy) v_u_50, (copy) v_u_39, (ref) v_u_70, (copy) p_u_24
			if v_u_28 then
				return
			elseif v_u_53 then
				if v_u_53 > v_u_26.tokens then
					v_u_48.Text = v_u_33("NOT ENOUGH RIFT TOKENS", "\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129\224\185\132\224\184\161\224\185\136\224\184\158\224\184\173")
				else
					v_u_28 = true
					p_u_23:Request("RiftBuy", {
						["index"] = v_u_50,
						["price"] = v_u_53,
						["epoch"] = v_u_26.epoch
					}, function(p61)
						-- upvalues: (ref) p_u_23, (ref) v_u_39, (ref) v_u_70, (ref) p_u_24
						if p_u_23.overlay and v_u_39:IsDescendantOf(p_u_23.overlay) then
							v_u_70(p_u_23, p_u_24, p61.message)
						end
					end, function(p62)
						-- upvalues: (ref) v_u_28, (ref) p_u_23, (ref) v_u_39, (ref) v_u_70, (ref) p_u_24
						v_u_28 = false
						require(script.Parent.UD1Eggs).onError(p_u_23, p62, function()
							-- upvalues: (ref) p_u_23, (ref) v_u_39
							local v63 = p_u_23.overlay
							if v63 then
								v63 = v_u_39:IsDescendantOf(p_u_23.overlay)
							end
							return v63
						end, function()
							-- upvalues: (ref) v_u_70, (ref) p_u_23, (ref) p_u_24
							v_u_70(p_u_23, p_u_24)
						end)
					end)
				end
			else
				v_u_48.Text = v_u_33("CLEAR NIGHTMARE FOR EGGS AND GEAR   /   ABYSS OR ECLIPSE FOR MYTHIC AND SECRET", "\224\184\156\224\185\136\224\184\178\224\184\153\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\139\224\184\183\224\185\137\224\184\173\224\185\132\224\184\130\224\185\136\224\184\129\224\184\177\224\184\154\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \224\184\156\224\185\136\224\184\178\224\184\153\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181\224\184\171\224\184\163\224\184\183\224\184\173\224\184\132\224\184\163\224\184\178\224\184\170\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\139\224\184\183\224\185\137\224\184\173\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\185\129\224\184\165\224\184\176\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149")
				return
			end
		end, v_u_53 and v_u_11.green or v_u_11.line, 18)
		if not v52 or v52.r ~= 2 and v52.r ~= 4 then
			continue
		end
		v_u_20.Bind(p_u_23, v37:FindFirstChild("Buy" .. v_u_50), "riftTier" .. v52.r, 15, -9, 8)
	end
	v_u_2.Button(v37, "TrialPrev", "<", 25, 502, 125, 63, function()
		-- upvalues: (ref) v_u_70, (copy) p_u_23, (copy) p_u_24
		v_u_70(p_u_23, (p_u_24 - 1 + -1) % 3 + 1)
	end, v_u_11.blue, 25)
	local v64 = p_u_24 .. " / 3"
	local v65 = v_u_11.silver
	v_u_2.Text(v37, "Trial", v64, 155, 505, 177, 58, 19, v65 or v_u_12, v_u_13)
	v_u_2.Button(v37, "RiftHatch", v_u_33("HATCH   /   ", "\224\184\159\224\184\177\224\184\129\224\185\132\224\184\130\224\185\136   /   ") .. v_u_26.eggs, 340, 502, 271, 63, function()
		-- upvalues: (ref) v_u_19, (copy) p_u_23
		v_u_19.Eggs(p_u_23)
	end, v_u_16, 20)
	v_u_2.Button(v37, "RiftRewards", v_u_33("REWARDS", "\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165"), 624, 502, 289, 63, function()
		-- upvalues: (ref) v_u_19, (copy) p_u_23
		v_u_19.Rewards(p_u_23)
	end, v_u_11.blue, 19)
	v_u_2.Button(v37, "TrialNext", ">", 930, 502, 125, 63, function()
		-- upvalues: (ref) v_u_70, (copy) p_u_23, (copy) p_u_24
		v_u_70(p_u_23, (p_u_24 - 1 + 1) % 3 + 1)
	end, v_u_11.blue, 25)
	v_u_20.Bind(p_u_23, v37:FindFirstChild("RiftHatch"), "riftEgg")
	for _, v66 in ipairs({ -1, 1 }) do
		local v67 = (p_u_24 - 1 + v66) % 3 + 1
		local v68 = false
		for v69 = (v67 - 1) * 7 + 1, v67 * 7 do
			if v_u_8.price(v_u_26, v69, v_u_1) ~= 0 then
				continue
			end
			v68 = true
		end
		if not v68 then
			break
		end
		v_u_20.Bind(p_u_23, v37:FindFirstChild(v66 == 1 and "TrialNext" or "TrialPrev"), "riftTicket")
	end
end
function v_u_19.Rewards(p_u_71) -- name: Rewards
	-- upvalues: (copy) v_u_70, (copy) v_u_2, (copy) v_u_15, (copy) v_u_11, (copy) v_u_9, (copy) v_u_22, (copy) v_u_12, (copy) v_u_13, (copy) v_u_17, (copy) v_u_19
	local function v74(p72, p73)
		-- upvalues: (copy) p_u_71
		if p_u_71.gui:GetAttribute("ThaiText") then
			p72 = p73 or p72
		end
		return p72
	end
	local v75 = p_u_71.p.rift
	local v76 = v74("RIFT REWARDS", "\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
	local function v77()
		-- upvalues: (ref) v_u_70, (copy) p_u_71
		v_u_70(p_u_71, 1)
	end
	local v78 = v_u_2.Page(p_u_71, v76, 1080, 592, v77)
	p_u_71.modalPage = "ud1_rift"
	p_u_71.ud1TrialPage = v78
	local v79 = 0
	for _, v80 in ipairs(v75.seen) do
		if not v80 then
			continue
		end
		v79 = v79 + 1
	end
	local v81 = {
		{
			"spore",
			"Sporebreaker",
			v74("NIGHTMARE 20   /   EPIC CHOICE", "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140 20  /  \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129"),
			1
		},
		{
			"crypt",
			"Crypt Sovereign",
			v74("ABYSS 20   /   MYTHIC CHOICE", "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181 20  /  \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129"),
			9,
			true
		},
		{
			"eclipse",
			"Eclipse Breaker",
			v74("FIRST ECLIPSE WIN", "\224\184\138\224\184\153\224\184\176\224\184\132\224\184\163\224\184\178\224\184\170\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129"),
			5
		},
		{
			"orbits",
			"Three Orbits",
			v74("LAST SEALS  ", "\224\184\156\224\184\153\224\184\182\224\184\129\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162  ") .. v79 .. " / 3",
			18,
			true
		}
	}
	for v82, v_u_83 in ipairs(v81) do
		local v_u_84 = v75.titles[v_u_83[1]]
		local v_u_85 = v_u_83[5] and p_u_71.p.profileFrame == v_u_83[1] and true or p_u_71.p.title == v_u_83[2]
		local v86 = v_u_2.Panel(v78, "Reward" .. v82, 23, 56 + (v82 - 1) * 116, 1032, 106, v_u_84 and v_u_15 or v_u_11.line)
		v_u_9.draw(v86, "Boss", v_u_83[4], 12, 5, 92, "big")
		local v87 = v_u_22(p_u_71, v_u_83[2])
		local v88 = v_u_84 and v_u_11.gold or v_u_12
		v_u_2.Text(v86, "Item", v87, 108, 13, 368, 43, 22, v88 or v_u_12, v_u_13)
		local v89 = v_u_83[5] and v74("PROFILE FRAME", "\224\184\129\224\184\163\224\184\173\224\184\154\224\185\130\224\184\155\224\184\163\224\185\132\224\184\159\224\184\165\224\185\140") or v74("TITLE", "\224\184\137\224\184\178\224\184\162\224\184\178")
		local v90 = v_u_17
		v_u_2.Text(v86, "Type", v89, 108, 54, 368, 35, 17, v90 or v_u_12, v_u_13)
		local v91 = v_u_83[3]
		local v92 = v_u_12
		v_u_2.Text(v86, "Unlock", v91, 472, 10, 330, 84, 17, v92 or v_u_12, v_u_13)
		v_u_2.Button(v86, "Wear" .. v82, v_u_85 and v74("ON", "\224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136") or (v_u_84 and v74("EQUIP", "\224\185\131\224\184\138\224\185\137") or v74("LOCKED", "\224\184\165\224\185\135\224\184\173\224\184\129")), 812, 19, 200, 63, function()
			-- upvalues: (copy) v_u_84, (copy) v_u_85, (copy) p_u_71, (copy) v_u_83, (ref) v_u_19
			if v_u_84 and not v_u_85 then
				p_u_71:Request(v_u_83[5] and "ProfileFrame" or "RiftTitle", {
					["frame"] = v_u_83[1]
				}, function()
					-- upvalues: (ref) v_u_19, (ref) p_u_71
					v_u_19.Rewards(p_u_71)
				end)
			end
		end, v_u_84 and not v_u_85 and v_u_11.green or v_u_11.line, 18)
	end
	local v93 = v74("DAILY EGG   /   FIRST NIGHTMARE OR ABYSS CLEAR", "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\178\224\184\162\224\184\167\224\184\177\224\184\153\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\184\156\224\185\136\224\184\178\224\184\153\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140\224\184\171\224\184\163\224\184\183\224\184\173\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\184\130\224\184\173\224\184\135\224\184\167\224\184\177\224\184\153")
	local v94 = v_u_11.gold
	v_u_2.Text(v78, "EggHint", v93, 20, 523, 1040, 46, 18, v94 or v_u_12, v_u_13)
end
function v_u_19.Shop(p95, p96) -- name: Shop
	-- upvalues: (copy) v_u_18, (copy) v_u_70
	v_u_18.level = p96 == 3 and 3 or 1
	v_u_70(p95, 1)
end
function v_u_19.Eggs(p_u_97, p_u_98, p_u_99) -- name: Eggs
	-- upvalues: (copy) v_u_70, (copy) v_u_2, (copy) v_u_9, (copy) v_u_3, (copy) v_u_14, (copy) v_u_11, (copy) v_u_12, (copy) v_u_13, (copy) v_u_17, (copy) v_u_19, (copy) v_u_8, (copy) v_u_1, (copy) v_u_22, (copy) v_u_21, (copy) v_u_15, (copy) v_u_6, (copy) v_u_16, (copy) v_u_20
	local function v_u_102(p100, p101)
		-- upvalues: (copy) p_u_97
		if p_u_97.gui:GetAttribute("ThaiText") then
			p100 = p101 or p100
		end
		return p100
	end
	local v_u_103 = p_u_97.p.rift
	local v104 = v_u_102("RIFT EGGS", "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
	local function v105()
		-- upvalues: (copy) p_u_98, (copy) p_u_97, (ref) v_u_70
		if p_u_98 then
			p_u_97:Pets("bag")
		else
			v_u_70(p_u_97, 1)
		end
	end
	local v_u_106 = v_u_2.Page(p_u_97, v104, 1080, 592, v105)
	p_u_97.modalPage = "ud1_rift"
	p_u_97.ud1TrialPage = v_u_106
	local v107 = v_u_9.draw(v_u_106, "Stage", 10, 24, 55, 1032, "stages")
	v107.Size = UDim2.fromOffset(1032, 133)
	v107.ScaleType = Enum.ScaleType.Stretch
	v_u_9.draw(v107, "Egg", 28, 12, 4, 124)
	local v_u_108 = v_u_3.Frame(v107, "Count", 157, 21, 846, 92, v_u_14)
	local v109 = v_u_102("EGGS  ", "\224\185\132\224\184\130\224\185\136  ") .. v_u_103.eggs .. "     /     " .. v_u_102("SECRET CHOICES  ", "\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149  ") .. v_u_103.choices
	local v110 = v_u_11.gold
	v_u_2.Text(v_u_108, "Balance", v109, 7, 4, 640, 40, 22, v110 or v_u_12, v_u_13)
	local v111 = v_u_102("BONUS CHOICE EVERY 40 HATCHES   ", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\151\224\184\184\224\184\129 40 \224\184\159\224\184\173\224\184\135   ") .. v_u_103.hatched % 40 .. " / 40"
	local v112 = v_u_17
	v_u_2.Text(v_u_108, "Progress", v111, 6, 45, 640, 36, 18, v112 or v_u_12, v_u_13)
	local v_u_113 = false
	local v_u_114 = p_u_97.p.settings.petAutoLock ~= false
	v_u_2.Button(v_u_108, "EggAutoLock", v_u_114 and v_u_102("AUTO LOCK\nON", "\224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180\n\224\185\128\224\184\155\224\184\180\224\184\148") or v_u_102("AUTO LOCK\nOFF", "\224\184\165\224\185\135\224\184\173\224\184\129\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180\n\224\184\155\224\184\180\224\184\148"), 656, 13, 180, 66, function()
		-- upvalues: (ref) v_u_113, (copy) p_u_97, (copy) v_u_102, (copy) v_u_114, (copy) v_u_108, (ref) v_u_19, (copy) p_u_98, (copy) p_u_99
		if v_u_113 then
			return
		elseif p_u_97.busy then
			p_u_97:Toast(v_u_102("PLEASE WAIT FOR YOUR CURRENT REQUEST", "\224\184\129\224\184\163\224\184\184\224\184\147\224\184\178\224\184\163\224\184\173\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178"), true)
		else
			v_u_113 = true
			p_u_97:Request("Setting", {
				["key"] = "petAutoLock",
				["value"] = nil,
				["value"] = not v_u_114
			}, function()
				-- upvalues: (ref) p_u_97, (ref) v_u_108, (ref) v_u_19, (ref) p_u_98, (ref) p_u_99
				if p_u_97.overlay and v_u_108:IsDescendantOf(p_u_97.overlay) then
					v_u_19.Eggs(p_u_97, p_u_98, p_u_99)
				end
			end, function(p115)
				-- upvalues: (ref) v_u_113, (ref) p_u_97
				v_u_113 = false
				p_u_97:Toast(p115, true)
			end)
		end
	end, v_u_114 and v_u_11.green or v_u_11.line, 16)
	local function v_u_122(p_u_116, p117, p118) -- name: act
		-- upvalues: (ref) v_u_113, (copy) p_u_97, (copy) v_u_102, (copy) v_u_103, (copy) v_u_108, (copy) p_u_98, (ref) v_u_19
		if v_u_113 then
			return
		elseif p_u_97.busy then
			p_u_97:Toast(v_u_102("PLEASE WAIT FOR YOUR CURRENT REQUEST", "\224\184\163\224\184\173\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\184\170\224\184\177\224\184\129\224\184\132\224\184\163\224\184\185\224\185\136"), true)
		else
			v_u_113 = true
			p_u_97:Request(p_u_116, {
				["index"] = p117,
				["epoch"] = v_u_103.epoch,
				["count"] = p118
			}, function(p119)
				-- upvalues: (ref) p_u_97, (ref) v_u_108, (copy) p_u_116, (ref) p_u_98, (ref) v_u_19
				if p_u_97.overlay and v_u_108:IsDescendantOf(p_u_97.overlay) then
					if p_u_116 == "RiftHatch" then
						p_u_97.riftHatchFromPets = p_u_98
						require(script.Parent.UD1Eggs).reveal(p_u_97, "rift", p119)
					else
						v_u_19.Eggs(p_u_97, p_u_98, p119)
					end
				else
					return
				end
			end, function(p120)
				-- upvalues: (ref) v_u_113, (ref) p_u_97, (ref) v_u_108, (ref) v_u_19, (ref) p_u_98
				v_u_113 = false
				require(script.Parent.UD1Eggs).onError(p_u_97, p120, function()
					-- upvalues: (ref) p_u_97, (ref) v_u_108
					local v121 = p_u_97.overlay
					if v121 then
						v121 = v_u_108:IsDescendantOf(p_u_97.overlay)
					end
					return v121
				end, function()
					-- upvalues: (ref) v_u_19, (ref) p_u_97, (ref) p_u_98
					v_u_19.Eggs(p_u_97, p_u_98)
				end)
			end)
		end
	end
	for v123, v124 in ipairs(v_u_8.petKeys) do
		local v125 = v_u_1.PetById[v124]
		local v126 = Color3.fromHex(v_u_1.Rarity[v125.r].color)
		local v127 = 25 + (v123 - 1) * 148
		local v128 = v_u_2.Panel(v_u_106, "Species" .. v123, v127, 203, 141, 196, v126)
		v_u_9.draw(v128, "Companion", 20 + v123, 11, 6, 119)
		local v129 = v_u_22(p_u_97, v125.name)
		local v130 = v_u_12
		v_u_2.Text(v128, "Name", v129, 4, 118, 133, 43, 16, v130 or v_u_12, v_u_13)
		local v131 = v125.weight .. "%"
		v_u_2.Text(v128, "Rate", v131, 4, 159, 133, 29, 17, v126 or v_u_12, v_u_13)
	end
	local v132 = p_u_99 and p_u_99.message or v_u_102("SHINY 1%   /   A BONUS SECRET DOES NOT REPLACE YOUR HATCH", "\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136 1%   /   \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\132\224\184\148\224\185\137\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\130\224\184\148\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\148\224\185\137\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\151\224\184\181\224\185\136\224\184\159\224\184\177\224\184\129\224\184\149\224\184\178\224\184\161\224\184\155\224\184\129\224\184\149\224\184\180")
	local v133 = v_u_21.message(p_u_97, v132)
	local v134 = p_u_99 and v_u_15 or v_u_17
	v_u_2.Text(v_u_106, "Result", v133, 18, 404, 1044, 57, 19, v134 or v_u_12, v_u_13)
	v_u_2.Button(v_u_106, "RiftPets", v_u_102("MY PETS", "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\130\224\184\173\224\184\135\224\184\137\224\184\177\224\184\153"), 24, 474, 160, 80, function()
		-- upvalues: (copy) p_u_97, (copy) p_u_99
		local v135 = p_u_97
		local v136 = "bag"
		local v137 = p_u_99
		if v137 then
			v137 = p_u_99.uid
		end
		v135:Pets(v136, v137)
	end, v_u_11.blue, 19)
	local v_u_138 = v_u_1.PetCapacity(p_u_97.p)
	for _ in pairs(p_u_97.p.pets) do
		v_u_138 = v_u_138 - 1
	end
	local function v145(p139, p140, p141, p_u_142, p143) -- name: hatchButton
		-- upvalues: (copy) v_u_103, (ref) v_u_138, (ref) v_u_2, (copy) v_u_106, (copy) v_u_102, (copy) p_u_97, (copy) v_u_122, (ref) v_u_11
		local v144
		if p_u_142 <= v_u_103.eggs then
			v144 = p_u_142 <= v_u_138
		else
			v144 = false
		end
		v_u_2.Button(v_u_106, p139, v_u_102("HATCH x", "\224\184\159\224\184\177\224\184\129 x") .. p_u_142, p140, 474, p141, 80, function()
			-- upvalues: (ref) v_u_103, (copy) p_u_142, (ref) p_u_97, (ref) v_u_102, (ref) v_u_138, (ref) v_u_122
			if v_u_103.eggs < p_u_142 then
				p_u_97:Toast(v_u_102("RIFT EGGS NEEDED  ", "\224\184\149\224\185\137\224\184\173\224\184\135\224\185\131\224\184\138\224\185\137\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129  ") .. p_u_142, true)
				return
			elseif v_u_138 < p_u_142 then
				p_u_97:Toast(v_u_102("FREE PET SLOTS NEEDED  ", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\184\138\224\185\136\224\184\173\224\184\135\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\167\224\185\136\224\184\178\224\184\135  ") .. p_u_142 .. v_u_102("  /  FREE  ", "  /  \224\184\167\224\185\136\224\184\178\224\184\135  ") .. v_u_138, true)
			else
				v_u_122("RiftHatch", nil, p_u_142)
			end
		end, v144 and p143 and p143 or v_u_11.line, 19)
	end
	v145("Crack", 194, 150, 1, v_u_11.green)
	v145("CrackBatch", 354, 170, v_u_8.hatchBatch, v_u_11.gold)
	for v_u_146 = 1, 2 do
		v_u_2.Button(v_u_106, "Pick" .. v_u_146, v_u_102("PICK  ", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129  ") .. v_u_22(p_u_97, v_u_6.specs[v_u_146][1]), (v_u_146 - 1) * 266 + 534, 474, 256, 80, function()
			-- upvalues: (copy) v_u_103, (copy) v_u_122, (copy) v_u_146, (copy) p_u_97, (copy) v_u_102
			if v_u_103.choices > 0 then
				v_u_122("RiftPick", v_u_146)
			else
				p_u_97:Toast(v_u_102("HATCH 40 EGGS FIRST", "\224\184\159\224\184\177\224\184\129\224\185\132\224\184\130\224\185\136\224\185\131\224\184\171\224\185\137\224\184\132\224\184\163\224\184\154 40 \224\184\159\224\184\173\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153"), true)
			end
		end, v_u_103.choices > 0 and v_u_16 or v_u_11.line, 17)
		v_u_20.Bind(p_u_97, v_u_106:FindFirstChild("Pick" .. v_u_146), "riftChoice")
	end
	v_u_20.Bind(p_u_97, v_u_106:FindFirstChild("Crack"), "riftHatch")
end
local function v_u_159(p147, p148, p149, p150, p_u_151, p_u_152, p153) -- name: bar
	-- upvalues: (copy) v_u_3, (copy) v_u_14
	local v_u_154 = v_u_3.Frame(p147, p148, p149, p150, p_u_151, p_u_152, v_u_14)
	local v_u_155 = v_u_3.Frame(v_u_154, "Fill", 2, 2, p_u_151 - 4, p_u_152 - 4, p153)
	return function(p156)
		-- upvalues: (copy) v_u_154, (copy) p_u_151, (copy) v_u_155, (copy) p_u_152
		if v_u_154.Visible ~= (p156 > 0) then
			v_u_154.Visible = p156 > 0
		end
		local v157 = (p_u_151 - 4) * math.clamp(p156, 0, 1)
		local v158 = math.floor(v157)
		if v158 ~= v_u_155.Size.X.Offset then
			v_u_155.Size = UDim2.fromOffset(v158, p_u_152 - 4)
		end
	end
end
local v_u_160 = require(script.Parent.UD1DungeonRepeat)
local function v_u_433(p_u_161, p162, p_u_163, p164) -- name: fight
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_14, (copy) v_u_9, (copy) v_u_2, (copy) v_u_1, (copy) v_u_10, (copy) v_u_7, (copy) v_u_159, (copy) v_u_11, (copy) v_u_12, (copy) v_u_13, (copy) v_u_17, (copy) v_u_4, (copy) v_u_22, (copy) v_u_70, (copy) v_u_160, (copy) v_u_433, (copy) v_u_19, (copy) v_u_15, (copy) v_u_16, (copy) v_u_18, (copy) v_u_6
	local function v_u_167(p165, p166)
		-- upvalues: (copy) p_u_161
		if p_u_161.gui:GetAttribute("ThaiText") then
			p165 = p166 or p165
		end
		return p165
	end
	local v_u_168 = script.Parent:WaitForChild("RiftStream", 5)
	if v_u_168 then
		local v_u_169 = v_u_5.view(p_u_161.p)
		v_u_5.read(v_u_169, p162)
		local v_u_170 = v_u_169.partySize and v_u_167("PARTY", "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137") or (v_u_169.eclipse and v_u_167("ECLIPSE", "\224\184\132\224\184\163\224\184\178\224\184\170\224\184\151\224\184\165\224\184\178\224\184\162") or v_u_167("DUNGEON", "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153"))
		local v_u_171 = v_u_169.id
		local function v_u_174(p172, p173) -- name: send
			-- upvalues: (copy) v_u_169, (copy) p_u_161, (copy) v_u_167, (copy) v_u_168, (copy) v_u_171
			if v_u_169.partySize and (p172 == "pause" or p172 == "speed" and v_u_169.partyHost ~= p_u_161.p.userId) then
				if not p_u_161.overlay then
					p_u_161:Toast(p172 == "pause" and v_u_167("PARTY BATTLE CANNOT PAUSE", "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\185\129\224\184\154\224\184\154\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137") or v_u_167("HOST SETS SPEED", "\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\171\224\185\137\224\184\173\224\184\135\224\184\155\224\184\163\224\184\177\224\184\154\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167"))
				end
				return
			elseif v_u_169.winter and ((v_u_169.wTeam or 1) > 1 and (p172 == "pause" or p172 == "speed" and v_u_169.wHost ~= p_u_161.p.userId)) then
				if p_u_161.riftBattle == v_u_169 and not p_u_161.overlay then
					p_u_161:Toast(p172 == "pause" and v_u_167("PARTY RAID CANNOT PAUSE", "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\163\224\184\148\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137") or v_u_167("HOST SETS SPEED", "\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\171\224\185\137\224\184\173\224\184\135\224\184\155\224\184\163\224\184\177\224\184\154\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167"))
				end
			else
				v_u_168:FireServer(v_u_171, p172, p173)
			end
		end
		if p_u_161.modalPage == "secret_trial" then
			p_u_161:Close()
		end
		p_u_161.shownChoice = nil
		if not (p164 and p_u_161.overlay) then
			p_u_161:Close(true)
		end
		if not p164 then
			p_u_161.riftLosses = 0
		end
		p_u_161:ClearCutins()
		if p_u_161.toast and p_u_161.toastOverModal == false then
			p_u_161.toastUntil = 0
			p_u_161.toast.Visible = false
		end
		if p_u_161.cutin then
			p_u_161.cutin.Visible = false
		end
		local v_u_175 = v_u_3.Frame(p_u_161.field.Parent, "RiftArena", 0, 0, 1280, 720, v_u_14)
		v_u_175.Size = UDim2.fromScale(1, 1)
		v_u_175.ZIndex = 60
		v_u_175.ClipsDescendants = true
		local v176 = v_u_169.eclipse and 5 or (v_u_169.winter and 10 or v_u_169.zone + (v_u_169.abyss and 5 or 0))
		local v_u_177 = v_u_9.draw(v_u_175, "Stage", v176, 0, 0, 1280, "stages")
		v_u_177.Size = UDim2.fromOffset(1280, 720)
		v_u_177.ScaleType = Enum.ScaleType.Stretch
		v_u_177.ZIndex = 61
		v_u_177.ImageColor3 = Color3.fromRGB(205, 212, 227)
		local v_u_178 = v_u_177:Clone()
		v_u_178.Name = "Walkway"
		v_u_178.Parent = v_u_175
		local v_u_179 = v_u_2.Frame(v_u_175, "RiftField", 0, 0, 1032, 252)
		v_u_179.ZIndex = 62
		local v_u_180 = Instance.new("UIScale")
		v_u_180.Parent = v_u_179
		local v_u_181 = v_u_2.Frame(v_u_179, "Monsters", 0, 0, 1032, 252)
		local v_u_182 = v_u_2.Frame(p_u_161.canvas, "RiftControls", 0, 0, 1280, 720)
		v_u_182.Size = UDim2.fromScale(1, 1)
		v_u_182.ZIndex = 8
		v_u_182:SetAttribute("RunKey", v_u_171)
		local v_u_183 = v_u_2.Frame(v_u_182, "RiftBar", 0, 0, 1080, 60)
		local v_u_184 = Instance.new("UIScale")
		v_u_184.Parent = v_u_183
		local v_u_185 = v_u_2.Frame(v_u_182, "Encounter", 0, 0, 1080, 52)
		local v_u_186 = Instance.new("UIScale")
		v_u_186.Parent = v_u_185
		local v_u_187 = nil
		local v_u_188 = nil
		local v_u_189 = nil
		local v_u_190 = 0
		local function v_u_221() -- name: layout
			-- upvalues: (copy) p_u_161, (ref) v_u_190, (copy) v_u_169, (copy) v_u_177, (ref) v_u_1, (copy) v_u_178, (ref) v_u_9, (copy) v_u_180, (copy) v_u_179, (ref) v_u_187, (ref) v_u_188, (ref) v_u_189, (copy) v_u_184, (copy) v_u_183, (copy) v_u_186, (copy) v_u_185
			local v191 = p_u_161.designWidth
			local v192 = p_u_161.designHeight
			local _, v193 = p_u_161:Position({
				["side"] = 1,
				["slot"] = 1
			})
			local _, v194 = p_u_161:Position({
				["side"] = 1,
				["slot"] = 2
			})
			local v195 = v192 / 32
			local v196 = v193 - math.clamp(v195, 18, 36)
			local v197 = math.round(v196)
			v_u_190 = v_u_169.eclipse and 5 or v_u_169.zone + (v_u_169.abyss and 5 or 0)
			if v_u_169.winter then
				v_u_177.Image = v_u_1.Winter.sheets[1]
				v_u_178.Image = v_u_177.Image
				v_u_177.ScaleType = Enum.ScaleType.Stretch
				v_u_178.ScaleType = v_u_177.ScaleType
				v_u_177.ImageRectOffset = Vector2.zero
				v_u_177.ImageRectSize = Vector2.new(1023, 392)
				v_u_178.ImageRectOffset = Vector2.new(0, 392)
				v_u_178.ImageRectSize = Vector2.new(1023, 184)
				v_u_177.Size = UDim2.fromOffset(v191, v197 + 1)
				v_u_178.Size = UDim2.fromOffset(v191, v192 - v197 + 1)
				v_u_177.Position = UDim2.fromOffset(0, 0)
				v_u_178.Position = UDim2.fromOffset(0, v197)
				v_u_177.ImageColor3 = Color3.fromRGB(185, 205, 225)
				v_u_178.ImageColor3 = v_u_177.ImageColor3
				v_u_177.ResampleMode = Enum.ResamplerMode.Default
				v_u_178.ResampleMode = v_u_177.ResampleMode
			else
				v_u_9.field(v_u_177, v_u_178, v_u_190, v191, v192, v197)
			end
			local v198 = v191 * 0.81 / 1032
			local v199 = v192 * 0.555 / 252
			local v200 = math.min(v198, v199)
			local v201 = (v191 - v200 * 1032) * 0.5
			local v202 = math.round(v201)
			local v203 = v194 - v200 * 224
			local v204 = math.round(v203)
			v_u_180.Scale = v200
			v_u_179.Position = UDim2.fromOffset(v202, v204)
			if v_u_187 then
				v_u_187:align(v202, v204, v200, v193)
				if v_u_188 then
					v_u_188.Position = UDim2.fromOffset(v_u_187.petX - 36, v_u_187.petY - 36)
				end
				v_u_189.Position = UDim2.fromOffset(v_u_187.petX - 81, v_u_187.petY + 32)
			end
			local v205 = v_u_184
			local v206 = v191 * 0.89 / 1080
			local v207 = v192 / 830
			v205.Scale = math.min(v206, v207)
			local v208 = v_u_183
			local v209 = UDim2.fromOffset
			local v210 = (v191 - 1080 * v_u_184.Scale) * 0.5
			local v211 = math.round(v210)
			local v212 = v192 * 0.246
			v208.Position = v209(v211, (math.round(v212)))
			local v213 = v_u_186
			local v214 = v191 * 0.84 / 1080
			local v215 = v192 / 855
			v213.Scale = math.min(v214, v215)
			local v216 = v_u_185
			local v217 = UDim2.fromOffset
			local v218 = (v191 - 1080 * v_u_186.Scale) * 0.5
			local v219 = math.round(v218)
			local v220 = v192 * 0.175
			v216.Position = v217(v219, (math.round(v220)))
		end
		local v_u_222 = p_u_161.canvas:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: (copy) v_u_179, (copy) v_u_221
			task.defer(function()
				-- upvalues: (ref) v_u_179, (ref) v_u_221
				if v_u_179.Parent then
					v_u_221()
				end
			end)
		end)
		v_u_187 = v_u_10.new(p_u_161, v_u_169, v_u_179)
		v_u_179.ClipsDescendants = false
		local v_u_223 = v_u_190
		local v_u_224 = v_u_187
		for _, v225 in ipairs(v_u_169.units) do
			if v225.side ~= 1 or v225.summoned then
				continue
			end
			v_u_224:ally(v225)
		end
		local v_u_226 = v_u_169.petStats or (p_u_161.p.pets[p_u_161.p.petId] or {})
		local v_u_227 = nil
		if v_u_169.spirit then
			v_u_188 = v_u_9.draw(v_u_179, "RiftPet", 20 + v_u_169.spirit.i, 18, 133, 72)
			for _, v228 in pairs(v_u_1.PetById) do
				if v228.rift ~= v_u_169.spirit.i then
					continue
				end
				v_u_227 = v228
			end
		else
			if v_u_169.petStats then
				v_u_227 = v_u_1.PetDef({
					["def"] = v_u_169.petStats.pet,
					["beast"] = v_u_169.petStats.beast
				}) or nil
			else
				v_u_227 = nil
			end
			if v_u_227 then
				v_u_188 = v_u_3.Icon(v_u_179, v_u_1.Assets.Pets, 12, 18, 133, 72)
				v_u_3.PetForms.Apply(v_u_188, v_u_227, v_u_226.shiny)
			end
		end
		local v_u_229
		if v_u_188 and (v_u_227 and (not v_u_169.partyPet or v_u_169.partyPet == p_u_161.p.userId)) and (not v_u_169.wHost or v_u_169.wHost == p_u_161.p.userId) then
			local v_u_230 = nil
			local v_u_231 = nil
			local v_u_232 = nil
			local v_u_233 = nil
			v_u_229 = function()
				-- upvalues: (copy) p_u_161, (ref) v_u_7, (ref) v_u_224, (ref) v_u_230, (ref) v_u_231, (ref) v_u_232, (ref) v_u_233, (ref) v_u_188, (ref) v_u_227, (copy) v_u_226
				local v234 = p_u_161.p.winter26
				local v235 = v_u_7.scarfVisible(v234)
				local v236 = v_u_224.spirit
				if v236 then
					v236 = v_u_224.spirit.frame
				end
				if v_u_230 ~= v235 or v235 and v236 ~= v_u_231 then
					v_u_230 = v235
					v_u_231 = v236
					local v237, v238 = v_u_7.pet(v_u_188, v234, v_u_227.id, v_u_227.beast, v_u_226.shiny, v236)
					v_u_232 = v237
					v_u_233 = v238
				end
				if v_u_232 and p_u_161.p.settings.fx ~= false then
					v_u_7.sway(v_u_232, v_u_233, v_u_224.time)
				end
			end
			v_u_229()
		else
			v_u_229 = nil
		end
		v_u_224:stageTeam(v_u_188)
		if v_u_188 and v_u_169.petStats then
			local v239 = v_u_1.PetById[v_u_169.petStats.pet]
			if v239 and v239.winter then
				v_u_188.Name = "WinterPet"
				v_u_188.ResampleMode = Enum.ResamplerMode.Pixelated
				v_u_224.spirit.winter = {
					["i"] = ({
						5,
						4,
						7,
						6,
						3,
						2
					})[v239.winter],
					["nextAt"] = v_u_169.petAt or 8
				}
			end
		end
		local v_u_240 = v_u_9.draw(v_u_179, "Objective", 15, 495, 43, 114, "big")
		v_u_240.Visible = false
		local v_u_241 = v_u_3.Frame(v_u_179, "ObjectiveHP", 478, 185, 149, 26, v_u_14)
		v_u_241.Visible = false
		v_u_240.ZIndex = v_u_179.ZIndex + 12
		v_u_241.ZIndex = v_u_179.ZIndex + 13
		local v_u_242 = v_u_159(v_u_241, "Meter", 4, 2, 141, 22, v_u_11.gold)
		local v_u_243 = nil
		local v_u_244 = v_u_169.speed
		local v_u_245 = false
		local v_u_246 = 0
		local v_u_247 = {}
		local v248 = v_u_11.gold
		local v_u_249 = v_u_2.Text(v_u_185, "RiftEnemy", "", 136, 0, 808, 48, 29, v248 or v_u_12, v_u_13)
		local v_u_250
		if v_u_169.winter then
			v_u_250 = v_u_167("JONG", "\224\184\136\224\184\135") .. "  /  " .. require(script.Parent.WinterState).tierName(v_u_169.winter, p_u_161.gui:GetAttribute("ThaiText"))
		else
			v_u_250 = nil
		end
		local v251 = v_u_17
		v_u_189 = v_u_2.Text(v_u_179, "RiftPetNote", "", 0, 205, 162, 29, 13, v251 or v_u_12, v_u_13)
		v_u_189.ZIndex = v_u_179.ZIndex + 17
		v_u_221()
		local v252 = v_u_11.gold
		local v_u_253 = v_u_2.Text(v_u_183, "RiftReport", "", 165, 0, 750, 52, 23, v252 or v_u_12, v_u_13)
		local v_u_261, v_u_262 = require(script.Parent.DungeonBoons).Trial(p_u_161, v_u_169, v_u_182, {
			["attack"] = v_u_4.boonAttack[v_u_169.level],
			["area"] = function(p254) -- name: area
				-- upvalues: (ref) v_u_22, (copy) p_u_161, (ref) v_u_4
				local v255 = v_u_22
				local v256 = p_u_161
				local v257 = v_u_4.zones
				local v258 = p254 / 5
				return v255(v256, v257[math.ceil(v258)])
			end,
			["partyHint"] = v_u_167("First pick applies to the party", "\224\184\132\224\184\153\224\185\129\224\184\163\224\184\129\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\136\224\184\176\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\131\224\184\171\224\185\137\224\184\151\224\184\177\224\185\137\224\184\135\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137"),
			["choose"] = function(p259, p260) -- name: choose
				-- upvalues: (copy) v_u_174
				v_u_174("choose", {
					["floor"] = p259,
					["pick"] = p260
				})
			end
		})
		local v_u_263 = nil
		local v_u_264 = nil
		local v_u_265 = false
		local function v_u_271(p_u_266) -- name: leave
			-- upvalues: (ref) v_u_265, (copy) v_u_262, (copy) v_u_169, (copy) p_u_161, (copy) v_u_174, (ref) v_u_263, (ref) v_u_264, (copy) v_u_222, (ref) v_u_224, (copy) v_u_175, (copy) v_u_182, (ref) v_u_70, (ref) v_u_1, (ref) v_u_160, (ref) v_u_433, (ref) v_u_22, (ref) v_u_19
			if not v_u_265 then
				v_u_265 = true
				v_u_262()
				if p_u_266 and not (v_u_169.eclipse or v_u_169.winter) then
					p_u_161.trialRepeatLevel = nil
				end
				if not v_u_169.done then
					v_u_174("exit")
				end
				if v_u_263 then
					v_u_263:Disconnect()
				end
				if v_u_264 then
					v_u_264:Disconnect()
				end
				v_u_222:Disconnect()
				p_u_161.riftBattle = nil
				p_u_161.riftControl = nil
				p_u_161.riftExit = nil
				p_u_161.dismissDungeon = nil
				v_u_224:close()
				v_u_175:Destroy()
				v_u_182:Destroy()
				if p_u_266 == "repeat" then
					p_u_161.riftAgain = {}
				end
				p_u_161:HUD()
				if p_u_266 then
					local function v_u_269() -- name: nextPage
						-- upvalues: (ref) p_u_161, (ref) v_u_169, (copy) p_u_266, (ref) v_u_70, (ref) v_u_1, (ref) v_u_160, (ref) v_u_433, (ref) v_u_22, (ref) v_u_19
						if p_u_161.riftBattle then
							p_u_161.riftAgain = nil
							return
						elseif v_u_169.partySize then
							if p_u_266 == "shop" then
								v_u_70(p_u_161, 1)
								return
							elseif p_u_161.raid and p_u_161.raid.party then
								p_u_161:RaidParty()
							else
								p_u_161:DungeonMenu(v_u_169.level + 2)
							end
						else
							if v_u_169.winter then
								if p_u_266 == "repeat" and (p_u_161.trainAuto and require(script.Parent.WinterState).day(v_u_1.SummonNow())) then
									v_u_160.again(p_u_161, "WinterRoom", {
										["op"] = "solo",
										["tier"] = nil,
										["tier"] = v_u_169.winter
									}, function()
										-- upvalues: (ref) p_u_161
										return p_u_161.trainAuto == true
									end, function(p267)
										-- upvalues: (ref) v_u_433, (ref) p_u_161
										if p267 and p267.packet then
											v_u_433(p_u_161, p267.packet, nil, true)
										end
									end, function(p268)
										-- upvalues: (ref) p_u_161, (ref) v_u_22
										p_u_161.trainAuto = nil
										p_u_161:Toast(v_u_22(p_u_161, p268), true)
										if not (p_u_161.overlay or p_u_161.riftBattle) then
											require(script.Parent.WinterMenu).Open(p_u_161, 2)
										end
									end)
									return
								end
								p_u_161.trainAuto = nil
								p_u_161.riftAgain = nil
								if not p_u_161.overlay then
									require(script.Parent.WinterMenu).Open(p_u_161, p_u_266 == "shop" and 3 or 1)
									return
								end
							else
								if p_u_161.modalPage == "secret_trial" then
									return
								end
								if p_u_266 == "shop" then
									v_u_70(p_u_161, 1)
									return
								end
								v_u_19.Open(p_u_161, v_u_169.level)
							end
							return
						end
					end
					if v_u_169.partySize then
						local function v_u_270() -- name: sync
							-- upvalues: (ref) p_u_161, (copy) v_u_270, (copy) v_u_269
							if p_u_161.riftBattle or not p_u_161.gui.Parent then
								return
							elseif p_u_161.busy then
								task.delay(0.15, v_u_270)
							else
								p_u_161:Request("Sync", {}, v_u_269)
							end
						end
						task.delay(0.15, v_u_270)
						return
					end
					if p_u_266 ~= "repeat" and (v_u_169.done and (v_u_169.reward and (v_u_169.winter or p_u_161.p.rift.epoch < v_u_169.reward.epoch))) then
						if p_u_161.busy then
							task.delay(0.35, v_u_269)
						else
							p_u_161:Request("Sync", {}, v_u_269)
						end
					end
					v_u_269()
				end
			end
		end
		local function v277() -- name: exit
			-- upvalues: (copy) v_u_169, (copy) v_u_271, (copy) v_u_174, (ref) v_u_2, (copy) p_u_161, (copy) v_u_167, (ref) v_u_265, (ref) v_u_12, (ref) v_u_13, (ref) v_u_11
			if v_u_169.done then
				v_u_271(true)
			else
				local v_u_272 = v_u_169.paused or v_u_169.partySize ~= nil
				if not v_u_272 then
					v_u_174("pause", true)
				end
				local v_u_273 = v_u_2.Page(p_u_161, v_u_169.winter and v_u_167("LEAVE TRAIN", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\185\128\224\184\163\224\184\148") or (v_u_169.eclipse and v_u_167("LEAVE ECLIPSE", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\132\224\184\163\224\184\178\224\184\170\224\184\151\224\184\165\224\184\178\224\184\162") or v_u_167("LEAVE DUNGEON", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153")), 728, 315, function()
					-- upvalues: (ref) p_u_161
					p_u_161:Close()
				end)
				p_u_161.modalPage = "rift_exit"
				local v_u_274 = false
				v_u_273.AncestryChanged:Connect(function()
					-- upvalues: (copy) v_u_273, (ref) p_u_161, (ref) v_u_265, (copy) v_u_272, (ref) v_u_274, (ref) v_u_174
					if not (v_u_273:IsDescendantOf(p_u_161.gui) or (v_u_265 or (v_u_272 or v_u_274))) then
						v_u_174("pause", false)
					end
				end)
				local v275 = v_u_169.partySize and v_u_167("Leave the party and forfeit the remaining rewards?", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\129\224\184\165\224\184\176\224\184\170\224\184\165\224\184\176\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\185\131\224\184\153\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136") or v_u_169.winter and v_u_167("Leave without claiming stamps?", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\185\128\224\184\163\224\184\148\224\185\130\224\184\148\224\184\162\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\149\224\184\163\224\184\178\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136") or (v_u_169.eclipse and v_u_167("End the battle without rewards?", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\185\130\224\184\148\224\184\162\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136") or v_u_167("Keep cleared floor rewards and end this run?", "\224\184\136\224\184\154\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\185\129\224\184\165\224\184\176\224\185\128\224\184\129\224\185\135\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\136\224\184\178\224\184\129\224\184\138\224\184\177\224\185\137\224\184\153\224\184\151\224\184\181\224\185\136\224\184\156\224\185\136\224\184\178\224\184\153\224\185\129\224\184\165\224\185\137\224\184\167\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136"))
				local v276 = v_u_12
				v_u_2.Text(v_u_273, "ExitMessage", v275, 35, 68, 658, 92, 23, v276 or v_u_12, v_u_13)
				v_u_2.Button(v_u_273, "RiftCancel", v_u_167("RESUME", "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\149\224\185\136\224\184\173"), 26, 184, 332, 86, function()
					-- upvalues: (ref) p_u_161
					p_u_161:Close()
				end, v_u_11.blue, 21)
				v_u_2.Button(v_u_273, "RiftQuit", v_u_167("LEAVE", "\224\184\173\224\184\173\224\184\129"), 369, 184, 332, 86, function()
					-- upvalues: (ref) v_u_274, (ref) p_u_161, (ref) v_u_271
					v_u_274 = true
					p_u_161:Close(true)
					v_u_271(true)
				end, v_u_11.red, 21)
			end
		end
		p_u_161.riftBattle = v_u_169
		p_u_161.riftControl = v_u_174
		p_u_161.riftExit = v277
		if v_u_169.partySize then
			function p_u_161.dismissDungeon()
				-- upvalues: (copy) v_u_169, (ref) v_u_265, (copy) v_u_262, (copy) v_u_174, (ref) v_u_263, (ref) v_u_264, (copy) v_u_222, (copy) p_u_161, (ref) v_u_224, (copy) v_u_175, (copy) v_u_182
				if v_u_169.done then
					if v_u_265 then
						return
					end
					v_u_265 = true
					v_u_262()
					if not v_u_169.done then
						v_u_174("exit")
					end
					if v_u_263 then
						v_u_263:Disconnect()
					end
					if v_u_264 then
						v_u_264:Disconnect()
					end
					v_u_222:Disconnect()
					p_u_161.riftBattle = nil
					p_u_161.riftControl = nil
					p_u_161.riftExit = nil
					p_u_161.dismissDungeon = nil
					v_u_224:close()
					v_u_175:Destroy()
					v_u_182:Destroy()
					p_u_161:HUD()
				end
			end
		end
		local function v_u_281(p_u_278) -- name: restart
			-- upvalues: (ref) v_u_265, (copy) p_u_161, (copy) v_u_169, (copy) v_u_262, (copy) v_u_174, (ref) v_u_263, (ref) v_u_264, (copy) v_u_222, (ref) v_u_224, (copy) v_u_175, (copy) v_u_182, (ref) v_u_160, (copy) v_u_168, (ref) v_u_433, (ref) v_u_19, (ref) v_u_22
			if not v_u_265 and p_u_161.riftBattle == v_u_169 then
				p_u_161.riftAgain = {}
				if not v_u_265 then
					v_u_265 = true
					v_u_262()
					if not v_u_169.done then
						v_u_174("exit")
					end
					if v_u_263 then
						v_u_263:Disconnect()
					end
					if v_u_264 then
						v_u_264:Disconnect()
					end
					v_u_222:Disconnect()
					p_u_161.riftBattle = nil
					p_u_161.riftControl = nil
					p_u_161.riftExit = nil
					p_u_161.dismissDungeon = nil
					v_u_224:close()
					v_u_175:Destroy()
					v_u_182:Destroy()
					p_u_161:HUD()
				end
				v_u_160.again(p_u_161, "RiftStart", p_u_278, function()
					-- upvalues: (ref) p_u_161, (ref) v_u_169
					return p_u_161.trialRepeatLevel == v_u_169.level
				end, function(p279)
					-- upvalues: (ref) p_u_161, (ref) v_u_168, (ref) v_u_433, (copy) p_u_278
					if p_u_161.riftBattle or not p_u_161.gui.Parent then
						p_u_161.trialRepeatLevel = nil
						v_u_168:FireServer(p279.id, "exit")
					else
						v_u_433(p_u_161, p279, p_u_278, true)
					end
				end, function(p280)
					-- upvalues: (ref) p_u_161, (ref) v_u_19, (ref) v_u_169, (ref) v_u_22
					p_u_161.trialRepeatLevel = nil
					if not p_u_161.riftBattle and (not p_u_161.overlay and p_u_161.gui.Parent) then
						v_u_19.Open(p_u_161, v_u_169.level)
					end
					p_u_161:Toast(v_u_22(p_u_161, p280), true)
				end)
			end
		end
		local function v_u_283() -- name: lost
			-- upvalues: (copy) v_u_169, (copy) p_u_161, (ref) v_u_160, (copy) v_u_271, (copy) p_u_163, (copy) v_u_281
			local v282 = not (v_u_169.partySize or v_u_169.eclipse)
			if v282 then
				v282 = (v_u_169.wTeam or 1) == 1
			end
			if v282 and not (v_u_169.paused or v_u_169.done) then
				if v_u_169.winter then
					if p_u_161.trainAuto and v_u_160.keeps(p_u_161, v_u_169) then
						v_u_271("repeat")
						return
					end
				elseif p_u_163 and (p_u_161.trialRepeatLevel == v_u_169.level and v_u_160.keeps(p_u_161, v_u_169)) then
					v_u_281(table.clone(p_u_163))
					return
				end
			end
			v_u_271(true)
		end
		local v_u_284 = v_u_2.Button(v_u_185, "BackTrials", v_u_167("LEAVE", "\224\184\173\224\184\173\224\184\129"), 10, 0, 154, 51, v277, v_u_11.red, 19)
		local function v_u_313() -- name: summary
			-- upvalues: (copy) v_u_169, (ref) v_u_2, (copy) v_u_182, (ref) v_u_15, (ref) v_u_11, (copy) p_u_161, (copy) v_u_167, (ref) v_u_12, (ref) v_u_13, (ref) v_u_17, (ref) v_u_1, (ref) v_u_160, (ref) v_u_265, (copy) v_u_271, (ref) v_u_16, (ref) v_u_9, (ref) v_u_22, (ref) v_u_4, (copy) p_u_163, (ref) v_u_18, (ref) v_u_3, (copy) v_u_281, (copy) v_u_170
			local v285 = v_u_169.reward
			if v285 then
				local v286 = v_u_2.Panel(v_u_182, "RiftResult", 0, 0, 720, 294, v_u_169.win and v_u_15 or v_u_11.line)
				local v287 = v_u_182:FindFirstChild("RiftResult")
				local v288 = Instance.new("UIScale")
				local v289 = p_u_161.designHeight / 710
				v288.Scale = math.min(1, v289)
				v288.Parent = v287
				v287.AnchorPoint = Vector2.new(0.5, 0.5)
				v287.Position = UDim2.fromScale(0.5, 0.475)
				local v290 = v_u_169.win and (v285.first and v_u_167("FIRST CLEAR", "\224\184\156\224\185\136\224\184\178\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129") or v_u_167("VICTORY", "\224\184\138\224\184\153\224\184\176")) or (v_u_169.timedOut and v_u_167("TIME UP", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178") or (v_u_169.cracked and v_u_167("CORE BROKEN", "\224\185\129\224\184\129\224\184\153\224\185\129\224\184\149\224\184\129") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")))
				local v291 = v_u_169.win and v_u_11.gold or v_u_12
				v_u_2.Text(v286, "ResultTitle", v290, 12, 7, 696, 52, 29, v291 or v_u_12, v_u_13)
				if v_u_169.winter then
					local v292 = (v285.bonus or 0) > 0 and (v_u_167("    QUEST +", "   \224\185\128\224\184\132\224\184\167\224\184\170\224\184\149\224\185\140 +") .. v285.bonus or "") or ""
					local v293
					if v285.tokens == 0 then
						v293 = (v285.gearRolls or 0) > 0
					else
						v293 = false
					end
					local v294 = (v293 and v_u_167("DAILY STAMPS FULL   \226\128\162   GEAR ROLLS \195\151", "\224\184\149\224\184\163\224\184\178\224\184\167\224\184\177\224\184\153\224\184\153\224\184\181\224\185\137\224\184\132\224\184\163\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167   \226\128\162   \224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \195\151") .. v285.gearRolls or v_u_167("STAMPS +", "\224\184\149\224\184\163\224\184\178 +") .. v285.tokens .. v_u_167("    SNOW +", "    \224\185\128\224\184\129\224\184\165\224\185\135\224\184\148 +") .. (v285.base or 0) .. (v285.gift and v_u_167("   GIFT +1", "   \224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 +1") or "")) .. v292
					local v295 = v_u_17
					v_u_2.Text(v286, "TrainGain", v294, 15, 60, 690, 41, 18, v295 or v_u_12, v_u_13)
					local v296 = v_u_167("ORE +", "\224\185\129\224\184\163\224\185\136 +") .. v285.ore .. v_u_167("    CRESTS +", "    \224\184\149\224\184\163\224\184\178\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176 +") .. v285.crest .. v_u_167("    SCROLL +", "    \224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 +") .. v285.scrolls
					if (v285.dailyOre or 0) > 0 then
						v296 = v296 .. v_u_167("    DAILY ORE +", "    \224\185\129\224\184\163\224\185\136\224\184\163\224\184\178\224\184\162\224\184\167\224\184\177\224\184\153 +") .. v285.dailyOre
					end
					if v293 then
						v296 = #v285.gear > 0 and v_u_167("GEAR FOUND", "\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140") or v_u_167("NO GEAR THIS TIME", "\224\184\163\224\184\173\224\184\154\224\184\153\224\184\181\224\185\137\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\185\132\224\184\161\224\185\136\224\184\148\224\184\163\224\184\173\224\184\155")
					end
					local v297 = v_u_11.silver
					v_u_2.Text(v286, "Items", v296, 10, 103, 700, 36, 18, v297 or v_u_12, v_u_13)
					local v298 = {}
					for _, v299 in ipairs(v285.gear) do
						local v300 = v_u_1.GearById[v_u_1.Winter.gear[v299[1]]]
						local v301 = v_u_167(v300.name, v300.nameTH) .. (v299[2] == "HELD" and (v_u_167(" (HELD)", " (\224\184\163\224\184\173\224\184\163\224\184\177\224\184\154)") or "") or "")
						table.insert(v298, v301)
					end
					local v302 = table.concat(v298, " / ")
					local v303 = v_u_11.gold
					v_u_2.Text(v286, "Held", v302, 10, 139, 700, 46, 16, v303 or v_u_12, v_u_13)
					if p_u_161.trainAuto and (v_u_169.wTeam == 1 and (not v_u_169.win or (v285.gearRolls or 0) > 0)) and v_u_160.keeps(p_u_161, v_u_169) then
						v_u_160.countdown(p_u_161, v286:FindFirstChild("ResultTitle", true), function()
							-- upvalues: (ref) p_u_161, (ref) v_u_265, (ref) v_u_182, (ref) v_u_169
							local v304 = p_u_161.trainAuto and (not v_u_265 and v_u_182.Parent)
							if v304 then
								v304 = p_u_161.riftBattle == v_u_169
							end
							return v304
						end, function()
							-- upvalues: (ref) v_u_271
							v_u_271("repeat")
						end, v_u_167("s   /   STATION TO STOP", " \224\184\167\224\184\180   /   \224\184\129\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\171\224\184\162\224\184\184\224\184\148"))
					else
						p_u_161.trainAuto = nil
					end
					v_u_2.Button(v286, "FinishRift", v_u_167("STATION", "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181"), 24, 192, 325, 75, function()
						-- upvalues: (ref) v_u_271
						v_u_271(true)
					end, v_u_11.blue, 22)
					v_u_2.Button(v286, "FinishShop", v_u_167("SHOP", "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\132\224\185\137\224\184\178"), 360, 192, 334, 75, function()
						-- upvalues: (ref) v_u_271
						v_u_271("shop")
					end, v_u_16, 22)
					return
				else
					v_u_9.draw(v286, "Marks", 19, 38, 59, 65, "big")
					local v305 = "+" .. v285.tokens
					local v306 = v_u_11.gold
					v_u_2.Text(v286, "Tokens", v305, 102, 61, 81, 58, 23, v306 or v_u_12, v_u_13)
					v_u_9.draw(v286, "Egg", 28, 196, 60, 62)
					local v307 = "+" .. v285.eggs
					local v308 = v_u_11.cyan
					v_u_2.Text(v286, "Eggs", v307, 257, 61, 84, 58, 23, v308 or v_u_12, v_u_13)
					local v309 = v_u_169.eclipse and (v285.tokens == 0 and v_u_169.win and v_u_167("PRACTICE", "\224\184\157\224\184\182\224\184\129\224\184\139\224\185\137\224\184\173\224\184\161") or v_u_22(p_u_161, v_u_4.seals[v_u_4.orders[p_u_163 and p_u_163.order or v_u_18.order][3]])) or v_u_167("GEMS  +", "\224\185\128\224\184\158\224\184\138\224\184\163  +") .. v_u_3.Integer(v285.gems)
					local v310 = v_u_17
					v_u_2.Text(v286, "Gems", v309, 349, 61, 337, 58, 23, v310 or v_u_12, v_u_13)
					local v311 = v_u_169.eclipse and (v_u_169.win and v_u_167("ECLIPSE BREAK", "\224\184\132\224\184\163\224\184\178\224\184\170\224\184\151\224\184\165\224\184\178\224\184\162") or v_u_167("TRY A DIFFERENT SEAL ORDER", "\224\184\165\224\184\173\224\184\135\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\184\165\224\184\179\224\184\148\224\184\177\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129")) or v_u_167("ORE +", "\224\185\129\224\184\163\224\185\136 +") .. v285.ore .. v_u_167("    /    CREST +", "    /    \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\149\224\184\163\224\184\178 +") .. v285.crest
					if v285.first then
						v311 = v311 .. "   /   " .. ({ v_u_167("EPIC CHOICE", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129"), v_u_167("MYTHIC CHOICE", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129"), v_u_22(p_u_161, "Eclipse Breaker") })[v_u_169.level]
					end
					if v285.friendGift then
						v311 = v311 .. v_u_167("  /  FRIEND +", "  /  \224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153 +") .. v285.friendGift
					end
					local v312 = v_u_11.silver
					v_u_2.Text(v286, "More", v311, 14, 129, 692, 47, 18, v312 or v_u_12, v_u_13)
					if v_u_169.eclipse or not v_u_160.result(p_u_161, v_u_169, v286, p_u_163, v_u_271, v_u_281) then
						v_u_2.Button(v286, "FinishRift", v_u_170, 24, 192, 325, 75, function()
							-- upvalues: (ref) v_u_271
							v_u_271(true)
						end, v_u_11.blue, 22)
						v_u_2.Button(v286, "FinishShop", v_u_167("RIFT SHOP", "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129"), 360, 192, 334, 75, function()
							-- upvalues: (ref) v_u_271
							v_u_271("shop")
						end, v_u_16, 22)
					end
				end
			else
				return
			end
		end
		local v_u_314 = nil
		local v_u_315 = 0
		local function v_u_408() -- name: refresh
			-- upvalues: (copy) v_u_169, (ref) v_u_314, (ref) v_u_246, (copy) v_u_181, (ref) v_u_247, (ref) v_u_224, (ref) v_u_223, (copy) v_u_221, (ref) v_u_10, (copy) v_u_179, (ref) v_u_159, (ref) v_u_11, (ref) v_u_15, (ref) v_u_243, (copy) v_u_240, (copy) v_u_241, (ref) v_u_9, (copy) v_u_242, (ref) v_u_244, (copy) v_u_182, (copy) v_u_261, (copy) v_u_249, (ref) v_u_22, (copy) p_u_161, (ref) v_u_4, (copy) v_u_167, (ref) v_u_189, (ref) v_u_6, (ref) v_u_227, (ref) v_u_245, (copy) v_u_284, (copy) v_u_170, (copy) v_u_253, (ref) v_u_315, (ref) v_u_5, (ref) v_u_3, (ref) v_u_250
			if v_u_169.paused then
				if not v_u_314 then
					v_u_314 = os.clock()
				end
			else
				v_u_314 = nil
			end
			if v_u_246 ~= v_u_169.wave then
				v_u_246 = v_u_169.wave
				for _, v316 in ipairs(v_u_181:GetChildren()) do
					if v316.Name:sub(1, 2) ~= "HP" then
						continue
					end
					v316:Destroy()
				end
				v_u_247 = {}
				v_u_224:wave()
				if v_u_223 ~= (v_u_169.eclipse and 5 or v_u_169.zone + (v_u_169.abyss and 5 or 0)) then
					v_u_221()
				end
				for _, v317 in ipairs(v_u_169.units) do
					if v317.side ~= 2 or not v317.sprite then
						continue
					end
					local v318 = v_u_169.winter and 218 or v_u_10.width(v_u_179, v317.boss)
					local v319 = (v317.boss and 775 or 551 + (v317.slot - 1) * 191) - v318 * 0.5
					local v320 = v_u_224:feet(v317, v318)
					local v321 = v_u_224:acquire(v317, v319, v320, v318)
					local v322 = v318 * (v317.boss and 0.84 or 0.6)
					local v323 = math.round(v322)
					local v324 = v_u_159
					local v325 = v_u_181
					local v326 = "HP" .. v317.slot
					local v327 = v319 + (v318 - v323) * 0.5
					v_u_247[v317] = { v321, (v324(v325, v326, math.round(v327), v320 - 14, v323, 11, v317.elite and v_u_11.gold or v_u_15)) }
					v_u_224:track(v317, v321, v319, v320, v318)
				end
			end
			local v328 = nil
			for v329, v330 in pairs(v_u_247) do
				v330[2](v329.hp / v329.maxHp)
				if v329.hp <= 0 or (not v329.castAt or v328 and v329.castAt >= v328.castAt) then
					continue
				end
				v328 = v329
			end
			local v331 = v_u_169.goal
			if v_u_243 ~= v331 then
				v_u_243 = v331
				v_u_240.Visible = v331 ~= nil
				local v332 = v_u_241
				local v333
				if v331 == nil then
					v333 = false
				else
					v333 = v331.maxHp > 0
				end
				v332.Visible = v333
				if v331 then
					v_u_240.Position = UDim2.fromOffset(v_u_224.goalX - 57, v_u_224.goalY - 57)
					v_u_241.Position = UDim2.fromOffset(v_u_224.goalX - 74, v_u_224.goalY + (v_u_169.chief and 85 or 60))
					v_u_9.apply(v_u_240, v331.slot, "big")
				end
			end
			if v331 and v331.maxHp > 0 then
				v_u_242(v331.hp / v331.maxHp)
			end
			v_u_244 = v_u_169.speed
			v_u_182.ZIndex = v_u_169.done and 85 or 8
			v_u_261()
			if not v_u_169.winter then
				local v334 = v_u_249
				local v335 = v_u_22(p_u_161, v_u_169.chief and v_u_169.chief.name or v_u_4.zones[v_u_169.zone]) .. (v_u_169.challenge and v_u_167("   /   CRACKS ", "   /   \224\184\163\224\184\173\224\184\162\224\184\163\224\185\137\224\184\178\224\184\167 ") .. v_u_169.cracks .. "+" .. v_u_169.plus or "")
				if v334.Text ~= v335 then
					v334.Text = v335
				end
			end
			local v336, v337, v338, v339, v340, v341, v342, v343, v344, v345, v346, v347, v348, v349, v350, v351, v352, v353, v354, v355, v356, v357, v358, v359, v360, v361, v362, v363, v364, v365, v366, v367, v368, v369, v370, v371, v372, v373, v374, v375, v376, v377, v378, v379, v380, v381, v382, v383, v384, v385, v386, v387, v388, v389, v390, v391
			if v_u_169.spirit then
				local v392 = v_u_169.spirit
				local v393 = v_u_189
				local v394 = v392.shown and v_u_169.time < v392.shown and v_u_22(p_u_161, v_u_6.specs[v392.i][2])
				if not v394 then
					local v395 = v_u_22(p_u_161, v_u_6.specs[v392.i][1])
					local v396 = v392.nextAt - v_u_169.time
					local v397 = math.ceil(v396)
					v394 = v395 .. "  " .. math.max(0, v397) .. v_u_167("s", " \224\184\167\224\184\180")
				end
				if v393.Text ~= v394 then
					v393.Text = v394
				end
				p_u_161:HUD()
				if v_u_169.done then
					if not v_u_245 then
						v_u_245 = true
						v336 = v_u_169.reward or {
							["tokens"] = 0,
							["gems"] = 0,
							["eggs"] = 0
						}
						v_u_182:SetAttribute("TrialWon", v_u_169.win == true)
						if v_u_284:IsA("TextButton") then
							v_u_284.Text = v_u_169.winter and v_u_167("STATION", "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181") or v_u_170
						end
						v337 = v_u_249
						v338 = v_u_169.win and v_u_167("VICTORY", "\224\184\138\224\184\153\224\184\176") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")
						if v337.Text ~= v338 then
							v337.Text = v338
						end
						v_u_253.Text = v_u_169.winter and (v_u_169.win and v_u_167("DELIVERED", "\224\184\170\224\185\136\224\184\135\224\184\130\224\184\173\224\184\135\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136") or v_u_167("TRAIN LOST", "\224\184\158\224\184\165\224\184\178\224\184\148\224\184\130\224\184\154\224\184\167\224\184\153")) or (v_u_169.win and v_u_167("CLEARED   /   TOKENS +", "\224\184\156\224\185\136\224\184\178\224\184\153   /   \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141 +") .. v336.tokens .. v_u_167("    GEMS +", "    \224\185\128\224\184\158\224\184\138\224\184\163 +") .. v336.gems .. v_u_167("    EGGS +", "    \224\185\132\224\184\130\224\185\136 +") .. v336.eggs .. (v336.first and v_u_167("   /   FIRST CLEAR!", "   /   \224\184\156\224\185\136\224\184\178\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129!") or "") or v_u_169.cracked and v_u_167("CORE BROKEN", "\224\185\129\224\184\129\224\184\153\224\185\129\224\184\149\224\184\129") or (v_u_169.timedOut and v_u_167("TIME UP", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")))
						return
					end
				elseif os.clock() < v_u_315 then
					v339 = v_u_253
					v340 = v_u_167("WAITING FOR PARTY TO LOAD", "\224\184\163\224\184\173\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\185\130\224\184\171\224\184\165\224\184\148\224\184\160\224\184\178\224\184\158")
					if v339.Text ~= v340 then
						v339.Text = v340
						return
					end
				elseif v_u_169.paused then
					v341 = v_u_5.PauseLimit - (os.clock() - v_u_314)
					v342 = math.ceil(v341)
					v343 = math.max(0, v342)
					v344 = string.format
					v345 = v343 / 60
					v346 = v344("%d:%02d", math.floor(v345), v343 % 60)
					v347 = v_u_253
					v348 = v_u_167("PAUSED   /   RUN ENDS IN ", "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\138\224\184\177\224\185\136\224\184\167\224\184\132\224\184\163\224\184\178\224\184\167   /   \224\184\163\224\184\173\224\184\154\224\184\136\224\184\176\224\184\136\224\184\154\224\185\131\224\184\153\224\184\173\224\184\181\224\184\129 ") .. v346 .. v_u_167("", " \224\184\153\224\184\178\224\184\151\224\184\181")
					if v347.Text ~= v348 then
						v347.Text = v348
						return
					end
				elseif v_u_169.winter then
					if v_u_169.bellUntil then
						v349 = v_u_253
						v350 = v_u_167("BREAK SHIELD   ", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136   ")
						v351 = v_u_3.Number
						v352 = v_u_169.chief.shield
						v353 = v351((math.ceil(v352)))
						v354 = v_u_169.bellUntil - v_u_169.time
						v355 = math.ceil(v354)
						v356 = v350 .. v353 .. "    /    " .. math.max(0, v355) .. v_u_167("s", " \224\184\167\224\184\180")
						if v349.Text ~= v356 then
							v349.Text = v356
						end
					elseif v_u_169.signalEnd and v_u_169.time < v_u_169.signalEnd then
						v357 = v_u_253
						v358 = v_u_169.ringResult == 1 and v_u_167("BELL BROKEN    ATK -15%", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\184\163\224\184\176\224\184\134\224\184\177\224\184\135\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\154\224\184\173\224\184\170 -15%") or v_u_167("IMPACT!", "\224\185\129\224\184\163\224\184\135\224\184\129\224\184\163\224\184\176\224\185\129\224\184\151\224\184\129!")
						if v357.Text ~= v358 then
							v357.Text = v358
						end
					elseif v_u_169.phase == 3 then
						v359 = v_u_253
						v360 = v_u_167("RED SIGNAL   /   ATK +20%", "\224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135   /   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +20%")
						if v359.Text ~= v360 then
							v359.Text = v360
						end
					else
						v361 = v_u_253
						v362 = v_u_169.phase == 1 and v_u_167("SAVE ULT FOR 65%", "\224\185\128\224\184\129\224\185\135\224\184\154\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\185\132\224\184\167\224\185\137\224\184\149\224\184\173\224\184\153 65%") or v_u_167("RED SIGNAL AT 25%", "\224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 25%")
						if v361.Text ~= v362 then
							v361.Text = v362
						end
					end
					v363 = v_u_249
					v364 = v_u_250
					v365 = 100 * v_u_169.chief.hp / v_u_169.chief.maxHp
					v366 = math.ceil(v365)
					v367 = v_u_167("RAGE +", "\224\184\132\224\184\165\224\184\177\224\185\136\224\184\135 +")
					v368 = v_u_169.time / 10
					v369 = math.floor(v368) * 15
					v370 = v364 .. "  /  " .. v366 .. "%    " .. v367 .. math.min(90, v369) .. "%"
					if v363.Text ~= v370 then
						v363.Text = v370
						return
					end
				elseif v_u_169.choice then
					v371 = v_u_253
					if v371.Text ~= "" then
						v371.Text = ""
						return
					end
				elseif v331 then
					v372 = v_u_253
					v373 = v_u_22(p_u_161, v331.name)
					v374 = v331.hp
					v375 = math.ceil(v374)
					v376 = v331.untilAt - v_u_169.time
					v377 = math.ceil(v376)
					v378 = v373 .. "    " .. v375 .. "    /    " .. math.max(0, v377) .. v_u_167("s", " \224\184\167\224\184\180")
					if v372.Text ~= v378 then
						v372.Text = v378
						return
					end
				elseif v_u_169.far then
					v379 = v_u_253
					v380 = v_u_167("SPECIAL   /   SLOT ", "\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169   /   \224\184\138\224\185\136\224\184\173\224\184\135 ")
					v381 = v_u_169.far.v.slot
					v382 = v_u_169.far.at - v_u_169.time
					v383 = v380 .. v381 .. "   " .. math.ceil(v382) .. v_u_167("s", " \224\184\167\224\184\180")
					if v379.Text ~= v383 then
						v379.Text = v383
						return
					end
				elseif v328 then
					v384 = v_u_253
					v385 = v_u_22(p_u_161, v328.name)
					v386 = v_u_22(p_u_161, v328.special)
					v387 = v328.castAt - v_u_169.time
					v388 = v385 .. "   /   " .. v386 .. "   " .. math.ceil(v387) .. v_u_167("s", " \224\184\167\224\184\180")
					if v384.Text ~= v388 then
						v384.Text = v388
						return
					end
				elseif v_u_169.chief and (not v_u_169.eclipse and (v_u_169.zone >= 3 and not v_u_169.seal)) then
					v389 = v_u_253
					v390 = v_u_167("FIRST ULT   /   4\226\128\1477s", "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\185\131\224\184\153\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\151\224\184\181\224\185\136 4\226\128\1477")
					if v389.Text ~= v390 then
						v389.Text = v390
						return
					end
				else
					v391 = v_u_253
					if v391.Text ~= "" then
						v391.Text = ""
					end
				end
				return
			elseif v_u_169.petStats and (v_u_169.petAt and v_u_227) then
				local v398 = v_u_224.spirit.cast
				if v398 then
					v398 = v_u_224.time - v_u_224.spirit.cast < 1.4
				end
				local v399 = v_u_189
				local v400, v401, v402, v403, v404, v405
				if v398 then
					local v406 = p_u_161
					local v407 = v_u_227.abilityName
					v400 = v_u_22(v406, v407)
					if v400 == v407 and v406.gui:GetAttribute("ThaiText") then
						v400 = require(script.Parent.ThaiLocalization).Name(v407) or v407
					end
					if v400 then
						if v399.Text ~= v400 then
							v399.Text = v400
						end
					else
						v401 = p_u_161
						v402 = v_u_227.name
						v403 = v_u_22(v401, v402)
						if v403 == v402 and v401.gui:GetAttribute("ThaiText") then
							v403 = require(script.Parent.ThaiLocalization).Name(v402) or v402
						end
						v404 = v_u_169.petAt - v_u_169.time
						v405 = math.ceil(v404)
						v400 = v403 .. "  " .. math.max(0, v405) .. v_u_167("s", " \224\184\167\224\184\180")
						if v399.Text ~= v400 then
							v399.Text = v400
						end
					end
				else
					v401 = p_u_161
					v402 = v_u_227.name
					v403 = v_u_22(v401, v402)
					if v403 == v402 and v401.gui:GetAttribute("ThaiText") then
						v403 = require(script.Parent.ThaiLocalization).Name(v402) or v402
					end
					v404 = v_u_169.petAt - v_u_169.time
					v405 = math.ceil(v404)
					v400 = v403 .. "  " .. math.max(0, v405) .. v_u_167("s", " \224\184\167\224\184\180")
					if v399.Text ~= v400 then
						v399.Text = v400
					end
				end
				p_u_161:HUD()
				if v_u_169.done then
					if not v_u_245 then
						v_u_245 = true
						v336 = v_u_169.reward or {
							["tokens"] = 0,
							["gems"] = 0,
							["eggs"] = 0
						}
						v_u_182:SetAttribute("TrialWon", v_u_169.win == true)
						if v_u_284:IsA("TextButton") then
							v_u_284.Text = v_u_169.winter and v_u_167("STATION", "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181") or v_u_170
						end
						v337 = v_u_249
						v338 = v_u_169.win and v_u_167("VICTORY", "\224\184\138\224\184\153\224\184\176") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")
						if v337.Text ~= v338 then
							v337.Text = v338
						end
						v_u_253.Text = v_u_169.winter and (v_u_169.win and v_u_167("DELIVERED", "\224\184\170\224\185\136\224\184\135\224\184\130\224\184\173\224\184\135\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136") or v_u_167("TRAIN LOST", "\224\184\158\224\184\165\224\184\178\224\184\148\224\184\130\224\184\154\224\184\167\224\184\153")) or (v_u_169.win and v_u_167("CLEARED   /   TOKENS +", "\224\184\156\224\185\136\224\184\178\224\184\153   /   \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141 +") .. v336.tokens .. v_u_167("    GEMS +", "    \224\185\128\224\184\158\224\184\138\224\184\163 +") .. v336.gems .. v_u_167("    EGGS +", "    \224\185\132\224\184\130\224\185\136 +") .. v336.eggs .. (v336.first and v_u_167("   /   FIRST CLEAR!", "   /   \224\184\156\224\185\136\224\184\178\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129!") or "") or v_u_169.cracked and v_u_167("CORE BROKEN", "\224\185\129\224\184\129\224\184\153\224\185\129\224\184\149\224\184\129") or (v_u_169.timedOut and v_u_167("TIME UP", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")))
						return
					end
				elseif os.clock() < v_u_315 then
					v339 = v_u_253
					v340 = v_u_167("WAITING FOR PARTY TO LOAD", "\224\184\163\224\184\173\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\185\130\224\184\171\224\184\165\224\184\148\224\184\160\224\184\178\224\184\158")
					if v339.Text ~= v340 then
						v339.Text = v340
						return
					end
				elseif v_u_169.paused then
					v341 = v_u_5.PauseLimit - (os.clock() - v_u_314)
					v342 = math.ceil(v341)
					v343 = math.max(0, v342)
					v344 = string.format
					v345 = v343 / 60
					v346 = v344("%d:%02d", math.floor(v345), v343 % 60)
					v347 = v_u_253
					v348 = v_u_167("PAUSED   /   RUN ENDS IN ", "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\138\224\184\177\224\185\136\224\184\167\224\184\132\224\184\163\224\184\178\224\184\167   /   \224\184\163\224\184\173\224\184\154\224\184\136\224\184\176\224\184\136\224\184\154\224\185\131\224\184\153\224\184\173\224\184\181\224\184\129 ") .. v346 .. v_u_167("", " \224\184\153\224\184\178\224\184\151\224\184\181")
					if v347.Text ~= v348 then
						v347.Text = v348
						return
					end
				elseif v_u_169.winter then
					if v_u_169.bellUntil then
						v349 = v_u_253
						v350 = v_u_167("BREAK SHIELD   ", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136   ")
						v351 = v_u_3.Number
						v352 = v_u_169.chief.shield
						v353 = v351((math.ceil(v352)))
						v354 = v_u_169.bellUntil - v_u_169.time
						v355 = math.ceil(v354)
						v356 = v350 .. v353 .. "    /    " .. math.max(0, v355) .. v_u_167("s", " \224\184\167\224\184\180")
						if v349.Text ~= v356 then
							v349.Text = v356
						end
					elseif v_u_169.signalEnd and v_u_169.time < v_u_169.signalEnd then
						v357 = v_u_253
						v358 = v_u_169.ringResult == 1 and v_u_167("BELL BROKEN    ATK -15%", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\184\163\224\184\176\224\184\134\224\184\177\224\184\135\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\154\224\184\173\224\184\170 -15%") or v_u_167("IMPACT!", "\224\185\129\224\184\163\224\184\135\224\184\129\224\184\163\224\184\176\224\185\129\224\184\151\224\184\129!")
						if v357.Text ~= v358 then
							v357.Text = v358
						end
					elseif v_u_169.phase == 3 then
						v359 = v_u_253
						v360 = v_u_167("RED SIGNAL   /   ATK +20%", "\224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135   /   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +20%")
						if v359.Text ~= v360 then
							v359.Text = v360
						end
					else
						v361 = v_u_253
						v362 = v_u_169.phase == 1 and v_u_167("SAVE ULT FOR 65%", "\224\185\128\224\184\129\224\185\135\224\184\154\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\185\132\224\184\167\224\185\137\224\184\149\224\184\173\224\184\153 65%") or v_u_167("RED SIGNAL AT 25%", "\224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 25%")
						if v361.Text ~= v362 then
							v361.Text = v362
						end
					end
					v363 = v_u_249
					v364 = v_u_250
					v365 = 100 * v_u_169.chief.hp / v_u_169.chief.maxHp
					v366 = math.ceil(v365)
					v367 = v_u_167("RAGE +", "\224\184\132\224\184\165\224\184\177\224\185\136\224\184\135 +")
					v368 = v_u_169.time / 10
					v369 = math.floor(v368) * 15
					v370 = v364 .. "  /  " .. v366 .. "%    " .. v367 .. math.min(90, v369) .. "%"
					if v363.Text ~= v370 then
						v363.Text = v370
						return
					end
				elseif v_u_169.choice then
					v371 = v_u_253
					if v371.Text ~= "" then
						v371.Text = ""
						return
					end
				elseif v331 then
					v372 = v_u_253
					v373 = v_u_22(p_u_161, v331.name)
					v374 = v331.hp
					v375 = math.ceil(v374)
					v376 = v331.untilAt - v_u_169.time
					v377 = math.ceil(v376)
					v378 = v373 .. "    " .. v375 .. "    /    " .. math.max(0, v377) .. v_u_167("s", " \224\184\167\224\184\180")
					if v372.Text ~= v378 then
						v372.Text = v378
						return
					end
				elseif v_u_169.far then
					v379 = v_u_253
					v380 = v_u_167("SPECIAL   /   SLOT ", "\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169   /   \224\184\138\224\185\136\224\184\173\224\184\135 ")
					v381 = v_u_169.far.v.slot
					v382 = v_u_169.far.at - v_u_169.time
					v383 = v380 .. v381 .. "   " .. math.ceil(v382) .. v_u_167("s", " \224\184\167\224\184\180")
					if v379.Text ~= v383 then
						v379.Text = v383
						return
					end
				elseif v328 then
					v384 = v_u_253
					v385 = v_u_22(p_u_161, v328.name)
					v386 = v_u_22(p_u_161, v328.special)
					v387 = v328.castAt - v_u_169.time
					v388 = v385 .. "   /   " .. v386 .. "   " .. math.ceil(v387) .. v_u_167("s", " \224\184\167\224\184\180")
					if v384.Text ~= v388 then
						v384.Text = v388
						return
					end
				elseif v_u_169.chief and (not v_u_169.eclipse and (v_u_169.zone >= 3 and not v_u_169.seal)) then
					v389 = v_u_253
					v390 = v_u_167("FIRST ULT   /   4\226\128\1477s", "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\185\131\224\184\153\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\151\224\184\181\224\185\136 4\226\128\1477")
					if v389.Text ~= v390 then
						v389.Text = v390
						return
					end
				else
					v391 = v_u_253
					if v391.Text ~= "" then
						v391.Text = ""
					end
				end
			else
				p_u_161:HUD()
				if v_u_169.done then
					if not v_u_245 then
						v_u_245 = true
						v336 = v_u_169.reward or {
							["tokens"] = 0,
							["gems"] = 0,
							["eggs"] = 0
						}
						v_u_182:SetAttribute("TrialWon", v_u_169.win == true)
						if v_u_284:IsA("TextButton") then
							v_u_284.Text = v_u_169.winter and v_u_167("STATION", "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181") or v_u_170
						end
						v337 = v_u_249
						v338 = v_u_169.win and v_u_167("VICTORY", "\224\184\138\224\184\153\224\184\176") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")
						if v337.Text ~= v338 then
							v337.Text = v338
						end
						v_u_253.Text = v_u_169.winter and (v_u_169.win and v_u_167("DELIVERED", "\224\184\170\224\185\136\224\184\135\224\184\130\224\184\173\224\184\135\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136") or v_u_167("TRAIN LOST", "\224\184\158\224\184\165\224\184\178\224\184\148\224\184\130\224\184\154\224\184\167\224\184\153")) or (v_u_169.win and v_u_167("CLEARED   /   TOKENS +", "\224\184\156\224\185\136\224\184\178\224\184\153   /   \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141 +") .. v336.tokens .. v_u_167("    GEMS +", "    \224\185\128\224\184\158\224\184\138\224\184\163 +") .. v336.gems .. v_u_167("    EGGS +", "    \224\185\132\224\184\130\224\185\136 +") .. v336.eggs .. (v336.first and v_u_167("   /   FIRST CLEAR!", "   /   \224\184\156\224\185\136\224\184\178\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129!") or "") or v_u_169.cracked and v_u_167("CORE BROKEN", "\224\185\129\224\184\129\224\184\153\224\185\129\224\184\149\224\184\129") or (v_u_169.timedOut and v_u_167("TIME UP", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178") or v_u_167("DEFEAT", "\224\184\158\224\185\136\224\184\178\224\184\162\224\185\129\224\184\158\224\185\137")))
						return
					end
				elseif os.clock() < v_u_315 then
					v339 = v_u_253
					v340 = v_u_167("WAITING FOR PARTY TO LOAD", "\224\184\163\224\184\173\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\185\130\224\184\171\224\184\165\224\184\148\224\184\160\224\184\178\224\184\158")
					if v339.Text ~= v340 then
						v339.Text = v340
						return
					end
				elseif v_u_169.paused then
					v341 = v_u_5.PauseLimit - (os.clock() - v_u_314)
					v342 = math.ceil(v341)
					v343 = math.max(0, v342)
					v344 = string.format
					v345 = v343 / 60
					v346 = v344("%d:%02d", math.floor(v345), v343 % 60)
					v347 = v_u_253
					v348 = v_u_167("PAUSED   /   RUN ENDS IN ", "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\138\224\184\177\224\185\136\224\184\167\224\184\132\224\184\163\224\184\178\224\184\167   /   \224\184\163\224\184\173\224\184\154\224\184\136\224\184\176\224\184\136\224\184\154\224\185\131\224\184\153\224\184\173\224\184\181\224\184\129 ") .. v346 .. v_u_167("", " \224\184\153\224\184\178\224\184\151\224\184\181")
					if v347.Text ~= v348 then
						v347.Text = v348
						return
					end
				elseif v_u_169.winter then
					if v_u_169.bellUntil then
						v349 = v_u_253
						v350 = v_u_167("BREAK SHIELD   ", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136   ")
						v351 = v_u_3.Number
						v352 = v_u_169.chief.shield
						v353 = v351((math.ceil(v352)))
						v354 = v_u_169.bellUntil - v_u_169.time
						v355 = math.ceil(v354)
						v356 = v350 .. v353 .. "    /    " .. math.max(0, v355) .. v_u_167("s", " \224\184\167\224\184\180")
						if v349.Text ~= v356 then
							v349.Text = v356
						end
					elseif v_u_169.signalEnd and v_u_169.time < v_u_169.signalEnd then
						v357 = v_u_253
						v358 = v_u_169.ringResult == 1 and v_u_167("BELL BROKEN    ATK -15%", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\184\163\224\184\176\224\184\134\224\184\177\224\184\135\224\184\170\224\184\179\224\185\128\224\184\163\224\185\135\224\184\136   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\154\224\184\173\224\184\170 -15%") or v_u_167("IMPACT!", "\224\185\129\224\184\163\224\184\135\224\184\129\224\184\163\224\184\176\224\185\129\224\184\151\224\184\129!")
						if v357.Text ~= v358 then
							v357.Text = v358
						end
					elseif v_u_169.phase == 3 then
						v359 = v_u_253
						v360 = v_u_167("RED SIGNAL   /   ATK +20%", "\224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135   /   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +20%")
						if v359.Text ~= v360 then
							v359.Text = v360
						end
					else
						v361 = v_u_253
						v362 = v_u_169.phase == 1 and v_u_167("SAVE ULT FOR 65%", "\224\185\128\224\184\129\224\185\135\224\184\154\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\185\132\224\184\167\224\185\137\224\184\149\224\184\173\224\184\153 65%") or v_u_167("RED SIGNAL AT 25%", "\224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 25%")
						if v361.Text ~= v362 then
							v361.Text = v362
						end
					end
					v363 = v_u_249
					v364 = v_u_250
					v365 = 100 * v_u_169.chief.hp / v_u_169.chief.maxHp
					v366 = math.ceil(v365)
					v367 = v_u_167("RAGE +", "\224\184\132\224\184\165\224\184\177\224\185\136\224\184\135 +")
					v368 = v_u_169.time / 10
					v369 = math.floor(v368) * 15
					v370 = v364 .. "  /  " .. v366 .. "%    " .. v367 .. math.min(90, v369) .. "%"
					if v363.Text ~= v370 then
						v363.Text = v370
						return
					end
				elseif v_u_169.choice then
					v371 = v_u_253
					if v371.Text ~= "" then
						v371.Text = ""
						return
					end
				elseif v331 then
					v372 = v_u_253
					v373 = v_u_22(p_u_161, v331.name)
					v374 = v331.hp
					v375 = math.ceil(v374)
					v376 = v331.untilAt - v_u_169.time
					v377 = math.ceil(v376)
					v378 = v373 .. "    " .. v375 .. "    /    " .. math.max(0, v377) .. v_u_167("s", " \224\184\167\224\184\180")
					if v372.Text ~= v378 then
						v372.Text = v378
						return
					end
				elseif v_u_169.far then
					v379 = v_u_253
					v380 = v_u_167("SPECIAL   /   SLOT ", "\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169   /   \224\184\138\224\185\136\224\184\173\224\184\135 ")
					v381 = v_u_169.far.v.slot
					v382 = v_u_169.far.at - v_u_169.time
					v383 = v380 .. v381 .. "   " .. math.ceil(v382) .. v_u_167("s", " \224\184\167\224\184\180")
					if v379.Text ~= v383 then
						v379.Text = v383
						return
					end
				elseif v328 then
					v384 = v_u_253
					v385 = v_u_22(p_u_161, v328.name)
					v386 = v_u_22(p_u_161, v328.special)
					v387 = v328.castAt - v_u_169.time
					v388 = v385 .. "   /   " .. v386 .. "   " .. math.ceil(v387) .. v_u_167("s", " \224\184\167\224\184\180")
					if v384.Text ~= v388 then
						v384.Text = v388
						return
					end
				elseif v_u_169.chief and (not v_u_169.eclipse and (v_u_169.zone >= 3 and not v_u_169.seal)) then
					v389 = v_u_253
					v390 = v_u_167("FIRST ULT   /   4\226\128\1477s", "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\185\131\224\184\153\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\151\224\184\181\224\185\136 4\226\128\1477")
					if v389.Text ~= v390 then
						v389.Text = v390
						return
					end
				else
					v391 = v_u_253
					if v391.Text ~= "" then
						v391.Text = ""
					end
				end
			end
		end
		v_u_408()
		v_u_224:draw(0, v_u_244, 0)
		local v_u_409 = 0
		local v_u_410 = 0
		local v_u_411 = 0
		local v_u_412 = true
		local v_u_413 = 0
		local v_u_414 = v_u_3.Frame(v_u_179, "Warmup", 0, 0, 1032, 252, v_u_14)
		v_u_414.ZIndex = v_u_179.ZIndex + 21
		v_u_414.BackgroundTransparency = 0.17
		local v415 = v_u_167("PREPARING TEAM", "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\128\224\184\149\224\184\163\224\184\181\224\184\162\224\184\161\224\184\151\224\184\181\224\184\161")
		local v416 = v_u_17
		local v_u_417 = v_u_2.Text(v_u_414, "Preparing", v415, 20, 85, 992, 72, 23, v416 or v_u_12, v_u_13)
		v_u_417.ZIndex = v_u_414.ZIndex + 1
		local v_u_418 = 0
		v_u_263 = v_u_168.OnClientEvent:Connect(function(p419)
			-- upvalues: (copy) v_u_171, (copy) v_u_182, (copy) p_u_161, (copy) v_u_167, (copy) v_u_283, (ref) v_u_418, (ref) v_u_315, (copy) v_u_169, (ref) v_u_5, (ref) v_u_224, (ref) v_u_409, (ref) v_u_246, (copy) v_u_408
			if p419.id == v_u_171 and v_u_182.Parent then
				if p419.expired then
					p_u_161:Toast(v_u_167("RUN EXPIRED", "\224\184\171\224\184\161\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137"), true)
					v_u_283()
					return
				elseif p419.hold then
					v_u_418 = 0
					v_u_315 = p419.hold == "party" and os.clock() + 6 or 0
				else
					v_u_315 = 0
					local v420 = v_u_169.choice
					v_u_5.read(v_u_169, p419, v_u_224)
					v_u_409 = 0
					v_u_418 = 0
					if v_u_246 ~= v_u_169.wave or (v_u_169.done or (v_u_169.paused or v420 ~= v_u_169.choice)) then
						v_u_408()
					end
				end
			else
				return
			end
		end)
		v_u_264 = game:GetService("RunService").Heartbeat:Connect(function(p421)
			-- upvalues: (copy) p_u_161, (copy) v_u_169, (copy) v_u_175, (ref) v_u_265, (copy) v_u_262, (copy) v_u_174, (ref) v_u_263, (ref) v_u_264, (copy) v_u_222, (ref) v_u_224, (copy) v_u_182, (ref) v_u_245, (ref) v_u_411, (ref) v_u_229, (copy) v_u_253, (copy) v_u_249, (copy) v_u_313, (ref) v_u_412, (ref) v_u_413, (copy) v_u_177, (copy) v_u_178, (ref) v_u_244, (copy) v_u_417, (copy) v_u_167, (copy) v_u_414, (ref) v_u_409, (ref) v_u_410, (ref) v_u_418, (copy) v_u_283, (ref) v_u_246, (copy) v_u_408
			if p_u_161.riftBattle == v_u_169 and v_u_175.Parent then
				local v422 = math.min(p421, 0.25)
				if v_u_245 then
					v_u_411 = v_u_411 + v422
					if v_u_411 < 0.8 then
						v_u_224:draw(v422, 1, 0)
						if v_u_229 then
							v_u_229()
							return
						end
					elseif not v_u_182:FindFirstChild("RiftResult") then
						v_u_253.Visible = false
						v_u_249.Visible = false
						v_u_313()
					end
					return
				else
					if v_u_412 then
						v_u_413 = v_u_413 + v422
						local v423, v424 = v_u_224.party:ready()
						if v423 and not (v_u_177.IsLoaded and v_u_178.IsLoaded) then
							v423 = false
							v424 = "scene"
						end
						if v423 then
							for _, v425 in pairs(v_u_224.actors) do
								if v425.im.IsLoaded then
									continue
								end
								v423 = false
								v424 = "enemies"
							end
						end
						if not v423 and (v_u_413 < 10 and (v424 == "body" or (v424 == "scene" or (v424 == "enemies" or v_u_413 < 2.5)))) then
							if v424 == "body" or v424 == "actions" then
								v_u_224.party:draw(0, v_u_244, v_u_169.time)
							end
							if v_u_413 > 2.5 then
								local v426 = v_u_417
								local v427 = v_u_167("LOADING ART   /   STARTS IN ", "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\130\224\184\171\224\184\165\224\184\148\224\184\160\224\184\178\224\184\158   /   \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\131\224\184\153 ")
								local v428 = 10 - v_u_413
								local v429 = v427 .. math.ceil(v428) .. v_u_167("s", " \224\184\167\224\184\180")
								if v426.Text ~= v429 then
									v426.Text = v429
								end
							end
							return
						end
						v_u_412 = false
						v_u_414:Destroy()
						v_u_224:arm()
						v_u_174("ready")
						v_u_182:SetAttribute("TeamReady", v423)
						local v430 = v_u_182
						local v431 = v_u_413 * 1000
						v430:SetAttribute("WaitMs", (math.round(v431)))
						if v423 then
							v422 = 0
						else
							v_u_182:SetAttribute("PendingFX", v424)
							v422 = 0
						end
					end
					local v432 = v_u_409 + v422 * v_u_244
					v_u_409 = math.min(0.35, v432)
					v_u_410 = v_u_410 + v422
					if v_u_169.partySize and game.Players.LocalPlayer:GetAttribute("AfkPartyWait") then
						v_u_418 = 0
					elseif not v_u_169.paused then
						v_u_418 = v_u_418 + v422
					end
					if v_u_169.paused or v_u_418 <= 30 then
						if v_u_410 >= 0.12 or (v_u_169.done or v_u_246 ~= v_u_169.wave) then
							v_u_410 = 0
							v_u_408()
						end
						v_u_224:draw(v422, v_u_244, v_u_409)
						if v_u_229 then
							v_u_229()
						end
					else
						v_u_174("exit")
						p_u_161:Toast(v_u_167("LOST CONTACT WITH RIFT", "\224\184\129\224\184\178\224\184\163\224\185\128\224\184\138\224\184\183\224\185\136\224\184\173\224\184\161\224\184\149\224\185\136\224\184\173\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129\224\184\130\224\184\177\224\184\148\224\184\130\224\185\137\224\184\173\224\184\135"), true)
						v_u_283()
					end
				end
			elseif not v_u_265 then
				v_u_265 = true
				v_u_262()
				if not v_u_169.done then
					v_u_174("exit")
				end
				if v_u_263 then
					v_u_263:Disconnect()
				end
				if v_u_264 then
					v_u_264:Disconnect()
				end
				v_u_222:Disconnect()
				p_u_161.riftBattle = nil
				p_u_161.riftControl = nil
				p_u_161.riftExit = nil
				p_u_161.dismissDungeon = nil
				v_u_224:close()
				v_u_175:Destroy()
				v_u_182:Destroy()
				p_u_161:HUD()
			end
		end)
	else
		p_u_161:Toast("RIFT OFFLINE", true)
	end
end
local function v_u_466(p_u_434, p435, p436, p437, p438, p439) -- name: choiceStrip
	-- upvalues: (copy) v_u_3, (copy) v_u_14, (copy) v_u_11, (copy) v_u_2, (copy) v_u_12, (copy) v_u_13, (copy) v_u_1
	local function v442(p440, p441)
		-- upvalues: (copy) p_u_434
		if p_u_434.gui:GetAttribute("ThaiText") then
			p440 = p441 or p440
		end
		return p440
	end
	local v443 = p436 == 1 and 2 or 4
	local v444 = p_u_434.p.rift
	local v445
	if v444 then
		v445 = v444.clears[p436]
	else
		v445 = v444
	end
	local v446 = p436 == 1 and v442("EPIC", "\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129") or v442("MYTHIC", "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129")
	local v447 = v445 and ((v444.tickets[v443] or 0) > 0 and v442("PICK 1 IN SHOP", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129 1 \224\184\138\224\184\180\224\185\137\224\184\153\224\185\131\224\184\153\224\184\163\224\185\137\224\184\178\224\184\153") or v442("CLAIMED", "\224\184\163\224\184\177\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")) or v442("FIRST CLEAR \226\128\162 PICK 1 IN SHOP", "\224\184\156\224\185\136\224\184\178\224\184\153\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129 1 \224\184\138\224\184\180\224\185\137\224\184\153\224\185\131\224\184\153\224\184\163\224\185\137\224\184\178\224\184\153")
	local v448 = v_u_3.Frame(p435, "ChoiceReward", p437, p438, p439, 110, v_u_14)
	local v449 = v446 .. "  /  " .. v447
	local v450 = p439 - 10
	local v451 = v_u_11.gold
	v_u_2.Text(v448, "ChoiceLabel", v449, 5, 2, v450, 38, 16, v451 or v_u_12, v_u_13)
	local v452 = {}
	for _, v453 in ipairs(v_u_1.UD1Gear) do
		local v454 = v_u_1.GearById[v453]
		if v454.r ~= v443 then
			continue
		end
		table.insert(v452, v454)
	end
	local v455 = (p439 - 16) / #v452
	local v456 = math.floor(v455)
	local v457 = math.min(75, v456)
	local v458 = v457 - 5
	local v459 = math.min(58, v458)
	for v460, v461 in ipairs(v452) do
		local v462 = v_u_3.GearArt
		local v463 = (p439 - #v452 * v457) / 2 + (v460 - 1) * v457 + (v457 - v459) / 2
		local v464 = math.floor(v463)
		local v465 = 72 - v459 / 2
		v462(v448, v461, v464, math.floor(v465), v459)
	end
end
local function v_u_510(p_u_467, p_u_468) -- name: dungeonLoot
	-- upvalues: (copy) v_u_19, (copy) v_u_2, (copy) v_u_1, (copy) v_u_510, (copy) v_u_3, (copy) v_u_14, (copy) v_u_9, (copy) v_u_17, (copy) v_u_12, (copy) v_u_13, (copy) v_u_22, (copy) v_u_4, (copy) v_u_11
	local function v471(p469, p470)
		-- upvalues: (copy) p_u_467
		if p_u_467.gui:GetAttribute("ThaiText") then
			p469 = p470 or p469
		end
		return p469
	end
	local v472 = (p_u_468 == 1 and v471("NIGHTMARE", "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140") or v471("ABYSS", "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181")) .. v471(" / LOOT", " / \224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165")
	local function v473()
		-- upvalues: (ref) v_u_19, (copy) p_u_467, (copy) p_u_468
		v_u_19.Open(p_u_467, p_u_468)
	end
	local v474 = v_u_2.Page(p_u_467, v472, 1080, 592, v473)
	p_u_467.modalPage = "ud1_rift"
	p_u_467.ud1TrialPage = v474
	v_u_1.WatchGemPreview(p_u_467, function()
		-- upvalues: (ref) v_u_510, (copy) p_u_467, (copy) p_u_468
		v_u_510(p_u_467, p_u_468)
	end)
	local v475 = v_u_1.BattleGems(p_u_467.p, v_u_1.RiftGems(p_u_468))
	for v476 = 1, 4 do
		local v477 = (v476 - 1) * 5 + 1
		local v478 = v476 * 5
		local v479 = v_u_3.Frame(v474, "Zone" .. v476, 24, (v476 - 1) * 74 + 96, 1032, 67, v_u_14)
		v_u_9.draw(v479, "Boss", v476 + (p_u_468 == 2 and 5 or 0), 6, 0, 66, "big")
		local v480 = v471("F", "\224\184\138\224\184\177\224\185\137\224\184\153 ") .. v477 .. "\226\128\147" .. v478
		local v481 = v_u_17
		v_u_2.Text(v479, "Floor", v480, 73, 4, 138, 57, 18, v481 or v_u_12, v_u_13)
		local v482 = v_u_22(p_u_467, v_u_4.boss[v476])
		local v483 = v_u_12
		v_u_2.Text(v479, "BossName", v482, 211, 3, 323, 58, 18, v483 or v_u_12, v_u_13)
		local v484 = 0
		for v485 = v477, v478 do
			v484 = v484 + v_u_1.BattleGems(p_u_467.p, v_u_1.RiftGems(p_u_468, v485))
		end
		v475 = v475 + v484
		v_u_3.Gem(v479, false, 610, 13, 42)
		local v486 = v_u_3.Integer(v484)
		local v487 = v_u_17
		v_u_2.Text(v479, "Gems", v486, 662, 4, 127, 58, 19, v487 or v_u_12, v_u_13)
		v_u_3.Icon(v479, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 830, 13, 42)
		local v488 = "+" .. 4 * v_u_1.WaveOre.regular + v_u_1.WaveOre.boss
		local v489 = v_u_12
		v_u_2.Text(v479, "Ore", v488, 880, 4, 121, 58, 19, v489 or v_u_12, v_u_13)
	end
	local v490 = v471("20 FLOORS + CLEAR    ", "\224\184\163\224\184\167\224\184\161 20 \224\184\138\224\184\177\224\185\137\224\184\153\224\185\129\224\184\165\224\184\176\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\184\136\224\184\154\224\184\148\224\185\136\224\184\178\224\184\153    ") .. v_u_3.Integer(v475) .. v471(" GEMS  ", " \224\185\128\224\184\158\224\184\138\224\184\163  ") .. "(" .. v_u_1.GemBonusLabel(p_u_467.p) .. ")"
	local v491 = v_u_11.cyan
	v_u_2.Text(v474, "LootHeading", v490, 25, 49, 1030, 40, 21, v491 or v_u_12, v_u_13)
	local v492 = v_u_3.Frame(v474, "ClearBonus", 24, 396, 1032, 69, v_u_14)
	local v493 = v_u_1.DungeonTiers[2]
	local v494 = v471("F20 BONUS", "\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170\224\184\138\224\184\177\224\185\137\224\184\153 20")
	local v495 = v_u_11.gold
	v_u_2.Text(v492, "Title", v494, 7, 4, 177, 60, 19, v495 or v_u_12, v_u_13)
	v_u_3.Gem(v492, false, 204, 12, 43)
	local v496 = v_u_3.Integer(v_u_1.BattleGems(p_u_467.p, v_u_1.RiftGems(p_u_468)))
	local v497 = v_u_17
	v_u_2.Text(v492, "Gems", v496, 249, 4, 117, 60, 18, v497 or v_u_12, v_u_13)
	v_u_3.Icon(v492, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.ore, 378, 12, 43)
	local v498 = "+" .. v493.ore
	local v499 = v_u_12
	v_u_2.Text(v492, "Ore", v498, 423, 4, 82, 60, 18, v499 or v_u_12, v_u_13)
	v_u_3.Icon(v492, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 522, 12, 43)
	local v500 = "+" .. v493.crest
	local v501 = v_u_12
	v_u_2.Text(v492, "Crests", v500, 570, 4, 79, 60, 18, v501 or v_u_12, v_u_13)
	v_u_9.draw(v492, "RiftToken", 19, 668, 11, 44, "big")
	local v502 = "+" .. v_u_4.drops[p_u_468]
	local v503 = v_u_11.gold
	v_u_2.Text(v492, "Tokens", v502, 715, 4, 60, 60, 19, v503 or v_u_12, v_u_13)
	v_u_9.draw(v492, "RiftEgg", 28, 784, 10, 46)
	local v504 = p_u_467.p.rift.egg and v471("CLAIMED", "\224\184\163\224\184\177\224\184\154\224\184\167\224\184\177\224\184\153\224\184\153\224\184\181\224\185\137\224\185\129\224\184\165\224\185\137\224\184\167") or v471("1 / DAY", "1 \224\184\149\224\185\136\224\184\173\224\184\167\224\184\177\224\184\153")
	local v505 = v_u_12
	v_u_2.Text(v492, "Egg", v504, 836, 4, 181, 60, 18, v505 or v_u_12, v_u_13)
	local v506 = v471("1 FREE EGG PER DAY ACROSS BOTH TIERS \226\128\162 RESETS 07:00 TH", "\224\185\132\224\184\130\224\185\136\224\184\159\224\184\163\224\184\181\224\184\167\224\184\177\224\184\153\224\184\165\224\184\176 1 \224\184\159\224\184\173\224\184\135\224\184\163\224\185\136\224\184\167\224\184\161\224\184\129\224\184\177\224\184\153\224\184\151\224\184\177\224\185\137\224\184\135\224\184\170\224\184\173\224\184\135\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154 \226\128\162 \224\184\163\224\184\181\224\185\128\224\184\139\224\185\135\224\184\149 07:00 \224\184\153. \224\185\132\224\184\151\224\184\162")
	local v507 = v_u_17
	v_u_2.Text(v474, "EggOnce", v506, 24, 475, 1032, 39, 18, v507 or v_u_12, v_u_13)
	local v508 = v471("EVERY CLEAR  +", "\224\184\151\224\184\184\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136\224\184\156\224\185\136\224\184\178\224\184\153  +") .. v_u_4.drops[p_u_468] .. v471(" TOKENS  /  EXCHANGE FOR GEAR IN THE RIFT SHOP", " \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141  /  \224\185\129\224\184\165\224\184\129\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\184\151\224\184\181\224\185\136\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
	local v509 = v_u_11.gold
	v_u_2.Text(v474, "Source", v508, 24, 520, 1032, 39, 18, v509 or v_u_12, v_u_13)
end
local function v_u_564(p_u_511, p_u_512) -- name: partyBrowser
	-- upvalues: (copy) v_u_2, (copy) v_u_17, (copy) v_u_12, (copy) v_u_13, (copy) v_u_18, (copy) v_u_11, (copy) v_u_3, (copy) v_u_14, (copy) v_u_4, (copy) v_u_564, (copy) v_u_1
	local function v515(p513, p514)
		-- upvalues: (copy) p_u_511
		if p_u_511.gui:GetAttribute("ThaiText") then
			p513 = p514 or p513
		end
		return p513
	end
	if p_u_511.riftBattle then
		return
	elseif p_u_511.raid and p_u_511.raid.party then
		p_u_511:RaidParty()
	else
		local v_u_516 = p_u_512 + 2
		local v517 = p_u_512 == 1 and v515("NIGHTMARE", "\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140") or v515("ABYSS", "\224\184\173\224\185\128\224\184\167\224\184\136\224\184\181")
		local v_u_518 = v_u_2.Page(p_u_511, v517 .. v515(" PARTY", " \226\128\162 \224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137"), 980, 572, function()
			-- upvalues: (copy) p_u_511, (copy) v_u_516
			p_u_511:DungeonMenu(v_u_516)
		end)
		p_u_511.modalPage = "trial_rooms"
		p_u_511.trialRooms = v_u_518
		local v519 = {}
		for _, v520 in ipairs(p_u_511.raid and (p_u_511.raid.dungeons or {}) or {}) do
			if v520.diff ~= v_u_516 then
				continue
			end
			v519[#v519 + 1] = v520
		end
		local v521 = v515("2\226\128\1474 PLAYERS   /   4 HUNTERS", "\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153 2\226\128\1474 \224\184\132\224\184\153   /   \224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140\224\184\163\224\184\167\224\184\161 4 \224\184\149\224\184\177\224\184\167")
		local v522 = v_u_17
		v_u_2.Text(v_u_518, "Range", v521, 20, 49, 561, 44, 22, v522 or v_u_12, v_u_13)
		local v523 = v_u_18.challenge
		local v524 = v_u_18.reserve
		local v525 = (v523 and v515("CORE TRIAL", "\224\184\151\224\185\137\224\184\178\224\184\151\224\184\178\224\184\162\224\185\129\224\184\129\224\184\153") or v515("STANDARD", "\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153")) .. "  /  " .. (v524 and v515("HOLD ULT", "\224\184\136\224\184\173\224\184\135\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180") or v515("AUTO ULT", "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180"))
		local v526 = v_u_12
		v_u_2.Text(v_u_518, "PartyMode", v525, 20, 93, 561, 40, 19, v526 or v_u_12, v_u_13)
		local function v_u_527() -- name: joined
			-- upvalues: (copy) p_u_511
			if not p_u_511.riftBattle and (p_u_511.raid and p_u_511.raid.party) then
				p_u_511:RaidParty()
			end
		end
		v_u_2.Button(v_u_518, "DungeonCreate", v515("CREATE PARTY", "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137"), 590, 52, 367, 78, function()
			-- upvalues: (copy) p_u_511, (copy) v_u_518, (copy) v_u_516, (ref) v_u_18, (copy) v_u_527
			local v528 = p_u_511.modalPage == "trial_rooms" and (p_u_511.trialRooms == v_u_518 and v_u_518.Parent)
			if v528 then
				v528 = v_u_518:IsDescendantOf(p_u_511.gui)
			end
			if v528 and not p_u_511.busy then
				p_u_511:Request("RaidCreate", {
					["mode"] = "dungeon",
					["diff"] = nil,
					["challenge"] = nil,
					["reserve"] = nil,
					["diff"] = v_u_516,
					["challenge"] = v_u_18.challenge,
					["reserve"] = v_u_18.reserve
				}, v_u_527)
			end
		end, v_u_11.green, 23)
		local v529 = v_u_3.Frame(v_u_518, "Scale", 23, 145, 934, 78, v_u_14)
		for v530 = 2, 4 do
			local v531 = v_u_4.partyScale[v530]
			local v532 = (v530 - 2) * 310
			local v533 = "Count" .. v530
			local v534 = v530 .. v515(" PLAYERS", " \224\184\132\224\184\153")
			local v535 = v_u_11.gold
			v_u_2.Text(v529, v533, v534, v532, 2, 309, 35, 17, v535 or v_u_12, v_u_13)
			local v536 = "Buff" .. v530
			local v537 = v515("HP +", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 +") .. v531.hp - 100 .. v515("%   ATK +", "%   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +") .. v531.atk - 100 .. "%"
			local v538 = v_u_17
			v_u_2.Text(v529, v536, v537, v532, 37, 309, 35, 16, v538 or v_u_12, v_u_13)
		end
		local v539 = v515("ENEMY STATS SCALE WITH PARTY SIZE   /   PERSONAL REWARDS", "\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\185\128\224\184\129\224\185\136\224\184\135\224\184\130\224\184\182\224\185\137\224\184\153\224\184\149\224\184\178\224\184\161\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\156\224\184\185\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153 \226\128\162 \224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\132\224\184\153\224\185\132\224\184\148\224\185\137\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\130\224\184\173\224\184\135\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135")
		local v540 = v_u_12
		v_u_2.Text(v_u_518, "PartyHint", v539, 20, 224, 940, 44, 17, v540 or v_u_12, v_u_13)
		local v541 = v515("OPEN PARTIES   ", "\224\184\171\224\185\137\224\184\173\224\184\135\224\184\151\224\184\181\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\162\224\184\185\224\185\136   ") .. #v519
		local v542 = v_u_11.gold
		v_u_2.Text(v_u_518, "Count", v541, 22, 271, 515, 53, 21, v542 or v_u_12, v_u_13)
		v_u_2.Button(v_u_518, "DungeonRefresh", v515("REFRESH", "\224\184\163\224\184\181\224\185\128\224\184\159\224\184\163\224\184\138"), 684, 269, 272, 54, function()
			-- upvalues: (copy) p_u_511, (copy) v_u_518, (ref) v_u_564, (copy) p_u_512
			local v543 = p_u_511.modalPage == "trial_rooms" and (p_u_511.trialRooms == v_u_518 and v_u_518.Parent)
			if v543 then
				v543 = v_u_518:IsDescendantOf(p_u_511.gui)
			end
			if v543 and not p_u_511.busy then
				p_u_511:Request("RaidBrowse", {}, function()
					-- upvalues: (ref) p_u_511, (ref) v_u_518, (ref) v_u_564, (ref) p_u_512
					local v544 = p_u_511.modalPage == "trial_rooms" and (p_u_511.trialRooms == v_u_518 and v_u_518.Parent)
					if v544 then
						v544 = v_u_518:IsDescendantOf(p_u_511.gui)
					end
					if v544 then
						v_u_564(p_u_511, p_u_512)
					end
				end)
			end
		end, v_u_11.line, 19)
		local v545 = v_u_3.Scroll
		local v546 = #v519 * 98
		local v547 = v545(v_u_518, 24, 332, 933, 219, (math.max(219, v546)))
		if #v519 == 0 then
			v_u_3.Icon(v547, v_u_1.Assets.Icons, 0, 411, 18, 91)
			local v548 = v515("NO OPEN PARTIES", "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\184\151\224\184\181\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\162\224\184\185\224\185\136")
			local v549 = v_u_12
			v_u_2.Text(v547, "Empty", v548, 8, 113, 898, 49, 23, v549 or v_u_12, v_u_13)
			local v550 = v515("CREATE A PARTY TO INVITE FRIENDS", "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\129\224\184\165\224\185\137\224\184\167\224\184\138\224\184\167\224\184\153\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\185\128\224\184\130\224\185\137\224\184\178\224\184\171\224\185\137\224\184\173\224\184\135\224\185\132\224\184\148\224\185\137\224\185\128\224\184\165\224\184\162")
			local v551 = v_u_17
			v_u_2.Text(v547, "Invite", v550, 8, 160, 898, 43, 17, v551 or v_u_12, v_u_13)
		end
		for v552, v_u_553 in ipairs(v519) do
			local v554 = v_u_2.Panel(v547, "Room" .. v_u_553.id, 4, 1 + (v552 - 1) * 98, 909, 92, v_u_11.line)
			local v555 = v_u_553.name
			local v556 = v_u_11.gold
			v_u_2.Text(v554, "Host", v555, 6, 4, 507, 43, 20, v556 or v_u_12, v_u_13)
			local v557 = v_u_553.core
			local v558 = v_u_553.reserve
			local v559 = (v557 and v515("CORE TRIAL", "\224\184\151\224\185\137\224\184\178\224\184\151\224\184\178\224\184\162\224\185\129\224\184\129\224\184\153") or v515("STANDARD", "\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153")) .. "  /  " .. (v558 and v515("HOLD ULT", "\224\184\136\224\184\173\224\184\135\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180") or v515("AUTO ULT", "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180"))
			local v560 = v_u_12
			v_u_2.Text(v554, "Settings", v559, 6, 47, 507, 36, 16, v560 or v_u_12, v_u_13)
			local v561 = v_u_553.count .. " / 4"
			local v562 = v_u_17
			v_u_2.Text(v554, "Size", v561, 516, 4, 138, 80, 23, v562 or v_u_12, v_u_13)
			v_u_2.Button(v554, "Join", v515("JOIN", "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\163\224\185\136\224\184\167\224\184\161"), 664, 10, 229, 68, function()
				-- upvalues: (copy) p_u_511, (copy) v_u_518, (copy) v_u_553, (copy) v_u_527
				local v563 = p_u_511.modalPage == "trial_rooms" and (p_u_511.trialRooms == v_u_518 and v_u_518.Parent)
				if v563 then
					v563 = v_u_518:IsDescendantOf(p_u_511.gui)
				end
				if v563 and not p_u_511.busy then
					p_u_511:Request("RaidJoin", {
						["room"] = v_u_553.id
					}, v_u_527)
				end
			end, v_u_11.green, 21)
		end
	end
end
local function v_u_621(p_u_565, p_u_566, p_u_567) -- name: draw
	-- upvalues: (copy) v_u_18, (copy) v_u_8, (copy) v_u_9, (copy) v_u_10, (copy) v_u_3, (copy) v_u_14, (copy) v_u_22, (copy) v_u_4, (copy) v_u_17, (copy) v_u_2, (copy) v_u_12, (copy) v_u_13, (copy) v_u_11, (copy) v_u_1, (copy) v_u_510, (copy) v_u_70, (copy) v_u_20, (copy) v_u_7, (copy) v_u_19, (copy) v_u_16, (copy) v_u_466, (copy) v_u_160, (copy) v_u_564, (copy) v_u_433
	v_u_18.level = p_u_567
	local v568 = p_u_565.p.rift or v_u_8.new()
	local function v_u_571(p569, p570)
		-- upvalues: (copy) p_u_565
		if p_u_565.gui:GetAttribute("ThaiText") then
			p569 = p570 or p569
		end
		return p569
	end
	local v_u_572 = p_u_567 == 3
	local v573 = v_u_572 and 1032 or 892
	if not (v_u_572 or require(script.Parent.ImageStream).Economy()) then
		v_u_9.prime(p_u_567 == 2 and 6 or 1)
	end
	v_u_10.warm(p_u_567, p_u_565.p)
	local v574
	if v_u_572 then
		local v575 = v_u_3.Frame(p_u_566, "TrialSummary", 24, 55, 790, 53, v_u_14)
		local v576 = v_u_22(p_u_565, v_u_4.boss[5]) .. v_u_571("   /   3 SEALS   /   150s", "   /   3 \224\184\156\224\184\153\224\184\182\224\184\129   /   150 \224\184\167\224\184\180")
		local v577 = v_u_17
		v_u_2.Text(v575, "Desc", v576, 8, 0, 774, 53, 20, v577 or v_u_12, v_u_13)
		v574 = v_u_9.draw(p_u_566, "Stage", 5, 24, 116, 1032, "stages")
		v574.Size = UDim2.fromOffset(1032, 223)
		v574.ScaleType = Enum.ScaleType.Stretch
		v574.ImageColor3 = Color3.fromRGB(164, 175, 197)
		v_u_9.draw(v574, "Veyra", 5, 22, 3, 216, "big")
		for v578, v579 in ipairs(v_u_4.orders[v_u_18.order]) do
			local v580 = 308 + (v578 - 1) * 233
			v_u_9.draw(v574, "Seal" .. v578, 15 + v579, v580 + 15, 5, 152, "big")
			local v581 = v_u_3.Frame(v574, "SealName" .. v578, v580, 164, 182, 45, v_u_14)
			local v582 = v578 .. ". " .. v_u_22(p_u_565, v_u_4.seals[v579])
			local v583 = v578 == 3 and v_u_11.gold or v_u_12
			v_u_2.Text(v581, "Seal", v582, 2, 0, 178, 45, 17, v583 or v_u_12, v_u_13)
		end
	else
		local v584 = p_u_567 == 1 and "90K" or "125K"
		local v585 = v_u_571("20F / REC. ", "20 \224\184\138\224\184\177\224\185\137\224\184\153 / \224\184\158\224\184\165\224\184\177\224\184\135 ") .. v584 .. " / " .. v_u_3.Integer(v_u_1.DungeonGemTotal(p_u_565.p, p_u_567 + 2)) .. v_u_571(" GEMS ", " \224\185\128\224\184\158\224\184\138\224\184\163 ") .. "(" .. v_u_1.GemBonusLabel(p_u_565.p) .. ")"
		local v586 = v_u_12
		v_u_2.Text(p_u_566, "Desc", v585, 24, 110, 464, 47, 18, v586 or v_u_12, v_u_13)
		v_u_2.Button(p_u_566, "DungeonLoot", v_u_571("VIEW LOOT", "\224\184\148\224\184\185\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165"), 496, 110, 186, 47, function()
			-- upvalues: (ref) v_u_510, (copy) p_u_565, (copy) p_u_567
			v_u_510(p_u_565, p_u_567)
		end, v_u_11.blue, 18)
		local v587 = require(script.Parent.BossDropPreview)
		v574 = v587.Dungeon(p_u_565, p_u_566, p_u_567 + 2)
		v587.FloorClear(p_u_565, p_u_566, p_u_567 + 2)
	end
	local v588 = v_u_2.Button(p_u_566, "TrialShop", v_u_571("RIFT SHOP", "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129"), v_u_572 and 826 or 692, v_u_572 and 55 or 110, v_u_572 and 230 or 224, v_u_572 and 53 or 47, function()
		-- upvalues: (ref) v_u_70, (copy) p_u_565
		v_u_70(p_u_565, 1)
	end, v_u_11.green, 18)
	v_u_20.Bind(p_u_565, p_u_566:FindFirstChild("TrialShop") or v588, "riftShop", 18, -9, 8)
	v_u_10.preview(p_u_565, p_u_566, v574, p_u_567)
	local v589 = v_u_3.Frame(p_u_566, "Options", 24, v_u_572 and 346 or 446, v573, 73, v_u_14)
	local v590 = p_u_565.p.pets[p_u_565.p.petId]
	local v591 = v_u_1.PetDef(v590)
	if v591 then
		local v592
		if v591.r == 6 then
			v592 = v_u_3.PetTile(v589, 9, 1, 70, v591.r) or v589
		else
			v592 = v589
		end
		local v593 = v_u_3.Icon(v592, v_u_1.Assets.Pets, 12, v592 == v589 and 9 or 0, v592 == v589 and 1 or 0, v592 == v589 and 70 or v592.Size.X.Offset)
		v_u_3.PetForms.Apply(v593, v591, v590.shiny)
		v_u_7.pet(v593, p_u_565.p.winter26, v591.id, v591.beast, v590.shiny)
	else
		v_u_9.draw(v589, "Pet", 28, 9, 1, 70)
	end
	local v594 = v591 and v_u_22(p_u_565, v591.name) or v_u_571("NO PET", "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140")
	local v595 = v_u_12
	v_u_2.Text(v589, "PetName", v594, 82, 3, 217, 34, 17, v595 or v_u_12, v_u_13)
	local v596 = v591 and v_u_22(p_u_565, v591.abilityName) or v_u_571("RIFT EGGS", "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129")
	local v597 = v_u_11.cyan
	v_u_2.Text(v589, "Move", v596, 82, 37, 217, 29, 15, v597 or v_u_12, v_u_13)
	v_u_2.Button(v589, "CyclePet", v_u_571("PETS", "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135"), 307, 7, v_u_572 and 230 or 155, 59, function()
		-- upvalues: (copy) p_u_565
		p_u_565:Pets("bag")
	end, v_u_11.blue, 18)
	if p_u_565.riftBattle and not v_u_572 then
		v_u_2.Button(v589, "DungeonResume", v_u_571("RETURN TO BATTLE", "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137"), 472, 7, 409, 59, function()
			-- upvalues: (copy) p_u_565
			p_u_565:Close()
		end, v_u_11.green, 19)
	elseif v_u_572 then
		v_u_2.Button(v589, "CycleSeal", v_u_571("SEAL ORDER  ", "\224\184\165\224\184\179\224\184\148\224\184\177\224\184\154\224\184\156\224\184\153\224\184\182\224\184\129  ") .. v_u_18.order .. " / 6", 550, 7, 470, 59, function()
			-- upvalues: (ref) v_u_18, (copy) p_u_565, (ref) v_u_19
			v_u_18.order = v_u_18.order % 6 + 1
			local v598 = p_u_565
			v_u_19.Open(v598)
		end, v_u_16, 19)
	else
		v_u_2.Button(v589, "Core", v_u_18.challenge and v_u_571("CORE TRIAL", "\224\184\151\224\185\137\224\184\178\224\184\151\224\184\178\224\184\162\224\185\129\224\184\129\224\184\153") or v_u_571("STANDARD", "\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153"), 472, 7, 181, 59, function()
			-- upvalues: (ref) v_u_18, (copy) p_u_565, (ref) v_u_19
			v_u_18.challenge = not v_u_18.challenge
			local v599 = p_u_565
			v_u_19.Open(v599)
		end, v_u_18.challenge and v_u_16 or v_u_11.blue, 18)
		v_u_2.Button(v589, "Reserve", v_u_18.reserve and v_u_571("HOLD ULT", "\224\184\136\224\184\173\224\184\135\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180") or v_u_571("AUTO ULT", "\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180"), 663, 7, 218, 59, function()
			-- upvalues: (ref) v_u_18, (copy) p_u_565, (ref) v_u_19
			v_u_18.reserve = not v_u_18.reserve
			local v600 = p_u_565
			v_u_19.Open(v600)
		end, v_u_18.reserve and v_u_11.green or v_u_11.blue, 18)
	end
	local v_u_601 = false
	for _, v602 in ipairs(p_u_565.p.teams[p_u_565.p.teamSlot]) do
		if not (v_u_1.Heroes[v602] and p_u_565.p.heroes[v602]) then
			continue
		end
		v_u_601 = true
	end
	local v_u_603 = v_u_8.access(v568, p_u_567)
	local v_u_604 = v_u_603 or p_u_567 == 1 and v_u_571("CLEAR DUNGEON HARD 20 FIRST", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\156\224\185\136\224\184\178\224\184\153\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\162\224\184\178\224\184\129\224\184\138\224\184\177\224\185\137\224\184\153 20 \224\184\129\224\185\136\224\184\173\224\184\153") or (v_u_571("CLEAR NIGHTMARE 20 FIRST", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\156\224\185\136\224\184\178\224\184\153\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140\224\184\138\224\184\177\224\185\137\224\184\153 20 \224\184\129\224\185\136\224\184\173\224\184\153") or nil)
	if v_u_572 then
		local v605 = v_u_604 or v_u_571("RECOMMENDED  140K", "\224\184\158\224\184\165\224\184\177\224\184\135\224\185\129\224\184\153\224\184\176\224\184\153\224\184\179  140K") .. v_u_571("     /     CLEARS  ", "     /     \224\184\156\224\185\136\224\184\178\224\184\153  ") .. v568.victories[p_u_567] .. v_u_571("     /     TOKENS  ", "     /     \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141  ") .. v568.tokens
		local v606 = v_u_604 and v_u_11.gold or v_u_11.silver
		v_u_2.Text(p_u_566, "Unlock", v605, 24, 421, v573, 41, 18, v606 or v_u_12, v_u_13)
		local v607 = v_u_3.Frame(p_u_566, "Reward", 24, 470, v573 - 422, 88, v_u_14)
		v_u_9.draw(v607, "RiftToken", 19, 7, 6, 76, "big")
		local v608 = "+" .. (v568.daily >= 3 and 0 or v_u_4.drops[p_u_567])
		local v609 = v_u_11.gold
		v_u_2.Text(v607, "Amount", v608, 83, 17, 78, 54, 21, v609 or v_u_12, v_u_13)
		local v610 = v_u_571("REWARDS LEFT TODAY  ", "\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\167\224\184\177\224\184\153\224\184\153\224\184\181\224\185\137  ")
		local v611 = 3 - v568.daily
		local v612 = v610 .. math.max(v611, 0) .. "/3"
		local v613 = v573 - 586
		local v614 = v_u_17
		v_u_2.Text(v607, "Details", v612, 155, 5, v613, 78, 17, v614 or v_u_12, v_u_13)
	else
		v_u_466(p_u_565, p_u_566, p_u_567, 24, 529, 384)
		if not p_u_565.riftBattle then
			v_u_160.picker(p_u_565, p_u_566, p_u_567)
		end
		local v615 = v_u_604 or v_u_571("CLEARS  ", "\224\184\156\224\185\136\224\184\178\224\184\153  ") .. v568.victories[p_u_567] .. v_u_571("   /   TOKENS  ", "   /   \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141  ") .. v568.tokens
		local v616 = v_u_604 and v_u_11.gold or v_u_17
		v_u_2.Text(p_u_566, "Unlock", v615, 416, 520, 500, 46, 17, v616 or v_u_12, v_u_13)
		if p_u_565.riftBattle then
			return
		end
		v_u_2.Button(p_u_566, "TrialParty", v_u_571("PARTY 2-4", "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137 2\226\128\1474"), 744, 567, 172, 72, function()
			-- upvalues: (copy) v_u_603, (copy) p_u_565, (copy) v_u_604, (copy) p_u_566, (ref) v_u_564, (copy) p_u_567
			if v_u_603 then
				if not p_u_565.busy and p_u_565.ud1TrialPage == p_u_566 then
					p_u_565.trialRepeatLevel = nil
					p_u_565:Request("RaidBrowse", {}, function()
						-- upvalues: (ref) p_u_565, (ref) p_u_566, (ref) v_u_564, (ref) p_u_567
						if p_u_565.ud1TrialPage == p_u_566 and (p_u_566:IsDescendantOf(p_u_565.gui) and p_u_565.modalPage == "ud1_rift") then
							v_u_564(p_u_565, p_u_567)
						end
					end)
				end
			else
				p_u_565:Toast(v_u_604, true)
				return
			end
		end, v_u_603 and v_u_16 or v_u_11.line, 19)
	end
	if p_u_565.riftBattle then
		v_u_2.Button(p_u_566, "EclipseResume", v_u_571("RETURN TO BATTLE", "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137"), v573 - 384, 470, 408, 88, function()
			-- upvalues: (copy) p_u_565
			p_u_565:Close()
		end, v_u_11.green, 22)
	else
		local v_u_617 = false
		v_u_2.Button(p_u_566, "TrialEnter", not v_u_603 and v_u_571("LOCKED", "\224\184\162\224\184\177\224\184\135\224\184\165\224\185\135\224\184\173\224\184\129") or v_u_572 and v568.daily >= 3 and v_u_571("PRACTICE", "\224\184\157\224\184\182\224\184\129\224\184\139\224\185\137\224\184\173\224\184\161") or (v_u_572 and v_u_571("START", "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137") or v_u_571("SOLO", "\224\185\128\224\184\165\224\185\136\224\184\153\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167")), v_u_572 and v573 - 384 or 590, v_u_572 and 470 or 567, v_u_572 and 408 or 145, v_u_572 and 88 or 72, function()
			-- upvalues: (copy) v_u_603, (copy) p_u_565, (copy) v_u_604, (ref) v_u_617, (copy) p_u_566, (ref) v_u_601, (copy) v_u_571, (ref) v_u_18, (copy) p_u_567, (copy) v_u_572, (ref) v_u_433, (ref) v_u_22
			if v_u_603 then
				if v_u_617 or (p_u_565.busy or p_u_565.ud1TrialPage ~= p_u_566) then
					return
				elseif v_u_601 then
					v_u_617 = true
					local v_u_618 = table.clone(v_u_18)
					v_u_618.level = p_u_567
					if v_u_572 then
						v_u_618.challenge = false
						v_u_618.reserve = false
					else
						v_u_618.order = 1
					end
					p_u_565:Request("RiftStart", v_u_618, function(p619)
						-- upvalues: (ref) p_u_565, (ref) p_u_566, (ref) v_u_433, (copy) v_u_618
						if p_u_565.ud1TrialPage == p_u_566 and (p_u_566.Name ~= "Held" and p_u_566:IsDescendantOf(p_u_565.gui)) then
							v_u_433(p_u_565, p619, v_u_618)
						else
							script.Parent.RiftStream:FireServer(p619.id, "exit")
						end
					end, function(p620)
						-- upvalues: (ref) v_u_617, (ref) p_u_565, (ref) v_u_22
						v_u_617 = false
						p_u_565:Toast(v_u_22(p_u_565, p620), true)
					end)
				else
					p_u_565:Toast(v_u_571("SELECT A TEAM FIRST", "\224\184\129\224\184\163\224\184\184\224\184\147\224\184\178\224\184\136\224\184\177\224\184\148\224\184\151\224\184\181\224\184\161\224\184\129\224\185\136\224\184\173\224\184\153"), true)
				end
			else
				p_u_565:Toast(v_u_604, true)
				return
			end
		end, v_u_603 and v_u_11.green or v_u_11.line, v_u_572 and 24 or 20)
	end
end
function v_u_19.Dungeon(p622, p623, p624) -- name: Dungeon
	-- upvalues: (copy) v_u_621
	local v625 = p624 == 1 and true or p624 == 2
	assert(v625, "invalid Rift dungeon")
	v_u_621(p622, p623, p624)
end
function v_u_19.Open(p_u_626, p627) -- name: Open
	-- upvalues: (copy) v_u_18, (copy) v_u_2, (copy) v_u_19, (copy) v_u_621
	local v628 = p627 or v_u_18.level
	if v628 == 3 then
		local v631 = (function(p629, p630)
			-- upvalues: (copy) p_u_626
			if p_u_626.gui:GetAttribute("ThaiText") then
				p629 = p630 or p629
			end
			return p629
		end)("ECLIPSE", "\224\184\132\224\184\163\224\184\178\224\184\170\224\184\151\224\184\165\224\184\178\224\184\162")
		local v632 = v_u_2.Page(p_u_626, v631, 1080, 592, function()
			-- upvalues: (copy) p_u_626
			if p_u_626.riftHome then
				p_u_626.riftHome()
			else
				p_u_626:Modes()
			end
		end)
		p_u_626.modalPage = "ud1_rift"
		p_u_626.ud1TrialPage = v632
		local v_u_633 = v_u_2.Frame(v632, "EclipsePane", 0, 0, 1080, 592)
		p_u_626.ud1TrialPage = v_u_633
		local v_u_634 = p_u_626.gui:GetAttributeChangedSignal("ThaiText"):Connect(function()
			-- upvalues: (copy) p_u_626, (copy) v_u_633, (ref) v_u_19
			task.defer(function()
				-- upvalues: (ref) p_u_626, (ref) v_u_633, (ref) v_u_19
				if p_u_626.ud1TrialPage == v_u_633 and (p_u_626.modalPage == "ud1_rift" and (v_u_633.Name == "EclipsePane" and (p_u_626.overlay and v_u_633:IsDescendantOf(p_u_626.overlay)))) then
					v_u_19.Open(p_u_626, 3)
				end
			end)
		end)
		v_u_633.Destroying:Once(function()
			-- upvalues: (copy) v_u_634
			v_u_634:Disconnect()
		end)
		v_u_621(p_u_626, v_u_633, 3)
	else
		p_u_626:DungeonMenu(v628 + 2)
	end
end
v_u_19.Fight = v_u_433
return v_u_19
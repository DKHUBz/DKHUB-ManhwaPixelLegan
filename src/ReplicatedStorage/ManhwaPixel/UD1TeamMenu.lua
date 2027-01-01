-- Path : ReplicatedStorage.ManhwaPixel.UD1TeamMenu
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v_u_5 = Enum.TextXAlignment.Center
local v_u_6 = Enum.TextXAlignment.Right
local v_u_7 = {}
local function v_u_17(_, p8) -- name: order
	local v9 = {}
	local v10 = {}
	local v11 = {}
	local v12 = {}
	for _, v13 in ipairs(p8) do
		local v14 = #v13 == 2 and v11 and v11 or (#v13[1].members == 3 and v10 and v10 or v9)
		table.insert(v14, v13)
	end
	for _, v15 in ipairs({ v11, v10, v9 }) do
		for _, v16 in ipairs(v15) do
			table.insert(v12, v16)
		end
	end
	return v12
end
local v_u_18 = false
function v_u_7.PrepareRoster() -- name: PrepareRoster
	-- upvalues: (ref) v_u_18, (copy) v_u_1
	if not v_u_18 and (v_u_1.UD1Studio and not require(script.Parent.ImageStream).Economy()) then
		v_u_18 = true
		task.defer(function()
			-- upvalues: (ref) v_u_1
			local v19 = require(script.Parent.UD1Art)
			local v20 = game:GetService("ContentProvider")
			local v21 = {}
			local v22 = {}
			for v23, v24 in ipairs(v_u_1.UD1Studio) do
				local v25 = Instance.new("ImageLabel")
				v25.Size = UDim2.fromOffset(80, 80)
				v19.Portrait(v25, v_u_1.Heroes[v24].ud1Passive, false)
				local v26 = v25:FindFirstChild("UD1Preview") or v25
				if v26.Image ~= "" and not v21[v26.Image] then
					v21[v26.Image] = true
					local v27 = v26.Image
					table.insert(v22, v27)
				end
				v25:Destroy()
				if v23 % 4 ~= 0 then
					continue
				end
				task.wait()
			end
			if #v22 > 0 then
				local v28 = v20.PreloadAsync
				pcall(v28, v20, v22)
			end
		end)
	end
end
function v_u_7.Pets(p_u_29) -- name: Pets
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5
	local v_u_30 = p_u_29.gui:GetAttribute("ThaiText") == true
	local function v_u_33(p31, p32)
		-- upvalues: (copy) v_u_30
		if v_u_30 then
			p31 = p32 or p31
		end
		return p31
	end
	local v34 = v_u_3.Page(p_u_29, v_u_33("UD1 PETS", "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135 UD1"), 1060, 572, function()
		-- upvalues: (ref) v_u_7, (copy) p_u_29
		v_u_7.Roster(p_u_29)
	end)
	p_u_29.modalPage = "ud1_pets"
	local v35 = require(script.Parent.UD1InventoryArt)
	local v36 = {
		{ "Que\'er", 5, v_u_33("SECRET", "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149") },
		{ "Tidejaw Pup", 5, v_u_33("SECRET", "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149") },
		{ "Blood Infant", 4, v_u_33("MYTHIC", "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129") },
		{ "Prism Fawn", 4, v_u_33("MYTHIC", "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129") },
		{ "Lantern Cub", 3, v_u_33("LEGENDARY", "\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153") },
		{ "Glacier Finch", 3, v_u_33("LEGENDARY", "\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153") },
		{ "Signal Beetle", 2, v_u_33("EPIC", "\224\184\173\224\184\181\224\184\155\224\184\180\224\184\129") },
		{ "UD1 Egg", 1, v_u_33("UD1", "\224\185\132\224\184\130\224\185\136 UD1") }
	}
	for v37, v38 in ipairs(v36) do
		local v39 = ({
			v_u_4.cyan,
			Color3.fromHex("bd95ff"),
			v_u_4.gold,
			Color3.fromHex("ff8698"),
			Color3.fromHex("fa82ea")
		})[v38[2]]
		local v40 = v_u_3.Panel
		local v41 = "PetCard" .. v37
		local v42 = 21 + (v37 - 1) % 4 * 256
		local v43 = (v37 - 1) / 4
		local v44 = v40(v34, v41, v42, math.floor(v43) * 226 + 58, 247, 215, v39)
		local v45 = v_u_2.Frame(v44, "Well", 8, 8, 231, 140, v39:Lerp(v_u_4.bg, 0.87))
		local v_u_46 = v35.draw(v45, "UD1Pet" .. v37, 20 + v37, 45, 0, 140)
		if not v_u_46.IsLoaded then
			local v_u_47 = v_u_3.Text(v45, "Fetch", v_u_33("LOADING...", "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\130\224\184\171\224\184\165\224\184\148\226\128\166"), 3, 50, 225, 40, 16, v_u_4.silver, v_u_5)
			task.defer(function()
				-- upvalues: (copy) v_u_46, (copy) v_u_47, (copy) v_u_33
				for _ = 1, 100 do
					if not v_u_46.Parent then
						return
					end
					if v_u_46.IsLoaded then
						v_u_47:Destroy()
						return
					end
					task.wait(0.08)
				end
				if v_u_46.Parent then
					v_u_47.Text = v_u_33("REOPEN TO RETRY", "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\165\224\184\173\224\184\135\224\185\131\224\184\171\224\184\161\224\185\136")
					v_u_46:GetPropertyChangedSignal("IsLoaded"):Connect(function()
						-- upvalues: (ref) v_u_46, (ref) v_u_47
						if v_u_46.IsLoaded and v_u_47.Parent then
							v_u_47:Destroy()
						end
					end)
					if v_u_46.IsLoaded and v_u_47.Parent then
						v_u_47:Destroy()
					end
				end
			end)
		end
		v_u_3.Text(v44, "Name", v38[1], 7, 149, 233, 32, 20, Color3.new(1, 1, 1), v_u_5)
		v_u_3.Text(v44, "Grade", v38[3], 7, 181, 233, 27, 16, v39, v_u_5)
	end
	v_u_3.Button(v34, "PetHatch", v_u_33("RIFT EGGS", "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129"), 253, 511, 554, 45, function()
		-- upvalues: (copy) p_u_29
		p_u_29.riftHome = nil
		require(script.Parent.UD1TrialMenu).Eggs(p_u_29, true)
	end, v_u_4.green, 19)
end
function v_u_7.Roster(p_u_48) -- name: Roster
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_7, (copy) v_u_1, (copy) v_u_5
	require(script.Parent.UD1InventoryArt).prepare()
	local v_u_49 = p_u_48.gui:GetAttribute("ThaiText") == true
	local function v52(p50, p51)
		-- upvalues: (copy) v_u_49
		if v_u_49 then
			p50 = p51 or p50
		end
		return p50
	end
	local v_u_53 = v_u_3.Page(p_u_48, "UD1", 1060, 572, function()
		-- upvalues: (copy) p_u_48
		p_u_48:Summon(p_u_48.summonBanner)
	end)
	p_u_48.modalPage = "ud1_collection"
	local v54 = v_u_2.MenuSteps(p_u_48)
	v_u_3.Text(v_u_53, "Access", v52("20 HUNTERS   /   20 GEAR", "\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140 20 \224\184\149\224\184\177\224\184\167   /   \224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140 20 \224\184\138\224\184\180\224\185\137\224\184\153"), 24, 51, 536, 42, 24, v_u_4.cyan)
	v_u_3.Button(v_u_53, "UD1Rift", v52("DUNGEON", "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153"), 574, 51, 233, 45, function()
		-- upvalues: (copy) p_u_48
		p_u_48.riftHome = nil
		p_u_48:DungeonMenu(3)
	end, v_u_4.purple, 17)
	v_u_3.Button(v_u_53, "UD1Pets", v52("PETS", "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135"), 817, 51, 214, 45, function()
		-- upvalues: (ref) v_u_7, (copy) p_u_48
		v_u_7.Pets(p_u_48)
	end, v_u_4.blue, 18)
	local v_u_55 = {}
	for v56, v57 in ipairs(v_u_1.UD1Studio) do
		local v58 = p_u_48.p.heroes[v57]
		local v59 = v_u_2.HunterTile
		local v60 = "Roster" .. v56
		local v61 = 23 + (v56 - 1) % 10 * 102
		local v62 = (v56 - 1) / 10
		local v63 = v59(v_u_53, v60, v57, v58, v61, math.floor(v62) * 103 + 110, 94, 0.7)
		local v64 = v63:FindFirstChild("UD1Preview") or v63
		if not v64.IsLoaded then
			v_u_55[v64] = {
				["box"] = v63,
				["key"] = v57
			}
		end
		if v56 % 5 ~= 0 or v54() then
			continue
		end
		return
	end
	if next(v_u_55) then
		task.delay(0.22, function()
			-- upvalues: (copy) v_u_55, (copy) v_u_53, (copy) p_u_48, (ref) v_u_3, (ref) v_u_1, (ref) v_u_4, (ref) v_u_5
			while next(v_u_55) and (v_u_53.Parent and (p_u_48.modalPage == "ud1_collection" and v_u_53:IsDescendantOf(p_u_48.gui))) do
				for v65, v66 in pairs(v_u_55) do
					if v65.Parent and not v65.IsLoaded then
						if v66.note then
							continue
						end
						v66.note = v_u_3.Text(v66.box, "Loading", v_u_1.Heroes[v66.key].shortName, 4, 15, v66.box.Size.X.Offset - 8, 48, 14, v_u_4.silver, v_u_5)
					else
						if v66.note then
							v66.note:Destroy()
						end
						v_u_55[v65] = nil
					end
				end
				if not next(v_u_55) then
					break
				end
				task.wait(0.08)
			end
		end)
	end
	if v_u_1.CanTestUD1(p_u_48.p) then
		v_u_3.Text(v_u_53, "NewOnly", v52("Adds missing hunters at LV 60. Keeps existing gear and teams.", "\224\184\163\224\184\177\224\184\154\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\149\224\184\177\224\184\167\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\151\224\184\181\224\185\136\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165 60 \224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\184\176\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140\224\185\128\224\184\148\224\184\180\224\184\161\224\184\132\224\184\135\224\185\132\224\184\167\224\185\137"), 24, 323, 1012, 34, 19, v_u_4.silver, v_u_5)
		v_u_3.Text(v_u_53, "Medals", v52("Includes an awakening medal for each new Mythic. No gems spent.", "\224\184\161\224\184\181\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\185\131\224\184\171\224\184\161\224\185\136\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176 1 \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141 \224\185\132\224\184\161\224\185\136\224\185\131\224\184\138\224\185\137\224\185\128\224\184\158\224\184\138\224\184\163"), 24, 359, 1012, 34, 18, v_u_4.gold, v_u_5)
		local v_u_67 = p_u_48.p.ud1Collected
		local function v_u_68() -- name: see
			-- upvalues: (copy) p_u_48, (ref) v_u_1
			p_u_48.selectedHunter = v_u_1.UD1Studio[1]
			p_u_48:Heroes()
		end
		v_u_3.Button(v_u_53, "UD1Index", v52("INDEX", "\224\184\170\224\184\178\224\184\163\224\184\154\224\184\177\224\184\141"), 24, 450, 177, 84, function()
			-- upvalues: (copy) p_u_48
			p_u_48.indexReturn = "summon"
			p_u_48:Index()
		end, v_u_4.blue, 22)
		local v_u_69 = false
		local v70 = require(script.Parent.UD1Equipment)
		local v_u_71 = p_u_48.p.ud1GearClaimed
		local v72 = v_u_71 and 0 or #v70.Missing(v_u_1, p_u_48.p)
		local v73, v74 = v_u_1.GearCounts(p_u_48.p)
		local v75 = v_u_1.GearCapacity(p_u_48.p) - v73
		local v76 = v72 - math.max(0, v75)
		local v77 = math.max(0, v76)
		local v78 = v_u_1.GearStorageLimit - v74
		local v79 = v77 - math.max(0, v78)
		local v_u_80 = math.max(0, v79)
		local v81 = v52("Gear is locked at +0. Search UD1 in Gear.", "\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\151\224\184\181\224\185\136 +0 \224\185\129\224\184\165\224\184\176\224\184\165\224\185\135\224\184\173\224\184\129\224\185\132\224\184\167\224\185\137 \224\184\132\224\185\137\224\184\153\224\184\171\224\184\178 UD1 \224\185\131\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140")
		if v_u_80 > 0 then
			v81 = v52("Free " .. v_u_80 .. " more slots in your bag or storage.", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\184\138\224\185\136\224\184\173\224\184\135\224\184\167\224\185\136\224\184\178\224\184\135\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\184\171\224\184\163\224\184\183\224\184\173\224\184\132\224\184\165\224\184\177\224\184\135\224\184\173\224\184\181\224\184\129 " .. v_u_80 .. " \224\184\138\224\185\136\224\184\173\224\184\135")
		elseif v77 > 0 then
			v81 = v52("Bag  +" .. v72 - v77 .. "   /   Storage  +" .. v77 .. "   /   Locked at +0", "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178 " .. v72 - v77 .. " \224\184\138\224\184\180\224\185\137\224\184\153   /   \224\184\132\224\184\165\224\184\177\224\184\135\224\184\170\224\184\179\224\184\163\224\184\173\224\184\135 " .. v77 .. " \224\184\138\224\184\180\224\185\137\224\184\153   /   \224\184\165\224\185\135\224\184\173\224\184\129\224\185\132\224\184\167\224\185\137\224\184\151\224\184\181\224\185\136 +0")
		end
		v_u_3.Text(v_u_53, "GearHint", v81, 24, 395, 1012, 36, 18, v_u_80 > 0 and v_u_4.red or v_u_4.cyan, v_u_5)
		local function v_u_86() -- name: viewGear
			-- upvalues: (copy) p_u_48, (ref) v_u_1
			for _, v82 in ipairs({ p_u_48.p.gear, p_u_48.p.gearStorage or {} }) do
				for _, v83 in ipairs(v_u_1.UD1Gear) do
					for v84, v85 in pairs(v82) do
						if v85.def ~= v83 then
							continue
						end
						if v82 == p_u_48.p.gear then
							p_u_48.gearFilter = 1
							p_u_48.ud1GearSearch = v84
							p_u_48:Gear(nil, nil, v84)
						else
							p_u_48:GearStorage(nil, true)
						end
					end
				end
			end
			p_u_48:Gear()
		end
		v_u_3.Button(v_u_53, "UD1GearCollect", v_u_80 > 0 and v52("OPEN STORAGE", "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\132\224\184\165\224\184\177\224\184\135\224\184\170\224\184\179\224\184\163\224\184\173\224\184\135") or (v_u_71 and v52("OPEN GEAR", "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140") or v52("GET GEAR  x", "\224\184\163\224\184\177\224\184\154\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140  x") .. v72), 213, 450, 370, 84, function()
			-- upvalues: (copy) v_u_80, (copy) p_u_48, (copy) v_u_71, (copy) v_u_86, (ref) v_u_69, (ref) v_u_3, (copy) v_u_53
			if v_u_80 > 0 then
				p_u_48:GearStorage(nil, true)
				return
			elseif v_u_71 then
				v_u_86()
				return
			elseif not v_u_69 then
				v_u_69 = true
				p_u_48:Request("UD1GearCollect", {}, v_u_3.WhileVisible(p_u_48, v_u_53, v_u_86), function()
					-- upvalues: (ref) v_u_69
					v_u_69 = false
				end)
			end
		end, v_u_4.purple, 21)
		v_u_3.Button(v_u_53, "UD1Collect", v_u_67 and v52("OPEN HUNTERS", "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\171\224\184\153\224\185\137\224\184\178\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140") or v52("GET STUDIO HUNTERS", "\224\184\163\224\184\177\224\184\154\224\184\138\224\184\184\224\184\148\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140"), 595, 450, 439, 84, function()
			-- upvalues: (copy) v_u_67, (copy) p_u_48, (ref) v_u_1, (ref) v_u_69, (ref) v_u_3, (copy) v_u_53, (copy) v_u_68
			if v_u_67 then
				p_u_48.selectedHunter = v_u_1.UD1Studio[1]
				p_u_48:Heroes()
				return
			elseif not v_u_69 then
				v_u_69 = true
				p_u_48:Request("UD1Collect", {}, v_u_3.WhileVisible(p_u_48, v_u_53, v_u_68), function()
					-- upvalues: (ref) v_u_69
					v_u_69 = false
				end)
			end
		end, v_u_4.green, 24)
		local v87 = require(script.Parent.LootNotices)
		v87.Bind(p_u_48, v_u_53:FindFirstChild("UD1Collect"), "ud1Hunters", 22, -12, 12)
		v87.Bind(p_u_48, v_u_53:FindFirstChild("UD1GearCollect"), "ud1Gear", 22, -12, 12)
		v87.Bind(p_u_48, v_u_53:FindFirstChild("UD1Index"), "hunterIndex", 22, -12, 12)
	else
		v_u_3.Text(v_u_53, "NewOnly", v52("RIFT SECRET   /   TANG SAN + JEGAL TAEK", "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\184\149\224\184\185\224\185\137\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129   /   \224\184\150\224\184\177\224\184\135\224\184\139\224\184\178\224\184\153 + \224\185\128\224\184\136\224\184\129\224\184\177\224\184\165\224\185\129\224\184\151\224\185\135\224\184\129"), 24, 318, 1012, 40, 21, v_u_4.gold, v_u_5)
		v_u_3.Text(v_u_53, "Medals", v52("OPEN SEALED SECRETS IN BAG  /  FIGHTERS", "\224\184\155\224\184\165\224\184\148\224\184\156\224\184\153\224\184\182\224\184\129\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\131\224\184\153\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178 \224\184\171\224\184\161\224\184\167\224\184\148\224\184\149\224\184\177\224\184\167\224\184\165\224\184\176\224\184\132\224\184\163"), 24, 357, 1012, 39, 19, v_u_4.silver, v_u_5)
		v_u_3.Text(v_u_53, "GearPath", v52("CLEAR HARD 20 TO ENTER NIGHTMARE   /   20 GEAR IN RIFT SHOP", "\224\184\156\224\185\136\224\184\178\224\184\153\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153\224\184\162\224\184\178\224\184\129\224\184\138\224\184\177\224\185\137\224\184\153 20 \224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\155\224\184\180\224\184\148\224\185\132\224\184\153\224\184\151\224\185\140\224\185\129\224\184\161\224\184\163\224\185\140   /   \224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 20 \224\184\138\224\184\180\224\185\137\224\184\153\224\185\131\224\184\153\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129"), 24, 396, 1012, 39, 18, v_u_4.cyan, v_u_5)
		v_u_3.Button(v_u_53, "UD1Index", v52("INDEX", "\224\184\170\224\184\178\224\184\163\224\184\154\224\184\177\224\184\141"), 24, 450, 298, 84, function()
			-- upvalues: (copy) p_u_48
			p_u_48.indexReturn = "summon"
			p_u_48:Index()
		end, v_u_4.blue, 22)
		v_u_3.Button(v_u_53, "UD1Shop", v52("RIFT SHOP", "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129"), 333, 450, 337, 84, function()
			-- upvalues: (copy) p_u_48
			p_u_48.riftHome = nil
			require(script.Parent.UD1TrialMenu).Shop(p_u_48)
		end, v_u_4.purple, 21)
		v_u_3.Button(v_u_53, "UD1Heroes", v52("HUNTERS", "\224\184\174\224\184\177\224\184\153\224\185\128\224\184\149\224\184\173\224\184\163\224\185\140"), 682, 450, 352, 84, function()
			-- upvalues: (copy) p_u_48
			p_u_48:Heroes()
		end, v_u_4.green, 22)
	end
end
function v_u_7.Teams(p_u_88, p_u_89) -- name: Teams
	-- upvalues: (copy) v_u_1, (copy) v_u_17, (copy) v_u_3, (copy) v_u_7, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5, (copy) v_u_6
	local v_u_90 = p_u_88.gui:GetAttribute("ThaiText") == true
	local function v_u_93(p91, p92)
		-- upvalues: (copy) v_u_90
		if v_u_90 then
			p91 = p92 or p91
		end
		return p91
	end
	local v94 = p_u_88.p
	local v_u_95 = p_u_88.inspectTeamSlot or v94.teamSlot
	if not v_u_1.CanPreset(v94, v_u_95) then
		v_u_95 = v94.teamSlot
	end
	local v_u_96 = v94.teams[v_u_95]
	local v_u_97 = v_u_1.ComboPick(v94, v_u_95)
	local v98, v99 = v_u_1.ResolvePreset(v94, v_u_96, v_u_95)
	local v_u_100 = v_u_17(v_u_96, v_u_1.UD1Combinations.Options(v_u_96))
	local function v101() -- name: back
		-- upvalues: (copy) p_u_89, (copy) p_u_88
		if p_u_89 then
			p_u_88:Hero(p_u_89, false)
		else
			p_u_88:Heroes()
		end
	end
	local v_u_102 = v_u_3.Page(p_u_88, "TEAM-UPS", 1128, 648, v101)
	p_u_88.modalPage = "teamups"
	local v103 = v_u_93("TEAM ", "\224\184\151\224\184\181\224\184\161 ") .. v_u_1.PresetLabel(v_u_95)
	local v_u_104 = v_u_1.ComboTeamKey(v_u_96)
	local v_u_105 = false
	local function v_u_108(p106) -- name: apply
		-- upvalues: (ref) v_u_105, (ref) v_u_95, (copy) v_u_104, (copy) p_u_88, (ref) v_u_3, (copy) v_u_102, (ref) v_u_7, (copy) p_u_89
		if not v_u_105 then
			v_u_105 = true
			local v107 = {
				["preset"] = v_u_95,
				["team"] = v_u_104,
				["ids"] = p106
			}
			if not p106 then
				v107.auto = true
			end
			p_u_88:Request("ComboPick", v107, v_u_3.WhileVisible(p_u_88, v_u_102, function()
				-- upvalues: (ref) v_u_7, (ref) p_u_88, (ref) p_u_89
				v_u_7.Teams(p_u_88, p_u_89)
			end), function()
				-- upvalues: (ref) v_u_105, (ref) v_u_102, (ref) p_u_88, (ref) v_u_7, (ref) p_u_89
				v_u_105 = false
				if v_u_102.Parent and p_u_88.modalPage == "teamups" then
					v_u_7.Teams(p_u_88, p_u_89)
				end
			end)
		end
	end
	v_u_102:SetAttribute("Preset", v_u_95)
	local v109 = table.concat
	local v110 = {}
	local v111 = "ActiveIds"
	for _, v112 in ipairs(v99) do
		local v113 = v112.id
		table.insert(v110, v113)
	end
	v_u_102:SetAttribute(v111, v109(v110, "+"))
	v_u_3.Text(v_u_102, "Preset", v103, 22, 50, 189, 48, 23, v_u_4.gold)
	v_u_3.Button(v_u_102, "ChooseAuto", v_u_97 and v_u_93("AUTO", "\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180") or v_u_93("AUTO ON", "\224\184\173\224\184\173\224\185\130\224\184\149\224\185\137 \226\156\147"), 219, 47, 251, 53, function()
		-- upvalues: (copy) v_u_97, (copy) v_u_108
		if v_u_97 then
			v_u_108(nil)
		end
	end, v_u_97 and v_u_4.line or v_u_4.green, 19)
	v_u_3.Button(v_u_102, "TeamCatalog", v_u_93("ALL COMBOS", "\224\184\148\224\184\185\224\184\132\224\184\173\224\184\161\224\185\130\224\184\154\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148"), 481, 47, 268, 53, function()
		-- upvalues: (copy) p_u_88, (copy) p_u_89
		p_u_88:TeamUps(false, p_u_89, true)
	end, v_u_4.blue, 18)
	if p_u_88.b then
		v_u_3.Button(v_u_102, "TeamInBattle", v_u_93("IN BATTLE", "\224\184\151\224\184\181\224\184\161\224\185\131\224\184\153\224\184\170\224\184\153\224\184\178\224\184\161"), 760, 47, 343, 53, function()
			-- upvalues: (copy) p_u_88, (copy) p_u_89
			p_u_88:TeamUps(true, p_u_89, true)
		end, v_u_4.blue, 18)
	else
		v_u_3.Button(v_u_102, "EditTeam", v_u_93("EDIT TEAM", "\224\184\136\224\184\177\224\184\148\224\184\151\224\184\181\224\184\161"), 760, 47, 343, 53, v101, v_u_4.blue, 19)
	end
	local v114 = v_u_1.Formation(v94, v_u_95)
	for v115, v116 in ipairs({
		4,
		3,
		2,
		1
	}) do
		local v117 = v114[v116]
		local v118 = 22 + (v115 - 1) * 273
		local v119
		if v117 then
			v119 = v98[v117]
		else
			v119 = v117
		end
		local v120 = v_u_3.Panel(v_u_102, "Member" .. v115, v118, 113, 264, 98, v119 and v_u_4.cyan or v_u_4.line)
		if v117 then
			local v121 = v94.heroes[v117]
			v_u_2.HunterTile(v120, "Hunter", v117, v121, 7, 8, 80, 0.7, v_u_1.HunterLook(v94, v117))
			v_u_3.Text(v120, "Name", v_u_1.Heroes[v117].shortName or v_u_1.Heroes[v117].name, 93, 9, 160, 36, 16, v_u_4.silver, v_u_5)
			v_u_3.Text(v120, "Chain", v119 and v_u_93(v119.name, v119.th) or v_u_93("SOLO", "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"), 91, 47, 164, 35, 15, v119 and v_u_4.cyan or v_u_4.muted, v_u_5)
		else
			v_u_3.Text(v120, "Empty", v_u_93("EMPTY", "\224\184\167\224\185\136\224\184\178\224\184\135"), 5, 16, 254, 63, 19, v_u_4.muted, v_u_5)
		end
	end
	v_u_3.Text(v_u_102, "Choices", v_u_93("COMBO SETS", "\224\184\163\224\184\185\224\184\155\224\185\129\224\184\154\224\184\154\224\184\132\224\184\173\224\184\161\224\185\130\224\184\154"), 24, 217, 277, 42, 21, v_u_4.cyan)
	v_u_3.Text(v_u_102, "Timing", v_u_93("LINKED MEMBERS ONLY  /  2 ULTS IN 12s  /  CD 10s", "\224\184\154\224\184\177\224\184\159\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\170\224\184\161\224\184\178\224\184\138\224\184\180\224\184\129\224\185\131\224\184\153\224\184\138\224\184\184\224\184\148  /  \224\184\173\224\184\177\224\184\165\224\184\149\224\184\180 2 \224\184\132\224\184\153\224\185\131\224\184\153 12 \224\184\167\224\184\180  /  \224\184\132\224\184\185\224\184\165\224\184\148\224\184\178\224\184\167\224\184\153\224\185\140 10 \224\184\167\224\184\180"), 302, 217, 798, 42, 16, v_u_4.silver, v_u_6)
	if #v_u_100 == 0 then
		v_u_3.Text(v_u_102, "NoSet", v_u_93("NO MATCHING TEAM COMBO", "\224\184\151\224\184\181\224\184\161\224\184\153\224\184\181\224\185\137\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\132\224\184\173\224\184\161\224\185\130\224\184\154"), 23, 310, 1080, 56, 26, v_u_4.gold, v_u_5)
		v_u_3.Button(v_u_102, "BackToTeam", v_u_93("EDIT TEAM", "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\136\224\184\177\224\184\148\224\184\151\224\184\181\224\184\161"), 352, 405, 424, 68, v101, v_u_4.blue, 22)
	else
		local v_u_122 = p_u_88.gui:GetAttribute("ThaiText") == true
		local v_u_123 = 110
		for _, v124 in ipairs(v_u_100) do
			if #v124 <= 1 then
				continue
			end
			v_u_123 = 148
		end
		local v_u_125 = v_u_2.Scroll(v_u_102, 21, 262, 1088, 320, #v_u_100 * v_u_123)
		v_u_125.Name = "ComboChoices"
		v_u_125.CanvasSize = UDim2.fromOffset(0, #v_u_100 * v_u_123)
		local v126 = table.concat
		local v127 = {}
		for _, v128 in ipairs(v99) do
			local v129 = v128.id
			table.insert(v127, v129)
		end
		local v_u_130 = v126(v127, "+")
		v_u_2.MountRows(v_u_125, #v_u_100, 1, v_u_123, function(p131)
			-- upvalues: (copy) v_u_100, (copy) v_u_130, (ref) v_u_3, (copy) v_u_125, (ref) v_u_123, (ref) v_u_4, (copy) v_u_93, (copy) v_u_96, (ref) v_u_5, (ref) v_u_1, (ref) v_u_6, (copy) v_u_122, (copy) v_u_97, (copy) v_u_108
			local v132 = v_u_100[p131]
			local v_u_133 = {}
			for _, v134 in ipairs(v132) do
				local v135 = v134.id
				table.insert(v_u_133, v135)
			end
			local v136 = table.concat(v_u_133, "+")
			local v137 = v136 == v_u_130
			local v138 = v_u_3.Panel(v_u_125, "Combo_" .. v136, 3, 2 + (p131 - 1) * v_u_123, 1064, v_u_123 - 9, v137 and v_u_4.green or v_u_4.line)
			v138:SetAttribute("Chosen", v137)
			local v139 = (v_u_123 - 9) / 2
			local v140 = math.floor(v139)
			local v141 = v_u_3.Text
			local v142 = "Type"
			local v143 = v_u_93
			local v144 = #v_u_96
			local v145
			if #v132 == 2 then
				v145 = "2 + 2"
			elseif v132[1] and #v132[1].members == 3 then
				v145 = v144 == 4 and "3 + 1" or v143("TRIO", "\224\184\170\224\184\178\224\184\161\224\184\132\224\184\153")
			else
				v145 = v143("PAIR", "\224\184\132\224\184\185\224\185\136")
			end
			v141(v138, v142, v145, 11, v140 - 37, 133, 75, 25, #v_u_133 == 2 and v_u_4.cyan or v_u_4.gold, v_u_5)
			for v146, v147 in ipairs(v132) do
				local v148 = {}
				for _, v149 in ipairs(v147.members) do
					local v150 = v_u_1.Heroes[v149].shortName or v_u_1.Heroes[v149].name
					table.insert(v148, v150)
				end
				local v151 = v146 == 1 and "" or tostring(v146)
				local v152 = #v_u_133 == 2 and (v146 - 1) * 66 + 4 or v140 - 46
				local v153 = v_u_93(v147.name, v147.th)
				local v154 = table.concat(v148, " + ")
				if #v_u_133 == 2 then
					v_u_3.Text(v138, "Names" .. v151, v153, 157, v152, 286, 30, 17, v_u_4.silver)
					v_u_3.Text(v138, "Heroes" .. v151, v154, 448, v152, 388, 30, 15, v_u_4.muted, v_u_6)
				else
					v_u_3.Text(v138, "Names", v153, 157, v152, 679, 32, 21, v_u_4.silver)
					v_u_3.Text(v138, "Heroes", v154, 157, v152 + 32, 679, 26, 15, v_u_4.muted)
					v152 = v152 + 28
				end
				v_u_3.Text(v138, "Bonuses" .. v151, v_u_1.TeamUps.Description(v147, v_u_122), 157, v152 + 30, 679, 32, 17, v_u_4.gold)
			end
			local v_u_155
			if v137 then
				v_u_155 = v_u_97
			else
				v_u_155 = v137
			end
			local v156 = v_u_155 and v_u_93("EQUIPPED", "\224\185\131\224\184\138\224\185\137\224\184\173\224\184\162\224\184\185\224\185\136") or (v137 and v_u_93("PIN", "\224\184\165\224\185\135\224\184\173\224\184\129\224\184\138\224\184\184\224\184\148\224\184\153\224\184\181\224\185\137") or v_u_93("SELECT", "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129"))
			v_u_3.Button(v138, "Pick_" .. v136, v156, 851, v140 - 35, 198, 71, function()
				-- upvalues: (copy) v_u_155, (ref) v_u_108, (copy) v_u_133
				if not v_u_155 then
					v_u_108(v_u_133)
				end
			end, v_u_155 and v_u_4.green or v_u_4.blue, 20)
		end, "nextFrame", nil, 1)
	end
	local v157 = p_u_88.b and (p_u_88.b.mode == "infinite" and not p_u_88.b.done)
	if v157 then
		v157 = v_u_95 == v94.teamSlot
	end
	v_u_3.Text(v_u_102, "Saved", v157 and v_u_93("SAVED PER TEAM   /   APPLIES NEXT WAVE", "\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\185\129\224\184\162\224\184\129\224\184\149\224\184\178\224\184\161\224\184\151\224\184\181\224\184\161   /   \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\131\224\184\138\224\185\137\224\185\128\224\184\167\224\184\159\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155") or v_u_93("SAVED PER TEAM   /   APPLIES NEXT BATTLE", "\224\184\154\224\184\177\224\184\153\224\184\151\224\184\182\224\184\129\224\185\129\224\184\162\224\184\129\224\184\149\224\184\178\224\184\161\224\184\151\224\184\181\224\184\161   /   \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\131\224\184\138\224\185\137\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155"), 19, 589, 1090, 43, 18, v_u_4.gold, v_u_5)
end
return v_u_7
-- Path : ReplicatedStorage.ManhwaPixel.UD1Eggs
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v3 = require(v_u_1.Widgets)
local v_u_4 = require(v_u_1.MenuKit)
local v_u_5 = v3.C
local v_u_45 = {
	["onError"] = function(p_u_6, p7, p_u_8, p_u_9) -- name: onError
		if p_u_8() then
			if p7 == "REFRESH RIFT SHOP" or p7 == "REFRESH THE STATION" then
				if p_u_6.busy then
					p_u_6:Toast(p7, true)
				else
					p_u_6:Request("Sync", {}, function()
						-- upvalues: (copy) p_u_8, (copy) p_u_9, (copy) p_u_6
						if p_u_8() then
							p_u_9()
							p_u_6:Toast(p_u_6.gui:GetAttribute("ThaiText") and "\224\184\173\224\184\177\224\184\155\224\185\128\224\184\148\224\184\149\224\184\132\224\184\165\224\184\177\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167 \224\184\129\224\184\148\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135" or "INVENTORY UPDATED \226\128\162 TAP AGAIN")
						end
					end, function(p10)
						-- upvalues: (copy) p_u_8, (copy) p_u_6
						if p_u_8() then
							p_u_6:Toast(p10, true)
						end
					end)
				end
			else
				p_u_6:Toast(p7, true)
				return
			end
		else
			return
		end
	end,
	["home"] = function(p11, p12) -- name: home
		-- upvalues: (copy) v_u_1
		if p12 == "winter" then
			require(v_u_1.WinterMenu).Open(p11, 4)
			return
		elseif p12 == "rift" then
			require(v_u_1.UD1TrialMenu).Eggs(p11, p11.riftHatchFromPets)
		else
			p11:Pets("bag")
		end
	end,
	["reveal"] = function(p13, p14, p15) -- name: reveal
		-- upvalues: (copy) v_u_2
		local v16 = not p15 or p15.uids
		if not v16 then
			local v17 = p15.uid
			v16 = v17 and { p15.uid } or v17
		end
		local v18 = {}
		local v19 = {}
		for _, v20 in ipairs(v16 or {}) do
			local v21 = p13.p.pets[v20]
			local v22
			if v21 then
				v22 = v_u_2.PetDef(v21)
			else
				v22 = v21
			end
			if not v22 or (not v22[p14] or v18[v20]) then
				table.clear(v19)
				break
			end
			v18[v20] = true
			table.insert(v19, v21)
		end
		if #v19 == 0 then
			p13:Pets("bag")
			p13:Toast(p13.gui:GetAttribute("ThaiText") and "\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\185\131\224\184\153\224\184\132\224\184\165\224\184\177\224\184\135" or "CHECK PET STORAGE", true)
		else
			p13:PetHatchResult(v19, p14)
		end
	end,
	["actions"] = function(p_u_23, p24, p_u_25, p_u_26, p27, p28) -- name: actions
		-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_45, (copy) v_u_2
		local v_u_29 = p_u_26 == "winter"
		local v30 = v_u_29 and p_u_23.p.winter26 or p_u_23.p.rift
		local v31 = v30.eggs
		local v32 = 1
		local v33
		if v_u_29 and #p_u_25 > 1 then
			v33 = math.min(10, v31)
		elseif p_u_26 == "rift" and #p_u_25 > 1 then
			v33 = require(v_u_1.UD1TrialStore).hatchBatch
			if v33 > v31 then
				v33 = v32
			end
		else
			v33 = v32
		end
		local v_u_34 = v_u_4.Frame(p24, "HatchActions", p27, p28, 852, 76)
		local function v35() -- name: view
			-- upvalues: (copy) p_u_23, (copy) p_u_25
			p_u_23.petShiny = false
			p_u_23:Pets("bag", p_u_25[1].uid)
		end
		v_u_4.Button(v_u_34, "HatchViewPets", p_u_23.gui:GetAttribute("ThaiText") and "\224\184\148\224\184\185\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135" or "VIEW PETS", 0, 0, 222, 72, v35, v_u_5.blue, 19)
		v_u_4.Button(v_u_34, "HatchMyEggs", v_u_29 and (p_u_23.gui:GetAttribute("ThaiText") and "\224\184\130\224\184\173\224\184\135\224\184\170\224\184\176\224\184\170\224\184\161" or "LOCKER") or (p_u_23.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129" or "RIFT EGGS"), 235, 0, 210, 72, function()
			-- upvalues: (ref) v_u_45, (copy) p_u_23, (copy) p_u_26
			v_u_45.home(p_u_23, p_u_26)
		end, v_u_5.purple, 19)
		if not v_u_29 then
			require(v_u_1.LootNotices).Bind(p_u_23, v_u_34:FindFirstChild("HatchMyEggs"), "riftChoice")
		end
		if v31 < 1 then
			v_u_4.Text(v_u_34, "NoMoreEggs", p_u_23.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\130\224\185\136\224\184\171\224\184\161\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "NO EGGS LEFT", 458, 0, 394, 72, 19, v_u_5.gold, Enum.TextXAlignment.Center)
			return
		else
			local v36 = 0
			for _ in pairs(p_u_23.p.pets) do
				v36 = v36 + 1
			end
			if v36 + v33 > v_u_2.PetCapacity(p_u_23.p) then
				v_u_4.Button(v_u_34, "ManageFullBag", p_u_23.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\177\224\184\148\224\184\129\224\184\178\224\184\163\224\184\132\224\184\165\224\184\177\224\184\135\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140" or "MANAGE PET STORAGE", 458, 0, 394, 72, v35, v_u_5.gold, 19)
			else
				local v_u_37 = v_u_29 and {
					["op"] = "hatch",
					["index"] = 1,
					["serial"] = nil,
					["ten"] = nil,
					["serial"] = v30.serial or 0,
					["ten"] = v33 > 1
				} or {
					["epoch"] = v30.epoch,
					["count"] = v33
				}
				local v_u_38 = false
				local function v42() -- name: again
					-- upvalues: (ref) v_u_38, (copy) p_u_23, (copy) v_u_34, (copy) v_u_29, (copy) v_u_37, (ref) v_u_4, (ref) v_u_45, (copy) p_u_26
					if v_u_38 or not (p_u_23.overlay and v_u_34:IsDescendantOf(p_u_23.overlay)) then
						return
					elseif p_u_23.busy then
						p_u_23:Toast(p_u_23.gui:GetAttribute("ThaiText") and "\224\184\163\224\184\173\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\184\170\224\184\177\224\184\129\224\184\132\224\184\163\224\184\185\224\185\136" or "PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
					else
						v_u_38 = true
						p_u_23:Request(v_u_29 and "Winter" or "RiftHatch", v_u_37, v_u_4.WhileVisible(p_u_23, v_u_34, function(p39)
							-- upvalues: (ref) v_u_45, (ref) p_u_23, (ref) p_u_26
							v_u_45.reveal(p_u_23, p_u_26, p39)
						end), v_u_4.WhileVisible(p_u_23, v_u_34, function(p40)
							-- upvalues: (ref) v_u_38, (ref) v_u_45, (ref) p_u_23, (ref) v_u_34, (ref) p_u_26
							v_u_38 = false
							v_u_45.onError(p_u_23, p40, function()
								-- upvalues: (ref) p_u_23, (ref) v_u_34
								local v41 = p_u_23.overlay
								if v41 then
									v41 = v_u_34:IsDescendantOf(p_u_23.overlay)
								end
								return v41
							end, function()
								-- upvalues: (ref) v_u_45, (ref) p_u_23, (ref) p_u_26
								v_u_45.home(p_u_23, p_u_26)
							end)
						end))
					end
				end
				local v43, v44 = v_u_4.Button(v_u_34, "HatchAgain", "", 458, 0, 394, 72, v42, v_u_5.green, 20)
				if v_u_29 then
					v_u_2.Winter.art(v44, "WinterEgg", 4, 11, 14, 3, 55)
				else
					require(v_u_1.UD1InventoryArt).draw(v44, "RiftEgg", 28, 14, 3, 55)
				end
				v_u_4.Text(v44, "HatchAgainLabel", (p_u_23.gui:GetAttribute("ThaiText") and "\224\184\159\224\184\177\224\184\129\224\184\173\224\184\181\224\184\129 x" or "HATCH AGAIN x") .. v33, 71, 0, 304, 34, 21, v_u_5.silver, Enum.TextXAlignment.Center)
				v_u_4.Text(v44, "EggsRemaining", (p_u_23.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\185\132\224\184\130\224\185\136 " or "EGGS LEFT ") .. v31, 71, 33, 304, 27, 16, v_u_5.silver, Enum.TextXAlignment.Center)
				v43.ZIndex = v44.ZIndex + 10
			end
		end
	end
}
return v_u_45
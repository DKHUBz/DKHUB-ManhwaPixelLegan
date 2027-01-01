-- Path : ReplicatedStorage.ManhwaPixel.GearDropView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local v_u_5 = require(script.Parent.HudLanguage)
local function v_u_8(p6, p7) -- name: updateCrest
	if p7.thai ~= p6.hudThai or p7.count ~= p7.n then
		p7.thai = p6.hudThai
		p7.count = p7.n
		p7.text.Text = "+" .. p7.n .. (p6.hudThai and " \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141\224\184\149\224\184\163\224\184\178" or (p7.n == 1 and " CREST TOKEN" or " CREST TOKENS"))
		p7.hint.Text = p6.hudThai and "\224\185\131\224\184\138\224\185\137\224\184\151\224\184\181\224\185\136\224\184\171\224\184\153\224\185\137\224\184\178\224\184\149\224\184\163\224\184\178" or "SPEND IN CRESTS"
	end
end
local function v_u_12(p9, p10) -- name: updateGear
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	if p10.thai ~= p9.hudThai or not p10.translated then
		p10.thai = p9.hudThai
		p10.translated = true
		p10.title.Text = v_u_5.text(p9, p10.caption)
		p10.name.Text = v_u_5.text(p9, p10.def.name)
		local v11 = v_u_1.GearTier(p10.def).name
		p10.grade.Text = v_u_5.text(p9, v11) .. (p9.hudThai and " / \224\185\128\224\184\129\224\184\163\224\184\148 " or " / GRADE ") .. p10.rank
	end
end
function v4.Attach(p13) -- name: Attach
	-- upvalues: (copy) v_u_8, (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_12
	function p13.CrestPickup(p14, p15) -- name: CrestPickup
		-- upvalues: (ref) v_u_8, (ref) v_u_2, (ref) v_u_3, (ref) v_u_1
		local v16 = p14.b
		if v16 then
			v16 = p14.b.id
		end
		local v17 = p14.crestNotice
		if v17 and (v17.id == v16 and v17.age < 1.2) then
			v17.n = v17.n + p15
			v17.age = 0.16
			v_u_8(p14, v17)
		else
			if v17 then
				v17.holder:Destroy()
			end
			local v18 = Instance.new("Frame")
			v18.Name = "CrestReceipt"
			v18.BackgroundTransparency = 1
			v18.Size = UDim2.fromOffset(320, 60)
			v18.AnchorPoint = Vector2.new(1, 0)
			v18.Position = UDim2.fromScale(2, 0)
			v18.ZIndex = 73
			v18.Parent = p14.canvas
			local v19 = v_u_2.Panel(v18, "TokenFrame", 0, 0, 320, 60, v_u_3.gold)
			v_u_2.Icon(v19, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork.crest, 1, 2, 44)
			p14.crestNotice = {
				["id"] = nil,
				["n"] = nil,
				["age"] = 0,
				["holder"] = nil,
				["text"] = nil,
				["hint"] = nil,
				["id"] = v16,
				["n"] = p15,
				["holder"] = v18,
				["text"] = v_u_2.FitText(v19, "", 53, 0, 253, 25, 18, v_u_3.gold, nil, 22, "CrestCount", false),
				["hint"] = v_u_2.FitText(v19, "", 53, 25, 252, 23, 16, v_u_3.silver, nil, 20, "CrestHint", false)
			}
			v_u_8(p14, p14.crestNotice)
			p14.audio:Play("coin")
		end
	end
	function p13.UpdateCrestNotice(p20, p21) -- name: UpdateCrestNotice
		-- upvalues: (ref) v_u_8
		local v22 = p20.crestNotice
		if v22 then
			if p20.b and p20.b.id == v22.id then
				v_u_8(p20, v22)
				local v23 = v22.holder
				local v24 = p20.tradeInvite
				v23.Visible = p20.overlay == nil and not (p20.cutin and p20.cutin.Visible) and not (v24 and (v24.Parent and v24.Visible)) and true or false
				if v22.holder.Visible then
					v22.age = v22.age + math.min(p21, 0.1)
					if v22.age >= 2.3 then
						v22.holder:Destroy()
						p20.crestNotice = nil
					else
						local v25 = 1 - v22.age / 0.16
						local v26 = math.clamp(v25, 0, 1) ^ 3
						local v27 = (v22.age - 2.12) / 0.18
						local v28 = v26 + math.clamp(v27, 0, 1) ^ 2
						local v29 = p20.hudDock
						local v30 = v29 and (v29.x or 110) or 110
						local v31 = p20.hudCutinTop or 184
						if v29 and p20.autoSummonDock then
							local v32 = p20.autoSummonDock:FindFirstChild("HudScale")
							local v33 = v29.y + p20.autoSummonDock.Size.Y.Offset * (v32 and v32.Scale or 1) + 8
							v31 = math.max(v31, v33)
						end
						v22.holder.Position = UDim2.fromOffset(v30 + v22.holder.Size.X.Offset, v31 + v28 * 32)
					end
				else
					return
				end
			else
				v22.holder:Destroy()
				p20.crestNotice = nil
				return
			end
		else
			return
		end
	end
	function p13.StoryPickup(p34, p35, p36, p37, p38) -- name: StoryPickup
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_3
		local v39 = v_u_1.GearById[p35.gearDef]
		if v39 then
			if p35.gear and v39.r >= 2 then
				p35.pickupBattle = p38
				p34:QueueGearDrop(p35)
			end
			p34.pickups = p34.pickups or {}
			local v40 = Instance.new("Frame")
			v40.Name = "FlyLoot_" .. p35.gearDef
			v40.Size = UDim2.fromOffset(78, 78)
			v40.BackgroundTransparency = 1
			v40.AnchorPoint = Vector2.new(0.5, 0.5)
			v40.ZIndex = 182
			v40.Parent = p34.canvas
			local v41 = v_u_2.GearArt(v40, v39, 0, 0, 78)
			v_u_2.Text(v41, p35.gearGrade, 49, 1, 26, 24, 18, v_u_3.gold, Enum.TextXAlignment.Center).ZIndex = 191
			if p35.salvage then
				v_u_2.Text(v41, p35.saleReason == "BAG FULL" and ("+" .. p35.salvage or "SOLD") or "SOLD", 0, 51, 78, 23, 15, v_u_3.gold, Enum.TextXAlignment.Center).ZIndex = 191
			end
			local v42 = Instance.new("UIScale")
			v42.Scale = 0.25
			v42.Parent = v40
			v40.Position = UDim2.fromOffset(p36, p37 - 42)
			local v43 = p34.pickups
			local v44 = {
				["box"] = nil,
				["scaler"] = nil,
				["id"] = nil,
				["x"] = nil,
				["y"] = nil,
				["age"] = 0,
				["box"] = v40,
				["scaler"] = v42,
				["id"] = p38,
				["x"] = p36,
				["y"] = p37 - 42
			}
			table.insert(v43, v44)
			if not p34.lastPick or os.clock() - p34.lastPick > 0.16 then
				p34.lastPick = os.clock()
				p34.audio:Play(v39.r >= 2 and "reward" or "notify")
			end
		end
	end
	function p13.UpdatePickups(p45, p46) -- name: UpdatePickups
		local v47 = p45.pickups
		if v47 and #v47 ~= 0 then
			local v48 = p45.canvas:FindFirstChild("Nav_BAG", true)
			local v49, v50
			if v48 and p45.canvas.AbsoluteSize.X > 0 then
				local v51 = (p45.designWidth or 1280) / p45.canvas.AbsoluteSize.X
				local v52 = (v48.AbsolutePosition + v48.AbsoluteSize * 0.5 - p45.canvas.AbsolutePosition) * v51
				v49 = v52.X
				v50 = v52.Y
			else
				v49 = 51
				v50 = 270
			end
			for v53 = #v47, 1, -1 do
				local v54 = v47[v53]
				v54.age = v54.age + p46
				if v54.age >= 1.02 or (not p45.b or p45.b.id ~= v54.id) then
					v54.box:Destroy()
					table.remove(v47, v53)
				else
					local v55 = v54.age / 0.28
					local v56 = math.clamp(v55, 0, 1)
					local v57 = (v54.age - 0.53) / 0.49
					local v58 = math.clamp(v57, 0, 1)
					local v59 = v58 * v58
					local v60 = v54.y - v56 * 72 * (2 - v56)
					v54.box.Visible = not p45.overlay
					v54.box.Position = UDim2.fromOffset(v54.x + (v49 - v54.x) * v59, v60 + (v50 - v60) * v59 - v59 * 436 * (1 - v59))
					local v61 = v54.scaler
					local v62 = v56 * 0.75 + 0.25
					local v63 = 3.141592653589793 * v56
					v61.Scale = (v62 + math.sin(v63) * 0.24) * (1 - v59 * 0.79)
				end
			end
		end
	end
	function p13.QueueGearDrop(p64, p65) -- name: QueueGearDrop
		-- upvalues: (ref) v_u_1
		if p65.gear then
			local v66 = p64.p
			if v66 then
				v66 = p64.p.gear[p65.gear] or (p64.p.gearStorage or {})[p65.gear]
			end
			local v67 = v_u_1.GearById
			local v68 = p65.gearDef
			if not v68 then
				if v66 then
					v68 = v66.def
				else
					v68 = v66
				end
			end
			local v69 = v67[v68]
			if v69 then
				p64.gearNotices = p64.gearNotices or {}
				if not p64.gearNotice or p64.gearNotice.uid ~= p65.gear then
					local v70 = 1
					for v71, v72 in ipairs(p64.gearNotices) do
						if v72.uid == p65.gear then
							return
						end
						if v72.def.r >= p64.gearNotices[v70].def.r then
							continue
						end
						v70 = v71
					end
					if #p64.gearNotices >= 8 then
						if v69.r < p64.gearNotices[v70].def.r then
							return
						end
						table.remove(p64.gearNotices, v70)
					end
					local v73 = p64.gearNotices
					local v74 = {
						["battleId"] = p65.pickupBattle,
						["uid"] = p65.gear,
						["def"] = v69,
						["grade"] = p65.gearGrade or (v66 and v_u_1.Grade(v66.q) or "?"),
						["preview"] = p65.preview,
						["stored"] = p65.stored
					}
					table.insert(v73, v74)
					if not p65.preview then
						p64.gui:SetAttribute("LastGearDropDef", v69.id)
						p64.gui:SetAttribute("LastGearDropUID", p65.gear)
					end
				end
			else
				return
			end
		else
			return
		end
	end
	function p13.PreviewGearDrop(p75) -- name: PreviewGearDrop
		for v76, _ in pairs(p75.p.gear) do
			p75:QueueGearDrop({
				["gear"] = nil,
				["preview"] = true,
				["gear"] = v76
			})
			return
		end
	end
	function p13.UpdateGearDropNotice(p_u_77, p78) -- name: UpdateGearDropNotice
		-- upvalues: (ref) v_u_2, (ref) v_u_1, (ref) v_u_3, (ref) v_u_12
		local v79 = p_u_77.gearNotice
		local v80 = p_u_77.b
		if v80 then
			v80 = p_u_77.b.id
		end
		if v79 and (v79.battleId and v79.battleId ~= v80) then
			v79.holder:Destroy()
			p_u_77.gearNotice = nil
			v79 = nil
		end
		if p_u_77.gearNotices then
			for v81 = #p_u_77.gearNotices, 1, -1 do
				local v82 = p_u_77.gearNotices[v81].battleId
				if not v82 or v82 == v80 then
					continue
				end
				table.remove(p_u_77.gearNotices, v81)
			end
		end
		if not v79 and (p_u_77.gearNotices and #p_u_77.gearNotices > 0) then
			local v83 = p_u_77.tradeInvite
			if p_u_77.overlay == nil and not (p_u_77.cutin and p_u_77.cutin.Visible) and not (v83 and (v83.Parent and v83.Visible)) then
				local v_u_84 = table.remove(p_u_77.gearNotices, 1)
				local v85 = (p_u_77.designWidth or 1280) - 40
				local v86 = math.min(390, v85)
				local v87 = Instance.new("Frame")
				v87.Name = "GearDropNotice"
				v87.BackgroundTransparency = 1
				v87.BorderSizePixel = 0
				v87.Size = UDim2.fromOffset(v86, 94)
				v87.AnchorPoint = Vector2.new(1, 0)
				v87.ZIndex = 75
				v87.Parent = p_u_77.canvas
				local _, v89 = v_u_2.Button(v87, "", 0, 0, v86, 90, function()
					-- upvalues: (copy) v_u_84, (copy) p_u_77
					if v_u_84.preview then
						p_u_77:Close()
					end
					p_u_77.mobileEquipKey = nil
					p_u_77.mobileEquipSlot = nil
					local function v88() -- name: open
						-- upvalues: (ref) p_u_77, (ref) v_u_84
						if p_u_77.p.gear[v_u_84.uid] then
							p_u_77:GearDetail(v_u_84.uid)
							return
						elseif (p_u_77.p.gearStorage or {})[v_u_84.uid] then
							p_u_77:StoredGear(v_u_84.uid)
						else
							p_u_77:Inventory()
						end
					end
					if p_u_77.p.gear[v_u_84.uid] or (p_u_77.p.gearStorage or {})[v_u_84.uid] then
						v88()
					else
						p_u_77:Request("Sync", {}, v88)
					end
					if p_u_77.gearNotice then
						p_u_77.gearNotice.holder:Destroy()
						p_u_77.gearNotice = nil
					end
				end, Color3.fromHex(v_u_1.GearTier(v_u_84.def).color), "OpenDroppedGear")
				v_u_2.GearArt(v89, v_u_84.def, 4, 4, 68)
				v79 = {
					["holder"] = nil,
					["battleId"] = nil,
					["uid"] = nil,
					["age"] = 0,
					["def"] = nil,
					["rank"] = nil,
					["caption"] = nil,
					["title"] = nil,
					["name"] = nil,
					["grade"] = nil,
					["holder"] = v87,
					["battleId"] = v_u_84.battleId,
					["uid"] = v_u_84.uid,
					["def"] = v_u_84.def,
					["rank"] = v_u_84.grade,
					["caption"] = v_u_84.preview and "GEAR PREVIEW" or (v_u_84.stored and "GEAR STORED!" or "GEAR FOUND!"),
					["title"] = v_u_2.FitText(v89, "", 84, 0, v86 - 108, 24, 17, v_u_3.gold, nil, 21, "DropTitle", false),
					["name"] = v_u_2.FitText(v89, "", 84, 25, v86 - 108, 25, 17, v_u_3.silver, nil, 22, "DropName", false),
					["grade"] = v_u_2.FitText(v89, "", 84, 51, v86 - 108, 24, 16, v_u_3.cyan, nil, 20, "DropGrade", false)
				}
				p_u_77.gearNotice = v79
			end
		end
		if v79 then
			v_u_12(p_u_77, v79)
			local v90 = v79.holder
			local v91 = p_u_77.tradeInvite
			v90.Visible = p_u_77.overlay == nil and not (p_u_77.cutin and p_u_77.cutin.Visible) and not (v91 and (v91.Parent and v91.Visible)) and true or false
			if v79.holder.Visible then
				v79.age = v79.age + math.min(p78, 0.1)
				local v92 = v79.age / 0.22
				local v93 = 1 - (1 - math.clamp(v92, 0, 1)) ^ 3
				local v94 = (v79.age - 3.3) / 0.18
				local v95 = math.clamp(v94, 0, 1)
				local v96 = p_u_77.hudDock and (p_u_77.hudDock.x or 110) or 110
				v79.holder.Position = UDim2.new(1, -v96, 0, (p_u_77.hudCutinTop or 184) + (1 - v93 + v95) * 32)
				if v79.age >= 3.5 then
					v79.holder:Destroy()
					p_u_77.gearNotice = nil
				end
			end
		else
			return
		end
	end
	local v_u_97 = p13.Render
	function p13.Render(p98, p99) -- name: Render
		-- upvalues: (copy) v_u_97
		v_u_97(p98, p99)
		p98:UpdateGearDropNotice(p99)
		p98:UpdatePickups(p99)
		p98:UpdateCrestNotice(p99)
	end
end
return v4
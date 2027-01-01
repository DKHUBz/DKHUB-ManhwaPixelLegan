-- Path : ReplicatedStorage.ManhwaPixel.TeamUpsView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v5 = {}
local function v_u_12(p6, p7, p8) -- name: currentSquad
	-- upvalues: (copy) v_u_1
	local v9 = {}
	if not (p8 and p6.b) then
		return p6.p.teams[p7] or v9
	end
	for _, v10 in ipairs(p6.b.units or {}) do
		if v10.side ~= 1 or (not v10.key or (v10.summoned or not v_u_1.IsHeroEnabled(v10.key))) then
			continue
		end
		local v11 = v10.key
		table.insert(v9, v11)
	end
	return v9
end
function v5.Attach(p13) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_12, (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
	function p13.TeamUps(p_u_14, p15, p_u_16, p17) -- name: TeamUps
		-- upvalues: (ref) v_u_1, (ref) v_u_12, (ref) v_u_3, (ref) v_u_4, (ref) v_u_2
		if v_u_1.UD1Studio and not (p15 or p17) then
			return require(script.Parent.UD1TeamMenu).Teams(p_u_14, p_u_16)
		else
			local v18 = p_u_14.inspectTeamSlot or p_u_14.p.teamSlot
			local v_u_19 = v_u_12(p_u_14, v18, p15)
			local v_u_20 = {}
			if p15 and p_u_14.b then
				for _, v21 in ipairs(p_u_14.b.units or {}) do
					if v21.side ~= 1 or (not v21.key or v21.summoned) then
						continue
					end
					v_u_20[v21.key] = v21
				end
			end
			local v_u_22, v23 = v_u_1.ResolvePreset(p_u_14.p, v_u_19, v18)
			if p15 and p_u_14.b then
				v_u_22 = {}
				v23 = {}
				for _, v24 in ipairs(v_u_19) do
					local v25 = v_u_20[v24]
					if v25 then
						v25 = v_u_20[v24].teamUp
					end
					if v25 then
						v25 = v_u_1.TeamUps.ById[v25]
					end
					if not v25 then
						continue
					end
					v_u_22[v24] = v25
					if table.find(v23, v25) then
						continue
					end
					table.insert(v23, v25)
				end
			end
			local v26 = v_u_3.Page(p_u_14, "TEAM-UPS", 950, 606, function()
				-- upvalues: (ref) v_u_1, (copy) p_u_14, (copy) p_u_16
				if v_u_1.UD1Studio then
					p_u_14:TeamUps(false, p_u_16)
					return
				elseif p_u_16 then
					p_u_14:Hero(p_u_16, false)
				else
					p_u_14:Heroes()
				end
			end)
			p_u_14.modalPage = "teamups"
			v_u_3.Button(v26, "TeamUpsPreset", v18 == 5 and "PVP" or "TEAM " .. v_u_1.PresetLabel(v18), 18, 55, 180, 44, function()
				-- upvalues: (copy) p_u_14, (copy) p_u_16
				p_u_14:TeamUps(false, p_u_16)
			end, p15 and v_u_4.line or v_u_4.cyan, 20)
			if p_u_14.b then
				v_u_3.Button(v26, "TeamUpsBattle", "IN BATTLE", 206, 55, 180, 44, function()
					-- upvalues: (copy) p_u_14, (copy) p_u_16
					p_u_14:TeamUps(true, p_u_16)
				end, p15 and v_u_4.cyan or v_u_4.line, 20)
			end
			if v_u_2.MenuSteps(p_u_14)() then
				v_u_3.Text(v26, "ComboCount", "TEAM COMBOS", 396, 55, 276, 40, 19, v_u_4.cyan, Enum.TextXAlignment.Right)
				v_u_3.Text(v26, "ActiveTeamUps", #v23 .. " ACTIVE", 680, 55, 240, 40, 22, v_u_4.gold, Enum.TextXAlignment.Right)
				local v_u_27 = p_u_14.gui:GetAttribute("ThaiText") == true
				v_u_3.Text(v26, "TeamUpsRules", v_u_27 and "\224\184\154\224\184\177\224\184\159\224\184\161\224\184\181\224\184\156\224\184\165\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\170\224\184\161\224\184\178\224\184\138\224\184\180\224\184\129\224\185\131\224\184\153\224\184\138\224\184\184\224\184\148\224\184\151\224\184\181\224\185\136\224\185\131\224\184\138\224\185\137 \226\128\162 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129 2 \224\184\132\224\184\185\224\185\136\224\184\171\224\184\163\224\184\183\224\184\173 1 \224\184\138\224\184\184\224\184\148\224\184\170\224\184\178\224\184\161\224\184\132\224\184\153 \224\184\171\224\185\137\224\184\178\224\184\161\224\185\131\224\184\138\224\185\137\224\184\132\224\184\153\224\184\139\224\185\137\224\184\179" or "BUFFS APPLY TO LINKED MEMBERS ONLY   /   2 PAIRS OR 1 TRIO   /   NO OVERLAP", 18, 102, 916, 31, 17, v_u_4.silver, Enum.TextXAlignment.Center)
				v_u_3.Text(v26, "ComboTiming", v_u_27 and "\224\184\170\224\184\161\224\184\178\224\184\138\224\184\180\224\184\129\224\184\149\224\185\136\224\184\178\224\184\135\224\184\132\224\184\153\224\184\129\224\184\177\224\184\153 2 \224\184\132\224\184\153\224\185\131\224\184\138\224\185\137\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\184\160\224\184\178\224\184\162\224\185\131\224\184\153 12 \224\184\167\224\184\180 \226\128\162 \224\184\132\224\184\185\224\184\165\224\184\148\224\184\178\224\184\167\224\184\153\224\185\140\224\184\132\224\184\173\224\184\161\224\185\130\224\184\154 10 \224\184\167\224\184\180" or "Use two different linked ultimates within 12s. Combo cooldown 10s.", 18, 135, 916, 30, 17, v_u_4.cyan, Enum.TextXAlignment.Center)
				local v_u_28 = v_u_2.Scroll(v26, 18, 171, 916, 415, 0)
				v_u_28.Name = "TeamUpsList"
				local v_u_29 = {}
				for v30, v31 in ipairs(v_u_1.TeamUps.List) do
					local v32 = false
					for _, v33 in ipairs(v31.members) do
						if not v_u_1.HiddenDivine(p_u_14.p, v33) then
							continue
						end
						v32 = true
					end
					if v32 then
						break
					end
					local v34 = 0
					for _, v35 in ipairs(v31.members) do
						if not table.find(v_u_19, v35) then
							continue
						end
						v34 = v34 + 1
					end
					local v36 = {
						["link"] = v31,
						["count"] = v34,
						["active"] = v_u_22[v31.members[1]] == v31,
						["order"] = v30
					}
					table.insert(v_u_29, v36)
				end
				table.sort(v_u_29, function(p37, p38)
					-- upvalues: (copy) p_u_16
					if p_u_16 then
						local v39 = table.find(p37.link.members, p_u_16) ~= nil
						if v39 ~= (table.find(p38.link.members, p_u_16) ~= nil) then
							return v39
						end
					end
					if p37.active == p38.active then
						if p37.count == p38.count then
							return p37.order < p38.order
						else
							return p37.count > p38.count
						end
					else
						return p37.active
					end
				end)
				v_u_28.CanvasSize = UDim2.fromOffset(0, #v_u_29 * 110)
				v_u_2.MountRows(v_u_28, #v_u_29, 1, 110, function(p40)
					-- upvalues: (copy) v_u_29, (ref) v_u_3, (copy) v_u_28, (ref) v_u_4, (copy) v_u_19, (copy) v_u_20, (copy) p_u_14, (ref) v_u_2, (ref) v_u_1, (copy) v_u_27, (ref) v_u_22
					local v41 = v_u_29[p40]
					local v42 = v41.link
					local v43 = v_u_3.Panel(v_u_28, "TeamUp_" .. v42.id, 3, (p40 - 1) * 110, 890, 104, v41.active and v_u_4.green or v_u_4.line)
					v43:SetAttribute("Active", v41.active)
					for v44, v45 in ipairs(v42.members) do
						local v46 = table.find(v_u_19, v45)
						local v47 = v_u_20[v45]
						local v48 = v47 or p_u_14.p.heroes[v45]
						local v49 = v_u_2.HunterTile
						local v50 = "Portrait" .. v44
						local v51
						if v47 then
							v51 = v47.loadout
						else
							v51 = p_u_14.p.heroes[v45]
						end
						local v52 = 9 + (v44 - 1) * 53
						local v53 = 18
						local v54 = 51
						local v55 = 0.7
						if v47 then
							v47 = v47.look
						end
						if v48 then
							v48 = v48.awake
						end
						local v56 = v49(v43, v50, v45, v51, v52, v53, v54, v55, v47, v48)
						if v46 then
							continue
						end
						v56.ImageColor3 = Color3.fromRGB(154, 151, 170)
					end
					local v57 = {}
					for _, v58 in ipairs(v42.members) do
						local v59 = v_u_1.Heroes[v58].shortName or v_u_1.Heroes[v58].name
						table.insert(v57, v59)
					end
					local v60 = v_u_1.HighArts.linked[v42.id]
					if v60 then
						v60 = v_u_1.HighArts.ComboName(v42.id)
					end
					local v61
					if v60 then
						v61 = v60 ~= v42.name
					else
						v61 = v60
					end
					v_u_3.Text(v43, "Name", v_u_27 and v42.th or v42.name, 174, 6, v61 and 267 or 508, 28, 22, v_u_4.silver)
					if v61 then
						v_u_3.Text(v43, "Combo", v60, 448, 6, 238, 28, 17, v_u_4.cyan, Enum.TextXAlignment.Right)
					end
					v_u_3.Text(v43, "Members", table.concat(v57, "  +  "), 174, 35, 690, 22, 17, v_u_4.muted)
					v_u_3.Text(v43, "Bonuses", v_u_1.TeamUps.Description(v42, v_u_27), 174, 61, 692, 33, 17, v_u_4.gold)
					local v62 = v41.active and "LINK ACTIVE" or v41.count .. " / " .. #v42.members
					if not v41.active and v41.count == #v42.members then
						v62 = p_u_14.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\132\224\184\148\224\185\137" or "AVAILABLE"
						for _, v63 in ipairs(v42.members) do
							if not v_u_22[v63] then
								continue
							end
							v62 = "OVERLAP"
						end
					end
					v_u_3.Text(v43, "Status", v62, 692, 6, 174, 28, 18, v41.active and v_u_4.green or v_u_4.silver, Enum.TextXAlignment.Right)
				end, "nextFrame", function(p64)
					-- upvalues: (copy) v_u_29, (copy) v_u_28
					local v65 = v_u_29[p64]
					if v65 then
						v65 = v_u_28:FindFirstChild("TeamUp_" .. v65.link.id)
					end
					if v65 then
						v65:Destroy()
					end
				end, 1)
			end
		end
	end
end
return v5
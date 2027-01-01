-- Path : ReplicatedStorage.ManhwaPixel.HuntersView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
local v4 = {}
local v_u_5 = {
	"all",
	"fighter",
	"tank",
	"ranged",
	"healer",
	"support"
}
local v_u_6 = {
	"all",
	"fire",
	"water",
	"nature",
	"light",
	"dark"
}
local v_u_7 = { "RARITY", "LEVEL", "NAME" }
local function v_u_13(p8) -- name: countOwned
	-- upvalues: (copy) v_u_1
	local v9 = 0
	local v10 = 0
	for v11, v12 in pairs(p8.heroes) do
		if not v_u_1.IsHeroEnabled(v11) then
			continue
		end
		v9 = v9 + 1
		if not v12.awake then
			continue
		end
		v10 = v10 + 1
	end
	return v9, v10
end
function v4.Attach(p14) -- name: Attach
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_13, (copy) v_u_1, (copy) v_u_5, (copy) v_u_6, (copy) v_u_7
	function p14.HunterShortcuts(p_u_15, p16) -- name: HunterShortcuts
		-- upvalues: (ref) v_u_2, (ref) v_u_3
		for v17, v18 in ipairs({
			{ "TEAM", function()
					-- upvalues: (copy) p_u_15
					p_u_15:Heroes()
				end },
			{ "GEAR", function()
					-- upvalues: (copy) p_u_15
					p_u_15:Gear()
				end },
			{ "UPGRADE", function()
					-- upvalues: (copy) p_u_15
					p_u_15:Hero(p_u_15.selectedHunter or p_u_15.p.teams[p_u_15.p.teamSlot][1], false)
				end },
			{ "INDEX", function()
					-- upvalues: (copy) p_u_15
					p_u_15:Index()
				end }
		}) do
			v_u_2.Button(p16, v18[1], 18 + (v17 - 1) * 269, 53, 253, 37, v18[2], v17 == 4 and v_u_3.gold or v_u_3.blue, "HunterShortcut" .. v17)
		end
	end
	function p14.Heroes(p_u_19) -- name: Heroes
		-- upvalues: (ref) v_u_13, (ref) v_u_1, (ref) v_u_2, (ref) v_u_3, (ref) v_u_5, (ref) v_u_6, (ref) v_u_7
		if p_u_19.p then
			local v_u_20 = p_u_19.p
			p_u_19.inspectTeamSlot = p_u_19.inspectTeamSlot or v_u_20.teamSlot
			local v_u_21 = p_u_19.inspectTeamSlot
			local v22 = p_u_19:Modal("HUNTERS / OWNED " .. v_u_13(v_u_20) .. " / " .. #v_u_1.HeroOrder)
			p_u_19.modalPage = "heroes"
			p_u_19:HunterShortcuts(v22)
			p_u_19.selectedHunter = p_u_19.selectedHunter and (v_u_1.IsHeroEnabled(p_u_19.selectedHunter) and v_u_20.heroes[p_u_19.selectedHunter]) and p_u_19.selectedHunter or v_u_20.teams[v_u_21][1]
			p_u_19.heroRole = p_u_19.heroRole or 1
			p_u_19.heroElement = p_u_19.heroElement or 1
			p_u_19.heroSort = p_u_19.heroSort or 1
			local v_u_23 = v_u_2.Input(v22, "SEARCH HUNTER", 254, 104, 190, 36)
			v_u_23.Text = p_u_19.heroSearch or ""
			local v24 = "CLASS: " .. string.upper(v_u_5[p_u_19.heroRole])
			local function v25()
				-- upvalues: (copy) p_u_19, (ref) v_u_5
				p_u_19.heroRole = p_u_19.heroRole % #v_u_5 + 1
				p_u_19:Heroes()
			end
			v_u_2.Button(v22, v24, 454, 104, 140, 42, v25, v_u_3.blue, "HunterClass").TextSize = 14
			local v26 = "TYPE: " .. string.upper(v_u_6[p_u_19.heroElement])
			local function v27()
				-- upvalues: (copy) p_u_19, (ref) v_u_6
				p_u_19.heroElement = p_u_19.heroElement % #v_u_6 + 1
				p_u_19:Heroes()
			end
			v_u_2.Button(v22, v26, 604, 104, 140, 42, v27, v_u_3.blue, "HunterType").TextSize = 14
			local v28 = "SORT: " .. v_u_7[p_u_19.heroSort]
			local function v29()
				-- upvalues: (copy) p_u_19, (ref) v_u_7
				p_u_19.heroSort = p_u_19.heroSort % #v_u_7 + 1
				p_u_19:Heroes()
			end
			v_u_2.Button(v22, v28, 754, 104, 140, 42, v29, v_u_3.blue, "HunterSort").TextSize = 14
			v_u_2.Text(v22, "POWER " .. v_u_2.Number(v_u_1.TeamPower(v_u_20, v_u_20.teams[v_u_21])) .. "\nPICK HUNTER / SLOT", 18, 101, 225, 40, 10, v_u_3.muted)
			local v30 = v_u_2.Panel(v22, "EquippedTeam", 18, 150, 225, 375, v_u_3.cyan)
			v_u_2.Text(v30, "EQUIPPED TEAM", 6, 1, 200, 24, 14, v_u_3.cyan, Enum.TextXAlignment.Center)
			for v_u_31 = 1, 4 do
				local v32 = v_u_20.teams[v_u_21][v_u_31]
				local v33 = (v_u_31 - 1) % 2 * 102 + 7
				local v34 = (v_u_31 - 1) / 2
				local v35 = math.floor(v34) * 124 + 31
				local _, v36 = v_u_2.Button(v30, "", v33, v35, 96, 116, function()
					-- upvalues: (copy) p_u_19, (copy) v_u_31, (copy) v_u_21
					if p_u_19.selectedHunter then
						p_u_19:Request("Team", {
							["key"] = p_u_19.selectedHunter,
							["slot"] = v_u_31,
							["preset"] = v_u_21
						}, function()
							-- upvalues: (ref) p_u_19
							p_u_19:Heroes()
						end)
					end
				end, v_u_3.blue, "TeamPosition" .. v_u_31)
				if v32 then
					v_u_2.Portrait(v36, v32, 18, 19, 55, v_u_20.heroes[v32].awake)
					v_u_2.Text(v36, v_u_1.Heroes[v32].name:match("^%S+"), 1, 75, 82, 27, 10, v_u_3.silver, Enum.TextXAlignment.Center).TextSize = 12
				else
					v_u_2.Text(v36, "EMPTY", 1, 35, 82, 30, 12, v_u_3.muted, Enum.TextXAlignment.Center)
				end
				v_u_2.Text(v36, ({
					"F-L",
					"F-R",
					"B-L",
					"B-R"
				})[v_u_31], 1, -1, 82, 20, 9, v_u_3.gold, Enum.TextXAlignment.Center)
			end
			for v37, v_u_38 in ipairs(v_u_1.PresetOrder) do
				v_u_2.Button(v30, v_u_1.CanPreset(v_u_20, v_u_38) and (v_u_1.PresetLabel(v_u_38) or "5+") or "5+", 5 + (v37 - 1) * 35, 284, 32, 36, function()
					-- upvalues: (ref) v_u_1, (copy) p_u_19, (copy) v_u_38
					if v_u_1.CanPreset(p_u_19.p, v_u_38) then
						p_u_19.inspectTeamSlot = v_u_38
						p_u_19:Heroes()
					else
						p_u_19:OpenTeamFive()
					end
				end, v_u_21 == v_u_38 and v_u_3.cyan or v_u_3.line, "TeamPreset" .. v_u_38)
			end
			v_u_2.Button(v30, v_u_21 == v_u_20.teamSlot and "ACTIVE" or "SET ACTIVE", 5, 324, 201, 36, function()
				-- upvalues: (copy) p_u_19, (copy) v_u_21
				p_u_19:Request("TeamSlot", {
					["slot"] = v_u_21
				}, function()
					-- upvalues: (ref) p_u_19
					p_u_19:Heroes()
				end)
			end, v_u_21 == v_u_20.teamSlot and v_u_3.line or v_u_3.green, "SetActiveTeam")
			local v_u_39 = v_u_2.Panel(v22, "HunterSide", 850, 150, 235, 375, v_u_3.purple)
			local v_u_40 = v_u_2.Portrait(v_u_39, p_u_19.selectedHunter or "shadow", 57, 4, 105, false)
			local v_u_41 = v_u_2.Text(v_u_39, "", 7, 113, 209, 36, 14, v_u_3.silver, Enum.TextXAlignment.Center)
			local v_u_42 = v_u_2.Text(v_u_39, "", 10, 192, 203, 68, 13, v_u_3.muted)
			local v_u_43 = nil
			local function v_u_48() -- name: selected
				-- upvalues: (copy) p_u_19, (copy) v_u_20, (ref) v_u_1, (ref) v_u_2, (copy) v_u_40, (copy) v_u_41, (ref) v_u_43, (copy) v_u_39, (copy) v_u_42
				local v44 = p_u_19.selectedHunter
				local v45
				if v44 then
					v45 = v_u_20.heroes[v44]
				else
					v45 = v44
				end
				if v45 then
					local v46 = v_u_1.Heroes[v44]
					local v47 = v_u_1.HeroStats(v_u_20, v44)
					v_u_2.UpdatePortrait(v_u_40, v44, v45.awake)
					v_u_41.Text = v45.awake and v46.awakenName or v46.name
					if v_u_43 then
						v_u_43:Destroy()
					end
					v_u_43 = v_u_2.Badges(v_u_39, v44, v45.awake, 15, 153, 22)
					v_u_42.Text = "LV " .. v45.level .. " / +" .. v45.grade .. "\nHP " .. v_u_2.Number(v47.hp) .. " / ATK " .. v_u_2.Number(v47.atk) .. "\nPOWER " .. v_u_2.Number(v47.power)
				end
			end
			v_u_2.Button(v_u_39, "SWAP INTO TEAM", 9, 268, 205, 38, function()
				-- upvalues: (copy) p_u_19, (copy) v_u_21
				p_u_19:TeamSelect(p_u_19.selectedHunter, v_u_21)
			end, v_u_3.green, "HunterSwap")
			v_u_2.Button(v_u_39, "INFO", 9, 315, 97, 38, function()
				-- upvalues: (copy) p_u_19
				p_u_19:Hero(p_u_19.selectedHunter, false)
			end, v_u_3.blue, "HunterInfo")
			v_u_2.Button(v_u_39, "AWAKE", 117, 315, 97, 38, function()
				-- upvalues: (copy) p_u_19
				p_u_19:Hero(p_u_19.selectedHunter, true)
			end, v_u_3.purple, "HunterAwake")
			local v_u_49 = v_u_2.Scroll(v22, 250, 150, 585, 375, 400)
			local function v_u_72() -- name: render
				-- upvalues: (copy) v_u_49, (copy) v_u_23, (ref) v_u_1, (copy) v_u_20, (ref) v_u_5, (copy) p_u_19, (ref) v_u_6, (ref) v_u_2, (ref) v_u_3, (copy) v_u_48, (copy) v_u_72
				for _, v50 in ipairs(v_u_49:GetChildren()) do
					v50:Destroy()
				end
				local v51 = v_u_23.Text:lower()
				local v52 = {}
				for _, v53 in ipairs(v_u_1.HeroOrder) do
					local v54 = v_u_1.Heroes[v53]
					if not v_u_20.heroes[v53] or v_u_5[p_u_19.heroRole] ~= "all" and v_u_5[p_u_19.heroRole] ~= v54.role or v_u_6[p_u_19.heroElement] ~= "all" and not v_u_1.HasElement(v54, v_u_6[p_u_19.heroElement]) or v51 ~= "" and not (v54.name .. " " .. (v54.awakenName or v54.name)):lower():find(v51, 1, true) then
						continue
					end
					table.insert(v52, v53)
				end
				table.sort(v52, function(p55, p56)
					-- upvalues: (ref) v_u_1, (ref) p_u_19, (ref) v_u_20
					local v57 = v_u_1.Heroes[p55]
					local v58 = v_u_1.Heroes[p56]
					if p_u_19.heroSort == 2 and v_u_20.heroes[p55].level ~= v_u_20.heroes[p56].level then
						return v_u_20.heroes[p55].level > v_u_20.heroes[p56].level
					elseif p_u_19.heroSort == 1 and v57.r ~= v58.r then
						return v57.r > v58.r
					else
						return v57.name < v58.name
					end
				end)
				local v59 = v_u_49
				local v60 = UDim2.fromOffset
				local v61 = #v52 / 3
				local v62 = math.ceil(v61) * 158
				v59.CanvasSize = v60(0, (math.max(365, v62)))
				if #v52 == 0 then
					v_u_2.Text(v_u_49, "NO OWNED HUNTERS MATCH.\nVIEW ALL HUNTERS IN INDEX.", 12, 80, 545, 90, 20, v_u_3.muted, Enum.TextXAlignment.Center)
				end
				for v63, v_u_64 in ipairs(v52) do
					local v65 = v_u_1.Heroes[v_u_64]
					local v66 = v_u_20.heroes[v_u_64]
					local v67 = v_u_2.Button
					local v68 = v_u_49
					local v69 = 7 + (v63 - 1) % 3 * 190
					local v70 = (v63 - 1) / 3
					local _, v71 = v67(v68, "", v69, math.floor(v70) * 158, 180, 150, function()
						-- upvalues: (ref) p_u_19, (copy) v_u_64, (ref) v_u_48, (ref) v_u_72
						if p_u_19.selectedHunter == v_u_64 then
							p_u_19:Hero(v_u_64, false)
						else
							p_u_19.selectedHunter = v_u_64
							v_u_48()
							v_u_72()
						end
					end, p_u_19.selectedHunter == v_u_64 and v_u_3.green or Color3.fromHex(v_u_1.Rarity[v65.r].color), "OwnedHunter_" .. v_u_64)
					v_u_2.Portrait(v71, v_u_64, 43, -2, 78, v66.awake)
					if p_u_19.selectedHunter == v_u_64 then
						v_u_2.Text(v71, "PICKED", 1, 1, 61, 20, 9, v_u_3.green)
					end
					v_u_2.Text(v71, v65.name, 3, 74, 162, 42, 10, v_u_3.silver, Enum.TextXAlignment.Center)
					v_u_2.Badges(v71, v_u_64, v66.awake, 10, 120, 17, function()
						-- upvalues: (ref) p_u_19, (copy) v_u_64
						p_u_19:Hero(v_u_64, false)
					end)
				end
			end
			local v_u_73 = 0
			v_u_23:GetPropertyChangedSignal("Text"):Connect(function()
				-- upvalues: (copy) p_u_19, (copy) v_u_23, (ref) v_u_73, (copy) v_u_72
				p_u_19.heroSearch = v_u_23.Text
				v_u_73 = v_u_73 + 1
				local v_u_74 = v_u_73
				task.delay(0.12, function()
					-- upvalues: (ref) v_u_23, (ref) v_u_73, (copy) v_u_74, (ref) v_u_72
					if v_u_23.Parent and v_u_73 == v_u_74 then
						v_u_72()
					end
				end)
			end)
			v_u_48()
			v_u_72()
		end
	end
	function p14.Index(p_u_75) -- name: Index
		-- upvalues: (ref) v_u_13, (ref) v_u_2, (ref) v_u_3, (ref) v_u_1
		local v76 = p_u_75.p
		local v77, v78 = v_u_13(v76)
		local v79 = p_u_75:Modal("HUNTER INDEX")
		p_u_75.modalPage = "index"
		p_u_75.indexFilter = p_u_75.indexFilter or "all"
		v_u_2.Button(v79, p_u_75.indexAwake and "AWAKE" or "BASE", 887, 5, 135, 36, function()
			-- upvalues: (copy) p_u_75
			p_u_75.indexAwake = not p_u_75.indexAwake
			p_u_75:Index()
		end, v_u_3.purple, "IndexForm")
		for v80, v_u_81 in ipairs({
			"all",
			"ranged",
			"tank",
			"fighter",
			"healer",
			"support",
			"fire",
			"water",
			"nature",
			"light",
			"dark"
		}) do
			local v82 = v80 <= 6
			local v83 = v82 and 169 or 205
			local v84 = 18 + (v82 and v80 - 1 or v80 - 7) * (v83 + 9)
			v_u_2.Button(v79, string.upper(v_u_81), v84, v82 and 57 or 101, v83, 35, function()
				-- upvalues: (copy) p_u_75, (copy) v_u_81
				p_u_75.indexFilter = v_u_81
				p_u_75:Index()
			end, p_u_75.indexFilter == v_u_81 and v_u_3.cyan or v_u_3.line, "IndexFilter_" .. v_u_81).TextSize = 16
		end
		v_u_2.Text(v79, "COLLECTED " .. v77 .. " / " .. #v_u_1.HeroOrder .. "     AWAKENED " .. v78 .. " / " .. #v_u_1.HeroOrder .. "     TAP A HUNTER FOR STATS, PASSIVE AND ABILITIES", 20, 146, 1040, 31, 13, v_u_3.muted)
		local v85 = v_u_2.Scroll(v79, 13, 185, 1070, 288, 402)
		local v86 = 0
		for _, v_u_87 in ipairs(v_u_1.HeroOrder) do
			local v88 = v_u_1.Heroes[v_u_87]
			local v89 = v76.heroes[v_u_87]
			if p_u_75.indexFilter ~= "all" and (p_u_75.indexFilter ~= v88.role and not v_u_1.HasElement(v88, p_u_75.indexFilter)) then
				continue
			end
			local v90 = v_u_2.Button
			local v91 = v86 % 3 * 354 + 7
			local v92 = v86 / 3
			local _, v93 = v90(v85, "", v91, math.floor(v92) * 134, 338, 126, function()
				-- upvalues: (copy) p_u_75, (copy) v_u_87
				p_u_75:Hero(v_u_87, p_u_75.indexAwake == true)
			end, v89 and Color3.fromHex(v_u_1.Rarity[v88.r].color) or v_u_3.line, "IndexHunter_" .. v_u_87)
			v86 = v86 + 1
			local v94
			if p_u_75.indexAwake == true then
				v94 = not v_u_1.IsDivine(v_u_87)
			else
				v94 = false
			end
			local v95 = v_u_2.Portrait(v93, v_u_87, 3, 5, 98, v94)
			v_u_2.MaskLockedAwake(v95, v94, v89)
			v_u_2.Text(v93, v94 and v88.awakenName or v88.name, 109, 2, 210, 40, 13, v_u_3.silver)
			v_u_2.Badges(v93, v_u_87, p_u_75.indexAwake == true, 109, 44, 22, function()
				-- upvalues: (copy) p_u_75, (copy) v_u_87
				p_u_75:Hero(v_u_87, p_u_75.indexAwake == true)
			end)
			v_u_2.Text(v93, v89 and (v94 and (v89.awake and "AWAKENED" or "AWAKEN TO REVEAL") or "COLLECTED") or "NOT COLLECTED", 109, 79, 210, 27, 12, v89 and v_u_3.green or v_u_3.muted)
		end
		local v96 = UDim2.fromOffset
		local v97 = v86 / 3
		local v98 = math.ceil(v97) * 134
		v85.CanvasSize = v96(0, (math.max(288, v98)))
		local v99 = v_u_2.Scroll(v79, 13, 480, 1074, 60, 0)
		v99.Name = "CollectionRewards"
		v99.ScrollingDirection = Enum.ScrollingDirection.X
		v99.CanvasSize = UDim2.fromOffset(#v_u_1.CollectionGoals * 213 + 7, 0)
		for v100, v_u_101 in ipairs(v_u_1.CollectionGoals) do
			local v102 = v76.collectionClaims[tostring(v_u_101)]
			local v103 = v102 and "CLAIMED" or (v_u_101 <= v77 and "CLAIM" or v77 .. "/" .. v_u_101)
			v_u_2.Button(v99, v_u_101 .. " OWN / " .. v_u_101 * 150 .. " GEMS\n" .. v103, 7 + (v100 - 1) * 213, 3, 200, 49, function()
				-- upvalues: (copy) p_u_75, (copy) v_u_101
				p_u_75:Request("Collection", {
					["goal"] = v_u_101
				}, function()
					-- upvalues: (ref) p_u_75
					p_u_75:Index()
				end)
			end, v102 and v_u_3.line or v_u_3.gold, "IndexReward" .. v_u_101).TextSize = 18
		end
	end
end
return v4
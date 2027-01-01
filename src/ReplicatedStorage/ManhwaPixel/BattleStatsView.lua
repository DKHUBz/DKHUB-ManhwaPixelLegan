-- Path : ReplicatedStorage.ManhwaPixel.BattleStatsView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
return {
	["Attach"] = function(p4) -- name: Attach
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1
		function p4.BattleStats(p_u_5) -- name: BattleStats
			-- upvalues: (ref) v_u_2, (ref) v_u_3
			local v6 = p_u_5:Modal("BATTLE STATS")
			p_u_5.modalPage = "battle_stats"
			p_u_5.statsField = p_u_5.statsField or "dealt"
			p_u_5.statsSide = p_u_5.statsSide or 1
			local v7 = p_u_5.statsField
			p_u_5.statRows = {}
			for v8, v_u_9 in ipairs({
				{ "DAMAGE", "dealt" },
				{ "HEALING", "healed" },
				{ "TAKEN", "taken" }
			}) do
				v_u_2.Button(v6, v_u_9[1], 20 + (v8 - 1) * 270, 56, 253, 42, function()
					-- upvalues: (copy) p_u_5, (copy) v_u_9
					p_u_5.statsField = v_u_9[2]
					p_u_5:BattleStats()
				end, v7 == v_u_9[2] and v_u_3.cyan or v_u_3.line, "StatsMetric_" .. v_u_9[2])
			end
			v_u_2.Button(v6, p_u_5.statsSide == 1 and "ALLIES" or "ENEMIES", 834, 56, 230, 42, function()
				-- upvalues: (copy) p_u_5
				p_u_5.statsSide = 3 - p_u_5.statsSide
				p_u_5:BattleStats()
			end, v_u_3.purple, "StatsSide")
			local v10 = {}
			for _, v11 in ipairs(p_u_5.b and (p_u_5.b.units or {}) or {}) do
				if v11.side ~= p_u_5.statsSide then
					continue
				end
				table.insert(v10, v11)
			end
			local v12 = v_u_2.Scroll
			local v13 = #v10 * 91
			local v14 = v12(v6, 16, 118, 1060, 396, (math.max(390, v13)))
			if #v10 == 0 then
				v_u_2.Text(v14, "NO BATTLE DATA", 20, 90, 1000, 80, 26, v_u_3.muted, Enum.TextXAlignment.Center)
			end
			for v15, v16 in ipairs(v10) do
				local v17 = (v15 - 1) * 91
				local v18 = v_u_2.Panel(v14, "StatsUnit_" .. v16.id, 7, v17, 1032, 82, v16.side == 1 and v_u_3.cyan or v_u_3.red)
				if v16.key then
					v_u_2.Portrait(v18, v16.key, 6, 2, 65, v16.awake)
				end
				v_u_2.Text(v18, v16.name, 82, 1, 670, 29, 17, v_u_3.silver)
				local v19 = v_u_2.Text(v18, "0", 790, 1, 220, 29, 18, v_u_3.gold, Enum.TextXAlignment.Right)
				local _, v20 = v_u_2.Bar(v18, 82, 41, 930, 22, 0, 1, v_u_3.cyan)
				p_u_5.statRows[v16.id] = {
					["fill"] = v20,
					["value"] = v19
				}
			end
			p_u_5:UpdateBattleStats()
		end
		function p4.UpdateBattleStats(p21) -- name: UpdateBattleStats
			-- upvalues: (ref) v_u_2
			if p21.modalPage == "battle_stats" and (p21.statRows and p21.b) then
				local v22 = 1
				for _, v23 in ipairs(p21.b.units) do
					if v23.side ~= p21.statsSide then
						continue
					end
					local v24 = (v23.stats or {})[p21.statsField] or 0
					v22 = math.max(v22, v24)
				end
				for _, v25 in ipairs(p21.b.units) do
					local v26 = p21.statRows[v25.id]
					if not (v26 and v26.value.Parent) then
						continue
					end
					local v27 = (v25.stats or {})[p21.statsField] or 0
					v26.value.Text = v_u_2.Number(v27)
					v26.fill.Size = UDim2.fromOffset(926 * v27 / v22, 18)
				end
			end
		end
		function p4.PlayerList(p_u_28) -- name: PlayerList
			-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_3
			local v29 = p_u_28:Modal("PLAYERS / IN THIS SERVER")
			local v30 = {
				{
					["id"] = p_u_28.p.userId,
					["name"] = game.Players.LocalPlayer.DisplayName,
					["level"] = p_u_28.p.level,
					["best"] = p_u_28.p.best,
					["power"] = v_u_1.TeamPower(p_u_28.p)
				}
			}
			for _, v31 in ipairs((p_u_28.social or {}).players or {}) do
				table.insert(v30, v31)
			end
			local v32 = v_u_2.Scroll(v29, 18, 60, 1060, 458, #v30 * 110)
			for v33, v_u_34 in ipairs(v30) do
				local v35 = (v33 - 1) * 110
				local _, v36 = v_u_2.Button(v32, "", 7, v35, 1032, 98, function()
					-- upvalues: (copy) p_u_28, (copy) v_u_34
					p_u_28:PlayerInspect(v_u_34)
				end, v_u_34.id == p_u_28.p.userId and v_u_3.gold or v_u_3.cyan, "Player_" .. v_u_34.id)
				v_u_2.Text(v36, v_u_34.name, 18, 7, 720, 35, 24, v_u_3.silver)
				v_u_2.Text(v36, "LV " .. (v_u_34.level or 1) .. " / BEST " .. (v_u_34.best or 0) .. " / POWER " .. v_u_2.Number(v_u_34.power or 0), 18, 46, 790, 31, 17, v_u_3.muted)
				v_u_2.Text(v36, "INSPECT", 837, 24, 170, 35, 20, v_u_3.cyan, Enum.TextXAlignment.Center)
			end
		end
		function p4.PlayerInspect(p_u_37, p_u_38) -- name: PlayerInspect
			-- upvalues: (ref) v_u_2, (ref) v_u_3, (ref) v_u_1
			local v39 = p_u_37:Modal(p_u_38.name .. " / HUNTER PROFILE")
			v_u_2.Button(v39, "< PLAYERS", 20, 54, 240, 42, function()
				-- upvalues: (copy) p_u_37
				p_u_37:PlayerList()
			end, v_u_3.blue)
			v_u_2.Text(v39, "LEVEL " .. (p_u_38.level or 1) .. " / BEST WAVE " .. (p_u_38.best or 0) .. " / TEAM POWER " .. v_u_2.Number(p_u_38.power or 0), 280, 56, 780, 40, 20, v_u_3.gold)
			local v_u_40 = p_u_38.id == p_u_37.p.userId
			local v41 = v_u_40 and p_u_37.p.teams[p_u_37.p.teamSlot] or (p_u_38.team or {})
			for v42, v43 in ipairs(v41) do
				local v44 = not (v_u_40 and p_u_37.p.heroes[v43]) and p_u_38.heroes
				if v44 then
					v44 = p_u_38.heroes[v43]
				end
				local v45 = not (v_u_40 and v_u_1.HeroStats(p_u_37.p, v43)) and p_u_38.stats
				if v45 then
					v45 = p_u_38.stats[v43]
				end
				if not v44 then
					continue
				end
				local v46 = v_u_2.Panel(v39, "InspectSlot" .. v42, 20 + (v42 - 1) * 266, 124, 250, 296, v_u_3.purple)
				v_u_2.Portrait(v46, v43, 30, 3, 170, v44.awake)
				v_u_2.Text(v46, v_u_1.Heroes[v43].name, 9, 181, 220, 43, 18, v_u_3.silver, Enum.TextXAlignment.Center)
				v_u_2.Text(v46, "LV " .. v44.level .. " / +" .. v44.grade .. "\nHP " .. v_u_2.Number(v45.hp) .. " / ATK " .. v_u_2.Number(v45.atk), 9, 233, 220, 45, 16, v_u_3.muted, Enum.TextXAlignment.Center)
			end
			v_u_2.Button(v39, v_u_40 and "VIEW MY HUNTERS" or "CHALLENGE TO DUEL", 20, 464, 1040, 57, function()
				-- upvalues: (copy) v_u_40, (copy) p_u_37, (copy) p_u_38
				if v_u_40 then
					p_u_37:Heroes()
				else
					p_u_37:Request("DuelRequest", {
						["userId"] = p_u_38.id
					}, function()
						-- upvalues: (ref) p_u_37
						p_u_37:Close()
					end)
				end
			end, v_u_3.cyan, "InspectDuel")
		end
	end
}
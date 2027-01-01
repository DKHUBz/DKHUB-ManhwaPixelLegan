-- Path : ReplicatedStorage.ManhwaPixel.HubView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = v_u_2.C
return {
	["Attach"] = function(p4) -- name: Attach
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1
		function p4.StatsHelp(p_u_5, p_u_6, p_u_7, p_u_8) -- name: StatsHelp
			-- upvalues: (ref) v_u_2, (ref) v_u_3, (ref) v_u_1
			local v9 = require(script.Parent.MenuKit)
			local v10 = v9.Page(p_u_5, "STATS HELP", 990, 576, function()
				-- upvalues: (copy) p_u_5, (copy) p_u_6, (copy) p_u_7, (copy) p_u_8
				p_u_5:Hero(p_u_6, p_u_7, p_u_8)
			end)
			p_u_5.modalPage = "stats_help"
			local v11 = {
				{ "HP", "HP / ATK", "Flat gear stats apply first. Level, grade, awakening, crests, bonds, pets and food affect the final values." },
				{ "INTERVAL", "INTERVAL", "Seconds between attacks. A shorter interval means faster hits. Speed bonus caps at 60%." },
				{ "CRIT", "CRIT", "Critical chance caps at 60%. Critical damage starts at 150% and caps at 300%." },
				{ "ENERGY", "ENERGY", "Spend 100 energy for a special. Fighters and ranged gain 25 per hit, tanks and supports gain half, healers one third. Bonus cap is 60%." },
				{ "SPECIAL", "SPECIAL", "Multiplies skill damage. Awakening, enemy defenses and status effects also affect the hit." },
				{ "DEFENSE", "LIFESTEAL / DEFENSE / DODGE", "Caps are 15%, 75% and 40%. Overflow can add up to 10% HP or ATK." },
				{ "GRADE", "GRADE / STAR RANK", "Use matching copies to gain 8% base HP and ATK per grade up to +5. Stars show rarity and form." }
			}
			local v12 = v_u_2.Scroll(v10, 23, 53, 942, 500, #v11 * 162)
			for v13, v14 in ipairs(v11) do
				local v15 = v_u_2.Frame(v12, "Stat_" .. v14[1], 3, (v13 - 1) * 162, 915, 152, v_u_3.bg)
				v_u_2.Icon(v15, v_u_1.Assets.Stats, v_u_1.StatIcons[v14[1]], 16, 37, 78)
				v9.Text(v15, "StatName", v14[2], 108, 7, 796, 38, 22, v_u_3.gold)
				v9.Text(v15, "Explanation", v14[3], 108, 48, 788, 94, 20, v_u_3.silver)
			end
		end
		function p4.More(p_u_16) -- name: More
			-- upvalues: (ref) v_u_3, (ref) v_u_2
			local v17 = p_u_16:Modal("MORE")
			local v18 = {
				{
					"REWARDS",
					"DAILY GIFTS, MISSIONS AND OFFLINE LOOT",
					function()
						-- upvalues: (copy) p_u_16
						p_u_16:Rewards()
					end,
					v_u_3.gold
				},
				{
					"CODES",
					"REDEEM A CODE FOR FREE REWARDS",
					function()
						-- upvalues: (copy) p_u_16
						p_u_16:Codes()
					end,
					v_u_3.purple
				},
				{
					"SETTINGS",
					"MUSIC, SOUND, SPEED AND EFFECTS",
					function()
						-- upvalues: (copy) p_u_16
						p_u_16:Settings()
					end,
					v_u_3.blue
				},
				{
					"HELP",
					"GUIDES AND GAME SYSTEMS",
					function()
						-- upvalues: (copy) p_u_16
						p_u_16:Help()
					end,
					v_u_3.cyan
				},
				{
					"LEADERBOARDS",
					"TOP HUNTERS / GUILDS / SPEEDRUNS",
					function()
						-- upvalues: (copy) p_u_16
						p_u_16:Rankings()
					end,
					v_u_3.orange
				}
			}
			for v19, v20 in ipairs(v18) do
				local v21 = 59 + (v19 - 1) * 82
				local _, v22 = v_u_2.Button(v17, "", 20, v21, 1050, 71, v20[3], v20[4], "More_" .. v20[1])
				v_u_2.Text(v22, v20[1], 16, 4, 310, 32, 21, v20[4])
				v_u_2.Text(v22, v20[2], 345, 7, 660, 44, 17, v_u_3.muted)
			end
			v_u_2.Button(v17, "CRESTS", 20, 481, 335, 46, function()
				-- upvalues: (copy) p_u_16
				p_u_16:Crests()
			end, v_u_3.purple, "MoreCrests")
			v_u_2.Button(v17, "BONDS", 377, 481, 335, 46, function()
				-- upvalues: (copy) p_u_16
				p_u_16:Bonds()
			end, v_u_3.blue, "MoreBonds")
			v_u_2.Button(v17, "KITCHEN", 735, 481, 335, 46, function()
				-- upvalues: (copy) p_u_16
				p_u_16:Kitchen()
			end, v_u_3.gold, "MoreKitchen")
		end
		function p4.Codes(p_u_23) -- name: Codes
			-- upvalues: (ref) v_u_2, (ref) v_u_1, (ref) v_u_3
			local v24 = p_u_23:Modal("CODES")
			v_u_2.Icon(v24, v_u_1.Assets.Icons, 6, 445, 62, 175)
			v_u_2.Text(v24, "REDEEM YOUR REWARD", 25, 242, 1020, 45, 27, v_u_3.gold, Enum.TextXAlignment.Center)
			local v_u_25 = v_u_2.Input(v24, "ENTER CODE", 185, 316, 700, 59)
			v_u_2.Button(v24, "REDEEM", 185, 401, 700, 65, function()
				-- upvalues: (copy) p_u_23, (copy) v_u_25
				p_u_23:Request("Code", {
					["code"] = v_u_25.Text
				}, function()
					-- upvalues: (ref) p_u_23
					p_u_23:Codes()
				end)
			end, v_u_3.purple, "RedeemCode")
		end
		function p4.Rankings(p26) -- name: Rankings
			-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_3
			local v27 = p26:Modal("LEADERBOARDS / THIS SERVER")
			local v28 = {
				{
					["name"] = game.Players.LocalPlayer.DisplayName,
					["id"] = p26.p.userId,
					["best"] = p26.p.best,
					["level"] = p26.p.level,
					["power"] = v_u_1.TeamPower(p26.p)
				}
			}
			for _, v29 in ipairs((p26.social or {}).players or {}) do
				table.insert(v28, v29)
			end
			table.sort(v28, function(p30, p31)
				return (p30.best or 0) > (p31.best or 0)
			end)
			v_u_2.Text(v27, "HUNTER", 25, 61, 420, 34, 20, v_u_3.cyan)
			v_u_2.Text(v27, "BEST WAVE", 460, 61, 210, 34, 18, v_u_3.gold)
			v_u_2.Text(v27, "TEAM POWER", 700, 61, 330, 34, 18, v_u_3.purple)
			local v32 = v_u_2.Scroll(v27, 20, 112, 1048, 395, #v28 * 69)
			for v33, v34 in ipairs(v28) do
				local v35 = v_u_2.Panel(v32, "Rank_" .. v33, 6, (v33 - 1) * 69, 1020, 59, v33 == 1 and v_u_3.gold or v_u_3.line)
				v_u_2.Text(v35, v33 .. ". " .. v34.name, 14, 7, 420, 35, 18)
				local v36 = v_u_2.Text
				local v37 = v34.best or 0
				v36(v35, tostring(v37), 450, 7, 210, 35, 20, v_u_3.gold)
				v_u_2.Text(v35, v_u_2.Number(v34.power or 0), 700, 7, 290, 35, 20, v_u_3.purple)
			end
		end
		function p4.HelpTopics(_) -- name: HelpTopics
			return {
				{ "BATTLE", "Four hunters fight automatically. Turn AUTO off to choose when to use a ready special. Tap a hunter card to inspect it, or to fire a ready special with AUTO off. Speed supports 1x and 2x." },
				{ "ELEMENTS & CLASSES", "The first badge is class; the next is element. Fire counters Nature, Nature counters Water, Water counters Fire. Light and Dark counter each other. Element damage multipliers do not apply in Infinite." },
				{ "RARITY & STARS", "Rare, Epic, Legendary, Mythic and Secret are available in Update 1. Divine is reserved for later content. Star rank and duplicate grade are separate. Awakened forms change star rank; Secret keeps its special emblem." },
				{ "HUNTER GROWTH", "Earn battle XP or use XP scrolls. Base level cap is 60; awakening raises it to 80. Mythics need their awakening medal. Other rarities use earned gems. Extra duplicates increase grade up to +5." },
				{ "GEAR", "Each hunter has two gear slots and one crest slot. Equipment rolls its own stats and quality. Spend Gems for levels and Ore to reforge. Use a duplicate to raise the cap from +5 to +10, one step at a time. A set bonus requires two matching set pieces." },
				{ "CURRENCIES", "Purple gems are earned through play. Moon gems are purchased with Robux. Forge ore is a material in Inventory. Spending one currency never converts the other." },
				{ "INFINITE", "Fight the hunter roster through endless waves. A boss arrives every five waves with a supporting squad. You keep earned loot after a defeat." },
				{ "GUILDS", "Create or join an alliance, check in daily, complete shared quests and contribute to the daily guardian. Guardian HP and damage are shared across servers. Contribute damage and defeat it to claim the daily loot." }
			}
		end
		function p4.Help(p38) -- name: Help
			-- upvalues: (ref) v_u_2, (ref) v_u_3
			local v39 = p38:Modal("HELP / HUNTER GUIDE")
			local v40 = p38:HelpTopics()
			local v41 = v_u_2.Scroll(v39, 17, 60, 1060, 465, #v40 * 245)
			for v42, v43 in ipairs(v40) do
				local v44 = (v42 - 1) * 245
				v_u_2.Text(v41, v43[1], 10, v44, 1020, 35, 24, v_u_3.cyan)
				v_u_2.Text(v41, v43[2], 10, v44 + 43, 1015, 175, 21, v_u_3.muted)
			end
		end
	end
}
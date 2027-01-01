-- Path : ReplicatedStorage.ManhwaPixel.RushMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
require(script.Parent.SpriteCrops)
local v_u_4 = v_u_2.C
local v_u_5 = v_u_3.Text
local v_u_6 = v_u_3.Button
local v_u_7 = v_u_3.Panel
return {
	["Attach"] = function(p8) -- name: Attach
		-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_5, (copy) v_u_4, (copy) v_u_2, (copy) v_u_7, (copy) v_u_6
		local v_u_9 = p8.Choice
		local v_u_10 = p8.BattleResult
		function p8.Choice(p11) -- name: Choice
			-- upvalues: (copy) v_u_9
			if p11.b and p11.b.mode == "rush" then
				p11:RushChoice()
			else
				v_u_9(p11)
			end
		end
		function p8.BattleResult(p12) -- name: BattleResult
			-- upvalues: (copy) v_u_10
			if p12.result and p12.result.mode == "rush" then
				p12:RushResult()
			else
				v_u_10(p12)
			end
		end
		function p8.RushChoice(p_u_13) -- name: RushChoice
			-- upvalues: (ref) v_u_1, (ref) v_u_3, (ref) v_u_5, (ref) v_u_4, (ref) v_u_2, (ref) v_u_7, (ref) v_u_6
			local v_u_14 = p_u_13.b
			if v_u_14 and (v_u_14.mode == "rush" and v_u_14.choice) then
				local v15 = v_u_14.rush or {}
				local v_u_16 = v15.rules or v_u_1.Rush.Defaults
				local v17 = v_u_1.Rush.Bosses
				local v18 = v_u_14.wave + 1
				local v19 = v17[math.min(10, v18)]
				local v20 = v_u_3.Page(p_u_13, "BOSS DEFEATED!", 840, 580)
				p_u_13.modalPage = "rush_choice"
				v_u_1.WatchGemPreview(p_u_13, function()
					-- upvalues: (copy) p_u_13
					p_u_13:RushChoice()
				end)
				v_u_5(v20, "RushChoiceCleared", "BOSS " .. v_u_14.wave .. " / 10 DOWN: " .. v_u_1.Rush.Bosses[v_u_14.wave].name, 30, 48, 780, 30, 20, v_u_4.gold)
				v_u_5(v20, "RushChoicePile", "PILE / +" .. v_u_2.Integer(v_u_1.BattleGems(p_u_13.p, v15.pile or 0)) .. " GEMS", 40, 98, 740, 44, 32, v_u_4.cyan)
				local v21 = v_u_7(v20, "RushNextBoss", 30, 158, 780, 206, v_u_4.line)
				local v22 = v_u_2.EnemyArt(v21, v19.enemy, 8, 8, 212, 184)
				v22.Name = "RushBossPortrait"
				v22.ScaleType = Enum.ScaleType.Fit
				if v19.tint then
					v22.ImageColor3 = Color3.fromHex(v19.tint)
				end
				if v_u_3.FirstEntry(v20, "choice_" .. v_u_14.id .. "_" .. v_u_14.wave) then
					v_u_3.EnterArt(v22, 16, 0)
				end
				v_u_5(v21, "RushNextName", v_u_14.wave + 1 .. ". " .. v19.name .. " / LV " .. v19.level, 238, 10, 522, 30, 21, v_u_4.gold)
				v_u_5(v21, "RushNextTrait", "TRAIT / " .. v19.trait .. ": " .. v19.traitText, 238, 48, 522, 52, 15, v_u_4.green)
				v_u_5(v21, "RushNextSpecial", "SPECIAL / " .. v19.special .. ": " .. v19.desc, 238, 104, 522, 54, 15, v_u_4.gold)
				v_u_5(v21, "RushNextReward", "BEAT IT / +" .. v_u_1.BattleGems(p_u_13.p, (v15.pile or 0) + v_u_1.Rush.Rewards[v_u_14.wave + 1]) - v_u_1.BattleGems(p_u_13.p, v15.pile or 0) .. " GEMS", 238, 168, 522, 24, 17, v_u_4.cyan)
				local v23 = v_u_5
				local v24 = v_u_2.Integer
				local v25 = v_u_1.BattleGems
				local v26 = p_u_13.p
				local v27 = (v15.pile or 0) * v_u_16.loseKeep
				local v28 = v24(v25(v26, (math.floor(v27))))
				local v29 = v_u_16.healBetween * 100
				v23(v20, "RushChoiceRisk", "BANK NOW: KEEP THE WHOLE PILE. FALL NEXT FIGHT: KEEP " .. v28 .. " GEMS. CONTINUE: SURVIVORS HEAL " .. math.floor(v29) .. "%.", 30, 376, 780, 50, 16, v_u_4.silver)
				local function v_u_30() -- name: closeChoice
					-- upvalues: (copy) p_u_13
					if p_u_13.modalPage == "rush_choice" then
						p_u_13:Close()
					end
				end
				v_u_6(v20, "RushBank", "QUIT & BANK", 30, 438, 376, 62, function()
					-- upvalues: (copy) p_u_13, (copy) v_u_30
					p_u_13:Request("Choose", {
						["choice"] = "bank"
					}, v_u_30)
				end, v_u_4.gold, 23)
				v_u_6(v20, "RushContinue", "CONTINUE", 434, 438, 376, 62, function()
					-- upvalues: (copy) p_u_13, (copy) v_u_30
					p_u_13:Request("Choose", {
						["choice"] = "continue"
					}, v_u_30)
				end, v_u_4.green, 23)
				v_u_6(v20, "RushAutoContinue", "AUTO CONTINUE: " .. (v15.auto == false and "OFF" or "ON"), 30, 512, 376, 40, function()
					-- upvalues: (copy) p_u_13
					p_u_13:Request("Setting", {
						["key"] = "rushAuto",
						["value"] = nil,
						["value"] = not p_u_13.p.settings.rushAuto
					}, function()
						-- upvalues: (ref) p_u_13
						p_u_13:RushChoice()
					end)
				end, v15.auto == false and v_u_4.line or v_u_4.orange, 16)
				local v_u_31 = v_u_5(v20, "RushChoiceTimer", "", 434, 512, 376, 40, 17, v_u_4.gold)
				task.spawn(function()
					-- upvalues: (copy) v_u_31, (copy) p_u_13, (copy) v_u_14, (copy) v_u_16
					while v_u_31.Parent and (p_u_13.b and (p_u_13.b.id == v_u_14.id and p_u_13.b.choice)) do
						local v32 = p_u_13.b.rush or {}
						local v33 = v_u_31
						local v34 = v32.choiceLeft or v_u_16.choiceTimeout
						v33.Text = "NO ANSWER IN " .. math.ceil(v34) .. "s = " .. (v32.auto == false and "BANK" or "CONTINUE")
						task.wait(0.2)
					end
					if v_u_31.Parent and p_u_13.modalPage == "rush_choice" then
						p_u_13:Close()
					end
				end)
			end
		end
		function p8.RushResult(p_u_35) -- name: RushResult
			-- upvalues: (ref) v_u_3, (ref) v_u_5, (ref) v_u_4, (ref) v_u_2, (ref) v_u_1, (ref) v_u_7, (ref) v_u_6
			local v36 = p_u_35.result
			if v36 and v36.mode == "rush" then
				local v37 = v36.reward or {}
				local v38 = v36.win
				if v38 then
					local v39 = p_u_35.b
					if v39 then
						v39 = p_u_35.b.banked
					end
					v38 = not v39
					if v38 then
						v38 = v36.wave == 10
					end
				end
				local v40 = v_u_3.Page(p_u_35, v38 and "RUSH CLEARED!" or (v36.win and "RUSH BANKED" or "RUSH ENDED"), 800, 560)
				p_u_35.modalPage = "rush_result"
				local v41 = v_u_3.FirstEntry
				local v42 = "result_"
				local v43 = p_u_35.b
				if v43 then
					v43 = p_u_35.b.id
				end
				local v44 = v41(v40, v42 .. tostring(v43))
				if v44 and p_u_35.audio then
					p_u_35.audio:Play(v36.win and "reward" or "error")
				end
				v_u_5(v40, "RushResultReached", "BOSSES DEFEATED " .. (p_u_35.b and p_u_35.b.rush and (p_u_35.b.rush.cleared or 0) or 0) .. " / 10", 30, 48, 740, 36, 26, v_u_4.gold)
				local v45 = v_u_5(v40, "RushResultGems", "+" .. v_u_2.Integer(v37.gems or 0) .. " GEMS", 30, 112, 740, 56, 42, v_u_4.cyan)
				if v44 then
					v_u_3.EnterArt(v45, 0, 14)
				end
				if v37.firstClear or ((v37.crest or 0) + (v37.crestDrops or 0) > 0 or (v37.ore or 0) > 0) then
					v_u_5(v40, "RushResultMaterials", (v37.firstClear and "FIRST CLEAR / " or "") .. "+" .. (v37.crest or 0) + (v37.crestDrops or 0) .. " CREST TOKENS / +" .. (v37.ore or 0) .. " ORE", 30, 180, 740, 38, 19, v_u_4.gold)
				end
				local v46 = v_u_5
				local v47 = "RushResultMessage"
				local v48 = v37.runMs and (v37.personalBest and "PERSONAL BEST  /  " or "FULL CLEAR  /  ") .. string.format("%.2f SEC", v37.runMs / 1000) .. "  /  SEE SPEEDRUNS"
				if not v48 then
					if v36.win then
						v48 = "Every gem you banked is now in your inventory."
					else
						local v49 = (v37.kept or 0.5) * 100
						v48 = "Defeat kept " .. math.floor(v49) .. "% of this run\'s gem pile. Your previous gems are safe."
					end
				end
				v46(v40, v47, v48, 30, 240, 740, 65, 20, v_u_4.silver)
				local v50 = v_u_2.Scroll(v40, 30, 320, 740, 88, 0)
				v50.Name = "RushRunLoot"
				v50.ScrollingDirection = Enum.ScrollingDirection.X
				local v51
				if (v37.beastEgg or 0) > 0 then
					local v_u_52 = v_u_2.EggTile(v50, "beast", 0, 0, 82)
					v_u_5(v50, "RushBeastEggReward", "+1 BEAST EGG\nHATCH IN PETS", 92, 10, 216, 62, 20, v_u_4.gold)
					task.spawn(function()
						-- upvalues: (copy) v_u_52
						local v53 = 0
						while v_u_52.Parent do
							v53 = v53 + 1
							v_u_52.Rotation = ({
								-5,
								5,
								-2,
								0
							})[(v53 - 1) % 4 + 1]
							task.wait(0.16)
						end
					end)
					v51 = 316
				else
					v51 = 0
				end
				for v54, v55 in ipairs(v37.gear or {}) do
					local v56 = v_u_1.GearById[v55.def]
					if not v56 then
						continue
					end
					local v57 = v_u_7(v50, "RushLoot" .. v54, v51, 4, 76, 76, Color3.fromHex(v_u_1.GearTier(v56).color))
					local _, v58 = v_u_2.GearArt(v57, v56, 2, 2, 60)
					v_u_2.Tooltip(v58, v56.name .. " +" .. (v55.level or 0) .. " / GRADE " .. v_u_1.Grade(v55.q) .. "\nAlready in your inventory or gear storage.", 330, 120)
					v51 = v51 + 86
				end
				v50.CanvasSize = UDim2.fromOffset(v51, 0)
				v_u_5(v40, "RushResultCombat", "DAMAGE " .. v_u_2.Number(v36.damage) .. " / TIME " .. v36.time .. "s", 30, 420, 740, 30, 19, v_u_4.muted)
				v_u_6(v40, "RushResultMap", "BOSS RUSH", 30, 474, 352, 60, function()
					-- upvalues: (copy) p_u_35
					p_u_35:Rush()
				end, v_u_4.orange, 22)
				v_u_6(v40, "RushResultModes", "SELECT MODE", 410, 474, 360, 60, function()
					-- upvalues: (copy) p_u_35
					p_u_35:Modes()
				end, v_u_4.blue, 22)
			end
		end
	end
}
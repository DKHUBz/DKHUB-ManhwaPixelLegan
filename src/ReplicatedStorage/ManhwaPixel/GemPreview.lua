-- Path : ReplicatedStorage.ManhwaPixel.GemPreview
local v_u_1 = require(script.Parent.GemCredit)
local v_u_2 = require(script.Parent.FriendPlay)
return function(p_u_3)
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	function p_u_3.BattleGems(p4, p5, p6, p7, p8, p9) -- name: BattleGems
		-- upvalues: (ref) v_u_1, (copy) p_u_3, (ref) v_u_2
		local v10 = v_u_1.combat
		local v11 = p7 or (script.Parent:GetAttribute("BattleGemScale") or 1)
		local v12 = p6 or (p4.gemFriendPct or 0)
		local v13 = p_u_3.ActiveDish(p4, p8 or p_u_3.SummonNow())
		return v10(p4, p5, v11, v12, v13 and v13.gemPct or 0, v_u_2.Boost, p9)
	end
	function p_u_3.GemBonusLabel(p14, p15) -- name: GemBonusLabel
		-- upvalues: (ref) v_u_1, (copy) p_u_3, (ref) v_u_2
		if v_u_1.pending(p14, "blue2") or not p15 and v_u_1.pending(p14, "vip") then
			return "..."
		end
		local v16 = p_u_3.BlueGems(p14, 1)
		if not p15 then
			local v17 = (script.Parent:GetAttribute("BattleGemScale") or 1) * (p_u_3.HasPass(p14, "vip") and 1.25 or 1)
			local v18 = p14.gemFriendPct or 0
			local v19 = v_u_2.Cap
			local v20 = v17 * (math.clamp(v18, 0, v19) / 100 + 1)
			local v21 = p_u_3.ActiveDish(p14, (p_u_3.SummonNow()))
			v16 = v16 * (v20 * (1 + (v21 and v21.gemPct or 0) / 100))
		end
		local v22 = string.format("%.4f", (v16 - 1) * 100):gsub("0+$", ""):gsub("%.$", "")
		return (v16 >= 1 and "+" or "") .. v22 .. "%"
	end
	function p_u_3.SingleWinGems(p23, p24) -- name: SingleWinGems
		-- upvalues: (copy) p_u_3
		local v25 = p_u_3.WaveGems({
			["mode"] = nil,
			["wave"] = 1,
			["waveBoss"] = nil,
			["mode"] = p24,
			["waveBoss"] = p24 == "element"
		})
		return p_u_3.BattleGems(p23, v25) + p_u_3.BattleGems(p23, p_u_3.SingleWaveWins[p24].gems - v25)
	end
	function p_u_3.ExtraBossGems(p26, p27) -- name: ExtraBossGems
		-- upvalues: (copy) p_u_3
		local v28 = p_u_3.WaveGems(p27)
		return p_u_3.BattleGems(p26, v28) - p_u_3.BattleGems(p26, v28 - p_u_3.BossWaveBonus(p27))
	end
	function p_u_3.StoryGemTotal(p29, p30, p31, p32) -- name: StoryGemTotal
		-- upvalues: (copy) p_u_3
		local v33 = p_u_3.BattleGems(p29, p32.gems)
		local v34 = p32.ore
		local v35 = (p29.story[p31 .. ":" .. p30] or 0) == 0
		for v36 = 1, 3 do
			local _, v37 = p_u_3.StoryLineup(p30, v36)
			v33 = v33 + p_u_3.BattleGems(p29, p_u_3.WaveGems({
				["mode"] = "story",
				["diff"] = nil,
				["wave"] = nil,
				["waveBoss"] = nil,
				["diff"] = p31,
				["wave"] = v36,
				["waveBoss"] = v37
			}))
			v34 = v34 + p_u_3.StoryWaveOre(v35, v37)
		end
		return v33, v34
	end
	function p_u_3.DungeonGemTotal(p38, p39) -- name: DungeonGemTotal
		-- upvalues: (copy) p_u_3
		local v40 = p39 > 2
		local v41 = p_u_3.BattleGems(p38, v40 and p_u_3.RiftGems(p39 - 2) or p_u_3.DungeonTiers[p39].gems)
		for v42 = 1, 20 do
			local v43 = v40 and p_u_3.RiftGems(p39 - 2, v42) or p_u_3.WaveGems({
				["mode"] = "dungeon",
				["diff"] = nil,
				["wave"] = nil,
				["waveBoss"] = nil,
				["diff"] = p39,
				["wave"] = v42,
				["waveBoss"] = v42 % 5 == 0
			})
			v41 = v41 + p_u_3.BattleGems(p38, v43)
		end
		return v41
	end
	function p_u_3.RaidGemQuote(p44, p45, p46, p47) -- name: RaidGemQuote
		-- upvalues: (copy) p_u_3
		local v48 = p_u_3.Raid.Gems(p45, p46)
		local v49 = p_u_3.BattleGems
		local v50 = v48 * (p47 or 100) / 100
		return v49(p44, (math.round(v50)))
	end
	local function v_u_61(p51, p52) -- name: signature
		-- upvalues: (ref) v_u_1, (copy) p_u_3
		if p52 then
			local v53
			if v_u_1.pending(p51, "blue2") then
				v53 = "?"
			else
				local v54 = p_u_3.BlueGems
				v53 = tostring(v54(p51, 1))
			end
			return v53 .. (p_u_3.HasPass(p51, "vip") and "V" or "")
		end
		local v55 = table.concat
		local v56 = {}
		local v57 = p_u_3.HasPass(p51, "vip") and 1 or 0
		local v58 = p_u_3.BlueGems(p51, 1)
		local v59 = p51.gemFriendPct or 0
		local v60 = p_u_3.ActiveDish(p51, (p_u_3.SummonNow()))
		__set_list(v56, 1, {v57, v58, v59, v60 and v60.gemPct or 0, script.Parent:GetAttribute("BattleGemScale") or 1, (p51.entitlements or {}).gemChecking and 1 or 0})
		return v55(v56, "/")
	end
	function p_u_3.WatchGemPreview(p62, p63, p64) -- name: WatchGemPreview
		-- upvalues: (copy) v_u_61
		if p62.overlay and p62.p then
			p62.gemPreview = {
				["layer"] = nil,
				["page"] = nil,
				["redraw"] = nil,
				["fixed"] = nil,
				["key"] = nil,
				["nextCheck"] = 0,
				["layer"] = p62.overlay,
				["page"] = p62.modalPage,
				["redraw"] = p63,
				["fixed"] = p64,
				["key"] = v_u_61(p62.p, p64)
			}
		end
	end
	function p_u_3.TickGemPreview(p_u_65) -- name: TickGemPreview
		-- upvalues: (copy) v_u_61
		local v_u_66 = p_u_65.gemPreview
		if v_u_66 then
			if v_u_66.layer == p_u_65.overlay and (v_u_66.layer.Parent and v_u_66.page == p_u_65.modalPage) then
				if p_u_65.p and (not p_u_65.busy and v_u_66.nextCheck <= os.clock()) then
					v_u_66.nextCheck = os.clock() + 0.35
					local v67 = v_u_61(p_u_65.p, v_u_66.fixed)
					if v_u_66.key ~= v67 then
						v_u_66.key = v67
						task.defer(function()
							-- upvalues: (copy) p_u_65, (copy) v_u_66
							if p_u_65.gemPreview == v_u_66 and (v_u_66.layer == p_u_65.overlay and (v_u_66.layer.Parent and v_u_66.page == p_u_65.modalPage)) then
								v_u_66.redraw()
							end
						end)
					end
				end
			else
				p_u_65.gemPreview = nil
				return
			end
		else
			return
		end
	end
end
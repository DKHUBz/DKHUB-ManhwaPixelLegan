-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Session
return {
	["new"] = function(p_u_1, p_u_2, p_u_3, p_u_4, p_u_5, p_u_6, p7, p8, p_u_9) -- name: new
		local v_u_10 = {}
		local v_u_11 = p_u_9.clock or os.time
		local v_u_12 = p_u_6.scheduled(p_u_9)
		local v_u_13 = p_u_9.rewardRng or Random.new()
		local v_u_14 = p_u_9.statRng or Random.new()
		local v_u_15 = p_u_9.bonusRng or Random.new()
		local v_u_16 = {}
		if p7 and (p8 and not p8.nyGate) then
			p7.bind(p8, p_u_5, v_u_12, v_u_11)
		end
		v_u_10.rules = v_u_12
		function v_u_10.available() -- name: available
			-- upvalues: (ref) v_u_12, (copy) p_u_6, (copy) p_u_9, (copy) v_u_10, (copy) v_u_11
			if not v_u_12 then
				v_u_12 = p_u_6.scheduled(p_u_9)
				v_u_10.rules = v_u_12
			end
			local v17
			if v_u_12 == nil then
				v17 = false
			else
				v17 = v_u_12.active(v_u_11())
			end
			return v17
		end
		local function v_u_24(p18) -- name: deliver
			-- upvalues: (copy) p_u_1
			local v19 = p18.nyPendingGear
			if not v19 then
				return 0
			end
			p18.gearStorage = p18.gearStorage or {}
			local v20 = 0
			while #v19 > 0 and p_u_1.HasGearRoom(p18) do
				local v21 = v19[1]
				local v22 = not p18.gear[v21.uid]
				if v22 then
					v22 = not p18.gearStorage[v21.uid]
				end
				assert(v22, "duplicate pending gear")
				local v23
				if p_u_1.GearCounts(p18) < p_u_1.GearCapacity(p18) then
					v23 = p18.gear
				else
					v23 = p18.gearStorage
				end
				v23[v21.uid] = v21
				table.remove(v19, 1)
				v20 = v20 + 1
			end
			if #v19 == 0 then
				p18.nyPendingGear = nil
			end
			return v20
		end
		function v_u_10.refresh(p25) -- name: refresh
			-- upvalues: (copy) p_u_1, (copy) v_u_24
			if not (p25.nyPendingGear and p_u_1.HasGearRoom(p25)) then
				return p25, 0
			end
			local v26 = p_u_1.DeepCopy(p25)
			local v27 = v_u_24(v26)
			v26.revision = v26.revision + 1
			return v26, v27
		end
		function v_u_10.start(p28, p29, p30) -- name: start
			-- upvalues: (copy) v_u_10, (copy) p_u_4, (copy) v_u_16, (copy) p_u_1, (copy) p_u_2, (copy) p_u_9, (copy) p_u_5
			if not v_u_10.available() then
				return nil, "closed"
			end
			if type(p29) ~= "number" or (p29 % 1 ~= 0 or not p_u_4.tiers[p29]) then
				return nil, "invalid tier"
			end
			if v_u_16[p28.userId] then
				return nil, "already fighting"
			end
			local v31, v32 = p_u_1.ValidateTeam(p28, "raid")
			if not v31 then
				return nil, v32
			end
			if #p28.teams[p28.teamSlot] ~= 4 then
				return nil, "need four"
			end
			local v33 = p_u_1.DeepCopy(p28)
			local v34 = p_u_4.new(p_u_2, v33, p29, p30, p_u_9.dialClock)
			if not v34.nyItems then
				p_u_5.bind(v34, p_u_1)
			end
			local v35 = {
				["b"] = v34,
				["roster"] = v33,
				["id"] = (p28.nyLastHour and (p28.nyLastHour.run or 0) or 0) + 1
			}
			v_u_16[p28.userId] = v35
			return v35
		end
		function v_u_10.tap(p36, p37, p38) -- name: tap
			-- upvalues: (copy) v_u_11, (copy) v_u_16, (ref) v_u_12, (copy) p_u_4
			local v39 = v_u_11()
			if not p37 or (v_u_16[p36.userId] ~= p37 or (not v_u_12.active(v39) or p37.b.done)) then
				return false, "inactive"
			end
			local v40, v41 = p_u_4.request(p37.b, p38)
			if p37.b.done then
				p37.finished = v39
			end
			return v40, v41
		end
		function v_u_10.advance(p42, p43, p44) -- name: advance
			-- upvalues: (copy) v_u_16, (copy) v_u_11, (ref) v_u_12
			if not p43 or v_u_16[p42.userId] ~= p43 then
				return false, "invalid battle"
			end
			if p43.b.done then
				return false, "finished"
			end
			local v45 = v_u_11()
			if v_u_12.active(v45) then
				p43.b:Step(p44, p43.roster)
				if p43.b.done then
					p43.finished = v45
				end
				return true
			end
			p43.b:Finish(false)
			p43.expired = true
			p43.finished = v45
			return false, "closed"
		end
		function v_u_10.cancel(p46, p47) -- name: cancel
			-- upvalues: (copy) v_u_16
			if p47 and v_u_16[p46.userId] == p47 then
				v_u_16[p46.userId] = nil
			end
		end
		local function v_u_57(p48, p49) -- name: grant
			-- upvalues: (copy) p_u_5, (copy) p_u_1, (copy) p_u_3, (copy) v_u_14
			if p49 ~= "hero" then
				local v50, v51
				if p_u_1.HasGearRoom(p48) then
					local v52, v53, v54
					v50, v52, v53, v54 = p_u_3.AddGear(p48, p_u_5[p49], v_u_14, {
						["keep"] = true
					})
					local v55
					if v50 then
						v55 = not v53
					else
						v55 = v50
					end
					assert(v55)
					v51 = v54 and "storage" or "bag"
				else
					v50 = p_u_3.GearRoll(p48, p_u_5[p49], v_u_14)
					p48.nyPendingGear = p48.nyPendingGear or {}
					local v56 = p48.nyPendingGear
					table.insert(v56, v50)
					v51 = "pending"
				end
				return {
					["def"] = v50.def,
					["uid"] = v50.uid,
					["where"] = v51,
					["quality"] = v50.q
				}
			end
			p48.fighterItems = p48.fighterItems or {}
			p48.fighterItems[p_u_5.hero] = (p48.fighterItems[p_u_5.hero] or 0) + 1
			return {
				["def"] = nil,
				["sealed"] = true,
				["quantity"] = 1,
				["where"] = "fighters",
				["def"] = p_u_5.hero
			}
		end
		local v_u_58 = {
			["ore"] = "ore",
			["crest"] = "crestTokens",
			["elementkey"] = "elementKeys"
		}
		local v_u_59 = {
			["scroll_m"] = "m",
			["scroll_l"] = "l"
		}
		local function v_u_65(p60, p61) -- name: grantBonus
			-- upvalues: (copy) v_u_59, (copy) v_u_58
			if p61.def == "elementkey" and (p60.elementKeys or 0) + p61.quantity > 1000000 then
				p61.def = "scroll_l"
				p61.quantity = 1
				p61.keyFull = true
			end
			local v62 = v_u_59[p61.def]
			if v62 then
				p60.scrolls = p60.scrolls or {
					["s"] = 0,
					["m"] = 0,
					["l"] = 0
				}
				p60.scrolls[v62] = (p60.scrolls[v62] or 0) + p61.quantity
			else
				local v63 = v_u_58[p61.def]
				local v64 = assert(v63, "unknown event reward")
				p60[v64] = (p60[v64] or 0) + p61.quantity
			end
		end
		function v_u_10.settle(p66, p67) -- name: settle
			-- upvalues: (copy) v_u_16, (ref) v_u_12, (copy) v_u_13, (copy) p_u_6, (copy) v_u_15, (copy) p_u_1, (copy) v_u_24, (copy) v_u_57, (copy) v_u_65
			if not p67 or v_u_16[p66.userId] ~= p67 then
				return nil, "invalid battle"
			end
			local v68 = p67.b
			if not (v68.done and p67.finished) then
				return nil, "unfinished"
			end
			local v69 = v68.ny
			if p67.expired then
				v_u_16[p66.userId] = nil
				return nil, "closed"
			end
			if p67.id ~= (p66.nyLastHour and (p66.nyLastHour.run or 0) or 0) + 1 then
				return nil, "stale result"
			end
			if v68.win and (v69.hits ~= 3 or (v69.index ~= 4 or (v68.chief.hp > 0 or (v68.timedOut or v68.time > v69.cfg.limit + 1e-6)))) then
				return nil, "invalid victory"
			end
			if not p67.rolled then
				local v70, v71 = v_u_12.roll(p67.finished, p66.nyLastHour and (p66.nyLastHour.run or 0) or 0, p67.id, v69.tier, v68.win == true, v69.index - 1, v69.errors, v_u_13)
				if not v70 then
					return nil, v71
				end
				v70.bonus = p_u_6.pickBonus(v70.row, v_u_15)
				p67.rolled = v70
			end
			local v72 = p_u_1.DeepCopy(p67.rolled)
			local v73 = p_u_1.DeepCopy(p66)
			v_u_24(v73)
			v72.drops = {}
			for _, v74 in ipairs(v72.items) do
				local v75 = v72.drops
				local v76 = v_u_57(v73, v74)
				table.insert(v75, v76)
			end
			if v72.bonus then
				v_u_65(v73, v72.bonus)
				local v77 = v72.drops
				local v78 = v72.bonus
				table.insert(v77, v78)
				v72.bonus = nil
			end
			v73.nyLastHour = {
				["run"] = v72.run
			}
			v73.revision = v73.revision + 1
			v_u_16[p66.userId] = nil
			return v73, v72
		end
		return v_u_10
	end
}
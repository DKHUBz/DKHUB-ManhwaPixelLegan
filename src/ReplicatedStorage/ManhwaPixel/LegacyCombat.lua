-- Path : ReplicatedStorage.ManhwaPixel.LegacyCombat
local v_u_1 = require(script.Parent.GameData)
return {
	["Special"] = function(p_u_2, p_u_3, p4, p_u_5) -- name: Special
		-- upvalues: (copy) v_u_1
		local v6 = p_u_3.key or p_u_3.copiedKey
		local v7 = v_u_1.Kit(v6, p_u_3.awake)
		local v8
		if v7 then
			v8 = v7.legacyRework
		else
			v8 = v7
		end
		local v9 = "Missing legacy skill: " .. tostring(v6)
		assert(v8, v9)
		p_u_3.busy = p_u_2.time + v7.specialDuration
		local v10 = p_u_3.nextAt
		local v11 = p_u_3.busy + 0.1
		p_u_3.nextAt = math.max(v10, v11)
		local function v16(p12, p13, p14) -- name: area
			-- upvalues: (copy) p_u_2, (copy) p_u_3, (copy) p_u_5
			for _, v15 in ipairs(p_u_2:Living(3 - p_u_3.side)) do
				p_u_2:Schedule(p_u_3, v15, p12, p13 * p_u_5, true, "legacy_" .. (p14 or "hit"), false)
				p_u_2.queue[#p_u_2.queue].power = p_u_5
			end
		end
		local function v20(p17, p18) -- name: team
			-- upvalues: (copy) p_u_2, (copy) p_u_3, (copy) p_u_5
			for _, v19 in ipairs(p_u_2:Living(p_u_3.side)) do
				p_u_2:Schedule(p_u_3, v19, p17, 0 * p_u_5, true, "legacy_" .. (p18 or "hit"), false)
				p_u_2.queue[#p_u_2.queue].power = p_u_5
			end
		end
		if v6 == "reader" then
			v16(0.48, 0, "reader")
			p_u_2:Schedule(p_u_3, p_u_3, 0.48, 0 * p_u_5, true, "legacy_reader_self", false)
			p_u_2.queue[#p_u_2.queue].power = p_u_5
			if p_u_3.awake then
				v20(0.72, "reader_team")
				return
			end
		else
			if v6 == "squire" then
				v20(0.55, "guard")
				p_u_2:Schedule(p_u_3, p_u_3, 0.55, 0 * p_u_5, true, "legacy_taunt", false)
				p_u_2.queue[#p_u_2.queue].power = p_u_5
				return
			end
			if v6 == "healer" then
				local v21 = p_u_2:Living(p_u_3.side)
				local v22 = v21[1]
				for _, v23 in ipairs(v21) do
					if v23.hp / v23.maxHp >= v22.hp / v22.maxHp then
						continue
					end
					v22 = v23
				end
				v20(0.6, "heal")
				if p_u_3.awake and v22 then
					p_u_2:Schedule(p_u_3, v22, 0.82, 0 * p_u_5, true, "legacy_healer_haste", false)
					p_u_2.queue[#p_u_2.queue].power = p_u_5
					return
				end
			else
				if v6 == "blade" then
					if p_u_3.awake then
						for _, v24 in ipairs({
							0.44,
							0.62,
							0.8,
							0.98
						}) do
							p_u_2:Schedule(p_u_3, p4, v24, 0.65 * p_u_5, true, "legacy_hit", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
						end
						v16(1.2, 0.8, "armor")
					else
						v16(0.48, 1.1)
						v16(0.8, 1.1, "armor")
					end
				end
				if v6 == "strategist" then
					v20(0.5, "haste")
					p_u_2:Schedule(p_u_3, p4, 0.7, 0 * p_u_5, true, "legacy_freeze", true)
					p_u_2.queue[#p_u_2.queue].power = p_u_5
					if p_u_3.awake then
						p_u_2:Schedule(p_u_3, p4, 0.9, 1.4 * p_u_5, true, "legacy_hit", true)
						p_u_2.queue[#p_u_2.queue].power = p_u_5
						return
					end
				else
					if v6 == "waveborn" then
						if p_u_3.awake then
							v16(0.5, 0.4, "slow")
							v16(0.64, 0.4, "slow")
							v16(0.78, 0.4, "slow")
							v16(0.92, 0.4, "slow")
							v16(1.06, 0.4, "slow")
							v16(1.2000000000000002, 0.4, "slow")
							v16(1.4, 0.8, "slow")
						else
							for _, v25 in ipairs({ 0.55, 0.8, 1.05 }) do
								v16(v25, 0.75, "slow")
							end
						end
					end
					if v6 == "regressor" then
						if p_u_3.awake then
							for _, v26 in ipairs({ 0.5, 0.8, 1.1 }) do
								p_u_2:Schedule(p_u_3, p4, v26, 1.3333333333333333 * p_u_5, true, "legacy_execute", true)
								p_u_2.queue[#p_u_2.queue].power = p_u_5
							end
						else
							p_u_2:Schedule(p_u_3, p4, 0.65, 3.5 * p_u_5, true, "legacy_execute", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
						end
					end
					if v6 == "beast" then
						if p_u_3.awake then
							for _, v27 in ipairs({ 0.5, 0.75, 1 }) do
								p_u_2:Schedule(p_u_3, p4, v27, 1.1 * p_u_5, true, "legacy_beast", true)
								p_u_2.queue[#p_u_2.queue].power = p_u_5
							end
						else
							p_u_2:Schedule(p_u_3, p4, 0.55, 3 * p_u_5, true, "legacy_beast", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
						end
					end
					if v6 == "artisan" then
						if p_u_3.awake then
							for _, v28 in ipairs({ 0.4, 0.56, 0.72 }) do
								p_u_2:Schedule(p_u_3, p4, v28, 0.65 * p_u_5, true, "legacy_hit", true)
								p_u_2.queue[#p_u_2.queue].power = p_u_5
							end
							p_u_2:Schedule(p_u_3, p4, 0.98, 1.4 * p_u_5, true, "legacy_forge", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
							v16(1.18, 0.8)
						else
							p_u_2:Schedule(p_u_3, p4, 0.47, 0.95 * p_u_5, true, "legacy_hit", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
							p_u_2:Schedule(p_u_3, p4, 0.66, 0.95 * p_u_5, true, "legacy_hit", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
							p_u_2:Schedule(p_u_3, p4, 0.85, 0.95 * p_u_5, true, "legacy_forge", true)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
						end
					end
					if v6 == "heiress" then
						if p_u_3.awake then
							for _, v29 in ipairs({ 0.55, 0.8, 1.05 }) do
								v16(v29, 0.7, "burn")
							end
						else
							v16(0.6, 1.8, "burn")
						end
					end
					if v6 == "bulwark" then
						p_u_2:Schedule(p_u_3, p4, 0.65, 2.2 * p_u_5, true, "legacy_stone", true)
						p_u_2.queue[#p_u_2.queue].power = p_u_5
						p_u_2:Schedule(p_u_3, p_u_3, 0.65, 0 * p_u_5, true, "legacy_taunt", false)
						p_u_2.queue[#p_u_2.queue].power = p_u_5
						if p_u_3.awake then
							v16(0.95, 0.8, "slow")
							return
						end
					else
						if v6 == "bloodwing" then
							if p_u_3.awake then
								for _, v30 in ipairs({ 0.44, 0.67, 0.94 }) do
									p_u_2:Schedule(p_u_3, p4, v30, 1 * p_u_5, true, "legacy_hit", true)
									p_u_2.queue[#p_u_2.queue].power = p_u_5
								end
							else
								p_u_2:Schedule(p_u_3, p4, 0.5, 2.8 * p_u_5, true, "legacy_hit", true)
								p_u_2.queue[#p_u_2.queue].power = p_u_5
							end
							p_u_2:Schedule(p_u_3, p_u_3, p_u_3.awake and 0.94 or 0.5, 0 * p_u_5, true, "legacy_regen", false)
							p_u_2.queue[#p_u_2.queue].power = p_u_5
							return
						end
						if v6 == "arbiter" then
							if p_u_3.awake then
								p_u_2:Schedule(p_u_3, p4, 0.65, 2.6 * p_u_5, true, "legacy_stone", true)
								p_u_2.queue[#p_u_2.queue].power = p_u_5
								v16(0.95, 1, "slow")
								return
							end
							for _, v31 in ipairs(p_u_2:Living(3 - p_u_3.side)) do
								local v32 = v31 == p4 and "storm_front" or "slow"
								p_u_2:Schedule(p_u_3, v31, 0.65, 1.9 * p_u_5, true, "legacy_" .. (v32 or "hit"), false)
								p_u_2.queue[#p_u_2.queue].power = p_u_5
							end
						end
					end
				end
			end
		end
	end,
	["Impact"] = function(p33, p34, p35, p36) -- name: Impact
		-- upvalues: (copy) v_u_1
		local v37 = p34.kind
		if not v37 or v37:sub(1, 7) ~= "legacy_" then
			return false
		end
		local v38 = v37:sub(8)
		local v39 = p34.power or 1
		local v40 = true
		if v38 == "reader" then
			p33:SkillStatus(p36, "armorbreak", p35, 5, 0.2)
			p33:SkillStatus(p36, "weaken", p35, 5, 0.25)
		elseif v38 == "reader_self" then
			p36.status.despair = nil
			p33:SkillStatus(p36, "shield", p35, 10, 0.2 * v39, true)
		elseif v38 == "reader_team" then
			p33:SkillStatus(p36, "might", p35, 5, 0.15)
			p33:SkillStatus(p36, "shield", p35, 5, 0.1, true)
		elseif v38 == "guard" then
			p33:SkillStatus(p36, "shield", p35, 10, (p35.awake and 0.25 or 0.2) * v39, true)
			if p35.awake then
				p33:SkillStatus(p36, "guard", p35, 4, 0.15)
			end
		elseif v38 == "taunt" then
			p33:SkillStatus(p36, "taunt", p35, 4, 1)
			p33:SkillStatus(p36, "guard", p35, 4, 0.25)
		elseif v38 == "heal" then
			for v41 in pairs(p36.status) do
				if not v_u_1.Statuses[v41].bad then
					continue
				end
				p36.status[v41] = nil
			end
			p33:Heal(p36, p35.atk * 4 * v39 * (1 + 0.15 * (p35.skillRate or 1)) * (p35.skillRate or 1), p35, true)
			p33:SkillStatus(p36, "regen", p35, 5, (p35.awake and 0.045 or 0.035) * v39)
		elseif v38 == "healer_haste" then
			p33:SkillStatus(p36, "haste", p35, 4, 0.2)
		elseif v38 == "haste" then
			p33:SkillStatus(p36, "haste", p35, 5, 0.3 * v39)
			if not (p36.status.seal or p36.status.despair) then
				local v42 = p36.energy + 25 * (p35.skillRate or 1)
				p36.energy = math.min(100, v42)
			end
		elseif v38 == "freeze" then
			p33:SkillStatus(p36, "freeze", p35, 1)
		elseif v38 == "regen" then
			p33:SkillStatus(p36, "regen", p35, 5, p35.awake and 0.05 or 0.04)
		else
			v40 = false
			local v43 = p34.m
			if v38 == "execute" and p36.hp / p36.maxHp < 0.3 then
				v43 = v43 * 2
			end
			local v44 = p33:Damage(p35, p36, v43, true)
			if v38 == "forge" then
				local v45
				if p35 then
					v45 = p35.hp > 0
				else
					v45 = p35
				end
				if v45 then
					p33:SkillStatus(p35, "might", p35, 5, 0.2)
				end
			end
			if v44 ~= nil then
				local v46
				if p36 then
					v46 = p36.hp > 0
				else
					v46 = p36
				end
				if v46 then
					if v38 == "armor" then
						p33:SkillStatus(p36, "armorbreak", p35, 5, 0.2)
					elseif v38 == "slow" or v38 == "storm_front" then
						p33:SkillStatus(p36, "slow", p35, 4, p35.awake and 0.35 or 0.25)
						if v38 == "storm_front" then
							p33:SkillStatus(p36, "stun", p35, 1)
						end
					elseif v38 == "beast" then
						p33:SkillStatus(p36, "bleed", p35, 6, 0.3)
						p33:SkillStatus(p36, "armorbreak", p35, 5, 0.2)
					elseif v38 == "forge" then
						p33:SkillStatus(p36, "armorbreak", p35, 5, 0.2)
					elseif v38 == "burn" then
						p33:SkillStatus(p36, "burn", p35, 5, (p35.awake and 0.15 or 0.12) * v39)
					elseif v38 == "stone" then
						p33:SkillStatus(p36, "stun", p35, 1.2)
					end
				end
			end
		end
		if v40 and (v38 ~= "taunt" and v38 ~= "regen") then
			p33:Event("skill_contact", p35, p36, 0, {
				["support"] = true,
				["visualKind"] = nil,
				["visualKind"] = v38
			})
		end
		return true
	end
}
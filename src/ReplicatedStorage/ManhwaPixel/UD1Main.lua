-- Path : ReplicatedStorage.ManhwaPixel.UD1Main
local v1 = {}
local v_u_2 = game:GetService("RunService")
local v_u_3 = require(script.Parent.HunterPassiveGuide)
local v_u_4 = {
	["front"] = { "SINGLE", "\224\185\128\224\184\155\224\185\137\224\184\178\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167" },
	["all"] = { "AREA", "\224\184\171\224\184\161\224\184\185\224\185\136" },
	["self"] = { "SELF", "\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135" },
	["friend"] = { "1 ALLY", "\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153 1 \224\184\132\224\184\153" },
	["friends"] = { "ALLIES", "\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\163\224\185\136\224\184\167\224\184\161\224\184\151\224\184\181\224\184\161" },
	["pair"] = { "2 ALLIES", "\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153 2 \224\184\132\224\184\153" },
	["party"] = { "TEAM", "\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161" }
}
local v_u_5 = {
	["guard"] = { "Guard", "\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162" },
	["stun"] = { "Stun", "\224\184\170\224\184\149\224\184\177\224\184\153" },
	["might"] = { "ATK up", "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181" },
	["haste"] = { "Haste", "\224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167" },
	["six"] = { "Six buffs", "\224\184\154\224\184\177\224\184\159\224\184\171\224\184\129\224\184\148\224\185\137\224\184\178\224\184\153" },
	["ward"] = { "Invulnerable", "\224\184\132\224\184\135\224\184\129\224\184\163\224\184\176\224\184\158\224\184\177\224\184\153" },
	["focus"] = { "Energy", "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153" },
	["evade"] = { "Evade", "\224\184\171\224\184\165\224\184\154\224\184\171\224\184\165\224\184\181\224\184\129" },
	["crack"] = { "Armor break", "\224\184\165\224\184\148\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176" },
	["slow"] = { "Slow", "\224\184\170\224\185\130\224\184\165\224\184\167\224\185\140" },
	["restore"] = { "ATK up + guard", "\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\129\224\184\165\224\184\176\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162" }
}
local function v_u_41(p6, p7, p8) -- name: details
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_3
	local v9 = p8.ud1Kit
	local v_u_10 = (p6.HunterEffects[p7.r] or {}).skill or 1
	local function v33(p11, p12, p13) -- name: label
		-- upvalues: (ref) v_u_5, (ref) v_u_4, (copy) v_u_10
		local v14 = {}
		local v15 = {}
		for _, v16 in ipairs(p11) do
			local v17 = v16[2]
			if v14[v17] then
				continue
			end
			v14[v17] = true
			local v18 = 0
			local v19 = 0
			local v20 = {}
			for _, v21 in ipairs(p11) do
				if v21[2] ~= v17 then
					continue
				end
				v18 = v18 + (v21[3] or 0)
				v19 = v19 + 1
				local v22 = v21[4]
				if not v22 or (not v_u_5[v22] or table.find(v20, v_u_5[v22][p12])) then
					continue
				end
				local v23 = v_u_5[v22][p12]
				if v22 == "focus" then
					v23 = v23 .. " +" .. v21[6]
				end
				table.insert(v20, v23)
			end
			local v24 = { v_u_4[v17][p12] }
			if v19 > 1 then
				local v25 = "x" .. v19
				table.insert(v24, v25)
			end
			if not p13 then
				if v18 > 0 then
					local v26
					if v17 == "front" then
						v26 = false
					else
						v26 = v17 ~= "all"
					end
					local v27 = v26 and (p12 == 1 and "Heal " or "\224\184\174\224\184\181\224\184\165 ") or ""
					local v28 = v18 * v_u_10 * 1000
					local v29 = math.round(v28) / 10
					local v30 = v27 .. tostring(v29) .. (p12 == 1 and "% ATK" or "% \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181")
					table.insert(v24, v30)
				end
				if #v20 > 0 then
					local v31 = table.concat
					table.insert(v24, v31(v20, " + "))
				end
			end
			local v32 = table.concat
			table.insert(v15, v32(v24, " "))
		end
		return table.concat(v15, " / ")
	end
	local v34, v35, v36, v37, v38, v39, v40
	if p7.role == "healer" then
		p6.EffectDescriptions.HEAL = "\224\184\174\224\184\181\224\184\165"
		v34 = "HEAL"
		if v34 then
			p8.attackType = v34
			v35 = "Every third attack \226\128\162 " .. v9.skill .. " / " .. v33(v9.actions, 1)
			v36 = "\224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \226\128\162 " .. require(script.Parent.UD1Locale).th(v9.skill) .. " / " .. v33(v9.actions, 2)
			p6.EffectDescriptions[v35] = v36
			p8.attackText = v35
			v37 = v33(v9.ultimate, 1, true)
			v38 = v33(v9.ultimate, 2, true)
			p6.EffectDescriptions[v37] = v38
			p8.ultInfo = v37
			v39 = v33(v9.ultimate, 1)
			v40 = v33(v9.ultimate, 2)
			p6.EffectDescriptions[v39] = v40
			p8.specialText = v39
			v_u_3.Set(p6, p7.key, p8, p7 ~= p8)
		else
			p6.EffectDescriptions.SINGLE = "\224\185\128\224\184\155\224\185\137\224\184\178\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
			v34 = "SINGLE"
			p8.attackType = v34
			v35 = "Every third attack \226\128\162 " .. v9.skill .. " / " .. v33(v9.actions, 1)
			v36 = "\224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \226\128\162 " .. require(script.Parent.UD1Locale).th(v9.skill) .. " / " .. v33(v9.actions, 2)
			p6.EffectDescriptions[v35] = v36
			p8.attackText = v35
			v37 = v33(v9.ultimate, 1, true)
			v38 = v33(v9.ultimate, 2, true)
			p6.EffectDescriptions[v37] = v38
			p8.ultInfo = v37
			v39 = v33(v9.ultimate, 1)
			v40 = v33(v9.ultimate, 2)
			p6.EffectDescriptions[v39] = v40
			p8.specialText = v39
			v_u_3.Set(p6, p7.key, p8, p7 ~= p8)
		end
	else
		p6.EffectDescriptions.SINGLE = "\224\185\128\224\184\155\224\185\137\224\184\178\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
		v34 = "SINGLE"
		p8.attackType = v34
		v35 = "Every third attack \226\128\162 " .. v9.skill .. " / " .. v33(v9.actions, 1)
		v36 = "\224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \226\128\162 " .. require(script.Parent.UD1Locale).th(v9.skill) .. " / " .. v33(v9.actions, 2)
		p6.EffectDescriptions[v35] = v36
		p8.attackText = v35
		v37 = v33(v9.ultimate, 1, true)
		v38 = v33(v9.ultimate, 2, true)
		p6.EffectDescriptions[v37] = v38
		p8.ultInfo = v37
		v39 = v33(v9.ultimate, 1)
		v40 = v33(v9.ultimate, 2)
		p6.EffectDescriptions[v39] = v40
		p8.specialText = v39
		v_u_3.Set(p6, p7.key, p8, p7 ~= p8)
		return
	end
end
function v1.Install(p42) -- name: Install
	-- upvalues: (copy) v_u_41
	if not p42.UD1Studio then
		local v43 = require(script.Parent.UD1Roster)
		p42.ReleasedOrder = table.clone(p42.HeroOrder)
		local v44 = {}
		for v45 = 2, 21 do
			local v46 = v43[v45]
			local v47 = assert(v46)
			local v48 = p42.DeepCopy(v47.base)
			local v49 = v48.key
			local v50 = require(script.Parent.UD1Passives).Rarity(v45) == v48.r and v48.ud1Passive == v45 and not v48.passiveStats and (not v48.npcPassiveStats and (v48.r < 6 and not p42.Heroes[v49]))
			if v50 then
				v50 = v47.awake
			end
			local v51 = "UD1 roster conflict " .. v49
			assert(v50, v51)
			v48.limited = table.find(p42.RiftMythics, v49) ~= nil
			p42.Heroes[v49] = v48
			p42.AwakenedKits[v49] = p42.DeepCopy(v47.awake)
			v_u_41(p42, v48, v48)
			v_u_41(p42, v48, p42.AwakenedKits[v49])
			local v52 = p42.HeroOrder
			table.insert(v52, v49)
			table.insert(v44, v49)
		end
		for _, v53 in ipairs(p42.RiftMythics) do
			local v54 = p42.Heroes[v53]
			if v54 then
				if p42.Heroes[v53].r == 4 then
					v54 = p42.Heroes[v53].limited
				else
					v54 = false
				end
			end
			local v55 = "Rift Mythic " .. v53
			assert(v54, v55)
		end
		p42.UD1Studio = table.freeze(v44)
		for _, v56 in ipairs(p42.UPD2Keys) do
			local v57 = p42.Heroes[v56]
			if v57 then
				v57 = not table.find(p42.HeroOrder, v56)
			end
			assert(v57, v56)
			local v58 = p42.HeroOrder
			table.insert(v58, v56)
		end
		require(script.Parent.UD1Equipment).Install(p42)
		require(script.Parent.UD1TrialStore).install(p42)
		require(script.Parent.UD1Combinations).Install(p42)
		require(script.Parent.WinterCatalog).install(p42)
		require(script.Parent.NYLastHour.Install)(p42)
	end
end
local function v_u_61(p59) -- name: teamKey
	local v60 = table.clone(p59)
	table.sort(v60)
	return table.concat(v60, "/")
end
local function v_u_67(p62) -- name: dense
	if type(p62) ~= "table" then
		return false
	end
	local v63 = 0
	for v64, v65 in pairs(p62) do
		if v64 ~= 1 and v64 ~= 2 or (type(v65) ~= "string" or #v65 > 48) then
			return false
		end
		v63 = v63 + 1
	end
	local v66
	if v63 == #p62 and (v63 >= 1 and v63 <= 2) then
		v66 = p62[1] ~= nil
	else
		v66 = false
	end
	return v66
end
local function v_u_76(p68, p69, p70, p71) -- name: read
	-- upvalues: (copy) v_u_67
	local v72
	if p69 then
		v72 = p69.comboPresets
	else
		v72 = p69
	end
	local v73
	if type(v72) == "table" then
		v73 = v72[tostring(p70)]
	else
		v73 = false
	end
	if type(v73) == "table" and (p68.UD1Combinations and (v_u_67(v73.ids) and (p71 and #p71 <= 4))) then
		local v74 = table.clone(p71)
		table.sort(v74)
		if table.concat(v74, "/") == v73.team then
			for _, v75 in ipairs(p71) do
				if p69.heroes[v75] and p68.IsHeroEnabled(v75) then
					continue
				end
				return
			end
			if p68.UD1Combinations.Validate(p71, v73.ids) then
				return v73.ids
			end
		end
	else
		return
	end
end
function v1.Bind(p_u_77) -- name: Bind
	-- upvalues: (copy) v_u_61, (copy) v_u_76, (copy) v_u_67, (copy) v_u_2
	p_u_77.ComboTeamKey = v_u_61
	function p_u_77.ComboPick(p78, p79, p80) -- name: ComboPick
		-- upvalues: (ref) v_u_76, (copy) p_u_77
		local v81 = p79 or p78.teamSlot
		return v_u_76(p_u_77, p78, v81, p80 or p78.teams[v81])
	end
	function p_u_77.ResolvePreset(p82, p83, p84) -- name: ResolvePreset
		-- upvalues: (copy) p_u_77, (ref) v_u_76
		if not p84 then
			p84 = p82.teamSlot
			if p82.teams and p83 ~= p82.teams[p84] then
				for v85 = 1, 6 do
					if p82.teams[v85] ~= p83 then
						continue
					end
					p84 = v85
				end
			end
		end
		return p_u_77.TeamUps.Resolve(p83, v_u_76(p_u_77, p82, p84, p83))
	end
	function p_u_77.CleanPicks(p86) -- name: CleanPicks
		-- upvalues: (copy) p_u_77, (ref) v_u_76
		if p86.comboPresets and p_u_77.UD1Combinations then
			local v87 = {}
			for v88 = 1, 6 do
				local v89 = v_u_76(p_u_77, p86, v88, p86.teams[v88])
				if not v89 then
					continue
				end
				local v90 = tostring(v88)
				local v91 = {}
				local v92 = p86.teams[v88]
				local v93 = table.clone(v92)
				table.sort(v93)
				v91.team = table.concat(v93, "/")
				v91.ids = table.clone(v89)
				v87[v90] = v91
			end
			p86.comboPresets = next(v87) and v87 and v87 or nil
		end
	end
	function p_u_77.SetComboPick(p94, p95) -- name: SetComboPick
		-- upvalues: (copy) p_u_77, (ref) v_u_67
		local v96 = p95.preset
		if not (p_u_77.UD1Studio and p_u_77.CanPreset(p94, v96)) then
			return false, "INVALID TEAM PRESET"
		end
		local v97 = p94.teams[v96]
		if type(v97) == "table" then
			local v98 = p95.team
			local v99 = table.clone(v97)
			table.sort(v99)
			if v98 == table.concat(v99, "/") then
				local v100 = {}
				for _, v101 in ipairs(v97) do
					if v100[v101] or not (p94.heroes[v101] and p_u_77.IsHeroEnabled(v101)) then
						return false, "INVALID TEAM"
					end
					v100[v101] = true
				end
				local v102 = p95.ids
				if p95.auto == true and v102 == nil then
					if p94.comboPresets then
						p94.comboPresets[tostring(v96)] = nil
					end
					return true
				end
				if p95.auto ~= nil or not (v_u_67(v102) and p_u_77.UD1Combinations.Validate(v97, v102)) then
					return false, "INVALID COMBO"
				end
				p94.comboPresets = p94.comboPresets or {}
				local v103 = p94.comboPresets
				local v104 = tostring(v96)
				local v105 = {}
				local v106 = table.clone(v97)
				table.sort(v106)
				v105.team = table.concat(v106, "/")
				v105.ids = table.clone(v102)
				v103[v104] = v105
				return true
			end
		end
		return false, "TEAM CHANGED / SELECT AGAIN"
	end
	function p_u_77.CanTestUD1(p107) -- name: CanTestUD1
		-- upvalues: (copy) p_u_77, (ref) v_u_2
		local v108
		if p_u_77.UD1Studio == nil or (p107 == nil or p107.ud1QA ~= 1) then
			v108 = false
		else
			v108 = v_u_2:IsStudio()
			if v108 then
				v108 = require(script.Parent.StoreScope) == "Studio_v1"
			end
			if v108 then
				if p107.onboarding == nil then
					v108 = false
				else
					v108 = p107.onboarding.done == true
				end
			end
		end
		return v108
	end
	function p_u_77.CollectStudioRoster(p109) -- name: CollectStudioRoster
		-- upvalues: (copy) p_u_77
		if not p_u_77.CanTestUD1(p109) or p109.ud1Collected then
			return false
		end
		for _, v110 in ipairs(p_u_77.UD1Studio) do
			if p109.heroes[v110] then
				continue
			end
			p109.heroes[v110] = {
				["level"] = 60,
				["xp"] = 0,
				["grade"] = 0,
				["copies"] = 0,
				["awake"] = false,
				["gear"] = nil,
				["crest"] = "",
				["bond"] = 1,
				["bondXp"] = 0,
				["gear"] = { "", "" }
			}
			if p_u_77.Heroes[v110].r ~= 4 then
				continue
			end
			local v111 = p109.medals
			local v112 = p109.medals[v110] or 0
			v111[v110] = math.max(1, v112)
		end
		p109.ud1Collected = true
		return true
	end
end
return v1
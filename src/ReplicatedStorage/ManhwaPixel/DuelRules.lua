-- Path : ReplicatedStorage.ManhwaPixel.DuelRules
local v4 = {
	["Available"] = function(p1) -- name: Available
		if not p1 or (p1.tradeRoom or (p1.resumeTicket or (p1.raidRoom or (p1.tx or (p1.receiptBusy or p1.p.tradePending))))) then
			return false
		end
		if p1.p.onboarding and not p1.p.onboarding.done then
			return false
		end
		local v2 = p1.b
		if v2 and (not v2.done and (v2.mode == "guild" or (v2.mode == "rush" or v2.mode == "duel"))) then
			return false
		end
		local v3 = v2 and v2.done
		if v3 then
			v3 = not v2.rewarded
		end
		return not v3
	end
}
local function v_u_16(p5) -- name: swapUnit
	local v6 = p5.id
	if v6 then
		if v6 == "PET" then
			v6 = "RIVALPET"
		elseif v6 == "RIVALPET" then
			v6 = "PET"
		else
			local v7, v8 = string.match(v6, "^([HD])(%d+)$")
			if v7 then
				v6 = (v7 == "H" and "D" or "H") .. v8
			end
		end
	else
		v6 = nil
	end
	p5.id = v6
	p5.side = 3 - p5.side
	local v9 = p5.target
	if v9 then
		if v9 == "PET" then
			v9 = "RIVALPET"
		elseif v9 == "RIVALPET" then
			v9 = "PET"
		else
			local v10, v11 = string.match(v9, "^([HD])(%d+)$")
			if v10 then
				v9 = (v10 == "H" and "D" or "H") .. v11
			end
		end
	else
		v9 = nil
	end
	p5.target = v9
	for _, v12 in pairs(p5.status) do
		local v13 = v12.source
		if v13 then
			if v13 == "PET" then
				v13 = "RIVALPET"
			elseif v13 == "RIVALPET" then
				v13 = "PET"
			else
				local v14, v15 = string.match(v13, "^([HD])(%d+)$")
				if v14 then
					v13 = (v14 == "H" and "D" or "H") .. v15
				end
			end
		else
			v13 = nil
		end
		v12.source = v13
	end
end
function v4.Join(p17, p18) -- name: Join
	-- upvalues: (copy) v_u_16
	for _, v19 in ipairs(p18.units) do
		if v19.side ~= 1 then
			continue
		end
		v_u_16(v19)
		local v20 = p17.units
		table.insert(v20, v19)
	end
	for _, v21 in ipairs(p18.events) do
		if v21.kind == "wave" then
			continue
		end
		local v22 = table.clone(v21)
		p17.seq = p17.seq + 1
		v22.seq = p17.seq
		local v23 = v22.a
		if v23 then
			if v23 == "PET" then
				v23 = "RIVALPET"
			elseif v23 == "RIVALPET" then
				v23 = "PET"
			else
				local v24, v25 = string.match(v23, "^([HD])(%d+)$")
				if v24 then
					v23 = (v24 == "H" and "D" or "H") .. v25
				end
			end
		else
			v23 = nil
		end
		v22.a = v23
		local v26 = v22.t
		if v26 then
			if v26 == "PET" then
				v26 = "RIVALPET"
			elseif v26 == "RIVALPET" then
				v26 = "PET"
			else
				local v27, v28 = string.match(v26, "^([HD])(%d+)$")
				if v27 then
					v26 = (v27 == "H" and "D" or "H") .. v28
				end
			end
		else
			v26 = nil
		end
		v22.t = v26
		local v29 = p17.events
		table.insert(v29, v22)
	end
	p17.rivalPet = p18.pet
	p17.rivalPetShine = p18.petShine
	p17.rivalPetSkin = p18.petSkin
	p17.rivalPetSource = p18.petSource
	if p17.rivalPetSource then
		p17.rivalPetSource.id = "RIVALPET"
		p17.rivalPetSource.side = 2
	end
	p17.rivalDamage = 0
	p17.rivalPeak = 0
	p17.auto = true
	p17.speed = 1
	p17:ApplyTeamOpenings()
end
function v4.GuestSnapshot(p30, p31) -- name: GuestSnapshot
	-- upvalues: (copy) v_u_16
	for _, v32 in ipairs(p30.units) do
		v_u_16(v32)
	end
	for _, v33 in ipairs(p30.events) do
		local v34 = v33.a
		if v34 then
			if v34 == "PET" then
				v34 = "RIVALPET"
			elseif v34 == "RIVALPET" then
				v34 = "PET"
			else
				local v35, v36 = string.match(v34, "^([HD])(%d+)$")
				if v35 then
					v34 = (v35 == "H" and "D" or "H") .. v36
				end
			end
		else
			v34 = nil
		end
		v33.a = v34
		local v37 = v33.t
		if v37 then
			if v37 == "PET" then
				v37 = "RIVALPET"
			elseif v37 == "RIVALPET" then
				v37 = "PET"
			else
				local v38, v39 = string.match(v37, "^([HD])(%d+)$")
				if v38 then
					v37 = (v38 == "H" and "D" or "H") .. v39
				end
			end
		else
			v37 = nil
		end
		v33.t = v37
		local v40 = v33.partner
		if v40 then
			if v40 == "PET" then
				v40 = "RIVALPET"
			elseif v40 == "RIVALPET" then
				v40 = "PET"
			else
				local v41, v42 = string.match(v40, "^([HD])(%d+)$")
				if v41 then
					v40 = (v41 == "H" and "D" or "H") .. v42
				end
			end
		else
			v40 = nil
		end
		v33.partner = v40
		local v43 = v33.third
		if v43 then
			if v43 == "PET" then
				v43 = "RIVALPET"
			elseif v43 == "RIVALPET" then
				v43 = "PET"
			else
				local v44, v45 = string.match(v43, "^([HD])(%d+)$")
				if v44 then
					v43 = (v44 == "H" and "D" or "H") .. v45
				end
			end
		else
			v43 = nil
		end
		v33.third = v43
		if v33.kind == "pet_cast" and v33.pixels then
			for _, v46 in ipairs(v33.pixels) do
				if v46[1] ~= "starfall" then
					continue
				end
				local v47 = v46[2]
				if v47 then
					if v47 == "PET" then
						v47 = "RIVALPET"
					elseif v47 == "RIVALPET" then
						v47 = "PET"
					else
						local v48, v49 = string.match(v47, "^([HD])(%d+)$")
						if v48 then
							v47 = (v48 == "H" and "D" or "H") .. v49
						end
					end
				else
					v47 = nil
				end
				v46[2] = v47
				local v50 = v46[3]
				if v50 then
					if v50 == "PET" then
						v50 = "RIVALPET"
					elseif v50 == "RIVALPET" then
						v50 = "PET"
					else
						local v51, v52 = string.match(v50, "^([HD])(%d+)$")
						if v51 then
							v50 = (v51 == "H" and "D" or "H") .. v52
						end
					end
				else
					v50 = nil
				end
				v46[3] = v50
			end
		end
		if v33.kind ~= "result" or p30.draw then
			continue
		end
		v33.n = p30.win and 0 or 1
	end
	local v53 = p31.rivalDamage or 0
	p30.totalDamage = math.floor(v53)
	local v54 = p31.rivalPeak or 0
	p30.peakDps = math.floor(v54)
	p30.pet = p31.rivalPet
	p30.petShine = p31.rivalPetShine
	local v55 = p31.rivalPetSource
	if v55 then
		v55 = p31.rivalPetSource.beast
	end
	p30.petBeast = v55
	p30.petSkin = p31.rivalPetSkin
	p30.petStats = nil
	local v56 = p31.rivalPetSource
	if v56 then
		local v57 = {
			["id"] = "PET",
			["name"] = nil,
			["pet"] = nil,
			["beast"] = nil,
			["shiny"] = nil,
			["stats"] = nil,
			["name"] = v56.name,
			["pet"] = p31.rivalPet,
			["beast"] = v56.beast,
			["shiny"] = v56.shiny
		}
		local v58 = {
			["dealt"] = nil,
			["taken"] = 0,
			["healed"] = nil,
			["peak"] = nil
		}
		local v59 = v56.dealt
		v58.dealt = math.floor(v59)
		local v60 = v56.healed
		v58.healed = math.floor(v60)
		local v61 = v56.peak
		v58.peak = math.floor(v61)
		v57.stats = v58
		p30.petStats = v57
	end
	if p30.done and not p30.draw then
		p30.win = not p30.win
	end
end
function v4.Result(p62, p63, p64) -- name: Result
	local v65 = p62.draw and true or false or p63 == 1 and p62.win
	if not v65 then
		if p63 == 2 then
			v65 = not p62.win
		else
			v65 = false
		end
	end
	local v66 = p62.draw and "d" or (v65 and "w" or "l")
	local v67 = p63 == 1 and p62.totalDamage or (p62.rivalDamage or 0)
	local v68 = {
		["win"] = nil,
		["draw"] = nil,
		["mode"] = "duel",
		["opponentUserId"] = nil,
		["wave"] = 1,
		["damage"] = nil,
		["reward"] = nil,
		["time"] = nil,
		["win"] = v65,
		["draw"] = p62.draw == true,
		["opponentUserId"] = p64,
		["damage"] = math.floor(v67),
		["reward"] = {
			["gems"] = 0,
			["ore"] = 0
		}
	}
	local v69 = p62.time
	v68.time = math.floor(v69)
	return v66, v68
end
return v4
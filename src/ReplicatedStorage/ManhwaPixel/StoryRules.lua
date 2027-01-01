-- Path : ReplicatedStorage.ManhwaPixel.StoryRules
local v1 = {}
local v_u_2 = require(script.Parent.StoryAtlas)
function v1.Apply(p_u_3) -- name: Apply
	-- upvalues: (copy) v_u_2
	p_u_3.StoryStageCount = #p_u_3.Chapters * 5
	p_u_3.StoryWorldOneEnd = 45
	p_u_3.StoryWorldTwoEnd = 90
	p_u_3.StoryEncounters = v_u_2.maps
	p_u_3.StoryLineup = v_u_2.Lineup
	function p_u_3.StoryCode(p4) -- name: StoryCode
		local v5 = p4 / 5
		return math.ceil(v5) .. "-" .. (p4 - 1) % 5 + 1
	end
	function p_u_3.StoryWaveOre(p6, p7) -- name: StoryWaveOre
		return p6 and (p7 and 8 or 2) or (p7 and 2 or 1)
	end
	local _, v_u_8 = p_u_3.Encounter.Story(1, 1, 1)
	local _, v_u_9 = p_u_3.Encounter.Story(p_u_3.StoryWorldOneEnd + 1, 1, 1)
	function p_u_3.StoryReplayXP(p10, p11, p12) -- name: StoryReplayXP
		-- upvalues: (copy) p_u_3, (copy) v_u_8, (copy) v_u_9
		local _, v13 = p_u_3.Encounter.Story(p10, p11, 1)
		local v14 = v13 - v_u_8
		local v15 = v_u_9 - v_u_8
		local v16 = v14 / math.max(1, v15)
		local v17 = p12 * (math.clamp(v16, 0, 1) * 0.30000000000000004 + 0.7)
		return math.round(v17)
	end
	function p_u_3.StoryRepeatInterval(p18, p19) -- name: StoryRepeatInterval
		return p19 == 1 and (p18 <= 15 and 4 or (p18 <= 35 and 3 or 2)) or (p19 == 2 and 2 or 1)
	end
	function p_u_3.StoryBonus(p20, p21, p22, p23) -- name: StoryBonus
		-- upvalues: (copy) p_u_3
		local v24 = p20 % 5 == 0
		local v25, v26
		if p21 == 1 then
			v25 = "s"
			v26 = p22 and 2 or 1
		elseif p22 then
			v25 = v24 and "l" or "m"
			if v24 then
				v26 = p21 - 1 or p21
			else
				v26 = p21
			end
		else
			v25 = p21 == 2 and "s" or "m"
			v26 = p21 == 3 and 1 or 2
		end
		local v27 = p22 and 1 or p_u_3.StoryRepeatInterval(p20, p21)
		local v28 = ((p23 and p23.storyRepeats or {})[p21 .. ":" .. p20] or 0) % v27 + 1
		local v29 = not p22
		if v29 then
			if p21 == 1 then
				v29 = p20 <= 15
			else
				v29 = false
			end
		end
		local v30 = p20 - 65
		local v31 = p_u_3.StoryStageCount - 65
		local v32 = math.clamp(v30, 0, v31)
		local v33 = {
			["kind"] = v25,
			["count"] = v28 == v27 and v26 and v26 or 0,
			["label"] = ({
				["s"] = "SMALL",
				["m"] = "MEDIUM",
				["l"] = "LARGE"
			})[v25],
			["nextIn"] = v27 - v28 + 1,
			["step"] = v28 % v27
		}
		local v34 = p_u_3.ModeGems
		local v35 = (p22 and 200 or (v29 and 15 or 50)) * p21 * (v32 * 0.02 + 1)
		v33.gems = v34(math.round(v35), "story")
		local v36 = (p22 and 10 or (v29 and 1 or 3)) * p21
		local v37 = v32 / 10
		v33.ore = v36 + math.floor(v37)
		return v33
	end
	function p_u_3.StoryAllowed(p38, p39, p40) -- name: StoryAllowed
		-- upvalues: (copy) p_u_3
		if type(p39) ~= "number" or (p39 % 1 ~= 0 or (p39 < 1 or (p39 > 4 or (type(p40) ~= "number" or (p40 % 1 ~= 0 or (p40 < 1 or p_u_3.StoryStageCount < p40)))))) then
			return false, "INVALID STORY STAGE"
		end
		if (p38.story[p39 .. ":" .. p40] or 0) > 0 then
			return true
		end
		local v41 = p_u_3.StoryWorldTwoEnd < p40 and 3 or (p_u_3.StoryWorldOneEnd < p40 and 2 or 1)
		if p39 == 4 and v41 == 1 then
			return false, "ABYSS IS AVAILABLE IN WORLDS 2 AND 3"
		end
		if v41 == 1 and p39 > 1 then
			local v42 = p39 - 1
			if (p38.story[v42 .. ":" .. 45] or 0) <= 0 then
				return false, "CLEAR 9-5 ON " .. p_u_3.Difficulties[p39 - 1].name
			end
		end
		if v41 == 2 then
			local v43 = p39 == 1 and 3 or p39 - 1
			local v44 = p39 == 1 and 45 or 65
			if (p38.story[v43 .. ":" .. v44] or 0) <= 0 then
				return false, "CLEAR " .. p_u_3.StoryCode(v44) .. " ON " .. p_u_3.Difficulties[v43].name
			end
			if p40 == 46 then
				return true
			end
		elseif v41 == 3 then
			local v45 = p_u_3.StoryWorldTwoEnd
			if (p38.story[p39 .. ":" .. v45] or 0) <= 0 then
				return false, "CLEAR " .. p_u_3.StoryCode(p_u_3.StoryWorldTwoEnd) .. " ON " .. p_u_3.Difficulties[p39].name
			end
			if p39 > 1 then
				local v46 = p39 - 1
				local v47 = p_u_3.StoryStageCount
				if (p38.story[v46 .. ":" .. v47] or 0) <= 0 then
					return false, "CLEAR " .. p_u_3.StoryCode(p_u_3.StoryStageCount) .. " ON " .. p_u_3.Difficulties[p39 - 1].name
				end
			end
		end
		if p40 > 1 then
			local v48 = p40 - 1
			if (p38.story[p39 .. ":" .. v48] or 0) <= 0 then
				return false, "CLEAR " .. p_u_3.StoryCode(p40 - 1) .. " FIRST"
			end
		end
		return true
	end
	function p_u_3.StoryStars(p49, p50, p51) -- name: StoryStars
		local v52 = 0
		for v53 = (p51 - 1) * 5 + 1, p51 * 5 do
			v52 = v52 + (p49.story[p50 .. ":" .. v53] or 0)
		end
		return v52
	end
	function p_u_3.NextStoryStage(p54, p55, p56) -- name: NextStoryStage
		-- upvalues: (copy) p_u_3
		local v57 = p56 + 1
		if p56 == p_u_3.StoryWorldOneEnd then
			if p55 < 3 then
				p55 = p55 + 1
				v57 = 1
			else
				if p55 ~= 3 then
					return nil
				end
				v57 = p_u_3.StoryWorldOneEnd + 1
				p55 = 1
			end
		else
			if p56 == p_u_3.StoryWorldTwoEnd and not p_u_3.StoryAllowed(p54, p55, p56 + 1) then
				for v58 = 1, p55 - 1 do
					for v59 = p_u_3.StoryWorldTwoEnd + 1, p_u_3.StoryStageCount do
						if (p54.story[v58 .. ":" .. v59] or 0) ~= 0 or not p_u_3.StoryAllowed(p54, v58, v59) then
							continue
						end
						return v58, v59
					end
				end
				return nil
			end
			if p56 == p_u_3.StoryStageCount then
				if p55 >= 4 then
					return nil
				end
				p55 = p55 + 1
				v57 = (p54.story[p55 .. ":" .. p_u_3.StoryWorldTwoEnd] or 0) > 0 and p_u_3.StoryWorldTwoEnd + 1 or p_u_3.StoryWorldOneEnd + 1
				while v57 < p_u_3.StoryWorldTwoEnd and (p54.story[p55 .. ":" .. v57] or 0) > 0 do
					v57 = v57 + 1
				end
			end
		end
		if p_u_3.StoryAllowed(p54, p55, v57) then
			return p55, v57
		end
	end
	p_u_3.RaidDifficulties = {
		{
			["id"] = 1,
			["name"] = "NORMAL",
			["gems"] = 200
		},
		{
			["id"] = 3,
			["name"] = "NIGHTMARE",
			["gems"] = 600
		},
		{
			["id"] = 4,
			["name"] = "ABYSS",
			["gems"] = 1500
		}
	}
	function p_u_3.RaidDifficulty(p60) -- name: RaidDifficulty
		-- upvalues: (copy) p_u_3
		for _, v61 in ipairs(p_u_3.RaidDifficulties) do
			if v61.id ~= p60 then
				continue
			end
			return v61
		end
	end
end
return v1
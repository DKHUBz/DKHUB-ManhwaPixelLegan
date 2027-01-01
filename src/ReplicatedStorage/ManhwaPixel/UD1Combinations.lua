-- Path : ReplicatedStorage.ManhwaPixel.UD1Combinations
local v_u_99 = {
	["Install"] = function(p1) -- name: Install
		if p1.UD1Combinations then
			return p1.UD1Combinations
		end
		local v2 = require(script.Parent.UD1ComboBook)
		local v_u_3 = require(script.Parent.UD1ComboEngine)
		local v_u_4 = p1.TeamUps
		local v5 = p1.HighArts
		local v_u_6 = table.clone(v_u_4.List)
		local v_u_7 = v_u_4.Resolve
		local v_u_8 = {
			["List"] = {},
			["ById"] = {},
			["legacy"] = v_u_6
		}
		local v_u_9 = {}
		for _, v10 in ipairs(v2) do
			local v11 = true
			for _, v12 in ipairs(v10.members) do
				if p1.Heroes[v12] then
					continue
				end
				v11 = false
			end
			if not v11 then
				break
			end
			local v13 = not v_u_4.ById[v10.id]
			local v14 = "duplicate UD1 link " .. v10.id
			assert(v13, v14)
			v_u_8.ById[v10.id] = v10
			v_u_4.ById[v10.id] = v10
			v5.linked[v10.id] = true
			local v15 = v_u_8.List
			table.insert(v15, v10)
			local v16 = v_u_4.List
			table.insert(v16, v10)
			v5.Text[v10.name] = v10.th
			v5.Text[v10.name .. "!"] = v10.th .. "!"
		end
		if #v_u_8.List ~= 0 then
			p1.UD1Combinations = v_u_8
			local function v_u_21(p17) -- name: pack
				local v18 = {}
				for _, v19 in ipairs(p17) do
					for _, v20 in ipairs(v19.members) do
						v18[v20] = v19
					end
				end
				return v18, p17
			end
			function v_u_8.Options(p22) -- name: Options
				-- upvalues: (copy) v_u_4
				local v23 = {}
				for _, v24 in ipairs(p22) do
					v23[v24] = true
				end
				local v25 = {}
				local v26 = {}
				for _, v27 in ipairs(v_u_4.List) do
					local v28 = {}
					for _, v29 in ipairs(v27.members) do
						if v23[v29] and not v28[v29] then
							continue
						end
						v30 = false
					end
					local v30 = true
					if not v30 then
						break
					end
					table.insert(v25, v27)
				end
				for v31, v32 in ipairs(v25) do
					table.insert(v26, { v32 })
					if #v32.members ~= 2 then
						continue
					end
					local v33 = v32.members
					local v34 = {}
					for _, v35 in ipairs(v33) do
						v34[v35] = true
					end
					for v36 = v31 + 1, #v25 do
						local v37 = v25[v36]
						if #v37.members ~= 2 then
							continue
						end
						for _, v38 in ipairs(v37.members) do
							if v23[v38] and not v34[v38] then
								continue
							end
							v39 = false
						end
						local v39 = true
						if not v39 then
							break
						end
						table.insert(v26, { v32, v37 })
					end
				end
				return v26
			end
			function v_u_8.Validate(p40, p41) -- name: Validate
				-- upvalues: (copy) v_u_4
				if type(p41) ~= "table" or (#p41 < 1 or (#p41 > 2 or #p40 > 4)) then
					return nil
				end
				local v42 = {}
				for _, v43 in ipairs(p40) do
					v42[v43] = true
				end
				local v44 = {}
				local v45 = {}
				for _, v46 in ipairs(p41) do
					local v47 = v_u_4.ById[v46]
					if not v47 then
						return nil
					end
					for _, v48 in ipairs(v47.members) do
						if v42[v48] and not v44[v48] then
							continue
						end
						v49 = false
					end
					local v49 = true
					if not v49 then
						return nil
					end
					for _, v50 in ipairs(v47.members) do
						v44[v50] = true
					end
					table.insert(v45, v47)
				end
				return v45
			end
			function v_u_8.Pick(p51, p52) -- name: Pick
				-- upvalues: (copy) v_u_8, (copy) v_u_9
				local v53 = game:GetService("RunService"):IsStudio()
				if v53 then
					v53 = script.Parent.Parent == nil
				end
				assert(v53, "private roster only")
				local v54
				if p52 then
					v54 = v_u_8.Validate(p51, p52)
				else
					v54 = p52
				end
				if p52 and not v54 then
					return false
				end
				local v55 = v_u_9
				local v56 = table.clone(p51)
				table.sort(v56)
				v55[table.concat(v56, "/")] = v54
				return true
			end
			function v_u_4.Resolve(p57, p58) -- name: Resolve
				-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_21, (copy) v_u_7, (copy) v_u_6
				local v59 = p58 and v_u_8.Validate(p57, p58)
				if not v59 then
					local v60 = v_u_9
					local v61 = table.clone(p57)
					table.sort(v61)
					v59 = v60[table.concat(v61, "/")]
				end
				if v59 then
					return v_u_21(v59)
				end
				local v62, v63 = v_u_7(p57, v_u_6)
				if #v63 == 2 or #v63 == 1 and (#v63[1].members > 2 or #p57 < 4) then
					return v62, v63
				end
				local v64 = {}
				for _, v65 in ipairs(p57) do
					v64[v65] = true
				end
				local v66 = {}
				local v67 = nil
				for _, v68 in ipairs(v_u_8.List) do
					for _, v69 in ipairs(v68.members) do
						if v64[v69] and not v62[v69] then
							continue
						end
						v70 = false
					end
					local v70 = true
					if not v70 then
						break
					end
					if #v68.members == 2 then
						if #v63 == 1 then
							return v_u_21({ v63[1], v68 })
						end
						table.insert(v66, v68)
					else
						if v67 then
							break
						end
						v67 = v68
					end
				end
				if #v63 > 0 then
					return v62, v63
				end
				if #p57 >= 4 then
					for v71, v72 in ipairs(v66) do
						local v73 = v72.members
						local v74 = {}
						for _, v75 in ipairs(v73) do
							v74[v75] = true
						end
						for v76 = v71 + 1, #v66 do
							local v77 = v66[v76]
							for _, v78 in ipairs(v77.members) do
								if v64[v78] and not v74[v78] then
									continue
								end
								v79 = false
							end
							local v79 = true
							if not v79 then
								break
							end
							return v_u_21({ v72, v66[v76] })
						end
					end
				end
				return v_u_21({ v67 or v66[1] })
			end
			local v_u_80 = v5.ComboName
			local v_u_81 = v5.Link
			local v_u_82 = v5.Pair
			function v5.ComboName(p83) -- name: ComboName
				-- upvalues: (copy) v_u_8, (copy) v_u_80
				return v_u_8.ById[p83] and v_u_8.ById[p83].name or v_u_80(p83)
			end
			function v5.Link(p84, p85) -- name: Link
				-- upvalues: (copy) v_u_8, (copy) v_u_3, (copy) v_u_81
				local v86 = v_u_8.ById[p85.teamUp]
				if v86 then
					return v_u_3.Link(p84, p85, v86)
				else
					return v_u_81(p84, p85)
				end
			end
			function v5.Pair(p87, p88, p89, p90) -- name: Pair
				-- upvalues: (copy) v_u_3, (copy) v_u_82
				if p90.teamCast then
					return v_u_3.Step(p87, p88, p89, p90)
				else
					return v_u_82(p87, p88, p89, p90)
				end
			end
			return v_u_8
		end
	end,
	["Private"] = function(p91) -- name: Private
		-- upvalues: (copy) v_u_99
		local v92 = game:GetService("RunService"):IsStudio()
		if v92 then
			v92 = not p91.Parent
		end
		assert(v92, "run with an isolated clone")
		local v93 = require(p91.GameData)
		local v94 = require(p91.UD1Roster)
		for v95 = 2, 21 do
			local v96 = v94[v95]
			local v97 = v96.base.key
			v93.Heroes[v97] = v93.DeepCopy(v96.base)
			v93.AwakenedKits[v97] = v93.DeepCopy(v96.awake)
			if table.find(v93.HeroOrder, v97) then
				continue
			end
			local v98 = v93.HeroOrder
			table.insert(v98, v97)
		end
		return v93, v_u_99.Install(v93)
	end
}
return v_u_99
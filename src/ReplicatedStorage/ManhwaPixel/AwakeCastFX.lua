-- Path : ReplicatedStorage.ManhwaPixel.AwakeCastFX
local v_u_1 = require(script.Parent.AwakePowerArt)
local v_u_2 = require(script.Parent.AwakeFinisherArt)
local v_u_3 = require(script.Parent.RosterEightVisuals)
local v_u_4 = require(script.Parent.UltimateStance)
local v_u_5 = require(script.Parent.SkillSockets)
local v_u_6 = {}
v_u_6.__index = v_u_6
local v_u_7 = {
	["reader"] = "pages",
	["squire"] = "ward",
	["healer"] = "bloom",
	["blade"] = "cut",
	["strategist"] = "spear",
	["waveborn"] = "fall",
	["regressor"] = "cut",
	["beast"] = "claw",
	["artisan"] = "cut",
	["heiress"] = "rise",
	["bulwark"] = "ground",
	["bloodwing"] = "claw",
	["arbiter"] = "fall",
	["chung"] = "cut",
	["cheon"] = "cut",
	["gongja"] = "cut",
	["lloyd"] = "ground",
	["hansoo"] = "claw",
	["sooyoung"] = "rise",
	["sangah"] = "threads",
	["sage"] = "fall",
	["shadow"] = "cut",
	["thomas"] = "ground",
	["gunhee"] = "rise",
	["jongin"] = "spear",
	["dongsoo"] = "claw",
	["yuri"] = "spear",
	["urek"] = "ground",
	["white"] = "cut",
	["karaka"] = "fall"
}
local v_u_8 = {
	["charge"] = "AwakeHandCharge",
	["release"] = "AwakeWeaponRelease",
	["contact"] = "AwakeSkillImpact",
	["finish"] = "AwakeFinisher"
}
local v_u_9 = {
	["reader"] = true,
	["squire"] = true,
	["healer"] = true
}
local v_u_10 = {
	["gongja"] = true,
	["lloyd"] = true
}
local v_u_11 = {
	["dark"] = Color3.fromRGB(212, 157, 255),
	["water"] = Color3.fromRGB(126, 232, 255),
	["nature"] = Color3.fromRGB(127, 255, 186),
	["light"] = Color3.fromRGB(255, 224, 117),
	["fire"] = Color3.fromRGB(255, 153, 87)
}
local function v_u_17(p12, p13) -- name: handGlint
	local v14 = p12:FindFirstChild("GripGlint")
	if not v14 then
		v14 = Instance.new("Frame")
		v14.Name = "GripGlint"
		v14.BackgroundTransparency = 1
		v14.Size = UDim2.fromScale(1, 1)
		v14.Parent = p12
		for v15 = 1, 3 do
			local v16 = Instance.new("Frame")
			v16.Name = "Spark" .. v15
			v16.BorderSizePixel = 0
			v16.AnchorPoint = Vector2.new(0.5, 0.5)
			v16.Rotation = 45
			v16.Parent = v14
		end
	end
	v14.Visible = true
	v14.Spark1.BackgroundColor3 = p13
	v14.Spark2.BackgroundColor3 = Color3.new(1, 1, 1)
	v14.Spark3.BackgroundColor3 = p13
	return v14
end
local function v_u_25(p18, p19, p20) -- name: impactPoint
	-- upvalues: (copy) v_u_5
	if not (p19 and p19.x) then
		return nil
	end
	local v21 = p19.bodyHeight or 132
	local v22 = math.clamp(v21, 88, 170)
	local v23, v24 = v_u_5.Point(p19, "body")
	if p20 then
		v24 = p19.y - v22 * 0.39
	elseif p18.motion == "ground" then
		v24 = p19.y - v22 * 0.19
	end
	return v23, v24, v22, p19.frame.ZIndex + 3
end
function v_u_6.new(p26, p27) -- name: new
	-- upvalues: (copy) v_u_6
	local v28 = v_u_6
	return setmetatable({
		["parent"] = nil,
		["view"] = nil,
		["active"] = nil,
		["pool"] = nil,
		["casts"] = nil,
		["warmed"] = nil,
		["made"] = 0,
		["parent"] = p26,
		["view"] = p27,
		["active"] = {},
		["pool"] = {},
		["casts"] = {},
		["warmed"] = {}
	}, v28)
end
function v_u_6.NewImage(p29) -- name: NewImage
	if p29.made >= 24 then
		return nil
	end
	local v30 = Instance.new("ImageLabel")
	v30.BackgroundTransparency = 1
	v30.AnchorPoint = Vector2.new(0.5, 0.5)
	v30.ResampleMode = Enum.ResamplerMode.Pixelated
	v30.Visible = false
	v30.Parent = p29.parent
	p29.made = p29.made + 1
	return v30
end
function v_u_6.Image(p31, p32) -- name: Image
	for v33 = #p31.pool, 1, -1 do
		if p31.pool[v33].Image ~= p32 then
			continue
		end
		return table.remove(p31.pool, v33)
	end
	local v34 = table.remove(p31.pool) or p31:NewImage()
	if v34 then
		v34.Image = p32
	end
	return v34
end
function v_u_6.Warm(p35, p36) -- name: Warm
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
	local v37 = v_u_3.Order[p36 - 22]
	local v38 = v37 and v_u_2.Asset(v37)
	if not v38 then
		local v39 = v_u_1.Discharge
		local v40 = p36 / 8
		v38 = v39[math.ceil(v40)]
	end
	if v38 then
		if not p35.warmed[v38] then
			p35.warmed[v38] = true
			local v41 = p35:NewImage()
			if v41 then
				v41.Image = v38
				local v42 = p35.pool
				table.insert(v42, v41)
			end
		end
	else
		return
	end
end
function v_u_6.Add(p43, p44, p45, p46, p47, p48, p49, p50) -- name: Add
	-- upvalues: (copy) v_u_10, (copy) v_u_2, (copy) v_u_1, (copy) v_u_8, (copy) v_u_17
	if (p45 == "contact" or p45 == "release") and #p43.active >= 18 then
		return
	else
		local v51
		if p45 == "finish" then
			v51 = true
		elseif p45 == "contact" then
			if p49 then
				v51 = v_u_10[p44.key]
			else
				v51 = p49
			end
		else
			v51 = false
		end
		local v52 = (p44.custom or v51) and v_u_2.Asset(p44.key, p49)
		if not v52 then
			local v53 = v_u_1.Discharge
			local v54 = p44.index / 8
			v52 = v53[math.ceil(v54)]
		end
		if v52 then
			local v55 = p43:Image(v52)
			if v55 then
				v55.Visible = false
				v55.Name = v_u_8[p45]
				v55:SetAttribute("Hunter", p44.key)
				v55:SetAttribute("Owner", p46)
				v55:SetAttribute("Beneficial", p49 == true)
				local v56 = {
					["image"] = v55,
					["stage"] = p45,
					["unit"] = p46,
					["at"] = p47,
					["duration"] = p48,
					["cast"] = p44,
					["beneficial"] = p49 == true,
					["painted"] = v51
				}
				local v57 = v55:FindFirstChild("GripGlint")
				if p45 == "charge" then
					v56.glint = v_u_17(v55, p44.tint)
				elseif v57 then
					v57.Visible = false
				end
				if p50 then
					local v58 = p50.x
					local v59 = p50.y
					local v60 = p50.height
					local v61 = p50.z
					v56.x = v58
					v56.y = v59
					v56.height = v60
					v56.z = v61
				end
				local v62 = p43.active
				table.insert(v62, v56)
			end
		else
			return
		end
	end
end
function v_u_6.Begin(p63, p64, p65, p66) -- name: Begin
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_11, (copy) v_u_7, (copy) v_u_4
	local v67 = p64.key or p64.copiedKey
	local v68 = v_u_3.Row[v67]
	local v69 = v_u_1.Index[v67]
	if not v69 then
		if v68 then
			v69 = 22 + v68
		else
			v69 = v68
		end
	end
	if v69 and p64.awake then
		local v70 = p66.specialContacts
		local v71 = v70 and v70[1] or (v67 == "shadow" and 1.2 or 0.36)
		local v72 = v70 and v70[#v70] or (v67 == "shadow" and 2.75 or 1.12)
		local v73 = {
			["key"] = v67,
			["index"] = v69,
			["custom"] = v68 ~= nil,
			["side"] = p64.side,
			["flip"] = p64.side == 2,
			["target"] = p64.target,
			["tint"] = v_u_11[p64.element] or Color3.fromRGB(255, 227, 157),
			["socket"] = v67 == "sage" and "foot" or "hand",
			["motion"] = v_u_7[v67],
			["last"] = p65 + v72
		}
		local v74 = v72 + 0.3
		local v75 = p66.specialDuration or 0
		v73.expires = p65 + math.max(v74, v75)
		v73.targets = {}
		v73.finalContacts = {}
		p63.casts[p64.id] = v73
		local v76 = v71 - 0.16
		local v77 = p65 + math.max(0.12, v76)
		if v68 then
			local v78 = v_u_4.Profile(v67, true, p66)
			v71 = v78.first
			v77 = p65 + v78.release
		end
		p63:Add(v73, "charge", p64.id, p65, v71, false)
		p63:Add(v73, "release", p64.id, v77, 0.24, false)
	end
end
function v_u_6.Contact(p79, p80, p81, p82) -- name: Contact
	-- upvalues: (copy) v_u_25, (copy) v_u_9
	if p80 then
		p80 = p79.casts[p80.id]
	end
	if p80 and (p81 and p80.expires >= p82) then
		local v83 = p80.targets[p81]
		local v84 = p80.last - 0.055 <= p82
		if v83 and (p82 - v83 < 0.08 or not v84) then
			return
		else
			p80.targets[p81] = p82
			local v85 = p79.view(p81)
			local v86
			if v85 == nil then
				v86 = false
			else
				v86 = v85.data.side == p80.side
			end
			local v87 = {
				["target"] = p81,
				["at"] = p82,
				["ally"] = v86
			}
			local v88, v89, v90, v91 = v_u_25(p80, v85, v86)
			v87.x = v88
			v87.y = v89
			v87.height = v90
			v87.z = v91
			if v84 and not p80.finished then
				p80.finalAt = p80.finalAt or p82
				v87.priority = (v86 == (v_u_9[p80.key] == true) and 4 or 0) + (p81 == p80.target and 2 or 0)
				local v92 = p80.finalContacts
				table.insert(v92, v87)
			else
				p79:Add(p80, "contact", p81, p82, v86 and 0.41 or 0.3, v86, v87)
			end
		end
	else
		return
	end
end
function v_u_6.Finish(p93, p94) -- name: Finish
	local v95 = p94.finalContacts[1]
	for _, v96 in ipairs(p94.finalContacts) do
		if v96.priority <= v95.priority then
			continue
		end
		v95 = v96
	end
	p93:Add(p94, "finish", v95.target, v95.at, v95.ally and 0.61 or 0.57, v95.ally, v95)
	for _, v97 in ipairs(p94.finalContacts) do
		if v97 == v95 then
			continue
		end
		p93:Add(p94, "contact", v97.target, v97.at, 0.36, v97.ally, v97)
	end
	local v98 = p94.finalContacts
	table.clear(v98)
	p94.finished = true
end
function v_u_6.Clear(p99) -- name: Clear
	for _, v100 in ipairs(p99.active) do
		v100.image.Visible = false
		local v101 = p99.pool
		local v102 = v100.image
		table.insert(v101, v102)
	end
	local v103 = p99.active
	table.clear(v103)
	local v104 = p99.casts
	table.clear(v104)
end
local function v_u_154(p105, p106, p107) -- name: draw
	-- upvalues: (copy) v_u_5, (copy) v_u_25, (copy) v_u_9, (copy) v_u_2, (copy) v_u_1
	local v108 = p105.image
	local v109 = p105.cast
	local v110 = v109.flip and -1 or 1
	local v111 = p105.stage
	local v112 = v111 == "charge" and true or v111 == "release"
	local v113 = p105.beneficial
	local v114 = v109.motion
	local v115 = p105.height or 132
	if p106 and (p106.x and p106.frame.Parent) then
		local v116 = p106.bodyHeight or 132
		v115 = math.clamp(v116, 88, 170)
		p105.height = v115
		if v112 then
			local v117, v118 = v_u_5.Point(p106, v109.socket)
			p105.x = v117
			p105.y = v118
		elseif v113 or not p105.x then
			local v119, v120 = v_u_25(v109, p106, v113)
			p105.x = v119
			p105.y = v120
		end
		p105.z = p106.frame.ZIndex + 3
	end
	if p105.x and (not v112 or p106 and p106.frame.Visible) then
		local v121 = p105.x
		local v122 = p105.y
		local v123 = 1 - (1 - p107) ^ 3
		local v124, v125, v126
		if v111 == "charge" then
			v124 = v115 * (1.06 - 0.6 * v123)
			v125 = v110 * (1 - p107) * (v114 == "claw" and 34 or 19)
			v126 = 0.08 + 0.19 * (1 - p107)
		elseif v111 == "release" then
			v124 = v115 * (0.55 + 0.67 * v123)
			if v_u_9[v109.key] then
				v122 = v122 - v115 * 0.12 * v123
			else
				v121 = v121 + v110 * v115 * 0.16 * v123
			end
			v125 = -v110 * 8 * (1 - p107)
			local v127 = (p107 - 0.47) / 0.53
			v126 = 0.05 + 0.95 * math.clamp(v127, 0, 1)
		elseif v111 == "finish" then
			v124 = v115 * (v113 and 1.08 + 0.5 * v123 or 1.28 + 0.64 * v123)
			v125 = 0
			if v113 then
				v122 = v122 - v115 * 0.11 * v123
			elseif v114 == "fall" then
				v122 = v122 - v115 * 0.16 * (1 - v123)
			elseif v114 == "rise" or v114 == "ground" then
				v122 = v122 - v115 * 0.12 * v123
			elseif v114 == "cut" or v114 == "spear" then
				v121 = v121 + v110 * v115 * 0.06 * (v123 - 0.5)
			end
			local v128 = (p107 - 0.76) / 0.24
			v126 = math.clamp(v128, 0, 1)
		else
			v124 = v115 * (0.7 + 0.34 * v123)
			v125 = 0
			if v113 then
				v122 = v122 - v115 * 0.13 * v123
			end
			local v129 = (p107 - 0.61) / 0.39
			v126 = 0.1 + 0.9 * math.clamp(v129, 0, 1)
		end
		local v130 = p107 * 8
		local v131 = math.floor(v130)
		local v132 = math.min(7, v131)
		if p105.painted then
			local v133 = p107 * 4
			local v134 = math.floor(v133)
			v132 = math.min(3, v134)
		end
		if p105.tile ~= v132 then
			local v135
			if v109.custom then
				local v136 = v111 == "charge" and 0 or (v111 == "release" and 1 or (p107 > 0.68 and 3 or 2))
				local v137 = v113 and (v111 == "finish" and 0 or 3) or v136
				v135 = v_u_2.Frame(v108, v109.key, v137, v109.flip, v113)
			else
				v135 = p105.painted
				if v135 then
					v135 = v_u_2.Frame(v108, v109.key, v132, v109.flip, v113)
				end
			end
			if not v135 then
				local v138
				if v111 == "charge" then
					v138 = 7 - v132
				elseif v111 == "finish" then
					v138 = v132 * 2
				else
					v138 = v132
				end
				local v139 = (v109.index - 1) % 8
				local v140 = v111 == "contact" and (not v113 and (v109.key == "cheon" or v109.key == "heiress")) and 7 or v139
				v_u_1.Tile(v108, v140 * 8 + v138, v109.flip)
			end
			p105.tile = v132
		end
		local v141 = v108.ImageRectSize
		local v142 = v141.X
		local v143 = math.abs(v142)
		local v144 = v141.Y
		local v145 = math.abs(v144)
		local v146 = v124 / math.max(1, v143, v145)
		local v147 = UDim2.fromOffset
		local v148 = v141.X
		local v149 = math.abs(v148) * v146
		local v150 = v141.Y
		v108.Size = v147(v149, math.abs(v150) * v146)
		v108.Position = UDim2.fromOffset(v121, v122)
		v108.Rotation = v125
		v108.ImageTransparency = v126
		local v151
		if v112 then
			v151 = p105.z or 149
		else
			v151 = v111 == "finish" and 152 or 151
		end
		v108.ZIndex = v151
		if p105.glint then
			local v152 = p105.glint
			v152.ZIndex = v108.ZIndex + 1
			local v153 = (1 - v123) * 0.29
			v152.Spark1.Position = UDim2.fromScale(0.5 - v153, 0.5 + v153 * 0.65)
			v152.Spark2.Position = UDim2.fromScale(0.5, 0.5)
			v152.Spark3.Position = UDim2.fromScale(0.5 + v153, 0.5 - v153 * 0.72)
			v152.Spark1.Size = UDim2.fromOffset(6 + p107 * 3, 8 + p107 * 3)
			v152.Spark2.Size = UDim2.fromOffset(5 + p107 * 3, 5 + p107 * 3)
			v152.Spark3.Size = UDim2.fromOffset(5 + p107 * 3, 7 + p107 * 3)
		end
		v108.Visible = true
	else
		v108.Visible = false
	end
end
function v_u_6.Update(p155, p156) -- name: Update
	-- upvalues: (copy) v_u_154
	for v157, v158 in pairs(p155.casts) do
		if v158.finalAt and (not v158.finished and v158.finalAt <= p156) then
			p155:Finish(v158)
		end
		if v158.expires >= p156 then
			continue
		end
		p155.casts[v157] = nil
	end
	for v159 = #p155.active, 1, -1 do
		local v160 = p155.active[v159]
		local v161 = (p156 - v160.at) / v160.duration
		if v161 >= 1 then
			v160.image.Visible = false
			local v162 = p155.pool
			local v163 = v160.image
			table.insert(v162, v163)
			table.remove(p155.active, v159)
		else
			if v161 < 0 then
				continue
			end
			v_u_154(v160, p155.view(v160.unit), v161)
		end
	end
end
return v_u_6
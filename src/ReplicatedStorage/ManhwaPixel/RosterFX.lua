-- Path : ReplicatedStorage.ManhwaPixel.RosterFX
local v_u_1 = require(script.Parent.RosterFXFrames)
local v2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.SkillSockets)
local v_u_4 = require(script.Parent.FXEmissionFrames)
local v_u_5 = {}
v_u_5.__index = v_u_5
v_u_5.Assets = {
	["C"] = "rbxassetid://101538551914839",
	["D"] = "rbxassetid://105375306630557"
}
v_u_5.Rows = {
	["chung"] = { "C", 0 },
	["cheon"] = { "C", 1 },
	["gongja"] = { "C", 2 },
	["lloyd"] = { "C", 3 },
	["hansoo"] = { "D", 0 },
	["sooyoung"] = { "D", 1 },
	["sangah"] = { "D", 2 }
}
for _, v6 in ipairs({
	"E",
	"F",
	"G",
	"H",
	"I"
}) do
	v_u_5.Assets[v6] = v2.Assets["RosterFX_" .. v6]
end
v_u_5.Rows.reader = { "E", 0 }
v_u_5.Rows.squire = { "E", 1 }
v_u_5.Rows.healer = { "E", 2 }
v_u_5.Rows.blade = { "E", 3 }
v_u_5.Rows.strategist = { "F", 0 }
v_u_5.Rows.waveborn = { "F", 1 }
v_u_5.Rows.regressor = { "F", 2 }
v_u_5.Rows.beast = { "F", 3 }
v_u_5.Rows.artisan = { "G", 0 }
v_u_5.Rows.heiress = { "G", 1 }
v_u_5.Rows.bulwark = { "G", 2 }
v_u_5.Rows.bloodwing = { "H", 1 }
v_u_5.Rows.arbiter = { "H", 0 }
v_u_5.NormalRows = {
	["reader"] = { "H", 2 },
	["squire"] = { "H", 1 },
	["blade"] = { "H", 1 },
	["regressor"] = { "H", 2 },
	["beast"] = { "H", 1 },
	["artisan"] = { "H", 1 },
	["bulwark"] = { "H", 1 },
	["bloodwing"] = { "H", 1 },
	["arbiter"] = { "H", 1 }
}
v_u_5.AwakeRows = {
	["irene"] = { "E", 3 },
	["arbiter"] = { "I", 0 },
	["waveborn"] = { "I", 1 },
	["bloodwing"] = { "H", 1 },
	["reader"] = { "I", 3 }
}
for v7, v8 in pairs({
	["gun"] = { "H", 1 },
	["goo"] = { "F", 1 },
	["endorsi"] = { "F", 0 },
	["irene"] = { "H", 3 },
	["jooheon"] = { "D", 3 },
	["chloe"] = { "E", 2 },
	["seolhwa"] = { "I", 3 },
	["johan"] = { "G", 1 },
	["vasco"] = { "H", 0 },
	["zack"] = { "E", 1 },
	["jaeha"] = { "F", 0 },
	["enryu"] = { "G", 1 },
	["evan"] = { "E", 2 },
	["seolah"] = { "F", 2 },
	["ran"] = { "I", 1 },
	["julian"] = { "E", 1 },
	["desir"] = { "C", 3 },
	["minbyung"] = { "D", 2 },
	["romantica"] = { "D", 1 },
	["hwaryun"] = { "D", 2 },
	["akari"] = { "E", 2 }
}) do
	v_u_5.Rows[v7] = v8
end
local v_u_9 = {
	["gun"] = "punch",
	["goo"] = "swordWave",
	["endorsi"] = "punch",
	["irene"] = "bind",
	["jooheon"] = "bind",
	["chloe"] = "rain",
	["seolhwa"] = "bind",
	["johan"] = "punch",
	["vasco"] = "crush",
	["zack"] = "ground",
	["jaeha"] = "bind",
	["enryu"] = "rain",
	["evan"] = "rain",
	["seolah"] = "blade",
	["ran"] = "spear",
	["julian"] = "punch",
	["desir"] = "ground",
	["minbyung"] = "rain",
	["romantica"] = "bind",
	["hwaryun"] = "flare",
	["akari"] = "rain",
	["blade"] = "swordWave",
	["strategist"] = "spear",
	["waveborn"] = "rain",
	["regressor"] = "blade",
	["beast"] = "claw",
	["artisan"] = "swordWave",
	["heiress"] = "flare",
	["bulwark"] = "ground",
	["bloodwing"] = "punch",
	["arbiter"] = "crush",
	["chung"] = "swordWave",
	["cheon"] = "swordWave",
	["gongja"] = "blade",
	["lloyd"] = "ground",
	["hansoo"] = "punch",
	["sooyoung"] = "flare",
	["sangah"] = "bind",
	["shadow"] = "shadowStep",
	["sage"] = "staffStep"
}
local v_u_10 = {
	["swordWave"] = {
		["span"] = 173,
		["lead"] = 0.22,
		["anchor"] = "travel"
	},
	["spear"] = {
		["span"] = 160,
		["lead"] = 0.23,
		["anchor"] = "travel"
	},
	["rain"] = {
		["span"] = 162,
		["lead"] = 0.32,
		["anchor"] = "travel"
	},
	["flare"] = {
		["span"] = 166,
		["lead"] = 0.29,
		["anchor"] = "travel"
	},
	["ground"] = {
		["span"] = 147,
		["lead"] = 0.27,
		["anchor"] = "travel"
	},
	["crush"] = {
		["span"] = 143,
		["lead"] = 0.28,
		["anchor"] = "travel"
	},
	["bind"] = {
		["span"] = 132,
		["lead"] = 0.24,
		["anchor"] = "travel"
	},
	["blade"] = {
		["span"] = 178,
		["lead"] = 0.19,
		["anchor"] = "hand"
	},
	["claw"] = {
		["span"] = 157,
		["lead"] = 0.17,
		["anchor"] = "hand"
	},
	["punch"] = {
		["span"] = 143,
		["lead"] = 0.14,
		["anchor"] = "hand"
	},
	["shadowStep"] = {
		["lead"] = 0.15
	},
	["staffStep"] = {
		["lead"] = 0.19
	}
}
function v_u_5.new(p11, p12, p13) -- name: new
	-- upvalues: (copy) v_u_5
	local v14 = v_u_5
	return setmetatable({
		["actors"] = nil,
		["point"] = nil,
		["view"] = nil,
		["active"] = nil,
		["pool"] = nil,
		["created"] = 0,
		["limit"] = 18,
		["casts"] = nil,
		["echoes"] = nil,
		["echoPool"] = nil,
		["actors"] = p11,
		["point"] = p12,
		["view"] = p13,
		["active"] = {},
		["pool"] = {},
		["casts"] = {},
		["echoes"] = {},
		["echoPool"] = {}
	}, v14)
end
function v_u_5.BeginAwake(p15, p16, p17, p18) -- name: BeginAwake
	-- upvalues: (copy) v_u_9, (copy) v_u_10
	local v19 = p16.key or p16.copiedKey
	local v20 = v_u_9[v19]
	if v20 and p16.awake then
		local v21 = p18.specialContacts
		local v22 = {
			["key"] = v19,
			["style"] = v20,
			["finish"] = p17 + (v21 and v21[#v21] or (v19 == "shadow" and 2.75 or 1.12)),
			["lastSeen"] = {},
			["lead"] = v_u_10[v20].lead
		}
		p15.casts[p16.id] = v22
		return v22
	end
end
function v_u_5.Echo(p23, p24, p25, p26) -- name: Echo
	local v27 = p23.view(p24.id)
	if v27 and (v27.x and (v27.frame.Visible and #p23.echoes < 6)) then
		local v28 = table.remove(p23.echoPool)
		if not v28 then
			v28 = Instance.new("ImageLabel")
			v28.Name = "AwakeWeaponAfterimage"
			v28.BackgroundTransparency = 1
			v28.ResampleMode = Enum.ResamplerMode.Pixelated
			v28.Parent = p23.actors
		end
		local v29 = p24.side == 2 and -1 or 1
		local v30 = v27.image
		local v31 = v30.Image
		local v32 = v30.ImageRectOffset
		local v33 = v30.ImageRectSize
		v28.Image = v31
		v28.ImageRectOffset = v32
		v28.ImageRectSize = v33
		local v34 = v30.AnchorPoint
		local v35 = v30.Size
		local v36 = v30.Rotation
		v28.AnchorPoint = v34
		v28.Size = v35
		v28.Rotation = v36
		v28.ImageColor3 = p24.key == "sage" and Color3.fromRGB(116, 196, 255) or Color3.fromRGB(151, 85, 234)
		v28.ZIndex = v27.frame.ZIndex - 1
		v28.Visible = true
		local v37 = p23.echoes
		local v38 = {
			["image"] = v28,
			["at"] = p25,
			["dir"] = v29,
			["x"] = v27.x - v29 * p26,
			["y"] = v27.y
		}
		table.insert(v37, v38)
	end
end
function v_u_5.Release(p39, p40, p41, p42, p43) -- name: Release
	-- upvalues: (copy) v_u_10
	if p39.casts[p40.id] == p42 then
		local v44 = v_u_10[p42.style]
		if v44.anchor then
			p39:Spawn(p40, p41, p43, true, false, false, {
				["anchor"] = v44.anchor,
				["path"] = p42.style,
				["span"] = v44.span,
				["duration"] = p42.lead
			})
		else
			p39:Echo(p40, p43, 18)
		end
	else
		return
	end
end
function v_u_5.AwakeHit(p45, p46, p47, p48, p49) -- name: AwakeHit
	-- upvalues: (copy) v_u_5
	local v50 = p45.casts[p46.id]
	if not v50 or (v50.finish + 0.3 < p48 or not v_u_5.Rows[v50.key]) then
		return false
	end
	local v51 = v50.finish - 0.035 <= p48
	local v52 = p49 and not v51 and "hand" or "body"
	local v53
	if v52 == "hand" then
		v53 = p46.id or p47
	else
		v53 = p47
	end
	local v54 = v50.lastSeen[v53]
	if not v51 and (v54 and p48 - v54 < 0.14) then
		return true
	end
	v50.lastSeen[v53] = p48
	p45:Spawn(p46, p47, p48, true, false, false, {
		["anchor"] = v52,
		["span"] = v51 and 105 or (p49 and 145 or 112),
		["duration"] = v51 and 0.25 or 0.2
	})
	return true
end
function v_u_5.Spawn(p55, p56, p57, p58, p59, p60, p61, p62) -- name: Spawn
	-- upvalues: (copy) v_u_5
	local v63 = p62 or {}
	local v64 = p56.key or (p56.copiedKey or "world")
	local v65 = v63.row or (p61 and { "D", 3 } or p56.awake and p59 and v_u_5.AwakeRows[v64] or (not p59 and v_u_5.NormalRows[v64] or v_u_5.Rows[v64]))
	if v65 and v_u_5.Assets[v65[1]] then
		if v65[1] == "G" and v65[2] == 3 or v65[1] == "I" and v65[2] == 2 then
			v65 = v_u_5.NormalRows.bloodwing
		end
		if v63.path or #p55.active < p55.limit - 2 then
			local v66 = table.remove(p55.pool)
			if not v66 then
				if p55.created >= p55.limit then
					return
				end
				v66 = Instance.new("ImageLabel")
				v66.BackgroundTransparency = 1
				v66.ResampleMode = Enum.ResamplerMode.Pixelated
				v66.ZIndex = 150
				v66.Parent = p55.actors
				p55.created = p55.created + 1
			end
			v66.Name = "RosterFX_" .. v64
			v66.Image = v_u_5.Assets[v65[1]]
			v66.ImageTransparency = 0
			v66.AnchorPoint = Vector2.zero
			v66.Rotation = 0
			v66.Visible = false
			v66:SetAttribute("Hero", v64)
			v66:SetAttribute("ContactAt", p58)
			local v67 = v63.anchor or (p60 and "hand" or "body")
			v66:SetAttribute("AnchorKind", v67)
			v66:SetAttribute("CasterId", p56.id)
			v66:SetAttribute("TargetId", p57)
			v66:SetAttribute("ReleasePath", v63.path)
			local v68 = v63.span or (p61 and 170 or (p60 and 68 or (p59 and 230 or 90)))
			v66:SetAttribute("VisualSpan", v68)
			local v69 = p55.active
			local v70 = {
				["image"] = v66,
				["anchor"] = v67,
				["path"] = v63.path
			}
			local v71 = not (p60 or p61)
			if v71 then
				v71 = p56.lungeSpecial or p56.role == "fighter"
			end
			v70.emitted = v71
			v70.caster = p56.id
			v70.target = p57
			v70.side = p56.side
			v70.at = p58
			v70.special = p59
			v70.charge = p60
			v70.barrier = p61
			v70.sheet = v65[1]
			v70.row = v65[2]
			v70.span = v68
			v70.duration = v63.duration or (p60 and 0.14 or (p61 and 0.65 or 0.38))
			table.insert(v69, v70)
		end
	else
		return
	end
end
function v_u_5.Generic(p72, p73, p74, p75, p76, p77, p78, p79) -- name: Generic
	if not p73 then
		p73 = {
			["key"] = "world",
			["id"] = nil,
			["side"] = 1,
			["id"] = p74
		}
	end
	p72:Spawn(p73, p74, p75, true, false, false, {
		["row"] = { p76, p77 },
		["span"] = p78 or 150,
		["duration"] = p79
	})
end
function v_u_5.Clear(p80) -- name: Clear
	for _, v81 in ipairs(p80.active) do
		v81.image.Visible = false
		local v82 = p80.pool
		local v83 = v81.image
		table.insert(v82, v83)
	end
	local v84 = p80.active
	table.clear(v84)
	for _, v85 in ipairs(p80.echoes) do
		v85.image.Visible = false
		local v86 = p80.echoPool
		local v87 = v85.image
		table.insert(v86, v87)
	end
	local v88 = p80.echoes
	table.clear(v88)
	local v89 = p80.casts
	table.clear(v89)
end
function v_u_5.Update(p90, p91) -- name: Update
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4
	for v92, v93 in pairs(p90.casts) do
		if v93.finish + 0.3 >= p91 then
			continue
		end
		p90.casts[v92] = nil
	end
	for v94 = #p90.echoes, 1, -1 do
		local v95 = p90.echoes[v94]
		local v96 = (p91 - v95.at) / 0.22
		if v96 >= 1 then
			v95.image.Visible = false
			local v97 = p90.echoPool
			local v98 = v95.image
			table.insert(v97, v98)
			table.remove(p90.echoes, v94)
		else
			v95.image.Position = UDim2.fromOffset(v95.x - v95.dir * 12 * v96, v95.y)
			v95.image.ImageTransparency = 0.5 + 0.5 * v96
		end
	end
	for v99 = #p90.active, 1, -1 do
		local v100 = p90.active[v99]
		local v101 = p91 - v100.at
		if v100.duration <= v101 then
			v100.image.Visible = false
			local v102 = p90.pool
			local v103 = v100.image
			table.insert(v102, v103)
			table.remove(p90.active, v99)
		elseif v101 >= 0 then
			local v104 = v101 / v100.duration
			local v105, v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144
			if v100.charge then
				v105 = 0
				v106 = v_u_1[v100.sheet][v100.row * 4 + v105 + 1]
				v107, v108 = p90.point(v100.target)
				v109 = p90.view(v100.target)
				v110 = p90.view(v100.caster)
				if v100.anchor == "hand" then
					v107, v108 = v_u_3.Point(v110, "hand")
				elseif v100.anchor == "travel" then
					v111, v112 = v_u_3.Point(v110, "hand")
					if v111 and v107 then
						if not v100.launchX then
							v100.launchX = v111
							v100.launchY = v112
						end
						v113 = math.clamp(v104, 0, 1)
						v114, v115 = v_u_3.Point(v109, "body")
						v116 = v113 * 4 * (1 - v113)
						v117 = v115 or v108 - 78
						if v100.path == "rain" or v100.path == "crush" then
							v117 = v117 - 3
						elseif v100.path == "ground" then
							v117 = v108 - 9
						end
						v107 = v100.launchX + (v107 - v100.launchX) * v113
						v108 = v100.launchY + (v117 - v100.launchY) * v113
						if v100.path == "rain" then
							v108 = v108 - v116 * 82
						elseif v100.path == "crush" then
							v108 = v108 - v116 * 56
						elseif v100.path == "flare" then
							v108 = v108 - v116 * 36
						elseif v100.path == "ground" then
							v118 = v108 + v116 * 38
							v108 = math.min(v117, v118)
						elseif v100.path == "bind" then
							v119 = v113 * 3.141592653589793 * 2
							v108 = v108 - math.sin(v119) * 16
						end
					else
						v107 = nil
					end
				elseif v107 then
					v108 = v108 - (v100.barrier and 50 or (v109 and v109.data.boss and 110 or 78))
				end
				if v107 then
					v120 = v_u_1[v100.sheet][v100.row * 4 + 2]
					v121 = v100.span
					v122 = v120.w
					v123 = v120.h
					v124 = v121 / math.max(v122, v123)
					if v100.anchor == "hand" and (v100.emitted and v_u_4[v100.sheet]) then
						v125 = v_u_4[v100.sheet][v100.row * 4 + v105 + 1] or v106
					else
						v125 = v106
					end
					v126 = v100.side == 2
					v127 = v126 and v106.w - v125.px or v125.px
					if v100.special and not v100.charge then
						v128 = v101 / 0.12
						v129 = math.min(v128, 1) * 0.12 + 1 or 1
					else
						v129 = 1
					end
					v100.image.ImageRectOffset = Vector2.new(v106.x + (v126 and (v106.w or 0) or 0), v106.y)
					v100.image.ImageRectSize = Vector2.new(v126 and -v106.w or v106.w, v106.h)
					v130 = v124 * v129
					v131 = 0
					if v100.path == "blade" or v100.path == "claw" then
						v131 = (v126 and -1 or 1) * (v100.path == "blade" and 42 or -29) * (v104 - 0.45)
					elseif v100.path == "punch" or v100.path == "spear" then
						v132 = v104 * 3.141592653589793
						v130 = v130 * (math.sin(v132) * 0.33 + 1)
					elseif v100.path == "ground" then
						v130 = v130 * 1.18
						v124 = v124 * 0.84
					end
					v133 = v106.w * v130
					v134 = v106.h * v124
					v100.image.Size = UDim2.fromOffset(v133, v134)
					v135 = v107 - v127 * v130
					v136 = v108 - v125.py * v124
					if v131 ~= 0 then
						v137 = v127 * v130 - v133 / 2
						v138 = v125.py * v124 - v134 / 2
						v139 = math.rad(v131)
						v140 = math.cos(v139)
						v141 = math.sin(v139)
						v135 = v107 - v133 / 2 - v137 * v140 + v138 * v141
						v136 = v108 - v134 / 2 - v137 * v141 - v138 * v140
						v100.image.Rotation = v131
					end
					v100.image.Position = UDim2.fromOffset(v135, v136)
					v142 = v100.image
					if v100.charge then
						v143 = 0.25
					else
						v144 = (v101 / v100.duration - 0.65) / 0.35
						v143 = math.clamp(v144, 0, 1)
					end
					v142.ImageTransparency = v143
					v100.image.Visible = true
					v100.image.ZIndex = 150
					v100.image:SetAttribute("SocketX", v107)
					v100.image:SetAttribute("SocketY", v108)
				else
					v100.image.Visible = false
				end
			else
				local v145, v146
				if v100.path then
					local v147 = v104 * 3
					local v148 = math.floor(v147) + 1
					v105 = math.min(3, v148)
					if not v105 then
						if not v100.barrier then
							v105 = v101 < 0.08 and 1 or (v101 < 0.21 and 2 or 3)
							goto l1
						end
						v145 = v101 / 0.17
						v146 = math.floor(v145)
						v105 = math.min(3, v146)
						if v105 then
							goto l4
						end
						v105 = v101 < 0.08 and 1 or (v101 < 0.21 and 2 or 3)
						goto l1
					end
					v106 = v_u_1[v100.sheet][v100.row * 4 + v105 + 1]
					v107, v108 = p90.point(v100.target)
					v109 = p90.view(v100.target)
					v110 = p90.view(v100.caster)
					if v100.anchor == "hand" then
						v107, v108 = v_u_3.Point(v110, "hand")
					elseif v100.anchor == "travel" then
						v111, v112 = v_u_3.Point(v110, "hand")
						if v111 and v107 then
							if not v100.launchX then
								v100.launchX = v111
								v100.launchY = v112
							end
							v113 = math.clamp(v104, 0, 1)
							v114, v115 = v_u_3.Point(v109, "body")
							v116 = v113 * 4 * (1 - v113)
							v117 = v115 or v108 - 78
							if v100.path == "rain" or v100.path == "crush" then
								v117 = v117 - 3
							elseif v100.path == "ground" then
								v117 = v108 - 9
							end
							v107 = v100.launchX + (v107 - v100.launchX) * v113
							v108 = v100.launchY + (v117 - v100.launchY) * v113
							if v100.path == "rain" then
								v108 = v108 - v116 * 82
							elseif v100.path == "crush" then
								v108 = v108 - v116 * 56
							elseif v100.path == "flare" then
								v108 = v108 - v116 * 36
							elseif v100.path == "ground" then
								v118 = v108 + v116 * 38
								v108 = math.min(v117, v118)
							elseif v100.path == "bind" then
								v119 = v113 * 3.141592653589793 * 2
								v108 = v108 - math.sin(v119) * 16
							end
						else
							v107 = nil
						end
					elseif v107 then
						v108 = v108 - (v100.barrier and 50 or (v109 and v109.data.boss and 110 or 78))
					end
					if v107 then
						v120 = v_u_1[v100.sheet][v100.row * 4 + 2]
						v121 = v100.span
						v122 = v120.w
						v123 = v120.h
						v124 = v121 / math.max(v122, v123)
						if v100.anchor == "hand" and (v100.emitted and v_u_4[v100.sheet]) then
							v125 = v_u_4[v100.sheet][v100.row * 4 + v105 + 1] or v106
						else
							v125 = v106
						end
						v126 = v100.side == 2
						v127 = v126 and v106.w - v125.px or v125.px
						if v100.special and not v100.charge then
							v128 = v101 / 0.12
							v129 = math.min(v128, 1) * 0.12 + 1 or 1
						else
							v129 = 1
						end
						v100.image.ImageRectOffset = Vector2.new(v106.x + (v126 and (v106.w or 0) or 0), v106.y)
						v100.image.ImageRectSize = Vector2.new(v126 and -v106.w or v106.w, v106.h)
						v130 = v124 * v129
						v131 = 0
						if v100.path == "blade" or v100.path == "claw" then
							v131 = (v126 and -1 or 1) * (v100.path == "blade" and 42 or -29) * (v104 - 0.45)
						elseif v100.path == "punch" or v100.path == "spear" then
							v132 = v104 * 3.141592653589793
							v130 = v130 * (math.sin(v132) * 0.33 + 1)
						elseif v100.path == "ground" then
							v130 = v130 * 1.18
							v124 = v124 * 0.84
						end
						v133 = v106.w * v130
						v134 = v106.h * v124
						v100.image.Size = UDim2.fromOffset(v133, v134)
						v135 = v107 - v127 * v130
						v136 = v108 - v125.py * v124
						if v131 ~= 0 then
							v137 = v127 * v130 - v133 / 2
							v138 = v125.py * v124 - v134 / 2
							v139 = math.rad(v131)
							v140 = math.cos(v139)
							v141 = math.sin(v139)
							v135 = v107 - v133 / 2 - v137 * v140 + v138 * v141
							v136 = v108 - v134 / 2 - v137 * v141 - v138 * v140
							v100.image.Rotation = v131
						end
						v100.image.Position = UDim2.fromOffset(v135, v136)
						v142 = v100.image
						if v100.charge then
							v143 = 0.25
						else
							v144 = (v101 / v100.duration - 0.65) / 0.35
							v143 = math.clamp(v144, 0, 1)
						end
						v142.ImageTransparency = v143
						v100.image.Visible = true
						v100.image.ZIndex = 150
						v100.image:SetAttribute("SocketX", v107)
						v100.image:SetAttribute("SocketY", v108)
					else
						v100.image.Visible = false
					end
				elseif v100.barrier then
					v145 = v101 / 0.17
					v146 = math.floor(v145)
					v105 = math.min(3, v146)
					if not v105 then
						v105 = v101 < 0.08 and 1 or (v101 < 0.21 and 2 or 3)
						goto l1
					end
					::l4::
					v106 = v_u_1[v100.sheet][v100.row * 4 + v105 + 1]
					v107, v108 = p90.point(v100.target)
					v109 = p90.view(v100.target)
					v110 = p90.view(v100.caster)
					if v100.anchor == "hand" then
						v107, v108 = v_u_3.Point(v110, "hand")
					elseif v100.anchor == "travel" then
						v111, v112 = v_u_3.Point(v110, "hand")
						if v111 and v107 then
							if not v100.launchX then
								v100.launchX = v111
								v100.launchY = v112
							end
							v113 = math.clamp(v104, 0, 1)
							v114, v115 = v_u_3.Point(v109, "body")
							v116 = v113 * 4 * (1 - v113)
							v117 = v115 or v108 - 78
							if v100.path == "rain" or v100.path == "crush" then
								v117 = v117 - 3
							elseif v100.path == "ground" then
								v117 = v108 - 9
							end
							v107 = v100.launchX + (v107 - v100.launchX) * v113
							v108 = v100.launchY + (v117 - v100.launchY) * v113
							if v100.path == "rain" then
								v108 = v108 - v116 * 82
							elseif v100.path == "crush" then
								v108 = v108 - v116 * 56
							elseif v100.path == "flare" then
								v108 = v108 - v116 * 36
							elseif v100.path == "ground" then
								v118 = v108 + v116 * 38
								v108 = math.min(v117, v118)
							elseif v100.path == "bind" then
								v119 = v113 * 3.141592653589793 * 2
								v108 = v108 - math.sin(v119) * 16
							end
						else
							v107 = nil
						end
					elseif v107 then
						v108 = v108 - (v100.barrier and 50 or (v109 and v109.data.boss and 110 or 78))
					end
					if v107 then
						v120 = v_u_1[v100.sheet][v100.row * 4 + 2]
						v121 = v100.span
						v122 = v120.w
						v123 = v120.h
						v124 = v121 / math.max(v122, v123)
						if v100.anchor == "hand" and (v100.emitted and v_u_4[v100.sheet]) then
							v125 = v_u_4[v100.sheet][v100.row * 4 + v105 + 1] or v106
						else
							v125 = v106
						end
						v126 = v100.side == 2
						v127 = v126 and v106.w - v125.px or v125.px
						if v100.special and not v100.charge then
							v128 = v101 / 0.12
							v129 = math.min(v128, 1) * 0.12 + 1 or 1
						else
							v129 = 1
						end
						v100.image.ImageRectOffset = Vector2.new(v106.x + (v126 and (v106.w or 0) or 0), v106.y)
						v100.image.ImageRectSize = Vector2.new(v126 and -v106.w or v106.w, v106.h)
						v130 = v124 * v129
						v131 = 0
						if v100.path == "blade" or v100.path == "claw" then
							v131 = (v126 and -1 or 1) * (v100.path == "blade" and 42 or -29) * (v104 - 0.45)
						elseif v100.path == "punch" or v100.path == "spear" then
							v132 = v104 * 3.141592653589793
							v130 = v130 * (math.sin(v132) * 0.33 + 1)
						elseif v100.path == "ground" then
							v130 = v130 * 1.18
							v124 = v124 * 0.84
						end
						v133 = v106.w * v130
						v134 = v106.h * v124
						v100.image.Size = UDim2.fromOffset(v133, v134)
						v135 = v107 - v127 * v130
						v136 = v108 - v125.py * v124
						if v131 ~= 0 then
							v137 = v127 * v130 - v133 / 2
							v138 = v125.py * v124 - v134 / 2
							v139 = math.rad(v131)
							v140 = math.cos(v139)
							v141 = math.sin(v139)
							v135 = v107 - v133 / 2 - v137 * v140 + v138 * v141
							v136 = v108 - v134 / 2 - v137 * v141 - v138 * v140
							v100.image.Rotation = v131
						end
						v100.image.Position = UDim2.fromOffset(v135, v136)
						v142 = v100.image
						if v100.charge then
							v143 = 0.25
						else
							v144 = (v101 / v100.duration - 0.65) / 0.35
							v143 = math.clamp(v144, 0, 1)
						end
						v142.ImageTransparency = v143
						v100.image.Visible = true
						v100.image.ZIndex = 150
						v100.image:SetAttribute("SocketX", v107)
						v100.image:SetAttribute("SocketY", v108)
					else
						v100.image.Visible = false
					end
				else
					v105 = v101 < 0.08 and 1 or (v101 < 0.21 and 2 or 3)
					::l1::
					v106 = v_u_1[v100.sheet][v100.row * 4 + v105 + 1]
					v107, v108 = p90.point(v100.target)
					v109 = p90.view(v100.target)
					v110 = p90.view(v100.caster)
					if v100.anchor == "hand" then
						v107, v108 = v_u_3.Point(v110, "hand")
					elseif v100.anchor == "travel" then
						v111, v112 = v_u_3.Point(v110, "hand")
						if v111 and v107 then
							if not v100.launchX then
								v100.launchX = v111
								v100.launchY = v112
							end
							v113 = math.clamp(v104, 0, 1)
							v114, v115 = v_u_3.Point(v109, "body")
							v116 = v113 * 4 * (1 - v113)
							v117 = v115 or v108 - 78
							if v100.path == "rain" or v100.path == "crush" then
								v117 = v117 - 3
							elseif v100.path == "ground" then
								v117 = v108 - 9
							end
							v107 = v100.launchX + (v107 - v100.launchX) * v113
							v108 = v100.launchY + (v117 - v100.launchY) * v113
							if v100.path == "rain" then
								v108 = v108 - v116 * 82
							elseif v100.path == "crush" then
								v108 = v108 - v116 * 56
							elseif v100.path == "flare" then
								v108 = v108 - v116 * 36
							elseif v100.path == "ground" then
								v118 = v108 + v116 * 38
								v108 = math.min(v117, v118)
							elseif v100.path == "bind" then
								v119 = v113 * 3.141592653589793 * 2
								v108 = v108 - math.sin(v119) * 16
							end
						else
							v107 = nil
						end
					elseif v107 then
						v108 = v108 - (v100.barrier and 50 or (v109 and v109.data.boss and 110 or 78))
					end
					if v107 then
						v120 = v_u_1[v100.sheet][v100.row * 4 + 2]
						v121 = v100.span
						v122 = v120.w
						v123 = v120.h
						v124 = v121 / math.max(v122, v123)
						if v100.anchor == "hand" and (v100.emitted and v_u_4[v100.sheet]) then
							v125 = v_u_4[v100.sheet][v100.row * 4 + v105 + 1] or v106
						else
							v125 = v106
						end
						v126 = v100.side == 2
						v127 = v126 and v106.w - v125.px or v125.px
						if v100.special and not v100.charge then
							v128 = v101 / 0.12
							v129 = math.min(v128, 1) * 0.12 + 1 or 1
						else
							v129 = 1
						end
						v100.image.ImageRectOffset = Vector2.new(v106.x + (v126 and (v106.w or 0) or 0), v106.y)
						v100.image.ImageRectSize = Vector2.new(v126 and -v106.w or v106.w, v106.h)
						v130 = v124 * v129
						v131 = 0
						if v100.path == "blade" or v100.path == "claw" then
							v131 = (v126 and -1 or 1) * (v100.path == "blade" and 42 or -29) * (v104 - 0.45)
						elseif v100.path == "punch" or v100.path == "spear" then
							v132 = v104 * 3.141592653589793
							v130 = v130 * (math.sin(v132) * 0.33 + 1)
						elseif v100.path == "ground" then
							v130 = v130 * 1.18
							v124 = v124 * 0.84
						end
						v133 = v106.w * v130
						v134 = v106.h * v124
						v100.image.Size = UDim2.fromOffset(v133, v134)
						v135 = v107 - v127 * v130
						v136 = v108 - v125.py * v124
						if v131 ~= 0 then
							v137 = v127 * v130 - v133 / 2
							v138 = v125.py * v124 - v134 / 2
							v139 = math.rad(v131)
							v140 = math.cos(v139)
							v141 = math.sin(v139)
							v135 = v107 - v133 / 2 - v137 * v140 + v138 * v141
							v136 = v108 - v134 / 2 - v137 * v141 - v138 * v140
							v100.image.Rotation = v131
						end
						v100.image.Position = UDim2.fromOffset(v135, v136)
						v142 = v100.image
						if v100.charge then
							v143 = 0.25
						else
							v144 = (v101 / v100.duration - 0.65) / 0.35
							v143 = math.clamp(v144, 0, 1)
						end
						v142.ImageTransparency = v143
						v100.image.Visible = true
						v100.image.ZIndex = 150
						v100.image:SetAttribute("SocketX", v107)
						v100.image:SetAttribute("SocketY", v108)
					else
						v100.image.Visible = false
					end
				end
			end
		else
			v100.image.Visible = false
		end
	end
end
return v_u_5
-- Path : ReplicatedStorage.ManhwaPixel.RaidOmenFX
local v_u_1 = require(script.Parent.BossFX)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = require(script.Parent.SkillSockets)
local v_u_5 = require(script.Parent.SpriteCrops).EnemyTechniques
local v_u_6 = {}
v_u_6.__index = v_u_6
local v_u_7 = {
	["shadow"] = {
		["row"] = 0,
		["enemy"] = 5,
		["launch"] = 0.33,
		["release"] = 192,
		["impact"] = 156,
		["socket"] = "weapon"
	},
	["regressor"] = {
		["row"] = 1,
		["enemy"] = 7,
		["launch"] = 0.3,
		["release"] = 217,
		["impact"] = 133,
		["socket"] = "weapon"
	},
	["twin"] = {
		["row"] = 2,
		["enemy"] = 8,
		["launch"] = 0.21,
		["release"] = 192,
		["impact"] = 149,
		["socket"] = "mouth"
	}
}
function v_u_6.new(p8, p9) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_6
	local v10 = {
		["parent"] = p8,
		["view"] = p9,
		["pool"] = {},
		["drawn"] = {},
		["release"] = v_u_1.new(p8)
	}
	local v11 = v_u_6
	return setmetatable(v10, v11)
end
function v_u_6.Image(p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23) -- name: Image
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_5
	local v24 = p12.pool[p13]
	if not v24 then
		v24 = v_u_3.Icon(p12.parent, v_u_2.Assets.RaidOmenFX or v_u_2.Assets.EnemyTechniques, 0, 0, 0, 1)
		v24.Name = "RaidOmen" .. p13
		v24.ResampleMode = Enum.ResamplerMode.Pixelated
		v24.ZIndex = p13 == 1 and 155 or (p13 <= 5 and 156 or (p13 <= 11 and 152 or 157))
		p12.pool[p13] = v24
	end
	local v25 = p23 and -p23[1] or p14.row * 4 + p15
	if v24:GetAttribute("OmenFrame") ~= v25 then
		v24:SetAttribute("OmenFrame", v25)
		if p23 then
			v24.ImageRectOffset = Vector2.new(p23[1], p23[2])
			v24.ImageRectSize = Vector2.new(p23[3], p23[4])
		elseif v_u_2.Assets.RaidOmenFX then
			v24.ImageRectOffset = Vector2.new((p15 - 1) * 256, p14.row * 256)
			v24.ImageRectSize = Vector2.new(256, 256)
		else
			local v26 = v_u_5[(p14.enemy - 1) * 2 + (p15 <= 2 and 1 or 2)]
			v24.ImageRectOffset = Vector2.new(v26.x, v26.y)
			v24.ImageRectSize = Vector2.new(v26.w, v26.h)
		end
	end
	p12.drawn[p13] = true
	local v27 = math.round(p18)
	local v28 = math.round(p22 or v27)
	local v29 = p21 or 0.5
	local v30 = p20 or 0
	local v31 = (v29 - 0.5) * v28
	local v32 = math.rad(v30)
	local v33 = UDim2.fromOffset
	local v34 = p16 + v31 * (1 - math.cos(v32))
	local v35 = math.round(v34)
	local v36 = p17 - v31 * math.sin(v32)
	v24.Position = v33(v35, (math.round(v36)))
	v24.Size = UDim2.fromOffset(v28, v27)
	v24.AnchorPoint = Vector2.new(v29, 0.5)
	v24.Rotation = v30
	v24.ImageTransparency = math.clamp(p19 or 0, 0, 1)
	v24.Visible = true
end
function v_u_6.Clear(p37) -- name: Clear
	p37.release:Clear()
	if p37.pin then
		p37.pin:Destroy()
		p37.pin = nil
	end
	p37.cast = nil
	for _, v38 in pairs(p37.pool) do
		v38.Visible = false
	end
end
function v_u_6.Begin(p39, p40, p41, p42, p43) -- name: Begin
	-- upvalues: (copy) v_u_7
	if v_u_7[p40.raidBoss] then
		p39.cast = {
			["id"] = nil,
			["key"] = nil,
			["at"] = nil,
			["target"] = nil,
			["contact"] = nil,
			["nuke"] = nil,
			["hits"] = nil,
			["hitCount"] = 0,
			["id"] = p40.id,
			["key"] = p40.raidBoss,
			["at"] = p42,
			["target"] = p41,
			["contact"] = p42 + (p43 and 3.5 or 0.5),
			["nuke"] = p43,
			["hits"] = {}
		}
	end
end
function v_u_6.Detonate(p44, p45, p46) -- name: Detonate
	-- upvalues: (copy) v_u_7
	if v_u_7[p45.raidBoss] then
		if not p44.cast or (p44.cast.id ~= p45.id or not p44.cast.nuke) then
			p44:Begin(p45, p45.target, p46 - 3.5, true)
		end
		p44.cast.detonated = true
		p44.cast.contact = p46
	end
end
function v_u_6.Contact(p47, p48, p49, p50) -- name: Contact
	-- upvalues: (copy) v_u_4, (copy) v_u_7
	local v51 = p47.cast
	if v51 and (v51.id == p48.id and (not v51.nuke or v51.detonated)) then
		local v52 = p50 - v51.contact
		if math.abs(v52) <= 0.3 then
			if not v51.hits[p49] and v51.hitCount < 4 then
				if v51.hitCount == 0 then
					local v53 = p47.view(p48.id)
					local v54 = p47.view(p49)
					if v53 and (v53.x and (v54 and v54.x)) then
						local v55, v56 = v_u_4.Point(v53, v_u_7[p48.raidBoss].socket)
						local v57 = v54.x
						local v58 = v54.y - (v54.bodyHeight or 120) * 0.52
						p47.release:Release(({
							["shadow"] = 4,
							["regressor"] = 6,
							["twin"] = 7
						})[p48.raidBoss], v55, v56, v57, v58, p50, v51.nuke and 1.11 or 0.8)
					end
				end
				v51.hitCount = v51.hitCount + 1
				v51.hits[p49] = {
					["at"] = p50,
					["slot"] = 1 + v51.hitCount
				}
				if v51.nuke and v51.hitCount == 1 then
					v51.target = p49
				end
			end
			return true
		end
	end
	return false
end
function v_u_6.Pose(p59, p60, p61, p62) -- name: Pose
	-- upvalues: (copy) v_u_7
	-- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
	local v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82
	local v83 = 7
	while true do
		if v83 == 1 then
			if v80 > 1.85 then
				return
			else
				v81 = v80 / 0.65
				v82 = math.min(1, v81)
				v63 = (v80 - 1) / 0.7
				v64 = math.clamp(v63, 0, 1)
				v65 = (v80 - 0.65) / 0.35
				v66 = math.clamp(v65, 0, 1)
				v67 = v82 * (1 - v66)
				v68 = v66 * (1 - v64)
				if v70 then
					v75 = (p61 - p62.untilAt) * 5.6
					v76 = math.sin(v75) * 2.8 * v82 or 0
				else
					v76 = 0
				end
				v77 = v70 and 0.9 or v_u_7[p60.raidBoss].launch / 0.5
				v78 = v80 < 0.18 and 0 or (v80 < v77 and 1 or (v80 < 1.3 and 2 or 3))
				if p60.raidBoss == "shadow" then
					return v67 * 15 - v68 * 20, v67 * -17 + v68 * 5 + v76, v78
				elseif p60.raidBoss == "regressor" then
					return v67 * 17 - v68 * 37 + v76, v67 * 4 - v68 * 6, v78
				else
					return v67 * -4 + v68 * 14, v67 * -7 + v68 * 2 + v76, v78
				end
			end
			break
		elseif v83 == 2 then
			v79 = 1 - (p62.untilAt - p61) / 3.5
			v80 = math.clamp(v79, 0, 1) * 0.72
			if v80 then
				if v80 > 1.85 then
					return
				else
					v81 = v80 / 0.65
					v82 = math.min(1, v81)
					v63 = (v80 - 1) / 0.7
					v64 = math.clamp(v63, 0, 1)
					v65 = (v80 - 0.65) / 0.35
					v66 = math.clamp(v65, 0, 1)
					v67 = v82 * (1 - v66)
					v68 = v66 * (1 - v64)
					if v70 then
						v75 = (p61 - p62.untilAt) * 5.6
						v76 = math.sin(v75) * 2.8 * v82 or 0
					else
						v76 = 0
					end
					v77 = v70 and 0.9 or v_u_7[p60.raidBoss].launch / 0.5
					v78 = v80 < 0.18 and 0 or (v80 < v77 and 1 or (v80 < 1.3 and 2 or 3))
					if p60.raidBoss == "shadow" then
						return v67 * 15 - v68 * 20, v67 * -17 + v68 * 5 + v76, v78
					elseif p60.raidBoss == "regressor" then
						return v67 * 17 - v68 * 37 + v76, v67 * 4 - v68 * 6, v78
					else
						return v67 * -4 + v68 * 14, v67 * -7 + v68 * 2 + v76, v78
					end
				end
			end
			if v72 then
				v83 = 4
			else
				v83 = 5
			end
		elseif v83 == 3 then
			if v72 then
				v83 = 4
			else
				v83 = 6
			end
		elseif v83 == 4 then
			v69 = p61 - v71.contact
			v80 = math.max(0, v69) * 2 + 1
			if v80 then
				if v80 > 1.85 then
					return
				else
					v81 = v80 / 0.65
					v82 = math.min(1, v81)
					v63 = (v80 - 1) / 0.7
					v64 = math.clamp(v63, 0, 1)
					v65 = (v80 - 0.65) / 0.35
					v66 = math.clamp(v65, 0, 1)
					v67 = v82 * (1 - v66)
					v68 = v66 * (1 - v64)
					if v70 then
						v75 = (p61 - p62.untilAt) * 5.6
						v76 = math.sin(v75) * 2.8 * v82 or 0
					else
						v76 = 0
					end
					v77 = v70 and 0.9 or v_u_7[p60.raidBoss].launch / 0.5
					v78 = v80 < 0.18 and 0 or (v80 < v77 and 1 or (v80 < 1.3 and 2 or 3))
					if p60.raidBoss == "shadow" then
						return v67 * 15 - v68 * 20, v67 * -17 + v68 * 5 + v76, v78
					elseif p60.raidBoss == "regressor" then
						return v67 * 17 - v68 * 37 + v76, v67 * 4 - v68 * 6, v78
					else
						return v67 * -4 + v68 * 14, v67 * -7 + v68 * 2 + v76, v78
					end
				end
			end
			v80 = v74 / 0.5
			v83 = 1
		elseif v83 == 5 then
			v80 = v74 / 0.5
			v83 = 1
		elseif v83 == 6 then
			v80 = v74 / 0.5
			v83 = 1
		else
			if not v_u_7[p60.raidBoss] then
				return
			end
			if p62 then
				v70 = p62.id == p60.id
			else
				v70 = p62
			end
			v71 = p59.cast
			v72 = v71 and (v71.id == p60.id and v71.nuke) and not (v71.detonated or v70)
			if v72 then
				v72 = v71.contact <= p61
			end
			v73 = p61 - (p60.poseAt or 0)
			v74 = math.max(0, v73)
			if not v70 and (not v72 and (p60.pose ~= "special" or v74 > 1)) then
				return
			end
			if v70 then
				v83 = 2
			else
				v83 = 3
			end
		end
	end
end
local v_u_84 = {
	["coal"] = {
		848,
		100,
		36,
		47
	},
	["arc"] = {
		311,
		49,
		162,
		70
	},
	["shard"] = {
		823,
		350,
		144,
		69
	},
	["ember"] = {
		828,
		591,
		124,
		79
	},
	["flame"] = {
		282,
		556,
		147,
		166
	}
}
local v_u_85 = math.sin
local v_u_86 = math.cos
local v_u_87 = math.clamp
local function v_u_106(p88, p89, p90, p91, p92, p93, p94, p95, p96) -- name: piece
	-- upvalues: (copy) v_u_2, (copy) v_u_84
	if v_u_2.Assets.RaidOmenFX and (p96 < 1 and p94 >= 3) then
		local v97 = v_u_84[p91]
		local v98 = p92 * 0.5
		local v99 = math.round(v98) * 2
		local v100 = p93 * 0.5
		local v101 = math.round(v100) * 2
		local v102 = p94 * v97[4] / v97[3] * 0.5
		local v103 = math.round(v102) * 2
		local v104 = math.round(p95)
		local v105 = p94 * 0.5
		p88:Image(p89, p90, 4, v99, v101, v103, p96, v104, 0.5, math.round(v105) * 2, v97)
	end
end
local function v_u_126(p107, p108, p109, p110, p111, p112, p113) -- name: gather
	-- upvalues: (copy) v_u_106, (copy) v_u_86, (copy) v_u_85
	local v114 = p108.nuke and 1.48 or 1
	local v115 = p112 * 30
	local v116 = math.floor(v115) / 30
	local v117 = v114 * (0.54 + 0.52 * p113)
	local v118 = p108.nuke and 6 or 4
	for v119 = 1, v118 do
		local v120 = (v116 * 1.8 + v119 / v118) % 1
		local v121 = (1 - v120) * v117
		local v122 = 6.283185307179586 * v119 / v118
		if p108.key == "shadow" then
			local v123 = v120 * v117
			v_u_106(p107, v119 + 5, p109, "coal", p110 + v_u_86(v122) * 64 * v123, p111 - (v_u_85(v122) * 23 + 42) * 4 * v123 * (1 - v120) + 42 * v123, (10 + 10 * v120) * v117, 190 * v120 + v119 * 70, 0.08 + v120 * v120 * 0.89)
		elseif p108.key == "regressor" then
			local v124 = v119 % 2 == 0 and 1 or -1
			v_u_106(p107, v119 + 5, p109, "shard", p110 + v124 * v121 * 91, p111 - v124 * v121 * 46 + v_u_85(v122) * 11 * v121, (v_u_85(v120 * 3.141592653589793) * 42 + 13) * v117, v_u_85(v122) * 6 + -4, (1 - v_u_85(v120 * 3.141592653589793)) * 0.8 + 0.12)
		else
			local v125 = v122 + v116 * 4.2
			v_u_106(p107, v119 + 5, p109, "ember", p110 + v_u_86(v125) * 96 * v121, p111 + v_u_85(v125) * 67 * v121, (v_u_85(v120 * 3.141592653589793) * 30 + 20) * v117, math.deg(v125) + 75, (1 - v_u_85(v120 * 3.141592653589793)) * 0.75 + 0.07)
		end
	end
end
local function v_u_154(p127, p128, p129, p130, p131, p132, p133) -- name: scatter
	-- upvalues: (copy) v_u_87, (copy) v_u_106, (copy) v_u_86, (copy) v_u_85
	local v134 = v_u_87(p133 / 0.5, 0, 1)
	local v135 = v134 * 24
	local v136 = math.floor(v135) / 24
	local v137 = 1 - (1 - v136) ^ 3
	local v138 = v_u_87((v134 - 0.24) / 0.76, 0, 1)
	local v139 = p128.nuke and 8 or 6
	for v140 = 1, v139 do
		local v141 = v140 % 2 == 1 and -1 or 1
		local v142 = v140 * 17 % 11 / 11
		if p128.key == "shadow" then
			local v143 = v136 * (v142 * 0.39 + 1.04)
			local v144 = math.min(1, v143)
			local v145 = v144 * 4 * (1 - v144)
			local v146 = v141 * (v144 * 0.64 + 0.12) * p132 * (v142 * 0.57 + 0.64)
			local v147 = p132 * (0.29 - (v142 * 0.42 + 0.31) * v145)
			v_u_106(p127, v140 + 11, p129, "coal", p130 + v146, p131 + v147, (v142 * 0.11 + 0.062) * p132 * (1 - v144 * 0.44), v140 * 42 + v144 * v141 * 210, v138)
		elseif p128.key == "regressor" then
			local v148 = v141 * p132 * (v137 * 0.83 + 0.13) * (v142 * 0.53 + 0.6)
			local v149 = v148 * (v142 * 0.53 + -0.68) + p132 * (v136 * 0.1 * v136 - 0.06)
			v_u_106(p127, v140 + 11, p129, "shard", p130 + v148, p131 + v149, (v142 * 0.36 + 0.19) * p132 * (1 - v136 * 0.75), v142 * 32 + -15 + v141 * v136 * 28, v138)
		else
			local v150 = (v140 - 1) * 2 * 3.141592653589793 / v139
			local v151 = p132 * (v137 * 0.56 + 0.1) * (v142 * 0.49 + 0.7)
			local v152 = v151 * v_u_86(v150) - p132 * 0.22 * v137
			local v153 = v151 * v_u_85(v150) * 0.71 - p132 * 0.31 * v136 * v136
			v_u_106(p127, v140 + 11, p129, "ember", p130 + v152, p131 + v153, (v142 * 0.19 + 0.2) * p132 * (1 - v134 * 0.64), math.deg(v150) + v141 * v136 * 81, v138)
		end
	end
end
function v_u_6.Draw(p155, p156, p157) -- name: Draw
	-- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_87, (copy) v_u_2, (copy) v_u_126, (copy) v_u_85, (copy) v_u_86, (copy) v_u_84, (copy) v_u_106, (copy) v_u_154
	local v158 = p156.bossNuke
	if v158 and not p155.cast then
		local v159 = p155.view(v158.id)
		if v159 and v159.data.raidBoss then
			p155:Begin(v159.data, v159.data.target, v158.untilAt - 3.5, true)
		end
	end
	local v160 = p155.cast
	if v160 then
		local v161 = p155.view(v160.id)
		if v161 and (v161.x and (v160.contact + 0.57 >= p157 and (v161.data.hp > 0 or v160.hitCount ~= 0))) then
			local v162 = v_u_7[v160.key]
			local v163 = p157 - v160.at
			if v163 >= 0 then
				local v164 = v160.nuke and v160.contact or v160.at + v162.launch
				if p157 < v164 or v160.nuke and not v160.detonated then
					local v165, v166 = v_u_4.Point(v161, v162.socket)
					if not v165 then
						return
					end
					local v167 = v163 / (v164 - v160.at)
					local v168 = math.clamp(v167, 0, 1)
					if v160.key == "twin" then
						local v169, v170 = v_u_4.Point(v161, "hand")
						if v169 then
							local v171 = v_u_87((v168 - 0.4) / 0.52, 0, 1)
							local v172 = v171 * v171 * (3 - v171 * 2)
							v165 = v169 + (v165 - v169) * v172
							v166 = v170 + (v166 - v170) * v172
						end
					end
					local v173 = v163 * (v160.nuke and 9 or 14)
					local v174 = math.sin(v173)
					if v_u_2.Assets.RaidOmenFX then
						v_u_126(p155, v160, v162, v165, v166, v163, v168)
					end
					p155:Image(1, v162, 1, v165, v166, (v160.nuke and 72 or 47) + v168 * (v160.nuke and 99 or 47) + v174 * 6, 0.2 - v168 * 0.17, v174 * 4)
				elseif p157 <= v160.contact + 0.24 then
					local v175, v176 = v_u_4.Point(v161, v162.socket)
					if not v175 then
						return
					end
					local v177 = v160.target
					if v177 then
						v177 = p155.view(v160.target)
					end
					local v178 = v175 - 80
					local v179
					if v177 and v177.x then
						v178 = v177.x
						v179 = v177.y - (v177.bodyHeight or 120) * 0.52
					else
						v179 = v176
					end
					local v180
					if v160.nuke then
						v180 = 1
					else
						local v181 = p157 - v164
						local v182 = v160.contact - v164
						v180 = v_u_87(v181 / math.max(0.12, v182), 0, 1)
					end
					local v183 = 1 - (1 - v180) ^ 2
					local v184 = v_u_87((p157 - v160.contact) / 0.24, 0, 1)
					local v185 = v160.nuke and 1.34 or 1.08
					local v186 = v162.release * v185 * (0.66 + 0.34 * v183) * (1 - v184 * 0.2)
					local v187 = v179 - v176
					local v188 = v175 - v178
					local v189 = math.max(1, v188)
					local v190 = math.atan2(v187, v189)
					local v191 = v_u_87(-math.deg(v190), -40, 40)
					if v160.key == "twin" then
						local v192 = math.rad(v191)
						local v193 = (v178 - v175) ^ 2 + (v179 - v176) ^ 2
						local v194 = math.sqrt(v193)
						local v195 = math.min(1700, v194) * (0.17 + 0.83 * v180)
						local v196 = v195 / 0.74
						local v197 = math.max(60, v196)
						local v198 = math.min(v186, v197)
						local v199 = p157 * 30
						local v200 = v_u_85(math.floor(v199) * 1.7) * 0.085 + 1
						if v_u_2.Assets.RaidOmenFX and v198 * 0.59 < v195 then
							local v201 = v198 * 0.24
							local v202 = v195 - v201
							local v203 = (v195 + v201) * 0.5
							p155:Image(6, v162, 2, v175 - v_u_86(v192) * v203, v176 - v_u_85(v192) * v203, v186 * (0.63 - v184 * 0.34) * v200, v184, v191, 0.5, v202, v_u_84.flame)
							for v204 = 1, 4 do
								local v205 = (p157 * 3.4 + v204 * 0.25) % 1
								local v206 = (v204 % 2 == 0 and 1 or -1) * v186 * (0.11 + 0.16 * v205)
								local v207 = v201 + v205 * v202
								v_u_106(p155, v204 + 6, v162, "ember", v175 - v_u_86(v192) * v207 - v_u_85(v192) * v206, v176 - v_u_85(v192) * v207 + v_u_86(v192) * v206, v186 * (0.31 + 0.29 * v205), v191 + v_u_85(v205 * 6.28) * 12, v184 + 0.5 * v205)
							end
						end
						p155:Image(1, v162, 2, v175, v176, v198 * v200, v184, v191, 0.79, v198)
					elseif v160.key == "regressor" then
						local v208 = v191 + (-27 * (1 - v183) + v184 * 13)
						local v209 = v186 * (1 + v183 * 0.29)
						p155:Image(1, v162, 2, v175, v176, v186, v184, v208, 0.84, v209)
						if v_u_2.Assets.RaidOmenFX then
							p155:Image(6, v162, 2, v175 + 6, v176 - 7, v186 * 0.82, v184 * 0.49 + 0.51, v208 - 14, 0.84, v209 * 0.88)
							for v210 = 1, 4 do
								local v211 = v210 * 0.135 * v209
								local v212 = v208 + 7
								local v213 = math.rad(v212)
								v_u_106(p155, v210 + 6, v162, "shard", v175 - v211 * v_u_86(v213), v176 - v211 * v_u_85(v213) + v186 * 0.16 * v_u_85(v210 * 0.82), v186 * (0.38 - v210 * 0.038), v208 + 19 - v210 * 8, v184 + v210 * 0.15)
							end
						end
					else
						local v214 = v191 + (32 * (1 - v183) - v184 * 18)
						p155:Image(1, v162, 2, v175, v176, v186, v184, v214, 0.84)
						for v215 = 1, 4 do
							local v216 = v214 + v215 * 9
							local v217 = math.rad(v216)
							v_u_106(p155, v215 + 5, v162, "arc", v175 - v186 * 0.32 * v_u_86(v217), v176 - v186 * (v215 * 0.078 + 0.1) - v186 * 0.32 * v_u_85(v217), v186 * (0.63 - v215 * 0.054), v214 + v215 * 8, v184 + v215 * 0.16)
						end
					end
				end
				for v218, v219 in pairs(v160.hits) do
					local v220 = p157 - v219.at
					local v221 = p155.view(v218)
					if v220 < 0 or (v220 >= 0.52 or not (v221 and v221.x)) then
						continue
					end
					local v222 = v221.x
					local v223 = v221.y - (v221.bodyHeight or 120) * 0.52
					local v224 = v218 ~= v160.target and not v160.hits[v160.target]
					if v224 then
						v224 = v219.slot == 2
					end
					local v225 = v162.impact * (v224 and 1 or 0.61) * (v160.nuke and 1.42 or 1.14)
					if v160.key == "shadow" then
						v223 = v221.y - v225 * 0.32
					end
					if v224 and v_u_2.Assets.RaidOmenFX then
						v_u_154(p155, v160, v162, v222, v223, v225, v220)
					end
					local v226 = v220 > 0.19
					local v227 = v226 and 1 + 0.2 * (v220 - 0.19)
					if not v227 then
						local v228 = v220 / 0.075
						v227 = math.min(1, v228) * 0.27 + 0.73
					end
					local v229 = v225 * v227
					local v230 = v226 and ((v220 - 0.19) * 14 or 0) or 0
					if v160.key == "shadow" and not v226 then
						v230 = (v229 - v225) * 0.32
					end
					p155:Image(v219.slot, v162, v226 and 4 or 3, v222, v223 - v230, v229, v226 and (v220 - 0.19) / 0.33 or (v224 and 0 or 0.14))
				end
			end
		else
			p155:Clear()
			return
		end
	else
		return
	end
end
function v_u_6.Update(p231, p232, p233, p234) -- name: Update
	-- upvalues: (copy) v_u_2
	local v235 = p231.drawn
	table.clear(v235)
	if p234 and (p232.mode == "raid" and (v_u_2.Assets.RaidOmenFX and not p231.pin)) then
		local v236 = Instance.new("ImageLabel")
		v236.Name = "OmenWarm"
		v236.Image = v_u_2.Assets.RaidOmenFX
		v236.BackgroundTransparency = 1
		v236.ImageTransparency = 0.99
		v236.Size = UDim2.fromOffset(4, 4)
		v236.Parent = p231.parent
		p231.pin = v236
	elseif p231.pin and (not p234 or p232.mode ~= "raid") then
		p231.pin:Destroy()
		p231.pin = nil
	end
	p231.release:Paint(p233, p234, false)
	if p234 then
		p231:Draw(p232, p233)
	end
	for v237, v238 in pairs(p231.pool) do
		if p231.drawn[v237] or not v238.Visible then
			continue
		end
		v238.Visible = false
	end
end
return v_u_6
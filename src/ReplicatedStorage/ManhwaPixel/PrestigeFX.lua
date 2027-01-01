-- Path : ReplicatedStorage.ManhwaPixel.PrestigeFX
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.RosterEightVisuals)
local v_u_3 = require(script.Parent.SpriteCrops).PrestigeEffects
local v_u_4 = require(script.Parent.SkillSockets)
local v_u_5 = { "rbxassetid://94898276150090", "rbxassetid://116651126479327" }
local v_u_6 = require(script.Parent.SeasonArt).relics
local v_u_7 = {
	["gun"] = 7,
	["goo"] = 5,
	["endorsi"] = 6,
	["irene"] = 2,
	["jooheon"] = 4,
	["chloe"] = 2,
	["seolhwa"] = 5,
	["johan"] = 3,
	["vasco"] = 1,
	["zack"] = 8,
	["jaeha"] = 6,
	["enryu"] = 8,
	["evan"] = 2,
	["seolah"] = 7,
	["ran"] = 5,
	["julian"] = 8,
	["desir"] = 1,
	["minbyung"] = 5,
	["romantica"] = 4,
	["hwaryun"] = 3,
	["akari"] = 2
}
local v_u_8 = {
	["reader"] = {
		1,
		46,
		-48,
		0.65
	},
	["squire"] = {
		2,
		36,
		46,
		0.48
	},
	["healer"] = {
		3,
		42,
		47,
		0.54
	},
	["blade"] = {
		4,
		44,
		-46,
		0.47
	},
	["strategist"] = {
		5,
		46,
		-50,
		0.78
	},
	["waveborn"] = {
		6,
		45,
		45,
		0.7
	},
	["regressor"] = {
		7,
		48,
		-48,
		0.51
	},
	["beast"] = {
		8,
		53,
		-50,
		0.46
	},
	["artisan"] = {
		9,
		49,
		-54,
		0.66
	},
	["heiress"] = {
		10,
		52,
		-49,
		0.57
	},
	["bulwark"] = {
		11,
		49,
		-55,
		0.43
	},
	["bloodwing"] = {
		12,
		50,
		-45,
		0.42
	},
	["arbiter"] = {
		13,
		51,
		44,
		0.54
	},
	["chung"] = {
		14,
		46,
		-45,
		0.57
	},
	["cheon"] = {
		15,
		55,
		-48,
		0.69
	},
	["gongja"] = {
		16,
		41,
		42,
		0.51
	},
	["lloyd"] = {
		17,
		39,
		-46,
		0.43
	},
	["hansoo"] = {
		18,
		50,
		-48,
		0.54
	},
	["sooyoung"] = {
		19,
		53,
		47,
		0.64
	},
	["sangah"] = {
		20,
		50,
		45,
		0.47
	}
}
local v_u_9 = require(script.Parent.AwakeField)
local v_u_10 = require(script.Parent.AwakeCastFX)
local function v_u_20(p11, p12, p13) -- name: propFrame
	-- upvalues: (copy) v_u_5
	local v14 = p12 - 1
	local v15 = v_u_5
	local v16 = v14 / 16
	p11.Image = v15[math.floor(v16) + 1]
	local v17 = Vector2.new
	local v18 = (v14 % 4 + (p13 and 1 or 0)) * 256
	local v19 = v14 % 16 / 4
	p11.ImageRectOffset = v17(v18, math.floor(v19) * 256)
	p11.ImageRectSize = Vector2.new(p13 and -256 or 256, 256)
end
local v_u_21 = require(script.Parent.RoseAura)
local v_u_22 = require(script.Parent.ValorAura)
local v_u_23 = {}
v_u_23.__index = v_u_23
function v_u_23.new(p24, p25, p26) -- name: new
	-- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_23
	local v27 = {
		["parent"] = nil,
		["view"] = nil,
		["point"] = nil,
		["idles"] = nil,
		["idlePool"] = nil,
		["field"] = nil,
		["cast"] = nil,
		["bursts"] = nil,
		["burstPool"] = nil,
		["created"] = 0,
		["parent"] = p24,
		["view"] = p25,
		["point"] = p26,
		["idles"] = {},
		["idlePool"] = {},
		["field"] = v_u_9.new(p24),
		["cast"] = v_u_10.new(p24, p25),
		["bursts"] = {},
		["burstPool"] = {}
	}
	local v28 = v_u_23
	return setmetatable(v27, v28)
end
function v_u_23.Clear(p29) -- name: Clear
	p29.cast:Clear()
	for v30, v31 in pairs(p29.idles) do
		v31.Visible = false
		local v32 = p29.idlePool
		table.insert(v32, v31)
		p29.idles[v30] = nil
	end
	for v33 in pairs(p29.field.active) do
		p29.field:Hide(v33)
	end
	for _, v34 in ipairs(p29.bursts) do
		v34.image.Visible = false
		local v35 = p29.burstPool
		local v36 = v34.image
		table.insert(v35, v36)
	end
	local v37 = p29.bursts
	table.clear(v37)
end
function v_u_23.Spawn(p38, p39, p40, p41, p42) -- name: Spawn
	-- upvalues: (copy) v_u_1
	if #p38.bursts < 8 then
		local v43 = table.remove(p38.burstPool)
		if not v43 then
			if p38.created >= 8 then
				return
			end
			local v44 = p38.parent
			v43 = Instance.new("ImageLabel")
			v43.Name = "PrestigeContact"
			v43.BackgroundTransparency = 1
			v43.ResampleMode = Enum.ResamplerMode.Pixelated
			v43.AnchorPoint = Vector2.new(0.5, 0.5)
			v43.Image = v_u_1.Assets.PrestigeEffects
			v43.Visible = false
			v43.Parent = v44
			p38.created = p38.created + 1
		end
		local v45 = p38.bursts
		local v46 = {
			["image"] = v43,
			["caster"] = p39.id,
			["target"] = p40,
			["at"] = p41,
			["kind"] = p42,
			["side"] = p39.side,
			["duration"] = p42 == "thunder" and 0.58 or 0.38
		}
		table.insert(v45, v46)
	end
end
function v_u_23.Update(p47, p48, p49, p50, p51) -- name: Update
	-- upvalues: (copy) v_u_8, (copy) v_u_22, (copy) v_u_2, (copy) v_u_7, (copy) v_u_1, (copy) v_u_6, (copy) v_u_21, (copy) v_u_20, (copy) v_u_3, (copy) v_u_4
	if not p50 then
		if next(p47.idles) or (next(p47.field.active) or (next(p47.cast.casts) or (#p47.cast.active > 0 or #p47.bursts > 0))) then
			p47:Clear()
		end
		return 0, 0
	end
	p47.cast:Update(p49)
	local v52 = {}
	local v53 = 0
	for _, v54 in pairs(p48 or {}) do
		local v55 = v54.key or v54.copiedKey
		local v56 = v_u_8[v55]
		local v57 = v_u_22.Has(v55)
		local v58 = v_u_2.Row[v55] or v_u_7[v55]
		local v59 = v54.summoned == true
		local v60 = p50 and (v54.hp > 0 and not (v59 or v54.look))
		if v60 then
			if v54.awake == true then
				v60 = v57 or (v56 or (v58 or (v55 == "sage" and true or v55 == "shadow")))
			else
				v60 = false
			end
		end
		if v60 then
			v60 = p47.view(v54.id)
		end
		if v60 and (v60.x and v59) then
			local v61 = p47.idles[v54.id]
			if v61 then
				v61.Visible = false
				local v62 = p47.idlePool
				table.insert(v62, v61)
				p47.idles[v54.id] = nil
			end
			p47.field:Draw(v54, v60, 22, p51)
			v52[v54.id] = true
			v53 = v53 + 1
		else
			if not (v60 and v60.x) then
				continue
			end
			v52[v54.id] = true
			local v63 = p47.idles[v54.id]
			if not v63 then
				v63 = table.remove(p47.idlePool)
				if not v63 then
					local v64 = p47.parent
					v63 = Instance.new("ImageLabel")
					v63.Name = "PrestigeIdle"
					v63.BackgroundTransparency = 1
					v63.ResampleMode = Enum.ResamplerMode.Pixelated
					v63.AnchorPoint = Vector2.new(0.5, 0.5)
					v63.Image = v_u_1.Assets.PrestigeEffects
					v63.Visible = false
					v63.Parent = v64
				end
				p47.idles[v54.id] = v63
			end
			if not v63 then
				continue
			end
			v53 = v53 + 1
			local v65 = v60.bodyHeight or 132
			local v66 = v54.side == 2
			local v67 = v_u_6[v55]
			local v68 = v55 == "yuri" and true or v55 == "heiress"
			if v57 then
				v_u_22.Draw(p47.field, v63, v54, v60, p51, v55)
			elseif v68 then
				v_u_21.Draw(p47.field, v63, v54, v60, p51, v55)
			elseif v67 then
				local v69 = v66 and -1 or 1
				local v70 = p51 * (2.05 + 0.13 * (v67 % 4)) + v67 * 0.61
				local v71 = v54.pose == "special" and 1 or 0
				local v72 = v65 * ((v67 == 11 and 0.405 or 0.335) + math.sin(v70) * 0.012 + 0.055 * v71)
				if v55 == "irene" then
					v63.Image = v_u_1.Assets.HandOfMidas
					v63.ImageRectOffset = Vector2.new(v66 and 1024 or 0, 0)
					v63.ImageRectSize = Vector2.new(v69 * 1024, 1024)
				else
					local v73 = v67 - 1
					v63.Image = v_u_1.Assets.CircuitRelics
					local v74 = Vector2.new
					local v75 = (v73 % 5 + (v66 and 1 or 0)) * 200
					local v76 = v73 / 5
					v63.ImageRectOffset = v74(v75, math.floor(v76) * 200)
					v63.ImageRectSize = Vector2.new(v69 * 200, 200)
				end
				v63.Size = UDim2.fromOffset(v72, v72)
				v63.Position = UDim2.fromOffset(v60.x - v69 * v65 * (math.cos(v70) * 0.032 + 0.42), v60.y - v65 * (math.sin(v70) * 0.052 + 0.57))
				local v77 = v69 * 6
				local v78 = v70 * 0.78
				v63.Rotation = v77 * math.sin(v78)
				v63.ImageTransparency = math.cos(v70) * 0.055 + 0.065
				p47.field:DrawEmbers(v54, v60, v58, p51)
			elseif v55 == "urek" then
				if p47.field.active[v54.id] then
					p47.field:Hide(v54.id)
				end
				local v79 = p51 * 12
				local v80 = math.floor(v79) % 18
				local v81 = v65 * 1.615
				v63.Image = v_u_1.Assets.HunterUrek
				local v82 = Vector2.new
				local v83 = v80 % 6 * 168 + 2 + (v66 and 164 or 0)
				local v84 = v80 / 6
				v63.ImageRectOffset = v82(v83, math.floor(v84) * 168 + 514)
				v63.ImageRectSize = Vector2.new((v66 and -1 or 1) * 164, 164)
				v63.Position = UDim2.fromOffset(v60.x, v60.y - v65 * 0.64)
				v63.Size = UDim2.fromOffset(v81, v81)
				v63.ImageTransparency = 0
				v63.Rotation = 0
			elseif v58 then
				local v85 = v_u_1.Assets.RosterEightAuras
				if v85 then
					v63.Image = v85
					local v86 = v58 - 1
					local v87 = v66 and -1 or 1
					local v88 = Vector2.new
					local v89 = (v86 % 4 + (v66 and 1 or 0)) * 256
					local v90 = v86 / 4
					v63.ImageRectOffset = v88(v89, math.floor(v90) * 256)
					v63.ImageRectSize = Vector2.new(v87 * 256, 256)
					local v91 = p51 * (2.25 + v58 % 3 * 0.25) + v58 * 0.59
					local v92 = math.sin(v91)
					local v93 = v54.pose == "special" and 1 or 0
					local v94 = v65 * (v92 * 0.046 + 1.56 + v93 * 0.16)
					local v95 = UDim2.fromOffset
					local v96 = v91 * 0.8
					v63.Size = v95(v94 * (math.cos(v96) * 0.018 + 1), v94)
					local v97 = UDim2.fromOffset
					local v98 = v60.x
					local v99 = v87 * 3
					local v100 = v91 * 0.73
					v63.Position = v97(v98 + v99 * math.sin(v100), v60.y - v65 * 0.51 - v92 * 2)
					local v101 = v91 * 0.63
					v63.Rotation = v87 * (math.sin(v101) * 2.1)
					v63.ImageTransparency = 0.76 - v92 * 0.045 - v93 * 0.06
				end
				p47.field:DrawEmbers(v54, v60, v58, p51)
			elseif v56 then
				local v102 = v56[1] - 1
				local v103 = p51 * 2.6 + v102
				local v104 = v66 and -1 or 1
				local v105 = v56[2] * (v54.pose == "special" and 1.15 or 1)
				v_u_20(v63, v56[1], v66)
				v63.Size = UDim2.fromOffset(v105, v105)
				v63.Position = UDim2.fromOffset(v60.x + v104 * (v56[3] + math.cos(v103) * 4), v60.y - v65 * v56[4] + math.sin(v103) * 5)
				local v106 = v104 * 5
				local v107 = v103 * 0.8
				v63.Rotation = v106 * math.sin(v107)
				v63.ImageTransparency = math.cos(v103) * 0.06 + 0.07
			else
				v63.Image = v_u_1.Assets.PrestigeEffects
				local v108 = (v55 == "sage" and 0 or 2) * 4
				local v109 = p51 * 4
				local v110 = v_u_3[v108 + math.floor(v109) % 4 + 1]
				v63.ImageRectOffset = Vector2.new(v110.x + (v66 and (v110.w or 0) or 0), v110.y)
				v63.ImageRectSize = Vector2.new(v66 and -v110.w or v110.w, v110.h)
				local v111
				if v55 == "sage" then
					local v112 = p51 * 3.4
					v111 = v65 * (math.sin(v112) * 0.044 + 1.29 + (v54.pose == "special" and 0.16 or 0)) or 196
				else
					v111 = 196
				end
				v63.Size = UDim2.fromOffset(v111, v111 * v110.h / v110.w)
				local v113 = UDim2.fromOffset
				local v114 = v60.x
				local v115 = v60.y
				local v116
				if v55 == "sage" then
					local v117 = p51 * 2.8
					v116 = math.sin(v117) * 0.019 + 0.74 or 0.46
				else
					v116 = 0.46
				end
				v63.Position = v113(v114, v115 - v65 * v116)
				v63.Rotation = 0
				v63.ImageTransparency = v55 == "sage" and 0.12 or 0.32
			end
			v63:SetAttribute("Hunter", v55)
			v63.ZIndex = v60.frame.ZIndex - 1
			local v118 = v60.frame.Visible
			if v118 then
				v118 = v57 or (v68 or ((v55 == "urek" or v67 ~= nil) and true or (not v58 or v_u_1.Assets.RosterEightAuras ~= nil)))
			end
			v63.Visible = v118
			local v119 = v58 and 22 + v58 or (v56 and v56[1] or (v55 == "sage" and 21 or 22))
			if not v57 then
				p47.cast:Warm(v119)
			end
			if v58 or (v68 or v57) then
				continue
			end
			p47.field:Draw(v54, v60, v119, p51)
		end
	end
	for v120, v121 in pairs(p47.idles) do
		if v52[v120] then
			continue
		end
		v121.Visible = false
		local v122 = p47.idlePool
		table.insert(v122, v121)
		p47.idles[v120] = nil
	end
	for v123 in pairs(p47.field.active) do
		if v52[v123] then
			continue
		end
		p47.field:Hide(v123)
	end
	for v124 = #p47.bursts, 1, -1 do
		local v125 = p47.bursts[v124]
		local v126 = p49 - v125.at
		if v125.duration < v126 or not p50 then
			v125.image.Visible = false
			local v127 = p47.burstPool
			local v128 = v125.image
			table.insert(v127, v128)
			table.remove(p47.bursts, v124)
		elseif v126 >= 0 then
			local v129 = v125.kind == "thunder"
			local v130 = v126 / v125.duration * 4
			local v131 = math.floor(v130)
			local v132 = (v129 and 4 or 12) + math.min(3, v131) + 1
			local v133 = v125.image
			local v134 = v125.side == 2
			local v135 = v_u_3[v132]
			v133.ImageRectOffset = Vector2.new(v135.x + (v134 and (v135.w or 0) or 0), v135.y)
			v133.ImageRectSize = Vector2.new(v134 and -v135.w or v135.w, v135.h)
			local v136 = p47.view(v125.caster)
			local v137, v138
			if v129 then
				v137, v138 = p47.point(v125.target or v125.caster)
			else
				v137, v138 = v_u_4.Point(v136, "hand")
			end
			if v137 and v136 then
				local v139 = v129 and 0.8 or 0.62
				v125.image.Size = UDim2.fromOffset(v135.w * v139, v135.h * v139)
				v125.image.AnchorPoint = v129 and Vector2.new(0.5, 1) or Vector2.new(v125.side == 2 and 0.88 or 0.12, 0.5)
				v125.image.Position = UDim2.fromOffset(v137, v138)
				v125.image.ZIndex = v136.frame.ZIndex + 3
				local v140 = v125.image
				local v141 = (v126 / v125.duration - 0.72) / 0.28
				v140.ImageTransparency = math.clamp(v141, 0, 1)
				v125.image.Visible = true
			else
				v125.image.Visible = false
			end
		else
			v125.image.Visible = false
		end
	end
	return v53, #p47.bursts
end
return v_u_23
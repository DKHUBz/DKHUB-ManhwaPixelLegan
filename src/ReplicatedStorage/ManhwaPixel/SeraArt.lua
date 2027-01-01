-- Path : ReplicatedStorage.ManhwaPixel.SeraArt
local v_u_1 = require(script.Parent.SeraRoster)
local v2 = {}
local v_u_3 = require(script.Parent.EncoreStage)
local function v_u_7(p4, p5) -- name: track
	-- upvalues: (copy) v_u_3
	if not p5.encore then
		local v_u_6 = v_u_3.new(p4.c, p4.ground, "Sera")
		p5.encore = v_u_6
		p5.frame.Destroying:Once(function()
			-- upvalues: (ref) v_u_3, (copy) v_u_6
			v_u_3.close(v_u_6)
		end)
	end
	return p5.encore
end
local v_u_8 = Color3.fromHex("25DFB1")
local v_u_9 = Color3.fromHex("F5FFF2")
local v_u_10 = Color3.fromHex("10645F")
local v_u_11 = Color3.fromHex("FFCF63")
local function v_u_22(p12, p13, p14, p15, p16) -- name: tile
	-- upvalues: (copy) v_u_1
	local v17 = p13 and 256 or 0
	local v18 = (p14 - 1) * 256
	local v19 = 255
	local v20 = 254
	if p16 then
		v18 = v18 + 37
		v17 = v17 + 6
		v19 = 146
		v20 = 146
	elseif p14 == 1 then
		v19 = 222
	elseif p13 and p14 == 2 then
		v19 = 257
		v18 = 248
	elseif p13 and p14 == 3 then
		v18 = 509
	end
	p12.ResampleMode = Enum.ResamplerMode.Pixelated
	p12.Image = v_u_1.id
	p12.ImageRectOffset = Vector2.new(v18 + (p15 and v19 and v19 or 0), v17)
	local v21 = Vector2.new
	if p15 then
		v19 = -v19 or v19
	end
	p12.ImageRectSize = v21(v19, v20)
end
function v2.portrait(p23, p24) -- name: portrait
	-- upvalues: (copy) v_u_1
	p23:SetAttribute("PortraitArt", "Sera")
	p23:SetAttribute("SpriteFrame", nil)
	local v25 = p23:GetAttribute("BoxSize")
	if v25 then
		local v26
		if p23:GetAttribute("PortraitCrop") and v25 then
			v26 = v25
		else
			local v27 = v25 * 222 / 254
			v26 = math.round(v27)
		end
		p23.Size = UDim2.fromOffset(v26, v25)
		local v28 = UDim2.fromOffset
		local v29 = p23:GetAttribute("BoxX")
		local v30 = (v25 - v26) / 2
		p23.Position = v28(v29 + math.floor(v30), p23:GetAttribute("BoxY"))
	end
	local v31 = p24 and 256 or 0
	local v32 = 0
	local v33, v34
	if p23:GetAttribute("PortraitCrop") then
		v32 = v32 + 37
		v31 = v31 + 6
		v33 = 146
		v34 = 146
	else
		v33 = 222
		v34 = 254
	end
	p23.ResampleMode = Enum.ResamplerMode.Pixelated
	p23.Image = v_u_1.id
	p23.ImageRectOffset = Vector2.new(v32 + 0, v31)
	p23.ImageRectSize = Vector2.new(v33, v34)
	return p23
end
local function v_u_56(p_u_35, p_u_36) -- name: pixels
	local v_u_37 = {}
	local v_u_38 = 0
	return {
		["rect"] = function(p39, p40, p41, p42, p43, p44, p45) -- name: rect
			-- upvalues: (ref) v_u_38, (copy) v_u_37, (copy) p_u_36, (copy) p_u_35
			v_u_38 = v_u_38 + 1
			local v46 = v_u_37[v_u_38]
			if not v46 then
				if v_u_38 > 104 then
					v_u_38 = v_u_38 - 1
					return
				end
				v46 = Instance.new("Frame")
				v46.Name = "Gale"
				v46.BorderSizePixel = 0
				v46.AnchorPoint = Vector2.new(0.5, 0.5)
				v46.ZIndex = p_u_36
				v46.Parent = p_u_35
				v_u_37[v_u_38] = v46
			end
			v46.Visible = true
			local v47 = UDim2.fromOffset
			local v48 = p39 / 2
			local v49 = math.round(v48) * 2
			local v50 = p40 / 2
			v46.Position = v47(v49, math.round(v50) * 2)
			local v51 = UDim2.fromOffset
			local v52 = math.round(p41)
			local v53 = math.max(2, v52)
			local v54 = math.round(p42)
			v46.Size = v51(v53, (math.max(2, v54)))
			v46.Rotation = p43
			v46.BackgroundColor3 = p44
			v46.BackgroundTransparency = p45 or 0
		end,
		["finish"] = function() -- name: finish
			-- upvalues: (ref) v_u_38, (copy) v_u_37
			for v55 = v_u_38 + 1, #v_u_37 do
				v_u_37[v55].Visible = false
			end
			v_u_38 = 0
		end
	}
end
function v2.actor(p57, p58, p59, p60) -- name: actor
	-- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_22, (copy) v_u_56, (copy) v_u_11, (copy) v_u_8, (copy) v_u_9, (copy) v_u_10
	local v61 = p58.image
	local v62 = p59.side == 2
	local v63 = v_u_7(p57, p58)
	local v64 = v_u_3.draw(v63, p57, p59.id, p59, p57.c.p.settings.fx)
	local v65 = p57.clock
	local v66 = p58.gale
	local v67 = p59.pose == "run" and 2 or 1
	local v68 = nil
	local v69 = nil
	if v66 then
		v69 = v65 - v66.at
		v68 = v66.pose
		if v66.life < v69 or p59.hp <= 0 then
			p58.gale = nil
			v68 = nil
		elseif v69 >= 0 then
			if v68 == "ult" then
				v67 = v69 < 0.26 and 2 or (v69 < 0.54 and 3 or (v69 < 2.82 and 4 or 1))
			elseif v68 == "skill" then
				v67 = (v69 < 0.16 or v69 < 1.82 and (v69 > 0.72 and v69 < 0.84 or v69 > 1.22 and v69 < 1.35)) and 2 or (v69 < 1.93 and 3 or 1)
			else
				v67 = v69 < 0.12 and 2 or (v69 < 0.53 and 3 or 1)
			end
		end
	elseif p59.pose == "attack" and p60 < 0.55 then
		v67 = 3
	end
	local v70 = v62 and -1 or 1
	local v71, _ = v_u_3.sample(v63, v65)
	local v72, v73
	if v64 and (v71 and (v68 == "ult" or v68 == "skill")) and v63.at == v66.at then
		v67 = v71[2] + 1
		local v74 = v71[3] * 1.45
		v72 = v70 * math.round(v74)
		local v75 = v71[4] * 1.45
		v73 = math.round(v75)
	else
		v72 = 0
		v73 = 0
	end
	v_u_22(v61, p59.awake, v67, v62, false)
	local v76 = v61.ImageRectSize.X
	local v77 = math.abs(v76) * 174 / 254
	local v78 = math.round(v77)
	v61.Size = UDim2.fromOffset(v78, 174)
	local v79 = UDim2.fromOffset
	local v80 = (174 - v78) / 2
	local v81 = math.floor(v80) + -2 + v72
	local v82 = v73 + 7
	local v83
	if v67 == 1 then
		local v84 = v65 * 4
		local v85 = math.sin(v84)
		v83 = math.round(v85) or 0
	else
		v83 = 0
	end
	v61.Position = v79(v81, v82 + v83)
	if not p58.galeAura and (p59.awake and p57.c.p.settings.fx) then
		p58.galeAura = v_u_56(p58.frame, v61.ZIndex + 1)
	end
	if p58.galeAura then
		local v86 = p58.galeAura.rect
		if p57.c.p.settings.fx and (p59.hp > 0 and p59.awake) then
			for v87 = 1, 13 do
				local v88 = (v65 * 0.48 + v87 * 0.38197) % 1
				local v89 = v72 + 85
				local v90 = v88 * 3.1 + v87
				local v91 = v89 + math.cos(v90) * 76
				local v92 = v73 + 168 - 156 * v88
				local v93 = v91 - 85 - v72
				if math.abs(v93) <= 35 and v92 <= 130 then
					continue
				end
				v86(v91, v92, 4, 8, 35, v87 % 3 == 0 and v_u_11 or v_u_8, 0.12)
				v86(v91 + 3, v92 + 7, 3, 4, 35, v_u_9, 0.22)
			end
		end
		p58.galeAura.finish()
	end
	if v64 and v68 ~= "shot" then
		if p58.galeFX then
			p58.galeFX.finish()
		end
		return
	elseif v66 and p58.gale then
		if p57.c.p.settings.fx then
			if not p58.galeFX then
				local v_u_94 = Instance.new("Frame")
				v_u_94.Name = "SeraVolley"
				v_u_94.Size = UDim2.fromScale(1, 1)
				v_u_94.BackgroundTransparency = 1
				v_u_94.ZIndex = 104
				v_u_94.Parent = p57.effects
				p58.frame.Destroying:Once(function()
					-- upvalues: (copy) v_u_94
					v_u_94:Destroy()
				end)
				p58.galeFX = v_u_56(v_u_94, 105)
			end
			local v95, v96 = p57:Point(p59.id, true)
			local v97, v98 = p57:Point(v66.target)
			local v_u_99 = p58.galeFX.rect
			local v_u_100 = p59.awake and v_u_11 or v_u_8
			local function v120(p101, p102, p103, p104, p105, p106) -- name: shaft
				-- upvalues: (copy) v_u_99, (ref) v_u_9, (copy) v_u_100, (ref) v_u_8, (ref) v_u_10
				if p105 >= 0 and p105 <= 1 then
					local v107 = p104 - p102
					local v108 = p103 - p101
					local v109 = math.atan2(v107, v108)
					local v110 = math.deg(v109)
					local v111 = math.cos(v109)
					local v112 = math.sin(v109)
					local v113 = p101 + (p103 - p101) * p105
					local v114 = p102 + (p104 - p102) * p105
					for v115 = 4, 1, -1 do
						local v116 = v115 * 30
						local v117 = p105 * 220
						local v118 = math.min(v116, v117)
						v_u_99(v113 - v111 * v118 * 0.5, v114 - v112 * v118 * 0.5, v118, p106 + v115 * 3, v110, v115 == 1 and v_u_9 or v115 == 2 and v_u_100 or (v115 == 3 and v_u_8 or v_u_10), v115 == 4 and 0.25 or 0)
					end
					for _, v119 in { -1, 1 } do
						v_u_99(v113 - v111 * 9 - v112 * v119 * 6, v114 - v112 * 9 + v111 * v119 * 6, 24, 5, v110 - v119 * 34, v_u_100)
					end
					v_u_99(v113, v114, 9, 9, v110 + 45, v_u_9)
				end
			end
			if v68 == "ult" then
				local v121 = v69 * 3
				local v122 = math.clamp(v121, 0, 1)
				local v123 = (3.1 - v69) * 3
				local v124 = v122 * math.clamp(v123, 0, 1)
				local v125 = v98 - 185
				local v126 = math.max(50, v125)
				for v127 = 1, 26 do
					local v128 = v65 * 2 + v127 * 3.141592653589793 / 13
					v_u_99(v97 + v124 * 109 * math.cos(v128), v126 + v124 * 23 * math.sin(v128), 17, 5, 0, v127 % 3 == 0 and v_u_11 or v_u_8)
				end
				v120(v95 + 63 * v70, v96 - 142, v97, v126, (v69 - 0.46) / 0.43, 8)
				for v129, v130 in ipairs({
					1.2,
					1.65,
					2.1,
					2.7
				}) do
					local v131 = 1 + (v69 - v130) / 0.37
					if v131 >= 0 and v131 <= 1 then
						for v132 = -2, 2 do
							v120(v97 + v132 * 42 - v70 * 22, v126, v97 + v132 * 19, v98 + math.abs(v132) * 8, v131, v129 == 4 and 10 or 5)
						end
					else
						if v131 <= 1 or v131 >= 1.5 then
							continue
						end
						for v133 = 1, 14 do
							local v134 = v133 * 3.141592653589793 / 7
							v_u_99(v97 + math.cos(v134) * (v131 - 1) * 187, v98 + math.sin(v134) * (v131 - 1) * 104, 23, 5, math.deg(v134), v133 % 2 == 1 and v_u_100 and v_u_100 or v_u_9)
						end
					end
				end
			else
				local v135 = v68 == "skill" and ({ 0.65, 1.15, 1.75 } or { 0.55 }) or { 0.55 }
				for v136, v137 in ipairs(v135) do
					local v138 = 1 + (v69 - v137) / 0.33
					v120(v95 + 57 * v70, v96 - 95, v97, v98, v138, v136 == 3 and 9 or 4)
					if v68 ~= "skill" then
						continue
					end
					for _, v139 in { -1, 1 } do
						if v138 < 0 or v138 > 1 then
							continue
						end
						local v140 = v95 + 57 * v70 + (v97 - v95 - 57 * v70) * v138
						local v141 = v96 - 95 + (v98 - v96 + 95) * v138
						for v142 = 0, 7 do
							local v143 = v140 - v70 * v142 * 10
							local v144 = v138 * 5 - v142 * 0.28
							v_u_99(v143, v141 + v139 * math.sin(v144) * 16, 13, 5, 0, v142 % 2 == 0 and v_u_100 and v_u_100 or v_u_8, 0.1)
						end
					end
				end
			end
			p58.galeFX.finish()
		elseif p58.galeFX then
			p58.galeFX.finish()
		end
	else
		if p58.galeFX then
			p58.galeFX.finish()
		end
		return
	end
end
function v2.event(p145, p146, p147) -- name: event
	-- upvalues: (copy) v_u_11, (copy) v_u_8, (copy) v_u_3, (copy) v_u_7
	local v148 = p145.views[p147.id]
	if not v148 then
		return false
	end
	local v149 = p146.kind
	if v149 == "ud1_contact" then
		if p145.c.p.settings.fx then
			local v150, v151 = p145:Point(p146.t)
			p145:Burst(v150, v151, p146.ultimate and v_u_11 or v_u_8, 8, 210)
		end
		if v148.encore and (v148.encore.audible and v148.encore.key) then
			return true
		end
		if v148.galeSound ~= p146.time then
			v148.galeSound = p146.time
			p145.c.audio:Play(p146.ultimate and "crit" or "hit2")
		end
		return true
	end
	local v152 = v149 == "attack" and "shot" or (v149 == "special" and "ult" or (v149 == "ud1_skill" and "skill" or false))
	if not v152 then
		return false
	end
	v148.gale = {
		["pose"] = v152,
		["at"] = p146.time,
		["target"] = p146.t,
		["life"] = v152 == "ult" and 3.15 or (v152 == "skill" and 2.2 or 0.85)
	}
	if v152 ~= "shot" then
		local v153 = (p147.awake and "awake" or "base") .. (v152 == "ult" and "Ult" or "Skill")
		if v_u_3.cast(v_u_7(p145, v148), v153, p146.time, p146.t) then
			return true
		end
	end
	p145.c.audio:Play(v152 == "ult" and "special" or (v152 == "skill" and "flurry" or "swing"))
	return true
end
return table.freeze(v2)
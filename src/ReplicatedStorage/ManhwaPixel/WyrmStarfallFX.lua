-- Path : ReplicatedStorage.ManhwaPixel.WyrmStarfallFX
local v_u_1 = require(script.Parent.VorakhMedia).fx
local v_u_2 = {}
local function v_u_24(p3, p4, p5, p6, p7, p8, p9, p10, p11, p12) -- name: put
	-- upvalues: (copy) v_u_1
	if p11 > 0 and p4.count < 28 then
		p4.count = p4.count + 1
		local v13 = p4.count
		local v14 = p4.pool[v13]
		if not v14 then
			v14 = Instance.new("ImageLabel")
			v14.Name = "WyrmStarfall"
			v14.AnchorPoint = Vector2.new(0.5, 0.5)
			v14.BackgroundTransparency = 1
			v14.ResampleMode = Enum.ResamplerMode.Pixelated
			v14.Parent = p3.effects
			p4.pool[v13] = v14
		end
		local v15 = v_u_1[p5]
		if p4.frames[v13] ~= p5 then
			p4.frames[v13] = p5
			v14.Image = v15.id
			v14.ImageRectOffset = Vector2.new(v15.x, v15.y)
			v14.ImageRectSize = Vector2.new(v15.w, v15.h)
		end
		v14.ZIndex = p12
		local v16 = UDim2.fromOffset
		local v17 = p6 / 2
		local v18 = math.round(v17) * 2
		local v19 = p7 / 2
		v14.Position = v16(v18, math.round(v19) * 2)
		local v20 = UDim2.fromOffset
		local v21 = p8 / 2
		local v22 = math.round(v21) * 2
		local v23 = p9 / 2
		v14.Size = v20(v22, math.round(v23) * 2)
		v14.Rotation = p10
		v14.ImageTransparency = 1 - math.clamp(p11, 0, 1)
		v14.Visible = true
	end
end
function v_u_2.clear(p25) -- name: clear
	local v26 = p25.starfall
	if v26 then
		for _, v27 in ipairs(v26.pool) do
			v27:Destroy()
		end
		p25.starfall = nil
	end
end
function v_u_2.event(p28, p29) -- name: event
	local v30 = p28.starfall
	if p29.kind == "pet_cast" and (p29.pixels and (p29.pixels[1] and p29.pixels[1][1] == "starfall")) then
		if not v30 then
			v30 = {
				["pool"] = nil,
				["frames"] = nil,
				["casts"] = nil,
				["count"] = 0,
				["pool"] = {},
				["frames"] = {},
				["casts"] = {}
			}
			p28.starfall = v30
		end
		local v31 = 580
		local v32 = {}
		local v33 = 0
		for _, v34 in ipairs(p29.pixels) do
			local v35 = v34[2]
			local v36, v37
			if p28.unitMap[v35] or p28.views[v35] then
				v36, v37 = p28:Point(v35)
			else
				v36 = nil
				v37 = nil
			end
			if not v36 then
				continue
			end
			local v38 = {
				["id"] = v34[2],
				["x"] = v36,
				["y"] = v37
			}
			table.insert(v32, v38)
			v33 = v33 + v36
			local v39 = v37 - 175
			v31 = math.min(v31, v39)
		end
		if #v32 ~= 0 then
			local v40, v41
			if p29.a == "PET" and (p28.pet and p28.pet.Visible) then
				v40 = p28.pet.Position.X.Offset
				v41 = p28.pet.Position.Y.Offset - p28.pet.Size.Y.Offset * 0.55
			else
				local v42 = p29.a == "PET" and "H1" or "E1_1"
				if p28.unitMap[v42] or p28.views[v42] then
					v40, v41 = p28:Point(v42)
				else
					v40 = nil
					v41 = nil
				end
			end
			v30.casts[p29.a] = {
				["at"] = p29.time,
				["wind"] = p29.windup or 0.45,
				["list"] = v32,
				["ox"] = v40 or 640,
				["oy"] = v41 or 350,
				["x"] = v33 / #v32,
				["y"] = math.max(135, v31)
			}
		end
	elseif p29.kind == "hit" and (v30 and p29.sourceKind == "ud1pet") then
		local v43 = v30.casts[p29.a]
		if v43 and (p29.n or 0) + (p29.absorbed or 0) > 0 then
			for _, v44 in ipairs(v43.list) do
				if v44.id ~= p29.t then
					continue
				end
				v44.hit = p29.time
				local v45 = p29.t
				local v46, v47
				if p28.unitMap[v45] or p28.views[v45] then
					v46, v47 = p28:Point(v45)
				else
					v46 = nil
					v47 = nil
				end
				if v46 then
					v44.x = v46
					v44.y = v47
				end
				p28:Burst(v44.x, v44.y, Color3.fromRGB(75, 255, 235), p28.reducedLayers and 3 or 6, 145)
				return
			end
		end
	else
		if p29.kind == "shield" and (p29.a == "PET" and p28.c.b.pet == "eclipse_wyrm") then
			if not v30 then
				v30 = {
					["pool"] = nil,
					["frames"] = nil,
					["casts"] = nil,
					["count"] = 0,
					["pool"] = {},
					["frames"] = {},
					["casts"] = {}
				}
				p28.starfall = v30
			end
			v30.ward = {
				["at"] = p29.time,
				["id"] = p29.t
			}
			p28.c.audio:Play("shield")
		end
		return
	end
end
local function v_u_103(p48, p49, p50, p51) -- name: draw
	-- upvalues: (copy) v_u_24
	local v52 = p48.reducedLayers
	local v53 = p50.wind * 0.64
	local v54 = p51 / v53
	local v55 = math.clamp(v54, 0, 1)
	if v55 < 1 then
		local v56 = p50.x - p50.ox
		local v57 = p50.y - p50.oy
		local v58 = v57 - 140 * (1 - 2 * v55)
		local v59 = math.atan2(v58, v56)
		local v60 = math.deg(v59) + 180
		local v61 = v56 * v55
		local v62 = v57 * v55 - 140 * v55 * (1 - v55)
		if not v52 then
			v_u_24(p48, p49, 3, p50.ox, p50.oy, 68, 68, v55 * 45, 1 - v55, 100)
		end
		v_u_24(p48, p49, 2, p50.ox + v61, p50.oy + v62, 106, 64, v60, 1, 102)
	end
	local v63 = (p51 - 0.08) / 0.24
	local v64 = math.clamp(v63, 0, 1)
	local v65 = (p51 - p50.wind) / 0.32
	local v66 = math.clamp(v65, 0, 1)
	local v67 = (64 + v64 * 86) * (1 - 0.3 * v66)
	local v68 = v_u_24
	local v69 = p50.x
	local v70 = p50.y
	local v71 = p51 * 105 / 2
	v68(p48, p49, 5, v69, v70, v67, v67, math.round(v71) * 2, v64 * (1 - v66), 96)
	for _, v72 in ipairs(p50.list) do
		if not v72.hit then
			local v73 = v72.id
			local v74, v75
			if p48.unitMap[v73] or p48.views[v73] then
				v74, v75 = p48:Point(v73)
			else
				v75 = nil
				v74 = nil
			end
			if v74 then
				v72.x = v74
				v72.y = v75
			end
		end
		local v76 = v72.hit
		if v76 then
			v76 = p51 - (v72.hit - p50.at)
		end
		local v77 = (p51 - v53) / (p50.wind - v53)
		local v78 = math.clamp(v77, 0, 1)
		local v79 = (p51 - p50.wind) / 0.2
		local v80 = math.clamp(v79, 0, 1)
		local v81 = v72.y + 28 - p50.y
		local v82 = math.max(98, v81)
		if v78 > 0 then
			local v83 = v82 * v78
			local v84 = v_u_24
			local v85 = v72.x
			local v86 = p50.y + v83 * 0.5
			local v87 = v82 * 0.64
			v84(p48, p49, 6, v85, v86, math.min(136, v87), v83, 0, (1 - v80) * 0.88, 94)
		end
		if not v76 or (v76 < 0 or v76 >= 0.45) then
			continue
		end
		local v88 = v76 / 0.45
		local v89 = math.clamp(v88, 0, 1)
		if not v52 then
			local v90 = 116 + 120 * (1 - (1 - v89) ^ 3)
			local v91 = v_u_24
			local v92 = v72.x
			local v93 = v72.y + 26
			local v94 = v90 * 0.48
			local v95 = 8 * v89 / 2
			v91(p48, p49, 8, v92, v93, v90, v94, math.round(v95) * 2, 0.88 * (1 - v89), 98)
		end
		local v96 = 142 - 66 * v89
		local v97 = v_u_24
		local v98 = v72.x
		local v99 = v72.y
		local v100 = 32 * v89 / 2
		local v101 = math.round(v100) * 2
		local v102 = v89 * 1.68
		v97(p48, p49, 3, v98, v99, v96, v96, v101, 1 - math.clamp(v102, 0, 1), 105)
	end
end
function v_u_2.draw(p104) -- name: draw
	-- upvalues: (copy) v_u_2, (copy) v_u_103, (copy) v_u_24
	local v105 = p104.starfall
	if v105 then
		if p104.c.p.settings.fx then
			local v106 = v105.count
			v105.count = 0
			for v107, v108 in pairs(v105.casts) do
				local v109 = p104.clock - v108.at
				if v108.wind + 0.58 <= v109 then
					v105.casts[v107] = nil
				else
					if v109 < 0 then
						continue
					end
					v_u_103(p104, v105, v108, v109)
				end
			end
			if v105.ward then
				local v110 = p104.clock - v105.ward.at
				local v111 = v105.ward.id
				local v112, v113
				if p104.unitMap[v111] or p104.views[v111] then
					v112, v113 = p104:Point(v111)
				else
					v112 = nil
					v113 = nil
				end
				if v112 and v110 < 0.62 then
					if v110 >= 0 then
						local v114 = v110 / 0.62
						local v115 = v114 * 3.141592653589793 * 0.7
						local v116 = math.sin(v115) * 66 + 82
						v_u_24(p104, v105, 8, v112, v113 + 35, v116, v116 * 0.42, 0, 1 - v114, 98)
						local v117 = v_u_24
						local v118 = v113 - 8 - 58 * v114
						local v119 = v114 * 90 / 2
						v117(p104, v105, 3, v112, v118, 42, 42, math.round(v119) * 2, 0.88 * (1 - v114), 105)
					end
				else
					v105.ward = nil
				end
			end
			for v120 = v105.count + 1, v106 do
				v105.pool[v120].Visible = false
			end
		else
			v_u_2.clear(p104)
		end
	else
		return
	end
end
return v_u_2
-- Path : ReplicatedStorage.JinwooPrototype.PixelVFX
local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = Color3.fromRGB(164, 85, 255)
local v_u_3 = Color3.fromRGB(236, 212, 255)
function v_u_1.new(p4, p5) -- name: new
	-- upvalues: (copy) v_u_1
	local v6 = {
		["layer"] = nil,
		["active"] = nil,
		["pool"] = nil,
		["allocated"] = 0,
		["limit"] = nil,
		["rng"] = nil,
		["layer"] = p4,
		["active"] = {},
		["pool"] = {},
		["limit"] = p5 or 650,
		["rng"] = Random.new(7421)
	}
	local v7 = v_u_1
	return setmetatable(v6, v7)
end
function v_u_1.Particle(p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18) -- name: Particle
	local v19 = table.remove(p8.pool)
	if not v19 then
		if p8.allocated >= p8.limit then
			return
		end
		v19 = Instance.new("Frame")
		v19.Name = "Pixel"
		v19.AnchorPoint = Vector2.new(0.5, 0.5)
		v19.BorderSizePixel = 0
		v19.ZIndex = 30
		v19.Parent = p8.layer
		p8.allocated = p8.allocated + 1
	end
	v19.Visible = true
	v19.BackgroundColor3 = p13
	v19.BackgroundTransparency = p18 or 0
	v19.Position = UDim2.fromOffset(p9, p10)
	v19.Size = UDim2.fromOffset(p11, p12)
	v19.Rotation = 0
	local v20 = p8.active
	table.insert(v20, {
		["node"] = nil,
		["x"] = nil,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["vx"] = nil,
		["vy"] = nil,
		["gravity"] = nil,
		["age"] = 0,
		["life"] = nil,
		["alpha"] = nil,
		["node"] = v19,
		["x"] = p9,
		["y"] = p10,
		["w"] = p11,
		["h"] = p12,
		["vx"] = p15 or 0,
		["vy"] = p16 or 0,
		["gravity"] = p17 or 0,
		["life"] = p14,
		["alpha"] = p18 or 0
	})
end
function v_u_1.Update(p21, p22) -- name: Update
	for v23 = #p21.active, 1, -1 do
		local v24 = p21.active[v23]
		v24.age = v24.age + p22
		if v24.age >= v24.life then
			v24.node.Visible = false
			local v25 = p21.pool
			local v26 = v24.node
			table.insert(v25, v26)
			table.remove(p21.active, v23)
		else
			v24.vy = v24.vy + v24.gravity * p22
			v24.x = v24.x + v24.vx * p22
			v24.y = v24.y + v24.vy * p22
			local v27 = v24.node
			local v28 = UDim2.fromOffset
			local v29 = v24.x / 2
			local v30 = math.floor(v29) * 2
			local v31 = v24.y / 2
			v27.Position = v28(v30, math.floor(v31) * 2)
			v24.node.BackgroundTransparency = v24.alpha + (1 - v24.alpha) * (v24.age / v24.life) ^ 1.6
		end
	end
end
function v_u_1.Slash(p32, p33, p34, p35) -- name: Slash
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v36 = p35 and -0.65 or 0.65
	local v37 = math.cos(v36)
	local v38 = math.sin(v36)
	for v39 = -16, 16 do
		for v40 = -16, 16 do
			local v41 = v39 * v39 + v40 * v40
			local v42 = math.sqrt(v41)
			if v42 < 12 or (v42 > 16 or v39 <= 1) then
				continue
			end
			local v43 = v39 * 5
			local v44 = v40 * 5
			local v45 = v42 < 13.8 and v_u_3 or v_u_2
			p32:Particle(p33 + v43 * v37 - v44 * v38, p34 + v43 * v38 + v44 * v37, 6, 6, v45, (16 - v42) * 0.018 + 0.17, 45, p35 and -12 or 12)
		end
	end
end
function v_u_1.Impact(p46, p47, p48, p49) -- name: Impact
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	for v50 = 1, p49 and 32 or 15 do
		local v51 = p46.rng:NextNumber(0, 6.283185307179586)
		local v52 = p46.rng:NextNumber(70, p49 and 380 or 230)
		local v53 = p46.rng:NextInteger(3, p49 and 9 or 6)
		p46:Particle(p47, p48, v53, v53, v50 % 3 == 0 and v_u_3 or v_u_2, p46.rng:NextNumber(0.2, 0.47), math.cos(v51) * v52, math.sin(v51) * v52, 90)
	end
	p46:Particle(p47, p48, p49 and 65 or 32, 4, v_u_3, 0.1)
	p46:Particle(p47, p48, 4, p49 and 65 or 32, v_u_3, 0.1)
end
function v_u_1.Portal(p54, p55, p56) -- name: Portal
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	for v57 = 1, 3 do
		for v58 = 1, 42 do
			local v59 = v58 / 42 * 3.141592653589793 * 2
			local v60 = v57 * 17 + 48
			p54:Particle(p55 + math.cos(v59) * v60, p56 + math.sin(v59) * v60 * 0.26, 7, 4, v57 == 2 and v_u_3 or v_u_2, v57 * 0.1 + 0.85)
		end
	end
	for _ = 1, 36 do
		p54:Particle(p55 + p54.rng:NextNumber(-82, 82), p56, p54.rng:NextInteger(3, 7), p54.rng:NextInteger(7, 21), v_u_2, p54.rng:NextNumber(0.55, 1.1), p54.rng:NextNumber(-15, 15), p54.rng:NextNumber(-220, -50), -30, 0.12)
	end
end
function v_u_1.Trail(p61, p62, p63) -- name: Trail
	-- upvalues: (copy) v_u_2
	for _ = 1, 3 do
		p61:Particle(p62 - p61.rng:NextNumber(25, 65), p63 - p61.rng:NextNumber(10, 110), 7, 4, v_u_2, 0.23, -60, -4, 0, 0.35)
	end
end
function v_u_1.Dissolve(p64, p65, p66, p67) -- name: Dissolve
	-- upvalues: (copy) v_u_2
	for _ = 1, 45 do
		p64:Particle(p65 + p64.rng:NextNumber(-38, 38) * p67, p66 - p64.rng:NextNumber(10, 110) * p67, 7, 7, v_u_2, p64.rng:NextNumber(0.4, 0.8), p64.rng:NextNumber(-65, 65), p64.rng:NextNumber(-150, -20), -15)
	end
end
function v_u_1.Clear(p68) -- name: Clear
	for _, v69 in ipairs(p68.active) do
		v69.node.Visible = false
		local v70 = p68.pool
		local v71 = v69.node
		table.insert(v70, v71)
	end
	local v72 = p68.active
	table.clear(v72)
end
return v_u_1
-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Fireworks
local v_u_1 = game:GetService("GuiService")
local v_u_2 = script.Parent.Parent
local v_u_3 = {}
local v_u_4 = {
	["bursts"] = 2,
	["rays"] = 16,
	["step"] = 0.05,
	["gap"] = nil,
	["gap"] = { 1.5, 2.7 }
}
local v_u_5 = {
	["bursts"] = 1,
	["rays"] = 10,
	["step"] = 0.08333333333333333,
	["gap"] = nil,
	["gap"] = { 2.6, 4.2 }
}
local v_u_6 = { 0.35, 0.7 }
local v_u_7 = {
	{ Color3.fromRGB(255, 240, 200), Color3.fromRGB(255, 190, 92) },
	{ Color3.fromRGB(214, 255, 250), Color3.fromRGB(64, 222, 214) },
	{ Color3.fromRGB(240, 232, 255), Color3.fromRGB(158, 132, 255) },
	{ Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 200, 255) }
}
local v_u_8 = {
	{
		15,
		4,
		0,
		0,
		1
	},
	{
		17,
		3,
		0.06,
		0.3,
		0.74
	}
}
function v_u_3.new(p9, p10, p11) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_8
	local v12 = p10 and v_u_5 or v_u_4
	local v13 = Instance.new("Frame")
	v13.Name = "NewYearFireworks"
	v13.BackgroundTransparency = 1
	v13.BorderSizePixel = 0
	v13.Size = UDim2.fromScale(1, 1)
	v13.ZIndex = 0
	v13.Parent = p9.background.Parent
	local v14 = {
		["c"] = nil,
		["cfg"] = nil,
		["root"] = nil,
		["rng"] = nil,
		["bursts"] = nil,
		["wait"] = 0.5,
		["side"] = 1,
		["tick"] = 0,
		["c"] = p9,
		["cfg"] = v12,
		["root"] = v13,
		["rng"] = p11 or Random.new(),
		["bursts"] = {}
	}
	for _ = 1, v12.bursts do
		local v15 = {
			["beads"] = {}
		}
		local v16 = Instance.new("Frame")
		v16.Name = "Rocket"
		v16.BorderSizePixel = 0
		v16.AnchorPoint = Vector2.new(0.5, 0.5)
		v16.Size = UDim2.fromOffset(3, 9)
		v16.Visible = false
		v16.Parent = v13
		v15.rocket = v16
		local v17 = Instance.new("Frame")
		v17.Name = "Core"
		v17.BorderSizePixel = 0
		v17.AnchorPoint = Vector2.new(0.5, 0.5)
		v17.Size = UDim2.fromOffset(16, 16)
		v17.Visible = false
		v17.Parent = v13
		v15.core = v17
		v15.core.Rotation = 45
		local v18 = Instance.new("Frame")
		v18.Name = "Shine"
		v18.BorderSizePixel = 0
		v18.AnchorPoint = Vector2.new(0.5, 0.5)
		v18.Size = UDim2.fromOffset(7, 52)
		v18.Visible = false
		v18.Parent = v13
		v15.shine = v18
		v15.shine.AnchorPoint = Vector2.new(0.5, 0)
		local v19 = Instance.new("UIGradient")
		v19.Rotation = 90
		v19.Transparency = NumberSequence.new(0, 1)
		v19.Parent = v15.shine
		for v20 = 1, v12.rays do
			local v21 = (v20 - 1) / v12.rays * 2 * 3.141592653589793
			for v22, v23 in ipairs(v_u_8) do
				local v24 = v23[1]
				local v25 = v23[2]
				local v26 = Instance.new("Frame")
				v26.Name = "Spark"
				v26.BorderSizePixel = 0
				v26.AnchorPoint = Vector2.new(0.5, 0.5)
				v26.Size = UDim2.fromOffset(v24, v25)
				v26.Visible = false
				v26.Parent = v13
				v26.Rotation = math.deg(v21)
				local v27 = v15.beads
				local v28 = {
					["f"] = v26,
					["i"] = v22,
					["x"] = math.cos(v21),
					["y"] = math.sin(v21),
					["reach"] = (v20 % 2 == 0 and 0.66 or 1) * v23[5],
					["lag"] = v23[3],
					["clear"] = v23[4]
				}
				table.insert(v27, v28)
			end
		end
		local v29 = v14.bursts
		table.insert(v29, v15)
	end
	return v14
end
local function v_u_38(p30, p31, p32, p33) -- name: launch
	-- upvalues: (copy) v_u_7
	local v34 = p30.rng
	p30.side = -p30.side
	p31.x = p32 * (0.5 + p30.side * v34:NextNumber(0.16, 0.32))
	p31.y = p33 * v34:NextNumber(0.25, 0.36)
	p31.r = p33 * v34:NextNumber(0.115, 0.16)
	p31.fall = p33 * (v34:NextNumber() < 0.3 and 0.075 or 0.03)
	local v35 = v34:NextInteger(1, #v_u_7 - 1)
	if p30.last and p30.last <= v35 then
		v35 = v35 + 1
	end
	p30.last = v35
	local v36 = v_u_7[v35]
	for _, v37 in ipairs(p31.beads) do
		v37.f.BackgroundColor3 = v37.i == 1 and v36[1] or v36[2]
	end
	p31.rocket.BackgroundColor3 = v36[1]
	p31.core.BackgroundColor3 = v36[1]
	p31.shine.BackgroundColor3 = v36[2]
	p31.t = 0
end
local function v_u_78(p39, p40, p41, p42) -- name: draw
	p40.t = p40.t + p41
	local v43 = (p40.t - 0.55) / 1.5
	if v43 < 0 then
		local v44 = p40.t / 0.55
		local v45 = p42 * 0.5 + (p40.y - p42 * 0.5) * (1 - (1 - v44) ^ 2)
		local v46 = p40.rocket
		local v47 = UDim2.fromOffset
		local v48 = p40.x / 2
		local v49 = math.round(v48) * 2
		local v50 = v45 / 2
		v46.Position = v47(v49, math.round(v50) * 2)
		p40.rocket.BackgroundTransparency = 0.75 - 0.45 * v44
		p40.rocket.Visible = true
		return
	else
		p40.rocket.Visible = false
		if v43 >= 1 then
			for _, v51 in ipairs(p40.beads) do
				v51.f.Visible = false
			end
			p40.core.Visible = false
			p40.shine.Visible = false
			p40.t = nil
		else
			p40.core.Visible = v43 < 0.16
			if v43 < 0.16 then
				local v52 = p40.core
				local v53 = UDim2.fromOffset
				local v54 = p40.x / 2
				local v55 = math.round(v54) * 2
				local v56 = p40.y / 2
				v52.Position = v53(v55, math.round(v56) * 2)
				p40.core.BackgroundTransparency = v43 / 0.16
			end
			local v57 = (v43 - 0.4) / 0.6
			local v58 = math.clamp(v57, 0, 1)
			for v59, v60 in ipairs(p40.beads) do
				local v61 = v43 - v60.lag
				if v61 <= 0 then
					v60.f.Visible = false
				else
					local v62 = p40.r * v60.reach * (1 - (1 - v61) ^ 3)
					local v63 = v60.clear + (1 - v60.clear) * v58
					if v58 > 0.25 and (v59 + p39.tick) % 3 == 0 then
						local v64 = v63 + 0.3
						v63 = math.min(1, v64)
					end
					local v65 = v60.f
					local v66 = UDim2.fromOffset
					local v67 = (p40.x + v60.x * v62) / 2
					local v68 = math.round(v67) * 2
					local v69 = (p40.y + v60.y * v62 + p40.fall * v61 * v61) / 2
					v65.Position = v66(v68, math.round(v69) * 2)
					v60.f.BackgroundTransparency = v63
					v60.f.Visible = true
				end
			end
			local v70 = p39.c.minContactY and p39.c.minContactY - 4 or p42 * 0.68
			local v71 = p40.shine
			local v72 = UDim2.fromOffset
			local v73 = p40.x / 2
			local v74 = math.round(v73) * 2
			local v75 = v70 / 2
			v71.Position = v72(v74, math.round(v75) * 2)
			local v76 = p40.shine
			local v77 = 0.5 + 0.5 * v43 / 0.8
			v76.BackgroundTransparency = math.min(1, v77)
			p40.shine.Visible = true
		end
	end
end
function v_u_3.step(p79, p80) -- name: step
	-- upvalues: (copy) v_u_38, (copy) v_u_6, (copy) v_u_78
	local v81 = p79.c
	local v82 = v81.designWidth or 1280
	local v83 = v81.designHeight or 720
	local v84 = v81.b
	local v85 = v84 and (v84.done and v81.result)
	if v85 then
		if v81.result.mode == "ny_last_hour" then
			v85 = v81.result.win
		else
			v85 = false
		end
	end
	local v86 = v84 and (((not v84.done or v85) and true or false) and v84.ny)
	if v86 then
		v86 = v84.ny.open
	end
	local v87 = v81.combat and v81.combat.reducedLayers and 1 or #p79.bursts
	p79.tick = p79.tick + 1
	p79.wait = p79.wait - p80
	if p79.wait <= 0 and not v86 then
		for v88 = 1, v87 do
			if p79.bursts[v88].t then
				continue
			end
			v_u_38(p79, p79.bursts[v88], v82, v83)
		end
		local v89 = v85 and v_u_6 or p79.cfg.gap
		p79.wait = p79.rng:NextNumber(v89[1], v89[2])
	end
	for _, v90 in ipairs(p79.bursts) do
		if not v90.t then
			continue
		end
		v_u_78(p79, v90, p80, v83)
	end
end
function v_u_3.allowed(p91) -- name: allowed
	-- upvalues: (copy) v_u_1
	local v92 = p91.p
	if v92 then
		v92 = p91.p.settings
	end
	local v93 = v92 ~= nil and (v92.fx ~= false and not v92.dataSaver and not (v_u_1.ReducedMotionEnabled or p91.riftBattle))
	if v93 then
		local v94 = p91.battleCover and p91.field
		if v94 then
			v94 = not p91.field.Visible
		end
		v93 = not v94
	end
	return v93
end
function v_u_3.stop(p95) -- name: stop
	local v96 = p95.nyFire
	p95.nyFire = nil
	if v96 then
		v96.root:Destroy()
	end
end
function v_u_3.sync(p_u_97, p98) -- name: sync
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	if p98 == "ny_last_hour" then
		if not p_u_97.nyFire and (p_u_97.background and p_u_97.background.Parent) then
			local v_u_99 = v_u_3.new(p_u_97, require(v_u_2.ImageStream).Economy())
			p_u_97.nyFire = v_u_99
			task.spawn(function()
				-- upvalues: (copy) p_u_97, (copy) v_u_99, (ref) v_u_3
				while p_u_97.nyFire == v_u_99 and v_u_99.root.Parent do
					local v100 = task.wait(v_u_99.cfg.step)
					if p_u_97.nyFire ~= v_u_99 then
						break
					end
					if not p_u_97.b or p_u_97.b.mode ~= "ny_last_hour" then
						v_u_3.stop(p_u_97)
						return
					end
					local v101 = v_u_3.allowed(p_u_97)
					if v_u_99.root.Visible ~= v101 then
						v_u_99.root.Visible = v101
					end
					if not v101 then
						continue
					end
					v_u_3.step(v_u_99, (math.min(v100, 0.1)))
				end
			end)
		end
	else
		if p_u_97.nyFire then
			v_u_3.stop(p_u_97)
		end
		return
	end
end
return v_u_3
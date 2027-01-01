-- Path : ReplicatedStorage.ManhwaPixel.WinterPaint
local v_u_1 = require(script.Parent.WinterCatalog)
return {
	["add"] = function(_, _, p2) -- name: add
		-- upvalues: (copy) v_u_1
		local v3 = p2.im
		v3.Name = "Jong"
		v3.Visible = true
		v3.ImageTransparency = 0
		v3.Size = UDim2.fromOffset(p2.size, p2.size)
		v3.ImageColor3 = Color3.new(1, 1, 1)
		local v4 = v3.ZIndex
		v3.ZIndex = math.max(3, v4)
		v_u_1.paint(v3, 2, 1)
		local v5 = v3.Parent
		local v6 = v3.ZIndex + 4
		local v7 = Instance.new("Frame")
		v7.Name = "BellHealth"
		v7.BorderSizePixel = 0
		v7.BackgroundColor3 = Color3.fromHex("071126")
		v7.Size = UDim2.fromOffset(172, 11)
		v7.ZIndex = v6
		v7.Parent = v5
		v7.Position = UDim2.fromOffset(p2.x + 23, p2.y - 25)
		v7.Visible = false
		p2.bar = v7
		local v8 = v7.ZIndex + 1
		local v9 = Instance.new("Frame")
		v9.Name = "Cold"
		v9.BorderSizePixel = 0
		v9.BackgroundColor3 = Color3.fromHex("FFCD55")
		v9.Size = UDim2.fromOffset(168, 7)
		v9.ZIndex = v8
		v9.Parent = v7
		p2.fill = v9
		p2.fill.Position = UDim2.fromOffset(2, 2)
		local v10 = v3.Parent
		local v11 = v3.ZIndex + 1
		local v12 = Instance.new("Frame")
		v12.Name = "BellGlow"
		v12.BorderSizePixel = 0
		v12.BackgroundColor3 = Color3.fromHex("71F6FD")
		v12.Size = UDim2.fromOffset(1, 1)
		v12.ZIndex = v11
		v12.Parent = v10
		v12.BackgroundTransparency = 1
		v12.Visible = false
		v12.Position = UDim2.fromOffset(p2.x + 109, p2.y + 110)
		p2.ring = v12
		for v13 = 1, 24 do
			local v14 = v13 * 3.141592653589793 / 12
			local v15 = v13 % 3 == 0 and 13 or 6
			local v16 = v13 % 3 == 0 and "FFF3B3" or "81FFFC"
			local v17 = v12.ZIndex
			local v18 = Instance.new("Frame")
			v18.Name = "Snow"
			v18.BorderSizePixel = 0
			v18.BackgroundColor3 = Color3.fromHex(v16)
			v18.Size = UDim2.fromOffset(v15, v15)
			v18.ZIndex = v17
			v18.Parent = v12
			local v19 = UDim2.fromOffset
			local v20 = math.cos(v14) * 110
			local v21 = math.round(v20)
			local v22 = math.sin(v14) * 104
			v18.Position = v19(v21, (math.round(v22)))
			v18.AnchorPoint = Vector2.new(0.5, 0.5)
			v18.Rotation = 45
		end
	end,
	["draw"] = function(p23, p24, p25, p26) -- name: draw
		-- upvalues: (copy) v_u_1
		local v27 = p23.b
		local v28 = p25.im
		local v29 = p26 - (p24.poseAt or 0)
		local v30 = p24.pose == "attack"
		local v31 = p24.pose == "special"
		local v32 = 1
		local v33 = 0
		local v34 = 0
		if p24.hp <= 0 then
			if not p25.dead then
				p25.dead = p23.time
				p23:burst(34, p25.x + 109, p25.y + 100, 202, 0.57, 3)
				p23.mix:play(34, 3, p24)
			end
			local v35 = (p23.time - p25.dead) * 2.8
			v28.ImageTransparency = math.clamp(v35, 0, 1)
			p25.bar.Visible = false
			p25.ring.Visible = false
		else
			if v30 then
				if v29 < 0.25 then
					v33 = v29 * 64
					v32 = 2
				elseif v29 < 0.66 then
					local v36 = (v29 - 0.25) / 0.13
					local v37 = math.min(1, v36)
					v33 = 16 - (1 - (1 - v37) ^ 3) * 152
					local v38 = 3.141592653589793 * v37
					v34 = 22 - math.sin(v38) * 10
					v32 = 3
				else
					local v39 = 1 - (v29 - 0.66) / 0.29
					v33 = math.clamp(v39, 0, 1) ^ 2 * -136
					v32 = 2
				end
			elseif v31 then
				if v29 < 0.78 then
					local v40 = v29 * 4
					v34 = math.sin(v40) * -8
					v32 = 4
					v33 = 8
				else
					local v41 = 1 - (v29 - 0.78) / 0.52
					v33 = math.clamp(v41, 0, 1) * -88
					v32 = 3
					v34 = 22
				end
			elseif v27.phase == 3 then
				local v42 = p26 * 3
				if math.sin(v42) > 0.5 then
					v32 = 2
				end
			end
			if p25.pose ~= v32 then
				v_u_1.paint(v28, 2, v32)
				p25.pose = v32
			end
			if (v30 or v31) and p25.poseAt ~= p24.poseAt and (v31 and 0.8 or 0.3) <= v29 then
				p25.poseAt = p24.poseAt
				if not (p23.riftFX and p23.riftFX:ready()) then
					p23.mix:play(v31 and 24 or 35, v31 and 3 or 2, p24)
				end
				for _, v43 in pairs(p23.allies) do
					if p23.riftFX and p23.riftFX:loaded() or (v43.u.hp <= 0 or not v31 and v43.u.id ~= p24.target) then
						continue
					end
					p23:burst(v31 and 24 or 35, v43.x + 52, v43.y + 61, v31 and 202 or 136, v31 and 0.54 or 0.3, 2)
				end
			end
			if v27.bellUntil and not p25.rang then
				p25.rang = true
				if not (p23.riftFX and p23.riftFX:ready()) then
					p23.mix:play(21, 3, p24)
				end
				p23:burst(21, p25.x + 110, p25.y + 110, 224, 0.68, 3)
			elseif v27.ringResult and not p25.resolved then
				p25.resolved = true
				if v27.ringResult == 1 or not (p23.riftFX and p23.riftFX:ready()) then
					p23.mix:play(v27.ringResult == 1 and 34 or 24, 3, p24)
				end
				if v27.ringResult == 1 then
					p23:burst(34, p25.x + 108, p25.y + 101, 235, 0.55, 3)
				elseif not (p23.riftFX and p23.riftFX:loaded()) then
					for _, v44 in pairs(p23.allies) do
						p23:burst(24, v44.x + 52, v44.y + 62, 184, 0.53, 3)
					end
				end
			end
			local v45 = v27.bellUntil ~= nil
			local v46 = p25.ring
			local v47
			if v45 then
				v47 = p23.effects
			else
				v47 = v45
			end
			v46.Visible = v47
			p25.bar.Visible = v45
			if v45 then
				p25.ring.Position = UDim2.fromOffset(p25.x + 109 + v33, p25.y + 105 + v34)
				local v48 = p25.ring
				local v49 = 40 * p26
				v48.Rotation = math.floor(v49) % 360
				local v50 = p25.fill
				local v51 = UDim2.fromOffset
				local v52 = p24.shield / (p24.maxHp * 0.08)
				local v53 = math.clamp(v52, 0, 1) * 168
				v50.Size = v51(math.round(v53), 7)
			end
			local v54 = v27.phase == 3 and Color3.fromRGB(255, 180, 145) or Color3.new(1, 1, 1)
			if v28.ImageColor3 ~= v54 then
				v28.ImageColor3 = v54
			end
			local v55 = p25.x + math.round(v33)
			local v56 = p25.y + math.round(v34) + ((v32 == 2 or v32 == 3) and -4 or 0)
			if p25.px ~= v55 or p25.py ~= v56 then
				v28.Position = UDim2.fromOffset(v55, v56)
				p25.px = v55
				p25.py = v56
			end
			p25.shadow.Position = UDim2.fromOffset(v55 + 108, 218)
		end
	end
}
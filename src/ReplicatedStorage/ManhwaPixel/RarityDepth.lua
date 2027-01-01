-- Path : ReplicatedStorage.ManhwaPixel.RarityDepth
local v_u_1 = {}
local v_u_2 = Color3.fromRGB(255, 255, 255)
local v_u_3 = Color3.fromRGB(8, 8, 39)
function v_u_1.weight(p4, p5, p6) -- name: weight
	local v7 = p4:FindFirstChild("RarityWeight")
	if v7 then
		if p6 then
			v7.Color = p6
		end
		if p5 then
			local v8 = p5 * 0.05
			v7.Transparency = 1 - math.clamp(v8, 0, 1)
		end
		return v7
	end
	local v9 = Instance.new("UIStroke")
	v9.Name = "RarityWeight"
	v9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v9.BorderStrokePosition = Enum.BorderStrokePosition.Outer
	v9.StrokeSizingMode = Enum.StrokeSizingMode.FixedSize
	v9.Thickness = 1
	v9.LineJoinMode = Enum.LineJoinMode.Miter
	v9.ZIndex = 2
	v9.Color = p6 or p4.BackgroundColor3
	local v10 = (p5 or 3) * 0.05
	v9.Transparency = 1 - math.clamp(v10, 0, 1)
	v9.Parent = p4
	return v9
end
function v_u_1.apply(p11, p12, p13, p14) -- name: apply
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
	if p11.Name == "Rarity" then
		v_u_1.weight(p11, p12)
	end
	local v15 = p11:FindFirstChild("FacetTop")
	if not v15 then
		local v16 = v_u_2
		v15 = Instance.new("Frame")
		v15.Name = "FacetTop"
		v15.BackgroundColor3 = v16
		v15.BackgroundTransparency = 0.52
		v15.BorderSizePixel = 0
		v15.Active = false
		v15.Selectable = false
		v15.ZIndex = 4
		v15.Parent = p11
		local v17 = v_u_2
		local v18 = Instance.new("Frame")
		v18.Name = "FacetLeft"
		v18.BackgroundColor3 = v17
		v18.BackgroundTransparency = 0.7
		v18.BorderSizePixel = 0
		v18.Active = false
		v18.Selectable = false
		v18.ZIndex = 4
		v18.Parent = p11
		local v19 = v_u_3
		local v20 = Instance.new("Frame")
		v20.Name = "FacetRight"
		v20.BackgroundColor3 = v19
		v20.BackgroundTransparency = 0.71
		v20.BorderSizePixel = 0
		v20.Active = false
		v20.Selectable = false
		v20.ZIndex = 4
		v20.Parent = p11
		local v21 = v_u_3
		local v22 = Instance.new("Frame")
		v22.Name = "FacetBottom"
		v22.BackgroundColor3 = v21
		v22.BackgroundTransparency = 0.63
		v22.BorderSizePixel = 0
		v22.Active = false
		v22.Selectable = false
		v22.ZIndex = 4
		v22.Parent = p11
	end
	local v23 = p11.FacetLeft
	local v24 = p11.FacetRight
	local v25 = p11.FacetBottom
	local v26 = UDim.new(0, 1)
	local v27 = UDim.new(0, 1)
	if p13 and p14 then
		v26 = UDim.new(1 / math.max(1, p13), 0)
		v27 = UDim.new(1 / math.max(1, p14), 0)
	end
	local v28 = UDim.new(1, 0)
	local v29 = UDim.new()
	local v30 = v28 - v26
	local v31 = v28 - v27
	v15.Size = UDim2.new(v30, v27)
	v23.Position = UDim2.new(v29, v27)
	v23.Size = UDim2.new(v26, v31 - v27)
	v24.Position = UDim2.new(v30, v29)
	v24.Size = UDim2.new(v26, v31)
	v25.Position = UDim2.new(v29, v31)
	v25.Size = UDim2.new(v28, v27)
	if p12 <= 2 then
		v15.BackgroundTransparency = 0.68
		v23.BackgroundTransparency = 0.81
		v24.BackgroundTransparency = 0.84
		v25.BackgroundTransparency = 0.78
	else
		v15.BackgroundTransparency = 0.52
		v23.BackgroundTransparency = 0.7
		v24.BackgroundTransparency = 0.71
		v25.BackgroundTransparency = 0.63
	end
end
local v_u_32 = Color3.fromHex
local v_u_33 = Color3.new(1, 1, 1)
local v_u_34 = Color3.fromHex("060C20")
local v_u_35 = {}
local v_u_36 = game:GetService("GuiService")
local v_u_37 = {}
local v_u_38 = false
local v_u_39 = require(script.Parent.DivineLustre)
function v_u_1.pixels(p40, p41, p42) -- name: pixels
	local v43 = workspace.CurrentCamera
	if v43 then
		v43 = v43.ViewportSize
	end
	local v44
	if v43 then
		local v45 = v43.X
		local v46 = v43.Y
		v44 = math.min(v45, v46) or 0
	else
		v44 = 0
	end
	local v47
	if v44 > 1 then
		if v44 < 550 then
			v47 = 2
		else
			local v48 = v44 / 180
			local v49 = math.round(v48)
			v47 = math.clamp(v49, 3, 5)
		end
	elseif p40 < 0.79 then
		v47 = 2
	else
		local v50 = 4 * p40
		local v51 = math.round(v50)
		v47 = math.clamp(v51, 3, 5)
	end
	local v52 = math.min(p41, p42)
	if v52 < 18 then
		v47 = 1
	elseif v52 < 34 then
		v47 = math.min(v47, 2)
	end
	local v53 = (v52 - 1) * 0.5
	local v54 = math.floor(v53)
	local v55 = math.min(v47, v54)
	return math.max(1, v55)
end
function v_u_1.gloss(p56, p57) -- name: gloss
	-- upvalues: (copy) v_u_37, (copy) v_u_39, (copy) v_u_1
	local v58 = p56:FindFirstChild("DivineGlint")
	if p57 then
		if not (v58 and v_u_37[v58]) then
			local v59 = v58 or v_u_39.mount(p56)
			v_u_1.track(v59, v59.Sweep, "gloss")
		end
	else
		if v58 then
			v_u_37[v58] = nil
			v58:Destroy()
		end
		return
	end
end
function v_u_1.focus(p60) -- name: focus
	-- upvalues: (copy) v_u_37
	local v61 = p60.Parent
	while v61 and v61:IsA("GuiObject") do
		local v62 = v61:FindFirstChild("DivineGlint")
		if v62 then
			v62 = v_u_37[v62]
		end
		if v62 then
			v62.art = p60
			return true
		end
		v61 = v61.Parent
	end
	return false
end
function v_u_1.portrait(p63, p64) -- name: portrait
	-- upvalues: (copy) v_u_37, (copy) v_u_1
	if p64 then
		local v65 = p63.Parent
		while v65 and v65:IsA("GuiObject") do
			local v66 = v65:FindFirstChild("DivineGlint")
			if v66 or v65.Name == "PortraitSlot" and (v65.Parent and v65.Parent.Name == "Inlay") then
				if v66 then
					v66 = v_u_37[v66]
				end
				if v66 and not (v66.art and v66.art.Parent) then
					v66.art = p63
					p64 = false
				else
					p64 = false
				end
				break
			end
			v65 = v65.Parent
		end
	end
	v_u_1.gloss(p63, p64)
end
local function v_u_74(p67, p68) -- name: visibleBorder
	if p68 and p68.Parent then
		local v69 = p67.AbsolutePosition
		local v70 = p67.AbsoluteSize
		local v71 = p68.AbsolutePosition
		local v72 = p68.AbsoluteWindowSize
		if v69.Y + v70.Y <= v71.Y or (v69.Y >= v71.Y + v72.Y or (v69.X + v70.X <= v71.X or v69.X >= v71.X + v72.X)) then
			return false
		end
	end
	while p67 and p67:IsA("GuiObject") do
		if not p67.Visible then
			return false
		end
		p67 = p67.Parent
	end
	local v73
	if p67 == nil then
		v73 = false
	else
		v73 = not p67:IsA("ScreenGui") or p67.Enabled
	end
	return v73
end
function v_u_1.track(p75, p76, p77) -- name: track
	-- upvalues: (copy) v_u_37, (ref) v_u_38, (copy) v_u_36, (copy) v_u_74, (copy) v_u_39
	if p77 then
		v_u_37[p75] = {
			["gradient"] = p76,
			["speed"] = p77,
			["clip"] = p75:FindFirstAncestorWhichIsA("ScrollingFrame"),
			["gui"] = p75:FindFirstAncestorWhichIsA("ScreenGui")
		}
		if not v_u_38 then
			v_u_38 = true
			task.defer(function()
				-- upvalues: (ref) v_u_37, (ref) v_u_36, (ref) v_u_74, (ref) v_u_39, (ref) v_u_38
				while next(v_u_37) do
					local v78 = os.clock()
					local v79 = v_u_36.ReducedMotionEnabled
					for v80, v81 in pairs(v_u_37) do
						if not v81.gui and v80.Parent then
							v81.gui = v80:FindFirstAncestorWhichIsA("ScreenGui")
							v81.clip = v80:FindFirstAncestorWhichIsA("ScrollingFrame")
						end
						if v80.Parent and (v81.gradient.Parent == v80 and (not v81.gui or v81.gui.Parent and v80:IsDescendantOf(v81.gui))) then
							if not v81.gui then
								continue
							end
							local v82 = v_u_74
							local v83
							if v81.speed == "gloss" then
								v83 = v80.Parent or v80
							else
								v83 = v80
							end
							if not v82(v83, v81.clip) then
								continue
							end
							if v81.speed == "gloss" then
								v_u_39.step(v80.Parent, v81, v78, v79)
							else
								if v79 then
									continue
								end
								v81.gradient.Rotation = (32 + v78 * v81.speed) % 360
							end
						else
							v_u_37[v80] = nil
						end
					end
					if not next(v_u_37) then
						break
					end
					task.wait(v79 and 0.2 or 0.03333333333333333)
				end
				v_u_38 = false
			end)
		end
	else
		v_u_37[p75] = nil
		return
	end
end
function v_u_1.finish(p84, p85, p86, p87) -- name: finish
	-- upvalues: (copy) v_u_1, (copy) v_u_35, (copy) v_u_32, (copy) v_u_33, (copy) v_u_34
	if p84.Name ~= "RarityBand" then
		v_u_1.weight(p84, nil, p85)
	end
	local v88
	if p84.Name == "RarityBand" then
		v88 = p84.Parent or p84
	else
		v88 = p84
	end
	if v88.Name ~= "RarityEdge" then
		local v89 = v_u_1.gloss
		local v90
		if p86 == 6 then
			v90 = v88.Size.X.Offset ~= 3 and true or v88.Size.X.Scale ~= 0
		else
			v90 = false
		end
		v89(v88, v90)
	end
	local v91 = p85:ToHex()
	local v92 = (p86 == 4 or (p86 == 5 or p86 == 6)) and p86 and p86 or v91
	if not v_u_35[v92] then
		local v93 = ColorSequenceKeypoint.new
		local v94
		if p86 == 6 then
			local v95 = {
				"FF80B0",
				"FFCEE3",
				"FFFFFF",
				"FFFFFF",
				"FFDDEC",
				"FF76A8",
				"DC376F",
				"FF8CBD",
				"FFF2F8",
				"FFFFFF",
				"FFFFFF",
				"FFB7D3",
				"FF5893",
				"EA427D",
				"FF80B0"
			}
			v94 = {}
			for v96, v97 in ipairs(v95) do
				v94[v96] = v93((v96 - 1) / (#v95 - 1), v_u_32(v97))
			end
		elseif p86 == 5 then
			v94 = {
				v93(0, v_u_32("7F38CC")),
				v93(0.18, v_u_32("E633B8")),
				v93(0.25, v_u_32("FF9FEF")),
				v93(0.29, v_u_32("FFF4FE")),
				v93(0.34, v_u_32("FF94E2")),
				v93(0.49, v_u_32("FF42AD")),
				v93(0.68, v_u_32("9537CF")),
				v93(0.78, v_u_32("EC56ED")),
				v93(0.828, v_u_32("FFE1FC")),
				v93(0.87, v_u_32("FF79D8")),
				v93(1, v_u_32("A32BCB"))
			}
		elseif p86 == 4 then
			v94 = {
				v93(0, v_u_32("FF386B")),
				v93(0.16, v_u_32("FF9342")),
				v93(0.23, v_u_32("FFF16A")),
				v93(0.268, v_u_32("FFFDE7")),
				v93(0.33, v_u_32("C1FA72")),
				v93(0.47, v_u_32("25E6BF")),
				v93(0.565, v_u_32("50D8FF")),
				v93(0.66, v_u_32("7066F7")),
				v93(0.76, v_u_32("B770FF")),
				v93(0.818, v_u_32("FFF0FF")),
				v93(0.87, v_u_32("FF76D4")),
				v93(1, v_u_32("FF3769"))
			}
		else
			v94 = {
				v93(0, p85:Lerp(v_u_33, 0.44)),
				v93(0.19, p85:Lerp(v_u_33, 0.12)),
				v93(0.47, p85),
				v93(0.75, p85:Lerp(v_u_34, 0.14)),
				v93(0.92, p85),
				v93(1, p85:Lerp(v_u_33, 0.2))
			}
		end
		v_u_35[v92] = ColorSequence.new(v94)
	end
	local v98 = p84:FindFirstChild("Enamel")
	if not v98 then
		v98 = Instance.new("UIGradient")
		v98.Name = "Enamel"
		v98.Parent = p84
	end
	v98.Rotation = p86 == 4 and 28 or 42
	v98.Color = v_u_35[v92]
	p84.BackgroundColor3 = Color3.new(1, 1, 1)
	p84:SetAttribute("Ink", v91)
	p84:SetAttribute("RarityRank", p86)
	local v99
	if p87 == false then
		v99 = false
	else
		v99 = p86 == 4 and 61 or (p86 == 5 and -77 or (p86 == 6 and 43 or false))
	end
	p84:SetAttribute("AnimatedRarity", v99 and true or false)
	v_u_1.track(p84, v98, v99)
	return v98
end
return v_u_1
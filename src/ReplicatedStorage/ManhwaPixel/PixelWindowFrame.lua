-- Path : ReplicatedStorage.ManhwaPixel.PixelWindowFrame
local v_u_1 = {}
local v2 = Color3.fromHex
local v_u_3 = v2("040718")
local v_u_4 = v2("E5F5FF")
local v_u_5 = v2("07132B")
function v_u_1.Mount(p6, p_u_7) -- name: Mount
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4
	local v_u_8 = Instance.new("Frame")
	v_u_8.Name = "WindowDepth"
	v_u_8.Size = UDim2.fromScale(1, 1)
	v_u_8.BackgroundTransparency = 1
	v_u_8.ZIndex = 1
	v_u_8.Active = false
	v_u_8.Selectable = false
	local v_u_9 = {}
	local v_u_10 = 0
	local function v_u_28(p11, p12, p13) -- name: bar
		-- upvalues: (copy) p_u_7, (ref) v_u_10, (copy) v_u_8, (copy) v_u_9
		local v14 = Instance.new("Frame")
		v14.Name = p11
		v14.BorderSizePixel = 0
		if p_u_7 then
			local v15 = UDim2.new
			local v16 = p12.X.Scale
			local v17 = p12.X.Offset * p_u_7
			local v18 = math.round(v17)
			local v19 = p12.Y.Scale
			local v20 = p12.Y.Offset * p_u_7
			p12 = v15(v16, v18, v19, (math.round(v20)))
			local v21 = UDim2.new
			local v22 = p13.X.Scale
			local v23 = p13.X.Offset * p_u_7
			local v24 = math.round(v23)
			local v25 = p13.Y.Scale
			local v26 = p13.Y.Offset * p_u_7
			p13 = v21(v22, v24, v25, (math.round(v26)))
		end
		v14.Position = p12
		v14.Size = p13
		v14.ZIndex = v_u_10
		v14.Active = false
		v14.Selectable = false
		v14.Parent = v_u_8
		v_u_9[p11] = v_u_9[p11] or {}
		local v27 = v_u_9[p11]
		table.insert(v27, v14)
	end
	local function v39(p29, p30, p31, p32, p33, p34, p35) -- name: panel
		-- upvalues: (ref) v_u_10, (copy) v_u_28
		v_u_10 = v_u_10 + 1
		for v36 = 0, p35 do
			local v37 = v36 * p34
			local v38 = (p35 - v36) * p34
			v_u_28(p29, UDim2.fromOffset(p30 + v37, p31 + v38), UDim2.new(1, -p30 - p32 - v37 * 2, 1, -p31 - p33 - v38 * 2))
		end
	end
	v39("Ink", -3, -3, -3, -4, 3, 3)
	v39("Foot", 0, 0, 0, -1, 3, 2)
	v39("Shade", 0, 0, 0, 2, 3, 2)
	v39("Light", 0, 0, 4, 6, 3, 2)
	v39("Rail", 3, 3, 4, 5, 2, 2)
	v39("Return", 8, 8, 8, 9, 2, 2)
	v39("InnerShadow", 8, 8, 10, 11, 2, 2)
	v39("Channel", 10, 10, 10, 11, 2, 2)
	v_u_10 = v_u_10 + 1
	v_u_28("Field", UDim2.fromOffset(13, 13), UDim2.new(1, -26, 1, -27))
	v_u_10 = v_u_10 + 1
	v_u_28("Glint", UDim2.fromOffset(6, 0), UDim2.fromOffset(42, 3))
	v_u_28("Glint", UDim2.fromOffset(0, 6), UDim2.fromOffset(3, 22))
	v_u_28("Glint", UDim2.fromOffset(3, 3), UDim2.fromOffset(5, 4))
	v_u_28("Glint", UDim2.fromOffset(53, 0), UDim2.fromOffset(7, 3))
	v_u_28("Shine", UDim2.new(1, -76, 1, -7), UDim2.fromOffset(63, 2))
	v_u_28("Shine", UDim2.new(1, -6, 1, -35), UDim2.fromOffset(2, 22))
	local v40 = v_u_3
	for _, v41 in ipairs(v_u_9.Ink) do
		v41.BackgroundColor3 = v40
	end
	local v42 = v_u_3
	for _, v43 in ipairs(v_u_9.Channel) do
		v43.BackgroundColor3 = v42
	end
	v_u_8.Parent = p6
	return function(p44, p45)
		-- upvalues: (ref) v_u_5, (copy) v_u_9, (ref) v_u_4
		local v46 = v_u_5:Lerp(p44, 0.27)
		for _, v47 in ipairs(v_u_9.Foot) do
			v47.BackgroundColor3 = v46
		end
		local v48 = v_u_5:Lerp(p44, 0.56)
		for _, v49 in ipairs(v_u_9.Shade) do
			v49.BackgroundColor3 = v48
		end
		local v50 = p44:Lerp(v_u_4, 0.54)
		for _, v51 in ipairs(v_u_9.Light) do
			v51.BackgroundColor3 = v50
		end
		for _, v52 in ipairs(v_u_9.Rail) do
			v52.BackgroundColor3 = p44
		end
		local v53 = p44:Lerp(v_u_4, 0.22)
		for _, v54 in ipairs(v_u_9.Return) do
			v54.BackgroundColor3 = v53
		end
		local v55 = v_u_5:Lerp(p44, 0.42)
		for _, v56 in ipairs(v_u_9.InnerShadow) do
			v56.BackgroundColor3 = v55
		end
		for _, v57 in ipairs(v_u_9.Field) do
			v57.BackgroundColor3 = p45
		end
		local v58 = p44:Lerp(v_u_4, 0.87)
		for _, v59 in ipairs(v_u_9.Glint) do
			v59.BackgroundColor3 = v58
		end
		local v60 = p44:Lerp(v_u_4, 0.42)
		for _, v61 in ipairs(v_u_9.Shine) do
			v61.BackgroundColor3 = v60
		end
	end
end
local v_u_62 = {}
local v_u_63 = {}
function v_u_1.Static(p64, p65, p66, p67) -- name: Static
	-- upvalues: (copy) v_u_62, (copy) v_u_1, (copy) v_u_63
	local v68 = p65:ToHex() .. p66:ToHex() .. tostring(p67)
	local v69 = v_u_62[v68]
	if v69 then
		v69:Clone().Parent = p64
	else
		v_u_1.Mount(p64, p67)(p65, p66)
		if #v_u_63 == 6 then
			local v70 = table.remove(v_u_63, 1)
			v_u_62[v70]:Destroy()
			v_u_62[v70] = nil
		end
		v_u_63[#v_u_63 + 1] = v68
		v_u_62[v68] = p64.WindowDepth:Clone()
	end
end
function v_u_1.Plaque(p71) -- name: Plaque
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4
	local v72 = p71.Edge
	v72.BackgroundTransparency = 1
	v72.Rim.BackgroundTransparency = 1
	v72.Rim.Face.BackgroundTransparency = 1
	v72.EdgeHighlight.BackgroundTransparency = 1
	v72.PixelBlackBorder.Transparency = 1
	local v_u_73 = Instance.new("Frame")
	v_u_73.Name = "PlaqueDepth"
	v_u_73.BackgroundTransparency = 1
	v_u_73.Position = UDim2.fromOffset(-6, -2)
	v_u_73.Size = UDim2.new(1, 12, 1, 12)
	v_u_73.Active = false
	v_u_73.Selectable = false
	v_u_73.ZIndex = 1
	v_u_73.Parent = v72.Rim.Face
	local v_u_74 = {}
	local function v83(p75, p76, p77, p78, p79, p80) -- name: strip
		-- upvalues: (copy) v_u_73, (copy) v_u_74
		local v81 = Instance.new("Frame")
		v81.Name = p75
		v81.Position = UDim2.fromOffset(p76, p77)
		v81.Size = p75 == "Glint" and UDim2.fromOffset(p78, p79) or UDim2.new(1, p78, 0, p79)
		v81.BorderSizePixel = 0
		v81.ZIndex = p80
		v81.Active = false
		v81.Selectable = false
		v81.Parent = v_u_73
		v_u_74[p75] = v_u_74[p75] or {}
		local v82 = v_u_74[p75]
		table.insert(v82, v81)
	end
	v83("Ink", -16, 8, 32, 37, 1)
	v83("Joint", -12, 12, 24, 29, 2)
	v83("JointLight", -12, 12, 24, 5, 3)
	v83("Ink", -4, 1, 8, 57, 4)
	v83("Ink", 2, -5, -4, 69, 4)
	v83("Ink", 8, -8, -16, 75, 4)
	v83("Base", 0, 4, 0, 51, 5)
	v83("Base", 6, 0, -12, 60, 5)
	v83("Base", 10, -4, -20, 67, 5)
	v83("Light", 0, 4, -10, 47, 6)
	v83("Light", 6, 0, -22, 56, 6)
	v83("Light", 10, -4, -25, 60, 6)
	v83("Surface", 6, 5, -12, 47, 7)
	v83("Surface", 11, 1, -22, 55, 7)
	v83("Glint", 10, -4, 50, 4, 8)
	v83("Glint", 6, 0, 7, 5, 8)
	local v84 = v_u_3
	for _, v85 in ipairs(v_u_74.Ink) do
		v85.BackgroundColor3 = v84
	end
	return function(p86)
		-- upvalues: (ref) v_u_5, (copy) v_u_74, (ref) v_u_4
		local v87 = p86:Lerp(v_u_5, 0.2)
		for _, v88 in ipairs(v_u_74.Surface) do
			v88.BackgroundColor3 = v87
		end
		local v89 = p86:Lerp(v_u_4, 0.48)
		for _, v90 in ipairs(v_u_74.Light) do
			v90.BackgroundColor3 = v89
		end
		local v91 = p86:Lerp(v_u_4, 0.84)
		for _, v92 in ipairs(v_u_74.Glint) do
			v92.BackgroundColor3 = v91
		end
		local v93 = p86:Lerp(v_u_5, 0.55)
		for _, v94 in ipairs(v_u_74.Base) do
			v94.BackgroundColor3 = v93
		end
		local v95 = p86:Lerp(v_u_5, 0.42)
		for _, v96 in ipairs(v_u_74.Joint) do
			v96.BackgroundColor3 = v95
		end
		for _, v97 in ipairs(v_u_74.JointLight) do
			v97.BackgroundColor3 = p86
		end
	end
end
function v_u_1.Window(p98, p99, p100, p101) -- name: Window
	-- upvalues: (copy) v_u_1
	local v102 = Instance.new("Frame")
	v102.Name = "MenuDepth546"
	v102.BackgroundTransparency = 1
	v102.Position = UDim2.fromOffset(0, -4)
	v102.Size = UDim2.fromScale(1, 1)
	v102.Active = false
	v102.Selectable = false
	v102.ZIndex = p99.ZIndex - 1
	v102.Parent = p98
	v_u_1.Static(v102, p100, p101, 0.82)
	p99.BackgroundTransparency = 1
	p99.Rim.BackgroundTransparency = 1
	p99.Rim.Face.BackgroundTransparency = 1
	p99.EdgeHighlight.BackgroundTransparency = 1
	p99.PixelBlackBorder.Transparency = 1
	local v103 = p98:FindFirstChild("PixelBacking")
	if v103 then
		v103.BackgroundTransparency = 1
	end
end
return v_u_1
-- Path : ReplicatedStorage.ManhwaPixel.UD1InventoryArt
local v_u_1 = {
	["units"] = "rbxassetid://74014265311817",
	["worlds"] = "rbxassetid://87170469682184"
}
local v_u_2 = { "rbxassetid://76365552394604", "rbxassetid://123358289415115" }
local v_u_3 = {
	0,
	204,
	409,
	613,
	818,
	1023
}
local v_u_4 = {
	147,
	142,
	164,
	145,
	137,
	146,
	142,
	164,
	144,
	147
}
function v_u_1.prepare() -- name: prepare
	-- upvalues: (copy) v_u_1
	if game:GetService("RunService"):IsClient() then
		local v5 = require(script.Parent.ImageStream)
		if not v5.Economy() then
			v5.Add(v_u_1.units, 2)
		end
	end
end
local v_u_6 = { "rbxassetid://72110712326217", "rbxassetid://127539646319963" }
local v_u_7 = {
	190,
	190,
	190,
	190,
	0,
	184,
	184,
	185,
	185
}
function v_u_1.scene(p8) -- name: scene
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_2
	local v9
	if v_u_7[p8] and v_u_7[p8] ~= 0 then
		local v10 = (p8 - 1) % 5
		v9 = v_u_6[p8 <= 4 and 1 or 2]
		local _ = v10 % 2 * 512 + 2
		local v11 = v10 / 2
		local _ = math.floor(v11) * 256 + 2
		local _ = v_u_7[p8] - 2
	else
		v9 = nil
	end
	if not v9 then
		local v12 = v_u_2
		local v13 = (p8 - 1) / 5
		v9 = v12[math.floor(v13) + 1]
	end
	return v9
end
local v_u_14 = nil
function v_u_1.prime(p15) -- name: prime
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (ref) v_u_14
	local v16
	if v_u_7[p15] and v_u_7[p15] ~= 0 then
		local v17 = (p15 - 1) % 5
		v16 = v_u_6[p15 <= 4 and 1 or 2]
		local _ = v17 % 2 * 512 + 2
		local v18 = v17 / 2
		local _ = math.floor(v18) * 256 + 2
		local _ = v_u_7[p15] - 2
	else
		v16 = nil
	end
	if v16 and game:GetService("RunService"):IsClient() then
		if not v_u_14 or (v_u_14.Image ~= v16 or not (v_u_14.IsLoaded or v_u_14:GetAttribute("Pending"))) then
			local v19 = v_u_14
			local v_u_20 = Instance.new("ImageLabel")
			v_u_20.Image = v16
			v_u_20.ResampleMode = Enum.ResamplerMode.Pixelated
			v_u_20:SetAttribute("Pending", true)
			v_u_14 = v_u_20
			if v19 and not v19:GetAttribute("Pending") then
				v19:Destroy()
			end
			task.defer(function()
				-- upvalues: (ref) v_u_14, (copy) v_u_20
				local v21 = game:GetService("ContentProvider")
				if v_u_14 == v_u_20 and not v_u_20.IsLoaded then
					local v22 = v21.PreloadAsync
					local v23 = { v_u_20 }
					pcall(v22, v21, v23)
				end
				if v_u_14 == v_u_20 then
					v_u_20:SetAttribute("Pending", nil)
				else
					v_u_20:Destroy()
				end
			end)
		end
	else
		return
	end
end
local v_u_24 = {
	["main"] = 0,
	["night"] = 28,
	["abyss"] = 48
}
local v_u_25 = {
	["main"] = 28,
	["night"] = 20,
	["abyss"] = 20,
	["big"] = 20,
	["stages"] = 10
}
function v_u_1.apply(p26, p27, p28) -- name: apply
	-- upvalues: (copy) v_u_25, (copy) v_u_7, (copy) v_u_6, (copy) v_u_3, (copy) v_u_24, (copy) v_u_2, (copy) v_u_1
	local v29 = p28 or "main"
	if not v_u_25[v29] or (p27 < 1 or v_u_25[v29] < p27) then
		return false
	end
	local v30 = p27 - 1
	local v31, v32, v33
	if v_u_7[p27] and v_u_7[p27] ~= 0 then
		local v34 = (p27 - 1) % 5
		v31 = v_u_6[p27 <= 4 and 1 or 2]
		v32 = v34 % 2 * 512 + 2
		local v35 = v34 / 2
		v33 = math.floor(v35) * 256 + 2
		local _ = v_u_7[p27] - 2
	else
		v31 = nil
		v32 = nil
		v33 = nil
	end
	if v29 == "stages" and v31 then
		p26.Image = v31
		p26.ImageRectSize = Vector2.new(508, 252)
		p26.ImageRectOffset = Vector2.new(v32, v33)
		p26.ScaleType = Enum.ScaleType.Crop
		p26.ResampleMode = Enum.ResamplerMode.Default
		return true
	end
	local v36, v37
	if v29 == "stages" then
		local v38 = v30 % 5 + 1
		v36 = Vector2.new(1, v_u_3[v38] + 2)
		v37 = Vector2.new(817, v_u_3[v38 + 1] - v_u_3[v38] - 4)
	elseif v29 == "big" then
		local v39 = Vector2.new
		local v40 = v30 % 9 * 112
		local v41 = v30 / 9
		v36 = v39(v40, math.floor(v41) * 112 + 672)
		v37 = Vector2.new(112, 112)
	else
		v30 = v30 + v_u_24[v29]
		local v42 = v29 == "main" and 0 or 4
		local v43 = Vector2.new
		local v44 = v30 % 10 * 96 + v42
		local v45 = v30 / 10
		v36 = v43(v44, math.floor(v45) * 96 + v42)
		v37 = Vector2.new(96 - v42 * 2, 96 - v42 * 2)
	end
	if v29 ~= "stages" then
		v48 = v_u_1.units
		p26.Image = v48
		p26.ImageRectSize = v37
		p26.ImageRectOffset = v36
		p26.ScaleType = Enum.ScaleType.Fit
		p26.ResampleMode = v29 == "stages" and Enum.ResamplerMode.Default or Enum.ResamplerMode.Pixelated
		return true
	end
	local v46 = v_u_2
	local v47 = v30 / 5
	local v48 = v46[math.floor(v47) + 1]
	if v48 then
		p26.Image = v48
		p26.ImageRectSize = v37
		p26.ImageRectOffset = v36
		p26.ScaleType = Enum.ScaleType.Fit
		p26.ResampleMode = v29 == "stages" and Enum.ResamplerMode.Default or Enum.ResamplerMode.Pixelated
		return true
	end
	v48 = v_u_1.units
	p26.Image = v48
	p26.ImageRectSize = v37
	p26.ImageRectOffset = v36
	p26.ScaleType = Enum.ScaleType.Fit
	p26.ResampleMode = v29 == "stages" and Enum.ResamplerMode.Default or Enum.ResamplerMode.Pixelated
	return true
end
function v_u_1.field(p49, p50, p51, p52, p53, p54) -- name: field
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_4, (copy) v_u_2, (copy) v_u_3
	local v55, v56, v57, v58
	if v_u_7[p51] and v_u_7[p51] ~= 0 then
		local v59 = (p51 - 1) % 5
		v55 = v_u_6[p51 <= 4 and 1 or 2]
		v56 = v59 % 2 * 512 + 2
		local v60 = v59 / 2
		v57 = math.floor(v60) * 256 + 2
		v58 = v_u_7[p51] - 2
	else
		v55 = nil
		v56 = nil
		v57 = nil
		v58 = nil
	end
	if v55 then
		local v61 = p53 * 2
		local v62 = math.round(v61)
		local v63 = p52 * 1.08
		local v64 = math.round(v63)
		local v65 = math.min(v62, v64)
		local v66 = math.max(p52, v65)
		local v67 = (p52 - v66) / 2
		local v68 = math.floor(v67)
		for _, v69 in ipairs({ p49, p50 }) do
			v69.Image = v55
			v69.ScaleType = Enum.ScaleType.Stretch
			v69.ResampleMode = Enum.ResamplerMode.Pixelated
			v69.ImageColor3 = Color3.fromRGB(206, 213, 227)
		end
		p49.ImageRectOffset = Vector2.new(v56, v57)
		p49.ImageRectSize = Vector2.new(508, v58)
		p49.Position = UDim2.fromOffset(v68, 0)
		p49.Size = UDim2.fromOffset(v66, p54 + 1)
		p50.ImageRectOffset = Vector2.new(v56, v57 + v58)
		p50.ImageRectSize = Vector2.new(508, 252 - v58)
		p50.Position = UDim2.fromOffset(v68, p54)
		p50.Size = UDim2.fromOffset(v66, p53 - p54 + 1)
	else
		local v70 = (p51 - 1) % 5 + 1
		local v71 = v_u_4[p51]
		local v72 = v_u_2
		local v73 = (p51 - 1) / 5
		local v74 = v72[math.floor(v73) + 1]
		local v75 = p53 * 3.1
		local v76 = p52 * 1.16
		local v77 = math.min(v75, v76)
		local v78 = math.round(v77)
		local v79 = math.max(p52, v78)
		local v80 = (p52 - v79) * 0.5
		local v81 = math.floor(v80)
		for _, v82 in ipairs({ p49, p50 }) do
			v82.Image = v74
			v82.ScaleType = Enum.ScaleType.Stretch
			v82.ResampleMode = p49.Parent and p49.Parent.AbsoluteSize.Y > 510 and Enum.ResamplerMode.Pixelated or Enum.ResamplerMode.Default
		end
		p49.ImageRectOffset = Vector2.new(1, v_u_3[v70] + 2)
		p49.ImageRectSize = Vector2.new(817, v71 - 2)
		p49.Position = UDim2.fromOffset(v81, 0)
		p49.Size = UDim2.fromOffset(v79, p54 + 1)
		p50.ImageRectOffset = Vector2.new(1, v_u_3[v70] + v71)
		p50.ImageRectSize = Vector2.new(817, v_u_3[v70 + 1] - v_u_3[v70] - v71 - 2)
		p50.Position = UDim2.fromOffset(v81, p54)
		p50.Size = UDim2.fromOffset(v79, p53 - p54 + 1)
	end
end
function v_u_1.draw(p83, p84, p85, p86, p87, p88, p89) -- name: draw
	-- upvalues: (copy) v_u_1
	local v90 = Instance.new("ImageLabel")
	v90.BackgroundTransparency = 1
	v90.Name = p84
	v90.BorderSizePixel = 0
	v90.Size = UDim2.fromOffset(p88, p88)
	v90.Position = UDim2.fromOffset(p86, p87)
	v90.ZIndex = p83.ZIndex + 1
	local v91 = v_u_1.apply
	assert(v91(v90, p85, p89))
	v90.Parent = p83
	return v90
end
return v_u_1
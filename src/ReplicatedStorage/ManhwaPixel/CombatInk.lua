-- Path : ReplicatedStorage.ManhwaPixel.CombatInk
local v1 = {}
local v_u_2 = {
	"moriTracks",
	"urekTracks",
	"shinsuTracks",
	"towerTracks",
	"eclipseTracks",
	"slayerTracks",
	"ascent",
	"rose",
	"valor"
}
local v_u_3 = {
	"solar",
	"feathers",
	"rain",
	"aeon",
	"dial",
	"spring",
	"folio",
	"umbra",
	"night"
}
local v_u_4 = {
	UDim2.fromOffset(0, 1),
	UDim2.fromOffset(-1, 0),
	UDim2.fromOffset(1, 0),
	UDim2.fromOffset(0, -1)
}
local v_u_5 = Color3.fromRGB(6, 5, 14)
function v1.Clear(p6) -- name: Clear
	local v7 = p6.combatInk
	if v7 then
		for _, v8 in ipairs(v7) do
			v8:Destroy()
		end
		p6.combatInk = nil
	end
end
local function v_u_19(p9, p10, p11, p12) -- name: contour
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v13 = 1 - (1 - p10.ImageTransparency) * p12
	local v14 = p9.used
	local v15 = p10.Position
	for v16 = 1, p11 do
		local v17 = v14 + v16
		local v18 = p9[v17]
		if not v18 then
			v18 = Instance.new("ImageLabel")
			v18.Name = "CombatContour"
			v18.BackgroundTransparency = 1
			v18.ImageColor3 = v_u_5
			v18.ResampleMode = Enum.ResamplerMode.Pixelated
			v18.Visible = false
			p9[v17] = v18
		end
		if v18.Image ~= p10.Image then
			v18.Image = p10.Image
		end
		v18.AnchorPoint = p10.AnchorPoint
		v18.Size = p10.Size
		v18.Position = v15 + v_u_4[v16]
		v18.Rotation = p10.Rotation
		v18.ImageRectOffset = p10.ImageRectOffset
		v18.ImageRectSize = p10.ImageRectSize
		v18.ImageTransparency = v13
		v18.ZIndex = p10.ZIndex - 1
		if v18.Parent ~= p10.Parent then
			v18.Parent = p10.Parent
		end
		v18.Visible = true
	end
	p9.used = p9.used + p11
end
local function v_u_24(p20) -- name: solid
	if p20.tile then
		local v21 = p20.hunterInk
		if v21 then
			if p20.tile > 1 and (p20.tile ~= 24 and p20.curve ~= "soft") then
				v21 = p20.curve ~= "fall"
			else
				v21 = false
			end
		end
		return v21
	end
	if p20.row then
		local v22
		if p20.row < 7 and p20.curve ~= "soft" then
			v22 = p20.curve ~= "fall"
		else
			v22 = false
		end
		return v22
	end
	local v23 = p20.k
	if v23 then
		if p20.style == "mist" then
			v23 = false
		else
			v23 = p20.k ~= 12
		end
	end
	return v23
end
function v1.Update(p25, p26) -- name: Update
	-- upvalues: (copy) v_u_2, (copy) v_u_19, (copy) v_u_3, (copy) v_u_24
	local v27 = p25.combatInk
	if not p26 then
		if v27 and v27.used > 0 then
			for v28 = 1, v27.used do
				local v29 = v27[v28]
				v29.Visible = false
				v29.Image = ""
			end
			v27.used = 0
		end
		return
	end
	if not v27 then
		v27 = {
			["used"] = 0
		}
		p25.combatInk = v27
	end
	local v30 = v27.used
	v27.used = 0
	local v31 = p25.reducedLayers
	for _, v32 in ipairs(v_u_2) do
		local v33 = p25[v32]
		if not v33 then
			continue
		end
		for _, v34 in pairs(v33) do
			local v35 = v34.active
			local v36 = v35 and (v35.Parent and v35.Visible)
			if v36 then
				if v35.ImageTransparency < 0.985 and (v35.Size.X.Offset > 1 and v35.Size.Y.Offset > 1) then
					v36 = v35.IsLoaded
				else
					v36 = false
				end
			end
			if not v36 then
				continue
			end
			local v37 = (v31 or v27.used >= 10) and 1 or (v27.used >= 4 and 2 or 4)
			v_u_19(v27, v35, v37, v37 == 4 and 0.66 or 0.79)
		end
	end
	local v38 = p25.resonance
	local v39 = v31 and 5 or 16
	if p25.valor then
		for _, v40 in pairs(p25.valor) do
			if not (v40.visual and v40.aux437) then
				continue
			end
			for v41, v42 in pairs(v40.aux437) do
				if v39 <= v27.used then
					break
				end
				local v43 = v42 and (v42.Parent and v42.Visible)
				if v43 then
					if v42.ImageTransparency < 0.985 and (v42.Size.X.Offset > 1 and v42.Size.Y.Offset > 1) then
						v43 = v42.IsLoaded
					else
						v43 = false
					end
				end
				if not v43 or tostring(v41):match("^arc") then
					continue
				end
				local v44 = v_u_19
				local v45 = v39 - v27.used
				v44(v27, v42, math.min(v45, v31 and 1 or 2), 0.73)
			end
		end
	end
	if v38 then
		for v46 = 1, #v_u_3 + 1 do
			if v39 <= v27.used then
				break
			end
			local v47 = #v_u_3 < v46 and v38 and v38 or v38[v_u_3[v46]]
			if not (v47 and v47.live) then
				continue
			end
			for _, v48 in ipairs(v47.live) do
				if v39 <= v27.used then
					break
				end
				local v49 = v48.im
				if not v_u_24(v48) then
					continue
				end
				local v50 = v49 and (v49.Parent and v49.Visible)
				if v50 then
					if v49.ImageTransparency < 0.985 and (v49.Size.X.Offset > 1 and v49.Size.Y.Offset > 1) then
						v50 = v49.IsLoaded
					else
						v50 = false
					end
				end
				if not v50 or (v49.ImageTransparency >= 0.84 or (v49.ZIndex <= 0 or v49.Size.X.Offset * v49.Size.Y.Offset < 1700)) then
					continue
				end
				local v51 = v_u_19
				local v52 = v39 - v27.used
				v51(v27, v49, math.min(v52, v31 and 1 or 2), 0.74)
			end
		end
	end
	local v53 = v27.used
	if v53 < v30 then
		v27.used = v30
		local v54 = v53 + 1
		for v55 = v54, v27.used do
			local v56 = v27[v55]
			v56.Visible = false
			v56.Image = ""
		end
		v27.used = v54 - 1
	end
end
return v1
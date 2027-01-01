-- Path : ReplicatedStorage.ManhwaPixel.GuildUltimateV02
local v_u_1 = {}
local v_u_2 = require(script.Parent.RiftUltimateV02)
v_u_1.riftAudio = v_u_2.audio
local v_u_3 = require(script.Parent.GuildUltimateFrames)
local v_u_4 = require(script.Parent.BossMechanics).GuildMoves
local v_u_5 = {
	"rbxassetid://129806653760164",
	"rbxassetid://117570728470383",
	"rbxassetid://122120009518719",
	"rbxassetid://128161154421039",
	"rbxassetid://119370885749513",
	"rbxassetid://130463270352431",
	"rbxassetid://128895671725664",
	"rbxassetid://108204662382869",
	"rbxassetid://110472683583916",
	"rbxassetid://138111791014604",
	"rbxassetid://74310512863207",
	"rbxassetid://126282146219490"
}
v_u_1.audio = "rbxassetid://138020303365963"
function v_u_1.warm(p6, p7, p8) -- name: warm
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5
	p6.ultFrames = (p6.row > 3 and v_u_2.frames or v_u_3)[p6.row]
	p6.ultTextures = p6.row > 3 and v_u_2.textures or v_u_5
	p6.guildPages = {}
	for _, v9 in ipairs(p6.ultFrames) do
		for _, v10 in ipairs(v9) do
			local v11 = v10[1]
			if p6.guildPages[v11] then
				continue
			end
			local v12 = p8(p6.field, p6.z)
			v12.Name = "GuildUltPin"
			v12.Image = p6.ultTextures[v11]
			v12.Size = UDim2.fromOffset(2, 2)
			v12.ImageTransparency = 0.995
			v12.Visible = true
			p6.guildPages[v11] = v12
			local v13 = p6.pins
			table.insert(v13, v12)
			table.insert(p7, v12)
		end
	end
end
function v_u_1.clear(p14, p15) -- name: clear
	if p14.guildLayers then
		for _, v16 in ipairs(p14.guildLayers) do
			if p15 then
				v16:Destroy()
			else
				v16.Visible = false
			end
		end
		if p15 then
			p14.guildLayers = nil
			p14.guildPages = nil
		end
	end
end
function v_u_1.setup(p17, p18) -- name: setup
	-- upvalues: (copy) v_u_4
	local v19 = v_u_4[p18]
	for v20, v21 in ipairs(v19.beats) do
		p17.hits[v20] = {
			["time"] = nil,
			["k"] = 4,
			["time"] = p17.due + v21
		}
	end
	p17.last = p17.hits[#p17.hits].time
	p17.cursor = 1
end
function v_u_1.frame(p22, p23, p24) -- name: frame
	local v25 = p22.charge
	if v25 then
		local v26 = p24 - v25.time
		if v25.fired and v25.fired <= p24 then
			v26 = 3.5 + p24 - v25.fired
		end
		if v26 >= 0 and v26 < 5.63 then
			local v27 = p22.ultFrames
			local v28 = v27[1]
			local v29 = v25.cursor or 1
			while v29 > 1 and v28[v29][10] > v26 + 0.0001 do
				v29 = v29 - 1
			end
			while v29 < #v28 and v28[v29 + 1][10] <= v26 + 0.0001 do
				v29 = v29 + 1
			end
			v25.cursor = v29
			local v30 = p23.c
			local v31 = v30:Position({
				["side"] = 1,
				["slot"] = 4
			})
			local v32 = v30:Position({
				["side"] = 1,
				["slot"] = 1
			})
			local v33, v34 = v30:Position({
				["side"] = 2,
				["slot"] = 1
			})
			local v35 = (v31 + v32) * 0.5
			local v36 = (v33 - v35) / 248
			local v37 = math.clamp(v36, 1.7, 2.33)
			local v38 = v26 / 0.54
			local v39 = math.clamp(v38, 0, 1)
			local v40 = (p24 - v25.last - 0.53) / 0.41
			local v41 = math.clamp(v40, 0, 1)
			if p22.row > 3 then
				local v42 = (p24 - v25.last - 0.64) / 0.67
				v41 = math.clamp(v42, 0, 1)
			end
			local v43 = v39 * v39 * (3 - v39 * 2) * (1 - v41 * v41 * (3 - v41 * 2))
			local v44 = v36 + (v37 - v36) * v43
			local v45 = math.clamp(v37, 1.75, 2.26)
			return v28[v29], v27[2][v29], v35, v34 - v45 * 41, v44, v45, v26, 248 * (v44 - v36)
		end
	end
end
function v_u_1.pose(p46, p47, p48, p49, p50, p51) -- name: pose
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v52, _, _, _, v53, v54, v55, v56 = v_u_1.frame(p46, p47, p47.clock)
	if v52 then
		if p46.row > 3 then
			local v57 = p46.charge
			local v58 = v55 / 0.34
			local v59 = math.max(0, v58)
			local v60 = (4.81 - v55) / 0.61
			local v61 = math.max(0, v60)
			local v62 = math.min(1, v59, v61)
			if v57.fired and (p46.cast and p46.cast.time >= v57.fired) then
				local v63 = (p46.cast.time + 0.34 - p47.clock) / 0.23
				local v64 = math.clamp(v63, 0, 1)
				v62 = math.min(v62, v64)
			end
			if v62 > 0 then
				p48.riftScale = v_u_2.scale[p46.row] * v54
				p48.riftBlend = v62
				p48.guardPhase = v52[13]
				local v65 = v56 + v52[11] * v53
				local v66 = v52[12] * v54
				if v57.fired then
					v65 = v65 * v62
					v66 = v66 * v62
				end
				return p49 + v65, p50 + v66, p51 + v66
			end
		elseif p47.clock <= p46.charge.last + 0.95 then
			p48.guardPhase = v52[13]
			return p49 + v56 + v52[11] * v53, p50 + v52[12] * v54, p51 + v52[12] * v54
		end
	else
		return
	end
end
function v_u_1.draw(p67, p68, p69, p70) -- name: draw
	-- upvalues: (copy) v_u_1
	v_u_1.clear(p67, false)
	if not (p69 and p67.charge) then
		return 0
	end
	local v71, v72, v73, v74, v75, v76, _ = v_u_1.frame(p67, p68, p68.clock)
	if not v71 then
		return 0
	end
	if p68.clock > p67.charge.last + 0.53 then
		v75 = math.min(v75, 2.33)
	end
	if not p67.guildLayers then
		p67.guildLayers = { p70(p68.ground, 6), p70(p67.field, p67.z + 1) }
		p67.guildLayers[1].Name = "GuildUltBack"
		p67.guildLayers[2].Name = "GuildUltFront"
	end
	for v77, v78 in ipairs(p67.guildLayers) do
		local v79 = v77 == 1 and v71 and v71 or v72
		if v79[4] <= 0 or v79[5] <= 0 then
			continue
		end
		local v80 = p67.ultTextures[v79[1]]
		if v78.Image ~= v80 then
			v78.Image = v80
		end
		v78.ImageRectOffset = Vector2.new(v79[2], v79[3])
		v78.ImageRectSize = Vector2.new(v79[4], v79[5])
		local v81 = UDim2.fromOffset
		local v82 = v73 + v75 * v79[6]
		local v83 = math.round(v82)
		local v84 = v74 + v76 * v79[7]
		v78.Position = v81(v83, (math.round(v84)))
		local v85 = UDim2.fromOffset
		local v86 = v75 * v79[8]
		local v87 = math.round(v86)
		local v88 = v76 * v79[9]
		v78.Size = v85(v87, (math.round(v88)))
		v78.Visible = true
		p67.count = p67.count + 1
	end
	local v89 = p68.clock - p67.charge.last
	local v90
	if v89 > 0 then
		local v91 = (v89 - 0.065) * 8
		local v92 = math.clamp(v91, 0, 1) * 0.36
		local v93 = (0.78 - v89) * 4
		v90 = v92 * math.clamp(v93, 0, 1) or 0
	else
		v90 = 0
	end
	return v90
end
return v_u_1
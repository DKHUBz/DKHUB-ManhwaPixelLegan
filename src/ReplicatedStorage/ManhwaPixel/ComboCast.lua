-- Path : ReplicatedStorage.ManhwaPixel.ComboCast
local v1 = script.Parent
local v2 = require(v1.ComboTracks)
local v3 = require(v1.SpriteAtlas).frames
local v4 = require(v1.FreyAssets)
local v_u_5 = {
	["W"] = { require(v1.SeraRoster).id },
	["T"] = require(v1.UD1TideV08).Sheets,
	["G"] = require(v1.UD1GreedAtlas).Sheets,
	["H"] = require(v1.HanIslatAssets).Actor,
	["Y"] = require(v1.YurnetSidAssets).Actor,
	["J"] = require(v1.JinhyeokAssets).Actor,
	["O"] = require(v1.KangWooAssets).King,
	["F"] = { v4.Actor },
	["S"] = { v3.Jinwoo[1].source },
	["s"] = { v3.AwakeJinwooPrestige[1].source },
	["R"] = { v3.LegacyRegressor[1].source },
	["r"] = { v3.Awake_regressor[1].source }
}
local v_u_6 = v2.rects
local v_u_7 = table.clone(v2.tracks)
local v_u_8 = require(v1.SeraDuets).cast
local v9 = {}
for v10, v11 in pairs(v_u_8.tracks) do
	v_u_7[v10] = v11
end
local v_u_12 = math.floor
local v_u_13 = math.clamp
local v_u_14 = math.round
local v_u_15 = table.freeze({})
for v16, v17 in pairs(v_u_7) do
	if v17.images then
		continue
	end
	local v18 = v17.art
	local v19 = v17.poses
	local v20 = {}
	for v21 = 2, #v19, 2 do
		local v22 = v_u_5[v18]
		local v23 = v19[v21]
		local v24
		if v_u_8.tracks[v16] then
			v24 = v_u_8.rects[v23]
		else
			v24 = v_u_6[v23]
		end
		local v25 = v22[v24[1]]
		if not v25 or table.find(v20, v25) then
			continue
		end
		table.insert(v20, v25)
	end
	v17.images = table.freeze(v20)
end
function v9.images(p26) -- name: images
	-- upvalues: (copy) v_u_7, (copy) v_u_15
	local v27 = v_u_7[p26]
	return v27 and v27.images or v_u_15
end
local function v_u_34(p28, p29, p30) -- name: sample
	-- upvalues: (copy) v_u_12
	local v31 = #p28 / p29
	local v32 = 1
	while v32 < v31 do
		local v33 = v_u_12((v32 + v31 + 1) * 0.5)
		if p28[(v33 - 1) * p29 + 1] <= p30 then
			v32 = v33
		else
			v31 = v33 - 1
		end
	end
	return (v32 - 1) * p29 + 1
end
function v9.release(p35) -- name: release
	if p35.current then
		local v36 = p35.current
		if v36 then
			v36.ImageTransparency = 0.99
			v36.Position = UDim2.fromOffset(3, 3)
			v36.Size = UDim2.fromOffset(1, 1)
			v36.Name = "LinkWarm"
		end
		p35.current = nil
	end
end
function v9.draw(p37, p38, p39, p40, p41) -- name: draw
	-- upvalues: (copy) v_u_7, (copy) v_u_34, (copy) v_u_8, (copy) v_u_6, (copy) v_u_13, (copy) v_u_5, (copy) v_u_14
	local v42 = v_u_7[p38]
	if v42 then
		local v43 = p39 * 60 + 0.00001
		local v44 = v42.poses
		local v45 = v42.motion
		local v46 = v44[v_u_34(v44, 2, v43) + 1]
		local v47
		if v_u_8.tracks[p38] then
			v47 = v_u_8.rects[v46]
		else
			v47 = v_u_6[v46]
		end
		local v48 = v_u_34(v45, 4, v43)
		local v49 = v48 + 4 <= #v45 and (v_u_13((v43 - v45[v48]) / (v45[v48 + 4] - v45[v48]), 0, 1) or 0) or 0
		local v50 = v48 + 1
		local v51 = v45[v50]
		local v52
		if v49 == 0 then
			v52 = v51 * 0.1
		else
			v52 = (v51 + (v45[v50 + 4] - v51) * v49) * 0.1
		end
		local v53 = v48 + 2
		local v54 = v45[v53]
		local v55
		if v49 == 0 then
			v55 = v54 * 0.1
		else
			v55 = (v54 + (v45[v53 + 4] - v54) * v49) * 0.1
		end
		local v56 = v48 + 3
		local v57 = v45[v56]
		local v58
		if v49 == 0 then
			v58 = v57 * 0.1
		else
			v58 = (v57 + (v45[v56 + 4] - v57) * v49) * 0.1
		end
		local v59 = v_u_5[v42.art][v47[1]]
		local v60 = p37.warm[v59]
		if v60 and v60.IsLoaded then
			if p37.current ~= v60 then
				local v61 = p37.current
				if v61 then
					v61.ImageTransparency = 0.99
					v61.Position = UDim2.fromOffset(3, 3)
					v61.Size = UDim2.fromOffset(1, 1)
					v61.Name = "LinkWarm"
				end
				p37.current = v60
				v60.Name = p37.name
			end
			local v62 = v47[2]
			local v63 = v47[3]
			local v64 = v47[4]
			local v65 = v47[5]
			local v66 = v47[9] or v64
			local v67 = v47[10] or v65
			local v68, v69 = p40(v52, v55)
			local v70 = v58 / v47[8] * math.abs(p41)
			local v71 = v68 + (p41 > 0 and v47[6] or -v47[6] - v66) * v70
			local v72 = v69 + v47[7] * v70
			v60.ImageRectOffset = Vector2.new(p41 > 0 and v62 and v62 or v62 + v64, v63)
			v60.ImageRectSize = Vector2.new(p41 > 0 and v64 and v64 or -v64, v65)
			v60.Position = UDim2.fromOffset(v_u_14(v71), (v_u_14(v72)))
			v60.Size = UDim2.fromOffset(v_u_14(v71 + v66 * v70) - v_u_14(v71), v_u_14(v72 + v67 * v70) - v_u_14(v72))
			v60.ImageTransparency = 0
			return v_u_14(v68), v_u_14(v69), v_u_14(v58 * math.abs(p41)), v52, v55
		end
	end
end
return table.freeze(v9)
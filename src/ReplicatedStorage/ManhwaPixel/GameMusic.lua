-- Path : ReplicatedStorage.ManhwaPixel.GameMusic
local v_u_1 = require(script.Parent.MusicCatalog)
local v_u_2 = {}
v_u_2.__index = v_u_2
function v_u_2.new(p3, p_u_4) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v5 = v_u_2
	local v6 = setmetatable({
		["players"] = nil,
		["positions"] = nil,
		["gui"] = nil,
		["duckUntil"] = 0,
		["players"] = {},
		["positions"] = {},
		["gui"] = p_u_4
	}, v5)
	local v7 = p3.master
	for _, v_u_8 in ipairs({
		"normal",
		"boss",
		"ambience",
		"infinite",
		"infiniteBoss"
	}) do
		local v9 = v_u_1[v_u_8]
		local v10 = Instance.new("AudioPlayer")
		v10.Name = "Music_" .. v_u_8
		v10.Asset = v9.asset
		v10.Volume = 0
		v10.PlaybackSpeed = 1
		v10.Looping = true
		v10.Parent = p3.root
		local v11 = Instance.new("Wire")
		v11.SourceInstance = v10
		v11.TargetInstance = v7
		v11.Parent = p3.root
		v6.players[v_u_8] = v10
		v10.Looped:Connect(function()
			-- upvalues: (copy) p_u_4, (copy) v_u_8
			p_u_4:SetAttribute("Loops_" .. v_u_8, (p_u_4:GetAttribute("Loops_" .. v_u_8) or 0) + 1)
		end)
	end
	return v6
end
function v_u_2.Duck(p12, p13) -- name: Duck
	local v14 = p12.duckUntil
	local v15 = os.clock() + (p13 or 0.6)
	p12.duckUntil = math.max(v14, v15)
end
function v_u_2.Update(p16, p17, p18, p19) -- name: Update
	-- upvalues: (copy) v_u_1
	local v20 = false
	for _, v21 in ipairs(p18.units) do
		if v21.side ~= 2 or (not v21.boss or v21.hp <= 0) then
			continue
		end
		v20 = true
	end
	if p18.mode == "dummy" then
		v20 = false
	end
	local v22 = v20 and "boss" or "normal"
	local v23 = p18.mode == "infinite" and (v20 and "infiniteBoss" or "infinite") or v22
	if not p16.players[v23].IsReady then
		v23 = v22
	end
	local v24 = p18.paused and 0.4 or 1
	local v25 = v_u_1[v23]
	local v26 = p16.scene
	if v26 then
		v26 = p16.players[p16.scene]
	end
	local v27
	if v25.family and (v26 and (v26.IsPlaying and v_u_1[p16.scene].family == v25.family)) then
		v27 = v26.TimePosition or nil
	else
		v27 = nil
	end
	if p18.done then
		v24 = v24 * 0.6
	end
	if os.clock() < p16.duckUntil then
		v24 = v24 * 0.55
	end
	local v28 = -math.min(p17, 0.1) * 3
	local v29 = 1 - math.exp(v28)
	for v30, v31 in pairs(p16.players) do
		local v32 = v30 == "ambience"
		local v33 = ((not v32 or p19.ambience == false) and true or false) and not v32
		if v33 then
			v33 = p19.music
		end
		local v34
		if v32 then
			v34 = p19.ambienceVolume or 3
		else
			v34 = p19.musicVolume or 5
		end
		local v35 = v33 and (v32 or v30 == v23) and (v_u_1[v30].gain * v34 / 10 * v24 or 0) or 0
		if v31.IsReady and (not v31.IsPlaying and v35 > 0) then
			v31.TimePosition = v27 and v30 == v23 and v27 % v25.seconds or (p16.positions[v30] or 0)
			v31:Play()
		end
		v31.Volume = v31.Volume + (v35 - v31.Volume) * v29
		if v35 ~= 0 or v31.Volume >= 0.0001 then
			continue
		end
		v31.Volume = 0
		if not v31.IsPlaying then
			continue
		end
		p16.positions[v30] = v31.TimePosition
		v31:Stop()
	end
	if p16.scene ~= v23 then
		p16.scene = v23
		p16.gui:SetAttribute("MusicScene", v23)
	end
end
return v_u_2
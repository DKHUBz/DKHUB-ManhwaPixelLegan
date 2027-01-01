-- Path : ReplicatedStorage.ManhwaPixel.UD1RiftSound
local v_u_1 = require(script.Parent.UD1RiftFrames)
local v_u_2 = {}
v_u_2.__index = v_u_2
function v_u_2.warm() -- name: warm
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if not v_u_2.source then
		local v_u_3 = Instance.new("AudioPlayer")
		v_u_3.Name = "RiftPreload"
		v_u_3.Volume = 0
		v_u_3.Asset = v_u_1.audio
		v_u_2.source = v_u_3
		task.defer(function()
			-- upvalues: (copy) v_u_3
			local v4 = game:GetService("ContentProvider")
			local v5 = v4.PreloadAsync
			local v6 = { v_u_3 }
			pcall(v5, v4, v6)
		end)
	end
end
function v_u_2.new(p7) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v8 = p7.audio
	local v9 = v_u_2
	local v10 = setmetatable({
		["c"] = nil,
		["played"] = 0,
		["missed"] = 0,
		["last"] = -10,
		["clock"] = 0,
		["voices"] = nil,
		["prior"] = nil,
		["endAt"] = nil,
		["seen"] = nil,
		["pending"] = nil,
		["c"] = p7,
		["voices"] = {},
		["prior"] = {},
		["endAt"] = {},
		["seen"] = {},
		["pending"] = {}
	}, v9)
	if not (v8 and v8.master) then
		return v10
	end
	v_u_2.warm()
	local v11 = Instance.new("Folder")
	v11.Name = "RiftMix"
	v11.Parent = v8.root
	v10.folder = v11
	for v12 = 1, v_u_1.voices do
		local v13 = Instance.new("AudioPlayer")
		v13.Name = "Voice" .. v12
		v13.Volume = 0
		v13.Asset = v_u_1.audio
		v13.Parent = v11
		local v14 = Instance.new("Wire")
		v14.SourceInstance = v13
		v14.TargetInstance = v8.master
		v14.Parent = v13
		v10.voices[v12] = v13
		v10.prior[v12] = 0
		v10.endAt[v12] = 0
	end
	return v10
end
function v_u_2.stop(p15) -- name: stop
	local v16 = p15.pending
	table.clear(v16)
	for v17, v18 in ipairs(p15.voices) do
		v18:Stop()
		p15.endAt[v17] = 0
	end
end
function v_u_2.muteSource(p19, p20) -- name: muteSource
	for v21, v22 in pairs(p19.pending) do
		if v22[2] ~= p20 or v22[1] >= 3 then
			continue
		end
		p19.pending[v21] = nil
	end
	for v23, v24 in pairs(p19.keys or {}) do
		if v24 ~= p20 or p19.prior[v23] >= 3 then
			continue
		end
		p19.voices[v23]:Stop()
		p19.endAt[v23] = 0
	end
end
function v_u_2.update(p25, p26, p27, p28) -- name: update
	local v29 = p25.c.audio
	local v30 = p25.c.p.settings
	p25.speed = p27
	p25.clock = p25.clock + p26
	local v31 = p28 or not v30.sfx or ((v30.sfxVolume or 8) <= 0 and true or (not v29 or v29.muted))
	if v31 and not p25.off then
		p25:stop()
	end
	p25.off = v31
	if not v31 and next(p25.pending) then
		for v32, v33 in pairs(p25.pending) do
			if p25.clock > v33[3] then
				p25.pending[v32] = nil
				p25.missed = p25.missed + 1
			else
				if not p25.voices[1].IsReady then
					continue
				end
				p25.pending[v32] = nil
				p25:play(v32, v33[1], v33[2])
			end
		end
	end
end
function v_u_2.play(p34, p35, p36, p37) -- name: play
	-- upvalues: (copy) v_u_1
	if p34.off or not (p34.folder and p35) then
		return
	end
	local v38 = p34.clock
	local v39 = p34.speed >= 3
	if v38 - (p34.seen[p35] or -10) < (v39 and 0.115 or 0.05) then
		return
	end
	if p36 == 1 and (v38 - p34.last < (v39 and 0.155 or 0.07) or p34.speed >= 6 and p35 > 36) then
		return
	end
	if p36 == 2 and (p34.speed >= 6 and v38 - p34.last < 0.08) then
		return
	end
	local v40 = p36
	local v41 = nil
	for v42, v43 in ipairs(p34.voices) do
		if not v43.IsReady then
			continue
		end
		if p34.endAt[v42] <= v38 then
			v41 = v42
			break
		end
		if p34.prior[v42] >= p36 then
			continue
		end
		p36 = p34.prior[v42]
		v41 = v42
	end
	if v41 then
		local v44 = p34.voices[v41]
		local v45
		if p35 > 36 then
			v45 = v39 and 1.46 or 1
		else
			v45 = v39 and 1.14 or 1
		end
		local v46 = p35 >= 43 and 0.46 or (p35 >= 37 and 0.77 or (v40 == 1 and 0.5 or (v39 and 0.86 or 1.4)))
		local v47 = (p35 - 1) * v_u_1.stride
		v44:Stop()
		v44.PlaybackRegion = NumberRange.new(v47, v47 + v46)
		v44.TimePosition = v47
		v44.PlaybackSpeed = v45
		local v48 = v40 == 1 and 0.23 or (v40 == 2 and 0.39 or 0.63)
		local v49 = (p34.c.p.settings.sfxVolume or 8) * 0.1
		v44.Volume = v48 * math.clamp(v49, 0, 1) * (v39 and 0.77 or 1)
		v44:Play()
		p34.prior[v41] = v40
		p34.endAt[v41] = v38 + v46 / v45
		p34.seen[p35] = v38
		p34.last = v38
		p34.keys = p34.keys or {}
		p34.keys[v41] = p37
		p34.played = p34.played + 1
	elseif not (p34.voices[1].IsReady or p34.pending[p35]) then
		p34.pending[p35] = { v40, p37, v38 + (p35 > 36 and 0.16 or 0.12) }
	end
end
function v_u_2.close(p50) -- name: close
	p50:stop()
	if p50.folder then
		p50.folder:Destroy()
		p50.folder = nil
	end
	local v51 = p50.voices
	table.clear(v51)
end
return v_u_2
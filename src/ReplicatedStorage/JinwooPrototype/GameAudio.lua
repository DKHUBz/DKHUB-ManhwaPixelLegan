-- Path : ReplicatedStorage.JinwooPrototype.GameAudio
local v_u_1 = game:GetService("SoundService")
local v_u_2 = require(script.Parent.SoundCues)
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = nil
function v_u_3.new(p5) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (ref) v_u_4
	local v6 = v_u_3
	local v_u_7 = setmetatable({
		["voices"] = nil,
		["muted"] = false,
		["last"] = nil,
		["index"] = 0,
		["voices"] = {},
		["last"] = {}
	}, v6)
	local v8 = Instance.new("Folder")
	v8.Name = "ManhwaPixelAudio"
	v8.Parent = v_u_1
	v_u_7.root = v8
	local v9 = Instance.new("AudioDeviceOutput")
	v9.Name = "GameOutput"
	v9.Parent = v8
	for v10 = 1, 8 do
		local v11 = Instance.new("AudioPlayer")
		v11.Name = "SfxVoice" .. v10
		v11.Asset = "rbxassetid://123120127543505"
		v11.Volume = 0.35
		v11.Parent = v8
		local v12 = Instance.new("Wire")
		v12.SourceInstance = v11
		v12.TargetInstance = v9
		v12.Parent = v8
		v_u_7.voices[v10] = v11
	end
	local function v14(p13) -- name: hook
		-- upvalues: (copy) v_u_7
		if p13:IsA("GuiButton") then
			p13.Activated:Connect(function()
				-- upvalues: (ref) v_u_7
				v_u_7:Play("click")
			end)
		end
	end
	for _, v15 in ipairs(p5:GetDescendants()) do
		if not v15:IsA("GuiButton") then
			continue
		end
		v15.Activated:Connect(function()
			-- upvalues: (copy) v_u_7
			v_u_7:Play("click")
		end)
	end
	v_u_7.connection = p5.DescendantAdded:Connect(v14)
	v_u_4 = v_u_7
	return v_u_7
end
function v_u_3.Play(p16, p17) -- name: Play
	-- upvalues: (copy) v_u_2
	local v18 = v_u_2[p17]
	if not v18 or p16.muted then
		return false
	end
	local v19 = os.clock()
	if v19 - (p16.last[p17] or -1) < (p17 == "click" and 0.03 or 0.07) then
		return false
	end
	p16.last[p17] = v19
	for _ = 1, #p16.voices do
		p16.index = p16.index % #p16.voices + 1
		local v20 = p16.voices[p16.index]
		if not v20.IsReady then
			continue
		end
		v20:Stop()
		v20.PlaybackRegion = NumberRange.new(v18[1], v18[1] + v18[2])
		v20.TimePosition = v18[1]
		v20.Volume = p17 == "click" and 0.2 or 0.35
		v20:Play()
		return true
	end
	return false
end
function v_u_3.Ready(p21) -- name: Ready
	for _, v22 in ipairs(p21.voices) do
		if not v22.IsReady then
			continue
		end
		return true
	end
	return false
end
function v_u_3.Destroy(p23) -- name: Destroy
	-- upvalues: (ref) v_u_4
	if p23.connection then
		p23.connection:Disconnect()
	end
	if p23.root then
		p23.root:Destroy()
	end
	if v_u_4 == p23 then
		v_u_4 = nil
	end
end
function v_u_3.Ui(p24) -- name: Ui
	-- upvalues: (ref) v_u_4
	if v_u_4 then
		v_u_4:Play(p24 or "click")
	end
end
return v_u_3
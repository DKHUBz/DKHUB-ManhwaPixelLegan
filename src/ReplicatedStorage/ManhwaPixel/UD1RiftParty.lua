-- Path : ReplicatedStorage.ManhwaPixel.UD1RiftParty
local v_u_1 = require(script.Parent.CombatView)
local v_u_2 = require(script.Parent.GameAudio)
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = require(script.Parent.GameData)
local v_u_5 = game:GetService("ContentProvider")
local v_u_6 = {}
local v_u_7 = {
	[2] = "UD1TideV08",
	[3] = "UD1GreedAtlas",
	[4] = "UD1SolarAtlas",
	[5] = "UD1JadeAtlas"
}
function v_u_3.warm(p8) -- name: warm
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_7, (copy) v_u_5
	local v_u_9 = {}
	for _, v10 in ipairs(p8.teams[p8.teamSlot] or {}) do
		local v11 = v_u_4.Heroes[v10]
		local v12 = p8.heroes[v10]
		if not (v11 and v12) then
			continue
		end
		if v11.ud1Kit then
			local v13 = v11.ud1Passive
			if v13 == 2 then
				local v14 = require(script.Parent.UD1TideAtlas)
				local v15 = v12.awake and v14.TideAwake or v14.TideBase
				if type(v15) == "string" and (v15 ~= "" and not v_u_6[v15]) then
					local v16 = Instance.new("ImageLabel")
					v16.ResampleMode = Enum.ResamplerMode.Pixelated
					v16.Image = v15
					v_u_9[#v_u_9 + 1] = v16
					v_u_6[v15] = true
				end
				if v12.awake then
					local v17 = v14.TideAura
					if type(v17) == "string" and (v17 ~= "" and not v_u_6[v17]) then
						local v18 = Instance.new("ImageLabel")
						v18.ResampleMode = Enum.ResamplerMode.Pixelated
						v18.Image = v17
						v_u_9[#v_u_9 + 1] = v18
						v_u_6[v17] = true
					end
				end
			end
			local v19 = v_u_7[v13] or (v13 >= 11 and "UD1V01_" or "UD1Mythic") .. v13
			local v20 = script.Parent:FindFirstChild(v19)
			if not v20 then
				continue
			end
			for _, v21 in ipairs(require(v20).Sheets) do
				if type(v21) ~= "string" or v21 == "" then
					continue
				end
				if v_u_6[v21] then
					continue
				end
				local v22 = Instance.new("ImageLabel")
				v22.ResampleMode = Enum.ResamplerMode.Pixelated
				v22.Image = v21
				v_u_9[#v_u_9 + 1] = v22
				v_u_6[v21] = true
			end
		else
			local v23 = v_u_4.Assets
			local v24
			if v12.awake then
				v24 = v11.awakeArt or "Awakened"
			else
				v24 = v11.art
			end
			local v25 = v23[v24]
			if type(v25) ~= "string" or v25 == "" then
				continue
			end
			if v_u_6[v25] then
				continue
			end
			local v26 = Instance.new("ImageLabel")
			v26.ResampleMode = Enum.ResamplerMode.Pixelated
			v26.Image = v25
			v_u_9[#v_u_9 + 1] = v26
			v_u_6[v25] = true
		end
	end
	if #v_u_9 > 0 then
		task.defer(function()
			-- upvalues: (ref) v_u_5, (copy) v_u_9, (ref) v_u_6
			local v27 = v_u_5.PreloadAsync
			local v28 = v_u_5
			local v29 = v_u_9
			pcall(v27, v28, v29)
			for _, v30 in ipairs(v_u_9) do
				v_u_6[v30.Image] = nil
				v30:Destroy()
			end
		end)
	end
end
function v_u_3.essentials(p31) -- name: essentials
	-- upvalues: (copy) v_u_4, (copy) v_u_7
	local v32 = {}
	for _, v33 in ipairs(p31.teams[p31.teamSlot] or {}) do
		local v34 = v_u_4.Heroes[v33]
		local v35 = p31.heroes[v33]
		if not (v34 and v35) then
			continue
		end
		local v36
		if v34.ud1Kit then
			local v37 = v34.ud1Passive
			v36 = script.Parent:FindFirstChild(v_u_7[v37] or (v37 >= 11 and "UD1V01_" or "UD1Mythic") .. v37)
			if v36 then
				v36 = require(v36).Sheets[1]
			end
		else
			local v38 = v_u_4.Assets
			local v39
			if v35.awake then
				v39 = v34.awakeArt or "Awakened"
			else
				v39 = v34.art
			end
			v36 = v38[v39]
		end
		if not v36 then
			continue
		end
		v32[#v32 + 1] = v36
	end
	return v32
end
local v_u_40 = {
	{ "ud1Mythic", require(script.Parent.UD1Mythic) },
	{ "ud1Soul", require(script.Parent.UD1Soul) },
	{ "greedA", require(script.Parent.UD1Greed) },
	{ "tideV05", require(script.Parent.UD1Tide) },
	{ "teamPixels", require(script.Parent.UD1ComboPixels) }
}
function v_u_3.ready(p41) -- name: ready
	-- upvalues: (copy) v_u_40
	local v42 = p41.v
	local v43 = false
	for _, v44 in pairs(v42.views) do
		local v45 = v44.data
		if v45.side ~= 1 or (v45.hp <= 0 or v45.summoned) or (v44.image:FindFirstChild("UD1Preview") or v44.image).IsLoaded then
			continue
		end
		if not (v44.idleCel and v44.idleCel.IsLoaded) then
			return false, "body"
		end
		v43 = true
	end
	if p41.m.spirit and (p41.m.spirit.im and not p41.m.spirit.im.IsLoaded) then
		return false, "body"
	end
	if v43 then
		return false, "actions"
	end
	for _, v46 in ipairs(v_u_40) do
		if not v42[v46[1]] or v46[2].Loaded(v42) then
			continue
		end
		return false, v46[1]
	end
	return true
end
local function v_u_47() -- name: noop end
local function v_u_55(p48, p49) -- name: pos
	local v50 = p48.rift
	if p49.side == 2 then
		local v51 = v50.actors[p49.source]
		if not v51 then
			return (551 + ((p49.slot or 1) - 1) * 191) / 0.6, 328
		end
		local v52 = (v51.px or v51.x) + 0.34 * v51.size
		local v53 = (v51.py or v51.y) + 0.64 * v51.size
		return v52 / 0.6, v53 / 0.6 + 65
	else
		local v54 = v50.allies[p49.slot]
		if v54 and not p49.summoned then
			return (v54.x + 52) / 0.6, (v54.y + 104) / 0.6
		else
			return (275 + (p49.slot or 5) % 3 * 34) / 0.6, 249
		end
	end
end
local function v_u_60(p56) -- name: receiver
	-- upvalues: (copy) v_u_1, (copy) v_u_47
	local v57 = p56.c
	local v58 = v_u_1.new(v57)
	local v59 = v58.focusShade
	v59.Position = UDim2.fromScale(0, 0)
	v59.Size = UDim2.fromScale(1, 1)
	v59.ZIndex = p56.m.field.ZIndex - 1
	v59.Parent = p56.m.field.Parent
	v58.text.Visible = true
	v58.AbilityName = v_u_47
	v58.Word = v_u_47
	p56.v = v58
end
function v_u_3.new(p_u_61) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_55, (copy) v_u_47, (copy) v_u_3, (copy) v_u_60
	local v_u_62 = Instance.new("Frame")
	v_u_62.Name = "RiftParty"
	v_u_62.BackgroundTransparency = 1
	v_u_62.Interactable = false
	v_u_62.Size = UDim2.fromOffset(1720, 420)
	v_u_62.ZIndex = p_u_61.field.ZIndex + 4
	local v63 = Instance.new("UIScale")
	v63.Scale = 0.6
	v63.Parent = v_u_62
	v_u_62.DescendantAdded:Connect(function(p_u_64)
		-- upvalues: (copy) v_u_62, (copy) p_u_61
		if p_u_64:IsA("Frame") and (p_u_64.Name == "UltimateShade" or p_u_64.Name:match("Light$")) then
			if p_u_64.Name == "UltimateShade" or p_u_64.Size.X.Scale >= 1 and p_u_64.Size.Y.Scale >= 1 then
				p_u_64.Position = UDim2.fromScale(-1, -2)
				p_u_64.Size = UDim2.fromScale(3, 5)
				if p_u_64.Name ~= "UltimateShade" then
					task.defer(function()
						-- upvalues: (copy) p_u_64, (ref) v_u_62, (ref) p_u_61
						if p_u_64.Parent and (p_u_64:IsDescendantOf(v_u_62) and p_u_61.field.Parent) then
							p_u_64.Position = UDim2.fromScale(0, 0)
							p_u_64.Size = UDim2.fromScale(1, 1)
							p_u_64.ZIndex = p_u_61.field.ZIndex - 1
							p_u_64.Parent = p_u_61.field.Parent
						end
					end)
				end
			end
		end
	end)
	v_u_62.Parent = p_u_61.field
	local v65 = v_u_2.new(v_u_62, p_u_61.c.audio)
	local v66 = table.clone(p_u_61.c.p.settings)
	v66.shake = false
	v66.cutin = false
	local v67 = p_u_61.b
	local v68 = {
		["id"] = nil,
		["mode"] = "dungeon",
		["units"] = nil,
		["events"] = nil,
		["time"] = nil,
		["speed"] = 1,
		["seq"] = nil,
		["id"] = v67.id,
		["units"] = {},
		["events"] = {},
		["time"] = v67.time,
		["seq"] = v67.seq
	}
	local v69 = {
		["rift"] = nil,
		["field"] = nil,
		["gui"] = nil,
		["canvas"] = nil,
		["audio"] = nil,
		["p"] = nil,
		["b"] = nil,
		["designWidth"] = 1720,
		["designHeight"] = 540,
		["minContactY"] = 170,
		["hudZoom"] = 1,
		["Position"] = nil,
		["cutin"] = nil,
		["toast"] = nil,
		["ClearCutins"] = nil,
		["UpdateCutins"] = nil,
		["ShowCutin"] = nil,
		["rift"] = p_u_61,
		["field"] = v_u_62,
		["gui"] = v_u_62,
		["canvas"] = v_u_62,
		["audio"] = v65,
		["p"] = {
			["settings"] = v66,
			["winter26"] = p_u_61.c.p.winter26,
			["userId"] = p_u_61.c.p.userId
		},
		["b"] = v68,
		["Position"] = v_u_55,
		["cutin"] = {
			["Visible"] = false
		},
		["toast"] = {},
		["ClearCutins"] = v_u_47,
		["UpdateCutins"] = v_u_47,
		["ShowCutin"] = v_u_47
	}
	local v70 = {
		["m"] = p_u_61,
		["c"] = v69,
		["packet"] = v68,
		["layer"] = v_u_62,
		["buffer"] = {},
		["last"] = v67.seq
	}
	local v71 = v_u_3
	local v_u_72 = setmetatable(v70, v71)
	v_u_60(v_u_72)
	v_u_72.prior = rawget(v67, "Event")
	local v_u_73 = v67.Event
	function v_u_72.sink(p74, ...)
		-- upvalues: (copy) v_u_73, (copy) v_u_72
		v_u_73(p74, ...)
		local v75 = p74.events[#p74.events]
		if v75 and v75.seq > v_u_72.last then
			v_u_72.last = v75.seq
			v_u_72.buffer[#v_u_72.buffer + 1] = v75
		end
	end
	v67.Event = v_u_72.sink
	return v_u_72
end
local function v_u_77(p76) -- name: actor
	return {
		["id"] = p76.id,
		["source"] = p76,
		["key"] = p76.key,
		["look"] = p76.look,
		["side"] = p76.side,
		["slot"] = p76.slot,
		["awake"] = p76.awake,
		["teamUp"] = p76.teamUp,
		["role"] = p76.role,
		["boss"] = p76.boss,
		["summoned"] = p76.summoned,
		["gear"] = p76.gear,
		["loadout"] = p76.loadout,
		["art"] = p76.art,
		["row"] = p76.row,
		["element"] = p76.element,
		["element2"] = p76.element2,
		["name"] = p76.name,
		["elite"] = p76.elite,
		["lungeSpecial"] = p76.lungeSpecial,
		["normalKind"] = p76.normalKind,
		["specialDuration"] = p76.specialDuration,
		["duration"] = p76.duration or 0.65,
		["maxHp"] = p76.maxHp,
		["tint"] = p76.tint
	}
end
function v_u_3.draw(p78, p79, p80, p81) -- name: draw
	-- upvalues: (copy) v_u_77, (copy) v_u_55
	local v82 = p78.m
	local v83 = p78.c
	local v84 = p78.v
	local v85 = p78.packet
	local v86 = v82.c.p.settings
	local v87 = v83.p.settings
	local v88 = not v84.packet or ((v86.fx ~= v87.fx or v86.sfx ~= v87.sfx) and true or v86.sfxVolume ~= v87.sfxVolume)
	v87.fx = v86.fx
	v87.nums = v86.nums
	v87.flash = v86.flash
	v87.sfx = v86.sfx
	v87.sfxVolume = v86.sfxVolume or 8
	local v89 = v82.b
	if v89.done then
		local v90 = (p78.tail or 0) + p79 * 1.9
		p78.tail = math.min(1.24, v90)
		p81 = v89.time + p78.tail
	end
	local v91 = v85.time
	v85.time = math.max(v91, p81)
	v85.wave = v89.wave
	v85.speed = p80
	v85.seq = v89.seq
	local v92 = v89.paused
	if not v92 then
		if v89.choice then
			v92 = not v89.done or false
		else
			v92 = false
		end
	end
	v85.paused = v92
	v85.done = v89.done
	local v93, v94, v95, v96, v97
	if v88 or (p78.latest ~= v89.time or (p78.hpSeq ~= v89.seq or p78.wave ~= v89.wave)) then
		p78.latest = v89.time
		p78.wave = v89.wave
		local v98 = #v89.units
		for v99, v100 in ipairs(v89.units) do
			local v101 = v85.units[v99]
			if not v101 or v101.source ~= v100 then
				v101 = v_u_77(v100)
				v85.units[v99] = v101
				v88 = true
			end
			v88 = v100.hp > 0 ~= ((v101.hp or 0) > 0) and true or v88
			v101.hp = v100.hp
			v101.energy = v100.energy
			v101.shield = v100.shield
			v101.shieldLeft = v100.shieldLeft
			v101.status = v100.status
			v101.target = v100.target
			v101.pose = v100.pose
			v101.poseAt = v100.poseAt
			v101.attackCount = v100.attackCount
			v101.renewalCount = v100.renewalCount
			v101.copiedKey = v100.copiedKey
		end
		for v102 = #v85.units, v98 + 1, -1 do
			v85.units[v102] = nil
			v88 = true
		end
		local v103
		if v88 or v89.seq ~= p78.hpSeq then
			v103 = v89.time * 5
			p78.lastVitals = math.floor(v103)
			p78.hpSeq = v89.seq
			v84:Receive(v85)
		else
			local v104 = p78.lastVitals
			local v105 = v89.time * 5
			if v104 == math.floor(v105) then
				for v114, v115 in ipairs(v85.units) do
					if v115.side ~= 2 then
						continue
					end
					v93 = v84.views[v115.id]
					v94, v95 = v_u_55(v83, v115)
					v93.x = v94
					v93.y = v95
				end
				for v116, v117 in ipairs(p78.buffer) do
					v96 = v84.unitMap[v117.a]
					if (not v96 or (v96.side ~= 1 or v117.sourceKind == "ud1pet")) and (v117.kind ~= "team_start" and (v117.kind ~= "team_wind" and v117.kind ~= "team_contact")) then
						continue
					end
					if v117.kind == "ud1_skill" and (v96 and v96.key == "ud1_tide") then
						v84.views[v96.id].tideSkillAt = v117.castAt or v117.time
					end
					v84.queue[#v84.queue + 1] = v117
				end
				v97 = p78.buffer
				table.clear(v97)
				v84:Update(p79, p79)
				return
			end
			v103 = v89.time * 5
			p78.lastVitals = math.floor(v103)
			p78.hpSeq = v89.seq
			v84:Receive(v85)
		end
		for v114, v115 in ipairs(v85.units) do
			if v115.side ~= 2 then
				continue
			end
			v93 = v84.views[v115.id]
			v94, v95 = v_u_55(v83, v115)
			v93.x = v94
			v93.y = v95
		end
		for v116, v117 in ipairs(p78.buffer) do
			v96 = v84.unitMap[v117.a]
			if (not v96 or (v96.side ~= 1 or v117.sourceKind == "ud1pet")) and (v117.kind ~= "team_start" and (v117.kind ~= "team_wind" and v117.kind ~= "team_contact")) then
				continue
			end
			if v117.kind == "ud1_skill" and (v96 and v96.key == "ud1_tide") then
				v84.views[v96.id].tideSkillAt = v117.castAt or v117.time
			end
			v84.queue[#v84.queue + 1] = v117
		end
		v97 = p78.buffer
		table.clear(v97)
		v84:Update(p79, p79)
	else
		for v114, v115 in ipairs(v85.units) do
			if v115.side ~= 2 then
				continue
			end
			v93 = v84.views[v115.id]
			v94, v95 = v_u_55(v83, v115)
			v93.x = v94
			v93.y = v95
		end
		for v116, v117 in ipairs(p78.buffer) do
			v96 = v84.unitMap[v117.a]
			if (not v96 or (v96.side ~= 1 or v117.sourceKind == "ud1pet")) and (v117.kind ~= "team_start" and (v117.kind ~= "team_wind" and v117.kind ~= "team_contact")) then
				continue
			end
			if v117.kind == "ud1_skill" and (v96 and v96.key == "ud1_tide") then
				v84.views[v96.id].tideSkillAt = v117.castAt or v117.time
			end
			v84.queue[#v84.queue + 1] = v117
		end
		v97 = p78.buffer
		table.clear(v97)
		v84:Update(p79, p79)
	end
end
function v_u_3.point(p118, p119) -- name: point
	local v120 = p118.v.views[p119.id]
	if v120 and v120.x then
		return (v120.x + (v120.ud1OffsetX or 0)) * 0.6, (v120.y - 65) * 0.6
	end
end
function v_u_3.close(p121) -- name: close
	local v122 = p121.m.b
	if v122.Event == p121.sink then
		v122.Event = p121.prior
	end
	local v123 = {}
	if v122.done and p121.layer.Parent then
		for _, v124 in pairs(p121.v.views) do
			if v124.data.side ~= 1 or (v124.data.hp <= 0 or not v124.frame.Visible) then
				continue
			end
			local v125 = v124.image:FindFirstChild("UD1Preview")
			if not (v125 and (v125.Visible and v125.IsLoaded)) then
				continue
			end
			v123[v124.image] = v125:Clone()
		end
	end
	p121.c.b = nil
	p121.v:Update(0, 0)
	for v126, v127 in pairs(v123) do
		if v126.Parent and not v126:FindFirstChild("UD1Preview") then
			v127.Parent = v126
		else
			v127:Destroy()
		end
	end
	if v122.done and p121.layer.Parent then
		p121.v.effects.Visible = false
		p121.v.focusShade.Visible = false
	end
	p121.c.audio:Destroy()
	if not v122.done then
		p121.layer:Destroy()
	end
end
return v_u_3
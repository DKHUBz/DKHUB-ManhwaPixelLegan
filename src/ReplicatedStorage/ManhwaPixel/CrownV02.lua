-- Path : ReplicatedStorage.ManhwaPixel.CrownV02
local v_u_1 = require(script.Parent.GuildUltimateV02)
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = require(script.Parent.CrownV02Frames)
local v_u_4 = require(script.Parent.CrownV02Audio)
local v_u_5 = require(script.Parent.RushRules).Bosses
local v_u_6 = {
	"rbxassetid://96345264877482",
	"rbxassetid://120185159092185",
	"rbxassetid://89681897628341",
	"rbxassetid://110228046138307",
	"rbxassetid://130399295128804",
	"rbxassetid://109491036105530",
	"rbxassetid://118690701564709",
	"rbxassetid://134564392719940",
	"rbxassetid://109517213238573",
	"rbxassetid://131769323350915",
	"rbxassetid://115760353051297",
	"rbxassetid://110237166566439",
	"rbxassetid://128199946308152",
	"rbxassetid://87467583712438"
}
local v_u_7 = v_u_4.asset
local v_u_8 = math.clamp
local v_u_9 = {
	{
		{ 0.11, 0.72 },
		{ 0.08, 0.24 },
		{ 0.09, 0.82 },
		{ 0.1, 0.69 }
	},
	{
		{ 0.09, 0.73 },
		{ 0.28, 0.19 },
		{ 0.15, 0.87 },
		{ 0.14, 0.78 }
	},
	{
		{ 0.1, 0.46 },
		{ 0.12, 0.24 },
		{ 0.27, 0.65 },
		{ 0.1, 0.44 }
	},
	{
		{ 0.19, 0.67 },
		{ 0.86, 0.1 },
		{ 0.03, 0.52 },
		{ 0.14, 0.72 }
	},
	{
		{ 0.11, 0.51 },
		{ 0.1, 0.24 },
		{ 0.06, 0.35 },
		{ 0.11, 0.5 }
	},
	{
		{ 0.11, 0.35 },
		{ 0.76, 0.12 },
		{ 0.09, 0.72 },
		{ 0.11, 0.45 }
	},
	{
		{ 0.1, 0.57 },
		{ 0.22, 0.43 },
		{ 0.09, 0.41 },
		{ 0.1, 0.57 }
	},
	{
		{ 0.1, 0.38 },
		{ 0.15, 0.2 },
		{ 0.09, 0.32 },
		{ 0.1, 0.38 }
	},
	{
		{ 0.18, 0.63 },
		{ 0.78, 0.1 },
		{ 0.1, 0.83 },
		{ 0.12, 0.66 }
	},
	{
		{ 0.12, 0.57 },
		{ 0.19, 0.58 },
		{ 0.06, 0.53 },
		{ 0.16, 0.58 }
	},
	{
		{ 0.04, 0.93 },
		{ 0.79, 0.08 },
		{ 0.02, 0.52 },
		{ 0.12, 0.76 }
	},
	{
		{ 0.04, 0.62 },
		{ 0.77, 0.2 },
		{ 0.12, 0.84 },
		{ 0.21, 0.94 }
	},
	{
		{ 0.52, 0.58 },
		{ 0.53, 0.53 },
		{ 0.13, 0.49 },
		{ 0.55, 0.62 }
	},
	{
		{ 0.45, 0.56 },
		{ 0.45, 0.56 },
		{ 0.45, 0.56 },
		{ 0.45, 0.56 },
		{ 0.5, 0.5 },
		{ 0.85, 0.12 },
		{ 0.07, 0.45 },
		{ 0.45, 0.5 },
		{ 0.49, 0.58 },
		{ 0.49, 0.24 },
		{ 0.21, 0.84 },
		{ 0.49, 0.58 }
	}
}
local function v_u_13(p10, p11) -- name: tile
	local v12 = Instance.new("ImageLabel")
	v12.Name = "CrownV02"
	v12.BackgroundTransparency = 1
	v12.Visible = false
	v12.ZIndex = p11
	v12.ResampleMode = Enum.ResamplerMode.Pixelated
	v12.ScaleType = Enum.ScaleType.Stretch
	v12.Parent = p10
	return v12
end
function v_u_2.new(p14, p15, p16, p17, p18) -- name: new
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (copy) v_u_1, (copy) v_u_13, (copy) v_u_7
	if p16 == 15 then
		return require(script.Parent.GuildVarkuunFX).new(p14, p15, p17, p18, v_u_2)
	end
	local v19 = v_u_2
	local v20 = setmetatable({
		["c"] = nil,
		["row"] = nil,
		["id"] = nil,
		["field"] = nil,
		["z"] = nil,
		["images"] = nil,
		["pool"] = nil,
		["actors"] = nil,
		["sounds"] = nil,
		["pins"] = nil,
		["stats"] = nil,
		["count"] = 0,
		["speed"] = 1,
		["c"] = p14,
		["row"] = p16,
		["id"] = p18,
		["field"] = p15,
		["z"] = p17,
		["images"] = {},
		["pool"] = {},
		["actors"] = {},
		["sounds"] = {},
		["pins"] = {},
		["stats"] = {}
	}, v19)
	local v_u_21 = {}
	for _, v22 in pairs(v_u_3[p16]) do
		for _, v23 in ipairs(v22) do
			local v24 = v23[1]
			if v20.pool[v24] then
				continue
			end
			v20.pool[v24] = {
				["used"] = 0
			}
			local v25 = Instance.new("ImageLabel")
			v25.Name = "CrownV02"
			v25.BackgroundTransparency = 1
			v25.Visible = false
			v25.ZIndex = p17
			v25.ResampleMode = Enum.ResamplerMode.Pixelated
			v25.ScaleType = Enum.ScaleType.Stretch
			v25.Parent = p15
			v25.Image = v_u_6[v24]
			v25.Size = UDim2.fromOffset(2, 2)
			v25.Visible = true
			v25.ImageTransparency = 0.995
			v25.Name = "CrownPin"
			local v26 = v20.pins
			table.insert(v26, v25)
			table.insert(v_u_21, v25)
		end
	end
	v_u_1.warm(v20, v_u_21, v_u_13)
	local v27 = p14.audio
	if v27 and v27.master then
		for v28, v29 in ipairs({
			"CrownDrawV02",
			"CrownImpactV02",
			"CrownWarningV02",
			"CrownFieldV02"
		}) do
			local v30 = Instance.new("AudioPlayer")
			v30.Name = v29
			v30.Asset = v28 == 3 and (p16 <= 3 and v_u_1.audio or v_u_1.riftAudio) or v_u_7
			v30.Volume = 0
			v30.Parent = v27.root
			local v31 = Instance.new("Wire")
			v31.SourceInstance = v30
			v31.TargetInstance = v27.master
			v31.Parent = v30
			v20.sounds[v28] = v30
			table.insert(v_u_21, v30)
		end
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_21
		local function v32()
			-- upvalues: (ref) v_u_21
			game:GetService("ContentProvider"):PreloadAsync(v_u_21)
		end
		pcall(v32)
	end)
	return v20
end
local function v_u_35(p33) -- name: encounter
	-- upvalues: (copy) v_u_5
	if p33.mode == "rush" or (p33.mode == "guild" or p33.mode == "infinite") then
		for _, v34 in ipairs(p33.units) do
			if v34.side ~= 2 or not v34.boss then
				continue
			end
			if p33.mode == "guild" and (v34.art == "Enemies" and v34.row == 147) then
				return 15, v34
			end
			if p33.mode == "guild" and (v34.art == "Enemies" and (v34.row >= 41 and v34.row <= 43)) then
				return v34.row - 40, v34
			end
			if p33.mode == "rush" and (v34.rushBoss and v_u_5[v34.rushBoss]) then
				return 3 + v34.rushBoss, v34
			end
			if p33.mode ~= "infinite" or v34.art ~= "IronEclipse" then
				continue
			end
			return 14, v34
		end
	end
end
function v_u_2.bind(p36, p37) -- name: bind
	-- upvalues: (copy) v_u_35, (copy) v_u_2
	local v38, v39 = v_u_35(p37)
	local v40 = p36.crownFX
	if v40 and (v40.battleId ~= p37.id or (v38 ~= v40.row or v39.id ~= v40.id)) then
		v40:close()
		p36.crownFX = nil
	end
	if v38 and not (p36.crownFX or p36.c.rift) then
		local v41 = v_u_2.new(p36.c, p36.effects, v38, 156, v39.id)
		v41.battleId = p37.id
		v41.speed = p37.speed or 1
		p36.crownFX = v41
	end
end
function v_u_2.ready(p42, p43) -- name: ready
	if p43 or p43 == nil and p42.charge then
		local v44 = p42.sounds[3]
		if v44 then
			v44 = p42.sounds[3].IsReady
		end
		return v44
	else
		local v45 = p42.sounds[1] and p42.sounds[1].IsReady
		if v45 then
			v45 = p42.sounds[2].IsReady
		end
		return v45
	end
end
function v_u_2.stop(p46, p47) -- name: stop
	local v48 = p46.sounds[p47]
	if v48 then
		v48:Stop()
		v48:SetAttribute("Resume", nil)
	end
end
function v_u_2.close(p49) -- name: close
	-- upvalues: (copy) v_u_1
	v_u_1.clear(p49, true)
	if p49.silhouettes then
		for _, v50 in pairs(p49.silhouettes) do
			v50:Destroy()
		end
	end
	for v51, v52 in ipairs(p49.sounds) do
		p49:stop(v51)
		v52:Destroy()
	end
	for _, v53 in pairs(p49.pool) do
		for _, v54 in ipairs(v53) do
			v54:Destroy()
		end
	end
	for _, v55 in ipairs(p49.pins) do
		v55:Destroy()
	end
	local v56 = p49.sounds
	table.clear(v56)
	local v57 = p49.actors
	table.clear(v57)
end
function v_u_2.loaded(p58, p59) -- name: loaded
	for _, v60 in ipairs(p58.pins) do
		if v60.IsLoaded or v60.Name == "GuildUltPin" and not (p59 or p58.charge) then
			continue
		end
		return false
	end
	return true
end
function v_u_2.volume(p61) -- name: volume
	local v62 = p61.c.audio
	local v63 = p61.c.p.settings
	if not v62 or (v62.muted or v63.sfx == false) then
		return 0
	end
	local v64 = (v63.sfxVolume or v62.volume or 8) * 0.1
	return math.clamp(v64, 0, 1)
end
function v_u_2.sound(p65, p66, p67, p68) -- name: sound
	-- upvalues: (copy) v_u_4, (copy) v_u_8
	local v69 = p65.sounds[p66]
	local v70 = v_u_4[p65.row][p67]
	local v71 = p67 == "u" and { (p65.row - (p65.row <= 3 and 1 or 4)) * 6.4 + 0.4, 5.98 } or v70
	if v69 and (v69.IsReady and (v71 and p65:volume() ~= 0)) then
		p65:stop(p66)
		local v72 = v71[2]
		local v73 = math.max(0, p68)
		if v72 - 0.012 > v73 then
			local v74 = ({
				0.61,
				0.75,
				0.77,
				0.58
			})[p66]
			v69.PlaybackRegion = NumberRange.new(v71[1], v71[1] + v72)
			v69.TimePosition = v71[1] + v73
			v69.PlaybackSpeed = v_u_8(p65.speed, 1, 3)
			v69:SetAttribute("Gain", v74)
			v69.Volume = p65:volume() * v74
			v69:Play()
		end
	else
		return
	end
end
function v_u_2.sync(p75, p76, p77) -- name: sync
	p75.speed = math.max(1, p76 or 1)
	local v78 = p75:volume()
	for v79, v80 in ipairs(p75.sounds) do
		local v81 = v80:GetAttribute("Resume")
		if v78 <= 0 then
			if not (v80.IsPlaying or v81) then
				continue
			end
			p75:stop(v79)
		else
			if p77 or p75.c.audio.paused then
				if v80.IsPlaying then
					v80:SetAttribute("Resume", v80.TimePosition)
					v80:Stop()
				end
			elseif v81 then
				v80.TimePosition = v81
				v80:SetAttribute("Resume", nil)
				v80:Play()
			end
			if not v80.IsPlaying then
				continue
			end
			v80.Volume = v78 * (v80:GetAttribute("Gain") or 0)
			local v82 = p75.speed
			v80.PlaybackSpeed = math.min(v82, 3)
		end
	end
end
function v_u_2.draw(p83, p84, p85, p86, p87, p88, p89, p90, p91) -- name: draw
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_8
	local v92 = v_u_3[p83.row][p84]
	if not (v92 and p86) then
		return
	end
	if #v92 == 0 then
		return
	end
	local v93 = v92[1]
	for v94 = 2, #v92 do
		if p85 < v92[v94][10] then
			break
		end
		v93 = v92[v94]
	end
	if v93 then
		local v95 = p83.pool[v93[1]]
		v95.used = v95.used + 1
		local v96 = v95[v95.used]
		if not v96 then
			local v97 = p83.field
			local v98 = p83.z
			v96 = Instance.new("ImageLabel")
			v96.Name = "CrownV02"
			v96.BackgroundTransparency = 1
			v96.Visible = false
			v96.ZIndex = v98
			v96.ResampleMode = Enum.ResamplerMode.Pixelated
			v96.ScaleType = Enum.ScaleType.Stretch
			v96.Parent = v97
			v96.Image = v_u_6[v93[1]]
			v95[v95.used] = v96
		end
		p83.count = p83.count + 1
		v96.ZIndex = p83.z + ((p84 == 5 or p84 == 13) and 0 or ((p84 == 1 or (p84 == 6 or p84 == 12)) and 1 or 2))
		v96.ImageRectOffset = Vector2.new(v93[2], v93[3])
		v96.ImageRectSize = Vector2.new(v93[4], v93[5])
		local v99 = v93[8] * p88
		local v100 = math.round(v99)
		local v101 = math.max(1, v100)
		local v102 = v93[9] * p89
		local v103 = math.round(v102)
		local v104 = math.max(1, v103)
		local v105 = (v93[6] + v93[8] * 0.5) * p88
		local v106 = (v93[7] + v93[9] * 0.5) * p89
		local v107
		if p91 then
			local v108 = math.cos(p91)
			local v109 = math.sin(p91)
			v107 = v105 * v108 - v106 * v109
			v106 = v105 * v109 + v106 * v108
		else
			v107 = v105
		end
		v96.Rotation = p91 and math.deg(p91) or 0
		local v110 = UDim2.fromOffset
		local v111 = p86 + v107 - v101 * 0.5
		local v112 = math.round(v111)
		local v113 = p87 + v106 - v104 * 0.5
		v96.Position = v110(v112, (math.round(v113)))
		v96.Size = UDim2.fromOffset(v101, v104)
		v96.ImageTransparency = v_u_8(p90 or 0, 0, 1)
		v96.Visible = true
	end
end
function v_u_2.readable(p114, p115) -- name: readable
	if p114.silhouettes then
		for _, v116 in pairs(p114.silhouettes) do
			v116.Visible = false
		end
	end
	if p115 >= 0.01 and p114.view then
		p114.silhouettes = p114.silhouettes or {}
		for v117, v118 in pairs(p114.view.unitMap) do
			local v119 = p114.view.views[v117]
			if v118.side ~= 1 or (v118.summoned or (v118.hp <= 0 or (not v119 or (not v119.frame.Visible or (not v119.image.Visible or (v119.image.ImageTransparency >= 0.98 or (v119.image.Parent ~= v119.frame or not v119.image.IsLoaded))))))) then
				continue
			end
			local v120 = v119.image
			local v121 = v118.slot or v117
			local v122 = p114.silhouettes[v121]
			if not v122 then
				v122 = Instance.new("Frame")
				v122.Name = "CrownReadThrough"
				v122.BackgroundTransparency = 1
				v122.Parent = p114.field
				local v123 = Instance.new("ImageLabel")
				v123.Name = "CrownV02"
				v123.BackgroundTransparency = 1
				v123.Visible = false
				v123.ZIndex = 1
				v123.ResampleMode = Enum.ResamplerMode.Pixelated
				v123.ScaleType = Enum.ScaleType.Stretch
				v123.Parent = v122
				p114.silhouettes[v121] = v122
			end
			local v124 = v122.CrownV02
			v122.Visible = true
			v122.Position = v119.frame.Position
			v122.Size = v119.frame.Size
			v122.AnchorPoint = v119.frame.AnchorPoint
			v122.Rotation = v119.frame.Rotation
			local v125 = p114.z + 3
			local v126 = v119.frame.ZIndex
			v122.ZIndex = v125 + math.clamp(v126, 1, 16)
			v124.Image = v120.Image
			v124.ImageRectSize = v120.ImageRectSize
			v124.ImageRectOffset = v120.ImageRectOffset
			v124.AnchorPoint = v120.AnchorPoint
			v124.Size = v120.Size
			v124.Position = v120.Position
			v124.Rotation = v120.Rotation
			v124.ImageColor3 = v120.ImageColor3
			v124.ScaleType = v120.ScaleType
			v124.ResampleMode = v120.ResampleMode
			v124.ImageTransparency = 1 - p115 * (1 - v120.ImageTransparency)
			v124.Visible = true
		end
	end
end
function v_u_2.cancel(p127) -- name: cancel
	p127.cast = nil
	p127.beast = nil
	p127.charge = nil
	p127:stop(1)
	p127:stop(2)
	p127:stop(3)
	p127:stop(4)
end
local function v_u_154(p128, p129, _, p130, p131, p132) -- name: castPlan
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v133 = {
		["time"] = p130,
		["hits"] = {},
		["target"] = p131
	}
	local v134 = v_u_5[p128 - 3]
	if p129 == "u" then
		local v135 = v133.hits
		local v136 = {
			["time"] = nil,
			["k"] = 4,
			["time"] = p130 + p132
		}
		table.insert(v135, v136)
	elseif v134 then
		if p129 == "s" then
			for v137, v138 in ipairs(v134.steps) do
				local v139 = v138[6] or 1
				for v140 = 1, v139 do
					local v141 = v138[1] + (v140 - 1) * (v138[7] or 0)
					local v142 = v137 == #v134.steps and v140 == v139 and 3 or 7
					local v143 = v133.hits
					local v144 = {
						["time"] = p130 + v141,
						["k"] = v142
					}
					table.insert(v143, v144)
				end
			end
		else
			local v145 = p129 == "b" and 2 or 1
			for _, v146 in ipairs(v134.attacks[v145]) do
				local v147 = v146[1]
				local v148 = v134.sweep and v145 == 2 and 11 or 2
				local v149 = v133.hits
				local v150 = {
					["time"] = p130 + v147,
					["k"] = v148
				}
				table.insert(v149, v150)
			end
		end
	else
		local v151 = p129 == "s" and 3 or 2
		local v152 = v133.hits
		local v153 = {
			["time"] = p130 + p132,
			["k"] = v151
		}
		table.insert(v152, v153)
	end
	v133.kind = p129
	v133.due = v133.hits[1].time
	v133.last = v133.hits[#v133.hits].time
	if p129 == "u" and p128 <= 3 then
		v_u_1.setup(v133, p128)
	end
	return v133
end
function v_u_2.impact(p155, p156, p157, p158, p159, p160) -- name: impact
	local v161 = p156.actor
	if v161 then
		local v162 = v161.lo
		v161.lo = math.min(v162, p157)
		local v163 = v161.hi
		v161.hi = math.max(v163, p157)
		local v164 = v161.top
		v161.top = math.min(v164, p158)
		local v165 = v161.bottom
		v161.bottom = math.max(v165, p158)
	else
		if #p155.actors >= 10 then
			table.remove(p155.actors, 1)
		end
		local v166 = {
			["k"] = p156.k,
			["lo"] = p157,
			["hi"] = p157,
			["top"] = p158,
			["bottom"] = p158,
			["start"] = p160,
			["at"] = p159
		}
		p156.actor = v166
		local v167 = p155.actors
		table.insert(v167, v166)
		p155.stats.hits = (p155.stats.hits or 0) + 1
	end
	p155.stats.contacts = (p155.stats.contacts or 0) + 1
end
function v_u_2.chargeUp(p168, p169, p170, p171) -- name: chargeUp
	-- upvalues: (copy) v_u_154
	if p168.charge then
		local v172 = p168.charge.due - p169 - p170
		if math.abs(v172) < 0.03 then
			return
		end
	end
	p168.charge = v_u_154(p168.row, "u", nil, p169, nil, p170)
	p168:sound(3, "u", p171 - p169)
	p168.stats.u = (p168.stats.u or 0) + 1
end
function v_u_2.event(p173, p174, p175, p176, p177, p178, p179) -- name: event
	-- upvalues: (copy) v_u_154, (copy) v_u_1
	local v180 = p175.time
	if p175.kind == "attack" or p175.kind == "special" then
		if p173.row <= 3 and (p173.charge and (p173.charge.fired and p173.charge.last < v180)) then
			p173.charge = nil
		end
		local v181
		if p175.kind == "attack" then
			local v182 = (p173.attacks or 0) + 1
			local v183 = p176.attackCount or 0
			p173.attacks = math.max(v182, v183)
			v181 = p173.row > 3 and p173.attacks % 2 == 0 and "b" or "a"
		else
			v181 = "s"
		end
		p173.cast = v_u_154(p173.row, v181, p176, v180, p175.t, p179)
		p173:sound(v181 == "s" and 2 or 1, v181, p174.clock - v180)
		p173.stats[v181] = (p173.stats[v181] or 0) + 1
		return
	elseif p175.kind == "beastmode" then
		p173.beast = v180
		p173:sound(4, "r", p174.clock - v180)
		p173.stats.r = (p173.stats.r or 0) + 1
		return
	elseif p175.kind == "nuke_charge" then
		p173:chargeUp(v180, p175.n and (p175.n > 0 and p175.n) or 3.5, p174.clock)
		return
	elseif p175.kind == "nuke_break" then
		if p173.charge then
			local _, _, _, _, _, _, _, v184 = v_u_1.frame(p173, p174, v180)
			p173.guildRecoil = v184
		end
		p173.charge = nil
		p173.breakAt = v180
		p173.recoilAt = v180
		p173:stop(3)
		p173.stats.cancel = (p173.stats.cancel or 0) + 1
	elseif p175.kind == "nuke" then
		local v185 = p173.charge
		if not v185 then
			v185 = v_u_154(p173.row, "u", nil, v180 - 3.5, nil, 3.5)
			p173.charge = v185
			p173:sound(3, "u", 3.5 + p174.clock - v180)
		end
		v185.fired = v180
		v185.hits[1].time = v180
		v185.due = v180
		v185.last = v180
		p173.stats.nuke = (p173.stats.nuke or 0) + 1
		if p173.row <= 3 then
			v_u_1.setup(v185, p173.row)
			return
		end
	elseif p175.kind == "hit" and ((p175.n or 0) + (p175.absorbed or 0) > 0 and (p175.sourceKind ~= "gear" and (p175.sourceKind ~= "status" and p175.sourceKind ~= "decay"))) then
		local v186 = p173.charge
		local v187 = v186 and (v186.fired and (v186.fired == v180 or p173.row <= 3 and (v186.fired <= v180 and v180 <= v186.last + 0.08))) and v186 and v186 or p173.cast
		if not v187 or (v187.kind == "s" and true or v187.kind == "u") ~= (p175.special == true) then
			return
		end
		local v188 = 0.081
		local v189 = nil
		for _, v190 in ipairs(v187.hits) do
			local v191 = v180 - v190.time
			if v191 < -0.015 or (math.abs(v191) >= v188 or v190.actor and v190.actor.at ~= v180) then
				continue
			end
			v188 = math.abs(v191)
			v189 = v190
		end
		if v189 and v187.kind == "u" then
			if not v189.actor then
				v189.actor = {
					["at"] = v180
				}
				p173.stats.hits = (p173.stats.hits or 0) + 1
			end
			p173.stats.contacts = (p173.stats.contacts or 0) + 1
			if p177 and (p178 and (p173.c:Position({
				["side"] = 1,
				["slot"] = 1
			}) + 68 < p177 and #p173.actors < 10)) then
				local v192 = p173.actors
				local v193 = {
					["k"] = 2,
					["lo"] = nil,
					["hi"] = nil,
					["top"] = nil,
					["bottom"] = nil,
					["start"] = nil,
					["at"] = nil,
					["guildContact"] = true,
					["lo"] = p177,
					["hi"] = p177,
					["top"] = p178,
					["bottom"] = p178,
					["start"] = p174.clock,
					["at"] = v180
				}
				table.insert(v192, v193)
				return
			end
		elseif v189 then
			p173:impact(v189, p177, p178, v180, p174.clock)
		end
	end
end
local function v_u_198(p194, p195) -- name: current
	local v196 = p194.charge or p194.cast
	if p194.row > 3 and (p194.charge and (p194.charge.fired and (p194.cast and p194.cast.time >= p194.charge.fired))) then
		v196 = p194.cast
	end
	if v196 and v196.last + 0.55 >= p195 then
		for _, v197 in ipairs(v196.hits) do
			if v197.time < p195 - 0.048 then
				continue
			end
			return v196, v197
		end
		return v196, v196.hits[#v196.hits]
	end
end
function v_u_2.pose(p199, p200, p201, p202, p203, p204, p205) -- name: pose
	-- upvalues: (copy) v_u_1, (copy) v_u_8, (copy) v_u_198
	p201.guardAngle = nil
	p201.guardPhase = nil
	p201.riftScale = nil
	if p202.hp <= 0 then
		return p203, p204, p205
	end
	local v206 = p199.row
	local v207 = p200.clock
	if p199.charge then
		local v208, v209, v210 = v_u_1.pose(p199, p200, p201, p203, p204, p205)
		if v208 then
			return v208, v209, v210
		end
	end
	if p199.guildRecoil then
		local v211 = (v207 - p199.recoilAt) / 0.24
		if v211 >= 1 then
			p199.guildRecoil = nil
		else
			local v212 = p199.guildRecoil
			local v213 = v_u_8(v211, 0, 1)
			p203 = p203 + v212 * (1 - v213 * v213 * (3 - 2 * v213))
		end
	end
	local v214 = (v206 == 3 or v206 == 8) and true or v206 == 13
	local v215, v216, v217, v218, v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230, v231, v232, v233, v234, v235, v236
	if not v214 then
		v239 = v207 * 5
		v238 = (math.sin(v239) + 1) * 1.5
		v240, v241 = v_u_198(p199, v207)
		if v240 then
			v215 = v240.kind == "s" and true or v240.kind == "u"
			v216 = v207 - v241.time
			v217 = v207 - v240.due
			v218 = v207 - v240.last
			v219 = v215 and 0.216 or 0.145
			v220 = v_u_8((v217 + v219) / v219, 0, 1)
			v221 = v220 * v220 * (3 - 2 * v220)
			v222 = v_u_8((v218 - 0.08) / 0.43, 0, 1)
			v223 = v221 * (1 - v222 * v222 * (3 - 2 * v222))
			v224 = v_u_8((v207 - v240.time) / 0.18, 0, 1)
			v225 = v224 * v224 * (3 - 2 * v224) * (1 - v223)
			v226 = v_u_8((v218 - 0.08) / 0.4, 0, 1)
			v227 = v225 * (1 - v226 * v226 * (3 - 2 * v226))
			v228 = v240.target or p202.target
			v229 = p203 - (v228 and p200:Point(v228) or p203 - 460) - 130
			v230 = math.max(0, v229)
			v231 = ({
				230,
				230,
				44,
				197,
				258,
				195,
				48,
				217,
				184,
				220,
				202,
				186,
				56,
				184
			})[v206]
			v232 = math.min(v230, v231)
			if v215 then
				v233 = v240.kind == "u" and 29 or ({
					79,
					125,
					38,
					72,
					111,
					110,
					29,
					112,
					93,
					119,
					121,
					113,
					28,
					98
				})[v206]
				v232 = math.min(v230, v233)
			end
			p203 = p203 + (v227 * 11 - v232 * v223)
			if v216 < -0.24 and v215 then
				v234 = v207 * 6
				v238 = v238 + v227 * (math.sin(v234) * 4 + 5)
			end
			v235 = 3.141592653589793 * v_u_8((v216 + v219) / (0.24 + v219), 0, 1)
			v238 = v238 + math.sin(v235) * (v214 and 18 or (v215 and ((v206 == 2 or (v206 == 6 or (v206 == 10 or v206 == 12))) and 34 or 7) or 13))
			if v206 ~= 14 then
				p201.guardPhase = v216 < -v219 and 1 or (v216 < 0.185 and 2 or (v216 < 0.41 and 3 or 0))
			end
		elseif p199.beast and v207 - p199.beast < 0.69 then
			v236 = 3.141592653589793 * v_u_8((v207 - p199.beast) / 0.69, 0, 1)
			v238 = v238 + math.sin(v236) * 15
			p201.guardPhase = 1
		end
		return p203, p204 - v238, p205 - v238
	end
	local v237 = v207 * 4.4
	local v238 = math.sin(v237) * 4 + 6
	if v238 then
		v240, v241 = v_u_198(p199, v207)
		if v240 then
			v215 = v240.kind == "s" and true or v240.kind == "u"
			v216 = v207 - v241.time
			v217 = v207 - v240.due
			v218 = v207 - v240.last
			v219 = v215 and 0.216 or 0.145
			v220 = v_u_8((v217 + v219) / v219, 0, 1)
			v221 = v220 * v220 * (3 - 2 * v220)
			v222 = v_u_8((v218 - 0.08) / 0.43, 0, 1)
			v223 = v221 * (1 - v222 * v222 * (3 - 2 * v222))
			v224 = v_u_8((v207 - v240.time) / 0.18, 0, 1)
			v225 = v224 * v224 * (3 - 2 * v224) * (1 - v223)
			v226 = v_u_8((v218 - 0.08) / 0.4, 0, 1)
			v227 = v225 * (1 - v226 * v226 * (3 - 2 * v226))
			v228 = v240.target or p202.target
			v229 = p203 - (v228 and p200:Point(v228) or p203 - 460) - 130
			v230 = math.max(0, v229)
			v231 = ({
				230,
				230,
				44,
				197,
				258,
				195,
				48,
				217,
				184,
				220,
				202,
				186,
				56,
				184
			})[v206]
			v232 = math.min(v230, v231)
			if v215 then
				v233 = v240.kind == "u" and 29 or ({
					79,
					125,
					38,
					72,
					111,
					110,
					29,
					112,
					93,
					119,
					121,
					113,
					28,
					98
				})[v206]
				v232 = math.min(v230, v233)
			end
			p203 = p203 + (v227 * 11 - v232 * v223)
			if v216 < -0.24 and v215 then
				v234 = v207 * 6
				v238 = v238 + v227 * (math.sin(v234) * 4 + 5)
			end
			v235 = 3.141592653589793 * v_u_8((v216 + v219) / (0.24 + v219), 0, 1)
			v238 = v238 + math.sin(v235) * (v214 and 18 or (v215 and ((v206 == 2 or (v206 == 6 or (v206 == 10 or v206 == 12))) and 34 or 7) or 13))
			if v206 ~= 14 then
				p201.guardPhase = v216 < -v219 and 1 or (v216 < 0.185 and 2 or (v216 < 0.41 and 3 or 0))
			end
		elseif p199.beast and v207 - p199.beast < 0.69 then
			v236 = 3.141592653589793 * v_u_8((v207 - p199.beast) / 0.69, 0, 1)
			v238 = v238 + math.sin(v236) * 15
			p201.guardPhase = 1
		end
		return p203, p204 - v238, p205 - v238
	end
	local v239 = v207 * 5
	v238 = (math.sin(v239) + 1) * 1.5
	local v240, v241 = v_u_198(p199, v207)
	if v240 then
		v215 = v240.kind == "s" and true or v240.kind == "u"
		v216 = v207 - v241.time
		v217 = v207 - v240.due
		v218 = v207 - v240.last
		v219 = v215 and 0.216 or 0.145
		v220 = v_u_8((v217 + v219) / v219, 0, 1)
		v221 = v220 * v220 * (3 - 2 * v220)
		v222 = v_u_8((v218 - 0.08) / 0.43, 0, 1)
		v223 = v221 * (1 - v222 * v222 * (3 - 2 * v222))
		v224 = v_u_8((v207 - v240.time) / 0.18, 0, 1)
		v225 = v224 * v224 * (3 - 2 * v224) * (1 - v223)
		v226 = v_u_8((v218 - 0.08) / 0.4, 0, 1)
		v227 = v225 * (1 - v226 * v226 * (3 - 2 * v226))
		v228 = v240.target or p202.target
		v229 = p203 - (v228 and p200:Point(v228) or p203 - 460) - 130
		v230 = math.max(0, v229)
		v231 = ({
			230,
			230,
			44,
			197,
			258,
			195,
			48,
			217,
			184,
			220,
			202,
			186,
			56,
			184
		})[v206]
		v232 = math.min(v230, v231)
		if v215 then
			v233 = v240.kind == "u" and 29 or ({
				79,
				125,
				38,
				72,
				111,
				110,
				29,
				112,
				93,
				119,
				121,
				113,
				28,
				98
			})[v206]
			v232 = math.min(v230, v233)
		end
		p203 = p203 + (v227 * 11 - v232 * v223)
		if v216 < -0.24 and v215 then
			v234 = v207 * 6
			v238 = v238 + v227 * (math.sin(v234) * 4 + 5)
		end
		v235 = 3.141592653589793 * v_u_8((v216 + v219) / (0.24 + v219), 0, 1)
		v238 = v238 + math.sin(v235) * (v214 and 18 or (v215 and ((v206 == 2 or (v206 == 6 or (v206 == 10 or v206 == 12))) and 34 or 7) or 13))
		if v206 ~= 14 then
			p201.guardPhase = v216 < -v219 and 1 or (v216 < 0.185 and 2 or (v216 < 0.41 and 3 or 0))
		end
	elseif p199.beast and v207 - p199.beast < 0.69 then
		v236 = 3.141592653589793 * v_u_8((v207 - p199.beast) / 0.69, 0, 1)
		v238 = v238 + math.sin(v236) * 15
		p201.guardPhase = 1
	end
	return p203, p204 - v238, p205 - v238
end
function v_u_2.windup(p242, p243, p244) -- name: windup
	-- upvalues: (copy) v_u_198, (copy) v_u_8
	local v245, v246 = v_u_198(p242, p244)
	if v245 and v246.time >= p244 then
		local v247 = v246.time - p244
		local v248 = p244 - v245.time
		local v249 = v246.time - v245.time
		local v250 = v_u_8(v248 / math.max(0.01, v249), 0, 1)
		local v251 = v245.kind == "u"
		local v252 = v245.kind == "s" and true or v251
		local v253 = p242.row
		local v254 = v246.k
		local v255
		if v254 == 3 or (v254 == 4 or v254 == 11) then
			v255 = true
		elseif v254 == 7 then
			v255 = v253 ~= 7
		else
			v255 = false
		end
		local v256 = p242.ox
		local v257 = p242.oy
		if v251 and p242.row ~= 14 then
			local v258 = v_u_8(v250 * 3.5, 0, 1)
			local v259 = v258 * v258 * (3 - 2 * v258)
			local v260 = p242.cx - 125
			local v261 = v256 - 25
			v256 = v256 + (math.min(v260, v261) - v256) * v259
			local v262 = p242.cy - 33
			local v263 = 3 * p244
			v257 = v257 + (v262 + math.sin(v263) * 12 - v257) * v259
		end
		p242:draw(v251 and 6 or (v252 and 10 or 1), v250, v256, v257, 1.63, 1.63, 0.05)
		local v264 = (-1 / 0)
		local v265 = (1 / 0)
		local v266 = (-1 / 0)
		local v267 = (1 / 0)
		for v268, v269 in pairs(p243.unitMap) do
			if v269.side ~= 1 or (v269.hp <= 0 or (v269.summoned or not v255 and v268 ~= v245.target)) then
				continue
			end
			local v270, v271 = p243:Point(v268)
			if v252 then
				p242:draw(13, v250 * 2 % 1, v270, v271 + 65, 1.85, 1.8, 0.13)
			end
			v265 = math.min(v265, v270)
			v266 = math.max(v266, v270)
			v267 = math.min(v267, v271)
			v264 = math.max(v264, v271)
		end
		if v265 ~= (1 / 0) then
			local v272 = (v265 + v266) * 0.5
			local v273 = (v267 + v264) * 0.5
			local v274 = v_u_8((v266 - v265 + 118) / 201, 1.45, 3.25)
			local v275 = v_u_8((v264 - v267 + 122) / 97, 1.49, 2.03)
			if v251 then
				p242:draw(9, v250, v272, v273, v274 * 0.77, v275, 0.04)
			elseif v252 then
				local v276 = p242.row <= 3 and 0.46 or (p242.row == 7 and not v255 and 0.255 or 0.418)
				if v247 <= v276 then
					p242:draw(v246.k == 7 and 14 or 8, v_u_8(1 - v247 / v276, 0, 1), v272, v273, v255 and v274 and v274 or 1.53, v275, 0.04)
				end
			end
			if v247 < 0.19 and (p242.row ~= 7 or (not v252 or v255)) then
				local v277 = v272 - v256
				local v278 = v273 - v257
				local v279 = v277 * v277 + v278 * v278
				local v280 = math.sqrt(v279)
				if v280 > 31 then
					local v281 = v_u_8(1 - v247 / 0.19, 0, 1)
					local v282 = v280 / 200
					local v283 = -v278
					local v284 = -v277
					p242:draw(12, v281, v256, v257, v282, v252 and 2.02 or 1.47, 0.03, (math.atan2(v283, v284)))
				end
			end
		end
	else
		return
	end
end
function v_u_2.update(p285, p286, p287, p288) -- name: update
	-- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_13, (copy) v_u_3, (copy) v_u_8
	p285.view = p286
	p285:sync(p287.speed, p287.paused)
	local v289 = p286.views[p285.id]
	local v290 = p286.unitMap[p285.id]
	local v291 = p286.clock
	local v292 = p285.row
	if v290 then
		if v290.hp > 0 then
			v290 = not p287.done
		else
			v290 = false
		end
	end
	if v290 then
		if not p285.charge and (p287.bossNuke and (p287.bossNuke.id == p285.id and (p287.bossNuke.untilAt and (p287.bossNuke.untilAt - 3.5 <= v291 and (v291 < p287.bossNuke.untilAt and not p285.breakAt))))) then
			p285:chargeUp(p287.bossNuke.untilAt - 3.5, 3.5, v291)
		end
	elseif p285.cast or (p285.charge or p285.beast) then
		p285:cancel()
	end
	if not p287.bossNuke then
		p285.breakAt = nil
	end
	if p285.charge and p285.charge.due + 2.13 < v291 then
		p285.charge = nil
	end
	if p285.beast and v291 - p285.beast > 0.83 then
		p285.beast = nil
	end
	if p285.cast and p285.cast.last + 0.6 < v291 then
		p285.cast = nil
	end
	p285.count = 0
	if p288 then
		p288 = p285:loaded()
	end
	for _, v293 in pairs(p285.pool) do
		v293.used = 0
	end
	if p288 and (v289 and (v289.x and v290)) then
		local v294 = v289.sprite
		local v295
		if v294 then
			v295 = v294.meta
		else
			v295 = v294
		end
		local v296 = v289.x
		local v297 = v289.y - (v289.bodyHeight or 165) * 0.52
		p285.cx = v296
		p285.cy = v297
		local v298 = p285.cx - 62
		local v299 = p285.cy
		p285.ox = v298
		p285.oy = v299
		local v300
		if v295 then
			v300 = v_u_9[v292][v292 == 14 and v294.index or (v289.contactPose or 0) + 1]
		else
			v300 = v295
		end
		if v300 then
			p285.ox = v289.x + ((v294.flip and 1 - v300[1] or v300[1]) * v295.w - (v294.flip and v295.w - v295.px or v295.px)) * v294.factor
			p285.oy = v289.y + (v300[2] * v295.h - v295.py) * v294.factor
		end
		if p285.beast then
			p285:draw(5, v291 - p285.beast, p285.cx, p285.cy, 1.77, 1.77, 0.05)
		end
		if not p285.charge or v292 > 3 and (p285.charge.fired and (p285.cast and p285.cast.time >= p285.charge.fired)) then
			p285:windup(p286, v291)
		end
	end
	local v301 = v_u_1.draw(p285, p286, p288 and v290, v_u_13)
	for v302 = #p285.actors, 1, -1 do
		local v303 = p285.actors[v302]
		local v304 = v_u_3[v292][v303.k]
		local v305 = v291 - v303.start
		local v306 = math.max(0, v305)
		local v307 = v304[#v304][10] + 0.071
		if v307 <= v306 then
			table.remove(p285.actors, v302)
		else
			if not p288 then
				continue
			end
			local v308 = v303.k
			local v309
			if v308 == 3 or (v308 == 4 or v308 == 11) then
				v309 = true
			elseif v308 == 7 then
				v309 = v292 ~= 7
			else
				v309 = false
			end
			local v310, v311
			if v303.guildContact then
				v310 = 1.09
				v311 = 1.07
			else
				v310 = 1.84
				v311 = 1.78
			end
			if v309 then
				local v312 = v303.lo
				local v313 = v303.hi
				local v314 = v303.top
				local v315 = v303.bottom
				v310 = v_u_8((v313 - v312 + 118) / 201, 1.45, 3.25)
				v311 = v_u_8((v315 - v314 + 122) / 97, 1.49, 2.03)
				local v316 = 0.52 * v_u_8((v306 - 0.085) * 9, 0, 1) * v_u_8((v307 - v306) * 5, 0, 1)
				v301 = math.max(v301, v316)
			end
			p285:draw(v303.k, v306, (v303.lo + v303.hi) * 0.5, (v303.top + v303.bottom) * 0.5, v310, v311, 0.026 + 0.955 * v_u_8((v306 - v307 + 0.11) / 0.11, 0, 1))
		end
	end
	p285:readable(v301)
	for _, v317 in pairs(p285.pool) do
		for v318 = v317.used + 1, #v317 do
			v317[v318].Visible = false
		end
	end
end
return v_u_2
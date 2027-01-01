-- Path : ReplicatedStorage.ManhwaPixel.AscentFX
local v_u_1 = {}
local v_u_2 = require(script.Parent.AscentFrames)
local v_u_3 = require(script.Parent.SpriteCrops)
local v_u_4 = require(script.Parent.GameData)
local v_u_5 = require(script.Parent.TeamUps)
game:GetService("ContentProvider")
game:GetService("RunService"):IsClient()
local v_u_6 = require(script.Parent.SheetQueue)
local v_u_7 = {
	["strategist"] = 1,
	["bulwark"] = 5
}
local v_u_8 = {
	["strategist"] = 1,
	["bulwark"] = 2,
	["waveborn"] = 3
}
local function v_u_13(p9) -- name: freeArt
	p9.visual = nil
	p9.active = nil
	for _, v10 in pairs(p9.sheets) do
		for _, v11 in ipairs(v10) do
			v11:Destroy()
		end
	end
	local v12 = p9.sheets
	table.clear(v12)
end
function v_u_1.Clear(p14) -- name: Clear
	-- upvalues: (copy) v_u_13
	if p14.ascent then
		for _, v15 in pairs(p14.ascent) do
			if v15.active then
				local v16 = v15.active
				v16.ImageTransparency = 0.999
				v16.Size = UDim2.fromOffset(1, 1)
				v16.Position = UDim2.fromOffset(0, 0)
				v15.active = nil
			end
			if v15.playing then
				v15.voice:Stop()
				v15.playing = nil
			end
			v15.at = nil
			v15.visual = nil
			v_u_13(v15)
			if not v15.voice then
				continue
			end
			v15.voice:Destroy()
			v15.voice = nil
		end
	end
	p14.ascent = nil
	p14.ascentPoses = nil
	p14.ascentCache = nil
end
local function v_u_35(p17, p18, p19, p20, p21) -- name: get
	-- upvalues: (copy) v_u_13, (copy) v_u_2, (copy) v_u_6
	local v22 = p17.c.p.settings
	local v23
	if v22.sfx == false then
		v23 = false
	else
		v23 = (v22.sfxVolume or 8) > 0
	end
	local v24 = p17.ascent
	if not v24 then
		v24 = {}
		p17.ascent = v24
	end
	local v25 = v24[p18]
	if v25 and (v25.row ~= p19 or (v25.side ~= p21 or (v25.who[1] ~= p20[1] or (v25.who[2] ~= p20[2] or v25.who[3] ~= p20[3])))) then
		if v25.active then
			local v26 = v25.active
			v26.ImageTransparency = 0.999
			v26.Size = UDim2.fromOffset(1, 1)
			v26.Position = UDim2.fromOffset(0, 0)
			v25.active = nil
		end
		if v25.playing then
			v25.voice:Stop()
			v25.playing = nil
		end
		v25.at = nil
		v25.visual = nil
		v_u_13(v25)
		if v25.voice then
			v25.voice:Destroy()
			v25.voice = nil
		end
		v24[p18] = nil
		v25 = nil
	end
	if v23 or v22.fx then
		if not v25 then
			v25 = {
				["who"] = p20,
				["row"] = p19,
				["side"] = p21,
				["sheets"] = {},
				["team"] = p19 >= 9
			}
			v24[p18] = v25
		end
		if v22.fx or not next(v25.sheets) then
			if v22.fx and not next(v25.sheets) then
				for v27 = p19, p19 + (v25.team and 0 or 1) do
					local v28 = {}
					v25.sheets[v27] = v28
					for v29 in ipairs(v_u_2[v27].images) do
						local v30 = Instance.new("ImageLabel")
						v30.Name = "Ascent_" .. p21 .. "_" .. v27 .. "_" .. v29
						v30.BackgroundTransparency = 1
						v30.AnchorPoint = Vector2.new(0.5, 0.5)
						v30.ResampleMode = Enum.ResamplerMode.Pixelated
						v30.ImageRectSize = Vector2.new(320, 166)
						v30.ImageRectOffset = Vector2.new(2, 2)
						v30.ZIndex = v25.team and 62 or 61
						v30.ImageTransparency = 0.999
						v30.Size = UDim2.fromOffset(1, 1)
						v30.Position = UDim2.fromOffset(0, 0)
						v30.Parent = p17.effects
						table.insert(v28, v30)
					end
					v_u_6.Pages(v28, v_u_2[v27].images, v27 == p19)
				end
			end
		else
			v_u_13(v25)
		end
		if not v23 and v25.voice then
			v25.voice:Stop()
			v25.voice:Destroy()
			v25.voice = nil
			v25.playing = nil
		end
		local v31 = p17.c.audio
		if v23 and (not v25.voice and (v31 and (v31.root and v31.master))) then
			local v32 = Instance.new("AudioPlayer")
			v32.Name = "AscentCue_" .. p21 .. "_" .. p19
			v32.Volume = 0
			v32.Asset = v_u_2.voice
			v32.Parent = v31.root
			local v33 = Instance.new("Wire")
			v33.SourceInstance = v32
			v33.TargetInstance = v31.master
			v33.Parent = v32
			v25.voice = v32
		end
		return v25
	end
	if v25 then
		if v25.active then
			local v34 = v25.active
			v34.ImageTransparency = 0.999
			v34.Size = UDim2.fromOffset(1, 1)
			v34.Position = UDim2.fromOffset(0, 0)
			v25.active = nil
		end
		if v25.playing then
			v25.voice:Stop()
			v25.playing = nil
		end
		v25.at = nil
		v25.visual = nil
		v_u_13(v25)
		if v25.voice then
			v25.voice:Destroy()
			v25.voice = nil
		end
		v24[p18] = nil
	end
end
local function v_u_44(p36, p37) -- name: team
	-- upvalues: (copy) v_u_8
	local v38 = p36.unitMap[p37[1]]
	local v39 = p36.unitMap[p37[2]]
	local v40 = p36.unitMap[p37[3]]
	local v41 = v38 and v_u_8[v38.key] and not (v38.copiedKey or v38.look or (v38.summoned or v38.arenaNPC))
	if v41 then
		v41 = (v38.hp or 0) > 0
	end
	if v41 then
		local v42 = v39 and v_u_8[v39.key] and not (v39.copiedKey or v39.look or (v39.summoned or v39.arenaNPC))
		if v42 then
			v42 = (v39.hp or 0) > 0
		end
		if v42 then
			local v43 = v40 and v_u_8[v40.key] and not (v40.copiedKey or v40.look or (v40.summoned or v40.arenaNPC))
			if v43 then
				v43 = (v40.hp or 0) > 0
			end
			if v43 then
				if v38.key == "strategist" and (v39.key == "bulwark" and (v40.key == "waveborn" and (v38.side == v39.side and v38.side == v40.side))) then
					return v38.awake and (v39.awake and v40.awake) and 10 or 9
				end
				return
			end
		end
	end
end
function v_u_1.Warm(p45) -- name: Warm
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_35, (copy) v_u_44, (copy) v_u_5, (copy) v_u_13
	local v46 = {}
	local v47 = {}
	for _, v48 in pairs(p45.unitMap) do
		local v49 = v48 and v_u_8[v48.key] and not (v48.copiedKey or v48.look or (v48.summoned or v48.arenaNPC))
		if v49 then
			v49 = (v48.hp or 0) > 0
		end
		local v50
		if v49 and v_u_7[v48.key] then
			v50 = v_u_7[v48.key] + (v48.awake and 2 or 0)
		else
			v50 = nil
		end
		if v50 then
			v46[v48.id] = v_u_35(p45, v48.id, v50, {
				[v_u_8[v48.key]] = v48.id
			}, v48.side)
		end
		if not v48.key or (v48.summoned or v48.arenaNPC) then
			continue
		end
		local v51 = v47[v48.side]
		if not v51 then
			v51 = {
				["keys"] = {},
				["who"] = {}
			}
			v47[v48.side] = v51
		end
		local v52 = v51.keys
		local v53 = v48.key
		table.insert(v52, v53)
		local v54 = v_u_8[v48.key]
		if not v54 then
			continue
		end
		v51.who[v54] = v48.id
	end
	for v55, v56 in pairs(v47) do
		local v57 = v_u_44(p45, v56.who)
		if not v57 then
			continue
		end
		local v58 = v_u_5.Resolve(v56.keys)
		local v59 = "climb/" .. v55
		if not v58.strategist or v58.strategist.id ~= "trio" then
			continue
		end
		v46[v59] = v_u_35(p45, v59, v57, v56.who, v55)
	end
	if p45.ascent then
		for v60, v61 in pairs(p45.ascent) do
			if v46[v60] == v61 or v61.team and (v61.at and v_u_44(p45, v61.who) == v61.row) then
				continue
			end
			if v61.active then
				local v62 = v61.active
				v62.ImageTransparency = 0.999
				v62.Size = UDim2.fromOffset(1, 1)
				v62.Position = UDim2.fromOffset(0, 0)
				v61.active = nil
			end
			if v61.playing then
				v61.voice:Stop()
				v61.playing = nil
			end
			v61.at = nil
			v61.visual = nil
			v_u_13(v61)
			if v61.voice then
				v61.voice:Destroy()
				v61.voice = nil
			end
			p45.ascent[v60] = nil
		end
	end
end
local function v_u_72(p63, p64, p65) -- name: tune
	local v66 = p63.packet
	local v67
	if v66 and v66.paused then
		v67 = 0
	else
		local v68 = v66 and v66.speed or 1
		v67 = math.clamp(v68, 0.5, 3)
	end
	local v69 = p64.voice
	v69.Volume = p63.c.audio.muted and 0 or (p63.c.p.settings.sfxVolume or 8) * 0.038
	if p64.playing and p64.rate == v67 then
		if v67 > 0 and p64.nextCheck <= p65 then
			p64.nextCheck = p65 + 0.16
			local v70 = (v69.TimePosition - p64.offset - p65) / v67 * 2
			local v71 = v67 * (1 - math.clamp(v70, -0.1, 0.15))
			v69.PlaybackSpeed = math.clamp(v71, 0.25, 3)
		end
	else
		v69.PlaybackSpeed = v67
		p64.rate = v67
		p64.nextCheck = p65 + 0.18
	end
end
local function v_u_75(p73) -- name: ready
	if not p73 then
		return false
	end
	for _, v74 in ipairs(p73) do
		if v74.Image ~= "" and v74.IsLoaded then
			continue
		end
		return false
	end
	return true
end
local function v_u_94(p76, p77, p78, p79, p80, p81) -- name: play
	-- upvalues: (copy) v_u_2, (copy) v_u_75, (copy) v_u_72
	if not (p77 and p80) then
		return false, false
	end
	local v82 = v_u_2[p78]
	local v83 = p76.clock - p79
	local v84 = math.max(0, v83)
	local v85 = p81 == 1 and 0.48 or (p81 == 2 and 0.78 or v82.duration)
	if v85 <= v84 or p77.at and p79 < p77.at then
		return false, false
	end
	if p77.at == p79 and (p77.i == p78 and p77.part == p81) then
		return p77.visual == true, p77.playing == true
	end
	if p77.active then
		local v86 = p77.active
		v86.ImageTransparency = 0.999
		v86.Size = UDim2.fromOffset(1, 1)
		v86.Position = UDim2.fromOffset(0, 0)
		p77.active = nil
	end
	if p77.playing then
		p77.voice:Stop()
		p77.playing = nil
	end
	p77.at = nil
	p77.visual = nil
	local v87 = p76.c.p.settings
	local v88 = v87.fx
	if v88 then
		v88 = v_u_75(p77.sheets[p78])
	end
	local v89 = p77.voice and p77.voice.IsReady
	if v89 then
		if v87.sfx == false then
			v89 = false
		else
			v89 = v84 < v85 - 0.035
		end
	end
	if p77.team and (v87.fx and not v88) then
		return false, false
	end
	if not (v88 or v89) then
		return false, false
	end
	p77.at = p79
	p77.i = p78
	p77.duration = v85
	p77.part = p81
	p77.target = p80
	local v90, v91 = p76:Point(p80, true)
	p77.tx = v90
	p77.ty = v91
	p77.visual = v88
	if v89 then
		local v92 = (p78 - 1) * 2 + (p81 == 2 and 1 or 0)
		p77.offset = v92
		local v93 = p77.voice
		v93:Stop()
		v93.PlaybackRegion = NumberRange.new(v92, v92 + v85)
		v93.TimePosition = v92 + v84
		v_u_72(p76, p77, v84)
		v93:Play()
		p77.playing = true
	end
	return v88 == true, p77.playing == true
end
function v_u_1.Claim(p95, p96, p97) -- name: Claim
	-- upvalues: (copy) v_u_8
	local v98 = p95.unitMap[p96]
	local v99 = v98 and p95.ascent
	if v99 then
		v99 = p95.ascent["climb/" .. v98.side]
	end
	if v99 and (v99.at and (v99.who[v_u_8[v98.key]] == p96 and v99.at - 0.00001 <= p97)) and p97 < v99.at + v99.duration + (v99.part == 1 and 0.09 or 0) then
		return v99.visual == true, v99.playing == true
	else
		return false, false
	end
end
function v_u_1.Begin(p100, p101, p102, p103, p104) -- name: Begin
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_1, (copy) v_u_35, (copy) v_u_94
	local v105 = p101 and v_u_8[p101.key] and not (p101.copiedKey or p101.look or (p101.summoned or p101.arenaNPC))
	if v105 then
		v105 = (p101.hp or 0) > 0
	end
	local v106
	if v105 and v_u_7[p101.key] then
		v106 = v_u_7[p101.key] + (p101.awake and 2 or 0)
	else
		v106 = nil
	end
	if v106 and (p102 and p100.unitMap[p102]) then
		local v107, v108 = v_u_1.Claim(p100, p101.id, p103)
		if v107 or v108 then
			return v107, v108
		else
			return v_u_94(p100, v_u_35(p100, p101.id, v106, {
				[v_u_8[p101.key]] = p101.id
			}, p101.side), v106 + (p104 and 1 or 0), p103, p102, nil)
		end
	else
		return false, false
	end
end
function v_u_1.Contact(p109, p110, p111) -- name: Contact
	-- upvalues: (copy) v_u_2
	local v112 = p109.ascent
	if v112 then
		v112 = p109.ascent[p110.id]
	end
	if v112 and (v112.at and v112.i % 2 ~= 0) then
		local v113 = p111 - v112.at - v_u_2[v112.i].contact
		if math.abs(v113) <= 0.14 then
			return v112.visual == true, v112.playing == true
		end
	end
	return false, false
end
function v_u_1.Combo(p114, p115, p116, p117, p118) -- name: Combo
	-- upvalues: (copy) v_u_8, (copy) v_u_44, (copy) v_u_35, (copy) v_u_94
	local v119 = p115.third
	if v119 then
		v119 = p114.unitMap[p115.third]
	end
	if not p116 or (not p117 or (not p118 or (not v119 or p115.link ~= "trio"))) then
		return false, false
	end
	local v120 = {}
	for _, v121 in ipairs({ p116, p117, v119 }) do
		local v122 = v121 and v_u_8[v121.key] and not (v121.copiedKey or v121.look or (v121.summoned or v121.arenaNPC))
		if v122 then
			v122 = (v121.hp or 0) > 0
		end
		if not v122 or v121.teamUp and v121.teamUp ~= "trio" then
			return false, false
		end
		v120[v_u_8[v121.key]] = v121.id
	end
	local v123 = v_u_44(p114, v120)
	if not v123 then
		return false, false
	end
	local v124, v125 = v_u_94(p114, v_u_35(p114, "climb/" .. p116.side, v123, v120, p116.side), v123, p115.time, p118.id, p115.kind == "art_pair" and 1 or 2)
	if v124 or v125 then
		for _, v126 in ipairs(v120) do
			local v127 = p114.ascent[v126]
			if not v127 then
				continue
			end
			if v127.active then
				local v128 = v127.active
				v128.ImageTransparency = 0.999
				v128.Size = UDim2.fromOffset(1, 1)
				v128.Position = UDim2.fromOffset(0, 0)
				v127.active = nil
			end
			if v127.playing then
				v127.voice:Stop()
				v127.playing = nil
			end
			v127.at = nil
			v127.visual = nil
		end
	end
	return v124, v125
end
local function v_u_138(p129, p130) -- name: frameAt
	for v131 = 2, #p129 do
		local v132 = p129[v131 - 1]
		local v133 = p129[v131]
		if p130 >= v133[2] then
			continue
		end
		local v134 = v132[1] + (v133[1] - v132[1]) * (p130 - v132[2]) / (v133[2] - v132[2]) + 0.00001
		local v135 = math.floor(v134)
		local v136 = v132[1]
		local v137 = v133[1] - 1
		return math.clamp(v135, v136, v137)
	end
	return p129[#p129][1] - 1
end
local v_u_139 = {
	["side"] = 2,
	["slot"] = 1
}
local function v_u_199(p140, p141, p142) -- name: place
	-- upvalues: (copy) v_u_2, (copy) v_u_138, (copy) v_u_139, (copy) v_u_4, (copy) v_u_3
	local v143 = v_u_2[p141.i]
	local v144 = p141.part == 2 and p142 + 0.48
	if v144 then
		p142 = v144
	elseif p141.part == 1 then
		p142 = math.min(0.4799, p142) or p142
	end
	local v145 = v_u_138(v143.keys, p142)
	local v146 = p141.sheets[p141.i]
	local v147 = v145 / 18
	local v148 = v146[math.floor(v147) + 1]
	if p141.active ~= v148 then
		if p141.active then
			local v149 = p141.active
			v149.ImageTransparency = 0.999
			v149.Size = UDim2.fromOffset(1, 1)
			v149.Position = UDim2.fromOffset(0, 0)
		end
		p141.active = v148
	end
	if v148.Image == "" or not v148.IsLoaded then
		v148.ImageTransparency = 0.999
		v148.Size = UDim2.fromOffset(1, 1)
		v148.Position = UDim2.fromOffset(0, 0)
	else
		local v150 = p140.unitMap[p141.target]
		if v150 and v150.hp > 0 then
			local v151, v152 = p140:Point(p141.target, true)
			p141.tx = v151
			p141.ty = v152
		end
		local v153 = p141.side == 2 and -1 or 1
		local v154 = p140.c.designWidth or 1280
		local v155 = p140.c.designHeight or 720
		local v156 = v154 * 0.71 / 640
		local v157 = v155 * 0.63 / 332
		local v158 = v_u_2
		local v159 = math.min(v156, v157, p140:CastSceneScale(p141, v158))
		local v160 = p141.tx - v153 * 145 * v159
		local v161 = p141.ty - v159 * 88
		if p141.team then
			local _, v162 = p140.c:Position(v_u_139)
			local v163 = v162 + 6 - v159 * 132
			v161 = math.min(v161, v163)
		end
		local v164 = (v143.duration - p142) / 0.12
		local v165 = math.min(1, v164)
		local v166 = p142 / (p141.team and 0.19 or 0.16)
		local v167 = (v143.duration - p142) / (p141.team and 0.25 or 0.18)
		local v168 = math.min(v166, v167)
		local v169 = math.clamp(v168, 0, 1)
		local v170 = v169 * v169 * (3 - v169 * 2)
		local v171 = v143.poses[v145 + 1]
		local v172 = 0
		local v173 = 0
		for _, v174 in ipairs(v171) do
			local v175 = p141.who[v174[1]]
			local v176 = p140.unitMap[v175]
			local v177 = v_u_4.Heroes[v176.key]
			local v178 = v_u_3[v176.awake and v177.awakeArt or v177.art][v174[2]]
			local v179 = v174[6] / v178.h
			local v180 = v174[3] + v174[5] / 2 + (v178.px - v178.w / 2) * v179
			local v181 = v174[4] + v178.py * v179
			local v182, v183 = p140.c:Position(v176)
			local v184 = v153 * (v180 - 320) * v159
			local v185 = (v181 - 180) * v159
			local v186 = p140.ascentCache[v175]
			if not v186 then
				v186 = {}
				p140.ascentCache[v175] = v186
			end
			v186.x = v182 + (v160 + v184 - v182) * v170
			v186.y = v183 + (v161 + v185 - v183) * v170
			v186.cell = v174[2]
			v186.height = v174[6] * v159
			v186.blend = v170
			local v187
			if p141.team and v174[1] == 2 then
				local v188 = v159 * 70
				v187 = v153 * math.min(88, v188) * v170 or 0
			else
				v187 = 0
			end
			v186.vitalsOffset = v187
			local v189 = v176.key == "bulwark" and not v176.awake
			if v189 then
				v189 = v174[2] == 15
			end
			v186.released = v189
			p140.ascentPoses[v175] = v186
			v172 = v172 + (v182 - v184)
			v173 = v173 + (v183 - v185)
		end
		local v190 = v160 + (v172 / #v171 - v160) * (1 - v170)
		local v191 = v161 + (v173 / #v171 - v161) * (1 - v170)
		v148.Position = UDim2.fromOffset(math.round(v190), (math.round(v191)))
		local v192 = UDim2.fromOffset
		local v193 = v159 * 640
		local v194 = math.round(v193)
		local v195 = v159 * 332
		v148.Size = v192(v194, (math.round(v195)))
		v148.ImageRectSize = Vector2.new(v153 * 320, 166)
		local v196 = Vector2.new
		local v197 = v145 % 3 * 324 + 2 + (v153 < 0 and 320 or 0)
		local v198 = v145 % 18 / 3
		v148.ImageRectOffset = v196(v197, math.floor(v198) * 170 + 2)
		v148.ImageTransparency = 1 - v165 * (p140.reducedLayers and 0.88 or 1)
	end
end
function v_u_1.Prepare(p200, p201, p202) -- name: Prepare
	-- upvalues: (copy) v_u_44, (copy) v_u_8, (copy) v_u_7, (copy) v_u_1, (copy) v_u_72, (copy) v_u_199
	if not p200.ascent then
		return
	end
	p200.ascentPoses = p200.ascentPoses or {}
	local v203 = p200.ascentPoses
	table.clear(v203)
	p200.ascentCache = p200.ascentCache or {}
	for _, v204 in pairs(p200.ascent) do
		if not v204.at then
			continue
		end
		local v205 = v204.who[1] or v204.who[2]
		local v206 = p200.unitMap[v205]
		local v207 = p201 - v204.at
		local v208
		if v207 < -0.05 or (v204.duration + (v204.part == 1 and 0.09 or 0) <= v207 or (not v206 or (v206.side ~= v204.side or v204.team and v_u_44(p200, v204.who) ~= v204.row))) then
			if v204.active then
				v208 = v204.active
				v208.ImageTransparency = 0.999
				v208.Size = UDim2.fromOffset(1, 1)
				v208.Position = UDim2.fromOffset(0, 0)
				v204.active = nil
			end
			if v204.playing then
				v204.voice:Stop()
				v204.playing = nil
			end
			v204.at = nil
			v204.visual = nil
		else
			local v209, v210
			if v204.team then
				if p200.packet and (p200.packet.done and p200.packet.time + 1.199 <= p201) then
					::l1::
					if v204.active then
						v208 = v204.active
						v208.ImageTransparency = 0.999
						v208.Size = UDim2.fromOffset(1, 1)
						v208.Position = UDim2.fromOffset(0, 0)
						v204.active = nil
					end
					if v204.playing then
						v204.voice:Stop()
						v204.playing = nil
					end
					v204.at = nil
					v204.visual = nil
				else
					v209 = math.max(0, v207)
					if v204.playing then
						if p200.c.p.settings.sfx == false or v204.duration <= v209 then
							v204.voice:Stop()
							v204.playing = nil
						else
							v_u_72(p200, v204, v209)
						end
					end
					if not p202 then
						if v204.active then
							v210 = v204.active
							v210.ImageTransparency = 0.999
							v210.Size = UDim2.fromOffset(1, 1)
							v210.Position = UDim2.fromOffset(0, 0)
							v204.active = nil
						end
						v204.visual = false
					end
					if not v204.visual then
						continue
					end
					v_u_199(p200, v204, v209)
				end
			else
				local v211 = v206 and v_u_8[v206.key] and not (v206.copiedKey or v206.look or (v206.summoned or v206.arenaNPC))
				if v211 then
					v211 = (v206.hp or 0) > 0
				end
				local v212
				if v211 and v_u_7[v206.key] then
					v212 = v_u_7[v206.key] + (v206.awake and 2 or 0)
				else
					v212 = nil
				end
				if v212 == v204.row and not v_u_1.Claim(p200, v205, p201) then
					if p200.packet and (p200.packet.done and p200.packet.time + 1.199 <= p201) then
						goto l1
					end
					v209 = math.max(0, v207)
					if v204.playing then
						if p200.c.p.settings.sfx == false or v204.duration <= v209 then
							v204.voice:Stop()
							v204.playing = nil
						else
							v_u_72(p200, v204, v209)
						end
					end
					if not p202 then
						if v204.active then
							v210 = v204.active
							v210.ImageTransparency = 0.999
							v210.Size = UDim2.fromOffset(1, 1)
							v210.Position = UDim2.fromOffset(0, 0)
							v204.active = nil
						end
						v204.visual = false
					end
					if not v204.visual then
						continue
					end
					v_u_199(p200, v204, v209)
				else
					if v204.active then
						v208 = v204.active
						v208.ImageTransparency = 0.999
						v208.Size = UDim2.fromOffset(1, 1)
						v208.Position = UDim2.fromOffset(0, 0)
						v204.active = nil
					end
					if v204.playing then
						v204.voice:Stop()
						v204.playing = nil
					end
					v204.at = nil
					v204.visual = nil
				end
			end
		end
	end
end
local v_u_213 = v_u_3.LegacyBulwark[15]
local v_u_214 = table.clone(v_u_213)
local v215 = v_u_213.w * 0.785
v_u_214.w = math.round(v215)
function v_u_1.Crop(p216, p217, p218, p219) -- name: Crop
	-- upvalues: (copy) v_u_213, (copy) v_u_4, (copy) v_u_214
	local v220 = p216.ascentTip
	if not p217 or (not p217.released or p218 ~= v_u_213) then
		if v220 then
			v220.Visible = false
		end
		return p218
	end
	if not v220 then
		v220 = Instance.new("ImageLabel")
		v220.Name = "RakReleaseTop"
		v220.Image = v_u_4.Assets.LegacyBulwark
		v220.BackgroundTransparency = 1
		v220.ResampleMode = Enum.ResamplerMode.Pixelated
		v220.ZIndex = p216.image.ZIndex
		v220.Parent = p216.image
		p216.ascentTip = v220
	end
	local v221 = v_u_213.w - v_u_214.w
	local v222 = v_u_213.h * 0.65
	local v223 = math.floor(v222)
	local v224 = Vector2.new
	local v225
	if p219 then
		v225 = -v221 or v221
	else
		v225 = v221
	end
	v220.ImageRectSize = v224(v225, v223)
	v220.ImageRectOffset = Vector2.new(v_u_213.x + (p219 and v_u_213.w or v_u_214.w), v_u_213.y)
	v220.AnchorPoint = Vector2.new(p219 and 1 or 0, 0)
	v220.Position = UDim2.fromScale(p219 and 0 or 1, 0)
	v220.Size = UDim2.fromScale(v221 / v_u_214.w, v223 / v_u_213.h)
	v220.Visible = true
	return v_u_214
end
return v_u_1
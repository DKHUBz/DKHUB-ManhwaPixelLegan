-- Path : ReplicatedStorage.ManhwaPixel.RoseFX
local v_u_1 = {}
local v_u_2 = require(script.Parent.RoseFrames)
local v_u_3 = require(script.Parent.SpriteCrops)
local v_u_4 = require(script.Parent.GameData)
local v_u_5 = require(script.Parent.TeamUps)
game:GetService("ContentProvider")
game:GetService("RunService"):IsClient()
local v_u_6 = require(script.Parent.SheetQueue)
local v_u_7 = {
	["yuri"] = 1,
	["heiress"] = 5
}
local v_u_8 = {
	["wolhaik"] = { "yuri", "urek", 9 },
	["princess"] = { "yuri", "waveborn", 11 },
	["workshop"] = { "heiress", "waveborn", 13 }
}
function v_u_1.Supports(p9) -- name: Supports
	-- upvalues: (copy) v_u_7
	return v_u_7[p9] ~= nil
end
function v_u_1.Duet(p10) -- name: Duet
	-- upvalues: (copy) v_u_8
	return v_u_8[p10] ~= nil
end
local function v_u_15(p11) -- name: freeArt
	p11.visual = nil
	p11.active = nil
	for _, v12 in pairs(p11.sheets) do
		for _, v13 in ipairs(v12) do
			v13:Destroy()
		end
	end
	local v14 = p11.sheets
	table.clear(v14)
end
function v_u_1.Clear(p16) -- name: Clear
	-- upvalues: (copy) v_u_15
	if p16.rose then
		for _, v17 in pairs(p16.rose) do
			if v17.active then
				local v18 = v17.active
				v18.ImageTransparency = 0.999
				v18.Size = UDim2.fromOffset(1, 1)
				v18.Position = UDim2.fromOffset(0, 0)
				v17.active = nil
			end
			if v17.playing then
				v17.voice:Stop()
				v17.playing = nil
			end
			v17.at = nil
			v17.visual = nil
			v_u_15(v17)
			if not v17.voice then
				continue
			end
			v17.voice:Destroy()
			v17.voice = nil
		end
	end
	p16.rose = nil
	p16.rosePoses = nil
	p16.roseCache = nil
end
local function v_u_37(p19, p20, p21, p22, p23) -- name: get
	-- upvalues: (copy) v_u_15, (copy) v_u_2, (copy) v_u_6
	local v24 = p19.c.p.settings
	local v25
	if v24.sfx == false then
		v25 = false
	else
		v25 = (v24.sfxVolume or 8) > 0
	end
	local v26 = p19.rose
	if not v26 then
		v26 = {}
		p19.rose = v26
	end
	local v27 = v26[p20]
	if v27 and (v27.row ~= p21 or (v27.side ~= p23 or (v27.who[1] ~= p22[1] or v27.who[2] ~= p22[2]))) then
		if v27.active then
			local v28 = v27.active
			v28.ImageTransparency = 0.999
			v28.Size = UDim2.fromOffset(1, 1)
			v28.Position = UDim2.fromOffset(0, 0)
			v27.active = nil
		end
		if v27.playing then
			v27.voice:Stop()
			v27.playing = nil
		end
		v27.at = nil
		v27.visual = nil
		v_u_15(v27)
		if v27.voice then
			v27.voice:Destroy()
			v27.voice = nil
		end
		v26[p20] = nil
		v27 = nil
	end
	if v25 or v24.fx then
		if not v27 then
			v27 = {
				["who"] = p22,
				["row"] = p21,
				["side"] = p23,
				["sheets"] = {},
				["team"] = p21 >= 9,
				["link"] = p22.link
			}
			v26[p20] = v27
		end
		if v24.fx or not next(v27.sheets) then
			if v24.fx and not next(v27.sheets) then
				for v29 = p21, p21 + (v27.team and 0 or 1) do
					local v30 = {}
					v27.sheets[v29] = v30
					for v31 in ipairs(v_u_2[v29].images) do
						local v32 = Instance.new("ImageLabel")
						v32.Name = "Rose_" .. p23 .. "_" .. v29 .. "_" .. v31
						v32.BackgroundTransparency = 1
						v32.AnchorPoint = Vector2.new(0.5, 0.5)
						v32.ResampleMode = Enum.ResamplerMode.Pixelated
						v32.ImageRectSize = Vector2.new(320, 166)
						v32.ImageRectOffset = Vector2.new(2, 2)
						v32.ZIndex = v27.team and 62 or 61
						v32.ImageTransparency = 0.999
						v32.Size = UDim2.fromOffset(1, 1)
						v32.Position = UDim2.fromOffset(0, 0)
						v32.Parent = p19.effects
						table.insert(v30, v32)
					end
					v_u_6.Pages(v30, v_u_2[v29].images, v29 == p21)
				end
			end
		else
			v_u_15(v27)
		end
		if not v25 and v27.voice then
			v27.voice:Stop()
			v27.voice:Destroy()
			v27.voice = nil
			v27.playing = nil
		end
		local v33 = p19.c.audio
		if v25 and (not v27.voice and (v33 and (v33.root and v33.master))) then
			local v34 = Instance.new("AudioPlayer")
			v34.Name = "RoseCue_" .. p23 .. "_" .. p21
			v34.Volume = 0
			v34.Asset = v_u_2.voice
			v34.Parent = v33.root
			local v35 = Instance.new("Wire")
			v35.SourceInstance = v34
			v35.TargetInstance = v33.master
			v35.Parent = v34
			v27.voice = v34
		end
		return v27
	end
	if v27 then
		if v27.active then
			local v36 = v27.active
			v36.ImageTransparency = 0.999
			v36.Size = UDim2.fromOffset(1, 1)
			v36.Position = UDim2.fromOffset(0, 0)
			v27.active = nil
		end
		if v27.playing then
			v27.voice:Stop()
			v27.playing = nil
		end
		v27.at = nil
		v27.visual = nil
		v_u_15(v27)
		if v27.voice then
			v27.voice:Destroy()
			v27.voice = nil
		end
		v26[p20] = nil
	end
end
local function v_u_45(p38, p39) -- name: team
	-- upvalues: (copy) v_u_8
	local v40 = v_u_8[p39.link]
	if v40 then
		local v41 = p38.unitMap[p39[1]]
		local v42 = p38.unitMap[p39[2]]
		local v43 = v41 and v41.key and not (v41.copiedKey or v41.look or (v41.summoned or v41.arenaNPC))
		if v43 then
			v43 = (v41.hp or 0) > 0
		end
		if v43 then
			local v44 = v42 and v42.key and not (v42.copiedKey or v42.look or (v42.summoned or v42.arenaNPC))
			if v44 then
				v44 = (v42.hp or 0) > 0
			end
			if v44 and (v41.side == v42.side and (v41.key == v40[1] and v42.key == v40[2])) then
				if (not v41.teamUp or v41.teamUp == p39.link) and (not v42.teamUp or v42.teamUp == p39.link) then
					return v40[3] + (v41.awake and v42.awake and 1 or 0)
				end
				return
			end
		end
	end
end
function v_u_1.Warm(p46) -- name: Warm
	-- upvalues: (copy) v_u_7, (copy) v_u_37, (copy) v_u_8, (copy) v_u_5, (copy) v_u_45, (copy) v_u_15
	if not p46.rose then
		local v47 = false
		for _, v48 in pairs(p46.unitMap) do
			local v49 = v48 and v48.key and not (v48.copiedKey or v48.look or (v48.summoned or v48.arenaNPC))
			if v49 then
				v49 = (v48.hp or 0) > 0
			end
			local v50
			if v49 and v_u_7[v48.key] then
				v50 = v_u_7[v48.key] + (v48.awake and 2 or 0)
			else
				v50 = nil
			end
			if not v50 then
				continue
			end
			v47 = true
		end
		if not v47 then
			return
		end
	end
	local v51 = {}
	local v52 = {}
	for _, v53 in pairs(p46.unitMap) do
		local v54 = v53 and v53.key and not (v53.copiedKey or v53.look or (v53.summoned or v53.arenaNPC))
		if v54 then
			v54 = (v53.hp or 0) > 0
		end
		local v55
		if v54 and v_u_7[v53.key] then
			v55 = v_u_7[v53.key] + (v53.awake and 2 or 0)
		else
			v55 = nil
		end
		if v55 then
			v51[v53.id] = v_u_37(p46, v53.id, v55, { v53.id }, v53.side)
		end
		if not v53.key or (v53.summoned or v53.arenaNPC) then
			continue
		end
		local v56 = v52[v53.side]
		if not v56 then
			v56 = {
				["keys"] = {},
				["ids"] = {}
			}
			v52[v53.side] = v56
		end
		local v57 = v56.keys
		local v58 = v53.key
		table.insert(v57, v58)
		v56.ids[v53.key] = v53.id
		if not v_u_7[v53.key] then
			continue
		end
		v56.hasRose = true
	end
	for v59, v60 in pairs(v52) do
		if not v60.hasRose then
			continue
		end
		local v61 = nil
		for v62, v63 in pairs(v_u_8) do
			local v64 = p46.unitMap[v60.ids[v63[1]]]
			local v65
			if v64 then
				v65 = v64.teamUp
			else
				v65 = v64
			end
			if v64 and not v65 then
				v61 = v61 or v_u_5.Resolve(v60.keys)
				v65 = v61[v64.key]
				if v65 then
					v65 = v61[v64.key].id
				end
			end
			if v65 ~= v62 then
				continue
			end
			local v66 = {
				v60.ids[v63[1]],
				v60.ids[v63[2]],
				["link"] = v62
			}
			local v67 = v_u_45(p46, v66)
			if not v67 then
				continue
			end
			local v68 = "rose/" .. v59 .. "/" .. v62
			v51[v68] = v_u_37(p46, v68, v67, v66, v59)
		end
	end
	if p46.rose then
		for v69, v70 in pairs(p46.rose) do
			if v51[v69] == v70 then
				continue
			end
			if v70.active then
				local v71 = v70.active
				v71.ImageTransparency = 0.999
				v71.Size = UDim2.fromOffset(1, 1)
				v71.Position = UDim2.fromOffset(0, 0)
				v70.active = nil
			end
			if v70.playing then
				v70.voice:Stop()
				v70.playing = nil
			end
			v70.at = nil
			v70.visual = nil
			v_u_15(v70)
			if v70.voice then
				v70.voice:Destroy()
				v70.voice = nil
			end
			p46.rose[v69] = nil
		end
	end
end
local function v_u_81(p72, p73, p74) -- name: tune
	local v75 = p72.packet
	local v76
	if v75 and v75.paused then
		v76 = 0
	else
		local v77 = v75 and v75.speed or 1
		v76 = math.clamp(v77, 0.5, 3)
	end
	local v78 = p73.voice
	v78.Volume = p72.c.audio.muted and 0 or (p72.c.p.settings.sfxVolume or 8) * 0.038
	if p73.playing and p73.rate == v76 then
		if v76 > 0 and p73.nextCheck <= p74 then
			p73.nextCheck = p74 + 0.16
			local v79 = (v78.TimePosition - p73.offset - p74) / v76 * 2
			local v80 = v76 * (1 - math.clamp(v79, -0.1, 0.15))
			v78.PlaybackSpeed = math.clamp(v80, 0.25, 3)
		end
	else
		v78.PlaybackSpeed = v76
		p73.rate = v76
		p73.nextCheck = p74 + 0.18
	end
end
local function v_u_84(p82) -- name: ready
	if not p82 then
		return false
	end
	for _, v83 in ipairs(p82) do
		if v83.Image ~= "" and v83.IsLoaded then
			continue
		end
		return false
	end
	return true
end
local function v_u_103(p85, p86, p87, p88, p89, p90) -- name: play
	-- upvalues: (copy) v_u_2, (copy) v_u_84, (copy) v_u_81
	if not (p86 and p89) then
		return false, false
	end
	local v91 = v_u_2[p87]
	local v92 = p85.clock - p88
	local v93 = math.max(0, v92)
	local v94 = p90 == 1 or p90 == 2 and v91.duration - 0.5 or v91.duration
	if v94 <= v93 or p86.at and p88 < p86.at then
		return false, false
	end
	if p86.at == p88 and (p86.i == p87 and p86.part == p90) then
		return p86.visual == true, p86.playing == true
	end
	if p86.active then
		local v95 = p86.active
		v95.ImageTransparency = 0.999
		v95.Size = UDim2.fromOffset(1, 1)
		v95.Position = UDim2.fromOffset(0, 0)
		p86.active = nil
	end
	if p86.playing then
		p86.voice:Stop()
		p86.playing = nil
	end
	p86.at = nil
	p86.visual = nil
	local v96 = p85.c.p.settings
	local v97 = v96.fx
	if v97 then
		v97 = v_u_84(p86.sheets[p87])
	end
	local v98 = p86.voice and p86.voice.IsReady
	if v98 then
		if v96.sfx == false then
			v98 = false
		else
			v98 = v93 < v94 - 0.035
		end
	end
	if v96.fx and not v97 then
		return false, false
	end
	if not (v97 or v98) then
		return false, false
	end
	p86.at = p88
	p86.i = p87
	p86.duration = v94
	p86.part = p90
	p86.target = p89
	local v99, v100 = p85:Point(p89, true)
	p86.tx = v99
	p86.ty = v100
	p86.visual = v97
	if v98 then
		local v101 = (p87 - 1) * 2.5 + (p90 == 2 and 0.5 or 0)
		p86.offset = v101
		local v102 = p86.voice
		v102:Stop()
		p86.audioEnd = p90 == 1 and 0.5 or (p90 == 2 and 1.5 or 2)
		v102.PlaybackRegion = NumberRange.new(v101, v101 + p86.audioEnd)
		v102.TimePosition = v101 + v93
		v_u_81(p85, p86, v93)
		v102:Play()
		p86.playing = true
	end
	return v97 == true, p86.playing == true
end
function v_u_1.Claim(p104, p105, p106) -- name: Claim
	if not p104.rose then
		return false, false
	end
	for _, v107 in pairs(p104.rose) do
		if not v107.team or (not v107.at or v107.who[1] ~= p105 and v107.who[2] ~= p105) or v107.at - 0.00001 > p106 then
			continue
		end
		if p106 < v107.at + v107.duration + (v107.part == 1 and 0.09 or 0) then
			return v107.visual == true, v107.playing == true
		end
		if v107.part ~= 2 or not v107.playing then
			continue
		end
		if v107.active then
			local v108 = v107.active
			v108.ImageTransparency = 0.999
			v108.Size = UDim2.fromOffset(1, 1)
			v108.Position = UDim2.fromOffset(0, 0)
			v107.active = nil
		end
		if v107.playing then
			v107.voice:Stop()
			v107.playing = nil
		end
		v107.at = nil
		v107.visual = nil
	end
	return false, false
end
function v_u_1.Begin(p109, p110, p111, p112, p113) -- name: Begin
	-- upvalues: (copy) v_u_7, (copy) v_u_1, (copy) v_u_37, (copy) v_u_103
	local v114 = p110 and p110.key and not (p110.copiedKey or p110.look or (p110.summoned or p110.arenaNPC))
	if v114 then
		v114 = (p110.hp or 0) > 0
	end
	local v115
	if v114 and v_u_7[p110.key] then
		v115 = v_u_7[p110.key] + (p110.awake and 2 or 0)
	else
		v115 = nil
	end
	if v115 and (p111 and p109.unitMap[p111]) then
		local v116, v117 = v_u_1.Claim(p109, p110.id, p112)
		if v116 or v117 then
			return v116, v117
		else
			return v_u_103(p109, v_u_37(p109, p110.id, v115, { p110.id }, p110.side), v115 + (p113 and 1 or 0), p112, p111, nil)
		end
	else
		return false, false
	end
end
function v_u_1.Contact(p118, p119, p120) -- name: Contact
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v121, v122 = v_u_1.Claim(p118, p119.id, p120)
	if v121 or v122 then
		return v121, v122
	end
	local v123 = p118.rose
	if v123 then
		v123 = p118.rose[p119.id]
	end
	if v123 and (v123.at and v123.i % 2 ~= 0) then
		local v124 = p120 - v123.at - v_u_2[v123.i].contact
		if math.abs(v124) <= 0.14 then
			return v123.visual == true, v123.playing == true
		end
	end
	return false, false
end
function v_u_1.Combo(p125, p126, p127, p128, p129) -- name: Combo
	-- upvalues: (copy) v_u_8, (copy) v_u_45, (copy) v_u_37, (copy) v_u_103
	local v130 = v_u_8[p126.link]
	if not v130 or (not p127 or (not p128 or (not p129 or p126.third))) then
		return false, false
	end
	if p128.key ~= v130[1] then
		local v131 = p127
		p127 = p128
		p128 = v131
	end
	local v132 = {
		p128.id,
		p127.id,
		["link"] = p126.link
	}
	local v133 = v_u_45(p125, v132)
	if not v133 then
		return false, false
	end
	local v134, v135 = v_u_103(p125, v_u_37(p125, "rose/" .. p128.side .. "/" .. p126.link, v133, v132, p128.side), v133, p126.time, p129.id, p126.kind == "art_pair" and 1 or 2)
	if v134 or v135 then
		for _, v136 in ipairs(v132) do
			local v137 = p125.rose[v136]
			if not v137 then
				continue
			end
			if v137.active then
				local v138 = v137.active
				v138.ImageTransparency = 0.999
				v138.Size = UDim2.fromOffset(1, 1)
				v138.Position = UDim2.fromOffset(0, 0)
				v137.active = nil
			end
			if v137.playing then
				v137.voice:Stop()
				v137.playing = nil
			end
			v137.at = nil
			v137.visual = nil
		end
	end
	return v134, v135
end
local function v_u_148(p139, p140) -- name: frameAt
	for v141 = 2, #p139 do
		local v142 = p139[v141 - 1]
		local v143 = p139[v141]
		if p140 >= v143[2] then
			continue
		end
		local v144 = v142[1] + (v143[1] - v142[1]) * (p140 - v142[2]) / (v143[2] - v142[2]) + 0.00001
		local v145 = math.floor(v144)
		local v146 = v142[1]
		local v147 = v143[1] - 1
		return math.clamp(v145, v146, v147)
	end
	return p139[#p139][1] - 1
end
local v_u_149 = {
	["side"] = 2,
	["slot"] = 1
}
local function v_u_210(p150, p151, p152) -- name: place
	-- upvalues: (copy) v_u_2, (copy) v_u_148, (copy) v_u_149, (copy) v_u_4, (copy) v_u_3
	local v153 = v_u_2[p151.i]
	local v154 = p151.part == 2 and p152 + 0.5
	if v154 then
		p152 = v154
	elseif p151.part == 1 then
		p152 = math.min(0.4999, p152) or p152
	end
	local v155 = v_u_148(v153.keys, p152)
	local v156 = p151.sheets[p151.i]
	local v157 = v155 / 18
	local v158 = v156[math.floor(v157) + 1]
	if p151.active ~= v158 then
		if p151.active then
			local v159 = p151.active
			v159.ImageTransparency = 0.999
			v159.Size = UDim2.fromOffset(1, 1)
			v159.Position = UDim2.fromOffset(0, 0)
		end
		p151.active = v158
	end
	if v158.Image == "" or not v158.IsLoaded then
		v158.ImageTransparency = 0.999
		v158.Size = UDim2.fromOffset(1, 1)
		v158.Position = UDim2.fromOffset(0, 0)
	else
		local v160 = p150.unitMap[p151.target]
		if v160 and v160.hp > 0 then
			local v161, v162 = p150:Point(p151.target, true)
			p151.tx = v161
			p151.ty = v162
		end
		local v163 = p151.side == 2 and -1 or 1
		local v164 = p150.c.designWidth or 1280
		local v165 = p150.c.designHeight or 720
		local v166 = v164 * 0.71 / 640
		local v167 = v165 * 0.63 / 332
		local v168 = v_u_2
		local v169 = math.min(v166, v167, p150:CastSceneScale(p151, v168))
		local v170 = p151.tx - v163 * 145 * v169
		local v171 = p151.ty - v169 * 88
		if p151.team then
			local _, v172 = p150.c:Position(v_u_149)
			local v173 = v172 + 6 - v169 * 125
			v171 = math.min(v171, v173)
		end
		local v174 = (v153.duration - p152) / 0.12
		local v175 = math.min(1, v174)
		local v176 = p152 / (p151.team and 0.19 or 0.16)
		local v177 = (v153.duration - p152) / (p151.team and 0.25 or 0.18)
		local v178 = math.min(v176, v177)
		local v179 = math.clamp(v178, 0, 1)
		local v180 = v179 * v179 * (3 - v179 * 2)
		local v181 = v153.poses[v155 + 1]
		local v182 = 0
		local v183 = 0
		for _, v184 in ipairs(v181) do
			local v185 = p151.who[v184[1]]
			local v186 = p150.unitMap[v185]
			local v187 = v_u_4.Heroes[v186.key]
			local v188 = v186.awake and v187.awakeArt or v187.art
			local v189 = v184[2] + (v186.awake and (v187.awakeFrameOffset or 0) or 0)
			local v190 = v_u_3[v188][v189]
			local v191 = v184[6] / v190.h
			local v192 = v184[3] + v184[5] / 2 + (v190.px - v190.w / 2) * v191
			local v193 = v184[4] + v190.py * v191
			local v194, v195 = p150.c:Position(v186)
			local v196 = v163 * (v192 - 320) * v169
			local v197 = (v193 - 180) * v169
			local v198 = p150.roseCache[v185]
			if not v198 then
				v198 = {}
				p150.roseCache[v185] = v198
			end
			v198.x = v194 + (v170 + v196 - v194) * v180
			v198.y = v195 + (v171 + v197 - v195) * v180
			v198.cell = v189
			v198.height = v184[6] * v169
			v198.blend = v180
			local v199
			if p151.team and v184[1] == 2 then
				local v200 = v169 * 70
				v199 = v163 * math.min(88, v200) * v180 or 0
			else
				v199 = 0
			end
			v198.vitalsOffset = v199
			p150.rosePoses[v185] = v198
			v183 = v183 + (v194 - v196)
			v182 = v182 + (v195 - v197)
		end
		local v201 = v170 + (v183 / #v181 - v170) * (1 - v180)
		local v202 = v171 + (v182 / #v181 - v171) * (1 - v180)
		v158.Position = UDim2.fromOffset(math.round(v201), (math.round(v202)))
		local v203 = UDim2.fromOffset
		local v204 = v169 * 640
		local v205 = math.round(v204)
		local v206 = v169 * 332
		v158.Size = v203(v205, (math.round(v206)))
		v158.ImageRectSize = Vector2.new(v163 * 320, 166)
		local v207 = Vector2.new
		local v208 = v155 % 3 * 324 + 2 + (v163 < 0 and 320 or 0)
		local v209 = v155 % 18 / 3
		v158.ImageRectOffset = v207(v208, math.floor(v209) * 170 + 2)
		v158.ImageTransparency = 1 - v175 * (p150.reducedLayers and 0.88 or 1)
	end
end
function v_u_1.Prepare(p211, p212, p213) -- name: Prepare
	-- upvalues: (copy) v_u_45, (copy) v_u_7, (copy) v_u_1, (copy) v_u_81, (copy) v_u_210
	if not p211.rose then
		return
	end
	p211.rosePoses = p211.rosePoses or {}
	local v214 = p211.rosePoses
	table.clear(v214)
	p211.roseCache = p211.roseCache or {}
	for _, v215 in pairs(p211.rose) do
		if not v215.at then
			continue
		end
		local v216 = v215.who[1] or v215.who[2]
		local v217 = p211.unitMap[v216]
		local v218 = p212 - v215.at
		local v219
		if v218 < -0.05 then
			if v215.active then
				v219 = v215.active
				v219.ImageTransparency = 0.999
				v219.Size = UDim2.fromOffset(1, 1)
				v219.Position = UDim2.fromOffset(0, 0)
				v215.active = nil
			end
			if v215.playing then
				v215.voice:Stop()
				v215.playing = nil
			end
			v215.at = nil
			v215.visual = nil
		else
			local v220 = v215.duration + (v215.part == 1 and 0.09 or 0)
			local v221 = v215.playing and (v215.audioEnd or 0) or 0
			if math.max(v220, v221) <= v218 or (not v217 or (v217.side ~= v215.side or v215.team and v_u_45(p211, v215.who) ~= v215.row)) then
				if v215.active then
					v219 = v215.active
					v219.ImageTransparency = 0.999
					v219.Size = UDim2.fromOffset(1, 1)
					v219.Position = UDim2.fromOffset(0, 0)
					v215.active = nil
				end
				if v215.playing then
					v215.voice:Stop()
					v215.playing = nil
				end
				v215.at = nil
				v215.visual = nil
			else
				local v222, v223
				if v215.team then
					if p211.packet and (p211.packet.done and p211.packet.time + 1.199 <= p212) then
						::l9::
						if v215.active then
							v219 = v215.active
							v219.ImageTransparency = 0.999
							v219.Size = UDim2.fromOffset(1, 1)
							v219.Position = UDim2.fromOffset(0, 0)
							v215.active = nil
						end
						if v215.playing then
							v215.voice:Stop()
							v215.playing = nil
						end
						v215.at = nil
						v215.visual = nil
					else
						v222 = math.max(0, v218)
						if v215.playing then
							if p211.c.p.settings.sfx == false or v215.audioEnd <= v222 then
								v215.voice:Stop()
								v215.playing = nil
							else
								v_u_81(p211, v215, v222)
							end
						end
						if not p213 or v215.duration <= v222 and v215.part ~= 1 then
							if v215.active then
								v223 = v215.active
								v223.ImageTransparency = 0.999
								v223.Size = UDim2.fromOffset(1, 1)
								v223.Position = UDim2.fromOffset(0, 0)
								v215.active = nil
							end
							v215.visual = false
						end
						if not v215.visual then
							continue
						end
						v_u_210(p211, v215, v222)
					end
				else
					local v224 = v217 and v217.key and not (v217.copiedKey or v217.look or (v217.summoned or v217.arenaNPC))
					if v224 then
						v224 = (v217.hp or 0) > 0
					end
					local v225
					if v224 and v_u_7[v217.key] then
						v225 = v_u_7[v217.key] + (v217.awake and 2 or 0)
					else
						v225 = nil
					end
					if v225 == v215.row and not v_u_1.Claim(p211, v216, p212) then
						if p211.packet and (p211.packet.done and p211.packet.time + 1.199 <= p212) then
							goto l9
						end
						v222 = math.max(0, v218)
						if v215.playing then
							if p211.c.p.settings.sfx == false or v215.audioEnd <= v222 then
								v215.voice:Stop()
								v215.playing = nil
							else
								v_u_81(p211, v215, v222)
							end
						end
						if not p213 or v215.duration <= v222 and v215.part ~= 1 then
							if v215.active then
								v223 = v215.active
								v223.ImageTransparency = 0.999
								v223.Size = UDim2.fromOffset(1, 1)
								v223.Position = UDim2.fromOffset(0, 0)
								v215.active = nil
							end
							v215.visual = false
						end
						if not v215.visual then
							continue
						end
						v_u_210(p211, v215, v222)
					else
						if v215.active then
							v219 = v215.active
							v219.ImageTransparency = 0.999
							v219.Size = UDim2.fromOffset(1, 1)
							v219.Position = UDim2.fromOffset(0, 0)
							v215.active = nil
						end
						if v215.playing then
							v215.voice:Stop()
							v215.playing = nil
						end
						v215.at = nil
						v215.visual = nil
					end
				end
			end
		end
	end
end
return v_u_1
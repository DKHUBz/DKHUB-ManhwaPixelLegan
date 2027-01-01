-- Path : ReplicatedStorage.ManhwaPixel.ValorFX
local v_u_1 = table.clone(require(script.Parent.ValorFrames))
local v_u_2 = {}
for v3, v4 in ipairs(require(script.Parent.HunterDuoFrames)) do
	v_u_1[18 + v3] = v4
end
local v_u_5 = require(script.Parent.SpriteCrops)
local v_u_6 = require(script.Parent.GameData)
local v_u_7 = require(script.Parent.TeamUps)
local v_u_8 = game:GetService("ContentProvider")
local v_u_9 = game:GetService("RunService"):IsClient()
local v_u_10 = require(script.Parent.SheetQueue).Pages
local v_u_11 = {
	["jongin"] = 1,
	["gunhee"] = 5,
	["thomas"] = 9,
	["blade"] = 19,
	["beast"] = 23,
	["bloodwing"] = 35,
	["dongsoo"] = 39,
	["artisan"] = 47,
	["lloyd"] = 51,
	["cheon"] = 59,
	["chung"] = 63,
	["gongja"] = 71,
	["hansoo"] = 79,
	["jooheon"] = 87,
	["irene"] = 91,
	["chloe"] = 99,
	["desir"] = 103,
	["evan"] = 107,
	["endorsi"] = 111,
	["ran"] = 115,
	["hwaryun"] = 119,
	["johan"] = 123,
	["minbyung"] = 127
}
local v_u_12 = {
	["relicPair"] = { "jooheon", "irene", 95 },
	["retries"] = { "gongja", "regressor", 75 },
	["iron"] = { "hansoo", "bulwark", 83 },
	["blades"] = { "cheon", "chung", 67 },
	["forges"] = { "artisan", "lloyd", 55 },
	["frontier"] = { "shadow", "blade", 27 },
	["commission"] = { "blade", "jongin", 29 },
	["association"] = {
		"gunhee",
		"jongin",
		31,
		"blade"
	},
	["frontline"] = { "beast", "jongin", 33 },
	["blood"] = { "bloodwing", "beast", 43 },
	["scavenger"] = { "thomas", "dongsoo", 45 },
	["rulers"] = { "thomas", "gunhee", 17 }
}
function v_u_2.Supports(p13) -- name: Supports
	-- upvalues: (copy) v_u_11
	return v_u_11[p13] ~= nil
end
function v_u_2.Duet(p14) -- name: Duet
	-- upvalues: (copy) v_u_12
	return v_u_12[p14] ~= nil
end
function v_u_2.RelicHit(p15, p16, p17, p18) -- name: RelicHit
	local v19 = p15.valor
	if v19 then
		v19 = p15.valor[p16.id]
	end
	local v20 = p15.unitMap[p17]
	if v19 and (v19.visual and (v19.at and (v19.i == 92 or v19.i == 94))) and (v20 and (v20.side ~= p16.side and (p17 ~= v19.target and p15.c.p.settings.fx))) then
		local v21 = p18 - v19.at - 0.62
		if math.abs(v21) <= 0.15 then
			v19.shards = v19.shards or {}
			if not v19.shards[p17] then
				local v22 = Instance.new("ImageLabel")
				v22.Name = "RelicFracture"
				v22.AnchorPoint = Vector2.new(0.5, 0.5)
				v22.BackgroundTransparency = 1
				v22.ResampleMode = Enum.ResamplerMode.Pixelated
				v22.Visible = false
				v22.ZIndex = 61
				v22.Parent = p15.effects
				v19.shards[p17] = v22
			end
		end
	end
end
local v_u_23 = require(script.Parent.HunterDuoArt).duo437
local function v_u_37(p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34) -- name: layer437
	local v35 = p25.aux437
	local v36 = v35[p26]
	if not v36 then
		v36 = Instance.new("ImageLabel")
		v36.Name = "Contact437"
		v36.BackgroundTransparency = 1
		v36.ZIndex = 61
		v36.AnchorPoint = Vector2.new(0.5, 0.5)
		v36.ResampleMode = Enum.ResamplerMode.Pixelated
		v36.Parent = p24.effects
		v35[p26] = v36
	end
	v36.Image = p27
	v36.ImageRectOffset = p28
	v36.ImageRectSize = p29
	v36.Position = UDim2.fromOffset(math.round(p30), (math.round(p31)))
	v36.Size = UDim2.fromOffset(math.round(p32), (math.round(p33)))
	v36.ImageTransparency = math.clamp(p34, 0, 1)
	v36.Visible = true
	return v36
end
function v_u_2.Kick437(p38, p39, p40, p41) -- name: Kick437
	-- upvalues: (copy) v_u_1
	local v42 = p38.valor
	if v42 then
		v42 = p38.valor[p39.id]
	end
	if v42 and (v42.at and (v42.i == 124 or v42.i == 126)) then
		local v43 = p38.unitMap[p40]
		if v43 and v43.side ~= p39.side then
			local v44 = v_u_1[v42.i].contacts
			local v45 = p41 - v42.at
			for v46, v47 in ipairs(v44) do
				local v48 = v45 - v47
				if math.abs(v48) >= 0.095 then
					continue
				end
				v42.impacts437 = v42.impacts437 or {}
				local v49 = v42.impacts437[v46] or {}
				v42.impacts437[v46] = v49
				if not table.find(v49, p40) then
					table.insert(v49, p40)
				end
				if #v49 == 1 then
					v42.target = p40
					local v50, v51 = p38:Point(p40, true)
					v42.tx = v50
					v42.ty = v51
				end
				return
			end
		end
	else
		return
	end
end
local function v_u_115(p52, p53, p54, p55, p56, p57, p58, p59, p60) -- name: project437
	-- upvalues: (copy) v_u_37, (copy) v_u_1, (copy) v_u_23
	local v61 = p53.i
	p53.aux437 = p53.aux437 or {}
	for _, v62 in pairs(p53.aux437) do
		v62.Visible = false
	end
	local v63 = p53.who[1]
	if v61 < 127 then
		if v61 == 124 or v61 == 126 then
			local v64 = p53.impacts437
			if v61 == 126 and (v64 and (v64[3] and (p55 >= 1.02 and p55 < 1.36))) then
				for v65 = 2, #v64[3] do
					local v66 = v64[3][v65]
					local v67 = p52.unitMap[v66]
					local v68, v69
					if v67 then
						v68, v69 = p52.c:Position(v67)
					else
						v69 = nil
						v68 = nil
					end
					if not v68 then
						continue
					end
					local v70 = v_u_37
					local v71 = p54.Image
					local v72 = Vector2.new
					local v73 = p56 % 3 * 324 + 2 + 184 + (p57 < 0 and 96 or 0)
					local v74 = p56 % 18 / 3
					v70(p52, p53, v66, v71, v72(v73, math.floor(v74) * 170 + 2 + 72), Vector2.new(p57 * 96, 94), v68, v69 - 78 * p58, 192 * p58, 188 * p58, p54.ImageTransparency)
				end
			end
		end
	else
		local v75 = v61 % 2 == 0
		local v76 = v_u_1[v61].contact
		local v77 = p56 % 3 * 324 + 2
		local v78 = p56 % 18 / 3
		local v79 = math.floor(v78) * 170 + 2
		local v80 = p54.ImageTransparency
		p54.ImageRectSize = Vector2.new(p57 * 150, 166)
		p54.ImageRectOffset = Vector2.new(v77 + (p57 < 0 and 150 or 0), v79)
		local v81 = UDim2.fromOffset
		local v82 = 300 * p58
		local v83 = math.round(v82)
		local v84 = 332 * p58
		p54.Size = v81(v83, (math.round(v84)))
		local v85 = UDim2.fromOffset
		local v86 = p59 + p57 * 8 * p58
		local v87 = math.round(v86)
		local v88 = p60 - 89 * p58
		p54.Position = v85(v87, (math.round(v88)))
		local v89 = v75 and 0.272 or 0.166
		local v90 = (p55 - v76 + v89) / (v89 + 0.14)
		local v91 = p52.valorPoses[v63]
		local v92 = v91.x + p57 * (v75 and 47 or 67) * p58
		local v93 = v91.y - (v75 and 106 or 70) * p58
		for v94, v95 in pairs(p52.unitMap) do
			if v95.side ~= p53.side or (v95.hp <= 0 or not v75 and v94 ~= p53.target) then
				continue
			end
			local v96, v97
			if v94 == v63 then
				v96 = p60
				v97 = p59
			else
				v97, v96 = p52:Point(v94, true)
			end
			v_u_37(p52, p53, v94, p54.Image, Vector2.new(v77 + 150 + (p57 < 0 and 170 or 0), v79), Vector2.new(p57 * 170, 166), v97 + p57 * 20 * p58, v96 - 89 * p58, 340 * p58, 332 * p58, v80)
			if v90 <= 0 or (v90 >= 1 or v94 == v63) then
				continue
			end
			local v98 = v97 - v92
			local v99 = v96 - 65 * p58 - v93
			local v100 = v98 * v98 + v99 * v99
			local v101 = math.sqrt(v100)
			if v101 <= 25 then
				continue
			end
			local v102 = v101 * 0.57
			local v103 = (v75 and 124 or 53) * p58
			local v104 = math.min(v102, v103)
			local v105 = (v97 + v92) * 0.5
			local v106 = (v96 - 65 * p58 + v93) * 0.5
			local v107 = v98 < 0 and -1 or 1
			local v108 = v90 * 8
			local v109 = math.floor(v108)
			local v110 = math.clamp(v109, 1, 7)
			local v111 = v_u_37(p52, p53, "arc" .. v94, v_u_23, Vector2.new(v110 * 128 + 4 + (v107 < 0 and 120 or 0), 516 + (v61 > 128 and 128 or 0)), Vector2.new(120 * v107, 120), v105 + v107 * v99 / v101 * v104 * 0.56, v106 - v107 * v98 / v101 * v104 * 0.56, v101 * 1.09, v104 * 1.62, v80 + 0.05)
			local v112 = v107 * v99
			local v113 = v107 * v98
			local v114 = math.atan2(v112, v113)
			v111.Rotation = math.deg(v114)
		end
	end
end
local function v_u_122(p116, p117, p118) -- name: done437
	if p117.i ~= 124 and p117.i ~= 126 or p118 < 0.575 then
		return false
	end
	if p117.impacts437 and p117.impacts437[2] then
		return false
	end
	local v119 = p117.impacts437 and p117.impacts437[1] and p117.impacts437[1][1] or p117.initial437
	for v120, v121 in pairs(p116.unitMap) do
		if v120 == v119 or (v121.side == p117.side or (v121.hp or 0) <= 0) then
			continue
		end
		return false
	end
	return true
end
local function v_u_128(p123) -- name: stop
	p123.initial437 = nil
	p123.impacts437 = nil
	if p123.aux437 then
		for _, v124 in pairs(p123.aux437) do
			v124:Destroy()
		end
	end
	p123.aux437 = nil
	if p123.shards then
		for _, v125 in pairs(p123.shards) do
			v125:Destroy()
		end
		p123.shards = nil
	end
	p123.frontPass = nil
	if p123.front then
		for _, v126 in pairs(p123.front) do
			v126.Visible = false
		end
	end
	if p123.active then
		local v127 = p123.active
		v127.ImageTransparency = 0.999
		v127.Size = UDim2.fromOffset(1, 1)
		v127.Position = UDim2.fromOffset(0, 0)
		p123.active = nil
	end
	if p123.playing then
		p123.voice:Stop()
		p123.playing = nil
	end
	p123.at = nil
	p123.visual = nil
end
local function v_u_136(p129) -- name: freeArt
	if p129.aux437 then
		for _, v130 in pairs(p129.aux437) do
			v130:Destroy()
		end
	end
	p129.aux437 = nil
	if p129.shards then
		for _, v131 in pairs(p129.shards) do
			v131:Destroy()
		end
		p129.shards = nil
	end
	if p129.front then
		for _, v132 in pairs(p129.front) do
			v132:Destroy()
		end
		p129.front = nil
	end
	p129.visual = nil
	p129.active = nil
	p129.lazyUlt = nil
	if p129.hammerProbe then
		p129.hammerProbe:Destroy()
		p129.hammerProbe = nil
	end
	for _, v133 in pairs(p129.sheets) do
		for _, v134 in ipairs(v133) do
			v134:Destroy()
		end
	end
	local v135 = p129.sheets
	table.clear(v135)
end
local v_u_137 = require(script.Parent.HunterDuoArt).spireVeil
local function v_u_140(p138) -- name: dropGuide
	if p138.image then
		p138.image:Destroy()
	end
	if p138.dots then
		for _, v139 in ipairs(p138.dots) do
			v139:Destroy()
		end
	end
	if p138.voice then
		p138.voice:Destroy()
	end
end
local function v_u_149(p141, p142, p143, p144, p145, p146, p147, p148) -- name: tile
	-- upvalues: (copy) v_u_137
	if not p142 then
		p142 = Instance.new("ImageLabel")
		p142.Name = "Guide435"
		p142.BackgroundTransparency = 1
		p142.AnchorPoint = Vector2.new(0.5, 0.5)
		p142.Image = v_u_137
		p142.ZIndex = 63
		p142.ResampleMode = Enum.ResamplerMode.Pixelated
		p142.ImageRectSize = Vector2.new(120, 120)
		p142.Parent = p141.effects
	end
	p142.ImageRectOffset = Vector2.new(4 + 128 * p143, 516 + 128 * p144)
	p142.Position = UDim2.fromOffset(math.round(p145), (math.round(p146)))
	p142.Size = UDim2.fromOffset(p147, p147)
	p142.ImageTransparency = 1 - p148
	p142.Visible = p148 > 0
	return p142
end
local function v_u_160(p150, p151, p152, p153) -- name: guideSound
	-- upvalues: (copy) v_u_1
	local v154 = p150.valor
	if v154 then
		v154 = p150.valor[p151.source]
	end
	local v155 = p150.c.audio
	if v154 and (v154.baseVoice and (v154.baseVoice.IsReady and (p150.c.p.settings.sfx ~= false and (v155.master and v155.root)))) then
		local v156 = v_u_1[119].bank
		local v157 = Instance.new("AudioPlayer")
		v157.Name = "GuideChime435"
		v157.Volume = 0
		v157.Asset = v156
		v157.Parent = v155.root
		local v158 = Instance.new("Wire")
		v158.SourceInstance = v157
		v158.TargetInstance = v155.master
		v158.Parent = v157
		v157.PlaybackRegion = NumberRange.new(p152, p152 + 0.72)
		v157.TimePosition = p152
		v157.Volume = v155.muted and 0 or (p150.c.p.settings.sfxVolume or 8) * 0.038
		local v159 = p150.packet and p150.packet.speed or 1
		v157.PlaybackSpeed = math.clamp(v159, 0.5, 3)
		if p151.voice then
			p151.voice:Destroy()
		end
		p151.voice = v157
		p151.soundAt = p153
		v157:Play()
	end
end
function v_u_2.GuideEvent(p161, p162, p163, p164) -- name: GuideEvent
	-- upvalues: (copy) v_u_140, (copy) v_u_160
	local v165 = p161.guideFX
	if p162.kind == "wave" then
		if p161.guideFX then
			for _, v166 in pairs(p161.guideFX) do
				v_u_140(v166)
			end
			p161.guideFX = nil
		end
		return
	elseif p162.kind == "death" then
		local v167
		if v165 then
			v167 = v165[p162.t]
		else
			v167 = v165
		end
		if v167 then
			v165[p162.t] = nil
			if v167.awake and (v167.expires > p162.time and (p161.packet and p161.packet.units)) then
				for _, v168 in ipairs(p161.packet.units) do
					if v168.id == p162.t or (v168.side ~= v167.side or v168.hp <= 0) then
						continue
					end
					if v165[v168.id] then
						v_u_140(v165[v168.id])
					end
					local v169, v170 = p161:Point(p162.t)
					v167.x = v169
					v167.y = v170
					v167.moved = p162.time
					v165[v168.id] = v167
					v_u_160(p161, v167, 21, p162.time)
					return
				end
			end
			v_u_140(v167)
		end
	elseif p163 and (p163.key == "hwaryun" and (not p163.look and (not p163.copiedKey and p164))) then
		local v171 = p162.kind == "heal" and p162.skillContact
		if v171 then
			if (p162.n or 0) > 0 then
				v171 = p164.side == p163.side
			else
				v171 = false
			end
		end
		local v172 = p162.kind == "skill_contact" and not p162.normal
		if v172 then
			v172 = p164.side ~= p163.side
		end
		if v171 or v172 then
			if not v165 then
				v165 = {}
				p161.guideFX = v165
			end
			local v173 = v171 and "heal:" .. p163.id or p164.id
			if v165[v173] then
				v_u_140(v165[v173])
			end
			local v174 = {
				["source"] = p163.id,
				["at"] = p162.time,
				["expires"] = p162.time + (v171 and 0.74 or 5),
				["side"] = p164.side,
				["awake"] = p163.awake,
				["heal"] = v171 and p164.id or nil
			}
			v165[v173] = v174
			if v171 then
				local v175, v176 = p161:Point(p163.id)
				v174.x = v175
				v174.y = v176
				for v177, v178 in pairs(v165) do
					if v178.source ~= p163.id or (v178.heal or v178.expires <= p162.time) then
						continue
					end
					local v179, v180 = p161:Point(v177)
					v174.x = v179
					v174.y = v180
				end
				v_u_160(p161, v174, 20, p162.time)
			end
		end
	else
		return
	end
end
local function v_u_224(p181, p182, p183) -- name: guideStep
	-- upvalues: (copy) v_u_140, (copy) v_u_149
	if not p181.guideFX then
		return
	end
	local v184 = p181.packet
	if v184 and (v184.done and v184.time + 1 <= p182) then
		if p181.guideFX then
			for _, v185 in pairs(p181.guideFX) do
				v_u_140(v185)
			end
			p181.guideFX = nil
		end
		return
	end
	for v186, v187 in pairs(p181.guideFX) do
		local v188 = v187.heal or v186
		local v189 = p181.unitMap[v188]
		if v189 and v187.expires > p182 then
			if v187.voice then
				if p182 - v187.soundAt >= 0.72 or p181.c.p.settings.sfx == false then
					v187.voice:Destroy()
					v187.voice = nil
				else
					local v190 = v187.voice
					local v191
					if v184 and v184.paused then
						v191 = 0
					else
						local v192 = v184 and (v184.speed or 1) or 1
						v191 = math.clamp(v192, 0.5, 3)
					end
					v190.PlaybackSpeed = v191
					v187.voice.Volume = p181.c.audio.muted and 0 or (p181.c.p.settings.sfxVolume or 8) * 0.038
				end
			end
			local v193, v194 = p181:Point(v188)
			local v195 = p182 - v187.at
			local v196
			if p183 then
				if v189.hp > 0 then
					v196 = v195 >= 0
				else
					v196 = false
				end
			else
				v196 = p183
			end
			local v197 = (p182 - (v187.moved or v187.at)) / (v187.heal and 0.26 or 0.4)
			local v198 = math.clamp(v197, 0, 1)
			if v187.x and (v196 and v198 < 1) then
				v187.dots = v187.dots or {}
				for v199 = 1, 6 do
					local v200 = v198 - v199 * 0.055
					local v201 = math.max(0, v200)
					local v202 = v187.x + (v193 - v187.x) * v201
					local v203 = v187.y + (v194 - v187.y) * v201
					local v204 = 3.141592653589793 * v201
					local v205 = v203 + math.sin(v204) * (v187.heal and 48 or -74)
					local v206 = v187.dots
					local v207 = v_u_149
					local v208 = v187.dots[v199]
					local v209 = v187.heal and 1 or 0
					local v210 = 83 - v199 * 7
					v206[v199] = v207(p181, v208, v209, 2, v202, v205, math.floor(v210), v201 == 0 and 0 or 1 - v199 * 0.1)
				end
				if not v187.heal then
					local v211 = v187.x + (v193 - v187.x) * v198
					local v212 = v187.y + (v194 - v187.y) * v198
					local v213 = 3.141592653589793 * v198
					local v214 = v212 + math.sin(v213) * (v187.heal and 48 or -74)
					local v215 = v211
					local v216 = v214
					v194 = v216
					v193 = v215
				end
			elseif v187.dots then
				for _, v217 in ipairs(v187.dots) do
					v217.Visible = false
				end
			end
			if v196 and (v187.heal and v195 >= 0.08 or not v187.heal and v195 >= 0.17) then
				local v218, v219, v220, v221
				if v187.heal then
					local v222 = (v195 - 0.08) * 12
					local v223 = math.floor(v222)
					v218 = math.clamp(v223, 0, 7)
					if v218 then
						v219 = (v187.expires - p182) * 6
						v220 = math.min(1, v219)
						v187.image = v_u_149(p181, v187.image, v218, v187.heal and 1 or 0, v193, v194, v187.heal and 144 or 124, v220)
					else
						v221 = v195 * 9
						v218 = math.floor(v221) % 8
						v219 = (v187.expires - p182) * 6
						v220 = math.min(1, v219)
						v187.image = v_u_149(p181, v187.image, v218, v187.heal and 1 or 0, v193, v194, v187.heal and 144 or 124, v220)
					end
				else
					v221 = v195 * 9
					v218 = math.floor(v221) % 8
					v219 = (v187.expires - p182) * 6
					v220 = math.min(1, v219)
					v187.image = v_u_149(p181, v187.image, v218, v187.heal and 1 or 0, v193, v194, v187.heal and 144 or 124, v220)
				end
			else
				if not v187.image then
					continue
				end
				v187.image.Visible = false
			end
		else
			v_u_140(v187)
			p181.guideFX[v186] = nil
		end
	end
end
function v_u_2.Clear(p225) -- name: Clear
	-- upvalues: (copy) v_u_140, (copy) v_u_128, (copy) v_u_136
	if p225.guideFX then
		for _, v226 in pairs(p225.guideFX) do
			v_u_140(v226)
		end
		p225.guideFX = nil
	end
	if p225.valor then
		for _, v227 in pairs(p225.valor) do
			v_u_128(v227)
			v_u_136(v227)
			if v227.baseVoice then
				v227.baseVoice:Destroy()
				v227.baseVoice = nil
			end
			if v227.ultVoice then
				v227.ultVoice:Destroy()
				v227.ultVoice = nil
			end
			v227.voice = nil
			v227.playing = nil
		end
	end
	p225.valor = nil
	p225.valorPoses = nil
	p225.valorCache = nil
	p225.valorPull = nil
	p225.valorLift = nil
end
local function v_u_256(p_u_228, p_u_229, p230, p231, p232) -- name: get
	-- upvalues: (copy) v_u_128, (copy) v_u_136, (copy) v_u_1, (copy) v_u_10, (copy) v_u_9, (copy) v_u_8
	local v233 = p_u_228.c.p.settings
	local v234
	if v233.sfx == false then
		v234 = false
	else
		v234 = (v233.sfxVolume or 8) > 0
	end
	local v_u_235 = p_u_228.valor
	if not v_u_235 then
		v_u_235 = {}
		p_u_228.valor = v_u_235
	end
	local v_u_236 = v_u_235[p_u_229]
	if v_u_236 and (v_u_236.row ~= p230 or (v_u_236.side ~= p232 or (v_u_236.who[1] ~= p231[1] or (v_u_236.who[2] ~= p231[2] or v_u_236.who[3] ~= p231[3])))) then
		local v237 = v_u_236
		v_u_128(v237)
		v_u_136(v237)
		if v237.baseVoice then
			v237.baseVoice:Destroy()
			v237.baseVoice = nil
		end
		if v237.ultVoice then
			v237.ultVoice:Destroy()
			v237.ultVoice = nil
		end
		v237.voice = nil
		v237.playing = nil
		v_u_235[p_u_229] = nil
		v_u_236 = nil
	end
	if v234 or v233.fx then
		if not v_u_236 then
			v_u_236 = {
				["who"] = p231,
				["row"] = p230,
				["side"] = p232,
				["sheets"] = {},
				["team"] = p231.link ~= nil,
				["link"] = p231.link
			}
			v_u_235[p_u_229] = v_u_236
		end
		if v233.fx or not next(v_u_236.sheets) then
			if v233.fx and not next(v_u_236.sheets) then
				local v_u_238 = {}
				for v239 = p230, p230 + (v_u_236.team and 0 or 1) do
					local v240 = {}
					v_u_236.sheets[v239] = v240
					for v241 in ipairs(v_u_1[v239].images) do
						local v242 = Instance.new("ImageLabel")
						v242.Name = "Valor_" .. p232 .. "_" .. v239 .. "_" .. v241
						v242.BackgroundTransparency = 1
						v242.AnchorPoint = Vector2.new(0.5, 0.5)
						v242.ResampleMode = Enum.ResamplerMode.Pixelated
						v242.ImageRectSize = Vector2.new(320, 166)
						v242.ImageRectOffset = Vector2.new(2, 2)
						v242.ZIndex = v_u_236.team and 62 or 61
						v242.ImageTransparency = 0.999
						v242.Size = UDim2.fromOffset(1, 1)
						v242.Position = UDim2.fromOffset(0, 0)
						v242.Parent = p_u_228.effects
						table.insert(v240, v242)
					end
					if p230 < v239 and p232 ~= 1 then
						v_u_236.lazyUlt = { v240, v_u_1[v239].images }
					else
						v_u_10(v240, v_u_1[v239].images, v239 == p230)
					end
				end
				if p230 == 11 or (p230 == 18 or p230 == 46) then
					local v243 = Instance.new("ImageLabel")
					v243.Name = "ValorHammer"
					v243.BackgroundTransparency = 1
					v243.Image = v_u_1.hammer
					v243.ImageTransparency = 0.999
					v243.Size = UDim2.fromOffset(1, 1)
					v243.Position = UDim2.fromOffset(0, 0)
					v243.Parent = p_u_228.effects
					v_u_236.hammerProbe = v243
					table.insert(v_u_238, v243)
				end
				if v_u_9 and v_u_238[1] then
					task.defer(function()
						-- upvalues: (copy) p_u_228, (ref) v_u_235, (copy) p_u_229, (ref) v_u_236, (copy) v_u_238, (ref) v_u_8
						if p_u_228.valor == v_u_235 and (v_u_235[p_u_229] == v_u_236 and v_u_238[1].Parent) then
							local function v244()
								-- upvalues: (ref) v_u_8, (ref) v_u_238
								v_u_8:PreloadAsync(v_u_238)
							end
							pcall(v244)
						end
					end)
				end
			end
		else
			v_u_136(v_u_236)
		end
		if v_u_236.lazyUlt then
			local v245 = p_u_228.unitMap[p231[1]]
			if v245 and (v245.energy or 0) >= 45 then
				v_u_10(v_u_236.lazyUlt[1], v_u_236.lazyUlt[2], true)
				v_u_236.lazyUlt = nil
			end
		end
		if not v234 and v_u_236.voice then
			if v_u_236.baseVoice then
				v_u_236.baseVoice:Destroy()
				v_u_236.baseVoice = nil
			end
			if v_u_236.ultVoice then
				v_u_236.ultVoice:Destroy()
				v_u_236.ultVoice = nil
			end
			v_u_236.voice = nil
			v_u_236.playing = nil
		end
		local v246 = p_u_228.c.audio
		if v234 and (not v_u_236.baseVoice and (v246 and (v246.root and v246.master))) then
			local v247 = "ValorCue_" .. p232 .. "_" .. p230
			local v248 = v_u_1[p230].bank or v_u_1.voice
			local v249 = Instance.new("AudioPlayer")
			v249.Name = v247
			v249.Volume = 0
			v249.Asset = v248
			v249.Parent = v246.root
			local v250 = Instance.new("Wire")
			v250.SourceInstance = v249
			v250.TargetInstance = v246.master
			v250.Parent = v249
			v_u_236.baseVoice = v249
			v_u_236.voice = v_u_236.baseVoice
			local v251 = not v_u_236.team
			if v251 then
				v251 = v_u_1[p230 + 1]
			end
			if v251 and v251.cueAsset then
				local v252 = v247 .. "_Ult"
				local v253 = v251.cueAsset
				local v254 = Instance.new("AudioPlayer")
				v254.Name = v252
				v254.Volume = 0
				v254.Asset = v253
				v254.Parent = v246.root
				local v255 = Instance.new("Wire")
				v255.SourceInstance = v254
				v255.TargetInstance = v246.master
				v255.Parent = v254
				v_u_236.ultVoice = v254
			end
		end
		return v_u_236
	end
	if v_u_236 then
		v_u_128(v_u_236)
		v_u_136(v_u_236)
		if v_u_236.baseVoice then
			v_u_236.baseVoice:Destroy()
			v_u_236.baseVoice = nil
		end
		if v_u_236.ultVoice then
			v_u_236.ultVoice:Destroy()
			v_u_236.ultVoice = nil
		end
		v_u_236.voice = nil
		v_u_236.playing = nil
		v_u_235[p_u_229] = nil
	end
end
local function v_u_266(p257, p258) -- name: team
	-- upvalues: (copy) v_u_12
	local v259 = v_u_12[p258.link]
	if v259 then
		local v260 = p257.unitMap[p258[1]]
		local v261 = p257.unitMap[p258[2]]
		local v262 = v260 and v260.key and not (v260.copiedKey or v260.look or (v260.summoned or v260.arenaNPC))
		if v262 then
			v262 = (v260.hp or 0) > 0
		end
		if v262 then
			local v263 = v261 and v261.key and not (v261.copiedKey or v261.look or (v261.summoned or v261.arenaNPC))
			if v263 then
				v263 = (v261.hp or 0) > 0
			end
			if v263 and (v260.side == v261.side and (v260.key == v259[1] and v261.key == v259[2])) then
				if v260.teamUp and v260.teamUp ~= p258.link or v261.teamUp and v261.teamUp ~= p258.link then
					return
				else
					local v264 = p258[3]
					if v264 then
						v264 = p257.unitMap[p258[3]]
					end
					if v259[4] then
						local v265 = v264 and v264.key and not (v264.copiedKey or v264.look or (v264.summoned or v264.arenaNPC))
						if v265 then
							v265 = (v264.hp or 0) > 0
						end
						if not v265 or (v264.side ~= v260.side or (v264.key ~= v259[4] or v264.teamUp and v264.teamUp ~= p258.link)) then
							return
						end
					end
					if (p258.link == "forges" or (p258.link == "blades" or (p258.link == "iron" or (p258.link == "retries" or p258.link == "relicPair")))) and (v260.awake and true or false) ~= (v261.awake and true or false) then
						return v259[3] + (v260.awake and 2 or 3)
					else
						return v259[3] + (v260.awake and (v261.awake and (not v259[4] or v264.awake)) and 1 or 0)
					end
				end
			end
		end
	end
end
function v_u_2.Warm(p267) -- name: Warm
	-- upvalues: (copy) v_u_11, (copy) v_u_256, (copy) v_u_12, (copy) v_u_7, (copy) v_u_266, (copy) v_u_128, (copy) v_u_136
	if not p267.valor then
		local v268 = false
		for _, v269 in pairs(p267.unitMap) do
			local v270 = v269 and v269.key and not (v269.copiedKey or v269.look or (v269.summoned or v269.arenaNPC))
			if v270 then
				v270 = (v269.hp or 0) > 0
			end
			local v271
			if v270 and v_u_11[v269.key] then
				v271 = v_u_11[v269.key] + (v269.awake and 2 or 0)
			else
				v271 = nil
			end
			if not v271 then
				continue
			end
			v268 = true
		end
		if not v268 then
			return
		end
	end
	local v272 = {}
	local v273 = {}
	for _, v274 in pairs(p267.unitMap) do
		local v275 = v274 and v274.key and not (v274.copiedKey or v274.look or (v274.summoned or v274.arenaNPC))
		if v275 then
			v275 = (v274.hp or 0) > 0
		end
		local v276
		if v275 and v_u_11[v274.key] then
			v276 = v_u_11[v274.key] + (v274.awake and 2 or 0)
		else
			v276 = nil
		end
		if v276 then
			v272[v274.id] = v_u_256(p267, v274.id, v276, { v274.id }, v274.side)
		end
		if not v274.key or (v274.summoned or v274.arenaNPC) then
			continue
		end
		local v277 = v273[v274.side]
		if not v277 then
			v277 = {
				["keys"] = {},
				["ids"] = {}
			}
			v273[v274.side] = v277
		end
		local v278 = v277.keys
		local v279 = v274.key
		table.insert(v278, v279)
		v277.ids[v274.key] = v274.id
		if not v_u_11[v274.key] then
			continue
		end
		v277.hasValor = true
	end
	for v280, v281 in pairs(v273) do
		if not v281.hasValor then
			continue
		end
		local v282 = nil
		for v283, v284 in pairs(v_u_12) do
			local v285 = p267.unitMap[v281.ids[v284[1]]]
			local v286
			if v285 then
				v286 = v285.teamUp
			else
				v286 = v285
			end
			if v285 and not v286 then
				v282 = v282 or v_u_7.Resolve(v281.keys)
				v286 = v282[v285.key]
				if v286 then
					v286 = v282[v285.key].id
				end
			end
			if v286 ~= v283 then
				continue
			end
			local v287 = {}
			local v288 = v281.ids[v284[1]]
			local v289 = v281.ids[v284[2]]
			local v290 = v284[4]
			if v290 then
				v290 = v281.ids[v284[4]]
			end
			__set_list(v287, 1, {v288, v289, v290})
			v287.link = v283
			local v291 = v_u_266(p267, v287)
			if not v291 then
				continue
			end
			local v292 = "valor/" .. v280 .. "/" .. v283
			v272[v292] = v_u_256(p267, v292, v291, v287, v280)
		end
	end
	if p267.valor then
		for v293, v294 in pairs(p267.valor) do
			if v272[v293] == v294 then
				continue
			end
			v_u_128(v294)
			v_u_136(v294)
			if v294.baseVoice then
				v294.baseVoice:Destroy()
				v294.baseVoice = nil
			end
			if v294.ultVoice then
				v294.ultVoice:Destroy()
				v294.ultVoice = nil
			end
			v294.voice = nil
			v294.playing = nil
			p267.valor[v293] = nil
		end
	end
end
local function v_u_304(p295, p296, p297) -- name: tune
	local v298 = p295.packet
	local v299
	if v298 and v298.paused then
		v299 = 0
	else
		local v300 = v298 and v298.speed or 1
		v299 = math.clamp(v300, 0.5, 3)
	end
	local v301 = p296.voice
	v301.Volume = p295.c.audio.muted and 0 or (p295.c.p.settings.sfxVolume or 8) * 0.038
	if p296.playing and p296.rate == v299 then
		if v299 > 0 and p296.nextCheck <= p297 then
			p296.nextCheck = p297 + 0.16
			local v302 = (v301.TimePosition - p296.offset - p297) / v299 * 2
			local v303 = v299 * (1 - math.clamp(v302, -0.1, 0.15))
			v301.PlaybackSpeed = math.clamp(v303, 0.25, 3)
		end
	else
		v301.PlaybackSpeed = v299
		p296.rate = v299
		p296.nextCheck = p297 + 0.18
	end
end
local function v_u_307(p305) -- name: ready
	if not p305 then
		return false
	end
	for _, v306 in ipairs(p305) do
		if v306.Image ~= "" and v306.IsLoaded then
			continue
		end
		return false
	end
	return true
end
local function v_u_326(p308, p309, p310, p311, p312, p313) -- name: play
	-- upvalues: (copy) v_u_1, (copy) v_u_128, (copy) v_u_307, (copy) v_u_122, (copy) v_u_304
	if p309 and p312 then
		local v314 = v_u_1[p310]
		local v315 = p308.clock - p311
		local v316 = math.max(0, v315)
		local v317 = p313 == 1 and 0.48 or (p313 == 2 and v314.duration - 0.48 or v314.duration)
		if v317 <= v316 or p309.at and p311 < p309.at then
			return false, false
		elseif p309.at == p311 and (p309.i == p310 and p309.part == p313) then
			return p309.visual == true, p309.playing == true
		else
			v_u_128(p309)
			local v318 = p308.c.p.settings
			local v319 = v318.fx
			if v319 then
				v319 = v_u_307(p309.sheets[p310])
			end
			local v320 = v314.cueAsset and p309.ultVoice
			if v320 then
				v320 = p309.ultVoice.IsReady
			end
			p309.voice = v320 and p309.ultVoice or p309.baseVoice
			local v321 = p309.voice and p309.voice.IsReady
			if v321 then
				if v318.sfx == false then
					v321 = false
				else
					v321 = v316 < v317 - 0.035
				end
			end
			if v318.fx and not v319 then
				return false, false
			elseif v319 or v321 then
				p309.initial437 = p312
				p309.at = p311
				p309.i = p310
				p309.duration = v317
				p309.part = p313
				p309.target = p312
				local v322, v323 = p308:Point(p312, true)
				p309.tx = v322
				p309.ty = v323
				p309.visual = v319
				if v_u_122(p308, p309, v316) then
					v_u_128(p309)
					return v319 == true, v321 == true
				else
					if v321 then
						local v324 = v320 and v314.cueStart or (v314.offset or (p310 - 1) * 2.5) + (p313 == 2 and 0.48 or 0)
						p309.offset = v324
						local v325 = p309.voice
						v325:Stop()
						p309.audioEnd = v320 and v314.cueLength or (p313 == 1 and 0.48 or (p313 == 2 and 1.52 or 2))
						v325.PlaybackRegion = NumberRange.new(v324, v324 + p309.audioEnd)
						v325.TimePosition = v324 + v316
						v_u_304(p308, p309, v316)
						v325:Play()
						p309.playing = true
					end
					return v319 == true, p309.playing == true
				end
			else
				return false, false
			end
		end
	else
		return false, false
	end
end
function v_u_2.Claim(p327, p328, p329) -- name: Claim
	-- upvalues: (copy) v_u_128
	if not p327.valor then
		return false, false
	end
	for _, v330 in pairs(p327.valor) do
		if not v330.team or (not v330.at or v330.who[1] ~= p328 and (v330.who[2] ~= p328 and v330.who[3] ~= p328)) or v330.at - 0.00001 > p329 then
			continue
		end
		if p329 < v330.at + v330.duration + (v330.part == 1 and 0.09 or 0) then
			return v330.visual == true, v330.playing == true
		end
		if v330.part ~= 2 or not v330.playing then
			continue
		end
		v_u_128(v330)
	end
	return false, false
end
local function v_u_338(p331, p332) -- name: weakest428
	local v333 = p332.id
	local v334 = (1 / 0)
	for v335, v336 in pairs(p331.unitMap) do
		if v336.side ~= p332.side or ((v336.hp or 0) <= 0 or (v336.maxHp or 0) <= 0) then
			continue
		end
		local v337 = v336.hp / v336.maxHp
		if v337 >= v334 and (v337 ~= v334 or (v336.slot or 99) >= (p331.unitMap[v333].slot or 99)) then
			continue
		end
		v333 = v335
		v334 = v337
	end
	return v333
end
function v_u_2.HealContact(p339, p340, p341, p342, p343) -- name: HealContact
	-- upvalues: (copy) v_u_1
	local v344 = p339.valor
	if v344 then
		v344 = p339.valor[p340.id]
	end
	local v345 = p339.unitMap[p341]
	if v344 and (v344.at and (v344.visual and (v345 and v345.side == p340.side))) and (v344.i >= 99 and v344.i <= 102 or (v344.i >= 107 and v344.i <= 110 or (v344.i == 127 or v344.i == 129))) and v344.i % 2 == 1 == (p343 == true) then
		local v346 = p342 - v344.at - v_u_1[v344.i].contact
		if math.abs(v346) <= 0.14 then
			v344.target = p341
			local v347, v348 = p339:Point(p341, true)
			v344.tx = v347
			v344.ty = v348
			return true
		end
	end
	return false
end
function v_u_2.Begin(p349, p350, p351, p352, p353) -- name: Begin
	-- upvalues: (copy) v_u_11, (copy) v_u_2, (copy) v_u_338, (copy) v_u_256, (copy) v_u_10, (copy) v_u_326
	local v354 = p350 and p350.key and not (p350.copiedKey or p350.look or (p350.summoned or p350.arenaNPC))
	if v354 then
		v354 = (p350.hp or 0) > 0
	end
	local v355
	if v354 and v_u_11[p350.key] then
		v355 = v_u_11[p350.key] + (p350.awake and 2 or 0)
	else
		v355 = nil
	end
	if not (v355 and (p351 and p349.unitMap[p351])) then
		return false, false
	end
	local v356, v357 = v_u_2.Claim(p349, p350.id, p352)
	if v356 or v357 then
		return v356, v357
	end
	if (p350.key == "chloe" or (p350.key == "evan" or p350.key == "minbyung")) and not p353 then
		p351 = v_u_338(p349, p350)
	end
	local v358 = v_u_256(p349, p350.id, v355, { p350.id }, p350.side)
	if p353 and (v358 and v358.lazyUlt) then
		v_u_10(v358.lazyUlt[1], v358.lazyUlt[2], true)
		v358.lazyUlt = nil
	end
	return v_u_326(p349, v358, v355 + (p353 and 1 or 0), p352, p351, nil)
end
function v_u_2.Contact(p359, p360, p361) -- name: Contact
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v362, v363 = v_u_2.Claim(p359, p360.id, p361)
	if v362 or v363 then
		return v362, v363
	end
	local v364 = p359.valor
	if v364 then
		v364 = p359.valor[p360.id]
	end
	if not v364 or (not v364.at or v364.i % 2 == 0) then
		return false, false
	end
	for _, v365 in ipairs(v_u_1[v364.i].contacts) do
		local v366 = p361 - v364.at - v365
		if math.abs(v366) > 0.14 then
			continue
		end
		return v364.visual == true, v364.playing == true
	end
	return false, false
end
function v_u_2.Combo(p367, p368, p369, p370, p371) -- name: Combo
	-- upvalues: (copy) v_u_12, (copy) v_u_266, (copy) v_u_256, (copy) v_u_326, (copy) v_u_128
	local v372 = v_u_12[p368.link]
	if not (v372 and (p369 and (p370 and (p371 and (p369.key and p370.key))))) then
		return false, false
	end
	local v373 = {
		[p369.key] = p369.id,
		[p370.key] = p370.id
	}
	local v374 = p368.third
	if v374 then
		v374 = p367.unitMap[p368.third]
	end
	if v374 and v374.key then
		v373[v374.key] = v374.id
	end
	local v375 = {}
	local v376 = v373[v372[1]]
	local v377 = v373[v372[2]]
	local v378 = v372[4]
	if v378 then
		v378 = v373[v372[4]]
	end
	__set_list(v375, 1, {v376, v377, v378})
	v375.link = p368.link
	local v379 = v_u_266(p367, v375)
	if not v379 then
		return false, false
	end
	local v380, v381 = v_u_326(p367, v_u_256(p367, "valor/" .. p369.side .. "/" .. p368.link, v379, v375, p369.side), v379, p368.time, p371.id, p368.kind == "art_pair" and 1 or 2)
	if v380 or v381 then
		for _, v382 in ipairs(v375) do
			local v383 = p367.valor[v382]
			if not v383 then
				continue
			end
			v_u_128(v383)
		end
	end
	return v380, v381
end
local function v_u_393(p384, p385) -- name: frameAt
	for v386 = 2, #p384 do
		local v387 = p384[v386 - 1]
		local v388 = p384[v386]
		if p385 >= v388[2] then
			continue
		end
		local v389 = v387[1] + (v388[1] - v387[1]) * (p385 - v387[2]) / (v388[2] - v387[2]) + 0.00001
		local v390 = math.floor(v389)
		local v391 = v387[1]
		local v392 = v388[1] - 1
		return math.clamp(v390, v391, v392)
	end
	return p384[#p384][1] - 1
end
local v_u_394 = {
	[1] = {
		["x"] = 47,
		["y"] = 16,
		["w"] = 165,
		["h"] = 226,
		["px"] = 81,
		["py"] = 224
	},
	[6] = {
		["x"] = 289,
		["y"] = 280,
		["w"] = 174,
		["h"] = 217,
		["px"] = 95,
		["py"] = 215
	},
	[11] = {
		["x"] = 538,
		["y"] = 537,
		["w"] = 216,
		["h"] = 216,
		["px"] = 126,
		["py"] = 214
	}
}
local v_u_395 = table.clone(v_u_5.LegacyBulwark[11])
local v396 = v_u_395.w * 162 / 212
v_u_395.w = math.round(v396)
local v_u_397 = {
	["side"] = 2,
	["slot"] = 1
}
local function v_u_554(p398, p399, p400) -- name: place
	-- upvalues: (copy) v_u_1, (copy) v_u_393, (copy) v_u_397, (copy) v_u_6, (copy) v_u_394, (copy) v_u_5, (copy) v_u_395, (copy) v_u_115
	local v401 = v_u_1[p399.i]
	local v402 = p399.part == 2 and p400 + 0.48
	if v402 then
		p400 = v402
	elseif p399.part == 1 then
		p400 = math.min(0.4799, p400) or p400
	end
	local v403 = v_u_393(v401.keys, p400)
	if p399.i >= 87 and p399.i <= 130 then
		p399.frontPass = true
	elseif p399.i >= 71 and p399.i <= 86 then
		p399.frontPass = false
		if p399.team or (p399.i % 2 == 1 or (p399.i == 80 or p399.i == 82)) then
			for _, v404 in ipairs(v401.contacts) do
				if v404 - 0.24 > p400 or p400 > v404 + 0.16 then
					continue
				end
				p399.frontPass = true
			end
		end
	end
	local v405 = p399.sheets[p399.i]
	local v406 = v403 / 18
	local v407 = v405[math.floor(v406) + 1]
	if p399.active ~= v407 then
		if p399.active then
			local v408 = p399.active
			v408.ImageTransparency = 0.999
			v408.Size = UDim2.fromOffset(1, 1)
			v408.Position = UDim2.fromOffset(0, 0)
		end
		p399.active = v407
	end
	if v407.Image == "" or not v407.IsLoaded then
		if p399.aux437 then
			for _, v409 in pairs(p399.aux437) do
				v409:Destroy()
			end
		end
		p399.aux437 = nil
		if p399.shards then
			for _, v410 in pairs(p399.shards) do
				v410:Destroy()
			end
			p399.shards = nil
		end
		v407.ImageTransparency = 0.999
		v407.Size = UDim2.fromOffset(1, 1)
		v407.Position = UDim2.fromOffset(0, 0)
		return
	end
	local v411 = p398.unitMap[p399.target]
	local v412 = p399.i == 112 and true or p399.i == 114
	if v411 and (v411.hp > 0 and (p399.i ~= 10 and p399.i ~= 17)) then
		if v412 then
			local v413, v414 = p398.c:Position(v411)
			p399.tx = v413
			p399.ty = v414
		else
			local v415, v416 = p398:Point(p399.target, true)
			p399.tx = v415
			p399.ty = v416
		end
	end
	local v417 = p399.side == 2 and -1 or 1
	local v418 = p398.c.designWidth or 1280
	local v419 = p398.c.designHeight or 720
	local v420 = v418 * 0.71 / 640
	local v421 = v419 * 0.63 / 332
	local v422 = v_u_1
	local v423 = math.min(v420, v421, p398:CastSceneScale(p399, v422))
	local v424 = p399.tx - v417 * 145 * v423
	local v425 = p399.ty - v423 * 88
	local v426 = false
	if p399.i >= 127 and p399.i <= 130 then
		local v427, v428 = p398.c:Position(p398.unitMap[p399.who[1]])
		v424 = v427 + v417 * 178 * v423
		v425 = v428 - v423 * 89
	elseif p399.i >= 107 and p399.i <= 110 then
		local v429, v430 = p398.c:Position(p398.unitMap[p399.who[1]])
		v424 = v429 + v417 * (320 - (p399.i % 2 == 1 and 177 or 128)) * v423
		v425 = v430 - v423 * 88
	elseif p399.i >= 99 and p399.i <= 102 then
		v426 = p399.target == p399.who[1] and true or (v417 > 0 and p399.tx or v418 - p399.tx) < v423 * 368
		v424 = p399.tx - v417 * 116 * v423
	elseif p399.i == 104 or p399.i == 106 then
		local v431 = p398.unitMap[p399.who[1]]
		local v432, v433 = p398.c:Position(v431)
		v424 = v432 + v417 * 181 * v423
		v425 = v433 - v423 * 88
	end
	if p399.team then
		local _, v434 = p398.c:Position(v_u_397)
		local v435 = v434 + 6 - v423 * 125
		v425 = math.min(v425, v435)
	end
	local v436, v437, v438, v439, v440, v441, v442, v443, v444, v445, v446, v447, v448, v449, v450, v451, v452, v453, v454, v455, v456, v457, v458, v459, v460, v461, v462, v463, v464, v465, v466, v467, v468, v469, v470, v471, v472, v473, v474, v475, v476, v477, v478, v479, v480, v481, v482, v483, v484, v485, v486, v487, v488, v489, v490, v491, v492, v493, v494, v495, v496, v497, v498, v499, v500, v501, v502, v503, v504, v505, v506, v507, v508, v509, v510
	if v412 and (v411 and (v411.hp > 0 and v411.side ~= p399.side)) then
		local v511 = p400 - 0.62
		local v512 = p399.i == 114 and 0.228 or 0.158
		local v513 = (v511 + 0.466) / 0.183
		local v514 = math.clamp(v513, 0, 1)
		local v515 = v514 * v514 * (3 - 2 * v514)
		local v516 = (v511 - 0.028) / (v512 - 0.004)
		local v517 = math.clamp(v516, 0, 1)
		local v518 = v515 * (1 - v517 * v517 * (3 - 2 * v517))
		if v518 > 0 then
			local v519 = (v511 - 0.006) / (v512 - 0.006)
			local v520 = math.clamp(v519, 0, 1) ^ 1.47
			p398.valorPull[p399.target] = -59 * v518 * v417 * v423
			local v521 = p398.valorLift
			local v522 = p399.target
			local v523 = -12 * v518
			local v524 = 3.141592653589793 * v520
			v521[v522] = (v523 + math.sin(v524) * 21) * v423
		end
		v436 = (v401.duration - p400) / 0.12
		v437 = math.min(1, v436)
		v438 = p400 / (p399.team and 0.19 or 0.16)
		v439 = (v401.duration - p400) / (p399.team and 0.25 or 0.18)
		v440 = math.min(v438, v439)
		v441 = math.clamp(v440, 0, 1)
		v442 = v441 * v441 * (3 - v441 * 2)
		v443 = v401.poses[v403 + 1]
		v444 = 0
		v445 = 0
		for v548, v549 in ipairs(v443) do
			v446 = p399.who[v549[1]]
			v447 = p398.unitMap[v446]
			v448 = v_u_6.Heroes[v447.key]
			v449 = v447.awake and v448.awakeArt or v448.art
			v450 = v549[2] + (v447.awake and (v448.awakeFrameOffset or 0) or 0)
			if p399.i >= 111 and p399.i <= 114 then
				v450 = v549[2]
			end
			if v447.key == "thomas" and v549[2] > 4 then
				v451 = v549[2] - 4 or nil
			else
				v451 = nil
			end
			if v451 and not (p399.hammerProbe and p399.hammerProbe.IsLoaded) then
				v450 = 7
				v451 = nil
			end
			if v447.key == "beast" then
				v452 = v549[2]
				if v447.awake and v452 <= 4 then
					v452 = v452 + 4
				end
			else
				v452 = v451 or v450
			end
			if v449 == "Jinwoo" then
				v453 = v_u_394[v452]
				if not v453 then
					v453 = {
						["x"] = nil,
						["y"] = nil,
						["w"] = 256,
						["h"] = 256,
						["px"] = 128,
						["py"] = 240,
						["x"] = (v452 - 1) % 4 * 256
					}
					v454 = (v452 - 1) / 4
					v453.y = math.floor(v454) * 256
				end
			else
				v453 = v451 and v_u_1.hammerMeta[v451] or v_u_5[v449][v452]
			end
			if p399.link == "iron" and v449 == "LegacyBulwark" then
				v455 = v452 == 11
			else
				v455 = false
			end
			if v455 then
				v453 = v_u_395
			end
			v456 = v549[6] / v453.h
			v457 = v549[3] + v549[5] / 2 + (v453.px - v453.w / 2) * v456
			v458 = v549[4] + v453.py * v456
			v459, v460 = p398.c:Position(v447)
			v461 = v417 * (v457 - 320) * v423
			v462 = (v458 - 180) * v423
			v463 = p398.valorCache[v446]
			if not v463 then
				v463 = {}
				p398.valorCache[v446] = v463
			end
			v463.x = v459 + (v424 + v461 - v459) * v442
			v463.y = v460 + (v425 + v462 - v460) * v442
			if v426 then
				v463.x = v459 + (v457 - 151) * v423 * v417 * v442
				v463.y = v460 + (v458 - 268) * v423 * v442
			end
			v463.hammer = v451
			v463.art = v451 and "ValorHammer" or nil
			v463.meta = (v451 or (v455 or v449 == "Jinwoo")) and v453 and v453 or nil
			v463.asset = v451 and v_u_1.hammer or nil
			v463.valorLink = p399.link
			v463.valorUpper = v549[4] + v549[6] < 180
			v463.valorLit = v549[2] == 1 and 0 or 1
			if v549[7] then
				v464 = v549[7] * v417 * v442 or nil
			else
				v464 = nil
			end
			v463.valorAngle = v464
			if v451 then
				v465 = v423 * (p399.i == 46 and 0.79 or (p399.team and 0.811 or 1)) or nil
			else
				v465 = nil
			end
			v463.valorScale = v465
			v463.cell = v452
			v463.height = v549[6] * v423
			v463.blend = v442
			if p399.team and v549[1] == 2 then
				v466 = v423 * 70
				v467 = v417 * math.min(88, v466) * v442 or 0
			else
				v467 = 0
			end
			v463.vitalsOffset = v467
			p398.valorPoses[v446] = v463
			v444 = v444 + (v459 - v461)
			v445 = v445 + (v460 - v462)
		end
		v468 = v424 + (v444 / #v443 - v424) * (1 - v442)
		v469 = v425 + (v445 / #v443 - v425) * (1 - v442)
		v407.Position = UDim2.fromOffset(math.round(v468), (math.round(v469)))
		v470 = UDim2.fromOffset
		v471 = v423 * 640
		v472 = math.round(v471)
		v473 = v423 * 332
		v407.Size = v470(v472, (math.round(v473)))
		v407.ImageRectSize = Vector2.new(v417 * 320, 166)
		v474 = Vector2.new
		v475 = v403 % 3 * 324 + 2 + (v417 < 0 and 320 or 0)
		v476 = v403 % 18 / 3
		v407.ImageRectOffset = v474(v475, math.floor(v476) * 170 + 2)
		v407.ImageTransparency = 1 - v437 * (p398.reducedLayers and 0.88 or 1)
		if p399.i >= 123 and p399.i <= 130 then
			v477, v478 = p398.c:Position(p398.unitMap[p399.who[1]])
			v_u_115(p398, p399, v407, p400, v403, v417, v423, v477, v478)
		end
		if v426 then
			v479 = p400 < v401.contact - 0.08 and 144 or 148
			v480 = p400 < v401.contact - 0.08 and 0 or 144
			v481 = v480 * 2 + v479
			v482, v483 = p398.c:Position(p398.unitMap[p399.who[1]])
			v484 = v480 == 0 and v482 + v417 * (v481 - 151) * v423 or (p399.target == p399.who[1] and v482 and v482 or p399.tx) + v417 * (v481 - 436) * v423
			v485 = UDim2.fromOffset
			v486 = math.round(v484)
			v487 = ((v480 == 0 or p399.target == p399.who[1]) and v483 and v483 or p399.ty) - v423 * 88
			v407.Position = v485(v486, (math.round(v487)))
			v488 = Vector2.new
			v489 = v403 % 3 * 324 + 2 + v480 + (v417 < 0 and v479 and v479 or 0)
			v490 = v403 % 18 / 3
			v407.ImageRectOffset = v488(v489, math.floor(v490) * 170 + 2)
			v407.ImageRectSize = Vector2.new(v417 * v479, 166)
			v491 = UDim2.fromOffset
			v492 = v479 * 2 * v423
			v493 = math.round(v492)
			v494 = v423 * 332
			v407.Size = v491(v493, (math.round(v494)))
		end
		if p399.shards then
			if p400 > 0.94 then
				if p399.shards then
					for v550, v551 in pairs(p399.shards) do
						v551:Destroy()
					end
					p399.shards = nil
				end
				return
			end
			for v552, v553 in pairs(p399.shards) do
				v495 = p398.unitMap[v552]
				if p400 >= 0.62 and v495 ~= nil then
					v496 = v495.side ~= p399.side
				else
					v496 = false
				end
				v553.Visible = v496
				if not v553.Visible then
					continue
				end
				v497, v498 = p398:Point(v552, true)
				v553.Image = v407.Image
				v499 = Vector2.new
				v500 = v403 % 3 * 324 + 2 + 191 + (v417 < 0 and 84 or 0)
				v501 = v403 % 18 / 3
				v553.ImageRectOffset = v499(v500, math.floor(v501) * 170 + 2 + 51)
				v553.ImageRectSize = Vector2.new(v417 * 84, 84)
				v502 = UDim2.fromOffset
				v503 = math.round(v497)
				v504 = v498 - v423 * 68
				v553.Position = v502(v503, (math.round(v504)))
				v505 = UDim2.fromOffset
				v506 = v423 * 164
				v507 = math.round(v506)
				v508 = v423 * 164
				v553.Size = v505(v507, (math.round(v508)))
				v509 = 0.88 * (1 - v407.ImageTransparency)
				v510 = (0.94 - p400) / 0.18
				v553.ImageTransparency = 1 - v509 * math.clamp(v510, 0, 1)
			end
		end
		return
	elseif v411 and (v411.hp > 0 and (p399.i == 10 or p399.i == 17)) then
		local v531, v532, v533, v534, v535, v536
		if p399.i == 10 then
			local v537 = (p400 - 0.12) / 0.36
			local v538 = math.clamp(v537, 0, 1)
			local v539 = -112 * (v538 * v538 * (3 - v538 * 2))
			local v540 = (p400 - 1.01) / 0.3999999999999999
			local v541 = math.clamp(v540, 0, 1)
			v531 = v539 * (1 - v541 * v541 * (3 - v541 * 2))
			if v531 then
				if v531 ~= 0 then
					p398.valorPull[p399.target] = v531 * v423 * v417
				end
			else
				v532 = (p400 - -0.01) / 0.436
				v533 = math.clamp(v532, 0, 1)
				v534 = -61 * (v533 * v533 * (3 - v533 * 2))
				v535 = (p400 - 0.52) / 0.33999999999999997
				v536 = math.clamp(v535, 0, 1)
				v531 = v534 * (1 - v536 * v536 * (3 - v536 * 2))
				if v531 ~= 0 then
					p398.valorPull[p399.target] = v531 * v423 * v417
				end
			end
		else
			v532 = (p400 - -0.01) / 0.436
			v533 = math.clamp(v532, 0, 1)
			v534 = -61 * (v533 * v533 * (3 - v533 * 2))
			v535 = (p400 - 0.52) / 0.33999999999999997
			v536 = math.clamp(v535, 0, 1)
			v531 = v534 * (1 - v536 * v536 * (3 - v536 * 2))
			if v531 ~= 0 then
				p398.valorPull[p399.target] = v531 * v423 * v417
			end
		end
		v436 = (v401.duration - p400) / 0.12
		v437 = math.min(1, v436)
		v438 = p400 / (p399.team and 0.19 or 0.16)
		v439 = (v401.duration - p400) / (p399.team and 0.25 or 0.18)
		v440 = math.min(v438, v439)
		v441 = math.clamp(v440, 0, 1)
		v442 = v441 * v441 * (3 - v441 * 2)
		v443 = v401.poses[v403 + 1]
		v444 = 0
		v445 = 0
		for v548, v549 in ipairs(v443) do
			v446 = p399.who[v549[1]]
			v447 = p398.unitMap[v446]
			v448 = v_u_6.Heroes[v447.key]
			v449 = v447.awake and v448.awakeArt or v448.art
			v450 = v549[2] + (v447.awake and (v448.awakeFrameOffset or 0) or 0)
			if p399.i >= 111 and p399.i <= 114 then
				v450 = v549[2]
			end
			if v447.key == "thomas" and v549[2] > 4 then
				v451 = v549[2] - 4 or nil
			else
				v451 = nil
			end
			if v451 and not (p399.hammerProbe and p399.hammerProbe.IsLoaded) then
				v450 = 7
				v451 = nil
			end
			if v447.key == "beast" then
				v452 = v549[2]
				if v447.awake and v452 <= 4 then
					v452 = v452 + 4
				end
			else
				v452 = v451 or v450
			end
			if v449 == "Jinwoo" then
				v453 = v_u_394[v452]
				if not v453 then
					v453 = {
						["x"] = nil,
						["y"] = nil,
						["w"] = 256,
						["h"] = 256,
						["px"] = 128,
						["py"] = 240,
						["x"] = (v452 - 1) % 4 * 256
					}
					v454 = (v452 - 1) / 4
					v453.y = math.floor(v454) * 256
				end
			else
				v453 = v451 and v_u_1.hammerMeta[v451] or v_u_5[v449][v452]
			end
			if p399.link == "iron" and v449 == "LegacyBulwark" then
				v455 = v452 == 11
			else
				v455 = false
			end
			if v455 then
				v453 = v_u_395
			end
			v456 = v549[6] / v453.h
			v457 = v549[3] + v549[5] / 2 + (v453.px - v453.w / 2) * v456
			v458 = v549[4] + v453.py * v456
			v459, v460 = p398.c:Position(v447)
			v461 = v417 * (v457 - 320) * v423
			v462 = (v458 - 180) * v423
			v463 = p398.valorCache[v446]
			if not v463 then
				v463 = {}
				p398.valorCache[v446] = v463
			end
			v463.x = v459 + (v424 + v461 - v459) * v442
			v463.y = v460 + (v425 + v462 - v460) * v442
			if v426 then
				v463.x = v459 + (v457 - 151) * v423 * v417 * v442
				v463.y = v460 + (v458 - 268) * v423 * v442
			end
			v463.hammer = v451
			v463.art = v451 and "ValorHammer" or nil
			v463.meta = (v451 or (v455 or v449 == "Jinwoo")) and v453 and v453 or nil
			v463.asset = v451 and v_u_1.hammer or nil
			v463.valorLink = p399.link
			v463.valorUpper = v549[4] + v549[6] < 180
			v463.valorLit = v549[2] == 1 and 0 or 1
			if v549[7] then
				v464 = v549[7] * v417 * v442 or nil
			else
				v464 = nil
			end
			v463.valorAngle = v464
			if v451 then
				v465 = v423 * (p399.i == 46 and 0.79 or (p399.team and 0.811 or 1)) or nil
			else
				v465 = nil
			end
			v463.valorScale = v465
			v463.cell = v452
			v463.height = v549[6] * v423
			v463.blend = v442
			if p399.team and v549[1] == 2 then
				v466 = v423 * 70
				v467 = v417 * math.min(88, v466) * v442 or 0
			else
				v467 = 0
			end
			v463.vitalsOffset = v467
			p398.valorPoses[v446] = v463
			v444 = v444 + (v459 - v461)
			v445 = v445 + (v460 - v462)
		end
		v468 = v424 + (v444 / #v443 - v424) * (1 - v442)
		v469 = v425 + (v445 / #v443 - v425) * (1 - v442)
		v407.Position = UDim2.fromOffset(math.round(v468), (math.round(v469)))
		v470 = UDim2.fromOffset
		v471 = v423 * 640
		v472 = math.round(v471)
		v473 = v423 * 332
		v407.Size = v470(v472, (math.round(v473)))
		v407.ImageRectSize = Vector2.new(v417 * 320, 166)
		v474 = Vector2.new
		v475 = v403 % 3 * 324 + 2 + (v417 < 0 and 320 or 0)
		v476 = v403 % 18 / 3
		v407.ImageRectOffset = v474(v475, math.floor(v476) * 170 + 2)
		v407.ImageTransparency = 1 - v437 * (p398.reducedLayers and 0.88 or 1)
		if p399.i >= 123 and p399.i <= 130 then
			v477, v478 = p398.c:Position(p398.unitMap[p399.who[1]])
			v_u_115(p398, p399, v407, p400, v403, v417, v423, v477, v478)
		end
		if v426 then
			v479 = p400 < v401.contact - 0.08 and 144 or 148
			v480 = p400 < v401.contact - 0.08 and 0 or 144
			v481 = v480 * 2 + v479
			v482, v483 = p398.c:Position(p398.unitMap[p399.who[1]])
			v484 = v480 == 0 and v482 + v417 * (v481 - 151) * v423 or (p399.target == p399.who[1] and v482 and v482 or p399.tx) + v417 * (v481 - 436) * v423
			v485 = UDim2.fromOffset
			v486 = math.round(v484)
			v487 = ((v480 == 0 or p399.target == p399.who[1]) and v483 and v483 or p399.ty) - v423 * 88
			v407.Position = v485(v486, (math.round(v487)))
			v488 = Vector2.new
			v489 = v403 % 3 * 324 + 2 + v480 + (v417 < 0 and v479 and v479 or 0)
			v490 = v403 % 18 / 3
			v407.ImageRectOffset = v488(v489, math.floor(v490) * 170 + 2)
			v407.ImageRectSize = Vector2.new(v417 * v479, 166)
			v491 = UDim2.fromOffset
			v492 = v479 * 2 * v423
			v493 = math.round(v492)
			v494 = v423 * 332
			v407.Size = v491(v493, (math.round(v494)))
		end
		if p399.shards then
			if p400 > 0.94 then
				if p399.shards then
					for v550, v551 in pairs(p399.shards) do
						v551:Destroy()
					end
					p399.shards = nil
				end
				return
			end
			for v552, v553 in pairs(p399.shards) do
				v495 = p398.unitMap[v552]
				if p400 >= 0.62 and v495 ~= nil then
					v496 = v495.side ~= p399.side
				else
					v496 = false
				end
				v553.Visible = v496
				if not v553.Visible then
					continue
				end
				v497, v498 = p398:Point(v552, true)
				v553.Image = v407.Image
				v499 = Vector2.new
				v500 = v403 % 3 * 324 + 2 + 191 + (v417 < 0 and 84 or 0)
				v501 = v403 % 18 / 3
				v553.ImageRectOffset = v499(v500, math.floor(v501) * 170 + 2 + 51)
				v553.ImageRectSize = Vector2.new(v417 * 84, 84)
				v502 = UDim2.fromOffset
				v503 = math.round(v497)
				v504 = v498 - v423 * 68
				v553.Position = v502(v503, (math.round(v504)))
				v505 = UDim2.fromOffset
				v506 = v423 * 164
				v507 = math.round(v506)
				v508 = v423 * 164
				v553.Size = v505(v507, (math.round(v508)))
				v509 = 0.88 * (1 - v407.ImageTransparency)
				v510 = (0.94 - p400) / 0.18
				v553.ImageTransparency = 1 - v509 * math.clamp(v510, 0, 1)
			end
		end
	else
		v436 = (v401.duration - p400) / 0.12
		v437 = math.min(1, v436)
		v438 = p400 / (p399.team and 0.19 or 0.16)
		v439 = (v401.duration - p400) / (p399.team and 0.25 or 0.18)
		v440 = math.min(v438, v439)
		v441 = math.clamp(v440, 0, 1)
		v442 = v441 * v441 * (3 - v441 * 2)
		v443 = v401.poses[v403 + 1]
		v444 = 0
		v445 = 0
		for v548, v549 in ipairs(v443) do
			v446 = p399.who[v549[1]]
			v447 = p398.unitMap[v446]
			v448 = v_u_6.Heroes[v447.key]
			v449 = v447.awake and v448.awakeArt or v448.art
			v450 = v549[2] + (v447.awake and (v448.awakeFrameOffset or 0) or 0)
			if p399.i >= 111 and p399.i <= 114 then
				v450 = v549[2]
			end
			if v447.key == "thomas" and v549[2] > 4 then
				v451 = v549[2] - 4 or nil
			else
				v451 = nil
			end
			if v451 and not (p399.hammerProbe and p399.hammerProbe.IsLoaded) then
				v450 = 7
				v451 = nil
			end
			if v447.key == "beast" then
				v452 = v549[2]
				if v447.awake and v452 <= 4 then
					v452 = v452 + 4
				end
			else
				v452 = v451 or v450
			end
			if v449 == "Jinwoo" then
				v453 = v_u_394[v452]
				if not v453 then
					v453 = {
						["x"] = nil,
						["y"] = nil,
						["w"] = 256,
						["h"] = 256,
						["px"] = 128,
						["py"] = 240,
						["x"] = (v452 - 1) % 4 * 256
					}
					v454 = (v452 - 1) / 4
					v453.y = math.floor(v454) * 256
				end
			else
				v453 = v451 and v_u_1.hammerMeta[v451] or v_u_5[v449][v452]
			end
			if p399.link == "iron" and v449 == "LegacyBulwark" then
				v455 = v452 == 11
			else
				v455 = false
			end
			if v455 then
				v453 = v_u_395
			end
			v456 = v549[6] / v453.h
			v457 = v549[3] + v549[5] / 2 + (v453.px - v453.w / 2) * v456
			v458 = v549[4] + v453.py * v456
			v459, v460 = p398.c:Position(v447)
			v461 = v417 * (v457 - 320) * v423
			v462 = (v458 - 180) * v423
			v463 = p398.valorCache[v446]
			if not v463 then
				v463 = {}
				p398.valorCache[v446] = v463
			end
			v463.x = v459 + (v424 + v461 - v459) * v442
			v463.y = v460 + (v425 + v462 - v460) * v442
			if v426 then
				v463.x = v459 + (v457 - 151) * v423 * v417 * v442
				v463.y = v460 + (v458 - 268) * v423 * v442
			end
			v463.hammer = v451
			v463.art = v451 and "ValorHammer" or nil
			v463.meta = (v451 or (v455 or v449 == "Jinwoo")) and v453 and v453 or nil
			v463.asset = v451 and v_u_1.hammer or nil
			v463.valorLink = p399.link
			v463.valorUpper = v549[4] + v549[6] < 180
			v463.valorLit = v549[2] == 1 and 0 or 1
			if v549[7] then
				v464 = v549[7] * v417 * v442 or nil
			else
				v464 = nil
			end
			v463.valorAngle = v464
			if v451 then
				v465 = v423 * (p399.i == 46 and 0.79 or (p399.team and 0.811 or 1)) or nil
			else
				v465 = nil
			end
			v463.valorScale = v465
			v463.cell = v452
			v463.height = v549[6] * v423
			v463.blend = v442
			if p399.team and v549[1] == 2 then
				v466 = v423 * 70
				v467 = v417 * math.min(88, v466) * v442 or 0
			else
				v467 = 0
			end
			v463.vitalsOffset = v467
			p398.valorPoses[v446] = v463
			v444 = v444 + (v459 - v461)
			v445 = v445 + (v460 - v462)
		end
		v468 = v424 + (v444 / #v443 - v424) * (1 - v442)
		v469 = v425 + (v445 / #v443 - v425) * (1 - v442)
		v407.Position = UDim2.fromOffset(math.round(v468), (math.round(v469)))
		v470 = UDim2.fromOffset
		v471 = v423 * 640
		v472 = math.round(v471)
		v473 = v423 * 332
		v407.Size = v470(v472, (math.round(v473)))
		v407.ImageRectSize = Vector2.new(v417 * 320, 166)
		v474 = Vector2.new
		v475 = v403 % 3 * 324 + 2 + (v417 < 0 and 320 or 0)
		v476 = v403 % 18 / 3
		v407.ImageRectOffset = v474(v475, math.floor(v476) * 170 + 2)
		v407.ImageTransparency = 1 - v437 * (p398.reducedLayers and 0.88 or 1)
		if p399.i >= 123 and p399.i <= 130 then
			v477, v478 = p398.c:Position(p398.unitMap[p399.who[1]])
			v_u_115(p398, p399, v407, p400, v403, v417, v423, v477, v478)
		end
		if v426 then
			v479 = p400 < v401.contact - 0.08 and 144 or 148
			v480 = p400 < v401.contact - 0.08 and 0 or 144
			v481 = v480 * 2 + v479
			v482, v483 = p398.c:Position(p398.unitMap[p399.who[1]])
			v484 = v480 == 0 and v482 + v417 * (v481 - 151) * v423 or (p399.target == p399.who[1] and v482 and v482 or p399.tx) + v417 * (v481 - 436) * v423
			v485 = UDim2.fromOffset
			v486 = math.round(v484)
			v487 = ((v480 == 0 or p399.target == p399.who[1]) and v483 and v483 or p399.ty) - v423 * 88
			v407.Position = v485(v486, (math.round(v487)))
			v488 = Vector2.new
			v489 = v403 % 3 * 324 + 2 + v480 + (v417 < 0 and v479 and v479 or 0)
			v490 = v403 % 18 / 3
			v407.ImageRectOffset = v488(v489, math.floor(v490) * 170 + 2)
			v407.ImageRectSize = Vector2.new(v417 * v479, 166)
			v491 = UDim2.fromOffset
			v492 = v479 * 2 * v423
			v493 = math.round(v492)
			v494 = v423 * 332
			v407.Size = v491(v493, (math.round(v494)))
		end
		if p399.shards then
			if p400 > 0.94 then
				if p399.shards then
					for v550, v551 in pairs(p399.shards) do
						v551:Destroy()
					end
					p399.shards = nil
				end
				return
			end
			for v552, v553 in pairs(p399.shards) do
				v495 = p398.unitMap[v552]
				if p400 >= 0.62 and v495 ~= nil then
					v496 = v495.side ~= p399.side
				else
					v496 = false
				end
				v553.Visible = v496
				if not v553.Visible then
					continue
				end
				v497, v498 = p398:Point(v552, true)
				v553.Image = v407.Image
				v499 = Vector2.new
				v500 = v403 % 3 * 324 + 2 + 191 + (v417 < 0 and 84 or 0)
				v501 = v403 % 18 / 3
				v553.ImageRectOffset = v499(v500, math.floor(v501) * 170 + 2 + 51)
				v553.ImageRectSize = Vector2.new(v417 * 84, 84)
				v502 = UDim2.fromOffset
				v503 = math.round(v497)
				v504 = v498 - v423 * 68
				v553.Position = v502(v503, (math.round(v504)))
				v505 = UDim2.fromOffset
				v506 = v423 * 164
				v507 = math.round(v506)
				v508 = v423 * 164
				v553.Size = v505(v507, (math.round(v508)))
				v509 = 0.88 * (1 - v407.ImageTransparency)
				v510 = (0.94 - p400) / 0.18
				v553.ImageTransparency = 1 - v509 * math.clamp(v510, 0, 1)
			end
		end
	end
end
function v_u_2.Foreground(p555) -- name: Foreground
	if p555.valor then
		for _, v556 in pairs(p555.valor) do
			if not (v556.frontPass or v556.front) then
				continue
			end
			for v557, v558 in ipairs(v556.who) do
				local v559 = v556.front
				if v559 then
					v559 = v556.front[v557]
				end
				local v560 = p555.views[v558]
				local v561
				if v560 then
					v561 = v560.image
				else
					v561 = v560
				end
				if v556.frontPass and (v556.visual and (v556.active and (v556.active.IsLoaded and (v560 and (v560.ascentPose and (v560.ascentPose == p555.valorPoses[v558] and (v560.frame.Visible and (v561 and (v561.Visible and (v561.Image ~= "" and v561.ImageTransparency < 0.01)))))))))) then
					if not v559 then
						v559 = Instance.new("ImageLabel")
						v559.Name = "StrikeForeground"
						v559.BackgroundTransparency = 1
						v559.ResampleMode = Enum.ResamplerMode.Pixelated
						v559.ZIndex = 65 - v557
						v556.front = v556.front or {}
						v556.front[v557] = v559
						v559.Parent = p555.effects
					end
					v559.Image = v561.Image
					v559.ImageColor3 = v561.ImageColor3
					v559.ImageRectOffset = v561.ImageRectOffset
					v559.ImageRectSize = v561.ImageRectSize
					v559.Size = v561.Size
					v559.Rotation = v561.Rotation
					v559.AnchorPoint = v561.AnchorPoint
					v559.Position = UDim2.fromOffset(v560.x, v560.y)
					v559.Visible = true
				else
					if not v559 then
						continue
					end
					v559.Visible = false
				end
			end
		end
	end
end
function v_u_2.Prepare(p562, p563, p564) -- name: Prepare
	-- upvalues: (copy) v_u_224, (copy) v_u_122, (copy) v_u_266, (copy) v_u_11, (copy) v_u_2, (copy) v_u_128, (copy) v_u_304, (copy) v_u_554
	v_u_224(p562, p563, p564)
	if not p562.valor then
		return
	end
	p562.valorPoses = p562.valorPoses or {}
	local v565 = p562.valorPoses
	table.clear(v565)
	p562.valorCache = p562.valorCache or {}
	p562.valorPull = p562.valorPull or {}
	local v566 = p562.valorPull
	table.clear(v566)
	p562.valorLift = p562.valorLift or {}
	local v567 = p562.valorLift
	table.clear(v567)
	for _, v568 in pairs(p562.valor) do
		if not v568.at then
			continue
		end
		local v569 = v568.who[1] or v568.who[2]
		local v570 = p562.unitMap[v569]
		local v571 = p563 - v568.at
		if v571 < -0.05 or v_u_122(p562, v568, v571) then
			v_u_128(v568)
		else
			local v572 = v568.duration + (v568.part == 1 and 0.09 or 0)
			local v573 = v568.playing and (v568.audioEnd or 0) or 0
			if math.max(v572, v573) <= v571 or (not v570 or (v570.side ~= v568.side or v568.team and v_u_266(p562, v568.who) ~= v568.row)) then
				v_u_128(v568)
			else
				local v574, v575
				if v568.team then
					if p562.packet and (p562.packet.done and p562.packet.time + 1.199 <= p563) then
						::l13::
						v_u_128(v568)
					else
						v574 = math.max(0, v571)
						if v568.playing then
							if p562.c.p.settings.sfx == false or v568.audioEnd <= v574 then
								v568.voice:Stop()
								v568.playing = nil
							else
								v_u_304(p562, v568, v574)
							end
						end
						if not p564 or v568.duration <= v574 and v568.part ~= 1 then
							if v568.active then
								v575 = v568.active
								v575.ImageTransparency = 0.999
								v575.Size = UDim2.fromOffset(1, 1)
								v575.Position = UDim2.fromOffset(0, 0)
								v568.active = nil
							end
							if v568.aux437 then
								for v582, v583 in pairs(v568.aux437) do
									v583:Destroy()
								end
							end
							v568.aux437 = nil
							if v568.shards then
								for v584, v585 in pairs(v568.shards) do
									v585:Destroy()
								end
								v568.shards = nil
							end
							v568.visual = false
						end
						if not v568.visual then
							continue
						end
						v_u_554(p562, v568, v574)
					end
				else
					local v580 = v570 and v570.key and not (v570.copiedKey or v570.look or (v570.summoned or v570.arenaNPC))
					if v580 then
						v580 = (v570.hp or 0) > 0
					end
					local v581
					if v580 and v_u_11[v570.key] then
						v581 = v_u_11[v570.key] + (v570.awake and 2 or 0)
					else
						v581 = nil
					end
					if v581 == v568.row and not v_u_2.Claim(p562, v569, p563) then
						if p562.packet and (p562.packet.done and p562.packet.time + 1.199 <= p563) then
							goto l13
						end
						v574 = math.max(0, v571)
						if v568.playing then
							if p562.c.p.settings.sfx == false or v568.audioEnd <= v574 then
								v568.voice:Stop()
								v568.playing = nil
							else
								v_u_304(p562, v568, v574)
							end
						end
						if not p564 or v568.duration <= v574 and v568.part ~= 1 then
							if v568.active then
								v575 = v568.active
								v575.ImageTransparency = 0.999
								v575.Size = UDim2.fromOffset(1, 1)
								v575.Position = UDim2.fromOffset(0, 0)
								v568.active = nil
							end
							if v568.aux437 then
								for v582, v583 in pairs(v568.aux437) do
									v583:Destroy()
								end
							end
							v568.aux437 = nil
							if v568.shards then
								for v584, v585 in pairs(v568.shards) do
									v585:Destroy()
								end
								v568.shards = nil
							end
							v568.visual = false
						end
						if not v568.visual then
							continue
						end
						v_u_554(p562, v568, v574)
					else
						v_u_128(v568)
					end
				end
			end
		end
	end
end
return v_u_2
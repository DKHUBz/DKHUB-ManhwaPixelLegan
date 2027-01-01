-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.CombatFX
local v_u_1 = script.Parent.Parent
local v_u_2 = require(script.Parent.Media)
local v_u_3 = require(script.Parent.MeridianFX)
local v_u_4 = game:GetService("ContentProvider")
local v_u_5 = {}
local v_u_6 = {
	["ny_gale"] = { "sera", "TEMPEST HOUR", 2.8 },
	["ny_arc"] = { "frey", "ARCANE MIDNIGHT", 3.1 },
	["ny_briar"] = { "ud1_tide", "HOUR OF THORNS", 2.8 },
	["ny_maw"] = { "ud1_greed", "LAST BITE", 2.9 },
	["ny_second"] = { "jinhyeok", "SPLIT SECOND", 2.95 }
}
local v_u_7 = math.clamp
local v_u_8 = math.round
local v_u_9 = math.sin
function v_u_5.boss(p10, p11) -- name: boss
	local v12 = p11 and (p11.side == 2 and p10.packet) and (p10.packet.mode == "ny_last_hour" and (p11.boss and not p11.summoned))
	if v12 then
		v12 = p11.name == "MERIDIAN"
	end
	return v12
end
function v_u_5.owns(p13, p14) -- name: owns
	-- upvalues: (copy) v_u_5
	local v15
	if p14 then
		v15 = (p14.key or p14.copiedKey) == "ny_aster"
	else
		v15 = p14
	end
	return v15 or v_u_5.boss(p13, p14)
end
local function v_u_17(p16) -- name: state
	if not p16.nyCombat then
		p16.nyCombat = {
			["owners"] = {},
			["casts"] = {},
			["skip"] = {},
			["requested"] = {},
			["voices"] = {},
			["seal"] = {},
			["pins"] = {}
		}
	end
	return p16.nyCombat
end
function v_u_5.linked(p18, p19) -- name: linked
	if p19 then
		local v20 = p19.id
		p19 = p18.nyCombat
		if p19 then
			p19 = p19.owners[v20]
		end
	end
	local v21 = p19 and p19.link
	if v21 then
		v21 = p18.clock < p19.at + p19.life
	end
	return v21
end
local function v_u_35(p_u_22, p23, p_u_24) -- name: request
	-- upvalues: (copy) v_u_17, (copy) v_u_2, (copy) v_u_4
	local v_u_25 = v_u_17(p_u_22)
	if not v_u_25.requested[p23] and v_u_2.pages then
		v_u_25.requested[p23] = true
		local v_u_26 = {}
		for _, v28 in ipairs(v_u_2.pages(p23) or {}) do
			if tonumber(v28) then
				local v28 = "rbxassetid://" .. v28 or v28
			end
			if not v28 or (v28 == "" or v_u_25.requested[v28]) then
				continue
			end
			v_u_25.requested[v28] = true
			local v29 = p_u_22.ground
			local v30 = Instance.new("ImageLabel")
			v30.Name = "LastHourPin"
			v30.BackgroundTransparency = 1
			v30.AnchorPoint = Vector2.new(0.5, 0.5)
			v30.ResampleMode = Enum.ResamplerMode.Pixelated
			v30.ZIndex = 1
			v30.Visible = false
			v30.Parent = v29
			v30.Size = UDim2.fromOffset(1, 1)
			v30.Image = v28
			v_u_25.pins[v28] = v30
			table.insert(v_u_26, v30)
		end
		if #v_u_26 > 0 then
			task.spawn(function()
				-- upvalues: (ref) v_u_4, (copy) v_u_26, (copy) p_u_24, (copy) p_u_22, (copy) v_u_25
				local v31 = v_u_4.PreloadAsync
				local v32 = v_u_4
				local v33 = v_u_26
				pcall(v31, v32, v33)
				if not p_u_24 and p_u_22.nyCombat == v_u_25 then
					for _, v34 in ipairs(v_u_26) do
						v_u_25.pins[v34.Image] = nil
						v34:Destroy()
					end
				end
			end)
		end
	end
end
local function v_u_46(p36, p37, p38) -- name: voice
	-- upvalues: (copy) v_u_17
	local v39 = p36.c.audio
	if v39 and (v39.master and v39.root) then
		local v40 = v_u_17(p36)
		for _, v41 in ipairs(v40.voices) do
			if v41.url ~= p37 or v41.used then
				continue
			end
			v41.used = p38
			return v41
		end
		local v42 = Instance.new("AudioPlayer")
		v42.Name = "LastHourVoice"
		v42.Volume = 0
		v42.Asset = p37
		v42.Parent = v39.root
		local v43 = Instance.new("Wire")
		v43.SourceInstance = v42
		v43.TargetInstance = v39.master
		v43.Parent = v42
		local v44 = {
			["player"] = v42,
			["url"] = p37,
			["used"] = p38
		}
		local v45 = v40.voices
		table.insert(v45, v44)
		return v44
	end
end
function v_u_5.prime(p47, p48) -- name: prime
	-- upvalues: (copy) v_u_35, (copy) v_u_2, (copy) v_u_46, (copy) v_u_6, (copy) v_u_5
	for _, v49 in ipairs(p48) do
		local v50
		if v49 then
			v50 = (v49.key or v49.copiedKey) == "ny_aster"
		else
			v50 = v49
		end
		if v50 then
			local v51 = v49.awake and "awake" or "base"
			local v52 = v51 .. 0
			local _ = p47.c.p.settings
			v_u_35(p47, v52, true)
			local v53 = v51 .. 1
			local _ = p47.c.p.settings
			v_u_35(p47, v53, true)
			local v54 = v51 .. 2
			local _ = p47.c.p.settings
			v_u_35(p47, v54, true)
			local v55 = v51 .. 3
			local _ = p47.c.p.settings
			v_u_35(p47, v55, true)
			if v49.awake and p47.c.p.settings.fx then
				v_u_35(p47, "aura", true)
			end
			local v56 = v51 .. "Skill"
			local v57 = p47.c.p.settings
			if not v57.dataSaver then
				if v57.fx then
					v_u_35(p47, v56, false)
				end
				if v57.sfx then
					local v58 = v_u_2.sound(v56)
					if v58 and v58 ~= "" then
						local v59 = v_u_46
						if tonumber(v58) then
							v58 = "rbxassetid://" .. v58 or v58
						end
						v59(p47, v58, false)
					end
				end
			end
			local v60 = v51 .. "Ult"
			local v61 = p47.c.p.settings
			if not v61.dataSaver then
				if v61.fx then
					v_u_35(p47, v60, false)
				end
				if v61.sfx then
					local v62 = v_u_2.sound(v60)
					if v62 and v62 ~= "" then
						local v63 = v_u_46
						if tonumber(v62) then
							v62 = "rbxassetid://" .. v62 or v62
						end
						v63(p47, v62, false)
					end
				end
			end
			for _, v64 in ipairs(p48) do
				if v64.side ~= v49.side or v64.summoned then
					continue
				end
				for v65, v66 in pairs(v_u_6) do
					if v64.key ~= v66[1] then
						continue
					end
					local v67 = v65 .. (v49.awake and v64.awake and "A" or "")
					local v68 = p47.c.p.settings
					if v68.dataSaver then
						continue
					end
					if v68.fx then
						v_u_35(p47, v67, false)
					end
					if not v68.sfx then
						continue
					end
					local v69 = v_u_2.sound(v67)
					if not v69 or v69 == "" then
						continue
					end
					local v70 = v_u_46
					if tonumber(v69) then
						v69 = "rbxassetid://" .. v69 or v69
					end
					v70(p47, v69, false)
				end
			end
		else
			if not v_u_5.boss(p47, v49) then
				continue
			end
			for _, v71 in ipairs({ "boss", "bossLeft", "bossRight" }) do
				local _ = p47.c.p.settings
				v_u_35(p47, v71, true)
			end
			for _, v72 in ipairs({ "bossNormal", "bossSeal", "bossUlt" }) do
				local v73 = p47.c.p.settings
				if v73.dataSaver then
					continue
				end
				if v73.fx then
					v_u_35(p47, v72, false)
				end
				if not v73.sfx then
					continue
				end
				local v74 = v_u_2.sound(v72)
				if not v74 or v74 == "" then
					continue
				end
				local v75 = v_u_46
				if tonumber(v74) then
					v74 = "rbxassetid://" .. v74 or v74
				end
				v75(p47, v74, false)
			end
		end
	end
end
local function v_u_86(p76, p77, p78) -- name: audio
	-- upvalues: (copy) v_u_46, (copy) v_u_7
	if p77.url then
		local v79 = p76.packet
		local v80 = p76.c.audio
		if v79.ny and (v79.ny.open and not p77.sealStart) or (p77.audioLength - 0.012 <= p78 or (v79.paused or (v79.choice or (v79.rescueLeft or (not p76.c.p.settings.sfx or (not v80 or (v80.paused or (v80.muted or v80.volume <= 0)))))))) then
			local v81 = p77.channel
			if v81 then
				v81.player:Stop()
				v81.used = false
				p77.channel = nil
			end
			return
		else
			if not p77.channel then
				p77.channel = v_u_46(p76, p77.url, true)
				if not p77.channel then
					return
				end
				p77.channel.player.PlaybackRegion = NumberRange.new(p77.offset, p77.offset + p77.audioLength)
			end
			local v82 = p77.channel.player
			if v82.IsReady then
				local v83 = p77.sealStart and 1 or v_u_7(v79.speed or 1, 0.1, 3)
				v82.PlaybackSpeed = v83
				v82.Volume = v_u_7(v80.volume * 0.09 / math.sqrt(v83), 0, 1)
				local v84 = p77.offset + p78
				if v82.IsPlaying then
					local v85 = v82.TimePosition - v84
					if math.abs(v85) > 0.18 then
						v82.TimePosition = v84
					end
				else
					v82.TimePosition = v84
					v82:Play()
				end
			else
				return
			end
		end
	else
		return
	end
end
local function v_u_90(p87, p88) -- name: release
	-- upvalues: (copy) v_u_3
	if p88 and p87.casts[p88] then
		local v89 = p88.channel
		if v89 then
			v89.player:Stop()
			v89.used = false
			p88.channel = nil
		end
		if p88.sprite then
			p88.sprite:Destroy()
		end
		if p88.streak then
			p88.streak:Destroy()
		end
		v_u_3.clear(p88)
		if p87.owners[p88.id] == p88 then
			p87.owners[p88.id] = nil
		end
		if p88.partner and p87.owners[p88.partner] == p88 then
			p87.owners[p88.partner] = nil
		end
		if p87.seal[p88.id] == p88 then
			p87.seal[p88.id] = nil
		end
		p87.casts[p88] = nil
	end
end
function v_u_5.clear(p91) -- name: clear
	-- upvalues: (copy) v_u_90
	local v92 = p91.nyCombat
	if v92 then
		for v93 in pairs(v92.casts) do
			v_u_90(v92, v93)
		end
		for _, v94 in ipairs(v92.voices) do
			v94.player:Destroy()
		end
		for _, v95 in pairs(v92.pins) do
			v95:Destroy()
		end
		p91.nyCombat = nil
	end
end
local function v_u_104(p96, p97, p98) -- name: target
	local v99 = p96.unitMap[p98]
	local v100
	if v99 then
		v100 = v99.hp > 0
	else
		v100 = v99
	end
	if v100 and v99.side ~= p97 then
		return p98
	end
	local v101 = nil
	for _, v102 in ipairs(p96.packet.units) do
		if v102.side == p97 then
			continue
		end
		local v103
		if v102 then
			v103 = v102.hp > 0
		else
			v103 = v102
		end
		if not v103 or v101 and (v102.slot or 1) >= (v101.slot or 1) then
			continue
		end
		v101 = v102
	end
	if v101 then
		return v101.id
	end
	if v99 and v99.side ~= p97 then
		return p98
	end
end
local function v_u_112(p105, p106) -- name: aim
	-- upvalues: (copy) v_u_5, (copy) v_u_7
	local v107, v108 = p105:Point(p106, true)
	local v109 = p105.unitMap[p106]
	local v110 = p105.views[p106]
	local v111 = v110 and v110.bodyHeight or 140
	if v_u_5.boss(p105, v109) then
		return v107, v108 - 121
	else
		return v107, v108 - v_u_7(v111 * 0.48, 55, 117)
	end
end
local function v_u_131(p113, p114, p115, p116, p117, p118) -- name: begin
	-- upvalues: (copy) v_u_17, (copy) v_u_90, (copy) v_u_2, (copy) v_u_104, (copy) v_u_3, (copy) v_u_112, (copy) v_u_35
	local v119 = v_u_17(p113)
	local v120 = p116 == "seal"
	local v121 = p115.id
	if v120 then
		v_u_90(v119, v119.seal[v121])
	else
		local v122 = v119.owners[v121]
		if v122 and (v122.kind == "chime" and p113.clock - v122.at >= 1.25) then
			v119.owners[v121] = nil
		else
			v_u_90(v119, v122)
		end
	end
	if p118 then
		v_u_90(v119, v119.owners[p118.id])
	end
	local v123 = {
		["at"] = p114.castAt or p114.time,
		["id"] = v121
	}
	local v124
	if p118 then
		v124 = p118.id
	else
		v124 = p118
	end
	v123.partner = v124
	v123.side = p115.side
	v123.kind = p116
	v123.key = p117
	local v125
	if p118 then
		v125 = p114.link
	else
		v125 = p118
	end
	v123.link = v125
	v123.life = p117 and (v_u_2.duration(p117) or 0.72) or 0.72
	v123.target = v_u_104(p113, p115.side, p114.t)
	v123.awake = p115.awake
	v123.dir = p115.side == 2 and -1 or 1
	if v123.target and p113.clock < v123.at + v123.life then
		v_u_3.lock(p113, v123, v_u_112)
		v119.casts[v123] = true
		if v120 then
			v119.seal[v121] = v123
		else
			v119.owners[v121] = v123
		end
		if p118 then
			v119.owners[p118.id] = v123
		end
		if p117 then
			if p113.c.p.settings.fx then
				v_u_35(p113, p117, false)
			end
			local v126, v127, v128 = v_u_2.sound(p117)
			if v126 and v126 ~= "" then
				if tonumber(v126) then
					v126 = "rbxassetid://" .. v126 or v126
				end
				v123.url = v126
				v123.offset = v127 or 0
				local v129 = v128 or v123.life
				local v130 = v123.life
				v123.audioLength = math.min(v129, v130)
			end
		end
		if not v123.url then
			p113.c.audio:Play(p116 == "shot" and "swing" or "special")
		end
		return v123
	end
end
local function v_u_138(p132, p133) -- name: takePartner
	-- upvalues: (copy) v_u_1
	local v134 = p132.views[p133.id]
	if p133.key == "sera" and v134 then
		v134.gale = nil
		if v134.galeFX then
			v134.galeFX.finish()
		end
		if v134.encore then
			require(v_u_1.EncoreStage).stop(v134.encore)
		end
	end
	local v135 = p133.key == "ud1_tide" and p132.tideV05
	if not v135 then
		if p133.key == "ud1_greed" then
			v135 = p132.greedA
		else
			v135 = false
		end
	end
	if v135 then
		v135.casts[p133.id] = nil
		v135.tracks[p133.id] = nil
		if v135.basic then
			v135.basic[p133.id] = nil
		end
		if v135.voices[p133.id] then
			v135.voices[p133.id]:Stop()
		end
	end
	local v136 = p133.key == "frey" and p132.frey
	if not v136 then
		if p133.key == "jinhyeok" then
			v136 = p132.jinhyeok
		else
			v136 = false
		end
	end
	if v136 then
		v136 = v136[p133.id]
	end
	if v136 then
		v136.cast = nil
		if v136.voice then
			v136.voice:Stop()
		end
		if v136.ultVoice then
			v136.ultVoice:Stop()
		end
		if v136.current and v136.voices then
			v136.voices[v136.current]:Stop()
			v136.current = nil
		end
		if v136.basic then
			v136.basic = nil
			for _, v137 in ipairs(v136.basicLayers or {}) do
				v137.Visible = false
			end
		end
	end
end
local function v_u_147(p139, p140) -- name: pair
	-- upvalues: (copy) v_u_6
	local v141 = v_u_6[p140.link]
	local v142 = p139.unitMap[p140.a]
	local v143 = p139.unitMap[p140.partner]
	if v141 and (v142 and (v143 and v142.side == v143.side)) then
		local v144
		if v143 then
			v144 = (v143.key or v143.copiedKey) == "ny_aster"
		else
			v144 = v143
		end
		if not v144 then
			local v145 = v142
			v142 = v143
			v143 = v145
		end
		local v146
		if v143 then
			v146 = (v143.key or v143.copiedKey) == "ny_aster"
		else
			v146 = v143
		end
		if v146 and v142.key == v141[1] then
			return v143, v142
		end
	end
end
function v_u_5.prepare(p148, p149) -- name: prepare
	-- upvalues: (copy) v_u_147
	local v150 = p148.nyCombat
	if v150 then
		local v151 = v150.skip
		table.clear(v151)
		for _, v152 in ipairs(p149) do
			if v152.kind ~= "team_start" or not v_u_147(p148, v152) then
				continue
			end
			for _, v153 in ipairs(p149) do
				if v153.kind ~= "special" or v153.a ~= v152.a then
					continue
				end
				local v154 = v153.time - v152.time
				if math.abs(v154) >= 0.001 then
					continue
				end
				v150.skip[v153] = true
			end
		end
	end
end
local function v_u_159(p155, p156) -- name: beginLink
	-- upvalues: (copy) v_u_147, (copy) v_u_131, (copy) v_u_138, (copy) v_u_6
	local v157, v158 = v_u_147(p155, p156)
	if not v157 then
		return false
	end
	if v_u_131(p155, p156, v157, "link", p156.link .. (v157.awake and v158.awake and "A" or ""), v158) then
		v_u_138(p155, v158)
		p155:AbilityName(p155.unitMap[p156.a], v_u_6[p156.link][2])
		if p155.c.p.settings.fx then
			p155:FocusStage(p156.time, v_u_6[p156.link][3])
		end
	end
	return true
end
local v_u_160 = Color3.fromRGB(81, 238, 255)
local v_u_161 = Color3.fromRGB(255, 202, 85)
local v_u_162 = Color3.fromRGB(255, 94, 110)
local function v_u_176(p163, p164, p165, p166) -- name: contact
	-- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_160, (copy) v_u_161
	if p164 and p165.t then
		local v167 = p163.unitMap[p165.t]
		if v167 and v167.side ~= p164.side then
			p164.target = p165.t
			p164.lastContact = p165.time
			if p166 then
				p164.finished = true
			end
			local v168 = p163.c.p.settings
			if v168.fx then
				if p166 then
					p163.shakeAt = p163.clock
					p163.shakePower = 3
					if v168.flash then
						p163.flashAt = p163.clock
					end
				end
				if not (p164.sprite and p164.sprite.IsLoaded) then
					local v169 = p165.t
					local v170, v171 = p163:Point(v169, true)
					local v172 = p163.unitMap[v169]
					local v173 = p163.views[v169]
					local v174 = v173 and v173.bodyHeight or 140
					local v175
					if v_u_5.boss(p163, v172) then
						v175 = v171 - 121
					else
						v175 = v171 - v_u_7(v174 * 0.48, 55, 117)
					end
					p163:Burst(v170, v175, p164.awake and v_u_160 or v_u_161, p166 and 11 or 6, p166 and 205 or 130)
				end
			end
			if not (p164.channel and p164.channel.player.IsReady) then
				p163.c.audio:Play(p166 and "crit" or "hit")
			end
		end
	else
		return
	end
end
function v_u_5.event(p177, p178, p179, p180) -- name: event
	-- upvalues: (copy) v_u_90, (copy) v_u_6, (copy) v_u_159, (copy) v_u_176, (copy) v_u_131, (copy) v_u_5, (copy) v_u_7, (copy) v_u_160
	local v181 = p177.nyCombat
	local v182 = p178.kind
	if v181 and v181.skip[p178] then
		return true
	end
	if v182 == "wave" then
		if v181 then
			for v183 in pairs(v181.casts) do
				v_u_90(v181, v183)
			end
		end
		return false
	end
	if v182 == "team_start" and v_u_6[p178.link] then
		return v_u_159(p177, p178)
	end
	if not p179 then
		return false
	end
	local v184 = p179.id
	local v185 = p177.nyCombat
	if v185 then
		v185 = v185.owners[v184]
	end
	if (v182 == "team_contact" or v182 == "team_wind") and v_u_6[p178.link] then
		if v185 and (v185.link == p178.link and (p180 and p180.side ~= v185.side)) then
			if v182 == "team_contact" then
				v_u_176(p177, v185, p178, p178.finish)
			else
				v185.target = p180.id
			end
		end
		return true
	end
	if v185 and (v185.link and (p178.time >= v185.at and (p178.time < v185.at + v_u_6[v185.link][3] + 0.25 and (v182 == "special" or (v182 == "attack" or (v182 == "ud1_skill" or v182 == "ud1_contact")))))) then
		return true
	end
	local v186 = p177.c.p.settings
	local v187
	if p179 then
		v187 = (p179.key or p179.copiedKey) == "ny_aster"
	else
		v187 = p179
	end
	if not v187 then
		if not v_u_5.boss(p177, p179) then
			return false
		end
		if v182 == "attack" then
			v_u_131(p177, p178, p179, "punch", "bossNormal")
		elseif v182 == "special" then
			v_u_131(p177, p178, p179, "chime", "bossUlt")
			p177:AbilityName(p179, p178.name or "FINAL CHIME")
			if v186.fx then
				p177:FocusStage(p178.time, 1.25)
			end
		else
			if v182 ~= "beast" then
				return false
			end
			if p178.name == "CLOCK FRACTURE" then
				v_u_131(p177, p178, p179, "seal", "bossSeal")
			elseif p178.name == "SHATTER" then
				if v186.fx then
					local v188 = p179.id
					local v189, v190 = p177:Point(v188, true)
					local v191 = p177.unitMap[v188]
					local v192 = p177.views[v188]
					local v193 = v192 and v192.bodyHeight or 140
					local v194
					if v_u_5.boss(p177, v191) then
						v194 = v190 - 121
					else
						v194 = v190 - v_u_7(v193 * 0.48, 55, 117)
					end
					p177:Burst(v189, v194, v_u_160, 12, 210)
				end
				p177.c.audio:Play("shield")
			else
				p177.c.audio:Play("special")
			end
			p177:AbilityName(p179, p178.name or "BREAK THE SEAL")
		end
		return true
	end
	local v195 = p179.awake and "awake" or "base"
	if v182 == "attack" then
		v_u_131(p177, p178, p179, "shot")
		return true
	elseif v182 == "special" or v182 == "ud1_skill" then
		local v196 = v182 == "special"
		local v197 = v_u_131(p177, p178, p179, v196 and "ult" or "skill", v195 .. (v196 and "Ult" or "Skill"))
		if v197 then
			p177:AbilityName(p179, p178.name or (p179.special or "ASTER"))
			if v186.fx and v196 then
				p177:FocusStage(p178.time, v197.life - 0.8)
			end
		end
		return true
	else
		if v182 ~= "ud1_contact" then
			return false
		end
		if not v185 or v185.link then
			return true
		end
		local v198
		if p178.castAt then
			local v199 = p178.castAt - v185.at
			if math.abs(v199) >= 0.06 then
				return true
			end
			if p178.ultimate then
				v198 = p179.awake and 5 or 2
			else
				v198 = p179.awake and 3 or 2
			end
			v_u_176(p177, v185, p178, p178.beat == v198)
		else
			if p178.ultimate then
				v198 = p179.awake and 5 or 2
			else
				v198 = p179.awake and 3 or 2
			end
			v_u_176(p177, v185, p178, p178.beat == v198)
		end
		return true
	end
end
function v_u_5.hit(p200, p201, p202, p203, p204) -- name: hit
	-- upvalues: (copy) v_u_5, (copy) v_u_176, (copy) v_u_7, (copy) v_u_162
	if not p202 or p201.sourceKind == "gear" then
		return false
	end
	if p201.sourceKind == "combo" then
		return v_u_5.linked(p200, p202)
	end
	if not v_u_5.owns(p200, p202) then
		return false
	end
	local v205 = p202.id
	local v206 = p200.nyCombat
	if v206 then
		v206 = v206.owners[v205]
	end
	if p201.sourceKind == "ny_recoil" then
		v206 = p200.nyCombat
		if v206 then
			v206 = p200.nyCombat.seal[p202.id]
		end
	end
	if not (v206 and (p204 and p203)) then
		return false
	end
	if v206.kind == "shot" or v206.kind == "punch" then
		v_u_176(p200, v206, p201, p201.sourceKind == "ny_echo")
	elseif p201.sourceKind == "ny_bell" or p201.sourceKind == "ny_recoil" then
		if v206.lastContact then
			if p200.c.p.settings.fx then
				local v207 = p201.t
				local v208, v209 = p200:Point(v207, true)
				local v210 = p200.unitMap[v207]
				local v211 = p200.views[v207]
				local v212 = v211 and v211.bodyHeight or 140
				local v213
				if v_u_5.boss(p200, v210) then
					v213 = v209 - 121
				else
					v213 = v209 - v_u_7(v212 * 0.48, 55, 117)
				end
				p200:Burst(v208, v213, v_u_162, 7, 146)
			end
		else
			v_u_176(p200, v206, p201, true)
		end
	end
	return true
end
local v_u_214 = {
	["shot"] = {
		1,
		0.13,
		2,
		0.46,
		1,
		0.6,
		0
	},
	["baseSkill"] = {
		1,
		0.28,
		2,
		0.92,
		3,
		1.22,
		2,
		2.12,
		1,
		2.35,
		0
	},
	["awakeSkill"] = {
		1,
		0.28,
		2,
		0.64,
		1,
		0.86,
		2,
		1.28,
		3,
		1.71,
		2,
		2.46,
		1,
		2.69,
		0
	},
	["baseUlt"] = {
		1,
		0.28,
		3,
		1.39,
		2,
		1.75,
		3,
		2.44,
		2,
		3.25,
		3,
		3.33,
		1,
		3.57,
		0
	},
	["awakeUlt"] = {
		1,
		0.28,
		3,
		0.88,
		2,
		1.18,
		3,
		1.92,
		2,
		2.22,
		3,
		3.11,
		2,
		4.17,
		3,
		4.42,
		1,
		4.66,
		0
	}
}
local v_u_215 = {
	["ny_briar"] = {
		0,
		1.32,
		1,
		1.53,
		3,
		1.695,
		2,
		2.16,
		1,
		2.31,
		2,
		2.8,
		1,
		2.94,
		3,
		3.48,
		2,
		3.96,
		1,
		4.32,
		0
	},
	["ny_maw"] = {
		0,
		0.85,
		1,
		1.06,
		3,
		1.32,
		2,
		1.76,
		1,
		1.88,
		2,
		2.22,
		3,
		2.39,
		2,
		2.95,
		1,
		3.18,
		0
	},
	["ny_second"] = {
		0,
		1.95,
		1,
		2.22,
		3,
		2.47,
		2,
		2.98,
		1,
		3.18,
		3,
		3.62,
		2,
		4.12,
		1,
		4.54,
		0
	},
	["ny_arc"] = {
		0,
		1.53,
		1,
		1.95,
		3,
		2.33,
		2,
		2.93,
		1,
		3.04,
		3,
		3.78,
		2,
		4.26,
		1,
		4.69,
		0
	},
	["ny_gale"] = {
		0,
		0.85,
		1,
		1.07,
		3,
		1.39,
		2,
		1.96,
		1,
		2.43,
		3,
		3.24,
		2,
		3.9,
		1,
		4.3,
		0
	}
}
local v_u_216 = {
	["ny_gale"] = {
		0,
		1.31,
		1,
		1.72,
		2,
		2.16,
		1,
		2.28,
		2,
		2.63,
		1,
		2.83,
		3,
		3.67,
		1,
		4.07,
		0
	},
	["ny_arc"] = {
		0,
		0.85,
		4,
		1.01,
		3,
		1.1,
		2,
		1.23,
		5,
		1.45,
		4,
		1.56,
		2,
		1.67,
		5,
		1.94,
		2,
		2.2,
		4,
		2.48,
		0,
		2.86,
		4,
		3.12,
		3,
		3.44,
		2,
		4.07,
		4,
		4.56,
		0
	},
	["ny_briar"] = {
		0,
		-0.76,
		1,
		-0.6,
		2,
		-0.493,
		3,
		-0.39,
		4,
		-0.309,
		5,
		-0.225,
		6,
		-0.045,
		7,
		0.18,
		6,
		0.405,
		5,
		0.555,
		1,
		0.71,
		0
	},
	["ny_briarA"] = {
		0,
		-0.78,
		1,
		-0.62,
		2,
		-0.51,
		3,
		-0.38,
		4,
		-0.296,
		5,
		-0.192,
		6,
		0.125,
		7,
		0.43,
		1,
		0.665,
		0
	},
	["ny_maw"] = {
		0,
		-0.82,
		1,
		-0.663,
		2,
		-0.555,
		3,
		-0.446,
		9,
		-0.295,
		4,
		-0.21,
		5,
		-0.144,
		6,
		-0.065,
		10,
		-0.02,
		11,
		0.115,
		8,
		0.29,
		7,
		0.424,
		2,
		0.606,
		1,
		0.76,
		0
	},
	["ny_second"] = {
		"idle",
		0.84,
		"ready",
		1.08,
		"crouch",
		1.21,
		"run",
		1.49,
		"blade",
		1.67,
		"crouch",
		1.83,
		"run",
		2,
		"blade",
		2.13,
		"lift",
		2.28,
		"run",
		2.55,
		"crouch",
		2.74,
		"ready",
		3.05,
		"idle"
	},
	["ny_secondA"] = {
		"aura",
		0.83,
		"wind",
		0.99,
		"down",
		1.21,
		"charge",
		1.49,
		"aim",
		1.655,
		"down",
		1.81,
		"charge",
		1.99,
		"aim",
		2.16,
		"floor",
		2.32,
		"charge",
		2.59,
		"down",
		2.75,
		"wind",
		3.05,
		"aura"
	}
}
local function v_u_318(p217, p218, p219, p220, p221, p222, p223) -- name: movePartner
	-- upvalues: (copy) v_u_7, (copy) v_u_216
	local v224 = p220.link
	local v225 = 0
	local v226 = 0
	local v227 = p221 + 0.85
	if v224 == "ny_gale" then
		local v228 = v_u_7((v227 - 1.32) / 0.42999999999999994, 0, 1)
		local v229 = v228 * v228 * (3 - v228 * 2)
		local v230 = v_u_7((v227 - 3.72) / 0.5499999999999994, 0, 1)
		local v231 = 11 * (v229 * (1 - v230 * v230 * (3 - v230 * 2)))
		local v232 = -((v227 - 2.09) / 0.1) ^ 2
		local v233 = math.exp(v232)
		local v234 = -((v227 - 2.54) / 0.1) ^ 2
		local v235 = v233 + math.exp(v234)
		local v236 = -((v227 - 3.17) / 0.1) ^ 2
		v225 = v231 - 11 * (v235 + math.exp(v236))
		local v237 = -(p219.awake and 44 or 30)
		local v238 = v_u_7((v227 - 2.71) / 0.3500000000000001, 0, 1)
		local v239 = v238 * v238 * (3 - v238 * 2)
		local v240 = v_u_7((v227 - 3.23) / 0.69, 0, 1)
		v226 = v237 * (v239 * (1 - v240 * v240 * (3 - v240 * 2)))
	elseif v224 == "ny_arc" then
		local v241 = v_u_7((v227 - 0.86) / 0.41000000000000003, 0, 1)
		local v242 = v241 * v241 * (3 - v241 * 2)
		local v243 = v_u_7((v227 - 2.07) / 0.43999999999999995, 0, 1)
		local v244 = 10 * (v242 * (1 - v243 * v243 * (3 - v243 * 2)))
		local v245 = -((v227 - 1.36) / 0.1) ^ 2
		local v246 = math.exp(v245)
		local v247 = -((v227 - 1.81) / 0.1) ^ 2
		v225 = v244 - 6 * (v246 + math.exp(v247))
		local v248 = -(p219.awake and 26 or 13)
		local v249 = v_u_7((v227 - 0.85) / 0.7899999999999999, 0, 1)
		local v250 = v249 * v249 * (3 - v249 * 2)
		local v251 = v_u_7((v227 - 2.16) / 0.5999999999999996, 0, 1)
		local v252 = v248 * (v250 * (1 - v251 * v251 * (3 - v251 * 2)))
		local v253 = p219.awake and 17 or 7
		local v254 = v_u_7((v227 - 2.96) / 0.6499999999999999, 0, 1)
		local v255 = v254 * v254 * (3 - v254 * 2)
		local v256 = v_u_7((v227 - 4) / 0.5999999999999996, 0, 1)
		v226 = v252 - v253 * (v255 * (1 - v256 * v256 * (3 - v256 * 2)))
	elseif v224 == "ny_second" then
		local v257, v258 = p217:Point(p220.target, true)
		local v259 = v_u_7((v227 - 1.2) / 0.3400000000000001, 0, 1)
		local v260 = v259 * v259 * (3 - v259 * 2)
		local v261 = v_u_7((v227 - 2.24) / 0.43999999999999995, 0, 1)
		local v262 = v260 * (1 - v261 * v261 * (3 - v261 * 2))
		local v263 = v_u_7((v227 - 0.8) / 0.32000000000000006, 0, 1)
		local v264 = v263 * v263 * (3 - v263 * 2)
		local v265 = v_u_7((v227 - 1.23) / 0.24, 0, 1)
		local v266 = -18 * (v264 * (1 - v265 * v265 * (3 - v265 * 2)))
		local v267 = (v257 - p222) * p220.dir - 78
		local v268 = v266 + math.max(0, v267) * v262
		local v269 = v_u_7((v227 - 1.61) / 0.19999999999999996, 0, 1)
		local v270 = v269 * v269 * (3 - v269 * 2)
		local v271 = v_u_7((v227 - 1.86) / 0.18999999999999972, 0, 1)
		v225 = v268 - 64 * (v270 * (1 - v271 * v271 * (3 - v271 * 2)))
		local v272 = (v258 - p223) * v262
		local v273 = v_u_7((v227 - 1.32) / 0.19999999999999996, 0, 1)
		local v274 = v273 * v273 * (3 - v273 * 2)
		local v275 = v_u_7((v227 - 1.56) / 0.15999999999999992, 0, 1)
		local v276 = v272 - 24 * (v274 * (1 - v275 * v275 * (3 - v275 * 2)))
		local v277 = p219.awake and 65 or 49
		local v278 = v_u_7((v227 - 1.78) / 0.24999999999999978, 0, 1)
		local v279 = v278 * v278 * (3 - v278 * 2)
		local v280 = v_u_7((v227 - 2.08) / 0.2999999999999998, 0, 1)
		local v281 = v276 - v277 * (v279 * (1 - v280 * v280 * (3 - v280 * 2)))
		local v282 = -((v227 - 2.47) / 0.13) ^ 2
		v226 = v281 - 19 * math.exp(v282)
	elseif v224 == "ny_briar" then
		v227 = v227 - 1.55
		local v283 = v_u_7((v227 - -0.81) / 0.25, 0, 1)
		local v284 = v283 * v283 * (3 - v283 * 2)
		local v285 = v_u_7((v227 - -0.412) / 0.20199999999999999, 0, 1)
		local v286 = -12 * (v284 * (1 - v285 * v285 * (3 - v285 * 2)))
		local v287 = v_u_7((v227 - -0.46) / 0.25, 0, 1)
		local v288 = v287 * v287 * (3 - v287 * 2)
		local v289 = v_u_7((v227 - 0.34) / 0.42, 0, 1)
		local v290 = v286 + 17 * (v288 * (1 - v289 * v289 * (3 - v289 * 2)))
		local v291 = -((v227 - -0.049) / 0.064) ^ 2
		v225 = v290 - 6 * math.exp(v291)
		local v292 = -((v227 - -0.64) / 0.12) ^ 2
		local v293 = -4 * math.exp(v292)
		local v294 = v_u_7((v227 - -0.62) / 0.19, 0, 1)
		local v295 = v294 * v294 * (3 - v294 * 2)
		local v296 = v_u_7((v227 - -0.27) / 0.25, 0, 1)
		local v297 = v293 + 4 * (v295 * (1 - v296 * v296 * (3 - v296 * 2)))
		local v298 = -((v227 - 0.55) / 0.08) ^ 2
		v226 = v297 - 3 * math.exp(v298)
	elseif v224 == "ny_maw" then
		v227 = v227 - 3.75
		local v299 = v_u_7((v227 - -0.8) / 0.31000000000000005, 0, 1)
		local v300 = v299 * v299 * (3 - v299 * 2)
		local v301 = v_u_7((v227 - -0.32) / 0.186, 0, 1)
		local v302 = -15 * (v300 * (1 - v301 * v301 * (3 - v301 * 2)))
		local v303 = v_u_7((v227 - -0.329) / 0.27, 0, 1)
		local v304 = v303 * v303 * (3 - v303 * 2)
		local v305 = v_u_7((v227 - 0.115) / 0.615, 0, 1)
		local v306 = v302 + 27 * (v304 * (1 - v305 * v305 * (3 - v305 * 2)))
		local v307 = -((v227 - 0.054) / 0.038) ^ 2
		v225 = v306 - 5 * math.exp(v307)
		local v308 = v_u_7((v227 - -0.635) / 0.235, 0, 1)
		local v309 = v308 * v308 * (3 - v308 * 2)
		local v310 = v_u_7((v227 - -0.35) / 0.17099999999999999, 0, 1)
		local v311 = -7 * (v309 * (1 - v310 * v310 * (3 - v310 * 2)))
		local v312 = v_u_7((v227 - -0.14) / 0.13, 0, 1)
		local v313 = v312 * v312 * (3 - v312 * 2)
		local v314 = v_u_7((v227 - 0.12) / 0.2, 0, 1)
		v226 = v311 + 5 * (v313 * (1 - v314 * v314 * (3 - v314 * 2)))
	end
	local v315 = p219.awake and v_u_216[v224 .. "A"] or v_u_216[v224]
	local v316 = v315[1]
	for v317 = 2, #v315, 2 do
		if v227 < v315[v317] then
			break
		end
		v316 = v315[v317 + 1]
	end
	p218.lastHourPose = v316
	if v224 == "ny_second" then
		p218.jinPose = p218.lastHourPose
	end
	return p222 + v225 * p220.dir, p223 + v226, v226
end
local function v_u_390(p319, p320, p321, p322, p323, p324) -- name: heroPose
	-- upvalues: (copy) v_u_215, (copy) v_u_6, (copy) v_u_7, (copy) v_u_214, (copy) v_u_9
	local v325 = 0
	local v326 = p321.pose == "run" and 1 or 0
	local v327 = p322 and (p319.clock - p322.at or 0) or 0
	if not p322 then
		v381 = 0
		v384 = p319.clock - (p320.hitAt or -1)
		v385 = v_u_7((v384 - 0) / 0.055, 0, 1)
		v386 = v385 * v385 * (3 - v385 * 2)
		v387 = v_u_7((v384 - 0.07) / 0.10999999999999999, 0, 1)
		v388 = v386 * (1 - v387 * v387 * (3 - v387 * 2))
		v389 = v325 + (p321.awake and 7 - v_u_9(p319.clock * 3.1) * 3 or v_u_9(p319.clock * 3.8) * 1.8)
		p320.lastHourPose = v326
		p320.guardAngle = (v381 * -0.2 - 4 * v388) * (p321.side == 1 and 1 or -1)
		return p323 + v381 * (p321.side == 2 and -1 or 1), p324 - v389, -v389
	end
	if not p322.link then
		local v328 = v_u_214[p322.key or "shot"]
		v326 = v328[1]
		for v329 = 2, #v328, 2 do
			if v327 < v328[v329] then
				break
			end
			v326 = v328[v329 + 1]
		end
		if p322.kind == "shot" then
			local v330 = -((v327 - 0.07) / 0.055) ^ 2
			local v331 = -5 * math.exp(v330)
			local v332 = -((v327 - 0.23) / 0.12) ^ 2
			v381 = v331 + 8 * math.exp(v332)
			v384 = p319.clock - (p320.hitAt or -1)
			v385 = v_u_7((v384 - 0) / 0.055, 0, 1)
			v386 = v385 * v385 * (3 - v385 * 2)
			v387 = v_u_7((v384 - 0.07) / 0.10999999999999999, 0, 1)
			v388 = v386 * (1 - v387 * v387 * (3 - v387 * 2))
			v389 = v325 + (p321.awake and 7 - v_u_9(p319.clock * 3.1) * 3 or v_u_9(p319.clock * 3.8) * 1.8)
			p320.lastHourPose = v326
			p320.guardAngle = (v381 * -0.2 - 4 * v388) * (p321.side == 1 and 1 or -1)
			return p323 + v381 * (p321.side == 2 and -1 or 1), p324 - v389, -v389
		end
		if p322.kind ~= "skill" then
			local v333 = p321.awake and 4.66 or 3.57
			local v334 = v333 - 0.37
			local v335 = v_u_7((v327 - 0) / 0.55, 0, 1)
			local v336 = v335 * v335 * (3 - v335 * 2)
			local v337 = v_u_7((v327 - v334) / (v333 - v334), 0, 1)
			local v338 = v336 * (1 - v337 * v337 * (3 - v337 * 2))
			local v339 = v_u_7((v327 - 0) / 0.27, 0, 1)
			local v340 = v339 * v339 * (3 - v339 * 2)
			local v341 = v_u_7((v327 - 0.27) / 0.24, 0, 1)
			v381 = -7 * (v340 * (1 - v341 * v341 * (3 - v341 * 2))) + 6 * v338
			local v342 = (p321.awake and 37 or 19) * v338
			local v343, v344, v345, v346
			if p321.awake then
				local v347 = v_u_7((v327 - 0.35) / 0.4600000000000001, 0, 1)
				local v348 = v347 * v347 * (3 - v347 * 2)
				local v349 = v_u_7((v327 - 3.27) / 0.31999999999999984, 0, 1)
				local v350 = 13 * (v348 * (1 - v349 * v349 * (3 - v349 * 2)))
				local v351 = -((v327 - 3.7) / 0.14) ^ 2
				v343 = v350 - 10 * math.exp(v351)
				if v343 then
					v325 = v342 + v343
				else
					v344 = v_u_7((v327 - 0.4) / 0.9700000000000001, 0, 1)
					v345 = v344 * v344 * (3 - v344 * 2)
					v346 = v_u_7((v327 - 2.45) / 0.3999999999999999, 0, 1)
					v343 = 16 * (v345 * (1 - v346 * v346 * (3 - v346 * 2)))
					v325 = v342 + v343
				end
			else
				v344 = v_u_7((v327 - 0.4) / 0.9700000000000001, 0, 1)
				v345 = v344 * v344 * (3 - v344 * 2)
				v346 = v_u_7((v327 - 2.45) / 0.3999999999999999, 0, 1)
				v343 = 16 * (v345 * (1 - v346 * v346 * (3 - v346 * 2)))
				v325 = v342 + v343
			end
			v384 = p319.clock - (p320.hitAt or -1)
			v385 = v_u_7((v384 - 0) / 0.055, 0, 1)
			v386 = v385 * v385 * (3 - v385 * 2)
			v387 = v_u_7((v384 - 0.07) / 0.10999999999999999, 0, 1)
			v388 = v386 * (1 - v387 * v387 * (3 - v387 * 2))
			v389 = v325 + (p321.awake and 7 - v_u_9(p319.clock * 3.1) * 3 or v_u_9(p319.clock * 3.8) * 1.8)
			p320.lastHourPose = v326
			p320.guardAngle = (v381 * -0.2 - 4 * v388) * (p321.side == 1 and 1 or -1)
			return p323 + v381 * (p321.side == 2 and -1 or 1), p324 - v389, -v389
		end
		local v352 = p321.awake and 2.69 or 2.35
		local v353 = v_u_7((v327 - 0) / 0.23, 0, 1)
		local v354 = v353 * v353 * (3 - v353 * 2)
		local v355 = v_u_7((v327 - 0.23) / 0.15, 0, 1)
		local v356 = -8 * (v354 * (1 - v355 * v355 * (3 - v355 * 2)))
		local v357 = v352 - 0.45
		local v358 = v_u_7((v327 - 0.26) / 0.19, 0, 1)
		local v359 = v358 * v358 * (3 - v358 * 2)
		local v360 = v_u_7((v327 - v357) / (v352 - v357), 0, 1)
		v381 = v356 + 14 * (v359 * (1 - v360 * v360 * (3 - v360 * 2)))
		local v361 = v352 - 0.45
		local v362 = v_u_7((v327 - 0.2) / 0.14999999999999997, 0, 1)
		local v363 = v362 * v362 * (3 - v362 * 2)
		local v364 = v_u_7((v327 - v361) / (v352 - v361), 0, 1)
		v325 = 4 * (v363 * (1 - v364 * v364 * (3 - v364 * 2)))
		v384 = p319.clock - (p320.hitAt or -1)
		v385 = v_u_7((v384 - 0) / 0.055, 0, 1)
		v386 = v385 * v385 * (3 - v385 * 2)
		v387 = v_u_7((v384 - 0.07) / 0.10999999999999999, 0, 1)
		v388 = v386 * (1 - v387 * v387 * (3 - v387 * 2))
		v389 = v325 + (p321.awake and 7 - v_u_9(p319.clock * 3.1) * 3 or v_u_9(p319.clock * 3.8) * 1.8)
		p320.lastHourPose = v326
		p320.guardAngle = (v381 * -0.2 - 4 * v388) * (p321.side == 1 and 1 or -1)
		return p323 + v381 * (p321.side == 2 and -1 or 1), p324 - v389, -v389
	end
	local v365 = v327 + 0.85
	local v366 = v_u_215[p322.link]
	v326 = v366[1]
	for v367 = 2, #v366, 2 do
		if v365 < v366[v367] then
			break
		end
		v326 = v366[v367 + 1]
	end
	local v368 = p322.link == "ny_second" and 1.1 or (p322.link == "ny_briar" and 0.47 or (p322.link == "ny_arc" and 0.64 or 0))
	local v369 = p322.link == "ny_maw" and 1.87 or v_u_6[p322.link][3]
	local v370 = v368 + 0.42
	local v371 = v369 + 0.11
	local v372 = v369 + 0.66
	local v373 = v_u_7((v327 - v368) / (v370 - v368), 0, 1)
	local v374 = v373 * v373 * (3 - v373 * 2)
	local v375 = v_u_7((v327 - v371) / (v372 - v371), 0, 1)
	local v376 = v374 * (1 - v375 * v375 * (3 - v375 * 2))
	local v377 = 8 * v376
	local v378 = -((v327 - (v368 + 0.17)) / 0.12) ^ 2
	local v379 = v377 - 10 * math.exp(v378)
	local v380 = -((v327 - (v369 - 0.23)) / 0.12) ^ 2
	local v381 = v379 + 7 * math.exp(v380)
	local v382 = (p321.awake and 22 or 10) * v376
	local v383 = -((v327 - (v369 - 0.32)) / 0.22) ^ 2
	v325 = v382 + 7 * math.exp(v383)
	local v384 = p319.clock - (p320.hitAt or -1)
	local v385 = v_u_7((v384 - 0) / 0.055, 0, 1)
	local v386 = v385 * v385 * (3 - v385 * 2)
	local v387 = v_u_7((v384 - 0.07) / 0.10999999999999999, 0, 1)
	local v388 = v386 * (1 - v387 * v387 * (3 - v387 * 2))
	local v389 = v325 + (p321.awake and 7 - v_u_9(p319.clock * 3.1) * 3 or v_u_9(p319.clock * 3.8) * 1.8)
	p320.lastHourPose = v326
	p320.guardAngle = (v381 * -0.2 - 4 * v388) * (p321.side == 1 and 1 or -1)
	return p323 + v381 * (p321.side == 2 and -1 or 1), p324 - v389, -v389
end
function v_u_5.motion(p391, p392, p393, p394, p395, p396) -- name: motion
	-- upvalues: (copy) v_u_390, (copy) v_u_318, (copy) v_u_5, (copy) v_u_7, (copy) v_u_9
	local v397 = p393.id
	local v398 = p391.nyCombat
	if v398 then
		v398 = v398.owners[v397]
	end
	p392.lastHourPose = nil
	local v399
	if p393 then
		v399 = p393.hp > 0
	else
		v399 = p393
	end
	if not v399 then
		return p394, p395, p396
	end
	local v400
	if p393 then
		v400 = (p393.key or p393.copiedKey) == "ny_aster"
	else
		v400 = p393
	end
	if v400 then
		return v_u_390(p391, p392, p393, v398, p394, p395)
	end
	if v398 and (v398.link and v398.partner == p393.id) then
		return v_u_318(p391, p392, p393, v398, p391.clock - v398.at, p394, p395)
	end
	if not v_u_5.boss(p391, p393) then
		return p394, p395, p396
	end
	local v401 = p391.clock
	local v402 = v398 and v398.kind == "punch" and (v401 - v398.at or -3) or -3
	local v403 = v398 and v398.kind == "chime" and (v401 - v398.at or -3) or -3
	local v404 = v401 - (p392.hitAt or -1)
	local v405 = v_u_7((v404 - 0) / 0.05, 0, 1)
	local v406 = v405 * v405 * (3 - v405 * 2)
	local v407 = v_u_7((v404 - 0.08) / 0.14, 0, 1)
	local v408 = v406 * (1 - v407 * v407 * (3 - v407 * 2))
	local v409 = v_u_7((v403 - 0.92) / 0.32999999999999996, 0, 1)
	local v410 = v409 * v409 * (3 - v409 * 2)
	local v411 = v_u_7((v403 - 1.46) / 0.73, 0, 1)
	local v412 = v410 * (1 - v411 * v411 * (3 - v411 * 2))
	local v413 = v_u_7((v402 - 0.03) / 0.35, 0, 1)
	local v414 = v413 * v413 * (3 - v413 * 2)
	local v415 = v_u_7((v402 - 0.82) / 0.42000000000000004, 0, 1)
	local v416 = v414 * (1 - v415 * v415 * (3 - v415 * 2))
	local v417 = v_u_9(v401 * 1.5) * 3 - 16 * v416 - 10 * v412
	local v418 = v401 * 2.42
	local v419 = math.cos(v418) * 6
	local v420 = v_u_7((v403 - 0) / 0.49, 0, 1)
	local v421 = v420 * v420 * (3 - v420 * 2)
	local v422 = v_u_7((v403 - 1) / 0.5, 0, 1)
	local v423 = v419 - 17 * (v421 * (1 - v422 * v422 * (3 - v422 * 2)))
	local v424 = -((v403 - 1.37) / 0.16) ^ 2
	local v425 = v423 + 18 * math.exp(v424) - 7 * v408
	p392.guardAngle = v_u_9(v401 * 2) * 1.7 + 4 * v408 - 7 * v416
	return p394 + v417, p395 + v425, v425
end
function v_u_5.partner(p426, p427, p428) -- name: partner
	-- upvalues: (copy) v_u_8, (copy) v_u_1, (copy) v_u_9
	local v429 = p427.lastHourPose
	if v429 then
		local v430
		if p428 then
			v430 = (p428.key or p428.copiedKey) == "ny_aster"
		else
			v430 = p428
		end
		if not v430 then
			local v431 = p427.image
			local v432 = p428.side == 2 and -1 or 1
			if p428.key == "frey" then
				local v433 = v429 + (p428.awake and 8 or 0)
				local v434 = v433 % 4 * 256
				local v435 = v433 / 4
				local v436 = math.floor(v435) * 256
				v431.ImageRectOffset = Vector2.new(v434 + (v432 < 0 and 256 or 0), v436)
				v431.ImageRectSize = Vector2.new(256 * v432, 256)
				return
			elseif p428.key == "sera" then
				local v437 = v429 * 256
				local v438 = v429 == 0 and 222 or 255
				if p428.awake and v429 == 1 then
					v438 = 257
					v437 = 248
				elseif p428.awake and v429 == 2 then
					v437 = 509
				end
				local v439 = p428.awake and 256 or 0
				v431.ImageRectOffset = Vector2.new(v437 + (v432 < 0 and v438 and v438 or 0), v439)
				v431.ImageRectSize = Vector2.new(v438 * v432, 254)
				local v440 = v_u_8(v438 * 174 / 254)
				local v441 = 85 - v440 * 0.5
				v431.Size = UDim2.fromOffset(v_u_8(v440), 174)
				v431.Position = UDim2.fromOffset(v_u_8(v441), 7)
			elseif p428.key == "ud1_tide" or p428.key == "ud1_greed" then
				local v442 = p428.key == "ud1_tide"
				local v443 = v442 and require(v_u_1.UD1TideV08) or require(v_u_1.UD1GreedAtlas)
				local v444 = (p428.awake and v443.Awake or v443.Base)[v429 + 1]
				local v445 = v431:FindFirstChild("UD1Preview")
				local v446 = v442 and p426.tideV05 or p426.greedA
				if v444 and (v445 and v445:IsA("ImageLabel")) then
					v445.Image = v443.Sheets[v444[9]]
					local v447 = v444[1]
					local v448 = v444[2]
					local v449 = v444[3]
					local v450 = v444[4]
					v445.ImageRectOffset = Vector2.new(v447 + (v432 < 0 and v449 and v449 or 0), v448)
					v445.ImageRectSize = Vector2.new(v449 * v432, v450)
					local v451 = 85 + v432 * (v444[5] * 0.5 - v444[7])
					local v452 = 180 + (v444[6] * 0.5 - v444[8]) - ((v442 or not p428.awake) and 0 or (v_u_9(4 * p426.clock) * 3 + 8 or 0))
					local v453 = v444[5]
					local v454 = v444[6]
					v445.Size = UDim2.fromOffset(v_u_8(v453), (v_u_8(v454)))
					v445.Position = UDim2.fromOffset(v_u_8(v451), (v_u_8(v452)))
					if v446 and v446.paint then
						v446.paint[v445] = nil
					end
				end
			end
		end
	end
end
local v_u_455 = {
	{ 25, -66 },
	{ 26, -55 },
	{ 42, -56 },
	{ 34, -86 },
	{ 30, -67 },
	{ 26, -57 },
	{ 49, -58 },
	{ 35, -89 }
}
local v_u_456 = {
	{ 1, -17 },
	{ 8, -13 },
	{ 14, -2 },
	{ 4, -16 }
}
local function v_u_490(p457, p458, p459) -- name: showAster
	-- upvalues: (copy) v_u_2, (copy) v_u_7, (copy) v_u_455, (copy) v_u_456, (copy) v_u_9, (copy) v_u_8
	local v460 = p458.image
	local v461 = p459.side == 2
	local v462 = p458.lastHourPose or 0
	v460.ZIndex = 3
	v460.AnchorPoint = Vector2.new(0.5, 0.9333333333333333)
	v460.ScaleType = Enum.ScaleType.Stretch
	v460.Size = UDim2.fromOffset(196, 196)
	v460.Position = UDim2.fromOffset(85, 180)
	v460.Visible = v_u_2.frame(v460, (p459.awake and "awake" or "base") .. v462, 0, v461)
	local v463 = p457.c.p.settings.fx
	local v464 = p457.clock
	local v465 = p458.deadAt and (v_u_7((v464 - p458.deadAt) / 0.38, 0, 1) or 0) or 0
	if p459.awake and (v463 and not p458.nyAura) then
		local v466 = p458.frame
		local v467 = Instance.new("ImageLabel")
		v467.Name = "AstralDial"
		v467.BackgroundTransparency = 1
		v467.AnchorPoint = Vector2.new(0.5, 0.5)
		v467.ResampleMode = Enum.ResamplerMode.Pixelated
		v467.ZIndex = 1
		v467.Visible = false
		v467.Parent = v466
		p458.nyAura = v467
		local v468 = p458.nyAura
		v468.Size = UDim2.fromOffset(272, 272)
		v468.Position = UDim2.fromOffset(85, 94)
	end
	if p458.nyAura then
		local v469 = p458.nyAura
		local v470
		if v463 then
			if p459.awake == true then
				v470 = v_u_2.frame(p458.nyAura, "aura", v464, v461)
			else
				v470 = false
			end
		else
			v470 = v463
		end
		v469.Visible = v470
		p458.nyAura.ImageTransparency = v465
	end
	if not p458.nyGlass then
		local v471 = p458.frame
		local v472 = Instance.new("ImageLabel")
		v472.Name = "LivingHourglass"
		v472.BackgroundTransparency = 1
		v472.AnchorPoint = Vector2.new(0.5, 0.5)
		v472.ResampleMode = Enum.ResamplerMode.Pixelated
		v472.ZIndex = 4
		v472.Visible = false
		v472.Parent = v471
		p458.nyGlass = v472
		p458.nyGlass.Visible = v_u_2.frame(p458.nyGlass, "glass", 0, v461)
	end
	local v473 = v_u_455[v462 + 1 + (p459.awake and 4 or 0)]
	local v474 = v_u_456[v462 + 1]
	local v475 = (v462 == 0 and 27 or 31) * 1.309090909090909
	local v476 = v461 and -1 or 1
	local v477 = (v473[1] + v474[1]) * 1.309090909090909 * v476
	local v478 = (v473[2] + v474[2] + v_u_9(v464 * 5) * 1.5) * 1.309090909090909
	local v479 = p459.id
	local v480 = p457.nyCombat
	if v480 then
		v480 = v480.owners[v479]
	end
	local v481
	if v480 and v480.kind == "ult" then
		local v482 = p459.awake and 2.07 or 1.54
		local v483 = v464 - v480.at
		local v484 = v482 + 0.83
		local v485 = v_u_7((v483 - v482) / (v484 - v482), 0, 1)
		v481 = 360 * (v485 * v485 * (3 - v485 * 2))
	else
		v481 = 0
	end
	p458.nyOriginX = v477
	p458.nyOriginY = v478
	local v486 = p458.nyGlass
	local v487 = 85 + v477
	local v488 = 180 + v478
	local v489 = v475 * 166 / 210
	v486.Size = UDim2.fromOffset(v_u_8(v489), (v_u_8(v475)))
	v486.Position = UDim2.fromOffset(v_u_8(v487), (v_u_8(v488)))
	p458.nyGlass.Rotation = v476 * (v481 + (v462 == 2 and 23 or (v462 == 1 and -11 or 0)) + v_u_9(v464 * 4) * 3)
	p458.nyGlass.ImageTransparency = v465
	p458.bodyHeight = p459.awake and v463 and 183 or 145
end
local function v_u_562(p_u_491, p_u_492, p493) -- name: showMeridian
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_7, (copy) v_u_9, (copy) v_u_5, (copy) v_u_8
	local v494 = p_u_492.image
	if not p_u_492.nyFists then
		v494.ZIndex = 2
		v494.AnchorPoint = Vector2.new(0.5, 0.5)
		v494.ScaleType = Enum.ScaleType.Stretch
		v494.Size = UDim2.fromOffset(159, 205)
		v494.Position = UDim2.fromOffset(85, 59)
		v494.Visible = v_u_2.frame(v494, "boss", 0, false)
		p_u_492.nyFists = {}
		for v495, v496 in ipairs({ "bossLeft", "bossRight" }) do
			local v497 = p_u_492.frame
			local v498 = Instance.new("ImageLabel")
			v498.Name = v496
			v498.BackgroundTransparency = 1
			v498.AnchorPoint = Vector2.new(0.5, 0.5)
			v498.ResampleMode = Enum.ResamplerMode.Pixelated
			v498.ZIndex = 4
			v498.Visible = false
			v498.Parent = v497
			v498.Visible = v_u_2.frame(v498, v496, 0, false)
			p_u_492.nyFists[v495] = v498
		end
		p_u_492.shadow.Size = UDim2.fromOffset(149, 22)
	end
	p_u_492.bodyHeight = 222
	local v499 = p493.id
	local v_u_500 = p_u_491.nyCombat
	if v_u_500 then
		v_u_500 = v_u_500.owners[v499]
	end
	local v501 = p_u_491.nyCombat
	if v501 then
		v501 = p_u_491.nyCombat.seal[p493.id]
	end
	local v_u_502 = p_u_491.clock
	local v503 = v_u_500 and v_u_500.kind == "punch" and (v_u_502 - v_u_500.at or -3) or -3
	local v504 = v_u_500 and v_u_500.kind == "chime" and (v_u_502 - v_u_500.at or -3) or -3
	local v_u_505
	if v501 then
		local v506 = v_u_3.elapsed(v501, v_u_502)
		local v507 = v_u_7((v506 - 0.34) / 0.10999999999999999, 0, 1)
		local v508 = v507 * v507 * (3 - v507 * 2)
		local v509 = v_u_7((v506 - 0.54) / 0.31999999999999995, 0, 1)
		v_u_505 = v508 * (1 - v509 * v509 * (3 - v509 * 2)) or 0
	else
		v_u_505 = 0
	end
	local v510 = v_u_7((v504 - -0.06) / 0.45, 0, 1)
	local v511 = v510 * v510 * (3 - v510 * 2)
	local v512 = v_u_7((v504 - 0.96) / 0.40000000000000013, 0, 1)
	local v_u_513 = v511 * (1 - v512 * v512 * (3 - v512 * 2))
	local v514 = v_u_7((v504 - 0.99) / 0.26, 0, 1)
	local v515 = v514 * v514 * (3 - v514 * 2)
	local v516 = v_u_7((v504 - 1.41) / 0.8899999999999999, 0, 1)
	local v_u_517 = v515 * (1 - v516 * v516 * (3 - v516 * 2))
	local v518 = -((v_u_502 - (p_u_492.hitAt or -1)) / 0.095) ^ 2
	local v_u_519 = math.exp(v518)
	local v_u_520 = p_u_492.deadAt and (v_u_7((v_u_502 - p_u_492.deadAt) / 0.38, 0, 1) or 0) or 0
	for v_u_521, v522 in ipairs(p_u_492.nyFists) do
		local v_u_523 = v_u_521 - 1
		local v_u_524 = v_u_521 == 1 and -1 or 1
		local function v555(p525) -- name: sample
			-- upvalues: (copy) v_u_523, (ref) v_u_7, (copy) v_u_524, (copy) v_u_502, (ref) v_u_9, (copy) v_u_513, (copy) v_u_505, (copy) v_u_517, (copy) v_u_519, (copy) v_u_520, (copy) v_u_500, (copy) p_u_492, (copy) p_u_491, (ref) v_u_5, (copy) v_u_521
			local v526 = -0.02 + v_u_523 * 0.23
			local v527 = 0.13 + v_u_523 * 0.32
			local v528 = 0.17 + v_u_523 * 0.32
			local v529 = 0.33 + v_u_523 * 0.35
			local v530 = v_u_7((p525 - v526) / (v527 - v526), 0, 1)
			local v531 = v530 * v530 * (3 - v530 * 2)
			local v532 = v_u_7((p525 - v528) / (v529 - v528), 0, 1)
			local v533 = v531 * (1 - v532 * v532 * (3 - v532 * 2))
			local v534 = 0.17 + v_u_523 * 0.34
			local v535 = 0.38 + v_u_523 * 0.38
			local v536 = 0.45 + v_u_523 * 0.38
			local v537 = 0.95 + v_u_523 * 0.38
			local v538 = v_u_7((p525 - v534) / (v535 - v534), 0, 1)
			local v539 = v538 * v538 * (3 - v538 * 2)
			local v540 = v_u_7((p525 - v536) / (v537 - v536), 0, 1)
			local v541 = v539 * (1 - v540 * v540 * (3 - v540 * 2))
			local v542 = 85 + 83 * v_u_524 + v_u_9(v_u_502 * 2.4 + v_u_524) * 3 + v533 * 32 + v_u_513 * (v_u_523 == 1 and 3 or 7) + v_u_505 * v_u_524 * 12 - 30 * v_u_517 + v_u_524 * (9 * v_u_519 + 20 * v_u_520)
			local v543 = v_u_9(3.2 * v_u_502 + v_u_523 * 2.8) * 10 + 83 - v533 * 33 - 31 * v_u_505 - v_u_513 * 76 + 43 * v_u_517 + v_u_520 * 46
			if v541 > 0 and (v_u_500 and p_u_492.x) then
				local v544 = p_u_491
				local v545 = v_u_500.target
				local v546, v547 = v544:Point(v545, true)
				local v548 = v544.unitMap[v545]
				local v549 = v544.views[v545]
				local v550 = v549 and v549.bodyHeight or 140
				local v551
				if v_u_5.boss(v544, v548) then
					v551 = v547 - 121
				else
					v551 = v547 - v_u_7(v550 * 0.48, 55, 117)
				end
				v542 = v542 + (v546 - p_u_492.x + 85 + 17 + 6 * v_u_523 - v542) * v541
				v543 = v543 + ((v551 - p_u_492.y + 180 - 11 * v_u_523 - v543) * v541 - v_u_9(v541 * 3.141592653589793) * (v_u_523 == 1 and 75 or -33))
			end
			local v552 = v_u_9(2.84 * v_u_502 + v_u_524) * 0.13 + 0.69 * v541 + 0.24 * v533 - v_u_524 * 1.25 * v_u_513 - 0.59 * v_u_517
			local v553 = math.deg(v552) + v_u_524 * v_u_520 * 35
			local v554 = 0.9 + 0.48 * v541 + 0.14 * v_u_513 + 0.1 * v_u_517
			return v542, v543, v553, (v_u_521 == 1 and 97 or 92) * v554, (v_u_521 == 1 and 92 or 87) * v554
		end
		local v556, v557, v558, v559, v560 = v555(v503)
		v522.Rotation = v558
		v522.Size = UDim2.fromOffset(v_u_8(v559), (v_u_8(v560)))
		v522.Position = UDim2.fromOffset(v_u_8(v556), (v_u_8(v557)))
		local v561 = p_u_491.c.p.settings
		if v_u_500 and (v561.fx and not v561.dataSaver) then
			v_u_3.fist(v_u_500, p_u_492, v_u_521, v503, v522, v555)
		elseif v_u_500 and v_u_500.trails then
			v_u_3.hide(v_u_500)
		end
		v522.ImageTransparency = v_u_520
	end
end
function v_u_5.actor(p563, p564, p565) -- name: actor
	-- upvalues: (copy) v_u_490, (copy) v_u_5, (copy) v_u_562
	local v566
	if p565 then
		v566 = (p565.key or p565.copiedKey) == "ny_aster"
	else
		v566 = p565
	end
	if v566 then
		v_u_490(p563, p564, p565)
		return true
	end
	if not v_u_5.boss(p563, p565) then
		return false
	end
	v_u_562(p563, p564, p565)
	return true
end
local v567 = Color3.fromRGB(104, 255, 186)
local v568 = Color3.fromRGB(74, 159, 255)
local v_u_569 = Color3.fromRGB(255, 251, 220)
local v_u_570 = {
	["shot"] = {
		{ 0.135, 0.4, v_u_161 }
	},
	["baseSkill"] = {
		{ 0.34, 0.85, v_u_161 },
		{ 1.13, 1.75, v_u_160 }
	},
	["awakeSkill"] = {
		{ 0.155, 0.65, v_u_160 },
		{ 0.73, 1.25, v_u_161 },
		{ 1.49, 2.05, v_u_160 }
	},
	["baseUlt"] = {
		{ 0.55, 1.35, v_u_161 },
		{ 2.13, 2.75, v_u_160 }
	},
	["awakeUlt"] = {
		{ 0.3, 1, v_u_160 },
		{ 0.93, 1.55, v_u_161 },
		{ 1.48, 2.1, v_u_160 },
		{ 2.07, 2.65, v_u_161 },
		{ 2.88, 3.5, v_u_160 }
	},
	["ny_gale"] = {
		{ 0.5, 0.9, v_u_161 },
		{
			1.15,
			1.5,
			v567,
			true
		},
		{
			1.6,
			1.95,
			v567,
			true
		},
		{
			2.23,
			2.8,
			v567,
			true
		}
	},
	["ny_arc"] = {
		{
			0.44,
			0.8,
			v568,
			true
		},
		{
			0.89,
			1.25,
			v568,
			true
		},
		{ 1.45, 1.95, v_u_161 },
		{ 2.66, 3.1, v_u_160 }
	},
	["ny_briar"] = {
		{ 0.86, 1.2, v_u_161 },
		{ 1.46, 1.8, v_u_160 },
		{ 2.29, 2.8, v_u_161 }
	},
	["ny_maw"] = {
		{ 0.45, 0.85, v_u_161 },
		{ 0.97, 1.35, v_u_160 },
		{ 1.47, 1.85, v_u_161 }
	},
	["ny_second"] = {
		{ 1.58, 2, v_u_160 },
		{ 2.59, 2.95, v_u_161 }
	}
}
local function v_u_620(p571, p572, p573, p574, p575) -- name: trace
	-- upvalues: (copy) v_u_570, (copy) v_u_7, (copy) v_u_160, (copy) v_u_9, (copy) v_u_8, (copy) v_u_569
	local v576 = v_u_570[p572.link or (p572.key or "shot")]
	if v576 then
		local v577 = nil
		local v578 = nil
		for v579, v580 in ipairs(v576) do
			if v580[1] > p573 or p573 >= v580[2] then
				continue
			end
			v578 = v579
			v577 = v580
		end
		if v577 then
			local v581 = p571.views[v577[4] and p572.partner or p572.id]
			if v581 and v581.x then
				if not p572.streak then
					local v582 = Instance.new("Frame")
					v582.Name = "TickTrail"
					v582.BackgroundTransparency = 1
					v582.Size = UDim2.fromScale(1, 1)
					v582.ZIndex = 89
					v582.Parent = p571.effects
					p572.streak = v582
					p572.pixels = {}
					for v583 = 1, 12 do
						local v584 = Instance.new("Frame")
						v584.AnchorPoint = Vector2.new(0.5, 0.5)
						v584.BorderSizePixel = 0
						v584.ZIndex = 14 - v583
						v584.Parent = v582
						p572.pixels[v583] = v584
					end
				end
				p572.streak.Visible = true
				if p572.originIndex ~= v578 then
					p572.originIndex = v578
					p572.ox = v581.x + (v581.nyOriginX or p572.dir * (p572.link == "ny_gale" and 85 or 54))
					p572.oy = v581.y + (v581.nyOriginY or (p572.link == "ny_gale" and v578 == 4 and -142 or -96))
				end
				local v585 = p572.ox
				local v586 = p572.oy
				local v587 = p574 - v585
				local v588 = p575 - v586
				local v589 = v587 * v587 + v588 * v588
				local v590 = math.sqrt(v589)
				local v591 = p572.kind == "shot"
				local v592
				if v591 then
					v592 = 1
				else
					local v593 = 1 - 141 / math.max(v590, 1)
					v592 = math.max(0.17, v593)
				end
				local v594 = (p573 - v577[1]) / (v577[2] - v577[1]) * (v591 and 1 or 1.33)
				local v595 = v590 / 300
				local v596 = math.min(1, v595) * (v591 and 25 or (v578 % 2 == 0 and -30 or 49))
				local v597
				if v591 then
					v597 = 1
				else
					local v598 = v_u_7((v594 - 0.87) / 0.2599999999999999, 0, 1)
					v597 = 1 - v598 * v598 * (3 - v598 * 2)
				end
				local v599 = v591 and p572.awake and v_u_160 or v577[3]
				for v600, v601 in ipairs(p572.pixels) do
					local v602 = v594 - (v600 <= 3 and 0 or (v600 - 3) * 0.026)
					local v603
					if v602 >= 0 then
						v603 = v597 > 0.01
					else
						v603 = false
					end
					v601.Visible = v603
					if not v601.Visible then
						continue
					end
					local v604 = v_u_7(v602, 0, 1)
					local v605 = v604 * v592
					local v606 = v588 * v592
					local v607 = v596 * 3.141592653589793
					local v608 = 3.141592653589793 * v604
					local v609 = v606 - v607 * math.cos(v608)
					local v610 = v587 * v592
					local v611 = math.atan2(v609, v610)
					local v612 = 10 - v600 * 0.72
					local v613 = math.max(2, v612)
					local v614 = v600 > 3 and ((v600 % 2 == 0 and 1 or -1) * 2 or 0) or 0
					local v615 = v585 + v587 * v605
					local v616 = v586 + v588 * v605 - v596 * v_u_9(v604 * 3.141592653589793) + v614
					local v617 = v600 == 1 and 22 or (v600 == 2 and 4 or (v600 == 3 and 16 or v613 * 1.85))
					local v618 = v600 == 1 and 4 or (v600 == 2 and 15 or (v600 == 3 and 11 or v613))
					v601.Size = UDim2.fromOffset(v_u_8(v617), (v_u_8(v618)))
					v601.Position = UDim2.fromOffset(v_u_8(v615), (v_u_8(v616)))
					v601.Rotation = math.deg(v611)
					local v619
					if v600 < 3 or v600 == 5 then
						v619 = v_u_569 or v599
					else
						v619 = v599
					end
					v601.BackgroundColor3 = v619
					v601.BackgroundTransparency = 1 - v597 * (v600 <= 3 and 1 or 1 - v600 * 0.067)
				end
			end
		else
			if p572.streak then
				p572.streak.Visible = false
			end
			return
		end
	else
		return
	end
end
local function v_u_645(p621, p622, p623, p624) -- name: renderCast
	-- upvalues: (copy) v_u_3, (copy) v_u_90, (copy) v_u_104, (copy) v_u_86, (copy) v_u_5, (copy) v_u_7, (copy) v_u_8, (copy) v_u_2, (copy) v_u_620
	local v625 = v_u_3.elapsed(p623, p621.clock)
	if v625 < 0 then
		local v626 = p623.channel
		if v626 then
			v626.player:Stop()
			v626.used = false
			p623.channel = nil
		end
		if p623.sprite then
			p623.sprite.Visible = false
		end
		if p623.streak then
			p623.streak.Visible = false
		end
		return
	else
		local v627 = p621.packet
		local v628 = p621.unitMap[p623.id]
		if v628 then
			v628 = v628.hp > 0
		end
		local v629 = v628 and ((p623.partner and true or false) and p621.unitMap[p623.partner])
		if v629 then
			v629 = v629.hp > 0
		end
		if p623.life <= v625 or (not v629 or v627.done and p621.clock >= v627.time + 1.15) then
			v_u_90(p622, p623)
			return
		else
			local v630 = p621.unitMap[p623.target]
			if not p623.groupX then
				if v630 then
					v630 = v630.hp > 0
				end
				if not v630 and (not p623.finished and (not v627.done and p621.clock - (p623.lastContact or -1) > 0.14)) then
					local v631 = v_u_104(p621, p623.side, p623.target)
					local v632 = p621.unitMap[v631]
					if v632 then
						v632 = v632.hp > 0
					end
					if not v632 then
						v_u_90(p622, p623)
						return
					end
					p623.target = v631
				end
			end
			if p623.groupX or (p621.views[p623.target] or p621.unitMap[p623.target]) then
				v_u_86(p621, p623, v625)
				if p624 then
					local v633, v634
					if p623.groupX then
						v633 = p623.groupX
						v634 = p623.groupY
					else
						local v635 = p623.target
						local v636
						v633, v636 = p621:Point(v635, true)
						local v637 = p621.unitMap[v635]
						local v638 = p621.views[v635]
						local v639 = v638 and v638.bodyHeight or 140
						if v_u_5.boss(p621, v637) then
							v634 = v636 - 121
						else
							v634 = v636 - v_u_7(v639 * 0.48, 55, 117)
						end
					end
					if not v_u_3.draw(p621, p623, v625, v633, v634) then
						if p623.key then
							if not p623.sprite then
								local v640 = p621.effects
								local v641 = "LastHour_" .. p623.key
								local v642 = Instance.new("ImageLabel")
								v642.Name = v641
								v642.BackgroundTransparency = 1
								v642.AnchorPoint = Vector2.new(0.5, 0.5)
								v642.ResampleMode = Enum.ResamplerMode.Pixelated
								v642.ZIndex = 103
								v642.Visible = false
								v642.Parent = v640
								p623.sprite = v642
							end
							local v643
							if p623.side == 2 and (p623.kind ~= "punch" and p623.kind ~= "seal") then
								v643 = p623.kind ~= "chime"
							else
								v643 = false
							end
							local v644 = p623.sprite
							v644.Size = UDim2.fromOffset(419, 351)
							v644.Position = UDim2.fromOffset(v_u_8(v633), (v_u_8(v634)))
							p623.sprite.Visible = v_u_2.frame(p623.sprite, p623.key, v625, v643)
						end
						v_u_620(p621, p623, v625, v633, v634)
					end
				else
					v_u_3.hide(p623)
					if p623.sprite then
						p623.sprite.Visible = false
					end
					if p623.streak then
						p623.streak.Visible = false
					end
					return
				end
			else
				v_u_90(p622, p623)
				return
			end
		end
	end
end
function v_u_5.render(p646, p647) -- name: render
	-- upvalues: (copy) v_u_645
	local v648 = p646.nyCombat
	if v648 then
		for v649 in pairs(v648.casts) do
			v_u_645(p646, v648, v649, p647)
		end
	end
end
return v_u_5
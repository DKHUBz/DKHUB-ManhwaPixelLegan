-- Path : ReplicatedStorage.ManhwaPixel.EncoreStage
local v_u_1 = require(script.Parent.EncoreAtlas)
local v_u_2 = game:GetService("ContentProvider")
local v_u_3 = {}
local v_u_4 = math.round
local v_u_5 = math.clamp
local v_u_6 = math.abs
local v_u_7 = Vector2.new
local v_u_8 = UDim2.fromOffset
local v_u_9 = {
	["baseSkill"] = { 1, 4.27 },
	["baseUlt"] = { 5, 9.85 },
	["awakeSkill"] = { 11, 14.27 },
	["awakeUlt"] = { 15, 19.85 },
	["bossSkill"] = { 21, 24.16 },
	["bossUlt"] = { 25, 31 },
	["divine"] = { 32, 41 }
}
function v_u_3.voice(p10, p11) -- name: voice
	-- upvalues: (copy) v_u_1
	local v12 = p10.audio
	if not (v12 and v12.master) then
		return nil
	end
	local v13 = Instance.new("AudioPlayer")
	v13.Name = "EncoreSFX"
	v13.Volume = 0
	v13.Asset = v_u_1.Sound[1]
	v13.Parent = p11
	local v14 = Instance.new("Wire")
	v14.SourceInstance = v13
	v14.TargetInstance = v12.master
	v14.Parent = v13
	return v13
end
function v_u_3.sync(p15, p16, p17, p18, p19, p20) -- name: sync
	-- upvalues: (copy) v_u_9, (copy) v_u_5, (copy) v_u_6
	if not (p16 and p16.IsReady) then
		return false
	end
	local v21 = v_u_9[p17]
	local v22 = p15.audio
	local v23 = p15.p.settings
	local v24 = v21[1] + p18
	if p18 < 0 or (v21[2] - 0.02 <= v24 or (p16.TimeLength - 0.015 < v24 or (v22.muted or v23.sfx == false))) or ((v23.sfxVolume or (v22.volume or 8)) == 0 or p19 and (p19.paused or (p19.done or (p19.choice or (p19.rescueLeft or v22.paused))))) then
		if p16.IsPlaying then
			p16:Stop()
		end
		return true
	end
	if p16:GetAttribute("Sequence") ~= p17 then
		p16:Stop()
		p16.PlaybackRegion = NumberRange.new(v21[1], v21[2])
		p16:SetAttribute("Sequence", p17)
	end
	p16.Volume = v_u_5((v23.sfxVolume or (v22.volume or 8)) * 0.1 * p20, 0, 1)
	p16.PlaybackSpeed = v_u_5(p19 and p19.speed or 1, 0.1, 3)
	if not p16.IsPlaying or v_u_6(p16.TimePosition - v24) > 0.15 then
		p16.TimePosition = v24
		if not p16.IsPlaying then
			p16:Play()
		end
	end
	return true
end
local function v_u_33(p25) -- name: prime
	-- upvalues: (copy) v_u_8, (copy) v_u_2
	local v26 = p25.c
	local v27 = v26.p
	if v27 then
		v27 = v26.p.settings
	end
	if v27 then
		if v27.fx == false then
			v27 = false
		else
			v27 = not v27.dataSaver
		end
	end
	if v27 and not p25.warmed then
		p25.warmed = true
		local v_u_28 = {}
		for _, v29 in ipairs(p25.pages) do
			local v30 = p25.bin
			local v31 = Instance.new("ImageLabel")
			v31.Name = "EncorePreload"
			v31.BackgroundTransparency = 1
			v31.Image = v29
			v31.ImageTransparency = 0.99
			v31.Size = v_u_8(4, 4)
			v31.Position = v_u_8(34, 34)
			v31.Visible = true
			v31.Parent = v30
			v_u_28[#v_u_28 + 1] = v31
		end
		p25.pins = v_u_28
		task.spawn(function()
			-- upvalues: (ref) v_u_2, (copy) v_u_28
			local function v32()
				-- upvalues: (ref) v_u_2, (ref) v_u_28
				v_u_2:PreloadAsync(v_u_28)
			end
			pcall(v32)
		end)
	end
end
function v_u_3.new(p34, p35, p36) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_33
	local v37 = Instance.new("Folder")
	v37.Name = "Encore" .. p36
	v37.Parent = p35
	local v38 = {
		["c"] = nil,
		["group"] = nil,
		["pages"] = nil,
		["bin"] = nil,
		["pool"] = nil,
		["n"] = 0,
		["p"] = nil,
		["c"] = p34,
		["group"] = p36,
		["pages"] = v_u_1[p36],
		["bin"] = v37,
		["pool"] = {},
		["p"] = v_u_3.voice(p34, v37)
	}
	v_u_33(v38)
	return v38
end
function v_u_3.stop(p39) -- name: stop
	if p39 then
		if p39.p and p39.p.IsPlaying then
			p39.p:Stop()
		end
		p39.n = 0
		for v40 = p39.n + 1, #p39.pool do
			p39.pool[v40].Visible = false
		end
		p39.key = nil
		p39.at = nil
		p39.audible = false
	end
end
function v_u_3.close(p41) -- name: close
	-- upvalues: (copy) v_u_3
	if p41 and not p41.dead then
		p41.dead = true
		v_u_3.stop(p41)
		for _, v42 in ipairs(p41.pool) do
			v42:Destroy()
		end
		local v43 = p41.pool
		table.clear(v43)
		p41.bin:Destroy()
	end
end
function v_u_3.cast(p44, p45, p46, p47) -- name: cast
	-- upvalues: (copy) v_u_3, (copy) v_u_33
	v_u_3.stop(p44)
	v_u_33(p44)
	p44.key = p45
	p44.at = p46
	p44.target = p47
	local v48 = p44.p
	if v48 then
		v48 = p44.p.IsReady
	end
	p44.audible = v48
	return p44.audible
end
function v_u_3.sample(p49, p50) -- name: sample
	-- upvalues: (copy) v_u_1
	if p49 and p49.key then
		local v51 = v_u_1[p49.key]
		local v52 = p50 - p49.at
		if v52 >= 0 and v51[#v51][1] + 0.035 >= v52 then
			local v53 = #v51
			local v54 = 1
			while v54 < v53 do
				local v55 = (v54 + v53 + 1) / 2
				local v56 = math.floor(v55)
				if v51[v56][1] <= v52 + 0.0001 then
					v54 = v56
				else
					v53 = v56 - 1
				end
			end
			return v51[v54], v52
		end
	end
end
local function v_u_74(p57, p58, p59, p60, p61, p62, p63, p64, p65, p66, p67, p68) -- name: tile
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_4
	if p59 then
		p57.n = p57.n + 1
		local v69 = p57.pool[p57.n]
		if not v69 then
			v69 = Instance.new("ImageLabel")
			v69.BackgroundTransparency = 1
			v69.AnchorPoint = v_u_7(0.5, 0.5)
			v69.ResampleMode = Enum.ResamplerMode.Pixelated
			p57.pool[p57.n] = v69
		end
		v69.Name = p67
		v69.ZIndex = p66
		v69.Image = p57.pages[p59[1]]
		v69.ImageRectOffset = v_u_7(p59[2] + (p65 and (p59[4] or 0) or 0), p59[3])
		v69.ImageRectSize = v_u_7(p65 and -p59[4] or p59[4], p59[5])
		v69.Position = v_u_8(v_u_4(p60), (v_u_4(p61)))
		local v70 = v_u_8
		local v71 = v_u_4(p62)
		local v72 = math.max(1, v71)
		local v73 = v_u_4(p63)
		v69.Size = v70(v72, (math.max(1, v73)))
		v69.Rotation = p64
		v69.ImageTransparency = p68 or 0
		if v69.Parent ~= p58 then
			v69.Parent = p58
		end
		v69.Visible = true
	end
end
local function v_u_85(p75, p76, p77, p78, p79, p80, p81, p82, p83, p84) -- name: still
	-- upvalues: (copy) v_u_74
	if p77 then
		v_u_74(p75, p76, p77, p78 + p81 * (p77[6] + p77[8] * 0.5) * p80, p79 + (p77[7] + p77[9] * 0.5) * p80, p77[8] * p80, p77[9] * p80, 0, p81 < 0, p82, p83, p84)
	end
end
local function v_u_114(p86, p87, p88, p89, p90, p91, p92, p93, p94) -- name: span
	-- upvalues: (copy) v_u_74
	local v95 = p88[6]
	if v95 then
		local v96 = p91 - p89
		local v97 = p92 - p90
		local v98 = p93 * p88[8]
		local v99 = p88[9]
		local v100 = v98 * v98 + v99 * v99
		if v100 < 0.01 then
			return
		else
			local v101 = (v96 * v98 + v97 * v99) / v100
			local v102 = (v97 * v98 - v96 * v99) / v100
			local v103 = v101 * v101 + v102 * v102
			local v104 = math.sqrt(v103)
			if v104 >= 0.075 then
				local v105 = p93 * (v95[6] + v95[8] * 0.5)
				local v106 = v95[7] + v95[9] * 0.5
				local v107 = v_u_74
				local v108 = p87.effects
				local v109 = p89 + v105 * v101 - v106 * v102
				local v110 = p90 + v105 * v102 + v106 * v101
				local v111 = v95[8] * v104
				local v112 = v95[9] * v104
				local v113 = math.atan2(v102, v101)
				v107(p86, v108, v95, v109, v110, v111, v112, math.deg(v113), p93 < 0, 96, "EncoreArc", p94)
			end
		end
	else
		return
	end
end
function v_u_3.draw(p115, p116, p117, p118, p119) -- name: draw
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_33, (copy) v_u_2, (copy) v_u_85, (copy) v_u_114, (copy) v_u_5
	if not p115 or (p115.dead or not p115.key) then
		return false
	end
	local v120 = p116.c.b
	if not v120 or (v120.done or (not p118 or p118.hp <= 0)) then
		v_u_3.stop(p115)
		return false
	end
	local v121 = p116.clock - p115.at
	local v122 = p115.key
	if v_u_9[v122][2] - v_u_9[v122][1] <= v121 then
		v_u_3.stop(p115)
		return false
	end
	if p115.audible then
		v_u_3.sync(p116.c, p115.p, v122, v121, v120, p115.group == "Boss" and 0.65 or 0.58)
	end
	p115.n = 0
	local v123 = v_u_3.sample(p115, p116.clock)
	if v123 and p119 then
		local v124 = p116.c
		local v125 = v124.p
		if v125 then
			v125 = v124.p.settings
		end
		if v125 then
			if v125.fx == false then
				v125 = false
			else
				v125 = not v125.dataSaver
			end
		end
		if v125 and (p116.views[p117] and p116.views[p117].x) then
			v_u_33(p115)
			if not p115.pins then
				for v126 = p115.n + 1, #p115.pool do
					p115.pool[v126].Visible = false
				end
				return false
			end
			for _, v127 in ipairs({
				5,
				6,
				7,
				10,
				11
			}) do
				local v128 = v123[v127]
				if not v128 or (p115.pins[v128[1]].IsLoaded or v_u_2:GetAssetFetchStatus(p115.pages[v128[1]]) == Enum.AssetFetchStatus.Success) then
					continue
				end
				for v129 = p115.n + 1, #p115.pool do
					p115.pool[v129].Visible = false
				end
				return false
			end
			local v130 = p115.group == "Boss"
			local v131 = v122:sub(-3) == "Ult"
			local v132, v133 = p116:Point(p117, true)
			local v134 = (v130 or p118.side == 1) and 1 or -1
			local v135 = v130 and 1.26 or 1.45
			local v136 = p115.target
			local v137 = p118.side
			local v138 = p116.views[v136]
			local v139 = p116.unitMap[v136]
			local v140 = v138 and v138.x
			if v140 then
				if v139 then
					if v139.side == v137 then
						v139 = false
					else
						v139 = v139.hp > 0
					end
				end
			else
				v139 = v140
			end
			if not v139 then
				v136 = nil
				for _, v141 in ipairs(v120.units) do
					local v142 = v141.id
					local v143 = p118.side
					local v144 = p116.views[v142]
					local v145 = p116.unitMap[v142]
					local v146 = v144 and v144.x
					if v146 then
						if v145 then
							if v145.side == v143 then
								v145 = false
							else
								v145 = v145.hp > 0
							end
						end
					else
						v145 = v146
					end
					if not v145 then
						continue
					end
					v136 = v141.id
				end
			end
			if not v136 then
				for v147 = p115.n + 1, #p115.pool do
					p115.pool[v147].Visible = false
				end
				return false
			end
			if v130 then
				v132 = v132 - v135 * v123[3]
				v133 = v133 - v135 * v123[4]
			end
			v_u_85(p115, p116.ground, v123[5], v132, v133, v135, v134, 43, "EncoreWindup")
			v_u_85(p115, p116.effects, v123[11], v132, v133, v135, v134, 98, "EncoreGem")
			local v148 = 0
			for _, v149 in ipairs(v120.units) do
				local v150 = v149.id
				if not v130 and (not v131 and v150 ~= v136) then
					continue
				end
				local v151 = p118.side
				local v152 = p116.views[v150]
				local v153 = p116.unitMap[v150]
				local v154 = v152 and v152.x
				if v154 then
					if v153 then
						if v153.side == v151 then
							v153 = false
						else
							v153 = v153.hp > 0
						end
					end
				else
					v153 = v154
				end
				if not v153 then
					continue
				end
				local v155, v156 = p116:Point(v150, true)
				v148 = v148 + 1
				local v157 = v148 == 1 and 0 or 0.23
				if v130 then
					v_u_114(p115, p116, v123, v132, v133, v155, v156, 1, v157)
					v_u_85(p115, p116.ground, v123[7], v155, v156, 1.39, 1, 46, "EncoreSpire", v157)
					v_u_85(p115, p116.effects, v123[10], v155, v156, 1.39, 1, 102, "EncoreQuake", v157)
				else
					local v158 = v_u_5(((p116.views[v150].bodyHeight or (v149.boss and 200 or 150)) + 68) / 191, 1.12, 1.53)
					if v150 == v136 then
						v_u_114(p115, p116, v123, v132 + v134 * (v123[3] + (v131 and 49 or 61)) * v135, v133 + (v123[4] - (v131 and 98 or 65)) * v135, v155 - (v131 and 0 or 12 * v134 * v158), v156 - (v131 and 195 or 78) * v158, v134, 0)
					end
					v_u_85(p115, p116.effects, v123[7], v155, v156, v158, v134, 103, "EncoreStorm", v157)
				end
			end
			for v159 = p115.n + 1, #p115.pool do
				p115.pool[v159].Visible = false
			end
			return true
		end
	end
	for v160 = p115.n + 1, #p115.pool do
		p115.pool[v160].Visible = false
	end
	return false
end
return v_u_3
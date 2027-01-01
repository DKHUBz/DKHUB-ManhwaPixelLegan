-- Path : ReplicatedStorage.ManhwaPixel.UD1Art
local v_u_1 = require(script.Parent.UD1Choreography)
local v_u_2 = game:GetService("EncodingService")
local v_u_3 = {}
local v_u_4 = require(script.Parent.UD1Tide)
local v_u_5 = require(script.Parent.UD1Mythic)
local v_u_6 = require(script.Parent.UD1Soul)
local v_u_7 = require(script.Parent.UD1Greed)
local v_u_8 = {}
local function v_u_44(p9, p10, p11, p12) -- name: strips
	-- upvalues: (copy) v_u_8, (copy) v_u_2
	if v_u_8[p12] then
		return v_u_8[p12]
	end
	local v13 = p9 >= 22 and 96 or (p9 > 10 and 144 or 176)
	local v14 = script.Parent["UD1Atlas" .. ((p9 == 12 or p9 >= 22) and 2 or (p9 >= 10 and 1 or p9))]
	local v15 = require
	local v16 = p9 >= 22 and "FX" .. p9
	if not v16 then
		local v17 = p10 / 2
		v16 = "Page" .. p9 .. "x" .. math.floor(v17)
	end
	local v18 = v15(v14[v16])
	local v19 = v_u_2:DecompressBuffer(v_u_2:Base64Decode(buffer.fromstring(v18[p9 >= 22 and p10 + 1 or p10 % 2 + 1])), Enum.CompressionAlgorithm.Zstd)
	local v20 = buffer.len(v19) == v13 * v13 * 4
	assert(v20)
	local v21 = {}
	for v22 = 0, v13 - 1 do
		local v23 = 0
		while v23 < v13 do
			local v24 = (v22 * v13 + v23) * 4
			local v25 = v24 + 3
			local v26 = buffer.readu8(v19, v25)
			if v26 < 55 then
				v23 = v23 + 1
			else
				local v27 = buffer.readu8(v19, v24)
				local v28 = v24 + 1
				local v29 = buffer.readu8(v19, v28)
				local v30 = v24 + 2
				local v31 = buffer.readu8(v19, v30)
				local v32 = v23 + 1
				while v32 < v13 do
					local v33 = (v22 * v13 + v32) * 4
					local v34 = v33 + 3
					local v35 = buffer.readu8(v19, v34) - v26
					if math.abs(v35) > 20 then
						break
					end
					local v36 = buffer.readu8(v19, v33) - v27
					if math.abs(v36) > 12 then
						break
					end
					local v37 = v33 + 1
					local v38 = buffer.readu8(v19, v37) - v29
					if math.abs(v38) > 12 then
						break
					end
					local v39 = v33 + 2
					local v40 = buffer.readu8(v19, v39) - v31
					if math.abs(v40) > 12 then
						break
					end
					v32 = v32 + 1
				end
				local v41 = {}
				local v42 = UDim2.fromScale
				local v43
				if p11 then
					v43 = v13 - v32 or v23
				else
					v43 = v23
				end
				__set_list(v41, 1, {v42(v43 / v13, v22 / v13), UDim2.fromScale((v32 - v23) / v13, 1 / v13), Color3.fromRGB(v27, v29, v31), v26 / 255})
				table.insert(v21, v41)
				v23 = v32
			end
		end
	end
	v_u_8[p12] = v21
	return v21
end
local function v_u_62(p45, p46, p47, p48, p49, p50) -- name: layer
	-- upvalues: (copy) v_u_44
	local v51 = p46 * 100 + p47 * 2 + (p48 and 1 or 0)
	local v52 = p49 and "UD1Aura" or "UD1Preview"
	local v53 = p45:FindFirstChild(v52)
	if not v53 then
		v53 = Instance.new("Frame")
		v53.Name = v52
		v53.Size = UDim2.fromScale(1, 1)
		v53.BackgroundTransparency = 1
		v53.ZIndex = p45.ZIndex + (p49 and 0 or 1)
		v53.Parent = p45
	end
	v53.Visible = true
	if p49 then
		local v54 = p46 == 11 and 1.48 or 1.62
		v53.AnchorPoint = Vector2.new(0.5, p46 == 11 and 0.855 or 0.76)
		v53.Position = UDim2.fromScale(0.5, 0.969)
		v53.Size = UDim2.fromScale(v54, v54)
	end
	local v55 = p49 and (p50 and 0.29 or 0.8) or 1
	if v53:GetAttribute("Tile") ~= v51 or v53:GetAttribute("Strength") ~= v55 then
		local v56 = v53:GetChildren()
		local v57 = v_u_44(p46, p47, p48, v51)
		for v58, v59 in ipairs(v57) do
			local v60 = v56[v58]
			if not v60 then
				v60 = Instance.new("Frame")
				v60.BorderSizePixel = 0
				v60.BackgroundColor3 = Color3.new(1, 1, 1)
				v60.ZIndex = v53.ZIndex
				v60.Parent = v53
			end
			v60.Visible = true
			v60.Position = v59[1]
			v60.Size = v59[2]
			v60.BackgroundTransparency = 1 - v55 * v59[4]
			v60.BackgroundColor3 = v59[3]
		end
		for v61 = #v57 + 1, #v56 do
			v56[v61].Visible = false
		end
		v53:SetAttribute("Tile", v51)
		v53:SetAttribute("Strength", v55)
	end
end
function v_u_3.Tile(p63, p64, p65, p66) -- name: Tile
	-- upvalues: (copy) v_u_62
	if not game:GetService("RunService"):IsStudio() then
		return false
	end
	p63.Image = ""
	v_u_62(p63, p64, p65, p66, false)
	p63.ImageRectSize = Vector2.new(p66 and -176 or 176, 176)
	p63.ImageRectOffset = Vector2.zero
	p63.ResampleMode = Enum.ResamplerMode.Pixelated
	p63:SetAttribute("SpriteFrame", p65)
	return true
end
function v_u_3.Render(p67, p68, p69, p70, p71, p72, p73, p74) -- name: Render
	-- upvalues: (copy) v_u_3, (copy) v_u_62
	if not v_u_3.Tile(p67, p68, p69, p71) then
		return false
	end
	if p74 and (p68 == 1 or p68 == 2 and p70) then
		local v75 = v_u_62
		local v76 = 10 + p68
		local v77 = p72 * 6
		v75(p67, v76, math.floor(v77) % 4, p71, true, p73)
	else
		local v78 = p67:FindFirstChild("UD1Aura")
		if v78 then
			v78.Visible = false
		end
	end
	return true
end
local function v_u_83(p79, p80, p81) -- name: basePortrait
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4, (copy) v_u_3
	if v_u_5 and (p80 and (p80 >= 6 and p80 <= 21)) then
		return v_u_5.Portrait(p79, p80, p81)
	end
	if v_u_6 and (p80 == 4 or p80 == 5) then
		return v_u_6.Portrait(p79, p80, p81)
	end
	if p80 == 3 and v_u_7 then
		return v_u_7.Portrait(p79, p81)
	end
	if p80 == 2 then
		return v_u_4.Portrait(p79, p81)
	end
	if p79:FindFirstChild("UD1Preview") and p79.UD1Preview:IsA("ImageLabel") then
		p79.UD1Preview:Destroy()
		if p79:FindFirstChild("UD1Aura") then
			p79.UD1Aura:Destroy()
		end
	end
	if not v_u_3.Render(p79, p80, p81 and p80 ~= 1 and 4 or 0, p81, false, 0, false, false) then
		return false
	end
	local v82 = p79:GetAttribute("BoxSize")
	if v82 then
		p79.Position = UDim2.fromOffset(p79:GetAttribute("BoxX"), p79:GetAttribute("BoxY"))
		p79.Size = UDim2.fromOffset(v82, v82)
	end
	p79:SetAttribute("PortraitArt", "UD1_" .. p80)
	return true
end
local v_u_84 = {
	[2] = {
		{ 128, 7, 177 },
		{ 122, 9, 122 }
	},
	[3] = {
		{ 27, -1, 65 },
		{ 54, 0, 66 }
	},
	[4] = {
		{ 44, -1, 77 },
		{ 96, 30, 87 }
	},
	[5] = {
		{ 51, 14, 68 },
		{ 54, 13, 68 }
	},
	[6] = {
		{ 25, -1, 69 },
		{ 72, 15, 73 }
	},
	[7] = {
		{ 34, -1, 71 },
		{ 79, 14, 71 }
	},
	[8] = {
		{ 38, -1, 74 },
		{ 87, 25, 77 }
	},
	[9] = {
		{ 31, -1, 69 },
		{ 78, 17, 69 }
	},
	[10] = {
		{ 32, -1, 69 },
		{ 104, -1, 88 }
	},
	[11] = {
		{ 51, -2, 77 },
		{ 61, 5, 73 }
	},
	[12] = {
		{ 48, -1, 75 },
		{ 74, -1, 74 }
	},
	[13] = {
		{ 39, -1, 84 },
		{ 58, -2, 83 }
	},
	[14] = {
		{ 32, -2, 80 },
		{ 44, -2, 80 }
	},
	[15] = {
		{ 49, -1, 78 },
		{ 52, -2, 77 }
	},
	[16] = {
		{ 45, -2, 72 },
		{ 70, -1, 72 }
	},
	[17] = {
		{ 55, -1, 84 },
		{ 57, -1, 84 }
	},
	[18] = {
		{ 37, -1, 94 },
		{ 48, -2, 94 }
	},
	[19] = {
		{ 54, -1, 84 },
		{ 57, -1, 84 }
	},
	[20] = {
		{ 34, -1, 82 },
		{ 49, -1, 81 }
	},
	[21] = {
		{ 29, -2, 78 },
		{ 29, -2, 78 }
	}
}
local function v_u_109(p85, p86, p87) -- name: fitBust
	-- upvalues: (copy) v_u_84
	local v88 = p85:GetAttribute("PortraitCrop")
	local v89 = v_u_84[p86]
	local v90 = p85:FindFirstChild("UD1Preview")
	if v88 and (v89 and (v90 and v90:IsA("ImageLabel"))) then
		local v91 = type(v88) ~= "number" and 0.7 or v88
		local v92 = v89[p87 and 2 or 1]
		local v93 = v92[3]
		local v94 = v91 / 0.88
		local v95 = v93 * math.clamp(v94, 0.83, 1)
		local v96 = math.round(v95)
		local v97 = v92[1] - v96 * 0.5
		local v98 = math.round(v97)
		local v99 = v92[2] + (v92[3] - v96) * 0.16
		local v100 = math.round(v99)
		local v101 = math.max(v98, 0)
		local v102 = math.max(v100, 0)
		local v103 = v98 + v96
		local v104 = v90.ImageRectSize.X
		local v105 = math.min(v103, v104)
		local v106 = v100 + v96
		local v107 = v90.ImageRectSize.Y
		local v108 = math.min(v106, v107)
		v90.ImageRectOffset = v90.ImageRectOffset + Vector2.new(v101, v102)
		v90.ImageRectSize = Vector2.new(v105 - v101, v108 - v102)
		v90.Position = UDim2.fromScale(((v105 + v101) * 0.5 - v98) / v96, ((v108 + v102) * 0.5 - v100) / v96)
		v90.Size = UDim2.fromScale((v105 - v101) / v96, (v108 - v102) / v96)
		p85:SetAttribute("PortraitMode", "bust")
	else
		p85:SetAttribute("PortraitMode", "full")
	end
end
function v_u_3.Portrait(p110, p111, p112) -- name: Portrait
	-- upvalues: (copy) v_u_83, (copy) v_u_109
	if not v_u_83(p110, p111, p112) then
		return false
	end
	v_u_109(p110, p111, p112)
	return true
end
function v_u_3.Showcase(p_u_113, p_u_114, p_u_115) -- name: Showcase
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4, (copy) v_u_62
	if v_u_5 and (p_u_114 and (p_u_114 >= 6 and p_u_114 <= 21)) then
		return v_u_5.Showcase(p_u_113, p_u_114, p_u_115)
	elseif v_u_6 and (p_u_114 == 4 or p_u_114 == 5) then
		return v_u_6.Showcase(p_u_113, p_u_114, p_u_115)
	elseif p_u_114 == 3 and v_u_7 then
		return v_u_7.Showcase(p_u_113, p_u_115)
	elseif p_u_114 == 2 then
		return v_u_4.Showcase(p_u_113, p_u_115)
	elseif game:GetService("RunService"):IsStudio() then
		local v_u_116 = "UD1_" .. p_u_114
		local v_u_117 = p_u_113:GetAttribute("SpriteFrame")
		local function v_u_125() -- name: sync
			-- upvalues: (copy) p_u_113, (copy) p_u_114, (copy) p_u_115, (ref) v_u_62
			local v118 = p_u_113.Visible
			if v118 then
				if p_u_113.ImageColor3 == Color3.new() then
					v118 = false
				else
					v118 = p_u_113.ImageTransparency < 0.98
				end
			end
			local v119 = p_u_113:FindFirstChild("UD1Preview")
			if v119 then
				v119.Visible = v118
			end
			if v118 and (p_u_114 == 1 or p_u_114 == 2 and p_u_115) then
				local v120 = v_u_62
				local v121 = p_u_113
				local v122 = 10 + p_u_114
				local v123 = os.clock() * 6
				v120(v121, v122, math.floor(v123) % 4, false, true, false)
			else
				local v124 = p_u_113:FindFirstChild("UD1Aura")
				if v124 then
					v124.Visible = false
				end
			end
		end
		v_u_125()
		task.spawn(function()
			-- upvalues: (copy) p_u_113, (copy) v_u_116, (copy) v_u_117, (copy) v_u_125
			while p_u_113.Parent and (p_u_113:GetAttribute("PortraitArt") == v_u_116 and p_u_113:GetAttribute("SpriteFrame") == v_u_117) do
				v_u_125()
				task.wait(0.16)
			end
		end)
	end
end
function v_u_3.Actor(p126, p127, p128, p129, p130, p131, p132) -- name: Actor
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4, (copy) v_u_1, (copy) v_u_3
	if v_u_5 and (p129 and (p129 >= 6 and p129 <= 21)) then
		return v_u_5.Actor(p132, p126, p127, p128, p130, p131, p129)
	end
	if v_u_6 and (p129 == 4 or p129 == 5) then
		return v_u_6.Actor(p132, p126, p127, p128, p130, p131, p129)
	end
	if p129 == 3 and (v_u_7 and p132) then
		return v_u_7.Actor(p132, p126, p127, p128, p130, p131)
	end
	if p129 == 2 and p132 then
		return v_u_4.Actor(p132, p126, p127, p128, p130, p131)
	end
	local v133 = v_u_1.Frame(p129, p127.awake, p127.pose, p128)
	local v134 = p126.image
	local v135 = v_u_3.Render
	local v136 = p127.awake
	local v137 = p127.side == 2
	local v138 = p130 or p128
	local v139 = v133 % 4 ~= 0 and true or p127.pose == "special"
	if p131 then
		if p127.hp > 0 then
			p131 = not p127.summoned
		else
			p131 = false
		end
	end
	if not v135(v134, p129, v133, v136, v137, v138, v139, p131) then
		return false
	end
	v134.Size = UDim2.fromOffset(150, 150)
	v134.AnchorPoint = Vector2.new(0.5, 0.97265625)
	v134.Position = UDim2.fromOffset(85, 180)
	p126.bodyHeight = 141
	return true
end
local v_u_140 = {
	["normal"] = 0.8,
	["skill"] = 1.12,
	["ult"] = 1.82,
	["pet1"] = 0.9,
	["pet2"] = 0.85,
	["pet3"] = 0.91
}
function v_u_3.Event(p141, p142, p143, p144) -- name: Event
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4
	if v_u_5 and (p144 and (p144 >= 6 and p144 <= 21)) then
		return v_u_5.Event(p141, p142, p143, p144)
	end
	if v_u_6 and (p144 == 4 or p144 == 5) then
		return v_u_6.Event(p141, p142, p143, p144)
	end
	if p144 == 3 and v_u_7 then
		return v_u_7.Event(p141, p142, p143)
	end
	if p144 == 2 then
		return v_u_4.Event(p141, p142, p143)
	end
	if p142.kind == "ud1_contact" then
		if p141.c.p.settings.sfx and (p142.ultimate or (p142.payload == "relocate" or p142.payload == "stun")) then
			local v145 = p142.a
			local v146 = tostring(v145)
			local v147 = p142.castAt
			local v148 = tostring(v147)
			local v149 = p142.beat
			local v150 = v146 .. "/" .. v148 .. "/" .. tostring(v149)
			if p141.ud1Sound ~= v150 then
				p141.ud1Sound = v150
				local v151 = p141.c.audio
				local v152
				if p142.ultimate then
					if p144 == 1 then
						v152 = p142.beat == 1 and "water" or "explosion"
					else
						v152 = p144 == 2 and (p143.awake and "blood" or "crit") or "hit3"
					end
				else
					v152 = p144 == 1 and "poof" or "shield"
				end
				v151:Play(v152)
			end
		end
		return true
	end
	local v153 = {
		["attack"] = "normal",
		["special"] = "ult",
		["ud1_skill"] = "skill",
		["ud1_animal"] = nil
	}
	local v154 = p142.n
	v153.ud1_animal = "pet" .. tostring(v154)
	local v155 = v153[p142.kind]
	if not v155 then
		return false
	end
	if p141.c.p.settings.sfx then
		local v156 = p141.c.audio
		local v157
		if v155 == "ult" then
			v157 = "special"
		elseif v155 == "skill" then
			v157 = p144 == 1 and "water" or "shield"
		else
			v157 = p144 == 2 and "staff" or "swing"
		end
		v156:Play(v157)
	end
	if not p141.c.p.settings.fx then
		return true
	end
	local v158 = p141.ud1Fx or {
		["queue"] = nil,
		["pool"] = nil,
		["images"] = nil,
		["used"] = 0,
		["drawn"] = 0,
		["queue"] = {},
		["pool"] = {},
		["images"] = {}
	}
	p141.ud1Fx = v158
	if v155 == "skill" then
		for v159 = #v158.queue, 1, -1 do
			local v160 = v158.queue[v159]
			if v160.a ~= p142.a or (v160.kind ~= "normal" or v160.time ~= p142.time) then
				continue
			end
			table.remove(v158.queue, v159)
		end
	end
	if #v158.queue >= 12 then
		table.remove(v158.queue, 1)
	end
	local v161 = v158.queue
	local v162 = {
		["kind"] = v155,
		["a"] = p142.a,
		["t"] = p142.t,
		["time"] = p142.time,
		["id"] = p144,
		["aw"] = p143.awake,
		["dir"] = p143.side == 2 and -1 or 1
	}
	table.insert(v161, v162)
	return true
end
function v_u_3.Prime(p163, p164) -- name: Prime
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4
	if v_u_5 then
		v_u_5.Prime(p163, p164)
	end
	if v_u_6 then
		v_u_6.Prime(p163, p164)
	end
	if v_u_7 then
		v_u_7.Prime(p163, p164)
	end
	v_u_4.Prime(p163, p164)
end
function v_u_3.Clear(p165, p166) -- name: Clear
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4
	if v_u_5 then
		v_u_5.Clear(p165, p166)
	end
	if v_u_6 then
		v_u_6.Clear(p165, p166)
	end
	if v_u_7 then
		v_u_7.Clear(p165, p166)
	end
	v_u_4.Clear(p165, p166)
	p165.ud1Sound = nil
	local v167 = p165.ud1Fx
	if v167 then
		for _, v168 in ipairs({ v167.pool, v167.images }) do
			for _, v169 in ipairs(v168) do
				v169:Destroy()
			end
		end
		p165.ud1Fx = nil
	end
end
function v_u_3.Draw(p_u_170, p171) -- name: Draw
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (copy) v_u_4, (copy) v_u_3, (copy) v_u_140, (copy) v_u_1
	if v_u_5 then
		v_u_5.Draw(p_u_170, p171)
	end
	if v_u_6 and p_u_170.ud1Soul then
		v_u_6.Draw(p_u_170, p171)
	end
	if v_u_7 and p_u_170.greedA then
		v_u_7.Draw(p_u_170, p171)
	end
	v_u_4.Draw(p_u_170, p171)
	local v_u_172 = p_u_170.ud1Fx
	if v_u_172 then
		local v_u_173 = 0
		local v_u_174 = 0
		local function v190(p175, p176, p177, p178, p179, p180) -- name: px
			-- upvalues: (ref) v_u_173, (copy) v_u_172, (copy) p_u_170
			if v_u_173 < 730 and (p177 >= 1 and p178 >= 1) then
				v_u_173 = v_u_173 + 1
				local v181 = v_u_172.pool[v_u_173]
				if not v181 then
					v181 = Instance.new("Frame")
					v181.Name = "Ink"
					v181.BorderSizePixel = 0
					v181.AnchorPoint = Vector2.new(0.5, 0.5)
					v181.ZIndex = 23
					v181.Parent = p_u_170.effects
					v_u_172.pool[v_u_173] = v181
				end
				v181.Rotation = p180 or 0
				local v182 = UDim2.fromOffset
				local v183 = p175 / 2
				local v184 = math.round(v183) * 2
				local v185 = p176 / 2
				v181.Position = v182(v184, math.round(v185) * 2)
				v181.Size = UDim2.fromOffset(math.round(p177), (math.round(p178)))
				local v186 = Color3.fromRGB
				local v187 = p179 / 65536
				local v188 = math.floor(v187)
				local v189 = p179 / 256
				v181.BackgroundColor3 = v186(v188, math.floor(v189) % 256, p179 % 256)
				v181.Visible = true
			end
		end
		local function v198(p191, p192, p193, p194, p195) -- name: sprite
			-- upvalues: (ref) v_u_174, (copy) v_u_172, (copy) p_u_170, (ref) v_u_3
			v_u_174 = v_u_174 + 1
			local v196 = v_u_172.images[v_u_174]
			if not v196 then
				v196 = Instance.new("ImageLabel")
				v196.BackgroundTransparency = 1
				v196.AnchorPoint = Vector2.new(0.5, 0.5)
				v196.ZIndex = 22
				v196.Parent = p_u_170.effects
				v_u_172.images[v_u_174] = v196
			end
			local v197 = p191 >= 30 and 23 or (p191 >= 20 and 22 or 10)
			v196.Visible = v_u_3.Tile(v196, v197, p191 - (v197 == 23 and 30 or (v197 == 22 and 20 or 4)), p195 < 0)
			v196.Position = UDim2.fromOffset(p192, p193)
			v196.Size = UDim2.fromOffset(p194, p194)
		end
		local v199 = v_u_174
		local v200 = v_u_173
		for v201 = #v_u_172.queue, 1, -1 do
			local v202 = v_u_172.queue[v201]
			local v203 = p_u_170.clock - v202.time
			local v204 = p_u_170.unitMap[v202.a]
			if p171 and (v_u_140[v202.kind] > v203 and (v204 and v204.hp > 0)) then
				if v203 < 0 then
					continue
				end
				local v205, v206 = p_u_170:Point(v202.a)
				local v207, v208 = p_u_170:Point(v202.t)
				v_u_1.Draw(v202.id, v202.aw, v202.kind, v203, v205, v206, v207, v208, v202.dir, v190, v198, p_u_170.reducedLayers or #v_u_172.queue > 2)
			else
				table.remove(v_u_172.queue, v201)
			end
		end
		for v209 = v200 + 1, v_u_172.used do
			v_u_172.pool[v209].Visible = false
		end
		for v210 = v199 + 1, v_u_172.drawn do
			v_u_172.images[v210].Visible = false
		end
		v_u_172.used = v200
		v_u_172.drawn = v199
	end
end
return table.freeze(v_u_3)
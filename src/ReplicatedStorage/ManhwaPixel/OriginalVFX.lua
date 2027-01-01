-- Path : ReplicatedStorage.ManhwaPixel.OriginalVFX
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.OriginalFXFrames)
local v_u_3 = require(script.Parent.OriginalMonarchFrames)
local v_u_4 = require(script.Parent.SkillSockets)
local v_u_5 = require(script.Parent.FXEmissionFrames).Jinwoo
local v_u_6 = {}
v_u_6.__index = v_u_6
local v_u_7 = {
	0,
	0.55,
	0.78,
	0.96,
	1.08,
	1.22,
	1.34,
	1.48,
	1.82,
	2.15,
	2.22,
	2.29,
	2.38,
	2.48,
	2.6,
	2.73
}
local v_u_8 = {
	0,
	0.55,
	0.82,
	1.12,
	1.25,
	1.42,
	1.58,
	1.78,
	2.12,
	2.75,
	2.82,
	2.89,
	3,
	3.1,
	3.22,
	3.33
}
local v_u_9 = {
	0,
	0.03,
	0.06,
	0.09,
	0.14,
	0.2,
	0.25,
	0.32,
	0.38,
	0.43
}
local v_u_10 = {
	1,
	2,
	3,
	4,
	5,
	6,
	8,
	12,
	14,
	16
}
function v_u_6.new(p11, p12, p13, p14, p15) -- name: new
	-- upvalues: (copy) v_u_6
	local v16 = v_u_6
	return setmetatable({
		["front"] = nil,
		["actors"] = nil,
		["point"] = nil,
		["view"] = nil,
		["bounds"] = nil,
		["active"] = nil,
		["pool"] = nil,
		["ghosts"] = nil,
		["ghostPool"] = nil,
		["partners"] = nil,
		["partnerPool"] = nil,
		["created"] = 0,
		["ghostCreated"] = 0,
		["partnerCreated"] = 0,
		["front"] = p11,
		["actors"] = p12,
		["point"] = p13,
		["view"] = p14,
		["bounds"] = p15 or function()
			return 1280, 720
		end,
		["active"] = {},
		["pool"] = {},
		["ghosts"] = {},
		["ghostPool"] = {},
		["partners"] = {},
		["partnerPool"] = {}
	}, v16)
end
function v_u_6.Image(p17) -- name: Image
	local v18 = table.remove(p17.pool)
	if not v18 then
		if p17.created >= 6 then
			return
		end
		v18 = Instance.new("ImageLabel")
		v18.Name = "OriginalFX_Jinwoo"
		v18.BackgroundTransparency = 1
		v18.ResampleMode = Enum.ResamplerMode.Pixelated
		v18.ZIndex = 150
		v18.Parent = p17.actors
		p17.created = p17.created + 1
	end
	v18.Image = "rbxassetid://80613519954458"
	v18.ImageColor3 = Color3.new(1, 1, 1)
	v18.ImageTransparency = 0
	v18.Visible = true
	return v18
end
function v_u_6.Spawn(p19, p20, p21, p22, p23) -- name: Spawn
	local v24, v25 = p19.point(p21)
	if v24 then
		local v26 = p19:Image()
		if v26 then
			local v27 = 256 * (p23 and 0.6 or 1.08)
			v26.Size = UDim2.fromOffset(v27, v27)
			local v28 = {
				["image"] = nil,
				["caster"] = nil,
				["target"] = nil,
				["at"] = nil,
				["normal"] = nil,
				["awake"] = nil,
				["side"] = nil,
				["x"] = nil,
				["y"] = nil,
				["frame"] = 0,
				["lastGhost"] = -1,
				["duration"] = nil,
				["image"] = v26,
				["caster"] = p20.id,
				["target"] = p21,
				["at"] = p22,
				["normal"] = p23,
				["awake"] = p20.awake,
				["side"] = p20.side,
				["x"] = v24,
				["y"] = v25,
				["duration"] = p23 and 0.46 or (p20.awake and 3.4 or 2.8)
			}
			if not p23 and p20.awake then
				local v29 = table.remove(p19.partnerPool)
				if not v29 and p19.partnerCreated < 6 then
					local v30 = Instance.new("ImageLabel")
					v30.Name = "OriginalFX_ShadowAnt"
					v30.BackgroundTransparency = 1
					v30.ResampleMode = Enum.ResamplerMode.Pixelated
					v30.Image = "rbxassetid://78099377552408"
					v30.ZIndex = 151
					v30.Parent = p19.actors
					local v31 = Instance.new("Frame")
					v31.Name = "ShadowAntGround"
					v31.BorderSizePixel = 0
					v31.Size = UDim2.fromOffset(54, 10)
					v31.AnchorPoint = Vector2.new(0.5, 0.5)
					v31.BackgroundColor3 = Color3.fromRGB(12, 5, 20)
					v31.BackgroundTransparency = 0.4
					v31.ZIndex = 1
					v31.Parent = p19.actors
					local v32 = Instance.new("UICorner")
					v32.CornerRadius = UDim.new(1, 0)
					v32.Parent = v31
					p19.partnerCreated = p19.partnerCreated + 1
					v29 = {
						["image"] = v30,
						["shadow"] = v31
					}
				end
				if v29 then
					v29.image.Visible = false
					v29.shadow.Visible = false
					v28.partner = v29
				end
			end
			local v33 = p19.active
			table.insert(v33, v28)
		end
	else
		return
	end
end
function v_u_6.Authority(p34, p35, p36, p37) -- name: Authority
	local v38, v39 = p34.point(p36)
	if v38 then
		local v40 = p34:Image()
		if v40 then
			v40.Image = "rbxassetid://78099377552408"
			local v41 = p34.active
			local v42 = {
				["image"] = nil,
				["caster"] = nil,
				["target"] = nil,
				["at"] = nil,
				["mode"] = "authority",
				["normal"] = true,
				["side"] = nil,
				["x"] = nil,
				["y"] = nil,
				["frame"] = 0,
				["duration"] = 0.52,
				["image"] = v40,
				["caster"] = p35.id,
				["target"] = p36,
				["at"] = p37,
				["side"] = p35.side,
				["x"] = v38,
				["y"] = v39
			}
			table.insert(v41, v42)
		end
	else
		return
	end
end
local function v_u_47(p43, p44, p45, p46) -- name: bounded
	p43.ImageRectSize = Vector2.new(p46 and -p44.w or p44.w, p44.h)
	p43.ImageRectOffset = Vector2.new(p44.x + (p46 and (p44.w or 0) or 0), p44.y)
	p43.Size = UDim2.fromOffset(p44.w * p45, p44.h * p45)
	p43.AnchorPoint = Vector2.new(p46 and 1 - p44.px / p44.w or p44.px / p44.w, p44.py / p44.h)
end
function v_u_6.Partner(p48, p49, p50) -- name: Partner
	-- upvalues: (copy) v_u_47, (copy) v_u_3
	local v51 = p49.partner
	if v51 then
		if p50 < 0.35 then
			v51.image.Visible = false
			v51.shadow.Visible = false
		else
			local v52
			if p50 < 1.2 then
				local v53 = (p50 - 0.35) / 0.215
				local v54 = math.floor(v53) + 1
				v52 = math.min(4, v54)
			elseif p50 < 2.5 then
				local v55 = (p50 - 1.2) * 12
				v52 = math.floor(v55) % 4 + 5
			else
				v52 = p50 < 2.65 and 9 or (p50 < 2.75 and 10 or (p50 < 3 and 11 or 12))
			end
			v_u_47(v51.image, v_u_3[v52], 0.78, p49.side == 2)
			local v56, v57 = p48.point(p49.target)
			local v58, v59 = p48.bounds()
			local v60 = (v56 or p49.x) + (p49.side == 1 and 106 or -106)
			local v61 = v58 - 106
			local v62 = math.clamp(v60, 130, v61)
			local v63 = v57 or p49.y
			local v64 = v59 - 153
			local v65 = math.min(v63, v64)
			v51.image.Position = UDim2.fromOffset(v62, v65)
			local v66 = v51.image
			local v67 = (0.55 - p50) / 0.2
			local v68 = math.clamp(v67, 0, 1)
			local v69 = (p50 - 3.05) / 0.35
			local v70 = math.clamp(v69, 0, 1)
			v66.ImageTransparency = math.max(v68, v70)
			v51.image.Visible = true
			v51.shadow.Position = UDim2.fromOffset(v62, v65 + 2)
			v51.shadow.Visible = true
			v51.shadow.BackgroundTransparency = 0.4 + 0.6 * v51.image.ImageTransparency
		end
	else
		return
	end
end
function v_u_6.Ghost(p71, p72, p73, p74) -- name: Ghost
	-- upvalues: (copy) v_u_1
	local v75 = p71.view(p72)
	if v75 and (v75.x and v75.image.Visible) then
		local v76 = table.remove(p71.ghostPool)
		if not v76 then
			if p71.ghostCreated >= 8 then
				return
			end
			v76 = Instance.new("ImageLabel")
			v76.Name = "OriginalFX_ShadowAfterimage"
			v76.BackgroundTransparency = 1
			v76.ResampleMode = Enum.ResamplerMode.Pixelated
			v76.Parent = p71.actors
			p71.ghostCreated = p71.ghostCreated + 1
		end
		local v77 = v75.image
		v76.Image = v77.Image
		v76.ImageRectSize = v77.ImageRectSize
		v76.ImageRectOffset = v77.ImageRectOffset
		v76.Size = v77.Size
		v76.AnchorPoint = v77.AnchorPoint
		v76.Rotation = v77.Rotation
		v76.Position = UDim2.fromOffset(v75.x - (p73 == 1 and 24 or -24), v75.y)
		v76.ImageColor3 = v75.data and v75.data.look and Color3.fromHex(v_u_1.HunterLooks[v75.data.look].color) or Color3.fromRGB(97, 38, 155)
		v76.ImageTransparency = 0.48
		local v78 = v75.frame.ZIndex - 1
		v76.ZIndex = math.max(1, v78)
		v76.Visible = true
		local v79 = p71.ghosts
		table.insert(v79, {
			["image"] = v76,
			["at"] = p74
		})
	end
end
function v_u_6.Update(p80, p81) -- name: Update
	-- upvalues: (copy) v_u_9, (copy) v_u_8, (copy) v_u_7, (copy) v_u_10, (copy) v_u_3, (copy) v_u_2, (copy) v_u_47, (copy) v_u_5, (copy) v_u_4
	for v82 = #p80.active, 1, -1 do
		local v83 = p80.active[v82]
		local v84 = p81 - v83.at
		local v85 = math.max(0, v84)
		if v83.duration <= v85 then
			v83.image.Visible = false
			local v86 = p80.pool
			local v87 = v83.image
			table.insert(v86, v87)
			if v83.partner then
				v83.partner.image.Visible = false
				v83.partner.shadow.Visible = false
				local v88 = p80.partnerPool
				local v89 = v83.partner
				table.insert(v88, v89)
			end
			table.remove(p80.active, v82)
		else
			local v90 = v83.mode == "authority" and {
				0,
				0.08,
				0.17,
				0.3
			} or v83.normal and v_u_9 or (v83.awake and v_u_8 or v_u_7)
			local v91 = 1
			for v92 = 2, #v90 do
				if v90[v92] > v85 then
					break
				end
				v91 = v92
			end
			local v93
			if v83.normal then
				v93 = v_u_10[v91] or v91
			else
				v93 = v91
			end
			local v94 = v83.mode == "authority" and v_u_3[v91 + 12] or v_u_2[v93]
			local v95
			if v83.mode == "authority" then
				v95 = false
			else
				v95 = v93 >= 10
			end
			if v83.frame ~= v91 then
				if v83.mode == "authority" then
					v_u_47(v83.image, v94, 1.1, v83.side == 2)
				else
					local v96 = v95 and v94 and v94 or v_u_5[v93]
					v83.image.ImageRectSize = Vector2.new(v83.side == 2 and -256 or 256, 256)
					v83.image.ImageRectOffset = Vector2.new(v94.x + (v83.side == 2 and 256 or 0), v94.y)
					v83.image.AnchorPoint = Vector2.new(v83.side == 2 and 1 - v96.px / 256 or v96.px / 256, v96.py / 256)
				end
				v83.frame = v91
			end
			local v97 = p80.view(v83.caster)
			local v98, v99 = v_u_4.Point(v97, "hand")
			local v100, v101 = v_u_4.Point(p80.view(v83.target), "body")
			local v102 = "hand"
			if v95 and v100 then
				v99 = v101
				v98 = v100
				v102 = "body"
			elseif v83.mode == "authority" and (v98 and v100) then
				if not v83.launchX then
					v83.launchX = v98
					v83.launchY = v99
				end
				local v103 = v85 / 0.24
				local v104 = math.clamp(v103, 0, 1)
				v98 = v83.launchX + (v100 - v83.launchX) * v104
				v99 = v83.launchY + (v101 - v83.launchY) * v104
				v102 = "travel"
			end
			if v98 then
				v83.x = v98
				v83.y = v99
			end
			v83.image.Position = UDim2.fromOffset(v83.x, v83.y)
			v83.image:SetAttribute("AnchorKind", v102)
			v83.image:SetAttribute("SocketX", v83.x)
			v83.image:SetAttribute("SocketY", v83.y)
			v83.image.ZIndex = 150
			local v105 = v83.image
			local v106 = (v85 - (v83.duration - 0.18)) / 0.18
			v105.ImageTransparency = math.clamp(v106, 0, 1)
			if not v83.normal and v85 > 0.16 and (v85 < (v83.awake and 2.5 or 1.85) and v85 - v83.lastGhost >= 0.16) then
				p80:Ghost(v83.caster, v83.side, p81)
				v83.lastGhost = v85
			end
			p80:Partner(v83, v85)
		end
	end
	for v107 = #p80.ghosts, 1, -1 do
		local v108 = p80.ghosts[v107]
		local v109 = (p81 - v108.at) / 0.34
		if v109 >= 1 then
			v108.image.Visible = false
			local v110 = p80.ghostPool
			local v111 = v108.image
			table.insert(v110, v111)
			table.remove(p80.ghosts, v107)
		else
			v108.image.ImageTransparency = math.max(0, v109) * 0.52 + 0.48
		end
	end
end
function v_u_6.Clear(p112) -- name: Clear
	for _, v113 in ipairs(p112.active) do
		v113.image.Visible = false
		local v114 = p112.pool
		local v115 = v113.image
		table.insert(v114, v115)
		if not v113.partner then
			continue
		end
		v113.partner.image.Visible = false
		v113.partner.shadow.Visible = false
		local v116 = p112.partnerPool
		local v117 = v113.partner
		table.insert(v116, v117)
	end
	for _, v118 in ipairs(p112.ghosts) do
		v118.image.Visible = false
		local v119 = p112.ghostPool
		local v120 = v118.image
		table.insert(v119, v120)
	end
	local v121 = p112.active
	table.clear(v121)
	local v122 = p112.ghosts
	table.clear(v122)
end
return v_u_6
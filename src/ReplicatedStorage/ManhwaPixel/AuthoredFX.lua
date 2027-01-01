-- Path : ReplicatedStorage.ManhwaPixel.AuthoredFX
local v_u_1 = require(script.Parent.MoriFXFrames)
local v_u_2 = require(script.Parent.SkillSockets)
local v_u_3 = require(script.Parent.FXEmissionFrames).Mori
local v_u_4 = {}
v_u_4.__index = v_u_4
local v_u_5 = {
	0.2,
	0.28,
	0.36,
	0.45,
	0.72,
	0.78,
	0.82,
	0.9,
	1.02,
	1.08,
	1.12,
	1.28,
	1.47,
	1.65,
	1.78,
	1.85
}
function v_u_4.new(p6, p7, p8) -- name: new
	-- upvalues: (copy) v_u_4
	local v9 = v_u_4
	return setmetatable({
		["actors"] = nil,
		["point"] = nil,
		["view"] = nil,
		["active"] = nil,
		["pool"] = nil,
		["created"] = 0,
		["actors"] = p6,
		["point"] = p7,
		["view"] = p8,
		["active"] = {},
		["pool"] = {}
	}, v9)
end
function v_u_4.Spawn(p10, p11, p12, p13, p14, p15, p16) -- name: Spawn
	local v17 = table.remove(p10.pool)
	if not v17 then
		if p10.created >= 10 then
			return
		end
		v17 = Instance.new("ImageLabel")
		v17.Name = "AuthoredFX_Mori"
		v17.BackgroundTransparency = 1
		v17.ResampleMode = Enum.ResamplerMode.Pixelated
		v17.ZIndex = 150
		v17.Parent = p10.actors
		p10.created = p10.created + 1
	end
	v17.Image = "rbxassetid://84522570381099"
	v17.ImageColor3 = Color3.new(1, 1, 1)
	v17.ImageTransparency = 0
	v17.AnchorPoint = Vector2.zero
	v17.Visible = false
	local v18 = p10.active
	local v19 = {
		["image"] = v17,
		["caster"] = p11.id,
		["target"] = p12,
		["side"] = p11.side,
		["at"] = p13,
		["normal"] = p14,
		["pulse"] = p15,
		["kickOnly"] = p16,
		["duration"] = p14 and 0.5 or (p15 and 0.85 or 1.9)
	}
	table.insert(v18, v19)
end
function v_u_4.Clear(p20) -- name: Clear
	for _, v21 in ipairs(p20.active) do
		v21.image.Visible = false
		local v22 = p20.pool
		local v23 = v21.image
		table.insert(v22, v23)
	end
	local v24 = p20.active
	table.clear(v24)
end
function v_u_4.Update(p25, p26) -- name: Update
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
	for v27 = #p25.active, 1, -1 do
		local v28 = p25.active[v27]
		local v29 = p26 - v28.at
		if v28.duration <= v29 then
			v28.image.Visible = false
			local v30 = p25.pool
			local v31 = v28.image
			table.insert(v30, v31)
			table.remove(p25.active, v27)
		elseif v29 >= 0 then
			local v32 = 0
			if v28.normal then
				v32 = v29 < 0.22 and 0 or (v29 < 0.3 and 1 or (v29 < 0.34 and 2 or (v29 < 0.42 and 3 or 4)))
				if v32 > 0 and not v28.kickOnly then
					v32 = v32 + 4
				end
			elseif v28.pulse then
				local v33 = v29 / 0.105
				local v34 = math.floor(v33)
				v32 = math.min(7, v34) + 9
			else
				for v35, v36 in ipairs(v_u_5) do
					if v36 > v29 then
						break
					end
					v32 = v35
				end
			end
			local v37 = v_u_1[v32]
			if v37 and not v37.empty then
				local v38 = p25.view(v28.caster)
				local v39 = v28.pulse or v32 >= 9
				local v40 = v39 and "body" or (v32 <= 4 and "foot" or "staffTip")
				local v41 = v_u_2.Point
				if v39 then
					v38 = p25.view(v28.target) or v38
				end
				local v42, v43 = v41(v38, v40)
				if v42 then
					local v44 = v28.normal and 0.78 or (v28.pulse and 1.45 or (v32 >= 5 and v32 <= 8 and 1.5 or 1.3))
					local v45 = v39 and v37 and v37 or v_u_3[v32]
					local v46 = v28.side == 2
					local v47 = v46 and v37.w - v45.px or v45.px
					v28.image.ImageRectOffset = Vector2.new(v37.x + (v46 and (v37.w or 0) or 0), v37.y)
					v28.image.ImageRectSize = Vector2.new(v46 and -v37.w or v37.w, v37.h)
					v28.image.Size = UDim2.fromOffset(v37.w * v44, v37.h * v44)
					v28.image.Position = UDim2.fromOffset(v42 - v47 * v44, v43 - v45.py * v44)
					v28.image.Visible = true
					v28.image.ImageTransparency = 0
					v28.image.ZIndex = 150
					v28.image:SetAttribute("AnchorKind", v40)
					v28.image:SetAttribute("SocketX", v42)
					v28.image:SetAttribute("SocketY", v43)
				else
					v28.image.Visible = false
				end
			else
				v28.image.Visible = false
			end
		else
			v28.image.Visible = false
		end
	end
end
return v_u_4
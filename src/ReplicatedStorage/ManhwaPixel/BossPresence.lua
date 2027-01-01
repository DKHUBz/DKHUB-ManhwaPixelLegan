-- Path : ReplicatedStorage.ManhwaPixel.BossPresence
local v_u_1 = require(script.Parent.GameData)
local v2 = {}
local v_u_3 = {
	["shadow"] = 1,
	["regressor"] = 2,
	["twin"] = 3
}
local v_u_4 = {
	["fire"] = 4,
	["water"] = 5,
	["nature"] = 6,
	["light"] = 7,
	["dark"] = 8
}
local v_u_5 = {
	"ff9d4e",
	"f58b98",
	"d5ed79",
	"ffb566",
	"8ceeff",
	"97dc8b",
	"ffe5a2",
	"cd9fff",
	"d1cbbb"
}
local v_u_6 = {
	1.7,
	0.9,
	1.35,
	1.7,
	1.05,
	1.12,
	0.85,
	1,
	1.25
}
local function v_u_13(p7) -- name: build
	-- upvalues: (copy) v_u_1
	local v8 = Instance.new("Frame")
	v8.Name = "BossPresence"
	v8.BackgroundTransparency = 1
	v8.Size = UDim2.fromScale(1, 1)
	v8.ZIndex = 0
	v8.Parent = p7.frame
	local v9 = Instance.new("ImageLabel")
	v9.Name = "PresenceArt"
	v9.BackgroundTransparency = 1
	v9.BorderSizePixel = 0
	v9.Image = v_u_1.Assets.BossPresence
	v9.ImageRectSize = Vector2.new(256, 256)
	v9.AnchorPoint = Vector2.new(0.5, 0.90234375)
	v9.ResampleMode = Enum.ResamplerMode.Pixelated
	v9.ZIndex = 1
	v9.Parent = v8
	local v10 = {}
	for v11 = 1, 4 do
		local v12 = Instance.new("Frame")
		v12.Name = "Ember" .. v11
		v12.BorderSizePixel = 0
		v12.ZIndex = 2
		v12.Parent = v8
		v10[v11] = v12
	end
	p7.presence = {
		["group"] = v8,
		["plume"] = v9,
		["sparks"] = v10
	}
	return p7.presence
end
function v2.Update(p14, p15, p16, p17, p18) -- name: Update
	-- upvalues: (copy) v_u_13, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v19 = p14.presence
	if p18 and (p15.boss and (p15.hp > 0 and (not p16.done and p16.mode ~= "dummy"))) then
		local v20 = v19 or v_u_13(p14)
		local v21 = v_u_3[p15.raidBoss] or (v_u_4[p15.element] or 9)
		local v22 = p17 * 14
		local v23 = math.floor(v22)
		local v24 = (p15.pose == "special" or p16.bossNuke and p16.bossNuke.id == p15.id) and true or false
		if v20.frame ~= v23 or (v20.tile ~= v21 or (v20.charging ~= v24 or not v20.group.Visible)) then
			if v20.tile ~= v21 then
				v20.tile = v21
				v20.group:SetAttribute("AuraTile", v21)
				local v25 = v20.plume
				local v26 = Vector2.new
				local v27 = (v21 - 1) % 3 * 256
				local v28 = (v21 - 1) / 3
				v25.ImageRectOffset = v26(v27, math.floor(v28) * 256)
				for _, v29 in ipairs(v20.sparks) do
					v29.BackgroundColor3 = Color3.fromHex(v_u_5[v21])
				end
			end
			v20.group.Visible = true
			v20.frame = v23
			v20.charging = v24
			local v30 = v23 / 14 * v_u_6[v21]
			local v31 = v30 * 2.4
			local v32 = math.sin(v31)
			local v33 = p14.bodyHeight or 160
			local v34 = v20.plume
			local v35 = UDim2.fromOffset
			local v36 = v33 * ((v24 and 1.58 or 1.44) + v32 * 0.035)
			local v37 = math.round(v36)
			local v38 = v33 * (v32 * 0.045 + 1.2)
			v34.Size = v35(v37, (math.round(v38)))
			local v39 = v20.plume
			local v40 = UDim2.fromOffset
			local v41 = math.sin(v30) * 3
			v39.Position = v40(math.round(v41) + 85, 181)
			v20.plume.ImageTransparency = (v24 and 0.08 or 0.22) + v32 * 0.045
			for v42, v43 in ipairs(v20.sparks) do
				local v44 = (v30 * 0.38 + v42 * 0.271) % 1
				local v45 = (v42 % 2 == 0 and 1 or -1) * v33
				local v46 = v30 + v42
				local v47 = 85 + v45 * (math.sin(v46) * 0.05 + 0.43 + 0.11 * v44)
				local v48 = UDim2.fromOffset
				local v49 = math.round(v47)
				local v50 = 176 - v33 * (0.09 + 0.91 * v44)
				v43.Position = v48(v49, (math.round(v50)))
				local v51 = v44 > 0.8 and 2 or 4
				v43.Size = UDim2.fromOffset(v51, v21 == 2 and 7 or v51)
				local v52 = 2 * v44 - 1
				v43.BackgroundTransparency = math.abs(v52) * 0.65 + 0.2
			end
		end
	else
		if v19 and v19.group.Visible then
			v19.group.Visible = false
		end
		return
	end
end
return v2
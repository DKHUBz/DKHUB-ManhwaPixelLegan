-- Path : ReplicatedStorage.ManhwaPixel.SceneTransition
local v_u_1 = game:GetService("TweenService")
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.StoryLocations)
local v_u_4 = {}
local v_u_5 = {
	["story"] = Color3.fromRGB(211, 209, 220),
	["rush"] = Color3.fromRGB(211, 197, 190)
}
function v_u_4.Tint(p6) -- name: Tint
	-- upvalues: (copy) v_u_5
	return v_u_5[p6] or Color3.new(1, 1, 1)
end
local v_u_7 = {
	["shadow"] = "rbxassetid://138959963253249",
	["regressor"] = "rbxassetid://113769062739078",
	["twin"] = "rbxassetid://70395746389768"
}
function v_u_4.RaidAsset(p8) -- name: RaidAsset
	-- upvalues: (copy) v_u_7
	return v_u_7[p8 or "shadow"] or "rbxassetid://138959963253249"
end
function v_u_4.Asset(p9, p10, p11) -- name: Asset
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2
	if p9 == "raid" then
		return v_u_4.RaidAsset(p11)
	end
	if p9 == "story" then
		local v12 = v_u_3[p10 or 1]
		if v12 and v12.image then
			return v12.image
		end
	end
	return v_u_2.Assets[v_u_2.SceneAssets[p9] or p9] or v_u_2.Assets.Background
end
local v_u_13 = {}
local v14 = v_u_2.Assets.Infinite
if v14 then
	v_u_13[v14] = { 0.63, 1.7777777777777777 }
end
local v15 = v_u_4.Asset("rush")
if v15 then
	v_u_13[v15] = { 0.535, 1.5 }
end
local v16 = v_u_4.Asset("world")
if v16 then
	v_u_13[v16] = { 0.66, 2 }
end
local v17 = v_u_4.Asset("element")
if v17 then
	v_u_13[v17] = { 0.65, 2 }
end
local v18 = v_u_4.Asset("dungeon")
if v18 then
	v_u_13[v18] = { 0.73, 1.7777777777777777 }
end
local v19 = v_u_4.Asset("arena")
if v19 then
	v_u_13[v19] = { 0.685, 2 }
end
local v20 = v_u_4.Asset("guild")
if v20 then
	v_u_13[v20] = { 0.655, 2 }
end
local v21 = v_u_4.Asset("dummy")
if v21 then
	v_u_13[v21] = { 0.65, 2 }
end
local v22 = v_u_4.Asset("duel")
if v22 then
	v_u_13[v22] = { 0.65, 2 }
end
v_u_13["rbxassetid://138959963253249"] = { 0.68, 2 }
v_u_13["rbxassetid://113769062739078"] = { 0.66, 2 }
v_u_13["rbxassetid://70395746389768"] = { 0.67, 2 }
local v23 = require(script.Parent.NYLastHour.Media).arena
if v23 then
	v_u_13[v23] = { 0.757, 1.7777777777777777 }
end
for v24, v25 in ipairs({
	0.51,
	0.67,
	0.67,
	0.67,
	0.66,
	0.69,
	0.68,
	0.66,
	0.65,
	0.67,
	0.695,
	0.67,
	0.68,
	0.711,
	0.707,
	0.654,
	0.718,
	0.69,
	0.805,
	0.762,
	0.692,
	0.737,
	0.731,
	0.73,
	0.731,
	0.68,
	0.652
}) do
	local v26 = v_u_3[v24]
	if not v26 then
		continue
	end
	local v27 = v26.image
	if not v27 then
		continue
	end
	v_u_13[v27] = { v25, 1.7777777777777777 }
end
function v_u_4.Floor(p28) -- name: Floor
	-- upvalues: (copy) v_u_13
	local v29 = v_u_13[p28]
	if v29 then
		v29 = v29[1]
	end
	return v29
end
local v_u_30 = {
	[v_u_3[19].image] = 428,
	[v_u_3[20].image] = 405
}
local v_u_31 = { 0.65, 1.7777777777777777 }
local function v_u_47(p32, p33, p34, p35) -- name: align
	-- upvalues: (copy) v_u_30, (copy) v_u_13, (copy) v_u_31
	if p32 then
		local v36 = v_u_30[p32.Image]
		if v36 then
			p32.AnchorPoint = Vector2.new(0, 1)
			p32.Position = UDim2.fromScale(0, 1)
			local v37 = UDim2.new
			local v38 = p34 * 0.064
			p32.Size = v37(1, 0, 1, (math.round(v38)))
			p32.SliceCenter = Rect.new(0, 0, 944, v36)
			local v39 = (p34 - p35) / (531 - v36)
			p32.SliceScale = math.clamp(v39, 0.1, 6)
			p32.ScaleType = Enum.ScaleType.Slice
		else
			if p32.ScaleType == Enum.ScaleType.Slice then
				p32.ScaleType = Enum.ScaleType.Crop
			end
			local v40 = v_u_13[p32.Image] or v_u_31
			local v41 = v40[1]
			local v42 = v40[2]
			local v43 = p34 + 2 * (v41 - 0.5) * p33 / v42 - 2 * p35
			local v44 = (p34 - p35) / (1 - v41) - p34
			local v45 = math.max(0, v43, v44)
			local v46 = math.ceil(v45)
			p32.AnchorPoint = Vector2.new(0, 1)
			p32.Position = UDim2.fromScale(0, 1)
			p32.Size = UDim2.new(1, 0, 1, v46)
		end
	else
		return
	end
end
local v_u_48 = {
	["side"] = 1,
	["slot"] = 1
}
function v_u_4.Layout(p49) -- name: Layout
	-- upvalues: (copy) v_u_48, (copy) v_u_47
	local v50 = p49.designWidth
	local v51 = p49.designHeight
	if p49.background and (v50 and (v51 and (v50 >= 1 and v51 >= 1))) then
		local _, v52 = p49:Position(v_u_48)
		local v53 = v52 - 21
		p49.minContactY = v52 - 9
		v_u_47(p49.background, v50, v51, v53)
		v_u_47(p49.scenePendingImage, v50, v51, v53)
	end
end
function v_u_4.Set(p_u_54, p_u_55, p56) -- name: Set
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	local v_u_57 = p_u_54.background
	if v_u_57 then
		require(script.Parent.NYLastHour.Fireworks).sync(p_u_54, p56)
		v_u_57:SetAttribute("Mode", p56)
		v_u_57.ImageColor3 = v_u_4.Tint(p56)
		if v_u_57.Image == p_u_55 then
			if p_u_54.scenePendingImage then
				p_u_54.sceneToken = {}
				p_u_54.scenePendingImage:Destroy()
				p_u_54.scenePendingImage = nil
			end
			p_u_54.sceneRequested = p_u_55
			return
		elseif p_u_54.sceneRequested ~= p_u_55 and (not p_u_54.sceneRetryAt or os.clock() >= (p_u_54.sceneRetryAt[p_u_55] or 0)) then
			p_u_54.sceneRequested = p_u_55
			local v_u_58 = {}
			p_u_54.sceneToken = v_u_58
			if p_u_54.scenePendingImage then
				p_u_54.scenePendingImage:Destroy()
			end
			local v_u_59 = v_u_57:Clone()
			v_u_59.Name = "LoadingBattleBackdrop"
			v_u_59.Image = p_u_55
			v_u_59.ImageTransparency = 0.999
			v_u_59.Parent = v_u_57.Parent
			p_u_54.scenePendingImage = v_u_59
			v_u_4.Layout(p_u_54)
			task.spawn(function()
				-- upvalues: (copy) v_u_59, (copy) p_u_54, (copy) v_u_58, (copy) v_u_57, (copy) p_u_55, (ref) v_u_1, (ref) v_u_4
				local v60 = os.clock() + 15
				while v_u_59.Parent and (p_u_54.sceneToken == v_u_58 and (not v_u_59.IsLoaded and os.clock() < v60)) do
					task.wait(0.05)
				end
				if v_u_59.Parent and p_u_54.sceneToken == v_u_58 then
					if v_u_59.IsLoaded then
						local v61 = v_u_1:Create(v_u_59, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							["ImageTransparency"] = 0
						})
						v61:Play()
						v61.Completed:Wait()
						if p_u_54.sceneToken == v_u_58 and v_u_59.Parent then
							v_u_57.Image = p_u_55
							v_u_57:SetAttribute("SceneLoadFailed", nil)
							v_u_59:Destroy()
							p_u_54.scenePendingImage = nil
							v_u_4.Layout(p_u_54)
						end
					else
						v_u_57:SetAttribute("SceneLoadFailed", p_u_55)
						p_u_54.sceneRequested = nil
						p_u_54.sceneRetryAt = p_u_54.sceneRetryAt or {}
						p_u_54.sceneRetryAt[p_u_55] = os.clock() + 30
						v_u_59:Destroy()
						p_u_54.scenePendingImage = nil
						return
					end
				else
					return
				end
			end)
		end
	else
		return
	end
end
return v_u_4
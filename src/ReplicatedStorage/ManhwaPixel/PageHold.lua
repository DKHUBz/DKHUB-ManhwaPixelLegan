-- Path : ReplicatedStorage.ManhwaPixel.PageHold
local v_u_1 = game:GetService("RunService")
local v_u_2 = {}
local v_u_3 = setmetatable({}, {
	["__mode"] = "k"
})
local function v_u_7(p4) -- name: scrolls
	local v5 = {}
	for _, v6 in ipairs(p4:GetDescendants()) do
		if not v6:IsA("ScrollingFrame") or v6.CanvasPosition.Y <= 0 and v6.CanvasPosition.X <= 0 then
			continue
		end
		v5[v6.Name] = v6.CanvasPosition
	end
	return next(v5) and v5 and v5 or nil
end
local function v_u_20(p_u_8, p_u_9, p_u_10, p_u_11) -- name: settle
	-- upvalues: (copy) v_u_1
	local v_u_12 = 0
	local v_u_13 = {}
	local v_u_14 = os.clock()
	local v_u_16 = p_u_8.DescendantAdded:Connect(function(p15)
		-- upvalues: (ref) v_u_12, (copy) p_u_9, (copy) v_u_13
		v_u_12 = 0
		if p_u_9 and (p15:IsA("ScrollingFrame") and p_u_9[p15.Name]) then
			v_u_13[p15] = p_u_9[p15.Name]
		end
	end)
	if p_u_9 then
		for _, v17 in ipairs(p_u_8:GetDescendants()) do
			if not (v17:IsA("ScrollingFrame") and p_u_9[v17.Name]) then
				continue
			end
			v_u_13[v17] = p_u_9[v17.Name]
		end
	end
	task.spawn(function()
		-- upvalues: (ref) v_u_1, (ref) v_u_12, (copy) v_u_13, (copy) v_u_14, (copy) p_u_8, (copy) p_u_10, (copy) v_u_16, (copy) p_u_11
		v_u_1.RenderStepped:Wait()
		v_u_12 = v_u_12 + 1
		for v18, v19 in pairs(v_u_13) do
			if v18.Parent and (v18.CanvasPosition == Vector2.zero and v18.AbsoluteCanvasSize.Y > 0) then
				v18.CanvasPosition = v19
			end
			if v18.CanvasPosition == Vector2.zero then
				continue
			end
			v_u_13[v18] = nil
		end
		if v_u_12 < 4 and (os.clock() - v_u_14 <= 0.45 and (p_u_8.Parent and p_u_10())) then
			break
		end
		v_u_16:Disconnect()
		p_u_11()
	end)
end
function v_u_2.Body(p21, p_u_22, p23) -- name: Body
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_20
	local v_u_24 = v_u_3[p_u_22]
	local v25 = p21 and p21.refreshAt
	if v25 then
		v25 = os.clock() - p21.refreshAt < 0.03
	end
	local v26
	if v25 then
		v26 = v_u_7(p_u_22) or nil
	else
		v26 = nil
	end
	local v27 = {}
	for _, v28 in ipairs(p_u_22:GetChildren()) do
		if p23 and p23[v28.Name] or v_u_24 and v_u_24.held[v28] then
			continue
		end
		if v_u_24 or not (v28:IsA("GuiObject") and v28.Visible) then
			v28:Destroy()
		else
			table.insert(v27, v28)
		end
	end
	if v_u_24 then
		v26 = v26 or v_u_24.saved
	else
		if #v27 == 0 then
			return
		end
		v_u_24 = {
			["held"] = {}
		}
		v_u_3[p_u_22] = v_u_24
		for _, v29 in ipairs(v27) do
			v_u_24.held[v29] = true
			v29.Interactable = false
			v29.ZIndex = v29.ZIndex + 3000
			v29.Name = "Held"
			for _, v30 in ipairs(v29:GetDescendants()) do
				v30.Name = "Held"
			end
		end
	end
	local v_u_31 = {}
	v_u_24.ticket = v_u_31
	v_u_24.saved = v26
	v_u_20(p_u_22, v26, function()
		-- upvalues: (ref) v_u_24, (copy) v_u_31
		return v_u_24.ticket == v_u_31
	end, function()
		-- upvalues: (ref) v_u_24, (copy) v_u_31, (ref) v_u_3, (copy) p_u_22
		if v_u_24.ticket == v_u_31 then
			v_u_3[p_u_22] = nil
			for v32 in pairs(v_u_24.held) do
				v32:Destroy()
			end
		end
	end)
end
function v_u_2.Page(p_u_33, p34, p35, p36) -- name: Page
	-- upvalues: (copy) v_u_7, (copy) v_u_2, (copy) v_u_20
	local v_u_37 = p34:GetAttribute("ReferenceTitle") or (p34:GetAttribute("PlayVersion") and "play/" .. tostring(p35) or nil)
	local v_u_38 = p_u_33.pageHold
	if not v_u_37 or (not p34.Parent or (not p34.Visible or p34.Name ~= "ModalOverlay")) then
		return false
	end
	local v39 = p_u_33 and p_u_33.refreshAt
	if v39 then
		v39 = os.clock() - p_u_33.refreshAt < 0.03
	end
	local v_u_40
	if v39 then
		v_u_40 = v_u_7(p34) or nil
	else
		v_u_40 = nil
	end
	if v_u_38 then
		if v_u_38.key == v_u_37 then
			v_u_40 = v_u_40 or v_u_38.saved
			p36(p34)
		else
			v_u_2.Release(p_u_33)
			v_u_38 = nil
		end
	end
	if not v_u_38 then
		v_u_38 = {
			["old"] = p34,
			["key"] = v_u_37,
			["retire"] = p36
		}
		p_u_33.pageHold = v_u_38
		p34.Interactable = false
		p34.Name = "HeldMenu"
	end
	local v_u_41 = {}
	v_u_38.ticket = v_u_41
	v_u_38.saved = v_u_40
	task.defer(function()
		-- upvalues: (copy) p_u_33, (ref) v_u_38, (copy) v_u_41, (copy) v_u_37, (ref) v_u_2, (ref) v_u_20, (ref) v_u_40
		if p_u_33.pageHold == v_u_38 and v_u_38.ticket == v_u_41 then
			local v_u_42 = p_u_33.overlay
			if v_u_42 and v_u_42 ~= v_u_38.old then
				local v43 = p_u_33.modalPage
				if (v_u_42:GetAttribute("ReferenceTitle") or (v_u_42:GetAttribute("PlayVersion") and "play/" .. tostring(v43) or nil)) == v_u_37 then
					v_u_38.old.ZIndex = v_u_42.ZIndex + 1
					if v_u_38.old.BackgroundTransparency > 0 then
						v_u_38.old.BackgroundTransparency = 1
					end
					v_u_20(v_u_42, v_u_40, function()
						-- upvalues: (ref) p_u_33, (ref) v_u_38, (ref) v_u_41, (copy) v_u_42
						local v44
						if p_u_33.pageHold == v_u_38 and v_u_38.ticket == v_u_41 then
							v44 = p_u_33.overlay == v_u_42
						else
							v44 = false
						end
						return v44
					end, function()
						-- upvalues: (ref) p_u_33, (ref) v_u_38, (ref) v_u_41, (ref) v_u_2
						if p_u_33.pageHold == v_u_38 and v_u_38.ticket == v_u_41 then
							v_u_2.Release(p_u_33)
						end
					end)
					return
				end
			end
			v_u_2.Release(p_u_33)
		end
	end)
	return true
end
function v_u_2.Release(p45) -- name: Release
	local v46 = p45.pageHold
	p45.pageHold = nil
	if v46 and (v46.old.Parent and v46.old ~= p45.overlay) then
		v46.retire(v46.old)
	end
end
return v_u_2
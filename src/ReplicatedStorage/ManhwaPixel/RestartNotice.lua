-- Path : ReplicatedStorage.ManhwaPixel.RestartNotice
return {
	["Expired"] = function(p1, p2) -- name: Expired
		local v3
		if p1 == nil then
			v3 = false
		else
			v3 = p1 + 30 <= p2
		end
		return v3
	end,
	["Mount"] = function(_, p_u_4, p_u_5) -- name: Mount
		local v6 = p_u_5:FindFirstChild("ServerTransfer")
		if v6 then
			v6:Destroy()
		end
		local function v12() -- name: changed
			-- upvalues: (copy) p_u_5, (copy) p_u_4
			local v7 = p_u_5:FindFirstChild("IncompleteParty")
			if v7 then
				v7:Destroy()
			end
			if p_u_4:GetAttribute("RestartStatus") == "partial" then
				local v8 = Instance.new("ScreenGui")
				v8.Name = "IncompleteParty"
				v8.DisplayOrder = 150
				v8.ResetOnSpawn = false
				v8.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
				local v9 = Instance.new("TextLabel")
				v9.Name = "PartyStatus"
				v9.AnchorPoint = Vector2.new(0.5, 0)
				v9.Position = UDim2.fromScale(0.5, 0.3)
				v9.Size = UDim2.new(0.8, 0, 0, 40)
				v9.BackgroundColor3 = Color3.fromHex("101C34")
				v9.BorderSizePixel = 0
				v9.Font = Enum.Font.BuilderSansBold
				v9.TextColor3 = Color3.fromHex("FFCE62")
				v9.TextScaled = true
				v9.TextWrapped = false
				v9.Text = "SOME PLAYERS DID NOT RETURN"
				local v10 = Instance.new("UISizeConstraint")
				v10.MaxSize = Vector2.new(410, 40)
				v10.Parent = v9
				local v11 = Instance.new("UITextSizeConstraint")
				v11.MaxTextSize = 18
				v11.MinTextSize = 1
				v11.Parent = v9
				v9.Parent = v8
				v8.Parent = p_u_5
				game:GetService("Debris"):AddItem(v8, 5)
			end
		end
		local v_u_13 = p_u_4:GetAttributeChangedSignal("RestartStatus"):Connect(v12)
		p_u_5.Destroying:Once(function()
			-- upvalues: (copy) v_u_13
			v_u_13:Disconnect()
		end)
		v12()
	end
}
-- Path : ReplicatedStorage.ManhwaPixel.HudTypography
local v1 = {}
local v_u_2 = Enum.Font.Arcade
local v_u_3 = Enum.Font.BuilderSansBold
function v1.bind(p_u_4) -- name: bind
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v_u_5 = {}
	local v_u_6 = nil
	local v_u_7 = nil
	local function v_u_10(p8) -- name: detach
		-- upvalues: (copy) v_u_5
		local v9 = v_u_5[p8]
		if v9 then
			v_u_5[p8] = nil
			v9.change:Disconnect()
			if v9.placeholder then
				v9.placeholder:Disconnect()
			end
			if v9.applied and p8.Parent then
				if v9.original then
					p8.FontFace = v9.original
					return
				end
				p8:ResetPropertyToDefault("FontFace")
			end
		end
	end
	local function v_u_20(p_u_11) -- name: attach
		-- upvalues: (copy) v_u_5, (ref) v_u_3, (ref) v_u_2
		local v12 = p_u_11.ClassName
		if v12 == "TextLabel" or (v12 == "TextButton" or v12 == "TextBox") then
			if v_u_5[p_u_11] or p_u_11:GetAttribute("NativeFixedFont") then
				return
			else
				local v_u_13 = v12 == "TextBox"
				local v14 = p_u_11:IsPropertyModified("FontFace")
				if not p_u_11.AutoLocalize or (v14 or v_u_13) then
					local v_u_15 = {}
					local v16
					if v14 then
						v16 = p_u_11.FontFace or nil
					else
						v16 = nil
					end
					v_u_15.original = v16
					v_u_5[p_u_11] = v_u_15
					local function v19() -- name: refresh
						-- upvalues: (ref) v_u_5, (copy) p_u_11, (copy) v_u_15, (copy) v_u_13, (ref) v_u_3, (ref) v_u_2
						if v_u_5[p_u_11] == v_u_15 then
							local v17 = p_u_11.ContentText
							if v17 == "" then
								v17 = p_u_11.Text
							end
							if v_u_13 and p_u_11.Text == "" then
								v17 = p_u_11.PlaceholderText
								if p_u_11.AutoLocalize and p_u_11.ContentText ~= "" then
									v17 = p_u_11.ContentText
								end
							end
							if v17 ~= "" then
								local v18
								if v17:find("[\224][\184-\185]") then
									v18 = v_u_3
								else
									v18 = v_u_2
								end
								if p_u_11.Font ~= v18 then
									v_u_15.applied = true
									p_u_11.Font = v18
								end
							end
						else
							return
						end
					end
					v_u_15.change = p_u_11:GetPropertyChangedSignal("ContentText"):Connect(v19)
					if v_u_13 then
						v_u_15.placeholder = p_u_11:GetPropertyChangedSignal("PlaceholderText"):Connect(v19)
					end
					v19()
				end
			end
		else
			return
		end
	end
	local function v23() -- name: sync
		-- upvalues: (copy) p_u_4, (ref) v_u_6, (copy) v_u_20, (ref) v_u_7, (copy) v_u_10, (copy) v_u_5
		if p_u_4:GetAttribute("ThaiText") == true then
			if not v_u_6 then
				v_u_6 = p_u_4.DescendantAdded:Connect(v_u_20)
				v_u_7 = p_u_4.DescendantRemoving:Connect(v_u_10)
				for _, v21 in p_u_4:GetDescendants() do
					v_u_20(v21)
				end
			end
		else
			if v_u_6 then
				v_u_6:Disconnect()
				v_u_7:Disconnect()
				v_u_6 = nil
				v_u_7 = nil
				for v22 in pairs(v_u_5) do
					v_u_10(v22)
				end
			end
			return
		end
	end
	p_u_4:GetAttributeChangedSignal("ThaiText"):Connect(v23)
	v23()
end
return v1
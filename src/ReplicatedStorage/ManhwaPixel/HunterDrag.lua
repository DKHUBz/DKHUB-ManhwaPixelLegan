-- Path : ReplicatedStorage.ManhwaPixel.HunterDrag
local v_u_1 = game:GetService("UserInputService")
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.GameData)
local v4 = {}
local function v_u_6(p5) -- name: point
	return Vector2.new(p5.Position.X, p5.Position.Y)
end
function v4.attach(p_u_7, p_u_8, p_u_9, p_u_10, p_u_11) -- name: attach
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_6
	local v_u_12 = {}
	local v_u_13 = {}
	local v_u_14 = p_u_9.TextColor3
	local function v_u_17(p15, p16) -- name: instruction
		-- upvalues: (copy) p_u_11, (ref) v_u_3
		if p_u_11 and p_u_11.hint then
			return p_u_11.hint(p15, p16)
		else
			return not p16 and "DROP ON A TEAM SLOT   /   RELEASE OUTSIDE TO CANCEL" or string.upper(v_u_3.Heroes[p15].name) .. "   >   " .. ({
				"FRONT L",
				"FRONT R",
				"BACK R",
				"BACK L"
			})[p16]
		end
	end
	local v_u_18 = nil
	local v_u_19 = nil
	local v_u_20 = nil
	local v21 = {}
	local function v_u_25(p22) -- name: finish
		-- upvalues: (ref) v_u_18, (copy) p_u_8, (copy) p_u_9, (ref) v_u_20, (copy) v_u_14, (ref) v_u_19, (copy) p_u_7, (copy) p_u_11, (copy) p_u_10
		local v_u_23 = v_u_18
		if v_u_23 then
			v_u_18 = nil
			if v_u_23.ghost then
				v_u_23.ghost:Destroy()
				if v_u_23.outline then
					v_u_23.outline:Destroy()
				end
				if p_u_8.Parent then
					p_u_8.ScrollingEnabled = v_u_23.wasScrollable
				end
				if p_u_9.Parent then
					p_u_9.Text = v_u_20
					p_u_9.TextColor3 = v_u_14
				end
				v_u_19 = v_u_23.button
				task.delay(0.18, function()
					-- upvalues: (ref) v_u_19, (copy) v_u_23
					if v_u_19 == v_u_23.button then
						v_u_19 = nil
					end
				end)
				if p22 and v_u_23.target then
					local v24 = p_u_7.Parent
					if v24 then
						v24 = not (p_u_8.Parent and p_u_11) or (not p_u_11.active or p_u_11.active())
					end
					if v24 and v_u_23.button.Parent then
						p_u_10(v_u_23.key, v_u_23.target)
					end
				end
			end
		end
	end
	local function v_u_40(p26, p27) -- name: move
		-- upvalues: (ref) v_u_18, (copy) p_u_7, (copy) p_u_8, (copy) p_u_11, (copy) v_u_25, (ref) v_u_19, (ref) v_u_20, (copy) p_u_9, (ref) v_u_2, (copy) v_u_12, (copy) v_u_17
		local v_u_28 = v_u_18
		if v_u_28 then
			if v_u_28.button.Parent then
				local v29 = p_u_7.Parent
				if v29 then
					v29 = not (p_u_8.Parent and p_u_11) or (not p_u_11.active or p_u_11.active())
				end
				if v29 then
					if not v_u_28.ghost then
						if not p27 and (p26 - v_u_28.origin).Magnitude < (v_u_28.touch and 9 or 7) then
							return
						end
						if v_u_28.touch and v_u_28.scrolling then
							v_u_19 = v_u_28.button
							task.delay(0.3, function()
								-- upvalues: (ref) v_u_19, (copy) v_u_28
								if v_u_19 == v_u_28.button then
									v_u_19 = nil
								end
							end)
							v_u_25()
							return
						end
						v_u_28.wasScrollable = p_u_8.ScrollingEnabled
						p_u_8.ScrollingEnabled = false
						v_u_20 = p_u_9.Text
						local v30 = p_u_9
						local v31 = v_u_28.key
						v30.Text = not (p_u_11 and p_u_11.hint) and "DROP ON A TEAM SLOT   /   RELEASE OUTSIDE TO CANCEL" or p_u_11.hint(v31, nil)
						p_u_9.TextColor3 = v_u_2.C.gold
						v_u_2.HideTooltip()
						local v32 = v_u_2.Frame(p_u_7, "DragHunter", 0, 0, 88, 88, v_u_2.C.bg)
						v32.ZIndex = 300
						v32.BorderSizePixel = 3
						v32.BorderColor3 = v_u_2.C.gold
						v32.AnchorPoint = Vector2.new(0.5, v_u_28.touch and 1.1 or 0.5)
						if p_u_11 and p_u_11.scale then
							local v33 = Instance.new("UIScale")
							v33.Scale = p_u_11.scale
							v33.Parent = v32
						end
						v_u_2.Portrait(v32, v_u_28.key, 3, 3, 82, v_u_28.awake, 0.74)
						v_u_28.ghost = v32
					end
					local v34 = (p26 - p_u_7.AbsolutePosition) / p_u_7.AbsoluteSize
					v_u_28.ghost.Position = UDim2.fromScale(v34.X, v34.Y)
					local v35 = nil
					for v36, v37 in pairs(v_u_12) do
						local v38 = p26 - v37.AbsolutePosition
						if v38.X < 0 or (v38.Y < 0 or (v38.X > v37.AbsoluteSize.X or v38.Y > v37.AbsoluteSize.Y)) then
							continue
						end
						v35 = v36
					end
					if v_u_28.target ~= v35 then
						if v_u_28.outline then
							v_u_28.outline:Destroy()
							v_u_28.outline = nil
						end
						v_u_28.target = v35
						if v35 then
							local v39 = v_u_2.Frame(v_u_12[v35], "DropHere", 0, 0, 0, 0, v_u_2.C.green)
							v39.Size = UDim2.fromScale(1, 1)
							v39.BackgroundTransparency = 0.72
							v39.BorderSizePixel = 3
							v39.BorderColor3 = v_u_2.C.green
							v39.ZIndex = 250
							v_u_28.outline = v39
						end
						p_u_9.Text = v_u_17(v_u_28.key, v35)
					end
					return
				end
			end
			v_u_25()
		end
	end
	function v21.tap(p41) -- name: tap
		-- upvalues: (ref) v_u_19, (ref) v_u_18
		local v42 = p41 and (v_u_19 ~= p41 and v_u_18)
		if v42 then
			v42 = v_u_18.ghost
		end
		return not v42
	end
	function v21.bind(p_u_43, p_u_44, p_u_45, p_u_46, p47) -- name: bind
		-- upvalues: (copy) v_u_12, (ref) v_u_18, (copy) p_u_7, (copy) p_u_8, (copy) p_u_11, (ref) v_u_19, (copy) v_u_25, (copy) v_u_40
		if p_u_46 then
			v_u_12[p_u_46] = p47 or p_u_43.Parent.Parent.Parent.Parent
		end
		if p_u_44 then
			p_u_43.InputBegan:Connect(function(p48)
				-- upvalues: (ref) v_u_18, (ref) p_u_7, (ref) p_u_8, (ref) p_u_11, (copy) p_u_43, (copy) p_u_44, (copy) p_u_45, (copy) p_u_46, (ref) v_u_19, (ref) v_u_25, (ref) v_u_40
				local v49 = p48.UserInputType == Enum.UserInputType.Touch
				if p48.UserInputState == Enum.UserInputState.Begin then
					if not v_u_18 and (v49 or p48.UserInputType == Enum.UserInputType.MouseButton1) then
						local v50 = p_u_7.Parent
						if v50 then
							v50 = not (p_u_8.Parent and p_u_11) or (not p_u_11.active or p_u_11.active())
						end
						if v50 then
							local v_u_51 = {
								["button"] = p_u_43,
								["key"] = p_u_44,
								["touch"] = v49,
								["awake"] = p_u_45,
								["origin"] = Vector2.new(p48.Position.X, p48.Position.Y),
								["input"] = p48
							}
							if v49 then
								v49 = not p_u_46
							end
							v_u_51.scrolling = v49
							v_u_18 = v_u_51
							v_u_19 = nil
							if v_u_51.scrolling then
								local v_u_52 = p_u_8.CanvasPosition.Y
								task.delay(0.26, function()
									-- upvalues: (ref) v_u_18, (copy) v_u_51, (ref) p_u_43, (ref) p_u_8, (copy) v_u_52, (ref) p_u_7, (ref) p_u_11, (ref) v_u_25, (ref) v_u_40
									if v_u_18 == v_u_51 and p_u_43.Parent then
										local v53 = p_u_8.CanvasPosition.Y - v_u_52
										if math.abs(v53) > 4 then
											v_u_25()
											return
										else
											local v54 = p_u_7.Parent
											if v54 then
												v54 = not (p_u_8.Parent and p_u_11) or (not p_u_11.active or p_u_11.active())
											end
											if v54 then
												v_u_51.scrolling = false
												local v55 = v_u_40
												local v56 = v_u_51.input
												v55(Vector2.new(v56.Position.X, v56.Position.Y), true)
											else
												v_u_25()
											end
										end
									else
										return
									end
								end)
							end
							return
						end
					end
				end
			end)
			p_u_43.Destroying:Connect(function()
				-- upvalues: (ref) v_u_18, (copy) p_u_43, (ref) v_u_25
				if v_u_18 and v_u_18.button == p_u_43 then
					v_u_25()
				end
			end)
		end
	end
	local v57 = v_u_1.InputChanged
	local function v59(p58)
		-- upvalues: (ref) v_u_18, (copy) v_u_40, (ref) v_u_6
		if v_u_18 and (v_u_18.touch and v_u_18.input == p58 or not v_u_18.touch and p58.UserInputType == Enum.UserInputType.MouseMovement) then
			v_u_40(v_u_6(p58))
		end
	end
	table.insert(v_u_13, v57:Connect(v59))
	local v60 = v_u_1.InputEnded
	local function v63(p61)
		-- upvalues: (ref) v_u_18, (copy) v_u_25, (copy) v_u_40
		if v_u_18 and (v_u_18.input == p61 or not v_u_18.touch and p61.UserInputType == Enum.UserInputType.MouseButton1) then
			if p61.UserInputState == Enum.UserInputState.Cancel then
				v_u_25()
			else
				local v62 = Vector2.new(p61.Position.X, p61.Position.Y)
				if v_u_18.ghost then
					v_u_40(v62)
				end
				v_u_25(v62)
			end
		else
			return
		end
	end
	table.insert(v_u_13, v60:Connect(v63))
	local v64 = v_u_1.WindowFocusReleased
	table.insert(v_u_13, v64:Connect(function()
		-- upvalues: (copy) v_u_25
		v_u_25()
	end))
	local v65 = v_u_1.InputBegan
	table.insert(v_u_13, v65:Connect(function(p66)
		-- upvalues: (copy) v_u_25
		if p66.KeyCode == Enum.KeyCode.Escape then
			v_u_25()
		end
	end))
	if p_u_11 and p_u_11.overlay then
		local v67 = p_u_11.overlay:GetPropertyChangedSignal("Visible")
		local function v68()
			-- upvalues: (ref) v_u_18, (copy) p_u_11, (copy) v_u_25
			if v_u_18 and not p_u_11.overlay.Visible then
				v_u_25()
			end
		end
		table.insert(v_u_13, v67:Connect(v68))
	end
	p_u_8.Destroying:Connect(function()
		-- upvalues: (copy) v_u_25, (copy) v_u_13
		v_u_25()
		for _, v69 in ipairs(v_u_13) do
			v69:Disconnect()
		end
	end)
	return v21
end
return v4
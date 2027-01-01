-- Path : ReplicatedStorage.ManhwaPixel.AwakenReveal
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.AwakeFinisherArt)
local v_u_5 = game:GetService("TweenService")
local v_u_6 = v_u_2.C
return {
	["Show"] = function(p_u_7, p_u_8, p_u_9) -- name: Show
		-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4, (copy) v_u_2
		if v_u_1.IsHeroEnabled(p_u_8) then
			local v_u_10 = v_u_1.Kit(p_u_8, false)
			local v_u_11 = v_u_1.Kit(p_u_8, true)
			local v_u_12, v13, v_u_14 = v_u_3.Reveal(p_u_7, "awaken_reveal", "AwakeningStage")
			local v_u_15 = p_u_7.p.settings or {}
			local v_u_16 = v_u_15.fx ~= false
			local v_u_17 = Color3.fromHex(v_u_11.color or (v_u_10.color or v_u_1.Rarity[v_u_10.r].color))
			local v_u_18 = v_u_17:Lerp(v_u_6.silver, 0.33)
			local v19 = Enum.TextXAlignment.Center
			local v_u_20 = v_u_3.Text(v_u_12, "AwakeningForm", string.upper(v_u_10.name) .. "  /  AWAKENING", 56, 37, 968, 67, 37, v_u_6.silver, v19)
			local v21 = v_u_3.Frame(v_u_12, "AwakeningPortraits", 540, 338, 480, 440)
			v21.AnchorPoint = Vector2.new(0.5, 0.5)
			local v_u_22 = Instance.new("UIScale")
			v_u_22.Parent = v21
			v_u_22.Scale = 0.91
			v_u_5:Create(v_u_22, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
				["Scale"] = 1
			}):Play()
			local v_u_23 = v_u_3.Frame(v21, "PowerLayer", 0, 0, 480, 440)
			local v_u_24 = Instance.new("ImageLabel")
			v_u_24.Name = "AwakeningSignature"
			v_u_24.BackgroundTransparency = 1
			v_u_24.AnchorPoint = Vector2.new(0.5, 0.5)
			v_u_24.Position = UDim2.fromOffset(240, 218)
			v_u_24.Size = UDim2.fromOffset(570, 530)
			v_u_24.ResampleMode = Enum.ResamplerMode.Pixelated
			v_u_24.ImageTransparency = 0.99
			v_u_24.Parent = v_u_23
			v_u_4.Frame(v_u_24, p_u_8, 0, false, false)
			local v_u_25 = v_u_2.AnimatedPortrait(v21, p_u_8, 46, 22, 388, false)
			v_u_25.Name = "AwakeningBaseArt"
			v_u_25.ZIndex = v21.ZIndex + 3
			local v_u_26 = v_u_2.AnimatedPortrait(v21, p_u_8, 26, -10, 428, true, true)
			v_u_26.Name = "AwakeningNewArt"
			v_u_26.ZIndex = v21.ZIndex + 4
			v_u_26.ImageTransparency = 0.99
			local v_u_27 = v_u_25:FindFirstChild("UD1Preview")
			if v_u_27 and v_u_27:IsA("ImageLabel") then
				v_u_27.ZIndex = v_u_25.ZIndex + 1
			else
				v_u_27 = v_u_25
			end
			local v_u_28 = v_u_26:FindFirstChild("UD1Preview")
			if v_u_28 and v_u_28:IsA("ImageLabel") then
				v_u_28.ZIndex = v_u_26.ZIndex + 1
			else
				v_u_28 = v_u_26
			end
			local v_u_29 = v_u_3.Text(v_u_12, "AwakeningHunter", "", 54, 561, 972, 52, 36, v_u_18, v19)
			local v_u_30 = v_u_3.Text(v_u_12, "AwakeningSkill", "", 40, 619, 1000, 35, 24, v_u_6.gold, v19)
			local v_u_31 = v_u_3.Text(v_u_12, "AwakeningCap", "", 120, 664, 840, 30, 19, v_u_6.silver, v19)
			v_u_12:SetAttribute("Hunter", p_u_8)
			v_u_12:SetAttribute("Phase", "base")
			v_u_12:SetAttribute("PreviewOnly", p_u_9 == true)
			v13.Name = "AwakeningContinue"
			v_u_3.OnRevealTap(v13, function()
				-- upvalues: (copy) v_u_12, (copy) v_u_14, (copy) p_u_7, (copy) p_u_8
				if v_u_12:GetAttribute("Phase") == "awakened" and v_u_14() then
					p_u_7:Hero(p_u_8, true)
				end
			end)
			task.spawn(function()
				-- upvalues: (copy) v_u_27, (copy) v_u_28, (copy) v_u_24
				local function v33()
					-- upvalues: (ref) v_u_27, (ref) v_u_28, (ref) v_u_24
					local v32 = { v_u_27, v_u_28, v_u_24 }
					game:GetService("ContentProvider"):PreloadAsync(v32)
				end
				pcall(v33)
			end)
			task.spawn(function()
				-- upvalues: (copy) v_u_16, (ref) v_u_2, (copy) v_u_23, (ref) v_u_6, (copy) v_u_17, (ref) v_u_5, (copy) v_u_14, (copy) v_u_28, (copy) v_u_12, (copy) v_u_22, (copy) v_u_25, (copy) v_u_18, (copy) v_u_15, (copy) p_u_7, (copy) p_u_8, (ref) v_u_3, (copy) v_u_26, (ref) v_u_4, (copy) v_u_24, (copy) v_u_20, (copy) p_u_9, (copy) v_u_29, (copy) v_u_11, (copy) v_u_10, (copy) v_u_30, (copy) v_u_31
				if v_u_16 then
					for v34 = 1, 20 do
						local v35 = v34 * 2.1
						local v36 = math.cos(v35) * (v34 % 7 * 13 + 224)
						local v37 = v34 % 4 * 2 + 4
						v_u_5:Create(v_u_2.Frame(v_u_23, "RisingPixel", v36 + 240, v34 % 4 * 24 + 418, v37, v37, v34 % 3 == 0 and v_u_6.silver or v_u_17), TweenInfo.new(v34 % 4 * 0.27 + 1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
							["Position"] = nil,
							["BackgroundTransparency"] = 1,
							["Position"] = UDim2.fromOffset(v36 * 0.73 + 240, v34 % 6 * 30 + 20)
						}):Play()
					end
				end
				local v38 = os.clock()
				task.wait(0.04)
				if v_u_14() then
					if os.clock() - v38 <= 0.64 or not v_u_28.IsLoaded and os.clock() - v38 <= 2.7 then
						continue
					end
					v_u_12:SetAttribute("Phase", "gather")
					if v_u_16 then
						v_u_5:Create(v_u_22, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
							["Scale"] = 0.86
						}):Play()
						local v39 = {
							["ImageColor3"] = v_u_18
						}
						v_u_5:Create(v_u_25, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v39):Play()
					end
					task.wait(0.34)
					if v_u_14() then
						v_u_12:SetAttribute("Phase", "transform")
						if v_u_15.sfx ~= false and p_u_7.audio then
							p_u_7.audio:Play(p_u_8 == "sage" and "awake_mori" or (p_u_8 == "shadow" and "awake_shadow" or "awaken"), true)
							if p_u_7.music then
								p_u_7.music:Duck(0.78)
							end
						end
						if v_u_16 then
							v_u_3.RevealBurst(v_u_23, 240, 215, v_u_17, false)
							v_u_5:Create(v_u_22, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
								["Scale"] = 1.055
							}):Play()
						end
						v_u_5:Create(v_u_25, TweenInfo.new(0.11, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
							["ImageTransparency"] = 1
						}):Play()
						v_u_26:SetAttribute("ShowcaseStarted", true)
						v_u_5:Create(v_u_26, TweenInfo.new(0.13, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
							["ImageTransparency"] = 0
						}):Play()
						for v40 = 0, 3 do
							if not v_u_14() then
								return
							end
							if v_u_16 then
								if v40 == 2 then
									v_u_5:Create(v_u_22, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
										["Scale"] = 1
									}):Play()
								end
								v_u_4.Frame(v_u_24, p_u_8, v40, false, false)
								v_u_24.ImageTransparency = ({
									0.16,
									0.09,
									0.12,
									0.31
								})[v40 + 1]
							end
							task.wait(0.17)
						end
						if v_u_14() then
							v_u_5:Create(v_u_24, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
								["ImageTransparency"] = 1
							}):Play()
							v_u_12:SetAttribute("Phase", "awakened")
							v_u_20.Text = p_u_9 and "AWAKENED FORM" or "AWAKENED"
							v_u_20.TextColor3 = v_u_6.gold
							v_u_29.Text = string.upper(v_u_11.awakenName or v_u_10.name)
							v_u_30.Text = v_u_11.special or ""
							v_u_31.Text = "LEVEL CAP 80    /    BASE HP +20%    /    BASE ATK +20%"
							if v_u_16 then
								v_u_3.EnterArt(v_u_29, 0, 18)
								v_u_3.EnterArt(v_u_30, 0, 12)
							end
							task.wait(1.72)
							if v_u_14() then
								p_u_7:Hero(p_u_8, true)
							end
						end
					else
						return
					end
				else
					return
				end
			end)
		end
	end
}
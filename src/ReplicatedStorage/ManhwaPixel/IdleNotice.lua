-- Path : ReplicatedStorage.ManhwaPixel.IdleNotice
local v45 = {
	["Start"] = function(p1) -- name: Start
		local v2 = p1.raid
		if v2 then
			v2 = p1.raid.party
		end
		if v2 then
			local v3
			if v2.phase == "lobby" and v2.retryId == nil then
				v3 = true
			elseif v2.phase == "result" then
				v3 = v2.auto ~= true
			else
				v3 = false
			end
			if not v3 then
				return 780
			end
		end
		return 960
	end,
	["Eligible"] = function(p4, p5, p6) -- name: Eligible
		local v7 = p4.p
		if v7 then
			v7 = p4.p.settings
		end
		if p5 and not p4.previewState then
			if (p4.modalPage == "gift" or p4.modalPage == "robux_shop") and (p6 or 0) < 900 then
				return false
			elseif v7 and (v7.afkResume and v7.afkRejoin) then
				local v8 = p4.raid
				if v8 then
					v8 = p4.raid.party
				end
				if v8 then
					local v9
					if v8.phase == "lobby" and v8.retryId == nil then
						v9 = true
					elseif v8.phase == "result" then
						v9 = v8.auto ~= true
					else
						v9 = false
					end
					if v9 then
						return not p4.riftBattle or p4.riftBattle.done == true
					end
				end
				if v8 and (v8.mode == "dungeon" and (v8.diff == 3 or v8.diff == 4)) then
					local v10
					if v8.auto == true then
						v10 = v8.phase == "battle" and true or v8.retryId ~= nil
					else
						v10 = false
					end
					return v10
				else
					local v11 = p4.riftBattle
					if v11 and (v11.done and (not v11.winter or p4.trainAuto ~= true)) then
						if v11.winter or (v11.level == nil or p4.trialRepeatLevel ~= v11.level) then
							v11 = nil
						end
					end
					if v11 then
						if v11.paused or (v11.eclipse or v11.partySize) then
							return false
						elseif v11.winter then
							local v12
							if v11.wTeam == 1 then
								v12 = p4.trainAuto == true
							else
								v12 = false
							end
							return v12
						else
							local v13
							if v11.level == 1 or v11.level == 2 then
								v13 = p4.trialRepeatLevel == v11.level
							else
								v13 = false
							end
							return v13
						end
					else
						local v14 = p4.b
						if not v14 or v14.paused then
							return false
						end
						if v14.done and (not v14.raidShared and v14.mode ~= "duel") then
							return true
						end
						if v14.raidShared then
							local v15
							if v8 == nil or (v8.mode ~= v14.mode or v8.auto ~= true) then
								v15 = false
							else
								v15 = v14.mode == "raid" and true or v14.mode == "dungeon"
							end
							return v15
						end
						if v14.mode == "infinite" then
							return true
						end
						if v14.mode == "arena" or v14.mode == "dungeon" then
							return v7.auto == true
						end
						if v14.mode == "story" then
							return require(script.Parent.GameData).StoryAutoMode(v7) ~= "off"
						end
						local v16
						if v14.mode == "raid" then
							v16 = v7.raidAuto == true
						else
							v16 = false
						end
						return v16
					end
				end
			else
				return false
			end
		else
			return false
		end
	end,
	["Return"] = function(p_u_17, p_u_18, p19) -- name: Return
		if p_u_17.riftBattle or not p_u_17.p then
			return
		else
			local v_u_20 = require(script.Parent.UD1TrialMenu)
			local function v22(p21) -- name: fail
				-- upvalues: (copy) p_u_17
				p_u_17:Toast(p21, true)
			end
			if p_u_18 then
				p_u_17:Request("Sync", {
					["afkReturn"] = p_u_18
				}, function(p23)
					-- upvalues: (copy) p_u_18, (copy) p_u_17, (copy) v_u_20
					if p23 and (p23.id == p_u_18 and not p_u_17.riftBattle) then
						v_u_20.Fight(p_u_17, p23)
					end
				end, v22)
			elseif type(p19) == "table" then
				local v24 = p19.afkAttempt
				if type(v24) == "string" then
					local v25 = p19.afkSolo
					if type(v25) == "table" then
						if p_u_17.p.settings.afkResume and p_u_17.p.settings.afkRejoin then
							local v_u_26 = p19.afkSolo
							local v_u_27 = {}
							p_u_17.riftAgain = v_u_27
							local function v_u_34(p_u_28, p_u_29, p_u_30, p_u_31) -- name: attempt
								-- upvalues: (copy) p_u_17, (copy) v_u_27, (copy) v_u_34
								if p_u_17.riftAgain == v_u_27 then
									if p_u_17.riftBattle or not p_u_17.gui.Parent then
										if p_u_17.riftAgain == v_u_27 then
											p_u_17.riftAgain = nil
										end
										return
									else
										if p_u_17.overlay and p_u_17.overlay == p_u_17.resultOverlay then
											p_u_17:Close(true)
										end
										if p_u_17.overlay then
											if p_u_17.riftAgain == v_u_27 then
												p_u_17.riftAgain = nil
											end
										else
											p_u_17:Request(p_u_29, p_u_30, function(p32)
												-- upvalues: (ref) p_u_17, (ref) v_u_27, (copy) p_u_31
												if p_u_17.riftAgain == v_u_27 then
													if p_u_17.riftAgain == v_u_27 then
														p_u_17.riftAgain = nil
													end
													p_u_31(p32)
												end
											end, function(p33)
												-- upvalues: (copy) p_u_28, (ref) p_u_17, (ref) v_u_27, (ref) v_u_34, (copy) p_u_29, (copy) p_u_30, (copy) p_u_31
												if p_u_28 >= 12 then
													if p_u_17.riftAgain == v_u_27 then
														p_u_17.riftAgain = nil
													end
													p_u_17:Toast(p33, true)
												else
													task.delay(2.5, v_u_34, p_u_28 + 1, p_u_29, p_u_30, p_u_31)
												end
											end)
										end
									end
								else
									return
								end
							end
							if v_u_26.level == 1 or v_u_26.level == 2 then
								local v_u_35 = {
									["level"] = nil,
									["order"] = 1,
									["challenge"] = nil,
									["reserve"] = nil,
									["level"] = v_u_26.level,
									["challenge"] = v_u_26.challenge == true,
									["reserve"] = v_u_26.reserve == true
								}
								v_u_34(1, "RiftStart", v_u_35, function(p36)
									-- upvalues: (copy) p_u_17, (copy) v_u_35, (copy) v_u_20
									p_u_17.trialRepeatLevel = v_u_35.level
									v_u_20.Fight(p_u_17, p36, v_u_35)
								end)
							else
								local v37 = v_u_26.winter
								if type(v37) == "number" then
									local v38 = require(script.Parent.WinterState)
									if v38.levels[v_u_26.winter] and v38.day(require(script.Parent.GameData).SummonNow()) then
										v_u_34(1, "WinterRoom", {
											["op"] = "solo",
											["tier"] = nil,
											["tier"] = v_u_26.winter
										}, function(p39)
											-- upvalues: (copy) p_u_17, (copy) v_u_26, (copy) v_u_20
											if p39 and p39.packet then
												p_u_17.winterTier = v_u_26.winter
												p_u_17.trainAuto = true
												v_u_20.Fight(p_u_17, p39.packet)
											end
										end)
										return
									end
									if p_u_17.riftAgain == v_u_27 then
										p_u_17.riftAgain = nil
										return
									end
								elseif p_u_17.riftAgain == v_u_27 then
									p_u_17.riftAgain = nil
								end
							end
						else
							return
						end
					end
				end
			end
		end
	end,
	["SummonPlan"] = function(p40) -- name: SummonPlan
		local v41 = p40.summonRepeat
		local v42 = p40.p
		if v41 and (v41.units and (v42 and (v42.settings and v42.settings.stopAutoDivine ~= false))) then
			for _, v43 in ipairs(v41.units) do
				if v43.r ~= 6 then
					continue
				end
				return
			end
		end
		if v41 and (p40.summonAuto and (v42 and not (v41.odds or (v41.confirmRoll or v41.options and v41.options.Parent)))) then
			local v44 = require(script.Parent.AwayResume)
			if require(script.Parent.GameData).HideAutoResults(v42) and v44.MayResumeSummon(v42.settings) then
				return v44.ValidSummonPlan(v41)
			end
		end
	end
}
local v_u_46 = {
	["summon"] = true,
	["summon_odds"] = true,
	["summon_reveal"] = true
}
function v45.ReturnSummon(p47, p48) -- name: ReturnSummon
	-- upvalues: (copy) v_u_46
	if type(p48) == "string" then
		local v49 = p48:sub(-6) == "/lucky"
		if v49 then
			p48 = p48:sub(1, -7)
		end
		local v50, v51, v52, v53 = p48:match("^(limited)/(%d+)/(%d+)/(%d+)$")
		if not v50 then
			v50, v51, v52 = p48:match("^(standard)/(%d+)/(%d+)$")
		end
		if v50 then
			if v50 == "limited" and not require(script.Parent.ReleaseClock).waitForStart() then
				return
			else
				local v54 = require(script.Parent.AwayResume)
				local v55 = v54.ValidSummonPlan({
					["banner"] = v50,
					["tier"] = tonumber(v51),
					["count"] = tonumber(v52),
					["endsAt"] = tonumber(v53)
				})
				if v55 then
					local v56 = require(script.Parent.GameData)
					local v57 = os.clock() + 120
					task.wait(3)
					while p47.gui.Parent and os.clock() < v57 do
						if p47.summonRepeat then
							return
						end
						if p47.p and not (v49 and require(script.Parent.LuckySummon).checking(p47.p, v56.SummonNow())) and (not p47.busy and (not p47.summonBusy and (not p47.riftAgain and (not v_u_46[p47.modalPage or ""] and v56.HideAutoResults(p47.p))))) then
							if v54.MayResumeSummon(p47.p.settings) and v54.ValidSummonPlan(v55) then
								if v49 and not require(script.Parent.LuckySummon).active(p47.p, v56.SummonNow()) then
									return
								elseif v55.endsAt then
									p47:ResumeAutoRoll(v55.banner, v55.tier, v55.count, v55.endsAt)
								else
									p47:ResumeAutoRoll(v55.banner, v55.tier, v55.count)
								end
							else
								return
							end
						end
						task.wait(0.5)
					end
				end
			end
		else
			return
		end
	else
		return
	end
end
function v45.Mount(p58, p_u_59, p60, p_u_61, p_u_62) -- name: Mount
	local v_u_63 = Instance.new("TextButton")
	v_u_63.Name = "IdleNotice"
	v_u_63.Visible = false
	v_u_63.AnchorPoint = Vector2.new(0.5, 0)
	v_u_63.Position = UDim2.fromScale(0.5, 0.24)
	v_u_63.Size = UDim2.fromScale(0.85, 0.16)
	v_u_63.ZIndex = 10000
	v_u_63.BackgroundColor3 = Color3.fromHex("162038")
	v_u_63.BorderColor3 = Color3.fromHex("ffbc45")
	v_u_63.BorderSizePixel = 2
	v_u_63.TextColor3 = Color3.fromHex("ffde84")
	v_u_63.TextScaled = true
	v_u_63.TextWrapped = true
	v_u_63.Text = ""
	local v64 = Instance.new("UISizeConstraint")
	v64.MaxSize = Vector2.new(720, 72)
	v64.MinSize = Vector2.new(0, 48)
	v64.Parent = v_u_63
	local v65 = Instance.new("UITextSizeConstraint")
	v65.MaxTextSize = 19
	v65.Parent = v_u_63
	v_u_63.Parent = p58
	local v_u_66 = 0
	local v_u_67 = os.clock()
	local v_u_68 = (-1 / 0)
	local v_u_69 = nil
	local v_u_70 = nil
	local v_u_71 = nil
	local function v72() -- name: hide
		-- upvalues: (ref) v_u_67, (ref) v_u_66, (copy) p_u_61, (ref) v_u_68, (ref) v_u_69, (ref) v_u_70, (ref) v_u_71, (copy) v_u_63
		v_u_67 = os.clock()
		if v_u_66 > 0 then
			p_u_61(false)
		end
		v_u_66 = 0
		v_u_68 = (-1 / 0)
		v_u_69 = nil
		v_u_70 = nil
		v_u_71 = nil
		v_u_63.Visible = false
	end
	local function v_u_79(p73) -- name: update
		-- upvalues: (copy) p_u_62, (ref) v_u_68, (ref) v_u_70, (ref) v_u_69, (ref) v_u_66, (copy) p_u_61, (copy) v_u_63, (copy) p_u_59
		if p73 < 600 then
			return
		else
			local v74, v75
			if p_u_62 then
				v74, v75 = p_u_62(p73)
			else
				v74 = false
				v75 = 960
			end
			local v76 = v74 == true
			local v77 = v75 or 960
			local v78 = v77 <= p73 and 3 or (v77 - 120 <= p73 and 2 or 1)
			if p73 - v_u_68 < 25 and (v76 == v_u_70 and v_u_69 == v78) then
				return
			else
				v_u_66 = p73
				v_u_70 = v76
				v_u_68 = p73
				v_u_69 = v78
				p_u_61(true, v76, p73)
				if v78 == 1 then
					return
				else
					v_u_63.Visible = true
					if v76 then
						if v78 == 2 then
							v_u_63.Text = "AFK REJOIN AT " .. v77 / 60 .. " MINUTES\nTap to stay here instead."
						else
							if p_u_59:GetAttribute("AfkRetryPending") == false and (p_u_59:GetAttribute("AfkRejoinFailed") or 0) > 0 then
								v_u_63.Text = "AFK REJOIN UNAVAILABLE / TAP TO STAY CONNECTED"
							else
								v_u_63.Text = "AFK REJOIN / CHECKING SAVE"
							end
							p_u_61("rejoin")
						end
					else
						v_u_63.Text = "AFK REJOIN OFF OR UNAVAILABLE\nTap to stay. Check More > Settings > AFK Auto Rejoin."
						return
					end
				end
			end
		end
	end
	local v_u_84 = p_u_59.Idled:Connect(function(p80)
		-- upvalues: (ref) v_u_71, (ref) v_u_67, (ref) v_u_66, (copy) p_u_61, (ref) v_u_68, (ref) v_u_69, (ref) v_u_70, (copy) v_u_63, (copy) v_u_79
		if v_u_71 and p80 + 5 < v_u_71 then
			v_u_67 = os.clock()
			if v_u_66 > 0 then
				p_u_61(false)
			end
			v_u_66 = 0
			v_u_68 = (-1 / 0)
			v_u_69 = nil
			v_u_70 = nil
			v_u_71 = nil
			v_u_63.Visible = false
		end
		v_u_71 = p80
		local v81 = os.clock()
		local v82 = v_u_67
		local v83 = v81 - p80
		v_u_67 = math.min(v82, v83)
		v_u_79(v81 - v_u_67)
	end)
	local v_u_86 = p60.InputBegan:Connect(function(p85)
		-- upvalues: (ref) v_u_67, (ref) v_u_66, (copy) p_u_61, (ref) v_u_68, (ref) v_u_69, (ref) v_u_70, (ref) v_u_71, (copy) v_u_63
		if not p85 or p85.UserInputType ~= Enum.UserInputType.Focus then
			v_u_67 = os.clock()
			if v_u_66 > 0 then
				p_u_61(false)
			end
			v_u_66 = 0
			v_u_68 = (-1 / 0)
			v_u_69 = nil
			v_u_70 = nil
			v_u_71 = nil
			v_u_63.Visible = false
		end
	end)
	local v_u_89 = p60.InputChanged:Connect(function(p87)
		-- upvalues: (ref) v_u_67, (ref) v_u_66, (copy) p_u_61, (ref) v_u_68, (ref) v_u_69, (ref) v_u_70, (ref) v_u_71, (copy) v_u_63
		local v88 = p87.UserInputType
		if v88 == Enum.UserInputType.MouseWheel or (v88 == Enum.UserInputType.Touch or v88 == Enum.UserInputType.MouseMovement and (not p87.Delta or p87.Delta.Magnitude > 0)) or v88 == Enum.UserInputType.Gamepad1 and p87.Position.Magnitude > 0.25 then
			v_u_67 = os.clock()
			if v_u_66 > 0 then
				p_u_61(false)
			end
			v_u_66 = 0
			v_u_68 = (-1 / 0)
			v_u_69 = nil
			v_u_70 = nil
			v_u_71 = nil
			v_u_63.Visible = false
		end
	end)
	local v_u_90 = task.spawn(function()
		-- upvalues: (copy) v_u_63, (copy) v_u_79, (ref) v_u_67
		while v_u_63.Parent do
			task.wait(2)
			if not v_u_63.Parent then
				continue
			end
			v_u_79(os.clock() - v_u_67)
		end
	end)
	v_u_63.Activated:Connect(v72)
	v_u_63.Destroying:Connect(function()
		-- upvalues: (copy) v_u_84, (copy) v_u_86, (copy) v_u_89, (copy) v_u_90
		v_u_84:Disconnect()
		v_u_86:Disconnect()
		v_u_89:Disconnect()
		if coroutine.status(v_u_90) ~= "dead" then
			task.cancel(v_u_90)
		end
	end)
	return v_u_63
end
return v45
-- Path : ReplicatedStorage.ManhwaPixel.TutorialView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.Widgets).C
local v4 = {}
local function v_u_9(p5) -- name: leadKey
	-- upvalues: (copy) v_u_1
	local v6 = p5.p
	local v7 = v6.teams[v6.teamSlot] or {}
	if v7[1] then
		return v7[1]
	end
	for _, v8 in ipairs(v_u_1.HeroOrder) do
		if not v6.heroes[v8] then
			continue
		end
		return v8
	end
end
function v4.Attach(p10) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_9, (copy) v_u_2, (copy) v_u_3
	function p10.OpenHunterGuide(p_u_11) -- name: OpenHunterGuide
		-- upvalues: (ref) v_u_1
		if v_u_1.Tutorial.Active(p_u_11.p) then
			p_u_11:Close(true)
			p_u_11:UpdateHunterGuide()
		else
			p_u_11:Request("TutorialReplay", {}, function()
				-- upvalues: (copy) p_u_11
				p_u_11:Close(true)
				p_u_11:UpdateHunterGuide()
			end)
		end
	end
	function p10.GuideAction(p12) -- name: GuideAction
		-- upvalues: (ref) v_u_1, (ref) v_u_9
		local v13 = v_u_1.Tutorial.Active(p12.p)
		local v14
		if v13 then
			v14 = v_u_9(p12)
		else
			v14 = v13
		end
		if v14 then
			if v13 == "inspect" then
				p12:Hero(v14, false)
				return
			elseif v13 == "team" then
				p12:TeamSelect(v14, p12.p.teamSlot)
				return
			elseif v13 == "drill" then
				if p12.b and (p12.b.tutorialDrill and not p12.b.done) then
					for _, v15 in ipairs(p12.b.units) do
						if v15.id ~= "H1" or v15.energy < 100 then
							continue
						end
						p12:TapCard(1)
						return
					end
				else
					p12:StartBattle({
						["mode"] = "dummy",
						["duration"] = 60,
						["tutorial"] = true
					})
				end
			else
				if v13 == "story" then
					p12:Story(1, 1, 1)
				end
				return
			end
		else
			return
		end
	end
	function p10.UpdateHunterGuide(p_u_16) -- name: UpdateHunterGuide
		-- upvalues: (ref) v_u_1, (ref) v_u_2, (ref) v_u_3
		if p_u_16.gui then
			local v17 = v_u_1.Tutorial.Active(p_u_16.p)
			local v18 = p_u_16.guideCard
			if v17 and not p_u_16.overlay then
				local v19 = p_u_16.gui.AbsoluteSize
				if v19.X >= 1 and v19.Y >= 1 then
					local v20 = v19.X - 24
					local v21 = math.max(220, v20)
					local v22 = math.min(540, v21)
					if not v18 or v18.width ~= v22 then
						if v18 then
							v18.root:Destroy()
						end
						local v23 = Instance.new("Frame")
						v23.Name = "HunterGuide"
						v23.BackgroundTransparency = 1
						v23.BorderSizePixel = 0
						v23.Size = UDim2.fromOffset(v22, 112)
						v23.AnchorPoint = Vector2.new(0.5, 0)
						v23.ZIndex = 75
						v23.Parent = p_u_16.gui
						local v24 = v_u_2.Panel(v23, "GuidePanel", 0, 0, v22, 112, v_u_3.gold)
						local v25 = v_u_2.Text(v24, "GuideTitle", "", 12, 4, v22 - 24, 23, 18, v_u_3.gold)
						local v26 = v_u_2.Text(v24, "GuideInstruction", "", 12, 28, v22 - 24, 30, 16, v_u_3.silver)
						local v27 = v_u_2.Button(v24, "GuideAction", "", 10, 58, v22 - 112, 46, function()
							-- upvalues: (copy) p_u_16
							p_u_16:GuideAction()
						end, v_u_3.blue, 16)
						v27.BackgroundTransparency = 0
						v_u_2.Button(v24, "GuideSkip", "SKIP", v22 - 96, 58, 86, 46, function()
							-- upvalues: (copy) p_u_16
							p_u_16:Request("TutorialSkip")
						end, v_u_3.line, 15)
						v18 = {
							["root"] = v23,
							["title"] = v25,
							["body"] = v26,
							["action"] = v27,
							["width"] = v22
						}
						p_u_16.guideCard = v18
					end
					local v28 = p_u_16.b and p_u_16.b.tutorialDrill
					if v28 then
						v28 = not p_u_16.b.done
					end
					local v29 = v18.title
					local v30 = v18.body
					local v31 = v18.action
					local v32 = #p_u_16.p.teams[p_u_16.p.teamSlot]
					local v33, v34, v35
					if v17 == "inspect" then
						v33 = "1/4   MEET YOUR HUNTER"
						v34 = "Open a hunter to read their attack, passive and special."
						v35 = "INSPECT HUNTER"
					elseif v17 == "team" then
						v34 = v32 < 2 and "Choose a team slot and confirm your hunter." or "Pick another slot. The two hunters will swap places."
						v33 = "2/4   SET YOUR FORMATION"
						v35 = "CHOOSE SLOT"
					elseif v17 == "drill" and v28 then
						v33 = "3/4   YOUR SPECIAL IS READY"
						v34 = "The blue bar is full. Tap the first hunter card to cast."
						v35 = "CAST SPECIAL"
					elseif v17 == "drill" then
						v33 = "3/4   PRACTICE A SPECIAL"
						v34 = "Enter training with a full energy bar and manual controls."
						v35 = "ENTER TRAINING"
					else
						v33 = "4/4   ENTER STORY"
						v34 = "Select Chapter 1, Stage 1 on Normal and press FIGHT."
						v35 = "OPEN STORY"
					end
					v29.Text = v33
					v30.Text = v34
					v31.Text = v35
					v18.root:SetAttribute("GuideStep", v17)
					local v36 = v18.root
					local v37 = UDim2.new
					local v38 = v19.Y * 0.21
					local v39 = math.floor(v38)
					local v40 = math.max(70, v39)
					local v41 = v19.Y - 130
					v36.Position = v37(0.5, 0, 0, (math.min(v40, v41)))
					v18.root.Visible = true
				end
			else
				if v18 then
					v18.root.Visible = false
				end
				return
			end
		else
			return
		end
	end
	local v_u_42 = p10.HUD
	function p10.HUD(p43) -- name: HUD
		-- upvalues: (copy) v_u_42
		v_u_42(p43)
		p43:UpdateHunterGuide()
	end
	local v_u_44 = p10.Render
	function p10.Render(p45, p46) -- name: Render
		-- upvalues: (copy) v_u_44
		v_u_44(p45, p46)
		if p45.guideCard and p45.overlay then
			p45.guideCard.root.Visible = false
		end
	end
	local v_u_47 = p10.Hero
	function p10.Hero(p48, p49, ...) -- name: Hero
		-- upvalues: (copy) v_u_47, (ref) v_u_1
		v_u_47(p48, p49, ...)
		if p48.overlay and (v_u_1.Tutorial.Active(p48.p) == "inspect" and p48.p.heroes[p49]) then
			p48:Request("TutorialInspect", {
				["key"] = p49
			})
		end
	end
	local v_u_50 = p10.Request
	function p10.Request(p_u_51, p52, p53, p_u_54, p55) -- name: Request
		-- upvalues: (ref) v_u_1, (copy) v_u_50
		if p52 == "Team" and v_u_1.Tutorial.Active(p_u_51.p) == "team" then
			return v_u_50(p_u_51, p52, p53, function(p56)
				-- upvalues: (ref) v_u_1, (copy) p_u_51, (copy) p_u_54
				if v_u_1.Tutorial.Active(p_u_51.p) == "drill" then
					p_u_51:Close(true)
					p_u_51:UpdateHunterGuide()
				elseif p_u_54 then
					p_u_54(p56)
				end
			end, p55)
		else
			return v_u_50(p_u_51, p52, p53, p_u_54, p55)
		end
	end
end
return v4
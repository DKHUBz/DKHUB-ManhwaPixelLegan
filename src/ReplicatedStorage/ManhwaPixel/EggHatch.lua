-- Path : ReplicatedStorage.ManhwaPixel.EggHatch
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = game:GetService("TweenService")
local v_u_5 = v_u_2.C
local v6 = {}
local v_u_7 = Enum.TextXAlignment.Center
local v_u_8 = {
	["hp"] = "HP",
	["atk"] = "ATK",
	["sp"] = "SPECIAL",
	["spd"] = "SPEED",
	["en"] = "ENERGY"
}
local v_u_9 = {
	{
		{ 154, 36 },
		{ 146, 55 },
		{ 163, 66 },
		{ 151, 82 },
		{ 163, 95 },
		{ 152, 114 }
	},
	{
		{ 152, 114 },
		{ 137, 107 },
		{ 128, 125 },
		{ 102, 123 },
		{ 90, 141 },
		{ 71, 136 },
		{ 55, 150 }
	},
	{
		{ 152, 114 },
		{ 172, 123 },
		{ 183, 117 },
		{ 199, 139 },
		{ 210, 134 },
		{ 220, 148 },
		{ 244, 132 }
	},
	{
		{ 152, 114 },
		{ 146, 131 },
		{ 163, 154 },
		{ 150, 171 },
		{ 157, 194 },
		{ 135, 203 },
		{ 130, 221 },
		{ 103, 234 }
	},
	{
		{ 157, 194 },
		{ 182, 203 },
		{ 187, 216 },
		{ 211, 235 }
	}
}
local function v_u_26(p10) -- name: splitLines
	-- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5
	local v11 = {}
	for v12, v13 in ipairs(v_u_9) do
		local v14 = v_u_3.Frame(p10, "EggCrack" .. v12, 0, 0, 300, 300)
		v14.Visible = false
		v11[v12] = v14
		for v15 = 2, #v13 do
			local v16 = v13[v15 - 1]
			local v17 = v13[v15]
			local v18 = v17[1] - v16[1]
			local v19 = v17[2] - v16[2]
			local v20 = v_u_2.Frame
			local v21 = (v16[1] + v17[1]) * 0.5
			local v22 = (v16[2] + v17[2]) * 0.5
			local v23 = v18 * v18 + v19 * v19
			local v24 = v20(v14, "Fissure", v21, v22, math.sqrt(v23) + 3, 5, v_u_5.bg)
			v24.AnchorPoint = Vector2.new(0.5, 0.5)
			local v25 = math.atan2(v19, v18)
			v24.Rotation = math.deg(v25)
		end
	end
	return v11
end
function v6.Attach(p27) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_2, (copy) v_u_26, (copy) v_u_5, (copy) v_u_7, (copy) v_u_4, (copy) v_u_8
	local v_u_28 = p27.PetHatchResult
	function p27.PetHatchResult(p_u_29, p_u_30, p31) -- name: PetHatchResult
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_2, (ref) v_u_26, (ref) v_u_5, (ref) v_u_7, (copy) v_u_28, (ref) v_u_4, (ref) v_u_8
		if #p_u_30 == 0 then
			p_u_29:Pets("index")
		else
			local v_u_32 = p31 or (p_u_29.petEggKind or "egg")
			local v_u_33, v_u_34, v_u_35 = v_u_3.Reveal(p_u_29, "egg_hatch", "HatchAnimationStage")
			v_u_33:SetAttribute("HatchKind", v_u_32)
			local v_u_36 = p_u_29.p.settings or {}
			local v_u_37 = v_u_36.fx ~= false
			local v_u_38 = #p_u_30 > 1
			local v_u_39 = false
			local v_u_40 = false
			local v_u_41
			if v_u_32 == "rift" then
				v_u_41 = v_u_38
			else
				v_u_41 = false
			end
			local v_u_42 = 0
			local v_u_43 = false
			if v_u_41 then
				for _, v44 in ipairs(p_u_30) do
					local v45 = v_u_1.PetDef(v44).r
					v_u_42 = math.max(v_u_42, v45)
					if not v44.shiny then
						continue
					end
					v_u_43 = true
				end
			end
			local v_u_46 = v_u_3.Frame(v_u_33, "HatchLight", 0, 0, 1080, 720)
			local v_u_47 = v_u_2.Icon(v_u_33, v_u_32 == "beast" and v_u_1.Assets.BeastEgg or v_u_1.Assets.PetEgg, 0, 540, 333, 300)
			if v_u_32 == "winter" then
				v_u_1.Winter.paint(v_u_47, 4, 11)
			elseif v_u_32 == "rift" then
				require(script.Parent.UD1InventoryArt).apply(v_u_47, 28)
			end
			v_u_47.Name = "AnimatedEgg"
			v_u_47.AnchorPoint = Vector2.new(0.5, 0.5)
			local v_u_48 = Instance.new("UIScale")
			v_u_48.Parent = v_u_47
			local v_u_49 = v_u_26(v_u_47)
			local v_u_50 = v_u_3.Text(v_u_33, "HatchProgress", "", 100, 32, 880, 42, 24, v_u_5.gold, v_u_7)
			local v_u_51 = v_u_3.Text(v_u_33, "HatchPrompt", v_u_38 and (p_u_29.gui:GetAttribute("ThaiText") and "\224\185\129\224\184\149\224\184\176\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\148\224\184\185\224\184\156\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "TAP TO SKIP TO RESULTS" or "") or "", 120, 675, 840, 34, 20, v_u_5.silver, v_u_7)
			v_u_34.Name = v_u_38 and "HatchSkip" or "HatchDone"
			local function v_u_52() -- name: finish
				-- upvalues: (copy) v_u_35, (copy) v_u_38, (ref) v_u_40, (ref) v_u_28, (copy) p_u_29, (copy) p_u_30, (ref) v_u_32
				if v_u_35() and not (v_u_38 and v_u_40) then
					if v_u_38 then
						v_u_40 = true
						v_u_28(p_u_29, p_u_30, v_u_32)
						return
					elseif v_u_32 == "winter" or v_u_32 == "rift" then
						require(script.Parent.UD1Eggs).home(p_u_29, v_u_32)
					else
						if not p_u_30[1].soldFor then
							p_u_29.petSelected = p_u_30[1].uid
						end
						p_u_29:Pets("index", p_u_30[1].def)
					end
				else
					return
				end
			end
			v_u_3.OnRevealTap(v_u_34, function()
				-- upvalues: (copy) v_u_35, (copy) v_u_38, (ref) v_u_39, (copy) v_u_52, (ref) v_u_40
				if v_u_35() then
					if v_u_38 then
						v_u_39 = true
						v_u_52()
					elseif v_u_40 then
						v_u_52()
					end
				else
					return
				end
			end)
			local v53 = {}
			local function v_u_56(p54) -- name: waitFor
				-- upvalues: (copy) v_u_35, (ref) v_u_39
				local v55 = os.clock() + p54
				task.wait(0.016)
				if not v_u_35() or v_u_39 then
					return false
				end
				if v55 > os.clock() then
					continue
				end
				return true
			end
			for _, v57 in ipairs(p_u_30) do
				v53[v57.uid] = true
			end
			local v_u_58 = {}
			for v59, v60 in pairs(p_u_29.p.pets) do
				if v53[v59] then
					continue
				end
				v_u_58[v_u_1.PetVariant(v60) .. (v60.shiny and "_shiny" or "")] = true
			end
			task.spawn(function()
				-- upvalues: (copy) p_u_30, (copy) v_u_35, (ref) v_u_1, (copy) v_u_38, (ref) v_u_3, (copy) v_u_33, (ref) v_u_2, (copy) v_u_47, (copy) v_u_50, (copy) v_u_41, (copy) p_u_29, (copy) v_u_48, (copy) v_u_49, (ref) v_u_4, (copy) v_u_36, (copy) v_u_56, (copy) v_u_37, (copy) v_u_46, (ref) v_u_43, (ref) v_u_5, (ref) v_u_42, (copy) v_u_52, (ref) v_u_7, (ref) v_u_8, (copy) v_u_58, (ref) v_u_40, (copy) v_u_51, (copy) v_u_34, (ref) v_u_32
				for v61, v62 in ipairs(p_u_30) do
					if not v_u_35() then
						return
					end
					local v63 = v_u_1.PetDef(v62)
					local v64 = Color3.fromHex(v_u_1.Rarity[v63.r].color)
					local v65 = v_u_38 and 0.34 or 1
					local v66 = v_u_3.Frame(v_u_33, "HatchReveal", 0, 0, 1080, 720)
					local v_u_67 = v_u_2.Icon(v66, v_u_1.Assets.Pets, 11 + v63.r, 540, 268, 324)
					v_u_2.PetForms.Apply(v_u_67, v63, v62.shiny)
					v_u_67.Name = "HatchedPetReveal"
					v_u_67.AnchorPoint = Vector2.new(0.5, 0.5)
					v_u_67.ImageTransparency = 0.99
					local v68 = Instance.new("UIScale")
					v68.Scale = 0.05
					v68.Parent = v_u_67
					if v61 == 1 then
						task.spawn(function()
							-- upvalues: (ref) v_u_47, (copy) v_u_67
							local function v70()
								-- upvalues: (ref) v_u_47, (ref) v_u_67
								local v69 = { v_u_47, v_u_67 }
								game:GetService("ContentProvider"):PreloadAsync(v69)
							end
							pcall(v70)
						end)
					end
					v_u_33:SetAttribute("HatchPhase", "drop")
					v_u_33:SetAttribute("HatchIndex", v61)
					v_u_50.Text = v_u_41 and (p_u_29.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\130\224\185\136\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129 x" or "RIFT EGGS x") .. #p_u_30 or (v_u_38 and ((p_u_29.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\130\224\185\136\224\185\131\224\184\154\224\184\151\224\184\181\224\185\136 " or "EGG ") .. v61 .. " / " .. #p_u_30 or "") or "")
					v_u_47.Visible = true
					v_u_47.Rotation = 0
					v_u_48.Scale = 0.52
					for _, v71 in ipairs(v_u_49) do
						v71.Visible = false
					end
					local v72 = v_u_48
					local v73 = 0.35 * v65
					local v74 = Enum.EasingStyle.Back
					v_u_4:Create(v72, TweenInfo.new(v73, v74 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						["Scale"] = 1.07
					}):Play()
					if p_u_29.audio and v_u_36.sfx ~= false then
						p_u_29.audio:Play("poof")
					end
					if not v_u_56(0.33 * v65) then
						return
					end
					local v75 = os.clock()
					if v61 == 1 and (not v_u_47.IsLoaded and os.clock() - v75 < 1.5) then
						if v_u_56(0.05) then
							continue
						end
						return
					end
					v_u_33:SetAttribute("HatchPhase", "crack")
					for v76 = 1, 5 do
						if v76 >= 2 then
							v_u_49[v76 - 1].Visible = true
							if p_u_29.audio and v_u_36.sfx ~= false then
								p_u_29.audio:Play("tick")
							end
						end
						for v77 = 1, 2 do
							local v78 = (v77 == 1 and -1 or 1) * (v76 * 1.7 + 4)
							local v79 = v_u_47
							local v80 = (0.27 - v76 * 0.023) * v65
							local v81 = Enum.EasingStyle.Sine
							v_u_4:Create(v79, TweenInfo.new(v80, v81 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
								["Rotation"] = v78
							}):Play()
							if v_u_56((0.29 - v76 * 0.023) * v65) then
								continue
							end
							return
						end
					end
					v_u_49[5].Visible = true
					local v82 = v_u_47
					local v83 = 0.15 * v65
					v_u_4:Create(v82, TweenInfo.new(v83, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						["Rotation"] = 0
					}):Play()
					local v84 = v_u_48
					local v85 = 0.15 * v65
					v_u_4:Create(v84, TweenInfo.new(v85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						["Scale"] = 0.94
					}):Play()
					if not v_u_56(0.18 * v65) then
						return
					end
					v_u_47.Visible = false
					v_u_33:SetAttribute("HatchPhase", "reveal")
					if v_u_41 then
						if v_u_37 then
							v_u_3.RevealBurst(v_u_46, 540, 258, v_u_43 and v_u_5.gold or Color3.fromHex(v_u_1.Rarity[v_u_42].color), true)
						end
						local v86 = v_u_42 >= 3 and "pet_prestige_reveal" or "hatch"
						if p_u_29.audio and v_u_36.sfx ~= false then
							p_u_29.audio:Play(v86)
						end
						if v_u_43 and (p_u_29.audio and v_u_36.sfx ~= false) then
							p_u_29.audio:Play("star")
						end
						if v_u_56(0.23) then
							v_u_52()
						end
						return
					end
					if v_u_37 then
						local v87 = v_u_3.RevealBurst
						local v88 = v_u_46
						local v89 = 540
						local v90 = 258
						local v91
						if v62.shiny then
							v91 = v_u_5.gold or v64
						else
							v91 = v64
						end
						v87(v88, v89, v90, v91, true)
					end
					local v92 = v63.r >= 3 and "pet_prestige_reveal" or "hatch"
					if p_u_29.audio and v_u_36.sfx ~= false then
						p_u_29.audio:Play(v92)
					end
					local v93 = v63.r >= 4 and "reveal_mythic" or (v63.r == 3 and "reveal_legend" or "reveal_epic")
					if p_u_29.audio and v_u_36.sfx ~= false then
						p_u_29.audio:Play(v93)
					end
					if v62.shiny and (p_u_29.audio and v_u_36.sfx ~= false) then
						p_u_29.audio:Play("star")
					end
					if v_u_37 and v_u_36.flash then
						local v_u_94 = v_u_3.Frame(v66, "HatchGleam", 540, 268, 0, 0)
						v_u_94.ZIndex = v_u_67.ZIndex + 1
						for v95 = 1, 8 do
							local v96 = v95 * 3.141592653589793 / 4
							local v97 = v_u_2.Frame(v_u_94, "Glimmer", math.cos(v96) * 54, math.sin(v96) * 54, 13, 13, v_u_5.silver)
							v97.AnchorPoint = Vector2.new(0.5, 0.5)
							v97.Rotation = 45
							local v98 = {
								["Position"] = nil,
								["BackgroundTransparency"] = 1,
								["Position"] = UDim2.fromOffset(math.cos(v96) * 183, math.sin(v96) * 164)
							}
							v_u_4:Create(v97, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v98):Play()
						end
						task.delay(0.45, function()
							-- upvalues: (copy) v_u_94
							if v_u_94.Parent then
								v_u_94:Destroy()
							end
						end)
					end
					v_u_67.ImageTransparency = 0
					local v99 = Enum.EasingStyle.Back
					v_u_4:Create(v68, TweenInfo.new(0.38, v99 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						["Scale"] = 1
					}):Play()
					local v100 = v_u_3.Panel(v66, "HatchResultInfo", 230, v_u_38 and 479 or 436, 620, 180, v64)
					v_u_2.PetRim(v100, v63.r)
					v100.Parent.BackgroundColor3 = v64:Lerp(v_u_5.bg, 0.78)
					local v101 = v_u_3.Text
					local v102 = v62.shiny and (p_u_29.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136 " or "SHINY " or "") or ""
					local v103 = v63.name
					v101(v100, "HatchedPetName", v102 .. require(script.Parent.HudLanguage).text(p_u_29, v103), 15, 8, 590, 40, 29, v_u_5.silver, v_u_7)
					local v104 = v_u_3.Text
					local v105 = v_u_1.Rarity[v63.r].name
					local v106 = require(script.Parent.HudLanguage).text(p_u_29, v105)
					local v107 = p_u_29.gui:GetAttribute("ThaiText") and "    /    \224\185\128\224\184\129\224\184\163\224\184\148 " or "    /    ROLL "
					local v108 = v_u_1.Grade(v62.q)
					local v109 = v62.q * 100 + 0.5
					v104(v100, "HatchedPetGrade", v106 .. v107 .. v108 .. " (" .. math.floor(v109) .. "%)", 15, 48, 590, 32, 21, v64:Lerp(v_u_5.silver, 0.34), v_u_7)
					local v110 = v_u_3.Text
					local v111 = "PetSkill"
					local v112 = v63.abilityName
					local v113 = require(script.Parent.HudLanguage).text(p_u_29, v112)
					local v114 = p_u_29.gui:GetAttribute("ThaiText") and "    /    \224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 " or "    /    TEAM "
					local v115 = v_u_8[v63.stat] or string.upper(v63.stat)
					local v116 = ({
						["hp"] = "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\138\224\184\181\224\184\167\224\184\180\224\184\149",
						["atk"] = "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181",
						["sp"] = "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\170\224\184\129\224\184\180\224\184\165",
						["spd"] = "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167",
						["en"] = "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153"
					})[v63.stat] or string.upper(v63.stat)
					if p_u_29.gui:GetAttribute("ThaiText") then
						v115 = v116 or v115
					end
					v110(v100, v111, v113 .. v114 .. v115 .. string.format(" +%.1f%%", v_u_1.PetBoost(v62) * 100), 15, 82, 590, 45, 18, v_u_5.green, v_u_7)
					v_u_3.Text(v100, "PetCopy", v62.soldFor and (p_u_29.gui:GetAttribute("ThaiText") and "\224\184\130\224\184\178\224\184\162\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180 1 \224\184\149\224\184\177\224\184\167 / +" or "AUTO-SOLD 1 / +") .. v62.soldFor .. (p_u_29.gui:GetAttribute("ThaiText") and " \224\185\128\224\184\158\224\184\138\224\184\163" or " GEMS") or (v_u_58[v_u_1.PetVariant(v62) .. (v62.shiny and "_shiny" or "")] and (p_u_29.gui:GetAttribute("ThaiText") and "\224\185\132\224\184\148\224\185\137\224\184\149\224\184\177\224\184\167\224\184\139\224\185\137\224\184\179 / \224\185\131\224\184\138\224\185\137\224\184\163\224\184\167\224\184\161\224\184\148\224\184\178\224\184\167\224\185\132\224\184\148\224\185\137" or "ANOTHER COPY  /  FUSE FOR STARS") or (p_u_29.gui:GetAttribute("ThaiText") and "\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135\224\184\149\224\184\177\224\184\167\224\185\131\224\184\171\224\184\161\224\185\136" or "NEW COMPANION")), 16, 136, 588, 34, 21, v_u_5.gold, v_u_7)
					if not v62.soldFor then
						v_u_58[v_u_1.PetVariant(v62) .. (v62.shiny and "_shiny" or "")] = true
					end
					v_u_3.EnterArt(v100.Parent.Parent.Parent.Parent, 0, 28)
					if not v_u_38 then
						if v_u_56(0.34) then
							v_u_40 = true
							v_u_51.Visible = false
							v_u_34.Size = UDim2.fromScale(1, 0.62)
							p_u_29:HatchActions(v_u_33, p_u_30, v_u_32, 114, 626)
							v_u_33:SetAttribute("HatchPhase", "complete")
						end
					end
					if not v_u_56(v63.r >= 4 and 1.28 or 0.79) then
						return
					end
					v66:Destroy()
					for _, v117 in v_u_46:GetChildren() do
						v117:Destroy()
					end
				end
				v_u_52()
			end)
		end
	end
end
return v6
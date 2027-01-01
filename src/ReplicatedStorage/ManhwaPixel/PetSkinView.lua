-- Path : ReplicatedStorage.ManhwaPixel.PetSkinView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_1.PetSkins
local v_u_5 = v_u_2.C
local v_u_6 = {}
local v_u_7 = Enum.TextXAlignment.Center
function v_u_6.Dress(p8, p9) -- name: Dress
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v10 = p9 or ""
	if p8:GetAttribute("Skin") == v10 then
		return
	else
		local v11 = p8:FindFirstChild("PetRegalia")
		if v11 then
			v11:Destroy()
		end
		p8:SetAttribute("Skin", v10)
		local v12 = v_u_4.ById[v10]
		p8.ImageColor3 = v12 and Color3.fromHex(v12.tint) or Color3.new(1, 1, 1)
		if v12 then
			local v_u_13 = Instance.new("Frame")
			v_u_13.Name = "PetRegalia"
			v_u_13.Size = UDim2.fromScale(1, 1)
			v_u_13.BackgroundTransparency = 1
			v_u_13.ZIndex = p8.ZIndex + 1
			v_u_13.Parent = p8
			local v_u_14 = Color3.fromHex(v12.cloth)
			local v_u_15 = Color3.fromHex(v12.trim)
			local function v_u_22(p16, p17, p18, p19, p20) -- name: pixel
				-- upvalues: (copy) v_u_13
				local v21 = Instance.new("Frame")
				v21.BorderSizePixel = 0
				v21.BackgroundColor3 = p20
				v21.Position = UDim2.fromScale(p16 / 32, p17 / 32)
				v21.Size = UDim2.fromScale(p18 / 32, p19 / 32)
				v21.ZIndex = v_u_13.ZIndex + 1
				v21.Parent = v_u_13
			end
			local function v25(p23, p24) -- name: star
				-- upvalues: (copy) v_u_22, (copy) v_u_14, (copy) v_u_15
				v_u_22(p23 - 2, p24 - 1, 5, 3, v_u_14)
				v_u_22(p23 - 1, p24 - 2, 3, 5, v_u_14)
				v_u_22(p23 - 2, p24, 5, 1, v_u_15)
				v_u_22(p23, p24 - 2, 1, 5, v_u_15)
			end
			v25(4, 9)
			if v12.tier >= 2 then
				v25(27, 23)
			end
			if v12.tier >= 3 then
				v_u_22(11, 3, 10, 3, v_u_5.bg)
				v_u_22(12, 3, 8, 2, v_u_14)
				v_u_22(12, 4, 8, 1, v_u_15)
				for v26 = 12, 20, 4 do
					v_u_22(v26 - 1, 1, 2, 3, v_u_14)
					v_u_22(v26 - 1, 1, 1, 2, v_u_15)
				end
			end
			if v12.tier == 4 then
				v25(27, 6)
				v_u_22(4, 23, 2, 2, v_u_15)
				v_u_22(23, 29, 2, 2, v_u_14)
			end
		end
	end
end
function v_u_6.Shine(p27, p28) -- name: Shine
	-- upvalues: (copy) v_u_5
	local v29 = p27:FindFirstChild("ShinyGlints")
	if p28 then
		if not v29 then
			local v30 = Instance.new("Frame")
			v30.Name = "ShinyGlints"
			v30.BackgroundTransparency = 1
			v30.Size = UDim2.fromScale(1, 1)
			v30.ZIndex = p27.ZIndex + 3
			v30.Parent = p27
			for _, v31 in ipairs({
				{ 0.13, 0.49 },
				{ 0.87, 0.26 },
				{ 0.82, 0.76 }
			}) do
				local v32 = Instance.new("Frame")
				v32.Name = "Star"
				v32.AnchorPoint = Vector2.new(0.5, 0.5)
				v32.Position = UDim2.fromScale(v31[1], v31[2])
				v32.Size = UDim2.fromScale(0.16, 0.16)
				v32.BackgroundTransparency = 1
				v32.ZIndex = v30.ZIndex
				v32.Parent = v30
				for v33 = 1, 3 do
					local v34 = Instance.new("Frame")
					v34.BorderSizePixel = 0
					v34.AnchorPoint = Vector2.new(0.5, 0.5)
					v34.Position = UDim2.fromScale(0.5, 0.5)
					v34.Size = UDim2.fromScale(v33 == 1 and 1 or (v33 == 2 and 0.2 or 0.45), v33 == 2 and 1 or (v33 == 1 and 0.2 or 0.45))
					v34.BackgroundColor3 = v33 == 3 and v_u_5.silver or v_u_5.gold
					v34.ZIndex = v32.ZIndex + v33
					v34.Parent = v32
				end
			end
		end
	else
		if v29 then
			v29:Destroy()
		end
		return
	end
end
function v_u_6.Preview(p35, p36, p37) -- name: Preview
	-- upvalues: (copy) v_u_4, (copy) v_u_6
	local v38, v39 = v_u_4.Equipped(p36, p37)
	local v40 = v_u_6.Dress
	local v41 = v38 and not v39
	if v41 then
		v41 = v38.id
	end
	v40(p35, v41)
end
local function v_u_47(p42, p43) -- name: previewForm
	-- upvalues: (copy) v_u_1
	local v44 = p42.p
	for _, v45 in ipairs({ p42.petSelected or "", v44.petId or "" }) do
		local v46 = v44.pets[v45]
		if not v46 or v46.def ~= p43 then
			continue
		end
		return v_u_1.PetDef(v46), v46.shiny
	end
	return v_u_1.PetById[p43], false
end
local v_u_48 = {}
local function v_u_67(p49, p50, p51, p52) -- name: dispenser
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_47, (copy) v_u_1
	local v53 = v_u_3.Frame(p50, "CapsuleDispenser", 41, 194, 262, 234)
	v_u_2.Frame(v53, "Housing", 21, 0, 220, 230, Color3.fromHex("090d22"))
	v_u_2.Frame(v53, "Cabinet", 26, 6, 210, 217, Color3.fromHex("177597"))
	v_u_2.Frame(v53, "Header", 36, 0, 190, 24, Color3.fromHex("15c5dd"))
	v_u_2.Frame(v53, "Marquee", 47, 6, 168, 10, Color3.fromHex("a0ffff"))
	v_u_2.Frame(v53, "Window", 33, 26, 196, 124, Color3.fromHex("101338"))
	v_u_2.Frame(v53, "Glass", 40, 32, 182, 110, Color3.fromHex("234770"))
	for v54, v55 in ipairs({
		"ffbd2b",
		"9a69eb",
		"ed426a",
		"61dfbf",
		"4aa7ff",
		"ffda59",
		"c776ff",
		"37ddcb",
		"f28355",
		"ea5384"
	}) do
		local v56 = 45 + (v54 - 1) % 5 * 34
		local v57 = (v54 - 1) / 5
		local v58 = 95 - math.floor(v57) * 32 + v54 % 2 * 5
		local v59 = v56 + 4
		v_u_2.Frame(v53, "Orb", v59, v58, 22, 30, Color3.fromHex(v55))
		local v60 = v58 + 4
		v_u_2.Frame(v53, "Orb", v56, v60, 30, 22, Color3.fromHex(v55))
		local v61 = v58 + 15
		v_u_2.Frame(v53, "Seam", v56, v61, 30, 3, Color3.fromHex("161735"))
		local v62 = v56 + 6
		local v63 = v58 + 5
		v_u_2.Frame(v53, "Glint", v62, v63, 7, 6, Color3.fromHex("fff2da"))
	end
	local v64, v65 = v_u_47(p49, p51)
	local v66 = v_u_2.PetForms.Apply(v_u_2.Icon(v53, v_u_1.Assets.Pets, 11 + v64.r, 76, 26, 110), v64, v65)
	if p52 then
		v_u_3.EnterArt(v66, 0, -22)
	end
	v_u_2.Frame(v53, "Dashboard", 35, 150, 192, 57, Color3.fromHex("143959"))
	v_u_2.Frame(v53, "Lever", 167, 161, 45, 36, Color3.fromHex("ffac24"))
	v_u_2.Frame(v53, "LeverHighlight", 173, 165, 33, 9, Color3.fromHex("fff1a2"))
	v_u_2.Frame(v53, "Chute", 44, 164, 108, 40, Color3.fromHex("050f1b"))
	v_u_2.Frame(v53, "ChuteLip", 49, 193, 98, 7, Color3.fromHex("196795"))
	v_u_2.Frame(v53, "Foot", 15, 216, 232, 14, Color3.fromHex("103956"))
	v_u_2.Frame(v53, "FootHighlight", 20, 216, 222, 5, Color3.fromHex("21d4df"))
end
for v68 = 1, #v_u_4.Tiers do
	v_u_48[v68] = Color3.fromHex(v_u_1.Rarity[v68].color)
end
local function v_u_159(p_u_69, p_u_70, p71, p_u_72, p_u_73) -- name: reveal
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_48, (copy) v_u_5, (copy) v_u_7, (copy) v_u_47, (copy) v_u_2, (copy) v_u_1, (copy) v_u_6
	local v_u_74, v75, v_u_76 = v_u_3.Reveal(p_u_69, "skin_reveal", "PetCapsuleStage")
	local v_u_77 = game:GetService("TweenService")
	local v_u_78 = p_u_69.p.settings or {}
	local v_u_79 = v_u_78.fx ~= false
	local v_u_80 = p71.skins
	local v_u_81 = 1
	for _, v82 in ipairs(v_u_80) do
		local v83 = v_u_4.ById[v82.id].tier
		v_u_81 = math.max(v_u_81, v83)
	end
	local v_u_84 = v_u_48[v_u_81]
	local v_u_85 = v_u_3.Frame(v_u_74, "CapsuleIntro", 0, 0, 1080, 720)
	v_u_3.Text(v_u_85, "Opening", "PET CAPSULE   x" .. #v_u_80, 40, 72, 1000, 60, 38, v_u_5.gold, v_u_7)
	local v86 = v_u_3.Text
	local v87, v88 = v_u_47(p_u_69, p_u_70)
	v86(v_u_85, "OpenPet", (v88 and "SHINY " or "") .. v87.name, 40, 138, 1000, 38, 24, v_u_5.silver, v_u_7)
	local v_u_89 = v_u_3.Frame(v_u_85, "CapsuleCore", 540, 245, 0, 0)
	local function v109(p90, p91, p92) -- name: half
		-- upvalues: (ref) v_u_3, (copy) v_u_89, (ref) v_u_2, (ref) v_u_5
		local v93 = v_u_3.Frame(v_u_89, p90 < 0 and "CapsuleLid" or "CapsuleBase", 0, 0, 0, 0)
		for _, v94 in ipairs({
			{ 244, 0, 42 },
			{ 216, 42, 34 },
			{ 176, 76, 24 },
			{ 116, 100, 16 },
			{ 62, 116, 8 }
		}) do
			local v95 = v94[1]
			local v96 = v94[2]
			local v97 = v94[3]
			local v98 = v_u_5.bg
			local v99 = v_u_2.Frame
			local v100 = "Shell"
			local v101 = -v95 / 2
			if p90 < 0 then
				v96 = -v96 - v97 or v96
			end
			v99(v93, v100, v101, v96, v95, v97, v98)
			local v102 = v94[1] - 16
			local v103 = v94[2]
			local v104 = v94[3] - 2
			local v105 = v_u_2.Frame
			local v106 = "Shell"
			local v107 = -v102 / 2
			if p90 < 0 then
				v103 = -v103 - v104 or v103
			end
			v105(v93, v106, v107, v103, v102, v104, p91)
		end
		v_u_2.Frame(v93, "Shell", -115, p90 < 0 and -16 or 8, 230, 8, p92)
		local v108 = v_u_5.bg
		v_u_2.Frame(v93, "Shell", -113, p90 < 0 and -8 or 0, 226, 8, v108)
		v_u_2.Frame(v93, "Glint", -76, p90 < 0 and -70 or 32, 24, 14, p92)
		v_u_2.Frame(v93, "Glint", -52, p90 < 0 and -84 or 46, 36, 14, p92)
		return v93
	end
	local v_u_110 = v109(-1, Color3.fromHex("ef9232"), Color3.fromHex("fff3b2"))
	local v_u_111 = v109(1, Color3.fromHex("2950a3"), v_u_5.cyan)
	local v_u_112 = v_u_2.Icon(v_u_89, "capsule_coin", 0, -53, -53, 106)
	local v_u_113 = v_u_3.Text(v_u_74, "Continue", "TAP TO OPEN", 60, 637, 960, 54, 26, v_u_5.silver, v_u_7)
	local v_u_114 = false
	local function v_u_145() -- name: show
		-- upvalues: (ref) v_u_114, (copy) v_u_76, (copy) v_u_85, (copy) v_u_79, (ref) v_u_3, (copy) v_u_74, (copy) v_u_84, (ref) v_u_81, (copy) p_u_69, (copy) v_u_78, (copy) p_u_70, (ref) v_u_47, (ref) v_u_5, (ref) v_u_7, (copy) v_u_80, (ref) v_u_4, (ref) v_u_48, (ref) v_u_2, (ref) v_u_1, (ref) v_u_6, (copy) p_u_72, (copy) v_u_113
		if not v_u_114 and v_u_76() then
			v_u_114 = true
			v_u_85:Destroy()
			if v_u_79 then
				v_u_3.RevealBurst(v_u_74, 540, 310, v_u_84, true)
			end
			local v115 = ({
				"hatch",
				"reveal_epic",
				"reveal_legend",
				"reveal_mythic"
			})[v_u_81]
			if p_u_69.audio and v_u_78.sfx ~= false then
				p_u_69.audio:Play(v115)
			end
			local v116 = v_u_3.Text
			local v117 = v_u_74
			local v118, v119 = v_u_47(p_u_69, p_u_70)
			v116(v117, "RevealTitle", ((v119 and "SHINY " or "") .. v118.name) .. "   /   SKINS", 30, 24, 1020, 64, 32, v_u_5.gold, v_u_7)
			local v120 = #v_u_80 == 1
			for v121, v122 in ipairs(v_u_80) do
				local v123 = v_u_4.ById[v122.id]
				local v124 = v_u_4.Tiers[v123.tier]
				local v125 = v_u_48[v123.tier]
				local v126 = v120 and 860 or 196
				local v127 = v120 and 110 or 30 + (v121 - 1) % 5 * 206
				local v128
				if v120 then
					v128 = 95
				else
					local v129 = (v121 - 1) / 5
					v128 = math.floor(v129) * 232 + 98
				end
				local v_u_130 = v_u_3.Frame(v_u_74, "SkinPrize_" .. v121, v127, v128, v126, v120 and 465 or 220)
				local v131 = v_u_2.Frame(v_u_130, "Backdrop", 0, 0, v126, v120 and 465 or 220, v125:Lerp(v_u_5.bg, 0.84))
				v131.ZIndex = v_u_130.ZIndex
				v_u_2.PetPrize(v131, v123.tier)
				local v132 = v120 and 285 or 115
				local v133 = p_u_69
				local v134 = p_u_70
				local v135 = (v126 - v132) / 2
				local v136, v137 = v_u_47(v133, v134)
				local v138 = v_u_2.PetForms.Apply(v_u_2.Icon(v_u_130, v_u_1.Assets.Pets, 11 + v136.r, v135, 4, v132), v136, v137)
				v_u_6.Dress(v138, v123.id)
				local v139 = v120 and 290 or 119
				v_u_3.Text(v_u_130, "PrizeName", v123.name, 4, v139, v126 - 8, v120 and 50 or 35, v120 and 32 or 16, v_u_5.silver, v_u_7)
				local v140 = v_u_3.Text
				local v141 = v124.name
				local v142 = v124.bonus * 100
				v140(v_u_130, "PrizeTier", v141 .. "  +" .. math.round(v142) .. (v120 and "% HP & ATK" or "%"), 4, v139 + (v120 and 50 or 35), v126 - 8, v120 and 40 or 28, v120 and 23 or 15, v125:Lerp(v_u_5.silver, 0.25), v_u_7)
				v_u_3.Text(v_u_130, "PrizeState", v122.duplicate and ((v120 and "DUPLICATE  +" or "DUPE +") .. v122.ore .. " ORE" or "NEW SKIN!") or "NEW SKIN!", 4, v139 + (v120 and 96 or 64), v126 - 8, v120 and 56 or 30, v120 and 31 or 15, v122.duplicate and v_u_5.gold or v_u_5.green, v_u_7)
				if not v_u_79 then
					continue
				end
				v_u_130.Visible = false
				local v143 = 0.043 * (v121 - 1)
				local function v_u_144()
					-- upvalues: (copy) v_u_130, (ref) v_u_3
					v_u_130.Visible = true
					v_u_3.EnterArt(v_u_130, 0, 42)
				end
				task.delay(v143, function()
					-- upvalues: (ref) v_u_76, (copy) v_u_144
					if v_u_76() then
						v_u_144()
					end
				end)
			end
			v_u_3.Text(v_u_74, "RollTotals", p_u_72, 24, 565, 1032, 52, 24, v_u_5.cyan, v_u_7)
			v_u_113.Text = "TAP TO CONTINUE"
		end
	end
	v_u_3.OnRevealTap(v75, function()
		-- upvalues: (copy) v_u_76, (ref) v_u_114, (copy) p_u_73, (copy) v_u_145
		if v_u_76() then
			if v_u_114 then
				p_u_73()
				return
			end
			v_u_145()
		end
	end)
	if v_u_79 then
		if p_u_69.audio and v_u_78.sfx ~= false then
			p_u_69.audio:Play("tick")
		end
		local v146 = {
			["Position"] = UDim2.fromOffset(540, 364)
		}
		local v147 = Enum.EasingStyle.Bounce
		v_u_77:Create(v_u_89, TweenInfo.new(0.32, v147 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v146):Play()
		local v_u_148 = v_u_114
		for v_u_149, v_u_150 in ipairs({
			-12,
			14,
			-8,
			0
		}) do
			local v151 = 0.25 + v_u_149 * 0.076
			local function v_u_153()
				-- upvalues: (ref) v_u_148, (copy) v_u_89, (copy) v_u_150, (copy) v_u_77, (copy) v_u_149, (copy) p_u_69, (copy) v_u_78
				if not v_u_148 then
					local v152 = {
						["Rotation"] = v_u_150
					}
					v_u_77:Create(v_u_89, TweenInfo.new(0.075, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v152):Play()
					if v_u_149 == 2 and (p_u_69.audio and v_u_78.sfx ~= false) then
						p_u_69.audio:Play("tick")
					end
				end
			end
			task.delay(v151, function()
				-- upvalues: (copy) v_u_76, (copy) v_u_153
				if v_u_76() then
					v_u_153()
				end
			end)
		end
		local function v_u_158()
			-- upvalues: (ref) v_u_148, (copy) p_u_69, (copy) v_u_78, (copy) v_u_112, (ref) v_u_3, (copy) v_u_85, (copy) v_u_84, (copy) v_u_110, (copy) v_u_77, (copy) v_u_111
			if not v_u_148 then
				if p_u_69.audio and v_u_78.sfx ~= false then
					p_u_69.audio:Play("poof")
				end
				v_u_112.Visible = false
				v_u_3.RevealBurst(v_u_85, 540, 364, v_u_84, false)
				local v154 = v_u_110
				local v155 = {
					["Position"] = nil,
					["Rotation"] = -23,
					["Position"] = UDim2.fromOffset(-78, -210)
				}
				v_u_77:Create(v154, TweenInfo.new(0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v155):Play()
				local v156 = v_u_111
				local v157 = {
					["Position"] = nil,
					["Rotation"] = 15,
					["Position"] = UDim2.fromOffset(65, 200)
				}
				v_u_77:Create(v156, TweenInfo.new(0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v157):Play()
			end
		end
		task.delay(0.63, function()
			-- upvalues: (copy) v_u_76, (copy) v_u_158
			if v_u_76() then
				v_u_158()
			end
		end)
		task.delay(0.88, function()
			-- upvalues: (copy) v_u_76, (copy) v_u_145
			if v_u_76() then
				v_u_145()
			end
		end)
	else
		v_u_145()
	end
end
local function v_u_186(p_u_160, p161, p162) -- name: tokenShop
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5, (copy) v_u_7, (copy) v_u_47, (copy) v_u_48, (copy) v_u_1, (copy) v_u_6
	local v_u_163 = require(script.Parent.CommerceCatalog)
	local v_u_164 = game:GetService("MarketplaceService")
	local v165 = v_u_3.Page(p_u_160, "PET CAPSULE TOKENS", 962, 602, p162)
	p_u_160.modalPage = "capsule_shop"
	local v166 = v_u_4.Init(p_u_160.p)
	v_u_3.Text(v165, "TokenWallet", "EARNED  " .. v_u_2.Integer(v166.tokens - v166.paidTokens) .. "     PAID  " .. v_u_2.Integer(v166.paidTokens), 24, 58, 914, 44, 23, v_u_5.gold, v_u_7)
	local v167 = v_u_3.Text
	local v168, v169 = v_u_47(p_u_160, p161)
	v167(v165, "PoolTitle", ((v169 and "SHINY " or "") .. v168.name) .. "   /   ONE SKIN PER TOKEN", 20, 102, 922, 38, 19, v_u_5.cyan, v_u_7)
	for v170, v171 in ipairs(v_u_4.BySpecies[p161]) do
		local v172 = v_u_4.Tiers[v170]
		local v173 = v_u_48[v170]
		local v174 = v_u_3.Panel(v165, "Pool_" .. v170, 23 + (v170 - 1) * 231, 149, 222, 218, v173)
		v_u_2.PetRim(v174, v170)
		local v175, v176 = v_u_47(p_u_160, p161)
		local v177 = v_u_2.PetForms.Apply(v_u_2.Icon(v174, v_u_1.Assets.Pets, 11 + v175.r, 61, 9, 100), v175, v176)
		v_u_6.Dress(v177, v171.id)
		v_u_3.Text(v174, "SkinName", v171.name, 8, 107, 206, 36, 17, v_u_5.silver, v_u_7)
		v_u_3.Text(v174, "RollOdds", v172.name .. " " .. v172.chance .. "%", 8, 144, 206, 29, 18, v173, v_u_7)
		v_u_3.Text(v174, "DuplicateOre", "DUPE  +" .. v172.ore .. " ORE", 8, 176, 206, 30, 16, v_u_5.gold, v_u_7)
	end
	v_u_3.Text(v165, "TokenPolicy", "USE ON ANY PET. EARNED TOKENS ARE SPENT FIRST.", 20, 380, 922, 36, 18, v_u_5.silver, v_u_7)
	for v178, v_u_179 in ipairs(v_u_163.capsules) do
		local v_u_180 = nil
		local v_u_182 = v_u_3.Button(v165, "BuyCapsules_" .. v_u_179.tokens, v_u_179.tokens .. (v_u_179.tokens == 1 and " TOKEN" or " TOKENS") .. "   /   ...", 24 + (v178 - 1) * 464, 430, 450, 84, function()
			-- upvalues: (copy) p_u_160, (copy) v_u_163, (ref) v_u_180, (copy) v_u_164, (copy) v_u_179
			if p_u_160.previewState then
				p_u_160.gui:SetAttribute("QA_PurchaseBlocked", true)
				return
			elseif v_u_163.salesEnabled and (p_u_160.paidRandomAllowed == true and v_u_180) then
				local function v181()
					-- upvalues: (ref) v_u_164, (ref) v_u_179
					v_u_164:PromptProductPurchase(game.Players.LocalPlayer, v_u_179.id)
				end
				if not pcall(v181) then
					p_u_160:Toast("PURCHASE COULD NOT OPEN", true)
				end
			else
				p_u_160:Toast("PURCHASE UNAVAILABLE", true)
			end
		end, v178 == 1 and v_u_5.blue or v_u_5.gold, 20)
		task.spawn(function()
			-- upvalues: (copy) v_u_164, (copy) v_u_179, (copy) v_u_182, (copy) p_u_160, (copy) v_u_163, (ref) v_u_180
			local function v183()
				-- upvalues: (ref) v_u_164, (ref) v_u_179
				return v_u_164:GetProductInfoAsync(v_u_179.id, Enum.InfoType.Product)
			end
			local v184, v185 = pcall(v183)
			if v_u_182.Parent then
				if v184 and (v185.IsForSale and (p_u_160.paidRandomAllowed == true and v_u_163.salesEnabled)) then
					v_u_180 = v185.PriceInRobux
				end
				v_u_182.Text = v_u_179.tokens .. (v_u_179.tokens == 1 and " TOKEN" or " TOKENS") .. "   /   " .. (v_u_180 and "R$ " .. v_u_180 or "OFF SALE")
			end
		end)
	end
	v_u_3.Text(v165, "EarnHint", "INFINITE CLEAR  " .. v_u_1.DropPercent(v_u_4.FreeChance) .. "     /     LEGEND BUNDLE  +5", 16, 529, 930, 44, 18, v_u_5.gold, v_u_7)
end
local v_u_187 = require(script.Parent.LootNotices)
function v_u_6.Show(p_u_188, p189) -- name: Show
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5, (copy) v_u_67, (copy) v_u_2, (copy) v_u_7, (copy) v_u_47, (copy) v_u_186, (copy) v_u_187, (copy) v_u_48, (copy) v_u_6, (copy) v_u_159
	local v190 = p_u_188.p
	local v191 = v_u_4.Init(v190)
	local v192 = v190.pets[v190.petId]
	local v_u_193 = p_u_188.skinSpecies or (v192 and v192.def or v_u_1.Pets[1].id)
	if not v_u_4.BySpecies[v_u_193] then
		v_u_193 = v_u_1.Pets[1].id
		p_u_188.lastCapsule = nil
	end
	p_u_188.skinSpecies = v_u_193
	local v194 = p_u_188.skinOwnedOnly == true
	local v195, v_u_196 = v_u_4.Equipped(v190, v_u_193)
	local function v_u_197() -- name: redraw
		-- upvalues: (copy) p_u_188
		p_u_188:Pets("skins")
	end
	for v_u_198, v199 in ipairs({ "CAPSULES", "MY SKINS" }) do
		v_u_3.Button(p189, "SkinPage" .. v_u_198, v199, 24 + (v_u_198 - 1) * 164, 98, 156, 50, function()
			-- upvalues: (copy) p_u_188, (copy) v_u_198
			p_u_188.skinOwnedOnly = v_u_198 == 2
			p_u_188.lastCapsule = nil
			p_u_188:Pets("skins")
		end, v_u_198 == 2 == v194 and v_u_5.gold or v_u_5.line, 16)
	end
	v_u_3.Panel(p189, "CapsuleWell", 24, 158, 318, 337, v_u_5.cyan).Parent.BackgroundColor3 = v_u_5.bg
	v_u_67(p_u_188, p189, v_u_193, p_u_188.lastCapsule ~= nil)
	v_u_3.Text(p189, "TokenBalance", "TOKENS  " .. v_u_2.Integer(v191.tokens), 32, 163, 300, 30, 18, v_u_5.gold, v_u_7)
	local v200, v201 = v_u_47(p_u_188, v_u_193)
	v_u_3.Text(p189, "CapsuleLabel", (v201 and "SHINY " or "") .. v200.name, 32, 425, 300, 27, 18, v_u_5.silver, v_u_7)
	if p_u_188.paidRandomAllowed == true then
		v_u_3.Button(p189, "GetCapsuleTokens", "GET TOKENS", 42, 454, 280, 40, function()
			-- upvalues: (ref) v_u_186, (copy) p_u_188, (ref) v_u_193, (copy) v_u_197
			v_u_186(p_u_188, v_u_193, v_u_197)
		end, v_u_5.blue, 17)
	else
		v_u_3.Text(p189, "CapsuleHint", "DUPLICATES GIVE ORE", 32, 462, 300, 26, 15, v_u_5.cyan, v_u_7)
	end
	for v202, v_u_203 in ipairs(v_u_1.Pets) do
		local _, v205 = v_u_3.Button(p189, "SkinSpecies_" .. v_u_203.id, "", 357 + (v202 - 1) * 171, 98, 164, 50, function()
			-- upvalues: (ref) v_u_4, (copy) v_u_203, (ref) v_u_187, (copy) p_u_188
			for _, v204 in ipairs(v_u_4.BySpecies[v_u_203.id]) do
				v_u_187.Open(p_u_188, "skin_" .. v204.id)
			end
			p_u_188.skinSpecies = v_u_203.id
			p_u_188.lastCapsule = nil
			p_u_188:Pets("skins")
		end, v_u_203.id == v_u_193 and v_u_5.gold or v_u_5.line)
		v_u_187.Bind(p_u_188, v205, "skin_" .. v_u_203.id .. "_")
		v_u_3.Text(v205, "SpeciesName", v_u_203.name, 2, 0, 148, 38, 15, v_u_5.silver, v_u_7)
	end
	local v206 = 0
	for v207 = 4, 1, -1 do
		local v_u_208 = v_u_4.BySpecies[v_u_193][v207]
		local v209 = v_u_4.Tiers[v207]
		local v210 = v191.owned[v_u_208.id]
		local v211 = v_u_208 == v195
		if v194 and not v210 then
			continue
		end
		local v212 = v_u_48[v207]
		local v213 = v_u_3.Panel
		local v214 = "SkinCard_" .. v207
		local v215 = v206 % 2 * 344 + 357
		local v216 = v206 / 2
		local v217 = v213(p189, v214, v215, math.floor(v216) * 174 + 158, 334, 164, v212)
		v_u_2.PetRim(v217, v207)
		v217.Parent.BackgroundColor3 = v212:Lerp(v_u_5.bg, 0.79)
		v206 = v206 + 1
		v_u_187.Bind(p_u_188, v217, "skin_" .. v_u_208.id, 20, -8, 8)
		local v218, v219 = v_u_47(p_u_188, v_u_193)
		local v220 = v_u_2.PetForms.Apply(v_u_2.Icon(v217, v_u_1.Assets.Pets, 11 + v218.r, 5, 14, 116), v218, v219)
		v_u_6.Dress(v220, v_u_208.id)
		if p_u_188.lastCapsule and p_u_188.lastCapsule[v_u_208.id] then
			v_u_3.EnterArt(v220, 0, 20)
			v_u_3.Text(v217, "DrawCount", "x" .. p_u_188.lastCapsule[v_u_208.id], 30, 126, 64, 27, 19, v_u_5.gold, v_u_7)
		end
		v_u_3.Text(v217, "Name", v_u_208.name, 116, 7, 210, 42, 19, v_u_5.silver, v_u_7)
		v_u_3.Text(v217, "Odds", v209.name .. "  " .. v209.chance .. "%", 116, 49, 210, 28, 17, v212, v_u_7)
		local v221 = v_u_3.Text
		local v222 = 100 * v209.bonus
		v221(v217, "Boost", "HP + ATK  +" .. math.round(v222) .. "%", 116, 77, 210, 26, 16, v_u_5.green, v_u_7)
		if v210 and not v211 then
			v_u_3.Button(v217, "WearSkin_" .. v207, "EQUIP", 128, 105, 188, 48, function()
				-- upvalues: (ref) v_u_187, (copy) p_u_188, (copy) v_u_208, (ref) v_u_193, (copy) v_u_197
				v_u_187.Open(p_u_188, "skin_" .. v_u_208.id)
				p_u_188.lastCapsule = nil
				p_u_188:Request("PetSkinEquip", {
					["species"] = v_u_193,
					["skin"] = v_u_208.id
				}, v_u_197)
			end, v_u_5.green, 18)
		else
			v_u_3.Text(v217, "Ownership", v211 and (v_u_196 and "HIDDEN" or "EQUIPPED") or "LOCKED", 116, 107, 210, 42, 17, v211 and v_u_5.gold or v_u_5.muted, v_u_7)
		end
	end
	if v206 == 0 then
		v_u_3.Text(p189, "SkinEmpty", "NO SKINS FOR THIS PET", 370, 245, 641, 55, 23, v_u_5.gold, v_u_7)
		v_u_3.Button(p189, "ShowCapsules", "VIEW CAPSULES", 492, 319, 400, 64, function()
			-- upvalues: (copy) p_u_188
			p_u_188.skinOwnedOnly = false
			p_u_188:Pets("skins")
		end, v_u_5.blue, 18)
	end
	if v194 then
		v_u_3.Button(p189, "SkinBrowse", "BROWSE CAPSULES", 24, 506, 318, 56, function()
			-- upvalues: (copy) p_u_188
			p_u_188.skinOwnedOnly = false
			p_u_188:Pets("skins")
		end, v_u_5.blue, 18)
	else
		for v223, v_u_224 in ipairs({ 1, 10 }) do
			v_u_3.Button(p189, "OpenCapsule_" .. v_u_224, "OPEN x" .. v_u_224 .. "\n" .. v_u_224 .. (v_u_224 == 1 and " TOKEN" or " TOKENS"), 24 + (v223 - 1) * 165, 506, 154, 56, function()
				-- upvalues: (ref) v_u_4, (copy) p_u_188, (copy) v_u_224, (ref) v_u_186, (ref) v_u_193, (copy) v_u_197, (ref) v_u_159, (ref) v_u_1
				local v225 = v_u_4.Init(p_u_188.p)
				if v225.tokens < v_u_224 then
					if p_u_188.paidRandomAllowed == true then
						v_u_186(p_u_188, v_u_193, v_u_197)
					else
						p_u_188:Toast("NEED " .. v_u_224 .. " CAPSULE TOKENS", true)
					end
				else
					local v_u_226 = v_u_4.PaidCost(v225, v_u_224)
					local function v233() -- name: roll
						-- upvalues: (ref) p_u_188, (ref) v_u_193, (ref) v_u_224, (copy) v_u_226, (ref) v_u_159, (ref) v_u_197
						local v_u_227 = p_u_188.overlay
						p_u_188:Request("PetCapsule", {
							["species"] = v_u_193,
							["count"] = v_u_224,
							["confirmPaid"] = v_u_226
						}, function(p228)
							-- upvalues: (ref) p_u_188, (ref) v_u_193, (copy) v_u_227, (ref) v_u_224, (ref) v_u_159, (ref) v_u_197
							if p_u_188.skinSpecies == v_u_193 and p_u_188.overlay == v_u_227 then
								local v229 = {}
								local v230 = 0
								for _, v231 in ipairs(p228.skins) do
									v229[v231.id] = (v229[v231.id] or 0) + 1
									if v231.duplicate then
										continue
									end
									v230 = v230 + 1
								end
								v229.message = v230 .. " NEW   " .. v_u_224 - v230 .. " DUPES   +" .. p228.ore .. " ORE"
								p_u_188.lastCapsule = v229
								v_u_159(p_u_188, v_u_193, p228, v229.message, v_u_197)
							else
								p_u_188:Toast("SKINS RECEIVED / PETS > MY SKINS")
							end
						end, function(p232)
							-- upvalues: (ref) p_u_188, (copy) v_u_227
							if p_u_188.overlay == v_u_227 then
								p_u_188:Pets("skins")
							end
							p_u_188:Toast(p232, true)
						end)
					end
					if v_u_226 > 0 then
						if p_u_188.paidRandomAllowed == true then
							p_u_188:Confirm("OPEN " .. v_u_224 .. " FOR " .. v_u_1.PetById[v_u_193].name .. "?\nUSE " .. v_u_224 - v_u_226 .. " EARNED + " .. v_u_226 .. " PAID TOKENS.\nDUPLICATES GIVE ORE.", v233, v_u_197, "OPEN x" .. v_u_224)
						else
							p_u_188:Toast("PAID CAPSULES UNAVAILABLE FOR THIS ACCOUNT", true)
						end
					else
						v233()
						return
					end
				end
			end, v_u_224 <= v191.tokens and v_u_5.gold or v_u_5.line, 16)
		end
	end
	if v195 then
		v_u_3.Button(p189, "SkinDefault", "DEFAULT", 357, 506, 192, 56, function()
			-- upvalues: (copy) p_u_188, (ref) v_u_193, (copy) v_u_197
			p_u_188:Request("PetSkinEquip", {
				["species"] = nil,
				["skin"] = "",
				["species"] = v_u_193
			}, v_u_197)
		end, v_u_5.line, 17)
		v_u_3.Button(p189, "SkinVisibility", v_u_196 and "SHOW SKIN" or "HIDE SKIN", 560, 506, 194, 56, function()
			-- upvalues: (copy) p_u_188, (ref) v_u_193, (copy) v_u_196, (copy) v_u_197
			p_u_188:Request("PetSkinHide", {
				["species"] = v_u_193,
				["hidden"] = not v_u_196
			}, v_u_197)
		end, v_u_5.purple, 17)
		v_u_3.Text(p189, "SkinHint", "HIDDEN SKINS KEEP\nTHEIR BONUS", 762, 505, 268, 58, 16, v_u_5.muted, v_u_7)
	else
		v_u_3.Text(p189, "SkinHint", "EQUIP THE MATCHING PET FOR THE TEAM BOOST", 357, 506, 677, 56, 17, v_u_5.muted, v_u_7)
	end
	v_u_3.Text(p189, "SkinSummary", p_u_188.lastCapsule and p_u_188.lastCapsule.message or (p_u_188.b and (p_u_188.b.mode == "infinite" and not p_u_188.b.done) and "DUPLICATES GIVE ORE / BONUSES APPLY NEXT WAVE" or "DUPLICATES GIVE ORE   /   BONUSES APPLY NEXT BATTLE"), 22, 569, 1016, 30, 18, v_u_5.cyan, v_u_7)
	local v234 = "EARNED " .. v_u_2.Integer(v191.tokens - v191.paidTokens) .. "   /   PAID " .. v_u_2.Integer(v191.paidTokens) .. "   /   INFINITE WAVE " .. v_u_1.DropPercent(v_u_4.FreeChance)
	v_u_3.Text(p189, "TokenSource", v234 .. (p_u_188.paidRandomAllowed == true and "   /   LEGEND BUNDLE +5" or ""), 20, 602, 1020, 27, 16, v_u_5.silver, v_u_7)
end
return v_u_6
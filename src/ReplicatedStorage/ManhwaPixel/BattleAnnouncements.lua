-- Path : ReplicatedStorage.ManhwaPixel.BattleAnnouncements
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.SpriteCrops)
local v_u_4 = v_u_2.C
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_6 = {
	["dark"] = v_u_4.purple,
	["water"] = v_u_4.cyan,
	["nature"] = v_u_4.green,
	["light"] = v_u_4.gold,
	["fire"] = v_u_4.orange
}
function v_u_5.Resize(p7, p8, p9) -- name: Resize
	-- upvalues: (copy) v_u_2
	local v10 = p7.hudCutinWidth or p8
	local v11 = p7.hudZoom or 1
	local v12 = (p7.designHeight or 720) * 0.36
	local v13 = (p7.hudCutinTop or 0) + 108 * v11 * 0.5
	local v14 = math.max(v12, v13)
	local v15 = p7.cutin
	local v16 = UDim2.fromOffset
	local v17 = ((p7.designWidth or 1280) - v10 * v11) * 0.5
	v15.Position = v16(math.round(v17), (math.round(v14)))
	local v18 = v_u_2.ResizePanel
	local v19 = p7.cutin
	local v20 = 108 * p9
	local v21 = math.round(v20)
	v18(v19, v10, (math.max(17, v21)))
	local v22 = v10 - 220
	p7.cutinTitle.Size = UDim2.fromOffset(v22, 36)
	p7.cutinSubtitle.Size = UDim2.fromOffset(v22, 23)
	return v10
end
function v_u_5.Build(p23, p24, p25) -- name: Build
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	local v26, v27 = v_u_2.Panel(p24, "SkillCutin", 100, 240, 1180, 108, v_u_4.purple)
	v27.ZIndex = 80
	v27.Visible = false
	v26.ClipsDescendants = true
	v27.AnchorPoint = Vector2.new(0, 0.5)
	p23.cutin = v27
	p23.cutinFace = v26
	p23.cutinStreaks = {}
	for v28 = 1, 6 do
		local v29 = v_u_2.Frame(v26, "SpeedLine", 0, v28 * 12 + 6, v28 * 17 + 70, 3, v_u_4.silver)
		v29.BackgroundTransparency = 0.7
		local v30 = p23.cutinStreaks
		table.insert(v30, v29)
	end
	local v31 = v_u_2.Icon(v26, "", 0, 12, -6, 144)
	p23.cutinPortrait = v31
	v31.Visible = false
	v31:SetAttribute("BoxX", 12)
	v31:SetAttribute("BoxY", -6)
	v31:SetAttribute("BoxSize", 144)
	local v32 = Enum.TextXAlignment.Center
	p23.cutinTitle = p25(v_u_2.Text(v26, "", 190, 24, 960, 36, 29, v_u_4.silver, v32), 30)
	p23.cutinTier = p25(v_u_2.Text(p23.cutinTitle, "", 0, -21, 960, 18, 14, v_u_4.gold, v32), 15)
	p23.cutinTier.Name = "UltimateTier"
	p23.cutinTier.Size = UDim2.new(1, 0, 0, 18)
	p23.cutinSubtitle = p25(v_u_2.Text(v26, "", 190, 65, 960, 23, 15, v_u_4.silver, v32), 16)
end
local v_u_33 = {
	["heal"] = "TEAM HEAL",
	["guard"] = "TEAM SHIELD",
	["haste"] = "TEAM HASTE",
	["reader"] = "TEAM UTILITY",
	["bloodheal"] = "SINGLE TARGET / REGEN",
	["staff"] = "SINGLE + SPLASH",
	["cloudstaff"] = "AREA / THUNDER",
	["gravity"] = "AREA / CONTROL",
	["flame"] = "ALL ENEMIES",
	["wave"] = "ALL ENEMIES",
	["aoe"] = "ALL ENEMIES"
}
local function v_u_36(p34) -- name: rushTarget
	for _, v35 in ipairs(p34.steps or {}) do
		if v35[8] == false then
			continue
		end
		return "ALL HUNTERS"
	end
	return "FRONT HUNTER"
end
function v_u_5.Describe(p37, p38, p39) -- name: Describe
	-- upvalues: (copy) v_u_1, (copy) v_u_33, (copy) v_u_36
	if not p37 or p39 ~= "special" and p39 ~= "charge" then
		return nil
	end
	local v40 = p37.side == 2
	if p37.summoned and not v40 then
		return nil
	end
	if p39 == "charge" and not v40 then
		return nil
	end
	local v41 = p37.key or p37.copiedKey
	local v42
	if v41 then
		v42 = v_u_1.Kit(v41, p37.awake)
	else
		v42 = v41
	end
	local v43 = p37.raidBoss
	if v43 then
		v43 = v_u_1.RaidBosses[p37.raidBoss]
	end
	local v44 = p37.rushBoss
	if v44 then
		v44 = v_u_1.Rush.Bosses[p37.rushBoss]
	end
	local v45 = not (v43 and v43.enemy) and (not (v44 and v44.enemy) and (p37.art == "Enemies" and p37.row))
	if v45 then
		v45 = p37.row + 1
	end
	local v46
	if v45 then
		v46 = v_u_1.Enemies[v45]
	else
		v46 = v45
	end
	local v47 = p37.name or v43 and v43.name or (v44 and v44.name or v42 and v42.name or (v46 and (v46.name or "UNKNOWN") or "UNKNOWN"))
	local v48 = p38 or (p37.special or v43 and v43.special) or (v44 and v44.special or v42 and v42.special or (v46 and (v46.special or "ULTIMATE") or "ULTIMATE"))
	local v49, v50
	if p39 == "charge" then
		v49 = "ALL HUNTERS / INTERRUPTIBLE"
		v50 = "ENEMY BOSS ULTIMATE / CHARGING"
	else
		v50 = p37.awake and v42 and "AWAKENED ULTIMATE" or ((p37.boss or (v43 or v44)) and "BOSS ULTIMATE" or "ULTIMATE")
		if v40 then
			v50 = "ENEMY " .. v50
		end
		v49 = not v42 or v42.specialTarget or (v_u_33[v42.specialKind] or "SINGLE TARGET")
		if not v49 then
			v49 = v44 and v_u_36(v44) or (p37.storyRole and not p37.boss and "SINGLE TARGET" or (v40 and "ALL HUNTERS" or "SINGLE TARGET"))
		end
	end
	local v51 = {
		["id"] = p37.id or v47,
		["side"] = v40 and 2 or 1,
		["awake"] = p37.awake == true,
		["key"] = v42 and v41,
		["eclipse"] = p37.art == "IronEclipse",
		["monster"] = v45,
		["name"] = v47,
		["title"] = v48,
		["tier"] = v50,
		["target"] = v49,
		["kind"] = p39
	}
	local v52 = p37.element or v42 and v42.element
	if v52 then
		v46 = v52
	elseif v46 then
		v46 = v46.element
	end
	v51.element = v46
	v51.tint = p37.tint
	v51.summoned = p37.summoned
	return v51
end
function v_u_5.new(p53) -- name: new
	-- upvalues: (copy) v_u_5
	local v54 = v_u_5
	return setmetatable({
		["c"] = nil,
		["queue"] = nil,
		["seen"] = nil,
		["lastSide"] = nil,
		["c"] = p53,
		["queue"] = {},
		["seen"] = {}
	}, v54)
end
local function v_u_72(p55, p56) -- name: portrait
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	local v57 = p55.cutinPortrait
	v57.Visible = false
	v57.Image = ""
	v57.ImageRectOffset = Vector2.zero
	v57.ImageRectSize = Vector2.zero
	v57:SetAttribute("PortraitArt", nil)
	v57:SetAttribute("PortraitFrame", nil)
	v57:SetAttribute("EnemyIndex", nil)
	local v58
	if p56.eclipse then
		v58 = "IronEclipse"
		local v59 = v_u_1.EclipseFrame(1)
		v57.Image = v_u_1.Assets.IronEclipse
		v57.ImageRectOffset = Vector2.new(v59.x, v59.y)
		v57.ImageRectSize = Vector2.new(v59.w, v59.h)
		v57.Size = UDim2.fromOffset(159, 152)
		v57.Position = UDim2.fromOffset(12, -3)
		v57:SetAttribute("PortraitArt", v58)
		v57:SetAttribute("PortraitFrame", 1)
	elseif p56.key then
		v_u_2.UpdatePortrait(v57, p56.key, p56.awake)
		v58 = v57:GetAttribute("PortraitArt")
	else
		if not p56.monster then
			return
		end
		local v60 = v_u_1.EnemyVisuals
		if v60 then
			v60 = v_u_1.EnemyVisuals[p56.monster]
		end
		v58 = v60 and (v60.art or "Enemies") or "Enemies"
		local v61 = v60 and v60.row * 4 + 1 or p56.monster
		local v62 = v_u_3[v58]
		if v62 then
			v62 = v_u_3[v58][v61]
		end
		if not (v62 and v_u_1.Assets[v58]) then
			return
		end
		local v63 = v57:GetAttribute("BoxSize") or 144
		local v64 = v62.w
		local v65 = v62.h
		local v66 = v63 / math.max(v64, v65)
		local v67 = v62.w * v66
		local v68 = v62.h * v66
		v57.Image = v_u_1.Assets[v58]
		v57.ImageRectOffset = Vector2.new(v62.x, v62.y)
		v57.ImageRectSize = Vector2.new(v62.w, v62.h)
		v57.Size = UDim2.fromOffset(v67, v68)
		v57.Position = UDim2.fromOffset(12 + (v63 - v67) / 2, -6 + v63 - v68)
		v57:SetAttribute("PortraitArt", v58)
		v57:SetAttribute("PortraitFrame", v61)
		v57:SetAttribute("EnemyIndex", p56.monster)
	end
	local v69 = v58 ~= "IronEclipse" and v58 ~= "Enemies" and v_u_1.SpriteNativeLeft
	if v69 then
		v69 = v_u_1.SpriteNativeLeft[v58] == true
	end
	if p56.side == 2 ~= (v69 == true) then
		local v70 = v57.ImageRectSize
		local v71 = v57.ImageRectOffset
		v57.ImageRectOffset = Vector2.new(v71.X + v70.X, v71.Y)
		v57.ImageRectSize = Vector2.new(-v70.X, v70.Y)
	end
	v57.ImageColor3 = v_u_2.DivineView.hidden("hero", p56.key) and Color3.new(0, 0, 0) or p56.summoned and v_u_4.purple or (p56.tint and Color3.fromHex(p56.tint) or Color3.new(1, 1, 1))
	p55.cutinPortraitRest = v57.Position
	v57.Visible = true
end
function v_u_5.Show(p73, p74, p75) -- name: Show
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_2, (copy) v_u_72
	local v76 = p73.c
	p73.current = p74
	p73.lastSide = p74.side
	local v77 = p74.side == 2
	local v78 = v_u_6[p74.element] or v_u_4.purple
	if v77 then
		v78 = p74.kind == "charge" and Color3.fromRGB(169, 58, 22) or Color3.fromRGB(145, 42, 63):Lerp(v78, 0.18)
	end
	v76.cutinFace.BackgroundColor3 = v78:Lerp(v_u_4.panel, v77 and 0.16 or 0.28)
	v76.cutin.Edge.BackgroundColor3 = v77 and Color3.fromRGB(255, 153, 94) or v78:Lerp(v_u_4.silver, 0.3)
	v76.cutinTier.Text = p74.tier
	v76.cutinTier.TextColor3 = v77 and Color3.fromRGB(255, 218, 160) or (p74.awake and v_u_4.gold or v_u_4.silver)
	v76.cutinTitle.Text = p74.title
	v76.cutinSubtitle.Text = v_u_2.DivineView.title("hero", p74.key, p74.name) .. " / " .. p74.target
	v76.cutin:SetAttribute("CasterSide", p74.side)
	v76.cutin:SetAttribute("CasterId", p74.id)
	v76.cutin:SetAttribute("AnnouncementKind", p74.kind)
	v_u_72(v76, p74)
	v76.cutinOpened = p75
	v76.cutinUntil = p75 + (p74.kind == "charge" and 1.16 or 1.04)
	v76.cutin.Visible = true
end
function v_u_5.Push(p79, p80, p81, p82, p83, p84) -- name: Push
	-- upvalues: (copy) v_u_5
	local v85 = p79.c
	local v86 = v85.p and v85.p.settings
	if v86 then
		v86 = v85.p.settings.cutin ~= false
	end
	if not v86 then
		return false
	end
	local v87 = v_u_5.Describe(p80, p81, p82 or "special")
	if not v87 then
		return false
	end
	if p83 then
		if (p79.sweepAt or 0) <= p83 then
			for v88, v89 in pairs(p79.seen) do
				if v89 >= p83 - 12 then
					continue
				end
				p79.seen[v88] = nil
			end
			p79.sweepAt = p83 + 12
		end
		local v90 = v87.side .. "/" .. v87.id .. "/" .. v87.kind
		if p79.seen[v90] and p83 <= p79.seen[v90] + 0.0001 then
			return false
		end
		p79.seen[v90] = p83
	end
	v87.received = p84
	if p79.current and (p79.c.cutinUntil > p84 or #p79.queue ~= 0) then
		if v87.kind == "charge" then
			if p79.current.kind ~= "charge" and (p84 - p79.c.cutinOpened < 0.55 and #p79.queue < 5) then
				local v91 = p79.queue
				local v92 = p79.current
				table.insert(v91, 1, v92)
			end
			p79:Show(v87, p84)
		else
			if #p79.queue >= 5 then
				local v93 = nil
				for v94, v95 in ipairs(p79.queue) do
					if v95.side ~= v87.side then
						continue
					end
					v93 = v94
				end
				table.remove(p79.queue, v93 or 1)
			end
			local v96 = p79.queue
			table.insert(v96, v87)
		end
	else
		p79:Show(v87, p84)
	end
	return true
end
function v_u_5.Finish(p97, p98, p99) -- name: Finish
	if p97.current and (p97.current.kind == "charge" and p97.current.id == p98) then
		p97.c.cutinUntil = p99
		p97.current = nil
		p97.c.cutin.Visible = false
	end
end
function v_u_5.Clear(p100) -- name: Clear
	local v101 = p100.queue
	table.clear(v101)
	local v102 = p100.seen
	table.clear(v102)
	p100.sweepAt = nil
	p100.current = nil
	p100.lastSide = nil
	p100.c.cutinUntil = 0
	p100.c.cutin.Visible = false
end
function v_u_5.Update(p103, p104) -- name: Update
	-- upvalues: (copy) v_u_5
	local v105 = p103.c
	local v106 = v105.p and v105.p.settings
	if v106 then
		v106 = v105.p.settings.cutin ~= false
	end
	if not v106 then
		p103:Clear()
		return false
	end
	if not p103.current or v105.cutinUntil <= p104 then
		for v107 = #p103.queue, 1, -1 do
			if p104 - p103.queue[v107].received <= 3 then
				continue
			end
			table.remove(p103.queue, v107)
		end
		local v108 = nil
		for v109, v110 in ipairs(p103.queue) do
			if v110.side == p103.lastSide then
				continue
			end
			v108 = v109
		end
		if #p103.queue == 0 then
			p103.current = nil
			v105.cutin.Visible = false
			return false
		end
		p103:Show(table.remove(p103.queue, v108 or 1), p104)
	end
	local v111 = p103.current
	local v112 = p104 - v105.cutinOpened
	local v113 = v105.cutinUntil - p104
	local v114 = v112 / 0.16
	local v115 = math.clamp(v114, 0, 1)
	local v116 = v113 / 0.14
	local v117 = math.clamp(v116, 0, 1)
	local v118 = 1 - (1 - v115) ^ 3
	local v119 = 1 - (1 - v117) ^ 2
	local v120 = math.min(v118, v119)
	local v121 = (v105.designWidth or 1280) - 100
	local v122 = v111.side == 2
	local v123 = v_u_5.Resize(v105, v121, v120)
	local v124 = v105.cutinPortraitRest or UDim2.fromOffset(12, -6)
	local v125 = (v122 and 1 or -1) * 190 * (1 - v115) ^ 2
	local v126 = v122 and v123 - v124.X.Offset - v105.cutinPortrait.Size.X.Offset - 14 or v124.X.Offset
	local v127 = v105.cutinPortrait
	local v128 = UDim2.fromOffset
	local v129 = v126 + v125
	v127.Position = v128(math.round(v129), v124.Y.Offset)
	local v130 = (v122 and 14 or 190) + (v122 and -1 or 1) * 60 * (1 - v115) ^ 2
	v105.cutinTitle.Position = UDim2.fromOffset(math.round(v130), 24)
	v105.cutinSubtitle.Position = UDim2.fromOffset(math.round(v130), 65)
	v105.cutinTitle.Visible = v120 >= 0.66
	v105.cutinSubtitle.Visible = v120 >= 0.93
	for v131, v132 in ipairs(v105.cutinStreaks) do
		local v133 = (v112 * 1.5 + v131 * 0.17) % 1
		v132.Position = UDim2.fromOffset((v123 + 220) * (v122 and v133 and v133 or 1 - v133) - 180, 6 + v131 * 12)
	end
	v105.cutin.Visible = true
	return true
end
return v_u_5
-- Path : ReplicatedStorage.ManhwaPixel.SecretTrialView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v_u_5 = Enum.TextXAlignment.Center
local v_u_6 = v_u_3.Text
local v_u_7 = v_u_3.Button
local v_u_8 = {
	"hp",
	"atk",
	"crit",
	"sp",
	"dr",
	"en",
	"spd",
	"ls",
	"dodge"
}
local v_u_9 = {
	["hp"] = "HP",
	["atk"] = "ATK",
	["crit"] = "CRIT",
	["sp"] = "SPECIAL",
	["dr"] = "DEFENSE",
	["en"] = "ENERGY",
	["spd"] = "SPEED",
	["ls"] = "LIFESTEAL",
	["dodge"] = "DODGE"
}
local function v_u_59(p_u_10) -- name: Show
	-- upvalues: (copy) v_u_1, (copy) v_u_59, (copy) v_u_6, (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_8, (copy) v_u_9, (copy) v_u_7
	local v_u_11 = p_u_10.b
	local v_u_12 = v_u_1.SecretTrial
	local v_u_13 = v_u_1.SecretTreasureRate(p_u_10.p)
	local v14 = v_u_1.DropMultiplier(p_u_10.p)
	local v_u_15 = 0
	for _, v16 in ipairs(v_u_12.loot) do
		v_u_15 = v_u_15 + v16.weight
	end
	local v_u_17, v_u_18, v19 = v_u_1.SecretStats(v_u_11.wave)
	local v20 = v_u_1.TeamPower(p_u_10.p)
	local v_u_21 = p_u_10:ReferenceModal("SECRET BOSS", 1090, 646)
	p_u_10.modalPage = "secret_trial"
	v_u_1.WatchGemPreview(p_u_10, function()
		-- upvalues: (copy) p_u_10, (copy) v_u_11, (ref) v_u_59
		if p_u_10.b and (p_u_10.b.id == v_u_11.id and p_u_10.b.choice == "secret") then
			v_u_59(p_u_10)
		end
	end, true)
	for _, v22 in ipairs(v_u_21:GetChildren()) do
		if v22.Name ~= "TitleRibbon" and (v22.Name ~= "RibbonFold" and v22.Name ~= "Close") then
			continue
		end
		v22.Visible = false
	end
	local v23 = v_u_6(v_u_21, "TrialHeader", "A SECRET BOSS APPEARED!", 30, 14, 1030, 53, 39, Color3.fromHex("b9ff63"), v_u_5)
	v_u_3.EnterArt(v23, 0, -14)
	local v24 = v_u_3.Panel(v_u_21, "EclipseStage", 28, 78, 448, 375, Color3.fromHex("59406a"))
	local v25 = v_u_2.Frame(v24, "Backdrop", 6, 6, 436, 363, Color3.fromHex("150f26"))
	local v26 = Instance.new("UIGradient")
	v26.Rotation = 90
	v26.Color = ColorSequence.new(Color3.fromHex("9583ff"), Color3.fromHex("ffd2af"))
	v26.Parent = v25
	local v_u_27 = v_u_2.Icon(v24, v_u_1.Assets.IronEclipse, 0, 40, 2, 368)
	v_u_27.Name = "SecretPreview"
	v_u_3.EnterArt(v_u_27, -34, 0)
	task.spawn(function()
		-- upvalues: (copy) v_u_27, (ref) v_u_1
		local v28 = 0
		while v_u_27.Parent do
			if v_u_27.Visible then
				local v29 = v_u_1.EclipseFrame(v28 + 1)
				v_u_27.ImageRectOffset = Vector2.new(v29.x, v29.y)
				v_u_27.ImageRectSize = Vector2.new(v29.w, v29.h)
				v28 = (v28 + 1) % 4
			end
			task.wait(0.21)
		end
	end)
	local v_u_30 = v_u_3.Frame(v24, "TrialDetails", 8, 8, 432, 359)
	v_u_30.Visible = false
	local v_u_31 = nil
	local function v_u_49(p32) -- name: inspect
		-- upvalues: (copy) v_u_30, (copy) v_u_27, (ref) v_u_31, (ref) v_u_1, (ref) v_u_2, (ref) v_u_4, (ref) v_u_6, (ref) v_u_5, (copy) v_u_13, (ref) v_u_15, (ref) v_u_8, (ref) v_u_9, (copy) v_u_12, (copy) v_u_11, (copy) v_u_17, (copy) v_u_18, (ref) v_u_3
		v_u_30:ClearAllChildren()
		v_u_30.Visible = true
		v_u_27.Visible = false
		v_u_31.Text = "BACK TO BOSS"
		if p32 then
			local v33 = v_u_1.GearById[p32.id]
			local v34 = v_u_1.GearRarity[v33.r]
			v_u_2.GearArt(v_u_30, v33, 166, 8, 100)
			v_u_6(v_u_30, "GearName", v33.name, 10, 116, 412, 34, 24, v_u_4.gold, v_u_5)
			v_u_6(v_u_30, "GearTier", v34.name .. "   /   " .. v_u_1.DropPercent(v_u_13 * p32.weight / v_u_15) .. " PER WIN", 8, 151, 416, 27, 18, v_u_4.cyan, v_u_5)
			local v35 = 187
			for _, v36 in ipairs(v_u_8) do
				local v37 = v33.stats[v36]
				if not v37 then
					continue
				end
				v_u_6(v_u_30, "Stat_" .. v36, v_u_9[v36], 41, v35, 164, 29, 19, v_u_4.muted)
				local v38 = v_u_6
				local v39 = v_u_30
				local v40 = "Value_" .. v36
				local v41 = v37[1]
				local v42
				if v36 == "hp" or v36 == "atk" then
					v42 = v_u_2.Integer(v41)
				else
					v42 = string.format("%.1f%%", 100 * v41):gsub("%.0%%", "%%")
				end
				local v43 = " - "
				local v44 = v37[2]
				local v45
				if v36 == "hp" or v36 == "atk" then
					v45 = v_u_2.Integer(v44)
				else
					v45 = string.format("%.1f%%", 100 * v44):gsub("%.0%%", "%%")
				end
				v38(v39, v40, v42 .. v43 .. v45, 191, v35, 205, 29, 20, v_u_4.green, Enum.TextXAlignment.Right)
				v35 = v35 + 31
			end
			v_u_6(v_u_30, "GearPassive", v33.passive or "", 8, 285, 416, 30, 19, v_u_4.gold, v_u_5)
			if v33.ability then
				v_u_6(v_u_30, "GearActive", v33.ability .. "  /  " .. v33.cd .. "s", 8, 317, 416, 30, 17, v_u_4.silver, v_u_5)
			end
		else
			v_u_6(v_u_30, "BossWave", v_u_12.title .. "  /  WAVE " .. v_u_11.wave, 10, 16, 412, 42, 24, v_u_4.gold, v_u_5)
			v_u_6(v_u_30, "BossStats", "HP " .. v_u_2.Integer(v_u_17) .. "   ATK " .. v_u_2.Integer(v_u_18), 10, 68, 412, 34, 22, v_u_4.silver, v_u_5)
			v_u_6(v_u_30, "BossSkill", v_u_12.nuke, 10, 121, 412, 32, 22, v_u_4.orange, v_u_5)
			local v46 = v_u_30
			local v47 = v_u_2.Integer
			local v48 = v_u_17 * v_u_12.breakFraction
			v_u_6(v46, "BreakHint", "Stun or freeze the boss, or deal " .. v47((math.ceil(v48))) .. " damage during the 3.5s charge to interrupt it.", 18, 159, 396, 112, 21, v_u_4.muted, v_u_5)
			v_u_6(v_u_30, "BossOdds", v_u_1.DropPercent(v_u_12.chance) .. " FROM WAVE " .. v_u_12.minWave .. " / " .. v_u_12.cooldown / 60 .. " MIN CD", 10, 294, 412, 44, 18, v_u_4.cyan, v_u_5)
		end
		v_u_3.EnterArt(v_u_30, 0, 8)
	end
	v_u_6(v_u_21, "TrialBoss", v_u_12.name, 492, 77, 570, 49, 31, v_u_4.gold, v_u_5)
	v_u_6(v_u_21, "TrialPower", "RECOMMENDED POWER  " .. v_u_2.Integer(v19), 502, 133, 555, 32, 21, v_u_4.silver)
	v_u_6(v_u_21, "TrialTeam", "YOUR POWER  " .. v_u_2.Integer(v20), 502, 170, 555, 30, 20, v19 <= v20 and v_u_4.green or v_u_4.orange)
	v_u_6(v_u_21, "TrialGems", "+" .. v_u_2.Integer(v_u_1.BlueGems(p_u_10.p, v_u_12.reward)) .. " GEMS  /  " .. v_u_1.DropPercent(v_u_13) .. " TREASURE CHANCE (\195\151" .. v14 .. ")", 502, 205, 560, 34, 19, v_u_4.green)
	v_u_31 = v_u_7(v_u_21, "TrialInfo", "MORE INFO", 500, 247, 226, 56, function()
		-- upvalues: (copy) v_u_30, (copy) v_u_27, (ref) v_u_31, (copy) v_u_49
		if v_u_30.Visible then
			v_u_30.Visible = false
			v_u_27.Visible = true
			v_u_31.Text = "MORE INFO"
		else
			v_u_49()
		end
	end, v_u_4.blue, 21)
	v_u_6(v_u_21, "TrialHint", "TAP LOOT FOR STATS", 734, 247, 320, 56, 18, v_u_4.muted, v_u_5)
	for v50, v_u_51 in ipairs(v_u_12.loot) do
		local v52 = v_u_1.GearById[v_u_51.id]
		local v53 = 505 + (v50 - 1) * 140
		local v54, v55 = v_u_7(v_u_21, "TrialGear" .. v50, "", v53, 316, 114, 106, function()
			-- upvalues: (copy) v_u_49, (copy) v_u_51
			v_u_49(v_u_51)
		end, Color3.fromHex(v_u_1.GearRarity[v52.r].color))
		v_u_2.GearArt(v55, v52, 4, 0, 94)
		v54.ZIndex = v55.ZIndex + 8
		v_u_6(v_u_21, "TrialChance" .. v50, v_u_1.DropPercent(v_u_13 * v_u_51.weight / v_u_15), v53 - 5, 425, 124, 30, 20, v_u_4.gold, v_u_5)
	end
	local function v_u_58(p56, p57) -- name: resolve
		-- upvalues: (copy) p_u_10, (copy) v_u_21, (copy) v_u_11
		if p_u_10.modalPage == "secret_trial" and v_u_21.Parent then
			p_u_10:Request("Choose", {
				["choice"] = p56,
				["remember"] = p57,
				["battleId"] = v_u_11.id,
				["wave"] = v_u_11.wave
			}, function()
				-- upvalues: (ref) v_u_21, (ref) p_u_10
				if v_u_21.Parent and p_u_10.modalPage == "secret_trial" then
					p_u_10:Close()
				end
			end)
		end
	end
	v_u_7(v_u_21, "TrialAuto", "ALWAYS FIGHT", 82, 468, 450, 50, function()
		-- upvalues: (copy) v_u_58
		v_u_58("fight", true)
	end, v_u_4.orange, 21)
	v_u_7(v_u_21, "TrialSkip", "ALWAYS SKIP", 558, 468, 450, 50, function()
		-- upvalues: (copy) v_u_58
		v_u_58("ignore", true)
	end, v_u_4.line, 21)
	v_u_7(v_u_21, "Trial_fight", "FIGHT!", 82, 530, 450, 72, function()
		-- upvalues: (copy) v_u_58
		v_u_58("fight", false)
	end, v_u_4.red, 32)
	p_u_10.secretTimer = v_u_7(v_u_21, "Trial_ignore", "IGNORE (" .. v_u_12.decisionTime .. ")", 558, 530, 450, 72, function()
		-- upvalues: (copy) v_u_58
		v_u_58("ignore", false)
	end, v_u_4.blue, 29)
	v_u_6(v_u_21, "TrialSettings", "CHANGE AUTO CHOICES IN SETTINGS", 60, 607, 970, 26, 15, v_u_4.muted, v_u_5)
end
return {
	["Show"] = v_u_59
}
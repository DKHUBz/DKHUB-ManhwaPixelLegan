-- Path : ReplicatedStorage.ManhwaPixel.ElementRepeatUI
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.ElementRepeat)
local v_u_5 = v_u_2.C
local v6 = {}
local v_u_7 = Enum.TextXAlignment.Center
function v6.label(p8, p9) -- name: label
	local v10 = p8.gui:GetAttribute("ThaiText") and "\224\184\167\224\184\153\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180  /  " or "AUTO REPEAT  /  "
	local v11 = p8.repeatElement == p9 and (p8.repeatCount or 1) or 1
	local v12
	if v11 == 0 then
		v12 = p8.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS"
	elseif v11 == 1 then
		v12 = p8.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\180\224\184\148" or "OFF"
	else
		v12 = v11 .. (p8.gui:GetAttribute("ThaiText") and " \224\184\163\224\184\173\224\184\154" or " RUNS")
	end
	return v10 .. v12
end
function v6.configure(p_u_13, p_u_14) -- name: configure
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_5, (copy) v_u_7, (copy) v_u_2
	local v_u_15 = p_u_13.gui:GetAttribute("ThaiText")
	local v16 = v_u_3.Page(p_u_13, v_u_15 and "\224\184\167\224\184\153\224\184\173\224\184\177\224\184\149\224\185\130\224\184\153\224\184\161\224\184\177\224\184\149\224\184\180" or "AUTO REPEAT", 800, 480, function()
		-- upvalues: (copy) p_u_13, (copy) p_u_14
		p_u_13:Element(p_u_14)
	end)
	p_u_13.modalPage = "element_repeat"
	local v_u_17 = p_u_13.p.elementKeys or 0
	local v18 = p_u_13.repeatElement == p_u_14 and (p_u_13.repeatCount or 1) or 1
	local v_u_19 = v18 == 0
	local v20 = require(script.Parent.HudLanguage).text(p_u_13, v_u_1.Enemies[v_u_1.ElementBosses[p_u_14]].name)
	v_u_3.Text(v16, "RepeatBoss", v20 .. (v_u_15 and "   /   \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136 " or "   /   KEYS  ") .. v_u_17, 24, 56, 752, 44, 23, v_u_5.gold, v_u_7)
	v_u_3.Text(v16, "RepeatRule", v_u_15 and "\224\184\153\224\184\177\224\184\154\224\184\163\224\184\167\224\184\161\224\184\163\224\184\173\224\184\154\224\185\129\224\184\163\224\184\129 \224\185\131\224\184\138\224\185\137\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136 1 \224\184\148\224\184\173\224\184\129\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\163\224\184\173\224\184\154 \224\185\129\224\184\161\224\185\137\224\184\136\224\184\176\224\185\129\224\184\158\224\185\137" or "Includes the first fight. Each start costs 1 key, even on defeat.", 22, 103, 756, 42, 19, v_u_5.silver, v_u_7)
	local v_u_21 = v_u_2.Input(v16, v_u_15 and "\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\163\224\184\173\224\184\154" or "TOTAL RUNS", 235, 154, 330, 64)
	v_u_21.Name = "RepeatCount"
	v_u_21.TextSize = 26
	v_u_21.ClearTextOnFocus = true
	local v_u_22 = v_u_3.Text(v16, "RepeatSummary", "", 20, 306, 760, 40, 18, v_u_5.cyan, v_u_7)
	local function v27() -- name: show
		-- upvalues: (ref) v_u_19, (copy) v_u_21, (copy) p_u_13, (copy) v_u_22, (ref) v_u_5, (copy) v_u_15
		local v23
		if v_u_19 and v_u_21.Text == (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") then
			v23 = 0
		else
			v23 = v_u_21.Text:match("^%d+$")
			if v23 then
				local v24 = v_u_21.Text
				v23 = tonumber(v24)
			end
			if not v23 or (v23 < 1 or v23 > (p_u_13.p.elementKeys or 0)) then
				v23 = nil
			end
		end
		v_u_22.TextColor3 = v23 and v_u_5.cyan or v_u_5.red
		local v25 = v_u_22
		local v26
		if v23 then
			v26 = v_u_15 and "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\129\224\184\158\224\185\137 \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148 \226\128\162 \224\184\149\224\184\177\224\185\137\224\184\135\224\184\132\224\185\136\224\184\178\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\138\224\184\184\224\184\148\224\184\153\224\184\181\224\185\137" or "Stops on defeat, no keys or STOP. Applies to this series only."
		else
			v26 = v_u_15 and "\224\185\131\224\184\170\224\185\136\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\163\224\184\173\224\184\154\224\184\149\224\184\177\224\185\137\224\184\135\224\185\129\224\184\149\224\185\136 1 \224\184\150\224\184\182\224\184\135\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181" or "Enter 1 to the number of keys you own."
		end
		v25.Text = v26
	end
	v_u_21:GetPropertyChangedSignal("Text"):Connect(v27)
	v_u_3.Button(v16, "RepeatMinus", "-", 132, 154, 92, 64, function()
		-- upvalues: (ref) v_u_19, (copy) v_u_21, (copy) p_u_13
		local v28
		if v_u_19 and v_u_21.Text == (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") then
			v28 = 0
		else
			v28 = v_u_21.Text:match("^%d+$")
			if v28 then
				local v29 = v_u_21.Text
				v28 = tonumber(v29)
			end
			if not v28 or (v28 < 1 or v28 > (p_u_13.p.elementKeys or 0)) then
				v28 = nil
			end
		end
		local v30 = p_u_13.p.elementKeys or 0
		local v31 = math.max(1, v30)
		local v32 = (v28 == 0 and v31 and v31 or (v28 or 1)) + -1
		local v33 = math.clamp(v32, 1, v31)
		v_u_19 = v33 == 0
		v_u_21.Text = v_u_19 and (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") or tostring(v33)
	end, v_u_5.blue, 28)
	v_u_3.Button(v16, "RepeatPlus", "+", 576, 154, 92, 64, function()
		-- upvalues: (ref) v_u_19, (copy) v_u_21, (copy) p_u_13
		local v34
		if v_u_19 and v_u_21.Text == (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") then
			v34 = 0
		else
			v34 = v_u_21.Text:match("^%d+$")
			if v34 then
				local v35 = v_u_21.Text
				v34 = tonumber(v35)
			end
			if not v34 or (v34 < 1 or v34 > (p_u_13.p.elementKeys or 0)) then
				v34 = nil
			end
		end
		local v36 = p_u_13.p.elementKeys or 0
		local v37 = math.max(1, v36)
		local v38 = (v34 == 0 and v37 and v37 or (v34 or 1)) + 1
		local v39 = math.clamp(v38, 1, v37)
		v_u_19 = v39 == 0
		v_u_21.Text = v_u_19 and (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") or tostring(v39)
	end, v_u_5.blue, 28)
	for v40, v_u_41 in ipairs({
		1,
		3,
		5,
		10,
		0
	}) do
		local v42 = v_u_3.Button
		local v43 = "RepeatPick" .. v_u_41
		local v44
		if v_u_41 == 0 or v_u_41 == 1 then
			if v_u_41 == 0 then
				v44 = p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS"
			elseif v_u_41 == 1 then
				v44 = p_u_13.gui:GetAttribute("ThaiText") and "\224\184\155\224\184\180\224\184\148" or "OFF"
			else
				v44 = v_u_41 .. (p_u_13.gui:GetAttribute("ThaiText") and " \224\184\163\224\184\173\224\184\154" or " RUNS")
			end
			if not v44 then
				v44 = tostring(v_u_41)
			end
		else
			v44 = tostring(v_u_41)
		end
		v42(v16, v43, v44, 24 + 132 * (v40 - 1), 240, v_u_41 == 0 and 224 or 120, 54, function()
			-- upvalues: (copy) v_u_41, (copy) p_u_13, (copy) p_u_14, (copy) v_u_17, (copy) v_u_15, (ref) v_u_19, (copy) v_u_21
			if v_u_41 == 1 then
				p_u_13.repeatElement = nil
				p_u_13.repeatCount = nil
				p_u_13:Element(p_u_14)
				return
			elseif v_u_17 < v_u_41 or v_u_17 <= 0 then
				p_u_13:Toast(v_u_15 and "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\132\224\184\161\224\185\136\224\184\158\224\184\173" or "NOT ENOUGH KEYS", true)
			else
				local v45 = v_u_41
				v_u_19 = v45 == 0
				v_u_21.Text = v_u_19 and (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") or tostring(v45)
			end
		end, v_u_41 == 1 and v_u_5.line or (v_u_41 == 0 and v_u_5.gold or v_u_5.blue), 18)
	end
	v_u_3.Button(v16, "RepeatSave", v_u_15 and "\224\184\162\224\184\183\224\184\153\224\184\162\224\184\177\224\184\153\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\163\224\184\173\224\184\154" or "SET ROUNDS", 130, 365, 540, 77, function()
		-- upvalues: (ref) v_u_19, (copy) v_u_21, (copy) p_u_13, (copy) v_u_22, (ref) v_u_5, (copy) v_u_15, (copy) p_u_14
		local v46
		if v_u_19 and v_u_21.Text == (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") then
			v46 = 0
		else
			v46 = v_u_21.Text:match("^%d+$")
			if v46 then
				local v47 = v_u_21.Text
				v46 = tonumber(v47)
			end
			if not v46 or (v46 < 1 or v46 > (p_u_13.p.elementKeys or 0)) then
				v46 = nil
			end
		end
		if v46 and (p_u_13.p.elementKeys or 0) >= 1 then
			p_u_13.repeatElement = p_u_14
			p_u_13.repeatCount = v46
			p_u_13:Element(p_u_14)
		else
			local v48
			if v_u_19 and v_u_21.Text == (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") then
				v48 = 0
			else
				v48 = v_u_21.Text:match("^%d+$")
				if v48 then
					local v49 = v_u_21.Text
					v48 = tonumber(v49)
				end
				if not v48 or (v48 < 1 or v48 > (p_u_13.p.elementKeys or 0)) then
					v48 = nil
				end
			end
			v_u_22.TextColor3 = v48 and v_u_5.cyan or v_u_5.red
			local v50 = v_u_22
			local v51
			if v48 then
				v51 = v_u_15 and "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\129\224\184\158\224\185\137 \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148 \226\128\162 \224\184\149\224\184\177\224\185\137\224\184\135\224\184\132\224\185\136\224\184\178\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\138\224\184\184\224\184\148\224\184\153\224\184\181\224\185\137" or "Stops on defeat, no keys or STOP. Applies to this series only."
			else
				v51 = v_u_15 and "\224\185\131\224\184\170\224\185\136\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\163\224\184\173\224\184\154\224\184\149\224\184\177\224\185\137\224\184\135\224\185\129\224\184\149\224\185\136 1 \224\184\150\224\184\182\224\184\135\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181" or "Enter 1 to the number of keys you own."
			end
			v50.Text = v51
		end
	end, v_u_5.green, 24)
	local v52
	if v18 == 0 then
		v52 = true
	else
		v52 = false
	end
	v_u_21.Text = v52 and (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") or tostring(v18)
	local v53
	if v52 and v_u_21.Text == (p_u_13.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148" or "UNTIL OUT OF KEYS") then
		v53 = 0
	else
		v53 = v_u_21.Text:match("^%d+$")
		if v53 then
			local v54 = v_u_21.Text
			v53 = tonumber(v54)
		end
		if not v53 or (v53 < 1 or v53 > (p_u_13.p.elementKeys or 0)) then
			v53 = nil
		end
	end
	v_u_22.TextColor3 = v53 and v_u_5.cyan or v_u_5.red
	local v55
	if v53 then
		v55 = v_u_15 and "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\129\224\184\158\224\185\137 \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\171\224\184\161\224\184\148 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\129\224\184\148\224\184\171\224\184\162\224\184\184\224\184\148 \226\128\162 \224\184\149\224\184\177\224\185\137\224\184\135\224\184\132\224\185\136\224\184\178\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\138\224\184\184\224\184\148\224\184\153\224\184\181\224\185\137" or "Stops on defeat, no keys or STOP. Applies to this series only."
	else
		v55 = v_u_15 and "\224\185\131\224\184\170\224\185\136\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\163\224\184\173\224\184\154\224\184\149\224\184\177\224\185\137\224\184\135\224\185\129\224\184\149\224\185\136 1 \224\184\150\224\184\182\224\184\135\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181" or "Enter 1 to the number of keys you own."
	end
	v_u_22.Text = v55
end
local v_u_56 = {
	["PLEASE WAIT FOR YOUR CURRENT REQUEST"] = true,
	["PLEASE WAIT A MOMENT"] = true,
	["SAVING BATTLE RESULT"] = true,
	["FINISHING YOUR TRADE / PLEASE WAIT"] = true,
	["SAVING YOUR GUILD DONATION"] = true
}
function v6.start(p_u_57, p_u_58) -- name: start
	-- upvalues: (copy) v_u_1
	if p_u_57.busy then
		return
	elseif p_u_57.riftBattle or p_u_57.b and (p_u_57.b.mode == "element" and not p_u_57.b.done) then
		p_u_57:Toast(p_u_57.gui:GetAttribute("ThaiText") and "\224\184\136\224\184\154\224\184\163\224\184\173\224\184\154\224\184\151\224\184\181\224\185\136\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\184\170\224\184\185\224\185\137\224\184\129\224\185\136\224\184\173\224\184\153" or "FINISH YOUR CURRENT BATTLE FIRST", true)
		return
	else
		local v59, v60 = v_u_1.ValidateElementEntry(p_u_57.p, p_u_58)
		if v59 then
			local v61 = p_u_57.repeatElement == p_u_58 and (p_u_57.repeatCount or 1) or 1
			if p_u_57.p.elementKeys < v61 then
				p_u_57:Toast(p_u_57.gui:GetAttribute("ThaiText") and "\224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\132\224\184\161\224\185\136\224\184\158\224\184\173 \224\184\129\224\184\163\224\184\184\224\184\147\224\184\178\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\163\224\184\173\224\184\154\224\185\131\224\184\171\224\184\161\224\185\136" or "NOT ENOUGH KEYS / SET ROUNDS AGAIN", true)
			else
				local v_u_62
				if v61 == 1 then
					v_u_62 = nil
				else
					v_u_62 = game:GetService("HttpService"):GenerateGUID(false) or nil
				end
				local v63 = {
					["mode"] = "element",
					["element"] = nil,
					["elementFrom"] = nil,
					["elementRuns"] = nil,
					["elementSeries"] = nil,
					["element"] = p_u_58,
					["elementFrom"] = p_u_57.b and (p_u_57.b.id or 0) or 0,
					["elementRuns"] = v61,
					["elementSeries"] = v_u_62
				}
				p_u_57.repeatConsent = v_u_62
				p_u_57.repeatCount = nil
				p_u_57.repeatElement = nil
				p_u_57:StartBattle(v63, function(p64)
					-- upvalues: (copy) p_u_57, (copy) v_u_62, (copy) p_u_58
					local v65 = p_u_57
					local v66 = v_u_62
					if v66 ~= nil and v65.repeatConsent == v66 then
						v65.repeatConsent = nil
						if v65.repeatBar then
							v65.repeatBar.Visible = false
						end
					end
					p_u_57:Toast(p64, true)
					if p_u_57.modalPage == "element" and p_u_57.elementSelected == p_u_58 then
						p_u_57:Element(p_u_58)
					end
				end)
			end
		else
			p_u_57:Toast(v60, true)
			return
		end
	end
end
function v6.hud(p_u_67, p68) -- name: hud
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_5
	local v69
	if p68 then
		if p68.mode == "element" then
			v69 = p68.elementRun
		else
			v69 = false
		end
	else
		v69 = p68
	end
	if p_u_67.riftBattle or p68 and (p68.mode ~= "element" and not p_u_67.busy) then
		local v70 = p_u_67.repeatConsent
		if v70 ~= nil and p_u_67.repeatConsent == v70 then
			p_u_67.repeatConsent = nil
			if p_u_67.repeatBar then
				p_u_67.repeatBar.Visible = false
			end
		end
	end
	if p_u_67.previewState or (not v69 or (v69.series ~= p_u_67.repeatConsent or (p68.done or (not v_u_4.more(v69) or (p_u_67.p.elementKeys or 0) < 1)))) then
		if p_u_67.repeatBar then
			p_u_67.repeatBar.Visible = false
		end
	else
		if not p_u_67.repeatBar then
			p_u_67.repeatStop = v_u_3.Button(p_u_67.canvas, "ElementStopLoop", "STOP", 0, 0, 434, 68, function()
				-- upvalues: (copy) p_u_67
				local v71 = p_u_67
				local v72 = p_u_67.repeatConsent
				if v72 ~= nil and v71.repeatConsent == v72 then
					v71.repeatConsent = nil
					if v71.repeatBar then
						v71.repeatBar.Visible = false
					end
				end
			end, v_u_5.red, 17)
			p_u_67.repeatBar = p_u_67.canvas:FindFirstChild("ElementStopLoop")
			p_u_67.repeatBar.Position = UDim2.new(0.5, -217, 0, 126)
		end
		local v73 = (p_u_67.gui:GetAttribute("ThaiText") and "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\167\224\184\153  " or "STOP REPEAT  ") .. (v69.index .. (v69.total > 0 and "/" .. v69.total or "")) .. (p_u_67.gui:GetAttribute("ThaiText") and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136 " or "  /  KEYS ") .. p_u_67.p.elementKeys
		if p_u_67.repeatStop.Text ~= v73 then
			p_u_67.repeatStop.Text = v73
		end
		p_u_67.repeatBar.Visible = true
	end
end
function v6.result(p_u_74, p75) -- name: result
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_5, (copy) v_u_7, (copy) v_u_56
	local v_u_76 = p_u_74.b
	local v_u_77
	if v_u_76 then
		v_u_77 = v_u_76.elementRun
	else
		v_u_77 = v_u_76
	end
	if p_u_74.previewState or not v_u_77 then
		return
	else
		local v_u_78 = p_u_74.gui:GetAttribute("ThaiText")
		local v_u_79 = v_u_77.series
		local function v_u_81() -- name: eligible
			-- upvalues: (copy) v_u_79, (copy) p_u_74, (copy) v_u_76, (ref) v_u_4, (copy) v_u_77
			local v80 = v_u_79 == p_u_74.repeatConsent and (p_u_74.b and (p_u_74.b.id == v_u_76.id and p_u_74.b.done)) and (p_u_74.result and (p_u_74.result.mode == "element" and p_u_74.result.win) and (v_u_4.more(v_u_77) and ((p_u_74.p.elementKeys or 0) > 0 and not p_u_74.riftBattle)))
			if v80 then
				v80 = not p_u_74.b.lootBlocked
			end
			return v80
		end
		if v_u_81() then
			local v_u_82 = p_u_74.overlay
			local v_u_83 = nil
			local v_u_84 = false
			local function v88() -- name: cancel
				-- upvalues: (ref) v_u_84, (copy) p_u_74, (copy) v_u_79, (ref) v_u_83, (copy) v_u_78, (copy) v_u_77
				if not v_u_84 then
					local v85 = p_u_74
					local v86 = v_u_79
					if v86 ~= nil and v85.repeatConsent == v86 then
						v85.repeatConsent = nil
						if v85.repeatBar then
							v85.repeatBar.Visible = false
						end
					end
					if v_u_83 and v_u_83.Parent then
						local v87 = v_u_77
						v_u_83.Text = ((v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v87.index .. (v87.total > 0 and "/" .. v87.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0)) .. (v_u_78 and "  /  \224\184\171\224\184\162\224\184\184\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "  /  STOPPED")
						v_u_83.Interactable = false
					end
				end
			end
			v_u_83 = v_u_3.Button(p75, "StopElementRepeat", "STOP", 290, 51, 631, 53, v88, v_u_5.red, 18)
			local v_u_89 = os.clock() + 4
			local v_u_90 = v_u_89
			local function v_u_108() -- name: tick
				-- upvalues: (ref) v_u_83, (copy) p_u_74, (copy) v_u_82, (copy) v_u_81, (ref) v_u_84, (copy) v_u_79, (copy) v_u_78, (copy) v_u_77, (copy) v_u_89, (copy) v_u_108, (ref) v_u_90, (ref) v_u_56, (copy) v_u_76
				if v_u_83.Parent and (p_u_74.gui.Parent and (p_u_74.overlay == v_u_82 and (v_u_82.Parent and (v_u_82.Visible and (p_u_74.modalPage == "battle_result" and (not p_u_74.gui:IsA("ScreenGui") or p_u_74.gui.Enabled)))))) and v_u_81() then
					local v91 = v_u_89 - os.clock()
					local v92 = math.ceil(v91)
					if v92 > 0 then
						local v93 = v_u_77
						local v94 = ((v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v93.index .. (v93.total > 0 and "/" .. v93.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0)) .. (v_u_78 and "  \226\128\162  \224\184\163\224\184\173\224\184\154\224\185\131\224\184\171\224\184\161\224\185\136\224\185\131\224\184\153 " .. v92 .. " \224\184\167\224\184\180  /  \224\184\171\224\184\162\224\184\184\224\184\148" or "  /  NEXT IN " .. v92 .. "s  /  STOP")
						if v_u_83.Text ~= v94 then
							v_u_83.Text = v94
						end
						task.delay(0.15, v_u_108)
						return
					elseif p_u_74.busy or os.clock() < v_u_90 then
						if os.clock() > v_u_89 + 40 then
							if not v_u_84 then
								local v95 = p_u_74
								local v96 = v_u_79
								if v96 ~= nil and v95.repeatConsent == v96 then
									v95.repeatConsent = nil
									if v95.repeatBar then
										v95.repeatBar.Visible = false
									end
								end
								if v_u_83 and v_u_83.Parent then
									local v97 = v_u_77
									v_u_83.Text = ((v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v97.index .. (v97.total > 0 and "/" .. v97.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0)) .. (v_u_78 and "  /  \224\184\171\224\184\162\224\184\184\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "  /  STOPPED")
									v_u_83.Interactable = false
								end
							end
						else
							local v98 = v_u_77
							local v99 = ((v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v98.index .. (v98.total > 0 and "/" .. v98.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0)) .. (v_u_78 and "  \226\128\162  \224\184\163\224\184\173\224\184\170\224\184\177\224\184\129\224\184\132\224\184\163\224\184\185\224\185\136  /  \224\184\171\224\184\162\224\184\184\224\184\148" or "  /  PLEASE WAIT  /  STOP")
							if os.clock() > v_u_89 + 0.6 and v_u_83.Text ~= v99 then
								v_u_83.Text = v99
							end
							task.delay(0.05, v_u_108)
							return
						end
					else
						v_u_84 = true
						v_u_83.Interactable = false
						v_u_83.Text = v_u_78 and "\224\184\129\224\184\179\224\184\165\224\184\177\224\184\135\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\163\224\184\173\224\184\154\224\185\131\224\184\171\224\184\161\224\185\136" or "STARTING BATTLE"
						local function v104(p100) -- name: rejected
							-- upvalues: (ref) v_u_56, (ref) v_u_83, (ref) v_u_81, (ref) v_u_89, (ref) v_u_84, (ref) v_u_90, (ref) v_u_108, (ref) p_u_74, (ref) v_u_79, (ref) v_u_78, (ref) v_u_77
							if v_u_56[p100] and (v_u_83.Parent and (v_u_81() and os.clock() < v_u_89 + 40)) then
								v_u_84 = false
								v_u_83.Interactable = true
								v_u_90 = os.clock() + 1
								v_u_108()
							else
								local v101 = p_u_74
								local v102 = v_u_79
								if v102 ~= nil and v101.repeatConsent == v102 then
									v101.repeatConsent = nil
									if v101.repeatBar then
										v101.repeatBar.Visible = false
									end
								end
								if v_u_83.Parent then
									local v103 = v_u_77
									v_u_83.Text = ((v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v103.index .. (v103.total > 0 and "/" .. v103.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0)) .. (v_u_78 and "  /  \224\184\171\224\184\162\224\184\184\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "  /  STOPPED")
								end
								p_u_74:Toast(p100, true)
							end
						end
						p_u_74:Request("Start", {
							["mode"] = "element",
							["element"] = nil,
							["elementContinue"] = nil,
							["elementSeries"] = nil,
							["element"] = v_u_76.element,
							["elementContinue"] = v_u_76.id,
							["elementSeries"] = v_u_79
						}, nil, v104)
						return
					end
				elseif not v_u_84 then
					local v105 = p_u_74
					local v106 = v_u_79
					if v106 ~= nil and v105.repeatConsent == v106 then
						v105.repeatConsent = nil
						if v105.repeatBar then
							v105.repeatBar.Visible = false
						end
					end
					if v_u_83 and v_u_83.Parent then
						local v107 = v_u_77
						v_u_83.Text = ((v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v107.index .. (v107.total > 0 and "/" .. v107.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0)) .. (v_u_78 and "  /  \224\184\171\224\184\162\224\184\184\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "  /  STOPPED")
						v_u_83.Interactable = false
					end
				end
			end
			v_u_108()
		else
			if v_u_79 ~= nil and p_u_74.repeatConsent == v_u_79 then
				p_u_74.repeatConsent = nil
				if p_u_74.repeatBar then
					p_u_74.repeatBar.Visible = false
				end
			end
			v_u_3.Text(p75, "RepeatFinished", (v_u_78 and "\224\184\163\224\184\173\224\184\154 " or "RUN ") .. (v_u_77.index .. (v_u_77.total > 0 and "/" .. v_u_77.total or "")) .. (v_u_78 and "  \226\128\162  \224\184\129\224\184\184\224\184\141\224\185\129\224\184\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 " or "  /  KEYS LEFT ") .. (p_u_74.p.elementKeys or 0), 286, 51, 635, 51, 19, v_u_5.cyan, v_u_7)
		end
	end
end
return v6
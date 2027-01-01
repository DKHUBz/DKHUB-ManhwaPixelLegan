-- Path : ReplicatedStorage.ManhwaPixel.UD1DungeonRepeat
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = v_u_1.C
local v_u_4 = {
	["MaxLosses"] = 3
}
local v_u_5 = {
	["PLEASE WAIT FOR YOUR CURRENT REQUEST"] = true,
	["PLEASE WAIT A MOMENT"] = true,
	["CONNECTION INTERRUPTED. TRY AGAIN."] = true,
	["LOADING PROFILE"] = true,
	["FINISHING YOUR TRADE / PLEASE WAIT"] = true,
	["SAVING YOUR GUILD DONATION"] = true,
	["SAVING BATTLE RESULT"] = true,
	["FINISH THE CURRENT RUN FIRST"] = true,
	["BATTLE IN PROGRESS"] = true,
	["CHECK YOUR TEAM AND FINISH OTHER MODES FIRST"] = true
}
function v_u_4.again(p_u_6, p_u_7, p_u_8, p_u_9, p_u_10, p_u_11) -- name: again
	-- upvalues: (copy) v_u_5
	local v_u_12 = {}
	p_u_6.riftAgain = v_u_12
	local function v_u_16(p_u_13) -- name: try
		-- upvalues: (copy) p_u_6, (copy) v_u_12, (copy) p_u_7, (copy) p_u_8, (copy) p_u_10, (ref) v_u_5, (copy) p_u_9, (copy) v_u_16, (copy) p_u_11
		if p_u_6.riftAgain == v_u_12 then
			if p_u_6.riftBattle or not p_u_6.gui.Parent then
				p_u_6.riftAgain = nil
			else
				p_u_6:Request(p_u_7, p_u_8, function(p14)
					-- upvalues: (ref) p_u_6, (ref) v_u_12, (ref) p_u_10
					if p_u_6.riftAgain == v_u_12 then
						p_u_6.riftAgain = nil
					end
					p_u_10(p14)
				end, function(p15)
					-- upvalues: (ref) p_u_6, (ref) v_u_12, (copy) p_u_13, (ref) v_u_5, (ref) p_u_9, (ref) v_u_16, (ref) p_u_11
					if p_u_6.riftAgain == v_u_12 then
						if p_u_13 < 16 and (v_u_5[p15] and p_u_9()) then
							task.delay(2.5, v_u_16, p_u_13 + 1)
						else
							p_u_6.riftAgain = nil
							p_u_11(p15)
						end
					else
						return
					end
				end)
			end
		else
			return
		end
	end
	v_u_16(1)
end
function v_u_4.keeps(p_u_17, p18) -- name: keeps
	-- upvalues: (copy) v_u_4
	if p18.win then
		p_u_17.riftLosses = 0
		return true
	end
	p_u_17.riftLosses = (p_u_17.riftLosses or 0) + 1
	if p_u_17.riftLosses < v_u_4.MaxLosses then
		return true
	end
	p_u_17.riftLosses = 0
	p_u_17:Toast((function(p19, p20)
		-- upvalues: (copy) p_u_17
		if p_u_17.gui:GetAttribute("ThaiText") then
			p19 = p20 or p19
		end
		return p19
	end)("REPEAT STOPPED   /   3 LOSSES IN A ROW", "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179   /   \224\185\129\224\184\158\224\185\137 3 \224\184\163\224\184\173\224\184\154\224\184\149\224\184\180\224\184\148\224\184\129\224\184\177\224\184\153"), true)
	return false
end
function v_u_4.picker(p_u_21, p_u_22, p_u_23) -- name: picker
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2
	local function v_u_26(p24, p25)
		-- upvalues: (copy) p_u_21
		if p_u_21.gui:GetAttribute("ThaiText") then
			p24 = p25 or p24
		end
		return p24
	end
	if p_u_21.trialRepeatLevel ~= p_u_23 then
		p_u_21.trialRepeatLevel = nil
	end
	local v_u_27 = nil
	v_u_27 = v_u_2.Button(p_u_22, "TrialRepeat", "", 416, 567, 166, 72, function()
		-- upvalues: (copy) p_u_21, (copy) p_u_22, (copy) p_u_23, (ref) v_u_27, (copy) v_u_26, (ref) v_u_1, (ref) v_u_3
		if not p_u_21.busy and p_u_21.ud1TrialPage == p_u_22 then
			if p_u_21.trialRepeatLevel == p_u_23 then
				p_u_21.trialRepeatLevel = nil
			else
				p_u_21.trialRepeatLevel = p_u_23
			end
			local v28 = p_u_21.trialRepeatLevel == p_u_23
			v_u_27.Text = v28 and v_u_26("REPEAT ON", "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179") or v_u_26("REPEAT OFF", "\224\184\155\224\184\180\224\184\148\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179")
			v_u_1.PaintButton(v_u_27, v28 and v_u_3.green or v_u_3.blue)
		end
	end, v_u_3.blue, 18)
	local v29 = p_u_21.trialRepeatLevel == p_u_23
	v_u_27.Text = v29 and v_u_26("REPEAT ON", "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179") or v_u_26("REPEAT OFF", "\224\184\155\224\184\180\224\184\148\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179")
	v_u_1.PaintButton(v_u_27, v29 and v_u_3.green or v_u_3.blue)
end
function v_u_4.countdown(p_u_30, p_u_31, p_u_32, p_u_33, p_u_34) -- name: countdown
	local function v_u_37(p35, p36)
		-- upvalues: (copy) p_u_30
		if p_u_30.gui:GetAttribute("ThaiText") then
			p35 = p36 or p35
		end
		return p35
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_32, (copy) p_u_31, (copy) v_u_37, (copy) p_u_34, (copy) p_u_30, (copy) p_u_33
		for v38 = 5, 1, -1 do
			if not p_u_32() then
				return
			end
			p_u_31.Text = v_u_37("REPEAT IN ", "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179\224\185\131\224\184\153 ") .. v38 .. (p_u_34 or v_u_37("s", " \224\184\167\224\184\180"))
			task.wait(1)
		end
		while p_u_32() and p_u_30.busy do
			p_u_31.Text = v_u_37("WAITING FOR CURRENT REQUEST", "\224\184\163\224\184\173\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\185\128\224\184\170\224\184\163\224\185\135\224\184\136")
			task.wait(0.1)
		end
		if p_u_32() then
			p_u_33()
		end
	end)
end
function v_u_4.result(p_u_39, p_u_40, p_u_41, p_u_42, p_u_43, p_u_44) -- name: result
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1
	local function v_u_47(p45, p46)
		-- upvalues: (copy) p_u_39
		if p_u_39.gui:GetAttribute("ThaiText") then
			p45 = p46 or p45
		end
		return p45
	end
	local v_u_48 = p_u_41:FindFirstChild("ResultTitle", true)
	local v_u_49 = p_u_40.reward
	if p_u_40.partySize then
		if not v_u_49.repeatAt then
			return false
		end
		local v_u_50 = p_u_40.partyHost == p_u_39.p.userId
		local v_u_51 = true
		local v_u_52 = v_u_48.Text
		local function v57() -- name: stop
			-- upvalues: (copy) p_u_39, (copy) p_u_40, (copy) p_u_41, (ref) v_u_51, (copy) v_u_50, (copy) v_u_49, (copy) p_u_43
			local v53
			if p_u_39.riftBattle == p_u_40 then
				v53 = p_u_41.Parent ~= nil
			else
				v53 = false
			end
			if v53 and (not p_u_39.busy and v_u_51) then
				p_u_39:Request(v_u_50 and "RaidDungeonAuto" or "RaidLeave", {
					["room"] = nil,
					["phase"] = "lobby",
					["after"] = nil,
					["value"] = false,
					["room"] = v_u_49.partyRoom,
					["after"] = p_u_40.id
				}, function()
					-- upvalues: (ref) p_u_39, (ref) p_u_40, (ref) p_u_41, (ref) p_u_43
					local v54
					if p_u_39.riftBattle == p_u_40 then
						v54 = p_u_41.Parent ~= nil
					else
						v54 = false
					end
					if v54 then
						p_u_43(true)
					end
				end, function(p55)
					-- upvalues: (ref) p_u_39, (ref) p_u_40, (ref) p_u_41
					local v56
					if p_u_39.riftBattle == p_u_40 then
						v56 = p_u_41.Parent ~= nil
					else
						v56 = false
					end
					if v56 then
						p_u_39:Toast(p55, true)
					end
				end)
			end
		end
		v_u_2.Button(p_u_41, "FinishRift", v_u_47("PARTY", "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137"), 24, 192, 325, 75, function()
			-- upvalues: (copy) p_u_39, (copy) p_u_40, (copy) p_u_41, (copy) p_u_43
			local v58
			if p_u_39.riftBattle == p_u_40 then
				v58 = p_u_41.Parent ~= nil
			else
				v58 = false
			end
			if v58 then
				p_u_43(true)
			end
		end, v_u_3.blue, 22)
		local v_u_59 = v_u_2.Button(p_u_41, "CancelRetry", v_u_50 and v_u_47("STOP REPEAT", "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179") or v_u_47("LEAVE PARTY", "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137"), 360, 192, 334, 75, v57, v_u_3.red, 21)
		task.spawn(function()
			-- upvalues: (copy) p_u_39, (copy) p_u_40, (copy) p_u_41, (copy) v_u_49, (ref) v_u_51, (copy) v_u_59, (copy) v_u_47, (copy) v_u_48, (copy) v_u_52
			while true do
				local v60
				if p_u_39.riftBattle == p_u_40 then
					v60 = p_u_41.Parent ~= nil
				else
					v60 = false
				end
				if not v60 then
					return
				end
				local v61 = p_u_39.raid
				if v61 then
					v61 = p_u_39.raid.party
				end
				local v62 = v_u_49.repeatAt - workspace:GetServerTimeNow()
				local v63 = math.ceil(v62)
				if v61 and (v61.id ~= v_u_49.partyRoom or v61.phase == "lobby" and v61.retryId ~= p_u_40.id) or v63 < -10 then
					v_u_51 = false
					v_u_59.Interactable = false
					v_u_59.Text = v_u_47("STOPPED", "\224\184\171\224\184\162\224\184\184\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167")
					v_u_48.Text = v_u_52
					return
				end
				v_u_48.Text = v63 > 0 and v_u_47("PARTY REPEAT IN ", "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137\224\185\128\224\184\165\224\185\136\224\184\153\224\184\139\224\185\137\224\184\179\224\185\131\224\184\153 ") .. v63 .. v_u_47("s", " \224\184\167\224\184\180") or v_u_47("WAITING FOR PARTY", "\224\184\163\224\184\173\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137")
				task.wait(0.25)
			end
		end)
		return true
	end
	if not p_u_42 then
		p_u_39.trialRepeatLevel = nil
		return false
	end
	local v_u_64
	if p_u_39.trialRepeatLevel == p_u_40.level then
		v_u_64 = v_u_4.keeps(p_u_39, p_u_40)
	else
		v_u_64 = false
	end
	if not (p_u_40.win or v_u_64) then
		p_u_39.trialRepeatLevel = nil
		return false
	end
	local v_u_65 = false
	local function v67() -- name: retry
		-- upvalues: (ref) v_u_65, (copy) p_u_39, (copy) p_u_40, (copy) p_u_41, (copy) p_u_44, (copy) p_u_42
		if not v_u_65 then
			local v66
			if p_u_39.riftBattle == p_u_40 then
				v66 = p_u_41.Parent ~= nil
			else
				v66 = false
			end
			if v66 and not p_u_39.busy then
				v_u_65 = true
				p_u_44(table.clone(p_u_42))
				return
			end
		end
	end
	local v_u_68 = nil
	local v_u_69 = v_u_48.Text
	v_u_2.Button(p_u_41, "FinishRift", v_u_47("DUNGEON", "\224\184\148\224\184\177\224\184\153\224\185\128\224\184\136\224\184\181\224\185\137\224\184\162\224\184\153"), 22, 192, 218, 75, function()
		-- upvalues: (copy) p_u_39, (copy) p_u_40, (copy) p_u_41, (copy) p_u_43
		local v70
		if p_u_39.riftBattle == p_u_40 then
			v70 = p_u_41.Parent ~= nil
		else
			v70 = false
		end
		if v70 then
			p_u_43(true)
		end
	end, v_u_3.blue, 20)
	v_u_2.Button(p_u_41, "FinishShop", v_u_47("RIFT SHOP", "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\163\224\184\173\224\184\162\224\185\129\224\184\162\224\184\129"), 249, 192, 218, 75, function()
		-- upvalues: (copy) p_u_39, (copy) p_u_40, (copy) p_u_41, (copy) p_u_43
		local v71
		if p_u_39.riftBattle == p_u_40 then
			v71 = p_u_41.Parent ~= nil
		else
			v71 = false
		end
		if v71 then
			p_u_43("shop")
		end
	end, v_u_3.purple, 20)
	v_u_68 = v_u_2.Button(p_u_41, "RetrySolo", v_u_64 and v_u_47("STOP REPEAT", "\224\184\171\224\184\162\224\184\184\224\184\148\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179") or v_u_47("PLAY AGAIN", "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135"), 476, 192, 218, 75, function()
		-- upvalues: (ref) v_u_64, (copy) p_u_39, (copy) v_u_48, (copy) v_u_69, (ref) v_u_68, (copy) v_u_47, (ref) v_u_1, (ref) v_u_3, (ref) v_u_65, (copy) p_u_40, (copy) p_u_41, (copy) p_u_44, (copy) p_u_42
		if v_u_64 then
			v_u_64 = false
			p_u_39.trialRepeatLevel = nil
			p_u_39.riftLosses = 0
			v_u_48.Text = v_u_69
			v_u_68.Text = v_u_47("PLAY AGAIN", "\224\185\128\224\184\165\224\185\136\224\184\153\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135")
			v_u_1.PaintButton(v_u_68, v_u_3.green)
		elseif not v_u_65 then
			local v72
			if p_u_39.riftBattle == p_u_40 then
				v72 = p_u_41.Parent ~= nil
			else
				v72 = false
			end
			if v72 then
				if p_u_39.busy then
					return
				end
				v_u_65 = true
				p_u_44(table.clone(p_u_42))
			end
		end
	end, v_u_64 and v_u_3.red or v_u_3.green, 19)
	if v_u_64 then
		v_u_4.countdown(p_u_39, v_u_48, function()
			-- upvalues: (ref) v_u_64, (copy) p_u_39, (copy) p_u_40, (copy) p_u_41
			local v73 = v_u_64
			if v73 then
				if p_u_39.riftBattle == p_u_40 then
					v73 = p_u_41.Parent ~= nil
				else
					v73 = false
				end
				if v73 then
					v73 = p_u_39.trialRepeatLevel == p_u_40.level
				end
			end
			return v73
		end, v67)
	end
	return true
end
return v_u_4
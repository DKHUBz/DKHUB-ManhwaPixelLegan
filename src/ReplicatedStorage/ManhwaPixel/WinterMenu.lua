-- Path : ReplicatedStorage.ManhwaPixel.WinterMenu
local v_u_1 = script.Parent
local v_u_2 = require(v_u_1.GameData)
local v_u_3 = require(v_u_1.Widgets)
local v_u_4 = require(v_u_1.MenuKit)
local v_u_5 = require(v_u_1.WinterState)
local v_u_6 = require(v_u_1.WinterCatalog)
local v_u_7 = {}
local v_u_8 = require(v_u_1.LootNotices)
local v_u_9 = require(v_u_1.WinterStyle)
local function v_u_11(p10) -- name: rgb
	return Color3.fromHex(p10)
end
local v_u_12 = Color3.fromHex("12223C")
local v_u_13 = Color3.fromHex("08152C")
local v_u_14 = Color3.fromHex("8AFAEE")
local v_u_15 = Color3.fromHex("137368")
local v_u_16 = Color3.fromHex("B13750")
local v_u_17 = Color3.fromHex("FFCE74")
local v_u_18 = Color3.fromHex("FBFBFF")
local v_u_19 = Color3.fromHex("2E5A8A")
local v_u_20 = Color3.fromHex("AEC4DC")
local function v_u_29(p21, p22, p23, p24, p25, p26, p27) -- name: panel
	-- upvalues: (copy) v_u_3, (copy) v_u_13, (copy) v_u_14, (copy) v_u_11
	local v28 = v_u_3.Frame(p21, p22, p23, p24, p25, p26, p27 or v_u_13)
	v_u_3.Frame(v28, "Light", 0, 0, p25, 3, (p27 or v_u_13):Lerp(v_u_14, 0.17))
	v_u_3.Frame(v28, "Shade", 0, p26 - 4, p25, 4, v_u_11("071127"))
	return v28
end
local function v_u_36(p30, p31, p32, p33, p34) -- name: platform
	-- upvalues: (copy) v_u_6
	local v35 = Instance.new("ImageLabel")
	v35.Name = "Platform"
	v35.Image = v_u_6.sheets[1]
	v35.ScaleType = Enum.ScaleType.Crop
	v35.BackgroundTransparency = 1
	v35.Position = UDim2.fromOffset(p31, p32)
	v35.Size = UDim2.fromOffset(p33, p34)
	v35.ZIndex = p30.ZIndex + 1
	v35.Parent = p30
	return v35
end
local v_u_37 = {
	["host"] = { "HOST CLOSED THE ROOM", "\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\155\224\184\180\224\184\148\224\184\171\224\185\137\224\184\173\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167" },
	["left"] = { "HOST LEFT THE GAME", "\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\185\128\224\184\129\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167" },
	["quiet"] = { "ROOM CLOSED / NO RESPONSE", "\224\184\155\224\184\180\224\184\148\224\184\171\224\185\137\224\184\173\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167\224\185\128\224\184\158\224\184\163\224\184\178\224\184\176\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\129\224\184\178\224\184\163\224\184\149\224\184\173\224\184\154\224\184\170\224\184\153\224\184\173\224\184\135" },
	["event"] = { "LAST TRAIN CLOSED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" }
}
local function v_u_40(p38, p39) -- name: lobby
	-- upvalues: (copy) v_u_7, (copy) v_u_37
	if p38.riftBattle or (not p38.trainLobby or p38.modalPage ~= "winter") then
		return
	elseif p39.closed then
		p38.trainLobby = nil
		v_u_7.Open(p38, 2)
		p38:Toast((v_u_37[p39.closed] or v_u_37.host)[p38.gui:GetAttribute("ThaiText") and 2 or 1], true)
	else
		v_u_7.Open(p38, 5, p39)
	end
end
function v_u_7.listen(p_u_41) -- name: listen
	-- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_1, (copy) v_u_40
	if not p_u_41.trainListener then
		task.spawn(function()
			-- upvalues: (ref) v_u_6, (copy) p_u_41
			local v42 = game:GetService("ContentProvider")
			for _, v43 in ipairs(v_u_6.sheets) do
				if not p_u_41.gui.Parent then
					break
				end
				local v44 = v42.PreloadAsync
				pcall(v44, v42, { v43 })
				task.wait(0.15)
			end
		end)
		v_u_9.chat()
		local v45 = v_u_1:WaitForChild("RiftStream", 10)
		if v45 then
			p_u_41.trainListener = v45.OnClientEvent:Connect(function(p46)
				-- upvalues: (copy) p_u_41, (ref) v_u_1, (ref) v_u_40
				if p46.joinTrain then
					p_u_41.trainAuto = nil
					local v47 = p_u_41
					local v48 = p46.joinTrain
					if not v47.riftBattle then
						require(v_u_1.UD1TrialMenu).Fight(v47, v48)
					end
				else
					if p46.trainRoom then
						v_u_40(p_u_41, p46.trainRoom)
					end
					return
				end
			end)
			p_u_41.gui.Destroying:Once(function()
				-- upvalues: (copy) p_u_41
				p_u_41.trainListener:Disconnect()
			end)
		end
	end
end
function v_u_7.Open(p_u_49, p50, p_u_51, p52) -- name: Open
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_7, (copy) v_u_1, (copy) v_u_4, (copy) v_u_6, (copy) v_u_17, (copy) v_u_3, (copy) v_u_14, (copy) v_u_11, (copy) v_u_16, (copy) v_u_19, (copy) v_u_15, (copy) v_u_8, (copy) v_u_29, (copy) v_u_13, (copy) v_u_18, (copy) v_u_20, (copy) v_u_36, (copy) v_u_9, (copy) v_u_12
	if not v_u_2.Winter or p_u_49.riftBattle and p50 == 5 then
		return
	end
	local v_u_53 = p_u_49.riftBattle and not p50 and 4 or p50
	if p_u_51 and (p_u_51.group and v_u_5.levels[p_u_51.tier]) then
		p_u_49.winterTier = p_u_51.tier
	end
	if not (v_u_53 or p_u_49.busy) then
		p_u_49:Request("Sync", {}, function()
			-- upvalues: (copy) p_u_49, (ref) v_u_7
			if not p_u_49.riftBattle then
				v_u_7.Open(p_u_49, 1)
			end
		end)
		return
	end
	local v_u_54 = p_u_49.p
	local v55 = v_u_2.SummonNow()
	local v_u_56 = v_u_5.day(v55)
	local v_u_57 = v_u_54.winter26
	if not v_u_57 then
		p_u_49:Request("Winter", {
			["op"] = "refresh"
		}, function()
			-- upvalues: (copy) p_u_49, (ref) v_u_7, (ref) v_u_53
			if p_u_49.p.winter26 then
				v_u_7.Open(p_u_49, v_u_53)
			end
		end)
		return
	end
	local v_u_58 = v_u_53 or 1
	local v_u_59 = p_u_49.gui:GetAttribute("ThaiText")
	local v_u_60 = {}
	p_u_49.trainVisit = v_u_60
	local function v_u_69(p_u_61, p62, p63) -- name: call
		-- upvalues: (copy) p_u_49, (copy) v_u_59, (copy) v_u_57, (copy) v_u_60, (ref) v_u_1, (ref) v_u_7, (ref) v_u_58
		if p_u_49.busy then
			p_u_49:Toast(v_u_59 and "\224\184\163\224\184\173\224\184\132\224\184\179\224\184\170\224\184\177\224\185\136\224\184\135\224\184\129\224\185\136\224\184\173\224\184\153\224\184\171\224\184\153\224\185\137\224\184\178\224\184\170\224\184\177\224\184\129\224\184\132\224\184\163\224\184\185\224\185\136" or "PLEASE WAIT FOR YOUR CURRENT REQUEST", true)
		else
			local v_u_64 = p_u_49.overlay
			local v_u_65 = p_u_49.riftBattle
			p_u_49:Request("Winter", {
				["op"] = p_u_61,
				["index"] = p62,
				["serial"] = v_u_57.serial or 0,
				["ten"] = p63,
				["all"] = p63
			}, function(p66)
				-- upvalues: (copy) v_u_64, (ref) p_u_49, (copy) v_u_65, (ref) v_u_60, (copy) p_u_61, (ref) v_u_1, (ref) v_u_7, (ref) v_u_58, (ref) v_u_59
				if v_u_64 == p_u_49.overlay and (v_u_65 == p_u_49.riftBattle and p_u_49.trainVisit == v_u_60) then
					if p_u_61 == "hatch" then
						require(v_u_1.UD1Eggs).reveal(p_u_49, "winter", p66)
					else
						v_u_7.Open(p_u_49, v_u_58, nil, not p66 or v_u_59 and p66.th or p66.message)
					end
				else
					return
				end
			end, function(p67)
				-- upvalues: (ref) v_u_1, (ref) p_u_49, (copy) v_u_64, (copy) v_u_65, (ref) v_u_60, (ref) v_u_7, (ref) v_u_58
				require(v_u_1.UD1Eggs).onError(p_u_49, p67, function()
					-- upvalues: (ref) v_u_64, (ref) p_u_49, (ref) v_u_65, (ref) v_u_60
					local v68
					if v_u_64 == p_u_49.overlay and v_u_65 == p_u_49.riftBattle then
						v68 = p_u_49.trainVisit == v_u_60
					else
						v68 = false
					end
					return v68
				end, function()
					-- upvalues: (ref) v_u_7, (ref) p_u_49, (ref) v_u_58
					v_u_7.Open(p_u_49, v_u_58)
				end)
			end)
		end
	end
	local function v_u_76(p_u_70, p71) -- name: party
		-- upvalues: (copy) p_u_49, (ref) v_u_1, (ref) v_u_7
		if not (p_u_49.busy or p_u_49.riftBattle) then
			p_u_49:Request("WinterRoom", {
				["op"] = p_u_70,
				["tier"] = p_u_49.winterTier or 1,
				["host"] = p71
			}, function(p72)
				-- upvalues: (copy) p_u_70, (ref) p_u_49, (ref) v_u_1, (ref) v_u_7
				if p_u_70 ~= "solo" then
					p_u_49.trainAuto = nil
				end
				if p72.packet then
					local v73 = p_u_49
					local v74 = p72.packet
					if not v73.riftBattle then
						require(v_u_1.UD1TrialMenu).Fight(v73, v74)
					end
				elseif p_u_70 == "leave" then
					v_u_7.Open(p_u_49, 2)
				else
					v_u_7.Open(p_u_49, 5, p72)
				end
			end, function(p75)
				-- upvalues: (ref) p_u_49
				p_u_49:Toast(p75, true)
			end)
		end
	end
	local v_u_77 = nil
	local function v79() -- name: back
		-- upvalues: (copy) p_u_49, (ref) v_u_77, (copy) v_u_76, (ref) v_u_7
		if p_u_49.overlay and (v_u_77 and v_u_77:IsDescendantOf(p_u_49.overlay)) then
			local v78 = v_u_77:GetAttribute("TrainPage")
			if v78 == 5 and p_u_49.trainLobby == v_u_77 then
				v_u_76("leave")
				return
			elseif v78 == 5 then
				v_u_7.Open(p_u_49, 2)
				return
			elseif v78 == 8 then
				v_u_7.Open(p_u_49, 3)
			elseif v78 ~= 1 then
				v_u_7.Open(p_u_49, 1)
			end
		else
			return
		end
	end
	v_u_77 = v_u_4.Page(p_u_49, v_u_59 and "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162" or "LAST TRAIN", 1080, 592, v79)
	p_u_49.modalPage = "winter"
	v_u_77:SetAttribute("TrainPage", v_u_58)
	v_u_77.NavBack.Visible = v_u_58 ~= 1
	if v_u_58 ~= 3 and (not p_u_49.trainStockWarm and v_u_6.sheets[5]) then
		p_u_49.trainStockWarm = true
		task.spawn(function()
			-- upvalues: (ref) v_u_6
			local v80 = game:GetService("ContentProvider")
			local v81 = v80.PreloadAsync
			local v82 = { v_u_6.sheets[5] }
			pcall(v81, v80, v82)
		end)
	end
	if v_u_58 == 5 and (p_u_51 and p_u_51.group) then
		if p_u_49.trainLobby ~= v_u_77 then
			local v_u_83 = {}
			p_u_49.trainLobby = v_u_77
			p_u_49.trainLobbySession = v_u_83
			task.spawn(function()
				-- upvalues: (copy) p_u_49, (ref) v_u_77, (copy) v_u_83, (ref) v_u_1
				while true do
					local v84
					if p_u_49.trainLobby == v_u_77 then
						v84 = p_u_49.trainLobbySession == v_u_83
					else
						v84 = false
					end
					if not (v84 and v_u_77.Parent) then
						return
					end
					v_u_1.State:FireServer("TrainRoom")
					task.wait(20)
				end
			end)
			v_u_77.Destroying:Once(function()
				-- upvalues: (copy) p_u_49, (ref) v_u_77, (copy) v_u_83
				local v85
				if p_u_49.trainLobby == v_u_77 then
					v85 = p_u_49.trainLobbySession == v_u_83
				else
					v85 = false
				end
				if v85 then
					task.delay(0.2, function()
						-- upvalues: (ref) p_u_49, (ref) v_u_77, (ref) v_u_83
						while true do
							local v86
							if p_u_49.trainLobby == v_u_77 then
								v86 = p_u_49.trainLobbySession == v_u_83
							else
								v86 = false
							end
							if not (v86 and (p_u_49.busy and p_u_49.gui.Parent)) then
								local v87
								if p_u_49.trainLobby == v_u_77 then
									v87 = p_u_49.trainLobbySession == v_u_83
								else
									v87 = false
								end
								if v87 then
									p_u_49.trainLobby = nil
									p_u_49.trainLobbySession = nil
									if not p_u_49.riftBattle and p_u_49.gui.Parent then
										p_u_49:Request("WinterRoom", {
											["op"] = "leave"
										})
									end
								end
								return
							end
							task.wait(0.2)
						end
					end)
				end
			end)
		end
	else
		p_u_49.trainLobby = nil
		p_u_49.trainLobbySession = nil
	end
	local v_u_88 = v_u_56 and v_u_57.days[tostring(v_u_56)] or {
		["seals"] = 0,
		["q"] = nil,
		["story"] = 0,
		["q"] = {
			0,
			0,
			0,
			0,
			0,
			0
		}
	}
	local v89, v_u_90 = v_u_5.clock(v55)
	local v_u_91 = v89 < v_u_5.opens
	local v_u_92 = v_u_91 and v_u_5.opens or (v_u_56 and v_u_5.closes or v_u_5.shopEnd)
	local v93 = v_u_92 - v89
	local v94 = math.max(0, v93)
	local v95 = string.format
	local v96 = v94 / 86400
	local v97 = math.floor(v96)
	local v98 = v94 / 3600
	local v_u_99 = v95(v_u_59 and "%d \224\184\167\224\184\177\224\184\153 %02d \224\184\138\224\184\161." or "%dd %02dh", v97, math.floor(v98) % 24)
	local v_u_100
	if v89 < v_u_5.shopEnd then
		v_u_100 = v_u_5.opens <= v89
	else
		v_u_100 = false
	end
	local function v_u_105(p101, p102) -- name: why
		-- upvalues: (ref) v_u_77, (copy) p_u_49, (copy) v_u_59, (ref) v_u_17
		local v103 = v_u_77:FindFirstChild("TrainInfo", true)
		if v103 then
			if v_u_59 then
				p101 = p102 or p101
			end
			v103.Text = p101
			v103.TextColor3 = v_u_17
			v103.TextTransparency = 0.8
			game:GetService("TweenService"):Create(v103, TweenInfo.new(0.3), {
				["TextTransparency"] = 0
			}):Play()
		else
			local v104 = p_u_49
			if v_u_59 then
				p101 = p102 or p101
			end
			v104:Toast(p101, true)
		end
	end
	local v_u_106 = v_u_57.uniform or v_u_57.scarf or (v_u_57.badge or v_u_57.aurora or (v_u_57.color or v_u_57.decor))
	local v107 = v_u_57.color and not v_u_57.hide and ({ v_u_14, v_u_17, v_u_11("FF94AB") })[v_u_57.color] or v_u_14
	local v_u_108 = v_u_58
	local v109 = v_u_77
	for v_u_110, v111 in ipairs({
		v_u_59 and "\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181" or "STATION",
		v_u_59 and "\224\185\128\224\184\163\224\184\148" or "RAID",
		v_u_59 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\132\224\185\137\224\184\178" or "SHOP",
		v_u_59 and "\224\184\130\224\184\173\224\184\135\224\184\170\224\184\176\224\184\170\224\184\161" or "LOCKER"
	}) do
		local v112 = "WinterTab" .. v_u_110
		local v113 = 22 + (v_u_110 - 1) * 164
		local function v115()
			-- upvalues: (ref) v_u_108, (copy) p_u_51, (copy) v_u_76, (copy) v_u_110, (ref) v_u_7, (copy) p_u_49
			if v_u_108 == 5 and (p_u_51 and p_u_51.group) then
				v_u_76("leave")
			else
				local v114 = v_u_110
				v_u_7.Open(p_u_49, v114)
			end
		end
		local v116 = (v_u_108 == v_u_110 or v_u_108 == 5 and v_u_110 == 2) and v_u_16 or v_u_19
		v_u_4.Button(v109, v112, v111, v113, 51, 156, 51, v115, v116 or v_u_15, 19)
	end
	v_u_8.Bind(p_u_49, v109:FindFirstChild("WinterTab4"), "winterLocker", 18, -9, 9)
	local v117 = v_u_29(v109, "Wallet", 681, 50, 377, 54, v_u_13)
	local v118 = (v_u_59 and "\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\171\224\184\180\224\184\161\224\184\176  " or "SNOW  ") .. v_u_3.Integer(v_u_57.balance)
	local v119 = v_u_14
	v_u_4.Text(v117, "Available", v118, 2, 3, 179, 45, 17, v119 or v_u_18, Enum.TextXAlignment.Center)
	local v120 = (v_u_59 and "\224\184\170\224\184\176\224\184\170\224\184\161  " or "TOTAL  ") .. v_u_3.Integer(v_u_57.earned)
	local v121 = v_u_17
	v_u_4.Text(v117, "Earned", v120, 183, 3, 191, 45, 17, v121 or v_u_18, Enum.TextXAlignment.Center)
	local v123 = require(script.Parent.UD1Locale).message(p_u_49, p52) or (function() -- name: status
		-- upvalues: (copy) v_u_91, (copy) v_u_59, (copy) v_u_99, (copy) v_u_56, (copy) v_u_100, (copy) v_u_90, (copy) v_u_88, (copy) v_u_57
		if v_u_91 then
			return (v_u_59 and "\224\185\128\224\184\155\224\184\180\224\184\148\224\185\131\224\184\153\224\184\173\224\184\181\224\184\129 " or "OPENS IN ") .. v_u_99
		end
		if v_u_56 then
			return (v_u_90 and (v_u_59 and "\224\184\163\224\184\173\224\184\154\224\184\151\224\184\148\224\184\170\224\184\173\224\184\154" or "STUDIO PREVIEW") or (v_u_59 and "\224\184\167\224\184\177\224\184\153\224\184\151\224\184\181\224\185\136 " or "DAY ") .. v_u_56 .. "/14") .. " / " .. v_u_99 .. "  \226\128\162  " .. (v_u_56 == 1 and (v_u_59 and "\224\184\163\224\184\181\224\185\128\224\184\139\224\185\135\224\184\149 25 \224\184\152.\224\184\132. 18.00 \224\184\153. \224\185\132\224\184\151\224\184\162" or "RESET DEC 25, 18:00 TH") or (v_u_56 == 14 and (v_u_59 and "\224\184\170\224\184\180\224\185\137\224\184\153\224\184\170\224\184\184\224\184\148 7 \224\184\161.\224\184\132. 18.00 \224\184\153. \224\185\132\224\184\151\224\184\162" or "ENDS JAN 7, 18:00 TH") or (v_u_59 and "\224\184\163\224\184\181\224\185\128\224\184\139\224\185\135\224\184\149 18.00 \224\184\153. \224\185\132\224\184\151\224\184\162" or "RESET 18:00 TH"))) .. "  \226\128\162  " .. (v_u_59 and "\224\184\149\224\184\163\224\184\178\224\184\167\224\184\177\224\184\153\224\184\153\224\184\181\224\185\137 " or "DAILY STAMPS ") .. v_u_88.seals .. "/30  \226\128\162  " .. (v_u_59 and "\224\184\170\224\184\176\224\184\170\224\184\161 " or "TOTAL ") .. v_u_57.total .. "/420"
		end
		local v122 = v_u_100 and (v_u_59 and "\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\184\163\224\185\137\224\184\178\224\184\153  /  " or "SHOP ONLY  /  ") .. v_u_99
		if not v122 then
			if v_u_59 then
				return "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167"
			end
			v122 = "CLOSED"
		end
		return v122
	end)()
	local v124 = v_u_108 == 3 and not p52 and (v_u_59 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\155\224\184\180\224\184\148 10 \224\184\161.\224\184\132. \224\185\128\224\184\167\224\184\165\224\184\178 18.00 \224\184\153.  \226\128\162  10 \224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\185\129\224\184\165\224\184\129 1 \224\185\129\224\184\163\224\185\136  \226\128\162  \224\185\128\224\184\168\224\184\169\224\185\132\224\184\161\224\185\136\224\184\150\224\184\182\224\184\135 10 \224\184\171\224\184\161\224\184\148\224\184\173\224\184\178\224\184\162\224\184\184" or "SHOP CLOSES JAN 10, 18:00 TH   /   10 SNOW \226\134\146 1 ORE   /   LEFTOVER <10 EXPIRES") or v123
	local v125 = v_u_108 == 4 and not p52 and (v_u_59 and "1 \224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\185\132\224\184\148\224\185\137 1 \224\184\136\224\184\178\224\184\129 2 \224\184\138\224\184\180\224\185\137\224\184\153\224\185\131\224\184\153\224\184\163\224\184\176\224\184\148\224\184\177\224\184\154\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\129\224\184\177\224\184\153 \226\128\162 \224\184\163\224\184\177\224\184\154\224\184\149\224\184\163\224\184\178\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\184\138\224\184\153\224\184\176\224\185\128\224\184\163\224\184\148" or "1 PICK = 1 OF THE TWO ITEMS IN THAT TIER   /   EARN STAMPS IN RAIDS") or v124
	local v126 = p52 and v_u_17 or v_u_20
	local v_u_127 = v_u_4.Text(v109, "TrainInfo", v125, 20, 541, 1040, 38, 16, v126 or v_u_18, Enum.TextXAlignment.Center)
	if v_u_108 <= 4 and (not v_u_90 and v89 < v_u_5.shopEnd) then
		if v_u_56 then
			v_u_92 = v_u_5.resetAt(v_u_56) or v_u_92
		end
		local v_u_128 = p_u_49.overlay
		local v_u_129 = nil
		local function v_u_131() -- name: refresh
			-- upvalues: (ref) v_u_129, (copy) v_u_127, (copy) p_u_49, (copy) v_u_128, (copy) v_u_92, (ref) v_u_2, (copy) v_u_131, (ref) v_u_7, (ref) v_u_108
			v_u_129 = nil
			if v_u_127.Parent and (p_u_49.overlay == v_u_128 and p_u_49.modalPage == "winter") then
				local v130 = v_u_92 - v_u_2.SummonNow()
				if p_u_49.busy or v130 > 0 then
					v_u_129 = task.delay(math.max(0.5, v130), v_u_131)
				else
					v_u_7.Open(p_u_49, v_u_108)
				end
			else
				return
			end
		end
		local v132 = task.delay
		local v133 = v_u_92 - v89 + 0.1
		v_u_129 = v132(math.max(0.1, v133), v_u_131)
		v_u_127.Destroying:Once(function()
			-- upvalues: (ref) v_u_129
			if v_u_129 then
				task.cancel(v_u_129)
				v_u_129 = nil
			end
		end)
	end
	if v_u_108 == 1 then
		local v134 = v_u_36(v109, 22, 114, 584, 258)
		local v135 = v_u_29(v134, "PlatformClock", 10, 10, 273, 49, v_u_13)
		v135.ZIndex = v134.ZIndex + 2
		v_u_4.Text(v135, "Time", v_u_59 and "\224\184\130\224\184\154\224\184\167\224\184\153\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\135\224\184\132\224\184\183\224\184\153" or "MIDNIGHT EXPRESS", 4, 0, 265, 47, 17, v107 or v_u_18, Enum.TextXAlignment.Center)
		local v136 = v_u_57.earned / 1200
		local v137 = math.floor(v136)
		for v138 = math.min(7, v137) + 1, 7 do
			local v139 = (v138 - 1) * 32 + 22
			v_u_6.art(v134, "Prize" .. 12, 4, 12, v139, 212, 34)
		end
		v_u_9.outfit(v_u_6.art(v134, "YunSeo", 3, (v_u_57.hide or not v_u_57.uniform) and 1 or 5, 346, 21, 224, 224), v_u_57)
		local v140 = v_u_29(v109, "JobBoard", 618, 114, 440, 258, v_u_12)
		local v141 = v_u_17
		v_u_4.Text(v140, "Today", v_u_59 and "\224\184\170\224\185\136\224\184\135\224\184\158\224\184\177\224\184\170\224\184\148\224\184\184\224\184\155\224\184\163\224\184\176\224\184\136\224\184\179\224\184\167\224\184\177\224\184\153" or "DAILY DELIVERY", 10, 6, 420, 34, 20, v141 or v_u_18, Enum.TextXAlignment.Center)
		for v142, v143 in ipairs({
			v_u_59 and "\224\184\163\224\184\177\224\184\154\224\184\158\224\184\177\224\184\170\224\184\148\224\184\184" or "Check in",
			v_u_59 and "\224\184\156\224\185\136\224\184\178\224\184\153\224\185\128\224\184\167\224\184\159" or "Clear waves",
			v_u_59 and "\224\184\129\224\184\179\224\184\136\224\184\177\224\184\148\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185" or "Defeat foes",
			v_u_59 and "\224\185\131\224\184\138\224\185\137\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180" or "Cast ults",
			v_u_59 and "\224\184\138\224\184\153\224\184\176\224\185\128\224\184\163\224\184\148 / \224\185\128\224\184\153\224\184\183\224\185\137\224\184\173\224\185\128\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135 3 \224\184\148\224\185\136\224\184\178\224\184\153" or "Win or 3 story clears",
			v_u_59 and "\224\184\132\224\184\163\224\184\154\224\184\151\224\184\184\224\184\129\224\184\160\224\184\178\224\184\163\224\184\129\224\184\180\224\184\136" or "All missions"
		}) do
			local v144 = v_u_88.q[v142] >= v_u_5.need[v142]
			local v145 = 41 + (v142 - 1) * 34
			if v142 % 2 == 1 then
				v_u_3.Frame(v140, "Stripe", 5, v145, 430, 34, v_u_13)
			end
			local v146 = "Job" .. v142
			local v147 = v144 and v_u_14 or v_u_18
			v_u_4.Text(v140, v146, v143, 3, v145, 220, 34, 16, v147 or v_u_18, Enum.TextXAlignment.Center)
			local v148 = "Count" .. v142
			local v149 = v142 == 5 and not v144 and v_u_88.story .. "/3" or v_u_88.q[v142] .. "/" .. v_u_5.need[v142]
			local v150 = v144 and v_u_14 or v_u_20
			v_u_4.Text(v140, v148, v149, 228, v145, 115, 34, 16, v150 or v_u_18, Enum.TextXAlignment.Center)
			local v151 = "Gain" .. v142
			local v152 = "+" .. v_u_5.award[v142]
			local v153 = v144 and v_u_14 or v_u_17
			v_u_4.Text(v140, v151, v152, 343, v145, 92, 34, 16, v153 or v_u_18, Enum.TextXAlignment.Center)
		end
		for v154, v155 in ipairs(v_u_5.goals) do
			local v156 = v155 <= v_u_57.earned
			local v157 = 22 + (v154 - 1) * 130
			local v158 = v_u_29(v109, "Stop" .. v154, v157, 381, 125, 92, v156 and v_u_15 or v_u_13)
			local v159 = ({
				v_u_59 and "\224\185\132\224\184\130\224\185\136" or "EGG",
				v_u_59 and "\224\184\129\224\184\163\224\184\173\224\184\154" or "FRAME",
				v_u_59 and "\224\184\162\224\184\184\224\184\153\224\184\139\224\184\173" or "YUN-SEO",
				v_u_59 and "\224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141" or "MEDAL",
				v_u_59 and "\224\185\132\224\184\130\224\185\136" or "EGG",
				v_u_59 and "\224\184\170\224\184\179\224\185\128\224\184\153\224\184\178" or "COPY",
				v_u_59 and "\224\184\138\224\184\184\224\184\148" or "UNIFORM",
				v_u_59 and "\224\185\130\224\184\154\224\184\153\224\184\177\224\184\170" or "BONUS"
			})[v154]
			local v160 = v156 and v_u_14 or v_u_18
			v_u_4.Text(v158, "StopName", v159, 2, 6, 121, 31, 15, v160 or v_u_18, Enum.TextXAlignment.Center)
			local v161 = tostring(v155)
			local v162 = v_u_17
			v_u_4.Text(v158, "Goal", v161, 2, 38, 121, 31, 15, v162 or v_u_18, Enum.TextXAlignment.Center)
			local v163 = v_u_3.Frame
			local v164 = (v_u_57.earned - (v_u_5.goals[v154 - 1] or 0)) / (v155 - (v_u_5.goals[v154 - 1] or 0))
			local v165 = math.clamp(v164, 0, 1) * 113
			v163(v158, "Track", 6, 73, math.floor(v165), 7, v107)
		end
		local function v166()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 6)
		end
		local v167 = v_u_19
		v_u_4.Button(v109, "TrainRoute", v_u_59 and "\224\184\148\224\184\185\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165" or "REWARDS", 22, 482, 300, 54, v166, v167 or v_u_15, 18)
		local function v169()
			-- upvalues: (copy) v_u_56, (ref) v_u_7, (copy) p_u_49
			local v168 = v_u_56 and 2 or 4
			v_u_7.Open(p_u_49, v168)
		end
		local v170 = v_u_15
		v_u_4.Button(v109, "TrainFight", v_u_56 and (v_u_59 and "\224\185\128\224\184\163\224\184\148\224\184\129\224\184\167\224\184\178\224\184\135\224\184\129\224\184\165" or "RAID  /  JONG") or (v_u_59 and "\224\185\128\224\184\155\224\184\180\224\184\148\224\184\130\224\184\173\224\184\135\224\184\170\224\184\176\224\184\170\224\184\161" or "LOCKER"), 332, 482, 726, 54, v169, v170 or v_u_15, 21)
		return
	elseif v_u_108 == 2 then
		if not p_u_49.trainBattleWarm then
			p_u_49.trainBattleWarm = true
			task.delay(0.12, function()
				-- upvalues: (copy) p_u_49, (ref) v_u_1
				if p_u_49.gui.Parent and p_u_49.p then
					require(v_u_1.UD1TrialMenu)
					require(v_u_1.UD1RiftSound).warm()
					require(v_u_1.UD1RiftParty).warm(p_u_49.p)
				end
			end)
		end
		local v171 = p_u_49.winterTier or 1
		local v172 = v_u_5.levels[v171]
		local v173 = 1044 / #v_u_5.tierOrder - 8
		for v174, v_u_175 in ipairs(v_u_5.tierOrder) do
			local v176 = "WinterTier" .. v_u_175
			local v177 = v_u_5.tierName(v_u_175, v_u_59)
			local v178 = 22 + (v174 - 1) * (v173 + 8)
			local function v179()
				-- upvalues: (copy) p_u_49, (copy) v_u_175, (ref) v_u_7
				p_u_49.winterTier = v_u_175
				v_u_7.Open(p_u_49, 2)
			end
			local v180 = v171 == v_u_175 and v_u_16 or v_u_19
			v_u_4.Button(v109, v176, v177, v178, 114, v173, 49, v179, v180 or v_u_15, 19)
		end
		local v181 = v_u_36(v109, 22, 172, 464, 264)
		local v182
		if v_u_56 then
			v182 = v171 ~= 1
		else
			v182 = v_u_56
		end
		local v183 = v182 and 219 or 254
		local v184 = v183 * 284 / 254
		local v185 = math.round(v184)
		local v186 = v_u_6.art
		local v187 = v171 == 3 and 4 or 1
		local v188 = (464 - v185) / 2
		v186(v181, "Jong", 2, v187, math.floor(v188), 2, v185, v183)
		if v182 then
			local v189 = v_u_5.dailyOre(v_u_88, v171)
			local v190, v191, v192
			if v189 > 0 then
				v190 = "HARD+ FIRST WIN TODAY +" .. v189 .. " ORE"
				local v193 = "\224\184\162\224\184\178\224\184\129\224\184\130\224\184\182\224\185\137\224\184\153\224\185\132\224\184\155 \226\128\162 \224\184\138\224\184\153\224\184\176\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\184\167\224\184\177\224\184\153\224\184\153\224\184\181\224\185\137 +" .. v189 .. " \224\185\129\224\184\163\224\185\136"
				if v_u_59 then
					v190 = v193 or v190
				end
				if v190 then
					v191 = v_u_29(v181, "Challenge", 0, 222, 464, 42, v_u_12)
					v192 = v189 > 0 and v_u_17 or v_u_20
					v_u_4.Text(v191, "ChallengeOre", v190, 5, 2, 454, 37, 16, v192 or v_u_18, Enum.TextXAlignment.Center)
				else
					v190 = v_u_88.challengePaid and (v_u_59 and "\224\184\162\224\184\178\224\184\129\224\184\130\224\184\182\224\185\137\224\184\153\224\185\132\224\184\155 \226\128\162 \224\184\163\224\184\177\224\184\154\224\185\129\224\184\163\224\185\136\224\184\163\224\184\178\224\184\162\224\184\167\224\184\177\224\184\153\224\185\129\224\184\165\224\185\137\224\184\167" or "HARD+ DAILY CLAIMED") or (v_u_59 and "\224\184\149\224\184\163\224\184\178\224\184\132\224\184\163\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167 \226\128\162 \224\184\162\224\184\177\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\185\132\224\184\148\224\185\137" or "STAMP LIMIT \226\128\162 GEAR STILL DROPS")
					v191 = v_u_29(v181, "Challenge", 0, 222, 464, 42, v_u_12)
					v192 = v189 > 0 and v_u_17 or v_u_20
					v_u_4.Text(v191, "ChallengeOre", v190, 5, 2, 454, 37, 16, v192 or v_u_18, Enum.TextXAlignment.Center)
				end
			else
				v190 = v_u_88.challengePaid and (v_u_59 and "\224\184\162\224\184\178\224\184\129\224\184\130\224\184\182\224\185\137\224\184\153\224\185\132\224\184\155 \226\128\162 \224\184\163\224\184\177\224\184\154\224\185\129\224\184\163\224\185\136\224\184\163\224\184\178\224\184\162\224\184\167\224\184\177\224\184\153\224\185\129\224\184\165\224\185\137\224\184\167" or "HARD+ DAILY CLAIMED") or (v_u_59 and "\224\184\149\224\184\163\224\184\178\224\184\132\224\184\163\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167 \226\128\162 \224\184\162\224\184\177\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\185\132\224\184\148\224\185\137" or "STAMP LIMIT \226\128\162 GEAR STILL DROPS")
				v191 = v_u_29(v181, "Challenge", 0, 222, 464, 42, v_u_12)
				v192 = v189 > 0 and v_u_17 or v_u_20
				v_u_4.Text(v191, "ChallengeOre", v190, 5, 2, 454, 37, 16, v192 or v_u_18, Enum.TextXAlignment.Center)
			end
		end
		local v194 = v_u_29(v109, "Departure", 496, 172, 562, 264, v_u_12)
		local v195, v196, v197 = v_u_5.raidRewards(v_u_88, v171)
		if not v_u_56 then
			p_u_49.trainAuto = nil
			v195 = 0
			v196 = 0
			v197 = 0
		end
		local v198 = v_u_14
		local v199 = "Rule" .. 5
		v_u_4.Text(v194, v199, v_u_59 and "\224\184\136\224\184\135 \224\184\129\224\184\167\224\184\178\224\184\135\224\184\129\224\184\165\224\184\152\224\184\178\224\184\149\224\184\184\224\184\153\224\185\137\224\184\179   \226\128\162   \224\185\131\224\184\138\224\185\137\224\184\152\224\184\163\224\184\163\224\184\161\224\184\138\224\184\178\224\184\149\224\184\180" or "JONG   /   WATER   \226\128\162   USE NATURE", 6, 5, 550, 31, 19, v198 or v_u_18, Enum.TextXAlignment.Center)
		local v200 = (v_u_59 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 " or "HP ") .. v_u_3.Integer(v172[3]) .. (v_u_59 and "   /   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 " or "   /   ATK ") .. v172[4] .. "   /   " .. (v_u_59 and "\224\185\129\224\184\153\224\184\176\224\184\153\224\184\179 " or "REC ") .. v_u_3.Number(v172[2])
		local v201 = v_u_18
		local v202 = "Rule" .. 36
		v_u_4.Text(v194, v202, v200, 6, 36, 550, 31, 17, v201 or v_u_18, Enum.TextXAlignment.Center)
		local v203 = v_u_17
		local v204 = "Rule" .. 67
		v_u_4.Text(v194, v204, v_u_59 and "65%   \224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136\224\185\131\224\184\153 9 \224\184\167\224\184\180 \224\185\132\224\184\161\224\185\136\224\184\151\224\184\177\224\184\153\224\185\130\224\184\148\224\184\153\224\184\129\224\184\163\224\184\176\224\185\129\224\184\151\224\184\129\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161" or "65%   Break the shield in 9s or take a hit", 6, 67, 550, 31, 16, v203 or v_u_18, Enum.TextXAlignment.Center)
		local v205, v206 = Color3.fromHex("FFA9AD")
		local v207 = "Rule" .. 98
		v_u_4.Text(v194, v207, v_u_59 and "25%   \224\184\170\224\184\177\224\184\141\224\184\141\224\184\178\224\184\147\224\185\129\224\184\148\224\184\135   /   \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +20%" or "25%   Red signal   /   ATK +20%", 6, 98, 550, 31, v206 or 16, v205 or v_u_18, Enum.TextXAlignment.Center)
		for v208 = 1, 4 do
			local v209 = ({
				3,
				4,
				1,
				2
			})[v208]
			v_u_3.GearArt(v194, v_u_2.GearById[v_u_6.gear[v209]], (v208 - 1) * 136 + 30, 130, 79)
			local v210 = v_u_5.stampOdds
			local v211 = 1 - (1 - (v209 >= 3 and v210.secret or v210.mythic) / v210.total) ^ v197
			local v212 = "Odds" .. v209
			local v213 = v_u_56 and string.format("%.4f%%", 100 * v211) or "\226\128\148"
			local v214 = (v208 - 1) * 136 + 5
			local v215 = v209 >= 3 and v_u_17 or v_u_14
			v_u_4.Text(v194, v212, v213, v214, 208, 135, 24, 14, v215 or v_u_18, Enum.TextXAlignment.Center)
		end
		local v216 = (v_u_59 and "\224\184\138\224\184\153\224\184\176\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \195\151" or "GEAR ROLLS/WIN \195\151") .. v197
		local v217
		if v_u_56 then
			if v195 == 0 then
				v217 = (v_u_59 and "\224\184\149\224\184\163\224\184\178\224\185\128\224\184\149\224\185\135\224\184\161 \226\128\162 \224\184\138\224\184\153\224\184\176\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140 \195\151" or "STAMPS FULL \226\128\162 GEAR ONLY \195\151") .. v197
			else
				v217 = v216 .. "   \226\128\162   +" .. v195 .. (v_u_59 and " \224\184\149\224\184\163\224\184\178   +" or (v195 == 1 and " STAMP   +" or " STAMPS   +")) .. v196 .. (v_u_59 and " \224\185\128\224\184\129\224\184\165\224\185\135\224\184\148" or " SNOW")
			end
		else
			v217 = v_u_91 and (v_u_59 and "\224\185\128\224\184\163\224\185\135\224\184\167 \224\185\134 \224\184\153\224\184\181\224\185\137" or "OPENS SOON") or (v_u_59 and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED")
		end
		local v218 = v_u_14
		local v219 = "Rule" .. 229
		v_u_4.Text(v194, v219, v217, 6, 229, 550, 31, 17, v218 or v_u_18, Enum.TextXAlignment.Center)
		local v220 = (v_u_59 and "\224\184\158\224\184\165\224\184\177\224\184\135\224\184\151\224\184\181\224\184\161  " or "POWER  ") .. v_u_3.Number(v_u_2.TeamPower(v_u_54))
		local v221 = v_u_57.total
		local v222 = v220 .. "   /   " .. (v_u_59 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149 " or "SECRET CHOICE ") .. math.min(210, v221) .. "/210"
		local v223 = v_u_18
		v_u_4.Text(v109, "Power", v222, 20, 438, 540, 37, 16, v223 or v_u_18, Enum.TextXAlignment.Center)
		local v224 = v_u_17
		v_u_4.Text(v109, "RaidLimit", v_u_56 and (v_u_59 and "\224\184\165\224\184\135\224\185\132\224\184\148\224\185\137\224\185\132\224\184\161\224\185\136\224\184\136\224\184\179\224\184\129\224\184\177\224\184\148\224\184\163\224\184\173\224\184\154 \226\128\162 \224\184\163\224\184\177\224\184\154\224\185\132\224\184\148\224\185\137\224\184\167\224\184\177\224\184\153\224\184\165\224\184\176 30 \224\184\149\224\184\163\224\184\178" or "UNLIMITED RAIDS \226\128\162 30 STAMPS/DAY" or "") or "", 560, 438, 500, 37, 17, v224 or v_u_18, Enum.TextXAlignment.Center)
		local function v225()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 7)
		end
		local v226 = v_u_19
		v_u_4.Button(v109, "WinterRules", v_u_59 and "\224\185\128\224\184\163\224\184\151\224\184\148\224\184\163\224\184\173\224\184\155" or "DROP RATES", 22, 477, 227, 59, v225, v226 or v_u_15, 18)
		if p_u_49.riftBattle then
			local v227 = v_u_15
			v_u_4.Button(v109, "WinterResume", v_u_59 and "\224\184\129\224\184\165\224\184\177\224\184\154\224\185\132\224\184\155\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137" or "RETURN TO BATTLE", 259, 477, 799, 59, function()
				-- upvalues: (copy) p_u_49
				p_u_49:Close()
			end, v227 or v_u_15, 19)
			return
		end
		local v228 = v_u_19
		v_u_4.Button(v109, "WinterParty", v_u_59 and "\224\184\155\224\184\178\224\184\163\224\185\140\224\184\149\224\184\181\224\185\137" or "PARTY", 259, 477, 287, 59, function()
			-- upvalues: (copy) v_u_76
			v_u_76("list")
		end, v228 or v_u_15, 18)
		local v229 = p_u_49.trainAuto and (v_u_59 and "\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179 \224\185\128\224\184\155\224\184\180\224\184\148" or "REPEAT ON") or (v_u_59 and "\224\184\167\224\184\153\224\184\139\224\185\137\224\184\179 \224\184\155\224\184\180\224\184\148" or "REPEAT OFF")
		local function v230()
			-- upvalues: (copy) v_u_56, (copy) p_u_49, (ref) v_u_7, (copy) v_u_91, (copy) v_u_105
			if v_u_56 then
				p_u_49.trainAuto = not p_u_49.trainAuto
				v_u_7.Open(p_u_49, 2)
				return
			elseif v_u_91 then
				v_u_105("LAST TRAIN OPENS SOON", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148")
			else
				v_u_105("LAST TRAIN HAS ENDED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\136\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
			end
		end
		local v231 = p_u_49.trainAuto and v_u_15 or v_u_12
		v_u_4.Button(v109, "WinterRepeat", v229, 556, 477, 214, 59, v230, v231 or v_u_15, 16)
		local v232 = v_u_56 and v_u_15 or v_u_12
		v_u_4.Button(v109, "WinterSolo", v_u_91 and (v_u_59 and "\224\185\128\224\184\163\224\185\135\224\184\167 \224\185\134 \224\184\153\224\184\181\224\185\137" or "OPENS SOON") or (not v_u_56 and (v_u_59 and "\224\184\155\224\184\180\224\184\148\224\185\129\224\184\165\224\185\137\224\184\167" or "CLOSED") or (v_u_59 and "\224\185\128\224\184\165\224\185\136\224\184\153\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167" or "PLAY SOLO")), 778, 477, 280, 59, function()
			-- upvalues: (copy) v_u_56, (copy) v_u_76, (copy) v_u_91, (copy) v_u_105
			if v_u_56 then
				v_u_76("solo")
				return
			elseif v_u_91 then
				v_u_105("LAST TRAIN OPENS SOON", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148")
			else
				v_u_105("LAST TRAIN HAS ENDED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\136\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
			end
		end, v232 or v_u_15, 18)
	elseif v_u_108 == 3 then
		local v233, _, v234 = v_u_5.mythicOffer(v_u_57, v55)
		for v_u_235, v_u_236 in ipairs(v_u_5.stock) do
			local v237 = 22 + (v_u_235 - 1) % 3 * 348
			local v238 = (v_u_235 - 1) / 3
			local v239 = 114 + math.floor(v238) * 124
			local v240 = v_u_29(v109, "Stock" .. v_u_235, v237, v239, 340, 116, v_u_12)
			if v_u_235 == 1 then
				v_u_6.art(v240, "Merchant", 3, 1, 4, 5, 93, 103)
			elseif v_u_235 == 2 then
				v_u_6.art(v240, "Prize" .. 11, 4, 11, 6, 14, 85)
			elseif v_u_235 == 3 then
				v_u_6.art(v240, "Prize" .. 1, 4, 1, 6, 14, 85)
			elseif v_u_235 == 4 then
				local v241 = v_u_57.scarf and v_u_54.pets
				if v241 then
					v241 = v_u_54.pets[v_u_54.petId]
				end
				if v241 then
					local v242 = v_u_2.PetDef(v241)
				end
				if v242 and v_u_6.scarfVisible(v_u_57) then
					local v243 = v_u_3.Icon(v240, v_u_2.Assets.Pets, 12, 1, 10, 94)
					v243.Name = "ScarfPreview"
					v_u_3.PetForms.Apply(v243, v242, v241.shiny)
					require(v_u_1.PetSkinView).Preview(v243, v_u_54, v242.id)
					v_u_9.pet(v243, v_u_57, v242.id, v242.beast, v241.shiny)
				else
					v_u_6.scarf(v240, "Prize2", 6, 14, 85)
				end
			elseif v_u_235 == 7 then
				local v244 = v_u_3.Icon(v240, v_u_2.Assets.ElementKey, 0, 5, 10, 88)
				v244.ImageRectSize = Vector2.zero
				v244.ImageRectOffset = Vector2.zero
			else
				v_u_6.art(v240, "StationItem" .. v_u_235, 5, ({
					[5] = 1,
					[6] = 2,
					[8] = 3,
					[9] = 4
				})[v_u_235], 6, 13, 86)
			end
			local v_u_245 = v_u_236[2] - (v_u_57.spent[tostring(v_u_235)] or 0)
			local v246
			if v_u_235 == 3 then
				if v234 then
					v246 = not v233
				else
					v246 = v234
				end
			else
				v246 = false
			end
			local v247 = v_u_236[3]
			local v248 = v_u_236[4]
			if v_u_59 then
				v247 = v248 or v247
			end
			if v246 then
				v247 = v247 .. " \226\128\162 " .. v_u_236[1]
			end
			if v_u_235 == 4 then
				v_u_4.Text(v240, "Prize", v247, 94, 2, 243, 22, 16, v_u_18, Enum.TextXAlignment.Center)
				local v249 = v_u_14
				v_u_4.Text(v240, "ScarfDescription", v_u_59 and "\224\184\130\224\184\173\224\184\135\224\184\149\224\184\129\224\185\129\224\184\149\224\185\136\224\184\135\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\185\128\224\184\165\224\184\181\224\185\137\224\184\162\224\184\135" or "PET COSMETIC", 94, 24, 243, 20, 14, v249 or v_u_18, Enum.TextXAlignment.Center)
			else
				v_u_4.Text(v240, "Prize", v247, 94, 3, 243, 36, 16, v_u_18, Enum.TextXAlignment.Center)
			end
			local v_u_250
			if v_u_100 then
				if v_u_245 > 0 and v_u_57.balance >= v_u_236[1] then
					v_u_250 = v_u_235 ~= 1 and true or v_u_57.earned >= 3600
				else
					v_u_250 = false
				end
			else
				v_u_250 = v_u_100
			end
			local v251 = v_u_235 == 1 and v_u_57.earned < 3600 and (v_u_59 and "\224\184\170\224\184\176\224\184\170\224\184\161 3600" or "NEED 3600") or v_u_236[1] .. "   \226\128\162   " .. v_u_245 .. "/" .. v_u_236[2]
			if v_u_235 == 4 and v_u_57.scarf then
				local v252 = v_u_6.scarfVisible(v_u_57)
				local v253 = v252 and v_u_19 or v_u_15
				v_u_4.Button(v240, "TrainScarfToggle", v252 and (v_u_59 and "\224\184\139\224\185\136\224\184\173\224\184\153\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173" or "HIDE SCARF") or (v_u_59 and "\224\185\129\224\184\170\224\184\148\224\184\135\224\184\156\224\185\137\224\184\178\224\184\158\224\184\177\224\184\153\224\184\132\224\184\173" or "SHOW SCARF"), 96, 46, 234, 57, function()
					-- upvalues: (copy) v_u_69
					v_u_69("scarf", 4)
				end, v253 or v_u_15, 16)
			elseif v246 then
				local v254 = string.format
				local v255 = v234.day
				local v256 = v_u_57.total
				local v257 = v234.stamps
				local v258 = v254(v_u_59 and "\224\184\167\224\184\177\224\184\153\224\184\151\224\184\181\224\185\136 %d + \224\184\149\224\184\163\224\184\178 %d/%d" or "DAY %d + %d/%d STAMPS", v255, math.min(v256, v257), v234.stamps)
				local function v262()
					-- upvalues: (ref) v_u_5, (copy) v_u_57, (ref) v_u_2, (ref) v_u_7, (copy) p_u_49, (copy) v_u_59
					local v259, _, v260 = v_u_5.mythicOffer(v_u_57, v_u_2.SummonNow())
					if v259 or not v260 then
						v_u_7.Open(p_u_49, 3)
					else
						local v261 = string.format(v_u_59 and "\224\184\167\224\184\177\224\184\153\224\184\151\224\184\181\224\185\136 %d \224\184\130\224\184\173\224\184\135\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161 \226\128\162 \224\184\149\224\185\137\224\184\173\224\184\135\224\184\170\224\184\176\224\184\170\224\184\161 %d \224\184\149\224\184\163\224\184\178 \226\128\162 \224\184\161\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167 %d \224\184\149\224\184\163\224\184\178 \226\128\162 \224\184\139\224\184\183\224\185\137\224\184\173\224\185\129\224\184\165\224\185\137\224\184\167\224\184\149\224\184\163\224\184\178\224\185\132\224\184\161\224\185\136\224\184\165\224\184\148" or "EVENT DAY %d \226\128\162 NEED %d STAMPS \226\128\162 YOU HAVE %d \226\128\162 STAMPS ARE KEPT", v260.day, v260.stamps, v_u_57.total)
						v_u_7.Open(p_u_49, 3, nil, v261)
					end
				end
				local v263 = v_u_19
				v_u_4.Button(v240, "TrainBuy3", v258, 96, 46, 234, 57, v262, v263 or v_u_15, 16)
			else
				local v264 = v_u_235 == 3 and v_u_245 <= 0 and (v_u_59 and "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\132\224\184\163\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167" or "SOLD OUT") or v251
				local v265 = "TrainBuy" .. v_u_235
				local function v267()
					-- upvalues: (copy) v_u_250, (copy) v_u_69, (copy) v_u_235, (copy) v_u_100, (copy) v_u_91, (copy) v_u_105, (copy) v_u_245, (copy) v_u_57, (ref) v_u_3, (copy) v_u_236
					if v_u_250 then
						v_u_69("buy", v_u_235)
						return
					elseif v_u_100 then
						if v_u_245 <= 0 then
							v_u_105("SOLD OUT", "\224\184\139\224\184\183\224\185\137\224\184\173\224\184\132\224\184\163\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
							return
						elseif v_u_235 == 1 and v_u_57.earned < 3600 then
							v_u_105("EARN 3,600 TOTAL SNOW FIRST", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\170\224\184\176\224\184\170\224\184\161\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\171\224\184\180\224\184\161\224\184\176\224\184\163\224\184\167\224\184\161 3,600 \224\184\129\224\185\136\224\184\173\224\184\153")
						else
							local v266 = v_u_3.Integer(v_u_236[1] - v_u_57.balance)
							v_u_105("NEED " .. v266 .. " MORE SNOW", "\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\171\224\184\180\224\184\161\224\184\176\224\184\130\224\184\178\224\184\148\224\184\173\224\184\181\224\184\129 " .. v266)
						end
					elseif v_u_91 then
						v_u_105("LAST TRAIN OPENS SOON", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148")
					else
						v_u_105("LAST TRAIN HAS ENDED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\136\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
					end
				end
				local v268 = v_u_250 and v_u_15 or v_u_19
				v_u_4.Button(v240, v265, v264, 96, 46, 234, 57, v267, v268 or v_u_15, 16)
			end
		end
		local function v269()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 8)
		end
		local v270 = v_u_19
		v_u_4.Button(v109, "WinterRates", v_u_59 and "\224\184\149\224\184\129\224\185\129\224\184\149\224\185\136\224\184\135 / \224\185\128\224\184\158\224\184\138\224\184\163" or "DECOR  /  GEMS", 22, 489, 334, 47, v269, v270 or v_u_15, 18)
		local function v271()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 4)
		end
		local v272 = v_u_15
		v_u_4.Button(v109, "WinterLocker", v_u_59 and "\224\185\131\224\184\138\224\185\137\224\184\130\224\184\173\224\184\135" or "USE ITEMS", 367, 489, 334, 47, v271, v272 or v_u_15, 18)
		v_u_8.Bind(p_u_49, v109:FindFirstChild("WinterLocker"), "winterLocker")
		local v273 = v_u_16
		v_u_4.Button(v109, "Remainder", v_u_59 and "\224\185\129\224\184\165\224\184\129\224\185\128\224\184\168\224\184\169\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "ALL TO ORE", 711, 489, 344, 47, function()
			-- upvalues: (copy) v_u_57, (copy) v_u_100, (copy) p_u_49, (copy) v_u_59, (copy) v_u_69, (copy) v_u_91, (copy) v_u_105
			if v_u_57.balance >= 10 and v_u_100 then
				p_u_49:Confirm(v_u_59 and "\224\185\129\224\184\165\224\184\129\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\185\128\224\184\155\224\185\135\224\184\153\224\185\129\224\184\163\224\185\136\224\184\171\224\184\163\224\184\183\224\184\173\224\185\132\224\184\161\224\185\136" or "Convert remaining snow to ore?", function()
					-- upvalues: (ref) v_u_69
					v_u_69("buy", 9, true)
				end)
				return
			elseif v_u_100 then
				v_u_105("NEED AT LEAST 10 SNOW", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\171\224\184\180\224\184\161\224\184\176\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\184\153\224\185\137\224\184\173\224\184\162 10")
				return
			elseif v_u_91 then
				v_u_105("LAST TRAIN OPENS SOON", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148")
			else
				v_u_105("LAST TRAIN HAS ENDED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\136\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
			end
		end, v273 or v_u_15, 16)
	elseif v_u_108 == 4 then
		local v274 = v_u_29(v109, "Hatchery", 22, 114, 1036, 108, v_u_12)
		v_u_6.art(v274, "Prize" .. 11, 4, 11, 18, 6, 92)
		v_u_6.art(v274, "Prize" .. 12, 4, 12, 697, 6, 92)
		local v275 = v_u_59 and "\224\185\132\224\184\130\224\185\136  " or "EGGS  "
		local v276 = v_u_57.eggs
		local v277 = "    /    "
		local v278 = v_u_57.rare and (v_u_59 and "\224\185\132\224\184\148\224\185\137\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\129\224\184\165\224\185\137\224\184\167" or "SECRET FOUND")
		if not v278 then
			local v279 = 12 - v_u_57.hatches
			v278 = (v_u_59 and "\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181\224\185\131\224\184\153  " or "GUARANTEE IN  ") .. math.max(1, v279)
		end
		local v280 = v275 .. v276 .. v277 .. v278
		local v281 = v_u_14
		v_u_4.Text(v274, "Eggs", v280, 124, 3, 548, 36, 18, v281 or v_u_18, Enum.TextXAlignment.Center)
		for v_u_282, v286 in ipairs({ "x1", "x10" }) do
			local v_u_284 = v_u_282 <= v_u_57.eggs
			if v_u_282 == 2 and v_u_284 then
				local v285 = v_u_57.eggs
				local v286 = "x" .. math.min(10, v285)
			end
			local v287 = "Hatch" .. v_u_282
			local v288 = (v_u_59 and "\224\184\159\224\184\177\224\184\129 " or "HATCH ") .. v286
			local v289 = 124 + (v_u_282 - 1) * 273
			local v290 = v_u_284 and v_u_15 or v_u_19
			v_u_4.Button(v274, v287, v288, v289, 43, 260, 56, function()
				-- upvalues: (copy) v_u_284, (copy) v_u_69, (copy) v_u_282, (copy) v_u_57, (copy) v_u_105, (copy) v_u_100
				if v_u_284 then
					v_u_69("hatch", 1, v_u_282 == 2)
					return
				elseif v_u_57.eggs > 0 then
					v_u_105("NEED 2 OR MORE EGGS", "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\185\132\224\184\130\224\185\136 2 \224\185\131\224\184\154\224\184\130\224\184\182\224\185\137\224\184\153\224\185\132\224\184\155")
					return
				elseif v_u_100 then
					v_u_105("NO EGGS \226\128\162 BUY IN SHOP OR REACH SNOW GOALS", "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\132\224\184\130\224\185\136 \226\128\162 \224\184\139\224\184\183\224\185\137\224\184\173\224\184\151\224\184\181\224\185\136\224\184\163\224\185\137\224\184\178\224\184\153\224\184\132\224\185\137\224\184\178 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\170\224\184\176\224\184\170\224\184\161\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\185\131\224\184\171\224\185\137\224\184\150\224\184\182\224\184\135\224\185\128\224\184\155\224\185\137\224\184\178")
				else
					v_u_105("NO EGGS LEFT", "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\132\224\184\130\224\185\136\224\185\129\224\184\165\224\185\137\224\184\167")
				end
			end, v290 or v_u_15, 18)
		end
		local v291 = (v_u_59 and "\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141  " or "GIFT  ") .. v_u_57.gifts
		local v292 = v_u_16
		v_u_4.Button(v274, "GiftOpen", v291, 805, 19, 211, 69, function()
			-- upvalues: (copy) v_u_57, (copy) v_u_69, (copy) v_u_56, (copy) v_u_105
			if v_u_57.gifts > 0 then
				v_u_69("gift")
				return
			elseif v_u_56 then
				v_u_105("NO GIFTS \226\128\162 EARN 10 STAMPS IN A DAY", "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 \226\128\162 \224\185\128\224\184\129\224\185\135\224\184\154\224\184\149\224\184\163\224\184\178\224\185\131\224\184\171\224\185\137\224\184\132\224\184\163\224\184\154 10 \224\184\149\224\184\163\224\184\178\224\185\131\224\184\153 1 \224\184\167\224\184\177\224\184\153")
			else
				v_u_105("NO GIFTS LEFT", "\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141\224\185\129\224\184\165\224\185\137\224\184\167")
			end
		end, v292 or v_u_15, 18)
		v_u_8.Bind(p_u_49, v274:FindFirstChild("Hatch1"), "winterEgg")
		v_u_8.Bind(p_u_49, v274:FindFirstChild("Hatch2"), "winterBatch")
		v_u_8.Bind(p_u_49, v274:FindFirstChild("GiftOpen"), "winterGift")
		local v293, _, v294 = v_u_5.mythicOffer(v_u_57, v55)
		local v295 = {}
		for v296 = 1, 2 do
			local v297 = v_u_57.boxes[v296]
			local v298 = v_u_5.gearMilestones[v296]
			local v299 = v_u_29(v109, "GearChoice" .. v296, (v296 - 1) * 521 + 22, 232, 515, 184, v_u_12)
			v295[v296] = v299
			local v300 = v296 == 1 and (v_u_59 and "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129" or "MYTHIC") or (v_u_59 and "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149" or "SECRET")
			local v301 = v_u_57.total < v298 and (v_u_59 and "\224\184\149\224\184\163\224\184\178 " or "STAMPS ") .. v_u_57.total .. "/" .. v298
			if not v301 then
				local v302 = "\224\184\132\224\184\163\224\184\154 " .. v298 .. " \224\184\149\224\184\163\224\184\178\224\185\129\224\184\165\224\185\137\224\184\167"
				v301 = v_u_59 and v302 and v302 or "STAMP GOAL MET"
			end
			local v303 = v296 == 1 and v_u_17 or v_u_14
			v_u_4.Text(v299, "Tier", v300, 7, 4, 133, 39, 18, v303 or v_u_18, Enum.TextXAlignment.Center)
			local v304 = v_u_18
			v_u_4.Text(v299, "Stamps", v301, 144, 4, 211, 39, 16, v304 or v_u_18, Enum.TextXAlignment.Center)
			local v305 = (v_u_59 and "\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129 " or "PICKS ") .. v297
			local v306 = v297 > 0 and v_u_14 or v_u_20
			v_u_4.Text(v299, "Shared", v305, 354, 4, 154, 39, 16, v306 or v_u_18, Enum.TextXAlignment.Center)
		end
		for v_u_307, v308 in ipairs(v_u_6.gear) do
			local v309 = v_u_307 > 2 and 2 or 1
			local v310 = v_u_29(v295[v309], "Chest" .. v_u_307, 6 + (v_u_307 - 1) % 2 * 253, 46, 249, 131, v_u_13)
			local v_u_311 = v_u_2.GearById[v308]
			local v_u_312 = v_u_57.boxes[v309]
			v_u_3.GearArt(v310, v_u_311, 7, 7, 65)
			local v313 = v_u_311.name
			local v314 = v_u_311.nameTH
			if v_u_59 then
				v313 = v314 or v313
			end
			local v315 = v_u_307 > 2 and v_u_14 or v_u_17
			v_u_4.Text(v310, "Item", v313, 77, 5, 166, 69, 15, v315 or v_u_18, Enum.TextXAlignment.Center)
			local v_u_316 = v_u_57.pending[v_u_307] > 0
			local v_u_317
			if v309 == 1 then
				v_u_317 = v293
			else
				v_u_317 = false
			end
			local v_u_318
			if v309 == 1 then
				if v294 then
					v_u_318 = not v293
				else
					v_u_318 = v294
				end
			else
				v_u_318 = false
			end
			local v_u_319 = v_u_5.gearMilestones[v309] - v_u_57.total
			local v320 = v_u_316 and (v_u_59 and "\224\184\163\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\184\132\224\185\137\224\184\178\224\184\135 " or "CLAIM ") .. v_u_57.pending[v_u_307] or (v_u_312 > 0 and (v_u_59 and "\224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\138\224\184\180\224\185\137\224\184\153\224\184\153\224\184\181\224\185\137" or "CHOOSE") or v_u_317 and (v_u_59 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\132\224\185\137\224\184\178 \226\128\162 " or "SHOP \226\128\162 ") .. v_u_5.stock[3][1] .. (v_u_59 and " \224\185\128\224\184\129\224\184\165\224\185\135\224\184\148" or " SNOW")) or (v_u_319 > 0 and (v_u_59 and "\224\184\173\224\184\181\224\184\129 " or "NEED ") .. v_u_319 .. (v_u_59 and " \224\184\149\224\184\163\224\184\178" or " STAMPS") or (v_u_59 and "\224\185\131\224\184\138\224\185\137\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\185\129\224\184\165\224\185\137\224\184\167" or "PICK USED"))
			if v_u_318 and (not v_u_316 and v_u_312 == 0) then
				v320 = string.format(v_u_59 and "\224\184\163\224\185\137\224\184\178\224\184\153 \226\128\162 \224\184\167\224\184\177\224\184\153\224\184\151\224\184\181\224\185\136 %d + %d \224\184\149\224\184\163\224\184\178" or "SHOP \226\128\162 DAY %d + %d STAMPS", v294.day, v294.stamps)
			end
			local v321 = "Pick" .. v_u_307
			local function v326()
				-- upvalues: (copy) v_u_316, (copy) v_u_69, (copy) v_u_307, (copy) v_u_312, (copy) p_u_49, (copy) v_u_59, (copy) v_u_311, (copy) v_u_317, (copy) v_u_318, (ref) v_u_7, (copy) v_u_319, (copy) v_u_105
				if v_u_316 then
					v_u_69("pending", v_u_307)
					return
				elseif v_u_312 > 0 then
					local v322 = p_u_49
					local v323 = v_u_59 and "\224\185\131\224\184\138\224\185\137\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\163\224\185\136\224\184\167\224\184\161\224\184\130\224\184\173\224\184\135\224\184\170\224\184\173\224\184\135\224\184\138\224\184\180\224\185\137\224\184\153\224\184\153\224\184\181\224\185\137 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\163\224\184\177\224\184\154 " or "Spend 1 shared pick on "
					local v324 = v_u_311.name
					local v325 = v_u_311.nameTH
					if v_u_59 then
						v324 = v325 or v324
					end
					v322:Confirm(v323 .. v324 .. "?", function()
						-- upvalues: (ref) v_u_69, (ref) v_u_307
						v_u_69("gear", v_u_307)
					end)
					return
				elseif v_u_317 or v_u_318 then
					v_u_7.Open(p_u_49, 3)
					return
				elseif v_u_319 > 0 then
					v_u_105("WIN LAST TRAIN RAIDS FOR STAMPS", "\224\184\138\224\184\153\224\184\176\224\185\128\224\184\163\224\184\148\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\185\128\224\184\129\224\185\135\224\184\154\224\184\149\224\184\163\224\184\178")
				else
					v_u_105("STAMP PICK USED \226\128\162 GEAR CAN STILL DROP", "\224\185\131\224\184\138\224\185\137\224\184\170\224\184\180\224\184\151\224\184\152\224\184\180\224\185\140\224\184\136\224\184\178\224\184\129\224\184\149\224\184\163\224\184\178\224\185\129\224\184\165\224\185\137\224\184\167 \224\184\162\224\184\177\224\184\135\224\184\161\224\184\181\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\148\224\184\163\224\184\173\224\184\155\224\184\136\224\184\178\224\184\129\224\185\128\224\184\163\224\184\148")
				end
			end
			local v327 = (v_u_316 or v_u_312 > 0) and v_u_15 or ((v_u_317 or v_u_318) and v_u_19 or v_u_12)
			v_u_4.Button(v310, v321, v320, 7, 76, 235, 48, v326, v327 or v_u_15, 16)
			v_u_8.Bind(p_u_49, v310:FindFirstChild("Pick" .. v_u_307), "winterPick" .. v_u_307, 16, -8, 8)
		end
		local function v329()
			-- upvalues: (copy) v_u_57, (copy) v_u_69, (copy) v_u_56, (copy) v_u_91, (copy) v_u_105, (ref) v_u_3, (ref) v_u_5
			if v_u_57.frame then
				v_u_69("frame")
				return
			elseif v_u_56 then
				local v328 = v_u_3.Integer(v_u_5.goals[2])
				v_u_105("REACH " .. v328 .. " TOTAL SNOW TO UNLOCK", "\224\184\170\224\184\176\224\184\170\224\184\161\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\171\224\184\180\224\184\161\224\184\176\224\184\163\224\184\167\224\184\161\224\185\131\224\184\171\224\185\137\224\184\150\224\184\182\224\184\135 " .. v328 .. " \224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129")
				return
			elseif v_u_91 then
				v_u_105("LAST TRAIN OPENS SOON", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148")
			else
				v_u_105("LAST TRAIN HAS ENDED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\136\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
			end
		end
		local v330 = v_u_57.frame and v_u_15 or v_u_19
		v_u_4.Button(v109, "TrainFrame", v_u_59 and "\224\185\131\224\184\138\224\185\137\224\184\129\224\184\163\224\184\173\224\184\154" or "FRAME", 22, 425, 246, 51, v329, v330 or v_u_15, 18)
		local function v332()
			-- upvalues: (copy) v_u_57, (copy) v_u_69, (copy) v_u_56, (copy) v_u_91, (copy) v_u_105, (ref) v_u_3, (ref) v_u_5
			if v_u_57.title then
				v_u_69("title")
				return
			elseif v_u_56 then
				local v331 = v_u_3.Integer(v_u_5.goals[8])
				v_u_105("REACH " .. v331 .. " TOTAL SNOW TO UNLOCK", "\224\184\170\224\184\176\224\184\170\224\184\161\224\185\128\224\184\129\224\184\165\224\185\135\224\184\148\224\184\171\224\184\180\224\184\161\224\184\176\224\184\163\224\184\167\224\184\161\224\185\131\224\184\171\224\185\137\224\184\150\224\184\182\224\184\135 " .. v331 .. " \224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\155\224\184\165\224\184\148\224\184\165\224\185\135\224\184\173\224\184\129")
				return
			elseif v_u_91 then
				v_u_105("LAST TRAIN OPENS SOON", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\128\224\184\155\224\184\180\224\184\148")
			else
				v_u_105("LAST TRAIN HAS ENDED", "\224\184\163\224\184\150\224\185\132\224\184\159\224\185\128\224\184\151\224\184\181\224\185\136\224\184\162\224\184\167\224\184\170\224\184\184\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\136\224\184\154\224\185\129\224\184\165\224\185\137\224\184\167")
			end
		end
		local v333 = v_u_57.title and v_u_15 or v_u_19
		v_u_4.Button(v109, "TrainTitle", v_u_59 and "\224\185\131\224\184\138\224\185\137\224\184\137\224\184\178\224\184\162\224\184\178" or "TITLE", 279, 425, 246, 51, v332, v333 or v_u_15, 18)
		local v334 = v_u_57.hide and (v_u_59 and "\224\185\129\224\184\170\224\184\148\224\184\135\224\184\170\224\184\129\224\184\180\224\184\153" or "STYLE ON") or (v_u_59 and "\224\184\139\224\185\136\224\184\173\224\184\153\224\184\170\224\184\129\224\184\180\224\184\153" or "STYLE OFF")
		local v335 = v_u_106 and v_u_15 or v_u_19
		v_u_4.Button(v109, "TrainStyle", v334, 536, 425, 250, 51, function()
			-- upvalues: (copy) v_u_106, (copy) v_u_69, (copy) v_u_105
			if v_u_106 then
				v_u_69("look")
			else
				v_u_105("NO TRAIN STYLE OWNED YET", "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\130\224\184\173\224\184\135\224\184\149\224\184\129\224\185\129\224\184\149\224\185\136\224\184\135\224\184\136\224\184\178\224\184\129\224\184\129\224\184\180\224\184\136\224\184\129\224\184\163\224\184\163\224\184\161\224\184\153\224\184\181\224\185\137")
			end
		end, v335 or v_u_15, 18)
		local function v336()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 7)
		end
		local v337 = v_u_15
		v_u_4.Button(v109, "TrainOdds", v_u_59 and "\224\185\128\224\184\163\224\184\151\224\184\148\224\184\163\224\184\173\224\184\155" or "DROP RATES", 796, 425, 262, 51, v336, v337 or v_u_15, 18)
		local v338 = (v_u_59 and "\224\185\130\224\184\132\224\184\161\224\185\132\224\184\159  " or "LANTERN  ") .. v_u_57.lanterns
		local v339 = v_u_17
		v_u_4.Text(v109, "Lamps", v338, 22, 483, 240, 54, 17, v339 or v_u_18, Enum.TextXAlignment.Center)
		for v_u_340, v341 in ipairs({ v_u_59 and "\224\184\161\224\184\180\224\185\137\224\184\153\224\184\149\224\185\140" or "MINT", v_u_59 and "\224\184\151\224\184\173\224\184\135" or "GOLD", v_u_59 and "\224\184\138\224\184\161\224\184\158\224\184\185" or "ROSE" }) do
			local v_u_342 = v_u_57.lanterns <= 0 and v_u_57.lamps
			if v_u_342 then
				v_u_342 = v_u_57.lamps[tostring(v_u_340)]
			end
			local v343 = "Lamp" .. v_u_340
			local v344 = 278 + (v_u_340 - 1) * 262
			local v345 = v_u_342 and v_u_15 or v_u_19
			v_u_4.Button(v109, v343, v341, v344, 485, 254, 51, function()
				-- upvalues: (copy) v_u_342, (copy) v_u_69, (copy) v_u_340, (copy) v_u_105
				if v_u_342 then
					v_u_69("color", v_u_340)
				else
					v_u_105("NO LANTERN \226\128\162 RARE REWARD FROM GIFTS", "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\130\224\184\132\224\184\161\224\185\132\224\184\159 \226\128\162 \224\184\165\224\184\184\224\185\137\224\184\153\224\185\132\224\184\148\224\185\137\224\184\136\224\184\178\224\184\129\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141")
				end
			end, v345 or v_u_15, 18)
			v_u_8.Bind(p_u_49, v109:FindFirstChild("Lamp" .. v_u_340), "winterLamp" .. v_u_340, 16, -8, 8)
		end
	elseif v_u_108 == 5 then
		local v346 = p_u_51.group
		local v347 = v_u_17
		v_u_4.Text(v109, "Rule", v_u_59 and "4 \224\184\138\224\185\136\224\184\173\224\184\135 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\149\224\184\177\224\184\167\224\185\129\224\184\163\224\184\129\224\184\130\224\184\173\224\184\135\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\132\224\184\153 \224\185\131\224\184\138\224\185\137\224\184\170\224\184\177\224\184\149\224\184\167\224\185\140\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\171\224\185\137\224\184\173\224\184\135" or "4 SLOTS  /  FIRST HUNTER EACH  /  HOST PET", 26, 112, 1032, 44, 18, v347 or v_u_18, Enum.TextXAlignment.Center)
		local v348 = v346 or (p_u_51.list or {})
		if #v348 == 0 then
			local v349 = v_u_14
			v_u_4.Text(v109, "EmptyLobby", v_u_59 and "\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\171\224\185\137\224\184\173\224\184\135\224\184\163\224\184\173" or "NO TRAINS WAITING", 20, 175, 1040, 210, 22, v349 or v_u_18, Enum.TextXAlignment.Center)
		end
		for v350, v_u_351 in ipairs(v348) do
			if v350 > 4 then
				break
			end
			local v352 = v_u_29(v109, "TrainRoom" .. v350, 23, 160 + (v350 - 1) * 73, 1033, 65, v_u_12)
			local v353 = v_u_351.name
			v_u_4.Text(v352, "Name", v353, 6, 6, 355, 54, 19, v_u_18, Enum.TextXAlignment.Center)
			if v346 then
				local v354 = (v_u_2.Heroes[v_u_351.key] or {}).shortName or (v_u_351.key or "-")
				local v355 = v_u_14
				v_u_4.Text(v352, "Hunter", v354, 370, 3, 276, 57, 17, v355 or v_u_18, Enum.TextXAlignment.Center)
				local v356 = v350 == 1 and (v_u_59 and "\224\184\171\224\184\177\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178" or "HOST") or (v_u_351.ready and (v_u_59 and "\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161" or "READY") or (v_u_59 and "\224\184\163\224\184\173" or "WAIT"))
				local v357 = v_u_351.ready and v_u_14 or v_u_17
				v_u_4.Text(v352, "Ready", v356, 653, 7, 206, 49, 16, v357 or v_u_18, Enum.TextXAlignment.Center)
				local v358 = v_u_351.left == 0 and (v_u_59 and "\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140\224\185\128\224\184\151\224\185\136\224\184\178\224\184\153\224\184\177\224\185\137\224\184\153" or "GEAR ONLY") or v_u_351.left .. "/30"
				local v359 = v_u_14
				v_u_4.Text(v352, "Quota", v358, 871, 7, 156, 49, 16, v359 or v_u_18, Enum.TextXAlignment.Center)
			else
				local v360 = v_u_351.tier
				local v361 = v_u_5.tierName(v360, v_u_59) .. "    /    " .. v_u_351.n .. "/4"
				local v362 = v_u_17
				v_u_4.Text(v352, "Tier", v361, 320, 3, 420, 56, 17, v362 or v_u_18, Enum.TextXAlignment.Center)
				local v363 = "Join" .. v350
				v_u_4.Button(v352, v363, v_u_59 and "\224\185\128\224\184\130\224\185\137\224\184\178\224\184\163\224\185\136\224\184\167\224\184\161" or "JOIN", 765, 6, 254, 53, function()
					-- upvalues: (copy) v_u_76, (copy) v_u_351
					v_u_76("join", v_u_351.id)
				end, v_u_15, 18)
			end
		end
		local v364 = v_u_19
		v_u_4.Button(v109, "FindTrain", v_u_59 and "\224\184\163\224\184\181\224\185\128\224\184\159\224\184\163\224\184\138" or "REFRESH", 22, 466, 258, 68, function()
			-- upvalues: (copy) v_u_76
			v_u_76("list")
		end, v364 or v_u_15, 18)
		if v346 then
			local v365 = v_u_16
			v_u_4.Button(v109, "ExitTrain", v_u_59 and "\224\184\173\224\184\173\224\184\129\224\184\136\224\184\178\224\184\129\224\184\171\224\185\137\224\184\173\224\184\135" or "LEAVE", 289, 466, 254, 68, function()
				-- upvalues: (copy) v_u_76
				v_u_76("leave")
			end, v365 or v_u_15, 18)
			local v366 = p_u_51.lead and (v_u_59 and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161" or "START") or (p_u_51.ready and (v_u_59 and "\224\184\162\224\184\129\224\185\128\224\184\165\224\184\180\224\184\129\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161" or "UNREADY") or (v_u_59 and "\224\184\158\224\184\163\224\185\137\224\184\173\224\184\161" or "READY"))
			local v367 = p_u_51.tier
			local v368 = v366 .. " / " .. v_u_5.tierName(v367, v_u_59)
			v_u_4.Button(v109, "TrainReady", v368, 554, 466, 503, 68, function()
				-- upvalues: (copy) v_u_76, (copy) p_u_51
				v_u_76(p_u_51.lead and "depart" or "ready")
			end, v_u_15, 18)
		else
			local v369 = p_u_49.winterTier or 1
			local v370 = (v_u_59 and "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\171\224\185\137\224\184\173\224\184\135  /  " or "HOST  /  ") .. v_u_5.tierName(v369, v_u_59)
			v_u_4.Button(v109, "Host", v370, 290, 466, 768, 68, function()
				-- upvalues: (copy) v_u_76
				v_u_76("host")
			end, v_u_15, 18)
		end
	elseif v_u_108 == 6 then
		local v371 = {
			v_u_59 and "\224\185\132\224\184\130\224\185\136\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140" or "WINTER EGG",
			v_u_59 and "\224\184\129\224\184\163\224\184\173\224\184\154\224\184\149\224\184\177\224\185\139\224\184\167\224\184\163\224\184\150\224\185\132\224\184\159" or "TRAIN FRAME",
			v_u_59 and "\224\184\162\224\184\184\224\184\153\224\184\139\224\184\173 + \224\185\132\224\184\130\224\185\136" or "YUN-SEO + EGG",
			v_u_59 and "\224\184\170\224\184\179\224\185\128\224\184\153\224\184\178 + \224\185\128\224\184\171\224\184\163\224\184\181\224\184\162\224\184\141" or "COPY + MEDAL",
			v_u_59 and "\224\185\132\224\184\130\224\185\136\224\185\128\224\184\171\224\184\161\224\184\177\224\184\153\224\184\149\224\185\140" or "WINTER EGG",
			v_u_59 and "\224\184\170\224\184\179\224\185\128\224\184\153\224\184\178\224\184\162\224\184\184\224\184\153\224\184\139\224\184\173" or "YUN-SEO COPY",
			v_u_59 and "\224\185\132\224\184\130\224\185\136 + \224\184\138\224\184\184\224\184\148" or "EGG + UNIFORM",
			v_u_59 and "\224\184\170\224\184\179\224\185\128\224\184\153\224\184\178 + \224\184\137\224\184\178\224\184\162\224\184\178" or "COPY + TITLE"
		}
		for v372, v373 in ipairs(v_u_5.goals) do
			local v374 = v_u_29
			local v375 = "Map" .. v372
			local v376 = 22 + (v372 - 1) % 4 * 260
			local v377 = (v372 - 1) / 4
			local v378 = v374(v109, v375, v376, 116 + math.floor(v377) * 147, 252, 137, v373 <= v_u_57.earned and v_u_15 or v_u_12)
			if v372 == 1 or v372 == 5 then
				v_u_6.art(v378, "Prize" .. 11, 4, 11, 80, 5, 89)
			elseif v372 == 2 then
				v_u_6.art(v378, "Prize" .. 12, 4, 12, 80, 5, 89)
			else
				v_u_6.art(v378, "Hero", 3, v372 > 3 and 5 or 1, 76, 4, 93, 92)
			end
			local v379 = tostring(v373)
			local v380 = v_u_17
			v_u_4.Text(v378, "Amount", v379, 2, 6, 80, 34, 15, v380 or v_u_18, Enum.TextXAlignment.Center)
			local v381 = v371[v372]
			v_u_4.Text(v378, "Name", v381, 3, 93, 246, 38, 16, v_u_18, Enum.TextXAlignment.Center)
		end
		local v382 = v_u_14
		v_u_4.Text(v109, "Marks", v_u_59 and "60 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129    /    210 \224\185\128\224\184\165\224\184\183\224\184\173\224\184\129\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149    /    420 \224\185\129\224\184\170\224\184\135\224\185\128\224\184\171\224\184\153\224\184\183\224\184\173" or "60 MYTHIC    /    210 SECRET    /    420 AURORA", 21, 410, 1037, 49, 18, v382 or v_u_18, Enum.TextXAlignment.Center)
		local function v383()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 1)
		end
		v_u_4.Button(v109, "ReturnStation", v_u_59 and "\224\184\129\224\184\165\224\184\177\224\184\154\224\184\170\224\184\150\224\184\178\224\184\153\224\184\181" or "STATION", 22, 469, 1035, 65, v383, v_u_15, 18)
	elseif v_u_108 == 8 then
		local v384 = p_u_49.wDecor or 1
		local v385 = {
			[tostring(v384)] = true
		}
		local v386 = v_u_29(v109, "Platform", 22, 114, 384, 342, v_u_13)
		if v384 == 4 then
			local v387 = v_u_6.art(v386, "Conductor", 3, 5, 72, 16, 240, 240)
			v_u_9.outfit(v387, {
				["decor"] = v385
			})
		else
			local v388 = v_u_2.ProfilePicture(v_u_54)
			local v389 = v_u_9.public({
				["decor"] = v385
			})
			local v390 = v_u_2.ProfileFrame(v_u_54)
			local v391 = require(v_u_1.SocialMenus).FramedPortrait
			local v392 = v388.key
			local v393 = v388.awake
			local v394 = v388.look
			local v395 = v_u_2.HasPass(v_u_54, "vip")
			local v396 = 76
			local v397 = 26
			local v398 = 232
			local v399
			if v_u_54.settings.fx == false then
				v399 = false
			else
				v399 = not v_u_54.settings.dataSaver
			end
			v391(v386, v390, v392, v393, v394, v395, v396, v397, v398, v389, v399)
		end
		local v400 = v_u_5.decor[v384][v_u_59 and 3 or 2]
		local v401 = v_u_18
		v_u_4.Text(v109, "Preview", v400, 34, 393, 359, 58, 18, v401 or v_u_18, Enum.TextXAlignment.Center).ZIndex = v386.ZIndex + 10
		for v_u_402, v_u_403 in ipairs(v_u_5.decor) do
			local v404 = 114 + (v_u_402 - 1) * 70
			local v405 = v_u_57.decor
			if v405 then
				v405 = v_u_57.decor[tostring(v_u_402)]
			end
			local v_u_406 = v_u_100 and not v405
			if v_u_406 then
				if v_u_54.gems >= v_u_403[1] then
					v_u_406 = v_u_402 ~= 4 and true or v_u_54.heroes[v_u_6.actor]
				else
					v_u_406 = false
				end
			end
			local v_u_407 = v_u_403[2]
			local v408 = v_u_403[3]
			if v_u_59 then
				v_u_407 = v408 or v_u_407
			end
			local v409 = "Look" .. v_u_402
			local function v410()
				-- upvalues: (copy) p_u_49, (copy) v_u_402, (ref) v_u_7
				p_u_49.wDecor = v_u_402
				v_u_7.Open(p_u_49, 8)
			end
			local v411 = v384 == v_u_402 and v_u_16 or v_u_19
			v_u_4.Button(v109, v409, v_u_407, 416, v404, 322, 62, v410, v411 or v_u_15, 16)
			local v412 = "Decor" .. v_u_402
			local v413 = v405 and (v_u_59 and "\224\184\161\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167" or "OWNED") or v_u_3.Integer(v_u_403[1]) .. (v_u_59 and " \224\185\128\224\184\158\224\184\138\224\184\163" or " GEMS")
			local function v414()
				-- upvalues: (copy) v_u_406, (copy) p_u_49, (copy) v_u_402, (copy) v_u_54, (ref) v_u_6, (copy) v_u_59, (copy) v_u_407, (ref) v_u_3, (copy) v_u_403, (copy) v_u_69
				if v_u_406 then
					p_u_49:Confirm(v_u_407 .. "   /   " .. v_u_3.Integer(v_u_403[1]) .. (v_u_59 and " \224\185\128\224\184\158\224\184\138\224\184\163\224\184\159\224\185\137\224\184\178?" or " BLUE GEMS?"), function()
						-- upvalues: (ref) v_u_69, (ref) v_u_402
						v_u_69("decor", v_u_402)
					end)
				else
					p_u_49:Toast(v_u_402 == 4 and not v_u_54.heroes[v_u_6.actor] and (v_u_59 and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\184\162\224\184\184\224\184\153\224\184\139\224\184\173\224\184\129\224\185\136\224\184\173\224\184\153" or "UNLOCK YUN-SEO FIRST") or (v_u_59 and "\224\184\149\224\184\163\224\184\167\224\184\136\224\184\170\224\184\173\224\184\154\224\185\128\224\184\158\224\184\138\224\184\163\224\185\129\224\184\165\224\184\176\224\184\130\224\184\173\224\184\135\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181" or "CHECK GEMS OR OWNERSHIP"), true)
				end
			end
			local v415 = v_u_406 and v_u_15 or v_u_12
			v_u_4.Button(v109, v412, v413, 748, v404, 310, 62, v414, v415 or v_u_15, 17)
		end
		local function v416()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 3)
		end
		local v417 = v_u_19
		v_u_4.Button(v109, "DecorBack", v_u_59 and "\224\184\129\224\184\165\224\184\177\224\184\154\224\184\163\224\185\137\224\184\178\224\184\153\224\184\132\224\185\137\224\184\178" or "SHOP", 22, 466, 303, 70, v416, v417 or v_u_15, 18)
		local v418 = (v_u_59 and "\224\184\149\224\184\129\224\185\129\224\184\149\224\185\136\224\184\135\224\185\128\224\184\151\224\185\136\224\184\178\224\184\153\224\184\177\224\185\137\224\184\153   /   " or "STYLE ONLY   /   ") .. v_u_3.Integer(v_u_54.gems) .. (v_u_59 and " \224\185\128\224\184\158\224\184\138\224\184\163\224\184\159\224\185\137\224\184\178" or " BLUE GEMS")
		local v419 = v_u_14
		v_u_4.Text(v109, "Cosmetic", v418, 329, 465, 729, 70, 18, v419 or v_u_18, Enum.TextXAlignment.Center)
	else
		for v420, v421 in ipairs({
			"Punch",
			"Podo",
			"Tori",
			"Sori",
			"Nuri",
			"Mir"
		}) do
			local v422 = v_u_29(v109, "Rate" .. v420, 22 + (v420 - 1) * 174, 115, 164, 181, v_u_12)
			local v423 = 4 + v420
			v_u_6.art(v422, "Prize" .. v423, 4, v423, 24, 6, 115)
			local v424 = v420 >= 5 and v_u_14 or v_u_18
			v_u_4.Text(v422, "Name", v421, 0, 116, 164, 29, 16, v424 or v_u_18, Enum.TextXAlignment.Center)
			local v425 = v_u_6.weights[v420] / 1000 .. "%"
			local v426 = v_u_17
			v_u_4.Text(v422, "Odds", v425, 0, 145, 164, 30, 15, v426 or v_u_18, Enum.TextXAlignment.Center)
		end
		local v427 = v_u_14
		v_u_4.Text(v109, "Pity", v_u_59 and "\224\184\129\224\184\178\224\184\163\224\184\177\224\184\153\224\184\149\224\184\181\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149\224\185\131\224\184\154\224\184\151\224\184\181\224\185\136 12 \224\184\171\224\184\178\224\184\129\224\184\162\224\184\177\224\184\135\224\185\132\224\184\161\224\185\136\224\185\132\224\184\148\224\185\137   /   \224\184\153\224\184\185\224\184\163\224\184\181 99.9%   \224\184\161\224\184\181\224\184\163\224\185\140 0.1%" or "FIRST SECRET BY EGG 12   /   NURI 99.9%   MIR 0.1%", 12, 301, 1056, 39, 16, v427 or v_u_18, Enum.TextXAlignment.Center)
		local v428 = v_u_5.stampOdds
		local v429 = string.format
		local v430 = v428.secret
		local v431 = string.format("%.2f", v430 * 100 / v428.total):gsub("%.00$", "") .. "%"
		local v432 = v428.mythic
		local v433 = v429(v_u_59 and "\224\184\149\224\185\136\224\184\173\224\184\129\224\184\178\224\184\163\224\184\170\224\184\184\224\185\136\224\184\161  /  \224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\184\149 2 \224\184\138\224\184\180\224\185\137\224\184\153 \224\184\138\224\184\180\224\185\137\224\184\153\224\184\165\224\184\176 %s    \224\184\161\224\184\180\224\184\152\224\184\180\224\184\129 2 \224\184\138\224\184\180\224\185\137\224\184\153 \224\184\138\224\184\180\224\185\137\224\184\153\224\184\165\224\184\176 %s" or "PER ROLL  /  2 SECRET %s EACH   2 MYTHIC %s EACH", v431, string.format("%.2f", v432 * 100 / v428.total):gsub("%.00$", "") .. "%")
		v_u_4.Text(v109, "GearRates", v433, 12, 341, 1056, 39, 16, v_u_18, Enum.TextXAlignment.Center)
		local v434 = string.format
		local v435 = v428.ore
		local v436 = string.format("%.2f", v435 * 100 / v428.total):gsub("%.00$", "") .. "%"
		local v437 = v428.crest
		local v438 = string.format("%.2f", v437 * 100 / v428.total):gsub("%.00$", "") .. "%"
		local v439 = v428.scroll
		local v440 = v434(v_u_59 and "\224\184\149\224\185\136\224\184\173\224\184\149\224\184\163\224\184\178  /  10 \224\185\129\224\184\163\224\185\136 %s   /   2 \224\184\149\224\184\163\224\184\178 %s   /   \224\184\132\224\184\177\224\184\161\224\184\160\224\184\181\224\184\163\224\185\140 %s" or "PER STAMP  /  10 ORE %s   /   2 CREST %s   /   SCROLL %s", v436, v438, string.format("%.2f", v439 * 100 / v428.total):gsub("%.00$", "") .. "%")
		local v441 = v_u_17
		v_u_4.Text(v109, "Other", v440, 12, 380, 1056, 37, 16, v441 or v_u_18, Enum.TextXAlignment.Center)
		v_u_4.Text(v109, "Box", v_u_59 and "\224\184\132\224\184\163\224\184\154 10 \224\184\149\224\184\163\224\184\178 \224\184\163\224\184\177\224\184\154\224\184\130\224\184\173\224\184\135\224\184\130\224\184\167\224\184\177\224\184\141 (\224\185\132\224\184\138\224\184\153\224\184\181\224\185\136 1%)   /   \224\184\171\224\184\165\224\184\177\224\184\135\224\184\132\224\184\163\224\184\154 30 \224\184\149\224\184\163\224\184\178\224\184\149\224\185\136\224\184\173\224\184\167\224\184\177\224\184\153 \224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\137\224\184\158\224\184\178\224\184\176\224\185\128\224\184\129\224\184\181\224\184\162\224\184\163\224\185\140" or "10 STAMPS \226\128\162 GIFT (1% SHINY)    /    AFTER 30 PER DAY \226\128\162 GEAR ROLLS ONLY", 12, 420, 1056, 37, 16, v_u_18, Enum.TextXAlignment.Center)
		local function v442()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 2)
		end
		local v443 = v_u_19
		v_u_4.Button(v109, "TrainRateRaid", v_u_59 and "\224\185\128\224\184\163\224\184\148" or "RAID", 22, 469, 508, 65, v442, v443 or v_u_15, 18)
		local function v444()
			-- upvalues: (ref) v_u_7, (copy) p_u_49
			v_u_7.Open(p_u_49, 3)
		end
		v_u_4.Button(v109, "TrainRateShop", v_u_59 and "\224\184\163\224\185\137\224\184\178\224\184\153\224\184\132\224\185\137\224\184\178" or "SHOP", 538, 469, 519, 65, v444, v_u_15, 18)
	end
end
return v_u_7
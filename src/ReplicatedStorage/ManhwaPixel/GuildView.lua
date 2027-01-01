-- Path : ReplicatedStorage.ManhwaPixel.GuildView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.GuildStyle)
local v_u_5 = require(script.Parent.GuildCrops)
local v_u_6 = require(script.Parent.GuildExpeditionView)
local v_u_7 = v_u_2.C
local v_u_8 = v_u_3.Text
local v_u_9 = v_u_3.Button
local v_u_10 = v_u_3.Panel
local v_u_11 = {}
local v_u_12 = require(script.Parent.LootNotices)
function v_u_11.DamageRows(p13, p14) -- name: DamageRows
	-- upvalues: (copy) v_u_1
	local _, v15 = v_u_1.GuildBossProgress(p13, p14)
	local v16 = {}
	local v17 = {}
	for v18, v19 in pairs(v15) do
		if not tonumber(v18) or v19 <= 0 then
			continue
		end
		local v20 = {
			["id"] = tonumber(v18),
			["damage"] = v19
		}
		table.insert(v16, v20)
		v17[tostring(v18)] = true
	end
	for v21 in pairs(p13.members or {}) do
		if not tonumber(v21) or v17[tostring(v21)] then
			continue
		end
		local v22 = {
			["id"] = nil,
			["damage"] = 0,
			["id"] = tonumber(v21)
		}
		table.insert(v16, v22)
	end
	table.sort(v16, function(p23, p24)
		if p23.damage == p24.damage then
			return p23.id < p24.id
		else
			return p23.damage > p24.damage
		end
	end)
	return v16
end
local function v_u_49(p_u_25, p26, p_u_27, p_u_28) -- name: scores
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_8, (copy) v_u_7, (copy) v_u_9, (copy) v_u_49, (copy) v_u_11
	local v_u_29 = Enum.TextXAlignment.Center
	local v_u_30 = v_u_3.Page(p_u_25, "GUILD DAMAGE TODAY", 982, 622, function()
		-- upvalues: (copy) p_u_25, (copy) p_u_27
		p_u_25.guildTier = p_u_27
		p_u_25.guildPage = "BOSS"
		p_u_25:Guild()
	end)
	local v31 = v_u_2.MenuSteps(p_u_25)
	p_u_25.modalPage = "guild_damage"
	local v32 = v_u_1.GuildTiers[p_u_27]
	local v_u_33 = v_u_1.GuildBossProgress(p26, p_u_27)
	v_u_8(v_u_30, "RankTier", v32.name .. " / " .. v_u_1.Enemies[v32.enemy].name, 24, 49, 615, 43, 22, v_u_7.gold)
	v_u_9(v_u_30, "RankRefresh", "REFRESH", 666, 45, 292, 50, function()
		-- upvalues: (copy) p_u_25, (copy) v_u_30, (ref) v_u_49, (copy) p_u_27, (copy) p_u_28
		p_u_25:Request("GuildRefresh", {}, function()
			-- upvalues: (ref) v_u_30, (ref) p_u_25, (ref) v_u_49, (ref) p_u_27, (ref) p_u_28
			if v_u_30.Parent and p_u_25.social.guild then
				v_u_49(p_u_25, p_u_25.social.guild, p_u_27, p_u_28)
			end
		end)
	end, v_u_7.blue, 18)
	v_u_8(v_u_30, "RankInfo", "DAILY DAMAGE / SHARE OF TEAM TOTAL", 24, 98, 928, 32, 16, v_u_7.muted)
	if v31() then
		local v_u_34 = v_u_11.DamageRows(p26, p_u_27)
		local v_u_35 = v_u_2.Scroll(v_u_30, 24, 138, 938, 450, #v_u_34 * 69 + 6)
		local v36 = {}
		for _, v_u_37 in ipairs(v_u_34) do
			v36[v_u_37.id] = function(p38, p39)
				-- upvalues: (copy) v_u_37
				if p39 then
					v_u_37.label = (p38 or p39) .. "  @" .. p39
					if v_u_37.who and v_u_37.who.Parent then
						v_u_37.who.Text = v_u_37.label
					end
				end
			end
		end
		p_u_28(v36)
		v_u_2.MountRows(v_u_35, #v_u_34, 1, 69, function(p40)
			-- upvalues: (copy) v_u_34, (copy) p_u_25, (ref) v_u_2, (copy) v_u_35, (ref) v_u_7, (copy) v_u_33, (ref) v_u_8, (copy) v_u_29
			local v41 = v_u_34[p40]
			local v42 = p_u_25.p.userId == v41.id
			local v43 = v_u_2.Frame(v_u_35, "Damage_" .. v41.id, 2, (p40 - 1) * 69, 912, 63, v42 and Color3.fromHex("134344") or v_u_7.bg)
			local v44 = p40 == 1 and v_u_7.gold or (v42 and v_u_7.green or v_u_7.cyan)
			local v45 = v_u_33 > 0 and (v41.damage / v_u_33 or 0) or 0
			local v46 = v_u_2.Frame
			local v47 = 912 * v45
			v46(v43, "Share", 0, 59, math.floor(v47), 4, v44)
			v_u_8(v43, "Position", v41.damage == 0 and "-" or "#" .. p40, 6, 4, 74, 49, 20, v44, v_u_29)
			local v48 = v_u_8(v43, "Contributor", v41.label or "#" .. v41.id, 90, 4, 398, 49, 20, v_u_7.silver)
			v48.AutoLocalize = false
			v41.who = v48
			v_u_8(v43, "Amount", v_u_2.Integer(v41.damage), 498, 4, 266, 49, 21, v44, Enum.TextXAlignment.Right)
			v_u_8(v43, "Percent", string.format("%.1f%%", 100 * v45), 776, 4, 130, 49, 16, v_u_7.muted, v_u_29)
		end, "nextFrame", nil, 1)
	end
end
local function v_u_58(p50, p51, p52, p53, p54, p55) -- name: emblem
	-- upvalues: (copy) v_u_4, (copy) v_u_7, (copy) v_u_5
	local v56 = Instance.new("ImageLabel")
	v56.Name = "GuildEmblem"
	v56.BackgroundTransparency = 1
	v56.Image = v_u_4.Atlas
	v56.ImageColor3 = p55 or v_u_7.silver
	v56.ResampleMode = Enum.ResamplerMode.Pixelated
	local v57 = v_u_5[v_u_4.Index(p51, #v_u_5)]
	v56.ImageRectOffset = Vector2.new(v57.x, v57.y)
	v56.ImageRectSize = Vector2.new(v57.s, v57.s)
	v56.Position = UDim2.fromOffset(p52, p53)
	v56.Size = UDim2.fromOffset(p54, p54)
	v56.ZIndex = p50.ZIndex + 2
	v56.Parent = p50
	return v56
end
local function v_u_67(p59, p60, p61, p62, p63) -- name: banner
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_2, (copy) v_u_7, (copy) v_u_58
	local v64 = v_u_4.Normalize(p60)
	local v65 = Color3.fromHex(v_u_4.Colors[v64.color])
	local v66 = v_u_10(p59, "GuildBanner", p61, p62, p63, p63, v65)
	v_u_2.Frame(v66, "BannerFill", 3, 3, p63 - 6, p63 - 6, v65:Lerp(v_u_7.bg, 0.25))
	v_u_58(v66, v64.icon, 10, 10, p63 - 20, Color3.fromHex(v_u_4.Colors[v64.icolor]))
	return v66
end
function v_u_11.Directory(p_u_68, p_u_69, p_u_70) -- name: Directory
	local v_u_71 = {}
	local v_u_72 = {}
	return function(p73) -- name: bind
		-- upvalues: (copy) p_u_70, (copy) p_u_68, (copy) v_u_71, (copy) v_u_72, (copy) p_u_69
		local v74 = p_u_70()
		local v_u_75 = {}
		for v76, v77 in pairs(p73) do
			local v78 = p_u_68:GetPlayerByUserId(v76)
			local v79 = v_u_71[v76]
			if v78 then
				v79 = {
					["display"] = v78.DisplayName,
					["user"] = v78.Name,
					["untilAt"] = v74 + 600
				}
				v_u_71[v76] = v79
			end
			if v79 then
				v77(v79.display, v79.user)
			end
			if v79 and v79.untilAt > v74 then
				continue
			end
			if v76 <= 0 then
				v77(nil, nil)
			else
				if not v_u_72[v76] then
					table.insert(v_u_75, v76)
				end
				v_u_72[v76] = v77
			end
		end
		if #v_u_75 ~= 0 then
			task.spawn(function()
				-- upvalues: (ref) p_u_69, (copy) v_u_75, (ref) v_u_71, (ref) p_u_70, (ref) v_u_72
				local function v80()
					-- upvalues: (ref) p_u_69, (ref) v_u_75
					return p_u_69:GetUserInfosByUserIdsAsync(v_u_75)
				end
				local v81, v82 = pcall(v80)
				local v83 = {}
				if v81 then
					for _, v84 in ipairs(v82) do
						if not v84.Username or v84.Username == "" then
							continue
						end
						v83[v84.Id] = v84
					end
				end
				for _, v85 in ipairs(v_u_75) do
					local v86 = v83[v85]
					local v87 = v_u_71[v85] or {}
					if v86 then
						v87.display = v86.DisplayName
						v87.user = v86.Username
					end
					v87.untilAt = p_u_70() + (v86 and 600 or 15)
					v_u_71[v85] = v87
					local v88 = v_u_72[v85]
					v_u_72[v85] = nil
					v88(v87.display, v87.user)
				end
			end)
		end
	end
end
local function v_u_89() -- name: loadActivity
	return script.Parent.Command:InvokeServer("guild-presence", "GuildPresence", {})
end
function v_u_11.Elapsed(p90) -- name: Elapsed
	local v91 = math.floor(p90)
	local v92 = math.max(0, v91)
	if v92 < 86400 then
		local v93 = string.format
		local v94 = v92 / 3600
		local v95 = math.floor(v94)
		local v96 = v92 / 60
		return v93("%02d:%02d:%02d", v95, math.floor(v96) % 60, v92 % 60)
	end
	local v97 = string.format
	local v98 = v92 / 86400
	local v99 = math.floor(v98)
	local v100 = v92 / 3600
	local v101 = math.floor(v100) % 24
	local v102 = v92 / 60
	return v97("%dD %02d:%02d", v99, v101, math.floor(v102) % 60)
end
local function v_u_193(p_u_103, p104, p105, p106, p107, p_u_108, p109) -- name: roster
	-- upvalues: (copy) v_u_7, (copy) v_u_2, (copy) v_u_8, (copy) v_u_3, (copy) v_u_9, (copy) v_u_11
	local v_u_110 = p_u_103.p.guildId
	local v_u_111 = Enum.TextXAlignment.Center
	local v112 = Color3.fromHex("54f5a3")
	local v113 = Color3.fromHex("afbed2")
	local v_u_114 = {}
	local v115 = {}
	local v_u_116 = {}
	local v_u_117 = {
		{ "ONLINE", v112 },
		{ "OFFLINE", v113 },
		{ "NO DATA YET", v_u_7.muted }
	}
	p104.GuildSectionTitle.Size = UDim2.fromOffset(310, 26)
	local v118 = p106.owner
	if tonumber(v118) == p_u_103.p.userId then
		p104.GuildSectionTitle.Text = "TAP A MEMBER TO MANAGE"
	end
	for v119, v120 in ipairs(v_u_117) do
		local v121 = v_u_2.Frame(p104, "PresenceSummary" .. v119, 490 + (v119 - 1) * 220, 125, 211, 38, v120[2]:Lerp(v_u_7.bg, 0.87))
		v_u_2.Frame(v121, "Accent", 0, 0, 4, 38, v120[2])
		v_u_8(v121, "SummaryLabel", v120[1], 12, 1, 143, 36, 17, v120[2], v_u_111)
		v_u_116[v119] = v_u_8(v121, "MemberCount", "...", 157, 1, 49, 36, 21, v_u_7.silver, v_u_111)
	end
	for v122, v123 in pairs(p106.members or {}) do
		local v124 = tonumber(v122)
		if not v124 then
			continue
		end
		local v125 = {
			["id"] = v124
		}
		local v126 = p106.owner
		v125.role = v124 == tonumber(v126) and 3 or (type(v123) == "table" and (v123.role or 1) or 1)
		table.insert(v_u_114, v125)
	end
	local v127 = p106.owner
	local v_u_128 = tonumber(v127) == p_u_103.p.userId
	local v129 = p106.members
	local v130 = p_u_103.p.userId
	local v131 = v129[tostring(v130)]
	local v132
	if type(v131) == "table" then
		v132 = v131.role == 2
	else
		v132 = false
	end
	local v_u_133 = 0
	for _, v134 in ipairs(v_u_114) do
		if v134.role ~= 2 then
			continue
		end
		v_u_133 = v_u_133 + 1
	end
	if v132 then
		p104.GuildSectionTitle.Text = "TAP A MEMBER TO MANAGE"
	end
	local v_u_135 = v_u_2.Scroll(p105, 5, 6, 968, 398, #v_u_114 * 82 + 4)
	v_u_135.Name = "GuildRoster"
	for v136, v_u_137 in ipairs(v_u_114) do
		if (v136 - 1) % 4 == 0 and not p109() then
			return
		end
		local v138 = v_u_137.id == p_u_103.p.userId
		local v139 = v_u_2.Frame(v_u_135, "GuildMember_" .. v_u_137.id, 4, (v136 - 1) * 82 + 2, 951, 76, v138 and Color3.fromHex("14394b") or Color3.fromHex("102532"))
		v_u_137.card = v139
		v_u_137.edge = v_u_2.Frame(v139, "StateStripe", 0, 0, 5, 76, v113)
		local v_u_140 = v_u_8(v139, "MemberName", "...", 20, 5, 275, 34, 23, v138 and v_u_7.cyan or v_u_7.silver)
		local v_u_141 = v_u_8(v139, "MemberUsername", "", 20, 39, 275, 29, 17, v_u_7.muted)
		v_u_140.AutoLocalize = false
		v_u_141.AutoLocalize = false
		local v142 = v_u_137.role == 3 and v_u_7.gold or (v_u_137.role == 2 and v_u_7.cyan or v_u_7.muted)
		v_u_8(v139, "MemberRole", ({
			[3] = "LEADER",
			[2] = "CO-LEADER",
			[1] = "MEMBER"
		})[v_u_137.role] or "MEMBER", 302, 14, 137, 46, 17, v142, v_u_111)
		v_u_137.badge = v_u_2.Frame(v139, "StatusBadge", 452, 17, 153, 42, v_u_7.bg)
		v_u_137.dot = v_u_2.Frame(v_u_137.badge, "Dot", 10, 15, 12, 12, v113)
		v_u_137.status = v_u_8(v_u_137.badge, "MemberStatus", "CHECKING", 27, 0, 121, 42, 17, v113, v_u_111)
		v_u_137.since = v_u_8(v139, "ActivityLabel", "", 610, 5, 155, 26, 15, v_u_7.muted, v_u_111)
		v_u_137.elapsed = v_u_8(v139, "Elapsed", "", 608, 32, 159, 36, 18, v_u_7.silver, v_u_111)
		v_u_2.Frame(v139, "TimeDivider", 772, 13, 2, 50, Color3.fromHex("284459"))
		v_u_137.when = v_u_8(v139, "EventLabel", "", 780, 5, 165, 26, 15, v_u_7.muted, v_u_111)
		v_u_137.stamp = v_u_8(v139, "LocalTime", "", 780, 32, 165, 36, 17, v_u_7.silver, v_u_111)
		if not v138 and (v_u_128 or v132 and v_u_137.role == 1) then
			local v_u_143 = v_u_137.id
			local v_u_144 = Instance.new("TextButton")
			v_u_144.Name = "Manage_" .. v_u_143
			v_u_144.Text = ""
			v_u_144.BackgroundTransparency = 1
			local function v150() -- name: openMember
				-- upvalues: (copy) v_u_135, (copy) p_u_103, (copy) v_u_140, (copy) v_u_141, (copy) v_u_143, (ref) v_u_3, (copy) v_u_128, (ref) v_u_8, (ref) v_u_7, (copy) v_u_111, (copy) v_u_137, (ref) v_u_133, (ref) v_u_9, (copy) v_u_110
				if v_u_135.Parent then
					local function v145()
						-- upvalues: (ref) p_u_103
						p_u_103.guildPage = "MEMBERS"
						p_u_103:Guild()
					end
					local v146 = v_u_140.Text .. "  " .. v_u_141.Text .. "  #" .. v_u_143
					local v_u_147 = v_u_3.Page(p_u_103, "GUILD MEMBER", 736, v_u_128 and 510 or 415, v145)
					p_u_103.modalPage = "guild_member"
					v_u_8(v_u_147, "ConfirmName", v146, 20, 59, 696, 60, 24, v_u_7.gold, v_u_111).AutoLocalize = false
					v_u_8(v_u_147, "ReviewStatus", v_u_137.status.Text, 30, 130, 300, 45, 21, v_u_137.status.TextColor3, v_u_111)
					v_u_8(v_u_147, "ReviewTime", v_u_137.elapsed.Text, 350, 130, 350, 45, 22, v_u_7.silver, v_u_111)
					local v148 = v_u_128 and 92 or 0
					if v_u_128 then
						v_u_8(v_u_147, "DeputyCount", "CO-LEADERS " .. v_u_133 .. " / 3", 24, 194, 272, 60, 17, v_u_7.cyan, v_u_111)
						local v_u_149 = v_u_137.role ~= 2
						v_u_9(v_u_147, "SetRank", v_u_149 and "PROMOTE TO CO-LEADER" or "RETURN TO MEMBER", 304, 193, 405, 63, function()
							-- upvalues: (copy) v_u_147, (ref) p_u_103, (copy) v_u_149, (ref) v_u_133, (ref) v_u_143, (ref) v_u_110
							if v_u_147.Parent and not p_u_103.busy then
								if v_u_149 and v_u_133 >= 3 then
									p_u_103:Toast("MAXIMUM 3 CO-LEADERS", true)
								else
									p_u_103:Request("GuildSetRole", {
										["target"] = v_u_143,
										["guildId"] = v_u_110,
										["role"] = v_u_149 and 2 or 1
									}, function()
										-- upvalues: (ref) v_u_147, (ref) p_u_103
										if v_u_147.Parent then
											p_u_103.guildPage = "MEMBERS"
											p_u_103:Guild()
										end
									end)
								end
							else
								return
							end
						end, v_u_149 and (v_u_133 < 3 and v_u_7.green or v_u_7.line) or v_u_7.orange, 18)
					end
					v_u_8(v_u_147, "RemovalWarning", "REMOVE THIS PLAYER FROM YOUR GUILD?", 28, 198 + v148, 680, 65, 21, v_u_7.silver, v_u_111)
					v_u_9(v_u_147, "CancelKick", "CANCEL", 25, 299 + v148, 325, 78, v145, v_u_7.blue, 22)
					v_u_9(v_u_147, "KickMember", "REMOVE MEMBER", 370, 299 + v148, 337, 78, function()
						-- upvalues: (copy) v_u_147, (ref) p_u_103, (ref) v_u_143, (ref) v_u_110
						if v_u_147.Parent and not p_u_103.busy then
							p_u_103:Request("GuildKick", {
								["target"] = nil,
								["guildId"] = nil,
								["confirm"] = true,
								["target"] = v_u_143,
								["guildId"] = v_u_110
							}, function()
								-- upvalues: (ref) p_u_103, (ref) v_u_147
								p_u_103.guildStatusCache = nil
								if v_u_147.Parent then
									p_u_103.guildPage = "MEMBERS"
									p_u_103:Guild()
								end
							end)
						end
					end, v_u_7.red, 20)
				end
			end
			v_u_144.Activated:Connect(v150)
			v_u_2.Actions[v_u_144] = v150
			v_u_144.Destroying:Connect(function()
				-- upvalues: (ref) v_u_2, (copy) v_u_144
				v_u_2.Actions[v_u_144] = nil
			end)
			v_u_144.Parent = v139
			v_u_144.Size = UDim2.fromScale(1, 1)
			v_u_144.Position = UDim2.fromOffset(0, 0)
			v_u_144.ZIndex = v139.ZIndex + 12
			v_u_8(v139, "ManageArrow", ">", 929, 0, 20, 76, 20, v_u_7.gold, v_u_111)
			v_u_137.stamp.Size = UDim2.fromOffset(144, 36)
			v_u_137.when.Size = UDim2.fromOffset(144, 26)
		end
		v115[v_u_137.id] = function(p151, p152)
			-- upvalues: (copy) v_u_140, (copy) v_u_141
			if v_u_140.Parent then
				v_u_140.AutoLocalize = not p152
				v_u_140.Text = not p152 and "NAME UNAVAILABLE" or ((not p151 or (p151 == "" or not p151)) and (p152 or "NAME UNAVAILABLE") or p151)
				v_u_141.Text = p152 and "@" .. p152 or ""
			end
		end
	end
	p107(v115)
	local v_u_153 = 0
	local v_u_154 = 0
	local function v_u_172(p155) -- name: update
		-- upvalues: (ref) v_u_153, (ref) v_u_154, (copy) v_u_114, (copy) v_u_117, (ref) v_u_7, (copy) v_u_116
		v_u_153 = p155.now
		v_u_154 = os.clock()
		local v156 = { 0, 0, 0 }
		for _, v157 in ipairs(v_u_114) do
			local v158 = p155.rows
			local v159 = v157.id
			local v160 = v158[tostring(v159)]
			v157.kind = v160 and (v160.online and 1 or 2) or 3
			local v161 = v157.kind
			v156[v161] = v156[v161] + 1
			local v162 = v_u_117[v157.kind]
			local v163, v164 = unpack(v162)
			v157.status.Text = v163
			v157.status.TextColor3 = v164
			v157.edge.BackgroundColor3 = v164
			v157.dot.BackgroundColor3 = v164
			v157.badge.BackgroundColor3 = v164:Lerp(v_u_7.bg, 0.84)
			local v165
			if v160 then
				v165 = v160.at
			else
				v165 = v160
			end
			v157.at = v165
			v157.since.Text = v157.at and (v160.online and "TIME ONLINE" or "TIME AWAY") or ""
			v157.when.Text = v157.at and (v160.online and "SESSION START" or "LAST SEEN") or ""
			v157.stamp.Text = v157.at and (DateTime.fromUnixTimestamp(v157.at):FormatLocalTime("DD/MM HH:mm", "en-us") or "") or ""
			if v157.at then
				continue
			end
			v157.elapsed.Text = "-"
		end
		for v166, v167 in ipairs(v156) do
			v_u_116[v166].Text = tostring(v167)
		end
		table.sort(v_u_114, function(p168, p169)
			if p168.kind == p169.kind then
				if p168.kind == 2 and p168.at ~= p169.at then
					return (p168.at or 0) > (p169.at or 0)
				elseif p168.role == p169.role then
					return p168.id < p169.id
				else
					return p168.role > p169.role
				end
			else
				return p168.kind < p169.kind
			end
		end)
		for v170, v171 in ipairs(v_u_114) do
			v171.card.Position = UDim2.fromOffset(4, (v170 - 1) * 82 + 2)
		end
	end
	local function v_u_181() -- name: refresh
		-- upvalues: (copy) p_u_108, (copy) v_u_135, (copy) p_u_103, (copy) v_u_110, (copy) v_u_172, (ref) v_u_153, (ref) v_u_154, (copy) v_u_114
		local v173 = p_u_108
		local v175, v175 = pcall(v173)
		local v176 = v_u_135.Parent and (p_u_103.overlay and v_u_135:IsDescendantOf(p_u_103.overlay))
		if v176 then
			v176 = p_u_103.p.guildId == v_u_110
		end
		if v176 then
			if v175 and (v175 and (v175.ok and v175.guildId == v_u_110)) then
				p_u_103.guildStatusCache = {
					["data"] = v175,
					["at"] = os.clock()
				}
				v_u_172(v175)
			elseif v_u_153 == 0 or os.clock() - v_u_154 > 35 then
				local v177 = os.time()
				local v178 = {}
				for _, v179 in ipairs(v_u_114) do
					if not game:GetService("Players"):GetPlayerByUserId(v179.id) then
						continue
					end
					local v180 = v179.id
					v178[tostring(v180)] = {
						["online"] = true
					}
				end
				v_u_172({
					["rows"] = v178,
					["now"] = v177
				})
				return false
			end
			if v175 then
				if v175 then
					v175 = v175.ok
				end
			end
			return v175
		end
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_103, (copy) v_u_110, (copy) v_u_172, (ref) v_u_154, (copy) v_u_135, (copy) v_u_181, (ref) v_u_153, (copy) v_u_114, (ref) v_u_11, (ref) v_u_7
		local v182 = p_u_103.guildStatusCache
		local v183
		if v182 and (v182.data.guildId == v_u_110 and os.clock() - v182.at < 15) then
			v_u_172(v182.data)
			v_u_154 = v182.at
			v183 = v182.at + 2.1
		else
			v183 = 0
		end
		while true do
			local v184 = v_u_135.Parent and (p_u_103.overlay and v_u_135:IsDescendantOf(p_u_103.overlay))
			if v184 then
				v184 = p_u_103.p.guildId == v_u_110
			end
			if not v184 then
				return
			end
			if v183 <= os.clock() then
				local v185 = v_u_181()
				local v186 = v_u_135.Parent and (p_u_103.overlay and v_u_135:IsDescendantOf(p_u_103.overlay))
				if v186 then
					v186 = p_u_103.p.guildId == v_u_110
				end
				if not v186 then
					return
				end
				v183 = os.clock() + (v185 and 15 or 4)
			end
			local v187 = v_u_153
			local v188 = os.clock() - v_u_154
			local v189 = v187 + math.floor(v188)
			for _, v190 in ipairs(v_u_114) do
				if not v190.at then
					continue
				end
				local v191 = v_u_11.Elapsed(v189 - v190.at)
				local v192
				if v190.kind == 2 then
					v192 = v189 - v190.at >= 86400
				else
					v192 = false
				end
				v190.elapsed.TextColor3 = v192 and v_u_7.orange or v_u_7.silver
				if v192 then
					v190.since.Text = "AWAY 24H+"
				end
				if v190.elapsed.Text == v191 then
					continue
				end
				v190.elapsed.Text = v191
			end
			task.wait(1)
		end
	end)
end
function v_u_11.Attach(p194, p195, p_u_196) -- name: Attach
	-- upvalues: (copy) v_u_11, (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (copy) v_u_10, (copy) v_u_7, (copy) v_u_6, (copy) v_u_9, (copy) v_u_8, (copy) v_u_67, (copy) v_u_4, (copy) v_u_58, (copy) v_u_12, (copy) v_u_49, (copy) v_u_193, (copy) v_u_89
	local v_u_197 = p195 or v_u_11.Directory(game:GetService("Players"), game:GetService("UserService"), os.clock)
	function p194.Guild(p_u_198) -- name: Guild
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_1, (ref) v_u_10, (ref) v_u_7, (ref) v_u_6, (ref) v_u_9, (ref) v_u_8, (ref) v_u_67, (ref) v_u_4, (ref) v_u_58, (ref) v_u_12, (ref) v_u_49, (ref) v_u_197, (ref) v_u_193, (copy) p_u_196, (ref) v_u_89
		local v_u_199 = p_u_198.p
		local v200 = p_u_198.social or {}
		local v_u_201 = v200.guild
		if p_u_198.overlay and p_u_198.modalPage == "guild" and p_u_198.overlay:GetAttribute("BossTextBound") ~= (p_u_198.guildPage == "BOSS" and true or nil) then
			p_u_198:Close(true)
		end
		local v202 = v_u_3.Page(p_u_198, "GUILD", 1200, 686)
		p_u_198.modalPage = "guild"
		local v203 = v_u_3.Frame(v202, "GuildBody", 24, 64, 1152, 594)
		local v204 = v_u_2.MenuSteps(p_u_198)
		p_u_198.guildQuestUpdate = nil
		p_u_198.guardianUpdate = nil
		v_u_1.WatchGemPreview(p_u_198, function()
			-- upvalues: (copy) p_u_198
			if p_u_198.p.guildId ~= "" or p_u_198.guildPage == "BOARD" then
				p_u_198:Guild()
			end
		end, true)
		if v204() then
			local function v207(p205, p206) -- name: request
				-- upvalues: (copy) p_u_198
				p_u_198:Request(p205, p206 or {}, function()
					-- upvalues: (ref) p_u_198
					p_u_198:Guild()
				end)
			end
			if v_u_199.guildId == "" then
				if p_u_198.guildPage == "BOARD" and next(v_u_199.guildExpeditions or {}) then
					local v208 = v_u_10(v203, "ReturningExpeditions", 80, 32, 992, 422, v_u_7.line)
					v_u_6.Show(p_u_198, v208, v207)
					v_u_9(v203, "BackToGuilds", "BACK TO GUILDS", 80, 474, 992, 54, function()
						-- upvalues: (copy) p_u_198
						p_u_198.guildPage = "OVERVIEW"
						p_u_198:Guild()
					end, v_u_7.blue, 18)
					return
				else
					p_u_198.guildDraft = p_u_198.guildDraft or {
						["name"] = "",
						["color"] = 1,
						["icon"] = 1,
						["icolor"] = 10
					}
					local v_u_209 = p_u_198.guildDraft
					local v_u_210 = v_u_10(v203, "FoundGuild", 80, 0, 452, 548, v_u_7.line)
					v_u_8(v_u_210, "FoundTitle", "FOUND A GUILD", 16, 12, 420, 26, 24, v_u_7.gold)
					v_u_8(v_u_210, "FoundDescription", "LEAD YOUR ALLIANCE, COMPLETE SHARED QUESTS AND FIGHT THE DAILY GUARDIAN.", 16, 40, 420, 32, 13, v_u_7.muted)
					v_u_67(v_u_210, v_u_209, 16, 84, 96)
					v_u_8(v_u_210, "NameHint", "GUILD NAME (3-18 LETTERS)", 126, 82, 300, 25, 19, v_u_7.muted)
					local v_u_211 = v_u_2.Input(v_u_210, "NAME", 126, 108, 310, 50)
					v_u_211.Name = "GuildName"
					v_u_211.Text = v_u_209.name
					if p_u_198.gui:GetAttribute("ThaiText") then
						v_u_211.TextSize = 22
					end
					local function v218(p212, p_u_213, p214) -- name: palette
						-- upvalues: (ref) v_u_8, (copy) v_u_210, (ref) v_u_7, (ref) v_u_4, (ref) v_u_9, (copy) v_u_209, (copy) v_u_211, (copy) p_u_198
						v_u_8(v_u_210, p_u_213 .. "Title", p212, 16, p214 - 3, 420, 25, 19, v_u_7.muted)
						for v_u_215, v216 in ipairs(v_u_4.Colors) do
							local _, v217 = v_u_9(v_u_210, "GuildPick_" .. p_u_213 .. "_" .. v_u_215, "", 16 + (v_u_215 - 1) * 42, p214 + 23, 36, 36, function()
								-- upvalues: (ref) v_u_209, (copy) p_u_213, (copy) v_u_215, (ref) v_u_211, (ref) p_u_198
								v_u_209[p_u_213] = v_u_215
								v_u_209.name = v_u_211.Text:sub(1, 18)
								p_u_198:Guild()
							end, Color3.fromHex(v216))
							v217.BackgroundColor3 = Color3.fromHex(v216)
							v217.Parent.BackgroundColor3 = v217.BackgroundColor3
							if v_u_209[p_u_213] ~= v_u_215 then
								continue
							end
							v_u_8(v217, "Selected", "+", 0, 0, 24, 24, 20, v_u_215 == 10 and v_u_7.bg or v_u_7.silver, Enum.TextXAlignment.Center)
						end
					end
					if v204() then
						v218("BANNER COLOR", "color", 200)
						v_u_8(v_u_210, "EmblemTitle", "EMBLEM", 16, 272, 420, 25, 19, v_u_7.muted)
						if v204() then
							for v_u_219 = 1, #v_u_4.Emblems do
								local _, v220 = v_u_9(v_u_210, "GuildPick_icon_" .. v_u_219, "", (v_u_219 - 1) * 42 + 16, 298, 36, 36, function()
									-- upvalues: (copy) v_u_209, (copy) v_u_219, (copy) v_u_211, (copy) p_u_198
									v_u_209.icon = v_u_219
									v_u_209.name = v_u_211.Text:sub(1, 18)
									p_u_198:Guild()
								end, v_u_209.icon == v_u_219 and v_u_7.gold or v_u_7.line)
								v_u_58(v220, v_u_219, -1, -1, 26)
							end
							if v204() then
								v218("EMBLEM COLOR", "icolor", 350)
								v_u_9(v_u_210, "GuildCreate", "CREATE GUILD / 3,000", 16, 432, 420, 60, function()
									-- upvalues: (copy) v_u_209, (copy) v_u_211, (ref) v_u_4, (copy) p_u_198
									v_u_209.name = v_u_211.Text
									p_u_198:Request("GuildCreate", {
										["name"] = v_u_209.name,
										["style"] = v_u_4.Normalize(v_u_209)
									} or {}, function()
										-- upvalues: (ref) p_u_198
										p_u_198:Guild()
									end)
								end, v_u_199.gems >= 3000 and v_u_7.green or v_u_7.line, 24)
								v_u_8(v_u_210, "NameRule", "NAMES USE ROBLOX TEXT FILTERING. YOUR GUILD NAME CANNOT BE CHANGED LATER.", 16, 496, 420, 36, 18, v_u_7.muted)
								if v204() then
									local v221 = v_u_10(v203, "JoinGuild", 544, 0, 528, 548, v_u_7.line)
									v_u_8(v221, "JoinTitle", "JOIN A GUILD", 16, 12, 300, 26, 24, v_u_7.gold)
									local v_u_222 = v_u_2.Input(v221, "GUILD ID / LOADED NAME", 16, 46, 340, 44)
									v_u_222.Name = "GuildSearch"
									v_u_222.Text = p_u_198.guildSearch or ""
									if p_u_198.gui:GetAttribute("ThaiText") then
										v_u_222.TextSize = 22
									end
									v_u_9(v221, "GuildSearchAction", "SEARCH", 364, 45, 148, 46, function()
										-- upvalues: (copy) p_u_198, (copy) v_u_222
										p_u_198.guildSearch = v_u_222.Text
										if v_u_222.Text:match("^%d+$") then
											p_u_198:Request("GuildFind", {
												["id"] = v_u_222.Text
											} or {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										else
											p_u_198:Request("GuildBrowse", {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										end
									end, v_u_7.blue, 18)
									local v_u_223 = {}
									for _, v224 in ipairs(v200.guilds or {}) do
										if v_u_222.Text ~= "" and not (v_u_222.Text:match("^%d+$") or v224.name:lower():find(v_u_222.Text:lower(), 1, true)) then
											continue
										end
										table.insert(v_u_223, v224)
									end
									local v225 = v_u_2.Scroll
									local v226 = #v_u_223 * 82
									local v_u_227 = v225(v221, 8, 100, 512, 440, (math.max(440, v226)))
									v_u_227.Name = "GuildList"
									if #v_u_223 == 0 then
										v_u_8(v_u_227, "NoGuilds", "NO GUILDS SHOWN\nSEARCH TO REFRESH THE LIST OR ENTER A GUILD ID.", 22, 90, 468, 110, 18, v_u_7.muted, Enum.TextXAlignment.Center)
									end
									v_u_2.MountRows(v_u_227, #v_u_223, 1, 82, function(p228)
										-- upvalues: (copy) v_u_223, (ref) v_u_10, (copy) v_u_227, (ref) v_u_7, (ref) v_u_67, (ref) v_u_8, (ref) v_u_9, (copy) p_u_198
										local v_u_229 = v_u_223[p228]
										local v230 = v_u_10(v_u_227, "GuildResult_" .. v_u_229.id, 4, (p228 - 1) * 82, 490, 76, v_u_7.line)
										v_u_67(v230, v_u_229.style, 8, 8, 60)
										v_u_8(v230, "GuildName", v_u_229.name, 78, 9, 280, 24, 20, v_u_7.gold)
										v_u_8(v230, "GuildSummary", "LV " .. (v_u_229.level or 1) .. " / " .. (v_u_229.count or 0) .. " / " .. (v_u_229.cap or 51) .. " MEMBERS", 78, 37, 280, 18, 13, v_u_7.muted)
										v_u_8(v230, "GuildID", "#" .. v_u_229.id, 78, 55, 280, 16, 11, v_u_7.muted)
										v_u_9(v230, "GuildJoin_" .. v_u_229.id, "JOIN", 370, 15, 108, 46, function()
											-- upvalues: (copy) v_u_229, (ref) p_u_198
											p_u_198:Request("GuildJoin", {
												["id"] = v_u_229.id
											} or {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										end, v_u_7.green, 18)
									end, "nextFrame", nil, 1)
									if (v_u_199.guildLootBags or 0) > 0 then
										v_u_9(v203, "GuildBagOpen", "OPEN GUILD LOOT BAG  x" .. v_u_199.guildLootBags, 80, 550, 484, 44, function()
											-- upvalues: (copy) p_u_198
											p_u_198:Request("GuildBagOpen", {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										end, v_u_7.gold, 17)
									end
									if next(v_u_199.guildExpeditions or {}) then
										v_u_9(v203, "GuildReturnExpeditions", "RETURNING EXPEDITIONS", 583, 550, 488, 44, function()
											-- upvalues: (copy) p_u_198
											p_u_198.guildPage = "BOARD"
											p_u_198:Guild()
										end, v_u_7.purple, 17)
										v_u_12.Bind(p_u_198, v203:FindFirstChild("GuildReturnExpeditions"), "guildBoard", 20, -10, 9)
									end
								end
							else
								return
							end
						else
							return
						end
					else
						return
					end
				end
			elseif v_u_201 then
				local v231 = 0
				for _ in pairs(v_u_201.members or {}) do
					v231 = v231 + 1
				end
				local v232 = v_u_10(v203, "GuildHeader", 160, 0, 992, 118, v_u_7.line)
				v_u_67(v232, v_u_201.style, 10, 8, 98)
				v_u_8(v232, "GuildTitle", v_u_201.name or "HUNTERS #" .. v_u_199.guildId, 122, 8, 610, 30, 28, v_u_7.gold)
				v_u_8(v232, "GuildLevel", "LEVEL " .. v_u_201.level, 122, 42, 100, 18, 16, v_u_7.cyan)
				local v233 = v_u_201.xp
				for v234 = 1, v_u_201.level - 1 do
					v233 = v233 - v234 * 400
				end
				local v235 = v_u_201.level * 400
				v_u_8(v_u_2.Bar(v232, 226, 42, 190, 18, v_u_201.level >= 10 and v235 and v235 or v233, v235, v_u_7.cyan), "GuildXP", v_u_201.level >= 10 and "MAX" or v233 .. " / " .. v235 .. " XP", 0, -1, 190, 20, 11, v_u_7.silver, Enum.TextXAlignment.Center)
				v_u_8(v232, "GuildCount", "MEMBERS " .. v231 .. " / " .. v_u_1.GuildCapacity(v_u_201) .. "     OPEN GUILD", 122, 66, 560, 18, 13, v_u_7.muted)
				v_u_8(v232, "GuildID", "GUILD ID #" .. v_u_199.guildId, 122, 86, 560, 22, 12, v_u_7.muted)
				if v_u_1.GuildCapacity(v_u_201) > 60 then
					v_u_8(v232, "GuildBonus", "+30 ACTIVE", 588, 52, 196, 48, 19, v_u_7.green, Enum.TextXAlignment.Center)
				else
					local v236 = v_u_201.owner
					if tonumber(v236) == v_u_199.userId and not v_u_1.HasPass(v_u_199, "guild30") then
						v_u_9(v232, "GuildPlus30", "+30 MEMBERS", 588, 52, 196, 48, function()
							-- upvalues: (copy) p_u_198
							p_u_198:Shop("passes", "guild30")
						end, v_u_7.gold, 16)
					end
				end
				v_u_9(v232, "GuildRefresh", "REFRESH", 796, 52, 180, 48, function()
					-- upvalues: (copy) p_u_198
					p_u_198:Request("GuildRefresh", {}, function()
						-- upvalues: (ref) p_u_198
						p_u_198:Guild()
					end)
				end, v_u_7.blue, 18)
				if v204() then
					local v237 = v_u_10(v203, "GuildTabRail", 0, 0, 152, 594, v_u_7.line)
					v_u_67(v237, v_u_201.style, 44, 10, 64)
					local v238 = p_u_198.guildPage or "OVERVIEW"
					for v239, v_u_240 in ipairs({
						"OVERVIEW",
						"BOSS",
						"QUESTS",
						"BOARD",
						"TREASURY",
						"MEMBERS",
						"SHOP",
						"LEAVE"
					}) do
						v_u_9(v237, "GuildTab_" .. v_u_240, v_u_240, 8, 84 + (v239 - 1) * 46, 136, 39, function()
							-- upvalues: (copy) p_u_198, (copy) v_u_240
							p_u_198.guildPage = v_u_240
							p_u_198.guildLeaveConfirm = nil
							p_u_198:Guild()
						end, v238 == v_u_240 and v_u_7.cyan or v_u_7.line, 17)
					end
					v_u_12.Sync(p_u_198)
					for v241, v242 in pairs({
						["QUESTS"] = "guildQuests",
						["OVERVIEW"] = "guildCheck",
						["BOSS"] = "guildBoss",
						["BOARD"] = "guildBoard",
						["TREASURY"] = "guildChest"
					}) do
						v_u_12.Bind(p_u_198, v237:FindFirstChild("GuildTab_" .. v241), v242, 19, -6, 4)
					end
					local v243 = v_u_199.userId
					local v244 = tostring(v243)
					local v245 = v_u_201.members
					if v245 then
						v245 = v_u_201.members[v244]
					end
					local v246 = v_u_201.owner
					local v247 = tonumber(v246) == v_u_199.userId and 3 or (type(v245) == "table" and (v245.role or 1) or 1)
					local v248 = v_u_10(v237, "GuildRank", 8, 514, 136, 74, v_u_7.line)
					v_u_8(v248, "RankHint", "YOUR RANK", 4, 7, 128, 20, 12, v_u_7.muted, Enum.TextXAlignment.Center)
					v_u_8(v248, "Rank", ({
						[3] = "LEADER",
						[2] = "CO-LEADER",
						[1] = "MEMBER"
					})[v247] or "MEMBER", 4, 31, 128, 28, 15, v_u_7.gold, Enum.TextXAlignment.Center)
					v_u_8(v203, "GuildSectionTitle", v238 == "BOARD" and "DISPATCH RESERVE HUNTERS" or ({
						["OVERVIEW"] = "CHECK-IN AND DAILY GUARDIAN",
						["BOSS"] = "THE DAILY GUILD BOSS",
						["QUESTS"] = "WEEKLY GUILD QUESTS",
						["TREASURY"] = "GUILD TREASURY AND COLLECTIVE CHEST",
						["MEMBERS"] = "YOUR ALLIANCE",
						["SHOP"] = "GUILD SHOP - SPEND GUILD TOKENS",
						["LEAVE"] = "LEAVE GUILD"
					})[v238], 168, 132, 980, 26, 16, v_u_7.gold)
					local v249 = v_u_10(v203, "GuildContent", 160, 172, 992, 422, v_u_7.line)
					if v204() then
						if v238 == "OVERVIEW" then
							local v250 = v_u_10(v249, "CheckInCard", 12, 14, 460, 210, v_u_7.line)
							v_u_8(v250, "CheckInTitle", "DAILY CHECK-IN", 16, 12, 420, 30, 23, v_u_7.cyan)
							v_u_8(v250, "CheckInReward", "+" .. v_u_1.BlueGems(v_u_199, 50) .. " GEMS / +10 GUILD TOKENS\n+10 XP FOR YOUR GUILD", 16, 52, 420, 64, 18, v_u_7.muted)
							local v251 = v_u_1.SummonNow() / 86400
							local v252 = math.floor(v251)
							local v253 = false
							for v254 in pairs(v_u_199.guildClaims or {}) do
								if not v254:match(":" .. v252 .. "$") then
									continue
								end
								v253 = true
							end
							v_u_9(v250, "GuildCheckIn", v253 and "CHECKED IN" or "CHECK IN", 16, 136, 428, 56, function()
								-- upvalues: (copy) p_u_198
								p_u_198:Request("GuildCheckIn", {}, function()
									-- upvalues: (ref) p_u_198
									p_u_198:Guild()
								end)
							end, v253 and v_u_7.line or v_u_7.green, 21)
							v_u_12.Bind(p_u_198, v250:FindFirstChild("GuildCheckIn"), "guildCheck", 22, -12, 10)
							v_u_8(v_u_10(v249, "GuildProgress", 488, 14, 492, 210, v_u_7.line), "GuildTotals", "GUILD XP " .. v_u_2.Number(v_u_201.xp) .. "\nYOUR TOKENS " .. (v_u_199.guildTokens or 0) .. "\nGUARDIAN ATTEMPTS " .. v_u_199.guildAttempts .. " / 3", 18, 18, 456, 164, 21, v_u_7.gold)
							v_u_8(v249, "GuildHint", "FIGHT TOGETHER: EACH MEMBER CONTRIBUTES TO SHARED QUESTS AND THE SAME DAILY GUARDIAN.", 24, 247, 944, 64, 20, v_u_7.silver, Enum.TextXAlignment.Center)
							v_u_9(v249, "GuildBossShortcut", "VIEW DAILY BOSS", 24, 331, 944, 60, function()
								-- upvalues: (copy) p_u_198
								p_u_198.guildPage = "BOSS"
								p_u_198:Guild()
							end, v_u_7.purple, 22)
							v_u_12.Bind(p_u_198, v249:FindFirstChild("GuildBossShortcut"), "guildBoss", 22, -12, 10)
							return
						elseif v238 == "BOSS" then
							local v_u_255 = p_u_198.guildTier or 1
							local v_u_256 = v_u_1.GuildTiers[v_u_255]
							local v257, _ = v_u_1.GuildBossProgress(v_u_201, v_u_255)
							local v258 = v_u_256.hp - v257
							local v_u_259 = math.max(0, v258)
							for v_u_260, v261 in ipairs(v_u_1.GuildTiers) do
								v_u_9(v249, "GuildTier" .. v_u_260, v261.name, 20 + (v_u_260 - 1) * 240, 7, 232, 46, function()
									-- upvalues: (copy) p_u_198, (copy) v_u_260
									p_u_198.guildTier = v_u_260
									p_u_198:Guild()
								end, v_u_260 == v_u_255 and v_u_7.purple or v_u_7.line, 18)
							end
							for v262 in ipairs(v_u_1.GuildTiers) do
								v_u_12.Bind(p_u_198, v249:FindFirstChild("GuildTier" .. v262), "guardian_" .. v262, 20, -9, 7)
							end
							local v_u_263 = require(script.Parent.ModeLoot)
							local v264, v_u_265 = v_u_2.Bar(v249, 20, 61, 952, 32, v_u_259, v_u_256.hp, v_u_7.red)
							local v_u_266 = v_u_8(v264, "GuildBossHP", "", 0, 0, 952, 32, 17, v_u_7.silver, Enum.TextXAlignment.Center)
							v_u_2.EnemyArt(v249, v_u_256.enemy, 26, 100, 96, 96)
							v_u_8(v249, "GuildBossRules", "60 SECONDS / 3 DAILY ATTEMPTS", 136, 97, 526, 27, 18, v_u_7.muted, Enum.TextXAlignment.Center)
							local v_u_267 = v_u_8(v249, "GuildBossContribution", "", 136, 127, 526, 30, 18, v_u_7.cyan, Enum.TextXAlignment.Center)
							p_u_198:BossTeamButton(v249, "guild", v_u_255, 675, 99, 296, 57, function()
								-- upvalues: (copy) p_u_198, (copy) v_u_255
								p_u_198.guildPage = "BOSS"
								p_u_198.guildTier = v_u_255
								p_u_198:Guild()
							end)
							v_u_9(v249, "GuildDamageRanks", "DAMAGE RANKING", 136, 158, 252, 38, function()
								-- upvalues: (ref) v_u_49, (copy) p_u_198, (copy) v_u_201, (copy) v_u_255, (ref) v_u_197
								v_u_49(p_u_198, p_u_198.social and p_u_198.social.guild or v_u_201, v_u_255, v_u_197)
							end, v_u_7.blue, 16)
							v_u_8(v249, "GuardianRule", v_u_255 ~= 4 or p_u_198.gui:GetAttribute("ThaiText") and "\224\185\129\224\184\129\224\184\153\224\184\155\224\185\137\224\184\173\224\184\161 " .. (v_u_199.bastionCores or 0) .. "/" .. v_u_1.GuildCoreCost .. " \194\183 \224\184\163\224\185\137\224\184\178\224\184\153\224\184\129\224\184\180\224\184\165\224\184\148\224\185\140" or ("CORES " .. (v_u_199.bastionCores or 0) .. "/" .. v_u_1.GuildCoreCost .. " / GUILD SHOP" or "DAMAGE REQUIRED / CLAIM ONCE PER TIER DAILY"), 396, 157, 266, 39, 13, v_u_7.muted, Enum.TextXAlignment.Center)
							v_u_9(v249, "GuardianRates", "BONUS GEAR " .. v_u_1.DropPercent(v_u_256.gearChance) .. " >", 675, 158, 296, 38, function()
								-- upvalues: (copy) v_u_263, (copy) p_u_198, (copy) v_u_255
								v_u_263.GuardianLoot(p_u_198, v_u_255, function()
									-- upvalues: (ref) p_u_198, (ref) v_u_255
									p_u_198.guildPage = "BOSS"
									p_u_198.guildTier = v_u_255
									p_u_198:Guild()
								end)
							end, v_u_7.blue, 16)
							if v204() then
								v_u_263.GuardianCards(v249, v_u_255, 20, 199, 952, 125, p_u_198, function()
									-- upvalues: (copy) p_u_198, (copy) v_u_255
									p_u_198.guildPage = "BOSS"
									p_u_198.guildTier = v_u_255
									p_u_198:Guild()
								end)
								local v_u_268 = p_u_198.b
								if v_u_268 then
									if p_u_198.b.mode == "guild" then
										v_u_268 = not p_u_198.b.done
									else
										v_u_268 = false
									end
								end
								local v_u_270 = v_u_9(v249, "GuildFight", "FIGHT GUARDIAN", 20, 338, 464, 62, function()
									-- upvalues: (copy) p_u_198, (ref) v_u_259, (copy) v_u_255
									if p_u_198.b and (p_u_198.b.mode == "guild" and not p_u_198.b.done) then
										local v_u_269 = p_u_198.overlay
										p_u_198:Request("GuildEndFight", {}, function()
											-- upvalues: (copy) v_u_269, (ref) p_u_198
											if v_u_269 == p_u_198.overlay then
												p_u_198:Close()
											end
										end)
									elseif v_u_259 > 0 and p_u_198.p.guildAttempts < 3 then
										p_u_198:StartBattle({
											["mode"] = "guild",
											["diff"] = nil,
											["diff"] = v_u_255
										})
									end
								end, v_u_7.purple, 20)
								v_u_263.GuardianAction(p_u_198, v249, v_u_255, v_u_201.day, v_u_199.guildId, 508, 338, 464, 62, function(p271, p272, p273)
									-- upvalues: (ref) v_u_259, (copy) v_u_265, (copy) v_u_256, (copy) v_u_266, (ref) v_u_1, (ref) v_u_2, (copy) p_u_198, (copy) v_u_267, (ref) v_u_268, (copy) v_u_270
									v_u_259 = p272
									v_u_265.Size = UDim2.fromOffset(v_u_259 * 948 / v_u_256.hp, 28)
									v_u_266.Text = p271 == "stale" and "REFRESH GUILD" or v_u_1.Enemies[v_u_256.enemy].name .. " / " .. v_u_2.Integer(v_u_259) .. " / " .. v_u_2.Integer(v_u_256.hp) .. " HP"
									local v274 = p_u_198.p.guildAttempts
									v_u_267.Text = "YOUR DAMAGE " .. v_u_2.Integer(p273) .. " / ATTEMPTS " .. v274 .. " / 3"
									local v275 = p_u_198.b
									if v275 then
										if p_u_198.b.mode == "guild" then
											v275 = not p_u_198.b.done
										else
											v275 = false
										end
									end
									v_u_268 = v275
									v_u_270.Text = v_u_268 and "END FIGHT" or (v_u_259 <= 0 and "GUARDIAN DEFEATED" or (v274 >= 3 and "NO ATTEMPTS LEFT" or "FIGHT GUARDIAN"))
									local v276 = v_u_270
									local v277 = v_u_268
									if not v277 then
										if v_u_259 > 0 and v274 < 3 then
											v277 = p271 ~= "saving"
										else
											v277 = false
										end
									end
									v276.Active = v277
								end, false)
							end
						elseif v238 == "BOARD" then
							v_u_6.Show(p_u_198, v249, v207)
							return
						elseif v238 == "TREASURY" then
							local v278 = v_u_201.treasury or 0
							local v279 = ((v_u_201.chestEntitlements or {})[v244] or 0) - ((v_u_199.guildChestClaims or {})[v_u_199.guildId] or 0)
							local v280 = v_u_199.guildLootBags or 0
							v_u_8(v249, "TreasuryBalance", "TREASURY  " .. v_u_2.Number(v278) .. " GEMS", 20, 8, 952, 34, 24, v_u_7.gold)
							local v281 = v_u_2.Bar
							local v282 = v_u_1.GuildChestCost
							v_u_8(v281(v249, 20, 51, 952, 32, math.min(v278, v282), v_u_1.GuildChestCost, v_u_7.cyan), "ChestGoal", v_u_2.Number(v278) .. " / " .. v_u_2.Number(v_u_1.GuildChestCost) .. " FOR A COLLECTIVE CHEST", 0, 0, 952, 32, 16, v_u_7.silver, Enum.TextXAlignment.Center)
							local v283 = (v_u_201.donations or {})[v244]
							v_u_8(v249, "MyContribution", "YOUR DONATIONS  " .. v_u_2.Number(v283 and v283.total or 0) .. "  /  EARNED GEMS  " .. v_u_2.Number(v_u_199.gems), 20, 92, 952, 29, 17, v_u_7.silver)
							for v284, v_u_285 in ipairs({ 1000, 10000, 100000 }) do
								v_u_9(v249, "GuildDonate" .. v_u_285, "DONATE " .. v_u_2.Number(v_u_285), 20 + (v284 - 1) * 320, 128, 312, 54, function()
									-- upvalues: (copy) v_u_285, (copy) p_u_198
									p_u_198:Request("GuildDonate", {
										["amount"] = v_u_285
									} or {}, function()
										-- upvalues: (ref) p_u_198
										p_u_198:Guild()
									end)
								end, v_u_285 <= v_u_199.gems and v_u_7.green or v_u_7.line, 17)
							end
							v_u_8(v249, "ChestReward", "ONE CHEST PER UTC DAY. EACH CURRENT MEMBER GETS " .. v_u_2.Integer(v_u_1.BlueGems(v_u_199, 20000)) .. " GEMS, 200 CREST TOKENS AND 1 GUILD LOOT BAG.", 20, 192, 952, 60, 18, v_u_7.silver, Enum.TextXAlignment.Center)
							local v286
							if v_u_201.chestDay == nil then
								v286 = false
							else
								v286 = v_u_201.chestDay == v_u_201.day
							end
							v_u_9(v249, "GuildChestOpen", v286 and "OPENED TODAY" or "OPEN COLLECTIVE CHEST", 20, 254, 464, 54, function()
								-- upvalues: (copy) p_u_198
								p_u_198:Request("GuildChestOpen", {}, function()
									-- upvalues: (ref) p_u_198
									p_u_198:Guild()
								end)
							end, v_u_1.GuildChestCost <= v278 and not v286 and v_u_7.gold or v_u_7.line, 19)
							v_u_9(v249, "GuildChestClaim", "CLAIM CHEST LOOT  x" .. math.max(0, v279), 508, 254, 464, 54, function()
								-- upvalues: (copy) p_u_198
								p_u_198:Request("GuildChestClaim", {}, function()
									-- upvalues: (ref) p_u_198
									p_u_198:Guild()
								end)
							end, v279 > 0 and v_u_7.green or v_u_7.line, 19)
							v_u_12.Bind(p_u_198, v249:FindFirstChild("GuildChestClaim"), "guildChest", 22, -12, 10)
							v_u_9(v249, "GuildBagOpen", "OPEN LOOT BAG  x" .. v280, 20, 331, 420, 56, function()
								-- upvalues: (copy) p_u_198
								p_u_198:Request("GuildBagOpen", {}, function()
									-- upvalues: (ref) p_u_198
									p_u_198:Guild()
								end)
							end, v280 > 0 and v_u_7.purple or v_u_7.line, 19)
							v_u_8(v249, "GuildBagRates", "70%  ORE x300   /   25%  CRESTS x3\n5%  MYTHIC TOKEN x1", 453, 327, 520, 68, 15, v_u_7.muted, Enum.TextXAlignment.Center)
							return
						elseif v238 == "MEMBERS" then
							v_u_193(p_u_198, v203, v249, v_u_201, v_u_197, p_u_196 or v_u_89, v204)
							return
						elseif v238 == "QUESTS" then
							local v_u_287 = v_u_2.Scroll(v249, 8, 10, 976, 402, #v_u_1.GuildQuests * 78)
							local v_u_288 = {}
							v_u_2.MountRows(v_u_287, #v_u_1.GuildQuests, 1, 78, function(p289)
								-- upvalues: (copy) p_u_198, (copy) v_u_199, (ref) v_u_1, (ref) v_u_10, (copy) v_u_287, (ref) v_u_7, (ref) v_u_8, (ref) v_u_2, (ref) v_u_9, (ref) v_u_12, (copy) v_u_288
								if p_u_198.social and (p_u_198.social.guild and p_u_198.p.guildId == v_u_199.guildId) then
									local v_u_290 = v_u_1.GuildQuests[p289]
									local v291 = v_u_10(v_u_287, "GuildQuest_" .. v_u_290.stat, 4, (p289 - 1) * 78, 950, 70, v_u_7.line)
									v_u_8(v291, "QuestName", v_u_290.text, 12, 4, 622, 24, 18, v_u_7.silver)
									local v292, v_u_293 = v_u_2.Bar(v291, 12, 32, 622, 24, 0, v_u_290.goal, v_u_7.green)
									local v_u_294 = v_u_8(v292, "QuestProgress", "", 0, 0, 622, 24, 13, v_u_7.silver, Enum.TextXAlignment.Center)
									local v_u_295 = v_u_9(v291, "GuildQuestClaim_" .. v_u_290.stat, "CLAIM / " .. v_u_1.BlueGems(v_u_199, 300) .. " GEMS", 654, 9, 282, 50, function()
										-- upvalues: (ref) v_u_12, (ref) p_u_198, (copy) v_u_290
										if v_u_12.GuildQuest(p_u_198.p, p_u_198.social.guild, v_u_290) then
											p_u_198:Request("GuildQuestClaim", {
												["quest"] = v_u_290.stat
											} or {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										end
									end, v_u_7.line, 17)
									v_u_12.Bind(p_u_198, v291:FindFirstChild("GuildQuestClaim_" .. v_u_290.stat), "guildQuest_" .. v_u_290.stat, 22, -11, 10)
									v_u_288[p289] = function(p296)
										-- upvalues: (copy) v_u_290, (copy) v_u_293, (copy) v_u_294, (ref) v_u_2, (ref) p_u_198, (ref) v_u_12, (copy) v_u_295, (ref) v_u_1, (ref) v_u_199, (ref) v_u_7
										local v297 = v_u_290.goal
										local v298 = (p296.progress or {})[v_u_290.stat] or 0
										local v299 = math.min(v297, v298)
										local v300 = v_u_293
										local v301 = UDim2.fromOffset
										local v302 = v299 * 618 / v_u_290.goal
										v300.Size = v301(math.floor(v302), 20)
										v_u_294.Text = v_u_2.Number(v299) .. " / " .. v_u_2.Number(v_u_290.goal)
										local v303 = (p_u_198.p.guildQuestClaims or {})[p_u_198.p.guildId .. ":" .. p296.week .. ":" .. v_u_290.stat]
										local v304 = v_u_12.GuildQuest(p_u_198.p, p296, v_u_290)
										v_u_295.Text = v303 and "CLAIMED" or "CLAIM / " .. v_u_1.BlueGems(v_u_199, 300) .. " GEMS"
										v_u_295.Interactable = v304
										v_u_2.PaintButton(v_u_295, v304 and v_u_7.gold or v_u_7.line)
									end
									v_u_288[p289](p_u_198.social.guild)
								end
							end, "nextFrame", nil, 1)
							function p_u_198.guildQuestUpdate()
								-- upvalues: (copy) v_u_287, (copy) p_u_198, (copy) v_u_199, (copy) v_u_288
								if v_u_287.Parent and (p_u_198.social and (p_u_198.social.guild and p_u_198.p.guildId == v_u_199.guildId)) then
									for _, v305 in pairs(v_u_288) do
										v305(p_u_198.social.guild)
									end
								else
									p_u_198.guildQuestUpdate = nil
								end
							end
							p_u_198.guildQuestUpdate()
							return
						elseif v238 == "SHOP" then
							v_u_8(v249, "GuildTokens", "YOUR GUILD TOKENS " .. (v_u_199.guildTokens or 0), 20, 10, 952, 30, 23, v_u_7.gold)
							local v_u_306 = v_u_2.Scroll(v249, 12, 54, 970, 354, (#v_u_1.GuildShop + 1) * 106)
							v_u_306.Name = "GuildOffers"
							v_u_2.MountRows(v_u_306, #v_u_1.GuildShop + 1, 1, 106, function(p307)
								-- upvalues: (ref) v_u_10, (copy) v_u_306, (ref) v_u_7, (ref) v_u_2, (ref) v_u_1, (copy) p_u_198, (copy) v_u_199, (ref) v_u_8, (ref) v_u_9
								if p307 == 1 then
									local v308 = v_u_10(v_u_306, "CoreTrade", 8, 0, 938, 94, v_u_7.line)
									v_u_2.GearArt(v308, v_u_1.GearById.spirebreaker, 14, 12, 64)
									local v309 = p_u_198.gui:GetAttribute("ThaiText")
									local v_u_310 = v_u_199.bastionCores or 0
									local v_u_311 = v_u_1.GuildCoreCost
									v_u_8(v308, "CoreTitle", v309 and "\224\184\132\224\185\137\224\184\173\224\184\153\224\184\151\224\184\165\224\184\178\224\184\162\224\184\171\224\184\173\224\184\132\224\184\173\224\184\162" or "SPIREBREAKER", 100, 10, 450, 35, 22, v_u_7.gold)
									v_u_8(v308, "CoreRate", v309 and "\224\184\163\224\184\177\224\184\154\224\184\163\224\184\178\224\184\135\224\184\167\224\184\177\224\184\165\224\184\167\224\184\178\224\184\163\224\185\140\224\184\132\224\184\185\224\184\153\224\185\132\224\184\148\224\185\137 1 \224\185\129\224\184\129\224\184\153\224\184\155\224\185\137\224\184\173\224\184\161\224\184\149\224\185\136\224\184\173\224\184\167\224\184\177\224\184\153" or "VARKUUN / +1 BASTION CORE PER DAY", 100, 47, 450, 26, 17, v_u_7.silver)
									v_u_9(v308, "GuildShop_spirebreaker", (v309 and "\224\185\129\224\184\165\224\184\129 / \224\185\129\224\184\129\224\184\153\224\184\155\224\185\137\224\184\173\224\184\161 " or "TRADE / CORES ") .. v_u_310 .. "/" .. v_u_311, 580, 21, 340, 54, function()
										-- upvalues: (copy) v_u_310, (copy) v_u_311, (ref) p_u_198
										if v_u_311 <= v_u_310 then
											p_u_198:Request("GuildShop", {
												["item"] = "spirebreaker",
												["cores"] = nil,
												["cores"] = v_u_310
											} or {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										end
									end, v_u_311 <= v_u_310 and v_u_7.green or v_u_7.line, 18)
								else
									local v_u_312 = v_u_1.GuildShop[p307 - 1]
									local v313 = v_u_10(v_u_306, "GuildOffer_" .. v_u_312.id, 8, (p307 - 1) * 106, 938, 94, v_u_7.line)
									if v_u_312.id == "bag" then
										v_u_2.Icon(v313, v_u_1.Assets.Icons, 2, 14, 12, 64)
									elseif v_u_312.id == "mythic" or v_u_312.id == "scroll_l" then
										v_u_2.Icon(v313, v_u_1.Assets.ItemsPrestige, v_u_1.ItemArtwork[v_u_312.id], 14, 12, 64)
									elseif v_u_312.id == "elementkey" then
										v_u_2.Icon(v313, v_u_1.Assets.ElementKey, 0, 8, 7, 80)
									elseif v_u_312.id == "egg" then
										v_u_2.EggTile(v313, "egg", 14, 12, 64)
									elseif v_u_312.id == "crest" then
										v_u_2.StatIcon(v313, "SPECIAL", 24, 22, 44)
									else
										v_u_2.StatIcon(v313, "GRADE", 24, 22, 44)
									end
									local v_u_314 = v_u_1.TokenWeek(os.time())
									local v_u_315 = not (v_u_312.weekly and v_u_1.TokenRemaining(v_u_199, "GuildShop", v_u_312, os.time())) and v_u_312.daily
									if v_u_315 then
										local v316 = v_u_312.daily - ((v_u_199.guildShopBuys or {})[v_u_312.id] or 0)
										v_u_315 = math.max(0, v316)
									end
									v_u_8(v313, "OfferName", v_u_312.name, 100, 12, 450, 30, 22, v_u_7.silver)
									v_u_8(v313, "OfferAmount", "x" .. v_u_312.amount .. (v_u_315 and (" / " .. v_u_315 .. (v_u_312.weekly and " LEFT THIS WEEK" or " LEFT TODAY") or "") or ""), 100, 47, 450, 26, 17, v_u_7.muted)
									v_u_9(v313, "GuildShop_" .. v_u_312.id, v_u_315 == 0 and "SOLD OUT" or "BUY / " .. v_u_312.cost .. " TOKENS", 580, 21, 340, 54, function()
										-- upvalues: (copy) v_u_315, (copy) v_u_312, (copy) v_u_314, (ref) p_u_198
										if v_u_315 ~= 0 then
											p_u_198:Request("GuildShop", {
												["item"] = v_u_312.id,
												["stockWeek"] = v_u_314,
												["left"] = v_u_315
											} or {}, function()
												-- upvalues: (ref) p_u_198
												p_u_198:Guild()
											end)
										end
									end, v_u_315 == 0 and v_u_7.line or v_u_7.green, 20)
								end
							end, "nextFrame", nil, 1)
						elseif v238 == "LEAVE" then
							v_u_8(v249, "GuildLeaveTitle", "LEAVE YOUR ALLIANCE", 24, 35, 944, 45, 28, v_u_7.red)
							v_u_8(v249, "GuildLeaveHint", "YOU KEEP YOUR HUNTERS, GEAR, GEMS AND GUILD TOKENS. THE LEADER ROLE PASSES TO ANOTHER MEMBER.", 24, 105, 944, 90, 20, v_u_7.muted)
							v_u_9(v249, "GuildLeave", p_u_198.guildLeaveConfirm and "CONFIRM LEAVE" or "LEAVE GUILD", 24, 257, 944, 65, function()
								-- upvalues: (copy) p_u_198
								if p_u_198.guildLeaveConfirm then
									p_u_198.guildLeaveConfirm = nil
									p_u_198.guildPage = "OVERVIEW"
									p_u_198:Request("GuildLeave", {}, function()
										-- upvalues: (ref) p_u_198
										p_u_198:Guild()
									end)
								else
									p_u_198.guildLeaveConfirm = true
									p_u_198:Guild()
								end
							end, v_u_7.red, 24)
						end
					else
						return
					end
				else
					return
				end
			else
				v_u_8(v203, "LoadingGuild", "LOADING YOUR GUILD", 160, 180, 992, 60, 25, v_u_7.muted, Enum.TextXAlignment.Center)
				v_u_9(v203, "GuildRefresh", "REFRESH", 400, 280, 512, 60, function()
					-- upvalues: (copy) p_u_198
					p_u_198:Request("GuildRefresh", {}, function()
						-- upvalues: (ref) p_u_198
						p_u_198:Guild()
					end)
				end, v_u_7.blue)
				return
			end
		else
			return
		end
	end
end
return v_u_11
-- Path : ReplicatedStorage.ManhwaPixel.UtilityMenus
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = require(script.Parent.LootNotices)
local v_u_5 = v_u_2.C
local v_u_6 = {}
local v_u_7 = v_u_3.Text
local v_u_8 = v_u_3.Button
local v_u_9 = v_u_3.Panel
v_u_6.AutoOptions = {
	{
		"skipSummon",
		"SKIP SUMMON ANIMATION",
		"SKIP THE ANIMATION WHEN SUMMONING HUNTERS",
		v_u_1.Assets.Glyphs,
		3
	},
	{
		"hideAutoGrid",
		"HIDE AUTO RESULTS",
		"HIDE THE RESULT GRID DURING AUTO SUMMON ONLY",
		v_u_1.Assets.Glyphs,
		3
	},
	{
		"autoRareReveal",
		"AUTO MYTHIC+ FX",
		"SHOW MYTHIC AND SECRET WHEN AUTO RESULTS ARE HIDDEN",
		v_u_1.Assets.Glyphs,
		3
	},
	{
		"stopAutoMythic",
		"STOP ON MYTHIC",
		"HIDDEN RESULTS / STOP AND VIEW THE HUNTER OR TOKEN",
		v_u_1.Assets.Glyphs,
		3
	},
	{
		"stopAutoSecret",
		"STOP ON SECRET",
		"HIDDEN RESULTS / STOP AND OPEN THE SEALED SECRET IN YOUR BAG",
		v_u_1.Assets.Glyphs,
		3
	}
}
v_u_6.DivineOptions = {
	{
		"showDivinePulls",
		"DIVINE ANIMATION",
		"PLAY THE DIVINE REVEAL EVEN WHEN SUMMON ANIMATIONS ARE SKIPPED",
		v_u_1.Assets.Glyphs,
		3
	},
	{
		"stopAutoDivine",
		"STOP ON DIVINE",
		"STOP AUTO SUMMON ON A DIVINE, EVEN WHEN RESULTS ARE VISIBLE",
		v_u_1.Assets.Glyphs,
		3
	}
}
function v_u_6.AutoValue(p10, p11) -- name: AutoValue
	-- upvalues: (copy) v_u_1
	if p11 == "skipSummon" then
		return v_u_1.SkipSummons(p10)
	elseif p11 == "showDivinePulls" or p11 == "stopAutoDivine" then
		return p10.settings[p11] ~= false
	else
		return p10.settings[p11] == true
	end
end
local v_u_12 = {
	{
		"dataSaver",
		"DATA SAVER",
		"5 BATTLE UPDATES/SEC \226\128\162 FEWER IMAGE PRELOADS",
		v_u_1.Assets.Stats,
		2
	},
	{
		"speed",
		"BATTLE SPEED",
		"1x / 2x FREE; 3x REQUIRES THE SPEED PASS",
		v_u_1.Assets.Glyphs,
		2
	},
	{
		"cutin",
		"ULTIMATE BANNERS",
		"SHOW HUNTER AND ENEMY ULTIMATE NAMES DURING BATTLE",
		v_u_1.Assets.Stats,
		5
	},
	{
		"afkResume",
		"AFK RESUME",
		"REJOIN WITHIN 48H TO RESTART YOUR AUTO STORY STAGE OR SOLO RAID AFTER IDLING",
		v_u_1.Assets.Stats,
		2
	},
	{
		"afkRejoin",
		"AFK AUTO REJOIN",
		"MOVES YOU AT 16 MIN IDLE / AUTO PARTY 13 MIN / PUBLIC + VIP / NOT WHILE PAUSED OR TRADING",
		v_u_1.Assets.Stats,
		2
	},
	{
		"waveReset",
		"INFINITE: RESET AT WAVE",
		"CLEAR THE CHOSEN WAVE TO START AGAIN AT WAVE 1",
		v_u_1.Assets.Stats,
		4
	},
	{
		"revivePrompt",
		"TEAM REVIVE",
		"STORY + RAID / 1 FREE USE PER UTC DAY / MANUAL ONLY",
		v_u_1.Assets.Stats,
		1
	},
	{
		"secretAuto",
		"AUTO FIGHT SECRET BOSS",
		"INFINITE / ENTER THE BLACK SUN TRIAL WITHOUT A PROMPT",
		v_u_1.Assets.Stats,
		5
	},
	{
		"secretSkip",
		"SKIP SECRET BOSS",
		"INFINITE / CONTINUE TO THE NEXT WAVE WITHOUT A PROMPT",
		v_u_1.Assets.Stats,
		7
	},
	{
		"shake",
		"SCREEN SHAKE",
		"BIG HITS SHAKE THE SCREEN",
		v_u_1.Assets.Stats,
		3
	},
	{
		"nums",
		"DAMAGE NUMBERS",
		"NUMBERS POP OUT OF EVERY HIT",
		v_u_1.Assets.Stats,
		1
	},
	{
		"fx",
		"EFFECTS",
		"SHOW ATTACK AND ABILITY EFFECTS",
		v_u_1.Assets.Stats,
		5
	},
	{
		"flash",
		"FLASHING LIGHTS",
		"SHOW SCREEN FLASHES DURING BIG IMPACTS",
		v_u_1.Assets.Stats,
		4
	},
	{
		"auto",
		"AUTO BATTLE",
		"SPECIALS & GEAR / ADVANCE STORY / REPEAT DUNGEON & ARENA",
		v_u_1.Assets.Stats,
		2
	},
	{
		"duels",
		"DUEL REQUESTS",
		"ALLOW PLAYERS TO CHALLENGE YOUR TEAM",
		v_u_1.Assets.Glyphs,
		3
	}
}
local v_u_13 = {}
for v14, v15 in ipairs(v_u_6.AutoOptions) do
	v_u_13[v15[1]] = true
	local v16 = v14 + 1
	table.insert(v_u_12, v16, v15)
end
for v17, v18 in ipairs(v_u_6.DivineOptions) do
	local v19 = 1 + v17
	table.insert(v_u_12, v19, v18)
end
local function v_u_65(p20, p21) -- name: moreIcon
	-- upvalues: (copy) v_u_2
	local v22 = p21[4]
	if v22 ~= "stall" and v22 ~= "swap" then
		return v_u_2.Icon(p20, v22, p21[5], 62, 12, 78)
	end
	local v_u_23 = v_u_2.Frame(p20, "Icon", 62, 12, 78, 78)
	v_u_23.BackgroundTransparency = 1
	if v22 ~= "stall" then
		local function v54(p24, p25, p26, p27) -- name: arrow
			-- upvalues: (ref) v_u_2, (copy) v_u_23
			local v28 = 5
			local v29 = 14
			if p24 then
				v28 = 78 - v28 - 52
				v29 = 78 - v29 - 22
			end
			v_u_2.Frame(v_u_23, "Pixel", v28, v29, 52, 22, Color3.fromHex("070c23"))
			local v30 = 47
			local v31 = 2
			if p24 then
				v30 = 78 - v30 - 7
				v31 = 78 - v31 - 46
			end
			v_u_2.Frame(v_u_23, "Pixel", v30, v31, 7, 46, Color3.fromHex("070c23"))
			local v32 = 52
			local v33 = 7
			if p24 then
				v32 = 78 - v32 - 7
				v33 = 78 - v33 - 36
			end
			v_u_2.Frame(v_u_23, "Pixel", v32, v33, 7, 36, Color3.fromHex("070c23"))
			local v34 = 57
			local v35 = 12
			if p24 then
				v34 = 78 - v34 - 7
				v35 = 78 - v35 - 26
			end
			v_u_2.Frame(v_u_23, "Pixel", v34, v35, 7, 26, Color3.fromHex("070c23"))
			local v36 = 62
			local v37 = 17
			if p24 then
				v36 = 78 - v36 - 7
				v37 = 78 - v37 - 16
			end
			v_u_2.Frame(v_u_23, "Pixel", v36, v37, 7, 16, Color3.fromHex("070c23"))
			local v38 = 67
			local v39 = 22
			if p24 then
				v38 = 78 - v38 - 7
				v39 = 78 - v39 - 6
			end
			v_u_2.Frame(v_u_23, "Pixel", v38, v39, 7, 6, Color3.fromHex("070c23"))
			local v40 = 9
			local v41 = 18
			if p24 then
				v40 = 78 - v40 - 45
				v41 = 78 - v41 - 14
			end
			v_u_2.Frame(v_u_23, "Pixel", v40, v41, 45, 14, Color3.fromHex(p25))
			local v42 = 9
			local v43 = 18
			if p24 then
				v42 = 78 - v42 - 44
				v43 = 78 - v43 - 4
			end
			v_u_2.Frame(v_u_23, "Pixel", v42, v43, 44, 4, Color3.fromHex(p27))
			local v44 = 9
			local v45 = 28
			if p24 then
				v44 = 78 - v44 - 44
				v45 = 78 - v45 - 4
			end
			v_u_2.Frame(v_u_23, "Pixel", v44, v45, 44, 4, Color3.fromHex(p26))
			for v46 = 0, 2 do
				local v47 = v46 * 5 + 51
				local v48 = v46 * 5 + 10
				local v49 = 30 - v46 * 10
				if p24 then
					v47 = 78 - v47 - 6
					v48 = 78 - v48 - v49
				end
				v_u_2.Frame(v_u_23, "Pixel", v47, v48, 6, v49, Color3.fromHex(p25))
				local v50 = v46 * 5 + 51
				local v51 = v46 * 5 + 10
				if p24 then
					v50 = 78 - v50 - 6
					v51 = 78 - v51 - 4
				end
				v_u_2.Frame(v_u_23, "Pixel", v50, v51, 6, 4, Color3.fromHex(p27))
				local v52 = v46 * 5 + 51
				local v53 = 36 - v46 * 5
				if p24 then
					v52 = 78 - v52 - 6
					v53 = 78 - v53 - 4
				end
				v_u_2.Frame(v_u_23, "Pixel", v52, v53, 6, 4, Color3.fromHex(p26))
			end
		end
		v54(false, "0ecfff", "1767ce", "bbffff")
		v54(true, "b978ff", "7236ce", "ffe0ff")
		return v_u_23
	end
	v_u_2.Frame(v_u_23, "Pixel", 10, 22, 58, 48, Color3.fromHex("070c23"))
	v_u_2.Frame(v_u_23, "Pixel", 14, 28, 50, 36, Color3.fromHex("3b2140"))
	for _, v55 in { 14, 57 } do
		v_u_2.Frame(v_u_23, "Pixel", v55, 26, 7, 36, Color3.fromHex("a54624"))
		v_u_2.Frame(v_u_23, "Pixel", v55, 29, 3, 28, Color3.fromHex("ffa446"))
	end
	v_u_2.Frame(v_u_23, "Pixel", 6, 56, 66, 18, Color3.fromHex("070c23"))
	v_u_2.Frame(v_u_23, "Pixel", 10, 60, 58, 10, Color3.fromHex("9e4424"))
	v_u_2.Frame(v_u_23, "Pixel", 10, 60, 58, 4, Color3.fromHex("ffb537"))
	v_u_2.Frame(v_u_23, "Pixel", 10, 60, 58, 2, Color3.fromHex("ffea88"))
	v_u_2.Frame(v_u_23, "Pixel", 16, 66, 46, 3, Color3.fromHex("dd7225"))
	v_u_2.Gem(v_u_23, false, 26, 31, 26)
	v_u_2.Frame(v_u_23, "Pixel", 10, 4, 58, 24, Color3.fromHex("070c23"))
	v_u_2.Frame(v_u_23, "Pixel", 6, 10, 66, 19, Color3.fromHex("070c23"))
	v_u_2.Frame(v_u_23, "Pixel", 2, 16, 74, 13, Color3.fromHex("070c23"))
	for v56 = 0, 4 do
		local v57 = v56 * 13 + 6
		local v58 = v56 % 2 == 0
		local v59 = v58 and "ff7462" or "fff8cc"
		local v60 = v58 and "e72e4d" or "ffdd90"
		v_u_2.Frame(v_u_23, "Pixel", v57, 21, 14, 11, Color3.fromHex("070c23"))
		local v61 = v57 + 2
		v_u_2.Frame(v_u_23, "Pixel", v61, 30, 10, 4, Color3.fromHex("070c23"))
		local v62 = v56 * 10 + 14
		v_u_2.Frame(v_u_23, "Pixel", v62, 8, 10, 6, Color3.fromHex(v59))
		local v63 = v56 * 12 + 10
		v_u_2.Frame(v_u_23, "Pixel", v63, 13, 12, 6, Color3.fromHex(v60))
		v_u_2.Frame(v_u_23, "Pixel", v57, 18, 13, 8, Color3.fromHex(v60))
		v_u_2.Frame(v_u_23, "Pixel", v57, 18, 13, 3, Color3.fromHex(v59))
		local v64 = v57 + 1
		v_u_2.Frame(v_u_23, "Pixel", v64, 26, 11, 3, Color3.fromHex(v58 and "a11541" or "d58b4c"))
	end
	return v_u_23
end
function v_u_6.Attach(p66) -- name: Attach
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_5, (copy) v_u_2, (copy) v_u_8, (copy) v_u_4, (copy) v_u_65, (copy) v_u_7, (copy) v_u_12, (copy) v_u_13, (copy) v_u_6, (copy) v_u_9
	function p66.More(p_u_67) -- name: More
		-- upvalues: (ref) v_u_3, (ref) v_u_1, (ref) v_u_5, (ref) v_u_2, (ref) v_u_8, (ref) v_u_4, (ref) v_u_65, (ref) v_u_7
		if p_u_67.imageStream then
			p_u_67.imageStream.MenuHints()
		end
		local v68 = v_u_3.Page(p_u_67, "MORE", 970, 534)
		p_u_67.modalPage = "more"
		local v_u_69 = {
			{
				"Rewards",
				"REWARDS",
				"GIFTS & MISSIONS",
				v_u_1.Assets.Icons,
				6,
				v_u_5.green
			},
			{
				"Codes",
				"CODES",
				"REDEEM A CODE",
				v_u_1.Assets.ItemsPrestige,
				v_u_1.ItemArtwork.scroll_l,
				v_u_5.pink
			},
			{
				"Settings",
				"SETTINGS",
				"AUDIO & BATTLE",
				v_u_1.Assets.Icons,
				5,
				v_u_5.line
			},
			{
				"AutoHub",
				"AUTO FARM",
				"STORY / WORLD EVENT",
				v_u_1.Assets.Glyphs,
				3,
				v_u_5.cyan
			},
			{
				"Help",
				"HELP",
				"HOW TO PLAY",
				v_u_1.Assets.Glyphs,
				7,
				v_u_5.blue
			},
		}
		local v_u_70 = {
			["Rewards"] = "rewards",
			["Auction"] = "auctionMail",
			["Guild"] = "GUILD",
			["Trade"] = "tradeInvite",
			["Crests"] = "crestChoice",
			["Smith"] = "reforgeChoice"
		}
		local v71 = v_u_2.Scroll
		local v72 = #v_u_69 / 4
		local v_u_73 = v71(v68, 24, 62, 922, 442, math.ceil(v72) * 210)
		v_u_73.Name = "MoreTiles"
		v_u_2.MountRows(v_u_73, #v_u_69, 4, 210, function(p74)
			-- upvalues: (copy) v_u_69, (ref) v_u_8, (copy) v_u_73, (copy) p_u_67, (copy) v_u_70, (ref) v_u_4, (ref) v_u_65, (ref) v_u_7, (ref) v_u_5
			local v_u_75 = v_u_69[p74]
			local v76 = v_u_8
			local v77 = v_u_73
			local v78 = "More_" .. v_u_75[1]
			local v79 = 12 + (p74 - 1) % 4 * 228
			local v80 = (p74 - 1) / 4
			local v81, v82 = v76(v77, v78, "", v79, math.floor(v80) * 210, 214, 196, function()
				-- upvalues: (ref) p_u_67, (copy) v_u_75
				p_u_67[v_u_75[1]](p_u_67)
			end, v_u_75[6])
			local v83 = v_u_70[v_u_75[1]]
			if v83 then
				v_u_4.Bind(p_u_67, v82, v83, 30, -13, 13)
			end
			v_u_65(v82, v_u_75).Name = "MoreIcon_" .. v_u_75[1]
			v81.ZIndex = v82.ZIndex + 10
			v_u_7(v82, "MoreTitle", v_u_75[2], 8, 97, 186, 36, 23, v_u_5.silver, Enum.TextXAlignment.Center)
			v_u_7(v82, "MoreDescription", v_u_75[3], 8, 139, 186, 38, 17, v_u_5.muted, Enum.TextXAlignment.Center)
			end, "nextFrame", nil, 2)
		end
		function p66.AutoHub(p_u_84, p85) -- name: AutoHub
			-- Auto Farm and World Event controls, using existing server-validated settings.
			if not p_u_84.p then
				return
			end
			local v_u_86 = p85 or p_u_84.autoHubTab or "Farm"
			if v_u_86 ~= "Farm" and v_u_86 ~= "Event" then
				v_u_86 = "Farm"
			end
			p_u_84.autoHubTab = v_u_86
			local v_u_88 = v_u_3.Page(p_u_84, v_u_86 == "Farm" and "AUTO FARM" or "AUTO EVENT", 970, 534, function()
				-- upvalues: (copy) p_u_84
				p_u_84:More()
			end)
			p_u_84.modalPage = "auto_hub"
			for v89, v_u_90 in ipairs({ "Farm", "Event" }) do
				v_u_8(v_u_88, "AutoHubTab_" .. v_u_90, string.upper(v_u_90), 22, 60 + (v89 - 1) * 54, 186, 44, function()
					-- upvalues: (copy) p_u_84, (copy) v_u_90
					p_u_84:AutoHub(v_u_90)
				end, v_u_90 == v_u_86 and v_u_5.cyan or v_u_5.line, 17)
			end
			local v_u_91 = v_u_9(v_u_88, "AutoFarmContent", 222, 60, 724, 442, v_u_5.line)
			v_u_7(v_u_91, "AutoFarmHeading", v_u_86 == "Farm" and "AUTO FARM" or "AUTO EVENT", 14, 4, 690, 34, 24, v_u_5.cyan)
			local v_u_92 = v_u_2.Scroll(v_u_91, 8, 46, 696, 380, 480)
			v_u_92.Name = "AutoFarmRows"
			v_u_92.ScrollBarThickness = 7
			v_u_92.ScrollBarImageColor3 = v_u_5.cyan
			local function v_u_97(p93, p94, p95, p96)
				local v97 = v_u_9(v_u_92, "AutoInfo_" .. p94, 5, p93, 674, 66, v_u_5.line)
				v_u_7(v97, "AutoInfoTitle_" .. p94, p95, 12, 3, 648, 24, 18, v_u_5.silver)
				v_u_7(v97, "AutoInfoDescription_" .. p94, p96, 12, 29, 648, 31, 14, v_u_5.muted)
				return v97
			end
			local function v_u_100(p98, p99, p_u_100, p_u_101, p_u_102)
				v_u_8(v_u_92, p99, p_u_100, 12, p98, 650, 48, p_u_101, p_u_102 or v_u_5.blue, 17)
			end
			local function v_u_106(p103, p104, p105, p_u_106)
				local v108 = p_u_84.p.settings[p104] == true
				local v110 = v_u_9(v_u_92, "AutoSetting_" .. p104, 5, p103, 674, 60, v_u_5.line)
				v_u_7(v110, "AutoSettingName_" .. p104, p105, 12, 2, 492, 24, 17, v_u_5.silver)
				v_u_7(v110, "AutoSettingDescription_" .. p104, p_u_106, 12, 28, 492, 27, 13, v_u_5.muted)
				v_u_8(v110, "AutoSettingValue_" .. p104, v108 and "ON" or "OFF", 520, 8, 132, 44, function()
					-- upvalues: (copy) p_u_84, (copy) p104, (copy) v108, (ref) v_u_3, (copy) v_u_92, (copy) v_u_86
					p_u_84:Request("Setting", {
						["key"] = p104,
						["value"] = not v108
					}, v_u_3.WhileVisible(p_u_84, v_u_92, function()
						-- upvalues: (ref) p_u_84, (copy) v_u_86
						p_u_84:AutoHub(v_u_86)
					end))
				end, v108 and v_u_5.green or v_u_5.line, 16)
			end
			if v_u_86 == "Farm" then
				local v111 = p_u_84.storySelectedStage and ("SELECTED STORY STAGE: " .. tostring(p_u_84.storySelectedStage)) or "SELECT A STORY STAGE BEFORE STARTING"
				v_u_97(2, "StoryStage", v111, "REPEAT runs the selected stage; NEXT advances after a win.")
				for v112, v_u_113 in ipairs({ "off", "next", "repeat" }) do
					local v114 = v_u_1.StoryAutoMode(p_u_84.p.settings) == v_u_113
					v_u_8(v_u_92, "StoryAuto_" .. v_u_113, string.upper(v_u_113), 10 + (v112 - 1) * 218, 76, 210, 48, function()
						-- upvalues: (copy) p_u_84, (copy) v_u_113, (ref) v_u_3, (copy) v_u_92
						p_u_84:Request("Setting", {
							["key"] = "storyAuto",
							["value"] = v_u_113
						}, v_u_3.WhileVisible(p_u_84, v_u_92, function()
							p_u_84:AutoHub("Farm")
						end))
					end, v114 and (v_u_113 == "repeat" and v_u_5.purple or v_u_5.green) or v_u_5.line, 17)
				end
				v_u_100(132, "AutoSelectStory", "SELECT STORY STAGE", function()
					p_u_84:Story(1, 1, nil, function()
						p_u_84:AutoHub("Farm")
					end)
				end, v_u_5.gold)
				v_u_106(190, "auto", "AUTO BATTLE", "Used by supported Story, Dungeon/Arena and World Event routes.")
				v_u_100(256, "AutoSelectMode", "OPEN DUNGEON / ARENA SELECTOR", function()
					p_u_84:Modes()
				end, v_u_5.blue)
				v_u_100(312, "AutoStopFarm", "STOP STORY / BATTLE AUTO", function()
					if p_u_84.autoAdvance then
						p_u_84.autoAdvance.finished = true
					end
					p_u_84:Request("Setting", {
						["key"] = "auto",
						["value"] = false
					}, function()
						p_u_84:Request("Setting", {
							["key"] = "storyAuto",
							["value"] = "off"
						}, v_u_3.WhileVisible(p_u_84, v_u_92, function()
							p_u_84:Toast("AUTO FARM STOPPED")
							p_u_84:AutoHub("Farm")
						end))
					end)
				end, v_u_5.red)
			else
				v_u_97(2, "WorldEventInfo", "WORLD BOSS AUTO REPEAT", "Use the game's existing repeat flow for the current World Event.")
				v_u_106(76, "auto", "AUTO REPEAT WORLD EVENT", "Shared Auto setting; repeat occurs only through the existing World Boss result flow.")
				v_u_100(146, "OpenWorldEvent", "OPEN WORLD BOSS EVENT", function()
					p_u_84:WorldBoss()
				end, v_u_5.gold)
				v_u_97(204, "WorldEventLimit", "EVENT START IS GAME-CONTROLLED", "Open and start/join the World Boss manually; Auto can repeat only when the game offers replay.")
			end
		end

		function p66.Settings(p_u_84, p85) -- name: Settings
		-- upvalues: (ref) v_u_3, (ref) v_u_8, (ref) v_u_5, (ref) v_u_2, (ref) v_u_12, (ref) v_u_13, (ref) v_u_6, (ref) v_u_1, (ref) v_u_9, (ref) v_u_7
		if p_u_84.p then
			local v_u_86 = p85 or (p_u_84.settingsTab or "game")
			p_u_84.settingsTab = v_u_86
			local v_u_87 = v_u_3.Page(p_u_84, "SETTINGS", 860, 600, function()
				-- upvalues: (copy) p_u_84
				p_u_84:More()
			end)
			p_u_84.modalPage = "settings"
			for v88, v_u_89 in ipairs({ "game", "audio" }) do
				v_u_8(v_u_87, "SettingsTab_" .. v_u_89, string.upper(v_u_89), 30 + (v88 - 1) * 220, 46, 210, 46, function()
					-- upvalues: (copy) p_u_84, (copy) v_u_89
					p_u_84.settingsOffset = 0
					p_u_84:Settings(v_u_89)
				end, v_u_86 == v_u_89 and v_u_5.gold or v_u_5.line, 18)
			end
			local v_u_90 = p_u_84.p.settings
			if v_u_86 == "game" then
				local v_u_91 = p_u_84.gui:GetAttribute("ThaiText")
				if v_u_91 then
					v_u_91 = p_u_84.gui.AbsoluteSize.Y < 550
				end
				local v_u_92 = v_u_91 and 106 or 88
				local v_u_93 = v_u_2.Scroll(v_u_87, 20, 100, 820, 470, #v_u_12 * v_u_92)
				v_u_93.Name = "SettingsRows"
				v_u_93.ScrollBarThickness = 10
				v_u_93.CanvasPosition = Vector2.new(0, p_u_84.settingsOffset or 0)
				v_u_2.MountRows(v_u_93, #v_u_12, 1, v_u_92, function(p94)
					-- upvalues: (ref) v_u_12, (copy) v_u_90, (ref) v_u_13, (ref) v_u_6, (copy) p_u_84, (ref) v_u_1, (ref) v_u_9, (copy) v_u_93, (copy) v_u_92, (ref) v_u_5, (ref) v_u_2, (ref) v_u_7, (copy) v_u_91, (ref) v_u_8, (ref) v_u_3, (ref) v_u_86
					local v95 = v_u_12[p94]
					local v_u_96, v97, v_u_98, v99, v100 = table.unpack(v95)
					local v101 = v_u_90
					local v102, v_u_103
					if v_u_96 == "speed" then
						v102 = v101.speed .. "x"
						v_u_103 = true
					elseif v_u_96 == "waveReset" then
						v102 = (v101.waveReset or 0) > 0 and "ON" or "OFF"
						v_u_103 = (v101.waveReset or 0) > 0
					else
						v102 = v101[v_u_96] and "ON" or "OFF"
						if v101[v_u_96] == true then
							v_u_103 = true
						else
							v_u_103 = false
						end
					end
					if v_u_13[v_u_96] or (v_u_96 == "showDivinePulls" or v_u_96 == "stopAutoDivine") then
						v_u_103 = v_u_6.AutoValue(p_u_84.p, v_u_96)
						v102 = v_u_103 and "ON" or "OFF"
					end
					local v_u_104 = v_u_13[v_u_96]
					if v_u_104 then
						v_u_104 = not v_u_1.HasPass(p_u_84.p, "autoskip")
					end
					if v_u_104 then
						v102 = "LOCKED"
						v_u_103 = false
						v_u_98 = "SKIP SUMMON ANIMATION PASS REQUIRED"
					end
					local v105 = v_u_9(v_u_93, "Setting_" .. v_u_96, 10, (p94 - 1) * v_u_92, 780, v_u_92 - 8, v_u_5.line)
					v_u_2.Icon(v105, v99, v100, 16, 16, 48)
					v_u_7(v105, "SettingName", v97, 80, 10, 460, v_u_91 and 34 or 28, 22, v_u_5.silver)
					local v106 = v_u_7
					local v107 = "SettingDescription"
					local v108
					if v_u_96 == "waveReset" and v_u_103 then
						v108 = "ON: CLEAR WAVE " .. v_u_90.waveReset .. " TO START AGAIN AT WAVE 1" or v_u_98
					else
						v108 = v_u_98
					end
					v106(v105, v107, v108, 80, v_u_91 and 44 or 40, 500, v_u_91 and 46 or 34, v_u_91 and 16 or 13, v_u_5.muted)
					v_u_8(v105, "Toggle_" .. v_u_96, v102, 596, v_u_91 and 18 or 9, 170, 62, function()
						-- upvalues: (copy) v_u_104, (ref) p_u_84, (ref) v_u_98, (ref) v_u_93, (copy) v_u_96, (ref) v_u_103, (ref) v_u_90, (ref) v_u_1, (ref) v_u_3, (ref) v_u_86
						if v_u_104 then
							p_u_84:Toast(p_u_84.gui:GetAttribute("ThaiText") and "\224\184\149\224\185\137\224\184\173\224\184\135\224\184\161\224\184\181\224\184\158\224\184\178\224\184\170\224\184\130\224\185\137\224\184\178\224\184\161\224\184\160\224\184\178\224\184\158\224\185\128\224\184\132\224\184\165\224\184\183\224\185\136\224\184\173\224\184\153\224\185\132\224\184\171\224\184\167\224\184\149\224\184\173\224\184\153\224\184\170\224\184\184\224\185\136\224\184\161" or v_u_98, true)
							return
						else
							p_u_84.settingsOffset = v_u_93.CanvasPosition.Y
							if v_u_96 == "afkRejoin" and not (v_u_103 or v_u_90.afkResume) then
								p_u_84:Toast(p_u_84.gui:GetAttribute("ThaiText") and "\224\185\128\224\184\155\224\184\180\224\184\148\224\185\128\224\184\165\224\185\136\224\184\153\224\184\149\224\185\136\224\184\173\224\184\171\224\184\165\224\184\177\224\184\135\224\184\158\224\184\177\224\184\129\224\184\129\224\185\136\224\184\173\224\184\153" or "ENABLE AFK RESUME FIRST", true)
								return
							elseif v_u_96 == "waveReset" and not v_u_103 then
								p_u_84:WaveReset()
							else
								p_u_84:Request("Setting", {
									["key"] = v_u_96,
									["value"] = v_u_96 == "speed" and v_u_1.NextSpeed(p_u_84.p) or (v_u_96 == "waveReset" and 0 or not v_u_103)
								}, v_u_3.WhileVisible(p_u_84, v_u_93, function()
									-- upvalues: (ref) p_u_84, (ref) v_u_86
									p_u_84:Settings(v_u_86)
								end))
							end
						end
					end, v_u_103 and v_u_5.green or v_u_5.line, v_u_104 and 17 or 24)
				end, "nextFrame", nil, 1)
			else
				for v109, v110 in ipairs({
					{
						"musicVolume",
						"MUSIC",
						"CHIPTUNE EXPLORATION AND BOSS THEMES",
						"music",
						v_u_5.gold
					},
					{
						"sfxVolume",
						"SOUND EFFECTS",
						"HITS, SPECIALS, SUMMONS AND MENU BUTTONS",
						"sfx",
						v_u_5.cyan
					},
					{
						"ambienceVolume",
						"AMBIENCE",
						"QUIET BACKGROUND ATMOSPHERE",
						"ambience",
						v_u_5.purple
					}
				}) do
					local v_u_111, v112, v113, v_u_114, v_u_115 = table.unpack(v110)
					local v116 = v_u_90[v_u_111] or 0
					local v_u_117 = v_u_9(v_u_87, "Volume_" .. v_u_111, 30, 104 + (v109 - 1) * 104, 800, 92, v_u_5.line)
					v_u_2.Icon(v_u_117, v_u_1.Assets.Glyphs, v109 == 1 and 4 or (v109 == 2 and 2 or 7), 16, 22, 48)
					v_u_7(v_u_117, "VolumeName", v112, 80, 14, 290, 28, 21, v_u_5.silver)
					v_u_7(v_u_117, "VolumeDescription", v113, 80, 44, 290, 34, 12, v_u_5.muted)
					local v_u_118 = {}
					local v_u_119 = nil
					local function v_u_125() -- name: redraw
						-- upvalues: (copy) v_u_117, (copy) p_u_84, (copy) v_u_111, (copy) v_u_114, (copy) v_u_118, (copy) v_u_115, (ref) v_u_5, (ref) v_u_119, (copy) v_u_87
						if v_u_117.Parent then
							local v120 = p_u_84:ControlValue(v_u_111)
							local v121 = p_u_84.p.settings[v_u_114]
							for v122, v123 in ipairs(v_u_118) do
								v123.BackgroundColor3 = v121 and v122 <= v120 and v_u_115 or v_u_5.bg
							end
							v_u_119.Text = v121 and v120 > 0 and (tostring(v120) or "OFF") or "OFF"
							local v124 = v_u_111 == "musicVolume" and v_u_87:FindFirstChild("NowPlayingText", true)
							if v124 then
								v124.Text = (not v121 or v120 == 0) and "MUSIC IS OFF" or "NOW PLAYING: " .. (p_u_84.gui:GetAttribute("MusicScene") == "boss" and "BOSS THEME" or "EXPLORATION THEME")
							end
						end
					end
					local function v_u_129(p126) -- name: change
						-- upvalues: (copy) p_u_84, (copy) v_u_111, (copy) v_u_125
						local v127 = math.clamp(p126, 0, 10)
						if v127 ~= p_u_84:ControlValue(v_u_111) then
							p_u_84:Request("Setting", {
								["key"] = v_u_111,
								["value"] = v127
							}, v_u_125, function(p128)
								-- upvalues: (ref) v_u_125, (ref) p_u_84
								v_u_125()
								p_u_84:Toast(p128, true)
							end)
							v_u_125()
						end
					end
					v_u_8(v_u_117, "VolumeDown_" .. v_u_111, "-", 378, 16, 56, 56, function()
						-- upvalues: (copy) v_u_129, (copy) p_u_84, (copy) v_u_111
						v_u_129(p_u_84:ControlValue(v_u_111) - 1)
					end, v_u_5.line, 28)
					for v_u_130 = 1, 10 do
						local v_u_131 = Instance.new("TextButton")
						v_u_131.Name = "VolumeLevel_" .. v_u_111 .. "_" .. v_u_130
						v_u_131.Text = ""
						v_u_131.AutoButtonColor = false
						local v132
						if v_u_90[v_u_114] and (v_u_130 <= v116 and v_u_115) then
							v132 = v_u_115
						else
							v132 = v_u_5.bg
						end
						v_u_131.BackgroundColor3 = v132
						v_u_131.BorderSizePixel = 1
						v_u_131.BorderColor3 = v_u_5.bg
						v_u_131.Position = UDim2.fromOffset((v_u_130 - 1) * 24 + 444, 68 - (v_u_130 * 2 + 26))
						v_u_131.Size = UDim2.fromOffset(20, v_u_130 * 2 + 26)
						v_u_131.ZIndex = v_u_117.ZIndex + 1
						v_u_131.Parent = v_u_117
						v_u_131:SetAttribute("Volume", v_u_130)
						v_u_118[v_u_130] = v_u_131
						local function v133()
							-- upvalues: (copy) v_u_129, (copy) v_u_130
							v_u_129(v_u_130)
						end
						v_u_2.Actions[v_u_131] = v133
						v_u_131.Activated:Connect(v133)
						v_u_131.Destroying:Connect(function()
							-- upvalues: (ref) v_u_2, (copy) v_u_131
							v_u_2.Actions[v_u_131] = nil
						end)
					end
					v_u_8(v_u_117, "VolumeUp_" .. v_u_111, "+", 688, 16, 56, 56, function()
						-- upvalues: (copy) v_u_129, (copy) p_u_84, (copy) v_u_111
						v_u_129(p_u_84:ControlValue(v_u_111) + 1)
					end, v_u_5.green, 28)
					v_u_119 = v_u_7(v_u_117, "VolumeValue", v_u_90[v_u_114] and v116 ~= 0 and (tostring(v116) or "OFF") or "OFF", 746, 36, 50, 22, 17, v_u_5.silver, Enum.TextXAlignment.Center)
					v_u_125()
				end
				local v134 = v_u_9(v_u_87, "NowPlaying", 30, 420, 800, 70, v_u_5.purple)
				local v135 = p_u_84.gui:GetAttribute("MusicScene")
				v_u_7(v134, "NowPlayingText", (not v_u_90.music or v_u_90.musicVolume == 0) and "MUSIC IS OFF" or "NOW PLAYING: " .. (v135 == "boss" and "BOSS THEME" or "EXPLORATION THEME"), 20, 12, 760, 28, 20, v_u_5.silver, Enum.TextXAlignment.Center)
				v_u_7(v134, "MusicCredit", "ORIGINAL PIXEL MUSIC / MIX MUSIC, EFFECTS AND AMBIENCE BELOW", 20, 44, 760, 20, 13, v_u_5.muted, Enum.TextXAlignment.Center)
				for v136, v_u_137 in ipairs({ "music", "sfx", "ambience" }) do
					v_u_8(v_u_87, "AudioToggle_" .. v_u_137, string.upper(v_u_137) .. " / " .. (v_u_90[v_u_137] and "ON" or "OFF"), 30 + (v136 - 1) * 270, 516, 260, 46, function()
						-- upvalues: (copy) p_u_84, (copy) v_u_137, (copy) v_u_90, (ref) v_u_86
						p_u_84:Request("Setting", {
							["key"] = v_u_137,
							["value"] = not v_u_90[v_u_137]
						}, function()
							-- upvalues: (ref) p_u_84, (ref) v_u_86
							p_u_84:Settings(v_u_86)
						end)
					end, v_u_90[v_u_137] and v_u_5.green or v_u_5.line, 18)
				end
			end
		end
	end
	function p66.WaveReset(p_u_138) -- name: WaveReset
		-- upvalues: (ref) v_u_7, (ref) v_u_5, (ref) v_u_2, (ref) v_u_8
		local v139 = p_u_138:ReferenceModal("RESET AT WAVE", 520, 300, function()
			-- upvalues: (copy) p_u_138
			p_u_138:Settings("game")
		end)
		p_u_138.modalPage = "wave_reset"
		v_u_7(v139, "WaveResetHelp", "TYPE THE WAVE. WHEN YOU CLEAR IT, INFINITE STARTS AGAIN AT WAVE 1.", 30, 62, 460, 44, 18, v_u_5.silver)
		local v_u_140 = v_u_2.Input(v139, "WAVE", 140, 114, 240, 58)
		v_u_140.Name = "ResetWaveInput"
		local v141
		if p_u_138.p.settings.waveReset > 0 then
			local v142 = p_u_138.p.settings.waveReset
			v141 = tostring(v142) or ""
		else
			v141 = ""
		end
		v_u_140.Text = v141
		v_u_8(v139, "WaveResetConfirm", "TURN ON", 40, 204, 210, 60, function()
			-- upvalues: (copy) v_u_140, (copy) p_u_138
			local v143 = v_u_140.Text
			local v144 = tonumber(v143)
			if v144 and (v144 % 1 == 0 and (v144 >= 1 and v144 <= 99999)) then
				p_u_138:Request("Setting", {
					["key"] = "waveReset",
					["value"] = nil,
					["value"] = v144
				}, function()
					-- upvalues: (ref) p_u_138
					p_u_138:Settings("game")
				end)
			else
				p_u_138:Toast(p_u_138.gui:GetAttribute("ThaiText") and "\224\185\131\224\184\170\224\185\136\224\184\171\224\184\161\224\184\178\224\184\162\224\185\128\224\184\165\224\184\130\224\185\128\224\184\167\224\184\159\224\184\149\224\184\177\224\185\137\224\184\135\224\185\129\224\184\149\224\185\136 1 \224\184\150\224\184\182\224\184\135 99,999" or "TYPE A WAVE FROM 1 TO 99,999", true)
			end
		end, v_u_5.green, 22)
		v_u_8(v139, "WaveResetCancel", "CANCEL", 270, 204, 210, 60, function()
			-- upvalues: (copy) p_u_138
			p_u_138:Settings("game")
		end, v_u_5.red, 22)
	end
	function p66.Help(p_u_145, p146) -- name: Help
		-- upvalues: (ref) v_u_3, (ref) v_u_2, (ref) v_u_8, (ref) v_u_5, (ref) v_u_1, (ref) v_u_9, (ref) v_u_7
		local v_u_147 = p146 or (p_u_145.helpTab or "start")
		p_u_145.helpTab = v_u_147
		local v148 = v_u_3.Page(p_u_145, "HELP", 940, 620, function()
			-- upvalues: (copy) p_u_145
			p_u_145:More()
		end)
		p_u_145.modalPage = "help"
		local v149 = v_u_2.MenuSteps(p_u_145)
		for v150, v_u_151 in ipairs({
			{ "start", "GETTING STARTED" },
			{ "battle", "BATTLE" },
			{ "growth", "GROWTH" },
			{ "status", "STATUS EFFECTS" }
		}) do
			v_u_8(v148, "HelpTab_" .. v_u_151[1], v_u_151[2], 30 + (v150 - 1) * 220, 46, 210, 46, function()
				-- upvalues: (copy) p_u_145, (copy) v_u_151
				p_u_145:Help(v_u_151[1])
			end, v_u_147 == v_u_151[1] and v_u_5.gold or v_u_5.line, 17)
		end
		if v149() then
			local v_u_152 = v_u_2.Scroll(v148, 20, 102, 900, 498, 0)
			v_u_152.Name = "HelpRows"
			if v_u_147 == "status" then
				v_u_152.CanvasSize = UDim2.fromOffset(0, #v_u_1.StatusOrder * 94)
				v_u_2.MountRows(v_u_152, #v_u_1.StatusOrder, 1, 94, function(p153)
					-- upvalues: (ref) v_u_1, (ref) v_u_9, (copy) v_u_152, (ref) v_u_5, (ref) v_u_2, (ref) v_u_7
					local v154 = v_u_1.StatusOrder[p153]
					local v155 = v_u_1.Statuses[v154]
					local v156 = v_u_9(v_u_152, "Effect_" .. v154, 8, (p153 - 1) * 94, 876, 86, v_u_5.line)
					v_u_2.Icon(v156, v_u_1.Assets.Status, p153 - 1, 16, 17, 52)
					v_u_7(v156, "EffectName", v155.name, 84, 8, 470, 30, 24, v155.bad and v_u_5.red or v_u_5.green)
					v_u_7(v156, "EffectDuration", "LASTS " .. v155.dur .. "s", 640, 10, 218, 26, 16, v_u_5.muted, Enum.TextXAlignment.Right)
					v_u_7(v156, "EffectDescription", v_u_1.StatusHelp[v154] or "", 84, 40, 774, 38, 17, v_u_5.silver)
				end, "nextFrame", nil, 1)
			else
				local v157 = p_u_145:HelpTopics()
				local v158 = v_u_147 == "battle" and { 1, 2, 7 } or (v_u_147 == "growth" and {
					3,
					4,
					5,
					6
				} or {
					1,
					4,
					7,
					8
				})
				local v159
				if v_u_147 == "start" then
					v_u_8(v_u_152, "ReplayHunterGuide", v_u_1.Tutorial.Active(p_u_145.p) and "RESUME HUNTER TRAINING" or "REPLAY HUNTER TRAINING", 8, 2, 876, 58, function()
						-- upvalues: (copy) p_u_145
						p_u_145:OpenHunterGuide()
					end, v_u_5.blue, 22)
					v159 = 72
				else
					v159 = 0
				end
				v_u_152.CanvasSize = UDim2.fromOffset(0, v159 + #v158 * 112)
				for v160, v161 in ipairs(v158) do
					if v160 > 1 and not v149() then
						return
					end
					local v_u_162 = v157[v161]
					local v163 = v_u_9(v_u_152, "Guide_" .. v161, 8, v159 + (v160 - 1) * 112, 876, 104, v_u_5.line)
					v_u_7(v163, "GuideName", v_u_162[1], 16, 10, 630, 30, 25, v_u_5.gold)
					v_u_7(v163, "GuideSummary", v_u_162[2], 16, 44, 630, 50, 17, v_u_5.silver)
					v_u_8(v163, "GuideMore_" .. v161, "MORE INFO", 668, 24, 190, 54, function()
						-- upvalues: (copy) p_u_145, (copy) v_u_162, (ref) v_u_147, (ref) v_u_7, (ref) v_u_5
						v_u_7(p_u_145:ReferenceModal(v_u_162[1], 780, 450, function()
							-- upvalues: (ref) p_u_145, (ref) v_u_147
							p_u_145:Help(v_u_147)
						end), "GuideDescription", v_u_162[2], 30, 65, 720, 300, 24, v_u_5.silver)
					end, v_u_5.blue, 20)
				end
			end
		end
	end
end
return v_u_6

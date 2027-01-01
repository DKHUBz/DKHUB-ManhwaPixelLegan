-- Path : ReplicatedStorage.ManhwaPixel.StoryAtlas
local v_u_1 = require(script.Parent.StoryArtData)
local v_u_2 = require(script.Parent.WorldBook)
local v_u_3 = {
	["maps"] = {
		{
			1,
			17,
			18,
			7,
			3,
			2,
			31
		},
		{
			19,
			20,
			2,
			5,
			28,
			34,
			27
		},
		{
			21,
			22,
			33,
			4,
			30,
			32,
			29
		},
		{
			23,
			24,
			17,
			8,
			18,
			26,
			31
		},
		{
			25,
			26,
			21,
			9,
			2,
			24,
			23
		},
		{
			27,
			28,
			34,
			10,
			32,
			3,
			20
		},
		{
			29,
			30,
			23,
			6,
			36,
			22,
			33
		},
		{
			31,
			18,
			36,
			11,
			17,
			35,
			27
		},
		{
			32,
			17,
			26,
			12,
			31,
			28,
			23
		},
		{
			33,
			31,
			21,
			13,
			35,
			18,
			32
		},
		{
			34,
			27,
			29,
			14,
			23,
			17,
			18
		},
		{
			35,
			32,
			20,
			15,
			34,
			28,
			3
		},
		{
			36,
			18,
			31,
			16,
			24,
			33,
			35
		}
	}
}
local v_u_4 = {
	"bleed",
	"burn",
	"armorbreak",
	"freeze",
	"burn",
	"slow",
	"bleed",
	"burn"
}
local v_u_5 = {
	{
		"MOONROOT KING",
		"nature",
		"LUNAR OVERGROWTH",
		"poison"
	},
	{
		"HEART OF IRON",
		"fire",
		"PISTON QUAKE",
		"stun"
	},
	{
		"PRISM ORACLE",
		"dark",
		"SHATTERED FUTURE",
		"blind"
	},
	{
		"THE LAST REGENT",
		"light",
		"ROYAL DECREE",
		"armorbreak"
	},
	{
		"STORMGRIFF",
		"light",
		"THUNDER PLUNGE",
		"stun"
	},
	{
		"LAST CONDUCTOR",
		"dark",
		"MIDNIGHT TOLL",
		"seal"
	},
	{
		"CINDER MARSHAL",
		"fire",
		"SCARLET SIEGE",
		"burn"
	},
	{
		"RIFT HYDRA",
		"dark",
		"THREEFOLD ECLIPSE",
		"despair"
	},
	{
		"VEIL STALKER",
		"dark",
		"CROSSCUT",
		"bleed"
	},
	{
		"GATE WATCHER",
		"dark",
		"PRISM RAY",
		"blind"
	},
	{
		"COAL NEWT",
		"fire",
		"SCORCH BITE",
		"burn"
	},
	{
		"FLINT IMP",
		"fire",
		"EMBER TOSS",
		"burn"
	},
	{
		"FROST FOX",
		"water",
		"ICE TRAIL",
		"slow"
	},
	{
		"RIME GOLEM",
		"water",
		"PERMAFROST",
		"freeze"
	},
	{
		"WICK SPIRIT",
		"light",
		"WANDERING FLAME",
		"weaken"
	},
	{
		"FOX ACOLYTE",
		"fire",
		"FAN OF ASH",
		"blind"
	},
	{
		"BRIAR MAW",
		"nature",
		"BLOOM TRAP",
		"poison"
	},
	{
		"THICKET SCOUT",
		"nature",
		"PIERCING ROOT",
		"bleed"
	},
	{
		"RIVET BEETLE",
		"fire",
		"RIVET RUSH",
		"armorbreak"
	},
	{
		"COALSMITH",
		"fire",
		"ANVIL CRASH",
		"stun"
	},
	{
		"DROWNED MATE",
		"water",
		"ANCHOR PULL",
		"slow"
	},
	{
		"REEF CRUSHER",
		"water",
		"TIDAL PINCH",
		"armorbreak"
	},
	{
		"GLASS GARGOYLE",
		"dark",
		"PRISM DIVE",
		"bleed"
	},
	{
		"OATH LANCER",
		"light",
		"STANDARD BREAK",
		"armorbreak"
	},
	{
		"GALE HARPY",
		"light",
		"SKY CUTTER",
		"weaken"
	},
	{
		"CINDER HOUND",
		"fire",
		"RAIL CHARGE",
		"burn"
	},
	{
		"SIEGE WYVERN",
		"fire",
		"PYRE WING",
		"burn"
	},
	{
		"VOID TENDRIL",
		"dark",
		"GRAVITY WELL",
		"seal"
	},
	{
		"SUNGLASS PHOENIX",
		"fire",
		"SOLAR REBIRTH",
		"burn"
	},
	{
		"TIDE RUNNER",
		"water",
		"BREAKER CREST",
		"slow"
	},
	{
		"GROVE MONARCH",
		"nature",
		"CANOPY FALL",
		"poison"
	},
	{
		"DAWN SENTINEL",
		"light",
		"CROWN OF LIGHT",
		"blind"
	},
	{
		"MOON PANTHER",
		"dark",
		"ECLIPSE LEAP",
		"seal"
	},
	{
		"WALKING CITADEL",
		"nature",
		"FALLING TOWERS",
		"armorbreak"
	},
	{
		"TWIN TUSKS",
		"fire",
		"TWIN EARTHQUAKE",
		"stun"
	},
	{
		"VERDANT LICH",
		"dark",
		"EMERALD DECAY",
		"poison"
	},
	{
		"SPORE MATRON",
		"nature",
		"SPORE STORM",
		"poison"
	},
	{
		"BRASS SCORPION",
		"fire",
		"FURNACE STING",
		"burn"
	},
	{
		"RIME SHOGUN",
		"water",
		"GLACIER CUT",
		"freeze"
	},
	{
		"CRYPT EMPRESS",
		"dark",
		"SOUL ECLIPSE",
		"despair"
	}
}
for v6 in pairs(v_u_2.chapters) do
	local v7 = {}
	for v8 = 1, 7 do
		v7[v8] = v_u_2.id(v6, v8)
	end
	v_u_3.maps[v6] = v7
end
local v_u_9 = {
	{
		{ 1, 1, 2 },
		{ 2, 1, 2 },
		{ 1, 3, 2 }
	},
	{
		{ 2, 3, 7 },
		{ 1, 7, 3 },
		{ 7, 2, 3 }
	},
	{
		{ 3, 1, 2 },
		{ 7, 2, 1 },
		{ 5, 1, 3 }
	},
	{
		{ 7, 3, 2 },
		{ 2, 3, 7 },
		{ 6, 7, 2 }
	},
	{
		{ 2, 7, 3 },
		{ 5, 1, 6 },
		{ 4 }
	}
}
function v_u_3.Lineup(p10, p11) -- name: Lineup
	-- upvalues: (copy) v_u_3, (copy) v_u_9
	local v12 = (p10 - 1) % 5 + 1
	local v13 = v_u_3.maps
	local v14 = p10 / 5
	local v15 = v13[math.ceil(v14)]
	local v16 = {}
	local v17 = {}
	for v18, v19 in ipairs(v_u_9[v12][p11]) do
		v16[v18] = v15[v19]
		v17[v18] = v19 == 4 and "boss" or ((v19 == 5 or (v19 == 6 or p10 > 65 and v19 == 7)) and "elite" or "normal")
	end
	return v16, v17[1] == "boss", v17
end
local v_u_20 = {
	{
		"WATCH KEY",
		"GATE IRIS",
		"VIGIL HELM",
		"NIGHT CROWN"
	},
	{
		"CINDER RING",
		"IMP SEAL",
		"MAGMA MANTLE",
		"INFERNO FIST"
	},
	{
		"SNOW GOGGLES",
		"RIME BROOCH",
		"ICE FOX MASK",
		"POLAR MANTLE"
	},
	{
		"PRAYER BELL",
		"MAPLE FAN",
		"GHOST LAMP",
		"SHRINE HEART"
	},
	{
		"VINE BIND",
		"BLOOM RING",
		"CRESCENT BOW",
		"ANTLER MASK"
	},
	{
		"BRASS COG",
		"ROTOR BELT",
		"STEAM HAMMER",
		"FORGE HEART"
	},
	{
		"OLD ANCHOR",
		"TIDE HORN",
		"CORAL CLAW",
		"ABYSS TRIDENT"
	},
	{
		"GLASS PLUME",
		"DUSK MIRROR",
		"PRISM SABER",
		"ORACLE EYE"
	},
	{
		"LION COIN",
		"ROYAL CAPE",
		"OATH SHIELD",
		"REGENT CROWN"
	},
	{
		"WING BOOT",
		"SKY COMPASS",
		"STORM TALON",
		"THUNDER PIKE"
	},
	{
		"LAST TICKET",
		"GHOST WATCH",
		"RAIL LAMP",
		"NIGHT EXPRESS"
	},
	{
		"WAR SCALES",
		"FANG TORQUE",
		"WING AXE",
		"DRAGON HELM"
	},
	{
		"COMET STONE",
		"VOID ORB",
		"STAR CHAIN",
		"HYDRA FANGS"
	}
}
local v_u_21 = {
	{
		{ "shadow", "A blue fissure lights the teeth of the gate key." },
		{ "reader", "A watching eye marks the boundary of the Fourth Wall." },
		{ "karaka", "Dark steel plates fold into a watchful visor." },
		{ "shadow", "Violet shadow fire forms the points of this crown." }
	},
	{
		{ "heiress", "The ring glows from the embers inside its split band." },
		{ "sooyoung", "Black flames curl around the sealed token." },
		{ "jongin", "A mantle that leaves a trail of sparks behind its wearer." },
		{ "jongin", "A flame spear motif runs down each knuckle." }
	},
	{
		{ "strategist", "The paired lenses track the light of a floating beacon." },
		{ "strategist", "Ice crystals meet around a tiny blue lighthouse." },
		{ "sooyoung", "A second face for an avatar in the snow." },
		{ "karaka", "Overlapping blue plates protect the shoulders like steel bark." }
	},
	{
		{ "healer", "A quiet chime signals the start of a healing spell." },
		{ "chung", "Red petals spread into a fan like a sword flourish." },
		{ "white", "A stray soul burns inside the jade lamp." },
		{ "gongja", "A small sanctuary to carry into the next life." }
	},
	{
		{ "sangah", "Ariadne threads a path through the vines." },
		{ "healer", "A new leaf opens with every healing pulse." },
		{ "blade", "A crescent of light follows the curve of the bow." },
		{ "beast", "A wild spirit stirs behind the wooden mask." }
	},
	{
		{ "lloyd", "A builder measures the torque of a single brass tooth." },
		{ "lloyd", "A belt of gears converts mana into motion." },
		{ "artisan", "A smith drives steam through the hammer head." },
		{ "artisan", "Molten metal shines inside the furnace vents." }
	},
	{
		{ "bulwark", "A stone anchor carved to hold against the tide." },
		{ "arbiter", "A storm echoes in the spiral of the shell." },
		{ "beast", "Coral hooks curl like a white tiger claw." },
		{ "waveborn", "Three currents of shinsu twist around the spearhead." }
	},
	{
		{ "sangah", "A feather light enough for a messenger of Hermes." },
		{ "sooyoung", "The reflection moves like an independent avatar." },
		{ "blade", "A prism splits the light along the cutting edge." },
		{ "reader", "A violet iris reads the next turn of the story." }
	},
	{
		{ "thomas", "A gold lion stands for the strength of a giant." },
		{ "gunhee", "A blue mantle for the chairman at the front line." },
		{ "squire", "Gold plates reinforce the blue crest of a protector." },
		{ "gunhee", "A steady hand carries the weight of a crown." }
	},
	{
		{ "sangah", "Winged heels trace the steps of Hermes." },
		{ "strategist", "The needle points toward the next lighthouse." },
		{ "sage", "A kick leaves a claw of lightning in the clouds." },
		{ "bulwark", "Storm light wraps the tip of the ancient spear." }
	},
	{
		{ "reader", "A ticket to the opening chapter of a new scenario." },
		{ "gongja", "The second hand rewinds at the final stop." },
		{ "regressor", "A dim light guides the way back to the first station." },
		{ "reader", "An entire midnight train fits inside this token." }
	},
	{
		{ "gunhee", "A balance between resolve and responsibility." },
		{ "beast", "Fangs form a collar around the spirit of a tiger." },
		{ "thomas", "A heavy axe made for the hands of a giant." },
		{ "cheon", "A crimson visor frames the eyes of a sky demon." }
	},
	{
		{ "urek", "The impact of a single punch leaves a star in the stone." },
		{ "waveborn", "A sphere of compressed shinsu pulls light inward." },
		{ "reader", "A chain of constellations links distant stories." },
		{ "hansoo", "Dark energy gathers between the teeth of a monster." }
	}
}
local v_u_22 = {
	[152] = { "sangah", "Feathered strings carry a message over the clouds." },
	[153] = { "dongsoo", "The beat grows louder as the charge draws near." },
	[154] = { "waveborn", "The whistle bends the currents passing through it." },
	[155] = { "white", "The sound calls to wandering souls after midnight." },
	[156] = { "bloodwing", "The rose shades from red to black at the edges." },
	[157] = { "gongja", "A single moment sealed in amber." },
	[158] = { "karaka", "An armored shell hides a shard of the void." },
	[159] = { "urek", "A blue crystal catches the light above the Tower." },
	[160] = { "regressor", "A key to the door at the end of the last run." },
	[161] = { "gongja", "Gold stars mark the hours on a violet clock face." },
	[162] = { "thomas", "Interlocking links hold the force of a giant." },
	[163] = { "shadow", "A scarlet sun shines through a crown of shadow." }
}
local v_u_23 = {
	{ "rift_charm", "silver_wrap" },
	{ "moon_guard", "reader_seal", "frost_band" },
	{
		"ivory_crest",
		"dawn_pendant",
		"dawn_gauntlet",
		"azure_lens"
	},
	{ "night_mantle", "night_blade", "sovereign_core" }
}
local v_u_24 = {
	"GATEFALL",
	"FLARE CRUSH",
	"WINTER VEIL",
	"SPIRIT CALL",
	"VERDANT ARC",
	"BLAST FURNACE",
	"UNDERTOW",
	"MIRROR RIFT",
	"ROYAL AEGIS",
	"SKYBREAK",
	"LAST STOP",
	"SIEGE WALL",
	"VOID COLLAPSE"
}
function v_u_3.Apply(p_u_25) -- name: Apply
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_20, (copy) v_u_23, (copy) v_u_21, (copy) v_u_24, (copy) v_u_22
	for v26, v27 in pairs(v_u_1.assets) do
		p_u_25.Assets[v26] = v27
	end
	for v28, v29 in ipairs(v_u_4) do
		p_u_25.Enemies[v28].effect = v29
	end
	for v30, v31 in ipairs(v_u_5) do
		p_u_25.Enemies[v30 + 8] = {
			["name"] = nil,
			["element"] = nil,
			["special"] = nil,
			["effect"] = nil,
			["row"] = nil,
			["series"] = "Gate Chronicles",
			["name"] = v31[1],
			["element"] = v31[2],
			["special"] = v31[3],
			["effect"] = v31[4],
			["row"] = v30 + 7
		}
		local v32, v33, v34, v35
		if v30 > 28 then
			local v36 = (v30 - 29) / 4
			v32 = "Keepers" .. math.floor(v36)
			if v32 then
				v33 = (v30 - 1) % 4
				v34 = v_u_1.frames[v32][v33 * 4 + 1].h
				p_u_25.SpriteNativeLeft[v32] = true
				p_u_25.EnemyVisuals[v30 + 8] = {
					["art"] = v32,
					["row"] = v33,
					["body"] = v34,
					["height"] = ({
						112,
						104,
						82,
						100,
						94,
						130,
						97,
						119,
						103,
						120,
						92,
						120,
						126,
						98,
						115,
						127,
						108,
						94,
						107,
						109
					})[v30 - 8] or 139,
					["bossHeight"] = ({
						180,
						188,
						173,
						183,
						174,
						178,
						188,
						172
					})[v30] or 165
				}
			else
				v35 = (v30 - 1) / 4
				v32 = "Guardians" .. math.floor(v35)
				v33 = (v30 - 1) % 4
				v34 = v_u_1.frames[v32][v33 * 4 + 1].h
				p_u_25.SpriteNativeLeft[v32] = true
				p_u_25.EnemyVisuals[v30 + 8] = {
					["art"] = v32,
					["row"] = v33,
					["body"] = v34,
					["height"] = ({
						112,
						104,
						82,
						100,
						94,
						130,
						97,
						119,
						103,
						120,
						92,
						120,
						126,
						98,
						115,
						127,
						108,
						94,
						107,
						109
					})[v30 - 8] or 139,
					["bossHeight"] = ({
						180,
						188,
						173,
						183,
						174,
						178,
						188,
						172
					})[v30] or 165
				}
			end
		else
			v35 = (v30 - 1) / 4
			v32 = "Guardians" .. math.floor(v35)
			v33 = (v30 - 1) % 4
			v34 = v_u_1.frames[v32][v33 * 4 + 1].h
			p_u_25.SpriteNativeLeft[v32] = true
			p_u_25.EnemyVisuals[v30 + 8] = {
				["art"] = v32,
				["row"] = v33,
				["body"] = v34,
				["height"] = ({
					112,
					104,
					82,
					100,
					94,
					130,
					97,
					119,
					103,
					120,
					92,
					120,
					126,
					98,
					115,
					127,
					108,
					94,
					107,
					109
				})[v30 - 8] or 139,
				["bossHeight"] = ({
					180,
					188,
					173,
					183,
					174,
					178,
					188,
					172
				})[v30] or 165
			}
		end
	end
	v_u_2.enemies(p_u_25)
	v_u_3.byMap = {}
	for v37, v38 in ipairs(v_u_20) do
		local v39 = {}
		v_u_3.byMap[v37] = v39
		for v40, v41 in ipairs(v38) do
			local v42 = v_u_23[v40]
			local v43 = (v37 - 1) % #v42 + 1
			local v44 = table.clone(p_u_25.GearById[v42[v43]])
			v44.id = "chapter_" .. v37 .. "_" .. v40
			v44.name = v41
			v44.icon = 100 + (v37 - 1) * 4 + v40 - 1
			v44.storyChapter = v37
			v44.set = nil
			local v45 = v_u_21[v37][v40]
			local v46, v47 = table.unpack(v45)
			v44.designHunter = v46
			v44.designNote = v47
			if v40 == 4 then
				v44.ability = v_u_24[v37]
			end
			p_u_25.GearById[v44.id] = v44
			v39[v40] = v44.id
		end
	end
	v_u_3.special = {}
	for v48, v49 in ipairs({
		{
			{ 152, "SKY HARP" },
			{ 159, "AZURE ZENITH" },
			{ 161, "MOON DIAL" }
		},
		{
			{ 155, "MIDNIGHT BELL" },
			{ 157, "AMBER MINUTE" },
			{ 160, "LAST KEY" }
		},
		{
			{ 153, "MARCH DRUM" },
			{ 156, "SIEGE ROSE" },
			{ 162, "WARDEN CHAIN" }
		},
		{
			{ 154, "RIFT WHISTLE" },
			{ 158, "VOID GEODE" },
			{ 163, "ECLIPSE CROWN" }
		}
	}) do
		local v50 = v48 + 9
		v_u_3.special[v50] = {}
		for v51, v52 in ipairs(v49) do
			local v53 = v51 + 1
			local v54 = v_u_23[v51 == 1 and 3 or 4]
			local v55 = table.clone(p_u_25.GearById[v54[(v48 + v51 - 2) % #v54 + 1]])
			v55.id = "relic_" .. v50 .. "_" .. v53
			v55.icon = v52[1]
			v55.name = v52[2]
			v55.set = nil
			v55.storyChapter = v50
			v55.storyDiff = v53
			local v56 = v_u_22[v55.icon]
			local v57, v58 = table.unpack(v56)
			v55.designHunter = v57
			v55.designNote = v58
			v55.stats = {}
			for v59, v60 in pairs(p_u_25.GearById[v54[(v48 + v51 - 2) % #v54 + 1]].stats) do
				local v61 = (v59 == "atk" or v59 == "hp") and (1 + v51 * 0.05 or 1) or 1
				local v62 = v55.stats
				local v63 = {}
				local v64 = v60[1] * v61 * 100
				local v65 = math.round(v64) / 100
				local v66 = v60[2] * v61 * 100
				__set_list(v63, 1, {v65, math.round(v66) / 100})
				v62[v59] = v63
			end
			if v55.ability then
				v55.ability = v_u_24[v50] .. (v51 == 2 and " ECHO" or " ASCENDANT")
			end
			p_u_25.GearById[v55.id] = v55
			v_u_3.special[v50][v53] = v55
		end
	end
	for v67, v68 in ipairs(p_u_25.GuildTiers) do
		v68.enemy = 41 + v67
	end
	p_u_25.DungeonActs = {
		{
			["name"] = "SPORE HOLLOW",
			["roster"] = nil,
			["boss"] = 45,
			["roster"] = {
				25,
				26,
				21,
				23,
				24
			}
		},
		{
			["name"] = "BRASS WORKS",
			["roster"] = nil,
			["boss"] = 46,
			["roster"] = {
				27,
				28,
				19,
				20,
				34
			}
		},
		{
			["name"] = "RIME PASS",
			["roster"] = nil,
			["boss"] = 47,
			["roster"] = {
				22,
				33,
				30,
				4,
				29
			}
		},
		{
			["name"] = "THE CRYPT",
			["roster"] = nil,
			["boss"] = 48,
			["roster"] = {
				36,
				31,
				17,
				18,
				32
			}
		}
	}
	function p_u_25.DungeonLineup(p69) -- name: DungeonLineup
		-- upvalues: (copy) p_u_25
		local v70 = p_u_25.DungeonActs
		local v71 = p69 / 5
		local v72 = v70[math.ceil(v71)]
		if p69 % 5 == 0 then
			return { v72.boss }
		end
		local v73 = ({
			{ 1, 2, 3 },
			{ 2, 4, 1 },
			{ 5, 3, 4 },
			{ 4, 5, 2 }
		})[p69 % 5]
		local v74 = {}
		for v75, v76 in ipairs(v73) do
			v74[v75] = v72.roster[v76]
		end
		return v74
	end
	p_u_25.StoryAtlas = v_u_3
end
local v_u_77 = { 5, 3, 2 }
function v_u_3.StarterShare(p78, p79) -- name: StarterShare
	-- upvalues: (copy) v_u_77
	local v80 = #p78 / 3
	local v81 = v_u_77
	local v82 = p79 / v80
	return v81[math.ceil(v82)] / (v80 * 10)
end
function v_u_3.PickStarter(p83, p84) -- name: PickStarter
	-- upvalues: (copy) v_u_77
	local v85 = #p83 / 3
	local v86 = p84:NextInteger(1, v85 * 10)
	for v87, v88 in ipairs(v_u_77) do
		if v86 <= v88 * v85 then
			local v89 = (v87 - 1) * v85
			local v90 = v86 / v88
			return p83[v89 + math.ceil(v90)]
		end
		v86 = v86 - v88 * v85
	end
	error("Invalid starter gear pool")
end
function v_u_3.Pool(p91, p92, p93) -- name: Pool
	-- upvalues: (copy) v_u_3, (copy) v_u_23
	local v94 = p91 / 5
	local v95 = math.ceil(v94)
	local v96 = (p91 - 1) % 5 + 1
	local v97 = p93 or 1
	local v98 = { v_u_3.byMap[v95][p92] }
	local v99 = v_u_3.special[v95]
	if v99 then
		v99 = v_u_3.special[v95][v97]
	end
	if not v99 or v99.r ~= p92 then
		if p92 < 4 then
			local v100 = v_u_23[p92]
			local v101 = v100[(v95 + v96 + v97 - 3) % #v100 + 1]
			table.insert(v98, v101)
			if p92 == 1 then
				local v102 = v100[(v95 + v96 + v97 - 2) % #v100 + 1]
				for _, v103 in ipairs({ "_green", "_blue" }) do
					local v104 = v101 .. v103
					table.insert(v98, v104)
					local v105 = v102 .. v103
					table.insert(v98, v105)
				end
				if v95 >= 19 then
					local v106 = v98[1]
					v98[1] = v102
					v98[6] = v106
				end
			end
		end
		return v98
	end
	local v107 = v99.id
	table.insert(v98, v107)
	return v98
end
local v_u_108 = {
	["normal"] = {
		{
			0.84,
			0.16,
			0,
			0
		},
		{
			0.65,
			0.32,
			0.03,
			0
		},
		{
			0,
			0.84,
			0.159,
			0.001
		},
		{
			0,
			0.76,
			0.238,
			0.002
		}
	},
	["elite"] = {
		{
			0,
			0.48,
			0.12,
			0
		},
		{
			0,
			0.38,
			0.217,
			0.003
		},
		{
			0,
			0.29,
			0.302,
			0.008
		},
		{
			0,
			0.2,
			0.388,
			0.012
		}
	},
	["boss"] = {
		{
			0,
			0.7,
			0.29,
			0.01
		},
		{
			0,
			0.55,
			0.43,
			0.02
		},
		{
			0,
			0.37,
			0.6,
			0.03
		},
		{
			0,
			0.29,
			0.67,
			0.04
		}
	}
}
function v_u_3.Rates(p109, p110, p111, p112) -- name: Rates
	-- upvalues: (copy) v_u_108
	local v113 = v_u_108[p109][p110]
	local v114 = (p109 == "normal" and p111.normal or p111.boss) * ({
		1,
		1.15,
		1.35,
		1.6
	})[p110] * (p112 or 1)
	local v115 = p109 == "elite" and 1.6666666666666667 or 1
	local v116 = math.min(v114, v115)
	local v117 = {}
	for v118, v119 in ipairs(v113) do
		v117[v118] = v119 * v116
	end
	return v117
end
function v_u_3.Roll(p120, p121, p122, p123, p124, p125) -- name: Roll
	-- upvalues: (copy) v_u_3
	local v126 = p125:NextNumber()
	for v127, v128 in ipairs(v_u_3.Rates(p121, p122, p123, p124)) do
		if v126 < v128 then
			local v129 = v_u_3.Pool(p120, v127, p122)
			if v127 == 1 then
				return v_u_3.PickStarter(v129, p125)
			else
				return v129[p125:NextInteger(1, #v129)]
			end
		end
		v126 = v126 - v128
	end
end
function v_u_3.Preview(p130, p131, p132, p133) -- name: Preview
	-- upvalues: (copy) v_u_3
	local v134 = {
		["normal"] = 0,
		["elite"] = 0,
		["boss"] = 0
	}
	local v135 = {}
	local v136 = {}
	for v137 = 1, 3 do
		local v138, _, v139 = v_u_3.Lineup(p130, v137)
		for v140, v141 in ipairs(v138) do
			local v142 = v139[v140]
			v134[v142] = v134[v142] + 1
			if v135[v141] then
				continue
			end
			table.insert(v136, {
				["id"] = v141,
				["role"] = v142
			})
			v135[v141] = true
		end
	end
	local v143 = {}
	for v144 = 4, 1, -1 do
		local v145 = v_u_3.Pool(p130, v144, p131)
		for v146, v147 in ipairs(v145) do
			local v148 = v144 == 1 and v_u_3.StarterShare(v145, v146) or 1 / #v145
			local v149 = {}
			local v150 = 1
			for _, v151 in ipairs({ "normal", "elite", "boss" }) do
				local v152 = v_u_3.Rates(v151, p131, p132, p133)[v144] * v148
				v149[v151] = v134[v151] > 0 and v152 and v152 or 0
				v150 = v150 * (1 - v152) ^ v134[v151]
			end
			if v150 >= 1 then
				break
			end
			local v153 = {
				["id"] = v147,
				["rates"] = v149,
				["chance"] = 1 - v150
			}
			table.insert(v143, v153)
		end
	end
	return v143, v136, v134
end
return v_u_3
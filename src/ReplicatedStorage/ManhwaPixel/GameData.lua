-- Path : ReplicatedStorage.ManhwaPixel.GameData
local v_u_1 = {}
local v2 = require(script.Parent.HunterRules)
v_u_1.HasElement = v2.HasElement
v_u_1.ElementName = v2.ElementName
function v_u_1.IsDivine(p3) -- name: IsDivine
	-- upvalues: (copy) v_u_1
	local v4 = v_u_1.Heroes[p3]
	local v5
	if v4 == nil then
		v5 = false
	else
		v5 = v4.r == 6
	end
	return v5
end
function v_u_1.LevelCap(p6, p7) -- name: LevelCap
	-- upvalues: (copy) v_u_1
	return (v_u_1.IsDivine(p6) or p7 and p7.awake) and 80 or 60
end
v_u_1.ModeGems = require(script.Parent.ModeGemReward)
v_u_1.Rush = require(script.Parent.RushRules)
v_u_1.Version = 1
v_u_1.AssetsAwakeLaunchId = "rbxassetid://120934418663297"
v_u_1.Assets = {
	["Jinwoo"] = "rbxassetid://121790986245133",
	["RosterA"] = "rbxassetid://125199923657720",
	["RosterB"] = "rbxassetid://133061297681243",
	["Enemies"] = "rbxassetid://140455491010705",
	["Awakened"] = "rbxassetid://95395679323941",
	["Background"] = "rbxassetid://87053176761597",
	["Icons"] = "rbxassetid://75506592165154",
	["Glyphs"] = "rbxassetid://74040547480902"
}
v_u_1.Assets.Infinite = "rbxassetid://126750929486026"
v_u_1.Assets.Story = "rbxassetid://129305678040813"
v_u_1.Assets.Raid = "rbxassetid://110782408483577"
v_u_1.Assets.Rush = "rbxassetid://86330160641781"
v_u_1.Assets.Element = "rbxassetid://120859966904465"
v_u_1.Assets.World = "rbxassetid://136498049270675"
v_u_1.Assets.Guild = "rbxassetid://112340300735033"
v_u_1.Assets.Arena = "rbxassetid://133417671170986"
v_u_1.Assets.Duel = "rbxassetid://72496280269623"
v_u_1.Assets.Dummy = "rbxassetid://71733016868054"
v_u_1.Assets.SummonStandardBanner = "rbxassetid://101896221954375"
v_u_1.Assets.SummonLimitedBanner = "rbxassetid://92109937728588"
v_u_1.Assets.RaidBossForms = "rbxassetid://135981429061145"
v_u_1.Assets.RaidOmenFX = "rbxassetid://122578963369545"
v_u_1.Assets.BossPresence = "rbxassetid://105840871623402"
v_u_1.Assets.UltimateCrescendo = "rbxassetid://133257299294819"
v_u_1.Assets.RosterEightFinish = "rbxassetid://79400045518039"
v_u_1.Assets.RosterEightBaseMoves = "rbxassetid://80382331829180"
v_u_1.Assets.RosterEightAuras = "rbxassetid://95389900186831"
v_u_1.Assets.HunterThomas = "rbxassetid://130778877912845"
v_u_1.Assets.HunterGunhee = "rbxassetid://114077578942808"
v_u_1.Assets.HunterJongin = "rbxassetid://107098380949012"
v_u_1.Assets.HunterDongsoo = "rbxassetid://103217765805687"
v_u_1.Assets.HunterYuri = "rbxassetid://95813250234527"
v_u_1.Assets.HunterUrek = "rbxassetid://75347684141876"
v_u_1.Assets.HunterWhite = "rbxassetid://136994118329294"
v_u_1.Assets.HunterKaraka = "rbxassetid://94756426730313"
v_u_1.SceneAssets = {
	["infinite"] = "Infinite",
	["story"] = "Story",
	["raid"] = "Raid",
	["rush"] = "Rush",
	["element"] = "Element",
	["world"] = "World",
	["guild"] = "Guild",
	["dungeon"] = "Background",
	["arena"] = "Arena",
	["duel"] = "Duel",
	["dummy"] = "Dummy"
}
v_u_1.Assets.ShadowMelee = "rbxassetid://107383927035096"
v_u_1.Assets.Stars = "rbxassetid://128574912332125"
v_u_1.Assets.Stats = "rbxassetid://90426208197774"
v_u_1.Assets.JinwooOriginalVFX = "rbxassetid://80613519954458"
v_u_1.Assets.MonarchOriginalVFX = "rbxassetid://78099377552408"
v_u_1.Assets.AwakeJinwoo = "rbxassetid://85259397335814"
v_u_1.StatIcons = {
	["HP"] = 0,
	["ATK"] = 1,
	["INTERVAL"] = 2,
	["CRIT"] = 3,
	["ENERGY"] = 4,
	["SPECIAL"] = 5,
	["LIFESTEAL"] = 6,
	["DEFENSE"] = 7,
	["DODGE"] = 8,
	["GRADE"] = 9
}
v_u_1.StatDescriptions = {
	["HP"] = "HP / Maximum health. A hunter falls when their remaining health reaches zero.",
	["ATK"] = "ATK / Base attack power used by normal attacks, damaging skills and healing formulas.",
	["INTERVAL"] = "INTERVAL / Time between normal attacks. A lower interval means faster attacks.",
	["CRIT"] = "CRIT / Chance to deal a critical hit. The second number is the 60% chance cap.",
	["ENERGY"] = "ENERGY / Energy gained per normal attack or healing action. Skills become ready at 100 energy.",
	["SPECIAL"] = "SPECIAL / Skill power multiplier. 100% is base power; bonuses increase skill scaling.",
	["LIFESTEAL"] = "LIFESTEAL / Restore a portion of direct damage dealt as health. Does not restore health from blocked damage.",
	["DEFENSE"] = "DEFENSE / Reduces incoming direct damage before shields absorb the remaining hit.",
	["DODGE"] = "DODGE / Chance to evade an incoming direct attack completely.",
	["GRADE"] = "GRADE / Duplicate upgrades for this hunter, from +0 to +5. Separate from rarity stars."
}
v_u_1.StarStyle = {
	[3] = 0,
	[4] = 0,
	[5] = 1,
	[6] = 2,
	[7] = 3
}
v_u_1.StarStyleNames = {
	[3] = "GOLD",
	[4] = "GOLD",
	[5] = "CRYSTAL",
	[6] = "IRIDESCENT",
	[7] = "ROYAL",
	[8] = "VOID"
}
v_u_1.UltimateScale = {
	["shadow"] = 2.2,
	["reader"] = 2.25,
	["squire"] = 2.2,
	["healer"] = 2.3,
	["blade"] = 2.4,
	["strategist"] = 2.2,
	["waveborn"] = 2.5,
	["regressor"] = 2.25,
	["beast"] = 2.2
}
v_u_1.Rarity = {
	{
		["name"] = "RARE",
		["stars"] = 3,
		["color"] = "#7dbaff",
		["hp"] = 500,
		["atk"] = 50
	},
	{
		["name"] = "EPIC",
		["stars"] = 4,
		["color"] = "#bc91ef",
		["hp"] = 575,
		["atk"] = 58
	},
	{
		["name"] = "LEGENDARY",
		["stars"] = 5,
		["color"] = "#99e2ec",
		["hp"] = 660,
		["atk"] = 66
	},
	{
		["name"] = "MYTHIC",
		["stars"] = 6,
		["color"] = "#c084f5",
		["hp"] = 821,
		["atk"] = 84,
		["infiniteBase"] = nil,
		["infiniteBase"] = {
			["hp"] = 760,
			["atk"] = 76
		}
	}
}
v_u_1.Rarity[5] = {
	["name"] = "SECRET",
	["stars"] = 8,
	["color"] = "#fca6d5",
	["hp"] = 980,
	["atk"] = 99,
	["infiniteBase"] = nil,
	["infiniteBase"] = {
		["hp"] = 875,
		["atk"] = 88
	}
}
for v8, v9 in ipairs({
	"#3b8cff",
	"#a75bff",
	"#ffd247",
	"#ff5d73",
	"#f24dde"
}) do
	v_u_1.Rarity[v8].color = v9
end
v_u_1.Assets.AwakenedLaunch = v_u_1.AssetsAwakeLaunchId
v_u_1.Assets.Sage = "rbxassetid://107974271141632"
v_u_1.Assets.MoriSecret = "rbxassetid://105606599590971"
v_u_1.Assets.MoriOriginalVFX = "rbxassetid://84522570381099"
v_u_1.Assets.RosterC = "rbxassetid://126447575845404"
v_u_1.Assets.Arbiter = "rbxassetid://134613400860632"
v_u_1.Roles = {
	["fighter"] = {
		["hp"] = 1,
		["atk"] = 1
	},
	["tank"] = {
		["hp"] = 1.5,
		["atk"] = 0.7
	},
	["healer"] = {
		["hp"] = 0.9,
		["atk"] = 0.75
	},
	["support"] = {
		["hp"] = 1.1,
		["atk"] = 0.8
	},
	["ranged"] = {
		["hp"] = 0.85,
		["atk"] = 1.2
	}
}
v_u_1.HeroOrder = {
	"shadow",
	"reader",
	"squire",
	"healer",
	"blade",
	"strategist",
	"waveborn",
	"regressor",
	"beast",
	"artisan",
	"heiress",
	"bulwark",
	"bloodwing",
	"arbiter",
	"sage"
}
v_u_1.Heroes = {
	["shadow"] = {
		["name"] = "SHADOW SOVEREIGN",
		["r"] = 4,
		["role"] = "fighter",
		["element"] = "dark",
		["art"] = "Jinwoo",
		["row"] = 0,
		["interval"] = 1.397,
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "MUTILATION",
		["specialKind"] = "flurry",
		["passive"] = "SHADOW EXTRACTION",
		["passiveText"] = "The first enemy defeated each wave becomes a shadow ally for 5 seconds.",
		["specialText"] = "Ten fast dagger strikes, followed by a crossing finisher.",
		["color"] = "#ad75f5",
		["awakenName"] = "NIGHT EMPEROR",
		["hits"] = {
			{ 0.34, 0.508 },
			{ 0.5, 0.423333 }
		}
	},
	["reader"] = {
		["name"] = "LAST READER",
		["r"] = 2,
		["role"] = "support",
		["element"] = "dark",
		["art"] = "RosterA",
		["row"] = 0,
		["interval"] = 1.6,
		["special"] = "UNWRITTEN CHAPTER",
		["specialKind"] = "reader",
		["passive"] = "FORESIGHT",
		["passiveText"] = "From battle start, everyone on the team gains +8% DEF (75% cap). No debuff or cast required.",
		["specialText"] = "Read enemy intentions, reveal weak points and raise a personal story barrier.",
		["color"] = "#b5def1",
		["awakenName"] = "FINAL NARRATOR"
	},
	["squire"] = {
		["name"] = "IRON SQUIRE",
		["r"] = 1,
		["role"] = "tank",
		["element"] = "nature",
		["art"] = "RosterA",
		["row"] = 1,
		["interval"] = 1.8,
		["special"] = "BASTION OATH",
		["specialKind"] = "guard",
		["passive"] = "STEADFAST",
		["passiveText"] = "Takes 15% less damage and starts every wave with a 15% HP shield.",
		["specialText"] = "Shield the whole team and taunt enemies for 4 seconds.",
		["color"] = "#88bad8",
		["awakenName"] = "AEGIS COMMANDER"
	},
	["healer"] = {
		["name"] = "AMBER SAINT",
		["r"] = 1,
		["role"] = "healer",
		["element"] = "water",
		["art"] = "RosterA",
		["row"] = 2,
		["interval"] = 1.75,
		["special"] = "DAWN SANCTUARY",
		["specialKind"] = "heal",
		["passive"] = "GENTLE LIGHT",
		["passiveText"] = "Heals the ally with the lowest HP ratio. Normal healing +15% (+40% when Awake). Special heals gain +15%.",
		["specialText"] = "Heal all allies, cleanse their debuffs and grant regeneration.",
		["color"] = "#86dfc5",
		["awakenName"] = "VERDANT SERAPH"
	},
	["blade"] = {
		["name"] = "RADIANT BLADE",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "RosterA",
		["row"] = 3,
		["interval"] = 1.4,
		["special"] = "DAWN SWORD DANCE",
		["specialKind"] = "aoe",
		["passive"] = "LUMINOUS EDGE",
		["passiveText"] = "15% bonus critical chance. Critical hits restore 2% of maximum HP.",
		["specialText"] = "A dance of light cuts every enemy and reduces their defense.",
		["color"] = "#e3f4ff",
		["awakenName"] = "SOLAR VALKYRIE"
	},
	["strategist"] = {
		["name"] = "AZURE STRATEGIST",
		["r"] = 2,
		["role"] = "support",
		["element"] = "water",
		["art"] = "RosterB",
		["row"] = 2,
		["interval"] = 1.65,
		["special"] = "FROZEN LIGHTHOUSE",
		["specialKind"] = "haste",
		["passive"] = "TACTICAL LINK",
		["passiveText"] = "From battle start, the team gains +10% attack speed and +10% energy gain.",
		["specialText"] = "Hasten all allies, restore 25 energy and freeze the front enemy.",
		["color"] = "#72ddf0",
		["awakenName"] = "FROST ARCHITECT"
	},
	["waveborn"] = {
		["name"] = "ABYSSAL HEIR",
		["r"] = 3,
		["role"] = "ranged",
		["element"] = "water",
		["art"] = "RosterB",
		["row"] = 1,
		["interval"] = 1.5,
		["special"] = "ABYSSAL TIDEBREAK",
		["specialKind"] = "wave",
		["passive"] = "ENDLESS DEPTH",
		["passiveText"] = "Every normal attack permanently adds 2% attack for this wave, up to 20%.",
		["specialText"] = "Unleash a wave at every enemy, slowing them for 4 seconds.",
		["color"] = "#77c6ed",
		["awakenName"] = "BOUNDLESS TIDE"
	},
	["regressor"] = {
		["name"] = "ETERNAL REGRESSOR",
		["r"] = 4,
		["role"] = "fighter",
		["element"] = "dark",
		["art"] = "RosterB",
		["row"] = 0,
		["interval"] = 1.45,
		["special"] = "THOUSANDTH RETURN",
		["specialKind"] = "execute",
		["passive"] = "ONE MORE LIFE",
		["passiveText"] = "Once per battle, survive a lethal hit and recover 30% of maximum HP.",
		["specialText"] = "A powerful single strike. Double damage against targets below 30% HP.",
		["color"] = "#8e9ff1",
		["awakenName"] = "TIMELESS SWORD"
	},
	["beast"] = {
		["name"] = "IVORY FANG",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "nature",
		["art"] = "RosterB",
		["row"] = 3,
		["interval"] = 1.5,
		["special"] = "MOONBEAST REND",
		["specialKind"] = "bleed",
		["passive"] = "PREDATOR INSTINCT",
		["passiveText"] = "Deal 20% more damage to enemies affected by Decay and heal for 5% of damage dealt.",
		["specialText"] = "Rend the front enemy, applying Decay and armor break.",
		["color"] = "#d6dce9",
		["awakenName"] = "WHITE MOON TYRANT"
	},
	["artisan"] = {
		["name"] = "CRIMSON ARTISAN",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "fire",
		["art"] = "RosterC",
		["row"] = 0,
		["interval"] = 1.65,
		["special"] = "TEMPERED SWORD DANCE",
		["specialKind"] = "forge",
		["passive"] = "FORGED RESOLVE",
		["passiveText"] = "After using a special, gain 20% attack for 5 seconds.",
		["specialText"] = "Three heavy sword cuts. The last cut breaks the target\'s armor.",
		["color"] = "#ff9b6c",
		["awakenName"] = "CROWNED FORGEMASTER",
		["awakeArt"] = "RosterC"
	},
	["heiress"] = {
		["name"] = "VERMILION HEIRESS",
		["r"] = 2,
		["role"] = "ranged",
		["element"] = "fire",
		["art"] = "RosterC",
		["row"] = 1,
		["interval"] = 1.7,
		["special"] = "VERMILION BLOOM",
		["specialKind"] = "flame",
		["passive"] = "UNYIELDING EMBER",
		["passiveText"] = "Normal attacks have a 20% chance to burn the target.",
		["specialText"] = "Release a fan of flame, damaging and burning every enemy.",
		["color"] = "#ff806b",
		["awakenName"] = "SCARLET INFERNO",
		["awakeArt"] = "RosterC"
	},
	["bulwark"] = {
		["name"] = "JADE BULWARK",
		["r"] = 1,
		["role"] = "tank",
		["element"] = "nature",
		["art"] = "RosterC",
		["row"] = 2,
		["interval"] = 1.9,
		["special"] = "ANCIENT STONE HUNT",
		["specialKind"] = "stone",
		["passive"] = "STONE HIDE",
		["passiveText"] = "Takes 10% less damage. Every fourth normal attack grants a 10% HP shield.",
		["specialText"] = "Spear strike that stuns the front target. Gain guard and taunt.",
		["color"] = "#9bd3a0",
		["awakenName"] = "ANCIENT EARTH WARDEN",
		["awakeArt"] = "RosterC"
	},
	["bloodwing"] = {
		["name"] = "BLOODWING SAINT",
		["r"] = 2,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "RosterC",
		["row"] = 3,
		["interval"] = 1.6,
		["special"] = "CRIMSON REPRIEVE",
		["specialKind"] = "bloodheal",
		["passive"] = "PUREBLOOD VITALITY",
		["passiveText"] = "Recover 8% of damage dealt as HP. Pureblood vitality restores the caster.",
		["specialText"] = "Strike one enemy and regenerate 4% maximum HP per second for 5 seconds.",
		["color"] = "#f1a3c2",
		["awakenName"] = "RUBY SERAPH",
		["awakeArt"] = "RosterC"
	},
	["arbiter"] = {
		["name"] = "JADE ARBITER",
		["r"] = 3,
		["role"] = "support",
		["element"] = "water",
		["art"] = "Arbiter",
		["row"] = 0,
		["animationAtlas"] = true,
		["interval"] = 1.6,
		["special"] = "DRAGON PALM VERDICT",
		["specialKind"] = "gravity",
		["passive"] = "UNSHAKEN STANCE",
		["passiveText"] = "All allies gain 5% defense. Normal attacks have a 10% chance to slow.",
		["specialText"] = "A water-dragon palm strike damages every enemy and briefly stuns the front enemy.",
		["color"] = "#84d8c1",
		["awakenName"] = "CELESTIAL JUDGE",
		["awakeArt"] = "Arbiter"
	},
	["sage"] = {
		["name"] = "SKYBREAKER SAGE",
		["r"] = 5,
		["starRank"] = 8,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "Sage",
		["row"] = 0,
		["animationAtlas"] = true,
		["interval"] = 1.3,
		["special"] = "HEAVEN PIERCING STAFF",
		["specialKind"] = "staff",
		["passive"] = "RENEWAL COMBINATION",
		["passiveText"] = "Every third normal attack adds a follow-up kick for 60% attack damage.",
		["specialText"] = "A roundhouse kick opens the combo, followed by an extending staff smash and a shockwave.",
		["color"] = "#ffd17c",
		["awakenName"] = "SKYBOUND MONARCH",
		["awakeArt"] = "Sage"
	}
}
for _, v10 in ipairs({
	"artisan",
	"heiress",
	"bulwark",
	"bloodwing",
	"arbiter",
	"sage"
}) do
	v_u_1.UltimateScale[v10] = v10 == "sage" and 2.3 or 2.2
end
v_u_1.SpriteCellSize = {
	["AwakenedLaunch"] = 170.66666666666666
}
for v11, v12 in ipairs({
	"artisan",
	"heiress",
	"bulwark",
	"bloodwing",
	"arbiter",
	"sage"
}) do
	v_u_1.Heroes[v12].awakeArt = "AwakenedLaunch"
	v_u_1.Heroes[v12].awakeRow = v11 - 1
end
v_u_1.GuildQuests = {
	{
		["stat"] = "kills",
		["goal"] = 7500,
		["text"] = "DEFEAT ENEMIES"
	},
	{
		["stat"] = "waves",
		["goal"] = 900,
		["text"] = "CLEAR WAVES"
	},
	{
		["stat"] = "bosses",
		["goal"] = 225,
		["text"] = "DEFEAT BOSSES"
	},
	{
		["stat"] = "summons",
		["goal"] = 600,
		["text"] = "SUMMON HUNTERS"
	},
	{
		["stat"] = "specials",
		["goal"] = 4500,
		["text"] = "USE SPECIALS"
	}
}
v_u_1.GuildShop = {
	{
		["id"] = "ore",
		["name"] = "50 FORGE ORE",
		["cost"] = 10,
		["field"] = "ore",
		["amount"] = 50
	},
	{
		["id"] = "crest",
		["name"] = "1 CREST TOKEN",
		["cost"] = 15,
		["field"] = "crestTokens",
		["amount"] = 1
	},
	{
		["id"] = "egg",
		["name"] = "1 PET EGG",
		["cost"] = 25,
		["field"] = "egg",
		["amount"] = 1
	}
}
v_u_1.GuildChestCost = 1000000
v_u_1.Expeditions = require(script.Parent.GuildExpeditions)
v_u_1.GuildTiers = {
	{
		["name"] = "NORMAL",
		["hp"] = 30000000,
		["gems"] = nil,
		["ore"] = 750,
		["tokens"] = 5,
		["gems"] = v_u_1.ModeGems(6000, "guild")
	},
	{
		["name"] = "HARD",
		["hp"] = 60000000,
		["gems"] = nil,
		["ore"] = 2000,
		["tokens"] = 10,
		["gems"] = v_u_1.ModeGems(18000, "guild")
	},
	{
		["name"] = "NIGHTMARE",
		["hp"] = 120000000,
		["gems"] = nil,
		["ore"] = 4000,
		["tokens"] = 15,
		["gems"] = v_u_1.ModeGems(36000, "guild")
	}
}
function v_u_1.GuildBossProgress(p13, p14) -- name: GuildBossProgress
	if p14 == 1 then
		return p13.damage or 0, p13.damageBy or {}
	end
	local v15 = (p13.guardians or {})[tostring(p14)]
	return v15 and (v15.damage or 0) or 0, v15 and v15.by or {}
end
v_u_1.BlueGems = require(script.Parent.BlueGemReward)
v_u_1.EarnBlue = require(script.Parent.GemCredit).earn
function v_u_1.GuardianRewards(p16, p17, p18) -- name: GuardianRewards
	-- upvalues: (copy) v_u_1
	local v19 = v_u_1.GuildTiers[p16]
	return {
		["gems"] = nil,
		["ore"] = nil,
		["crestTokens"] = nil,
		["egg"] = 2,
		["guildTokens"] = nil,
		["guildLootBags"] = nil,
		["elementKeys"] = nil,
		["bastionCores"] = nil,
		["gems"] = (p18 and v_u_1.EarnBlue or v_u_1.BlueGems)(p17, v19.gems),
		["ore"] = v19.ore,
		["crestTokens"] = v19.tokens * 2,
		["guildTokens"] = v19.tokens + p16 * 2,
		["guildLootBags"] = p16,
		["elementKeys"] = p16 == 4 and 2 or (p16 == 3 and 1 or 0),
		["bastionCores"] = p16 == 4 and 1 or 0
	}
end
function v_u_1.GuardianState(p20, p21, p22, p23, p24, p25) -- name: GuardianState
	-- upvalues: (copy) v_u_1
	if not p21 or (not p21.day or (p24 ~= p20.guildId and true or p23 ~= p21.day)) then
		return "stale", 0, 0
	else
		local v26, v27 = v_u_1.GuildBossProgress(p21, p22)
		local v28 = v_u_1.GuildTiers[p22].hp - v26
		local v29 = math.max(0, v28)
		local v30 = p20.userId
		local v31 = v27[tostring(v30)] or 0
		local v32 = (p20.guildBossClaims or {})[v_u_1.GuildBossClaimKey(p24, p23, p22)]
		local v33 = p20.pendingGuildFight
		if v32 or p22 == 4 and p20.bastionClaimDay == p23 then
			return "claimed", v29, v31
		elseif p25 or v33 and (v33.guildId == p24 and ((v33.tier or 1) == p22 and v33.day == p23)) then
			return "saving", v29, v31
		elseif v31 <= 0 then
			return "none", v29, v31
		else
			return v29 == 0 and "ready" or "active", v29, v31
		end
	end
end
function v_u_1.GuildBossClaimKey(p34, p35, p36) -- name: GuildBossClaimKey
	local v37 = p34 .. ":" .. p35
	return p36 == 1 and v37 and v37 or v37 .. ":" .. p36
end
v_u_1.CollectionGoals = {
	4,
	6,
	9,
	12,
	15
}
function v_u_1.StarRank(p38, p39) -- name: StarRank
	-- upvalues: (copy) v_u_1
	local v40 = v_u_1.Heroes[p38]
	local v41 = v_u_1.Rarity[v40.r].stars
	if v41 >= 8 then
		return v41
	else
		return v40.starRank or v41 + (p39 and 1 or 0)
	end
end
function v_u_1.MythicKeys(p42) -- name: MythicKeys
	-- upvalues: (copy) v_u_1
	local v43 = {}
	for _, v44 in ipairs(v_u_1.HeroOrder) do
		local v45 = v_u_1.Heroes[v44]
		if v45.r ~= 4 or not p42 and (v45.limited and not (v_u_1.RiftMythics and (table.find(v_u_1.RiftMythics, v44) and v_u_1.IsHeroEnabled(v44)))) then
			continue
		end
		table.insert(v43, v44)
	end
	return v43
end
function v_u_1.CurrentFeatured(p46) -- name: CurrentFeatured
	-- upvalues: (copy) v_u_1
	local v47
	if p46 >= 1797259200 then
		v47 = p46 < 1797261060
	else
		v47 = false
	end
	if v47 then
		return "regressor"
	end
	local v48 = v_u_1.MythicKeys()
	local v49 = p46 / 1200
	return v48[math.floor(v49) % #v48 + 1]
end
v_u_1.FreeSummonCount = 10
local v_u_50 = require(script.Parent.NiflheimRates)
local v_u_51 = require(script.Parent.LuckySummon)
v_u_1.LimitedSummonsEnabled = true
v_u_1.RiftMythics = table.freeze({ "ud1_solar", "ud1_jade" })
function v_u_1.LimitedOpen(p52) -- name: LimitedOpen
	-- upvalues: (copy) v_u_1, (copy) v_u_50
	local v53 = p52 or v_u_1.SummonNow()
	local v54, v55 = v_u_50.window()
	local v56
	if v_u_1.LimitedSummonsEnabled == true and (v_u_1.UD1Studio ~= nil and (v54 ~= nil and v54 <= v53)) then
		v56 = v53 < v55
	else
		v56 = false
	end
	return v56
end
function v_u_1.SummonNow() -- name: SummonNow
	local v57 = workspace:GetServerTimeNow()
	return math.floor(v57)
end
function v_u_1.SummonBannerInfo(p58, p59) -- name: SummonBannerInfo
	-- upvalues: (copy) v_u_1, (copy) v_u_50
	if p58 ~= "limited" then
		local v60
		if p59 >= 1797259200 then
			v60 = p59 < 1797261060
		else
			v60 = false
		end
		local v61
		if v60 then
			v61 = 1797261060
		else
			local v62 = p59 / 1200
			v61 = (math.floor(v62) + 1) * 1200
		end
		return {
			["name"] = "STANDARD",
			["featured"] = nil,
			["nextFeatured"] = nil,
			["endsAt"] = nil,
			["featured"] = { v_u_1.CurrentFeatured(p59) },
			["nextFeatured"] = { v_u_1.CurrentFeatured(v61) },
			["endsAt"] = v61
		}
	end
	local v63 = p59 or v_u_1.SummonNow()
	local v64, v65 = v_u_50.window()
	local v66
	if v_u_1.LimitedSummonsEnabled == true and (v_u_1.UD1Studio ~= nil and (v64 ~= nil and v64 <= v63)) then
		v66 = v63 < v65
	else
		v66 = false
	end
	local v67 = v66 and v_u_50.pair or {}
	return {
		["name"] = "NIFLHEIM",
		["niflheim"] = true,
		["whiteGhost"] = false,
		["featured"] = nil,
		["mythics"] = nil,
		["nextFeatured"] = nil,
		["endsAt"] = nil,
		["closed"] = nil,
		["featured"] = v67,
		["mythics"] = v67,
		["nextFeatured"] = {},
		["endsAt"] = v65,
		["closed"] = not v66
	}
end
function v_u_1.SecretSummonPool(p68, p69) -- name: SecretSummonPool
	-- upvalues: (copy) v_u_1
	if p68 == "limited" and not v_u_1.LimitedOpen(p69 or v_u_1.SummonNow()) then
		return {}
	end
	local v70 = {}
	for _, v71 in ipairs({
		"ud1_tide",
		"ud1_greed",
		"sage",
		"enryu",
		"frey"
	}) do
		if not v_u_1.SealedHunter(v71) or v_u_1.Heroes[v71].r ~= 5 then
			continue
		end
		table.insert(v70, v71)
	end
	return v70
end
function v_u_1.SummonPools(p72, p73, p74) -- name: SummonPools
	-- upvalues: (copy) v_u_1
	local v75 = p73 or v_u_1.SummonNow()
	local v76 = p74 or v_u_1.SummonBannerInfo(p72, v75)
	if v76.closed or p72 == "limited" and (not v_u_1.LimitedOpen(v75) or v76.endsAt ~= v_u_1.SummonBannerInfo(p72, v75).endsAt) then
		return {
			{},
			{},
			{},
			{},
			{},
			{}
		}
	end
	local v77 = {
		{},
		{},
		{},
		v76.mythics or v76.featured,
		v_u_1.SecretSummonPool(p72, v75),
		{ "kangwoo" }
	}
	local v78 = v76.whiteGhost and v_u_1.ReleasedOrder or v_u_1.HeroOrder
	for _, v79 in ipairs(v78) do
		local v80 = v_u_1.Heroes[v79]
		if v80.r >= 4 or (v80.limited or not v_u_1.IsHeroEnabled(v79)) then
			continue
		end
		local v81 = v77[v80.r]
		table.insert(v81, v79)
	end
	return v77
end
function v_u_1.SummonOdds(p82, p83, p84, p85, p86) -- name: SummonOdds
	-- upvalues: (copy) v_u_1, (copy) v_u_51
	local v87 = p84 or v_u_1.SummonNow()
	if p86 then
		p82 = v_u_51.effective(p82, p86, v87)
	end
	local v88 = v_u_1.SummonPools(p85, v87)
	local v89 = {}
	for _, v90 in ipairs(v_u_1.HeroOrder) do
		v89[v90] = 0
	end
	if #v88[1] == 0 then
		return v89
	end
	if #v88[2] == 0 then
		return v89
	end
	if #v88[3] == 0 then
		return v89
	end
	if #v88[4] == 0 then
		return v89
	end
	if #v88[5] == 0 then
		return v89
	end
	if #v88[6] == 0 then
		return v89
	end
	local v91 = p83 + p82.pity >= 5000
	for v92 = 1, 6 do
		local v93 = v92 == 6 and p82.divine or p82.secret
		if v92 < 5 then
			local v94 = p82.weights[v92]
			local v95 = v91 and (v92 == 4 and 100 or 0) or v94
			v93 = (100 - p82.secret - p82.divine) * v95 / 100
		end
		local v96 = v93 / #v88[v92]
		for _, v97 in ipairs(v88[v92]) do
			v89[v97] = v96
		end
	end
	return v89
end
v_u_1.CanonicalNames = {
	["shadow"] = {
		["name"] = "SUNG JINWOO",
		["shortName"] = "SUNG JINWOO",
		["series"] = "Solo Leveling"
	},
	["reader"] = {
		["name"] = "KIM DOKJA",
		["shortName"] = "KIM DOKJA",
		["series"] = "Omniscient Reader\'s Viewpoint"
	},
	["squire"] = {
		["name"] = "YOO JINHO",
		["shortName"] = "YOO JINHO",
		["series"] = "Solo Leveling"
	},
	["healer"] = {
		["name"] = "LEE JOOHEE",
		["shortName"] = "LEE JOOHEE",
		["series"] = "Solo Leveling"
	},
	["blade"] = {
		["name"] = "CHA HAE-IN",
		["shortName"] = "CHA HAE-IN",
		["series"] = "Solo Leveling"
	},
	["strategist"] = {
		["name"] = "KHUN AGUERO AGNIS",
		["shortName"] = "KHUN AGUERO",
		["series"] = "Tower of God"
	},
	["waveborn"] = {
		["name"] = "TWENTY-FIFTH BAM",
		["shortName"] = "BAM",
		["series"] = "Tower of God"
	},
	["regressor"] = {
		["name"] = "YOO JOONGHYUK",
		["shortName"] = "YOO JOONGHYUK",
		["series"] = "Omniscient Reader\'s Viewpoint"
	},
	["beast"] = {
		["name"] = "BAEK YOONHO",
		["shortName"] = "BAEK YOONHO",
		["series"] = "Solo Leveling"
	},
	["artisan"] = {
		["name"] = "GRID",
		["shortName"] = "GRID",
		["series"] = "Overgeared"
	},
	["heiress"] = {
		["name"] = "YEON YIHWA",
		["shortName"] = "YEON YIHWA",
		["series"] = "Tower of God"
	},
	["bulwark"] = {
		["name"] = "RAK WRAITHRAISER",
		["shortName"] = "RAK",
		["series"] = "Tower of God"
	},
	["bloodwing"] = {
		["name"] = "PARK HAYAN",
		["shortName"] = "PARK HAYAN",
		["series"] = "Unholy Blood"
	},
	["arbiter"] = {
		["name"] = "HAN DAEWI",
		["shortName"] = "HAN DAEWI",
		["series"] = "The God of High School"
	},
	["sage"] = {
		["name"] = "JIN MORI",
		["shortName"] = "JIN MORI",
		["series"] = "The God of High School"
	}
}
for v98, v99 in pairs(v_u_1.CanonicalNames) do
	local v100 = v_u_1.Heroes[v98]
	v100.name = v99.name
	v100.shortName = v99.shortName
	v100.series = v99.series
	v100.awakenName = v99.shortName .. " (AWK)"
end
v_u_1.Heroes.sage.awakenName = "JIN MORI / THE MONKEY KING"
v_u_1.Assets.Sigils = "rbxassetid://97121337559970"
v_u_1.Assets.IronEclipse = "rbxassetid://106944563735795"
v_u_1.AwakenMedalOre = 5000
v_u_1.AwakenMedalWins = 20
function v_u_1.MedalCredits(p101) -- name: MedalCredits
	local v102 = ((p101.stats or {}).raids or 0) - (p101.medalCreditsSpent or 0)
	return math.max(0, v102)
end
function v_u_1.MedalCostText() -- name: MedalCostText
	-- upvalues: (copy) v_u_1
	return v_u_1.AwakenMedalOre .. " ORE + " .. v_u_1.AwakenMedalWins .. " RAID CREDITS"
end
v_u_1.SecretTrial = {
	["chance"] = 0.001,
	["minWave"] = 10,
	["cooldown"] = 1800,
	["breakFraction"] = 0.1,
	["reward"] = nil,
	["treasureChance"] = 0.1,
	["decisionTime"] = 20,
	["name"] = "VORGA / THE IRON ECLIPSE",
	["title"] = "BLACK SUN TRIAL",
	["nuke"] = "SOLAR EXTINCTION",
	["loot"] = nil,
	["reward"] = v_u_1.ModeGems(1800, "infinite"),
	["loot"] = {
		{
			["id"] = "eclipse_helm",
			["weight"] = 40
		},
		{
			["id"] = "eclipse_claw",
			["weight"] = 35
		},
		{
			["id"] = "eclipse_aegis",
			["weight"] = 20
		},
		{
			["id"] = "eclipse_heart",
			["weight"] = 5
		}
	}
}
function v_u_1.SecretStats(p103) -- name: SecretStats
	-- upvalues: (copy) v_u_1
	local v104 = (p103 or 1) - v_u_1.SecretTrial.minWave
	local v105 = math.max(0, v104)
	local v106 = (v105 * 1550 + 90000 + v105 * 8 * v105) * 1.18
	local v107 = math.floor(v106)
	local v108 = (v105 * 6 + 385) * 1.12
	local v109 = math.floor(v108)
	local v110 = (v105 * 245 + 18500) * 1.15
	return v107, v109, math.floor(v110)
end
function v_u_1.SecretRoll(p111, p112, p113, p114) -- name: SecretRoll
	-- upvalues: (copy) v_u_1
	local v115
	if v_u_1.SecretTrial.minWave <= p111 and (p112 or 0) <= p113 then
		v115 = p114:NextNumber() < v_u_1.SecretTrial.chance
	else
		v115 = false
	end
	return v115
end
v_u_1.DungeonClearOre = 50
v_u_1.BossGems = {
	["element"] = v_u_1.ModeGems(1050, "element"),
	["dungeon"] = v_u_1.ModeGems(3000, "dungeon"),
	["wave"] = v_u_1.ModeGems(100, "wave")
}
v_u_1.ArenaWinGems = v_u_1.ModeGems(100, "arena")
local v116 = v_u_1.ModeGems(7300, "dungeonHard")
local v117 = v116 * 15 / 100
local v118 = math.round(v117)
local v119 = v118 / 3
local v120 = math.floor(v119)
local v_u_121 = {
	[5] = v120,
	[10] = v120,
	[15] = v118 - v120 * 2
}
v_u_1.DungeonTiers = {
	{
		["name"] = "NORMAL",
		["power"] = nil,
		["gems"] = nil,
		["ore"] = nil,
		["egg"] = 2,
		["crest"] = 20,
		["boss"] = 1,
		["power"] = require(script.Parent.EncounterBalance).DungeonPower,
		["gems"] = v_u_1.BossGems.dungeon,
		["ore"] = v_u_1.DungeonClearOre
	},
	{
		["name"] = "HARD",
		["power"] = nil,
		["gems"] = nil,
		["ore"] = 120,
		["egg"] = 4,
		["crest"] = 44,
		["boss"] = 2,
		["power"] = require(script.Parent.EncounterBalance).DungeonHardPower,
		["gems"] = v116
	}
}
local function v_u_126(p122) -- name: bossWaveBase
	-- upvalues: (copy) v_u_1
	if p122.waveBoss then
		if p122.mode == "dungeon" then
			local v123 = p122.wave / 5
			local v124 = math.floor(v123)
			return (math.clamp(v124, 1, 4) * 50 + 100) * (v_u_1.DungeonTiers[p122.diff or 1] or v_u_1.DungeonTiers[1]).boss
		else
			if p122.mode ~= "story" then
				return 100
			end
			local v125 = (p122.diff or 1) - 1
			return math.clamp(v125, 0, 4) * 25 + 100
		end
	else
		return 0
	end
end
v_u_1.WaveOre = {
	["regular"] = 2,
	["boss"] = 8
}
v_u_1.WinOre = {
	["element"] = 60,
	["arena"] = 5
}
v_u_1.InfiniteGemReductionWave = require(script.Parent.EncounterBalance).LateInfiniteWave
function v_u_1.WaveGems(p127) -- name: WaveGems
	-- upvalues: (copy) v_u_126, (copy) v_u_1, (copy) v_u_121
	local v128 = (p127.wave or 0) * 3
	local v129 = math.min(300, v128) + 25 + v_u_126(p127)
	local v130
	if p127.mode == "infinite" then
		v130 = (p127.wave or 1) >= v_u_1.InfiniteGemReductionWave
	else
		v130 = false
	end
	local v131
	if p127.mode == "dungeon" then
		v131 = p127.diff == 2
	else
		v131 = false
	end
	local v132 = v_u_1.ModeGems(v129, v130 and "lateInfinite" or (v131 and "dungeonHard" or p127.mode))
	if p127.mode == "dungeon" and (p127.diff == 2 and p127.waveBoss) then
		return v132 + (v_u_121[p127.wave] or 0)
	else
		return v132
	end
end
local v_u_133 = table.freeze({ 115, 130 })
function v_u_1.RiftGems(p134, p135) -- name: RiftGems
	-- upvalues: (copy) v_u_133, (copy) v_u_1
	local v136 = v_u_133[p134]
	local v137 = assert(v136, "invalid Rift dungeon level")
	local v138 = v_u_1.DungeonTiers[2].gems
	if p135 ~= nil then
		local v139
		if p135 % 1 == 0 and p135 >= 1 then
			v139 = p135 <= 20
		else
			v139 = false
		end
		assert(v139, "invalid Rift floor")
		v138 = v_u_1.WaveGems({
			["mode"] = "dungeon",
			["diff"] = 2,
			["wave"] = nil,
			["waveBoss"] = nil,
			["wave"] = p135,
			["waveBoss"] = p135 % 5 == 0
		})
	end
	local v140 = v138 * v137 / 100
	return math.round(v140)
end
v_u_1.SingleWaveWins = {
	["element"] = {
		["gems"] = v_u_1.WaveGems({
			["mode"] = "element",
			["wave"] = 1,
			["waveBoss"] = true
		}) + v_u_1.BossGems.element,
		["ore"] = v_u_1.WaveOre.boss + v_u_1.WinOre.element
	},
	["arena"] = {
		["gems"] = v_u_1.WaveGems({
			["mode"] = "arena",
			["wave"] = 1
		}) + v_u_1.ArenaWinGems,
		["ore"] = v_u_1.WaveOre.regular + v_u_1.WinOre.arena
	}
}
function v_u_1.BossWaveBonus(p141) -- name: BossWaveBonus
	-- upvalues: (copy) v_u_1
	if not p141.waveBoss then
		return 0
	end
	local v142 = v_u_1.WaveGems(p141)
	local v143 = (p141.wave or 0) * 3
	local v144 = math.min(300, v143) + 25
	local v145
	if p141.mode == "infinite" then
		v145 = (p141.wave or 1) >= v_u_1.InfiniteGemReductionWave
	else
		v145 = false
	end
	local v146
	if p141.mode == "dungeon" then
		v146 = p141.diff == 2
	else
		v146 = false
	end
	return v142 - v_u_1.ModeGems(v144, v145 and "lateInfinite" or (v146 and "dungeonHard" or p141.mode))
end
v_u_1.BoonRules = {
	["attack"] = 12,
	["health"] = 15,
	["heal"] = 25,
	["seconds"] = 3,
	["floors"] = 20
}
function v_u_1.DungeonBoon(p147) -- name: DungeonBoon
	for _, v148 in ipairs(p147) do
		if v148.side ~= 1 or (v148.summoned or (v148.hp <= 0 or v148.hp >= v148.maxHp * 0.6)) then
			continue
		end
		return "health"
	end
	return "attack"
end
v_u_1.StoryAutoCycle = {
	["off"] = "next",
	["next"] = "repeat",
	["repeat"] = "off"
}
function v_u_1.StoryAutoMode(p149) -- name: StoryAutoMode
	-- upvalues: (copy) v_u_1
	return not v_u_1.StoryAutoCycle[p149.storyAuto] and (p149.auto and "next" or "off") or p149.storyAuto
end
function v_u_1.AutoRoute(p150, p151, p152) -- name: AutoRoute
	-- upvalues: (copy) v_u_1
	if p150 and (p151 and (p150.done and p150.mode == p151.mode)) then
		if p150.mode == "infinite" and not p151.win then
			return {
				["mode"] = "infinite"
			}
		elseif p150.raidShared or p150.tutorialDrill then
			return
		elseif p150.mode == "story" then
			local v153 = v_u_1.StoryAutoMode(p152 or p150)
			if v153 ~= "off" then
				if p151.win and v153 == "next" then
					local v154 = p151.reward
					if v154 then
						v154 = p151.reward.nextStory
					end
					if v154 then
						return {
							["mode"] = "story",
							["stage"] = nil,
							["diff"] = nil,
							["stage"] = v154.stage,
							["diff"] = v154.diff
						}
					end
				end
				return {
					["mode"] = "story",
					["stage"] = nil,
					["diff"] = nil,
					["stage"] = p150.stage,
					["diff"] = p150.diff
				}
			end
			return
		elseif p150.auto then
			if p150.mode == "dungeon" then
				return {
					["mode"] = p150.mode,
					["diff"] = p150.diff or 1
				}
			end
			if p150.mode == "arena" then
				return {
					["mode"] = p150.mode
				}
			end
			if p150.mode == "world" and p151.worldReplay then
				return {
					["mode"] = "world"
				}
			end
		end
	else
		return
	end
end
function v_u_1.EclipseFrame(p155) -- name: EclipseFrame
	local v156 = (p155 - 1) / 4
	local v157 = math.floor(v156)
	local v158 = ({
		0,
		257,
		510,
		766
	})[(p155 - 1) % 4 + 1]
	local v159 = ({
		0,
		253,
		500,
		769
	})[v157 + 1]
	local v160 = ({
		254,
		251,
		255,
		258
	})[(p155 - 1) % 4 + 1]
	return {
		["x"] = v158,
		["y"] = v159,
		["w"] = v160,
		["h"] = ({
			243,
			243,
			265,
			255
		})[v157 + 1],
		["px"] = v160 * 0.5,
		["py"] = ({
			236,
			240,
			249,
			250
		})[v157 + 1]
	}
end
v_u_1.Heroes.sage.attackName = "YEOUI / RENEWAL KICK"
v_u_1.Heroes.sage.attackText = "A Yeoui strike opens the combination. Every third attack adds a Renewal Taekwondo kick for 60% damage."
v_u_1.Heroes.sage.special = "EXTEND, YEOUI!"
v_u_1.Heroes.sage.specialDuration = 1.9
v_u_1.Heroes.sage.art = "MoriSecret"
v_u_1.Heroes.sage.awakeArt = "MoriSecret"
v_u_1.Heroes.sage.awakeRow = 0
v_u_1.Heroes.shadow.awakeArt = "AwakeJinwoo"
v_u_1.Heroes.shadow.awakeRow = 0
v_u_1.Heroes.shadow.attackName = "DUAL DAGGER STRIKES"
v_u_1.Heroes.shadow.attackText = "Two quick cuts with short daggers against one enemy."
v_u_1.AwakenedKits = {
	["shadow"] = {
		["normalKind"] = "authority",
		["attackName"] = "RULER\'S AUTHORITY",
		["attackText"] = "An invisible force crushes one enemy. One empowered hit instead of the base dagger combo.",
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "MUTILATION / BERU",
		["specialKind"] = "shadowhunt",
		["specialDuration"] = 3.4,
		["specialText"] = "Beru joins the dagger assault. In battle, fourteen rapid hits apply Decay before the crossing finisher.",
		["hits"] = {
			{ 0.42, 1.2 }
		}
	}
}
v_u_1.AwakenedKits.sage = {
	["special"] = "THUNDER, GEUNDOOWUN!",
	["specialKind"] = "cloudstaff",
	["specialDuration"] = 2.4,
	["specialText"] = "A kick opens the combo, Yeoui crushes the front target, then Geundoowun thunder strikes every enemy and briefly stuns them."
}
local v_u_161 = {
	["tank"] = 12.5,
	["healer"] = 8.333333333333334,
	["support"] = 12.5
}
function v_u_1.EndorsiAura(p162) -- name: EndorsiAura
	local v163 = p162 and 0.08 or 0.05
	if p162 then
		return v163, 0.05
	else
		return v163, 0
	end
end
function v_u_1.HitEnergy(p164, p165) -- name: HitEnergy
	-- upvalues: (copy) v_u_161
	local v166 = p164.baseEnergy or (p164.key == "gun" and 25 or (v_u_161[p164.role] or 25))
	if p164.specialKind == "hunter30" then
		local v167 = #p164.hits
		v166 = v166 / math.max(1, v167)
	end
	return v166 * (1 + (p165 or 0))
end
function v_u_1.ActionEnergy(p168, p169) -- name: ActionEnergy
	-- upvalues: (copy) v_u_1
	return v_u_1.HitEnergy(p168, p169) * (p168.hits and #p168.hits or 1)
end
v_u_1.HunterEffects = {
	{
		["normal"] = 0.9,
		["skill"] = 0.6
	},
	{
		["normal"] = 0.92,
		["skill"] = 0.7
	},
	{
		["normal"] = 0.94,
		["skill"] = 0.8
	}
}
function v_u_1.Aura(p170) -- name: Aura
	-- upvalues: (copy) v_u_1
	local v171 = ({
		["reader"] = 0.08,
		["strategist"] = 0.1,
		["arbiter"] = 0.05
	})[p170]
	local v172 = v_u_1.HunterEffects[v_u_1.Heroes[p170].r]
	return v171 * (v172 and v172.skill or 1)
end
function v_u_1.NormalHealing(p173, p174, p175, p176) -- name: NormalHealing
	return p173 * 0.6 * (p175 or 1) * (1 + (p174 and 0.4 or 0.15) * (p176 or 1))
end
function v_u_1.NormalPreview(p177, p178, p179) -- name: NormalPreview
	-- upvalues: (copy) v_u_1
	local v180 = v_u_1.HunterEffects[p177.r]
	local v181 = v180 and (v180.normal or 1) or 1
	if p177.role == "healer" and p177.key ~= "bloodwing" then
		local v182 = v_u_1.NormalHealing(p178, p179, v181, p177.specialKind == "legacy" and v180 and (v180.skill or 1) or 1)
		return "BASE HEAL ", math.floor(v182)
	end
	if not p177.hits then
		local v183 = p178 * v181
		return "BASE DMG ", math.floor(v183)
	end
	local v184 = 0
	for _, v185 in ipairs(p177.hits) do
		local v186 = p178 * (v185[2] * v181)
		local v187 = math.floor(v186)
		v184 = v184 + math.max(1, v187)
	end
	return "BASE DMG ", v184
end
function v_u_1.Kit(p188, p189) -- name: Kit
	-- upvalues: (copy) v_u_1
	local v190 = v_u_1.Heroes[p188]
	local v191 = p189 and not v_u_1.IsDivine(p188)
	if v191 then
		v191 = v_u_1.AwakenedKits[p188]
	end
	if not (v190 and v191) then
		return v190
	end
	local v192 = {}
	for v193, v194 in pairs(v190) do
		v192[v193] = v194
	end
	for v195, v196 in pairs(v191) do
		v192[v195] = v196
	end
	return v192
end
v_u_1.Enemies = {
	{
		["name"] = "DUNGEON GOBLIN",
		["series"] = "Solo Leveling",
		["special"] = "KNIFE AMBUSH",
		["row"] = 0,
		["element"] = "dark"
	},
	{
		["name"] = "STEEL-FANGED LYCAN",
		["series"] = "Solo Leveling",
		["special"] = "FANG RUSH",
		["row"] = 1,
		["element"] = "fire"
	},
	{
		["name"] = "HIGH ORC",
		["series"] = "Solo Leveling",
		["special"] = "CLEAVING AXE",
		["row"] = 2,
		["element"] = "nature"
	},
	{
		["name"] = "ICE BEAR",
		["series"] = "Solo Leveling",
		["special"] = "FROST CLAW",
		["row"] = 3,
		["element"] = "water"
	},
	{
		["name"] = "VULCAN",
		["series"] = "Solo Leveling",
		["special"] = "DEMON CLUB",
		["row"] = 4,
		["element"] = "dark"
	},
	{
		["name"] = "WHITE STEEL EEL",
		["series"] = "Tower of God",
		["special"] = "COILING BITE",
		["row"] = 5,
		["element"] = "light"
	},
	{
		["name"] = "IGRIS",
		["series"] = "Solo Leveling",
		["special"] = "CRIMSON SWORD",
		["row"] = 6,
		["element"] = "dark"
	},
	{
		["name"] = "KARGALGAN",
		["series"] = "Solo Leveling",
		["special"] = "HYMN OF THE FIRE DRAGON",
		["row"] = 7,
		["element"] = "fire"
	}
}
v_u_1.Chapters = {
	"SHADOW GATE",
	"ASHEN HOLLOW",
	"FROZEN CITADEL",
	"LANTERN RUINS",
	"MOONLIT FOREST",
	"IRON SANCTUM",
	"ABYSSAL COAST",
	"OBSIDIAN SPIRE",
	"FALLEN THRONE",
	"SKYBOUND VAULT",
	"SILENT STATION",
	"CRIMSON BASTION",
	"ETERNAL RIFT"
}
for v197, v198 in pairs(require(script.Parent.WorldBook).chapters) do
	v_u_1.Chapters[v197] = v198.name
end
function v_u_1.MedalRateLine() -- name: MedalRateLine
	-- upvalues: (copy) v_u_1
	local v199 = {}
	for _, v200 in ipairs(v_u_1.RaidDifficulties) do
		local v201 = v200.name .. " " .. v_u_1.DropPercent(v200.medalRate)
		table.insert(v199, v201)
	end
	return table.concat(v199, " / ")
end
v_u_1.Raid = require(script.Parent.RaidRules)
v_u_1.RaidBosses = v_u_1.Raid.Bosses
v_u_1.ElementBosses = {
	["fire"] = 37,
	["water"] = 38,
	["nature"] = 39,
	["light"] = 40,
	["dark"] = 41
}
v_u_1.ElementDomains = require(script.Parent.ElementDomains)
v_u_1.Assets.ElementKey = "rbxassetid://137732369555154"
local v202 = v_u_1.GuildShop
table.insert(v202, {
	["id"] = "elementkey",
	["name"] = "1 ELEMENTAL KEY",
	["cost"] = 15,
	["field"] = "elementKeys",
	["amount"] = 1,
	["daily"] = 10
})
v_u_1.ElementRelicCost = 100
function v_u_1.ElementRelicProgress(p203, p204) -- name: ElementRelicProgress
	-- upvalues: (copy) v_u_1
	local v205 = (p203.elementTotals or {})[p204] or 0
	local v206 = (p203.elementClaims or {})[p204] or 0
	return v205 - v206 * v_u_1.ElementRelicCost, v206 + 1
end
function v_u_1.ElementRelic(p207) -- name: ElementRelic
	-- upvalues: (copy) v_u_1
	if v_u_1.ElementBosses[p207] then
		local v208 = v_u_1.DropPool(5, "element/" .. p207)
		if v208 then
			if #v208 == 1 then
				v208 = v_u_1.GearById[v208[1]]
			else
				v208 = false
			end
		end
		if v208 and (v208.r == 5 and (v208.elementRelic and v208.affinity == p207)) then
			return v208
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_1.ValidateElementEntry(p209, p210) -- name: ValidateElementEntry
	-- upvalues: (copy) v_u_1
	if v_u_1.ElementBosses[p210] then
		if (p209.elementKeys or 0) < 1 then
			return false, "NEED 1 ELEMENTAL KEY"
		else
			return v_u_1.ValidateTeam(v_u_1.BossView(p209, "element", p210), "element", p210)
		end
	else
		return false, "SELECT AN ELEMENT"
	end
end
v_u_1.Encounter = require(script.Parent.EncounterBalance)
v_u_1.Difficulties = {
	{
		["name"] = "NORMAL",
		["mult"] = 1,
		["loot"] = 1
	},
	{
		["name"] = "HARD",
		["mult"] = 2.2,
		["loot"] = 2
	},
	{
		["name"] = "NIGHTMARE",
		["mult"] = 4.4,
		["loot"] = 3
	},
	{
		["name"] = "ABYSS",
		["mult"] = 7.5,
		["loot"] = 4
	}
}
v_u_1.Elements = {
	"fire",
	"water",
	"nature",
	"light",
	"dark"
}
v_u_1.Statuses = {
	["burn"] = {
		["name"] = "BURN",
		["bad"] = true,
		["dur"] = 5,
		["v"] = 0.05
	},
	["poison"] = {
		["name"] = "POISON",
		["bad"] = true,
		["dur"] = 6,
		["v"] = 0.01
	},
	["bleed"] = {
		["name"] = "DECAY",
		["bad"] = true,
		["dur"] = 4,
		["v"] = 0.08
	},
	["freeze"] = {
		["name"] = "FREEZE",
		["bad"] = true,
		["dur"] = 1.5,
		["v"] = 1
	},
	["stun"] = {
		["name"] = "STUN",
		["bad"] = true,
		["dur"] = 1,
		["v"] = 1
	},
	["slow"] = {
		["name"] = "SLOW",
		["bad"] = true,
		["dur"] = 4,
		["v"] = 0.4
	},
	["weaken"] = {
		["name"] = "WEAKEN",
		["bad"] = true,
		["dur"] = 5,
		["v"] = 0.25
	},
	["armorbreak"] = {
		["name"] = "ARMOR BREAK",
		["bad"] = true,
		["dur"] = 5,
		["v"] = 0.2
	},
	["blind"] = {
		["name"] = "BLIND",
		["bad"] = true,
		["dur"] = 4,
		["v"] = 0.5
	},
	["seal"] = {
		["name"] = "SEAL",
		["bad"] = true,
		["dur"] = 4,
		["v"] = 1
	},
	["despair"] = {
		["name"] = "DESPAIR",
		["bad"] = true,
		["dur"] = 6,
		["v"] = 0.25
	},
	["moonless"] = {
		["name"] = "MOONLESS",
		["bad"] = true,
		["dur"] = 6,
		["v"] = 0.2
	},
	["flat"] = {
		["name"] = "FLATTENED",
		["bad"] = true,
		["dur"] = 6,
		["v"] = 0.2
	},
	["timestop"] = {
		["name"] = "TIME STOP",
		["bad"] = true,
		["dur"] = 5,
		["v"] = 0.2
	},
	["shield"] = {
		["name"] = "SHIELD",
		["dur"] = 10,
		["v"] = 0.15
	},
	["regen"] = {
		["name"] = "REGEN",
		["dur"] = 4,
		["v"] = 0.03
	},
	["haste"] = {
		["name"] = "HASTE",
		["dur"] = 5,
		["v"] = 0.3
	},
	["might"] = {
		["name"] = "MIGHT",
		["dur"] = 5,
		["v"] = 0.25
	},
	["guard"] = {
		["name"] = "GUARD",
		["dur"] = 5,
		["v"] = 0.25
	},
	["reflect"] = {
		["name"] = "REFLECT",
		["dur"] = 5,
		["v"] = 0.2
	},
	["taunt"] = {
		["name"] = "TAUNT",
		["dur"] = 4,
		["v"] = 1
	},
	["undying"] = {
		["name"] = "UNDYING",
		["dur"] = 3,
		["v"] = 1
	}
}
v_u_1.Assets.Status = "rbxassetid://131865241143269"
v_u_1.StatusOrder = {
	"burn",
	"poison",
	"bleed",
	"freeze",
	"stun",
	"slow",
	"weaken",
	"armorbreak",
	"blind",
	"seal",
	"despair",
	"moonless",
	"flat",
	"timestop",
	"shield",
	"regen",
	"haste",
	"might",
	"guard",
	"taunt",
	"undying",
	"reflect"
}
v_u_1.StatusHelp = {
	["burn"] = "Damage over time from caster ATK",
	["poison"] = "Max HP damage, capped by caster ATK",
	["bleed"] = "Damage over time from Decay",
	["freeze"] = "Cannot act",
	["stun"] = "Cannot act",
	["slow"] = "Attacks slower",
	["weaken"] = "Deals less damage",
	["armorbreak"] = "Takes more damage",
	["blind"] = "Can miss normal attacks",
	["seal"] = "Cannot gain energy or use specials",
	["despair"] = "Deals less damage and cannot gain energy",
	["moonless"] = "Takes more damage and cannot be healed",
	["flat"] = "Takes more damage and attacks slower",
	["timestop"] = "Cannot act and takes more damage",
	["shield"] = "Barrier absorbs damage before HP",
	["regen"] = "Restores HP every second",
	["haste"] = "Attacks faster",
	["might"] = "Deals more damage",
	["guard"] = "Takes less damage",
	["taunt"] = "Forces enemies to target this hunter",
	["undying"] = "HP cannot fall below 1",
	["reflect"] = "Reflects damage to the attacker"
}
v_u_1.Gear = {
	{
		["id"] = "rift_charm",
		["name"] = "GATE TAG",
		["designHunter"] = "shadow",
		["designNote"] = "A gate fracture runs through the hunter\'s chipped tag.",
		["r"] = 1,
		["icon"] = 0,
		["stats"] = nil,
		["stats"] = {
			["hp"] = { 100, 180 },
			["atk"] = { 6, 12 }
		}
	},
	{
		["id"] = "silver_wrap",
		["name"] = "RENEWAL WRAPS",
		["designHunter"] = "sage",
		["designNote"] = "A cloud knot secures the red wraps above the ankle.",
		["r"] = 1,
		["icon"] = 1,
		["stats"] = nil,
		["stats"] = {
			["hp"] = { 120, 210 },
			["spd"] = { 0.02, 0.05 }
		}
	},
	{
		["id"] = "moon_guard",
		["name"] = "VANGUARD SHIELD",
		["designHunter"] = "squire",
		["designNote"] = "Yellow plate corners brace the shield around a blue chevron.",
		["r"] = 2,
		["icon"] = 2,
		["stats"] = nil,
		["passive"] = "WAVE SHIELD",
		["pv"] = "shield",
		["stats"] = {
			["hp"] = { 160, 280 },
			["dr"] = { 0.03, 0.08 }
		}
	},
	{
		["id"] = "reader_seal",
		["name"] = "STAR BOOKMARK",
		["designHunter"] = "reader",
		["designNote"] = "A red ribbon holds the open page beneath a map of stars.",
		["r"] = 2,
		["icon"] = 3,
		["stats"] = nil,
		["passive"] = "FOCUS",
		["pv"] = "energy",
		["stats"] = {
			["atk"] = { 10, 18 },
			["en"] = { 0.05, 0.12 }
		}
	},
	{
		["id"] = "frost_band",
		["name"] = "LIGHTHOUSE CUFF",
		["designHunter"] = "strategist",
		["designNote"] = "An ice-blue lighthouse floats in the open silver band.",
		["r"] = 2,
		["icon"] = 4,
		["stats"] = nil,
		["passive"] = "CHILLING HIT",
		["pv"] = "slow",
		["stats"] = {
			["atk"] = { 12, 22 },
			["crit"] = { 0.03, 0.08 }
		}
	},
	{
		["id"] = "dawn_pendant",
		["name"] = "ANVIL PENDANT",
		["designHunter"] = "artisan",
		["designNote"] = "An ember glows under the face of a miniature anvil.",
		["r"] = 3,
		["icon"] = 5,
		["stats"] = nil,
		["passive"] = "DAWN REGEN",
		["pv"] = "regen",
		["set"] = "dawn",
		["stats"] = {
			["hp"] = { 250, 400 },
			["sp"] = { 0.08, 0.18 },
			["ls"] = { 0.01, 0.03 }
		}
	},
	{
		["id"] = "dawn_gauntlet",
		["name"] = "FURNACE FIST",
		["designHunter"] = "artisan",
		["designNote"] = "The forge vents glow between the glove\'s brass knuckles.",
		["r"] = 3,
		["icon"] = 6,
		["stats"] = nil,
		["passive"] = "SEARING EDGE",
		["pv"] = "burn",
		["set"] = "dawn",
		["stats"] = {
			["atk"] = { 20, 34 },
			["spd"] = { 0.05, 0.12 },
			["crit"] = { 0.04, 0.1 }
		}
	},
	{
		["id"] = "night_mantle",
		["name"] = "MARSHAL CLOAK",
		["designHunter"] = "shadow",
		["designNote"] = "A horned shadow-knight helm clasps the violet lining.",
		["r"] = 4,
		["icon"] = 7,
		["stats"] = nil,
		["passive"] = "LAST LIGHT",
		["pv"] = "undying",
		["ability"] = "NIGHTFALL",
		["abilityKind"] = "stun",
		["first"] = 12,
		["cd"] = 25,
		["set"] = "night",
		["stats"] = {
			["hp"] = { 400, 600 },
			["atk"] = { 24, 40 },
			["dr"] = { 0.06, 0.12 },
			["ls"] = { 0.02, 0.04 }
		}
	},
	{
		["id"] = "night_blade",
		["name"] = "TWIN FANGS",
		["designHunter"] = "shadow",
		["designNote"] = "Two curved gate-beast fangs meet along a violet edge.",
		["r"] = 4,
		["icon"] = 0,
		["stats"] = nil,
		["passive"] = "SOUL THIRST",
		["pv"] = "lifesteal",
		["ability"] = "VOID CLEAVE",
		["abilityKind"] = "damage",
		["first"] = 12,
		["cd"] = 25,
		["set"] = "night",
		["stats"] = {
			["atk"] = { 30, 48 },
			["crit"] = { 0.08, 0.15 },
			["sp"] = { 0.15, 0.25 }
		}
	},
	{
		["id"] = "azure_lens",
		["name"] = "TIDE NEEDLE",
		["designHunter"] = "waveborn",
		["designNote"] = "A needle holds a ring of shinsu in perfect suspension.",
		["r"] = 3,
		["icon"] = 3,
		["stats"] = nil,
		["passive"] = "CLEAR THOUGHT",
		["pv"] = "energy",
		["stats"] = {
			["atk"] = { 18, 30 },
			["en"] = { 0.12, 0.2 },
			["sp"] = { 0.1, 0.2 }
		}
	},
	{
		["id"] = "ivory_crest",
		["name"] = "TIGER CLASP",
		["designHunter"] = "beast",
		["designNote"] = "A white tiger\'s striped jaw closes around the fastening.",
		["r"] = 3,
		["icon"] = 4,
		["stats"] = nil,
		["passive"] = "PREDATOR",
		["pv"] = "bleed",
		["stats"] = {
			["hp"] = { 260, 430 },
			["atk"] = { 18, 30 },
			["ls"] = { 0.02, 0.04 }
		}
	},
	{
		["id"] = "sovereign_core",
		["name"] = "CLOUDSTAFF TIP",
		["designHunter"] = "sage",
		["designNote"] = "A dragon coils around a broken staff tip on a curl of cloud.",
		["r"] = 4,
		["icon"] = 7,
		["stats"] = nil,
		["passive"] = "ROYAL AURA",
		["pv"] = "might",
		["ability"] = "SOVEREIGN\'S COMMAND",
		["abilityKind"] = "shield",
		["first"] = 12,
		["cd"] = 25,
		["stats"] = {
			["hp"] = { 430, 650 },
			["atk"] = { 32, 50 },
			["sp"] = { 0.12, 0.25 }
		}
	}
}
local v211 = v_u_1.Gear
table.insert(v211, {
	["id"] = "eel_lens",
	["name"] = "ABYSSAL PEARL",
	["r"] = 5,
	["icon"] = 7,
	["eventOnly"] = true,
	["designHunter"] = "waveborn",
	["designNote"] = "A white steel eel scale encases a pocket of compressed shinsu.",
	["stats"] = nil,
	["passive"] = "ABYSSAL PRESSURE",
	["pv"] = "might",
	["stats"] = {
		["hp"] = { 540, 720 },
		["atk"] = { 40, 62 },
		["sp"] = { 0.18, 0.29 }
	}
})
v_u_1.WorldEvent = require(script.Parent.WorldEvent)
function v_u_1.SecretTreasureRate(p212) -- name: SecretTreasureRate
	-- upvalues: (copy) v_u_1
	local v213 = v_u_1.SecretTrial.treasureChance * v_u_1.DropMultiplier(p212)
	return math.min(1, v213)
end
local v_u_214 = {
	["burst"] = {
		"frost_band",
		"reader_seal",
		"night_blade",
		"sovereign_core",
		"Boost critical hits and special damage for burst attacks."
	},
	["duelist"] = {
		"frost_band",
		"rift_charm",
		"night_blade",
		"night_mantle",
		"The Night pair grants 15% ATK and 3% lifesteal for sustained attacks."
	},
	["speed"] = {
		"silver_wrap",
		"frost_band",
		"dawn_gauntlet",
		"night_blade",
		"Attack faster to trigger hit effects and land more critical hits."
	},
	["drain"] = {
		"rift_charm",
		"frost_band",
		"ivory_crest",
		"night_blade",
		"Use Decay and lifesteal to keep attacking through long fights."
	},
	["shield"] = {
		"moon_guard",
		"silver_wrap",
		"eclipse_aegis",
		"night_mantle",
		"Stack HP and defense to survive while protecting the front line."
	},
	["counter"] = {
		"moon_guard",
		"reader_seal",
		"eclipse_helm",
		"eclipse_aegis",
		"Build HP for larger barriers and energy gain for more casts."
	},
	["support"] = {
		"reader_seal",
		"moon_guard",
		"eclipse_aegis",
		"reader_seal",
		"Recharge team buffs sooner and stay alive through enemy specials."
	},
	["healing"] = {
		"reader_seal",
		"silver_wrap",
		"reader_seal",
		"dawn_gauntlet",
		"ATK raises healing. Speed and energy help the team recover sooner."
	},
	["aoe"] = {
		"reader_seal",
		"rift_charm",
		"azure_lens",
		"sovereign_core",
		"Combine energy gain and special damage for repeated area attacks."
	},
	["control"] = {
		"silver_wrap",
		"reader_seal",
		"dawn_gauntlet",
		"azure_lens",
		"Speed and energy gain shorten the wait between control effects."
	},
	["power"] = {
		"rift_charm",
		"reader_seal",
		"eclipse_heart",
		"night_blade",
		"Stack ATK and special damage with a second chance on a fatal hit."
	}
}
local v_u_215 = {
	["ud1_tide"] = "counter",
	["ud1_greed"] = "power",
	["ud1_solar"] = "burst",
	["ud1_jade"] = "support",
	["ud1_oscar"] = "healing",
	["ud1_zhuo"] = "support",
	["ud1_frost"] = "control",
	["ud1_kartein"] = "healing",
	["ud1_roxana"] = "aoe",
	["ud1_miria"] = "healing",
	["ud1_ryder"] = "shield",
	["ud1_junho"] = "burst",
	["ud1_kai"] = "healing",
	["ud1_jiyoung"] = "control",
	["ud1_ilpyo"] = "duelist",
	["ud1_gina"] = "control",
	["ud1_yerim"] = "healing",
	["ud1_jihye"] = "aoe",
	["ud1_gilyoung"] = "support",
	["ud1_jinchul"] = "counter",
	["night_dispatch"] = "speed",
	["shadow"] = "burst",
	["reader"] = "support",
	["squire"] = "shield",
	["healer"] = "healing",
	["blade"] = "speed",
	["strategist"] = "support",
	["waveborn"] = "aoe",
	["regressor"] = "burst",
	["beast"] = "drain",
	["artisan"] = "duelist",
	["heiress"] = "aoe",
	["bulwark"] = "shield",
	["bloodwing"] = "duelist",
	["arbiter"] = "control",
	["sage"] = "power",
	["chung"] = "speed",
	["cheon"] = "duelist",
	["gongja"] = "counter",
	["lloyd"] = "support",
	["hansoo"] = "duelist",
	["gun"] = "shield",
	["goo"] = "burst",
	["johan"] = "speed",
	["zack"] = "shield",
	["vasco"] = "duelist",
	["jooheon"] = "control",
	["chloe"] = "healing",
	["julian"] = "counter",
	["seolah"] = "burst",
	["jaeha"] = "support",
	["enryu"] = "aoe",
	["evan"] = "healing",
	["endorsi"] = "burst",
	["ran"] = "speed",
	["hwaryun"] = "support",
	["desir"] = "control",
	["minbyung"] = "healing",
	["romantica"] = "aoe",
	["seolhwa"] = "healing",
	["akari"] = "healing",
	["irene"] = "support",
	["sooyoung"] = "aoe",
	["sangah"] = "control",
	["thomas"] = "shield",
	["gunhee"] = "counter",
	["jongin"] = "aoe",
	["dongsoo"] = "duelist",
	["yuri"] = "speed",
	["urek"] = "burst",
	["white"] = "drain",
	["karaka"] = "counter"
}
local v_u_216 = {
	["burst"] = "Build critical chance and energy to cast burst attacks sooner.",
	["duelist"] = "Use extra HP and critical hits to trade blows up close.",
	["drain"] = "HP helps you survive while critical hits increase damage.",
	["aoe"] = "Combine attack and energy to cast area skills sooner.",
	["power"] = "Stack attack and energy to strengthen your opening casts."
}
function v_u_1.HunterGearGuide(p217, p218) -- name: HunterGearGuide
	-- upvalues: (copy) v_u_214, (copy) v_u_215, (copy) v_u_1, (copy) v_u_216
	local v219 = v_u_214[v_u_215[p217]]
	if v219 then
		local v220 = p218 and 3 or 1
		return { v_u_1.GearById[v219[v220]], v_u_1.GearById[v219[v220 + 1]] }, not p218 and v_u_216[v_u_215[p217]] or v219[5]
	end
end
function v_u_1.GuideOwned(p221, p222, p223) -- name: GuideOwned
	local v224 = p221.heroes[p222]
	for _, v225 in ipairs(v224 and v224.gear or {}) do
		if not p221.gear[v225] or p221.gear[v225].def ~= p223 then
			continue
		end
		return "EQUIPPED"
	end
	for _, v226 in pairs(p221.gear or {}) do
		if v226.def ~= p223 then
			continue
		end
		return "OWNED"
	end
	for _, v227 in pairs(p221.gearStorage or {}) do
		if v227.def ~= p223 then
			continue
		end
		return "IN STORAGE"
	end
	return "NOT OWNED"
end
function v_u_1.CraftPrice(p228) -- name: CraftPrice
	-- upvalues: (copy) v_u_1
	if p228 and v_u_1.RaidGearBoss[p228.id] then
		return nil
	elseif p228 and p228.source then
		return p228.craft
	elseif p228 and not (p228.storyChapter or (p228.secretOnly or p228.eventOnly)) then
		return ({ 15, 50, 150 })[p228.r]
	else
		return nil
	end
end
function v_u_1.GearSource(p229) -- name: GearSource
	-- upvalues: (copy) v_u_1
	if p229.source and not p229.eventOnly then
		return p229.source
	end
	if p229.secretOnly then
		return "INFINITE / IRON ECLIPSE ONLY"
	end
	if p229.storyChapter then
		local v230 = p229.storyDiff and " / " .. v_u_1.Difficulties[p229.storyDiff].name or (p229.r == 4 and " / NORMAL BOSS OR HARD+" or (p229.r == 3 and " / NORMAL ELITE OR HARD+" or (p229.r == 1 and " / NORMAL OR HARD" or "")))
		return "STORY / " .. v_u_1.Chapters[p229.storyChapter] .. v230
	end
	if p229.vorakh then
		return "VORAKH CACHE / " .. v_u_1.DropPercent(v_u_1.WorldEvent.BagOdds(p229.id))
	end
	if p229.eventOnly then
		return "WORLD BOSS BAG ONLY / " .. v_u_1.DropPercent(v_u_1.WorldEvent.BagOdds(p229.id))
	end
	local v231 = v_u_1.RaidGearBoss[p229.id]
	return not v231 and "BATTLE DROPS / BLACKSMITH" or "RAID / " .. v_u_1.RaidBosses[v231].name
end
local v_u_232 = {
	40,
	100,
	160,
	240,
	320,
	420
}
local v_u_233 = {
	4,
	15,
	50,
	150,
	450,
	750
}
function v_u_1.GearFamily(p234) -- name: GearFamily
	-- upvalues: (copy) v_u_1
	local v235 = v_u_1.GearById[p234]
	if v235 then
		p234 = v235.family or p234
	end
	return p234
end
local function v_u_241(p236) -- name: takeLoadout
	local v237 = {}
	for v238, v239 in pairs(p236.heroes) do
		local v240 = v239.gear
		if not v240 or (v240[1] or "") == "" and (v240[2] or "") == "" then
			continue
		end
		v237[v238] = { v240[1] or "", v240[2] or "" }
	end
	return v237
end
function v_u_1.NormalizeLoadouts(p242) -- name: NormalizeLoadouts
	-- upvalues: (copy) v_u_1, (copy) v_u_241
	local v243 = p242.presetGear
	local v244
	if type(v243) == "table" then
		v244 = p242.presetGear
	else
		v244 = false
	end
	if not table.find(v_u_1.PresetOrder, p242.teamSlot) then
		p242.teamSlot = 1
	end
	local v245 = v_u_241(p242)
	p242.presetGear = {}
	for _, v246 in ipairs(v_u_1.PresetOrder) do
		local v247 = {}
		local v248 = {}
		local v249
		if v244 then
			v249 = v244[tostring(v246)]
		else
			v249 = v244
		end
		if v246 == p242.teamSlot then
			v249 = v245
		elseif not v244 and v246 ~= 6 then
			v249 = {}
			for _, v250 in ipairs(p242.teams[v246] or {}) do
				v249[v250] = v245[v250]
			end
		end
		if type(v249) == "table" then
			for v251, v252 in pairs(v249) do
				if type(v252) ~= "table" or not p242.heroes[v251] then
					continue
				end
				local v253 = { "", "" }
				for v254 = 1, 2 do
					local v255 = v252[v254]
					local v256
					if type(v255) == "string" then
						v256 = p242.gear[v255]
					else
						v256 = false
					end
					local v257 = p242.gear[v253[1]]
					if not v256 or (v247[v255] or v257 and v_u_1.GearFamily(v257.def) == v_u_1.GearFamily(v256.def)) then
						continue
					end
					v253[v254] = v255
					v247[v255] = true
				end
				if v253[1] == "" and v253[2] == "" then
					break
				end
				v248[v251] = v253
			end
		end
		if v246 == p242.teamSlot then
			for v258, v259 in pairs(p242.heroes) do
				v259.gear = v248[v258] or { "", "" }
			end
		else
			if not next(v248) then
				continue
			end
			p242.presetGear[tostring(v246)] = v248
		end
	end
end
function v_u_1.SwapPreset(p260, p261) -- name: SwapPreset
	-- upvalues: (copy) v_u_241
	if p261 ~= p260.teamSlot then
		local v262 = p260.presetGear or {}
		p260.presetGear = v262
		local v263 = v_u_241(p260)
		local v264 = p260.teamSlot
		v262[tostring(v264)] = next(v263) and v263 and v263 or nil
		local v265 = v262[tostring(p261)] or {}
		v262[tostring(p261)] = nil
		for v266, v267 in pairs(p260.heroes) do
			v267.gear = v265[v266] and (table.clone(v265[v266]) or { "", "" }) or { "", "" }
		end
		p260.teamSlot = p261
	end
end
function v_u_1.PresetView(p268, p269) -- name: PresetView
	-- upvalues: (copy) v_u_1
	if not p269 or (p269 == p268.teamSlot or not v_u_1.CanPreset(p268, p269)) then
		return p268
	end
	local v270 = table.clone(p268)
	v270.heroes = {}
	v270.presetGear = table.clone(p268.presetGear or {})
	for v271, v272 in pairs(p268.heroes) do
		v270.heroes[v271] = table.clone(v272)
	end
	v_u_1.SwapPreset(v270, p269)
	return v270
end
function v_u_1.SavedWearer(p273, p274) -- name: SavedWearer
	-- upvalues: (copy) v_u_1
	if p274 and (p274 ~= "" and p273.presetGear) then
		for _, v275 in ipairs(v_u_1.PresetOrder) do
			local v276 = p273.presetGear[tostring(v275)]
			if not v276 then
				continue
			end
			for v277, v278 in pairs(v276) do
				local v279 = table.find(v278, p274)
				if not v279 then
					continue
				end
				return v275, v277, v279
			end
		end
	end
end
function v_u_1.GearConflict(p280, p281, p282, p283) -- name: GearConflict
	-- upvalues: (copy) v_u_1
	local v284 = p280.heroes[p281]
	local v285 = p280.gear[p283]
	if not v285 or (not v284 or p282 ~= 1 and p282 ~= 2) then
		return false
	end
	local v286 = v284.gear[3 - p282]
	local v287 = p280.gear[v286]
	local v288
	if v286 == p283 or v287 == nil then
		v288 = false
	else
		v288 = v_u_1.GearFamily(v287.def) == v_u_1.GearFamily(v285.def)
	end
	return v288
end
function v_u_1.CombatGear(p289, p290) -- name: CombatGear
	local v291
	if p289 then
		v291 = p289.gear
	else
		v291 = p289
	end
	if v291 and (p290 == 1 or p290 == 2) then
		local v292 = p289.loadout
		if v292 then
			v292 = p289.loadout.gear
		end
		if v292 and (v292[1] == "" and (v292[2] and v292[2] ~= "")) then
			if p290 == 2 then
				return v291[1]
			else
				return nil
			end
		else
			return v291[p290]
		end
	else
		return nil
	end
end
function v_u_1.GearCap(p293) -- name: GearCap
	local v294 = p293.level or 0
	local v295 = p293.cap
	local v296 = tonumber(v295) or 5
	local v297 = math.floor(v296)
	local v298 = math.max(v294, v297)
	return math.clamp(v298, 5, 10)
end
function v_u_1.BreakCandidate(p299, p300, p301) -- name: BreakCandidate
	-- upvalues: (copy) v_u_1
	local v302 = p299.gear[p300]
	local v303 = p299.gear[p301]
	if not v302 or (not v303 or (p301 == p300 or (v302.def ~= v303.def or (v303.locked or v_u_1.SavedWearer(p299, p301))))) then
		return false
	end
	if v302.riftOrigin == "play" and v303.riftOrigin ~= "play" then
		return false
	end
	if p299.reforgePending and (p300 == p299.reforgePending.uid or p301 == p299.reforgePending.uid) then
		return false
	end
	for _, v304 in pairs(p299.heroes) do
		if not table.find(v304.gear, p301) then
			continue
		end
		return false
	end
	return v_u_1.GearCap(v302) < 10
end
function v_u_1.GearUpgradeCost(p305) -- name: GearUpgradeCost
	-- upvalues: (copy) v_u_1, (copy) v_u_232
	return p305.level >= v_u_1.GearCap(p305) and 0 or v_u_232[v_u_1.GearById[p305.def].r] * (p305.level + 1)
end
function v_u_1.ReforgeCost(p306) -- name: ReforgeCost
	-- upvalues: (copy) v_u_233
	return v_u_233[p306.r]
end
v_u_1.ReforgeGrades = {
	"D",
	"C",
	"B",
	"A",
	"S",
	"X"
}
function v_u_1.ReforgeRank(p307) -- name: ReforgeRank
	-- upvalues: (copy) v_u_1
	return table.find(v_u_1.ReforgeGrades, v_u_1.Grade(p307))
end
v_u_1.ItemTier = {
	["egg"] = 1,
	["beast"] = 4,
	["beastEgg"] = 4,
	["elementkey"] = 3,
	["elementKeys"] = 3,
	["key"] = 3,
	["bag"] = 3,
	["worldbag"] = 4,
	["guildbag"] = 3,
	["capsule"] = 3,
	["crest"] = 2,
	["mythic"] = 4,
	["mythicTokens"] = 4,
	["scroll_s"] = 0,
	["scroll_m"] = 1,
	["scroll_l"] = 2,
	["ore"] = 0,
	["fragment"] = 0,
	["ingredients"] = 0
}
v_u_1.GearRarity = {}
for v308, v309 in ipairs({
	"COMMON",
	"EPIC",
	"LEGENDARY",
	"MYTHIC",
	"SECRET"
}) do
	v_u_1.GearRarity[v308] = {
		["name"] = v309,
		["color"] = v308 == 1 and "#9999ad" or v_u_1.Rarity[v308].color
	}
end
v_u_1.GearRarity[6] = {
	["name"] = "DIVINE",
	["color"] = "#ffd4e7"
}
v_u_1.GearDropConfigKey = "gearDropV2"
v_u_1.CrestDropChance = 0.0325
v_u_1.OfflineRewardFactor = 0.6
v_u_1.InfiniteAccountSoftCapWave = 40
v_u_1.InfiniteExtraAccountXP = 0.35
function v_u_1.InfiniteAccountXP(p310, p311) -- name: InfiniteAccountXP
	-- upvalues: (copy) v_u_1
	local v312 = 20 + 2 * v_u_1.InfiniteAccountSoftCapWave
	if v312 < p311 then
		local v313 = (p311 - v312) * v_u_1.InfiniteExtraAccountXP
		p311 = v312 + math.floor(v313) or p311
	end
	local v314 = p311 * (p310 <= 20 and 100 or (p310 <= 40 and 85 or (p310 <= 80 and 75 or 70))) / 100
	return math.round(v314)
end
function v_u_1.RaidScroll(p315) -- name: RaidScroll
	local v316 = p315 == 1
	return {
		["kind"] = v316 and "s" or "m",
		["label"] = v316 and "SMALL" or "MEDIUM",
		["count"] = p315
	}
end
function v_u_1.RaidScrollText(p317) -- name: RaidScrollText
	-- upvalues: (copy) v_u_1
	local v318 = v_u_1.RaidScroll(p317)
	return v318.label .. " XP x" .. v318.count
end
v_u_1.CrestDropModes = {
	["infinite"] = true,
	["story"] = true,
	["dungeon"] = true,
	["rush"] = true,
	["element"] = true,
	["raid"] = true
}
v_u_1.PetEggDropChance = 0.002
v_u_1.GearDropDefaults = {
	["normal"] = 0.02,
	["boss"] = 0.08,
	["raidBoss"] = 0.25,
	["elementKey"] = 0.001,
	["standard"] = nil,
	["raid"] = nil,
	["standard"] = {
		0.88,
		0.108,
		0.0118,
		0.0002
	},
	["raid"] = v_u_1.Raid.Odds(1)
}
v_u_1.GearDropDefaults.infiniteOre = {
	["normal"] = 1,
	["bossMin"] = 3,
	["bossMax"] = 5,
	["lateMin"] = 5,
	["lateMax"] = 10,
	["lateWave"] = 100
}
v_u_1.GearById = {}
for _, v319 in ipairs(v_u_1.Gear) do
	v_u_1.GearById[v319.id] = v319
end
v_u_1.GearDropPools = {
	{},
	{},
	{},
	{}
}
v_u_1.RaidGearBoss = {}
local v_u_320 = {}
local v_u_321 = {}
function v_u_1.DropPool(p322, p323, p324) -- name: DropPool
	-- upvalues: (copy) v_u_321, (copy) v_u_320, (copy) v_u_1
	if p322 == 5 and (p323 and v_u_321[p323]) then
		return v_u_321[p323][p324]
	end
	if not p323 then
		return v_u_1.GearDropPools[p322]
	end
	local v325 = v_u_320[p323]
	if v325 then
		v325 = v325[p322]
	end
	return v325
end
function v_u_1.GearDropOdds(p326, p327, p328) -- name: GearDropOdds
	-- upvalues: (copy) v_u_1
	local v329 = p327 or v_u_1.GearDropDefaults
	local v330 = p328 or 1
	if p326.mode ~= "element" or not p326.waveBoss then
		if p326.mode ~= "raid" or not p326.waveBoss then
			local v331 = (p326.waveBoss and v329.boss or v329.normal) * v330
			return math.min(1, v331), v329.standard
		end
		local v332 = table.clone(v_u_1.Raid.Odds(p326.diff, v329.raid))
		local v333 = v332[2] * 0.4
		v332[1] = v332[1] + v333
		v332[2] = v332[2] - v333
		local v334 = v_u_1.Raid.SecretWeight[p326.diff]
		if v334 then
			local v335 = 1
			local v336 = v332[2] > v332[v335] and 2 or v335
			local v337 = v332[3] > v332[v336] and 3 or v336
			local v338 = v332[4] > v332[v337] and 4 or v337
			v332[v338] = v332[v338] - v334
			v332[5] = v334
			v332.raidDifficulty = p326.diff
		end
		local v339 = v329.raidBoss * v330
		return math.min(1, v339), v332
	end
	local v340 = table.clone(v329.standard)
	local v341 = 1
	local v342 = v340[2] > v340[v341] and 2 or v341
	local v343 = v340[3] > v340[v342] and 3 or v342
	local v344 = v340[4] > v340[v343] and 4 or v343
	local v345 = 0.01 - v340[4]
	local v346 = math.max(0, v345)
	v340[4] = v340[4] + v346
	v340[v344] = v340[v344] - (v346 + 0.005)
	v340[5] = 0.005
	local v347 = v329.boss * v330
	return math.min(1, v347), v340
end
function v_u_1.GearItemChance(p348, p349, p350, p351) -- name: GearItemChance
	-- upvalues: (copy) v_u_1
	if p348.guildTier or (p348.eventOnly or p348.storyChapter) then
		return 0
	end
	local v352 = v_u_1.DropPool(p348.r, p351, p350.raidDifficulty)
	local v353
	if v352 then
		v353 = table.find(v352, p348.id)
	else
		v353 = v352
	end
	if not v353 then
		return 0
	end
	local v354 = (not p351 and p348.r == 1 and true or false) and v_u_1.StoryAtlas.StarterShare(v352, v353) or 1 / #v352
	return p349 * (p350[p348.r] or 0) * v354
end
function v_u_1.DropPercent(p355) -- name: DropPercent
	if p355 <= 0 then
		return "0%"
	end
	local v356 = p355 * 100
	if v356 < 1e-7 then
		return string.format("%.3g%%", v356)
	end
	local v357 = v356 >= 0.01 and "%.4f" or "%.7f"
	return string.format(v357, v356):gsub("0+$", ""):gsub("%.$", "") .. "%"
end
v_u_1.GearBagLimit = 100
v_u_1.GearStorageLimit = 100
function v_u_1.GuildCapacity(p358) -- name: GuildCapacity
	local v359 = p358.members or {}
	local v360 = p358.owner
	local v361 = v359[tostring(v360)]
	local v362 = type(v361) == "table" and v361.guild30 == true and 30 or 0
	local v363 = p358.level
	local v364 = tonumber(v363) or 1
	return math.clamp(v364, 1, 10) + 50 + v362
end
local v_u_365 = require(script.Parent.DropPass)
v_u_1.DropMultiplier = v_u_365.Multiplier
function v_u_1.HasPass(p366, p367) -- name: HasPass
	-- upvalues: (copy) v_u_365
	if p367 == "drops3" then
		return v_u_365.Tier(p366) == 3
	else
		return (p366.giftPasses or {})[p367] == true and true or (p366.entitlements or {})[p367] == true
	end
end
v_u_1.SkinContactArt = "rbxassetid://120418087825430"
local v368 = require(script.Parent.OniAssets)
v_u_1.HunterLooks = {
	["enryu"] = {
		["id"] = "oni",
		["pass"] = "oni",
		["title"] = "ONI OF MIDNIGHT",
		["idle"] = nil,
		["portrait"] = nil,
		["poses"] = nil,
		["effects"] = nil,
		["rim"] = nil,
		["rimX"] = 0,
		["rimY"] = 0,
		["color"] = "ff4f57",
		["idle"] = v368.Body,
		["portrait"] = v368.Portrait,
		["poses"] = v368.Poses,
		["effects"] = v368.Aura[1],
		["rim"] = v368.Border
	},
	["shadow"] = {
		["title"] = "BLOOD ECLIPSE",
		["effects"] = "rbxassetid://103581587724708",
		["idle"] = "rbxassetid://135987264109647",
		["poses"] = "rbxassetid://129764470551161",
		["color"] = "ff3457",
		["crop"] = nil,
		["halo"] = 0,
		["crop"] = { 276, 43, 574 }
	},
	["regressor"] = {
		["title"] = "CHRONO REGENT",
		["effects"] = "rbxassetid://109643839531638",
		["idle"] = "rbxassetid://119281318861967",
		["poses"] = "rbxassetid://101141619908792",
		["grip"] = "rbxassetid://84779693659565",
		["color"] = "41f2c0",
		["crop"] = nil,
		["halo"] = 512,
		["crop"] = { 352, 0, 599 }
	},
	["gun"] = {
		["pass"] = "crownDuo",
		["title"] = "BLACK RAIN",
		["idle"] = "rbxassetid://115582802269107",
		["poses"] = "rbxassetid://114039064701798",
		["effects"] = "rbxassetid://81467007515153",
		["rim"] = "rbxassetid://115582802269107",
		["rimX"] = 760,
		["rimY"] = 2,
		["color"] = "ff545f",
		["crop"] = nil,
		["full"] = nil,
		["crop"] = { 760, 268, 256 },
		["full"] = { 2, 2, 748 }
	},
	["sage"] = {
		["pass"] = "crownDuo",
		["title"] = "JADE CROWN",
		["idle"] = "rbxassetid://71488379444899",
		["poses"] = "rbxassetid://104614681698548",
		["effects"] = "rbxassetid://95777569421343",
		["aura2"] = "rbxassetid://124589580892570",
		["rim"] = "rbxassetid://121691095385625",
		["rimX"] = 0,
		["rimY"] = 0,
		["color"] = "46ffda",
		["crop"] = nil,
		["crop"] = { 211, 34, 348 }
	}
}
local v369 = require(script.Parent.SatanAtlas)
v_u_1.HunterLooks.kangwoo = {
	["id"] = "satan",
	["pass"] = "satan",
	["title"] = "SATAN",
	["idle"] = nil,
	["portrait"] = nil,
	["poses"] = nil,
	["effects"] = nil,
	["halo"] = 0,
	["color"] = "FF3851",
	["full"] = nil,
	["crop"] = nil,
	["profileRim"] = "rbxassetid://136162106338462",
	["idle"] = v369.Art,
	["portrait"] = v369.Art,
	["poses"] = v369.Pages[8],
	["effects"] = v369.Pages[1],
	["full"] = { 0, 0, 512 },
	["crop"] = { 512, 0, 512 }
}
function v_u_1.CanUseLook(p370, p371) -- name: CanUseLook
	-- upvalues: (copy) v_u_1
	if not p370 then
		return false
	end
	local v372 = v_u_1.HunterLooks[p371]
	local v373
	if v372 == nil then
		v373 = false
	else
		v373 = v_u_1.HasPass(p370, v372.pass or "duoSkin")
	end
	return v373
end
function v_u_1.HunterLook(p374, p375) -- name: HunterLook
	-- upvalues: (copy) v_u_1
	if p374 and (v_u_1.HunterLooks[p375] and (p374.heroes[p375] and (p374.hunterLooks and (p374.hunterLooks[p375] == true and v_u_1.CanUseLook(p374, p375))))) then
		return p375
	end
end
function v_u_1.CanProfileFrame(p376, p377) -- name: CanProfileFrame
	-- upvalues: (copy) v_u_1
	if p377 == "train" then
		local v378 = p376.winter26
		if v378 then
			v378 = p376.winter26.frame == true
		end
		return v378
	elseif p377 == "crypt" or p377 == "orbits" then
		local v379
		if p376.rift == nil then
			v379 = false
		else
			v379 = p376.rift.titles[p377] == true
		end
		return v379
	elseif p377 == "auto" or (p377 == "plain" or p377 == "azure") then
		return true
	elseif p377 == "vip" then
		return v_u_1.HasPass(p376, "vip")
	else
		return v_u_1.CanUseLook(p376, p377)
	end
end
function v_u_1.ProfileFrame(p380) -- name: ProfileFrame
	-- upvalues: (copy) v_u_1
	local v381 = p380.profileFrame
	return not (v381 and v_u_1.CanProfileFrame(p380, v381)) and "auto" or v381
end
function v_u_1.CanProfilePicture(p382, p383, p384) -- name: CanProfilePicture
	-- upvalues: (copy) v_u_1
	if type(p383) == "string" and type(p384) == "boolean" then
		if p383 == "auto" then
			return not p384
		elseif v_u_1.Heroes[p383] and (p382.heroes[p383] and v_u_1.IsHeroEnabled(p383)) then
			return not p384 or v_u_1.CanUseLook(p382, p383)
		else
			return false
		end
	else
		return false
	end
end
function v_u_1.ProfilePicture(p385) -- name: ProfilePicture
	-- upvalues: (copy) v_u_1
	local v386 = p385.profileHunter
	local v387 = p385.profileSkin == true
	if v386 and (v386 ~= "auto" and v_u_1.CanProfilePicture(p385, v386, v387)) then
		return {
			["key"] = v386,
			["awake"] = p385.heroes[v386].awake == true,
			["look"] = v387 and v386 and v386 or nil,
			["grade"] = p385.heroes[v386].grade
		}
	end
	local v388 = (p385.teams[p385.teamSlot] or {})[1]
	local v389 = {
		["key"] = v388
	}
	local v390 = v388 and p385.heroes[v388]
	if v390 then
		v390 = p385.heroes[v388].awake == true
	end
	v389.awake = v390
	local v391
	if v388 then
		v391 = v_u_1.HunterLook(p385, v388)
	else
		v391 = v388
	end
	v389.look = v391
	local v392 = v388 and p385.heroes[v388]
	if v392 then
		v392 = p385.heroes[v388].grade
	end
	v389.grade = v392
	return v389
end
function v_u_1.RefreshLooks(p393, p394) -- name: RefreshLooks
	-- upvalues: (copy) v_u_1
	if p394 and p394.mode ~= "duel" then
		for _, v395 in ipairs(p394.units) do
			if v395.side ~= 1 or (v395.summoned or v395.ownerId and v395.ownerId ~= p393.userId) then
				continue
			end
			v395.look = v_u_1.HunterLook(p393, v395.key)
		end
		for _, v396 in pairs(p394.awakeForms or {}) do
			if v396.side ~= 1 or (v396.summoned or v396.ownerId and v396.ownerId ~= p393.userId) then
				continue
			end
			v396.look = v_u_1.HunterLook(p393, v396.key)
		end
	end
end
function v_u_1.SkipSummons(p397) -- name: SkipSummons
	-- upvalues: (copy) v_u_1
	local v398 = v_u_1.HasPass(p397, "autoskip")
	if v398 then
		v398 = p397.skipSummonOptOut ~= true
	end
	return v398
end
v_u_1.PresetOrder = {
	1,
	2,
	3,
	4,
	6,
	5
}
function v_u_1.PresetLabel(p399) -- name: PresetLabel
	return p399 == 5 and "PVP" or (p399 == 6 and "5" or tostring(p399))
end
function v_u_1.CanPreset(p400, p401) -- name: CanPreset
	-- upvalues: (copy) v_u_1
	local v402
	if type(p401) == "number" and (p401 % 1 == 0 and p401 >= 1) then
		if p401 <= 5 then
			v402 = true
		elseif p401 == 6 then
			v402 = v_u_1.HasPass(p400, "team5")
		else
			v402 = false
		end
	else
		v402 = false
	end
	return v402
end
function v_u_1.MaxSpeed(p403) -- name: MaxSpeed
	-- upvalues: (copy) v_u_1
	return v_u_1.HasPass(p403, "speed3") and 3 or 2
end
function v_u_1.NextSpeed(p404, p405) -- name: NextSpeed
	-- upvalues: (copy) v_u_1
	return (p405 or (p404.settings.speed or 1)) % v_u_1.MaxSpeed(p404) + 1
end
local v_u_406 = game:GetService("RunService"):IsStudio()
function v_u_1.GearCapacity(p407) -- name: GearCapacity
	-- upvalues: (copy) v_u_1, (copy) v_u_406
	local v408 = v_u_1.GearBagLimit + (v_u_1.HasPass(p407, "bag") and 250 or 0)
	if v_u_406 and p407.studioGearSlots556 == 415 then
		return math.max(v408, 415)
	else
		return v408
	end
end
function v_u_1.PetCapacity(p409) -- name: PetCapacity
	-- upvalues: (copy) v_u_1
	return 100 + (v_u_1.HasPass(p409, "petbag") and 100 or 0)
end
function v_u_1.GearCounts(p410) -- name: GearCounts
	local v411 = 0
	local v412 = 0
	for _ in pairs(p410.gear or {}) do
		v411 = v411 + 1
	end
	for _ in pairs(p410.gearStorage or {}) do
		v412 = v412 + 1
	end
	return v411, v412
end
function v_u_1.CanFarmGear(p413) -- name: CanFarmGear
	-- upvalues: (copy) v_u_1
	local v414, v415 = v_u_1.GearCounts(p413)
	return v414 < v_u_1.GearCapacity(p413) and true or v415 <= v_u_1.GearStorageLimit
end
function v_u_1.HasGearRoom(p416) -- name: HasGearRoom
	-- upvalues: (copy) v_u_1
	local v417, v418 = v_u_1.GearCounts(p416)
	return v417 < v_u_1.GearCapacity(p416) and true or v418 < v_u_1.GearStorageLimit
end
for v419, v420 in ipairs({
	{
		["id"] = "eclipse_helm",
		["name"] = "CINDERHORN HELM",
		["r"] = 3,
		["stats"] = nil,
		["passive"] = "ASHEN WARD",
		["pv"] = "shield",
		["stats"] = {
			["hp"] = { 270, 415 },
			["dr"] = { 0.05, 0.095 },
			["en"] = { 0.04, 0.08 }
		}
	},
	{
		["id"] = "eclipse_claw",
		["name"] = "MAGMA TALON",
		["r"] = 3,
		["stats"] = nil,
		["passive"] = "BRAND OF FIRE",
		["pv"] = "burn",
		["stats"] = {
			["atk"] = { 24, 36 },
			["crit"] = { 0.04, 0.1 },
			["spd"] = { 0.04, 0.1 }
		}
	},
	{
		["id"] = "eclipse_heart",
		["name"] = "HEART OF THE BLACK SUN",
		["r"] = 5,
		["stats"] = nil,
		["passive"] = "LAST EMBER",
		["pv"] = "undying",
		["ability"] = "SOLAR EXTINCTION",
		["abilityKind"] = "damage",
		["first"] = 12,
		["cd"] = 30,
		["stats"] = {
			["hp"] = { 520, 710 },
			["atk"] = { 41, 64 },
			["sp"] = { 0.17, 0.29 }
		}
	},
	{
		["id"] = "eclipse_aegis",
		["name"] = "BASTION OF DUSK",
		["r"] = 4,
		["stats"] = nil,
		["passive"] = "MOLTEN CORE",
		["pv"] = "regen",
		["ability"] = "ECLIPSE WARD",
		["abilityKind"] = "shield",
		["first"] = 12,
		["cd"] = 25,
		["stats"] = {
			["hp"] = { 410, 620 },
			["dr"] = { 0.06, 0.11 },
			["en"] = { 0.07, 0.12 }
		}
	}
}) do
	v420.secretOnly = true
	v420.icon = 200 + v419
	v_u_1.GearById[v420.id] = v420
end
v_u_1.GearEffects = {
	[2] = {
		["chance"] = 7,
		["burn"] = 2,
		["bleed"] = 3,
		["slow"] = 12,
		["energy"] = 2,
		["shield"] = 4,
		["regen"] = 1,
		["might"] = 5,
		["mightTime"] = 6,
		["lifesteal"] = 1
	},
	[3] = {
		["chance"] = 12,
		["burn"] = 3,
		["bleed"] = 5,
		["slow"] = 22,
		["energy"] = 3,
		["shield"] = 7,
		["regen"] = 1.75,
		["might"] = 9,
		["mightTime"] = 6,
		["lifesteal"] = 1.75
	},
	[4] = {
		["chance"] = 20,
		["burn"] = 5,
		["bleed"] = 8,
		["slow"] = 40,
		["energy"] = 5,
		["shield"] = 12,
		["regen"] = 3,
		["might"] = 15,
		["mightTime"] = 6,
		["lifesteal"] = 3,
		["revive"] = 30,
		["immune"] = 3,
		["blast"] = 250,
		["barrier"] = 20
	},
	[5] = {
		["chance"] = 30,
		["burn"] = 8,
		["bleed"] = 11,
		["slow"] = 42,
		["energy"] = 7,
		["shield"] = 17,
		["regen"] = 4,
		["lifesteal"] = 6,
		["might"] = 25,
		["mightTime"] = 8,
		["revive"] = 45,
		["immune"] = 4,
		["blast"] = 350,
		["barrier"] = 30
	}
}
v_u_1.GearEffects[6] = {
	["chance"] = 35,
	["burn"] = 10,
	["bleed"] = 14,
	["slow"] = 45,
	["energy"] = 9,
	["shield"] = 22,
	["regen"] = 5,
	["lifesteal"] = 7,
	["might"] = 30,
	["mightTime"] = 8,
	["revive"] = 55,
	["immune"] = 4,
	["blast"] = 480,
	["barrier"] = 36
}
local v421 = require(script.Parent.GearTraits)
function v_u_1.GearPassiveText(p422, p423) -- name: GearPassiveText
	-- upvalues: (copy) v_u_1
	local v424 = v_u_1.BaseGearPassiveText(p422, p423)
	if p422.trait then
		local v425 = p423 and p422.trait.th or p422.trait.en
		if p422.r >= 4 and p422.trait.signature then
			if v424 then
				v425 = v425 .. "  \226\128\162  " .. v424 or v425
			end
			return v425
		else
			if v424 then
				v425 = v424 .. "  \226\128\162  " .. v425 or v425
			end
			return v425
		end
	else
		return v424
	end
end
function v_u_1.BaseGearPassiveText(p426, p427) -- name: BaseGearPassiveText
	-- upvalues: (copy) v_u_1
	if p426.ud1Gear or p426.winter then
		return p426.passiveText[p427 and 2 or 1]
	else
		local v428 = p426.pv
		if v428 and v428 ~= "journey" then
			local v429 = v_u_1.GearEffects[p426.r]
			if v428 == "shield" then
				return p427 and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\167\224\184\159\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\185\130\224\184\165\224\185\136 " .. v429.shield .. "% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 10 \224\184\167\224\184\180" or "Wave start: gain a " .. v429.shield .. "% max HP shield for 10s."
			elseif v428 == "regen" then
				return p427 and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\167\224\184\159\224\184\159\224\184\183\224\185\137\224\184\153 " .. v429.regen .. "% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148\224\184\149\224\185\136\224\184\173\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181 \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" or "Wave start: restore " .. v429.regen .. "% max HP per second for 4s."
			elseif v428 == "might" then
				return p427 and "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\167\224\184\159\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 " .. v429.might .. "% \224\184\153\224\184\178\224\184\153 " .. v429.mightTime .. " \224\184\167\224\184\180" or "Wave start: gain " .. v429.might .. "% ATK for " .. v429.mightTime .. "s."
			elseif v428 == "lifesteal" then
				return p427 and "\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 " .. v429.lifesteal .. "% \224\184\136\224\184\178\224\184\129\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135" or "Heal for " .. v429.lifesteal .. "% of direct damage dealt."
			elseif v428 == "undying" then
				return p427 and "\224\184\132\224\184\183\224\184\153\224\184\138\224\184\181\224\184\158\224\185\132\224\184\148\224\185\137\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\148\224\185\137\224\184\167\224\184\162 HP " .. v429.revive .. "% \224\185\129\224\184\165\224\184\176\224\185\128\224\184\155\224\185\135\224\184\153\224\184\173\224\184\161\224\184\149\224\184\176 " .. v429.immune .. " \224\184\167\224\184\180" or "Revive once with " .. v429.revive .. "% HP and " .. v429.immune .. "s of Undying."
			else
				local v430 = p427 and "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\161\224\184\181\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170 " .. v429.chance .. "% " or "Normal attacks have a " .. v429.chance .. "% chance to "
				if v428 == "energy" then
					return v430 .. (p427 and "\224\184\159\224\184\183\224\185\137\224\184\153 " .. v429.energy .. " \224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153" or "restore " .. v429.energy .. " energy.")
				elseif v428 == "slow" then
					return v430 .. (p427 and "\224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135 " .. v429.slow .. "% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" or "slow by " .. v429.slow .. "% for 4s.")
				else
					local v431 = v_u_1.Statuses[v428].dur
					if p427 then
						return v430 .. (v428 == "burn" and "\224\185\128\224\184\156\224\184\178\224\185\132\224\184\171\224\184\161\224\185\137" or "\224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\149\224\184\180\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162") .. " " .. v429[v428] .. "% ATK \224\184\149\224\185\136\224\184\173\224\184\167\224\184\180 \224\184\153\224\184\178\224\184\153 " .. v431 .. " \224\184\167\224\184\180"
					else
						return v430 .. (v428 == "burn" and "burn" or "apply Decay") .. " for " .. v429[v428] .. "% ATK per second for " .. v431 .. "s."
					end
				end
			end
		else
			return nil
		end
	end
end
function v_u_1.GearActiveText(p432, p433) -- name: GearActiveText
	-- upvalues: (copy) v_u_1
	if p432.actionText then
		return p432.actionText[p433 and 2 or 1]
	end
	local v434 = v_u_1.GearEffects[p432.r]
	if p432.abilityKind == "stun" then
		return p433 and "\224\184\170\224\184\149\224\184\177\224\184\153\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\184\224\184\129\224\184\149\224\184\177\224\184\167 2 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181 \224\184\154\224\184\173\224\184\170\224\184\149\224\184\180\224\184\148\224\184\170\224\184\149\224\184\177\224\184\153\224\184\132\224\184\163\224\184\182\224\185\136\224\184\135\224\185\128\224\184\167\224\184\165\224\184\178" or "Stun every enemy for 2 seconds. Boss control duration is halved."
	end
	if p432.abilityKind == "shield" then
		return p433 and "\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\184\151\224\184\181\224\184\161 " .. v434.barrier .. "% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 10 \224\184\167\224\184\180" or "Shield every ally for " .. v434.barrier .. "% of their own maximum HP for 10 seconds."
	end
	if p432.abilityKind == "damage" then
		return p433 and "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 " .. v434.blast .. "% ATK \224\185\129\224\184\129\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\184\224\184\129\224\184\149\224\184\177\224\184\167" or "Deal " .. v434.blast .. "% attack power as special damage to every enemy."
	end
end
v_u_1.Assets.Equipment = "rbxassetid://114253252569172"
v_u_1.Assets.Pets = "rbxassetid://112378439696744"
v_u_1.Assets.PetEgg = "rbxassetid://101693633971880"
v_u_1.Assets.BeastEgg = "rbxassetid://81367296994395"
v_u_1.Assets.Food = "rbxassetid://118291754214882"
v_u_1.Assets.Badges = "rbxassetid://83633719316258"
v_u_1.RoleIcons = {
	["fighter"] = 0,
	["tank"] = 1,
	["ranged"] = 2,
	["healer"] = 3,
	["support"] = 4
}
v_u_1.ElementIcons = {
	["fire"] = 5,
	["water"] = 6,
	["nature"] = 7,
	["light"] = 8,
	["dark"] = 9
}
for v435, v436 in ipairs(v_u_1.Gear) do
	v436.icon = v435 - 1
end
v_u_1.UncommonTier = {
	["name"] = "UNCOMMON",
	["color"] = "#49d884"
}
function v_u_1.GearOrder(p437) -- name: GearOrder
	return p437.green and 1.25 or (p437.blue and 1.5 or p437.r)
end
function v_u_1.GearTier(p438) -- name: GearTier
	-- upvalues: (copy) v_u_1
	return p438.green and v_u_1.UncommonTier or (p438.blue and v_u_1.Rarity[1] or v_u_1.GearRarity[p438.r])
end
function v_u_1.LootKey(p439) -- name: LootKey
	-- upvalues: (copy) v_u_1
	if p439.mode == "raid" then
		return p439.raidHero or "shadow"
	end
	if p439.mode == "element" then
		return "element/" .. (p439.element or "fire")
	end
	if p439.mode == "rush" then
		local v440 = p439.wave or 1
		local v441 = #v_u_1.Rush.Bosses
		return "rush/" .. math.clamp(v440, 1, v441)
	end
	if p439.mode == "dungeon" then
		local v442 = (p439.wave or 1) / 5
		local v443 = math.ceil(v442)
		return "dungeon/" .. math.clamp(v443, 1, 4)
	end
end
local function v_u_451(p444, p445) -- name: add
	-- upvalues: (copy) v_u_1, (copy) v_u_320
	local v446 = not v_u_1.GearById[p444.id]
	local v447 = p444.id
	assert(v446, v447)
	v_u_1.GearById[p444.id] = p444
	local v448 = v_u_1.Gear
	table.insert(v448, p444)
	if p445 and not v_u_1.RaidBosses[p445] then
		if not v_u_320[p445] then
			v_u_320[p445] = {
				{},
				{},
				{},
				{},
				{}
			}
		end
		local v449 = v_u_320[p445][p444.r]
		local v450 = p444.id
		table.insert(v449, v450)
	end
end
local v_u_452 = {
	["fire"] = "FFAD7D",
	["water"] = "82DDFF",
	["nature"] = "8CFFA1",
	["light"] = "FFF3AC",
	["dark"] = "D6A0FF"
}
local v_u_453 = {
	["burn"] = "BRAND OF FIRE",
	["slow"] = "CHILLING HIT",
	["shield"] = "WAVE SHIELD",
	["regen"] = "DAWN REGEN",
	["energy"] = "FOCUS",
	["bleed"] = "DEEP CUT",
	["might"] = "ROYAL AURA",
	["lifesteal"] = "SOUL THIRST"
}
local function v468(p454, p455, p456, p457, p458, p459, p460, p461, p462) -- name: family
	-- upvalues: (copy) v_u_1, (copy) v_u_451, (copy) v_u_452, (copy) v_u_453
	if v_u_1.RaidBosses[p454] then
		p461 = "RAID / " .. v_u_1.RaidBosses[p454].name
	end
	for v463 = 1, 3 do
		local v464
		if p459 == "guard" then
			v464 = {
				["hp"] = ({
					{ 130, 200 },
					{ 200, 295 },
					{ 290, 435 }
				})[v463],
				["dr"] = { v463 * 0.012, v463 * 0.026 }
			}
		elseif p459 == "spell" then
			v464 = {
				["atk"] = ({
					{ 7, 14 },
					{ 13, 23 },
					{ 21, 36 }
				})[v463],
				["en"] = { v463 * 0.02, v463 * 0.045 }
			}
		else
			v464 = {
				["atk"] = ({
					{ 8, 15 },
					{ 14, 25 },
					{ 24, 40 }
				})[v463],
				["crit"] = { v463 * 0.009, v463 * 0.023 }
			}
		end
		if p462 then
			v464[p459 == "guard" and "dr" or (p459 == "spell" and "en" or "crit")] = nil
			v464[p462] = { p462 == "ls" and v463 * 0.005 or v463 * 0.013, p462 == "ls" and v463 * 0.012 or v463 * 0.029 }
		end
		if v463 == 3 then
			v464[p459 == "guard" and "en" or "sp"] = { 0.04, 0.1 }
		end
		local v465 = v_u_451
		local v466 = {
			["id"] = p455 .. "_" .. v463,
			["family"] = p455,
			["name"] = p456,
			["icon"] = p457,
			["affinity"] = p458,
			["tint"] = v_u_452[p458],
			["source"] = p461,
			["r"] = v463,
			["blue"] = v463 == 1,
			["stats"] = v464
		}
		local v467
		if v463 > 1 then
			v467 = v_u_453[p460] or nil
		else
			v467 = nil
		end
		v466.passive = v467
		v466.pv = v463 > 1 and p460 and p460 or nil
		v465(v466, p454)
	end
end
v468("shadow", "slag_fist", "SLAG FIST", 107, "fire", "strike", "burn")
v468("regressor", "chill_knife", "RIME KNIFE", 130, "water", "strike", "slow")
v468("twin", "oracle_rod", "ORACLE ROD", 139, "dark", "spell", "energy")
local v469 = {
	["id"] = "vulcan_link",
	["name"] = "VULCAN CHAIN",
	["icon"] = 162,
	["r"] = 2,
	["stats"] = nil,
	["affinity"] = "dark",
	["tint"] = nil,
	["pv"] = "shield",
	["passive"] = nil,
	["stats"] = {
		["hp"] = { 165, 285 },
		["dr"] = { 0.035, 0.075 }
	},
	["tint"] = v_u_452.dark,
	["passive"] = v_u_453.shield
}
local v470 = not v_u_1.GearById[v469.id]
local v471 = v469.id
assert(v470, v471)
v_u_1.GearById[v469.id] = v469
local v472 = v_u_1.Gear
table.insert(v472, v469)
local v473 = {
	["id"] = "vulcan_maul",
	["name"] = "CALDERA MAUL",
	["icon"] = 122,
	["r"] = 3,
	["stats"] = nil,
	["affinity"] = "fire",
	["tint"] = nil,
	["pv"] = "burn",
	["passive"] = nil,
	["stats"] = {
		["atk"] = { 25, 36 },
		["crit"] = { 0.05, 0.095 },
		["en"] = { 0.04, 0.1 }
	},
	["tint"] = v_u_452.fire,
	["passive"] = v_u_453.burn
}
local v474 = not v_u_1.GearById[v473.id]
local v475 = v473.id
assert(v474, v475)
v_u_1.GearById[v473.id] = v473
local v476 = v_u_1.Gear
table.insert(v476, v473)
local v477 = {
	["id"] = "vulcan_coat",
	["name"] = "BASALT MANTLE",
	["icon"] = 106,
	["r"] = 3,
	["stats"] = nil,
	["affinity"] = "dark",
	["tint"] = nil,
	["pv"] = "regen",
	["passive"] = nil,
	["stats"] = {
		["hp"] = { 270, 415 },
		["dr"] = { 0.05, 0.085 },
		["ls"] = { 0.01, 0.03 }
	},
	["tint"] = v_u_452.dark,
	["passive"] = v_u_453.regen
}
local v478 = not v_u_1.GearById[v477.id]
local v479 = v477.id
assert(v478, v479)
v_u_1.GearById[v477.id] = v477
local v480 = v_u_1.Gear
table.insert(v480, v477)
local v481 = {
	["id"] = "igris_badge",
	["name"] = "OATH SIGIL",
	["icon"] = 109,
	["r"] = 2,
	["stats"] = nil,
	["affinity"] = "dark",
	["tint"] = nil,
	["pv"] = "slow",
	["passive"] = nil,
	["stats"] = {
		["atk"] = { 12, 21 },
		["spd"] = { 0.04, 0.085 }
	},
	["tint"] = v_u_452.dark,
	["passive"] = v_u_453.slow
}
local v482 = not v_u_1.GearById[v481.id]
local v483 = v481.id
assert(v482, v483)
v_u_1.GearById[v481.id] = v481
local v484 = v_u_1.Gear
table.insert(v484, v481)
local v485 = {
	["id"] = "igris_visor",
	["name"] = "CRIMSON VISOR",
	["icon"] = 102,
	["r"] = 3,
	["stats"] = nil,
	["affinity"] = "dark",
	["tint"] = nil,
	["pv"] = "bleed",
	["passive"] = nil,
	["stats"] = {
		["atk"] = { 18, 33 },
		["hp"] = { 240, 380 },
		["crit"] = { 0.04, 0.09 }
	},
	["tint"] = v_u_452.dark,
	["passive"] = v_u_453.bleed
}
local v486 = not v_u_1.GearById[v485.id]
local v487 = v485.id
assert(v486, v487)
v_u_1.GearById[v485.id] = v485
local v488 = v_u_1.Gear
table.insert(v488, v485)
local v489 = {
	["id"] = "kargalgan_bell",
	["name"] = "SHAMAN BELL",
	["icon"] = 112,
	["r"] = 2,
	["stats"] = nil,
	["affinity"] = "fire",
	["tint"] = nil,
	["pv"] = "energy",
	["passive"] = nil,
	["stats"] = {
		["atk"] = { 11, 19 },
		["en"] = { 0.06, 0.13 }
	},
	["tint"] = v_u_452.fire,
	["passive"] = v_u_453.energy
}
local v490 = not v_u_1.GearById[v489.id]
local v491 = v489.id
assert(v490, v491)
v_u_1.GearById[v489.id] = v489
local v492 = v_u_1.Gear
table.insert(v492, v489)
local v493 = {
	["id"] = "kargalgan_scale",
	["name"] = "ORC WAR SCALE",
	["icon"] = 144,
	["r"] = 3,
	["stats"] = nil,
	["affinity"] = "fire",
	["tint"] = nil,
	["pv"] = "might",
	["passive"] = nil,
	["stats"] = {
		["atk"] = { 19, 32 },
		["en"] = { 0.1, 0.18 },
		["sp"] = { 0.12, 0.18 }
	},
	["tint"] = v_u_452.fire,
	["passive"] = v_u_453.might
}
local v494 = not v_u_1.GearById[v493.id]
local v495 = v493.id
assert(v494, v495)
v_u_1.GearById[v493.id] = v493
local v496 = v_u_1.Gear
table.insert(v496, v493)
for _, v497 in ipairs(v_u_1.Raid.Order) do
	local v498 = {
		{},
		{},
		{},
		{}
	}
	v_u_320[v497] = v498
	for _, v499 in ipairs(v_u_1.Raid.Loot[v497]) do
		local v500 = v_u_1.GearById[v499]
		local v501 = assert(v500, v499)
		local v502 = not v_u_1.RaidGearBoss[v499]
		local v503 = "Duplicate raid gear " .. v499
		assert(v502, v503)
		v_u_1.RaidGearBoss[v499] = v497
		local v504 = v498[v501.r]
		table.insert(v504, v499)
	end
	for _, v505 in ipairs(v498) do
		local v506 = #v505 > 0
		assert(v506, v497)
	end
end
v_u_1.Assets.RaidSecretGear = "rbxassetid://109969964380361"
v_u_1.RaidSecretIconBase = 370
local function v524(p507, p508, p509, p510, p511, p512, p513, p514, p515, p516) -- name: relic
	-- upvalues: (copy) v_u_1, (copy) v_u_321
	local v517 = v_u_1.RaidBosses[p507]
	local v518 = v_u_321[p507] or {}
	v_u_321[p507] = v518
	local v519 = not v518[p508]
	if v519 then
		v519 = v_u_1.Raid.SecretWeight[p508]
	end
	assert(v519)
	v518[p508] = { p509 }
	v_u_1.RaidGearBoss[p509] = p507
	local v520 = {
		["id"] = nil,
		["name"] = nil,
		["icon"] = nil,
		["r"] = 5,
		["affinity"] = nil,
		["raidDifficulty"] = nil,
		["source"] = nil,
		["pv"] = nil,
		["passive"] = nil,
		["ability"] = nil,
		["abilityKind"] = nil,
		["first"] = 12,
		["cd"] = nil,
		["stats"] = nil,
		["id"] = p509,
		["name"] = p510,
		["icon"] = v_u_1.RaidSecretIconBase + p511,
		["affinity"] = v_u_1.Enemies[v517.enemy].element,
		["raidDifficulty"] = p508,
		["source"] = "RAID / " .. v517.name .. " / " .. v_u_1.Raid.Difficulty(p508).name,
		["pv"] = p512,
		["passive"] = p513,
		["ability"] = p514,
		["abilityKind"] = p515,
		["cd"] = p508 == 4 and 21 or 23,
		["stats"] = p516
	}
	local v521 = not v_u_1.GearById[v520.id]
	local v522 = v520.id
	assert(v521, v522)
	v_u_1.GearById[v520.id] = v520
	local v523 = v_u_1.Gear
	table.insert(v523, v520)
end
v524("shadow", 1, "vulcan_shackle", "VULCAN MAGMA SHACKLE", 0, "regen", "FURNACE BLOOD", "CHAIN QUAKE", "stun", {
	["hp"] = { 690, 895 },
	["atk"] = { 40, 59 },
	["dr"] = { 0.085, 0.135 },
	["ls"] = { 0.025, 0.045 }
})
v524("regressor", 1, "igris_sigil", "IGRIS VOW SEAL", 3, "might", "VANGUARD OATH", "IRON STANDARD", "shield", {
	["atk"] = { 48, 66 },
	["hp"] = { 590, 790 },
	["crit"] = { 0.1, 0.15 },
	["en"] = { 0.105, 0.175 }
})
v524("twin", 1, "kargalgan_scale_core", "KARGALGAN FIRE SCALE", 6, "burn", "EMBER CHORUS", "FIRE DRAGON BREATH", "damage", {
	["atk"] = { 48, 68 },
	["sp"] = { 0.22, 0.31 },
	["hp"] = { 440, 670 },
	["en"] = { 0.135, 0.2 }
})
v524("shadow", 3, "vulcan_crucible", "VULCAN CRUCIBLE", 1, "shield", "FURNACE PLATING", "BASALT BULWARK", "shield", {
	["hp"] = { 740, 970 },
	["dr"] = { 0.108, 0.16 },
	["atk"] = { 35, 53 },
	["en"] = { 0.12, 0.18 }
})
v524("shadow", 4, "vulcan_breaker", "VULCAN WORLDHAMMER", 2, "burn", "CORE RUPTURE", "CALDERA FALL", "damage", {
	["atk"] = { 59, 79 },
	["sp"] = { 0.22, 0.33 },
	["hp"] = { 515, 725 },
	["crit"] = { 0.1, 0.16 }
})
v524("regressor", 3, "igris_oath", "IGRIS BLOOD OATH", 4, "lifesteal", "KNIGHT VIGIL", "CRIMSON SIEGE", "stun", {
	["hp"] = { 635, 860 },
	["atk"] = { 49, 67 },
	["dr"] = { 0.09, 0.135 },
	["spd"] = { 0.07, 0.125 }
})
v524("regressor", 4, "igris_edge", "IGRIS RED REQUIEM", 5, "bleed", "EXECUTION MARK", "SCARLET VERDICT", "damage", {
	["atk"] = { 60, 80 },
	["crit"] = { 0.12, 0.19 },
	["spd"] = { 0.09, 0.14 },
	["ls"] = { 0.026, 0.049 }
})
v524("twin", 3, "kargalgan_totem", "KARGALGAN WAR TOTEM", 7, "energy", "SHAMAN RHYTHM", "SILENCING CHANT", "stun", {
	["en"] = { 0.18, 0.25 },
	["hp"] = { 605, 820 },
	["atk"] = { 44, 64 },
	["sp"] = { 0.21, 0.31 }
})
v524("twin", 4, "kargalgan_pyre", "KARGALGAN DRAGON PYRE", 8, "might", "DRAGON INCANTATION", "HYMN OF ASH", "damage", {
	["atk"] = { 54, 76 },
	["sp"] = { 0.265, 0.37 },
	["en"] = { 0.17, 0.23 },
	["crit"] = { 0.09, 0.14 }
})
local v525 = {
	["id"] = "drift_cape",
	["name"] = "STARWEAVE CAPE",
	["r"] = 4,
	["icon"] = 133,
	["source"] = "BATTLE DROPS",
	["pv"] = "shield",
	["passive"] = nil,
	["ability"] = "ASTRAL WARD",
	["abilityKind"] = "shield",
	["first"] = 12,
	["cd"] = 25,
	["stats"] = nil,
	["passive"] = v_u_453.shield,
	["stats"] = {
		["hp"] = { 415, 610 },
		["en"] = { 0.09, 0.15 },
		["dr"] = { 0.06, 0.1 }
	}
}
local v526 = not v_u_1.GearById[v525.id]
local v527 = v525.id
assert(v526, v527)
v_u_1.GearById[v525.id] = v525
local v528 = v_u_1.Gear
table.insert(v528, v525)
local v529 = {
	["id"] = "drift_bow",
	["name"] = "MOON ARC",
	["r"] = 4,
	["icon"] = 118,
	["source"] = "BATTLE DROPS",
	["pv"] = "bleed",
	["passive"] = nil,
	["ability"] = "LUNAR VOLLEY",
	["abilityKind"] = "damage",
	["first"] = 12,
	["cd"] = 25,
	["stats"] = nil,
	["passive"] = v_u_453.bleed,
	["stats"] = {
		["atk"] = { 32, 47 },
		["spd"] = { 0.07, 0.12 },
		["sp"] = { 0.15, 0.23 }
	}
}
local v530 = not v_u_1.GearById[v529.id]
local v531 = v529.id
assert(v530, v531)
v_u_1.GearById[v529.id] = v529
local v532 = v_u_1.Gear
table.insert(v532, v529)
local v533 = {
	["id"] = "drift_orb",
	["name"] = "DREAM ORB",
	["r"] = 4,
	["icon"] = 149,
	["source"] = "BATTLE DROPS",
	["pv"] = "energy",
	["passive"] = nil,
	["ability"] = "DREAM BIND",
	["abilityKind"] = "stun",
	["first"] = 12,
	["cd"] = 25,
	["stats"] = nil,
	["passive"] = v_u_453.energy,
	["stats"] = {
		["atk"] = { 26, 42 },
		["en"] = { 0.12, 0.19 },
		["crit"] = { 0.06, 0.13 }
	}
}
local v534 = not v_u_1.GearById[v533.id]
local v535 = v533.id
assert(v534, v535)
v_u_1.GearById[v533.id] = v533
local v536 = v_u_1.Gear
table.insert(v536, v533)
for _, v537 in ipairs(v_u_1.Gear) do
	if v537.eventOnly or (v_u_1.RaidGearBoss[v537.id] or v537.source and v537.source ~= "BATTLE DROPS") then
		continue
	end
	local v538 = v_u_1.GearDropPools[v537.r]
	local v539 = v537.id
	table.insert(v538, v539)
end
for _, v540 in ipairs({
	{ "rift_charm", "VERDANT TAG", "AZURE TAG" },
	{ "silver_wrap", "JADE WRAPS", "TIDE WRAPS" }
}) do
	local v541 = v540[1]
	for v542, v543 in ipairs({ "_green", "_blue" }) do
		local v544 = table.clone(v_u_1.GearById[v541])
		v544.id = v541 .. v543
		v544.family = v541
		v544.name = v540[v542 + 1]
		v544.green = v542 == 1
		v544.blue = v542 == 2
		v544.tint = v542 == 1 and "95FFB2" or "91D8FF"
		v544.source = "STORY / INFINITE"
		v544.stats = table.clone(v544.stats)
		for v545, v546 in pairs(v544.stats) do
			v544.stats[v545] = table.clone(v546)
		end
		local v547 = not v_u_1.GearById[v544.id]
		local v548 = v544.id
		assert(v547, v548)
		v_u_1.GearById[v544.id] = v544
		local v549 = v_u_1.Gear
		table.insert(v549, v544)
	end
end
for _, v550 in ipairs({ "_green", "_blue" }) do
	for _, v551 in ipairs({ "rift_charm", "silver_wrap" }) do
		local v552 = v_u_1.GearDropPools[1]
		local v553 = v551 .. v550
		table.insert(v552, v553)
	end
end
for v554, v555 in ipairs({
	{
		"element/fire",
		"flare_wrap",
		"FLARE WRAPS",
		1,
		"fire",
		"strike",
		"burn",
		"EMBER CROWN",
		201,
		"damage",
		"SUNBURST"
	},
	{
		"element/water",
		"surf_guard",
		"SURF GUARD",
		2,
		"water",
		"guard",
		"slow",
		"SIREN PEARL",
		12,
		"stun",
		"DEEP TIDE"
	},
	{
		"element/nature",
		"briar_band",
		"BRIAR BAND",
		4,
		"nature",
		"guard",
		"regen",
		"BLOOM MANTLE",
		7,
		"shield",
		"GREEN HAVEN"
	},
	{
		"element/light",
		"ray_seal",
		"RAY SEAL",
		3,
		"light",
		"spell",
		"energy",
		"HALO STAFF",
		11,
		"damage",
		"DAWN RAY"
	},
	{
		"element/dark",
		"dusk_knife",
		"DUSK KNIFE",
		9,
		"dark",
		"strike",
		"lifesteal",
		"NIGHT TALON",
		202,
		"stun",
		"BLACKOUT"
	},
	{
		"dungeon/1",
		"crypt_tag",
		"CRYPT TAG",
		0,
		"nature",
		"guard",
		"shield",
		"ROOT BASTION",
		204,
		"shield",
		"STONE WALL"
	},
	{
		"dungeon/2",
		"vault_glove",
		"VAULT GLOVE",
		6,
		"fire",
		"strike",
		"might",
		"GILDED FANGS",
		8,
		"damage",
		"GOLD RUSH"
	},
	{
		"dungeon/3",
		"hollow_rod",
		"HOLLOW ROD",
		11,
		"water",
		"spell",
		"slow",
		"GLACIER CLASP",
		10,
		"stun",
		"ICE LOCK"
	},
	{
		"dungeon/4",
		"pit_fangs",
		"PIT FANGS",
		8,
		"dark",
		"strike",
		"bleed",
		"RIFT HEART",
		203,
		"damage",
		"VOID STORM"
	}
}) do
	local v556, v557, v558, v559, v560, v561, v562, v563, v564, v565, v566 = table.unpack(v555)
	local v567 = v554 <= 5 and "ELEMENT / " .. string.upper(v560) or "DUNGEON / " .. (v554 - 6) * 5 + 1 .. " - " .. (v554 - 5) * 5
	v468(v556, v557, v558, v559, v560, v561, v562, v567)
	local v568 = v561 == "guard" and {
		["hp"] = { 435, 640 },
		["dr"] = { 0.06, 0.11 },
		["en"] = { 0.06, 0.12 }
	} or (v561 == "spell" and {
		["atk"] = { 31, 48 },
		["en"] = { 0.11, 0.19 },
		["sp"] = { 0.15, 0.24 }
	} or {
		["atk"] = { 31, 49 },
		["crit"] = { 0.07, 0.14 },
		["spd"] = { 0.08, 0.14 }
	})
	v_u_451({
		["id"] = nil,
		["name"] = nil,
		["r"] = 4,
		["icon"] = nil,
		["affinity"] = nil,
		["tint"] = nil,
		["source"] = nil,
		["stats"] = nil,
		["pv"] = nil,
		["passive"] = nil,
		["ability"] = nil,
		["abilityKind"] = nil,
		["first"] = 12,
		["cd"] = 25,
		["id"] = v557 .. "_relic",
		["name"] = v563,
		["icon"] = v564,
		["affinity"] = v560,
		["tint"] = v_u_452[v560],
		["source"] = v567,
		["stats"] = v568,
		["pv"] = v562,
		["passive"] = v_u_453[v562],
		["ability"] = v566,
		["abilityKind"] = v565
	}, v556)
end
for v569, v570 in ipairs({
	{
		"phoenix_emberbow",
		"SUNGLASS BOW",
		"burn",
		"SOLAR VOLLEY",
		"damage",
		{
			["atk"] = { 56, 76 },
			["sp"] = { 0.22, 0.31 },
			["crit"] = { 0.1, 0.15 },
			["en"] = { 0.105, 0.165 }
		}
	},
	{
		"runner_treads",
		"TIDERUNNER GREAVES",
		"slow",
		"FROST WAKE",
		"stun",
		{
			["hp"] = { 605, 815 },
			["atk"] = { 43, 65 },
			["spd"] = { 0.09, 0.138 },
			["dr"] = { 0.07, 0.12 }
		}
	},
	{
		"grove_antlers",
		"MONARCH CARAPACE",
		"shield",
		"GROVE REFUGE",
		"shield",
		{
			["hp"] = { 750, 950 },
			["dr"] = { 0.09, 0.145 },
			["atk"] = { 35, 51 },
			["en"] = { 0.1, 0.165 }
		}
	},
	{
		"sentinel_lance",
		"DAWN SUNLANCE",
		"energy",
		"FIRST LIGHT",
		"damage",
		{
			["atk"] = { 53, 76 },
			["hp"] = { 510, 730 },
			["crit"] = { 0.115, 0.175 },
			["sp"] = { 0.21, 0.32 }
		}
	},
	{
		"panther_claw",
		"LUNAR TALONS",
		"lifesteal",
		"ECLIPSE HUNT",
		"damage",
		{
			["atk"] = { 58, 77 },
			["ls"] = { 0.025, 0.045 },
			["crit"] = { 0.11, 0.18 },
			["spd"] = { 0.08, 0.135 }
		}
	}
}) do
	local v571 = v_u_1.Elements[v569]
	v_u_451({
		["id"] = nil,
		["name"] = nil,
		["r"] = 5,
		["icon"] = nil,
		["affinity"] = nil,
		["source"] = nil,
		["stats"] = nil,
		["pv"] = nil,
		["passive"] = nil,
		["ability"] = nil,
		["abilityKind"] = nil,
		["first"] = 12,
		["cd"] = 23,
		["elementRelic"] = true,
		["id"] = v570[1],
		["name"] = v570[2],
		["icon"] = 4100 + v569,
		["affinity"] = v571,
		["source"] = "ELEMENT / " .. string.upper(v571),
		["stats"] = v570[6],
		["pv"] = v570[3],
		["passive"] = v_u_453[v570[3]],
		["ability"] = v570[4],
		["abilityKind"] = v570[5]
	}, "element/" .. v571)
end
if script.Parent.Parent == game.ReplicatedStorage then
	require(script.Parent.WinterCatalog).items(v_u_451)
end
local v572 = {
	{
		"sand",
		"SENTINEL BIND",
		116,
		"guard",
		"shield",
		"DUNE BASTION",
		134,
		"shield",
		"SAND WALL",
		"dr"
	},
	{
		"azure",
		"AZURE EMBER",
		104,
		"strike",
		"burn",
		"PYRE MASK",
		110,
		"damage",
		"BLUE INFERNO",
		"crit"
	},
	{
		"coral",
		"BASTION CLAW",
		126,
		"guard",
		"slow",
		"REEF TRIDENT",
		127,
		"stun",
		"CORAL PRISON",
		"dodge"
	},
	{
		"crater",
		"CRATER LAMP",
		114,
		"spell",
		"burn",
		"MAGMA CORE",
		123,
		"damage",
		"LAVA SURGE",
		"en"
	},
	{
		"steam",
		"EEL TORQUE",
		145,
		"spell",
		"might",
		"PRESSURE HORN",
		125,
		"stun",
		"STEAM SHOCK",
		"crit"
	},
	{
		"venom",
		"VENOM RING",
		117,
		"guard",
		"regen",
		"PLAGUE ANTLERS",
		119,
		"shield",
		"TOXIC VEIL",
		"ls"
	},
	{
		"gale",
		"GALE BOOTS",
		136,
		"strike",
		"slow",
		"BLIZZARD TALON",
		138,
		"damage",
		"ICE STORM",
		"spd"
	},
	{
		"ink",
		"INK MIRROR",
		129,
		"spell",
		"lifesteal",
		"ABYSS CLOCK",
		141,
		"stun",
		"INK SEAL",
		"spd"
	},
	{
		"cinder",
		"CINDER AXE",
		146,
		"strike",
		"might",
		"SCORCHED CROWN",
		135,
		"damage",
		"ASHEN SUN",
		"ls"
	},
	{
		"hydra",
		"HYDRA CHAIN",
		150,
		"strike",
		"bleed",
		"VOID MAW",
		151,
		"stun",
		"THRONE BREAK",
		"en"
	}
}
local v573 = #v572 == #v_u_1.Rush.Bosses
assert(v573)
for v574, v575 in ipairs(v572) do
	local v576, v577, v578, v579, v580, v581, v582, v583, v584, v585 = table.unpack(v575)
	local v586 = v_u_1.Rush.Bosses[v574]
	local v587 = "rush/" .. v574
	local v588 = "rush_" .. v576
	local v589 = "BOSS RUSH / " .. v574 .. " / " .. v586.name
	v468(v587, v588, v577, v578, v586.element, v579, v580, v589, v585)
	local v590 = v579 == "guard" and {
		["hp"] = { 440, 635 },
		["dr"] = { 0.055, 0.1 }
	} or (v579 == "spell" and {
		["atk"] = { 29, 47 },
		["en"] = { 0.12, 0.19 }
	} or {
		["atk"] = { 31, 49 },
		["sp"] = { 0.14, 0.23 }
	})
	local v591 = ({
		"en",
		"crit",
		"dodge",
		"sp",
		"crit",
		"ls",
		"spd",
		"spd",
		"ls",
		"en"
	})[v574]
	v590[v591] = v591 == "ls" and { 0.025, 0.05 } or (v591 == "sp" and { 0.16, 0.23 } or { 0.065, 0.12 })
	v_u_451({
		["id"] = nil,
		["name"] = nil,
		["icon"] = nil,
		["r"] = 4,
		["affinity"] = nil,
		["tint"] = nil,
		["source"] = nil,
		["stats"] = nil,
		["passive"] = nil,
		["pv"] = nil,
		["ability"] = nil,
		["abilityKind"] = nil,
		["first"] = 12,
		["cd"] = 25,
		["id"] = v588 .. "_mythic",
		["name"] = v581,
		["icon"] = v582,
		["affinity"] = v586.element,
		["tint"] = v_u_452[v586.element],
		["source"] = v589,
		["stats"] = v590,
		["passive"] = v_u_453[v580],
		["pv"] = v580,
		["ability"] = v584,
		["abilityKind"] = v583
	}, v587)
end
local v592 = {
	["id"] = "abyss_locket",
	["name"] = "ABYSS LOCKET",
	["icon"] = 5,
	["tint"] = "8DD2FF",
	["affinity"] = "water",
	["r"] = 3,
	["source"] = "WORLD BOSS",
	["eventOnly"] = true,
	["stats"] = nil,
	["pv"] = "energy",
	["passive"] = "FOCUS",
	["stats"] = {
		["hp"] = { 265, 400 },
		["en"] = { 0.06, 0.13 },
		["sp"] = { 0.09, 0.16 }
	}
}
local v593 = not v_u_1.GearById[v592.id]
local v594 = v592.id
assert(v593, v594)
v_u_1.GearById[v592.id] = v592
local v595 = v_u_1.Gear
table.insert(v595, v592)
local v596 = {
	["id"] = "abyss_crown",
	["name"] = "LEVIATHAN CROWN",
	["icon"] = 201,
	["tint"] = "B680FF",
	["affinity"] = "dark",
	["r"] = 4,
	["source"] = "WORLD BOSS",
	["eventOnly"] = true,
	["stats"] = nil,
	["pv"] = "lifesteal",
	["passive"] = "SOUL THIRST",
	["ability"] = "MAELSTROM",
	["abilityKind"] = "damage",
	["first"] = 12,
	["cd"] = 26,
	["stats"] = {
		["atk"] = { 35, 50 },
		["hp"] = { 390, 545 },
		["sp"] = { 0.14, 0.23 }
	}
}
local v597 = not v_u_1.GearById[v596.id]
local v598 = v596.id
assert(v597, v598)
v_u_1.GearById[v596.id] = v596
local v599 = v_u_1.Gear
table.insert(v599, v596)
local v600 = {
	["id"] = "forge_band",
	["name"] = "FORGE BAND",
	["icon"] = 4,
	["r"] = 2,
	["affinity"] = "fire",
	["tint"] = "FFAD7D",
	["source"] = "BLACKSMITH",
	["craft"] = 60,
	["stats"] = nil,
	["pv"] = "burn",
	["passive"] = "BRAND OF FIRE",
	["stats"] = {
		["atk"] = { 12, 21 },
		["spd"] = { 0.03, 0.08 }
	}
}
local v601 = not v_u_1.GearById[v600.id]
local v602 = v600.id
assert(v601, v602)
v_u_1.GearById[v600.id] = v600
local v603 = v_u_1.Gear
table.insert(v603, v600)
local v604 = {
	["id"] = "forge_guard",
	["name"] = "AURORA GUARD",
	["icon"] = 2,
	["r"] = 3,
	["affinity"] = "light",
	["tint"] = "FFF3AC",
	["source"] = "BLACKSMITH",
	["craft"] = 175,
	["stats"] = nil,
	["pv"] = "regen",
	["passive"] = "DAWN REGEN",
	["stats"] = {
		["hp"] = { 260, 415 },
		["dr"] = { 0.05, 0.09 },
		["en"] = { 0.04, 0.09 }
	}
}
local v605 = not v_u_1.GearById[v604.id]
local v606 = v604.id
assert(v605, v606)
v_u_1.GearById[v604.id] = v604
local v607 = v_u_1.Gear
table.insert(v607, v604)
local v608 = {
	["id"] = "forge_script",
	["name"] = "STORM CODEX",
	["icon"] = 3,
	["r"] = 3,
	["affinity"] = "water",
	["tint"] = "82DDFF",
	["source"] = "BLACKSMITH",
	["craft"] = 175,
	["stats"] = nil,
	["pv"] = "energy",
	["passive"] = "FOCUS",
	["stats"] = {
		["atk"] = { 21, 32 },
		["en"] = { 0.08, 0.14 },
		["sp"] = { 0.09, 0.17 }
	}
}
local v609 = not v_u_1.GearById[v608.id]
local v610 = v608.id
assert(v609, v610)
v_u_1.GearById[v608.id] = v608
local v611 = v_u_1.Gear
table.insert(v611, v608)
v_u_1.TradeLevel = 25
function v_u_1.SealedHunter(p612) -- name: SealedHunter
	-- upvalues: (copy) v_u_1
	if type(p612) ~= "string" or not (v_u_1.Heroes[p612] and v_u_1.IsHeroEnabled(p612)) then
		return false
	end
	local v613 = v_u_1.Heroes[p612].r
	local v614
	if v613 == 5 then
		v614 = true
	elseif p612 == "kangwoo" then
		v614 = v613 == 6
	else
		v614 = false
	end
	return v614
end
function v_u_1.CanResealDivine(p615, p616) -- name: CanResealDivine
	-- upvalues: (copy) v_u_1
	local v617 = p615 and p615.heroes
	if v617 then
		v617 = p615.heroes[p616]
	end
	if p616 ~= "kangwoo" or not (v617 and (v_u_1.SealedHunter(p616) and v_u_1.IsDivine(p616))) then
		return false, "NO SPARE DIVINE COPY"
	end
	if p615.tradePending or p615.auctionPending then
		return false, "COMPLETE YOUR TRANSFER FIRST"
	end
	if v617.locked or (v617.lock or p615.hunterLocks and p615.hunterLocks[p616]) then
		return false, "LOCKED HUNTER"
	end
	local v618 = v617.copies or 0
	if type(v618) == "number" and (v618 % 1 == 0 and v618 >= 0) then
		local v619 = v617.grade
		if type(v619) == "number" and (v617.grade % 1 == 0 and (v617.grade >= 0 and v617.grade + v618 <= 5)) then
			if v618 > 0 then
				return true, "copy"
			end
			if v617.grade ~= 0 or (v617.level ~= 80 or (v617.xp ~= 0 or v617.awake)) then
				return false, "ONLY A +0 DIVINE CAN BE SEALED"
			end
			if p615.profileHunter == p616 then
				return false, "CHANGE YOUR PROFILE PICTURE FIRST"
			end
			if p615.crestPending and p615.crestPending.key == p616 then
				return false, "CHOOSE A CREST FIRST"
			end
			if v_u_1.Expeditions.Away(p615, p616) then
				return false, "FINISH THE EXPEDITION FIRST"
			end
			local v620 = p615.expeditionLocks or v_u_1.Expeditions.InfiniteLocks(p615)
			if v620 and v620[p616] then
				return false, v_u_1.Expeditions.LockMessage(v620[p616])
			end
			for _, v621 in ipairs({ p615.teams or {}, p615.suspendedTeams or {} }) do
				for _, v622 in pairs(v621) do
					if not table.find(v622, p616) then
						continue
					end
					return false, "REMOVE FROM ALL TEAM PRESETS FIRST"
				end
			end
			local v623 = v617.gear
			if v623 then
				v623 = (v623[1] or "") ~= "" and true or (v623[2] or "") ~= ""
			end
			if not v623 then
				local v624 = (p615.suspendedLoadouts or {})[p616]
				if v624 then
					v624 = (v624[1] or "") ~= "" and true or (v624[2] or "") ~= ""
				end
				if not v624 then
					for _, v625 in pairs(p615.presetGear or {}) do
						local v626 = v625[p616]
						if v626 then
							v626 = (v626[1] or "") ~= "" and true or (v626[2] or "") ~= ""
						end
						if not v626 then
							continue
						end
						return false, "UNEQUIP GEAR FROM ALL PRESETS FIRST"
					end
					return true, "base"
				end
			end
			return false, "UNEQUIP GEAR FROM ALL PRESETS FIRST"
		end
	end
	return false, "NO SPARE DIVINE COPY"
end
function v_u_1.InBagTab(p627, p628) -- name: InBagTab
	if p627 == "all" then
		return p628.category ~= "gear"
	else
		return p627 == p628.category
	end
end
v_u_1.MaxInstantCrests = 500
v_u_1.CrestAutoLimit = 1000
v_u_1.CrestAutoStep = 10
v_u_1.Crests = {
	{
		["id"] = "swift",
		["name"] = "SWIFT SIGIL",
		["r"] = 1,
		["weight"] = 30,
		["stats"] = nil,
		["stats"] = {
			["spd"] = 0.08
		}
	},
	{
		["id"] = "keen",
		["name"] = "KEEN SIGIL",
		["r"] = 1,
		["weight"] = 30,
		["stats"] = nil,
		["stats"] = {
			["atk"] = 0.1
		}
	},
	{
		["id"] = "vital",
		["name"] = "VITAL SIGIL",
		["r"] = 1,
		["weight"] = 28.899,
		["stats"] = nil,
		["stats"] = {
			["hp"] = 0.15
		}
	},
	{
		["id"] = "focus",
		["name"] = "SIGHT OF STARS",
		["r"] = 2,
		["weight"] = 4,
		["stats"] = nil,
		["stats"] = {
			["crit"] = 0.08,
			["dodge"] = 0.05
		}
	},
	{
		["id"] = "frost",
		["name"] = "FROZEN HEART",
		["r"] = 2,
		["weight"] = 3,
		["stats"] = nil,
		["stats"] = {
			["sp"] = 0.2,
			["en"] = 0.15
		}
	},
	{
		["id"] = "flow",
		["name"] = "FLOWING TIDE",
		["r"] = 2,
		["weight"] = 3,
		["stats"] = nil,
		["stats"] = {
			["spd"] = 0.15,
			["atk"] = 0.1
		}
	},
	{
		["id"] = "eternal",
		["name"] = "ETERNAL ROOT",
		["r"] = 3,
		["weight"] = 0.4,
		["stats"] = nil,
		["stats"] = {
			["hp"] = 0.3,
			["dr"] = 0.1
		}
	},
	{
		["id"] = "phoenix",
		["name"] = "DAWN REBIRTH",
		["r"] = 3,
		["weight"] = 0.3,
		["stats"] = nil,
		["stats"] = {
			["atk"] = 0.2,
			["ls"] = 0.04
		}
	},
	{
		["id"] = "aegis",
		["name"] = "ASTRAL AEGIS",
		["r"] = 3,
		["weight"] = 0.3,
		["stats"] = nil,
		["stats"] = {
			["atk"] = 0.25,
			["dr"] = 0.12
		}
	},
	{
		["id"] = "liberty",
		["name"] = "LIBERATED SOUL",
		["r"] = 4,
		["weight"] = 0.04,
		["stats"] = nil,
		["stats"] = {
			["atk"] = 0.3,
			["spd"] = 0.25,
			["dodge"] = 0.1
		}
	},
	{
		["id"] = "twin",
		["name"] = "TWIN SOVEREIGNS",
		["r"] = 4,
		["weight"] = 0.03,
		["stats"] = nil,
		["stats"] = {
			["sp"] = 0.4,
			["en"] = 0.3,
			["crit"] = 0.12
		}
	},
	{
		["id"] = "miracle",
		["name"] = "MOON MIRACLE",
		["r"] = 4,
		["weight"] = 0.03,
		["stats"] = nil,
		["stats"] = {
			["hp"] = 0.45,
			["dr"] = 0.15,
			["ls"] = 0.05
		}
	},
	{
		["id"] = "void",
		["name"] = "VOID CROWN",
		["r"] = 5,
		["weight"] = 0.0005,
		["stats"] = nil,
		["stats"] = {
			["hp"] = 0.6,
			["atk"] = 0.8,
			["sp"] = 1,
			["dr"] = 0.23,
			["spd"] = 0.4,
			["en"] = 0.4
		}
	},
	{
		["id"] = "celestial",
		["name"] = "CELESTIAL CROWN",
		["r"] = 5,
		["weight"] = 0.0005,
		["stats"] = nil,
		["stats"] = {
			["hp"] = 1.2,
			["atk"] = 0.6,
			["sp"] = 0.65,
			["dr"] = 0.43,
			["spd"] = 0.25,
			["en"] = 0.45
		}
	}
}
v_u_1.CrestById = {}
for _, v629 in ipairs(v_u_1.Crests) do
	v_u_1.CrestById[v629.id] = v629
end
v_u_1.Pets = {
	{
		["id"] = "wisp",
		["name"] = "PAGE DOKKAEBI",
		["designHunter"] = "reader",
		["designNote"] = "Turns the page of a tiny scenario book.",
		["abilityName"] = "RESTORING VERSE",
		["r"] = 1,
		["weight"] = 66.5,
		["stat"] = "hp",
		["lo"] = 0.04,
		["hi"] = 0.08,
		["ability"] = "heal"
	},
	{
		["id"] = "drake",
		["name"] = "FORGE NEWT",
		["designHunter"] = "artisan",
		["designNote"] = "Its ember tail feeds a travelling smith\'s furnace.",
		["abilityName"] = "FURNACE BREATH",
		["r"] = 2,
		["weight"] = 22,
		["stat"] = "atk",
		["lo"] = 0.04,
		["hi"] = 0.08,
		["ability"] = "burn"
	},
	{
		["id"] = "fox",
		["name"] = "BEACON FOX",
		["designHunter"] = "strategist",
		["designNote"] = "Carries a miniature lighthouse through the Tower.",
		["abilityName"] = "LIGHTHOUSE RELAY",
		["r"] = 3,
		["weight"] = 11,
		["stat"] = "spd",
		["lo"] = 0.05,
		["hi"] = 0.1,
		["ability"] = "haste"
	},
	{
		["id"] = "phoenix",
		["name"] = "CLOUD CRANE",
		["designHunter"] = "sage",
		["designNote"] = "Carries a red staff above a tail of curling clouds.",
		["abilityName"] = "CLOUD REFRAIN",
		["r"] = 4,
		["weight"] = 0.5,
		["stat"] = "sp",
		["lo"] = 0.08,
		["hi"] = 0.15,
		["ability"] = "regen"
	}
}
v_u_1.PetById = {}
for _, v630 in ipairs(v_u_1.Pets) do
	v_u_1.PetById[v630.id] = v630
end
v_u_1.PetById.eclipse_wyrm = require(script.Parent.EclipsePet).def
v_u_1.PetShinyChance = 0.01
v_u_1.BeastPets = {
	{
		["id"] = "fox",
		["beast"] = true,
		["name"] = "DUSK FOX",
		["tint"] = "d192ff",
		["designHunter"] = "strategist",
		["designNote"] = "Its twilight ward shields the hunting party.",
		["abilityName"] = "DUSK WARD",
		["ability"] = "ward",
		["r"] = 3,
		["weight"] = 99.5,
		["stat"] = "crit",
		["lo"] = 0.06,
		["hi"] = 0.1
	},
	{
		["id"] = "phoenix",
		["beast"] = true,
		["name"] = "TEMPEST CRANE",
		["tint"] = "77edff",
		["designHunter"] = "sage",
		["designNote"] = "A storm call empowers the entire formation.",
		["abilityName"] = "STORM CALL",
		["ability"] = "storm",
		["r"] = 4,
		["weight"] = 0.5,
		["stat"] = "en",
		["lo"] = 0.1,
		["hi"] = 0.16
	}
}
v_u_1.BeastById = {}
for _, v631 in ipairs(v_u_1.BeastPets) do
	v_u_1.BeastById[v631.id] = v631
end
function v_u_1.PetDef(p632) -- name: PetDef
	-- upvalues: (copy) v_u_1
	return not p632 or p632.beast and v_u_1.BeastById[p632.def] or v_u_1.PetById[p632.def]
end
function v_u_1.PetVariant(p633) -- name: PetVariant
	return p633.beast and "beast_" .. p633.def or p633.def
end
v_u_1.EclipseWyrm = table.freeze({
	["ultimates"] = 3,
	["energy"] = 8,
	["shield"] = 0.12,
	["seconds"] = 4,
	["area"] = 2.4,
	["boss"] = 4.2,
	["windup"] = 0.45
})
function v_u_1.PetBoost(p634) -- name: PetBoost
	return p634.value * (1 + 0.1 * (p634.stars or 0)) * (p634.shiny and 1.1 or 1)
end
local v_u_635 = {
	50,
	150,
	400,
	1000
}
function v_u_1.PetSalePrice(p636) -- name: PetSalePrice
	-- upvalues: (copy) v_u_1, (copy) v_u_635
	if v_u_1.PetDef(p636) and v_u_1.PetDef(p636).winter then
		return 0
	end
	local v637 = v_u_1.PetDef(p636)
	if v637 then
		v637 = v_u_635[v637.r]
	end
	return not v637 and 0 or v637 * (1 + (p636.stars or 0)) * (p636.shiny and 2 or 1)
end
local v_u_638 = {
	["egg"] = 0,
	["beast"] = 0
}
for v639, v640 in pairs({
	["egg"] = v_u_1.Pets,
	["beast"] = v_u_1.BeastPets
}) do
	for _, v641 in ipairs(v640) do
		if not v_u_635[v641.r] then
			continue
		end
		local v642 = v_u_638[v639]
		local v643 = 2 ^ (v641.r - 1)
		v_u_638[v639] = bit32.bor(v642, v643)
	end
end
function v_u_1.ValidPetSale(p644, p645) -- name: ValidPetSale
	-- upvalues: (copy) v_u_638
	local v646 = v_u_638[p644]
	local v647
	if v646 == nil or (type(p645) ~= "number" or (p645 < 0 or (p645 > v646 or p645 % 1 ~= 0))) then
		v647 = false
	else
		v647 = bit32.band(p645, v646) == p645
	end
	return v647
end
function v_u_1.PetSaleMask(p648, p649) -- name: PetSaleMask
	-- upvalues: (copy) v_u_1
	local v650 = p648.petSellMasks
	local v651
	if type(v650) == "table" then
		v651 = p648.petSellMasks[p649]
	else
		v651 = false
	end
	return v_u_1.ValidPetSale(p649, v651) and v651 and v651 or 0
end
function v_u_1.SellHatchedTier(p652, p653) -- name: SellHatchedTier
	local v654 = 2 ^ (p653 - 1)
	return bit32.band(p652, v654) ~= 0
end
function v_u_1.PetCanSell(p655, p656) -- name: PetCanSell
	-- upvalues: (copy) v_u_1
	local v657 = p655.pets[p656]
	local v658 = v657 ~= nil and (p656 ~= p655.petId and not v657.locked)
	if v658 then
		v658 = v_u_1.PetSalePrice(v657) > 0
	end
	return v658
end
function v_u_1.LockedEggPets(p659) -- name: LockedEggPets
	-- upvalues: (copy) v_u_1
	local v660 = {}
	for v661, v662 in pairs(p659.pets) do
		local v663 = v662.locked
		if v663 then
			v663 = v_u_1.PetDef(v662)
		end
		if not (v663 and (v663.rift or v663.winter)) then
			continue
		end
		v660[v661] = true
	end
	return v660
end
function v_u_1.HasBetterCopy(p664, p665) -- name: HasBetterCopy
	for _, v666 in ipairs({ p664.gear or {}, p664.gearStorage or {} }) do
		for v667, v668 in pairs(v666) do
			if v667 == p665.uid or (v668.def ~= p665.def or v668.q < p665.q) then
				continue
			end
			return true
		end
	end
	return false
end
function v_u_1.LockedEventGear(p669) -- name: LockedEventGear
	-- upvalues: (copy) v_u_1
	local v670 = { p669.gear or {}, p669.gearStorage or {} }
	local v671 = {}
	local v672 = {}
	local v673 = {}
	for _, v674 in pairs(p669.heroes) do
		for _, v675 in ipairs(v674.gear or {}) do
			v671[v675] = true
		end
	end
	for _, v676 in pairs(p669.suspendedLoadouts or {}) do
		for _, v677 in ipairs(v676) do
			v671[v677] = true
		end
	end
	for _, v678 in ipairs(v670) do
		for v679, v680 in pairs(v678) do
			local v681 = v_u_1.GearById[v680.def]
			local v682 = v672[v680.def]
			if not v681 or (not v681.winter or v682 and (v680.q <= v682.q and (v680.q ~= v682.q or v679 >= v682.uid))) then
				continue
			end
			v672[v680.def] = v680
		end
	end
	for _, v683 in ipairs(v670) do
		for v684, v685 in pairs(v683) do
			if not v685.locked or (not v672[v685.def] or (v672[v685.def] == v685 or (v671[v684] or ((v685.level or 0) ~= 0 or (v_u_1.GearCap(v685) ~= 5 or (v_u_1.SavedWearer(p669, v684) or p669.reforgePending and p669.reforgePending.uid == v684)))))) then
				continue
			end
			v673[v684] = true
		end
	end
	return v673
end
function v_u_1.PetExtras(p686) -- name: PetExtras
	-- upvalues: (copy) v_u_1
	local v687 = {}
	local v688 = {}
	for v689, v690 in pairs(p686.pets) do
		local v691 = v687[v690.def]
		local v692 = v_u_1.PetBoost(v690)
		if v691 and (v691.value >= v692 and (v692 ~= v691.value or v689 >= v691.uid)) then
			continue
		end
		v687[v690.def] = {
			["value"] = v692,
			["uid"] = v689
		}
	end
	for v693, v694 in pairs(p686.pets) do
		if not v_u_1.PetCanSell(p686, v693) or (v_u_1.PetById[v694.def].r > 2 or (v687[v694.def].uid == v693 or (v694.shiny or (v694.stars or 0) ~= 0))) then
			continue
		end
		v688[v693] = true
	end
	return v688
end
function v_u_1.PetFusionCopies(p_u_695, p696) -- name: PetFusionCopies
	-- upvalues: (copy) v_u_1
	local v697 = {}
	for v698, v699 in pairs(p_u_695.pets) do
		if v698 == p696.uid or (v698 == p_u_695.petId or (v_u_1.PetVariant(v699) ~= v_u_1.PetVariant(p696) or (v699.locked or v699.shiny and not p696.shiny))) then
			continue
		end
		table.insert(v697, v698)
	end
	table.sort(v697, function(p700, p701)
		-- upvalues: (copy) p_u_695
		local v702 = p_u_695.pets[p700]
		local v703 = p_u_695.pets[p701]
		if v702.shiny == true == (v703.shiny == true) then
			if v702.stars == v703.stars then
				if v702.value == v703.value then
					return p700 < p701
				else
					return v702.value < v703.value
				end
			else
				return v702.stars < v703.stars
			end
		else
			return not v702.shiny
		end
	end)
	return v697
end
v_u_1.SummonTiers = { v_u_50.tier("NORMAL", 100, 1, 0.0012, 15, 5, 0.02), v_u_50.tier("GOLD", 1500, 15, 0.018, 30, 9.85, 0.15), v_u_50.tier("DIAMOND", 7500, 75, 0.09, 35, 19.5, 0.5) }
v_u_1.Modes = {
	{
		["id"] = "infinite",
		["name"] = "INFINITE",
		["desc"] = "Hold Seoul\'s Midnight Gate. Face a boss every five waves and earn gems, gear and XP.",
		["waves"] = 0
	},
	{
		["id"] = "story",
		["name"] = "STORY",
		["desc"] = "Clear chapters, earn up to 3 stars and collect first-clear rewards. Three waves per stage.",
		["waves"] = 3
	},
	{
		["id"] = "raid",
		["name"] = "RAIDS",
		["desc"] = "Challenge a powerful guardian for set gear and medals.",
		["waves"] = 1
	},
	{
		["id"] = "rush",
		["name"] = "BOSS RUSH",
		["desc"] = "Ten bosses. Heal 30% between wins. Bank your loot or continue.",
		["waves"] = 10
	},
	{
		["id"] = "element",
		["name"] = "ELEMENTAL RUSH",
		["desc"] = "Bring 1-4 counter-element hunters. 1 key per fight. No daily limit.",
		["waves"] = 1
	},
	{
		["id"] = "dungeon",
		["name"] = "DUNGEON",
		["desc"] = "Twenty floors. Choose boons and survive four acts.",
		["waves"] = nil,
		["waves"] = v_u_1.BoonRules.floors
	},
	{
		["id"] = "world",
		["name"] = "WORLD BOSS",
		["desc"] = "A timed damage challenge. Every hit earns contribution rewards.",
		["waves"] = 1
	},
	{
		["id"] = "arena",
		["name"] = "ARENA",
		["desc"] = "Auto-battle an equalized rival squad and climb six ranks.",
		["waves"] = 1
	},
	{
		["id"] = "duel",
		["name"] = "DUELS",
		["desc"] = "Challenge another player in this server. No entry fee.",
		["waves"] = 1
	},
	{
		["id"] = "guild",
		["name"] = "GUILD BOSS",
		["desc"] = "A daily guild guardian. Three attempts, shared rewards.",
		["waves"] = 1
	},
	{
		["id"] = "dummy",
		["name"] = "DPS DUMMY",
		["desc"] = "Choose a target element and train for 1\226\128\1473 minutes. The target never attacks.",
		["waves"] = 1
	}
}
v_u_1.ModeById = {}
for _, v704 in ipairs(v_u_1.Modes) do
	v_u_1.ModeById[v704.id] = v704
end
v_u_1.DummyTimes = { 60, 120, 180 }
local v705 = table.freeze
local v706 = {}
local v707 = v_u_1.Elements
__set_list(v706, 1, {"neutral", table.unpack(v707)})
v_u_1.DummyElements = v705(v706)
function v_u_1.DummyElement(p708) -- name: DummyElement
	-- upvalues: (copy) v_u_1
	if p708 == nil then
		return "neutral"
	elseif type(p708) == "string" and table.find(v_u_1.DummyElements, p708) then
		return p708
	else
		return nil
	end
end
function v_u_1.DummyLabel(p709, p710) -- name: DummyLabel
	-- upvalues: (copy) v_u_1
	return p710 and (({
		["neutral"] = "\224\184\129\224\184\165\224\184\178\224\184\135",
		["fire"] = "\224\185\132\224\184\159",
		["water"] = "\224\184\153\224\185\137\224\184\179",
		["nature"] = "\224\184\152\224\184\163\224\184\163\224\184\161\224\184\138\224\184\178\224\184\149\224\184\180",
		["light"] = "\224\185\129\224\184\170\224\184\135",
		["dark"] = "\224\184\161\224\184\183\224\184\148"
	})[p709] or "\224\184\129\224\184\165\224\184\178\224\184\135") or string.upper(v_u_1.DummyElement(p709) or "neutral")
end
v_u_1.Recipes = {
	{
		["id"] = "rice",
		["name"] = "MOON RICE",
		["cost"] = 4,
		["text"] = "+2% HP",
		["stats"] = nil,
		["stats"] = {
			["hp"] = 0.02
		}
	},
	{
		["id"] = "soup",
		["name"] = "HUNTER\'S BROTH",
		["cost"] = 7,
		["text"] = "+3% ATK",
		["stats"] = nil,
		["stats"] = {
			["atk"] = 0.03
		}
	},
	{
		["id"] = "feast",
		["name"] = "SOVEREIGN FEAST",
		["cost"] = 15,
		["text"] = "+5% HP / ATK",
		["stats"] = nil,
		["stats"] = {
			["hp"] = 0.05,
			["atk"] = 0.05
		}
	},
	{
		["id"] = "crystal",
		["name"] = "CRYSTAL RICE",
		["cost"] = 60,
		["text"] = "+5% BATTLE GEMS",
		["stats"] = nil,
		["gemPct"] = 5,
		["stats"] = {}
	},
	{
		["id"] = "royal",
		["name"] = "STARLIGHT FEAST",
		["cost"] = 300,
		["text"] = "+13% BATTLE GEMS / +8% HP & ATK / +5% SPD",
		["stats"] = nil,
		["gemPct"] = 13,
		["stats"] = {
			["hp"] = 0.08,
			["atk"] = 0.08,
			["spd"] = 0.05
		}
	}
}
v_u_1.RecipeById = {}
for _, v711 in ipairs(v_u_1.Recipes) do
	v_u_1.RecipeById[v711.id] = v711
end
require(script.Parent.GemPreview)(v_u_1)
function v_u_1.ActiveDish(p712, p713) -- name: ActiveDish
	-- upvalues: (copy) v_u_1
	local v714 = p712.food
	return v714 and (p713 < v714.untilAt and v_u_1.RecipeById[v714.id]) or nil
end
v_u_1.Missions = {
	{
		["id"] = "waves",
		["name"] = "CLEAR 15 WAVES",
		["need"] = 15,
		["reward"] = 500
	},
	{
		["id"] = "kills",
		["name"] = "DEFEAT 50 ENEMIES",
		["need"] = 50,
		["reward"] = 500
	},
	{
		["id"] = "specials",
		["name"] = "USE 10 SPECIALS",
		["need"] = 10,
		["reward"] = 500
	},
	{
		["id"] = "bosses",
		["name"] = "DEFEAT 2 BOSSES",
		["need"] = 2,
		["reward"] = 500
	},
	{
		["id"] = "summons",
		["name"] = "SUMMON 5 TIMES",
		["need"] = 5,
		["reward"] = 500
	}
}
v_u_1.Settings = {
	["petAutoLock"] = true,
	["secretAuto"] = false,
	["secretSkip"] = false,
	["duels"] = true,
	["auto"] = true,
	["rushAuto"] = true,
	["speed"] = 1,
	["fx"] = true,
	["shake"] = true,
	["nums"] = true,
	["flash"] = true,
	["cutin"] = true,
	["sfx"] = true,
	["music"] = true,
	["ambience"] = true,
	["ambienceVolume"] = 3,
	["waveReset"] = 0,
	["musicVolume"] = 5,
	["sfxVolume"] = 8,
	["skipSummon"] = false
}
function v_u_1.DeepCopy(p715) -- name: DeepCopy
	-- upvalues: (copy) v_u_1
	if type(p715) ~= "table" then
		return p715
	end
	local v716 = {}
	for v717, v718 in pairs(p715) do
		v716[v717] = v_u_1.DeepCopy(v718)
	end
	return v716
end
v_u_1.ScrollXP = {
	["s"] = 300,
	["m"] = 1500,
	["l"] = 6000
}
function v_u_1.ScrollCount(p719, p720, p721, p722) -- name: ScrollCount
	-- upvalues: (copy) v_u_1
	local v723 = -(p719.xp or 0)
	for v724 = p719.level, v_u_1.LevelCap(p722, p719) - 1 do
		v723 = v723 + v_u_1.CharacterNeed(v724)
	end
	local v725 = v723 / v_u_1.ScrollXP[p720]
	local v726 = math.ceil(v725)
	local v727 = math.min(10, p721)
	return math.clamp(v726, 0, v727)
end
function v_u_1.DisplayHunterLevel(p728, p729, p730) -- name: DisplayHunterLevel
	local v731
	if p729 then
		v731 = p729.loadout
	else
		v731 = p729
	end
	if p729 and (p729.ownerId and p729.ownerId ~= p728.userId) then
		if v731 then
			v731 = v731.level
		end
		return v731
	end
	local v732 = p728.heroes[p730] or v731
	if v732 then
		v732 = v732.level
	end
	return v732
end
function v_u_1.CharacterNeed(p733) -- name: CharacterNeed
	return 50 + p733 * 32
end
function v_u_1.PlayerNeed(p734) -- name: PlayerNeed
	return 100 + p734 * 50
end
function v_u_1.Grade(p735) -- name: Grade
	return p735 >= 1 and "X" or (p735 >= 0.9 and "S" or (p735 >= 0.7 and "A" or (p735 >= 0.45 and "B" or (p735 >= 0.2 and "C" or "D"))))
end
v_u_1.ElementMult = v2.ElementMult
function v_u_1.Counter(p736) -- name: Counter
	return ({
		["fire"] = "water",
		["water"] = "nature",
		["nature"] = "fire",
		["light"] = "dark",
		["dark"] = "light"
	})[p736]
end
v_u_1.TeamUps = require(script.Parent.TeamUps)
v_u_1.Tutorial = require(script.Parent.TutorialRules)
v_u_1.PetSkins = require(script.Parent.PetSkins)
local v_u_737 = {
	["reader"] = {
		["hp"] = 0.25,
		["atk"] = 0.18,
		["spd"] = 0.1,
		["en"] = 0.1
	},
	["healer"] = {
		["hp"] = 0.75,
		["atk"] = 0.28,
		["spd"] = 0.26
	},
	["karaka"] = {
		["hp"] = 0.12
	},
	["waveborn"] = {
		["hp"] = 0.04
	},
	["beast"] = {
		["atk"] = -0.04
	},
	["hansoo"] = {
		["atk"] = -0.04
	},
	["white"] = {
		["atk"] = -0.04
	}
}
local v_u_738 = {
	["sage"] = {
		["atk"] = 0.37,
		["hp"] = 0.25,
		["sp"] = 0.32,
		["spd"] = 0.13,
		["playerAtkScale"] = 0.95
	},
	["enryu"] = {
		["atk"] = 0.27,
		["hp"] = 0.22,
		["sp"] = 0.24,
		["spd"] = 0.1,
		["playerAtkScale"] = 0.9
	}
}
local function v_u_746(p739, p740, p741, p742) -- name: statValue
	if p739 and (p739.elementRelic and p739.r == 5) then
		local v743 = p739.rollStats[p740]
		if v743 and (v743[2] > v743[1] and (v743[1] <= p741 and p741 < v743[2])) then
			p741 = p741 + v743[1] * 0.1 * ((v743[2] - p741) / (v743[2] - v743[1]))
		end
	end
	local v744 = p740 == "hp" and p739 and (p739.baseGearHP or 0) or 0
	local v745
	if p739 then
		if p739.scales and p739.scales[p740] then
			v745 = p739.scales[p740]
		else
			v745 = p740 == "hp" and p739.hpScale or (p739.statScale or 1)
		end
	else
		v745 = 1
	end
	return (v744 + p741 * v745) * (1 + 0.1 * (p742 or 0))
end
function v_u_1.GearStatValue(p747, p748, p749, p750) -- name: GearStatValue
	-- upvalues: (copy) v_u_746, (copy) v_u_1
	return v_u_746(v_u_1.GearById[p747.def], p748, p749 or p747.stats[p748], p750 or p747.level)
end
function v_u_1.GearMultiplier(p751, p752, p753) -- name: GearMultiplier
	-- upvalues: (copy) v_u_1
	local v754 = p751.stats
	if v754 then
		v754 = p751.stats[p753]
	end
	if v754 and v754 ~= 0 then
		return v_u_1.GearStatValue(p751, p753, v754, p752) / v754
	end
	local v755 = v_u_1.GearById[p751.def]
	local v756
	if v755 then
		if v755.scales and v755.scales[p753] then
			v756 = v755.scales[p753]
		else
			v756 = p753 == "hp" and v755.hpScale or (v755.statScale or 1)
		end
	else
		v756 = 1
	end
	return v756 * (1 + 0.1 * (p752 or (p751.level or 0)))
end
function v_u_1.GearValues(p757, p758) -- name: GearValues
	-- upvalues: (copy) v_u_1, (copy) v_u_746
	local v759 = v_u_1.GearById[p757.def]
	local v760 = {}
	for v761, v762 in pairs(p757.stats) do
		v760[v761] = v_u_746(v759, v761, v762, p758 or p757.level)
	end
	return v760
end
local v_u_763 = {
	{
		["startHP"] = 0.9,
		["startATK"] = 0.85,
		["hp"] = 0.32,
		["atk"] = 0.28
	},
	{
		["startHP"] = 1.0044,
		["startATK"] = 0.9288,
		["hp"] = 0.525,
		["atk"] = 0.4625
	},
	{
		["startHP"] = 0.94,
		["startATK"] = 1.45,
		["hp"] = 0.54,
		["atk"] = 1.45
	}
}
local v_u_764 = {
	["tank"] = 0.875,
	["support"] = 0.95,
	["healer"] = 0.9,
	["ranged"] = 1.035
}
local v_u_765 = {
	["healer"] = {
		["hp"] = 0.18,
		["atk"] = 0.02,
		["spd"] = 0.04
	},
	["squire"] = {
		["hp"] = -0.06
	},
	["blade"] = {
		["atk"] = -0.08
	},
	["shadow"] = {
		["atk"] = 0.12
	},
	["jooheon"] = {
		["atk"] = 0.16
	}
}
local v_u_766 = {
	["goo"] = {
		["at60"] = 0.921875,
		["hp"] = 1.3,
		["atk"] = 1.66,
		["sp"] = 0.2,
		["spd"] = 0.22,
		["en"] = 0.3
	},
	["thomas"] = {
		["at60"] = 1,
		["hp"] = 1.51,
		["atk"] = 1.72,
		["sp"] = 0.12,
		["spd"] = 0.18,
		["en"] = 0.22
	}
}
function v_u_1.HeroStats(p767, p768, p769, p770, p771) -- name: HeroStats
	-- upvalues: (copy) v_u_1, (copy) v_u_738, (copy) v_u_763, (copy) v_u_161, (copy) v_u_764, (copy) v_u_766, (copy) v_u_765, (copy) v_u_737, (copy) v_u_746
	local v772 = v_u_1.Heroes[p768]
	local v773 = p767.heroes[p768]
	if not (v772 and v773) then
		return nil
	end
	local v774 = p770 or v_u_1.Rarity[v772.r]
	local v775 = v_u_1.Roles[(p771 or p770) and p768 == "gun" and "fighter" or v772.role]
	local v776 = v773.level or 1
	local v777 = v_u_1.LevelCap
	local v778 = math.clamp(v776, 1, v777(p768, v773))
	if v772.r == 6 then
		v778 = not (p770 or p771) and 80 or v778
		if v773.awake then
			v773 = table.clone(v773)
			v773.awake = false
		end
	end
	local v779 = ((v778 - 1) * 0.08 + 1) * (1 + 0.08 * (v773.grade or 0)) * (v773.awake and 1.2 or 1)
	local v780 = {
		["hp"] = nil,
		["atk"] = nil,
		["crit"] = 0.05,
		["critMult"] = 1.5,
		["spd"] = 0,
		["en"] = 0,
		["sp"] = 0,
		["ls"] = 0,
		["dr"] = 0,
		["dodge"] = 0,
		["hp"] = v774.hp * v775.hp * v779,
		["atk"] = v774.atk * v775.atk * v779
	}
	if not p770 and v772.r == 4 then
		v780.sp = v780.sp + 0.05
	end
	local v781 = not p770
	if v781 then
		if v772.r == 5 then
			v781 = v_u_738[p768]
		else
			v781 = false
		end
	end
	if v781 then
		v780.atk = v780.atk * (1 + v781.atk)
		v780.hp = v780.hp * (1 + v781.hp)
		v780.sp = v780.sp + v781.sp
		v780.spd = v780.spd + v781.spd
	end
	local v782 = not p771
	if v782 then
		v782 = not p770
	end
	if v782 and (v772.ud1Passive and v772.ud1Scale) then
		local v783 = v772.ud1Scale
		v780.hp = v780.hp * (v783.hp or 1)
		v780.atk = v780.atk * (v783.atk or 1)
		v780.spd = v780.spd + (v783.spd or 0)
		v780.sp = v780.sp + (v783.sp or 0)
	end
	local v784
	if v782 then
		v784 = v_u_763[v772.r]
	else
		v784 = v782
	end
	if v784 then
		local v785 = v780.hp
		local v786 = v784.startHP
		local v787 = v784.hp
		if v778 < 60 then
			local v788 = (v778 - 1) / 59
			v787 = (v786 + (5.72 * v787 - v786) * v788) / (1 + 0.08 * (v778 - 1))
		end
		v780.hp = v785 * v787
		local v789 = v780.atk
		local v790 = v784.startATK
		local v791 = v784.atk
		if v778 < 60 then
			local v792 = (v778 - 1) / 59
			v791 = (v790 + (5.72 * v791 - v790) * v792) / (1 + 0.08 * (v778 - 1))
		end
		v780.atk = v789 * v791
		if p768 == "healer" or p768 == "squire" then
			local v793 = v_u_161[v772.role] - 15
			local v794 = (v778 - 10) / 40
			v780.raidEnergy = 15 + v793 * math.clamp(v794, 0, 1)
		end
	elseif v782 and v772.r == 5 then
		v780.hp = v780.hp * 1.04
		v780.atk = v780.atk * 1.04
	end
	if v782 then
		if v772.r == 3 then
			local v795 = v780.hp
			local v796 = (v778 - 10) / 50
			v780.hp = v795 * ((math.clamp(v796, 0, 1) * 0.4 + 1) * 1.12)
			local v797 = v_u_764[v772.role] or v775.atk
			local v798 = v780.atk
			local v799 = v797 / v775.atk
			local v800 = (v778 - 30) / 50
			v780.atk = v798 * (v799 * (math.clamp(v800, 0, 1) * 0.043 + 1))
		elseif v772.r == 4 then
			local v801 = p768 == "gun" and 1 / v775.atk or (v772.role == "tank" and 1.36 or (v772.role == "support" and 1.19 or 1))
			v780.hp = v780.hp * 1.331
			v780.atk = v780.atk * (1.331 * v801)
			local v802 = v_u_766[p768]
			if v802 then
				local v803 = (v778 - 1) / 59
				local v804 = math.min(1, v803) * v802.at60
				local v805 = (v778 - 60) / 20
				local v806 = v804 + math.clamp(v805, 0, 1) * (1 - v802.at60)
				local v807 = v773.grade or 0
				local v808 = v806 * (1 - (5 - math.clamp(v807, 0, 5)) * 0.01)
				v780.hp = v780.hp * (1 + (v802.hp - 1) * v808)
				v780.atk = v780.atk * (1 + (v802.atk - 1) * v808)
				v780.sp = v780.sp + v802.sp * v808
				v780.spd = v780.spd + v802.spd * v808
				v780.en = v780.en + v802.en * v808
			end
		elseif v772.r == 5 then
			v780.hp = v780.hp * 1.4812
			v780.atk = v780.atk * 1.4812
		end
	end
	local v809 = v782 and v_u_765[p768] or v_u_737[p768]
	if v809 and (v778 > 30 and not p770) then
		local v810 = (v778 - 30) / 50
		v780.hp = v780.hp * (1 + (v809.hp or 0) * v810)
		v780.atk = v780.atk * (1 + (v809.atk or 0) * v810)
		v780.spd = v780.spd + (v809.spd or 0) * v810
		v780.en = v780.en + (v809.en or 0) * v810
	end
	local v811 = {
		["hp"] = 0,
		["atk"] = 0
	}
	local v812 = {}
	if v782 and p768 == "yurnet" then
		local v813 = v_u_1.Kit(p768, v773.awake).passiveStats
		v811.hp = v811.hp + (v813 and v813.hp or 0)
	end
	for _, v814 in ipairs(v773.gear or {}) do
		local v815 = p767.gear[v814]
		local v816
		if v815 then
			v816 = v_u_1.GearById[v815.def]
		else
			v816 = v815
		end
		if not v816 then
			continue
		end
		for v817, v818 in pairs(v815.stats) do
			v780[v817] = (v780[v817] or 0) + v_u_746(v816, v817, v818, v815.level)
		end
		if v816.pv == "lifesteal" then
			v780.ls = v780.ls + v_u_1.GearEffects[v816.r].lifesteal / 100
		end
		if not v816.set then
			break
		end
		v812[v816.set] = (v812[v816.set] or 0) + 1
	end
	if (v812.night or 0) >= 2 then
		v811.atk = v811.atk + 0.15
		v780.ls = v780.ls + 0.03
	end
	if (v812.dawn or 0) >= 2 then
		v811.hp = v811.hp + 0.08
		v780.sp = v780.sp + 0.05
	end
	local v819 = v_u_1.CrestById[v773.crest]
	if v819 then
		for v820, v821 in pairs(v819.stats) do
			if v820 == "hp" or v820 == "atk" then
				v811[v820] = v811[v820] + v821
			else
				v780[v820] = (v780[v820] or 0) + v821
			end
		end
	end
	local v822 = p767.pets[p767.petId]
	local v823
	if v822 then
		v823 = v_u_1.PetSkins.Equipped(p767, v822.def)
	else
		v823 = v822
	end
	if v823 then
		local v824 = v_u_1.PetSkins.Tiers[v823.tier].bonus
		v811.hp = v811.hp + v824
		v811.atk = v811.atk + v824
	end
	local v825 = v_u_1.PetDef(v822)
	if v825 and v825.winter then
		for v826, v827 in pairs(v_u_1.Winter.petStats(v822)) do
			if v826 == "hp" or v826 == "atk" then
				v811[v826] = v811[v826] + v827
			else
				v780[v826] = (v780[v826] or 0) + v827
			end
		end
	elseif v825 and v825.rift then
		for v828, v829 in pairs(require(script.Parent.UD1TrialPet).stats(v825.rift, v822.stars, v822.shiny, v822.q)) do
			if v828 == "hp" or v828 == "atk" then
				v811[v828] = v811[v828] + v829
			else
				v780[v828] = (v780[v828] or 0) + v829
			end
		end
	elseif v825 then
		local v830 = (v822.value or v825.lo) * (1 + 0.1 * (v822.stars or 0)) * (v822.shiny and 1.1 or 1)
		if v825.stat == "hp" or v825.stat == "atk" then
			local v831 = v825.stat
			v811[v831] = v811[v831] + v830
		else
			v780[v825.stat] = (v780[v825.stat] or 0) + v830
		end
	end
	local v832 = v773.bond or 1
	if v832 >= 5 then
		v811.hp = v811.hp + 0.05
		v811.atk = v811.atk + 0.05
	end
	if v832 >= 10 then
		v811.hp = v811.hp + 0.05
		v811.atk = v811.atk + 0.05
		v780.en = v780.en + 0.03
	end
	local v833 = v_u_1.ActiveDish(p767, p767.now or os.time())
	if v833 then
		for v834, v835 in pairs(v833.stats) do
			if v834 == "spd" then
				v780.spd = v780.spd + v835
			else
				v811[v834] = v811[v834] + v835
			end
		end
	end
	if p769 == nil and (p767.teams and p767.teams[p767.teamSlot]) then
		p769 = v_u_1.ResolvePreset(p767, p767.teams[p767.teamSlot])[p768]
	end
	if p769 then
		for v836, v837 in pairs(p769.stats) do
			if v836 == "hp" or v836 == "atk" then
				v811[v836] = v811[v836] + v837
			else
				v780[v836] = v780[v836] + v837
			end
		end
	end
	v780.hp = v780.hp * (1 + v811.hp)
	v780.atk = v780.atk * (1 + v811.atk)
	if v782 and (v781 and v781.playerAtkScale) then
		v780.atk = v780.atk * v781.playerAtkScale
	end
	local v838
	if v782 then
		v838 = v_u_1.HunterEffects[v772.r]
	else
		v838 = v782
	end
	local v839 = v838 and (v838.skill or 1) or 1
	if v838 then
		v780.normalRate = v838.normal
		v780.skillRate = v839
	end
	if v782 and (v772.ud1Scale and v772.ud1Scale.normal) then
		v780.normalRate = (v780.normalRate or 1) * v772.ud1Scale.normal
	end
	if p768 == "blade" then
		v780.crit = v780.crit + 0.15 * v839
	elseif p768 == "squire" then
		v780.dr = v780.dr + 0.15 * v839
	elseif p768 == "beast" then
		v780.ls = v780.ls + 0.05 * v839
		if v782 then
			v780.dr = v780.dr + (v773.awake and 0.12 or 0.08)
		end
	elseif p768 == "bulwark" then
		v780.dr = v780.dr + 0.1 * v839
	elseif p768 == "bloodwing" then
		v780.ls = v780.ls + 0.08 * v839
	end
	local v840
	if v782 then
		v840 = p768 == "endorsi" and true or p768 == "ran"
	else
		v840 = v782
	end
	local v841 = v782 and (v773.awake and v_u_1.AwakenedKits[p768])
	if v841 then
		v841 = v_u_1.AwakenedKits[p768].passiveStats
	end
	for v842, v843 in pairs(v840 and {} or not v782 and v772.npcPassiveStats or (v841 or (v772.passiveStats or {}))) do
		if v780[v842] == nil or (v842 == "hp" or v842 == "atk") then
			continue
		end
		v780[v842] = v780[v842] + v843 * v839
	end
	local v844 = 0
	local v845 = 0
	for v846, v847 in pairs({
		["crit"] = 0.6,
		["critMult"] = 3,
		["spd"] = 0.6,
		["en"] = 0.6,
		["ls"] = 0.15,
		["dr"] = 0.75,
		["dodge"] = 0.4
	}) do
		local v848 = (v780[v846] or 0) - v847
		local v849 = math.max(0, v848)
		if v846 == "ls" or (v846 == "dr" or v846 == "dodge") then
			v844 = v844 + v849 * 0.1
		else
			v845 = v845 + v849 * 0.1
		end
		local v850 = v780[v846] or 0
		v780[v846] = math.min(v850, v847)
	end
	if v782 and v772.ud1Passive then
		require(script.Parent.UD1Passives).Stats(v780, v772.ud1Passive, v773.awake)
	end
	local v851 = v780.hp * (math.min(0.1, v844) + 1) + 0.5
	v780.hp = math.floor(v851)
	local v852 = v780.atk * (math.min(0.1, v845) + 1) + 0.5
	v780.atk = math.floor(v852)
	v780.interval = v772.interval / (1 + v780.spd)
	local v853 = v780.hp * 0.3 + v780.atk * 6 * (1 + v780.crit * (v780.critMult - 1)) * (1 + v780.spd) * (1 + v780.sp * 0.3)
	v780.power = math.floor(v853)
	return v780
end
function v_u_1.HunterDisplayStats(p854, p855, p856) -- name: HunterDisplayStats
	-- upvalues: (copy) v_u_1
	local v857 = p854.teams and (p854.teams[p856 or p854.teamSlot] or {}) or {}
	local v858 = table.find(v857, p855) ~= nil
	local v859
	if v858 then
		v859 = v_u_1.ResolvePreset(p854, v857, p856)[p855] or false
	else
		v859 = false
	end
	local v860 = v_u_1.HeroStats(p854, p855, v859)
	if not (v858 and v860) then
		return v860
	end
	if table.find(v857, "reader") then
		local v861 = v860.dr + v_u_1.Aura("reader")
		v860.dr = math.min(0.75, v861)
	end
	if table.find(v857, "arbiter") then
		local v862 = v860.dr + v_u_1.Aura("arbiter")
		v860.dr = math.min(0.75, v862)
	end
	if table.find(v857, "strategist") then
		local v863 = v_u_1.Aura("strategist")
		v860.interval = v860.interval / (1 + v863)
		v860.en = v860.en + v863
	end
	if table.find(v857, "endorsi") and p854.heroes.endorsi then
		local v864, v865 = v_u_1.EndorsiAura(p854.heroes.endorsi.awake)
		v860.interval = v860.interval / (1 + v864)
		v860.en = v860.en + v865
	end
	return v860
end
function v_u_1.Formation(p866, p867) -- name: Formation
	local v868 = p866.teams[p867] or {}
	local v869 = p866.teamPositions and p866.teamPositions[tostring(p867)] or {}
	local v870 = {}
	local v871 = {}
	for _, v872 in ipairs(v868) do
		local v873 = v869[v872]
		if type(v873) ~= "number" or (v873 % 1 ~= 0 or (v873 < 1 or (v873 > 4 or v870[v873]))) then
			continue
		end
		v870[v873] = v872
		v871[v872] = v873
	end
	for _, v874 in ipairs(v868) do
		if v871[v874] then
			continue
		end
		if v870[1] then
			if v870[2] then
				if v870[3] then
					if v870[4] then
						continue
					end
					v870[4] = v874
					v871[v874] = 4
				else
					v870[3] = v874
					v871[v874] = 3
				end
			else
				v870[2] = v874
				v871[v874] = 2
			end
		else
			v870[1] = v874
			v871[v874] = 1
		end
	end
	return v870, v871
end
function v_u_1.SetFormation(p875, p876, p877) -- name: SetFormation
	local v878 = {}
	local v879 = {}
	local v880 = p877[1]
	if v880 then
		table.insert(v878, v880)
		v879[v880] = 1
	end
	local v881 = p877[2]
	if v881 then
		table.insert(v878, v881)
		v879[v881] = 2
	end
	local v882 = p877[3]
	if v882 then
		table.insert(v878, v882)
		v879[v882] = 3
	end
	local v883 = p877[4]
	if v883 then
		table.insert(v878, v883)
		v879[v883] = 4
	end
	p875.teams[p876] = v878
	p875.teamPositions = p875.teamPositions or {}
	p875.teamPositions[tostring(p876)] = v879
end
function v_u_1.TeamPower(p884, p885) -- name: TeamPower
	-- upvalues: (copy) v_u_1
	local v886 = p885 or p884.teams[p884.teamSlot]
	local v887 = v_u_1.ResolvePreset(p884, v886)
	local v888 = 0
	for _, v889 in ipairs(v886) do
		local v890 = v_u_1.HeroStats(p884, v889, v887[v889] or false)
		if not v890 then
			continue
		end
		v888 = v888 + v890.power
	end
	return v888
end
local v_u_891 = require(script.Parent.AutoGear)
function v_u_1.SuggestLoadout(p892, p893, p894) -- name: SuggestLoadout
	-- upvalues: (copy) v_u_1, (copy) v_u_891
	local v895 = v_u_1.PresetView(p892, p893)
	local v896 = v895.teams[p893]
	local v897 = v_u_1.TeamPower(v895, v896)
	local v898 = table.clone(v896)
	local v899 = true
	local v900
	if p894 == "gear" then
		v900 = v898
	else
		local v901 = {}
		for _, v902 in ipairs(v_u_1.HeroOrder) do
			if not v_u_1.IsHeroEnabled(v902) or (not v895.heroes[v902] or v_u_1.Expeditions.Away(v895, v902)) then
				continue
			end
			local v903 = {
				["key"] = v902,
				["power"] = v_u_1.HeroStats(v895, v902, false).power
			}
			table.insert(v901, v903)
		end
		table.sort(v901, function(p904, p905)
			local v906
			if p904.power > p905.power then
				v906 = true
			elseif p904.power == p905.power then
				v906 = p904.key < p905.key
			else
				v906 = false
			end
			return v906
		end)
		local v907 = #v901
		v900 = {}
		for v908 = 1, math.min(4, v907) do
			v900[v908] = v901[v908].key
		end
		for _, v909 in ipairs(v898) do
			if not v_u_1.Expeditions.Away(v895, v909) then
				continue
			end
			v899 = false
		end
		if v899 and (#v900 <= #v898 and v897 >= v_u_1.TeamPower(v895, v900)) then
			v900 = v898
		end
		local v910 = v_u_1.TeamPower(v895, v900)
		for v911 = 1, #v900 do
			local v912 = v900[v911]
			for _, v913 in ipairs(v901) do
				if table.find(v900, v913.key) then
					continue
				end
				local v914 = v900[v911]
				v900[v911] = v913.key
				local v915 = v_u_1.TeamPower(v895, v900)
				if v910 < v915 then
					v912 = v913.key
				else
					v915 = v910
				end
				v900[v911] = v914
				v910 = v915
			end
			v900[v911] = v912
		end
	end
	local v916, v917 = v_u_891(v_u_1, v895, v900, p894)
	local v918, v919
	if p894 == "both" and (v899 and (#v900 == #v896 and v_u_1.ComboTeamKey(v900) ~= v_u_1.ComboTeamKey(v896))) then
		v918, v919 = v_u_891(v_u_1, v895, v896, p894)
		if v917 <= v919 then
			v900 = table.clone(v896)
		else
			v919 = v917
			v918 = v916
		end
	else
		v919 = v917
		v918 = v916
	end
	return v900, v918, v919, v897
end
function v_u_1.NextInfiniteWave(p920, p921) -- name: NextInfiniteWave
	local v922 = p920.waveReset or 0
	return v922 > 0 and v922 <= p921 and 1 or p921 + 1
end
require(script.Parent.StoryRules).Apply(v_u_1)
require(script.Parent.LegacyKits).Apply(v_u_1)
require(script.Parent.RosterExpansion).Apply(v_u_1)
require(script.Parent.HunterExpansion30).Apply(v_u_1)
require(script.Parent.CircuitRoster).Apply(v_u_1)
v_u_1.Heroes.beast.role = "tank"
v_u_1.Heroes.endorsi.role = "support"
v_u_1.Heroes.minbyung.element = "water"
v_u_1.Heroes.chloe.element = "light"
v_u_1.Heroes.urek.element = "water"
v_u_1.Heroes.jooheon.role = "ranged"
v_u_1.Heroes.jooheon.element = "nature"
v_u_1.Heroes.cheon.role = "tank"
v_u_1.Heroes.cheon.element = "fire"
v_u_1.Heroes.ran.role = "fighter"
v_u_1.Assets.RosterFX_C = "rbxassetid://101538551914839"
v_u_1.Assets.RosterFX_D = "rbxassetid://105375306630557"
function v_u_1.BossKey(p923, p924) -- name: BossKey
	-- upvalues: (copy) v_u_1
	if p923 == "raid" and (type(p924) == "string" and v_u_1.RaidBosses[p924]) then
		return "raid/" .. p924
	end
	if p923 == "element" and (type(p924) == "string" and v_u_1.ElementBosses[p924]) then
		return "element/" .. p924
	end
	if p923 == "guild" and (type(p924) == "number" and v_u_1.GuildTiers[p924]) then
		return "guild/" .. p924
	end
	if p923 == "world" and p924 == "world" then
		return "world"
	end
end
function v_u_1.BossTarget(p925) -- name: BossTarget
	if p925.mode == "raid" then
		return p925.raidHero or "shadow"
	end
	if p925.mode == "element" then
		return p925.element
	end
	if p925.mode == "guild" then
		return p925.diff or 1
	end
	if p925.mode == "world" then
		return "world"
	end
end
function v_u_1.RaidTeamPending(p926, p927, p928) -- name: RaidTeamPending
	-- upvalues: (copy) v_u_1
	local v929 = v_u_1.BossKey(p927, p928)
	if not v929 or p926.entitlements and p926.entitlements.team5 ~= nil or v_u_1.CanPreset(p926, 6) then
		return false
	end
	local v930 = p926.bossTeams
	local v931
	if type(v930) == "table" then
		v931 = p926.bossTeams[v929]
	else
		v931 = false
	end
	local v932
	if v931 == 6 then
		v932 = true
	elseif v931 and v931 ~= 0 then
		v932 = false
	else
		v932 = p926.teamSlot == 6
	end
	return v932
end
function v_u_1.BossSlot(p933, p934, p935) -- name: BossSlot
	-- upvalues: (copy) v_u_1
	local v936 = v_u_1.BossKey(p934, p935)
	if v936 then
		local v937 = p933.bossTeams
		if type(v937) == "table" then
			v936 = p933.bossTeams[v936]
		else
			v936 = false
		end
	end
	return not v_u_1.CanPreset(p933, v936) and 0 or v936
end
function v_u_1.BossView(p938, p939, p940) -- name: BossView
	-- upvalues: (copy) v_u_1
	local v941 = v_u_1.BossSlot(p938, p939, p940)
	if v941 == 0 or v941 == p938.teamSlot then
		return p938
	else
		return v_u_1.PresetView(p938, v941)
	end
end
function v_u_1.ValidateTeam(p942, p943, p944) -- name: ValidateTeam
	-- upvalues: (copy) v_u_1
	if p942.teamSlot == 6 and not v_u_1.CanPreset(p942, 6) then
		return false, "TEAM SLOT 5 PASS REQUIRED"
	end
	local v945 = p942.teams
	if v945 then
		v945 = p942.teams[p942.teamSlot]
	end
	if type(v945) ~= "table" or #v945 < 1 then
		return false, "YOUR TEAM IS EMPTY / EQUIP A HUNTER"
	end
	if #v945 > 4 then
		return false, "UP TO FOUR HUNTERS MAY ENTER"
	end
	local v946 = {}
	for _, v947 in ipairs(v945) do
		if not v_u_1.IsHeroEnabled(v947) or (not p942.heroes[v947] or v946[v947]) then
			return false, "SELECT AN OWNED AVAILABLE HUNTER"
		end
		v946[v947] = true
		if v_u_1.Expeditions.Away(p942, v947) then
			return false, "A HUNTER ON THIS TEAM IS AWAY ON EXPEDITION"
		end
		if p943 ~= "element" or v_u_1.HasElement(v_u_1.Heroes[v947], v_u_1.Counter(p944)) then
			continue
		end
		return false, "EVERY HUNTER MUST USE " .. string.upper(v_u_1.Counter(p944))
	end
	return true
end
function v_u_1.TokenWeek(p948) -- name: TokenWeek
	local v949 = (p948 + 259200) / 604800
	return math.floor(v949)
end
function v_u_1.TokenRemaining(p950, p951, p952, p953) -- name: TokenRemaining
	-- upvalues: (copy) v_u_1
	local v954 = p950.tokenStock
	local v955 = v954 and v954.week == v_u_1.TokenWeek(p953) and (v954[p951 .. "/" .. p952.id] or 0) or 0
	local v956 = p952.weekly - v955
	return math.max(0, v956)
end
v_u_1.ArenaShop = {
	{
		["id"] = "gems",
		["name"] = "1,000 GEMS",
		["cost"] = 30,
		["weekly"] = 3,
		["field"] = "gems",
		["amount"] = 1000
	},
	{
		["id"] = "scroll_l",
		["name"] = "LARGE XP SCROLL",
		["cost"] = 20,
		["weekly"] = 3,
		["field"] = "scrolls",
		["amount"] = 1
	},
	{
		["id"] = "crest",
		["name"] = "50 CREST TOKENS",
		["cost"] = 40,
		["weekly"] = 3,
		["field"] = "crestTokens",
		["amount"] = 50
	},
	{
		["id"] = "egg",
		["name"] = "PET EGG",
		["cost"] = 40,
		["weekly"] = 3,
		["field"] = "egg",
		["amount"] = 1
	},
	{
		["id"] = "mythic",
		["name"] = "MYTHIC TOKEN",
		["cost"] = 300,
		["weekly"] = 1,
		["field"] = "mythicTokens",
		["amount"] = 1
	}
}
local v957 = v_u_1.GuildShop
table.insert(v957, {
	["id"] = "scroll_l",
	["name"] = "LARGE XP SCROLL",
	["cost"] = 10,
	["weekly"] = 3,
	["field"] = "scrolls",
	["amount"] = 1
})
local v958 = v_u_1.GuildShop
table.insert(v958, {
	["id"] = "bag",
	["name"] = "GUILD LOOT BAG",
	["cost"] = 60,
	["weekly"] = 1,
	["field"] = "guildLootBags",
	["amount"] = 1
})
local v959 = v_u_1.GuildShop
table.insert(v959, {
	["id"] = "mythic",
	["name"] = "MYTHIC TOKEN",
	["cost"] = 150,
	["weekly"] = 1,
	["field"] = "mythicTokens",
	["amount"] = 1
})
v_u_1.Settings.autoBond = false
function v_u_1.BondTarget(p960, p961) -- name: BondTarget
	-- upvalues: (copy) v_u_1
	local v962 = p961 or (p960.teams[p960.teamSlot] or {})
	local v963 = table.find(v962, p960.bondFocus)
	if not (v963 or p960.settings.autoBond) then
		return nil
	end
	for v964 = 0, #v962 - 1 do
		local v965 = v962[((v963 or 1) - 1 + v964) % #v962 + 1]
		local v966 = p960.heroes[v965]
		if v966 and ((v966.bond or 1) < 10 and v_u_1.IsHeroEnabled(v965)) then
			return v965
		end
		if p960.settings.autoBond then
			continue
		end
	end
	return nil
end
v_u_1.Settings.storyAuto = "follow"
v_u_1.Settings.revivePrompt = false
v_u_1.Settings.showMythicPulls = false
function v_u_1.CanRescue(p967, p968) -- name: CanRescue
	local v969
	if p967.settings.revivePrompt == true then
		local v970 = p967.reviveDay
		local v971 = p968 / 86400
		v969 = v970 ~= math.floor(v971)
	else
		v969 = false
	end
	return v969
end
v_u_1.Settings.afkResume = true
v_u_1.Settings.dataSaver = false
v_u_1.Settings.hideAutoGrid = false
v_u_1.Settings.autoRareReveal = true
v_u_1.Settings.stopAutoMythic = false
v_u_1.Settings.stopAutoSecret = false
v_u_1.Settings.showDivinePulls = true
v_u_1.Settings.stopAutoDivine = true
function v_u_1.HideAutoResults(p972) -- name: HideAutoResults
	-- upvalues: (copy) v_u_1
	local v973 = v_u_1.HasPass(p972, "autoskip")
	if v973 then
		v973 = p972.settings.hideAutoGrid == true
	end
	return v973
end
v_u_1.Settings.afkRejoin = true
local function v984(p974, p975, p976, p977) -- name: questSet
	-- upvalues: (copy) v_u_1
	local v978 = {
		["bonus"] = p976,
		["egg"] = p977,
		["rows"] = {}
	}
	for v979, v980 in ipairs(v_u_1.Missions) do
		local v981 = p974[v979]
		local v982 = v978.rows
		local v983 = {
			["id"] = v980.id,
			["need"] = v981,
			["name"] = v980.name:gsub("%d+", tostring(v981), 1),
			["reward"] = p975
		}
		table.insert(v982, v983)
	end
	return v978
end
v_u_1.PersonalQuests = {
	["daily"] = {
		["rows"] = nil,
		["bonus"] = 500,
		["egg"] = "egg",
		["rows"] = v_u_1.Missions
	},
	["weekly"] = v984({
		350,
		1500,
		300,
		50,
		35
	}, 1000, 1500, "egg"),
	["monthly"] = v984({
		1800,
		7500,
		1500,
		250,
		150
	}, 3000, 5000, "beastEgg")
}
function v_u_1.QuestWindow(p985, p986) -- name: QuestWindow
	if p985 == "daily" then
		local v987 = p986 / 86400
		local v988 = math.floor(v987)
		return v988, (v988 + 1) * 86400
	end
	if p985 == "weekly" then
		local v989 = p986 / 604800
		local v990 = math.floor(v989)
		return v990, (v990 + 1) * 604800
	end
	if p985 == "monthly" then
		local v991 = os.date("!*t", p986)
		local v992 = v991.month % 12 + 1
		return v991.year * 100 + v991.month, DateTime.fromUniversalTime(v991.year + (v992 == 1 and 1 or 0), v992, 1).UnixTimestamp
	end
end
function v_u_1.QuestState(p993, p994) -- name: QuestState
	if p994 == "daily" then
		return p993.mission, p993.missionClaims, p993.day
	else
		local v995 = p993.questPeriods
		if v995 then
			v995 = p993.questPeriods[p994]
		end
		if v995 then
			return v995.count, v995.claimed, v995.id
		else
			return {}, {}, nil
		end
	end
end
v_u_1.Settings.raidAuto = false
v_u_1.RaidDifficulties = v_u_1.Raid.Difficulties
v_u_1.RaidDifficulty = v_u_1.Raid.Difficulty
require(script.Parent.AppearanceCatalog).Apply(v_u_1)
require(script.Parent.StoryAtlas).Apply(v_u_1)
require(script.Parent.WorldGear).Apply(v_u_1)
require(script.Parent.World3Gear).Apply(v_u_1)
for v996 = 19, 27 do
	local v997 = not v_u_1.StoryAtlas.byMap[v996]
	local v998 = "Story chapter already has gear: " .. v996
	assert(v997, v998)
	local v999 = {}
	for v1000 = 1, 4 do
		local v1001 = "chapter_" .. v996 .. "_" .. v1000
		local v1002 = v_u_1.GearById[v1001]
		local v1003 = assert(v1002, v1001)
		local v1004 = v1003.world3
		if v1004 then
			if v1003.storyChapter == v996 and v1003.r == v1000 then
				v1004 = v1000 ~= 1 and true or v1003.blue
			else
				v1004 = false
			end
		end
		assert(v1004, v1001)
		v999[v1000] = v1001
	end
	v_u_1.StoryAtlas.byMap[v996] = v999
end
for v1005, v1006 in ipairs({
	"122361008511792",
	"118728757502823",
	"86006372161307",
	"140276360148050"
}) do
	v_u_1.Assets["BossGear" .. v1005] = "rbxassetid://" .. v1006
end
for v1007, v1008 in ipairs({
	"rush_sand",
	"rush_sand_mythic",
	"rush_azure",
	"rush_azure_mythic",
	"rush_coral",
	"rush_coral_mythic",
	"rush_crater",
	"rush_crater_mythic",
	"rush_steam",
	"rush_steam_mythic",
	"rush_venom",
	"rush_venom_mythic",
	"rush_gale",
	"rush_gale_mythic",
	"rush_ink",
	"rush_ink_mythic",
	"rush_cinder",
	"rush_cinder_mythic",
	"rush_hydra",
	"rush_hydra_mythic",
	"flare_wrap",
	"flare_wrap_relic",
	"surf_guard",
	"surf_guard_relic",
	"briar_band",
	"briar_band_relic",
	"ray_seal",
	"ray_seal_relic",
	"dusk_knife",
	"dusk_knife_relic",
	"crypt_tag",
	"crypt_tag_relic",
	"vault_glove",
	"vault_glove_relic",
	"hollow_rod",
	"hollow_rod_relic",
	"pit_fangs",
	"pit_fangs_relic",
	"slag_fist",
	"vulcan_link",
	"vulcan_maul",
	"vulcan_coat",
	"night_blade",
	"chill_knife",
	"igris_badge",
	"igris_visor",
	"night_mantle",
	"oracle_rod",
	"kargalgan_bell",
	"kargalgan_scale",
	"sovereign_core",
	"eel_lens",
	"abyss_crown",
	"abyss_locket"
}) do
	if v_u_1.GearById[v1008] then
		local v1009 = v_u_1.GearById[v1008]
		v1009.icon = 299 + v1007
		v1009.tint = nil
		local v1010 = v_u_1.RaidGearBoss[v1009.id]
		if v1010 then
			v1009.affinity = v_u_1.Enemies[v_u_1.RaidBosses[v1010].enemy].element
		else
			if not v1009.eventOnly then
				continue
			end
			v1009.affinity = v_u_1.Enemies[6].element
		end
	else
		local v1011 = v_u_1.GearById[v1008 .. "_" .. 1]
		local v1012 = assert(v1011, v1008)
		v1012.icon = 299 + v1007
		v1012.tint = nil
		local v1013 = v_u_1.RaidGearBoss[v1012.id]
		if v1013 then
			v1012.affinity = v_u_1.Enemies[v_u_1.RaidBosses[v1013].enemy].element
		elseif v1012.eventOnly then
			v1012.affinity = v_u_1.Enemies[6].element
		end
		local v1014 = v_u_1.GearById[v1008 .. "_" .. 2]
		local v1015 = assert(v1014, v1008)
		v1015.icon = 299 + v1007
		v1015.tint = nil
		local v1016 = v_u_1.RaidGearBoss[v1015.id]
		if v1016 then
			v1015.affinity = v_u_1.Enemies[v_u_1.RaidBosses[v1016].enemy].element
		elseif v1015.eventOnly then
			v1015.affinity = v_u_1.Enemies[6].element
		end
		local v1017 = v_u_1.GearById[v1008 .. "_" .. 3]
		local v1018 = assert(v1017, v1008)
		v1018.icon = 299 + v1007
		v1018.tint = nil
		local v1019 = v_u_1.RaidGearBoss[v1018.id]
		if v1019 then
			v1018.affinity = v_u_1.Enemies[v_u_1.RaidBosses[v1019].enemy].element
		else
			if not v1018.eventOnly then
				continue
			end
			v1018.affinity = v_u_1.Enemies[6].element
		end
	end
end
local function v_u_1029(p1020, p1021) -- name: scale
	local v1022 = table.clone(p1020.stats)
	p1020.stats = v1022
	for _, v1023 in ipairs({ "hp", "atk" }) do
		local v1024 = v1022[v1023]
		if not v1024 then
			continue
		end
		local v1025 = {}
		local v1026 = v1024[1] * p1021
		local v1027 = math.round(v1026)
		local v1028 = v1024[2] * p1021
		__set_list(v1025, 1, {v1027, (math.round(v1028))})
		v1022[v1023] = v1025
	end
end
local function v1039(p1030, p1031, p1032, p1033, p1034) -- name: family
	-- upvalues: (copy) v_u_1, (copy) v_u_1029
	for v1035 = 1, 3 do
		local v1036 = v_u_1.GearById[p1030 .. "_" .. v1035]
		v_u_1029(v1036, p1031)
		if not p1032 then
			continue
		end
		local v1037 = v1036.stats
		v1037.crit = nil
		v1037.dr = nil
		v1037.en = nil
		v1037[p1032] = { p1033 * v1035, p1034 * v1035 }
		if v1035 ~= 3 or not v1037.hp then
			continue
		end
		v1037.en = { 0.04, 0.1 }
	end
	local v1038 = v_u_1.GearById[p1030 .. "_relic"] or v_u_1.GearById[p1030 .. "_mythic"]
	if v1038 then
		v_u_1029(v1038, p1031)
	end
end
v_u_1029(v_u_1.GearById["slag_fist" .. "_" .. 1], 1.08)
v_u_1029(v_u_1.GearById["slag_fist" .. "_" .. 2], 1.08)
v_u_1029(v_u_1.GearById["slag_fist" .. "_" .. 3], 1.08)
local v1040 = v_u_1.GearById.slag_fist_relic or v_u_1.GearById.slag_fist_mythic
if v1040 then
	v_u_1029(v1040, 1.08)
end
v1039("chill_knife", 1.06, "spd", 0.016, 0.032)
v_u_1029(v_u_1.GearById["oracle_rod" .. "_" .. 1], 1.1)
v_u_1029(v_u_1.GearById["oracle_rod" .. "_" .. 2], 1.1)
v_u_1029(v_u_1.GearById["oracle_rod" .. "_" .. 3], 1.1)
local v1041 = v_u_1.GearById.oracle_rod_relic or v_u_1.GearById.oracle_rod_mythic
if v1041 then
	v_u_1029(v1041, 1.1)
end
v1039("flare_wrap", 1.04, "spd", 0.014, 0.03)
v1039("surf_guard", 1.1, "dodge", 0.014, 0.028)
v_u_1029(v_u_1.GearById["briar_band" .. "_" .. 1], 1.16)
v_u_1029(v_u_1.GearById["briar_band" .. "_" .. 2], 1.16)
v_u_1029(v_u_1.GearById["briar_band" .. "_" .. 3], 1.16)
local v1042 = v_u_1.GearById.briar_band_relic or v_u_1.GearById.briar_band_mythic
if v1042 then
	v_u_1029(v1042, 1.16)
end
v_u_1029(v_u_1.GearById["ray_seal" .. "_" .. 1], 1.05)
v_u_1029(v_u_1.GearById["ray_seal" .. "_" .. 2], 1.05)
v_u_1029(v_u_1.GearById["ray_seal" .. "_" .. 3], 1.05)
local v1043 = v_u_1.GearById.ray_seal_relic or v_u_1.GearById.ray_seal_mythic
if v1043 then
	v_u_1029(v1043, 1.05)
end
v1039("dusk_knife", 1.09, "ls", 0.006, 0.013)
v1039("crypt_tag", 1.14, "dr", 0.015, 0.03)
v1039("vault_glove", 1.12, "crit", 0.012, 0.027)
v1039("hollow_rod", 1.16, "en", 0.025, 0.052)
v1039("pit_fangs", 1.22, "spd", 0.019, 0.036)
for v1044, v1045 in ipairs({
	"sand",
	"azure",
	"coral",
	"crater",
	"steam",
	"venom",
	"gale",
	"ink",
	"cinder",
	"hydra"
}) do
	local v1046 = "rush_" .. v1045
	local v1047 = 1 + 0.02 * v1044
	v_u_1029(v_u_1.GearById[v1046 .. "_" .. 1], v1047)
	v_u_1029(v_u_1.GearById[v1046 .. "_" .. 2], v1047)
	v_u_1029(v_u_1.GearById[v1046 .. "_" .. 3], v1047)
	local v1048 = v_u_1.GearById[v1046 .. "_relic"] or v_u_1.GearById[v1046 .. "_mythic"]
	if not v1048 then
		continue
	end
	v_u_1029(v1048, v1047)
end
local v1049 = v_u_1.GearById
v1049.surf_guard_relic.stats.en = nil
v1049.surf_guard_relic.stats.dodge = { 0.07, 0.12 }
v1049.briar_band_relic.stats.en = nil
v1049.briar_band_relic.stats.ls = { 0.025, 0.045 }
v1049.crypt_tag_relic.stats.dr = { 0.085, 0.13 }
v1049.hollow_rod_relic.stats.sp = { 0.12, 0.185 }
v1049.hollow_rod_relic.stats.spd = { 0.09, 0.155 }
v1049.dusk_knife_relic.stats.crit = nil
v1049.dusk_knife_relic.stats.sp = { 0.14, 0.23 }
v1049.pit_fangs_relic.stats.crit = { 0.095, 0.165 }
v1049.rush_azure_1.stats.crit = { 0.015, 0.035 }
v1049.rush_steam_mythic.stats.crit = { 0.105, 0.18 }
v1049.rush_steam_mythic.stats.sp = { 0.11, 0.175 }
v1049.rush_ink_mythic.stats.sp = { 0.145, 0.2 }
v1049.rush_ink_mythic.stats.spd = { 0.135, 0.195 }
v1049.rush_hydra_mythic.stats.en = { 0.155, 0.24 }
v1049.rush_hydra_mythic.stats.sp = { 0.205, 0.315 }
v1049.rush_cinder_mythic.stats.sp = { 0.18, 0.28 }
v1049.eel_lens.stats = {
	["hp"] = { 590, 780 },
	["atk"] = { 49, 72 },
	["sp"] = { 0.235, 0.35 }
}
v1049.eclipse_heart.stats = {
	["hp"] = { 585, 770 },
	["atk"] = { 50, 73 },
	["sp"] = { 0.215, 0.34 }
}
v_u_1.GuardianRollSize = 20000
v_u_1.Assets.GuildGear = "rbxassetid://121709481966832"
v_u_1.GuardianGear = {
	{
		{
			["id"] = "citadel_cuff",
			["name"] = "MOSSBOUND CUFF",
			["weight"] = 1600,
			["stats"] = nil,
			["pv"] = "regen",
			["passive"] = "ROOT MEND",
			["stats"] = {
				["hp"] = { 330, 460 },
				["dr"] = { 0.05, 0.095 },
				["en"] = { 0.06, 0.115 }
			}
		},
		{
			["id"] = "citadel_wall",
			["name"] = "RAMPART SHIELD",
			["first"] = 8,
			["weight"] = 350,
			["stats"] = nil,
			["pv"] = "shield",
			["passive"] = "STONE SKIN",
			["ability"] = "TOWER GUARD",
			["abilityKind"] = "shield",
			["stats"] = {
				["hp"] = { 510, 745 },
				["dr"] = { 0.085, 0.135 },
				["dodge"] = { 0.04, 0.085 }
			}
		},
		{
			["id"] = "citadel_keep",
			["name"] = "EVERGREEN KEEP",
			["weight"] = 50,
			["stats"] = nil,
			["pv"] = "undying",
			["passive"] = "LAST BASTION",
			["ability"] = "LIVING FORTRESS",
			["abilityKind"] = "shield",
			["stats"] = {
				["hp"] = { 710, 985 },
				["dr"] = { 0.105, 0.16 },
				["en"] = { 0.115, 0.19 },
				["atk"] = { 30, 51 }
			}
		}
	},
	{
		{
			["id"] = "tusks_fang",
			["name"] = "EMBER TUSK",
			["weight"] = 2200,
			["stats"] = nil,
			["pv"] = "burn",
			["passive"] = "CINDER BITE",
			["stats"] = {
				["atk"] = { 26, 42 },
				["crit"] = { 0.045, 0.092 },
				["spd"] = { 0.055, 0.1 }
			}
		},
		{
			["id"] = "tusks_fist",
			["name"] = "QUAKE FIST",
			["weight"] = 700,
			["stats"] = nil,
			["pv"] = "might",
			["passive"] = "BOAR RUSH",
			["ability"] = "FAULT LINE",
			["abilityKind"] = "stun",
			["stats"] = {
				["atk"] = { 39, 57 },
				["crit"] = { 0.085, 0.155 },
				["sp"] = { 0.165, 0.25 }
			}
		},
		{
			["id"] = "tusks_helm",
			["name"] = "INFERNO HELM",
			["weight"] = 100,
			["stats"] = nil,
			["pv"] = "burn",
			["passive"] = "MOLTEN FURY",
			["ability"] = "TWIN ERUPTION",
			["abilityKind"] = "damage",
			["stats"] = {
				["atk"] = { 53, 74 },
				["crit"] = { 0.1, 0.175 },
				["sp"] = { 0.19, 0.285 },
				["ls"] = { 0.02, 0.045 }
			}
		}
	},
	{
		{
			["id"] = "lich_tome",
			["name"] = "BLIGHT TOME",
			["weight"] = 2800,
			["stats"] = nil,
			["pv"] = "energy",
			["passive"] = "SOUL SCRIPT",
			["stats"] = {
				["atk"] = { 23, 39 },
				["en"] = { 0.125, 0.19 },
				["sp"] = { 0.095, 0.17 }
			}
		},
		{
			["id"] = "lich_staff",
			["name"] = "WRAITH STAFF",
			["weight"] = 1000,
			["stats"] = nil,
			["pv"] = "slow",
			["passive"] = "GRAVE CHILL",
			["ability"] = "SPECTRAL BIND",
			["abilityKind"] = "stun",
			["stats"] = {
				["atk"] = { 37, 55 },
				["en"] = { 0.145, 0.215 },
				["sp"] = { 0.19, 0.28 }
			}
		},
		{
			["id"] = "lich_crown",
			["name"] = "CROWN OF DECAY",
			["weight"] = 200,
			["stats"] = nil,
			["pv"] = "lifesteal",
			["passive"] = "SOUL HARVEST",
			["ability"] = "EMERALD RUIN",
			["abilityKind"] = "damage",
			["stats"] = {
				["atk"] = { 51, 73 },
				["en"] = { 0.175, 0.245 },
				["sp"] = { 0.235, 0.345 },
				["spd"] = { 0.07, 0.125 }
			}
		}
	}
}
require(script.Parent.GuildVarkuun).install(v_u_1)
for v1050, v1051 in ipairs(v_u_1.GuardianGear) do
	local v1052 = v_u_1.GuildTiers[v1050]
	local v1053 = v_u_1.Enemies[v1052.enemy]
	local v1054 = 0
	for v1055, v1056 in ipairs(v1051) do
		local v1057 = not v_u_1.GearById[v1056.id]
		if v1057 then
			if v1056.weight > 0 then
				v1057 = v1056.weight % 1 == 0
			else
				v1057 = false
			end
		end
		assert(v1057)
		v1056.r = v1055 + 2
		v1056.icon = 360 + (v1050 - 1) * 3 + v1055 - 1
		v1056.source = "GUILD BOSS / " .. v1053.name
		v1056.guildTier = v1050
		v1056.affinity = v1053.element
		if v1056.ability then
			v1056.first = v1056.first or 12
			v1056.cd = v1056.r == 5 and 22 or 25
		end
		v1054 = v1054 + v1056.weight
		v_u_1.GearById[v1056.id] = v1056
		local v1058 = v_u_1.Gear
		table.insert(v1058, v1056)
	end
	local v1059
	if v1054 <= v_u_1.GuardianRollSize then
		v1059 = #v1051 == 3
	else
		v1059 = false
	end
	assert(v1059)
	v1052.gearChance = v1054 / v_u_1.GuardianRollSize
end
function v_u_1.GuardianRoll(p1060, p1061) -- name: GuardianRoll
	-- upvalues: (copy) v_u_1
	for _, v1062 in ipairs(v_u_1.GuardianGear[p1060]) do
		p1061 = p1061 - v1062.weight
		if p1061 > 0 then
			continue
		end
		return v1062
	end
end
require(script.Parent.AwakeRoster)(v_u_1)
v_u_1.TeamUps.RegisterRelicPair(v_u_1, "irene")
require(script.Parent.VorakhGear).Apply(v_u_1)
v_u_1.GearPowerIndex = {
	[3] = 57.6,
	[4] = 165,
	[5] = 345,
	[6] = 525
}
local function v_u_1071(p1063, p1064) -- name: attackScale
	-- upvalues: (copy) v_u_1
	local v1065 = p1064[2]
	if p1063.r == 1 then
		if p1063.green then
			return 0.42
		end
		if p1063.id == "rift_charm_blue" then
			return 0.52
		end
		if not p1063.blue then
			return 0.3
		end
		local v1066 = (6.5 + 0.2 * (v1065 - 15)) / v1065
		return math.min(0.9, v1066) * 0.88
	else
		if p1063.r == 2 then
			local v1067 = (9.5 + 0.15 * (v1065 - 18)) / v1065
			return math.min(1, v1067) * 0.85
		end
		local v1068 = (p1064[1] + v1065) * 0.5
		local v1069 = 26.4 * (v_u_1.GearPowerIndex[3] / 100) / 30
		local v1070 = v1068 - 30
		return v1069 * (math.max(0, v1070) / 6 + 30) / math.max(30, v1068)
	end
end
local function v1078(p1072) -- name: itemScales
	-- upvalues: (copy) v_u_1, (copy) v_u_1071
	local v1073 = p1072.r
	local v1074 = {}
	if v1073 >= 4 then
		local v1075 = v_u_1.GearPowerIndex[v1073] / 100
		v1074.hp = 303.6 * v1075 / (v1073 == 4 and 540 or 685)
		v1074.atk = 26.4 * v1075 / (v1073 == 4 and 41.5 or 62)
		local v1076 = p1072.stats.atk and v1074.atk or v1074.hp
		if v1073 >= 5 then
			local v1077 = v1076 * 0.85
			v1074.sp = v1077
			v1074.spd = v1077 * 1.35
			v1074.en = v1077 * 1.1
		end
		return v1074, v1076
	else
		if p1072.stats.atk then
			v1074.atk = v_u_1071(p1072, p1072.stats.atk)
		end
		if v1073 == 1 then
			if p1072.green then
				v1074.hp = 0.2675
				return v1074, 0.204
			else
				v1074.hp = p1072.blue and 0.315 or 0.22
				if p1072.blue then
					return v1074, 0.288
				else
					return v1074, 0.12
				end
			end
		else
			if v1073 ~= 2 then
				v1074.hp = 0.333696
				return v1074, 0.46464000000000005
			end
			v1074.hp = 0.35
			v1074.en = 0.2
			return v1074, 0.26
		end
	end
end
local v1079 = {
	[2] = 1.25,
	[3] = 1.12,
	[4] = 1.21,
	[5] = 1.288,
	[6] = 1.35
}
local v1080 = {
	["relic_12_4"] = {
		["atk"] = 1.31,
		["sp"] = 1.34,
		["crit"] = 1.15
	},
	["citadel_wall"] = {
		["hp"] = 2.5,
		["dr"] = 1.95,
		["dodge"] = 1.48
	}
}
for _, v1081 in pairs(v_u_1.GearById) do
	local v1082, v1083 = v1078(v1081)
	v1081.scales = v1082
	v1081.statScale = v1083
	if v1081.stats.hp then
		if v1081.r == 3 then
			v1081.baseGearHP = 320
		elseif v1081.r == 4 then
			v1081.baseGearHP = 200
		elseif v1081.r >= 5 then
			local v1084 = v1081.scales
			v1084.hp = v1084.hp * 1.3043478260869565
		end
	end
	local v1085 = v1079[v1081.r]
	if v1085 then
		for v1086, v1087 in pairs(v1081.scales) do
			v1081.scales[v1086] = v1087 * v1085
		end
		v1081.statScale = v1081.statScale * v1085
		if v1081.baseGearHP then
			v1081.baseGearHP = v1081.baseGearHP * v1085
		end
	end
	if not v1081.winter then
		v421.Apply(v1081)
	end
	local v1088
	if v1081.r == 4 then
		v1088 = v1080[v1081.id]
	else
		v1088 = false
	end
	if v1088 then
		for v1089, v1090 in pairs(v1088) do
			local v1091 = v1081.scales
			local v1092
			if v1081 then
				if v1081.scales and v1081.scales[v1089] then
					v1092 = v1081.scales[v1089]
				else
					v1092 = v1089 == "hp" and v1081.hpScale or (v1081.statScale or 1)
				end
			else
				v1092 = 1
			end
			v1091[v1089] = v1092 * v1090
		end
	end
	if v1081.r == 5 then
		local v1093 = v1081.elementRelic or v1081.secretOnly or (v1081.eventOnly or v1081.guildTier or (v1081.winter or v1081.raidDifficulty == 4))
		for v1094 in pairs(v1081.stats) do
			local v1095
			if v1094 == "hp" and true or v1094 == "atk" then
				v1095 = v1093 and 1.28 or 1.18
			else
				v1095 = v1093 and 1.13 or 1.08
			end
			local v1096 = v1081.scales
			local v1097
			if v1081 then
				if v1081.scales and v1081.scales[v1094] then
					v1097 = v1081.scales[v1094]
				else
					v1097 = v1094 == "hp" and v1081.hpScale or (v1081.statScale or 1)
				end
			else
				v1097 = 1
			end
			v1096[v1094] = v1097 * v1095
		end
	end
	v1081.rollStats = v1081.stats
	v1081.stats = {}
	for v1098, v1099 in pairs(v1081.rollStats) do
		local v1100 = (v1098 == "hp" or v1098 == "atk") and 1 or 1000
		local v1101 = v1081.stats
		local v1102 = {}
		local v1103 = v1099[1] * v1100
		local v1104 = v_u_746(v1081, v1098, math.round(v1103) / v1100, 0) * v1100
		local v1105 = math.round(v1104) / v1100
		local v1106 = v1099[2] * v1100
		local v1107 = v_u_746(v1081, v1098, math.round(v1106) / v1100, 0) * v1100
		__set_list(v1102, 1, {v1105, math.round(v1107) / v1100})
		v1101[v1098] = v1102
	end
end
local v1108 = v_u_1.GearById.eel_lens
v1108.ability = "TIDAL COLLAPSE"
v1108.abilityKind = "damage"
v1108.first = 10
v1108.cd = 22
v_u_1.GearById.eclipse_heart.cd = 22
for _, v1109 in ipairs(v_u_1.SecretTrial.loot) do
	v_u_1.GearById[v1109.id].affinity = "fire"
end
v_u_1.HighArts = require(script.Parent.HighArts)
v_u_1.HighArts.Install(v_u_1)
v_u_1.EffectDescriptions = {}
v_u_1.NormalDescriptions = {}
for v1110, v1111 in pairs({
	["gun"] = {
		{
			["dr"] = 0.12,
			["ls"] = 0.04
		},
		"Take 12% less damage and heal for 4% of direct damage dealt.",
		"\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 12% \224\185\129\224\184\165\224\184\176\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 4% \224\184\136\224\184\178\224\184\129\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135"
	},
	["thomas"] = {
		{
			["dr"] = 0.14
		},
		"Take 14% less damage. Start each wave with a shared shield of 45% max HP for 8s.",
		"\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 14% \224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\167\224\184\159\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\185\130\224\184\165\224\185\136\224\184\163\224\185\136\224\184\167\224\184\161 45% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 8 \224\184\167\224\184\180"
	},
	["urek"] = {
		{
			["sp"] = 0.18,
			["crit"] = 0.06
		},
		"+18% special damage and +6% critical chance.",
		"\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 +18% \224\185\129\224\184\165\224\184\176\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +6%"
	},
	["goo"] = {
		{
			["dodge"] = 0.14,
			["crit"] = 0.07
		},
		"+14% dodge and +7% critical chance. Direct damage +10% or +28% against bosses.",
		"\224\184\171\224\184\165\224\184\154\224\184\171\224\184\165\224\184\181\224\184\129 +14% \224\185\129\224\184\165\224\184\176\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +7% \224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135 +10% \224\184\171\224\184\163\224\184\183\224\184\173 +28% \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\154\224\184\173\224\184\170"
	},
	["jooheon"] = {
		{
			["en"] = 0.18,
			["spd"] = 0.06
		},
		"+18% energy from normal attacks and +6% attack speed.",
		"\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180 +18% \224\185\129\224\184\165\224\184\176\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +6%"
	},
	["irene"] = {
		{
			["en"] = 0.18,
			["dr"] = 0.07
		},
		"+18% energy from normal attacks and take 7% less damage.",
		"\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180 +18% \224\185\129\224\184\165\224\184\176\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 7%"
	}
}) do
	local v1112 = v_u_1.Heroes[v1110]
	v1112.npcPassiveStats = v1112.passiveStats
	v1112.passiveStats = v1111[1]
	v1112.passiveText = v1111[2]
	v_u_1.EffectDescriptions[v1111[2]] = v1111[3]
end
local function v1130(p1113, p1114, p1115) -- name: attack
	-- upvalues: (copy) v_u_1
	local v1116 = v_u_1.Kit(p1113, p1115)
	local v1117 = v_u_1.HunterEffects[v1116.r]
	if v1116.role == "healer" and p1113 ~= "bloodwing" then
		local v1118 = v_u_1.NormalHealing(1, p1115, v1117.normal, p1113 == "healer" and (v1117.skill or 1) or 1) * 10000
		local v1119 = math.round(v1118) / 100
		local v1120 = tostring(v1119) .. "%"
		local v1121 = { "Heal the ally with the lowest HP ratio for " .. v1120 .. " ATK.", "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 \224\184\132\224\184\180\224\184\148\224\185\128\224\184\155\224\185\135\224\184\153 " .. v1120 .. " \224\184\130\224\184\173\224\184\135 ATK" }
		if v1121 then
			p1114.attackText = v1121[1]
			v_u_1.EffectDescriptions[v1121[1]] = v1121[2]
		end
	else
		local v_u_1122 = {}
		for _, v1123 in ipairs(v1116.hits) do
			local v1124 = v1123[2] * v1117.normal * 10000
			local v1125 = math.round(v1124) / 100
			local v1126 = tostring(v1125) .. "%"
			table.insert(v_u_1122, v1126)
		end
		local v1127 = table.concat(v_u_1122, " + ")
		local v1128 = v1116.attackText
		local v1129 = v1128:find("%", 1, true) and v1128:gsub("%d+%%", function()
			-- upvalues: (copy) v_u_1122
			return v_u_1122[1]
		end) or v1128 .. " (" .. v1127 .. " ATK)"
		p1114.attackText = v1129
		v_u_1.NormalDescriptions[v1129] = {
			["source"] = v1128,
			["amount"] = v1127,
			["first"] = v_u_1122[1]
		}
		return
	end
end
for v1131, v1132 in pairs({
	["akari"] = {
		["passive"] = { "+5.4% energy gain.", "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +5.4%" },
		["special"] = { "Restore 2.4% max HP each second for 4s to front allies.", "\224\184\159\224\184\183\224\185\137\224\184\153 HP \224\185\131\224\184\171\224\185\137\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\165\224\184\176 2.4% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\171\224\184\178\224\184\129\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\136\224\184\176\224\184\174\224\184\181\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161" },
		["awakeSpecial"] = { "Restore 2.4% max HP each second for 4s to front allies. Front allies gain a 7.2% shield for 6s at the start of the next wave.", "\224\184\159\224\184\183\224\185\137\224\184\153 HP \224\185\131\224\184\171\224\185\137\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\165\224\184\176 2.4% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\171\224\184\178\224\184\129\224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\184\136\224\184\176\224\184\174\224\184\181\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 \224\184\156\224\184\185\224\185\137\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\156\224\184\165\224\184\136\224\184\176\224\185\132\224\184\148\224\185\137\224\185\130\224\184\165\224\185\136 7.2% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 6 \224\184\167\224\184\180 \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\128\224\184\167\224\184\159\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155" }
	},
	["arbiter"] = {
		["passive"] = { "All allies gain 4% defense. Normal attacks have an 8% chance to slow.", "\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161\224\185\132\224\184\148\224\185\137 DEF +4% \224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\161\224\184\181\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170 8% \224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135" },
		["awakeSpecial"] = { "Stun the front enemy for 0.96s with a crushing blow. A second hit slows all enemies by 28% for 4s.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178\224\185\131\224\184\171\224\185\137\224\184\170\224\184\149\224\184\177\224\185\138\224\184\153 0.96 \224\184\167\224\184\180 \224\184\136\224\184\178\224\184\129\224\184\153\224\184\177\224\185\137\224\184\153\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\185\131\224\184\171\224\185\137\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135 28% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" }
	},
	["artisan"] = {
		["passive"] = { "After using a special, gain 16% attack for 5 seconds.", "\224\184\171\224\184\165\224\184\177\224\184\135\224\185\131\224\184\138\224\185\137\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 \224\185\132\224\184\148\224\185\137 ATK \224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 16% \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181" }
	},
	["beast"] = {
		["passive"] = { "Deal +16% damage to foes affected by Decay. 4% direct lifesteal and 8% damage reduction.", "\224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 16% \224\185\131\224\184\170\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\149\224\184\180\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162 \224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\149\224\184\163\224\184\135 4% \224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 8%" },
		["awakePassive"] = { "Deal +16% damage to foes affected by Decay. 4% direct lifesteal and 12% damage reduction.", "\224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 16% \224\185\131\224\184\170\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\149\224\184\180\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162 \224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\149\224\184\163\224\184\135 4% \224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 12%" },
		["normal"] = { "Hit for 94% ATK and weaken ATK by 5% for 3s.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 94% ATK \224\184\165\224\184\148\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185 5% \224\184\153\224\184\178\224\184\153 3 \224\184\167\224\184\180" },
		["awakeNormal"] = { "Hit for 94% ATK and weaken ATK by 8% for 3s.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 94% ATK \224\184\165\224\184\148\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185 8% \224\184\153\224\184\178\224\184\153 3 \224\184\167\224\184\180" },
		["special"] = { "Claw strike with Decay and Armor Break. Taunt for 2s.", "\224\184\149\224\184\176\224\184\155\224\184\154\224\185\131\224\184\171\224\185\137\224\184\149\224\184\180\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162\224\185\129\224\184\165\224\184\176\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176\224\185\129\224\184\149\224\184\129 \224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184 2 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Three claw hits with Decay and Armor Break. Taunt for 3s and gain a 15% HP shield for 5s.", "\224\184\149\224\184\176\224\184\155\224\184\154 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\149\224\184\180\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162\224\185\129\224\184\165\224\184\176\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176\224\185\129\224\184\149\224\184\129 \224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184 3 \224\184\167\224\184\180 \224\185\132\224\184\148\224\185\137\224\185\130\224\184\165\224\185\136 15% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 5 \224\184\167\224\184\180" }
	},
	["blade"] = {
		["passive"] = { "12% bonus critical chance. Critical hits restore 1.6% of maximum HP.", "\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +12% \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\149\224\184\180\224\184\148\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 \224\184\159\224\184\183\224\185\137\224\184\153 HP 1.6% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" }
	},
	["bloodwing"] = {
		["passive"] = { "Recover 5.6% of damage dealt as HP. Pureblood vitality restores the caster.", "\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 5.6% \224\184\136\224\184\178\224\184\129\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135\224\184\151\224\184\181\224\185\136\224\184\151\224\184\179\224\185\132\224\184\148\224\185\137" }
	},
	["bulwark"] = {
		["passive"] = { "Takes 6% less damage. Every fourth normal attack grants a 6% HP shield.", "\224\184\163\224\184\177\224\184\154\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\165\224\184\148\224\184\165\224\184\135 6% \224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 4 \224\185\132\224\184\148\224\185\137\224\185\130\224\184\165\224\185\136 6% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" }
	},
	["chloe"] = {
		["passive"] = { "+6.4% attack speed.", "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +6.4%" },
		["special"] = { "Restore 19.2% max HP to the ally with the lowest HP ratio.", "\224\184\159\224\184\183\224\185\137\224\184\153 HP 19.2% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148\224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148" },
		["awakeSpecial"] = { "Restore 19.2% max HP to the ally with the lowest HP ratio. Remove Decay first and restore another 4.8% max HP.", "\224\184\159\224\184\183\224\185\137\224\184\153 HP 19.2% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148\224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 \224\184\165\224\185\137\224\184\178\224\184\135\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162\224\184\129\224\185\136\224\184\173\224\184\153\224\184\174\224\184\181\224\184\165 \224\185\129\224\184\165\224\184\176\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\155\224\184\163\224\184\180\224\184\161\224\184\178\224\184\147\224\184\174\224\184\181\224\184\165\224\184\163\224\184\167\224\184\161\224\185\128\224\184\155\224\185\135\224\184\153 24% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" }
	},
	["chung"] = {
		["passive"] = { "+8% crit chance. Every third normal attack that connects echoes for 28% ATK against all enemies.", "\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +8% \224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\184\151\224\184\181\224\185\136\224\185\130\224\184\148\224\184\153\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185 \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\139\224\185\137\224\184\179\224\184\151\224\184\184\224\184\129\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162 28% \224\184\130\224\184\173\224\184\135 ATK" }
	},
	["desir"] = {
		["passive"] = { "+9.6% damage reduction.", "\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 9.6%" },
		["special"] = { "Reduce the next special hit on each ally by 28% within 6s.", "\224\185\131\224\184\171\224\185\137\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176\224\185\128\224\184\167\224\184\151\224\185\129\224\184\129\224\185\136\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\184\151\224\184\181\224\184\161 \224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\132\224\184\153\224\184\163\224\184\177\224\184\154\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\136\224\184\178\224\184\129\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\165\224\184\148\224\184\165\224\184\135 28% \224\184\160\224\184\178\224\184\162\224\185\131\224\184\153 6 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Reduce the next special hit on each ally by 28% within 6s. Each block returns 3.2 energy to every living ally.", "\224\185\131\224\184\171\224\185\137\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176\224\185\128\224\184\167\224\184\151\224\185\129\224\184\129\224\185\136\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\184\151\224\184\181\224\184\161 \224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\132\224\184\153\224\184\163\224\184\177\224\184\154\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\136\224\184\178\224\184\129\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\165\224\184\148\224\184\165\224\184\135 28% \224\184\160\224\184\178\224\184\162\224\185\131\224\184\153 6 \224\184\167\224\184\180 \224\184\151\224\184\184\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136\224\185\128\224\184\129\224\184\163\224\184\178\224\184\176\224\184\151\224\184\179\224\184\135\224\184\178\224\184\153 \224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\184\161\224\184\181\224\184\138\224\184\181\224\184\167\224\184\180\224\184\149\224\185\132\224\184\148\224\185\137\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 3.2 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162" }
	},
	["dongsoo"] = {
		["passive"] = { "Gains 5.6% critical chance.", "\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 5.6%" }
	},
	["endorsi"] = {
		["passive"] = { "Team attack speed +5%.", "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 +5%" },
		["awakePassive"] = { "Team attack speed +8% and energy gain +5%.", "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 +8% \224\185\129\224\184\165\224\184\176\224\184\129\224\184\178\224\184\163\224\184\170\224\184\176\224\184\170\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +5%" },
		["normal"] = { "Hit for 94% ATK. Give 3 energy to the ally with the least energy.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 94% ATK \224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135 3 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162\224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148" },
		["awakeNormal"] = { "Hit for 103.4% ATK. Give 5 energy to the ally with the least energy.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 103.4% ATK \224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135 5 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162\224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148" },
		["special"] = { "Strike the foe with most energy. Drain 10 energy or 2 from bosses.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\165\224\184\148\224\184\158\224\184\165\224\184\177\224\184\135 10 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162 \224\184\154\224\184\173\224\184\170\224\184\165\224\184\148 2 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162" },
		["awakeSpecial"] = { "Strike the foe with most energy. Drain 20 energy or 4 from bosses. Team haste +10% for 4s.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\165\224\184\148\224\184\158\224\184\165\224\184\177\224\184\135 20 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162 \224\184\154\224\184\173\224\184\170\224\184\165\224\184\148 4 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162 \224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\151\224\184\181\224\184\161 10% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" }
	},
	["evan"] = {
		["passive"] = { "+10.4% energy gain.", "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +10.4%" },
		["special"] = { "Restore 4.8% max HP each second for 4s to the weakest ally and their row.", "\224\184\159\224\184\183\224\185\137\224\184\153 HP \224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148\224\185\129\224\184\165\224\184\176\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\185\129\224\184\150\224\184\167\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\129\224\184\177\224\184\153 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\165\224\184\176 4.8% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Restore 4.8% max HP each second for 4s to the weakest ally and their row. At 35% HP or lower, receive remaining pulses immediately.", "\224\184\159\224\184\183\224\185\137\224\184\153 HP \224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148\224\185\129\224\184\165\224\184\176\224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\185\129\224\184\150\224\184\167\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\129\224\184\177\224\184\153 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181\224\184\165\224\184\176 4.8% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\156\224\184\185\224\185\137\224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173 HP \224\185\132\224\184\161\224\185\136\224\185\128\224\184\129\224\184\180\224\184\153 35% \224\184\136\224\184\176\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\174\224\184\181\224\184\165\224\184\170\224\185\136\224\184\167\224\184\153\224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\184\151\224\184\177\224\184\153\224\184\151\224\184\181" }
	},
	["gongja"] = {
		["passive"] = { "+6.4% DEF. Once per battle, revive at 24% HP and gain 40 energy unless energy gain is blocked.", "DEF +6.4% \224\184\132\224\184\183\224\184\153\224\184\138\224\184\181\224\184\158\224\184\148\224\185\137\224\184\167\224\184\162 HP 24% \224\185\132\224\184\148\224\185\137 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\149\224\185\136\224\184\173\224\184\129\224\184\178\224\184\163\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137 \224\185\129\224\184\165\224\184\176\224\185\132\224\184\148\224\185\137 40 \224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\184\150\224\185\137\224\184\178\224\185\132\224\184\161\224\185\136\224\184\150\224\184\185\224\184\129\224\184\155\224\184\180\224\184\148\224\184\129\224\184\177\224\185\137\224\184\153" },
		["awakeSpecial"] = { "A measured sword strike hits the front enemy. All allies receive a five-second shield worth 13.8% of their maximum HP.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 13.8% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180" }
	},
	["gunhee"] = {
		["passive"] = { "Gains 9.6% more energy from normal attacks.", "\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 9.6% \224\184\136\224\184\178\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180" }
	},
	["hansoo"] = {
		["passive"] = { "4% lifesteal. Each kill grants +8% ATK this wave, up to +24%.", "\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 4% \224\184\129\224\184\179\224\184\136\224\184\177\224\184\148\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\149\224\184\177\224\184\167\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 ATK 8% \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 24% \224\184\136\224\184\153\224\184\136\224\184\154\224\185\128\224\184\167\224\184\159" }
	},
	["healer"] = {
		["passive"] = { "Heals the ally with the lowest HP ratio. Normal healing +9% (+24% when Awake). Special heals gain +9%.", "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 \224\184\174\224\184\181\224\184\165\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\163\224\184\135\224\184\130\224\184\182\224\185\137\224\184\153 9% (\224\184\155\224\184\165\224\184\184\224\184\129\224\184\158\224\184\165\224\184\177\224\184\135 24%) \224\184\174\224\184\181\224\184\165\224\184\136\224\184\178\224\184\129\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169\224\185\129\224\184\163\224\184\135\224\184\130\224\184\182\224\185\137\224\184\153 9%" },
		["special"] = { "Cleanse the team, heal everyone and regenerate 2.1% max HP per second for 5s.", "\224\184\165\224\185\137\224\184\178\224\184\135\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\185\129\224\184\165\224\184\176\224\184\174\224\184\181\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 \224\184\136\224\184\178\224\184\129\224\184\153\224\184\177\224\185\137\224\184\153\224\184\159\224\184\183\224\185\137\224\184\153 2.1% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148\224\184\151\224\184\184\224\184\129\224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181 \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Cleanse, heal and regenerate the team. Grant 12% Haste for 4s to the ally with the lowest HP percentage at cast start.", "\224\184\165\224\185\137\224\184\178\224\184\135\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159 \224\184\174\224\184\181\224\184\165\224\185\129\224\184\165\224\184\176\224\184\159\224\184\183\224\185\137\224\184\153 HP \224\184\149\224\185\136\224\184\173\224\185\128\224\184\153\224\184\183\224\185\136\224\184\173\224\184\135\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 \224\184\156\224\184\185\224\185\137\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148\224\184\149\224\184\173\224\184\153\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\163\224\185\136\224\184\178\224\184\162\224\184\136\224\184\176\224\185\132\224\184\148\224\185\137\224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167 12% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" }
	},
	["heiress"] = {
		["passive"] = { "Normal attacks have a 14% chance to burn the target.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\161\224\184\181\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170 14% \224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162\224\184\149\224\184\180\224\184\148\224\185\132\224\184\159" }
	},
	["hwaryun"] = {
		["passive"] = { "+5.4% attack speed.", "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +5.4%" },
		["special"] = { "For 5s, direct hits on the marked foe heal the weakest ally for 1.8% HP, once per 0.5s.", "\224\184\151\224\184\179\224\185\128\224\184\132\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135\224\184\171\224\184\161\224\184\178\224\184\162\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185 5 \224\184\167\224\184\180 \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\130\224\184\148\224\184\153\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135 \224\184\136\224\184\176\224\184\174\224\184\181\224\184\165\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 1.8% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\132\224\184\148\224\185\137\224\184\171\224\184\153\224\184\182\224\185\136\224\184\135\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\184\224\184\129 0.5 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "For 5s, direct hits on the marked foe heal the weakest ally for 1.8% HP, once per 0.5s. Carry the mark to the next foe on defeat.", "\224\184\151\224\184\179\224\185\128\224\184\132\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135\224\184\171\224\184\161\224\184\178\224\184\162\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185 5 \224\184\167\224\184\180 \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\130\224\184\148\224\184\153\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135 \224\184\136\224\184\176\224\184\174\224\184\181\224\184\165\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 1.8% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\132\224\184\148\224\185\137\224\184\171\224\184\153\224\184\182\224\185\136\224\184\135\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\184\224\184\129 0.5 \224\184\167\224\184\180 \224\184\171\224\184\178\224\184\129\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\149\224\184\178\224\184\162 \224\185\128\224\184\132\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135\224\184\171\224\184\161\224\184\178\224\184\162\224\184\136\224\184\176\224\184\162\224\185\137\224\184\178\224\184\162\224\185\132\224\184\155\224\184\171\224\184\178\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\149\224\184\177\224\184\167\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155" }
	},
	["jaeha"] = {
		["passive"] = { "+4.8% attack speed.", "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +4.8%" },
		["special"] = { "Restore 16.8 energy to the other ally with the least energy, or yourself when solo.", "\224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 16.8 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162\224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\132\224\184\153\224\184\173\224\184\183\224\185\136\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 \224\184\171\224\184\178\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136\224\184\132\224\184\153\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\136\224\184\176\224\185\128\224\184\149\224\184\180\224\184\161\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135" },
		["awakeSpecial"] = { "Restore 16.8 energy to the other ally with the least energy, or yourself when solo. Bring their next attack forward by 0.33s.", "\224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 16.8 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162\224\185\131\224\184\171\224\185\137\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\132\224\184\153\224\184\173\224\184\183\224\185\136\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 \224\184\171\224\184\178\224\184\129\224\184\173\224\184\162\224\184\185\224\185\136\224\184\132\224\184\153\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\136\224\184\176\224\185\128\224\184\149\224\184\180\224\184\161\224\185\131\224\184\171\224\185\137\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 \224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162\224\184\136\224\184\176\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\185\128\224\184\163\224\185\135\224\184\167\224\184\130\224\184\182\224\185\137\224\184\153 0.33 \224\184\167\224\184\180" }
	},
	["johan"] = {
		["passive"] = { "+8.8% critical chance.", "\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +8.8%" }
	},
	["jongin"] = {
		["passive"] = { "Deals 8.4% more special damage.", "\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169\224\184\151\224\184\179\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 8.4%" }
	},
	["julian"] = {
		["passive"] = { "+5.6% damage reduction.", "\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 5.6%" },
		["special"] = { "Hit and draw the strongest enemy to you for 2.1s.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184\224\185\131\224\184\171\224\185\137\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\149\224\184\153\224\185\128\224\184\173\224\184\135\224\184\153\224\184\178\224\184\153 2.1 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Hit and draw the strongest enemy to you for 2.1s. Gain a 14% shield if the enemy resists taunt.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184\224\185\131\224\184\171\224\185\137\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\149\224\184\153\224\185\128\224\184\173\224\184\135\224\184\153\224\184\178\224\184\153 2.1 \224\184\167\224\184\180 \224\184\171\224\184\178\224\184\129\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\185\128\224\184\155\224\185\135\224\184\153\224\184\154\224\184\173\224\184\170\224\184\171\224\184\163\224\184\183\224\184\173\224\184\155\224\185\137\224\184\173\224\184\135\224\184\129\224\184\177\224\184\153\224\184\129\224\184\178\224\184\163\224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184\224\185\132\224\184\148\224\185\137 \224\184\136\224\184\176\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\185\130\224\184\165\224\185\136 14% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180" }
	},
	["karaka"] = {
		["passive"] = { "Takes 8% less damage.", "\224\184\163\224\184\177\224\184\154\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\165\224\184\148\224\184\165\224\184\135 8%" },
		["awakeSpecial"] = { "Gain a shield. Absorbed damage boosts the counter by up to 65%. Hit all enemies and reduce their damage by 12.8% for 3s.", "\224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\185\130\224\184\165\224\185\136 \224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\184\181\224\185\136\224\185\130\224\184\165\224\185\136\224\184\163\224\184\177\224\184\154\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\170\224\184\167\224\184\153\224\184\129\224\184\165\224\184\177\224\184\154\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 65% \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\185\129\224\184\165\224\184\176\224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\184\181\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\179\224\185\132\224\184\148\224\185\137 12.8% \224\184\153\224\184\178\224\184\153 3 \224\184\167\224\184\180" }
	},
	["lloyd"] = {
		["passive"] = { "+7% energy gain. Normal hits steal up to 3.5 energy from a surviving enemy.", "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\159\224\184\183\224\185\137\224\184\153\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +7% \224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\165\224\185\137\224\184\167\224\184\130\224\185\130\224\184\161\224\184\162\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\185\132\224\184\148\224\185\137\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 3.5 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162\224\184\136\224\184\178\224\184\129\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\184\162\224\184\177\224\184\135\224\184\163\224\184\173\224\184\148" },
		["awakeSpecial"] = { "Raise a mana wall to shield allies for 9.66% maximum HP and restore 8.05 energy. The shovel strike slows enemies for 3.45 seconds.", "\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 9.66% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 8.05 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162 \224\185\129\224\184\165\224\185\137\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\185\131\224\184\171\224\185\137\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135 3.45 \224\184\167\224\184\180" }
	},
	["minbyung"] = {
		["passive"] = { "+9.6% energy gain.", "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +9.6%" },
		["special"] = { "Clear all team debuffs. Grant 6.4% Might for 4s plus 1.6% per debuff removed, up to 12.8%.", "\224\184\165\224\185\137\224\184\178\224\184\135\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 6.4% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\173\224\184\181\224\184\129 1.6% \224\184\149\224\185\136\224\184\173\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\151\224\184\181\224\185\136\224\184\165\224\185\137\224\184\178\224\184\135\224\185\132\224\184\148\224\185\137 \224\184\163\224\184\167\224\184\161\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 12.8%" },
		["awakeSpecial"] = { "Clear all team debuffs. Grant 6.4% Might for 4s plus 1.6% per debuff removed, up to 12.8%. Each cleanse also adds 4% to the next damaging team ultimate, up to 16%.", "\224\184\165\224\185\137\224\184\178\224\184\135\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\185\137\224\184\167\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 6.4% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\173\224\184\181\224\184\129 1.6% \224\184\149\224\185\136\224\184\173\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\151\224\184\181\224\185\136\224\184\165\224\185\137\224\184\178\224\184\135\224\185\132\224\184\148\224\185\137 \224\184\163\224\184\167\224\184\161\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 12.8% \224\184\173\224\184\177\224\184\165\224\184\149\224\184\180\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\130\224\184\173\224\184\135\224\184\151\224\184\181\224\184\161\224\185\129\224\184\163\224\184\135\224\184\130\224\184\182\224\185\137\224\184\153 4% \224\184\149\224\185\136\224\184\173\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\151\224\184\181\224\185\136\224\184\165\224\185\137\224\184\178\224\184\135\224\185\132\224\184\148\224\185\137 \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 16%" }
	},
	["ran"] = {
		["passive"] = { "Each normal hit grants 3% attack speed for 4s. Stack up to 5 times.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\185\130\224\184\148\224\184\153\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 3% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\170\224\184\176\224\184\170\224\184\161\224\185\132\224\184\148\224\185\137 5 \224\184\138\224\184\177\224\185\137\224\184\153" },
		["awakePassive"] = { "Each normal hit grants 4% attack speed for 4s. Stack up to 5 times.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\185\130\224\184\148\224\184\153\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 4% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\170\224\184\176\224\184\170\224\184\161\224\185\132\224\184\148\224\185\137 5 \224\184\138\224\184\177\224\185\137\224\184\153" },
		["normal"] = { "Hit for 92% ATK. Deal 12% more direct damage to slowed foes.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 92% ATK \224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\149\224\184\163\224\184\135\224\185\129\224\184\163\224\184\135\224\184\130\224\184\182\224\185\137\224\184\153 12% \224\185\131\224\184\170\224\185\136\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162\224\184\149\224\184\180\224\184\148\224\184\170\224\185\130\224\184\165\224\184\167\224\185\140" },
		["awakeNormal"] = { "Hit for 101.2% ATK. Deal 12% more direct damage to slowed foes.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 101.2% ATK \224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\149\224\184\163\224\184\135\224\185\129\224\184\163\224\184\135\224\184\130\224\184\182\224\185\137\224\184\153 12% \224\185\131\224\184\170\224\185\136\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162\224\184\149\224\184\180\224\184\148\224\184\170\224\185\130\224\184\165\224\184\167\224\185\140" },
		["special"] = { "Hit the fastest enemy with lightning and slow them by 22.4% for 4s.", "\224\184\156\224\185\136\224\184\178\224\184\170\224\184\178\224\184\162\224\184\159\224\185\137\224\184\178\224\185\131\224\184\170\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\128\224\184\163\224\185\135\224\184\167\224\184\151\224\184\181\224\185\136\224\184\170\224\184\184\224\184\148 \224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135 22.4% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Hit the fastest enemy with lightning and slow them by 22.4% for 4s. Deal 40% more damage to slow-immune enemies. Gain a 10% HP shield for 3s.", "\224\184\156\224\185\136\224\184\178\224\184\170\224\184\178\224\184\162\224\184\159\224\185\137\224\184\178\224\185\131\224\184\170\224\185\136\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\181\224\185\136\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\128\224\184\163\224\185\135\224\184\167\224\184\151\224\184\181\224\185\136\224\184\170\224\184\184\224\184\148 \224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135 22.4% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 40% \224\184\171\224\184\178\224\184\129\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162\224\184\161\224\184\181\224\184\160\224\184\185\224\184\161\224\184\180\224\184\132\224\184\184\224\185\137\224\184\161\224\184\129\224\184\177\224\184\153\224\184\149\224\185\136\224\184\173\224\184\129\224\184\178\224\184\163\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167 \224\185\132\224\184\148\224\185\137\224\185\130\224\184\165\224\185\136 10% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 3 \224\184\167\224\184\180" }
	},
	["reader"] = {
		["passive"] = { "From battle start, everyone on the team gains +5.6% DEF (75% cap). No debuff or cast required.", "\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137 \224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\184\151\224\184\181\224\184\161\224\184\163\224\184\167\224\184\161\224\184\150\224\184\182\224\184\135\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135\224\185\132\224\184\148\224\185\137 DEF +5.6% (\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 75%) \224\185\130\224\184\148\224\184\162\224\185\132\224\184\161\224\185\136\224\184\149\224\185\137\224\184\173\224\184\135\224\185\131\224\184\138\224\185\137\224\184\170\224\184\129\224\184\180\224\184\165\224\184\171\224\184\163\224\184\183\224\184\173\224\184\149\224\184\180\224\184\148\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159" },
		["special"] = { "All enemies take 14% more and deal 17.5% less damage for 5s. Remove personal Despair and gain a shield. Foresight is always active.", "\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\184\163\224\184\177\224\184\154\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 14% \224\185\129\224\184\165\224\184\176\224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\165\224\184\148\224\184\165\224\184\135 17.5% \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180 \224\184\165\224\185\137\224\184\178\224\184\135\224\184\170\224\184\180\224\185\137\224\184\153\224\184\171\224\184\167\224\184\177\224\184\135\224\185\129\224\184\165\224\184\176\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 \224\184\158\224\184\178\224\184\170\224\184\139\224\184\181\224\184\159\224\184\151\224\184\179\224\184\135\224\184\178\224\184\153\224\184\149\224\184\177\224\185\137\224\184\135\224\185\129\224\184\149\224\185\136\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\170\224\184\185\224\185\137" },
		["awakeSpecial"] = { "Enemies take 14% more and deal 17.5% less damage for 5s. Cleanse personal Despair and shield Dokja. Then shield the team and grant +10.5% ATK for 5s.", "\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\184\163\224\184\177\224\184\154\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 14% \224\185\129\224\184\165\224\184\176\224\184\151\224\184\179\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\165\224\184\148\224\184\165\224\184\135 17.5% \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180 \224\184\165\224\185\137\224\184\178\224\184\135\224\184\170\224\184\180\224\185\137\224\184\153\224\184\171\224\184\167\224\184\177\224\184\135\224\185\129\224\184\165\224\184\176\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 \224\184\136\224\184\178\224\184\129\224\184\153\224\184\177\224\185\137\224\184\153\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\184\176 ATK +10.5% \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180" }
	},
	["romantica"] = {
		["passive"] = { "+9.1% special damage.", "\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 +9.1%" },
		["awakeSpecial"] = { "Hit once with wind, plus one hit per debuff, up to three extra hits. Extend the shortest debuff by 0.7s once per cast.", "\224\184\162\224\184\180\224\184\135\224\184\165\224\184\161\224\185\131\224\184\170\224\185\136\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\185\129\224\184\165\224\185\137\224\184\167\224\184\162\224\184\180\224\184\135\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\149\224\184\178\224\184\161\224\184\136\224\184\179\224\184\153\224\184\167\224\184\153\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\154\224\184\153\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162 \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148\224\184\173\224\184\181\224\184\129 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\162\224\184\183\224\184\148\224\185\128\224\184\167\224\184\165\224\184\178\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\184\151\224\184\181\224\185\136\224\185\128\224\184\171\224\184\165\224\184\183\224\184\173\224\185\128\224\184\167\224\184\165\224\184\178\224\184\153\224\185\137\224\184\173\224\184\162\224\184\151\224\184\181\224\185\136\224\184\170\224\184\184\224\184\148 0.7 \224\184\167\224\184\180 \224\185\132\224\184\148\224\185\137\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\148\224\184\181\224\184\162\224\184\167\224\184\149\224\185\136\224\184\173\224\184\129\224\184\178\224\184\163\224\185\131\224\184\138\224\185\137\224\184\151\224\185\136\224\184\178" }
	},
	["sangah"] = {
		["passive"] = { "+3.5% DEF and +8.4% energy gain. Every third normal attack that connects grants all allies 3.5 energy and brief Haste.", "DEF +3.5% \224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\159\224\184\183\224\185\137\224\184\153\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +8.4% \224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\184\151\224\184\181\224\185\136\224\185\130\224\184\148\224\184\153 \224\185\131\224\184\171\224\185\137\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 3.5 \224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153\224\185\129\224\184\165\224\184\176\224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\184\138\224\184\177\224\185\136\224\184\167\224\184\132\224\184\163\224\184\178\224\184\167" },
		["awakeSpecial"] = { "Divine threads bind enemies with Slow and Weaken for 3.45 seconds. Allies gain 16.1% Haste and 12.075 energy.", "\224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135\224\185\129\224\184\165\224\184\176\224\184\173\224\185\136\224\184\173\224\184\153\224\185\129\224\184\163\224\184\135 3.45 \224\184\167\224\184\180 \224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 16.1% \224\185\129\224\184\165\224\184\176\224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 12.075 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162" }
	},
	["seolah"] = {
		["passive"] = { "+5.6% dodge.", "\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\171\224\184\165\224\184\154\224\184\171\224\184\165\224\184\181\224\184\129 +5.6%" },
		["awakeSpecial"] = { "Strike the rear enemy twice and inflict Decay. Leave a shadow that evades one normal hit for 3.5s.", "\224\184\159\224\184\177\224\184\153\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\185\129\224\184\153\224\184\167\224\184\171\224\184\165\224\184\177\224\184\135 2 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136\224\184\170\224\184\173\224\184\135\224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\149\224\184\180\224\184\148\224\184\170\224\184\150\224\184\178\224\184\153\224\184\176\224\184\170\224\184\165\224\184\178\224\184\162 4 \224\184\167\224\184\180 \224\184\170\224\184\163\224\185\137\224\184\178\224\184\135\224\185\128\224\184\135\224\184\178\224\184\138\224\185\136\224\184\167\224\184\162\224\184\171\224\184\165\224\184\154\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180 1 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\160\224\184\178\224\184\162\224\185\131\224\184\153 3.5 \224\184\167\224\184\180" }
	},
	["seolhwa"] = {
		["passive"] = { "+10.5% energy gain.", "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +10.5%" },
		["special"] = { "Restore 15.4% max HP plus 45.5% of HP lost during the cast to the weakest ally.", "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 15.4% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\154\224\184\167\224\184\129\224\184\173\224\184\181\224\184\129 45.5% \224\184\130\224\184\173\224\184\135 HP \224\184\151\224\184\181\224\185\136\224\185\128\224\184\170\224\184\181\224\184\162\224\185\132\224\184\155\224\184\163\224\184\176\224\184\171\224\184\167\224\185\136\224\184\178\224\184\135\224\184\163\224\185\136\224\184\178\224\184\162" },
		["awakeSpecial"] = { "Restore 15.4% max HP plus 45.5% of HP lost during the cast to the weakest ally. Overhealing becomes a 5s shield, up to 15.4% max HP.", "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\151\224\184\181\224\185\136\224\184\161\224\184\181\224\184\170\224\184\177\224\184\148\224\184\170\224\185\136\224\184\167\224\184\153 HP \224\184\149\224\185\136\224\184\179\224\184\170\224\184\184\224\184\148 15.4% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\154\224\184\167\224\184\129\224\184\173\224\184\181\224\184\129 45.5% \224\184\130\224\184\173\224\184\135 HP \224\184\151\224\184\181\224\185\136\224\185\128\224\184\170\224\184\181\224\184\162\224\185\132\224\184\155\224\184\163\224\184\176\224\184\171\224\184\167\224\185\136\224\184\178\224\184\135\224\184\163\224\185\136\224\184\178\224\184\162 \224\184\174\224\184\181\224\184\165\224\184\170\224\185\136\224\184\167\224\184\153\224\185\128\224\184\129\224\184\180\224\184\153\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\185\128\224\184\155\224\185\135\224\184\153\224\185\130\224\184\165\224\185\136\224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180 \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 15.4% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" }
	},
	["sooyoung"] = {
		["passive"] = { "+5.6% dodge. The first direct hit survived each wave grants a shield equal to 8.4% max HP.", "\224\184\171\224\184\165\224\184\154\224\184\171\224\184\165\224\184\181\224\184\129 +5.6% \224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\163\224\184\173\224\184\148\224\184\136\224\184\178\224\184\129\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\163\224\184\129\224\184\130\224\184\173\224\184\135\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\185\128\224\184\167\224\184\159 \224\185\132\224\184\148\224\185\137\224\185\130\224\184\165\224\185\136 8.4% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" }
	},
	["squire"] = {
		["passive"] = { "Takes 9% less damage and starts every wave with a 9% HP shield.", "\224\184\163\224\184\177\224\184\154\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\165\224\184\148\224\184\165\224\184\135 9% \224\185\129\224\184\165\224\184\176\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\185\128\224\184\167\224\184\159\224\184\148\224\185\137\224\184\167\224\184\162\224\185\130\224\184\165\224\185\136 9% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148" },
		["special"] = { "Shield the team for 12% max HP. Taunt for 2.4s and reduce incoming damage to yourself by 15% for 4s.", "\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 12% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184 2.4 \224\184\167\224\184\180 \224\185\129\224\184\165\224\184\176\224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\184\181\224\185\136\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135\224\184\163\224\184\177\224\184\154 15% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Shield the team for 18.75% max HP. Taunt for 2.4s. For 4s, reduce damage to yourself by 15% and allies by 9%.", "\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 18.75% \224\184\130\224\184\173\224\184\135 HP \224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 \224\184\162\224\184\177\224\185\136\224\184\167\224\184\162\224\184\184 2.4 \224\184\167\224\184\180 \224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\184\181\224\185\136\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135\224\184\163\224\184\177\224\184\154 15% \224\185\129\224\184\165\224\184\176\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\184\163\224\184\177\224\184\154 9% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" }
	},
	["strategist"] = {
		["passive"] = { "From battle start, the team gains +7% attack speed and +7% energy gain.", "\224\184\149\224\184\177\224\185\137\224\184\135\224\185\129\224\184\149\224\185\136\224\185\128\224\184\163\224\184\180\224\185\136\224\184\161\224\184\149\224\185\136\224\184\173\224\184\170\224\184\185\224\185\137 \224\184\151\224\184\184\224\184\129\224\184\132\224\184\153\224\185\131\224\184\153\224\184\151\224\184\181\224\184\161\224\185\132\224\184\148\224\185\137\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +7% \224\185\129\224\184\165\224\184\176\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\159\224\184\183\224\185\137\224\184\153\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 +7%" },
		["special"] = { "Beta assists the Lighthouse calculation. The relay grants team Haste and 17.5 energy. Khun then uses ice shinsu to freeze the front enemy.", "\224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\184\176\224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 17.5 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162 \224\184\136\224\184\178\224\184\129\224\184\153\224\184\177\224\185\137\224\184\153\224\185\129\224\184\138\224\185\136\224\185\129\224\184\130\224\185\135\224\184\135\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178" },
		["awakeSpecial"] = { "Grant the team 26.25% Haste for 5s and 17.5 energy. Freeze the front enemy for 0.7s before the spear hits.", "\224\185\128\224\184\163\224\185\136\224\184\135\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161 26.25% \224\184\153\224\184\178\224\184\153 5 \224\184\167\224\184\180 \224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\184\135\224\184\178\224\184\153 17.5 \224\184\171\224\184\153\224\185\136\224\184\167\224\184\162 \224\185\129\224\184\138\224\185\136\224\185\129\224\184\130\224\185\135\224\184\135\224\185\129\224\184\153\224\184\167\224\184\171\224\184\153\224\185\137\224\184\178 0.7 \224\184\167\224\184\180 \224\185\129\224\184\165\224\185\137\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\148\224\185\137\224\184\167\224\184\162\224\184\171\224\184\173\224\184\129" }
	},
	["vasco"] = {
		["passive"] = { "+7.8% special damage.", "\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 +7.8%" },
		["special"] = { "Smash the shield before striking. Gain 9.6% Might for 4s.", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136\224\184\129\224\185\136\224\184\173\224\184\153\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 \224\185\129\224\184\165\224\185\137\224\184\167\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\130\224\184\173\224\184\135\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 9.6% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Smash the shield before striking. Gain 9.6% Might for 4s. If a shield breaks, grant Might to every ally.", "\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136\224\184\129\224\185\136\224\184\173\224\184\153\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 \224\185\129\224\184\165\224\185\137\224\184\167\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\130\224\184\173\224\184\135\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135 9.6% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180 \224\184\171\224\184\178\224\184\129\224\184\151\224\184\179\224\184\165\224\184\178\224\184\162\224\185\130\224\184\165\224\185\136\224\185\132\224\184\148\224\185\137 \224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161\224\184\136\224\184\176\224\185\132\224\184\148\224\185\137\224\184\154\224\184\177\224\184\159\224\184\153\224\184\181\224\185\137" }
	},
	["waveborn"] = {
		["passive"] = { "Every normal attack permanently adds 1.6% attack for this wave, up to 16%.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 ATK 1.6% \224\184\170\224\184\176\224\184\170\224\184\161\224\184\170\224\184\185\224\184\135\224\184\170\224\184\184\224\184\148 16% \224\184\136\224\184\153\224\184\136\224\184\154\224\185\128\224\184\167\224\184\159" },
		["awakeSpecial"] = { "Six pulses and a final burst hit all enemies. Each hit applies 28% Slow for 4s.", "\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148 6 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\185\129\224\184\165\224\185\137\224\184\167\224\184\163\224\184\176\224\185\128\224\184\154\224\184\180\224\184\148\224\184\155\224\184\180\224\184\148\224\184\151\224\185\137\224\184\178\224\184\162\224\184\173\224\184\181\224\184\129\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\185\129\224\184\149\224\185\136\224\184\165\224\184\176\224\184\174\224\184\180\224\184\149\224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\138\224\185\137\224\184\178\224\184\165\224\184\135 28% \224\184\153\224\184\178\224\184\153 4 \224\184\167\224\184\180" }
	},
	["white"] = {
		["passive"] = { "Recovers 5.6% of damage dealt as health.", "\224\184\148\224\184\185\224\184\148\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148 5.6% \224\184\136\224\184\178\224\184\129\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135\224\184\151\224\184\181\224\185\136\224\184\151\224\184\179\224\185\132\224\184\148\224\185\137" }
	},
	["yuri"] = {
		["passive"] = { "Normal attacks recharge 8% faster.", "\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161 8%" }
	},
	["zack"] = {
		["passive"] = { "+7% damage reduction.", "\224\184\165\224\184\148\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 7%" },
		["special"] = { "Reduce the next three direct hits by 24.5% within 6s.", "\224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135\224\184\151\224\184\181\224\185\136\224\184\149\224\184\153\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 24.5% \224\184\170\224\184\179\224\184\171\224\184\163\224\184\177\224\184\154 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\160\224\184\178\224\184\162\224\185\131\224\184\153 6 \224\184\167\224\184\180" },
		["awakeSpecial"] = { "Reduce the next three direct hits by 24.5% within 6s. Guard adjacent teammates on your own squad too.", "\224\184\165\224\184\148\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\185\130\224\184\148\224\184\162\224\184\149\224\184\163\224\184\135\224\184\151\224\184\181\224\185\136\224\184\149\224\184\153\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154 24.5% \224\184\170\224\184\179\224\184\171\224\184\163\224\184\177\224\184\154 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\150\224\184\177\224\184\148\224\185\132\224\184\155\224\184\160\224\184\178\224\184\162\224\185\131\224\184\153 6 \224\184\167\224\184\180 \224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153\224\185\131\224\184\153\224\184\138\224\185\136\224\184\173\224\184\135\224\184\149\224\184\180\224\184\148\224\184\129\224\184\177\224\184\153\224\184\130\224\184\173\224\184\135\224\184\151\224\184\181\224\184\161\224\184\149\224\184\177\224\184\167\224\185\128\224\184\173\224\184\135\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\156\224\184\165\224\184\153\224\184\181\224\185\137\224\184\148\224\185\137\224\184\167\224\184\162" }
	}
}) do
	local v1133 = table.clone(v_u_1.Heroes[v1131])
	local v1134 = table.clone(v_u_1.AwakenedKits[v1131])
	local v1135 = v_u_1.Heroes
	local v1136 = v_u_1.AwakenedKits
	v1135[v1131] = v1133
	v1136[v1131] = v1134
	local v1137 = v1132.passive
	if v1137 then
		v1133.passiveText = v1137[1]
		v_u_1.EffectDescriptions[v1137[1]] = v1137[2]
	end
	local v1138 = v1132.special
	if v1138 then
		v1133.specialText = v1138[1]
		v_u_1.EffectDescriptions[v1138[1]] = v1138[2]
	end
	local v1139 = v1132.awakeSpecial
	if v1139 then
		v1134.specialText = v1139[1]
		v_u_1.EffectDescriptions[v1139[1]] = v1139[2]
	end
	v1130(v1131, v1134, true)
	v1130(v1131, v1133, false)
	local v1140 = v1132.awakePassive
	if v1140 then
		v1134.passiveText = v1140[1]
		v_u_1.EffectDescriptions[v1140[1]] = v1140[2]
	end
	local v1141 = v1132.normal
	if v1141 then
		v1133.attackText = v1141[1]
		v_u_1.EffectDescriptions[v1141[1]] = v1141[2]
	end
	local v1142 = v1132.awakeNormal
	if not v1142 then
		continue
	end
	v1134.attackText = v1142[1]
	v_u_1.EffectDescriptions[v1142[1]] = v1142[2]
end
v_u_1.LegendArts = require(script.Parent.LegendArts)
v_u_1.LegendArts.Install(v_u_1)
local v1143 = v_u_1.Heroes.sage
local v1144 = v_u_1.Heroes.enryu
v1143.npcPassiveStats = v1143.passiveStats or {}
v1144.npcPassiveStats = v1144.passiveStats or {}
local function v1153(p1145, p1146, p1147, p1148) -- name: renewal
	-- upvalues: (copy) v_u_1
	p1145.passiveStats = {
		["spd"] = p1146 / 100
	}
	p1145.renewalKick = p1147 / 100
	p1145.renewalBoss = p1148 / 100
	local v1149 = ("+%d%% attack speed, +%d%% direct damage to bosses. Every 3rd normal adds a %d%% ATK kick. Count carries across waves."):format(p1146, p1148, p1147)
	local v1150 = ("\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\163\224\185\135\224\184\167\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181 +%d%% \224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\149\224\184\163\224\184\135\224\184\149\224\185\136\224\184\173\224\184\154\224\184\173\224\184\170 +%d%% \224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\132\224\184\163\224\184\154 3 \224\184\132\224\184\163\224\184\177\224\185\137\224\184\135 \224\185\128\224\184\149\224\184\176\224\185\128\224\184\170\224\184\163\224\184\180\224\184\161 %d%% ATK \224\184\153\224\184\177\224\184\154\224\184\149\224\185\136\224\184\173\224\184\130\224\185\137\224\184\178\224\184\161\224\185\128\224\184\167\224\184\159"):format(p1146, p1148, p1147)
	p1145.passiveText = v1149
	v_u_1.EffectDescriptions[v1149] = v1150
	local v1151 = ("Strike with Yeoui. Every 3rd normal adds a kick for %d%% ATK."):format(p1147)
	local v1152 = ("\224\184\159\224\184\178\224\184\148\224\184\148\224\185\137\224\184\167\224\184\162\224\184\129\224\184\163\224\184\176\224\184\154\224\184\173\224\184\135 \224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\155\224\184\129\224\184\149\224\184\180\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\185\128\224\184\149\224\184\176\224\184\139\224\185\137\224\184\179 %d%% ATK"):format(p1147)
	p1145.attackText = v1151
	v_u_1.EffectDescriptions[v1151] = v1152
end
local function v1159(p1154, p1155, p1156) -- name: tower
	-- upvalues: (copy) v_u_1
	p1154.passiveStats = {
		["sp"] = p1155 / 100,
		["crit"] = p1156 / 100
	}
	local v1157 = ("+%d%% special damage and +%d%% critical chance."):format(p1155, p1156)
	local v1158 = ("\224\184\132\224\184\167\224\184\178\224\184\161\224\185\128\224\184\170\224\184\181\224\184\162\224\184\171\224\184\178\224\184\162\224\184\151\224\185\136\224\184\178\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169 +%d%% \224\185\129\224\184\165\224\184\176\224\185\130\224\184\173\224\184\129\224\184\178\224\184\170\224\184\132\224\184\163\224\184\180\224\184\149\224\184\180\224\184\132\224\184\173\224\184\165 +%d%%"):format(p1155, p1156)
	p1154.passiveText = v1157
	v_u_1.EffectDescriptions[v1157] = v1158
end
v1153(v1143, 8, 120, 10)
v1153(v_u_1.AwakenedKits.sage, 12, 180, 15)
local v1160 = v_u_1.AwakenedKits.sage
v1143.attackName = "TRIPLE HWECHOOK"
v_u_1.EffectDescriptions["TRIPLE HWECHOOK"] = "\224\185\128\224\184\149\224\184\176\224\184\171\224\184\161\224\184\184\224\184\153\224\184\170\224\184\178\224\184\161\224\184\136\224\184\177\224\184\135\224\184\171\224\184\167\224\184\176"
v1143.special = "YEOUI / HORIZON BREAK"
v_u_1.EffectDescriptions["YEOUI / HORIZON BREAK"] = "\224\184\162\224\184\173\224\184\173\224\184\181 / \224\184\151\224\184\165\224\184\178\224\184\162\224\184\130\224\184\173\224\184\154\224\184\159\224\185\137\224\184\178"
v1143.attackText = "Strike with Yeoui. Every third attack triggers a triple kick with one bonus hit for 120% ATK."
v_u_1.EffectDescriptions["Strike with Yeoui. Every third attack triggers a triple kick with one bonus hit for 120% ATK."] = "\224\184\159\224\184\178\224\184\148\224\184\148\224\185\137\224\184\167\224\184\162\224\184\162\224\184\173\224\184\173\224\184\181 \224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\184\173\224\184\173\224\184\129\224\184\151\224\185\136\224\184\178\224\185\128\224\184\149\224\184\176\224\184\170\224\184\178\224\184\161\224\184\136\224\184\177\224\184\135\224\184\171\224\184\167\224\184\176 \224\185\128\224\184\170\224\184\163\224\184\180\224\184\161\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136 120% ATK \224\184\171\224\184\153\224\184\182\224\185\136\224\184\135\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135"
v1143.specialText = "Extend Yeoui, slam the target, then strike the remaining enemies with a shockwave."
v_u_1.EffectDescriptions["Extend Yeoui, slam the target, then strike the remaining enemies with a shockwave."] = "\224\184\162\224\184\183\224\184\148\224\184\162\224\184\173\224\184\173\224\184\181\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\185\129\224\184\165\224\185\137\224\184\167\224\184\159\224\184\178\224\184\148\224\184\139\224\185\137\224\184\179\224\185\131\224\184\170\224\185\136\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162 \224\184\132\224\184\165\224\184\183\224\185\136\224\184\153\224\184\129\224\184\163\224\184\176\224\185\129\224\184\151\224\184\129\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\149\224\184\177\224\184\167\224\184\173\224\184\183\224\185\136\224\184\153"
v1160.attackName = "GEUNDOOWUN / THUNDERSTEP"
v_u_1.EffectDescriptions["GEUNDOOWUN / THUNDERSTEP"] = "\224\184\129\224\184\182\224\184\153\224\184\148\224\184\185\224\184\173\224\184\184\224\184\153 / \224\184\129\224\185\137\224\184\178\224\184\167\224\184\173\224\184\177\224\184\170\224\184\153\224\184\181"
v1160.attackText = "Strike with Yeoui. Every third attack launches a cloud kick with one bonus hit for 180% ATK."
v_u_1.EffectDescriptions["Strike with Yeoui. Every third attack launches a cloud kick with one bonus hit for 180% ATK."] = "\224\184\159\224\184\178\224\184\148\224\184\148\224\185\137\224\184\167\224\184\162\224\184\162\224\184\173\224\184\173\224\184\181 \224\184\151\224\184\184\224\184\129\224\184\129\224\184\178\224\184\163\224\185\130\224\184\136\224\184\161\224\184\149\224\184\181\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\185\136 3 \224\185\128\224\184\171\224\184\162\224\184\181\224\184\162\224\184\154\224\185\128\224\184\161\224\184\134\224\185\128\224\184\149\224\184\176\224\184\170\224\184\178\224\184\162\224\184\159\224\185\137\224\184\178 \224\185\128\224\184\170\224\184\163\224\184\180\224\184\161\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136 180% ATK \224\184\171\224\184\153\224\184\182\224\185\136\224\184\135\224\184\132\224\184\163\224\184\177\224\185\137\224\184\135"
v1160.special = "YEOUI / HEAVENBREAKER"
v_u_1.EffectDescriptions["YEOUI / HEAVENBREAKER"] = "\224\184\162\224\184\173\224\184\173\224\184\181 / \224\184\158\224\184\180\224\184\158\224\184\178\224\184\129\224\184\169\224\184\178\224\184\170\224\184\167\224\184\163\224\184\163\224\184\132\224\185\140"
v1160.specialText = "Call lightning and drop giant Yeoui on the target. Thunder strikes all enemies and stuns for 0.6s."
v_u_1.EffectDescriptions["Call lightning and drop giant Yeoui on the target. Thunder strikes all enemies and stuns for 0.6s."] = "\224\185\128\224\184\163\224\184\181\224\184\162\224\184\129\224\184\170\224\184\178\224\184\162\224\184\159\224\185\137\224\184\178\224\185\129\224\184\165\224\184\176\224\184\151\224\184\180\224\185\137\224\184\135\224\184\162\224\184\173\224\184\173\224\184\181\224\184\162\224\184\177\224\184\129\224\184\169\224\185\140\224\185\131\224\184\170\224\185\136\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\161\224\184\178\224\184\162 \224\184\136\224\184\178\224\184\129\224\184\153\224\184\177\224\185\137\224\184\153\224\184\156\224\185\136\224\184\178\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148\224\185\129\224\184\165\224\184\176\224\184\151\224\184\179\224\185\131\224\184\171\224\185\137\224\184\170\224\184\149\224\184\177\224\184\153 0.6 \224\184\167\224\184\180\224\184\153\224\184\178\224\184\151\224\184\181"
v_u_1.Heroes.waveborn.attackName = "DRAGON\'S BREATH"
v_u_1.EffectDescriptions["DRAGON\'S BREATH"] = "\224\184\165\224\184\161\224\184\171\224\184\178\224\184\162\224\185\131\224\184\136\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163"
v_u_1.AwakenedKits.waveborn.attackName = "WATER DRAGON"
v_u_1.EffectDescriptions["WATER DRAGON"] = "\224\184\161\224\184\177\224\184\135\224\184\129\224\184\163\224\184\167\224\184\178\224\184\163\224\184\181"
v_u_1.Heroes.arbiter.attackName = "FIST OF THE BLACK TURTLE"
v_u_1.EffectDescriptions["FIST OF THE BLACK TURTLE"] = "\224\184\171\224\184\161\224\184\177\224\184\148\224\185\128\224\184\149\224\185\136\224\184\178\224\184\148\224\184\179"
v_u_1.AwakenedKits.arbiter.attackName = "BASALTIC FIST / ATTRACTION"
v_u_1.EffectDescriptions["BASALTIC FIST / ATTRACTION"] = "\224\184\171\224\184\161\224\184\177\224\184\148\224\185\128\224\184\149\224\185\136\224\184\178\224\184\148\224\184\179 / \224\185\129\224\184\163\224\184\135\224\184\148\224\184\182\224\184\135\224\184\148\224\184\185\224\184\148"
v1159(v1144, 24, 8)
v1159(v_u_1.AwakenedKits.enryu, 30, 10)
local v1161 = {
	["shadow"] = {
		{ 213 },
		{
			376.3,
			106.3,
			106.3,
			106.3
		}
	},
	["reader"] = {
		{},
		{}
	},
	["squire"] = {
		{},
		{}
	},
	["healer"] = {
		{},
		{}
	},
	["blade"] = {
		{
			176,
			176,
			176,
			176
		},
		{
			340,
			80,
			80,
			80
		}
	},
	["strategist"] = {
		{},
		{ 122.5 }
	},
	["waveborn"] = {
		{
			180,
			180,
			180,
			180
		},
		{
			320,
			320,
			320,
			320
		}
	},
	["regressor"] = {
		{ 362 },
		{ 525 }
	},
	["beast"] = {
		{ 240 },
		{ 406 }
	},
	["artisan"] = {
		{ 228 },
		{
			442.6,
			92.8,
			92.8,
			92.8
		}
	},
	["heiress"] = {
		{
			126,
			126,
			126,
			126
		},
		{
			183.8,
			183.8,
			183.8,
			183.8
		}
	},
	["bulwark"] = {
		{ 132 },
		{
			225,
			60,
			60,
			60
		}
	},
	["bloodwing"] = {
		{ 196 },
		{ 262.5 }
	},
	["arbiter"] = {
		{
			152,
			152,
			152,
			152
		},
		{
			360,
			100,
			100,
			100
		}
	},
	["sage"] = {
		{
			400,
			110,
			110,
			110
		},
		{
			650,
			150,
			150,
			150
		}
	},
	["chung"] = {
		{
			246.4,
			64,
			64,
			64
		},
		{
			308,
			80,
			80,
			80
		}
	},
	["cheon"] = {
		{
			315,
			90,
			90,
			90
		},
		{
			393.8,
			112.5,
			112.5,
			112.5
		}
	},
	["gongja"] = {
		{ 184 },
		{ 230 }
	},
	["lloyd"] = {
		{
			59.5,
			59.5,
			59.5,
			59.5
		},
		{
			74.4,
			74.4,
			74.4,
			74.4
		}
	},
	["hansoo"] = {
		{ 264 },
		{ 330 }
	},
	["sooyoung"] = {
		{
			210,
			133,
			133,
			133
		},
		{
			262.5,
			166.3,
			166.3,
			166.3
		}
	},
	["sangah"] = {
		{
			59.5,
			59.5,
			59.5,
			59.5
		},
		{
			74.4,
			74.4,
			74.4,
			74.4
		}
	},
	["thomas"] = {
		{ 307 },
		{
			362.5,
			260,
			260,
			260
		}
	},
	["gunhee"] = {
		{ 172 },
		{
			266.4,
			120,
			120,
			120
		}
	},
	["jongin"] = {
		{ 178.5 },
		{
			255.5,
			131.2,
			131.2,
			131.2
		}
	},
	["dongsoo"] = {
		{ 197.4 },
		{ 270 }
	},
	["yuri"] = {
		{ 224 },
		{
			234,
			234,
			234,
			234
		}
	},
	["urek"] = {
		{ 290 },
		{
			385,
			185,
			185,
			185
		}
	},
	["white"] = {
		{ 220.8 },
		{
			312,
			135,
			135,
			135
		}
	},
	["karaka"] = {
		{ 172 },
		{
			172,
			172,
			172,
			172
		}
	},
	["gun"] = {
		{ 337.8 },
		{ 572.7 }
	},
	["goo"] = {
		{
			208,
			208,
			208,
			208
		},
		{
			407.5,
			260,
			260,
			260
		}
	},
	["johan"] = {
		{ 176, 105.6 },
		{
			220,
			236,
			104,
			104
		}
	},
	["zack"] = {
		{},
		{}
	},
	["vasco"] = {
		{ 159 },
		{ 198.8 }
	},
	["jooheon"] = {
		{ 191 },
		{ 238.7 }
	},
	["chloe"] = {
		{},
		{}
	},
	["julian"] = {
		{ 136.5 },
		{ 170.6 }
	},
	["seolah"] = {
		{ 183.4 },
		{ 229.3 }
	},
	["jaeha"] = {
		{},
		{}
	},
	["enryu"] = { v_u_1.HighArts.EnryuImpacts(false), v_u_1.HighArts.EnryuImpacts(true) },
	["evan"] = {
		{},
		{}
	},
	["endorsi"] = {
		{ 217.6 },
		{ 272 }
	},
	["ran"] = {
		{ 182 },
		{ 227.5 }
	},
	["hwaryun"] = {
		{},
		{}
	},
	["desir"] = {
		{},
		{}
	},
	["minbyung"] = {
		{},
		{}
	},
	["romantica"] = {
		{ 144.2 },
		{ 180.3 }
	},
	["seolhwa"] = {
		{},
		{}
	},
	["akari"] = {
		{},
		{}
	},
	["irene"] = {
		{
			150,
			75,
			75,
			75
		},
		{
			187.5,
			93.8,
			93.8,
			93.8
		}
	}
}
local v1162 = {}
v_u_1.EffectDescriptions["DEBUFF + SHIELD"] = "\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\185\129\224\184\165\224\184\176\224\185\131\224\184\171\224\185\137\224\185\130\224\184\165\224\185\136"
v1162.reader = "DEBUFF + SHIELD"
v_u_1.EffectDescriptions["TEAM SHIELD"] = "\224\185\130\224\184\165\224\185\136\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161"
v1162.squire = "TEAM SHIELD"
v_u_1.EffectDescriptions["TEAM HEAL"] = "\224\184\174\224\184\181\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161"
v1162.healer = "TEAM HEAL"
v_u_1.EffectDescriptions["TEAM BUFF + CONTROL"] = "\224\184\154\224\184\177\224\184\159\224\184\151\224\184\181\224\184\161\224\185\129\224\184\165\224\184\176\224\184\132\224\184\184\224\184\161\224\184\168\224\184\177\224\184\149\224\184\163\224\184\185"
v1162.strategist = "TEAM BUFF + CONTROL"
v_u_1.EffectDescriptions.GUARD = "\224\184\155\224\185\137\224\184\173\224\184\135\224\184\129\224\184\177\224\184\153"
v1162.zack = "GUARD"
v_u_1.EffectDescriptions["SINGLE HEAL"] = "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
v1162.chloe = "SINGLE HEAL"
v_u_1.EffectDescriptions["ALLY ENERGY"] = "\224\185\128\224\184\149\224\184\180\224\184\161\224\184\158\224\184\165\224\184\177\224\184\135\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\153"
v1162.jaeha = "ALLY ENERGY"
v_u_1.EffectDescriptions["ROW HEAL"] = "\224\184\174\224\184\181\224\184\165\224\184\151\224\184\177\224\185\137\224\184\135\224\185\129\224\184\150\224\184\167"
v1162.evan = "ROW HEAL"
v_u_1.EffectDescriptions["MARK + HEAL"] = "\224\184\151\224\184\179\224\185\128\224\184\132\224\184\163\224\184\183\224\185\136\224\184\173\224\184\135\224\184\171\224\184\161\224\184\178\224\184\162\224\185\129\224\184\165\224\184\176\224\184\174\224\184\181\224\184\165"
v1162.hwaryun = "MARK + HEAL"
v_u_1.EffectDescriptions["TEAM DEFENSE"] = "\224\184\155\224\185\137\224\184\173\224\184\135\224\184\129\224\184\177\224\184\153\224\184\151\224\184\177\224\185\137\224\184\135\224\184\151\224\184\181\224\184\161"
v1162.desir = "TEAM DEFENSE"
v_u_1.EffectDescriptions["TEAM CLEANSE + BUFF"] = "\224\184\165\224\185\137\224\184\178\224\184\135\224\184\148\224\184\181\224\184\154\224\184\177\224\184\159\224\185\129\224\184\165\224\184\176\224\184\154\224\184\177\224\184\159\224\184\151\224\184\181\224\184\161"
v1162.minbyung = "TEAM CLEANSE + BUFF"
v_u_1.EffectDescriptions["SINGLE HEAL"] = "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
v1162.seolhwa = "SINGLE HEAL"
v_u_1.EffectDescriptions["ROW REGEN"] = "\224\184\159\224\184\183\224\185\137\224\184\153\224\185\128\224\184\165\224\184\183\224\184\173\224\184\148\224\184\151\224\184\177\224\185\137\224\184\135\224\185\129\224\184\150\224\184\167"
v1162.akari = "ROW REGEN"
for v1163, v1164 in pairs(v1161) do
	for v1165, v1166 in ipairs(v1164) do
		local v1167 = v_u_1.Kit(v1163, v1165 == 2)
		local v1168 = table.clone(v1165 == 1 and v_u_1.Heroes[v1163] or v_u_1.AwakenedKits[v1163])
		if v1165 == 1 then
			v_u_1.Heroes[v1163] = v1168
		else
			v_u_1.AwakenedKits[v1163] = v1168
		end
		local v1169, v1170, v1171, v1172, v1173, v1174, v1175, v1176, v1177, v1178, v1179, v1180, v1181, v1182, v1183
		if v1167.role == "healer" then
			v_u_1.EffectDescriptions["SINGLE HEAL"] = "\224\184\174\224\184\181\224\184\165\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
			v1169 = "SINGLE HEAL"
			if v1169 then
				v1168.attackType = v1169
				if #v1166 == 0 then
					v1170 = v1162[v1163]
					if not v1170 then
						v_u_1.EffectDescriptions.SUPPORT = "\224\184\170\224\184\153\224\184\177\224\184\154\224\184\170\224\184\153\224\184\184\224\184\153"
						v1170 = "SUPPORT"
					end
					v1168.ultInfo = v1170
				else
					v1171 = v1166[1]
					v1172 = tostring(v1171) .. "%"
					if #v1166 == 1 then
						v1173 = "SINGLE  ~" .. v1172 .. " ATK"
						v1174 = "\224\184\149\224\184\181\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167  ~" .. v1172 .. " ATK"
						v_u_1.EffectDescriptions[v1173] = v1174
						v1168.ultInfo = v1173
					elseif v1163 == "johan" then
						v1175 = v1165 == 1 and "176% / 105.6%" or "220% / 236% / 104%"
						v1176 = "PIERCE  ~" .. v1175 .. " ATK"
						v1177 = "\224\184\151\224\184\176\224\184\165\224\184\184\224\184\171\224\184\165\224\184\178\224\184\162\224\185\128\224\184\155\224\185\137\224\184\178  ~" .. v1175 .. " ATK"
						v_u_1.EffectDescriptions[v1176] = v1177
						v1168.ultInfo = v1176
					elseif v1166[1] == v1166[2] then
						v1178 = "AREA  ~" .. v1172 .. " ATK EACH"
						v1179 = "\224\184\149\224\184\181\224\184\171\224\184\161\224\184\185\224\185\136  ~" .. v1172 .. " ATK \224\184\149\224\185\136\224\184\173\224\184\149\224\184\177\224\184\167"
						v_u_1.EffectDescriptions[v1178] = v1179
						v1168.ultInfo = v1178
					else
						v1180 = v1166[2]
						v1181 = tostring(v1180) .. "%"
						v1182 = "MAIN ~" .. v1172 .. " / AREA ~" .. v1181 .. " ATK"
						v1183 = "\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\165\224\184\177\224\184\129 ~" .. v1172 .. " / \224\184\149\224\184\177\224\184\167\224\184\173\224\184\183\224\185\136\224\184\153 ~" .. v1181 .. " ATK"
						v_u_1.EffectDescriptions[v1182] = v1183
						v1168.ultInfo = v1182
					end
				end
			else
				if v1163 ~= "enryu" then
					v_u_1.EffectDescriptions.SINGLE = "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
					v1169 = "SINGLE"
					goto l1
				end
				v_u_1.EffectDescriptions["SINGLE + AREA"] = "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167\224\185\129\224\184\165\224\184\176\224\184\171\224\184\161\224\184\185\224\185\136"
				v1169 = "SINGLE + AREA"
				if not v1169 then
					v_u_1.EffectDescriptions.SINGLE = "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
					v1169 = "SINGLE"
					goto l1
				end
				::l2::
				v1168.attackType = v1169
				if #v1166 == 0 then
					v1170 = v1162[v1163]
					if not v1170 then
						v_u_1.EffectDescriptions.SUPPORT = "\224\184\170\224\184\153\224\184\177\224\184\154\224\184\170\224\184\153\224\184\184\224\184\153"
						v1170 = "SUPPORT"
					end
					v1168.ultInfo = v1170
				else
					v1171 = v1166[1]
					v1172 = tostring(v1171) .. "%"
					if #v1166 == 1 then
						v1173 = "SINGLE  ~" .. v1172 .. " ATK"
						v1174 = "\224\184\149\224\184\181\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167  ~" .. v1172 .. " ATK"
						v_u_1.EffectDescriptions[v1173] = v1174
						v1168.ultInfo = v1173
					elseif v1163 == "johan" then
						v1175 = v1165 == 1 and "176% / 105.6%" or "220% / 236% / 104%"
						v1176 = "PIERCE  ~" .. v1175 .. " ATK"
						v1177 = "\224\184\151\224\184\176\224\184\165\224\184\184\224\184\171\224\184\165\224\184\178\224\184\162\224\185\128\224\184\155\224\185\137\224\184\178  ~" .. v1175 .. " ATK"
						v_u_1.EffectDescriptions[v1176] = v1177
						v1168.ultInfo = v1176
					elseif v1166[1] == v1166[2] then
						v1178 = "AREA  ~" .. v1172 .. " ATK EACH"
						v1179 = "\224\184\149\224\184\181\224\184\171\224\184\161\224\184\185\224\185\136  ~" .. v1172 .. " ATK \224\184\149\224\185\136\224\184\173\224\184\149\224\184\177\224\184\167"
						v_u_1.EffectDescriptions[v1178] = v1179
						v1168.ultInfo = v1178
					else
						v1180 = v1166[2]
						v1181 = tostring(v1180) .. "%"
						v1182 = "MAIN ~" .. v1172 .. " / AREA ~" .. v1181 .. " ATK"
						v1183 = "\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\165\224\184\177\224\184\129 ~" .. v1172 .. " / \224\184\149\224\184\177\224\184\167\224\184\173\224\184\183\224\185\136\224\184\153 ~" .. v1181 .. " ATK"
						v_u_1.EffectDescriptions[v1182] = v1183
						v1168.ultInfo = v1182
					end
				end
			end
		else
			if v1163 == "enryu" then
				v_u_1.EffectDescriptions["SINGLE + AREA"] = "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167\224\185\129\224\184\165\224\184\176\224\184\171\224\184\161\224\184\185\224\185\136"
				v1169 = "SINGLE + AREA"
				if v1169 then
					goto l2
				end
				v_u_1.EffectDescriptions.SINGLE = "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
				v1169 = "SINGLE"
			else
				v_u_1.EffectDescriptions.SINGLE = "\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167"
				v1169 = "SINGLE"
			end
			::l1::
			v1168.attackType = v1169
			if #v1166 == 0 then
				v1170 = v1162[v1163]
				if not v1170 then
					v_u_1.EffectDescriptions.SUPPORT = "\224\184\170\224\184\153\224\184\177\224\184\154\224\184\170\224\184\153\224\184\184\224\184\153"
					v1170 = "SUPPORT"
				end
				v1168.ultInfo = v1170
			else
				v1171 = v1166[1]
				v1172 = tostring(v1171) .. "%"
				if #v1166 == 1 then
					v1173 = "SINGLE  ~" .. v1172 .. " ATK"
					v1174 = "\224\184\149\224\184\181\224\185\128\224\184\148\224\184\181\224\185\136\224\184\162\224\184\167  ~" .. v1172 .. " ATK"
					v_u_1.EffectDescriptions[v1173] = v1174
					v1168.ultInfo = v1173
				elseif v1163 == "johan" then
					v1175 = v1165 == 1 and "176% / 105.6%" or "220% / 236% / 104%"
					v1176 = "PIERCE  ~" .. v1175 .. " ATK"
					v1177 = "\224\184\151\224\184\176\224\184\165\224\184\184\224\184\171\224\184\165\224\184\178\224\184\162\224\185\128\224\184\155\224\185\137\224\184\178  ~" .. v1175 .. " ATK"
					v_u_1.EffectDescriptions[v1176] = v1177
					v1168.ultInfo = v1176
				elseif v1166[1] == v1166[2] then
					v1178 = "AREA  ~" .. v1172 .. " ATK EACH"
					v1179 = "\224\184\149\224\184\181\224\184\171\224\184\161\224\184\185\224\185\136  ~" .. v1172 .. " ATK \224\184\149\224\185\136\224\184\173\224\184\149\224\184\177\224\184\167"
					v_u_1.EffectDescriptions[v1178] = v1179
					v1168.ultInfo = v1178
				else
					v1180 = v1166[2]
					v1181 = tostring(v1180) .. "%"
					v1182 = "MAIN ~" .. v1172 .. " / AREA ~" .. v1181 .. " ATK"
					v1183 = "\224\185\128\224\184\155\224\185\137\224\184\178\224\184\171\224\184\165\224\184\177\224\184\129 ~" .. v1172 .. " / \224\184\149\224\184\177\224\184\167\224\184\173\224\184\183\224\185\136\224\184\153 ~" .. v1181 .. " ATK"
					v_u_1.EffectDescriptions[v1182] = v1183
					v1168.ultInfo = v1182
				end
			end
		end
	end
end
v_u_1.EffectDescriptions["BASE DIRECT DAMAGE / NO CRIT, SP OR DAMAGE OVER TIME"] = "\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\149\224\184\163\224\184\135\224\184\158\224\184\183\224\185\137\224\184\153\224\184\144\224\184\178\224\184\153 \224\185\132\224\184\161\224\185\136\224\184\163\224\184\167\224\184\161\224\184\132\224\184\163\224\184\180 \224\184\154\224\184\177\224\184\159\224\184\173\224\184\177\224\184\165\224\184\149\224\184\180 \224\184\171\224\184\163\224\184\183\224\184\173\224\184\148\224\184\178\224\185\128\224\184\161\224\184\136\224\184\149\224\185\136\224\184\173\224\185\128\224\184\153\224\184\183\224\185\136\224\184\173\224\184\135"
v_u_1.UltNote = "BASE DIRECT DAMAGE / NO CRIT, SP OR DAMAGE OVER TIME"
require(script.Parent.RoseArt).Apply(v_u_1)
require(script.Parent.HunterDuoArt).Apply(v_u_1)
require(script.Parent.LegacyPassives).Install(v_u_1)
for _, v1184 in {
	"HanIslatRoster",
	"YurnetSidRoster",
	"FreyRoster",
	"KangWooRoster",
	"JinhyeokRoster"
} do
	require(script.Parent[v1184]).Install(v_u_1)
end
v_u_1.Heroes.hanislat.limited = true
v_u_1.Heroes.yurnet.limited = true
require(script.Parent.SeraRoster).Install(v_u_1)
v_u_1.UPD2Keys = {
	"jinhyeok",
	"frey",
	"hanislat",
	"yurnet",
	"kangwoo",
	"sera"
}
function v_u_1.IndexTotal() -- name: IndexTotal
	-- upvalues: (copy) v_u_1
	local v1185 = 0
	for _, v1186 in ipairs(v_u_1.HeroOrder) do
		if not v_u_1.IsHeroEnabled(v1186) or v_u_1.IsDivine(v1186) then
			continue
		end
		v1185 = v1185 + 1
	end
	return v1185
end
function v_u_1.VisibleRosterTotal(p1187) -- name: VisibleRosterTotal
	-- upvalues: (copy) v_u_1
	local v1188 = v_u_1.IndexTotal()
	for v1189 in pairs(p1187.heroes) do
		if not (v_u_1.IsHeroEnabled(v1189) and v_u_1.IsDivine(v1189)) then
			continue
		end
		v1188 = v1188 + 1
	end
	return v1188
end
function v_u_1.HiddenDivine(_, _) -- name: HiddenDivine
	return false
end
local v1190 = require(script.Parent.UD1Main)
v1190.Bind(v_u_1)
if script.Parent.Parent == game.ReplicatedStorage then
	v1190.Install(v_u_1)
end
if v_u_1.Heroes.ud1_tide and not v_u_1.UD1Combinations then
	require(script.Parent.UD1Combinations).Install(v_u_1)
end
v_u_1.Rarity[6] = v_u_1.Rarity[6] or {
	["name"] = "DIVINE",
	["stars"] = 9,
	["color"] = "#ffd4e7",
	["hp"] = 2520,
	["atk"] = 275
}
return v_u_1
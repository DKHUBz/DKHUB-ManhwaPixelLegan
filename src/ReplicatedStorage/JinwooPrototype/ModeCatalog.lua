-- Path : ReplicatedStorage.JinwooPrototype.ModeCatalog
local v1 = {
	{
		["id"] = "infinite",
		["name"] = "INFINITE",
		["short"] = "ENDLESS WAVES",
		["rules"] = "ENDLESS WAVES\nBOSS EVERY 5 WAVES\nOPTIONAL RESET AT A CHOSEN WAVE",
		["source"] = "Defs.BossEvery / MoreUI",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "story",
		["name"] = "STORY",
		["short"] = "CHAPTERS / STARS / LOOT",
		["rules"] = "65 STAGES / 13 CHAPTERS / 2 WORLDS\n3 WAVES PER STAGE\nNORMAL / HARD / NIGHTMARE / ABYSS\nABYSS IS FOR WORLD 2\n3 STARS: NO FIGHTER FALLS",
		["source"] = "Story / StoryUI",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "dungeon",
		["name"] = "DUNGEON",
		["short"] = "DRAFT / BOONS / CHESTS",
		["rules"] = "20 FLOORS / 4 ACTS\nPARTY UP TO 4\nDRAFT FROM 3 OPTIONS\nBOONS, CURSES AND CHEST CHOICES",
		["source"] = "Dungeon",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "raid",
		["name"] = "RAIDS",
		["short"] = "PARTY BOSS BATTLES",
		["rules"] = "PARTY UP TO 4 / 4 FIGHTERS PER SQUAD\nNORMAL / NIGHTMARE / ABYSS\nBOSS SET GEAR AND AWAKENING MEDALS\nSECRET ENCOUNTER CHANCES",
		["source"] = "Raid / RaidUI",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "bossrush",
		["name"] = "BOSS RUSH",
		["short"] = "10 BOSSES IN A ROW",
		["rules"] = "10 BOSSES BACK TO BACK\nHEAL 30% BETWEEN BOSSES\n1 HOUR COOLDOWN\nBEAST MODE / FURY / PARTIAL LOOT ON LOSS",
		["source"] = "BossRush",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "elementrush",
		["name"] = "ELEMENT RUSH",
		["short"] = "ELEMENTAL BOSS DOMAINS",
		["rules"] = "5 ELEMENTAL BOSSES\nTEAM OF 4\n3 REWARDED WINS PER DAY\nELEMENTAL DOMAINS AND CHARGED ATTACKS",
		["source"] = "ElemRush",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "worldboss",
		["name"] = "WORLD BOSS",
		["short"] = "SHARED BOSS / DAMAGE RANK",
		["rules"] = "EVENT EVERY 6 HOURS / OPEN FOR 1 HOUR\n5 MINUTE BATTLE LIMIT\nDAMAGE MILESTONES AND RANKING REWARDS\nESCAPE / GLOBAL HEALTH / LOOT BAGS",
		["source"] = "WorldBoss",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "arena",
		["name"] = "ARENA",
		["short"] = "RANKED AUTO BATTLES",
		["rules"] = "90 SECOND LIMIT / AUTO BATTLE\n6 RANKS / START AT 1,000 RATING\n20 FIGHTS PER DAY / ELO K = 32\nREFERENCE SNAPSHOT: RANKED ARENA CLOSED\nLIVE ARENA TOKEN RULES ALSO CAPTURED",
		["source"] = "Arena / ArenaLive / ArenaUI",
		["status"] = "COMING SOON"
	},
	{
		["id"] = "duel",
		["name"] = "DUELS",
		["short"] = "CHALLENGE ANOTHER PLAYER",
		["rules"] = "PLAYER CHALLENGE / ACCEPT OR DECLINE\n90 SECOND LIMIT / AUTO BATTLE\n20 SECOND REQUEST WINDOW\n5 SECOND COOLDOWN / 1x SPEED",
		["source"] = "Duel / DuelUI",
		["status"] = "COMING SOON"
	},
	["Extra"] = {
		{
			["id"] = "guildboss",
			["name"] = "GUILD BOSS",
			["rules"] = "DAILY GUILD BOSS\n60 SECOND BATTLE\n3 ATTEMPTS PER DAY\nNORMAL / HARD / NIGHTMARE\nSHARED GUILD DAMAGE AND LOOT",
			["source"] = "Guild / GuildUI",
			["status"] = "COMING SOON"
		},
		{
			["id"] = "dummy",
			["name"] = "DPS TEST",
			["rules"] = "TRAINING DUMMY\n60 / 120 / 180 SECOND TESTS\nDAMAGE AND DPS BREAKDOWN\nNO COMPETITIVE REWARDS",
			["source"] = "Defs.DummyTimes / DummyUI",
			["status"] = "COMING SOON"
		}
	},
	["ById"] = {}
}
for _, v2 in ipairs(v1) do
	v1.ById[v2.id] = v2
end
for _, v3 in ipairs(v1.Extra) do
	v1.ById[v3.id] = v3
end
return v1
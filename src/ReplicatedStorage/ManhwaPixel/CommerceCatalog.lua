-- Path : ReplicatedStorage.ManhwaPixel.CommerceCatalog
return {
	["salesEnabled"] = true,
	["lucky"] = nil,
	["dropUpgrade"] = nil,
	["capsules"] = nil,
	["firstPurchaseMultiplier"] = 2,
	["paidSummon"] = nil,
	["packs"] = nil,
	["passes"] = nil,
	["bundles"] = nil,
	["gifts"] = nil,
	["lucky"] = {
		["key"] = "lucky",
		["name"] = "Lucky 2x - 1 Hour",
		["robux"] = 189,
		["hours"] = 1,
		["id"] = 3755109102,
		["icon"] = 106329830381311
	},
	["dropUpgrade"] = {
		["key"] = "dropsUpgrade",
		["id"] = 3755098509,
		["robux"] = 300,
		["name"] = "2x to 3x DROPS Upgrade",
		["icon"] = 133738799404201
	},
	["capsules"] = {
		{
			["key"] = "capsule1",
			["id"] = 3743847631,
			["name"] = "1 PET CAPSULE TOKEN",
			["tokens"] = 1,
			["robux"] = 49
		},
		{
			["key"] = "capsule10",
			["id"] = 3743847634,
			["name"] = "10 PET CAPSULE TOKENS",
			["tokens"] = 10,
			["robux"] = 399
		}
	},
	["paidSummon"] = require(script.Parent.NiflheimRates).paid(),
	["packs"] = {
		{
			["key"] = "moon_300",
			["name"] = "300 MOON GEMS",
			["id"] = 3742581027,
			["gems"] = 300,
			["robux"] = 79
		},
		{
			["key"] = "moon_900",
			["name"] = "900 MOON GEMS",
			["id"] = 3742581033,
			["gems"] = 900,
			["robux"] = 199
		},
		{
			["key"] = "moon_2000",
			["name"] = "2000 MOON GEMS",
			["id"] = 3742581036,
			["gems"] = 2000,
			["robux"] = 399
		},
		{
			["key"] = "moon_5500",
			["name"] = "5500 MOON GEMS",
			["id"] = 3742581042,
			["gems"] = 5500,
			["robux"] = 999
		}
	},
	["passes"] = {
		{
			["key"] = "speed3",
			["name"] = "3x BATTLE SPEED",
			["robux"] = 149,
			["desc"] = "Unlock 3x speed. Every co-op member needs this pass.",
			["id"] = 2117834229,
			["art"] = 6
		},
		{
			["key"] = "vip",
			["name"] = "VIP",
			["robux"] = 199,
			["desc"] = "+25% battle Gems, a daily gift of 1,000 Gems and a VIP profile tag.",
			["id"] = 2118200209,
			["art"] = 0
		},
		{
			["key"] = "bag",
			["name"] = "BIGGER BAG",
			["robux"] = 149,
			["desc"] = "+250 gear bag slots. Keep up to 350 pieces of gear.",
			["id"] = 2117750206,
			["art"] = 1
		},
		{
			["key"] = "petbag",
			["name"] = "MORE PET STORAGE",
			["robux"] = 149,
			["desc"] = "+100 pet storage slots. Keep up to 200 pets.",
			["id"] = 2116418220,
			["art"] = 2
		},
		{
			["key"] = "autoskip",
			["name"] = "SKIP SUMMON ANIMATION",
			["robux"] = 99,
			["desc"] = "See all your hunter pulls at once, including Mythic and Secret. Toggle Skip Animation in Summon.",
			["id"] = 2118062296,
			["art"] = 3
		},
		{
			["key"] = "drops",
			["name"] = "2x DROPS",
			["robux"] = 399,
			["desc"] = "2x eligible gear drop odds, capped at 100%. Only the highest pass applies. Does not stack with 3x.",
			["id"] = 2117846135,
			["art"] = 4
		},
		{
			["key"] = "drops3",
			["name"] = "3x DROPS",
			["robux"] = 699,
			["desc"] = "3x eligible gear drop odds, capped at 100%. Replaces 2x. Bonuses do not stack.",
			["id"] = 2134541631,
			["icon"] = 89819388723796,
			["art"] = 4
		},
		{
			["key"] = "blue2",
			["name"] = "2x BLUE GEMS",
			["robux"] = 399,
			["desc"] = "2x blue gems from play, quests and offline. No stacking, codes, purchases or sales.",
			["id"] = 2134475765,
			["icon"] = 95098644690097,
			["art"] = 14
		},
		{
			["key"] = "instantcrest",
			["name"] = "INSTANT CREST ROLL",
			["robux"] = 99,
			["desc"] = "BEST x500 or AUTO x1000. Auto stops at your target. Uses 1 token per roll.",
			["id"] = 2116394146,
			["art"] = 5
		},
		{
			["key"] = "autokitchen",
			["name"] = "AUTO KITCHEN",
			["robux"] = 99,
			["desc"] = "Auto-eat when your buff ends. Uses cooked meals first, then ingredients. Online only.",
			["id"] = 2121817985,
			["art"] = 7
		},
		{
			["key"] = "team5",
			["name"] = "TEAM SLOT 5",
			["robux"] = 59,
			["desc"] = "Save one more lineup of four hunters. Your PVP team stays separate.",
			["id"] = 2124112294,
			["art"] = 8
		},
		{
			["key"] = "guild30",
			["name"] = "GUILD +30 MEMBERS",
			["robux"] = 59,
			["desc"] = "Lead a guild to add 30 slots. Up to 90 members. Does not stack.",
			["id"] = 2124022995,
			["art"] = 10
		},
		{
			["key"] = "duoSkin",
			["name"] = "ECLIPSE & CHRONO SKINS",
			["robux"] = 359,
			["desc"] = "2 skins with profile frames, VFX and SFX. Hunters not included.",
			["id"] = 2124106402,
			["art"] = 9
		},
		{
			["key"] = "crownDuo",
			["name"] = "BLACK RAIN & JADE CROWN",
			["robux"] = 459,
			["desc"] = "2 skins, 2 frames and 2,500 Moon Gems once. Hunters not included.",
			["id"] = 2129615372,
			["art"] = 11,
			["paidOnce"] = 2500
		},
		{
			["key"] = "satan",
			["name"] = "OH KANG-WOO - SATAN",
			["robux"] = 199,
			["desc"] = "Permanent Satan skin and Crimson Inferno frame. Requires Oh Kang-Woo to equip. Hunter not included.",
			["id"] = 2136008809,
			["art"] = 16,
			["icon"] = 101416026267055
		},
		{
			["key"] = "oni",
			["name"] = "ENRYU - ONI OF MIDNIGHT",
			["robux"] = 199,
			["desc"] = "Permanent skin and Spearfall frame. Requires Enryu to equip. Hunter not included.",
			["id"] = 2134343932,
			["art"] = 12,
			["icon"] = 119858580059535
		}
	},
	["bundles"] = {
		{
			["key"] = "starter",
			["name"] = "STARTER BUNDLE",
			["robux"] = 99,
			["paid"] = 1000,
			["gems"] = 10000,
			["ore"] = 120,
			["crest"] = 10,
			["once"] = true,
			["id"] = 3743114945
		},
		{
			["key"] = "hero",
			["name"] = "HERO BUNDLE",
			["robux"] = 499,
			["paid"] = 5600,
			["gems"] = 40000,
			["ore"] = 500,
			["crest"] = 30,
			["once"] = true,
			["id"] = 3743114953
		},
		{
			["key"] = "legend",
			["name"] = "LEGEND BUNDLE",
			["robux"] = 1499,
			["paid"] = 18000,
			["gems"] = 120000,
			["ore"] = 1600,
			["crest"] = 80,
			["capsules"] = 5,
			["once"] = true,
			["id"] = 3743114957
		}
	},
	["gifts"] = {
		{
			["key"] = "gp_lucky",
			["name"] = "GIFT Lucky 2x - 1 Hour",
			["robux"] = 189,
			["hours"] = 1,
			["lucky"] = true,
			["id"] = 3755115709,
			["icon"] = 112167066781397
		},
		{
			["key"] = "gp_satan",
			["name"] = "GIFT OH KANG-WOO - SATAN",
			["robux"] = 199,
			["pass"] = "satan",
			["id"] = 3757228483,
			["icon"] = 132130208760861
		},
		{
			["key"] = "gp_oni",
			["name"] = "GIFT ENRYU - ONI OF MIDNIGHT",
			["robux"] = 199,
			["pass"] = "oni",
			["id"] = 3755054492,
			["icon"] = 118997249493215
		},
		{
			["key"] = "gp_crownDuo",
			["name"] = "GIFT BLACK RAIN & JADE CROWN",
			["robux"] = 459,
			["pass"] = "crownDuo",
			["id"] = 3750464730
		},
		{
			["key"] = "gp_duoSkin",
			["name"] = "GIFT ECLIPSE & CHRONO SKINS",
			["robux"] = 359,
			["pass"] = "duoSkin",
			["id"] = 3746682535
		},
		{
			["key"] = "gp_guild30",
			["name"] = "GIFT GUILD +30 MEMBERS",
			["robux"] = 59,
			["pass"] = "guild30",
			["id"] = 3746680388
		},
		{
			["key"] = "gp_speed3",
			["name"] = "GIFT 3x BATTLE SPEED",
			["robux"] = 149,
			["pass"] = "speed3",
			["id"] = 3743160898
		},
		{
			["key"] = "gp_vip",
			["name"] = "GIFT VIP",
			["robux"] = 199,
			["pass"] = "vip",
			["id"] = 3743114902
		},
		{
			["key"] = "gp_bag",
			["name"] = "GIFT BIGGER BAG",
			["robux"] = 149,
			["pass"] = "bag",
			["id"] = 3743114908
		},
		{
			["key"] = "gp_petbag",
			["name"] = "GIFT MORE PET STORAGE",
			["robux"] = 149,
			["pass"] = "petbag",
			["id"] = 3743114918
		},
		{
			["key"] = "gp_autoskip",
			["name"] = "GIFT SKIP SUMMON ANIMATION",
			["robux"] = 99,
			["pass"] = "autoskip",
			["id"] = 3743114927
		},
		{
			["key"] = "gp_drops",
			["name"] = "GIFT 2x DROPS",
			["robux"] = 399,
			["pass"] = "drops",
			["id"] = 3743114935
		},
		{
			["key"] = "gp_drops3",
			["name"] = "GIFT 3x DROPS",
			["robux"] = 699,
			["pass"] = "drops3",
			["id"] = 3755098536,
			["icon"] = 138478921852599
		},
		{
			["key"] = "gp_blue2",
			["name"] = "GIFT 2x BLUE GEMS",
			["robux"] = 399,
			["pass"] = "blue2",
			["id"] = 3755144480,
			["icon"] = 99911398875298
		},
		{
			["key"] = "gp_instantcrest",
			["name"] = "GIFT INSTANT CREST ROLL",
			["robux"] = 99,
			["pass"] = "instantcrest",
			["id"] = 3743114938
		},
		{
			["key"] = "gp_autokitchen",
			["name"] = "GIFT AUTO KITCHEN",
			["robux"] = 99,
			["pass"] = "autokitchen",
			["id"] = 3746236494
		},
		{
			["key"] = "gb_starter",
			["name"] = "GIFT STARTER BUNDLE",
			["robux"] = 99,
			["bundle"] = "starter",
			["id"] = 3743114963
		},
		{
			["key"] = "gb_hero",
			["name"] = "GIFT HERO BUNDLE",
			["robux"] = 499,
			["bundle"] = "hero",
			["id"] = 3743114966
		},
		{
			["key"] = "gb_legend",
			["name"] = "GIFT LEGEND BUNDLE",
			["robux"] = 1499,
			["bundle"] = "legend",
			["id"] = 3743114973
		}
	}
}
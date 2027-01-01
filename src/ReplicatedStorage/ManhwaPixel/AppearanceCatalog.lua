-- Path : ReplicatedStorage.ManhwaPixel.AppearanceCatalog
local v_u_1 = require(script.Parent.RosterEightVisuals)
local v_u_8 = {
	["Assets"] = {
		["MoriPrestige"] = "rbxassetid://140082922025109",
		["MoriAwakePrestige"] = "rbxassetid://133265278995810",
		["AwakeJinwooPrestige"] = "rbxassetid://140348993624340",
		["PetsAnimated"] = nil,
		["EquipmentPrestige"] = "rbxassetid://119456268578285",
		["MonstersAnimated"] = "rbxassetid://107509035288622",
		["BossesAnimated"] = "rbxassetid://104220588119520",
		["ItemsPrestige"] = "rbxassetid://88145983223030",
		["PrestigeEffects"] = "rbxassetid://92930799246902",
		["EnemyTechniques"] = "rbxassetid://133866101620080",
		["PetsAnimated"] = require(script.Parent.PetForms).asset
	},
	["Apply"] = function(p2) -- name: Apply
		-- upvalues: (copy) v_u_8, (copy) v_u_1
		for v3, v4 in pairs(v_u_8.Assets) do
			p2.Assets[v3] = v4
		end
		p2.Assets.Equipment = "rbxassetid://139127124895206"
		p2.Assets.Pets = p2.Assets.PetsAnimated
		p2.GearTiles = {
			[152] = 13,
			[161] = 14,
			[163] = 15
		}
		p2.SpriteBodyHeight.MoriPrestige = {
			["base"] = 222,
			["awake"] = 222,
			["display"] = 132
		}
		p2.SpriteBodyHeight.MoriAwakePrestige = {
			["base"] = 203,
			["awake"] = 203,
			["display"] = 148
		}
		p2.SpriteBodyHeight.AwakeJinwooPrestige = {
			["base"] = 146,
			["awake"] = 146,
			["display"] = 136
		}
		p2.Heroes.sage.art = "MoriPrestige"
		p2.Heroes.sage.awakeArt = "MoriAwakePrestige"
		p2.Heroes.sage.row = 0
		p2.Heroes.sage.awakeRow = 0
		p2.Heroes.sage.awakeFrameOffset = 0
		p2.Heroes.sage.animationAtlas = true
		p2.Heroes.shadow.awakeArt = "AwakeJinwooPrestige"
		p2.Heroes.shadow.awakeRow = 0
		p2.Heroes.shadow.awakeFrameOffset = 0
		for _, v5 in ipairs(v_u_1.Order) do
			local v6 = p2.Heroes[v5]
			if not v6 then
				continue
			end
			local v7 = v6.art
			v6.compactPoseAtlas = true
			p2.SpriteCellSize[v7] = 256
			p2.SpriteBodyHeight[v7] = {
				["base"] = 178,
				["awake"] = 192,
				["display"] = 138,
				["awakeDisplay"] = 149
			}
		end
		p2.SpriteNativeLeft = {
			["MonstersAnimated"] = true,
			["BossesAnimated"] = true,
			["RaidBossForms"] = true
		}
		p2.EnemyVisuals = {}
		p2.EnemyVisuals[1] = {
			["art"] = "MonstersAnimated",
			["row"] = 0,
			["body"] = 135,
			["height"] = 118,
			["bossHeight"] = 155
		}
		p2.EnemyVisuals[2] = {
			["art"] = "MonstersAnimated",
			["row"] = 1,
			["body"] = 122,
			["height"] = 96,
			["bossHeight"] = 132
		}
		p2.EnemyVisuals[3] = {
			["art"] = "MonstersAnimated",
			["row"] = 2,
			["body"] = 185,
			["height"] = 118,
			["bossHeight"] = 155
		}
		p2.EnemyVisuals[4] = {
			["art"] = "MonstersAnimated",
			["row"] = 3,
			["body"] = 152,
			["height"] = 125,
			["bossHeight"] = 160
		}
		p2.EnemyVisuals[5] = {
			["art"] = "RaidBossForms",
			["row"] = 0,
			["body"] = 200,
			["height"] = 140,
			["bossHeight"] = 218
		}
		p2.EnemyVisuals[6] = {
			["art"] = "BossesAnimated",
			["row"] = 1,
			["body"] = 144,
			["height"] = 142,
			["bossHeight"] = 174
		}
		p2.EnemyVisuals[7] = {
			["art"] = "RaidBossForms",
			["row"] = 1,
			["body"] = 147,
			["height"] = 145,
			["bossHeight"] = 207
		}
		p2.EnemyVisuals[8] = {
			["art"] = "RaidBossForms",
			["row"] = 2,
			["body"] = 199,
			["height"] = 150,
			["bossHeight"] = 223
		}
		p2.PetFrames = {
			["wisp"] = 1,
			["drake"] = 5,
			["fox"] = 9,
			["phoenix"] = 13
		}
		p2.ItemArtwork = {
			["scroll_s"] = 0,
			["scroll_m"] = 1,
			["scroll_l"] = 2,
			["crest"] = 3,
			["ore"] = 4,
			["fragment"] = 5,
			["ingredients"] = 6,
			["mythic"] = 7
		}
	end
}
return v_u_8
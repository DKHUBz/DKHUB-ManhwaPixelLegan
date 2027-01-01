-- Path : ReplicatedStorage.JinwooPrototype.Config
local v1 = {
	["Atlas"] = "rbxassetid://121790986245133",
	["AtlasWidth"] = 1024,
	["AtlasHeight"] = 1024,
	["IconsAtlas"] = "rbxassetid://75506592165154",
	["IconsWidth"] = 1024,
	["IconsHeight"] = 512,
	["Background"] = "rbxassetid://87053176761597",
	["GlyphsAtlas"] = "rbxassetid://74040547480902",
	["UIVersion"] = 3,
	["Columns"] = 4,
	["Rows"] = 4,
	["CanvasWidth"] = 1280,
	["CanvasHeight"] = 720,
	["GroundY"] = 535,
	["SpriteSize"] = 270,
	["MaxParticles"] = 650,
	["WalkSpeed"] = 225,
	["AttackRange"] = 145,
	["AttackDamage"] = 22,
	["SummonCooldown"] = 7,
	["Waves"] = nil,
	["Clips"] = nil,
	["Waves"] = {
		{
			["name"] = "GATE SENTINEL",
			["hp"] = 160,
			["damage"] = 9,
			["scale"] = 1
		},
		{
			["name"] = "CURSED SENTINEL",
			["hp"] = 210,
			["damage"] = 12,
			["scale"] = 1.08
		},
		{
			["name"] = "ELITE SENTINEL",
			["hp"] = 265,
			["damage"] = 14,
			["scale"] = 1.16
		},
		{
			["name"] = "SHADOW WARDEN",
			["hp"] = 320,
			["damage"] = 17,
			["scale"] = 1.23
		},
		{
			["name"] = "GATE GUARDIAN",
			["hp"] = 620,
			["damage"] = 21,
			["scale"] = 1.65,
			["boss"] = true
		}
	}
}
local v2 = {
	["Idle"] = {
		["row"] = 0,
		["frames"] = nil,
		["durations"] = nil,
		["looped"] = true,
		["frames"] = {
			0,
			1,
			2,
			3,
			2,
			1
		},
		["durations"] = {
			0.18,
			0.18,
			0.18,
			0.18,
			0.18,
			0.18
		}
	},
	["Run"] = {
		["row"] = 1,
		["frames"] = nil,
		["durations"] = nil,
		["looped"] = true,
		["frames"] = {
			0,
			1,
			2,
			3
		},
		["durations"] = {
			0.095,
			0.095,
			0.095,
			0.095
		}
	},
	["Attack"] = {
		["row"] = 2,
		["frames"] = nil,
		["durations"] = nil,
		["markers"] = nil,
		["frames"] = {
			0,
			1,
			2,
			3
		},
		["durations"] = {
			0.13,
			0.1,
			0.11,
			0.2
		},
		["markers"] = {
			{
				["time"] = 0.07,
				["name"] = "VFXDouble"
			},
			{
				["time"] = 0.13,
				["name"] = "Slash1"
			},
			{
				["time"] = 0.23,
				["name"] = "Slash2"
			}
		}
	},
	["Summon"] = {
		["row"] = 3,
		["frames"] = nil,
		["durations"] = nil,
		["markers"] = nil,
		["frames"] = {
			0,
			1,
			2,
			3
		},
		["durations"] = {
			0.19,
			0.19,
			0.46,
			0.22
		},
		["markers"] = {
			{
				["time"] = 0.38,
				["name"] = "Arise"
			}
		}
	}
}
v1.Clips = v2
return v1
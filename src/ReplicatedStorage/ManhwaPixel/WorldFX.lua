-- Path : ReplicatedStorage.ManhwaPixel.WorldFX
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.WorldMedia)
local v_u_3 = game:GetService("ContentProvider")
local v_u_4 = {}
local v_u_5 = math.abs
local v_u_6 = math.clamp
local v_u_7 = math.cos
local v_u_8 = math.floor
local v_u_9 = math.max
local v_u_10 = math.min
local v_u_11 = math.round
local v_u_12 = math.sin
local v_u_13 = UDim2.fromOffset
local v_u_14 = {
	[19] = {
		{
			86,
			80,
			70,
			84
		},
		{
			86,
			80,
			70,
			84
		},
		{
			86,
			80,
			70,
			84
		},
		{
			183,
			177,
			178,
			148,
			137,
			157,
			184,
			153
		},
		{
			104,
			100,
			95,
			115
		},
		{
			104,
			100,
			95,
			115
		},
		{
			104,
			100,
			95,
			115
		}
	},
	[20] = {
		{
			91,
			90,
			79,
			91
		},
		{
			91,
			90,
			79,
			91
		},
		{
			91,
			90,
			79,
			91
		},
		{
			177,
			176,
			160,
			156,
			175,
			185,
			188,
			176
		},
		{
			125,
			127,
			118,
			129
		},
		{
			125,
			127,
			118,
			129
		},
		{
			125,
			127,
			118,
			129
		}
	},
	[21] = {
		{
			80,
			83,
			74,
			91
		},
		{
			80,
			83,
			74,
			91
		},
		{
			80,
			83,
			74,
			91
		},
		{
			162,
			160,
			168,
			148,
			178,
			152,
			189,
			153
		},
		{
			95,
			96,
			89,
			97
		},
		{
			95,
			96,
			89,
			97
		},
		{
			95,
			96,
			89,
			97
		}
	},
	[22] = {
		{
			84,
			68,
			67,
			67
		},
		{
			84,
			68,
			67,
			67
		},
		{
			84,
			68,
			67,
			67
		},
		{
			179,
			178,
			180,
			148,
			137,
			136,
			183,
			153
		},
		{
			96,
			96,
			88,
			106
		},
		{
			96,
			96,
			88,
			106
		},
		{
			96,
			96,
			88,
			106
		}
	},
	[23] = {
		{
			89,
			87,
			78,
			87
		},
		{
			89,
			87,
			78,
			87
		},
		{
			89,
			87,
			78,
			87
		},
		{
			184,
			178,
			189,
			152,
			179,
			162,
			194,
			174
		},
		{
			93,
			98,
			91,
			115
		},
		{
			93,
			98,
			91,
			115
		},
		{
			93,
			98,
			91,
			115
		}
	},
	[24] = {
		{
			81,
			74,
			66,
			85
		},
		{
			81,
			74,
			66,
			85
		},
		{
			81,
			74,
			66,
			85
		},
		{
			162,
			160,
			162,
			147,
			182,
			149,
			197,
			146
		},
		{
			99,
			98,
			89,
			102
		},
		{
			99,
			98,
			89,
			102
		},
		{
			99,
			98,
			89,
			102
		}
	},
	[25] = {
		{
			96,
			91,
			87,
			89
		},
		{
			96,
			91,
			87,
			89
		},
		{
			96,
			91,
			87,
			89
		},
		{
			175,
			175,
			175,
			142,
			154,
			184,
			198,
			145
		},
		{
			104,
			100,
			101,
			102
		},
		{
			104,
			100,
			101,
			102
		},
		{
			104,
			100,
			101,
			102
		}
	},
	[26] = {
		{
			74,
			65,
			80,
			73
		},
		{
			74,
			65,
			80,
			73
		},
		{
			74,
			65,
			80,
			73
		},
		{
			181,
			172,
			182,
			155,
			161,
			170,
			189,
			159
		},
		{
			123,
			109,
			120,
			116
		},
		{
			123,
			109,
			120,
			116
		},
		{
			123,
			109,
			120,
			116
		}
	},
	[27] = {
		{
			82,
			69,
			90,
			75
		},
		{
			82,
			69,
			90,
			75
		},
		{
			82,
			69,
			90,
			75
		},
		{
			190,
			186,
			185,
			176,
			153,
			162,
			199,
			174
		},
		{
			131,
			127,
			126,
			135
		},
		{
			131,
			127,
			126,
			135
		},
		{
			131,
			127,
			126,
			135
		}
	},
	[14] = {
		{
			84,
			94,
			100,
			87
		},
		{
			85,
			68,
			81,
			67
		},
		{
			94,
			111,
			89,
			90
		},
		{
			181,
			158,
			173,
			177,
			191,
			181,
			210,
			173
		},
		{
			92,
			114,
			108,
			97
		},
		{
			121,
			88,
			130,
			88
		},
		{
			114,
			85,
			134,
			82
		}
	},
	[15] = {
		{
			111,
			70,
			76,
			69
		},
		{
			101,
			83,
			111,
			86
		},
		{
			99,
			104,
			111,
			89
		},
		{
			201,
			186,
			176,
			201,
			151,
			160,
			210,
			124
		},
		{
			134,
			90,
			133,
			101
		},
		{
			117,
			93,
			134,
			94
		},
		{
			124,
			85,
			134,
			80
		}
	},
	[16] = {
		{
			93,
			96,
			94,
			95
		},
		{
			106,
			106,
			90,
			103
		},
		{
			106,
			111,
			102,
			103
		},
		{
			175,
			179,
			163,
			173,
			168,
			172,
			210,
			172
		},
		{
			130,
			134,
			132,
			130
		},
		{
			108,
			106,
			113,
			101
		},
		{
			128,
			123,
			134,
			128
		}
	},
	[17] = {
		{
			83,
			80,
			111,
			76
		},
		{
			97,
			81,
			111,
			83
		},
		{
			104,
			105,
			97,
			98
		},
		{
			210,
			203,
			202,
			203,
			206,
			200,
			207,
			200
		},
		{
			126,
			97,
			134,
			92
		},
		{
			96,
			71,
			116,
			74
		},
		{
			106,
			88,
			134,
			83
		}
	},
	[18] = {
		{
			110,
			86,
			92,
			92
		},
		{
			84,
			80,
			98,
			83
		},
		{
			111,
			100,
			97,
			100
		},
		{
			194,
			163,
			188,
			169,
			146,
			170,
			188,
			182
		},
		{
			134,
			103,
			119,
			125
		},
		{
			118,
			105,
			117,
			113
		},
		{
			134,
			103,
			111,
			110
		}
	}
}
local v_u_15 = {
	[19] = {
		{
			0.23,
			0.39,
			0.16,
			0.41
		},
		{
			0.23,
			0.39,
			0.16,
			0.41
		},
		{
			0.23,
			0.39,
			0.16,
			0.41
		},
		false,
		{
			0.23,
			0.39,
			0.08,
			0.66
		},
		{
			0.23,
			0.39,
			0.08,
			0.66
		},
		{
			0.23,
			0.39,
			0.08,
			0.66
		}
	},
	[20] = {
		{
			0.23,
			0.39,
			0.11,
			0.42
		},
		{
			0.23,
			0.39,
			0.11,
			0.42
		},
		{
			0.23,
			0.39,
			0.11,
			0.42
		},
		false,
		{
			0.23,
			0.39,
			0.1,
			0.61
		},
		{
			0.23,
			0.39,
			0.1,
			0.61
		},
		{
			0.23,
			0.39,
			0.1,
			0.61
		}
	},
	[21] = {
		{
			0.23,
			0.39,
			0.12,
			0.49
		},
		{
			0.23,
			0.39,
			0.12,
			0.49
		},
		{
			0.23,
			0.39,
			0.12,
			0.49
		},
		false,
		{
			0.23,
			0.39,
			0.11,
			0.52
		},
		{
			0.23,
			0.39,
			0.11,
			0.52
		},
		{
			0.23,
			0.39,
			0.11,
			0.52
		}
	},
	[22] = {
		{
			0.23,
			0.39,
			0.04,
			0.35
		},
		{
			0.23,
			0.39,
			0.04,
			0.35
		},
		{
			0.23,
			0.39,
			0.04,
			0.35
		},
		false,
		{
			0.23,
			0.39,
			0.09,
			0.27
		},
		{
			0.23,
			0.39,
			0.09,
			0.27
		},
		{
			0.23,
			0.39,
			0.09,
			0.27
		}
	},
	[23] = {
		{
			0.23,
			0.39,
			0.12,
			0.37
		},
		{
			0.23,
			0.39,
			0.12,
			0.37
		},
		{
			0.23,
			0.39,
			0.12,
			0.37
		},
		false,
		{
			0.23,
			0.39,
			0.08,
			0.58
		},
		{
			0.23,
			0.39,
			0.08,
			0.58
		},
		{
			0.23,
			0.39,
			0.08,
			0.58
		}
	},
	[24] = {
		{
			0.23,
			0.39,
			0.075,
			0.52
		},
		{
			0.23,
			0.39,
			0.075,
			0.52
		},
		{
			0.23,
			0.39,
			0.075,
			0.52
		},
		false,
		{
			0.23,
			0.39,
			0.15,
			0.65
		},
		{
			0.23,
			0.39,
			0.15,
			0.65
		},
		{
			0.23,
			0.39,
			0.15,
			0.65
		}
	},
	[25] = {
		{
			0.23,
			0.39,
			0.23,
			0.53
		},
		{
			0.23,
			0.39,
			0.23,
			0.53
		},
		{
			0.23,
			0.39,
			0.23,
			0.53
		},
		false,
		{
			0.23,
			0.39,
			0.12,
			0.43
		},
		{
			0.23,
			0.39,
			0.12,
			0.43
		},
		{
			0.23,
			0.39,
			0.12,
			0.43
		}
	},
	[26] = {
		{
			0.23,
			0.39,
			0.11,
			0.44
		},
		{
			0.23,
			0.39,
			0.11,
			0.44
		},
		{
			0.23,
			0.39,
			0.11,
			0.44
		},
		false,
		{
			0.23,
			0.39,
			0.2,
			0.34
		},
		{
			0.23,
			0.39,
			0.2,
			0.34
		},
		{
			0.23,
			0.39,
			0.2,
			0.34
		}
	},
	[27] = {
		{
			0.23,
			0.39,
			0.24,
			0.42
		},
		{
			0.23,
			0.39,
			0.24,
			0.42
		},
		{
			0.23,
			0.39,
			0.24,
			0.42
		},
		false,
		{
			0.23,
			0.39,
			0.18,
			0.45
		},
		{
			0.23,
			0.39,
			0.18,
			0.45
		},
		{
			0.23,
			0.39,
			0.18,
			0.45
		}
	},
	[14] = {
		{
			0.05,
			0.81,
			0.05,
			0.84
		},
		{
			0.07,
			0.72,
			0.05,
			0.55
		},
		{
			0.04,
			0.95,
			0.06,
			0.62
		},
		false,
		{
			0.04,
			0.73,
			0.05,
			0.76
		},
		{
			0.05,
			0.44,
			0.05,
			0.54
		},
		{
			0.07,
			0.61,
			0.04,
			0.53
		}
	},
	[15] = {
		{
			0.09,
			0.57,
			0.05,
			0.69
		},
		{
			0.12,
			0.66,
			0.24,
			0.93
		},
		{
			0.58,
			0.08,
			0.05,
			0.61
		},
		false,
		{
			0.05,
			0.49,
			0.04,
			0.79
		},
		{
			0.05,
			0.59,
			0.04,
			0.52
		},
		{
			0.05,
			0.59,
			0.04,
			0.58
		}
	},
	[16] = {
		{
			0.82,
			0.35,
			0.08,
			0.61
		},
		{
			0.09,
			0.79,
			0.11,
			0.62
		},
		{
			0.79,
			0.19,
			0.12,
			0.48
		},
		false,
		{
			0.86,
			0.34,
			0.11,
			0.52
		},
		{
			0.81,
			0.28,
			0.1,
			0.55
		},
		{
			0.79,
			0.41,
			0.13,
			0.55
		}
	},
	[17] = {
		{
			0.09,
			0.58,
			0.04,
			0.57
		},
		{
			0.27,
			0.61,
			0.23,
			0.59
		},
		{
			0.39,
			0.49,
			0.04,
			0.58
		},
		false,
		{
			0.04,
			0.68,
			0.05,
			0.55
		},
		{
			0.06,
			0.77,
			0.05,
			0.53
		},
		{
			0.04,
			0.76,
			0.05,
			0.51
		}
	},
	[18] = {
		{
			0.36,
			0.51,
			0.55,
			0.46
		},
		{
			0.2,
			0.64,
			0.15,
			0.55
		},
		{
			0.4,
			0.5,
			0.54,
			0.42
		},
		false,
		{
			0.43,
			0.55,
			0.6,
			0.41
		},
		{
			0.19,
			0.55,
			0.19,
			0.53
		},
		{
			0.39,
			0.55,
			0.43,
			0.46
		}
	}
}
local v_u_16 = {
	[19] = {
		{ 0.23, 0.33 },
		{ 0.21, 0.05 },
		{ 0.19, 0.32 },
		{ 0.18, 0.38 },
		{ 0.08, 0.67 },
		{ 0.05, 0.33 },
		{ 0.28, 0.08 },
		{ 0.12, 0.66 }
	},
	[20] = {
		{ 0.45, 0.42 },
		{ 0.32, 0.46 },
		{ 0.42, 0.4 },
		{ 0.37, 0.4 },
		{ 0.42, 0.42 },
		{ 0.39, 0.5 },
		{ 0.47, 0.44 },
		{ 0.33, 0.48 }
	},
	[21] = {
		{ 0.22, 0.55 },
		{ 0.22, 0.5 },
		{ 0.22, 0.47 },
		{ 0.32, 0.72 },
		{ 0.32, 0.3 },
		{ 0.12, 0.61 },
		{ 0.23, 0.17 },
		{ 0.33, 0.82 }
	},
	[22] = {
		{ 0.1, 0.44 },
		{ 0.12, 0.38 },
		{ 0.2, 0.32 },
		{ 0.22, 0.48 },
		{ 0.13, 0.51 },
		{ 0.16, 0.41 },
		{ 0.32, 0.13 },
		{ 0.08, 0.41 }
	},
	[23] = {
		{ 0.14, 0.58 },
		{ 0.16, 0.49 },
		{ 0.1, 0.72 },
		{ 0.1, 0.73 },
		{ 0.24, 0.61 },
		{ 0.13, 0.66 },
		{ 0.12, 0.16 },
		{ 0.11, 0.58 }
	},
	[24] = {
		{ 0.15, 0.51 },
		{ 0.12, 0.55 },
		{ 0.05, 0.42 },
		{ 0.13, 0.41 },
		{ 0.78, 0.18 },
		{ 0.1, 0.37 },
		{ 0.62, 0.1 },
		{ 0.095, 0.79 }
	},
	[25] = {
		{ 0.32, 0.46 },
		{ 0.23, 0.55 },
		{ 0.23, 0.46 },
		{ 0.18, 0.64 },
		{ 0.25, 0.48 },
		{ 0.25, 0.49 },
		{ 0.405, 0.58 },
		{ 0.18, 0.57 }
	},
	[26] = {
		{ 0.32, 0.54 },
		{ 0.26, 0.45 },
		{ 0.35, 0.52 },
		{ 0.4, 0.53 },
		{ 0.4, 0.56 },
		{ 0.11, 0.61 },
		{ 0.47, 0.35 },
		{ 0.15, 0.74 }
	},
	[27] = {
		{ 0.16, 0.41 },
		{ 0.15, 0.45 },
		{ 0.1, 0.4 },
		{ 0.2, 0.55 },
		{ 0.61, 0.19 },
		{ 0.11, 0.44 },
		{ 0.44, 0.16 },
		{ 0.09, 0.65 }
	},
	[14] = {
		{ 0.14, 0.32 },
		{ 0.1, 0.4 },
		{ 0.14, 0.2 },
		{ 0.17, 0.34 },
		{ 0.13, 0.32 },
		{ 0.065, 0.348 },
		{ 0.17, 0.14 },
		{ 0.08, 0.36 }
	},
	[15] = {
		{ 0.18, 0.37 },
		{ 0.12, 0.39 },
		{ 0.23, 0.67 },
		{ 0.17, 0.37 },
		{ 0.25, 0.885 },
		{ 0.11, 0.36 },
		{ 0.3, 0.22 },
		{ 0.19, 0.85 }
	},
	[16] = {
		{ 0.13, 0.7 },
		{ 0.14, 0.68 },
		{ 0.15, 0.32 },
		{ 0.18, 0.36 },
		{ 0.17, 0.71 },
		{ 0.075, 0.4 },
		{ 0.47, 0.135 },
		{ 0.106, 0.855 }
	},
	[17] = {
		{ 0.14, 0.68 },
		{ 0.22, 0.68 },
		{ 0.07, 0.4 },
		{ 0.15, 0.59 },
		{ 0.16, 0.59 },
		{ 0.09, 0.49 },
		{ 0.5, 0.226 },
		{ 0.064, 0.442 }
	},
	[18] = {
		{ 0.096, 0.39 },
		{ 0.057, 0.39 },
		{ 0.1, 0.22 },
		{ 0.08, 0.38 },
		{ 0.094, 0.49 },
		{ 0.102, 0.602 },
		{ 0.39, 0.168 },
		{ 0.114, 0.507 }
	}
}
local v_u_17 = {
	[19] = {
		424,
		218,
		418,
		229,
		386,
		160,
		360,
		170,
		390,
		230,
		396,
		200
	},
	[20] = {
		416,
		191,
		408,
		218,
		449,
		155,
		431,
		170,
		459,
		147,
		442,
		153
	},
	[21] = {
		416,
		222,
		418,
		221,
		382,
		216,
		370,
		216,
		437,
		150,
		440,
		241
	},
	[22] = {
		406,
		224,
		415,
		191,
		370,
		185,
		376,
		195,
		397,
		208,
		387,
		162
	},
	[23] = {
		418,
		213,
		414,
		184,
		362,
		210,
		367,
		220,
		423,
		205,
		396,
		196
	},
	[24] = {
		415,
		203,
		422,
		232,
		371,
		171,
		351,
		181,
		521,
		126,
		389,
		221
	},
	[25] = {
		432,
		202,
		418,
		174,
		421,
		153,
		403,
		168,
		423,
		168,
		405,
		183
	},
	[26] = {
		414,
		203,
		429,
		155,
		387,
		181,
		369,
		196,
		453,
		177,
		396,
		204
	},
	[27] = {
		432,
		201,
		429,
		158,
		381,
		156,
		361,
		171,
		491,
		124,
		382,
		184
	},
	[14] = {
		382,
		249,
		377,
		250,
		385,
		154
	},
	[15] = {
		388,
		234,
		383,
		235,
		381,
		171
	},
	[16] = {
		383,
		227,
		378,
		218,
		351,
		166
	},
	[17] = {
		381,
		226,
		376,
		227,
		381,
		158
	},
	[18] = {
		454,
		218,
		449,
		219,
		373,
		198
	}
}
local v_u_18 = {
	[19] = "34e7ff",
	[20] = "ff94fb",
	[21] = "ffc340",
	[22] = "ff982e",
	[23] = "b6f334",
	[24] = "8cddff",
	[25] = "ffa341",
	[26] = "39fbbd",
	[27] = "c886ff",
	[14] = "62e9ff",
	[15] = "baff70",
	[16] = "ffb33f",
	[17] = "fff0a6",
	[18] = "ff79ca"
}
function v_u_4.actor(p19) -- name: actor
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if p19 and (p19.art == "Enemies" and p19.row) then
		local v20 = v_u_1.Enemies[p19.row + 1]
		if v20 and (v20.worldChapter and v_u_2.actors[v20.worldChapter]) then
			return v20
		end
	end
end
local function v_u_23(p21) -- name: reset
	for _, v22 in pairs(p21.voices) do
		if v22.audio then
			v22.audio:Stop()
		end
		if v22.front then
			v22.front.Visible = false
			v22.back.Visible = false
		end
		v22.cast = nil
	end
end
function v_u_4.clear(p24) -- name: clear
	-- upvalues: (copy) v_u_23
	local v25 = p24.worldFX
	if v25 then
		v_u_23(v25)
		for _, v26 in pairs(v25.pins) do
			v26:Destroy()
		end
		for _, v27 in pairs(v25.voices) do
			if v27.front then
				v27.front:Destroy()
				v27.back:Destroy()
			end
			if not v27.audio then
				continue
			end
			v27.audio:Destroy()
		end
		p24.worldFX = nil
	end
end
local function v_u_49(p28, p29, p30) -- name: warm
	-- upvalues: (copy) v_u_2, (copy) v_u_13, (copy) v_u_1, (copy) v_u_3
	local v31 = p28.c.p.settings
	local v32 = p28.c.audio
	local v_u_33 = {}
	if not p29.primed and v31.fx ~= false then
		p29.primed = true
		for _, v34 in pairs(v_u_2.fx[p29.ch]) do
			for _, v35 in ipairs({ v34.frames, v34.back }) do
				for _, v36 in ipairs(v35) do
					if not v36 or p29.pins[v36.id] then
						continue
					end
					local v37 = p28.ground
					local v38 = Instance.new("ImageLabel")
					v38.Name = "WorldSpellPin"
					v38.BackgroundTransparency = 1
					v38.BorderSizePixel = 0
					v38.Visible = false
					v38.ZIndex = 1
					v38.AnchorPoint = Vector2.new(0.5, 0.5)
					v38.ResampleMode = Enum.ResamplerMode.Pixelated
					v38.Parent = v37
					v38.Image = v36.id
					v38.ImageTransparency = 0.995
					v38.Size = v_u_13(2, 2)
					v38.Visible = true
					p29.pins[v36.id] = v38
					table.insert(v_u_33, v38)
				end
			end
		end
	end
	for _, v39 in ipairs(p30.units) do
		if v39.side ~= 2 or v39.summoned then
			continue
		end
		local v40
		if v39 and (v39.art == "Enemies" and v39.row) then
			v40 = v_u_1.Enemies[v39.row + 1]
			if not (v40 and (v40.worldChapter and v_u_2.actors[v40.worldChapter])) then
				v40 = nil
			end
		else
			v40 = nil
		end
		if not v40 then
			continue
		end
		local v41 = p29.voices[v39.slot] or {}
		p29.voices[v39.slot] = v41
		if not v41.front and v31.fx ~= false then
			local v42 = p28.effects
			local v43 = Instance.new("ImageLabel")
			v43.Name = "WorldSpell"
			v43.BackgroundTransparency = 1
			v43.BorderSizePixel = 0
			v43.Visible = false
			v43.ZIndex = 155
			v43.AnchorPoint = Vector2.new(0.5, 0.5)
			v43.ResampleMode = Enum.ResamplerMode.Pixelated
			v43.Parent = v42
			v41.front = v43
			local v44 = p28.ground
			local v45 = Instance.new("ImageLabel")
			v45.Name = "WorldOmen"
			v45.BackgroundTransparency = 1
			v45.BorderSizePixel = 0
			v45.Visible = false
			v45.ZIndex = 6
			v45.AnchorPoint = Vector2.new(0.5, 0.5)
			v45.ResampleMode = Enum.ResamplerMode.Pixelated
			v45.Parent = v44
			v41.back = v45
		end
		if v41.audio or (not v32 or (not v32.master or (v31.sfx == false or v31.sfxVolume == 0))) then
			continue
		end
		local v46 = Instance.new("AudioPlayer")
		v46.Name = "WorldSpellbank"
		v46.Asset = p29.ch >= 19 and v_u_2.sound3 or v_u_2.sound
		v46.Volume = 0
		v46.Parent = v32.root
		local v47 = Instance.new("Wire")
		v47.SourceInstance = v46
		v47.TargetInstance = v32.master
		v47.Parent = v46
		v41.audio = v46
		table.insert(v_u_33, v46)
	end
	if #v_u_33 > 0 then
		task.spawn(function()
			-- upvalues: (ref) v_u_3, (copy) v_u_33
			local function v48()
				-- upvalues: (ref) v_u_3, (ref) v_u_33
				v_u_3:PreloadAsync(v_u_33)
			end
			pcall(v48)
		end)
	end
end
function v_u_4.bind(p50, p51) -- name: bind
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4, (copy) v_u_23, (copy) v_u_49
	local v52 = nil
	if p51.mode == "story" then
		for _, v53 in ipairs(p51.units) do
			local v54
			if v53.side == 2 then
				if v53 and (v53.art == "Enemies" and v53.row) then
					v54 = v_u_1.Enemies[v53.row + 1]
					if not (v54 and (v54.worldChapter and v_u_2.actors[v54.worldChapter])) then
						v54 = nil
					end
				else
					v54 = nil
				end
			else
				v54 = false
			end
			if not v54 then
				continue
			end
			v52 = v54.worldChapter
		end
	end
	local v55 = p50.worldFX
	if v55 and (p51.id ~= v55.id or v52 ~= v55.ch) then
		v_u_4.clear(p50)
		v55 = nil
	end
	if v52 then
		if not v55 then
			v55 = {
				["id"] = p51.id,
				["ch"] = v52,
				["pins"] = {},
				["voices"] = {},
				["stats"] = {}
			}
			p50.worldFX = v55
		end
		local v56 = p50.c.p.settings
		local v57
		if v56.sfx == false then
			v57 = false
		else
			v57 = v56.sfxVolume ~= 0
		end
		if v55.wave ~= p51.wave or (v55.fx ~= v56.fx or (v57 ~= v55.sfx or #p51.units ~= v55.count)) then
			if v55.wave ~= p51.wave then
				v_u_23(v55)
			end
			v55.wave = p51.wave
			v55.fx = v56.fx
			v55.sfx = v57
			v55.count = #p51.units
			v_u_49(p50, v55, p51)
		end
	end
end
local function v_u_67(p58, p59, p60, p61, p62, p63, p64) -- name: begin
	-- upvalues: (copy) v_u_2
	local v65 = v_u_2.fx[p59.ch][p62 == "basic" and "skill" or p62]
	if p60.audio then
		p60.audio:Stop()
	end
	if p60.front then
		p60.front.Visible = false
		p60.back.Visible = false
	end
	p60.cast = nil
	local v66 = {
		["id"] = p61.id,
		["ch"] = p59.ch,
		["key"] = p62,
		["m"] = v65,
		["at"] = p63,
		["target"] = p64 or p61.target,
		["boss"] = p61.boss
	}
	p60.cast = v66
	p59.stats[p62] = (p59.stats[p62] or 0) + 1
	if (p62 == "bossUlt" or p62 == "bossSkill") and p58.c.p.settings.fx then
		p58:FocusStage(p63, p62 == "bossUlt" and 2.7 or 1.21)
	end
	return v66
end
function v_u_4.event(p68, p69, p70) -- name: event
	-- upvalues: (copy) v_u_23, (copy) v_u_1, (copy) v_u_2, (copy) v_u_5, (copy) v_u_67, (copy) v_u_18
	local v71 = p68.worldFX
	if p69.kind == "wave" then
		v_u_23(v71)
		return false
	elseif p69.kind == "death" then
		for _, v72 in pairs(v71.voices) do
			local v73 = v72.cast
			if not v73 or v73.id ~= p69.t and (v73.boss or (v73.target ~= p69.t or v73.connected)) then
				continue
			end
			if v72.audio then
				v72.audio:Stop()
			end
			if v72.front then
				v72.front.Visible = false
				v72.back.Visible = false
			end
			v72.cast = nil
		end
		return false
	else
		if p70 and (p70.side == 2 and not p70.summoned) then
			local v74
			if p70 and (p70.art == "Enemies" and p70.row) then
				v74 = v_u_1.Enemies[p70.row + 1]
				if not (v74 and (v74.worldChapter and v_u_2.actors[v74.worldChapter])) then
					v74 = nil
				end
			else
				v74 = nil
			end
			if v74 then
				local v75 = v71.voices[p70.slot]
				if not v75 then
					return false
				end
				if p69.kind == "nuke_break" then
					v71.stats.cancel = (v71.stats.cancel or 0) + 1
					if v75.audio then
						v75.audio:Stop()
					end
					if v75.front then
						v75.front.Visible = false
						v75.back.Visible = false
					end
					v75.cast = nil
					p68.focusUntil = nil
				elseif p69.kind == "nuke_charge" then
					if not v75.cast or (v75.cast.key ~= "bossUlt" or v_u_5(v75.cast.at - p69.time) > 0.12) then
						v_u_67(p68, v71, v75, p70, "bossUlt", p69.time, p69.t)
					end
					if p68.c.music and p68.c.p.settings.sfx then
						p68.c.music:Duck(0.55)
					end
				elseif p69.kind == "nuke" then
					local v76 = v75.cast
					if not v76 or v76.key ~= "bossUlt" then
						v76 = v_u_67(p68, v71, v75, p70, "bossUlt", p69.time - (v71.ch >= 19 and 1.72 or 1.718), p69.t)
					end
					v76.fired = p69.time
					v71.stats.fire = (v71.stats.fire or 0) + 1
					if p68.c.p.settings.fx and p68.c.p.settings.shake ~= false then
						p68.shakeAt = p68.clock
						p68.shakePower = 3
					end
				elseif p69.kind == "attack" then
					v_u_67(p68, v71, v75, p70, p70.boss and "basic" or "skill", p69.time, p69.t)
				elseif p69.kind == "special" then
					v_u_67(p68, v71, v75, p70, p70.boss and "bossSkill" or "ult", p69.time, p69.t)
				else
					if p69.kind ~= "hit" or ((p69.n or 0) + (p69.absorbed or 0) <= 0 or (p69.sourceKind == "gear" or (p69.sourceKind == "decay" or p69.sourceKind == "poison"))) then
						return false
					end
					local v77 = v75.cast
					if not v77 or v77.id ~= p70.id then
						return false
					end
					v77.connected = true
					if v77.boss and (v77.key ~= "basic" and p68.c.p.settings.fx) then
						local v78, v79 = p68:Point(p69.t)
						p68:Burst(v78, v79, Color3.fromHex(v_u_18[v71.ch]), v77.key == "bossUlt" and 7 or 4, 128)
					end
					if not (v75.audio and v75.audio.IsReady) and v77.lastHit ~= p69.time then
						p68.c.audio:Play(p69.special and "special" or "hit")
					end
					v77.lastHit = p69.time
					v71.stats.hits = (v71.stats.hits or 0) + 1
				end
				return true
			end
		end
		return false
	end
end
function v_u_4.step(p80, p81) -- name: step
	-- upvalues: (copy) v_u_67, (copy) v_u_10
	local v82 = p80.worldFX
	local v83 = p81.bossNuke
	if v83 and (not p81.done and (v83.started and (p80.clock >= v83.started and p80.clock < v83.untilAt))) then
		local v84 = p80.unitMap[v83.id]
		local v85
		if v84 then
			v85 = v82.voices[v84.slot]
		else
			v85 = v84
		end
		if v85 and (not v85.cast or v85.cast.key ~= "bossUlt") then
			v_u_67(p80, v82, v85, v84, "bossUlt", v83.started, v84.target)
		end
	end
	for _, v86 in pairs(v82.voices) do
		local v87 = v86.cast
		if not v87 then
			continue
		end
		local v88 = p80.views[v87.id]
		local v89 = v87.key == "bossUlt" and not v87.fired
		if v89 then
			v89 = p80.clock - v87.at > 2.05
		end
		if v88 and (not v88.retire and (v88.data.hp > 0 and not v89)) then
			local v90 = p80.clock - v87.at
			if v87.key == "basic" then
				v90 = v90 + (v87.ch >= 19 and 0.53 or 0.548)
			elseif v87.key == "bossUlt" and not v87.fired then
				v90 = v_u_10(v90, 1.7)
			end
			if v87.m.duration > v90 then
				continue
			end
		end
		if v86.audio then
			v86.audio:Stop()
		end
		if v86.front then
			v86.front.Visible = false
			v86.back.Visible = false
		end
		v86.cast = nil
	end
end
local function v_u_103(p91, p92, p93, p94) -- name: audio
	-- upvalues: (copy) v_u_6, (copy) v_u_5
	local v95 = p92.audio
	if v95 and v95.IsReady then
		local v96 = p91.c
		local v97 = v96.audio
		local v98 = v96.p.settings
		local v99 = v96.b
		if v97 and (v99 and (not v99.paused and (not v99.choice and (not v99.rescueLeft and (not v97.paused and (not v97.muted and (v98.sfx ~= false and ((v98.sfxVolume or 8) > 0 and (p94 >= 0 and p93.m.length > p94))))))))) then
			local v100 = v_u_6(v99.speed or 1, 1, 3)
			v95.Volume = (p93.key == "basic" and 0.41 or (p93.boss and 0.91 or (p93.key == "ult" and 0.64 or 0.47))) * v_u_6((v98.sfxVolume or 8) * 0.1, 0, 1) / ((v100 - 1) * 0.1 + 1)
			v95.PlaybackSpeed = v100
			local v101 = p93.m.start
			if p93.playing then
				if v95.IsPlaying and v_u_5(v95.TimePosition - v101 - p94) > 0.155 then
					v95.TimePosition = v101 + p94
				end
			else
				v95.PlaybackRegion = NumberRange.new(v101, v101 + p93.m.length)
				v95.TimePosition = v101 + p94
				v95:Play()
				p93.playing = true
				local v102 = p91.worldFX.stats
				v102.audio = (v102.audio or 0) + 1
			end
		else
			if v95.IsPlaying then
				v95:Stop()
			end
			p93.playing = false
			return
		end
	else
		return
	end
end
local v_u_104 = {
	{ 4.55, 5 },
	{ 4.97, 2 },
	{ 5.06, 6 },
	{ 5.58, 2 },
	{ 5.747, 4 },
	{ 5.944, 1 },
	{ 6.93, 5 },
	{ 7.16, 4 },
	{ 7.44, 7 },
	{ 8.25, 6 },
	{ 8.54, 5 },
	{ 8.66, 6 },
	{ 8.87, 7 },
	{ 9.18, 8 },
	{ 10.1, 2 },
	{ 10.42, 4 },
	{ 10.72, 1 }
}
local v_u_105 = {
	{ 6.51, 4 },
	{ 6.72, 5 },
	{ 7.085, 6 },
	{ 7.37, 2 },
	{ 7.55, 5 },
	{ 7.67, 6 },
	{ 7.95, 4 },
	{ 8.18, 3 },
	{ 8.39, 1 },
	{ 8.71, 4 },
	{ 8.98, 5 },
	{ 9.38, 7 },
	{ 10.25, 5 },
	{ 10.34, 6 },
	{ 10.71, 4 },
	{ 10.88, 5 },
	{ 11.02, 6 },
	{ 11.26, 2 },
	{ 11.4, 7 },
	{ 11.94, 8 },
	{ 12.6, 4 },
	{ 12.96, 2 },
	{ 13.15, 1 }
}
local function v_u_189(p106, p107, p108, p109) -- name: w3Pose
	-- upvalues: (copy) v_u_6, (copy) v_u_105
	if not p107.boss then
		local v110 = p107.key == "ult"
		local v111 = p108 - (v110 and 3.82 or 2.08)
		local v112 = v_u_6((v111 - -0.09) / 0.18, 0, 1)
		local v113 = v112 * v112 * (3 - 2 * v112)
		local v114 = v_u_6((0.52 - v111) / 0.43000000000000005, 0, 1)
		local v115 = v113 * (v114 * v114 * (3 - 2 * v114))
		local v116
		if v110 then
			local v117 = v_u_6((v111 - 0.4) / 0.12, 0, 1)
			local v118 = v117 * v117 * (3 - 2 * v117)
			local v119 = v_u_6((0.82 - v111) / 0.29999999999999993, 0, 1)
			v116 = 0.38 * (v118 * (v119 * v119 * (3 - 2 * v119))) or 0
		else
			v116 = 0
		end
		local v120 = v115 + v116
		local v121 = v_u_6((v111 - -0.56) / 0.45000000000000007, 0, 1)
		local v122 = v121 * v121 * (3 - 2 * v121)
		local v123 = v_u_6((0.05 - v111) / 0.16, 0, 1)
		local v124 = v122 * (v123 * v123 * (3 - 2 * v123))
		local v125 = v111 < -0.57 and 1 or (v111 < -0.38 and 2 or (v111 < -0.02 and 3 or (v111 < 0.22 and 4 or (v111 < 0.35 and 2 or (v110 and v111 < 0.44 and 3 or (v110 and v111 < 0.67 and 4 or (v111 < 0.79 and 2 or 1)))))))
		local v126
		if p109 == 4 then
			v126 = p106 == 20 and true or p106 >= 25
		elseif p109 > 4 then
			v126 = p106 == 23 and true or p106 >= 25
		else
			v126 = p106 == 20 and true or p106 >= 24
		end
		local v127
		if v126 then
			v127 = 12 * v124
		else
			local v128 = v_u_6((v111 - -0.1) / 0.15000000000000002, 0, 1)
			local v129 = v128 * v128 * (3 - 2 * v128)
			local v130 = v_u_6((0.26 - v111) / 0.21000000000000002, 0, 1)
			v127 = 9 * (v129 * (v130 * v130 * (3 - 2 * v130)))
		end
		return v125, 18 * v124 - 40 * v120, -v127
	end
	local v131 = 1
	for _, v132 in ipairs(v_u_105) do
		if p108 < v132[1] then
			break
		end
		v131 = v132[2]
	end
	local v133 = v_u_6((p108 - 6.51) / 0.5300000000000002, 0, 1)
	local v134 = v133 * v133 * (3 - 2 * v133)
	local v135 = v_u_6((7.21 - p108) / 0.16999999999999993, 0, 1)
	local v136 = v134 * (v135 * v135 * (3 - 2 * v135))
	local v137 = v_u_6((p108 - 8.8) / 1.0999999999999996, 0, 1)
	local v138 = v137 * v137 * (3 - 2 * v137)
	local v139 = v_u_6((10.52 - p108) / 0.6199999999999992, 0, 1)
	local v140 = v136 + v138 * (v139 * v139 * (3 - 2 * v139))
	local v141 = v_u_6((p108 - 11.29) / 0.4900000000000002, 0, 1)
	local v142 = v141 * v141 * (3 - 2 * v141)
	local v143 = v_u_6((12.08 - p108) / 0.3000000000000007, 0, 1)
	local v144 = v140 + v142 * (v143 * v143 * (3 - 2 * v143))
	local v145 = v_u_6((p108 - 7.04) / 0.22999999999999954, 0, 1)
	local v146 = v145 * v145 * (3 - 2 * v145)
	local v147 = v_u_6((7.56 - p108) / 0.29000000000000004, 0, 1)
	local v148 = v146 * (v147 * v147 * (3 - 2 * v147))
	local v149 = v_u_6((p108 - 7.57) / 0.14999999999999947, 0, 1)
	local v150 = v149 * v149 * (3 - 2 * v149)
	local v151 = v_u_6((8.2 - p108) / 0.47999999999999954, 0, 1)
	local v152 = v148 + v150 * (v151 * v151 * (3 - 2 * v151))
	local v153 = v_u_6((p108 - 10.27) / 0.2599999999999998, 0, 1)
	local v154 = v153 * v153 * (3 - 2 * v153)
	local v155 = v_u_6((10.92 - p108) / 0.39000000000000057, 0, 1)
	local v156 = v154 * (v155 * v155 * (3 - 2 * v155))
	local v157 = v_u_6((p108 - 10.91) / 0.35999999999999943, 0, 1)
	local v158 = v157 * v157 * (3 - 2 * v157)
	local v159 = v_u_6((11.53 - p108) / 0.2599999999999998, 0, 1)
	local v160 = v156 + v158 * (v159 * v159 * (3 - 2 * v159))
	local v161 = v_u_6((p108 - 11.91) / 0.2599999999999998, 0, 1)
	local v162 = v161 * v161 * (3 - 2 * v161)
	local v163 = v_u_6((13.07 - p108) / 0.9000000000000004, 0, 1)
	local v164 = v160 + v162 * (v163 * v163 * (3 - 2 * v163))
	local v165 = p106 >= 21 and p106 <= 24 and true or p106 == 27
	local v166 = (p106 == 19 or (p106 == 22 or (p106 == 23 or p106 == 24))) and true or p106 == 27
	local v167 = 13 * v144 - (v165 and 55 or 31) * v152 - (v166 and 40 or 29) * v164
	local v168 = v_u_6((p108 - 8.08) / 0.15000000000000036, 0, 1)
	local v169 = v168 * v168 * (3 - 2 * v168)
	local v170 = v_u_6((8.52 - p108) / 0.28999999999999915, 0, 1)
	local v171 = v167 + 13 * (v169 * (v170 * v170 * (3 - 2 * v170)))
	if p106 == 22 or p106 == 23 then
		local v172 = v_u_6((p108 - 7.03) / 0.3099999999999996, 0, 1)
		local v173 = v172 * v172 * (3 - 2 * v172)
		local v174 = v_u_6((8.15 - p108) / 0.8100000000000005, 0, 1)
		v171 = v171 - 126 * (v173 * (v174 * v174 * (3 - 2 * v174)))
	end
	if p106 == 27 then
		local v175 = v_u_6((p108 - 11.92) / 0.2900000000000009, 0, 1)
		local v176 = v175 * v175 * (3 - 2 * v175)
		local v177 = v_u_6((12.94 - p108) / 0.7299999999999986, 0, 1)
		v171 = v171 - 88 * (v176 * (v177 * v177 * (3 - 2 * v177)))
	end
	local v178
	if p109 == 4 then
		v178 = p106 == 20 and true or p106 >= 25
	elseif p109 > 4 then
		v178 = p106 == 23 and true or p106 >= 25
	else
		v178 = p106 == 20 and true or p106 >= 24
	end
	local v179
	if v178 then
		v179 = 7 * v164 - 12 * v144
	else
		local v180 = -(v166 and 14 or 0)
		local v181 = v_u_6((p108 - 7.05) / 0.11000000000000032, 0, 1)
		local v182 = v181 * v181 * (3 - 2 * v181)
		local v183 = v_u_6((7.39 - p108) / 0.22999999999999954, 0, 1)
		local v184 = v180 * (v182 * (v183 * v183 * (3 - 2 * v183)))
		local v185 = (p106 == 19 or (p106 == 22 or p106 == 24)) and 27 or 7
		local v186 = v_u_6((p108 - 11.4) / 0.4900000000000002, 0, 1)
		local v187 = v186 * v186 * (3 - 2 * v186)
		local v188 = v_u_6((12.13 - p108) / 0.2400000000000002, 0, 1)
		v179 = v184 - v185 * (v187 * (v188 * v188 * (3 - 2 * v188)))
	end
	return v131, v171, v179
end
local function v_u_273(p190, p191, p192, p193) -- name: castPose
	-- upvalues: (copy) v_u_6, (copy) v_u_10, (copy) v_u_8, (copy) v_u_189, (copy) v_u_104
	if p191.key == "basic" then
		local v194 = p192 - p191.at
		if p190 >= 19 then
			local v195 = v194 < 0.32 and 6 or (v194 < 0.5 and 4 or 1)
			local v196 = v_u_6((v194 - -0.04) / 0.17, 0, 1)
			local v197 = v196 * v196 * (3 - 2 * v196)
			local v198 = v_u_6((0.54 - v194) / 0.41000000000000003, 0, 1)
			return v195, -32 * (v197 * (v198 * v198 * (3 - 2 * v198))), 0
		end
		local v199 = v194 < 0.12 and 5 or (v194 < 0.36 and 6 or (v194 < 0.58 and 4 or 1))
		local v200 = v_u_6((v194 - 0) / 0.11, 0, 1)
		local v201 = v200 * v200 * (3 - 2 * v200)
		local v202 = v_u_6((0.21 - v194) / 0.09999999999999999, 0, 1)
		local v203 = 15 * (v201 * (v202 * v202 * (3 - 2 * v202)))
		local v204 = v_u_6((v194 - 0.12) / 0.11000000000000001, 0, 1)
		local v205 = v204 * v204 * (3 - 2 * v204)
		local v206 = v_u_6((0.6 - v194) / 0.37, 0, 1)
		return v199, v203 - 29 * (v205 * (v206 * v206 * (3 - 2 * v206))), 0
	end
	local v207 = p191.m
	local v208 = v207.origin
	local v209 = p192 - p191.at
	if p191.key == "basic" then
		v209 = v209 + (p191.ch >= 19 and 0.53 or 0.548)
	elseif p191.key == "bossUlt" and not p191.fired then
		v209 = v_u_10(v209, 1.7)
	end
	local v210 = v208 + (v_u_6(v_u_8(v209 * p191.m.fps + 0.5) + 1, 1, #p191.m.frames) - 1) / v207.fps
	if p190 >= 19 then
		return v_u_189(p190, p191, v210, p193)
	end
	if not p191.boss then
		local v211 = v_u_6((v210 - 0.48) / 0.45999999999999996, 0, 1)
		local v212 = v211 * v211 * (3 - 2 * v211)
		local v213 = v_u_6((1.04 - v210) / 0.10000000000000009, 0, 1)
		local v214 = v212 * (v213 * v213 * (3 - 2 * v213))
		local v215 = v_u_6((v210 - 1.81) / 0.48999999999999977, 0, 1)
		local v216 = v215 * v215 * (3 - 2 * v215)
		local v217 = v_u_6((2.46 - v210) / 0.16000000000000014, 0, 1)
		local v218 = v214 + v216 * (v217 * v217 * (3 - 2 * v217))
		local v219 = v_u_6((v210 - 0.93) / 0.15000000000000002, 0, 1)
		local v220 = v219 * v219 * (3 - 2 * v219)
		local v221 = v_u_6((1.56 - v210) / 0.48, 0, 1)
		local v222 = v220 * (v221 * v221 * (3 - 2 * v221))
		local v223 = v_u_6((v210 - 2.33) / 0.16999999999999993, 0, 1)
		local v224 = v223 * v223 * (3 - 2 * v223)
		local v225 = v_u_6((3.3 - v210) / 0.7999999999999998, 0, 1)
		local v226 = v222 + v224 * (v225 * v225 * (3 - 2 * v225))
		local v227 = v210 < 0.53 and 2 or (v210 < 1 and 3 or (v210 < 1.34 and 4 or (v210 < 1.51 and 2 or (v210 < 1.87 and 1 or (v210 < 2.41 and 3 or (v210 < 2.97 and 4 or (v210 < 3.16 and 3 or (v210 < 3.32 and 2 or 1))))))))
		local v228 = 17 * v218 - 34 * v226
		if p190 ~= 16 then
			return v227, v228, -10 * v218 + 3 * v226
		end
		local v229 = v_u_6((v210 - 2.21) / 0.20999999999999996, 0, 1)
		local v230 = v229 * v229 * (3 - 2 * v229)
		local v231 = v_u_6((2.63 - v210) / 0.20999999999999996, 0, 1)
		return v227, v228, -10 * (v230 * (v231 * v231 * (3 - 2 * v231)))
	end
	local v232 = 1
	for _, v233 in ipairs(v_u_104) do
		if v210 < v233[1] then
			break
		end
		v232 = v233[2]
	end
	local v234 = p190 == 18 and v210 >= 9.14 and (v210 < 10.79 and 8 or (v210 < 10.99 and 4 or 1)) or v232
	local v235 = v_u_6((v210 - 4.47) / 0.5200000000000005, 0, 1)
	local v236 = v235 * v235 * (3 - 2 * v235)
	local v237 = v_u_6((5.12 - v210) / 0.1299999999999999, 0, 1)
	local v238 = v236 * (v237 * v237 * (3 - 2 * v237))
	local v239 = v_u_6((v210 - 6.66) / 1.33, 0, 1)
	local v240 = v239 * v239 * (3 - 2 * v239)
	local v241 = v_u_6((8.35 - v210) / 0.35999999999999943, 0, 1)
	local v242 = v238 + v240 * (v241 * v241 * (3 - 2 * v241))
	local v243 = v_u_6((v210 - 8.78) / 0.25, 0, 1)
	local v244 = v243 * v243 * (3 - 2 * v243)
	local v245 = v_u_6((9.25 - v210) / 0.22000000000000064, 0, 1)
	local v246 = v242 + v244 * (v245 * v245 * (3 - 2 * v245))
	local v247 = v_u_6((v210 - 5) / 0.20000000000000018, 0, 1)
	local v248 = v247 * v247 * (3 - 2 * v247)
	local v249 = v_u_6((5.97 - v210) / 0.7699999999999996, 0, 1)
	local v250 = v248 * (v249 * v249 * (3 - 2 * v249))
	local v251 = v_u_6((v210 - 8.18) / 0.28000000000000114, 0, 1)
	local v252 = v251 * v251 * (3 - 2 * v251)
	local v253 = v_u_6((8.7 - v210) / 0.23999999999999844, 0, 1)
	local v254 = v250 + v252 * (v253 * v253 * (3 - 2 * v253)) * 0.53
	local v255 = v_u_6((v210 - 8.62) / 0.20000000000000107, 0, 1)
	local v256 = v255 * v255 * (3 - 2 * v255)
	local v257 = v_u_6((9.09 - v210) / 0.2699999999999996, 0, 1)
	local v258 = v254 + v256 * (v257 * v257 * (3 - 2 * v257)) * 0.45
	local v259 = v_u_6((v210 - 9.1) / 0.28000000000000114, 0, 1)
	local v260 = v259 * v259 * (3 - 2 * v259)
	local v261 = v_u_6((10.89 - v210) / 1.5099999999999998, 0, 1)
	local v262 = v258 + v260 * (v261 * v261 * (3 - 2 * v261))
	local v263, v264, v265, v266, v267, v268
	if p190 ~= 18 then
		v272 = p190 == 17 and -16 * v246
		if not v272 then
			if p190 == 16 then
				v263 = v_u_6((v210 - 8.86) / 0.2599999999999998, 0, 1)
				v264 = v263 * v263 * (3 - 2 * v263)
				v265 = v_u_6((9.37 - v210) / 0.25, 0, 1)
				v272 = -11 * (v264 * (v265 * v265 * (3 - 2 * v265))) or 0
			else
				v272 = 0
			end
		end
		if p190 == 15 then
			v266 = v_u_6((v210 - 4.93) / 0.28000000000000025, 0, 1)
			v267 = v266 * v266 * (3 - 2 * v266)
			v268 = v_u_6((5.63 - v210) / 0.41999999999999993, 0, 1)
			v272 = v272 - 12 * (v267 * (v268 * v268 * (3 - 2 * v268)))
		end
		return v234, 13 * v246 - v262 * (p190 == 16 and 55 or 29), v272
	end
	local v269 = v_u_6((v210 - 7.15) / 0.8099999999999996, 0, 1)
	local v270 = v269 * v269 * (3 - 2 * v269)
	local v271 = v_u_6((8.32 - v210) / 0.3600000000000003, 0, 1)
	local v272 = -19 * (v270 * (v271 * v271 * (3 - 2 * v271)))
	if v272 then
		if p190 == 15 then
			v266 = v_u_6((v210 - 4.93) / 0.28000000000000025, 0, 1)
			v267 = v266 * v266 * (3 - 2 * v266)
			v268 = v_u_6((5.63 - v210) / 0.41999999999999993, 0, 1)
			v272 = v272 - 12 * (v267 * (v268 * v268 * (3 - 2 * v268)))
		end
		return v234, 13 * v246 - v262 * (p190 == 16 and 55 or 29), v272
	end
	v272 = p190 == 17 and -16 * v246
	if not v272 then
		if p190 == 16 then
			v263 = v_u_6((v210 - 8.86) / 0.2599999999999998, 0, 1)
			v264 = v263 * v263 * (3 - 2 * v263)
			v265 = v_u_6((9.37 - v210) / 0.25, 0, 1)
			v272 = -11 * (v264 * (v265 * v265 * (3 - 2 * v265))) or 0
		else
			v272 = 0
		end
	end
	if p190 == 15 then
		v266 = v_u_6((v210 - 4.93) / 0.28000000000000025, 0, 1)
		v267 = v266 * v266 * (3 - 2 * v266)
		v268 = v_u_6((5.63 - v210) / 0.41999999999999993, 0, 1)
		v272 = v272 - 12 * (v267 * (v268 * v268 * (3 - 2 * v268)))
	end
	return v234, 13 * v246 - v262 * (p190 == 16 and 55 or 29), v272
end
function v_u_4.pose(p274, p275, p276, p277, p278, p279) -- name: pose
	-- upvalues: (copy) v_u_273, (copy) v_u_6, (copy) v_u_12, (copy) v_u_7, (copy) v_u_2, (copy) v_u_14, (copy) v_u_10
	local v280 = p277.worldChapter
	local v281 = p277.worldSlot
	local v282 = p274.clock
	local v283 = v281 == 4
	local v284 = p274.worldFX
	if v284 then
		v284 = v284.voices[p276.slot]
	end
	if v284 then
		v284 = v284.cast
	end
	local v285 = v282 - (p275.worldBorn or v282)
	p275.worldBorn = p275.worldBorn or v282
	local v286 = v282 - (p275.hitAt or -2)
	local v287
	if v280 >= 19 then
		if v281 == 4 then
			v287 = v280 == 20 and true or v280 >= 25
		elseif v281 > 4 then
			v287 = v280 == 23 and true or v280 >= 25
		else
			v287 = v280 == 20 and true or v280 >= 24
		end
	elseif v283 or v280 == 16 then
		if v283 then
			v287 = v280 == 17
		else
			v287 = v283
		end
	else
		v287 = true
	end
	local v288 = v282 * (v280 == 15 and 6.7 or (v280 == 16 and 3.7 or 4.6)) + p276.slot * 2.07
	local v289 = 0
	local v290 = 0
	local v291
	if p276.hp <= 0 then
		v291 = 3
	elseif v284 and v284.id == p276.id then
		v291, v289, v290 = v_u_273(v280, v284, v282, v281)
	elseif p276.summoned and (p276.pose == "attack" or p276.pose == "special") then
		local v292 = v282 - (p276.poseAt or 0)
		v291 = v292 < 0.23 and 3 or (v292 < 0.45 and 4 or 2)
	elseif v286 >= 0 and v286 < 0.2 then
		v291 = v286 < 0.125 and 3 or (v283 and 4 or 2)
		local v293 = v_u_6((v286 - 0) / 0.068, 0, 1)
		local v294 = v293 * v293 * (3 - 2 * v293)
		local v295 = v_u_6((0.2 - v286) / 0.132, 0, 1)
		v289 = (v283 and 9 or 14) * (v294 * (v295 * v295 * (3 - 2 * v295)))
		local v296 = -(v283 and 2 or 7)
		local v297 = v_u_6((v286 - 0) / 0.08, 0, 1)
		local v298 = v297 * v297 * (3 - 2 * v297)
		local v299 = v_u_6((0.2 - v286) / 0.12000000000000001, 0, 1)
		v290 = v296 * (v298 * (v299 * v299 * (3 - 2 * v299)))
	elseif v285 < 0.48 then
		v291 = v285 < 0.29 and 2 or (v283 and 4 or 1)
		local v300 = v_u_6(v285 / 0.48, 0, 1)
		v289 = (v283 and 74 or 47) * (1 - v300 * v300 * (3 - 2 * v300))
		if v280 >= 19 then
			local v301 = -(v283 and 35 or 14)
			local v302 = v_u_6((v285 - 0) / 0.2, 0, 1)
			local v303 = v302 * v302 * (3 - 2 * v302)
			local v304 = v_u_6((0.47 - v285) / 0.26999999999999996, 0, 1)
			v290 = v301 * (v303 * (v304 * v304 * (3 - 2 * v304)))
			if v283 and v285 < 0.22 then
				v291 = 7
			end
		elseif v280 == 16 or (v280 == 15 or v280 == 18) then
			local v305 = v_u_6((v285 - 0) / 0.22, 0, 1)
			local v306 = v305 * v305 * (3 - 2 * v305)
			local v307 = v_u_6((0.47 - v285) / 0.24999999999999997, 0, 1)
			v290 = -14 * (v306 * (v307 * v307 * (3 - 2 * v307)))
		end
	elseif v287 then
		v291 = v_u_12(v288) > 0.57 and 2 or 1
		v289 = v_u_7(v288 * 0.59) * 4
	elseif v283 then
		v291 = v_u_12(v288 * 0.7) > 0.68 and 4 or 1
		v289 = v_u_12(v288 * 0.7) * 3
	else
		v291 = v_u_12(v288) > 0.67 and 2 or 1
		v289 = v_u_7(v288) * 2
	end
	local v308 = v_u_2.actors[v280][v281][v291]
	local v309 = v_u_14[v280][v281][v291]
	if v287 then
		local v310 = v290 + v_u_12(v288) * (v283 and 5 or 7)
		if v280 >= 19 then
			v290 = v310 - (v283 and 22 or 35)
		elseif v283 then
			v290 = v310 - 14
		else
			v290 = v310 + v_u_10(-5, v309 * 0.5 - 77)
		end
	end
	p275.guardPhase = v291 - 1
	p275.guardAngle = 0
	p275.guardGhost = false
	p275.guardMove = nil
	p275.riftScale = v309 / v308.h
	p275.riftBlend = 1
	if p276.side == 1 then
		v289 = -v289 or v289
	end
	return p278 + v289, p279 + v290, v290
end
local function v_u_321(p311, p312, p313) -- name: socket
	-- upvalues: (copy) v_u_16, (copy) v_u_15
	local v314 = p311.sprite
	if not (v314 and v314.meta) then
		return p311.x - 57, p311.y - 78
	end
	local v315, v316
	if p313 == 4 then
		local v317 = v_u_16[p312][v314.index] or v_u_16[p312][1]
		v315 = v317[1]
		v316 = v317[2]
	else
		local v318 = v_u_15[p312][p313]
		local v319 = v314.index == 3 and 1 or 3
		v315 = v318[v319]
		v316 = v318[v319 + 1]
	end
	local v320 = v314.meta
	return p311.x + (v315 * v320.w - v320.px) * v314.factor, p311.y + (v316 * v320.h - v320.py) * v314.factor
end
local function v_u_333(p322, p323) -- name: target
	-- upvalues: (copy) v_u_10, (copy) v_u_9
	if p323.tx then
		return p323.tx, p323.ty
	end
	local v324 = nil
	local v325 = nil
	if p323.boss and p323.key ~= "basic" then
		local v326 = (1 / 0)
		local v327 = (-1 / 0)
		local v328 = 0
		local v329 = 0
		for _, v330 in pairs(p322.unitMap) do
			if v330.side ~= 1 or (v330.hp <= 0 or v330.summoned) then
				continue
			end
			local v331, v332 = p322.c:Position(v330)
			v326 = v_u_10(v326, v331)
			v327 = v_u_9(v327, v331)
			v328 = v328 + (v332 - 65)
			v329 = v329 + 1
		end
		if v329 > 0 then
			v324 = (v326 + v327) * 0.5
			v325 = v328 / v329
		end
	end
	if not v324 then
		v324, v325 = p322:Point(p323.target)
	end
	if p323.connected or p323.boss and p323.key ~= "basic" then
		p323.tx = v324
		p323.ty = v325
	end
	return v324, v325
end
local function v_u_350(p334, p335, p336, p337, p338, p339, p340, p341) -- name: aimStrip
	-- upvalues: (copy) v_u_9, (copy) v_u_6
	local v342 = p336 - p334
	local v343 = p337 - p335
	local v344 = v_u_9(0, v342 * v342 + v343 * v343 - ((p339 - 230) * p340) ^ 2)
	local v345 = v_u_6(math.sqrt(v344) / v_u_9(1, p338 - 145), 0.56, 3.1)
	local v346 = math.atan2(v343, v342)
	local v347 = (p339 - 230) * p340
	local v348 = (p338 - 145) * v345
	local v349 = v_u_6(v346 - math.atan2(v347, v348), -0.72, 0.72)
	return p334, p335, 145, 230, p340 + (v345 - p340) * p341, p340, v349 * p341
end
local function v_u_377(p351, p352, p353, p354, p355, p356, p357, p358, p359, p360) -- name: w3Layout
	-- upvalues: (copy) v_u_17, (copy) v_u_350, (copy) v_u_6
	local v361 = v_u_17[p352]
	if p351.key ~= "bossUlt" then
		local v362 = p351.key == "bossSkill"
		local v363 = p351.key == "ult"
		if p353 < (v362 and 7.09 or (v363 and 3.82 or 2.08)) then
			return p354, p355, p356, p357, p360, p360, 0
		end
		if not p351.launched then
			p351.launched = true
			p351.sx = p354
			p351.sy = p355
		end
		local v364 = v362 and 5 or (v363 and 3 or 1)
		local v365 = v_u_6((p353 - (v362 and 7.76 or (v363 and 4.52 or 2.45))) / 0.24, 0, 1)
		local v366 = 1 - v365 * v365 * (3 - 2 * v365)
		return v_u_350(p358, p359, p351.sx, p351.sy, v361[v364], v361[v364 + 1], p360, v366)
	end
	if p353 < 10.34 and (p352 ~= 21 or p353 < 10.2) then
		return p354, p355, p356, p357, p360, p360, 0
	end
	if p353 < 10.34 or p353 >= 11.3 and p353 < 11.92 then
		return v_u_350(p358, p359, p354, p355, p356, p357, p360, 1)
	end
	if (p352 == 19 or (p352 == 22 or (p352 == 23 or p352 == 27))) and p353 < 11.3 then
		local v367 = p353 >= 10.86
		local v368 = v367 and 9 or 7
		if not p351[v368] then
			p351[v368] = { p354, p355 }
		end
		local v369 = v_u_6((p353 - (v367 and 11.22 or 10.7)) / 0.14, 0, 1)
		local v370 = 1 - v369 * v369 * (3 - 2 * v369)
		return v_u_350(p358, p359, p351[v368][1], p351[v368][2], v361[v368], v361[v368 + 1], p360, v370)
	end
	if p352 ~= 19 and (p352 ~= 22 and (p352 ~= 24 and p352 ~= 27)) or (p353 < 11.92 or p353 >= 12.8) then
		return p358, p359, 145, 230, p360, p360, 0
	end
	if not p351.fin then
		p351.fin = { p354, p355 }
	end
	local v371 = v_u_350
	local v372 = p351.fin[1]
	local v373 = p351.fin[2]
	local v374 = v361[11]
	local v375 = v361[12]
	local v376 = v_u_6((p353 - 12.23) / 0.57, 0, 1)
	return v371(p358, p359, v372, v373, v374, v375, p360, 1 - v376 * v376 * (3 - 2 * v376))
end
local function v_u_418(p378, p379, p380, p381, p382) -- name: layout
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_321, (copy) v_u_333, (copy) v_u_377, (copy) v_u_6, (copy) v_u_9, (copy) v_u_17
	local v383 = p379.ch
	local v384 = p381.m
	local v385 = v384.origin + (p382 - 1) / v384.fps
	local v386 = p380.data
	local v387
	if v386 and (v386.art == "Enemies" and v386.row) then
		v387 = v_u_1.Enemies[v386.row + 1]
		if not (v387 and (v387.worldChapter and v_u_2.actors[v387.worldChapter])) then
			v387 = nil
		end
	else
		v387 = nil
	end
	local v388, v389 = v_u_321(p380, v383, v387.worldSlot)
	local v390, v391 = v_u_333(p378, p381)
	local v392 = v384.sockets[p382]
	local v393 = v392[1]
	local v394 = v392[2]
	local v395 = p381.key == "bossUlt" and 1.68 or (p381.key == "bossSkill" and 1.58 or (p381.key == "basic" and 1.06 or 1.12))
	if v383 >= 19 then
		return v_u_377(p381, v383, v385, v388, v389, v393, v394, v390, v391, v395)
	elseif p381.key == "bossUlt" then
		local v396 = v_u_6((p380.x - v390) / 336, 1.26, 2.35)
		if v383 == 18 and (v385 >= 9.16 and v385 < 10.78) then
			local v397 = v388 - v390
			local v398 = v389 - v391
			local v399 = v393 - 146
			local v400 = v394 - 220
			local v401 = (v397 * v397 + v398 * v398) / v_u_9(1, v399 * v399 + v400 * v400)
			local v402 = math.sqrt(v401)
			local v403 = math.atan2(v398, v397) - math.atan2(v400, v399)
			return v388, v389, v393, v394, v_u_6(v402, 1, 2.8), v395, v403
		elseif v385 < 8.3 or v385 > 8.86 and v385 < 9.24 then
			return v388, v389, v393, v394, v395, v395, 0
		else
			return v390, v391, 146, 220, v396, v395, 0
		end
	else
		local v404 = p381.key == "bossSkill" and 5.12 or (p381.key == "ult" and 2.46 or 1.04)
		local v405 = p381.key == "bossSkill" and 5.6 or (p381.key == "ult" and 2.85 or 1.36)
		if v385 < v404 then
			p381.sx = v388
			p381.sy = v389
			return v388, v389, v393, v394, v395, v395, 0
		end
		if not p381.launched then
			p381.launched = true
			p381.sx = v388
			p381.sy = v389
		end
		local v406 = p381.key == "bossSkill" and 5 or (p381.key == "ult" and 3 or 1)
		local v407 = v_u_17[v383]
		local v408 = v407[v406]
		local v409 = v407[v406 + 1]
		local v410 = v_u_6((v385 - v404) / (v405 - v404), 0, 1)
		local v411 = v_u_6((p381.sx - v390) / v_u_9(v408 - 146, 1), 0.58, 2.7)
		local v412 = v_u_6((v385 - v405) / 0.16, 0, 1)
		local v413 = v412 * v412 * (3 - 2 * v412)
		local v414 = v411 + (v395 - v411) * v413
		local v415 = p381.sx
		local v416 = v415 + (v390 - v415) * v410
		local v417 = p381.sy
		return v416, v417 + (v391 - v417) * v410, v408 + (146 - v408) * v410, v409 + (220 - v409) * v410, v414, v395, 0
	end
end
local function v_u_432(p419, p420, p421, p422, p423, p424, p425, p426, p427) -- name: layer
	-- upvalues: (copy) v_u_7, (copy) v_u_12, (copy) v_u_13, (copy) v_u_11
	if p420 then
		local v428 = ((p420.l + p420.r) * 0.5 - p423) * p425
		local v429 = ((p420.t + p420.b) * 0.5 - p424) * p426
		local v430 = v_u_7(p427)
		local v431 = v_u_12(p427)
		p419.Position = v_u_13(v_u_11(p421 + v428 * v430 - v429 * v431), (v_u_11(p422 + v428 * v431 + v429 * v430)))
		p419.Size = v_u_13(v_u_11((p420.r - p420.l) * p425), (v_u_11((p420.b - p420.t) * p426)))
		p419.Rotation = math.deg(p427)
		p419.ImageRectOffset = Vector2.new(p420.x, p420.y)
		p419.ImageRectSize = Vector2.new(p420.w, p420.h)
		if p419.Image ~= p420.id then
			p419.Image = p420.id
		end
		p419.Visible = true
	else
		p419.Visible = false
	end
end
function v_u_4.draw(p433, p434) -- name: draw
	-- upvalues: (copy) v_u_10, (copy) v_u_103, (copy) v_u_8, (copy) v_u_6, (copy) v_u_418, (copy) v_u_432, (copy) v_u_333
	local v435 = p433.worldFX
	for _, v436 in pairs(v435.voices) do
		local v437 = v436.cast
		if not v437 then
			continue
		end
		local v438 = p433.views[v437.id]
		local v439 = p433.clock - v437.at
		if v437.key == "basic" then
			v439 = v439 + (v437.ch >= 19 and 0.53 or 0.548)
		elseif v437.key == "bossUlt" and not v437.fired then
			v439 = v_u_10(v439, 1.7)
		end
		if v438 and (not v438.retire and (v438.data.hp > 0 and (v437.m.duration > v439 and (not p434.done or p433.clock <= p434.time + 0.74)))) then
			v_u_103(p433, v436, v437, v439)
			if not v436.front then
				continue
			end
			if v438.x and (p433.c.p.settings.fx ~= false and v439 >= 0) then
				local v440 = v_u_6(v_u_8(v439 * v437.m.fps + 0.5) + 1, 1, #v437.m.frames)
				local v441, v442, v443, v444, v445, v446, v447 = v_u_418(p433, v435, v438, v437, v440)
				v_u_432(v436.front, v437.m.frames[v440], v441, v442, v443, v444, v445, v446, v447)
				if v435.ch >= 19 and v437.key == "bossUlt" then
					local v448, v449 = v_u_333(p433, v437)
					v_u_432(v436.back, v437.m.back[v440], v448, v449, 145, 230, v_u_6((v438.x - v448) / 317, 1.08, 2.55), 1.68, 0)
				elseif v435.ch >= 19 and v437.m.back[v440] then
					local v450, v451 = v_u_333(p433, v437)
					v_u_432(v436.back, v437.m.back[v440], v450, v451, 145, 230, v437.boss and 1.58 or 1.12, v437.boss and 1.58 or 1.12, 0)
				elseif v437.key == "bossUlt" then
					local v452, v453 = v_u_333(p433, v437)
					v_u_432(v436.back, v437.m.back[v440], v452, v453, 146, 220, v_u_6((v438.x - v452) / 336, 1.26, 2.35), 1.68, 0)
				else
					v_u_432(v436.back, v437.m.back[v440], v441, v442, v443, v444, v445, v446, v447)
				end
				if not (v436.front.Visible and v436.front.IsLoaded) then
					continue
				end
				v435.stats.visible = (v435.stats.visible or 0) + 1
			else
				v436.front.Visible = false
				v436.back.Visible = false
			end
		else
			if v436.audio then
				v436.audio:Stop()
			end
			if v436.front then
				v436.front.Visible = false
				v436.back.Visible = false
			end
			v436.cast = nil
		end
	end
end
return v_u_4
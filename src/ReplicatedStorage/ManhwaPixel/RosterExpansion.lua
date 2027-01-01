-- Path : ReplicatedStorage.ManhwaPixel.RosterExpansion
local v_u_1 = {
	["Assets"] = {
		["Thor"] = "129443194767577",
		["Adam"] = "113772685458330",
		["Zeus"] = "84963206986056",
		["Buddha"] = "132674281306935",
		["Sasaki"] = "133163839116702",
		["Qin"] = "118184208722693",
		["Jack"] = "84600262420689",
		["Tesla"] = "123602450337401",
		["Chung"] = "81734224865726",
		["Cheon"] = "123130825642548",
		["Gongja"] = "86570942311239",
		["Lloyd"] = "134456865260465",
		["Hansoo"] = "118319569984635",
		["Sooyoung"] = "123118008191871",
		["Sangah"] = "117468768375499"
	},
	["AwakeAssets"] = {
		["chung"] = "130422913688494",
		["cheon"] = "107036863132587",
		["gongja"] = "126485614736686",
		["lloyd"] = "113231713274704",
		["sooyoung"] = "132069770928229",
		["sangah"] = "115015226605352",
		["hansoo"] = "85442308817400"
	},
	["AllOrder"] = {
		"adam",
		"zeus",
		"thor",
		"buddha",
		"sasaki",
		"jack",
		"qin",
		"tesla",
		"chung",
		"cheon",
		"gongja",
		"lloyd",
		"hansoo",
		"sooyoung",
		"sangah"
	},
	["Order"] = {
		"chung",
		"cheon",
		"gongja",
		"lloyd",
		"hansoo",
		"sooyoung",
		"sangah"
	},
	["Disabled"] = {
		["adam"] = true,
		["zeus"] = true,
		["thor"] = true,
		["buddha"] = true,
		["sasaki"] = true,
		["jack"] = true,
		["qin"] = true,
		["tesla"] = true
	}
}
local v2 = {
	["adam"] = {
		["name"] = "ADAM",
		["r"] = 4,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "Adam",
		["interval"] = 1.4,
		["hits"] = nil,
		["duration"] = 0.65,
		["special"] = "DIVINE REPLICATION",
		["specialDuration"] = 1.35,
		["specialTarget"] = "SINGLE / COUNTER",
		["passive"] = "EYES OF THE LORD",
		["passiveStats"] = nil,
		["passiveText"] = "20% dodge. Dodging an attack schedules a 60% counter, at most once every 2 seconds.",
		["specialText"] = "Read the opponent and answer with three rapid copied punches.",
		["color"] = "#b8ed8a",
		["normalStyle"] = "punch",
		["attackName"] = "DIVINE KNUCKLES",
		["attackText"] = "Two quick punches. Each contact gains normal attack energy.",
		["hits"] = {
			{ 0.24, 0.55 },
			{ 0.42, 0.45 }
		},
		["passiveStats"] = {
			["dodge"] = 0.2
		}
	},
	["zeus"] = {
		["name"] = "ZEUS",
		["r"] = 4,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "Zeus",
		["interval"] = 1.75,
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "THE FIST THAT SURPASSED TIME",
		["specialDuration"] = 1.7,
		["specialTarget"] = "SINGLE / TIME STOP",
		["passive"] = "ADAMAS RESOLVE",
		["passiveText"] = "Once per battle, falling below 40% HP grants 25% Guard and 20% Might for 6 seconds.",
		["specialText"] = "A compact punch strikes one enemy and briefly stops their time.",
		["color"] = "#ffe5a3",
		["normalStyle"] = "punch",
		["attackName"] = "METEOR JAB",
		["attackText"] = "A heavy close-range punch.",
		["hits"] = {
			{ 0.45, 1.1 }
		}
	},
	["thor"] = {
		["name"] = "THOR",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "light",
		["art"] = "Thor",
		["interval"] = 1.9,
		["hits"] = nil,
		["duration"] = 0.9,
		["special"] = "GEIRROD: THOR\'S HAMMER",
		["specialDuration"] = 1.9,
		["specialTarget"] = "AOE / STUN",
		["passive"] = "AWAKENED MJOLNIR",
		["passiveText"] = "Every third normal attack adds a 50% thunder echo to each enemy.",
		["specialText"] = "Swing Mjolnir with full force, striking every enemy with a short stun.",
		["color"] = "#ffb45e",
		["normalStyle"] = "hammer",
		["attackName"] = "MJOLNIR",
		["attackText"] = "A slow, powerful physical hammer swing.",
		["hits"] = {
			{ 0.58, 1.15 }
		}
	},
	["buddha"] = {
		["name"] = "BUDDHA",
		["r"] = 4,
		["role"] = "tank",
		["element"] = "light",
		["art"] = "Buddha",
		["interval"] = 1.65,
		["hits"] = nil,
		["duration"] = 0.85,
		["special"] = "SIX REALMS STAFF",
		["specialDuration"] = 1.8,
		["specialTarget"] = "SPLASH / GUARD",
		["passive"] = "FUTURE SIGHT",
		["passiveStats"] = nil,
		["passiveText"] = "15% dodge. Dodging restores 8 energy and grants 15% Guard for 2 seconds.",
		["specialText"] = "Sweep the field with the Six Realms Staff, then crush the front target and guard against the reply.",
		["color"] = "#64e7c5",
		["normalStyle"] = "staff",
		["attackName"] = "SIX REALMS STRIKE",
		["attackText"] = "A deliberate short staff strike.",
		["hits"] = {
			{ 0.48, 1 }
		},
		["passiveStats"] = {
			["dodge"] = 0.15
		}
	},
	["sasaki"] = {
		["name"] = "SASAKI KOJIRO",
		["shortName"] = "SASAKI",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "water",
		["art"] = "Sasaki",
		["interval"] = 1.5,
		["hits"] = nil,
		["duration"] = 0.7,
		["special"] = "TSUBAME GAESHI",
		["specialDuration"] = 1.6,
		["specialTarget"] = "SINGLE / ARMOR BREAK",
		["passive"] = "THOUSAND IMAGE DEFENSE",
		["passiveStats"] = nil,
		["passiveText"] = "Each normal attack adds 2% critical chance for this wave, up to 20%.",
		["specialText"] = "Four precise twin-sword cuts find a weakness in the target\'s defense.",
		["color"] = "#8edbff",
		["normalStyle"] = "twinblade",
		["attackName"] = "TWIN SWORD FORM",
		["attackText"] = "Two compact cuts, one with each blade.",
		["hits"] = {
			{ 0.28, 0.55 },
			{ 0.46, 0.45 }
		},
		["passiveStats"] = {
			["dodge"] = 0.1
		}
	},
	["jack"] = {
		["name"] = "JACK THE RIPPER",
		["shortName"] = "JACK",
		["r"] = 2,
		["role"] = "ranged",
		["element"] = "dark",
		["art"] = "Jack",
		["interval"] = 1.6,
		["hits"] = nil,
		["duration"] = 0.7,
		["special"] = "DEAR GOD",
		["specialDuration"] = 1.6,
		["specialTarget"] = "SINGLE / DECAY",
		["passive"] = "DIVINE GLOVES",
		["passiveStats"] = nil,
		["passiveText"] = "Every fourth normal attack applies Decay.",
		["specialText"] = "Step in with two piercing gloved hands, inflicting Decay and Armor Break.",
		["color"] = "#f687a3",
		["normalStyle"] = "knife",
		["lungeSpecial"] = true,
		["attackName"] = "THROWING KNIVES",
		["attackText"] = "Throw a small divine knife at the front enemy.",
		["hits"] = {
			{ 0.32, 1 }
		},
		["passiveStats"] = {
			["crit"] = 0.1
		}
	},
	["qin"] = {
		["name"] = "QIN SHI HUANG",
		["r"] = 3,
		["role"] = "tank",
		["element"] = "nature",
		["art"] = "Qin",
		["interval"] = 1.75,
		["hits"] = nil,
		["duration"] = 0.7,
		["special"] = "HEAVENLY HAND OF DEFENSE",
		["specialDuration"] = 1.7,
		["specialTarget"] = "SINGLE / REFLECT",
		["passive"] = "CHIYOU",
		["passiveStats"] = nil,
		["passiveText"] = "Every third direct hit taken grants 20% Guard for 3 seconds and schedules a palm counter.",
		["specialText"] = "Redirect force into the front enemy, shield yourself and reflect incoming damage for a short time.",
		["color"] = "#e9c66b",
		["normalStyle"] = "palm",
		["attackName"] = "CHIYOU PALM",
		["attackText"] = "A precise palm strike with divine finger guards.",
		["hits"] = {
			{ 0.3, 1.05 }
		},
		["passiveStats"] = {
			["dr"] = 0.12
		}
	},
	["tesla"] = {
		["name"] = "NIKOLA TESLA",
		["shortName"] = "TESLA",
		["r"] = 4,
		["role"] = "ranged",
		["element"] = "light",
		["art"] = "Tesla",
		["interval"] = 1.65,
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "TESLA WARP",
		["specialDuration"] = 1.9,
		["specialTarget"] = "AOE / PLASMA",
		["passive"] = "GEMATRIA ZONE",
		["passiveStats"] = nil,
		["passiveText"] = "Normal attacks build 2.5% attack power for this wave, up to 15%.",
		["specialText"] = "A plasma field pulses twice, followed by a warped Plasma Pulse Punch against the front target.",
		["color"] = "#5de5ee",
		["normalStyle"] = "plasma",
		["attackName"] = "PLASMA PULSE PUNCH",
		["attackText"] = "A concentrated plasma punch from Super Automaton Beta.",
		["hits"] = {
			{ 0.4, 1.1 }
		},
		["passiveStats"] = {
			["en"] = 0.12
		}
	},
	["chung"] = {
		["name"] = "CHUNG MYUNG",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "nature",
		["art"] = "Chung",
		["interval"] = 1.4,
		["hits"] = nil,
		["duration"] = 0.7,
		["special"] = "24-MOVEMENT PLUM BLOSSOM SWORD",
		["specialDuration"] = 1.9,
		["specialTarget"] = "SINGLE + SPLASH",
		["passive"] = "PLUM BLOSSOM SWORD SAINT",
		["passiveStats"] = nil,
		["passiveText"] = "+10% crit chance. Every third normal attack that connects echoes for 35% ATK against all enemies.",
		["specialText"] = "Six quick cuts converge on one target, followed by a blooming sword wave.",
		["color"] = "#f6a2d4",
		["normalStyle"] = "blade",
		["attackName"] = "MOUNT HUA SWORD",
		["attackText"] = "A fast, clean sword cut.",
		["hits"] = {
			{ 0.3, 1 }
		},
		["passiveStats"] = {
			["crit"] = 0.1
		}
	},
	["cheon"] = {
		["name"] = "CHEON YEO WOON",
		["shortName"] = "CHEON YEOWOON",
		["r"] = 4,
		["role"] = "fighter",
		["element"] = "dark",
		["art"] = "Cheon",
		["interval"] = 1.45,
		["hits"] = nil,
		["duration"] = 0.75,
		["special"] = "SWORD FORCE OF THE SKY DEMON",
		["specialDuration"] = 2,
		["specialTarget"] = "SINGLE + SPLASH / DECAY",
		["passive"] = "NANO RECOVERY",
		["passiveStats"] = nil,
		["passiveText"] = "+5% DEF and 3% lifesteal. Once per wave, survive a direct hit below 35% HP to heal 20% max HP and gain Guard.",
		["specialText"] = "Five sword-force cuts are followed by a demonic blade wave that inflicts Decay.",
		["color"] = "#fa7187",
		["normalStyle"] = "blade",
		["attackName"] = "HEAVENLY DEMON BLADE",
		["attackText"] = "Two efficient cuts assisted by Nano\'s analysis.",
		["hits"] = {
			{ 0.28, 0.6 },
			{ 0.46, 0.4 }
		},
		["passiveStats"] = {
			["ls"] = 0.03,
			["dr"] = 0.05
		}
	},
	["gongja"] = {
		["name"] = "KIM GONGJA",
		["r"] = 3,
		["role"] = "tank",
		["element"] = "dark",
		["art"] = "Gongja",
		["interval"] = 1.7,
		["hits"] = nil,
		["duration"] = 0.75,
		["special"] = "HOLY SWORD OF PROTECTION",
		["specialDuration"] = 1.7,
		["specialTarget"] = "SINGLE / TEAM SHIELD",
		["passive"] = "RETURNER\'S CLOCKWORK WATCH",
		["passiveStats"] = nil,
		["passiveText"] = "+8% DEF. Once per battle, revive at 30% HP and gain 50 energy unless energy gain is blocked.",
		["specialText"] = "A holy-sword strike damages one enemy and places a protective shield on the team.",
		["color"] = "#f3cf76",
		["normalStyle"] = "blade",
		["attackName"] = "SWORD EMPEROR TRAINING",
		["attackText"] = "A measured sword thrust.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["passiveStats"] = {
			["dr"] = 0.08
		}
	},
	["lloyd"] = {
		["name"] = "LLOYD FRONTERA",
		["shortName"] = "LLOYD",
		["r"] = 2,
		["role"] = "support",
		["element"] = "nature",
		["art"] = "Lloyd",
		["interval"] = 1.8,
		["hits"] = nil,
		["duration"] = 0.75,
		["special"] = "ASRAHAN CORE / SHOVEL",
		["specialDuration"] = 1.9,
		["specialTarget"] = "TEAM SHIELD / CONTROL",
		["passive"] = "MANA ABSORPTION",
		["passiveStats"] = nil,
		["passiveText"] = "+10% energy gain. Normal hits steal up to 5 energy from a surviving enemy.",
		["specialText"] = "Build a mana wall that shields and energizes allies; a shovel-driven shock slows the enemies.",
		["color"] = "#c5db8d",
		["normalStyle"] = "shovel",
		["attackName"] = "MANA SHOVEL",
		["attackText"] = "A solid mana-charged shovel strike.",
		["hits"] = {
			{ 0.4, 1 }
		},
		["passiveStats"] = {
			["en"] = 0.1
		}
	},
	["hansoo"] = {
		["name"] = "KANG HAN SOO",
		["shortName"] = "KANG HANSOO",
		["r"] = 3,
		["role"] = "fighter",
		["element"] = "fire",
		["art"] = "Hansoo",
		["interval"] = 1.55,
		["hits"] = nil,
		["duration"] = 0.75,
		["special"] = "DARK ENERGY STRIKES",
		["specialDuration"] = 1.7,
		["specialTarget"] = "SINGLE / WEAKEN",
		["passive"] = "RELENTLESS HERO",
		["passiveStats"] = nil,
		["passiveText"] = "5% lifesteal. Each kill grants +10% ATK this wave, up to +30%.",
		["specialText"] = "Three heavy close-range strikes break down the target and reduce its damage.",
		["color"] = "#ffa666",
		["normalStyle"] = "blade",
		["attackName"] = "HERO\'S SWORD",
		["attackText"] = "A bluntly efficient sword attack.",
		["hits"] = {
			{ 0.35, 1 }
		},
		["passiveStats"] = {
			["ls"] = 0.05
		}
	},
	["sooyoung"] = {
		["name"] = "HAN SOOYOUNG",
		["shortName"] = "HAN SOOYOUNG",
		["r"] = 2,
		["role"] = "ranged",
		["element"] = "fire",
		["art"] = "Sooyoung",
		["interval"] = 1.6,
		["hits"] = nil,
		["duration"] = 0.7,
		["special"] = "BLACK FLAMES / AVATAR",
		["specialDuration"] = 2,
		["specialTarget"] = "AOE / BURN",
		["passive"] = "AVATAR",
		["passiveStats"] = nil,
		["passiveText"] = "+8% dodge. The first direct hit survived each wave grants a shield equal to 12% max HP.",
		["specialText"] = "Black dragon flames burn every enemy, followed by an Avatar\'s echo against the front target.",
		["color"] = "#c797ff",
		["normalStyle"] = "blackflame",
		["attackName"] = "BLACK FLAMES",
		["attackText"] = "A concentrated spark of the Abyssal Black Flame Dragon.",
		["hits"] = {
			{ 0.35, 1 }
		},
		["passiveStats"] = {
			["dodge"] = 0.08
		}
	},
	["sangah"] = {
		["name"] = "YOO SANGAH",
		["r"] = 2,
		["role"] = "support",
		["element"] = "nature",
		["art"] = "Sangah",
		["interval"] = 1.7,
		["hits"] = nil,
		["duration"] = 0.8,
		["special"] = "ARIADNE\'S THREAD",
		["specialDuration"] = 1.8,
		["specialTarget"] = "TEAM HASTE / ENEMY BIND",
		["passive"] = "HERMES WALKING METHOD",
		["passiveStats"] = nil,
		["passiveText"] = "+5% DEF and +12% energy gain. Every third normal attack that connects grants all allies 5 energy and brief Haste.",
		["specialText"] = "Divine threads slow and weaken enemies while allies gain Haste and energy.",
		["color"] = "#9ae7bd",
		["normalStyle"] = "thread",
		["attackName"] = "DIVINE THREAD",
		["attackText"] = "A precise thread lash.",
		["hits"] = {
			{ 0.38, 1 }
		},
		["passiveStats"] = {
			["en"] = 0.12,
			["dr"] = 0.05
		}
	}
}
v_u_1.Heroes = v2
v_u_1.Series = {
	["chung"] = "Return of the Blossoming Blade",
	["cheon"] = "Nano Machine",
	["gongja"] = "SSS-Class Revival Hunter",
	["lloyd"] = "The Greatest Estate Developer",
	["hansoo"] = "FFF-Class Trashero",
	["sooyoung"] = "Omniscient Reader\'s Viewpoint",
	["sangah"] = "Omniscient Reader\'s Viewpoint"
}
v_u_1.Contacts = {
	["adam"] = { 0.36, 0.58, 0.86 },
	["zeus"] = { 0.65 },
	["thor"] = { 0.78 },
	["buddha"] = { 0.55, 0.94 },
	["sasaki"] = {
		0.36,
		0.53,
		0.7,
		0.92
	},
	["jack"] = { 0.58, 0.85 },
	["qin"] = { 0.7 },
	["tesla"] = { 0.45, 0.85, 1.22 },
	["chung"] = {
		0.36,
		0.48,
		0.6,
		0.72,
		0.84,
		0.96,
		1.22
	},
	["cheon"] = {
		0.38,
		0.52,
		0.66,
		0.8,
		0.94,
		1.25
	},
	["gongja"] = { 0.62 },
	["lloyd"] = { 0.64, 0.92 },
	["hansoo"] = { 0.42, 0.72, 1.08 },
	["sooyoung"] = { 0.65, 1.25 },
	["sangah"] = { 0.6 }
}
v_u_1.AwakeCombatNotes = {
	["chung"] = "Six petal cuts focus one enemy. The final sword wave hits all enemies. Awakened damage increases by 25%.",
	["cheon"] = "Five guided sword cuts lead into a blade wave. The wave hits all enemies and applies Decay for 4.6 seconds.",
	["gongja"] = "A measured sword strike hits the front enemy. All allies receive a five-second shield worth 17.25% of their maximum HP.",
	["lloyd"] = "Raise a mana wall to shield allies for 13.8% maximum HP and restore 11.5 energy. The shovel strike slows enemies for 3.45 seconds.",
	["hansoo"] = "Three sword strikes hit one enemy. The third applies Weaken for 4.6 seconds.",
	["sooyoung"] = "Dragonfire hits every enemy and burns for 4.6 seconds. An Avatar follows up against the front target.",
	["sangah"] = "Divine threads bind enemies with Slow and Weaken for 3.45 seconds. Allies gain 23% Haste and 17.25 energy."
}
function v_u_1.Apply(p_u_3, p4) -- name: Apply
	-- upvalues: (copy) v_u_1
	for _, v5 in ipairs(v_u_1.AllOrder) do
		local v6 = not p_u_3.Heroes[v5]
		local v7 = "Expansion key already registered: " .. v5
		assert(v6, v7)
		local v8 = p_u_3.DeepCopy and p_u_3.DeepCopy(v_u_1.Heroes[v5]) or table.clone(v_u_1.Heroes[v5])
		local v9 = v_u_1.Assets[v8.art]
		local v10 = "Unapproved or missing actor atlas: " .. v8.art
		assert(v9 or p4, v10)
		v8.key = v5
		v8.row = 0
		v8.awakeRow = 0
		v8.awakeArt = v8.art
		v8.awakeFrameOffset = 0
		if v_u_1.AwakeAssets[v5] then
			v8.awakeArt = v8.art .. "Awake"
			p_u_3.Assets[v8.awakeArt] = "rbxassetid://" .. v_u_1.AwakeAssets[v5]
		end
		v8.animationAtlas = true
		v8.expansion = true
		v8.specialKind = "expansion"
		v8.specialContacts = v_u_1.Contacts[v5]
		v8.lungeSpecial = v8.lungeSpecial or ((v8.role == "fighter" or v8.role == "tank") and true or v5 == "tesla")
		v8.shortName = v8.shortName or v8.name
		v8.awakenName = v8.shortName .. " (AWK)"
		v8.series = v_u_1.Series[v5] or "Record of Ragnarok"
		v8.disabled = v_u_1.Disabled[v5] == true
		p_u_3.Heroes[v5] = v8
		if not v8.disabled then
			p_u_3.Assets[v8.art] = v9 and "rbxassetid://" .. v9 or ""
			local v11 = p_u_3.HeroOrder
			table.insert(v11, v5)
		end
		p_u_3.CanonicalNames[v5] = {
			["name"] = v8.name,
			["shortName"] = v8.shortName,
			["series"] = v8.series
		}
		local v12 = v_u_1.AwakeCombatNotes[v5] or v8.specialText
		p_u_3.AwakenedKits[v5] = {
			["specialDuration"] = v8.specialDuration + 0.2,
			["specialText"] = v12
		}
	end
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.ChungAwake = {
		["base"] = 209,
		["awake"] = 209
	}
	p_u_3.SpriteCellSize.ChungAwake = 256
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.CheonAwake = {
		["base"] = 198,
		["awake"] = 198
	}
	p_u_3.SpriteCellSize.CheonAwake = 256
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.GongjaAwake = {
		["base"] = 195,
		["awake"] = 195
	}
	p_u_3.SpriteCellSize.GongjaAwake = 256
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.LloydAwake = {
		["base"] = 200,
		["awake"] = 200
	}
	p_u_3.SpriteCellSize.LloydAwake = 256
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.SooyoungAwake = {
		["base"] = 222,
		["awake"] = 222
	}
	p_u_3.SpriteCellSize.SooyoungAwake = 256
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.SangahAwake = {
		["base"] = 216,
		["awake"] = 216
	}
	p_u_3.SpriteCellSize.SangahAwake = 256
	p_u_3.SpriteBodyHeight = p_u_3.SpriteBodyHeight or {}
	p_u_3.SpriteBodyHeight.HansooAwake = {
		["base"] = 171,
		["awake"] = 171
	}
	p_u_3.SpriteCellSize.HansooAwake = 256
	p_u_3.CollectionGoals = {
		4,
		6,
		9,
		12,
		15,
		20,
		22
	}
	p_u_3.DisabledHeroKeys = table.clone(v_u_1.Disabled)
	function p_u_3.IsHeroEnabled(p13) -- name: IsHeroEnabled
		-- upvalues: (copy) p_u_3
		local v14
		if type(p13) == "string" and p_u_3.Heroes[p13] ~= nil then
			v14 = not p_u_3.Heroes[p13].disabled
		else
			v14 = false
		end
		return v14
	end
end
return v_u_1
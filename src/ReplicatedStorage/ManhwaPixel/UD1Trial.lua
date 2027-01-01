-- Path : ReplicatedStorage.ManhwaPixel.UD1Trial
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.BattleEngine)
local v_u_3 = require(script.Parent.UD1RiftData)
local v_u_4 = require(script.Parent.UD1TrialPet)
local v_u_5 = require(script.Parent.BossMechanics)
local v6 = {}
local function v_u_15(p7, p_u_8) -- name: rank
	local v9 = {}
	for _, v10 in ipairs(p7:Living(1)) do
		if v10.summoned then
			continue
		end
		table.insert(v9, v10)
	end
	table.sort(v9, function(p11, p12)
		-- upvalues: (copy) p_u_8
		local v13
		if p_u_8 == "tail" then
			v13 = -p11.slot
		elseif p_u_8 == "weak" then
			v13 = p11.hp / p11.maxHp
		elseif p_u_8 == "atk" then
			v13 = -p11.atk
		elseif p_u_8 == "fast" then
			v13 = p11.interval
		elseif p_u_8 == "full" then
			v13 = -p11.energy
		elseif p_u_8 == "low" then
			v13 = p11.energy
		else
			v13 = p11.slot
		end
		local v14
		if p_u_8 == "tail" then
			v14 = -p12.slot
		elseif p_u_8 == "weak" then
			v14 = p12.hp / p12.maxHp
		elseif p_u_8 == "atk" then
			v14 = -p12.atk
		elseif p_u_8 == "fast" then
			v14 = p12.interval
		elseif p_u_8 == "full" then
			v14 = -p12.energy
		elseif p_u_8 == "low" then
			v14 = p12.energy
		else
			v14 = p12.slot
		end
		if v13 == v14 then
			return p11.slot < p12.slot
		else
			return v13 < v14
		end
	end)
	return v9
end
local function v_u_20(p16, p17) -- name: buff
	-- upvalues: (copy) v_u_15
	for _, v18 in ipairs((v_u_15(p16))) do
		if p17 == 1 then
			p16:Status(v18, "shield", p16.chief, 4, 0.07, false, "bastion")
		else
			if p17 ~= 3 then
				continue
			end
			local v19 = v18.energy + 6
			v18.energy = math.min(100, v19)
		end
	end
	p16.bless[p17] = p16.time + 12
end
local function v_u_44(p21, p22, p23, p24, p25, p26) -- name: goal
	-- upvalues: (copy) v_u_3, (copy) v_u_15, (copy) v_u_5
	local v27 = 0.05
	local v28 = 1
	local v29 = 7
	local v30 = 10 + p22
	local v31 = ({
		"Spore Storm",
		"Furnace Sting",
		"Glacier Cut",
		"Soul Eclipse"
	})[p22]
	local v32 = p21.abyss
	if v32 then
		if p23.hp <= p23.maxHp * 0.5 then
			v32 = not p24
		else
			v32 = false
		end
	end
	if p21.eclipse then
		v28 = p22 == 2 and 3 or 1
		v27 = (p25 and { 0.05, 0.015, 0.04 } or { 0.06, 0.02, 0.05 })[p22]
		v30 = 15 + p22
		v31 = v_u_3.seals[p22]
		v29 = p25 and 6 or 12
	elseif p22 == 1 then
		v28 = v32 and 3 or 2
		v27 = v32 and 0.015 or 0.02
	elseif p22 == 2 then
		v29 = 6
		v27 = v32 and 0.06 or 0.05
	elseif p22 == 3 then
		v29 = v32 and 6 or 5
		v28 = v32 and 1 or 0
		v27 = 0.03
	end
	local v33 = p23.maxHp * v27
	local v34 = math.round(v33)
	local v35 = math.max(1, v34)
	local v36 = {
		["owner"] = nil,
		["k"] = nil,
		["name"] = nil,
		["practice"] = nil,
		["final"] = nil,
		["extra"] = nil,
		["untilAt"] = nil,
		["slot"] = nil,
		["pool"] = nil,
		["maxHp"] = nil,
		["hp"] = 0,
		["marks"] = nil,
		["hit"] = nil,
		["serial"] = nil,
		["amount"] = 0,
		["owner"] = p23,
		["k"] = p22,
		["name"] = v31,
		["practice"] = p24,
		["final"] = p25,
		["extra"] = v32,
		["untilAt"] = p21.time + v29,
		["slot"] = v30,
		["pool"] = {},
		["maxHp"] = v35 * v28,
		["marks"] = {},
		["hit"] = {},
		["serial"] = p21.seq
	}
	for v37 = 1, v28 do
		local v38 = v36.pool
		local v39 = v35 * 0.5
		local v40 = (p26 or 0) / v28
		local v41 = v35 - math.min(v39, v40)
		v38[v37] = math.ceil(v41)
		v36.hp = v36.hp + v36.pool[v37]
	end
	if not p21.eclipse and p22 == 3 then
		local v42 = v_u_15(p21, "full")
		for v43 = 1, v32 and 2 or 1 do
			if not v42[v43] then
				continue
			end
			v36.marks[v42[v43]] = true
		end
	end
	if not p21.eclipse and p22 == 1 then
		p23.immune = p23.immune or {}
		p23.immune.poison = true
	end
	if p21.bossNuke then
		v_u_5.CancelNuke(p21, "PHASE BREAK")
	end
	p21.goal = v36
	if p21.eclipse and not p25 then
		p21.far = nil
	end
end
local function v_u_87(p45, p46) -- name: resolve
	-- upvalues: (copy) v_u_15, (copy) v_u_20
	local v47 = p45.goal
	if v47 then
		p45.goal = nil
		p45.goalEnd = p45.time
		local v48 = v47.k
		local v49 = v47.owner
		local v50 = v_u_15(p45)
		local v51 = 0
		for _, v52 in ipairs(v47.pool) do
			if v52 <= 0 then
				continue
			end
			v51 = v51 + 1
		end
		if not p45.eclipse and v48 == 1 then
			v49.immune.poison = nil
		end
		local v53
		if v49 then
			v53 = v49.hp > 0
		else
			v53 = v49
		end
		if v53 then
			local v54 = p45.fxQueue
			if v54 then
				v54[#v54 + 1] = {
					"seal",
					v49,
					v47,
					p46,
					p45.time
				}
			end
			if p45.eclipse then
				if v47.final then
					if not p46 then
						for _, v55 in ipairs(v50) do
							local v56 = v48 == 1 and 0.24 or (v48 == 2 and (v51 * 0.08 or 0.18) or 0.18)
							local v57
							if v55 then
								v57 = v55.hp > 0
							else
								v57 = v55
							end
							if v57 then
								local v58 = v55.maxHp * v56
								p45:Damage(v49, v55, 0, true, math.round(v58), "rift")
							end
							if v48 ~= 3 then
								continue
							end
							local v59 = v55.energy - 10
							v55.energy = math.max(0, v59)
						end
					end
				else
					if p46 then
						v_u_20(p45, v48)
					else
						for _, v60 in ipairs(v50) do
							local v61
							if v60 then
								v61 = v60.hp > 0
							else
								v61 = v60
							end
							if not v61 then
								continue
							end
							local v62 = v60.maxHp * 0.15
							p45:Damage(v49, v60, 0, true, math.round(v62), "rift")
						end
					end
					p45.phase = p45.phase + 1
					p45.phaseAt = p45.time
					p45.nextShot = p45.phase == 3 and (1 / 0) or p45.time + 7
					p45.sealsPassed = p45.sealsPassed + (p46 and 1 or 0)
					p45.nextGoal = p45.phase == 3 and (p45.time + 5 or (1 / 0)) or (1 / 0)
					v49.nextAt = p45.time + 1
					if p45.phase == 3 then
						v49.sprite = 10
						return
					end
				end
				return
			elseif p46 then
				if not v47.practice and v48 == 1 then
					v49.busy = p45.time + 2
					v49.weakUntil = p45.time + 2
				end
			else
				if p45.wave >= 11 then
					p45.plus = p45.plus + (v47.practice and 1 or 2)
				end
				local v63 = v47.practice and 0.5 or 1
				if v48 == 1 then
					for _, v64 in ipairs(v50) do
						p45:Status(v64, "poison", v49, 3 * v63, 0.02 * v63 * v51)
					end
					if v47.extra and v51 >= 2 then
						p45.anti = p45.time + 4
						return
					end
				elseif v48 == 2 then
					if v50[1] then
						local v65 = v50[1]
						local v66 = p45.fxQueue
						if v66 then
							v66[#v66 + 1] = {
								"sting",
								v49,
								v65,
								nil,
								p45.time
							}
						end
						local v67 = v50[1]
						local v68 = 0.26 * v63
						local v69
						if v67 then
							v69 = v67.hp > 0
						else
							v69 = v67
						end
						if v69 then
							local v70 = v67.maxHp * v68
							p45:Damage(v49, v67, 0, true, math.round(v70), "rift")
						end
						local v71 = v50[1]
						local v72 = 3 * v63
						local v73 = 0.02 * v63 * v50[1].maxHp
						local v74 = v49.atk
						p45:Status(v71, "burn", v49, v72, v73 / math.max(v74, 1))
						if v47.extra and #v50 > 1 then
							local v75 = v50[#v50]
							local v76 = p45.fxQueue
							if v76 then
								v76[#v76 + 1] = {
									"sting",
									v49,
									v75,
									nil,
									p45.time
								}
							end
							local v77 = v50[#v50]
							local v78
							if v77 then
								v78 = v77.hp > 0
							else
								v78 = v77
							end
							if v78 then
								local v79 = v77.maxHp * 0.16
								p45:Damage(v49, v77, 0, true, math.round(v79), "rift")
								return
							end
						end
					end
				else
					if v48 == 3 then
						for v80 in pairs(v47.marks) do
							local v81
							if v80 then
								v81 = v80.hp > 0
							else
								v81 = v80
							end
							if not v81 or v80.status.freeze then
								continue
							end
							p45:Status(v80, "freeze", v49, 2 * v63, 1)
						end
						return
					end
					for _, v82 in ipairs(v50) do
						local v83 = 0.18 * v63
						local v84
						if v82 then
							v84 = v82.hp > 0
						else
							v84 = v82
						end
						if v84 then
							local v85 = v82.maxHp * v83
							p45:Damage(v49, v82, 0, true, math.round(v85), "rift")
						end
						local v86 = v82.energy - 8 * v63
						v82.energy = math.max(0, v86)
					end
				end
			end
		else
			return
		end
	else
		return
	end
end
local function v_u_96(p88, p89, p90) -- name: strikeGoal
	-- upvalues: (copy) v_u_87
	local v91 = p88.goal
	if v91 then
		for v92, v93 in ipairs(v91.pool) do
			if v93 <= 0 then
				continue
			end
			local v94 = math.min(v93, p89)
			local v95 = v91.pool
			v95[v92] = v95[v92] - v94
			v91.hp = v91.hp - v94
			if p90 then
				continue
			end
		end
		if v91.hp <= 0 then
			v_u_87(p88, true)
		end
	end
end
local function v_u_101(p97, p98) -- name: ultimate
	-- upvalues: (copy) v_u_87, (copy) v_u_15
	local v99 = p97.goal
	if v99 then
		if p97.eclipse and (v99.final and v99.k == 3) then
			if not v99.hit[p98] then
				v99.hit[p98] = true
				v99.amount = v99.amount + 1
			end
			if v99.amount >= 2 then
				v_u_87(p97, true)
			end
		elseif not p97.eclipse and v99.k == 3 then
			v99.marks[p98] = nil
			if not next(v99.marks) then
				v_u_87(p97, true)
			end
		end
	end
	if not p97.eclipse and (p97.chief and (p97.zone >= 3 and not (p97.seal or p97.first[p98]))) then
		p97.first[p98] = true
		if p97.time - p97.waveAt >= 3.99999 and p97.time - p97.waveAt <= 7.00001 then
			p97.seal = "ok"
			p97.chief.stampUntil = p97.time + 6
			if p97.wave == 15 then
				p97.aid = true
			end
			for _, v100 in ipairs((v_u_15(p97))) do
				p97:Heal(v100, 0.18 * v100.maxHp, v100)
			end
		end
	end
end
local function v_u_132(p102) -- name: populate
	-- upvalues: (copy) v_u_15, (copy) v_u_3, (copy) v_u_44
	local v103 = p102.wave
	local v104
	if p102.eclipse then
		v104 = 5
	else
		local v105 = v103 / 5
		v104 = math.ceil(v105)
	end
	p102.zone = v104
	p102.goal = nil
	p102.chief = nil
	p102.first = {}
	p102.plus = 0
	p102.eliteHit = false
	p102.seal = nil
	p102.saved = false
	p102.tankHits = 0
	p102.healed = false
	p102.far = nil
	if p102.aid then
		for _, v106 in ipairs((v_u_15(p102))) do
			p102:Status(v106, "shield", v106, 12, p102.abyss and 0.3 or 0.12, false, "aid")
		end
	end
	if p102.eclipse then
		local v107 = p102:Living(2)[1]
		for _, v108 in ipairs(p102:Living(2)) do
			if v107 == v108 then
				continue
			end
			table.remove(p102.units, table.find(p102.units, v108))
		end
		v107.name = "Veyra"
		v107.modeUltimate = 39
		v107.sprite = 5
		v107.sheet = "big"
		v107.boss = true
		v107.element = "light"
		v107.hp = p102.eclipseHP
		v107.maxHp = v107.hp
		v107.atk = p102.eclipseATK
		v107.storyEffect = nil
		v107.immune = {
			["stun"] = true,
			["freeze"] = true,
			["timestop"] = true,
			["taunt"] = true
		}
		v107.interval = 2.6
		p102.chief = v107
		p102.nextShot = p102.time + 9
		p102.nextGoal = (1 / 0)
		p102.phase = 1
		p102.phaseAt = p102.time
		p102.waveBoss = true
	else
		local v109 = v_u_3.floors[v103]
		local v110 = v_u_3.scaling[p102.level + (p102.challenge and 2 or 0)][v104]
		local v111 = false
		if v109 and p102.abyss then
			for _, v112 in ipairs(v109) do
				if v112 <= 40 then
					continue
				end
				v111 = true
			end
		end
		local v113 = nil
		for v114, v115 in ipairs(p102:Living(2)) do
			v115.storyEffect = nil
			local v116
			if v109 then
				v116 = v109[v114]
			else
				v116 = v109
			end
			local v117 = 3
			if v116 then
				local v118 = (v116 - 1) % 20 + 1
				local v119 = v_u_3.foes[v118]
				local v120 = (v116 - 1) / 20
				local v121 = math.floor(v120)
				local v122 = v121 == 2 and not p102.abyss and 0 or v121
				v115.foe = v118
				v115.sprite = v118
				v115.sheet = p102.abyss and "abyss" or "night"
				v115.name = v119[1]
				v115.special = v119[2]
				v115.element = v119[3]
				v115.eliteIndex = v122
				v115.elite = v122 > 0
				v115.boss = false
				v117 = v115.elite and 2 or 1
				if v115.elite then
					if v122 == 1 then
						v113 = v115
					end
					v115.warnAt = p102.time + (v122 == 2 and 4.5 or 0)
				end
			else
				v115.sprite = v104 + (p102.abyss and 5 or 0)
				v115.sheet = "big"
				v115.name = v_u_3.boss[v104]
				v115.boss = true
				p102.chief = v115
				p102.goalEnd = nil
				p102.nextGoal = p102.time + (p102.abyss and 1 or 2)
				p102.nextShot = p102.time + (p102.abyss and 9 or 10)
			end
			local v123 = v115.maxHp * (p102.abyss and 1.75 or 1.35)
			local v124 = math.round(v123)
			if v117 == 2 then
				local v125 = v124 * (p102.abyss and not v111 and 2 or 1.5)
				v124 = math.round(v125)
			end
			local v126 = v124 * v110[v117]
			v115.maxHp = math.round(v126)
			if p102.partyScale then
				local v127 = v115.maxHp * p102.partyScale.hp / 100
				v115.maxHp = math.round(v127)
			end
			v115.hp = v115.maxHp
			if v115.foe == 6 or v115.foe == 11 and v115.elite then
				p102:Status(v115, "shield", v115, v115.elite and 6 or 5, v115.elite and (v115.foe == 6 and 0.12 or 0.1) or 0.06, false, "carapace")
			end
			local v128 = v115.atk * (p102.abyss and 1.24 or 1.12)
			local v129 = math.round(v128) * v110[4]
			local v130 = math.round(v129) * (1 + p102.cracks * (p102.abyss and 0.3 or 0.25))
			v115.atk = math.round(v130)
			if not p102.partyScale then
				continue
			end
			local v131 = v115.atk * p102.partyScale.atk / 100
			v115.atk = math.round(v131)
		end
		if v103 % 5 == 4 and v113 then
			v_u_44(p102, v104, v113, true)
			v113.warnAt = p102.goal.untilAt + 4
		end
	end
end
local v_u_133 = {
	"poison",
	"bleed",
	"slow",
	"weaken",
	"blind",
	"armorbreak",
	"stun",
	"burn",
	"burn",
	"burn",
	"freeze",
	"weaken",
	"armorbreak",
	"freeze",
	"slow",
	"seal",
	"bleed",
	"bleed",
	"blind",
	"armorbreak"
}
local v_u_134 = {
	{
		100,
		105,
		90,
		85,
		90,
		105,
		110,
		95,
		95,
		110,
		95,
		85,
		105,
		100,
		100,
		90,
		95,
		50,
		90,
		105
	},
	{
		95,
		125,
		75,
		95,
		80,
		135,
		120,
		125,
		120,
		85,
		120,
		105,
		130,
		115,
		85,
		105,
		125,
		60,
		75,
		95
	}
}
local function v_u_140(p135, p136) -- name: targets
	-- upvalues: (copy) v_u_15
	local v137 = p136.foe
	local v138 = p136.elite
	local _ = p135.abyss
	local v139 = ({
		[3] = "tail",
		[4] = "atk",
		[5] = "fast",
		[9] = "tail",
		[12] = "atk",
		[15] = "tail",
		[16] = "full",
		[17] = "weak",
		[18] = "tail",
		[19] = "atk"
	})[v137]
	return v_u_15(p135, v138 and (v137 == 2 or v137 == 18) and "weak" or (v138 and (v137 == 12 or v137 == 14) and "full" or v139))
end
function v6.aim(p141, p142) -- name: aim
	-- upvalues: (copy) v_u_140, (copy) v_u_15
	if p142.foe then
		return v_u_140(p141, p142)[1]
	elseif p141.far then
		return p141.far.v
	else
		return v_u_15(p141)[1]
	end
end
local function v_u_162(p143, p144) -- name: cast
	-- upvalues: (copy) v_u_140, (copy) v_u_134, (copy) v_u_133
	local v145 = p144.foe
	local v146 = p144.elite
	local v147 = p143.abyss
	local v148 = v_u_140(p143, p144)
	if #v148 ~= 0 then
		if v146 and not p144.fired then
			p143.eliteHit = true
		end
		p144.fired = true
		p144.pose = "special"
		p144.poseAt = p143.time
		local v149 = p143.fxQueue
		if v149 then
			v149[#v149 + 1] = {
				"cast",
				p144,
				nil,
				nil,
				p143.time
			}
		end
		local v150 = v_u_134[v146 and 2 or 1][v145] / 100
		local v151 = v146 and (({
			[1] = 2,
			[3] = 2,
			[5] = 2,
			[10] = 2,
			[15] = 2,
			[19] = 2,
			[20] = 2
		})[v145] or 1) or 1
		local v152 = v_u_133[v145]
		local v153
		if v152 == "stun" or v152 == "freeze" then
			v153 = v146 and 0.75 or 0.5
		elseif v152 == "seal" then
			v153 = v146 and 1.5 or 1
		else
			v153 = v146 and 3 or 2
		end
		local v154 = ({
			["poison"] = 0.015,
			["bleed"] = 0.1,
			["burn"] = 0.1,
			["blind"] = nil,
			["slow"] = nil,
			["armorbreak"] = nil,
			["weaken"] = nil,
			["blind"] = v146 and 0.2 or 0.15,
			["slow"] = v146 and 0.2 or 0.15,
			["armorbreak"] = v146 and 0.15 or 0.1,
			["weaken"] = v146 and 0.15 or 0.1
		})[v152] or 1
		local v155 = #v148
		for v156 = 1, math.min(v155, v151) do
			local v157 = v148[v145 == 10 and v156 == 2 and (#v148 or v156) or v156]
			local v158, v159
			if v146 and (v145 == 6 and (p144.shield <= 0 and not p144.spent)) then
				v158 = 0.85
				v159 = true
			else
				v158 = v150
				v159 = false
			end
			local v160 = v146 and (v145 == 11 and (p144.shield <= 0 and not p144.spent)) and true or v159
			local v161 = v146 and (v145 == 16 and (v157.lastPower and v157.lastPower >= p144.castSince)) and true or v160
			if v147 and v146 then
				if v145 == 3 and v157.status.slow then
					v158 = 0.95
				elseif v145 == 8 and v157.status.burn then
					v158 = 1.5
				elseif v145 == 19 and p144.shield <= 0 then
					v154 = 0.1
				end
			end
			p143:Damage(p144, v157, v158, true)
			if v145 == 18 then
				p143:Damage(p144, v157, v158, true)
			end
			if v161 then
				continue
			end
			p143:Status(v157, v152, p144, v153, v154)
		end
		p144.spent = true
		if v146 and (v145 == 7 and (v147 and (v148[2] and p144.status.might))) then
			p143:Damage(p144, v148[2], 0.45, true)
		end
		if v146 and (v145 == 15 and v147 or v145 == 16 and not p144.sheltered) then
			p143:Status(p144, "shield", p144, 3, 0.06)
			p144.sheltered = true
		end
		if v146 and (v145 == 8 and not p144.sheltered) then
			p143:Status(p144, "guard", p144, 3, 0.1)
			p144.sheltered = true
		end
	end
end
local function v_u_173(p163, p164) -- name: ai
	-- upvalues: (copy) v_u_162
	local v165 = p164.foe
	local v166 = p164.elite
	if v165 == 4 and not p164.help then
		for _, v167 in ipairs(p163:Living(2)) do
			if v167 == p164 or v167.hp > v167.maxHp * 0.5 then
				continue
			end
			p164.help = true
			p163:Status(v167, "shield", p164, v166 and 4 or 3, v166 and 0.07 or 0.04)
		end
	end
	if v165 == 1 and (p164.hp <= p164.maxHp * 0.5 and not p164.bloom) then
		p164.bloom = p163.time + 2
	end
	if v165 == 1 and (p164.bloom and p163.time >= p164.bloom) then
		p164.bloom = (1 / 0)
		local v168
		if v166 then
			v168 = p164
			for _, v169 in ipairs(p163:Living(2)) do
				if v169 == p164 or v168 ~= p164 and v169.hp / v169.maxHp >= v168.hp / v168.maxHp then
					continue
				end
				v168 = v169
			end
		else
			v168 = p164
		end
		p163:Heal(v168, v168.maxHp * (p163.abyss and v166 and 0.05 or 0.03), p164)
	end
	if v166 and (v165 == 13 or (v165 == 14 or v165 == 17)) and (not p164.broken and (p164.hp <= p164.maxHp * 0.5 or v165 == 14 and p164.status.burn)) then
		p164.broken = true
		if v165 == 17 then
			p163:Status(p164, "shield", p164, 4, 0.08)
		elseif v165 == 13 then
			p164.weakUntil = p163.time + 3
		end
	end
	if v166 and (v165 == 12 and p164.status.slow) then
		p164.broken = true
	end
	if v166 and (p164.warnAt and p163.time >= p164.warnAt) then
		local v170 = (v165 == 7 or (v165 == 11 or v165 == 14)) and true or v165 == 16
		p164.castSince = p163.time
		p164.castAt = p163.time + (v170 and 4 or (p163.abyss and 2.5 or 3))
		p164.warnAt = p164.warnAt + 12
		if v165 == 7 then
			p163:Status(p164, "might", p164, 5, 0.15)
		end
		if v165 == 19 and not p164.spent then
			p163:Status(p164, "shield", p164, 6, 0.08)
		end
	end
	if p164.castAt then
		local v171 = p164.status.stun or (p164.status.freeze or p164.status.timestop)
		if v171 or p163.time >= p164.castAt then
			p164.castAt = nil
			p164.nextAt = p163.time + 1.5
			if not v171 then
				v_u_162(p163, p164)
				return
			end
			local v172 = p163.fxQueue
			if v172 then
				v172[#v172 + 1] = {
					"cancel",
					p164,
					nil,
					nil,
					p163.time
				}
			end
		end
	end
end
local function v_u_187(p174, p175, p176) -- name: bossNormal
	-- upvalues: (copy) v_u_15
	local v177 = v_u_15(p174)
	if v177[1] then
		local v178 = p174:Target(p175) or v177[1]
		local v179 = p176 % 2 == 1
		if p174.eclipse then
			if p174.goal and not p174.goal.final then
				return
			else
				local v180 = (p176 - 1) % (p174.phase == 3 and 3 or 2)
				if v180 == 1 then
					for _, v181 in ipairs(v177) do
						p174:Damage(p175, v181, 0.3, false)
					end
				else
					if v180 == 2 then
						local v182 = false
						for _, v183 in ipairs(v177) do
							if v183.slot ~= 2 and v183.slot ~= 3 then
								continue
							end
							local v184 = not v182 and p174.fxQueue
							if v184 then
								v184[#v184 + 1] = {
									"cast",
									p175,
									nil,
									nil,
									p174.time
								}
							end
							p174:Damage(p175, v183, 0.6, false)
							v182 = true
						end
						if v182 then
							return
						end
					end
					p174:Damage(p175, v178, 0.95, false)
				end
			end
		elseif p174.zone == 1 then
			if v179 then
				p174:Damage(p175, v178, 0.95, false)
			else
				local v185 = #v177
				for v186 = 1, math.min(v185, 2) do
					p174:Damage(p175, v177[v186], 0.55, false)
				end
			end
		elseif p174.zone == 2 then
			p174:Damage(p175, v178, v179 and 1.05 or (p175.dull and 0.55 or 0.85), false)
			if v179 then
				v179 = v178.shield > 0
			end
			p175.dull = v179
			p175.status.might = nil
			return
		elseif p174.zone == 3 then
			p174:Damage(p175, v179 and v178 and v178 or v_u_15(p174, "full")[1], v179 and 0.9 or 0.7, false)
		else
			p174:Damage(p175, v179 and v178 and v178 or v177[#v177], v179 and 1 or 0.75, false)
		end
	else
		return
	end
end
local function v_u_196(p188, p189) -- name: normal
	-- upvalues: (copy) v_u_2, (copy) v_u_187, (copy) v_u_15
	if p189.side == 1 then
		return v_u_2.Normal(p188, p189)
	elseif p189.castAt or p188.eclipse and (p188.goal and not p188.goal.final) then
		return
	else
		p189.moveNo = (p189.moveNo or 0) + 1
		if p189.boss then
			return v_u_187(p188, p189, p189.moveNo)
		else
			local v190 = p189.foe
			if p189.elite or p189.moveNo % 3 ~= 0 then
				local v191 = p188:Target(p189)
				local v192
				if v191 then
					v192 = v191.hp > 0
				else
					v192 = v191
				end
				if v192 then
					local v193 = 1
					local v194 = v191.status
					if v190 == 2 and (v194.bleed or p189.elite and v194.poison) then
						v193 = p189.elite and 1.15 or 1.1
					elseif v190 == 3 and (p189.elite and v194.slow) then
						p189.interval = 1.89
					else
						v193 = (v190 == 8 and v194.burn or (v190 == 12 and v194.weaken or (v190 == 15 and v194.slow or v190 == 19 and v194.blind))) and 1.1 or (v190 == 10 and p189.moveNo == 1 and 1.15 or (v190 == 18 and v194.bleed and (p189.elite and 1.15 or 1.12) or v193))
					end
					if (v190 == 7 or v190 == 9) and (#p188:Living(2) < 3 and not p189.grief) then
						p189.grief = true
						if v190 == 7 then
							p188:Status(p189, "might", p189, 4, 0.1)
						elseif p189.elite then
							for _, v195 in ipairs((v_u_15(p188))) do
								if v195 == v191 then
									continue
								end
								p188:Damage(p189, v195, 0.45, false)
							end
						else
							v193 = v193 + 0.2
						end
					end
					if p188:Damage(p189, v191, v193, false) then
						if v190 == 3 and not p189.slowed then
							p188:Status(v191, "slow", p189, 2, 0.1)
							p189.slowed = true
						end
						if v190 == 16 and (not p189.stolen and v191.energy >= 100) then
							v191.energy = v191.energy - 4
							p189.stolen = true
						end
					end
				end
			else
				p189.castSince = p188.time
				p189.castAt = p188.time + ((v190 == 7 or (v190 == 11 or (v190 == 14 or v190 == 16))) and 4 or 1)
				return
			end
		end
	end
end
local function v_u_232(p197, p198) -- name: bossStep
	-- upvalues: (copy) v_u_20, (copy) v_u_44, (copy) v_u_15
	local v199 = p197.goal
	if p197.eclipse then
		for v200, v201 in pairs(p197.bless) do
			if v200 == 2 or v201 > p197.time then
				continue
			end
			v_u_20(p197, v200)
		end
		local v202
		if p197.bossNuke or p197.time < (p198.ultimateRest or 0) then
			local v203 = p197.time
			local v204 = p197.nextShot
			local v205 = p197.nextGoal
			local v206 = v203 - math.min(v204, v205)
			if v206 > 0 then
				p197.nextShot = p197.nextShot + v206
				p197.nextGoal = p197.nextGoal + v206
				v202 = true
			else
				v202 = true
			end
		else
			v202 = false
		end
		if v202 or v199 and not v199.final then
			return
		end
		if p197.phase == 3 and (p197.time >= p197.nextGoal and not v199) then
			v_u_44(p197, p197.order[3], p198, false, true)
			p197.nextGoal = p197.nextGoal + 15
		end
	else
		if p197.zone >= 3 and (not p197.seal and p197.time - p197.waveAt > 7.00001) then
			p197.seal = "miss"
			p197.plus = p197.plus + 2
			for _, v207 in ipairs((v_u_15(p197))) do
				local v208 = p197.abyss and 0.2 or 0.15
				local v209
				if v207 then
					v209 = v207.hp > 0
				else
					v209 = v207
				end
				if v209 then
					local v210 = v207.maxHp * v208
					p197:Damage(p198, v207, 0, true, math.round(v210), "rift")
				end
				local v211 = v207.energy - 10
				v207.energy = math.max(0, v211)
			end
		end
		local v212
		if p197.bossNuke or p197.time < (p198.ultimateRest or 0) then
			local v213 = p197.time
			local v214 = p197.nextShot
			local v215 = p197.nextGoal
			local v216 = v213 - math.min(v214, v215)
			if v216 > 0 then
				p197.nextShot = p197.nextShot + v216
				p197.nextGoal = p197.nextGoal + v216
				v212 = true
			else
				v212 = true
			end
		else
			v212 = false
		end
		if v212 then
			return
		end
		if p197.abyss and (p197.zone == 4 and (not p197.shadow and (p198.hp <= p198.maxHp * 0.5 and not v199))) then
			local v217 = p197.nextGoal
			local v218 = p197.waveAt + 5
			local v219 = (p197.goalEnd or p197.waveAt) + 4
			local v220 = math.max(v218, v219)
			p197.nextGoal = math.min(v217, v220)
		end
		if p197.time >= p197.nextGoal and not v199 then
			local v221 = p197.zone
			if p197.abyss and (v221 == 4 and (not p197.shadow and (p198.hp <= p198.maxHp * 0.5 and p197.time - p197.waveAt >= 5))) then
				p197.shadow = true
				local v222 = -1
				if v222 < (p197.history[1] or 0) then
					v222 = p197.history[1] or 0
					v221 = 1
				end
				if v222 < (p197.history[2] or 0) then
					v222 = p197.history[2] or 0
					v221 = 2
				end
				if v222 < (p197.history[3] or 0) then
					local _ = p197.history[3] or 0
					v221 = 3
				end
				p197.far = nil
				p197.nextShot = p197.time + 8
			end
			v_u_44(p197, v221, p198, false)
			p197.nextGoal = p197.time + 15
		end
	end
	if p197.time >= p197.nextShot and not p197.far then
		local v223 = v_u_15(p197, p197.eclipse and "tail" or (p197.zone == 4 and "low" or "weak"))[1]
		if not v223 then
			return
		end
		p197.far = {
			["at"] = p197.time + (p197.eclipse and 3 or 4),
			["v"] = v223,
			["en"] = v223.energy
		}
		p197.nextShot = p197.nextShot + (p197.eclipse and (p197.phase == 1 and 12 or 10) or 15)
	end
	if p197.far and p197.time >= p197.far.at then
		local v224 = p197.far
		p197.far = nil
		p198.ultimateRest = p197.time + 0.6
		local v225 = v224.v
		local v226 = v_u_15(p197)
		local v227 = not p197.eclipse
		if v227 then
			v227 = p197.zone == 2
		end
		local v228 = p197.fxQueue
		if v228 then
			v228[#v228 + 1] = {
				"cast",
				p198,
				nil,
				v227,
				p197.time
			}
		end
		if p197.eclipse then
			if p197.phase == 1 then
				p197:Damage(p198, v225, 1.5, true)
				return
			end
			if p197.phase == 2 then
				for v229, v230 in ipairs(v226) do
					if v229 ~= 1 and v229 ~= #v226 then
						continue
					end
					p197:Damage(p198, v230, 1.05, true)
				end
				return
			end
		else
			if p197.zone == 1 then
				p197:Damage(p198, v225, v225.hp >= v225.maxHp * 0.7 and 0.6 or 1.2, true)
				return
			end
			if p197.zone == 2 then
				p197:Status(p198, "might", p198, 5, 0.2)
				return
			end
			if p197.zone == 3 then
				for _, v231 in ipairs(v226) do
					if v231.slot ~= 2 and v231.slot ~= 3 then
						continue
					end
					p197:Damage(p198, v231, 0.7, true)
				end
				return
			end
			p197:Damage(p198, v225, (v225.energy >= 100 or v225.energy - v224.en >= 10) and 0.6 or 1.15, true)
		end
	end
end
local function v_u_240(p233, p234, p235, p236) -- name: defense
	-- upvalues: (copy) v_u_15
	if p234.weakUntil and p233.time < p234.weakUntil then
		p235 = p235 * 1.1
	end
	if p234.stampUntil and p233.time < p234.stampUntil then
		p235 = p235 * 1.3
	end
	local v237 = p234.foe
	if not v237 then
		return p235
	end
	if not p234.elite and (v237 == 11 and not p234.covered) then
		p234.covered = true
		return p235 * 0.8
	end
	if v237 == 15 and p234.elite then
		for _, v238 in ipairs((v_u_15(p233))) do
			if not v238.status.slow then
				continue
			end
			p235 = p235 * 0.9
		end
	end
	if not p236 then
		return p235
	end
	p234.contacts = (p234.contacts or 0) + 1
	if v237 == 5 and p234.contacts <= (p234.elite and 2 or 1) or v237 == 17 and (not p234.elite and p234.contacts == 1) then
		p235 = p235 * 0.8
	elseif v237 == 12 and (p234.elite and not p234.broken) then
		p235 = p235 * 0.85
	elseif (v237 == 13 or v237 == 14) and (p234.hp > p234.maxHp * 0.5 and not p234.broken) then
		p235 = p235 * (p234.elite and 0.85 or (v237 == 14 and 0.88 or 0.9))
	elseif v237 == 20 and (not p234.elite and #p233:Living(2) == 3) then
		p235 = p235 * 0.9
	end
	for _, v239 in ipairs(p233:Living(2)) do
		if v239.foe ~= 20 or (not v239.elite or v239 == p234) then
			continue
		end
		return p235 * 0.88
	end
	return p235
end
local function v_u_268(p241, p242, p243, p244, p245, p246, p247, p248, p249, p250, p251) -- name: impact
	-- upvalues: (copy) v_u_240, (copy) v_u_96, (copy) v_u_2, (copy) v_u_44, (copy) v_u_4
	local v252 = nil
	local v253 = nil
	local v254 = not p246
	if v254 then
		if p242.side == 1 then
			v254 = p243.side == 2
		else
			v254 = false
		end
	end
	if v254 then
		local v255 = v_u_240(p241, p243, p248, not p245)
		p248 = math.floor(v255)
		if p241.eclipse and p241.bless[2] then
			local v256 = p248 * 1.08
			p248 = math.floor(v256)
		end
	elseif p243.role == "tank" and (not p246 and (p242.side == 2 and p248 + p250 > 0)) then
		p241.tankHits = p241.tankHits + 1
	end
	if p242.side == 1 and p243.side == 2 then
		local v257
		if p243 then
			v257 = p243.hp > 0
		else
			v257 = p243
		end
		if v257 then
			local v258 = p241.goal
			if v258 and v258.hp > 0 then
				if p241.eclipse and (v258.final and v258.k == 3) then
					if v254 then
						v_u_96(p241, p248, false)
					end
				elseif v254 or p241.eclipse and not v258.final then
					local v259 = v_u_96
					if p251 then
						p251 = p251.aoe
					end
					v259(p241, p248, p251)
					return 0
				end
			end
			if p241.eclipse and (p241.phase <= 2 and not p241.goal) then
				local v260 = p243.maxHp * (p241.phase == 1 and 0.7 or 0.4)
				v252 = math.round(v260)
				if p243.hp - p248 <= v252 then
					local v261 = p248 - (p243.hp - v252)
					v253 = math.max(0, v261)
					local v262 = p243.hp - v252
					p248 = math.max(0, v262)
				end
			end
		end
	end
	local v263 = v_u_2._CommitDamage(p241, p242, p243, p244, p245, p246, p247, p248, p249, p250, p251) or 0
	if p241.fxQueue and (not p246 and p248 + p250 > 0) then
		if p242.side == 2 and p243.side == 1 then
			local v264 = p241.eclipse and (p241.phase == 3 and p242.moveNo)
			if v264 then
				if p242.moveNo % 3 == 0 then
					v264 = p243.slot == 2 and true or p243.slot == 3
				else
					v264 = false
				end
			end
			local v265 = p245 or v264
			local v266 = p241.fxQueue
			if v266 then
				v266[#v266 + 1] = {
					"hit",
					p242,
					p243,
					v265,
					p241.time
				}
			end
		else
			local v267 = v254 and p241.fxQueue
			if v267 then
				v267[#v267 + 1] = {
					"hurt",
					p243,
					p242,
					p245,
					p241.time
				}
			end
		end
	end
	if v253 and (p241.phase <= 2 and (not p241.goal and p243.hp <= v252)) then
		v_u_44(p241, p241.order[p241.phase], p243, false, false, v253)
	end
	if p241.spirit then
		v_u_4.contact(p241, p242, p243, v263, p250, p245, p246, p247)
	end
	return v263
end
local function v_u_281(p269) -- name: closeRoom
	-- upvalues: (copy) v_u_15
	if not p269.eclipse then
		local v270 = p269.wave
		local v271 = p269.time - p269.waveAt
		if p269.chief and p269.zone <= 3 then
			p269.history[p269.zone] = v271
		end
		if v270 >= 11 and (v270 % 5 >= 1 and v270 % 5 <= 3) then
			local v272 = v_u_15(p269)
			if p269.eliteHit then
				if p269.challenge then
					local v273 = v270 < 15 and 1 or 2
					local v274
					if p269.abyss then
						v274 = v273 == 1 and 6.25 or (p269.long and 8.25 or 5.75)
					else
						v274 = v273 == 1 and 4.5 or 4.6
					end
					local v275
					if v271 <= v274 + 0.00001 then
						v275 = p269.tankHits > 0 and true or p269.healed
					else
						v275 = false
					end
					local v276 = not p269.abyss
					if v276 then
						if p269.tankHits >= 5 + v273 then
							v276 = p269.healed
						else
							v276 = false
						end
					end
					if #v272 == 4 and (p269.used[v273] < (p269.abyss and 3 or 2) and (v275 or v276)) then
						local v277 = p269.used
						v277[v273] = v277[v273] + 1
					else
						p269.plus = p269.plus + 1
					end
				end
			else
				for _, v278 in ipairs(v272) do
					p269:Heal(v278, v278.maxHp * (p269.abyss and 0.09 or 0.12), v278)
				end
			end
		end
		if p269.challenge then
			local v279
			if p269.seal == "ok" then
				v279 = not p269.abyss or v271 <= 24.00001
			else
				v279 = false
			end
			local v280 = p269.cracks + p269.plus - (v279 and 1 or 0)
			p269.cracks = math.max(0, v280)
			if v270 == 13 and (p269.used[1] > 0 and p269.cracks == 0) then
				p269.long = true
			end
			if p269.cracks >= (p269.abyss and 3 or 2) then
				p269.cracked = true
				p269.transition = nil
				p269.done = true
				p269.win = false
				p269.pendingWaveReward = false
			end
		end
	end
end
local function v_u_294(p282, p283, p284) -- name: tick
	-- upvalues: (copy) v_u_2, (copy) v_u_87, (copy) v_u_4, (copy) v_u_15, (copy) v_u_232, (copy) v_u_173, (copy) v_u_281
	if p282.transition then
		v_u_2._CombatTick(p282, p283, p284)
	else
		local v285 = p282.cleared or 0
		if p282.goal then
			local v286 = p282.goal.owner
			if v286 then
				v286 = v286.hp > 0
			end
			if not v286 or p282.time >= p282.goal.untilAt then
				v_u_87(p282, false)
			end
		end
		if p282.spirit and (not p282.pet and p282.time + 1e-7 >= p282.spirit.nextAt) then
			v_u_4.cast(p282)
		end
		if p282.aid and not p282.saved then
			local v287 = v_u_15(p282, "weak")[1]
			if v287 and v287.hp <= v287.maxHp * 0.4 then
				p282.saved = true
				p282:Heal(v287, v287.maxHp * (p282.abyss and 0.35 or 0.15), v287)
			end
		end
		local v288 = p282.chief
		if v288 then
			v288 = v288.hp > 0
		end
		if v288 then
			v_u_232(p282, p282.chief)
		else
			for _, v289 in ipairs(p282:Living(2)) do
				if not v289.foe then
					continue
				end
				v_u_173(p282, v289)
			end
		end
		local v290 = p282.eclipse and p282.goal
		if v290 then
			if p282.goal.k == 3 then
				v290 = not p282.goal.final
			else
				v290 = false
			end
		end
		if v290 then
			for _, v291 in ipairs((v_u_15(p282))) do
				v291.beforeEN = v291.energy
			end
		end
		v_u_2._CombatTick(p282, p283, p284)
		if v290 then
			for _, v292 in ipairs((v_u_15(p282))) do
				if not v292.beforeEN or v292.energy <= v292.beforeEN then
					continue
				end
				v292.energy = v292.energy - 0.2 * (v292.energy - v292.beforeEN)
			end
		end
		if p282.goal then
			local v293 = p282.goal.owner
			if v293 then
				v293 = v293.hp > 0
			end
			if not v293 then
				p282.goal = nil
			end
		end
		if v285 < (p282.cleared or 0) then
			v_u_281(p282)
		end
	end
end
local function v_u_301(p295, p296, p297, p298, ...) -- name: heal
	-- upvalues: (copy) v_u_2
	if p295.anti and (p295.time < p295.anti and p296.side == 1) then
		p297 = p297 * 0.8
	end
	local v299 = p296.hp
	v_u_2.Heal(p295, p296, p297, p298, ...)
	local v300 = p296.side == 2 and v299 < p296.hp and p295.fxQueue
	if v300 then
		v300[#v300 + 1] = {
			"heal",
			p296,
			nil,
			nil,
			p295.time
		}
	end
	if p298 and (p298 ~= p296 and (p298.role == "healer" and (not p296.summoned and (p296.side == 1 and v299 < p296.hp)))) then
		p295.healed = true
	end
end
local function v_u_311(p302, p_u_303) -- name: special
	-- upvalues: (copy) v_u_2, (copy) v_u_101
	if p_u_303.side == 2 then
		p_u_303.energy = 0
		return false
	end
	if p302.reserve and (not p_u_303.manual and (p302.chief and (not p302.eclipse and (p302.zone >= 3 and (not p302.seal and (p302.time - p302.waveAt < 4 and not p302.first[p_u_303])))))) then
		return false
	end
	local v304 = p302.spirit
	local v305 = v304 and v304.prism[p_u_303]
	if v305 then
		v305 = v304.prism[p_u_303] > p302.time
	end
	local v306 = p302.ud1
	local v_u_307
	if v306 then
		v_u_307 = v306.start
	else
		v_u_307 = v306
	end
	if v305 and v306 then
		function v306.start(p308, ...)
			-- upvalues: (copy) v_u_307, (copy) p_u_303
			local v309 = v_u_307(p308, ...)
			if v309.a == p_u_303 and (v309.special and not v309.cancelled) then
				v309.sp = (v309.sp or 0) + 0.1
			end
			return v309
		end
	end
	local v310 = v_u_2.Special(p302, p_u_303)
	if v305 and v306 then
		v306.start = v_u_307
	end
	if v310 then
		if v305 then
			v304.prism[p_u_303] = nil
		end
		p_u_303.lastPower = p302.time
		v_u_101(p302, p_u_303)
	end
	return v310
end
function v6.new(p312, p313, p314, p315) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_196, (copy) v_u_311, (copy) v_u_301, (copy) v_u_268, (copy) v_u_294, (copy) v_u_4, (copy) v_u_132, (copy) v_u_15
	local v316 = v_u_1.UD1Studio
	if v316 then
		v316 = (p313.level == 1 or p313.level == 2) and true or p313.level == 3
	end
	assert(v316, "Invalid Rift tier")
	local v317 = v_u_1.DeepCopy(p312)
	if not p313.equipped then
		v317.petId = ""
	end
	local v318
	if p315 then
		local v319
		if (p313.level == 1 or p313.level == 2) and #p315.members >= 2 then
			v319 = #p315.members <= 4
		else
			v319 = false
		end
		assert(v319, "invalid dungeon party")
		v318 = v_u_2.Cooperative(p315.members, p315.squad, p315.profiles, {
			["mode"] = "dungeon",
			["diff"] = 2
		}, p314, p315.pet, p315.skins)
		v318.partySize = #p315.members
		v318.partyScale = v_u_3.partyScale[v318.partySize]
		v318.partyHost = p315.host
		v318.partyPet = p315.petOwner
	else
		v318 = v_u_2.new(v317, {
			["mode"] = "dungeon",
			["diff"] = 2
		}, p314 or Random.new(), true)
	end
	local v320 = v318.team[1]
	assert(v320, "no team")
	v318.trialProfile = v317
	v318.eclipse = p313.level == 3
	v318.level = p313.level
	v318.abyss = p313.level == 2
	local v321
	if p313.challenge == true then
		v321 = not v318.eclipse
	else
		v321 = false
	end
	v318.challenge = v321
	v318.reserve = p313.reserve ~= false
	v318.cracks = 0
	v318.used = { 0, 0 }
	v318.history = {}
	local v322 = v_u_3.orders[p313.order or 1]
	v318.order = assert(v322)
	v318.bless = {}
	v318.sealsPassed = 0
	v318.eclipseHP = p313.hp or v_u_3.eclipse.hp
	v318.eclipseATK = p313.atk or v_u_3.eclipse.atk
	v318.Normal = v_u_196
	v318.Special = v_u_311
	v318.Heal = v_u_301
	v318._CommitDamage = v_u_268
	v318._CombatTick = v_u_294
	v318.speed = 1
	v318.auto = true
	v318.maxWaves = v318.eclipse and 1 or 20
	v318.timeLimit = v318.eclipse and 150 or nil
	if p313.pet then
		v_u_4.bind(v318, p313.pet, p313.stars, p313.shiny, p313.q)
	end
	function v318.DeployWave(p323)
		-- upvalues: (ref) v_u_2, (ref) v_u_132
		v_u_2.DeployWave(p323)
		v_u_132(p323)
	end
	function v318.Choose(p324, p325)
		-- upvalues: (ref) v_u_15, (ref) v_u_3, (ref) v_u_2
		if not p324.choice or p325 ~= "attack" then
			return v_u_2.Choose(p324, p325)
		end
		p324.boons = p324.boons or {
			["attack"] = 0,
			["health"] = 0
		}
		local v326 = p324.boons
		v326.attack = v326.attack + 1
		for _, v327 in ipairs((v_u_15(p324))) do
			v327.boostBase = v327.boostBase or v327.atk
			v327.atk = v327.boostBase * (1 + p324.boons.attack * v_u_3.boonAttack[p324.abyss and 2 or 1] / 100)
		end
		p324.choice = nil
		p324.boonLeft = nil
		p324.wave = p324.wave + 1
		p324:SpawnWave()
		return true
	end
	if not p313.start or (p313.start <= 1 or v318.eclipse) then
		v_u_132(v318)
		return v318
	end
	v318.wave = p313.start
	v318:SpawnWave()
	return v318
end
return v6
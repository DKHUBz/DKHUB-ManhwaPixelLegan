-- Path : ReplicatedStorage.ManhwaPixel.UltimateCrescendo
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.SkillSockets)
local v_u_3 = require(script.Parent.RosterEightVisuals)
local v_u_4 = require(script.Parent.AwakeFinisherArt)
local v_u_5 = require(script.Parent.UltimateStance)
local v_u_6 = {}
v_u_6.__index = v_u_6
local v_u_7 = {
	["gun"] = {
		["tile"] = 2,
		["awake"] = 4,
		["tilt"] = -18,
		["lift"] = 0.1
	},
	["goo"] = {
		["tile"] = 1,
		["awake"] = 6,
		["tilt"] = -35,
		["lift"] = 0.12
	},
	["endorsi"] = {
		["tile"] = 3,
		["awake"] = 8,
		["tilt"] = 7,
		["lift"] = 0.07
	},
	["irene"] = {
		["tile"] = 4,
		["awake"] = 5,
		["tilt"] = -8,
		["lift"] = 0.1
	},
	["jooheon"] = {
		["tile"] = 4,
		["awake"] = 8,
		["tilt"] = -12,
		["lift"] = 0.17
	},
	["chloe"] = {
		["tile"] = 7,
		["tilt"] = 7,
		["ward"] = true
	},
	["seolhwa"] = {
		["tile"] = 6,
		["awake"] = 7,
		["tilt"] = -8,
		["ward"] = true
	},
	["johan"] = {
		["tile"] = 5,
		["awake"] = 3,
		["tilt"] = 16,
		["lift"] = 0.23
	},
	["vasco"] = {
		["tile"] = 2,
		["awake"] = 5,
		["tilt"] = 30,
		["lift"] = -0.15
	},
	["zack"] = {
		["tile"] = 2,
		["awake"] = 7,
		["tilt"] = 4,
		["ward"] = true
	},
	["jaeha"] = {
		["tile"] = 3,
		["awake"] = 6,
		["tilt"] = -9,
		["ward"] = true
	},
	["enryu"] = {
		["tile"] = 8,
		["awake"] = 4,
		["tilt"] = 21,
		["lift"] = 0.32
	},
	["evan"] = {
		["tile"] = 7,
		["awake"] = 3,
		["tilt"] = 10,
		["ward"] = true
	},
	["seolah"] = {
		["tile"] = 1,
		["awake"] = 4,
		["tilt"] = -32,
		["lift"] = -0.09
	},
	["ran"] = {
		["tile"] = 6,
		["awake"] = 8,
		["tilt"] = 6,
		["lift"] = 0.24
	},
	["julian"] = {
		["tile"] = 2,
		["awake"] = 4,
		["tilt"] = 13,
		["lift"] = 0.09
	},
	["desir"] = {
		["tile"] = 7,
		["awake"] = 2,
		["tilt"] = -12,
		["ward"] = true
	},
	["minbyung"] = {
		["tile"] = 6,
		["awake"] = 7,
		["tilt"] = -7,
		["ward"] = true
	},
	["romantica"] = {
		["tile"] = 4,
		["awake"] = 5,
		["tilt"] = -20,
		["lift"] = 0.16
	},
	["hwaryun"] = {
		["tile"] = 8,
		["awake"] = 7,
		["tilt"] = 6,
		["lift"] = 0.27
	},
	["akari"] = {
		["tile"] = 7,
		["awake"] = 6,
		["tilt"] = -8,
		["ward"] = true
	},
	["shadow"] = {
		["tile"] = 1,
		["awake"] = 4,
		["tilt"] = -29,
		["lift"] = 0.17
	},
	["sage"] = {
		["tile"] = 2,
		["awake"] = 3,
		["tilt"] = -16,
		["lift"] = 0.27
	},
	["reader"] = {
		["tile"] = 8,
		["tilt"] = 13,
		["lift"] = 0.3
	},
	["squire"] = {
		["tile"] = 2,
		["tilt"] = -8,
		["ward"] = true
	},
	["healer"] = {
		["tile"] = 7,
		["tilt"] = 9,
		["ward"] = true
	},
	["blade"] = {
		["tile"] = 1,
		["tilt"] = -37,
		["lift"] = 0.12
	},
	["strategist"] = {
		["tile"] = 6,
		["tilt"] = 6,
		["ward"] = true
	},
	["waveborn"] = {
		["tile"] = 6,
		["tilt"] = -11,
		["lift"] = 0.28
	},
	["regressor"] = {
		["tile"] = 1,
		["tilt"] = 28,
		["lift"] = -0.08
	},
	["beast"] = {
		["tile"] = 1,
		["tilt"] = -52,
		["lift"] = 0.09
	},
	["artisan"] = {
		["tile"] = 1,
		["tilt"] = 18,
		["lift"] = 0.08
	},
	["heiress"] = {
		["tile"] = 5,
		["tilt"] = -8,
		["lift"] = 0.27
	},
	["bulwark"] = {
		["tile"] = 2,
		["tilt"] = 5,
		["lift"] = -0.14
	},
	["bloodwing"] = {
		["tile"] = 2,
		["tilt"] = -34,
		["lift"] = 0.14
	},
	["arbiter"] = {
		["tile"] = 6,
		["awake"] = 8,
		["tilt"] = 23,
		["lift"] = 0.34
	},
	["chung"] = {
		["tile"] = 1,
		["tilt"] = -21,
		["lift"] = 0.24
	},
	["cheon"] = {
		["tile"] = 1,
		["awake"] = 4,
		["tilt"] = 38,
		["lift"] = -0.16
	},
	["gongja"] = {
		["tile"] = 1,
		["tilt"] = -12,
		["lift"] = 0.1
	},
	["lloyd"] = {
		["tile"] = 2,
		["tilt"] = -4,
		["ward"] = true
	},
	["hansoo"] = {
		["tile"] = 4,
		["tilt"] = 21,
		["lift"] = 0.08
	},
	["sooyoung"] = {
		["tile"] = 5,
		["tilt"] = 16,
		["lift"] = 0.23
	},
	["sangah"] = {
		["tile"] = 8,
		["tilt"] = -7,
		["ward"] = true
	},
	["thomas"] = {
		["tile"] = 2,
		["tilt"] = 7,
		["lift"] = -0.19
	},
	["gunhee"] = {
		["tile"] = 2,
		["awake"] = 7,
		["tilt"] = -16,
		["lift"] = 0.08
	},
	["jongin"] = {
		["tile"] = 5,
		["tilt"] = -4,
		["lift"] = 0.16
	},
	["dongsoo"] = {
		["tile"] = 2,
		["awake"] = 4,
		["tilt"] = -37,
		["lift"] = 0.09
	},
	["yuri"] = {
		["tile"] = 1,
		["awake"] = 5,
		["tilt"] = -12,
		["lift"] = 0.08
	},
	["urek"] = {
		["tile"] = 2,
		["awake"] = 3,
		["tilt"] = -7,
		["lift"] = 0.13
	},
	["white"] = {
		["tile"] = 1,
		["awake"] = 4,
		["tilt"] = 32,
		["lift"] = -0.09
	},
	["karaka"] = {
		["tile"] = 4,
		["tilt"] = 17,
		["lift"] = 0.23
	}
}
function v_u_6.Timing(p8, p9, p10) -- name: Timing
	-- upvalues: (copy) v_u_5
	local v11 = v_u_5.Profile(p8, p9, p10)
	if v11 then
		return v11.first, v11.last, v11.release
	end
end
function v_u_6.new(p12, p13, p14) -- name: new
	-- upvalues: (copy) v_u_6
	local v15 = v_u_6
	return setmetatable({
		["parent"] = nil,
		["view"] = nil,
		["fallbackPoint"] = nil,
		["casts"] = nil,
		["active"] = nil,
		["trails"] = nil,
		["trailCount"] = 0,
		["images"] = nil,
		["shards"] = nil,
		["imageCount"] = 0,
		["shardCount"] = 0,
		["parent"] = p12,
		["view"] = p13,
		["fallbackPoint"] = p14,
		["casts"] = {},
		["active"] = {},
		["trails"] = {},
		["images"] = {},
		["shards"] = {}
	}, v15)
end
function v_u_6.Take(p16, p17) -- name: Take
	local v18 = p17 and p16.shards or p16.images
	local v19 = table.remove(v18)
	if not v19 then
		if p17 then
			if p16.shardCount >= 16 then
				return nil
			end
			p16.shardCount = p16.shardCount + 1
			v19 = Instance.new("Frame")
			v19.BorderSizePixel = 0
			v19.Name = "UltimateShard"
		else
			if p16.imageCount >= 14 then
				return nil
			end
			p16.imageCount = p16.imageCount + 1
			v19 = Instance.new("ImageLabel")
			v19.BackgroundTransparency = 1
			v19.ResampleMode = Enum.ResamplerMode.Pixelated
		end
		v19.Visible = false
		v19.AnchorPoint = Vector2.new(0.5, 0.5)
		v19.Parent = p16.parent
	end
	return v19
end
function v_u_6.Sprite(p20, p21, p22, p23, p24, p25, p26, p27) -- name: Sprite
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4
	local v28 = p20:Take(false)
	if v28 then
		local v29 = p26 - 1
		local v30 = p21.dir < 0
		v28.Image = v_u_1.Assets.UltimateCrescendo
		local v31 = Vector2.new
		local v32 = (v29 % 4 + (v30 and 1 or 0)) * 256
		local v33 = v29 / 4
		v28.ImageRectOffset = v31(v32, math.floor(v33) * 256)
		v28.ImageRectSize = Vector2.new(v30 and -256 or 256, 256)
		if v_u_3.Row[p21.key] then
			if p27 and p27.ally then
				v_u_4.Frame(v28, "squire", 1, v30, true)
			elseif p21.awake then
				local v34 = p22 == "Gather" and 0 or (p22 == "Release" and 1 or 2)
				v_u_3.Frame(v28, v_u_1.Assets.RosterEightFinish, p21.key, v34, v30)
			else
				v_u_3.BaseFrame(v28, v_u_1.Assets.RosterEightBaseMoves, p21.key, v30)
			end
		end
		v28.ImageColor3 = p21.wash
		v28.Name = "Ultimate" .. p22
		v28.ZIndex = p22 == "Impact" and 148 or 145
		v28:SetAttribute("Hunter", p21.key)
		v28:SetAttribute("Awakened", p21.awake)
		v28:SetAttribute("Owner", p23)
		v28:SetAttribute("UltimateTile", p26)
		local v35 = "Beneficial"
		local v36
		if p27 == nil then
			v36 = false
		else
			v36 = p27.ally
		end
		v28:SetAttribute(v35, v36)
		local v37 = {
			["gui"] = v28,
			["cast"] = p21,
			["stage"] = p22,
			["owner"] = p23,
			["at"] = p24,
			["duration"] = p25,
			["hit"] = p27
		}
		local v38 = p20.active
		table.insert(v38, v37)
		return v37
	end
end
function v_u_6.Trail(p39, p40, p41) -- name: Trail
	if not p40.melee and (not p40.style.ward and (p40.target and p40.target ~= p40.id)) then
		local v42 = table.remove(p39.trails)
		if not v42 then
			if p39.trailCount >= 3 then
				return
			end
			p39.trailCount = p39.trailCount + 1
			v42 = {}
			for v43 = 1, 6 do
				local v44 = Instance.new("Frame")
				v44.Name = "UltimateTrail"
				v44.BackgroundTransparency = 0.28
				v44.BorderSizePixel = 0
				v44.AnchorPoint = Vector2.new(0.5, 0.5)
				v44.Visible = false
				v44.ZIndex = 141
				v44.Parent = p39.parent
				local v45 = Instance.new("Frame")
				v45.Name = "Core"
				v45.BorderSizePixel = 0
				v45.AnchorPoint = Vector2.new(0.5, 0.5)
				v45.Size = UDim2.fromScale(1, 0.33)
				v45.Position = UDim2.fromScale(0.5, 0.5)
				v45.ZIndex = 142
				v45.Parent = v44
				local v46
				if v43 == 2 or (v43 == 4 or v43 == 5) then
					v46 = Instance.new("Frame")
					v46.Name = "ArcSpark"
					v46.BorderSizePixel = 0
					v46.AnchorPoint = Vector2.new(0.5, 0.5)
					v46.Position = UDim2.fromScale(0.45, 0.5)
					v46.BackgroundColor3 = Color3.new(1, 1, 1)
					v46.ZIndex = 143
					v46.Parent = v44
				else
					v46 = nil
				end
				local v47 = Instance.new("Frame")
				v47.Name = "Wake"
				v47.BorderSizePixel = 0
				v47.AnchorPoint = Vector2.new(0.5, 0.5)
				v47.ZIndex = 142
				v47.Parent = v44
				if v46 then
					local v48 = Instance.new("Frame")
					v48.Name = "Flare"
					v48.BorderSizePixel = 0
					v48.BackgroundColor3 = Color3.new(1, 1, 1)
					v48.AnchorPoint = Vector2.new(0.5, 0.5)
					v48.Position = UDim2.fromScale(0.5, 0.5)
					v48.Size = UDim2.fromOffset(19, 4)
					v48.ZIndex = 144
					v48.Parent = v46
				end
				v42[v43] = {
					v44,
					v45,
					v46,
					v47
				}
			end
		end
		for _, v49 in ipairs(v42) do
			v49[1].BackgroundColor3 = p40.tint
			v49[2].BackgroundColor3 = p40.tint:Lerp(Color3.new(1, 1, 1), 0.88)
			v49[4].BackgroundColor3 = p40.tint:Lerp(Color3.new(1, 1, 1), 0.52)
		end
		local v50 = p39.active
		local v51 = {
			["stage"] = "Trail",
			["group"] = nil,
			["gui"] = nil,
			["cast"] = nil,
			["at"] = nil,
			["duration"] = nil,
			["group"] = v42,
			["gui"] = v42[6][1],
			["cast"] = p40,
			["at"] = p41,
			["duration"] = p40.flightTime + 0.235
		}
		table.insert(v50, v51)
	end
end
function v_u_6.DrawTrail(p52, p53, p54, p55) -- name: DrawTrail
	-- upvalues: (copy) v_u_2
	local v56 = p53.cast
	local v57 = p52.view(v56.id)
	local v58 = v56.socket
	local v59, v60
	if v57 and v57.x then
		if v58 == "body" then
			v59 = v57.x
			v60 = v57.y - (v57.bodyHeight or 132) * 0.46
		else
			v59, v60 = v_u_2.Point(v57, v58)
		end
	else
		v59 = nil
		v60 = nil
	end
	local v61 = p52.view(v56.target)
	local v62, v63
	if v61 and v61.x then
		v62 = v61.x
		v63 = v61.y - (v61.bodyHeight or 132) * 0.46
	else
		v62 = nil
		v63 = nil
	end
	if not v62 and p52.fallbackPoint then
		v62, v63 = p52.fallbackPoint(v56.target)
	end
	if v59 and (v62 and (not p55 or (not p55[v56.id] or p55[v56.id].hp > 0))) then
		p53.sx = p53.sx or v59
		p53.sy = p53.sy or v60
		local v64 = v57.bodyHeight or 132
		local v65 = math.clamp(v64, 88, 168)
		local v66 = p54 * p53.duration
		local v67 = v66 / v56.flightTime
		local v68 = 1 - (1 - math.clamp(v67, 0, 1)) ^ 3
		local v69 = (v66 - v56.flightTime - 0.065) / 0.17
		local v70 = math.clamp(v69, 0, 1) ^ 1.6
		local v71 = v65 * (v56.style.lift or 0.13)
		local v72 = (v56.awake and 0.225 or 0.165) * v65 * (1 - v70 * 0.74)
		local v73 = p53.sx + (v62 - p53.sx) * v70
		local v74 = p53.sy + (v63 - p53.sy) * v70
		local v75 = 3.141592653589793 * v70
		local v76 = v74 - v71 * math.sin(v75)
		for v77, v78 in ipairs(p53.group) do
			local v79 = v70 + (v68 - v70) * v77 / 6
			local v80 = p53.sx + (v62 - p53.sx) * v79
			local v81 = p53.sy + (v63 - p53.sy) * v79
			local v82 = 3.141592653589793 * v79
			local v83 = v81 - v71 * math.sin(v82)
			local v84 = v80 - v73
			local v85 = v83 - v76
			local v86 = v84 * v84 + v85 * v85
			local v87 = math.sqrt(v86)
			local v88 = v78[1]
			v88.Visible = v87 > 1
			v88.Position = UDim2.fromOffset((v80 + v73) * 0.5, (v83 + v76) * 0.5)
			local v89 = UDim2.fromOffset
			local v90 = v87 + 2
			local v91 = v72 * (0.43 + v77 * 0.095)
			local v92 = math.round(v91)
			v88.Size = v89(v90, (math.max(3, v92)))
			local v93 = math.atan2(v85, v84)
			v88.Rotation = math.deg(v93)
			v88.BackgroundTransparency = 0.24 + 0.76 * v70
			v78[2].BackgroundTransparency = 0.06 + 0.94 * v70
			local v94 = v77 * 1.7 - p54 * 11
			local v95 = math.sin(v94)
			local v96 = v78[4]
			local v97 = UDim2.fromOffset
			local v98 = v87 * (v95 * 0.15 + 0.36)
			local v99 = math.max(3, v98)
			local v100 = v72 * 0.13
			v96.Size = v97(v99, (math.max(2, v100)))
			v78[4].Position = UDim2.fromScale(v95 * 0.21 + 0.5, v77 % 2 == 0 and -0.27 - v95 * 0.23 or v95 * 0.22 + 1.15)
			local v101 = v78[4]
			local v102 = 0.18 + 0.82 * v70
			v101.BackgroundTransparency = math.clamp(v102, 0, 1)
			if v78[3] then
				local v103 = v77 * 3 + p54 * 16
				local v104 = math.sin(v103) * 0.5 + 0.5
				local v105 = v78[3]
				local v106 = UDim2.fromOffset
				local v107 = v72 * (v104 * 0.8 + 0.48)
				v105.Size = v106(3, (math.round(v107)))
				v78[3].Rotation = (v77 % 2 == 0 and 8 or -11) * v56.dir
				v78[3].Position = UDim2.fromScale(v95 * 0.15 + 0.5, v77 % 2 == 0 and -0.22 or 1.19)
				local v108 = v78[3]
				local v109 = 0.07 + v70 + (1 - v104) * 0.32
				v108.BackgroundTransparency = math.clamp(v109, 0, 1)
				v78[3].Flare.BackgroundTransparency = v78[3].BackgroundTransparency
			end
			v76 = v83
			v73 = v80
		end
	else
		for _, v110 in ipairs(p53.group) do
			v110[1].Visible = false
		end
	end
end
function v_u_6.Begin(p111, p112, p113, p114, p115) -- name: Begin
	-- upvalues: (copy) v_u_7, (copy) v_u_1, (copy) v_u_6
	local v116 = p112.key or p112.copiedKey
	local v117 = v_u_7[v116]
	if not v117 or (p112.summoned or not v_u_1.Assets.UltimateCrescendo) then
		return false
	end
	local v118, v119, v120 = v_u_6.Timing(v116, p112.awake, p115)
	if not v118 then
		return false
	end
	local v121 = v_u_1.Heroes[v116]
	local v122 = Color3.fromHex(p115.color or (v121.color or "#fff3dd"))
	local v123 = {
		["id"] = nil,
		["key"] = nil,
		["target"] = nil,
		["style"] = nil,
		["awake"] = nil,
		["side"] = nil,
		["dir"] = nil,
		["at"] = nil,
		["flightTime"] = nil,
		["last"] = nil,
		["tile"] = nil,
		["tint"] = nil,
		["wash"] = nil,
		["socket"] = nil,
		["melee"] = nil,
		["pending"] = nil,
		["lastBeat"] = -10,
		["id"] = p112.id,
		["key"] = v116,
		["target"] = p113,
		["style"] = v117,
		["awake"] = p112.awake == true,
		["side"] = p112.side,
		["dir"] = p112.side == 2 and -1 or 1,
		["at"] = p114,
		["flightTime"] = v118 - v120,
		["last"] = v119,
		["tile"] = p112.awake and v117.awake or v117.tile,
		["tint"] = v122,
		["wash"] = Color3.new(1, 1, 1):Lerp(v122, p112.awake and 0.17 or 0.29),
		["socket"] = v116 == "sage" and "foot" or "hand"
	}
	local v124
	if p112.lungeSpecial == true or (p112.role == "fighter" or p112.role == "tank") then
		v124 = not v117.ward
	else
		v124 = false
	end
	v123.melee = v124
	v123.pending = {}
	p111.casts[p112.id] = v123
	local v125 = v116 == "sage" and 2 or v123.tile
	p111:Sprite(v123, "Gather", p112.id, p114, v120 + 0.035, v125)
	if p111:Sprite(v123, "Release", p112.id, p114 + v120, v118 - v120 + 0.045, v125) then
		p111:Trail(v123, p114 + v120)
	end
	return true
end
function v_u_6.Contact(p126, p127, p128, p129, _) -- name: Contact
	if p127 then
		p127 = p126.casts[p127.id]
	end
	if not p127 or (not p128 or (p129 < p127.at or p127.at + p127.last + 0.18 < p129)) then
		return false
	end
	if p129 <= p127.lastBeat + 0.0001 then
		return true
	end
	local v130 = p126.view(p128)
	local v131, v132
	if v130 and v130.x then
		v131 = v130.x
		v132 = v130.y - (v130.bodyHeight or 132) * 0.46
	else
		v131 = nil
		v132 = nil
	end
	local v133 = not (v130 and v130.data) and p126.units
	if v133 then
		v133 = p126.units[p128]
	end
	if not v131 and (v133 and p126.fallbackPoint) then
		v131, v132 = p126.fallbackPoint(p128)
	end
	if not (v131 and v133) then
		return false
	end
	local v134 = v133.side == p127.side
	local v135 = p127.pending[p129]
	if not v135 then
		v135 = {}
		p127.pending[p129] = v135
	end
	if v135[p128] then
		return true
	end
	local v136 = {
		["id"] = p128,
		["x"] = v131,
		["y"] = v132
	}
	local v137 = v130 and v130.bodyHeight or 132
	v136.height = math.clamp(v137, 88, 168)
	v136.ally = v134
	v136.priority = (p128 == p127.target and 3 or 0) + (p127.style.ward == true == v134 and 5 or 0)
	v135[p128] = v136
	return true
end
function v_u_6.Particles(p138, p139, p140, p141, p142) -- name: Particles
	for v143 = 1, p142 do
		local v144 = p138:Take(true)
		if not v144 then
			break
		end
		local v145 = v143 % 2 == 0 and -1 or 1
		local v146 = v145 * (v143 == 3 and 0.25 or 0.52)
		local v147 = v143 == 2 and -0.73 or (v143 == 1 and -0.35 or -0.58)
		v144.BackgroundColor3 = v143 == 2 and Color3.new(1, 0.96, 0.84) or p139.tint
		v144.ZIndex = 150
		local v148 = p138.active
		local v149 = {
			["gui"] = nil,
			["stage"] = "Shard",
			["hit"] = nil,
			["at"] = nil,
			["duration"] = nil,
			["vx"] = nil,
			["vy"] = nil,
			["baseAngle"] = nil,
			["width"] = nil,
			["gui"] = v144,
			["hit"] = p140,
			["at"] = p141,
			["duration"] = v143 * 0.038 + 0.29,
			["vx"] = v146,
			["vy"] = v147,
			["baseAngle"] = v145 * (v143 * 10 + 19),
			["width"] = v143 == 2 and 5 or 4
		}
		table.insert(v148, v149)
	end
end
function v_u_6.Impact(p150, p151, p152, p153, p154, p155) -- name: Impact
	-- upvalues: (copy) v_u_3
	local v156 = p151.tile
	local v157 = p152.ally and (v_u_3.Row[p151.key] or (p151.key == "gongja" or (p151.key == "sangah" or p151.key == "squire"))) and 7 or v156
	local v158 = p151.key == "sage" and p153 < p151.at + 1.06 and 2 or v157
	p152.primary = p154
	p152.final = p155
	p150:Sprite(p151, "Impact", p152.id, p153, p155 and 0.44 or 0.3, v158, p152)
	if p154 then
		p150:Particles(p151, p152, p153 + 0.025, p155 and 3 or 2)
	end
end
function v_u_6.Flush(p159, p160, p161) -- name: Flush
	local v162 = {}
	for v163 in pairs(p160.pending) do
		if v163 > p161 then
			continue
		end
		table.insert(v162, v163)
	end
	table.sort(v162)
	for _, v164 in ipairs(v162) do
		local v165 = p160.pending[v164]
		local v166
		if p160.key == "sage" then
			v166 = not p160.awake
		else
			v166 = false
		end
		local v167 = p160.at + (v166 and 0.82 or p160.last) - 0.055 <= v164
		if v167 or v164 - p160.lastBeat >= 0.23 then
			local v168 = nil
			for v169, v170 in pairs(v165) do
				if v168 and (v170.priority <= v168.priority and (v170.priority ~= v168.priority or v169 >= v168.id)) then
					continue
				end
				v168 = v170
			end
			if v168 then
				if v166 then
					if p160.at + 0.9 <= v164 then
						v166 = p160.finished
					else
						v166 = false
					end
				end
				p159:Impact(p160, v168, v164, not v166, v167)
				if v167 then
					p160.finished = true
				end
				if not p160.awake then
					local v171 = 0
					for _, v172 in pairs(v165) do
						if v172 == v168 or v171 >= 2 then
							continue
						end
						p159:Impact(p160, v172, v164, false, v167)
						v171 = v171 + 1
					end
				end
				p160.lastBeat = v164
			end
		end
		p160.pending[v164] = nil
	end
end
function v_u_6.Draw(p173, p174, p175, p176) -- name: Draw
	-- upvalues: (copy) v_u_2
	local v177 = p174.gui
	local v178 = 1 - (1 - p175) ^ 3
	if p174.stage == "Trail" then
		p173:DrawTrail(p174, p175, p176)
	else
		if p174.stage == "Shard" then
			local v179 = p174.hit.height
			v177.Position = UDim2.fromOffset(p174.hit.x + v179 * p174.vx * p175, p174.hit.y + v179 * (p174.vy * p175 + (p174.hit.ally and 0.08 or 0.29) * p175 * p175))
			v177.Size = UDim2.fromOffset(p174.width * (1 - 0.45 * p175), p174.width * (2.8 - p175))
			v177.Rotation = p174.baseAngle * (1 + 1.8 * p175)
			local v180 = (p175 - 0.46) / 0.54
			v177.BackgroundTransparency = math.clamp(v180, 0, 1)
		else
			local v181 = p174.cast
			local v182 = v181.style
			local v183 = v181.dir
			local v184 = 1
			local v185, v186, v187, v188, v189
			if p174.stage == "Impact" then
				local v190 = p174.hit
				local v191 = v190.x
				local v192 = v190.y
				local v193 = v190.height
				local v194 = v190.primary and (v190.final and 1.78 or 1.15) or 0.6
				local v195 = v181.awake and (v190.final and 1.06 or 0.86) or v194
				if v190.ally then
					v195 = v195 * 0.86
				end
				if v190.ally then
					v185 = v192 - v193 * (0.04 + 0.19 * v178)
					local v196 = v183 * v193 * 0.05
					local v197 = p175 * 3.141592653589793
					v186 = v191 + v196 * math.sin(v197)
					v187 = v183 * (v182.tilt * 0.45 + 14 * (1 - v178))
				else
					v186 = v191 + v183 * v193 * 0.1 * (v178 - 0.3)
					local v198 = v193 * 0.11
					local v199 = 3.141592653589793 * p175
					v185 = v192 - v198 * math.sin(v199)
					v187 = v183 * (v182.tilt + (v178 - 0.5) * 24)
				end
				v188 = v193 * v195 * (0.66 + 0.46 * v178)
				local v200 = v181.awake and 0.3 or 0.04
				local v201 = (p175 - 0.52) / 0.48
				v189 = v200 + 0.96 * math.clamp(v201, 0, 1)
			else
				local v202 = p173.view(v181.id)
				if not v202 or (not v202.x or v202.frame and not v202.frame.Visible) or p176 and (p176[v181.id] and p176[v181.id].hp <= 0) then
					v177.Visible = false
					return
				end
				local v203 = v202.bodyHeight or 132
				local v204 = math.clamp(v203, 88, 168)
				local v205 = v181.socket
				local v206, v207
				if v202 and v202.x then
					if v205 == "body" then
						v206 = v202.x
						v207 = v202.y - (v202.bodyHeight or 132) * 0.46
					else
						v206, v207 = v_u_2.Point(v202, v205)
					end
				else
					v206 = nil
					v207 = nil
				end
				if not v206 then
					v177.Visible = false
					return
				end
				if p174.stage == "Gather" then
					v186 = v206 - v183 * v204 * 0.08 * (1 - v178)
					local v208 = v204 * 0.07
					local v209 = p175 * 3.141592653589793
					v185 = v207 - v208 * math.sin(v209)
					local v210 = 0.76 - 0.23 * v178
					local v211 = p175 * 3.141592653589793
					v188 = v204 * (v210 + math.sin(v211) * 0.16)
					v187 = v183 * (v182.tilt + 51 * (1 - v178))
					v189 = (v181.awake and 0.34 or 0.1) + 0.24 * (1 - v178)
				else
					p174.sx = p174.sx or v206
					p174.sy = p174.sy or v207
					local v212 = p173.view(v181.target)
					local v213, v214
					if v212 and v212.x then
						v213 = v212.x
						v214 = v212.y - (v212.bodyHeight or 132) * 0.46
					else
						v214 = nil
						v213 = nil
					end
					if not v213 and p173.fallbackPoint then
						v213, v214 = p173.fallbackPoint(v181.target)
					end
					local v215 = v213 or v206 + v183 * v204
					local v216 = v214 or v207
					local v217 = p175 * p174.duration / v181.flightTime
					local v218 = 1 - (1 - math.clamp(v217, 0, 1)) ^ 3
					if v182.ward then
						local v219 = v183 * 0.12 * v204
						local v220 = 3.141592653589793 * v218
						v186 = v206 + v219 * math.sin(v220)
						v185 = v207 - v204 * 0.39 * v218
					elseif v181.melee then
						v186 = v206 + v183 * v204 * 0.52 * v218
						local v221 = (v182.lift or 0) * v204
						local v222 = p175 * 3.141592653589793
						v185 = v207 - v221 * math.sin(v222)
					else
						v186 = p174.sx + (v215 - p174.sx) * v218
						local v223 = p174.sy + (v216 - p174.sy) * v218
						local v224 = (v182.lift or 0.13) * v204
						local v225 = v218 * 3.141592653589793
						v185 = v223 - v224 * math.sin(v225)
					end
					v188 = v204 * (v181.awake and 1.06 or 1.36) * (0.44 + 0.77 * v178)
					if v182.ward then
						v184 = 1
					else
						local v226 = 3.141592653589793 * p175
						v184 = math.sin(v226) * 0.2 + 1
					end
					v187 = v183 * (v182.tilt * 0.65 + (v181.melee and (p175 - 0.5) * 52 or 12 * (1 - v218)))
					local v227 = v181.awake and 0.23 or 0.04
					local v228 = (p175 - 0.68) / 0.32
					v189 = v227 + math.clamp(v228, 0, 1)
				end
			end
			v177.Position = UDim2.fromOffset(math.round(v186), (math.round(v185)))
			local v229 = UDim2.fromOffset
			local v230 = v188 * v184
			v177.Size = v229(math.round(v230), (math.round(v188)))
			v177.Rotation = v187
			v177.ImageTransparency = math.clamp(v189, 0, 1)
		end
		v177.Visible = true
	end
end
function v_u_6.Recycle(p231, p232) -- name: Recycle
	local v233 = table.remove(p231.active, p232)
	v233.gui.Visible = false
	if v233.stage == "Trail" then
		for _, v234 in ipairs(v233.group) do
			v234[1].Visible = false
		end
		local v235 = p231.trails
		local v236 = v233.group
		table.insert(v235, v236)
	else
		local v237 = v233.stage == "Shard" and p231.shards or p231.images
		local v238 = v233.gui
		table.insert(v237, v238)
	end
end
function v_u_6.Clear(p239) -- name: Clear
	for v240 = #p239.active, 1, -1 do
		p239:Recycle(v240)
	end
	local v241 = p239.casts
	table.clear(v241)
	p239.units = nil
end
function v_u_6.Update(p242, p243, p244, p245) -- name: Update
	if not p244 then
		p242:Clear()
		return 0
	end
	p242.units = p245
	for v246, v247 in pairs(p242.casts) do
		if next(v247.pending) then
			p242:Flush(v247, p243)
		end
		if v247.at + v247.last + 0.24 >= p243 then
			continue
		end
		p242.casts[v246] = nil
	end
	local v248 = 0
	for v249 = #p242.active, 1, -1 do
		local v250 = p242.active[v249]
		local v251 = (p243 - v250.at) / v250.duration
		if v251 >= 1 then
			p242:Recycle(v249)
		else
			if v251 < 0 then
				continue
			end
			p242:Draw(v250, v251, p245)
			if not v250.gui.Visible then
				continue
			end
			v248 = v248 + 1
		end
	end
	return v248
end
return v_u_6
-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Media
local v_u_1 = require(script.Parent.MeridianFX)
local v_u_2 = {}
local v_u_3 = {
	"rbxassetid://84486457683111",
	"rbxassetid://111735117232140",
	"rbxassetid://93815907614603",
	"rbxassetid://124210809463061",
	"rbxassetid://131580848436219",
	"rbxassetid://81359984305160",
	"rbxassetid://84346720145516",
	"rbxassetid://110475742705423",
	"rbxassetid://115101835694051",
	"rbxassetid://117834712308440",
	"rbxassetid://129247435263782",
	"rbxassetid://70733670312120",
	"rbxassetid://97988667068922",
	"rbxassetid://83860632604893",
	"rbxassetid://118571713142207",
	"rbxassetid://101821952860176",
	"rbxassetid://133537270592189",
	"rbxassetid://127930615871983",
	"rbxassetid://81114987317528",
	"rbxassetid://91209503050525",
	"rbxassetid://107986026453011",
	"rbxassetid://125911933372177",
	"rbxassetid://82559755988791",
	"rbxassetid://101384087825126",
	"rbxassetid://122444172447983",
	"rbxassetid://118045604206846",
	"rbxassetid://118253137118178",
	"rbxassetid://91728350412376",
	"rbxassetid://135886924443326",
	"rbxassetid://126542364294728",
	"rbxassetid://138586809282644",
	"rbxassetid://139243699764028",
	"rbxassetid://83905765472583",
	"rbxassetid://72553662560116",
	"rbxassetid://86050734894366",
	"rbxassetid://127730114086243"
}
local v_u_4 = { "rbxassetid://104710375242473", "rbxassetid://108571504844220", "rbxassetid://75314283561273" }
local v_u_5 = {
	["portrait"] = {
		1,
		2,
		2,
		260,
		260
	},
	["portraitAwake"] = {
		1,
		266,
		2,
		260,
		260
	},
	["ny_epoch"] = {
		1,
		530,
		2,
		240,
		240
	},
	["ny_dawn"] = {
		1,
		774,
		2,
		240,
		240
	},
	["meridian"] = {
		1,
		2,
		266,
		346,
		346
	},
	["base0"] = {
		1,
		354,
		266,
		150,
		150
	},
	["base1"] = {
		1,
		508,
		266,
		150,
		150
	},
	["base2"] = {
		1,
		662,
		266,
		150,
		150
	},
	["base3"] = {
		1,
		816,
		266,
		150,
		150
	},
	["awake0"] = {
		1,
		354,
		420,
		150,
		150
	},
	["awake1"] = {
		1,
		508,
		420,
		150,
		150
	},
	["awake2"] = {
		1,
		662,
		420,
		150,
		150
	},
	["awake3"] = {
		1,
		816,
		420,
		150,
		150
	},
	["boss"] = {
		1,
		2,
		620,
		159,
		205
	},
	["bossLeft"] = {
		1,
		175,
		620,
		97,
		92
	},
	["bossRight"] = {
		1,
		175,
		720,
		92,
		87
	},
	["glass"] = {
		1,
		320,
		620,
		166,
		210
	}
}
local v_u_6 = {
	["baseSkill"] = {
		["first"] = 0,
		["count"] = 48,
		["duration"] = 3.2,
		["sound"] = 1,
		["offset"] = 1.35
	},
	["baseUlt"] = {
		["first"] = 48,
		["count"] = 67,
		["duration"] = 4.45,
		["sound"] = 1,
		["offset"] = 5.95
	},
	["awakeSkill"] = {
		["first"] = 115,
		["count"] = 53,
		["duration"] = 3.5,
		["sound"] = 1,
		["offset"] = 14.5
	},
	["awakeUlt"] = {
		["first"] = 168,
		["count"] = 75,
		["duration"] = 5,
		["sound"] = 1,
		["offset"] = 19.5
	},
	["bossNormal"] = {
		["first"] = 243,
		["count"] = 19,
		["duration"] = 1.25,
		["sound"] = 1,
		["offset"] = 26.6
	},
	["bossSeal"] = {
		["first"] = 262,
		["count"] = 21,
		["duration"] = 1.4,
		["sound"] = 1,
		["offset"] = 28.85
	},
	["bossUlt"] = {
		["first"] = 283,
		["count"] = 37,
		["duration"] = 2.45,
		["sound"] = 1,
		["offset"] = 32.25
	},
	["ny_gale"] = {
		["first"] = 320,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 2,
		["offset"] = 0.85
	},
	["ny_galeA"] = {
		["first"] = 385,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 2,
		["offset"] = 6.85
	},
	["ny_arc"] = {
		["first"] = 450,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 2,
		["offset"] = 12.85
	},
	["ny_arcA"] = {
		["first"] = 515,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 2,
		["offset"] = 18.85
	},
	["ny_briar"] = {
		["first"] = 580,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 3,
		["offset"] = 0.85
	},
	["ny_briarA"] = {
		["first"] = 645,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 3,
		["offset"] = 6.85
	},
	["ny_maw"] = {
		["first"] = 710,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 3,
		["offset"] = 12.85
	},
	["ny_mawA"] = {
		["first"] = 775,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 3,
		["offset"] = 18.85
	},
	["ny_second"] = {
		["first"] = 840,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 3,
		["offset"] = 24.85
	},
	["ny_secondA"] = {
		["first"] = 905,
		["count"] = 65,
		["duration"] = 4.3,
		["sound"] = 3,
		["offset"] = 30.85
	}
}
v_u_2.arena = v_u_3[2]
function v_u_2.duration(p7) -- name: duration
	-- upvalues: (copy) v_u_6
	local v8 = v_u_6[p7]
	local v9 = v8 and v8.duration
	if not v9 then
		if p7 == "aura" then
			return 2.0833333333333335
		end
		v9 = 0
	end
	return v9
end
function v_u_2.sound(p10) -- name: sound
	-- upvalues: (copy) v_u_6, (copy) v_u_4
	local v11 = v_u_6[p10]
	if v11 then
		return v_u_4[v11.sound], v11.offset, v11.duration
	else
		return nil, 0, 0
	end
end
function v_u_2.pages(p12) -- name: pages
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_6
	local v13 = v_u_1.pages(p12)
	if v13 then
		return v13
	end
	local v14 = v_u_5[p12]
	if v14 then
		return { v_u_3[v14[1]] }
	end
	if p12 == "arena" then
		return { v_u_2.arena }
	end
	if p12 == "aura" then
		return { v_u_3[3] }
	end
	local v15 = v_u_6[p12]
	local v16 = {}
	if v15 then
		local v17 = v15.first / 30
		local v18 = math.floor(v17) + 4
		local v19 = (v15.first + v15.count - 1) / 30
		for v20 = v18, math.floor(v19) + 4 do
			local v21 = v_u_3[v20]
			table.insert(v16, v21)
		end
	end
	return v16
end
function v_u_2.frame(p22, p23, p24, p25) -- name: frame
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_6, (copy) v_u_3
	if v_u_1.frame(p22, p23, p24 or 0) then
		return true
	end
	local v26 = v_u_5[p23]
	local v27, v28, v29, v30, v31
	if v26 then
		v27, v28, v29, v30, v31 = table.unpack(v26)
	elseif p23 == "arena" then
		v30 = 0
		v28 = 0
		v27 = 2
		v29 = 0
		v31 = 0
	elseif p23 == "aura" then
		local v32 = (p24 or 0) * 12
		local v33 = math.floor(v32) % 25
		v28 = v33 % 5 * 192 + 1
		local v34 = v33 / 5
		v29 = math.floor(v34) * 192 + 1
		v30 = 190
		v27 = 3
		v31 = 190
	else
		local v35 = v_u_6[p23]
		if not v35 then
			return false
		end
		local v36 = v35.first
		local v37 = (p24 or 0) * 15
		local v38 = math.floor(v37)
		local v39 = v35.count - 1
		local v40 = v36 + math.clamp(v38, 0, v39)
		local v41 = v40 / 30
		v27 = math.floor(v41) + 4
		v28 = v40 % 5 * 202 + 1
		local v42 = v40 % 30 / 5
		v29 = math.floor(v42) * 170 + 1
		v30 = 200
		v31 = 168
	end
	if p25 and v30 > 0 then
		v28 = v28 + v30
		v30 = -v30
	end
	if p22.Image ~= v_u_3[v27] then
		p22.Image = v_u_3[v27]
	end
	p22.ImageRectOffset = Vector2.new(v28, v29)
	p22.ImageRectSize = Vector2.new(v30, v31)
	p22.ResampleMode = Enum.ResamplerMode.Pixelated
	return true
end
function v_u_2.portrait(p43, p44) -- name: portrait
	-- upvalues: (copy) v_u_2
	p43:SetAttribute("PortraitArt", "NY_Aster")
	p43:SetAttribute("SpriteFrame", nil)
	local v45 = p43:GetAttribute("BoxSize")
	if v45 then
		p43.Size = UDim2.fromOffset(v45, v45)
		p43.Position = UDim2.fromOffset(p43:GetAttribute("BoxX"), p43:GetAttribute("BoxY"))
	end
	v_u_2.frame(p43, p44 and "portraitAwake" or "portrait")
	if p43:GetAttribute("PortraitCrop") then
		p43.ImageRectOffset = p44 and Vector2.new(325, 23) or Vector2.new(61, 37)
		p43.ImageRectSize = Vector2.new(148, 148)
	end
	return p43
end
return v_u_2
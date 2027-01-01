-- Path : ReplicatedStorage.JinwooPrototype.PixelIcons
local v1 = {}
local v_u_2 = {
	["K"] = "120A1E",
	["W"] = "FFFFFF",
	["S"] = "C9D8EB",
	["s"] = "7C8CA9",
	["Y"] = "FFD246",
	["y"] = "B77A23",
	["P"] = "8B40DF",
	["p"] = "50278F",
	["V"] = "C48AFF",
	["B"] = "3289ED",
	["b"] = "1D4B9D",
	["C"] = "64DDFF",
	["R"] = "FF4B9D",
	["r"] = "9E245F",
	["O"] = "D98132",
	["o"] = "884824",
	["L"] = "FFB952",
	["E"] = "FFF0C2"
}
local v_u_3 = {
	["SPEED"] = {
		"KKK.....KKK.....",
		"KCCK....KCCK....",
		".KCCK....KCCK...",
		"..KCCK....KCCK..",
		"...KCCK....KCCK.",
		"....KCCK....KCCK",
		"...KCCK....KCCK.",
		"..KCCK....KCCK..",
		".KCCK....KCCK...",
		"KCCK....KCCK....",
		"KKK.....KKK....."
	},
	["PLAYERS"] = {
		"...KKKK..KKKK...",
		"..KEEEEKKEEEEK..",
		"..KEEEEKKLEEEK..",
		"...KEEK..KLLK...",
		"..KBBBBKKRRRRK..",
		".KBBBBBBKRRRRRK.",
		".KBBBBBBKRRRRRK.",
		".KBBBBBBKRRRRRK.",
		".KKKKKKKKKKKKKK."
	},
	["PLAY"] = {
		".KKK........KKK.",
		".KWWK......KWWK.",
		"..KWSK....KSWK..",
		"...KWSK..KSWK...",
		"....KWSKKSWK....",
		".....KWSWWK.....",
		"......KWWK......",
		".....KSWWSK.....",
		"....KSWKKWSK....",
		"...KSWK..KWSK...",
		"..KYKK....KKYK..",
		".KYYK......KYYK.",
		"KYyK........KyYK",
		".KK..........KK."
	},
	["BAG"] = {
		"......KKKK......",
		".....KooooK.....",
		"....KoKKKKoK....",
		"....KoK..KoK....",
		"...KKKKKKKKKK...",
		"..KOPPPPPPPPOK..",
		".KOPPVPPPPVPOOK.",
		".KoPPPPYYPPPPoK.",
		".KoPPPPYYPPPPoK.",
		".KoPPKYYYYKPPoK.",
		".KoPPKYEYYKPPoK.",
		".KoPPKYYYYKPPoK.",
		".KoPPPKYYKPPPoK.",
		".KoPPPPYYPPPPoK.",
		".KoooooYYoooooK.",
		"..KKKKKKKKKKKK.."
	},
	["PETS"] = {
		".......KK.......",
		"......KWWK......",
		".....KWEEWK.....",
		"....KWYYYYWK....",
		"...KWYKPPKYWK...",
		"..KWYKPVVPKYWK..",
		"..KWYKPPPPKYWK..",
		".KWYYKPPPPKYYWK.",
		".KWYKKYYYYKKYWK.",
		".KWKPPKYYKPPKWK.",
		".KWKPVPKKPVPKWK.",
		".KWYKPPPPPPKYWK.",
		"..KWYKPPPPKYWK..",
		"..KWYYKKKKYYWK..",
		"...KWWYYYYWWK...",
		"....KKKKKKKK...."
	},
	["GUILD"] = {
		"KKKKKKKKKKKKKKKK",
		"KYYKPPPPPPPPKYYK",
		"KYKKVVVVVVVVKKYK",
		"KK.PPPPPPPPPP.KK",
		"..KPPYPPPPYPPK..",
		"..KPPYPPPPYPPK..",
		"..KPYKYPPYKYpK..",
		"..KPYKYPPYKYpK..",
		"..KPPYYYYYYppK..",
		"..KPPPYYYYpppK..",
		"...KPPPYYpppK...",
		"...KPPPYYpppK...",
		"....KPPYYppK....",
		".....KPPppK.....",
		"......KppK......",
		".......KK......."
	},
	["MORE"] = {
		".....KKKKKK.....",
		"...KKCCCCCCKK...",
		"..KCCBBBBBBCCK..",
		".KCBWWBBBBBBCCK.",
		".KCBWBBBBBBBBCK.",
		"KCCBBBBBBBBBBCCK",
		"KCBBWWBWWBWWBBCK",
		"KCBBWWBWWBWWBBCK",
		"KCBBBBBBBBBBBBCK",
		"KCCBBBBBBBBBBCCK",
		".KCBBBBBBBBBBCK.",
		".KCCBBBBBBBBCCK.",
		"..KCCBBBBBBCCK..",
		"...KKCCCCCCKK...",
		".....KCCKKKK....",
		".....KKK........"
	},
	["SHOP"] = {
		"...KKKKKKKKKK...",
		"..KYYYYYYYYYYK..",
		".KYYRRRRRRRRYYK.",
		"KYYRWWRRRRRRRYYK",
		"KYYRWRRRRRRRRYYK",
		".KYRRRRRRRRRRYK.",
		"..KYRRRRRRRRYK..",
		"...KYRRRRRRYK...",
		"....KYRRRRYK....",
		".....KYRRYK.....",
		"......KYYK......",
		".......KK......."
	},
	["GEM"] = {
		"...KKKKKKKKKK...",
		"..KCCCCCCCCCCK..",
		".KCCWWBBBBBBCCK.",
		"KCCWWBBBBBBBBCCK",
		"KCBWBBBBBBBBBBCK",
		".KCBBBBBBBBBBCK.",
		"..KCBBBBBBBBCK..",
		"...KCBBBBBBCK...",
		"....KCBBBBCK....",
		".....KCBBCK.....",
		"......KCCK......",
		".......KK......."
	},
	["COIN"] = {
		".....KKKKKK.....",
		"...KKYYYYYYKK...",
		"..KYEEEEEEEYYK..",
		".KYEEYYYYYYYyYK.",
		".KYEYYYYYYYYyyK.",
		"KYEYYYYEEYYYYyYK",
		"KYEYYYEEEEYYYyYK",
		"KYEYYEEEEEEYYyYK",
		"KYEYYYEEEEYYYyYK",
		"KYEYYYYEEYYYYyYK",
		".KYYYYYYYYYYyYK.",
		".KYYyyyyyyyyyYK.",
		"..KYYYYYYYYYYK..",
		"...KKYYYYYYKK...",
		".....KKKKKK....."
	},
	["ORB"] = {
		"......KKKK......",
		"....KKVVVVKK....",
		"...KVVPPPPVVK...",
		"..KVPPPPPPPPVK..",
		".KVPPPPEEPPPPVK.",
		".KVPPPPEEPPPPVK.",
		"KVPPPPEEEEPPPPVK",
		"KVPPEEEEEEEEPPVK",
		"KVPPEEEEEEEEPPVK",
		"KVPPPPEEEEPPPPVK",
		".KVPPPPEEPPPPVK.",
		".KVPPPPEEPPPPVK.",
		"..KVPPPPPPPPVK..",
		"...KVVPPPPVVK...",
		"....KKVVVVKK....",
		"......KKKK......"
	}
}
function v1.Draw(p4, p5, p6, p7, p8, p9, p10) -- name: Draw
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v11 = v_u_3[p5] or v_u_3.MORE
	local v12 = 0
	for _, v13 in ipairs(v11) do
		local v14 = #v13
		v12 = math.max(v12, v14)
	end
	local v15 = p8 / v12
	local v16 = p9 / #v11
	local v17 = math.min(v15, v16)
	local v18 = p6 + (p8 - v12 * v17) * 0.5
	local v19 = p7 + (p9 - #v11 * v17) * 0.5
	local v20 = Instance.new("Frame")
	v20.Name = "PixelIcon" .. p5
	v20.Size = UDim2.fromScale(1, 1)
	v20.BackgroundTransparency = 1
	v20.ZIndex = p10
	v20.Parent = p4
	for v21, v22 in ipairs(v11) do
		local v23 = 1
		while v23 <= #v22 do
			local v24 = v22:sub(v23, v23)
			local v25 = v23
			while v23 < #v22 and v22:sub(v23 + 1, v23 + 1) == v24 do
				v23 = v23 + 1
			end
			if v_u_2[v24] then
				local v26 = Instance.new("Frame")
				v26.BackgroundColor3 = Color3.fromHex(v_u_2[v24])
				v26.BorderSizePixel = 0
				local v27 = v18 + (v25 - 1) * v17
				local v28 = math.floor(v27)
				local v29 = v18 + v23 * v17
				local v30 = math.floor(v29)
				local v31 = v19 + (v21 - 1) * v17
				local v32 = math.floor(v31)
				local v33 = v19 + v21 * v17
				local v34 = math.floor(v33)
				v26.Position = UDim2.fromOffset(v28, v32)
				v26.Size = UDim2.fromOffset(v30 - v28, v34 - v32)
				v26.ZIndex = p10 + 1
				v26.Parent = v20
			end
			v23 = v23 + 1
		end
	end
	return v20
end
return v1
-- Path : ReplicatedStorage.ManhwaPixel.StudioRarityPreview
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.MenuKit)
local v_u_3 = require(script.Parent.Widgets)
local v_u_4 = v_u_3.C
local v_u_5 = require(script.Parent.ItemTile550)
local v_u_6 = {
	{ "squire", "silver_wrap_blue" },
	{ "reader", "moon_guard" },
	{ "artisan", "dawn_pendant" },
	{ "shadow", "night_mantle" },
	{ "sage", "igris_edge" }
}
local v_u_28 = {
	["Footer"] = function(p_u_7, p8, p_u_9) -- name: Footer
		-- upvalues: (copy) v_u_2, (copy) v_u_28, (copy) v_u_4, (copy) v_u_3, (copy) v_u_6, (copy) v_u_5, (copy) v_u_1
		if game:GetService("RunService"):IsStudio() then
			local v10 = p_u_7.gui:GetAttribute("ThaiText") and "STUDIO / \224\184\130\224\184\162\224\184\178\224\184\162\224\184\149\224\184\177\224\184\167\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135" or "STUDIO / SAMPLES"
			v_u_2.Button(p8, "StudioPlusPreview", v10, 20, 538, 288, 56, function()
				-- upvalues: (ref) v_u_28, (copy) p_u_7, (copy) p_u_9
				v_u_28.Open(p_u_7, p_u_9)
			end, v_u_4.line, 16)
			local v11 = v_u_3.Frame(p8, "StudioSamples", 330, 538, 620, 56, v_u_4.bg)
			for v12, v13 in ipairs(v_u_6) do
				local v14 = (v12 - 1) * 124 + 6
				v_u_3.HunterTile(v11, "SampleHunter" .. v12, v13[1], {
					["grade"] = v12
				}, v14, 1, 54, 0.7)
				v_u_5.profileGear(v11, "SampleGear" .. v12, v14 + 58, 1, 54, v_u_1.GearById[v13[2]], {
					["def"] = v13[2],
					["level"] = v12
				})
			end
		end
	end,
	["Open"] = function(p15, p16) -- name: Open
		-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_6, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5
		if game:GetService("RunService"):IsStudio() then
			local v17 = p15.gui:GetAttribute("ThaiText")
			local v18 = Enum.TextXAlignment.Center
			local v19 = v_u_2.Page(p15, v17 and "\224\184\149\224\184\177\224\184\167\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\185\131\224\184\153 STUDIO" or "STUDIO PREVIEW", 980, 536, p16)
			p15.modalPage = "studio_plus_preview"
			v_u_2.Text(v19, "ReadOnly", v17 and "\224\184\149\224\184\177\224\184\167\224\184\173\224\184\162\224\185\136\224\184\178\224\184\135\224\185\128\224\184\151\224\185\136\224\184\178\224\184\153\224\184\177\224\185\137\224\184\153    \226\128\162    \224\185\132\224\184\161\224\185\136\224\185\128\224\184\158\224\184\180\224\185\136\224\184\161\224\184\171\224\184\163\224\184\183\224\184\173\224\185\129\224\184\129\224\185\137\224\185\132\224\184\130\224\184\130\224\184\173\224\184\135\224\185\131\224\184\153\224\184\154\224\184\177\224\184\141\224\184\138\224\184\181" or "SAMPLES ONLY    /    YOUR INVENTORY IS UNCHANGED", 26, 44, 928, 38, 19, v_u_4.cyan, v18)
			for v20, v21 in ipairs(v_u_6) do
				local v22 = v21[1]
				local v23 = v21[2]
				local v24 = v_u_1.GearById[v23]
				local v25 = v_u_1.Heroes[v22]
				local v26 = v_u_3.Frame(v19, "Sample" .. v20, 25 + (v20 - 1) * 188, 91, 178, 414, v_u_4.panel:Lerp(v_u_4.bg, 0.35))
				local v27 = Color3.fromHex(v_u_1.Rarity[v25.r].color)
				v_u_2.Text(v26, "Tier", v_u_1.Rarity[v25.r].name, 4, 5, 170, 31, 17, v27, v18)
				v_u_3.HunterTile(v26, "InspectPortrait", v22, {
					["grade"] = nil,
					["awake"] = false,
					["grade"] = v20
				}, 20, 39, 138, 0.7)
				v_u_2.Text(v26, "Name", v25.name, 5, 180, 168, 38, 16, v_u_4.silver, v18)
				v_u_3.Frame(v26, "Rule", 12, 222, 154, 2, v_u_4.line)
				v_u_5.profileGear(v26, "SampleGear", 31, 238, 116, v24, {
					["def"] = v23,
					["level"] = v20
				})
				v_u_2.Text(v26, "GearName", v24.name, 5, 359, 168, 48, 15, v_u_4.silver, v18)
			end
		end
	end
}
return v_u_28
-- Path : ReplicatedStorage.ManhwaPixel.OfferPreview
local v_u_1 = require(script.Parent.Widgets)
local v_u_2 = require(script.Parent.GameData)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_1.C
local v_u_5 = Enum.TextXAlignment.Center
local function v_u_14(p6, p7, p8, p9, p10) -- name: petArt
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_4
	local v11 = v_u_2.PetDef(p7.item)
	local v12 = v11.r == 6 and v_u_1.Frame(p6, "PetPreview", p8, p9, p10, p10, v_u_4.bg) or v_u_1.PetTile(p6, p8, p9, p10, v11.r)
	if v11.r == 6 then
		v12.BackgroundTransparency = 1
	end
	local v13 = v_u_1.Icon(v12, v_u_2.Assets.Pets, 11 + v11.r, 2, 2, v12.Size.X.Offset - 4)
	v_u_1.PetForms.Apply(v13, v11, p7.item.shiny)
end
local function v_u_78(p_u_15, p_u_16, p_u_17, p_u_18, p_u_19, p20) -- name: skillPreview
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_14, (copy) v_u_1, (copy) v_u_4, (copy) v_u_78
	local v21
	if p_u_16.kind == "pet" then
		v21 = p_u_16.item
	else
		v21 = false
	end
	local v22
	if v21 then
		v22 = v_u_2.PetDef(v21)
	else
		v22 = v21
	end
	if v22 or p_u_16.kind == "fighter" and v_u_2.SealedHunter(p_u_16.id) then
		local v_u_23 = p_u_17(p_u_18)
		local v24 = Color3.fromHex(v_u_2.Rarity[p_u_16.rarity].color)
		local v_u_25 = v_u_3.Panel(v_u_23, "ListingPreview", 22, 108, 310, 422, v24)
		if v22 then
			local v26, v27, v28 = require(script.Parent.PetsMenus).SkillInfo(v22)
			v_u_14(v_u_25, p_u_16, 49, 10, 200)
			local v29 = (v21.shiny and "SHINY " or "") .. v_u_1.DivineView.title("pet", v22.id, v22.name)
			local v30 = v_u_4.silver
			v_u_3.Text(v_u_25, "PetName", v29, 9, 215, 282, 44, 22, v30, v_u_5)
			local v31 = v_u_2.Rarity[v22.r].name .. "   " .. (v21.stars or 0) .. " STARS (MAX 5)"
			v_u_3.Text(v_u_25, "PetRarity", v31, 9, 264, 282, 36, 17, v24, v_u_5)
			local v32
			if v22.starborn then
				v32 = p_u_15.hudThai and "\224\184\171\224\184\181\224\184\154\224\185\130\224\184\167\224\184\163\224\184\178\224\184\132" or "VORAKH CACHE"
			else
				v32 = v21.beast and "BEAST EGG" or "PET EGG"
			end
			local v33 = v_u_4.gold
			v_u_3.Text(v_u_25, "PetSource", v32, 9, 307, 282, 35, 18, v33, v_u_5)
			local v34 = v21.q
			if type(v34) == "number" then
				local v35 = v_u_2.Grade(v21.q)
				local v36 = v21.q * 100 + 0.5
				local v37 = "ROLL " .. v35 .. "  (" .. math.floor(v36) .. "%)"
				local v38 = v_u_4.cyan
				v_u_3.Text(v_u_25, "PetRoll", v37, 9, 354, 282, 35, 18, v38, v_u_5)
			end
			local v39 = v_u_3.Panel(v_u_23, "PetSkill", 345, 108, 575, 206, v_u_4.line)
			local v40 = v_u_4.pink
			v_u_3.Text(v39, "AbilityName", v26, 12, 9, 538, 42, 20, v40 or v_u_4.silver)
			local v41 = v_u_4.silver
			v_u_3.Text(v39, "AbilityDescription", v27, 12, 55, 538, 85, 20, v41 or v_u_4.silver)
			local v42 = v_u_4.cyan
			v_u_3.Text(v39, "PetTiming", "FIRST CAST AT 8S OF BATTLE TIME", 12, 147, 538, 36, 17, v42 or v_u_4.silver)
			local v43 = v_u_3.Panel(v_u_23, "PetPassive", 345, 324, 575, 206, v_u_4.line)
			local v44 = v_u_4.gold
			v_u_3.Text(v43, "PassiveTitle", "PASSIVE ABILITY - FOR YOUR WHOLE TEAM", 12, 10, 538, 42, 19, v44 or v_u_4.silver)
			local v45 = string.format("+%.2f%%", v_u_2.PetBoost(v21) * 100) .. " " .. v28 .. " (INCLUDING STARS / SHINY)"
			local v46 = v_u_4.green
			v_u_3.Text(v43, "PassiveValue", v45, 12, 59, 538, 62, 21, v46 or v_u_4.silver)
			local v47 = v_u_4.silver
			v_u_3.Text(v43, "PassiveHint", "ACTIVE WHILE THIS PET IS EQUIPPED", 12, 135, 538, 46, 17, v47 or v_u_4.silver)
		else
			local v48 = v_u_2.IsDivine(p_u_16.id)
			local v49 = v_u_1.DivineView.hidden("hero", p_u_16.id)
			if v48 then
				v_u_3.Text(v_u_25, "HunterTier", "DIVINE", 9, 7, 282, 47, 20, v24, v_u_5)
				p20 = false
			end
			local v_u_50 = v_u_2.Kit(p_u_16.id, p20 == true)
			for v51, v52 in ipairs(v48 and {} or { "BASE FORM", "AWAKENED" }) do
				local v_u_53 = v51 == 2
				local v_u_54 = v_u_53 == (p20 == true)
				v_u_3.Button(v_u_25, v_u_53 and "InspectAwake" or "InspectBase", v52, 7 + (v51 - 1) * 146, 7, 139, 47, function()
					-- upvalues: (copy) v_u_54, (copy) v_u_25, (ref) v_u_78, (copy) p_u_15, (copy) p_u_16, (copy) p_u_17, (copy) p_u_18, (copy) p_u_19, (copy) v_u_53
					if not v_u_54 and v_u_25.Parent then
						v_u_78(p_u_15, p_u_16, p_u_17, p_u_18, p_u_19, v_u_53)
					end
				end, v_u_54 and v_u_4.gold or v_u_4.line, 16):SetAttribute("Selected", v_u_54)
			end
			local v55 = v_u_1.AnimatedPortrait(v_u_25, p_u_16.id, 42, 60, 214, p20 == true, nil, true)
			if v_u_1.MaskLockedAwake(v55, p20, (p_u_15.p.heroes or {})[p_u_16.id]) then
				local v56 = v_u_4.gold
				v_u_3.Text(v_u_25, "LockedArt", "LOCKED", 9, 142, 282, 35, 20, v56, v_u_5).ZIndex = v55.ZIndex + 1
			end
			local v57 = v_u_1.DivineView.title("hero", p_u_16.id, p20 and v_u_50.awakenName or v_u_50.name)
			local v58 = v_u_4.silver
			v_u_3.Text(v_u_25, "HunterName", v57, 9, 277, 282, 48, 20, v58, v_u_5)
			local v59 = p_u_16.bagCount and "SEALED IN BAG x" .. p_u_16.bagCount or p_u_16.detail
			v_u_3.Text(v_u_25, "SealedStatus", v59, 9, 368, 282, 36, 16, v24, v_u_5)
			if v49 then
				local v60 = v_u_3.Panel(v_u_23, "HiddenDivine", 345, 108, 575, 422, v_u_4.line)
				v_u_3.Text(v60, "HunterTier", "DIVINE / ???", 16, 72, 530, 68, 26, v24, v_u_5)
				v_u_3.Text(v60, "RevealHint", "RECEIVE THIS SEALED DIVINE TO SEE THE HUNTER AND SKILLS", 16, 150, 530, 132, 21, v_u_4.silver, v_u_5)
				v_u_3.Text(v60, "TransferInfo", "SEALED HUNTER / USE IN BAG > FIGHTERS TO BIND IT. NO LEVELS OR GEAR TRANSFER.", 16, 298, 530, 96, 17, v_u_4.cyan, v_u_5)
				v_u_3.Button(v_u_23, "SkillsBack", p_u_19, 22, 543, 310, 50, p_u_18, v_u_4.blue, 18)
				return
			end
			v_u_1.Icon(v_u_25, v_u_2.Assets.Badges, v_u_2.RoleIcons[v_u_50.role], 8, 331, 29)
			v_u_3.Text(v_u_25, "HunterRole", v_u_50.role:upper(), 42, 331, 99, 30, 16, v_u_4.cyan, v_u_5)
			v_u_1.Icon(v_u_25, v_u_2.Assets.Badges, v_u_2.ElementIcons[v_u_50.element], 151, 331, 29)
			v_u_3.Text(v_u_25, "HunterElement", v_u_50.element:upper(), 183, 331, 107, 30, 16, v_u_4.green, v_u_5)
			local function v76(p61, p62, p63, p64, p65, p66, p67) -- name: block
				-- upvalues: (ref) v_u_3, (copy) v_u_23, (ref) v_u_4, (copy) v_u_50
				local v68 = v_u_3.Panel(v_u_23, p61 .. "Panel", 345, p62, 575, p63, v_u_4.line)
				if p61 == "Passive" then
					require(script.Parent.HunterPassiveView).Mount(v68, v_u_50, 10, 2, 539, p63 - 18)
				else
					local v69 = p61 .. "Title"
					v_u_3.Text(v68, v69, p64, 12, 3, 538, 30, 19, p67 or v_u_4.silver)
					if p65 then
						local v70 = p61 .. "Type"
						local v71 = v_u_4.green
						v_u_3.Text(v68, v70, p65, 12, 33, 538, 24, 16, v71 or v_u_4.silver)
					end
					local v72 = p65 and 58 or 35
					local v73 = p61 .. "Text"
					local v74 = p63 - v72 - 15
					local v75 = v_u_4.silver
					v_u_3.Text(v68, v73, p66, 12, v72, 538, v74, 17, v75 or v_u_4.silver)
				end
			end
			v76("Attack", 108, 131, "ATTACK", v_u_50.attackType, v_u_50.attackText, v_u_4.cyan)
			v76("Special", 247, 140, "SPECIAL / " .. v_u_50.special:upper(), v_u_50.ultInfo, v_u_50.specialText, v_u_4.gold)
			local _ = "PASSIVE / " .. v_u_50.passive:upper()
			local _ = v_u_50.passiveText
			local _ = v_u_4.orange
			local v77 = v_u_3.Panel(v_u_23, "PassivePanel", 345, 395, 575, 135, v_u_4.line)
			require(script.Parent.HunterPassiveView).Mount(v77, v_u_50, 10, 2, 539, 117)
		end
		v_u_3.Button(v_u_23, "SkillsBack", p_u_19, 22, 543, 310, 50, p_u_18, v_u_4.blue, 18)
		if not (v21 or v_u_2.IsDivine(p_u_16.id)) then
			v_u_3.Text(v_u_23, "PreviewWarning", "FORM PREVIEW ONLY / AWAKENING IS NOT INCLUDED", 345, 543, 575, 50, 17, v_u_4.gold, v_u_5)
		end
	else
		p_u_15:Toast("SKILL DETAILS UNAVAILABLE", true)
	end
end
local v123 = {
	["gear"] = {
		["id"] = "InspectGear",
		["title"] = "INSPECT GEAR",
		["show"] = nil,
		["show"] = function(p79, p80, p81, p82, p83) -- name: gearDetails
			-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_4
			local v84 = p80.item
			local v85
			if v84 then
				v85 = v_u_2.GearById[v84.def]
			else
				v85 = v84
			end
			if v85 then
				local v86 = p81(p82)
				local _, v87 = v_u_3.GearTier(p80)
				local v88 = v_u_3.Panel(v86, "ListingGear", 22, 108, 432, 422, v87)
				v_u_1.GearArt(v88, v85, 12, 10, 100, v84)
				local v89 = v_u_1.DivineView.offer(p80)
				v_u_3.Text(v88, "ItemName", v89, 125, 12, 285, 46, 23, v87 or v_u_4.silver)
				v_u_3.GearTags(v88, p80, 124, 63, 286, 36, 17)
				local v90 = v_u_1.Scroll(v88, 10, 120, 412, 284, 284)
				v90.Name = "AuctionGearStats"
				local v91 = v_u_1.GearRollRows(v90, v85, v84, 396, nil, false, true)
				local v92 = v91 + 10
				local v93 = v_u_4.cyan
				v_u_3.Text(v90, "GearSourceHeading", "FOUND IN", 6, v92, 383, 28, 17, v93 or v_u_4.silver)
				local v94 = v_u_2.GearSource(v85)
				local v95 = v91 + 40
				local v96 = v_u_4.silver
				v_u_3.Text(v90, "GearSource", v94, 6, v95, 383, 52, 17, v96 or v_u_4.silver)
				local v97 = UDim2.fromOffset
				local v98 = v91 + 99
				v90.CanvasSize = v97(0, (math.max(284, v98)))
				local v99 = v_u_3.Panel(v86, "ListingEffects", 466, 108, 454, 422, v_u_4.line)
				local v_u_100 = v_u_1.Scroll(v99, 10, 10, 434, 400, 400)
				v_u_100.Name = "AuctionGearEffects"
				local v_u_101 = 0
				local function v115(p102, p103, p104, p105) -- name: effect
					-- upvalues: (ref) v_u_101, (ref) v_u_1, (copy) v_u_100, (ref) v_u_4, (ref) v_u_3
					if v_u_101 > 0 then
						v_u_1.Frame(v_u_100, p102 .. "Rule", 5, v_u_101, 407, 2, v_u_4.line)
						v_u_101 = v_u_101 + 10
					end
					local v106 = v_u_100
					local v107 = v_u_101
					v_u_3.Text(v106, p102, p103, 5, v107, 406, 34, 20, p105 or v_u_4.silver)
					v_u_101 = v_u_101 + 36
					if p104 then
						local v108 = #p104 / 34
						local v109 = math.ceil(v108) * 24 + 8
						local v110 = math.max(38, v109)
						local v111 = v_u_100
						local v112 = p102 .. "Help"
						local v113 = v_u_101
						local v114 = v_u_4.silver
						v_u_3.Text(v111, v112, p104, 5, v113, 406, v110, 18, v114 or v_u_4.silver).TextYAlignment = Enum.TextYAlignment.Top
						v_u_101 = v_u_101 + v110
					end
					v_u_101 = v_u_101 + 9
				end
				local v116 = v_u_2.GearPassiveText(v85)
				v115("Passive", v85.passive and "PASSIVE / " .. v85.passive or (v116 and "PASSIVE" or "NO PASSIVE"), v116, v_u_4.gold)
				if v85.ability then
					v115("Active", "ACTIVE / " .. v85.ability, v_u_2.GearActiveText(v85) .. "  Ready " .. v85.first .. "s, cooldown " .. v85.cd .. "s.", v_u_4.cyan)
				else
					local v117 = v_u_4.muted
					if v_u_101 > 0 then
						v_u_1.Frame(v_u_100, "ActiveRule", 5, v_u_101, 407, 2, v_u_4.line)
						v_u_101 = v_u_101 + 10
					end
					local v118 = v_u_101
					v_u_3.Text(v_u_100, "Active", "NO ACTIVE SKILL", 5, v118, 406, 34, 20, v117 or v_u_4.silver)
					v_u_101 = v_u_101 + 36
					v_u_101 = v_u_101 + 9
				end
				if v85.set then
					v115("Set", string.upper(v85.set) .. " SET / NEEDS TWO", v85.set == "night" and "+15% ATK / +3% LIFESTEAL" or "+8% HP / +5% SPECIAL", v_u_4.green)
				else
					local v119 = v_u_4.muted
					if v_u_101 > 0 then
						v_u_1.Frame(v_u_100, "SetRule", 5, v_u_101, 407, 2, v_u_4.line)
						v_u_101 = v_u_101 + 10
					end
					local v120 = v_u_101
					v_u_3.Text(v_u_100, "Set", "NO SET BONUS", 5, v120, 406, 34, 20, v119 or v_u_4.silver)
					v_u_101 = v_u_101 + 36
					v_u_101 = v_u_101 + 9
				end
				local v121 = UDim2.fromOffset
				local v122 = v_u_101 + 5
				v_u_100.CanvasSize = v121(0, (math.max(400, v122)))
				v_u_3.Button(v86, "GearInspectBack", p83, 266, 543, 412, 50, p82, v_u_4.blue, 19)
			else
				p79:Toast("GEAR DATA UNAVAILABLE", true)
			end
		end
	},
	["pet"] = {
		["id"] = "InspectPet",
		["title"] = "VIEW SKILLS",
		["show"] = nil,
		["show"] = v_u_78
	},
	["fighter"] = {
		["id"] = "InspectHunter",
		["title"] = "VIEW SKILLS",
		["show"] = nil,
		["show"] = v_u_78
	}
}
return v123
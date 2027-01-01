-- Path : ReplicatedStorage.ManhwaPixel.GearStorageView
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = require(script.Parent.Widgets)
local v_u_3 = require(script.Parent.MenuKit)
local v_u_4 = v_u_2.C
local v_u_5 = require(script.Parent.ItemTile550)
local v6 = {}
local function v_u_14(p7, p8, p9) -- name: trackSpace
	-- upvalues: (copy) v_u_1
	local v10 = p7.overlay
	v10:SetAttribute("StorageBag", p8)
	v10:SetAttribute("StorageUsed", p9)
	v10:SetAttribute("StorageLimit", v_u_1.GearCapacity(p7.p))
	local v11 = "StoragePending"
	local v12 = p7.p
	local v13 = v12.entitlements
	if v13 then
		if v12.entitlements.bag == nil then
			v13 = not v_u_1.HasPass(v12, "bag")
		else
			v13 = false
		end
	end
	v10:SetAttribute(v11, v13 and true or false)
end
local function v_u_30(p15, p16, p17, p18, p19, p20, p21, p22) -- name: text
	-- upvalues: (copy) v_u_2
	local v23 = v_u_2.Text(p15, p16, p17, p18, p19, p20, p21, p22)
	local v24 = p15:FindFirstAncestorOfClass("ScreenGui")
	if v24 then
		v24 = v24.AbsoluteSize.Y < 550
	end
	v23.TextScaled = true
	v23.TextWrapped = p20 >= 34
	local v25 = Instance.new("UITextSizeConstraint")
	v25.MinTextSize = 1
	if not v24 then
		v29 = p21 * 1.16
		v28 = math.ceil(v29)
		v25.MaxTextSize = v28
		v25.Parent = v23
		return v23
	end
	local v26 = p21 * 1.72
	local v27 = math.ceil(v26)
	local v28 = math.min(35, v27)
	if v28 then
		v25.MaxTextSize = v28
		v25.Parent = v23
		return v23
	end
	local v29 = p21 * 1.16
	v28 = math.ceil(v29)
	v25.MaxTextSize = v28
	v25.Parent = v23
	return v23
end
local function v_u_65(p_u_31, p32, p33, p34, p35, p36) -- name: page
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
	local v37 = p_u_31:UseCompactLayout()
	local v38, v39
	if v37 then
		local v40, v41
		v40, v38, v41 = p_u_31:MobileModal(p32)
		local v42 = p35 and (v41 - 32) / 2 or v41 - 24
		local v43 = "< " .. p34
		local v44 = v_u_4.blue
		local v45, _ = v_u_2.Button(v40, v43, 12, 102, v42, 56, p33, v44, "StorageBack")
		v45.TextSize = 18
		if p35 then
			local v46 = 20 + v42
			local v47 = v_u_4.green
			local v48, _ = v_u_2.Button(v40, p36 or "CLAIM ALL", v46, 102, v42, 56, p35, v47, "ClaimAllStoredGear")
			v48.TextSize = 18
		end
		v39 = v41 - 32
	else
		local v49 = p_u_31:ReferenceModal(p32, 1080, 620, p33)
		local v50, v51 = v_u_1.GearCounts(p_u_31.p)
		local v52 = v_u_1.GearCapacity(p_u_31.p) - v50
		local v53 = math.max(0, v52)
		v_u_3.Button(v49, "StorageBack", "< " .. p34, 26, 50, 216, 54, p33, v_u_4.blue, 17)
		local v54 = v_u_3.Text
		local v55 = "GearSpace"
		local v56 = "BAG "
		local v57 = " / "
		local v58 = p_u_31.p
		local v59 = v58.entitlements
		if v59 then
			if v58.entitlements.bag == nil then
				v59 = not v_u_1.HasPass(v58, "bag")
			else
				v59 = false
			end
		end
		local v60 = v59 and "..." or v_u_1.GearCapacity(p_u_31.p)
		local v61 = "     FREE "
		local v62 = p_u_31.p
		local v63 = v62.entitlements
		if v63 then
			if v62.entitlements.bag == nil then
				v63 = not v_u_1.HasPass(v62, "bag")
			else
				v63 = false
			end
		end
		v54(v49, v55, v56 .. v50 .. v57 .. v60 .. v61 .. (v63 and "..." or v53), 256, 49, 492, 55, 19, v_u_4.cyan, Enum.TextXAlignment.Center)
		if p35 and v51 > 0 then
			v_u_3.Button(v49, "ClaimAllStoredGear", v53 == 0 and "MAKE SPACE" or (p36 or "CLAIM " .. math.min(v51, v53)), 772, 50, 282, 54, v53 == 0 and (function()
				-- upvalues: (copy) p_u_31
				p_u_31:Gear()
			end or p35) or p35, v53 == 0 and v_u_4.orange or v_u_4.green, 18)
		end
		local v64 = v_u_3.Panel(v49, "StorageWell", 22, 116, 1036, 482, v_u_4.line)
		v64.Parent.BackgroundColor3 = v_u_4.bg
		v38 = v_u_2.Scroll(v64, 14, 10, 1012, 458, 458)
		v39 = 992
	end
	if p35 and p_u_31.overlay then
		require(script.Parent.LootNotices).Bind(p_u_31, p_u_31.overlay:FindFirstChild("ClaimAllStoredGear", true), "storageReady", 22, -11, 9)
	end
	return v38, v39, v37
end
function v6.Attach(p66) -- name: Attach
	-- upvalues: (copy) v_u_1, (copy) v_u_14, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_65, (copy) v_u_30
	function p66.GearStorage(p_u_67, p_u_68, p_u_69) -- name: GearStorage
		-- upvalues: (ref) v_u_1, (ref) v_u_14, (ref) v_u_2, (ref) v_u_3, (ref) v_u_4, (ref) v_u_5
		local v70, v71 = v_u_1.GearCounts(p_u_67.p)
		local v72 = v_u_1.GearCapacity(p_u_67.p)
		local v73 = v72 - v70
		local v_u_74 = math.max(0, v73)
		local v_u_75 = p_u_67.gui:GetAttribute("ThaiText")
		local v_u_76
		if v_u_75 then
			v_u_76 = game:GetService("LocalizationService").ManhwaPixelTranslations:GetTranslator("th-th")
		else
			v_u_76 = v_u_75
		end
		local v_u_77 = Enum.TextXAlignment.Center
		local v_u_78 = Enum.TextXAlignment.Right
		local function v79() -- name: back
			-- upvalues: (copy) p_u_67
			p_u_67:Gear()
		end
		local v80 = p_u_67:ReferenceModal("GEAR STORAGE", 1308, 626)
		p_u_67.modalPage = "gear_storage"
		local v_u_81 = p_u_67.overlay
		v_u_14(p_u_67, v70, v71)
		function p_u_67.nativeReflow()
			-- upvalues: (copy) p_u_67, (copy) p_u_68, (copy) p_u_69
			p_u_67:GearStorage(p_u_68, p_u_69)
		end
		local v82 = v_u_2.MenuSteps(p_u_67)
		if v82() then
			local v83 = p_u_67.p
			local v84 = v83.entitlements
			if v84 then
				if v83.entitlements.bag == nil then
					v84 = not v_u_1.HasPass(v83, "bag")
				else
					v84 = false
				end
			end
			local v85 = v80.TitleRibbon:FindFirstChildWhichIsA("TextLabel", true)
			if v85 then
				v85.AutoLocalize = false
				v85.Text = v_u_75 and "\224\184\132\224\184\165\224\184\177\224\184\135\224\184\170\224\184\179\224\184\163\224\184\173\224\184\135\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "GEAR STORAGE"
			end
			local v_u_86 = p_u_67.gui.AbsoluteSize.Y < 550
			local v_u_87 = Color3.fromHex("081126")
			local v_u_88 = Color3.fromHex("C0D5EF")
			local v_u_89 = Color3.fromHex("7BE3FF")
			local v_u_90 = Color3.fromHex("6FF3BF")
			local function v_u_104(p91, p92, p93, p94, p95, p96, p97, p98, p99, p100) -- name: label
				-- upvalues: (ref) v_u_3, (copy) v_u_86, (copy) v_u_75
				local v101 = v_u_3.Text
				local v102 = p98 * (v_u_86 and 1.26 or 1) * (v_u_75 and p93:find("[\224][\184-\185]") and 1.22 or 1)
				local v103 = v101(p91, p92, p93, p94, p95, p96, p97, math.ceil(v102), p99, p100)
				v103.AutoLocalize = false
				v103.TextScaled = true
				return v103
			end
			local v105 = v_u_75 and "< \224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140" or "< GEAR"
			local v106 = v_u_4.blue
			local v107 = v_u_3.Button
			local v108 = "StorageBack"
			local v109 = 24
			local v110 = 50
			local v111 = 202
			local v112 = 62
			local v113
			if v_u_86 then
				v113 = v_u_75 and 31 or 23
			else
				v113 = v_u_75 and 24 or 20
			end
			local v114 = v107(v80, v108, v105, v109, v110, v111, v112, v79, v106, v113)
			v114.AutoLocalize = false
			v114.TextScaled = true
			v80.StorageBack.Name = "NavBack"
			local v_u_115 = v_u_2.Frame(v80, "Capacity", 238, 50, 754, 62, v_u_87)
			local function v122(p116, p117, p118, p119, p120, p121) -- name: meter
				-- upvalues: (ref) v_u_2, (copy) v_u_115, (copy) v_u_104, (copy) v_u_88, (copy) v_u_77
				if p117 > 0 then
					v_u_2.Frame(v_u_115, p116 .. "Divider", p117, 12, 3, 38, Color3.fromHex("384F72"))
				end
				v_u_104(v_u_115, p116 .. "Label", p119, p117 + 9, 6, p118 * 0.39, 50, 16, v_u_88, v_u_77)
				v_u_104(v_u_115, p116, p120, p117 + p118 * 0.435, 6, p118 * 0.53, 50, 19, p121, v_u_77)
			end
			local v123 = v71 .. "/" .. v_u_1.GearStorageLimit
			v_u_104(v_u_115, "StoredCountLabel", v_u_75 and "\224\185\131\224\184\153\224\184\132\224\184\165\224\184\177\224\184\135" or "VAULT", 9, 6, 106.47, 50, 16, v_u_88, v_u_77)
			v_u_104(v_u_115, "StoredCount", v123, 118.755, 6, 144.69, 50, 19, v_u_89, v_u_77)
			v122("GearSpace", 273, 282, v_u_75 and "\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178" or "BAG", v70 .. "/" .. (v84 and "..." or v72), v_u_4.silver)
			v122("FreeCount", 555, 199, v_u_75 and "\224\184\167\224\185\136\224\184\178\224\184\135" or "FREE", v84 and "..." or tostring(v_u_74), v_u_74 > 0 and v_u_90 and v_u_90 or Color3.fromHex("FFA56A"))
			local v_u_124 = require(script.Parent.LootNotices)
			if v71 > 0 then
				local v125 = math.min(v71, v_u_74)
				local v126 = v_u_74 == 0 and (v_u_75 and "\224\185\128\224\184\132\224\184\165\224\184\181\224\184\162\224\184\163\224\185\140\224\184\158\224\184\183\224\185\137\224\184\153\224\184\151\224\184\181\224\185\136" or "MAKE SPACE") or (v125 < v71 and (v_u_75 and "\224\184\163\224\184\177\224\184\154\224\184\138\224\184\180\224\185\137\224\184\153\224\185\128\224\184\129\224\185\136\224\184\178\224\184\170\224\184\184\224\184\148 " or "CLAIM OLDEST x") .. v125 or (v_u_75 and "\224\184\163\224\184\177\224\184\154\224\184\151\224\184\177\224\185\137\224\184\135\224\184\171\224\184\161\224\184\148" or "CLAIM ALL"))
				local function v127() -- name: collect
					-- upvalues: (copy) v_u_74, (copy) p_u_67
					if v_u_74 == 0 then
						p_u_67:Gear()
					else
						p_u_67:Request("ClaimStoredGear", {
							["all"] = true
						}, function()
							-- upvalues: (ref) p_u_67
							p_u_67:GearStorage()
						end)
					end
				end
				local v128 = v_u_74 == 0 and v_u_4.orange or v_u_4.green
				local v129 = v_u_3.Button
				local v130 = "ClaimAllStoredGear"
				local v131 = 1004
				local v132 = 50
				local v133 = 280
				local v134 = 62
				local v135
				if v_u_86 then
					v135 = v_u_75 and 31 or 23
				else
					v135 = v_u_75 and 24 or 20
				end
				local v136 = v129(v80, v130, v126, v131, v132, v133, v134, v127, v128, v135)
				v136.AutoLocalize = false
				v136.TextScaled = true
				v_u_124.Bind(p_u_67, v80:FindFirstChild("ClaimAllStoredGear", true), "storageReady", 22, -13, 12)
			else
				local v137 = v_u_75 and "\224\184\173\224\184\177\224\184\149\224\184\163\224\184\178\224\184\148\224\184\163\224\184\173\224\184\155" or "DROP RATES"
				local function v138()
					-- upvalues: (copy) p_u_67
					p_u_67:DropRates(nil, function()
						-- upvalues: (ref) p_u_67
						p_u_67:GearStorage()
					end)
				end
				local v139 = v_u_4.blue
				local v140 = v_u_3.Button
				local v141 = "ViewStorageRates"
				local v142 = 1004
				local v143 = 50
				local v144 = 280
				local v145 = 62
				local v146
				if v_u_86 then
					v146 = v_u_75 and 31 or 23
				else
					v146 = v_u_75 and 24 or 20
				end
				local v147 = v140(v80, v141, v137, v142, v143, v144, v145, v138, v139, v146)
				v147.AutoLocalize = false
				v147.TextScaled = true
			end
			if v82() then
				local v_u_148 = {}
				for v149, v150 in pairs(p_u_67.p.gearStorage or {}) do
					local v151 = v_u_1.GearById[v150.def]
					local v152 = {
						["uid"] = v149,
						["gear"] = v150,
						["def"] = v151,
						["rank"] = v_u_1.GearOrder(v151),
						["num"] = tonumber(v149:match("%d+")) or 0
					}
					table.insert(v_u_148, v152)
				end
				table.sort(v_u_148, function(p153, p154)
					-- upvalues: (copy) p_u_69
					if p_u_69 and not p153.def.ud1Gear ~= not p154.def.ud1Gear then
						return p154.def.ud1Gear == nil
					elseif p153.rank == p154.rank then
						return p153.num < p154.num
					else
						return p153.rank > p154.rank
					end
				end)
				local v155 = v_u_2.Frame(v80, "StorageWell", 24, 126, 1260, 438, v_u_87)
				local v156 = #v_u_148 / 3
				local v157 = math.ceil(v156) * 144 - 12
				local v158 = math.max(420, v157)
				local v_u_159 = v_u_2.Scroll(v155, 9, 9, 1244, 420, v158)
				v_u_159.ScrollBarImageColor3 = Color3.fromHex("709ED7")
				v_u_159.ScrollBarThickness = 6
				v_u_159.ElasticBehavior = Enum.ElasticBehavior.Never
				v_u_159.ScrollingDirection = Enum.ScrollingDirection.Y
				local v_u_160 = {
					["COMMON"] = "\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155",
					["UNCOMMON"] = "\224\184\158\224\184\180\224\185\128\224\184\168\224\184\169",
					["RARE"] = "\224\184\171\224\184\178\224\184\162\224\184\178\224\184\129",
					["EPIC"] = "\224\184\173\224\184\181\224\184\158\224\184\180\224\184\129",
					["LEGENDARY"] = "\224\184\149\224\184\179\224\184\153\224\184\178\224\184\153",
					["MYTHIC"] = "\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129",
					["SECRET"] = "\224\184\139\224\184\181\224\185\128\224\184\132\224\184\163\224\185\135\224\184\149"
				}
				local v_u_161 = {}
				local function v164(p162) -- name: release
					-- upvalues: (copy) v_u_161
					local v163 = v_u_161[p162]
					if v163 then
						v_u_161[p162] = nil
						v163:Destroy()
					end
				end
				local function v188(p165) -- name: mount
					-- upvalues: (copy) v_u_148, (ref) v_u_1, (ref) v_u_5, (copy) v_u_159, (copy) p_u_67, (copy) v_u_81, (copy) v_u_161, (copy) v_u_124, (copy) v_u_75, (copy) v_u_76, (copy) v_u_104, (ref) v_u_4, (copy) v_u_160, (copy) v_u_89, (copy) v_u_78, (ref) v_u_2, (copy) v_u_87, (copy) v_u_88, (copy) v_u_77, (copy) v_u_90
					local v166 = v_u_148[p165]
					local v_u_167 = v166.uid
					local v168 = v166.gear
					local v169 = v166.def
					local v170 = v_u_1.GearTier(v169)
					local v171 = Color3.fromHex(v170.color)
					local v172 = (p165 - 1) % 3 * 415
					local v173 = (p165 - 1) / 3
					local v174 = math.floor(v173) * 144
					local v179, v180 = v_u_5.mount(v_u_159, "StoredGear_" .. v_u_167, v172, v174, 403, 132, v171, v169.r, true, function()
						-- upvalues: (ref) p_u_67, (ref) v_u_81, (copy) v_u_167, (ref) v_u_159
						if p_u_67.overlay == v_u_81 then
							local v175 = p_u_67
							local v176 = v_u_167
							local v177 = v_u_159.CanvasPosition.Y
							local v178 = v_u_159.AbsoluteWindowSize.Y
							v175:StoredGear(v176, v177 / math.max(1, v178) * 420 / 144)
						end
					end)
					v_u_161[p165] = v180
					v_u_124.Bind(p_u_67, v179, "gear_" .. v_u_167, 19, -10, 10)
					v_u_5.gear(v179, v169, 2, 8, 104, v168)
					v_u_104(v179, "ItemName", v_u_75 and v_u_76:Translate(v179, v169.name) or v169.name, 108, 3, 262, 40, 21, v_u_4.silver)
					local v181 = v_u_104
					local v182 = "Tier"
					local v183 = v170.name
					local v184 = v_u_160[v170.name]
					if v_u_75 then
						v183 = v184 or v183
					end
					v181(v179, v182, v183, 112, 43, 190, 31, 17, v171:Lerp(v_u_4.silver, 0.34))
					v_u_104(v179, "Level", "+" .. v168.level, 305, 43, 68, 31, 17, v_u_89, v_u_78)
					local v185 = v_u_2.Frame(v179, "Roll", 109, 80, 271, 34, v_u_87)
					v_u_104(v185, "Grade", (v_u_75 and "\224\185\128\224\184\129\224\184\163\224\184\148 " or "GRADE ") .. v_u_1.Grade(v168.q), 6, 0, 144, 34, 16, v_u_88, v_u_77)
					v_u_2.Frame(v185, "Rule", 154, 6, 2, 22, Color3.fromHex("3A5376"))
					local v186 = v_u_104
					local v187 = v168.q * 100
					v186(v185, "Quality", math.floor(v187) .. "%", 161, 0, 104, 34, 17, v_u_90, v_u_77)
				end
				if #v_u_148 == 0 then
					v_u_2.Icon(v_u_159, v_u_1.Assets.Icons, 2, 554, 43, 124)
					v_u_104(v_u_159, "EmptyTitle", v_u_75 and "\224\184\132\224\184\165\224\184\177\224\184\135\224\184\170\224\184\179\224\184\163\224\184\173\224\184\135\224\184\167\224\185\136\224\184\178\224\184\135\224\184\173\224\184\162\224\184\185\224\185\136" or "STORAGE IS EMPTY", 21, 185, 1190, 50, 25, v_u_4.silver, v_u_77)
					v_u_104(v_u_159, "EmptyHint", v_u_75 and "\224\185\128\224\184\161\224\184\183\224\185\136\224\184\173\224\184\129\224\184\163\224\184\176\224\185\128\224\184\155\224\185\139\224\184\178\224\185\128\224\184\149\224\185\135\224\184\161 \224\184\130\224\184\173\224\184\135\224\184\148\224\184\163\224\184\173\224\184\155\224\184\151\224\184\177\224\185\136\224\184\167\224\185\132\224\184\155\224\184\136\224\184\176\224\185\128\224\184\155\224\184\165\224\184\181\224\185\136\224\184\162\224\184\153\224\185\128\224\184\155\224\185\135\224\184\153\224\185\128\224\184\158\224\184\138\224\184\163" or "FULL BAG? ORDINARY DROPS BECOME GEMS.", 21, 250, 1190, 46, 18, v_u_88, v_u_77)
					v_u_104(v_u_159, "EmptyKept", v_u_75 and "\224\184\130\224\184\173\224\184\135\224\184\151\224\184\181\224\185\136\224\185\132\224\184\148\224\185\137\224\184\163\224\184\177\224\184\154\224\184\129\224\184\178\224\184\163\224\184\155\224\185\137\224\184\173\224\184\135\224\184\129\224\184\177\224\184\153\224\185\129\224\184\165\224\184\176\224\184\161\224\184\180\224\184\152\224\184\180\224\184\129\224\184\151\224\184\181\224\185\136\224\185\128\224\184\129\224\185\135\224\184\154\224\185\132\224\184\167\224\185\137\224\184\136\224\184\176\224\184\173\224\184\162\224\184\185\224\185\136\224\184\151\224\184\181\224\185\136\224\184\153\224\184\181\224\185\136" or "PROTECTED DROPS AND KEPT MYTHICS WAIT HERE.", 21, 298, 1190, 46, 18, v_u_89, v_u_77)
				else
					local v189 = tonumber(p_u_68) or 0
					local v190 = (v158 - 420) / 144
					local v191 = math.clamp(v189, 0, v190)
					if v191 > 0 then
						local v192 = Vector2.new
						local v193 = v191 * 144 / 420 * v_u_159.AbsoluteWindowSize.Y
						v_u_159.CanvasPosition = v192(0, (math.round(v193)))
					end
					v_u_2.MountRows(v_u_159, #v_u_148, 3, 144, v188, "nextFrame", v164, 1)
					v_u_104(v80, "TapHint", v_u_75 and "\224\185\129\224\184\149\224\184\176\224\184\173\224\184\184\224\184\155\224\184\129\224\184\163\224\184\147\224\185\140\224\185\128\224\184\158\224\184\183\224\185\136\224\184\173\224\184\148\224\184\185\224\184\163\224\184\178\224\184\162\224\184\165\224\184\176\224\185\128\224\184\173\224\184\181\224\184\162\224\184\148" or "TAP AN ITEM FOR DETAILS", 28, 570, 514, 40, 17, v_u_89)
				end
				v_u_104(v80, "SafeStorage", v_u_75 and "\224\185\128\224\184\129\224\185\135\224\184\154\224\185\128\224\184\165\224\185\128\224\184\167\224\184\165\224\185\129\224\184\165\224\184\176\224\184\132\224\185\136\224\184\178\224\184\170\224\184\184\224\185\136\224\184\161\224\185\128\224\184\148\224\184\180\224\184\161  /  \224\185\132\224\184\161\224\185\136\224\184\161\224\184\181\224\184\167\224\184\177\224\184\153\224\184\171\224\184\161\224\184\148\224\184\173\224\184\178\224\184\162\224\184\184" or "LEVEL AND ROLL SAVED  /  NO EXPIRY", 548, 570, 730, 40, 17, v_u_88, v_u_78)
				function p_u_67.nativeReflow()
					-- upvalues: (copy) p_u_67, (copy) v_u_159
					local v194 = p_u_67
					local v195 = v_u_159.CanvasPosition.Y
					local v196 = v_u_159.AbsoluteWindowSize.Y
					v194:GearStorage(v195 / math.max(1, v196) * 420 / 144)
				end
			end
		else
			return
		end
	end
	function p66.StoredGear(p_u_197, p_u_198, p_u_199) -- name: StoredGear
		-- upvalues: (ref) v_u_1, (ref) v_u_65, (ref) v_u_14, (ref) v_u_2, (ref) v_u_5, (ref) v_u_30, (ref) v_u_4
		require(script.Parent.LootNotices).Open(p_u_197, "gear_" .. p_u_198)
		local v200 = (p_u_197.p.gearStorage or {})[p_u_198]
		if v200 then
			local v201 = v_u_1.GearById[v200.def]
			local v_u_202 = v_u_1.GearCounts(p_u_197.p)
			local function v203() -- name: claim
				-- upvalues: (copy) v_u_202, (ref) v_u_1, (copy) p_u_197, (copy) p_u_198
				if v_u_202 >= v_u_1.GearCapacity(p_u_197.p) then
					p_u_197:Gear()
				else
					p_u_197:Request("ClaimStoredGear", {
						["uid"] = p_u_198
					}, function()
						-- upvalues: (ref) p_u_197, (ref) p_u_198
						p_u_197:GearDetail(p_u_198)
					end)
				end
			end
			local v204, v205 = v_u_65(p_u_197, "STORED / " .. v201.name, function()
				-- upvalues: (copy) p_u_197, (copy) p_u_199
				p_u_197:GearStorage(p_u_199)
			end, "STORAGE", v203, v_u_202 < v_u_1.GearCapacity(p_u_197.p) and "CLAIM GEAR" or "MAKE SPACE")
			p_u_197.modalPage = "stored_gear"
			v_u_14(p_u_197, v_u_1.GearCounts(p_u_197.p))
			function p_u_197.nativeReflow()
				-- upvalues: (copy) p_u_197, (copy) p_u_198, (copy) p_u_199
				p_u_197:StoredGear(p_u_198, p_u_199)
			end
			if v_u_2.MenuSteps(p_u_197)() then
				local v206 = v_u_5.mount(v204, "StoredGearIcon", 3, 5, 144, 144, Color3.fromHex(v_u_1.GearTier(v201).color), v201.r, true)
				v_u_5.gear(v206, v201, 0, 0, 132, v200)
				v_u_30(v204, v201.name .. " +" .. v200.level, 170, 4, v205 - 185, 55, 23, v_u_4.silver)
				v_u_30(v204, v_u_1.GearTier(v201).name .. " / GRADE " .. v_u_1.Grade(v200.q), 170, 66, v205 - 185, 46, 18, v_u_4.gold)
				v_u_30(v204, "EXACT ROLL SAVED / CLAIM TO EQUIP", 170, 118, v205 - 185, 57, 17, v_u_4.cyan)
				v_u_30(v204, v_u_2.Stats(v_u_2.EquippedStats(v200)), 5, 190, v205 - 20, 100, 19, v_u_4.silver)
				v_u_30(v204, "PASSIVE / " .. (v201.passive or "NONE"), 5, 304, v205 - 20, 38, 20, v_u_4.purple)
				v_u_30(v204, v_u_1.GearPassiveText(v201) or "No additional passive.", 5, 350, v205 - 20, 100, 18, v_u_4.silver)
				if v201.ability then
					v_u_30(v204, "ACTIVE / " .. v201.ability .. "\n" .. (v_u_1.GearActiveText(v201) or ""), 5, 463, v205 - 20, 111, 18, v_u_4.cyan)
				end
				local v207 = v201.ability and 590 or 463
				local v208 = v_u_202 < v_u_1.GearCapacity(p_u_197.p) and "CLAIM THIS GEAR" or "BAG FULL / MAKE SPACE"
				local v209 = v_u_202 < v_u_1.GearCapacity(p_u_197.p) and v_u_4.green or v_u_4.orange
				local v210, _ = v_u_2.Button(v204, v208, 0, v207, v205, 56, v203, v209, "ClaimStoredGear")
				v210.TextSize = 18
				require(script.Parent.LootNotices).Bind(p_u_197, v204:FindFirstChild("ClaimStoredGear"), "storageReady", 22, -11, 9)
				v204.CanvasSize = UDim2.fromOffset(0, v207 + 76)
			end
		else
			return p_u_197:GearStorage()
		end
	end
	local v_u_211 = p66.Render
	function p66.Render(p_u_212, p213) -- name: Render
		-- upvalues: (copy) v_u_211, (ref) v_u_1, (ref) v_u_14, (ref) v_u_4, (ref) v_u_2
		v_u_211(p_u_212, p213)
		if p_u_212.p then
			if p_u_212.warningProfile ~= p_u_212.p or p_u_212.warningRevision ~= p_u_212.p.revision then
				p_u_212.warningProfile = p_u_212.p
				p_u_212.warningRevision = p_u_212.p.revision
				local v214, v215 = v_u_1.GearCounts(p_u_212.p)
				local v216 = v_u_1.GearCapacity(p_u_212.p)
				local v217 = v216 - v214
				local v218 = p_u_212.p
				local v219 = v218.entitlements
				if v219 then
					if v218.entitlements.bag == nil then
						v219 = not v_u_1.HasPass(v218, "bag")
					else
						v219 = false
					end
				end
				local v220 = v219 and true or false
				local v_u_221 = p_u_212.overlay
				if v_u_221 and v_u_221:GetAttribute("StorageLimit") then
					if v216 ~= v_u_221:GetAttribute("StorageLimit") or (v220 ~= v_u_221:GetAttribute("StoragePending") or (v214 ~= v_u_221:GetAttribute("StorageBag") or v215 ~= v_u_221:GetAttribute("StorageUsed"))) then
						v_u_14(p_u_212, v214, v215)
						task.defer(function()
							-- upvalues: (copy) p_u_212, (copy) v_u_221
							if p_u_212.overlay == v_u_221 and p_u_212.nativeReflow then
								p_u_212.nativeReflow()
							end
						end)
					end
				elseif v_u_221 and (p_u_212.modalPage == "gear" and (p_u_212.refreshLoot and (p_u_212.lastGearCapacity ~= v216 or p_u_212.lastBagPending ~= v220))) then
					p_u_212.refreshLoot()
				end
				p_u_212.lastGearCapacity = v216
				p_u_212.lastBagPending = v220
				local v222 = v217 <= 0 and v_u_1.GearStorageLimit < v215 and 3 or (v220 and 0 or (v217 <= 0 and 2 or (v217 <= 10 and 1 or 0)))
				if v222 ~= p_u_212.gearWarningStage then
					p_u_212.gearWarningStage = v222
					p_u_212.gearWarningUntil = os.clock() + 5
				end
			end
			local v223 = p_u_212.gearWarningStage or 0
			local v224
			if v223 == 3 then
				v224 = true
			elseif v223 > 0 then
				v224 = os.clock() < (p_u_212.gearWarningUntil or 0)
			else
				v224 = false
			end
			if v224 and not p_u_212.storageWarning then
				local v225 = Instance.new("Frame")
				v225.Name = "StorageFullWarning"
				v225.BackgroundTransparency = 1
				v225.AnchorPoint = Vector2.new(0.5, 0)
				v225.ZIndex = 80
				v225.Parent = p_u_212.canvas
				local v226 = v_u_4.orange
				local v227, v228 = v_u_2.Button(v225, "", 0, 0, 510, 48, function()
					-- upvalues: (copy) p_u_212
					p_u_212:Gear()
				end, v226, "ResolveFullStorage")
				v227.TextSize = 18
				v227.TextScaled = true
				local v229 = Instance.new("UITextSizeConstraint")
				v229.MaxTextSize = 18
				v229.Parent = v227
				p_u_212.storageWarning = v225
				p_u_212.storageWarningFace = v228
				p_u_212.storageWarningButton = v227
				v225.Visible = false
			end
			if p_u_212.storageWarning then
				local v230 = v224 == true and not p_u_212.overlay
				if v230 then
					local v231 = p_u_212.cutin
					if v231 then
						v231 = p_u_212.cutin.Visible
					end
					v230 = not v231
				end
				if v230 and p_u_212.warningStageShown ~= v223 then
					p_u_212.warningStageShown = v223
					p_u_212.storageWarningButton.Text = v223 == 3 and "RARE DROP SAVED / FREE A GEAR SLOT" or (v223 == 2 and "BAG FULL / NORMAL DROPS BECOME GEMS" or "10 OR FEWER GEAR SLOTS LEFT / OPEN GEAR")
				end
				if p_u_212.storageWarning.Visible ~= v230 then
					p_u_212.storageWarning.Visible = v230
					require(script.Parent.BattleHUD).LayoutStorage(p_u_212)
				end
				if v230 then
					local v232 = (p_u_212.designWidth or 1280) - 240
					local v233 = math.clamp(v232, 220, 510)
					if p_u_212.storageWarningWidth ~= v233 then
						p_u_212.storageWarning.Size = UDim2.fromOffset(v233, 48)
						v_u_2.ResizePanel(p_u_212.storageWarningFace.Parent.Parent.Parent, v233, 48)
						p_u_212.storageWarningWidth = v233
					end
				end
			end
		end
	end
end
return v6
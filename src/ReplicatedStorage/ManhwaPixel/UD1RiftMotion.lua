-- Path : ReplicatedStorage.ManhwaPixel.UD1RiftMotion
local v_u_1 = require(script.Parent.BossFX)
local v_u_2 = require(script.Parent.RiftV02)
local v_u_3 = require(script.Parent.GateV02)
local v_u_4 = require(script.Parent.ModeUltimateV02)
local v_u_5 = require(script.Parent.UD1RiftFrames)
local v_u_6 = require(script.Parent.WinterPaint)
local v_u_7 = require(script.Parent.UD1RiftSound)
local v_u_8 = require(script.Parent.UD1RiftParty)
local v_u_9 = require(script.Parent.UD1RiftPetFX)
local v_u_10 = require(script.Parent.UD1Trial)
local v_u_11 = require(script.Parent.UD1InventoryArt)
local v_u_12 = game:GetService("ContentProvider")
local v_u_13 = math.round
local v_u_14 = math.clamp
local v_u_15 = math.floor
local v_u_16 = UDim2.fromOffset
local v_u_17 = Color3.new(1, 1, 1)
local v_u_18 = {}
v_u_18.__index = v_u_18
local v_u_19 = {}
function v_u_18.warm(p20, p21) -- name: warm
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_5, (copy) v_u_11, (copy) v_u_19, (copy) v_u_12
	local v22 = require(script.Parent.ImageStream)
	if v22.Economy() then
		if p21 then
			local v23 = v_u_8.essentials(p21)
			if p20 == 3 then
				local v24 = v_u_5.pages[v_u_5.rows[45][1]]
				table.insert(v23, v24)
			else
				for v25 = 1, 5 do
					local v26 = v_u_5.pages[v_u_5.rows[(p20 == 2 and 20 or 0) + v25][1]]
					table.insert(v23, v26)
				end
			end
			local v27 = v_u_11.scene
			local v28 = p20 == 3 and 5 or (p20 == 2 and 6 or 1)
			table.insert(v23, v27(v28))
			for _, v29 in ipairs(v23) do
				v22.Add(v29, 0)
			end
		else
			v_u_7.warm()
		end
	else
		if p21 then
			v_u_8.warm(p21)
		end
		v_u_7.warm()
		if p20 == 3 then
			if not v_u_19[29] then
				v_u_19[29] = "pending"
				local v_u_30 = 29
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_30, (ref) v_u_12, (ref) v_u_19
					local v31 = Instance.new("ImageLabel")
					v31.ResampleMode = Enum.ResamplerMode.Pixelated
					v31.Image = v_u_5.pages[v_u_30]
					for v32 = 1, 3 do
						local v33 = v_u_12.PreloadAsync
						local v34 = v_u_12
						local function v36(_, p35)
							-- upvalues: (ref) v_u_19, (ref) v_u_30
							if p35 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_30] = true
							end
						end
						if pcall(v33, v34, { v31 }, v36) and (v_u_19[v_u_30] == true or v31.IsLoaded) then
							v_u_19[v_u_30] = true
							break
						end
						task.wait(v32 * 0.25)
					end
					v31:Destroy()
					if v_u_19[v_u_30] ~= true then
						v_u_19[v_u_30] = nil
					end
				end)
			end
			if not v_u_19[34] then
				v_u_19[34] = "pending"
				local v_u_37 = 34
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_37, (ref) v_u_12, (ref) v_u_19
					local v38 = Instance.new("ImageLabel")
					v38.ResampleMode = Enum.ResamplerMode.Pixelated
					v38.Image = v_u_5.pages[v_u_37]
					for v39 = 1, 3 do
						local v40 = v_u_12.PreloadAsync
						local v41 = v_u_12
						local function v43(_, p42)
							-- upvalues: (ref) v_u_19, (ref) v_u_37
							if p42 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_37] = true
							end
						end
						if pcall(v40, v41, { v38 }, v43) and (v_u_19[v_u_37] == true or v38.IsLoaded) then
							v_u_19[v_u_37] = true
							break
						end
						task.wait(v39 * 0.25)
					end
					v38:Destroy()
					if v_u_19[v_u_37] ~= true then
						v_u_19[v_u_37] = nil
					end
				end)
			end
		else
			local v44 = p20 == 2 and 20 or 0
			local v_u_45 = v_u_5.rows[v44 + 1][1]
			if not v_u_19[v_u_45] then
				v_u_19[v_u_45] = "pending"
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_45, (ref) v_u_12, (ref) v_u_19
					local v46 = Instance.new("ImageLabel")
					v46.ResampleMode = Enum.ResamplerMode.Pixelated
					v46.Image = v_u_5.pages[v_u_45]
					for v47 = 1, 3 do
						local v48 = v_u_12.PreloadAsync
						local v49 = v_u_12
						local function v51(_, p50)
							-- upvalues: (ref) v_u_19, (ref) v_u_45
							if p50 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_45] = true
							end
						end
						if pcall(v48, v49, { v46 }, v51) and (v_u_19[v_u_45] == true or v46.IsLoaded) then
							v_u_19[v_u_45] = true
							break
						end
						task.wait(v47 * 0.25)
					end
					v46:Destroy()
					if v_u_19[v_u_45] ~= true then
						v_u_19[v_u_45] = nil
					end
				end)
			end
			local v_u_52 = v_u_5.rows[v44 + 3][1]
			if not v_u_19[v_u_52] then
				v_u_19[v_u_52] = "pending"
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_52, (ref) v_u_12, (ref) v_u_19
					local v53 = Instance.new("ImageLabel")
					v53.ResampleMode = Enum.ResamplerMode.Pixelated
					v53.Image = v_u_5.pages[v_u_52]
					for v54 = 1, 3 do
						local v55 = v_u_12.PreloadAsync
						local v56 = v_u_12
						local function v58(_, p57)
							-- upvalues: (ref) v_u_19, (ref) v_u_52
							if p57 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_52] = true
							end
						end
						if pcall(v55, v56, { v53 }, v58) and (v_u_19[v_u_52] == true or v53.IsLoaded) then
							v_u_19[v_u_52] = true
							break
						end
						task.wait(v54 * 0.25)
					end
					v53:Destroy()
					if v_u_19[v_u_52] ~= true then
						v_u_19[v_u_52] = nil
					end
				end)
			end
			local v_u_59 = v_u_5.rows[v44 + 5][1]
			if not v_u_19[v_u_59] then
				v_u_19[v_u_59] = "pending"
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_59, (ref) v_u_12, (ref) v_u_19
					local v60 = Instance.new("ImageLabel")
					v60.ResampleMode = Enum.ResamplerMode.Pixelated
					v60.Image = v_u_5.pages[v_u_59]
					for v61 = 1, 3 do
						local v62 = v_u_12.PreloadAsync
						local v63 = v_u_12
						local function v65(_, p64)
							-- upvalues: (ref) v_u_19, (ref) v_u_59
							if p64 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_59] = true
							end
						end
						if pcall(v62, v63, { v60 }, v65) and (v_u_19[v_u_59] == true or v60.IsLoaded) then
							v_u_19[v_u_59] = true
							break
						end
						task.wait(v61 * 0.25)
					end
					v60:Destroy()
					if v_u_19[v_u_59] ~= true then
						v_u_19[v_u_59] = nil
					end
				end)
			end
			local v_u_66 = v_u_5.rows[41 + (p20 == 2 and 5 or 0)][1]
			if not v_u_19[v_u_66] then
				v_u_19[v_u_66] = "pending"
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_66, (ref) v_u_12, (ref) v_u_19
					local v67 = Instance.new("ImageLabel")
					v67.ResampleMode = Enum.ResamplerMode.Pixelated
					v67.Image = v_u_5.pages[v_u_66]
					for v68 = 1, 3 do
						local v69 = v_u_12.PreloadAsync
						local v70 = v_u_12
						local function v72(_, p71)
							-- upvalues: (ref) v_u_19, (ref) v_u_66
							if p71 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_66] = true
							end
						end
						if pcall(v69, v70, { v67 }, v72) and (v_u_19[v_u_66] == true or v67.IsLoaded) then
							v_u_19[v_u_66] = true
							break
						end
						task.wait(v68 * 0.25)
					end
					v67:Destroy()
					if v_u_19[v_u_66] ~= true then
						v_u_19[v_u_66] = nil
					end
				end)
			end
		end
		if not v_u_19[4] then
			v_u_19[4] = "pending"
			local v_u_73 = 4
			task.defer(function()
				-- upvalues: (ref) v_u_5, (copy) v_u_73, (ref) v_u_12, (ref) v_u_19
				local v74 = Instance.new("ImageLabel")
				v74.ResampleMode = Enum.ResamplerMode.Pixelated
				v74.Image = v_u_5.pages[v_u_73]
				for v75 = 1, 3 do
					local v76 = v_u_12.PreloadAsync
					local v77 = v_u_12
					local function v79(_, p78)
						-- upvalues: (ref) v_u_19, (ref) v_u_73
						if p78 == Enum.AssetFetchStatus.Success then
							v_u_19[v_u_73] = true
						end
					end
					if pcall(v76, v77, { v74 }, v79) and (v_u_19[v_u_73] == true or v74.IsLoaded) then
						v_u_19[v_u_73] = true
						break
					end
					task.wait(v75 * 0.25)
				end
				v74:Destroy()
				if v_u_19[v_u_73] ~= true then
					v_u_19[v_u_73] = nil
				end
			end)
		end
		if not v_u_19[5] then
			v_u_19[5] = "pending"
			local v_u_80 = 5
			task.defer(function()
				-- upvalues: (ref) v_u_5, (copy) v_u_80, (ref) v_u_12, (ref) v_u_19
				local v81 = Instance.new("ImageLabel")
				v81.ResampleMode = Enum.ResamplerMode.Pixelated
				v81.Image = v_u_5.pages[v_u_80]
				for v82 = 1, 3 do
					local v83 = v_u_12.PreloadAsync
					local v84 = v_u_12
					local function v86(_, p85)
						-- upvalues: (ref) v_u_19, (ref) v_u_80
						if p85 == Enum.AssetFetchStatus.Success then
							v_u_19[v_u_80] = true
						end
					end
					if pcall(v83, v84, { v81 }, v86) and (v_u_19[v_u_80] == true or v81.IsLoaded) then
						v_u_19[v_u_80] = true
						break
					end
					task.wait(v82 * 0.25)
				end
				v81:Destroy()
				if v_u_19[v_u_80] ~= true then
					v_u_19[v_u_80] = nil
				end
			end)
		end
		if not v_u_19[6] then
			v_u_19[6] = "pending"
			local v_u_87 = 6
			task.defer(function()
				-- upvalues: (ref) v_u_5, (copy) v_u_87, (ref) v_u_12, (ref) v_u_19
				local v88 = Instance.new("ImageLabel")
				v88.ResampleMode = Enum.ResamplerMode.Pixelated
				v88.Image = v_u_5.pages[v_u_87]
				for v89 = 1, 3 do
					local v90 = v_u_12.PreloadAsync
					local v91 = v_u_12
					local function v93(_, p92)
						-- upvalues: (ref) v_u_19, (ref) v_u_87
						if p92 == Enum.AssetFetchStatus.Success then
							v_u_19[v_u_87] = true
						end
					end
					if pcall(v90, v91, { v88 }, v93) and (v_u_19[v_u_87] == true or v88.IsLoaded) then
						v_u_19[v_u_87] = true
						break
					end
					task.wait(v89 * 0.25)
				end
				v88:Destroy()
				if v_u_19[v_u_87] ~= true then
					v_u_19[v_u_87] = nil
				end
			end)
		end
		if not v_u_19[7] then
			v_u_19[7] = "pending"
			local v_u_94 = 7
			task.defer(function()
				-- upvalues: (ref) v_u_5, (copy) v_u_94, (ref) v_u_12, (ref) v_u_19
				local v95 = Instance.new("ImageLabel")
				v95.ResampleMode = Enum.ResamplerMode.Pixelated
				v95.Image = v_u_5.pages[v_u_94]
				for v96 = 1, 3 do
					local v97 = v_u_12.PreloadAsync
					local v98 = v_u_12
					local function v100(_, p99)
						-- upvalues: (ref) v_u_19, (ref) v_u_94
						if p99 == Enum.AssetFetchStatus.Success then
							v_u_19[v_u_94] = true
						end
					end
					if pcall(v97, v98, { v95 }, v100) and (v_u_19[v_u_94] == true or v95.IsLoaded) then
						v_u_19[v_u_94] = true
						break
					end
					task.wait(v96 * 0.25)
				end
				v95:Destroy()
				if v_u_19[v_u_94] ~= true then
					v_u_19[v_u_94] = nil
				end
			end)
		end
	end
end
function v_u_18.width(p101, p102) -- name: width
	-- upvalues: (copy) v_u_13
	local v103 = p101.AbsoluteSize.X / 1032
	local v104 = p102 and 199 or 146
	if v103 < 0.01 then
		return v104
	else
		return v_u_13(v104 * v103) / v103
	end
end
local function v_u_112(p105, p106, p107) -- name: tile
	-- upvalues: (copy) v_u_5, (copy) v_u_15
	local v108 = p105.im
	if p105.page ~= p106 or p105.frame ~= p107 then
		local v109
		if p106 >= 4 then
			v109 = p106 <= 7
		else
			v109 = false
		end
		local v110 = v109 and 84 or (p106 >= 25 and 256 or 144)
		local v111 = v109 and 12 or (p106 >= 25 and 4 or 7)
		if p105.page ~= p106 then
			v108.ResampleMode = Enum.ResamplerMode.Pixelated
			v108.ImageRectSize = Vector2.new(v110, v110)
			v108.Image = v_u_5.pages[p106]
			p105.page = p106
		end
		v108.ImageRectOffset = Vector2.new(p107 % v111 * v110, v_u_15(p107 / v111) * v110)
		p105.frame = p107
	end
end
local function v_u_118(p113, p114, p115) -- name: put
	-- upvalues: (copy) v_u_13, (copy) v_u_16
	local v116, v117
	if p113.scale and p113.scale > 0 then
		v116 = v_u_13(p114 * p113.scale) / p113.scale
		v117 = v_u_13(p115 * p113.scale) / p113.scale
	else
		v116 = v_u_13(p114)
		v117 = v_u_13(p115)
	end
	if p113.px ~= v116 or p113.py ~= v117 then
		p113.px = v116
		p113.py = v117
		p113.im.Position = v_u_16(v116, v117)
	end
end
local v_u_119 = {
	0,
	1,
	2,
	3,
	2,
	1
}
local function v_u_133(p120, p121, p122, p123, p124) -- name: sample
	-- upvalues: (copy) v_u_5, (copy) v_u_13, (copy) v_u_19, (copy) v_u_112, (copy) v_u_11, (copy) v_u_118
	local v125 = v_u_5.rows[v_u_5.key(p121)]
	local v126 = v125[1]
	local v127 = v126 >= 25 and 256 or 144
	if v127 == 256 then
		p122 = v_u_5.bossIndex[p122 + 1]
	end
	local v128 = p122 * 4
	local v129 = v125[4]
	local v130 = p120.size / v127
	local v131 = p120.x + p123 + v_u_13(v129[v128 + 3] * v130)
	local v132 = p120.y + p124 + v_u_13(v129[v128 + 4] * v130)
	if p120.pinned or v_u_19[v126] == true then
		v_u_112(p120, v126, v125[2] + p122)
	elseif p120.fallback ~= p121.sprite then
		p120.fallback = p121.sprite
		p120.page = nil
		v_u_11.apply(p120.im, p121.sprite, p121.sheet)
	end
	v_u_118(p120, v131, v132)
	return v131 + v129[v128 + 1] * v130, v132 + v129[v128 + 2] * v130
end
function v_u_18.preview(p_u_134, p_u_135, p_u_136, p137) -- name: preview
	-- upvalues: (copy) v_u_16, (copy) v_u_5, (copy) v_u_15, (copy) v_u_133, (copy) v_u_119
	local v_u_138 = {}
	for v139 = 4, require(script.Parent.ImageStream).Economy() and 3 or 7 do
		local v140 = Instance.new("ImageLabel")
		v140.BackgroundTransparency = 1
		v140.ImageTransparency = 0.99
		v140.Size = v_u_16(4, 4)
		v140.Image = v_u_5.pages[v139]
		v140.Name = "RiftPrefetch"
		v140.Parent = p_u_136
	end
	for v141 = 1, p137 == 3 and 1 or 4 do
		local v142 = p_u_136:FindFirstChild(p137 == 3 and "Veyra" or "Boss" .. v141, true)
		if not v142 then
			continue
		end
		local v143 = {
			["im"] = v142,
			["x"] = v142.Position.X.Offset,
			["y"] = v142.Position.Y.Offset,
			["size"] = v142.Size.X.Offset,
			["u"] = {
				["sprite"] = nil,
				["sheet"] = "big",
				["sprite"] = p137 == 3 and 5 or v141 + (p137 == 2 and 5 or 0)
			}
		}
		v_u_138[v141] = v143
	end
	local v_u_144 = -1
	local v_u_145 = nil
	v_u_145 = game:GetService("RunService").Heartbeat:Connect(function()
		-- upvalues: (copy) p_u_134, (copy) p_u_135, (copy) p_u_136, (ref) v_u_145, (ref) v_u_15, (ref) v_u_144, (copy) v_u_138, (ref) v_u_133, (ref) v_u_119
		if p_u_134.ud1TrialPage == p_u_135 and (p_u_136:IsDescendantOf(p_u_134.gui) and p_u_134.modalPage == "ud1_rift") then
			local v146 = v_u_15(os.clock() * 6)
			if v_u_144 ~= v146 then
				v_u_144 = v146
				for v147, v148 in ipairs(v_u_138) do
					v_u_133(v148, v148.u, v_u_119[(v146 + v147) % 6 + 1], 0, 0)
				end
			end
		else
			v_u_145:Disconnect()
			return
		end
	end)
end
local function v_u_152(p149, p150) -- name: image
	local v151 = Instance.new("ImageLabel")
	v151.Name = "RiftFX" .. p150
	v151.BackgroundTransparency = 1
	v151.ResampleMode = Enum.ResamplerMode.Pixelated
	v151.Visible = false
	v151.ZIndex = p149.ZIndex + 14
	v151.Parent = p149
	return {
		["im"] = nil,
		["life"] = 0,
		["im"] = v151
	}
end
local function v_u_159(p153, p154, p155) -- name: standby
	-- upvalues: (copy) v_u_152, (copy) v_u_112, (copy) v_u_16
	if not p153.bank[p154] then
		local v156 = {}
		p153.bank[p154] = v156
		for v157 = 1, p155 do
			local v158 = v_u_152(p153.mount, "Prep")
			v158.im.Name = "Standby"
			v158.im.ZIndex = p153.mount.ZIndex + 1
			v_u_112(v158, p154, 0)
			v158.s = 4
			v158.im.Size = v_u_16(4, 4)
			v158.im.ImageTransparency = 0.99
			v158.im.Visible = true
			v158.im.Size = v_u_16(p154 >= 25 and 199 or 146, p154 >= 25 and 199 or 146)
			v158.im.ImageTransparency = 0.999
			v156[v157] = v158
		end
	end
end
function v_u_18.stage(p160) -- name: stage
	-- upvalues: (copy) v_u_5, (copy) v_u_19, (copy) v_u_12, (copy) v_u_159, (copy) v_u_152, (copy) v_u_112, (copy) v_u_16
	local v161 = p160.b
	if not v161.winter then
		local v162 = {}
		if v161.eclipse then
			local v_u_163 = v_u_5.rows[45][1]
			if not v162[v_u_163] then
				v162[v_u_163] = true
				if not v_u_19[v_u_163] then
					v_u_19[v_u_163] = "pending"
					task.defer(function()
						-- upvalues: (ref) v_u_5, (copy) v_u_163, (ref) v_u_12, (ref) v_u_19
						local v164 = Instance.new("ImageLabel")
						v164.ResampleMode = Enum.ResamplerMode.Pixelated
						v164.Image = v_u_5.pages[v_u_163]
						for v165 = 1, 3 do
							local v166 = v_u_12.PreloadAsync
							local v167 = v_u_12
							local function v169(_, p168)
								-- upvalues: (ref) v_u_19, (ref) v_u_163
								if p168 == Enum.AssetFetchStatus.Success then
									v_u_19[v_u_163] = true
								end
							end
							if pcall(v166, v167, { v164 }, v169) and (v_u_19[v_u_163] == true or v164.IsLoaded) then
								v_u_19[v_u_163] = true
								break
							end
							task.wait(v165 * 0.25)
						end
						v164:Destroy()
						if v_u_19[v_u_163] ~= true then
							v_u_19[v_u_163] = nil
						end
					end)
				end
				if not p160.bank[v_u_163] then
					local v170 = {}
					p160.bank[v_u_163] = v170
					for v171 = 1, 1 do
						local v172 = v_u_152(p160.mount, "Prep")
						v172.im.Name = "Standby"
						v172.im.ZIndex = p160.mount.ZIndex + 1
						v_u_112(v172, v_u_163, 0)
						v172.s = 4
						v172.im.Size = v_u_16(4, 4)
						v172.im.ImageTransparency = 0.99
						v172.im.Visible = true
						v172.im.Size = v_u_16(v_u_163 >= 25 and 199 or 146, v_u_163 >= 25 and 199 or 146)
						v172.im.ImageTransparency = 0.999
						v170[v171] = v172
					end
				end
			end
			local v_u_173 = v_u_5.rows[50][1]
			if not v162[v_u_173] then
				v162[v_u_173] = true
				if not v_u_19[v_u_173] then
					v_u_19[v_u_173] = "pending"
					task.defer(function()
						-- upvalues: (ref) v_u_5, (copy) v_u_173, (ref) v_u_12, (ref) v_u_19
						local v174 = Instance.new("ImageLabel")
						v174.ResampleMode = Enum.ResamplerMode.Pixelated
						v174.Image = v_u_5.pages[v_u_173]
						for v175 = 1, 3 do
							local v176 = v_u_12.PreloadAsync
							local v177 = v_u_12
							local function v179(_, p178)
								-- upvalues: (ref) v_u_19, (ref) v_u_173
								if p178 == Enum.AssetFetchStatus.Success then
									v_u_19[v_u_173] = true
								end
							end
							if pcall(v176, v177, { v174 }, v179) and (v_u_19[v_u_173] == true or v174.IsLoaded) then
								v_u_19[v_u_173] = true
								break
							end
							task.wait(v175 * 0.25)
						end
						v174:Destroy()
						if v_u_19[v_u_173] ~= true then
							v_u_19[v_u_173] = nil
						end
					end)
				end
				if not p160.bank[v_u_173] then
					local v180 = {}
					p160.bank[v_u_173] = v180
					for v181 = 1, 1 do
						local v182 = v_u_152(p160.mount, "Prep")
						v182.im.Name = "Standby"
						v182.im.ZIndex = p160.mount.ZIndex + 1
						v_u_112(v182, v_u_173, 0)
						v182.s = 4
						v182.im.Size = v_u_16(4, 4)
						v182.im.ImageTransparency = 0.99
						v182.im.Visible = true
						v182.im.Size = v_u_16(v_u_173 >= 25 and 199 or 146, v_u_173 >= 25 and 199 or 146)
						v182.im.ImageTransparency = 0.999
						v180[v181] = v182
					end
				end
			end
		else
			local v183 = v161.zone or 1
			local v184 = math.clamp(v183, 1, 4)
			for v185 = 1, 5 do
				local v186 = (v161.abyss and 20 or 0) + (v184 - 1) * 5 + v185
				local v_u_187 = v_u_5.rows[v186][1]
				if v162[v_u_187] then
					continue
				end
				v162[v_u_187] = true
				if not v_u_19[v_u_187] then
					v_u_19[v_u_187] = "pending"
					task.defer(function()
						-- upvalues: (ref) v_u_5, (copy) v_u_187, (ref) v_u_12, (ref) v_u_19
						local v188 = Instance.new("ImageLabel")
						v188.ResampleMode = Enum.ResamplerMode.Pixelated
						v188.Image = v_u_5.pages[v_u_187]
						for v189 = 1, 3 do
							local v190 = v_u_12.PreloadAsync
							local v191 = v_u_12
							local function v193(_, p192)
								-- upvalues: (ref) v_u_19, (ref) v_u_187
								if p192 == Enum.AssetFetchStatus.Success then
									v_u_19[v_u_187] = true
								end
							end
							if pcall(v190, v191, { v188 }, v193) and (v_u_19[v_u_187] == true or v188.IsLoaded) then
								v_u_19[v_u_187] = true
								break
							end
							task.wait(v189 * 0.25)
						end
						v188:Destroy()
						if v_u_19[v_u_187] ~= true then
							v_u_19[v_u_187] = nil
						end
					end)
				end
				v_u_159(p160, v_u_187, v186 > 40 and 1 or 3)
			end
			if v161.chief or not p160.holding then
				local v194 = 40 + (v161.abyss and 5 or 0) + v184
				local v_u_195 = v_u_5.rows[v194][1]
				if not v162[v_u_195] then
					v162[v_u_195] = true
					if not v_u_19[v_u_195] then
						v_u_19[v_u_195] = "pending"
						task.defer(function()
							-- upvalues: (ref) v_u_5, (copy) v_u_195, (ref) v_u_12, (ref) v_u_19
							local v196 = Instance.new("ImageLabel")
							v196.ResampleMode = Enum.ResamplerMode.Pixelated
							v196.Image = v_u_5.pages[v_u_195]
							for v197 = 1, 3 do
								local v198 = v_u_12.PreloadAsync
								local v199 = v_u_12
								local function v201(_, p200)
									-- upvalues: (ref) v_u_19, (ref) v_u_195
									if p200 == Enum.AssetFetchStatus.Success then
										v_u_19[v_u_195] = true
									end
								end
								if pcall(v198, v199, { v196 }, v201) and (v_u_19[v_u_195] == true or v196.IsLoaded) then
									v_u_19[v_u_195] = true
									break
								end
								task.wait(v197 * 0.25)
							end
							v196:Destroy()
							if v_u_19[v_u_195] ~= true then
								v_u_19[v_u_195] = nil
							end
						end)
					end
					v_u_159(p160, v_u_195, v194 > 40 and 1 or 3)
				end
			end
			if v184 < 4 and (v161.wave or 1) >= v184 * 5 - 1 then
				for v202 = 1, 5 do
					local v203 = (v161.abyss and 20 or 0) + v184 * 5 + v202
					local v_u_204 = v_u_5.rows[v203][1]
					if v162[v_u_204] then
						continue
					end
					v162[v_u_204] = true
					if not v_u_19[v_u_204] then
						v_u_19[v_u_204] = "pending"
						task.defer(function()
							-- upvalues: (ref) v_u_5, (copy) v_u_204, (ref) v_u_12, (ref) v_u_19
							local v205 = Instance.new("ImageLabel")
							v205.ResampleMode = Enum.ResamplerMode.Pixelated
							v205.Image = v_u_5.pages[v_u_204]
							for v206 = 1, 3 do
								local v207 = v_u_12.PreloadAsync
								local v208 = v_u_12
								local function v210(_, p209)
									-- upvalues: (ref) v_u_19, (ref) v_u_204
									if p209 == Enum.AssetFetchStatus.Success then
										v_u_19[v_u_204] = true
									end
								end
								if pcall(v207, v208, { v205 }, v210) and (v_u_19[v_u_204] == true or v205.IsLoaded) then
									v_u_19[v_u_204] = true
									break
								end
								task.wait(v206 * 0.25)
							end
							v205:Destroy()
							if v_u_19[v_u_204] ~= true then
								v_u_19[v_u_204] = nil
							end
						end)
					end
					v_u_159(p160, v_u_204, v203 > 40 and 1 or 3)
				end
			end
		end
		for v211, v212 in pairs(p160.bank) do
			if v162[v211] then
				continue
			end
			for _, v213 in ipairs(v212) do
				v213.im:Destroy()
			end
			p160.bank[v211] = nil
		end
	end
end
function v_u_18.acquire(p214, p215, p216, p217, p218) -- name: acquire
	-- upvalues: (copy) v_u_5, (copy) v_u_159, (copy) v_u_17, (copy) v_u_16
	if p214.b.winter then
		local v219 = require(script.Parent.WinterCatalog).art(p214.mount, "Jong", 2, 1, p216, p217, p218)
		v219.Visible = true
		return v219
	end
	local v220 = v_u_5.rows[v_u_5.key(p215)][1]
	if not p214.bank[v220] then
		v_u_159(p214, v220, p215.boss and 1 or 3)
	end
	local v221 = p214.bank[v220][p215.boss and 1 or p215.slot].im
	v221.Name = "Foe" .. p215.slot
	v221.ImageColor3 = v_u_17
	v221.ImageTransparency = v221.IsLoaded and 0 or 0.99
	v221.Position = v_u_16(p216, p217)
	v221.Size = v221.IsLoaded and v_u_16(p218, p218) or v_u_16(4, 4)
	v221.Visible = true
	return v221
end
function v_u_18.align(p222, p223, p224, p225, p226) -- name: align
	for _, v227 in pairs(p222.allies) do
		local v228, v229 = p222.c:Position(v227.u)
		v227.x = (v228 - p223) / p225 - 52
		v227.y = (v229 - p224) / p225 - 104
	end
	p222.party.c.minContactY = (p226 - p224 - 8) / p225 / 0.6
	if p222.b.winter or p222.b.level ~= 1 and p222.b.level ~= 2 then
		local v230, v231 = p222.c:Position({
			["side"] = 1,
			["slot"] = 5
		})
		local v232 = (v230 - p223) / p225
		p222.petX = math.clamp(v232, 371, 446)
		p222.petY = (v231 - p224) / p225 - 30
	else
		local v233 = (p222.c:Position({
			["side"] = 1,
			["slot"] = 4
		}) - p223) / p225
		p222.petX = math.round(v233)
		local v234 = (p226 - p224) / p225 - 140
		p222.petY = math.round(v234)
	end
end
function v_u_18.new(p235, p236, p237) -- name: new
	-- upvalues: (copy) v_u_7, (copy) v_u_19, (copy) v_u_5, (copy) v_u_12, (copy) v_u_18, (copy) v_u_152, (copy) v_u_112, (copy) v_u_16, (copy) v_u_1
	local v238 = require(script.Parent.ImageStream).Economy() or nil
	if p236.winter then
		v_u_7.warm()
		if not v238 then
			if not v_u_19[6] then
				v_u_19[6] = "pending"
				local v_u_239 = 6
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_239, (ref) v_u_12, (ref) v_u_19
					local v240 = Instance.new("ImageLabel")
					v240.ResampleMode = Enum.ResamplerMode.Pixelated
					v240.Image = v_u_5.pages[v_u_239]
					for v241 = 1, 3 do
						local v242 = v_u_12.PreloadAsync
						local v243 = v_u_12
						local function v245(_, p244)
							-- upvalues: (ref) v_u_19, (ref) v_u_239
							if p244 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_239] = true
							end
						end
						if pcall(v242, v243, { v240 }, v245) and (v_u_19[v_u_239] == true or v240.IsLoaded) then
							v_u_19[v_u_239] = true
							break
						end
						task.wait(v241 * 0.25)
					end
					v240:Destroy()
					if v_u_19[v_u_239] ~= true then
						v_u_19[v_u_239] = nil
					end
				end)
			end
			if not v_u_19[7] then
				v_u_19[7] = "pending"
				local v_u_246 = 7
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_246, (ref) v_u_12, (ref) v_u_19
					local v247 = Instance.new("ImageLabel")
					v247.ResampleMode = Enum.ResamplerMode.Pixelated
					v247.Image = v_u_5.pages[v_u_246]
					for v248 = 1, 3 do
						local v249 = v_u_12.PreloadAsync
						local v250 = v_u_12
						local function v252(_, p251)
							-- upvalues: (ref) v_u_19, (ref) v_u_246
							if p251 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_246] = true
							end
						end
						if pcall(v249, v250, { v247 }, v252) and (v_u_19[v_u_246] == true or v247.IsLoaded) then
							v_u_19[v_u_246] = true
							break
						end
						task.wait(v248 * 0.25)
					end
					v247:Destroy()
					if v_u_19[v_u_246] ~= true then
						v_u_19[v_u_246] = nil
					end
				end)
			end
		end
	else
		v_u_18.warm(p236.level)
	end
	local v253 = {
		["c"] = nil,
		["b"] = nil,
		["field"] = nil,
		["mix"] = nil,
		["actors"] = nil,
		["allies"] = nil,
		["pool"] = nil,
		["q"] = nil,
		["time"] = nil,
		["casts"] = 0,
		["contacts"] = 0,
		["defeats"] = 0,
		["interrupts"] = 0,
		["dropped"] = 0,
		["holding"] = nil,
		["c"] = p235,
		["b"] = p236,
		["field"] = p237,
		["mix"] = v_u_7.new(p235),
		["actors"] = {},
		["allies"] = {},
		["pool"] = {},
		["q"] = {},
		["time"] = p236.time,
		["holding"] = v238
	}
	local v254 = v_u_18
	local v255 = setmetatable(v253, v254)
	p236.fxQueue = v255.q
	p237.ClipsDescendants = true
	v255.mount = p237:FindFirstChild("Monsters")
	v255.bank = {}
	for v256 = p236.winter and 6 or 4, 7 do
		for _ = 1, v256 == 7 and 12 or (v256 == 6 and 7 or 5) do
			local v257 = v_u_152(p237, #v255.pool + 1)
			if v238 then
				v257.want = v256
			else
				v_u_112(v257, v256, 0)
				v257.s = 4
				v257.im.Size = v_u_16(4, 4)
				v257.im.ImageTransparency = 0.99
				v257.im.Visible = true
			end
			v255.pool[#v255.pool + 1] = v257
		end
	end
	v255.release = v_u_1.new(p237)
	v255.release.depth = p237.ZIndex + 6
	v255.layers = {
		[6] = {
			["n"] = 0
		},
		[7] = {
			["n"] = 0
		}
	}
	v255.seals = {}
	for v258 = p236.winter and 8 or 6, 7 do
		local v259 = v_u_152(p237, "Seal" .. v258)
		if v238 then
			v259.want = v258
		else
			v_u_112(v259, v258, 0)
			v259.s = 4
			v259.im.Size = v_u_16(4, 4)
			v259.im.ImageTransparency = 0.99
			v259.im.Visible = true
		end
		v255.seals[v258] = v259
	end
	return v255
end
function v_u_18.arm(p260) -- name: arm
	-- upvalues: (copy) v_u_19, (copy) v_u_5, (copy) v_u_12, (copy) v_u_112, (copy) v_u_16
	if p260.holding and not p260.closed then
		p260.holding = nil
		if p260.b.winter then
			if not v_u_19[6] then
				v_u_19[6] = "pending"
				local v_u_261 = 6
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_261, (ref) v_u_12, (ref) v_u_19
					local v262 = Instance.new("ImageLabel")
					v262.ResampleMode = Enum.ResamplerMode.Pixelated
					v262.Image = v_u_5.pages[v_u_261]
					for v263 = 1, 3 do
						local v264 = v_u_12.PreloadAsync
						local v265 = v_u_12
						local function v267(_, p266)
							-- upvalues: (ref) v_u_19, (ref) v_u_261
							if p266 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_261] = true
							end
						end
						if pcall(v264, v265, { v262 }, v267) and (v_u_19[v_u_261] == true or v262.IsLoaded) then
							v_u_19[v_u_261] = true
							break
						end
						task.wait(v263 * 0.25)
					end
					v262:Destroy()
					if v_u_19[v_u_261] ~= true then
						v_u_19[v_u_261] = nil
					end
				end)
			end
			if not v_u_19[7] then
				v_u_19[7] = "pending"
				local v_u_268 = 7
				task.defer(function()
					-- upvalues: (ref) v_u_5, (copy) v_u_268, (ref) v_u_12, (ref) v_u_19
					local v269 = Instance.new("ImageLabel")
					v269.ResampleMode = Enum.ResamplerMode.Pixelated
					v269.Image = v_u_5.pages[v_u_268]
					for v270 = 1, 3 do
						local v271 = v_u_12.PreloadAsync
						local v272 = v_u_12
						local function v274(_, p273)
							-- upvalues: (ref) v_u_19, (ref) v_u_268
							if p273 == Enum.AssetFetchStatus.Success then
								v_u_19[v_u_268] = true
							end
						end
						if pcall(v271, v272, { v269 }, v274) and (v_u_19[v_u_268] == true or v269.IsLoaded) then
							v_u_19[v_u_268] = true
							break
						end
						task.wait(v270 * 0.25)
					end
					v269:Destroy()
					if v_u_19[v_u_268] ~= true then
						v_u_19[v_u_268] = nil
					end
				end)
			end
		end
		for _, v275 in ipairs(p260.pool) do
			if v275.want and not v275.page then
				v_u_112(v275, v275.want, 0)
				v275.s = 4
				v275.im.Size = v_u_16(4, 4)
				v275.im.ImageTransparency = 0.99
				v275.im.Visible = true
			end
			v275.want = nil
		end
		for _, v276 in pairs(p260.seals) do
			if v276.want and not v276.page then
				v_u_112(v276, v276.want, 0)
				v276.s = 4
				v276.im.Size = v_u_16(4, 4)
				v276.im.ImageTransparency = 0.99
				v276.im.Visible = true
			end
			v276.want = nil
		end
		for _, v277 in pairs(p260.actors) do
			local v278 = v277.glow
			if v278.want and not v278.page then
				v_u_112(v278, v278.want, 0)
				v278.s = 4
				v278.im.Size = v_u_16(4, 4)
				v278.im.ImageTransparency = 0.99
				v278.im.Visible = true
			end
			v278.want = nil
		end
		if p260.mount then
			p260:stage()
		end
	end
end
function v_u_18.ally(p279, p280) -- name: ally
	p279.allies[p280.slot] = {
		["x"] = 0,
		["y"] = 0,
		["u"] = nil,
		["u"] = p280
	}
end
function v_u_18.stageTeam(p281, p282) -- name: stageTeam
	-- upvalues: (copy) v_u_8, (copy) v_u_9
	p281.party = v_u_8.new(p281)
	p281.spirit = v_u_9.new(p281, p282)
end
function v_u_18.wave(p283) -- name: wave
	-- upvalues: (copy) v_u_16
	if p283.riftFX then
		p283.riftFX:close()
		p283.riftFX = nil
	end
	if p283.gateFX then
		p283.gateFX:close()
		p283.gateFX = nil
	end
	if p283.modeFX then
		p283.modeFX:close()
		p283.modeFX = nil
		p283.modeUnit = nil
	end
	p283.release:Clear()
	for _, v284 in pairs(p283.actors) do
		v284.glow.im:Destroy()
		if v284.shadow then
			v284.shadow:Destroy()
		end
		if v284.cover then
			v284.cover:Destroy()
		end
		v284.im.Name = "Standby"
		if v284.im.IsLoaded then
			v284.im.Visible = false
		else
			if v284.s == 4 and v284.im.Visible then
				continue
			end
			v284.s = 4
			v284.im.Size = v_u_16(4, 4)
			v284.im.ImageTransparency = 0.99
			v284.im.Visible = true
		end
	end
	local v285 = p283.actors
	table.clear(v285)
	p283.goalX = p283.b.chief and 552 or 432
	p283.goalY = p283.b.chief and 100 or 67
	if p283.mount then
		p283:stage()
	end
	for _, v286 in ipairs(p283.pool) do
		v286.life = 0
		if v286.im.IsLoaded then
			v286.im.Visible = false
		else
			if v286.s == 4 and v286.im.Visible then
				continue
			end
			v286.s = 4
			v286.im.Size = v_u_16(4, 4)
			v286.im.ImageTransparency = 0.99
			v286.im.Visible = true
		end
	end
	for _, v287 in pairs(p283.seals) do
		if v287.im.IsLoaded then
			v287.im.Visible = false
		else
			if v287.s == 4 and v287.im.Visible then
				continue
			end
			v287.s = 4
			v287.im.Size = v_u_16(4, 4)
			v287.im.ImageTransparency = 0.99
			v287.im.Visible = true
		end
	end
	for _, v288 in pairs(p283.layers) do
		for _, v289 in ipairs(v288) do
			if v289.im.IsLoaded then
				v289.im.Visible = false
			else
				if v289.s == 4 and v289.im.Visible then
					continue
				end
				v289.s = 4
				v289.im.Size = v_u_16(4, 4)
				v289.im.ImageTransparency = 0.99
				v289.im.Visible = true
			end
		end
		v288.n = 0
	end
	p283.goal = nil
end
function v_u_18.feet(p290, p291, p292) -- name: feet
	-- upvalues: (copy) v_u_5
	if p290.b.winter then
		return 216 - p292
	end
	local v293 = v_u_5.key(p291)
	local v294 = 216 - p292 * v_u_5.feet[v293] / (v293 > 40 and 256 or 144)
	return math.round(v294)
end
function v_u_18.track(p295, p296, p297, p298, p299, p300) -- name: track
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5, (copy) v_u_16, (copy) v_u_11, (copy) v_u_6, (copy) v_u_152, (copy) v_u_15, (copy) v_u_112
	v_u_4.track(p295, p296)
	if p296.boss and (p295.b.eclipse and not p295.gateFX) then
		p295.gateFX = v_u_3.new(p295.c, p295.field, 6, p295.field.ZIndex + 14, p296.id)
	end
	if (p296.boss or p295.b.winter) and not (p295.b.eclipse or p295.riftFX) then
		local v301 = p295.b.winter and 12 or p295.b.zone + (p295.b.abyss and 4 or 0)
		p295.riftFX = v_u_2.new(p295.c, p295.field, v301, p295.field.ZIndex + 7, p296.id)
	end
	p297.ScaleType = Enum.ScaleType.Stretch
	p297.ResampleMode = Enum.ResamplerMode.Pixelated
	local v302 = {
		["im"] = nil,
		["x"] = nil,
		["y"] = nil,
		["size"] = nil,
		["mode"] = nil,
		["lastShield"] = 0,
		["scale"] = nil,
		["pinned"] = nil,
		["im"] = p297,
		["x"] = p298,
		["y"] = p299,
		["size"] = p300,
		["mode"] = v_u_5.rows[v_u_5.key(p296)][3],
		["scale"] = p295.field.AbsoluteSize.X / 1032,
		["pinned"] = p295.mount ~= nil
	}
	p295.actors[p296] = v302
	if p295.mount then
		local v303 = Instance.new("Frame")
		v303.Name = "Contact" .. p296.slot
		v303.AnchorPoint = Vector2.new(0.5, 0.5)
		v303.BorderSizePixel = 0
		v303.BackgroundColor3 = Color3.fromRGB(2, 5, 14)
		v303.BackgroundTransparency = v302.mode == "float" and 0.76 or 0.48
		local v304 = v_u_16
		local v305 = p300 * 0.49
		local v306 = p300 * 0.065
		v303.Size = v304(v305, (math.max(6, v306)))
		v303.ZIndex = p297.ZIndex - 1
		v303.Position = v_u_16(p298 + p300 * 0.5, 217)
		v303.Parent = p295.mount
		v302.shadow = v303
		v302.page = v_u_5.rows[v_u_5.key(p296)][1]
		if not (p295.b.winter or p297.IsLoaded) then
			v302.cover = v_u_11.draw(p295.mount, "Still" .. p296.slot, p296.sprite, p298, p299, p300, p296.sheet)
		end
	end
	if p295.b.winter then
		v_u_6.add(p295, p296, v302)
	end
	v302.glow = v_u_152(p295.field, "Cast" .. p296.slot)
	v302.glow.im.Parent = p297.Parent
	v302.glow.im.ZIndex = p297.ZIndex + 1
	local v307 = v_u_15((v_u_5.move(p296) - 1) / 9) + 4
	if p295.holding then
		v302.glow.want = v307
	else
		local v308 = v302.glow
		v_u_112(v308, v307, 0)
		v308.s = 4
		v308.im.Size = v_u_16(4, 4)
		v308.im.ImageTransparency = 0.99
		v308.im.Visible = true
	end
end
local function v_u_313(p309, p310) -- name: point
	if p309.party and p310 then
		local v311, v312 = p309.party:point(p310)
		if v311 then
			return v311, v312
		end
	end
	if p310 then
		p310 = p309.allies[p310.slot]
	end
	if p310 then
		return p310.x + 52, p310.y + 51
	else
		return 326, 147
	end
end
local function v_u_321(p314, p315, p316, p317, p318, p319) -- name: show
	-- upvalues: (copy) v_u_15, (copy) v_u_112, (copy) v_u_16, (copy) v_u_118
	local v320 = v_u_15((p315 - 1) / 9) + 4
	if p314.page ~= v320 then
		v_u_112(p314, v320, 0)
		p314.s = 4
		p314.im.Size = v_u_16(4, 4)
		p314.im.ImageTransparency = 0.99
		p314.im.Visible = true
	end
	if p314.im.IsLoaded then
		v_u_112(p314, v320, (p315 - 1) % 9 * 16 + p316)
		if p314.s ~= p319 then
			p314.im.Size = v_u_16(p319, p319)
			p314.s = p319
		end
		if p314.im.ImageTransparency ~= 0 then
			p314.im.ImageTransparency = 0
		end
		v_u_118(p314, p317 - p319 * 0.5, p318 - p319 * 0.5)
		p314.im.Visible = true
	end
end
function v_u_18.burst(p322, p323, p324, p325, p326, p327, p328, p329) -- name: burst
	-- upvalues: (copy) v_u_15, (copy) v_u_16
	if not p322.effects then
		return
	end
	local v330 = v_u_15((p323 - 1) / 9) + 4
	local v331 = p328
	local v332 = nil
	for _, v333 in ipairs(p322.pool) do
		if v333.page ~= v330 then
			continue
		end
		if v333.life == 0 then
			v332 = v333
			break
		end
		if v333.priority >= p328 then
			continue
		end
		p328 = v333.priority
		v332 = v333
	end
	if v332 then
		v332.id = p323
		v332.x = p324
		v332.y = p325
		v332.size = p326
		v332.life = p327
		v332.start = p322.time + (p329 or 0)
		v332.priority = v331
		if v332.im.IsLoaded then
			v332.im.Visible = false
		elseif v332.s ~= 4 or not v332.im.Visible then
			v332.s = 4
			v332.im.Size = v_u_16(4, 4)
			v332.im.ImageTransparency = 0.99
			v332.im.Visible = true
		end
	else
		p322.dropped = p322.dropped + 1
		return
	end
end
local v_u_334 = math.sin
local v_u_335 = math.cos
local function v_u_349(p336, p337, p338, p339, p340, p341, p342, p343) -- name: accent
	-- upvalues: (copy) v_u_152, (copy) v_u_112, (copy) v_u_16, (copy) v_u_13, (copy) v_u_118, (copy) v_u_14
	if p336.effects and p343 >= 0.04 then
		local v344 = p337 > 27 and 7 or 6
		local v345 = p336.layers[v344]
		if v345.n >= 10 then
			return
		else
			v345.n = v345.n + 1
			local v346 = v345[v345.n]
			if not v346 then
				v346 = v_u_152(p336.field, "Tell" .. v344 .. "_" .. v345.n)
				v345[v345.n] = v346
				v_u_112(v346, v344, 0)
				v346.s = 4
				v346.im.Size = v_u_16(4, 4)
				v346.im.ImageTransparency = 0.99
				v346.im.Visible = true
			end
			if v346.im.IsLoaded then
				v_u_112(v346, v344, (p337 - 1) % 9 * 16 + p338)
				local v347 = v_u_13(p341 * 0.5) * 2
				local v348 = v_u_13(p342 * 0.5) * 2
				v346.im.Size = v_u_16(v347, v348)
				v_u_118(v346, v_u_13(p339 * 0.5) * 2 - v347 * 0.5, v_u_13(p340 * 0.5) * 2 - v348 * 0.5)
				v346.im.ImageTransparency = 1 - v_u_14(p343, 0, 1)
				v346.im.Visible = true
			end
		end
	else
		return
	end
end
local function v_u_367(p350, p351, p352, p353, p354, p355) -- name: gather
	-- upvalues: (copy) v_u_335, (copy) v_u_334, (copy) v_u_349, (copy) v_u_15
	local v356 = p351 == 21 and 5 or (p351 == 22 and 2 or (p351 == 23 and 2 or (p351 == 24 and 4 or 3)))
	local v357 = p350.b.abyss and 1.12 or 1
	for v358 = 1, v356 do
		local v359 = 6.283185307179586 * v358 / v356 + p355 * (p351 == 24 and -5 or 3)
		local v360 = (79 - 49 * p354) * v357
		local v361 = v_u_335(v359) * v360
		local v362 = v_u_334(v359) * v360 * 0.66
		local v363 = 39 + 17 * p354
		local v364 = 39 + 17 * p354
		if p351 == 22 then
			v361 = (v358 == 1 and -1 or 1) * v360
			v362 = 12 - 19 * p354
			v363 = 55
			v364 = 87
		elseif p351 == 23 then
			v361 = (v358 == 1 and -1 or 1) * v360 * 0.75
			v362 = -v361 * 0.59
			v363 = 87
			v364 = 28
		elseif p351 == 25 or p351 == 29 then
			v362 = v_u_334(v359) * v360 * 0.57 + v361 * (p351 == 29 and 0.49 or -0.36)
			v363 = 47
			v364 = 47
		end
		local v365 = v_u_349
		local v366 = v_u_15(p354 * 4)
		v365(p350, p351, math.min(3, v366), p352 + v361, p353 + v362, v363, v364, 0.48 + 0.41 * p354)
	end
end
local function v_u_387(p368, p369, p370, p371, p372, p373, p374, p375) -- name: wake
	-- upvalues: (copy) v_u_334, (copy) v_u_349, (copy) v_u_15
	for v376 = 1, 4 do
		local v377 = p374 - v376 * 0.081
		if v377 < 0 then
			break
		end
		local v378 = v_u_334(v377 * 3.141592653589793)
		local v379 = p369 == 21 and 58 or (p369 == 23 and 0 or (p369 == 24 and -26 or 31))
		local v380 = p370 + (p372 - p370) * v377
		local v381 = p371 + (p373 - p371) * v377 - v378 * v379
		local v382 = p375 * (1 - v376 * 0.145)
		if p369 == 21 then
			v381 = v381 + v_u_334(v377 * 9) * 14
		elseif p369 == 24 then
			v381 = v381 + v_u_334(v377 * 11) * 31
		elseif p369 == 25 or p369 == 29 then
			v381 = v381 + v_u_334(v377 * 14) * 22
		end
		local v383
		if p369 == 23 then
			v383 = v382 * 1.46 or v382
		else
			v383 = v382
		end
		local v384 = p369 == 23 and v382 * 0.4 or v382 * 0.89
		local v385 = v_u_349
		local v386 = v_u_15(v377 * 3)
		v385(p368, p369, math.min(2, v386) + 4, v380, v381, v383, v384, 0.72 - v376 * 0.125)
	end
end
local function v_u_404(p388, p389, p390) -- name: finish
	-- upvalues: (copy) v_u_334, (copy) v_u_321, (copy) v_u_15, (copy) v_u_13, (copy) v_u_335, (copy) v_u_349
	local v391 = p389.id
	local v392 = 1 - (1 - p390) ^ 3
	local v393 = p389.x
	local v394 = p389.y
	local v395 = p389.size * (0.77 + 0.33 * v392)
	if v391 == 21 then
		v394 = v394 - 27 * v392
	elseif v391 == 22 then
		v394 = v394 - 10 * v392
	elseif v391 == 23 then
		v393 = v393 - 38 * (v392 - 0.37)
	elseif v391 == 24 then
		v394 = v394 - v_u_334(p390 * 3.141592653589793) * 17
	elseif v391 == 25 or v391 == 29 then
		v395 = v395 * (v_u_334(p390 * 3.141592653589793) * 0.11 + 1)
	end
	v_u_321(p389, v391, v_u_15(p390 * 9) + 7, v393, v394, (v_u_13(v395)))
	if p389.priority >= 3 and p390 <= 0.84 then
		for v396 = -1, 1, 2 do
			local v397 = 24 + 77 * v392
			local v398 = v393 + v396 * v397
			local v399 = 56
			local v400 = 66
			local v401
			if v391 == 21 then
				v401 = v394 - (50 * v392 + v396 * 12)
			elseif v391 == 22 then
				v401 = v394 + (33 - 55 * v392)
				v399 = 50
				v400 = 99
			elseif v391 == 23 then
				v401 = v394 + v396 * v397 * 0.43
				v399 = 124
				v400 = 36
			elseif v391 == 24 then
				v398 = v393 + v396 * v397 * v_u_335(5 * p390)
				v401 = v394 + v396 * v397 * v_u_334(5 * p390) * 0.8
			else
				v401 = v394 - v396 * v397 * 0.38
			end
			local v402 = v_u_349
			local v403 = v_u_15(p390 * 4)
			v402(p388, v391, math.min(2, v403) + 4, v398, v401, v399, v400, 0.78 * (1 - p390) ^ 2)
		end
	end
end
local function v_u_418(p405, p406, p407, p408) -- name: winterWind
	-- upvalues: (copy) v_u_349, (copy) v_u_15, (copy) v_u_335, (copy) v_u_334
	if p405.effects and (p406.hp > 0 and p406.pose == "special") then
		local v409 = p408 - (p406.poseAt or 0)
		if v409 >= 0 and v409 <= 0.8 then
			local v410 = v409 / 0.8
			local v411 = (p407.px or p407.x) + 65
			local v412 = (p407.py or p407.y) + 113
			for v413 = 0, 5 do
				local v414 = v413 * 3.141592653589793 / 3 + v409 * 4
				local v415 = 87 - 47 * v410
				local v416 = v_u_349
				local v417 = v_u_15(v410 * 4)
				v416(p405, 24, math.min(3, v417), v411 + v_u_335(v414) * v415, v412 + v_u_334(v414) * v415 * 0.74, 58, 56, 0.56 + 0.34 * v410)
			end
		end
	else
		return
	end
end
local function v_u_443(p419, p420) -- name: dispatch
	-- upvalues: (copy) v_u_5, (copy) v_u_313
	local v421 = p420[1]
	local v422 = p420[2]
	local v423 = p420[3]
	local v424 = p420[4]
	local v425 = p420[5]
	if v421 == "spirit" then
		if p419.spirit then
			p419.spirit:cue(v422, v423, v424, v425)
		end
		return
	end
	local v426 = p419.actors[v422]
	if not v426 then
		return
	end
	local v427 = v426.x + v426.size * 0.5
	local v428 = v426.y + v426.size * 0.57
	local v429 = v_u_5.move(v422)
	local v430 = p419.gateFX
	if v430 then
		if p419.gateFX.id == v422.id then
			v430 = p419.gateFX
		else
			v430 = false
		end
	end
	if v421 == "hurt" then
		if v425 - (v426.injured or -1) > 0.18 then
			v426.injured = v425
			p419:burst(33, v427, v428, v424 and 108 or 68, 0.27, 1)
			return
		end
		return
	elseif v421 == "hit" then
		local v431 = p419.allies[v423.slot]
		local v432, v433, v434, v435, v436, v437, v438
		if p419.party and v423 then
			v432, v433 = p419.party:point(v423)
			if v432 then
				if v431 then
					v431.hurt = p419.time
					v434 = p419.party
					if v434 then
						v434 = p419.party.v.views[v423.id]
					end
					if v434 then
						v434.hitAt = v425
						v434.push = -10
					end
				end
				p419.contacts = p419.contacts + 1
				if p419.modeFX and (p419.modeFX.id == v422.id and (p419.modeFX.charge and p419.modeFX.charge.fired == v425)) then
					return
				end
				if v430 then
					v430:trialHit(p419, v422, v423, v424, v425, v432, v433)
					if not v424 then
						v426.strike = v425
					end
					if v430:loaded() then
						if not (v424 or v430:ready()) then
							p419.mix:play(33, 1, v422)
						end
						return
					end
				end
				if p419.riftFX and (p419.riftFX.id == v422.id and not p419.b.winter) then
					p419.riftFX:impact(v424 and 3 or 2, v432, v433, v425, p419.time)
				end
				if v424 then
					if v422.boss and not p419.b.winter then
						if p419.b.eclipse then
							v435 = p419.b.phase == 3 and 39 or 47
						else
							v435 = ({
								44,
								45,
								46,
								47
							})[p419.b.zone]
						end
						p419.release:Release(v435, v427, v428, v432, v433, p419.time, 0.65)
					end
					if v426.hitAt == v425 then
						v436 = v426.lastTarget == v423
					else
						v436 = false
					end
					p419:burst(v429, v432, v433, v422.boss and (p419.b.abyss and 234 or 218) or 152, 0.57, 3, v436 and 0.12 or 0)
					v426.hitAt = v425
					v426.lastTarget = v423
					return
				end
				v437 = (v426.mode == "cut" or (v426.mode == "whip" or v426.mode == "rush")) and 35 or 33
				v426.strike = v425
				p419:burst(v437, v432, v433, v422.boss and 121 or 89, 0.32, 1)
				if not (p419.gateFX and p419.gateFX:ready()) and (not p419.riftFX or (p419.riftFX.id ~= v422.id or not p419.riftFX:ready())) then
					p419.mix:play(v437, 1, v422)
					return
				end
			else
				if v423 then
					v438 = p419.allies[v423.slot]
				else
					v438 = v423
				end
				if v438 then
					v432 = v438.x + 52
					v433 = v438.y + 51
				else
					v433 = 147
					v432 = 326
				end
				if v431 then
					v431.hurt = p419.time
					v434 = p419.party
					if v434 then
						v434 = p419.party.v.views[v423.id]
					end
					if v434 then
						v434.hitAt = v425
						v434.push = -10
					end
				end
				p419.contacts = p419.contacts + 1
				if p419.modeFX and (p419.modeFX.id == v422.id and (p419.modeFX.charge and p419.modeFX.charge.fired == v425)) then
					return
				end
				if v430 then
					v430:trialHit(p419, v422, v423, v424, v425, v432, v433)
					if not v424 then
						v426.strike = v425
					end
					if v430:loaded() then
						if not (v424 or v430:ready()) then
							p419.mix:play(33, 1, v422)
						end
						return
					end
				end
				if p419.riftFX and (p419.riftFX.id == v422.id and not p419.b.winter) then
					p419.riftFX:impact(v424 and 3 or 2, v432, v433, v425, p419.time)
				end
				if v424 then
					if v422.boss and not p419.b.winter then
						if p419.b.eclipse then
							v435 = p419.b.phase == 3 and 39 or 47
						else
							v435 = ({
								44,
								45,
								46,
								47
							})[p419.b.zone]
						end
						p419.release:Release(v435, v427, v428, v432, v433, p419.time, 0.65)
					end
					if v426.hitAt == v425 then
						v436 = v426.lastTarget == v423
					else
						v436 = false
					end
					p419:burst(v429, v432, v433, v422.boss and (p419.b.abyss and 234 or 218) or 152, 0.57, 3, v436 and 0.12 or 0)
					v426.hitAt = v425
					v426.lastTarget = v423
					return
				end
				v437 = (v426.mode == "cut" or (v426.mode == "whip" or v426.mode == "rush")) and 35 or 33
				v426.strike = v425
				p419:burst(v437, v432, v433, v422.boss and 121 or 89, 0.32, 1)
				if not (p419.gateFX and p419.gateFX:ready()) and (not p419.riftFX or (p419.riftFX.id ~= v422.id or not p419.riftFX:ready())) then
					p419.mix:play(v437, 1, v422)
					return
				end
			end
		else
			if v423 then
				v438 = p419.allies[v423.slot]
			else
				v438 = v423
			end
			if v438 then
				v432 = v438.x + 52
				v433 = v438.y + 51
			else
				v433 = 147
				v432 = 326
			end
			if v431 then
				v431.hurt = p419.time
				v434 = p419.party
				if v434 then
					v434 = p419.party.v.views[v423.id]
				end
				if v434 then
					v434.hitAt = v425
					v434.push = -10
				end
			end
			p419.contacts = p419.contacts + 1
			if p419.modeFX and (p419.modeFX.id == v422.id and (p419.modeFX.charge and p419.modeFX.charge.fired == v425)) then
				return
			end
			if v430 then
				v430:trialHit(p419, v422, v423, v424, v425, v432, v433)
				if not v424 then
					v426.strike = v425
				end
				if v430:loaded() then
					if not (v424 or v430:ready()) then
						p419.mix:play(33, 1, v422)
					end
					return
				end
			end
			if p419.riftFX and (p419.riftFX.id == v422.id and not p419.b.winter) then
				p419.riftFX:impact(v424 and 3 or 2, v432, v433, v425, p419.time)
			end
			if v424 then
				if v422.boss and not p419.b.winter then
					if p419.b.eclipse then
						v435 = p419.b.phase == 3 and 39 or 47
					else
						v435 = ({
							44,
							45,
							46,
							47
						})[p419.b.zone]
					end
					p419.release:Release(v435, v427, v428, v432, v433, p419.time, 0.65)
				end
				if v426.hitAt == v425 then
					v436 = v426.lastTarget == v423
				else
					v436 = false
				end
				p419:burst(v429, v432, v433, v422.boss and (p419.b.abyss and 234 or 218) or 152, 0.57, 3, v436 and 0.12 or 0)
				v426.hitAt = v425
				v426.lastTarget = v423
				return
			end
			v437 = (v426.mode == "cut" or (v426.mode == "whip" or v426.mode == "rush")) and 35 or 33
			v426.strike = v425
			p419:burst(v437, v432, v433, v422.boss and 121 or 89, 0.32, 1)
			if not (p419.gateFX and p419.gateFX:ready()) and (not p419.riftFX or (p419.riftFX.id ~= v422.id or not p419.riftFX:ready())) then
				p419.mix:play(v437, 1, v422)
				return
			end
		end
		return
	elseif v421 == "cast" then
		p419.casts = p419.casts + 1
		v426.release = v425
		v426.strike = nil
		v426.charging = nil
		if not (p419.gateFX and p419.gateFX:ready()) and (not p419.riftFX or (p419.riftFX.id ~= v422.id or not p419.riftFX:ready())) then
			p419.mix:play(v429, 3, v422)
		end
		if v424 and (v422.boss and (not p419.b.winter and (not p419.b.eclipse and p419.b.zone == 2))) then
			if p419.riftFX then
				p419.riftFX:impact(3, v427, v428, v425, p419.time)
			end
			p419.release:Release(45, v427, v428, v427, v428, p419.time, 0.83)
		end
		if v424 then
			p419:burst(v429, v427, v428, v422.boss and 226 or 196, 0.6, 3)
			return
		end
		return
	else
		if v421 == "seal" then
			local v439 = p419.b.eclipse and 25 + v423.k or 20 + v423.k
			v426.release = v425
			if v430 then
				v430:resolve(p419, v423, v424, v425, v_u_313)
				if not v424 and v430:loaded() then
					if not v430:ready() then
						p419.mix:play(v439, 3, v422)
					end
					return
				end
			end
			if v424 then
				p419.interrupts = p419.interrupts + 1
				p419:burst(32, p419.goalX or 552, p419.goalY or 100, 165, 0.5, 3)
				p419.mix:play(32, 3, v422)
			else
				p419:burst(v439, p419.goalX or 552, p419.goalY or 100, 202, 0.62, 3)
				p419.mix:play(v439, 3, v422)
				for _, v440 in pairs(p419.allies) do
					if v440.u.hp <= 0 or not p419.b.eclipse and (v423.k ~= 1 and (v423.k ~= 4 and (v423.k ~= 3 or not v423.marks[v440.u]))) then
						continue
					end
					p419:burst(v423.k == 3 and not p419.b.eclipse and 36 or v439, v440.x + 52, v440.y + 51, 108, 0.49, 2, 0.07)
				end
			end
		end
		if v421 == "sting" then
			local v441, v442
			if p419.party and v423 then
				v441, v442 = p419.party:point(v423)
				if v441 then
					p419:burst(22, v441, v442, 125, 0.48, 2)
				else
					if v423 then
						v423 = p419.allies[v423.slot]
					end
					if v423 then
						v441 = v423.x + 52
						v442 = v423.y + 51
					else
						v441 = 326
						v442 = 147
					end
					p419:burst(22, v441, v442, 125, 0.48, 2)
				end
			else
				if v423 then
					v423 = p419.allies[v423.slot]
				end
				if v423 then
					v441 = v423.x + 52
					v442 = v423.y + 51
				else
					v441 = 326
					v442 = 147
				end
				p419:burst(22, v441, v442, 125, 0.48, 2)
				return
			end
		else
			if v421 == "cancel" then
				v426.charging = nil
				v426.release = nil
				v426.strike = nil
				v426.injured = v425
				if v430 then
					v430:cancel()
				end
				p419.mix:muteSource(v422)
				p419.mix:play(32, 2, v422)
				p419:burst(32, v427, v428, 130, 0.4, 2)
				p419.interrupts = p419.interrupts + 1
				return
			end
			if v421 == "heal" then
				p419:burst(30, v427, v428, 146, 0.5, 2)
				p419.mix:play(30, 1, v422)
			end
			return
		end
	end
end
local function v_u_458(p444, p445) -- name: swing
	-- upvalues: (copy) v_u_15, (copy) v_u_14
	local v446 = p444.mode
	local v447 = v446 == "rush" and 113 or (v446 == "bound" and 83 or (v446 == "snap" and 64 or (v446 == "cut" and 81 or (v446 == "smash" and 52 or (v446 == "whip" and 42 or 18)))))
	local v448 = v446 == "bound" and 46 or (v446 == "rush" and 17 or (v446 == "smash" and 22 or 5))
	if p444.size >= 200 then
		v448 = math.min(v448, 7)
	end
	if p445 < 0.33 then
		local v449 = p445 / 0.33
		local v450 = v_u_15(v449 * 2) + 10
		local v451 = 9 - (9 + v447) * v449 * v449
		local v452 = v449 * 3.141592653589793
		return v450, v451, -math.sin(v452) * v448
	end
	local v453 = v_u_14((p445 - 0.33) / 0.67, 0, 1)
	local v454 = v_u_15(v453 * 4)
	local v455 = math.min(3, v454) + 12
	local v456 = -v447 * (1 - v453 * v453 * (3 - v453 * 2))
	local v457 = v453 * 3.141592653589793
	return v455, v456, math.sin(v457) * 2
end
local function v_u_512(p459, p460, p461, p462) -- name: animate
	-- upvalues: (copy) v_u_6, (copy) v_u_418, (copy) v_u_313, (copy) v_u_5, (copy) v_u_16, (copy) v_u_133, (copy) v_u_13, (copy) v_u_119, (copy) v_u_15, (copy) v_u_458, (copy) v_u_14, (copy) v_u_17, (copy) v_u_10, (copy) v_u_334, (copy) v_u_387, (copy) v_u_321, (copy) v_u_367
	local v463 = p459.b
	if v463.winter then
		local v464 = p459.modeFX
		if v464 then
			if p459.modeFX.id == p460.id then
				v464 = p459.modeFX.charge
			else
				v464 = false
			end
		end
		local v465 = v464 and v464.fired
		if v465 then
			if p460.pose == "special" then
				v465 = p460.poseAt == v464.fired
			else
				v465 = false
			end
		end
		if v465 then
			p461.poseAt = p460.poseAt
		end
		v_u_6.draw(p459, p460, p461, p462)
		if not v465 then
			v_u_418(p459, p460, p461, p462)
		end
		if p459.riftFX then
			p459.riftFX:winter(p459, p460, p461, p462, v_u_313)
		end
		return
	end
	local v466 = v_u_5.move(p460)
	if v463.eclipse and p461.page ~= v_u_5.rows[v_u_5.key(p460)][1] then
		local v467 = v_u_5.rows[v_u_5.key(p460)]
		p461.mode = v467[3]
		p461.y = p459:feet(p460, p461.size)
		if p459.mount then
			if not p459.bank[v467[1]][1].im.IsLoaded then
				return
			end
			p461.im.Name = "Standby"
			p461.im.Visible = false
			p461.im = p459:acquire(p460, p461.x, p461.y, p461.size)
			p461.page = v467[1]
			p461.frame = nil
		end
	end
	local v468 = p461.glow
	if v468.im.IsLoaded then
		v468.im.Visible = false
	elseif v468.s ~= 4 or not v468.im.Visible then
		v468.s = 4
		v468.im.Size = v_u_16(4, 4)
		v468.im.ImageTransparency = 0.99
		v468.im.Visible = true
	end
	if p459.mount then
		if p461.im.IsLoaded and (p461.cover or p461.im.Size.X.Offset <= 4) then
			p461.im.Size = v_u_16(p461.size, p461.size)
			p461.im.ImageTransparency = 0
			if p461.cover then
				p461.cover:Destroy()
				p461.cover = nil
			end
		end
		if p461.cover and p460.hp <= 0 then
			p461.cover:Destroy()
			p461.cover = nil
		end
	end
	if p461.shadow and p461.shadow.Visible ~= (p460.hp > 0) then
		p461.shadow.Visible = p460.hp > 0
	end
	if p460.hp <= 0 then
		if not p461.dead then
			p461.dead = p459.time
			p459.defeats = p459.defeats + 1
			p459.mix:muteSource(p460)
			p459:burst(34, p461.x + p461.size * 0.5, p461.y + p461.size * 0.6, p461.size, 0.5, 2)
			p459.mix:play(34, p460.boss and 3 or 1, p460)
		end
		local v469 = (p459.time - p461.dead) / 0.34
		if v469 >= 1 then
			p461.im.Visible = false
		else
			v_u_133(p461, p460, v469 < 0.42 and 18 or 19, v_u_13(v469 * 9), (v_u_13(v469 * 6)))
			p461.im.ImageTransparency = v469 * v469
		end
	end
	if p461.dead then
		p461.dead = nil
		p461.im.Visible = true
		p461.im.ImageTransparency = 0
	end
	if (p460.shield or 0) > p461.lastShield + 0.5 then
		p459:burst(31, p461.x + p461.size * 0.5, p461.y + p461.size * 0.5, p461.size, 0.49, 2)
		p459.mix:play(31, 1, p460)
	end
	p461.lastShield = p460.shield or 0
	local v470 = p460.status.stun or (p460.status.freeze or p460.status.timestop)
	local v471 = v463.eclipse and p460.boss
	if v471 then
		if v463.phase == 3 then
			v471 = (p460.moveNo or 0) % 3 == 2
		else
			v471 = false
		end
	end
	local v472 = p460.castAt or p460.boss and v463.far and v463.far.at
	if not v472 then
		if v471 then
			if p460.nextAt - p462 < 0.8 then
				v472 = p460.nextAt
			else
				v472 = false
			end
		else
			v472 = v471
		end
	end
	local v473 = v463.goal
	if v473 then
		if v463.goal.owner == p460 then
			v473 = v463.goal
		else
			v473 = false
		end
	end
	local v474 = v472 and (v472 - p462 or 100) or 100
	local v475 = p462 - (p461.release or -10)
	local v476 = p460.nextAt or 0
	local v477 = p460.busy or 0
	local v478 = math.max(v476, v477) - p462
	local v479 = p462 - (p461.strike or -10)
	local v480 = p462 - (p461.injured or -2)
	local v481 = p462 * (p461.mode == "float" and 6.5 or 5) + (p460.slot or 0) * 2
	local v482 = v_u_119[v_u_15(v481) % 6 + 1]
	local v483 = 0
	local v484
	if p461.mode == "float" or p461.mode == "open" then
		local v485 = v481 * 0.58
		v484 = math.sin(v485) * 4
	else
		v484 = 0
	end
	if v474 < 0.83 and p461.charging ~= v472 then
		p461.charging = v472
		p461.launched = nil
		p461.aim = nil
		if not (p459.gateFX and p459.gateFX:ready()) and (not p459.riftFX or (p459.riftFX.id ~= p460.id or not p459.riftFX:ready())) then
			p459.mix:play(36 + v_u_5.channels[v466], 2, p460)
		end
	elseif not v472 then
		p461.charging = nil
	end
	if v470 then
		v482 = 17
	elseif v474 < 0.78 then
		if v474 < 0.25 then
			v482, v483, v484 = v_u_458(p461, v_u_14(1 - v474 / 0.25, 0, 1) * 0.33)
		elseif v474 < 0.45 then
			v482 = v_u_15(p462 * 12) % 2 + 8
			v483 = 9
		else
			local v486 = v_u_15((0.78 - v474) * 12)
			v482 = math.min(3, v486) + 4
			v483 = (v482 - 4) * 3
		end
	elseif v475 < 0.45 then
		v482, v483, v484 = v_u_458(p461, 0.33 + 0.67 * v475 / 0.45)
	elseif v479 < 0.31 then
		local v487
		v482, v487, v484 = v_u_458(p461, 0.33 + 0.67 * v479 / 0.31)
		v483 = v487 * 0.74
	elseif v472 or (v478 > 0.28 or v473 and (v463.eclipse and not v473.final)) or not p460.elite and (not p460.boss and ((p460.moveNo or 0) + 1) % 3 == 0) then
		if v480 < 0.15 then
			v482 = v480 < 0.065 and 16 or 17
			v483 = 6 * (1 - v480 / 0.15)
		elseif v472 or v473 and v473.untilAt - p462 < 0.65 then
			v482 = v_u_15(p462 * 6) % 3 + 6
		end
	elseif v478 > 0.12 then
		local v488 = (0.28 - v478) * 24
		local v489 = math.floor(v488)
		v482 = math.min(3, v489) + 4
		v483 = (v482 - 4) * 2
	else
		local v490
		v482, v490, v484 = v_u_458(p461, v_u_14(1 - v478 / 0.12, 0, 1) * 0.33)
		v483 = v490 * 0.74
	end
	local v491, v492 = v_u_133(p461, p460, v482, v483, v484)
	if p459.riftFX and p459.riftFX.id == p460.id then
		p459.riftFX:dungeon(v463, p460, p461, v491, v492, v478, p462, v470)
	end
	if p459.gateFX and p459.gateFX.id == p460.id then
		p459.gateFX:trial(p459, p460, p461, v491, v492, v478, p462, v470, v_u_313)
	end
	if p461.shadow and v483 ~= p461.lastDX then
		p461.lastDX = v483
		p461.shadow.Position = v_u_16(p461.x + 0.5 * p461.size + v483, 217)
	end
	local v493 = v470 and Color3.fromRGB(148, 210, 255) or (v480 < 0.085 and p459.flash and Color3.fromRGB(255, 179, 157) or v_u_17)
	if p461.im.ImageColor3 ~= v493 then
		p461.im.ImageColor3 = v493
	end
	if not v472 or (v470 or p459.gateFX and p459.gateFX:loaded()) then
		return
	end
	local v494 = p460.boss and (v463.abyss and 158 or 144) or 88
	if v474 <= 0.24 and (not p460.boss or (v463.eclipse or v463.zone ~= 2)) then
		if not p461.launched then
			p461.launched = true
			p461.aim = v_u_10.aim(v463, p460)
			if v471 or p460.boss and (not v463.eclipse and v463.zone == 3) then
				local v495 = p459.allies[2]
				local v496 = p459.allies[3]
				p461.aim = v495 and (v495.u.hp > 0 and v495.u) or (v496 and (v496.u.hp > 0 and v496.u) or nil)
			end
			p461.ox = v491
			p461.oy = v492
			if not (p459.gateFX and p459.gateFX:ready()) and (not p459.riftFX or (p459.riftFX.id ~= p460.id or not p459.riftFX:ready())) then
				p459.mix:play(42 + v_u_5.flight[v466], 2, p460)
			end
		end
		if not p461.aim then
			return
		end
		local v497 = v_u_14(1 - v474 / 0.24, 0, 1)
		local v498 = p461.aim
		local v499, v500, v501, v502, v503, v504, v505, v506, v507, v508
		if p459.party and v498 then
			v499, v500 = p459.party:point(v498)
			if v499 then
				if p459.effects then
					v501 = p461.ox + (v499 - p461.ox) * v497
					v502 = p461.oy + (v500 - p461.oy) * v497 - v_u_334(v497 * 3.141592653589793) * 24
					if p460.boss then
						v503 = p461.ox
						v504 = p461.oy
						v505 = v_u_334(v497 * 3.141592653589793)
						v506 = v466 == 21 and 58 or (v466 == 23 and 0 or (v466 == 24 and -26 or 31))
						v501 = v503 + (v499 - v503) * v497
						v502 = v504 + (v500 - v504) * v497 - v505 * v506
						v_u_387(p459, v466, p461.ox, p461.oy, v499, v500, v497, v494)
					end
					v507 = v_u_321
					v508 = v_u_15(v497 * 3)
					v507(v468, v466, math.min(2, v508) + 4, v501, v502, v494)
					return
				end
			else
				if v498 then
					v498 = p459.allies[v498.slot]
				end
				if v498 then
					v499 = v498.x + 52
					v500 = v498.y + 51
				else
					v499 = 326
					v500 = 147
				end
				if p459.effects then
					v501 = p461.ox + (v499 - p461.ox) * v497
					v502 = p461.oy + (v500 - p461.oy) * v497 - v_u_334(v497 * 3.141592653589793) * 24
					if p460.boss then
						v503 = p461.ox
						v504 = p461.oy
						v505 = v_u_334(v497 * 3.141592653589793)
						v506 = v466 == 21 and 58 or (v466 == 23 and 0 or (v466 == 24 and -26 or 31))
						v501 = v503 + (v499 - v503) * v497
						v502 = v504 + (v500 - v504) * v497 - v505 * v506
						v_u_387(p459, v466, p461.ox, p461.oy, v499, v500, v497, v494)
					end
					v507 = v_u_321
					v508 = v_u_15(v497 * 3)
					v507(v468, v466, math.min(2, v508) + 4, v501, v502, v494)
					return
				end
			end
		else
			if v498 then
				v498 = p459.allies[v498.slot]
			end
			if v498 then
				v499 = v498.x + 52
				v500 = v498.y + 51
			else
				v499 = 326
				v500 = 147
			end
			if p459.effects then
				v501 = p461.ox + (v499 - p461.ox) * v497
				v502 = p461.oy + (v500 - p461.oy) * v497 - v_u_334(v497 * 3.141592653589793) * 24
				if p460.boss then
					v503 = p461.ox
					v504 = p461.oy
					v505 = v_u_334(v497 * 3.141592653589793)
					v506 = v466 == 21 and 58 or (v466 == 23 and 0 or (v466 == 24 and -26 or 31))
					v501 = v503 + (v499 - v503) * v497
					v502 = v504 + (v500 - v504) * v497 - v505 * v506
					v_u_387(p459, v466, p461.ox, p461.oy, v499, v500, v497, v494)
				end
				v507 = v_u_321
				v508 = v_u_15(v497 * 3)
				v507(v468, v466, math.min(2, v508) + 4, v501, v502, v494)
				return
			end
			return
		end
	else
		if p459.effects then
			local v509 = v474 > 0.75 and v_u_15(p462 * 5) % 2 or v_u_14(v_u_15((0.75 - v474) * 8), 0, 3)
			if p460.boss and v474 < 0.84 then
				local v510 = v_u_14(1 - (v474 - 0.24) / 0.6, 0, 1)
				v_u_367(p459, v466, v491, v492, v510, p462)
				v494 = v_u_13(v494 * (v510 * 0.27 + 0.73))
			end
			local v511 = v_u_321
			if v474 > 0.75 then
				v494 = v_u_13(v494 * 0.54) or v494
			end
			v511(v468, v466, v509, v491, v492, v494)
		end
		return
	end
end
function v_u_18.draw(p513, p514, p515, p516) -- name: draw
	-- upvalues: (copy) v_u_443, (copy) v_u_512, (copy) v_u_14, (copy) v_u_15, (copy) v_u_16, (copy) v_u_321, (copy) v_u_13, (copy) v_u_349, (copy) v_u_335, (copy) v_u_334, (copy) v_u_5, (copy) v_u_404
	if p513.closed then
		return
	else
		local v517 = p513.b
		p513.mix:update(p514, p515, v517.paused)
		if p513.riftFX then
			local v518 = p513.riftFX
			local v519 = v517.paused
			if not v519 then
				if v517.choice == nil then
					v519 = false
				else
					v519 = v517.choice ~= false
				end
			end
			v518:sync(p515, v519)
		end
		if p513.gateFX then
			local v520 = p513.gateFX
			local v521 = v517.paused
			if not v521 then
				if v517.choice == nil then
					v521 = false
				else
					v521 = v517.choice ~= false
				end
			end
			v520:sync(p515, v521)
		end
		p513.effects = p513.c.p.settings.fx ~= false
		p513.flash = p513.c.p.settings.flash ~= false
		if not v517.paused or (not p513.started or (#p513.q ~= 0 or (not p513.wasPaused or p513.pausedFx ~= p513.effects))) then
			p513.pausedFx = p513.effects
			p513.wasPaused = v517.paused
			p513.started = true
			local v522 = v517.time + ((v517.paused or (v517.choice or v517.done)) and 0 or (p516 or 0))
			if not v517.paused then
				p513.time = p513.time + p514 * math.min(p515, 1.85)
			end
			for _, v523 in pairs(p513.layers) do
				v523.n = 0
			end
			local v524 = p513.modeFX
			if v524 then
				v524:trialStep(p513, v522, p515)
			end
			for _, v525 in ipairs(p513.q) do
				v_u_443(p513, v525)
			end
			local v526 = p513.q
			table.clear(v526)
			p513.release:Paint(p513.time, p513.effects, true)
			for v527, v528 in pairs(p513.actors) do
				if v524 and v524.id == v527.id then
					v524:restore(v528)
					v_u_512(p513, v527, v528, v522)
					if not v524.charge then
						continue
					end
					v524:trialPose(p513, v528)
				else
					v_u_512(p513, v527, v528, v522)
				end
			end
			if v524 then
				local v529 = p513.effects
				if v529 then
					v529 = not v517.done
				end
				v524:paint(v529)
			end
			if p513.riftFX then
				if v517.done or v517.chief and v517.chief.hp <= 0 then
					p513.riftFX:cancel()
				end
				p513.riftFX:paint(v522, p513.time, p513.effects)
			end
			if p513.gateFX then
				if v517.done or v517.chief and v517.chief.hp <= 0 then
					p513.gateFX:cancel()
					p513.gateFX.cx = nil
				end
				local v530 = p513.gateFX
				local v531 = p513.time
				local v532 = p513.effects
				if v532 then
					v532 = p513.gateFX:loaded()
				end
				v530:paint(v522, v531, v532)
			end
			if p513.party then
				p513.party:draw(p514, p515, v522)
				p513.spirit:draw(v522)
			end
			local v533 = v517.goal
			if v533 and (p513.effects and not (p513.gateFX and p513.gateFX:loaded())) then
				local v534 = v517.eclipse and 25 + v533.k or 20 + v533.k
				local v535 = v_u_14(1 - (v533.untilAt - v522) * 0.6, 0, 1)
				local v536 = v_u_15((v534 - 1) / 9) + 4
				local v537 = p513.seals[13 - v536]
				if v537.im.IsLoaded then
					v537.im.Visible = false
				elseif v537.s ~= 4 or not v537.im.Visible then
					v537.s = 4
					v537.im.Size = v_u_16(4, 4)
					v537.im.ImageTransparency = 0.99
					v537.im.Visible = true
				end
				v_u_321(p513.seals[v536], v534, v535 == 0 and v_u_15(v522 * 5) % 2 or v_u_15(v535 * 2) + 2, p513.goalX or 552, p513.goalY or 100, (v_u_13(v535 * 24 + 141)))
				if v533.owner and (v533.owner.boss and v535 > 0) then
					local v538 = p513.goalX or 552
					local v539 = p513.goalY or 100
					for v540 = 0, 3 do
						local v541 = 1.5707963267948966 * v540 + v522 * (v517.eclipse and -2.5 or 2)
						local v542 = 110 - v535 * 34
						local v543 = v_u_349
						local v544 = v_u_15(v535 * 4)
						v543(p513, v534, math.min(3, v544), v538 + v_u_335(v541) * v542, v539 + v_u_334(v541) * v542 * 0.67, 47, 47, v535 * 0.68)
					end
				end
				if v533 ~= p513.goal then
					p513.mix:play(36 + v_u_5.channels[v534], 2, v533.owner)
				end
			elseif not v517.winter then
				local v545 = p513.seals[6]
				if v545.im.IsLoaded then
					v545.im.Visible = false
				elseif v545.s ~= 4 or not v545.im.Visible then
					v545.s = 4
					v545.im.Size = v_u_16(4, 4)
					v545.im.ImageTransparency = 0.99
					v545.im.Visible = true
				end
				local v546 = p513.seals[7]
				if v546.im.IsLoaded then
					v546.im.Visible = false
				elseif v546.s ~= 4 or not v546.im.Visible then
					v546.s = 4
					v546.im.Size = v_u_16(4, 4)
					v546.im.ImageTransparency = 0.99
					v546.im.Visible = true
				end
			end
			p513.goal = v533
			for _, v547 in ipairs(p513.pool) do
				if v547.life <= 0 then
					continue
				end
				local v548 = (p513.time - v547.start) / v547.life
				if v548 >= 1 or not p513.effects then
					if v547.im.IsLoaded then
						v547.im.Visible = false
					elseif v547.s ~= 4 or not v547.im.Visible then
						v547.s = 4
						v547.im.Size = v_u_16(4, 4)
						v547.im.ImageTransparency = 0.99
						v547.im.Visible = true
					end
					v547.life = 0
				else
					if v548 < 0 then
						continue
					end
					if v547.id >= 21 and (v547.id <= 29 and (v517.eclipse or (v517.chief or v517.winter))) and v547.priority >= 2 then
						v_u_404(p513, v547, v548)
					else
						v_u_321(v547, v547.id, v_u_15(v548 * 9) + 7, v547.x, v547.y, v547.size)
					end
				end
			end
			for _, v549 in pairs(p513.layers) do
				for v550 = v549.n + 1, #v549 do
					if not v549[v550].im.Visible then
						continue
					end
					local v551 = v549[v550]
					if v551.im.IsLoaded then
						v551.im.Visible = false
					else
						if v551.s == 4 and v551.im.Visible then
							continue
						end
						v551.s = 4
						v551.im.Size = v_u_16(4, 4)
						v551.im.ImageTransparency = 0.99
						v551.im.Visible = true
					end
				end
			end
		end
	end
end
function v_u_18.close(p552) -- name: close
	if not p552.closed then
		p552.closed = true
		if p552.b.fxQueue == p552.q then
			p552.b.fxQueue = nil
		end
		if p552.spirit then
			p552.spirit:close()
		end
		if p552.party then
			p552.party:close()
		end
		if p552.riftFX then
			p552.riftFX:close()
			p552.riftFX = nil
		end
		if p552.gateFX then
			p552.gateFX:close()
			p552.gateFX = nil
		end
		if p552.modeFX then
			p552.modeFX:close()
			p552.modeFX = nil
			p552.modeUnit = nil
		end
		p552.mix:close()
		p552.release:Destroy()
		for _, v553 in pairs(p552.layers) do
			for _, v554 in ipairs(v553) do
				v554.im:Destroy()
			end
		end
		for _, v555 in ipairs(p552.pool) do
			v555.im:Destroy()
		end
		for _, v556 in pairs(p552.actors) do
			v556.glow.im:Destroy()
		end
		for _, v557 in pairs(p552.seals) do
			v557.im:Destroy()
		end
		local v558 = p552.q
		table.clear(v558)
	end
end
return v_u_18
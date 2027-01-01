-- Path : ReplicatedStorage.ManhwaPixel.SheetQueue
local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("RunService"):IsClient()
local v_u_3 = {}
local v_u_4 = {}
local v_u_5 = {}
local v_u_6 = false
local function v_u_10() -- name: pump
	-- upvalues: (ref) v_u_6, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_1
	if not v_u_6 then
		v_u_6 = true
		task.spawn(function()
			-- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_2, (ref) v_u_1, (ref) v_u_6
			while true do
				local v7 = table.remove(v_u_4, 1) or table.remove(v_u_5, 1)
				if not v7 then
					break
				end
				local v_u_8 = v7[1]
				if not v_u_8.Parent or v_u_8.Image ~= "" then
					continue
				end
				v_u_8.Image = v7[2]
				if v_u_2 then
					task.spawn(function()
						-- upvalues: (ref) v_u_1, (copy) v_u_8
						local function v9()
							-- upvalues: (ref) v_u_1, (ref) v_u_8
							v_u_1:PreloadAsync({ v_u_8 })
						end
						pcall(v9)
					end)
				end
				task.wait(0.045)
			end
			v_u_6 = false
		end)
	end
end
function v_u_3.Add(p11, p12, p13) -- name: Add
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_10
	local v14 = p13 and v_u_4 or v_u_5
	table.insert(v14, { p11, p12 })
	task.defer(v_u_10)
end
function v_u_3.Pages(p15, p16, p17) -- name: Pages
	-- upvalues: (copy) v_u_3
	for v18, v19 in ipairs(p15) do
		v_u_3.Add(v19, p16[v18], p17)
	end
end
return v_u_3
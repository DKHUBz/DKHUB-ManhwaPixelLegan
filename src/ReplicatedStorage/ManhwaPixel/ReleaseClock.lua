-- Path : ReplicatedStorage.ManhwaPixel.ReleaseClock
local v1 = game:GetService("RunService"):IsStudio()
local v_u_2 = script.Parent
local v_u_7 = {
	["attribute"] = nil,
	["limitedSeconds"] = 1209600,
	["attribute"] = v1 and "Update2PreviewAt" or "Update2OpenedAt",
	["valid"] = function(p3) -- name: valid
		local v4
		if type(p3) == "number" and (p3 > 0 and p3 < 100000000000) then
			v4 = p3 % 1 == 0
		else
			v4 = false
		end
		return v4
	end,
	["get"] = function() -- name: get
		-- upvalues: (copy) v_u_2, (copy) v_u_7
		local v5 = v_u_2:GetAttribute(v_u_7.attribute)
		if v_u_7.valid(v5) then
			return v5
		else
			return nil
		end
	end,
	["waitForStart"] = function() -- name: waitForStart
		-- upvalues: (copy) v_u_7
		local v6 = os.clock() + 15
		while not v_u_7.get() and os.clock() < v6 do
			task.wait(0.2)
		end
		return v_u_7.get()
	end
}
return table.freeze(v_u_7)
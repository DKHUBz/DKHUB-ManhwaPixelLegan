-- Path : ReplicatedStorage.ManhwaPixel.ElementRepeat
local v_u_9 = {
	["more"] = function(p1) -- name: more
		if p1 then
			p1 = p1.total == 0 and true or p1.index < p1.total
		end
		return p1
	end,
	["prepare"] = function(p2, p3, p4, p5) -- name: prepare
		-- upvalues: (copy) v_u_9
		if p5.elementContinue == nil then
			if p5.mode ~= "element" then
				return true
			end
			if p3 and (p3.mode == "element" and not p3.done) or p5.elementFrom ~= nil and p5.elementFrom ~= (p3 and p3.id or 0) then
				return false, "AUTO STOPPED / BATTLE CHANGED"
			end
			local v6 = p5.elementRuns
			if v6 == nil or v6 == 1 then
				return true
			end
			if type(v6) == "number" and (v6 % 1 == 0 and (v6 >= 0 and (p2.elementKeys or 0) >= v6)) then
				local v7 = p5.elementSeries
				if type(v7) == "string" and (#p5.elementSeries == 36 and p5.elementFrom ~= nil) then
					if (p2.elementKeys or 0) < 1 then
						return false, "NEED 1 ELEMENTAL KEY"
					else
						return true, {
							["series"] = nil,
							["index"] = 1,
							["total"] = nil,
							["series"] = p5.elementSeries,
							["total"] = v6
						}
					end
				end
			end
			return false, "CHECK ROUND COUNT AND KEYS"
		else
			local v8
			if p3 then
				v8 = p3.elementRun
			else
				v8 = p3
			end
			if p5.mode == "element" and (p5.elementRuns == nil and (p5.elementFrom == nil and (v_u_9.more(v8) and (p3.id == p5.elementContinue and (p3.mode == "element" and (p3.element == p5.element and (v8.series == p5.elementSeries and (p3.done and (p3.win and (p3.rewarded and (p3.elementSettled and (not p3.lootBlocked and (p4 and (p4.mode == "element" and p4.win)))))))))))))) then
				if (p2.elementKeys or 0) < 1 then
					return false, "NEED 1 ELEMENTAL KEY"
				else
					return true, {
						["series"] = v8.series,
						["index"] = v8.index + 1,
						["total"] = v8.total
					}
				end
			else
				return false, "AUTO STOPPED / BATTLE CHANGED"
			end
		end
	end
}
return v_u_9
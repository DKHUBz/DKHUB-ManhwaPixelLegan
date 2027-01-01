-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.TradePolicy
return {
	["bind"] = function(p1, p_u_2, p_u_3, p_u_4) -- name: bind
		local v5 = not p1.nyGate
		assert(v5, "duplicate trade gate")
		p1.nyGate = true
		local v_u_6 = p1.Quote
		local v_u_7 = p1.DirectQuote
		local v_u_8 = p1.List
		local v_u_9 = p1.UnavailableGear
		local function v_u_13(p10, p11) -- name: isEvent
			-- upvalues: (copy) p_u_2
			if type(p11) ~= "table" then
				return false
			end
			if p11.kind == "fighter" then
				return p11.id == p_u_2.hero
			end
			if p11.kind ~= "gear" then
				return false
			end
			local v12 = p10.gear[p11.id] or (p10.gearStorage or {})[p11.id]
			if v12 then
				v12 = v12.def == p_u_2.weapon and true or v12.def == p_u_2.relic
			end
			return v12
		end
		function p1.Quote(p14, p15) -- name: Quote
			-- upvalues: (copy) v_u_13, (copy) v_u_6
			if v_u_13(p14, p15) then
				return nil, "NEW YEAR / DIRECT TRADE ONLY"
			else
				return v_u_6(p14, p15)
			end
		end
		function p1.DirectQuote(p16, p17) -- name: DirectQuote
			-- upvalues: (copy) v_u_13, (copy) v_u_7, (copy) p_u_3, (copy) p_u_4, (copy) v_u_6, (copy) p_u_2
			if not v_u_13(p16, p17) then
				return v_u_7(p16, p17)
			end
			local v18
			if p_u_3 == nil then
				v18 = false
			else
				v18 = p_u_3.tradable(p_u_4())
			end
			if not v18 then
				return nil, "NEW YEAR / TRADE AFTER EVENT"
			end
			if p17.kind == "gear" then
				return v_u_7(p16, p17)
			end
			local v19 = p17.count == nil and 1 or p17.count
			if type(v19) ~= "number" or (v19 % 1 ~= 0 or (v19 < 1 or v19 > 1000000)) then
				return nil, "INVALID QUANTITY"
			end
			local v20, v21 = v_u_6(p16, {
				["kind"] = "fighter",
				["id"] = nil,
				["id"] = p_u_2.hero
			})
			if not v20 then
				return nil, v21
			end
			if p16.fighterItems[p_u_2.hero] < v19 then
				return nil, "NOT ENOUGH SEALED COPIES"
			end
			v20.count = v19
			if v19 > 1 then
				v20.detail = "SECRET / SEALED x" .. v19
			end
			return v20
		end
		function p1.List(p22, p23, p24) -- name: List
			-- upvalues: (copy) v_u_8, (copy) p_u_3, (copy) p_u_4, (copy) v_u_13
			local v25 = v_u_8(p22, p23, p24)
			if not p23 then
				for v28 = #v25, 1, -1 do
					if not v_u_13(p22, v25[v28]) then
						continue
					end
					table.remove(v25, v28)
				end
				return v25
			end
			local v27
			if p_u_3 == nil then
				v27 = false
			else
				v27 = p_u_3.tradable(p_u_4())
			end
			if v27 then
				return v25
			end
			for v28 = #v25, 1, -1 do
				if not v_u_13(p22, v25[v28]) then
					continue
				end
				table.remove(v25, v28)
			end
			return v25
		end
		function p1.UnavailableGear(p29, p30) -- name: UnavailableGear
			-- upvalues: (copy) v_u_9, (copy) p_u_3, (copy) p_u_4, (copy) v_u_13
			local v31 = v_u_9(p29, p30)
			local v32
			if p_u_3 == nil then
				v32 = false
			else
				v32 = p_u_3.tradable(p_u_4())
			end
			if not v32 then
				for _, v33 in ipairs(v31) do
					if not v_u_13(p29, v33) then
						continue
					end
					v33.detail = "NEW YEAR / TRADE AFTER EVENT"
				end
			end
			return v31
		end
	end
}
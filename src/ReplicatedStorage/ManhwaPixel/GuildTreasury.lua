-- Path : ReplicatedStorage.ManhwaPixel.GuildTreasury
local v_u_1 = require(script.Parent.GameData)
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = {
	[1000] = true,
	[10000] = true,
	[100000] = true
}
function v_u_2.new(p4, p5, p6) -- name: new
	-- upvalues: (copy) v_u_2
	local v7 = v_u_2
	return setmetatable({
		["store"] = p4,
		["social"] = p5,
		["sessions"] = p6
	}, v7)
end
function v_u_2.Complete(p8, p9, p10) -- name: Complete
	-- upvalues: (copy) v_u_1
	local v11 = p10.p
	local v12 = v11.guildWalletPending
	if not p8.store:Save(p9.UserId, v11, false) or p8.sessions[p9] ~= p10 then
		return nil, "GUILD DONATION WILL RETRY"
	end
	local v13, v14 = p8.social:Deposit(v12.guild, p9.UserId, v12.seq, v12.amount)
	if not v13 and v14 ~= "GUILD NOT FOUND" then
		return nil, v14
	end
	local v15
	if v13 then
		local v16 = v13.donations
		local v17 = p9.UserId
		v15 = v16[tostring(v17)]
	else
		v15 = v13
	end
	if v13 and (not v15 or v15.seq ~= v12.seq) then
		return nil, "GUILD DONATION WILL RETRY"
	end
	if p8.sessions[p9] ~= p10 then
		return nil, "DONATION WILL RESUME ON REJOIN"
	end
	local v18 = v_u_1.DeepCopy(p10.p)
	local v19
	if v15 and v15.accepted then
		v19 = "DONATED " .. v12.amount .. " EARNED GEMS"
	else
		v18.gems = v18.gems + v12.amount
		v19 = "MEMBERSHIP ENDED / DONATION RETURNED"
	end
	v18.guildWalletLast = {
		["request"] = v12.request,
		["message"] = v19
	}
	v18.guildWalletPending = nil
	v18.revision = v18.revision + 1
	if not p8.store:Save(p9.UserId, v18, false) then
		return nil, "GUILD DONATION WILL RETRY"
	end
	p10.p = v18
	p10.dirty = true
	return true, v19
end
function v_u_2.Run(p20, p21, p22, p23, p24) -- name: Run
	-- upvalues: (copy) v_u_3
	if p22.tx or (p22.receiptBusy or (p22.p.tradePending or (p22.p.auctionPending or p20.sessions[p21] ~= p22))) then
		return nil, "WAIT FOR YOUR CURRENT TRANSFER"
	else
		if p22.p.guildWalletPending then
			if p24 and p24 ~= p22.p.guildWalletPending.request then
				return nil, "PREVIOUS DONATION IS SETTLING"
			end
		else
			if not p24 then
				return
			end
			local v25 = p22.p
			if v25.guildWalletLast and v25.guildWalletLast.request == p24 then
				return true, v25.guildWalletLast.message
			end
			if not v_u_3[p23] then
				return nil, "SELECT A DONATION AMOUNT"
			end
			if v25.guildId == "" or v25.gems < p23 then
				return nil, "MEMBERSHIP AND SUFFICIENT EARNED GEMS REQUIRED"
			end
			v25.guildWalletSeq = (v25.guildWalletSeq or 0) + 1
			v25.guildWalletPending = {
				["guild"] = v25.guildId,
				["amount"] = p23,
				["seq"] = v25.guildWalletSeq,
				["request"] = p24
			}
			v25.gems = v25.gems - p23
			v25.revision = v25.revision + 1
			p22.dirty = true
		end
		p22.tx = true
		local v26 = p20.Complete
		local v27, v28, v29 = pcall(v26, p20, p21, p22)
		p22.tx = false
		if v27 then
			return v28, v29
		else
			return nil, "GUILD DONATION WILL RETRY"
		end
	end
end
return v_u_2
-- Path : ReplicatedStorage.ManhwaPixel.AwayResume
local v_u_1 = require(script.Parent.GameData)
local v_u_8 = {
	["Capture"] = function(p2, p3) -- name: Capture
		-- upvalues: (copy) v_u_1
		local v4 = p2.b
		local v5 = p2.p
		if not p2.rift and (p2.away and (v5.settings.afkResume and (v4 and not (v4.paused or (v4.raidShared or (p2.raidRoom or v4.tutorialDrill)))))) then
			if (v4.mode == "dungeon" or v4.mode == "arena") and (v5.settings.auto and (not v4.done or v4.rewarded)) then
				local v6 = {
					["mode"] = v4.mode,
					["at"] = p3
				}
				local v7
				if v4.mode == "dungeon" then
					v7 = v4.diff or nil
				else
					v7 = nil
				end
				v6.diff = v7
				return v6
			end
			if v4.mode == "story" and v_u_1.StoryAutoMode(v5.settings) ~= "off" then
				if v4.done then
					if not v4.rewarded then
						return
					end
					v4 = v_u_1.AutoRoute(v4, p2.result, v5.settings)
				end
				if v4 then
					return {
						["mode"] = "story",
						["diff"] = nil,
						["stage"] = nil,
						["at"] = nil,
						["diff"] = v4.diff,
						["stage"] = v4.stage,
						["at"] = p3
					}
				end
			elseif v4.mode == "raid" and (v5.settings.raidAuto and (not v4.done or v4.rewarded)) then
				return {
					["mode"] = "raid",
					["diff"] = nil,
					["raidHero"] = nil,
					["at"] = nil,
					["diff"] = v4.diff,
					["raidHero"] = v4.raidHero,
					["at"] = p3
				}
			end
		end
	end
}
local function v_u_13(p9, p10, p11) -- name: resolveRoute
	-- upvalues: (copy) v_u_1
	if type(p10) == "table" then
		local v12 = p10.at
		if type(v12) == "number" and (p11 >= p10.at and p11 - p10.at <= 172800) then
			if p9.settings.afkResume and (p9.onboarding.done and (not p9.tradePending and v_u_1.CanFarmGear(p9))) then
				if (p10.mode == "dungeon" or p10.mode == "arena") and p9.settings.auto then
					return {
						["mode"] = p10.mode,
						["diff"] = p10.mode == "dungeon" and (p10.diff == 2 and 2 or 1) or nil
					}
				end
				if p10.mode == "story" and (v_u_1.StoryAutoMode(p9.settings) ~= "off" and v_u_1.StoryAllowed(p9, p10.diff, p10.stage)) then
					return {
						["mode"] = "story",
						["diff"] = nil,
						["stage"] = nil,
						["diff"] = p10.diff,
						["stage"] = p10.stage
					}
				end
				if p10.mode == "raid" and (p9.settings.raidAuto and (v_u_1.RaidBosses[p10.raidHero] and v_u_1.RaidDifficulty(p10.diff))) then
					return {
						["mode"] = "raid",
						["raidHero"] = nil,
						["diff"] = nil,
						["raidHero"] = p10.raidHero,
						["diff"] = p10.diff
					}
				end
			end
		end
	end
end
function v_u_8.Take(p14, p15) -- name: Take
	-- upvalues: (copy) v_u_13, (copy) v_u_1
	local v16 = v_u_13(p14, p14.awayRoute, p15)
	if v16 and v_u_1.RaidTeamPending(p14, v16.mode, v16.raidHero) then
		return nil, true
	end
	p14.awayRoute = nil
	if v16 and v_u_1.ValidateTeam(v_u_1.BossView(p14, v16.mode, v_u_1.BossTarget(v16))) then
		return v16
	end
end
function v_u_8.HoldsStart(p17, p18, p19) -- name: HoldsStart
	if not (p17.rejoining or p17.afkSaving) then
		return false
	end
	local v20
	if p18 == "RiftStart" or p18 == "WinterRoom" then
		v20 = true
	elseif p18 == "Start" then
		v20 = p19.mode == "element"
	else
		v20 = false
	end
	return v20
end
function v_u_8.Settled(p21) -- name: Settled
	-- upvalues: (copy) v_u_8
	local v22 = p21.b
	if v22 and (v22.done and (v22.rewarded and (not v22.raidShared and (not v22.duelPlayers and (v22.mode ~= "infinite" and v22.mode ~= "duel"))))) then
		return v_u_8.Capture(p21, os.time()) == nil
	else
		return false
	end
end
function v_u_8.SoloAuto(p23) -- name: SoloAuto
	-- upvalues: (copy) v_u_8, (copy) v_u_1
	local v24 = p23.p
	local v25 = p23.b
	if p23.rift then
		return false
	elseif v24.settings.afkResume and (v24.onboarding.done and not (p23.tx or (p23.receiptBusy or (p23.tradeRoom or (p23.raidRoom or (p23.resumeTicket or (v24.tradePending or (v24.guildWalletPending or v24.auctionPending)))))))) then
		if v25 and not (v25.paused or (v25.tutorialDrill or (v25.raidShared or (v25.duelPlayers or (v25.secretStage or v25.rescueLeft))))) then
			if v_u_8.Settled(p23) then
				local v26
				if v24.settings.afkRejoin == true then
					v26 = p23.afkAuthorized == true
				else
					v26 = false
				end
				return v26
			elseif v_u_1.ValidateTeam(v_u_1.BossView(v24, v25.mode, v_u_1.BossTarget(v25))) then
				if v25.mode == "infinite" then
					local v27
					if v24.settings.auto == true then
						v27 = true
					elseif v24.settings.afkRejoin == true then
						v27 = p23.afkAuthorized == true
					else
						v27 = false
					end
					return v27
				elseif v25.mode == "arena" or v25.mode == "dungeon" then
					return v24.settings.auto == true
				else
					return v_u_8.Capture(p23, os.time()) ~= nil
				end
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end
local function v_u_30(p28) -- name: soloRoute
	if p28 and not p28.party then
		local v29 = p28.b
		if p28.winter then
			if v29.wTeam == 1 then
				return {
					["winter"] = p28.tier,
					["day"] = p28.day
				}
			end
		elseif not v29.eclipse and (v29.level == 1 or v29.level == 2) then
			return {
				["level"] = nil,
				["order"] = 1,
				["challenge"] = nil,
				["reserve"] = nil,
				["level"] = v29.level,
				["challenge"] = v29.challenge == true,
				["reserve"] = v29.reserve == true
			}
		end
	end
end
function v_u_8.Finished(p31, p32) -- name: Finished
	-- upvalues: (copy) v_u_30
	p31.afkNext = nil
	if p31.away and p31.afkLoop then
		p31.afkNext = v_u_30(p32)
		p31.afkNextUntil = os.clock() + 30
	end
end
function v_u_8.Route(p33) -- name: Route
	-- upvalues: (copy) v_u_30
	if p33.afkLoop then
		if p33.rift then
			return v_u_30(p33.rift)
		end
		if p33.afkNext and os.clock() <= p33.afkNextUntil then
			return p33.afkNext
		end
	end
end
local v_u_34 = {
	[1] = true,
	[10] = true,
	[50] = true
}
local function v_u_39(p35) -- name: sealedCount
	-- upvalues: (copy) v_u_1
	local v36 = 0
	for v37, v38 in pairs(p35.fighterItems or {}) do
		if v_u_1.IsDivine(v37) then
			continue
		end
		v36 = v36 + v38
	end
	return v36
end
local function v_u_45(p40) -- name: summonPlan
	-- upvalues: (copy) v_u_1, (copy) v_u_34
	if type(p40) == "table" then
		local v41 = p40.tier
		if type(v41) == "number" and (v_u_1.SummonTiers[p40.tier] and (v_u_34[p40.count] and (p40.banner == "standard" or p40.banner == "limited"))) then
			local v42 = {
				["tier"] = p40.tier,
				["count"] = p40.count,
				["banner"] = p40.banner
			}
			if p40.expectedLucky == true then
				v42.expectedLucky = true
			end
			if p40.banner == "limited" then
				local v43 = v_u_1.SummonNow()
				local v44 = p40.endsAt
				if type(v44) ~= "number" or (p40.endsAt <= v43 or (not v_u_1.LimitedOpen(v43) or p40.endsAt ~= v_u_1.SummonBannerInfo("limited", v43).endsAt)) then
					return
				end
				v42.endsAt = p40.endsAt
			end
			return v42
		end
	end
end
v_u_8.ValidSummonPlan = v_u_45
function v_u_8.MayResumeSummon(p46) -- name: keepsRolling
	local v47
	if p46.hideAutoGrid == true then
		v47 = p46.stopAutoSecret == true and true or p46.stopAutoMythic == true
	else
		v47 = false
	end
	return v47
end
function v_u_8.SummonResult(p48, p49) -- name: SummonResult
	local v50 = p48.p.settings
	p48.summonHit = nil
	for _, v51 in ipairs(p49 or {}) do
		if (not v51.sealed or (v51.r == 6 or v50.stopAutoSecret ~= true)) and ((v51.r ~= 4 or v50.stopAutoMythic ~= true) and (v51.r ~= 6 or v50.stopAutoDivine == false)) then
			continue
		end
		p48.summonHit = true
	end
end
function v_u_8.SummonPlan(p52) -- name: SummonPlan
	-- upvalues: (copy) v_u_45, (copy) v_u_1, (copy) v_u_39
	local v53 = v_u_45(p52.afkSummon)
	if v53 and (p52.away and (p52.afkAuthorized and not p52.summonHit)) then
		local v54 = p52.p.settings
		local v55
		if v54.hideAutoGrid == true then
			v55 = v54.stopAutoSecret == true and true or v54.stopAutoMythic == true
		else
			v55 = false
		end
		if v55 and v_u_1.HasPass(p52.p, "autoskip") then
			local v56 = require(script.Parent.LuckySummon)
			local v57 = v56.active(p52.p, v_u_1.SummonNow()) or v56.checking(p52.p, v_u_1.SummonNow())
			if not v53.expectedLucky or v57 then
				return {
					["tier"] = v53.tier,
					["count"] = v53.count,
					["banner"] = v53.banner,
					["endsAt"] = v53.endsAt,
					["rolls"] = p52.p.rolls,
					["pity"] = p52.p.pity,
					["sealed"] = v_u_39(p52.p),
					["expectedLucky"] = v57 or nil
				}
			end
			return
		end
	end
end
function v_u_8.ArriveSummon(p58, p59, p60) -- name: ArriveSummon
	-- upvalues: (copy) v_u_45, (copy) v_u_39, (copy) v_u_1
	local v61
	if type(p59) == "table" and p59.SourcePlaceId == p60 then
		v61 = p59.TeleportData
	else
		v61 = false
	end
	local v62
	if type(v61) == "table" then
		local v63 = v61.afkAttempt
		if type(v63) == "string" then
			v62 = v61.afkSummon
		else
			v62 = false
		end
	else
		v62 = false
	end
	local v64 = v_u_45(v62)
	local v65 = p58.settings
	if v64 then
		local v66
		if v65.hideAutoGrid == true then
			v66 = v65.stopAutoSecret == true and true or v65.stopAutoMythic == true
		else
			v66 = false
		end
		if v66 and (v65.afkResume and v65.afkRejoin) then
			local v67 = v62.rolls
			if type(v67) == "number" then
				local v68 = v62.pity
				if type(v68) == "number" then
					local v69 = v62.sealed
					if type(v69) == "number" then
						if v65.stopAutoDivine ~= false then
							local v70 = p58.lastDivineRoll
							if (tonumber(v70) or 0) > v62.rolls then
								return
							end
						end
						if v65.stopAutoSecret and v_u_39(p58) > v62.sealed then
							return
						elseif not v65.stopAutoMythic or p58.pity == v62.pity + (p58.rolls - v62.rolls) * v_u_1.SummonTiers[v64.tier].pity then
							if not v64.expectedLucky or require(script.Parent.LuckySummon).remaining(p58, v_u_1.SummonNow()) > 0 then
								return v64.banner .. "/" .. v64.tier .. "/" .. v64.count .. (v64.endsAt and ("/" .. v64.endsAt or "") or "") .. (v64.expectedLucky and "/lucky" or "")
							end
						end
					end
				end
			end
			return
		end
	end
end
function v_u_8.TrialRoom(p71, p72) -- name: TrialRoom
	if not p72 or (p72.id ~= p71.raidRoom or (p72.mode ~= "dungeon" or p72.diff ~= 3 and p72.diff ~= 4)) or not (p72.auto and table.find(p72.ids, p71.p.userId)) then
		return false
	end
	if p72.trialRetry then
		local v73
		if p72.phase == "lobby" then
			v73 = not p71.rift
		else
			v73 = false
		end
		return v73
	end
	local v74 = p72.trial
	local v75
	if v74 then
		v75 = v74.seats[p71.p.userId]
	else
		v75 = v74
	end
	local v76
	if p72.phase == "battle" and (v74 ~= nil and (p71.rift == v74 and (v75 ~= nil and (v75.s == p71 and v75.ready == true)))) then
		v76 = not v74.b.done
	else
		v76 = false
	end
	return v76
end
function v_u_8.IdleRoom(p77, p78) -- name: IdleRoom
	if not p78 or (p78.id ~= p77.raidRoom or (p78.trial or (p78.trialRetry or p77.rift))) then
		return false
	end
	local v79
	if p78.phase == "lobby" then
		v79 = true
	elseif p78.phase == "result" then
		v79 = p78.auto ~= true
	else
		v79 = false
	end
	return v79
end
function v_u_8.Wait(p80) -- name: Wait
	return p80.raidRoom and 180 or 360
end
function v_u_8.CanRejoin(p81, p82, p83) -- name: CanRejoin
	-- upvalues: (copy) v_u_8, (copy) v_u_1
	if p81.p.settings.afkRejoin and (p81.away and (p81.awayAt and p82 - p81.awayAt >= v_u_8.Wait(p81))) then
		if v_u_8.IdleRoom(p81, p83) then
			local v84 = p81.p
			local v85
			if p82 - p81.awayAt >= 360 and (p81.afkAuthorized == true and (v84.settings.afkResume == true and v84.onboarding.done == true)) then
				local v86 = p81.tx or (p81.receiptBusy or p81.tradeRoom) or (p81.resumeTicket or v84.tradePending or (v84.guildWalletPending or v84.auctionPending))
				v85 = not v86
			else
				v85 = false
			end
			return v85
		elseif p81.rift or p83 and p83.trialRetry or v_u_8.Route(p81) then
			local v87 = p81.p
			if v87.settings.afkResume and (v87.onboarding.done and not (p81.tx or (p81.receiptBusy or (p81.tradeRoom or (p81.resumeTicket or (v87.tradePending or (v87.guildWalletPending or (v87.auctionPending or p81.rift and p81.rift.b.paused)))))))) then
				if p81.raidRoom then
					return v_u_8.TrialRoom(p81, p83)
				else
					return p83 and true or false or (v_u_8.Route(p81) == nil or not p81.rift) or p82 - p81.awayAt >= 480
				end
			else
				return false
			end
		else
			if p81.afkLoop and (not p81.raidRoom and p82 - p81.awayAt < 480) then
				return false
			end
			if not p81.raidRoom then
				local v88 = not p83
				if v88 then
					v88 = v_u_8.SoloAuto(p81)
				end
				return v88
			end
			local v89 = p81.b
			local v90 = p81.p
			if not p83 or (p83.id ~= p81.raidRoom or (p83.auto ~= true or (not v89 or (v89 ~= p83.battle or (not v89.raidShared or (v89.paused or v89.rescueLeft)))))) then
				return false
			end
			if p83.mode ~= v89.mode or v89.mode ~= "raid" and v89.mode ~= "dungeon" or not table.find(p83.ids, v90.userId) then
				return false
			end
			if p83.phase ~= "battle" and p83.phase ~= "result" then
				return false
			end
			if v89.done and not v89.rewarded then
				return false
			end
			if not v90.settings.afkResume or (not v90.onboarding.done or (p81.tx or (p81.receiptBusy or (p81.tradeRoom or (p81.resumeTicket or (v90.tradePending or (v90.guildWalletPending or v90.auctionPending))))))) then
				return false
			end
			local v91 = v_u_1.CanFarmGear(v90)
			if v91 then
				v91 = v_u_1.ValidateTeam(v_u_1.BossView(v90, p83.mode, p83.boss))
			end
			return v91
		end
	else
		return false
	end
end
function v_u_8.Signal(p92, p93, p94, p95, p96, p97, p98) -- name: Signal
	-- upvalues: (copy) v_u_45
	if p93 then
		local v99 = (type(p97) ~= "number" or p97 ~= p97) and 600 or p97
		if not p92.away then
			local v100 = v99 - 600
			p92.awayAt = p95 - math.clamp(v100, 0, 360)
		end
		p92.away = true
		p92.afkAuthorized = p94 == true
		local v101 = p92.afkAuthorized
		if v101 then
			v101 = p96 == true
		end
		p92.afkLoop = v101
		p92.afkSummon = p92.afkAuthorized and v_u_45(p98) or nil
	else
		p92.away = false
		p92.p.awayRoute = nil
		p92.awayAt = nil
		p92.afkTries = 0
		p92.afkAuthorized = nil
		p92.afkLoop = nil
		p92.afkNext = nil
		p92.afkNextUntil = nil
		p92.nextAfkTry = nil
		p92.afkSummon = nil
	end
end
function v_u_8.Due(p102, p103) -- name: Due
	-- upvalues: (copy) v_u_8
	local v104 = p102.away and (p102.afkAuthorized and p102.awayAt)
	if v104 then
		if p103 - p102.awayAt >= v_u_8.Wait(p102) then
			v104 = p102.p.settings.afkRejoin == true
		else
			v104 = false
		end
	end
	return v104
end
return v_u_8
-- Path : ReplicatedStorage.ManhwaPixel.TutorialRules
local v_u_1 = {}
local v_u_2 = {
	["inspect"] = "team",
	["team"] = "drill",
	["drill"] = "story",
	["story"] = "done"
}
function v_u_1.Active(p3) -- name: Active
	-- upvalues: (copy) v_u_2
	if p3 then
		p3 = p3.onboarding
	end
	if p3 and (p3.done and v_u_2[p3.guide]) then
		return p3.guide
	else
		return nil
	end
end
function v_u_1.Advance(p4, p5) -- name: Advance
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if v_u_1.Active(p4) ~= p5 then
		return false
	end
	p4.onboarding.guide = v_u_2[p5]
	return true
end
function v_u_1.StartBattle(p6, p7, p8) -- name: StartBattle
	-- upvalues: (copy) v_u_1
	if p8.mode == "story" and (p8.diff == 1 and p8.stage == 1) then
		return v_u_1.Advance(p6, "story")
	end
	local v9 = p8.mode == "dummy" and (p8.tutorial == true and (v_u_1.Active(p6) == "drill" and p7:Find("H1")))
	if v9 then
		p7.tutorialDrill = true
		p7.auto = false
		v9.energy = 100
	end
	return false
end
function v_u_1.Manual(p10, p11) -- name: Manual
	if p10.tutorialDrill and p11.id == "H1" then
		p10.tutorialRequested = true
		p10.paused = false
	end
end
function v_u_1.RecordCast(p12, p13) -- name: RecordCast
	if p12.tutorialRequested and p13.id == "H1" then
		p12.tutorialCast = true
	end
end
function v_u_1.SettleDrill(p14, p15) -- name: SettleDrill
	-- upvalues: (copy) v_u_1
	if not p15.tutorialDrill then
		return false
	end
	if p15.done then
		p15.rewarded = true
	end
	return p15.tutorialCast and v_u_1.Advance(p14, "drill") and true or false
end
return v_u_1
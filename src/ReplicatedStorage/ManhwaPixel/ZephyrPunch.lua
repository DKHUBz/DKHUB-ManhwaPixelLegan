-- Path : ReplicatedStorage.ManhwaPixel.ZephyrPunch
local v_u_1 = {}
local v_u_2 = require(script.Parent.ZephyrAtlas)
local v_u_3 = require(script.Parent.ZephyrFlight)
local v_u_4 = require(script.Parent.ZephyrPunchArt)
v_u_1.Solar = v_u_4.Solar
local v_u_5 = math.clamp
local v_u_6 = math.round
local v_u_7 = {
	{
		191,
		337,
		258,
		214
	},
	{
		186,
		334,
		278,
		226
	},
	{
		171,
		303,
		276,
		243
	},
	{
		171,
		336,
		345,
		206
	},
	{
		166,
		325,
		347,
		174
	},
	{
		170,
		326,
		256,
		199
	},
	{
		169,
		326,
		336,
		165
	},
	{
		174,
		327,
		237,
		303
	}
}
local v_u_8 = {
	{
		1.93675,
		2.06258,
		1.1,
		0.68
	},
	{
		1.67637,
		1.78946,
		0.82,
		0.78
	}
}
local v_u_9 = {
	{
		2.06258,
		2.19073,
		1.09,
		1.03
	},
	{
		2.7991,
		2.97092,
		0.87,
		1.1
	}
}
local function v_u_15(p10, p11, p12, p13) -- name: play
	-- upvalues: (copy) v_u_5
	local v14 = p10.b
	if not v14 or (v14.paused or v14.choice) or (v14.rescueLeft or v14.done or (p10.audio.muted or p10.audio.volume <= 0)) then
		return
	elseif p11.IsReady then
		if p11.IsPlaying then
			p11:Stop()
		end
		p11.PlaybackRegion = NumberRange.new(p12[1], p12[2])
		p11.TimePosition = p12[1]
		p11.PlaybackSpeed = p12[3] * v_u_5(p10.b.speed or 1, 0.25, 1.65)
		p11.Volume = v_u_5(p12[4] * p10.audio.volume * 0.1, 0, 1.1)
		p11:Play()
	else
		p10.audio:Play(p13)
	end
end
function v_u_1.Setup(p16, p17, p18, p19, p20) -- name: Setup
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	local v21 = "_" .. p18.id
	local v22 = Instance.new("Folder")
	v22.Name = "ZephyrMotion" .. v21
	v22.Parent = p16.ground
	local v23 = p16.c.audio
	local v24 = {
		["bin"] = v22,
		["trail"] = p19(v22, "Ribbon", 33),
		["echo"] = p19(v22, "Echo", 31),
		["wake"] = p19(v22, "Wake", 32),
		["spark"] = p19(p16.effects, "ZephyrKnuckle" .. v21, 99),
		["swish"] = p20(p17.voices, v23.master, v_u_2.Palm, "Wind"),
		["thud"] = p20(p17.voices, v23.master, v_u_2.Palm, "Fist")
	}
	v24.echo.ImageColor3 = Color3.fromRGB(112, 65, 16)
	v24.wake.ImageColor3 = Color3.fromRGB(255, 186, 53)
	p17.punch = v24
	v24.fore = v_u_4.Pool(v24.spark)
	v24.rear = v_u_4.Pool(v24.trail)
	if p16.c.p.settings.fx then
		v_u_4.Prime(v24.fore, v24.rear)
	end
end
function v_u_1.Stop(p25) -- name: Stop
	local v26 = p25.punch
	if v26.move then
		v26.move = nil
		v26.spark.Visible = false
		v26.trail.Visible = false
		v26.echo.Visible = false
		v26.wake.Visible = false
		if v26.swish.IsPlaying then
			v26.swish:Stop()
		end
		if v26.thud.IsPlaying then
			v26.thud:Stop()
		end
	else
		v26.spark.Visible = false
		v26.trail.Visible = false
		v26.echo.Visible = false
		v26.wake.Visible = false
	end
end
function v_u_1.Clear(p27) -- name: Clear
	local v28 = p27.punch
	v28.spark:Destroy()
	v28.bin:Destroy()
end
function v_u_1.Start(p29, p30, p31) -- name: Start
	-- upvalues: (copy) v_u_4
	local v32 = p30.punch
	if p29.c.p.settings.fx then
		v_u_4.Prime(v32.fore, v32.rear)
	end
	v32.move = {
		["at"] = p31.time,
		["beat"] = p31.zephyrBeat == 2 and 2 or 1,
		["target"] = p31.t
	}
end
function v_u_1.Hit(p33, p34, p35, p36) -- name: Hit
	-- upvalues: (copy) v_u_15, (copy) v_u_9
	if p34 then
		p34 = p34.punch
	end
	local v37
	if p34 then
		v37 = p34.move
	else
		v37 = p34
	end
	if v37 and (v37.beat == p35.zephyrBeat and (p36 and (not v37.hit and (p35.time >= v37.at and p35.time <= v37.at + 0.65)))) then
		v37.target = p35.t
		v37.hit = p35.time
		if p33.clock - p35.time <= 0.18 then
			v_u_15(p33.c, p34.thud, v_u_9[v37.beat], "hit")
			local v38 = p33.c.p.settings
			if v38.fx and v38.shake then
				p33.shakeAt = p33.clock
				p33.shakePower = v37.beat == 2 and 4.6 or 2.8
			end
		end
	else
		return
	end
end
local function v_u_46(p39, p40, p41, p42, p43, p44, p45) -- name: echo
	-- upvalues: (copy) v_u_6
	p40(p39, 2, p44 < 0)
	p39.Size = UDim2.fromOffset(p43, p43)
	p39.Position = UDim2.fromOffset(v_u_6(p41 - (p44 == 1 and 171 or 191) * p43 / 362), (v_u_6(p42 - 303 * p43 / 362)))
	p39.ImageTransparency = p45
	p39.Visible = true
end
function v_u_1.Update(p47, p48, p49, p50, _, p51, p52) -- name: Update
	-- upvalues: (copy) v_u_1, (copy) v_u_15, (copy) v_u_8, (copy) v_u_5, (copy) v_u_7, (copy) v_u_3, (copy) v_u_46, (copy) v_u_4
	local v53 = p48.punch
	local v54 = v53.move
	if not v54 then
		return false
	end
	local v55 = p47.clock - v54.at
	if v55 < -0.2 or (v55 >= 0.8 or p47.c.b.choice) then
		v_u_1.Stop(p48)
		p48.phase = 14
		return false
	end
	local v56 = p47.c
	local v57 = v56.b
	if not v57 or (v57.paused or v57.choice) or (v57.rescueLeft or v57.done or (v56.audio.muted or v56.audio.volume <= 0)) then
		if v53.swish.IsPlaying then
			v53.swish:Stop()
		end
		if v53.thud.IsPlaying then
			v53.thud:Stop()
		end
	end
	local v58 = v54.beat == 2
	if not v54.wind and (v58 and 0.19 or 0.22) <= v55 then
		v54.wind = true
		if v55 < 0.33 and not v54.hit then
			v_u_15(p47.c, v53.swish, v_u_8[v54.beat], "swing")
		end
	end
	local v59 = p49.data
	local v60 = v59.side == 2 and -1 or 1
	local v61, v62 = p47.c:Position(v59)
	local v63 = p47.views[v54.target]
	if not v54.cx then
		if v63 and v63.x then
			local v64 = v_u_5((v63.bodyHeight or 150) * 0.47, 54, 105)
			v54.tx = v63.x - v60 * v_u_5(v64 * 0.25, 11, 24)
			v54.ty = v63.y - v64
		elseif not v54.tx then
			local v65, v66 = p47:Point(v54.target)
			v54.tx = v65
			v54.ty = v66
		end
		if v54.hit then
			local v67 = v54.tx
			local v68 = v54.ty
			v54.cx = v67
			v54.cy = v68
		end
	end
	local v69 = v58 and 0.143 or 0.093
	local v70 = v_u_5((v55 - v69) / (0.335 - v69), 0, 1)
	local v71 = v70 * v70 * (3 - v70 * 2)
	local v72
	if v54.hit then
		local v73 = v54.hit - v54.at + 0.08
		v72 = math.max(0.435, v73) or 0.455
	else
		v72 = 0.455
	end
	local v74 = v_u_5((v55 - v72) / (0.695 - v72), 0, 1)
	local v75 = v74 * v74 * (3 - v74 * 2)
	local v76 = v71 * (1 - v75)
	local v77 = v_u_5((v55 - 0) / 0.105, 0, 1)
	local v78 = v77 * v77 * (3 - v77 * 2) * (1 - v71)
	local v79 = v_u_5((v55 - 0.34) / 0.065, 0, 1)
	local v80 = v79 * v79 * (3 - v79 * 2)
	local v81 = v_u_5((v55 - 0.405) / 0.14500000000000002, 0, 1)
	local v82 = v80 * (1 - v81 * v81 * (3 - v81 * 2))
	local v83 = v58 and 200 or 188
	local v84 = v58 and 4 or 3
	local v85 = v_u_7[v84]
	local v86 = (v85[3] - v85[1]) * v83 / 362
	local v87 = (v85[4] - v85[2]) * v83 / 362
	local v88 = v61 + (v54.tx - v60 * v86 - v61) * v76 - v60 * ((v58 and 24 or 12) * v78 + v82 * 5)
	local v89 = v62 + (v54.ty - v87 - v62) * v76
	local v90 = 3.141592653589793 * v71
	local v91 = v89 - (v58 and 9 or 18) * math.sin(v90)
	local v92 = 3.141592653589793 * v75
	local v93 = v91 - math.sin(v92) * 12
	if v58 then
		local v94 = 9 * v78
		local v95 = v71 * 3.141592653589793
		v93 = v93 + (v94 + math.sin(v95) * 12)
	end
	local v96
	if v58 then
		v96 = v55 < 0.088 and 5 or (v55 < 0.18 and 7 or (v55 < 0.27 and 2 or (v55 < v72 + 0.02 and 4 or (v55 < 0.55 and 5 or 1))))
	else
		v96 = v55 < 0.068 and 0 or (v55 < 0.135 and 1 or (v55 < 0.265 and 2 or (v55 < v72 and 3 or (v55 < 0.535 and 5 or 1))))
	end
	local v97 = v96 == v84 and v83 and v83 or 180
	local v98 = v_u_7[v96]
	local v99 = v88 + v60 * (v98[3] - v98[1]) * v97 / 362
	local v100 = v93 + (v98[4] - v98[2]) * v97 / 362
	if v55 < 0.69 then
		p51(p49, v96, v88 - p49.x - (v60 == 1 and v98[1] or 362 - v98[1]) * v97 / 362, v93 - p49.y - v98[2] * v97 / 362, v97, v97, v60 < 0)
		p49.frame.ZIndex = 116
		p49.healthFrame.Visible = false
		p49.shadow.Visible = false
	end
	if p50 then
		v_u_3.Punch(p47, p48, v54, v61, v62, v60, v55)
		if v55 > 0.128 and v55 < 0.414 then
			local v101 = v_u_5((v55 - 0.29) / 0.124, 0, 1)
			local v102 = v101 * v101 * (3 - v101 * 2)
			local v103 = v88 - v61
			local v104 = math.abs(v103) * 0.62
			local v105 = math.min(135, v104)
			v_u_46(v53.echo, p52, v88 - v60 * v105, v93 + 4, 174, v60, 0.72 + 0.28 * v102)
			v_u_46(v53.wake, p52, v88 - v60 * v105 * 0.5, v93 + 2, 178, v60, 0.49 + 0.51 * v102)
		else
			v53.echo.Visible = false
			v53.wake.Visible = false
		end
		local v106 = v58 and 24 or 0
		if v55 >= 0.113 and v55 < 0.404 then
			local v107 = v_u_5((v55 - 0.316) / 0.08800000000000002, 0, 1)
			local v108 = 0.06 + 0.94 * (v107 * v107 * (3 - v107 * 2))
			local v109 = v_u_4.Draw
			local v110 = v53.rear
			local v111 = v106 + 5
			local v112 = (v55 - 0.113) * 20
			v109(v110, v111 + v_u_5(math.floor(v112), 0, 4), v99, v100, (v58 and 3.15 or 2.86) * (0.6 + 0.4 * v71), v60, v108)
		else
			v53.trail.Visible = false
		end
		if v54.hit then
			local v113 = p47.clock - v54.hit
			local v114 = math.max(0, v113) * (v58 and 32 or 36)
			local v115 = math.floor(v114)
			if v115 < 14 then
				v_u_4.Draw(v53.fore, v106 + 10 + v115, v54.cx, v54.cy, v58 and 3.04 or 2.55, v60, 0)
			else
				v53.spark.Visible = false
			end
		elseif v55 >= 0.012 and v55 < 0.235 then
			local v116 = v_u_4.Draw
			local v117 = v53.fore
			local v118 = (v55 - 0.012) * 22.5
			v116(v117, v106 + v_u_5(math.floor(v118), 0, 4), v99, v100, v58 and 2.1 or 1.75, v60, 0)
		else
			v53.spark.Visible = false
		end
		return true
	end
	v_u_3.Reset(p48)
	v53.spark.Visible = false
	v53.trail.Visible = false
	v53.echo.Visible = false
	v53.wake.Visible = false
	p48.dragon.Visible = false
	return true
end
return table.freeze(v_u_1)
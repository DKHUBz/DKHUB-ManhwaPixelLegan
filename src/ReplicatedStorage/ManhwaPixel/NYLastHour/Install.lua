-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Install
local v_u_1 = require(script.Parent.Catalog)
local v_u_2 = require(script.Parent.TeamUps)
return function(p3)
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if p3.NYLastHour then
		return v_u_1, v_u_2
	end
	local v4 = p3.UD1Combinations and (p3.Heroes.sera and p3.Heroes.frey and (p3.Heroes.ud1_tide and p3.Heroes.ud1_greed))
	if v4 then
		v4 = p3.Heroes.jinhyeok
	end
	assert(v4, "Install roster before Last Hour")
	v_u_1.install(p3)
	v_u_2.install(p3)
	p3.Assets.ny_last_hour = require(script.Parent.Media).arena
	p3.NYLastHour = true
	return v_u_1, v_u_2
end
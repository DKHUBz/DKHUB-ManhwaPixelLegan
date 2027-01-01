-- Path : ReplicatedStorage.ManhwaPixel.BlueGemReward
return function(p1, p2)
	if p1 and ((p1.giftPasses or {}).blue2 == true or (p1.entitlements or {}).blue2 == true) then
		return p2 * 2
	else
		return p2
	end
end
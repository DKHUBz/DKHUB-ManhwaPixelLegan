-- Path : ReplicatedStorage.ManhwaPixel.NYLastHour.Config
local v1 = game:GetService("RunService"):IsStudio()
local v2 = require(script.Parent.Parent.ReleaseClock)
local v3 = table.freeze
local v4 = {
	["preview"] = v1
}
local v5
if v1 then
	v5 = nil
else
	v5 = v2.get
end
v4.resolve = v5
return v3(v4)
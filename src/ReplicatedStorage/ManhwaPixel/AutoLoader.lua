-- Path: ReplicatedStorage.ManhwaPixel.AutoLoader
-- In-game loader for the Auto Farm and World Event UI.
local UtilityMenus = require(script.Parent.UtilityMenus)
local AutoLoader = {}

function AutoLoader.Open(client, category)
	if type(client) ~= "table" or type(client.AutoHub) ~= "function" then
		return false
	end
	client:AutoHub(category == "Event" and "Event" or "Farm")
	return true
end

function AutoLoader.Attach(client)
	if type(client) ~= "table" then
		return false
	end
	UtilityMenus.Attach(client)
	client.OpenAutoHub = function(self, category)
		return AutoLoader.Open(self, category)
	end
	return true
end

return AutoLoader

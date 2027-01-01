-- Path : ReplicatedStorage.ManhwaPixel.StoryLocations
local v1 = require(script.Parent.WorldMedia)
local v2 = {
	{
		["image"] = "rbxassetid://129305678040813",
		["intro"] = "A gate has opened beneath the city. Track the first breach.",
		["stages"] = nil,
		["stages"] = {
			"GATE PERIMETER",
			"SEALED UNDERPASS",
			"VIGIL HALL",
			"WARDEN\'S STEPS",
			"THE FIRST BREACH"
		}
	},
	{
		["image"] = "rbxassetid://73321895555172",
		["intro"] = "Follow the embers through a hollow buried in ash.",
		["stages"] = nil,
		["stages"] = {
			"CINDER PATH",
			"CHARCOAL BRIDGE",
			"FALLEN FURNACE",
			"EMBER WELL",
			"HEART OF THE ASH"
		}
	},
	{
		["image"] = "rbxassetid://75291253143387",
		["intro"] = "Something stirs beneath the ice of the northern citadel.",
		["stages"] = nil,
		["stages"] = {
			"FROSTLINE",
			"THE ICE LOCK",
			"GLACIER HALL",
			"FROZEN RAMPART",
			"THE WINTER SEAT"
		}
	},
	{
		["image"] = "rbxassetid://70718663132496",
		["intro"] = "The lanterns still burn in the ruins. Follow their light.",
		["stages"] = nil,
		["stages"] = {
			"LANTERN WALK",
			"BROKEN ARCHES",
			"THE BELL COURT",
			"LAST WATCHFIRE",
			"THE HOLLOW SHRINE"
		}
	},
	{
		["image"] = "rbxassetid://122699521166028",
		["intro"] = "A silver trail threads the forest under an unsetting moon.",
		["stages"] = nil,
		["stages"] = {
			"MOSSY VERGE",
			"SILVER STREAM",
			"MOONROOT GROVE",
			"THE HUSHED WAY",
			"HUNTER\'S MOON"
		}
	},
	{
		["image"] = "rbxassetid://127160883455572",
		["intro"] = "The old forge has awakened behind the iron gates.",
		["stages"] = nil,
		["stages"] = {
			"IRON APPROACH",
			"CHAIN LIFT",
			"FURNACE ROW",
			"THE GREAT ANVIL",
			"THE INNER FORGE"
		}
	},
	{
		["image"] = "rbxassetid://80154910125952",
		["intro"] = "At low tide, the drowned road leads down into the abyss.",
		["stages"] = nil,
		["stages"] = {
			"WRECK SHORE",
			"SALT STEPS",
			"DROWNED QUAY",
			"TIDAL VAULT",
			"THE BLACK TIDE"
		}
	},
	{
		["image"] = "rbxassetid://138341093242021",
		["intro"] = "Climb the black glass spire before the rift seals.",
		["stages"] = nil,
		["stages"] = {
			"GLASS FIELDS",
			"THE SPLIT STAIR",
			"MIRROR LANDING",
			"SPIRE CROWN",
			"OBSIDIAN SUMMIT"
		}
	},
	{
		["image"] = "rbxassetid://121716893560877",
		["intro"] = "Beyond the fallen banners lies the throne that sealed this world.",
		["stages"] = nil,
		["stages"] = {
			"BROKEN STANDARD",
			"ROYAL CAUSEWAY",
			"EMPTY GALLERY",
			"THE LAST OATH",
			"THE FALLEN THRONE"
		}
	},
	{
		["image"] = "rbxassetid://91439565635568",
		["intro"] = "The vault hangs above the clouds. Its bridges are coming apart.",
		["stages"] = nil,
		["stages"] = {
			"CLOUD LANDING",
			"BROKEN SKYWAY",
			"AERIE BRIDGE",
			"WINDLOCK HALL",
			"THE UPENDED VAULT"
		}
	},
	{
		["image"] = "rbxassetid://137686577466596",
		["intro"] = "The last train never left. Trace the signal beneath the station.",
		["stages"] = nil,
		["stages"] = {
			"TICKET GATES",
			"DEAD CONCOURSE",
			"PLATFORM ZERO",
			"SIGNAL TUNNEL",
			"THE LAST TRAIN"
		}
	},
	{
		["image"] = "rbxassetid://131881526264558",
		["intro"] = "A crimson beacon burns above the besieged fortress.",
		["stages"] = nil,
		["stages"] = {
			"RED MOAT",
			"GATEHOUSE",
			"SIEGE COURT",
			"BEACON STAIRS",
			"THE CRIMSON KEEP"
		}
	},
	{
		["image"] = "rbxassetid://102661624224969",
		["intro"] = "The last fracture links every gate. Reach its core.",
		["stages"] = nil,
		["stages"] = {
			"SHATTERED VERGE",
			"SPLIT HORIZON",
			"FRACTURE WALK",
			"THE STILL POINT",
			"THE FINAL RIFT"
		}
	}
}
for v3, v4 in pairs(require(script.Parent.WorldBook).chapters) do
	v2[v3] = {
		["image"] = v1.bg[v3],
		["intro"] = v4.intro,
		["stages"] = v4.stages,
		["beats"] = v4.beats,
		["objectives"] = v4.objectives,
		["outro"] = v4.outro
	}
end
return v2
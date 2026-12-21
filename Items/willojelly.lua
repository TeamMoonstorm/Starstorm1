local path = "Items/Resources/"

it.Willojelly = Item.new("Man-o'-war")
it.Willojelly.pickupText = "Enemies create an electric discharge when slain."
it.Willojelly.sprite = Sprite.load("Willojelly", path.."Man-o'-war.png", 1, 13, 14)
it.Willojelly:setTier("uncommon")
it.Willojelly:setLog{
	group = "uncommon_locked",
	description = "Slaying enemies creates an &y&electric discharge dealing 100% damage.",
	story = "Guys, remember the tiny guy I sent over some time ago? Well.. this one is a bit more agressive.. although she is a funny little gal! She loves spinnin' around and watching me from inside the bottle. Man, if I hadn't rescued her, she would be in some alien stomach right now.\nI kinda want to name her Ann, thoughts?",
	destination = "Hidden Cubby,\nMt. Creation,\nVenus",
	date = "11/20/2056"
}

local efColor = Color.fromHex(0xC6AAFF)

local makeLightning = function(x, y, team, damage)
	obj.ChainLightning:create(x, y):set("team", team):set("damage", damage):set("bounce", 2):set("blend", efColor.gml)
end

local onNPCDeathProcCall = function(actor, player)
	local count = player:countItem(it.Willojelly)
	if count > 0 then
		table.insert(askRun, {makeLightning, {actor.x, actor.y, player:get("team"), math.ceil(player:get("damage") * (0.6 + 0.4 * count))}})
		if onScreen(actor) then
			sfx.ChainLightning:play(1.1 + math.random() * 0.2, 0.5)
		end
	end
end

it.Willojelly:addCallback("pickup", function(player)
	tcallback.register("onNPCDeathProc", onNPCDeathProcCall)
end)

-- so simple
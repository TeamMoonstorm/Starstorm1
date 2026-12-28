local path = "Items/Resources/"

it.MetachronicTrinket = Item.new("Metachronic Trinket")
local sMetatrinket = Sound.load("MetachronicTrinket", path.."metachronicTrinket")
it.MetachronicTrinket.pickupText = "Teleporters charge faster." 
it.MetachronicTrinket.sprite = Sprite.load("MetachronicTrinket", path.."Metachronic Trinket.png", 1, 14, 14)
it.MetachronicTrinket:setTier("uncommon")
it.MetachronicTrinket:setLog{
	group = "uncommon_locked",
	description = "Reduces &y&Teleporter charge time by 10 seconds.",
	story = [["Time is the most valuable resource in the universe", my mother used to say. But the more time I spend with this, the more I realize how wrong she was, and how naive I've been.
Maybe nothing is what we think it is. Our quest for knowledge could be in vain, but there's one thing I can tell you': Time echoes your name.]],
	destination = "P2592323,\nSagooj,\nEarth",
	date = "11/11/2056"
}

local recalculate = function()
	local directorData = misc.director:getData()
	directorData.reduction = 0
	for p, player in ipairs(misc.players) do
		directorData.reduction = directorData.reduction + player:countItem(it.MetachronicTrinket) * 600
	end
end

local onStepCall = function()
	for _, teleporter in pairs(obj.Teleporter:findAll()) do
		local teleporterAc = teleporter:getAccessor()
		local teleporterData = teleporter:getData()
		if not teleporterData.duration then
			teleporterData.duration = teleporterAc.maxtime
		else
			local newTime = math.max(teleporterData.duration - (misc.director:getData().reduction), 900)
			if teleporterAc.active > 0 and teleporterAc.maxtime ~= newTime and Stage.getCurrentStage() ~= stg.BoarBeach then
				teleporterAc.maxtime = newTime
				if onScreen(teleporter) then
					sMetatrinket:play()
				end
			end
		end
	end
end

it.MetachronicTrinket:addCallback("pickup", function(player)
	recalculate()
	tcallback.register("onStep", onStepCall)
end)

callback.register("onItemRemoval", function(player, item, amount)
	if item == it.MetachronicTrinket then
		recalculate()
		tcallback.unregister("onStep", onStepCall)
	end
end)

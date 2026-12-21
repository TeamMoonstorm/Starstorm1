local path = "Items/Resources/"

it.MysteriousTape = Item.new("Mysterious Tape")
it.MysteriousTape.pickupText = "Huh?"
it.MysteriousTape.sprite = Sprite.load("Mysterious Tape", path.."Mysterious Tape.png", 1, 16, 11)
it.MysteriousTape.color = Color.fromHex(0xAB62CA)

it.MysteriousTape:addCallback("pickup", function(player)
	--tcallback.register("onNPCDeathProc", onNPCDeathProcCall)
end)
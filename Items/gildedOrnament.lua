local path = "Items/Resources/"

it.GildedOrnament = Item.new("Gilded Ornament")
it.GildedOrnament.pickupText = "A miracle?" 
it.GildedOrnament.sprite = Sprite.load("GildedOrnament", path.."Gilded Ornament.png", 1, 15, 15)
it.GildedOrnament.color = "p"

local onPlayerStepCall = function(player)
	local count = player:countItem(it.GildedOrnament)
	if count > 0 then
		playerAc = player:getAccessor()
		playerData = player:getData()
		if playerAc.sp == 0 then 
			playerAc.sp = 1
			playerData.stored_sp = false
		elseif playerAc.sp_dur ~= 0 and not playerData.stored_sp then
			playerAc.sp = playerAc.sp + 1
			playerData.stored_sp = true
		end
	end
end

it.GildedOrnament:addCallback("pickup", function(player)
	tcallback.register("onPlayerStep", onPlayerStepCall)
end)

local path = "Items/Resources/"

it.BSuperfood = Item.new("B+ Superfood")
local sBSuperfood = Sound.load("BSuperfood", path.."bSuperfood")
it.BSuperfood.pickupText = "Heal quickly after 4 seconds on critical health." 
it.BSuperfood.sprite = Sprite.load("BSuperfood", path.."B+ Superfood.png", 1, 15, 15)
it.BSuperfood:setTier("uncommon")
it.BSuperfood:setLog{
	group = "uncommon",
	description = "&g&Heal 400% faster&!& for &y&4 seconds&!& after staying below &y&20% hp for 4 seconds&!&.",
	story = "Since the reunion last week I couldn't help but notice... Darling you are sooooo thin!! You have to eat more!\nThis plus some supplements (that I will be sending your way soon) will make you strong and healthy. Can't make it to a long life if you don't live a healthy diet!!!",
	destination = "Dorm 399,\nPaulson University,\nEarth",
	date = "05/06/2056"
}
callback.register("onItemRemoval", function(player, item, amount)
	if item == it.BSuperfood then
		player:getData().bSuperfood = player:getData().bSuperfood - amount
	end
end)

local onPlayerStepCall = function(player)
	local bSuperfood = player:getData().bSuperfood
	if bSuperfood and bSuperfood > 0 then
		local playerAc = player:getAccessor()
		local playerData = player:getData()
		if playerAc.hp < playerAc.maxhp * 0.2 and not playerData.superFoodTimer3 then
			playerData.superFoodTimer = (playerData.superFoodTimer or 0) + 1
			if playerData.superFoodTimer >= 4 * 60 then
				par.SporeOld:burst("middle", player.x, player.y, global.quality * 5)
				sBSuperfood:play(0.9 + math.random() * 0.2)
				playerData.superFoodTimer2 = 4 * 60
				playerData.superFoodTimer3 = playerData.superFoodTimer2 + 4 * 60 -- secret cooldown!
			end
		elseif playerData.superFoodTimer then
			playerData.superFoodTimer = nil
		end
		if playerData.superFoodTimer2 then
			if playerData.superFoodTimer2 > 0 then
				playerAc.hp = playerAc.hp + playerAc.hp_regen * (2 + 2 * bSuperfood) 
				playerData.superFoodTimer2 = playerData.superFoodTimer2 - 1
			else
				playerData.superFoodTimer2 = nil
			end
		end
		if playerData.superFoodTimer3 then
			if playerData.superFoodTimer3 > 0 then
				playerData.superFoodTimer3 = playerData.superFoodTimer3 - 1
			else
				playerData.superFoodTimer3 = nil
			end
		end
	end
end

local onPlayerHUDDrawCall = function(player, x, y)
	local playerData = player:getData()
	if playerData.superFoodTimer2 then
		local healthx, healthy = x - 34, y + 29
		local healthxmax, healthymax = 159, 6
		if #misc.players > 1 and not net.online then
			healthx, healthy = x - 4, y + 24
			healthxmax, healthymax = 100, 6
		end
		graphics.alpha(math.min(playerData.superFoodTimer2 * 0.05, 0.8) + math.sin(playerData.superFoodTimer2 * 0.05) * 0.3)
		graphics.color(Color.mix(Color.WHITE, Color.GREEN, playerData.superFoodTimer2 - (4 * 60)))
		graphics.rectangle(healthx, healthy, healthx + healthxmax, healthy + healthymax, true)
		graphics.rectangle(healthx - 1, healthy - 1, healthx + healthxmax + 1, healthy + healthymax + 1, true)
	end
end

it.BSuperfood:addCallback("pickup", function(player)
	player:getData().bSuperfood = (player:getData().bSuperfood or 0) + 1
	tcallback.register("onPlayerStep", onPlayerStepCall)
	tcallback.register("onPlayerHUDDraw", onPlayerHUDDrawCall)
end)
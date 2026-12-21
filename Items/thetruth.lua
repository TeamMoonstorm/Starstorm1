local path = "Items/Resources/"

it.TheTruth = Item.new("The Truth")
it.TheTruth.pickupText = "See The Truth." 
it.TheTruth.sprite = spr.Random
it.TheTruth.isUseItem = true
it.TheTruth.useCooldown = 45
it.TheTruth.color = "or"

it.TheTruth:addCallback("use", function(player)
	for _, sprite in ipairs(Sprite.findAll()) do
		sprite:replace(spr.FntTinyAlt)
	end
end)

--there is no truth, nothing we know can be taken as the truth, all we do is believe.
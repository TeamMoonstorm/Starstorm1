local path = "Items/Resources/"

it.VoidShard = Item.new("Void Shard")
it.VoidShard.pickupText = "What have I done?" 
it.VoidShard.sprite = Sprite.load("Void Shard", path.."Void Shard.png", 1, 15, 15)
it.VoidShard.color = "p"

it.VoidShard:addCallback("pickup", function(player)
	global.shardCount = global.shardCount + 1
	save.write("shardCount", global.shardCount)
	player:removeItem(it.VoidShard, 1)
	global.showVoidCurrency = true
end)
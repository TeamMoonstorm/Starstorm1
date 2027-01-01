local path = "Items/Resources/"

it.InnocentsInjury = Item.new("Innocent's Injury")
--local sInnocentsInjury = Sound.load("InnocentsInjury", path.."InnocentsInjury")
it.InnocentsInjury.pickupText = "This blood is not mine." 
it.InnocentsInjury.sprite = Sprite.load("InnocentsInjury", path.."Innocent's Injury.png", 1, 14, 14)
itp.sibylline:add(it.InnocentsInjury)
it.InnocentsInjury.color = col.itemSibyline
callback.register("onLogBookSibylline", function()
it.InnocentsInjury:setLog{
	group = "end",
	description = "Getting hit &y&burns nearby enemies&!& for double of the damage received.",
	story = "A solidified droplet which fills me with sorrow. Something wasn't right about it, it didn't look natural, no, this blood was trickled from unimaginable cruelty.",
	priority = "&"..it.InnocentsInjury.color.gml.."&Unknown",
	destination = "",
	date = "Unknown"
}
end)

if obj.NemesisAcrid then
	NPC.registerBossDrops(obj.NemesisAcrid, 100)
	NPC.addBossItem(obj.NemesisAcrid, it.InnocentsInjury)
end
local onHitCall = function(damager, hit)
	if hit:getData().innocentInjury then
		local r = 200
		local selfTeam = hit:get("team")
		local q = (8 * (3 / global.quality))
		for _, actor in ipairs(pobj.actors:findAllEllipse(hit.x - r, hit.y - r, hit.x + r, hit.y + r)) do
			if actor:get("team") ~= selfTeam then
				DOT.applyToActor(actor, DOT_FIRE, damager:get("damage") * 0.4, 5, "innInj", true)
				if global.quality > 1 then
					local dis = distance(hit.x, hit.y, actor.x, actor.y)
					local amount = dis / q
					for i = 1, amount do
						local ratio = (i * dis) / amount
						local xx, yy = pointInLine(hit.x, hit.y, actor.x, actor.y, ratio)
						par.Fire4:burst("middle", xx, yy, 1)
					end
				end
			end
		end
	end
end
callback.register("onItemPickup", function(item, player)
	if item:getItem() == it.InnocentsInjury then
		if not player:getData().innocentInjury then
			player:getData().innocentInjury = true
		end
		
		if player:getSurvivor() == sur.Acrid then
			item:set("text2", "This blood is mine.")
		end
		
		tcallback.register("onHit", onHitCall)
	end
end)
callback.register("onItemRemoval", function(player, item, amount)
	if item == it.Augury then
		if amount >= player:countItem(it.Augury) then
			player:getData().innocentInjury = nil
			tcallback.unregister("onHit", onHitCall)
		end
	end
end)

it.RelicDuality = Item.new("Relic of Duality")
local parRelicDuality = par.Fire3
parRelicDuality:color(Color.YELLOW,Color.RED,Color.BLACK)
parRelicDuality:scale(0.6, 0.6)
it.RelicDuality.pickupText = "All attacks deal blazing damage, BUT all damage taken freezes you." 
it.RelicDuality.sprite = Sprite.load("RelicDuality", "Items/Resources/Relic of Duality.png", 1, 13, 14)
itp.relic:add(it.RelicDuality)
it.RelicDuality.color = col.itemRelic
callback.register("onLogBookRelic", function()
it.RelicDuality:setLog{
	group = "end",
	description = "&y&All attacks deal blazing damage, &p&BUT &r&all damage taken freezes you&!&.",
	story = "A strange, yet familiar force was awakened as I approached. A risk to be taken in exchange for valuable power, a contradictory one. Every light comes with darkness, every pain comes with great joy, but this fire.. Brought a freezing cold.",
	priority = "&b&Field-Found&!&",
	destination = "Unknown",
	date = "Unknown"
}
end)

local preHitCall = function(damager, hit)
	local damagerParent = damager:getParent()
	if damagerParent and damagerParent:isValid() then
		local damagerAc = damager:getAccessor()
		
		if isa(damagerParent, "PlayerInstance") then
			local relicDuality = damagerParent:countItem(it.RelicDuality)
			if relicDuality > 0 then
				DOT.applyToActor(hit, DOT_FIRE, damagerAc.damage * 0.4, relicDuality * 6, "relicDuality", false)
			end
		elseif isa(damagerParent, "ActorInstance") and damagerParent:get("team") == "enemy" then
			if isa(hit, "PlayerInstance") then
				local relicDuality = hit:countItem(it.RelicDuality)
				if relicDuality > 0 then
					if not hit:hasBuff(buff.slow) then
						hit:applyBuff(buff.slow, 110)
					else
						damagerAc.freeze = (relicDuality / 2) * 0.5
					end
				end
			end
			
		end
	end
end

local onPlayerStepCall = function(player)
	if global.quality > 1 and player:countItem(it.RelicDuality) > 0 and math.chance(21) then
		parRelicDuality:burst("below", player.x + math.random(-3,3), player.y + math.random(-5,3), 1)
	end
end

it.RelicDuality:addCallback("pickup", function(player)
	tcallback.register("preHit", preHitCall)
	tcallback.register("onPlayerStep", onPlayerStepCall)
end)
local path = "Items/Resources/"

it.NucleusGems = Item.new("Nucleus Gems")
--local sNucleusGems = Sound.load("NucleusGems", path.."nucleusGems")
local sprGemDrop = Sprite.load("NucleusGemsDrop", path.."gemDrop.png", 4, 11, 9)
it.NucleusGems.pickupText = "Sharp, bright, incalculable value."
it.NucleusGems.sprite = Sprite.load("NucleusGems", path.."Nucleus Gems.png", 1, 15, 15)
itp.sibylline:add(it.NucleusGems)
it.NucleusGems.color = col.itemSibyline
callback.register("onLogBookSibylline", function()
it.NucleusGems:setLog{
	group = "end",
	description = "Gold drops become sharp gems, &y&dealing damage to enemies on contact&!&.",
	story = "Finding treasure, a rush of excitement. My weakness? Not taking it all.",
	priority = "&"..it.NucleusGems.color.gml.."&Unknown",
	destination = "",
	date = "Unknown"
}
end)
local preStepCall = function()
	if runData.nucleusGems then
		for _, gold in ipairs(obj.EfGold:findAll()) do
			local selfData = gold:getData()
			local selfAc = gold:getAccessor()
			if selfAc.target ~= -4 then 
				selfData.originalTarget = gold:get("target")
			end
			if runData.nucleusGems[selfData.originalTarget] then
				if selfData.nucleusGem == nil then
					selfData.nucleusGem = true
					gold.sprite = sprGemDrop
				else
					local targetI = Object.findInstance(selfData.originalTarget)
					if targetI and targetI:isValid() then
						if ar.Gathering.active then
							selfAc.target = -4
							if global.timer % 15 == 0 then
								misc.fireExplosion(gold.x, gold.y, 5 / 19, 5 / 4, targetI:get("damage") * 0.125, targetI:get("team"), nil, spr.Sparks11)
							end
						else
							if global.timer % 10 == 0 then
								misc.fireExplosion(gold.x, gold.y, 5 / 19, 5 / 4, targetI:get("damage") * 0.25, targetI:get("team"), nil, spr.Sparks11)
							end
						end
					end
				end
			end
		end
	end
end
it.NucleusGems:addCallback("pickup", function(player)
	if runData.nucleusGems then
		runData.nucleusGems[player.id] = true
	else
		runData.nucleusGems = {}
		runData.nucleusGems[player.id] = true
	end
	tcallback.register("preStep", preStepCall)
end)
callback.register("onItemRemoval", function(player, item, amount)
	if item == it.NucleusGems and player:countItem(item) == 0 then
		runData.nucleusGems[player.id] = nil
		tcallback.unregister("preStep", preStepCall)
	end
end)
if obj.NemesisMiner then
	NPC.registerBossDrops(obj.NemesisMiner, 100)
	NPC.addBossItem(obj.NemesisMiner, it.NucleusGems)
end

local path = "Artifacts/Resources/"

-- Deviation
ar.Deviation = Artifact.new("Deviation")
ar.Deviation.loadoutSprite = Sprite.load("Deviation", path.."deviation", 2, 18, 18)
ar.Deviation.loadoutText = "Pick an item for enemies and allies after teleporter events."
ar.Deviation.pickupSprite = Sprite.load("DeviationPickup", path.."deviationPickup", 1, 14, 14)
ar.Deviation.pickupName = "Artifact of Deviation"

obj.DeviationPickup = ar.Deviation:getObject()

ss.blacklist.deviation = {
	--[obj.LizardFG] = true,
	--[obj.LizardF] = true,
	[obj.Worm] = true,
	[obj.WormHead] = true,
	[obj.WormBody] = true,
	--[obj.Jelly] = true,
	--[obj.Bug] = true
}
if obj.Arraign1 then
	ss.blacklist.deviation[obj.Arraign1] = true
	ss.blacklist.deviation[obj.Arraign2] = true
	ss.blacklist.deviation[obj.BossShape] = true
end

rm.voidGates:createInstance(obj.DeviationPickup, 496, 1836)
rm.voidGates:createInstance(obj.ArtifactNoise, 496, 1830)

callback.register("onStep", function()
	if ar.Deviation.active then
		for _, tp in ipairs(obj.Teleporter:findAll()) do
			if tp:get("active") == 3 and Stage.getCurrentStage() ~= stg.VoidShop then
				if not tp:getData().deviationLocked then
					tp:getData().deviationLocked = true
					if net.host then
						createSynced(obj.ItemPicker2, tp.x, tp.y)
					end
					tp.visible = false
					tp:set("locked", 1)
				end
				break
			end
		end
		
		for _, actor in ipairs(pobj.actors:findAll()) do
			local actorObj = actor:getObject()
			if actor:get("team") == "enemy" and not ss.blacklist.deviation[actorObj] then
				--if actorObj ~= obj.Slime or actor:get("size_s") == 1 then
					if actor:getData().deviated then
						otherNpcItems(actor)
					else
						if not actor:get("hippo2") then
							if runData.deviationItems then
								local items = runData.deviationItems
								for item, count in pairs(items) do
									NPCItems.giveItem(actor, item, count)
								end
							end
						end
						
						if actorObj == obj.TotemController then
							for _, part in ipairs(actor:getData().parts) do
								part:set("maxhp", actor:get("maxhp") / 20) 
								part:set("hp", part:get("maxhp"))
							end
						end
						actor:getData().deviated = true
					end
				--end
			end
		end
	end
end)

--[[callback.register("onStageEntry", function()
	if ar.Deviation.active then
		local tp = obj.Teleporter:findAll()
		if tp
	end
end)]]
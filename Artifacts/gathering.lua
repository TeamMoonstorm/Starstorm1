local path = "Artifacts/Resources/"

-- Gathering
ar.Gathering = Artifact.new("Gathering")
ar.Gathering.loadoutSprite = Sprite.load("Gathering", path.."gathering", 2, 18, 18)
ar.Gathering.loadoutText = "Gold drops are doubled but they must be picked up."
ar.Gathering.pickupSprite = Sprite.load("GatheringPickup", path.."gatheringPickup", 1, 14, 14)
ar.Gathering.pickupName = "Artifact of Gathering"

obj.GatheringPickup = ar.Gathering:getObject()
rm.Overgrowth:createInstance(obj.GatheringPickup, 176, 660)
rm.Overgrowth:createInstance(obj.ArtifactNoise, 196, 660)

callback.register("postStep", function()
	if ar.Gathering.active then
		for _, gold in ipairs(obj.EfGold:findAll()) do -- this is silly but the nucleus gems exception is a problem
			--if not runData.nucleusGems or not runData.nucleusGems[gold:get("target")] or gold:getData().nucleusGem then
				local data = gold:getData()
				if not data.editedGath then
					data.editedGath = true
					gold:set("value", gold:get("value") * 2)
					data.life = 1000
				end
				if not data.editedGath2 and gold:get("target") > 0 then
					data.editedGath2 = true
					
					--[[if not runData.nucleusGems or not runData.nucleusGems[gold:get("target")] then
						gold:set("target", -4)
					end]]
				end
				if gold:getAlarm(1) ~= -1 and (not runData.nucleusGems or not runData.nucleusGems[gold:get("target")]) then
					gold:setAlarm(1, -1)
				end
				local n = 0
				while Stage.collidesPoint(gold.x, gold.y) and n < 20 do
					gold.y = gold.y - 1
					n = n + 1
				end
				if (data.life or 0) > 0 then
					data.life = data.life - 1
					if data.life < 100 and data.life % 10 < 2 then
						gold.visible = false
					else
						gold.visible = true
					end
				else
					gold:destroy()
				end
			--end
		end
	else -- direct to inventory
		for i, gold in ipairs(obj.EfGold:findAll()) do
			if not gold:getData().editedF then
				gold:getData().editedF = true
				if i > 70 then
					local val = gold:get("value")
					misc.setGold(misc.getGold() + val)
					gold:destroy()
				end
			end
		end
	end
end)

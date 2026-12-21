local path = "Artifacts/Resources/"

-- Destiny
ar.Destiny = Artifact.new("Zenith")
ar.Destiny.loadoutSprite = Sprite.load("Destiny", path.."Destiny", 2, 18, 18)
ar.Destiny.loadoutText = "The Void invades the map every 15 minutes."
ar.Destiny.pickupSprite = Sprite.load("DestinyPickup", path.."DestinyPickup", 1, 14, 15)
ar.Destiny.pickupName = "Artifact of Zenith"

obj.DestinyPickup = ar.Destiny:getObject()

local enemySpawnFunc = setFunc(function(spawn, cardName)
	local card = MonsterCard.find(cardName)
	spawn:set("child", card.object.id)
	spawn:set("sound_spawn", card.sound.id)
	spawn.sprite = card.sprite
end)

local doSpawn = function(doChest)
	if net.host then
		for i = 1, 3 + #misc.players * 4 do
			local players = {}
			for _, player in ipairs(misc.players) do
				if player:get("dead") == 0 then
					table.insert(players, player)
				end
			end
			local player = table.irandom(players)
			local w, h = 300, 150
			local grounds = obj.B:findAllRectangle(player.x - w, player.y - h, player.x + w, player.y + h)
			local ground
			if #grounds == 0 then ground = obj.B:findNearest() else ground = table.irandom(grounds) end
			local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
			local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
			local x, y = math.random(groundL, groundR), ground.y
			local options = {}
			table.insert(options, mcard.VoidGuard or mcard.TempleGuard)
			if mcard.SlagGolem then
				table.insert(options, mcard.SlagGolem)
				table.insert(options, mcard.Caregiver)
				table.insert(options, mcard.Skewer)
				table.insert(options, mcard.Shudder)
				table.insert(options, mcard.Twirl)
			end
			local card = table.irandom(options)
			local cardName = card:getName()
			createSynced(obj.Spawn, x, y - card.sprite.height + card.sprite.yorigin, enemySpawnFunc, cardName)
		end
		if doChest then
			local ground = table.irandom(obj.B:findAll())
			local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
			local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
			local x, y = math.random(groundL, groundR), ground.y
			createSynced(obj.VoidChest, x, y - 18)
		end
	end
	local flash2 = obj.WhiteFlash:create(0, 0)
	flash2:set("rate", 0.01)
	flash2.blendColor = col.voidMagenta
	flash2.alpha = 0.7
	Sound.find("VoidPortal"):play(0.7 + math.random() * 0.2, 0.9)
end

callback.register("onStep", function()
	if ar.Destiny.active and global.rormlflag.origin_glitch and misc.getTimeStop() > 0 and misc.hud:get("minute") > 0 and misc.hud:get("minute") % 15 == 0 and misc.hud:get("second") == 0 and global.timer % 60 == 0 then
		doSpawn(false)
	end
end)

callback.register("onMinute", function(minute)
	if ar.Destiny.active then
		local mminute = minute + 1
		if mminute % 15 == 0 then
			doSpawn(true)
		end
	end
end)

local req = {
	ar.Prestige,
	ar.Multitude,
	ar.Adversity,
	ar.Gathering,
	ar.Cognation,
	ar.Eminence,
	ar.Havoc,
	ar.Displacement,
	ar.Deviation
}

local sprSlots = Sprite.load("ArtifactSlots", "Gameplay/artifactSlots", 1, 8, 8)

obj.ArtifactSlots = Object.new("ArtifactSlots")
obj.ArtifactSlots.sprite = sprSlots
obj.ArtifactSlots:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.artifacts = {}
	local i = 0
	for _, artifact in ipairs(req) do
		if artifact.active then
			selfData.artifacts[artifact] = true
			i = i + 1
		end
	end
	if i >= #req then
		selfData.hasAll = true
	end
end)

obj.ArtifactSlots:addCallback("draw", function(self)
	local selfData = self:getData()
	for i, artifact in ipairs(req) do
		if selfData.artifacts[artifact] then
			graphics.drawImage{
				image = artifact.loadoutSprite,
				x = self.x + 16 * (i - 1),
				y = self.y,
				color = Color.PINK,
				alpha = 0.8 + math.sin(global.timer * 0.05) * 0.3
			}
		end
	end
end)
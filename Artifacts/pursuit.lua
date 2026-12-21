local path = "Artifacts/Resources/"

-- Pursuit
ar.Pursuit = Artifact.new("Pursuit")
ar.Pursuit.loadoutSprite = Sprite.load("Pursuit", path.."pursuit", 2, 18, 18)
ar.Pursuit.loadoutText = "Characters move faster near enemies."
ar.Pursuit.pickupSprite = Sprite.load("PursuitPickup", path.."pursuitPickup", 1, 15, 15)
ar.Pursuit.pickupName = "Artifact of Pursuit"

obj.PursuitPickup = ar.Pursuit:getObject()

ss.blacklist.pursuit = {
	[obj.WormBody] = true,
	[obj.WurmBody] = true,
	--[obj.LizardF] = true,
	--[obj.LizardFG] = true
}

callback.register("onActorStep", function(player)
	if ar.Pursuit.active and player:isValid() and not ss.blacklist.pursuit[player:getObject()] then
		local playerAc = player:getAccessor()
		if player:getData().pursuitBuffed then
			if player:getData().pursuitBuffed > 0 then
				if player.visible then
					local trail = obj.EfTrail:create(player.x, player.y)
					trail.alpha = player.alpha * 0.5
					trail.sprite = player.sprite
					trail.subimage = player.subimage
					trail.xscale = player.xscale
					trail.yscale = player.yscale
					trail.angle = player.angle
					trail.depth = player.depth + 1
				end
				player:getData().pursuitBuffed = player:getData().pursuitBuffed - 1
			else
				playerAc.pHmax = playerAc.pHmax - 0.7
				player:getData().pursuitBuffed = nil
			end
		else
			local r = 200
			local myTeam = playerAc.team
			for _, actor in ipairs(pobj.actors:findAllEllipse(player.x - r, player.y - r, player.x + r, player.y + r)) do
				if actor:get("team") ~= myTeam then
					player:getData().pursuitBuffed = 20
					playerAc.pHmax = playerAc.pHmax + 0.7
					break
				end
			end
		end
	end
end)

local buttons

callback.register("globalRoomStart", function(room)
	if room == rm.WhistlingBasinVariant then
		buttons = {
			obj.ArtifactButton:create(2383, 795),
			obj.ArtifactButton:create(2580, 486)
		}
		buttons[1].xscale = -1
		buttons[1]:set("timer_length", 240)
		buttons[2]:set("timer_length", 240)
	end
end)

local protectorSpawnFunc = setFunc(function(spawn)
	spawn:set("child", obj.Protector.id)
	spawn:set("sound_spawn", Sound.find("GatekeeperSpawn", "Starstorm").id)
	spawn.sprite = Sprite.find("ProtectorSpawn", "Starstorm")
end)

callback.register("onStep", function()
	if Room.getCurrentRoom() == rm.WhistlingBasinVariant then
		local c = 0
		for _, i in ipairs(buttons) do
			if runData.arPursuitComplete then
				i:set("activated", 1)
			elseif i:isValid() and i:get("activated") == 1 then
				c = c + 1
			end
		end
		if c == 2 then
			runData.arPursuitComplete = true
			sfx.Achievement:play()
			if net.host then
				if not global.rormlflag.ss_disable_enemies then
					createSynced(obj.Spawn, 2207, 1002, protectorSpawnFunc)
				else
					obj.PursuitPickup:create(2208, 978)
					local s = obj.EfSparks:create(2208, 978)
					s.sprite = spr.EfRecall
					s.yscale = 1
					sfx.Teleporter:play()
				end
			end
		end
	end
end)

if obj.Protector then
	obj.Protector:addCallback("destroy", function(self)
		if Room.getCurrentRoom() == rm.WhistlingBasinVariant then
			if net.host then
				obj.PursuitPickup:create(2208, 978)
			end
			local s = obj.EfSparks:create(2208, 978)
			s.sprite = spr.EfRecall
			s.yscale = 1
			sfx.Teleporter:play()
		end
	end)
end
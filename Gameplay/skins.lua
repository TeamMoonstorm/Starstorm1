
-- All Skins data


------------------------------------------- COMMANDO -------------------------------------------

require("Survivors.Commando.Skins.Specialist")
require("Survivors.Commando.Skins.Nemesis")
require("Survivors.Commando.Skins.Fatmando")
require("Survivors.Commando.Skins.Anointed")

------------------------------------------- ENFORCER -------------------------------------------

require("Survivors.Enforcer.Skins.Heavy")
require("Survivors.Enforcer.Skins.Nemesis")
require("Survivors.Enforcer.Skins.Anointed")

------------------------------------------- HUNTRESS -------------------------------------------

require("Survivors.Huntress.Skins.Arbalist")
require("Survivors.Huntress.Skins.Nemesis")
require("Survivors.Huntress.Skins.Anointed")

------------------------------------------- BANDIT -------------------------------------------

require("Survivors.Bandit.Skins.Poacher")
require("Survivors.Bandit.Skins.Nemesis")
require("Survivors.Bandit.Skins.Reaper")
require("Survivors.Bandit.Skins.Anointed")

------------------------------------------- HAN-D -------------------------------------------

require("Survivors.HAN-D.Skins.R-MOR")
require("Survivors.HAN-D.Skins.Nemesis")
require("Survivors.HAN-D.Skins.Anointed")

callback.register("onPlayerDraw", function(player)
	if player:getSurvivor() == sur.HAND then
		local skin = SurvivorVariant.getActive(player)
		if skin then
			if #obj.JanitorGauge:findMatching("parent", player.id) > 0 then
				if not player:getData()._skinStateMemory then
					player:getData()._skinStateMemory = true
					player:setAnimation("shoot1", skin.animations.shoot1hot or spr.JanitorShoot1Hot)
					player:setAnimation("shoot4", skin.animations.shoot4hot or spr.JanitorShoot4Hot)
					player:setAnimation("walk", skin.animations.walkhot or spr.JanitorWalkHot)
					player:setAnimation("idle", skin.animations.idlehot or spr.JanitorIdleHot)
					player:setAnimation("jump", skin.animations.jumphot or spr.JanitorJumpHot)
					player:setAnimation("climb", skin.animations.climbhot or spr.JanitorClimbHot)
					player:setAnimation("death", skin.animations.death or spr.JanitorHead)
				end
			else
				if player:getData()._skinStateMemory then
					player:setAnimation("shoot1", skin.animations.shoot1 or spr.JanitorShoot1)
					player:setAnimation("shoot4", skin.animations.shoot4 or spr.JanitorShoot4)
					player:setAnimation("walk", skin.animations.walk or spr.JanitorWalk)
					player:setAnimation("idle", skin.animations.idle or spr.JanitorIdle)
					player:setAnimation("jump", skin.animations.jump or spr.JanitorJump)
					player:setAnimation("climb", skin.animations.climb or spr.JanitorClimb)
					player:setAnimation("death", skin.animations.death or spr.JanitorHead)
					player:getData()._skinStateMemory = nil
				end
			end
		end
	end
end)

------------------------------------------- ENGINEER -------------------------------------------

require("Survivors.Engineer.Skins.N-G")
--require("Survivors.Engineer.Skins.Nemesis")
require("Survivors.Engineer.Skins.FungusMan")
require("Survivors.Engineer.Skins.Anointed")

callback.register("postStep", function()
	for _, turret in ipairs(obj.EngiTurret:findAll()) do
		local data = turret:getData()
		if not data._skinCheck then
			data._skinCheck = true
			local parent = Object.findInstance(turret:get("parent"))
			if parent and parent:isValid() and isa(parent, "PlayerInstance") then
				local skin = SurvivorVariant.getActive(parent)
				
				if skin then
					if parent:get("scepter") <= 0 then
						turret.sprite = skin.animations.turretBase1 or spr.EngiTurret1Base
						turret:setAnimation("base", turret.sprite)

						turret:setAnimation("index2", skin.animations.turretRotate1 or spr.EngiTurret1HeadRotate)
						turret:setAnimation("rotate", skin.animations.turretRotate1 or spr.EngiTurret1HeadRotate)
						
						turret:setAnimation("shoot1", skin.animations.turretShoot1 or spr.EngiTurret1HeadShoot1)

						turret:setAnimation("index", skin.animations.turretSpawn1 or spr.EngiTurret1Spawn)
					else
						turret.sprite = skin.animations.turretBase2 or spr.EngiTurret2Base
						turret:setAnimation("base", turret.sprite)
							
						turret:setAnimation("index2", skin.animations.turretRotate2 or spr.EngiTurret2HeadRotate)
						turret:setAnimation("rotate", skin.animations.turretRotate2 or spr.EngiTurret2HeadRotate)
						
						turret:setAnimation("shoot1", skin.animations.turretShoot2 or spr.EngiTurret2HeadShoot1)

						turret:setAnimation("index", skin.animations.turretSpawn2 or spr.EngiTurret2Spawn)
					end
				end
			end
		end
	end
	--[[for _, mine in ipairs(obj.EngiTurret:findAll()) do
		local data = mine:getData()
		if not data._skinCheck then
			data._skinCheck = true
			local parent = Object.findInstance(mine:get("parent"))
			if parent and parent:isValid() and isa(parent, "PlayerInstance") then
				local skin = SurvivorVariant.getActive(parent)
				
				if skin then
					mine.sprite = skin.animations.MineIdle or spr.EngieMineIdle
				end
			end
		end
	end]]
end)

------------------------------------------- MINER -------------------------------------------

require("Survivors.Miner.Skins.Blacksmith")
require("Survivors.Miner.Skins.Nemesis")
require("Survivors.Miner.Skins.Anointed")

------------------------------------------- ACRID -------------------------------------------

require("Survivors.Acrid.Skins.Acerbid")
require("Survivors.Acrid.Skins.Nemesis")
require("Survivors.Acrid.Skins.Anointed")

------------------------------------------- MERCENARY -------------------------------------------

require("Survivors.Mercenary.Skins.Legionary")
require("Survivors.Mercenary.Skins.Nemesis")
require("Survivors.Mercenary.Skins.Combatant")
require("Survivors.Mercenary.Skins.Anointed")

------------------------------------------- SNIPER -------------------------------------------

require("Survivors.Sniper.Skins.Assassin")
require("Survivors.Sniper.Skins.Nemesis")
require("Survivors.Sniper.Skins.Hunter")
require("Survivors.Sniper.Skins.Anointed")

callback.register("postStep", function()
	for _, obj in ipairs(obj.SniperBar:findAll()) do
		local parent = obj:get("parent")
		if parent and parent > 0 then
			local parentI = Object.findInstance(parent)
			if parentI and parentI:getData().sniper_skill1 == true then
				parentI:set("bullet_ready", 1)
				parentI:getData().sniper_skill1 = false
				obj:destroy()
			end
		end
	end
	for _, obj in ipairs(obj.SniperDrone:findAll()) do
		local parent = obj:get("master")
		if parent and parent > 0 then
			local parentI = Object.findInstance(parent)
			if parentI and parentI:isValid() then
				local skin = SurvivorVariant.getActive(parentI)
				if skin and skin.animations.drone_idle then
					if obj.sprite == spr.SniperDroneIdle then
						obj.sprite = skin.animations.drone_idle
					elseif obj.sprite == spr.SniperDroneZap then
						obj.sprite = skin.animations.drone_zap
					elseif obj.sprite == spr.SniperDroneWarp then
						obj.sprite = skin.animations.drone_warp
					elseif obj.sprite == spr.SniperDroneShoot1 then
						obj.sprite = skin.animations.drone_shoot
					end
					if skin.animations.drone_turn and obj:get("sprite_turn") == spr.SniperDroneTurn.id then
						obj:set("sprite_turn", skin.animations.drone_turn.id)
					end
				end
			end
		end
	end
end)

------------------------------------------- LOADER -------------------------------------------

require("Survivors.Loader.Skins.Prosecutor")
require("Survivors.Loader.Skins.Nemesis")
require("Survivors.Loader.Skins.Pirate")
require("Survivors.Loader.Skins.Anointed")

------------------------------------------- CHEF -------------------------------------------

require("Survivors.CHEF.Skins.NINJA")
require("Survivors.CHEF.Skins.Nemesis")
require("Survivors.CHEF.Skins.Anointed")

if not global.rormlflag.ss_disable_survivors then
------------------------------------------- EXECUTIONER -------------------------------------------

require("Survivors.Executioner.Skins.Electrocutioner")
require("Survivors.Executioner.Skins.Nemesis")
require("Survivors.Executioner.Skins.Templar")
require("Survivors.Executioner.Skins.Anointed")

------------------------------------------- MULE -------------------------------------------

--require("Survivors.MULE.Skins.HINNY") neber eber
require("Survivors.MULE.Skins.Anointed")

------------------------------------------- Cyborg -------------------------------------------

require("Survivors.Cyborg.Skins.Imp")
require("Survivors.Cyborg.Skins.Hex")
require("Survivors.Cyborg.Skins.Anointed")

------------------------------------------- Technician -------------------------------------------

require("Survivors.Technician.Skins.Operator")
require("Survivors.Technician.Skins.Anointed")

------------------------------------------- Nucleator -------------------------------------------

require("Survivors.Nucleator.Skins.Anointed")

------------------------------------------- Baroness -------------------------------------------

require("Survivors.Baroness.Skins.Boaroness")
require("Survivors.Baroness.Skins.Anointed")

------------------------------------------- Chirr -------------------------------------------

require("Survivors.Beastmaster.Skins.Maid")
require("Survivors.Beastmaster.Skins.Anointed")

------------------------------------------- Pyro -------------------------------------------

require("Survivors.Pyro.Skins.Beekeeper")
require("Survivors.Pyro.Skins.Anointed")

------------------------------------------- DU-T -------------------------------------------

require("Survivors.DU-T.Skins.Delivery")
require("Survivors.DU-T.Skins.Anointed")

------------------------------------------- Knight -------------------------------------------

require("Survivors.Knight.Skins.Guardian")
require("Survivors.Knight.Skins.Crusader")
require("Survivors.Knight.Skins.Anointed")

------------------------------------------- Seraph -------------------------------------------

require("Survivors.Seraph.Skins.Precursor")
require("Survivors.Seraph.Skins.Anointed")

------------------------------------------- Spectator -------------------------------------------

require("Survivors.Spectator.Skins.Anointed")

end

-- MISC

callback.register("preHit", function(damager, hit)
	local parent = damager:getParent()
	if damager:getData().skin_spark then
		local sparks = obj.EfSparks:create(hit.x, hit.y)
		sparks.sprite = damager:getData().skin_spark
		sparks.depth = -1
		if parent and parent:isValid() and parent.x > hit.x then
			sparks.xscale = -1
		end
	end
end)

callback.register("onSkinInit", function(player, skin)
	if player:get("hp_regen") < 0 then
		player:set("hp_regen", 0) -- dont ask, not even i know why this happens once in a blue moon
	end
end)

-- ugly code


local paletteSetup = function(spawn, paletteid, eliteType)
	local spawnAc = spawn:getAccessor()
	spawnAc.alarm = -1
	spawnAc.child = 353
	spawnAc.sprite_palette = paletteid
	spawnAc.persistent = 1
	spawnAc.prefix_type = 1
	spawnAc.elite_type = eliteType.id
	spawn.spriteSpeed = 0
	spawn:getData().elite_check = true -- stops enemy elite code from running on it
end
local paletteCopyFields = function(spawn, instance, sprite, subimage, xscale)
	spawn.sprite = sprite or instance.sprite or spr.Nothing
	spawn.subimage = math.min((subimage or instance.subimage), (sprite or instance.sprite or spr.Nothing).frames)
	spawn.depth = instance.depth - 1
	spawn.x = math.round(instance.x)
	spawn.y = math.round(instance.y)
	spawn.alpha = instance.alpha
	spawn.angle = instance.angle
	spawn.xscale = xscale or instance.xscale
	spawn.visible = instance.visible
end


for _, survivor in ipairs(Survivor.findAll("Vanilla")) do
	local name = survivor:getName()
	local pal = Sprite.load(name.."_palette", "Survivors/"..name.."/palette", 1, 0, 0)
	EliteType.registerPalette(pal, obj.P)
	survivor:addCallback("init", function(player)
		player:setAnimation("palette", pal)
	end)
end

local skinnedPlayers = {}

postPlayerStepCall = function(player)
	for i, player in ipairs(skinnedPlayers) do
		if player:isValid() then
			local playerData = player:getData()
			if playerData.eliteSkin and player:get("dead") == 0 then
				if playerData.fakeSprite and playerData.fakeSprite:isValid() then
					paletteCopyFields(playerData.fakeSprite, player)
				else
					local fakeSprite = obj.Spawn:create(math.round(player.x), math.round(player.y))
					paletteSetup(fakeSprite, (player:get("sprite_palette") or 1), playerData.eliteSkin)
					paletteCopyFields(fakeSprite, player)
					playerData.fakeSprite = fakeSprite
				end
				if player:getSurvivor() == sur.Huntress then -- this doesnt work completely right for some reason
					local sprite2 = Sprite.fromID(player:get("sprite_index2")) or spr.Nothing
					if player:get("half") == 0 then sprite2 = spr.Nothing end
					if playerData.fakeSprite2 and playerData.fakeSprite2:isValid() then
						paletteCopyFields(playerData.fakeSprite2, player, sprite2, player:get("image_index2"), player:get("image_xscale2"))
					else
						local fakeSprite2 = obj.Spawn:create(math.round(player.x), math.round(player.y))
						paletteSetup(fakeSprite2, (player:get("sprite_palette") or 1), playerData.eliteSkin)
						paletteCopyFields(fakeSprite2, player, sprite2, player:get("image_index2"), player:get("image_xscale2"))
						playerData.fakeSprite2 = fakeSprite2
					end
				end
			end
		else
			table.remove(skinnedPlayers, i)
		end
	end
	for _, corpse in ipairs(obj.EfPlayerDead:findAll()) do
		if corpse:getData().fakeSprite and corpse:getData().fakeSprite:isValid() then
			paletteCopyFields(corpse:getData().fakeSprite, corpse)
		else
			local nearPlayer = obj.P:findNearest(corpse.x, corpse.y)
			if nearPlayer and nearPlayer:isValid() then
				if nearPlayer:getData().fakeSprite then
					local fakeSprite = obj.Spawn:create(math.round(corpse.x), math.round(corpse.y))
					paletteSetup(fakeSprite, (nearPlayer:get("sprite_palette") or 1), nearPlayer:getData().eliteSkin)
					paletteCopyFields(fakeSprite, corpse)
					corpse:getData().fakeSprite = fakeSprite
				end
			end
		end
	end
end

callback.register("onPlayerDeath", function(player)
	if player:getData().fakeSprite then
		if player:getData().fakeSprite:isValid() then
			if player:get("sprite_death_2") then
				player:getData().fakeSprite.sprite = Sprite.fromID(player:get("sprite_death_2")) or spr.Nothing
			else
				player:getData().fakeSprite:destroy()
			end
		end
	end
end)

playerSetEliteSkin = function(player, eliteType)
	player:getData().eliteSkin = eliteType
	if player:getData().fakeSprite and player:getData().fakeSprite:isValid() then
		player:getData().fakeSprite:destroy()
	end
	player:getData().fakeSprite = nil
	if not contains(skinnedPlayers, player) then
		table.insert(skinnedPlayers, player)
	end
	tcallback.register("postPlayerStep", postPlayerStepCall)
end

playerRemoveEliteSkin = function(player)
	player:getData().eliteSkin = nil
	if player:getData().fakeSprite and player:getData().fakeSprite:isValid() then
		player:getData().fakeSprite:destroy()
	end
	player:getData().fakeSprite = nil
	for i, pplayer in ipairs(skinnedPlayers) do
		if pplayer == player then
			table.remove(skinnedPlayers, i)
			break
		end
	end
	if #skinnedPlayers == 0 then
		tcallback.unregister("postPlayerStep", postPlayerStepCall)
	end
end
-- BEEKEEPER

local path = "Survivors/Pyro/Skins/Beekeeper/"

local survivor = Survivor.find("Pyro", "Starstorm")
local sprSelect = Sprite.load("BeekeeperSelect", path.."Select", 16, 2, 0)
local Beekeeper = SurvivorVariant.new(survivor, "Beekeeper", sprSelect, {
	idle = Sprite.load("BeekeeperIdle", path.."idle", 5, 4, 6),
	walk = Sprite.load("BeekeeperWalk", path.."walk", 8, 8, 6),
	walkShoot = Sprite.load("BeekeeperWalkShoot", path.."walkShoot", 8, 8, 7),
	jump = Sprite.load("BeekeeperJump", path.."jump", 5, 4, 6),
	climb = Sprite.load("BeekeeperClimb", path.."climb", 2, 4, 7),
	death = Sprite.load("BeekeeperDeath", path.."death", 15, 11, 14),
	decoy = Sprite.load("BeekeeperDecoy", path.."decoy", 1, 9, 11),
	
	shoot1 = Sprite.load("BeekeeperShoot1", path.."shoot1", 3, 7, 6),
	shoot3 = Sprite.load("BeekeeperShoot3", path.."shoot3", 5, 11, 6),
	shoot4 = Sprite.load("BeekeeperShoot4", path.."shoot4", 12, 15, 14),
	
	fire1 = Sprite.load("BeekeeperFire1", path.."fire1", 8, 7, 14),
	fire2 = Sprite.load("BeekeeperFire2", path.."fire2", 6, 7, 20),
	
	heatBar = Sprite.load("BeekeeperBar", path.."heatBar", 2, 14, 10),
	palette = Sprite.load("BeekeeperPal", path.."Palette", 1, 0, 0)
}, Color.Orange)
SurvivorVariant.setInfoStats(Beekeeper, {{"Strength", 6}, {"Vitality", 5}, {"Toughness", 4}, {"Agility", 6}, {"Difficulty", 6}, {"Honey", 10}})
SurvivorVariant.setDescription(Beekeeper, "The &y&Beekeeper&!& carries beehives to fulfill his honey transport mission. He won't be afraid to risk the honey to defend himself if the situation calls for it.")

local sprSkills = Sprite.load("BeekeeperSkills", path.."Skills", 4, 0, 0)
local sprOriginalSkills = spr.Pyro_Skills

SurvivorVariant.setLoadoutSkill(Beekeeper, "Honey Extraction", "Consume honey to shoot it forward for &y&80% damage.&!& Applies honey, &y&slowing enemies down.", sprSkills, 1)
SurvivorVariant.setLoadoutSkill(Beekeeper, "Beehive Effect", "Launch bees at a short range, dealing &y&10x20% damage over time&!&. Charges honey per enemy affected.", sprSkills, 2)
SurvivorVariant.setLoadoutSkill(Beekeeper, "The Big One", "Liberate a hunter bee that attacks enemies affected by honey for up to &y&15x200% damage.&!& After 10 seconds it returns, &g&healing for up to 15x4% hp", sprSkills, 3)

local sShoot1 = Sound.load("BeekeeperShoot1", path.."HoneyLoop")
local sShoot2 = Sound.load("BeekeeperShoot2", path.."BeesLoop")
local sShoot4_1 = Sound.load("BeekeeperShoot4_1", path.."BeeSpawn")
local sShoot4_2 = Sound.load("BeekeeperShoot4_2", path.."BeeAttack")
local sShoot4_3 = Sound.load("BeekeeperShoot4_3", path.."BeeReturn")


local efColor = Color.fromHex(0xEFB953)

Beekeeper.endingQuote = "..and so he left, unable to contain a new swarm."

buff.honey = Buff.new("honey")
buff.honey.sprite = Sprite.load("buff", path.."Buff", 1, 9, 9)
buff.honey.subimage = 1
buff.honey:addCallback("start", function(actor)
	local speedChange = actor:get("pHmax") * 0.6
	actor:set("pHmax", actor:get("pHmax") - speedChange)
	actor:getData().honeyLastSpeed = speedChange
	if onScreen(actor) then
		sfx.SpitterSpawn:play(2.6 + math.random() * 0.7)
	end
end)
buff.honey:addCallback("end", function(actor)
	if actor:getData().honeyLastSpeed then
		actor:set("pHmax", actor:get("pHmax") + actor:getData().honeyLastSpeed)
		actor:getData().honeyLastSpeed = nil
	end
end)

local onPlayerStepCall = function(player)
	local playerData = player:getData()
	if playerData._scz2 then
		local playerAc = player:getAccessor()
		if playerAc.z_skill == 1 or playerAc.x_skill == 1 then 
			player.xscale = playerData._scz2
		end
	end
end

local preHitCall = function(damager, hit)
	if damager:getData().isBeeSkill then
		local parent = damager:getParent()
		parent:getData().beedEnemies[hit] = true
		--[[if hit:hasBuff(buff.honey) then
			if parent and parent:isValid() then
				DOT.applyToActor(hit, DOT_BEES, 0.8 * parent:get("damage") * 0.1, 15, "pyro_bees_x2", true)
			end
		end]]
	end
end

local onDrawCall = function()
	for _, player in ipairs(misc.players) do
		if player:getSurvivor() == sur.Pyro and player:get("dead") == 0 then
			local playerData = player:getData()
			if playerData.heat < playerData.maxHeat then
				local roundedx = math.round(player.x)
				local sub = 1
				--[[if playerData.heat >= playerData.maxHeat * 0.7 then
					sub = 2
				end]]
				
				local yy = math.round(player.y) + 11
				
				graphics.drawImage{
					image = player:getAnimation("heatBar"),
					subimage = sub,
					x = roundedx,
					y = yy,
				}
				
				graphics.alpha(1)
				graphics.color(Color.BLACK)
				local xx = roundedx - 12 + (25 * (playerData.heat / playerData.maxHeat)) 
				
				local xxx = roundedx + 12
				graphics.rectangle(xx, yy, xxx, yy + 2, false)
			end
		end
	end
end

callback.register("onSkinInit", function(player, skin)
	if skin == Beekeeper then
		local playerData = player:getData()
		playerData.skin_skill1Override = true
		playerData.skin_skill2Override = true
		playerData._EfColor = efColor
		if Difficulty.getActive() == dif.Drizzle then
			player:survivorSetInitialStats(152, 12, 0.042)
		else
			player:survivorSetInitialStats(102, 12, 0.012)
		end
		player:setSkill(1,
		"Honey Extraction",
		"Consume honey to shoot it forward for 80% damage, applying Honey onto your enemies, slowing them down.",
		sprSkills, 1, 13)
		player:setSkill(2,
		"Beehive Effect",
		"Launch bees at a short range, dealing 20x10% damage over time. Charges honey per enemy affected.",
		sprSkills, 2, 17)
		player:setSkill(3,
		"Plan B",
		"Launch yourself forward. Honey increases verticality.",
		sprOriginalSkills, 3, 60 * 7)
		player:setSkill(4,
		"The Big One",
		"Liberate a guardian bee. The bee attacks enemies that have the Honey effect for up to 200x15%. After 10 seconds it returns, healing you for up to 15x4% hp.",
		sprSkills, 3, 10 * 60)
		
		playerData.particleBig = par.Honey
		playerData.particleSmall = par.Honey
		playerData.particleSmall2 = par.Honey
		playerData.maxHeat = 100
		playerData.heat = playerData.maxHeat
		playerData.heat_override = true
		playerData.beedEnemies = {}
		
		tcallback.register("preHit", preHitCall)
		tcallback.register("onDraw", onDrawCall)
		tcallback.register("onPlayerStep", onPlayerStepCall)
	end
end)
survivor:addCallback("scepter", function(player)
	if SurvivorVariant.getActive(player) == Beekeeper then
		player:setSkill(4,
		"The Big Ones",
		"Liberate two guardian bees. The bees attack enemies that have the Honey effect for up to 15x200%. After 10 seconds they returns, healing you for up to 4x15% hp each.",
		sprSkills, 4, 10 * 60)
	end
end)
survivor:addCallback("levelUp", function(player)
	if SurvivorVariant.getActive(player) == Beekeeper then
		player:survivorLevelUpStats(5, -2, 0.002, 1)
	end
end)

obj.BeekeeperTrail = Object.new("BeekeeperTrail")
obj.BeekeeperTrail.sprite = Sprite.load("BeekeeperTrail", path.."Trail", 4, 7, 0)
obj.BeekeeperTrail:addCallback("create", function(self)
	self:getData().team = "player"
	self:getData().life = 60 * 7
	self.subimage = math.random(1, self.sprite.frames)
	self.spriteSpeed = 0
	for i = 1, 200 do
		if Stage.collidesPoint(self.x, self.y) then
			break
		else
			self.y = self.y + 1
			if i == 200 then
				self:destroy()
			end
		end
	end
end)
obj.BeekeeperTrail:addCallback("step", function(self)
	local selfData = self:getData()
	for _, actor in ipairs(pobj.actors:findAllLine(self.x - 5, self.y - 1, self.x + 5, self.y - 1)) do
		local actorTeam = actor:get("team")
		if actorTeam ~= selfData.team and actor ~= selfData.parent then
			--if not actor:hasBuff(buff.honey) then
			--	sfx.SpitterSpawn:play(2.6 + math.random() * 0.7)
			--end
			actor:applyBuff(buff.honey, 5 * 60)
		end
	end
	if self:getData().life > 0 then
		self:getData().life = self:getData().life - 1
	elseif self.alpha > 0 then
		self.alpha = self.alpha - 0.1
	else
		self:destroy()
	end
end)

obj.BeekeeperBug = Object.new("BeekeeperBug")
local sprBugIdle = Sprite.load("BeekeeperBug", path.."bugIdle", 3, 14, 11)
local sprBugAttack = Sprite.load("BeekeeperBugAttack", path.."bugAttack", 10, 14, 11)
obj.BeekeeperBug.sprite = sprBugIdle
obj.BeekeeperBug:addCallback("create", function(self)
	self:getData().team = "player"
	self:getData().life = 60 * 10
	self:getData().maxSpeed = 2
	self:getData().healTimes = 1
	self:getData().offset = 0
	self:set("speed", 3)
	self.subimage = 1
	self.spriteSpeed = 0.25
end)
obj.BeekeeperBug:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	local target = selfData.target
	local parent = selfData.parent
	if selfData.life > 0 then
		if target and target:isValid() then
			if target.x > self.x then
				self.xscale = math.abs(self.xscale)
			else
				self.xscale = math.abs(self.xscale) * -1
			end
			if target:hasBuff(buff.honey) or target:getObject() == obj.WormBody then
				if selfData.sticked then
					local tImage = target.mask or target.sprite
					selfAc.speed = 0
					self.x = target.x
					self.y = target.y - tImage.yorigin + 5 - (selfData.offset * 2)
					self.depth = target.depth + 1
					
					if selfData.didDamage then
						if self.subimage >= 9 then
							selfData.didDamage = nil
						end
					else
						if math.floor(self.subimage) == 8 then
							selfData.didDamage = true
							if parent and parent:isValid() then
								parent:fireBullet(target.x, target.y, math.max(self.xscale, 0) * 180, 3, 2, spr.Sparks5):set("specific_target", target.id):set("stun", 1)
							end
							sShoot4_2:play(0.9 + math.random() * 0.2)
							selfData.healTimes = selfData.healTimes + 1
						end
					end
					
				else
					self.depth = -1
					self.spriteSpeed = 0.25 * (selfData.maxSpeed * 0.5)
					local fDirection = posToAngle(self.x, self.y, target.x, target.y)
					selfAc.direction = selfAc.direction + (angleDif(selfAc.direction, fDirection) * -0.05)
					selfAc.speed = selfData.maxSpeed
					
					if self:collidesWith(target, self.x, self.y) then
						selfData.sticked = true
					end
				end
			else
				selfData.target = nil
				selfData.sticked = false
			end
		else
			selfData.sticked = false
			selfAc.speed = math.approach(selfAc.speed, 0, selfAc.speed * 0.1)
			
			if self:collidesWith(obj.WormBody, self.x, self.y) then
				selfData.target = obj.WormBody:findNearest(self.x, self.y)
				selfData.sticked = true
			else
			
				local nearestInstance, nearestDis
				for _, actor in ipairs(pobj.actors:findAll()) do
					if not isa(actor, "PlayerInstance") or actor:get("dead") == 0 then
						if actor:get("team") ~= selfData.team and actor:hasBuff(buff.honey) then
							local dis = distance(self.x, self.y, actor.x, actor.y)
							if not nearestDis or dis < nearestDis then
								nearestInstance = actor
								nearestDis = dis
							end
						end
					end
				end
				if nearestInstance and nearestInstance:isValid() then
					selfData.target = nearestInstance
				end
			end
		end
		if target and target:isValid() and (target:hasBuff(buff.honey) or target:getObject() == obj.WormBody) and selfData.sticked then
			if self.sprite ~= sprBugAttack then
				self.sprite = sprBugAttack
				self.subimage = 8
			end
		elseif self.sprite == sprBugAttack then
			self.sprite = sprBugIdle
			self.subimage = 1
		end
		selfData.life = selfData.life - 1
	else
		self.sprite = sprBugIdle
		if not selfData.returning then
			selfData.returning = true
			sShoot4_3:play(0.9 + math.random() * 0.2)
		end
		if parent and parent:isValid() and distance(self.x, self.y, parent.x, parent.y) > 30 then
			if parent.x > self.x then
				self.xscale = math.abs(self.xscale)
			else
				self.xscale = math.abs(self.xscale) * -1
			end
			selfAc.direction = posToAngle(self.x, self.y, parent.x, parent.y)
			selfAc.speed = 4
		else
			if self.alpha > 0 then
				self.alpha = self.alpha - 0.1
			else
				if parent and parent:isValid() then
					local heal = math.ceil(selfData.healTimes * parent:get("maxhp") * 0.04)
					parent:set("hp", parent:get("hp") + heal)
					if global.showDamage then
						misc.damage(heal, parent.x, parent.y - 10, false, Color.DAMAGE_HEAL)
					end
				end
				self:destroy()
			end
		end
	end
end)

local function shootPrimary(player, range, damage, spr, ispr, index)
	local data = player:getData()
	if not player:collidesMap(player.x + 8 * player.xscale, player.y) and player:get("disable_ai") == 0 then
		local laserTurbine = player:countItem(it.LaserTurbine)
		if laserTurbine > 0 then
			player:set("turbinecharge", player:get("turbinecharge") + 0.9 * laserTurbine)
			if player:get("turbinecharge") >= 100 then
				player:set("turbinecharge", 0)
				misc.fireExplosion(player.x, player.y, 600 / 19, 20 / 4, player:get("damage") * 20, player:get("team"))
				obj.EfLaserBlast:create(player.x, player.y)
				sfx.GuardDeath:play(0.7)
			end
		end
		for i = 0, player:get("sp") do
			local bullet = player:fireBullet(player.x, player.y - 2, player:getFacingDirection(), range, damage * player:get("attack_speed") * 0.5, ispr, DAMAGER_BULLET_PIERCE)
			if index == 1 and data.heat >= 2 then
				local playerTeam = player:get("team")
				for _, actor in ipairs(pobj.actors:findAllLine(player.x, player.y - 2, player.x + range * player.xscale, player.y - 2)) do
					if actor:get("team") ~= playerTeam then
						actor:applyBuff(buff.honey, 6 * 60)
						--[[local actorMask = actor.mask or actor.sprite
						local feety = actor.y - actorMask.yorigin + actorMask.height 
						if not obj.BeekeeperTrail:findLine(actor.x, actor.y, actor.x, feety) then
							local trail = obj.BeekeeperTrail:create(actor.x, actor.y)
							trail:getData().team = player:get("team")
							trail:getData().parent = actor
						end]]
					end
				end
				for i = 0, 10 do
					local foundTrail = obj.BeekeeperTrail:findRectangle(player.x + (i * 10) * player.xscale, player.y - 10, player.x + ((i * 10) + 6) * player.xscale, player.y + 38)
					if foundTrail and foundTrail:isValid() then
						foundTrail:getData().life = 7 * 60
					else
						local trail = obj.BeekeeperTrail:create(player.x + (i * 10) * player.xscale, player.y - 10)
						trail:getData().team = player:get("team")
					end
				end
			elseif index == 2 then
				bullet:set("knockup", 1)
				bullet:set("stun", 1)
				--local damagex = damage
				if data.heat >= 2 then
					--damagex = damagex * 1.5
					--bullet:set("damage", bullet:get("damage") * 1.5)
					--bullet:set("damage_fake", bullet:get("damage_fake") * 1.8)
				end
				DOT.addToDamager(bullet, DOT_BEES, damage * player:get("damage") * 0.2, 10, "pyro_bees_x", true)
				bullet:getData().cancelRing = true
				bullet:getData().isBeeSkill = true
			end
			if i ~= 0 then
				bullet:set("climb", i * 8)
			end
		end
		if spr then
			local sprite = obj.EfSparks:create(player.x + (player.xscale * 13), player.y)
			sprite:getData()._afx = {player, player.xscale * 13, -1}
			sprite.xscale = player.xscale
			sprite.sprite = spr
		end
	end
end

SurvivorVariant.setSkill(Beekeeper, 4, function(player)
	SurvivorVariant.activityState(player, 4, player:getAnimation("shoot4"), 0.25, true, true)
end)
callback.register("onSkinSkill", function(player, skill, relevantFrame, variant)
	if variant == Beekeeper then
		local playerAc = player:getAccessor()
		if skill == 4 then
			if playerAc.invincible < 3 then
				playerAc.invincible = 3
			end
			if relevantFrame == 6 then
				sShoot4_1:play(0.9 + math.random() * 0.2)
			elseif relevantFrame == 7 and (not net.online or net.localPlayer == player) then
				misc.shakeScreen(2)
			elseif relevantFrame == 11 then
				for i = 0, playerAc.scepter do
					local bug = obj.BeekeeperBug:create(player.x + (5 + (i * 2)) * player.xscale, player.y - i * 4)
					bug:set("direction", player:getFacingDirection())
					bug.xscale = player.xscale
					bug:getData().parent = player
					bug:set("team", player:get("team"))
					bug:getData().offset = i
					obj.EfFlash:create(0,0):set("parent", bug.id):set("rate", 0.06)
				end
			end
		end
	end
end)
survivor:addCallback("useSkill", function(player, skill)
	if SurvivorVariant.getActive(player) == Beekeeper then
		local playerData = player:getData()
		local playerAc = player:getAccessor()
		
		if playerAc.activity == 0 then
			local cd = true
			
			if skill == 1 and playerAc.x_skill == 0 then
				if not player:survivorFireHeavenCracker(0.5) then
					shootPrimary(player, 105, 0.8, player:getAnimation("fire1"), nil, skill)
				end
				playerAc.z_skill = 1
			elseif skill == 2 then
				-- X skill (Supressive Fire)
				--if playerData.heat > 0 then
					shootPrimary(player, 40, 0.6, player:getAnimation("fire2"), nil, skill)
				--else
				--	cd = false
				--end
				playerAc.x_skill = 1
			end
			if cd then
				player:activateSkillCooldown(skill)
			end
		end
	end
end)
survivor:addCallback("step", function(player, skill, relevantFrame)
	if SurvivorVariant.getActive(player) == Beekeeper then
		local playerAc = player:getAccessor()
		local playerData = player:getData()
		--[[if syncControlRelease(player, "ability1") then
			sShoot1:stop()
		end
		if syncControlRelease(player, "ability2") then
			sShoot2:stop()
		end]]
		
		--[[if playerData.heat < playerData.maxHeat then
			playerData.heat = math.approach(playerData.heat, playerData.maxHeat, 0.015)
		end]]
		local usingSkill1 = playerAc.z_skill == 1 and playerAc.activity == 0 and not player:getData().noSkills and (not ar.Distortion.active or playerAc.artifact_lock_choice ~= 0)
		local usingSkill2 = (playerAc.artifact_lock_choice ~= 0) or playerAc.x_skill == 1 and playerAc.activity == 0 and not player:getData().noSkills and (not ar.Distortion.active or playerAc.artifact_lock_choice ~= 1)
		local skateboard = player:countItem(it.SwiftSkateboard)
		
		if usingSkill1 or usingSkill2 then
			if not playerData._scz2 then
				playerData._scz2 = player.xscale
				if player:countItem(it.SwiftSkateboard) == 0 then
					playerAc.pHmax = playerAc.pHmax - 0.3
					playerData._strafing = true
				else
					playerData._skateboardSpeed = playerAc.pHmax * math.min((0.7 * skateboard - 1) + 0.3, 3.8)
					playerAc.pHmax = playerAc.pHmax + playerData._skateboardSpeed
				end
				player:setAnimation("walk", player:getAnimation("walkShoot"))
				player:setAnimation("idle", player:getAnimation("shoot1"))
				player:setAnimation("jump", player:getAnimation("shoot1"))
			else
				player.xscale = playerData._scz2
			end
			if sShoot1:isPlaying() and usingSkill2 and playerData.lastBeeSkill == 1 then
				sShoot1:stop()
			end
			if sShoot2:isPlaying() and usingSkill1 and playerData.lastBeeSkill == 2 and not usingSkill2 then
				sShoot2:stop()
			end
			if not sShoot1:isPlaying() and usingSkill1 and not usingSkill2 then
				sShoot1:play(0.9 + math.random() * 0.2, 1)
			elseif not sShoot2:isPlaying() and usingSkill2 then
				sShoot2:play(0.9 + math.random() * 0.1, 0.8)
			end
			
			if playerAc.z_skill == 1 and playerAc.x_skill == 0 then
				playerData.heat = math.approach(playerData.heat, 0, 0.3 * playerAc.attack_speed)
				playerData.lastBeeSkill = 1
			else
				playerData.lastBeeSkill = 2
				--playerData.heat = math.approach(playerData.heat, playerData.maxHeat, 0.1)
			end
		else
			if playerData._scz2 then
				playerData._scz2 = nil
				if playerData._strafing then
					playerAc.pHmax = playerAc.pHmax + 0.3
					playerData._strafing = false
				else
					playerAc.pHmax = playerAc.pHmax - playerData._skateboardSpeed
				end
				
				if sShoot1:isPlaying() and playerData.lastBeeSkill == 1 then
					sShoot1:stop()
				end
				if sShoot2:isPlaying() and playerData.lastBeeSkill == 2 then
					sShoot2:stop()
				end
				player:setAnimation("walk", player:getAnimation("_walk"))
				player:setAnimation("idle", player:getAnimation("_idle"))
				player:setAnimation("jump", player:getAnimation("_jump"))
			end
			if playerData.lastBeeSkill then
				playerData.lastBeeSkill = nil
			end
		end
		
		
		for enemy, _ in pairs(playerData.beedEnemies) do
			if enemy:isValid() and DOT.checkActor(enemy, DOT_BEES) then
				local count = DOT.count(enemy, DOT_BEES)
				playerData.heat = math.approach(playerData.heat, playerData.maxHeat, 0.01 * count)
				if global.timer % math.ceil(math.max(70 / count, 23)) == 0 then
					local dis = distance(player.x, player.y, enemy.x, enemy.y)
					local amount = dis / 5
					for i = 1, amount do
						local ratio = (i * dis) / amount
						local xx, yy = pointInLine(player.x, player.y, enemy.x, enemy.y, ratio)
						par.VoidWind2:burst("above", xx, yy, 1, efColor)
					end
				end
			else
				playerData.beedEnemies[enemy] = nil
			end
		end
	end
end)

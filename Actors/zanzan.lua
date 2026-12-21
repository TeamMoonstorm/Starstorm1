local path = "Actors/Trader/"

local sprites = {
	idle = Sprite.load("TraderIdle2", path.."/Idle2", 1, 16, 30),
	death = Sprite.load("TraderDeath2", path.."/Death", 10, 24, 41),
	walk = Sprite.load("TraderWalk2", path.."/Walk2", 4, 15, 31),
	palette = Sprite.load("TraderPalette", path.."/Palette", 1, 0, 0),
}
local sShoot1 = Sound.load("TraderShoot1", path.."attack1")
local sShoot2 = Sound.load("TraderShoot2", path.."attack2")
local sDeath = Sound.load("TraderDeath", path.."death")
local sSpawn = Sound.load("TraderSpawn", path.."spawn")
local sTele= Sound.load("TraderTele", path.."tele")
local sHurt = Sound.load("TraderHurt", path.."hurt")

obj.TraderBoss = Object.base("BossClassic", "TraderBoss")
obj.TraderBoss.sprite = sprites.idle


local skillUseItems
callback.register("onLoad", function()
	skillUseItems = {
		{
			item = it.CaptainsBrooch,
			onUse = function(self)
				local p = obj.P:find(1)
				p:activateUseItem(true, it.CaptainsBrooch)
				p:activateUseItem(true, it.CaptainsBrooch)
				p:activateUseItem(true, it.CaptainsBrooch)
			end
		},
		{
			item = it.DisposableMissileLauncher,
			onUse = function(self)
				self:getData().missiles = 140
			end,
			onStep = function(self)
				if (self:getData().missiles or 0) > 0 then
					if self:getData().missiles % 10 == 0 then
						if self:get("team") == "player" then
							obj.EfMissile:create(self.x, self.y - 12):set("parent", self.id):set("damage", self:get("damage"))
						else
							obj.EfMissileEnemy:create(self.x, self.y - 12):set("parent", self.id):set("damage", self:get("damage"))
						end
					end
					self:getData().missiles = self:getData().missiles - 1
				end
			end,
		},
		{
			item = it.CloakingHeadband,
			onUse = function(self)
				self:getData().invisible = 360
				self.visible = false
				Sound.find("CloakingHeadband"):play()
			end,
			onStep = function(self)
				if (self:getData().invisible or 0) > 0 then
					if self:getData().invisible % 80 == 0 then
						local trail = obj.EfTrail:create(self.x, self.y)
						trail.blendColor = Color.AQUA
						trail.yscale = self.yscale
						trail.xscale = self.xscale
						trail.sprite = self.sprite
						trail.subimage = self.subimage
						trail:set("rate", 0.03)
					end
					self:getData().invisible = self:getData().invisible - 1
					if self:getData().invisible == 0 then
						self.visible = true
					end
				end
			end,
		},
		{
			item = it.ForeignFruit,
			onUse = function(self)
				local heal = self:get("maxhp") * 0.5
				self:set("hp", math.min(self:get("hp") + heal, self:get("maxhp")))
				if global.showDamage then
					misc.damage(heal, self.x, self.y - 10, false, Color.DAMAGE_HEAL)
				end
				local flash = obj.EfFlash:create(0,0):set("parent", self.id)
				flash.blendColor = Color.DAMAGE_HEAL
				sfx.JellyHit:play(0.6)
			end
		},
		{
			item = it.LostDoll,
			onUse = function(self)
				local ef = obj.EfSparks:create(self.x, self.y - 30)
				ef.sprite = spr.EfDoll
				ef.xscale = 1
				ef.yscale = 1
				local target = Object.findInstance(self:get("target"))
				if target and target:isValid() then
					if target:getObject() == obj.POI then target = Object.findInstance(target:get("parent")) end
					target:set("hp", target:get("hp") - target:get("maxhp") * 0.7)
					if global.showDamage then
						misc.damage(target:get("maxhp") * 0.7, target.x, target.y - 10, false, Color.DAMAGE_ENEMY)
					end
				end
				sfx.Doll:play()
				self:set("hp", math.max(self:get("hp") * 0.8, 1))
				if global.showDamage then
					misc.damage(self:get("hp") * 0.2, self.x, self.y - 10, false, Color.DAMAGE_ENEMY)
				end
				local flash = obj.EfFlash:create(0,0):set("parent", self.id)
				flash.blendColor = Color.DAMAGE_ENEMY
			end
		},
		{
			item = it.Prescriptions,
			onUse = function(self)
				self:getData().prescriptions = 60 * 7
				self:set("attack_speed", self:get("attack_speed") + 0.8)
				self:set("pHmax", self:get("pHmax") + 0.8)
			end,
			onStep = function(self)
				if (self:getData().prescriptions or 0) > 0 then
					self:getData().prescriptions = self:getData().prescriptions - 1
					if self:getData().prescriptions == 0 then
						self:set("attack_speed", self:get("attack_speed") - 0.8)
						self:set("pHmax", self:get("pHmax") - 0.8)
					end
				end
			end,
			onDraw = function(self)
				if (self:getData().prescriptions or 0) > 0 then
					graphics.drawImage{
						image = self.sprite,
						subimage = self.subimage,
						color = Color.YELLOW,
						xscale = self.xscale + math.random(-0.2, 0.2),
						yscale = self.yscale + math.random(-0.2, 0.2),
						x = self.x,
						y = self.y,
						alpha = math.random(0, 0.3)
					}
				end
			end
		},
		{
			item = it.ShieldGenerator,
			onUse = function(self)
				self:getData().shield = 60 * 6
				self:set("invincible", self:get("invincible") + 6000)
				sfx.BubbleShield:play()
			end,
			onStep = function(self)
				if (self:getData().shield or 0) > 0 then
					self:getData().shield = self:getData().shield - 1
					if self:getData().shield == 0 then
						self:set("invincible", 0)
					end
				end
			end,
			onDraw = function(self)
				if (self:getData().shield or 0) > 0 then
					graphics.drawImage{
						image = spr.EfBubbleShield,
						x = self.x,
						y = self.y - 10,
						alpha = math.random(0.4, 1),
					}
				end
			end,
		},
		{
			item = it.GlowingMeteorite,
			onUse = function(self)
				local p = obj.P:find(1)
				p:activateUseItem(true, it.GlowingMeteorite)
				p:activateUseItem(true, it.GlowingMeteorite)
			end
		},
		{
			item = it.GiganticAmethyst,
			onUse = function(self)
				self:setAlarm(2, 1)
				self:setAlarm(3, 1)
				self:setAlarm(4, 1)
				self:setAlarm(5, 120)
			end
		}
	}
end)

obj.TraderAttack1 = Object.new("TraderAttack1")
obj.TraderAttack1.depth = 0
obj.TraderAttack1:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	Sound.find("VoidShards"):play(0.9 + math.random() * 0.2, 0.5)
	selfData.jumps = 4
	selfData.timer = 90
	selfData.timerMax = 60
	selfData.damage = 12
	selfData.targetAngle = -30
	selfData.size = 6
	selfData.up = true
	selfData.jumpDistance = 140
	selfData.jumpAngle = 60
	selfData.visTimer = 0
end)
obj.TraderAttack1:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	if selfData.jumps > 0 then
		if selfData.timer > 0 then
			selfData.timer = selfData.timer - 1
		else
			selfData.timer = selfData.timerMax
			
			selfData.prevX = self.x
			selfData.prevY = self.y
			selfData.visTimer = 20
			
			local dir = math.rad(selfData.targetAngle)
			local newx = self.x + math.cos(dir) * selfData.jumpDistance
			local newy = self.y + math.sin(dir) * selfData.jumpDistance
			local bulletDir = posToAngle(self.x, self.y, newx, newy) --idk lol
			
			--for _, actor in ipairs(pobj.actors:findAllLine(self.x, self.y, newx, newy)) do
			if selfData.parent and selfData.parent:isValid() then
				selfData.parent:fireBullet(self.x, self.y, bulletDir, selfData.jumpDistance, selfData.damage, spr.Sparks3, DAMAGER_BULLET_PIERCE)
			end
			
			if onScreen(self) then
				Sound.find("VoidPortal"):play(2 + math.random() * 0.2, 0.1)
			end
			
			self.x = newx
			self.y = newy
	
			
			if selfData.up then
				selfData.up = false
				selfData.targetAngle = selfData.targetAngle + selfData.jumpAngle
			else
				selfData.up = true
				selfData.targetAngle = selfData.targetAngle - selfData.jumpAngle
			end
			if selfData.follow and selfData.target and selfData.target:isValid() then
				local dif = angleDif(selfData.targetAngle, posToAngle(self.x, selfData.target.y, selfData.target.x, self.y)) * -1
				selfData.targetAngle = selfData.targetAngle + math.clamp(dif, - selfData.follow, selfData.follow)
			end
			selfData.jumps = selfData.jumps - 1
		end
	end
	
	if selfData.visTimer > 0 then
		selfData.visTimer = selfData.visTimer - 1
	elseif selfData.jumps == 0 then
		self:destroy()
	end
end)
obj.TraderAttack1:addCallback("draw", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	graphics.alpha(1)
	graphics.color(col.voidPink)
	graphics.circle(self.x, self.y, 9 + math.random(-2, 2) * (selfData.timer / selfData.timerMax))
	
	if selfData.visTimer > 0 then
		graphics.alpha(selfData.visTimer / 20)
		graphics.line(selfData.prevX, selfData.prevY, self.x, self.y, math.min(selfData.visTimer * 0.5, 10))
	end
	
	graphics.alpha(((90 - selfData.timer) / selfData.timerMax) * 0.5)
	
	local dir = math.rad(selfData.targetAngle)
	local newx = self.x + math.cos(dir) * selfData.jumpDistance
	local newy = self.y + math.sin(dir) * selfData.jumpDistance
	graphics.line(self.x, self.y, newx, newy, 1)
	
	graphics.alpha(1)
	graphics.color(Color.WHITE)
	graphics.circle(self.x, self.y, 2 + math.random(-1, 2) * (selfData.timer / selfData.timerMax))
	
	if selfData.visTimer > 0 then
		graphics.alpha((selfData.visTimer - 10) / 10)
		graphics.line(selfData.prevX, selfData.prevY, self.x, self.y, math.min(selfData.visTimer * 0.1, 2))
	end
end)

obj.TraderAttack2 = Object.new("TraderAttack2")
obj.TraderAttack2.depth = 0
obj.TraderAttack2:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	selfData.angle = 90
end)
obj.TraderAttack2:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	selfData.angle = selfData.angle + 1
end)
obj.TraderAttack2:addCallback("draw", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	local dis = 100
	local angle = math.rad(selfData.angle)
	local tx = self.x + math.cos(angle) * dis
	local ty = self.y + math.sin(angle) * dis
	drawRodLightning(self.x, self.y, tx, ty, nil, 10, col.voidPink, 1)
	
end)

NPC.setSkill(obj.TraderBoss, 1, 1000, 60 * 9, sprites.shoot1, 0.12, function(actor)
	sfx.Pickup:play(1.2)
	actor:getData().useItemTimer = 120
	actor:getData().useItemIndex = (actor:getData().useItemIndex % #skillUseItems) + 1
	end, function(actor, relevantFrame)
		
end)

NPC.setSkill(obj.TraderBoss, 2, 500, 60 * 3, sprites.shoot1, 0.12, function(actor)
	sShoot1:play(0.9 + math.random() * 0.2)
	
	if actor.xscale > 0 then
		local attack1 = obj.TraderAttack1:create(actor.x, actor.y)
		attack1:getData().up = false
		attack1:getData().parent = actor
		attack1:getData().targetAngle = 30
		local attack2 = obj.TraderAttack1:create(actor.x, actor.y)
		attack2:getData().parent = actor
		attack2:getData().targetAngle = -30
		if actor:get("hp") < actor:get("maxhp") * 0.5 then
			attack2:getData().timerMax = 30
			attack2:getData().jumps = 8
			attack2:getData().timer = 70
			attack2:getData().targetAngle = -20
			attack2:getData().jumpAngle = 40
			attack2:getData().follow = 25
			attack2:getData().target = Object.findInstance(actor:get("target"))
			attack1:getData().timerMax = 30
			attack1:getData().jumps = 8
			attack1:getData().timer = 70
			attack1:getData().targetAngle = 20
			attack1:getData().jumpAngle =  40
			attack1:getData().follow = 25
			attack1:getData().target = Object.findInstance(actor:get("target"))
		end
	else
		local attack1 = obj.TraderAttack1:create(actor.x, actor.y)
		attack1:getData().up = true
		attack1:getData().parent = actor
		attack1:getData().targetAngle = 180 - 30
		local attack2 = obj.TraderAttack1:create(actor.x, actor.y)
		attack2:getData().up = false
		attack2:getData().parent = actor
		attack2:getData().targetAngle = 180 + 30
		if actor:get("hp") < actor:get("maxhp") * 0.5 then
			attack2:getData().timerMax = 30
			attack2:getData().jumps = 8
			attack2:getData().timer = 70
			attack2:getData().targetAngle = 180 + 20
			attack2:getData().jumpAngle =  40
			attack2:getData().follow = 25
			attack2:getData().target = Object.findInstance(actor:get("target"))
			attack1:getData().timerMax = 30
			attack1:getData().jumps = 8
			attack1:getData().timer = 70
			attack1:getData().targetAngle = 180 - 20
			attack1:getData().jumpAngle =  40
			attack1:getData().follow = 25
			attack1:getData().target = Object.findInstance(actor:get("target"))
		end
	end
	end, function(actor, relevantFrame)
		
end)

NPC.setSkill(obj.TraderBoss, 3, 100, 60 * 4, sprites.shoot1, 0.12, function(actor)
	Sound.find("VoidGateActive"):play(2.4 + math.random() * 0.2)
	--local attack = obj.TraderAttack2:create(actor.x, actor.y)
	local count = 5
	if actor:get("hp") < actor:get("maxhp") * 0.5 then count = 9 end
	for i = -count, count do
		local attack = obj.BossSkill2old:create(actor.x + i * 10, actor.y - 16)
		local crit = 0
		if math.chance(actor:get("critical_chance")) then crit = 1 end
		attack:set("team", actor:get("team"))
		attack:set("critical", crit)
		attack:setAlarm(0, math.random(30, 90))
		if crit == 1 then
			attack:set("damage", actor:get("damage") * 6)
		else
			attack:set("damage", actor:get("damage") * 3)
		end
	end
	end, function(actor, relevantFrame)
		
end)

local onHitCall = function(damager, hit)
	if hit and hit:getObject() == obj.P then
		local parent = damager:getParent()
		if parent and parent:isValid() and parent:getObject() == obj.TraderBoss then
			if not net.online or net.localPlayer == hit then
				local goldTaken = math.ceil(misc.getGold() * 0.1)
				misc.setGold(misc.getGold() - goldTaken)
				--if goldTaken > 1000 then
					local count = math.ceil(math.log10(goldTaken / 10)) 
					for i = 1, count do
						local gold = obj.EfGold:create(hit.x, hit.y - 8)
						
						if goldTaken > 100000 then
							gold.sprite = spr.EfGold7
						elseif goldTaken > 10000 then
							gold.sprite = spr.EfGold6
						elseif goldTaken > 1000 then
							gold.sprite = spr.EfGold5
						elseif goldTaken > 100 then
							gold.sprite = spr.EfGold3
						else
							gold.sprite = spr.EfGold1
						end
						gold:set("target", parent.id)
						gold:set("value", math.ceil(goldTaken / count))
						gold.mask = spr.Nothing
						gold:set("speed", math.random(1,3))
						gold:set("direction", math.random(180))
						sfx.Coin:play(0.8 + math.random() * 0.4)
					end
				--end
			end
		end
	end
end

obj.TraderBoss:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = Sprite.find("TraderMask")
	obj.EfFlash:create(0,0):set("parent", self.id):set("rate", 0.05)
	
	tcallback.register("onHit", onHitCall)
	
	selfAc.persistent = 1
	sSpawn:play(1,1.2)
	self:getData().useItemIndex = 0
	self:getData().useItemTimer = 0
	selfAc.name = "Zanzan the Faded"
	selfAc.name2 = "Betrayed.."
	selfAc.damage = 100 * Difficulty.getScaling("damage")
	selfAc.maxhp = 1200 * Difficulty.getScaling("hp") * math.max((Difficulty.getScaling("hp") * 0.5), 1)
	selfAc.armor = 200
	selfAc.hp = selfAc.maxhp
	selfAc.pHmax = 0.6
	selfAc.knockback_cap = selfAc.maxhp
	selfAc.exp_worth = 50 * Difficulty.getScaling()
	selfAc.point_value = 0
	selfAc.sprite_jump = sprites.idle.id
	selfAc.can_drop = 1
	selfAc.can_jump = 1
	selfAc.sound_hit = sHurt.id
	selfAc.sound_death = sDeath.id
	self:setAnimations(sprites)
	self:getData().knockbackImmune = true
	selfAc.stun_immune = 1
	
	self:getData().teleport = 300
	
	local b = obj.bkgVoid2:create(self.x, self.y)
	b:getData().parent = self
	b:getData().color1 = col.voidPink
	b:getData().size = 200
	b:getData().size2 = 200
	b:getData().speed = 100
	
	self:getData().openChest = 240
	self:getData().getDrone = 180
	
	self:getData().openChestMax = 900
	self:getData().getDroneMax = 720
	
	self:getData().openChestActivate = 720
	self:getData().getDroneActivate = 540
	
	NPCItems.giveItem(self, it.ShatteringJustice, 1)
	NPCItems.giveItem(self, it.ToughTimes, 1)
	NPCItems.giveItem(self, it.Vaccine, 1)
	NPCItems.giveItem(self, it.Crowbar, 1)
	NPCItems.giveItem(self, it.Malice, 1)
	NPCItems.giveItem(self, it.HermitsScarf, 1)
	NPCItems.giveItem(self, it.PrisonShackles, 1)
	runData.corruptedTrader = true
end)

local droneSpawnFunc = setFunc(function(drone, parent)
	drone:set("master", parent.id)
	drone:set("team", parent:get("team"))
	drone:set("target", parent:get("target"))
	drone:set("sync", 0)
end)

obj.TraderBoss:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local object = self:getObject()
	local selfData = self:getData()
	
	local activity = selfAc.activity
	
	if not misc.getIngame() then self:delete() return end
	
	if global.timer % 300 == 0 and selfAc.team == "enemy" then
		local t = obj.POI:findNearest(self.x, self.y)
		if t and t:isValid() then
			selfAc.target = t.id
			local tp = Object.findInstance(t:get("parent") or -4)
			if tp and tp:isValid() then
				tp:set("last_hit", obj.TraderBoss.sprite.id)
				tp:set("last_hit_name", "Zanzan")
			end
		end
	end
	
	if self.sprite.id == selfAc.sprite_death then
		self.subimage = 1
	end
	
	if not selfData.set then
		misc.hud:set("boss_hp_color", col.voidPink.gml)
		selfData.set = true
	end
	
	if self.visible then
		par.Relic:burst("below", self.x + math.random(-5, 5), self.y + self.mask.height - self.mask.yorigin, 1)
		if math.chance(50) then
			par.MagicLines:burst("above", self.x + math.random(-8, 8), self.y + math.random(-18, 0), 1, Color.BLACK)
		end
	end
	
	if selfAc.hp < selfAc.maxhp * 0.5 then
		selfData.openChestMax = 360
		selfData.getDroneMax = 420
		
		selfData.openChestActivate = 240
		selfData.getDroneActivate = 280
	else
		selfData.openChestMax = 900
		selfData.getDroneMax = 720
		
		selfData.openChestActivate = 720
		selfData.getDroneActivate = 540
	end
	
	local targetInstance = Object.findInstance(selfAc.target)
	local targetValid
	if targetInstance and targetInstance:isValid() then
		targetValid = targetInstance
	end
	for i, drone in ipairs(pobj.drones:findMatching("master", self.id)) do
		drone.visible = self.visible
		if global.timer % 120 == 0 then
			drone:set("target", selfAc.target)
			drone.depth = self.depth - 1
			--if not drone:getData().defaultxx then drone:getData().defaultxx = drone:get("xx") end
			--drone:set("xx", drone:getData().defaultxx + (4 + 2 * i) * math.sign(self.x - targetInstance.x))
		elseif drone:get("target") == self.id then
			drone:set("target", -4)
		end
	end
	for i, gold in ipairs(obj.EfGold:findMatching("target", self.id)) do
		if distance(gold.x, gold.y, self.x, self.y) < 10 then
			local flash = obj.EfFlash:create(0,0):set("parent", self.id)
			flash.blendColor = Color.DAMAGE_HEAL
			local heal = gold:get("value")
			selfAc.hp = selfAc.hp + heal
			if global.showDamage then
				misc.damage(heal, self.x, self.y - 20, false, Color.DAMAGE_HEAL)
			end
			gold:destroy()
		end
	end
	
	
	if selfData.openChest > 0 then
		selfData.openChest = selfData.openChest - 1
		if selfData.openChest == selfData.openChestActivate then
			if selfData.chosenChest and selfData.chosenChest:isValid() then
				selfData.chosenChest:set("active", 1)
				local c = obj.EfCircle:create(selfData.chosenChest.x,selfData.chosenChest.y - 4)
				c:set("radius", 10)
				c.blendColor = col.voidPink
			end
		end
	else
		local chest = nearestMatchingOp(self, pobj.chests, "active", "==", 0)
		if chest and chest:isValid() then
			selfData.openChest = selfData.openChestMax
			selfData.chosenChest = chest
			Sound.find("VoidChestActivate"):play(0.8 + math.random() * 0.4)
		end
	end
	
	if selfData.getDrone > 0 then
		selfData.getDrone = selfData.getDrone - 1
		if selfData.getDrone == selfData.getDroneActivate then
			if selfData.chosenDrone and selfData.chosenDrone:isValid() then
				local droneObj = Object.fromID(selfData.chosenDrone:get("child"))
				if droneObj ~= obj.Drone3Item then
					createSynced(droneObj, selfData.chosenDrone.x, selfData.chosenDrone.y, droneSpawnFunc, self)
				end
				local c = obj.EfCircle:create(selfData.chosenDrone.x, selfData.chosenDrone.y - 4)
				c:set("radius", 10)
				c.blendColor = col.voidPink
				selfData.chosenDrone:destroy()
			end
		end
	else
		local drone = pobj.droneItems:findNearest(self.x, self.y)--nearestMatchingOp(self, pobj.droneItems, "active", "==", 0)
		if drone and drone:isValid() then
			selfData.getDrone = selfData.getDroneMax
			selfData.chosenDrone = drone
			Sound.find("VoidChestActivate"):play(0.8 + math.random() * 0.4)
		end
	end
	
	local nearestEnemy = nearestMatchingOp(self, pobj.actors, "team", "~=", selfAc.team)
	if nearestEnemy then
		if selfData.teleport == 0 then
			if nearestEnemy.y > self.y + 50 or nearestEnemy.y < self.y - 50 or distance(self.x, self.y, nearestEnemy.x, nearestEnemy.y) > 300 then
				if self.visible then
					obj.EfFlash:create(0,0):set("parent", self.id)
				end
				self.x = nearestEnemy.x
				self.y = nearestEnemy.y - 10
				sTele:play(0.8 + math.random() * 0.4)
				selfData.teleport = 180
			end
		else
			selfData.teleport = selfData.teleport - 1
		end
	end
	
	for _, itemInstance in ipairs(pobj.items:findAll()) do
		if itemInstance:get("is_use") == 0 then
			if itemInstance:getData().traderSteal then
				if distance(itemInstance.x, itemInstance.y, self.x, self.y) < 12 then
					if itemInstance:get("owner") <= 0 and itemInstance:get("is_use") == 0 then
						itemInstance:set("used", 1)
						itemInstance:set("owner", self.id)
						itemInstance:set("sound_played", 1)
						itemInstance.x = self.x
						local item = Item.fromObject(itemInstance:getObject())
						NPCItems.giveItem(self, item, 1)
						sfx.Pickup:play()
					end
				end
				if itemInstance:getData().traderSteal == 1 then
					if itemInstance:getData().traderStealTimer == 0 then
						itemInstance:getData().traderSteal = 2
						itemInstance.mask = spr.Nothing
					end
					itemInstance:getData().traderStealTimer = (itemInstance:getData().traderStealTimer or 60) - 1
					itemInstance.y = itemInstance.y - 2.3 * (itemInstance:getData().traderStealTimer / 60)
				else
					if itemInstance:get("used") ~= 1 and global.timer % 30 == 0 then
						local t = obj.EfTrail:create(itemInstance.x, itemInstance.y)
						t.sprite = itemInstance.sprite
						t.subimage = itemInstance.subimage
					end
					itemInstance.x = math.approach(itemInstance.x, self.x, (self.x - itemInstance.x) * 0.1)
					itemInstance.y = math.approach(itemInstance.y, self.y, (self.y - itemInstance.y) * 0.1)
				end
			else
				itemInstance:getData().traderSteal = 1
				itemInstance:set("pGravity", 0)
			end
		end
	end
	
	local useItemData = skillUseItems[self:getData().useItemIndex]
	
	if self:getData().useItemTimer > 0 then
		self:getData().useItemTimer = self:getData().useItemTimer - 1
		if self:getData().useItemTimer == 0 and useItemData.onUse then
			useItemData.onUse(self)
		end--if useItemData and useItemData.onStep then
	end
		for _, data in ipairs(skillUseItems) do 
			if data.onStep then
				data.onStep(self)
			end
		end
	
	otherNpcItems(self)
	
	if misc.getTimeStop() == 0 then
		if activity == 0 then
			for k, v in pairs(NPC.skills[object]) do
				if self:get(v.key.."_skill") > 0 and self:getAlarm(k + 1) == -1 then
					selfData.attackFrameLast = 0
					self:set(v.key.."_skill", 0)
					if v.start then
						v.start(self)
					end
					selfAc.activity = k
					self.subimage = 1
					if v.cooldown then
						self:setAlarm(k + 1, v.cooldown * (1 - self:get("cdr")))
					end
				else
					self:set(v.key.."_skill", 0)
				end
			end
		else
			local skill = NPC.skills[object][activity]
			if skill then
				local relevantFrame = 0
				local newFrame = math.floor(self.subimage)
				if newFrame > selfData.attackFrameLast then
					relevantFrame = newFrame
					selfData.attackFrameLast = newFrame
				end
				if selfAc.free == 0 then
					selfAc.pHspeed = 0
				end
				if skill.update then
					skill.update(self, relevantFrame)
				end
				self.spriteSpeed = skill.speed * selfAc.attack_speed
				selfAc.activity_type = 1
				if skill.sprite then
					self.sprite = skill.sprite
				else
					selfAc.activity = 0
					selfAc.activity_type = 0
					selfAc.state = "chase"
				end
				if newFrame == self.sprite.frames then
					selfAc.activity = 0
					selfAc.activity_type = 0
					selfAc.state = "chase"
				end
			end
		end
	else
		self.spriteSpeed = 0
	end
end)

obj.TraderBoss:addCallback("draw", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	local useItemData = skillUseItems[selfData.useItemIndex]
	
	if selfData.useItemTimer > 0 then
		
		graphics.drawImage{
			image = useItemData.item.sprite,
			subimage = 2,
			x = self.x,
			y = self.y - 50,
			alpha = selfData.useItemTimer * 0.1
		}
	elseif useItemData and useItemData.onDraw then
		useItemData.onDraw(self)
	end
	
	if selfData.openChest > selfData.openChestActivate then
		if selfData.chosenChest and selfData.chosenChest:isValid() then
			local maxP = selfData.openChestMax - selfData.openChestActivate
			local power = (selfData.openChest - selfData.openChestActivate) / maxP
			drawRodLightning(self.x + 4 * self.xscale * -1, self.y - 8, selfData.chosenChest.x, selfData.chosenChest.y - 4, nil, 6 * power, col.voidPink, power + 0.3)
		end
	end
	if selfData.getDrone > selfData.getDroneActivate then
		if selfData.chosenDrone and selfData.chosenDrone:isValid() then
			local maxP = selfData.getDroneMax - selfData.getDroneActivate
			local power = (selfData.getDrone - selfData.getDroneActivate) / maxP
			drawRodLightning(self.x + 4 * self.xscale * -1, self.y - 8, selfData.chosenDrone.x, selfData.chosenDrone.y - 4, nil, 6 * power, col.voidPink, power + 0.3)
		end
	end
end)

obj.TraderBoss:addCallback("destroy", function(self)
	if net.host then
		for i = -2, 2 do
			it.VoidShard:create(self.x + i * 28, self.y - 10)
		end
	end
	tcallback.unregister("onHit", onHitCall)
	if Stage.getCurrentStage() == stg.Void4 then
		Sound.setMusic(Sound.find("VoidNoMusic"))
	end
	local bkg = obj.bkgVoid2:find(1)
	if bkg then bkg:destroy() end
end)

callback.register("onItemRoll", function(pool, item)
	if obj.TraderBoss:find(1) and pool ~= itp.npc then
		return itp.npc:roll()
	end
end)

NPC.registerBossDrops(obj.TraderBoss, 100)
NPC.addBossItem(obj.TraderBoss, it.VoidShard)



local sMusic = Sound.load("betrayal", "Misc/Music/unused")
local traderBossFunc = setFunc(function(spawn)
	spawn:setAlarm(0, 120)
	spawn:setAlarm(1, 120)
	spawn:setAlarm(2, 120)
	spawn:setAlarm(3, 120)
	spawn:setAlarm(4, 120)
	spawn:setAlarm(5, 120)
	obj.WhiteFlash:create(0, 0)
	misc.shakeScreen(100)
	Sound.setMusic(sMusic)
end)

obj.TraderBossIntro = Object.new("TraderBossIntro")
obj.TraderBossIntro.sprite = Sprite.load("TraderBossIntro1", path.."/IdleTransform", 1, 19, 30)
local sprTransform = Sprite.load("TraderBossIntro2", path.."/Transform", 20, 19, 30)
obj.TraderBossIntro:addCallback("create", function(self)
	local selfData = self:getData()
	
	self.spriteSpeed = 0
	selfData.active = false
end)
obj.TraderBossIntro:addCallback("step", function(self)
	local selfData = self:getData()
	
	local r = 100
	if selfData.active then 
		if self.subimage >= self.sprite.frames - 1 then
			createSynced(obj.TraderBoss, self.x, self.y, traderBossFunc)
			self:destroy()
		end
	elseif obj.P:findEllipse(self.x - r, self.y - r, self.x + r, self.y + r) then
		selfData.active = true
		self.sprite = sprTransform
		self.spriteSpeed = 0.2
	end
end)
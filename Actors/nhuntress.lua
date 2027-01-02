local path = "Survivors/Huntress/Skins/Nemesis/"

local sprIdle = Sprite.load("NemesisHuntressIdle", path.."Idle", 1, 7, 5)
local sprIdleHalf = Sprite.load("NemesisHuntressIdleHalf", path.."IdleHalf", 1, 4, 5)
local sprJump = Sprite.load("NemesisHuntressJump", path.."Jump", 1, 7, 6)
local sprJumpHalf = Sprite.load("NemesisHuntressJumpHalf", path.."JumpHalf", 1, 3, 5)
local sprWalk = Sprite.load("NemesisHuntressWalk", path.."Walk", 8, 5, 5)
local sprWalkHalf = Sprite.load("NemesisHuntressWalkHalf", path.."WalkHalf", 8, 5, 5)
local sprClimb = Sprite.load("NemesisHuntressClimb", path.."Climb", 2, 3, 6)
local sprShoot1 = Sprite.load("NemesisHuntressShoot1e", path.."Shoot1", 9, 7, 7)
local sprShoot2 = Sprite.load("NemesisHuntressShoot2e", path.."Shoot2", 9, 11, 7)
local sprShoot3 = Sprite.load("NemesisHuntressShoot3e", path.."IdleTopHalf", 1, 3, 7)
local sprShoot4 = Sprite.load("NemesisHuntressShoot4e", path.."Shoot4", 10, 15, 12)
local sprShoot5 = Sprite.load("NemesisHuntressShoot5", path.."Shoot5", 10, 15, 12)
local sprDeath = Sprite.load("NemesisHuntressDeath", path.."Death", 10, 14, 3)

local sprCape = Sprite.load("NemesisHuntressCape", path.."Cape", 4, 7, 5)
--local sprPortrait = Sprite.load("NemesisHuntressPortrait", path.."Portrait", 1, 119, 119)
--local sShoot1 = Sound.load("NemesisHuntressSlash", path.."Shoot1")

obj.NemesisHuntress = Object.base("BossClassic", "NemesisHuntress")
obj.NemesisHuntress.sprite = sprIdle

local objNHuntressHatchet = Object.new("NHuntressHatchet")

objNHuntressHatchet.sprite = Sprite.load("NemesisHuntressHatchet", path.."Hatchet", 1, 7, 12)
objNHuntressHatchet.depth = 0.1

objNHuntressHatchet:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self:getData().life = 200
	self.spriteSpeed = 0.25
	self:getData().hitEnemies = {}
	selfAc.speed = 4
end)
objNHuntressHatchet:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local enemy
	
	local parent = self:getData().parent
	
	if parent and parent:isValid() and parent:get("team") ~= "enemy" then
		enemy = nearestMatchingOp(self, pobj.actors, "team", "~=", parent:get("team"))
	else
		enemy = obj.P:findNearest(self.x, self.y)
	end
	
	if not self:getData().dir then
		self:getData().dir = true
		
		if enemy and enemy:isValid() then
			local yy = enemy.y
			if enemy:isClassic() then
				yy = enemy.y - enemy.sprite.yorigin + enemy.sprite.height - 6
			end
			selfAc.direction = posToAngle(self.x, self.y, enemy.x, yy)
		end
	end
	
	if enemy and parent and parent:isValid() then
		if self:collidesWith(enemy, self.x, self.y) and enemy:get("team") ~= parent:get("team") and not contains(self:getData().hitEnemies, enemy.id) and not isaDrone(enemy) then
			if global.quality > 1 then
				par.Spark:burst("middle", self.x, self.y, 2)
			end
			sfx.Reflect:play(0.6 + math.random() * 0.2)
			table.insert(self:getData().hitEnemies, enemy.id)
			for i = 0, parent:get("sp") do
				local size = 15
				damage = parent:fireExplosion(self.x, self.y, size / 19, size / 4, 6, nil, spr.Sparks2)
				misc.shakeScreen(3)
				if i ~= 0 then
					damage:set("climb", i * 8)
				end
			end
		end
	end
	
	if self:getData().invertSpin then
		self.angle = self.angle + 10
	else
		self.angle = self.angle - 10
	end
	
	if global.quality > 1 and global.timer % 2 == 0 then
		local t = obj.EfTrail:create(self.x, self.y)
		t.sprite = self.sprite
		t.angle = self.angle
	end
	
	if self:getData().life == 0 or self:getData().hitEnemies and #self:getData().hitEnemies >= 6 then
		if global.quality > 1 then
			par.Spark:burst("middle", self.x, self.y, 4)
		end
		self:destroy()
	else
		self:getData().life = self:getData().life - 1
	end
end)
local objNHuntressArrow = Object.new("NHuntressArrow")
objNHuntressArrow.sprite = spr.HuntressBolt1
objNHuntressArrow:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self:getData().life = 120
	self.spriteSpeed = 0.25
	selfAc.speed = 7
	self:getData().doTrail = false
	self:getData().climb = 0
end)
objNHuntressArrow:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local enemy = pobj.actors:findNearest(self.x, self.y)
	
	local parent = self:getData().parent
	
	if enemy and enemy:isValid() and parent and parent:isValid() then
		if self:collidesWith(enemy, self.x, self.y) and enemy:get("team") ~= parent:get("team") then
			self:getData().life = 0
			--for i = 0, parent:get("sp") do
				damage = parent:fireExplosion(enemy.x, enemy.y, 5 / 19, 5 / 4, 1.4, nil, spr.Sparks2)
				damage:set("climb", self:getData().climb * 9)
				--if i ~= 0 then
				--	damage:set("climb", damage:get("climb") + i * 8)
				--end
			--end
		end
	end
	
	self.angle = selfAc.direction
	
	if self:getData().doTrail then
		if global.timer % 2 == 0 then
			local t = obj.EfTrail:create(self.x, self.y)
			t.sprite = self.sprite
			t.angle = self.angle
		end
	end
	
	if self:getData().targetAngle then
		self:set("direction", self:get("direction") + (angleDif(self:get("direction"), self:getData().targetAngle) * -0.0235))
	end
	
	if self:getData().life == 0 or self:collidesMap(self.x, self.y) then
		self:destroy()
	else
		self:getData().life = self:getData().life - 1
	end
end)

local objNHuntressGrenade = Object.new("NHuntressGrenade")
objNHuntressGrenade.sprite = obj.HuntressGrenade.sprite
objNHuntressGrenade:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	selfData.life = 120--math.random(4, 20)
	self.spriteSpeed = 0.3
	selfAc.gravity = 0.15
	self.subimage = math.random(1, 8)
	self.angle = math.random(360)
	selfAc.direction = 45 + math.random(90)
	selfAc.speed = math.random(1, 3)
	selfData.climb = 0
end)
objNHuntressGrenade:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local enemy = pobj.actors:findNearest(self.x, self.y)
	
	local parent = self:getData().parent
	
	if enemy and enemy:isValid() and parent and parent:isValid() then
		if self:collidesWith(enemy, self.x, self.y) and enemy:get("team") ~= parent:get("team") then
			self:getData().life = 0
		end
	end
	
	self.angle = self.angle + 3
	
	if self:getData().life == 0 or self:collidesMap(self.x, self.y) then
		self:destroy()
	else
		self:getData().life = self:getData().life - 1
	end
end)
objNHuntressGrenade:addCallback("destroy", function(self)
	local parent = self:getData().parent
	
	if parent and parent:isValid() then
		damage = parent:fireExplosion(self.x, self.y, 10 / 19, 10 / 4, 0.8, spr.HuntressMine1Explosion, spr.Sparks2)
		damage:set("climb", self:getData().climb * 9)
	end
	sfx.ExplosiveShot:play(1.3 + math.random() * 0.15)
end)

local objNHuntressBolt2 = Object.new("NHuntressBolt2")
objNHuntressBolt2.sprite = spr.HuntressBolt2
objNHuntressBolt2:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	selfData.life = 120
	self.spriteSpeed = 0.3
	selfAc.speed = 10
	selfData.climb = 0
end)
objNHuntressBolt2:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local enemy = pobj.actors:findNearest(self.x, self.y)
	local parent = self:getData().parent
	
	if enemy and enemy:isValid() and parent and parent:isValid() then
		if self:collidesWith(enemy, self.x, self.y) and enemy:get("team") ~= parent:get("team") then
			self:getData().life = 0
		end
	end
	
	self.angle = selfAc.direction
	
	if self:getData().life == 0 or self:collidesMap(self.x, self.y) then
		self:destroy()
	else
		self:getData().life = self:getData().life - 1
	end
end)
objNHuntressBolt2:addCallback("destroy", function(self)
	local parent = self:getData().parent
	
	if parent and parent:isValid() then
		damage = parent:fireExplosion(self.x, self.y, 30 / 19, 20 / 4, 3, spr.HuntressBolt2Explosion, spr.Sparks2)
		damage:set("climb", self:getData().climb * 9)
		for i = 1, 6 do
			local o = objNHuntressGrenade:create(self.x, self.y)
			o:getData().parent = parent
		end
	end
end)

NPC.setSkill(obj.NemesisHuntress, 1, 500, 40, sprShoot1, 0.2, nil, function(actor, relevantFrame)
	if relevantFrame == 5 then
		sfx.HuntressShoot1:play(0.9 + math.random() * 0.2)
		local b = objNHuntressArrow:create(actor.x + 5 * actor.xscale, actor.y)
		b:getData().parent = actor
		b:set("speed", b:get("speed") + 1)
		b:set("direction", actor:getFacingDirection())
		b:getData().doTrail = true
		for i = -1, 1 do
			if i ~= 0 then
				local bullet = objNHuntressArrow:create(b.x, b.y + i * 2)
				bullet:getData().parent = actor
				bullet:set("direction", b:get("direction") + 3 * i * (b.xscale * -1))
				bullet:getData().skin_checked = true
				bullet:getData().targetAngle = b:get("direction") + 3 * i * b.xscale
				bullet:getData().doTrail = true
			end
		end
	end
end)

NPC.setSkill(obj.NemesisHuntress, 2, 600, 60 * 5, sprShoot2, 0.25, nil, function(actor, relevantFrame)
	if relevantFrame == 6 then
		local bullet = objNHuntressHatchet:create(actor.x, actor.y)
		bullet:getData().parent = actor
		bullet:set("speed", 2.5)
		bullet:set("direction", actor:getFacingDirection())
		sfx.HuntressShoot1:play(0.8 + math.random() * 0.2)
	end
end)

NPC.setSkill(obj.NemesisHuntress, 3, 1000, 60 * 5, sprShoot3, 0.25, function(actor, relevantFrame)
	obj.EfSparks:create(actor.x, actor.y).sprite = spr.Huntress1Shoot3
	local i = 0
	while not actor:collidesMap(actor.x + i * actor.xscale, actor.y) and i < 30 do
		i = i + 1
	end
	actor.x = actor.x + i * actor.xscale
	actor:set("ghost_x", actor.x)
	obj.EfSparks:create(actor.x, actor.y).sprite = spr.Huntress1Shoot3
	sfx.HuntressShoot3:play(0.9 + math.random() * 0.2)
end)

NPC.setSkill(obj.NemesisHuntress, 4, 400, 60 * 6, sprShoot4, 0.3, nil, function(actor, relevantFrame)
	if relevantFrame == 6 then
		sfx.HuntressShoot1:play(0.7 + math.random() * 0.2)
		local b = objNHuntressBolt2:create(actor.x + 5 * actor.xscale, actor.y)
		b:getData().parent = actor
		b:set("direction", actor:getFacingDirection())
	end
end)

local preStepCall = function()
	for _, self in ipairs( obj.NemesisHuntress:findAll()) do
		if self:getData().jump and self:get("can_jump") == 1 then
			self:set("moveUp", 1)
			self:getData().jump = nil
		end
	end
end

local onDrawCall = function()
	graphics.bindDepth(-8, function()
		for _, self in ipairs(obj.NemesisHuntress:findAll()) do
			if self:getData().drawLegs then
				graphics.drawImage{
					image = self:getData().legSprite,
					x = math.round(self.x),
    					y = math.round(self.y),
    					xscale = self:getData().legDirection,
    					subimage = self:getData().legSubimage
				}
			end
		end
	end)
end

obj.NemesisHuntress:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = spr.PMask
	selfAc.name = "Nemesis Huntress"
	selfAc.name2 = "Cunning Stalker"
	selfAc.hp_regen = 0.01 * Difficulty.getScaling("hp")
	selfAc.damage = 14 * Difficulty.getScaling("damage")
	selfAc.maxhp = 1000 * getVestigeScaling("hp")
	selfAc.armor = 0
	selfAc.hp = selfAc.maxhp
	selfAc.pHmax = 1.25
	selfAc.attack_speed = 0.6
	selfAc.knockback_cap = selfAc.maxhp
	selfAc.exp_worth = 52 * Difficulty.getScaling()
	selfAc.can_drop = 1
	selfAc.can_jump = 1
	selfAc.ropeUp = 0
	selfAc.ropeDown = 0
	selfAc.pGravity1 = 0.26
	selfAc.pGravity2 = 0.22
	--selfAc.sound_hit = sHit.id
	--selfAc.sound_death = sDeath.id
	--selfAc.sprite_palette = sprPalette.id
	selfAc.sprite_idle = sprIdle.id
	selfAc.sprite_walk = sprWalk.id
	selfAc.sprite_jump = sprJump.id
	selfAc.sprite_death = sprDeath.id
	local outline = obj.EfOutline:create(0, 0)
	outline:set("rate", 0)
	outline:set("parent", self.id)
	outline.blendColor = Color.RED
	outline.alpha = 0.1
	outline.depth = self.depth + 1
	self:getData().isNemesis = "Huntress"
	self:getData().noFallDeath = true
	
	tcallback.register("preStep", preStepCall)
	tcallback.register("onDraw", onDrawCall)
end)

obj.NemesisHuntress:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local object = self:getObject()
	local selfData = self:getData()
	
	selfAc.disable_ai = 0
	
	if selfData.timer then
		if selfData.timer < 60 then
			selfData.timer = selfData.timer + 1
			if selfData.timer == 60 then
				if selfAc.team == "enemy" then
					if net.host then
						local items = {}
						for i = 1, getVestigeScaling("items") do
							local item = itp.nemesis:roll()
							items[item] = (items[item] or 0) + 1
							NPCItems.giveItem(self, item, 1)
						end
						--copyParentVariables(self, nil, items)		
						for item, amount in pairs(items) do
							syncNpcItem:sendAsHost(net.ALL, nil, self:getNetIdentity(), item, amount)
						end
					end
				end
			end
		end
	elseif not selfData.noItems then
		selfData.timer = 0
	end
	
	local activity = selfAc.activity
	
	if obj.POI:findRectangle(self.x - 40, self.y - 300, self.x + 40, self.y + 30) then
		selfAc.moveRight = 0
		selfAc.moveLeft = 0
	end
	
	self.spriteSpeed = 0.25 * selfAc.pHmax
	
	if selfAc.activity ~= 30 then
		local n = 0
		while self:collidesMap(self.x, self.y) and n < 100 do
			if not self:collidesMap(self.x + 4, self.y) then
				self.x = self.x + 4
			elseif not self:collidesMap(self.x - 4, self.y) then
				self.x = self.x - 4
			elseif not self:collidesMap(self.x, self.y + 6) then
				self.y = self.y + 6
			else
				self.y = self.y - 1
			end
			n = n + 1
		end
	end
	
	if global.timer % 300 == 0 then
		local target = nearestMatchingOp(self, pobj.actors, "team", "~=", self:get("team"))
		if target then target = target.id end
		selfAc.target = target or -5
	end
	
	if selfAc.target then
		local target = Object.findInstance(selfAc.target)
		
		--local nearRope = obj.Rope:findRectangle(self.x - 150, self.y - 20, self.x + 150, self.y + 20) 
		
		if target and target:isValid() and misc.getTimeStop() == 0 then
			local nearestRope --obj.Rope:findNearest(target.x, target.y)
			local touching = obj.Rope:findPoint(self.x, self.y)
			if touching ~= selfData.lastRope then nearestRope = touching end
			
			if not nearestRope then
				local targetAdd = 400
				local selfAdd = -500
				if target.x < self.x then
					targetAdd = -400
					selfAdd = 500
				end
				
				for _, object in ipairs(obj.Rope:findAllRectangle(self.x + selfAdd, self.y - 10, target.x + targetAdd, target.y - 20) ) do
					local nearestRopeY = math.clamp(self.y, object.y, object.y + 16 * object.yscale)
					if object.y + 16 * object.yscale > self.y - 4 * 16 and (target.y < self.y or nearestRopeY >= self.y) and object.y < self.y + 5 * 16 then
						if selfData.lastRope ~= object then
							if nearestRope then
								local dis = distance(object.x, nearestRopeY, self.x, self.y)
								if dis < nearestRope.dis then
									nearestRope = {obj = object, dis = dis}
								end
							else
								nearestRope = {obj = object, dis =  distance(object.x, nearestRopeY, self.x, self.y)}
							end
						end
					end
				end
				if nearestRope then nearestRope = nearestRope.obj end
			end
			
			
			if selfData.ropeCd then
				if selfData.ropeCd > 0 then
					selfData.ropeCd = selfData.ropeCd - 1
				else
					selfData.ropeCd = nil
				end
			end
			if selfData.ropeCd2 then
				if selfData.ropeCd2 > 0 then
					selfData.ropeCd2 = selfData.ropeCd2 - 1
				else
					selfData.ropeCd2 = nil
					selfData.lastRope = nil
				end
			end
			if selfAc.activity == 0 then
				local gr = 90
				local geyser = obj.Geyser:findRectangle(self.x - gr, self.y - 3, self.x + gr, self.y + 3)
				if geyser and (not nearestRope or distance(nearestRope.x, math.clamp(self.y, nearestRope.y, nearestRope.y + 16 * nearestRope.yscale), self.x, self.y) > 10) then
					if geyser.x > self.x then
						selfAc.moveRight = 1
						selfAc.moveLeft = 0
					elseif geyser.x < self.x then
						selfAc.moveLeft = 1
						selfAc.moveRight = 0
					end
				elseif target.y < self.y + 25 and target.y > self.y - 25 or not nearestRope then
					if target.x > self.x + 10 then
						selfAc.moveRight = 1
						selfAc.moveLeft = 0
					elseif target.x < self.x - 10 then
						selfAc.moveLeft = 1
						selfAc.moveRight = 0
					end
				elseif nearestRope and nearestRope:isValid() and not selfData.ropeCd then
					--local collidesRope = self:collidesWith(nearestRope, self.x, self.y + 1)
					local collidesRope = self:collidesWith(nearestRope, self.x, self.y + 1)
					if selfAc.pHspeed ~= 0 then
						for i = 1, selfAc.pHmax * 10 do
							if self:collidesWith(nearestRope, self.x + (i * 0.1) * self.xscale, self.y + 1) then
								self.x = self.x + i * 0.1
								collidesRope = true
								break
							end
						end
					end
					if collidesRope then
						self.x = nearestRope.x
						selfAc.activity = 30
					elseif self.x < nearestRope.x then
						selfAc.moveRight = 1
						selfAc.moveLeft = 0
					elseif self.x > nearestRope.x then
						selfAc.moveLeft = 1
						selfAc.moveRight = 0
					end
					if math.round(nearestRope.x) == math.round(self.x) and nearestRope.y > self.y + 16 and self:collidesMap(self.x, self.y + 14) then
						selfData.lastRope = nearestRope
						selfData.ropeCd2 = 300
					end
					if self.x < nearestRope.x + 20 and self.x > nearestRope.x - 20 and self.y > nearestRope.y then
						self:getData().jump = true
					end
				end
			end
			if selfAc.activity == 30 then
				selfAc.moveLeft = 0
				selfAc.moveRight = 0
				if target.y < self.y + 5 and target.y > self.y - 5 and not self:collidesMap(self.x, self.y) then
					selfAc.activity = 0
					self.sprite = (self:getAnimation("jump") or sprJump)
					selfData.ropeCd = 30
					if nearestRope then
						selfData.lastRope = nearestRope
					end
					selfData.ropeCd2 = 300
				else
					if nearestRope and nearestRope:isValid() and nearestRope:collidesWith(self, nearestRope.x, nearestRope.y - 1) then
						if self.sprite ~= (self:getAnimation("climb") or sprClimb) then
							self.sprite = (self:getAnimation("climb") or sprClimb)
						end
						self.spriteSpeed = 0.12 * selfAc.pHmax
						self.x = nearestRope.x + 1
						selfAc.pVspeed = 0
						selfAc.activity = 30
						
						local rheight = nearestRope.yscale * 16
						
						if self.y < target.y then
							selfAc.ropeUp = 0
							selfAc.ropeDown = 1
							--local yy = self.y - nearestRope.y
							self.y = math.clamp(self.y + math.min(selfAc.pHmax, 5), nearestRope.y, nearestRope.y + rheight)
						elseif self.y > target.y then
							selfAc.ropeUp = 1
							selfAc.ropeDown = 0
							self.y = math.clamp(self.y - math.min(selfAc.pHmax, 5), nearestRope.y, nearestRope.y + rheight)
						end
						if self.y == nearestRope.y and selfAc.ropeUp == 1 or self.y == nearestRope.y + rheight and selfAc.ropeDown == 1 then
							selfAc.activity = 0
							selfData.ropeCd = 5
							selfData.lastRope = nearestRope
							selfData.ropeCd2 = 300
							if self.y == nearestRope.y and not Stage.collidesPoint(nearestRope.x, nearestRope.y - 3) then self.y = self.y - 6 end
						end
					else
						selfAc.activity = 0
						self.sprite = (self:getAnimation("walk") or sprWalk)
						if nearestRope then
							selfData.lastRope = nearestRope
							selfData.ropeCd2 = 300
						end
					end
				end
			end
		end
	elseif selfAc.activity == 30 then
		selfAc.activity = 0
		self.sprite = (self:getAnimation("idle") or sprIdle)
	end
	
	if selfAc.moveRight == 1 and (self:collidesMap(self.x + (selfAc.pHmax), self.y) or not self:collidesMap(self.x + (selfAc.pHmax), self.y + 2)) then
		self:getData().jump = true
	elseif selfAc.moveLeft == 1 and (self:collidesMap(self.x - (selfAc.pHmax), self.y) or not self:collidesMap(self.x - (selfAc.pHmax), self.y + 2)) then
		self:getData().jump = true
	end
	
	otherNpcItems(self)
	
	if self.sprite == sprDeath then self.subimage = 1 end
	
	if misc.getTimeStop() == 0 then
		if selfAc.activity ~= 30 then
			if activity == 0 then
				for k, skill in pairs(NPC.skills[object]) do
					if self:get(skill.key.."_skill") > 0 and self:getAlarm(k + 1) == -1 then
						selfData.attackFrameLast = 0
						self:set(skill.key.."_skill", 0)
						if skill.start then
							skill.start(self)
						end
						selfAc.activity = k
						self.subimage = 1
						if skill.cooldown then
							self:setAlarm(k + 1, skill.cooldown * (1 - self:get("cdr")))
						end
					else
						self:set(skill.key.."_skill", 0)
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
					self:set("activity_type", 1)
					if skill.sprite then
						self.sprite = skill.sprite
					end
					if newFrame == self.sprite.frames then
						selfAc.activity = 0
						selfAc.activity_type = 0
						selfAc.state = "chase"
					end
				end
			end
		end
	else
		self.spriteSpeed = 0
	end
	
	if self.y >= global.currentStageHeight - 10 then
		local b = obj.B:findNearest(self.x, self.y)
		if b then
			self.x = b.x + 20
			self.y = b.y - 5
			local s = obj.EfSparks:create(self.x, self.y)
			s.sprite = spr.EfRecallFail
			s.yscale = 1
		end
	end
	
	self:getData().legSpriteSpeed = 0.25 * selfAc.pHmax
	
	if selfAc.activity > 0 and selfAc.activity < 5 then
		self:getData().drawLegs = true
		if selfAc.moveRight == 1 then
			self:getData().legDirection = 1
			self:getData().legSprite = sprWalkHalf
			self:getData().legSubimage = self:getData().legSubimage + self:getData().legSpriteSpeed
		elseif selfAc.moveLeft == 1 then
			self:getData().legDirection = -1
			self:getData().legSprite = sprWalkHalf
			self:getData().legSubimage = self:getData().legSubimage + self:getData().legSpriteSpeed
		else
			self:getData().legSprite = sprIdleHalf
			self:getData().legSubimage = 1
		end
		
		while self:getData().legSubimage > 8 do
			self:getData().legSubimage = self:getData().legSubimage - 8
		end
		
		for i = 1, selfAc.pHmax * 10 do
			if not self:collidesMap(self.x + 0.1 * self:getData().legDirection, self.y) and misc.getTimeStop() == 0 then
				self.x = self.x + 0.1 * self:getData().legDirection
				selfAc.ghost_x = self.x
			else
				self:getData().legSprite = sprIdleHalf
				self:getData().legSubimage = 1
				break
			end
		end
		
		if not self:collidesMap(self.x, self.y + 1) then
			self:getData().legSprite = sprJumpHalf
			self:getData().legSubimage = 1
		end
	else
		self:getData().drawLegs = false
		self:getData().legSubimage = self.subimage
	end
end)

obj.NemesisHuntress:addCallback("destroy", function(self)
	tcallback.unregister("preStep", preStepCall)
	tcallback.unregister("onDraw", onDrawCall)
end)

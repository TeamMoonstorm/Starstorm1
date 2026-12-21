local path = "Survivors/HAN-D/Skins/Nemesis/"

local sprIdle = Sprite.load("NemJanitorIdleA", path.."Idle_1", 1, 11, 19)
local sprJump = Sprite.load("NemJanitorJumpA", path.."Jump_1", 1, 8, 19)
local sprWalk = Sprite.load("NemJanitorWalkA", path.."Walk_1", 8, 25, 16)
local sprClimb = Sprite.load("NemJanitorClimbA", path.."Climb_1", 2, 9, 16)
local sprShoot1 = Sprite.load("NemJanitorShoot1A", path.."Shoot1_1", 8, 14, 16)
local sprShoot4 = Sprite.load("NemJanitorShoot4A", path.."Shoot4_1", 20, 50, 29)
local sprDeath = Sprite.load("NemJanitorDeathB", path.."Death_2", 7, 10, 34)

local sShoot1 = Sound.load("NemJanitorShoot1", path.."Shoot1")
local sShoot4 = Sound.load("NemJanitorShoot4", path.."Shoot4")

--local sprPortrait = Sprite.load("NemesisJanitorPortrait", path.."Portrait", 1, 119, 119)

local sprGauge = Sprite.load("NemJanitorGauge", path.."Gauge", 2, 17, 12)
obj.NemJanitorGauge = Object.new("NemJanitorGauge")
obj.NemJanitorGauge.sprite = sprGauge
obj.NemJanitorGauge:addCallback("create", function(self)
	local data = self:getData()
	data.life = 200
	
	self.spriteSpeed = 0
	self.subimage = 1
	self:set("persistent", 1)
end)
obj.NemJanitorGauge:addCallback("step", function(self)
	local data = self:getData()
	if data.life > 0 then
		if data.parent and data.parent:isValid() then
			if not data.applied then
				local actorAc = data.parent:getAccessor()
				actorAc.pHmax = actorAc.pHmax - 0.2
				data.parent:getData().slowStrengthBuffDamage = actorAc.damage * 0.5
				actorAc.damage = actorAc.damage + data.parent:getData().slowStrengthBuffDamage
				data.applied = true
			end
			self.x = data.parent.x
			self.y = data.parent.y - 30
		end
		data.life = data.life - 1
	else
		self:destroy()
	end
end)
obj.NemJanitorGauge:addCallback("draw", function(self)
	local data = self:getData()
	
	local length = 29
	local xx = self.x + (data.life / 200) * length
	
	graphics.drawImage{
		image = self.sprite,
		subimage = 2,
		x = xx,
		y = self.y
	}
end)
obj.NemJanitorGauge:addCallback("destroy", function(self)
	local data = self:getData()
	if data.parent and data.parent:isValid() then
		local actorAc = data.parent:getAccessor()
		actorAc.pHmax = actorAc.pHmax + 0.2
		if data.parent:getData().slowStrengthBuffDamage then
			actorAc.damage = actorAc.damage - data.parent:getData().slowStrengthBuffDamage
		end
		data.parent:getData().gaugeChild = nil
	end
end)

obj.NemesisJanitor = Object.base("BossClassic", "NemesisJanitor")
obj.NemesisJanitor.sprite = sprIdle

NPC.setSkill(obj.NemesisJanitor, 1, 50, 40, sprShoot1, 0.22, nil, function(actor, relevantFrame)
	if relevantFrame == 4 then
		sShoot1:play(0.9 + math.random() * 0.2, 0.9)
		actor:fireExplosion(actor.x + 20 * actor.xscale, actor.y, 28 / 19, 15 / 4, 1.2)
	end
end)

--[[NPC.setSkill(obj.NemesisJanitor, 2, 400, 60 * 7, nil, 0.25, function(actor)
	obj.JanitorBaby:create(actor.x, actor.y):set("parent", actor.id):set("state", 1)
end)]]

NPC.setSkill(obj.NemesisJanitor, 3, 200, 60 * 8, nil, 0.25, function(actor)
	--actor:applyBuff(buff.slowStrength, 240)
	if not actor:getData().gaugeChild or not actor:getData().gaugeChild:isValid() then
		actor:getData().gaugeChild = obj.NemJanitorGauge:create(actor.x, actor.y - 30)
		actor:getData().gaugeChild:getData().parent = actor
	end
	actor.sprite = sprIdle
	actor.subimage = actor.sprite.frames
	actor:set("activity", 0)
	actor:set("x_skill", 0)
	actor:set("state", "idle")
end)

NPC.setSkill(obj.NemesisJanitor, 4, 100, 60 * 6, sprShoot4, 0.25, function(actor)
	actor:getData().preMove = actor:get("pHspeed")
end, function(actor, relevantFrame)
	if relevantFrame == 6 then
		sShoot4:play(0.9 + math.random() * 0.2, 0.9)
	end
	actor:set("pHspeed", actor:getData().preMove or 0)
	if relevantFrame >= 8 and relevantFrame <= 19 then
		--[[local actorAc = actor:getAccessor()
		if actorAc.invincible < 2 then
			actorAc.invincible = 2
		end]]
		local bullet = actor:fireExplosion(actor.x, actor.y, 28 / 19, 15 / 4, 0.75)
		par.Spark:burst("middle", actor.x - 15, actor.y, 1)
		par.Spark:burst("middle", actor.x + 15, actor.y, 1)
	end
end)

--[[NPC.setSkill(obj.NemesisJanitor, 4, 400, 60 * 6, sprShoot4, 0.3, nil, function(actor, relevantFrame)
	if relevantFrame == 6 then
		sfx.HuntressShoot1:play(0.7 + math.random() * 0.2)
		local b = obj.HuntressBolt2:create(actor.x + 5 * actor.xscale, actor.y)
		b:set("parent", actor.id)
		b:set("direction", actor:getFacingDirection())
		local t = -4
		if obj.P:findNearest(b.x, b.y) then t = obj.P:findNearest(b.x, b.y).id end
		b:set("target", t)
	end
end)]]

local preStepCall = function()
	for _, self in ipairs( obj.NemesisJanitor:findAll()) do
		if self:getData().jump and self:get("can_jump") == 1 then
			self:set("moveUp", 1)
			self:getData().jump = nil
		end
	end
end

obj.NemesisJanitor:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = spr.PMask
	selfAc.name = "Nemesis HAN-D"
	selfAc.name2 = "Rampant Horticulturist"
	selfAc.hp_regen = 0.01 * Difficulty.getScaling("hp")
	selfAc.damage = 14 * Difficulty.getScaling("damage")
	selfAc.maxhp = 1000 * getVestigeScaling("hp")
	selfAc.armor = 0
	selfAc.hp = selfAc.maxhp
	selfAc.pHmax = 1.3
	selfAc.attack_speed = 1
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
	self:getData().isNemesis = "HAN-D"
	self:getData().noFallDeath = true
	
	tcallback.register("preStep", preStepCall)
end)

obj.NemesisJanitor:addCallback("step", function(self)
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
	
	if misc.director:get("time_start") % 5 == 0 then
		local target = nearestMatchingOp(self, pobj.actors, "team", "~=", self:get("team"))
		if target then target = target.id end
		selfAc.target = target or -4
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
						selfAc.activity = k
						if skill.start then
							skill.start(self)
						end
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
end)

obj.NemesisJanitor:addCallback("draw", function(actor)
	if actor:getData().gaugeChild then
		graphics.setBlendMode("additive")
		graphics.drawImage{
			image = actor.sprite,
			subimage = actor.subimage,
			x = actor.x,
			y = actor.y,
			color = Color.RED,
			alpha = 0.8,
			angle = actor.angle,
			xscale = actor.xscale + math.random(0, 10) * 0.02,
			yscale = actor.yscale + math.random(0, 10) * 0.02
		}
		graphics.setBlendMode("normal")
	end
end)

obj.NemesisJanitor:addCallback("destroy", function(self)
	tcallback.unregister("preStep", preStepCall)
end)
local path = "Survivors/Acrid/Skins/Nemesis/"

local sprIdle = Sprite.load("NemesisAcridIdle", path.."Idle", 1, 15, 8)
local sprJump = Sprite.load("NemesisAcridJump", path.."Jump", 1, 11, 9)
local sprWalk = Sprite.load("NemesisAcridWalk", path.."Walk", 8, 18, 14)
local sprClimb = Sprite.load("NemesisAcridClimb", path.."Climb", 2, 7, 14)
local sprShoot1_1 = Sprite.load("NemesisAcridShoot1A", path.."Shoot1_1", 6, 15, 15)
local sprShoot1_2 = Sprite.load("NemesisAcridShoot1B", path.."Shoot1_2", 6, 15, 22)
local sprShoot2 = Sprite.load("NemesisAcridShoot2", path.."Shoot2", 3, 16, 12)
local sprShoot4 = Sprite.load("NemesisAcridShoot4", path.."Shoot4", 5, 18, 15)
local sprDeath = Sprite.load("NemesisAcridDeath", path.."Death", 14, 18, 14)
--local sprPortrait = Sprite.load("NemesisAcridPortrait", path.."Portrait", 1, 119, 119)

local sShoot2 = Sound.load("NemesisAcridShoot2", path.."Shoot2")
local sShoot4 = Sound.load("NemesisAcridShoot4", path.."Shoot4")

local efColor1 = Color.fromHex(0xFF7C65)
local efColor2 = Color.fromHex(0xFFBC5E)

obj.NemesisAcrid = Object.base("BossClassic", "NemesisAcrid")
obj.NemesisAcrid.sprite = sprIdle

buff.furious = Buff.new("furious")
buff.furious.sprite = Sprite.load("FuryBuff", path.."Buff", 1, 9, 9)
buff.furious:addCallback("start", function(actor)
	local actorData = actor:getData()
	local actorAc = actor:getAccessor()
	actorData.fur1 = actorAc.attack_speed * 0.5
	actorData.fur2 = actorAc.pHmax * 0.4
	actorData.fur3 = actorAc.damage * 1.5
	actorAc.attack_speed = actorAc.attack_speed - actorData.fur1
	actorAc.pHmax = actorAc.pHmax - actorData.fur2
	actorAc.damage = actorAc.damage + actorData.fur3
	actorData.fur4 = obj.EfOutline:create(0, 0)
	actorData.fur4:set("parent", actor.id)
	actorData.fur4:set("rate", 0.001)
	actorData.fur4.blendColor = efColor1
	actorData.fur4.alpha = 1
	local circle = obj.EfCircle:create(actor.x + 4 * actor.xscale, actor.y):set("radius", 10)
	circle.blendColor = efColor1
	if onScreen(actor) then
		misc.shakeScreen(4)
	end
	sShoot2:play(0.9 + math.random() * 0.2)
end)
buff.furious:addCallback("end", function(actor)
	local actorData = actor:getData()
	local actorAc = actor:getAccessor()
	actorAc.attack_speed = actorAc.attack_speed + actorData.fur1
	actorAc.pHmax = actorAc.pHmax + actorData.fur2
	actorAc.damage = actorAc.damage - actorData.fur3
	actorData.fur1 = nil
	actorData.fur2 = nil
	actorData.fur3 = nil
	if actorData.fur4 and actorData.fur4:isValid() then
		actorData.fur4:destroy()
		actorData.fur4 = nil
	end
end)

obj.ContagionTrail = Object.new("ContagionTrail")
obj.ContagionTrail.sprite = Sprite.load("ContagionTrail", path.."contagionTrail", 4, 7, 0)
obj.ContagionTrail:addCallback("create", function(self)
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
obj.ContagionTrail:addCallback("step", function(self)
	local selfData = self:getData()
	for _, actor in ipairs(pobj.actors:findAllLine(self.x - 6, self.y - 1, self.x + 6, self.y - 1)) do
		local actorTeam = actor:get("team")
		if actorTeam ~= selfData.team then
			if actor:getData().lastHpF then
				local dmg = math.ceil((actor:getData().lastHpF - actor:get("hp")) * 0.5)
				if dmg > 0 then
					for _, actor2 in ipairs(pobj.actors:findAllLine(self.x - 14 * 7, self.y - 1, self.x + 14 * 7, self.y - 1)) do
						if actor2 ~= actor and actor2:get("team") == actorTeam and actor2:collidesWith(obj.ContagionTrail, actor2.x, actor2.y + 1) then
							actor2:set("hp", math.max(actor2:get("hp") - dmg, 1))
							actor2:getData().lastHpF = actor2:get("hp")
							if global.showDamage then
								misc.damage(dmg, actor2.x, self.y - 4, false, Color.ORANGE)
							end
							if global.quality == 3 then
								par.WyvernSpit:burst("below", actor2.x, self.y - 1, 1, efColor2)
							end
							actor2:setAlarm(6, 300)
						end							
					end
				end
				actor:getData().lastHpF = actor:get("hp")
			else
				actor:getData().lastHpF = actor:get("hp")
			end
			if self:getData().life == 1 then actor:getData().lastHpF = nil end -- eh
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

NPC.setSkill(obj.NemesisAcrid, 1, 50, 10, sprShoot1_2, 0.2, nil, function(actor, relevantFrame)
	if relevantFrame == 1 then
		sfx.FeralShoot1:play(0.9 + math.random() * 0.2)
	end
	if relevantFrame == 4 then
		actor:fireExplosion(actor.x + 20 * actor.xscale, actor.y, 28 / 19, 15 / 4, 1.2):set("poison_dot", 1)
	end
end)

NPC.setSkill(obj.NemesisAcrid, 2, 400, 60 * 6, sprShoot2, 0.2, function(actor)
	actor:applyBuff(buff.furious, 60 * 3)
end)

NPC.setSkill(obj.NemesisAcrid, 3, 14 * 8, 60 * 10, nil, 0.25, function(actor, relevantFrame)
	for i = -7, 7 do
		local trail = obj.ContagionTrail:create(actor.x + i * 14, actor.y - 19)
		if trail and trail:isValid() then
			trail:getData().team = actor:get("team")
			if global.quality > 1 then
				par.WyvernSpit:burst("above", trail.x, trail.y + 1, 2, efColor2)
			end
		end
	end
	sfx.SpitterSpawn:play(1.9 + math.random() * 0.2)
	if onScreen(actor) then
		misc.shakeScreen(2)
	end
end)

NPC.setSkill(obj.NemesisAcrid, 4, 300, 60 * 10, sprShoot4, 0.2, nil, function(actor, relevantFrame)
	if relevantFrame == 1 then
		if onScreen(actor) then
			misc.shakeScreen(4)
		end
		sShoot4:play(0.9 + math.random() * 0.2)
		local bullet = actor:fireBullet(actor.x, actor.y, actor:getFacingDirection(), 340, 1, spr.Sparks3)
		bullet:getData().radiate = 1
		bullet:getData().radiateTimes = 15
	end
end)

--[[NPC.setSkill(obj.NemesisAcrid, 4, 400, 60 * 6, sprShoot4, 0.3, nil, function(actor, relevantFrame)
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
	for _, self in ipairs( obj.NemesisAcrid:findAll()) do
		if self:getData().jump and self:get("can_jump") == 1 then
			self:set("moveUp", 1)
			self:getData().jump = nil
		end
	end
end

obj.NemesisAcrid:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = spr.PMask
	selfAc.name = "Nemesis Acrid"
	selfAc.name2 = "Raging Martyr"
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
	self:getData().isNemesis = "Acrid"
	self:getData().noFallDeath = true
	
	tcallback.register("preStep", preStepCall)
end)

obj.NemesisAcrid:addCallback("step", function(self)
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
					self.sprite = sprJump
					selfData.ropeCd = 30
					if nearestRope then
						selfData.lastRope = nearestRope
					end
					selfData.ropeCd2 = 300
				else
					if nearestRope and nearestRope:isValid() and nearestRope:collidesWith(self, nearestRope.x, nearestRope.y - 1) then
						if self.sprite ~= sprClimb then
							self.sprite = sprClimb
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
						self.sprite = sprWalk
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
		self.sprite = sprIdle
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

obj.NemesisAcrid:addCallback("destroy", function(self)
	tcallback.unregister("preStep", preStepCall)
end)
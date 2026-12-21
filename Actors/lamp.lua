local postLoopStages = {
	stg.SkyMeadow,
	stg.DampCaverns,
	stg.TempleOfTheElders
}

local path = "Actors/Lamp/"

local sprPortrait = Sprite.load("LampPortrait", path.."Portrait", 1, 119, 119)
local sprMask = Sprite.load("LampMask", path.."Mask", 1, 7, 15)
local sprPalette = Sprite.load("LampPal", path.."Palette", 1, 0, 0)
local sprSpawn = Sprite.load("LampSpawn", path.."spawn", 8, 7, 15)
local sprIdle = Sprite.load("LampIdle", path.."Idle", 8, 7, 15)
local sprWalk = Sprite.load("LampWalk", path.."Walk", 8, 7, 15)
local sprShoot1 = Sprite.load("LampShoot1", path.."Shoot1", 15, 7, 18)
local sprDeath = Sprite.load("LampDeath", path.."Death", 13, 7, 28)

local sSpawn = Sound.load("LampSpawn", path.."spawn")
local sDeath = Sound.load("LampDeath", path.."death")
local sShoot = Sound.load("LampShoot", path.."shoot")

local efColor = Color.fromHex(0xF7E49E)

obj.Lamp = Object.base("EnemyClassic", "Lamp")
obj.Lamp.sprite = sprIdle

EliteType.registerPalette(sprPalette, obj.Lamp)

NPC.setSkill(obj.Lamp, 1, 350, 60 * 6, sprShoot1, 0.2, function(actor)
	sShoot:play(0.9 + math.random() * 0.2, 1)
	local target = actor:getData().target or actor --Object.findInstance(actor:get("target"))
	if target and target:isValid() then
		actor:getData().targetLast = {x = target.x, y = target.y}
	else
		actor:getData().targetLast = {x = actor.x, y = actor.y}
	end
end, function(actor, relevantFrame)
	local actorData = actor:getData()
	if relevantFrame == 5 then
		local target = actorData.target or actor --Object.findInstance(actor:get("target"))
		if target and target:isValid() then
			if target:get("team") == actor:get("team") then
				target:applyBuff(buff.post, 60 * 4)
				if target:get("hp") < target:get("maxhp") then
					local heal = math.min(actor:get("damage"), target:get("maxhp") - target:get("hp"))
					target:set("hp", target:get("hp") + heal)
					if global.showDamage then
						misc.damage(heal, target.x, target.y - 5, false, Color.DAMAGE_HEAL)
					end
				end
				actor:fireExplosion(target.x, target.y, 3 / 19, 3 / 4, 1.5, nil, nil)
				local s = obj.EfSparks:create(target.x, target.y)
				s.sprite = spr.Sparks5
			else
				actor:fireExplosion(actorData.targetLast.x, actorData.targetLast.y, 4 / 19, 4 / 4, 1.5, nil, nil)
				local s = obj.EfSparks:create(actorData.targetLast.x, actorData.targetLast.y)
				s.sprite = spr.Sparks5
			end
			actorData.drawAttack = 30
		end
	end
end)

obj.Lamp:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = sprMask
	selfAc.name = "Follower"
	selfAc.damage = 10 * Difficulty.getScaling("damage")
	selfAc.maxhp = 120 * Difficulty.getScaling("hp")
	selfAc.armor = 0
	selfAc.hp = selfAc.maxhp
	selfAc.pHmax = 0.85
	selfAc.knockback_cap = 8 * Difficulty.getScaling()
	selfAc.exp_worth = 14 * Difficulty.getScaling()
	selfAc.point_value = 28
	selfAc.can_drop = 0
	selfAc.can_jump = 0
	selfAc.sound_hit = sfx.ImpHit.id
	selfAc.hit_pitch = 3
	selfAc.sound_death = sDeath.id
	selfAc.sprite_palette = sprPalette.id
	selfAc.sprite_idle = sprIdle.id
	selfAc.sprite_walk = sprWalk.id
	selfAc.sprite_jump = sprIdle.id
	selfAc.sprite_death = sprDeath.id
	self:getData().targetLast = {x = self.x, y = self.y}
	self:getData().t = 5
end)

obj.Lamp:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local object = self:getObject()
	local selfData = self:getData()
	
	local activity = selfAc.activity
	
	if activity == 0 and misc.getTimeStop() == 0 then
		local nearestInstance = nil
		for _, instance2 in ipairs(pobj.actors:findAll()) do
			if not isa(instance2, "PlayerInstance") or instance2:get("dead") == 0 then
				if instance2:get("team") == selfAc.team and instance2:getObject() ~= obj.Lamp and not isaDrone(instance2) and not instance2:hasBuff(buff.post) then
					local dis = distance(self.x, self.y, instance2.x, instance2.y)
					if dis < 250 then
						if not nearestInstance or dis < nearestInstance.dis then
							nearestInstance = {inst = instance2, dis = dis}
						end
					end
				end
			end
		end
		if nearestInstance then
			selfAc.target = nearestInstance.inst.id
			selfData.target = nearestInstance.inst
		else
			if selfAc.team ~= "player" then
				local poi = obj.POI:findNearest(self.x, self.y)
				if poi then
					selfAc.target = poi.id
					selfData.target = poi
				end
			else
				local nearestInstance = nil
				for _, instance2 in ipairs(pobj.actors:findAll()) do
					if not isa(instance2, "PlayerInstance") or instance2:get("dead") == 0 then
						if instance2:get("team") ~= selfAc.team then
							local dis = distance(self.x, self.y, instance2.x, instance2.y)
							if dis < 250 then
								if not nearestInstance or dis < nearestInstance.dis then
									nearestInstance = {inst = instance2, dis = dis}
								end
							end
						end
					end
				end
				if nearestInstance then
					selfAc.target = nearestInstance.inst.id
					selfData.target = nearestInstance.inst
				else
					selfAc.target = -4
					selfData.target = nil
				end
			end
		end
	end
	if selfData.t > 0 then
		selfData.t = selfData.t - 1
	else
		local target = selfData.target
		if target and target:isValid() and (target:get("team") ~= self:get("team") or target:getObject() == obj.POI) then
			if selfData.tweakedIsHard then
				self:set("elite_is_hard", selfData.tweakedIsHard)
				selfData.tweakedIsHard = nil
			end
		elseif not selfData.tweakedIsHard then
			selfData.tweakedIsHard = self:get("elite_is_hard")
			self:set("elite_is_hard", 0) -- this sucks, dont do this, i shouldn't have but the alternative is too much work
		end
	end
	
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
	
	if self.sprite.id == selfAc.sprite_death then
		self.subimage = 1
	end
	
	if selfData.drawAttack then
		if selfData.drawAttack > 0 then
			selfData.drawAttack = selfData.drawAttack - 1
		else
			selfData.drawAttack = nil
		end
	end
end)
obj.Lamp:addCallback("draw", function(self)
	local selfData = self:getData()
	if selfData.drawAttack then
		graphics.color(efColor)
		graphics.alpha(0.7)
		graphics.circle(self.x + 6 * self.xscale, self.y - 3 * self.yscale, 3 * self.xscale, false)
		
		local target = selfData.target or self --Object.findInstance(self:get("target") or -4) or self
		if target:isValid() then
			if target:get("team") == self:get("team") then
				drawRodLightning(self.x + 6 * self.xscale, self.y - 3 * self.yscale, target.x, target.y, 2, 5, efColor, math.min(0.1 * selfData.drawAttack, 0.7))
				graphics.circle(target.x, target.y, 2 * self.xscale, false)
			else
				drawRodLightning(self.x + 6 * self.xscale, self.y - 3 * self.yscale, selfData.targetLast.x, selfData.targetLast.y, 2, 5, efColor, math.min(0.1 * selfData.drawAttack, 0.7))
				graphics.circle(selfData.targetLast.x, selfData.targetLast.y, 2 * self.xscale, false)
			end
		end
	end
end)

mcard.Lamp = MonsterCard.new("Follower", obj.Lamp)
mcard.Lamp.type = "classic"
mcard.Lamp.cost = 28
mcard.Lamp.sound = sSpawn
mcard.Lamp.sprite = sprSpawn
mcard.Lamp.isBoss = false
mcard.Lamp.canBlight = newEnemyBlights

mlog.Follower = MonsterLog.new("Follower")
MonsterLog.map[obj.Lamp] = mlog.Follower
mlog.Follower.displayName = "Follower"
mlog.Follower.story = "With these around, darkness isn't my main concern. Not quite because of their vigorous light, but rather their obsessive, incessant interest in other lifeforms.\nI'm still not entirely sure how could a species evolve to resemble.. a lamp? are they actually organic?\n\nOut of all its quirks, it caught my attention that, the 'Follower', as I have come to call it; is agressive towards me, yet it only shows this by bumping into me and shining a blinding light when I stare at it. That is, until there is another kind of creature around that it can follow.\n\nDespite being a light source, don't be fooled as it is no guide, just one strange follower."
mlog.Follower.statHP = 900
mlog.Follower.statDamage = 25
mlog.Follower.statSpeed = 0.9
mlog.Follower.sprite = sprWalk
mlog.Follower.portrait = sprPortrait

callback.register("onStageEntry", function()
	if misc.director:get("stages_passed") > 4 then
		for _, stage in ipairs(postLoopStages) do
			if not stage.enemies:contains(mcard.Lamp) then
				stage.enemies:add(mcard.Lamp)
			end
		end
	end
end)

callback.register("onGameStart", function()
	for _, stage in ipairs(postLoopStages) do
		if stage.enemies:contains(mcard.Lamp) then
			stage.enemies:remove(mcard.Lamp)
		end
	end
end)
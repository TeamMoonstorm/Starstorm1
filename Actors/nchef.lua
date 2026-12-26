local path = "Survivors/CHEF/Skins/Nemesis/"

local sprIdle = Sprite.load("NemesisChefIdle", path.."Idle", 1, 8, 18)
local sprJump = Sprite.load("NemesisChefJump", path.."Jump", 1, 8, 18)
local sprWalk =Sprite.load("NemesisChefWalk", path.."Walk", 8, 10, 18)
local sprClimb = Sprite.load("NemesisChefClimb", path.."Climb", 2, 8, 17)
local sprShoot1 = Sprite.load("NemesisChefShoot1", path.."Shoot1", 8, 17, 18)
local sprShoot2 = Sprite.load("NemesisChefShoot2", path.."Shoot2", 6, 11, 24)
local sprShoot3 = Sprite.load("NemesisChefShoot3", path.."Shoot3", 11, 10, 18)
local sprDeath = Sprite.load("NemesisChefDeath", path.."Death", 12, 13, 24)
--local sprPortrait = Sprite.load("NemesisChefPortrait", path.."Portrait", 1, 119, 119)

local sShoot3 = Sound.load("NemesisChefShoot3", path.."Shoot3")

local sprCleaver = Sprite.load("NemesisChefCleaver", path.."Cleaver", 1, 5, 5)

obj.NemesisChef = Object.base("BossClassic", "NemesisChef")
obj.NemesisChef.sprite = sprIdle


local cheesy = Sprite.load("NemChefCheesy", path.."cheesy", 6, 46, 58)
buff.nemchef = Buff.new("NemChef")
buff.nemchef.sprite = Sprite.load("NemChefBuff", path.."buff", 1, 9, 9)
buff.nemchef:addCallback("start", function(actor)
	if not actor:getData().nemchefsplat then
		actor:getData().nemchefsplat = actor:get("pHmax") * 0.65
		actor:set("pHmax", actor:get("pHmax") - actor:getData().nemchefsplat)
	end
end)
buff.nemchef:addCallback("end", function(actor)
	if actor:getData().nemchefsplat then
		actor:set("pHmax", actor:get("pHmax") + actor:getData().nemchefsplat)
		actor:getData().nemchefsplat = nil
	end
end)

obj.NemChefTrail = Object.new("NemChefTrail")
obj.NemChefTrail.sprite = Sprite.load("NemChefTrail", path.."Trail", 4, 7, 0)
obj.NemChefTrail:addCallback("create", function(self)
	self:getData().team = "player"
	self:getData().life = 60 * 5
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
obj.NemChefTrail:addCallback("step", function(self)
	local selfData = self:getData()
	for _, actor in ipairs(pobj.actors:findAllLine(self.x - 5, self.y - 1, self.x + 5, self.y - 1)) do
		local actorTeam = actor:get("team")
		if actorTeam ~= selfData.team then
			if not actor:hasBuff(buff.nemchef) then
				sfx.SpitterSpawn:play(2.6 + math.random() * 0.7)
			end
			actor:applyBuff(buff.nemchef, 60)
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

obj.NemChefFry = Object.new("NemesisChefFry")
obj.NemChefFry.sprite = Sprite.load("NemChefFry", path.."Fry", 1, 2, 0)
obj.NemChefFry.depth = 2
obj.NemChefFry:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	--self.mask = mask
	self:getData().life = 90
	self:getData().team = "player"
	self:getData().randomAngleSpeed = math.random(-12, 12)
	self:getData().hitEnemies = {}
	self:getData().vspeed = 0
	self:getData().hspeed = 0
end)
obj.NemChefFry:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	self.angle = self.angle + selfData.randomAngleSpeed
	
	if self:collidesMap(self.x, self.y + 1) then
		if self:collidesMap(self.x, self.y) then
			self.y = self.y - 1
		end
		selfData.vspeed = 0
		selfData.hspeed = math.approach(selfData.hspeed, 0, 0.05)
		selfData.randomAngleSpeed = math.approach(selfData.randomAngleSpeed, 0, 1)
	else
		selfData.vspeed = selfData.vspeed + 0.1
		self.y = self.y + selfData.vspeed
	end
	
	if self:collidesMap(self.x + selfData.hspeed, self.y) then
		selfData.hspeed = 0
	else
		selfData.hspeed = math.approach(selfData.hspeed, 0, 0.05)
		self.x = self.x + selfData.hspeed
	end
	if global.quality > 1 and math.chance(5) then
		par.Smoke2:burst("below", self.x, self.y, 1)
	end
	if selfData.parent and selfData.parent:isValid() then
		local xr, yr = 10 * self.xscale, 10 * self.yscale
		for _, actor in ipairs(pobj.actors:findAllRectangle(self.x - xr, self.y - yr, self.x + xr, self.y + yr)) do
			if actor:get("team") ~= selfData.team and not selfData.hitEnemies[actor] then
				if global.quality > 1 then
					par.Spark:burst("middle", self.x, self.y, 2)
				end
				--sShoot1:play(0.9 + math.random() * 0.2)
				
				selfData.hitEnemies[actor] = true
				local parent = selfData.parent
				for i = 0, parent:get("sp") do
					local damager = parent:fireBullet(self.x, self.y, parent:getFacingDirection(), 2, 0.7, spr.Sparks12, nil)
					damager:set("specific_target", actor.id)
					damager:set("direction", parent:getFacingDirection())
					--print(DOT.checkActor(actor, DOT_FIRE))
					--if not DOT.checkActor(actor, DOT_FIRE) then
					DOT.addToDamager(damager, DOT_FIRE, parent:get("damage") * 0.2, 5, "nemchef"..i, false)
					--end
					if i ~= 0 then
						damager:set("climb", i * 8)
					end
				end
			end
		end
	end
	
	if selfData.life == 0 then
		self:destroy()
	else
		selfData.life = selfData.life - 1
	end
end)

obj.NemChefCartFood = Object.new("NemChefCartFood")
obj.NemChefCartFood.sprite = Sprite.load("NemesisChefFood", path.."food", 4, 8, 6)
local foodLaunch = Sprite.load("NemesisChefFoodLaunch", path.."foodLaunch", 1, 0, 3)
local foodLaunchCheesed = Sprite.load("NemesisChefFoodLaunchCheesed", path.."foodLaunchCheesed", 1, 0, 3)
obj.NemChefCartFood:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self:getData().life = 60 * 10
	self:getData().spin = math.random(-8, 8)
	self:getData().vspeed = -2 + (math.random() * -3)
	self:getData().hspeed = math.random(-2, 2)
	self.spriteSpeed = 0
	self:getData().heal = 1
end)
obj.NemChefCartFood:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	local enemy = pobj.enemies:findNearest(self.x, self.y)

	if selfData.life > 0 then
		if selfData.target and selfData.target:isValid() then
			if self:collidesWith(selfData.target, self.x, self.y) then
				selfData.life = 0
				local heal = selfData.heal
				selfData.target:set("hp", selfData.target:get("hp") + heal)
				if global.showDamage then
					misc.damage(heal, selfData.target.x, selfData.target.y - 8, false, Color.DAMAGE_HEAL)
				end
				if onScreen(self) then
					sfx.Use:play(1.1 + math.random() * 0.2, 0.8)
				end
			end
			self.x = math.approach(self.x, selfData.target.x, (self.x - selfData.target.x) * 0.2)
			self.y = math.approach(self.y, selfData.target.y, (self.y - selfData.target.y) * 0.2)
		else
			self.angle = self.angle + selfData.spin
			self.y = self.y + selfData.vspeed
			self.alpha = selfData.life * 0.1
			
			if self:collidesMap(self.x, self.y + 1) then
				selfData.vspeed = 0
				selfData.spin = selfData.spin * - 0.8
			else
				selfData.vspeed = selfData.vspeed + 0.15
			end
			if self:collidesMap(self.x + selfData.hspeed, self.y) then
				selfData.hspeed = 0
			else
				self.x = self.x + selfData.hspeed
				selfData.hspeed = math.approach(selfData.hspeed, 0, 0.1)
			end
			
			if selfData.life < 60 * 9 then
				local r = 15
				for _, actor in ipairs(pobj.actors:findAllEllipse(self.x - r, self.y - r, self.x + r, self.y + r)) do
					if actor:get("team") == selfData.team then
						selfData.target = actor
						break
					end
				end
			end
		end
		selfData.life = selfData.life - 1
	else
		self:destroy()
	end
end)

obj.NemChefCart = Object.new("NemChefCart")
local cartSpawn = Sprite.load("NemesisChefCartSpawn", path.."cart", 9, 15, 25)
local cartSpawnPremium = Sprite.load("NemesisChefCartSpawn2", path.."cart2", 9, 15, 25)
obj.NemChefCart.sprite = cartSpawn
local upgradedCart = Sprite.load("NemesisChefCartUpgrade", path.."upgradedcart", 3, 15, 25)
local upgradedCartPremium = Sprite.load("NemesisChefCartUpgrade2", path.."upgradedcart2", 3, 15, 25)
obj.NemChefCart.depth = -9
local maxLife = 60 * 12
obj.NemChefCart:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	--self.mask = mask
	self:getData().life = maxLife
	self:getData().life2 = 50
	self:getData().team = "player"
	self:getData().count = 0
	self:getData().targetCount = 0
	self.spriteSpeed = 0.2
	self:getData().vspeed = 0
	self:getData().targets = {}
	self:getData().knifeList = {}
	self:getData().baseSprite = cartSpawn
	self:getData().upgradeSprite = upgradedCart
	self:getData().maxFood = 10
	self:getData().foodHealVal = 1
	self:getData().foodHealVal2 = 2
end)
obj.NemChefCart:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	local enemy = pobj.enemies:findNearest(self.x, self.y)
	
	selfData.vspeed = selfData.vspeed + 0.1
	if self:collidesMap(self.x, self.y + selfData.vspeed) then
		selfData.vspeed = 0
	else
		self.y = self.y + selfData.vspeed
	end
	if not Stage.collidesPoint(self.x, self.y + 10) then
		self.y = self.y + 1
	end
	
	if self.sprite ~= selfData.baseSprite or self.subimage >= self.sprite.frames then
		self.spriteSpeed = 0
		if selfData.count == selfData.maxFood or selfData.life == 0 then
			if selfData.life2 == 0 then
				if self.alpha > 0 then
					self.alpha = self.alpha - 0.1
				else
					self:destroy()
				end
			else
				if selfData.life2 > 10 then
					if selfData.anchor then
						self.x = selfData.anchor.x + math.random(-1, 1)
						self.y = selfData.anchor.y + math.random(-1, 0)
					else
						selfData.anchor = {x = self.x, y = self.y}
					end
				else
					if selfData.life2 == 10 then
						sfx.ChefShoot2_1:play(1.1 + math.random() * 0.2)
						local f = obj.EfFlash:create(0, 0)
						f.sprite = self.sprite
						f.subimage = self.subimage
						f:set("parent", self.id)
						f:set("rate", 0.2)
						f.depth = self.depth - 1
					end
					self.x = selfData.anchor.x
					self.y = selfData.anchor.y
					
					if selfData.targetCount < selfData.count and selfData.parent and selfData.parent:isValid() then
						for i = 1, 1 + (selfData.parent:get("scepter") or 0) do
							local r = 200
							local found = false
							for _, enemy in ipairs(pobj.actors:findAllEllipse(self.x - r, self.y - r, self.x + r, self.y + r)) do
								if enemy:get("team") ~= selfData.parent:get("team") and not selfData.targets[enemy] then
									selfData.targets[enemy] = true
									found = true
									local s = obj.EfSparks:create(self.x, self.y)
									s.sprite = foodLaunch
									if selfData.cheesedToMeetYou then s.sprite = foodLaunchCheesed end
									s.angle = posToAngle(self.x, self.y, enemy.x, enemy.y)
									s.xscale = (1 / 20) * distance(self.x, self.y, enemy.x, enemy.y)
									local food = obj.NemChefCartFood:create(enemy.x, enemy.y)
									food:getData().heal = selfData.foodHealVal
									if selfData.friesReady then
										food.subimage = 3
										food:getData().heal = food:getData().heal + selfData.foodHealVal2
									end
									if selfData.cheesedToMeetYou then
										food.subimage = food.subimage + 1
										food:getData().heal = food:getData().heal + selfData.foodHealVal2
									end
									food:getData().team = selfData.parent:get("team")
									food:getData().cheesed = selfData.cheesedToMeetYou
									food:getData().fries = selfData.friesReady
									sfx.SpitterHit:play(1.1 + math.random() * 0.2)
									if selfData.cheesedToMeetYou then
										enemy:applyBuff(buff.nemchef, 60 * 8)
									end
									for i = 0, selfData.parent:get("sp") do
										local damager = selfData.parent:fireBullet(enemy.x, enemy.y, selfData.parent:getFacingDirection(), 2, 5, spr.Sparks5, nil)
										damager:set("specific_target", enemy.id)
										damager:set("direction", selfData.parent:getFacingDirection())
										if selfData.friesReady then
											DOT.addToDamager(damager, DOT_FIRE, selfData.parent:get("damage") * 0.2, 8, "nemchef", true)
										end
										if i ~= 0 then
											damager:set("climb", i * 8)
										end
									end
									break
								end
							end
							if not found then
								local food = obj.NemChefCartFood:create(self.x, self.y)
								food:getData().heal = selfData.foodHealVal
								if selfData.friesReady then
									food.subimage = 3
									food:getData().heal = food:getData().heal + selfData.foodHealVal2
								end
								if selfData.cheesedToMeetYou then
									food.subimage = food.subimage + 1
									food:getData().heal = food:getData().heal + selfData.foodHealVal2
								end
								food:getData().team = selfData.parent:get("team")
								food:getData().cheesed = selfData.cheesedToMeetYou
								food:getData().fries = selfData.friesReady
							end
							selfData.targetCount = selfData.targetCount + 1
						end
					end
				end
				selfData.life2 = selfData.life2 - 1
			end
		else
			if not selfData.cheesedToMeetYou then
				if obj.NemChefTrail:findRectangle(self.x - 10, self.y - 10, self.x + 10, self.y + 12) then
					selfData.cheesedToMeetYou = true
					local ef = obj.EfSparks:create(self.x, self.y + 10)
					ef.sprite = cheesy
					ef.yscale = 1
					self.sprite = selfData.upgradeSprite
					sfx.PodDeath:play(3.7 + math.random() * 0.3, 0.5)
					if selfData.friesReady then
						self.subimage = 3
					else
						self.subimage = 1
					end
				end
			end
			if not selfData.friesReady then
				if obj.NemChefFry:findRectangle(self.x - 10, self.y - 10, self.x + 10, self.y + 12) then
					selfData.friesReady = true
					local ef = obj.EfSparks:create(self.x, self.y + 10)
					ef.sprite = cheesy
					ef.yscale = 1
					self.sprite = selfData.upgradeSprite
					sfx.PodDeath:play(3.7 + math.random() * 0.3, 0.5)
					if selfData.cheesedToMeetYou then
						self.subimage = 3
					else
						self.subimage = 2
					end
				end
			end
			if selfData.parent and selfData.parent:isValid() then
				local r = 11
				for _, knife in ipairs(obj.ChefKnife:findAllRectangle(self.x - r, self.y - r, self.x + r, self.y + r)) do
					if not selfData.knifeList[knife] then
						selfData.knifeList[knife] = true
						selfData.count = math.min(selfData.count + 1, selfData.maxFood)
						sfx.JellyHit:play(1.9 + math.random() * 0.2, 0.5)
						misc.damage(1, self.x, self.y - 20, false, Color.YELLOW)
					end
				end
				for _, knife in ipairs(obj.ChefKnifeCustom:findAllRectangle(self.x - r, self.y - r, self.x + r, self.y + r)) do
					if not selfData.knifeList[knife] then
						selfData.knifeList[knife] = true
						selfData.count = math.min(selfData.count + 1, selfData.maxFood)
						sfx.JellyHit:play(1.9 + math.random() * 0.2, 0.5)
						misc.damage(1, self.x, self.y - 20, false, Color.YELLOW)
					end
				end
				--[[
				local xr, yr = 10 * self.xscale, 12 * self.yscale
				for _, actor in ipairs(pobj.actors:findAllRectangle(self.x - xr, self.y - yr, self.x + xr, self.y + yr)) do
					if actor:get("team") ~= selfData.team and self:collidesWith(actor, self.x, self.y) and not selfData.hitEnemies[enemy] then
						if global.quality > 1 then
							par.Spark:burst("middle", self.x, self.y, 2)
						end
						sShoot1:play(0.9 + math.random() * 0.2)
						
						selfData.hitEnemies[enemy] = true
						local parent = selfData.parent
						for i = 0, parent:get("sp") do
							local damager = parent:fireExplosion(self.x, self.y, 9 / 19, 9 / 4, 1.15, spr.Sparks7, nil)
							damager:set("direction", parent:getFacingDirection())
							if i ~= 0 then
								damager:set("climb", i * 8)
							end
						end
					end
				end]]
			end
			
			selfData.life = selfData.life - 1
		end
	end
end)
obj.NemChefCart:addCallback("draw", function(self)
	local selfData = self:getData()
	local w, h = 10, 1
	graphics.alpha(self.alpha)
	customBar(self.x - w, self.y + 1 - h, self.x + w, self.y + 1 + h, selfData.count, selfData.maxFood, true, Color.YELLOW)
	graphics.alpha(1)
end)

obj.ChefKnifeCustom = Object.new("NemChefKnife")
obj.ChefKnifeCustom.sprite = sprCleaver
obj.ChefKnifeCustom:addCallback("create", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	selfData.max_speed = 10
	selfAc.speed = selfData.max_speed
	selfData.team = "enemy"
	selfData.rebound = false
	selfData.hitList = {}
	selfData.true_damage = 12
	selfData.damage = selfData.true_damage
end)
obj.ChefKnifeCustom:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	self.angle = self.angle + 20
	if selfData.parent and selfData.parent:isValid() then
		local r = 5
		for _, actor in ipairs(pobj.actors:findAllRectangle(self.x - r, self.y - r, self.x + r, self.y + r)) do
			if actor:isValid() and not selfData.hitList[actor] and actor:get("team") ~= selfData.team then
				selfData.hitList[actor] = true
				selfData.parent:fireExplosion(self.x, self.y, 5 / 19, 5 / 4, selfData.damage / selfData.parent:get("damage"), spr.EfSlash2)
				sfx.Crit:play(0.6 + math.random() * 0.2, 0.8)
				selfData.damage = math.ceil(selfData.damage - selfData.true_damage * 0.35, selfData.true_damage * 0.1)
			end
		end
		if selfAc.speed == 0 or self:collidesMap(self.x, self.y) and not selfData.rebound then
			speed = 0
			selfData.rebound = true
			selfData.hitList = {}
		end
		if selfData.rebound then
			selfAc.direction = posToAngle(self.x, self.y, selfData.parent.x, selfData.parent.y)
			selfAc.speed = math.min(selfData.max_speed, selfAc.speed + 0.2)
			if self:collidesWith(selfData.parent, self.x, self.y) then
				self:destroy()
			end
		else
			selfAc.speed = math.max(0, selfAc.speed - 0.2)
		end
	else
		self:destroy()
	end
end)
obj.ChefKnifeCustom:addCallback("draw", function(self)
	local selfData = self:getData()
	if selfData.parent and selfData.parent:isValid() then
		graphics.color(Color.GRAY)
		graphics.alpha(math.random(0.1, 0.2))
		graphics.line(self.x, self.y, selfData.parent.x, selfData.parent.y, 2)
		graphics.alpha(1)
	end
end)

NPC.setSkill(obj.NemesisChef, 1, 250, 10, sprShoot1, 0.25, nil, function(actor, relevantFrame)
	if relevantFrame == 4 then
		sfx.MinerShoot1:play(1.4)
		local knife = obj.ChefKnifeCustom:create(actor.x, actor.y)
		knife:getData().true_damage = actor:get("damage")
		knife:getData().damage = actor:get("damage")
		knife:getData().parent = actor
		knife:getData().team = actor:get("team")
		knife:set("direction", actor:getFacingDirection())
	end
end)

NPC.setSkill(obj.NemesisChef, 2, 200, 60 * 6, sprShoot2, 0.25, nil, function(actor, relevantFrame)
	if relevantFrame == 3 then
		if onScreen(actor) then
			misc.shakeScreen(3)
		end
		sfx.SamuraiShoot2:play(0.4 + math.random() * 0.2, 0.8)
		for i = 1, 5 do
			local fry = obj.NemChefFry:create(actor.x, actor.y)
			fry:getData().team = actor:get("team")
			fry:getData().parent = actor
			fry:getData().hspeed = actor.xscale * (3 + math.random() * 2)
			fry:getData().vspeed = math.random() * -1
		end
	end
end)

NPC.setSkill(obj.NemesisChef, 3, 100, 60 * 9, sprShoot3, 0.25, nil, function(actor, relevantFrame)
	if relevantFrame == 7 then
		sShoot3:play(0.9 + math.random() * 0.2)
		for i = 1, 14 do
			local t = obj.NemChefTrail:create(actor.x + i * 10 * actor.xscale, actor.y - 6)
			t:getData().team = actor:get("team")
		end
	end
end)

NPC.setSkill(obj.NemesisChef, 4, 400, 60 * 12, sprShoot4, 0.3, function(actor)
	local cart = obj.NemChefCart:create(actor.x, actor.y - 10)
	cart:getData().parent = actor
	sfx.JanitorShoot1_1:play(1.2 + math.random() * 0.2, 0.6)
end)

local preStepCall = function()
	for _, self in ipairs( obj.NemesisChef:findAll()) do
		if self:getData().jump and self:get("can_jump") == 1 then
			self:set("moveUp", 1)
			self:getData().jump = nil
		end
	end
end

obj.NemesisChef:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = spr.PMask
	selfAc.name = "Nemesis CHEF"
	selfAc.name2 = "Eternal Provider"
	selfAc.hp_regen = 0.01 * Difficulty.getScaling("hp")
	selfAc.damage = 14 * Difficulty.getScaling("damage")
	selfAc.maxhp = 1000 * getVestigeScaling("hp")
	selfAc.armor = 0
	selfAc.hp = selfAc.maxhp
	selfAc.pHmax = 1.4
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
	self:getData().isNemesis = "CHEF"
	self:getData().noFallDeath = true
	
	tcallback.register("preStep", preStepCall)
end)

obj.NemesisChef:addCallback("step", function(self)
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

obj.NemesisChef:addCallback("destroy", function(self)
	tcallback.unregister("preStep", preStepCall)
end)

local path = "Actors/Hopoo/"

local sprMask = Sprite.load("HopooMask", path.."Mask", 1, 6, 16)
local sprIdle = Sprite.load("HopooIdle", path.."Idle", 1, 8, 17)
local sprWalk = Sprite.load("HopooWalk", path.."Walk", 6, 9, 17)
local sprJump = Sprite.load("HopooJump", path.."Jump", 1, 8, 17)

obj.Hopoo = Object.base("BossClassic", "Hopoo")
obj.Hopoo.sprite = sprIdle
obj.Hopoo.depth = 1

obj.Hopoo:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = sprMask
	selfAc.name = "Hopoo"
	selfAc.name2 = "The Artisan"
	selfAc.team = "neutral"
	selfAc.damage = 100 * Difficulty.getScaling("damage")
	selfAc.maxhp = 1000 * Difficulty.getScaling("hp")
	selfAc.armor = 25
	selfAc.hp = selfAc.maxhp
	selfAc.pHmax = 0.8
	selfAc.pVmax = 5
	selfAc.knockback_cap = selfAc.maxhp
	selfAc.exp_worth = 0 --* Difficulty.getScaling()
	selfAc.can_drop = 1
	selfAc.can_jump = 1
	selfAc.sound_hit = sfx.LizardHit.id
	selfAc.hit_pitch = 1
	selfAc.sound_death = -4
	selfAc.sprite_idle = sprIdle.id
	selfAc.sprite_walk = sprWalk.id
	selfAc.sprite_jump = sprJump.id
	selfAc.sprite_death = spr.Nothing.id
	self:getData().knockbackImmune = true
	selfAc.stun_immune = 1
end)

obj.Hopoo:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local object = self:getObject()
	local selfData = self:getData()
	
	local activity = selfAc.activity

	if misc.getTimeStop() == 0 then
		if selfAc.pVspeed > 0.5 then
			selfAc.pVspeed= 0.5
		end
		
		local target = selfAc.target
		local tInstance = Object.findInstance(target)
		if tInstance and tInstance:isValid() then
			if selfAc.team == "neutral" then
				if misc.director:getAlarm(0) == 50 then
					local fear = misc.fireBullet(self.x - 2, self.y, 0, 4, 0, "player", nil, nil)
					fear:set("fear", 1)
					fear:set("specific_target", self.id)
				end
			else
				
			end
		end
	else
		self.spriteSpeed = 0
	end
end)

callback.register("preHit", function(damager, hit)
	if hit:getObject() == obj.Hopoo then
		local parent = damager:getParent()
		if parent and parent:isValid() then
			if hit:get("team") == "neutral" then
				if parent:get("team") == "player" then
					hit:set("team", "enemy")
				elseif parent:get("team") == "enemy" then
					hit:set("target", parent.id)
				end
			end
		end
	end
end)

obj.Hopoo:addCallback("destroy", function(self)
	for i = 1, 3 do
		local sparks = obj.EfSparks:create(self.x + math.random(-7, 7), self.y + math.random(-15, 5))
		sparks.sprite = spr.EfFeather
		sparks.yscale = 1
	end
end)

NPC.registerBossDrops(obj.Hopoo, 100, nil, true)
NPC.addBossItem(obj.Hopoo, it.HopooFeather)
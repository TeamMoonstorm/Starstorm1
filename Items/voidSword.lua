local path = "Items/Resources/"

it.TaintedFate = Item.new("Tainted Fate")
it.TaintedFate.pickupText = "All that remains.."
it.TaintedFate.sprite = Sprite.load("TaintedFate", path.."Tainted Fate.png", 2, 14, 16)
it.TaintedFate.isUseItem = true
it.TaintedFate.useCooldown = 15
it.TaintedFate.color = "y"

local swordDamage = 10000000 / 3

local objSword = Object.new("UseVoidSword")
objSword.sprite = Sprite.load("VoidSwordSlash", path.."voidSwordSlash.png", 19, 11, 15)
objSword:addCallback("create", function(self)
	local selfData = self:getData()
	self.spriteSpeed = 0.25
end)
objSword:addCallback("step", function(self)
	local selfData = self:getData()
	
	if selfData.parent and selfData.parent:isValid() then
		self.x = selfData.parent.x
		self.y = selfData.parent.y
		if self.subimage >= 10 and not selfData.att then
			selfData.att = true
			--selfData.parent:fireExplosion(self.x + 14 * self.xscale, self.y, 34 / 19, 28 / 4, 15)
			if obj.Arraign1 then
				local arraign = obj.Arraign1:findRectangle(0,0,88888,88888) or obj.Arraign2:findRectangle(0,0,88888,88888)
				if arraign then
					arraign:set("invincible", 0)
					arraign:getData().noInvincible = true
				end
			end
			local bullet = misc.fireExplosion(self.x + 14 * self.xscale, self.y, 34 / 19, 28 / 4, swordDamage, selfData.parent:get("team")):set("damage_fake", swordDamage):set("critical", 1)
			bullet:getData().canDamageArraign = true
			bullet:getData().parent = selfData.parent
			sfx.Boss1Shoot1:play()
			Sound.find("Boss2Impact"):play(3)
			par.VoidPortal:burst("middle", self.x + 90 * self.xscale, self.y, 2)
		end
	end
	if self.subimage >= self.sprite.frames then
		selfData.destroy = true
	elseif selfData.destroy then
		self:destroy()
	end
end)

local preHitCall = function(damager, target)
	if target:getObject() == obj.Arraign2 and damager:getData().canDamageArraign then
		damager:set("damage", 1)
		damager:set("damage_fake", 1)
	end
end

it.TaintedFate:addCallback("use", function(player)
	local sword = objSword:create(player.x, player.y)
	sword:getData().parent = player
	sword.xscale = player.xscale
	Sound.find("Boss1Warp"):play(2)
	tcallback.register("preHit", preHitCall)
end)
callback.register("onPlayerDeath", function(player)
	if player.useItem == it.TaintedFate or player:getData().mergedItems and contains(player:getData().mergedItems, it.TaintedFate)then
		player.useItem = nil
		if net.host then
			it.TaintedFate:getObject():create(player.x, player.y - 6)
		end
	end
end)

local path = "Items/Resources/"

it.Wyvernling = Item.new("Wyvernling")
it.Wyvernling.pickupText = "Gain brief aid in battle." 
it.Wyvernling.sprite = Sprite.load("Wyvernling", path.."Wyvernling.png", 2, 17, 17)
it.Wyvernling.isUseItem = true
it.Wyvernling.useCooldown = 40
itp.legendary:add(it.Wyvernling)
it.Wyvernling.color = "y"
it.Wyvernling:setLog{
	group = "boss",
	description = "A following wyvernling &y&attacks nearby enemies by 200% damage for 4 seconds.",
	story = "No. I am not a babysitter. But..\n.. This little newborn certainly doesn't seem to intend to hurt me...\n\nSo full of surprises.",
	priority = "&b&Field-Found&!&",
	destination = "Some cave,\nBut it keeps\nFollowing me",
	date = "Unknown"
}

if obj.Wyvern then
	NPC.registerBossDrops(obj.Wyvern)
	NPC.addBossItem(obj.Wyvern, it.Wyvernling)
end


objWyvernling = Object.new("Wyvernling")
objWyvernling.sprite = Sprite.load("WyvernlingDisplay", path.."WyvernlingDis.png", 5, 10, 7)
objWyvernling:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.attack = 0
	selfData.rate = 20
	self.spriteSpeed = 0.15
	self:set("persistent", 1)
end)
objWyvernling:addCallback("step", function(self)
	local selfData = self:getData()
	if selfData.parent and selfData.parent:isValid() then
		if selfData.attack > 0 then
			if selfData.target and selfData.target:isValid() then
				self.x = math.approach(self.x, selfData.target.x + selfData.target.xscale * -20, math.min((self.x - selfData.target.x) * 0.05, 4))
				self.y = math.approach(self.y, selfData.target.y - 20, math.min((self.y - selfData.target.y) * 0.05, 4))
				self.xscale = math.sign(self.x + selfData.target.x)
				
				if selfData.attack % selfData.rate == 0 then
					local angle = posToAngle(self.x, self.y, selfData.target.x, selfData.target.y)
					local peeBlast = selfData.parent:fireBullet(self.x + 4 * self.xscale, self.y, angle, 600, 2.5, Sprite.find("WyvernImpact"))
					addBulletTrailParticle(peeBlast, par.WyvernSpit, nil, 18, false)
					sfx.FeralShoot2:play(3.4 + math.random() * 0.7, 0.3)
				end
			--else
			--	local r = 1000
			--	selfData.target = obj.ArtifactButton:findRectangle(selfData.parent.x - r, selfData.parent.y - r, selfData.parent.x + r, selfData.parent.y + r) or obj.BlockDestroy:findRectangle(selfData.parent.x - r, selfData.parent.y - r, selfData.parent.x + r, selfData.parent.y + r) or nearestMatchingOp(selfData.parent, pobj.actors, "team", "~=", selfData.parent:get("team"))
			end
			selfData.attack = selfData.attack - 1
		else
			self.x = math.approach(self.x, selfData.parent.x + selfData.parent.xscale * -10, math.min((self.x - selfData.parent.x) * 0.05, 4))
			self.y = math.approach(self.y, selfData.parent.y - 14, math.min((self.y - selfData.parent.y) * 0.05, 4))
			self.xscale = selfData.parent.xscale
		end
	else
		self:destroy()
	end
end)
objWyvernling:addCallback("destroy", function(self)
	par.Rubble:burst("middle", self.x, self.y, 1)
end)

it.Wyvernling:addCallback("use", function(player, embryo)
	(Sound.find("WyvernRoar") or Sound.find("WormDeath")):play(4 + math.random() * 0.7 , 0.4)
	local wyvern
	for _, object in ipairs(objWyvernling:findAll()) do
		if object:getData().parent == player then
			wyvern = object
			break
		end
	end
	if not wyvern then
		wyvern = objWyvernling:create(player.x, player.y)
		wyvern:getData().parent = player
	end
	
	if embryo then
		wyvern:getData().rate = 10
	else
		wyvern:getData().rate = 20
	end
	wyvern:getData().attack = 480
	
	wyvern:getData().target = nearestMatchingOp(player, pobj.actors, "team", "~=", player:get("team"))
end)

it.Wyvernling:addCallback("drop", function(player)
	for _, object in ipairs(objWyvernling:findAll()) do
		if object:getData().parent == player then
			object:destroy()
			break
		end
	end
end)

it.Wyvernling:addCallback("pickup", function(player)
	local noParent = true
	for _, object in ipairs(objWyvernling:findAll()) do
		if object:getData().parent == player then
			noParent = false
			break
		end
	end
	if noParent then
		local wyvernling = objWyvernling:create(player.x, player.y)
		wyvernling:getData().parent = player
	end
end)

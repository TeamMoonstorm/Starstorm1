-- Shocker Drone

local path = "Actors/Shocker Drone/"

local sprites = {
	item = Sprite.load("ShockDroneItem", path.."Object", 1, 9, 20),
	idle = Sprite.load("ShockDroneIdle", path.."Idle", 4, 6, 10),
	--shoot = Sprite.load("ShockDroneShoot", path.."Shoot", 25, 11, 13),
	idle_broken = Sprite.load("ShockDroneIdleBroken", path.."Idle_broken", 4, 6, 10),
}

obj.ShockDroneItem = Object.base("DroneItem", "Shocker Drone Item")
obj.ShockDroneItem.sprite = sprites.item

obj.ShockDrone = Object.base("Drone", "Shocker Drone")
obj.ShockDrone.sprite = sprites.idle

int.ShockDrone = Interactable.new(obj.ShockDroneItem, "Shocker Drone")
int.ShockDrone.spawnCost = 110

obj.ShockDroneItem:addCallback("create", function(self)
	self:set("child", obj.ShockDrone.id)
	self:set("cost", math.ceil(110 * Difficulty.getScaling()))
	self:set("name", "Shocker Drone")
end)
obj.ShockDrone:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.cooldown = 10
	self:set("child", obj.ShockDroneItem.id)
	self:set("persistent", 1)
	self:set("maxhp", 80 * Difficulty.getScaling("hp"))
	self:set("hp", self:get("maxhp"))
	self:setAnimations(sprites)
	selfData.offTime = 0
end)

obj.ShockDrone:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	local target = Object.findInstance(selfAc.target)
	local parent = Object.findInstance(selfAc.master)
	
	if selfData.offTime > 0 then
		selfAc.state = "Idle"
		selfAc.target = -4
		selfData.offTime = selfData.offTime - 1
	elseif target and target:isValid() and selfAc.state == "chase" then
		local tx = target.x + selfAc.xx
		local ty = target.y - 25 + selfAc.yy + selfAc.yo
		local difx = self.x - tx
		local dify = self.y - ty
		
		self.x = math.approach(self.x, tx, difx * 0.1)
		self.y = math.approach(self.y, ty, dify * 0.1)
		
		if parent and parent:isValid() then
			if selfData.cooldown > 0 then
				selfData.cooldown = selfData.cooldown - 1
			else
				
				local lightning = obj.ChainLightning:create(target.x, target.y)
				lightning:set("parent", self.id)
				lightning:set("damage", math.ceil(selfAc.damage * 2.5))
				lightning:set("bounce", 3)
				lightning:set("team", selfAc.team)
				
				if selfAc.team == "player" then
					self:fireBullet(target.x - 2, target.y, 0, 4, 0.2, nil):set("specific_target", target.id):set("stun", 1)
				end
				selfData.cooldown = 100
				
				if selfAc.mortar > 0 then
					for i = 1, selfAc.mortar do
						obj.EfMissileSmall:create(self.x, self.y):set("parent", self.id):set("damage", selfAc.damage)
					end
				end
			end
			if distance(parent.x, parent.y, self.x, self.y) > 210 then
				selfAc.state = "Idle"
				selfAc.target = -4
				selfData.offTime = 30
			end
		end
	end
end)

callback.register("postLoad", function()
	stg.SkyMeadow.interactables:add(int.ShockDrone)
	stg.AncientValley.interactables:add(int.ShockDrone)
	if stg.UnchartedMountain then stg.UnchartedMountain.interactables:add(int.ShockDrone) end
	if stg.Overgrowth then stg.Overgrowth.interactables:add(int.ShockDrone) end
end)
-- Stunner Drone

local path = "Actors/Stunner Drone/"

local sprites = {
	item = Sprite.load("StunDroneItem", path.."Object", 1, 15, 24),
	idle = Sprite.load("StunDroneIdle", path.."Idle", 2, 10, 10),
	idle_broken = Sprite.load("StunDroneIdleBroken", path.."Idle_broken", 4, 10, 10),
}

obj.StunDroneItem = Object.base("DroneItem", "Stunner Drone Item")
obj.StunDroneItem.sprite = sprites.item

obj.StunDrone = Object.base("Drone", "Stunner Drone")
obj.StunDrone.sprite = sprites.idle

int.StunDrone = Interactable.new(obj.StunDroneItem, "Stunner Drone")
int.StunDrone.spawnCost = 130

obj.StunDroneItem:addCallback("create", function(self)
	self:set("child", obj.StunDrone.id)
	self:set("cost", math.ceil(170 * Difficulty.getScaling()))
	self:set("name", "Stunner Drone")
end)
obj.StunDrone:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.cooldown = 10
	self:set("child", obj.StunDroneItem.id)
	self:set("persistent", 1)
	self:set("maxhp", 140 * Difficulty.getScaling("hp"))
	self:set("hp", self:get("maxhp"))
	self:setAnimations(sprites)
	self.spriteSpeed = 0.15
	selfData.offTime = 0
end)

obj.StunDrone:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	local target = Object.findInstance(selfAc.target)
	local parent = Object.findInstance(selfAc.master)
	
	if selfData.cooldown > 0 then
		selfData.cooldown = selfData.cooldown - 1
		self.spriteSpeed = 0
	else
		self.spriteSpeed = 0.15
	end
	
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
			if selfData.cooldown == 0 and distance(target.x, target.y, self.x, self.y + 25) < 30 then
				
				local lightning = obj.ChainLightning:create(target.x, target.y)
				lightning:set("parent", self.id)
				lightning:set("damage", math.ceil(selfAc.damage * 5))
				lightning:set("bounce", 3)
				lightning:set("team", selfAc.team)
				
				sfx.Lightning:play(0.5 + math.random() * 0.2, 1)
				
				local c = obj.EfCircle:create(self.x, self.y)
				local r = 100
				c:set("radius", r - 20)
				c:set("rate", 20)
				c.alpha = 1.4
				c.blendColor = Color.fromGML(12892302)
				
				selfData.struckEnemies = {}
				selfData.struck = 80
				for _, actor in ipairs(pobj.actors:findAllEllipse(self.x - r, self.y - r, self.x + r, self.y + r)) do
					if actor:get("team") ~= selfAc.team then
						table.insert(selfData.struckEnemies, actor)
						actor:setAlarm(7, 60 * 4)
						actor:applyBuff(buff.snare, 50 * 4)
					end
				end
				
				selfData.cooldown = 60 * 10
				self.subimage = 1
				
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
	if selfData.struck then
		if selfData.struck > 0 then
			selfData.struck = selfData.struck - 1
		else
			selfData.struck = nil
		end
	end
end)

obj.StunDrone:addCallback("draw", function(self)
	local data = self:getData()
	if data.struck then
		--graphics.alpha()
		--graphics.color(Color.fromGML(12892302))
		for _, actor in ipairs(data.struckEnemies) do
			if actor and actor:isValid() then
				drawRodLightning(actor.x, actor.y, self.x, self.y + 10, nil, nil, nil, data.struck / 80)
			end
		end
	end
end)

callback.register("postLoad", function()
	if stg.SlateMines then stg.SlateMines.interactables:add(int.StunDrone) end
	if stg.StrayTarn then stg.StrayTarn.interactables:add(int.StunDrone) end
end)
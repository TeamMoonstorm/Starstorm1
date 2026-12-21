-- Dummy Actor (For PVP)
obj.actorDummy = Object.base("Enemy", "ActorDummy")
obj.actorDummy.sprite = spr.EfBlank

obj.actorDummy:addCallback("create", function(self)
	--print("created", self, self:getData().parent)
	--self.visible = false
	self:getData().isDummy = true
	self.mask = spr.PMask
	self:set("disable_ai", 1)
	self:set("hp", 99999999)
	self:set("maxhp", 99999999)
	local nearestPlayer = obj.P:findNearest(self.x, self.y)
	if nearestPlayer then
		self:set("name", nearestPlayer:get("user_name"))
	end
	self:set("exp_worh", 0)
	self.alpha = -1
end)
obj.actorDummy:addCallback("step", function(self)
	self:set("disable_ai", 1)
	local selfData = self:getData()
	local parent = selfData.parent
	self.alpha = -1
	if parent and parent:isValid() and parent:get("dead") == 0 then
		--if net.online then
		--	self:set("name", parent:get("user_name"))
		--else
		--	self:set("name", parent:get("name"))
		--end
		self:set("maxhp", parent:get("maxhp"))
		--if parent:get("invincible") > 0 then
		self.sprite = parent.sprite
		
		local hpDif = 0
		
		if not selfData.fake then
			
			if selfData.ready then
				if self:get("hp") < selfData.lastHp then
					self:setAlarm(6, 40)
					parent:set("hp", self:get("hp"))
					--selfData.lastHp = parent:get("hp") - hpDif
					--parent:set("hp", self:get("hp"))
				end
				if self:get("hp_regen") then
					self:set("hp", self:get("hp") + self:get("hp_regen")) 
				end
			else
				selfData.ready = true
				selfData.lastHp = parent:get("hp")
				self:set("hp", self:get("maxhp"))
			end
			
			self:set("m_id", parent:get("m_id"))
			self:set("moveRight", parent:get("moveRight"))
			self:set("moveLeft", parent:get("moveLeft"))
			self:set("bunker", parent:get("bunker"))
			self:set("hp_regen", parent:get("hp_regen"))
			self:set("invincible", parent:get("invincible"))
			self:set("activity_type", parent:get("activity_type"))
			self.xscale = parent.xscale
			
			self:set("hp", math.min(self:get("hp"), self:get("maxhp")))
			selfData.lastHp = self:get("hp")
			
			self:set("team", parent:get("team"))
			self.x = parent.x
			self.y = parent.y
		else
			if selfData.initHp and not selfData.noDamage then
				local dif = selfData.initHp - self:get("hp")
				selfData.parent:set("hp", selfData.parent:get("hp") - dif)
				selfData.initHp = selfData.parent:get("hp")
				self:set("hp", selfData.parent:get("hp"))
			end
			self.mask = spr.Pixel
			local difx = self.x - parent.x
			local dify = self.y - parent.y
			self.x = math.approach(self.x, parent.x, difx * 0.25)
			self.y = math.approach(self.y, parent.y, dify * 0.25)
		end
		--else
		--	self:set("team", "enemy")
		--end
		--if changed then
		--end
		if net.online and parent == net.localPlayer then
			self:setAlarm(6, -1)
		end
	else
		selfData.life = 0
		if parent and parent:isValid() and parent:get("dead") then
			self:kill()
		end
	end
	if self:isValid() then
		if selfData.life then
			selfData.life = selfData.life - 1 
		end
		if selfData.fake and self:get("hp") <= 0 or selfData.life and selfData.life <= 0 then
			self:delete()
		end
	end
end)
local onStepCall = function()
	for _, self in ipairs(obj.actorDummy:findAll()) do
		local parent = self:getData().parent
		if parent and parent:isValid() and parent:get("dead") == 0 then
			for _, buff in ipairs(self:getBuffs()) do
				if not parent:hasBuff(buff) then
					parent:applyBuff(buff, 2)
				end
			end
		end
	end
end
callback.register("postSelection", function()
	if global.pvp then
		tcallback.register("onStep", onStepCall)
	end
end)

-- Custom Poison Cloud
obj.poisonCloud = Object.new("PoisonCloud")
obj.poisonCloud.sprite = spr.PartPixel
obj.poisonCloud:addCallback("create", function(self)
	local selfData = self:getData()
	
	selfData.timer = 0
	selfData.life = 210
	selfData.parent = nil
	
	selfData.height = 10
	selfData.width = 39
	selfData.color = Color.fromHex(0x15D860)
	selfData.damage = 1
	selfData.partRate = 1
	selfData.firstStep = true
	self.visible = false
end)
obj.poisonCloud:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	local height = selfData.height
	local width = selfData.width
	if selfData.firstStep or math.chance((height + width) * selfData.partRate) then
		par.Spore:burst("above", self.x + math.random(-width, width), self.y + math.random(-height, height), 1, selfData.color)
	end
	selfData.firstStep = nil
	if selfData.parent and selfData.parent:isValid() then
		if selfData.timer > 0 then
			selfData.timer = selfData.timer - 1
		else
			local proc = DAMAGER_NO_PROC
			if selfData.canProc then proc = nil end
			local explosion = selfData.parent:fireExplosion(self.x, self.y, width / 19, height / 4, selfData.damage, nil, nil, proc)
			explosion:set("damage_fake", explosion:get("damage"))
			if not selfData.canCrit then
				explosion:set("critical", 0)
			end
			selfData.timer = 30
		end
	end
	if selfData.life > 0 then
		selfData.life = selfData.life - 1
	else
		self:destroy()
	end
end)

-- Elevator
local sprElevatorMask = Sprite.load("ElevatorMask", "Gameplay/elevatorMask.png", 1, spr.ElevatorFloor.xorigin, spr.ElevatorFloor.yorigin)

obj.ElevatorEnd = Object.new("ElevatorEnd")

local syncElevator = net.Packet.new("SSElevator", function(player, x, y)
	local elevator = obj.Elevator:findRectangle(x - 10, y - 1000, x + 10, y + 1000)
	
	if elevator and elevator:isValid() then
		local player = net.localPlayer
		if player.x > elevator.x + 800 or player.x < elevator.x - 800 then
			elevator.x = x
			elevator.y = y
		end
	end
end)

obj.ElevatorEnd.sprite = spr.ElevatorFloor
obj.ElevatorEnd:addCallback("create", function(self)
	self.y = self.y - self.sprite.height + self.sprite.yorigin + 1 -- correction for provedit
	self.visible = false
end)

obj.Elevator = Object.new("Elevator")
obj.Elevator.sprite = spr.ElevatorFloor
obj.Elevator.depth = 12
obj.Elevator:addCallback("create", function(self)
	self.y = self.y - self.sprite.height + self.sprite.yorigin + 1 -- magic + 1
	self.mask = sprElevatorMask
	local data = self:getData()
	--local b = obj.BNoSpawn:create(self.x - self.sprite.xorigin, self.y):set("width_box", 18):set("dont_delete", 1)
	--b.xscale = 18
	--data.b = b
	data.sPoint = self.y
	data.timer = 200
	data.down = false
	data.speed = 2
end)
obj.Elevator:addCallback("step", function(self)
	local data = self:getData()
	
	if not data.tPoint then
		local t
		for _, e in ipairs(obj.ElevatorEnd:findAll()) do
			if e.x == self.x then t = e break end
		end
		if t then t = t.y end
		data.tPoint = t or data.sPoint
		if data.tPoint > self.y then 
			data.down = true
		end
	else
		
		--if data.b and data.b:isValid() then
		--	data.b:destroy()
		--end
		--local b = obj.BNoSpawn:create(self.x - self.sprite.xorigin, self.y):set("width_box", 18):set("dont_delete", 1)
		--b.xscale = 18
		--data.b = b
		
		if misc.getTimeStop() == 0 then
			if net.host and global.timer % (60 * 15) == 0 then
				syncElevator:sendAsHost(net.ALL, nil, self.x, self.y)
			end
			if data.timer == 0 then
				local currentPoint
				
				if data.down then
					currentPoint = data.sPoint
				else
					currentPoint = data.tPoint
				end
				
				if self.y == currentPoint then
					if data.down then data.down = false else data.down = true end
					data.timer = 200
				else
					self.y = math.approach(self.y, currentPoint, data.speed)
				end
				
			else
				data.timer = data.timer - 1
			end
		end
		
		local dir = 0
		if data.timer == 0 then
			if data.down then dir = 1 else dir = -1 end
		end
		
		local e = 1
		if data.down then e = 1 + data.speed end
		
		
		for _, actor in ipairs(pobj.actors:findAllRectangle(self.x - 150, self.y - 20, self.x + 150, self.y + 20)) do
			if actor:isClassic() and self:collidesWith(actor, self.x , self.y - e) then
				local actorAc = actor:getAccessor()
				actorAc.pVspeed = 0
				actorAc.free = 0
				actor.y = math.approach(actor.y, actor.y + (dir * data.speed), data.speed)
				
				while actor:collidesWith(self, actor.x, actor.y) do
					actor.y = actor.y - 1
				end
			end
		end
		for _, item in ipairs(pobj.items:findAllRectangle(self.x - 150, self.y - 20, self.x + 150, self.y + 20)) do
			if self:collidesWith(item, self.x , self.y - e) then
				itemAc = item:getAccessor()
				itemAc.pVspeed = 0
				item.y = math.approach(item.y, item.y + (dir * data.speed), data.speed)
				
				while item:collidesWith(self, item.x, item.y) do
					item.y = item.y - 1
				end
			end
		end
		for _, ball in ipairs(obj.EfGrenadeEnemy:findAllRectangle(self.x - 150, self.y - 20, self.x + 150, self.y + 20)) do
			if self:collidesWith(ball, self.x , self.y - e) then
				ballAc = ball:getAccessor()
				ballAc.speed = ballAc.speed * 0.7
				ballAc.direction = ballAc.direction * -1
				ballAc.bounces = ballAc.bounces - 1
				ball.y = math.approach(ball.y, ball.y + (dir * data.speed), data.speed)
				
				while ball:collidesWith(self, ball.x, ball.y) do
					ball.y = ball.y - 1
				end
				
				if ballAc.speed < 2 then
					ball:destroy()
				end
			end
		end
		for _, ball in ipairs(obj.EngiGrenade:findAllRectangle(self.x - 150, self.y - 20, self.x + 150, self.y + 20)) do
			if self:collidesWith(ball, self.x , self.y - e) then
				ballAc = ball:getAccessor()
				ballAc.speed = ballAc.speed * 0.7
				ballAc.direction = ballAc.direction * -1
				ballAc.bounces = ballAc.bounces - 1
				ball.y = math.approach(ball.y, ball.y + (dir * data.speed), data.speed)
				
				while ball:collidesWith(self, ball.x, ball.y) do
					ball.y = ball.y - 4
				end
				
				if ballAc.speed < 0.2 then
					ball:destroy()
				end
			end
		end
		
	end
end)

obj.CorrosiveTrail = Object.new("CorrosiveTrail")
obj.CorrosiveTrail.sprite = Sprite.load("CorrosiveTrail", "Gameplay/corrosiveTrail", 4, 7, 0)
obj.CorrosiveTrail:addCallback("create", function(self)
	self:getData().damage = 5
	self:getData().team = "enemy"
	self:getData().life = 160
	self.subimage = math.random(1, self.sprite.frames)
	self.spriteSpeed = 0
	for i = 1, 100 do
		if Stage.collidesPoint(self.x, self.y) then
			break
		else
			self.y = self.y + 1
			if i == 100 then
				self:destroy()
			end
		end
	end
end)
obj.CorrosiveTrail:addCallback("step", function(self)
	local parent = self:getData().parent
	if self:getData().life > 0 and self:getData().life % 30 == 0 then
		if parent and parent:isValid() and not isa(parent, "PlayerInstance") then
			local expl = parent:fireExplosion(self.x, self.y, 6 / 19, 14 / 9, 0.1, nil, nil, DAMAGER_NO_PROC)
			DOT.addToDamager(expl, DOT_CORROSION, self:getData().damage, 4, "corrosive_elite_trail", false)
		else
			local expl = misc.fireExplosion(self.x, self.y, 6 / 19, 14 / 9, self:getData().damage, self:getData().team)
			DOT.addToDamager(expl, DOT_CORROSION, self:getData().damage, 4, "corrosive_elite_trail", false)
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

obj.AttackMissed = Object.new("AttackMissed")
obj.AttackMissed.sprite = Sprite.load("EfMissed", "Gameplay/missed", 1, 18, 3)
obj.AttackMissed:addCallback("create", function(self)
	self.alpha = 3
end)
obj.AttackMissed:addCallback("step", function(self)
	if self.alpha > 0 then
		self.y = self.y - 0.3
		self.alpha = self.alpha - 0.05
	else
		self:destroy()
	end
end)

obj.Corpse = Object.new("Corpse")
obj.Corpse.sprite = spr.GManDeath
obj.Corpse:addCallback("create", function(self)
	self.spriteSpeed = 0.2
end)
obj.Corpse:addCallback("step", function(self)
	if self.subimage > self.sprite.frames - 1 then
		self.spriteSpeed = 0
	end
end)

obj.VoidWind = Object.new("VoidWind")
obj.VoidWind.sprite = spr.NoSpawn
local windCol = Color.fromHex(0xF32CFF)
obj.VoidWind:addCallback("create", function(self)
	self.alpha = 0
	self.xscale = 5
	self.yscale = 15
	self.x = math.floor(self.x/16) * 16
	self.y = math.floor(self.y/16) * 16
	self:getData().speed = 0.12
end)
obj.VoidWind:addCallback("step", function(self)
	for _, actor in ipairs(pobj.actors:findAllRectangle(self.x, self.y, self.x + self.sprite.width * self.xscale, self.y + self.sprite.height * self.yscale)) do
		if actor:get("pVspeed") then
			actor:set("pVspeed", actor:get("pVspeed") - actor:get("pGravity1") - self:getData().speed)
		end
	end
	if onScreenPos(self.x, self.y + (self.sprite.height * self.yscale * 0.5)) then
		for i = 1, global.quality - 1 do
			par.VoidWind:burst("middle", math.random(self.x, self.x + self.sprite.width * self.xscale), math.random(self.y + 20, self.y + 15 + self.sprite.height * self.yscale), 1)
		end
	end
end)
obj.VoidWind:addCallback("draw", function(self)
	if global.quality == 1 then
		graphics.alpha(0.15)
		graphics.color(windCol)
		graphics.rectangle(self.x, self.y, self.x + self.sprite.width * self.xscale, self.y + self.sprite.height * self.yscale, false)
	end
end)

obj.VoidBarrier = Object.new("VoidBarrier")
obj.VoidBarrier.sprite = spr.NoSpawn
obj.VoidBarrier:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.active = false
	selfData.lastActive = false
	self.alpha = 0
	self.x = math.floor(self.x/16) * 16
	self.y = math.floor(self.y/16) * 16
	selfData.children = {}
end)
obj.VoidBarrier:addCallback("step", function(self)
	local selfData = self:getData()
	if selfData.active ~= selfData.lastActive then
		if selfData.active then
			for i = 0, self.xscale - 1 do
				local child = obj.BNoSpawn:create(self.x + i * 16, self.y)
				--child:set("dont_delete", 0)
				--child.visible = true
				table.insert(selfData.children, child)
			end
			for i = 1, self.yscale - 1 do
				child = obj.BNoSpawn:create(self.x, self.y + i * 16)
				--child:set("dont_delete", 0)
				--child.visible = true
				table.insert(selfData.children, child)
			end
		else
			for _, child in ipairs(selfData.children) do
				if child and child:isValid() then
					child:destroy()
				end
			end
		end
		selfData.lastActive = selfData.active
	end
end)
obj.VoidBarrier:addCallback("draw", function(self)
	local selfData = self:getData()
	if selfData.active then
		graphics.alpha(0.2)
		graphics.color(col.voidPink)
		graphics.rectangle(self.x + math.random(-1, 1), self.y + math.random(-1, 1), self.x + math.random(-1, 1) + self.sprite.width * self.xscale, self.y + math.random(-1, 1) + self.sprite.height * self.yscale, false)
		drawRodLightning(self.x + 8, self.y + 8, self.x - 8 + self.sprite.width * self.xscale, self.y - 8 + self.sprite.height * self.yscale, nil, nil, col.voidPink)
	end
end)

obj.VoidPlatform = Object.new("VoidPlatform")
obj.VoidPlatform.depth = 11
obj.VoidPlatform.sprite = Sprite.load("VoidEndTile", "Stages/Void/VoidEndTile", 3, 0, 0)
local sprPlatformRope = Sprite.load("VoidEndTileRope", "Stages/Void/VoidEndTileRope", 1, 0, 0)
obj.VoidPlatform:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.active = true
	self.x = math.floor(self.x/16) * 16
	self.y = math.floor(self.y/16) * 16
	self.subimage = 1
	self.spriteSpeed = 0
	selfData.width = 2
	selfData.flash = 0
	selfData.rope = 0
end)
obj.VoidPlatform:addCallback("step", function(self)
	local selfData = self:getData()
	if selfData.active and not selfData.children then
		self.visible = true
		selfData.flash = 20
		selfData.children = {}
		for i = 0, selfData.width - 1 do
			table.insert(selfData.children, obj.B:create(self.x + i * 16, self.y))
		end
		if selfData.rope > 0 then
			local rope = obj.Rope:create(self.x + selfData.width * 16 * 0.5, self.y)
			rope.yscale = selfData.rope
			rope:set("height_box", selfData.rope)
			table.insert(selfData.children, rope)
		end
	elseif selfData.children and not selfData.active then
		self.visible = false
		for _, child in ipairs(selfData.children) do
			if child:isValid() then
				child:destroy()
			end
		end
		selfData.children = nil
	end
	if selfData.flash > 0 then
		selfData.flash = selfData.flash - 1
	end
	if selfData.life then
		if selfData.life > 0 then
			selfData.life = selfData.life - 1
			self.alpha = selfData.life / 60
		else
			self:destroy()
		end
	end
end)
obj.VoidPlatform:addCallback("draw", function(self)
	local selfData = self:getData()
	for i = 2, selfData.width do
		local subimg = 2
		if i == selfData.width then subimg = 3 end
		graphics.drawImage{
			image = self.sprite,
			subimage = subimg,
			x = self.x + (i-1) * 16,
			y = self.y,
			alpha = self.alpha
		}
	end
	if selfData.rope > 0 then
		for i = 1, selfData.rope do
			graphics.drawImage{
				image = sprPlatformRope,
				x = self.x + selfData.width * 16 * 0.5,
				y = self.y + (i-1) * 16,
				alpha = self.alpha
			}
		end
	end
	if selfData.flash > 0 then
		local a = selfData.flash / 20
		for i = 1, selfData.width do
			local subimg = 2
			if i == selfData.width then subimg = 3 elseif i == 1 then subimg = 1 end
			graphics.drawImage{
				image = self.sprite,
				subimage = subimg,
				x = self.x + (i-1) * 16,
				y = self.y,
				solidColor = Color.WHITE,
				alpha = a
			}
			if selfData.rope > 0 then
				for i = 1, selfData.rope do
					graphics.drawImage{
						image = sprPlatformRope,
						x = self.x + selfData.width * 16 * 0.5,
						y = self.y + (i-1) * 16,
						solidColor = Color.WHITE,
						alpha = 1
					}
				end
			end
		end
	end
end)
obj.VoidPlatform:addCallback("destroy", function(self)
	local selfData = self:getData()
	if selfData.children then
		for _, child in ipairs(selfData.children) do
			if child:isValid() then
				child:destroy()
			end
		end
	end
end)

obj.VoidWind2 = Object.new("VoidWind2")
obj.VoidWind2.sprite = spr.NoSpawn
obj.VoidWind2:addCallback("create", function(self)
	self.alpha = 0
	self.xscale = 5
	self.yscale = 15
	self.x = math.floor(self.x/16) * 16
	self.y = math.floor(self.y/16) * 16
end)
obj.VoidWind2:addCallback("step", function(self)
	for _, actor in ipairs(pobj.actors:findAllRectangle(self.x, self.y, self.x + self.sprite.width * self.xscale, self.y + self.sprite.height * self.yscale)) do
		local spd = actor:get("pVspeed")
		if spd then
			local newsp = math.approach(spd, 0, (0 - spd) * 0.12)
			actor:set("pVspeed", newsp)
		end
	end
	if onScreenPos(self.x, self.y + (self.sprite.height * self.yscale * 0.5)) then
		for i = 1, global.quality - 1 do
			par.VoidWind2:burst("middle", math.random(self.x, self.x + self.sprite.width * self.xscale), math.random(self.y + 20, self.y + 15 + self.sprite.height * self.yscale), 1)
		end
	end
end)
obj.VoidWind2:addCallback("draw", function(self)
	if global.quality == 1 then
		graphics.alpha(0.15)
		graphics.color(windCol)
		graphics.rectangle(self.x, self.y, self.x + self.sprite.width * self.xscale, self.y + self.sprite.height * self.yscale, false)
	end
end)

obj.VoidEndController = Object.new("VoidEndController")
obj.VoidEndController.sprite = spr.NoSpawn
obj.VoidEndController.depth = -999
obj.VoidEndController:addCallback("create", function(self)
	self:getData().flash = 0
	self.alpha = 0
end)
--local ax, ay = 0,0
local lastCamx, lastCamy = 0,0
obj.VoidEndController:addCallback("step", function(self)
	local data = self:getData()
	if data.started then
		for _, player in ipairs(misc.players) do
			if player.y < 1010 then
				local xx = self.x
				local platform = obj.B:findNearest(self.x, self.y)
				if platform then
					xx = platform.x + platform.xscale * 16 / 2
				end
				player.x = xx
				player.y = self.y
				player:set("ghost_x", xx)
				player:set("ghost_y", self.y)
				player:set("pVspeed", -2)
			end
		end
	else
		local count = 0
		for _, player in ipairs(misc.players) do
			if player.y < 390 then
				if #misc.players > 1 and not net.online then
					for _, player in ipairs(misc.players) do
						player.x = self.x
						player.y = self.y
						player:set("ghost_x", self.x)
						player:set("ghost_y", self.y)
						player:set("pVspeed", -2)
					end
				else
					player.x = self.x
					player.y = self.y
					player:set("ghost_x", self.x)
					player:set("ghost_y", self.y)
					player:set("pVspeed", -2)
				end
				if not net.online or player == net.localPlayer then
					data.flash = 15
				end
			end
			if player.y > 1010 or player:get("dead") == 1 then
				count = count + 1
			end
		end
		if count == #misc.players then
			data.started = true
			lastCamx, lastCamy = self.x - camera.width * 0.5, self.y - camera.height * 0.5
			obj.BossAnim:create(self.x, self.y + 90 + 16)
			
			local slots = obj.ArtifactSlots:find(1)
			if slots then slots.visible = false end
			
			for _, platform in ipairs(obj.VoidPlatform:findAll()) do
				if platform.y < 1200 then
					platform:delete()
				end
			end
		end
	end
	if data.flash > 0 then
		data.flash = data.flash - 1
	end
end)
callback.register("onCameraUpdate", function()
	local c = obj.VoidEndController:find(1)
	if c and c:getData().started then
		local px, py
		if net.online then
			px, py = net.localPlayer.x, net.localPlayer.y
		else
			local ppx, ppy = 0, 0
			local players = 0
			for _, player in ipairs(misc.players) do
				if player:get("dead") == 0 then
					players = players + 1
					ppx = ppx + player.x
					ppy = ppy + player.y
				end
			end
			ppx, ppy = ppx / players, ppy / players
			px, py = ppx, ppy
			if players == 0 then px, py = nil, nil end--stupid
		end
		local newCamx, newCamy = (c.x + (px or c.x)) / 2, (c.y + (py or c.y)) / 2 -- eh
		local camwh, camhh = camera.width * 0.5, camera.height * 0.5
		local sw, sh = 0, 0
		if misc.hud:getAlarm(0) > 0 then
			sw, sh = math.random(-2, 2), math.random(-2, 2)
		end
		camera.x = math.approach(lastCamx, newCamx, (newCamx - camera.x) * 0.2 ) - camwh + sw
		camera.y = math.approach(lastCamy, newCamy, (newCamy - camera.y) * 0.2 ) - camhh + sh
		lastCamx, lastCamy = camera.x + camwh -sw, camera.y + camhh - sh
		--ax,ay = newCamx, newCamy
	end
end)
obj.VoidEndController:addCallback("draw", function(self)
	local data = self:getData()
	local player = misc.players[1]
	if net.online then player = net.localPlayer end
	
	local dis = player.y - 400
	--[[graphics.color(Color.RED)
	graphics.alpha(1)
	graphics.circle(ax, ay, 3, true)
	graphics.color(Color.GREEN)
	graphics.alpha(1)
	graphics.circle(camera.x + camera.width * 0.5, camera.y + camera.height * 0.5, 3, true)]] --debug
	if dis < 300 then
		local d = 1 - (dis / 400)
		graphics.color(Color.WHITE)
		graphics.alpha(d)
		graphics.rectangle(camera.x, camera.y, camera.x + camera.width, camera.y + camera.height, false)
	end
	if data.flash > 0 then
		local f = data.flash / 15
		graphics.color(Color.WHITE)
		graphics.alpha(f)
		graphics.rectangle(camera.x, camera.y, camera.x + camera.width, camera.y + camera.height, false)
	end
end)

obj.VoidEndBack = Object.new("VoidEndBack")
obj.VoidEndBack.sprite = spr.NoSpawn
obj.VoidEndBack.depth = 100
obj.VoidEndBack:addCallback("create", function(self)
	self:getData().flash = 0
	self:getData().flashP = 1
	self.alpha = 0
end)
obj.VoidEndBack:addCallback("step", function(self)
	local data = self:getData()
	local target = 1
	if data.flash > 0 then
		data.flash = data.flash - 1
		target = ((60 - data.flash) / 60)
	end
	if runData.voidWin then
		target = 0
	end
	data.flashP = math.approach(data.flashP, target, 0.2)
	if not runData.voidWin and math.chance(1) and math.chance(9) then
		data.flash = 60
		obj.WhiteFlash:create(0, 0).alpha = 0.5
		table.irandom({Sound.find("StormVoid1"), Sound.find("StormVoid2"), Sound.find("StormVoid3"), Sound.find("StormVoid4")}):play(0.9 + math.random() * 0.2)
	end
end)
obj.VoidEndBack:addCallback("draw", function(self)
	local data = self:getData()
	
	graphics.color(Color.BLACK)
	graphics.alpha(0.72 * data.flashP)
	graphics.rectangle(camera.x, camera.y, camera.x + camera.width, camera.y + camera.height, false)
end)

obj.VoidBody = Object.new("VoidBody")
obj.VoidBody.sprite = spr.NoSpawn
obj.VoidBody.depth = 3
obj.VoidBody:addCallback("create", function(self)
	self:getData().yacc = 0
	self.alpha = 10
end)
obj.VoidBody:addCallback("step", function(self)
	local data = self:getData()
	if self:collidesMap(self.x, self.y) then
		self.y = self.y - 1
	end
	if self:collidesMap(self.x, self.y + 1) then
		self:getData().yacc = 0
	else
		self:getData().yacc = self:getData().yacc + 0.1
		self.y = self.y + self:getData().yacc
	end
	if self.subimage > self.sprite.frames - 1 then
		self.spriteSpeed = 0
		self.subimage = self.sprite.frames
		if self.alpha > 0 then
			self.alpha = self.alpha - 0.02
		else
			self:destroy()
		end
	end
end)


-- VoidHorn

local sprVoidHorn = Sprite.load("VoidHorn", "Interactables/Resources/voidHorn", 1, 16, 23)

obj.VoidHorn = Object.base("MapObject", "VoidHorn")
obj.VoidHorn.sprite = sprVoidHorn
obj.VoidHorn.depth = -1

obj.VoidHorn:addCallback("create", function(self)
	local selfData = self:getData()
	self.spriteSpeed = 0
	self:set("active", 0)
	self:set("myplayer", -4)
	self:set("activator", 3)
	local o = obj.EfOutline:create(0, 0)
	o:set("parent", self.id)
	o:set("rate", 0)
	o.depth = self.depth + 1
	o.blendColor = col.voidPink
	selfData.outline = o
	selfData.life = 300
	
	local f = obj.EfFlash:create(0, 0)
	f:set("parent", self.id)
	f.depth = self.depth - 1
end)

obj.VoidHorn:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	if selfAc.active == 0 then
		if selfData.life % 60 == 0 then
			local c = obj.EfCircle:create(self.x, self.y)
			c.blendColor = col.voidPink
			c:set("radius", 100)
		end
		self.y = self.y + math.sin(global.timer * 0.05) * 0.1
		for _, player in ipairs(obj.P:findAllRectangle(self.x - 20, self.y - 42, self.x + 20, self.y + 30)) do
			selfAc.myplayer = player.id
			
			if player:isValid() and player:control("enter") == input.PRESSED then
				if not net.online or net.localPlayer == player then
					if net.online then
						if net.host then
							syncInteractableActivation:sendAsHost(net.ALL, nil, player:getNetIdentity(), self.x, self.y, self:getObject())
						else
							syncInteractableActivation:sendAsClient(player:getNetIdentity(), self.x, self.y, self:getObject())
						end	
					end
					
					_newInteractables[obj.VoidHorn].activation(self, player)
				end
				break
			end
		end
		if selfData.life > 0 then
			selfData.life = selfData.life - 1
			self.alpha = selfData.life * 0.05
			if selfData.outline and selfData.outline:isValid() then
				selfData.outline.alpha = self.alpha
			end
		else
			self:destroy()
		end
	elseif selfAc.active == 1 then
		local player = obj.P:findNearest(self.x, self.y)
		if net.online then
			if net.host then
				syncInteractableActivation:sendAsHost(net.ALL, nil, player:getNetIdentity(), self.x, self.y, self:getObject())
			else
				syncInteractableActivation:sendAsClient(player:getNetIdentity(), self.x, self.y, self:getObject())
			end	
		end
		_newInteractables[obj.VoidHorn].activation(self, player)
		
	elseif selfAc.active == 2 then
		self.alpha = 1
		local t = obj.VoidGiver:findNearest(self.x, self.y)
		if t and t:isValid() then
			local tx = t.x - 14 * self.xscale
			local ty = t.y - 26
			self.x = math.approach(self.x, tx, (self.x - tx) * 0.1)
			self.y = math.approach(self.y, ty, (self.y - ty) * 0.1) + math.sin(global.timer * 0.05) * 0.2
		end
	end
end)

obj.VoidHorn:addCallback("draw", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	if selfAc.active == 0 then
		if obj.P:findRectangle(self.x - 20, self.y - 30, self.x + 20, self.y + 30) and selfAc.myplayer ~= -4 then
			local player = Object.findInstance(selfAc.myplayer)
			
			local keyStr = "Activate"
			if player and player:isValid() then
				keyStr = input.getControlString("enter", player)
			end
			
			local text = ""
			local pp = not net.online or player == net.localPlayer
			if input.getPlayerGamepad(player) and pp then
				text = "Press ".."'"..keyStr.."'".." to wake the construct"
			else
				text = "Press ".."&y&'"..keyStr.."'&!&".." to wake the construct"
			end
			graphics.color(Color.WHITE)
			graphics.alpha(1)
			graphics.printColor(text, self.x - 78, self.y - 47)
		end
	end
end)

return obj.VoidHorn
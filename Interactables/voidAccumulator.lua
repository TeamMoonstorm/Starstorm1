-- VoidGiver

local sprVoidGiver = Sprite.load("VoidGiver", "Interactables/Resources/voidGiver", 1, 30, 49)

local sVoidAccumulator2 = Sound.load("VoidAccumulator2", "Interactables/Resources/voidAccumulator2")

obj.VoidGiver = Object.base("MapObject", "VoidGiver")
obj.VoidGiver.sprite = sprVoidGiver
obj.VoidGiver.depth = -2

obj.VoidGiver:addCallback("create", function(self)
	local selfData = self:getData()
	self.spriteSpeed = 0
	self:set("active", 0)
	if misc.director and misc.director:isValid() then
		self:set("cost", 0)
	end
	self:set("myplayer", -4)
	self:set("activator", 3)
	selfData.t = 90
	for i = 0, 500 do
		if self:collidesMap(self.x, self.y + i) then
			self.y = self.y + i - 1 
			break
		end
	end
end)

obj.VoidGiver:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	local r = 20
	local horn = obj.VoidHorn:findRectangle(self.x - r, self.y - r, self.x + r, self.y + r)
	
	if selfAc.active == 0 then
		if horn and global.timer % 60 == 0 then
			local c = obj.EfCircle:create(self.x, self.y - 10)
			c.blendColor = col.voidPink
			c:set("radius", 100)
		end
		for _, player in ipairs(obj.P:findAllRectangle(self.x - 14, self.y - 42, self.x + 14, self.y + 2)) do
			selfAc.myplayer = player.id
			
			if player:isValid() and player:control("enter") == input.PRESSED then
				if not net.online or net.localPlayer == player then
					if misc.getGold() >= selfAc.cost and horn then
						
						if net.online then
							if net.host then
								syncInteractableActivation:sendAsHost(net.ALL, nil, player:getNetIdentity(), self.x, self.y, self:getObject())
							else
								syncInteractableActivation:sendAsClient(player:getNetIdentity(), self.x, self.y, self:getObject())
							end	
						end
						
						misc.setGold(misc.getGold() - selfAc.cost)
						
						_newInteractables[obj.VoidGiver].activation(self, player)
					else
						sfx.Error:play()
					end
				end
				break
			end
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
		_newInteractables[obj.VoidGiver].activation(self, player)
		
	elseif selfAc.active == 2 then
		--[[if self.subimage >= 9 then
			self.spriteSpeed = 0
			self.subimage = 9
		end]]
		if selfData.t > 0 then
			local t = obj.VBoss3:find(1)
			if t and t:isValid() then
				if #obj.VoidGiver:findMatching("active", 2) >= 2 then
					t:set("hp", t:get("hp") - t:get("maxhp") / 90 * 0.3)
					if selfData.t == 90 and not sVoidAccumulator2:isPlaying() then
						sVoidAccumulator2:play()
					end
					selfData.t = selfData.t - 1
					t:getData().grow = t:getData().grow - (1 / 90 * 0.25)
					misc.shakeScreen(1)
				end
			end
		else
			selfData.t = 90
			selfAc.active = 0
			for _, g in ipairs(obj.VoidGiver:findMatching("active", 2)) do -- just in case...............
				g:set("active", 0)
				g:getData().t = 90
			end
			for _, h in ipairs(obj.VoidHorn:findAll()) do -- just in case.....................................................
				if h:isValid() then
					par.VoidPower:burst("above", h.x, h.y, 5, col.voidMagenta)
					h:destroy()
				end
			end
		end
	end
end)

obj.VoidGiver:addCallback("draw", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	local r = 20
	local horn = obj.VoidHorn:findRectangle(self.x - r, self.y - r, self.x + r, self.y + r)
	
	if selfAc.active == 0 then
		if horn then
			graphics.alpha(1)
			graphics.color(col.voidPink)
			local rand = math.random(1, 2)
			graphics.circle(self.x, self.y - 17, 3 + rand, false)
		end
		if obj.P:findRectangle(self.x - 13, self.y - 30, self.x + 13, self.y + 2) and selfAc.myplayer ~= -4 and horn then
			local player = Object.findInstance(selfAc.myplayer)
			
			local keyStr = "Activate"
			if player and player:isValid() then
				keyStr = input.getControlString("enter", player)
			end
			
			local costStr = ""
			if selfAc.cost > 0 then
				costStr = " &y&($"..selfAc.cost..")"
			end
			
			local text = ""
			local pp = not net.online or player == net.localPlayer
			if input.getPlayerGamepad(player) and pp then
				text = "Press ".."'"..keyStr.."'".." to activate"..costStr
			else
				text = "Press ".."&y&'"..keyStr.."'&!&".." to activate"..costStr
			end
			graphics.color(Color.WHITE)
			graphics.alpha(1)
			graphics.printColor(text, self.x - 78, self.y - 57)
		end
	else
		local t = obj.VBoss3:find(1)
		if t and t:isValid() then
			graphics.alpha(1)
			graphics.color(col.voidPink)
			local rand = math.random(1, 2)
			graphics.circle(self.x, self.y - 17, 4 + rand, false)
			graphics.line(self.x, self.y - 17, t.x, t.y, 1 + rand)
		end
	end
	
	if selfAc.cost > 0 and selfAc.active == 0 then
		graphics.alpha(0.85 - (math.random(0, 15) * 0.01))
		graphics.color(Color.fromHex(0xEFD27B))
		graphics.print("&y&$"..selfAc.cost, self.x - 3, self.y + 6, graphics.FONT_DAMAGE, graphics.ALIGN_MIDDLE, graphics.ALIGN_TOP)
	end
end)

return obj.VoidGiver
-- Jukebox

obj.JukeBox = Object.base("MapObject", "JukeBox")
obj.JukeBox.sprite = spr.EfBlank
obj.JukeBox.depth = 2

obj.JukeBox:addCallback("create", function(self)
	local selfData = self:getData()
	
	self.spriteSpeed = 0
	self:set("active", 0)
	self:set("myplayer", -4)
	self:set("activator", 3)
	for i = 0, 500 do
		if self:collidesMap(self.x, self.y + i) then
			self.y = self.y + i - 1 
			break
		end
	end
end)

local sCassette = Sound.load("MusicCassette", "Items/Resources/cassette")
local sCassette2 = Sound.load("MusicCassette2", "Items/Resources/cassette2")

obj.JukeBox:addCallback("step", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	if selfAc.active == 0 then
		self.spriteSpeed = 0
		for _, player in ipairs(obj.P:findAllRectangle(self.x - 22, self.y - 42, self.x + 22, self.y + 22)) do
			selfAc.myplayer = player.id
			
			if player:isValid() and player:control("enter") == input.PRESSED and (player:countItem(it.PaulTape) > 0 or player:countItem(it.MysteriousTape) > 0) then
				if not net.online or net.localPlayer == player then
					if net.online then
						if net.host then
							syncInteractableActivation:sendAsHost(net.ALL, nil, player:getNetIdentity(), self.x, self.y, self:getObject())
						else
							syncInteractableActivation:sendAsClient(player:getNetIdentity(), self.x, self.y, self:getObject())
						end	
					end
					
					_newInteractables[obj.JukeBox].activation(self, player)
					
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
		_newInteractables[obj.JukeBox].activation(self, player)
	end
	if selfData.timer then
		if selfData.timer > 0 then
			selfData.timer = selfData.timer - 1
		else
			if obj.P:findRectangle(self.x - 120, self.y - 200, self.x + 122, self.y + 50) then
				if selfData.actType == 1 then
					Sound.setMusic(sCassette)
				else
					Sound.setMusic(sCassette2)
				end
			end
			for _, golem in ipairs(obj.DancingGolem:findAll()) do
				golem.sprite = spr.GolemJump
				local player = obj.P:findNearest(golem.x, golem.y)
				golem.xscale = math.sign(player.x - golem.x + 0.001)
			end
			if selfData.actType == 1 then
				if math.chance(1) then
					local x = math.random(self.x - 100, self.x + 100)
					local y = math.random(self.y - 100, self.y - 10)
					local depth = math.random(1, 20)
					for i = 1, 10 do
						local ef = obj.EfFireworkBurst:create(x, y)
						ef.depth = depth
					end
				end
			else
				if misc.hud and misc.hud:isValid() then
					misc.hud:set("second", -86314040)
					misc.hud:set("boss", 1)
					misc.director:set("boss_id", misc.players[1].id)
					misc.hud:set("boss_text1", misc.players[1]:get("name"))
					misc.hud:set("boss_text2", "???")
				end
			end
		end
	end
end)

obj.JukeBox:addCallback("draw", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	if selfAc.active == 0 then
	
		if obj.P:findRectangle(self.x - 22, self.y - 42, self.x + 22, self.y + 20) and selfAc.myplayer ~= -4 then
			local player = Object.findInstance(selfAc.myplayer)
			
			
			if player and player:isValid() and (player:countItem(it.PaulTape) > 0 or player:countItem(it.MysteriousTape) > 0) then
				local keyStr = input.getControlString("enter", player)
				
				local text = ""
				local pp = not net.online or player == net.localPlayer
				if input.getPlayerGamepad(player) and pp then
					text = "Press ".."'"..keyStr.."'".." to insert the tape"
				else
					text = "Press ".."&y&'"..keyStr.."'&!&".." to insert the tape"
				end
				graphics.color(Color.WHITE)
				graphics.alpha(1)
				graphics.printColor(text, self.x - 72, self.y - 37)
			end
		end
	end
	if selfData.timer == 0 then
		if selfData.actType == 1 then
			graphics.color(Color.WHITE)
			graphics.alpha(1)
			graphics.printColor(fadingStr("THANK YOU FOR PLAYING!", (global.timer * 3) % 255, 0.4), self.x - 72, self.y - 37)
		else
			graphics.color(Color.GRAY)
			graphics.alpha(1)
			graphics.printColor(corruptStr("that wasn't right, that wasn't the truth..\nyou haven't been sincere", 1), self.x - 72, self.y - 37)
		end
	end
end)

rm["6_1_1"]:createInstance(obj.JukeBox, 4238, 2145)

return obj.JukeBox
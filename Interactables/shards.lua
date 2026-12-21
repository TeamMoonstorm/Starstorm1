obj.Shards = Object.new("Shards")
obj.Shards.sprite = Sprite.load("Crystal", "Interactables/Resources/crystal.png", 1, 20, 37)
obj.Shards.depth = 1

obj.Shards:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.tt = 0
	selfData.allpoints = {}
	for i = 1, 10 do
		thesepoints = {}
		for i = 1, 1 do
			local points = {}
			for i = 1, 3 do
				local dir = 1
				if math.chance(50) then dir = -1 end
				table.insert(points, {l = math.random(360), a = math.random(360), s = (math.random(2, 8) * dir)})
			end
			table.insert(thesepoints, points)
		end
		table.insert(selfData.allpoints, thesepoints)
	end
	
	self.spriteSpeed = 0
	self:set("active", 0)
	if misc.director and misc.director:isValid() then
		self:set("cost", 1)
	end
	self:set("myplayer", -4)
	self:set("activator", 3)
	for i = 0, 500 do
		if self:collidesMap(self.x, self.y + i) then
			self.y = self.y + i - 1 
			break
		end
	end
end)
obj.Shards:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	if runData.rolledShard and not selfData.piece then
		selfData.player = nil
		if net.online then
			selfData.player = net.localPlayer
		else
			selfData.player = misc.players[1]
		end
		if selfData.player and selfData.player:isValid() and selfData.player:get("activity") ~= 23 then
			if selfData.timer then
				if selfData.timer > 0 then
					selfData.timer = selfData.timer - 1
				else
					selfData.timer = nil
					selfData.piece = true
				end
			else
				selfData.timer = 100
			end
		end
	end
	if selfAc.active == 0 then
		for _, player in ipairs(obj.P:findAllRectangle(self.x - 14, self.y - 42,self.x + 14, self.y + 2)) do
			selfAc.myplayer = player.id
			
			if player:isValid() and player:control("enter") == input.PRESSED then
				if not net.online or net.localPlayer == player then
					if global.shardCount >= selfAc.cost then
						
						if net.online then
							if net.host then
								syncInteractableActivation:sendAsHost(net.ALL, nil, player:getNetIdentity(), self.x, self.y, self:getObject())
							else
								syncInteractableActivation:sendAsClient(player:getNetIdentity(), self.x, self.y, self:getObject())
							end	
						end
						
						global.shardCount = global.shardCount - selfAc.cost
						save.write("shardCount", global.shardCount)
						
						_newInteractables[self:getObject()].activation(self, player)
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
		_newInteractables[obj.Activator].activation(self, player)
	else
		if selfData.tt > 0 then
			selfData.tt = selfData.tt - 1
		else
			selfAc.active = 0
		end
	end
	if global.quality >=2 then
		par.MagicLines:burst("below", self.x, self.y - 38, 1, col.voidPink)
	end
	if selfData.spawnt then
		if selfData.spawnt > 0 then
			selfData.spawnt = selfData.spawnt - 1
		else
			selfData.spawnt = nil
			
			if net.host then
				par.VoidPortal:burst("middle", self.x, self.y - 50, 20)
				local pool = nil
				if math.chance(20) then
					pool = itp.legendary
				elseif math.chance(70) then
					pool = itp.rare
				else
					pool = itp.uncommon
				end
				if ar.Command.active then
					pool:getCrate():create(self.x, self.y - 25)
				else
					local i = pool:roll()
					if i then
						i:create(self.x, self.y - 50)
					end
				end
			end
		end
	end
end)
obj.Shards:addCallback("draw", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	local px, py
	if selfData.player and selfData.player:isValid() then
		if selfData.timer then
			px = selfData.player.x
			py = selfData.player.y
		end
	end
	
	if obj.P:findRectangle(self.x - 14, self.y - 42, self.x + 14, self.y + 2) and selfAc.myplayer ~= -4 and selfAc.active == 0 then
		local player = Object.findInstance(selfAc.myplayer)
		
		local keyStr = "Activate"
		if player and player:isValid() then
			keyStr = input.getControlString("enter", player)
		end
		
		local costStr = ""
		if selfAc.cost > 0 then
			costStr = " &p&("..selfAc.cost.." Shard)"
		end
		
		local text = ""
		local pp = not net.online or player == net.localPlayer
		if input.getPlayerGamepad(player) and pp then
			text = "Press ".."'"..keyStr.."'".." to materialize a random item"..costStr
		else
			text = "Press ".."&y&'"..keyStr.."'&!&".." to materialize a random item"..costStr
		end
		graphics.color(Color.WHITE)
		graphics.alpha(1)
		graphics.printColor(text, self.x - 114, self.y - 67)
	end
	
	if selfAc.cost > 0 and selfAc.active == 0 then
		graphics.alpha(0.85 - (math.random(0, 15) * 0.01))
		graphics.color(Color.fromHex(0xED7BCC))
		graphics.print(selfAc.cost.." SHARD", self.x - 3, self.y + 6, FONT_DAMAGE2, graphics.ALIGN_MIDDLE, graphics.ALIGN_TOP)
	end
	
	graphics.color(Color.PINK)
	graphics.alpha(0.)
	graphics.circle(self.x , self.y - 37, (global.shardCount * 0.65) + math.random(1, 7) * 0.1, false)
	graphics.circle(self.x , self.y - 37, (global.shardCount * 1.1) + math.random(1, 7) * 0.1, false)
	graphics.color(col.voidPink)
	graphics.alpha(1)
	for ii = 1, global.shardCount do
		local thesepoints = selfData.allpoints[ii]
		if thesepoints then
			for _, points in ipairs(thesepoints) do
				local cpoints = {}
				--if global.shardCount < 6 then
					for i, point in ipairs(points) do
						local dis = math.sin(math.rad(point.l)) * 6--math.random(8, 12)
						local angle = math.rad(point.a + math.random(-8, 8))
						local x, y = math.cos(angle) * dis, math.sin(angle) * dis
						local tt = math.rad(global.timer * (ii * 0.1))
						local ttt = ((ii - 1) * 3)
						local xx, yy = math.cos(tt) * ttt, math.sin(tt) * ttt
						table.insert(cpoints, {x = self.x + x + xx, y = self.y + y + yy - 37})
						point.a = point.a + point.s
						point.l = point.l + point.s
					end
					graphics.color(col.voidPink)
					graphics.triangle(cpoints[1].x, cpoints[1].y, cpoints[2].x, cpoints[2].y, cpoints[3].x, cpoints[3].y, false)
					--graphics.color(col.voidPink)
					graphics.triangle(cpoints[1].x, cpoints[1].y, cpoints[2].x, cpoints[2].y, cpoints[3].x, cpoints[3].y, true)
				--end
				if px and ii == global.shardCount then
					graphics.alpha(selfData.timer / 100)
					graphics.triangle(cpoints[1].x, cpoints[1].y, cpoints[2].x, cpoints[2].y, px, py, false)
				end
			end
		end
	end
end)

local sprVoidCurrency
if global.rormlflag.ss_disable_reskin then
	sprVoidCurrency = Sprite.load("VoidCurrency", "Gameplay/HUD/voidCurrency.png", 1, 19, 5)
else
	sprVoidCurrency = Sprite.load("VoidCurrency", "Gameplay/HUD/voidCurrency2.png", 1, 19, 5)
end

callback.register("onHUDDraw", function()
	if global.showVoidCurrency and misc.hud:get("show_gold") == 1 then
		if not global.rormlflag.ss_disable_reskin then
			local w,h = graphics.getGameResolution()
			local money = math.floor(global.shardCount)
			local xOffset = 41
			local yOffset = 32
			
			graphics.color(Color.fromHex(0x1A1A1A))
			graphics.alpha(0.32)
			graphics.rectangle(xOffset, yOffset, xOffset + graphics.textWidth(tostring(money), graphics.FONT_MONEY) + 1, yOffset + 19)
			graphics.line(xOffset + graphics.textWidth(tostring(money), graphics.FONT_MONEY) + 3.5, yOffset + 1.5, xOffset + graphics.textWidth(tostring(money), graphics.FONT_MONEY) + 3.5, yOffset + 19.5, 1)
			graphics.color(Color.WHITE)
			graphics.alpha(1)
			graphics.print(tostring(money), xOffset + 1, yOffset + 4, graphics.FONT_MONEY)
		end
		
		graphics.drawImage{
			image = sprVoidCurrency,
			x = 30,
			y = 36
		}
	end
end)

return obj.Shards
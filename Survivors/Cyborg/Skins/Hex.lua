-- HEX

local path = "Survivors/Cyborg/Skins/Hex/"

local survivor = Survivor.find("Cyborg", "Starstorm")
local Hex = SurvivorVariant.new(
survivor, 
"Hex",
Sprite.load("HexSelect", path.."Select", 17, 2, 0),
{ 
	idle = Sprite.load("Hex_Idle", path.."idle", 1, 4, 8),
	walk = Sprite.load("Hex_Walk", path.."walk", 4, 5, 10),
	jump = Sprite.load("Hex_Jump", path.."jump", 1, 5, 8),
	climb = Sprite.load("Hex_Climb", path.."climb", 2, 4, 7),
	death = Sprite.load("Hex_Death", path.."death", 15, 10, 12),
	decoy = Sprite.load("Hex_Decoy", path.."decoy", 1, 9, 12),

	shoot1 = Sprite.load("Hex_Shoot1", path.."shoot1", 6, 6, 8),
	shoot2 = Sprite.load("Hex_Shoot2", path.."shoot2", 16, 8, 14),
	shoot3_1 = Sprite.load("Hex_Shoot3", path.."shoot3b", 6, 11, 16),
	shoot4 = Sprite.load("Hex_Shoot4", path.."shoot4", 8, 10, 12),
	shoot5 = Sprite.load("Hex_Shoot5", path.."shoot5", 8, 10, 12),
	
	teleport_1 = Sprite.load("Hex_TeleportA", path.."teleporta", 8, 5, 9),
	teleport_2 = Sprite.load("Hex_TeleportB", path.."teleportb", 4, 5, 9),
	palette = Sprite.load("HexPal", path.."Palette", 1, 0, 0)
},
Color.fromHex(0xE05C97))

SurvivorVariant.setInfoStats(Hex, {{"Strength", 6}, {"Vitality", 2}, {"Toughness", 3}, {"Agility", 7}, {"Difficulty", 5}, {"Collapse", 8}}) 

SurvivorVariant.setDescription(Hex, "The &y&Hex&!& is a mysterious construct of crystal and rock that shifts through time and manipulates its shards to erradicate threats. The Hex is strong but fragile, needing to make the most out of &y&Return&!& and &y&Crystal&!& to evade and destroy.") 

local sExplode = Sound.load("CrystalExplode", path.."crystalExplode")
local skillSprite = Sprite.load("HexSkill1", path.."Skills", 5, 0, 0)
local sprSparks1 = Sprite.load("Hex_Sparks1", path.."sparks1", 4, 11, 8)
local sprMissile = Sprite.load("Hex_Missile", path.."missile", 1, 3, 2)
local sprCrystal = Sprite.load("Hex_Bullet", path.."bullet", 3, 30, 12)
local sprCrystal2 = Sprite.load("Hex_Bullet2", path.."bullet2", 3, 30, 12)
local efColor = Color.fromHex(0xFF97EE)

SurvivorVariant.setLoadoutSkill(Hex, "Crystal", "&b&Dash forward, &y&marking enemies in your path.&!& At the end, &y&launch missiles&!& towards the marked enemies which deal &y&300% damage each.", skillSprite, 2)
SurvivorVariant.setLoadoutSkill(Hex, "Return", "&b&Teleport back&b& to the spot you were in in the previous second.&!& Can be used during other skills.", skillSprite, 3)
SurvivorVariant.setLoadoutSkill(Hex, "Vortex Shards", "Release a shard that deals &y&600% damage&!&. Activate again to split it up to 2 times, &y&dealing up to 600% additional damage.", skillSprite, 4)

Hex.endingQuote = "..and so it left, stars reflecting through its surface."

local buffHex = Buff.new("Hex")
buffHex.sprite = Sprite.load("Hex_Buff", path.."buff", 1, 9, 9)
buffHex:addCallback("start", function(actor)
	local actorAc = actor:getAccessor()
	if actorAc.exp_worth then
		actorAc.exp_worth = actorAc.exp_worth * 1.3
		actor:getData().lastExpHex = actorAc.exp_worth * 0.3
	end
end)
buffHex:addCallback("end", function(actor)
	local actorAc = actor:getAccessor()
	if actor:getData().lastExpHex and actorAc.exp_worth then
		actorAc.exp_worth = actorAc.exp_worth - actor:getData().lastExpHex
		actor:getData().lastExpHex = nil
	end
end)

local objReturn = Object.new("HexReturn")
objReturn:addCallback("create", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	self.spriteSpeed = 0.2
	selfAc.persistent = 1
end)
objReturn:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	if selfData.parent and selfData.parent:isValid() then
		local posList = selfData.parent:getData().prevPositions
		self.x = posList[1][1]
		self.y = posList[1][2]
	else
		self:destroy()
	end
end)

local objMissile = Object.new("HexMissile")
objMissile.sprite = sprMissile
objMissile.depth = 9
objMissile:addCallback("create", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	selfAc.direction = 90
	selfAc.speed = 4
	selfData.timer = 60
	selfData.life = 240
	selfData.team = "player"
	selfData.damage = 2
end)
objMissile:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	local parent = selfData.parent
	
	self.angle = selfAc.direction
	
	par.Poison:burst("middle", self.x, self.y, 1, efColor)
	
	if selfData.life > 0 then
		selfData.life = selfData.life - 1
		selfAc.speed = selfAc.speed - 0.03
		if selfData.timer > 0 then
			selfData.timer = selfData.timer - 1
		else
			if selfData.target and selfData.target:isValid() then
				selfAc.speed = 5
				selfAc.direction = posToAngle(self.x, self.y, selfData.target.x, selfData.target.y)
				if self:collidesWith(selfData.target, self.x, self.y) then
					if parent and parent:isValid() then
						parent:fireExplosion(self.x, self.y, 8/19, 8/4, selfData.damage, sprSparks1)
					end
					self:destroy()
				end
			else
				for _, enemy in ipairs(pobj.actors:findAll()) do
					if enemy:get("team") ~= selfData.team then
						selfData.target = enemy
						break
					end
				end
			end
		end
	else
		self:destroy()
	end
end)
local objCrystal = Object.new("Crystal")
objCrystal.sprite = sprCrystal
objCrystal:addCallback("create", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	selfAc.speed = 1
	selfData.tlist = {}
	selfData.life = 180
	selfData.team = "player"
	selfData.damage = 6
	selfData.scale = 1
	selfData.noSplitTimer = 10
	self.spriteSpeed = 0
end)
objCrystal:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	local parent = selfData.parent
	
	if selfData.scepter then
		par.Hero:burst("middle", self.x, self.y, 1, Color.ORANGE)
	else
		par.Hero:burst("middle", self.x, self.y, 1, efColor)
	end
	
	if selfData.noSplitTimer > 0 then
		selfData.noSplitTimer = selfData.noSplitTimer - 1
	end
	if selfData.life > 0 then
		selfData.life = selfData.life - 1
		selfAc.speed = math.approach(selfAc.speed, 0, 0.001)
		local r = 20
		for _, enemy in ipairs(pobj.actors:findAllEllipse(self.x - r, self.y - r, self.x + r, self.y + r)) do
			if enemy:get("team") ~= selfData.team and not selfData.tlist[enemy] then
				selfData.tlist[enemy] = true
				if selfData.scepter then
					enemy:applyBuff(buffHex, 60 * 3)
				end
				for i = 0, parent:get("sp") do
					local bullet = selfData.parent:fireBullet(enemy.x, enemy.y, enemy:getFacingDirection(), 2, selfData.damage * selfData.scale, sprSparks1):set("specific_target", enemy.id)
					if i ~= 0 then
						bullet:set("climb", i * 8)
					end
				end
			end
		end
		self.alpha = selfData.life * 0.1
	else
		self:destroy()
	end
end)
objCrystal:addCallback("destroy", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	sExplode:play(0.5 + 0.4 * (1 - selfData.scale) + math.random() * 0.1, 0.8 * selfData.scale)
end)

local splitCrystals = function(player)
	for _, crystal in ipairs(objCrystal:findAll()) do
		if crystal:getData().parent == player and crystal:getData().scale > 0.25 and crystal:getData().noSplitTimer == 0 then
			for i = 1, 2 do
				local yy = (i - 1.5) * 34 * crystal:getData().scale
				local c = objCrystal:create(crystal.x, crystal.y + yy)
				c:getData().parent = player
				c:getData().scale = crystal:getData().scale * 0.5
				c:getData().life = crystal:getData().life
				c:getData().damage = crystal:getData().damage * 0.8
				c:getData().scepter = crystal:getData().scepter
				c.xscale = crystal.xscale --* 0.5
				c.yscale = table.irandom({1,-1})
				c:set("direction", crystal:get("direction"))
				local cdir = 15
				if c:getData().scale == 0.25 then cdir = 17 end
				if i == 1 then
					c:set("direction", crystal:get("direction") + cdir * c.xscale)
				else 
					c:set("direction", crystal:get("direction") + cdir * (c.xscale * -1))
				end
				c.angle = c:get("direction")
				if c.xscale == -1 then c.angle = c.angle + 180 end
				c:set("speed", crystal:get("speed") * 2)
				c.subimage = crystal.subimage + 1
				c.sprite = crystal.sprite
				
				local f = obj.EfFlash:create(c.x, c.y)
				f:set("parent", c.id)
				f.depth = c.depth - 1
				f:set("rate", 0.1)
			end
			Sound.find("EyeExplosion", "Starstorm"):play(1.9 + math.random() * 0.2, 0.7)
			crystal:destroy()
		end
	end
end

local syncCrystalSplit
syncCrystalSplit = net.Packet.new("SSHexSplit", function(sender, player)
	if player then
		local playerI = player:resolve()
		splitCrystals(playerI)
	end
end)

onStageEntryCall = function()
	for _, player in ipairs(misc.players) do
		if player:getSurvivor() == cyborg then
			if SurvivorVariant.getActive(player) == Hex then
				local playerData = player:getData()
				playerData.prevPositions = {[1] = {player.x, player.y}}
			end
		end
	end
end


callback.register("onSkinInit", function(player, skin) 
	if skin == Hex then
		local playerData = player:getData()
		player:getModData("Starstorm")._EfColor = Color.fromHex(0xED57B8)
		if Difficulty.getActive() == dif.Drizzle then
			player:survivorSetInitialStats(110, 13, 0.057)
		else
			player:survivorSetInitialStats(60, 13, 0.027)
		end
		player:setSkill(1, "Unmaker", "Fire a gamma cannon for 185% damage.", skillSprite, 1, 30)
		player:setSkill(2, "Crystal", "Dash forward, &y&marking enemies in your path. At the end, launch missiles towards the marked enemies which deal 300% damage each", skillSprite, 2, 5 * 60)
		player:setSkill(3, "Return", "Teleport back to the spot you were in in the previous second.", skillSprite, 3, 6 * 60)
		player:setSkill(4, "Vortex Shards", "Release a shard that deals 600% damage. Activate again to split it up to 2 times, dealing up to 600% additional damage.", skillSprite, 4, 5 * 60)
		playerData.prevPositions = {[1] = {player.x, player.y}}
		local returnPoint = objReturn:create(player.x, player.y)
		returnPoint:getData().parent = player
		returnPoint.sprite = player:getAnimation("teleport_1")
		player:getModData("Starstorm").skin_skill3Override = true
		player:getModData("Starstorm").skin_skill1Override = true
		playerData.markList = {}
		playerData.markListCurrent = {}
		playerData.secondaryCount = 1
	end
end)
survivor:addCallback("scepter", function(player)
	if SurvivorVariant.getActive(player) == Hex then
		player:setSkill(4, "Timethief Shards", "Release a shard that deals 600% damage. Activate again to split it up to 2 times, applies a gold and exp drop-increasing affix.", skillSprite, 5, 5 * 60)
	end
end)

SurvivorVariant.setSkill(Hex, 2, function(player)
	SurvivorVariant.activityState(player, 2, player:getAnimation("shoot2"), 0.2, true, true)
end)
SurvivorVariant.setSkill(Hex, 4, function(player)
	if player:get("scepter") == 0 then
		SurvivorVariant.activityState(player, 4, player:getAnimation("shoot4"), 0.2, true, true)
	else
		SurvivorVariant.activityState(player, 4, player:getAnimation("shoot5"), 0.2, true, true)
	end
end)

survivor:addCallback("useSkill", function(player, skill)
	if SurvivorVariant.getActive(player) == Hex then
		local playerAc = player:getAccessor()
		local playerData = player:getData()
		if playerAc.activity ~= 0 and skill == 3 and playerAc.activity ~= 3 then
			Sound.find("CyborgSkill3B"):play(2 + math.random() * 0.2)
			par.PixelDust:burst("above", player.x, player.y, 10, efColor)
			player.x = playerData.prevPositions[1][1]
			player.y = playerData.prevPositions[1][2]
			playerAc.ghost_x = player.x
			playerAc.ghost_y = player.y
			par.PixelDust:burst("above", player.x, player.y, 10, efColor)
			player:activateSkillCooldown(3)
			if playerAc.activity == 2.01 then
				playerData.doneSecondary = false
				playerData.markListCurrent = {}
				player.subimage = 1
				playerData.secondaryCount = playerData.secondaryCount + 1
			end
		end
	end
end)
survivor:addCallback("onSkill", function(player, skill, relevantFrame)
	if SurvivorVariant.getActive(player) == Hex then
		local playerAc = player:getAccessor()
		local playerData = player:getData()
		if skill == 1 then
			if relevantFrame == 1 then
				playerData.secondaryCount = 1
				Sound.find("CyborgShoot1"):play(1 + math.random() * 0.2,0.6)
				if player:survivorFireHeavenCracker(1.3) == nil then
					for i = 0, playerAc.sp do
						local bullet = player:fireBullet(player.x, player.y - 3, player:getFacingDirection(), 500, 1.85, sprSparks1)
						if i ~= 0 then
							bullet:set("climb", i * 8)
						end
					end
				end
			end
		elseif skill == 2.01 then
			if relevantFrame == 1 then
				Sound.find("TemplarShoot2", "Starstorm"):play(0.5 + math.random() * 0.1)
				playerData.doneSecondary = false
				playerData.markListCurrent = {}
			end
			if player.subimage >= 5 and player.subimage <= 11 then
				if playerAc.invincible < 5 then
					playerAc.invincible = 5
				end
				playerAc.pHspeed = player.xscale * playerAc.pHmax * 3
				local r = 5
				for _, enemy in ipairs(pobj.actors:findAllRectangle(player.x - r, player.y - r, player.x + r, player.y + r)) do
					if enemy:get("team") ~= playerAc.team then
						if not playerData.markListCurrent[enemy] then
							playerData.markListCurrent[enemy] = true
							playerData.markList[enemy] = (playerData.markList[enemy] or 0) + 1
						end
					end
				end
			end
			if player.subimage >= 14 and not playerData.doneSecondary then
				playerData.doneSecondary = true
				Sound.find("GalvanicCore", "Starstorm"):play(0.9 + math.random() * 0.1)
				for enemy, count in pairs(playerData.markList) do
					if enemy and enemy:isValid() then
						for i = 1, count * (1 + playerAc.sp) do
							local m = objMissile:create(player.x, player.y + i * 2)
							m:getData().team = playerAc.team
							m:getData().parent = player
							m:getData().damage = 3
							m:getData().target = enemy
							m:getData().timer = m:getData().timer + i * 4
						end
					end
				end
				playerData.markList = {}
			end
		elseif skill == 3 then
			playerAc.invincible = 3
			
			if relevantFrame == 1 then
				Sound.find("CyborgSkill3B"):play(2 + math.random() * 0.2)
			elseif relevantFrame > 1 then
				--par.CyborgTele:burst("middle", player.x + math.random(-2,2), player.y + math.random(-1,4), 1)
			end
			if relevantFrame == 5 then
				par.PixelDust:burst("above", player.x, player.y, 10, efColor)
				player.x = playerData.prevPositions[1][1]
				player.y = playerData.prevPositions[1][2]
				playerAc.ghost_x = player.x
				playerAc.ghost_y = player.y
				par.PixelDust:burst("above", player.x, player.y, 10, efColor)
			end
		elseif skill == 4.01 then
			if relevantFrame == 1 then
				Sound.find("EyeCharge", "Starstorm"):play(1.3 + math.random() * 0.1, 0.5)
			elseif relevantFrame == 4 then
				Sound.find("VoidShards", "Starstorm"):play(0.7 + math.random() * 0.1)
				local c = objCrystal:create(player.x + 10 * player.xscale, player.y - 4)
				c:getData().parent = player
				c:getData().scale = 1
				c:getData().scepter = playerAc.scepter > 0
				c:set("direction", player:getFacingDirection())
				c.xscale = player.xscale
				if playerAc.scepter > 0 then
					c.sprite = sprCrystal2
				end
				
				local f = obj.EfFlash:create(c.x, c.y)
				f:set("parent", c.id)
				f.depth = c.depth - 1
				f:set("rate", 0.1)
			end
			
		end
	end
end)

survivor:addCallback("step", function(player)
	if SurvivorVariant.getActive(player) == Hex then
		local playerData = player:getData()
		local playerAc = player:getAccessor()

		table.insert(playerData.prevPositions, {player.x, player.y})
		if #playerData.prevPositions == 61 then
			table.remove(playerData.prevPositions, 1)
		end
		
		if not net.online or net.localPlayer == player then
			
			if playerAc.v_skill == 1 and not playerData.vUsed then
				playerData.vUsed = true
				splitCrystals(player)
				if net.online then
					if net.host then
						syncCrystalSplit:sendAsHost(net.ALL, nil, player:getNetIdentity())
					else
						syncCrystalSplit:sendAsClient(player:getNetIdentity())
					end	
				end
			elseif playerAc.v_skill == 0 and playerData.vUsed then
				playerData.vUsed = nil
			end
		end
	end
end)

survivor:addCallback("draw", function(player)
	if SurvivorVariant.getActive(player) == Hex then
		local playerData = player:getData()
		
		graphics.color(efColor)
		graphics.alpha(1)
		for enemy, count in pairs(playerData.markList) do
			for i = 1, count do
				if enemy and enemy:isValid() then
					local ii = i * 10
					graphics.triangle(enemy.x, enemy.y - ii, enemy.x - 6, enemy.y - 10 - ii, enemy.x + 6, enemy.y - 10 - ii, true)
				end
			end
		end
	end
end)

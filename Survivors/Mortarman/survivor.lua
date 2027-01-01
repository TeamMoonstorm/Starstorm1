local path = "Survivors/Mortarman/"

local Mortarman = Survivor.new("Artillerist")

if not global.aprilFools and not global.rormlflag.ss_test then
	Mortarman.disabled = true
end

-- Sounds
local sMortarmanShoot2 = Sound.load("MortarmanShoot2", path.."reload")
local sMortarmanShoot4 = Sound.load("MortarmanShoot4", path.."special")

local idleSprite = Sprite.load("Mortarman_Idle", path.."idle", 1, 6, 10)
local shoot2Sprite = Sprite.load("Mortarman_Shoot2", path.."shoot2", 5, 6, 10)

-- Table sprites
local sprites = {
	idle = idleSprite,
	idle_1 = idleSprite,
	idle_2 = Sprite.load("Mortarman_Idle2", path.."idle2", 1, 6, 10),
	walk = Sprite.load("Mortarman_Walk", path.."walk", 8, 8, 10),
	jump = Sprite.load("Mortarman_Jump", path.."jump", 1, 6, 10),
	climb = Sprite.load("Mortarman_Climb", path.."climb", 2, 5, 9),
	death = Sprite.load("Mortarman_Death", path.."death", 8, 8, 12),
	decoy = sprite,
	
	shoot1 = Sprite.load("Mortarman_Shoot1", path.."shoot1", 6, 12, 22),
	shoot2 = shoot2Sprite,
	shoot2_1 = shoot2Sprite,
	shoot2_2 = Sprite.load("Mortarman_Shoot2_2", path.."shoot2_2", 5, 6, 10),
	shoot3 = Sprite.load("Mortarman_Shoot3", path.."shoot3", 4, 6, 12),
	bar = Sprite.load("Mortarman_Bar", path.."bar", 1, 4, 6),
	
	mortar = Sprite.load("Mortarman_Mortar", path.."Mortar", 2, 2, 3),
	palette = Sprite.load("MortarmanPal", path.."Palette", 1, 0, 0)
}
EliteType.registerPalette(sprites.palette, obj.P)

-- Skill sprites
local sprSkills = Sprite.load("Mortarman_Skills", path.."skills", 8, 0, 0)
local sprSkillsLoadout = Sprite.load("Mortarman_SkillsLoadout", path.."skillsLoadout", 4, 0, 0)
local sprSkills2 = Sprite.load("Mortarman_Skills2", path.."skillsCount", 9, 0, 0)

-- Selection sprite
Mortarman.loadoutSprite = Sprite.load("Mortarman_Select", path.."select", 4, 2, 0)

-- Selection description
Mortarman:setLoadoutInfo(
[[The &y&Artillerist&!& is a mid-long ranged mortar wielding soldier focused
on dealing damage at the widest coverage, no enemy is too big to fight.
&y&Low Launch&!& yourself to distance yourself from threats and &y&Load&!&
up to 8 missiles and blast enemies away from afar with &y&Tracking Munition.]], sprSkillsLoadout)

if global.aprilFools then
	Mortarman.displayName = "Bombardier"
Mortarman:setLoadoutInfo(
[[The &y&Bombardier&!& is a mid-long ranged mortar wielding soldier focused
on dealing damage at the widest coverage, no enemy is too big to fight.
&y&Load&!& up to 8 missiles and blast enemies away from afar with
&y&Tracking Munition&!&, and &y&Low Launch&!& yourself to distance yourself
from threats.]], sprSkillsLoadout)
end

-- Skill descriptions

Mortarman:setLoadoutSkill(1, "Salvo",
[[Fire all loaded mortar bombs for &y&270% damage each.]])

Mortarman:setLoadoutSkill(2, "Load",
[[Load an &y&extra shell&!& onto the mortar.
&y&Hold for the duration of the cooldown&!& to quickly load &y&all shells.]])

Mortarman:setLoadoutSkill(3, "Low Launch",
[[Launch a mortar bomb below you that &b&knocks all characters back&!&.
&y&Deals 200% damage.]])

Mortarman:setLoadoutSkill(4, "Tracking Munition",
[[For 4 seconds, launched mortar bombs &y&seek enemies.]])

-- Color of highlights during selection
Mortarman.loadoutColor = Color.fromHex(0xA06EC8)

-- Misc. menus sprite
Mortarman.idleSprite = sprites.idle

-- Main menu sprite
Mortarman.titleSprite = sprites.walk

-- Endquote
Mortarman.endingQuote = "..and so he left, permeated in shrapnel."

Mortarman:addCallback("init", function(player)
	local playerAc = player:getAccessor()
	local playerData = player:getData()
	
	playerAc.mortarPellets = 0
	
	playerData.holdingX = false
	playerData.xSpeedMult = 0
	playerData.homingMortars = 0
	
	player:setAnimations(sprites)
	
	if Difficulty.getActive() == dif.Drizzle then
		player:survivorSetInitialStats(150, 13, 0.038)
	else
		player:survivorSetInitialStats(100, 13, 0.008)
	end
	
	player:setSkill(1, "Salvo", "Fire all loaded mortar bombs for 270% damage each.",
	sprSkills, 1, 60)
	
	player:setSkill(2, "Load", "Load an extra shell onto the mortar. Hold for the duration of the cooldown to quickly load all shells.",
	sprSkills, 2, 2 * 60)
		
	player:setSkill(3, "Low Launch", "Launch a mortar bomb below you that knocks all characters back. Deals 200% damage.",
	sprSkills, 5, 3 * 60)
		
	player:setSkill(4, "Tracking Munition", "For 4 seconds, launched mortar bombs seek enemies.",
	sprSkills, 6, 8 * 60)
end)

-- Called when the player levels up
Mortarman:addCallback("levelUp", function(player)
	player:survivorLevelUpStats(24, 4.5, 0.0012, 2)
end)

-- Called when the player picks up the Ancient Scepter
Mortarman:addCallback("scepter", function(player)
	player:setSkill(4,
		"AtG Munition",
		"For 4 seconds, fired mortars seek enemies directly, ignoring all ground.",
		sprSkills, 7,
		8 * 60
	)
end)

-- Skills
Mortarman:addCallback("useSkill", function(player, skill)
	local playerAc = player:getAccessor()
	local playerData = player:getData()
	if player:get("activity") == 0 then
		local cd = true
		
		if skill == 1 then
			-- Z skill
			player:survivorActivityState(1, player:getAnimation("shoot1"), 0.25, true, true)
			if not playerData.skin_skill2Override then
				if playerData.homingMortars > 0 then
					player:setSkillIcon(2, sprSkills, 4)
				else
					player:setSkillIcon(2, sprSkills, 2)
				end
			end
		elseif skill == 2 then
			-- X skill
			if playerAc.mortarPellets < 7 then
				player:survivorActivityState(2, player:getAnimation("shoot2"), 0.25, true, true)
				playerData.holdingX = true
				player:setAnimation("idle", player:getAnimation("idle_2"))
				player:setAnimation("shoot2", player:getAnimation("shoot2_2"))
			else
				cd = false
			end
		elseif skill == 3 then
			-- C skill
			player:survivorActivityState(3, player:getAnimation("shoot3"), 0.25, false, false)
		elseif skill == 4 then
			-- V skill
			sMortarmanShoot4:play(0.9 + math.random() * 0.2)
			playerData.homingMortars = 240
			
			if playerAc.mortarPellets >= 7 then
				player:setSkillIcon(2, sprSkills, 8)
			else
				player:setSkillIcon(2, sprSkills, 4)
			end
			player:setSkillIcon(1, sprSkills, 3)
			--if playerAc.scepter > 0 then
				--player:survivorActivityState(4, player:getAnimation("shoot5"), 0.25, true, false)
			--else
				--player:survivorActivityState(4, player:getAnimation("shoot4"), 0.25, true, false)
			--end
		end
		if cd then
			player:activateSkillCooldown(skill)
		end
	end
end)

local objMortar = Object.new("Mortar")
objMortar.sprite = spr.EfMortar
local sprMortarMask = Sprite.load("Mortarman_MortarMask", path.."MortarMask", 1, 2, 3)
objMortar:addCallback("create", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	self.spriteSpeed = 0
	self.mask = sprMortarMask
	
	selfData.scepter = false
	selfData.vspeed = 0
	selfData.direction = 0
	selfData.speed = 4
	selfData.team = "player"
	selfData.life = 0
	selfData.maxLife = 400
	selfData.sideTolerance = 25
	
	selfData.faceDirection = 1
end)
objMortar:addCallback("step", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	if global.quality > 1 then
		if selfData.homing then
			par.Smoke4:burst("middle", self.x, self.y, 1)
		else
			par.Smoke2:burst("middle", self.x, self.y, 1)
		end
	end
	
	selfData.life = selfData.life + 1
	
	local pCollisionEnabled = false
	
	if selfData.sideTolerance < 100 then
		selfData.sideTolerance = selfData.sideTolerance + 1
	end
	
	if selfData.homing then
		selfData.vspeed = 0
		if selfData.life > 3 then
			local turnSpeed = 0.06
			local target = nil
			
			if selfData.scepter then
				turnSpeed = 0.2
				selfData.speed = selfData.speed - 0.005
			end
			
			if selfData.push and selfData.life > 10 then
				target = selfData.parent
				turnSpeed = 0.1052
				pCollisionEnabled = true
				selfData.speed = selfData.speed - 0.02 --aaaaa cringe
			elseif not selfData.push then
				for _, instance2 in ipairs(pobj.actors:findAll()) do
					if instance2:get("team") ~= selfData.team then
						if selfData.faceDirection > 0 and instance2.x > self.x - selfData.sideTolerance or selfData.faceDirection < 0 and instance2.x < self.x + selfData.sideTolerance then
							local dis = distance(self.x, self.y, instance2.x, instance2.y)
							if not target or dis < target.dis then
								target = {inst = instance2, dis = dis}
							end
						end
					end
				end
				if target then
					target = target.inst
				end
			end
			if target and target:isValid() then
				selfData.direction = selfData.direction + (angleDif(selfData.direction, posToAngle(self.x, target.y, target.x, self.y)) * -turnSpeed)
			end
		end
		selfData.speed = selfData.speed + 0.025
	else
		selfData.vspeed = selfData.vspeed + 0.1
		selfData.speed = selfData.speed - 0.05
	end
	
	local radAngle = math.rad(selfData.direction)
	local xx = math.cos(radAngle) * selfData.speed
	local yy =  math.sin(radAngle) * selfData.speed
	self.x = self.x + xx
	self.y = math.max(self.y + yy + selfData.vspeed, -200)
	
	local collidesEnemy = false
	for _, actor in ipairs(pobj.actors:findAllRectangle(self.x - 10, self.y - 10, self.x + 10, self.y + 10)) do
		if actor:get("team") ~= selfData.team and self:collidesWith(actor, self.x, self.y) then
			collidesEnemy = true
			break
		end
	end
	
	self.angle = posToAngle(self.x, self.y, self.x + xx, self.y + yy + selfData.vspeed)
	
	if self:collidesMap(self.x, self.y) and not selfData.scepter or collidesEnemy or pCollisionEnabled and selfData.parent and selfData.parent:isValid() and self:collidesWith(selfData.parent, self.x, self.y) then
		self:destroy()
	elseif selfData.life > selfData.maxLife then
		self:delete()
	end
end)
objMortar:addCallback("destroy", function(self)
	local selfData = self:getData()
	local selfAc = self:getAccessor()
	
	if selfData.push then
		local range = 28
		for _, actor in ipairs(pobj.actors:findAllEllipse(self.x - range, self.y - range, self.x + range, self.y + range)) do
			if actor:isClassic() then
				--local angle = posToAngle(self.x, self.y, actor.x, actor.y)
				local xx = math.sign(actor.x - self.x)
				local yy = math.sign(actor.y - self.y)
				actor:getData().xAccel = 4 * xx
				actor:set("pVspeed", 4 * yy)
			end
		end
		if selfData.parent and selfData.parent:isValid() then
			selfData.parent:fireExplosion(self.x, self.y, 26 / 9, 18 / 4, 2, spr.EfExplosive)
		end
		
		sfx.GiantJellyExplosion:play()
	else
		if selfData.parent and selfData.parent:isValid() then
			selfData.parent:fireExplosion(self.x, self.y, 26 / 9, 18 / 4, 2.7, spr.EfExplosive)
		end
		sfx.GiantJellyExplosion:play(1.4)
	end
	
end)

Mortarman:addCallback("onSkill", function(player, skill, relevantFrame)
	local playerAc = player:getAccessor()
	local playerData = player:getData()
	
	if skill == 1 and not player:getData().skin_skill1Override then
		-- Mortar
		if relevantFrame == 1 then
			sfx.RiotGrenade:play(1.2)
			if playerData.homingMortars > 0 then
				sfx.MissileLaunch:play(0.8, 0.6)
			end
			local noEnemies = #pobj.actors:findAllRectangle(player.x - 500, 0, player.x + 500, player.y + 1000) <= #misc.players
			for ii = 0, playerAc.sp do
				for i = 0, playerAc.mortarPellets do
					local angle = 45 + (ii * 2) + (i * 4) - playerAc.mortarPellets * 4
					local speed = 4.4 + math.abs(playerAc.pHspeed) + (i * 0.4) - playerAc.mortarPellets * 0.1
					local mortar = objMortar:create(player.x + player.xscale * 2, player.y - 2)
					mortar.sprite = player:getAnimation("mortar")
					mortar:getData().direction = player:getFacingDirection() + angle * player.xscale * -1
					mortar:getData().speed = speed
					mortar:getData().team = playerAc.team
					mortar:getData().parent = player
					if playerData.homingMortars > 0 then
						mortar.subimage = 2
						mortar:getData().scepter = playerAc.scepter
						mortar:getData().homing = true
						mortar:getData().speed = speed - 1
						--if noEnemies then
						--	mortar:getData().direction = 270 + (i * 0.4) - playerAc.mortarPellets * 0.1
						--	mortar:getData().maxLife = 1200
						--else
							mortar:getData().faceDirection = player.xscale
						--end
						
						mortar:getData().scepter = playerAc.scepter > 0
					end
				end
			end
			playerAc.mortarPellets = 0
		end
		
	elseif skill == 2 and not player:getData().skin_skill2Override then
		-- Overcharge
		if relevantFrame == 1 then
			if playerData.holdingX then
				player:setAlarm(3, math.max(player:getAlarm(3) - playerData.xSpeedMult * 120, 10))
				playerData.xSpeedMult = playerData.xSpeedMult + 1
			end
		elseif relevantFrame == 2 and playerAc.mortarPellets < 7 then
			sMortarmanShoot2:play(0.9 + math.random() * 0.2, 0.9)
			playerAc.mortarPellets = playerAc.mortarPellets + 1
			if playerAc.mortarPellets >= 7 then
				player:setSkillIcon(2, sprSkills, 8)
			end
		elseif relevantFrame == 4 then
			if playerData.holdingX then
				if #obj.CustomBar:findMatching("parent", player.id) == 0 and playerData.xSpeedMult == 1 then
					local bar = obj.CustomBar:create(player.x, player.y)
					bar:set("parent", player.id)
					bar:set("maxtime", player:getAlarm(3))
					bar:set("time", player:getAlarm(3))
					bar:set("barColor", Color.fromHex(0xE8C7AE).gml)
					bar:set("charge", 1)
					bar.sprite = player:getAnimation("bar")
					playerData.bar = bar
				end
			end
		end
		
	elseif skill == 3 and not player:getData().skin_skill3Override then
        -- Launch
		if relevantFrame == 1 then
			sfx.RiotGrenade:play(1)
			for i = 0, playerAc.sp do
				local mortar = objMortar:create(player.x, player.y + 1)
				mortar.sprite = player:getAnimation("mortar")
				mortar:getData().direction = player:getFacingDirection() + (2 * i) + 55 * player.xscale
				mortar:getData().push = true
				mortar:getData().team = playerAc.team
				mortar:getData().parent = player
				if playerData.homingMortars > 0 then
					mortar:getData().homing = true
					
					--mortar:getData().scepter = playerAc.scepter > 0
				end
			end
		end
	end
end)

Mortarman:addCallback("step", function(player)
	local playerData = player:getData()
	
	if playerData.holdingX and (not player:get("swiftSkateboard") or player:get("swiftSkateboard") == 0) then
		player:set("moveLeft", 0)
		player:set("moveRight", 0)
	end
	if syncControlRelease(player, "ability2") or (player:get("activity") ~= 0 and player:get("activity") ~= 2) then
		playerData.holdingX = false
		playerData.xSpeedMult = 0
		player:setAnimation("idle", player:getAnimation("idle_1"))
		player:setAnimation("shoot2", player:getAnimation("shoot2_1"))
		if playerData.bar and playerData.bar:isValid() then
			playerData.bar:destroy()
		end
	end
	
	if playerData.homingMortars > 0 then
		playerData.homingMortars = playerData.homingMortars - 1
		if playerData.homingMortars == 0 then
			if player:get("mortarPellets") >= 7 then
				player:setSkillIcon(2, sprSkills, 8)
			else
				player:setSkillIcon(2, sprSkills, 2)
				player:setSkillIcon(1, sprSkills, 1)
			end
		end
	end
end)

local onPlayerHUDDrawCall = function(player, x, y)
	if player:getSurvivor() == Mortarman and not player:getData().skin_skill1Override then
		local bullets = player:get("mortarPellets")
		
		graphics.drawImage{
			image = sprSkills2,
			subimage = bullets + 1,
			y = y - 11,
			x = x
		}
	end
end

Mortarman:addCallback("init", function(player)
	tcallback.register("onPlayerHUDDraw", onPlayerHUDDrawCall)
end)

sur.Mortarman = Mortarman

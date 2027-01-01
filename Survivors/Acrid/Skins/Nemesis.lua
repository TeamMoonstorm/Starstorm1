-- NEMESIS ACRID

local path = "Survivors/Acrid/Skins/Nemesis/"

local survivor = sur.Acrid
local sprSelect = Sprite.load("NemesisAcridSelect", path.."Select", 15, 2, 0)
local NemesisAcrid = SurvivorVariant.new(survivor, "Nemesis Acrid", sprSelect, {
	idle = Sprite.find("NemesisAcridIdle"),
	walk = Sprite.find("NemesisAcridWalk"),
	jump = Sprite.find("NemesisAcridJump"),
	climb = Sprite.find("NemesisAcridClimb"),
	death = Sprite.find("NemesisAcridDeath"),
	decoy = Sprite.load("NemesisAcridDecoy", path.."Decoy", 1, 9, 18),
	
	shoot1_1 = Sprite.find("NemesisAcridShoot1A"),
	shoot1_2 = Sprite.find("NemesisAcridShoot1B"),
	shoot2 = Sprite.find("NemesisAcridShoot2"),
	shoot4 = Sprite.find("NemesisAcridShoot4"),
	shoot5 = Sprite.load("NemesisAcridShoot5", path.."Shoot5", 5, 18, 15),
	palette = Sprite.load("NemesisAcridPal", path.."Palette", 1, 0, 0)
}, Color.fromHex(0xFFAA3D))
SurvivorVariant.setInfoStats(NemesisAcrid, {{"Strength", 9}, {"Vitality", 3}, {"Toughness", 1}, {"Agility", 2}, {"Difficulty", 6}, {"Irritability", 9}})
SurvivorVariant.setDescription(NemesisAcrid, "&y&Nemesis Acrid&!& is a creature born from the depths of a contaminated sea, captured just to be freed by unlikely circumstances.")

local sprSkills = Sprite.load("NemesisAcridSkill", path.."Skills", 4, 0, 0)
local sShoot2 = Sound.find("NemesisAcridShoot2")
local sShoot4 = Sound.find("NemesisAcridShoot4")

SurvivorVariant.setLoadoutSkill(NemesisAcrid, "Jailbreak", "Become furious, temporarily &r&reducing movement speed by 40% and attack speed by 50%&!&,  while &y&while increasing damage dealt by 50%.", sprSkills)
SurvivorVariant.setLoadoutSkill(NemesisAcrid, "Contagion Sludge", "Produce a pool of sludge. All enemies on it share &y&50% damage taken.", sprSkills, 2)
SurvivorVariant.setLoadoutSkill(NemesisAcrid, "Radioactive Sputum", "Spit radioactive saliva that sticks to an enemy dealing &y&100% damage per second&!& for &y&15 seconds.", sprSkills, 3)

NemesisAcrid.endingQuote = "..and so it left, once again in perpetual solitude."

callback.register("onSkinInit", function(player, skin)
	if skin == NemesisAcrid then
		if Difficulty.getActive() == dif.Drizzle then
			player:survivorSetInitialStats(155, 12, 0.048)
		else
			player:survivorSetInitialStats(105, 12, 0.018)
		end
		player:setSkill(2,
		"Jailbreak",
		"Become furious, temporarily reducing movement speed by 40% and attack speed by 50%, while increasing damage dealt by 50%.",
		sprSkills, 1, 60 * 6)
		player:setSkill(3,
		"Contagion Sludge",
		"Produce a pool of sludge. All enemies on it share 50% damage taken non-lethally.",
		sprSkills, 2, 60 * 10)
		player:setSkill(4,
		"Radioactive Sputum",
		"Spit radioactive saliva that sticks to an enemy dealing 100% damage per second for 15 seconds.",
		sprSkills, 3, 60 * 10)
	end
end)

survivor:addCallback("scepter", function(player)
	if SurvivorVariant.getActive(player) == NemesisAcrid then
		player:setSkill(4,
		"Decay Matter",
		"Spit corrosive saliva that sticks to an enemy dealing 250% damage per second for 10 seconds.",
		sprSkills, 4, 60 * 10)
	end
end)

survivor:addCallback("levelUp", function(player)
	if SurvivorVariant.getActive(player) == NemesisAcrid then
		player:survivorLevelUpStats(-11, 0, 0.0005, -1)
	end
end)
SurvivorVariant.setSkill(NemesisAcrid, 2, function(player)
	SurvivorVariant.activityState(player, 2, player:getAnimation("shoot2"), 0.2, true, true)
	player:applyBuff(buff.furious, 60 * 3)
end)
SurvivorVariant.setSkill(NemesisAcrid, 3, function(player)
	player:removeBuff(buff.poisonTrail)
	for i = -7, 7 do
		local trail = obj.ContagionTrail:create(player.x + i * 14, player.y - 19)
		if trail and trail:isValid() then
			trail:getData().team = player:get("team")
			if global.quality > 1 then
				par.WyvernSpit:burst("above", trail.x, trail.y + 1, 2, Color.fromHex(0xFFBC5E))
			end
		end
	end
	sfx.SpitterSpawn:play(1.9 + math.random() * 0.2)
	if onScreen(actor) then
		misc.shakeScreen(2)
	end
end)
SurvivorVariant.setSkill(NemesisAcrid, 4, function(player)
	SurvivorVariant.activityState(player, 4, player:getAnimation("shoot4"), 0.2, true, true)
end)
callback.register("onSkinSkill", function(player, skill, relevantFrame, variant)
	if variant == NemesisAcrid then
		local playerAc = player:getAccessor()
		if skill == 4 then
			if relevantFrame == 1 then
				if onScreen(player) then
					misc.shakeScreen(4)
				end
				sShoot4:play(0.9 + math.random() * 0.2)
				for i = 0, playerAc.sp do
					local bullet = player:fireBullet(player.x, player.y, player:getFacingDirection(), 340, 1, spr.Sparks3)
					if playerAc.scepter > 0 then
						DOT.addToDamager(bullet, DOT_CORROSION, playerAc.damage * 2.8, 9, "nemcrid"..i, true)
					else
						bullet:getData().radiate = 1
						bullet:getData().radiateTimes = 15
					end
					if i ~= 0 then
						bullet:set("climb", i * 8)
					end
				end
			end
		end
	end
end)

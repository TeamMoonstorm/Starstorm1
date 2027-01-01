-- Nemesis CHEF

if not global.rormlflag.ss_disable_enemies then
local path = "Survivors/CHEF/Skins/Nemesis/"

local survivor = sur.CHEF
local sprSelect = Sprite.load("NemesisChefSelect", path.."Select", 18, 2, 0)
local NemesisChef = SurvivorVariant.new(survivor, "Nemesis CHEF", sprSelect, {
	idle = Sprite.find("NemesisChefIdle"),
	walk = Sprite.find("NemesisChefWalk"),
	jump = Sprite.find("NemesisChefJump"),
	climb = Sprite.find("NemesisChefClimb"),
	death = Sprite.find("NemesisChefDeath"),
	decoy = Sprite.load("NemesisChefDecoy", path.."Decoy", 1, 8, 16),
	
	shoot1_1 = Sprite.find("NemesisChefShoot1"),
	shoot2_1 = Sprite.find("NemesisChefShoot2"),
	shoot3_1 = Sprite.find("NemesisChefShoot3"),
	
	cleaver = Sprite.find("NemesisChefCleaver"),
	palette = Sprite.load("NemesisChefPal", path.."Palette", 1, 0, 0)
}, Color.fromHex(0xDD9527))
SurvivorVariant.setInfoStats(NemesisChef, {{"Strength", 7}, {"Vitality", 9}, {"Toughness", 3}, {"Agility", 1}, {"Difficulty", 6}, {"Sanitation", 3}})
SurvivorVariant.setDescription(NemesisChef, "The &y&Nemesis Chef&!& is a street cook ready to prepare some delicious meals to go!")

local sprSkill = Sprite.load("NemesisChefSkill", path.."Skills", 5, 0, 0)
local sShoot3 = Sound.find("NemesisChefShoot3")

SurvivorVariant.setLoadoutSkill(NemesisChef, "HOT FRIES TO GO!", "SERVE &y&BURNING&!& HOT FRIES TO CUSTOMERS FOR &y&5X90% DAMAGE. ON CART: &g&+2 HP, &y&BURNS ENEMIES.", sprSkill, 3)
SurvivorVariant.setLoadoutSkill(NemesisChef, "CHEESY MUSTARD", "CONDIMENT THE FLOOR WITH CHEESY MUSTARD, &y&SLOWING DOWN CUSTOMERS. ON CART: &g&+2 HP, &y&SLOWS ENEMIES.", sprSkill, 2)
SurvivorVariant.setLoadoutSkill(NemesisChef, "HOT DOG CART", "PLACE DOWN A CART. USE &y&DICE&!& ON THE CART TO MAKE HOT DOGS. WHEN FULL, &y&SHOOTS OUT HOT DOGS AT CUSTOMERS&!&. HOT DOGS &g&HEAL YOU.", sprSkill, 4)


NemesisChef.endingQuote = "..and so it left, now offering delivery services."

callback.register("onSkinInit", function(player, skin)
	if skin == NemesisChef then
		if Difficulty.getActive() == dif.Drizzle then
			player:survivorSetInitialStats(159, 11.5, 0.043)
		else
			player:survivorSetInitialStats(109, 11.5, 0.013)
		end
		player:setSkill(2,
		"HOT FRIES TO GO!",
		"SERVE BURNING HOT FRIES TO CUSTOMERS FORWARD. ON CART: +2 HP, BURNS ENEMIES.",
		sprSkill, 3, 60 * 5)
		player:setSkill(3,
		"CHEESY MUSTARD",
		"CONDIMENT THE FLOOR WITH CHEESY MUSTARD, SLOWING DOWN CUSTOMERS. ON CART: +2 HP, SLOWS ENEMIES",
		sprSkill, 2, 60 * 7)
		player:setSkill(4,
		"HOT DOG CART",
		"PLACE DOWN A HOT DOG CART. USE DICE ON IT TO PREPARE HOT DOGS (UP TO 10).",
		sprSkill, 4, 60 * 11)
		player:getData().isNemesisChef = true
		player:getData().foodHealVal = 1
		player:getData().foodHealVal2 = 2
	end
end)
survivor:addCallback("scepter", function(player)
	if SurvivorVariant.getActive(player) == NemesisChef then
		player:setSkill(4,
		"HOT DOG STAND",
		"PLACE DOWN A HOT DOG CART. USE DICE ON IT TO PREPARE HOT DOGS (UP TO 20).",
		sprSkill, 5, 60 * 11)
	end
end)
survivor:addCallback("levelUp", function(player)
	if SurvivorVariant.getActive(player) == NemesisChef then
		player:survivorLevelUpStats(-5, 0.1, 0, 1)
		player:getData().foodHealVal = player:getData().foodHealVal + 0.5
		player:getData().foodHealVal2 = player:getData().foodHealVal2 + 0.5
	end
end)

SurvivorVariant.setSkill(NemesisChef, 2, function(player)
	SurvivorVariant.activityState(player, 2, player:getAnimation("shoot2_1"), 0.15, true, true)
end)
SurvivorVariant.setSkill(NemesisChef, 3, function(player)
	SurvivorVariant.activityState(player, 3, player:getAnimation("shoot3_1"), 0.3, true, true)
end)
callback.register("onSkinSkill", function(player, skill, relevantFrame, variant)
	if variant == NemesisChef then
		local playerAc = player:getAccessor()
		if skill == 2 then
			if relevantFrame == 3 then
				if onScreen(player) then
					misc.shakeScreen(3)
				end
				sfx.SamuraiShoot2:play(0.4 + math.random() * 0.2, 0.8)
				for i = 0, 4 do
					local fry = obj.NemChefFry:create(player.x, player.y)
					fry:getData().team = playerAc.team
					fry:getData().parent = player
					fry:getData().hspeed = player.xscale * (3 + math.random() * 2)
					fry:getData().vspeed = math.random() * -1
				end
			end
		elseif skill == 3 then
			if relevantFrame == 7 then
				sShoot3:play(0.9 + math.random() * 0.2)
				if onScreen(player) then
					misc.shakeScreen(1)
				end
				for i = 1, 14 do
					local t = obj.NemChefTrail:create(player.x + i * 10 * player.xscale, player.y - 6)
					t:getData().team = playerAc.team
				end
			end
		end
	end
end)

local destroyFlash = 0
callback.register("onGameEnd", function()
	destroyFlash = 0 --sucks
end)


local postStepCall = function()
	for _, obj in ipairs(obj.ChefKnife:findAll()) do
		local parent = obj:get("parent")
		if parent and parent > 0 then
			local parentI = Object.findInstance(parent)
			if parentI and parentI:getData().isNemesisChef then
				obj.sprite = NemesisChef.animations.cleaver
			end
		end
	end
	
	if destroyFlash > 0 then
		for _, obj in ipairs(obj.EfSparks:findAll()) do
			if obj.sprite == spr.ChefUltFlash then
				if not obj:getData().checked then
					obj:getData().checked = true
					if destroyFlash > 0 then
						destroyFlash = destroyFlash - 1
						obj:destroy()
						sfx.Drill:stop()
					end
				end
			end
		end
	end
end

local cartSpawnPremium = Sprite.find("NemesisChefCartSpawn2")
local upgradedCartPremium = Sprite.find("NemesisChefCartUpgrade2")

survivor:addCallback("useSkill", function(player, skill)
	if SurvivorVariant.getActive(player) == NemesisChef then
		if skill == 4 then
			destroyFlash = destroyFlash + 1
			local cart = obj.NemChefCart:create(player.x, player.y - 10)
			cart:getData().parent = player
			if player:get("scepter") > 0 then
				cart.sprite = cartSpawnPremium
				cart:getData().baseSprite = cartSpawnPremium
				cart:getData().upgradeSprite = upgradedCartPremium
				cart:getData().maxFood = 10 + player:get("scepter") * 10
			end
			cart:getData().foodHealVal = player:getData().foodHealVal
			cart:getData().foodHealVal2 = player:getData().foodHealVal2
			sfx.JanitorShoot1_1:play(1.2 + math.random() * 0.2, 0.6)
		end
	end
end)

local onPlayerStepCall = function(player)
	if SurvivorVariant.getActive(player) == NemesisChef then
		local playerAc = player:getAccessor()
		if playerAc.empower > 0 then
			player:setSkill(1,
			"DICE",
			"THROW CLEAVER TOWARDS CUSTOMERS FOR 100% DAMAGE. BOOMERANGS BACK.",
			spr.ChefSkills, 1, 0)
			player:setSkill(2,
			"HOT FRIES TO GO!",
			"SERVE BURNING HOT FRIES TO CUSTOMERS FORWARD. ON CART: +2 HP, BURNS ENEMIES.",
			sprSkill, 3, 60 * 5)
			player:setSkill(3,
			"CHEESY MUSTARD",
			"CONDIMENT THE FLOOR WITH CHEESY MUSTARD, SLOWING DOWN CUSTOMERS. ON CART: +2 HP, SLOWS ENEMIES",
			sprSkill, 2, 60 * 7)
			if playerAc.scepter > 0 then
				player:setSkill(4,
				"HOT DOG STAND",
				"PLACE DOWN A HOT DOG CART. USE DICE ON IT TO PREPARE HOT DOGS (UP TO 20).",
				sprSkill, 5, 60 * 11)
			else
			player:setSkill(4,
				"HOT DOG CART",
				"PLACE DOWN A HOT DOG CART. USE DICE ON IT TO PREPARE HOT DOGS (UP TO 10).",
				sprSkill, 4, 60 * 11)
			end
			playerAc.empower = 0
		end
	end
end

callback.register("onSkinInit", function(_, skin)
	if skin == NemesisChef then
		tcallback.register("postStep", postStepCall)
		tcallback.register("onPlayerStep", onPlayerStepCall)
	end
end)

end

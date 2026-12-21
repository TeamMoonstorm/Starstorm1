local path = "Items/Resources/"

it.ReflexPlus = Item.new("Reflex+")
local sReflexPlusActivate = Sound.load("ReflexPlusActivate", path.."ReflexPlusActivate")
local sReflexPlusCharge = Sound.load("ReflexPlusCharge", path.."ReflexPlusCharge")
it.ReflexPlus.pickupText = "Tap a direction twice to dash, up to 3 times in succession."
it.ReflexPlus.sprite = Sprite.load("ReflexPlus", path.."Reflex+.png", 1, 15, 15)
it.ReflexPlus:setTier("rare")
it.ReflexPlus:setLog{
	group = "rare_locked",
	priority = "&r&High Priority/Fragile",
	description = "&b&Tap a direction twice to dash&!& up to 3 times. Recharges a dash every 4 seconds.",
	story = "The future is now!! Remember back in '41 how I told you augmentation is the next big thing? Well... They are finally releasing these to the public and I managed to get one for both of us. Wasn't easy, girl!\n\nHopefully you can now dump those ugly boosters of yours, all they do is intoxicate your body :)",
	destination = "68656c6c6f,\nLuna Resort,\nJupiter",
	date = "09/22/2056"
}

local sprDisplay = Sprite.load("ReflexPlusEf", path.."ReflexPlusEf.png", 2, 3, 3)

callback.register("onItemRemoval", function(player, item, amount)
	if item == it.ReflexPlus then
		player:getData().acuteReflexes = player:getData().acuteReflexes - 1
	end
end)
local onPlayerStepCall = function(player)
	if player:getData().acuteReflexes and player:getData().acuteReflexes > 0 then
		local data = player:getData()
		if data.dashTimer then
			if data.dashTimer > 0 then
				data.dashTimer = data.dashTimer - 1
			else
				data.dashCount = data.dashCount + 1
				sReflexPlusCharge:play(0.95 + math.random() * 0.1, 0.6)
				if data.dashCount < 3 then
					local timeMult = (5 * 60) * (1 / (0.2 * data.acuteReflexes + 0.8))
					data.dashTimer = math.ceil(timeMult)
				else
					data.dashTimer = nil
				end
			end
		end
		if player:get("activity") < 5 and data.dashCount > 0 then
			local moveRight, moveLeft = player:get("moveRight", "moveLeft")
			local ctrl, check
			if moveRight == 1 then ctrl = 1 elseif moveLeft == 1 then ctrl = -1 end
			if data.lastCtrl ~= ctrl then
				check = true
				data.lastCtrl = ctrl 
			end
			
			if check and ctrl then
				if data.dashTimer2 then
					if data.dashTimerDir == ctrl then
						if not data.dashTimer then
							local timeMult = (4 * 60) * (1 / (0.2 * data.acuteReflexes + 0.8))
							data.dashTimer = math.ceil(timeMult)
						end
						data.lastCtrl = nil
						
						player:getData().xAccel = 3.4 * ctrl
						
						
						data.dashTimerDir = nil
						data.dashTimer2 = 8
						data.dashTimer3 = 12
						data.dashCount = data.dashCount - 1
						sReflexPlusActivate:play(0.9 + math.random() * 0.2)
					end
				else
					data.dashTimer2 = 12
					data.dashTimerDir  = ctrl
				end
			end
			
			if data.dashTimer2 then
				if data.dashTimer2 > 0 then
					data.dashTimer2 = data.dashTimer2 - 1
				else
					data.dashTimer2 = nil
				end
			end
		end
		
		if data.dashTimer3 then
			if data.dashTimer3 > 0 then
				data.dashTimer3 = data.dashTimer3 - 1
				local t = obj.EfTrail:create(player.x, player.y)
				t.sprite = player.sprite
				t.angle = player.angle
				t.xscale = player.xscale
				t.yscale = player.yscale
				t.subimage = player.subimage
				t.blendColor = player.blendColor
			else
				data.dashTimer3 = nil
			end
		end
		
	end
end

local onPlayerDrawCall = function(player)
	if player:getData().acuteReflexes and player:getData().acuteReflexes > 0 then
		local data = player:getData()
		
		for i = 1, 3 do
			local subimg = 1
			if data.dashCount < i then
				subimg = 2
			end
			graphics.drawImage{
				image = sprDisplay,
				x = player.x - 15,
				y = player.y + 4 - i * 5,
				subimage = subimg,
				alpha = 0.5
			}
		end
	end
end

it.ReflexPlus:addCallback("pickup", function(player)
	player:getData().acuteReflexes = (player:getData().acuteReflexes or 0) + 1
	player:getData().dashCount = 3
	tcallback.register("onPlayerStep", onPlayerStepCall)
	tcallback.register("onPlayerDraw", onPlayerDrawCall)
end)
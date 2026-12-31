local path = "Items/Resources/"

it.RemoteControl = Item.new("Remote Control")
--local sRemoteControl = Sound.load("RemoteControl", path.."remote")
it.RemoteControl.pickupText = "Drones temporarily seek out enemies." 
it.RemoteControl.sprite = Sprite.load("RemoteControl", path.."Remote Control.png", 2, 14, 15)
it.RemoteControl.isUseItem = true
it.RemoteControl.useCooldown = 45
it.RemoteControl:setTier("use")
itp.enigma:add(it.RemoteControl)
it.RemoteControl:setLog{
	group = "use",
	description = "Drones temporarily &y&seek out&!& nearby enemies for &y&15 seconds&!&.",
	story = "Review unit, receipt token 6a24ff11\n\nThe reviewer agrees to the following.\n\nReview conditions:\n-The reviewer shall not make poor use of the product.\n-The review shall show the product positively and in good faith.\n-The review may not make use of derogatory sentences like 'this sucks', 'lame product' or 'wow what a piece of %$#!'.\n\nReturn conditions:\n-The product must be returned by the due date.\n-The product must be returned in perfect condition.\n-The product must not show signs of tampering or any kind of modification.\n\nThank you for your cooperation.",
	destination = "24th-liberty\nSt.Al,\nEarth",
	date = "14/06/2056"
}

local display = Sprite.load("RemoteControlDisplay", path.."RemoteDis.png", 1, 8, 12)
ss.blacklist.remoteControl = {
	[obj.Drone4] = true,
	[obj.Drone7] = true,
}
callback.register("onLoad", function()
	ss.blacklist.remoteControl[obj.DupDrone] = true
	ss.blacklist.remoteControl[obj.HackDrone] = true
end)

local objects = {obj.DroneDisp, pobj.drones}

local onPlayerStepCall = function(player)
	local playerData = player:getData()
	if playerData.remoteUse then
		if playerData.remoteUse > 0 then
			for _, object in ipairs(objects) do
				for i, drone in ipairs(object:findAll()) do
					if (drone:get("master") == player.id or drone:getData().remotePreMaster == player.id) and not ss.blacklist.remoteControl[drone:getObject()] then
						if not drone:getData().remotePreRangex then
							drone:getData().remotePreRangex = drone:get("x_range")
							drone:getData().remotePreRangey = drone:get("y_range")
							drone:getData().remotePrexx = drone:get("xx")
							drone:getData().remotePreyy = drone:get("yy")
							drone:getData().remotePreMaster = drone:get("master")
							drone:set("master", drone.id)
							drone:set("armsrace", player:get("armsrace"))
							drone:set("x_range", 200)
							drone:set("y_range", 200)
							drone:set("xx", 0)
							drone:set("yy", 0)
						end
						
						if playerData.remoteUse % 10 == 0 then
							local target = nearestMatchingOp(drone, pobj.actors, "team", "~=", drone:get("team"))
							if target and target:isValid() and distance(target.x, target.y, player.x, player.y) <= 1700 then
								--drone:set("target", target.id)
								drone:getData().remoteTarget = target
							end
						end
						local target = drone:getData().remoteTarget--Object.findInstance(drone:get("target"))
						if target and target:isValid() then
							drone.xscale = math.sign(target.x - drone.x)
							drone.x = math.approach(drone.x, target.x + 5 * i * math.sign(drone.x - target.x), (drone.x - target.x) * 0.01)
							drone.y = math.approach(drone.y, target.y + 5 * i * math.sign(drone.y - target.y), (drone.y - target.y) * 0.02)
							--drone.y = math.approach(drone.y, target.y, 0.5)
						end
						if drone:get("target") <= 0 then
							drone.y = drone.y + 1.4
						end
						drone:set("damage", player:get("damage"))
						par.FireworkFlare:burst("above", drone.x, drone.y, 1, Color.RED)
						
					end
				end
			end
			
			playerData.remoteUse = playerData.remoteUse - 1
		else
			for _, object in ipairs(objects) do
				for _, drone in ipairs(object:findAll()) do
					if drone:get("master") == player.id or drone:getData().remotePreMaster == player.id then
						if drone:getData().remotePreRangex then
							drone:set("x_range", drone:getData().remotePreRangex)
							drone:set("y_range", drone:getData().remotePreRangey)
							drone:set("xx", drone:getData().remotePrexx)
							drone:set("yy", drone:getData().remotePreyy)
							drone:set("master", drone:getData().remotePreMaster)
							drone:getData().remotePreRangex = nil
							drone:getData().remotePreRangey = nil
							drone:getData().remotePrexx = nil
							drone:getData().remotePreyy = nil
							drone:getData().remotePreMaster = nil
						end
					end
				end
			end
			playerData.remoteUse = nil
			Sound.find("Operator_Shoot3"):play(4, 0.5)
		end
	end
end

local onDrawCall = function()
	for _, player in ipairs(misc.players) do
		if player.useItem == it.RemoteControl then 
			for _, object in ipairs(objects) do
				for _, drone in ipairs(object:findAll()) do
					if (drone:get("master") == player.id or drone:getData().remotePreMaster == player.id) and drone.visible then
						graphics.drawImage{
							image = display,
							x = drone.x,
							y = drone.y,
							alpha = drone.alpha,
							xscale = drone.xscale,
							yscale = drone.yscale
						}
					end
				end
			end
		end
	end
end

local onStageEntryCall = function()
	graphics.bindDepth(1, onDrawCall)
end

it.RemoteControl:addCallback("use", function(player, embryo)
	--sRemoteControl:play()
	if embryo then
		player:getData().remoteUse = 60 * 30
	else
		player:getData().remoteUse = 60 * 15
	end
	tcallback.register("onPlayerStep", onPlayerStepCall)
	tcallback.register("onStageEntry", onStageEntryCall)
	Sound.find("Operator_Shoot3"):play(0.7)
end)

it.RemoteControl:addCallback("pickup", function(player)
	graphics.bindDepth(1, onDrawCall)
end)

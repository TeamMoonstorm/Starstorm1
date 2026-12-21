local spawnImpFunc = setFunc(function(self, parent)
	self:getData().corrected = true
	if parent then
		self:set("parent", parent.id)
	end
	if net.host then
		self:getData().syncTimer = 10
	end
end)

local syncImpFriend = net.Packet.new("SSImpFriend", function(sender, actor, name, color)
	local actorI = actor:resolve()
	if actorI and actorI:isValid() then
		local actorAc = actorI:getAccessor()
		if name == "Ugorn" then
			actorAc.lightning = 2
			actorAc.explosive_shot = 0
			actorAc.gold_on_hit = 0
		elseif name == "Bava" then
			actorAc.lightning = 0
			actorAc.explosive_shot = 3
			actorAc.gold_on_hit = 0
		elseif name == "Aetu" then
			actorAc.lightning = 0
			actorAc.explosive_shot = 0
			actorAc.gold_on_hit = 2
		elseif name == "Xir" then
			actorAc.lightning = 0
			actorAc.explosive_shot = 0
			actorAc.gold_on_hit = 0
			actorAc.attack_speed = actorAc.attack_speed * 1.3
			actorAc.pHmax = actorAc.pHmax * 1.3
		elseif name == "Yggo" then
			actorAc.maxhp = 1410 * Difficulty.getScaling("hp")
			actorAc.hp = actorAc.maxhp
			actorAc.knockback_cap = 100 * Difficulty.getScaling()
			actorAc.lightning = 0
			actorAc.explosive_shot = 0
			actorAc.gold_on_hit = 0
		end
		actorI.blendColor = Color.fromGML(color)
		actorAc.hp_regen = actorAc.maxhp * 0.000167
		actorAc.state = "attack3"
		actorAc.maxhp = actorAc.maxhp * 0.8
		actorAc.hp = actorAc.maxhp
	end
end)

local onPlayerStepCall = function(player)
	local playerData = player:getData()
	local playerAc = player:getAccessor()
	
	if playerData.tentacle then
		for _, imp in ipairs(obj.ImpFriend:findAll()) do
			if imp:getData().corrected then
				if imp:getData().syncTimer then
					if imp:getData().syncTimer > 0 then
						imp:getData().syncTimer = imp:getData().syncTimer - 1
					else
						imp:getData().syncTimer = nil
						if imp:get("name") == "Chir" then imp:set("name", "Xir") end -- Shameless retcon :)
						if net.online then
							syncImpFriend:sendAsHost(net.ALL, nil, imp:getNetIdentity(), imp:get("name"), imp.blendColor.gml)
						end
						imp:set("state", "attack3")
						imp:set("maxhp", imp:get("maxhp") * 0.8)
						imp:set("hp", imp:get("maxhp"))
					end
				end
			else
				imp:delete()
			end
		end
		if playerData.tentacleCd and playerAc.activity == 0 then
			if playerData.tentacleCd > 0 then
				playerData.tentacleCd = playerData.tentacleCd - 1
			else
				playerData.tentacleCd = nil
				
				local friends = #obj.ImpFriend:findMatching("parent", player.id)
				if playerAc.tentacle - friends > 0 then
					createSynced(obj.ImpFriend, player.x, -100, spawnImpFunc, player, i)
					if playerAc.tentacle - friends - 1 > 0 then
						playerData.tentacleCd = 20
					end
				end
				--for i = 1, playerAc.tentacle - friends do
					--createSynced(obj.ImpFriend, player.x, -100, spawnImpFunc, player, i)
				--end
			end
		end
	end
end

obj.ImpFriend:addCallback("destroy", function(self)
	local parent = Object.findInstance(self:get("parent"))
	if parent and parent:isValid() then
		parent:getData().tentacleCd = 60 * 60
	end
end)

it.ImpOverlordsTentacle:addCallback("pickup", function(player)
	tcallback.register("onPlayerStep", onPlayerStepCall)
	player:getData().tentacle = true
	player:getData().tentacleCd = 10
end)
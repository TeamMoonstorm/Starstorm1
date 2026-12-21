-- Supporter Roles
local specialPlayers = {
	"s@rn",
	"Uziskull",
	"Riskka",
	"Daimera",
	"Vahnkiljoy",
	"Scoot",
	"4cqker",
	"FrictionlessPortals",
	"bang",
	"Assa",
	"cluicide",
	"sivelos",
	"xyz",
	"zarah",
	"isla",
	"4chan",
	"Wilscwil",
	"AwesomeDudette",
	"GriZ",
	"Hobart",
	"SpaghettiBird",
	"Jingo",
	"Fate",
	"BethJerry",
	"adrian.",
	"Mr_Stonks",
	"Happy",
	"Stoutheart",
	"EarthZebra",
	"funkyIsaac",
	"Little Wasp",
	"fancyhat",
	"Gurkil",
	"Kevin",
	"Arlwiss",
	"Fyrebw",
	"Digette",
	"blake",
	"blankey",
	"Winslow",
	"kofy!",
	"bungus",
	"Fox",
	"Uimitorul",
	"Moffein",
	"Buns",
	"Redacted"
}
local specialPlayers2 = {
	"Altzeus",
	"Artanaris",
	"Axoloader",
	"hollow",
	"Kraosdada",
	"Lyn",
	"Pollychan",
	"Neptunia",
	"Zea",
	"Zote",
	"kinaclipse",
	"TRYAGAIN211",
	"Destroyed Clone"
}
callback.register("onPlayerInit", function(player)
	if net.online then
		local username = player:get("user_name")
		for _, name in pairs(specialPlayers) do
			if string.lower(name) == string.lower(username) then
				player:getData().rainbowName = true
				break
			end
		end
		for _, name in pairs(specialPlayers2) do
			if string.lower(name) == string.lower(username) then
				player:getData().goldName = true
				break
			end
		end
	end
end)
callback.register("onPlayerInit", function(player)
	if net.online then
		local username = player:get("user_name")
		if string.lower(username) == "swuff" then
			player:set("user_name", table.irandom({"Cheese", "this is not my name", "lemurian", "discount timothee chalamet", "cat_lover666", "i pee in my pants when i have to go to the bathroom but that's not often, its more likely i poo", "robert", "host", "swuffy :3", "i forgot to close the door wait a minute im back hi guys i was thinking this game is sort of boring? can we try glassless? ok love u"}))
		end
	end
end)
callback.register("onHUDDraw", function()
	if net.online then
		for _, player in ipairs(misc.players) do
			if player.visible then
				if player:getData().rainbowName then
					local camx, camy = camera.x, camera.y
					
					if player:get("dead") == 0 then
						if net.online then
							graphics.alpha(0.3)
							
							local str = player:get("user_name")
							
							local midwidth = graphics.textWidth(str, 1) / 2
							
							graphics.printColor(rainbowStr(str, 255), math.ceil(player.x - midwidth - camx + 1), math.round(player.y - camy + 9))
						end
					end
				elseif player:getData().goldName then
					local camx, camy = camera.x, camera.y
					
					if player:get("dead") == 0 then
						if net.online then
							graphics.alpha(1)
							
							local str = player:get("user_name")
							
							local midwidth = graphics.textWidth(str, 1) / 2
							
							graphics.printColor(fadingStr(str, 36, 0.5), math.ceil(player.x - midwidth - camx + 1), math.round(player.y - camy + 9))
						end
					end
				end
			end
		end
	end
end)

-- The dumbest easter eggs
local function drawInverted(handler)
	if handler:getData().player and handler:getData().player:isValid() then
		local player = handler:getData().player
		graphics.drawImage{
			image = player.sprite,
			angle = player.angle,
			alpha = player.alpha,
			color = player.blendColor,
			x = player.x,
			y = player.y,
			xscale = player.xscale,
			yscale = player.yscale * -1,
			subimage = player.subimage
		}
	else
		handler:destroy()
	end
end

callback.register("onPlayerDraw", function(player)
	if net.online then
		local pName = player:get("user_name"):lower()
		if pName == "dinnerbone" then
			local handler = graphics.bindDepth(player.depth, drawInverted)
			handler:getData().player = player
			player.visible = false
		elseif pName:find("gay") then
			graphics.printColor(rainbowStr("GAY", 100), math.round(player.x - 8), math.round(player.y) - 20)
		end
	end
end)

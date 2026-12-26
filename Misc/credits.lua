-- Credits
local boaroness = "Boaroness'"
if global.rormlflag.ss_nomad then
	boaroness = "Nomad's"
end


local blackAlpha = 0
local yoff = 0
local creditCreatureSprites = {}
if not global.rormlflag.ss_disable_enemies then
	callback.register("postLoad", function()
		local monsterList = {
			{sprite = obj.Suicider.sprite, name = "Exploder"},
			{sprite = obj.Lamp.sprite, name = "Follower"},
			{sprite = obj.SquallElver.sprite, name = "Squall Elver"},
			{sprite = obj.Scrounger.sprite, name = "Scrounger"},
			{sprite = obj.Admonitor.sprite, name = "Clay Admonitor"},
			{sprite = obj.Mimic.sprite, name = "Security Chest"},
			{sprite = obj.Shudder.sprite, name = "Shudder"},
			{sprite = obj.Amalgolem.sprite, name = "Slag Golem"},
			{sprite = obj.Caregiver.sprite, name = "Caregiver"},
			{sprite = obj.Skewer.sprite, name = "Skewer"},
			{sprite = obj.Twirl.sprite, name = "Twirl"},
			{sprite = obj.VoidGuard.sprite, name = "Void Guard"},
			{sprite = obj.Gatekeeper.sprite, name = "Gatekeeper"},
			{sprite = obj.ArcherBugHive.sprite, name = "Archer Bug Hive"},
			{sprite = obj.SandCrabKing.sprite, name = "Sand Crab King", yoffset = - 5},
			{sprite = obj.SquallEel.sprite, name = "Squall Eel", yoffset = -43, xoffset = -26},
			{sprite = obj.Post.sprite, name = "Wayfarer"},
			{sprite = obj.Eye.sprite, name = "Overseer", yoffset = -4},
			{sprite = obj.TotemController.sprite, name = "Mechanical Totem", yoffset = 4},
			{sprite = obj.Wyvern.sprite, name = "Scaleless Wyvern", xoffset = -20},
		}
		for _, obj in ipairs(monsterList) do
			local sprite
			local size = 32
			
			local preSprite = obj.sprite
			
			local currentSprite = nil
			
			local imageSurface = Surface.new(size, size)
			
			graphics.setTarget(imageSurface)
			imageSurface:clear()
			
			local x, y = preSprite.xorigin, preSprite.yorigin
			
			local yy
			if preSprite.height > 140 then
				yy = 100
			elseif preSprite.height > 30 and obj.name ~= "Wayfarer" then -- bad!
				yy = preSprite.height - 20
			end
			
			graphics.drawImage{
				image = preSprite,
				x = (16 or preSprite.xorigin) + (obj.xoffset or 0),
				y = (yy or preSprite.yorigin)+ (obj.yoffset or 0),
				subimage = 1
			}

			graphics.resetTarget()
			
			currentSprite = imageSurface:createSprite(16, 16)
			imageSurface:free()
			
			sprite = currentSprite:finalise(preSprite:getName().."_cropped")
			
			table.insert(creditCreatureSprites, {sprite = sprite, name = obj.name})
		end
	end)
end
local function drawCredits()
	local w, h = graphics.getGameResolution()
	local xx = w * 0.94
	local yy = math.round(yoff)
	
	
	graphics.alpha(1 - blackAlpha)
	graphics.color(Color.fromHex(0xEFD27B))
	graphics.print("Starstorm", xx - 1, yy + 0.5, 2, 2)
	graphics.color(Color.WHITE)
	graphics.print("by Nk", xx, yy + 21.5, 1, 2)
	
	local yyy = 52 - 14
	
	local xoff = 150
	if w < 700 then
		xoff = 110
	end	
	
	for i, monster in ipairs(creditCreatureSprites) do
		local yyyy = yy + yyy + i * (32 + 16) - 1
		graphics.print(monster.name, xx + 16 - xoff, yyyy, 1)
		graphics.drawImage{
			image = monster.sprite,
			x = xx - xoff - 8,
			y = yyyy,
			alpha = 1 - blackAlpha
		}
	end
	
	yyy = 1500
	if w < 800 then
		yyy = 2200
	end
	
	--this just eclipses the thanks if scale isnt 3x, and draws a new thankyou message
	graphics.alpha(1)
	graphics.colour(Colour.BLACK)
	graphics.rectangle(w * 0.5 + 30, yy + 1500 + 630, w * 0.5 + 485, yy + yyy + 700)
	graphics.alpha(1 - blackAlpha)
	graphics.color(Color.WHITE)
	graphics.print(
[[.. and you, for playing our game. I still can't believe where we are

Thank you.]], w * 0.5 + 32, yy + yyy + 1060)
	graphics.colour(Colour.fromHex(0x1c1724))
	graphics.rectangle(w * 0.5 + 30, yy + 1500 + 630, w * 0.5 + 485, yy + yyy + 700)
		
	graphics.color(Color.WHITE)
	graphics.print("---Mod Credits----", xx + 6, yy + yyy - 20, 1, 2)
	graphics.print(
[[Modloader by Saturnyoshi


= Content =

General Ideas - Riskka
Scaleless Wyvern art, Void Boss
animations - DeegerDill
Slate Mines - 4cqker
Nemesis Executioner's design
- Bruh
Sand Crab King Art - Vahnkiljoy
& Daimera
Torrid Outlands' art - Wooph
Overseer, Squall Elver, Sand
Crab King log art - Subwit
Follower log art - retroPacifist
]]..boaroness..[[ select animation
- jesuspxp
Cyclone Icon - Jingo
Commission variants - Fate
Whistling Basin Music -  Altzeus
G-Hook & Gem-Breacher logs
- QandQuestion
Copy editing - Polly Edaline
Maintainence - Fox

= Testing =

HostAnon
Bang
XYZ
D4rkD3vil
Wilscwil
and everyone over at /v and /vm!

= Supporters =

Hobart, SpaghettiBird,
Jingo, Fate, BethJerry,
adrian., Mr_Stonks,
AnAwesomeDudette,
Swuff, Happy, Stoutheart,
EarthZebra, funkyIsaac,
Little Wasp, fancyhat,
Gurkil, Kevin, Griz,
Arlwiss, Fyrebw, Digette,
blake, blankey, kofy!,
Uimitorul, Fox, Buns,
Moffein, Redacted

= Wiki Contributors =

Altzeus
AnAwesomeDudette
Axolord
BirbExMachina
Jingo
Neptunia
ZeaTheMays
Polly Edaline
Fox
kinaclipse
TRYAGAIN211
Destroyed Clone

= Special Thanks =

Saturnyoshi
Cluicide
FrictionlessPortals
Scoot
Pears
Assa
Josh
Chloeeee
Panda
Sivelos
KKHTA
Zarah
Ruxbieno
]]
	, xx + 6, yy + yyy - 8 , 1, 2)
	
end
callback.register("globalRoomStart", function(room)
	if room == rm.Credits then
		creditScroll = 0
		graphics.bindDepth(-9999999, drawCredits) -- e
	end
end)
callback.register("globalStep", function(room)
	if room == rm.Credits then
		--[[local scroll = 0.4
		local gamepad = input.getPlayerGamepad()
		if gamepad and gamepad > 0 then
			for button, _ in pairs(allGamepadControls) do
				if input.checkGamepad(button, gamepad) == input.PRESSED then
					scroll = 2.4
					break
				end
			end
		else
			if input.checkKeyboard("anykey") == input.PRESSED or input.checkKeyboard("anykey") == input.HELD then
				scroll = 2.4
			end
			if input.checkKeyboard("escape") == input.PRESSED or input.checkKeyboard("escape") == input.RELEASED then
			end
		end
		
		creditScroll = creditScroll + scroll]]
		
		if Sound.getMusic() == sfx.musicStage6 then
			if specialEndingMusic then
				Sound.setMusic(specialEndingMusic)
			end
		end
		local credits = obj.Credits:find(1)
		if credits and credits:isValid() then
			blackAlpha = credits:get("black_alpha")
			yoff = math.floor(credits:get("yoff"))
		end
	end
end)

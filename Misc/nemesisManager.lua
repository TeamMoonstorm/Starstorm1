local nemesisData = {}
local nemesisList = {}
local survivorToNemesis = {}
--if obj.NemesisCommando then
local nemesisData = {
	[obj.NemesisCommando] = {aura = 1, dialogue = {txt = {"*Radio chatter*", "...", "*Unintelligible*"}, portrait = {spr.NemesisCommandoPortrait}}},
	[obj.NemesisEnforcer] = {aura = 2},
	[obj.NemesisBandit] = {aura = 3},
	[obj.NemesisHuntress] = {aura = 4},
	[obj.NemesisJanitor] = {aura = 5},
	[obj.NemesisMiner] = {aura = 7},
	[obj.NemesisSniper] = {aura = 8},
	[obj.NemesisAcrid] = {aura = 9},
	[obj.NemesisMercenary] = {aura = 10},
	[obj.NemesisLoader] = {aura = 11},
	[obj.NemesisChef] = {aura = 12},
	[obj.NemesisExecutioner] = {aura = 13}
}
local survivorToNemesis = {
	["Commando"] = obj.NemesisCommando,
	["Enforcer"] = obj.NemesisEnforcer,
	["Bandit"] = obj.NemesisBandit,
	["Huntress"] = obj.NemesisHuntress,
	["Han-D"] = obj.NemesisJanitor,
	["Miner"] = obj.NemesisMiner,
	["Sniper"] = obj.NemesisSniper,
	["Acrid"] = obj.NemesisAcrid,
	["Mercenary"] = obj.NemesisMercenary,
	["Loader"] = obj.NemesisLoader,
	["CHEF"] = obj.NemesisChef,
	["Executioner"] = obj.NemesisExecutioner
}
--end

NemesisBoss = {}
NemesisBoss.add = function(obj, original)
	nemesisData[obj] = {}
	survivorToNemesis[original] = obj
end
NemesisBoss.get = function()
	return nemesisData
end
callback.register("onLoad", NemesisBoss.get)
export("NemesisBoss")

local nemAura = Sprite.load("NemesisAura", "Gameplay/nemesisAura.png", 13, 25, 25)
spr.VoidPortrait = Sprite.load("VoidPortrait", "Actors/Boss/Portrait.png", 2, 0, 0)

local voidDialog = {
	[1] = {".... . ....", "This place...", "I can see it...", "I can reach it..."},
	[3] = {"He... He is... Uncultivated", "Don't listen..."},
	[5] = {"The whispered... Welcome you..."},
	[7] = {"Come...", "Feed the Catalysts..."},
	[9] = {"Catalysts... Are reach...", "Unchained..."},
	[11] = {"Persistent, you are..."},
	[13] = {"Listen... To me...", "Us...", "We need you..."},
	[15] = {"Something within you...", "Needs to be free...", "I provide the answer.."},
	[18] = {"%%%%%%%%%%%%..............%%%"},
	[20] = {":)  :)  :)  :)  :)  :)"},
	[25] = {":(", ":)", ":( :)"},
	[28] = {"..."}
}

local voidSteps = 2

callback.register("onDraw", function()
	for o, d in pairs(nemesisData) do
		if d.aura then
			local i = o:find(1)
			if i and i:isValid() and i.visible and i.alpha > 0 then
				local a = 0.35 + math.sin(global.timer * 0.03) * 0.15
				graphics.drawImage{
					nemAura, i.x, i.y, d.aura, alpha = a
				}
			end
		end
	end
end)

local syncNemesisIndex = net.Packet.new("SSNemIndex", function(player, index, object)
	nemesisList[index] = object
end)

callback.register("onPlayerDeath", function(player)
	local survivor = player:getSurvivor()
	if net.online then
		if player == net.localPlayer then
			save.write("lastDeath", survivor:getName())
		end
	else
		if player == misc.players[1] then
			save.write("lastDeath", survivor:getName())
		end
	end
end)


callback.register("onGameStart", function()
	nemesisList = {}
	if net.host then
		local rollableNemeses = {}
		for o, _ in pairs(nemesisData) do
			table.insert(rollableNemeses, o)
		end	
		
		local lastDeath = save.read("lastDeath")
		if lastDeath then
			local nemObj = survivorToNemesis[lastDeath]
			local nemIndex
			for i, o in ipairs(rollableNemeses) do
				if o == nemObj then
					nemIndex = i
					break
				end
			end
			if nemIndex then
				table.insert(nemesisList, rollableNemeses[nemIndex])
				table.remove(rollableNemeses, nemIndex)
			end
		end
		
		local nemCount = #rollableNemeses
		for i = 1, nemCount do
			local indexRoll = math.random(1, #rollableNemeses)
			table.insert(nemesisList, rollableNemeses[indexRoll])
			table.remove(rollableNemeses, indexRoll)
		end
		--log (nemesisList)
	end
end)
callback.register("postSelection", function()
	if net.host and net.online then
		for i, o in ipairs(nemesisList) do
			syncNemesisIndex:sendAsHost(net.ALL, nil, i, o)
		end
	end
end)
for o, _ in pairs(nemesisData) do
	o:addCallback("destroy", function()
		runData["killed"..o:getName()] = true
	end)
end

ss.blacklist.nemesisSpawn = {
	[stg.Unknown] = true,
	[stg.Void] = true,
	[stg.VoidShop] = true,
	[stg.VoidEnd] = true,
	[stg.Void4] = true
}

local voidPortal2Func = setFunc(function(portal)
	local data = portal:getData()
	data.stage = stg.VoidShop
	data.color = Color.fromHex(0x00AEFF)
	data.sprite = spr.VoidPortal2
	data.particles = par.BluePortal
end)

local stageTimer = 0

callback.register("onStageEntry", function()
	stageTimer = 0
end)

local voidPortalFunc = setFunc(function(portal, step)
	local data = portal:getData()
	if step == 0 then
		data.stage = stg.VoidPass
	elseif step == 1 then
		--data.stage = stg.VoidPass
	end
end)

local voidPortal3Func = setFunc(function(portal, doEnd)
	local data = portal:getData()
	data.sprite = spr.VoidPortalBig
	data.stage = stg.VoidGates
	if doEnd then data.stage = stg.VoidEnd end
	portal.depth = -5
	portal.y = portal.y - 47
	data.colBoxMult = 3.5
end)

callback.register("onStep", function()
	if not ss.blacklist.nemesisSpawn[Stage:getCurrentStage()] then
		stageTimer = stageTimer + 1
		
		if runData.voidStep  then
			if stageTimer == 120 then
				local doneDialogue = false
				if not runData.voidDialog then
					runData.voidDialog = 0
					createDialogue({"...", "What have you done?.."}, {spr.ProvidencePortrait, {spr.ProvidencePortrait, 2}})
					doneDialogue = true
				else
					if runData.canSpawnNemesis and runData.teleCount then
						--print((runData.teleCount / 3) + (2 / 3))
						--print(runData.teleCount )
						local availableNemesis = nemesisList[(runData.teleCount / 3) + (2 / 3)]
						if availableNemesis then
							local object = availableNemesis
							local data = nemesisData[availableNemesis]
							
							if not runData["killed"..object:getName()] and Stage.getCurrentStage() ~= stg.RedPlane then
								local grounds = {}
								for _, ground in ipairs(obj.B:findAll()) do
									if not obj.TeleporterFake:findEllipse(ground.x - 500, ground.y - 500, ground.x + 500, ground.y + 500) then
										table.insert(grounds, ground)
									end
								end
								local ground = table.irandom(grounds)
								local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
								local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
								local x = math.random(groundL, groundR)
								local y = ground.y
								
								if data.dialogue and getRule(5, 18) == true then
									createDialogue(data.dialogue.txt, data.dialogue.portrait, {cameraCutscene, x, y}, {resetCameraCutscene})
									doneDialogue = true
								end
								
								if net.host then
									object:create(x, y):set("sync", 1)
								end
								--canSpawnNemesis = false
							end
						end
					end
					runData.voidDialog = runData.voidDialog + 1
					if voidDialog[runData.voidDialog] and not doneDialogue then
						createDialogue(voidDialog[runData.voidDialog], {spr.VoidPortrait}, nil, nil, nil, 3)
					end
				end
			end
		end
		local teleDone = nil
		for _, teleporter in ipairs(obj.Teleporter:findAll()) do
			if teleporter:get("active") >= 3 then
				if not teleporter:getData().counted then
					teleporter:getData().counted = true
					teleDone = teleporter
					if runData.canSpawnNemesis then
						local preCount = runData.teleCount or 0
						runData.teleCount = preCount + 1
					end
				end
			end
		end
		if (teleDone or obj.CommandFinal:find(1)) and not voidStages[Stage.getCurrentStage()] then
			if net.host and getRule(5, 20) == true and getRule(5, 22) == true then
				if teleDone or obj.CommandFinal:find(1) and not obj.CommandFinal:find(1):getData().voidPortal then
					if (runData.catalysts or 0) == 3 then
						local x, y
						cmdF = obj.CommandFinal:find(1)
						if cmdF then
							x = 4810
							y = cmdF.y - 10
							cmdF:getData().voidPortal = true
						else
							local ground = table.irandom(obj.B:findAll())
							local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
							local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
							x = math.random(groundL, groundR)
							y = ground.y
						end
						createSynced(obj.VoidPortal, x, y, voidPortal3Func, cmdF ~= nil)
					end
				end
				local chance = (Difficulty.getScaling() - 1) * 2.7 * getRule(5, 26)
				local passed = misc.director:get("stages_passed")
				if Stage.getCurrentStage() ~= stg.RiskofRain and ((math.chance(chance) or (passed + 1) % math.ceil(10 / getRule(5, 26)) == 0)) and (runData.voidStep or 0) < voidSteps then --awful
					local ground = table.irandom(obj.B:findAll())
					local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
					local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
					local x = math.random(groundL, groundR)
					local y = ground.y
					
					createSynced(obj.VoidPortal, x, y, voidPortalFunc, (runData.voidStep or 0))
					--obj.VoidPortal:create(x, y)
					
					--syncInteractableSpawn:sendAsHost(net.ALL, nil, obj.VoidPortal, x, y)
				end
			end
				
			if teleDone and teleDone:get("isBig") == 1 and getRule(5, 20) ~= false and getRule(5, 24) == true and not teleDone:getData().portalRoll then
				teleDone:getData().portalRoll = true
				
				--if math.chance(50) then
					local ground = table.irandom(obj.B:findAll())
					local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
					local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
					local x = math.random(groundL, groundR)
					local y = ground.y
					
					createSynced(obj.VoidPortal, x, y, voidPortal2Func)
				--end
			end
		end
	end
end)

if not global.rormlflag.ss_disable_enemies then
callback.register("onLoad", function()
	local sprPortrait = Sprite.load("VestigePortrait", "Survivors/Commando/Skins/Nemesis/PortraitBig", 1, 119, 119)

	mlog.Vestige = MonsterLog.new("Vestige")
	mlog.Vestige.displayName = "Vestige (Nemesis)"
	mlog.Vestige.story = "I was tired.. I stumbled and fell into a large crack in the terrain. Exhausted, all I wanted was a spark of hope.\n\nI saw you.. and I mistook you for it.\n\nProof that I wasn't alone, that I wouldn't have to do this on my own.\n\nWhy did you attack me?\nYou radiate so much anger all while being so emotionless. Was it something I did?\n\nThis planet is taking my sanity away.. Just as it must have taken yours."
	mlog.Vestige.statHP = math.huge
	mlog.Vestige.statDamage = math.huge
	mlog.Vestige.statSpeed = 1.3
	mlog.Vestige.sprite = obj.VoidPortal.sprite
	mlog.Vestige.portrait = sprPortrait
	for o, _ in pairs(nemesisData) do
		MonsterLog.map[o] = mlog.Vestige
	end
end)
end

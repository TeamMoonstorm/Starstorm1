local path = "Artifacts/Resources/"

-- Displacement
ar.Displacement = Artifact.new("Displacement")
ar.Displacement.loadoutSprite = Sprite.load("Displacement", path.."Displacement", 2, 18, 18)
ar.Displacement.loadoutText = "Enemies and stages are shuffled."
ar.Displacement.pickupSprite = Sprite.load("DisplacementPickup", path.."DisplacementPickup", 1, 14, 14)
ar.Displacement.pickupName = "Artifact of Displacement"

obj.DisplacementPickup = ar.Displacement:getObject()

--[[local normalStages = {
	[stg.DesolateForest] = true,
	[stg.DriedLake] = true,
	[stg.SlateMines] = true,
	
	[stg.SkyMeadow] = true,
	[stg.DampCaverns] = true,
	[stg.WhistlingBasin] = true,
	
	[stg.AncientValley] = true,
	[stg.SunkenTombs] = true,
	[stg.TorridOutlands] = true,
	
	[stg.MagmaBarracks] = true,
	[stg.HiveCluster] = true,
	[stg.Overgrowth] = true,
	
	[stg.TempleoftheElders] = true,
	[stg.UnchartedMountain] = true
}]]
local normalStages = {}
for _, slot in ipairs(Stage.progression) do
	local stages = slot:toTable()
	for _, stage in ipairs(stages) do
		if stage ~= stg.RiskofRain then
			normalStages[stage] = true
		end
	end
end
local lastStage
local doEntry = false
callback.register("onStep", function()
	if ar.Displacement.active then
		local currentStage = Stage.getCurrentStage()
		if currentStage ~= stg.MagmaBarracks then
			for _, w in ipairs(obj.TurtleWave:findAll()) do
				w:destroy()
			end
			if currentStage == stg.AncientValley then -- snow makes them look stupid, ugly edge case
				for _, t in ipairs(obj.Turtle:findAll()) do
					t.depth = -11
				end
			end
		end
		if normalStages[currentStage] and net.host then
			for _, tp in ipairs(obj.Teleporter:findAll()) do
				if tp:get("active") == 5 then
					lastStage = currentStage
					
					local validStages = {}
					for stage, _ in pairs(normalStages) do
						if stage ~= currentStage and stage ~= lastStage then
							if stage:getOrigin() ~= "Starstorm" or getRule(5, 20) ~= false then
								table.insert(validStages, stage)
							end
						end
					end
					
					Stage.transport(table.irandom(validStages))
				end
			end
		end
	end
	if doEntry then 
		doEntry = false
		local stage = Stage.getCurrentStage()
		-- stage.enemies:contains(mcard.Cremator)
		if ar.Displacement.active and stage ~= stg.MagmaBarracks then
			for _, g in ipairs(obj.B:findAll()) do
				if g.xscale > 14 then
					local l = obj.Lava:create(g.x, g.y)
					l:set("width_b", g.xscale)
					l.sprite = spr.Nothing
					l.mask = spr.Nothing
					l.xscale = g.xscale
				end
			end
		end
	end
end)

callback.register("onStageEntry", function()
	doEntry = true
end)

local ogEnemies
local knownEnemies = {}
local knownBosses = {}
callback.register("onGameStart", function()
	if ar.Displacement.active and net.host then
		ogEnemies = {}
		for stage, _ in pairs(normalStages) do
			ogEnemies[stage] = stage.enemies:toTable()
			for _, enemy in ipairs(stage.enemies:toTable()) do
				if enemy.isBoss then
					if not knownBosses[enemy] then
						knownBosses[enemy] = true
					end
				else
					if not knownEnemies[enemy] then
						knownEnemies[enemy] = true
					end
				end

				stage.enemies:remove(enemy)
			end
		end
		if not global.rormlflag.ss_disable_enemies then
			knownEnemies[mcard.ClayAdmonitor] = true
			knownEnemies[mcard.Scrounger] = true
		end
		
		for stage, _ in pairs(normalStages) do
			local enemyChoices = {}
			for card, _ in pairs(knownEnemies) do
				table.insert(enemyChoices, card)
			end
			local bossChoices = {}
			for card, _ in pairs(knownBosses) do
				table.insert(bossChoices, card)
			end
			for i = 1, 5 do
				local index = math.random(1, #enemyChoices)
				stage.enemies:add(enemyChoices[index])
				table.remove(enemyChoices, index)
			end
			for i = 1, 4 do
				local index = math.random(1, #bossChoices)
				stage.enemies:add(bossChoices[index])
				table.remove(bossChoices, index)
			end
			
			--[[local newEnemies = table.random(ogEnemies)
			for _, enemy in ipairs(newEnemies) do
				stage.enemies:add(enemy)
			end]]
		end
	end
end)
callback.register("onGameEnd", function()
	if ogEnemies then
		for stage, savedEnemies in pairs(ogEnemies) do
			for _, enemy in ipairs(stage.enemies:toTable()) do
				stage.enemies:remove(enemy)
			end
			for _, enemy in ipairs(savedEnemies) do
				stage.enemies:add(enemy)
			end
		end
		knownEnemies = {}
		knownBosses = {}
		ogEnemies = nil
	end
end)

local buttons

callback.register("globalRoomStart", function(room)
	if room == rm.WhistlingBasinVariant then
		buttons = {
			obj.ArtifactButton:create(2383, 795),
			obj.ArtifactButton:create(2580, 486)
		}
		buttons[1].xscale = -1
		buttons[1]:set("timer_length", 240)
		buttons[2]:set("timer_length", 240)
	end
end)

local protectorSpawnFunc = setFunc(function(spawn)
	spawn:set("child", obj.Protector.id)
	spawn:set("sound_spawn", Sound.find("GatekeeperSpawn", "Starstorm").id)
	spawn.sprite = Sprite.find("ProtectorSpawn", "Starstorm")
end)

callback.register("onStep", function()
	if Room.getCurrentRoom() == rm.WhistlingBasinVariant then
		local c = 0
		for _, i in ipairs(buttons) do
			if runData.arPursuitComplete then
				i:set("activated", 1)
			elseif i:isValid() and i:get("activated") == 1 then
				c = c + 1
			end
		end
		if c == 2 then
			runData.arPursuitComplete = true
			sfx.Achievement:play()
			if net.host then
				if not global.rormlflag.ss_disable_enemies then
					createSynced(obj.Spawn, 2207, 1002, protectorSpawnFunc)
				else
					obj.PursuitPickup:create(2208, 978)
					local s = obj.EfSparks:create(2208, 978)
					s.sprite = spr.EfRecall
					s.yscale = 1
					sfx.Teleporter:play()
				end
			end
		end
	end
end)

if obj.Protector then
	obj.Protector:addCallback("destroy", function(self)
		if Room.getCurrentRoom() == rm.WhistlingBasinVariant then
			if net.host then
				obj.DisplacementPickup:create(2208, 978)
			end
			local s = obj.EfSparks:create(2208, 978)
			s.sprite = spr.EfRecall
			s.yscale = 1
			sfx.Teleporter:play()
		end
	end)
end
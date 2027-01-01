-- Core
require("resources")
require("mainLibrary")
require("starstorm")

-- Enemies!
if not global.rormlflag.ss_disable_enemies then
	require("Actors.enemies")
end

-- Elites!
require("Gameplay.elites")

-- Items!
require("Misc.itemRemoval")

--if not global.rormlflag.ss_disable_items then -- this flag probably shouldn't be used, might break some stuff, better to just use the item blacklist. --this does indeed break stuff
	require("Items.items")
--end
if not global.rormlflag.ss_disable_relics then -- ditto
	require("Items.relic_items")
end

-- Drones!
if not global.rormlflag.ss_disable_drones then
	require("Actors.dhack")
	require("Actors.dduplicator")
	require("Actors.dshock")
	require("Actors.dshock2")
end

require("Misc.npcItemManager")

-- Survivors!
if not global.rormlflag.ss_disable_survivors then
	require("Survivors.Executioner.survivor")
	require("Survivors.MULE.survivor")
	require("Survivors.Cyborg.survivor")
	require("Survivors.Technician.survivor")
	require("Survivors.Nucleator.survivor")
	require("Survivors.Baroness.survivor")
	require("Survivors.Beastmaster.survivor")
	require("Survivors.Pyro.survivor")
	require("Survivors.DU-T.survivor")
	require("Survivors.Knight.survivor")
	require("Survivors.Seraph.survivor")
	-- February 2021 Poll Survivors
	require("Survivors.Scout.survivor")
	require("Survivors.Mortarman.survivor")
	require("Survivors.Duke.survivor")
	require("Survivors.Brawler.survivor")
	
	require("Survivors.Spectator.survivor")
	--require("Survivors.random") -- Doesn't quite work as i wish it did
end

-- Stages!
require("Stages.stages")

-- Nemesis Manager!
require("Misc.nemesisManager")

-- Events!
require("Misc.eventManager")
require("Gameplay.events")

-- Interactables!
require("Misc.interactableManager")
require("Interactables.interactables")

-- Quests!
require("Misc.questManager")

-- Ethereal Teleporters (Difficulty +)
require("Gameplay.ethereals")
require("Misc.difficultyHover")

-- Artifacts!
if not global.rormlflag.ss_disable_artifacts then
	require("Artifacts.artifacts")
end

-- Multiplayer Pinging!
require("Misc.multiplayerping")

-- Tab Menu!
require("Gameplay.tabmenu")

-- QOL changes!
require("Misc.qols")


-- Skins!
require("Misc.skinManager")
if not global.rormlflag.ss_disable_submenu then
	if not global.rormlflag.ss_disable_skins then
		require("Gameplay.skins")
	end
end

-- Custom Rules!
require("Misc.settingsManager")

-- Achievements!
require("Misc.achievementManager")
if not global.rormlflag.ss_unlock_all then
	require("Misc.achievements")
end
require("Misc.hiddenAchievements")
if global.rormlflag.ss_test then
	require("Misc.achievementTracker")
end
-- Bye :)

if modloader.checkMod("ExtendedMenu") then
	require("Dependencies.extendedMenu")
end

collectgarbage("collect")
callback.register("onStageEntry", function() collectgarbage("collect") end)
-- does this actually help?

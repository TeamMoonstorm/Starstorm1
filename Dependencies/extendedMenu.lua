local envlog = MM.EnvironmentLog.new("The Void", "Special")
envlog.story = "Field Notes: ."
envlog.climate = "Cold, dry"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("The Void", "Starstorm"))
MM.EnvironmentLog.setStage(envlog, Stage.find("Void's Pass", "Starstorm"))

local envlog = MM.EnvironmentLog.new("The Gates", "Special")
envlog.story = "Field Notes: ."
envlog.climate = "Windy"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Void Gates", "Starstorm"))
MM.EnvironmentLog.setStage(envlog, Stage.find("Void Paths", "Starstorm"))
MM.EnvironmentLog.setStage(envlog, Stage.find("Void End", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Far Void", "Special")
envlog.story = "Field Notes: ."
envlog.climate = "Very cold"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("The Void Shop", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Far Void", "Special")
envlog.story = "Field Notes: ."
envlog.climate = "Very cold"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("The Void Shop", "Starstorm"))

local envlog = MM.EnvironmentLog.new("The Red Plane", "Special")
envlog.story = "Field Notes: ."
envlog.climate = "Warm, dry"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("The Red Plane", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Uncharted Mountain", 5)
envlog.story = "Field Notes: ."
envlog.climate = "Freezing, mildly windy"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Uncharted Mountain", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Verdant Woodland", 4)
envlog.story = "Field Notes: ."
envlog.climate = "Humid"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Verdant Woodland", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Slate Mines", 1)
envlog.story = "Field Notes: ."
envlog.climate = "Moist"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Slate Mines", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Torrid Outlands", 3)
envlog.story = "Field Notes: ."
envlog.climate = "Hot, extremely dry"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Torrid Outlands", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Whistling Basin", 2)
envlog.story = "Field Notes: ."
envlog.climate = "Windy, temperate"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Whistling Basin", "Starstorm"))

local envlog = MM.EnvironmentLog.new("Stray Tarn", 6)
envlog.story = "Field Notes: ."
envlog.climate = "Humid"
envlog.sprite = spr.Nothing
envlog.subimage = 1
MM.EnvironmentLog.setStage(envlog, Stage.find("Stray Tarn", "Starstorm"))

-- Survivors

local survlog = MM.SurvivorLog.new("Executioner")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Executioner_Shoot1")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Executioner", "Starstorm"))

survlog = MM.SurvivorLog.new("MULE")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Mule_Shoot3")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("MULE", "Starstorm"))

survlog = MM.SurvivorLog.new("Cyborg")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Cyborg_Shoot1")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Cyborg", "Starstorm"))

survlog = MM.SurvivorLog.new("Technician")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Technician_WalkR")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Technician", "Starstorm"))

survlog = MM.SurvivorLog.new("Nucleator")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Nucleator_Shoot2")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Nucleator", "Starstorm"))

survlog = MM.SurvivorLog.new("Baroness")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Baroness_Shoot2B")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Baroness", "Starstorm"))

survlog = MM.SurvivorLog.new("Chirr")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Beastmaster_Walk")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Chirr", "Starstorm"))

survlog = MM.SurvivorLog.new("Pyro")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Pyro_Shoot1")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Pyro", "Starstorm"))

survlog = MM.SurvivorLog.new("DU-T")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("DU-T_Shoot3")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("DU-T", "Starstorm"))

survlog = MM.SurvivorLog.new("Knight")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Knight_Shoot4")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Knight", "Starstorm"))

survlog = MM.SurvivorLog.new("Seraph")
survlog.story = "Field Notes: Some information."
survlog.sprite = Sprite.find("Seraph_Shoot3_1")
survlog.subimage = 1
MM.SurvivorLog.setSurvivor(survlog, Survivor.find("Seraph", "Starstorm"))

-- Glossary Entries

local entry = MM.GlossaryEntry.new("Ethereal Teleporter", 1)
entry.description = "The &y&Ethereal Teleporter.&!&\n\n-Entity Test: Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."
entry.sprite = Sprite.find("Teleporter_Big", "Starstorm")
entry.animate = false
entry.subimage = 2

entry = MM.GlossaryEntry.new("Activator", 1)
entry.description = ""
entry.sprite = Sprite.find("Activator", "Starstorm")
entry.animate = true
entry.subimage = 1

entry = MM.GlossaryEntry.new("Refabricator", 1)
entry.description = ""
entry.sprite = Sprite.find("Refabricator", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Broken Escape Pod", 1)
entry.description = ""
entry.sprite = Sprite.find("EscapePod", "Starstorm")
entry.animate = false
entry.subimage = 3

entry = MM.GlossaryEntry.new("Shrine of Trial", 1)
entry.description = ""
entry.sprite = Sprite.find("Shrine6", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Shrine of Alignment", 1)
entry.description = ""
entry.sprite = Sprite.find("Shrine7", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Relic Holder", 1)
entry.description = ""
entry.sprite = Sprite.find("RelicChest", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Void Portal", 1)
entry.description = ""
entry.sprite = Sprite.find("VoidPortal", "Starstorm")
entry.animate = true
entry.subimage = 1

entry = MM.GlossaryEntry.new("Void Catalyst", 1)
entry.description = ""
entry.sprite = Sprite.find("VoidCatalyst", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Small Void Chest", 1)
entry.description = ""
entry.sprite = Sprite.find("VoidChestSmall", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Void Chest", 1)
entry.description = ""
entry.sprite = Sprite.find("VoidChest", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Void Relic Holder", 1)
entry.description = ""
entry.sprite = Sprite.find("RelicChest2", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Red Plane Pylon", 1)
entry.description = ""
entry.sprite = Sprite.find("Pylon", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Shocker Drone", 2)
entry.description = ""
entry.sprite = Sprite.find("ShockDroneIdle", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Stunner Drone", 2)
entry.description = ""
entry.sprite = Sprite.find("StunDroneIdle", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Hacking Drone", 2)
entry.description = ""
entry.sprite = Sprite.find("HackDroneIdle", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Duplicator Drone", 2)
entry.description = ""
entry.sprite = Sprite.find("DupDroneIdle", "Starstorm")
entry.animate = false
entry.subimage = 1

entry = MM.GlossaryEntry.new("Poisoning", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("MushIdle")
MM.GlossaryEntry.setElite(entry, EliteType.find("Poisoning", "Starstorm"), Sprite.find("MushPal"))

entry = MM.GlossaryEntry.new("Dazing", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("LampIdle", "Starstorm")
MM.GlossaryEntry.setElite(entry, EliteType.find("Dazing", "Starstorm"), Sprite.find("LampPal", "Starstorm"))

entry = MM.GlossaryEntry.new("Kinetic", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("SpitterIdle")
MM.GlossaryEntry.setElite(entry, EliteType.find("Weakening", "Starstorm"), Sprite.find("SpitterPal"))

entry = MM.GlossaryEntry.new("Gilded", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("GuardIdle")
MM.GlossaryEntry.setElite(entry, EliteType.find("Gilded", "Starstorm"), Sprite.find("GuardPal"))

entry = MM.GlossaryEntry.new("Void", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("NautIdle")
MM.GlossaryEntry.setElite(entry, EliteType.find("Void", "Starstorm"), Sprite.find("NautPal"))

entry = MM.GlossaryEntry.new("Corrosive", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("SuiciderIdle", "Starstorm")
MM.GlossaryEntry.setElite(entry, EliteType.find("Corrosive", "Starstorm"), Sprite.find("SuiciderPal", "Starstorm"))

entry = MM.GlossaryEntry.new("Ethereal", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("JellyDeath")
MM.GlossaryEntry.setElite(entry, EliteType.find("Ethereal", "Starstorm"), Sprite.find("JellyPalette", "Starstorm"))

entry = MM.GlossaryEntry.new("Terminal", 3)
entry.displayName = "Terminal (Relic)"
entry.description = "An elite."
entry.sprite = Sprite.find("ScavengerIdle")
MM.GlossaryEntry.setElite(entry, EliteType.find("Relic", "Starstorm"), Sprite.find("ScavengerPal"))

entry = MM.GlossaryEntry.new("Empyrean", 3)
entry.description = "An elite."
entry.sprite = Sprite.find("SuiciderIdle", "Starstorm")

entry = MM.GlossaryEntry.new("Ultra", 3)
entry.description = "An affix."
entry.sprite = Sprite.find("SuiciderIdle", "Starstorm")
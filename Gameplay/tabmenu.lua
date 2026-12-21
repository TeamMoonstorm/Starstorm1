
-- All info menu data

local items = {}

-- INFO

	-- VANILLA ITEMS
	local specialInfo = {
		[it.BarbedWire] = {maxStack = nil, info = "Deals 50% damage per second to nearby enemies.", stackInfo = "+20% radius, +17% DPS."},
		[it.BitterRoot] = {maxStack = 38, info = "Gain 8% total health.", stackInfo = "+8% total health."},
		[it.BundleofFireworks] = {maxStack = nil, info = "Opening containers shoots out 8 fireworks for 300% damage.", stackInfo = "+2 fireworks."},
		[it.BustlingFungus] = {maxStack = nil, info = "Heal 4.5% HP per second after standing still for 2 seconds.", stackInfo = "+4.5% HP/s."},
		[it.Crowbar] = {maxStack = nil, info = "Deal 50% bonus damage to enemies with more than 80% HP.", stackInfo = "+30% damage."},
		[it.FireShield] = {maxStack = nil, info = "On being hit for 10% or more of your HP, explode for 400% damage.", stackInfo = "+200% damage, +20% knockback."},
		[it.FirstAidKit] = {maxStack = nil, info = "Heal 10 HP 1.1 seconds after being hit.", stackInfo = "+10 HP."},
		[it.Gasoline] = {maxStack = nil, info = "Burn the ground after slaying an enemy for 60% DPS.", stackInfo = "+40% DPS."},
		[it.Headstompers] = {maxStack = nil, info = "Hurt enemies by falling for up to 507% damage. Hold down to increase speed.", stackInfo = "+30% damage."},
		[it.HermitsScarf] = {maxStack = 6, info = "10% chance to dodge an attack.", stackInfo = "+5% chance."},
		[it.LensMakersGlasses] = {maxStack = 14, info = "+7% Critical Strike chance.", stackInfo = "+7% chance."},
		[it.LifeSavings] = {maxStack = nil, info = "Earn +$1 every 3 seconds.", stackInfo = "+$1."},
		[it.MeatNugget] = {maxStack = nil, info = "Enemies have an 8% chance to drop two meat nuggets, which heal 6 HP.", stackInfo = "+6 HP."},
		[it.MonsterTooth] = {maxStack = nil, info = "Slaying an enemy heals you for 10 HP.", stackInfo = "+5 HP."},
		[it.MortarTube] = {maxStack = nil, info = "9% chance to fire a mortar for 170% damage.", stackInfo = "+170% damage."},
		[it.MysteriousVial] = {maxStack = nil, info = "Increases health regeneration by 1.2.", stackInfo = "+1.2 health regeneration."},
		[it.PaulsGoatHoof] = {maxStack = 25, info = "Increases movement speed by 15%.", stackInfo = "+15% movement speed."},
		[it.RustyBlade] = {maxStack = 7, info = "+15% chance on hit to bleed an enemy for 4x35% damage.", stackInfo = "+15% chance."},
		[it.SnakeEyes] = {maxStack = nil, info = "Failing a shrine increases Critical Strike chance by 5% and damage by 1. Stacks up to 6 times. Lost when you succeed.", stackInfo = "+3% chance, +1 damage."},
		[it.SoldiersSyringe] = {maxStack = 13, info = "+15% attack speed.", stackInfo = "+15% attack speed."},
		[it.Spikestrip] = {maxStack = nil, info = "When hit, drop spikestrips that last for 2 seconds. Spikestrips slow enemies by 20% and bleed them for 25% damage.", stackInfo = "+1 second."},
		[it.SproutingEgg] = {maxStack = nil, info = "+2.4 health regeneration after not being hit for 7 seconds.", stackInfo = "+2.4 health regeneration."},
		[it.StickyBomb] = {maxStack = nil, info = "8% chance on hit to stick a bomb to enemies for 140% damage.", stackInfo = "+40% damage."},
		[it.Taser] = {maxStack = nil, info = "7% chance on hit to snare enemies for 1.5 seconds.", stackInfo = "+0.5 seconds."},
		[it.Warbanner] = {maxStack = nil, info = "Drop a banner on level up which increases attack and movement speed by 30%, and damage by 4.", stackInfo = "+40% radius."},

		[it["56LeafClover"]] = {maxStack = 65, info = "Elites have a 4% chance to drop an item when slain.", stackInfo = "+1.5% chance."},
		[it.ArmsRace] = {maxStack = nil, info = "Drones have a 9% chance of firing missiles and mortars.", stackInfo = "+10% chance, +170% mortar damage."},
		[it["AtGMissileMk.1"]] = {maxStack = 10, info = "10% chance on hit to launch a missile for 300% damage.", stackInfo = "+10% chance."},
		[it.BoxingGloves] = {maxStack = nil, info = "15% chance on hit to knock enemies back.", stackInfo = "+6% chance, multiplicatively."},
		[it.ChargefieldGenerator] = {maxStack = nil, info = "Slaying enemies expands a ring which deals 100% DPS for 6 seconds.", stackInfo = "+10% DPS."},
		[it.ConcussionGrenade] = {maxStack = nil, info = "+6% chance on hit to stun enemies for 2 seconds.", stackInfo = "+6% chance, multiplicatively."},
		[it.DeadMansFoot] = {maxStack = nil, info = "Reaching low health drops a poison mine for 4x150% damage.", stackInfo = "+1 poison tick."},
		[it.EnergyCell] = {maxStack = 4, info = "Attack speed increases the lower your health is.", stackInfo = "+20% attack speed."},
		[it.FilialImprinting] = {maxStack = nil, info = "Hatch a creature which drops a buff every 20 seconds.", stackInfo = "+1 creature."},
		[it.FrostRelic] = {maxStack = nil, info = "Slaying enemies surrounds you with 3 icicles. Each icicle deals 33% damage.", stackInfo = "+1 icicle."},
		[it.GoldenGun] = {maxStack = nil, info = "Deal additional damage based on gold, up to 40% at 700 gold (scales over time).", stackInfo = "Halves gold amount needed for max damage."},
		[it.GuardiansHeart] = {maxStack = nil, info = "+60 shield. Recharges after 7 seconds out of combat.", stackInfo = "+60 shield."},
		[it.HarvestersScythe] = {maxStack = nil, info = "+5% Critical Strike chance. Heal 8 HP on Critical Strikes.", stackInfo = "+5% Critical Strike chance, +2 HP."},
		[it.HopooFeather] = {maxStack = nil, info = "Gain an additional jump.", stackInfo = "+1 jump."},
		[it.Infusion] = {maxStack = nil, info = "Slaying an enemy increases total health by 1 permanently.", stackInfo = "+0.5 total health."},
		[it.LeechingSeed] = {maxStack = nil, info = "Dealing damage heals you for 2 HP. Doesn't account for pierce.", stackInfo = "+1 HP."},
		[it.PanicMines] = {maxStack = nil, info = "Drop a mine at low health, dealing 500% damage.", stackInfo = "+1 mine."},
		[it.PredatoryInstincts] = {maxStack = nil, info = "+5% Critical Strike chance. +11% attack speed on Critical Strike, up to 33%.", stackInfo = "+5% Critical Strike chance, +1% attack speed."},
		[it.PrisonShackles] = {maxStack = nil, info = "Slow enemies by 20% on hit.", stackInfo = "+0.5 seconds duration."},
		[it.RedWhip] = {maxStack = 14, info = "+60% movement speed upon leaving combat for 1.5 seconds.", stackInfo = "+37.5% movement speed."},
		[it.RustyJetpack] = {maxStack = 15, info = "Halves gravity, +10% jump height.", stackInfo = "+10% jump height."},
		[it.SmartShopper] = {maxStack = nil, info = "+25% gold from enemies.", stackInfo = "+25% gold."},
		[it.TimeKeepersSecret] = {maxStack = 8, info = "Stops time for 3 seconds upon reaching critical health.", stackInfo = "+1 second."},
		[it.ToughTimes] = {maxStack = nil, info = "Increases Armor by 14.", stackInfo = "+14 Armor."},
		[it.ToxicCentipede] = {maxStack = 1, info = "Infect an enemy on touch, dealing 50% DPS.", stackInfo = "Does not stack."},
		[it.Ukulele] = {maxStack = nil, info = "20% chance on hit to fire chain lightning for 4x33% damage.", stackInfo = "+33% damage."},
		[it["Will-o-the-wisp"]] = {maxStack = nil, info = "33% chance to detonate slain enemies for 250% damage.", stackInfo = "+100% damage."},

		[it.AlienHead] = {maxStack = 3, info = "Decreases all ability cooldowns by 25%.", stackInfo = "Stacks multiplicatively."},
		[it.AncientScepter] = {maxStack = 1, info = "Upgrades your fourth ability.", stackInfo = "Does not stack."},
		[it["AtGMissileMk.2"]] = {maxStack = 15, info = "7% chance on hit to launch 3 missiles dealing 300% damage each.", stackInfo = "+7% chance."},
		[it.BeatingEmbryo] = {maxStack = 4, info = "Use items have a 30% chance of doubling the effect.", stackInfo = "+30% chance."},
		[it.BrilliantBehemoth] = {maxStack = nil, info = "All damage dealt explodes as 20% extra damage.", stackInfo = "+20% damage."},
		[it.CeremonialDagger] = {maxStack = nil, info = "Slain enemies create 4 homing daggers, dealing 100% damage each.", stackInfo = "+2 daggers."},
		[it.DiosFriend] = {maxStack = nil, info = "Gain an extra life.", stackInfo = "+1 life."},
		[it.FiremansBoots] = {maxStack = nil, info = "Leave a trail of fire while walking which deals 35% damage.", stackInfo = "+20% damage."},
		[it.HappiestMask] = {maxStack = nil, info = "Slain enemies become allied ghosts with 70% damage for 15 seconds.", stackInfo = "+20 HP, +30 damage."},
		[it.HeavenCracker] = {maxStack = 4, info = "Every fourth basic attack pierces enemies.", stackInfo = "Reduces the amount of attacks required by 1."},
		[it["Hyper-Threader"]] = {maxStack = nil, info = "Every attack fires a laser, bouncing for 40% damage to 2 enemies.", stackInfo = "+1 bounce."},
		[it.InterstellarDeskPlant] = {maxStack = nil, info = "Spawn an alien plant when slaying an enemy which heals you for 8 HP when collected.", stackInfo = "+3 HP."},
		[it.LaserTurbine] = {maxStack = nil, info = "Abilities charge a generator. When full, fire a laser dealing 2000% damage.", stackInfo = "Increases charge per ability."},
		[it.OldBox] = {maxStack = nil, info = "Drop a box at low health, fearing enemies for 2 seconds.", stackInfo = "+1 second."},
		[it.Permafrost] = {maxStack = nil, info = "6% chance on hit to freeze enemies for 1.5 seconds.", stackInfo = "+6% chance."},
		[it.PhotonJetpack] = {maxStack = nil, info = "Fly for up to 1.6 seconds. Charges while not in use.", stackInfo = "+0.8 seconds."},
		[it.PlasmaChain] = {maxStack = nil, info = "Chance on hit to tether onto enemies, dealing 60% DPS.", stackInfo = "Increases max tethers by 1."},
		[it.RapidMitosis] = {maxStack = nil, info = "Reduces use item cooldown by 25%.", stackInfo = "Stacks multiplicatively."},
		[it.RepulsionArmor] = {maxStack = 5, info = "After taking 6 hits, reduces incoming damage by 83% for 3 seconds.", stackInfo = "+1 second."},
		[it.ShatteringJustice] = {maxStack = nil, info = "Reduces enemy Armor by 5, up to 25.", stackInfo = "+0.5 second duration."},
		[it.TelescopicSight] = {maxStack = 5, info = "1% chance to instantly slay an enemy.", stackInfo = "+0.5% chance."},
		[it.TeslaCoil] = {maxStack = nil, info = "Shock nearby enemies for 150% damage.", stackInfo = "+50% damage."},
		[it.Thallium] = {maxStack = 1, info = "10% chance on hit to slow enemies by 100% and deal 500% as damage over time.", stackInfo = "Does not stack."},
		[it.TheHitList] = {maxStack = nil, info = "Randomly marks an enemy. Slaying marked enemies permanently increases damage by 0.5, up to 20.", stackInfo = "+1 marked enemy."},
		[it.TheOlLopper] = {maxStack = 8, info = "Deal Critical Strikes to enemies below 9% health.", stackInfo = "+4% minimum health."},
		[it.WickedRing] = {maxStack = nil, info = "Critical Strikes reduce all ability cooldowns by 1 second.", stackInfo = "+1 second, +6% Critical Strike chance."},

		[it.BurningWitness] = {maxStack = nil, info = "Slaying an enemy grants a fire trail that gives +30% movement speed speed and +1 damage for 6 seconds.", stackInfo = "+2 seconds."},
		[it.ColossalKnurl] = {maxStack = nil, info = "Increases health by 40, health regeneration by 1.2, and Armor by 6.", stackInfo = "+40 health, +1.2 health regeneration, +6 Armor."},
		[it.IfritsHorn] = {maxStack = nil, info = "8% chance on hit to create a fire wave, hitting enemies for 220% damage.", stackInfo = "+30% damage."},
		[it.ImpOverlordsTentacle] = {maxStack = nil, info = "Spawn an imp minion.", stackInfo = "+1 Imp."},
		[it.LegendarySpark] = {maxStack = nil, info = "8% chance on hit to spawn two sparks on attacking enemies for 100% damage each.", stackInfo = "+1 spark."},

		[it.SmallEnigma] = {maxStack = nil, info = "Reduces cooldown of use items by 5%.", stackInfo = "+5% cooldown reduction."},
		[it.Keycard] = {maxStack = 4, info = "Opens locked doors on the UES Contact Light.", stackInfo = "Open more doors."},
		[it["WhiteUndershirt(M)"]] = {maxStack = nil, info = "Increases Armor by 3.", stackInfo = "+3 Armor.'"},

		-- STARSTORM ITEMS
		[it.DetritiveTrematode] = {maxStack = 35, info = "Enemies receive damage over time upon dropping below 3% health.", stackInfo = "Increases health threshold."},
		[it.DormantFungus] = {maxStack = nil, info = "Regenerates 2% of your total health every second while moving.", stackInfo = "Increases health amount multiplicatively."},
		[it.ArmedBackpack] = {maxStack = 14, info = "18.5% chance on hit of firing a bullet behind you for 150% damage.", stackInfo = "+6.5% chance."},
		[it.BrassKnuckles] = {maxStack = nil, info = "Deal 40% extra damage to enemies at close range.", stackInfo = "+45% radius."},
		[it.Diary] = {maxStack = nil, info = "Earn 0.84 experience per second.", stackInfo = "+0.84 experience per second."},
		[it.DistinctiveStick] = {maxStack = nil, info = "Grows a tree nearby Teleporters, healing nearby players.", stackInfo = "+36% radius."},
		[it.Fork] = {maxStack = nil, info = "Increases base damage by 3.", stackInfo = "+3 base damage."},
		[it.IceTool] = {maxStack = "Increases speed up to 250%.", info = "Gain an extra jump while in contact with a wall. Increases speed while climbing by 50%.", stackInfo = "+1 jump, +50% speed."},
		[it.Malice] = {maxStack = nil, info = "Damage dealt spreads to a nearby enemy for 45% damage.", stackInfo = "+1 target, +13% radius."},
		--[it.Gift Card] = {maxStack = 12, info = "15% chance for on-hit effects to roll twice.", stackInfo = "+8% chance."},
		[it.CoffeeBag] = {maxStack = nil, info = "Increases movement speed by 7.5% and attack speed by 7.5%.", stackInfo = "+7.5% movement speed, +7.5% attack speed."},
		[it.WonderHerbs] = {maxStack = nil, info = "Increases healing from all sources by 12%.", stackInfo = "+12% healing from all sources."},
		[it.Needles] = {maxStack = 49, info = "4% chance on hit to mark enemies for 100% Critical Strike chance. Lasts 3 seconds.", stackInfo = "+2% mark chance."},
		[it.GuardingAmulet] = {maxStack = nil, info = "Reduces damage taken from behind you by 30%.", stackInfo = "Reduces damage multiplicatively."},
		[it.MoltenCoin] = {maxStack = nil, info = "7% chance on hit to incinerate enemies for 120% damage over 3 seconds and earn $1.", stackInfo = "+40% damage, +2 seconds, +$1."},
		[it.X4Stimulant] = {maxStack = nil, info = "Decreases secondary skill cooldown by 10%.", stackInfo = "-10% multiplicatively."},
		
		[it.StrangeCan] = {maxStack = 20, info = "8.5% chance on hit to intoxicate enemies for damage based on target's max HP every 90 seconds.", stackInfo = "+5% chance."},
		[it.BrokenBloodTester] = {maxStack = nil, info = "Earn $2 for every 15 HP regenerated.", stackInfo = "+$2."},
		[it.Balloon] = {maxStack = nil, info = "Decreases your gravity by 25%.", stackInfo = "-25% multiplicatively."},
		[it.PrototypeJetBoots] = {maxStack = nil, info = "Explode on jump for 150% damage.", stackInfo = "+100% damage."},
		[it.PoisonousGland] = {maxStack = nil, info = "Getting hit while at full health creates a cloud of poison for 300% DPS. Lasts 5 seconds.", stackInfo = "+150% DPS."},
		[it.LowQualitySpeakers] = {maxStack = nil, info = "Gain 55% movement speed while at or below 50% HP.", stackInfo = "+35% speed."},
		[it.Roulette] = {maxStack = nil, info = "Get a random buff that changes every minute.", stackInfo = "Increases buff value by 40%."},
		[it.CrowningValiance] = {maxStack = nil, info = "All stats are increased when a boss is nearby.", stackInfo = "Further increases stats."},
		[it.MetachronicTrinket] = {maxStack = "Down to 15 seconds.", info = "Reduces Teleporter charge time by 10 seconds.", stackInfo = "-10 seconds."},
		[it.HottestSauce] = {maxStack = nil, info = "Activating a use item burns the ground and all nearby enemies for 5 seconds.", stackInfo = "+4 seconds."},
		[it.VoltaicGauge] = {maxStack = nil, info = "Slaying elites generates orbs that grant 15 temporary shield when picked up.", stackInfo = "+10 shield."},
		[it.WatchMetronome] = {maxStack = nil, info = "Standing still for up to 4 seconds charges bonus movement speed for up to 2 seconds.", stackInfo = "+2 second duration."},
		[it.CrypticSource] = {maxStack = nil, info = "Changing direction creates bursts of energy that deal 70% damage.", stackInfo = "+55% damage."},
		[it.FieldAccelerator] = {maxStack = 20, info = "Teleporters charge 100% faster when no enemies are around.", stackInfo = "+100% speed."},
		[it.GoldMedal] = {maxStack = 10, info = "Interacting with objects heals you over 3 seconds.", stackInfo = "+2 seconds."},
		[it.HuntersSigil] = {maxStack = nil, info = "Standing still increases Armor by 15 and Critical Strike chance by 25%.", stackInfo = "+10 Armor, +20% Critical Strike chance."},
		[it.Willojelly] = {maxStack = nil, info = "Slaying enemies creates an electric discharge dealing 100% damage.", stackInfo = "+40% damage."},
		[it.Vaccine] = {maxStack = nil, info = "On receiving a debuff, 20% chance to negate it and earn a 20% attack speed, 20% move speed and 10% healing buff instead.", stackInfo = "Increases negate chance multiplicatively."},
		[it.StickyOverloader] = {maxStack = 7, info = "Attacking an enemy charges damage by 32%, up to 800%. Stop attacking for one second to unleash the damage.", stackInfo = "Increases damage charge by 32%."},
		[it.BSuperfood] = {maxStack = nil, info = "Heal 400% faster for 4 seconds after staying below 20% hp for 4 seconds..", stackInfo = "Increases healing by another 200%"},
		
		[it.NkotasHeritage] = {maxStack = nil, info = "Creates a free chest on level up.", stackInfo = "Increases chances of a higher rarity chest."},
		[it.DroidHead] = {maxStack = nil, info = "Spawn an attack drone for 11 seconds after slaying elite enemies.", stackInfo = "+4 seconds."},
		[it.GreenChocolate] = {maxStack = 5, info = "Receiving 15% or more of your health as damage increases your Critical Strike chance and damage for 5 seconds.", stackInfo = "+4 seconds."},
		[it.ErraticGadget] = {maxStack = nil, info = "Critical Strikes deal 50% extra damage.", stackInfo = "+50% damage."},
		[it.Insecticide] = {maxStack = nil, info = "All attacks poison enemies for 17.5% damage over 4 seconds.", stackInfo = "+2 seconds."},
		[it.BabysToys] = {maxStack = nil, info = "Go back 3 levels while keeping all your stats.", stackInfo = "-3 levels."},
		[it.CompositeInjector] = {maxStack = nil, info = "Merge one dropped use item with the one equipped.", stackInfo = "+1 merge."},
		[it.SwiftSkateboard] = {maxStack = 5, info = "You can move while using any skill. Using a skill grants 100% movement speed", stackInfo = "+70% movement speed while using a skill."},
		[it.JudderingEgg] = {maxStack = nil, info = "A baby wurm protects you, attacking surrounding enemies for 10x90% damage.", stackInfo = "+1 baby wurm."},
		[it.PortableReactor] = {maxStack = 8, info = "Become invincible for 40 seconds after entering a stage.", stackInfo = "+15 seconds."},
		[it.BaneFlask] = {maxStack = 8, info = "All attacks apply Bane, dealing 30% damage every 2 seconds. Debuffs spread to nearby enemies when slain.", stackInfo = "Increases range of spread by 100%."},
		[it.GalvanicCore] = {maxStack = 8, info = "10% chance on hit to stun. Stunned enemies debuff all nearby enemies, reducing their HP by 20%, movement speed by 0.8, and damage by 30%.", stackInfo = "+7% chance, +30% debuff range."},
		[it.GemBreacher] = {maxStack = nil, info = "Critical Strikes give you +3 temporary shield, up to 500.", 
		stackInfo = "+500 shield cap."},
		[it.ReflexPlus] = {maxStack = nil, info = "Tap a horizontal direction twice to dash for brief immunity, up to 3 charges. Recharges every 4 seconds", stackInfo = "20% faster recharge, multiplicatively."},
		[it["3DVisor"]] = {maxStack = nil, info = "On activating the teleporter, all previously existing enemies are marked for an instakill for 12 seconds.", stackInfo = "+7 seconds."},
		
		[it.ShellPiece] = {maxStack = nil, info = "Gain immunity for 3 seconds near death (once per stage).", stackInfo = "+1 time per stage."},
		[it.ToxicTail] = {maxStack = nil, info = "Spawn two friendly boars.", stackInfo = "+2 boars."},
		[it.ScaldingScale] = {maxStack = nil, info = "Increases Armor by 60.", stackInfo = "+60 Armor."},
		[it.UnearthlyLamp] = {maxStack = nil, info = "Every other attack fires a haunted projectile dealing 100% damage.", stackInfo = "+1 projectile."},
		[it.LifetimeFortune] = {maxStack = nil, info = "For every $10,000 collected, gain a 50% damage and health buff for 30 seconds.", stackInfo = "+30 seconds."},
		[it.BeatingHeart] = {maxStack = nil, info = "Get another chance at life after all players are dead. Single use per stack.", stackInfo = "+1 use."},
		[it.AnimatedMechanism] = {maxStack = nil, info = "Shoot a projectile at the nearest enemy every 3 seconds for 200% damage. Shoots faster at low health.", stackInfo = "+100% damage."},
		[it.RegurgitatedRock] = {maxStack = nil, info = "After standing idle for 2 seconds, burrow underground, becoming invincible for 2.5 seconds.", stackInfo = "+2.5 seconds of invincibility."},
		
		[it.RelicForce] = {maxStack = nil, info = "All skills deal an extra attack for 100% damage, BUT cooldown durations are increased by 40%.", stackInfo = "Stacks multiplicatively."},
		--[it.Relic of Gratification] = {maxStack = nil, info = "Enemies drop 150% experience and gold, BUT enemies deal 150% damage to you.", stackInfo = "Stacks multiplicatively."},
		[it.RelicMass] = {maxStack = nil, info = "Increases health by 100%, BUT your movement has momentum.", stackInfo = "+100% health, slower momentum buildup."},
		[it.RelicDuality] = {maxStack = nil, info = "All attacks deal blazing damage over time, BUT all damage taken freezes you.", stackInfo = "Increases the duration of both effects."},
		[it.RelicTermination] = {maxStack = nil, info = "Slaying a marked enemy earns you an item, BUT failing to do so increases its power.", stackInfo = "Decreased mark duration, increased frequency."},
		[it.RelicVitality] = {maxStack = nil, info = "Increases health regeneration by 12, BUT reduces health by 75%.", stackInfo = "Stacks multiplicatively."},
		[it.RelicExtinction] = {maxStack = 10, info = "A black hole follows you that deals extreme damage, BUT it can also damage you.", stackInfo = "Increases size."},
		[it.RelicEchelon] = {maxStack = nil, info = "Activating use items grants a buff that boosts HP by 5000 and base damage by 150\nfor 8 seconds, BUT increases use item cooldown by 15% each use.", stackInfo = "+6 seconds, +15% cooldown."},
		
		[it.StirringSoul] = {maxStack = 1, info = "Slain enemies leave a soul that has a chance to turn into an item on contact.", stackInfo = "Doesn't stack."},
		[it.Augury] = {maxStack = 1, info = "Receiving damage charges dark energy. Unleash a devastating blackout on full charge.", stackInfo = "Doesn't stack."},
		[it.YearningDemise] = {maxStack = 1, info = "Picking up items deals 5,000% damage to nearby enemies.", stackInfo = "Doesn't stack."},
		[it.EntangledEnergy] = {maxStack = 1, info = "Create an energetic discharge if 4 or more enemies stand in a line in front of you.", stackInfo = "Doesn't stack."},
		[it.ThrivingGrowth] = {maxStack = 1, info = "Nearby enemy deaths sprout flowers which heal and buff you.", stackInfo = "Doesn't stack."},
		[it.OraclesOrdeal] = {maxStack = 1, info = "Points of interest are pointed to by arrows.", stackInfo = "Doesn't stack."},
		[it.BleedingContract] = {maxStack = nil, info = "Restart the stage on death. Consumed on activation.", stackInfo = "+1 use."},
		[it.NucleusGems] = {maxStack = 1, info = "Gold drops become sharp gems, dealing 25% damage on contact with enemies.", stackInfo = "Doesn't stack."},
		[it.Remuneration] = {maxStack = 1, info = "Each stage entry offers you three choices.", stackInfo = "Doesn't stack."},
		[it.AllHoldingHand] = {maxStack = 1, info = "Activating the teleporter offers you a random super-buff.", stackInfo = "Doesn't stack."},
		[it.InnocentsInjury] = {maxStack = 1, info = "Receiving damage burns nearby enemies for double the damage.", stackInfo = "Doesn't stack."},
		[it.SacredIngredient] = {maxStack = 1, info = "Gain unlimited attempts at shrines.", stackInfo = "Doesn't stack."},
		
		[it.CurseConfusion] = {maxStack = nil, info = "Controls are temporarily inverted every minute.", stackInfo = "Halves the time threshold."},
		[it.CurseAffliction] = {maxStack = 5, info = "Falling below 50% health gives negative regeneration.", stackInfo = "+15% health threshold."},
		[it.CurseImpairment] = {maxStack = nil, info = "33% chance to miss an attack.", stackInfo = "Increases chances multiplicatively."},
		[it.CurseMisfortune] = {maxStack = 2, info = "Reduce the rarity of nearby items, rerolling them.", stackInfo = "Items always reroll at common rarity."},
		[it.CurseMortality] = {maxStack = nil, info = "Consecutive hits deal more damage to you.", stackInfo = "Increases time frame for consecutive hits."},
		[it.CursePoverty] = {maxStack = nil, info = "Lose gold every second.", stackInfo = "Increases amount of gold lost."}
	}
	
	if disabledstacks then
		specialInfo[it.RedWhip] = {maxStack = 1, info = "+60% movement speed upon leaving combat for 1.5 seconds.", stackInfo = "Doesn't stack."}
		specialInfo[it.DiosFriend] = {maxStack = 1, info = "Gain an extra life.", stackInfo = "Doesn't stack."}
	end
	if global.rormlflag.ss_og_spikestrip then
		specialInfo[it.Spikestrip] = {maxStack = nil, info = "When hit, drop spikestrips that last for 2 seconds. Spikestrips slow enemies by 20%.", stackInfo = "+1 second."}
	end
	if not global.rormlflag.ss_og_snakeeyes then
		specialInfo[it.SnakeEyes] = {maxStack = nil, info = "Failing a shrine increases Critical Strike chance by 5%. Stacks up to 6 times. Lost when you succeed.", stackInfo = "+3% chance."}
	end

export("TabMenu")
function TabMenu.setItemInfo(item, maxStack, info, stackInfo)
	if isa(item, "Item") then 
		--local name = item:getName()
		
		specialInfo[item] = {maxStack = maxStack, info = info, stackInfo = stackInfo}
	else
		error("First argument must be an item.", 2)
	end
end

callback.register("postLoad", function()
	for n, namespace in pairs(namespaces) do
		for i, item in ipairs(Item.findAll(namespace)) do
			table.insert(items, item)
		end
	end
end)

callback.register("onPlayerInit", function(player)
	player:getData().items = {}
	player:getData().lastItemCounts = {}
	player:getData().totalKills = 0
	player:getData().totalPlayerKills = 0
end)

callback.register("onPlayerStep", function(player)
	local playerData = player:getData()
	for i, item in ipairs(items) do
		local itCount = player:countItem(item)
		if itCount > 0 then
			local add = true
			
			local itemToAdd = {item = item, count = itCount}
			for i2, playerItem in ipairs(playerData.items) do
				if playerItem.item == itemToAdd.item then
					playerItem.count = itemToAdd.count
					add = false
					break
				end
			end
			if add then
				table.insert(playerData.items, itemToAdd)
			end
			
			playerData.lastItemCounts[item] = itCount
		elseif playerData.lastItemCounts[item] then
			playerData.lastItemCounts[item] = nil
			local index = nil
			for i, iitem in ipairs(playerData.items) do
				if iitem.item == item then
					index = i
					break
				end
			end
			if index then
				table.remove(playerData.items, index)
			end
		end
		
	end
end)

callback.register("preHit", function(damager, hit)
	if hit and hit:isValid() then
		local parent = damager:get("parent")
		if parent then
			local parent = Object.findInstance(parent) 
			if parent and parent:isValid() then
				hit:getData().lastHit = parent
			end
		end
	end
end)

callback.register("onStageEntry", function()
	obj.P.sprite = spr.GManIdle -- i think this is done merely for a pvp edge case, awkward
end)

callback.register("onNPCDeath", function(npc)
	if npc and npc:isValid() and not npc:getData().isDummy then
		local lastHit = npc:getData().lastHit
		if lastHit and lastHit:isValid() then
			if lastHit:getData().totalKills then
				lastHit:getData().totalKills = lastHit:getData().totalKills + 1
				syncInstanceData:sendAsHost(net.ALL, nil, lastHit:getNetIdentity(), "totalKills", lastHit:getData().totalKills)
			end
		else
			local nearestPlayer = obj.P:findNearest(npc.x, npc.y)
			if nearestPlayer and nearestPlayer:isValid() then
				nearestPlayer:getData().totalKills = nearestPlayer:getData().totalKills + 1
				syncInstanceData:sendAsHost(net.ALL, nil, nearestPlayer:getNetIdentity(), "totalKills", nearestPlayer:getData().totalKills)
			end
		end
	end
end)

-- Sync Kill
local syncpvpKill = net.Packet.new("SSPVPKill", function(player, killer, killed, pinst, kinst)
	if killer and killed and pinst and kinst then
		local pres, kres = pinst:resolve(), kinst:resolve()
		if pres and pres:isValid() and kres and kres:isValid() then
			table.insert(global.pvpKills, {killer = killer, killed = killed, pinst = pres, kinst = kres})
		else
			table.insert(global.pvpKills, {killer = killer, killed = killed})
		end
	end
end)

callback.register("onPlayerDeath", function(player)
	if global.pvp and net.host then
		local lastHit = player:getData().lastHit
		if lastHit and lastHit:isValid() then
			if lastHit:getData().totalKills then
				lastHit:getData().totalKills = lastHit:getData().totalKills + 1
				syncInstanceData:sendAsHost(net.ALL, nil, lastHit:getNetIdentity(), "totalKills", lastHit:getData().totalKills)
			end
			if lastHit ~= player and lastHit:getData().totalPlayerKills then
				lastHit:getData().totalPlayerKills = lastHit:getData().totalPlayerKills + 1
				syncInstanceData:sendAsHost(net.ALL, nil, lastHit:getNetIdentity(), "totalPlayerKills", lastHit:getData().totalPlayerKills)
			end
			
			local pname, kname = lastHit:get("name") or "Unknown", player:get("name") or "Unknown"
			if net.online then
				pname, kname = lastHit:get("user_name") or lastHit:get("name") or "Unknown", player:get("user_name") or "Unknown"
			end
			local pinst, kinst = lastHit, player
			syncpvpKill:sendAsHost(net.ALL, nil, pname, kname, pinst:getNetIdentity(), kinst:getNetIdentity())
			table.insert(global.pvpKills, {killer = pname, killed = kname, pinst = pinst, kinst = kinst})
			if isa(lastHit, "PlayerInstance") then
				obj.P.sprite = lastHit:getSurvivor().idleSprite
			end
		else
			local nearestPlayer = nil
			for _, pplayer in ipairs(obj.P:findAll()) do
				if pplayer ~= player and pplayer:get("dead") == 0 and pplayer:get("team") ~= player:get("team") then
					local dis = distance(pplayer.x, pplayer.y, player.x, player.y)
					if not nearestPlayer or dis < nearestPlayer.dis then
						nearestPlayer = {dis = dis, inst = pplayer}
					end
				end
			end
			if nearestPlayer and nearestPlayer.inst:isValid() then
				nearestPlayer.inst:getData().totalKills = nearestPlayer.inst:getData().totalKills + 1
				nearestPlayer.inst:getData().totalPlayerKills = nearestPlayer.inst:getData().totalPlayerKills + 1
				syncInstanceData:sendAsHost(net.ALL, nil, nearestPlayer.inst:getNetIdentity(), "totalPlayerKills", nearestPlayer.inst:getData().totalPlayerKills)
				
				local pname, kname = nearestPlayer.inst:get("name"), player:get("name")
				if net.online then
					pname, kname = nearestPlayer.inst:get("user_name"), player:get("user_name")
				end
				local pinst, kinst = nearestPlayer.inst, player
				syncpvpKill:sendAsHost(net.ALL, nil, pname, kname, pinst:getNetIdentity(), kinst:getNetIdentity())
				table.insert(global.pvpKills, {killer = pname, killed = kname, pinst = pinst, kinst = kinst})
				obj.P.sprite = nearestPlayer.inst:getSurvivor().idleSprite
			end
		end
	end
end)

local windowSize = 1

local xOffset = 100
local yOffset = 100

local sprDead = Sprite.load("Dead_Player", "Gameplay/deadPlayer", 1, 5, 4)

callback.register("onGameStart", function()
	for p, player in ipairs(misc.players) do
		if not net.online and table.maxn(misc.players) > 1 then
			player:getData().displayName = player:get("user_name").." "..p
		else
			player:getData().displayName = player:get("user_name")
		end
	end
end)
callback.register("postSelection", function()
	for p, player in ipairs(misc.players) do
		if not net.online and table.maxn(misc.players) > 1 then
			player:getData().displayName = player:get("user_name").." "..p
		else
			player:getData().displayName = player:get("user_name")
		end
	end
end)

local bind, padBind = "tab", "stickr"

callback.register("onLoad", function()
	local flags = modloader.getFlags()
	for _, flag in ipairs(flags) do
		if string.find(flag, "ss_menubind_") then
			local s = string.gsub(flag, "ss_menubind_", "")
			if type(s) == "string" then
				print("Starstorm: Found menu keybind: "..s)
				bind = s
			else
				error("Invalid menu bind key! Check ModLoader flags!")
			end
			break
		elseif string.find(flag, "ss_menubind2_") then
			local s = string.gsub(flag, "ss_menubind2_", "")
			if type(s) == "string" then
				print("Starstorm: Found gamepad menu keybind: "..s)
				padBind = s
			else
				error("Invalid gamepad menu keybind! Check ModLoader flags!")
			end
			break
		end
	end
end)

local cc = false
local itemsHidden = false

callback.register("onHUDDraw", function()
	if windowSize == 1 and xOffset < 100 then
		xOffset = xOffset + 10
		yOffset = yOffset + 10
	elseif windowSize == 2 and xOffset > 10 then
		xOffset = xOffset - 10
		yOffset = yOffset - 10
	end
	
	
	local keyBind = bind
	if net.online and bind == "tab" then
		keyBind = "shift"
	end
	
	local altInput = nil
	for _, player in ipairs(misc.players) do
		local gamepad = input.getPlayerGamepad(player)
		if gamepad then
			altInput = input.checkGamepad(padBind, gamepad)
		end
	end
	
	local mx, my = input.getMousePos(true)
	
	local hover = nil
	
	if getRule(5, 7) == true and global.inGame then
		if input.checkKeyboard(keyBind) == input.HELD or altInput == input.HELD then
			
			if yOffset < 50 then
				if not cc then
					cc = true
					misc.hud:set("show_gold", 0)
					misc.hud:set("show_boss", 0)
					misc.hud:set("show_skills", 0)
					misc.hud:set("show_time", 0)
					misc.hud:set("show_items", 0)
				end
			end
			
			local w, h = graphics.getGameResolution()
			local scale = h / (1080 / 3)
			
			local textsize = 1
			if scale > 2 then
				textsize = 2
			end
			
			local xx = xOffset * scale
			local yy = yOffset * scale
			
			local playerAmount = #misc.players
			
			local xxi = xx + (w / 5)
			local block = (h - (yy * 2)) / playerAmount
			if block < 35 then windowSize = 2 end
			
			for p, player in ipairs(misc.players) do
				if player:isValid() then
					local itemScale = scale

					local blockBegin = (block * (p - 1)) 
					local yyy = yy + blockBegin
					local itemSize = 28 * itemScale
					
					graphics.alpha(0.32)
					graphics.color(Color.fromHex(0x1A1A1A))
					graphics.rectangle(xx, yyy, w - xx, yyy + block)
					graphics.alpha(0.9)
					graphics.color(Color.fromHex(0x332B3C))
					graphics.rectangle(xx + (w / 6), yyy + 3, w - xx - 3, yyy + block - 3)
					graphics.rectangle(xx + (w / 6) - 25 - (12 * scale), yyy + 3, xx + (w / 6) - 1, yyy + (10 * scale), false)
					
					-- IMAGE
					if player:get("dead") == 1 then
						graphics.drawImage{
							image = sprDead,
							subimage = player.subimage,
							color = player.blendColor,
							alpha = player.alpha,
							x = xx + (w / 24.5),
							y = yyy + (13 * scale),
							xscale = player.xscale,
							yscale = player.yscale,
							scale = scale
						}
					else
						graphics.drawImage{
							image = player.sprite,
							subimage = player.subimage,
							color = player.blendColor,
							alpha = player.alpha,
							x = xx + (player.sprite.xorigin * player.xscale) - ((player.sprite.width / 2) * player.xscale) + (w / 24.5),
							y = yyy + (13 * scale) - ((player.sprite.height * math.abs(player.yscale)) / 2) + player.sprite.yorigin,
							xscale = player.xscale,
							yscale = player.yscale,
							scale = scale
						}
						if (player:getSurvivor() == sur.Huntress or player:getSurvivor() == sur.pyro)  and player:get("half") == 1 then
							graphics.drawImage{
								image = Sprite.fromID(player:get("sprite_index2")) or spr.Nothing,
								subimage = player:get("image_index2"),
								color = player.blendColor,
								alpha = player.alpha,
								x = xx + (player.sprite.xorigin * player.xscale) - ((player.sprite.width / 2) * player.xscale) + (w / 24.5),
								y = yyy + (13 * scale) - ((player.sprite.height * math.abs(player.yscale)) / 2) + player.sprite.yorigin,
								xscale = player:get("image_xscale2"),
								yscale = player.yscale,
								scale = scale
							}
						end
					end
					
					-- NAME
					graphics.color(Color.WHITE)
					graphics.alpha(0.9)
					if table.maxn(misc.players) > 1 then
						graphics.color(playerColor(player, p))
						graphics.print(player:getData().displayName or "Player", xx + 8, yyy + (29 * scale), textsize, graphics.ALIGN_LEFT, graphics.ALIGN_CENTRE)
					end
					
					-- PING
					if net.online then
						local ping = player:get("ping")
						if ping == "---" then
							local checks = 0
							for p, player in ipairs(misc.players) do
								if player:isValid() and player:get("ping") == "---" then
									checks = checks + 1
								end
							end
							if checks == 1 then
								ping = "(HOST)"
							end
						end
						graphics.color(Color.WHITE)
						graphics.alpha(0.6)
						graphics.print(ping, xx + (w / 6), yyy + (29 * scale), textsize, graphics.ALIGN_RIGHT, graphics.ALIGN_CENTRE)
					end
					
					-- OTHER STATS
					local stats = {}
					
					if playerAmount < 4 or windowSize == 2 and playerAmount < 6 then
						
					else
						table.insert(stats, {"HP: ", math.ceil(player:get("hp")), "Total health points."})
						table.insert(stats, {"MaxHP: ", math.ceil(player:get("maxhp")), "Maximum health points."})
						table.insert(stats, {"Level: ", player:get("level"), "The player's level."})
					end
					if global.versus then
						if global.pvp then
							table.insert(stats, {"Kills: ", player:getData().totalPlayerKills, "Total players killed in this match."})
						else
							table.insert(stats, {"Kills: ", player:getData().totalKills, "Total kills in this run."})
						end
					else
						table.insert(stats, {"Kills: ", player:getData().totalKills, "Total kills in this run."})
						if global.pvp then
							table.insert(stats, {"Player Kills: ", player:getData().totalPlayerKills, "Total player kills in this run."})
						end
					end
					
					table.insert(stats, {"Damage: ", math.floor(player:get("damage")), "Damage dealt at 100%."})
					table.insert(stats, {"Attack Spd: ", math.round(player:get("attack_speed") * 100).."%", "The speed of attacks."})
					table.insert(stats, {"Armor: ", math.floor(player:get("armor")), "Damage reduction."})
					table.insert(stats, {"Speed: ", (math.floor(math.abs(player:get("pHspeed")) * 10) / 10), "Movement speed."})
					table.insert(stats, {"Crit Chance: ", math.min(math.floor(player:get("critical_chance")), 100).."%", "Chance to deal double damage."})
					table.insert(stats, {"Regen: ", (math.floor(player:get("hp_regen") * 600) / 10).."HP/s", "Health regenerated per second."})
					
					local yyv = ((30 + (8)) * scale)
					if yyv >= block - (20 * scale) then
						if mx >= xx and mx <= xx + (w / 6)
						and my >= yyy + 3 and my <= yyy + block - 3 then
							local info = ""
							for i, stat in ipairs(stats) do
								info = info..stat[1]..stat[2]
								if i < #stats then info = info.."\n" end
							end
							hover = {item = {displayName = "Stats:"}, info = {info = info}, color = Color.fromHex(0xDFE567)}
							--[[if input.checkMouse("left") == input.PRESSED then
								log("Run seed: "..getSeed())
							end]]
						end
					end
					
					for i, stat in ipairs(stats) do
						local yy = ((30 + (8 * i)) * scale)
						graphics.color(Color.WHITE)
						graphics.alpha(0.4)
						if yy < block - (20 * scale) then
							if mx >= xx + 8 and mx <= xx + 8 + graphics.textWidth(stat[1]..stat[2], textsize)
							and my >= yyy + yy - (3 * scale) and my <= yyy + yy + (4 * scale) then
								hover = {item = {displayName = stat[3]}, info = {info = ""}, color = Color.WHITE}
								graphics.alpha(1)
							end
							graphics.print(stat[1]..stat[2], xx + 8, yyy + yy, textsize, graphics.ALIGN_LEFT, graphics.ALIGN_CENTRE)
						else
							break
						end
					end
					
					if playerAmount < 4 or windowSize == 2 and playerAmount < 6 then
						-- HEALTH
						local staty = (block - (10 * scale))
						graphics.alpha(0.6)
						customBar(xx + 6, yyy + staty - (5 * scale), xx + (w / 6) - 6, yyy + staty + (1 * scale), player:get("hp"), player:get("maxhp"), true, Color.fromGML(player:get("hud_health_color")))
						graphics.color(Color.WHITE)
						graphics.print(math.floor(player:get("hp")).."/"..player:get("maxhp"), xx + (w / 11.5), yyy + staty - (1.5 * (scale - 1)), textsize, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)
						
						-- EXPERIENCE
						customBar(xx + 6, yyy + staty + (3 * scale), xx + (w / 6) - 6, yyy + staty + (5 * scale), player:get("expr"), player:get("maxexp"), true, Color.fromHex(0xA8DFDA))
						graphics.color(Color.WHITE)
						graphics.print("level "..player:get("level"), xx + (w / 11.5), yyy + staty + (4.5 * (scale)) + 1 - 0.5 * scale, 3, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)
					end
					
					-- DIVIDER LINE
					if p < playerAmount then
						graphics.alpha(0.32)
						graphics.color(Color.fromHex(0x1A1A1A))
						graphics.line(xx, yyy + block, w - xx, yyy + block, scale)
					end
					
					-- ITEMS
					graphics.alpha(0.6)
					graphics.color(Color.WHITE)
					graphics.print("Items:", xx + (w / 6), yyy + (8 * scale), textsize, graphics.ALIGN_RIGHT, graphics.ALIGN_CENTRE)
					
					local rowAmount = math.floor((w - (xxi + xx)) / itemSize)
					local rowsSize = (math.floor(table.maxn(player:getData().items) / rowAmount) + 1)
					local sizeAdd = 0
					while (rowsSize * itemSize) > block do
						sizeAdd = sizeAdd + 1
						itemScale = scale - sizeAdd * 0.1
						itemSize = 28 * itemScale
						rowAmount = math.floor((w - (xxi + xx)) / itemSize)
						rowsSize = (math.floor(table.maxn(player:getData().items) / rowAmount) + 1)
					end
					
					graphics.alpha(0.9)
					for i, item in ipairs(player:getData().items) do
						local row = math.floor(((i - 1) / rowAmount))
						local ii = (i - 1) - (row * rowAmount)
						
						local itemX = xxi + (itemSize * ii)
						local itemY = yyy + (itemSize / 2) + (itemSize * row) + (3 * scale)
						
						graphics.drawImage{
							image = item.item.sprite,
							x = itemX,
							y = itemY,
							scale = itemScale
						}
						if item.count > 1 then
							graphics.color(Color.BLACK)
							graphics.print("x"..item.count, xxi + 6 + (itemSize * ii), yyy + (itemSize / 2) + (12 * scale) + (itemSize * row), 
							textsize, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)
							graphics.color(Color.WHITE)
							graphics.print("x"..item.count, xxi + 5 + (itemSize * ii), yyy + (itemSize / 2) + (11 * scale) + (itemSize * row), 
							textsize, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)
						end
						
						if mx >= itemX - (itemSize / 2) and mx <= itemX + (itemSize / 2)
						and my >= itemY - (itemSize / 2) and my <= itemY + (itemSize / 2) then
							local info = specialInfo[item.item] or item.item.pickupText
							hover = {item = item.item, count = item.count, info = info}
						end
					end
					
					-- ITEM AMOUNT
					graphics.color(Color.WHITE)
					graphics.alpha(0.25)
					graphics.print("Item count: "..player:get("item_count_total"), w - xx, yyy + block - (5 * scale), textsize, graphics.ALIGN_RIGHT, graphics.ALIGN_CENTRE)
				end
			end
			
			--[[ SEED
			if net.host or not net.online then
				graphics.color(Color.WHITE)
				graphics.alpha(0.75)
				graphics.print("Seed: "..getSeed(),  5 * scale, h - (5 * scale), textsize, graphics.ALIGN_LEFT, graphics.ALIGN_CENTRE)
				if mx >= 5 * scale and mx <= (5 * scale) + graphics.textWidth("Seed: "..getSeed(), textsize)
				and my >= h - (10 * scale) and my <= h - (2 * scale) then
					hover = {item = {displayName = "The seed of this run. (Click to save in log.)"}, info = {info = "You can change this by setting a ModLoader flag:", stackInfo = "Format: ss_seed_[SEED VALUE]"}, color = Color.fromHex(0xDFE567)}
					if input.checkMouse("left") == input.PRESSED then
						log("Run seed: "..getSeed())
					end
				end
			end]]
			
			-- MENU SIZE
			graphics.color(Color.WHITE)
			graphics.alpha(0.75)
			graphics.print("[Toggle Menu Size]",  5 * scale, h - (5 * scale), textsize, graphics.ALIGN_LEFT, graphics.ALIGN_CENTRE)
			if mx >= 5 * scale and mx <= (5 * scale) + graphics.textWidth("[Toggle Menu Size]", textsize)
			and my >= h - (10 * scale) and my <= h - (2 * scale) then
				hover = {item = {displayName = "Click to toggle the size of the menu."}, info = {info = ""}, color = Color.fromHex(0xDFE567)}
				if input.checkMouse("left") == input.PRESSED then
					if windowSize == 1 then
						windowSize = 2
					else
						windowSize = 1
					end
				end
			end
			
			-- STAGES
			graphics.color(Color.WHITE)
			graphics.alpha(0.4)
			graphics.print("Stages passed: "..misc.director:get("stages_passed"), w / 2, xx + (h - (xx * 2)) + (5 * scale), textsize, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)

			-- ARTIFACTS
			local artifacts = {}
			for n, namespace in ipairs(namespaces) do
				for a, artifact in ipairs(Artifact.findAll(namespace)) do
					if artifact.active then
						table.insert(artifacts, artifact)
					end
				end
			end
			for a, artifact in ipairs(artifacts) do
				local yy = math.max(yOffset, 15) * scale
				
				local size = 16 * scale
				local xOffset = (a - 1) * size - ((size / 2) * (table.maxn(artifacts) - 1))
				local xx = xOffset + (w / 2)
				local yyy = yy - (10 * scale)
				local alpha = 0.4
				if mx >= xx - (size / 2) and mx <= xx + (size / 2)
				and my >= yyy - (size / 2) and my <= yyy + (size / 2) then
					hover = {item = {displayName = artifact.displayName}, info = {info = artifact.loadoutText}, color = Color.fromHex(0xAC72C2)}
					alpha = 1
				end
				graphics.drawImage{
					image = artifact.loadoutSprite,
					subimage = 1,
					alpha = alpha,
					x = xx,
					y = yyy,
					scale = scale
				}
			end
		--[[else
			local w, h = graphics.getGameResolution()
			
			graphics.color(col.lightGray)
			graphics.alpha(1)
			if itemsHidden then
				graphics.print("+", 10, h - 10, 1, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)
			else
				graphics.print("-", 10, h - 10, 1, graphics.ALIGN_MIDDLE, graphics.ALIGN_CENTRE)
			end
			
			if mx >= 0 and mx <= 16
			and my >= h - 20 and my <= h then
				hover = {item = {displayName = "Hide / Show items"}, info = {info = ""}, color = Color.fromHex(0xDFE567)}
				if input.checkMouse("left") == input.PRESSED then
					if itemsHidden then
						misc.hud:set("show_items", 1)
						itemsHidden = false
					else
						misc.hud:set("show_items", 0)
						itemsHidden = true
					end
				end
			end]]
		end
		-- TOOLTIPS
		if hover ~= nil and hover.item then
			local w, h = graphics.getGameResolution()
			local scale = h / (1080 / 3)
			
			local textsize = 1
			if scale > 2 then
				textsize = 2
			end
			
			local mOffset = 10
			local fontOffset = 0
			if textsize == 2 then
				fontOffset = (1 * scale)
			else
				fontOffset = (3 * scale)
			end
			
			local name = hover.item.displayName
			
			local amount = ""
			if hover.count ~= nil and hover.count > 1 then
				amount = " ("..hover.count..")"
			end
			
			local topString = name..amount
			
			local info
			info = hover.info.info -- terrible code, honestly
			
			local midString = hover.item.pickupText
			
			if info ~= nil then
				midString = info
			end

			local stackInfo = hover.info.stackInfo
			local maxStack = hover.info.maxStack
			
			local lowString = ""
			if stackInfo ~= nil then
				if hover.count ~= 0 and not stackInfo:find("Format") then
					lowString = "Stacking: "..stackInfo
				else
					lowString = stackInfo
				end
			end
			
			local stackString = ""
			if maxStack ~= nil then
				stackString = "Max Stack: "..maxStack..""
			end
			
			local color = hover.item.color
			if not isa(color, "Color") then
				color = rarityColors[color] or col.itemRelic
			end
			if hover.color and type(hover.color) == "Color" then color = hover.color end
			
			local topHeight = graphics.textHeight(topString, textsize)
			local midHeight = graphics.textHeight(midString, textsize)
			local lowHeight = graphics.textHeight(lowString, textsize)
			local stackHeight = graphics.textHeight(stackString, textsize)
			
			local totalWidth = math.max(graphics.textWidth(topString, textsize), graphics.textWidth(midString, textsize), graphics.textWidth(lowString, textsize), graphics.textWidth(stackString, textsize))
			local totalHeight = topHeight + midHeight + lowHeight + stackHeight
			
			if totalWidth + mOffset + mx + (2 * scale) > w then
				local dif = totalWidth + mOffset + mx + (2 * scale) - w
				mx = mx - dif
			end
			if totalHeight + mOffset + my + (2 * scale) > h then
				local dif = totalHeight + mOffset + my + (2 * scale) - h
				my = my - dif
			end
			
			graphics.alpha(1)
			graphics.color(Color.BLACK)
			graphics.rectangle(mx + mOffset, my + mOffset, mx + mOffset + (2 * scale) + totalWidth, my + mOffset + totalHeight + scale)
			graphics.color(color)
			graphics.print(topString, mx + mOffset + fontOffset + (0.5 * scale), my + mOffset + fontOffset, textsize, graphics.ALIGN_LEFT, graphics.ALIGN_TOP)
			graphics.color(Color.fromHex(0x9696A7))
			graphics.print(midString, mx + mOffset + fontOffset + (0.5 * scale), my + mOffset + fontOffset + topHeight, textsize, graphics.ALIGN_LEFT, graphics.ALIGN_TOP)
			graphics.color(Color.fromHex(0xFFE6C9))
			graphics.print(lowString, mx + mOffset + fontOffset + (0.5 * scale), my + mOffset + fontOffset + topHeight + midHeight, textsize, graphics.ALIGN_LEFT, graphics.ALIGN_TOP)
			graphics.color(Color.fromHex(0xFFC9C9))
			graphics.print(stackString, mx + mOffset + fontOffset + (0.5 * scale), my + mOffset + fontOffset + topHeight + midHeight + lowHeight, textsize, graphics.ALIGN_LEFT, graphics.ALIGN_TOP)
		end
	end
	
	if input.checkKeyboard(keyBind) == input.RELEASED or altInput == input.RELEASED or yOffset >= 50 then
		if not cc then
			misc.hud:set("show_gold", 1)
			misc.hud:set("show_boss", 1)
			misc.hud:set("show_skills", 1)
			misc.hud:set("show_time", 1)
			if not itemsHidden then
				misc.hud:set("show_items", 1)
			end
		end
		cc = true
	else
		cc = false
	end
end)

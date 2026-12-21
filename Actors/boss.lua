local path1 = "Actors/Boss/Phase1/"
local path2 = "Actors/Boss/Phase2/"

local sprites = {
	phase1 = {
		mask = Sprite.load("VBoss1Mask", path1.."Mask", 1, 7, 21),
		spawn = Sprite.load("VBoss1Spawn", path1.."Spawn", 58, 105, 363),
		idle = Sprite.load("VBoss1Idle", path1.."Idle", 1, 14, 29),
		jump = Sprite.load("VBoss1IJump", path1.."Jump", 1, 14, 29),
		walk = Sprite.load("VBoss1Walk", path1.."Walk", 8, 15, 29),
		shoot1 = Sprite.load("VBoss1Shoot1", path1.."Shoot1", 21, 12, 32),
		shoot2 = Sprite.load("VBoss1Shoot2", path1.."Shoot2", 16, 26, 40),
		shoot4 = Sprite.load("VBoss1Shoot4", path1.."Shoot4", 40, 52, 110),
		death = Sprite.find("Nothing")--Sprite.load("VBoss1Death", path1.."Shoot1", 20, 12, 29)
	},
	phase2 = {
		mask = Sprite.load("VBoss2Mask", path2.."Mask", 1, 40, 45),
		full = Sprite.load("VBoss2Full", path2.."Full", 1, 129, 86),
		body = Sprite.load("VBoss2Body", path2.."Body", 8, 94, 86),
		death = Sprite.load("VBoss2Death", path2.."Death", 22, 94, 85),
		shapes = Sprite.load("VBoss2Shapes", path2.."Shapes", 3, 26, 32),
		shapesMask = Sprite.load("VBoss2ShapesMask", path2.."ShapesMask", 1, 17, 32),
		warning = Sprite.load("VBoss2Warning", path2.."Warning", 13, 80, 70),
	}
}
local sprOrb = Sprite.load("VBossOrb", path2.."Orb", 1, 25, 25)

local sprTurretIdle = Sprite.load("VBossTurretIdle", path1.."turretIdle", 8, 17, 25)
local sprTurretSpawn = Sprite.load("VBossTurretSpawn", path1.."turretSpawn", 8, 17, 25)
local sprTurretDeath = Sprite.load("VBossTurretDeath", path1.."turretDeath", 11, 17, 25)
local sprTurretShoot = Sprite.load("VBossTurretShoot1", path1.."turretShoot1", 8, 17, 25)

local sprBoss1Orb = Sprite.load("VBoss1Orb", path1.."voidOrb", 4, 26, 31)

local musicVoidBoss = Sound.load("MusicVoidBoss", "Misc/Music/musicVoidBoss")

local sSpawn1 = Sound.load("Boss1Spawn", path1.."spawn")
local sWarp1 = Sound.load("Boss1Warp", path1.."warp")
local sCharge1 = Sound.load("Boss1Charge", path1.."charge")
local sTurretSpawn = Sound.load("Boss1TurretSpawn", path1.."turretSpawn")
local sTurretDeath = Sound.load("Boss1TurretDeath", path1.."turretDeath")
local sShoot1 = Sound.load("Boss1Shoot1", path1.."shoot1")
local sShoot2 = Sound.load("Boss1Shoot2", path1.."shoot2")

local sSpawn2 = Sound.load("Boss2Spawn", path2.."spawn")
local sDeath2 = Sound.load("Boss2Death", path2.."death")
local sDeath3 = Sound.load("Boss3Death", path2.."death2")
local sLaser = Sound.load("Boss2Laser", path2.."laser")
local sHit2 = Sound.load("Boss2Hit", path2.."hit")
local sMove = Sound.load("Boss2Move", path2.."move")
local sImpact = Sound.load("Boss2Impact", path2.."impact")
local sCharge = Sound.load("Boss2Charge", path2.."charge")
local sCharge2 = Sound.load("Boss2Charge2", path2.."charge2")
local sShoot = Sound.load("Boss2Shoot", path2.."shoot")

local healthBarColor = Color.fromHex(0xBC0080)

local quotes = {
	spawn = {"Ah... You've come to me.....", "Aren't you lost?.........", "You're here now... Stuck with me....."},
	spawnSeraph = "My darling.... My creation....., You are back......",
	spawn2 = {"PATHETHIC......", "WRONGFUL......", "FEEBLE......"},
	phase1 = {"CAN'T RUN.....", "FEED INTO ME.....", "I TAKE WHAT IS MINE....", "YOU AREN'T FREE.....", "I'LL STRING YOU....."},
	phase2 = {"MY FORM......... LOST.....", "NOT...... BACK TO THIS.........", "IM BEING.... WRONGED......."},
	phase3 = {"I..........can...............save.........you", "like..........i...........saved...........them"},
	phase4 = {".............................!#$%%&&", ":) :) :) :)", "---------stay................", ".....   .....  .......  .....", "...................", "!#$&&&&&&&....."},
	playerReference = {
		Commando = {"PATHETHIC FISH..........", "YOUR GUNS ARE NOTHING.........."},
		Enforcer = {"FATUOUS POLICEMAN......", "YOUR SHIELD IS POINTLESS........."},
		Bandit = {"IRKSOME PLUNDERER.......", "A CLOAK WON'T SAVE YOU........."},
		Huntress = {"IRRITATING ARROWS.......", "A WEAK MATCH.........."},
		["HAN-D"] = {"FUTILE CONSTRUCT........", "NO SOUL IN YOU.........."},
		Engineer = {"STUBBORN INSECT.......", "YOUR MACHINES ARE WEAK......."},
		Miner = {"INSULTING GATHERER.......", "YOUR TOOLS ARE DUST......."},
		Sniper = {"RIDICULOUS STICK......", "YOU CALL THAT A WEAPON???....."},
		Acrid = {"SICKENING CAT........", "YOUR PAIN FEEDS ME........."},
		Mercenary = {"LAUGHABLE......", "SWORDS CAN'T CUT ME......."},
		Loader = {"BIG ARMS.......", "FOR A WEAKLING LIKE YOU.........."},
		CHEF = {"MECHANICAL JOKE......", "YOU'RE NO MORE THAN A SLAVE......"},
		Executioner = {"TAKER OF LIVES......", "YOUR OWN IS NOW PAST......"},
		MULE = {"WASTE OF MASS......", "YOUR COGS SQUEAL AND SHIVER........"},
		Cyborg = {"HORRID CONSTRUCT.....", "YOUR ATTEMPTS ARE PATHETHIC........"},
		Technician = {"YOUR CONSTRUCTS.....", "YOU'RE NOTHING WITHOUT THEM........"},
		Nucleator = {"DISSOLVE, INSECT........", "NO ONE WILL COME FOR YOU........."},
		Baroness = {"YOUR SPEED.....", "IT MEANS NOTHING HERE........."},
		Chirr = {"YOU ARE A MOCKERY.......", "OF A GOD'S CREATION........"},
		Pyro = {"FIRE......", "ABSURD, PRIMITIVE, WEAK......"},
		["DU-T"] = {"THAT FERVOUR......", "WON'T SAVE A FEEBLE MACHINE........"},
		Knight = {"INSECT.......", "YOU CANNOT DEFLECT YOUR END........"},
		Seraph = {"I GAVE YOU SOUL......", "I CAN TAKE IT BACK......."}
	},
	timeStop = {"Time....... MEANINGLESS.....", "Your joke.... OF NO USE WITH ME......", "Another.... FRUITLESS ATTEMPT.....", "Your trinkets..... CAN'T STOP ME....."}
}

QuotesBoss = {}
QuotesBoss.add = function(obj, quote)
	quotes.playerReference[obj] = quote
end
export("QuotesBoss")

local getScalingFactor = function()
	return 0.15 + #obj.P:findMatching("dead", 0) * 0.15
end

local syncBossKill = net.Packet.new("SSBossKill", function(player, obj)
	if obj then
		local insti = obj:find(1)
		if insti and insti:isValid() then
			insti:kill()
		end
	end
end)
local syncBossQuote = net.Packet.new("SSBossQuote", function(player, obj, quote, timer)
	if obj then
		local insti = obj:find(1)
		if insti and insti:isValid() then
			insti:getData().quoteTimer = timer
			insti:getData().quote = quote
		end
	end
end)

obj.BossAnim = Object.new("BossAnim")
obj.BossAnim.sprite = sprites.phase1.spawn

obj.VBoss1 = Object.base("BossClassic", "Boss1")
obj.VBoss1.sprite = sprites.phase1.idle

obj.VBoss1Turret = Object.base("EnemyClassic", "Boss1Turret")
obj.VBoss1Turret.sprite = sprTurretIdle

obj.VBoss1Orb = Object.new("Boss1Orb")
obj.VBoss1Orb.sprite = sprBoss1Orb
obj.VBoss1Orb.depth = 0

obj.VBoss2 = Object.base("Boss", "Boss2")
obj.VBoss2.sprite = sprites.phase2.full
obj.VBoss2.depth = -9

obj.BossShape = Object.base("Enemy", "BossShape")
obj.BossShape.sprite = sprites.phase2.shapes
obj.BossShape.depth = -10
obj.BossShape2 = Object.new("BossShape2")
obj.BossShape2.sprite = sprites.phase2.shapes
obj.BossShape2.depth = -8

obj.VBoss2Laser = Object.new("Boss2Laser")
obj.VBoss2Laser.sprite = sprites.phase2.warning
obj.VBoss2Laser.depth = 2

obj.VBoss3 = Object.base("Boss", "Boss3")
obj.VBoss3.sprite = sprOrb
obj.VBoss3.depth = -9

obj.VBoss3Orb = Object.new("Boss3Orb")
obj.VBoss3Orb.sprite = sprOrb
obj.VBoss3Orb.depth = -3

local syncState = net.Packet.new("SSVBoss1", function(sender, actor, t1, t2, s, hp)
	local actorI = actor:resolve()
	if actorI and actorI:isValid() then
		actorI:getData().timer = t1
		actorI:getData().timer2 = t2
		actorI:getData().step = s
		actorI:set("hp", hp)
	end
end)

obj.BossAnim:addCallback("create", function(self)
	local selfData = self:getData()
	selfData.text1 = table.irandom(quotes.spawn)
	for _, player in ipairs(misc.players) do
		if player:get("dead") == 0 and player:getSurvivor() == sur.Seraph then
			selfData.text1 = quotes.spawnSeraph
			break
		end
	end
	selfData.text2 = table.irandom(quotes.spawn2)
	selfData.timer = 5 * 60
	self.spriteSpeed = 0
	self.alpha = 0
	selfData.mode = 0
end)
obj.BossAnim:addCallback("step", function(self)
	local selfData = self:getData()
	if selfData.mode == 0 then
		if self.subimage >= 30 and not selfData.soundPlayed then
			selfData.soundPlayed = true
			Sound.find("VoidSpawn"):play(1)
			Sound.find("VoidCatalyst"):play(1)
			Sound.find("RelicOpen"):play(0.8)
			Sound.find("VoidPortal"):play(2)
		end
		if selfData.timer then
			if selfData.timer > 0 then
				selfData.timer = selfData.timer - 1
				if selfData.timer > 15 then
					par.VoidLines:burst("above", self.x, self.y - 10, 2)
				end
			else
				self.alpha = 1
				self.spriteSpeed = 0.2
				selfData.timer = nil
				sSpawn1:play(0.8, 0.8)
				Sound.find("VoidChestActivate"):play(0.45)
			end
		end
		if self.subimage >= 5 then
			misc.shakeScreen(1)
		end
	elseif selfData.mode == 1 then
		if selfData.timer then
			if selfData.timer > 0 then
				selfData.timer = selfData.timer - 1
				if selfData.timer > 15 then 
					par.VoidLines:burst("above", self.x, self.y, 1)
				end
				par.VoidPower:burst("above", self.x, self.y, 1, col.voidMagenta)
			else
				self.alpha = 0
				self.subimage = self.sprite.frames
				selfData.timer = nil
			end
		end
	elseif selfData.mode == 2 then
		
	end
	if self.subimage >= self.sprite.frames then
		self:destroy()
	end
end)
obj.BossAnim:addCallback("draw", function(self)
	local selfData = self:getData()
	if selfData.mode == 0 then
		if self.subimage >= 5 then
			local xshake, yshake = math.random(-1, 1), math.random(-1, 1)
			local xx, yy = self.x + xshake, self.y - 52 + yshake
			graphics.alpha(1)
			--graphics.color(Color.BLACK)
			--graphics.print(str, xx, yy + 1, graphics.FONT_DEFAULT, graphics.ALIGN_MIDDLE)
			graphics.color(Color.PINK)
			graphics.print(corruptStr(selfData.text2, 5), xx, yy, graphics.FONT_DEFAULT, graphics.ALIGN_MIDDLE)
		elseif (selfData.timer or 0) > 0  then
			local xx, yy = self.x, self.y - 52
			graphics.alpha(1)
			graphics.color(Color.PINK)
			graphics.print(corruptStr(selfData.text1, 3), xx, yy, graphics.FONT_DEFAULT, graphics.ALIGN_MIDDLE)
		end
	elseif selfData.mode == 1 then
		if (selfData.timer or 0) > 0  then
			local xx, yy = self.x, self.y - 52
			graphics.alpha(1)
			graphics.color(Color.PINK)
			graphics.print(corruptStr(selfData.text1, 7), xx, yy, graphics.FONT_DEFAULT, graphics.ALIGN_MIDDLE)
		end
	end
end)
obj.BossAnim:addCallback("destroy", function(self)
	local selfData = self:getData()
	if selfData.mode == 0 then
		local arr = obj.VBoss1:create(self.x, self.y)
		arr.xscale = math.sign(self.xscale)
		Sound.setMusic(musicVoidBoss)
	elseif selfData.mode == 1 then
		obj.VBoss2:create(self.x, self.y)
	elseif selfData.mode == 2 then
		local flash = obj.WhiteFlash:create(0, 0)
		flash:set("rate", 0.02)
		flash.alpha = 0.8
		local flash2 = obj.WhiteFlash:create(0, 0)
		flash2:set("rate", 0.01)
		flash2.blendColor = col.voidMagenta
		flash2.alpha = 0.8
		par.VoidPortal:burst("middle", self.x, self.y, 20)
		
		local controller = obj.VoidEndController:find(1)
		--[[local slots = obj.ArtifactSlots:find(1)
		if slots and slots:getData().hasAll then
			obj.DestinyPickup:create(controller.x, controller.y)
		end]]
		
		misc.shakeScreen(180)
		local b = obj.VBoss3:create(self.x, self.y)
		b:getData().platform1 = true
	
		--[[ temp
		Sound.setMusic(nil)
		runData.voidWin = 60 * 15
		
		for _, player in ipairs(misc.players) do
			local count = player:countItem(it.GildedOrnament)
			if count > 0 then
				player:removeItem(it.GildedOrnament, count)
				if net.host then
					it.TaintedFate:create(actor.x, actor.y - 10)
				end
				break
			end
		end
		
		local bkg = obj.bkgVoid:find(1)
		bkg:getData().move = 0
		for _, actor in ipairs(pobj.actors:findMatching("team", "enemy")) do
			actor:kill()
		end]]
		
		for _, platform in ipairs(obj.VoidPlatform:findAll()) do
			--if not platform:getData().active then
				platform:destroy()
			--end
		end
		
		local midx = controller.x
		local platform = obj.VoidPlatform:create(midx - 10 * 16, 2000 + 16 * 3)
		platform:getData().width = 6
		local platform = obj.VoidPlatform:create(midx + 4 * 16, 2000 + 16 * 3)
		platform:getData().width = 6
		local platform = obj.VoidPlatform:create(midx - 4 * 16, 2000 + 16 * 2)
		platform:getData().width = 8
		local platform = obj.VoidPlatform:create(midx - 20 * 16, 2000 + 16 * 2)
		platform:getData().width = 10
		local platform = obj.VoidPlatform:create(midx + 10 * 16, 2000 + 16 * 2)
		platform:getData().width = 10
		
		local platform = obj.VoidPlatform:create(midx - 7 * 16, 2000 - 16 * 4)
		platform:getData().width = 14
		platform:getData().rope = 5
		
		local vg = obj.VoidGiver:create(midx - 4 * 16, 2000 - 16 * 4)
		vg.xscale = -1
		obj.VoidGiver:create(midx + 4 * 16, 2000 - 16 * 4)
	end
end)

local turretSpawnFunc = setFunc(function(spawn)
	spawn:set("child", obj.Boss1Turret.id)
	spawn:set("sound_spawn", sTurretSpawn.id)
	spawn.sprite = sprTurretSpawn
end)

NPC.setSkill(obj.VBoss1, 1, 500, 60 * 2, sprites.phase1.shoot1, 0.2, function(actor)
	--sSkill1:play(0.9 + math.random() * 0.2, 0.6)
end, function(actor, relevantFrame)
	if relevantFrame == 10 then
		if onScreen(actor) then
			misc.shakeScreen(1)
		end
	elseif relevantFrame == 15 then
		sShoot1:play(0.9 + math.random() * 0.2)
		misc.shakeScreen(20)
		--actor:fireExplosion(actor.x, actor.y, 45 / 19, 70 / 4, 1.75)
		local o = obj.VBoss1Orb:create(actor.x, actor.y)
		local platform = obj.B:findLine(actor.x, actor.y, actor.x - 1, actor.y + 20)
		o.xscale = math.sign(actor.xscale)
		o:getData().parent = actor
		if platform then
			o:getData().platform = platform
		end
	end
end)
NPC.setSkill(obj.VBoss1, 2, 500, 60 * 8, sprites.phase1.shoot2, 0.2, function(actor)
	--sSkill1:play(0.9 + math.random() * 0.2, 0.6)
end, function(actor, relevantFrame)
	if relevantFrame == 8 then
		sShoot2:play(0.9 + math.random() * 0.2)
		if net.host then
			local toSpawn = 1
			if actor:getData().angered then toSpawn = 2 end
			for i = 1, toSpawn do
				local w, h = 900, 500
				local ground = table.irandom(obj.B:findAllRectangle(actor.x - w, actor.y - h, actor.x + w, actor.y + h))
				if ground then
					local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
					local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
					local x, y = math.random(groundL, groundR), ground.y
					createSynced(obj.Spawn, x, y - sprTurretSpawn.height + sprTurretSpawn.yorigin, turretSpawnFunc)
				end
			end
		end
	end
end)
NPC.setSkill(obj.VBoss1, 3, 500, 60 * 1, sprites.phase1.walk, 0.2, function(actor)
	sWarp1:play(0.9 + math.random() * 0.2, 0.6)
end, function(actor, relevantFrame)
	local actorAc = actor:getAccessor()
	local t = obj.EfTrail:create(actor.x, actor.y)
	t.sprite = actor.sprite
	t.angle = actor.angle
	t.xscale = actor.xscale
	t.yscale = actor.yscale
	t.subimage = actor.subimage
	t.blendColor = actor.blendColor
	t:set("rate", 0.04)
	if relevantFrame == 2 then
		--sfx.BossSkill2:play(3, 0.2)
		if onScreen(actor) then
			misc.shakeScreen(2)
		end
		local t = Object.findInstance(actorAc.target or -4)
		if t and t:isValid() then
			local ground = obj.B:findLine(t.x, t.y, t.x, t.y + 90) or obj.B:findNearest(t.x, t.y)
			if ground and ground:isValid() then
				actor.x = math.clamp(t.x, ground.x + 4, ground.x - 4 + ground.xscale * 16)
				actor.y = ground.y - actor.sprite.height + actor.sprite.yorigin
				actorAc.ghost_x = actor.x
				actorAc.ghost_y = actor.y
			end
		end
	end
end)
NPC.setSkill(obj.VBoss1, 4, 300, 60 * 9, sprites.phase1.shoot4, 0.15, function(actor)
	--sSkill1:play(0.9 + math.random() * 0.2, 0.6)
end, function(actor, relevantFrame)
	if relevantFrame == 4 then
		sfx.BossSkill2:play(0.5, 1)
		if onScreen(actor) then
			misc.shakeScreen(4)
		end
	elseif relevantFrame == 13 or relevantFrame == 16 or relevantFrame == 19 or relevantFrame == 22 then
		sfx.BossSkill2:play(2, 1)
		misc.shakeScreen(20)
		actor:fireExplosion(actor.x + 50 * actor.xscale, actor.y - 25, 60 / 19, 35 / 4, 2)
	elseif relevantFrame == 28 then
		-- break
		if actor:getData().angered then
			sWarp1:play(0.9 + math.random() * 0.2, 0.6)
			local actorAc = actor:getAccessor()
			local t = obj.EfTrail:create(actor.x, actor.y)
			t.sprite = actor.sprite
			t.angle = actor.angle
			t.xscale = actor.xscale
			t.yscale = actor.yscale
			t.subimage = actor.subimage
			t.blendColor = actor.blendColor
			t:set("rate", 0.04)
			--sfx.BossSkill2:play(3, 0.2)
			if onScreen(actor) then
				misc.shakeScreen(2)
			end
			local t = Object.findInstance(actorAc.target or -4)
			if t and t:isValid() then
				local ground = obj.B:findLine(t.x, t.y, t.x, t.y + 90) or obj.B:findNearest(t.x, t.y)
				if ground and ground:isValid() then
					local dif = math.sign(t.x - actor.x)
					actor.x = math.clamp(t.x + dif * 5, ground.x + 4, ground.x - 4 + ground.xscale * 16)
					actor.y = ground.y - actor.sprite.height + actor.sprite.yorigin
					actorAc.ghost_x = actor.x
					actorAc.ghost_y = actor.y
					if dif == 0 then dif = 1 end -- lol
					actor.xscale = actor.xscale * dif
				end
			end
			
			sCharge1:play(0.9 + math.random() * 0.2)
		else
			--actor:set("skill_v", 0)
			--actor:set("activity", 0)
			--actor.sprite = actor:getAnimation("idle")
			actor.subimage = 38 --actor.sprite.frames 
		end
	elseif relevantFrame == 33 then
		sfx.BossSkill2:play(0.7, 1)
		sfx.BossSkill2:play(1.5, 1)
		misc.shakeScreen(60)
		actor:fireExplosion(actor.x + 56 * actor.xscale, actor.y - 54, 90 / 19, 60 / 4, 10)
	end
end)
obj.VBoss1:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	self.mask = sprites.phase1.mask
	selfAc.name = "???"
	selfAc.name2 = "Surreptitious Whisperer"
	selfAc.damage = 100 * Difficulty.getScaling("damage")
	selfAc.maxhp = 1000 * Difficulty.getScaling("hp") * (Difficulty.getScaling("hp") * getScalingFactor()) -- weird
	selfAc.hp = selfAc.maxhp
	selfAc.pVmax = 4
	selfAc.pHmax = 0.9
	selfAc.can_jump = 1
	selfAc.can_drop = 1
	selfAc.exp_worth = 0
	selfAc.point_value = 0
	selfAc.knockback_cap = selfAc.maxhp
	self:setAlarm(2, 3 * 60)
	self:setAlarm(3, 2 * 60)
	self:setAlarm(4, 3 * 60)
	misc.shakeScreen(30)
	--selfAc.sound_death = sDeath.id
	selfAc.sound_hit = sfx.ImpHit.id
	selfAc.hit_pitch = 0.2
	selfAc.sprite_idle = sprites.phase1.idle.id
	selfAc.sprite_walk = sprites.phase1.walk.id
	selfAc.sprite_jump = sprites.phase1.jump.id
	selfAc.sprite_death = spr.Nothing.id --sprites.phase1.death.id
	
	selfAc.boss_drop_item = 0
	selfAc.sync = 0
	selfAc.armor = 1000
	
	selfData.quoteCooldown = 5 * 60
	selfData.quoteTimer = 5 * 60
	selfData.quote = ""
	selfData.donePersonalQuote = -1
	selfData.personalSel = nil
	
	local bkg = obj.bkgVoid:find(1)
	if bkg then
		bkg:getData().move = 2
	end
	
	misc.hud:set("boss_hp_color", healthBarColor.gml)
	
	self:getData().knockbackImmune = true
	selfAc.stun_immune = 1
end)
obj.VBoss1:addCallback("step", function(self)
	self.spriteSpeed = 0.15
	
	local selfAc = self:getAccessor() 
	local object = self:getObject()
	local selfData = self:getData()
	
	local activity = selfAc.activity
	
	if self:getAlarm(7) > 1 then
		self:setAlarm(7, 1)
	end
	
	if selfData.quoteCooldown > 0 then
		if selfData.quoteTimer > 0 then
			selfData.quoteTimer = selfData.quoteTimer - 1
		elseif net.host then
			selfData.quoteCooldown = selfData.quoteCooldown - 1
		end
	else
		selfData.quoteTimer = 5 * 60
		selfData.quoteCooldown = math.random(10, 20) * 60
		if selfData.donePersonalQuote == -1 or selfData.donePersonalQuote >= 2 then
			selfData.quote = table.irandom(quotes.phase1)
			selfData.donePersonalQuote = selfData.donePersonalQuote + 1 --ehhh sucks
		else
			selfData.donePersonalQuote = selfData.donePersonalQuote + 1
			if selfData.personalSel then 
				selfData.quote = quotes.playerReference[selfData.personalSel][2]
			else
				local foundPlayer = false
				for _, player in ipairs(misc.players) do
					if quotes.playerReference[player:getSurvivor():getName()] then
						foundPlayer = player:getSurvivor():getName()
						break
					end
				end
				if foundPlayer then
					selfData.personalSel = foundPlayer
					log(selfData.personalSel)
					selfData.quote = quotes.playerReference[selfData.personalSel][1]
					selfData.quoteCooldown = 15
				else
					selfData.quote = ""
					selfData.donePersonalQuote = 2
				end
			end
		end
		if net.online and net.host then
			syncBossQuote:sendAsHost(net.ALL, nil, self:getObject(), selfData.quote, selfData.quoteTimer)
		end
	end
	
	if self:collidesMap(self.x, self.y) then
		for i = -20, 20 do
			if not self:collidesMap(self.x + i, self.y) then
				self.x = self.x + i
				break
			end
		end
	end
	
	for _, scope in ipairs(obj.EfScope:findAll()) do
		if not scope:getData().bossCheck then
			scope:getData().bossCheck = true
			local target = Object.findInstance(scope:get("target"))
			if target and target:isValid() and target == self then
				scope:destroy()
			end
		end
	end
	
	local hudBoss = Object.findInstance(misc.hud:get("boss_id"))
	if hudBoss and hudBoss:isValid() then
		if hudBoss ~= self then
			misc.hud:set("boss_id", self.id)
			misc.hud:set("boss_text1", selfAc.name)
			misc.hud:set("boss_text2", selfAc.name2)
		end
	end
	
	if self.sprite == spr.Nothing then self.sprite = sprites.phase1.idle end
	
	if self.y > 2200 then
		local g = obj.B:findNearest(self.x, self.y)
		self.y = g.y - self.sprite.height + self.sprite.yorigin
		self.x = g.x + 30
	end
	
	if not selfData.angered and selfAc.hp < selfAc.maxhp * 0.5 then
		selfData.angered = true
		local f = obj.EfFlash:create(0, 0)
		f.depth = self.depth - 1
		f:set("parent", self.id)
		misc.shakeScreen(40)
	end
	
	if selfData.angered and global.quality > 1 and math.chance(10) then
		par.VoidLines:burst("above", self.x, self.y - 2, 1)
	end
	
	if misc.getTimeStop() == 0 then
		if activity == 0 then
			for k, v in pairs(NPC.skills[object]) do
				if self:get(v.key.."_skill") > 0 and self:getAlarm(k + 1) == -1 then
					selfData.attackFrameLast = 0
					self:set(v.key.."_skill", 0)
					if v.start then
						v.start(self)
					end
					selfAc.activity = k
					self.subimage = 1
					if v.cooldown then
						self:setAlarm(k + 1, v.cooldown * (1 - self:get("cdr")))
					end
				else
					self:set(v.key.."_skill", 0)
				end
			end
		else
			local skill = NPC.skills[object][activity]
			if skill then
				local relevantFrame = 0
				local newFrame = math.floor(self.subimage)
				if newFrame > selfData.attackFrameLast then
					relevantFrame = newFrame
					selfData.attackFrameLast = newFrame
				end
				if selfAc.free == 0 then
					selfAc.pHspeed = 0
				end
				if skill.update then
					skill.update(self, relevantFrame)
				end
				self.spriteSpeed = skill.speed * selfAc.attack_speed
				selfAc.activity_type = 1
				if skill.sprite then
					self.sprite = skill.sprite
				end
				if newFrame == self.sprite.frames then
					selfAc.activity = 0
					selfAc.activity_type = 0
					selfAc.state = "chase"
				end
			end
		end
	else
		self.spriteSpeed = 0
	end
end)
obj.VBoss1:addCallback("draw", function(self)
	local selfData = self:getData()
	if selfData.quoteTimer > 0 then
		local xshake, yshake = math.random(0, 1), math.random(0, 1)
		local xx, yy = self.x + xshake, self.y - 52 + yshake
		graphics.alpha(1)
		graphics.color(Color.PINK)
		graphics.print(corruptStr(selfData.quote, 4), xx, yy, graphics.FONT_DEFAULT, graphics.ALIGN_MIDDLE)
	end
end)
obj.VBoss1:addCallback("destroy", function(self)
	local selfData = self:getData()
	local anim = obj.BossAnim:create(self.x, self.y)
	anim.xscale = self.xscale
	anim.yscale = self.yscale
	--anim.sprite = sprites.phase1.death
	anim.alpha = 1
	anim.spriteSpeed = 0
	anim:getData().timer = 3 * 60
	anim:getData().mode = 1
	anim:getData().text1 = table.irandom(quotes.phase2)
	if global.quality > 1 then
		par.VoidPower:burst("above", self.x, self.y, 20, col.voidMagenta)
	end
end)

obj.VBoss1Orb:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	selfData.life = 60 * 7
	selfData.speed = 1
	selfData.damage = 1
	selfData.side = 0
	selfData.cd = 0
	selfData.targetAngle = 0
	selfData.size = 6
	self.spriteSpeed = 0.2
end)
obj.VBoss1Orb:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	if selfData.platform and selfData.platform:isValid() then
		local dir = self.xscale
		local off = 9
		local speed = 2.3
		local ox = selfData.platform.x
		local rx = selfData.platform.x + selfData.platform.xscale * 16
		local oy = selfData.platform.y
		local ry = selfData.platform.y + 16
		local offx, offy = 0, 0
		if selfData.side == 0 then
			offy = -off
			selfData.targetAngle = 0
			self.x = self.x + speed * dir
			if dir > 0 then
				if self.x >= rx then selfData.side = selfData.side + dir end
			else
				if self.x <= ox then selfData.side = selfData.side + dir end
			end
		elseif selfData.side == 1 then
			offx = off
			selfData.targetAngle = 270
			self.y = self.y + speed * dir
			if dir > 0 then
				if self.y >= ry then selfData.side = selfData.side + dir end
			else
				if self.y <= oy then selfData.side = selfData.side + dir end
			end
		elseif selfData.side == 2 then
			offy = off
			self.x = self.x + speed * dir * -1
			selfData.targetAngle = 180
			if dir > 0 then
				if self.x <= ox then selfData.side = selfData.side + dir end
			else
				if self.x >= rx then selfData.side = selfData.side + dir end
			end
		elseif selfData.side == 3 then
			offx = -off
			self.y = self.y + speed * dir * -1
			selfData.targetAngle = 90
			if dir > 0 then
				if self.y <= oy then selfData.side = selfData.side + dir end
			else
				if self.y >= ry then selfData.side = selfData.side + dir end
			end
		end
		selfData.side = selfData.side % 4
		self.x = math.clamp(self.x, ox, rx) + offx
		self.y = math.clamp(self.y, oy, ry) + offy
	else
		selfData.life = 0
	end
	
	self.angle = self.angle + (angleDif(self.angle, selfData.targetAngle) * -0.25)
	
	if selfData.cd > 0 then
		selfData.cd = selfData.cd - 1
	else
		local parent = selfData.parent
		local r = selfData.size
		if parent and parent:isValid() then
			local team = parent:get("team")
			for _, actor in ipairs(pobj.actors:findAllEllipse(self.x - r, self.y - r, self.x + r, self.y + r)) do
				if actor:get("team") ~= team then
					sShoot2:play(1.8 + math.random() * 0.2, 0.8)
					local damager = parent:fireExplosion(self.x, self.y, r / 19, r / 4, selfData.damage, spr.JellyMissile, nil)
					selfData.cd = 10
					break
				end
			end
		end
	end
	
	if selfData.life > 0 then
		self.alpha = selfData.life * 0.05
		selfData.life = selfData.life - 1
	else
		self:destroy()
	end
end)

NPC.setSkill(obj.VBoss1Turret, 1, 500, 60 * 3, sprTurretShoot, 0.15, function(actor)
	--sSkill1:play(0.9 + math.random() * 0.2, 0.6)
end, function(actor, relevantFrame)
	local actorAc = actor:getAccessor()
	if relevantFrame == 5 then
		sfx.BossSkill2:play(0.3, 0.2)
		if onScreen(actor) then
			misc.shakeScreen(4)
		end
		sShoot:play(1.1 + math.random() * 0.2, 0.8)
		local bullet = obj.TotemBullet:create(actor.x, actor.y)
		bullet:getData().parent = actor
		bullet:getData().team = actorAc.team
		bullet:getData().damage = actorAc.damage
		bullet:getData()._EfColor = col.voidPink
	end
end)
obj.VBoss1Turret:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	self.mask = sprTurretIdle
	selfAc.name = "Void Sentry"
	selfAc.damage = 50 * Difficulty.getScaling("damage")
	selfAc.maxhp = 100 * Difficulty.getScaling("hp") * (Difficulty.getScaling("hp") * getScalingFactor())
	selfAc.hp = selfAc.maxhp
	selfAc.pVmax = 0
	selfAc.pHmax = -2
	selfAc.can_jump = 0
	selfAc.can_drop = 0
	selfAc.exp_worth = 0
	selfAc.point_value = 0
	selfAc.knockback_cap = selfAc.maxhp
	self:setAlarm(2, 30)
	
	selfAc.sound_death = sTurretDeath.id
	selfAc.sound_hit = sfx.GuardHit.id
	selfAc.hit_pitch = 1.3
	selfAc.sprite_idle = sprTurretIdle.id
	selfAc.sprite_walk = sprTurretIdle.id
	selfAc.sprite_jump = sprTurretIdle.id
	selfAc.sprite_death = sprTurretDeath.id--sprites.phase1.death.id
	
	selfAc.boss_drop_item = 0
	selfAc.sync = 0
	selfAc.armor = 0
	
	self:getData().knockbackImmune = true
	selfAc.stun_immune = 1
end)
obj.VBoss1Turret:addCallback("step", function(self)
	self.spriteSpeed = 0.15
	
	local selfAc = self:getAccessor() 
	local object = self:getObject()
	local selfData = self:getData()
	
	local activity = selfAc.activity
	
	if self:collidesMap(self.x, self.y) then
		for i = -20, 20 do
			if not self:collidesMap(self.x + i, self.y) then
				self.x = self.x + i
				break
			end
		end
	end
	
	if self.sprite == sprDeath then self.subimage = 1 end
	
	if self.y > 2200 then
		local g = obj.B:findNearest(self.x, self.y)
		self.y = g.y - self.sprite.height + self.sprite.yorigin
		self.x = g.x + 30
		obj.EfFlash:create(0,0):set("parent", self.id)
	end
	if self:getAlarm(7) > 1 then
		self:setAlarm(7, 1)
	end
	
	if misc.getTimeStop() == 0 then
		if activity == 0 then
			for k, v in pairs(NPC.skills[object]) do
				if self:get(v.key.."_skill") > 0 and self:getAlarm(k + 1) == -1 then
					selfData.attackFrameLast = 0
					self:set(v.key.."_skill", 0)
					if v.start then
						v.start(self)
					end
					selfAc.activity = k
					self.subimage = 1
					if v.cooldown then
						self:setAlarm(k + 1, v.cooldown * (1 - self:get("cdr")))
					end
				else
					self:set(v.key.."_skill", 0)
				end
			end
		else
			local skill = NPC.skills[object][activity]
			if skill then
				local relevantFrame = 0
				local newFrame = math.floor(self.subimage)
				if newFrame > selfData.attackFrameLast then
					relevantFrame = newFrame
					selfData.attackFrameLast = newFrame
				end
				if selfAc.free == 0 then
					selfAc.pHspeed = 0
				end
				if skill.update then
					skill.update(self, relevantFrame)
				end
				self.spriteSpeed = skill.speed * selfAc.attack_speed
				selfAc.activity_type = 1
				if skill.sprite then
					self.sprite = skill.sprite
				end
				if newFrame == self.sprite.frames then
					selfAc.activity = 0
					selfAc.activity_type = 0
					selfAc.state = "chase"
				end
			end
		end
	else
		self.spriteSpeed = 0
	end
end)


-- // 2

local guardSpawnFunc = setFunc(function(spawn)
	if  global.rormlflag.ss_disable_enemies then
		spawn:set("child", 44)
		spawn:set("sound_spawn", 100068)
		spawn.sprite = spr.GuardGSpawn
	else
		spawn:set("child", obj.VoidGuard.id)
		spawn:set("sound_spawn", Sound.find("VoidGuardSpawn").id)
		spawn.sprite = Sprite.find("VoidGuardSpawn")
	end
end)

local laserSpawnFunc = setFunc(function(laser, i, platformy)
	local platform = obj.VoidPlatform:findNearest(laser.x, platformy)
	laser:getData().platform = platform
	laser:getData().timer = (2 * 60) + 4 * i
	laser.subimage = i
	laser:getData().parent = obj.VBoss2:find(1)
end)

local nemSpawnFunc = setFunc(function(spawn)
	spawn:set("maxhp", spawn:get("maxhp") * 12)
	spawn:set("hp", spawn:get("maxhp"))
	spawn:set("damage", spawn:get("damage") * 8)
	spawn:getData().noUnlock = true
	spawn:getData().noItems = true
	spawn:getData()._ItemDrop = nil
	
	local s = obj.EfSparks:create(spawn.x, spawn.y + 6)
	s.sprite = spr.EfRecallFail
	s.yscale = 1
	
	local flash = obj.EfFlash:create(0, 0)
	flash.depth = spawn.depth - 1
	flash:set("rate", 0.2)
	flash:set("parent", spawn.id)
end)

obj.VBoss2:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	self.mask = sprites.phase2.mask
	self.sprite = sprites.phase2.body
	selfAc.name = "The Edict"
	selfAc.name2 = "Surreptitious Whisperer"
	selfAc.damage = 200 * Difficulty.getScaling("damage")
	selfAc.maxhp = 3700 * Difficulty.getScaling("hp") * (Difficulty.getScaling("hp") * getScalingFactor())
	selfAc.hp = selfAc.maxhp
	selfAc.exp_worth = 0
	selfAc.point_value = 0
	misc.shakeScreen(60)
	selfAc.sound_death = sDeath2.id
	selfAc.sound_hit = sHit2.id
	selfAc.hit_pitch = 1
	selfAc.pHmax = 1
	
	if global.quality > 1 then
		for i = 0, 30 * global.quality do
			par.VoidPower:burst("above", self.x + math.random(-100, 100), self.y + math.random(-100, 100), 1, col.voidMagenta)
		end
	end
	
	sSpawn2:play()--(0.9 + math.random() * 0.2)
	
	selfData.dmgChildren = {}
	selfData.children = {}
	
	local bkg = obj.bkgVoid:find(1)
	if bkg then
		bkg:getData().move = 7
	end
	
	selfData.quoteTimer = 0
	selfData.quote = ""
	
	local child = obj.BossShape:create(self.x - 102, self.y - 23)
	child:getData().parent = self
	child:getData().xoff = -102
	child:getData().yoff = -23
	child:getData().timeOff = -50
	table.insert(selfData.dmgChildren, child)
	table.insert(selfData.children, child)
	
	local child = obj.BossShape:create(self.x - 68, self.y + 27)
	child:getData().parent = self
	child:getData().xoff = -68
	child:getData().yoff = 27
	child.subimage = 2
	table.insert(selfData.dmgChildren, child)
	table.insert(selfData.children, child)
	
	local child = obj.BossShape2:create(self.x + 71, self.y - 24)
	child:getData().parent = self
	child:getData().xoff = 71
	child:getData().yoff = -24
	child:getData().timeOff = 50
	table.insert(selfData.children, child)
	
	local child = obj.BossShape2:create(self.x + 45, self.y + 26)
	child:getData().parent = self
	child:getData().xoff = 45
	child:getData().yoff = 26
	child:getData().timeOff = 100
	table.insert(selfData.children, child)
	
	misc.hud:set("boss_hp_color", healthBarColor.gml)
	
	selfAc.boss_drop_item = 0
	selfAc.armor = 1000
	selfAc.sync = 0
	
	selfData.knockbackImmune = true
	selfAc.stun_immune = 1
	selfData.lastHp = selfAc.hp
	selfData.timer = 1 * 60
	selfData.timer2 = 1.4 * 60
	selfData.step = -1
	
	local controller = obj.VoidEndController:find(1)
	if controller then
		selfData.targetx = controller.x
		selfData.targety = controller.y
	end
end)
obj.VBoss2:addCallback("step", function(self)
	self.spriteSpeed = 0.17
	
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	local controller = obj.VoidEndController:find(1) or misc.players[1]
	if self.x > controller.x then
		self.xscale = -1
	else
		self.xscale = 1
	end
	
	local hudBoss = Object.findInstance(misc.hud:get("boss_id"))
	if hudBoss and hudBoss:isValid() then
		if hudBoss ~= self then
			misc.hud:set("boss_id", self.id)
			misc.hud:set("boss_text1", selfAc.name)
			misc.hud:set("boss_text2", selfAc.name2)
		end
	end
	
	for _, scope in ipairs(obj.EfScope:findAll()) do
		if not scope:getData().bossCheck then
			scope:getData().bossCheck = true
			local target = Object.findInstance(scope:get("target"))
			if target and target:isValid() and target == self then
				scope:destroy()
			end
		end
	end
	
	if not selfData.angered and selfAc.hp < selfAc.maxhp * 0.5 then
		selfData.angered = true
		local f = obj.EfFlash:create(0, 0)
		f.depth = self.depth - 1
		f:set("parent", self.id)
		misc.shakeScreen(40)
		selfData.timer2 = 2 * 60
	end
	
	if selfData.quoteTimer > 0 then
		selfData.quoteTimer = selfData.quoteTimer - 1
	end
	
	if net.online and net.host and global.timer % (1 * 60) == 0 then
		syncState:sendAsHost(net.ALL, nil, self:getNetIdentity(), selfData.timer, selfData.timer2, selfData.step, selfAc.hp)
	end
	
	local poi = obj.POI:find(1)
	
	if selfData.timer2 > 0 or not poi then
		selfData.timer2 = selfData.timer2 - 1
	else
		if selfData.timer > 0 then
			selfData.timer = selfData.timer - 1
			if selfData.timer > 30 then
				if selfData.step == 2 or selfData.step == 3 then
					if selfData.timer % 5 == 0 then
						sShoot:play(1.1 + math.random() * 0.2, 0.8)
						local bullet = obj.TotemBullet:create(self.x, self.y)
						bullet:getData().parent = self
						bullet:getData().team = selfAc.team
						bullet:getData().damage = selfAc.damage * 0.5
						bullet:getData()._EfColor = col.voidPink
					end
				end
			end
		else
			selfData.step = (selfData.step + 1) % 6
			selfData.timer2 = 1 * 60
			selfData.timer = 3 * 60
			
			sMove:play(0.9 + math.random() * 0.3)
			
			if selfData.step == 0 then
				selfData.targetx = controller.x - 400
				selfData.targety = controller.y - 100
				for i, child in ipairs(selfData.children) do
					if child:getObject() == obj.BossShape then -- only relevant shapes
						if i % 2 ~= 0 or #misc.players > 1 then -- only use one if one player (ew)
							local target
							if i % 2 == 0 then
								target = obj.P:findNearest(self.x - 1000, self.y)
							else
								target = obj.P:findNearest(self.x + 1000, self.y)
							end
							child:getData().mode = 1
							child:getData().targetx = controller.x - 300
							child:getData().targety = target -- linked to instance y, not set position
							child:getData().shootTimer = 60
							if selfData.angered then
								child:getData().shootTime = 60
							else
								child:getData().shootTime = 90
							end
						else
							child:getData().mode = 0
						end
					else
						if i % 2 ~= 0 or #misc.players > 1 then
							child:getData().mode = 1
							child:getData().targetx = selfData.children[i - 2] -- this sucks ...but works :)
							child:getData().targety = selfData.children[i - 2] -- linked to instance y, not set position
							child:getData().targetxoff = -20
							child:getData().targetyoff = 0
						else
							child:getData().mode = 0
						end
					end
				end
			elseif selfData.step == 1 then
				selfData.targetx = controller.x + 400
				selfData.targety = controller.y - 100
				local target = obj.P:findNearest(self.x, self.y)
				for i, child in ipairs(selfData.children) do
					if child:isValid() and child:getObject() == obj.BossShape then
						if i % 2 == 0 or #misc.players > 1 then -- inverted pair
							local target
							if i % 2 ~= 0 then -- inverted
								target = obj.P:findNearest(self.x + 1000, self.y)
							else
								target = obj.P:findNearest(self.x - 1000, self.y)
							end
							child:getData().mode = 1
							child:getData().targetx = controller.x + 300
							child:getData().targety = target
							child:getData().shootTimer = 60
							if selfData.angered then
								child:getData().shootTime = 60
							else
								child:getData().shootTime = 90
							end
						else
							child:getData().mode = 0
						end
					else
						child:getData().mode = 1
						child:getData().targetx = selfData.children[i - 2]
						child:getData().targety = selfData.children[i - 2]
						child:getData().targetxoff = 20
						child:getData().targetyoff = 0
					end
				end
				
			elseif selfData.step == 2 then
				selfData.targetx = controller.x - 400
				selfData.targety = controller.y - 10
				
				for i, child in ipairs(selfData.children) do
					child:getData().mode = 0
				end
				
			elseif selfData.step == 3 then
				selfData.targetx = controller.x + 400
				selfData.targety = controller.y - 10
				
				for _, platform in ipairs(obj.VoidPlatform:findAll()) do
					if not platform:getData().active then
						platform:getData().active = true
					end
				end
				
			elseif selfData.step == 4 then
				selfData.targetx = controller.x
				selfData.targety = controller.y - 90
				local platforms = {}
				for _, platform in ipairs(obj.VoidPlatform:findAll()) do
					if platform:getData().active then
						table.insert(platforms, platform)
					end
				end
				local toDestroy = 3
				if selfData.angered then toDestroy = 6 end
				for i = 1, toDestroy do
					local platformId = math.random(1, #platforms)
					local platform = platforms[platformId]
					table.remove(platforms, platformId)
					if platform then
						createSynced(obj.VBoss2Laser, platform.x + platform:getData().width * 16 / 2, platform.y, laserSpawnFunc, i, platform.y)
					end
				end
				sCharge2:play(0.9 + math.random() * 0.2, 0.6)
					
			elseif selfData.step == 5 then
				local toSpawn = 2
				if selfData.angered then toSpawn = 3 end
				for i = 1, toSpawn do
					local w, h = 900, 500
					local ground = table.irandom(obj.B:findAllRectangle(controller.x - w, controller.y - h, controller.x + w, controller.y + h))
					if ground then
						local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
						local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
						local x, y = math.random(groundL, groundR), ground.y - 15
						createSynced(obj.Spawn, x, y, guardSpawnFunc)
					end
				end
				
				selfData.targetx = controller.x
				selfData.targety = controller.y + 50
				
				selfData.timer2 = 1 * 60
				selfData.timer = 3 * 60
			end
			
			
			if selfData.angered then
				selfData.timer2 = math.ceil(selfData.timer2 * 0.2)
				if not selfData.step == 3 then -- big laser needs its time :)
					selfData.timer = math.ceil(selfData.timer * 0.5)
				end
			end
		end
	end
	
	if selfData.targetx then
		self.x = math.approach(self.x, selfData.targetx, (selfData.targetx - self.x) * math.max(selfAc.pHmax, 0.1) * 0.02)
		self.y = math.approach(self.y, selfData.targety, (selfData.targety - self.y) * math.max(selfAc.pHmax, 0.1)  * 0.02)
		selfAc.ghost_x = self.x
		selfAc.ghost_y = self.y
	end
	
	for _, actor in ipairs(pobj.actors:findAll()) do
		if actor:getData().instakillTimer then
			if actor:getData().instakillTimer > 0 then
				actor:getData().instakillTimer = actor:getData().instakillTimer - 1
			else
				actor:getData().instakillTimer = nil
			end
		end
	end
	
	if not selfData.timeStopped and misc.getTimeStop() > 0 then
		selfData.timeStopped = true
		selfData.quote = table.irandom(quotes.timeStop)
		selfData.quoteTimer = 5 * 60
		if net.online and net.host then
			syncBossQuote:sendAsHost(net.ALL, nil, self:getObject(), selfData.quote, selfData.quoteTimer)
		end
	end
	
	if selfAc.hp > selfAc.maxhp then selfAc.hp = selfData.lastHp end
	if selfData.lastHp ~= selfAc.hp then
		local dmg = selfAc.hp - selfData.lastHp
		for _, child in ipairs(selfData.dmgChildren) do
			if child:isValid() then
				child:set("hp", child:get("hp") + dmg)
				child:getData().lastHp = child:get("hp")
			end
		end
	end
	selfData.lastHp = selfAc.hp
end)
obj.VBoss2:addCallback("draw", function(self)
	local selfData = self:getData()
	local controller = obj.VoidEndController:find(1)
	if selfData.quoteTimer > 0 and controller then
		local xshake, yshake = math.random(0, 1), math.random(0, 1)
		local xx, yy = controller.x + xshake, controller.y + 10 + yshake
		graphics.alpha(1)
		graphics.color(Color.PINK)
		graphics.print(corruptStr(selfData.quote, 8), xx, yy, graphics.FONT_DEFAULT, graphics.ALIGN_MIDDLE)
	end
end)
obj.VBoss2:addCallback("destroy", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	local anim = obj.BossAnim:create(self.x, self.y)
	anim.xscale = self.xscale
	anim.yscale = self.yscale
	anim.sprite = sprites.phase2.death
	anim.alpha = 1
	anim.spriteSpeed = 0.19
	anim:getData().mode = 2
	
	for _, child in ipairs(selfData.children) do
		if child:isValid() then
			child:destroy()
		end
	end
	
	if net.online and net.host then
		syncBossKill:sendAsHost(net.ALL, nil, obj.VBoss1)
	end
	
	for _, actor in ipairs(pobj.actors:findMatching("team", "enemy")) do
		actor:kill()
	end
end)

obj.BossShape:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	self.mask = sprites.phase2.shapesMask
	self.sprite = sprites.phase2.shapes
	self.spriteSpeed = 0
	selfAc.name = "The Edict"
	selfAc.damage = 200 * Difficulty.getScaling("damage")
	selfAc.maxhp = 5000 * Difficulty.getScaling("hp") * (Difficulty.getScaling("hp") * getScalingFactor())
	selfAc.hp = selfAc.maxhp
	selfAc.exp_worth = 0
	selfAc.point_value = 0
	--selfAc.sound_death = sDeath2.id
	selfAc.sound_hit = sHit2.id
	selfAc.hit_pitch = 1
	selfAc.pHmax = 1
	
	selfAc.sync = 0
	selfAc.armor = 1000
	
	selfData.knockbackImmune = true
	selfAc.stun_immune = 1
	selfData.timer = 0
	selfData.timeOff = 0
	selfData.lastHp = selfAc.hp
	selfData.mode = 0
	selfData.xoff = 0
	selfData.yoff = 0
	selfData.targetxoff = 0
	selfData.targetyoff = 0
	selfData.shootTime = 60
	selfData.shootTimer2 = 0
	selfData.shooting = 0
end)
obj.BossShape:addCallback("step", function(self)
	self.spriteSpeed = 0
	
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	if selfData.shootTimer then
		if selfData.shootTimer > 0 then
			selfData.shootTimer = selfData.shootTimer - 1
			par.VoidPower:burst("above", self.x, self.y, 20, col.voidMagenta)
		else
			selfData.shootTimer = nil
			selfData.shootTimer2 = selfData.shootTime
			local flash = obj.EfFlash:create(0, 0)
			flash.depth = self.depth - 1
			flash:set("rate", 0.2)
			flash:set("parent", self.id)
			sCharge:play(0.9 + math.random() * 0.2, 0.6)
		end
	end
	
	if selfData.shootTimer2 > 0 then
		selfData.shootTimer2 = selfData.shootTimer2 - 1
		
		if selfData.shootTimer2 < 45 and selfData.shootTimer2 >= 10 then
			if selfData.shootTimer2 == 44 then
				selfData.parent:fireExplosion(self.x, self.y, 600 / 19, 20 / 4, 1, nil, spr.Sparks4)
				sImpact:play(0.9 + math.random() * 0.2)
				misc.shakeScreen(15)
				local flash = obj.EfFlash:create(0, 0)
				flash.depth = self.depth - 1
				flash:set("rate", 1 / 15)
				flash:set("parent", self.id)
			end
			selfData.shooting = selfData.shootTimer2 - 10
		end
	end
	
	if selfData.parent and selfData.parent:isValid() then
		if selfData.lastHp ~= selfAc.hp then
			local dmg = selfAc.hp - selfData.lastHp
			selfData.parent:set("hp", selfData.parent:get("hp") + dmg)
			selfData.parent:getData().lastHp = selfData.parent:get("hp")
			
			for _, child in ipairs(selfData.parent:getData().dmgChildren) do
				if child ~= self and child:isValid() then
					child:set("hp", child:get("hp") + dmg)
					child:getData().lastHp = child:get("hp")
				end
			end
		end
	end
	selfData.lastHp = selfAc.hp
	
	local targetx, targety = self.x, self.y
	if selfData.shootTimer2 == 0 then
		if selfData.mode == 0 then
			if selfData.parent and selfData.parent:isValid() then
				self.xscale = selfData.parent.xscale
				targetx, targety = selfData.parent.x + selfData.xoff * self.xscale, selfData.parent.y + selfData.yoff
			end
		elseif selfData.mode == 1 then
			
			local controller = obj.VoidEndController:find(1) or obj.P:findNearest()
			if self.x > controller.x then
				self.xscale = -1
			else
				self.xscale = 1
			end
			if isa(selfData.targetx, "Instance") then
				if selfData.targetx:isValid() then
					targetx = selfData.targetx.x + selfData.targetxoff
				end
			else
				targetx = selfData.targetx + selfData.targetxoff
			end
			if isa(selfData.targety, "Instance") then
				if selfData.targety:isValid() then
					targety = selfData.targety.y + selfData.targetyoff
				end
			else
				targety = selfData.targety +  selfData.targetyoff
			end
		end
	end
	local wave = math.sin((global.timer + selfData.timeOff) * 0.05) * 5
	self.x = math.approach(self.x, targetx, (targetx - self.x) * math.max(selfAc.pHmax, 0.1)  * 0.1)
	self.y = math.approach(self.y, targety + wave, (targety + wave - self.y) * math.max(selfAc.pHmax, 0.1)  * 0.1)
	selfAc.ghost_x = self.x
	selfAc.ghost_y = self.y
end)
obj.BossShape:addCallback("draw", function(self)
	local selfData = self:getData()
	
	if selfData.shooting > 0 then
		graphics.alpha(1)
		graphics.color(col.voidPink)
		local w = math.min(selfData.shooting / 20, 1)
		graphics.line(self.x, self.y, self.x + 1000 * self.xscale, self.y, math.sqrt(w) * 20)
		graphics.color(Color.WHITE)
		graphics.line(self.x, self.y, self.x + 1000 * self.xscale, self.y, w * 20)
	end
end)

obj.BossShape2:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	self.sprite = sprites.phase2.shapes
	self.subimage = 3
	self.spriteSpeed = 0
	
	selfData.timer = 0
	selfData.timeOff = 0
	selfData.mode = 0
	selfData.xoff = 0
	selfData.yoff = 0
	selfData.targetxoff = 0
	selfData.targetyoff = 0
end)
obj.BossShape2:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	local targetx, targety = self.x, self.y
	if selfData.mode == 0 then
		if selfData.parent and selfData.parent:isValid() then
			self.xscale = selfData.parent.xscale
			targetx, targety = selfData.parent.x + selfData.xoff * self.xscale, selfData.parent.y + selfData.yoff
		end
	elseif selfData.mode == 1 then
		local controller = obj.VoidEndController:find(1)
		if self.x > controller.x then
			self.xscale = -1
		else
			self.xscale = 1
		end
		if isa(selfData.targetx, "Instance") then
			if selfData.targetx:isValid() then
				targetx = selfData.targetx.x + selfData.targetxoff
			end
		else
			targetx = selfData.targetx + selfData.targetxoff
		end
		if isa(selfData.targety, "Instance") then
			if selfData.targety:isValid() then
				targety = selfData.targety.y + selfData.targetyoff
			end
		else
			targety = selfData.targety +  selfData.targetyoff
		end
	end
	local wave = math.sin((global.timer + selfData.timeOff) * 0.05) * 5
	self.x = math.approach(self.x, targetx, (targetx - self.x) * 0.1)
	self.y = math.approach(self.y, targety + wave, (targety + wave - self.y) * 0.1)
	selfAc.ghost_x = self.x
	selfAc.ghost_y = self.y
end)

obj.VBoss2Laser:addCallback("create", function(self)
	local selfData = self:getData()
	self.spriteSpeed = 0.2
	
	selfData.timer = 3 * 60
	selfData.timer2 = 1.7 * 60
	selfData.team = "enemy"
end)
obj.VBoss2Laser:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	if selfData.timer then
		if selfData.timer > 0 then
			selfData.timer = selfData.timer - 1
		else
			selfData.timer = nil
			self.alpha = 0
			sLaser:play(0.9 + math.random() * 0.2)
			misc.shakeScreen(50)
			if selfData.platform then
				selfData.platform:getData().active = false
			end
		end
	else
		if selfData.timer2 > 0 then
			selfData.timer2 = selfData.timer2 - 1
			local w = math.clamp((selfData.timer2 - 30) / 90, 0, 1)
			local ww = (math.sqrt(w) * 7 * 16) * 0.5
			for _, actor in ipairs(pobj.actors:findAllRectangle(self.x - ww, self.y - 1000, self.x + ww, self.y + 500)) do
				if actor:get("team") ~= selfData.team then
					if actor:getObject() ~= obj.P or not actor:getData().instakillTimer then
						if not procShell(actor, 999999) then
							actor:set("last_hit", obj.VBoss2.id)
							actor:set("last_hit_name", "The Edict")
							actor:set("hp", -666) --heh
							actor:getData().instakillTimer = 1.8 * 60
						end
					end
				elseif not actor:isBoss() then
					if actor:getData().parent ~= selfData.parent then
						actor:destroy()
					end
				end
			end
		else
			self:destroy()
		end
	end
end)
obj.VBoss2Laser:addCallback("draw", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	if not selfData.timer then
		graphics.alpha(1)
		graphics.color(col.voidPink)
		local w = math.min(selfData.timer2 / 90, 1)
		graphics.line(self.x, self.y - 1000, self.x, self.y + 500, math.sqrt(w) * 8 * 16)
		graphics.color(Color.WHITE)
		graphics.line(self.x, self.y - 1000, self.x, self.y + 500, w * 8 * 16)
	end
end)

-- // 3 

obj.VBoss3:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	self.mask = spr.Nothing
	self.sprite = spr.Nothing
	selfAc.name = "The Edict"
	selfAc.name2 = "Surreptitious Whisperer"
	selfAc.damage = 150 * Difficulty.getScaling("damage")
	selfAc.maxhp = 5000 * Difficulty.getScaling("hp") * (Difficulty.getScaling("hp") * getScalingFactor())
	selfAc.hp = selfAc.maxhp
	selfAc.exp_worth = 1000 * Difficulty.getScaling()
	selfAc.point_value = 0
	--selfAc.sound_death = sDeath3.id
	selfAc.sound_hit = sfx.ImpHit.id
	selfAc.hit_pitch = 0.1
	selfAc.pHmax = 1
	
	--sSpawn2:play()--(0.9 + math.random() * 0.2)
	
	misc.hud:set("boss_hp_color", healthBarColor.gml)
	
	selfAc.boss_drop_item = 0
	selfAc.armor = 999990
	selfAc.sync = 0
	
	selfData.knockbackImmune = true
	selfAc.stun_immune = 1
	selfData.lastHp = selfAc.hp
	selfData.timer = 3 * 60
	selfData.timer2 = 0
	selfData.timer3 = 0
	selfData.step = 0
	selfData.grow = 0
	
	local bkg = obj.bkgVoid:find(1)
	if bkg then
		bkg:getData().move = 1 
	end
	
	Event.setActive(Event.find("Storm"), 1, 999999)
	
	local controller = obj.VoidEndController:find(1)
	if controller then
		selfData.targetx = controller.x
		selfData.targety = controller.y
	end
	obj.bkgVoid2:create(controller.x, controller.y)
end)

obj.VBoss3:addCallback("step", function(self)
	self.spriteSpeed = 0.17
	
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	local controller = obj.VoidEndController:find(1)
	
	if math.chance(25) then
		par.VoidPortal:burst("middle", self.x, self.y, 1)
	end
	
	if not selfData.angered and selfAc.hp < selfAc.maxhp * 0.5 then
		selfData.angered = true
	end
	
	for _, scope in ipairs(obj.EfScope:findAll()) do
		if not scope:getData().bossCheck then
			scope:getData().bossCheck = true
			local target = Object.findInstance(scope:get("target"))
			if target and target:isValid() and target == self then
				scope:destroy()
			end
		end
	end
	
	local hudBoss = Object.findInstance(misc.hud:get("boss_id"))
	if hudBoss and hudBoss:isValid() then
		if hudBoss ~= self then
			misc.hud:set("boss_id", self.id)
			misc.hud:set("boss_text1", selfAc.name)
			misc.hud:set("boss_text2", selfAc.name2)
		end
	end
	
	if net.online and net.host and global.timer % (1 * 30) == 0 then
		syncState:sendAsHost(net.ALL, nil, self:getNetIdentity(), selfData.timer, selfData.timer2, selfData.step, selfAc.hp)
	end
	
	local poi = obj.POI:find(1)
	if selfData.timer > 0 or not poi then
		selfData.timer = selfData.timer - 1
	else
		if selfData.step == 0 then
			if selfData.createdNems then
				if #pobj.actors:findMatching("team", "enemy") == 1 then
					selfData.step = selfData.step + 1
					selfData.timer = 3 * 60
					--selfData.timer2 = 1 * 60
				end
			else
				selfData.createdNems = true
				if net.host then
					local bossNemeses = NemesisBoss.get()
					local edictNemeses = {}
					for o, d in pairs(bossNemeses) do
						table.insert(edictNemeses, o)
					end
					log(edictNemeses)
		
					local validNemeses = {}
					for i, object in ipairs(edictNemeses) do
						if not runData["killed"..object:getName()] then
							table.insert(validNemeses, object)
						end
					end
					sfx.Teleporter:play()
					for i = 1, 3 do
						if  #validNemeses == 0 then
							break
						end
						local id = math.random(1, #validNemeses)
						local object = validNemeses[id]
						table.remove(validNemeses, id)
						local grounds = {}
						local w, h = 500, 300
						for _, ground in ipairs(obj.B:findAllRectangle(self.x - w, self.y - h, self.x + w, self.y + h)) do
							table.insert(grounds, ground)
						end
						if not runData["killed"..object:getName()] then
							local index = math.random(1, #grounds)
							local ground = grounds[index]
							table.remove(grounds, index)
							local groundL = ground.x - (ground.sprite.boundingBoxLeft * ground.xscale)
							local groundR = ground.x + (ground.sprite.boundingBoxRight * ground.xscale)
							local x = math.random(groundL, groundR)
							local y = ground.y
							
							createSynced(object, x, y - 6, nemSpawnFunc)
						end
					end
				end
			end
			
		elseif selfData.step == 1 then
			--selfData.grow = selfData.grow + 0.005
			
			if selfData.timer2 > 0 then
				selfData.timer2 = selfData.timer2 - 1
				
				if selfData.timer2 > 60 * 18 or (selfData.timer2 > 60 * 8 and selfData.timer2 < 60 * 10) then
					if selfData.timer3 > 0 then
						selfData.timer3 = selfData.timer3 - 1
					else
						local count = 4
						for i = 1, count do
							local bullet = obj.VBoss3Orb:create(self.x, self.y)
							bullet:getData().parent = self
							bullet:getData().angleOff = ((360 / count) * i) --+ (360 / count) * 0.5
							if selfData.angered then
								if selfData.t and selfData.t % 2 == 0 then bullet:getData().dir = -1 end
							end
							if selfData.angered then bullet:getData().speed = 1.5 end
						end
						sShoot:play(0.9 + math.random() * 0.2, 0.8)
						selfData.timer3 = 11
						if selfData.angered then selfData.timer3 = 9 end
						selfData.t = (selfData.t or 0) + 1
					end
				else
					if selfData.timer3 > 0 then
						selfData.timer3 = selfData.timer3 - 1
					else
						for _, player in ipairs(misc.players) do
							if player:get("dead") == 0 then
								local bullet = obj.TotemBullet:create(self.x, self.y)
								bullet:getData().parent = self
								bullet:getData().team = selfAc.team
								bullet:getData().damage = selfAc.damage
								bullet:getData()._EfColor = col.voidPink
								bullet:getData().target = player
							end
						end
						sShoot:play(0.8 + math.random() * 0.2, 0.8)
						selfData.timer3 = 30
					end
				end
				
				-- weird code starts here
				local timer = ((60 * 20) - selfData.timer2) / 60
				
				-- its in reverse order :D
				
				if timer >= 16 then -- REMOVE SIDES 2
					if selfData.platform3 then
						selfData.platform3 = nil
						for _, platform in ipairs(obj.VoidPlatform:findAll()) do
							if platform:getData().rope == 10 then
								platform:getData().life = 60
								platform:getData().flash = 60
							end
						end
					end
				elseif timer >= 15 then -- ADD BASE
					if not selfData.platform1 then
						selfData.platform1 = true
						local midx = controller.x
						local platform = obj.VoidPlatform:create(midx - 10 * 16, 2000 + 16 * 3)
						platform:getData().width = 6
						local platform = obj.VoidPlatform:create(midx + 4 * 16, 2000 + 16 * 3)
						platform:getData().width = 6
						local platform = obj.VoidPlatform:create(midx - 4 * 16, 2000 + 16 * 2)
						platform:getData().width = 8
						local platform = obj.VoidPlatform:create(midx - 20 * 16, 2000 + 16 * 2)
						platform:getData().width = 10
						local platform = obj.VoidPlatform:create(midx + 10 * 16, 2000 + 16 * 2)
						platform:getData().width = 10
					end
				elseif timer >= 12 then -- REMOVE SIDES 1
					if selfData.platform2 then
						selfData.platform2 = nil
						for _, platform in ipairs(obj.VoidPlatform:findAll()) do
							if platform:getData().rope == 8 then
								platform:getData().life = 60
								platform:getData().flash = 60
							end
						end
					end
					local midx = controller.x
					local horn1 = #obj.VoidHorn:findMatching("xscale", 1) == 0
					local horn2 = #obj.VoidHorn:findMatching("xscale", -1) == 0
					if horn1 then
						obj.VoidHorn:create(midx + 17 * 16, 2000 - 16 * 14):set("xscale", 1) -- meh
					end
					if horn2 then
						local vh = obj.VoidHorn:create(midx - 17 * 16, 2000 - 16 * 14):set("xscale", -1) -- :/
						vh.xscale = -1
					end
				elseif timer >= 9 then -- REMOVE BASE
					if selfData.platform1 then
						selfData.platform1 = nil
						for _, platform in ipairs(obj.VoidPlatform:findAll()) do
							if platform:getData().rope == 0 then
								platform:getData().life = 60
								platform:getData().flash = 60
							end
						end
					end
				elseif timer >= 8 then -- SIDES 2
					if not selfData.platform3 then
						selfData.platform3 = true
						local midx = controller.x
						local platform = obj.VoidPlatform:create(midx + 14 * 16, 2000 - 16 * 12)
						platform:getData().width = 6
						platform:getData().rope = 10
						local platform = obj.VoidPlatform:create(midx - (6 + 14) * 16, 2000 - 16 * 12)
						platform:getData().width = 6
						platform:getData().rope = 10
					end
				elseif timer >= 2 then -- SIDES
					if not selfData.platform2 then
						selfData.platform2 = true
						local midx = controller.x
						local platform = obj.VoidPlatform:create(midx + 10 * 16, 2000 - 16 * 7)
						platform:getData().width = 6
						platform:getData().rope = 8
						local platform = obj.VoidPlatform:create(midx - (6 + 10) * 16, 2000 - 16 * 7)
						platform:getData().width = 6
						platform:getData().rope = 8
					end
				end
				
			else
				selfData.timer2 = 60 * 20
			end
		end
		
	end
	
	if not selfData.grew then
		if selfData.grow < 1 then
			selfData.grow = selfData.grow + 0.002
		else
			selfData.grew = true
		end
	end
	
	if selfData.targetx then
		self.x = math.approach(self.x, selfData.targetx, (selfData.targetx - self.x) * 0.01 * math.max(selfAc.pHmax, 0.1) )
		self.y = math.approach(self.y, selfData.targety, (selfData.targety - self.y) * 0.01 * math.max(selfAc.pHmax, 0.1) )
		selfAc.ghost_x = self.x
		selfAc.ghost_y = self.y
	end
end)
obj.VBoss3:addCallback("draw", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	local sizeRandom = math.random(5)
	graphics.color(col.voidMagenta)
	graphics.alpha(self.alpha)
	graphics.circle(self.x, self.y, sizeRandom + 35 * selfData.grow, false)
	graphics.color(Color.WHITE)
	graphics.circle(self.x, self.y, sizeRandom + 15 * selfData.grow, false)
end)
obj.VBoss3:addCallback("destroy", function(self)
	Sound.setMusic(nil)
	runData.voidWin = 60 * 15
	if Achievement.find("Seraph") then
		Achievement.find("Seraph"):increment(1)
	end
	
	if net.online and net.host then
		syncBossKill:sendAsHost(net.ALL, nil, obj.VBoss1)
	end
	
	for _, h in ipairs(obj.VoidHorn:findAll()) do -- :)
		if h:isValid() then
			par.VoidPower:burst("above", h.x, h.y, 5, col.voidMagenta)
			h:destroy()
		end
	end
	for _, o in ipairs(obj.VBoss3Orb:findAll()) do -- :(
		o:getData().life = 120
	end
	
	sDeath3:play(0.9, 1.1)
	sDeath3:play(0.4)
	
	local flash = obj.WhiteFlash:create(0, 0)
	flash:set("rate", 0.01)
	local flash2 = obj.WhiteFlash:create(0, 0)
	flash2:set("rate", 0.005)
	flash2.blendColor = col.voidMagenta
	par.VoidPortal:burst("middle", self.x, self.y, 20)
	
	local controller = obj.VoidEndController:find(1)
	local slots = obj.ArtifactSlots:find(1)
	if slots and slots:getData().hasAll and net.host then
		obj.DestinyPickup:create(controller.x, controller.y)
	end
	
	Event.setActive(nil, 1, 1)
	
	local bkg = obj.bkgVoid:find(1)
	bkg:getData().move = 1
	for _, actor in ipairs(pobj.actors:findMatching("team", "enemy")) do
		actor:kill()
	end
	
	for _, player in ipairs(misc.players) do
		local count = player:countItem(it.PeculiarRock)
		if count > 0 then
			player:removeItem(it.PeculiarRock, count)
			if net.host then
				it.TaintedFate:create(self.x, self.y - 10)
			end
			break
		end
	end
end)

obj.VBoss3Orb:addCallback("create", function(self)
	local selfAc = self:getAccessor()
	local selfData = self:getData()
	
	self.mask = spr.Nothing
	self.sprite = spr.Nothing
	selfData.timer = 0
	selfData.life = 60 * 11
	selfData.size = 7
	selfData.angleOff = 0
	selfData.speed = 1
	selfData.dir = 1
	selfData.damage = 0.7
end)
obj.VBoss3Orb:addCallback("step", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	selfData.timer = selfData.timer + 1
	
	if selfData.parent and selfData.parent:isValid() then
		local r = math.rad(selfData.timer + selfData.angleOff)
		local dir = selfData.dir
		selfData.targetx = selfData.parent.x + math.cos(r * dir * selfData.speed) * selfData.timer * 1 * selfData.speed
		selfData.targety = selfData.parent.y + math.sin(r * dir * selfData.speed) * selfData.timer * 1 * selfData.speed
	end
	
	if selfData.targetx then
		self.x = math.approach(self.x, selfData.targetx, (selfData.targetx - self.x) * 0.01 * selfData.speed)
		self.y = math.approach(self.y, selfData.targety, (selfData.targety - self.y) * 0.01 * selfData.speed)
	end
	
	local parent = selfData.parent
	local r = selfData.size * 1
	if parent and parent:isValid() then
		local team = parent:get("team")
		for _, actor in ipairs(pobj.actors:findAllEllipse(self.x - r, self.y - r, self.x + r, self.y + r)) do
			if actor:get("team") ~= team then
				
				local damager = parent:fireExplosion(self.x, self.y, r / 19, r / 4, selfData.damage, spr.JellyMissile, nil)
				selfData.life = 0
				break
			end
		end
	end
	
	
	if selfData.life > 0 then
		self.alpha = selfData.life * 0.05
		selfData.life = selfData.life - 1
	else
		self:destroy()
	end
end)
obj.VBoss3Orb:addCallback("draw", function(self)
	local selfAc = self:getAccessor() 
	local selfData = self:getData()
	
	local sizeRandom = math.random(3)
	graphics.color(col.voidMagenta)
	graphics.alpha(self.alpha)
	graphics.circle(self.x, self.y, sizeRandom + selfData.size, false)
	graphics.color(Color.WHITE)
	graphics.circle(self.x, self.y, sizeRandom + selfData.size * 0.6, false)
end)


callback.register("onLoad", function() -- last entry
	mlog.VoidBoss = MonsterLog.new("VoidBoss")
	MonsterLog.map[obj.VBoss3] = mlog.VoidBoss
	mlog.VoidBoss.displayName = "The Edict"
	mlog.VoidBoss.story = "???\n\nIt's dark..\n\n...\n\nIt calls, it tempts..\nShe whispers.\n\nMy body is cold,\nThe time.. is strange?\n\nA body, she craves..\nTangled in constructs..\nFree her..?\n\nIt is foggy, where..?\nHer extent. Her ruling.\nExpands..\n\nIt calls, it tempts.\n\n???"
	mlog.VoidBoss.statHP = 20000
	mlog.VoidBoss.statDamage = 100
	mlog.VoidBoss.statSpeed = 4
	mlog.VoidBoss.sprite = Sprite.load("VBossLog", path2.."LogBook", 8, 130, 31)
	mlog.VoidBoss.portrait = Sprite.load("VBossPortrait", path2.."Portrait", 1, 119, 119)
end, 1)

local path = "Items/Resources/"

it["3DVisor"] = Item.new("3D Visor")
it["3DVisor"].pickupText = "On activating the teleporter, all enemies are briefly marked for an instakill."
it["3DVisor"].sprite = Sprite.load("3DVisor", path.."3D Visor.png", 1, 15, 15)
it["3DVisor"]:setTier("rare")
it["3DVisor"]:setLog{
	group = "rare",
	description = "On activating the teleporter, &y&all enemies are briefly marked for an instakill.",
	story = "Thank you for trusting us, this delivery wouldn't be possible without you or our partners ETECH and AACOM.\nPackage contents:\n-3D Visor (2000s model)\n-One month premium subscription to our online store.\n-Retro care kit (x2)\n\n\nEnjoy!\nAnd remember, if you aren't satisfied, returns are always an option!",
	destination = "33,\nGolden Shore,\nEarth",
	date = "06/07/2056"
}

local colCyan = Color.fromHex(0x00FFFF)

local onStepCall = function()
	for _, teleporter in pairs(obj.Teleporter:findAll()) do
		if teleporter:get("active") > 0 then
			if not teleporter:getData().done3d then
				teleporter:getData().done3d = true
				
				local visorCount = 0
				for _, player in ipairs(misc.players) do
					visorCount = visorCount + player:countItem(it["3DVisor"])
				end
				
				if visorCount > 0 then
					sfx.JellyDeath:play(3.8 + math.random() * 0.5, 0.5)
					for _, actor in pairs(pobj.actors:findAll()) do
						if actor:get("team") == "enemy" then
							actor:getData().visorEffect = (5 + visorCount * 7) * 60
						end
					end
				end
			end
		end
	end
end
local onActorStepCall = function(actor)
	if actor:getData().visorEffect then
		if actor:getData().visorEffect > 0 then
			actor:getData().visorEffect = actor:getData().visorEffect - 1
		else
			actor:getData().visorEffect = nil
		end
	end
end
local onHitCall = function(damager, hit, x, y)
	if hit:getData().visorEffect then
		local parent = damager:getParent()
		if parent and parent:isValid() and isa(parent, "PlayerInstance") then
			--damager:set("damage", (hit:get("hp") or 1) * 100)
			hit:set("hp", -1000)
			if hit:getObject() == obj.WormBody then
				local worm = Object.findInstance(hit:get("parent"))
				if worm and worm:isValid() then
					worm:set("hp", -1000)
				end
			end
			damager:set("damage", 0)
			if global.showDamage then
				misc.damage(9999999, hit.x, hit.y - (hit:getAnimation("idle") or hit.sprite).yorigin - 4 - damager:get("climb"), true, Color.AQUA)
			end
			damager:set("critical", 1)
			for i = 0, 5 * global.quality do
				if math.chance(50) then
					par.Visor:burst("above", hit.x, hit.y, 1, colCyan)
				else
					par.Visor:burst("above", hit.x, hit.y, 1, Color.RED)
				end
			end
			sfx.JellyDeath:play(4.8 + math.random() * 0.5)
		end
	end
end

local drawCall = function()
	graphics.setBlendMode("additive")
	local off = math.sin(global.timer * 0.1) * 0.7 + 2
	local alpha = 0.5--math.sin(global.timer * 0.1) * 0.2 + 0.2
	for _, enemy in ipairs(pobj.enemies:findAll()) do
		if enemy:getData().visorEffect and onScreen(enemy) then
			graphics.drawImage{
				image = enemy.sprite,
				subimage = enemy.subimage,
				x = enemy.x - off,
				y = enemy.y,
				solidColor = colCyan,
				xscale = enemy.xscale,
				yscale = enemy.yscale,
				angle = enemy.angle,
				alpha = enemy.alpha * alpha
			}
			graphics.drawImage{
				image = enemy.sprite,
				subimage = enemy.subimage,
				x = enemy.x + off,
				y = enemy.y,
				solidColor = Color.RED,
				xscale = enemy.xscale,
				yscale = enemy.yscale,
				angle = enemy.angle,
				alpha = enemy.alpha * alpha
			}
		end
	end
	graphics.setBlendMode("normal")
end

it["3DVisor"]:addCallback("pickup", function(player)
	tcallback.register("onStep", onStepCall)
	tcallback.register("onHit", onHitCall)
	tcallback.register("onActorStep", onActorStepCall)
	graphics.bindDepth(2, drawCall)
end)

local addedCompatEnemies = {
	[obj.Jelly] = true,
	[obj.JellyG2] = true,
	[obj.Bug] = true
}
local ghostFunc = setFunc(function(actor, maskCount, xscale)
	makeGhost(actor, maskCount)
	actor.xscale = xscale
	actor.yscale = math.abs(xscale)
end)
local onNPCDeathProcCall = function(actor, player)
	if addedCompatEnemies[actor:getObject()] then
		local happiestMask = player:countItem(it.HappiestMask)
		if happiestMask > 0 and actor:get("team") ~= "player" then
			--createSynced(actor:getObject(), actor.x, actor.y, ghostFunc, happiestMask, actor.xscale)
			table.insert(askRun, {createSynced, {actor:getObject(), actor.x, actor.y, ghostFunc, happiestMask, actor.xscale}})
		end
	end
end
local onStepCall = function()
	for object, _ in pairs(addedCompatEnemies) do
		for _, actor in ipairs(object:findMatching("ghost", 1)) do
			local target = Object.findInstance(actor:get("target"))
			if target and target:isValid() and target:getObject() == obj.POI then target = Object.findInstance(target:get("parent")) end
			local selfTeam = actor:get("team")
			if not target or target:isValid() and target:get("team") == selfTeam then
				local newTarget = nearestMatchingOp(actor, pobj.actors, "team", "~=", selfTeam)
				if newTarget then
					if not newTarget:get("parent") then
						newTarget:set("parent", newTarget.id) -- awful fix for hardcoded jelly targetting poi parent lookup
					end
					actor:set("target", newTarget.id) 
				end
			end
			if actor:get("death_timer") > 0 then
				actor:set("death_timer", actor:get("death_timer") - 1)
				--[[if actor:get("death_timer") < 10 then
					actor.alpha = actor:get("death_timer") * 0.1
				end]]
			else
				actor:delete()
			end
		end
	end
end

it.HappiestMask:addCallback("pickup", function(player)
	tcallback.register("onNPCDeathProc", onNPCDeathProcCall)
	tcallback.register("onStep", onStepCall)
end)

it.JarofSouls:addCallback("use", function(player)
	for object, _ in pairs(addedCompatEnemies) do
		local r = 600
		for _, actor in ipairs(object:findAllEllipse(player.x - r, player.y - r, player.x + r, player.y + r)) do
			createSynced(object, actor.x, actor.y, ghostFunc, 1, actor.xscale)
		end
	end
	tcallback.register("onStep", onStepCall)
end)
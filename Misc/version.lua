-- Main menu versioning
local function split(str, maxLength)
	local linetable = {}
	local line
	str:gsub('(%s*)(%S+)', 
		function(spc, word)
			if spc and spc:find("\n") then
				table.insert(linetable, line)
				line = word
			elseif not line or #line + #spc + #word > maxLength then
				table.insert(linetable, line)
				line = word
			else
				line = line..spc..word
			end
		end
	)
	table.insert(linetable, line)
	local finalstring = ""
	for i, str in ipairs(linetable) do
		local fin = "\n"
		if i == #linetable then fin = "" end
		finalstring = finalstring..str..fin
	end
	return finalstring
end

local ii = 0
local patchNotes = [[PATCH NOTES:

- Tweaked Nucleus Gems to no longer override Artifact of Gathering.
- Rewrote many survivor skills for greater accuracy and clarity.
- Tab menu now has better support for different zoom scales.
- Tab menu now displays current speed for greater accuracy.
- Corrected many item stats and stacking values on the tab menu.
- Corrected many instances of incorrect skill damage values.
- Updated credits to be more consistent with the vanilla ones.
- Updated credits to include recent supporters and wiki-editors.
- Wyvernlings no longer get distracted by map elements.
- Removed some stray pixels on DU-T's character select sprite.
- Removed the dysfunctional ss_disable_items flag.
- Reverted Boaroness name change. Can be unreverted with ss_nomad
- Added better support for external vestiges and NPC dialogue.
- Added Shattered Mirror support for more skills.
- Added unique sprites for Baroness' Ancient Scepter.
- Added optional heat drain tweak for Pyro - ss_experimental_pyro 
- Fixed Baroness' Focusing Beam not scaling with crit or Mirror.
- Fixed Heaven Cracker activating every 8 shots on Arbalist.
- Fixed Arbalist's Cluster Bombs' sprites to show her firing twice.
- Fixed many survivor skill interactions with Shattered Mirror.
- Fixed the sprites of many variant's skills in the select screen
- Fixed an off-by-one error on Combatant's Scepter upgrade.
- Fixed jitter on item displays, special player names and bars.
- Fixed Low Quality Speakers' visual effect being inverted.
- Fixed some missing clouds on the alternate Stray Tarn Layout.
- Fixed stage backgrounds having holes on 1x zoom setting.
- Fixed the unique trade from overriding Shattered Mirror's effect. 
- Fixed N-G's primary bypassing the global damage multiplier.
- Fixed multiple issues with Boaroness' skill icons in game.
- Fixed the Ancient Scepter not stacking on Boaroness.
- Fixed some variant descriptions referencing the base survivors.
- Fixed Explorer's Key opening Small Void Chests or treasure.
- Fixed Pyro and Beekeeper being cut off in the tab menu.
- Fixed many interactables lacking screen shake effects.
- Fixed Red Whip stacking behaviour and adjusted stacking values.
- Fixed Coffee Bag giving slightly more speed than intended.
- Fixed dysfunctional bullet spread on Bandit's variants.
- Fixed Nemesis CHEF not appearing in the End of the Line.
- Fixed HP modifier in the ruleset not impacting variants.
- Fixed using Cloaking Headband breaking Bandit's invisibilty.
- Fixed Swift Skateboard not working on Pyro and Beekeeper.
- Fixed Galvanic Core dealing damage to invulnerable enemies.
- Fixed the last row of the command crate not displaying lock icon.
- Fixed N-G's and Nemesis Sniper's primaries vertical offsets.
- Fixed visual bug between Relic of Echelon and Composite Injector. 
- Fixed a RoRML bug where CHEF's oil failed to slow down enemies.
- Fixed GML errors when pausing vestige fights or getting cursed.
- Fixed Metachronic Trinket not always reducing the charge time of active teleporters on pickup.
- - - - - - - - - - - -
For the full log enter:
idk lol]]
--[[- - - - - - - - - - - -
For the full log enter:]]
-- pastebin.com/0xjghHLA (dev)
-- pastebin.com/JkJ2tMAB (stable)

local col = Color.fromHex(0x808080)
local function drawVersionName()
	local verString = "Starstorm "..modloader.getModVersion("Starstorm")
	local w, h = graphics.getGameResolution()
	local mx, my = input.getMousePos(true)
	
	graphics.color(col)
	graphics.alpha(1)
	graphics.print(verString, w - 3, 3, 3, 2)
	
	local verWidth = graphics.textWidth(verString, 1)
	local verHeight = graphics.textHeight(verString, 3)
	
	if mx > w - verWidth - 6 and my < verHeight + 3 then
		if ii < 1 then
			ii = ii + 0.2
		end
	elseif ii > 0 then
		ii = ii - 0.2
	end
	
	if ii > 0 then
		local notesString = split(patchNotes, math.floor(w * 0.07))
		
		local notesWidth = graphics.textWidth(notesString, 3)
		local notesHeight = graphics.textHeight(notesString, 3)
		
		local twidth = 3 + notesWidth + 3
		local theight = 3 + verHeight + 1 + notesHeight + 3
		
		local yy = (ii - 1) * 10
		
		graphics.color(Color.GRAY)
		graphics.alpha(ii * 0.5)
		graphics.rectangle(w - twidth, 0, w, theight + yy, false)
		graphics.rectangle(w - twidth - 1, 0, w - twidth, theight - 1 + yy, false)
		
		graphics.alpha(ii)
		graphics.color(Color.WHITE)
		graphics.print(verString, w - 3, 3, 3, 2)
		graphics.color(col)
		graphics.print(notesString, w - 3 - notesWidth, 3 + verHeight + 1 + yy, 3)
	end
end
callback.register("globalRoomStart", function(room)
	if room == rm.Start then
		graphics.bindDepth(-99, drawVersionName)
	end
end)

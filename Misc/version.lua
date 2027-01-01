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

- Tweaked many skill descriptions for greater accuracy and clarity.
- Renamed Acerbid's Z skill to Corrosive Spit for consistency.
- Reverted Boaroness name change - can be unreverted with ss_nomad.
- Renamed the classic ruleset to be called default ruleset.
- Fixed the ruleset text being offset one pixel to the right.
- Updated credits visuals to be more consistent with vanilla.
- Corrected many instances of incorrect skill damage values.
- Corrected many item stats and stacking values on the tab menu.
- Updated tab menu to support different zoom scales better.
- Updated tab menu to display current speed for greater accuracy.
- Tweaked tab menu speed to be displayed with two decimal places
- Fixed Pyro and Beekeeper being cut off in the tab menu.
- Fixed HP modifier in the ruleset not applying to variants.
- Updated credits to include recent supporters and wiki-editors.
- Added better support for external vestiges and NPC dialogue.
- Fixed ss_disable_skins causing errors upon launching the game.
- Added optional heat drain tweak for Pyro - ss_experimental_pyro.
- Tweaked Huntress's Vestige to be able to attack whilst walking.
- Removed the broken ss_disable_items flag, use rulebook instead.
- Fixed some stray pixels on DU-T and Cyborg's select sprites.
- Added unique sprites for Baroness' Ancient Scepter upgrade.
- Fixed Arbalist's Cluster Bombs' sprites to show her firing twice.
- Fixed some issues with Nemesis HAN-D's climb and Scepter sprites
- Fixed Heaven Cracker activating every 8 shots on Arbalist.
- Tweaked Nemesis Executioner's minions to use Shattered Mirror.
- Fixed Shattered mirror duplicating Specialist's Dirt Bomb twice.
- Fixed Baroness' Focusing Beam not scaling with crit or Mirror.
- Fixed the unique trade from overriding Shattered Mirror's effect. 
- Fixed the sprites of many variant's skills in the select screen.
- Fixed an off-by-one error on Combatant's Scepter upgrade.
- Fixed some variant skill descriptions referencing base survivors.
- Fixed dysfunctional bullet spread on Bandit's variants.
- Added damage number offsets for Chirr's Life Thorns.
- Added Shattered Mirror support for many survivor skills.
- Fixed vertical offsets on N-G's and Nemesis Sniper's Z skills.
- Fixed N-G's primary bypassing the global damage multiplier.
- Fixed multiple issues with Boaroness' skill icons in game.
- Tweaked Boaroness to have stacking Ancient Scepter benefits.
- Fixed jitter on Legionary, Arbalist and Nemesis Huntress.
- Fixed jitter on item displays, special player names and bars.
- Tweaked many item sprite offsets for neater logbook appearance.
- Fixed some stray pixels on a few white item sprites.
- Updated Nucleus Gems to no longer override Artifact of Gathering.
- Tweaked Wyvernlings to no longer get distracted by map elements.
- Fixed Explorer's Key not opening Small Void Chests and treasure.
- Fixed Red Whip stacking behaviour and adjusted stacking values.
- Fixed Coffee Bag giving slightly more speed than intended.
- Fixed Cloaking Headband breaking Bandit's invisibilty when used.
- Fixed Galvanic Core and Bane Flask damaging invulnerable enemies.
- Fixed Swift Skateboard not working on Pyro and Beekeeper.
- Fixed Hottest Sauce's interaction with invalid G-Hook placements.
- Fixed Low Quality Speakers' visual effect being inverted.
- Fixed visual bug between Relic of Echelon and Composite Injector. 
- Fixed many interactables lacking screen shake effects.
- Fixed the last row of the command crate not displaying lock icon.
- Fixed some missing clouds on the alternate Stray Tarn Layout.
- Fixed visual bugs with stage backgrounds on low zoom settings.
- Fixed Nemesis CHEF not appearing in the End of the Line.
- Fixed GML errors when pausing vestige fights or getting cursed.
- Fixed a RoRML bug where CHEF's oil failed to slow down enemies.
- Fixed Metachronic Trinket not always reducing the charge time of active teleporters on pickup.]]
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

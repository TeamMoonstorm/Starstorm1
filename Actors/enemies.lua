-- Regular
require("Actors.suicider")
require("Actors.lamp")
require("Actors.mimic")
require("Actors.squallelver")
require("Actors.scrounger")
require("Actors.admonitor")
require("Actors.gatekeeper")

-- Void
require("Actors.shudder")
require("Actors.twirl")
require("Actors.skewer")
require("Actors.amalgolem")
require("Actors.caregiver")
require("Actors.vguard")

-- Bosses
require("Actors.sandcrabking")
require("Actors.post")
require("Actors.eye")
require("Actors.hive")
require("Actors.totem")
require("Actors.squalleel")
require("Actors.scalelesswyvern")


mlog.Stray = MonsterLog.new("Stray")
MonsterLog.map[obj.Amalgolem] = mlog.Stray
MonsterLog.map[obj.Shudder] = mlog.Stray
MonsterLog.map[obj.Twirl] = mlog.Stray
MonsterLog.map[obj.Caregiver] = mlog.Stray
MonsterLog.map[obj.Skewer] = mlog.Stray
mlog.Stray.displayName = "The Stray"
mlog.Stray.story = "How phenomenal, how life finds its way even in the most outlandish environments. Despite all their wildly different characteristics these creatures all share a lack of pigmentation, and a distinct sensibility (and attraction!) to light, like flies on a lamp, they don't seem particularly intelligent.\n\nPerhaps some of them share an ancestor with creatures found on the planet? Or perhaps there's more to their origins hiding in this odd, uncanny place."
mlog.Stray.statHP = 500
mlog.Stray.statDamage = 25
mlog.Stray.statSpeed = 1
mlog.Stray.sprite = Sprite.find("AmalgolemWalk")
mlog.Stray.portrait = Sprite.load("StrayPortrait", "Actors/Stray/Portrait", 1, 119, 119)

-- Super Bosses
require("Actors.providence")
require("Actors.boss")
require("Actors.arraign")

-- Nemeses
require("Actors.ncommando")
require("Actors.nenforcer")
require("Actors.nbandit")
require("Actors.nhuntress")
require("Actors.nhand")
require("Actors.nminer")
require("Actors.nsniper")
require("Actors.nacrid")
require("Actors.nmercenary")
require("Actors.nloader")
require("Actors.nchef")
require("Actors.nexecutioner")

-- Other
require("Actors.monkey")
require("Actors.grub")
require("Actors.protector")
require("Actors.goat")
require("Actors.paul")
require("Actors.hopoo")
require("Actors.zanzan")
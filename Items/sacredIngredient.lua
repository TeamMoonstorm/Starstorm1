local path = "Items/Resources/"

it.SacredIngredient = Item.new("Sacred Ingredient")
local sSacredIngredient = Sound.load("SacredIngredient", path.."sacredIngredient")
it.SacredIngredient.pickupText = "For all the bad omens." 
it.SacredIngredient.sprite = Sprite.load("SacredIngredient", path.."Sacred Ingredient.png", 1, 15, 16)
itp.sibylline:add(it.SacredIngredient)
it.SacredIngredient.color = col.itemSibyline
callback.register("onLogBookSibylline", function()
it.SacredIngredient:setLog{
	group = "end",
	description = "Gain &y&unlimited attempts&!& at shrines.",
	story = "Probably not for my consumption but it is astoundingly tempting... Will I be able to stop myself?",
	priority = "&"..it.SacredIngredient.color.gml.."&Unknown",
	destination = "",
	date = "Unknown"
}
end)

ss.whitelist.sacredIngredient = {
	[obj.Shrine1] = true,
	[obj.Shrine2] = true,
	[obj.Shrine3] = true,
	[obj.Shrine4] = true,
	[obj.Shrine5] = true
}
callback.register("onLoad", function()
	ss.whitelist.sacredIngredient[obj.QuestShrine] = true
	ss.whitelist.sacredIngredient[obj.SwordShrine] = true
end)

local shrineFunc = function(int, player)
	local intObject = int:getObject()
	if player:getData().sacredIngredient and ss.whitelist.sacredIngredient[intObject] then
		if int:get("charges") and int:get("charges") <= 1 then
			int:set("charges", int:get("charges") + 1)
		end
		sSacredIngredient:play(0.9 + math.random() * 0.2)
		for i = 1, 10 do
			local w = (int.mask or int.sprite).width * 0.5
			par.Divine:burst("above", int.x + math.random(-w, w), int.y, 1)
		end
		local o = obj.EfOutline:create(0,0)
		o:set("parent", int.id)
		o.blendColor = Color.fromHex(0xDD9527)
	end
end

if obj.NemesisChef then
	NPC.registerBossDrops(obj.NemesisChef, 100)
	NPC.addBossItem(obj.NemesisChef, it.SacredIngredient)
end
callback.register("onItemPickup", function(item, player)
	if item:getItem() == it.SacredIngredient then
		player:getData().sacredIngredient = (player:getData().sacredIngredient or 0) + 1
		tcallback.register("onSSInteractableAction", shrineFunc)
		tcallback.register("onMapObjectActivate", shrineFunc)
	end
end)
callback.register("onItemRemoval", function(player, item, amount)
	if item == it.SacredIngredient then
		player:getData().sacredIngredient = player:getData().sacredIngredient - amount
		if amount >= player:countItem(it.SacredIngredient) then
			tcallback.unregister("onSSInteractableAction", shrineFunc)
			tcallback.unregister("onMapObjectActivate", shrineFunc)
		end
	end
end)
local condition = createConditionObject(CONDITION_INVISIBLE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 3000)

function onUse(cid, item, fromPosition, itemEx, toPosition)

	if(getPlayerSlotItem(cid, CONST_SLOT_AMMO).uid ~= item.uid) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "Magic eye can be used only from arrow(ammo) slot.")
		return true
	end

	if(exhaustion.check(cid, 15207)) then
		doPlayerSendCancel(cid, "Magic eye cooldown: "..exhaustion.get(cid, 15207).."")
		return doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 15207, 90)	
	
	doSendLightEffect(cid, CONST_ANI_ENERGY, 6, false, 2)
	doSendAnimatedText(thingPos(cid), "Invis!", COLOR_GREY)
	doAddCondition(cid, condition)
	return true		
end

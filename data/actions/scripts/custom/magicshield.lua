function onUse(cid, item, fromPosition, itemEx, toPosition)
	local max_shield = getCreatureMaxHealth(cid)
	if((getPlayerFood(cid) + 100) >= 1000) then
		doPlayerSendCancel(cid, "You can't eat so much.")
		return true
	end
	
	--doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have restored "..math.floor(max_shield / 11).." points of your magic shield.")
	doChangeCreatureMagicShield(cid, math.floor(max_shield / 20))
	doPlayerFeed(cid, 100)
	doRemoveItem(item.uid, 1)
	doCreatureSay(cid, "Munch.", TALKTYPE_MONSTER)
	return true
end
function onUse(cid, item, fromPosition, itemEx, toPosition)
	local max_shield = getCreatureMaxHealth(cid)
	if((getPlayerFood(cid) + 300) >= 4000) then
		doPlayerSendCancel(cid, "You are full.")
		return true
	end
	
	--doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have restored "..math.floor(max_shield / 11).." points of your magic shield.")
	doCreatureAddMana(cid, math.random(30, 105))
	doPlayerFeed(cid, 300)
	--local ids = {6, 5, 10, 14, 15,16,18,19,21,25,26,30,31,33,40,43,44,49,50,54,57,61,62,69,68,74,69,76,78,81,83,99,100,109,123,194,196,197,203,209,212,217,222,223,224,249,250,262,264,274,276,282,281,287,297,296,308,321,330,331,352,359,360,363,}
	doRemoveItem(item.uid, 1)
    doCreatureSay(cid, "Munch.", TALKTYPE_MONSTER)
	--doSetMonsterOutfitById(cid, ids[math.random(1, #ids)], 1000 * 900)
	return true
end
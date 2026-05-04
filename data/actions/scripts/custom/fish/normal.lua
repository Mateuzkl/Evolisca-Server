function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(exhaustion.check(cid, 44649)) then
		doPlayerSendCancel(cid, "fish eating cooldown: "..exhaustion.get(cid, 44649).."")
		return doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	local PlayerLevel = getPlayerLevel(cid)
	if(PlayerLevel < 10) then
		doPlayerSendTextMessage(cid, 19, "Level 10 minimum.")
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		return false
	end
	if(getPlayerFood(cid) + 200 > 2000) then
		doPlayerSendCancel(cid, "You are full.")
		return true
	end
	doPlayerFeed(cid, 200)
	doCreatureAddHealth(cid, math.random(20, 95))
	exhaustion.set(cid, 44649, 2)
	doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_BLUE)
	
	--local ids = {6, 5, 10, 14, 15,16,18,19,21,25,26,30,31,33,40,43,44,49,50,54,57,61,62,69,68,74,69,76,78,81,83,99,100,109,123,194,196,197,203,209,212,217,222,223,224,249,250,262,264,274,276,282,281,287,297,296,308,321,330,331,352,359,360,363,}
	doRemoveItem(item.uid, 1)
	doCreatureSay(cid, "Smack", TALKTYPE_MONSTER)
	--doSetMonsterOutfitById(cid, ids[math.random(1, #ids)], 1000 * 900)
	return true 
end
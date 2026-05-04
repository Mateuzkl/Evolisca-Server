local function Back(cid)
	if(isPlayer(cid)) then
	doSendMagicEffect(getThingPos(cid), 31)
	doCreatureSetStorage(cid, "reflectgem", 0)
	end
	return true
end

--//registerCreatureEvent(uid, eventName)
--//unregisterCreatureEvent(uid, eventName)

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isKnight(cid)) then
		return doPlayerSendCancel(cid, "Knights are not able to use reflect orb!")
	end
	if (not exhaustion.check(cid, 17026)) then
		doSendMagicEffect(getThingPos(cid), 31)
		doSendAnimatedText(getThingPosition(cid), "Mirror!", COLOR_GREEN)
		doCreatureSetStorage(cid, "reflectgem", 100)
		addEvent(Back,5000,cid)	
					local n = math.max(100, item.actionid) + 1
	if item.actionid == 109 then
		doCreatureSay(cid, 'No charges left', TALKTYPE_ORANGE_1, false, cid)
		doRemoveItem(item.uid)
	else
		doItemSetAttribute(item.uid, 'aid', n)
		doCreatureSay(cid, 110-n .. ' charges left', TALKTYPE_ORANGE_1, false, cid)
	end
		exhaustion.set(cid, 17026, 60)
		return true
	else
		doPlayerSendCancel(cid, "You will be able to use this orb again in  "..exhaustion.get(cid, 17026).." seconds.")
		return true
	end
	
	return true
end

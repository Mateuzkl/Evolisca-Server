local function Back(cid)
	if(isPlayer(cid)) then
	doSendMagicEffect(getThingPos(cid), CONST_ME_YELLOWENERGY)
	doCreatureSetStorage(cid, 17025, 0)
	end
	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if (not exhaustion.check(cid, 17023)) then
		local target = cid
		doSendMagicEffect(getThingPos(target), CONST_ME_YELLOWENERGY)
		doSendAnimatedText(getThingPosition(target), "Immune!", COLOR_YELLOW)
		doCreatureSetStorage(target, 17025, 1)
		addEvent(Back,5000,cid)	
		exhaustion.set(cid, 17023, 30)
		return true
	else
		doPlayerSendCancel(cid, "You will be able to use this gem again in  "..exhaustion.get(cid, 17023).." seconds.")
		return false
	end
	
	return true
end

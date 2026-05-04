-- >> Stuff --
local reqActnId = 31140 -- Action id the hookshot will work on
local maxDstnce = 10 -- Max hookshot stretch lenght (in SQ)
-- Stuff << --

function grappleAnim(parameters)
	if (parameters.counter == 10) then
		local fromPosition = getCreaturePosition(parameters.cid)
		local pos = getClosestFreeTile(parameters.cid, parameters.toPosition, false, true)
		if(pos) then
		doTeleportThing(parameters.cid, pos, FALSE)
		end
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
		return TRUE
	end
	parameters.counter = parameters.counter + 1
	doSendDistanceShoot(getCreaturePosition(parameters.cid), parameters.toPosition, CONST_ANI_THROWINGSTAR)
	doSendDistanceShoot(getCreaturePosition(parameters.cid), parameters.toPosition, CONST_ANI_ARROW)
	doSendDistanceShoot(getCreaturePosition(parameters.cid), parameters.toPosition, CONST_ANI_SMALLSTONE)
	addEvent(grappleAnim, 100, parameters)
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if not (getHoldingPlayer(item.uid) == cid) then
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before using the item, you must first carry it in your backpack.")
    end

    local state = getCreatureStorage(cid, PlayerStorageKeys.easter_bunny_npc_missions)
    if(state <= 4) then 
    	return doPlayerSendCancel(cid, "You need to done with the Sevnr Npc first.")
     end

    
	if (itemEx.actionid == reqActnId and getDistanceBetween(getCreaturePosition(cid), toPosition) <= maxDstnce) then
		doSendDistanceShoot(fromPosition, toPosition, CONST_ANI_HUNTINGSPEAR)
		doSendMagicEffect(toPosition, CONST_ME_BLOCKHIT)
		local parameters = {cid = cid, toPosition = toPosition, counter = 0}
		addEvent(grappleAnim, 100, parameters)
	else
		doPlayerSendCancel(cid, "Nothing to hook to in range.")
		doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
	end
	return true
end

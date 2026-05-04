function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition)
if (not isPlayer(cid)) then
	return false
end
doTeleportThing(cid, {x=758,y=1277,z=6}, true)
doSendMagicEffect(getThingPosition(cid), CONST_ME_TELEPORT)
return true
end
function onCastSpell(cid, var)
local position = getCreaturePosition(cid)
local spectators = getSpectators(position, 1, 1, false) 
	if(spectators ~= nil) then
		for _, pid in ipairs(spectators) do
			if (isPlayer(pid)) then
				local checkpos = getThingPosition(pid)
				if ((getTileInfo(checkpos).protection) == false) then
					doTeleportThing(pid, {x = 948, y = 995, z = 10}, true)
					doSendMagicEffect({x = 948, y = 995, z = 10}, CONST_ME_MAGIC_RED)
					doSendMagicEffect({x = 948, y = 995, z = 10}, CONST_ME_TELEPORT)
				end
			end
		end
	end
	doSendMagicEffect({x=position.x+1, y=position.y, z=position.z}, CONST_ME_MAGIC_RED)
	doSendMagicEffect({x=position.x-1, y=position.y, z=position.z}, CONST_ME_MAGIC_RED)
	doSendMagicEffect({x=position.x, y=position.y+1, z=position.z}, CONST_ME_MAGIC_RED)
	doSendMagicEffect({x=position.x, y=position.y-1, z=position.z}, CONST_ME_MAGIC_RED)
	return true	
end

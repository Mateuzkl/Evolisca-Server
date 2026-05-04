function onCastSpell(cid, var)
	local target = getPlayerByNameWildcard(tostring(var.string))	
	if(isPlayer(target)) then
		local name = string.lower(getCreatureName(target))
		if name == "black mage" then
			return doPlayerSendCancel(cid, "You cannot search for events manager")
		end
		if(getPlayerAccess(target) >= 3) then
			return doPlayerSendCancel(cid, "You cannot search for this character.")
		end
		local trainers = getCreatureStorage(target, 785423)
		if(trainers > 0) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, ""..getCreatureName(target).." is on trainers.")		
		else
			local where = getSearchString(thingPos(cid), thingPos(target), true, true)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, ""..getCreatureName(target).." "..where..".")	
		end
	else
		
		local creature = getCreatureByName(tostring(var.string))
		if(creature and isNpc(creature)) then
			local where = getSearchString(thingPos(cid), thingPos(creature), true, true)
			return doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "NPC "..getCreatureName(creature).." "..where..".")
		elseif(creature and isInArray({"penguin runner", "King Kong", "Desert Boss", "Verminor", "Shadow Shaman", "Shadow Priest", "Despor", "Deathstrike", "Pyrelash", "Hibernal Moth", "Cult Enforcer", "Horns of Doom", "Dromedary"}, tostring(var.string))) then
			local where = getSearchString(thingPos(cid), thingPos(creature), true, true)
			return doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Monster "..getCreatureName(creature).." "..where..".")
		end
		return doPlayerSendCancel(cid, "A creature with this name is not online.")
	end
	
	return true
end

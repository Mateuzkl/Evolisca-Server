function onDeath(cid, corpse, deathList)
local specs = getSpectators(thingPos(cid), 28, 28)
	for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			if (getCreatureStorage(pid, PlayerStorageKeys.grim_quest_check) <= 0) then
			doCreatureSetStorage(pid, PlayerStorageKeys.grim_quest_check, 1)
		doPlayerSendTextMessage(pid, 21, "Congratulations on completing the quest! Don't forget to take your reward and enjoy the fruits of your labor!.")
		end
	end
	end
	return true
end

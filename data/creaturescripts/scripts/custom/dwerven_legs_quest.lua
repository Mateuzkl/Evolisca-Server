function onDeath(cid, corpse, deathList)
local specs = getSpectators(thingPos(cid), 28, 28)
	for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			if (getCreatureStorage(pid, PlayerStorageKeys.dwarven_legs_boss_check) == 1) then
			doCreatureSetStorage(pid, PlayerStorageKeys.dwarven_legs_boss_check, 2)
		doPlayerSendTextMessage(pid, 21, "Congratulations on completing the quest! Don't forget to take your reward and enjoy the fruits of your labor!.")
		end
	end
	end
	return true
end

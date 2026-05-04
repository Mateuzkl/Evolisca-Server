function onDeath(cid, corpse, deathList)
local specs = getSpectators(thingPos(cid), 28, 28)
	for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			doTeleportThing(pid, {x=1740, y=554, z=13}, true)
		doPlayerSendTextMessage(pid, 21, "Congratulations on completing the quest! Don't forget to take your reward and enjoy the fruits of your labor!.")
	end
	end
	return true
end

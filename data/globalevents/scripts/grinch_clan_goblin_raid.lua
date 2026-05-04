function onThink(interval)
	local chance = math.random(0, 100)
	if chance <= 50 then
		doExecuteRaid("Grinch Clan Goblin")
	end
	return true
end

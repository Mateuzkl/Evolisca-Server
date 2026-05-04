function onCombat(cid, target)
	if isPlayer(cid) and isMonster(target) then
		registerCreatureEvent(target, "auto_loot")
		registerCreatureEvent(target, "bosses_loots")
		registerCreatureEvent(target, "orb_bonus")
		registerCreatureEvent(target, "boss_dead_open_way")
		registerCreatureEvent(target, "crusd_chest_bonus")
		registerCreatureEvent(target, "RewardChestDeath")
	end
	return true
end

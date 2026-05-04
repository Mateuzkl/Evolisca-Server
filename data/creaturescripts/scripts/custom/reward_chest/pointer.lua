function onHealthChange(cid, attacker, type, combat, value)
	print("mainly run")
	if isPlayer(attacker) then
		local boss = REWARDCHEST.bosses[getCreatureName(cid):lower()]
		if boss then
			setPlayerStorageValue(attacker, boss.storage, getPlayerStorageValue(attacker, boss.storage) + math.ceil((value / REWARDCHEST.formula.hit)))
			print(getPlayerStorageValue(attacker, boss.storage))
		end
	end
	return true
end

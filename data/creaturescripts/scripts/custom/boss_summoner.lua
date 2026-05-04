function onDeath(cid, corpse, deathList)
	local killer = deathList[1]
	if(killer == nil) then
		return print("boss_summoner NIL")
	end
	
	if(isCreature(killer)) then
		if(isMonster(killer) and isPlayer(getCreatureMaster(killer))) then -- pet
			killer = getCreatureMaster(killer)
		elseif(not isPlayer(killer)) then --player
			return print("summoner died - killers idk!")
		end
	else
		return print("boss summoner died - no killers!")
	end
	
	local name = string.lower(getCreatureName(cid))
	local npos = {x=1232, y=1020, z=14}
	if(name == "giant spider") then
		doTeleportThing(killer, {x=786, y=1247, z=6}, true)
		doSendMagicEffect({x=786, y=1247, z=6}, CONST_ME_TELEPORT)				
		doPlayerSendTextMessage(killer, 21, "Congratulations on completing the quest! Don't forget to collect your reward and enjoy the fruits of your labor!.")
	elseif(name == "rexxar") then
		doTeleportThing(killer, {x=1714, y=368, z=15}, true)
		doSendMagicEffect({x=1714, y=368, z=15}, CONST_ME_TELEPORT)				
		doPlayerSendTextMessage(killer, 21, "Congratulations on completing the quest! Don't forget to collect your reward and enjoy the fruits of your labor!.")
	elseif(name == "arkanaz") then
		doTeleportThing(killer, npos, true)
		doSendMagicEffect(npos, CONST_ME_TELEPORT)				
		doPlayerSendTextMessage(killer, 21, "Congratulations on defeating your first boss! You still have two more bosses to defeat.")
		doCreatureSetStorage(killer, PlayerStorageKeys.medusa_first_boss, 1)
	elseif(name == "tarricon") then
		doTeleportThing(killer, npos, true)
		doSendMagicEffect(npos, CONST_ME_TELEPORT)				
		doPlayerSendTextMessage(killer, 21, "Congratulations on defeating your second boss! You still have one more boss to defeat.")
		doCreatureSetStorage(killer, PlayerStorageKeys.medusa_second_boss, 1)
	elseif(name == "karron") then
		doTeleportThing(killer, npos, true)
		doSendMagicEffect(npos, CONST_ME_TELEPORT)			
		doPlayerSendTextMessage(killer, 21, "Great job on defeating the final boss! Your hard work has paid off, and you can now claim your quest reward. Enjoy your loot and congratulations once again!.")
		doCreatureSetStorage(killer, PlayerStorageKeys.medusa_third_boss, 1)
	elseif(name == "legendary warrior") then	                     
		local position = getCreaturePosition(cid)
		local spectators = getSpectators(position, 50, 50, false)
		if(spectators ~= nil) then
			for _, pid in ipairs(spectators) do
				if(isPlayer(pid)) then
					doGratz(pid)
					if getPlayerStorageValue(pid, PlayerStorageKeys.legendary_warrior_unlock) <= 0 then
				doCreatureSetStorage(pid, PlayerStorageKeys.legendary_warrior_unlock, 1)
				addAttributePoint(pid)
				doPlayerSendTextMessage(pid, 21, "Congratulations, you defeating the legendary warrior boss and obtain legendary warrior outfit.")
				   end	      
				end
			end
		end	
	elseif(name == "morshabaal") then	                     
		local position = getCreaturePosition(cid)
		local spectators = getSpectators(position, 40, 40, false)
		if(spectators ~= nil) then
			for _, pid in ipairs(spectators) do
				if(isPlayer(pid)) then
				doGratz(pid)
				if getPlayerStorageValue(pid, PlayerStorageKeys.amulet_1k_quest_check) <= 0 then
				if getPlayerStorageValue(pid, PlayerStorageKeys.amulet_1k_access_boss) >= 1 then
				doCreatureSetStorage(pid, PlayerStorageKeys.amulet_1k_quest_check, 1)
				doCreatureSetStorage(pid, PlayerStorageKeys.amulet_1k_summone_boss, 1)
				doTeleportThing(pid, {x=2201, y=129, z=7}, true)
				addAttributePoint(pid)
				   end	      
				end
			end
		end	
	end
end
	return true
end

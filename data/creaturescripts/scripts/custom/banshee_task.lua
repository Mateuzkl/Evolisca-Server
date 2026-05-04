function onKill(cid, target)
	if(isMonster(target) and isPlayer(cid)) then
		local name = string.lower(getCreatureName(target))	
		local count = getCreatureStorage(cid, PlayerStorageKeys.banshee_task_kill_count)
		if(count == -1) then
			count = 0
		end
		if(name == "banshee") then -- right creature
		if(getCreatureStorage(cid, PlayerStorageKeys.banshee_npc_check) == 3) then
			if(count < 750) then
				count = count + 1
				doCreatureSetStorage(cid, PlayerStorageKeys.banshee_task_kill_count, count)
				--doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.")
				doPlayerSendChannelMessage(cid, '', "You have killed "..count.." banshee"..(count == 1 and "" or "s").." out of 750.", TALKTYPE_CHANNEL_O, 13)
				if(count == 750) then --finished
					doGratz(cid)
					doCreatureSetStorage(cid, PlayerStorageKeys.banshee_npc_check, 4)
					unregisterCreatureEvent(cid, "banshee_task")
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your banshee task list.")
				end
			end
		end
	end
end
	return true
end

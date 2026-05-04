function onKill(cid, target)
	if(isMonster(target) and isPlayer(cid)) then
		local name = string.lower(getCreatureName(target))	
		local count = getCreatureStorage(cid, PlayerStorageKeys.warlock_task_count)
		if(count == -1) then
			count = 0
		end
		if(name == "warlock") then -- right creature
		if(getCreatureStorage(cid, PlayerStorageKeys.litle_angle_npc) == 3) then
			if(count < 500) then
				count = count + 1
				doCreatureSetStorage(cid, PlayerStorageKeys.warlock_task_count, count)
				--doPlayerSendTextMessage(cid, MESSAGE_STATUS_DEFAULT, "You have killed "..count.." warlock"..(count == 1 and "" or "s").." out of 500.")
				doPlayerSendChannelMessage(cid, '',"You have killed "..count.." warlock"..(count == 1 and "" or "s").." out of 500.", TALKTYPE_CHANNEL_O, 13)
				if(count == 500) then --finished
					doGratz(cid)
					doCreatureSetStorage(cid, PlayerStorageKeys.litle_angle_npc, 4)
					unregisterCreatureEvent(cid, "warlock_task")
					doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have killed all the creatures from your task list. Go back to litle angle.")
				end
			end
		end
	end
end
	return true
end

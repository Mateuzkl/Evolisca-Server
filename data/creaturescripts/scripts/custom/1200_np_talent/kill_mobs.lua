local tasks = {
[1] = {"Infectanus"}, 
[2] = {"Blackbeard the Ruthless"},
[3] = {"Cerberus"},
[4] = {"Demon Visco"},
[5] = {"Shenlong Lord"}
}

function onKill(cid, target)
if(getCreatureStorage(cid, PlayerStorageKeys.npc_talent_2000) == 16) then
	if(isCreature(target) and isPlayer(cid)) then
		local name = string.lower(getCreatureName(target))	
		local mission = (tasks[getCreatureStorage(cid, PlayerStorageKeys.talent_2000_mission_monsters)])
		
		if((not mission) or (not mission[1])) then
			return true
		end
		local need_name = string.lower(mission[1])
		
		if(name == need_name) then -- right creature
			local count = getCreatureStorage(cid, PlayerStorageKeys.talent_2000_mission_monsters) + 1
			doCreatureSetStorage(cid, PlayerStorageKeys.talent_2000_mission_monsters, count)
			doGratz(cid)
			if(count == 6) then --finished
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You have killed all the creatures from your task list. Go back to Abu Obaida. Avoid random kills until you will speak with him.")
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You have killed "..getCreatureName(target).." from your task list. Your next target is "..tasks[count][1]..".")
			end
		else -- reset task
			local count = getCreatureStorage(cid, PlayerStorageKeys.talent_2000_mission_monsters)
			doCreatureSetStorage(cid, PlayerStorageKeys.talent_2000_mission_monsters, 1)
			if(count > 1) then
				doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "You have killed wrong creature. Your task was resetted, your next target is Infectanus.")
			end
		end
	end
end
	return true
end

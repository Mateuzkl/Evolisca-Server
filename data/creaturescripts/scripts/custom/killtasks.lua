--15140 : 1-citizen 1 addon, 25 carrion worms., 2-shaman outfit, 40 skeletons, 3-hunter addon, 50 zombies.
--15141 - killed
local how_much = {
	[1] = {"rahemos", 1500},
	[2] = {"skeleton warrior", 5}
--	[3] = {"zombie", 50},
--	[4] = {"elf scout", 60},
--	[5] = {"tribal hunter", 100}
}

function onKill(cid, target, damage)
	if(not isPlayer(cid) or not isMonster(target)) then
		return true
	end	

	local name = string.lower(getCreatureName(target))	
	local mission = how_much[getCreatureStorage(cid, PlayerStorageKeys.legendary_warrior_task_number)]
	
	if((not mission) or (not mission[1])) then
		return true
	end
	local need_name = string.lower(mission[1])
	
	if(name == need_name) then -- right creature
		local count = getCreatureStorage(cid, PlayerStorageKeys.legendary_warrior_task_count) + 1
		local need_to_kill = mission[2]
		doCreatureSetStorage(cid, PlayerStorageKeys.legendary_warrior_task_count, count)
		if(need_to_kill < count) then
			doCreatureSay(cid, "Done!", TALKTYPE_MONSTER)
		elseif(need_to_kill == count) then
			--doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You have killed all the needed "..need_name.."'s. You can return for your reward!")
			doPlayerSendChannelMessage(cid, '',"You have killed all the needed "..need_name.."'s. You can return for your reward!", TALKTYPE_CHANNEL_O, 13)
			--doCreatureSay(cid, "Mission done!", TALKTYPE_MONSTER)
		elseif(count < need_to_kill) then
			--doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You have killed "..count.." "..need_name..""..(count == 1 and "" or "s").." out of "..need_to_kill..".")
			doPlayerSendChannelMessage(cid, '',"You have killed "..count.." "..need_name..""..(count == 1 and "" or "s").." out of "..need_to_kill..".", TALKTYPE_CHANNEL_O, 13)
			--doCreatureSay(cid, "Killed "..count.."/"..need_to_kill..".", TALKTYPE_MONSTER)
		end
	end
	
	return true
end

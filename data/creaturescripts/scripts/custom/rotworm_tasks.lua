--PlayerStorageKeys.rotworm_npc_kill_storage : 1-tauren hunters, outfit.
-- PlayerStorageKeys.rotworm_npc_kill_count - killed
local how_much = {
[1] = {"carrion worm", 50}, 
[2] = {"skeleton", 80},
[3] = {"cyclops", 120}
}

function onKill(cid, target)
	if((not isPlayer(cid)) or (not isMonster(target)))then
		return true
	end
	
	local name = string.lower(getCreatureName(target))	
	local mission = how_much[getCreatureStorage(cid, PlayerStorageKeys.rotworm_npc_kill_storage)]
	
	if((not mission) or (not mission[1])) then
		return true
	end
	local need_name = string.lower(mission[1])
	
	if(name == need_name) then -- right creature
		local count = getCreatureStorage(cid,  PlayerStorageKeys.rotworm_npc_kill_count) + 1
		local need_to_kill = mission[2]
		doCreatureSetStorage(cid,  PlayerStorageKeys.rotworm_npc_kill_count, count)
		if(need_to_kill < count) then
			doCreatureSay(cid, "Done!", TALKTYPE_MONSTER)
		elseif(need_to_kill == count) then
			--doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You have killed all the needed "..need_name.."'s. You can return for your reward to Slevin!")
			doPlayerSendChannelMessage(cid, '',"You have killed all the needed "..need_name.."'s. You can return for your reward to Slevin!", TALKTYPE_CHANNEL_O, 13)
			--doCreatureSay(cid, "Mission done!", TALKTYPE_MONSTER)
		elseif(count < need_to_kill) then
			--doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "You have killed "..count.." "..need_name..""..(count == 1 and "" or "s").." out of "..need_to_kill..".")
			doPlayerSendChannelMessage(cid, '',"You have killed "..count.." "..need_name..""..(count == 1 and "" or "s").." out of "..need_to_kill..".", TALKTYPE_CHANNEL_O, 13)
			--doCreatureSay(cid, "Killed "..count.."/"..need_to_kill..".", TALKTYPE_MONSTER)
		end
	end
	
	return true
end

function onSay(cid, words, param, channel)
	local storage = PlayerStorageKeys.safe_pvp_command
if getPlayerLevel(cid) >= 1100 then
  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "sorry, players above 1100+ can't use this command.")
                return true 
            end

if getPlayerStorageValue(cid,storage) > os.time() then
                time = timeString(getCreatureStorage(cid, storage) - os.time())
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "sorry, you will be able to use this command again in "..time..".")
                return true 
            end

	if getCreatureCondition(cid, CONDITION_INFIGHT) == false then
		if getPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage) < 1 then
					 if getPlayerLevel(cid) >= 1000 and  getPlayerLevel(cid) < 1100 then
          	if(getPlayerItemCount(cid, 40407) >= 50) then
          		doPlayerRemoveItem(cid, 40407, 50) 
          	else
          		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "sorry, you don't have enough tokens.")
          	  return true 
            end
        end
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your safe pvp mode has been enabled.")
			setPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage, 1) -- dah elstorage ely fe elsource
			doPlayerSetStorageValue(cid, storage, math.floor(os.time() + 6 * 60 * 60))
		elseif getPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage) == 1 then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your safe pvp mode has been disabled.")
			setPlayerStorageValue(cid, PlayerStorageKeys.non_pvp_storage, 0)
			doPlayerSetStorageValue(cid, storage, math.floor(os.time() + 6 * 60 * 60))
		end
	else
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't use this command during a fight.")
		doSendMagicEffect(getPlayerPosition(cid), 2)
	end
	return true
end

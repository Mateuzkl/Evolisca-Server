function onUse(cid, item, frompos, item2, topos)
	--[[if getPlayerStorageValue(cid, PlayerStorageKeys.rs_remover_use) > os.time() then
                    doSendMagicEffect(getPlayerPosition(cid), 2)
                    local check_storage = getPlayerStorageValue(cid, PlayerStorageKeys.rs_remover_use)
                    local check_storage_timer = math.max(check_storage - os.time(), 0)
                    local hours = math.floor(check_storage_timer / (60 * 60))
                    check_storage_timer = check_storage_timer - hours * 60 * 60
                    local minutes = math.floor(check_storage_timer / 60)
                    check_storage_timer = check_storage_timer - minutes * 60
                    local seconds = check_storage_timer
                  --  local remainingTime = getRemainingTimeUntilMidnight()
                    --local formattedTime = formatTime(remainingTime)
                    local time_msg = string.format("%d hour(s), %d minute(s), %d second(s)", hours, minutes, seconds)
                    return true, doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Sorry, you have to wait "..time_msg.." to use again.")
              end]]--

	local skull = getCreatureSkullType(cid) 
	local bad_skulls = {SKULL_RED, SKULL_BLACK}
	if getCreatureCondition(cid, CONDITION_INFIGHT) == false then
			doPlayerSetSkullEnd(cid, 0, skull)
			doRemoveItem(item.uid, 1)
			--doPlayerSetStorageValue(cid, PlayerStorageKeys.rs_remover_use, math.floor(os.time() + 48 * 60 * 60))
			db.executeQuery('UPDATE `killers`, `player_killers` SET `killers`.`unjustified` = 0 WHERE `killers`.`unjustified` = 1 AND `player_killers`.`player_id` = ' .. getPlayerGUID(cid) .. ' AND `killers`.`id` = `player_killers`.`kill_id`')
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Your red skull and frags has been removed.")
			doSendMagicEffect(getPlayerPosition(cid), 5)
	else
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't use red skull remover during a fight.")
		doSendMagicEffect(getPlayerPosition(cid), 2)
	end
	return true
end

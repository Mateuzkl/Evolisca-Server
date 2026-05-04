function onUse(cid, item, fromPosition, itemEx, toPosition)
  if (exhaustion.check(cid, 17101)) then
		doPlayerPopupFYI(cid, "You will be able to use the task device again in  "..exhaustion.get(cid, 17101).." seconds.")
		return true
   end
   exhaustion.set(cid, 17101, 2)
  if not (getHoldingPlayer(item.uid) == cid) then
      return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to carry item before using it.")
  end

--[[local dayNow = os.date("%d")
        local todayStorage = getCreatureStorage(cid, PlayerStorageKeys.what_is_task_repeat_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(cid, PlayerStorageKeys.what_is_task_repeat_date, dayNow) 
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, 0) 
            for i = 48951, 49012 do
            doCreatureSetStorage(cid, i, 0)
        end
    end]]--
	if #openTaskModule(cid) > 0 then
		  doSendPlayerExtendedOpcode(cid,30, json.encode({action = "open", data = openTaskModule(cid)}))
	else
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "We don't have any task for you right now.")
	end
return true
end
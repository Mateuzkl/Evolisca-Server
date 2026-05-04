function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(not isPlayer(cid)) then
    return true
  end
  if (isPlayer(cid)) then
    if getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_quest) == 1 and getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_citizen_doll) <= 0 then
    doPlayerAddItem(cid, 32069, 1)
    doGratz(cid)
    doCreatureSetStorage(cid, PlayerStorageKeys.captain_jact_citizen_doll, 1)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations, You have found a citizen doll.")
  else
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Empty.")
  end
  end
  return true
end
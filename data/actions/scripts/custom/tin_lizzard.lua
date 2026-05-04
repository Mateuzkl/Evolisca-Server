function onUse(cid, item, fromPosition, itemEx, toPosition)
  if isPlayer(cid) then
    if getPlayerStorageValue(cid, PlayerStorageKeys.tin_lizzard_key_done) >= 1 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already done from here.")
      return true
end
    if getPlayerStorageValue(cid, PlayerStorageKeys.tin_lizzard_key) >= 1 then
        setPlayerStorageValue(cid, PlayerStorageKeys.tin_lizzard_key, 0)
        setPlayerStorageValue(cid, PlayerStorageKeys.tin_lizzard_key_done, 1)
        doPlayerAddItem(cid, 13292, 1)
        doGratz(cid)
    else
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to complete servants task.")
        doSendMagicEffect(getThingPos(cid), 2)
    end
end
      return true
end
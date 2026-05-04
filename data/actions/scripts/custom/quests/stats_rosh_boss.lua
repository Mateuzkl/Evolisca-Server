local config = {
  [15428] = {
    storage = PlayerStorageKeys.roshamuul_hourly_boss1
  },
  [15429] = {
    storage = PlayerStorageKeys.roshamuul_hourly_boss2
  },
  [15430] = {
    storage = PlayerStorageKeys.roshamuul_hourly_boss3
  },
  [15431] = {
    storage = PlayerStorageKeys.roshamuul_hourly_boss4
  },
  [15432] = {
    storage = PlayerStorageKeys.roshamuul_hourly_boss5
  },
  message = "You have touched the statue."
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
  if isPlayer(cid) then
    if getPlayerStorageValue(cid, PlayerStorageKeys.roshamuul_hourly_boss) < 1 then
      return true
end
    local item_uid = config[item.aid]
    if item_uid then
      if getPlayerStorageValue(cid, item_uid.storage) < 1 then
        setPlayerStorageValue(cid, item_uid.storage, 1)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, config.message)
       doGratz(cid)
      else
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already done from here.")
        doSendMagicEffect(getThingPos(cid), 2)
      end
    end
  end
  return true
end

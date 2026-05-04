local config = {
  [15466] = {
    storage = PlayerStorageKeys.dark_light_first_mission_1
  },
  [15467] = {
    storage = PlayerStorageKeys.dark_light_first_mission_2
  },
  [15468] = {
    storage = PlayerStorageKeys.dark_light_first_mission_3
  },
  [15469] = {
    storage = PlayerStorageKeys.dark_light_first_mission_4
  },
  [15470] = {
    storage = PlayerStorageKeys.dark_light_first_mission_5
  },
  message = "You have touched the anvil."
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
  if isPlayer(cid) then
    local item_uid = config[item.aid]
    if item_uid then
     if getCreatureStorage(cid, PlayerStorageKeys.dark_light_outfit_mission) < 1 then
      return true
      end
      if getPlayerStorageValue(cid, item_uid.storage) < 1 then
        setPlayerStorageValue(cid, item_uid.storage, 1)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, config.message)
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
        doGratz(cid)
      else
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already done from here.")
        doSendMagicEffect(getThingPos(cid), 2)
      end
    end
  end
  return true
end

local config = {
  [15460] = {
    storage = PlayerStorageKeys.end_game_emmo_storage1,
    attribute_point = true
  },
  [15461] = {
    storage = PlayerStorageKeys.end_game_emmo_storage2,
    attribute_point = true
  },
  [15462] = {
    storage = PlayerStorageKeys.end_game_emmo_storage3,
    attribute_point = true
  },
  [15463] = {
    storage = PlayerStorageKeys.end_game_emmo_storage4,
    attribute_point = true
  },
  [15464] = {
    storage = PlayerStorageKeys.end_game_emmo_storage5,
    attribute_point = true
  },
  message = "You have touched the anvil."
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
  if isPlayer(cid) then
    local item_uid = config[item.aid]
    if item_uid then
      if getPlayerStorageValue(cid, item_uid.storage) < 1 then
        setPlayerStorageValue(cid, item_uid.storage, 1)
        doGratz(cid)
        if item_uid.attribute_point == true then
          addAttributePoint(cid)
        end
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
      else
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already done from here.")
        doSendMagicEffect(getThingPos(cid), 2)
      end
    end
  end
  return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if (isPlayer(cid)) then
    if getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_quest) == 5  and getPlayerStorageValue(cid, PlayerStorageKeys.captain_jact_heavy_medal) <= 0 then
      local ALLOWED_ITEMS = {41990}
  local get_item = getThingFromPos({x = 1279, y = 1101, z = 14, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE})
  local get_items = getThingFromPos({x = 1193, y = 1101, z = 14, stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE})
  if(get_item and get_item.uid and get_item.uid > 0 and get_items and get_items.uid and get_items.uid > 0) then
    if(isInArray(ALLOWED_ITEMS, get_item.itemid) and isInArray(ALLOWED_ITEMS, get_items.itemid)) then
    doPlayerAddItem(cid, 10141, 1)
    doCreatureSetStorage(cid, PlayerStorageKeys.captain_jact_quest, 6)
    doCreatureSetStorage(cid, PlayerStorageKeys.captain_jact_heavy_medal, 1)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations, You have found a heavy medal.")
    doGratz(cid)
  else
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "I can't see you well. I need more light. Please check the light on the right or left side.")
  end
  end
    else
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Empty.")
end
end
  return true
end
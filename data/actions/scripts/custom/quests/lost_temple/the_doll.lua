function onUse(cid, item, fromPosition, itemEx, toPosition)
  local storage = GlobalStorageKeys.the_doll_lost_temple_quest

  if(globalExhaustion.check(storage)) then
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Nothing here.")
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    return false
  end
  if(getPlayerItemCount(cid, 40407) >= 3000 and getPlayerItemCount(cid, 2157) >= 3000) then
    doPlayerRemoveItem(cid, 2157, 3000)
    doPlayerRemoveItem(cid, 40407, 3000)
  globalExhaustion.set(storage, 60 * 30)
  local scroll = doCreateItemEx(30826, 1)
  doPlayerAddItemEx(cid, scroll, true)
  doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found a santa fox.")
else
  doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You don't have enough money or star coins, you need 3k star coins and gold nuggets.")
end
  return true
end

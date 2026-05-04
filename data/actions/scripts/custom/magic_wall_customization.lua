function onUse(cid, item, fromPosition, itemEx, toPosition)
if getPlayerStorageValue(cid, PlayerStorageKeys.magicwallbuystorecheck) <= 0 then
  setPlayerStorageValue(cid, PlayerStorageKeys.magicwallbuystorecheck, 1)
  doRemoveItem(item.uid, 1)
  doGratz(cid)
else
  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You aready unlocked magic wall customization list, say !magicwall to open magic wall list.")
end
    return true   
end
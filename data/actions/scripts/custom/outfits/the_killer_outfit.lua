function onUse(cid, item, fromPosition, itemEx, toPosition)
  if(canPlayerWearOutfitId(cid,82, 3)) then
    doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
    return true
  end
  
  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked The Killer outfit.")
    doGratz(cid)
    doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
    doRemoveItem(item.uid, 1)
    doCreatureSetStorage(cid, 678658, 1)
    addAttributePoint(cid)
    doPlayerAddOutfitId(cid, 82, 3)
  return true   
end

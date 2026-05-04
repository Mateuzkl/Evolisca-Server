function onUse(cid, item, fromPosition, itemEx, toPosition)
  if(canPlayerWearOutfitId(cid,81, 3)) then
    doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
    return true
  end
  
  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Super Knight outfit.")
    doGratz(cid)
    doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
     doCreatureSetStorage(cid, 678657, 1)
    doRemoveItem(item.uid, 1)
    addAttributePoint(cid)
    doPlayerAddOutfitId(cid, 81, 3)
  return true   
end

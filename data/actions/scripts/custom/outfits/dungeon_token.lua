function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(canPlayerWearOutfitId(cid,69, 3)) then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
        return true
    end
    
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Flamefury Mage outfit.")
        doGratz(cid)
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
        doRemoveItem(item.uid, 1)
        addAttributePoint(cid)
        doPlayerAddOutfitId(cid, 69, 3)
    return true     
end

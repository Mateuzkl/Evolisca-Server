function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(canPlayerWearOutfitId(cid,73, 1)) then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
        return true
    end
    
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Armoured Archer outfit.")
        doGratz(cid)
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
        doRemoveItem(item.uid, 1)
        addAttributePoint(cid)
        doCreatureSetStorage(cid, PlayerStorageKeys.armoured_archer_outfit_unlock, 1)
        doPlayerAddOutfitId(cid, 73, 3)
    return true     
end

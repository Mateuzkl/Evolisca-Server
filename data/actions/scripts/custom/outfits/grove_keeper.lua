function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(canPlayerWearOutfitId(cid,97, 1)) then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
        return true
    end
    
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Grove Keeper outfit.")
        doGratz(cid)
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
        doRemoveItem(item.uid, 1)
        addAttributePoint(cid)
        addAttributePoint(cid)
        doCreatureSetStorage(cid, PlayerStorageKeys.unlock_grove_keeper_outfit, 1)
        doPlayerAddOutfitId(cid, 97, 3)
    return true     
end

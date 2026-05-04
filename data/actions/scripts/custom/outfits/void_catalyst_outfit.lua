function onUse(cid, item, fromPosition, itemEx, toPosition)
    local got_outfit = getCreatureStorage(cid, PlayerStorageKeys.unlock_void_catalyst_outfit)
    if(got_outfit == 1) then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already unlocked this outfit.")
        return true
    end
    
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Void Catalyst outfit.")
        doGratz(cid)
        doSendMagicEffect(fromPosition, CONST_ME_SOUND_YELLOW)
        doRemoveItem(item.uid, 1)
        doCreatureSetStorage(cid, PlayerStorageKeys.unlock_void_catalyst_outfit, 1)
        addAttributePoint(cid)
        doPlayerAddOutfitId(cid, 131, 3)
    return true     
end

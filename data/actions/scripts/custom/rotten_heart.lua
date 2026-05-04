function onUse(cid, item, fromPosition, itemEx, toPosition)
    if getCreatureStorage(cid, PlayerStorageKeys.demon_outfit_missions_check) > 1 then
        doRemoveItem(item.uid, 1)
    doCreatureSay(cid, "You don't really know what this did to you, but suddenly you feel very happy.", TALKTYPE_MONSTER)
        return true
    end
    
if getCreatureStorage(cid, PlayerStorageKeys.demon_outfit_missions_check) == 1 then
    doCreatureSetStorage(cid, PlayerStorageKeys.demon_outfit_missions_check, 2)  
    addAttributePoint(cid)
    doGratz(cid)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "go back to npc and prove your bravery for him.")
else
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to start the missions with first.")
end
    return true
end

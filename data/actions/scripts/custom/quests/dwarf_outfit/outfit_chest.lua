function onUse(cid, item, fromPosition, itemEx, toPosition)
if getPlayerStorageValue(cid, PlayerStorageKeys.unlock_dwarf_outfit) <= 0 then
    setPlayerStorageValue(cid, PlayerStorageKeys.unlock_dwarf_outfit, 1)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Dwarf outfit.") 
    addAttributePoint(cid)
    doGratz(cid)
else
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Empty.") 
    end
    return true
end

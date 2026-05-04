function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not isPlayer(cid) then
        return false
    end

    local chance = math.random(1, 100)
    if chance == 5 then
        if not canPlayerRideMount(cid, 205) then
            doPlayerAddMount(cid, 205)
            doGratz(cid)
            addAttributePoint(cid)
            addAttributePoint(cid)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Doom Skull mount!")
        end
    elseif chance == 7 then
        if(not canPlayerWearAura(cid, 28)) then
            doPlayerAddAura(cid, 28)
            doGratz(cid)
            addAttributePoint(cid)
            addAttributePoint(cid)
            doPlayerSetStorageValue(cid, 678993, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Red Diamond Aura.!")
        end
    elseif chance == 10 then
        if not canPlayerWearOutfitId(cid, 90, 3) then
            doPlayerAddOutfitId(cid, 90, 3)
            doGratz(cid)
            addAttributePoint(cid)
            addAttributePoint(cid)
            doPlayerSetStorageValue(cid, 678993, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Draccoon Herald outfit!")
        end
    elseif chance < 5 and getCreatureStorage(cid, PlayerStorageKeys.minotaur_dung_attr) < 10 then
        doGratz(cid)
        addAttributePoint(cid)
        doPlayerSetStorageValue(cid, PlayerStorageKeys.minotaur_dung_attr, getCreatureStorage(cid, PlayerStorageKeys.minotaur_dung_attr)+1)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have won 1 talent point!")
    else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Bad luck, you can try next time!")
    end
 doRemoveItem(item.uid, 1)
    return true
end

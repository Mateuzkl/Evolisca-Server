function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not isPlayer(cid) then
        return false
    end

    local chance = math.random(1, 100)
    if chance == 5 then
        if not canPlayerRideMount(cid, 208) then
            doPlayerAddMount(cid, 208)
            doGratz(cid)
            addAttributePoint(cid)
            addAttributePoint(cid)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Dawnbringer Pegasus mount!")
        end
    elseif chance == 10 then
        if not canPlayerWearOutfitId(cid, 126, 3) then
            doPlayerAddOutfitId(cid, 126, 3)
            doGratz(cid)
            addAttributePoint(cid)
            addAttributePoint(cid)
            doPlayerSetStorageValue(cid, 679159, 1)
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Blade Dancer outfit!")
        end
    elseif chance == 4 and getCreatureStorage(cid, PlayerStorageKeys.attr_taken_from_battle_event) < 10 then
        doGratz(cid)
        addAttributePoint(cid)
        doPlayerSetStorageValue(cid, PlayerStorageKeys.attr_taken_from_battle_event, getCreatureStorage(cid, PlayerStorageKeys.attr_taken_from_battle_event)+1)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have won 1 talent point!")
      elseif chance == 2 then
        local pointreward = (getPlayerPoints(cid)+1500)
        setPlayerPoints(cid, pointreward)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You add 1500 premium points to your account.")
    else
      doPlayerAddItem(cid, 40407, 500)
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You get 500 star coins!")
    end
 doRemoveItem(item.uid, 1)
    return true
end

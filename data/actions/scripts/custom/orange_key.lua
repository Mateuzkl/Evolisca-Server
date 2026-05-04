function onUse(cid, item, fromPosition, itemEx, toPosition)
    local equip_cancel = false

    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
        if (getPlayerSlotItem(cid, i).uid == itemEx.uid) then
            equip_cancel = true
            break
        end
    end

    if (exhaustion.check(cid, 17100)) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You will be able to use the seller key again in " .. exhaustion.get(cid, 17100) .. " seconds.")
        return true
    end
    exhaustion.set(cid, 17100, 1)

    if (equip_cancel) then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to unequip the item before selling it.")
    end

    if (itemEx and itemEx.uid > 0 and itemEx.itemid > 0 and not isCreature(itemEx.uid)) then
        if (getHoldingPlayer(itemEx.uid) == cid) then
            if isContainer(itemEx.uid) then
                if doSellContainerKey(itemEx, cid, toPosition, true, true) then
                    local n = math.max(100, item.actionid) + 1
                    if item.actionid == 1100 then
                        doRemoveItem(item.uid)
                    else
                        doItemSetAttribute(item.uid, 'aid', n)
                    end
                end
                return true
            else
                local result = doSellItem(itemEx, cid, toPosition, true, true)
                if (not result or result == 0) then
                    doSendMagicEffect(fromPosition, CONST_ME_POFF)
                    return false
                end

                local n = math.max(100, item.actionid) + 1
                if item.actionid == 1100 then
                    doRemoveItem(item.uid)
                else
                    doItemSetAttribute(item.uid, 'aid', n)
                end
            end
        end
    end

    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    return false
end

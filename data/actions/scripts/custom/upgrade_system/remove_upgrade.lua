function onUse(cid, item, fromPosition, itemEx, toPosition)
    if isCreature(itemEx.uid) then  
        return doPlayerSendDefaultCancel(cid, RETURNVALUE_NOTPOSSIBLE)
    end

    local equip_cancel = false
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
        if (getPlayerSlotItem(cid, i).uid == itemEx.uid) then
            equip_cancel = true
            break
        end
    end
    if (equip_cancel) then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to take off your item before removing upgrade levels.")
    end
    
    local obj = UpgradeHandler:new(itemEx)

    if(obj == false) then
        return doPlayerSendCancel(cid, UpgradeHandler.message.notupgradeable)
    end

    local upgraded = getItemAttribute(itemEx.uid, "supg")
    if upgraded == nil then
        upgraded = getItemInfo(itemEx.itemid).supg
    end

    local nupgraded = getItemAttribute(itemEx.uid, "nupg")
    if nupgraded == nil then
        nupgraded = getItemInfo(itemEx.itemid).nupg
    end

    local status = obj:emberupgraderemove(cid, item)
    if status == "done" then
        doSendAnimatedText(toPosition, "REMOVED", COLOR_DARKORANGE)
        doSendMagicEffect(toPosition, CONST_ME_MAGIC_RED)
         doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
        doTransformItem(itemEx.uid, itemEx.itemid, 1)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have removed ".. getItemName(itemEx.uid) .." upgrade levels and got ur stone equal to upgrade levels.")
        doRemoveItem(item.uid, 1)
        doPlayerAddItem(cid,41051,upgraded)
        doPlayerAddItem(cid,41048,nupgraded)
    else
        doSendMagicEffect(toPosition, CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_RED, "Sorry, ".. getItemName(itemEx.uid) .." doesn't have any upgrade levels.")
    end
    return true
end

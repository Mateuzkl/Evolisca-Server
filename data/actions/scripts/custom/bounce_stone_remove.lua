local function isWeapon(uid)
    return getItemWeaponType(uid) ~= 0
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if (not itemEx or itemEx.itemid == 0) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
        return true
    end

    if not isWeapon(itemEx.uid) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You can only use this stone on weapons.")
        return true
    end

    -- Prevent removing bounce from equipped item
    for slot = CONST_SLOT_FIRST, CONST_SLOT_LAST do
        local equippedItem = getPlayerSlotItem(cid, slot)
        if equippedItem.uid == itemEx.uid then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You must de-equip your weapon before proceeding with the upgrade.")
            return true
        end
    end

    -- Get current bounce value
    local bounce = getItemAttribute(itemEx.uid, "bounce")
    bounce = tonumber(bounce) or 0

    if bounce >= 1 then
        doItemSetAttribute(itemEx.uid, "bounce", 0)
        doItemSetAttribute(itemEx.uid, "bouncecount", 0)
        doPlayerAddItem(cid, 40836, 1) -- Refund Immunity Stone
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have successfully removed an Bounce Stone from this item.")
        doRemoveItem(item.uid, 1)
        doSendAnimatedText(getThingPosition(cid), "Removed", COLOR_GREEN)
        doGratz(cid)
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "This item has no Bounce Stone to remove.")
    end

    return true
end

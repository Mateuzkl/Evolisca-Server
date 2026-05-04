local function isWeapon(uid)
    return getItemWeaponType(uid) ~= 0
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if (not itemEx or itemEx.itemid == 0) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
        return true
    end

    if (itemEx.actionid > 0) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
        return true
    end

    -- Weapon check
    if not isWeapon(itemEx.uid) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You can only use this stone on weapons.")
        return true
    end

    local equip_cancel = false
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
        if getPlayerSlotItem(cid, i).uid == itemEx.uid then
            equip_cancel = true
            break
        end
    end

    if equip_cancel then
        return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You need to de-equip your weapon before upgrading it.")
    end

    local bounce = getItemAttribute(itemEx.uid, "bounce")
    if bounce ~= nil and bounce > 0 then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, this item can not be upgraded anymore with this stone.")
        return true
    end

    local pos = getThingPosition(cid)
    doSendAnimatedText(pos, "Upgraded!", COLOR_GREEN)
    doSendMagicEffect(pos, 30)
    doSendMagicEffect(pos, 66)
    doItemSetAttribute(itemEx.uid, "bounce", 10)
    doItemSetAttribute(itemEx.uid, "bouncecount", 1)
    doTransformItem(itemEx.uid, 2530, 1) -- temp visual
    doTransformItem(itemEx.uid, itemEx.itemid, 1)
    doRemoveItem(item.uid, 1)

    -- Distance shoots
    local offsets = {
        {1, 1}, {-1, 1}, {1, -1}, {-1, -1},
        {1, 0}, {-1, 0}, {0, 1}, {0, -1}
    }
    for _, offset in ipairs(offsets) do
        doSendDistanceShoot({x = pos.x + offset[1], y = pos.y + offset[2], z = pos.z}, pos, CONST_ANI_DEATH)
    end

    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Bounce on your " .. getItemNameById(itemEx.itemid) .. " using a Bounce Stone.")
    return true
end

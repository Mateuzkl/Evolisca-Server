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

    local bouncecount = getItemAttribute(itemEx.uid, "bouncecount") or 0
    bouncecount = tonumber(bouncecount) or 0  -- make sure it's a number

     if bouncecount >= 8 then
         doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "This item has reached the maximum upgrade level.")
         return true
     end

     local bounce = getItemAttribute(itemEx.uid, "bounce") or 0
    bounce = tonumber(bounce) or 0  -- make sure it's a number
    if bounce ~= nil and bounce == 0 then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "This weapon doesn't have a Bounce Stone. You must unlock the Bounce System first.")
        return true
    end

    local pos = getThingPosition(cid)
    doSendAnimatedText(pos, "Upgraded!", COLOR_GREEN)
    doSendMagicEffect(pos, 30)
    doSendMagicEffect(pos, 66)
    doItemSetAttribute(itemEx.uid, "bouncecount", bouncecount + 1)
    doItemSetAttribute(itemEx.uid, "bounce", bounce + 10)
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

    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations, you have upgraded your " .. getItemNameById(itemEx.itemid) .. "! Bounce Count: " .. (bouncecount + 1))
    return true
end

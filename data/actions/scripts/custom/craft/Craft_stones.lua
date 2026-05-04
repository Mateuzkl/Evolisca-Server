local config = {
    [41373] = {name = "Magic Level", attribute = "magiclevel", craft_attr = "craftmagic", amount = 1, max_add = 5, FAIL_MSG = "ffff"},
    [41374] = {name = "Melee Fighting", attribute = "skillsword", craft_attr = "craftmelee", amount = 1, max_add = 5, FAIL_MSG = "dddd"},
    [41375] = {name = "Distance Fighting", attribute = "skilldist", craft_attr = "craftDistance", amount = 1, max_add = 5, FAIL_MSG = "dddd"},
    [41379] = {name = "Health Regeneration", attribute = "healthgain", craft_attr = "crafthealth", amount = 20, max_add = 10, FAIL_MSG = "dddd"},
    [41380] = {name = "Mana Regeneration", attribute = "managain", craft_attr = "craftmana", amount = 30, max_add = 10, FAIL_MSG = "dddd"}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not itemEx or itemEx.uid < 0 then
        return false
    end

    local craftset = getItemAttribute(itemEx.uid, "craftset") or getItemInfo(itemEx.itemid).craftset

    if not craftset or craftset <= 0 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, this stone cannot be used on this item.")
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
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to unequip the item before upgrading.")
    end

    local stone = config[item.itemid]
    local currentValue = getItemAttribute(itemEx.uid, stone.attribute) or 0
    local craft = getItemAttribute(itemEx.uid, "craft") or 0
    local craft_attr = getItemAttribute(itemEx.uid, stone.craft_attr) or 0

    if craft_attr >= stone.max_add then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, you cannot add more craft stones here.")
        return true
    end

    if craft >= 10 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, you cannot add more craft stones here.")
        return true
    end

    -- Calculate new value without doubling
    local newValue = currentValue + stone.amount

    -- Apply attribute changes
    doItemSetAttribute(itemEx.uid, stone.attribute, newValue)
    doItemSetAttribute(itemEx.uid, "craft", craft + 1)
    doItemSetAttribute(itemEx.uid, stone.craft_attr, craft_attr + 1)

local hptick = getItemAttribute(itemEx.uid, "healthticks") or 0
local mptick = getItemAttribute(itemEx.uid, "manaticks") or 0

if item.itemid == 41379 then
    if hptick == 0 then
        doItemSetAttribute(itemEx.uid, "healthticks", 1000) -- Set default tick value
    end
elseif item.itemid == 41380 then
    if mptick == 0 then
        doItemSetAttribute(itemEx.uid, "manaticks", 1000) -- Set default tick value
    end
end

    local name = getItemNameById(itemEx.itemid)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You have added " .. stone.amount .. " " .. stone.name .. " to your " .. name .. ", item craft level is " .. (craft + 1) .. ".")
    
    -- Transform the item temporarily and remove the stone
    doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
    doTransformItem(itemEx.uid, itemEx.itemid, 1)
    doRemoveItem(item.uid, 1)  -- Remove the stone used
    return true
end

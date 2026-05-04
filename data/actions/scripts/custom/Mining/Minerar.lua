local config = {
    [6707] = {name = "iced soil", reward = {8302, 1}, transfer_to = 6714, level_skill = 10, exhaust = 500},
    [11647] = {name = "mother soil", reward = {8305, 1}, transfer_to = 11649, level_skill = 10, exhaust = 500},
    [8635] = {name = "energy soil", reward = {8303, 1}, transfer_to = 8639, level_skill = 15, exhaust = 500},
    [389] = {name = "Iron Ore", reward = {5880, 1}, transfer_to = 388, level_skill = 10, exhaust = 500},
    [22142] = {name = "fine sulphur", reward = {8301, 1}, transfer_to = 22143, level_skill = 15, exhaust = 500},
    [10811] = {name = "glimmering soil", reward = {8299, 1}, transfer_to = 10817, level_skill = 10, exhaust = 500},
    [8636] = {name = "neutral matter", reward = {8310, 1}, transfer_to = 8640, level_skill = 10, exhaust = 500},
    [8633] = {name = "pure energy", reward = {8306, 1}, transfer_to = 8637, level_skill = 10, exhaust = 500}
}

local BREAK_CHANCE = 2
local MIN_SUCCESS_CHANCE = 90
local CRAFTING_SKILL = SKILL_FIST
local POWDER_ITEM_ID = 2324
local POWDER_SUCCESS_CHANCE = 90
local POWDER_COOLDOWN = 60 * 5
local POWDER_ITEM_IDS = {351, 352, 353}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if exhaustion.check(cid, 16101) then
        return doSendMagicEffect(toPosition, CONST_ME_POFF)
    end

    exhaustion.set(cid, 16101, 2)

    local mining_stone = config[itemEx.itemid]
    local rand = math.random(1, 100)
    local crafting_skill = getPlayerSkillLevel(cid, CRAFTING_SKILL)

    if item.itemid == POWDER_ITEM_ID then
        if isInArray(POWDER_ITEM_IDS, itemEx.itemid) then
            local lastStep = getItemAttribute(itemEx.uid, "lastStep")
            local acceptTime = getShortTime() - POWDER_COOLDOWN

            if lastStep and lastStep > acceptTime then
                return doSendMagicEffect(toPosition, CONST_ME_POFF)
            end

            if rand + crafting_skill >= POWDER_SUCCESS_CHANCE then
                doItemSetAttribute(itemEx.uid, "lastStep", getShortTime())
                doPlayerAddItem(cid, 8298, 1, true)
                doPlayerAddCraftTry(cid, 1)
                doSendMagicEffect(toPosition, CONST_ME_MAGIC_GREEN)
            else
                doSendMagicEffect(toPosition, CONST_ME_MAGIC_RED)
            end
        else
            return doSendMagicEffect(toPosition, CONST_ME_POFF)
        end
       return true
            end

if(item.itemid == 36448 or item.itemid == 2553) then
        if mining_stone then
            if getPlayerSkillLevel(cid, 0) < mining_stone.level_skill then
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Crafting " .. mining_stone.level_skill .. " and above only.")
                doSendMagicEffect(toPosition, CONST_ME_POFF)
                return false
            end

            if rand + crafting_skill >= MIN_SUCCESS_CHANCE then
                local gold = doCreateItemEx(mining_stone.reward[1], mining_stone.reward[2])
                doTransformItem(itemEx.uid, mining_stone.transfer_to, 1)
                doDecayItem(itemEx.uid)
                doSendMagicEffect(toPosition, CONST_ME_MAGIC_GREEN)
                doSendMagicEffect(toPosition, CONST_ME_BLOCKHIT)
                doPlayerAddCraftTry(cid, 1)
                doPlayerAddItem(cid, mining_stone.reward[1], mining_stone.reward[2], false)
            else
                doSendMagicEffect(toPosition, CONST_ME_POFF)
            end
            if(item.itemid == 2553) then
            if math.random(1, 1000) <= BREAK_CHANCE then
                doRemoveItem(item.uid, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Bad luck your pick is broken.")
            end
        end
        else
            doPlayerSendCancel(cid, '[Mining]: You cannot pick here.')
        end
    end

    return true
end

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
NpcSystem.parseParameters(npcHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

local function delayMoneyRemoval(item, pos)
    doRemoveItem(getTileItemById(pos, item).uid)
    return true
end

local function placeMoney(cid)
    local itemId = getStorage(GlobalStorageKeys.dic_event_item_id)

    if not itemId or itemId <= 0 then
        print("Error: Invalid or missing item ID in storage.")
        return false
    end

    local itemInfo = getItemInfo(itemId)
    if not itemInfo or not itemInfo.name then
        print("Error: Could not fetch info for item ID: " .. tostring(itemId))
        return false
    end

    local success = doPlayerAddItem(cid, itemId, 1)
    if success then
        doBroadcastMessage("[Dice Event] " .. getCreatureName(cid) .. " won the dice game and received a " .. itemInfo.name .. "!", MESSAGE_STATUS_WARNING)
    else
        print("Error: Failed to give item " .. itemId .. " to " .. getCreatureName(cid))
    end
    return true
end

local function rollDice(playerChoice, cc_count, pc_count, table_left_pos, table_middle_pos, npc, cid)
    if not isPlayer(cid) then
        print("Error: Player not found.")
        return false
    end

    local dice_ids = {5792, 5793, 5794, 5795, 5796, 5797}
    local random_rollval = math.random(1, 6)
    local totalGold = (10000 * cc_count) + (100 * pc_count)

    doSendMagicEffect(table_left_pos, CONST_ME_CRAPS)
    if globalExhaustion.check(GlobalStorageKeys.dic_npc_dealy) then
        return true 
    end

    for _, itemId in pairs(dice_ids) do
        local diceItem = getTileItemById(table_left_pos, itemId).uid
        if diceItem > 0 then
            doTransformItem(diceItem, dice_ids[random_rollval])
        end
    end

    if random_rollval == playerChoice then
        placeMoney(cid)
        addEvent(doSendMagicEffect, 400, table_left_pos, CONST_ME_SOUND_GREEN)
        addEvent(doSendMagicEffect, 700, table_left_pos, CONST_ME_SOUND_GREEN)
        addEvent(doPlayerSendTextMessage, 500, cid, MESSAGE_EVENT_ADVANCE,
            "Congratulations! You won, You chose " .. playerChoice .. ", and the dice rolled " .. random_rollval .. ".")

        -- Storage + cooldown
        globalExhaustion.set(GlobalStorageKeys.dic_npc_dealy, 3)
        doCreatureSetStorage(cid, PlayerStorageKeys.how_many_win_dic_event,
            getCreatureStorage(cid, PlayerStorageKeys.how_many_win_dic_event) + 1)
    else
        addEvent(doSendMagicEffect, 400, table_left_pos, CONST_ME_BLOCKHIT)
        addEvent(doSendMagicEffect, 700, table_left_pos, CONST_ME_BLOCKHIT)
        addEvent(doPlayerSendTextMessage, 500, cid, MESSAGE_EVENT_ADVANCE,
            "Better luck next time, You chose " .. playerChoice .. ", and the dice rolled " .. random_rollval .. ".")
        globalExhaustion.set(GlobalStorageKeys.dic_npc_dealy, 3)
    end

    addEvent(doTeleportToTemple, 600, cid)
    return true
end

function creatureSayCallback(cid, type, msg)


    -- Only allow if player is standing at {1009, 1034, 13}
    local expectedPos = {x = 1009, y = 1034, z = 13}
    local playerPos = getThingPos(cid)
    if playerPos.x ~= expectedPos.x or playerPos.y ~= expectedPos.y or playerPos.z ~= expectedPos.z then
        return false
    end

    if globalExhaustion.check(GlobalStorageKeys.dic_npc_dealy) then
        return true 
    end

    local npc = getNpcCid()
    local table_left_pos = {x = 1007, y = 1033, z = 13}
    local table_middle_pos = {x = 1007, y = 1035, z = 13}
    local table_middle_cc = getTileItemById(table_middle_pos, 2160)
    local table_middle_pc = getTileItemById(table_middle_pos, 2152)

    local cc_count, pc_count = 0, 0
    local betNumber = tonumber(msg)

    if betNumber and betNumber >= 1 and betNumber <= 6 then
        if table_middle_cc.uid ~= 0 then
            cc_count = table_middle_cc.type
            doTeleportThing(table_middle_cc.uid, table_left_pos)
            addEvent(delayMoneyRemoval, 300, 2160, table_left_pos)
        end
        if table_middle_pc.uid ~= 0 then
            pc_count = table_middle_pc.type
            doTeleportThing(table_middle_pc.uid, table_left_pos)
            addEvent(delayMoneyRemoval, 300, 2152, table_left_pos)
        end
        addEvent(rollDice, 500, betNumber, cc_count, pc_count, table_left_pos, table_middle_pos, npc, cid)
    else
        doCreatureSay(npc, "Please bet on a number between 1 and 6.", TALKTYPE_SAY, false, 0)
        return false
    end
    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

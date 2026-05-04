local config_bosses = {
    {
        bosses = {  -- one boss of these will spawn randomly
            "Infernal Sovereign", 
            "Cataclysm Overlord",
            "Soulshatter Colossus"
        },
        time_to_end = 2 * 60 * 60 * 1000, -- 2 hours in milliseconds
        boss_pos = {x = 1052, y = 1164, z = 7} -- Position for the boss
    }
}

local function removetheboss(boss_name)
    local check_boss = getCreatureByName(boss_name)
    if check_boss then
        doRemoveCreature(check_boss)
        doBroadcastMessage(boss_name .. " has been removed.")
    end
    return true
end

local function doSummoneTheBoss(boss_name, boss_pos, countdown)
    if countdown == 0 then
        doCreateMonster(boss_name, boss_pos, false, true, false)
        doBroadcastMessage(boss_name .. " has been summoned at the world raid area. You have 2 hours to kill it!", MESSAGE_STATUS_WARNING)
        addEvent(removetheboss, config_bosses[1].time_to_end, boss_name)
    else
        doBroadcastMessage(boss_name .. " will be summoned in " .. countdown .. " minute" .. (countdown == 1 and "" or "s") .. " at the world raid area!", MESSAGE_STATUS_WARNING)
        addEvent(doSummoneTheBoss, 1000 * 60, boss_name, boss_pos, countdown - 1)
    end
    return true
end

function onAddItem(moveitem, tileitem, position, cid)
    if moveitem.itemid == 26178 then
         position.stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE
    local tmp_item = getThingFromPos(position)
    local tmp_amount = 0
    if tmp_item.uid > 0 and tmp_item.type > 0 then
        tmp_amount = tmp_item.type  --Get stack amount for stackable items
       -- print("Stack amount detected: " .. tmp_amount)
    end

        local count = getStorage(GlobalStorageKeys.boss_bones_count) or 0
        local cooldown = getStorage(GlobalStorageKeys.boss_bones_count_cd) or 0

        if cooldown >= os.time() then
            local time_left = timeString(cooldown - os.time())
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss is currently on cooldown. You can try again in " .. time_left .. ".")
        end

        count = count + tmp_amount
        doSetStorage(GlobalStorageKeys.boss_bones_count, count)
        doSendAnimatedText(position, "+" .. count, COLOR_DARKYELLOW)
        doRemoveItem(moveitem.uid, tmp_amount)
        doBroadcastMessage(getPlayerName(cid) .. " has added "..tmp_amount.." boss bones to the world bosses. The current score is now " .. count .. "/30.", MESSAGE_STATUS_WARNING)
        if count >= 30 then
            doSetStorage(GlobalStorageKeys.boss_bones_count, 0)
            doSetStorage(GlobalStorageKeys.boss_bones_count_cd, math.floor(os.time() + 10800)) -- 3-hour cooldown

            local boss_config = config_bosses[1]
            local boss_name = boss_config.bosses[math.random(#boss_config.bosses)]
            local boss_pos = boss_config.boss_pos
            doBroadcastMessage(boss_name .. " will be summoned in 3 minutes at the world raid area!", MESSAGE_STATUS_WARNING)
            addEvent(doSummoneTheBoss, 1000 * 60, boss_name, boss_pos, 2)
        end
    else
        doRemoveItem(moveitem.uid)
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
    end
    return true
end

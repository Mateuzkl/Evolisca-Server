local function SpecialBossEventSystem(count)
    if(count == 0) then
        if getStorage(GlobalStorageKeys.player_joined_boss_event) >= 5 then
        doCreateMonster("Ugly", {x = 1149, y = 944, z = 7})
        doBroadcastMessage("Ugly is spawned.")
    else 
         doBroadcastMessage("Bosses Event was canceled. Reason: only "..getStorage(GlobalStorageKeys.player_joined_boss_event).." joined the event.")
    end
    else
        doBroadcastMessage("Bosses Event will start in "..count.." minute"..(count == 1 and "" or "s")..", player "..getStorage(GlobalStorageKeys.player_joined_boss_event).." have already joined,teleport is located in temple.")
        addEvent(SpecialBossEventSystem, 1000 * 60, count - 1)
    end
end

local function RemoveTP(count, pos)
    if(count == 0) then
        if(getTileItemById(pos, 1397).uid > 0) then
            doRemoveItem(getTileItemById(pos, 1397).uid, 1)
            doSendMagicEffect(pos, CONST_ME_POFF)
            doSetStorage(GlobalStorageKeys.bosses_event_on_started,0)
        doSetStorage(GlobalStorageKeys.player_joined_boss_event,0)
        end
    else
        if(count > 10) then
            doSendAnimatedText(pos, tostring(count), COLOR_LIGHTGREEN)
        else
            doSendAnimatedText(pos, tostring(count), COLOR_DARKRED)
        end
        
        if (count == 10) then
            doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
            doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
        end
        addEvent(RemoveTP, 1000, count-1, pos)
    end
end

function onTime()
    doBroadcastMessage("Bosses Event will start in 5 minutes, teleport is located in temple.")
    addEvent(SpecialBossEventSystem, 1000 * 60, 4)
        local tp = doCreateItem(1397, 1, {x=1005, y=995, z=7})
            doItemSetAttribute(tp, "aid", 16483)
        addEvent(RemoveTP, 1000, 300, {x=1005, y=995, z=7})
        doSetStorage(GlobalStorageKeys.bosses_event_on_started,1)
end 

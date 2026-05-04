local teleportPos = {x=16579, y=16266, z=7}
local timerStorage = 679208
local cooldownStorage = 679244
local cooldownHours = 20
local activeTimeMinutes = 10
local minimumLevel = 1000

local areaFromPos = {x = 16470, y = 16050, z = 7}
local areaToPos = {x = 16698, y = 16267, z = 7}

local function isPlayerInArea(fromPos, toPos)
    local players = getPlayersOnline()
    for _, pid in ipairs(players) do
        local pos = getThingPos(pid)
        if pos.z == fromPos.z and
           pos.x >= fromPos.x and pos.x <= toPos.x and
           pos.y >= fromPos.y and pos.y <= toPos.y then
            return true
        end
    end
    return false
end

function onSay(cid, words, param, channel)
    if param == "" then
        doPlayerSendCancel(cid, "Usage: !maza playername")
        return true
    end

    local target = getPlayerByNameWildcard(param)
    if not isPlayer(target) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING,"Player not found or not online.")
        return true
    end

    if getPlayerLevel(target) < minimumLevel then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING,"This player must be at least level " .. minimumLevel .. " to enter.")
        return true
    end

     if getCreatureCondition(target, CONDITION_INFIGHT) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry this player in battle.")
        return true
    end


    if getPlayerStorageValue(target, cooldownStorage) > os.time() then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING,"This player is still on cooldown.")
        return true
    end

    if isPlayerInArea(areaFromPos, areaToPos) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_WARNING,"Another player is already inside the maza zone.")
        return true
    end

    doTeleportThing(target, teleportPos)
    doPlayerSendTextMessage(target, MESSAGE_STATUS_WARNING, "You have 10 minutes. Find the way or you will die!")

    setPlayerStorageValue(target, timerStorage, os.time() + (activeTimeMinutes * 60))
    setPlayerStorageValue(target, cooldownStorage, os.time() + (cooldownHours * 60 * 60))

    return true
end

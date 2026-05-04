local config = {
    bossName = "Insane Siren",
    teleportPosition = {x = 16418, y = 16500, z = 7},
    teleportTo = {x = 16662, y = 16603, z = 7},
    teleportId = 1387,
    storage_key = 679208,
    duration_seconds = 1200,
    effect = CONST_ME_TELEPORT
}

local function RemoveTP(count, pos)
    local tileItem = getTileItemById(pos, config.teleportId)
    if count == 0 then
        if tileItem.uid > 0 then
            doRemoveItem(tileItem.uid, 1)
            doSendMagicEffect(pos, CONST_ME_POFF)
        end
    else
        doSendAnimatedText(pos, tostring(count), count > 10 and COLOR_LIGHTGREEN or COLOR_DARKRED)
        if count == 10 then
            doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
            doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
        end
        addEvent(RemoveTP, 1000, count - 1, pos)
    end
end

function onDeath(cid, corpse, deathList)
    if not isMonster(cid) then return true end

    if getCreatureName(cid):lower() ~= config.bossName:lower() then return true end

    local specs = getSpectators(thingPos(cid), 20, 20, false)
    local currentTime = os.time()

    if specs then
        for _, pid in ipairs(specs) do
            if isPlayer(pid) then
                doPlayerSendTextMessage(pid, MESSAGE_STATUS_WARNING,
                    "The teleport has opened! You have 20 minutes to find your way out of the next room or you will die!")
                setPlayerStorageValue(pid, config.storage_key, currentTime + config.duration_seconds)
            end
        end
    end

    doCreateTeleport(config.teleportId, config.teleportTo, config.teleportPosition)
    doSendMagicEffect(config.teleportPosition, config.effect)
    addEvent(RemoveTP, 1000, 60, config.teleportPosition)

    return true
end

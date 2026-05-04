local config = {
    playerRoomStart = {x = 994, y = 1000, z = 15},
    moveSteps = 5,
    mirrorStorageBase = 91000,
    mirrorStepStorage = 91099,
    safeStorage = 679205,
    deathEffect = CONST_ME_MORTAREA
}

function onStepIn(cid, item, position)
    if not isPlayer(cid) then return true end
    if getPlayerStorageValue(cid, config.safeStorage) ~= 1 then return true end

    local step = getPlayerStorageValue(cid, config.mirrorStepStorage)
    if step < 1 or step > config.moveSteps then return true end

    local dir = getPlayerStorageValue(cid, config.mirrorStorageBase + step)
    if dir ~= -1 and dir ~= 1 then return true end

    local expectedPos = {
        x = config.playerRoomStart.x + dir * step,
        y = config.playerRoomStart.y + step,
        z = config.playerRoomStart.z
    }

    local actualPos = getThingPosition(cid)
    if actualPos.x ~= expectedPos.x or actualPos.y ~= expectedPos.y then
        doSendMagicEffect(actualPos, config.deathEffect)
        doCreatureSay(cid, "You failed to mirror!", TALKTYPE_MONSTER_YELL)
        doCreatureAddHealth(cid, -getCreatureMaxHealth(cid))
        setPlayerStorageValue(cid, config.safeStorage, -1)
        setPlayerStorageValue(cid, config.mirrorStepStorage, -1)
        return true
    end

    setPlayerStorageValue(cid, config.mirrorStepStorage, step + 1)
    return true
end
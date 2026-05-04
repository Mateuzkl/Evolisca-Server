local DIRECTION_NORTH = 0
local DIRECTION_EAST = 1
local DIRECTION_SOUTH = 2
local DIRECTION_WEST = 3

local config = {
    playerRoomStart = {x = 994, y = 1000, z = 15},
    monsterRoomStart = {x = 1000, y = 1000, z = 15},
    moveSteps = 5,
    moveDelay = 3000, -- 3 seconds
    finishTeleportPos = {x = 1000, y = 1000, z = 7},
    monsterName = "Mirror",
    deathEffect = CONST_ME_MORTAREA,
    rewardItem = {id = 2152, count = 10},

    mirrorStorageBase = 91000,
    mirrorStepStorage = 91099,
    monsterProtectStorage = 679205
}

local function getPosByDir(pos, dir)
    local dirTable = {
        [DIRECTION_NORTH] = {x = 0, y = -1},
        [DIRECTION_SOUTH] = {x = 0, y = 1},
        [DIRECTION_WEST] = {x = -1, y = 0},
        [DIRECTION_EAST] = {x = 1, y = 0}
    }
    return {
        x = pos.x + dirTable[dir].x,
        y = pos.y + dirTable[dir].y,
        z = pos.z
    }
end

local function doPushCreature(uid, dir)
    if not isCreature(uid) then return end
    local pos = getThingPosition(uid)
    if not pos or not pos.x then return end
    local newPos = getPosByDir(pos, dir)
    if isWalkable(newPos, false, false, true) then
        doMoveCreature(uid, dir)
    end
end

local function mirrorStep(playerId, monsterId, step)
    if not isPlayer(playerId) or not isCreature(monsterId) then return end

    local xdir = math.random(0, 1) == 0 and -1 or 1
    local dir = (xdir == -1) and DIRECTION_WEST or DIRECTION_EAST

    setPlayerStorageValue(playerId, config.mirrorStorageBase + step, xdir)
    setPlayerStorageValue(playerId, config.mirrorStepStorage, step)

    -- Step 1: Monster moves south immediately
    doPushCreature(monsterId, DIRECTION_SOUTH)

    -- Step 2: Monster moves sideways after 1.5 seconds
    addEvent(function()
        if isCreature(monsterId) then
            doPushCreature(monsterId, dir)
        end
    end, config.moveDelay / 2)

    -- Step 3: Validate after full 3 seconds
    addEvent(function()
        if not isPlayer(playerId) then
            if isCreature(monsterId) then doRemoveCreature(monsterId) end
            return
        end

        local currentStep = getPlayerStorageValue(playerId, config.mirrorStepStorage)
        if currentStep ~= step + 1 then
            local pos = getThingPosition(playerId)
            doSendMagicEffect(pos, config.deathEffect)
            doCreatureSay(playerId, "You failed to mirror the demon!", TALKTYPE_MONSTER_YELL)
            doCreatureAddHealth(playerId, -getCreatureMaxHealth(playerId))
            setPlayerStorageValue(playerId, config.mirrorStepStorage, -1)
            setPlayerStorageValue(playerId, config.monsterProtectStorage, -1)
            if isCreature(monsterId) then
                doRemoveCreature(monsterId)
            end
            return
        end

        -- Player succeeded
        if step >= config.moveSteps then
            doTeleportThing(playerId, config.finishTeleportPos)
            doSendMagicEffect(config.finishTeleportPos, CONST_ME_TELEPORT)
            doCreatureSay(playerId, "You succeeded!", TALKTYPE_MONSTER_YELL)
            setPlayerStorageValue(playerId, config.mirrorStepStorage, -1)
            setPlayerStorageValue(playerId, config.monsterProtectStorage, -1)
            if isCreature(monsterId) then
                doRemoveCreature(monsterId)
            end
            local reward = doPlayerAddItem(playerId, config.rewardItem.id, config.rewardItem.count)
            if reward then
                doPlayerSendTextMessage(playerId, MESSAGE_EVENT_ADVANCE, "You received a reward for mirroring the demon!")
            end
            return
        end

        -- Go to next move
        mirrorStep(playerId, monsterId, step + 1)
    end, config.moveDelay)
end
function onUse(cid, item)
    local spectators = getSpectators(config.monsterRoomStart, 5, 5, false)
    for _, pid in pairs(spectators or {}) do
        if isMonster(pid) and getCreatureName(pid):lower() == config.monsterName:lower() then
            doRemoveCreature(pid)
        end
    end

    doTeleportThing(cid, config.playerRoomStart)
    doSendMagicEffect(config.playerRoomStart, CONST_ME_TELEPORT)

    setPlayerStorageValue(cid, config.mirrorStepStorage, 1)
    setPlayerStorageValue(cid, config.monsterProtectStorage, 1)
    for i = 1, config.moveSteps do
        setPlayerStorageValue(cid, config.mirrorStorageBase + i, -10)
    end

    addEvent(function()
        if not isPlayer(cid) then return end
        local monster = doCreateMonster(config.monsterName, config.monsterRoomStart)
        if not monster then
            doPlayerSendCancel(cid, "Failed to summon mirror demon.")
            return
        end
        mirrorStep(cid, monster, 1)
    end, 1000) -- 1 second delay

    return true
end
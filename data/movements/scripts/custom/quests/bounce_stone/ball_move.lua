local Ball_ID = 11257
local RESET_POSITION = {x = 1184, y = 950, z = 15}
local CANCEL_RESET_TILE = {x = 1231, y = 969, z = 15}
local RESET_DELAY = 600000
local MONSTER_SPAWNS = {
    {name = "Ballguard", amount = 6},
    {name = "Lord Cryovenom", amount = 1}
}
local SPAWN_CHANCE = 15
local STONE_ITEM_ID = 1304
local TIMER_SECONDS = 60
local REMOVE_POSITIONS = {
    {x = 1232, y = 968, z = 15},
    {x = 1232, y = 969, z = 15},
    {x = 1232, y = 970, z = 15}
}

local resetEvent = 0
local movedTheBall = nil
local lastMoveTime = {}

local function getRandomWalkableTile(centerPos)
    local positions = {}
    for dx = -2, 2 do
        for dy = -2, 2 do
            if dx ~= 0 or dy ~= 0 then
                table.insert(positions, {x = centerPos.x + dx, y = centerPos.y + dy, z = centerPos.z})
            end
        end
    end

    for i = #positions, 2, -1 do
        local j = math.random(i)
        positions[i], positions[j] = positions[j], positions[i]
    end

    for _, pos in ipairs(positions) do
        if isWalkable(pos, true, false, false) and getTopCreature(pos).uid == 0 then
            return pos
        end
    end

    return nil
end

local function removeAndRecreateStones()
    for _, pos in ipairs(REMOVE_POSITIONS) do
        local stone = getTileItemById(pos, STONE_ITEM_ID)
        if stone and stone.uid > 0 then
            doRemoveItem(stone.uid)
        end
    end

    for i = 1, TIMER_SECONDS do
        local text = TIMER_SECONDS - i
        for _, pos in ipairs(REMOVE_POSITIONS) do
            addEvent(doSendAnimatedText, i * 1000, pos, text > 0 and tostring(text) or "", 180)
        end
    end

    for _, pos in ipairs(REMOVE_POSITIONS) do
        addEvent(doCreateItem, TIMER_SECONDS * 1000, STONE_ITEM_ID, 1, pos)
        addEvent(doSendMagicEffect, TIMER_SECONDS * 1000, pos, CONST_ME_POFF)
    end
end

local function resetTheBall()
    if movedTheBall then
        local ball = getTileItemById(movedTheBall.pos, Ball_ID)
        if ball and ball.uid > 0 then
            doRemoveItem(ball.uid)
        end
    end

    local existingBall = getTileItemById(RESET_POSITION, Ball_ID)
    if existingBall and existingBall.uid > 0 then
        doRemoveItem(existingBall.uid)
    end

    doCreateItem(Ball_ID, 1, RESET_POSITION)
    doSendMagicEffect(RESET_POSITION, CONST_ME_TELEPORT)
end

local function moveTheBall(cid, ballPos)
    if not isPlayer(cid) then return end

    local now = os.mtime()
    if lastMoveTime[cid] and now - lastMoveTime[cid] < 500 then return end
    lastMoveTime[cid] = now

    local dir = getCreatureLookDirection(cid)
    local moveOffset = {
        [0] = {x = 0, y = -1}, [1] = {x = 1, y = 0},
        [2] = {x = 0, y = 1},  [3] = {x = -1, y = 0}
    }
    local reverseOffset = {
        [0] = {x = 0, y = 1},  [1] = {x = -1, y = 0},
        [2] = {x = 0, y = -1}, [3] = {x = 1, y = 0}
    }

    local newPosition = {
        x = ballPos.x + moveOffset[dir].x,
        y = ballPos.y + moveOffset[dir].y,
        z = ballPos.z
    }

    if not isWalkable(newPosition) or getTopCreature(newPosition).uid > 0 then
        newPosition = {
            x = ballPos.x + reverseOffset[dir].x,
            y = ballPos.y + reverseOffset[dir].y,
            z = ballPos.z
        }
        if not isWalkable(newPosition) or getTopCreature(newPosition).uid > 0 then return end
    end

    local oldBall = getTileItemById(ballPos, Ball_ID)
    if oldBall and oldBall.uid > 0 then
        doRemoveItem(oldBall.uid)
    end

    if newPosition.x == CANCEL_RESET_TILE.x and newPosition.y == CANCEL_RESET_TILE.y and newPosition.z == CANCEL_RESET_TILE.z then
    removeAndRecreateStones()

    if resetEvent > 0 then
        stopEvent(resetEvent)
    end

    doCreateItem(Ball_ID, 1, RESET_POSITION)
    doSendMagicEffect(RESET_POSITION, CONST_ME_TELEPORT)
    return
end

    local newBall = doCreateItem(Ball_ID, 1, newPosition)
    doSendMagicEffect(newPosition, CONST_ME_POFF)
    movedTheBall = {pos = newPosition, uid = newBall}

    if math.random(100) <= SPAWN_CHANCE then
    local entry = MONSTER_SPAWNS[math.random(#MONSTER_SPAWNS)] -- Pick one random monster

    local spawned = 0
    local tries = 0
    while spawned < entry.amount and tries < 100 do
        local spawnPos = getRandomWalkableTile(newPosition)
        if spawnPos then
            doSummonCreature(entry.name, spawnPos)
            doSendMagicEffect(spawnPos, CONST_ME_TELEPORT)
            spawned = spawned + 1
        end
        tries = tries + 1
    end
end

    if resetEvent > 0 then
        stopEvent(resetEvent)
    end
    resetEvent = addEvent(resetTheBall, RESET_DELAY)
end

function onStepIn(cid, item, position, fromPosition)
    moveTheBall(cid, position)
    return true
end

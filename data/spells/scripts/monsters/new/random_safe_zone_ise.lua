local ROOM_AREA = {fromX = 2358, toX = 2369, fromY = 286, toY = 306, z = 7}
local ROOM_AREAS = {fromX = 2360, toX = 2367, fromY = 288, toY = 305, z = 7}

local CONSTANTS = {
    SAFE_EFFECT = CONST_ME_YELLOW_RINGS,
    KILL_EFFECT = CONST_ME_MORTAREA,
    FIRE_EFFECT = CONST_ME_FIREAREA,
    DAMAGE_DELAY = 2000,
    MIN_SAFE_TILES = 6,
    MAX_SAFE_TILES = 9,
    SAFE_TILE_ITEM_ID = 29078,
    CLEANUP_DELAY = 7000,
    DAMAGE_CHECK_DELAY = 600,
    WAVE_DELAY_STEP = 20,
    STORAGE_KEY = 679203
}

local function validatePosition(pos)
    return pos and type(pos.x) == "number" and type(pos.y) == "number" and type(pos.z) == "number"
end

local function getWalkableTiles(area)
    local tiles = {}
    for x = area.fromX, area.toX do
        for y = area.fromY, area.toY do
            local pos = {x = x, y = y, z = area.z}
            if isWalkable(pos, false, true, false) then
                table.insert(tiles, pos)
            end
        end
    end
    return tiles, #tiles
end

local function sendFireWave(area, delayStep, effect)
    local delay = 0
    for x = area.fromX, area.toX do
        for y = area.fromY, area.toY do
            addEvent(doSendMagicEffect, delay, {x = x, y = y, z = area.z}, effect)
            delay = delay + delayStep
        end
    end
end

local function isInSafe(pos, safeTiles)
    local safeMap = {}
    for _, p in ipairs(safeTiles) do
        safeMap[p.x .. ":" .. p.y .. ":" .. p.z] = true
    end
    return safeMap[pos.x .. ":" .. pos.y .. ":" .. pos.z] or false
end

local function cleanupSafeTiles(selected)
    for _, pos in ipairs(selected) do
        local item = getTileItemById(pos, CONSTANTS.SAFE_TILE_ITEM_ID)
        if item and item.uid > 0 then
            doRemoveItem(item.uid)
        end
        local creature = getTopCreature(pos)
        if creature and isPlayer(creature.uid) then
            setPlayerStorageValue(creature.uid, CONSTANTS.STORAGE_KEY, -1)
        end
    end
end

function onCastSpell(cid, var)
    if not isCreature(cid) then return false end

    local walkableTiles, tileCount = getWalkableTiles(ROOM_AREAS)
    if tileCount < CONSTANTS.MIN_SAFE_TILES then
        print("[Safe Zone Spell] Not enough walkable tiles: " .. tileCount)
        return false
    end

    local numSafe = math.random(CONSTANTS.MIN_SAFE_TILES, math.min(CONSTANTS.MAX_SAFE_TILES, tileCount))
    local selected = {}

    while #selected < numSafe and #walkableTiles > 0 do
        local idx = math.random(#walkableTiles)
        table.insert(selected, table.remove(walkableTiles, idx))
    end

    for _, pos in ipairs(selected) do
        doCreateItem(CONSTANTS.SAFE_TILE_ITEM_ID, 1, pos)
        doSendMagicEffect(pos, CONSTANTS.SAFE_EFFECT)
    end

    local centerPos = {
        x = math.floor((ROOM_AREA.fromX + ROOM_AREA.toX) / 2),
        y = math.floor((ROOM_AREA.fromY + ROOM_AREA.toY) / 2),
        z = ROOM_AREA.z
    }

    addEvent(function()
        sendFireWave(ROOM_AREA, CONSTANTS.WAVE_DELAY_STEP, CONSTANTS.FIRE_EFFECT)

        addEvent(function()
            local spectators = getSpectators(centerPos, ROOM_AREA.toX - ROOM_AREA.fromX, ROOM_AREA.toY - ROOM_AREA.fromY, false)
            for _, pid in ipairs(spectators or {}) do
                if isPlayer(pid) and isCreature(pid) then
                    local pos = getCreaturePosition(pid)
                    if not isInSafe(pos, selected) then
                        doSendMagicEffect(pos, CONSTANTS.KILL_EFFECT)
                        local hp = getCreatureHealth(pid)
                        if hp and hp > 1 then
                            doCreatureAddHealth(pid, -hp)
                        end
                    end
                end
            end
        end, CONSTANTS.DAMAGE_CHECK_DELAY)
    end, CONSTANTS.DAMAGE_DELAY)

    addEvent(cleanupSafeTiles, CONSTANTS.CLEANUP_DELAY, selected)
    return true
end

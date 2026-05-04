local config = {
    fromPos = {x = 2310, y = 2519, z = 6}, -- Right statue
    toPos = {x = 2306, y = 2519, z = 6},   -- Left statue
    interval = 1500,                      -- Time between each fireball
    checkArea = {
        fromX = 2295, toX = 2320,
        fromY = 2510, toY = 2526,
        z = 6
    },
    targetName = "Scarlok",
    projectileEffect = CONST_ANI_FIRE,
    hitEffect = CONST_ME_EXPLOSIONAREA,
    damage = -1  -- -1 = instant kill
}

local function isDemonInRoom()
    for x = config.checkArea.fromX, config.checkArea.toX do
        for y = config.checkArea.fromY, config.checkArea.toY do
            local pos = {x = x, y = y, z = config.checkArea.z}
            local mob = getTopCreature(pos).uid
            if isMonster(mob) and string.lower(getCreatureName(mob)) == string.lower(config.targetName) then
                return true
            end
        end
    end
    return false
end

local function doFireTrap()
    if not isDemonInRoom() then
        return -- Stop firing if demon is gone
    end

    local fromPos = config.fromPos
    local toPos = config.toPos
    local dx = (toPos.x > fromPos.x) and 1 or -1
    local dy = (toPos.y > fromPos.y) and 1 or (toPos.y < fromPos.y and -1 or 0)
    local currentPos = {x = fromPos.x, y = fromPos.y, z = fromPos.z}

    while currentPos.x ~= toPos.x or currentPos.y ~= toPos.y do
        currentPos = {x = currentPos.x + dx, y = currentPos.y + dy, z = currentPos.z}
        local cid = getTopCreature(currentPos).uid
        if isPlayer(cid) then
            doSendMagicEffect(currentPos, config.hitEffect)
            if config.damage == -1 then
                doCreatureAddHealth(cid, -getCreatureHealth(cid))
            else
                doCreatureAddHealth(cid, -config.damage)
            end
        end
    end

    doSendDistanceShoot(fromPos, toPos, config.projectileEffect)
    addEvent(doFireTrap, config.interval)
end

local CLUB_ID = 20139
local STATUE_ID = 1453
local STATUE_POSITIONS = {
    {x = 2315, y = 2515, z = 6},
    {x = 2300, y = 2515, z = 6}
}
local BOSS_NAME = "scarlok"
local BOSS_SPAWN_POS = {x = 2308, y = 2519, z = 6}
local RESPAWN_DELAY = 3 * 60 * 1000

local MONSTER_CHECK_AREA = {
    fromPos = {x = 2294, y = 2510, z = 6},
    toPos = {x = 2321, y = 2527, z = 6}
}

local FIRESTORM_STORAGE = 17569
local FIRESTORM_DURATION = 10
local FIREBALLS_PER_TICK = 10

local firestormTickCount = 0
local firestormDeaths = 0

local function getRandomWalkablePosition(area)
    for _ = 1, 20 do -- Try up to 20 times
        local pos = {
            x = math.random(area.fromPos.x, area.toPos.x),
            y = math.random(area.fromPos.y, area.toPos.y),
            z = area.fromPos.z
        }
        if isWalkable(pos, true, false, true) then
            return pos
        end
    end
    return nil -- fallback if no walkable tile found
end

function firestormTick()
    local remaining = getGlobalStorageValue(FIRESTORM_STORAGE)
    firestormTickCount = firestormTickCount + 1

    if remaining <= 0 then
        setGlobalStorageValue(FIRESTORM_STORAGE, -1)
        return
    end

    setGlobalStorageValue(FIRESTORM_STORAGE, remaining - 1)

    for i = 1, FIREBALLS_PER_TICK do
    local pos = getRandomWalkablePosition(MONSTER_CHECK_AREA)
    if pos then
        doSendDistanceShoot({x = pos.x - 6, y = pos.y - 5, z = pos.z}, pos, CONST_ANI_FIRE)
        addEvent(function()
            local uid = getTopCreature(pos).uid
            if isPlayer(uid) then
                doCreatureAddHealth(uid, -getCreatureMaxHealth(uid))
                firestormDeaths = firestormDeaths + 1
            end
            doSendMagicEffect(pos, CONST_ME_FIREAREA)
            doSendAnimatedText(pos, "BOOM", TEXTCOLOR_RED)
        end, 300)
    end
end

    addEvent(firestormTick, 1000)
end

local function firestorm()
    if getGlobalStorageValue(FIRESTORM_STORAGE) > 0 then
        return false
    end

    setGlobalStorageValue(FIRESTORM_STORAGE, FIRESTORM_DURATION)
    firestormTickCount = 0
    firestormDeaths = 0

    addEvent(firestormTick, 100)
    return true
end

local function isMonsterInArea(fromPos, toPos)
    local specs = getSpectators(fromPos, toPos.x - fromPos.x, toPos.y - fromPos.y, false)
    if specs then
        for _, c in ipairs(specs) do
            if isMonster(c) then
                return true
            end
        end
    end
    return false
end

local function respawnStatues()
    for _, pos in ipairs(STATUE_POSITIONS) do
        local tile = getTileItemById(pos, STATUE_ID)
        if not tile or tile.uid == 0 then
            doCreateItem(STATUE_ID, 1, pos)
            doSendMagicEffect(pos, CONST_ME_TELEPORT)
        end
    end
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if item.itemid ~= CLUB_ID then
        return false
    end

    if isMonsterInArea(MONSTER_CHECK_AREA.fromPos, MONSTER_CHECK_AREA.toPos) then
        doPlayerSendCancel(cid, "Monsters are nearby. You cannot destroy the statue.")
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
        return true
    end

    for _, pos in ipairs(STATUE_POSITIONS) do
        if toPosition.x == pos.x and toPosition.y == pos.y and toPosition.z == pos.z then
            local target = getTileItemById(pos, STATUE_ID)
            if target and target.uid > 0 then
                doRemoveItem(target.uid)
                doSendMagicEffect(pos, CONST_ME_BLOCKHIT)

                -- Check if both statues are gone
                local allGone = true
                for _, checkPos in ipairs(STATUE_POSITIONS) do
                    local tile = getTileItemById(checkPos, STATUE_ID)
                    if tile and tile.uid > 0 then
                        allGone = false
                        break
                    end
                end

                if allGone then
                    doCreatureSay(cid, "You have awakened the guardian!", TALKTYPE_MONSTER_YELL)
                    local club = getPlayerItemById(cid, true, CLUB_ID)
                    if club and club.uid > 0 then
                        doRemoveItem(club.uid, 1)
                        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Your club has shattered from the impact.")
                    end

                    if firestorm() then
                        addEvent(function()
                            doSummonCreature(BOSS_NAME, BOSS_SPAWN_POS)
                            doSendMagicEffect(BOSS_SPAWN_POS, CONST_ME_MORTAREA)
                            doFireTrap()
                        end, 10000)
                    else
                        doPlayerSendCancel(cid, "Firestorm already running.")
                    end

                    addEvent(respawnStatues, RESPAWN_DELAY)
                end

                break
            end
        end
    end

    return true
end

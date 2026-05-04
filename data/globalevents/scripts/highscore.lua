local function getOfflinePlayerStorage(guid, storage)
    local queryResult = db.storeQuery("SELECT `value` FROM `player_storage` WHERE `key` = '" .. storage .. "' AND `player_id` = " .. guid)
    if queryResult then
        local value = result.getDataInt(queryResult, "value") or 0
        result.free(queryResult)
        return value
    end
    return 0
end

local function createMonsterFromPlayer(playerData, position)
    if not playerData then return false end

    local playerName = playerData.name
    local monsterName = playerName:gsub("%s+", "_")
    local playerId = playerData.id

    local outfit = {
        lookType = playerData.looktype,
        lookHead = playerData.lookhead,
        lookBody = playerData.lookbody,
        lookLegs = playerData.looklegs,
        lookFeet = playerData.lookfeet,
        lookAddons = playerData.lookaddons
    }

    local health = playerData.health
    local mana = playerData.mana
    local vocation = playerData.vocation
    local level = playerData.level
    local promotion = playerData.promotion

    local vocationNames = {
        [1] = { [0] = "sorcerer", [1] = "master sorcerer", [2] = "wizard" },
        [2] = { [0] = "druid", [1] = "elder druid", [2] = "priest" },
        [3] = { [0] = "paladin", [1] = "royal paladin", [2] = "archer" },
        [4] = { [0] = "knight", [1] = "elite knight", [2] = "crusader" }
    }

    local vocationName = vocationNames[vocation] and vocationNames[vocation][promotion] or "Unknown Vocation"
    local frags = math.max(0, getOfflinePlayerStorage(playerId, 785414))
    local deaths = math.max(0, getOfflinePlayerStorage(playerId, 785413))

    local description = string.format(
        "%s (Level %d). He is a %s.\nkills {%d}.\nDeath {%d}",
        playerName, level, vocationName, frags, deaths
    )

    local existingMonster = nil
    local creatures = getSpectators(position, 1, 1, false)
    if creatures then
        for _, cid in ipairs(creatures) do
            if isMonster(cid) then
                existingMonster = cid
                break
            end
        end
    end

    if existingMonster then
        local existingMonsterName = getCreatureName(existingMonster) or "Unknown"
        if existingMonsterName ~= monsterName then
            doRemoveCreature(existingMonster)
        else
            return true
        end
    end

    doCreateCustomMonster(monsterName, position, outfit, health, mana, 10000, description, vocationName)
end

function onThink(interval)
    local queryLevel = db.storeQuery([[
        SELECT promotion, name, looktype, lookhead, lookbody, looklegs, lookfeet, lookaddons,
               health, mana, vocation, level, id
        FROM players
        WHERE group_id < 4
        ORDER BY level DESC
        LIMIT 1;
    ]])

    if queryLevel then
        local playerData = {
            name = result.getDataString(queryLevel, "name"),
            looktype = result.getDataInt(queryLevel, "looktype"),
            lookhead = result.getDataInt(queryLevel, "lookhead"),
            lookbody = result.getDataInt(queryLevel, "lookbody"),
            looklegs = result.getDataInt(queryLevel, "looklegs"),
            lookfeet = result.getDataInt(queryLevel, "lookfeet"),
            lookaddons = result.getDataInt(queryLevel, "lookaddons"),
            health = result.getDataInt(queryLevel, "health"),
            mana = result.getDataInt(queryLevel, "mana"),
            vocation = result.getDataInt(queryLevel, "vocation"),
            level = result.getDataInt(queryLevel, "level"),
            promotion = result.getDataInt(queryLevel, "promotion"),
            id = result.getDataInt(queryLevel, "id")
        }
        result.free(queryLevel)
        createMonsterFromPlayer(playerData, {x = 1009, y = 995, z = 5})
    end

    local queryTalent = db.storeQuery([[
        SELECT players.promotion, players.name, players.looktype, players.lookhead, players.lookbody,
               players.looklegs, players.lookfeet, players.lookaddons, players.health, players.mana,
               players.vocation, players.level, players.id, player_storage.value
        FROM players
        INNER JOIN player_storage ON players.id = player_storage.player_id
        WHERE player_storage.key = 872298 AND players.group_id < 4
        ORDER BY CAST(player_storage.value AS UNSIGNED) DESC
        LIMIT 1;
    ]])

    if queryTalent then
        local playerData = {
            name = result.getDataString(queryTalent, "name"),
            looktype = result.getDataInt(queryTalent, "looktype"),
            lookhead = result.getDataInt(queryTalent, "lookhead"),
            lookbody = result.getDataInt(queryTalent, "lookbody"),
            looklegs = result.getDataInt(queryTalent, "looklegs"),
            lookfeet = result.getDataInt(queryTalent, "lookfeet"),
            lookaddons = result.getDataInt(queryTalent, "lookaddons"),
            health = result.getDataInt(queryTalent, "health"),
            mana = result.getDataInt(queryTalent, "mana"),
            vocation = result.getDataInt(queryTalent, "vocation"),
            level = result.getDataInt(queryTalent, "level"),
            promotion = result.getDataInt(queryTalent, "promotion"),
            id = result.getDataInt(queryTalent, "id")
        }
        result.free(queryTalent)
        createMonsterFromPlayer(playerData, {x = 1011, y = 995, z = 5})
    end

    return true
end
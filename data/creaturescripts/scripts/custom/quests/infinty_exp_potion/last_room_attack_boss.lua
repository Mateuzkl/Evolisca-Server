local vocationPositions = {
    [1] = {x = 2178, y = 2575, z = 5},  -- Sorcerer
    [2] = {x = 2179, y = 2576, z = 5}, -- Druid
    [3] = {x = 2180, y = 2575, z = 5}, -- Paladin
    [4] = {x = 2179, y = 2574, z = 5} -- Knight
}

local function areAllVocationsOnTiles()
    local found = {}
    for vocId, pos in pairs(vocationPositions) do
        local creature = getTopCreature(pos).uid
        if isPlayer(creature) and getBaseVocation(creature) == vocId then
            found[vocId] = true
        end
    end

    for i = 1, 4 do
        if not found[i] then
            return false
        end
    end
    return true
end

function onStatsChange(cid, attacker, type, combat, value)
    if isMonster(cid) and getCreatureName(cid):lower() == "hellmane" then -- change "bossname"
        if type == STATSCHANGE_HEALTHLOSS and combat > COMBAT_NONE then
            if not areAllVocationsOnTiles() then
                return false
            end
        end
    end
    return true
end

-- Area shapes
local area1 = {
    {0, 0, 1, 0, 0},
    {0, 1, 1, 1, 0},
    {1, 1, 1, 1, 1},
    {0, 1, 1, 1, 0},
    {0, 0, 1, 0, 0}
}

local area2 = {
    {1, 0, 0, 0, 1},
    {0, 1, 0, 1, 0},
    {0, 0, 1, 0, 0},
    {0, 1, 0, 1, 0},
    {1, 0, 0, 0, 1}
}

-- Show red squares and collect tile positions
function showAreaEffect(cid, chosenArea)
    local casterPos = getCreaturePosition(cid)
    if not casterPos then return {} end

    local redTiles = {}

    for y = 1, #chosenArea do
        for x = 1, #chosenArea[y] do
            if chosenArea[y][x] == 1 then
                local pos = {
                    x = casterPos.x + (x - math.ceil(#chosenArea[y] / 2)),
                    y = casterPos.y + (y - math.ceil(#chosenArea / 2)),
                    z = casterPos.z
                }
                doSendMagicEffect(pos, 56)
                table.insert(redTiles, pos)
            end
        end
    end

    return redTiles
end

-- Damage players only if they're standing on exact red tile, and not in PZ
function applyDelayedDamage(cid, redTiles)
    if not isCreature(cid) then return end

    local hitPlayers = {}

    for _, pos in ipairs(redTiles) do
        if not getTileInfo(pos).protection then
            local spectators = getSpectators(pos, 0, 0, false)
            if spectators then
                for _, pid in ipairs(spectators) do
                    if isPlayer(pid) and not hitPlayers[pid] then
                        local pPos = getCreaturePosition(pid)
                        if pPos.x == pos.x and pPos.y == pos.y and pPos.z == pos.z then
                            hitPlayers[pid] = true
                            local hp = getCreatureHealth(pid)
                        if hp and hp > 1 then
                            doCreatureAddHealth(pid, -hp)
                        end
                           -- doTargetCombatHealth(cid, pid, COMBAT_PHYSICALDAMAGE, -200000, -450000, CONST_ME_FIREAREA)
                        end
                    end
                end
            end
        end
    end
end

-- Entry point
function onCastSpell(cid, var)
    local useArea1 = math.random(1, 2) == 1
    local chosenArea = useArea1 and area1 or area2

    local redTiles = showAreaEffect(cid, chosenArea)
    addEvent(applyDelayedDamage, 1500, cid, redTiles)

    return true
end

local playerPosition =
{
    {x = 222, y = 1073, z = 7},
    {x = 232, y = 1073, z = 7},
    {x = 222, y = 1079, z = 7},
    {x = 232, y = 1079, z = 7}
}

function onStatsChange(cid, attacker, type, combat, value)
    if type == STATSCHANGE_HEALTHLOSS then
        local players_to_enter = {}
        local player = nil
        for i = 1, 4 do
            player = getTopCreature(playerPosition[i])
            if (player and isPlayer(player.uid)) then
                table.insert(players_to_enter, player.uid)
            end
        end
        if (#players_to_enter < 4) then
            return false
        end
    end
    return true
end

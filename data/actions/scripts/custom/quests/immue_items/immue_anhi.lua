local playerPosition =
{
    {x = 398, y = 1284, z = 7},
    {x = 398, y = 1285, z = 7},
    {x = 398, y = 1286, z = 7},
    {x = 398, y = 1287, z = 7}
}

local newPosition =
{
    {x = 334, y = 1299, z = 5},
    {x = 333, y = 1299, z = 5},
    {x = 332, y = 1299, z = 5},
    {x = 331, y = 1299, z = 5}
}

local monsterPosition =
{
    {x = 335, y = 1299, z = 5},
    {x = 336, y = 1299, z = 5},
    {x = 331, y = 1297, z = 5},
    {x = 332, y = 1297, z = 5},
    {x = 333, y = 1297, z = 5},
    {x = 334, y = 1297, z = 5},
    {x = 331, y = 1301, z = 5},
    {x = 332, y = 1301, z = 5},
    {x = 333, y = 1301, z = 5},
    {x = 334, y = 1301, z = 5}
}

local test = false
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(test) then print('test') end
    local players_inside = false
    local monsters_inside = {}
    local specs = getSpectators({x = 333, y = 1299, z = 5}, 7, 7, false)
    if(specs ~= nil) then
        for _, pid in ipairs(specs) do
            if(isPlayer(pid)) then
                players_inside = true
                break
            elseif(isMonster(pid)) then
                table.insert(monsters_inside, pid)
            end
        end
    end
    if(players_inside) then
        doPlayerSendTextMessage(cid, 22, "Sorry, but someone is already doing the quest. You must wait till they will finish.")
        return false
    end
    if(#monsters_inside > 0 and not players_inside) then --cleaning area
        for _, pid in ipairs(monsters_inside) do
            doRemoveCreature(pid)
            if(test) then print('cleaning mob') end
        end
    end
    --cleaned, can rush.
    if(test) then print('made player array') end
    local players_to_enter = {}
    local player = nil
    for i = 1, 4 do
        player = getTopCreature(playerPosition[i])
        if(player and isPlayer(player.uid)) then
            table.insert(players_to_enter, player.uid)
            if(test) then print('adding player') end
        end
    end

    if(#players_to_enter >= 2) then
        if(test) then print('we got players') end
        local iterator = 1
        for _, pid in ipairs(players_to_enter) do
            if(isPlayer(pid)) then
                doTeleportThing(pid, newPosition[iterator], false)
                doSendMagicEffect(newPosition[iterator], CONST_ME_TELEPORT)
                iterator = iterator + 1
                if(test) then print('tping player') end
            end
        end
    else
         doPlayerSendTextMessage(cid,19,"Sorry,now "..table.getn(players_to_enter).." players try to enter quest, you require at least +2 players to participate in this quest.")
        return false
    end

    for i = 1, 10 do
        local monster = doCreateMonster("Fire Elemental", monsterPosition[i])
        if(monster and monster > 0) then
            if(test) then print('made mob') end
            doCreatureSetStorage(monster, PlayerStorageKeys.ghastly_dragon_hunter_power, 2)
        end
    end

    if(item.itemid == 1945) then    
        doTransformItem(item.uid, item.itemid+1)
    elseif(item.itemid == 1946) then
        doTransformItem(item.uid, item.itemid-1)
    end     

    --end of script
    return true
end

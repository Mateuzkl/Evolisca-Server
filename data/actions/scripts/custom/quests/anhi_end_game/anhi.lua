local playerPosition =
{
    {x = 595, y = 969, z = 8},
    {x = 594, y = 969, z = 8},
    {x = 593, y = 969, z = 8},
    {x = 592, y = 969, z = 8}
}

local newPosition =
{
    {x = 556, y = 957, z = 8},
    {x = 555, y = 957, z = 8},
    {x = 554, y = 957, z = 8},
    {x = 553, y = 957, z = 8}
}

local demonPosition =
{
    {x = 554, y = 955, z = 8},
    {x = 556, y = 955, z = 8},
    {x = 558, y = 955, z = 8},
    {x = 560, y = 955, z = 8},
    {x = 562, y = 955, z = 8},
    {x = 557, y = 957, z = 8},
    {x = 558, y = 957, z = 8},
    {x = 559, y = 957, z = 8},
    {x = 560, y = 957, z = 8},
    {x = 561, y = 957, z = 8},
    {x = 562, y = 957, z = 8},
    {x = 563, y = 957, z = 8},
    {x = 554, y = 959, z = 8},
    {x = 556, y = 959, z = 8},
    {x = 558, y = 959, z = 8},
    {x = 560, y = 959, z = 8},
    {x = 562, y = 959, z = 8}
}

local test = false
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(test) then print('test') end
    local players_inside = false
    local monsters_inside = {}
    local specs = getSpectators({x = 558, y = 957, z = 8}, 15, 15, false)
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

    if(#players_to_enter >= 1) then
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
         doPlayerSendTextMessage(cid,19,"Sorry,now "..table.getn(players_to_enter).." players try to enter quest you need 4 players to do this quest.")
        return false
    end

    for i = 1, 17 do
        local monster = doCreateMonster("The Archer", demonPosition[i])
        if(monster and monster > 0) then
            if(test) then print('made mob') end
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

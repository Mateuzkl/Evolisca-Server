local playerPosition =
{
    {x = 811, y = 572, z = 11},
    {x = 811, y = 571, z = 11},
    {x = 811, y = 570, z = 11},
    {x = 811, y = 569, z = 11}
}

local newPosition =
{
    {x = 856, y = 566, z = 10},
    {x = 856, y = 565, z = 10},
    {x = 856, y = 564, z = 10},
    {x = 856, y = 563, z = 10}
}

local demonPosition =
{
    {x = 854, y = 564, z = 10},
    {x = 854, y = 566, z = 10},
    {x = 858, y = 563, z = 10},
    {x = 858, y = 565, z = 10},
    {x = 856, y = 567, z = 10},
    {x = 856, y = 568, z = 10},
    {x = 856, y = 561, z = 10},
    {x = 855, y = 561, z = 10}
}

local test = false
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(test) then print('test') end
    local players_inside = false
    local monsters_inside = {}
    local specs = getSpectators({x = 856, y = 565, z = 10}, 11, 11, false)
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

    for i = 1, 8 do
        local monster = doCreateMonster("Hunter", demonPosition[i])
        if(monster and monster > 0) then
            if(test) then print('made mob') end
            setCreatureMaxHealth(monster, 120000)
            doCreatureAddHealth(monster, 120000)
            doCreatureSetStorage(monster, PlayerStorageKeys.ghastly_dragon_hunter_power, 50)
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

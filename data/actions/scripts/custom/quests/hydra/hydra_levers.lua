local playerPosition =
{
    {x = 1231, y = 797, z = 9},
    {x = 1232, y = 797, z = 9},
    {x = 1233, y = 797, z = 9},
    {x = 1234, y = 797, z = 9}
}

local newPosition =
{
    {x = 1271, y = 809, z = 10},
    {x = 1270, y = 809, z = 10},
    {x = 1269, y = 809, z = 10},
    {x = 1268, y = 809, z = 10}
}

local demonPosition =
{
    {x = 1270, y = 807, z = 10},
    {x = 1268, y = 807, z = 10},
    {x = 1271, y = 811, z = 10},
    {x = 1269, y = 811, z = 10},
    {x = 1272, y = 809, z = 10},
    {x = 1273, y = 809, z = 10},
    {x = 1274, y = 809, z = 10}
}

local test = false
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(test) then print('test') end
    local players_inside = false
    local monsters_inside = {}
    local specs = getSpectators({x = 1279, y = 809, z = 10}, 14, 14, false)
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

    for i = 1, 7 do
        local monster = doCreateMonster("Hunter", demonPosition[i])
        if(monster and monster > 0) then
            if(test) then print('made mob') end
            setCreatureMaxHealth(monster, 35000)
            doCreatureAddHealth(monster, 35000)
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

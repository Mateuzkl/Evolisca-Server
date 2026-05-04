local playerPosition =
{
    {x = 664, y = 921, z = 8},
    {x = 663, y = 921, z = 8},
    {x = 662, y = 921, z = 8},
    {x = 661, y = 921, z = 8}
}

local newPosition =
{
    {x = 672, y = 927, z = 9},
    {x = 671, y = 927, z = 9},
    {x = 670, y = 927, z = 9},
    {x = 669, y = 927, z = 9}
}

local demonPosition =
{
    {x = 672, y = 925, z = 9},
    {x = 670, y = 925, z = 9},
    {x = 671, y = 929, z = 9},
    {x = 669, y = 929, z = 9},
    {x = 667, y = 927, z = 9},
    {x = 673, y = 927, z = 9},
    {x = 674, y = 927, z = 9}
}

local test = false
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(test) then print('test') end
    local players_inside = false
    local monsters_inside = {}
    local specs = getSpectators({x = 671, y = 927, z = 9}, 15, 15, false)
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
        local monster = doCreateMonster("Dragon", demonPosition[i])
        if(monster and monster > 0) then
            if(test) then print('made mob') end
            setCreatureMaxHealth(monster, 15000)
            doCreatureAddHealth(monster, 15000)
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

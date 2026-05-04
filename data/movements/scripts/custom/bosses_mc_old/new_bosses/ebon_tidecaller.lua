local teleportPosition = {x = 5929, y = 3309, z = 7} 
local areaPosition = {from = {x = 727, y = 585, z = 11}, to = {x = 749, y = 605, z = 11}}
function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

     local specs = getSpectators({x = 5931, y = 3295, z = 7}, 20, 20)
     local teleport = true
     if specs ~= nil then
        for _, pid in ipairs(specs) do
            if isMonster(pid) and getCreatureName(pid) == "Ebon Tidecaller" then
                teleport = false
                break
            end
        end
    end

    local playerIp = getPlayerIp(cid)
    local playerPos = getThingPosition(cid)
    
    if not canPlayerEnterBossRoom(cid, teleportPosition.x, playerIp) then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Someone with the same IP is already in the area.")
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return false
    end

    if getPlayerLevel(cid) >= 4500 then 
        if canPayStar(cid, 200) then
           addInListIp(cid, "ebon tidecaller", playerIp, teleportPosition.x)

            enterBossCheck(cid, 200)
            doTeleportThing(cid, fromPosition)
            return true
            --doPayStar(cid, 20)
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"Your level not in the range of this boss, to enter you have to pay 200 star coins.")
            doTeleportThing(cid, fromPosition)
            doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return true 
        end             
    end

    --[[ if(teleport) then
       doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Sorry, the Infectanus Boss is not alive at this moment. Please check the spawn time and come back later.")
       doTeleportThing(cid, fromPosition, false)
       return false
   else]]--
   doTeleportThing(cid, teleportPosition)
   doSendMagicEffect(teleportPosition, CONST_ME_TELEPORT)
--end
           addInListIp(cid, "ebon tidecaller", playerIp, teleportPosition.x)

return true
end
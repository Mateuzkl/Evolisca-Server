local teleportPosition = {x = 2700, y = 1216, z = 13} 
local areaPosition = {from = {x = 2680, y = 1208, z = 13}, to = {x = 2717, y = 1237, z = 13}}
function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

     local specs = getSpectators({x = 2698, y = 1222, z = 13}, 17, 17)
     local teleport = true
     if specs ~= nil then
        for _, pid in ipairs(specs) do
            if isMonster(pid) and getCreatureName(pid) == "Cerberus" then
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

    if getPlayerLevel(cid) >= 1200 then 
        if canPayStar(cid, 40) then
           addInListIp(cid, "cerberus", playerIp, teleportPosition.x)

            enterBossCheck(cid, 40)
            doTeleportThing(cid, fromPosition)
            return true
            --doPayStar(cid, 20)
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"Your level not in the range of this boss, to enter you have to pay 40 star coins.")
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
           addInListIp(cid, "cerberus", playerIp, teleportPosition.x)

return true
end
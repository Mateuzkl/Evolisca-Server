local teleportPosition = {x = 5819, y = 3195, z = 9} 
local areaPosition = {from = {x = 5802, y = 3183, z = 9}, to = {x = 5852, y = 3229, z = 9}}
function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

     local specs = getSpectators({x = 5826, y = 3208, z = 9}, 17, 17)
     local teleport = true
     if specs ~= nil then
        for _, pid in ipairs(specs) do
            if isMonster(pid) and getCreatureName(pid) == "Nyx" then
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

    if getPlayerLevel(cid) >= 4000 then 
        if canPayStar(cid, 150) then
           addInListIp(cid, "nyx", playerIp, teleportPosition.x)

            enterBossCheck(cid, 150)
            doTeleportThing(cid, fromPosition)
            return true
            --doPayStar(cid, 20)
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"Your level not in the range of this boss, to enter you have to pay 150 star coins.")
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
           addInListIp(cid, "nyx", playerIp, teleportPosition.x)

return true
end
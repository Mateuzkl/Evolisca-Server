local teleportPosition = {x = 2185, y = 560, z = 8} 
local areaPosition = {from = {x = 2166, y = 547, z = 8}, to = {x = 2207, y = 574, z = 8}}
function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

     local specs = getSpectators({x = 2185, y = 559, z = 8}, 17, 17)
     local teleport = true
     if specs ~= nil then
        for _, pid in ipairs(specs) do
            if isMonster(pid) and getCreatureName(pid) == "Frostbite" then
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

    if getPlayerLevel(cid) >= 2500 then 
        if canPayStar(cid, 100) then
           addInListIp(cid, "frostbite", playerIp, teleportPosition.x)

            enterBossCheck(cid, 100)
            doTeleportThing(cid, fromPosition)
            return true
            --doPayStar(cid, 20)
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"Your level not in the range of this boss, to enter you have to pay 100 star coins.")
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
           addInListIp(cid, "frostbite", playerIp, teleportPosition.x)

return true
end
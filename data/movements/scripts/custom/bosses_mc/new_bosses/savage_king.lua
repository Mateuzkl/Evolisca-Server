local teleportPosition = {x = 1550, y = 3038, z = 7} 
local areaPosition = {from = {x = 1538, y = 3033, z = 7}, to = {x = 1563, y = 3053, z = 7}}
local enteredIPs = {}

local function isInArea(pos, area)
    return pos.x >= area.from.x and pos.x <= area.to.x and
           pos.y >= area.from.y and pos.y <= area.to.y and
           pos.z == area.from.z
end

local function updateIPsInethSavageKingArea()
    local playersInArea = getPlayersOnline()
    local currentIPs = {}

    for _, pid in ipairs(playersInArea) do
        local pos = getThingPosition(pid)
        if isInArea(pos, areaPosition) then
            local playerIp = getPlayerIp(pid)
            currentIPs[playerIp] = true
        end
    end

    return currentIPs
end

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return true
    end

     local specs = getSpectators({x = 1551, y = 3042, z = 7}, 15, 15)
     local teleport = true
     if specs ~= nil then
        for _, pid in ipairs(specs) do
            if isMonster(pid) and getCreatureName(pid) == "Savage King" then
                teleport = false
                break
            end
        end
    end

    local playerIp = getPlayerIp(cid)
    local playerPos = getThingPosition(cid)

    enteredIPs = updateIPsInethSavageKingArea()

    if enteredIPs[playerIp] then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Someone with the same IP is already in the area.")
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return false
    end

    if getPlayerLevel(cid) >= 2000 then 
         if canPayStar(cid, 60) then
        doPayStar(cid, 60)
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"Your level not in the range of this boss, to enter you have to pay 60 star coins.")
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return true 
    end             
     end

    --[[ if(teleport) then
       doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Sorry, the Blaze Boss is not alive at this moment. Please check the spawn time and come back later.")
       doTeleportThing(cid, fromPosition, false)
       return false
   else]]--
    doTeleportThing(cid, teleportPosition)
    doSendMagicEffect(teleportPosition, CONST_ME_TELEPORT)
--end

    return true
end

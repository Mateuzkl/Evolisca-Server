local areaPosition = {from = {x = 601, y = 1042, z = 7}, to = {x = 738, y = 1172, z = 7}}
local enteredIPs = {}

local function isInArea(pos, area)
    return pos.x >= area.from.x and pos.x <= area.to.x and
           pos.y >= area.from.y and pos.y <= area.to.y and
           pos.z == area.from.z
end

local function updateIPsInArea()
    local playersInArea = getPlayersOnline()
    local ipCounts = {}

    for _, pid in ipairs(playersInArea) do
        local pos = getThingPosition(pid)
        if isInArea(pos, areaPosition) then
            local playerIp = getPlayerIp(pid)
            if ipCounts[playerIp] then
                ipCounts[playerIp] = ipCounts[playerIp] + 1
            else
                ipCounts[playerIp] = 1
            end
        end
    end

    return ipCounts
end

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then
        return false
    end
    
    if getPlayerLevel(cid) < 2500 then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "The required level to enter here is 2500."), doTeleportThing(cid, fromPosition, true)
    end

    if getCreatureStorage(cid, PlayerStorageKeys.xhioylong_mission) < 11 then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must complete Xhioylong's task first before you can enter here."), doTeleportThing(cid, fromPosition, true)
    end

    local playerIp = getPlayerIp(cid)
    local playerPos = getThingPosition(cid)

    enteredIPs = updateIPsInArea()

    if enteredIPs[playerIp] and enteredIPs[playerIp] >= 2 then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "There are already two players with your IP in the area.")
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return false
    end

    doTeleportThing(cid, {x = 699, y = 1140, z = 7})
    doSendMagicEffect(getPlayerPosition(cid), 10)
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been teleported to the Dimensional Portal.")

    return true
end
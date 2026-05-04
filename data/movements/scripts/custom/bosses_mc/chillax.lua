local teleportPosition = {x = 1739, y = 3139, z = 7} 
local areaPosition = {from = {x = 1706, y = 3100, z = 7}, to = {x = 1761, y = 3144, z = 7}}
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
        return true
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

    doTeleportThing(cid, teleportPosition)
    doSendMagicEffect(teleportPosition, CONST_ME_TELEPORT)

    return true
end

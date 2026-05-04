local teleportPosition = {x = 293, y = 1227, z = 7} 
local areaPosition = {from = {x = 278, y = 1208, z = 7}, to = {x = 314, y = 1237, z = 7}}
local enteredIPs = {}

local function isInArea(pos, area)
    return pos.x >= area.from.x and pos.x <= area.to.x and
           pos.y >= area.from.y and pos.y <= area.to.y and
           pos.z == area.from.z
end

local function updateIPsInTyrnArea()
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
    if(not isPlayer(cid)) then
        return true
    end

if(getPlayerLevel(cid) < 1200) then
        doTeleportThing(cid, fromPosition)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough level, level required 1200.")
    doSendMagicEffect(position, CONST_ME_MAGIC_BLUE)
    return true
    end

if getStorage(GlobalStorageKeys.world_exp_parchment_storage) <= 0 then
    doTeleportThing(cid, fromPosition)
    return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry,You have to active global experience boost to can enter the boss.") 
  end 

if getPlayerStorageValue(cid, PlayerStorageKeys.pirate_hourly_boss) < 2 then
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to done with Diee first to can enter here.")
    doTeleportThing(cid, fromPosition)
    return true
end

  local specs = getSpectators({x = 295, y = 1221, z = 7}, 12, 12)
     local teleport = true
     if specs ~= nil then
        for _, pid in ipairs(specs) do
            if isMonster(pid) and getCreatureName(pid) == "Tyrn" then
                teleport = false
                break
            end
        end
    end

    local playerIp = getPlayerIp(cid)
    local playerPos = getThingPosition(cid)

    enteredIPs = updateIPsInTyrnArea()

    if enteredIPs[playerIp] then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Someone with the same IP is already in the area.")
        doTeleportThing(cid, fromPosition)
        doSendMagicEffect(fromPosition, CONST_ME_TELEPORT)
        return false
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
 
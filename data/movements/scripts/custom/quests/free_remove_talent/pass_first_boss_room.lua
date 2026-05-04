function onStepIn(cid, item, position, fromPosition)
    if(not isPlayer(cid)) then
        return false
    end
    local pos = {x = 17038, y = 16691, z = 4}
    local specs = getSpectators({x = 17031, y = 16692, z = 3}, 15, 15)
    local teleport = true
    if(specs ~= nil) then
        for _, pid in ipairs(specs) do
            if (isMonster(pid)) then
                teleport = false
                break
            end
        end
    end

        if not (teleport) then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first! ")
            doTeleportThing(cid, fromPosition, false)
            return true
        end


            doTeleportThing(cid, pos, false)
            doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)


        return true
    end

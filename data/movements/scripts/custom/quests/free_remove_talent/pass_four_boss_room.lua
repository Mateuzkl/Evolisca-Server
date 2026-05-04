function onStepIn(cid, item, position, fromPosition)
    if(not isPlayer(cid)) then
        return false
    end
    local pos = {x = 17032, y = 16697, z = 10}
    local specs = getSpectators({x = 17032, y = 16689, z = 9}, 11, 11)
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

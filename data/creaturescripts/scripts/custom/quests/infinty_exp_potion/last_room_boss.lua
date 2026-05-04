local config = {
    bossName = "Hellmane", -- boss name
    teleportPosition = {x = 2176, y = 2572, z = 5},
    teleportTo = {x = 2153, y = 2570, z = 5},
    teleportId = 1387,
    BOSS_SPAWNED_STORAGE = 17568,
    effect = CONST_ME_TELEPORT
}

local function RemoveTP(count, pos)
    if(count == 0) then
        if(getTileItemById(pos, 1387).uid > 0) then
            doRemoveItem(getTileItemById(pos, 1387).uid, 1)
            doSendMagicEffect(pos, CONST_ME_POFF)
            setGlobalStorageValue(config.BOSS_SPAWNED_STORAGE, -1)
        end
    else
        if(count > 10) then
            doSendAnimatedText(pos, tostring(count), COLOR_LIGHTGREEN)
        else
            doSendAnimatedText(pos, tostring(count), COLOR_DARKRED)
        end
        
        if (count == 10) then
            doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
            doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
        end
        addEvent(RemoveTP, 1000, count-1, pos)
    end
end



function onDeath(cid, corpse, deathList)
    if not isMonster(cid) then
        return true
    end

    local name = getCreatureName(cid)
    if name:lower() ~= config.bossName:lower() then
        return true
    end

local specs = getSpectators(thingPos(cid), 10, 10)
	for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			doPlayerSendTextMessage(pid, MESSAGE_STATUS_WARNING, "Now you can enter the teleport and enjoy your reward. Congratulations!")
		end
	end
	

        local tp = doCreateTeleport(config.teleportId, config.teleportTo, config.teleportPosition)
        if tp then
            doSendMagicEffect(config.teleportPosition, config.effect)
        end
        

        addEvent(RemoveTP, 1000, 60, config.teleportPosition)

    return true
end

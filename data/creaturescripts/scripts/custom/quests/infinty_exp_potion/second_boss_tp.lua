local config = {
    bossName = "Scarlok", -- boss name
    delay = 2000, -- 2 seconds
    teleportPosition = {x = 2308, y = 2519, z = 6},
    teleportTo = {x = 2128, y = 2499, z = 3},
    teleportId = 1387,
    effect = CONST_ME_TELEPORT
}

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
			doPlayerSendTextMessage(pid, MESSAGE_STATUS_WARNING, "The teleport will come on in 2 seconds but take care the next not easy!")
		end
	end
	

    addEvent(function()
        local tp = doCreateTeleport(config.teleportId, config.teleportTo, config.teleportPosition)
        if tp then
            doSendMagicEffect(config.teleportPosition, config.effect)
        end
    end, config.delay)

    return true
end

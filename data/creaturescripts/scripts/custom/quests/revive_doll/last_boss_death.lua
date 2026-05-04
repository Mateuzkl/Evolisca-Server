local config = {
    bossName = "Strong Glooth Horror",
    teleportTo = {x = 16423, y = 16463, z = 7}
}

function onDeath(cid, corpse, deathList)
    if not isMonster(cid) then return true end
    if getCreatureName(cid):lower() ~= config.bossName:lower() then return true end
    local specs = getSpectators({x = 16637, y = 16484, z = 7}, 25, 25, false)
    if specs then
        for _, pid in ipairs(specs) do
            if isPlayer(pid) then
                doPlayerSendTextMessage(pid, MESSAGE_STATUS_WARNING,
                    "Congratulations! You have completed all the missions. You can now claim your reward and enjoy it!")
                doTeleportThing(pid, config.teleportTo, false)
            end
        end
    end

    return true
end

function onDeath(cid, corpse, deathList)
    if not isPlayer(cid) then return true end

    local arenaAreas = {
        {
            from = {x = 2220, y = 2504, z = 6}, to = {x = 2239, y = 2514, z = 6},
            reward = {itemId = 6527, amount = 10},
            broadcast = "A fierce duel just ended in Arena A!"
        },
        {
            from = {x = 5000, y = 5000, z = 7}, to = {x = 5010, y = 5010, z = 7},
            reward = {itemId = 2152, amount = 5},
            broadcast = "Someone claimed victory in Arena B!"
        },
        {
            from = {x = 6000, y = 6000, z = 6}, to = {x = 6010, y = 6010, z = 6},
            reward = {itemId = 2160, amount = 1},
            broadcast = "Blood was spilled in Arena C!"
        }
    }

    local function getArenaConfig(pos)
        for _, arena in ipairs(arenaAreas) do
            local fromPos, toPos = arena.from, arena.to
            if pos.x >= fromPos.x and pos.x <= toPos.x
               and pos.y >= fromPos.y and pos.y <= toPos.y
               and pos.z == fromPos.z then
                return arena
            end
        end
        return nil
    end

    local arena = getArenaConfig(getCreaturePosition(cid))
    if not arena then return true end

    local killer = deathList and deathList[1]
    if not killer or not isPlayer(killer) then return true end

   --[[ if getPlayerIp(killer) == getPlayerIp(cid) then
        doPlayerSendTextMessage(killer, MESSAGE_STATUS_CONSOLE_RED, "You cannot gain rewards for killing a player with the same IP.")
        return true
    end]]

    local itemId = arena.reward.itemId
    local quantity = arena.reward.amount
    local playerName = getPlayerName(killer)
    local success = false

    local backpack = getPlayerSlotItem(killer, CONST_SLOT_BACKPACK)
    if backpack and backpack.uid > 0 and isContainer(backpack.uid) and getContainerSlotsFree(backpack.uid) > 0 then
        local added = doAddContainerItem(backpack.uid, itemId, quantity)
        if added and added > 0 then
            doPlayerSendTextMessage(killer, MESSAGE_EVENT_ADVANCE, "You received " .. quantity .. " of item ID " .. itemId .. " in your backpack!")
            success = true
        end
    end

    if not success then
        local parcel = doCreateItemEx(2595, 1)
        if parcel then
                doAddContainerItem(parcel, itemId, quantity)
                doPlayerSendMailByName(playerName, parcel, getTownId(killer))
                doPlayerSendTextMessage(killer, MESSAGE_EVENT_ADVANCE, "Your backpack was full. The reward was sent to your depot.")
        else
            doPlayerSendTextMessage(killer, MESSAGE_STATUS_CONSOLE_RED, "Failed to create parcel.")
        end
    end

    -- Broadcast
    if arena.broadcast then
        broadcastMessage(arena.broadcast, MESSAGE_EVENT_ADVANCE)
    end

    return true
end
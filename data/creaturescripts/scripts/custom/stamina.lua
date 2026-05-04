function onThink(cid)
    if isPlayer(cid) then
        local currentStamina = getPlayerStamina(cid)
        local maxStamina = 2520
        if currentStamina == maxStamina then
            return true
        end
        local newStamina = math.min(currentStamina + 1, maxStamina)
        if isInRange(getPlayerPosition(cid), {x = 251, y = 1408, z = 6}, {x = 1629, y = 1569, z = 6}) then
            doPlayerSetStorageValue(cid, PlayerStorageKeys.training_stamina, getPlayerStorageValue(cid, PlayerStorageKeys.training_stamina) + 1)
            if getPlayerStorageValue(cid, PlayerStorageKeys.training_stamina) >= 40 then
                doPlayerSetStamina(cid, newStamina)
                doPlayerAddExperience(cid, 1)
                doPlayerAddExperience(cid, -1)
                doPlayerSetStorageValue(cid, PlayerStorageKeys.training_stamina, 0)
            end
        else
            doPlayerSetStorageValue(cid, PlayerStorageKeys.training_stamina, 0)
        end
    end
    return true
end

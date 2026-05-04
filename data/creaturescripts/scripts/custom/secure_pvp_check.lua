local storage = PlayerStorageKeys.safe_pvp

function onCombat(cid, target)
    if isPlayer(cid) and isPlayer(target) then
        if getSecureMode(cid) == 0 then
            return false
        elseif getSecureMode(cid) == 1 then
            -- safe pvp mode
            if getCreatureSkull(cid, target) == 0 and getPlayerStorageValue(cid, storage) == 1 then
                return false
            end
            return true
        end
    end
    return true
end

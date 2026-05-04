function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = PlayerStorageKeys.manarunes_exhaustion
    local time = 0.8
    local lvl = getPlayerLevel(cid)
    local mlvl = getPlayerMagLevel(cid)
    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5

    if exhaustion.check(cid, storage) then
        return doPlayerSendCancel(cid, "You are exhausted.")
    end

    if isPlayer(cid) and isPlayer(itemEx.uid) then
            if not getPlayerVocation(cid) == 1 or not getPlayerVocation(cid) == 2 or not getPlayerVocation(cid) == 5 or not getPlayerVocation(cid) == 6 then
                 return true , doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Druid and sorcerer Only can use this runes.")
             end
                doPlayerAddMana(itemEx.uid, math.random(200 + min, 267 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
    end
    return true
end

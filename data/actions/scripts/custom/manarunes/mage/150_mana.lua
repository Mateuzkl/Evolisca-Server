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
        if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 then
        if getPlayerLevel(cid) >= 1 and getPlayerLevel(cid) <= 149 then -- 1 to 149
            doPlayerAddMana(itemEx.uid, math.random(100 + min, 167 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
        elseif getPlayerLevel(cid) >= 150 and getPlayerLevel(cid) <= 699 then -- 150 to 699
            doPlayerAddMana(itemEx.uid, math.random(234 + min, 334 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
        elseif getPlayerLevel(cid) >= 600 and getPlayerLevel(cid) <= 999 then   -- 700 to 999
            doPlayerAddMana(itemEx.uid, math.random(334 + min, 534 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
        elseif getPlayerLevel(cid) >= 1000 and getPlayerLevel(cid) <= 1499 then   -- 1000 to 1499
            doPlayerAddMana(itemEx.uid, math.random(534 + min, 667 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
        elseif getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then -- 1500 to 1999
            doPlayerAddMana(itemEx.uid, math.random(667 + min, 800 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then -- 2000 to 2499
            doPlayerAddMana(itemEx.uid, math.random(834 + min, 1000 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
        elseif getPlayerLevel(cid) >= 2500 then -- 2500+
            doPlayerAddMana(itemEx.uid, math.random(1043 + min, 1250 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
             doRemoveItem(item.uid,1)
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "knigh Only can use this runes.")
        end

    end
    return true
end

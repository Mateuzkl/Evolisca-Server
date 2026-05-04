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
        if getPlayerLevel(cid) < 1500 then
            return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Only players more than level 1500 can use this manarune.")
        end
        if getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then   -- 1500 to 1999
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(4500 + min, 4800 + max)) -- sorcerer
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA V", 35)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(4950 + min, 5250 + max)) -- druid
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA V", 30)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(3450 + min, 3750 + max)) -- paladin
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA V", TEXTCOLOR_ORANGE)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(1500 + min, 1800 + max)) -- knight
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA V", TEXTCOLOR_RED)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then   -- 2000 to 2499
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(5625 + min, 6003 + max)) -- sorcerer
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VI", 35)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(6188 + min, 6566 + max)) -- druid
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VI", 30)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(4316 + min, 4689 + max)) -- paladin
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VI", TEXTCOLOR_ORANGE)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(1877 + min, 2250 + max)) -- knight
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VI", TEXTCOLOR_RED)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 2500 then   -- 2500+
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(7032 + min, 7503 + max)) -- sorcerer
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VII", 35)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(7736 + min, 8208 + max)) -- druid
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VII", 30)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(5396 + min, 5862 + max)) -- paladin
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VII", TEXTCOLOR_ORANGE)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(2348 + min, 2813 + max)) -- knight
                doSendAnimatedText(getPlayerPosition(cid), "SuMANA VII", TEXTCOLOR_RED)
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end    
        end
    end
    return true
end

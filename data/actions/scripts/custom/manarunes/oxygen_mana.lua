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
        if getPlayerLevel(cid) >= 1 and getPlayerLevel(cid) <= 149 then -- 1 to 149
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(300 + min, 400 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(400 + min, 500 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(200 + min, 300 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(150 + min, 250 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 150 and getPlayerLevel(cid) <= 699 then -- 150 to 699
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(1100 + min, 1300 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(1300 + min, 1500 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(800 + min, 1000 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(350 + min, 500 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 700 and getPlayerLevel(cid) <= 999 then   -- 700 to 999
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(1500 + min, 1700 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(1800 + min, 2000 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(1300 + min, 1500 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(500 + min, 800 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 1000 and getPlayerLevel(cid) <= 1499 then   -- 1000 to 1499
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(2500 + min, 2700 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(2800 + min, 3000 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(1800 + min, 2000 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(800 + min, 1000 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then   -- 1500 to 1999
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(3000 + min, 3200 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(3300 + min, 3500 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(2300 + min, 2500 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(1000 + min, 1200 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then   -- 2000 to 2499
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(3750 + min, 4002 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(4125 + min, 4377 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(2877 + min, 3126 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(1251 + min, 1500 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end  
        elseif getPlayerLevel(cid) >= 2500 then   -- 2500+
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(itemEx.uid, math.random(4688 + min, 5002 + max)) -- sorcerer
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(itemEx.uid, math.random(5157 + min, 5472 + max)) -- druid
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(itemEx.uid, math.random(3597 + min, 3908 + max)) -- paladin
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(itemEx.uid, math.random(1565 + min, 1875 + max)) -- knight
                doSendMagicEffect(getPlayerPosition(itemEx.uid), CONST_ME_MAGIC_GREEN)
                exhaustion.set(cid, storage, time)
            end      
        end
    end
    return true
end

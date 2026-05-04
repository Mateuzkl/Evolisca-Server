function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = PlayerStorageKeys.manarunes_exhaustion
    local time = 0.8
    local lvl = getPlayerLevel(cid)
    local mlvl = getPlayerMagLevel(cid)
    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5
    local mana_increase = getPlayerManaRuneIncrease(cid)*30

    if exhaustion.check(cid, storage) then
        return doPlayerSendCancel(cid, "You are exhausted.")
    end

    if isPlayer(cid) then
        if getPlayerLevel(cid) >= 1 and getPlayerLevel(cid) <= 149 then -- 1 to 149
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(267 + min + mana_increase, 340 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(267 + min + mana_increase, 340 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(134 + min + mana_increase, 200 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(100 + min + mana_increase, 167 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 150 and getPlayerLevel(cid) <= 599 then -- 150 to 699
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(867 + min + mana_increase, 1000 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(867 + min + mana_increase, 1000 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(534 + min + mana_increase, 667 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(234 + min + mana_increase, 334 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 600 and getPlayerLevel(cid) <= 999 then   -- 700 to 999
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(1200 + min + mana_increase, 1334 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(1200 + min + mana_increase, 1334 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(867 + min + mana_increase, 1000 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(334 + min + mana_increase, 534 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1000 and getPlayerLevel(cid) <= 1499 then   -- 1000 to 1499
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(1667 + min + mana_increase, 1800 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(1867 + min + mana_increase, 2000 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(1200 + min + mana_increase, 1334 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(534 + min + mana_increase, 667 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then -- 1500 to 1999
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(2000 + min + mana_increase, 2134 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(2200 + min + mana_increase, 2334 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(1534 + min + mana_increase, 1667 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(667 + min + mana_increase, 800 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then -- 2000 to 2499
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(2500 + min + mana_increase, 2668 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(2750 + min + mana_increase, 2918 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(1918 + min + mana_increase, 2084 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(834 + min + mana_increase, 1000 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end 
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2500 then -- 2500+
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(3125 + min + mana_increase, 3335 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(3438 + min + mana_increase, 3648 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doPlayerAddMana(cid, math.random(2398 + min + mana_increase, 2605 + max + mana_increase)) -- paladin
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(1043 + min + mana_increase, 1250 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end        
        end
    end
    return true
end

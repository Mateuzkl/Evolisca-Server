function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = PlayerStorageKeys.manarunes_exhaustion
    local time = 0.8
    local lvl = getPlayerLevel(cid)
    local mlvl = getPlayerMagLevel(cid)
    local mana_increase = getPlayerManaRuneIncrease(cid)*30
    local healing_increase_precent = getPlayerHealingIncreasePrecent(cid)
    local consumablePerc = getPlayerStorageValue(cid, PlayerStorageKeys.consumable_spell) -- buff spell negative el pally
    local upgraded = getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_mana_rune)
    local leveingExtra = math.floor((lvl * 2) / 4) -- level extra healing 2500+
if isInArray({3, 7, 11}, getPlayerVocation(cid)) then
    if mlvl >= 50 then
        mlvl = 50 
    end
end

if isInArray({4, 8, 12}, getPlayerVocation(cid)) then
    if mlvl >= 15 then
        mlvl = 15 
    end
end

    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5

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
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(334 + min + mana_increase, 534 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1000 and getPlayerLevel(cid) <= 1499 then   -- 1000 to 1499
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(1867 + min + mana_increase, 2000 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(1867 + min + mana_increase, 2000 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(534 + min + mana_increase, 667 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then -- 1500 to 1999
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, math.random(2200 + min + mana_increase, 2350 + max + mana_increase)) -- sorcerer
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, math.random(2200 + min + mana_increase, 2350 + max + mana_increase)) -- druid
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, math.random(667 + min + mana_increase, 800 + max + mana_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then -- 2000 to 2499
        local sorcer = math.random(2800 + min + (mana_increase+upgraded+leveingExtra), 2950 + max + (mana_increase+upgraded+leveingExtra))
        local druid = math.random(2800 + min + (mana_increase+upgraded+leveingExtra), 2950 + max + (mana_increase+upgraded+leveingExtra))
        local ek = math.random(834 + min + (mana_increase+upgraded+leveingExtra), 1000 + max + (mana_increase+upgraded+leveingExtra))

            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, sorcer + ((sorcer*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, druid + ((druid*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, ek + ((ek*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end 
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2500 and getPlayerLevel(cid) <= 3499 then -- 2500+
                local sorcer = math.random(3500 + min + (mana_increase+upgraded+ leveingExtra), 3750 + max + (mana_increase+upgraded+leveingExtra))
                local druid = math.random(3500 + min + (mana_increase+upgraded+leveingExtra), 3750 + max + (mana_increase+upgraded+leveingExtra))
                local ek = math.random(1043 + min + (mana_increase+upgraded+leveingExtra),1250 + max  + (mana_increase+upgraded+leveingExtra))

            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                 doPlayerAddMana(cid, sorcer + ((sorcer*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                 doPlayerAddMana(cid, druid + ((druid*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                 doPlayerAddMana(cid, ek + ((ek*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end    
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 3500 and getPlayerLevel(cid) <= 4449 then -- 3500+
                local sorcer = math.random(4500 + min + (mana_increase+upgraded+ leveingExtra), 5000 + max + (mana_increase+upgraded+leveingExtra))
                local druid = math.random(4500 + min + (mana_increase+upgraded+leveingExtra), 5000 + max + (mana_increase+upgraded+leveingExtra))
                local ek = math.random(1543 + min + (mana_increase+upgraded+leveingExtra),1850 + max  + (mana_increase+upgraded+leveingExtra))

            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, sorcer + ((sorcer*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, druid + ((druid*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, ek + ((ek*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end 
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 4500 then -- 3500+
                local sorcer = math.random(5500 + min + (mana_increase+upgraded+ leveingExtra), 6000 + max + (mana_increase+upgraded+leveingExtra))
                local druid = math.random(5500 + min + (mana_increase+upgraded+leveingExtra), 6000 + max + (mana_increase+upgraded+leveingExtra))
                local ek = math.random(1943 + min + (mana_increase+upgraded+leveingExtra),2350 + max  + (mana_increase+upgraded+leveingExtra))
            if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 13 then
                doPlayerAddMana(cid, sorcer + ((sorcer*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 14 then
                doPlayerAddMana(cid, druid + ((druid*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doPlayerAddMana(cid, ek + ((ek*healing_increase_precent)/100)) -- Correct
                exhaustion.set(cid, storage, time)
            end     
        end
    end
    return true
end

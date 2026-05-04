function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = PlayerStorageKeys.manarunes_exhaustion
    local time = 0.8
    local lvl = getPlayerLevel(cid)
    local mlvl = getPlayerMagLevel(cid)
    local healing_increase = getPlayerHealingRuneIncrease(cid)*15
    local mana_increase = getPlayerManaRuneIncrease(cid)*30
    local upgraded = getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_mana_rune)
    local upgradedh = getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_healing_rune)
    local leveingExtra = math.floor((lvl * 2) / 4)
    local health_negitav = 0
    local consumablePerc = getPlayerStorageValue(cid, PlayerStorageKeys.consumable_spell)
    if isInArray({3, 7, 11}, getPlayerVocation(cid)) then
    if mlvl >= 50 then
        mlvl = 50 
    end
end
if consumablePerc > 0 then
    health_negitav = 0.30
else
    health_negitav = 1
end

    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5

    local paladin_min = (lvl*1.2 + mlvl*2)
    local paladin_max = (lvl*1.2 + mlvl*2)
    if exhaustion.check(cid, storage) then
        return doPlayerSendCancel(cid, "You are exhausted.")
    end

 if not isInArray({3, 7, 11}, getPlayerVocation(cid)) then
        return doPlayerSendCancel(cid, "Only paladin can use this rune.")
end
    if isPlayer(cid) then
        if getPlayerLevel(cid) >= 1 and getPlayerLevel(cid) <= 149 then -- 1 to 149
           if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*1.2) + healing_increase, (paladin_max*2) + healing_increase)) -- knight
                doPlayerAddMana(cid, math.random(134 + min + mana_increase, 200 + max + mana_increase))
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 150 and getPlayerLevel(cid) <= 599 then -- 150 to 699
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*1.5) + healing_increase, (paladin_max*2.5) + healing_increase)) -- knight
                doPlayerAddMana(cid, math.random(534 + min + mana_increase, 667 + max + mana_increase))
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 600 and getPlayerLevel(cid) <= 999 then   -- 700 to 999
           if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*2) + healing_increase, (paladin_max*3) + healing_increase)) -- knight
                doPlayerAddMana(cid, math.random(867 + min + mana_increase, 1000 + max + mana_increase))
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1000 and getPlayerLevel(cid) <= 1499 then   -- 1000 to 1499
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*2.8) + healing_increase, (paladin_max*4) + healing_increase)) -- knight
                doPlayerAddMana(cid, math.random(1200 + min + mana_increase, 1334 + max + mana_increase))
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then -- 1500 to 1999
           if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*3.5) + healing_increase, (paladin_max*4.5) + healing_increase)) -- knight
                doPlayerAddMana(cid, math.random(1534 + min + mana_increase, 1667 + max + mana_increase))
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then -- 2000 to 2499
           if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*4.0) + (healing_increase+upgradedh+leveingExtra), (paladin_max*4.5) + (healing_increase+upgradedh+leveingExtra))) -- knight
                doPlayerAddMana(cid, math.random(1918 + min + (mana_increase+upgraded+leveingExtra), 2084 + max + (mana_increase+upgraded+leveingExtra)))
                exhaustion.set(cid, storage, time)
            end 
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2500 and getPlayerLevel(cid) <= 3499 then  -- 2500+
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*4.2) + (healing_increase+upgradedh+leveingExtra), (paladin_max*5) + (healing_increase+upgradedh+leveingExtra))*health_negitav) -- knight
                doPlayerAddMana(cid, math.random(2000 + min + (mana_increase+upgraded+leveingExtra)*health_negitav, 2300 + max + (mana_increase+upgraded+leveingExtra)*health_negitav))
                exhaustion.set(cid, storage, time)
            end   
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 3500 and getPlayerLevel(cid) <= 4499 then -- 2500+
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*4.5) + (healing_increase+upgradedh+leveingExtra), (paladin_max*5) + (healing_increase+upgradedh+leveingExtra))*health_negitav) -- knight
                doPlayerAddMana(cid, math.random(2300 + min + (mana_increase+upgraded+leveingExtra)*health_negitav, 2700 + max + (mana_increase+upgraded+leveingExtra)*health_negitav))
                exhaustion.set(cid, storage, time)
            end   
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 4500 then -- 2500+
            if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 or getPlayerVocation(cid) == 15 then
                doCreatureAddHealth(cid, math.random((paladin_min*5) + (healing_increase+upgradedh+leveingExtra), (paladin_max*5.5) + (healing_increase+upgradedh+leveingExtra))*health_negitav) -- knight
                doPlayerAddMana(cid, math.random(2600 + min + (mana_increase+upgraded+leveingExtra)*health_negitav, 3100 + max + (mana_increase+upgraded+leveingExtra)*health_negitav))
                exhaustion.set(cid, storage, time)
            end  
        end
    end
    return true
end

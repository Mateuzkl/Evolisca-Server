function onUse(cid, item, fromPosition, itemEx, toPosition)
    local storage = PlayerStorageKeys.manarunes_exhaustion
    local time = 0.8
    local lvl = getPlayerLevel(cid)
    local mlvl = getPlayerMagLevel(cid)
    local min = (lvl / 4) + (mlvl * 4) * 1
    local max = (lvl / 4) + (mlvl * 5) * 1.5
    local healing_increase = getPlayerHealingRuneIncrease(cid)*30
    local upgraded = getPlayerStorageValue(cid, PlayerStorageKeys.upgraded_healing_rune)
	local leveingExtra = math.floor((lvl * 2) / 4)

if isInArray({4, 8, 12}, getPlayerVocation(cid)) then
    if mlvl >= 15 then
        mlvl = 15 
    end
end

     local knight_min = (lvl*0.80 + mlvl*1.5) 
    local knight_max = (lvl*0.80 + mlvl*1.5)
    if exhaustion.check(cid, storage) then
        return doPlayerSendCancel(cid, "You are exhausted.")
    end

 if not isInArray({4, 8, 12}, getPlayerVocation(cid)) then
        return doPlayerSendCancel(cid, "Only knight can use this rune.")
end
    if isPlayer(cid) then
        if getPlayerLevel(cid) >= 1 and getPlayerLevel(cid) <= 149 then -- 1 to 149
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*1.2) + healing_increase, (knight_max*2) + healing_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 150 and getPlayerLevel(cid) <= 599 then -- 150 to 699
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*2.3) + healing_increase, (knight_max*3) + healing_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 600 and getPlayerLevel(cid) <= 999 then   -- 700 to 999
           if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*3.2) + healing_increase, (knight_max*4) + healing_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1000 and getPlayerLevel(cid) <= 1499 then   -- 1000 to 1499
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*4.2) + healing_increase, (knight_max*5) + healing_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 1500 and getPlayerLevel(cid) <= 1999 then -- 1500 to 1999
           if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*5.2) + healing_increase, (knight_max*6) + healing_increase)) -- knight
                exhaustion.set(cid, storage, time)
            end
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2000 and getPlayerLevel(cid) <= 2499 then -- 2000 to 2499
           if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*5.5) + (healing_increase+upgraded), (knight_max*7) + (healing_increase+upgraded))) -- knight
                exhaustion.set(cid, storage, time)
            end 
--***********************************************************************************************************************************************************
        elseif getPlayerLevel(cid) >= 2500 then -- 2500+
            if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 or getPlayerVocation(cid) == 16 then
                doCreatureAddHealth(cid, math.random((knight_min*6) + (healing_increase+upgraded) + leveingExtra, (knight_max*8) + (healing_increase+upgraded) + leveingExtra)) -- knight
                exhaustion.set(cid, storage, time)
            end        
        end
    end
    return true
end

local comb = createCombatObject()
setCombatParam(comb, COMBAT_PARAM_EFFECT, 39) -- You can change to any effect you desire.
setCombatParam(comb, COMBAT_PARAM_AGGRESSIVE, FALSE)

function ktemporaryStorageIncrease(cid, storage, amount, duration)
    local reduction_amount = 40 
    local increase_amount = 20 
    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_spell, getPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_spell) - reduction_amount)
    setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_spell, getPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_spell) + increase_amount)
    setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage_spell, getPlayerStorageValue(cid, PlayerStorageKeys.critical_damage_spell) + increase_amount)
    addEvent(function()
        if isCreature(cid) then
            setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_spell, 0)
             setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_spell, 0)
             setPlayerStorageValue(cid, PlayerStorageKeys.critical_damage_spell, 0)
        end
    end, duration)
end

local function tmpEffect(cid, count)
    if(not isPlayer(cid)) then
        return false
    end
    if(count > 0) then
        doSendAuraAnimation(cid, 37)
        addEvent(tmpEffect, 250, cid, count - 1)
    end
    return true
end

local function doConcentrationCount(cid, count)
    if(not isPlayer(cid)) then
        return false
    end
    if(count > 0) then      
        addEvent(doConcentrationCount, 1000, cid, count-1)
    
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Concentration: "..count)
end
    return true
end

function onCastSpell(cid, var)
        if exhaustion.check(cid, 2584740) then
         local time = exhaustion.get(cid, 2584740)
         local hours, minutes, seconds = math.floor (time / 3600), math.floor ((time - ((math.floor (time / 3600)) * 3600))/ 60), time - ((math.floor (time/60)) * 60)
         if time >= 3600 then
             text = hours.." "..(hours > 1 and "hours" or "hour")..", "..minutes.." "..(minutes > 1 and "minutes" or "minute").." and "..seconds.." "..(seconds > 1 and "seconds" or "second")
         elseif time >= 60 then
             text = minutes.." "..(minutes > 1 and "minutes" or "minute").." and "..seconds.." "..(seconds > 1 and "seconds" or "second")
         else
             text = seconds.." "..(seconds > 1 and "seconds" or "second")
         end
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
         doPlayerSendCancel(cid, "You are exhausted,you have to Wait "..text..".")
         return false
     end
exhaustion.set(cid, 2584740, 180)
local amount = 10 
local time_spell = 20 + (getPlayerStorageValue(cid,PlayerStorageKeys.mods_spell_time)*2)
 doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,'+20% Damage Increase, +20% Crit Damage and -40% Damage Reduction for '..time_spell..' seconds.')
ktemporaryStorageIncrease(cid, PlayerStorageKeys.reduction_damage_spell, 10, time_spell*1000)
tmpEffect(cid, time_spell)
doConcentrationCount(cid, time_spell)
return doCombat(cid, comb, var) -- Adds the buff, sends the magic effect, etc.
end





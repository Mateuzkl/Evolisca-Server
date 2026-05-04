function onStatsChange(cid, attacker, type, combat, value)
  if((not attacker) or (not isPlayer(attacker)) or (not isCreature(attacker))) then
    return true
  end
  
 if(getCreatureStorage(cid, 872325) == 1) then --reflect
    if type == STATSCHANGE_HEALTHLOSS or type == STATSCHANGE_MANALOSS then
      local pos = getThingPosition(attacker)
      doSendMagicEffect({x=pos.x, y=pos.y-1, z=pos.z}, 57)
      --doTargetCombatHealth(cid, attacker, type, -math.floor(value*0.80), -math.floor(value*0.88), CONST_ME_NONE)
    end
  end

  if(getCreatureStorage(cid, 872327) == 1) then -- collect orb
    if type == STATSCHANGE_HEALTHLOSS or type == STATSCHANGE_MANALOSS then
      doCreatureSetStorage(cid, 872328, getCreatureStorage(cid, 872328) + value)
    elseif(type == 0 and combat == 128) then
      doCreatureSetStorage(cid, 872328, getCreatureStorage(cid, 872328) - value)
    end
  end
  return true
end

function onStepIn(cid, item, position, fromPosition)
  if(not isPlayer(cid)) then
    return false
  end

  if(isPlayerGhost(cid)) then
    return true
  end

  local switches = {{x = 621, y = 1103, z = 14}, {x = 643, y = 1103, z = 14}, {x = 665, y = y = 1103, z = 14}, {x = 691, y = y = 1103, z = 14}, {x = 713, y = y = 1103, z = 14}, {x = 735, y = 1244, z = 7}}
  local count = 0
  for _, pos in ipairs(switches) do
    local switch = getTileItemById(pos, 3710)
    if(switch and switch.uid > 0) then
      count = count + 1
    end
  end

  if(count == #switches) then
   doTeleportThing(cid, {x = 959, y = 1072, z = 14})
  else
    return doTeleportThing(cid, fromPosition, false)
  end
  
  return true
end

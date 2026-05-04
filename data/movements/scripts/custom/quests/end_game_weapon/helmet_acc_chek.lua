function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
  if(not isPlayer(cid)) then
    return true
  end
  
  local aid = item.actionid
if(aid == 2015) then --tp from puzzle of bastion without solving it or to puzzle after leaving
    if(position.y == 1328) then
      if(getCreatureStorage(cid, "collectedHelmet") == 1) then
        doTeleportThing(cid, {x = 1027, y = 1330, z = 5})
        doSendMagicEffect({x = 1027, y = 1330, z = 5}, CONST_ME_TELEPORT)

        local specs = getSpectators({x = 1027, y = 1335, z = 5}, 7, 5, false)
        local inside = 0
        if(specs and #specs > 0) then
          for _, pid in ipairs(specs) do
            if(isPlayer(pid)) then
              inside = inside + 1
            end
          end
        end

        if(inside >= 4) then --deny
          doSendMagicEffect(position, CONST_ME_POFF)
          return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "There is already a team inside the room, you need to wait.")
        end
      end
    else
      doTeleportThing(cid, {x = 1027, y = 1327, z = 5})
      doSendMagicEffect({x = 1027, y = 1327, z = 5}, CONST_ME_TELEPORT)
    end

    return true
  end
    return true
  end
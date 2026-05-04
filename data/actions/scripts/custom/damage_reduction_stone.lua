local allowed_items = {36451}
function onUse(cid, item, fromPosition, itemEx, toPosition)
  if(not itemEx) then
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
    return true
  end
  if (itemEx.actionid > 0) then
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, not possible.")
    return true
  end
  
  if(not isInArray(allowed_items, itemEx.itemid)) then
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, but you can't use this GEM on this item.")
    return true
  end
  
  local equip_cancel = false
  for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
    if(getPlayerSlotItem(cid, i).uid == itemEx.uid) then
      equip_cancel = true
      break
    end
  end
    
  if(equip_cancel) then
    return doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "You need to de-equip your weapon before upgrading it.")
  end
    
  
  
  local cleave = getItemAttribute(itemEx.uid, "damageincrease") or getItemAttribute(itemEx.uid, "damagereduction")
  if (cleave ~= nil and (cleave >= 0)) then
    doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sorry, this item can not be upgraded anymore with this GEM.")
    return true
  end
    
  local pos = getThingPosition(cid)
  doSendAnimatedText(pos, "Upgraded!", COLOR_GREEN)
  doSendMagicEffect(pos, 30)
  doSendMagicEffect(pos, 66)
  doItemSetAttribute(itemEx.uid, "damagereduction", 1)
  doTransformItem(itemEx.uid, 2530, 1) -- copper shield as a temp item
  doTransformItem(itemEx.uid, itemEx.itemid, 1)
  doRemoveItem(item.uid, 1)
  ------------
  doSendDistanceShoot({x = pos.x + 1, y = pos.y + 1, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x - 1, y = pos.y + 1, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x + 1, y = pos.y - 1, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x - 1, y = pos.y - 1, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x + 1, y = pos.y, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x - 1, y = pos.y, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x, y = pos.y + 1, z = pos.z}, pos, CONST_ANI_DEATH)
  doSendDistanceShoot({x = pos.x , y = pos.y - 1, z = pos.z}, pos, CONST_ANI_DEATH)
  ---------------------

  doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations, you have upgraded your "..getItemNameById(itemEx.itemid).." with Reduction Damage GEM.")

  return true   
end

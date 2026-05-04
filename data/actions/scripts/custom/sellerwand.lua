function onUse(cid, item, fromPosition, itemEx, toPosition)
    local equip_cancel = false
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
        if(getPlayerSlotItem(cid, i).uid == itemEx.uid) then
            equip_cancel = true
            break
        end
    end
  if (exhaustion.check(cid, 17100)) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You will be able to use the sceptre again in  "..exhaustion.get(cid, 17100).." seconds.")
		return true
   end
   exhaustion.set(cid, 17100, 1)
    if(equip_cancel) then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need deequip item before Selling it.")
    end
    if(itemEx and itemEx.uid > 0 and itemEx.itemid > 0 and not isCreature(itemEx.uid)) then
        if(getHoldingPlayer(itemEx.uid) == cid) then
    local upgraded = getItemAttribute(itemEx.uid, "supg") 
    local nupgraded = getItemAttribute(itemEx.uid, "nupg") 
            if (upgraded ~= nil and (upgraded >= 1)) then
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't sell upgraded items.")
               end
    if (nupgraded ~= nil and (nupgraded >= 1)) then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't sell upgraded items.")
    end
            if isContainer(itemEx.uid) then
                doSellContainer(itemEx, cid, toPosition, true, true)
                return true
            else
                local result = doSellItem(itemEx, cid, toPosition, true, true)
                local results = doSellItemToken(itemEx, cid, toPosition, true, true)
                if(not result or result == 0 or not results or results == 0) then
                    doSendMagicEffect(fromPosition, CONST_ME_POFF)
                    return false
                end
            end
        end
    end
    doSendMagicEffect(fromPosition, CONST_ME_POFF)
    return false        
end

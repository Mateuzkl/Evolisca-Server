function onUse(cid, item, fromPosition, itemEx, toPosition)

		local immune = getItemAttribute(item.uid, "immune") 
         if(immune == nil) and (immune == 0) then
         			return false
	end

	local cooldown = getPlayerInventoryCooldown(cid, CONST_SLOT_NECKLACE)
	if(immune ~= nil) and (immune >= 1) and (cooldown > 0) then
		return doPlayerSendCancel(cid, "On cooldown: "..cooldown..".")
	end

         if(immune ~= nil) and (immune >= 1) then
         if(getPlayerSlotItem(cid, CONST_SLOT_NECKLACE).uid ~= item.uid) then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT, "immune amulet can be used only from amulet slot.")
	end
		doSendMagicEffect(getCreaturePosition(cid), CONST_ME_WHITEMAGIC)
		doSetPlayerFullImmune(cid, true, 5000)
		doPlayerSetInventoryCooldown(cid, CONST_SLOT_NECKLACE, 60 * 5)
	end
	return true		
end

local melee = {
	{24300210, 26262434, 8606256252},
	{2390, 7958, 8858}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local equip_cancel = false
	for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		if (getPlayerSlotItem(cid, i).uid == itemEx.uid) then
			equip_cancel = true
			break
		end
	end
	if (equip_cancel) then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "To can swap the weapon you have to take it off form your hand.")
	end

	local itemInfo = getItemInfo(item.itemid)
	if(itemInfo.weaponType == WEAPON_SWORD or itemInfo.weaponType == WEAPON_WAND or itemInfo.weaponType == WEAPON_DIST) then
		if(item.uid == itemEx.uid or item.itemid == 2390) then --using on itself, switch type
			local newID = 0
			for _, array in ipairs(melee) do
				for i = 1, 3 do
					if(array[i] == item.itemid) then
						if(i == 3) then
							newID = array[1]
						else
							newID = array[i+1]
						end

						break
					end
				end
			end

			if(newID > 0) then			
			 local upgraded = getItemAttribute(itemEx.uid, "supg") 
    local nupgraded = getItemAttribute(itemEx.uid, "nupg") 
            if (upgraded ~= nil and (upgraded >= 1)) then
                return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot swap this weapon anymore.")
               end
    if (nupgraded ~= nil and (nupgraded >= 1)) then
        return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot swap this weapon anymore.")
    end

				doSendMagicEffect(thingPos(cid), CONST_ME_BLOCKHIT)
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You transformed your "..(getItemNameById(item.itemid)).." to "..(getItemNameById(newID))..".")
				doTransformItem(item.uid, newID, 1)
				return true	
			end
			
		else
			return destroyItem(cid, itemEx, toPosition)
		end
	end

	return false
end
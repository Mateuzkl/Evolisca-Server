local RECHARGABLE = {
[41088] = {new_id = 2197, charges = 5, max_charges = 20, attr_type="charges"}, --stone skin amulet
[2197] = {new_id = 0, charges = 5, max_charges = 20, attr_type="charges"},
[41089] = {new_id = 2164, charges = 10, max_charges = 20, attr_type="charges"}, --might ring
[2164] = {new_id = 0, charges = 10, max_charges = 20, attr_type="charges"}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(hasCondition(cid, CONDITION_INFIGHT)) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you can't recharge items while battle!")
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		return true
	end
	
	local itemek = RECHARGABLE[itemEx.itemid]
	if(not itemek) then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, but this item can not be recharged.")
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
		return false
	end

	local equip_cancel = false
	for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		if(getPlayerSlotItem(cid, i).uid == itemEx.uid) then
			equip_cancel = true
			break
		end
	end
	if(equip_cancel) then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to gear off item before recharging.")
	end
	
	local charges_now = getItemAttribute(itemEx.uid, itemek.attr_type)
	--print(charges_now)
	if((not charges_now or charges_now == 0) and itemek.new_id > 0) then --totally empty item
		local new_charges = itemek.charges
		doTransformItem(itemEx.uid, itemek.new_id, 1)		
		local charges = itemek.charges.." charges"
		if(itemek.attr_type == "duration") then
			doItemSetAttribute(itemEx.uid, itemek.attr_type, new_charges * 1000)
			charges = timeString(itemek.charges)
		else
			doItemSetAttribute(itemEx.uid, itemek.attr_type, new_charges)
		end
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully restored "..charges.." on your "..getItemNameById(itemEx.itemid)..".")		
	else -- not empty, just add more charges		
		if(itemek.attr_type == "duration") then
			local full = false
			local max_duration = (itemek.max_charges * 1000)
			if(charges_now == nil or charges_now == max_duration) then
				full = true
			end
			--charges_now = charges_now * 1000			
			if(full or charges_now == max_duration) then
				return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "The "..getItemNameById(itemEx.itemid).." needs to be half empty for charging.")
			end
			local duration_charges = itemek.charges * 1000
			local new_charges = duration_charges + charges_now
			local overstack = false
			if(new_charges > max_duration) then			
				overstack = true
				new_charges = max_duration
			end
			--print("now: "..charges_now..", max:"..max_duration..".")
			doItemSetAttribute(itemEx.uid, itemek.attr_type, new_charges)
			local charges = timeString(itemek.charges)		
			if(not overstack) then
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully restored "..charges.." on your "..getItemNameById(itemEx.itemid)..".")
			else
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully restored "..charges.." on your "..getItemNameById(itemEx.itemid)..", but it seems like the item couldn't absorb all the energy.")
			end		
		else
			if(charges_now == nil or charges_now == itemek.max_charges) then
				return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "This "..getItemNameById(itemEx.itemid).." is already full-charged.")
			end
			local new_charges = itemek.charges + charges_now
			local overstack = false
			if(new_charges > itemek.max_charges) then			
				overstack = true
				new_charges = itemek.max_charges
			end
			doItemSetAttribute(itemEx.uid, itemek.attr_type, new_charges)
			local charges = itemek.charges.." charges"			
			if(not overstack) then
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully restored "..charges.." on your "..getItemNameById(itemEx.itemid)..".")
			else
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You successfully restored "..charges.." on your "..getItemNameById(itemEx.itemid)..", but it seems like the item couldn't absorb all the energy.")
			end		
		end				
	end


	doGratz(cid)
	doSendMagicEffect(thingPos(cid), CONST_ME_MAGIC_GREEN)
	doRemoveItem(item.uid, 1)
	return true
end

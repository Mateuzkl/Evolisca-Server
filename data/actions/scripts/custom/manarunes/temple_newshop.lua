function onUse(cid, item, fromPosition, itemEx, toPosition)
	local position = thingPos(item.uid)
	position.stackpos = 3

	local thing = getThingFromPos(position)
	if(not thing or thing.uid <= 0) then
		return false
	end

	local rune = G_PRICES[thing.itemid]
	if (not rune) then
		return false
	end
	
	local its_id = thing.itemid
	local new_charges = rune.add_charges
	if(getPlayerFreeCap(cid) < getItemWeightById(its_id, new_charges)) then
		return doPlayerSendCancel(cid, "Sorry, you do not have enough capacity.")
	end
	
	local can_pay = false
	local cost = ''
	if(rune.cost and rune.cost > 0) then
		can_pay = canPay(cid, rune.cost)
		cost = rune.cost.." gold coins"
	end


	if(can_pay) then
		if(rune.cost and rune.cost > 0) then
			doPay(cid, rune.cost)
		end

		doPlayerAddItem(cid, its_id, new_charges)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Bought "..new_charges.."x "..getItemNameById(its_id).." for "..cost..".")
		doSendMagicEffect(fromPosition, CONST_ME_MAGIC_BLUE)
	else
		doPlayerSendCancel(cid, "Sorry, seems you can't pay the price: "..cost..".")
	end

	return true
end	

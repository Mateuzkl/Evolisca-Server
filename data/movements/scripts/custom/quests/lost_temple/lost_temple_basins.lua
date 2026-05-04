function onAddItem(moveitem, tileitem, position, cid)
	if((moveitem.itemid == 2005 and moveitem.type == 2) or (moveitem.itemid == 40904 and moveitem.type == 2) or moveitem.itemid == 40904 and moveitem.type == 3) then
		doSendMagicEffect(position, CONST_ME_REDMAGIC)
	end
	return true
end

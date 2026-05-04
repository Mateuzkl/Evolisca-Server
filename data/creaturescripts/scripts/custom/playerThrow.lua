function onThrow(cid, item, fromPosition, toPosition)
		local sellingFrame = getTileItemById(toPosition, 24733)
	if(sellingFrame ~= nil and sellingFrame.actionid == 16666) then --autoseller
		if(isContainer(item.uid)) then
			doSellContainer(item, cid, fromPosition, true)
			return false
		end

		local result = doSellItem(item, cid, toPosition, true)
		if(not result) then
			doPlayerSendCancel(cid, "Sorry, not possible to sell.")
		end
		return false
	end
	return true
end

local function StorageGoBack()
	 if(getStorage(17570) > 0) then
	 	doSetStorage(17570, 0)

     end
	return true
end

function onDeath(cid, corpse, deathList)
	local name = string.lower(getCreatureName(cid))	
	if(name == "ravion") then
		local first = getTileItemById({x = 2069, y = 2511, z = 5}, 3362)
		if(first and first.uid > 0) then
			doRemoveItem(first.uid)
			addEvent(doCreateItem,1000 * 40, 3362, 1, {x = 2069, y = 2511, z = 5})
			doSendMagicEffect({x = 2069, y = 2511, z = 5}, CONST_ME_POFF)
			addEvent(StorageGoBack,40*1000)
		end
	end
	return true
end

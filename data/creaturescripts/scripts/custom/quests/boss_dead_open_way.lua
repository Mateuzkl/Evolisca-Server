function onDeath(cid, corpse, deathList)
	local name = string.lower(getCreatureName(cid))	
	if(name == "abyssador") then
		local first = getTileItemById({x = 1859, y = 891, z = 14}, 14633)
		if(first and first.uid > 0) then
			doRemoveItem(first.uid)
			addEvent(doCreateItem,1000 * 40, 14633, 1, {x = 1859, y = 891, z = 14})
			doSendMagicEffect({x = 1859, y = 891, z = 14}, CONST_ME_POFF)
		end
	end
	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(not toPosition or not toPosition.x or toPosition.x == 0) then
		return false
	end
	local full = item.actionid == 0
	if(full) then --use on plant
		local mob = getTopCreature(toPosition)
		if(not mob or mob.uid == nil or mob.uid == 0) then
			doSendMagicEffect(toPosition, CONST_ME_EXPLOSIONAREA)			
			doItemSetAttribute(item.uid, "aid", 15301)
			doItemSetAttribute(item.uid, "description", "It is empty.")
			doItemSetAttribute(item.uid, "name", "flask")
			local new_item = doCreateItem(2016, 26, toPosition)
			if(new_item and new_item > 0) then
				doDecayItem(new_item)
			end
			return true
		end
		if(isMonster(mob.uid)) then
			doSendMagicEffect(toPosition, CONST_ME_EXPLOSIONAREA)				
			doItemSetAttribute(item.uid, "aid", 15301)
			doItemSetAttribute(item.uid, "description", "It is empty.")
			doItemSetAttribute(item.uid, "name", "flask")
			doTargetCombatHealth(cid, mob.uid, COMBAT_DROWNDAMAGE, -500, -500, CONST_ME_EXPLOSIONHIT)
			return true
		end

		return false
	else -- use on lava
		if(itemEx.actionid == 15301 and item.itemid ~= itemEx.itemid) then -- lava
			doSendMagicEffect(toPosition, CONST_ME_MAGIC_RED)
			doSendMagicEffect(fromPosition, CONST_ME_MAGIC_RED)
			doItemEraseAttribute(item.uid, "aid")
			doItemEraseAttribute(item.uid, "description")
			doItemSetAttribute(item.uid, "name", "flask filled with lava")
			return true
		end
		doSendMagicEffect(toPosition, CONST_ME_POFF)
	end
	return true
end

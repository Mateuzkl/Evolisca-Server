local config = {
	chance = 1,	-- chance to have orb bonus (1% chance) look to the code to edit the range
	orb_item_id = 29431,
	orb_item_aid = 41210,
	come_again_storage = PlayerStorageKeys.orb_to_come_again,
	storage = PlayerStorageKeys.orb_check_storage_time
}

local function orbRemove(position, id)
   local item = getTileItemById(position, id)
   if item.uid > 0 then
       doRemoveItem(item.uid, 1)
   end
end

local function orbCounter(cid, pos, tempo)
	if tempo > 0 and getTileItemById(pos, config.orb_item_id).uid > 0 then
		addEvent(orbCounter, 1500, cid, pos, tempo - 1)
		doSendAnimatedText(pos, "BONUS", TEXTCOLOR_WHITE)
		doSendMagicEffect(pos, 93)
	end
end

function onDeath(cid, corpse, deathList)
	if (not getCreatureMaster(cid)) then 
		if (isPlayer(deathList[1])) then 
	if getPlayerStorageValue(deathList[1], config.come_again_storage) >= os.time() then
	      return true
        end
	local count_chance = 1
    if getStorage(GlobalStorageKeys.orb_monster_time) >= os.time() then
      count_chance = 2
    end
			local chance = math.random(1, 100)
			if chance <= count_chance or getCreatureSkull(cid) >= SKULL_RED then 
				local pos = getClosestFreeTile(cid, getThingPosition(deathList[1]))
				if (not pos) then
					return true
				end
				local item = doCreateItem(config.orb_item_id, 1, pos)
				if (item and pos) then 
					doItemSetAttribute(item, "aid", config.orb_item_aid)
					addEvent(orbCounter, 0, cid, pos, 5)
					addEvent(orbRemove, 5 * 1500,  pos, config.orb_item_id)
					doPlayerSetStorageValue(deathList[1], config.storage, math.floor(os.time() + 10))
					doPlayerSetStorageValue(deathList[1], config.come_again_storage, math.floor(os.time() + 60))
					doSendDistanceShoot(getCreaturePosition(cid), pos, 90)
				end
			end
		end
	end
	return true
end

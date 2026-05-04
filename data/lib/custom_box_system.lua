BoxSystem = 
{
	chanceToCreate = 100,
	box_id = 10503,
	aid = 12512
}

function doBoxSystemRemove(position, id)
	local item = getTileItemById(position, id)
	if item.uid > 0 then
		doRemoveItem(item.uid, 1)
	end
end

function doBoxSystemCounter(cid, pos, tempo)
	if tempo > 0 and getTileItemById(pos, 10503).uid > 0 then
		local text_color = {TEXTCOLOR_WHITE, TEXTCOLOR_ORANGE, TEXTCOLOR_YELLOW, TEXTCOLOR_PINK, TEXTCOLOR_BLUE}
		doSendAnimatedText(pos, tempo, text_color[math.random(1, #text_color)])
		addEvent(doBoxSystemCounter, 1000, cid, pos, tempo - 1)
	end
end

function getClosestFreeTiles(pos, radius, ignoreWalls)
    local tiles = {}
    for x = pos.x - radius, pos.x + radius do
        for y = pos.y - radius, pos.y + radius do
            local tilePos = { x = x, y = y, z = pos.z }
            if ignoreWalls or not getTileInfo(tilePos).house then
                local tile = getTileItemById(tilePos, 0)
                if tile.itemid == 0 then
                    table.insert(tiles, tilePos)
                end
            end
        end
    end
    table.sort(tiles, function(a, b) return getDistanceBetween(a, pos) < getDistanceBetween(b, pos) end)
    return tiles
end


function BoxSystem:onUse(cid, item, fromPosition, itemEx, toPosition)
    if (fromPosition.x == CONTAINER_POSITION) then return true end
    if (getItemAttribute(item.uid, "monster")) then 
        local monsterName = getItemAttribute(item.uid, "monster")
        local monstersCreated = 0
        local box_pos = getThingPosition(item.uid)
        for i = 1, 8 do
            if (monstersCreated >= 8) then break end
            local closestFreePosition = getClosestFreeTile(cid, getCreaturePosition(cid))
            if (not closestFreePosition) then break end -- break, if there is no free position
            local monster_pos = doCreateMonster(monsterName, closestFreePosition,false,false,false,false)
            if (monster_pos == false) then break end -- break if the monster creation failed
            monstersCreated = monstersCreated + 1
            doSendDistanceShoot(box_pos, getThingPosition(monster_pos), CONST_ANI_ENERGYBALL)
            doSendMagicEffect(getThingPosition(monster_pos), CONST_ME_TELEPORT)
        end
        if (monstersCreated > 0) then
            doRemoveItem(item.uid)
        end
    end
    return true
end

function BoxSystem:onDeath(cid, corpse, deathList)
	if (not getCreatureMaster(cid)) then 
		if getCreatureBoss(cid) == 1 then
		if (math.random(100) <= self.chanceToCreate) then 
			local pos = getClosestFreeTile(cid, getThingPosition(deathList[1]))
			if not pos then return true end
			local item = doCreateItem(self.box_id, 1, pos)
			if (item and pos) then 
				local item_name = getItemName(item)
				item_name =  getCreatureName(cid)..' Box'
				doItemSetAttribute(item, 'name', item_name)
				doItemSetActionId(item, self.aid)
				doItemSetAttribute(item, "monster", getCreatureName(cid))
				addEvent(doBoxSystemCounter, 0, cid, pos, 60)
				addEvent(doBoxSystemRemove, 60 * 1000,  pos, self.box_id)
				doSendDistanceShoot(getCreaturePosition(cid), pos, CONST_ANI_ENERGYBALL)
				local effects = {CONST_ME_MAGIC_BLUE, CONST_ME_MAGIC_RED, CONST_ME_MAGIC_GREEN, CONST_ME_SOUND_GREEN, CONST_ME_SOUND_RED, CONST_ME_SOUND_YELLOW, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_WHITE, CONST_ME_GIFT_WRAPS, CONST_ME_FIREWORK_YELLOW, CONST_ME_FIREWORK_RED, CONST_ME_FIREWORK_BLUE}
				doSendMagicEffect(pos, effects[math.random(1, #effects)])
			end 
		end
	end 
end 
return true
end

ChestSystem = 
    {
        chanceToCreate = 1,
        chance_To_Create_with_buff = 2,
        box_id = 18473
    }

function doCleanChestMobs(cid)
     local specialMobs = getCreatureStorage(cid, "monsterchest")
     if(specialMobs and table.size(specialMobs) > 0) then
        if specialMobs and next(specialMobs) then
            for _, mid in pairs(specialMobs) do
                if mid and isMonster(mid) then
                    doRemoveCreature(mid)
                end
            end
        end
    end
 end 

function doChestSystemRemove(position, id)
    local item = getTileItemById(position, id)
    if item.uid > 0 then
        doRemoveItem(item.uid, 1)
    end
end

function doChestSystemCounter(cid, pos, tempo)
    if tempo > 0 and getTileItemById(pos, ChestSystem.box_id).uid > 0 then
        local text_color = {TEXTCOLOR_WHITE, TEXTCOLOR_ORANGE, TEXTCOLOR_YELLOW, TEXTCOLOR_PINK, TEXTCOLOR_BLUE}
        doSendAnimatedText(pos, tempo, text_color[math.random(1, #text_color)])
        addEvent(doChestSystemCounter, 1000, cid, pos, tempo - 1)
    end
end

function ChestSystem:onDeath(cid, corpse, deathList)
    if getCreatureEvent(cid) <= 1 then
        return true
    end
    if (not getCreatureMaster(cid)) then 
        if getCreatureBoss(cid) == 1 then
            local creat_chest_chance = self.chanceToCreate
            if getStorage(GlobalStorageKeys.box_monster_time) >= os.time() then
      creat_chest_chance = self.chance_To_Create_with_buff
    end
            if (math.random(100) <= creat_chest_chance) then 
                if deathList[1] and isPlayer(deathList[1]) then
					local check = false
						
                    local pos = getThingPosition(deathList[1])
                    local closestFreeTile = getClosestFreeTile(cid, pos)
					local tempPos = {x = pos.x + math.random(-3,3), pos.y + math.random(-3,3), pos.z}
					while check == false do
					local itemCheck = getTileItemById(tempPos, self.box_id)
					local y = 1
						if itemCheck.uid > 0 and y > 1000 then
							y = y + 1
							tempPos = {x = pos.x + math.random(-3,3), pos.y + math.random(-3,3), pos.z}
							closestFreeTile = getClosestFreeTile(cid, tempPos)
						else
							check = true
							break
						end
					end
                    if not closestFreeTile then return true end
                    local item = doCreateItem(self.box_id, 1, closestFreeTile)
                    if (item and closestFreeTile) then 
                        if getCreatureEvent(cid) == 2 then
                        doItemSetActionId(item, 40121)
                        elseif getCreatureEvent(cid) == 3 then
                        doItemSetActionId(item, 40122)
                        elseif getCreatureEvent(cid) == 4 then
                        doItemSetActionId(item, 40123)
                        elseif getCreatureEvent(cid) == 5 then
                        doItemSetActionId(item, 40124)
                        elseif getCreatureEvent(cid) == 6 then
                        doItemSetActionId(item, 40125)
                        elseif getCreatureEvent(cid) == 7 then
                        doItemSetActionId(item, 40126)
                        elseif getCreatureEvent(cid) == 8 then
                        doItemSetActionId(item, 40127)
                        end
                        doItemSetAttribute(item, "monster", getCreatureName(deathList[1]))
                        addEvent(doChestSystemCounter, 0, cid, closestFreeTile, 120)
                        addEvent(doChestSystemRemove, 120 * 1000,  closestFreeTile, self.box_id)
                        doSendMagicEffect(closestFreeTile, 259)
                        doSendDistanceShoot(getCreaturePosition(cid), closestFreeTile, 111)
                        doPlayerSendTextMessage(deathList[1], MESSAGE_EVENT_ADVANCE, "You have a limited time of 120 seconds to complete five waves of challenges emanating from the chest in order to claim your well-deserved reward.")
                        local effects = {CONST_ME_MAGIC_BLUE, CONST_ME_MAGIC_RED, CONST_ME_MAGIC_GREEN, CONST_ME_SOUND_GREEN, CONST_ME_SOUND_RED, CONST_ME_SOUND_YELLOW, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_WHITE, CONST_ME_GIFT_WRAPS, CONST_ME_FIREWORK_YELLOW, CONST_ME_FIREWORK_RED, CONST_ME_FIREWORK_BLUE}
                        doSendMagicEffect(closestFreeTile, effects[math.random(1, #effects)])
                    end 
                end
            end
        end 
    end 
    return true
end

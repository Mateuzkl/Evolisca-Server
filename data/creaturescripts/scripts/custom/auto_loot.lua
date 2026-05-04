local function getContainerAutoLootItems(uid, recursive, lootdata)
    local a, s = {}, getContainerSize(uid)
    for i = 1, s do
        local thing = getContainerItem(uid, (i - 1))
        if(thing.uid ~= 0) then
            if(recursive and isContainer(thing.uid)) then
				local all = getContainerAllItems(thing.uid, true, lootdata)
				if all then
					a = table.merge(a, all)
				end
            end
            if table.contains(lootdata, thing.itemid) then
                table.insert(a, thing)
            end
        end
    end

    return a
end
function onDeath(cid, corpse, deathList)
    if not isMonster(cid) then
        return true
    end
    if not corpse or corpse.uid == 0 then
        return true
    end
    local mostDamageCreature = nil
    local damageRatio = 0
    for _,v in ipairs(deathList) do
        if type(v) ~= "string" and isPlayer(v) then
            if not mostDamageCreature then
                mostDamageCreature = v
                damageRatio = getCreatureDamageRatio(cid, v)
            else
                if getCreatureDamageRatio(cid, v) > damageRatio then
                    mostDamageCreature = v
                    damageRatio = getCreatureDamageRatio(cid, v)
                end
            end
        end
    end

    if mostDamageCreature then
        local pos = getCreaturePosition(cid)
        local rand = math.floor(math.random() * 1000000000)
        doItemSetAttribute(corpse.uid, "corpserand", rand)

        addEvent(function()
            if isPlayer(mostDamageCreature) then
                local corpseItem = nil
                for i = 1,255 do
                    pos.stackpos = i
                    local findItem = getThingFromPosition(pos)  
                    if findItem and findItem.uid ~= 0 and findItem.itemid ~= 0 and findItem.itemid ~= 1 then
                        if getItemAttribute(findItem.uid, "corpserand") == rand then
                            corpseItem = findItem
                            break
                        end
                    end
                end
                if corpseItem and isContainer(corpseItem.uid) then
                    local autoloot = getPlayerAutoLootTable(mostDamageCreature)
                    if #autoloot > 0 then
                        local items = getContainerAutoLootItems(corpseItem.uid, true, autoloot)
                        for _,item in ipairs(items) do
                            local worth = getItemInfo(item.itemid).worth
                            if worth > 0 then
                                doPlayerSetBalance(mostDamageCreature, getPlayerBalance(mostDamageCreature) + worth * item.type)
                                doPlayerSendChannelMessage(mostDamageCreature, "", "[Auto Loot]: Transferred " .. item.type .. " " .. getItemNameById(item.itemid) .. (item.type > 1 and "s" or "") .. " to the bank." , TALKTYPE_CHANNEL_Y, 11)
                                doRemoveItem(item.uid) 
                            else
                                local cloned = doCloneItem(item.uid)
                                local ret = doPlayerAddItemEx(mostDamageCreature, cloned, false)
                                if ret == RETURNVALUE_NOERROR then
                                    doPlayerSendChannelMessage(mostDamageCreature, "", "[Auto Loot]: Picked up" .. (item.type > 0 and " " .. item.type or "") .. " " .. getItemNameById(item.itemid) .. (item.type > 1 and "s." or ".") , TALKTYPE_CHANNEL_W, 11)
                                    doRemoveItem(item.uid)
                                else
                                    doPlayerSendChannelMessage(mostDamageCreature, "", "[Auto Loot]: Check the place on your character. Items are not being picked up.", TALKTYPE_CHANNEL_RN, 11)
                                end
                            end
                        end
                    end
                end
            end
        end, 125)
    end
    return true
end

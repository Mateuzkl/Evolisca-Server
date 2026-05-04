local config = {
    HallowedAxe = 8293,
    blockingTree = 2709,
    blockingTreePos = {x = 1872, y = 1358, z = 9, stackpos = 1},
    demonOakPos = {x = 1872, y = 1362, z = 9},
    GravestoneUnique = 63275,
     rewardRoomPos = {x = 1809, y = 1359, z = 9},
    finishStorage = PlayerStorageKeys.demon_oak_mechanism_finished, -- Storage given when you finish the quest to gain access to the reward room.
    chance = 20, -- Chance to finish one part of the demon oak.
    
     areaFromPos = {x = 1865, y = 1359, z = 9, stackpos = 253},
    areaToPos = {x = 1881, y = 1375, z = 9, stackpos = 253},
    
    onePerQuest = true,
    allInsideGetQuest = true
}

local demonOak = {
    [8288] = {8288, 8292},
    [8289] = {8289, 8293},
    [8291] = {8291, 8294},
    [8290] = {8290, 8295}
}
    
local storages = {8288, 8289, 8290, 8291}
    
local messages = { -- Messages the demon oak will yell when you hit him with the hallowed axe.
    [1] = "Let me out and I will make you rich!",
    [2] = "AARGH!",
    [3] = "ARISE, MY MINIONS!",
    [4] = "You can have my demon set if you help me get out of here!"
}

local waves = {
    [1] = {"garack", "hideous fungus"},
    [2] = {"grandpa lord", "hellfire fighter"},
    [3] = {"garack", "hideous fungus"},
    [4] = {"garack", "hideous fungus"},
    [5] = {"grandpa lord", "hideous fungus"},
    [5] = {"garack", "hellfire fighter"},
    [6] = {"azure dragon", "grandpa lord"},
    [7] = {"grandpa lord", "grandpa lord"}
}
    
local mPos = {
    [1] = {x = 1868, y = 1361, z = 9},
    [2] = {x = 1879, y = 1367, z = 9},
    [3] = {x = 1876, y = 1361, z = 9},
    [4] = {x = 1869, y = 1372, z = 9}
}

local function moveSouth(cid)
    local p = getThingPos(cid)
    local newp = {x = p.x, y= p.y+1, z = p.z}
    doTeleportThing(cid, newp, true)
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if item.uid == config.GravestoneUnique then
        if getPlayerStorageValue(cid, config.finishStorage) > 0 then
            doTeleportThing(cid, config.rewardRoomPos, true)
            doSendMagicEffect(getPlayerPosition(cid), CONST_ME_TELEPORT)
        end
    end
    local done = 0
    local v = demonOak[itemEx.itemid]
    local rf = math.random(1, 100)
    local mobs = waves[math.random(1, #waves)]
    local text = messages[math.random(1, #messages)]
    local getTree = getThingfromPos(config.blockingTreePos)
    
    if item.itemid == config.HallowedAxe then
        if itemEx.itemid == config.blockingTree and getTree.uid then
            if config.onePerQuest then
                for _, pid in ipairs(getPlayersOnline()) do
                    if isInRange(getCreaturePosition(pid), config.areaFromPos, config.areaToPos) then
                        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You must wait until " .. getCreatureName(pid) .. " finish the quest.")
                        doSendMagicEffect(toPosition, CONST_ME_POFF)
                        return false
                    end
                end
            end
            if config.blockingTreePos.y > getPlayerPosition(cid).y then
                doRemoveItem(getTree.uid, 1)
                doCreatureSetNoMove(cid, true)
                doTargetCombatHealth(0, cid, COMBAT_EARTHDAMAGE, -270, -310, CONST_ME_BIGPLANTS)
                moveSouth(cid)
                addEvent(blockingTree, 1000, cid)
            else
                doPlayerSendCancel(cid, "You cannot use this object.")
            end
        
        elseif v then
            
            for _, storaag in ipairs(storages) do
                if getPlayerStorageValue(cid, storaag) > 0 then
                    done = done + 1
                end
            end
            if done >= #storages then

                for _, pid in ipairs(getPlayersOnline()) do
                    if isInRange(getCreaturePosition(pid), config.areaFromPos, config.areaToPos) then
                        doTeleportThing(pid, {x = 1872, y = 1355, z = 9}, true)
                        doSendMagicEffect(getPlayerPosition(pid), CONST_ME_TELEPORT)
                        if config.allInsideGetQuest then
                            setPlayerStorageValue(pid, config.finishStorage, 1)
                            doPlayerSendTextMessage(pid, MESSAGE_EVENT_ADVANCE, "You have finished the Demon oak. Now go get your reward at the gravestone next to the nasty place.")
                       else
                            setPlayerStorageValue(cid, config.finishStorage, 1)
                            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have finished the Demon oak. Now go get your reward at the gravestone next to the nasty place.")
                        end
                    end
                end
            end
            if getPlayerStorageValue(cid, v[1]) < 1 then
                if math.random(1, 100) >= config.chance then
                    oldPos = getPlayerPosition(cid)
                    doTeleportThing(cid, config.demonOakPos, true)
                    doCreatureSay(cid, text, TALKTYPE_ORANGE_2)
                    doTeleportThing(cid, oldPos, true)
                    doTargetCombatHealth(0, cid, COMBAT_EARTHDAMAGE, -270, -310, CONST_ME_BIGPLANTS)
                    for k,s in ipairs(mobs) do
                        poz = mPos[math.random(1, #mPos)]
                        doCreateMonster(s, getClosestFreeTile(cid, poz))
                    end
                else
                    setPlayerStorageValue(cid, itemEx.itemid, 1)
                    doTargetCombatHealth(0, cid, COMBAT_EARTHDAMAGE, -270, -310, CONST_ME_BIGPLANTS)
                    for k,s in ipairs(mobs) do
                        poz = mPos[math.random(1, #mPos)]
                        doCreateMonster(s, getClosestFreeTile(cid, poz))
                    end
                end
            else
                doSendMagicEffect(toPosition, CONST_ME_POFF)
            end
        end
        return true
    end
end

function blockingTree(cid)
    moveSouth(cid)
    doCreatureSetNoMove(cid, false)
    doCreateItem(config.blockingTree, 1, config.blockingTreePos)
    doSendMagicEffect(config.blockingTreePos, CONST_ME_BIGPLANTS)
end

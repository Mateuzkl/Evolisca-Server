local config = {
    chest_id = 18473,
    [30018] = { -- 200 -400
        waves = {
            [1] = {"sea serpent", "hero", "hydra"},
            [2] = {"dragon lord", "hero", "medusa"},
            [3] = {"serpent spawn", "necromancer", "dragon lord"},
            [4] = {"hydra", "frost dragon", "dragon lord"},
            [5] = {"Fury", "hero", "hydra"},
            [6] = {"Fury", "sea serpent", "dragon lord"},
            [7] = {"necromancer", "Medusa", "serpent spawn"},
            [8] = {"dragon lord", "serpent spawn", "hydra"}
        }
    }, 
}


function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not isPlayer(cid) then
        return true
    end

    if getCreatureStorage(cid, PlayerStorageKeys.immue_npc_missions_check) ~= 6 or getCreatureStorage(cid, PlayerStorageKeys.immue_npc_missions_done) >= 1 then
     return true
 end

    local closestFreeTile = getClosestFreeTile(cid, getCreaturePosition(cid))
    local item_uid = config[item.uid]

    local wave = getCreatureStorage(cid, PlayerStorageKeys.immue_npc_third_missions_wave)

    if wave >= 5 then    
    doPlayerAddItem(cid, 27637, 1)
    doCreatureSetStorage(cid, PlayerStorageKeys.immue_npc_missions_done,1)
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You've eliminated all the guards and successfully retrieved the ancient watch. Take it to Captain Thornebark NPC to complete your missions")
     return true
end

if item_uid then
    local mobs = item_uid.waves[math.random(1, #item_uid.waves)]
    doCreatureSetStorage(cid, PlayerStorageKeys.immue_npc_third_missions_wave, getCreatureStorage(cid, PlayerStorageKeys.immue_npc_third_missions_wave)+1)
    for _, s in ipairs(mobs) do
            if (not closestFreeTile) then break end -- break, if there is no free position
            local monster_pos = doCreateMonster(s, {x = math.random(closestFreeTile.x - 2, closestFreeTile.x + 2), y = math.random(closestFreeTile.y - 1, closestFreeTile.y + 1), z = closestFreeTile.z}, false, false, false)
    if (monster_pos == false) then break end -- break if the monster creation failed
         end
     end
     return true
 end

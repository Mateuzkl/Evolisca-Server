local waves = {
    [1] = {"abyssal shadowfiend", "elemental dynamo"},
    [2] = {"grandpa lord", "elemental dynamo"},
    [3] = {"ghazbaran", "mystic conductor"},
    [4] = {"ghazbaran", "abyssal shadowfiend"},
    [5] = {"ghazbaran", "elemental dynamo"},
    [5] = {"abyssal shadowfiend", "mystic conductor"},
    [6] = {"mystic conductor", "grandpa lord"},
    [7] = {"grandpa lord", "ghazbaran"}
}
  
  local mPos = {
    [1] = {x = 17026, y = 16725, z = 11},
    [2] = {x = 17034, y = 16723, z = 11},
    [3] = {x = 17028, y = 16729, z = 11},
    [4] = {x = 17037, y = 16726, z = 11}
}

local config = {
    [23568] = {
        storage = PlayerStorageKeys.free_talent_quest_first_crystal_column,
        message = "You have completed this task and earned a +30 boost in the Consumable Mana/HP Increase talent.",
        spectators_pos = {x = 17022, y = 16718, z = 11},
        boss_spawn = {x = 17017, y = 16719, z = 11}
    },
    [23569] = {
        storage = PlayerStorageKeys.free_talent_quest_second_crystal_column,
        message = "You have completed this task and earned a +30 boost in the Consumable Mana/HP Increase talent.",
        spectators_pos = {x = 17041, y = 16718, z = 11},
        boss_spawn = {x = 17045, y = 16719, z = 11}
    },
    [23570] = {
        storage = PlayerStorageKeys.free_talent_quest_third_crystal_column,
        message = "You have completed this task and earned a +30 boost in the Consumable Mana/HP Increase talent.",
        spectators_pos = {x = 17022, y = 16733, z = 11},
        boss_spawn = {x = 17017, y = 16734, z = 11}
    },
    [23571] = {
        storage = PlayerStorageKeys.free_talent_quest_four_crystal_column,
        message = "You have completed this task and earned a +30 boost in the Consumable Mana/HP Increase talent.",
        spectators_pos = {x = 17041, y = 16733, z = 11},
        boss_spawn = {x = 17042, y = 16737, z = 11}
    }    
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
if isPlayer(cid) then
    local chance = math.random(1,100)
    local item_uid = config[item.uid]
    local specs = getSpectators(item_uid.spectators_pos, 5, 5)
    local teleport = true
    if(specs ~= nil) then
        for _, pid in ipairs(specs) do
            if (isMonster(pid)) then
                teleport = false
                break
            end
        end
    end

        if not (teleport) then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clear the area of all monsters first. Please search thoroughly and eliminate every monster.")
            return true
        end

        if item_uid then
            if getPlayerStorageValue(cid, item_uid.storage) < 1 then
                if(chance <= 5) then 
                local mobs = waves[math.random(1, #waves)]
                    for k,s in ipairs(mobs) do
                        poz = mPos[math.random(1, #mPos)]
                        doCreateMonster(s, getClosestFreeTile(cid, item_uid.boss_spawn))
                    end
                end
            
                --if(chance <= 20) then 
                    local healing_rune_increase = getPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase_quest)
                    local mana_rune_increase = getPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase_quest)
                    setPlayerStorageValue(cid, item_uid.storage, 1)
                    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, item_uid.message)
                    doSendMagicEffect(getPlayerPosition(cid), 351)
                  --  addAttributePoint(cid)
                    setPlayerStorageValue(cid, PlayerStorageKeys.healing_rune_increase_quest, healing_rune_increase + 2)
                    setPlayerStorageValue(cid, PlayerStorageKeys.mana_rune_increase_quest, mana_rune_increase + 2)
            --  end    
                else
                   doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You done from here.")
                end
        end
    end
    return true
end

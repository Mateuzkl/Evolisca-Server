local config = {
    chest_id = 18473,
    loots_container_id = 9075,
    [40121] = { -- 200 -400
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
    [40122] = { -- 400 -600
        waves = {
            [1] = {"Fury", "Iron Servant", "Banshee"},
            [2] = {"Hellspawn", "warlock", "medusa"},
            [3] = {"Banshee", "necromancer", "Golden Servant"},
            [4] = {"Diamond Servant", "Diamond Servant", "warlock"},
            [5] = {"Fury", "Banshee", "Hellspawn"},
            [6] = {"Fury", "warlock", "Hellspawn"},
            [7] = {"Diamond Servant", "Medusa", "Hellspawn"},
            [8] = {"Diamond Servant", "Iron Servant", "Golden Servant"}
        }
    },
    [40123] = {-- 600 -900
        waves = {
            [1] = {"Draken Elite", "Undead Dragon", "Behemoth"},
            [2] = {"Lizard Chosen", "Ghastly Dragon", "Behemoth"},
            [3] = {"Undead Dragon", "Grim Reaper", "Ice Golem"},
            [4] = {"Draken Elite", "Ghastly Dragon", "Grim Reaper"},
            [5] = {"Behemoth", "Grim Reaper", "Frost Maiden"},
            [6] = {"Tundra Troll", "Ghastly Dragon", "Undead Dragon"},
            [7] = {"Grim Reaper", "Draken Elite", "Behemoth"},
            [8] = {"Lizard Chosen", "Tundra Troll", "Grim Reaper"},
            [9] = {"Draken Elite", "Undead Dragon", "Behemoth"}
        }
    },
    [40124] = { --900 -1200
        waves = {
           [1] = {"Golden Lord", "Undead Dragon", "Behemoth"},
           [2] = {"Lich", "Tundra Troll", "Golden Lord"},
           [3] = {"Humongous Fungus", "Grim Reaper", "Spitter"},
           [4] = {"Spitter", "Hideous Fungus", "Lich"},
           [5] = {"Behemoth", "Grim Reaper", "Hellfire Fighter"},
           [6] = {"Tundra Troll", "Golden Lord", "Behemoth"},
           [7] = {"Golden Lord", "Lich", "Hellfire Fighter"},
           [8] = {"Humongous Fungus", "Hideous Fungus", "Spidris"},
           [9] = {"Waspoid", "Spitter", "Crawler"}
       }
   },
    [40125] = { --1200 - 1500
        waves = {
            [1] = {"Plaguesmith", "Elite Spider", "Nerubian"},
            [2] = {"Nerubian", "Golden Lord", "Vexclaw"},
            [3] = {"Vexclaw", "Hideous Fungus", "Elite Spider"},
            [4] = {"Elite Spider", "Plaguesmith ", "Hellfire Fighter"},
            [5] = {"Hellfire Fighter", "Golden Lord", "Elite Spider"},
            [6] = {"Lich", "Plaguesmith", "Nerubian"},
            [7] = {"Nerubian", "Humongous Fungus", "Waspoid"},
            [8] = {"Vexclaw", "Plaguesmith", "Golden Servant"}
        }
    },
    [40126] = { --1500 - 1800
        waves = {
            [1] = {"Rahemos", "Defiler", "Demon"},
            [2] = {"Demon", "dark sorcerer", "Deepling Warrior"},
            [3] = {"Defiler", "dark sorcerer", "Nerubian"},
            [4] = {"Nerubian", "Vexclaw", "Deepling Warrior"},
            [5] = {"Demon", "Demon", "Plaguesmith"},
            [6] = {"dark sorcerer", "dark sorcerer", "Demon"},
            [7] = {"Defiler", "Rahemos", "Deepling Warrior"},
            [8] = {"Rahemos", "Lich", "Rahemos"}
        }
    },
    [40127] = { --1500 - 1800
        waves = {
            [1] = {"Betrayed Wraith", "Juggernaut", "Mutated Visco"},
            [2] = {"Blightwalker", "Sight of Surrender ", "Acid Hydra"},
            [3] = {"Choking Fear", "Feversleep", "Blightwalker"},
            [4] = {"Dark Torturer", "Hellhound", "Mutated Visco"},
            [5] = {"Demon Outcast", "Jungle Warrior", "Ice Lich"},
            [6] = {"Frazzlemaw", "Shenlong", "Acid Hydra"},
            [7] = {"Guzzlemaw", "Jungle Warrior", "Demon Outcast"},
            [8] = {"Hellhound", "Sight of Surrender", "Guzzlemaw"}
        }
    },
}


local chest_loot_table = {
    [40121] ={ 
        rewards = {
            {2160, {15, 30}, 100},{40407, 1, 2}
        }
    },
    [40122] ={ 
        rewards = {
            {2160, {20, 75}, 100},{40407, 1, 2}
        }
    },
    [40123] ={ 
        rewards = {
            {2157, {1, 3}, 100},{40407, {1, 3}, 5},{27598, 1, 1},{21452, 1, 1}
        }
    },
    [40124] ={ 
        rewards = {
            {2157, {1, 3}, 100},{40407, {1, 3}, 4},{27598, 1, 1},{21452, 1, 1}
        }
    },
    [40125] ={ 
        rewards = {
            {2157, {2, 5}, 100},{40407, {1, 4}, 5},{27598, 1, 2},{21452, 1, 1}
        }
    },
    [40126] ={ 
        rewards = {
            {2157, {2, 7}, 100},{40407, {1, 6}, 10},{27598, 1, 2},{21452, 1, 1}
        }
    },
    [40127] ={ 
        rewards = {
            {2157, {3, 8}, 100},{40407, {3, 7}, 10},{27598, 1, 3},{21452, 1, 2}
        }
    },
}
function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not isPlayer(cid) then
        return true
    end
    local item_uid = config[item.aid]
    local playername = getItemAttribute(item.uid, "monster")

    local wave = getItemAttribute(itemEx.uid, "wave") or 0
    if wave == nil then
        wave = getItemInfo(itemEx.itemid).wave
    end

if getCreatureName(cid) ~= playername then
    doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You are not the owner of this chest.")
    return true
end
				if(exhaustion.check(cid, 17200)) then
                    return doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                end
				exhaustion.set(cid, PlayerStorageKeys.module_exhausted, 4)
local specs = getSpectators(getCreaturePosition(cid), 4, 4)
        local done = true
        if(specs ~= nil) then
            for _, pid in ipairs(specs) do
                if (getCreatureStorage(pid, "monsterchest") >= 1) then
                    done = false
                    break
                end
            end

    if(not done) then
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to kill all monster around the box first!")
        return false
    end
end

    if wave >= 5 then
    local chest_t_items = {}
      if chest_loot_table[item.aid].rewards ~= nil then
    local lootBag = doCreateItemEx(config.loots_container_id)
    local player_luck = getPlayerStorageValue(cid, PlayerStorageKeys.player_luck)
    for i = 1, #chest_loot_table[item.aid].rewards do
    local player_chance = chest_loot_table[item.aid].rewards[i][3] + player_luck
            if math.random(1, 100) <= player_chance then
            if tonumber(chest_loot_table[item.aid].rewards[i][2]) == nil then
                local chest_i_amount = math.random(chest_loot_table[item.aid].rewards[i][2][1], chest_loot_table[item.aid].rewards[i][2][2])
                doAddContainerItem(lootBag, chest_loot_table[item.aid].rewards[i][1], chest_i_amount)
                if chest_i_amount > 1 then
                    table.insert(chest_t_items, chest_i_amount .. " " .. getItemInfo(chest_loot_table[item.aid].rewards[i][1]).name)
                else
                    table.insert(chest_t_items, getItemArticleById(chest_loot_table[item.aid].rewards[i][1]) .. " " .. getItemInfo(chest_loot_table[item.aid].rewards[i][1]).name)
                end
            else
                doAddContainerItem(lootBag, chest_loot_table[item.aid].rewards[i][1], chest_loot_table[item.aid].rewards[i][2])
                if chest_loot_table[item.aid].rewards[i][2] > 1 then
                    table.insert(chest_t_items, chest_loot_table[item.aid].rewards[i][2] .. " " .. getItemInfo(chest_loot_table[item.aid].rewards[i][1]).name)
                else
                    table.insert(chest_t_items, getItemArticleById(chest_loot_table[item.aid].rewards[i][1]) .. " " .. getItemInfo(chest_loot_table[item.aid].rewards[i][1]).name)
                end
            end
        end
    end

    doPlayerAddItemEx(cid, lootBag, true) -- The 'true' parameter is to send the bag as an item instead of opening it immediately
    local storage_mount = getPlayerStorageValue(cid, PlayerStorageKeys.shadow_hart_mount_crusd_chest)
     if getPlayerLevel(cid) >= 800 then
     if math.random(1,10000) <= 5 and storage_mount <= 0 then
   doPlayerAddItem(cid, 45786)
   setPlayerStorageValue(cid, storage_mount, 1)
    end
end
    doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Chest Loot: " .. table.concat(chest_t_items, ", "))
end
    doRemoveItem(item.uid, 1)
    return true

end
   local closestFreeTile = getClosestFreeTile(cid, getCreaturePosition(cid))
if item_uid then
    local mobs = item_uid.waves[math.random(1, #item_uid.waves)]
    for _, s in ipairs(mobs) do
            if (not closestFreeTile) then break end -- break, if there is no free position
			if getCreaturePathTo(cid, closestFreeTile, 6) then break end -- break if there is no way from player to monster
            local monster_pos = doCreateMonster(s, {x = closestFreeTile.x, y = closestFreeTile.y, z = closestFreeTile.z}, true, false, false)
			if (monster_pos == false) then break end -- break if the monster creation failed
            doCreatureSetStorage(monster_pos, "monsterchest", 1)
            local tmp = {lookType = getCreatureOutfit(monster_pos).lookType, lookHead = getCreatureOutfit(monster_pos).lookHead, lookBody = getCreatureOutfit(monster_pos).lookBody, lookLegs = getCreatureOutfit(monster_pos).lookLegs, lookFeet = getCreatureOutfit(monster_pos).lookFeet, lookAddons = getCreatureOutfit(monster_pos).lookAddons, lookWings = getCreatureOutfit(monster_pos).lookAura, LookAura = getCreatureOutfit(monster_pos).lookWings, lookShader = 3}
           doItemSetAttribute(itemEx.uid, "wave", wave + 1)
            doCreatureChangeOutfit(monster_pos, tmp)
         end
     end
     return true
 end
 

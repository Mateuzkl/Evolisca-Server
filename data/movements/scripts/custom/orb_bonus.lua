local config = {
	orb_item_aid = 41210,

	orb_extra_loot_storage_time = PlayerStorageKeys.orb_extra_loot_storage_time,
	orb_extra_loot_time = 60,	-- 60 seconds

	orb_extra_exp_storage_time = PlayerStorageKeys.orb_extra_exp_storage_time,
	orb_extra_exp_time = 60,	-- 60 seconds

	orb_player_timer = PlayerStorageKeys.orb_check_storage_time
}

local function doFortitudeCount(cid, count)
	if not isCreature(cid) then
		return true
	end
	if (count > 0) then
 local position = getCreaturePosition(cid)
local spectators = getSpectators(position, 3, 3, false) 	
if(spectators == nil) then 
	return true
end
doSendAuraAnimation(cid, 114, 3)
addEvent(valid(doFortitudeCount), 250, cid, count-1)
	end
	return true
end

local function doFortitudeCountDamage(cid, count)
	if not isCreature(cid) then
		return true
	end
	if (count > 0) then
 local position = getCreaturePosition(cid)
local spectators = getSpectators(position, 3, 3, false) 	
if(spectators == nil) then 
	return true
end

local zone = getTileInfo(getThingPosition(cid))
	if ((zone.protection)) then
		return true
	end
	
for _, pid in ipairs(spectators) do
	if (isMonster(pid)) then
		doTargetCombatHealth(cid, pid, COMBAT_PHYSICALDAMAGE, -getPlayerOrbDamage(cid), -getPlayerOrbDamage(cid), CONST_ME_MAGIC_RED)
		doSendDistanceShoot(thingPos(cid), thingPos(pid), 33)
		doSendMagicEffect(thingPos(pid), 192)
	end
	
end

addEvent(valid(doFortitudeCountDamage), 800, cid, count-1)
	end
	return true
end


local orb_loot_table = {
[8] = {
        orb_rewards = {{2160, {1, 5},100},{40407, 1,100}},-- itemsid, count, chance    
        levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[200] = {

    orb_rewards = {{2160, {1, 10},100},{40407, {1, 2},100}},-- itemsid, count, chance   
    levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[600] = {

    orb_rewards = {{2160, {1, 20},100},{2157, 1,10},{40407, {1, 5},10},{18448, 1, 7}},-- itemsid, count, chance   
    levels_reward = 0
    },
--***********************************************************************************************************************
--***********************************************************************************************************************
[1200] = {

    orb_rewards = {{2157, {1, 3},100},{40407, {1, 10},15},{18448, 1, 7}},-- itemsid, count, chance    
    levels_reward = 0
    },
 --***********************************************************************************************************************
--***********************************************************************************************************************
[1800] = {

    orb_rewards = {{2157, {1, 5},100},{40407, {1, 10},20},{18448, 1, 7}},-- itemsid, count, chance
    levels_reward = 0
    },
    rewards_container_id = 1993
}
function onStepIn(cid, item, position, lastPosition, fromPosition, toPosition, actor)
	if (not isPlayer(cid)) then
		return true
	end
  local from = {x = 1724, y = 46, z = 7}
  local to = {x = 1853, y = 152, z = 7}
  if isInRange(getThingPosition(cid), from, to) and getCreatureStorage(cid, PlayerStorageKeys.immue_npc_missions_check) == 1 then
  	if getCreatureStorage(cid, PlayerStorageKeys.immue_npc_orb_item_done) <= 0 then
  		doCreatureSetStorage(cid, PlayerStorageKeys.immue_npc_orb_item_done, 1)
  	doPlayerAddItem(cid, 26197, 1, true)
  end
  end

	if (item.actionid == config.orb_item_aid) then
		if getPlayerStorageValue(cid, config.orb_player_timer) < os.time() then
			doSendMagicEffect(getPlayerPosition(cid), 2)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "It is not your orb bonus.")
			doPlayerSendChannelMessage(cid, '', "It is not your orb bonus.", TALKTYPE_CHANNEL_MANAGEMENT, 16)
			return true
		end
		local chance = math.random(1, 100)
		if chance >= 1 and chance <= 10 then	-- 10% nothing
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You got from orb bonus nothing this time.")
			doPlayerSetStorageValue(cid, config.orb_player_timer, 0)
--***********************************************************************************************************************************************************************************
--***********************************************************************************************************************************************************************************
		elseif chance >= 11 and chance <= 40 then	-- aura damage
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You got from orb bonus aura damage will help you to kill mobs for 20 seconds.")
			doFortitudeCount(cid, 80)
            doFortitudeCountDamage(cid, 24)
            doPlayerSetStorageValue(cid, config.orb_player_timer, 0)
--***********************************************************************************************************************************************************************************
--***********************************************************************************************************************************************************************************
		elseif chance >= 41 and chance <= 80 then	-- 50% extra loot rate
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You got from orb bonus of 50% extra monsters loot rate for 60 seconds.")
			doPlayerSetStorageValue(cid, config.orb_extra_loot_storage_time, math.floor(os.time() + config.orb_extra_loot_time))
			doPlayerSetStorageValue(cid, config.orb_player_timer, 0)
--***********************************************************************************************************************************************************************************
--***********************************************************************************************************************************************************************************
		elseif chance >= 81 and chance <= 100 then	-- 50% extra exp rate
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You got from orb bonus of 50% extra exp rate for 60 seconds.")
		    doPlayerSetStorageValue(cid, config.orb_extra_exp_storage_time, math.floor(os.time() + config.orb_extra_exp_time))
		    doPlayerSetStorageValue(cid, config.orb_player_timer, 0)
--***********************************************************************************************************************************************************************************
--***********************************************************************************************************************************************************************************
		--[[elseif chance >= 81 and chance <= 100 then	-- items
		local level = 0
		if getPlayerLevel(cid) >= 8 and getPlayerLevel(cid) <= 199 then
			level = 8
		elseif getPlayerLevel(cid) >= 200 and getPlayerLevel(cid) <= 599 then
			level = 200
		elseif getPlayerLevel(cid) >= 600 and getPlayerLevel(cid) <= 1199 then
			level = 600
		elseif getPlayerLevel(cid) >= 1200 and getPlayerLevel(cid) <= 1799 then
			level = 1200
		elseif getPlayerLevel(cid) >= 1800 then
			level = 1800
		end
		local item_uid = orb_loot_table[level]
		local orb_t_items = {}
		local rewards_container = doCreateItemEx(orb_loot_table.rewards_container_id, 1) 
		if item_uid then    
                    for i = 1, #item_uid.orb_rewards do   
                    if math.random(1, 100) <= item_uid.orb_rewards[i][3] then    
                    if tonumber(item_uid.orb_rewards[i][2]) == nil then
                local ch_i_amount = math.random(item_uid.orb_rewards[i][2][1], item_uid.orb_rewards[i][2][2])
                doAddContainerItem(rewards_container, item_uid.orb_rewards[i][1], ch_i_amount)
                if ch_i_amount > 1 then
                    table.insert(orb_t_items, ch_i_amount .. " " .. getItemInfo(item_uid.orb_rewards[i][1]).name)
                else
                    table.insert(orb_t_items, getItemArticleById(item_uid.orb_rewards[i][1]) .. " " .. getItemInfo(item_uid.orb_rewards[i][1]).name)
                end
            else
                doAddContainerItem(rewards_container, item_uid.orb_rewards[i][1], item_uid.orb_rewards[i][2])
                if item_uid.orb_rewards[i][2] > 1 then
                    table.insert(orb_t_items, item_uid.orb_rewards[i][2] .. " " .. getItemInfo(item_uid.orb_rewards[i][1]).name)
                else
                    table.insert(orb_t_items, getItemArticleById(item_uid.orb_rewards[i][1]) .. " " .. getItemInfo(item_uid.orb_rewards[i][1]).name)
                end
            end
        end
    end
end
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Orb Loot: " .. table.concat(orb_t_items, ", "))
			doPlayerAddItemEx(cid, rewards_container, true)
		    doPlayerSetStorageValue(cid, config.orb_extra_exp_storage_time, math.floor(os.time() + config.orb_extra_exp_time))
		    doPlayerSetStorageValue(cid, config.orb_player_timer, 0)]]--
		end
		doRemoveItem(item.uid)
	end
	return true
end

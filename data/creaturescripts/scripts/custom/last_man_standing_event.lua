local function loseOnLMSArena(cid)
    kickPlayerFromLMSArea(cid)
    doCreatureAddHealth(cid, getCreatureMaxHealth(cid))
    doCreatureAddMana(cid, getCreatureMaxMana(cid))
	doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "[Last Man Standing Event]: You have been killed.")
    setPlayerStorageValue(cid, LMS_JOIN, 0)
    local players = getLMSEventPlayers()
    if (#players <= 1) then
        local winner = players[1]
        if (winner) then
            doPlayerAddItem(winner, 40868, 6, true)
            doCreatureAddHealth(winner, getCreatureMaxHealth(winner))
            doCreatureAddMana(winner, getCreatureMaxMana(winner))
            local chance = math.random(1,100)
                if(not canPlayerRideMount(winner, 170)) then        
                if(chance < 5) then
                doPlayerAddMount(winner, 170)
                doGratz(winner)
                addAttributePoint(winner)
                doPlayerSendTextMessage(winner, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Eventide Nandu mount!")
              end
            end  
            if(not canPlayerWearOutfitId(winner,22, 3)) then       
                if(chance < 5) then
                doGratz(winner)
                doPlayerAddItem(winner, 10127, 1)
                doPlayerSendTextMessage(winner, MESSAGE_INFO_DESCR, "Congratulations! You have get golden warrior trophy!")
              end
            end
            if(chance < 5) then
                doGratz(winner)
                addAttributePoint(winner)
                doPlayerSendTextMessage(winner, MESSAGE_INFO_DESCR, "Congratulations! You have win 1 talent point!")
            end
           --[[ if getPlayerLevel(winner) >= 1000 and getPlayerLevel(winner) < 2000 then
                doPlayerAddLevel(winner, 5)
            elseif getPlayerLevel(winner) >= 2000 and getPlayerLevel(winner) < 3000 then
                doPlayerAddLevel(winner, 3)
            elseif getPlayerLevel(winner) >= 3000 then
                doPlayerAddLevel(winner, 1)
            end]]
            
            setPlayerStorageValue(winner, LMS_JOIN, 0)
			doPlayerSendTextMessage(winner, MESSAGE_EVENT_ADVANCE, "[Last Man Standing Event]: You won.")
			doBroadcastMessage("[Last Man Standing Event]: " .. getCreatureName(winner) .. " won.")
			for _, pid in ipairs(getPlayersOnline()) do
				doPlayerSendChannelMessage(pid, '', "[Last Man Standing Event]: " .. getCreatureName(winner) .. " won.", TALKTYPE_CHANNEL_RN, 15)			 
			end
            for _, pid in ipairs(getPlayersOnline()) do
                if getPlayerLMSEventStatus(pid) > 0 then
                    kickPlayerFromLMSArea(pid)
                    setPlayerStorageValue(pid, LMS_JOIN, 0)
                end
            end
        end
        doSetStorage(LMS_STATUS, 0)
        doSetStorage(LMS_PLAYERS_NUMBER, LMS_DEFAULT_NUMBER_OF_PLAYERS)
    end
end
 
function onStatsChange(target, cid, changetype, combat, value)
    if isPlayer(target) then 
        if getPlayerStorageValue(target, LMS_JOIN) == 1 then 
            if (getStorage(LMS_STATUS) == 1) then 
                return false 
            end
        end 
    end
    corpse_ids = {
        [0] = 3065, -- female
        [1] = 3058 -- male
    }
    if ((isInRange(getThingPosition(target), LMS_spawnFromPosition, LMS_spawnToPosition) and changetype == STATSCHANGE_HEALTHLOSS and math.abs(value) >= getCreatureHealth(target))) then 
        lose = addEvent(loseOnLMSArena, 1, target)
        corpse = doCreateItem(corpse_ids[getPlayerSex(cid)], 1, getThingPos(target))
        doCreateItem(2016, 2, getThingPos(target))
        doItemSetAttribute(corpse, "description", "You recognize "..getCreatureName(target)..". Killed by "..(isMonster(target) and "a "..string.lower(getCreatureName(cid)) or isCreature(cid) and getCreatureName(cid) or "a field item")..".\n[Last Man Standing Event]") 
        return false
    end
    return true
end
 
function onTarget(cid, target)
    if isPlayer(target) then
        if getPlayerStorageValue(target, LMS_JOIN) == 1 then
            if getStorage(LMS_STATUS) == 1 then
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "[Last Man Standing Event]: Wait until the start.")
                return false
            end
        end
    end
    return true
end

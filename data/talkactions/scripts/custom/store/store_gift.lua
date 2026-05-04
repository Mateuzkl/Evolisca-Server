function onSay(cid, words, param, channel)
    local points = getPlayerPoints(cid)
    local premiumPoints = getPlayerPoints(cid)
    local t = string.explode(param, ",")
    local player, pid = getPlayerByName(t[1]), getPlayerByNameWildcard(t[1])
    local reward = tonumber(t[2])
    local count = tonumber(t[3])

    if param == "" then
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end
      
    if t[1] == "" then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end
  
    if player == cid then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot gift yourself.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end

    if reward == null then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You didn't buy any item.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end


    if (not pid or (isPlayerGhost(pid) and getPlayerGhostAccess(pid) > getPlayerGhostAccess(cid))) then   
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Player does not exist.") 
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints) 
        return true  
    end

    if count == null then
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have to set item count more than 0.")
        return true
    end

    if count > 100 then
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You cannot buy more than 100x from this item.")
        return true
    end

    if (getPlayerFreeCap(player) < 100) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Please make sure that "..t[1].." has free capacity.")
        doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Please make sure that you have free capacity because " .. getPlayerName(cid) .. " trying to send items to you.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end

    local x = getAllContainerFree(player)
    if x < 1 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE,"Please make sure that "..t[1].." has free slots.")
        doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE,"Please make sure that you have free slots because " .. getPlayerName(cid) .. " trying to send items to you.")
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end

-- PREMIUM DAYS --
-- 5 DAYS
    if reward == 1 then  
        if (points >= 250) then
            if getPlayerPremiumDays(player) < 360 then
                local payment = points - 250
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(player, 5)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 5 premium days to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " added 5 premium days to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to player "..t[1]..".")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- 10 DAYS
    elseif (reward == 2) then
        if (points >= 480) then
            if getPlayerPremiumDays(player) < 360 then
                local payment = points - 480
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(player, 10)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 10 premium days to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " added 10 premium days to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to player "..t[1]..".")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- 30 DAYS
    elseif (reward == 3) then
        if (points >= 1300) then
            if getPlayerPremiumDays(player) < 360 then
                local payment = points - 1300
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(player, 30)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 30 premium days to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " added 30 premium days to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to player "..t[1]..".")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- 360 DAYS        
    elseif (reward == 4) then
        if getPlayerPremiumDays(player) < 360 then
            if (points >= 17000) then
                local payment = points - 17000
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(player, 360)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 360 premium days to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " added 360 premium days to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to player "..t[1]..".")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
    end

-- MOUNTS --
-- ???
    elseif reward == 5 then 
        if (points >= 900) then
            if (not canPlayerRideMount(player, 67)) then
                local payment = points - 900
                setPlayerPoints(cid, payment)
                doPlayerAddMount(player, 67)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have unlocked Floating Kashmir mount for 900 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Floating Kashmir mount to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this mount .")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 6) then
        if (points >= 900) then
            if (not canPlayerRideMount(player, 66)) then
                local payment = points - 900
                setPlayerPoints(cid, payment)
                doPlayerAddMount(player, 66)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have unlocked Magic Carpet mount for 900 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Magic Carpet mount to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 7) then
        if (points >= 660) then
            if (not canPlayerRideMount(player, 72)) then
                local payment = points - 660
                setPlayerPoints(cid, payment)
                doPlayerAddMount(player, 72)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have unlocked Shadow Hart mount for 660 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Shadow Hart mount to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 8) then
        if (points >= 660) then
            if (not canPlayerRideMount(player, 73)) then
                local payment = points - 660
                setPlayerPoints(cid, payment)
                doPlayerAddMount(player, 73)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have unlocked Black Stag mount for 660 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Black Stag mount to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 9) then
        if (points >= 660) then
            if (not canPlayerRideMount(player, 74)) then
                local payment = points - 660
                setPlayerPoints(cid, payment)
                doPlayerAddMount(player, 74)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have unlocked Emperor Deer mount for 660 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Black Stag mount to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 10) then
        if (points >= 900) then
            if (not canPlayerRideMount(player, 65)) then
                local payment = points - 900
                setPlayerPoints(cid, payment)
                doPlayerAddMount(player, 65)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have unlocked Flying Divan mount for 900 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Flying Divan mount to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end

-- OUTFITS --
-- ???
    elseif reward == 11 then
        if (points >= 570) then
            if not canPlayerWearOutfitId(player,28, 3) then  
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(player, 28, 3)
                doCreatureSetStorage(cid, 83994, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "you have unlocked Full Retro Warrior Outfit for 570 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Full Retro Warrior Outfit to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 12) then
        if (points >= 570) then
            if not canPlayerWearOutfitId(player,29, 3) then
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(player, 29, 3)
                doCreatureSetStorage(cid, 83395, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "you have unlocked Full Retro Summoner Outfit for 570 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Full Retro Summoner Outfit to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 13) then
        if (points >= 800) then
            if not canPlayerWearOutfitId(player,27, 3) then
                local payment = points - 800
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(player, 27, 3)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "you have unlocked Full Golden Outfit for 800 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Full Golden Outfit to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 14) then
        if (points >= 570) then
            if not canPlayerWearOutfitId(player,26, 3) then
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(player, 26, 3)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "you have unlocked Full Rascoohan Outfit for 570 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Full Rascoohan Outfit to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 15) then
        if (points >= 570) then
            if not canPlayerWearOutfitId(player,32, 3) then
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(player, 32, 3)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "you have unlocked Full Rune Master for 570 points to "..t[1]..".")
                doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "Congratulations," .. getPlayerName(cid) .. " unlocked Full Rune Master Outfit to you.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, ""..t[1].." have already unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end

-- ITEMS --
-- ???
    elseif reward == 16 then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40808, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich helmet to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich helmet to you.")
        else
           doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 17) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40809, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich armor to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich armor to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 18) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40819, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich legs to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich legs to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 19) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40820, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich boots to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich boots to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 20) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40821, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich shield to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich shield to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 21) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 16112, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich spellbook to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich spellbook to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 22) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 37456, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich ring to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich ring to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 23) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40857, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich amulet to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich amulet to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 24) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40822, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich sword to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich sword to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 25) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40848, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich crossbow to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich crossbow to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 26) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40825, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich wand to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased rich wand to you.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end

-- OTHERS
-- ???
    elseif reward == 27 then
        if (points >= count *70) then
            local payment = points - (count*70)
            doPlayerAddItem(player, 41046, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x remove upgraded stone to "..t[1].." for "..count *70 .." points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased "..count.."x remove upgraded stone to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 28) then
        if (points >= count *66) then
            local payment = points - (count*66)
            doPlayerAddItem(player, 41051, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x Super upgradestone to "..t[1].." for "..count *66 .." points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased "..count.."x Super upgradestone to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 29) then
        if (points >= count *250) then
            local payment = points - (count*250)
            doPlayerAddItem(player, 41045, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x Loot potion to "..t[1].." for "..count *250 .." points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased "..count.."x Loot potion to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 30) then
        if (points >= count *250) then
            local payment = points - (count*250)
            doPlayerAddItem(player, 41044, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x Exp potion to "..t[1].." for "..count *250 .." points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased "..count.."x Exp potion to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 31) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 41057, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Alchemist's Scepter to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased Alchemist's Scepter to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 32) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40843, 1)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Collector GEM to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased Collector GEM to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 33) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40840, 1)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Clock GEM to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased Clock GEM to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 34) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 40841, 1)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Reflect GEM to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased Reflect GEM to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 35) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(player, 13529, 1)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Spawn Parchment to "..t[1].." for 250 points.")
            doPlayerSendTextMessage(player, MESSAGE_EVENT_ADVANCE, "" .. getPlayerName(cid) .. " purchased Spawn Parchment to you.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
        return true
    end
    return true
end

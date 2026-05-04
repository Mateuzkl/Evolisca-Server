function onSay(cid, words, param, channel)
    local points = getPlayerPoints(cid)
    local premiumPoints = getPlayerPoints(cid)
    local params = string.explode(param, ",")
    local reward = tonumber(params[1])
    local count = tonumber(params[2])
    local slotcount = count/100

    if param == "" then
        doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
        return true
    end

    if reward == null then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You didn't buy any item.")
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

    if (getPlayerFreeCap(cid) < 100) then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Please make sure that you have free capacity.")
        return true
    end

    local x = getAllContainerFree(cid)
    if x < 1 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Please make sure that you have free slots.")
        return true
    end

-- PREMIUM DAYS --
-- 5 DAYS
    if reward == 1 then  
        if (points >= 250) then
            if getPlayerPremiumDays(cid) < 360 then
                local payment = points - 250
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(cid, 5)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 5 premium days to your account..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to your account.")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- 10 DAYS
    elseif (reward == 2) then
        if (points >= 480) then
            if getPlayerPremiumDays(cid) < 360 then
                local payment = points - 480
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(cid, 10)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 10 premium days to your account..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to your account.")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- 30 DAYS
    elseif (reward == 3) then
        if (points >= 1300) then
            if getPlayerPremiumDays(cid) < 360 then
                local payment = points - 1300
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(cid, 30)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 30 premium days to your account..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to your account.")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- 360 DAYS
    elseif (reward == 4) then
        if (points >= 17000) then
            if getPlayerPremiumDays(cid) < 365 then
                local payment = points - 17000
                setPlayerPoints(cid, payment)
                doPlayerAddPremiumDays(cid, 360)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have added 360 premium days to your account..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You can't add more than 360 premium days to your account.")
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- MOUNTS --
-- ???
    elseif reward == 5 then 
        if (points >= 900) then
            if (not canPlayerRideMount(cid, 67)) then
                local payment = points - 900
                setPlayerPoints(cid, payment)
                doPlayerAddMount(cid, 67)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Floating Kashmir mount.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked that mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 6) then
        if (points >= 900) then
            if (not canPlayerRideMount(cid, 66)) then
                local payment = points - 900
                setPlayerPoints(cid, payment)
                doPlayerAddMount(cid, 66)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Magic Carpet mount..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked that mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 7) then
        if (points >= 660) then
            if (not canPlayerRideMount(cid, 72)) then
                local payment = points - 660
                setPlayerPoints(cid, payment)
                doPlayerAddMount(cid, 72)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Shadow Hart mount..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked that mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 8) then
        if (points >= 660) then
            if (not canPlayerRideMount(cid, 73)) then
                local payment = points - 660
                setPlayerPoints(cid, payment)
                doPlayerAddMount(cid, 73)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Black Stag mount..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked that mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 9) then
        if (points >= 660) then
            if (not canPlayerRideMount(cid, 74)) then
                local payment = points - 660
                setPlayerPoints(cid, payment)
                doPlayerAddMount(cid, 74)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Emperor Deer mount..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked that mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 10) then
        if (points >= 900) then
            if (not canPlayerRideMount(cid, 65)) then
                local payment = points - 900
                setPlayerPoints(cid, payment)
                doPlayerAddMount(cid, 65)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have unlocked Flying Divan mount..")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked that mount.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- OUTFITS --
-- ???
    elseif reward == 11 then
        if (points >= 570) then
            if not canPlayerWearOutfitId(cid,28, 3) then  
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(cid, 28, 3)
                doCreatupremiumPointstorage(cid, 83994, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Full Retro Warrior Outfit.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 12) then
        if (points >= 570) then
            if not canPlayerWearOutfitId(cid,29, 3) then
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(cid, 29, 3)
                doCreatupremiumPointstorage(cid, 83395, 1)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Full Retro Summoner Outfit.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 13) then
        if (points >= 800) then
            if not canPlayerWearOutfitId(cid,27, 3) then
                local payment = points - 800
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(cid, 27, 3)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Full Golden Outfit.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 14) then
        if (points >= 570) then
            if not canPlayerWearOutfitId(cid,26, 3) then
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(cid, 26, 3)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Full Rascoohan Outfit.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked this outfit.")
                doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            end
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 15) then
        if (points >= 570) then
            if not canPlayerWearOutfitId(cid,32, 3) then
                local payment = points - 570
                setPlayerPoints(cid, payment)
                doPlayerAddOutfitId(cid, 32, 3)
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Full Rune Master.")
            else
                doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You already have unlocked this outfit.")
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
            doPlayerAddItem(cid, 40808, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich helmet for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 17) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40809, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich armor for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 18) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40819, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich legs for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 19) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40820, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich boots for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 20) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40821, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich shield for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 21) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 16112, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich spellbook for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 22) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 37456, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich ring for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 23) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40857, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich amulet for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 24) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40822, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich sword for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 25) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40848, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich crossbow for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 26) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40825, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased rich wand for 250 points.")
        else
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- OTHERS
-- ???
    elseif reward == 27 then
        if (points >= count*70) then
            local payment = points - (count*70)
            doPlayerAddItem(cid, 41046, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x remove upgraded stone for "..count *70 .." points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 28) then
        if (points >= count *60) then
            local payment = points - (count*60)
            doPlayerAddItem(cid, 41051, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x Super upgradestone for "..count *60 .." points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 29) then
        if (points >= count *250) then
            local payment = points - (count*250)
            doPlayerAddItem(cid, 41045, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x Loot potion for "..count *250 .." points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 30) then
        if (points >= count *250) then
            local payment = points - (count*250)
            doPlayerAddItem(cid, 41044, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased "..count.."x Exp potion for "..count *250 .." points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 31) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 41057, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Alchemist's Scepter for 250 points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 32) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40843, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Collector GEM for 250 points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 33) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40840, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Clock GEM for 250 points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 34) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 40841, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Reflect GEM for 250 points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
-- ???
    elseif (reward == 35) then
        if (points >= 250) then
            local payment = points - 250
            doPlayerAddItem(cid, 13529, count)
            setPlayerPoints(cid, payment)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have purchased Spawn Parchment for 250 points.")
        else
            doSendPlayerExtendedOpcode(cid, 52, premiumPoints)
            doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have enough premium points.")
        end
        return true
    end
    return true
end

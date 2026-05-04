local outfit_list = {
    {127, 3, 679245},  -- Beekeeper Outfit
    {110, 3, 679246},  -- Jersey Outfit
    {102, 3, 679247}   -- Sun Priest Outfit
}

local mount_list = {
    {id = 217, name = "Night Locust"},
    {id = 218, name = "Leaf Locust"},
    {id = 219, name = "Pearl Locust"}
}

local aura_list = {
    {id = 38, name = "Void Aura"},
    {id = 39, name = "Storm Aura"},
    {id = 43, name = "Flame Aura"}
}

local COMMON_REWARDS = {
    {type = "item", id = 40407, count = 100, chance = 50}, -- star coins
    {type = "item", id = 46227, count = 1, chance = 25},  -- roulette token
    {type = "item", id = 41044, count = 1, chance = 25},  -- exp potion
    {type = "item", id = 41045, count = 1, chance = 25},  -- loot potion
    {type = "item", id = 45940, count = 1, chance = 25},  -- healing potion
    {type = "item", id = 45939, count = 1, chance = 25},  -- damage reduction potion
    {type = "item", id = 45938, count = 1, chance = 25},  -- damage increase potion 
    {type = "item", id = 45944, count = 1, chance = 25},  -- penetration potion
    {type = "item", id = 40833, count = 1, chance = 20}, -- bounce monster stones
    {type = "item", id = 24776, count = 1, chance = 20}, -- stamina refill
    {type = "item", id = 45916, count = 1, chance = 10}, -- roulette exp potion
    {type = "item", id = 46047, count = 1, chance = 20}, -- bloodforge helmet
    {type = "item", id = 46048, count = 1, chance = 20}, -- bloodforge armor
    {type = "item", id = 46049, count = 1, chance = 20}, -- bloodforge legs
    {type = "item", id = 46050, count = 1, chance = 20}, -- bloodforge boots
    {type = "outfit", chance = 5},
    {type = "mount", chance = 3},
    {type = "aura", chance = 2},
    {type = "level", chance = 10}
}

-- helper functions
local function getRandomOutfit(player)
    local available = {}
    for _, outfit in ipairs(outfit_list) do
        if not canPlayerWearOutfitId(player, outfit[1], outfit[2]) then
            table.insert(available, outfit)
        end
    end
    return (#available > 0) and available[math.random(#available)] or nil
end

local function getRandomMount(player)
    local available = {}
    for _, mount in ipairs(mount_list) do
        if not canPlayerRideMount(player, mount.id) then
            table.insert(available, mount)
        end
    end
    return (#available > 0) and available[math.random(#available)] or nil
end

local function getRandomAura(player)
    local available = {}
    for _, aura in ipairs(aura_list) do
        if not canPlayerWearAura(player, aura.id) then
            table.insert(available, aura)
        end
    end
    return (#available > 0) and available[math.random(#available)] or nil
end

function onStepIn(cid, item, position, fromPosition)
    if not isPlayer(cid) then return true end

    local rewardMessage = ""
    local given = false

    -- Try to give one reward only
    for i = 1, #COMMON_REWARDS do
        local reward = COMMON_REWARDS[math.random(#COMMON_REWARDS)]
        if math.random(100) <= reward.chance then
            if reward.type == "item" then
                doPlayerAddItem(cid, reward.id, reward.count)
                rewardMessage = "You received: " .. reward.count .. "x " .. getItemNameById(reward.id)
                given = true

            elseif reward.type == "outfit" then
                local outfit = getRandomOutfit(cid)
                if outfit then
                    doPlayerAddOutfitId(cid, outfit[1], outfit[2])
                    setPlayerStorageValue(cid, outfit[3], 1)
                    setPlayerStorageValue(cid, 470000 + outfit[1], bit.lshift(outfit[1], 16))
                    addAttributePoint(cid)
                    rewardMessage = "You unlocked: " .. GetOutfitName(outfit[1]) .. " Outfit +2 Talent Points"
                    given = true
                end

            elseif reward.type == "mount" then
                local mount = getRandomMount(cid)
                if mount then
                    doPlayerAddMount(cid, mount.id)
                    addAttributePoint(cid)
                    rewardMessage = "You unlocked: " .. mount.name .. " Mount"
                    given = true
                end

            elseif reward.type == "aura" then
                local aura = getRandomAura(cid)
                if aura then
                    doPlayerAddAura(cid, aura.id)
                    addAttributePoint(cid)
                    rewardMessage = "You unlocked: " .. aura.name .. " Aura"
                    given = true
                end

            elseif reward.type == "level" then
                doPlayerAddLevel(cid, 1)
                rewardMessage = "You gained +1 Level"
                given = true
            end

            if given then break end
        end
    end

    if given then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, rewardMessage)
        doCreatureSetStorage(cid, PlayerStorageKeys.how_many_done_solo_maza, getCreatureStorage(cid, PlayerStorageKeys.how_many_done_solo_maza) + 1)
    else
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You did not receive any reward this time.")
    end

    doTeleportToTemple(cid)
    return true
end

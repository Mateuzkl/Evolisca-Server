local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

function onCreatureAppear(cid) npcHandler:onCreatureAppear(cid) end
function onCreatureDisappear(cid) npcHandler:onCreatureDisappear(cid) end
function onCreatureSay(cid, type, msg) npcHandler:onCreatureSay(cid, type, msg) end
function onThink() npcHandler:onThink() end

-- Config: Boss days and names
local weekly = {
    ["Friday"] = "Hunter of Zviath",
    ["Saturday"] = "Skalon",
    ["Sunday"] = "Frostbite Leviathan"
}

local newBosses = {
    ["Hunter of Zviath"] = GlobalStorageKeys.zviath_boss,
    ["Skalon"] = GlobalStorageKeys.skalon_boss,
    ["Frostbite Leviathan"] = GlobalStorageKeys.leviathan_boss
}

local weeklyBossesPos = {x = 819, y = 877, z = 7}
local weeklySpawnString = " makes his weekly appearance at the dimensional portal!"

-- Cost and storage keys
local CHARGE_COST = {
    {itemId = 40407, count = 1000}, -- Star Coin
    {itemId = 2157, count = 1000}, -- Gold Nugget
    {itemId = 40904, count = 10}   -- Golden Token
}
local CHARGE_STORAGE = PlayerStorageKeys.enter_weekly_bosses_area
local GLOBAL_COUNT_STORAGE = GlobalStorageKeys.weekly_bosses_pay
local PLAYER_HAS_CONTRIBUTED = PlayerStorageKeys.weekly_bosses_has_contributed
local REQUIRED_PLAYERS = 10

-- Allowed days: Friday, Saturday, Sunday
local allowedDays = {
    [5] = true, -- Friday
    [6] = true, -- Saturday
    [0] = true  -- Sunday
}

function removeWeeklyBoss(bossName, bossStorage)
    local boss = getCreatureByName(bossName)
    if boss then
        doRemoveCreature(boss)
        doSetStorage(bossStorage, 0)
        doBroadcastMessage("[Boss]: " .. bossName .. " has been removed from the dimensional portal!")
    end
    -- Clear all charges and contributions
    db.executeQuery("UPDATE `player_storage` SET `value` = 0 WHERE `key` = " .. PLAYER_HAS_CONTRIBUTED)
    db.executeQuery("UPDATE `player_storage` SET `value` = 0 WHERE `key` = " .. CHARGE_STORAGE)
end

local function startweeklybosses()
    local weekday = os.date("%A")
    local bossName = weekly[weekday]

    if not bossName then
        print("[Weekly Boss] No boss is assigned for today (" .. weekday .. "). Event skipped.")
        return false
    end

    if getStorage(newBosses[bossName]) ~= 1 then
        local cid = doCreateMonster(bossName, weeklyBossesPos, false, false)
        if cid then
            doBroadcastMessage("[Boss]: " .. bossName .. weeklySpawnString)
            for _, name in pairs(weekly) do
                if name ~= bossName then
                    doSetStorage(newBosses[name], -1)
                end
            end
            doSetStorage(newBosses[bossName], 1)
            addEvent(removeWeeklyBoss, 2 * 60 * 60 * 1000, bossName, newBosses[bossName])
            return true
        else
            print("[Weekly Boss] Failed to create monster: " .. bossName)
        end
    else
        print("[Weekly Boss] Boss already spawned today: " .. bossName)
    end

    return false
end

-- Greet logic with weekend and level check
npcHandler:setCallback(CALLBACK_GREET, function(cid)
    local day = os.date("*t").wday - 1
    if not allowedDays[day] then
        npcHandler:say("Sorry, I only talk on Friday, Saturday, and Sunday.", cid)
        return false
    end
    if getPlayerLevel(cid) < 2500 then
        npcHandler:say("You must be at least level 2500 to speak with me.", cid)
        return false
    end
    npcHandler:say("Hello! It's the weekend, I'm available for a chat.", cid)
    return true
end)

function creatureSayCallback(cid, type, msg)
    if not npcHandler:isFocused(cid) then return false end

    msg = msg:lower()

    if msgcontains(msg, "job") then
        npcHandler:say("I rest during the week, but on weekends, I talk!", cid)

    elseif msgcontains(msg, "charges") then
        if getPlayerStorageValue(cid, PLAYER_HAS_CONTRIBUTED) == 1 then
            npcHandler:say("You have already contributed for this week's boss. Let others help too!", cid)
            npcHandler:releaseFocus(cid)
            return true
        end

        for _, cost in ipairs(CHARGE_COST) do
            if getPlayerItemCount(cid, cost.itemId) < cost.count then
                npcHandler:say("You don't have enough resources to buy a charge.", cid)
                npcHandler:releaseFocus(cid)
                return true
            end
        end

        -- Remove payment
        for _, cost in ipairs(CHARGE_COST) do
            doPlayerRemoveItem(cid, cost.itemId, cost.count)
        end

        setPlayerStorageValue(cid, CHARGE_STORAGE, 1)
        setPlayerStorageValue(cid, PLAYER_HAS_CONTRIBUTED, 1)

        npcHandler:say("Thank you for your contribution! You now have a charge to enter the Weekly Bosses.", cid)

        -- Update global count
        local current = getGlobalStorageValue(GLOBAL_COUNT_STORAGE)
        if current < 0 then current = 0 end
        current = current + 1
        if current > REQUIRED_PLAYERS then current = REQUIRED_PLAYERS end
        setGlobalStorageValue(GLOBAL_COUNT_STORAGE, current)

        if current >= REQUIRED_PLAYERS then
            if startweeklybosses() then
                setGlobalStorageValue(GLOBAL_COUNT_STORAGE, 0)
                npcHandler:say("10 players have contributed. The Weekly Boss has been summoned!", cid)
            else
                npcHandler:say("Failed to start the boss. Try again later.", cid)
            end
        end

        npcHandler:releaseFocus(cid)

    elseif msgcontains(msg, "bye") then
        npcHandler:say("Goodbye!", cid)
        npcHandler:releaseFocus(cid)

    else
        npcHandler:say("Enjoy your weekend!", cid)
    end

    return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new())

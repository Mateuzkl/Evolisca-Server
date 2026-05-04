local config = {
    storage = 45392,
    exstorage = 40822,
    ["Monday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    },
    ["Tuesday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    },
    ["Wednesday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    },
    ["Thursday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    },
    ["Friday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    },
    ["Saturday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    },
    ["Sunday"] = {
        {itemid = 26029, count = math.random(25, 100), vocations = {1,5,9}},
        {itemid = 8473, count = math.random(25, 100), vocations = {2,6,10}},
        {itemid = 26030, count = math.random(25, 100), vocations = {3,7,11}},
        {itemid = 2157, count = math.random(25, 100), vocations = {4,8,12}}
    }
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    local currentDay = os.date('%A')
    local days = config[currentDay]

    if getPlayerStorageValue(cid, config.storage) == tonumber(os.date("%w")) and getPlayerStorageValue(cid, config.exstorage) > os.time() then
        return doCreatureSay(cid, "The chest is empty, come back tomorrow for a new reward.", TALKTYPE_ORANGE_1)
    end

    for _, reward in ipairs(days) do
        local info, count = reward.itemid, reward.count
        local itemName = getItemInfo(info).name

        if count >= 1 then
            text = count .. " " .. itemName
        else
            text = getItemArticleById(info) .. " " .. itemName
        end

        local vocationMatch = false
            if isInArray(reward.vocations, getPlayerVocation(cid)) then
                vocationMatch = true
        end

        if vocationMatch then
            local itemx = doCreateItemEx(info, count)
            if doPlayerAddItemEx(cid, itemx) ~= RETURNVALUE_NOERROR then
                doSendMagicEffect(getPlayerPosition(cid), CONST_ME_POFF)
                local weight = math.floor(getItemInfo(info).weight * count)
                text = "You have found a reward weighing " .. weight .. " oz. It is too heavy or you do not have enough space."
                else
                    text = "You have received " .. text .. "."
                    setPlayerStorageValue(cid, config.storage, tonumber(os.date("%w")))
                    setPlayerStorageValue(cid, config.exstorage, os.time() + 24 * 60 * 60)
                end

                doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, text)
                return true
            end
        end
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "There is no reward available for your vocation today.")
        return true
    end
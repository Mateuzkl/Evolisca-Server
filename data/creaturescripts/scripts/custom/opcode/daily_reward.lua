local config = {
    storage = PlayerStorageKeys.daily_reward_module,
    exstorage = PlayerStorageKeys.daily_reward_module_exhus,
    days = {
        ["Monday"] = {{itemid = 2160, count = {10, 10}}},
        ["Tuesday"] = {{itemid = 2160, count = {50, 50}}},
        ["Wednesday"] = {{itemid = 41197, count = {1, 1}}},
        ["Thursday"] = {{itemid = 2157, count = {1, 1}}},
        ["Friday"] = {{itemid = 2157, count = {2, 2}}},
        ["Saturday"] = {{itemid = 15434, count = {1,1}}},
        ["Sunday"] = {{itemid = 40964, count = {1}}}
    }
}

function onExtendedOpcode(cid, opcode, buffer)
    -- Decode the JSON data received in 'buffer'
    local json_data = json.decode(buffer)
    if not json_data then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Invalid data received.")
        return true
    end

    local action = json_data["action"]
    local data = tonumber(json_data["data"])

    if action == "calim" then
        local today = os.date("%A")
        local dayIndex = tonumber(os.date("%w"))

        if getPlayerStorageValue(cid, config.storage) == dayIndex and getPlayerStorageValue(cid, config.exstorage) > os.time() then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have already claimed your reward today. Come back tomorrow!")
            return true
        end

        if data ~= dayIndex then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "The reward day does not match. Please try again on the correct day.")
            return true
        end

        local todayRewards = config.days[today]
        if not todayRewards then
            doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "No rewards available for today.")
            return true
        end

        local reward = todayRewards[math.random(#todayRewards)]
        local count = reward.count[2] and math.random(reward.count[1], reward.count[2]) or reward.count[1]
        local item = doCreateItemEx(reward.itemid, count)
        local itemInfo = getItemInfo(reward.itemid)
        local text

        -- Check player capacity and add item
        if count > 1 then
            text = count .. " " .. itemInfo.plural
        else
            text = "You have found a reward weighing " .. getItemWeight(item) .. " oz. It is too heavy or you don't have enough space."
        end

        doPlayerAddItemEx(cid, item)
        text = "You have received " .. text .. "."
        setPlayerStorageValue(cid, config.storage, dayIndex)
        setPlayerStorageValue(cid, config.exstorage, os.time() + 24 * 60 * 60)

        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, text)
        local jsonData = json.encode({
            action = "OpenDailyWindow"
        })

        -- Send JSON data to client
        doSendPlayerExtendedOpcode(cid, 207, jsonData)
    end

    return true
end

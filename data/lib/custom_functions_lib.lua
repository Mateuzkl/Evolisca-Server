function addAttributePoint(cid)
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_storage) + 1) -- add attribute points
    setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage) + 1) -- add total attribute points
    doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have gained an talent point.")
end

function getPlayerPoints(cid)
    local info = db.getResult("SELECT `premium_points` FROM `accounts` WHERE `id` = " .. getPlayerAccountId(cid) .. " LIMIT 1")
        if info:getID() ~= LUA_ERROR then
        local points = info:getDataInt("premium_points")
        info:free()
        return points
    end
     return LUA_ERROR
end

function setPlayerPoints(cid, count)
    return db.executeQuery("UPDATE `accounts` SET `premium_points` = ".. count .." WHERE `id` = " .. getPlayerAccountId(cid) .. ";")
end

function removePlayerPoints(cid, count)
    return db.executeQuery("UPDATE `accounts` SET `premium_points` = premium_points - ".. count .." WHERE `id` = " .. getPlayerAccountId(cid) .. ";")
end

function addPlayerPoints(cid, count)
    return db.executeQuery("UPDATE `accounts` SET `premium_points` = premium_points + ".. count .." WHERE `id` = " .. getPlayerAccountId(cid) .. ";")
end

function timeString(timeDiff, no_comas)
    local dateFormat = {
        {"day", timeDiff / 60 / 60 / 24},
        {"hour", timeDiff / 60 / 60 % 24},
        {"minute", timeDiff / 60 % 60},
        {"second", timeDiff % 60}
    }

    local out = {}
    for k, t in ipairs(dateFormat) do
        local v = math.floor(t[2])
        if(v > 0) then
            if(no_comas) then
                table.insert(out, (k < #dateFormat and (#out > 0 and ' ' or '') or ' and ') .. v .. ' ' .. t[1] .. (v ~= 1 and 's' or ''))
            else
                table.insert(out, (k < #dateFormat and (#out > 0 and ', ' or '') or ' and ') .. v .. ' ' .. t[1] .. (v ~= 1 and 's' or ''))
            end            
        end
    end
    
    local ret = table.concat(out)
    if ret:len() < 16 and ret:find("second") then
        local a, b = ret:find(" and ")
        ret = ret:sub(b+1)
    end
    
    return ret
end  
function getPlayerStartedTasksName(cid)
    local tmp = ""
    for k, v in pairs(tasks) do
        if getCreatureStorage(cid, QUESTSTORAGE_BASE + k) > 0 and getCreatureStorage(cid, QUESTSTORAGE_BASE + k) < 2 then
            if tmp ~= "" then
                tmp = tmp .. ", "
            end
            tmp = tmp .. v.name:lower()
        end
    end
    if tmp ~= "" then
        tmp = "You have started tasks: " .. tmp .. ". Say: !tasks task_name\nYour task points: " .. getCreatureStorage(cid, POINTSSTORAGE) .. "."
    else
        tmp = "You have no started tasks.\nYour task points: " .. getCreatureStorage(cid, POINTSSTORAGE) .. "."
    end
    return tmp
end

function onSay(cid, words, param)
    param = param:lower()
    if param == "" then
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, getPlayerStartedTasksName(cid))
    elseif getTaskByName(param) and isInArray(getPlayerStartedTasks(cid), getTaskByName(param)) then
        local task = getTaskByName(param)
        if getCreatureStorage(cid, KILLSSTORAGE_BASE + task) > 0 then
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have currently killed " .. getCreatureStorage(cid, KILLSSTORAGE_BASE + task) .. "/" .. tasks[task].killsRequired .. " " .. tasks[task].raceName .. ".")
        else
            doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have not killed any " .. tasks[task].raceName .. " yet.")
        end
    else
        doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "You have not started this task yet or this task does not exist. (" .. param .. ")")
    end
    return true
end

function onExtendedOpcode(cid, opcode, buffer)
  if opcode ~= 30 then
	return true
  end
    local json_status, json_data = pcall(
    function()
      return json.decode(buffer)
    end)
    if not json_status then
      print("SHOP json error: " .. json_data)
      return false
    end

    local action = json_data["action"]
    local data = json_data["data"]
    if not action or not data then
      return false
    end

    local points = {taskPoints = getCreatureStorage(cid, STORESTORAGE), totalTaskPoints = getPlayerStorageValue(cid, POINTSSTORAGE)}
    
    if action == "getInfo" then
      doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "getMonsterInfo", data = getMonsterInfo(cid, data)}))
    end

    if action == "start" then 
      local from = {x = 844, y = 968, z = 7}
    local to = {x = 850, y = 973, z = 7}

  if not isInRange(getCreaturePosition(cid), from, to) and getPlayerItemCount(cid, 41306) < 1 then
              return true
              end
      if data ~= "" and canStartTask(cid, data) then
        if getPlayerStartedTasks(cid) > 0 then
          doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "Sorry, but you already started " .. tasksByPlayer .. " tasks."}))
          return true
        end
        local task = getTaskByName(data)
        if not task and getCreatureStorage(cid, QUESTSTORAGE_BASE + task) > 0 then
          return false
        end
        doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "In this task you must defeat " .. tasks[task].required .. " " .. tasks[task].name .. "."}))
        if task then
          doCreatureSetStorage(cid, QUESTSTORAGE_BASE + task, 1)
          doCreatureSetStorage(cid, KILLSSTORAGE_BASE + task, 0)
		  doCreatureSetStorage(cid, startedTaskStorage, task)
          doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "getMonsterInfo", data = getMonsterInfo(cid, data)}))
          doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshTracker", data = refreshTracker(cid)}))
		  doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshWindow", data = openTaskModule(cid)}))
          task = nil
        end
      end
    end

    if action == "getReward" then 
      local from = {x = 844, y = 968, z = 7}
    local to = {x = 850, y = 973, z = 7}

  if not isInRange(getCreaturePosition(cid), from, to) and getPlayerItemCount(cid, 41306) < 1 then
              return true
              end
      local id = getPlayerStartedTasks(cid)
      local finishedAtLeastOne = false
      local finished = 0
      if id > 0 then
          if getCreatureStorage(cid, KILLSSTORAGE_BASE + id) >= tasks[id].required then
            for _, reward in ipairs(tasks[id].rewards) do
              local deny = false
              if reward.storage then
                if getCreatureStorage(cid, reward.storage[1]) >= reward.storage[2] then
                  deny = true
                end
              end
              
              if isInArray({REWARD_MONEY, "money"}, reward.type:lower()) and not deny then
                doPlayerAddMoney(cid, reward.value[1])
              elseif isInArray({REWARD_EXP, "exp", "experience"}, reward.type:lower()) and not deny then
                doPlayerAddExp(cid, reward.value[1])
           elseif isInArray({REWARD_LEVEL, "lvl", "level"}, reward.type:lower()) and not deny then
             doPlayerAddLevel(cid, reward.value[1])
               doPlayerSendDefaultCancel(cid, "You gained " .. reward.value[1] .. " level from task reward.")
              elseif isInArray({REWARD_ACHIEVEMENT, "achievement", "ach"}, reward.type:lower()) and not deny then
                if doPlayerAddAchievement then
                  doPlayerAddAchievement(cid, reward.value[1], true)
                end
              elseif isInArray({REWARD_STORAGE, "storage", "stor"}, reward.type:lower()) and not deny then
                doCreatureSetStorage(cid, reward.value[1], getCreatureStorage(cid, reward.value[1])+reward.value[2])
              elseif isInArray({REWARD_POINT, "points", "point"}, reward.type:lower()) and not deny then
                doCreatureSetStorage(cid, POINTSSTORAGE, getCreatureStorage(cid, POINTSSTORAGE) + reward.value[1])
              elseif isInArray({REWARD_ITEM, "item", "items", "object"}, reward.type:lower()) and not deny then
                doPlayerAddItem(cid, reward.value[1], reward.value[2])
              elseif isInArray({REWARD_STONE, "stone", "stones", "object"}, reward.type:lower()) and not deny then
                doPlayerAddItem(cid, reward.value[1], reward.value[2])
              end

              if reward.storage then
                doCreatureSetStorage(cid, reward.storage[1], reward.storage[2])
              end
            end
            if tasks[id].norepeatable then
              doCreatureSetStorage(cid, QUESTSTORAGE_BASE + id, 2)
            else
              doCreatureSetStorage(cid, QUESTSTORAGE_BASE + id, -1)
            end
            doCreatureSetStorage(cid, KILLSSTORAGE_BASE + id, -1)
            if getCreatureStorage(cid, REPEATSTORAGE_BASE + id) < 1 then
              doCreatureSetStorage(cid, REPEATSTORAGE_BASE + id, 0)
            end
            doCreatureSetStorage(cid, REPEATSTORAGE_BASE + id, getCreatureStorage(cid, REPEATSTORAGE_BASE + id) + 1)
            finishedAtLeastOne = true
            finished = finished + 1
          end

        if finishedAtLeastOne then
          doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "getMonsterInfo", data = getMonsterInfo(cid, data)}))
          doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshTracker", data = refreshTracker(cid)}))
          doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshPoints", data = {taskPoints = getCreatureStorage(cid, STORESTORAGE), totalTaskPoints = getPlayerStorageValue(cid, POINTSSTORAGE)}}))
		  doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshWindow", data = openTaskModule(cid)}))
          doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "message", data = "Awesome! you finished " .. (finished > 1 and "various" or "a") .. " task" .. (finished > 1 and "s" or "") .. ". Talk to me again if you want to start a task."}))
        end
      end
    end
		  doCreatureSetStorage(cid, startedTaskStorage, 0)
    if action == "cancel" then
       local from = {x = 844, y = 968, z = 7}
    local to = {x = 850, y = 973, z = 7}

  if not isInRange(getCreaturePosition(cid), from, to) and getPlayerItemCount(cid, 41306) < 1 then
              return true
              end
      local started = getPlayerStartedTasks(cid)
      if started > 0 then
        local task = getTaskByName(data)
        doCreatureSetStorage(cid, QUESTSTORAGE_BASE + task, -1)
		doCreatureSetStorage(cid, startedTaskStorage, 0)
        doCreatureSetStorage(cid, KILLSSTORAGE_BASE + task, -1)
        doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "message", data = "You have cancelled the task " .. (tasks[task].name or tasks[task].name) .. "."}))
        doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "getMonsterInfo", data = getMonsterInfo(cid, data)}))
        doSendPlayerExtendedOpcode(cid, 30, json.encode({action = "refreshTracker", data = refreshTracker(cid)}))
		doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshWindow", data = openTaskModule(cid)}))
      end
    end
    
    if action == "refreshTracker" then
      doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshTracker", data = refreshTracker(cid)}))
    end

    if action == "refreshPoints" then 
      doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshPoints", data = points}))
    end

  return true
end
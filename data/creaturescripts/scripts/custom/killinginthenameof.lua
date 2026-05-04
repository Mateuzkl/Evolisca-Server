function onKill(cid, target)
    if isPlayer(target) then
        return true
    end
    local id = getPlayerStartedTasks(cid)
    local count = 1
    if getStorage(GlobalStorageKeys.world_task_storage) >= os.time() then
      count = 2
    end
	if id <= 0 then
		return true
	end
        if isInArray(tasks[id].monsters, getCreatureName(target):lower()) then
            local taskId = KILLSSTORAGE_BASE + id
            local task = tasks[id]
            local killedStor = getCreatureStorage(cid, taskId)
            if getCreatureStorage(cid, taskId) < task.required then
                doCreatureSetStorage(cid, taskId, killedStor + count)
				doSendPlayerExtendedOpcode(cid,30, json.encode({action = "refreshTracker", data = refreshTracker(cid)}))
            end
        end
    return true
end

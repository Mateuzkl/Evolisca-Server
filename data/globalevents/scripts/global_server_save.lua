local shutdownAtServerSave = true
local cleanMapAtServerSave = false

local function serverSave()
	if shutdownAtServerSave then
		doSetGameState(GAMESTATE_SHUTDOWN)
	else
		doSetGameState(GAMESTATE_NORMAL)
	end

	if cleanMapAtServerSave then
		doCleanMap()
	end
	doSaveServer(13)
end

local function secondServerSaveWarning()
	doBroadcastMessage("Global server save in one minute. Please go to a safe place.")
	addEvent(serverSave, 60000)
end

local function firstServerSaveWarning()
	doBroadcastMessage("Global server save in 3 minutes. Please go to a safe place.")
	addEvent(secondServerSaveWarning, 120000)
end

function onTime()
	doBroadcastMessage("Global server save in 5 minutes. Please go to a safe place.")
	addEvent(firstServerSaveWarning, 120000)
	return true
end

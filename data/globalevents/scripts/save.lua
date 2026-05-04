function onThink(interval)
	doBroadcastMessage("Server will be saved in 30 seconds, the server might freeze.")
	addEvent(function()
		doSaveServer(13)
		doBroadcastMessage("Server saved successfully.")
	end, 30000)
	return true
end

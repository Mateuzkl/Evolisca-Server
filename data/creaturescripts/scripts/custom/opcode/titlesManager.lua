function onExtendedOpcode(cid, opcode, buffer)
	if opcode == 118 then
		local json_status, json_data =
		pcall(
			function()
				return json.decode(buffer)
			end
			)
		if not json_status then
			print("TitlesManager json error: " .. json_data)
			return false
		end

		local action = json_data["action"]
		local data = json_data["data"]
		if not action then
			return false
		end
		if action == "openWindow" then
			sendTitlesWindow(cid)
		end
	end
	return true
end

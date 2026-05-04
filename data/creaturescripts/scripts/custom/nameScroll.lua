function onTextEdit(cid, item, text)
	unregisterCreatureEvent(cid, "NameScroll")
	if(item.itemid ~= 10455) then
		return true
	end

	if(getCreatureCondition(cid, CONDITION_INFIGHT)) then
		doPlayerSendCancel(cid, "Sorry, not possible during fight.")
		return false
	end

	text = text:trim()
	if(text:len() < 3) then
		doPlayerSendCancel(cid, "Too short name.")
		return false
	end

	if(text:len() > 25) then
		doPlayerSendCancel(cid, "Too long name.")
		return false
	end

	if(not std.checkName(text)) then
		doPlayerSendCancel(cid, "Invalid symbols in name.")
		return false
	end

	if(getPlayerGUIDByName(text, true)) then
		doPlayerSendCancel(cid, "Name is already taken.")
		return false
	end

	addEvent(function()
		if(not doPlayerSave(cid)) then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Error during saving, contact with staff.")
			return
		end

		doPlayerSwitchSaving(cid)
		if(isPlayerSaving(cid)) then
			doPlayerSwitchSaving(cid)
		end

		if(not doPlayerChangeName(getPlayerGUID(cid), getCreatureName(cid), text)) then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Error during name change, contact with staff.")
			doPlayerSwitchSaving(cid)
			return
		end

		addEvent(doRemoveCreature, 500, cid)

	end, 100)
	return true
end

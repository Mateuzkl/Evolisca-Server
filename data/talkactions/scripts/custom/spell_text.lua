function onSay(cid, words, param, channel)
	local storage = PlayerStorageKeys.show_spell_text

	if (param == '') then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Please choose (!spelltext on) or (!spelltext off) to enable or disable spells text.")
		return true
	end

	if (param == 'off') and getPlayerStorageValue(cid, storage) <= 0 then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your spells text already disabled.")
		setPlayerStorageValue(cid, storage, 1)
	elseif (param == 'off') and getPlayerStorageValue(cid, storage) >= 1 then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your spells text has been disabled.")
	elseif (param == 'on') and getPlayerStorageValue(cid, storage) >= 1 then
		setPlayerStorageValue(cid, storage, 0)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your spells text has been enabled.")
	elseif (param == 'on') and getPlayerStorageValue(cid, storage) <= 0 then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Your spells text already enabled.")
	end
	return true
end

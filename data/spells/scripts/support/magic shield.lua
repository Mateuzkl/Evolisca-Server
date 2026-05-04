function onCastSpell(cid, var)
	if (not gotPlayerManaShield(cid)) then
		doPlayerSwitchManaShield(cid)
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Mana shield has been turned on.")
		doSendMagicEffect(getCreaturePosition(cid), CONST_ME_LOSEENERGY)
		doSendAnimatedText(getThingPosition(cid), "ON!", COLOR_LIGHTBLUE)
	else
		if(doPlayerSwitchManaShield(cid)) then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Mana shield has been turned off.")
			doSendAnimatedText(getThingPosition(cid), "OFF!", COLOR_ORANGE)
			doSendMagicEffect(getCreaturePosition(cid), CONST_ME_LOSEENERGY)
		end
	end
	return true
end

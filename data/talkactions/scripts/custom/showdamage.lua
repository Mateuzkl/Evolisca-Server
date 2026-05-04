function onSay(cid, words, param, channel)
	if(exhaustion.check(cid, 17011)) then
		doPlayerSendCancel(cid, 'Sorry, you can\'t use talkactions so fast.')
		return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_POFF)
	end
	exhaustion.set(cid, 17011, 2)
	if(getPlayerShowDamage(cid) == 0) then
		doPlayerSetShowDamage(cid, 1)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ORANGE, "Info about damage: ON!")
		doCreatureSetStorage(cid, PlayerStorageKeys.show_damage, 0)
	else
		doPlayerSetShowDamage(cid, 0)
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ORANGE, "Info about damage: OFF!")
		doCreatureSetStorage(cid, PlayerStorageKeys.show_damage, 1)
	end	
	return doSendMagicEffect(getCreaturePosition(cid), CONST_ME_MAGIC_GREEN)
end

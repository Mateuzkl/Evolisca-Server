function onUse(cid, item, fromPosition, itemEx, toPosition)
	local state = getCreatureStorage(cid, 5327)
	if(state == -1) then --do	
		doCreatureSetStorage(cid, 5327, 1)

		local reward = 0
		if(isBerserker(cid)) then
			reward = 14916
		elseif(isCrusader(cid)) then
			reward = 7460
		elseif(isSharpshooter(cid)) then
			reward = 15258
		elseif(isAssassin(cid)) then
			reward = 15453
		elseif(isWizard(cid)) then
			reward = 14141
		elseif(isPriest(cid)) then
			reward = 15246
		end

		

		doPlayerAddItem(cid, reward, 1, true)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found "..getItemNameById(reward)..".")
		doSendMagicEffect(thingPos(cid), CONST_ME_SOUND_YELLOW)
		doGratz(cid)
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "It is empty.")	
		doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
	end
	return true
end

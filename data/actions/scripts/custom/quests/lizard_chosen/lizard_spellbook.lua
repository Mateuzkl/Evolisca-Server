function onUse(cid, item, fromPosition, itemEx, toPosition)
	local spell_state = getCreatureStorage(cid, PlayerStorageKeys.lizard_spell_quest_check)
	if(spell_state <= 0) then --do	
		doCreatureSetStorage(cid, PlayerStorageKeys.lizard_spell_quest_check, 1)
		local spell = ""
		local effect = ""
		local name = ""
		if(isKnight(cid)) then
			spell = "Defensive Stance"
			effect = "Increases reduction bonus by +10 for next 20 seconds."
			name = "Defensive Stance"
		elseif(isPaladin(cid)) then
			spell = "Frenzy"
			effect = "Increase damage and Increases reduction bonus by 5% and for 20 seconds."
			name = "Frenzy"
		elseif(isSorcerer(cid)) then
			spell = "Concentration"
			effect = "Increases your spells damage bonus by +10 for next 20 seconds."
			name = "Concentration"
		elseif(isDruid(cid)) then
			spell = "Concentration"
			effect = "Increases your spells damage bonus by +10 for next 20 seconds."
			name = "Concentration"
		end

		local gz_str = "Reading the mystical book you have learned new spell: "..spell..". ("..effect..")."
		
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, gz_str)
		doPlayerLearnInstantSpell(cid, name)
		doSendMagicEffect(fromPosition, CONST_ME_SOUND_BLUE)
		doGratz(cid)
	else
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Nothing to learn from this book.")	
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
	end
			
	return true
end

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local quest_done = getCreatureStorage(cid, REPEATSTORAGE_BASE + getTaskByName("sea serpent"))
	print(quest_done)
	if(quest_done >= repeatTimes) then --do	
	if  getCreatureStorage(cid, PlayerStorageKeys.sea_serpent_quest_check) <= 0 then 
		doCreatureSetStorage(cid, PlayerStorageKeys.sea_serpent_quest_check, 1)
		doPlayerAddItem(cid, 2131, 1)
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have found "..getItemNameById(2131).."!")
		addAttributePoint(cid)
		doGratz(cid)
	else
		doSendMagicEffect(fromPosition, CONST_ME_POFF)
       doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "It is empty.")
	end
else
	if quest_done <= 0 then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can't get the reward unless you complete the full sea serpent task, you have to do it 3 times")
			elseif quest_done == 1 then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Great job completing the sea serpent task! To earn the reward, you just need to complete the task tow more time. Keep up the good work and give it another go to increase your chances of obtaining the reward. We believe in you! Best of luck!")
		elseif quest_done == 2 then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Great job completing the sea serpent task! To earn the reward, you just need to complete the task one more time. Keep up the good work and give it another go to increase your chances of obtaining the reward. We believe in you! Best of luck!")
		end
end
	return true
end

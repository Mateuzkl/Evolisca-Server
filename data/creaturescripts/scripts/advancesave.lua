local config = {
	healPlayerOnLevel = true
}

function onAdvance(cid, skill, oldLevel, newLevel)
	local good_skills = false
	local reward_str = ""

	if(skill == SKILL__EXPERIENCE) then
		return true
	end


	if(skill == SKILL_FIST) then
		local exp_reward = newLevel * newLevel * 20
		str = "You advanced in crafting["..newLevel.."] and received "..exp_reward.." experience as reward"
		doPlayerAddExperience(cid, exp_reward)
		good_skills = true
	end

	if(good_skills) then
		if(reward_str ~= "") then
			str = str.." As a reward for your hard work, you receive "..reward_str.."."
		end
		
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, str)
	else
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_SMALL, str)
	end

	if(skill == SKILL__LEVEL) then
		local maxh = getCreatureMaxHealth(cid)
local maxm = getCreatureMaxMana(cid)
doCreatureAddHealth(cid, maxh)
doCreatureAddMana(cid, maxm)
		doWarnAboutNewSpells(cid)
		if(newLevel == 80) then
		local reward_80_storage = getCreatureStorage(cid, PlayerStorageKeys.reward_level_80)
		if(reward_80_storage <= 0) then
		if(isSorcerer(cid)) then
			doPlayerAddItem(cid, 2189, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have been rewarded with the Wand of Cosmic Energy for reaching level 80.")
		elseif(isDruid(cid)) then
			doPlayerAddItem(cid, 2189, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have been rewarded with the Wand of Cosmic Energy for reaching level 80.")
		elseif(isPaladin(cid)) then
			doPlayerAddItem(cid, 8852, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have been rewarded with the devileye for reaching level 80.")
		elseif(isKnight(cid)) then
			doPlayerAddItem(cid, 7406, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have been rewarded with the blacksteel sword for reaching level 80.")
				end
			end
		elseif(newLevel == 100) then
		local reward_100_storage = getCreatureStorage(cid, PlayerStorageKeys.reward_level_100)
		if(reward_100_storage <= 0) then
		if(isSorcerer(cid) or isDruid(cid)) then
			doPlayerAddItem(cid, 8901, 1)
			doPlayerAddItem(cid, 10518, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have been rewarded with spellbook of warding and demon backpack for reaching level 100.")
		elseif(isPaladin(cid) or isKnight(cid)) then
			doPlayerAddItem(cid, 2515, 1)
			doPlayerAddItem(cid, 10518, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have been rewarded with guardian shield and demon backpack for reaching level 100.")
		end
	end
		elseif(newLevel >= 200) then
			local received = getCreatureStorage(cid, PlayerStorageKeys.reward_level_200)
			if(received <= 0) then
				doPlayerAddMount(cid, 36)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Tombstinger mount!")
				doCreatureSetStorage(cid, PlayerStorageKeys.reward_level_200, 1)
			end
		elseif(newLevel == 600) then
			local received = getCreatureStorage(cid, PlayerStorageKeys.reward_level_600)
			if(received <= 0) then
				doPlayerAddMount(cid, 37)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Platesaurian mount!")
				doCreatureSetStorage(cid, PlayerStorageKeys.reward_level_600, 1)
			end
		elseif(newLevel == 1100) then
			doCreatureSetStorage(cid, PlayerStorageKeys.non_pvp_storage, 0) -- non_pvp storage
		elseif(newLevel == 1200) then
			local received = getCreatureStorage(cid, PlayerStorageKeys.reward_level_1200)
			if(received <= 0) then
				doPlayerAddMount(cid, 51)
				addAttributePoint(cid)
				doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have unlocked Tempest mount!")
				doCreatureSetStorage(cid, PlayerStorageKeys.reward_level_1200, 1)
			end
			end
		end
	--doPlayerSave(cid, true)
	return true
end

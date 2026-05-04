function onLogin(cid)
			if getPlayerStorageValue(cid, PlayerStorageKeys.fix_talents_quests) > 0 then
				return true
			end
			setPlayerStorageValue(cid, PlayerStorageKeys.fix_talents_quests, 1)
			
			if getPlayerStorageValue(cid, PlayerStorageKeys.tortoise_attr_npc) == 2 then
			
			
			if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 then
		setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, 2)
			end
			if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, 2)
			end
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage) - 2) -- add total attribute points
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Tortoise Quest Attribute points have been reseted to guarantee they are added.")
			end
			
			if getPlayerStorageValue(cid, PlayerStorageKeys.elf_npc_mission) == 2 then
			if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 then
		setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, 3)
			setPlayerStorageValue(cid, PlayerStorageKeys.elf_mission_check_fix_talent, 1)
			end
			if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 or getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, 3)
			setPlayerStorageValue(cid, PlayerStorageKeys.elf_mission_check_fix_talent, 1)
			end
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage) - 2) -- add total attribute points
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Elf Quest Attribute points have been reseted to guarantee they are added.")
			end
			
						if getPlayerStorageValue(cid, PlayerStorageKeys.jungle_warrior_bonus_npc) == 2 then
			if getPlayerVocation(cid) == 4 or getPlayerVocation(cid) == 8 or getPlayerVocation(cid) == 12 then
			setPlayerStorageValue(cid, PlayerStorageKeys.increase_damage_npc, 10)
			end


			if getPlayerVocation(cid) == 1 or getPlayerVocation(cid) == 5 or getPlayerVocation(cid) == 9 or getPlayerVocation(cid) == 2 or getPlayerVocation(cid) == 6 or getPlayerVocation(cid) == 10 then
		    setPlayerStorageValue(cid, PlayerStorageKeys.reduction_damage_npc, 5)
			end

			if getPlayerVocation(cid) == 3 or getPlayerVocation(cid) == 7 or getPlayerVocation(cid) == 11 then
			setPlayerStorageValue(cid, PlayerStorageKeys.attack_speed_npc,  10)
			end
			setPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage, getPlayerStorageValue(cid, PlayerStorageKeys.attribute_points_total_storage) - 2) -- add total attribute points
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_BLUE, "Jungle Warrior Quest Attribute points have been reseted to guarantee they are added.")
			end
return true
end


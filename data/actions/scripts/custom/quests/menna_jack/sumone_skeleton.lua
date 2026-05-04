function onUse(cid, item, fromPosition, itemEx, toPosition)
local check = getCreatureStorage(cid, PlayerStorageKeys.check_for_summone_skeleton)
local killed = getCreatureStorage(cid, PlayerStorageKeys.legendary_warrior_task_count)
local state = getCreatureStorage(cid, PlayerStorageKeys.lady_menna_mission_check)
local jeck_start = getCreatureStorage(cid, PlayerStorageKeys.lady_menna_wife_check)
if(state <= 0 or jeck_start >= 1 ) then
		return true
end
	if isPlayer(cid) then
			if item.actionid == 40188 and killed < 5 then
				if (exhaustion.check(cid, PlayerStorageKeys.check_for_summone_skeleton)) then
		doPlayerSendCancel(cid, "You will be able to use this statue again in  "..tostring(exhaustion.get(cid, PlayerStorageKeys.check_for_summone_skeleton)).." seconds.")
		return true
	end
				local boss = {"Skeleton Warrior"}
				exhaustion.set(cid, PlayerStorageKeys.check_for_summone_skeleton, 60)
				for i = 1, 8 do
				local boss_Pos = {x = math.random(566, 569), y = math.random(470, 473), z = 6}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
			end
		end	
	end
	return true
end

local config = {
	storage = PlayerStorageKeys.amulet_1k_access_boss,
	storage_bosses = PlayerStorageKeys.amulet_1k_summone_boss,
	storage_quest_done = PlayerStorageKeys.amulet_1k_quest_check
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if getPlayerStorageValue(cid, config.storage) < 1 then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Before summoning the boss, you need to obtain access using the ball.")
		return true
end

  if getPlayerStorageValue(cid, config.storage_quest_done) >= 1 then
   	return true
   end

local specs = getSpectators({x = 2197, y = 49, z = 7}, 30, 30)
		local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end
			if not(done) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to clean room from monsters first!")
				return false
			end
		end

	if isPlayer(cid) then
			if getPlayerStorageValue(cid, config.storage_bosses) <= 0 then
				local boss = {"Morshabaal1"}
				local boss_Pos = {x = math.random(2188, 2206), y = math.random(43, 54), z = 7}
				doCreateMonster(boss[math.random(1, #boss)], boss_Pos, true, false, false)
				doGratz(cid)
		end
	end
	return true
end
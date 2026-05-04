function onUse(cid, item, fromPosition, itemEx, toPosition)
	
	local level = getPlayerLevel(cid)
	if(level < 150) then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to be level 150 or above to enter this arena.")
	end

	local fromPlayer = nil
		fromPlayer = getTopCreature({x = 720, y = 1231, z = 6}) -- solo player tile
		if(fromPlayer and fromPlayer.uid ~= cid) then
			return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You need to stay on stone tile.")
	end

	local solo_state = getCreatureStorage(cid, PlayerStorageKeys.quest_bog_armor)
	if(solo_state > 0) then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already done this arena.")
	end

	local player_inside = false
	local monster_there = false
	local monster_id = nil
	
	local toPos = {x = 763, y = 1246, z = 6} -- inside magma arena player pos
	local boss_pos = {x = 762, y = 1242, z = 6} -- inside magma arena boss pos
	
	local specs = getSpectators(toPos, 8, 8, false)	
	if(specs == nil) then
		player_inside = false
		monster_there = false
	else
		for _, pid in ipairs(specs) do
			if(isPlayer(pid)) then
				player_inside = true
			end
			if(isMonster(pid) and (not getCreatureMaster(pid))) then
				monster_there = true
				monster_id = pid
			end
		end
	end
	local tpHim = true
	if((not player_inside) and monster_there) then		
		doRemoveCreature(monster_id)		
	elseif(player_inside) then--sorry, busy
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, you need to wait until previous player will finish the quest.")
		tpHim = false
	end	
	if(tpHim) then
		--make monster
		doTeleportThing(cid, toPos)
		doSendMagicEffect(toPos, CONST_ME_TELEPORT)
		local boss = "giant spider"
		doCreateMonster(boss, boss_pos)
		registerCreatureEvent(cid, "arena150")
	end
	return true
end

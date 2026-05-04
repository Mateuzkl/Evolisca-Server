local config = {
	{
		bosses = {	-- one boss of these will spawn randomly
			"Emberflare", 
			"Ferumbras",
			"Orshabaal", 
			"Dreadflame",
			"Crystal Wolf",
			"Bazir",
			"Flamewrath",
			"Gorvash"
		},	
		time_to_end = 30,
		boss_pos = {x=1163, y=999, z=7}
	}
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
	if (getCreatureCondition(cid,CONDITION_INFIGHT)) or (isPlayerPzLocked(cid)) then
		doPlayerSendTextMessage(cid,MESSAGE_TYPES["green"],"You can't use this while you are in battle.")
		return true
	end
	
	if getStorage(GlobalStorageKeys.boss_raid_parchment) >= os.time() then
		--local time_left = timeString(getStorage(GlobalStorageKeys.boss_raid_parchment) - os.time())
		--return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one in "..time_left..".") 
	return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one.") 
	end 

if getStorage(GlobalStorageKeys.boss_parchment_time_storage) >= os.time() then
		local time_left = timeString(getStorage(GlobalStorageKeys.boss_parchment_time_storage) - os.time())
		--return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event has already started. You will have to wait until the boss is defeated before starting another one in "..time_left..".") 
	return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, the Boss Raid event is currently on cooldown. You can try again in "..time_left..".") 
	end 

	local specs = getSpectators({x=1163, y=999, z=7}, 40, 40)
	local done = true
		if(specs ~= nil) then
			for _, pid in ipairs(specs) do
				if (isMonster(pid)) then
					done = false
					break
				end
			end


	if not (done) then      
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Sorry, there is another boss currently alive in the bosses raid area.")
	end
	end

	if getPlayerLevel(cid) < 1000 then
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You don't have a high enough level to start the boss raid. The level requirement for this raid is 1000.")
	end 
	for i = 1, #config do
		local boss = config[i].bosses[math.random(#config[i].bosses)]
			local function endRaidBossEvent()
					for x = 1, #config[i].bosses do
						local check_boss = getCreatureByName(config[i].bosses[x])
						if check_boss then
							doRemoveCreature(check_boss)
							doBroadcastMessage(""..boss.." has been removed, and the raid area is now available for a new boss to appear.")
						end
					end
				end
		
		local function doStartEvent(count)
			if(count == 0) then
				doCreateMonster(boss, {x=1163, y=999, z=7}, false, true, false)
				doBroadcastMessage(""..boss.." has been summoned at the bosses raid area and you have "..config[i].time_to_end.." minutes to kill it!", MESSAGE_STATUS_WARNING)
				end_event = addEvent(endRaidBossEvent, config[i].time_to_end * 60 * 1000)
			else
				doBroadcastMessage(""..boss.." Will be summoned in " .. count .. " minute"..(count == 1 and "" or "s")..", at bosses raid area!!", MESSAGE_STATUS_WARNING)
				addEvent(doStartEvent, 1000 * 60, count - 1)
			end
			return true
		end

		doBroadcastMessage(""..boss.." Will be summoned in 3 minutes at bosses raid area", MESSAGE_STATUS_WARNING)
		addEvent(doStartEvent, 1000 * 60, 2)
		doRemoveItem(item.uid, 1)
		stopEvent(end_event)
		doSetStorage(GlobalStorageKeys.boss_raid_parchment, math.floor(os.time() + 190))
		doSetStorage(GlobalStorageKeys.boss_parchment_time_storage, math.floor(os.time() + 10800))
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have started the "..boss.." Summoned Boss Raid")
	end
	return true
end
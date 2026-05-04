-- config
LMS_DEFAULT_NUMBER_OF_PLAYERS = 10 --default number of players that can enter arena
LMS_ACCESS_TO_IGNORE_ARENA = 3 -- min. access of players that go arena, but are not counted as competitors
-- positions
LMS_enterPosition = {x = 869, y = 1337, z = 7} -- position where spawn players when they enter teleport to arena
LMS_kickPosition = {x=1000, y=1000, z=7} -- position where go players when they "die" by zombie or win arena (Default Temple)
LMS_spawnFromPosition = {x = 828, y = 1313, z = 7} -- north-left, top of the arena and lowest level of the arena
LMS_spawnToPosition = {x = 903, y = 1361, z = 7} -- south-east, bottom of the arena and highest level of the arena
-- player storages
LMS_isOnLMSArea = 678961 -- store information 'is player on lms arena'
LMS_JOIN = 678962 --Storage to block players from attacking eachother, when the event is waiting for players!
-- global storages
LMS_STATUS = 13750 -- =< 0 - off, 1 - waiting for players, 2 - is running
LMS_PLAYERS_NUMBER = 13751 -- store max. number of players on arena
 
-- functions
function setLMSEventPlayersLimit(value)
	doSetStorage(LMS_PLAYERS_NUMBER, value)
end
 
function getLMSEventPlayersLimit()
	return getStorage(LMS_PLAYERS_NUMBER)
end
 
function addPlayerToLMSArea(cid)
	doSendMagicEffect(getThingPosition(cid), CONST_ME_TELEPORT)
	doTeleportThing(cid, LMS_enterPosition, true)
	doSendMagicEffect(getThingPosition(cid), CONST_ME_TELEPORT)
	if(getPlayerAccess(cid) < LMS_ACCESS_TO_IGNORE_ARENA) then
		setPlayerLMSEventStatus(cid, os.time())
	end
end
 
function kickPlayerFromLMSArea(cid)
	doSendMagicEffect(getThingPosition(cid), CONST_ME_TELEPORT)
	doTeleportThing(cid, LMS_kickPosition, true)
	doSendMagicEffect(getThingPosition(cid), CONST_ME_TELEPORT)
	setPlayerLMSEventStatus(cid, 0)
end
 
function getPlayerLMSEventStatus(cid)
	return getCreatureStorage(cid, LMS_isOnLMSArea)
end
 
function setPlayerLMSEventStatus(cid, value)
	doCreatureSetStorage(cid, LMS_isOnLMSArea, value)
end
 
function getLMSEventPlayers()
	local players = {}
	for i, cid in pairs(getPlayersOnline()) do
		if(getPlayerLMSEventStatus(cid) > 0) then
			table.insert(players, cid)
		end
	end
	return players
end
 
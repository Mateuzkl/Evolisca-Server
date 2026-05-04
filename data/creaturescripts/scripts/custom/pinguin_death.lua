local function isNormalPosition(pos)
	local tile = getTileThingByPos(pos)
	if(tile.uid > 0 and (not hasProperty(tile.uid, CONST_PROP_BLOCKINGANDNOTMOVEABLE) and not hasProperty(tile.uid, CONST_PROP_BLOCKPATHFIND)) and (not getTileInfo(pos).protection)) then
		return true
	end
	return false
end

local function StartGlobaleBoost()
  local Global_Exp_Time = math.max(getStorage(GlobalStorageKeys.world_exp_storage) - os.time(), 0)
 if Global_Exp_Time <= 0 then 
      Global_Exp_Time = 3600
    else
    Global_Exp_Time = Global_Exp_Time + 3600 -- Add 1 hour to the existing boost time
  end

  doSetStorage(GlobalStorageKeys.world_exp_storage, os.time() + Global_Exp_Time)

  local Global_Exp_Boost = {
    {
      id = 3,
      img = "global_exp",
      tooltip = "Global Exp Boost\nWe have increased your EXP Rate by 100%",
      isTimed = true,
      time = Global_Exp_Time
    }
  }

  local players = getPlayersOnline()
  for _, pid in ipairs(players) do
    doSendPlayerExtendedOpcode(pid, 150, json.encode({action = "update", data = Global_Exp_Boost}))
  end
  doBroadcastMessage("The Evul Pinguins are dead. Now Evolisca City is safe... enjoy Global Exp Boost for one hour.", MESSAGE_STATUS_WARNING)
  
  return true
end

function onDeath(cid, corpse, deathList)
	local name = string.lower(getCreatureName(cid))
	if(name == "penguin summoner") then
		local all_positions = {}
		local centerPos = thingPos(cid)

		
		doCreateMonster("penguin runner", centerPos, true, false, false)

		doBroadcastMessage("Penguin Runner has been summoned in the city, kill it before it escapes! Use exiva to find him!", MESSAGE_STATUS_WARNING)
	elseif(name == "penguin runner") then
		local all_positions = {}
		local centerPos = thingPos(cid)
		
		for i = -7, 7 do
			for j = -7, 7 do
				table.insert(all_positions, {x=centerPos.x + i, y=centerPos.y + j, z=7})
			end
		end
		
		local tokens = 0
		while(tokens < 3) do
			local pos = all_positions[math.random(1,#all_positions)]
			if(isNormalPosition(pos)) then
				doCreateItem(40407, 1, pos)
				doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
				tokens = tokens + 1
			end		
		end
		
		local coins = 0		
		while(coins < 30) do
			local pos = all_positions[math.random(1,#all_positions)]
			if(isNormalPosition(pos)) then
				doCreateItem(2157, math.random(5,15), pos)
				doSendMagicEffect(pos, CONST_ME_EXPLOSIONAREA)
				coins = coins + 1
			end
		end
		
		for i = 1, 10 do
			local pos = all_positions[math.random(1,#all_positions)]
			if(isNormalPosition(pos)) then
				if(math.random(1,3) == 2) then
					doCreateItem(40407, 1, pos)
				end
				doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
				doSendMagicEffect(pos, CONST_ME_EXPLOSIONAREA)
			end
		end
		
		local pos = all_positions[math.random(1,#all_positions)]
		if(isNormalPosition(pos)) then
			if(math.random(1,2) == 2) then
				doCreateItem(25380, 1, pos)
			end
			doSendMagicEffect(pos, CONST_ME_EXPLOSIONAREA)
			doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
		end
			StartGlobaleBoost()
	end
	return true
end

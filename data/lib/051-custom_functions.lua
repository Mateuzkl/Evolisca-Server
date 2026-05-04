function timeLeftUntilNextWeeklyTarget(dayName)
    -- Get the current time
    local currentTime = os.time()

    -- Get the current day of the week (0 = Sunday, 1 = Monday, ..., 6 = Saturday)
    local currentDayOfWeek = os.date("%w", currentTime)

    -- Map day names to their corresponding index (0 = Sunday, 1 = Monday, ..., 6 = Saturday)
    local dayIndexMap = {
        ["Sunday"] = 0,
        ["Monday"] = 1,
        ["Tuesday"] = 2,
        ["Wednesday"] = 3,
        ["Thursday"] = 4,
        ["Friday"] = 5,
        ["Saturday"] = 6
    }

    -- Get the target day of the week based on the input day name
    local targetDayOfWeek = dayIndexMap[dayName]
    
    -- Calculate the difference in days between the current day and the target day
    local daysUntilTarget = (targetDayOfWeek - currentDayOfWeek) % 7
    
    -- If the target day is the same as the current day, and the current time is already past the target time, add 7 days
    if daysUntilTarget == 0 and tonumber(os.date("%H", currentTime)) >= 22 then
        daysUntilTarget = 7
    end

    -- Set the target time to 10 PM
    local targetTime = os.time({
        year = os.date("%Y", currentTime),
        month = os.date("%m", currentTime),
        day = os.date("%d", currentTime) + daysUntilTarget,
        hour = 22,  -- 10 PM
        min = 0,
        sec = 0
    })

    -- Calculate the time left in seconds
    local timeLeft = targetTime - currentTime

    -- Return the time left
    return timeLeft
end

function timeLeftUntilNextTarget()
    local currentTime = os.time()
    local targetHour1 = 12 -- First target hour
    local targetHour2 = 0  -- Second target hour

    -- Get current hour
    local currentHour = tonumber(os.date("%H", currentTime))

    -- Calculate time until next target hour
    local timeLeft1
    local timeLeft2

    -- Calculate time left for the first target hour
    if currentHour < targetHour1 then
        -- If current hour is before the first target hour today
        timeLeft1 = (targetHour1 - currentHour) * 3600 -- Convert hours to seconds
    else
        -- If current hour is after the first target hour today, calculate until the target hour tomorrow
        local nextDayTime = os.time({
            year = os.date("%Y", currentTime),
            month = os.date("%m", currentTime),
            day = os.date("%d", currentTime) + 1, -- Next day
            hour = targetHour1,
            min = 0,
            sec = 0
        })
        timeLeft1 = nextDayTime - currentTime
    end

    -- Calculate time left for the second target hour
    if currentHour < targetHour2 then
        -- If current hour is before the second target hour today
        timeLeft2 = (targetHour2 - currentHour) * 3600 -- Convert hours to seconds
    else
        -- If current hour is after the second target hour today, calculate until the target hour tomorrow
        local nextDayTime = os.time({
            year = os.date("%Y", currentTime),
            month = os.date("%m", currentTime),
            day = os.date("%d", currentTime) + 1, -- Next day
            hour = targetHour2,
            min = 0,
            sec = 0
        })
        timeLeft2 = nextDayTime - currentTime
    end

    -- Determine the closest target time
    local timeLeft, targetTime
    if timeLeft1 < timeLeft2 then
        timeLeft = timeLeft1
        targetTime = targetHour1
    else
        timeLeft = timeLeft2
        targetTime = targetHour2
    end

    -- Return the time left until the next target hour and the target hour itself
    return timeLeft
end



function doJail(cid)
    local config = {
        jailTimeShort = 5 * 60 * 60,
        jailTimeLong = 10 * 60 * 60,
        jailTimeMax = 24 * 60 * 60,
        jailTime48 = 24 * 60 * 60,
        jail_time_storage = PlayerStorageKeys.jail_time,
        jail_count_storage = PlayerStorageKeys.jail_count,
        jail_pos = {x = 956, y = 1334, z = 7}
    }
     if getPlayerStorageValue(cid, config.jail_count_storage) >= 10 then
        doTeleportThing(cid, config.jail_pos, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
        setPlayerStorageValue(cid, config.jail_time_storage, math.floor(os.time() + config.jailTime48))
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been jailed for 48 hours because of your destructive behavior.")
    elseif getPlayerStorageValue(cid, config.jail_count_storage) >= 6 and getPlayerStorageValue(cid, config.jail_count_storage) < 10 then
        doTeleportThing(cid, config.jail_pos, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
        setPlayerStorageValue(cid, config.jail_time_storage, math.floor(os.time() + config.jailTimeMax))
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been jailed for 24 hours because of your destructive behavior.")
     elseif getPlayerStorageValue(cid, config.jail_count_storage) >= 3 and getPlayerStorageValue(cid, config.jail_count_storage) < 6 then
        doTeleportThing(cid, config.jail_pos, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
        setPlayerStorageValue(cid, config.jail_time_storage, math.floor(os.time() + config.jailTimeLong))
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been jailed for 10 hours because of your destructive behavior, take care because the duration will be longer later.")
    else
        doTeleportThing(cid, config.jail_pos, false)
        doSendMagicEffect(getPlayerPosition(cid), 10)
        setPlayerStorageValue(cid, config.jail_time_storage, math.floor(os.time() + config.jailTimeShort))
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have been jailed for 5 hours because of your destructive behavior, take care because the duration will be longer later.")
    end
    setPlayerStorageValue(cid, config.jail_count_storage, (getPlayerStorageValue(cid, config.jail_count_storage) + 1))
end


directionOffset = {
	[NORTH] = {x = 0, y = -1},
	[EAST] = {x = 1, y = 0},
	[SOUTH] = {x = 0, y = 1},
	[WEST] = {x = -1, y = 0},
	[SOUTHWEST] = {x = -1, y = 1},
	[SOUTHEAST] = {x = 1, y = 1},
	[NORTHWEST] = {x = -1, y = -1},
	[NORTHEAST] = {x = 1, y = -1}
}
function getNextPosition(position, direction, steps)
	local offset = directionOffset[direction]
	if offset then
		steps = steps or 1
		position.x = position.x + offset.x * steps
		position.y = position.y + offset.y * steps
	end
	return position
end

function getAllContainerFree(cid)
    local containers,soma = {},0
        local sitem = getPlayerSlotItem(cid, 3)
        if sitem.uid > 0 then
            if isContainer(sitem.uid) then
                table.insert(containers, sitem.uid)
        soma = soma + getContainerSlotsFree(sitem.uid)
            end
        end
    while #containers > 0 do
        for k = (getContainerSize(containers[1]) - 1), 0, -1 do
            local tmp = getContainerItem(containers[1], k)
            if isContainer(tmp.uid) then
                table.insert(containers, tmp.uid)
                soma = soma + getContainerSlotsFree(tmp.uid)
            end
        end
        table.remove(containers, 1)
    end
    return soma
end
function getContainerSlotsFree(container)
         return getContainerCap(container)-getContainerSize(container)
end

function isPlayerInArea(fromPos, toPos)
	local players = getPlayersOnline()
	for i, player in ipairs(players) do
		if isInRange(getCreaturePosition(player), fromPos, toPos) then
			return true
		end
	end
    return false
end


function doPlayerWithdrawMoneyEx(cid, amount)
	local balance = getPlayerBalance(cid)
	if(amount > balance) then
		return false
	end

	doPlayerSetBalance(cid, balance - amount)
	return true
end

function doPlayerDepositMoneyEx(cid, amount)
	doPlayerSetBalance(cid, getPlayerBalance(cid) + amount)
	return true
end

function getPlayerHighSkill(cid)
	local checkclub = getPlayerSkill(cid,1)
	local checksword = getPlayerSkill(cid,2)
	local checkaxe = getPlayerSkill(cid,3)
	local checkdist = getPlayerSkill(cid,4)
	if (checkclub > checksword) and (checkclub > checkaxe) and (checkclub > checkdist) then
		return "club"
	elseif (checksword > checkclub) and (checksword > checkaxe) and (checksword > checkdist) then
		return "sword"
	elseif (checkaxe > checkclub) and (checkaxe > checksword) and (checkaxe > checkdist) then
		return "axe"
	elseif (checkdist > checkclub) and (checkdist > checksword) and (checkdist > checkaxe) then
		return "dist"
	else
		return false
	end
end

function doPlayerAddDepotItem(cid, items, count)
    local item,count,pid = type(item)=="table" and item or {item},type(count)=="table" and count or {(count or 1)},getPlayerGUID(cid)
    doRemoveCreature(cid)
    for k,v in ipairs(item) do
        local ls = db.getResult("SELECT `sid` FROM `player_depotitems` WHERE `player_id` = "..pid.." ORDER BY `sid` DESC LIMIT 1")
        return db.executeQuery("INSERT INTO `player_depotitems` (`player_id`, `sid`, `pid`, `itemtype`, `count`, `attributes`) VALUES ("..pid..", "..(ls:getDataInt("sid")+1)..", 101, "..v..", "..count[k]..", '"..(count[k] > 1 and string.format("%x",count[k]) or '').."')") or false
    end
end

function isInArea(center, pos2, radius)
	if ((math.abs(center.x - pos2.x) <= radius) and (math.abs(center.y - pos2.y) <= radius)) then	
	return true
	end
return false
end

function doScrollMessage(uid, message)
--[[ Scrolling message in status window. Looks very cool, but laggy. ]]--
--[[ Display: string lenght]]--
local display = 60

--[[ Delay: Time in milliseconds ]]--
local delay = 100

    if message == nil or uid == nil then
      return TRUE
    end
    
  local chars = {}
    
    for i = 1, display do
      table.insert(chars, " ")
    end
    
    for i = 1, string.len(message) do
      table.insert(chars, string.sub(message, i, i))
    end
    
    for i = 1, display+1 do
      table.insert(chars, " ")
    end
    
    function doScroll(uid, message, i, j)
        if isPlayer(uid) == TRUE then
          f = display + i
            if f > #chars then
              f = display + string.len(message)
            end
          doPlayerSendCancel(uid, table.concat(chars, "", i, f))
            if i <= j then
              addEvent(doScroll, delay, uid, message, i+1, j)
            end
        end
    end
    
  doScroll(uid, chars, 1, display + string.len(message))
  return true

end  

function doSummonCreatureWithCheck(name, pos) -- require isWalkable
local val = getThingfromPos(pos)
pos.stackpos = 0
local ground = getThingfromPos(pos)
	if (isPlayer(val) == true or isCreature(val) == true or isWalkable(pos) == false or getTilePzInfo(pos) == true) then
	return false
	else
	return doSummonCreature(name, pos)
	end
end

function isWalkable(pos, creature, proj, pz)-- by Nord
	if getTileThingByPos({x = pos.x, y = pos.y, z = pos.z, stackpos = 0}).itemid == 0 then return false end
	if getTopCreature(pos).uid > 0 and creature then return false end
	if getTileInfo(pos).protection and pz then return false, true end
	local n = not proj and 3 or 2
	for i = 0, 255 do
		pos.stackpos = i
		local tile = getTileThingByPos(pos)
		if tile.itemid ~= 0 and not isCreature(tile.uid) then
			if hasProperty(tile.uid, n) or hasProperty(tile.uid, 7) then
				return false
			end
		end
	end
	return true
end

function isNewWalkable(cid, pos)
	pos.stackpos = 253
	if (doTileQueryAdd(cid, pos) == 1 and (not getTilePzInfo(pos)) and (not isCreature(getThingFromPos(pos).uid))) then
		return true
	end
	return false
end

function isOnline(name) -- by mock
	for i, player in ipairs(getOnlinePlayers()) do
        if name:lower() == player:lower() then
           return true 
        end 
    end
    return false
end

function getPlayerTotalDefense(cid)
	local total = 0
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		local item = getPlayerSlotItem(cid, i)
        if item.itemid > 0 then
            local value = getItemAttribute(item.uid, "defence")
            if value ~= nil then
            total = total + value
            end
        end
    end
  return total
end

function getPlayerTotalArmor(cid) 
	local total = 0
    for i = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		local item = getPlayerSlotItem(cid, i)
        if item.itemid > 0 then
            local value = getItemAttribute(item.uid, "armor")
            if value ~= nil then
            total = total + value
            end
        end
    end
  return total
end



function animatedTextBig(pos, text, color)  --- by mock 
  local pos2 = {x=pos.x,y=pos.y,z=pos.z}
  local letters = 9
  local c = math.floor(#text/letters)
  local ac = 0
  for i=1,c do
     ac = i
     doSendAnimatedText(pos2,string.sub(text,letters*(i-1),letters*i-1), color) 
     pos2.x = pos2.x+1
  end
  doSendAnimatedText(pos2,string.sub(text,letters*(ac),#text), color)
  return ac
end

function getCurrentPlayers() -- by Shawak + Colandus
    local db_player = db.getResult("SELECT `name` FROM `players` ORDER BY `name` ASC;")
    local players = {}
    if (db_player:getID() ~= -1) then
        repeat
        table.insert(players, db_player:getDataString("name"))
        until not db_player:next()
    end
    db_player:free()
	return players
end 

function doSendTip(cid, eng, rus)
	if(not isPlayer(cid)) then
		return false
	end
	doSendAnimatedText(getThingPosition(cid), 'New tip!', math.random(1,255), cid)
	if (rus ~= nil) then
		if getLanguage(cid) == 'rus' then
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Sovet: "..rus.."")
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Sovet: "..rus.."")
		else
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Tip: "..eng.."")
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Tip: "..eng.."")
		end
	elseif(eng ~= nil) then
		doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE, "Tip: "..eng.."")
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_DEFAULT,  "Tip: "..eng.."")
	end
	
	return true
end

function getPlayersInRange(position, radiusx, radiusy)
	local players_list = {}
	for x = -radiusx, radiusx do
		for y = -radiusy, radiusy do
			if not (x == 0 and y == 0) then
				local creature = getTopCreature({x = position.x+x, y = position.y+y, z = position.z})
				if creature.type == 1 then
					table.insert(players_list, creature.uid)
				end
			end
		end
	end

	local creature = getTopCreature(position)
	if creature.type == 1 then
		if not(table.find(players_list, creature.uid)) then
			table.insert(players_list, creature.uid)
		end
	end
    return players_list
end

function timeString(timeDiff, no_comas)
    local dateFormat = {
        {"day", timeDiff / 60 / 60 / 24},
        {"hour", timeDiff / 60 / 60 % 24},
        {"minute", timeDiff / 60 % 60},
        {"second", timeDiff % 60}
    }

    local out = {}
    for k, t in ipairs(dateFormat) do
        local v = math.floor(t[2])
        if(v > 0) then
			if(no_comas) then
				table.insert(out, (k < #dateFormat and (#out > 0 and ' ' or '') or ' and ') .. v .. ' ' .. t[1] .. (v ~= 1 and 's' or ''))
			else
				table.insert(out, (k < #dateFormat and (#out > 0 and ', ' or '') or ' and ') .. v .. ' ' .. t[1] .. (v ~= 1 and 's' or ''))
			end            
        end
    end
    
    local ret = table.concat(out)
	if ret:len() < 16 and ret:find("second") then
		local a, b = ret:find(" and ")
		ret = ret:sub(b+1)
	end
	
	return ret
end  

function formatNum(str, sep)
    str = tostring(str):reverse()
    str = str:gsub("(%d)(%d)(%d)", '%1%2%3' .. (sep or " "), math.ceil(str:len() / 3)-1)

    return str:reverse()
end

function getStorageRange(cid, storages_table, returnamount)
	if(type(storages_table) ~= 'table' or not isPlayer(cid)) then
		return false
	end

	local int = 0
	local ret_value = true
	for i = 1, #storages_table do
		if(getCreatureStorage(cid, storages_table[i]) <= 0) then
			if(returnamount == nil or not returnamount) then
				ret_value = false
				break
			end
		else
			int = int + 1
		end
	end

	if(returnamount) then
		return int
	end
	
	return ret_value
end

function canDoQuest(cid, storage)
	if getCreatureStorage(cid, storage) == -1 then
		doCreatureSetStorage(cid, storage, 1)
		return true
	end
	doSendMagicEffect(getThingPosition(cid), CONST_ME_POFF)
	return false
end


function doSendAuraAnimation(cid, particle, radius)
	if(not isCreature(cid)) then
		return false
	end
	
	local pos = getThingPosition(cid)
	doSendAura(pos, particle, radius)
	return true
end

function doSendAuraAnimation(cid, particle, radius, dumpping)
	if(not isCreature(cid)) then
		return false
	end
	
	local pos = getCreaturePosition(cid)
	doSendAura(pos, particle, radius)
	return true
end

function doSendAura(pos, particle, radius)
	if(radius == 4) then
		doSendDistanceShoot({x=pos.x-1, y=pos.y-4, z=pos.z}, {x=pos.x+1, y=pos.y-4, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y-4, z=pos.z}, {x=pos.x+4, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+4, y=pos.y-1, z=pos.z}, {x=pos.x+4, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+4, y=pos.y+1, z=pos.z}, {x=pos.x+1, y=pos.y+4, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y+4, z=pos.z}, {x=pos.x-1, y=pos.y+4, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-1, y=pos.y+4, z=pos.z}, {x=pos.x-4, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-4, y=pos.y+1, z=pos.z}, {x=pos.x-4, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-4, y=pos.y-1, z=pos.z}, {x=pos.x-1, y=pos.y-4, z=pos.z}, particle)
	elseif(radius == 3) then
		doSendDistanceShoot({x=pos.x-1, y=pos.y-3, z=pos.z}, {x=pos.x+1, y=pos.y-3, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y-3, z=pos.z}, {x=pos.x+3, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+3, y=pos.y-1, z=pos.z}, {x=pos.x+3, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+3, y=pos.y+1, z=pos.z}, {x=pos.x+1, y=pos.y+3, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y+3, z=pos.z}, {x=pos.x-1, y=pos.y+3, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-1, y=pos.y+3, z=pos.z}, {x=pos.x-3, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-3, y=pos.y+1, z=pos.z}, {x=pos.x-3, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-3, y=pos.y-1, z=pos.z}, {x=pos.x-1, y=pos.y-3, z=pos.z}, particle)
	elseif(radius == 2) then
		doSendDistanceShoot({x=pos.x-1, y=pos.y-2, z=pos.z}, {x=pos.x+1, y=pos.y-2, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y-2, z=pos.z}, {x=pos.x+2, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+2, y=pos.y-1, z=pos.z}, {x=pos.x+2, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+2, y=pos.y+1, z=pos.z}, {x=pos.x+1, y=pos.y+2, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y+2, z=pos.z}, {x=pos.x-1, y=pos.y+2, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-1, y=pos.y+2, z=pos.z}, {x=pos.x-2, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-2, y=pos.y+1, z=pos.z}, {x=pos.x-2, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-2, y=pos.y-1, z=pos.z}, {x=pos.x-1, y=pos.y-2, z=pos.z}, particle)
	else
		doSendDistanceShoot({x=pos.x-1, y=pos.y-1, z=pos.z}, {x=pos.x-1, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x-1, y=pos.y+1, z=pos.z}, {x=pos.x+1, y=pos.y+1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y+1, z=pos.z}, {x=pos.x+1, y=pos.y-1, z=pos.z}, particle)
		doSendDistanceShoot({x=pos.x+1, y=pos.y-1, z=pos.z}, {x=pos.x-1, y=pos.y-1, z=pos.z}, particle)
	end
	return true
end

function doSendExoriAreaEffect(cid, effect)
	if(not isCreature(cid)) then
		return false
	end
	local pos = getThingPosition(cid)
	doSendMagicEffect({x=pos.x-1, y=pos.y-1, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x-1, y=pos.y, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x-1, y=pos.y+1, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x, y=pos.y-1, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x, y=pos.y+1, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x+1, y=pos.y-1, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x+1, y=pos.y, z=pos.z}, effect)
	doSendMagicEffect({x=pos.x+1, y=pos.y+1, z=pos.z}, effect)

	return true
end

function doSendEventMessage(text, msg_type)
	local players = getChannelUsers(7)
	if(players == nil) then 
		return false
	end
	local msg = TALKTYPE_CHANNEL_O
	if(msg_type) then
		msg = msg_type
	end
	for _, pid in ipairs(players) do
		doPlayerSendChannelMessage(pid, "Info:", text, msg, 7)
	end
	return true
end

function doSendHelpChannelMessage(text)
	local players = getChannelUsers(CHANNEL_HELP)
	if(players == nil) then 
		return false
	end
	local msg = TALKTYPE_CHANNEL_O
	for _, pid in ipairs(players) do
		doPlayerSendChannelMessage(pid, "Server", text, msg, CHANNEL_HELP)
	end
	return true
end

function canPaytoken(cid, amount)
	return ( getPlayerItemCount(cid,12372) >= amount)
end

function doPaytoken(cid, ammount)
	if(doPlayerRemoveItem(cid, 12372,ammount)) then
		return true
	end
	return false
end

function canPay(cid, amount)
	return (getPlayerBalance(cid) >= amount or getPlayerMoney(cid) >= amount)
end

function doPay(cid, ammount)
	if(doPlayerRemoveMoney(cid, ammount) or doPlayerWithdrawMoneyEx(cid, ammount)) then
		return true
	end
	return false
end

function doPayEventTokens(cid, amount)
	return doPlayerRemoveItem(cid, ITEM_EVENT_TOKEN, amount)
end

function doStoreFootballGoal(cid)
	if(not isPlayer(cid)) then
		return false
	end
	local value = getCreatureStorage(cid, 15224)
	if(value == -1) then
		value = 0
	end
	doCreatureSetStorage(cid, 15224, value + 1)
	return true
end

function doAddEventPoint(cid, event_id, score)
	if(not isPlayer(cid)) then
		return false
	end
	local storage = 0
	if(event_id == 1) then --surviving
		storage = 50051
	elseif(event_id == 2) then --shepders
		storage = 50052
	elseif(event_id == 3) then --football
		storage = 50053	
	elseif(event_id == 6) then --dig climb
		storage = 50056
	end
	if(storage == 0) then
		return false
	end
	local value = getCreatureStorage(cid, storage)
	if(value == -1) then
		value = 0
	end
	local to_add = 1
	if(score and score > 0) then
		to_add = score
	end
	doCreatureSetStorage(cid, storage, value + to_add)
	return true
end

function getMoney(itemid, ret)
	local money = {[2148] = {1}, [2152] = {100}, [2160] = {10000}}
	local its_money = money[itemid]
	if(not its_money) then
		return false
	end
	if(ret) then
		return its_money[1]
	end
	return true
end

function isSummon(cid)
	if(getCreatureMaster(cid)) then
		return true
	end
	return false
end

function doDelayedTargetCombat(cid, combat, var)
	if(isPlayer(cid) and isCreature(variantToNumber(var))) then
		doCombat(cid, combat, var)
	elseif(isPlayer(cid)) then --maybe area var?
		if(variantToPosition(var)) then
			doCombat(cid, combat, var)
		end
	end
	return true
end

function doGratz(cid) --TODO: CHECK IF NOT OVERUSED, CUZ SAVE IS HERE.
	if(not isPlayer(cid)) then
		return false
	end
	local effects = {CONST_ME_MAGIC_BLUE, CONST_ME_MAGIC_RED, CONST_ME_MAGIC_GREEN, CONST_ME_SOUND_GREEN, CONST_ME_SOUND_RED, CONST_ME_SOUND_YELLOW, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_WHITE, CONST_ME_GIFT_WRAPS, CONST_ME_FIREWORK_YELLOW, CONST_ME_FIREWORK_RED, CONST_ME_FIREWORK_BLUE}
	doSendMagicEffect(thingPos(cid), effects[math.random(1, #effects)])
	doSendMagicEffect(thingPos(cid), effects[math.random(1, #effects)])
	doSendAnimatedText(thingPos(cid), "Gratz!", COLOR_LIGHTGREEN)
   --doPlayerSaveEx(cid)
	return true
end

function doSuccess(cid) --TODO: CHECK IF NOT OVERUSED, CUZ SAVE IS HERE.
	if(not isPlayer(cid)) then
		return false
	end
	local effects = {CONST_ME_MAGIC_BLUE, CONST_ME_MAGIC_RED, CONST_ME_MAGIC_GREEN, CONST_ME_SOUND_GREEN, CONST_ME_SOUND_RED, CONST_ME_SOUND_YELLOW, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_PURPLE, CONST_ME_SOUND_BLUE, CONST_ME_SOUND_WHITE, CONST_ME_GIFT_WRAPS, CONST_ME_FIREWORK_YELLOW, CONST_ME_FIREWORK_RED, CONST_ME_FIREWORK_BLUE}
	doSendMagicEffect(thingPos(cid), effects[math.random(1, #effects)])
	doSendMagicEffect(thingPos(cid), effects[math.random(1, #effects)])
	doSendAnimatedText(thingPos(cid), "SUCCESS!", COLOR_LIGHTGREEN)
   --doPlayerSaveEx(cid)
	return true
end

function doSendLightEffect(cid, effect, count, reverse, max_tiles)
	local i = 0
	local position = getCreaturePosition(cid)
	local tmp = 20
	if(count and count > 0) then
		tmp = count
	end
	local range_x = 7
	local range_y = 5
	if(max_tiles) then
		range_x = max_tiles
		range_y = max_tiles
	end
	if(reverse) then
		while i <= tmp do
			doSendDistanceShoot({x = position.x + math.random(-range_x, range_x), y = position.y + math.random(-range_y, range_y), z = position.z}, position, effect)
			i = i + 1
		end
	else
		while i <= tmp do
			doSendDistanceShoot(position, {x = position.x + math.random(-range_x, range_x), y = position.y + math.random(-range_y, range_y), z = position.z}, effect)
			i = i + 1
		end
	end
	
	return true
end

function isValidMoney(value)
	if(value == nil) then
		return false
	end

	return (value > 0 and value <= 9999999999)
end

function getSlotName(slot)
	local slots = {
		[CONST_SLOT_FIRST] = "head",
		[CONST_SLOT_HEAD] = "head",
		[CONST_SLOT_NECKLACE] = "necklace",
		[CONST_SLOT_BACKPACK] = "backpack",
		[CONST_SLOT_ARMOR] = "armor",
		[CONST_SLOT_RIGHT] = "hand",
		[CONST_SLOT_LEFT] = "hand",
		[CONST_SLOT_LEGS] = "legs",
		[CONST_SLOT_FEET] = "feet",
		[CONST_SLOT_RING] = "ring",
		[CONST_SLOT_AMMO] = "ammo",
		[CONST_SLOT_LAST] = "ammo"
	}
	local slot_name = slots[slot]
	if((not mission) or (not mission[1])) then
		return slot_name
	end
	return "unknown"
end

function setHealingFormula(combat, type, minl, maxl, minm, maxm, min, max)
	local min, max = min or 0, max or 0
	return setCombatFormula(combat, type, 1, 0, 1, 0, minl, maxl, minm, maxm, min, max)
end

function doTeleportToTemple(cid)
	if(isPlayer(cid)) then
        doRestoreFixedSpeed(cid)
		doTeleportThing(cid, getClosestFreeTile(cid, {x=math.random(997, 1004), y=math.random(998, 1003), z=7}))
		doSendMagicEffect(getThingPosition(cid), CONST_ME_TELEPORT)
		doSetPlayerCanLogout(cid, true)

	end
	return true
end

function doChangeOutfitColor(cid, color, head_only)
	local tmp = getCreatureOutfit(cid)
	tmp.lookHead = color
	tmp.lookBody = color
	if(not head_only) then
		tmp.lookLegs = color
		tmp.lookFeet = color
	end
	doCreatureChangeOutfit(cid, tmp)
	return true
end

function isPvpProtected(cid)
	if(getPlayerLevel(cid) <= 20) then
		return true
	end
	return false
end

function doRestoreOutfitColors(cid) --15185:15188
	local tmp = getCreatureOutfit(cid)
	local tmpHead = getCreatureStorage(cid, 15185)
	if(tmpHead >= 0 and tmpHead < 133) then
		tmp.lookHead = tmpHead
	end
	local tmpBody = getCreatureStorage(cid, 15186)
	if(tmpBody >= 0 and tmpBody < 133) then
		tmp.lookBody = tmpBody
	end
	local tmpLegs = getCreatureStorage(cid, 15187)
	if(tmpLegs >= 0 and tmpLegs < 133) then
		tmp.lookLegs = tmpLegs
	end
	local tmpFeet = getCreatureStorage(cid, 15188)
	if(tmpFeet >= 0 and tmpFeet < 133) then
		tmp.lookFeet = tmpFeet
	end
	local lookType = getCreatureStorage(cid, "ctfOutfit")
	if(lookType > 0) then
		tmp.lookType = lookType
	end
	doCreatureChangeOutfit(cid, tmp)
	return true
end

function doSaveOutfitColors(cid)
	local tmp = getCreatureOutfit(cid)
	if(tmp.lookHead >= 0 and tmp.lookHead < 133) then
		doCreatureSetStorage(cid, 15185, tmp.lookHead)
	end
	if(tmp.lookBody >= 0 and tmp.lookBody < 133) then
		doCreatureSetStorage(cid, 15186, tmp.lookBody)
	end
	if(tmp.lookLegs >= 0 and tmp.lookLegs < 133) then
		doCreatureSetStorage(cid, 15187, tmp.lookLegs)
	end
	if(tmp.lookFeet >= 0 and tmp.lookFeet < 133) then
		doCreatureSetStorage(cid, 15188, tmp.lookFeet)
	end
	if(tmp.lookType > 0) then
		doCreatureSetStorage(cid, "ctfOutfit", tmp.lookType)
	end
	return true
end

function isAfk(cid)
	local ret = false
	local idleTime = getPlayerIdleTime(cid)
	if(idleTime > (15 * 60 * 1000)) then
		ret = true
	end
	return ret
end

function isOnTrainers(cid)
	return (getCreatureStorage(cid, 785423) == 1)
end

function doCheckEventForMcing(cid, event_id)
	local ret = true
	local _ip = getPlayerIp(cid)
	if(not _ip or _ip == 0) then
		_ip = nil
	end
	local list = doCreateList(15110, event_id) --player list who joined
	if(not list) then
		--print('this')
		return true
	end
	
	local ips = {} --list of all players ip who joined event
	for _, pid in ipairs(list) do
		local ip = getPlayerIp(pid)
		if(ip ~= 0) then
			table.insert(ips, ip)
		end
	end
	
	local total = 0	
	--print('table getn '..table.getn(ips)..'')
	if(table.getn(ips) > 0) then 
		local tmp = table.find(ips, _ip)
		if(tmp ~= nil) then	
			total = table.countElements(ips, _ip)
		end
	end
	--print(total)
	if(total > 1) then
		ret = false
	end
	return ret
end

function getNearbyTiles(pos, range, include_center)
	local positions = {}	
	table.insert(positions, {x=pos.x-range, y=pos.y-range, z=pos.z})
	table.insert(positions, {x=pos.x-range, y=pos.y, z=pos.z})
	table.insert(positions, {x=pos.x-range, y=pos.y+range, z=pos.z})
	table.insert(positions, {x=pos.x, y=pos.y-range, z=pos.z})
	table.insert(positions, {x=pos.x, y=pos.y+range, z=pos.z})
	table.insert(positions, {x=pos.x+range, y=pos.y-range, z=pos.z})
	table.insert(positions, {x=pos.x+range, y=pos.y, z=pos.z})
	table.insert(positions, {x=pos.x+range, y=pos.y+range, z=pos.z})
	if(include_center) then
		table.insert(positions, {x=pos.x, y=pos.y, z=pos.z})
	end
	return positions
end

function doCheckGuildWarEnd(cid)
	if(not isPlayer(cid)) then
		return false
	end
	
	local guild_id = getPlayerGuildId(cid)
	if(not guild_id or guild_id <= 0) then
		return false
	end
	
	local guild_name = getPlayerGuildName(cid)
	--print('we got guild,logout')
	local war_state = getCreatureStorage(cid, guild_name)
	if(not war_state or war_state <= 0) then
		--print('war not ended,l ogout')
		return false
	elseif(war_state == 1) then
		--print('war ended, logout')
		doCreatureSetStorage(cid, guild_name, -1)
		local wins = getStorage(guild_name)
		if(not wins or wins <= 0) then
			wins = 0
		end
		wins = wins + 1
		doSetStorage(guild_name, wins)
	end
	return true
end

function doCheckForWarReward(cid)
	if(not isPlayer(cid)) then
		return false
	end
	
	local guild_id = getPlayerGuildId(cid)
	if(not guild_id or guild_id <= 0) then
		return false
	end
	--doPlayerOpenChannel(cid, CHANNEL_GUILD)
	local guild_name = getPlayerGuildName(cid)
	--print('we got guild')
	local war_state = getStorage(guild_name)
	if(not war_state or war_state <= 0) then
		--print('not war_State')
		return false
	end

	if(war_state == 1) then --first time
		local got_outfit = getCreatureStorage(cid, 20022)
		if(got_outfit ~= 1) then
			doCreatureSetStorage(cid, 20022, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have won your first war and received Warmaster outfit as a reward!")
		end
	elseif(war_state == 2) then --addon
		local got_outfit = getCreatureStorage(cid, 20022)
		if(got_outfit == 1 and not canPlayerWearOutfitId(cid, 22, 1)) then
			doPlayerAddOutfitId(cid, 22, 1)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have won war and received Warmaster addon as reward!")
		end
	elseif(war_state == 3) then --2
		local got_outfit = getCreatureStorage(cid, 20022)
		if(got_outfit == 1 and not canPlayerWearOutfitId(cid, 22, 2)) then
			doPlayerAddOutfitId(cid, 22, 2)
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Congratulations! You have won the war and received Warmaster addon as reward!")
		end
	end
	return true
end

function doSetFixedSpeed(cid, speed)
	local speed_now = getCreatureSpeed(cid)
	local delta = speed_now - speed
	doChangeSpeed(cid, -delta)
	doCreatureSetStorage(cid, 678989, delta)
	return true		
end

function doRestoreFixedSpeed(cid)
	local delta = getCreatureStorage(cid, 678989)
	if(delta > 0 or delta < -1) then
		doChangeSpeed(cid, delta)
		doCreatureSetStorage(cid, 678989, 0)
	end
	return true
end

function doWarnAboutWar(cid)
	local guild, enemy, guildFrags, enemyFrags = getPlayerGuildId(cid)
	if(not guild or guild <= 0) then
		return false
	end
	local fightingGuilds = {}
	local tmp = db.getResult("SELECT `guild_id`,  `enemy_id`, `guild_kills`, `enemy_kills`, `frags` FROM `guild_wars` WHERE `status` = 1 and (`guild_id` = "..guild.." or  `enemy_id` = "..guild.. ")  ;")
	local warString = ""
	if(tmp:getID() ~= -1) then
		local i = 1
	 
		repeat	 
			if(tmp:getDataInt("guild_id") == guild) then
				enemy = tmp:getDataInt("enemy_id")
				guildFrags = tmp:getDataInt("guild_kills")
				enemyFrags = tmp:getDataInt("enemy_kills")
			else
				enemy = tmp:getDataInt("guild_id")
				guildFrags = tmp:getDataInt("enemy_kills")
				enemyFrags = tmp:getDataInt("guild_kills")
			end
			local enemyName, _tmp = "", db.getResult("SELECT `name` FROM `guilds` WHERE `id` = " .. enemy)
			if(_tmp:getID() ~= -1) then
				enemyName = _tmp:getDataString("name")
				_tmp:free()	 
			end
	 
			fightingGuilds[i] = {}
			fightingGuilds[i].name = enemyName
			fightingGuilds[i].guildFrags = guildFrags
			fightingGuilds[i].enemyFrags = enemyFrags
			fightingGuilds[i].limit = tmp:getDataInt("frags")
	 
			i = i + 1
		until not(tmp:next())
		tmp:free()
	 
		table.sort(fightingGuilds, function (a, b)
			return (a.name < b.name)
		end)
	 
		for k, v in pairs(fightingGuilds) do	 
			if (v.guildFrags  < v.limit and v.enemyFrags < v.limit  ) then
				if (warString == "") then
					warString = "Your guild is currently in war with the " .. v.name .. " (" .. v.guildFrags .. ":" .. v.enemyFrags .. " frags, limit ".. v.limit ..")"
				else
					warString = warString .. " and with the " .. v.name .. " (" .. v.guildFrags .. ":" .. v.enemyFrags.." frags, limit ".. v.limit .. ")"
				end
			end
		end
	 
	end
	 
	if (warString ~= "") then
		doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, warString .. ".")
	end
	return true
end

function isPosRealAndFree(where, uid)
	for i = STACKPOS_GROUND, 5 do
		where.stackpos = i
		local tile = getTileThingByPos(where)
		if tile.itemid ~= 0 and not isCreature(tile.uid) then
			if hasProperty(tile.uid, CONST_PROP_BLOCKPATHFIND) or hasProperty(tile.uid, CONST_PROP_BLOCKINGANDNOTMOVABLE) or hasProperty(tile.uid, CONST_PROP_BLOCKSOLID) then
				return false
			end
		end
	end
	
	for i = STACKPOS_TOP_CREATURE - 5, STACKPOS_TOP_MOVEABLE_ITEM_OR_CREATURE do
		where.stackpos = i
		tile = getTileThingByPos(where)
		if tile.itemid ~= 0 and not isCreature(tile.uid) then
			if hasProperty(tile.uid, CONST_PROP_BLOCKPATHFIND) or hasProperty(tile.uid, CONST_PROP_BLOCKINGANDNOTMOVABLE) or hasProperty(tile.uid, CONST_PROP_BLOCKSOLID) then
				return false
			end
		end
	end
	
	if(uid and uid > 0) then
		return (doTileQueryAdd(uid, where, 4, false) == 0)
	end
	return true
end

function doCleanOutfitCondition(cid)
	if(hasCondition(cid, CONDITION_OUTFIT)) then
		 doRemoveCondition(cid, CONDITION_OUTFIT)
	end
	return true
end

function doWarnAboutNewSpells(cid)
	local level = getPlayerLevel(cid)
	local new_spells = {}
	for i = 0, getPlayerInstantSpellCount(cid) - 1 do
		local spell = getPlayerInstantSpellInfo(cid, i)
		if(level == spell.level) then
			table.insert(new_spells, spell)
		end
	end
	if(#new_spells > 0) then
		local spells_str = "New spell"..((#new_spells > 1) and "s" or "").." unlocked: "
		local start = true
		for _, spell in ipairs(new_spells) do
			if(start) then
				spells_str = spells_str..""..spell.words..""
				start = false
			else
				spells_str = spells_str..", "..spell.words..""
			end
		end
		spells_str = spells_str.."."
		doPlayerSendTextMessage(cid,  MESSAGE_STATUS_CONSOLE_ORANGE, spells_str)
		doSendAnimatedText(thingPos(cid), "New Spell!", math.random(1,255))
	end
	return true
end

function getMoneyFromPos(positions, amount)
	local ret = 0
	for _, position in ipairs(positions) do
		position.stackpos = STACKPOS_TOP_MOVABLE_ITEM_OR_CREATURE
		local tmp_item = getThingfromPos(position)
		local tmp_amount = 0
		while(tmp_item.uid > 0 and getMoney(tmp_item.itemid, false)) do
			tmp_amount = tmp_item.type --2
			if(amount and (ret + getMoney(tmp_item.itemid, true) * tmp_amount) > amount) then --if 135 and (0 + 100 )* 2 > 135
				if(getMoney(tmp_item.itemid, true) > (amount - ret)) then --100 > (135 - 0)
					doSendMagicEffect(thingPos(tmp_item.uid), CONST_ME_POFF)
					doRemoveItem(tmp_item.uid, 1)
					local return_money = getMoney(tmp_item.itemid, true) - (amount - ret)				
					doCreateMoneyToPos(return_money, position)					
					return amount
				elseif((getMoney(tmp_item.itemid, true) * tmp_amount) > (amount - ret)) then
					--print('here')
					doSendMagicEffect(thingPos(tmp_item.uid), CONST_ME_POFF)
					local ro_remove = math.ceil((amount - ret) / getMoney(tmp_item.itemid, true)) -- (135 - 0) / 100
					--print(ro_remove)
					doRemoveItem(tmp_item.uid, ro_remove)
					local return_money = (getMoney(tmp_item.itemid, true) * ro_remove) - (amount - ret)				
					doCreateMoneyToPos(return_money, position)					
					return amount
				else
					doSendMagicEffect(thingPos(tmp_item.uid), CONST_ME_POFF)
					local ro_remove = math.floor((amount - ret) / getMoney(tmp_item.itemid, true))-- (135 - 0) / 100
					doRemoveItem(tmp_item.uid, ro_remove)
					ret = ret + ro_remove * getMoney(tmp_item.itemid, true) -- 0 + 100	
					return ret
				end
			else
				ret = ret + tmp_amount * getMoney(tmp_item.itemid, true)
				doSendMagicEffect(thingPos(tmp_item.uid), CONST_ME_POFF)
				doRemoveItem(tmp_item.uid, tmp_amount)
			end

			tmp_item = getThingfromPos(position)
		end

		if(amount and ret >= amount) then
			return ret	
		end

	end
	return ret
end 

function doCreateMoneyToPos(amount, topos)
    while amount >= 10000 do
        doCreateItem(ITEM_CRYSTAL_COIN,1,topos)
        amount = amount - 10000
    end
    while amount >= 100 and amount < 10000 do
        doCreateItem(ITEM_PLATINUM_COIN,1,topos)
        amount = amount - 100
    end
    while amount >= 1 and amount < 100 do
        doCreateItem(ITEM_GOLD_COIN,1,topos)
        amount = amount - 1
    end
	return true
end 

function getPlayerPing(cid)
	local c = getPlayerLastPong(cid)
	local l = getPlayerLastPing(cid)

	if not c or not l then
		return 'Disconected'
	end

	local ping = math.floor((c-l)/10)
	if ping < 0 then
		if ping*-1 > 2000 then
			return 'Disconected'
		end
		return 'Wating response'
	end

	return ping
end

BATTLE_TIME = 30
function isTotallyFreeFromBattle(cid)
	if(not isPlayer(cid)) then
		return true
	end

	if(isPlayerPzLocked(cid)) then
		return false
	end

	local byMonster = getLastAtkedByMonster(cid)
	local byPlayer = getLastAtkedByPlayer(cid)
	if((byPlayer > 0 and byPlayer < 240) or (byMonster > 0  and byMonster < BATTLE_TIME)) then
		return false
	end

	return (not hasCondition(cid, CONDITION_INFIGHT))
end

function isFreeFromBattle(cid)
	if(isPlayerPzLocked(cid)) then
		return false
	end
	
	local byMonster = getLastAtkedByMonster(cid)
	local byPlayer = getLastAtkedByPlayer(cid)
	if((byPlayer > 0 and byPlayer < 120) or (byMonster > 0  and byMonster < BATTLE_TIME)) then
		return false
	end
	
	return true
end

function whenBattleEnds(cid)
	local when = 1
	local byMonster = getLastAtkedByMonster(cid)
	local byPlayer = getLastAtkedByPlayer(cid)
	if(byMonster > 0 and byMonster < BATTLE_TIME) then
		when = BATTLE_TIME - byMonster
	end
	
	if(byPlayer > 0 and byPlayer < 120 and (when == 1 or (120 - byPlayer > when))) then
		when = 120 - byPlayer
	end
	
	if(isPlayerPzLocked(cid)) then
		when = BATTLE_TIME
	end
	
	return when
end

function doForceManaShield(cid)
	local basevoc = getBaseVocation(cid)
	if(basevoc ~= 3) then
		if(not gotPlayerManaShield(cid)) then
			doPlayerSwitchManaShield(cid)
			doSendMagicEffect(thingPos(cid), CONST_ME_LOSEENERGY)
			doSendAnimatedText(thingPos(cid), "ON!", COLOR_LIGHTBLUE)
		end
	end
	return true
end

function doKickPlayer(cid)
	if(isPlayer(cid)) then
		doRemoveCreature(cid, true)
	end
	return true
end

function getShortMTime() --time since 01.09.2012 00-00 in mili seconds
	return (os.mtime() - 1346475600000)
end

function getShortTime() --time since 01.09.2012 00-00 in seconds
	return (os.time() -  1346475600)
end

function doResetNpcHealth(id)
	if(getCreatureHealth(id) > 10) then
		local toRemove = getCreatureHealth(id) - 10
		doCreatureAddHealth(id, -toRemove, CONST_ME_HITBYPOISON, COLOR_GREEN, true)
	end
	return true
end

function doFormItemsString(array)
	local str = ""

	local tmpItemID = 0
	local tmpItemCount = 0
	local tmpItemName = ""

	local cnt = 0
	for _, itemPair in ipairs(array) do
		cnt = cnt + 1
		tmpItemID = itemPair[1]
		tmpItemCount = itemPair[2]
		if(tmpItemCount > tmpItemID) then
			tmpItemID = tmpItemCount
			tmpItemCount = itemPair[1]
		end

		tmpItemName = getItemNameById(tmpItemID)
		if(isItemStackable(tmpItemID)) then
			tmpItemName = getItemPluralNameById(tmpItemID)
		end

		if(str == "") then --first
			if(tmpItemCount > 0) then
				str = tmpItemCount.." "..tmpItemName
			else
				str = tmpItemName
			end
		else
			if(cnt == table.size(array)) then --last
				if(tmpItemCount > 0) then
					str = str.." and "..tmpItemCount.." "..tmpItemName
				else
					str = str.." and "..tmpItemName
				end
			else
				if(tmpItemCount > 0) then
					str = str..", "..tmpItemCount.." "..tmpItemName
				else
					str = str..", "..tmpItemName
				end
			end
		end
	end
	return str
end

function doPlayerCheckForItems(cid, array)
	local ret = true

	local str = ""

	local tmpItemID = 0
	local tmpItemCount = 0
	local tmpItemName = ""

	local cnt = 0
	for _, itemPair in ipairs(array) do
		cnt = cnt + 1
		tmpItemID = itemPair[1]
		tmpItemCount = itemPair[2]
		if(tmpItemCount > tmpItemID) then
			tmpItemID = tmpItemCount
			tmpItemCount = itemPair[1]
		end

		if(getPlayerItemCount(cid, tmpItemID) < tmpItemCount) then --got no such items
			ret = false
			tmpItemCount = tmpItemCount - getPlayerItemCount(cid, tmpItemID)
			if(tmpItemCount <= 0) then
				return false, "Error, report this to gamemaster. Errcode: 3666sg"
			end

			tmpItemName = getItemNameById(tmpItemID)
			if(isItemStackable(tmpItemID)) then
				tmpItemName = getItemPluralNameById(tmpItemID)
			end

			if(str == "") then --first
				if(tmpItemCount > 0) then
					str = tmpItemCount.." "..tmpItemName
				else
					str = tmpItemName
				end
			else
				if(cnt == table.size(array)) then --last
					if(tmpItemCount > 0) then
						str = str.." and "..tmpItemCount.." "..tmpItemName
					else
						str = str.." and "..tmpItemName
					end
				else
					if(tmpItemCount > 0) then
						str = str..", "..tmpItemCount.." "..tmpItemName
					else
						str = str..", "..tmpItemName
					end
				end
			end
		end
	end

	return ret, str
end

function doPlayerRemoveItems(cid, array)
	local tmpItemID = 0
	local tmpItemCount = 0

	for _, itemPair in ipairs(array) do
		tmpItemID = itemPair[1]
		tmpItemCount = itemPair[2]
		if(tmpItemCount > tmpItemID) then
			tmpItemID = tmpItemCount
			tmpItemCount = itemPair[1]
		end

		doPlayerRemoveItem(cid, tmpItemID, tmpItemCount)
	end
	return true	
end

function valid(f)
	return function(p, ...)
		if(isCreature(p)) then
			return f(p, ...)
		end
	end
end

function doPlayerAddRecipe(cid, recipeId)
	if(isPlayer(cid)) then
		local recipe = doPlayerAddItem(cid, CRAFT_RECIPE, 1, true)
		if(recipe) then
			return doItemSetAttribute(recipe, "aid", (20000 + recipeId))
		end
	end

	return false
end

function getGradeByLevel(level)
	local grade = 1
	if(level >= 30 and level < 70) then
		grade = 2
	elseif(level >= 70 and level < 120) then
		grade = 3
	elseif(level >= 120 and level < 170) then
		grade = 4
	elseif(level >= 170 and level < 225) then
		grade = 5
	elseif(level >= 225 and level < 275) then
		grade = 6
	elseif(level >= 275 and level < 325) then
		grade = 7
              elseif(level >= 325 and level < 400) then
		grade = 8
             elseif(level >= 400 and level < 450) then
		grade = 9
              elseif(level >= 450) then
		grade = 10
	end

	return grade
end

function doPlayerAddAbilityStone(cid, pre_level, pre_grade, pre_count)
	local level = getPlayerLevel(cid)
	if(pre_level ~= nil) then
		level = pre_level
	end

	local count = 1
	if(pre_count ~= nil and pre_count and pre_count > 0) then
		count = pre_count
	end

	local itemId = 14770
	local grade = 1
	if((level >= 30 and level < 70) or pre_grade == 2) then
		grade = 2
		itemId = 14763
	elseif((level >= 70 and level < 120) or pre_grade == 3) then
		grade = 3
		itemId = 14769
	elseif((level >= 120 and level < 170) or pre_grade == 4) then
		grade = 4
		itemId = 14767
	elseif((level >= 170 and level < 225) or pre_grade == 5) then
		grade = 5
		itemId = 14766
	elseif((level >= 225 and level < 275) or pre_grade == 6) then
		grade = 6
		itemId = 14765
	elseif((level >= 275 and level < 325) or pre_grade == 7) then
		grade = 7
		itemId = 14764
	elseif((level >= 325 and level < 400) or pre_grade == 8) then
		grade = 8
		itemId = 14771
            elseif((level >= 400 and level < 450) or pre_grade == 9) then
		grade = 9
		itemId = 14768
  elseif((level >= 450) or pre_grade == 10) then
		grade = 10
		itemId = 15420
	end

	return doPlayerAddItem(cid, itemId, count, true)
end

function doPlayerAddJewelryTool(cid, grade)
	local tool = doPlayerAddItem(cid, ITEM_JEWERLY_TOOL, 1, true)
	if(tool) then
		return doItemSetAttribute(tool, "grade", grade)
	end

	return false
end

G_MAGICGEMS = {
	[1] = ITEM_GEM_GRADE_1,
	[2] = ITEM_GEM_GRADE_2,
	[3] = ITEM_GEM_GRADE_3,
	[4] = ITEM_GEM_GRADE_4,
	[5] = ITEM_GEM_GRADE_5,
	[6] = ITEM_GEM_GRADE_6,
	[7] = ITEM_GEM_GRADE_7,
	[8] = ITEM_GEM_GRADE_8,
	[9] = ITEM_GEM_GRADE_9,
	[10] = ITEM_GEM_GRADE_10
}

function doPlayerAddMagicGem(cid, grade, count)
	return doPlayerAddItem(cid, G_MAGICGEMS[grade], count, true)
end

function getItemGrade(item)
	if(item and item.uid) then
		return getRealItemInfo(item.uid, false) and getRealItemInfo(item.uid, false).grade or 0
	end

	return 0
end

function getMagicnessString(magicness)
	local ret = ""
	if(magicness == MAG_MANAREGEN) then
		ret = "of mentality"
	elseif(magicness == MAG_HEALTHREGEN) then
		ret = "of endurance"
	elseif(magicness == MAG_DODGE) then
		ret = "of shadows"
	elseif(magicness == MAG_REPEL) then
		ret = "of repulsion"
	elseif(magicness == MAG_SPEED) then
		ret = "of freedom"
	elseif(magicness == MAG_ARMOR) then
		ret = "of fortitude"
	elseif(magicness == MAG_RESIST) then
		ret = "of resistance"
	elseif(magicness == MAG_HEALTH) then
		ret = "of vitality"
	elseif(magicness == MAG_MANA) then
		ret = "of wisdom"
	elseif(magicness == MAG_CRITICAL) then
		ret = "of luck"
	elseif(magicness == MAG_STUN) then
		ret = "of thunder"
	elseif(magicness == MAG_LIFESTEAL) then
		ret = "of leeching"
	elseif(magicness == MAG_SHARPNESS) then
		ret = "of rending"
	elseif(magicness == MAG_BOUNCE) then
		ret = "of bouncing"	
	end

	return ret
end

function doStopMonsterActions(cid)
	doCreatureSetStorage(cid, "noActions", 1)
	doCreatureSetNoMove(cid, true)
	return true
end

function doReleaseMonsterActions(cid)
	doCreatureSetStorage(cid, "noActions", 0)
	doCreatureSetNoMove(cid, false)
	return true
end

function safeRemove(pos, id)
	local item = getTileItemById(pos, id)
	if(item and item.uid > 0) then
		doRemoveItem(item.uid)
	end

	return true
end

function saveTransform(pos, id, newid)
	local item = getTileItemById(pos, id)
	if(item and item.uid > 0) then
		doTransformItem(item.uid, newid)
	end

	return true
end

function doPlaceRandomDoll() --time traveller npc
	--place new doll
	local dolls = {13624, 13626, 13650, 13666, 13625, 13627, 13629, 13618, 13621, 13623, 13649, 13648, 13630, 13652, 13670, 13647}		
	local itemid = dolls[math.random(1,table.size(dolls))]

	local picked = getRandomMonsterOnline()
	if(picked and isMonster(picked)) then
		local createPos = thingPos(picked)
		doCreateItem(itemid, 1, createPos)
		local save = {itemid,  createPos.x, createPos.y, createPos.z}
		doSetStorage("prevDoll", table.serialize(save))
	end

	return true
end

function logToFare(string)
	local fare = getCreatureByName("Fare")
	if(fare and fare > 0) then
		doPlayerSendTextMessage(fare, MESSAGE_STATUS_CONSOLE_RED, string)
	else
		print("Fare msg: "..string)
	end
	return true
end

function sendLongTextMessage(cid, msgType, str)
	if(string.len(str) > 250) then
		local lenght = 250
		local start = 1
		while(start <= string.len(str)) do
			doPlayerSendTextMessage(cid, msgType, string.sub(str, start, lenght))
			start = start + 250
			if(lenght + 250 > string.len(str)) then
				lenght = string.len(str)
			else
				lenght = lenght + 250
			end
		end
		--string.sub("Hello Lua user", 7, 9)   -- from character 7 until and including 9
	else
		doPlayerSendTextMessage(cid, msgType, str)
	end
	return true
end

function isArray(arg)
	return type(arg) == 'table'
end

function isAbilityStone(item)
	if(isNumber(item)) then
		return ((tonumber(item) >= 14763 and tonumber(item) <= 14771) or tonumber(item) == 15420)
	end

	if(item.uid) then
		local id = getRealItemInfo(item.uid, false).grade
		return ((id >= 14763 and id <= 14771) or tonumber(item) == 15420)
	end

	return false
end

function getAbStoneID(grade)
	local ID = 0

	if(grade == 1) then
		ID = 14770
	elseif(grade == 2) then
		ID = 14763
	elseif(grade == 3) then
		ID = 14769
	elseif(grade == 4) then
		ID = 14767
	elseif(grade == 5) then
		ID = 14766
	elseif(grade == 6) then
		ID = 14765
	elseif(grade == 7) then
		ID = 14764
	elseif(grade == 8) then
		ID = 14771
              elseif(grade == 9) then
		ID = 14768
             elseif(grade == 10) then
		ID = 15420
	end

	return ID
end

function getMagicGemID(grade)
	local ID = 0

	if(grade == 1) then
		ID = 2146
	elseif(grade == 2) then
		ID = 2150
	elseif(grade == 3) then
		ID = 2149
	elseif(grade == 4) then
		ID = 2147
	elseif(grade == 5) then
		ID = 7759
	elseif(grade == 6) then
		ID = 7762
	elseif(grade == 7) then
		ID = 7761
	elseif(grade == 8) then
		ID = 7760
             elseif(grade == 9) then
		ID = 12543
             elseif(grade == 10) then
		ID = 15403
	end

	return ID
end

function getMaxRarity(grade, weapon)
	local maxRarity = 0
	if(grade == 1) then
		maxRarity = 4
	elseif(grade == 2) then
		maxRarity = 5
	elseif(grade == 3) then
		maxRarity = 6
	elseif(grade == 4) then
		maxRarity = 8
	elseif(grade == 5) then
		maxRarity = 10
	elseif(grade == 6) then
		maxRarity = 13
	elseif(grade == 7) then
		maxRarity = 16
	elseif(grade == 8) then
		maxRarity = 20
              elseif(grade == 9) then
		maxRarity = 25
              elseif(grade == 10) then
		maxRarity = 32
	end

	if(weapon) then
		maxRarity = maxRarity * 2.6
	end

	return maxRarity
end



G_PRICES = {
	--mwalls
	[2293] = {cost = 1500, add_charges = 20, descr = "magic level 9, 20 seconds duration"},
	[2269] = {cost = 1500, add_charges = 20, descr = "magic level 25, 45 seconds duration"},
	[2261] = {cost = 1200, add_charges = 15, descr = "Destroys poison, fire and energy fields created by creatures."},
	[2305] = {cost = 3400, add_charges = 5, descr = "Creates 9 fields which deals medium damage for 30 seconds."},
	[2301] = {cost = 1200, add_charges = 10, descr = "Creates single field which deals medium damage for 30 seconds."},
	[2277] = {cost = 1200, add_charges = 10, descr = "Creates single field which deals high damage for 12.5 seconds."},
	

	--ek
	[2265] = {cost = 70, add_charges = 20, descr = "can be used knights"},
	[7588] = {cost = 70, add_charges = 20, descr = "can be used by knight of level 8 or above"},
	[7591] = {cost = 450, add_charges = 20, descr = "can be used by knights of level 150 or above"},
	[8473] = {cost = 1000, add_charges = 100, descr = "can be used by knights of level 600 or above"},
	[26031] = {cost = 1800, add_charges = 100, descr = "can be used by knights of level 1000 or above"},
	[2272] = {cost = 2600, add_charges = 100, descr = "can be used by knights of level 1500 or above"},
	[2275] = {cost = 3300, add_charges = 100, descr = "can be used by knights of level 2000 or above"},
	[2276] = {cost = 4500, add_charges = 100, descr = "can be used by knights of level 2500 or above"},
	
	--mage
	[7620] = {cost = 70, add_charges = 20, descr = "can be used by mages of level 8 or above"},
	[7589] = {cost = 450, add_charges = 20, descr = "can be used by mages of level 150 or higher"},
	[7590] = {cost = 1000, add_charges = 100, descr = "can be used by mages of level 600 or higher"},
	[26029] = {cost = 1800, add_charges = 100, descr = "can be used by mages of level 1000 or higher"},
	[2297] = {cost = 2600, add_charges = 100, descr = "can be used by mages of level 1500 or higher"},
	[2296] = {cost = 3300, add_charges = 100, descr = "can be used by mages of level 2000 or above"},
	[2299] = {cost = 4500, add_charges = 100, descr = "can be used by mages of level 2500 or above"},


	--paladin	
	[8472] = {cost = 70, add_charges = 20, descr = "can be used by paladin of level 8 or above"},
	[26030] = {cost = 450, add_charges = 20, descr = "can be used by paladin of level 150 or higher"},
	[2281] = {cost = 1000, add_charges = 100, descr = "can be used by paladin of level 600 or higher"},
	[2278] = {cost = 1800, add_charges = 100, descr = "can be used by paladin of level 1000 or higher"},
	[2280] = {cost = 2600, add_charges = 100, descr = "can be used by paladin of level 1500 or higher"},
	[2282] = {cost = 3300, add_charges = 100, descr = "can be used by paladin of level 2000 or above"},
	[2284] = {cost = 4500, add_charges = 100, descr = "can be used by paladin of level 2500 or above"}
}

function getPlayerExpRate(cid)
    local exp_rate_potion = 0
    local exp_rate_globale = 0
    local exp_rate_20_potion = 0
    local exp_rate_orb = 0
    local dunge_exp_rate_potion = 0
    local golden_account_exp = 0
    local stamin_premium_exp = 0
    local event_exp_rate_potion = 0
    local roulette_exp_rate_potion = 0
    local stamina_full = 40 * 60

        if getPlayerStorageValue(cid, 785411) >= os.time() then
            exp_rate_potion = 0.25
            else
               exp_rate_potion = 0
        end

        if getPlayerStorageValue(cid, 785431) >= os.time() then
            dunge_exp_rate_potion = 0.50
            else
               dunge_exp_rate_potion = 0
        end

        if getPlayerStorageValue(cid, 678978) >= os.time() then
            event_exp_rate_potion = 0.75
            else
               event_exp_rate_potion = 0
        end

         if getPlayerStorageValue(cid, 679006) >= os.time() then
            roulette_exp_rate_potion = 2
            else
               roulette_exp_rate_potion = 0
        end

        if getPlayerStorageValue(cid, 785429) >= os.time() then
            exp_rate_20_potion = 0.20
            else
               exp_rate_20_potion = 0
        end

            if getStorage(137430) >= os.time() then
                exp_rate_globale = 1
            else
                exp_rate_globale = 0
            end

        if getPlayerStorageValue(cid, 678626) >= os.time() then
                exp_rate_orb = 0.50
            else
                exp_rate_orb = 0
            end

        if isGoldenAccount(cid) then
            golden_account_exp = 0.15
        else
            golden_account_exp = 0 
        end

        if getPlayerPremiumDays(cid) > 0 and getPlayerStamina(cid) >= stamina_full then
            stamin_premium_exp = 0.75
        else
            stamin_premium_exp = 0
        end

    local exp_rate = 1 + exp_rate_potion + exp_rate_globale + exp_rate_20_potion + exp_rate_orb + dunge_exp_rate_potion + golden_account_exp + stamin_premium_exp + event_exp_rate_potion + roulette_exp_rate_potion
    
    return exp_rate
end


function getPlayerOrbDamage(cid)
	local orb_damage = 0
	if(isPlayer(cid)) then
	if getPlayerLevel(cid) >= 1 and getPlayerLevel(cid) <= 149 then
		if isSorcerer(cid) or isDruid(cid) then
		orb_damage = math.random(3000, 4500)
	elseif isPaladin(cid)  then
		orb_damage = math.random(2000, 3800)
	elseif isKnight(cid)  then
		orb_damage = math.random(1500, 2600)
	end
	elseif getPlayerLevel(cid) >= 150 and getPlayerLevel(cid) <= 500 then
	if isSorcerer(cid) or isDruid(cid) then
		orb_damage = math.random(6000, 7000)
	elseif isPaladin(cid)  then
		orb_damage = math.random(5000, 6000)
	elseif isKnight(cid)  then
		orb_damage = math.random(4100, 5200)
	end
elseif getPlayerLevel(cid) >= 500 and getPlayerLevel(cid) <= 699 then
	if isSorcerer(cid) or isDruid(cid) then
	orb_damage = math.random(8800, 10000)
	elseif isPaladin(cid)  then
		orb_damage = math.random(6800, 8500)
	elseif isKnight(cid)  then
		orb_damage = math.random(6000, 7500)
	end
elseif getPlayerLevel(cid) >= 700 and getPlayerLevel(cid) <= 1099 then
	if isSorcerer(cid) or isDruid(cid) then
	orb_damage = math.random(12000, 13000)
	elseif isPaladin(cid)  then
		orb_damage = math.random(9000, 10500)
	elseif isKnight(cid)  then
		orb_damage = math.random(8000, 9500)
	end
elseif getPlayerLevel(cid) >= 1100 and getPlayerLevel(cid) <= 1499 then
	if isSorcerer(cid) or isDruid(cid) then
	orb_damage = math.random(14000, 16000)
	elseif isPaladin(cid)  then
		orb_damage = math.random(11000, 14500)
	elseif isKnight(cid)  then
		orb_damage = math.random(10000, 12800)
	end
elseif getPlayerLevel(cid) >= 1500 then
if isSorcerer(cid) or isDruid(cid) then
	orb_damage = math.random(18000, 21000)
	elseif isPaladin(cid)  then
		orb_damage = math.random(15000, 18000)
	elseif isKnight(cid)  then
		orb_damage = math.random(13000, 15500)
	end
		end
	end
	return orb_damage
end
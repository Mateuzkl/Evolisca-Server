function formatTime(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local remainingSeconds = seconds % 60

    local timeString = ""
    if hours > 0 then
        timeString = timeString .. hours .. " hours, "
    end
    if minutes > 0 then
        timeString = timeString .. minutes .. " minutes, "
    end
    timeString = timeString .. remainingSeconds .. " seconds"

    return timeString
end

function getRemainingTimeUntilMidnight()
    local currentTime = os.time()
    local midnight = os.date("*t", os.time{year=os.date("%Y"), month=os.date("%m"), day=os.date("%d")+1, hour=0, min=0, sec=0})
    local midnightTime = os.time(midnight)
    local remainingTime = midnightTime - currentTime

    return remainingTime
end

function onLook(cid, thing, position, lookDistance, trade)
if(thing.actionid == 15276) then --mwalls runes + mana
local spell_name= ""
if isSorcerer(cid) then
	spell_name = "exevo gran mas flam"
elseif isDruid(cid) then
	spell_name = "exevo gran mas frigo"
elseif isPaladin(cid) then
	spell_name = "exevo mas san"
elseif isKnight(cid) then
	spell_name = "exori gran"
end
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "This quest will upgrade your ["..spell_name.."] to deal more damage and gain new effects.")
				return false
			end
			if(thing.itemid == 33265) then --eye key
		if(thing.actionid > 100) then
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You see see an eye key.\nIt weighs 1.00 oz.\nA single touch of this key can transmute items into pure gold.\nthat has charge "..(1100 - thing.actionid).." left.")
		else
			doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You see see an eye key.\nIt weighs 1.00 oz.\nA single touch of this key can transmute items into pure gold.\nthat is brand-new.")
		end
		return false
		
	end
	if(thing.itemid == 7828 and thing.actionid == 15277) then --dungeon reset time
     --[[local dayNow = os.date("%d")
        local todayStorage = getCreatureStorage(cid, PlayerStorageKeys.what_is_dungeon_date)
         if (tonumber(dayNow) ~=  tonumber(todayStorage)) then
            doCreatureSetStorage(cid, PlayerStorageKeys.what_is_dungeon_date, dayNow) 
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_again, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.daily_reward_chest, 0)
            doCreatureSetStorage(cid, PlayerStorageKeys.dungeons_Today, 0) 
            for i = 48951, 49012 do
            doCreatureSetStorage(cid, i, 0)
        end
    end]]--
    
        local remainingTime = getRemainingTimeUntilMidnight()
        local formattedTime = formatTime(remainingTime)
        local dungtoday = getCreatureStorage(cid, PlayerStorageKeys.dungeons_Today)
        local how_many_dung = 0
        if isGoldenAccount(cid) then
        how_many_dung = 4
        else
       how_many_dung = 3
        end


doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You have done "..dungtoday.." dungeons today.\n"..formattedTime.." remaining until all dungeons charges are reset.\nYou can do a maximum of "..how_many_dung.." dungeons every day.")
				return false
			end

    if(thing.itemid == 46216 and thing.uid == 23542) then --dungeon reset time
doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "Right-click to open the Daily Reward window and claim your reward.")
                return false
            end
	return true
end

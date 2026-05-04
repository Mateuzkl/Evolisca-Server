function onDeath(cid, corpse, deathList)
	if isPlayer(cid) then
		doCreatureSetStorage(cid, 881026, -1)
	end
local strings = {""}
local t, position = 1, 1

local deathType = "killed"
local deathTypePoints = 1
local counterCheck = false
local toSlain, toCrushed, toEliminated = 3, 9, 15

	if #deathList >= toSlain and #deathList < toCrushed then
		deathType = "slain"
		deathTypePoints = 2
	elseif #deathList >= toCrushed and #deathList < toEliminated then
		deathType = "crushed"
		deathTypePoints = 3
	elseif #deathList >= toEliminated then
		deathType = "eliminated"
		deathTypePoints = 4
	end
	
	for _, pid in ipairs(deathList) do
		if isCreature(pid) == true then
			strings[position] = t == 1 and "" or strings[position] .. ", "
			strings[position] = strings[position] .. getCreatureName(pid) .. ""
			t = t + 1
			if isPlayer(pid) == true then
				counterCheck = true
				if getCreatureStorage(pid, PVP_COUNTER_STOR) == -1 then
					doCreatureSetStorage(pid, PVP_COUNTER_STOR, 0)
				end
					doCreatureSetStorage(pid, PVP_COUNTER_STOR, getCreatureStorage(pid, PVP_COUNTER_STOR) + 1)
			end
			
		else
			strings[position] = t == 1 and "" or strings[position] .. ", "
			strings[position] = strings[position] .."a field item"
			t = t + 1
		end
	end

	for i, str in ipairs(strings) do
		if(str:sub(str:len()) ~= ",") then
			str = str .. "."
		end

		msg = getCreatureName(cid) .. " was " .. deathType .. " at level " .. getPlayerLevel(cid) .. " by " .. str
	end

	local talks = {TALKTYPE_CHANNEL_O, TALKTYPE_CHANNEL_RA, TALKTYPE_CHANNEL_Y, TALKTYPE_CHANNEL_W,TALKTYPE_CHANNEL_RN}

	for _, oid in ipairs(getPlayersOnline()) do
		doPlayerSendChannelMessage(oid, "", msg, talks[math.random(1, #talks)], 12)
	end
	return true
end
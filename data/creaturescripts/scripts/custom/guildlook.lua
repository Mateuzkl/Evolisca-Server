local function getGuildMembersOnline(GuildId)
    local players = {}
    for _, pid in pairs(getPlayersOnline()) do
        if getPlayerGuildId(pid) == tonumber(GuildId) then
            table.insert(players, pid)
        end
    end

    return players
end

local function getGuildMembers(GuildId)
    local players,query = {},db.getResult("SELECT `name` FROM `players` WHERE `rank_id` IN (SELECT `id` FROM `guild_ranks` WHERE `guild_id` = " .. GuildId .. ");")
    if (query:getID() ~= -1) then
        repeat
            table.insert(players,query:getDataString("name"))
        until not query:next()
        query:free()
    end

    return players
end

function onLook(cid, thing, position, lookDistance)
  if (exhaustion.check(cid, 17125)) then
		doPlayerSendCancel(cid, "Please don't execute actions too fast")
		return true
   end
   exhaustion.set(cid, 17125, 2)
if isPlayer(thing.uid) then

    if getPlayerGuildId(thing.uid) > 0 then
    	    local function getdescString(magicness)
  local ret = ""
  local playerGuildLevel = getPlayerGuildLevel(thing.uid) 

        if(playerGuildLevel == 1) then

          ret = "Member"

        elseif(playerGuildLevel == 2) then

          ret = "Vice-Leader"

        elseif(playerGuildLevel == 3) then

          ret = "Leader"
  end

  return ret
end
        doPlayerSetSpecialDescription(thing.uid, ". He is "..getdescString(magicness).." of the "..getPlayerGuildName(thing.uid)..", Guild has " .. #getGuildMembers(getPlayerGuildId(thing.uid)) .. " members, and " .. #getGuildMembersOnline(getPlayerGuildId(thing.uid)) .. " of them online")
    end
end
return true
end
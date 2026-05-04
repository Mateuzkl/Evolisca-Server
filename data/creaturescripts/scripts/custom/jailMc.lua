local targetingListByIp = {}


function logMc(message)
    -- Get the directory of the currently executing script
    local scriptPath = debug.getinfo(2, "S").source:sub(2)
    local scriptDir = scriptPath:match("(.*/)")
    
    -- Define the log file name
    local logFileName = scriptDir .. "mcPvp.txt"
    
    -- Get the current timestamp
    local timestamp = os.date("[%Y-%m-%d %H:%M:%S]")
    
    -- Open the file in append mode and write the log
    local file, err = io.open(logFileName, "a")
    if not file then
        return
    end

    file:write(string.format("%s %s\n", timestamp, message))
    file:close()
    
end

-- Function to jail players for attacking the same target with multiple characters on the same IP
function onTarget(cid, target)
    local playerIp = getPlayerIp(cid)
	if not isPlayer(cid) or not isPlayer(target) then
		return true
	end
    if getPlayerGuildId(cid) and getPlayerGuildId(target) then
		if  getPlayerGuildId(cid) == getPlayerGuildId(target) then
			return true
		end
	end

    if getPlayerGuildId(cid) and getPlayerGuildId(target) then
		if  getPlayerGuildId(cid) == getPlayerGuildId(target) then
			return true
		end
	end
	if getPartyLeader(cid) and getPartyLeader(target) then
		if getPartyLeader(cid) == getPartyLeader(target) then
			return true
		end
	end
	
    -- Initialize the IP entry if it doesn't exist
    if not targetingListByIp[playerIp] then
        targetingListByIp[playerIp] = {}
    end

    -- Check if the target is already attacked by another character from the same IP
    if targetingListByIp[playerIp][target] then
        -- Add the current cid to the list of attackers for this target
        targetingListByIp[playerIp][target][cid] = true

        -- Count the number of unique attackers on this target
        local attackerCount = 0
        for _ in pairs(targetingListByIp[playerIp][target]) do
            attackerCount = attackerCount + 1
        end

        -- If more than one attacker is detected, jail all attackers from the same IP
        if attackerCount > 1 then
			local eventId = math.random(1,10000)
            for attackerCid in pairs(targetingListByIp[playerIp][target]) do
                doPlayerSendTextMessage(attackerCid, MESSAGE_STATUS_WARNING, "[Auto Rules Binding] You have been jailed for multi-client behavior! Using multiple characters to attack the same target is not allowed.")
                logMc("[EV Id: ".. eventId .."]".. getCreatureName(attackerCid) .." with ip ".. playerIp .." has been detected on MC PVP")
				doJail(attackerCid)
            end

            -- Remove this target entry for cleanup
            targetingListByIp[playerIp][target] = nil
        end
    else
        -- Initialize the target entry with the current cid as the first attacker
        targetingListByIp[playerIp][target] = {
            [cid] = true
        }

        -- Set an event to clean up this target entry after 20 seconds
        addEvent(function()
            if targetingListByIp[playerIp] and targetingListByIp[playerIp][target] then
                targetingListByIp[playerIp][target] = nil
            end
        end, 20000)
    end

    return true
end

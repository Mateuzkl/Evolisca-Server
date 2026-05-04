local config = {
	[1395] = {star = 20, teleportPosition = {x = 1395, y = 1038, z = 13}},---Infectanus
	[3197] = {star = 50, teleportPosition = {x = 3197, y = 666, z = 6}}, -- Lizard High Guard
	[2448] = {star = 60, teleportPosition = {x = 2448, y = 1151, z = 10}}, -- death mage
	[5929] = {star = 200, teleportPosition = {x = 5929, y = 3309, z = 7}}, -- ebon_tidecaller
	[737] = {star = 60, teleportPosition = {x = 737, y = 594, z = 11}}, --ethershreck
	[680] = {star = 20, teleportPosition = {x = 680, y = 271, z = 7}}, --ward_barbarian
	[1391] = {star = 60, teleportPosition = {x = 1391, y = 737, z = 12}}, --ancient_fungus
	[1550] = {star = 60, teleportPosition = {x = 1550, y = 3038, z = 7}}, --savage_king
	[1110] = {star = 60, teleportPosition = {x = 1110, y = 442, z = 7}}, --dracola
	[2700] = {star = 80, teleportPosition = {x = 2700, y = 1216, z = 13}}, --cerberus
	[2240] = {star = 60, teleportPosition = {x = 2240, y = 843, z = 7}}, --Actors Power
	[213] = {star = 150, teleportPosition = {x = 213, y = 1136, z = 7}}, --Blackbeard the Ruthless
	[2148] = {star = 150, teleportPosition = {x = 2148, y = 463, z = 7}}, --eldritchbane
	[2185] = {star = 150, teleportPosition = {x = 2185, y = 560, z = 8}}, --frostbite
	[179] = {star = 110, teleportPosition = {x = 179, y = 524, z = 13}}, --glooth bomb
	[2363] = {star = 150, teleportPosition = {x = 2363, y = 302, z = 7}}, --Ise
	[5819] = {star = 130, teleportPosition = {x = 5819, y = 3195, z = 9}}, --Nyx
	[2372] = {star = 300, teleportPosition = {x = 2372, y = 60, z = 7}}, --Demon Visco
	[2081] = {star = 400, teleportPosition = {x = 2081, y = 1239, z = 15}}, --Arcanum
	[1739] = {star = 400, teleportPosition = {x = 1739, y = 3139, z = 7}}, --Chillax
	[2568] = {star = 400, teleportPosition = {x = 2568, y = 1097, z = 15}}, --Gorillion
	[2227] = {star = 400, teleportPosition = {x = 2227, y = 1644, z = 15}}, --Grimreaper
	[2591] = {star = 300, teleportPosition = {x = 2591, y = 451, z = 15}}, --Shenlong Lord
	[2094] = {star = 400, teleportPosition = {x = 2094, y = 3131, z = 5}}, --Snowdrake
	[2685] = {star = 400, teleportPosition = {x = 2685, y = 1395, z = 15}}, --Sorcelight
	[17027] = {star = 120, teleportPosition = {x = 17027, y = 16791, z = 7}} --Arcane Pulsator Boss
}

function onModalWindow(cid, modalWindowId, buttonId, choiceId)
	if modalWindowId ~= 1007 then
        return false
    end
	local xPos = getPlayerStorageValue(cid, PlayerStorageKeys.bossInside)
	local iterator = config[xPos]
	local playerIp = getPlayerIp(cid)
	if not iterator then
		return false
	end
	if buttonId == 1 then
		removeIpFromBossList(cid, playerIp, xPos)
	end
	if buttonId == 2 then
        if canPayStar(cid, iterator.star) then
			doPayStar(cid, iterator.star)
			doTeleportThing(cid, iterator.teleportPosition)
			doSendMagicEffect(iterator.teleportPosition, CONST_ME_TELEPORT)
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"You have paid ".. iterator.star .." to enter boss room.")
		else
			doPlayerSendTextMessage(cid, MESSAGE_STATUS_CONSOLE_ORANGE,"Your level not in the range of this boss, to enter you have to pay 20 star coins.")
			doSendMagicEffect(getCreaturePosition(cid), CONST_ME_TELEPORT)
        return false
		end

	end
	return true
end

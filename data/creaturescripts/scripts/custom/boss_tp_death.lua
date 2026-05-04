local function RemoveTP(count, pos)
	if(count == 0) then
		if(getTileItemById(pos, 1387).uid > 0) then
			doRemoveItem(getTileItemById(pos, 1387).uid, 1)
			doSendMagicEffect(pos, CONST_ME_POFF)
		end
	else
		if(count > 10) then
			doSendAnimatedText(pos, tostring(count), COLOR_LIGHTGREEN)
		else
			doSendAnimatedText(pos, tostring(count), COLOR_DARKRED)
		end
		
		if (count == 10) then
			doSendMagicEffect(pos, CONST_ME_TUTORIALARROW)
			doSendMagicEffect(pos, CONST_ME_TUTORIALSQUARE)
		end
		addEvent(RemoveTP, 1000, count-1, pos)
	end
end

local leaders = {
	["death dragon"] = {{x=2565, y=1193, z=7}, {x=2562, y=1184, z=7}, 25},
	["evil man"] = {{x=2565, y=1203, z=7}, {x=2566, y=1200, z=7}, 25},
	["talath"] = {{x=2270, y=185, z=9}, {x=2269, y=188, z=9}, 25},
	["gloomfire"] = {{x=527, y=1077, z=14}, {x=596, y=1065, z=14}, 25},
	["grimreaper"] = {{x=2190, y=1602, z=15}, {x=2229, y=1628, z=15}, 60},
	["chillax"] = {{x=1909, y=3187, z=6}, {x=1722, y=3126, z=7}, 60},
	["snowdrake"] = {{x=2088, y=3129, z=6}, {x=2086, y=3127, z=5}, 60},
	["steelbeak"] = {{x=518, y=918, z=7}, {x=564, y=914, z=7}, 30}
}

function onDeath(cid, corpse, deathList)
	local specs = getSpectators(thingPos(cid), 7, 7)
	for _, pid in ipairs(specs) do
		if(isPlayer(pid)) then
			doPlayerSendTextMessage(pid, MESSAGE_STATUS_WARNING, "Run to the teleport before it dissappears to get your reward or you will have to wait for respawn again so the teleport appears again!")
		end
	end
	
	local leader = leaders[string.lower(getCreatureName(cid))]
	if(not leader) then
		print("Leaders_Death.lua no leader.")
		return true
	end
	
	doCreateTeleport(1387, leader[1], leader[2])
	doSendMagicEffect(leader[2], CONST_ME_TUTORIALARROW)
	doSendMagicEffect(leader[2], CONST_ME_TUTORIALSQUARE)
	addEvent(RemoveTP, 1000, leader[3], leader[2])
	return true
end

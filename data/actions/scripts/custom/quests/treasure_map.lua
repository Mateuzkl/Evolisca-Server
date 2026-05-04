function onUse(cid, item, fromPosition, itemEx, toPosition)
	local cidpos = getThingPosition(cid)
	if(item.actionid == 15180) then	--search for captain kack		
		local state = getCreatureStorage(cid, PlayerStorageKeys.lady_menna_wife_check) 
		if(state >= 2 or state <= 0) then
			doItemEraseAttribute(item.uid, "aid")
			return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "This map is empty.")
		end
		local pos = {x=1015, y=1038, z=5}
		local ss = getSearchString(thingPos(cid), pos, true, true)
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "captain jack "..ss..".")
	--[[elseif(item.actionid == 15207) then --pirate outfit first treasure map
		local pos = thingPos(cid)
		local needPos = {x = 1020, y = 1005, z = 7}
		if(pos.x == needPos.x and pos.y == needPos.y and pos.z == needPos.z) then
			--find
			local newitem = doPlayerAddItem(cid, 5091, 1, true)
			doItemSetAttribute(newitem, "aid", 15208)
			doRemoveItem(item.uid, 1)
			doGratz(cid)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have found one more treasure map!")
		else
			local ss = getSearchString(pos, needPos, true, false)
			if ss == "is next to you" then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure is near. You are trying to dig, but not success...maybe try nearby position?")
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure "..ss)
			end
			return true
		end
	elseif(item.actionid == 15208) then --pirate outfit second treasure map
		local pos = thingPos(cid)
		local needPos = {x = 819, y = 1038, z = 7}
		if(pos.x == needPos.x and pos.y == needPos.y and pos.z == needPos.z) then
			--find
			local newitem = doPlayerAddItem(cid, 5091, 1, true)
			doItemSetAttribute(newitem, "aid", 15209)
			doRemoveItem(item.uid, 1)
			doGratz(cid)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have found one more treasure map!")
		else
			local ss = getSearchString(pos, needPos, true, false)
			if ss == "is next to you" then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure is near. You are trying to dig, but not success...maybe try nearby position?")
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure "..ss)
			end
			return true
		end
	elseif(item.actionid == 15209) then --pirate outfit last treasure map
		local pos = thingPos(cid)
		local needPos = {x = 1029, y = 849, z = 7}
		if(pos.x == needPos.x and pos.y == needPos.y and pos.z == needPos.z) then
			--find
			doRemoveItem(item.uid, 1)
			doPlayerAddItem(cid, 6104, 1, true)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Congratulations! You have found a treasure!")
			doGratz(cid)
		else
			local ss = getSearchString(pos, needPos, true, false)
			if ss == "is next to you" then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure is near. You are trying to dig, but not success...maybe try nearby position?")
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure "..ss)
			end
			return true
		end

        
                elseif(item.actionid == 44891) then --hero outfit treasure map
		local pos = thingPos(cid)
		local needPos = {x = 241, y = 906, z = 7}
		if(pos.x == needPos.x and pos.y == needPos.y and pos.z == needPos.z) then
			--find
			doRemoveItem(item.uid, 1)
                                           doPlayerAddItem(cid, 10130, 1, true)
			 doCreateMonster("zagobaan", {x = 242, y = 904, z = 7}, true, false, false)
                                             doSendMagicEffect({x = 243, y = 905, z = 7}, CONST_ME_FIRE)
                                             doSendMagicEffect({x = 241, y = 905, z = 7}, CONST_ME_FIRE)
                                                doSendMagicEffect({x = 242, y = 903, z = 7}, CONST_ME_FIRE)
			doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You found a unique artifact and...  a demon!!!")
			
		else
			local ss = getSearchString(pos, needPos, true, false)
			if ss == "is next to you" then
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure is near. You hear weird noise, You are trying to dig, but no success...maybe try nearby position?")
			else
				doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Treasure "..ss)
			end
			return true
		end


	elseif(item.actionid == 15211) then --find scarabs
		local tmp = getSearchString(thingPos(cid), {x=945, y=1012, z=7}, true, false)
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Scarabs Cave "..(tmp)..".")	
	elseif(item.actionid == 15288) then --find demonhunter horn
		local tmp = getSearchString(thingPos(cid), {x = 886, y = 1362, z = 15}, true, false)
		return doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Demonhunter's treasure "..(tmp)..".")]]--
	else
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "This map is empty.")
	end
	return true
end

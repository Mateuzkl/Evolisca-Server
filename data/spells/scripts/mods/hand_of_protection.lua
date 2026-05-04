local function doRemoveProtector(target, count)
	if(isPlayer(target)) then
		if(count == 0) then
			doPlayerSetProtector(target, 0)
			doPlayerSendTextMessage(target, MESSAGE_STATUS_WARNING, "You are no longer protected.")
			doSendMagicEffect(thingPos(target), CONST_ME_POFF)
		elseif(count > 0) then
			doPlayerSendTextMessage(target, MESSAGE_EVENT_DEFAULT,  "Protected: "..count)
			addEvent(doRemoveProtector, 1000, target, count - 1)
		end
	end
	return true
end

function onCastSpell(cid, var)
	if exhaustion.check(cid, 2584740) then
         local time = exhaustion.get(cid, 2584740)
         local hours, minutes, seconds = math.floor (time / 3600), math.floor ((time - ((math.floor (time / 3600)) * 3600))/ 60), time - ((math.floor (time/60)) * 60)
         if time >= 3600 then
             text = hours.." "..(hours > 1 and "hours" or "hour")..", "..minutes.." "..(minutes > 1 and "minutes" or "minute").." and "..seconds.." "..(seconds > 1 and "seconds" or "second")
         elseif time >= 60 then
             text = minutes.." "..(minutes > 1 and "minutes" or "minute").." and "..seconds.." "..(seconds > 1 and "seconds" or "second")
         else
             text = seconds.." "..(seconds > 1 and "seconds" or "second")
         end
        doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
         doPlayerSendCancel(cid, "You are exhausted,you have to Wait "..text..".")
         return false
     end


	local target = getPlayerByNameWildcard(tostring(var.string))	
	if(isPlayer(target) and cid ~= target) then
		local guid = getPlayerGUID(cid)
		if(doPlayerSetProtector(target, guid)) then
			addEvent(doRemoveProtector, 1000, target, 20)
			doPlayerSendTextMessage(target, MESSAGE_INFO_DESCR, "You are now protected by "..getCreatureName(cid)..".")
			local cid_pos = thingPos(cid)
			local tar_pos = thingPos(target)
			exhaustion.set(cid, 2584740, 180)
			doSendDistanceShoot({x=cid_pos.x-1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
			doSendDistanceShoot({x=cid_pos.x+1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
			doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y-1, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
			doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y+1, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
			doSendMagicEffect(tar_pos, CONST_ME_MAGIC_BLUE)
			doSendMagicEffect(cid_pos, CONST_ME_HOLYAREA)
		else
			doPlayerSendCancel(cid, "This player is already protected.")
			return false
		end
	else
		doPlayerSendCancel(cid, "Sorry, not possible.")
		return false
	end
	
	return true
end

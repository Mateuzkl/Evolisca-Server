local function doFortitudeCount(cid, count)
	if (count > 0) then
                  local position = getCreaturePosition(cid)
local spectators = getSpectators(position, 3, 3, false) 	
if(spectators == nil) then 
	return true
end
doSendAuraAnimation(cid, 114, 3)
addEvent(valid(doFortitudeCount), 250, cid, count-1)
	end
	return true
end

local function doFortitudeCountDamage(cid, count)
	if (count > 0) then
                  local position = getCreaturePosition(cid)
local spectators = getSpectators(position, 3, 3, false) 	
if(spectators == nil) then 
	return true
end
for _, pid in ipairs(spectators) do
	if (isMonster(pid)) then
		doTargetCombatHealth(cid, pid, COMBAT_PHYSICALDAMAGE, -2000, -30000, CONST_ME_MAGIC_RED)
		doSendDistanceShoot(thingPos(cid), thingPos(pid), 33)
		doSendMagicEffect(thingPos(pid), 192)
	end
	
end

addEvent(valid(doFortitudeCountDamage), 800, cid, count-1)
	end
	return true
end


function onCastSpell(cid, var)
doFortitudeCount(cid, 80)
doFortitudeCountDamage(cid, 24)
return true
end

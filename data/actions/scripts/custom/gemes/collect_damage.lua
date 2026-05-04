local muted = createConditionObject(CONDITION_MUTED)
setConditionParam(muted, CONDITION_PARAM_TICKS, 3000)

local pacified = createConditionObject(CONDITION_PACIFIED)
setConditionParam(pacified, CONDITION_PARAM_TICKS, 3000)

local function Collect(cid, count)
	if(isPlayer(cid)) then
		if count == 0 then
			doCreatureSetNoMove(cid, false)
			local item = getPlayerItemById(cid, true, 2156).uid
			if item > 0 then
				doTransformItem(item, 5468)
			else
				doCreatureSetStorage(cid, 17030, 0)
				exhaustion.set(cid, 17031, 1)
				doCreatureSetStorage(cid, 17028, 0)
				return false
			end
			doSendAnimatedText(getThingPosition(cid),  "Charged!", COLOR_PURPLE)
			doCreatureSetStorage(cid, 17028, 0)
			exhaustion.set(cid, 17031, 5) -- time to use
			return doPlayerSendCancel(cid, "You should use your charge in 5 seconds!")
		else -- effects
			local i = 0
			local position = getThingPosition(cid)
			local effects = {32,33,34,39}
			while i <= 6 do
				doSendDistanceShoot({x = position.x + math.random(-7, 7), y = position.y + math.random(-5, 5), z = position.z}, position, effects[math.random(1,4)])
				i = i + 1
			end
			doSendAnimatedText(getThingPosition(cid), "Casting!", COLOR_RED)
			return addEvent(Collect, 1000, cid, count-1)
		end
	end
end


function onUse(cid, item, fromPosition, itemEx, toPosition)
	if(isDruid(cid)) then
		return doPlayerSendCancel(cid, "Druids are not able to use collector orb!")
	elseif(isSorcerer(cid)) then
		return doPlayerSendCancel(cid, "Sorcerers are not able to use collector orb!")
	end
	local item = getPlayerItemById(cid, true, 2156).uid
	if(item > 0) then
		if (not exhaustion.check(cid, 17029)) then
			doCreatureSetStorage(cid, 17028, 1)
			doCreatureSetStorage(cid, 17030, 0)
			setPlayerStorageValue(cid, 379081, getPlayerStorageValue(cid, 379081) + 1)
			doAddCondition(cid, muted)
			doCreatureSay(cid, 10 - getPlayerStorageValue(cid, 379081) .. ' charges left', TALKTYPE_ORANGE_1, false, cid)
			doAddCondition(cid, pacified)
			Collect(cid, 3)
			doCreatureSetNoMove(cid, true)
			exhaustion.set(cid, 17029, 60)
			return true
		else
			doPlayerSendCancel(cid, "You will be able to use this gem again in  "..exhaustion.get(cid, 17029).." seconds.")
			return true
		end
	end
	
return true
end
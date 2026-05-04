local dist = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(dist, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(dist, CONDITION_PARAM_SKILL_DISTANCE, 10)
setConditionParam(dist, CONDITION_PARAM_SUBID, 2)

local melee = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(melee, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(melee, CONDITION_PARAM_SKILL_MELEE, 10)
setConditionParam(melee, CONDITION_PARAM_SUBID, 2)

local magic = createConditionObject(CONDITION_ATTRIBUTES)
setConditionParam(magic, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(magic, CONDITION_PARAM_STAT_MAGICLEVEL, 10)
setConditionParam(magic, CONDITION_PARAM_SUBID, 2)

local mage_condition = createConditionObject(CONDITION_REGENERATION)
setConditionParam(mage_condition, CONDITION_PARAM_DELAYED, 1)
setConditionParam(mage_condition, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(mage_condition, CONDITION_PARAM_MANAGAIN, 1000)
setConditionParam(mage_condition, CONDITION_PARAM_MANATICKS, 1000)
setConditionParam(mage_condition, CONDITION_PARAM_SUBID, 533)
setConditionParam(mage_condition, CONDITION_PARAM_BUFF, true)

local paladin_condition = createConditionObject(CONDITION_REGENERATION)
setConditionParam(paladin_condition, CONDITION_PARAM_DELAYED, 1)
setConditionParam(paladin_condition, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(paladin_condition, CONDITION_PARAM_MANAGAIN, 600)
setConditionParam(paladin_condition, CONDITION_PARAM_MANATICKS, 1000)
setConditionParam(paladin_condition, CONDITION_PARAM_HEALTHGAIN, 600)
setConditionParam(paladin_condition, CONDITION_PARAM_HEALTHTICKS, 1000)
setConditionParam(paladin_condition, CONDITION_PARAM_SUBID, 533)
setConditionParam(paladin_condition, CONDITION_PARAM_BUFF, true)


local knight_condition = createConditionObject(CONDITION_REGENERATION)
setConditionParam(knight_condition, CONDITION_PARAM_DELAYED, 1)
setConditionParam(knight_condition, CONDITION_PARAM_TICKS, 60 * 60 * 1000)
setConditionParam(knight_condition, CONDITION_PARAM_HEALTHGAIN, 1000)
setConditionParam(knight_condition, CONDITION_PARAM_HEALTHTICKS, 1000)
setConditionParam(knight_condition, CONDITION_PARAM_SUBID, 533)
setConditionParam(knight_condition, CONDITION_PARAM_BUFF, true)

function onUse(cid, item, fromPosition, itemEx, toPosition)
	local PlayerLevel = getPlayerLevel(cid)
	if(PlayerLevel < 600) then
        doPlayerSendTextMessage(cid, 19, "Level 600 minimum.")
              doSendMagicEffect(thingPos(cid), CONST_ME_POFF)
        return false
	end
	if(getCreatureCondition(cid, CONDITION_ATTRIBUTES, 2)) then
		doPlayerSendCancel(cid, 'You cannot eat any more fishes now.')
		return true
	end
	
	if(isKnight(cid)) then
		doAddCondition(cid, melee)
		if not (getCreatureCondition(cid, CONDITION_ATTRIBUTES, 533)) then
    doAddCondition(cid, knight_condition)
  end
	elseif(isPaladin(cid)) then
		doAddCondition(cid, dist)
		if not (getCreatureCondition(cid, CONDITION_ATTRIBUTES, 533)) then
    doAddCondition(cid, paladin_condition)
  end
	else
		doAddCondition(cid, magic)
		if not (getCreatureCondition(cid, CONDITION_ATTRIBUTES, 533)) then
    doAddCondition(cid, mage_condition)
  end
	end
	
	doRemoveItem(item.uid, 1)
	doCreatureSay(cid, "Ufhh...", TALKTYPE_MONSTER)
	doSendMagicEffect(thingPos(cid), CONST_ME_YELLOW_RINGS)
	doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You feel refreshed and stronger.")
	return true
end

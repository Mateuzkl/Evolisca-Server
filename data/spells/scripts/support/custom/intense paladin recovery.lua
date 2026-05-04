local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HOLYDAMAGE)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, 0)
setCombatParam(combat, COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_SMALLHOLY)

local condition = createConditionObject(CONDITION_REGENERATION)
setConditionParam(condition, CONDITION_PARAM_DELAYED, 1)
setConditionParam(condition, CONDITION_PARAM_TICKS, 1 * 60 * 1000)
setConditionParam(condition, CONDITION_PARAM_MANAGAIN, 300)
setConditionParam(condition, CONDITION_PARAM_MANATICKS, 2000)
setConditionParam(condition, CONDITION_PARAM_HEALTHGAIN, 1200)
setConditionParam(condition, CONDITION_PARAM_HEALTHTICKS, 2000)
setConditionParam(condition, CONDITION_PARAM_SUBID, 533)
setConditionParam(condition, CONDITION_PARAM_BUFF, true)
setCombatCondition(combat, condition)

function onCastSpell(cid, var)
	local pos = getPlayerPosition(cid)
	local effectPositions = {
		{x = pos.x, y = pos.y - 3, z = pos.z},
		{x = pos.x, y = pos.y + 3, z = pos.z},
		{x = pos.x - 3, y = pos.y, z = pos.z},
		{x = pos.x + 3, y = pos.y, z = pos.z},
		{x = pos.x - 2, y = pos.y - 2, z = pos.z},
		{x = pos.x + 2, y = pos.y - 2, z = pos.z},
		{x = pos.x + 2, y = pos.y + 2, z = pos.z},
		{x = pos.x - 2, y = pos.y + 2, z = pos.z}
	}
	if getPlayerStorageValue(cid, PlayerStorageKeys.spells_scroll) < 1 then
		doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, 'You need spells scroll to use this spell.')
		doSendMagicEffect(getThingPos(cid), CONST_ME_POFF)
		return false
	end
	for _, ePos in ipairs(effectPositions) do
		doSendDistanceShoot(ePos, pos, CONST_ANI_HOLY)
    end	
	return doCombat(cid, combat, var)
end

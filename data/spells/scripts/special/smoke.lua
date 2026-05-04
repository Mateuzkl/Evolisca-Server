local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_BLOCKHIT)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_POFF)

local area = createCombatArea(AREA_SQUARE1X1)
setCombatArea(combat, area)

local condition = createConditionObject(CONDITION_INVISIBLE)
setConditionParam(condition, CONDITION_PARAM_TICKS, 2000)

function onCastSpell(cid, var)
	if(isPlayer(cid) and getPlayerEventId(cid) > 0  and  getPlayerEventId(cid) ~= EVENT_GUILDWAR) then
		return false
	end

	doAddCondition(cid, condition)
	return doCombat(cid, combat, var)
end
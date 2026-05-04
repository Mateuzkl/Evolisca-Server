local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_HITBYFIRE)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)
setCombatParam(combat, COMBAT_PARAM_CREATEITEM, 1492)

local area = createCombatArea(AREA_SQUARE1X1)
setCombatArea(combat, area)

local from = {x = 1120, y = 929, z = 7}
local to = {x = 1195, y = 972, z = 7}

function onCastSpell(cid, var)
	if isInRange(getPlayerPosition(cid), from, to) then
		return doPlayerSendCancel(cid, 'You cannot use fire bomb rune on this position.')
	end
	return doCombat(cid, combat, var)
end

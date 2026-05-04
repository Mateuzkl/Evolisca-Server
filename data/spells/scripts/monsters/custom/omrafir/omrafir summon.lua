local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_NONE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_NONE)

local area = createCombatArea(AREA_CIRCLE3X3)
setCombatArea(combat, area)

local maxsummons = 4

function onCastSpell(cid, var)
	local summoncount = getCreatureSummons(cid)
	if #summoncount < 4 then
		for i = 1, maxsummons - #summoncount do
		local e, f = math.random(-2, 2), math.random(-2, 2)
			local mid = doSummonMonster(cid, "Grandpa Lord")
    			if mid == false then
				return false
			end
		end
	end
	return doCombat(cid, combat, var)
end

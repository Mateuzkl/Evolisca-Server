local combatCheck = createCombatObject()
setCombatParam(combatCheck, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combatCheck, COMBAT_PARAM_BLOCKARMOR, true)

local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_BLOCKARMOR, true)
--setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, 71)

function onGetFormulaValues(cid, level, skill, attack)
    local weaponattack = getPlayerTotalAttack(cid)
	local min = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.17) + 1000) * 1.60
	local max = ((level * 2) + ((skill * 0.3) * (weaponattack * 3.1) * 0.2) + 1000) * 1.60
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local offset = { -1, 1 }

function delayedPaladinCombat(cid, combat, var, pos, target)
    if isCreature(cid) then
		if isCreature(target) then
			
        local player_pos = getCreaturePosition(cid)

            if(math.random(1,100) <= 8) then
				doStunCreature(target, 1000)
			end
            local targetPos = getCreaturePosition(target)
            for _, x in pairs(offset) do
                for _, y in pairs(offset) do
                    local fromPos = {x=pos.x + x, y=pos.y+y, z=pos.z}
                    doSendDistanceShoot(fromPos, targetPos, 91)
                end
            end
            for i = 1, 4 do
				doSendDistanceShoot({x = player_pos.x -1, y = player_pos.y , z = player_pos.z}, targetPos, 58)
				doSendDistanceShoot({x = player_pos.x , y = player_pos.y-1 , z = player_pos.z}, targetPos, 58)
				doSendDistanceShoot({x = player_pos.x +1, y = player_pos.y , z = player_pos.z}, targetPos, 58)
				doSendDistanceShoot({x = player_pos.x , y = player_pos.y +1, z = player_pos.z}, targetPos, 58)
			end
            doCombat(cid, combat, var)
        end
    end
end

function onCastSpell(cid, var)
    local target = getCreatureTarget(cid)
    if isCreature(target) then
        if doCombat(cid, combatCheck, var) then
            local pos = getCreaturePosition(cid)
         doSendAuraAnimation(cid, 91, 1, 400)
            doSendAuraAnimation(cid, 58, 2, 400)

            addEvent(delayedPaladinCombat, 200, cid, combat, var, pos, target)
            return true
        end
    end
    return true
end
local combatCheck = createCombatObject()
setCombatParam(combatCheck, COMBAT_PARAM_BLOCKARMOR, true)

local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_BLOCKARMOR, true)
--setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, 88)

function onGetFormulaValues(cid, level, skill, attack)
	local min = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.17) + 1000) * 0.95
	local max = ((level * 2) + ((skill * 0.3) * (attack * 2) * 0.2) + 1000) * 0.95
	return -min, -max
end

setCombatCallback(combat, CALLBACK_PARAM_SKILLVALUE, "onGetFormulaValues")

local offset = { -1, 1 }

function delayedCombat(cid, combat, var, pos)
	if isCreature(cid) then
		local target = variantToNumber(var)
		local player_pos = getCreaturePosition(cid)

		if (target ~= 0) then
			local targetPos = getThingPosition(variantToNumber(var))
			for _, x in pairs(offset) do
				for _, y in pairs(offset) do
					local fromPos = {x=pos.x + x, y=pos.y+y, z=pos.z}
					doSendDistanceShoot(fromPos, targetPos, 88)
				end
			end
			doSendMagicEffect(targetPos, 120)
			for i = 1, 4 do
				doSendDistanceShoot({x = player_pos.x -1, y = player_pos.y , z = player_pos.z}, targetPos, 94)
				doSendDistanceShoot({x = player_pos.x , y = player_pos.y-1 , z = player_pos.z}, targetPos, 94)
				doSendDistanceShoot({x = player_pos.x +1, y = player_pos.y , z = player_pos.z}, targetPos, 94)
				doSendDistanceShoot({x = player_pos.x , y = player_pos.y +1, z = player_pos.z}, targetPos, 94)
			end
			doCombat(cid, combat, var)
		end
	end
end

function onCastSpell(cid, var)
	local target = variantToNumber(var)
	if (target ~= 0) then
		if doCombat(cid, combatCheck, var) then
			local pos = getCreaturePosition(cid)
			for _, x in pairs(offset) do
				for _, y in pairs(offset) do
					local fromPos = {x=pos.x + x, y=pos.y+y, z=pos.z}
					doSendDistanceShoot(pos, fromPos, 88)
				end
			end
			doSendAuraAnimation(cid, 84, 2, 400)
			for i = 1, 4 do
				doSendDistanceShoot(pos, {x = pos.x -1, y = pos.y , z = pos.z}, 94)
				doSendDistanceShoot(pos, {x = pos.x , y = pos.y-1 , z = pos.z}, 94)
				doSendDistanceShoot(pos, {x = pos.x +1, y = pos.y , z = pos.z}, 94)
				doSendDistanceShoot(pos, {x = pos.x , y = pos.y +1, z = pos.z}, 94)
			end
			addEvent(delayedCombat, 200, cid, combat, var, pos)
			return true
		end
	end
	return false
end
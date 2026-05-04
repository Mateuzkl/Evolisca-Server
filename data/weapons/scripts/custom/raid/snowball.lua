local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_ENERGYHIT)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENCHANTEDSPEAR)
setCombatFormula(combat, COMBAT_FORMULA_LEVELMAGIC, 0, -0, 0, -0)

local function send(p)
	doSendDistanceShoot(p, {x=p.x-2, y=p.y, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x, y=p.y-2, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x+2, y=p.y, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x, y=p.y-2, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x+2, y=p.y-2, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x-2, y=p.y+2, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x+2, y=p.y+2, z=p.z}, CONST_ANI_SHIVERARROW)
	doSendDistanceShoot(p, {x=p.x-2, y=p.y-2, z=p.z}, CONST_ANI_SHIVERARROW)
	return true
end
				
function onUseWeapon(cid, var)
	local creature = variantToNumber(var)
	if(creature and isCreature(creature)) then		
		local p = getThingPosition(creature)
		if((getCreatureName(creature) == "Grinch Clan Goblin") and (getCreatureNoMove(creature) == false)) then
			local item = getPlayerItemById(cid, false, 30758)
			if(item) then				
			    doSendDistanceShoot(getThingPos(cid), p, 101)
				doSendMagicEffect(getThingPosition(creature), 65)
			    doSendMagicEffect({x=p.x+1, y=p.y, z=p.z}, 154)
				doSendMagicEffect({x=p.x, y=p.y+1, z=p.z}, 154)
				doSendMagicEffect({x=p.x-1, y=p.y, z=p.z}, 154)
				doSendMagicEffect({x=p.x, y=p.y-1, z=p.z}, 154)
				doSendMagicEffect({x=p.x+1, y=p.y, z=p.z}, 87)
				doSendMagicEffect({x=p.x, y=p.y+1, z=p.z}, 87)
				doSendMagicEffect({x=p.x-1, y=p.y, z=p.z}, 87)
				doSendMagicEffect({x=p.x,y=p.y-1,z=p.z}, 87)
				doCreateItem(6497, 1, getCreaturePosition(creature))
				doRemoveCreature(creature)
				for i= 1,4 do
					addEvent(send, i * 150, p)
				end
			end
		end
	end
	return doCombat(cid, combat, var)
end

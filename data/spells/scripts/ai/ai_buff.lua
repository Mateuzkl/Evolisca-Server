local health = createConditionObject(CONDITION_REGENERATION)
setConditionParam(health, CONDITION_REGENERATION, 15000)
setConditionParam(health, CONDITION_PARAM_SUBID, 1)
setConditionParam(health, CONDITION_PARAM_BUFF, true)
setConditionParam(health, CONDITION_PARAM_HEALTHGAIN, 450)
setConditionParam(health, CONDITION_PARAM_HEALTHTICKS, 1000)

local mana = createConditionObject(CONDITION_REGENERATION)
setConditionParam(mana, CONDITION_REGENERATION, 15000)
setConditionParam(mana, CONDITION_PARAM_SUBID, 1)
setConditionParam(mana, CONDITION_PARAM_BUFF, true)
setConditionParam(mana, CONDITION_PARAM_MANAGAIN, 600)
setConditionParam(mana, CONDITION_PARAM_MANATICKS, 1000)

function onCastSpell(cid, var)
	if(getCreatureHealth(cid) < getCreatureMaxHealth(cid) * 0.9) then
		return true
	end

	local friends = {}
	local specs = getSpectators(thingPos(cid), 7, 5, false)

	if(specs) then
		for _, pid in ipairs(specs) do
			if(isMonster(pid)) then
				table.insert(friends, pid)
			end
		end
	end

	local target = nil
	if(#friends > 2) then
		target = friends[math.random(1,#friends)]
	elseif(#friends == 1) then
		target = friends[1]
	end

	if(target ~= nil) then
		if(getCreatureMaxMana(target) > 0) then
			doAddCondition(target, mana)			
		else
			doAddCondition(target, health)			
		end

		local cid_pos = thingPos(cid)
		local tar_pos = thingPos(target)
		doSendDistanceShoot({x=cid_pos.x-1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
		doSendDistanceShoot({x=cid_pos.x+1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
		doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y-1, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
		doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y+1, z=cid_pos.z}, tar_pos, CONST_ANI_HOLY)
		doSendMagicEffect(tar_pos, CONST_ME_HOLYAREA)
		doSendMagicEffect(cid_pos, CONST_ME_HOLYAREA)
	end

	return true
end 

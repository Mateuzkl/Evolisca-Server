-- outfit
local outCombat = createCombatObject()
setCombatParam(outCombat, COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_GREEN)

local condition = createConditionObject(CONDITION_OUTFIT) 
setConditionParam(condition, CONDITION_PARAM_TICKS, 24 * 3600 * 1000) -- here time in miliseconds, default 3 days 
addOutfitCondition(condition, 0, 128, 114, 25, 44, 57) 
addOutfitCondition(condition, 0, 129, 124, 14, 2, 45) 
addOutfitCondition(condition, 0, 130, 44, 40, 22, 54) 
addOutfitCondition(condition, 0, 131, 45, 114, 94, 94) 
addOutfitCondition(condition, 0, 132, 130, 14, 2, 7) 
addOutfitCondition(condition, 0, 133, 42, 46, 77, 25) 
addOutfitCondition(condition, 0, 134, 114, 75, 94, 44) 
addOutfitCondition(condition, 0, 143, 45, 125, 77, 20) 
addOutfitCondition(condition, 0, 144, 120, 74, 75, 74) 
addOutfitCondition(condition, 0, 145, 130, 114, 94, 94) 
addOutfitCondition(condition, 0, 146, 25, 17, 24, 44) 
addOutfitCondition(condition, 0, 151, 45, 40, 94, 94) 
addOutfitCondition(condition, 0, 152, 102, 44, 4, 1) 
addOutfitCondition(condition, 0, 153, 107, 104, 104, 95) 
addOutfitCondition(condition, 0, 154, 74, 24, 54, 97) 
addOutfitCondition(condition, 0, 251, 47, 17, 47, 96) 
addOutfitCondition(condition, 0, 128,44, 77,14, 12) 
addOutfitCondition(condition, 0, 129,75, 20,45, 75) 
addOutfitCondition(condition, 0, 130,71, 40,40, 44) 
addOutfitCondition(condition, 0, 131,47, 35,45, 45) 
addOutfitCondition(condition, 0, 132,102, 107,42, 13) 
addOutfitCondition(condition, 0, 133,71, 35,75, 45) 
addOutfitCondition(condition, 0, 134,13, 102,10, 10) 
addOutfitCondition(condition, 0, 143,7, 7,7, 47) 
addOutfitCondition(condition, 0, 144,102, 25,14, 45) 
addOutfitCondition(condition, 0, 145,7, 10,45, 55) 
addOutfitCondition(condition, 0, 146,123, 123,12, 23) 
addOutfitCondition(condition, 0, 151,45, 79,45, 89) 
addOutfitCondition(condition, 0, 152,75, 23,41, 46) 
addOutfitCondition(condition, 0, 153,45, 35,46, 42) 
addOutfitCondition(condition, 0, 154,21, 34,22, 41) 
addOutfitCondition(condition, 0, 251,15, 102,104, 115) 
setCombatCondition(outCombat, condition)  


function onCastSpell(cid, var)
    if(isCreature(variantToNumber(var)) == TRUE) then
		if(getCreatureCondition(cid, CONDITION_OUTFIT) == 0) then -- random outfit 
        doCombat(0, outCombat, numberToVariant(cid)) 
        end 
		local hp = getCreatureHealth(cid)
        if hp > 300 and hp < 500 then 
        doTargetCombatHealth(0, cid, COMBAT_DIVINE, 250, 280, CONST_ME_MAGIC_BLUE) 
        doCreatureSay(cid, "exura vita", TALKTYPE_ORANGE_1) 
		elseif hp > 200 and hp < 300 then
		doTargetCombatHealth(0, cid, COMBAT_DIVINE, 250, 280, CONST_ME_MAGIC_BLUE) 
        doCreatureSay(cid, "exura vita", TALKTYPE_ORANGE_1) 
		addEvent(doTargetCombatHealth, 500, 0, cid, COMBAT_DIVINE, 260, 520, CONST_ME_MAGIC_BLUE)
        addEvent(doCreatureSay, 1000, cid,"Aaaah...", TALKTYPE_ORANGE_1)
		elseif hp < 200 then
		doTargetCombatHealth(0, cid, COMBAT_DIVINE, 250, 280, CONST_ME_MAGIC_BLUE) 
        doCreatureSay(cid, "exura vita", TALKTYPE_ORANGE_1) 
		addEvent(doTargetCombatHealth, 500, 0, cid, COMBAT_DIVINE, 260, 520, CONST_ME_MAGIC_BLUE)
        addEvent(doCreatureSay, 1000, cid,"Aaaah...", TALKTYPE_ORANGE_1)
		local chan = math.random(1,4)
		if chan == 1 then
		doCreatureSay(cid,"Heelp..",TALKTYPE_SAY)
		elseif chan == 2 then
		doCreatureSay(cid,"bye",TALKTYPE_SAY)
		elseif chan == 3 then
		doCreatureSay(cid,"healme",TALKTYPE_SAY)
		else
		doCreatureSay(cid,"help",TALKTYPE_SAY)
		end
		end 
	end
end 
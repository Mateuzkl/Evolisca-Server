
-- exevo san
local sanCombat = createCombatObject()
setCombatParam(sanCombat, COMBAT_PARAM_TYPE, COMBAT_MAGICDAMAGE)
setCombatParam(sanCombat, COMBAT_PARAM_EFFECT, CONST_ME_HOLYDAMAGE)
setCombatParam(sanCombat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_SMALLHOLY)
function onGetDmg1(cid, level, maglevel)
    return 0,0
end

setCombatCallback(sanCombat, CALLBACK_PARAM_LEVELMAGICVALUE, "onGetDmg1")

function onCastSpell(cid, var)
        if getCreatureHealth(cid) > 500 then
			local rndm = math.random(1,100)
			if rndm > 95 then
                local friends = {}
                local commander = 0
                local position = getCreaturePosition(cid)
                for x = -7, 7 do
                    for y = -5, 5 do
                        if not (x == 0 and y == 0) then
                            pos = {x = position.x+x, y = position.y+y, z = position.z, stackpos = STACKPOS_TOP_CREATURE}
                            creature = getTopCreature(pos)
                            if (isCreature(creature.uid) == TRUE and getCreatureName(creature.uid) == "Player Killer") then
                                table.insert(friends,creature.uid)
                            end
                        end
                    end
                end
                if(math.random(0,99) < 50) then
                    commander = 1
                end
                for i=1, #friends do
                    if(commander == 1) then
                        doChallengeCreature(friends[i], variantToNumber(var))
                    end
                end
				if chan == 1 then
				doCreatureSay(cid,"Target: "..getCreatureName(variantToNumber(var)).."",TALKTYPE_SAY)
				elseif chan == 2 then
				doCreatureSay(cid,"All attack "..getCreatureName(variantToNumber(var)).."!!",TALKTYPE_SAY)
				elseif chan == 3 then
				doCreatureSay(cid,""..getCreatureName(variantToNumber(var)).."!!",TALKTYPE_SAY)
				else
				doCreatureSay(cid,"kill "..getCreatureName(variantToNumber(var)).."",TALKTYPE_SAY)
				end
			end
        end
				
        if(math.random(0,99) > 50) then 
            doCombat(cid, sanCombat, var)
            doTargetCombatHealth(cid, variantToNumber(var), COMBAT_MAGICDAMAGE, -40, -80, CONST_ME_NONE)
            doCreatureSay(cid,"exori san",TALKTYPE_ORANGE_1)
		else
		addEvent(doCreatureSay, 100, cid,"Aaaah...", TALKTYPE_ORANGE_1)
        end
end 
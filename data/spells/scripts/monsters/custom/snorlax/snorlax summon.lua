function onCastSpell(cid, var)
	local summons = getCreatureSummons(cid)
	if(#summons >= 3) then
        return true
    end
    doConvinceCreature(cid, doCreateMonster("Grandpa Lord", {x = 2313, y = 335 , z = 7}, false, true, false))
    doSendMagicEffect({x = 2313, y = 335 , z = 7}, 10)
    doCreatureSay(cid, "Here is one of my Deadly Nightmare army!", TALKTYPE_MONSTER)
    return true
end

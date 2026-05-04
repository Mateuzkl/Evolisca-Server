function onCastSpell(cid, var) 
    local tmp = getCreatureOutfit(cid)
    if(tmp.lookType == 128) then
	    local looktypes = {137,129,138,130,139,131,140,132,141,133,142,134,147,143,148,144,149,155,150,146,155,151,157,153,154,158}
	    tmp.lookType = looktypes[math.random(1, #looktypes)]
	    tmp.lookAddons = math.random(0,3)
		tmp.lookHead = math.random(0, 138)
		tmp.lookBody = math.random(0, 138)
		tmp.lookLegs = math.random(0, 138)
		tmp.lookFeet = math.random(0, 138)
		doCreatureChangeOutfit(cid, tmp)
	end

    if(getCreatureHealth(cid) < 1500) then 
       	doCreatureAddHealth(cid, math.random(800, 900), CONST_ME_MAGIC_GREEN, COLOR_GREEN)
	elseif getCreatureHealth(cid) < 950 then
		doCreatureAddHealth(cid, math.random(800, 900), CONST_ME_MAGIC_GREEN, COLOR_GREEN)
		doCreatureAddHealth(cid, math.random(280, 360), CONST_ME_MAGIC_GREEN, COLOR_GREEN)
		doCreatureSay(cid, "exana mort", TALKTYPE_ORANGE_1) 
    end 
	return true
end 

local waters = {4614, 4615, 4616, 4617, 4618, 4619, 4620, 4621, 4622, 4623, 4624, 4625, 4665, 4666, 4820, 4821, 4822, 4823, 4824, 4825, 4608, 4609, 4610, 4611, 4612, 4613, 7236}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if(getPlayerSkill(cid, SKILL_FISHING) < 70) then
          doPlayerSendCancel(cid, "sorry you need 70 fishing skill to can use this rod")
        return true
    end
    if(not isInArray(waters, itemEx.itemid)) then
        doSendMagicEffect(toPosition, CONST_ME_POFF)
        return false
    end
    if(not exhaustion.check(cid, PlayerStorageKeys.fishing_rod_exhaus)) then --first time fishing after a while.
        exhaustion.set(cid, PlayerStorageKeys.fishing_rod_exhaus, 900) -- adding minutes to exhastion, as now we going to count his exaustion  
        doCreatureSetStorage(cid, PlayerStorageKeys.fishing_rod_count, 0)
    end
    local get_exh = exhaustion.get(cid, PlayerStorageKeys.fishing_rod_exhaus)
    if(get_exh and get_exh > 900) then
        doPlayerSendCancel(cid, 'Sorry, you is too tired for a fishing now, try again in '..timeString(get_exh - 900)..'.')
        return true
    end
    local get_clicks = getCreatureStorage(cid, PlayerStorageKeys.fishing_rod_count)
    if(not get_clicks or get_clicks <= 0) then
        get_clicks = 1
    end
    get_clicks = get_clicks + 1
    doCreatureSetStorage(cid, PlayerStorageKeys.fishing_rod_count, get_clicks)
    if(get_clicks >= 200) then
        doCreatureSetStorage(cid, PlayerStorageKeys.fishing_rod_count, 0)
        exhaustion.set(cid, PlayerStorageKeys.fishing_rod_exhaus, 1800)
    end
    
    if getPlayerFreeCap(cid) < 100 then
    doPlayerSendCancel(cid, 'Sorry, please make sure that you have free capacity.')
    return true
  end

    local position = getThingPosition(cid)
    local formula = getPlayerSkill(cid, SKILL_FISHING) / 160 + 0.5 * math.random()
    local skip = false
    local rand = math.random(1, 1000)

    if(rand == 1) then
     doRemoveItem(item.uid, 1)
        return true
            end

    if(formula > 0.92) then
        doPlayerAddItem(cid, 41352, 1, true)
    elseif(formula > 0.85) then
        doPlayerAddItem(cid, ITEM_RAINBOW_TROUT, 1, false)
    elseif(formula > 0.75) then
        doPlayerAddItem(cid, ITEM_NORTHERN_PIKE, 1, false)
    elseif(formula > 0.6) then
        doPlayerAddItem(cid, ITEM_GREEN_PERCH, 1, false)
    elseif(formula > 0.55) then
        doPlayerAddItem(cid, ITEM_FISH, 1, false)
    else 
        skip = true
    end
    if(not skip) then
        doPlayerAddSkillTry(cid, SKILL_FISHING, 1)
    end
    doSendMagicEffect(toPosition, CONST_ME_LOSEENERGY)
    
    return true
end

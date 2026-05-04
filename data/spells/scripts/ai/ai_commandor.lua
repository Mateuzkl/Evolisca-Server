function onCastSpell(cid, var)
    local friends = {}
    local enemies = {}
    local specs = getSpectators(thingPos(cid), 7, 5, false)

    if(specs) then
        for _, pid in ipairs(specs) do
            if(isMonster(pid)) then
                table.insert(friends, pid)
            elseif(isPlayer(pid)) then
                table.insert(enemies, pid)
            end
        end
    end

    local target = nil

    for _, pid in ipairs(enemies) do
        if(not isKnight(pid)) then
            if(target == nil) then
                target = pid
            else
                if(math.random(1,#enemies) == 2) then
                    target = pid
                end
            end
        end
    end

    if(target ~= nil) then
        local rand = math.random(1, 5)

        if rand == 1 then
            doCreatureSay(cid,"Targetting "..getCreatureName(target)..".",TALKTYPE_MONSTER_SAY)
        elseif rand == 2 then
            doCreatureSay(cid,"Everyone, "..getCreatureName(target).."!!",TALKTYPE_MONSTER_SAY)
        elseif rand == 3 then
            doCreatureSay(cid, getCreatureName(target)..".",TALKTYPE_MONSTER_SAY)
        elseif(rand == 4) then
            doCreatureSay(cid,"Regroup!",TALKTYPE_MONSTER_SAY)
        else
            doCreatureSay(cid,"Kill "..getCreatureName(target).."!",TALKTYPE_MONSTER_SAY)
        end

        for _, pid in ipairs(friends) do
         doChallengeCreature(pid, target)
        end
        doChallengeCreature(cid, target)
    end

    return true
end 
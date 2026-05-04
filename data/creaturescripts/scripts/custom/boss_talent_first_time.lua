function onDeath(cid, corpse, deathList)
    local name = string.lower(getCreatureName(cid))
    local count = 0
    local boss_check = getCreatureEvent(cid)
    for _, pid in ipairs(deathList) do
    local amount = getCreatureStorage(pid, name)
    if(not amount or amount == nil or amount == -1) then
        amount = 0
    end
    if isPlayer(pid) and boss_check == 25 then
          count = amount + 1
        doCreatureSetStorage(pid, name, count)
        if count == 1 then
            doGratz(pid)
            addAttributePoint(pid)
            doSendAnimatedText(getCreaturePosition(pid), "+1 talent", COLOR_ORANGE)
            doPlayerSendTextMessage(pid, MESSAGE_INFO_DESCR, "Congratulations! You have killed your first "..name.."! You've received one Talent point!")
        end 
    end
end
    return true
end
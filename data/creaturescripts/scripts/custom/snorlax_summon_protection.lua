function onStatsChange(cid, attacker, type, combat, value)
    if type == STATSCHANGE_HEALTHLOSS then
        local summons = getCreatureSummons(cid)
        if #summons > 0 then
            return false
        end
    end
    return true
end

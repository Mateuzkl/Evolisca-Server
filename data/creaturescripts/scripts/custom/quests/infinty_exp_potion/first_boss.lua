local itemPosition = {x = 2067, y = 2522, z = 5}
local requiredItemId = 1496

function onStatsChange(cid, attacker, type, combat, value)
    if type ~= STATSCHANGE_HEALTHLOSS or not isMonster(cid) then
        return true
    end

    local tileItem = getTileItemById(itemPosition, requiredItemId)
    if not tileItem or tileItem.uid <= 0 then
        doSendMagicEffect(getThingPosition(cid), CONST_ME_BLOCKHIT)
        -- doCreatureSay(cid, "You cannot harm me unless the relic is in place!", TALKTYPE_MONSTER_SAY)
        return false
    end

    return true -- Relic is in place, allow damage
end

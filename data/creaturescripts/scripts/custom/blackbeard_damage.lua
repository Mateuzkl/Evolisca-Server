local REQUIRED_OUTFITS = {
    [151] = true,
    [155] = true 
}

local REQUIRED_ADDONS = 3
function onStatsChange(cid, attacker, type, combat, value)
    if type ~= STATSCHANGE_HEALTHLOSS then
        return true
    end

    if isMonster(cid) then
        if isPlayer(attacker) then
            local outfit = getCreatureOutfit(attacker)
            if not REQUIRED_OUTFITS[outfit.lookType] or outfit.lookAddons ~= REQUIRED_ADDONS then
                --doSendMagicEffect(getThingPosition(attacker), CONST_ME_POFF)
               -- doCreatureSay(attacker, "Only heroes with the full sacred outfit may hurt me!", TALKTYPE_ORANGE_1)
                return false
            end
        end
    end

    return true
end

local combat = createCombatObject()
setCombatParam(combat, COMBAT_PARAM_EFFECT, CONST_ME_GREEN_RINGS)
setCombatParam(combat, COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_POISON)
setCombatParam(combat, COMBAT_PARAM_AGGRESSIVE, false)

local REVIVE_COOLDOWN = 60 * 30
local REVIVE_BUFF_DURATION = 3 * 60 * 1000
local STORAGE_GUARDIAN = 679166

function removeGuardianBuff(target)
    if isCreature(target) and isPlayer(target) then
        setPlayerStorageValue(target, STORAGE_GUARDIAN, 0)
        doPlayerSendTextMessage(target, MESSAGE_INFO_DESCR, "Your guardian protection has faded.")
    end
end

function onCastSpell(cid, var)
    if exhaustion.check(cid, "revive") then
        doPlayerSendCancel(cid, "This ability is on cooldown.")
        return false
    end

    local targetName = tostring(var.string)
    local target = getPlayerByNameWildcard(targetName)
    
    if not target or not isPlayer(target) then
        doPlayerSendCancel(cid, "Player '".. targetName .."' is not online.")
        return false
    end

    local cid_pos = thingPos(cid)
    local tar_pos = thingPos(target)
    local currentTime = os.time()
    local storedTime = getPlayerStorageValue(target, 679165)

    if getPlayerVocation(target) == 2 or getPlayerVocation(target) == 6 or getPlayerVocation(target) == 10 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can't set revive to druid vocation. He is the master of revive.")
        doSendMagicEffect(cid_pos, CONST_ME_POFF)
        return false
    end

    if cid == target then
        doPlayerSendCancel(cid, "Sorry, not possible.")
        doSendMagicEffect(cid_pos, CONST_ME_POFF)
        return false
    end

    if getPlayerLevel(target) < 2000 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You can't set revive to player blow level 2000.")
        doSendMagicEffect(cid_pos, CONST_ME_POFF)
        return false
    end

    local mana = math.ceil(getCreatureMaxMana(cid, true) * 0.4)
    if getCreatureMana(cid) < mana then
        doPlayerSendDefaultCancel(cid, RETURNVALUE_NOTENOUGHMANA)
        doSendMagicEffect(cid_pos, CONST_ME_POFF)
        return false
    end

     if getPlayerStorageValue(target,STORAGE_GUARDIAN) == 1 then
     	 doPlayerSendCancel(cid, ""..getCreatureName(target).." already have 1x reviv.")
        return false
    end

    if storedTime > currentTime then
        local timeLeft = storedTime - currentTime
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, ""..getCreatureName(target).." on cooldown for " .. timeString(timeLeft) .. ".")
         return false
    end


    if getPlayerReviveCharm(cid) < 1 then
        doPlayerSendTextMessage(cid, MESSAGE_INFO_DESCR, "You need to have Revive Jar in you charms bag to can use this spell.")
         return false
    end

    if isPlayer(target) then
        doCreatureAddMana(cid, -mana, false)
        exhaustion.set(cid, "revive", REVIVE_COOLDOWN)

        doSendDistanceShoot({x=cid_pos.x-1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLHOLY)
        doSendDistanceShoot({x=cid_pos.x+1, y=cid_pos.y, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLHOLY)
        doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y-1, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLHOLY)
        doSendDistanceShoot({x=cid_pos.x, y=cid_pos.y+1, z=cid_pos.z}, tar_pos, CONST_ANI_SMALLHOLY)
        doSendMagicEffect(cid_pos, CONST_ME_CROSS)

        setPlayerStorageValue(target, STORAGE_GUARDIAN, 1)
        addEvent(removeGuardianBuff, REVIVE_BUFF_DURATION, target)

        return doCombat(cid, combat, var)
    end

    return true
end

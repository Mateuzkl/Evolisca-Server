local config = {
    [63566] = {
        storage = PlayerStorageKeys.talent_2000_mission_tuch_statu,
        message = "You have touched the anvil."
    }
}

function onUse(cid, item, fromPosition, itemEx, toPosition)
    if not isPlayer(cid) then
        return false
    end

if getPlayerStorageValue(cid, PlayerStorageKeys.npc_talent_2000) == 18 then
    local itemConfig = config[item.uid]
    if itemConfig then
    local storageValue = getPlayerStorageValue(cid, itemConfig.storage)
    if storageValue and storageValue >= 1 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "You have already interacted with this.")
        doSendMagicEffect(getThingPos(cid), 2)
        return true
    end

    -- Check if the player's mission timer is active
    if getPlayerStorageValue(cid, PlayerStorageKeys.talent_2000_mission_timer) == 0 then
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, "Your time is over.")
        return true
    end

        -- Default action
        setPlayerStorageValue(cid, itemConfig.storage, 1)
        doPlayerSendTextMessage(cid, MESSAGE_EVENT_ADVANCE, itemConfig.message)
        doGratz(cid)
        doSendMagicEffect(getPlayerPosition(cid), CONST_ME_PURPLESD)
        end
    end
    return true
end


local item_required = 36423 -- item_id
local teleport_to = {x = 1796, y = 1279, z = 14}

function onStepIn(cid, item, position, fromPosition)

    if not isPlayer(cid) then
        return false
    end


    if getPlayerItemCount(cid, item_required) >= 1 then
        doPlayerRemoveItem(cid, item_required, 1)
    end

    if getCreatureStorage(cid, PlayerStorageKeys.fighter_acc_quest_check) >= 1 then
        doTeleportThing(cid, teleport_to)
    else
        doTeleportThing(cid, fromPosition)
        doPlayerSendCancel(cid, "Quest completion required! ancient liche bone need to be in player possession when accessing the portal!")
    end

    return true
end
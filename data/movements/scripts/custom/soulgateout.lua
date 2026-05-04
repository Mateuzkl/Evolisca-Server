local tpto = {x = 1000, y = 1000, z = 7}
function onStepIn(cid, item, position, fromPosition)
   if not isPlayer(cid) then
        return false
    end
       doTeleportToTemple(cid)
        doCreatureSetStorage(cid, PlayerStorageKeys.player_in_training, 0)
    return true
end
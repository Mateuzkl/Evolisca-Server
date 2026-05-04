local depots = {21584, 2589, 2590, 2591, 2592}
local depotidblock = 2
function onMoveItem(moveItem, frompos, position, cid)
        local depotPos, depot = position, {}
        depotPos.stackpos = STACKPOS_GROUND
        while(true) do
            if(not getTileInfo(depotPos).depot) then
                break
            end
 
            depotPos.stackpos = depotPos.stackpos + 1
            depot = getThingFromPos(depotPos)
            if(depot.uid == 0) then
                break
            end
 
            if(isInArray(depots, depot.itemid)) then
                local depotid = getPlayerDepotId(cid, getDepotId(depot.uid))
                if(depotid == depotidblock) then
                doPlayerSendCancel(cid, "You cannot move items in to reward chest.")
                return false;
                end
                break
            end
        end

        return true
end
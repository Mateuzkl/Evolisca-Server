function onMoveItem(moveItem, frompos, position, cid)
    -- Define the restricted area
    local restrictedArea = {
        from = {x = 1004, y = 1006, z = 5},
        to = {x = 1013, y = 1008, z = 5}
    }
    if isInRange(frompos, restrictedArea.from, restrictedArea.to) then
        doPlayerSendCancel(cid, "You cannot remove items from this area.")
        return false
    end

    return true
end
